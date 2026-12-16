#!/bin/bash
set -euo pipefail

# Copies an AMI to all other regions and outputs a build/mappings.yml file
# Local Usage: .buildkite/steps/copy.sh <linux_ami_id> <windows_ami_id> [<ubuntu2404_ami_id> [<windows2025_ami_id> [<ubuntu2604_ami_id>]]]

copy_ami_to_region() {
  local source_image_id="$1"
  local source_region="$2"
  local destination_image_region="$3"
  local destination_image_name="$4"
  local tag_specifications="$5"

  aws ec2 copy-image \
    --tag-specifications "$tag_specifications" \
    --source-image-id "$source_image_id" \
    --source-region "$source_region" \
    --name "$destination_image_name" \
    --region "$destination_image_region" \
    --query ImageId \
    --output text
}

wait_for_ami_to_be_available() {
  local image_id="$1"
  local region="$2"
  local image_state

  while true; do
    image_state=$(aws ec2 describe-images --region "$region" --image-ids "$image_id" --output text --query 'Images[*].State')
    echo "$image_id ($region) is $image_state"

    if [[ "$image_state" == "available" ]]; then
      break
    elif [[ "$image_state" == "pending" ]]; then
      sleep 10
    else
      exit 1
    fi
  done
}

get_image_name() {
  local image_id="$1"
  local region="$2"

  aws ec2 describe-images \
    --image-ids "$image_id" \
    --output text \
    --region "$region" \
    --query 'Images[*].Name'
}

make_ami_public() {
  local image_id="$1"
  local region="$2"

  aws ec2 modify-image-attribute \
    --region "$region" \
    --image-id "$image_id" \
    --launch-permission '{"Add": [{"Group": "all"}]}'
}

get_snapshot_ids() {
  local image_id="$1"
  local region="$2"
  local snapshot_ids

  snapshot_ids=$(aws ec2 describe-images \
    --region "$region" \
    --image-ids "$image_id" \
    --output text \
    --query 'Images[0].BlockDeviceMappings[].Ebs.SnapshotId') || return
  if [[ $snapshot_ids != None ]]; then
    echo "$snapshot_ids"
  fi
}

# Tags an AMI and the EBS snapshots behind it
tag-ami() {
  local image_id="$1"
  local region="$2"
  local tag_key="$3"
  local tag_value="$4"
  local snapshot_ids_text
  local snapshot_ids=()

  snapshot_ids_text=$(get_snapshot_ids "$image_id" "$region")
  read -r -a snapshot_ids <<<"$snapshot_ids_text"
  aws ec2 create-tags \
    --region "$region" \
    --resources "$image_id" "${snapshot_ids[@]}" \
    --tags "Key=$tag_key,Value=$tag_value"
}

