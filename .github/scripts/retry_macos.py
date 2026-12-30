"""Retry only an unassigned macOS job in a failed Nebula Drift checks run."""
import json
import os
from pathlib import Path
import subprocess

MAX_RETRIES = 2
NO_RUNNER = "The job was not acquired by Runner of type hosted even after multiple attempts"
CAPACITY = "Due to capacity constraints, jobs targeting macOS arm64 runners may experience longer queue times."


def get(path):
    return json.loads(subprocess.check_output(["gh", "api", path]))


def candidate(result):
    jobs = result["jobs"]
    if result["total_count"] != len(jobs) or any(j["status"] != "completed" for j in jobs):
        return None
    failed = [j for j in jobs if j["conclusion"] not in ("success", "skipped")]
    if len(failed) != 1:
        return None
    job = failed[0]
    if not (job["name"].startswith("platforms (macos-26,")
            and job["labels"] == ["macos-26"]
            and job["conclusion"] in ("cancelled", "failure")
            and job["runner_id"] in (0, None) and not job["runner_name"]
            and job["steps"] == []):
        return None
    passed = {j["name"] for j in jobs if j["conclusion"] == "success"}
    if not ({"linux", "visual"} <= passed and any(n.startswith("platforms (windows-") for n in passed)):
        return None
    skipped = {j["name"] for j in jobs if j["conclusion"] == "skipped"}
    if skipped != {"package", "publish", "verify"}:
        return None
    return job["id"]


def retry(run, repo):
    attempt = run["run_attempt"]
    if (run["path"] != ".github/workflows/test.yml" or run["conclusion"] != "failure"
            or not 1 <= attempt <= MAX_RETRIES):
        return False
    base = f"repos/{repo}"
    url = f"{base}/actions/runs/{run['id']}"
    job = candidate(get(f"{url}/attempts/{attempt}/jobs?per_page=100"))
    if not job:
        return False
    annotations = get(f"{base}/check-runs/{job}/annotations")
    errors = [a["message"] for a in annotations if a["annotation_level"] == "failure"]
    if errors != [NO_RUNNER] or not any(a["message"] == CAPACITY for a in annotations):
        return False
    # A maintainer may already have rerun the job while this workflow queued.
    current = get(url)
    if current["run_attempt"] != attempt or current["conclusion"] != "failure":
        return False
    print(f"Retry {attempt}/{MAX_RETRIES} for macOS job {job} and its dependents", flush=True)
    subprocess.run(["gh", "api", "--method", "POST", f"{base}/actions/jobs/{job}/rerun"], check=True)
    return True


if __name__ == "__main__":
    event = json.loads(Path(os.environ["GITHUB_EVENT_PATH"]).read_text())
    if not retry(event["workflow_run"], os.environ["GITHUB_REPOSITORY"]):
        print("No eligible macOS capacity failure. Original checks remain unchanged.")
