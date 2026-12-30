"""Check the active editor's RGB and xterm-256 highlights against their backgrounds."""
import json
import sys
from pathlib import Path


sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from accessibility import audit_rgb, contrast


def xterm(value):
    if not value:
        return ""
    index = int(value)
    if not 16 <= index <= 255:
        raise ValueError(f"Expected a fixed xterm-256 slot, got {index}")
    if index >= 232:
        return "#" + f"{8 + (index - 232) * 10:02x}" * 3
    cube = (0, 95, 135, 175, 215, 255)
    n = index - 16
    return "#" + "".join(f"{cube[i]:02x}" for i in (n // 36, n // 6 % 6, n % 6))


def audit(groups, enhanced, backend):
    errors = []
    ratios = []
    primary = []
    for group, (fg, bg) in groups.items():
        if group == "VertSplit":
            if contrast(fg, bg or groups["Normal"][1]) < 3:
                errors.append("VertSplit below 3:1 on the canvas")
            continue
        if not fg:
            continue
        surfaces = {"default": bg or groups["Normal"][1]}
        if not bg and group.startswith(("Diagnostic", "Rosette", "Coc")):
            surfaces["popup"] = groups["Pmenu"][1]
        if not bg:
            surfaces["cursor line"] = groups["CursorLine"][1]
        for surface, colour in surfaces.items():
            ratio = contrast(fg, colour)
            ratios.append(ratio)
            # Primary text, syntax and diagnostics on the opaque editor canvas.
            if surface == "default" and (not bg or bg == groups["Normal"][1]):
                primary.append(ratio)
                minimum = 7 if enhanced else 4.5
            else:
                minimum = 4.5
            if ratio < minimum:
                errors.append(f"{group} on {surface}: {ratio:.2f}:1")
    canvas = groups["Normal"][1]
    for name in ("Visual", "VisualNOS"):
        if contrast(canvas, groups[name][1]) < 3:
            errors.append(f"{name} background blends into the editor")
    if backend == "gui":
        audit_rgb(groups, errors, "Symbol")
    for first, second in (("Function", "Delimiter"), ("Operator", "Character"),
                          ("Operator", "SpecialChar")):
        if groups[first][0] == groups[second][0]:
            errors.append(f"{first} and {second} share a foreground")
    for base, names in {
        "Identifier": "phpVariable goVar shVariable ps1Variable scssVariable rustMacroVariable",
        "Operator": "sqlOperator cppOperator pythonOperator javaOperator phpOperator",
        "Function": "sqlFunction jsFuncCall goFunction vimFunction schemeFunc",
        "Type": "sqlType javaType rustType goType cType cppType",
        "Symbol": "lispSymbol schemeSymbol pascalSymbol",
    }.items():
        for name in names.split():
            if groups[base][0] != groups[name][0]:
                errors.append(f"{name} should match {base}")
    if errors:
        sys.exit("\n".join(errors))
    print(f"{len(ratios)} text pairs, minimum {min(ratios):.2f}:1, canvas {min(primary):.2f}:1")


reports = json.loads(Path(sys.argv[1]).read_text())
assert set(reports) == {"dark", "light", "dark_hc", "light_hc"}
for mode, report in reports.items():
    for backend in ("gui", "cterm"):
        groups = report[backend]
        if backend == "cterm":
            groups = {key: [xterm(v) for v in values] for key, values in groups.items()}
        print(mode, backend, end=" ")
        audit(groups, mode.endswith("_hc"), backend)
