"""Generate both embedded Vim palettes and all 16 terminal profiles."""
import argparse
import json
import re
import tomllib
from dataclasses import dataclass
from pathlib import Path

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
        if theme == "omega" and roles.keys() & {"light", "terminal", "saved_terminal", "canvas"}:
            raise ValueError("Omega role collides with script state")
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


def terminals(theme, mode, palette):
    """Retain each terminal's existing profile IDs, optional settings and ordering."""
    stem = f"{theme}-{mode}"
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
        lines = [f"# Nebula Drift: Rosette {mode} — Alacritty 0.13+"]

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
    lines = [f"# Nebula Drift: Rosette {mode} — kitty"] if theme == "rosette" else []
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


def rosette_vim(palettes):
    blocks = []
    for mode in MODES:
        p = palettes[mode]
        for name, roles in [(mode, p.roles), (mode + "_hc", p.high_contrast)]:
            lines = [f"let s:{name} = {{"]
            for key, (colour, index) in roles.items():
                lines.append(f"      \\ '{key}': ['{colour}', {index}],")
            lines.append("      \\ }")
            blocks.append("\n".join(lines))
        blocks.append(f"let s:{mode}_ansi = {p.slots!r}")
    return "\n\n".join(blocks)


def omega_vim(palettes):
    lines = []
    for mode in ("light", "dark"):
        p = palettes[mode]
        lines.append("if s:light" if mode == "light" else "else")
        lines.extend(f"  let s:{key} = '{value}'" for key, value in p.roles.items())
        lines.append("  if get(g:, 'nebula_drift_omega_high_contrast', 0)")
        lines.extend(f"    let s:{key} = '{value}'" for key, value in p.high_contrast.items())
        lines.append("  endif")
        # Resolve references after overlays so new Neovim terminals follow high contrast.
        slots = [f"s:{v}" if v in p.roles else repr(v) for v in p.slots]
        lines.append("  let s:terminal = [" + ", ".join(slots[:8]) + ",")
        lines.append("        \\ " + ", ".join(slots[8:]) + "]")
    lines.append("endif")
    return "\n".join(lines)


def generate(theme):
    path = ROOT / "palettes" / f"{theme}.toml"
    palettes = parse(theme, tomllib.loads(path.read_text(encoding="utf-8")))
    vim = ROOT / "colors" / f"nebula-drift-{theme}.vim"
    source = vim.read_text(encoding="utf-8")
    start = f'" Generated by scripts/generate.py from palettes/{theme}.toml\n'
    end = '" End generated palettes'
    if source.count(start) != 1 or source.count(end) != 1:
        raise ValueError(f"Missing or duplicate palette markers in {vim}")
    first = source.index(start) + len(start)
    last = source.index(end, first)
    render = omega_vim if theme == "omega" else rosette_vim
    yield vim, source[:first] + render(palettes) + "\n" + source[last:]
    for mode in MODES:
        for name, content in terminals(theme, mode, palettes[mode]):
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
