"""Run terminate-instance and stop-agent-gracefully with stubbed AWS and systemd.

The real restart through systemd and the ASG replacement are sandbox
integration checks.
"""

import os
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SCRIPTS = ROOT / "packer/linux/stack/conf/buildkite-agent/scripts"
MARKER = Path("/tmp/buildkite-agent-termination-marker")

MIN_SIZE_ERROR = (
    "An error occurred (ValidationError) when calling the "
    "TerminateInstanceInAutoScalingGroup operation: Currently, desiredSize "
    "equals minSize. Terminating instance without replacement will violate "
    "group's min size constraint."
)

STUBS = {
    "sleep": "exit 0",
    "curl": r'''
case "${*: -1}" in
  */api/token) printf token ;;
  */instance-id) printf i-test ;;
  */placement/region) printf us-east-1 ;;
  *) exit 1 ;;
esac''',
    "aws": r'''
echo "aws $*" >>"$CALLS"
case "$*" in
  *--should-decrement-desired-capacity*)
    case "${DECREMENT:-ok}" in
      ok) echo '{}' ;;
      min-size) echo "$MIN_SIZE_ERROR" >&2; exit 254 ;;
      *) echo "An error occurred (ValidationError): $DECREMENT" >&2; exit 254 ;;
    esac ;;
esac''',
    "systemctl": r'''
marker=$([[ -f /tmp/buildkite-agent-termination-marker ]] && echo marked || echo unmarked)
echo "systemctl ($marker) $*" >>"$CALLS"''',
    "sudo": r'''
echo "sudo $*" >>"$CALLS"
[[ "${SUDO_FAILS:-false}" != true ]]''',
    "cat": r'''
[[ "$1" == /var/lib/buildkite-agent/cfn-env ]] && exit 0
exec /bin/cat "$@"''',
    "pgrep": "exit 1",
}

RESTART = "sudo -n /usr/bin/systemctl --no-block start buildkite-agent.service"
REPLACE = "--no-should-decrement-desired-capacity"


class TerminateInstanceTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.tmp = Path(tmp.name)
        bin_dir = self.tmp / "bin"
        bin_dir.mkdir()
        for name, body in STUBS.items():
            stub = bin_dir / name
            stub.write_text(f"#!/bin/bash\n{body}\n")
            stub.chmod(0o755)
        self.path = f"{bin_dir}:{os.environ['PATH']}"
        MARKER.unlink(missing_ok=True)
        self.addCleanup(MARKER.unlink, missing_ok=True)

    def run_script(self, name, *args, **env):
        calls = self.tmp / "calls"
        calls.write_text("")
        result = subprocess.run(
            [SCRIPTS / name, *args],
            env={"PATH": self.path, "CALLS": str(calls),
                 "MIN_SIZE_ERROR": MIN_SIZE_ERROR, **env},
            capture_output=True, text=True, timeout=30)
        return result, calls.read_text()

    def terminate(self, **env):
        env = {"DECREMENT": "min-size", "SERVICE_RESULT": "success", **env}
        result, calls = self.run_script("terminate-instance", **env)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        return calls

    def assert_restarted(self, calls):
        self.assertIn(RESTART, calls)
        self.assertNotIn(REPLACE, calls)

    def assert_replaced(self, calls):
        self.assertNotIn(RESTART, calls)
        self.assertIn(REPLACE, calls)

    def test_scale_in_above_min_size_terminates_with_decrement(self):
        calls = self.terminate(DECREMENT="ok")
        self.assertIn("--should-decrement-desired-capacity", calls)
        self.assertNotIn(RESTART, calls)
        self.assertNotIn(REPLACE, calls)

    def test_idle_exit_at_min_size_restarts_agent_on_same_instance(self):
        self.assert_restarted(self.terminate())

    # The limit applies to time since boot, so a restarted agent can't reset it.
    def test_instance_below_uptime_limit_is_restarted(self):
        self.assert_restarted(self.terminate(BUILDKITE_AGENT_DISCONNECT_AFTER_UPTIME="999999999"))

    def test_instance_past_uptime_limit_is_replaced(self):
        self.assert_replaced(self.terminate(BUILDKITE_AGENT_DISCONNECT_AFTER_UPTIME="1"))

    def test_marked_drain_is_replaced(self):
        MARKER.touch()
        self.assert_replaced(self.terminate())

    def test_terminate_after_job_is_replaced(self):
        self.assert_replaced(self.terminate(BUILDKITE_TERMINATE_INSTANCE_AFTER_JOB="true"))

    def test_hook_call_without_service_result_is_replaced(self):
        self.assert_replaced(self.terminate(SERVICE_RESULT=""))

    def test_other_validation_error_is_replaced(self):
        self.assert_replaced(self.terminate(DECREMENT="Another constraint failed."))

    def test_failed_restart_request_is_replaced(self):
        calls = self.terminate(SUDO_FAILS="true")
        self.assertIn(RESTART, calls)
        self.assertIn(REPLACE, calls)

    def test_lifecycle_handlers_mark_instance_before_stopping_agent(self):
        for args in (["autoscaling:EC2_INSTANCE_TERMINATING"],
                     ["ec2:SPOT_INSTANCE_TERMINATION", "", "2000-01-01T00:00:00Z"]):
            with self.subTest(args[0]):
                MARKER.unlink(missing_ok=True)
                result, calls = self.run_script("stop-agent-gracefully", *args)
                self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
                self.assertIn("systemctl (marked)", calls)


if __name__ == "__main__":
    unittest.main()
