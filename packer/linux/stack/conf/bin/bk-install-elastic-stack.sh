#!/usr/bin/env bash

set -Eeuo pipefail

## Installs the Buildkite Agent, run from the CloudFormation template

LAUNCH_HOOK_ENABLED=false
if [[ -n "${BUILDKITE_LAUNCH_HOOK_NAME:-}" && -n "${BUILDKITE_LAUNCH_TIMEOUT:-}" ]]; then
  LAUNCH_HOOK_ENABLED=true
fi
AGENT_STARTED=false
BOOTSTRAP_COMPLETED=false
STATUS_FILE=/var/log/elastic-stack-bootstrap-status

on_error() {
  local exit_code="$?"
  local error_line="$1"
  trap - ERR

  echo "${BASH_SOURCE[0]} errored with exit code ${exit_code} on line ${error_line}."

  if [[ "$LAUNCH_HOOK_ENABLED" == true ]]; then
    # A nonzero exit also triggers cloud-final's OnFailure=poweroff.target.
    # Never retire an agent that may already be processing a job.
    if [[ "$AGENT_STARTED" == true || "$BOOTSTRAP_COMPLETED" == true ]]; then
      echo "Configuration completed, but launch acknowledgment is unconfirmed. Leaving recovery to the launch hook timeout."
      exit 0
    fi
    # Allow file collection and the default 5s CloudWatch flush interval before
    # ABANDON can terminate this instance. This is best-effort, not delivery confirmation.
    sleep 10
    if [[ -n "${INSTANCE_ID:-}" ]] || fetch_metadata_with_retry; then
      if ! complete_instance_launch ABANDON "$(($(date -u +%s) + 30))"; then
        echo "Could not report bootstrap failure; a pending launch will time out."
      fi
    fi
    # One failed launch must not fail the deployment: allow a replacement.
    exit "$exit_code"
  fi

  if [[ $exit_code != 0 ]]; then
    # Only try to set instance health if we have an instance ID
    # (metadata service must be available for this to work)
    if [[ -n "${INSTANCE_ID:-}" ]]; then
      if ! aws autoscaling set-instance-health \
        --instance-id "$INSTANCE_ID" \
        --health-status Unhealthy; then
        echo Failed to set instance health to unhealthy.
      fi
    else
      echo "Skipping instance health check - INSTANCE_ID not available (metadata service may be unavailable)"
    fi
  fi

  # Attempt to signal CloudFormation failure
  # This may fail if metadata service is unavailable, but we try anyway
  if [[ "${BUILDKITE_STACK_DEPLOYED_BY:-}" == "cloudformation" ]]; then
    if ! cfn-signal \
      --region "$AWS_REGION" \
      --stack "$BUILDKITE_STACK_NAME" \
      --reason "Error on line $error_line: $(tail -n 1 /var/log/elastic-stack.log)" \
      --resource "AgentAutoScaleGroup" \
      --exit-code "$exit_code"; then
      echo "Failed to send cfn-signal (this is expected if metadata service is unavailable)"
    fi
  else
    echo "Skipping cfn-signal (not deployed by CloudFormation)"
  fi

  # The OnFailure=poweroff.target in cloud-final.service.d will handle instance termination
  exit "$exit_code"
}

trap 'on_error $LINENO' ERR

on_exit() {
  echo "${BASH_SOURCE[0]} completed successfully."
}

trap '[[ $? = 0 ]] && on_exit' EXIT

# Write to system console and to our log file
# See https://alestic.com/2010/12/ec2-user-data-output/
exec > >(tee -a /var/log/elastic-stack.log | logger -t user-data -s 2>/dev/console) 2>&1

echo "Starting ${BASH_SOURCE[0]}..."

