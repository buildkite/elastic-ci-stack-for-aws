packer {
  required_plugins {
    amazon = {
      source  = "github.com/hashicorp/amazon"
      version = "= 1.3.2"
    }
  }
}

variable "arch" {
  type    = string
  default = "x86_64"
}

variable "os_distro" {
  type        = string
  description = "Base Linux distribution to build on: amazonlinux2023, ubuntu2404 or ubuntu2604."
  default     = "amazonlinux2023"
}

variable "instance_type" {
  type    = string
  default = "m7a.xlarge"
}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "build_number" {
  type    = string
  default = "none"
}

variable "is_released" {
  type    = bool
  default = false
}

variable "ami_public" {
  type        = bool
  description = "Whether to make the AMI publicly available to all AWS users. Defaults to false for security."
  default     = false
}

variable "ami_users" {
  type        = list(string)
  description = "List of AWS account IDs that should have access to the AMI when ami_public is false."
  default     = []
}

variable "cis_source_ami" {
  type        = string
  description = "When set, use this CIS-hardened AMI as the source instead of the standard AL2023 AMI lookup."
  default     = ""
}

# Latest minimal Amazon Linux 2023 image for the given arch. AWS publishes a
# minimal AMI per kernel line (6.1, 6.12, 6.18) in each release, so pin the
# kernel line; otherwise most_recent picks whichever was registered last.
data "amazon-ami" "al2023" {
  filters = {
    architecture        = var.arch
    name                = "al2023-ami-minimal-*-kernel-6.12-*"
    virtualization-type = "hvm"
  }
  most_recent = true
  owners      = ["amazon"]
  region      = var.region
}

# Latest Ubuntu image for the given arch: 26.04 (Resolute) for ubuntu2604,
# otherwise 24.04 (Noble). Ubuntu AMI names use amd64/arm64 whereas var.arch is
# x86_64/arm64. Owner 099720109477 is Canonical.
data "amazon-ami" "ubuntu" {
  filters = {
    architecture        = var.arch
    name                = "ubuntu/images/hvm-ssd*/ubuntu-${var.os_distro == "ubuntu2604" ? "resolute-26.04" : "noble-24.04"}-${var.arch == "x86_64" ? "amd64" : "arm64"}-server-*"
    virtualization-type = "hvm"
  }
  most_recent = true
  owners      = ["099720109477"]
  region      = var.region
}

locals {
  # Keep uploads visible if /tmp is mounted as tmpfs during provisioning.
  staging_dir = "/var/tmp/packer"

  # CIS is a hardened AL2023 variant selected via cis_source_ami; when set it
  # overrides the standard per-distro AMI lookup and naming below.
  is_cis = var.cis_source_ami != ""

  os_distro_name = {
    amazonlinux2023 = "Amazon Linux 2023"
    ubuntu2404      = "Ubuntu 24.04"
    ubuntu2604      = "Ubuntu 26.04"
  }
  distro_source_ami = {
    amazonlinux2023 = data.amazon-ami.al2023.id
    ubuntu2404      = data.amazon-ami.ubuntu.id
    ubuntu2604      = data.amazon-ami.ubuntu.id
  }
  ssh_username = {
    amazonlinux2023 = "ec2-user"
    ubuntu2404      = "ubuntu"
    ubuntu2604      = "ubuntu"
  }
  # Ubuntu root volume is /dev/sda1; AL2023 is /dev/xvda
  root_device_name = {
    amazonlinux2023 = "/dev/xvda"
    ubuntu2404      = "/dev/sda1"
    ubuntu2604      = "/dev/sda1"
  }

  source_ami = local.is_cis ? var.cis_source_ami : local.distro_source_ami[var.os_distro]
  ami_prefix = local.is_cis ? "buildkite-base-cis-linux" : "buildkite-base-linux-${var.os_distro}"
  ami_desc   = local.is_cis ? "Buildkite Golden Base (CIS AL2023 w/ docker)" : "Buildkite Golden Base (${local.os_distro_name[var.os_distro]} w/ docker)"
  os_version = local.is_cis ? "CIS Amazon Linux 2023" : local.os_distro_name[var.os_distro]
  component  = local.is_cis ? "buildkite-base-cis" : "buildkite-base"
}

