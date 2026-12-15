#!/usr/bin/env bash

set -euo pipefail

# Source centralized version definitions
STAGING_DIR="${STAGING_DIR:?STAGING_DIR must be set by Packer}"
# shellcheck disable=SC1091
source "${STAGING_DIR}/versions.sh"
# shellcheck disable=SC1091
source "${STAGING_DIR}/distro.sh"

case $(uname -m) in
x86_64)
  ARCH=amd64
  GOSS_ARCH=x86_64
  ;;
aarch64)
  ARCH=arm64
  GOSS_ARCH=arm64
  ;;
*)
  ARCH=unknown
  GOSS_ARCH=unknown
  ;;
esac

echo Updating core packages
pkg_update

echo Installing utils...
# Packages available under the same name on both distros
pkg_install \
  git \
  jq \
  lsof \
  mdadm \
  nvme-cli \
  pigz \
  rsyslog \
  unzip \
  wget \
  zip

case "${OS_DISTRO}" in
amazonlinux2023)
  pkg_install \
    amazon-ssm-agent \
    aws-cfn-bootstrap \
    ec2-instance-connect \
    bind-utils \
    python \
    python-pip \
    python-setuptools \
    python3.11 \
    python3.11-pip \
    python3.12 \
    python3.12-pip \
    python3.13 \
    python3.13-pip \
    python3.14 \
    python3.14-pip

  sudo dnf -yq groupinstall "Development Tools"

  # Upgrade GPG to full version to support development tools like asdf
  # See https://github.com/buildkite/elastic-ci-stack-for-aws/issues/1402
  echo "Upgrading GPG from minimum to full version..."
  sudo dnf swap -yq gnupg2-minimal gnupg2-full

  # Enable hybrid post-quantum key exchange (ML-KEM) for SSH and for host TLS
  # (OpenSSL, GnuTLS and NSS). The PQ sub-policy prefers ML-KEM but keeps the
  # classical algorithms, so peers without PQ support still connect.
  # Append it to the current policy so CIS sub-policies are kept. The AMI is
  # snapshotted after provisioning, so skip restarting running services.
  # See https://github.com/buildkite/elastic-ci-stack-for-aws/issues/2050
  echo "Enabling the PQ crypto sub-policy..."
  pkg_install crypto-policies-scripts
  crypto_policy="$(update-crypto-policies --show)"
  if [[ ":${crypto_policy}:" != *":PQ:"* ]]; then
    sudo update-crypto-policies --no-reload --set "${crypto_policy}:PQ"
  fi

  sudo systemctl enable --now amazon-ssm-agent
  ;;
