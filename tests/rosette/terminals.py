"""Run with Python 3.11+ from the repository root."""
import json
import re
import tomllib
from pathlib import Path

names = "black red green yellow blue magenta cyan white".split()
palettes = tomllib.loads(Path("palettes/rosette.toml").read_text())
for mode in ("dark", "light"):
    with Path(f"terminals/alacritty/rosette-{mode}.toml").open("rb") as stream:
        colors = tomllib.load(stream)["colors"]
    lines = Path(f"terminals/kitty/rosette-{mode}.conf").read_text().splitlines()
    kitty = dict(line.split() for line in lines if line and not line.startswith("#"))
    mintty = {}
    for line in Path(f"terminals/mintty/rosette-{mode}.minttyrc").read_text().splitlines():
        key, rgb = line.split("=")
        assert key not in mintty, key
        mintty[key] = "#" + bytes(map(int, rgb.split(","))).hex().upper()
    windows = json.loads(Path(f"terminals/windows-terminal/rosette-{mode}.json").read_text())
    assert windows.pop("name") == f"Rosette {mode.title()}"
    for option, mintty_key, windows_key in [
        ("foreground", "ForegroundColour", "foreground"),
        ("background", "BackgroundColour", "background"),
        ("cursor", "CursorColour", "cursorColor"),
        ("selection_background", "HighlightBackgroundColour", "selectionBackground"),
    ]:
        assert mintty.pop(mintty_key) == windows.pop(windows_key) == kitty[option], (mode, option)
    assert mintty.pop("HighlightForegroundColour") == kitty["selection_foreground"]
    palette = palettes[mode]
    for section, key, option, role in [
        ("primary", "background", "background", "void"),
        ("primary", "foreground", "foreground", "text"),
        ("selection", "text", "selection_foreground", "bright"),
        ("selection", "background", "selection_background", "selected"),
        ("cursor", "cursor", "cursor", "bright"),
        ("cursor", "text", "cursor_text_color", "void"),
    ]:
        assert colors[section][key] == kitty[option] == palette[role][0].upper(), (mode, option)
    for i in range(16):
        value = colors["normal" if i < 8 else "bright"][names[i % 8]]
        assert re.fullmatch("#[0-9A-F]{6}", value) and value == kitty[f"color{i}"], (mode, i)
        name = names[i % 8]
        assert mintty.pop(("Bold" if i >= 8 else "") + name.title()) == value, (mode, i)
        assert windows.pop("bright" + name.title() if i >= 8 else name) == value, (mode, i)
    assert not mintty and not windows, (mintty, windows)
    print(f"Verified {mode} terminal profiles")
