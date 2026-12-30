"""Native themes for Zed, Helix and KDE's KSyntaxHighlighting."""
import json

from .roles import resolve


def expand(groups):
    return {name: role for role, names in groups.items() for name in names.split()}


SYNTAX = expand({
    "comment": "comment comment.doc",
    "keyword": "keyword tag preproc",
    "function": "function constructor",
    "variable": "variable variable.parameter",
    "member": "attribute property",
    "type": "type namespace enum",
    "string": "string string.regex text.literal",
    "number": "constant number",
    "boolean": "boolean",
    "operator": "operator",
    "punctuation": "punctuation punctuation.bracket punctuation.delimiter",
    "escape": "string.escape string.special",
})

ZED = expand({
    "canvas": "background editor.background editor.gutter.background terminal.background tab.active_background",
    "panel": """panel.background surface.background elevated_surface.background status_bar.background
        title_bar.background title_bar.inactive_background toolbar.background tab_bar.background
        tab.inactive_background editor.subheader.background element.background""",
    "line": "editor.active_line.background element.hover ghost_element.hover editor.highlighted_line.background",
    "selection": "element.selected element.active ghost_element.selected ghost_element.active",
    "text": "text editor.foreground icon terminal.foreground terminal.bright_foreground editor.active_line_number",
    "muted": "text.muted icon.muted terminal.dim_foreground editor.hover_line_number",
    "comment": "text.placeholder editor.line_number ignored predictive",
    "border": "border border.variant editor.wrap_guide editor.invisible scrollbar.thumb.background",
    "function": "border.focused border.selected text.accent icon.accent link_text.hover panel.focused_border",
    "error": "error deleted version_control.deleted",
    "hint": "created success hint version_control.added",
    "info": "info renamed",
    "warning": "warning modified conflict version_control.modified",
})


def zed(label, mode, rgb, ansi, bold):
    style = {key: rgb[role] for key, role in ZED.items()}
    for i, name in enumerate("black red green yellow blue magenta cyan white".split()):
        style[f"terminal.ansi.{name}"] = ansi[i]
        style[f"terminal.ansi.bright_{name}"] = ansi[i + 8]
    style["search.match_background"] = rgb["warning"] + "40"
    style["players"] = [{"cursor": rgb["function"], "background": rgb["function"],
                         "selection": rgb["selection"]}]
    style["syntax"] = {
        scope: {"color": rgb[role], "font_weight": 700 if role in bold else 400,
                "font_style": "italic" if role == "comment" else "normal"}
        for scope, role in SYNTAX.items()
    }
    return {"$schema": "https://zed.dev/schema/themes/v0.2.0.json",
            "name": label, "author": "Iwan Kelaiah",
            "themes": [{"name": label, "appearance": mode, "style": style}]}


def helix(rgb, bold):
    scopes = SYNTAX | expand({
        "number": "constant.numeric", "boolean": "constant.builtin.boolean",
        "escape": "constant.character.escape", "member": "variable.other.member",
        "comment": "ui.linenr ui.virtual", "text": "ui.text ui.linenr.selected",
        "function": "ui.text.focus markup.heading", "border": "ui.window",
        "error": "error diff.minus", "hint": "hint diff.plus", "warning": "warning diff.delta",
        "info": "info",
    })
    backgrounds = expand({
        "canvas": "ui.background", "line": "ui.cursorline.primary",
        "panel": "ui.menu ui.popup ui.statusline ui.help ui.bufferline",
        "selection": "ui.selection ui.selection.primary ui.menu.selected ui.bufferline.active",
        "function": "ui.cursor ui.cursor.primary", "keyword": "ui.cursor.match",
    })
    for key, bg in backgrounds.items():
        if bg != "line":
            scopes[key] = {"canvas": "text", "panel": "text", "selection": "selected_text"}.get(bg, "canvas")
    lines = []
    for key in sorted(scopes.keys() | backgrounds.keys()):
        role = scopes.get(key)
        fields = [f'fg = "{role}"'] if role else []
        if key in backgrounds:
            fields.append(f'bg = "{backgrounds[key]}"')
        if role in bold or key.startswith("comment"):
            fields.append('modifiers = ["italic"]' if role == "comment" else 'modifiers = ["bold"]')
        lines.append(f'"{key}" = {{ ' + ", ".join(fields) + " }")
    for level in ("error", "warning", "info", "hint"):
        lines.append(f'"diagnostic.{level}" = {{ underline = {{ color = "{level}", style = "curl" }} }}')
    lines.extend(["", "[palette]"])
    lines.extend(f'{key} = "{value}"' for key, value in rgb.items())
    return "\n".join(lines) + "\n"


KDE_TEXT = expand({
    "text": "Normal Others", "keyword": "Keyword ControlFlow Preprocessor Import",
    "function": "Function BuiltIn Extension", "variable": "Variable CommentVar",
    "member": "Attribute Annotation", "operator": "Operator", "type": "DataType",
    "string": "Char String VerbatimString", "escape": "SpecialChar SpecialString",
    "number": "DecVal BaseN Float Constant", "comment": "Comment Documentation RegionMarker",
    "info": "Information", "warning": "Warning", "error": "Alert Error",
})

KDE_UI = expand({
    "canvas": "BackgroundColor", "line": "CurrentLine CodeFolding",
    "panel": "IconBorder TemplateBackground TemplateReadOnlyPlaceholder",
    "border": "IndentationLine Separator TabMarker WordWrapMarker",
    "selection": "TextSelection BracketMatching ReplaceHighlight SearchHighlight TemplatePlaceholder TemplateFocusedPlaceholder",
    "comment": "LineNumbers MarkBreakpointDisabled", "text": "CurrentLineNumber",
    "function": "MarkBookmark MarkExecution", "warning": "MarkWarning ModifiedLines MarkBreakpointReached",
    "error": "MarkError SpellChecking MarkBreakpointActive", "hint": "SavedLines",
})


def kde(label, rgb, bold):
    return {
        "metadata": {"name": label, "revision": 1, "license": "SPDX-License-Identifier: MIT",
                     "copyright": ["SPDX-FileCopyrightText: 2026 Iwan Kelaiah"]},
        "text-styles": {
            key: {"text-color": rgb[role], "selected-text-color": rgb["selected_text"],
                  "bold": role in bold, "italic": role == "comment"}
            for key, role in KDE_TEXT.items()
        },
        "editor-colors": {key: rgb[role] for key, role in KDE_UI.items()},
        "custom-styles": {},
    }


def render(theme, mode, palette, enhanced):
    rgb, ansi = resolve(theme, palette, enhanced)
    bold = {"keyword", "escape", "boolean"}
    if theme == "rosette":
        bold.update(("type", "function"))
    slug = f"nebula-drift-{theme}-{mode}" + ("-hc" if enhanced else "")
    label = f"Nebula Drift {theme.title()} {mode.title()}" + (" High Contrast" if enhanced else "")
    yield f"zed/{slug}.json", json.dumps(zed(label, mode, rgb, ansi, bold), indent=2) + "\n"
    yield f"helix/{slug}.toml", helix(rgb, bold)
    yield f"kde/{slug}.theme", json.dumps(kde(label, rgb, bold), indent=2) + "\n"