# This needs to happen first so that the error reporting works
# Fetch metadata with retry logic to handle transient metadata service failures
fetch_metadata_with_retry() {
  local max_attempts=5
  local timeout=2
  local wait_time=1
  local max_wait=30
  local attempt=1

  echo "Fetching EC2 metadata with retry (max attempts: $max_attempts)..."

  # NOTE: the curl calls must be guarded by `if` conditions rather than relying
  # on `set +e`. With `set -E` (errtrace), the ERR trap still fires for a failed
  # assignment using command substitution even when errexit is disabled, which
  # would run on_error and exit the script on the first failed attempt instead
  # of retrying.
  while [[ $attempt -le $max_attempts ]]; do
    echo "Attempt $attempt of $max_attempts to fetch metadata..."

    # Try to get the token
    local token
    if token=$(curl -X PUT -H "X-aws-ec2-metadata-token-ttl-seconds: 60" \
      --max-time "$timeout" \
      --fail --silent --show-error \
      --location http://169.254.169.254/latest/api/token 2>&1); then
      # Protected launches also need pendingTime: the budget includes OS setup,
      # storage, and Docker, not just the time spent in this installer.
      local metadata_path=meta-data/instance-id
      if [[ "$LAUNCH_HOOK_ENABLED" == true ]]; then
        metadata_path=dynamic/instance-identity/document
      fi
      local identity pending_time pending_epoch
      if identity=$(curl -H "X-aws-ec2-metadata-token: $token" \
        --max-time "$timeout" \
        --fail --silent --show-error \
        --location "http://169.254.169.254/latest/$metadata_path" 2>&1); then
        if [[ "$LAUNCH_HOOK_ENABLED" != true ]]; then
          INSTANCE_ID=$identity
          return 0
        fi
        if INSTANCE_ID=$(jq -er '.instanceId' <<<"$identity") \
          && pending_time=$(jq -er '.pendingTime' <<<"$identity") \
          && pending_epoch=$(date -u -d "$pending_time" +%s); then
          LAUNCH_DEADLINE=$((pending_epoch + BUILDKITE_LAUNCH_TIMEOUT))
          echo "Detected INSTANCE_ID=$INSTANCE_ID, launch deadline=$LAUNCH_DEADLINE"
          return 0
        fi
      fi
      echo "Failed to fetch instance identity: $identity"
    else
      echo "Failed to fetch metadata token: $token"
    fi

    if [[ $attempt -lt $max_attempts ]]; then
      echo "Waiting ${wait_time}s before retry..."
      sleep "$wait_time"
      # Exponential backoff with cap at 30 seconds
      wait_time=$((wait_time * 2))
      if [[ $wait_time -gt $max_wait ]]; then
        wait_time=$max_wait
      fi
    fi

    attempt=$((attempt + 1))
  done

  echo "ERROR: Failed to fetch EC2 metadata after $max_attempts attempts"
  echo "This likely indicates the EC2 metadata service is unavailable or this instance has connectivity issues"

  # Return failure - this will trigger the error trap and call on_error()
  return 1
}

invoke_autoscaling() {
  AWS_MAX_ATTEMPTS=1 aws autoscaling "$@" --region "$AWS_REGION" --output json \
    --no-cli-pager --cli-connect-timeout 2 --cli-read-timeout 3
}

complete_instance_launch() {
  local result="$1" deadline="$2" backoff=1 retry_mode=complete
  local retryable='Throttl|ResourceContention|ScalingActivityInProgress|RequestTimeout|ServiceUnavailable|InternalError|[Tt]imed?[ ]?[Oo]ut|[Cc]onnect|[Ee]ndpoint'
  local output state asg error
  while true; do
    # Reconcile even a permanent/missing-action error: AWS may have accepted
    # CONTINUE but lost the response. Only InService confirms that ambiguity.
    if output=$(invoke_autoscaling describe-auto-scaling-instances --instance-ids "$INSTANCE_ID" 2>&1); then
      state=$(jq -er '.AutoScalingInstances[0].LifecycleState // "absent"' <<<"$output") || return 1
      case "$state" in
      absent | Terminating*) return 1 ;;
      InService)
        if [[ "$result" == ABANDON ]]; then
          [[ "$retry_mode" == complete ]] || return 1
          invoke_autoscaling set-instance-health --instance-id "$INSTANCE_ID" --health-status Unhealthy || return 1
        fi
        return 0
        ;;
      esac
      [[ "$retry_mode" != stop ]] || return 1
      # Reserve time for both the completion and a reconciliation request.
      (($(date -u +%s) + 10 < deadline)) || return 1
      error=""
      if [[ "$state" == Pending:Wait && "$retry_mode" == complete ]]; then
        asg=$(jq -er '.AutoScalingInstances[0].AutoScalingGroupName' <<<"$output") || return 1
        if output=$(invoke_autoscaling complete-lifecycle-action --instance-id "$INSTANCE_ID" \
          --auto-scaling-group-name "$asg" --lifecycle-hook-name "$BUILDKITE_LAUNCH_HOOK_NAME" \
          --lifecycle-action-result "$result" 2>&1); then
          return 0
        fi
        error=$output
      fi
    else
      # Without a successful describe there is no ambiguous action to reconcile.
      error=$output
      if [[ ! "$error" =~ $retryable ]]; then
        echo "Auto Scaling describe failed: $error"
        return 1
      fi
    fi
    if [[ -n "$error" ]]; then
      echo "Auto Scaling launch $result failed: $error"
      if [[ "$result" == CONTINUE && "$error" == *"No active Lifecycle Action"* ]]; then
        # The action may be consumed before InService is visible. Stop writes,
        # but keep reconciling through Pending:Proceed within the same budget.
        retry_mode=reconcile
      elif [[ ! "$error" =~ $retryable ]]; then
        retry_mode=stop
      fi
    fi
    (($(date -u +%s) + backoff + 10 < deadline)) || return 1
    sleep "$backoff"
    backoff=$((backoff * 2))
    if ((backoff > 15)); then backoff=15; fi
  done
}

complete_stack_bootstrap() {
  # Called in a guarded context: every fallible command needs an explicit check.
  if [[ -z "${LAUNCH_DEADLINE:-}" ]]; then
    fetch_metadata_with_retry || return 1
  fi
  complete_instance_launch CONTINUE "$LAUNCH_DEADLINE" || return 1
  if [[ "${BUILDKITE_STACK_DEPLOYED_BY:-}" == cloudformation ]]; then
    cfn-signal --region "$AWS_REGION" --stack "$BUILDKITE_STACK_NAME" \
      --resource AgentAutoScaleGroup --exit-code 0 || echo "CloudFormation success signal failed."
  fi
}

# Older templates and non-hook consumers retain the existing metadata/signaling path.
if [[ "$LAUNCH_HOOK_ENABLED" != true ]]; then
  fetch_metadata_with_retry
fi

# This script is run on every boot so that we can gracefully recover from hard failures (eg. kernel panics) during
# any previous attempts. If a previous run is detected as started but not complete then we will fail this run and mark
# the instance as unhealthy.
check_status() {
  echo "Checking status file $STATUS_FILE..."

  if [[ -f "$STATUS_FILE" ]]; then
    if [[ "$(<"$STATUS_FILE")" == "Completed" ]]; then
      echo Bootstrap already completed successfully.
      BOOTSTRAP_COMPLETED=true
      if [[ "$LAUNCH_HOOK_ENABLED" == true ]] && ! complete_stack_bootstrap; then
        echo "Launch completion unconfirmed; leaving recovery to the launch hook timeout."
      fi
      exit 0
    else
      echo Bootstrap previously failed, will not continue from unknown state.
      return 1
    fi
  fi

  echo "Started" >"$STATUS_FILE"
}

