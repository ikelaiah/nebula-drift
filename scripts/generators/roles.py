"""Translate native palette names to editor-independent RGB roles."""

# Each pair maps Omega and Rosette respectively. Keep the syntax assignments
# aligned with the core highlights in src/themes/.
ROLES = {
    "canvas": ("bg0", "void"),
    "panel": ("bg1", "quiet"),
    "line": ("bg2", "line"),
    "border": ("bg4", "edge"),
    "text": ("fg0", "text"),
    "muted": ("fg1", "muted"),
    "gutter": ("gutter", "dust"),
    "selection": ("selection", "selected"),
    "selected_text": ("selectionText", "bright"),
    "comment": ("fg2", "comment"),
    "keyword": ("amber1", "red"),
    "function": ("teal1", "violet"),
    "variable": ("var0", "blue"),
    "member": ("teal0", "iris"),
    "type": ("jade1", "teal"),
    "string": ("jade0", "yellow"),
    "number": ("olive0", "gold"),
    "boolean": ("olive1", "violet"),
    "operator": ("sienna0", "orange"),
    "punctuation": ("fg1", "punctuation"),
    "escape": ("gold0", "escape"),
    "error": ("rose1", "red"),
    "warning": ("gold0", "orange"),
    "info": ("teal1", "blue"),
    "hint": ("jade0", "teal"),
}


def resolve(theme, palette, enhanced):
    column = ("omega", "rosette").index(theme)
    active = palette.roles | palette.high_contrast if enhanced else palette.roles
    rgb = {key: value if isinstance(value, str) else value[0] for key, value in active.items()}
    roles = {name: rgb[pair[column]] for name, pair in ROLES.items()}
    ansi = [rgb.get(slot, slot) for slot in palette.slots]
    return roles, ansi
