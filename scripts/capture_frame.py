"""Wait for GVim to finish painting independently of the reference image."""
import subprocess
import sys
import time
from pathlib import Path


def stable_frame(grab):
    previous = None
    consecutive = 0
    for _ in range(20):
        frame = grab()
        consecutive = consecutive + 1 if frame == previous else 1
        if consecutive == 3:
            return frame
        previous = frame
        time.sleep(0.1)
    raise RuntimeError("GVim did not paint three identical consecutive frames")


if __name__ == "__main__":
    window, output = sys.argv[1:]

    def grab():
        # Strip timestamps so unchanged frames have identical PNG bytes.
        return subprocess.check_output(
            ["import", "-window", window, "-strip", "png:-"], timeout=5
        )

    try:
        Path(output).write_bytes(stable_frame(grab))
    except (RuntimeError, subprocess.SubprocessError) as error:
        sys.exit(f"{output}: {error}")
