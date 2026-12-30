"""Exercise the retry policy without credentials or live reruns."""
from pathlib import Path
import sys
import unittest
from unittest.mock import patch

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / ".github/scripts"))
import retry_macos as policy


class Retry(unittest.TestCase):
    def setUp(self):
        self.run_info = dict(id=42, path=".github/workflows/test.yml", run_attempt=1, conclusion="failure")
        self.mac = dict(id=73, name="platforms (macos-26, nvim-macos-arm64.tar.gz, ...)",
                        labels=["macos-26"], status="completed", conclusion="cancelled",
                        runner_id=0, runner_name="", steps=[])
        jobs = [self.mac]
        for name in ("linux", "visual", "platforms (windows-2022, ...)"):
            jobs.append(dict(name=name, status="completed", conclusion="success"))
        for name in ("package", "publish", "verify"):
            jobs.append(dict(name=name, status="completed", conclusion="skipped"))
        self.jobs = dict(total_count=len(jobs), jobs=jobs)
        self.notes = [dict(annotation_level="failure", message=policy.NO_RUNNER),
                      dict(annotation_level="notice", message=policy.CAPACITY)]

    def check(self, expected=False, current=None):
        with patch.object(policy, "get", side_effect=[self.jobs, self.notes, current or self.run_info]) as get, \
                patch.object(policy.subprocess, "run") as post:
            self.assertEqual(policy.retry(self.run_info, "owner/repo"), expected)
            if expected:
                attempt = self.run_info["run_attempt"]
                self.assertEqual([c.args[0] for c in get.call_args_list], [
                    f"repos/owner/repo/actions/runs/42/attempts/{attempt}/jobs?per_page=100",
                    "repos/owner/repo/check-runs/73/annotations", "repos/owner/repo/actions/runs/42"])
                post.assert_called_once_with(["gh", "api", "--method", "POST",
                                              "repos/owner/repo/actions/jobs/73/rerun"], check=True)
            else:
                post.assert_not_called()

    def test_target_and_limit(self):
        self.check(True)
        self.run_info["run_attempt"] = 2
        self.check(True)
        self.run_info["run_attempt"] = 3
        self.check()

    def test_started_or_wrong_job(self):
        for changes in (dict(steps=[{"conclusion": "failure"}], conclusion="failure"),
                        dict(runner_id=54), dict(runner_name="hosted"), dict(conclusion="timed_out"),
                        dict(labels=["windows-2022"]), dict(name="unrelated")):
            with self.subTest(changes=changes), patch.dict(self.mac, changes):
                self.check()

    def test_other_failures_or_incomplete_results(self):
        for job in self.jobs["jobs"][1:]:
            with self.subTest(name=job["name"]), patch.dict(job, conclusion="failure"):
                self.check()
        self.jobs["total_count"] += 1
        self.check()

    def test_requires_both_annotations_and_no_other_error(self):
        original = self.notes
        for self.notes in ([], original[:1], original[1:],
                           original + [dict(annotation_level="failure", message="Tests failed")]):
            self.check()

    def test_cancelled_wrong_or_stale_workflow(self):
        self.check(current=dict(run_attempt=2, conclusion="failure"))
        self.check(current=dict(run_attempt=1, conclusion=None))
        for changes in (dict(conclusion="cancelled"), dict(conclusion="success"), dict(path="other.yml")):
            with patch.dict(self.run_info, changes):
                self.check()


if __name__ == "__main__":
    unittest.main()
