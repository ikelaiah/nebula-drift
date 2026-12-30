"""Check a fresh VS Code or VSCodium capture against each theme's reference palette."""
import json
from pathlib import Path
import sys
from PIL import Image


def count_colors(path):
    with Image.open(path) as image:
        if image.size != (1180, 760):
            raise ValueError(f"{path}: expected a 1180×760 Xvfb display")
        # Exclude editor branding, tabs, notifications and the status bar.
        region = image.convert("RGB").crop((80, 110, 850, 665))
        return {bytes(rgb).hex(): n for n, rgb in region.getcolors(region.width * region.height)}


if __name__ == "__main__":
    captures = Path(sys.argv[1])
    paths = sorted(Path("editors/vscode/themes").glob("*.json"))
    if len(paths) != 8:
        sys.exit("Expected eight theme files")
    for path in paths:
        theme = json.loads(path.read_text())
        name = path.with_suffix(".png").name
        reference = count_colors(Path("assets/vscode") / name)
        actual = count_colors(captures / name)
        colors = [theme["colors"][key] for key in ("editor.background", "editor.lineHighlightBackground")]
        colors += [theme["semanticTokenColors"][key]["foreground"] for key in ("keyword", "function", "string")]
        for color in colors:
            key = color[1:].lower()
            expected = reference.get(key, 0)
            if not expected or actual.get(key, 0) < expected * .5:
                sys.exit(f"{name}: {color} missing or underrepresented in the editor")
        print(name, "canvas, cursor line and syntax colours passed")
