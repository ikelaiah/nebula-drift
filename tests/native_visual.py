"""Check a directory of 32 real editor captures of samples/omega/python.py."""
import argparse
from pathlib import Path
import tomllib

from PIL import Image


def check(path, palette):
    with Image.open(path) as image:
        counts = {color: size for size, color in image.convert("RGB").getcolors(image.width * image.height)}
        minimum = image.width * image.height // 4

    def pixels(role):
        return counts.get(tuple(bytes.fromhex(palette[role][1:])), 0)

    tokens = ("keyword", "function", "string", "number", "type")
    if pixels("canvas") < minimum or sum(pixels(key) > 1 for key in tokens) < 2:
        raise ValueError(f"{path} does not show the expected background and syntax")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("captures", type=Path)
    args = parser.parse_args()
    sources = sorted((Path(__file__).resolve().parents[1] / "editors/helix").glob("*.toml"))
    if len(sources) != 8:
        raise ValueError("Expected eight variants")
    for source in sources:
        palette = tomllib.loads(source.read_text())["palette"]
        for editor in ("zed", "helix", "kate", "kdevelop"):
            check(args.captures / f"{editor}-{source.stem}.png", palette)
    print("All 32 editor captures match the expected palettes")


if __name__ == "__main__":
    main()