check_status

# The AL2023 AMIs enable the PQ crypto sub-policy. Remove it before any
# download when EnablePostQuantumKeyExchange is false, so instances behind a
# proxy that rejects the larger TLS ClientHello can still bootstrap.
if [[ "${BUILDKITE_ENABLE_POST_QUANTUM_KEY_EXCHANGE:-true}" == "false" ]] && command -v update-crypto-policies >/dev/null; then
  crypto_policy="$(update-crypto-policies --show)"
  if [[ ":${crypto_policy}:" == *":PQ:"* ]]; then
    echo "Disabling the PQ crypto sub-policy..."
    update-crypto-policies --set "${crypto_policy/:PQ/}"
  fi
fi

if [[ "$LAUNCH_HOOK_ENABLED" == true ]]; then
  fetch_metadata_with_retry
fi

case $(uname -m) in
x86_64) ARCH=amd64 ;;
aarch64) ARCH=arm64 ;;
*) ARCH=unknown ;;
esac
echo "Detected ARCH=$ARCH"

DOCKER_VERSION=$(docker --version | cut -f3 -d' ' | sed 's/,//')
echo "Detected DOCKER_VERSION=$DOCKER_VERSION"

PLUGINS_ENABLED=()
[[ $SECRETS_PLUGIN_ENABLED == "true" ]] && PLUGINS_ENABLED+=("secrets")
[[ $ECR_PLUGIN_ENABLED == "true" ]] && PLUGINS_ENABLED+=("ecr")
[[ $DOCKER_LOGIN_PLUGIN_ENABLED == "true" ]] && PLUGINS_ENABLED+=("docker-login")
echo "The following plugins will be enabled: ${PLUGINS_ENABLED[*]-}"

# cfn-env is sourced by the environment hook in builds
# DO NOT PUT SECRETES IN HERE, they will appear in both the cloudwatch and
# build logs, and the agent's log redactor will not be able to redact them.

# We will create it in two steps so that we don't need to go crazy with quoting and escaping. The
# first sets up a helper function, the second populates the default values for some environment
# variables.

# Step 1: Helper function.  Note that we clobber the target file and DO NOT apply variable
# substitution, this is controlled by the double-quoted "EOF".
echo Writing Phase 1/2 for /var/lib/buildkite-agent/cfn-env helper function...
cat <<-"EOF" >/var/lib/buildkite-agent/cfn-env
	# The Buildkite agent sets a number of variables such as AWS_DEFAULT_REGION to fixed values which
	# are determined at AMI-build-time.  However, sometimes a user might want to override such variables
	# using an env: block in their pipeline.yml.  This little helper is sets the environment variables
	# buildkite-agent and plugins expect, except if a user want to override them, for example to do a
	# deployment to a region other than where the Buildkite agent lives.
	function set_unless_present() {
	    local target=$1
	    local value=$2

	    if [[ -v "${target}" ]]; then
	        echo "^^^ +++"
	        echo "⚠️ ${target} already set, NOT overriding! (current value \"${!target}\" set by Buildkite step env configuration, or inherited from the buildkite-agent process environment)"
	    else
	        echo "export ${target}=\"${value}\""
	        declare -gx "${target}=${value}"
	    fi
	}

	function set_always() {
	    local target=$1
	    local value=$2

	    echo "export ${target}=\"${value}\""
	    declare -gx "${target}=${value}"
	}
EOF

# Step 2: Populate the default variable values.  This time, we append to the file, and allow
# variable substitution.
if [[ -f /etc/docker-gc.env ]]; then
  # shellcheck source=/dev/null
  source /etc/docker-gc.env
fi
echo Writing Phase 2/2 for /var/lib/buildkite-agent/cfn-env helper function...
cat <<EOF >>/var/lib/buildkite-agent/cfn-env

set_always         "BUILDKITE_AGENTS_PER_INSTANCE" "$BUILDKITE_AGENTS_PER_INSTANCE"

