#!/usr/bin/env bash
set -euo pipefail

STAGING_DIR="${STAGING_DIR:?STAGING_DIR must be set by Packer}"
# shellcheck disable=SC1091
source "${STAGING_DIR}/distro.sh"

# https://emudhra.we-have-a-problem.com/ (20 October 2026).
# AL2023 repositories are release-locked, including on the fixed CIS source AMI.
# Updating within that old snapshot does not guarantee updated CA packages.
case "${OS_DISTRO}" in
amazonlinux2023)
  sudo dnf --releasever=latest upgrade -yq ca-certificates p11-kit p11-kit-trust
  sudo dnf --releasever=latest install -yq ca-certificates p11-kit-trust openssl python3
  # Persist explicit distrust even if a later package adds a root back.
  blocklist=/etc/pki/ca-trust/source/blacklist
  if [ -d /etc/pki/ca-trust/source/blocklist ]; then
    blocklist=/etc/pki/ca-trust/source/blocklist
  fi
  sudo mkdir -p "${blocklist}"
  sudo cp "${STAGING_DIR}/trust/roots/"*.crt "${blocklist}/"
  sudo update-ca-trust extract
  ;;
ubuntu2404 | ubuntu2604)
  sudo apt-get update -yq
  pkg_install ca-certificates openssl python3
  # The first ca-certificates version with the fix on each release.
  case "${OS_DISTRO}" in
  ubuntu2404) fixed_version=20260816ubuntu0.24.04.1 ;;
  ubuntu2604) fixed_version=20260816ubuntu0.26.04.1 ;;
  esac
  version=$(dpkg-query -W -f='${Version}' ca-certificates)
  dpkg --compare-versions "${version}" ge "${fixed_version}" || {
    echo "Ubuntu ca-certificates is older than the eMudhra security fix: ${version}" >&2
    exit 1
  }
  sudo sed -i \
    -e 's|^mozilla/emSign_ECC_Root_CA_-_G3.crt$|!&|' \
    -e 's|^mozilla/Comodo_AAA_Services_root.crt$|!&|' \
    /etc/ca-certificates.conf
  sudo update-ca-certificates --fresh
  ;;
esac

# Fail closed if the effective TLS store still trusts any affected root.
python3 "${STAGING_DIR}/trust/check-trust.py"
sudo mkdir -p /usr/local/share/buildkite-trust
sudo cp -r "${STAGING_DIR}/trust/." /usr/local/share/buildkite-trust/
