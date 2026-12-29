"""Check the active editor's RGB and xterm-256 highlights against their backgrounds."""
import json
import sys
from pathlib import Path


def linear_rgb(value):
    rgb = [n / 255 for n in bytes.fromhex(value[1:])]
    linear = [n / 12.92 if n <= 0.04045 else ((n + .055) / 1.055) ** 2.4 for n in rgb]
    return linear


def luminance(value):
    return sum(c * w for c, w in zip(linear_rgb(value), (0.2126, 0.7152, 0.0722)))


def contrast(fg, bg):
    lo, hi = sorted(map(luminance, [fg, bg]))
    return (hi + .05) / (lo + .05)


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


# Machado, Oliveira & Fernandes (2009), severity 1.0, linear sRGB.
# https://www.inf.ufrgs.br/~oliveira/pubs_files/CVD_Simulation/CVD_Simulation.html
SIMULATIONS = {
    "protanopia": ((.152286, 1.052583, -.204868), (.114503, .786281, .099216), (-.003882, -.048116, 1.051998)),
    "deuteranopia": ((.367322, .860646, -.227968), (.280085, .672501, .047413), (-.011820, .042940, .968881)),
    "tritanopia": ((1.255528, -.076749, -.178779), (-.078411, .930809, .147602), (.004733, .691367, .303900)),
}


def simulated_luminance(value, matrix):
    channels = linear_rgb(value)
    transformed = [sum(c * w for c, w in zip(channels, row)) for row in matrix]
    return sum(min(1, max(0, c)) * w for c, w in zip(transformed, (0.2126, 0.7152, 0.0722)))


def simulate(groups, errors):
    for model, matrix in SIMULATIONS.items():
        for surface in ("Normal", "CursorLine"):
            bg = simulated_luminance(groups[surface][1], matrix)
            for name in ("Keyword", "Function", "Operator", "Delimiter", "SpecialChar",
                         "Type", "Number", "Symbol", "Identifier", "Comment", "String"):
                fg = simulated_luminance(groups[name][0], matrix)
                ratio = (max(fg, bg) + .05) / (min(fg, bg) + .05)
                if ratio < 4.5:
                    errors.append(f"{model} {name} on {surface}: {ratio:.2f}:1")


def audit(groups, enhanced, backend):
    errors = []
    ratios = []
    primary = []
    for group, (fg, bg) in groups.items():
        if not fg or group == "VertSplit":
            continue  # Background-only groups and decorative separators.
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
        simulate(groups, errors)
        if contrast(canvas, groups["CursorLine"][1]) < 1.18:
            errors.append("Cursor line blends into the editor")
        for name in ("Function", "Operator", "Delimiter", "Character", "SpecialChar",
                     "Symbol", "Type", "Keyword", "Number", "Comment"):
            if contrast(canvas, groups[name][0]) < 6:
                errors.append(f"{name} below 6:1 on the editor canvas")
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
