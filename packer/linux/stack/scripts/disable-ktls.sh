#!/usr/bin/env bash
set -euo pipefail

# CVE-2026-145930: a blacklist still allows explicit loads of tls.
echo 'install tls /bin/false' | sudo tee /etc/modprobe.d/dirtywrap.conf

# Early boot can load tls before the root filesystem mounts. Rebuild for
# every installed kernel, including any just installed by pkg_update.
if command -v update-initramfs >/dev/null; then
  sudo update-initramfs -u -k all
else
  sudo dracut --force --regenerate-all
fi
