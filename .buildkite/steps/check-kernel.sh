#!/usr/bin/env bash
set -euo pipefail

# Run on the launched AMI, not a container or the Packer provisioning instance:
# an installed kernel update is not effective until the image boots into it.
kernel=$(uname -r)
echo "Running kernel: ${kernel}"

case "${1:?OS distro required}" in
amazonlinux2023)
  # https://alas.aws.amazon.com/AL2023/ALAS2023-2026-3335.html (6.12)
  # https://alas.aws.amazon.com/AL2023/ALAS2023-2026-3251.html (6.18)
  case "${kernel}" in
  6.12.*.amzn2023.*) minimum=6.12.113-138.209.amzn2023 ;;
  6.18.*.amzn2023.*) minimum=6.18.56-125.164.amzn2023 ;;
  *)
    echo "No CVE-2026-98432 fixed version recorded for kernel ${kernel}" >&2
    exit 1
    ;;
  esac
  # Compare within the same AL2023 kernel branch, without the architecture suffix.
  if ! printf '%s\n' "${minimum}" "${kernel%.*}" | sort --version-sort --check; then
    echo "CVE-2026-98432: running kernel must be ${minimum} or newer" >&2
    exit 1
  fi
  ;;
ubuntu2404)
  # https://ubuntu.com/security/CVE-2026-98432 (Noble linux-aws-7.0)
  case "${kernel}" in
  7.0.0-*-aws) ;;
  *)
    echo "No CVE-2026-98432 fixed version recorded for kernel ${kernel}" >&2
    exit 1
    ;;
  esac
  minimum=7.0.0-1017.18~24.04.1
  version=$(dpkg-query --show --showformat='${Version}' "linux-image-${kernel}")
  if ! dpkg --compare-versions "${version}" ge "${minimum}"; then
    echo "CVE-2026-98432: running kernel package ${version} must be ${minimum} or newer" >&2
    exit 1
  fi
  ;;
*)
  echo "Unsupported OS distro: $1" >&2
  exit 1
  ;;
esac
