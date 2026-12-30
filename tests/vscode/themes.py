"""Independently check the editor manifest, token colours, surfaces and ANSI slots."""
import json
from pathlib import Path
import sys
import tomllib
import unittest

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from accessibility import contrast, simulate

ROOT = Path(__file__).resolve().parents[2]
EXT = ROOT / "editors/vscode"


class Themes(unittest.TestCase):
    def test_manifest(self):
        pkg = json.loads((EXT / "package.json").read_text())
        self.assertFalse({"main", "browser", "dependencies", "activationEvents"} & pkg.keys())
        entries = pkg["contributes"]["themes"]
        self.assertEqual(len(entries), 8)
        self.assertEqual(len({item["label"] for item in entries}), 8)
        self.assertEqual({EXT / item["path"] for item in entries}, set((EXT / "themes").glob("*.json")))
        self.assertEqual((EXT / "LICENSE").read_bytes(), (ROOT / "LICENSE").read_bytes())
        for item in entries:
            with self.subTest(label=item["label"]):
                self.check_variant(item)

    def check_variant(self, item):
        theme, mode, *suffix = Path(item["path"]).stem.split("-")
        self.assertIn(theme, ("omega", "rosette"))
        self.assertIn(mode, ("dark", "light"))
        self.assertIn(suffix, ([], ["hc"]))
        base = ("vs-dark", "hc-black") if mode == "dark" else ("vs", "hc-light")
        self.assertEqual(item["uiTheme"], base[bool(suffix)])
        data = json.loads((EXT / item["path"]).read_text())
        label = f"Nebula Drift {theme.title()} {mode.title()}" + (" High Contrast" if suffix else "")
        self.assertEqual(item["label"], label)
        self.assertEqual(data["type"], mode)
        self.assertEqual(data["name"], item["label"])
        self.assertTrue(data["semanticHighlighting"])
        colors = data["colors"]
        for value in colors.values():
            self.assertRegex(value, r"^#[0-9a-fA-F]{6}([0-9a-fA-F]{2})?$")
        semantic = data["semanticTokenColors"]
        scopes = {name: rule["settings"] for rule in data["tokenColors"] for name in rule["scope"]}
        for token, scope in {"function": "entity.name.function", "variable": "variable",
                             "operator": "keyword.operator", "type": "entity.name.type",
                             "number": "constant.numeric", "string": "string",
                             "keyword": "keyword", "comment": "comment"}.items():
            self.assertEqual(semantic[token], scopes[scope])
        self.assertEqual(scopes["constant.character.escape"]["fontStyle"], "bold")
        self.assertEqual(len({scopes[k]["foreground"] for k in
                              ("entity.name.function", "keyword.operator", "punctuation",
                               "constant.character.escape")}), 4)
        canvas, line = colors["editor.background"], colors["editor.lineHighlightBackground"]
        minimum = 7 if suffix else 4.5
        groups = {"Normal": [None, canvas], "CursorLine": [None, line]}
        for token, style in (semantic | scopes).items():
            fg = style["foreground"]
            self.assertGreaterEqual(contrast(fg, canvas), minimum, token)
            self.assertGreaterEqual(contrast(fg, line), 4.5, token)
            groups[token] = [fg, None]
        errors = []
        simulate(groups, errors, ("function", "type", "keyword", "number", "comment", "variable",
                                  "operator", "string", "punctuation", "constant.character.escape"))
        self.assertFalse(errors, errors)
        for key in ("editor", "editorLineNumber", "editorError", "editorWarning", "editorInfo", "editorHint"):
            self.assertGreaterEqual(contrast(colors[key + ".foreground"], canvas), minimum, key)
        for stem in ("sideBar.", "statusBar.", "statusBar.debugging", "button.", "input.",
                     "list.activeSelection", "editorSuggestWidget.selected", "editor.selection"):
            fg, bg = ("foreground", "background") if stem.endswith(".") else ("Foreground", "Background")
            self.assertGreaterEqual(contrast(colors[stem + fg], colors[stem + bg]), 4.5, stem)
        self.assertGreaterEqual(contrast(colors["editor.selectionBackground"], canvas), 3)
        palette = tomllib.loads((ROOT / f"palettes/{theme}.toml").read_text())[mode]
        if suffix:
            palette.update(palette["high_contrast"])
        for row in ("normal", "bright"):
            for hue, slot in zip("Black Red Green Yellow Blue Magenta Cyan White".split(),
                                 palette["ansi"][row], strict=True):
                target = palette.get(slot, slot)
                key = "terminal.ansi" + ("Bright" if row == "bright" else "") + hue
                self.assertEqual(colors[key].lower(), (target if isinstance(target, str) else target[0]).lower())


if __name__ == "__main__":
    unittest.main()
