"""Shared checks for resolved true-colour editor highlights."""


def linear_rgb(value):
    rgb = [n / 255 for n in bytes.fromhex(value[1:])]
    linear = [n / 12.92 if n <= 0.04045 else ((n + .055) / 1.055) ** 2.4 for n in rgb]
    return linear


def luminance(value):
    return sum(c * w for c, w in zip(linear_rgb(value), (0.2126, 0.7152, 0.0722)))


def contrast(fg, bg):
    lo, hi = sorted(map(luminance, [fg, bg]))
    return (hi + .05) / (lo + .05)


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


def simulate(groups, errors, names):
    for model, matrix in SIMULATIONS.items():
        for surface in ("Normal", "CursorLine"):
            bg = simulated_luminance(groups[surface][1], matrix)
            for name in names:
                fg = simulated_luminance(groups[name][0], matrix)
                ratio = (max(fg, bg) + .05) / (min(fg, bg) + .05)
                if ratio < 4.5:
                    errors.append(f"{model} {name} on {surface}: {ratio:.2f}:1")


def audit_rgb(groups, errors, symbol):
    canvas = groups["Normal"][1]
    simulate(groups, errors, ("Keyword", "Function", "Operator", "Delimiter", "SpecialChar",
                              "Type", "Number", symbol, "Identifier", "Comment", "String", "Character"))
    if contrast(canvas, groups["CursorLine"][1]) < 1.18:
        errors.append("Cursor line blends into the editor")
    for name in ("Function", "Operator", "Delimiter", "Character", "SpecialChar",
                 symbol, "Type", "Keyword", "Number", "Comment"):
        if contrast(canvas, groups[name][0]) < 6:
            errors.append(f"{name} below 6:1 on the editor canvas")
