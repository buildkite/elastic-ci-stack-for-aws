"""Exercise the CI AMI copy script's mapping cache without calling AWS."""

import os
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]

# Answers the cache download with $CACHED_MAPPING; any call past tagging fails.
STUB = """#!/bin/bash
case "$1 $2" in
"ec2 create-tags") ;;
"s3 cp") mkdir -p "$(dirname "$4")" && printf '%s' "$CACHED_MAPPING" >"$4" ;;
*) echo "Unexpected AWS command: $*" >&2; exit 99 ;;
esac
"""

HEADER = "Mappings:\n  AWSRegion2AMI:\n"
FIVE_IMAGES = ("linuxamd64: ami-1, linuxarm64: ami-2, windows: ami-3, "
               "ubuntu2404amd64: ami-4, ubuntu2404arm64: ami-5")


class CachedMappingTest(unittest.TestCase):
    def copy(self, cached_mapping):
        with tempfile.TemporaryDirectory() as directory:
            binary = Path(directory) / "bin"
            binary.mkdir()
            stub = binary / "aws"
            stub.write_text(STUB)
            stub.chmod(0o755)
            env = dict(os.environ, PATH=f"{binary}:{os.environ['PATH']}", AWS_REGION="us-east-1",
                       BUILDKITE_BRANCH="main", BUILDKITE_TAG="",
                       BUILDKITE_AWS_STACK_BUCKET="test-bucket", CACHED_MAPPING=cached_mapping)
            result = subprocess.run(
                ["bash", str(ROOT / ".buildkite/steps/copy.sh"), "ami-linux", "ami-windows", "ami-ubuntu"],
                cwd=directory, env=env, capture_output=True, text=True,
            )
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            return (Path(directory) / "build/mappings.yml").read_text()

    def test_mapping_cached_before_windows2025_gains_an_empty_key_in_every_region(self):
        cached = HEADER + "".join(f"    {region} : {{ {FIVE_IMAGES} }}\n" for region in ("us-east-1", "eu-west-1"))
        self.assertEqual(self.copy(cached), HEADER + "".join(
            f"    {region} : {{ {FIVE_IMAGES}, windows2025: '' }}\n" for region in ("us-east-1", "eu-west-1")))

    def test_cached_mapping_with_windows2025_is_unchanged(self):
        cached = HEADER + (f"    us-east-1 : {{ {FIVE_IMAGES}, windows2025: ami-6 }}\n"
                           f"    eu-west-1 : {{ {FIVE_IMAGES}, windows2025: '' }}\n")
        self.assertEqual(self.copy(cached), cached)

    def test_branch_mapping_includes_windows2025_without_an_opt_in(self):
        with tempfile.TemporaryDirectory() as directory:
            agent = Path(directory) / "buildkite-agent"
            agent.write_text("#!/bin/bash\nprintf 'ami-%s\\n' \"${3%_image_id}\"\n")
            agent.chmod(0o755)
            env = dict(os.environ, PATH=f"{directory}:{os.environ['PATH']}", AWS_REGION="us-east-1",
                       BUILDKITE_BRANCH="feature", BUILDKITE_TAG="", COPY_TO_ALL_REGIONS="false",
                       BUILDKITE_AWS_STACK_BUCKET="test-bucket")
            env.pop("WINDOWS_2025", None)
            result = subprocess.run(
                ["bash", str(ROOT / ".buildkite/steps/copy.sh")],
                cwd=directory, env=env, capture_output=True, text=True,
            )
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            mapping = (Path(directory) / "build/mappings.yml").read_text()
            self.assertIn("windows2025: ami-windows2025_amd64", mapping)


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