# also set via /etc/systemd/system/buildkite-agent.service.d/environment.conf
set_always         "BUILDKITE_TERMINATE_INSTANCE_AFTER_JOB" "$BUILDKITE_TERMINATE_INSTANCE_AFTER_JOB"
set_always         "BUILDKITE_TERMINATE_INSTANCE_ON_DISK_FULL" "$BUILDKITE_TERMINATE_INSTANCE_ON_DISK_FULL"
set_always         "BUILDKITE_PURGE_BUILDS_ON_DISK_FULL" "$BUILDKITE_PURGE_BUILDS_ON_DISK_FULL"
set_always         "BUILDKITE_ECR_POLICY" "${BUILDKITE_ECR_POLICY:-none}"
set_always         "ECR_CREDENTIAL_HELPER_ENABLED" "$ECR_CREDENTIAL_HELPER_ENABLED"
set_always         "BUILDKITE_SECRETS_BUCKET" "$BUILDKITE_SECRETS_BUCKET"
set_always         "BUILDKITE_SECRETS_BUCKET_REGION" "$BUILDKITE_SECRETS_BUCKET_REGION"
set_always         "BUILDKITE_STACK_NAME" "$BUILDKITE_STACK_NAME"
set_always         "BUILDKITE_STACK_VERSION" "$BUILDKITE_STACK_VERSION"
set_always         "BUILDKITE_DOCKER_EXPERIMENTAL" "$DOCKER_EXPERIMENTAL"
set_always         "DOCKER_USERNS_REMAP" "$DOCKER_USERNS_REMAP"
set_always         "ENABLE_PRE_EXIT_DISK_CLEANUP" "$ENABLE_PRE_EXIT_DISK_CLEANUP"
set_always         "DOCKER_PRUNE_UNTIL" "$DOCKER_PRUNE_UNTIL"
set_unless_present "DISK_MIN_AVAILABLE" "${DISK_MIN_AVAILABLE:-5242880}"
set_unless_present "DISK_MIN_INODES" "${DISK_MIN_INODES:-250000}"
set_always         "DOCKER_BUILDER_PRUNE_ENABLED" "$DOCKER_BUILDER_PRUNE_ENABLED"
set_always         "DOCKER_VERSION" "$DOCKER_VERSION"
set_always         "PLUGINS_ENABLED" "${PLUGINS_ENABLED[*]-}"
set_always         "BUILDKITE_ARTIFACTS_BUCKET" "$BUILDKITE_ARTIFACTS_BUCKET"
set_always         "BUILDKITE_S3_DEFAULT_REGION" "$BUILDKITE_S3_DEFAULT_REGION"
set_always         "BUILDKITE_S3_ACL" "$BUILDKITE_S3_ACL"
set_always         "BUILDKITE_ARTIFACTS_CONFIGURE_DEFAULT_DESTINATION" "$BUILDKITE_ARTIFACTS_CONFIGURE_DEFAULT_DESTINATION"
set_unless_present "AWS_DEFAULT_REGION" "$AWS_REGION"
set_unless_present "AWS_REGION" "$AWS_REGION"
EOF

# We warned about not putting secrets in this file
echo Wrote to /var/lib/buildkite-agent/cfn-env:
cat /var/lib/buildkite-agent/cfn-env
chown root:buildkite-agent /var/lib/buildkite-agent/cfn-env
chmod 0640 /var/lib/buildkite-agent/cfn-env
echo

case "${BUILDKITE_AGENT_RELEASE}" in
edge)
  echo Downloading buildkite-agent edge...
  curl -Lsf -o /usr/bin/buildkite-agent-edge \
    "https://download.buildkite.com/agent/experimental/latest/buildkite-agent-linux-${ARCH}"
  chmod 0755 /usr/bin/buildkite-agent-edge
  buildkite-agent-edge --version
  ;;
*)
  echo Not using buildkite-agent edge.
  ;;
esac

if [[ "${BUILDKITE_ADDITIONAL_SUDO_PERMISSIONS}" != "" ]]; then
  echo "buildkite-agent ALL=NOPASSWD: ${BUILDKITE_ADDITIONAL_SUDO_PERMISSIONS}" \
    >/etc/sudoers.d/buildkite-agent-additional
  chmod 440 /etc/sudoers.d/buildkite-agent-additional

  echo Wrote to /etc/sudoers.d/buildkite-agent-additional...
  cat /etc/sudoers.d/buildkite-agent-additional
else
  echo No additional sudo permissions.
fi

# Choose the right agent binary
ln -sf "/usr/bin/buildkite-agent-$BUILDKITE_AGENT_RELEASE" /usr/bin/buildkite-agent

agent_metadata=(
  "queue=${BUILDKITE_QUEUE}"
  "docker=${DOCKER_VERSION}"
  "stack=${BUILDKITE_STACK_NAME}"
  "buildkite-aws-stack=${BUILDKITE_STACK_VERSION}"
  "stack-deployed-by=${BUILDKITE_STACK_DEPLOYED_BY}"
)

echo "Initial agent metadata: ${agent_metadata[*]-}"
if [[ -n "${BUILDKITE_AGENT_TAGS:-}" ]]; then
  IFS=',' read -r -a extra_agent_metadata <<<"${BUILDKITE_AGENT_TAGS:-}"
  agent_metadata=("${agent_metadata[@]}" "${extra_agent_metadata[@]}")
fi
echo "Agent metadata after splitting commas: ${agent_metadata[*]-}"

