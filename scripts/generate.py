"""Generate standalone Vim colour schemes, VS Code themes and terminal profiles."""
import argparse
import json
import re
import sys
import tomllib
from dataclasses import dataclass, replace
from pathlib import Path
from textwrap import indent

sys.dont_write_bytecode = True
from generators import native, vscode

ROOT = Path(__file__).resolve().parents[1]
THEMES = ("omega", "rosette")
MODES = ("dark", "light")
NAMES = "black red green yellow blue magenta cyan white".split()
HEX = re.compile(r"#[0-9a-fA-F]{6}")


@dataclass
class Palette:
    roles: dict
    high_contrast: dict
    slots: list[str]

    def rgb(self, role):
        value = self.roles[role]
        return value if isinstance(value, str) else value[0]


def parse(theme, data):
    if set(data) != set(MODES):
        raise ValueError(f"{theme} requires dark and light palettes")
    result = {}
    for mode, table in data.items():
        if not isinstance(table, dict) or not all(
            isinstance(table.get(k), dict) for k in ("high_contrast", "ansi")
        ):
            raise ValueError(f"Expected {mode} roles, high_contrast and ansi tables")
        roles = dict(table)
        enhanced = roles.pop("high_contrast").copy()
        ansi = roles.pop("ansi")
        if not enhanced.keys() <= roles.keys():
            raise ValueError(f"Unknown {mode} high-contrast role")
        normalize = str.upper if theme == "rosette" else str.lower
        for entries in (roles, enhanced):
            for key, value in entries.items():
                if not re.fullmatch(r"[a-z][a-zA-Z0-9_]*", key):
                    raise ValueError(f"Invalid role name {key}")
                if theme == "rosette":
                    if not (isinstance(value, list) and len(value) == 2
                            and type(value[1]) is int and 16 <= value[1] <= 255):
                        raise ValueError(f"Invalid {mode} xterm pair for {key}")
                    value = value[0]
                if not isinstance(value, str) or not HEX.fullmatch(value):
                    raise ValueError(f"Invalid {mode} RGB for {key}")
                entries[key] = ([normalize(value), entries[key][1]] if theme == "rosette"
                                else normalize(value))
        if set(ansi) != {"normal", "bright"}:
            raise ValueError(f"Expected normal and bright ANSI rows in {mode}")
        slots = []
        for row in ("normal", "bright"):
            if not isinstance(ansi[row], list) or len(ansi[row]) != 8:
                raise ValueError(f"Expected eight {mode} {row} slots")
            for slot in ansi[row]:
                if not isinstance(slot, str) or (slot not in roles and not HEX.fullmatch(slot)):
                    raise ValueError(f"Invalid {mode} ANSI slot {slot}")
                slots.append(slot if slot in roles else normalize(slot))
        result[mode] = Palette(roles, enhanced, slots)
    if result["dark"].roles.keys() != result["light"].roles.keys():
        raise ValueError(f"{theme} needs the same roles in both modes")
    return result


def terminals(theme, mode, palette, enhanced):
    """Retain each terminal's existing profile IDs, optional settings and ordering."""
    stem = f"{theme}-{mode}"
    if enhanced:
        stem += "-hc"
        palette = replace(palette, roles=palette.roles | palette.high_contrast)
    label = mode + (" high contrast" if enhanced else "")
    rgb = palette.rgb
    ansi = [rgb(v) if v in palette.roles else v for v in palette.slots]
    if theme == "omega":
        fg, bg = rgb("fg0"), rgb("bg0")
        cursor, text, selection = fg, rgb("selectionText"), rgb("selection")
        primary = dict(foreground=fg, background=bg)
        highlight = dict(selection_background=selection, selection_foreground=text)
        windows = dict(name=f"Nebula Drift Omega {mode.title()}", background=bg, foreground=fg)
        lines = []
    else:
        fg, bg = rgb("text"), rgb("void")
        cursor, text, selection = rgb("bright"), rgb("bright"), rgb("selected")
        primary = dict(background=bg, foreground=fg)
        highlight = dict(selection_foreground=text, selection_background=selection,
                         url_color=rgb("blue"), active_border_color=rgb("violet"),
                         inactive_border_color=rgb("edge"), active_tab_background=selection,
                         active_tab_foreground=text, inactive_tab_background=rgb("panel"),
                         inactive_tab_foreground=fg)
        windows = dict(name=f"Rosette {mode.title()}", foreground=fg, background=bg)
        lines = [f"# Nebula Drift: Rosette {label} — Alacritty 0.13+"]

    if enhanced:
        windows["name"] += " High Contrast"
    alacritty = {
        "primary": primary,
        "cursor": dict(text=bg, cursor=cursor),
        "selection": dict(text=text, background=selection),
        "normal": dict(zip(NAMES, ansi[:8], strict=True)),
        "bright": dict(zip(NAMES, ansi[8:], strict=True)),
    }
    for section, entries in alacritty.items():
        if lines:
            lines.append("")
        lines.append(f"[colors.{section}]")
        lines.extend(f'{k} = "{v}"' for k, v in entries.items())
    yield f"alacritty/{stem}.toml", "\n".join(lines) + "\n"

    kitty = dict(primary, cursor=cursor, cursor_text_color=bg, **highlight)
    lines = [f"# Nebula Drift: Rosette {label} — kitty"] if theme == "rosette" else []
    lines.extend(f"{k} {v}" for k, v in kitty.items())
    lines.append("")
    lines.extend(f"color{i} {v}" for i, v in enumerate(ansi))
    yield f"kitty/{stem}.conf", "\n".join(lines) + "\n"

    mintty = dict(ForegroundColour=fg, BackgroundColour=bg, CursorColour=cursor,
                  HighlightBackgroundColour=selection, HighlightForegroundColour=text)
    windows.update(cursorColor=cursor, selectionBackground=selection)
    for i, value in enumerate(ansi):
        name = NAMES[i % 8]
        mintty[("Bold" if i >= 8 else "") + name.title()] = value
        windows["bright" + name.title() if i >= 8 else name] = value
    lines = [key + "=" + ",".join(map(str, bytes.fromhex(value[1:])))
             for key, value in mintty.items()]
    yield f"mintty/{stem}.minttyrc", "\n".join(lines) + "\n"
    yield f"windows-terminal/{stem}.json", json.dumps(windows, indent=2) + "\n"

    shared = dict(foreground=fg, background=bg)
    shared["selection-foreground"] = text
    shared["selection-background"] = selection

    ghostty = {**shared, "cursor-color": cursor, "cursor-text": bg}
    lines = [f"{key} = {value}" for key, value in ghostty.items()]
    lines.extend(f"palette = {i}={value}" for i, value in enumerate(ansi))
    yield f"ghostty/{stem}", "\n".join(lines) + "\n"

    lines = ["[cursor]", f"color={bg[1:]} {cursor[1:]}", "", "[colors]"]
    lines.extend(f"{key}={value[1:]}" for key, value in shared.items())
    for row, values in (("regular", ansi[:8]), ("bright", ansi[8:])):
        lines.extend(f"{row}{i}={value[1:]}" for i, value in enumerate(values))
    yield f"foot/{stem}.ini", "\n".join(lines) + "\n"

    wezterm = dict(foreground=fg, background=bg, cursor_bg=cursor, cursor_fg=bg,
                   cursor_border=cursor, selection_fg=text, selection_bg=selection,
                   ansi=ansi[:8], brights=ansi[8:])
    lines = ["[colors]", *(f"{k} = {json.dumps(v)}" for k, v in wezterm.items()),
             "", "[metadata]", f'name = "{stem}"']
    yield f"wezterm/{stem}.toml", "\n".join(lines) + "\n"

    rio = dict(shared, cursor=cursor)
    for i, value in enumerate(ansi):
        rio[("" if i < 8 else "light-") + NAMES[i % 8]] = value
    lines = ["[colors]", *(f'{k} = "{v}"' for k, v in rio.items())]
    yield f"rio/{stem}.toml", "\n".join(lines) + "\n"


