"""Exercise frame stability and the independent visual regression gate."""
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

from PIL import Image
from visual import compare

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
from capture_frame import stable_frame


@patch("capture_frame.time.sleep", return_value=None)
class Capture(unittest.TestCase):
    def test_changes_restart_the_stability_count(self, sleep):
        frames = iter([b"a", b"a", b"b", b"a", b"c", b"c", b"c"])
        self.assertEqual(stable_frame(frames.__next__), b"c")

    def test_continuous_changes_fail(self, sleep):
        with self.assertRaises(RuntimeError):
            stable_frame(iter([b"a", b"b"] * 10).__next__)

    def test_stable_regression_fails_comparison(self, sleep):
        with TemporaryDirectory() as directory:
            reference = Path(directory) / "reference.png"
            capture = Path(directory) / "capture.png"
            image = Image.new("RGB", (11, 5))
            image.save(reference)
            # One level and one pixel beyond the comparator's tolerances.
            image.paste((13, 0, 0), (0, 0, 11, 3))
            image.save(capture)
            capture.write_bytes(stable_frame(capture.read_bytes))
            self.assertIn("33 changed pixels", compare(reference, capture))
            self.assertTrue(capture.with_suffix(".diff.png").exists())


if __name__ == "__main__":
    unittest.main()
