"""Check the image validation gate against vulnerable and patched running kernels."""

import os
from pathlib import Path
import subprocess
import unittest

ROOT = Path(__file__).resolve().parents[2]
CHECK = ROOT / ".buildkite/steps/check-kernel.sh"

COMMANDS = r'''
uname() { echo "$TEST_KERNEL"; }
dpkg-query() {
  # Only the running kernel's package proves that a reboot picked up the fix.
  [[ "${@: -1}" == "linux-image-$TEST_KERNEL" ]] || return 1
  echo "$TEST_PACKAGE_VERSION"
}
export -f uname dpkg-query
bash "$1" "$2"
'''


class KernelVersionTest(unittest.TestCase):
    def check_kernel(self, distro, kernel, version=""):
        return subprocess.run(
            ["bash", "-c", COMMANDS, "test", str(CHECK), distro],
            env={**os.environ, "TEST_KERNEL": kernel, "TEST_PACKAGE_VERSION": version},
            capture_output=True, text=True,
        )

    def test_amazon_linux_kernel_branches(self):
        cases = [
            ("6.18.35-68.129.amzn2023", False),  # Observed vulnerable CIS AMI.
            ("6.18.8-9.213.amzn2023", False),  # Must compare numerically, not lexically.
            ("6.18.56-125.163.amzn2023", False),
            ("6.18.56-125.164.amzn2023", True),
            ("6.18.57-125.165.amzn2023", True),
            ("6.12.113-138.208.amzn2023", False),
            ("6.12.113-138.209.amzn2023", True),
            ("6.12.115-140.213.amzn2023", True),  # Current patched standard AMI.
        ]
        for kernel, patched in cases:
            for arch in ("x86_64", "aarch64"):
                with self.subTest(kernel=kernel, arch=arch):
                    result = self.check_kernel("amazonlinux2023", f"{kernel}.{arch}")
                    self.assertEqual(result.returncode == 0, patched, result.stderr)
                    if not patched:
                        self.assertIn("CVE-2026-98432", result.stderr)

    def test_ubuntu_running_kernel_package(self):
        # Includes the same ABI with a lower package revision: uname alone is
        # not enough to establish the full fixed Debian package version.
        cases = [
            ("7.0.0-1014-aws", "7.0.0-1014.15~24.04.1", False),
            ("7.0.0-1017-aws", "7.0.0-1017.17~24.04.1", False),
            ("7.0.0-1017-aws", "7.0.0-1017.18~24.04.1", True),
            ("7.0.0-1018-aws", "7.0.0-1018.19~24.04.1", True),
        ]
        for kernel, version, patched in cases:
            with self.subTest(kernel=kernel, version=version):
                result = self.check_kernel("ubuntu2404", kernel, version)
                self.assertEqual(result.returncode == 0, patched, result.stderr)
                if not patched:
                    self.assertIn("CVE-2026-98432", result.stderr)


if __name__ == "__main__":
    unittest.main()