def vim_palettes(palettes):
    blocks = []
    for mode in MODES:
        p = palettes[mode]
        for name, roles in [(mode, p.roles), (mode + "_hc", p.high_contrast)]:
            lines = [f"let s:{name} = {{"]
            for key, value in roles.items():
                channels = [value] if isinstance(value, str) else value
                lines.append(f"      \\ '{key}': {channels!r},")
            lines.append("      \\ }")
            blocks.append("\n".join(lines))
        blocks.append(f"let s:{mode}_ansi = {p.slots!r}")
    return "\n\n".join(blocks)


def standalone(theme, palettes):
    """Assemble script-local helpers so a single copied Vim file still works."""
    source = ROOT / "src"
    template = (source / "themes" / f"{theme}.vim").read_text(encoding="utf-8")

    def common(name):
        code = (source / "common" / f"{name}.vim").read_text(encoding="utf-8")
        return code.replace("@theme@", theme).strip()

    header = '" Generated by scripts/generate.py. Edit src/ and palettes/ instead.\n'
    indexed = int(theme == "rosette")
    engine = f"let s:indexed = {indexed}\n" + vim_palettes(palettes) + "\n\n" + common("engine")
    for section, content in (("engine", engine), ("plugins", common("plugins")),
                             ("links", common("links"))):
        marker = re.compile(rf'^([ ]*)" @{section}$', re.MULTILINE)
        template, count = marker.subn(lambda m: indent(content, m[1]), template)
        if count != 1:
            raise ValueError(f"Expected one {section} marker for {theme}")
    return header + template + "\n" + common("lifecycle") + "\n"


def generate(theme):
    path = ROOT / "palettes" / f"{theme}.toml"
    palettes = parse(theme, tomllib.loads(path.read_text(encoding="utf-8")))
    yield ROOT / "colors" / f"nebula-drift-{theme}.vim", standalone(theme, palettes)
    for mode in MODES:
        for enhanced in (False, True):
            name, content = vscode.render(theme, mode, palettes[mode], enhanced)
            yield ROOT / "editors/vscode" / name, content
            for name, content in native.render(theme, mode, palettes[mode], enhanced):
                yield ROOT / "editors" / name, content
            for name, content in terminals(theme, mode, palettes[mode], enhanced):
                yield ROOT / "terminals" / name, content


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="fail on stale output")
    parser.add_argument("--theme", choices=THEMES, help="limit generation to one theme")
    args = parser.parse_args()
    themes = (args.theme,) if args.theme else THEMES
    # Validate all inputs before modifying the first output.
    outputs = [item for theme in themes for item in generate(theme)]
    stale = []
    for path, content in outputs:
        if path.exists() and path.read_bytes() == content.encode("utf-8"):
            continue
        if args.check:
            stale.append(str(path.relative_to(ROOT)))
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content, encoding="utf-8", newline="\n")
    if stale:
        raise SystemExit("Run python3 scripts/generate.py to refresh " + ", ".join(stale))


if __name__ == "__main__":
    main()