# Tags for the copies of an AMI, applied to each new AMI and its snapshots as
# copy-image creates them (--copy-image-tags would skip the snapshots). Copies
# get the source's tags. When a build that isn't a release copies an AMI a
# release already tagged, its Version:* tags are left off and IsReleased and
# Channel describe this build.
copy_tag_specifications() {
  local image_id="$1"
  local region="$2"

  aws ec2 describe-images \
    --region "$region" \
    --image-ids "$image_id" \
    --output json \
    --query 'Images[0].Tags' \
    | jq -c --arg release_build "$release_build" --arg channel "$channel" '
      (. // [])
      | if $release_build == "true" then . else
          map(select((.Key | startswith("Version:")) or .Key == "IsReleased" or .Key == "Channel" | not))
            + [{Key: "IsReleased", Value: "false"}, {Key: "Channel", Value: $channel}]
        end
      | [{ResourceType: "image", Tags: .}, {ResourceType: "snapshot", Tags: .}]'
}

if [[ -z "${BUILDKITE_AWS_STACK_BUCKET}" ]]; then
  echo "Must set an s3 bucket in BUILDKITE_AWS_STACK_BUCKET for temporary files"
  exit 1
fi

# to ensure old images are garbage collected, the list of regions should
# match .buildkite/pipeline.cleanamis.yaml
ALL_REGIONS=(
  us-east-1
  us-east-2
  us-west-1
  us-west-2
  af-south-1
  ap-east-1
  ap-south-1
  ap-northeast-2
  ap-northeast-1
  ap-southeast-2
  ap-southeast-1
  ca-central-1
  eu-central-1
  eu-west-1
  eu-west-2
  eu-south-1
  eu-west-3
  eu-north-1
  # me-south-1 – me-south-1 and me-central-1 are now (March 24, 2026) affected by military conflicts in the Middle East. me-south-1 is affected by the drone attack – https://web.archive.org/web/20260324134102/https://www.heise.de/en/news/AWS-New-disruptions-at-data-centers-in-Bahrain-after-drone-activity-11222079.html. Check https://status.aws.amazon.com/rss/multipleservices-me-south-1.rss for the current status.
  sa-east-1
)

IMAGES=(
)

# Configuration
linux_amd64_source_image_id="${1:-}"
linux_arm64_source_image_id="${1:-}"
windows_amd64_source_image_id="${2:-}"
ubuntu2404_amd64_source_image_id="${3:-}"
ubuntu2404_arm64_source_image_id="${3:-}"
windows2025_amd64_source_image_id="${4:-}"
ubuntu2604_amd64_source_image_id="${5:-}"
ubuntu2604_arm64_source_image_id="${5:-}"

source_region="${AWS_REGION}"
mapping_file="build/mappings.yml"

# Read the source images from meta-data if no arguments are provided
if [ $# -eq 0 ]; then
  linux_amd64_source_image_id=$(buildkite-agent meta-data get "linux_amd64_image_id")
  linux_arm64_source_image_id=$(buildkite-agent meta-data get "linux_arm64_image_id")
  windows_amd64_source_image_id=$(buildkite-agent meta-data get "windows_amd64_image_id")
  ubuntu2404_amd64_source_image_id=$(buildkite-agent meta-data get "ubuntu2404_amd64_image_id")
  ubuntu2404_arm64_source_image_id=$(buildkite-agent meta-data get "ubuntu2404_arm64_image_id")
  windows2025_amd64_source_image_id=$(buildkite-agent meta-data get "windows2025_amd64_image_id")
  ubuntu2604_amd64_source_image_id=$(buildkite-agent meta-data get "ubuntu2604_amd64_image_id")
  ubuntu2604_arm64_source_image_id=$(buildkite-agent meta-data get "ubuntu2604_arm64_image_id")
fi

# If we're not on the main branch or a tag build skip the copy
if [[ $BUILDKITE_BRANCH != main && $BUILDKITE_TAG != "$BUILDKITE_BRANCH" && ${COPY_TO_ALL_REGIONS:-false} != true ]]; then
  echo "--- Skipping AMI copy on non-main/tag branch " >&2
  mkdir -p "$(dirname "$mapping_file")"
  cat <<EOF >"$mapping_file"
Mappings:
  AWSRegion2AMI:
    ${AWS_REGION} : { linuxamd64: $linux_amd64_source_image_id, linuxarm64: $linux_arm64_source_image_id, windows: $windows_amd64_source_image_id, ubuntu2404amd64: $ubuntu2404_amd64_source_image_id, ubuntu2404arm64: $ubuntu2404_arm64_source_image_id, windows2025: ${windows2025_amd64_source_image_id:-''}, ubuntu2604amd64: ${ubuntu2604_amd64_source_image_id:-''}, ubuntu2604arm64: ${ubuntu2604_arm64_source_image_id:-''} }
EOF
  exit 0
fi

# Only GitHub release (tag) builds, or a release rebuild with TAG_IS_RELEASED,
# are releases. Main builds are published too, but aren't releases.
release_build=false
channel=branch
if [[ -n ${BUILDKITE_TAG:-} && $BUILDKITE_TAG == "$BUILDKITE_BRANCH" ]] || [[ ${TAG_IS_RELEASED:-false} == true ]]; then
  release_build=true
  channel=release
elif [[ $BUILDKITE_BRANCH == main ]]; then
  channel=main
fi

echo "--- Tagging AMIs as released"
if [[ $release_build == true ]]; then
  for image_id in "$linux_amd64_source_image_id" "$linux_arm64_source_image_id" "$windows_amd64_source_image_id" \
    "$ubuntu2404_amd64_source_image_id" "$ubuntu2404_arm64_source_image_id" "$windows2025_amd64_source_image_id" \
    "$ubuntu2604_amd64_source_image_id" "$ubuntu2604_arm64_source_image_id"; do
    if [[ -n "$image_id" ]]; then
      tag-ami "$image_id" "$source_region" IsReleased true
      tag-ami "$image_id" "$source_region" Channel release
    fi
  done
fi

echo "--- Tagging elastic ci stack release version"
echo "Note: the same AMI may be used in multiple versions of the elastic stack,"
echo "so we can't use the same tag key for each version."
echo
echo "These tags are generally useful metadata, but they're also used to prevent"
echo "AMIs for released versions from being garbage collected by our clean up scripts"
if [[ $BUILDKITE_TAG == "$BUILDKITE_BRANCH" || ${TAG_VERSION:-false} == true ]]; then
  tag-ami "$linux_amd64_source_image_id" "$source_region" "Version:${BUILDKITE_TAG}" true
  tag-ami "$linux_arm64_source_image_id" "$source_region" "Version:${BUILDKITE_TAG}" true
  tag-ami "$windows_amd64_source_image_id" "$source_region" "Version:${BUILDKITE_TAG}" true
  tag-ami "$ubuntu2404_amd64_source_image_id" "$source_region" "Version:${BUILDKITE_TAG}" true
  tag-ami "$ubuntu2404_arm64_source_image_id" "$source_region" "Version:${BUILDKITE_TAG}" true
  if [[ -n "$windows2025_amd64_source_image_id" ]]; then
    tag-ami "$windows2025_amd64_source_image_id" "$source_region" "Version:${BUILDKITE_TAG}" true
  fi
  if [[ -n "$ubuntu2604_amd64_source_image_id" ]]; then
    tag-ami "$ubuntu2604_amd64_source_image_id" "$source_region" "Version:${BUILDKITE_TAG}" true
  fi
  if [[ -n "$ubuntu2604_arm64_source_image_id" ]]; then
    tag-ami "$ubuntu2604_arm64_source_image_id" "$source_region" "Version:${BUILDKITE_TAG}" true
  fi
fi

echo "--- Checking if there is a previously copy in the cache bucket"
# Local calls without a 2025 or 26.04 AMI can still reuse the five-image cache key.
s3_mappings_cache=$(printf "s3://%s/mappings-%s-%s-%s-%s-%s%s%s%s-%s.yml" \
  "${BUILDKITE_AWS_STACK_BUCKET}" \
  "${linux_amd64_source_image_id}" \
  "${linux_arm64_source_image_id}" \
  "${windows_amd64_source_image_id}" \
  "${ubuntu2404_amd64_source_image_id}" \
  "${ubuntu2404_arm64_source_image_id}" \
  "${windows2025_amd64_source_image_id:+-$windows2025_amd64_source_image_id}" \
  "${ubuntu2604_amd64_source_image_id:+-$ubuntu2604_amd64_source_image_id}" \
  "${ubuntu2604_arm64_source_image_id:+-$ubuntu2604_arm64_source_image_id}" \
  "${BUILDKITE_BRANCH}")

if aws s3 cp "${s3_mappings_cache}" "$mapping_file"; then
  # A mapping cached before the windows2025 or ubuntu2604 keys existed lacks
  # them, and the template looks the keys up in every region. Add them empty.
  sed -e "/windows2025:/! s/ }\$/, windows2025: '' }/" \
    -e "/ubuntu2604amd64:/! s/ }\$/, ubuntu2604amd64: '', ubuntu2604arm64: '' }/" \
    "$mapping_file" >"$mapping_file.tmp"
  mv "$mapping_file.tmp" "$mapping_file"
  echo "--- Skipping AMI copy, was previously copied"
  exit 0
fi

echo "--- Copying images to other regions"

# Get the image names to copy to other regions
linux_amd64_source_image_name=$(get_image_name "$linux_amd64_source_image_id" "$source_region")
linux_amd64_tag_specifications=$(copy_tag_specifications "$linux_amd64_source_image_id" "$source_region")
linux_arm64_source_image_name=$(get_image_name "$linux_arm64_source_image_id" "$source_region")
linux_arm64_tag_specifications=$(copy_tag_specifications "$linux_arm64_source_image_id" "$source_region")
windows_amd64_source_image_name=$(get_image_name "$windows_amd64_source_image_id" "$source_region")
windows_amd64_tag_specifications=$(copy_tag_specifications "$windows_amd64_source_image_id" "$source_region")
ubuntu2404_amd64_source_image_name=$(get_image_name "$ubuntu2404_amd64_source_image_id" "$source_region")
ubuntu2404_amd64_tag_specifications=$(copy_tag_specifications "$ubuntu2404_amd64_source_image_id" "$source_region")
ubuntu2404_arm64_source_image_name=$(get_image_name "$ubuntu2404_arm64_source_image_id" "$source_region")
ubuntu2404_arm64_tag_specifications=$(copy_tag_specifications "$ubuntu2404_arm64_source_image_id" "$source_region")
if [[ -n "$windows2025_amd64_source_image_id" ]]; then
  windows2025_amd64_source_image_name=$(get_image_name "$windows2025_amd64_source_image_id" "$source_region")
  windows2025_amd64_tag_specifications=$(copy_tag_specifications "$windows2025_amd64_source_image_id" "$source_region")
fi
if [[ -n "$ubuntu2604_amd64_source_image_id" ]]; then
  ubuntu2604_amd64_source_image_name=$(get_image_name "$ubuntu2604_amd64_source_image_id" "$source_region")
  ubuntu2604_amd64_tag_specifications=$(copy_tag_specifications "$ubuntu2604_amd64_source_image_id" "$source_region")
fi
if [[ -n "$ubuntu2604_arm64_source_image_id" ]]; then
  ubuntu2604_arm64_source_image_name=$(get_image_name "$ubuntu2604_arm64_source_image_id" "$source_region")
  ubuntu2604_arm64_tag_specifications=$(copy_tag_specifications "$ubuntu2604_arm64_source_image_id" "$source_region")
fi

# Copy to all other regions
for region in "${ALL_REGIONS[@]}"; do
  if [[ $region != "$source_region" ]]; then
    echo "--- :linux: Copying Linux AMD64 $linux_amd64_source_image_id to $region" >&2
    IMAGES+=("$(copy_ami_to_region "$linux_amd64_source_image_id" "$source_region" "$region" "${linux_amd64_source_image_name}-${region}" "$linux_amd64_tag_specifications")")

    echo "--- :linux: Copying Linux ARM64 $linux_arm64_source_image_id to $region" >&2
    IMAGES+=("$(copy_ami_to_region "$linux_arm64_source_image_id" "$source_region" "$region" "${linux_arm64_source_image_name}-${region}" "$linux_arm64_tag_specifications")")

    echo "--- :windows: Copying Windows AMD64 $windows_amd64_source_image_id to $region" >&2
    IMAGES+=("$(copy_ami_to_region "$windows_amd64_source_image_id" "$source_region" "$region" "${windows_amd64_source_image_name}-${region}" "$windows_amd64_tag_specifications")")

    echo "--- :ubuntu: Copying Ubuntu AMD64 $ubuntu2404_amd64_source_image_id to $region" >&2
    IMAGES+=("$(copy_ami_to_region "$ubuntu2404_amd64_source_image_id" "$source_region" "$region" "${ubuntu2404_amd64_source_image_name}-${region}" "$ubuntu2404_amd64_tag_specifications")")

    echo "--- :ubuntu: Copying Ubuntu ARM64 $ubuntu2404_arm64_source_image_id to $region" >&2
    IMAGES+=("$(copy_ami_to_region "$ubuntu2404_arm64_source_image_id" "$source_region" "$region" "${ubuntu2404_arm64_source_image_name}-${region}" "$ubuntu2404_arm64_tag_specifications")")

    # Each region takes eight IMAGES slots; the Windows 2025 and Ubuntu 26.04
    # slots are empty when those images were not built
    if [[ -n "$windows2025_amd64_source_image_id" ]]; then
      echo "--- :windows: Copying Windows 2025 AMD64 $windows2025_amd64_source_image_id to $region" >&2
      IMAGES+=("$(copy_ami_to_region "$windows2025_amd64_source_image_id" "$source_region" "$region" "${windows2025_amd64_source_image_name}-${region}" "$windows2025_amd64_tag_specifications")")
    else
      IMAGES+=("")
    fi

    if [[ -n "$ubuntu2604_amd64_source_image_id" ]]; then
      echo "--- :ubuntu: Copying Ubuntu 26.04 AMD64 $ubuntu2604_amd64_source_image_id to $region" >&2
      IMAGES+=("$(copy_ami_to_region "$ubuntu2604_amd64_source_image_id" "$source_region" "$region" "${ubuntu2604_amd64_source_image_name}-${region}" "$ubuntu2604_amd64_tag_specifications")")
    else
      IMAGES+=("")
    fi

    if [[ -n "$ubuntu2604_arm64_source_image_id" ]]; then
      echo "--- :ubuntu: Copying Ubuntu 26.04 ARM64 $ubuntu2604_arm64_source_image_id to $region" >&2
      IMAGES+=("$(copy_ami_to_region "$ubuntu2604_arm64_source_image_id" "$source_region" "$region" "${ubuntu2604_arm64_source_image_name}-${region}" "$ubuntu2604_arm64_tag_specifications")")
    else
      IMAGES+=("")
    fi
  else
    IMAGES+=("$linux_amd64_source_image_id" "$linux_arm64_source_image_id" "$windows_amd64_source_image_id" "$ubuntu2404_amd64_source_image_id" "$ubuntu2404_arm64_source_image_id" "$windows2025_amd64_source_image_id" "$ubuntu2604_amd64_source_image_id" "$ubuntu2604_arm64_source_image_id")
  fi
done

# Write yaml preamble
mkdir -p "$(dirname "$mapping_file")"
cat <<EOF >"$mapping_file"
Mappings:
  AWSRegion2AMI:
EOF

echo "--- Waiting for AMIs to become available" >&2
for region in "${ALL_REGIONS[@]}"; do
  linux_amd64_image_id="${IMAGES[0]}"
  linux_arm64_image_id="${IMAGES[1]}"
  windows_amd64_image_id="${IMAGES[2]}"
  ubuntu2404_amd64_image_id="${IMAGES[3]}"
  ubuntu2404_arm64_image_id="${IMAGES[4]}"
  windows2025_amd64_image_id="${IMAGES[5]}"
  ubuntu2604_amd64_image_id="${IMAGES[6]}"
  ubuntu2604_arm64_image_id="${IMAGES[7]}"

  wait_for_ami_to_be_available "$linux_amd64_image_id" "$region" >&2

  # Make the linux AMI public if it's not the source image
  if [[ $linux_amd64_image_id != "$linux_amd64_source_image_id" ]]; then
    echo ":linux: Making Linux AMD64 ${linux_amd64_image_id} public" >&2
    make_ami_public "$linux_amd64_image_id" "$region"
  fi

  wait_for_ami_to_be_available "$linux_arm64_image_id" "$region" >&2

  # Make the linux ARM AMI public if it's not the source image
  if [[ $linux_arm64_image_id != "$linux_arm64_source_image_id" ]]; then
    echo ":linux: Making Linux ARM64 ${linux_arm64_image_id} public" >&2
    make_ami_public "$linux_arm64_image_id" "$region"
  fi

  wait_for_ami_to_be_available "$windows_amd64_image_id" "$region" >&2

  # Make the windows AMI public if it's not the source image
  if [[ $windows_amd64_image_id != "$windows_amd64_source_image_id" ]]; then
    echo ":windows: Making Windows AMD64 ${windows_amd64_image_id} public" >&2
    make_ami_public "$windows_amd64_image_id" "$region"
  fi

  wait_for_ami_to_be_available "$ubuntu2404_amd64_image_id" "$region" >&2

  # Make the ubuntu AMI public if it's not the source image
  if [[ $ubuntu2404_amd64_image_id != "$ubuntu2404_amd64_source_image_id" ]]; then
    echo ":ubuntu: Making Ubuntu AMD64 ${ubuntu2404_amd64_image_id} public" >&2
    make_ami_public "$ubuntu2404_amd64_image_id" "$region"
  fi

  wait_for_ami_to_be_available "$ubuntu2404_arm64_image_id" "$region" >&2

  # Make the ubuntu ARM AMI public if it's not the source image
  if [[ $ubuntu2404_arm64_image_id != "$ubuntu2404_arm64_source_image_id" ]]; then
    echo ":ubuntu: Making Ubuntu ARM64 ${ubuntu2404_arm64_image_id} public" >&2
    make_ami_public "$ubuntu2404_arm64_image_id" "$region"
  fi

  if [[ -n "$windows2025_amd64_image_id" ]]; then
    wait_for_ami_to_be_available "$windows2025_amd64_image_id" "$region" >&2

    # Make the windows 2025 AMI public if it's not the source image
    if [[ $windows2025_amd64_image_id != "$windows2025_amd64_source_image_id" ]]; then
      echo ":windows: Making Windows 2025 AMD64 ${windows2025_amd64_image_id} public" >&2
      make_ami_public "$windows2025_amd64_image_id" "$region"
    fi
  fi

  if [[ -n "$ubuntu2604_amd64_image_id" ]]; then
    wait_for_ami_to_be_available "$ubuntu2604_amd64_image_id" "$region" >&2

    # Make the ubuntu 26.04 AMI public if it's not the source image
    if [[ $ubuntu2604_amd64_image_id != "$ubuntu2604_amd64_source_image_id" ]]; then
      echo ":ubuntu: Making Ubuntu 26.04 AMD64 ${ubuntu2604_amd64_image_id} public" >&2
      make_ami_public "$ubuntu2604_amd64_image_id" "$region"
    fi
  fi

  if [[ -n "$ubuntu2604_arm64_image_id" ]]; then
    wait_for_ami_to_be_available "$ubuntu2604_arm64_image_id" "$region" >&2

    # Make the ubuntu 26.04 ARM AMI public if it's not the source image
    if [[ $ubuntu2604_arm64_image_id != "$ubuntu2604_arm64_source_image_id" ]]; then
      echo ":ubuntu: Making Ubuntu 26.04 ARM64 ${ubuntu2604_arm64_image_id} public" >&2
      make_ami_public "$ubuntu2604_arm64_image_id" "$region"
    fi
  fi

  # Write yaml to file
  echo "    $region : { linuxamd64: $linux_amd64_image_id, linuxarm64: $linux_arm64_image_id, windows: $windows_amd64_image_id, ubuntu2404amd64: $ubuntu2404_amd64_image_id, ubuntu2404arm64: $ubuntu2404_arm64_image_id, windows2025: ${windows2025_amd64_image_id:-''}, ubuntu2604amd64: ${ubuntu2604_amd64_image_id:-''}, ubuntu2604arm64: ${ubuntu2604_arm64_image_id:-''} }" >>"$mapping_file"

  # Shift off the processed images
  IMAGES=("${IMAGES[@]:8}")
done

echo "--- Uploading mapping to s3 cache"
aws s3 cp "$mapping_file" "${s3_mappings_cache}"
