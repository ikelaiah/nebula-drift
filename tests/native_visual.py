"""Verify the native editor galleries against the shared colour roles."""
import argparse
from hashlib import sha256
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
    parser.add_argument("captures", type=Path, nargs="?",
                        help="check the separate Zed, Helix, Kate and KDevelop capture set")
    args = parser.parse_args()
    sources = sorted((Path(__file__).resolve().parents[1] / "editors/helix").glob("*.toml"))
    if len(sources) != 8:
        raise ValueError("Expected eight variants")
    seen = set()
    for source in sources:
        palette = tomllib.loads(source.read_text())["palette"]
        if args.captures:
            for editor in ("zed", "helix", "kate", "kdevelop"):
                check(args.captures / f"{editor}-{source.stem}.png", palette)
            continue
        for editor in ("emacs", "geany", "micro"):
            path = Path("assets/editors") / editor / (source.stem + ".png")
            check(path, palette)
            if path.read_bytes() != (Path("docs") / path).read_bytes():
                raise ValueError(f"Refresh docs/{path}")
            with Image.open(path) as image:
                digest = sha256(image.convert("RGB").tobytes()).digest()
            if digest in seen:
                raise ValueError(f"Repeated screenshot: {path}")
            seen.add(digest)
    print(f"Verified {32 if args.captures else len(seen)} native editor captures")


if __name__ == "__main__":
    main()
