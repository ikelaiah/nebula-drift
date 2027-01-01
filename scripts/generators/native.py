"""Native editor themes generated from shared RGB roles."""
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


EMACS = expand({
    "comment": "font-lock-comment-face font-lock-comment-delimiter-face font-lock-doc-face shadow",
    "keyword": "font-lock-keyword-face font-lock-preprocessor-face",
    "function": "font-lock-function-name-face font-lock-function-call-face link",
    "variable": "font-lock-variable-name-face font-lock-variable-use-face",
    "member": "font-lock-property-name-face font-lock-property-use-face",
    "type": "font-lock-type-face font-lock-builtin-face",
    "string": "font-lock-string-face",
    "number": "font-lock-number-face",
    "boolean": "font-lock-constant-face",
    "operator": "font-lock-operator-face",
    "punctuation": "font-lock-delimiter-face font-lock-bracket-face font-lock-misc-punctuation-face",
    "escape": "font-lock-regexp-grouping-backslash font-lock-regexp-grouping-construct",
    "error": "font-lock-warning-face error diff-removed",
    "warning": "warning compilation-warning",
    "hint": "success diff-added",
    "info": "minibuffer-prompt dired-directory",
})


def emacs(slug, label, rgb, bold):
    lines = [f";;; {slug}-theme.el --- {label} -*- lexical-binding: t; -*-",
             "", f'(deftheme {slug} "{label} for GNU Emacs.")', "",
             f"(custom-theme-set-faces '{slug}"]

    def face(name, foreground=None, background=None, extra=""):
        attrs = []
        if foreground:
            attrs.append(f':foreground "{rgb[foreground]}"')
        if background:
            attrs.append(f':background "{rgb[background]}"')
        if extra:
            attrs.append(extra)
        lines.append(f" '({name} ((t ({' '.join(attrs)}))))")

    face("default", "text", "canvas")
    face("cursor", background="text")
    face("hl-line", background="line")
    for name in ("region", "highlight", "isearch", "lazy-highlight", "show-paren-match"):
        face(name, "selected_text", "selection")
    for name in ("fringe", "line-number", "mode-line-inactive"):
        face(name, "comment", "panel")
    face("mode-line", "selected_text", "selection")
    face("line-number-current-line", "text", "line", ":weight bold")
    face("vertical-border", "border")
    face("show-paren-mismatch", "error", "canvas", ":underline t")
    for name, role in EMACS.items():
        extra = ":weight bold" if role in bold else ":slant italic" if role == "comment" else ""
        face(name, role, extra=extra)
    lines.extend([")", "", f"(provide-theme '{slug})", f";;; {slug}-theme.el ends here"])
    return "\n".join(lines) + "\n"


GEANY = expand({
    "comment": "comment comment_doc comment_line comment_line_doc",
    "keyword": "keyword keyword_1 keyword_3 keyword_4 preprocessor macro comment_doc_keyword",
    "function": "function keyword_2",
    "variable": "identifier identifier_1 identifier_2 identifier_3 identifier_4 parameter",
    "type": "type class tag tag_end",
    "string": "string string_1 string_2 string_3 string_4 string_eol character backticks here_doc value",
    "operator": "operator",
    "number": "number number_1 number_2 number_3",
    "member": "attribute decorator annotation label",
    "escape": "regex entity",
    "text": "other",
    "error": "error comment_doc_keyword_error tag_unknown attribute_unknown line_removed",
    "hint": "line_added",
    "warning": "line_changed",
})


def geany(label, rgb, bold):
    lines = ["[theme_info]", f"name={label}", f"description={label} for Geany",
             "author=Iwan Kelaiah", "url=https://github.com/ikelaiah/nebula-drift",
             "", "[named_styles]"]

    def style(name, fg, bg="canvas", flags="false;false"):
        lines.append(f"{name}=0x{rgb[fg][1:]};0x{rgb[bg][1:]};{flags}")

    style("default", "text")
    # Geany uses the two selection flags to enable foreground and background.
    style("selection", "selected_text", "selection", "true;true")
    style("current_line", "text", "line", "true;false")
    style("brace_good", "selected_text", "selection", "true;false")
    style("brace_bad", "error", "line", "true;false")
    style("margin_line_number", "comment", "panel")
    style("margin_folding", "muted", "panel")
    style("fold_symbol_highlight", "text", "panel")
    style("caret", "text", "text")
    style("indent_guide", "border")
    style("white_space", "gutter", "canvas", "true;false")
    style("call_tips", "text", "panel")
    for key in ("marker_line", "marker_search", "marker_mark"):
        style(key, "selected_text", "selection")
    for key, role in GEANY.items():
        flags = f"{str(role in bold).lower()};{str(role == 'comment').lower()}"
        style(key, role, flags=flags)
    return "\n".join(lines) + "\n"


MICRO = expand({
    "comment": "comment",
    "keyword": "statement type.keyword preproc",
    "function": "identifier identifier.function",
    "variable": "identifier.var",
    "type": "type type.extended identifier.class",
    "string": "constant.string",
    "number": "constant.number",
    "boolean": "constant constant.bool",
    "operator": "symbol symbol.operator",
    "punctuation": "symbol.brackets",
    "member": "symbol.tag",
    "escape": "special constant.specialChar",
    "error": "error gutter-error diff-deleted tab-error trailingws",
    "hint": "diff-added",
    "warning": "gutter-warning diff-modified todo",
    "info": "underlined",
    "border": "indent-char color-column divider",
})


def micro(rgb, bold):
    lines = []

    def link(group, fg, bg=None, attrs=""):
        value = rgb[fg] + ("," + rgb[bg] if bg else "")
        lines.append(f'color-link {group} "{attrs}{value}"')

    link("default", "text", "canvas")
    for group in ("selection", "hlsearch", "match-brace", "statusline", "tabbar"):
        link(group, "selected_text", "selection")
    link("line-number", "comment", "panel")
    link("current-line-number", "text", "line")
    # Micro uses the foreground slot as the cursor line background.
    link("cursor-line", "line")
    for group, role in MICRO.items():
        attrs = "bold " if role in bold else "italic " if role == "comment" else ""
        link(group, role, attrs=attrs)
    return "\n".join(lines) + "\n"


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
    yield f"emacs/{slug}-theme.el", emacs(slug, label, rgb, bold)
    yield f"geany/{slug}.conf", geany(label, rgb, bold)
    yield f"micro/{slug}.micro", micro(rgb, bold)