# Enable git-mirrors if a git mirrors path is provided
BUILDKITE_AGENT_GIT_MIRRORS_PATH=""
if [[ "${BUILDKITE_AGENT_ENABLE_GIT_MIRRORS:-false}" == "true" ]]; then
  BUILDKITE_AGENT_GIT_MIRRORS_PATH=/var/lib/buildkite-agent/git-mirrors
  echo "git-mirrors enabled at $BUILDKITE_AGENT_GIT_MIRRORS_PATH"
  mkdir -p "${BUILDKITE_AGENT_GIT_MIRRORS_PATH}"

  if [[ "${BUILDKITE_ENABLE_INSTANCE_STORAGE:-false}" == "true" ]]; then
    echo Mounting git-mirrors to instance storage...

    EPHEMERAL_GIT_MIRRORS_PATH="/mnt/ephemeral/git-mirrors"
    echo "Creating ephemeral git-mirrors directory at $EPHEMERAL_GIT_MIRRORS_PATH"
    mkdir -p "${EPHEMERAL_GIT_MIRRORS_PATH}"

    if findmnt --mountpoint "${BUILDKITE_AGENT_GIT_MIRRORS_PATH}" >/dev/null; then
      echo "$BUILDKITE_AGENT_GIT_MIRRORS_PATH is already mounted. Skipping bind mount."
    else
      echo Bind mounting ephemeral git-mirror directory to git-mirrors path...
      mount -o bind "${EPHEMERAL_GIT_MIRRORS_PATH}" "${BUILDKITE_AGENT_GIT_MIRRORS_PATH}"
    fi

    if grep -q -E "[[:space:]]${BUILDKITE_AGENT_GIT_MIRRORS_PATH}[[:space:]]" /etc/fstab; then
      echo "$BUILDKITE_AGENT_GIT_MIRRORS_PATH already exists in /etc/fstab. Skipping fstab update."
    else
      echo Writing bind mount to fstab...
      echo "${EPHEMERAL_GIT_MIRRORS_PATH} ${BUILDKITE_AGENT_GIT_MIRRORS_PATH} none defaults,bind 0 0" >>/etc/fstab
    fi

    echo fstab is now:
    cat /etc/fstab
    echo
  else
    echo Not mounting git-mirrors to instance storage as instance storage is disabled.
  fi

  if [[ -n "${BUILDKITE_GIT_MIRROR_SEED_BUCKET:-}" ]]; then
    GIT_MIRROR_SEED_PREFIX="git-mirror-seeds"
    echo "Seeding git-mirrors from s3://${BUILDKITE_GIT_MIRROR_SEED_BUCKET}/${GIT_MIRROR_SEED_PREFIX}/..."

    # Seeding is best-effort, it is only an optimisation. If listing or extraction fails, the
    # agent falls back to cloning mirrors from scratch as usual, and the boot must not fail.
    seed_keys=()
    if seed_listing="$(
      aws s3api list-objects-v2 \
        --bucket "$BUILDKITE_GIT_MIRROR_SEED_BUCKET" \
        --prefix "${GIT_MIRROR_SEED_PREFIX}/" \
        --output json \
        | jq -r '.Contents[]?.Key // empty'
    )"; then
      while IFS= read -r seed_key; do
        if [[ "$seed_key" == *.tar || "$seed_key" == *.tar.gz || "$seed_key" == *.zip ]]; then
          seed_keys+=("$seed_key")
        fi
      done <<<"$seed_listing"
    else
      echo "WARNING: Failed to list git mirror seeds in s3://${BUILDKITE_GIT_MIRROR_SEED_BUCKET}/${GIT_MIRROR_SEED_PREFIX}/, continuing with empty git-mirrors..."
    fi

    if [[ ${#seed_keys[@]} -eq 0 ]]; then
      echo "No git mirror seeds found."
    fi

    for seed_key in "${seed_keys[@]}"; do
      seed_archive="${seed_key##*/}"
      seed_uri="s3://${BUILDKITE_GIT_MIRROR_SEED_BUCKET}/${seed_key}"

      case "$seed_archive" in
      *.tar.gz) seed_mirror_dir="${seed_archive%.tar.gz}" ;;
      *.tar) seed_mirror_dir="${seed_archive%.tar}" ;;
      *.zip) seed_mirror_dir="${seed_archive%.zip}" ;;
      esac

      if [[ -z "$seed_mirror_dir" || "$seed_mirror_dir" == "." || "$seed_mirror_dir" == ".." ]]; then
        echo "WARNING: Skipping seed ${seed_key} as its name does not contain a mirror directory name..."
        continue
      fi

      if [[ -e "${BUILDKITE_AGENT_GIT_MIRRORS_PATH}/${seed_mirror_dir}" ]]; then
        echo "WARNING: Skipping seed ${seed_archive} as mirror ${seed_mirror_dir} already exists..."
        continue
      fi

      # Extract each archive into its own staging directory and validate the contents before
      # moving the mirror into the live mirrors path, so a bad archive can never overwrite or
      # delete other mirrors. Staging lives on the mirrors volume rather than /tmp, because
      # /tmp is a memory-backed tmpfs by default (MountTmpfsAtTmp) which large archives would
      # exhaust, and so the final move is a rename on the same filesystem.
      if ! seed_staging="$(mktemp -d "${BUILDKITE_AGENT_GIT_MIRRORS_PATH}/.git-mirror-seed-XXXXXX")" \
        || ! mkdir "${seed_staging}/extract"; then
        echo "WARNING: Failed to create staging directory for ${seed_archive}, skipping seed..."
        continue
      fi

      extracted=false
      echo "Extracting git mirror seed ${seed_archive}..."
      case "$seed_archive" in
      *.tar.gz)
        if aws s3 cp "$seed_uri" - | tar -xzf - -C "${seed_staging}/extract"; then
          extracted=true
        fi
        ;;
      *.tar)
        if aws s3 cp "$seed_uri" - | tar -xf - -C "${seed_staging}/extract"; then
          extracted=true
        fi
        ;;
      *.zip)
        # zip cannot be streamed: its central directory is at the end of the file.
        if aws s3 cp "$seed_uri" "${seed_staging}/download.zip" \
          && unzip -oq "${seed_staging}/download.zip" -d "${seed_staging}/extract"; then
          extracted=true
        fi
        ;;
      esac

      if [[ "$extracted" != "true" ]]; then
        echo "WARNING: Failed to extract ${seed_archive}, continuing without it..."
      elif [[ "$(find "${seed_staging}/extract" -mindepth 1 -maxdepth 1 | wc -l)" -ne 1 ]] \
        || [[ ! -f "${seed_staging}/extract/${seed_mirror_dir}/HEAD" ]] \
        || [[ ! -d "${seed_staging}/extract/${seed_mirror_dir}/objects" ]]; then
        echo "WARNING: ${seed_archive} does not contain a single bare git mirror named ${seed_mirror_dir}, continuing without it..."
      elif ! mv "${seed_staging}/extract/${seed_mirror_dir}" "${BUILDKITE_AGENT_GIT_MIRRORS_PATH}/${seed_mirror_dir}"; then
        echo "WARNING: Failed to move mirror ${seed_mirror_dir} into place, continuing without it..."
      else
        echo "Seeded git mirror ${seed_mirror_dir}"
      fi

      rm -rf "$seed_staging" || true
    done
  else
    echo No git mirror seed bucket configured.
  fi

  echo Setting ownership of git-mirrors directory to buildkite-agent...
  chown -R buildkite-agent:buildkite-agent "$BUILDKITE_AGENT_GIT_MIRRORS_PATH"
