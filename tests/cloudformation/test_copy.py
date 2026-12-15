"""Exercise the CI AMI copy script's mapping cache without calling AWS."""

import json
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

    def test_mapping_cached_before_windows2025_and_ubuntu2604_gains_empty_keys_in_every_region(self):
        cached = HEADER + "".join(f"    {region} : {{ {FIVE_IMAGES} }}\n" for region in ("us-east-1", "eu-west-1"))
        self.assertEqual(self.copy(cached), HEADER + "".join(
            f"    {region} : {{ {FIVE_IMAGES}, windows2025: '', ubuntu2604amd64: '', ubuntu2604arm64: '' }}\n"
            for region in ("us-east-1", "eu-west-1")))

    def test_mapping_cached_before_ubuntu2604_keeps_windows2025_and_gains_empty_keys(self):
        cached = HEADER + f"    us-east-1 : {{ {FIVE_IMAGES}, windows2025: ami-6 }}\n"
        self.assertEqual(self.copy(cached), HEADER + (
            f"    us-east-1 : {{ {FIVE_IMAGES}, windows2025: ami-6, ubuntu2604amd64: '', ubuntu2604arm64: '' }}\n"))

    def test_cached_mapping_with_every_key_is_unchanged(self):
        cached = HEADER + (
            f"    us-east-1 : {{ {FIVE_IMAGES}, windows2025: ami-6, ubuntu2604amd64: ami-7, ubuntu2604arm64: ami-8 }}\n"
            f"    eu-west-1 : {{ {FIVE_IMAGES}, windows2025: '', ubuntu2604amd64: '', ubuntu2604arm64: '' }}\n")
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
            self.assertIn("ubuntu2604amd64: ami-ubuntu2604_amd64, ubuntu2604arm64: ami-ubuntu2604_arm64", mapping)


# Simulates a full copy (cache miss) and logs every AWS call. Each image has one
# snapshot, snap-<image ID>. The Windows source carries tags from an earlier
# release, like a reused release AMI.
COPY_STUB = """#!/bin/bash
echo "$*" >>"$AWS_LOG"
args="$*"
image=${args##*--image-ids }
image=${image%% *}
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
  case "$args" in
  *State*) echo available ;;
  *SnapshotId*) echo "snap-${image}" ;;
  *Tags*)
    if [[ $image == *windows* ]]; then
      echo '[{"Key": "Name", "Value": "windows"}, {"Key": "Version:v7.1.0", "Value": "true"}, {"Key": "IsReleased", "Value": "true"}, {"Key": "Channel", "Value": "release"}]'
    else
      echo '[{"Key": "Name", "Value": "linux"}, {"Key": "IsReleased", "Value": "false"}, {"Key": "Channel", "Value": "main"}]'
    fi ;;
  *) echo image-name ;;
  esac ;;
"ec2 create-tags" | "ec2 delete-tags" | "ec2 modify-image-attribute") ;;
*) echo "Unexpected AWS command: $*" >&2; exit 99 ;;
esac
"""

WINDOWS_RELEASE_TAGS = [{"Key": "Name", "Value": "windows"}, {"Key": "Version:v7.1.0", "Value": "true"},
                        {"Key": "IsReleased", "Value": "true"}, {"Key": "Channel", "Value": "release"}]


class ReleaseTaggingTest(unittest.TestCase):
    def copy(self, branch, tag, images=("ami-linux", "ami-windows", "ami-ubuntu", "", "ami-ubuntu2604")):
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
                ["bash", str(ROOT / ".buildkite/steps/copy.sh"), *images],
                cwd=directory, env=env, capture_output=True, text=True,
            )
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            self.mapping = (Path(directory) / "build/mappings.yml").read_text()
            return log.read_text().splitlines()

    def tag_calls(self, calls):
        return [c for c in calls if c.startswith(("ec2 create-tags", "ec2 delete-tags"))]

    def copy_tags(self, calls):
        """Maps (source image, region) to the tags copy-image applies to the new AMI and its snapshots."""
        copies = {}
        for call in calls:
            if not call.startswith("ec2 copy-image"):
                continue
            args = call.split()
            specs = json.loads(args[args.index("--tag-specifications") + 1])
            self.assertEqual([spec["ResourceType"] for spec in specs], ["image", "snapshot"])
            self.assertEqual(specs[0]["Tags"], specs[1]["Tags"])
            self.assertNotIn("--copy-image-tags", args)
            copies[(args[args.index("--source-image-id") + 1], args[args.index("--region") + 1])] = specs[0]["Tags"]
        self.assertEqual(len({region for _, region in copies}), 18)  # every region except the us-east-1 source
        return copies

    def test_tag_build_tags_sources_with_snapshots_and_copies_keep_release_tags(self):
        calls = self.copy("v7.1.0", "v7.1.0")
        tags = self.tag_calls(calls)
        for source in ("ami-linux", "ami-windows", "ami-ubuntu", "ami-ubuntu2604"):
            for tag in ("Key=IsReleased,Value=true", "Key=Channel,Value=release", "Key=Version:v7.1.0,Value=true"):
                self.assertIn(f"ec2 create-tags --region us-east-1 --resources {source} snap-{source} --tags {tag}", tags)
        self.assertFalse([c for c in tags if "-copy-" in c], tags)
        for (source, _), copied in self.copy_tags(calls).items():
            if source == "ami-windows":
                self.assertEqual(copied, WINDOWS_RELEASE_TAGS)

    def test_main_build_leaves_release_tags_off_copies_of_a_release_ami(self):
        calls = self.copy("main", "")
        self.assertEqual(self.tag_calls(calls), [])  # sources untouched, nothing to delete on copies
        expected = {
            "ami-windows": [{"Key": "Name", "Value": "windows"},
                            {"Key": "IsReleased", "Value": "false"}, {"Key": "Channel", "Value": "main"}],
            "ami-linux": [{"Key": "Name", "Value": "linux"},
                          {"Key": "IsReleased", "Value": "false"}, {"Key": "Channel", "Value": "main"}],
        }
        expected["ami-ubuntu"] = expected["ami-ubuntu2604"] = expected["ami-linux"]
        for (source, _), copied in self.copy_tags(calls).items():
            self.assertEqual(copied, expected[source])

    def test_copy_without_ubuntu2604_or_windows2025_copies_the_rest_and_leaves_their_keys_empty(self):
        calls = self.copy("main", "", images=("ami-linux", "ami-windows", "ami-ubuntu"))
        self.assertEqual({source for source, _ in self.copy_tags(calls)}, {"ami-linux", "ami-windows", "ami-ubuntu"})
        self.assertIn("s3 cp s3://test-bucket/mappings-ami-linux-ami-linux-ami-windows-ami-ubuntu-ami-ubuntu-main.yml "
                      "build/mappings.yml", calls)
        lines = self.mapping.splitlines()[2:]
        self.assertEqual(len(lines), 19)
        for line in lines:
            self.assertTrue(line.endswith(", windows2025: '', ubuntu2604amd64: '', ubuntu2604arm64: '' }"), line)


if __name__ == "__main__":
    unittest.main()
