"""Exercise release policy and reject incomplete or modified downloads."""
from pathlib import Path
import re
import sys
import tempfile
import unittest
import zipfile

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
import release


class Release(unittest.TestCase):
    def test_documentation(self):
        for name in ("README.md", "CHANGELOG.md", "MIGRATION.md", "ENGINEERING.md"):
            text = Path(name).read_text(encoding="utf-8")
            for link in re.findall(r"\]\(([^)]+)\)", text):
                path = link.split("#")[0]
                if path and "://" not in path:
                    self.assertTrue(Path(path).exists(), f"{name} links to missing {path}")

    def test_documentation_screenshots(self):
        # DocSprout requires images inside docs/. Keep the visual references authoritative.
        for page in Path("docs").glob("*.md"):
            for image in re.findall(r"!\[[^]]*\]\((assets/[^)]+\.png)\)", page.read_text(encoding="utf-8")):
                self.assertEqual((page.parent / image).read_bytes(), Path(image).read_bytes(),
                                 f"Refresh docs/{image} from {image}")

    def test_versions(self):
        for tag in ("v2.0.0", "v10.12.34"):
            self.assertEqual(release.version(tag), tag)
        for tag in ("preview", "2.0.0", "v2", "v2.0", "v02.0.0", "v2.00.0", "v2.0.01",
                    "v2.0.0-rc.1", "v2.0.0+build", "v2.0.0/other", "v2.0.0\n"):
            with self.subTest(tag=tag), self.assertRaises(ValueError):
                release.version(tag)

    def test_assets(self):
        with tempfile.TemporaryDirectory() as tmp:
            assets, installed = Path(tmp) / "assets", Path(tmp) / "installed"
            label = "v2.0.0"
            release.build(assets, label)
            release.verify(assets, label, installed)
            self.assertEqual({p.name for p in assets.iterdir()}, {
                "nebula-drift-v2.0.0.zip", "nebula-drift-terminals-v2.0.0.zip",
                "nebula-drift-omega.vim", "nebula-drift-rosette.vim", "SHA256SUMS"})
            self.assertEqual(len(list((installed / "terminals").glob("*/*"))), 16)
            sums = assets / "SHA256SUMS"
            sums.write_bytes(sums.read_bytes().splitlines(keepends=True)[0])
            with self.assertRaisesRegex(ValueError, "SHA256SUMS"):
                release.verify(assets, label, installed)
            standalone = assets / "nebula-drift-omega.vim"
            original = standalone.read_bytes()
            standalone.write_bytes(b"changed")
            sums.write_bytes(release.manifest(assets, label))
            with self.assertRaisesRegex(ValueError, "Standalone"):
                release.verify(assets, label, installed)
            standalone.write_bytes(original)
            with zipfile.ZipFile(assets / "nebula-drift-v2.0.0.zip", "a") as archive:
                archive.writestr("unexpected.vim", b"extra")
            sums.write_bytes(release.manifest(assets, label))
            with self.assertRaisesRegex(ValueError, "Unexpected"):
                release.verify(assets, label, installed)
            standalone.unlink()
            with self.assertRaisesRegex(ValueError, "missing"):
                release.verify(assets, label, installed)


if __name__ == "__main__":
    unittest.main()
