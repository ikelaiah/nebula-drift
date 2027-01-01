"""Compare isolated GVim captures against the reviewed README screenshots."""
import sys
from itertools import product
from pathlib import Path

from PIL import Image, ImageChops


def compare(reference, capture):
    with Image.open(reference) as image:
        expected = image.convert("RGB")
    with Image.open(capture) as image:
        actual = image.convert("RGB")
    if actual.size != expected.size:
        return f"expected {expected.size}, got {actual.size}"
    diff = ImageChops.difference(expected, actual)
    red, green, blue = diff.split()
    delta = ImageChops.lighter(red, ImageChops.lighter(green, blue))
    # Ignore minor anti-aliasing shifts, but flag a changed token or cursor.
    changed = sum(delta.histogram()[13:])
    print(f"{capture}: {changed} pixels differ by more than 12 levels")
    if changed > 32:
        diff.save(capture.with_suffix(".diff.png"))
        box = delta.point(lambda value: 255 if value > 12 else 0).getbbox()
        return f"{changed} changed pixels in box {box}"


if __name__ == "__main__":
    errors = []
    for theme, extensions in (("omega", ("py", "js", "split")), ("rosette", ("py", "sql", "lua", "ini", "js", "split"))):
        for mode, ext, suffix in product(("dark", "light"), extensions, ("", "-hc")):
            path = Path(theme) / mode / f"{ext}{suffix}.png"
            error = compare(Path("assets") / path, Path(sys.argv[1]) / path)
            if error:
                print(f"::error file=assets/{path}::{path}: {error}", flush=True)
                errors.append(f"{path}: {error}")
    if errors:
        sys.exit("\n".join(errors))
