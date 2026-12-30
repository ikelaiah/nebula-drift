"""Audit the Omega palette and resolved editor highlights."""
import json
import sys
import tomllib
from pathlib import Path


sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from accessibility import audit_rgb, contrast


for style, colors in tomllib.loads(Path('palettes/omega.toml').read_text()).items():
    for name, color in colors.items():
        if name.startswith('bg') or name in ('selection', 'selectionText', 'ansi', 'high_contrast'):
            continue
        ratio = contrast(color, colors['bg0'])
        print(f'{style} {name} {ratio:.2f}')
        assert ratio >= (3 if name == 'fg3' else 4.5), (style, name, ratio)


if len(sys.argv) > 1:
    reports = json.loads(Path(sys.argv[1]).read_text())
    assert set(reports) == {"dark", "light", "dark_hc", "light_hc"}
    failures = []
    for mode, groups in reports.items():
        errors = []
        audit_rgb(groups, errors, "NebulaMember")
        canvas = groups["Normal"][1]
        if contrast(groups["VertSplit"][0], canvas) < 3:
            errors.append("VertSplit below 3:1 on the canvas")
        if contrast(*groups["MatchParen"]) < 4.5:
            errors.append("MatchParen below 4.5:1 on its own background")
        marks = ("Operator", "Delimiter", "SpecialChar", "Function")
        if len({groups[name][0] for name in marks}) != len(marks):
            errors.append("Operators, delimiters, escapes and functions must be distinct")
        if groups["Character"][0] != groups["SpecialChar"][0]:
            errors.append("Character literals and escapes must share a foreground")
        for name in ("Visual", "VisualNOS"):
            fg, bg = groups[name]
            if contrast(canvas, bg) < 3 or contrast(fg, bg) < 4.5:
                errors.append(f"{name} selection contrast too low")
        for name, (fg, _) in groups.items():
            if name in ("CursorLine", "Visual", "VisualNOS", "VertSplit", "MatchParen"):
                continue
            if contrast(fg, canvas) < (7 if mode.endswith("_hc") else 4.5):
                errors.append(f"{name} below canvas target")
            if contrast(fg, groups["CursorLine"][1]) < 4.5:
                errors.append(f"{name} below 4.5:1 on cursor line")
        failures.extend(f"{mode}: {error}" for error in errors)
    if failures:
        sys.exit("\n".join(failures))