source "amazon-ebs" "buildkite-base-ami" {
  ami_description                           = local.ami_desc
  ami_groups                                = var.ami_public ? ["all"] : []
  ami_users                                 = var.ami_public ? [] : var.ami_users
  ami_name                                  = "${local.ami_prefix}-${var.arch}-${replace(timestamp(), ":", "-")}"
  instance_type                             = var.instance_type
  region                                    = var.region
  source_ami                                = local.source_ami
  ssh_username                              = local.is_cis ? "ec2-user" : local.ssh_username[var.os_distro]
  ssh_clear_authorized_keys                 = true
  temporary_security_group_source_public_ip = true

  launch_block_device_mappings {
    volume_type           = "gp3"
    device_name           = local.is_cis ? "/dev/xvda" : local.root_device_name[var.os_distro]
    volume_size           = local.is_cis ? 15 : 10
    delete_on_termination = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }
  imds_support = "v2.0"

  # The amazon plugin also copies run_tags to the AMI and its snapshots. `tags`
  # below overwrites Name, BuildNumber and Purpose there, but ManagedBy stays,
  # so never select builders by ManagedBy alone.
  run_tags = {
    Name        = "Packer Builder" // cleanup.sh and cleanup-packer.sh match builders on this
    ManagedBy   = "elastic-ci-stack-for-aws"
    Purpose     = "disposable-ci"
    BuildNumber = var.build_number
  }

  tags = {
    Name        = "${local.ami_prefix}-${var.arch}"
    Purpose     = "ami"
    OSVersion   = local.os_version
    Distro      = var.os_distro
    BuildNumber = var.build_number
    IsReleased  = var.is_released
    SourceAMIID = local.source_ami
    Component   = local.component
  }
}

build {
  sources = ["source.amazon-ebs.buildkite-base-ami"]

  # Create a private directory as the SSH user; fail rather than reuse an
  # existing path (including a symlink) in the world-writable /var/tmp.
  provisioner "shell" {
    inline        = ["umask 077; mkdir -m 700 '${local.staging_dir}'"]
    remote_folder = "/var/tmp"
  }

  provisioner "file" {
    destination = local.staging_dir
    source      = "conf"
  }

  provisioner "file" {
    destination = "${local.staging_dir}/conf/"
    source      = "../shared/conf/"
  }

  provisioner "file" {
    destination = "${local.staging_dir}/"
    source      = "scripts/versions.sh"
  }

  provisioner "file" {
    destination = "${local.staging_dir}/"
    source      = "../shared/scripts/distro.sh"
  }

  provisioner "file" {
    destination = local.staging_dir
    source      = "../../trust"
  }

  # Establish trust before any third-party HTTPS dependency downloads.
  provisioner "shell" {
    environment_vars = ["OS_DISTRO=${var.os_distro}", "STAGING_DIR=${local.staging_dir}"]
    script           = "scripts/remediate-trust.sh"
    remote_folder    = "/var/tmp"
  }

  # Essential utilities & updates
  provisioner "shell" {
    environment_vars = ["OS_DISTRO=${var.os_distro}", "STAGING_DIR=${local.staging_dir}"]
    script           = "scripts/install-utils.sh"
    remote_folder    = "/var/tmp"
  }

  # Docker engine
  provisioner "shell" {
    environment_vars = ["OS_DISTRO=${var.os_distro}", "STAGING_DIR=${local.staging_dir}"]
    script           = "scripts/install-docker.sh"
    remote_folder    = "/var/tmp"
  }

  # CloudWatch agent
  provisioner "shell" {
    environment_vars = ["OS_DISTRO=${var.os_distro}", "STAGING_DIR=${local.staging_dir}"]
    script           = "scripts/install-cloudwatch-agent.sh"
    remote_folder    = "/var/tmp"
  }

  # Session Manager plugin
  provisioner "shell" {
    environment_vars = ["OS_DISTRO=${var.os_distro}", "STAGING_DIR=${local.staging_dir}"]
    script           = "scripts/install-session-manager-plugin.sh"
    remote_folder    = "/var/tmp"
  }

  # Clean up
  provisioner "shell" {
    environment_vars = ["OS_DISTRO=${var.os_distro}", "STAGING_DIR=${local.staging_dir}"]
    script           = "../shared/scripts/cleanup.sh"
    remote_folder    = "/var/tmp"
  }

  # Remove uploaded assets before capturing the image. Shell scripts themselves
  # stay in /var/tmp so Packer can remove its own remote scripts normally.
  provisioner "shell" {
    inline        = ["rm -rf -- '${local.staging_dir}'"]
    remote_folder = "/var/tmp"
  }
}