ubuntu2404 | ubuntu2604)
  # Ubuntu ships one Python natively: 3.12 on 24.04 and 3.14 on 26.04. The
  # other interpreters available on AL2023 are not packaged here and are
  # intentionally omitted.
  pkg_install \
    dnsutils \
    build-essential \
    ec2-instance-connect \
    gnupg \
    python3 \
    python3-pip \
    python3-setuptools \
    python3-venv \
    snapd

  # amazon-ssm-agent ships as a snap and is preinstalled on Canonical's AWS AMIs.
  # The snap uses classic confinement, so installing it needs --classic.
  if ! snap list amazon-ssm-agent >/dev/null 2>&1; then
    sudo snap install amazon-ssm-agent --classic
  fi
  sudo systemctl enable --now snap.amazon-ssm-agent.amazon-ssm-agent.service

  # cfn-signal (the only CFN helper this stack uses) is not packaged for Ubuntu,
  # so install it from Amazon's tarball. Source its Python dependencies from apt
  # rather than letting pip pull them from PyPI unpinned as root: with --no-deps
  # pip installs only aws-cfn-bootstrap itself. The third declared dep, chevron,
  # is omitted: it is imported lazily only by cfn-init's template rendering
  # (never reached by cfn-signal) and is not packaged for Ubuntu. AWS
  # publishes no signature or versioned URL for the tarball, so the fetch trusts
  # TLS to the AWS-owned bucket (its documented install method).
  pkg_install python3-daemon python3-docutils
  sudo pip3 install --break-system-packages --no-deps \
    https://s3.amazonaws.com/cloudformation-examples/aws-cfn-bootstrap-py3-latest.tar.gz
  # cfn-hup's init script (init/ubuntu/cfn-hup) is intentionally not symlinked
  # into /etc/init.d: this stack runs cfn-signal only, never cfn-hup.

  # AL2023 and Ubuntu 26.04 enable systemd's tmp.mount (tmpfs /tmp) by default;
  # Ubuntu 24.04 ships it as a static, disabled unit outside the unit path.
  # Enable it there so the default MountTmpfsAtTmp=true gives a tmpfs /tmp
  # (bk-mount-instance-storage.sh masks it when set false).
  if [ "${OS_DISTRO}" = "ubuntu2404" ]; then
    sudo cp /usr/share/systemd/tmp.mount /etc/systemd/system/tmp.mount
    sudo systemctl daemon-reload
    sudo systemctl enable tmp.mount
  fi

  # On Ubuntu 26.04, cloud-init's local stage can start before udev has loaded
  # the ENA driver, most often on single-vCPU Graviton instance types. It then
  # finds no network interface and the instance boots without networking
  # (https://bugs.launchpad.net/ubuntu/+source/cloud-init/+bug/2151279). Order
  # it after udev's coldplug until cloud-init waits for the interface itself.
  if [ "${OS_DISTRO}" = "ubuntu2604" ]; then
    sudo mkdir -p /etc/systemd/system/cloud-init-local.service.d
    sudo tee /etc/systemd/system/cloud-init-local.service.d/10-wait-for-udev.conf >/dev/null <<EOF
[Unit]
Wants=systemd-udev-settle.service
After=systemd-udev-settle.service
EOF
  fi
  ;;
esac

sudo systemctl enable --now rsyslog

echo "Installing AWS CLI v2 ${AWS_CLI_LINUX_VERSION}..."
pushd "$(mktemp -d -p /var/tmp)"
case $(uname -m) in
x86_64)
  curl -sSL "https://awscli.amazonaws.com/awscli-exe-linux-x86_64-${AWS_CLI_LINUX_VERSION}.zip" -o "awscliv2.zip"
  ;;
aarch64)
  curl -sSL "https://awscli.amazonaws.com/awscli-exe-linux-aarch64-${AWS_CLI_LINUX_VERSION}.zip" -o "awscliv2.zip"
  ;;
*)
  echo "Unsupported architecture for AWS CLI v2"
  exit 1
  ;;
esac
unzip -qq awscliv2.zip
sudo ./aws/install
popd
# AWS CLI v2 has an embedded CA bundle; OS distrust does not cover it.
sudo python3 /usr/local/share/buildkite-trust/check-trust.py --sanitize \
  /usr/local/aws-cli/v2/current/dist/awscli/botocore/cacert.pem

echo "Installing git lfs ${GIT_LFS_VERSION}..."
pushd "$(mktemp -d -p /var/tmp)"
curl -sSL https://github.com/git-lfs/git-lfs/releases/download/v"${GIT_LFS_VERSION}"/git-lfs-linux-"${ARCH}"-v"${GIT_LFS_VERSION}".tar.gz | tar xz
sudo git-lfs-"${GIT_LFS_VERSION}"/install.sh
popd

# See https://github.com/goss-org/goss/releases for release versions
GOSS_RELEASE_VERSION="${GOSS_VERSION#v}"
echo "Installing goss $GOSS_VERSION for system validation..."
curl -Lsf \
  "https://github.com/goss-org/goss/releases/download/${GOSS_VERSION}/goss_${GOSS_RELEASE_VERSION}_linux_${GOSS_ARCH}.tar.gz" \
  | sudo tar xz -C /usr/local/bin goss
sudo chmod 755 /usr/local/bin/goss
sudo curl -Lsf -o /usr/local/bin/dgoss \
  "https://github.com/goss-org/goss/releases/download/${GOSS_VERSION}/dgoss"
sudo chmod 755 /usr/local/bin/dgoss

echo "Adding authorized keys systemd units..."
sudo cp "${STAGING_DIR}/conf/ssh/systemd/"* /etc/systemd/system
