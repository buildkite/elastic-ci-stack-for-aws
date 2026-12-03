"""Exercise the CI AMI copy script's release tagging without calling AWS."""

import os
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]

# Simulates a full copy (cache miss) and logs every AWS call. Images whose ID
# contains "windows" carry tags from an earlier release, like a reused release AMI.
COPY_STUB = """#!/bin/bash
echo "$*" >>"$AWS_LOG"
case "$1 $2" in
"s3 cp") if [[ $3 == s3://* ]]; then exit 1; fi ;;
"ec2 copy-image")
  shift 2
  while [[ $# -gt 0 ]]; do
    case "$1" in
    --source-image-id) source=$2 ;;
    --region) region=$2 ;;
    esac
    shift
  done
  echo "${source}-copy-${region}" ;;
"ec2 describe-images")
  case "$*" in
  *State*) echo available ;;
  *Tags*) if [[ $* == *windows* ]]; then printf 'Version:v7.1.0\\tIsReleased\\n'; fi ;;
  *) echo image-name ;;
  esac ;;
"ec2 create-tags" | "ec2 delete-tags" | "ec2 modify-image-attribute") ;;
*) echo "Unexpected AWS command: $*" >&2; exit 99 ;;
esac
"""


class ReleaseTaggingTest(unittest.TestCase):
    def copy(self, branch, tag):
        with tempfile.TemporaryDirectory() as directory:
            binary = Path(directory) / "bin"
            binary.mkdir()
            stub = binary / "aws"
            stub.write_text(COPY_STUB)
            stub.chmod(0o755)
            log = Path(directory) / "aws.log"
            env = dict(os.environ, PATH=f"{binary}:{os.environ['PATH']}", AWS_REGION="us-east-1",
                       BUILDKITE_BRANCH=branch, BUILDKITE_TAG=tag, AWS_LOG=str(log),
                       BUILDKITE_AWS_STACK_BUCKET="test-bucket")
            env.pop("TAG_IS_RELEASED", None)
            result = subprocess.run(
                ["bash", str(ROOT / ".buildkite/steps/copy.sh"), "ami-linux", "ami-windows", "ami-ubuntu"],
                cwd=directory, env=env, capture_output=True, text=True,
            )
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            return log.read_text().splitlines()

    def tag_calls(self, calls):
        return [c for c in calls if c.startswith(("ec2 create-tags", "ec2 delete-tags"))]

    def test_tag_build_marks_sources_released_and_keeps_copy_tags(self):
        calls = self.tag_calls(self.copy("v7.1.0", "v7.1.0"))
        for source in ("ami-linux", "ami-windows", "ami-ubuntu"):
            self.assertIn(f"ec2 create-tags --region us-east-1 --resources {source} --tags Key=IsReleased,Value=true", calls)
            self.assertIn(f"ec2 create-tags --region us-east-1 --resources {source} --tags Key=Channel,Value=release", calls)
        self.assertFalse([c for c in calls if "-copy-" in c], calls)

    def test_main_build_clears_release_tags_only_from_new_copies_of_a_release_ami(self):
        calls = self.tag_calls(self.copy("main", ""))
        regions = {c.split()[3] for c in calls}
        self.assertEqual(len(regions), 18)  # every region except the us-east-1 source
        self.assertNotIn("us-east-1", regions)
        self.assertCountEqual(calls, [
            call
            for region in regions
            for call in (
                f"ec2 delete-tags --region {region} --resources ami-windows-copy-{region} --tags Key=Version:v7.1.0",
                f"ec2 create-tags --region {region} --resources ami-windows-copy-{region} "
                "--tags Key=IsReleased,Value=false Key=Channel,Value=main",
            )
        ])


if __name__ == "__main__":
    unittest.main()
