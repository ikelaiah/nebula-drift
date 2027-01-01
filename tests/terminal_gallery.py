"""Check published native screenshots against all 64 shipped terminal profiles."""
from hashlib import sha256
from pathlib import Path

from PIL import Image

from accessibility import linear_rgb
from terminal_profiles import decode


def rio_ansi(value):
    # Rio 0.6.1 on Vulkan maps sRGB ANSI fills to Display P3 primaries.
    # The opaque window background is rendered separately.
    red, green, blue = linear_rgb(value)
    linear = (.822462 * red + .177538 * green,
              .033194 * red + .966806 * green,
              .017083 * red + .072397 * green + .910520 * blue)
    return tuple(round(255 * (12.92 * c if c <= .0031308 else 1.055 * c ** (1 / 2.4) - .055))
                 for c in linear)


def check():
    seen = set()
    for profile in Path("terminals/alacritty").glob("*.toml"):
        for app, colours in decode(profile.stem):
            folder = Path("assets/terminals")
            if app != "alacritty":
                folder /= app
            path = folder / (profile.stem + ".png")
            with Image.open(path) as source:
                image = source.convert("RGB")
            assert path.read_bytes() == (Path("docs") / path).read_bytes(), path
            digest = sha256(image.tobytes()).digest()
            assert digest not in seen, f"Duplicate capture: {path}"
            seen.add(digest)
            background = tuple(bytes.fromhex(colours[0][1:]))
            assert image.getpixel((10, 10)) == background, path
            # Require visible text in the heading and both command regions.
            for box in ((10, 14, 300, 44), (10, 55, 245, 128), (10, 150, 300, 203)):
                ink = sum(pixel != background for pixel in image.crop(box).getdata())
                assert ink >= 200, (path, "missing sample text", box)
            # The shared scene prints six cells per block, each cell 10 px wide.
            # Two adjacent rows begin at ~73% of the height (Rio has more padding).
            y = int(image.height * (.69 if app == "rio" else .76))
            for index, value in enumerate(colours[6:]):
                actual = image.getpixel((50 + 60 * (index % 8), y + 20 * (index // 8)))
                expected = rio_ansi(value) if app == "rio" else tuple(bytes.fromhex(value[1:]))
                tolerance = 1 if app == "rio" else 0
                delta = max(abs(a - b) for a, b in zip(actual, expected))
                assert delta <= tolerance, (path, index, actual, expected)
    assert len(seen) == 64
    print("Verified 64 screenshots and 1,024 ANSI swatches")


if __name__ == "__main__":
    check()
