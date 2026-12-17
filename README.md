<h1><img alt="Elastic CI Stack for AWS" src="images/banner.png?raw=true"></h1>

> [!WARNING]
> Elastic CI Stack for AWS v7 is now available. New features will only be developed and released for v7, and will not be backported to v6. Security fixes will continue to be backported to v6. See the [v6 to v7 upgrade guide](https://buildkite.com/docs/agent/self-hosted/aws/elastic-ci-stack/ec2-linux-and-windows/v6-v7-upgrade-guide) for details on migrating.

[![Build status](https://badge.buildkite.com/d178ab942e2f606a83e79847704648437d82a9c5fdb434b7ae.svg?branch=main)](https://buildkite.com/buildkite-aws-stack/buildkite-aws-stack/builds/latest?branch=main)

## Buildkite Elastic CI Stack for AWS

> [!NOTE]
> Prefer Terraform? See [terraform-buildkite-elastic-ci-stack-for-aws](https://github.com/buildkite/terraform-buildkite-elastic-ci-stack-for-aws)

[Buildkite](https://buildkite.com/) provides a platform for running fast, secure, and scalable continuous integration pipelines on your own infrastructure.

The Buildkite Elastic CI Stack for AWS gives you a private, autoscaling [Buildkite Agent](https://buildkite.com/docs/agent) cluster. Use it to parallelize large test suites across thousands of nodes, run tests and deployments for Linux or Windows based services and apps, or run AWS ops tasks.

## Getting started

Learn more about the Elastic CI Stack for AWS and how to get started with it from the Buildkite Docs:

- [Elastic CI Stack for AWS overview](https://buildkite.com/docs/agent/v3/aws/elastic-ci-stack) page, for a summary of the stack's architecture and supported features.
- [Linux and Windows setup for the Elastic CI Stack for AWS](https://buildkite.com/docs/agent/v3/aws/elastic-ci-stack/ec2-linux-and-windows/setup) page for a step-by-step guide on how to set up the Elastic CI Stack in AWS for these operating systems.

A [list of recommended resources](#recommended-reading) provides links to other pages in the Buildkite Docs for more detailed information.

Alternatively, jump straight in:

[![Launch AWS Stack](https://cdn.rawgit.com/buildkite/cloudformation-launch-stack-button-svg/master/launch-stack.svg)](https://console.aws.amazon.com/cloudformation/home#/stacks/new?stackName=buildkite&templateURL=https://s3.amazonaws.com/buildkite-aws-stack/latest/aws-stack.yml)

The current release is ![](https://img.shields.io/github/release/buildkite/elastic-ci-stack-for-aws.svg). See [Releases](https://github.com/buildkite/elastic-ci-stack-for-aws/releases) for older releases.

> Although the stack creates its own VPC by default, Buildkite highly recommends following best practices by setting up a separate development AWS account and using role switching and consolidated billing — see the [Delegate Access Across AWS Accounts tutorial](http://docs.aws.amazon.com/IAM/latest/UserGuide/tutorial_cross-account-with-roles.html) for more information.

If you want to use the [AWS CLI](https://aws.amazon.com/cli/), download [`config.json.example`](config.json.example), rename it to `config.json`, update it with your agent token, then run the below AWS CLI command to create the AWS CloudFormation stack:

```bash
aws cloudformation create-stack \
  --output text \
  --stack-name buildkite \
  --template-url "https://s3.amazonaws.com/buildkite-aws-stack/latest/aws-stack.yml" \
  --capabilities CAPABILITY_IAM CAPABILITY_NAMED_IAM CAPABILITY_AUTO_EXPAND \
  --parameters "$(cat config.json)"
```

## Security

This repository hasn't been reviewed by security researchers. Therefore, exercise caution and careful thought with what credentials you make available to your builds.

Anyone with commit access to your codebase (including third-party pull-requests if you've enabled them in Buildkite) will have access to your secrets bucket files.

Also, keep in mind the EC2 HTTP metadata server is available from within builds, which means builds act with the same IAM permissions as the instance.

### Limiting CloudFormation Permissions

By default, CloudFormation will operate using the permissions granted to the identity of the credentials used to initiate a stack deployment or update.

If you want to explicitly specify which actions CloudFormation can perform on your behalf, you can either create your stack using credentials for an IAM identity with limited permissions, or provide an [AWS CloudFormation service role](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-iam-servicerole.html).

🧑‍🔬 [templates/service-role.yml](templates/service-role.yml) template contains an experimental service role and set of IAM Policies that list the IAM Actions necessary to create, update, and delete a CloudFormation Stack created with the Buildkite Elastic CI Stack template. The role created by this template is currently being tested, but it has not been tested enough to be depended on. There are likely to be missing permissions for some stack parameter permutations.

```bash
aws cloudformation deploy --template-file templates/service-role.yml --stack-name buildkite-elastic-ci-stack-service-role --region us-east-1 --capabilities CAPABILITY_IAM
```

### Limiting ECR pull-through cache permissions

If `ECRAccessPolicy` is `readonly-pullthrough` or `poweruser-pullthrough`, set `ECRPullThroughRepositoryPrefix` to limit cache population to one namespace in the stack's AWS account and Region. For example, `docker-hub` includes `docker-hub/library/alpine` but excludes `docker-hub-private/library/alpine`. Leave the prefix empty to keep access to all repositories.

This setting only limits the inline cache permissions on the agent role that the stack creates. Other policies can still allow agents to read cached images or push images outside the namespace. Allow time for IAM changes to propagate after updating the stack.

For multiple namespaces, set `ECRAccessPolicy` to `readonly` or `poweruser` instead. Use `ManagedPolicyARNs` to attach a customer-managed policy that grants `ecr:CreateRepository`, `ecr:BatchImportUpstreamImage`, and `ecr:GetImageCopyStatus` on the repository ARNs for those namespaces.

### Post-quantum key exchange

The AMIs use hybrid post-quantum key exchange where the operating system supports it. Classical algorithms stay enabled for peers without post-quantum support.

| Operating system | SSH (git over SSH) | Host TLS |
|---|---|---|
| Amazon Linux 2023 | ML-KEM | ML-KEM in OpenSSL, GnuTLS and NSS |
| Ubuntu 24.04 LTS | sntrup761 | None. OpenSSL 3.0 has no ML-KEM. |
| Ubuntu 26.04 LTS | ML-KEM | ML-KEM in OpenSSL |
| Windows Server 2025 | ML-KEM (Git for Windows OpenSSH) | ML-KEM in Schannel |
| Windows Server 2022 | ML-KEM (Git for Windows OpenSSH) | None. Schannel has no ML-KEM. |

The Amazon Linux 2023 AMIs enable the `PQ` [crypto policy sub-policy](https://docs.aws.amazon.com/linux/al2023/ug/crypto-policies-pq.html). The Windows Server 2025 AMIs enable the `x25519_mlkem768` Schannel TLS group. Git for Windows uses Schannel for HTTPS, so this also covers git over HTTPS. The Ubuntu 26.04 LTS AMIs need no configuration: OpenSSH 10.2 and OpenSSL 3.5 use ML-KEM by default.

The hybrid key share makes the TLS ClientHello larger. Some older proxies and TLS-inspecting firewalls fail on it. If your instances run behind one, set the `EnablePostQuantumKeyExchange` parameter to `false`. Instances then turn post-quantum key exchange off at boot, before they download anything.

This parameter only reverts the Amazon Linux 2023 and Windows Server 2025 settings above. It does not change Ubuntu 26.04 LTS, which keeps its ML-KEM defaults. The AWS CLI bundles its own OpenSSL and sends an ML-KEM key share whatever this parameter is set to. The stack uses the AWS CLI to read the agent token from SSM and to fetch `s3://` URLs. If your proxy fails on that traffic, give your instances a path to AWS that skips the proxy, such as VPC endpoints for SSM and S3.

## Experimental Resource Limits

The Elastic CI Stack includes configurable systemd resource limits to prevent resource exhaustion. These limits can be configured using CloudFormation parameters:

| Parameter                          | Description                                            | Default |
|------------------------------------|--------------------------------------------------------|---------|
| `ExperimentalEnableResourceLimits` | Enable systemd resource limits for the Buildkite agent | `false` |
| `ResourceLimitsMemoryHigh`         | MemoryHigh limit (e.g., '90%' or '4G')                 | `90%`   |
| `ResourceLimitsMemoryMax`          | MemoryMax limit (e.g., '90%' or '4G')                  | `90%`   |
| `ResourceLimitsMemorySwapMax`      | MemorySwapMax limit (e.g., '90%' or '4G')              | `90%`   |
| `ResourceLimitsCPUWeight`          | CPU weight (1-10000)                                   | `100`   |
| `ResourceLimitsCPUQuota`           | CPU quota (e.g., '90%')                                | `90%`   |
| `ResourceLimitsIOWeight`           | I/O weight (1-10000)                                   | `80`    |

### Example Configuration

To enable resource limits with custom values, include these parameters in your CloudFormation template or config file:

```yaml
{
  "Parameters": {
    "ExperimentalEnableResourceLimits": "true",
    "ResourceLimitsMemoryHigh": "80%",
    "ResourceLimitsMemoryMax": "85%",
    "ResourceLimitsMemorySwapMax": "90%",
    "ResourceLimitsCPUWeight": "100",
    "ResourceLimitsCPUQuota": "85%",
    "ResourceLimitsIOWeight": "75"
  }
}
```

### Notes
- Resource limits are disabled by default
- Values can be specified as percentages or absolute values (for memory-related parameters)

## Agent watchdog

Buildkite marks agents that stop sending heartbeats as lost and fails their running jobs. On Linux, a watchdog powers off the instance after three minutes without an agent health notification. The Auto Scaling group replaces it, maintaining desired capacity.

Agent service failures and out-of-memory kills within the service also trigger instance replacement, interrupting all jobs on that instance. Normal graceful shutdown lets running jobs finish.

## Instance launch protection

Linux and Windows instances remain in Auto Scaling's `Pending:Wait` state until bootstrap finishes configuration, starts the required services, and successfully starts the Buildkite Agent service. Bootstrap then completes the launch hook with `CONTINUE`. This checks service startup, not agent registration with the Buildkite API or ongoing agent health.

`LinuxLaunchTimeout` and `WindowsLaunchTimeout` each default to 900 seconds (15 minutes), with a range of 30–7200 seconds. The budget includes OS setup and bootstrap, including Linux storage, Docker, seed downloads, and customer bootstrap scripts. There are no automatic heartbeats to extend it. If bootstrap never runs, hangs, or cannot complete the launch hook, Auto Scaling abandons the launch when the hook times out. Bootstrap also attempts to abandon failed launches explicitly.

Use the template and AMI from the same release. This also applies to custom AMIs supplied through `ImageId` or `ImageIdParameter`: older Linux or Windows installers that do not acknowledge the hook will have their launches abandoned. A new Linux installer used without hook inputs retains the older template's signaling behavior.

The separate CloudFormation creation timeout defaults to five minutes on Linux (15 minutes with `GitMirrorSeedBucket`) and 30 minutes on Windows. Override it with `InstanceCreationTimeout`. A confirmed successful launch sends a CloudFormation success signal. A failed hook-protected launch does not send a failure signal, allowing a replacement to succeed while CloudFormation is still waiting. This changes Linux's previous per-instance failure signaling. Persistent failures eventually fail the deployment; these timeouts are not a wall-clock limit on creation or rollback.

Bootstrap records configuration status in `/var/log/elastic-stack-bootstrap-status` on Linux and `C:\buildkite-agent\elastic-stack-bootstrap-status` on Windows. A repeated installer invocation skips completed configuration and reconciles launch acknowledgment; it rejects incomplete configuration rather than resuming it. Linux still runs storage and Docker preparation on each boot. This is not a reboot recovery mechanism: existing agent shutdown handling can request instance termination.

After the agent starts, acknowledgment or success-signal errors do not explicitly retire it. An unacknowledged launch still times out, however, and can interrupt jobs the agent accepted while in `Pending:Wait`.

If supplying `InstanceRoleARN`, grant `autoscaling:CompleteLifecycleAction` for the stack's Auto Scaling group, in addition to the existing instance-role permissions, including `autoscaling:DescribeAutoScalingInstances`. The stack-created role includes these permissions. Permissions boundaries and network access must also allow the Auto Scaling API calls; private subnets need appropriate outbound connectivity or an Auto Scaling VPC endpoint.

## Scheduled Scaling

The Elastic CI Stack supports time-based scaling to automatically adjust the minimum number of instances based on your team's working hours. This feature helps optimize costs by scaling down during off-hours while allowing users the ability to proactively scale up capacity ahead of expected increasing capacity requirements.

### Configuration Parameters

| Parameter                | Description                                          | Default              |
|--------------------------|------------------------------------------------------|----------------------|
| `EnableScheduledScaling` | Enable scheduled scaling actions                     | `false`              |
| `ScheduleTimezone`       | Timezone for scheduled actions                       | `UTC`                |
| `ScaleUpSchedule`        | Cron expression for scaling up                       | `0 8 * * MON-FRI`    |
| `ScaleUpMinSize`         | MinSize when scaling up                              | `1`                  |
| `ScaleDownSchedule`      | Cron expression for scaling down                     | `0 18 * * MON-FRI`   |
| `ScaleDownMinSize`       | MinSize when scaling down                            | `0`                  |

### Example Configuration

To enable scheduled scaling that maintains a minimum of 10 ASG instances during business hours (8 AM - 6 PM, Eastern Time) and 2 ASG instances during off-hours:

```json
{
  "Parameters": {
    "EnableScheduledScaling": "true",
    "ScheduleTimezone": "America/New_York",
    "ScaleUpSchedule": "0 8 * * MON-FRI",
    "ScaleUpMinSize": "10",
    "ScaleDownSchedule": "0 18 * * MON-FRI",
    "ScaleDownMinSize": "2"
  }
}
```

### Schedule Format

Scheduled scaling uses [AWS Auto Scaling cron expressions](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-scheduled-scaling.html#scheduled-scaling-cron) with the format:
```
minute hour day-of-month month day-of-week
```

Common examples:
- `0 8 * * MON-FRI` - 8:00 AM on weekdays
- `0 18 * * MON-FRI` - 6:00 PM on weekdays
- `0 9 * * SAT` - 9:00 AM on Saturdays
- `30 7 * * 1-5` - 7:30 AM Monday through Friday (using numbers)

### Timezone Support

The `ScheduleTimezone` parameter supports [IANA timezone names](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-scheduled-scaling.html#scheduled-scaling-timezone) such as:
- `America/New_York` (Eastern Time)
- `America/Los_Angeles` (Pacific Time)
- `Europe/London` (Greenwich Mean Time)
- `Asia/Tokyo` (Japan Standard Time)
- `UTC` (Coordinated Universal Time)

## Development

To get started with customizing your own stack, or contributing fixes and features:

```bash
# Checkout all submodules
git submodule update --init --recursive

# Build all AMIs and render a cloud formation template - this requires AWS credentials (in the ENV)
# to build an AMI with packer
make build

# To create a new stack on AWS using the local template
make create-stack

# You can use any of the AWS* environment variables that the aws-cli supports
AWS_PROFILE="some-profile" make create-stack

# You can also use aws-vault or similar
aws-vault exec some-profile -- make create-stack
```

To deploy a published template without building a local template, set `TEMPLATE_URL` with either `create-stack` or `update-stack`. Both targets still read stack parameters from `config.json`. Quote the URL, especially when using a signed URL with `&` query separators:

```bash
make update-stack STACK_NAME=my-stack \
  TEMPLATE_URL='https://s3.amazonaws.com/buildkite-aws-stack/latest/aws-stack.yml'
```

Templates under `main/` are built from unreleased commits on the main branch. Use them only for testing: their AMIs aren't kept like release AMIs and may be removed.

If you need to build your own AMIs (because you've changed something in the
`packer` directory), run `make packer` with AWS credentials in your shell environment.

The build process is now two steps:
1.  **Base AMI:** A base AMI is created with the latest OS updates. This image is cached and only rebuilt when the underlying OS or configuration changes.
2.  **Final AMI:** The final AMI is built on top of the base AMI, installing the Buildkite agent and other software. This makes final builds faster and more consistent.

By default, AMIs are built as private. You can control AMI visibility and build location using these variables:

- `AMI_PUBLIC` - Set to `true` to make AMIs publicly accessible to all AWS users, or `false` (default) for private AMIs.
- `AMI_USERS` - A comma-separated list of AWS account IDs that should have access to private AMIs (ignored when `AMI_PUBLIC=true`).
- `AWS_REGION` - The AWS region where AMIs should be built (defaults to `us-east-1`).

```bash
# Build private AMIs (default - recommended for security)
make packer

# Build public AMIs (available to all AWS users)
make packer AMI_PUBLIC=true

# Build private AMIs with access for specific AWS accounts
make packer AMI_USERS="123456789012,987654321098,555666777888"

# Combined: private AMIs with specific account access in a different region
make packer AMI_PUBLIC=false AMI_USERS="123456789012,987654321098" AWS_REGION=us-west-2
```

This will create AMIs for the following platforms in your account's `us-east-1` region (or the region specified by `AWS_REGION`):

- Linux (64-bit x86)
- Linux (64-bit Arm)
- Ubuntu 24.04 (64-bit x86)
- Ubuntu 24.04 (64-bit Arm)
- Ubuntu 26.04 (64-bit x86)
- Ubuntu 26.04 (64-bit Arm)
- Windows Server 2022 (64-bit x86)
- Windows Server 2025 (64-bit x86)

If you only need a subset, invoke the specific targets to skip the rest:

```bash
# Linux amd64 (x86_64)
make packer-base-linux-amd64.output packer-linux-amd64.output

# Linux arm64
make packer-base-linux-arm64.output packer-linux-arm64.output

# Both Linux architectures
make packer-base-linux-amd64.output packer-linux-amd64.output \
     packer-base-linux-arm64.output packer-linux-arm64.output

# Ubuntu 24.04 amd64 (x86_64)
make packer-base-ubuntu2404-amd64.output packer-ubuntu2404-amd64.output

# Ubuntu 24.04 arm64
make packer-base-ubuntu2404-arm64.output packer-ubuntu2404-arm64.output

# Ubuntu 26.04 amd64 (x86_64)
make packer-base-ubuntu2604-amd64.output packer-ubuntu2604-amd64.output

# Ubuntu 26.04 arm64
make packer-base-ubuntu2604-arm64.output packer-ubuntu2604-arm64.output

# Windows Server 2022
make packer-base-windows-amd64.output packer-windows-amd64.output

# Windows Server 2025
make packer-base-windows2025-amd64.output packer-windows2025-amd64.output
```

To test a Linux instance type with local NVMe instance storage, such as `c8id.xlarge`, set both `InstanceTypes` and `EnableInstanceStorage` in `config.json`:

```json
[
  {
    "ParameterKey": "BuildkiteAgentToken",
    "ParameterValue": "<insert-your-token>"
  },
  {
    "ParameterKey": "InstanceTypes",
    "ParameterValue": "c8id.xlarge"
  },
  {
    "ParameterKey": "EnableInstanceStorage",
    "ParameterValue": "true"
  }
]
```

When enabled on Linux, available NVMe instance storage is mounted at `/mnt/ephemeral`, and the Buildkite builds path is bind-mounted from `/mnt/ephemeral/builds` to `/var/lib/buildkite-agent/builds`. When git-mirrors are also enabled, the git-mirrors path is bind-mounted from `/mnt/ephemeral/git-mirrors` to `/var/lib/buildkite-agent/git-mirrors`.

**Security Note:** Making AMIs public (`AMI_PUBLIC=true`) can expose any secrets accidentally baked into the image. The default private setting helps prevent accidental exposure of sensitive information.

### Windows image build access

To attach an existing instance profile to the temporary Windows build instances, export
`PKR_VAR_iam_instance_profile` before running the Windows Makefile targets:

```bash
export PKR_VAR_iam_instance_profile=your-ssm-instance-profile
make packer-base-windows-amd64.output packer-windows-amd64.output
```

For Session Manager access, the profile's role must trust EC2 and grant SSM permissions
(for example, using `AmazonSSMManagedInstanceCore`). The Packer caller needs
`iam:GetInstanceProfile` on the profile and `iam:PassRole` on its role. The instance
also needs a running SSM Agent and network access to the SSM endpoints. Packer still
uses WinRM; the profile is not part of the resulting AMI.

The profile is optional for local builds. Windows CI builds use `packer-ssm`, which
must exist in the build account before the builds run.

### Release builds

Branch and PR builds use `if_changed` to select affected AMI builds and tests.
Pushing a release tag builds and tests all final AMIs and publishes the
CloudFormation template. Unchanged base AMIs reuse the cached builds from `main`.

The Amazon Linux 2023 test steps save each AMI's booted kernel, its installed packages,
and the CVEs `dnf updateinfo` reports fixed in those packages, with the advisory that lists
each one. The publish step copies them next to the template as
`security-fixes-linux-<arch>.txt`. The files list what Amazon Linux had published when the
AMI was tested; it also publishes advisories after a package ships, so a missing CVE is not
proof the fix is missing.

Run after the release build has passed, `.buildkite/scripts/generate-changelog.sh` adds a
`### Security` line with both booted kernels and links to the files, and a collapsed list of
the CVEs the files list that the previous release's did not. A release with the previous
release's kernels and no newly listed CVEs gets no line. A newly listed CVE can be one
Amazon Linux published after the previous release was tested, so it does not mean this
release introduced the fix.

Windows Server 2022 and 2025 use the same change filters. The weekly `main` build
refreshes both private base AMIs without building or publishing final AMIs.

## Support Policy

We provide support for security and bug fixes on the current major release (v7) only.
Security fixes will also be backported to v6. New features and non-security bug
fixes will not be backported to v6.

If there are any changes in the main branch since the last tagged release, we
aim to publish a new tagged release of this template at the end of each month.

Builds of the main branch publish templates under `main/` in the template bucket,
including one per commit (`main/<commit>.aws-stack.yml`). These are pre-release
builds for testing, not supported releases. Their AMIs become eligible for removal
when they're more than 60 days old and no one has launched an instance from them
in the last 60 days. Once the cleaner removes an AMI, templates that reference it
can no longer launch new instances from it. Use a tagged release, such as
`latest/aws-stack.yml`, for production.

### AWS Regions

Buildkite:

- Supports all AWS Regions, except China and US GovCloud.
- Aims to support new regions within one month of general availability.

### Operating Systems

Buildkite builds and deploys the following AMIs to all our supported regions:

- Amazon Linux 2023 (64-bit x86)
- Amazon Linux 2023 (64-bit Arm)
- Ubuntu 24.04 LTS (64-bit x86)
- Ubuntu 24.04 LTS (64-bit Arm)
- Ubuntu 26.04 LTS (64-bit x86)
- Ubuntu 26.04 LTS (64-bit Arm)
- Windows Server 2022 (64-bit x86)
- Windows Server 2025 (64-bit x86)

Amazon Linux 2023 is the default for Linux instances. To run Ubuntu instead, set
the `LinuxDistribution` parameter to `ubuntu2404` for Ubuntu 24.04 LTS or
`ubuntu2604` for Ubuntu 26.04 LTS.

Ubuntu 26.04 LTS x86 images are built for the x86-64-v3 microarchitecture level,
so Canonical does not support them on the previous generation M1, M2, M3, M4, C1,
C3, C4, R3, R4, I2, G3, P2, P3 and P3dn instance families (see the
[Ubuntu 26.04 LTS release notes](https://documentation.ubuntu.com/release-notes/26.04/summary-for-lts-users/#amazon-web-services-aws)).
Ubuntu 26.04 LTS also replaces `sudo` with `sudo-rs` and most GNU core utilities
with their Rust implementations, so test build scripts and any
`BuildkiteAdditionalSudoPermissions` rules before moving a queue to it.

Windows Server 2022 is the default for Windows instances. To run Windows Server 2025
instead, set the `WindowsServerVersion` parameter to `2025`. The Windows Server 2025
AMIs boot in UEFI mode, so they need a Nitro-based instance type that supports UEFI.
Xen-based and bare metal instance types are not supported. A Windows Server 2025
instance runs both `ltsc2025` and `ltsc2022` container images with process isolation
(see Microsoft's [Windows container version compatibility](https://learn.microsoft.com/en-us/virtualization/windowscontainers/deploy-containers/version-compatibility)).

### Buildkite Agent

The [latest released](https://s3.amazonaws.com/buildkite-aws-stack/latest/aws-stack.yml) Elastic CI Stack template
tracks the latest Buildkite Agent release.

You may wish to preview any updates to your stack from this template
[using a CloudFormation Stack Change Set](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-changesets.html)
to decide whether to apply it. See the [Elastic CI Stack v7 upgrade guide](docs/upgrading-to-v7.md) before upgrading from stack v6.

## Recommended reading

Following on from the [Getting started](#getting-started) pages above, to gain a better understanding of how Elastic CI Stack works and how to use it most effectively and securely, see the following resources:

- [Buildkite Agents in AWS overview](https://buildkite.com/docs/agent/v3/aws)
- [Template parameters](https://buildkite.com/docs/agent/v3/aws/elastic-ci-stack/ec2-linux-and-windows/template-parameters)
- [Using AWS Secrets Manager](https://buildkite.com/docs/agent/v3/aws/elastic-ci-stack/ec2-linux-and-windows/secrets-manager)
- [VPC design](https://buildkite.com/docs/agent/v3/aws/architecture/vpc)
- [CloudFormation service role](https://buildkite.com/docs/agent/v3/aws/elastic-ci-stack/ec2-linux-and-windows/cloudformation-service-role)

## Questions and support

Feel free to drop an email to support@buildkite.com with questions. It'll also help us if you can provide the following details:

```bash
# List your stack parameters
aws cloudformation describe-stacks --stack-name MY_STACK_NAME \
  --query 'Stacks[].Parameters[].[ParameterKey,ParameterValue]' --output table
```

### Collect logs from CloudWatch

Provide Buildkite with logs from CloudWatch Logs:

```bash
/buildkite/elastic-stack/{instance-id}
/buildkite/system/{instance-id}
```

Windows also collects EC2Launch v2 activity in `/buildkite/EC2Launch`, user data output in `/buildkite/EC2Launch/UserdataExecution`, user data errors in `/buildkite/EC2Launch/UserdataExecution/error`, and CloudWatch agent diagnostics in `/buildkite/cloudwatch-agent`. Each uses the instance ID as the log stream name. The bootstrap log in `/buildkite/elastic-stack` includes standard output, errors, and diagnostic streams, encoded as UTF-8.

Windows user data attempts to start CloudWatch logging before bootstrap. On a bootstrap failure, it allows ten seconds for log collection before attempting to abandon the launch. Delivery is best-effort: an unavailable CloudWatch endpoint, a launch timeout, or abrupt instance termination can still prevent logs from uploading. User data output and error collectors follow the newest matching EC2Launch temporary files; generated user data scripts are not collected because they can contain credentials.

### Collect logs via script

[`utils/log-collector`](utils/log-collector) pulls your stack's CloudWatch logs into a tarball you can send to support.

```bash
# Lambda and ASG logs
./utils/log-collector -s my-stack-name

# Add a specific instance's logs too
./utils/log-collector -s my-stack-name -i i-0123456789abcdef0
```

You'll need the AWS CLI set up with credentials for the account the stack runs in. It only reads (CloudFormation, Lambda, CloudWatch Logs and Auto Scaling), so a read-only role is fine. Run it with `-h` for the other flags.

If a source has no logs you'll get a `.EMPTY` file instead of a `.log`, and a failed one leaves a `.ERROR` file. Whatever went wrong is also listed in `COLLECTION-ERRORS.txt`.

You can also visit our [Forum](https://forum.buildkite.community) and post a question in the [Elastic CI Stack for AWS](https://forum.buildkite.community/c/elastic-ci-stack-for-aws/) section!

## Licence

See [Licence.md](Licence.md) (MIT)