else
  echo git-mirrors disabled.
fi
echo "BUILDKITE_AGENT_GIT_MIRRORS_PATH is $BUILDKITE_AGENT_GIT_MIRRORS_PATH"

BUILDKITE_AGENT_BUILD_PATH="/var/lib/buildkite-agent/builds"
mkdir -p "${BUILDKITE_AGENT_BUILD_PATH}"
if [[ "${BUILDKITE_ENABLE_INSTANCE_STORAGE:-false}" == "true" ]]; then
  echo Bind mounting build path to instance storage...

  EPHEMERAL_BUILD_PATH="/mnt/ephemeral/builds"
  mkdir -p "${EPHEMERAL_BUILD_PATH}"

  if findmnt --mountpoint "${BUILDKITE_AGENT_BUILD_PATH}" >/dev/null; then
    echo "$BUILDKITE_AGENT_BUILD_PATH is already mounted. Skipping bind mount."
  else
    mount -o bind "${EPHEMERAL_BUILD_PATH}" "${BUILDKITE_AGENT_BUILD_PATH}"
  fi

  if grep -q -E "[[:space:]]${BUILDKITE_AGENT_BUILD_PATH}[[:space:]]" /etc/fstab; then
    echo "$BUILDKITE_AGENT_BUILD_PATH already exists in /etc/fstab. Skipping fstab update."
  else
    echo "${EPHEMERAL_BUILD_PATH} ${BUILDKITE_AGENT_BUILD_PATH} none defaults,bind 0 0" >>/etc/fstab
  fi

  echo fstab is now:
  cat /etc/fstab
else
  echo Not mounting build path to instance storage as instance storage is disabled.
fi

echo Setting ownership of build path to buildkite-agent.
chown buildkite-agent:buildkite-agent "$BUILDKITE_AGENT_BUILD_PATH"

echo "Setting \$BUILDKITE_AGENT_TOKEN from SSM Parameter $BUILDKITE_AGENT_TOKEN_PATH"
BUILDKITE_AGENT_TOKEN="$(
  aws ssm get-parameter \
    --name "$BUILDKITE_AGENT_TOKEN_PATH" \
    --with-decryption \
    --query Parameter.Value \
    --output text
)"

# DO NOT write this file to logs. It contains secrets.
cat <<EOF >/etc/buildkite-agent/buildkite-agent.cfg
name="${BUILDKITE_STACK_NAME}-${INSTANCE_ID}-%spawn"
token="${BUILDKITE_AGENT_TOKEN}"
tags=$(
  IFS=,
  echo "${agent_metadata[*]}"
)
endpoint=${BUILDKITE_AGENT_ENDPOINT:-"https://agent-edge.buildkite.com/v3"}
tags-from-ec2-meta-data=true
hooks-path=/etc/buildkite-agent/hooks
build-path=${BUILDKITE_AGENT_BUILD_PATH}
plugins-path=/var/lib/buildkite-agent/plugins
git-mirrors-path="${BUILDKITE_AGENT_GIT_MIRRORS_PATH}"
experiment="${BUILDKITE_AGENT_EXPERIMENTS}"
priority=%n
spawn=${BUILDKITE_AGENTS_PER_INSTANCE}
no-color=true
disconnect-after-idle-timeout=${BUILDKITE_SCALE_IN_IDLE_PERIOD}
disconnect-after-job=${BUILDKITE_TERMINATE_INSTANCE_AFTER_JOB}
disconnect-after-uptime=${BUILDKITE_AGENT_DISCONNECT_AFTER_UPTIME}
opentelemetry-tracing=${BUILDKITE_AGENT_OPENTELEMETRY_TRACING:-false}
cancel-signal-timeout=${BUILDKITE_AGENT_CANCEL_SIGNAL_TIMEOUT:-10s}
cancel-cleanup-timeout=${BUILDKITE_AGENT_CANCEL_CLEANUP_TIMEOUT:-5s}
signing-aws-kms-key=${BUILDKITE_AGENT_SIGNING_KMS_KEY}
verification-failure-behavior=${BUILDKITE_AGENT_JOB_VERIFICATION_NO_SIGNATURE_BEHAVIOR}
EOF

if [[ -n "$BUILDKITE_AGENT_SIGNING_KEY_PATH" ]]; then
  echo "Fetching signing key from ssm: $BUILDKITE_AGENT_SIGNING_KEY_PATH..."

  keyfile=/etc/buildkite-agent/signing-key.json

  aws ssm get-parameter \
    --name "$BUILDKITE_AGENT_SIGNING_KEY_PATH" \
    --with-decryption \
    --query Parameter.Value \
    --output text >"$keyfile"

  echo "Setting ownership and permissions for $keyfile..."
  chown root:buildkite-agent "$keyfile"
  chmod 640 "$keyfile"

  echo "signing-jwks-file=$keyfile" >>/etc/buildkite-agent/buildkite-agent.cfg
fi

