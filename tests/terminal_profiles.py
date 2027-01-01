"""Decode every shipped profile independently and compare with the source palettes."""
import configparser
from itertools import product
import json
from pathlib import Path
import tomllib

from accessibility import contrast

ROOT = Path("terminals")
HUES = "black red green yellow blue magenta cyan white".split()


def fields(path, separator=None):
    result = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        if line and not line.startswith("#"):
            key, value = line.split(separator, 1)
            assert key not in result, (path, key)
            result[key] = value
    return result


def decode(stem):
    def table(name):
        return tomllib.loads((ROOT / name / (stem + ".toml")).read_text())["colors"]

    a = table("alacritty")
    yield "alacritty", [a["primary"]["background"], a["primary"]["foreground"],
                        a["cursor"]["cursor"], a["cursor"]["text"],
                        a["selection"]["background"], a["selection"]["text"],
                        *(a[row][key] for row in ("normal", "bright") for key in HUES)]

    k = fields(ROOT / "kitty" / (stem + ".conf"))
    yield "kitty", [k["background"], k["foreground"], k["cursor"], k["cursor_text_color"],
                    k["selection_background"], k["selection_foreground"],
                    *(k[f"color{i}"] for i in range(16))]

    m = fields(ROOT / "mintty" / (stem + ".minttyrc"), "=")
    m = {key: "#" + bytes(map(int, value.split(","))).hex() for key, value in m.items()}
    yield "mintty", [m["BackgroundColour"], m["ForegroundColour"], m["CursorColour"], None,
                     m["HighlightBackgroundColour"], m["HighlightForegroundColour"],
                     *(m[row + key.title()] for row in ("", "Bold") for key in HUES)]

    w = json.loads((ROOT / "windows-terminal" / (stem + ".json")).read_text())
    assert w["name"].endswith(" High Contrast") == stem.endswith("-hc")
    yield "windows-terminal", [w["background"], w["foreground"], w["cursorColor"], None,
                               w["selectionBackground"], None, *(w[key] for key in HUES),
                               *(w["bright" + key.title()] for key in HUES)]

    g = {}
    for line in (ROOT / "ghostty" / stem).read_text().splitlines():
        key, value = line.split(" = ")
        if key == "palette":
            key, value = value.split("=")
        assert key not in g
        g[key] = value
    yield "ghostty", [g["background"], g["foreground"], g["cursor-color"], g["cursor-text"],
                      g["selection-background"], g["selection-foreground"],
                      *(g[str(i)] for i in range(16))]

    f = configparser.ConfigParser()
    f.read(ROOT / "foot" / (stem + ".ini"))
    c = f["colors"]
    text, cursor = f["cursor"]["color"].split()
    yield "foot", ["#" + v for v in (c["background"], c["foreground"], cursor, text,
                   c["selection-background"], c["selection-foreground"],
                   *(c[row + str(i)] for row in ("regular", "bright") for i in range(8)))]

    z = table("wezterm")
    assert z["cursor_border"] == z["cursor_bg"]
    yield "wezterm", [z["background"], z["foreground"], z["cursor_bg"], z["cursor_fg"],
                      z["selection_bg"], z["selection_fg"], *z["ansi"], *z["brights"]]

    r = table("rio")
    yield "rio", [r["background"], r["foreground"], r["cursor"], None,
                  r["selection-background"], r["selection-foreground"],
                  *(r[row + key] for row in ("", "light-") for key in HUES)]


def check():
    count = 0
    for theme, mode, suffix in product(("omega", "rosette"), ("light", "dark"), ("", "-hc")):
        stem = f"{theme}-{mode}{suffix}"
        p = tomllib.loads(Path(f"palettes/{theme}.toml").read_text(encoding="utf-8"))[mode]
        if suffix:
            p.update(p["high_contrast"])

        def rgb(role):
            value = p.get(role, role)
            return value if isinstance(value, str) else value[0]

        names = ("bg0", "fg0", "fg0", "selection", "selectionText") if theme == "omega" else (
            "void", "text", "bright", "selected", "bright")
        bg, fg, cursor, selection, text = map(rgb, names)
        ansi = [rgb(key) for key in p["ansi"]["normal"] + p["ansi"]["bright"]]
        assert min(contrast(bg, ink) for ink in [fg, cursor, *ansi]) >= 4.5, stem
        assert contrast(selection, bg) >= 3 and contrast(selection, text) >= 4.5, stem
        for terminal, actual in decode(stem):
            # Some formats expose no separate cursor or selection ink.
            expected = [bg, fg, cursor, bg, selection, text, *ansi]
            if terminal in ("mintty", "windows-terminal", "rio"):
                expected[3] = None
            if terminal == "windows-terminal":
                expected[5] = None
            assert [v and v.lower() for v in actual] == [v and v.lower() for v in expected], (terminal, stem)
            count += 1
    assert count == 64
    print(f"Verified {count} terminal profiles")


if __name__ == "__main__":
    check()
