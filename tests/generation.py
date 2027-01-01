"""Check regeneration in a disposable checkout, including invalid input and drift."""
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import tomllib
import unittest

from accessibility import contrast

ROOT = Path(__file__).resolve().parents[1]


class Generation(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        for folder in ("colors", "palettes", "scripts", "src"):
            shutil.copytree(ROOT / folder, self.root / folder)

    def generate(self, *args, success=True):
        proc = subprocess.run([sys.executable, "scripts/generate.py", *args],
                              cwd=self.root, capture_output=True, text=True)
        self.assertEqual(proc.returncode == 0, success, proc.stderr)
        return proc.stderr

    def snapshot(self):
        return {p.relative_to(self.root): p.read_bytes() for p in self.root.rglob("*") if p.is_file()}

    def test_roundtrip(self):
        self.generate()
        expected = self.snapshot()
        profiles = [p for p in expected if p.parts[0] == "terminals"]
        self.assertEqual(len(profiles), 64)
        for path in profiles:
            self.assertEqual(expected[path], (ROOT / path).read_bytes())
        self.generate("--check")
        self.generate()
        self.assertEqual(self.snapshot(), expected)
        for name in ("omega", "rosette"):
            profile = self.root / f"terminals/kitty/{name}-dark.conf"
            profile.write_text("stale")
            self.assertIn(profile.name, self.generate("--check", "--theme", name, success=False))
            self.assertEqual(profile.read_text(), "stale")
            self.generate("--theme", name)
            self.assertEqual(self.snapshot(), expected)

    def test_standalone_engine(self):
        self.generate()
        expected = self.snapshot()
        for name in ("omega", "rosette"):
            (self.root / f"colors/nebula-drift-{name}.vim").unlink()
        self.generate()
        self.assertEqual(expected, self.snapshot())

        engine = self.root / "src/common/engine.vim"
        engine.write_text(engine.read_text(encoding="utf-8") + '" shared change\n', encoding="utf-8")
        error = self.generate("--check", success=False)
        for name in ("omega", "rosette"):
            self.assertIn(f"nebula-drift-{name}.vim", error)
        self.generate()
        self.generate("--check")
        for name in ("omega", "rosette"):
            text = (self.root / f"colors/nebula-drift-{name}.vim").read_text(encoding="utf-8")
            self.assertIn('" shared change', text)
            self.assertNotIn("@theme@", text)

    def test_palette_edit(self):
        self.generate()
        for name, key in (("omega", "fg0"), ("rosette", "text")):
            palette = self.root / f"palettes/{name}.toml"
            lines = palette.read_text().splitlines()
            i = next(i for i, line in enumerate(lines) if line.startswith(key + " = "))
            rgb = lines[i].split('"')[1]
            lines[i] = lines[i].replace(rgb, "#123456")
            palette.write_text("\n".join(lines) + "\n")
            before = self.snapshot()
            self.assertIn(f"nebula-drift-{name}.vim", self.generate("--check", success=False))
            self.assertEqual(before, self.snapshot())
            self.generate()
            changed = [path for path, data in self.snapshot().items() if before[path] != data]
            self.assertEqual(len(changed), 16)
            for folder, suffix in (("emacs", "-theme.el"), ("geany", ".conf"), ("micro", ".micro")):
                self.assertIn(Path(f"editors/{folder}/nebula-drift-{name}-dark{suffix}"), changed)
            for editor, ext in (("zed", "json"), ("helix", "toml"), ("kde", "theme")):
                self.assertIn(Path(f"editors/{editor}/nebula-drift-{name}-dark.{ext}"), changed)
            self.assertIn(Path(f"editors/vscode/themes/{name}-dark.json"), changed)
            self.assertTrue(all(name in p.name for p in changed))
            self.generate("--check")

    def test_live_ansi(self):
        for theme in ("omega", "rosette"):
            path = self.root / f"palettes/{theme}.toml"
            data = tomllib.loads(path.read_text())
            for mode, roles in data.items():
                slots = roles["ansi"]["normal"] + roles["ansi"]["bright"]
                for enhanced in (0, 1):
                    active = roles | roles["high_contrast"] if enhanced else roles
                    expected = [active.get(slot, slot) for slot in slots]
                    expected = [v[0] if isinstance(v, list) else v for v in expected]
                    # The same slot may be a foreground or part of a prompt.
                    # Check the actual resolved colours, including HC overrides.
                    canvas = active["bg0"] if theme == "omega" else active["void"][0]
                    for i, color in enumerate(expected):
                        with self.subTest(theme=theme, mode=mode, hc=enhanced, slot=i):
                            self.assertGreaterEqual(contrast(color, canvas), 4.5)
                    for white in (7, 15):
                        with self.subTest(theme=theme, mode=mode, hc=enhanced, pair=(0, white)):
                            self.assertGreaterEqual(contrast(expected[0], expected[white]), 3)
                    subprocess.run(["nvim", "--headless", "-u", "NONE", "-i", "NONE",
                                    "-l", ROOT / "tests/ansi.lua", theme, mode,
                                    str(enhanced), json.dumps(expected)], cwd=self.root, check=True)

    def test_bad_input_does_not_write(self):
        for name, old, new, message in [
            ("omega", "bg0 = \"#", "bg0 = \"x", "RGB"),
            ("omega", "'rose0', ", "", "eight"),
            ("omega", "'rose0'", "false", "ANSI slot"),
            ("omega", 'fg0 = "#eedcb8"', 'fg0 = "#eedcb8ff"', "RGB"),
            ("rosette", ", 232]", ", true]", "xterm"),
            ("rosette", "'red'", "'unknown'", "ANSI slot"),
            ("rosette", ", 232]", ", 256]", "xterm"),
            ("rosette", "[dark.high_contrast]", "[dark.high_contrast]\nextra = 1", "Unknown"),
        ]:
            with self.subTest(name=name, error=message):
                path = self.root / f"palettes/{name}.toml"
                original = path.read_text()
                self.assertIn(old, original)
                path.write_text(original.replace(old, new, 1))
                before = self.snapshot()
                self.assertIn(message, self.generate(success=False))
                self.assertEqual(self.snapshot(), before)
                path.write_text(original)


if __name__ == "__main__":
    unittest.main()
