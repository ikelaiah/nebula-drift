"""Check each native theme against independently packaged VS Code colours."""
import json
from pathlib import Path
import tomllib
import sys
import unittest

sys.dont_write_bytecode = True
from accessibility import contrast

ROOT = Path(__file__).resolve().parents[1] / "editors"


class NativeThemes(unittest.TestCase):
    def test_variants(self):
        sources = sorted((ROOT / "vscode/themes").glob("*.json"))
        self.assertEqual(len(sources), 8)
        for folder, ext in (("zed", "json"), ("helix", "toml"), ("kde", "theme")):
            self.assertEqual({p.name for p in (ROOT / folder).iterdir()},
                             {f"nebula-drift-{p.stem}.{ext}" for p in sources})
        for path in sources:
            with self.subTest(theme=path.stem):
                self.check_theme(path)

    def check_theme(self, path):
        reference = json.loads(path.read_bytes())
        slug = "nebula-drift-" + path.stem
        zed, = json.loads((ROOT / "zed" / (slug + ".json")).read_bytes())["themes"]
        kde = json.loads((ROOT / "kde" / (slug + ".theme")).read_bytes())
        hx = tomllib.loads((ROOT / "helix" / (slug + ".toml")).read_text())
        self.assertEqual(zed["appearance"], reference["type"])
        self.assertEqual(zed["name"], reference["name"])
        self.assertEqual(kde["metadata"]["name"], reference["name"])
        self.assertEqual(len(kde["text-styles"]), 31)
        self.assertEqual(len(kde["editor-colors"]), 28)
        style = zed["style"]
        self.assertEqual(style["terminal.background"], reference["colors"]["terminal.background"])
        for hue in "black red green yellow blue magenta cyan white".split():
            for bright in (False, True):
                terminal = "terminal.ansi." + ("bright_" if bright else "") + hue
                vscode = "terminal.ansi" + ("Bright" if bright else "") + hue.title()
                self.assertEqual(style[terminal], reference["colors"][vscode])
        palette = hx.pop("palette")
        for rule in hx.values():
            for field in ("fg", "bg"):
                if field in rule:
                    self.assertIn(rule[field], palette)
        bg = reference["colors"]["editor.background"]
        self.assertEqual(bg, style["editor.background"])
        self.assertEqual(bg, palette[hx["ui.background"]["bg"]])
        self.assertEqual(bg, kde["editor-colors"]["BackgroundColor"])
        for key, name in (("keyword", "Keyword"), ("function", "Function"), ("variable", "Variable"),
                          ("type", "DataType"), ("number", "DecVal"), ("string", "String"),
                          ("comment", "Comment"), ("operator", "Operator")):
            color = reference["semanticTokenColors"][key]["foreground"]
            self.assertEqual(color, style["syntax"][key]["color"])
            self.assertEqual(color, palette[hx[key]["fg"]])
            self.assertEqual(color, kde["text-styles"][name]["text-color"])
        colors = {entry["color"] for entry in style["syntax"].values()}
        colors.update(entry["text-color"] for entry in kde["text-styles"].values())
        colors.update(palette[v["fg"]] for k, v in hx.items()
                      if "fg" in v and not k.startswith("ui."))
        for color in colors:
            self.assertGreaterEqual(contrast(color, bg), 7 if slug.endswith("-hc") else 4.5)
            self.assertGreaterEqual(contrast(color, palette["line"]), 4.5)
        self.assertGreaterEqual(contrast(palette["selected_text"], palette["selection"]), 4.5)


if __name__ == "__main__":
    unittest.main()