if [[ -n "$BUILDKITE_AGENT_SIGNING_KEY_ID" ]]; then
  echo "signing-jwks-key-id=$BUILDKITE_AGENT_SIGNING_KEY_ID" >>/etc/buildkite-agent/buildkite-agent.cfg
fi

if [[ -n "$BUILDKITE_AGENT_VERIFICATION_KEY_PATH" ]]; then
  echo "Fetching verification key from ssm: $BUILDKITE_AGENT_VERIFICATION_KEY_PATH..."

  keyfile=/etc/buildkite-agent/verification-key.json

  aws ssm get-parameter \
    --name "$BUILDKITE_AGENT_VERIFICATION_KEY_PATH" \
    --with-decryption \
    --query Parameter.Value \
    --output text >"$keyfile"

  echo "Setting ownership and permissions for $keyfile..."
  chown root:buildkite-agent "$keyfile"
  chmod 640 "$keyfile"

  echo "verification-jwks-file=$keyfile" >>/etc/buildkite-agent/buildkite-agent.cfg
fi

if [[ "${BUILDKITE_ENV_FILE_URL}" != "" ]]; then
  echo "Fetching env file from ${BUILDKITE_ENV_FILE_URL}..."
  /usr/local/bin/bk-fetch.sh "${BUILDKITE_ENV_FILE_URL}" /var/lib/buildkite-agent/env
  chown buildkite-agent:buildkite-agent /var/lib/buildkite-agent/env
  chmod 0640 /var/lib/buildkite-agent/env
else
  echo No env file to fetch.
fi

echo Setting ownership of /etc/buildkite-agent/buildkite-agent.cfg to buildkite-agent...
chown buildkite-agent:buildkite-agent /etc/buildkite-agent/buildkite-agent.cfg

# The default login user (and its home) differs by distro: ec2-user on Amazon
# Linux, ubuntu on Ubuntu. Resolve it at boot rather than hardcoding.
LOGIN_USER=ec2-user
if [[ -r /etc/os-release ]]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  if [[ "${ID:-}" == "ubuntu" ]]; then
    LOGIN_USER=ubuntu
  fi
fi
LOGIN_HOME="$(getent passwd "${LOGIN_USER}" | cut -d: -f6)"
LOGIN_HOME="${LOGIN_HOME:-/home/${LOGIN_USER}}"
# Name the login group in chown: a bare "user:" does not set it with the Rust
# coreutils on Ubuntu 26.04.
LOGIN_GROUP="$(getent passwd "${LOGIN_USER}" | cut -d: -f4)"

if [[ -n "$BUILDKITE_AUTHORIZED_USERS_URL" ]]; then
  echo Writing authorized user fetching script...
  cat <<-EOF | tee /usr/local/bin/refresh_authorized_keys
		#!/usr/bin/env bash
		/usr/local/bin/bk-fetch.sh "$BUILDKITE_AUTHORIZED_USERS_URL" /tmp/authorized_keys
		mv /tmp/authorized_keys ${LOGIN_HOME}/.ssh/authorized_keys
		chmod 600 ${LOGIN_HOME}/.ssh/authorized_keys
		chown ${LOGIN_USER}:${LOGIN_GROUP} ${LOGIN_HOME}/.ssh/authorized_keys
	EOF

  echo Setting ownership of /usr/local/bin/refresh_authorized_keys to root...
  chmod +x /usr/local/bin/refresh_authorized_keys

  echo Running authorized user fetching script...
  /usr/local/bin/refresh_authorized_keys

  echo Enabling authorized user fetching timer...
  systemctl enable refresh_authorized_keys.timer
else
  echo No authorized users to fetch.
fi

echo Installing git-lfs for buildkite-agent user...
su buildkite-agent -l -c 'git lfs install'

if [[ -n "$BUILDKITE_ELASTIC_BOOTSTRAP_SCRIPT" ]]; then
  echo "Running bootstrap script from $BUILDKITE_ELASTIC_BOOTSTRAP_SCRIPT..."
  /usr/local/bin/bk-fetch.sh "$BUILDKITE_ELASTIC_BOOTSTRAP_SCRIPT" /tmp/elastic_bootstrap
  bash </tmp/elastic_bootstrap
  rm /tmp/elastic_bootstrap
else
  echo No bootstrap script to run.
fi

echo Writing lifecycled configuration...
cat <<EOF | tee /etc/lifecycled
AWS_REGION=$AWS_REGION
LIFECYCLED_HANDLER=/usr/local/bin/stop-agent-gracefully
LIFECYCLED_CLOUDWATCH_GROUP=/buildkite/lifecycled
EOF

echo Starting lifecycled...
systemctl enable --now lifecycled.service

echo Waiting for docker to start...
check_docker() {
  if ! docker ps >/dev/null; then
    echo Failed to contact docker.
    return 1
  fi
}

next_wait_time=0
until check_docker || [[ $next_wait_time -eq 5 ]]; do
  sleep $((next_wait_time++))
done

