"""Exercise release policy and reject incomplete or modified downloads."""
from pathlib import Path
import json
import re
import sys
import tempfile
import unittest
import zipfile

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
import release
import compare


class Release(unittest.TestCase):
    def test_colour_reference(self):
        self.assertEqual(Path("docs/assets/compare.html").read_text(encoding="utf-8"), compare.render())

    def test_documentation(self):
        pages = [Path(name) for name in ("README.md", "CHANGELOG.md", "MIGRATION.md",
                                        "ENGINEERING.md", "CONTRIBUTING.md", "SECURITY.md")]
        for page in [*pages, *Path("docs").glob("*.md")]:
            text = page.read_text(encoding="utf-8")
            for link in re.findall(r"\]\(([^)]+)\)", text):
                path = link.split("#")[0]
                if path and "://" not in path:
                    self.assertTrue((page.parent / path).exists(), f"{page} links to missing {path}")

    def test_current_downloads(self):
        tag = "v" + json.loads(Path("editors/vscode/package.json").read_text())["version"]
        assets = {*release.archives(tag), release.vsix_name(tag), "SHA256SUMS",
                  *(name + ".vim" for name in release.THEMES)}
        readme = Path("README.md").read_text(encoding="utf-8")
        for name in assets:
            self.assertIn(f"`{name}`", readme)
        log = Path("CHANGELOG.md").read_text(encoding="utf-8")
        self.assertEqual(re.search(r"^## \[(v[0-9.]+)\]", log, re.M)[1], tag)
        version_ref = r"(?:nebula-drift(?:-editors|-terminals)?-|--tag |releases/(?:tag|download)/)(v[0-9]+\.[0-9]+\.[0-9]+)"
        for page in [Path("README.md"), Path("ENGINEERING.md"), *Path("docs").glob("*.md")]:
            text = page.read_text(encoding="utf-8")
            for version in re.findall(version_ref, text):
                self.assertEqual(version, tag, page)
            for name in re.findall(r"releases/download/[^/]+/([^\s)]+)", text):
                self.assertIn(name, assets, page)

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
            label = "preview"
            release.build(assets, label)
            release.verify(assets, label, installed)
            self.assertEqual({p.name for p in assets.iterdir()}, {
                "nebula-drift-preview.zip", "nebula-drift-terminals-preview.zip",
                "nebula-drift-editors-preview.zip",
                "nebula-drift-preview.vsix", "nebula-drift-omega.vim", "nebula-drift-rosette.vim", "SHA256SUMS"})
            self.assertEqual(len(list((installed / "terminals").glob("*/*"))), 64)
            self.assertTrue((installed / "docs/terminals.md").is_file())
            self.assertEqual(len(list((installed / "docs/assets/terminals").rglob("*.png"))), 64)
            for app in ("emacs", "geany", "micro"):
                self.assertEqual(len(list((installed / "editors" / app).iterdir())), 8)
                self.assertEqual(len(list((installed / "docs/assets/editors" / app).glob("*.png"))), 8)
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
            with zipfile.ZipFile(assets / "nebula-drift-preview.zip", "a") as archive:
                archive.writestr("unexpected.vim", b"extra")
            sums.write_bytes(release.manifest(assets, label))
            with self.assertRaisesRegex(ValueError, "Unexpected"):
                release.verify(assets, label, installed)
            vsix = assets / "nebula-drift-preview.vsix"
            with zipfile.ZipFile(vsix, "a") as archive:
                archive.writestr("extension/main.js", b"unexpected")
            sums.write_bytes(release.manifest(assets, label))
            with self.assertRaisesRegex(ValueError, "Unexpected or missing VSIX"):
                release.verify(assets, label, installed)
            standalone.unlink()
            with self.assertRaisesRegex(ValueError, "missing"):
                release.verify(assets, label, installed)


if __name__ == "__main__":
    unittest.main()
