#!/usr/bin/env python3
# Fail if goss.yaml gains a check that an Ubuntu goss file doesn't mirror.
#
# goss.ubuntu2404.yaml and goss.ubuntu2604.yaml document their intentional
# divergences from goss.yaml in their header comments; those are the exceptions
# below. Anything else in goss.yaml is expected to have a same-keyed entry in
# each Ubuntu file.
import sys

import yaml

UBUNTU_FILES = ["goss.ubuntu2404.yaml", "goss.ubuntu2604.yaml"]

EXCEPTIONS = {
    "file": {"/home/ec2-user/.ssh/authorized_keys"},
    "service": {"amazon-ssm-agent", "sshd"},
    "group": {"sshd"},
    "process": {"sshd"},
    "command": {
        'getent group docker | cut -d: -f3 | grep -E "^99[0-5]$"',
        "update-crypto-policies --show",
    },
}

with open("goss.yaml") as f:
    base = yaml.safe_load(f)

failed = False
for ubuntu_file in UBUNTU_FILES:
    with open(ubuntu_file) as f:
        ubuntu = yaml.safe_load(f)

    missing = []
    for section, checks in base.items():
        excepted = EXCEPTIONS.get(section, set())
        ubuntu_keys = set((ubuntu.get(section) or {}).keys())
        for key in checks:
            if key in excepted:
                continue
            if key not in ubuntu_keys:
                missing.append(f"{section}: {key!r}")

    if missing:
        failed = True
        print(f"{ubuntu_file} is missing checks present in goss.yaml:")
        for m in missing:
            print(f"  - {m}")
        print()
        print(f"Either add the check to {ubuntu_file}, or if it's an intentional")
        print(f"AL2023-only divergence, document it in {ubuntu_file}'s header")
        print("comment and add it to EXCEPTIONS in .buildkite/scripts/check-goss-sync.py.")
        print()
    else:
        print(f"goss.yaml and {ubuntu_file} are in sync.")

sys.exit(1 if failed else 0)