# Configure resource limits if enabled
if [[ "${ENABLE_RESOURCE_LIMITS:-false}" == "true" ]]; then
  echo "Configuring systemd resource limits for Buildkite agent..."

  MEMORY_HIGH="${RESOURCE_LIMITS_MEMORY_HIGH:-90%}"
  MEMORY_MAX="${RESOURCE_LIMITS_MEMORY_MAX:-90%}"
  MEMORY_SWAP_MAX="${RESOURCE_LIMITS_MEMORY_SWAP_MAX:-90%}"
  CPU_WEIGHT="${RESOURCE_LIMITS_CPU_WEIGHT:-100}"
  CPU_QUOTA="${RESOURCE_LIMITS_CPU_QUOTA:-90%}"
  IO_WEIGHT="${RESOURCE_LIMITS_IO_WEIGHT:-80}"

  echo "Resource limits configuration:"
  echo "  MemoryHigh: ${MEMORY_HIGH}"
  echo "  MemoryMax: ${MEMORY_MAX}"
  echo "  MemorySwapMax: ${MEMORY_SWAP_MAX}"
  echo "  CPUWeight: ${CPU_WEIGHT}"
  echo "  CPUQuota: ${CPU_QUOTA}"
  echo "  IOWeight: ${IO_WEIGHT}"

  cat >/etc/systemd/system/buildkite-agent.slice <<EOL
[Unit]
Description=Buildkite Agent Slice
Before=slices.target

[Slice]
MemoryHigh=${MEMORY_HIGH}
MemoryMax=${MEMORY_MAX}
MemorySwapMax=${MEMORY_SWAP_MAX}
CPUWeight=${CPU_WEIGHT}
CPUQuota=${CPU_QUOTA}
IOWeight=${IO_WEIGHT}
EOL

  mkdir -p /etc/systemd/system/buildkite-agent.service.d
  cat >/etc/systemd/system/buildkite-agent.service.d/10-resource-limits.conf <<'EOL'
[Service]
Slice=buildkite-agent.slice
IgnoreOnIsolate=yes
EOL

  chmod 644 /etc/systemd/system/buildkite-agent.slice
  chmod 644 /etc/systemd/system/buildkite-agent.service.d/10-resource-limits.conf

  systemctl daemon-reload
  echo "Resource limits configured successfully"
fi

echo "Waited $next_wait_time times for docker to start. We will exit if it still has not started."
check_docker

echo Writing buildkite-agent systemd environment override...
# also set in /var/lib/buildkite-agent/cfn-env so that it's shown in the job logs
mkdir -p /etc/systemd/system/buildkite-agent.service.d
cat <<EOF | tee /etc/systemd/system/buildkite-agent.service.d/environment.conf
[Service]
Environment="BUILDKITE_TERMINATE_INSTANCE_AFTER_JOB=${BUILDKITE_TERMINATE_INSTANCE_AFTER_JOB}"
Environment="BUILDKITE_AGENT_DISCONNECT_AFTER_UPTIME=${BUILDKITE_AGENT_DISCONNECT_AFTER_UPTIME}"
EOF

echo Reloading systemctl services...
systemctl daemon-reload

echo Configuring CloudWatch agent log retention...
if [[ -n "${EC2_LOG_RETENTION_DAYS:-}" && "${ENABLE_EC2_LOG_RETENTION_POLICY:-false}" == "true" ]]; then
  echo "Setting CloudWatch EC2 log retention to ${EC2_LOG_RETENTION_DAYS} days"
  echo "WARNING: This will delete EC2 logs older than ${EC2_LOG_RETENTION_DAYS} days from existing log groups"

  # Update the CloudWatch agent config with the retention value
  CONFIG_FILE="/opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.json"
  if [[ -f "$CONFIG_FILE" ]]; then
    # Add retention_in_days to all collect_list items using jq
    jq --arg retention "$EC2_LOG_RETENTION_DAYS" '
      .logs.logs_collected.files.collect_list |= map(. + {"retention_in_days": ($retention | tonumber)})
    ' "$CONFIG_FILE" >/tmp/cloudwatch_config.json && mv /tmp/cloudwatch_config.json "$CONFIG_FILE"

    # Restart CloudWatch agent to pick up the new configuration
    /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a fetch-config -m ec2 -s -c "file:$CONFIG_FILE" || echo "Warning: Failed to restart CloudWatch agent"
    echo "CloudWatch agent configuration updated and restarted"
  else
    echo "Warning: CloudWatch agent config file not found at $CONFIG_FILE"
  fi
elif [[ -n "${EC2_LOG_RETENTION_DAYS:-}" ]]; then
  echo "EC2 log retention set to ${EC2_LOG_RETENTION_DAYS} days but EnableEC2LogRetentionPolicy is false"
  echo "Skipping EC2 log retention configuration to protect existing logs"
else
  echo "EC2 log retention not set, using CloudWatch agent defaults (never expire)"
fi

echo Starting buildkite-agent...
systemctl enable --now buildkite-agent
AGENT_STARTED=true

if [[ "$LAUNCH_HOOK_ENABLED" == true ]]; then
  # The marker must be durable before CONTINUE. Explicit guards keep callback
  # errors from failing cloud-final and powering off a working agent.
  if ! echo "Completed" >"$STATUS_FILE"; then
    echo "Could not persist completed configuration; launch acknowledgment withheld."
  elif ! complete_stack_bootstrap; then
    echo "Launch completion unconfirmed; leaving recovery to the launch hook timeout."
  fi
  exit 0
fi

if [[ "${BUILDKITE_STACK_DEPLOYED_BY:-}" == "cloudformation" ]]; then
  echo Signaling success to CloudFormation...
  # This will fail if the stack has already completed, for instance if there is a min size
  # of 1 and this is the 2nd instance. This is ok, so we just ignore the error
  cfn-signal \
    --region "$AWS_REGION" \
    --stack "$BUILDKITE_STACK_NAME" \
    --resource "AgentAutoScaleGroup" \
    --exit-code 0 || echo Signal failed
else
  echo "Skipping cfn-signal (not deployed by CloudFormation)"
fi

# Record bootstrap as complete (this should be the last step in this file)
echo "Completed" >"$STATUS_FILE"
