"""Declarative VS Code and VSCodium themes. Both token engines share styles."""
import json

from .roles import resolve


def variant(theme, mode, enhanced):
    key = f"{theme}-{mode}" + ("-hc" if enhanced else "")
    label = f"Nebula Drift {theme.title()} {mode.title()}" + (" High Contrast" if enhanced else "")
    base = {"dark": "vs-dark", "light": "vs"}[mode]
    if enhanced:
        base = "hc-black" if mode == "dark" else "hc-light"
    return {"label": label, "uiTheme": base, "path": f"./themes/{key}.json"}


# role, semantic selectors, TextMate scope selectors
TOKENS = [
    ("comment", "comment", "comment punctuation.definition.comment"),
    ("keyword", "keyword modifier", "keyword storage.modifier keyword.control storage.type.function"),
    ("type", "type class enum interface struct typeParameter namespace",
     "entity.name.type entity.name.class entity.name.namespace support.type support.class storage.type"),
    ("variable", "variable parameter", "variable variable.parameter meta.definition.variable.name"),
    ("member", "property enumMember", "variable.other.property variable.other.member support.type.property-name meta.object-literal.key"),
    ("function", "function method macro decorator", "entity.name.function support.function variable.function entity.name.tag entity.name.function.preprocessor"),
    ("number", "number", "constant.numeric constant.other"),
    ("boolean", "", "constant.language"),
    ("string", "string regexp", "string string.regexp markup.inline.raw"),
    ("operator", "operator", "keyword.operator storage.type.operator"),
    ("punctuation", "", "punctuation meta.brace delimiter"),
    ("escape", "", "constant.character"),
    ("escape", "", "constant.character.escape constant.other.placeholder"),
    ("error", "", "invalid markup.deleted"),
    ("hint", "", "markup.inserted"),
    ("info", "", "markup.changed markup.heading entity.name.section"),
]

# Workbench surfaces are kept separate from syntax so that popups and lists
# can use opaque selections without covering syntax in the editor.
UI = {
    "canvas": """editor.background terminal.background editorGroup.emptyBackground
        tab.activeBackground input.background dropdown.background editorWidget.background
        editorSuggestWidget.background editorHoverWidget.background menu.background
        editorCursor.background button.foreground badge.foreground activityBarBadge.foreground""",
    "panel": """sideBar.background activityBar.background panel.background
        titleBar.activeBackground tab.inactiveBackground editorGroupHeader.tabsBackground
        statusBar.background statusBar.noFolderBackground debugToolBar.background""",
    "line": """editor.lineHighlightBackground list.hoverBackground
        editorSuggestWidget.selectedBackground list.inactiveSelectionBackground
        editor.selectionHighlightBorder""",
    "border": """panel.border sideBar.border editorGroup.border tab.border
        editorIndentGuide.background1 editorWidget.border input.border""",
    "text": """foreground editor.foreground terminal.foreground terminalCursor.foreground
        sideBar.foreground sideBarTitle.foreground activityBar.foreground tab.activeForeground
        titleBar.activeForeground statusBar.foreground statusBar.noFolderForeground
        input.foreground dropdown.foreground editorWidget.foreground editorSuggestWidget.foreground
        editorSuggestWidget.selectedForeground menu.foreground list.hoverForeground
        list.inactiveSelectionForeground editorLineNumber.activeForeground""",
    "muted": """descriptionForeground tab.inactiveForeground activityBar.inactiveForeground
        input.placeholderForeground editorIndentGuide.activeBackground1 gitDecoration.ignoredResourceForeground""",
    "gutter": "editorLineNumber.foreground",
    "selection": "editor.selectionBackground list.activeSelectionBackground menu.selectionBackground",
    "selected_text": "editor.selectionForeground list.activeSelectionForeground menu.selectionForeground",
    "keyword": """editorCursor.foreground tab.activeBorderTop activityBar.activeBorder
        panelTitle.activeBorder debugIcon.pauseForeground editor.findMatchBorder""",
    "function": """focusBorder button.background button.hoverBackground badge.background
        activityBarBadge.background textLink.foreground textLink.activeForeground
        list.highlightForeground editorBracketMatch.border""",
    "error": """editorError.foreground errorForeground gitDecoration.deletedResourceForeground
        gitDecoration.conflictingResourceForeground editorGutter.deletedBackground
        debugIcon.stopForeground debugIcon.breakpointForeground""",
    "warning": """editorWarning.foreground gitDecoration.modifiedResourceForeground
        editorGutter.modifiedBackground statusBar.debuggingBackground""",
    "info": "editorInfo.foreground gitDecoration.renamedResourceForeground debugIcon.stepOverForeground",
    "hint": """editorHint.foreground gitDecoration.addedResourceForeground
        gitDecoration.untrackedResourceForeground editorGutter.addedBackground debugIcon.startForeground""",
}


def render(theme, mode, palette, enhanced):
    entry = variant(theme, mode, enhanced)
    rgb, ansi = resolve(theme, palette, enhanced)
    colors = {key: rgb[role] for role, keys in UI.items() for key in keys.split()}
    colors["statusBar.debuggingForeground"] = rgb["canvas"]
    if enhanced:
        colors["contrastBorder"] = rgb["muted"]
        colors["contrastActiveBorder"] = rgb["function"]
    for key, role in {"diffEditor.insertedTextBackground": "hint",
                      "diffEditor.removedTextBackground": "error",
                      "editor.findMatchBackground": "warning",
                      "editor.inactiveSelectionBackground": "selection"}.items():
        colors[key] = rgb[role] + "30"
    for i, role in enumerate(("keyword", "function", "type", "escape", "variable", "operator"), 1):
        colors[f"editorBracketHighlight.foreground{i}"] = rgb[role]
    for i, color in enumerate(ansi):
        name = "Black Red Green Yellow Blue Magenta Cyan White".split()[i % 8]
        colors["terminal.ansi" + ("Bright" if i >= 8 else "") + name] = color

    tokens, semantic = [], {}
    for role, selectors, scopes in TOKENS:
        bold = role in ("keyword", "boolean") or scopes.startswith("constant.character.escape")
        if theme == "rosette" and role in ("function", "type"):
            bold = True
        style = "bold" if bold else "italic" if role == "comment" else ""
        settings = {"foreground": rgb[role], "fontStyle": style}
        tokens.append({"scope": scopes.split(), "settings": settings})
        for selector in selectors.split():
            semantic[selector] = settings
    payload = {"name": entry["label"], "type": mode, "semanticHighlighting": True,
               "colors": colors, "tokenColors": tokens, "semanticTokenColors": semantic}
    return entry["path"], json.dumps(payload, indent=2) + "\n"
