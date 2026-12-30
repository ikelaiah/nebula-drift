" ============================================================
"  nebula-drift-omega.vim — Nebula Drift: Omega
"  A Cosmic Vim Colour Scheme
"  by Iwan Kelaiah & Claude, in the spirit of C.S. Lewis & Dr. Seuss
" ============================================================
"
"  Installation:
"    Plugin manager (vim-plug):
"         Plug 'ikelaiah/nebula-drift'
"    Manual:
"         Copy this file to ~/.vim/colors/ (or ~\vimfiles\colors\ on Windows)
"    Then add to your .vimrc:
"         set termguicolors
"         colorscheme nebula-drift-omega
"
"  Supports: SQL, Python, JS, TS, PHP, HTML, CSS, SCSS/SASS, Lua,
"            C, C++, Java, Rust, Go, Bash/Shell, PowerShell,
"            YAML, JSON, INI, LISP, Scheme, Racket,
"            Markdown, Pascal/Delphi, Vimscript
" ============================================================

let s:style = get(g:, 'nebula_drift_omega_style', 'auto')
let s:transparent_groups = ['Normal', 'NormalNC', 'SignColumn', 'FoldColumn', 'TabLineSel']
let s:flag = 'nebula_heuristics'
let s:match_groups = ['NebulaHeuristicCall', 'NebulaHeuristicVar', 'NebulaHeuristicSymbol', 'NebulaHeuristicKeywordGuard']
let s:require_syntax = 0

" @engine

" ── Editor Chrome ──────────────────────────────────────────
call s:paint('Normal', 'fg0', 'bg0')
call s:paint('NormalFloat', 'fg0', 'bg2')
call s:paint('NormalNC', 'fg1', 'bg0')
call s:paint('CursorLine', '', 'bg2')
call s:paint('CursorColumn', '', 'bg2')
call s:paint('CursorLineNr', 'amber1', 'bg2', 'bold', 'bold')
call s:paint('LineNr', 'gutter', '')
call s:paint('SignColumn', 'gutter', 'bg0')
call s:paint('ColorColumn', '', 'bg2')
call s:paint('FoldColumn', 'gutter', 'bg0')
call s:paint('Folded', 'fg1', 'bg2', 'italic', 'italic')
call s:paint('VertSplit', 'gutter', '')
call s:paint('WinSeparator', 'gutter', '')
call s:paint('EndOfBuffer', 'bg3', '')
call s:paint('Conceal', 'gutter', '')

" ── Selection & Search ─────────────────────────────────────
call s:paint('Visual', 'selectionText', 'selection')
call s:paint('VisualNOS', 'selectionText', 'selection')
call s:paint('Search', 'bg0', 'amber1', 'bold', 'bold')
call s:paint('IncSearch', 'bg0', 'teal1', 'bold', 'bold')
call s:paint('CurSearch', 'bg0', 'rose1', 'bold', 'bold')
call s:paint('Substitute', 'bg0', 'rose0', 'bold', 'bold')
call s:paint('MatchParen', s:light_mode ? 'amber0' : 'amber1', 'bg4', 'bold', 'bold')

" ── Status Bar & UI ────────────────────────────────────────
call s:paint('StatusLine', 'fg0', 'bg3')
call s:paint('StatusLineNC', 'fg1', 'bg2')
call s:paint('TabLine', 'fg1', 'bg2')
call s:paint('TabLineFill', '', 'bg1')
call s:paint('TabLineSel', 'fg0', 'bg0', 'bold', 'bold')
call s:paint('WildMenu', 'bg0', 'amber0', 'bold', 'bold')
call s:paint('Pmenu', 'fg1', 'bg2')
call s:paint('PmenuSel', 'fg0', 'bgMenu', 'bold', 'bold')
call s:paint('PmenuSbar', '', 'bg3')
call s:paint('PmenuThumb', '', 'fg3')

" ── Messages ───────────────────────────────────────────────
call s:paint('ModeMsg', 'jade0', '', 'bold', 'bold')
call s:paint('MoreMsg', 'jade0', '', 'bold', 'bold')
call s:paint('Question', 'teal1', '', 'bold', 'bold')
call s:paint('ErrorMsg', 'rose1', '', 'bold', 'bold')
call s:paint('WarningMsg', 'gold0', '', 'bold', 'bold')
call s:paint('Directory', 'teal0', '', 'bold', 'bold')
call s:paint('Title', 'amber1', '', 'bold', 'bold')

" ── Spelling ───────────────────────────────────────────────
call s:paint('SpellBad', '', '', 'undercurl', 'underline', 'rose1')
call s:paint('SpellCap', '', '', 'undercurl', 'underline', 'gold0')
call s:paint('SpellRare', '', '', 'undercurl', 'underline', 'teal1')
call s:paint('SpellLocal', '', '', 'undercurl', 'underline', 'jade0')

" ── Diff ───────────────────────────────────────────────────
call s:paint('DiffAdd', 'jade0', 'bg1')
call s:paint('DiffChange', 'amber0', 'bg1')
call s:paint('DiffDelete', 'rose0', 'bg1')
call s:paint('DiffText', 'teal1', 'bg2', 'bold', 'bold')
call s:paint('Added', 'jade0', '')
call s:paint('Changed', 'amber0', '')
call s:paint('Removed', 'rose0', '')

" ── Core Syntax ────────────────────────────────────────────
call s:paint('NebulaVariable', 'var0', '')
call s:paint('NebulaFunction', 'teal1', '')
call s:paint('NebulaType', 'jade1', '')
call s:paint('NebulaOperator', 'sienna0', '')
call s:paint('NebulaConstant', 'olive0', '')
call s:paint('NebulaString', 'jade0', '')
call s:paint('NebulaMember', 'teal0', '')
call s:paint('NebulaDecorator', 'amber0', '', 'italic', 'italic')
call s:paint('NebulaParameter', 'var0', '', 'italic', 'italic')
call s:paint('Comment', 'fg2', '', 'italic', 'italic')
highlight! link Constant NebulaConstant
highlight! link String NebulaString
call s:paint('Character', 'gold0', '')
highlight! link Number NebulaConstant
highlight! link Float NebulaConstant
call s:paint('Boolean', 'olive1', '', 'bold', 'bold')
highlight! link Identifier NebulaVariable
highlight! link Function NebulaFunction
call s:paint('Statement', 'amber1', '', 'bold', 'bold')
call s:paint('Conditional', 'amber1', '', 'bold', 'bold')
call s:paint('Repeat', 'amber1', '', 'bold', 'bold')
call s:paint('Label', 'amber0', '', 'bold', 'bold')
highlight! link Operator NebulaOperator
call s:paint('Keyword', 'amber1', '', 'bold', 'bold')
call s:paint('Exception', 'rose0', '', 'bold', 'bold')
call s:paint('PreProc', 'sienna1', '')
call s:paint('Include', 'teal0', '')
call s:paint('Define', 'jade1', '')
call s:paint('Macro', 'sienna1', '')
call s:paint('PreCondit', 'sienna1', '')
highlight! link Type NebulaType
call s:paint('StorageClass', 'jade1', '', 'bold', 'bold')
highlight! link Structure NebulaType
call s:paint('Typedef', 'jade1', '', 'italic', 'italic')
call s:paint('Special', 'sienna1', '')
call s:paint('SpecialChar', 'gold0', '', 'bold', 'bold')
call s:paint('Tag', 'amber0', '')
call s:paint('Delimiter', 'fg1', '')
call s:paint('SpecialComment', 'fg2', '', 'bold,italic', 'bold,italic')
call s:paint('Debug', 'rose0', '')
call s:paint('Underlined', 'teal0', '', 'underline', 'underline')
call s:paint('Ignore', 'gutter', '')
call s:paint('Error', 'rose1', '', 'bold,underline', 'bold,underline')
call s:paint('Todo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')

" Use the boundaries supplied by each syntax engine.
highlight! link typescriptBinaryOp NebulaOperator
highlight! link typescriptAssign NebulaOperator
highlight! link typescriptDotNotation Delimiter
highlight! link typescriptObjectColon Delimiter
highlight! link typescriptEndColons Delimiter
highlight! link typescriptParens Delimiter
highlight! link typescriptBraces Delimiter
highlight! link luaSpecial SpecialChar
highlight! link jsonEscape SpecialChar
highlight! link phpSpecialChar SpecialChar
highlight! link typescriptSpecial SpecialChar
highlight! link jsSpecial SpecialChar
highlight! link javaScriptSpecialCharacter SpecialChar
highlight! link javaScriptSpecial SpecialChar
highlight! link goSpecialString SpecialChar
highlight! link goEscapeC SpecialChar
highlight! link cppSpecialCharacter SpecialChar
highlight! link pythonEscape SpecialChar

" ── SQL ────────────────────────────────────────────────────
call s:paint('sqlKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('sqlStatement', 'amber1', '', 'bold', 'bold')
call s:paint('sqlSpecial', 'jade0', '')
highlight! link sqlType NebulaType
highlight! link sqlString NebulaString
highlight! link sqlNumber NebulaConstant
call s:paint('sqlComment', 'fg2', '', 'italic', 'italic')
highlight! link sqlOperator NebulaOperator
highlight! link sqlVariable NebulaVariable
highlight! link sqlFunction NebulaFunction

" ── Python ─────────────────────────────────────────────────
call s:paint('pythonStatement', 'amber1', '', 'bold', 'bold')
call s:paint('pythonBuiltin', 'teal0', '')
highlight! link pythonFunction NebulaFunction
call s:paint('pythonDecorator', 'sienna1', '', 'italic', 'italic')
highlight! link pythonDecoratorName NebulaDecorator
call s:paint('pythonClass', 'jade1', '', 'bold', 'bold')
call s:paint('pythonImport', 'amber1', '', 'bold', 'bold')
call s:paint('pythonException', 'rose0', '', 'bold', 'bold')
call s:paint('pythonSelf', 'sienna1', '', 'italic', 'italic')
call s:paint('pythonDot', 'fg2', '')
highlight! link pythonString NebulaString
highlight! link pythonNumber NebulaConstant
call s:paint('pythonBoolean', 'olive1', '', 'bold', 'bold')
call s:paint('pythonNone', 'olive1', '', 'bold', 'bold')
highlight! link pythonOperator NebulaOperator
call s:paint('pythonComment', 'fg2', '', 'italic', 'italic')
call s:paint('pythonTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')
call s:paint('pythonStrFormat', 'sienna1', '')
highlight! link pythonFString NebulaString

" ── JavaScript ─────────────────────────────────────────────
highlight! link javaScriptFunction NebulaFunction
highlight! link javaScriptIdentifier NebulaVariable
highlight! link javaScriptOperator NebulaOperator
call s:paint('javaScriptMember', 'teal1', '')
highlight! link javaScriptType NebulaType
call s:paint('javaScriptNull', 'olive1', '', 'bold', 'bold')
highlight! link javaScriptNumber NebulaConstant
call s:paint('javaScriptRegexpString', 'sienna1', '')
call s:paint('javaScriptTemplateVar', 'sienna1', '')
highlight! link javaScriptBraces Delimiter
highlight! link javaScriptParens Delimiter
call s:paint('jsArrowFunction', 'sienna0', '', 'bold', 'bold')
call s:paint('jsClassKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('jsExtendsKeyword', 'amber0', '', 'bold', 'bold')
call s:paint('jsExportDefault', 'amber1', '', 'bold', 'bold')
call s:paint('jsTemplateBraces', 'sienna1', '', 'bold', 'bold')
call s:paint('jsObjectKey', 'teal0', '')
highlight! link jsFuncCall NebulaFunction
highlight! link jsFuncName NebulaFunction
highlight! link jsVariableDef NebulaVariable
highlight! link jsOperator NebulaOperator
call s:paint('jsThis', 'sienna1', '', 'italic', 'italic')
call s:paint('jsImport', 'amber1', '', 'bold', 'bold')
call s:paint('jsFrom', 'amber0', '', 'bold', 'bold')
call s:paint('jsModuleKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('jsFuncArgs', 'fg1', '', 'italic', 'italic')

" Alternate JS syntax group spellings used by some runtime/plugins.
highlight! link javascriptFunction NebulaFunction
highlight! link javascriptIdentifier NebulaVariable
highlight! link javascriptOperator NebulaOperator
call s:paint('javascriptMember', 'teal1', '')
highlight! link javascriptBraces Delimiter
highlight! link javascriptParens Delimiter

" ── PHP ────────────────────────────────────────────────────
call s:paint('phpKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('phpVarSelector', 'sienna1', '')
highlight! link phpIdentifier NebulaVariable
highlight! link phpFunctions NebulaFunction
call s:paint('phpClasses', 'jade1', '', 'bold', 'bold')
call s:paint('phpClass', 'jade1', '', 'bold', 'bold')
highlight! link phpType NebulaType
call s:paint('phpStructure', 'jade1', '', 'bold', 'bold')
call s:paint('phpException', 'rose0', '', 'bold', 'bold')
call s:paint('phpBoolean', 'olive1', '', 'bold', 'bold')
highlight! link phpNumber NebulaConstant
highlight! link phpStringSingle NebulaString
highlight! link phpStringDouble NebulaString
highlight! link phpOperator NebulaOperator
call s:paint('phpMemberSelector', 'fg2', '')
call s:paint('phpComment', 'fg2', '', 'italic', 'italic')
call s:paint('phpDocComment', 'fg2', '', 'italic', 'italic')
call s:paint('phpNullValue', 'olive1', '', 'bold', 'bold')
call s:paint('phpSuperGlobal', 'sienna1', '', 'italic', 'italic')

" ── HTML ────────────────────────────────────────────────────
call s:paint('htmlTag', 'jade1', '')
call s:paint('htmlEndTag', 'jade1', '')
call s:paint('htmlTagName', 'teal0', '', 'bold', 'bold')
call s:paint('htmlSpecialTagName', 'amber1', '', 'bold', 'bold')
call s:paint('htmlArg', 'amber0', '')
highlight! link htmlString NebulaString
call s:paint('htmlValue', 'jade0', '')
call s:paint('htmlComment', 'fg2', '', 'italic', 'italic')
call s:paint('htmlCommentPart', 'fg2', '', 'italic', 'italic')
call s:paint('htmlSpecialChar', 'sienna1', '')
call s:paint('htmlLink', 'teal1', '', 'underline', 'underline')
call s:paint('htmlTitle', 'amber1', '', 'bold', 'bold')
call s:paint('htmlH1', 'amber1', '', 'bold', 'bold')
call s:paint('htmlH2', 'amber0', '', 'bold', 'bold')
call s:paint('htmlH3', 'jade0', '', 'bold', 'bold')

" ── CSS ────────────────────────────────────────────────────
call s:paint('cssTagName', 'teal0', '')
call s:paint('cssClassName', 'amber0', '')
call s:paint('cssClassNameDot', 'fg2', '')
call s:paint('cssIdentifier', 'sienna1', '')
call s:paint('cssProp', 'jade0', '')
call s:paint('cssAttr', 'fg0', '')
call s:paint('cssColor', 'olive0', '')
call s:paint('cssValueLength', 'olive0', '')
highlight! link cssValueNumber NebulaConstant
highlight! link cssFunction NebulaFunction
highlight! link cssFunctionName NebulaFunction
call s:paint('cssUnit', 'sienna1', '')
call s:paint('cssComment', 'fg2', '', 'italic', 'italic')
call s:paint('cssImportant', 'rose0', '', 'bold', 'bold')
call s:paint('cssPseudoClass', 'amber0', '', 'italic', 'italic')
call s:paint('cssPseudoClassId', 'amber0', '', 'italic', 'italic')
call s:paint('cssAtRule', 'amber1', '', 'bold', 'bold')
call s:paint('cssAtKeyword', 'amber1', '', 'bold', 'bold')

" ── JSON ────────────────────────────────────────────────────
call s:paint('jsonKeyword', 'teal0', '')
highlight! link jsonString NebulaString
highlight! link jsonNumber NebulaConstant
call s:paint('jsonBoolean', 'olive1', '', 'bold', 'bold')
call s:paint('jsonNull', 'olive1', '', 'bold', 'bold')
highlight! link jsonBraces Delimiter
highlight! link jsonBrackets Delimiter
call s:paint('jsonComment', 'fg2', '', 'italic', 'italic')

" ── INI / Config ────────────────────────────────────────────
call s:paint('dosiniHeader', 'amber1', '', 'bold', 'bold')
call s:paint('dosiniLabel', 'teal0', '')
call s:paint('dosiniValue', 'jade0', '')
highlight! link dosiniNumber NebulaConstant
call s:paint('dosiniComment', 'fg2', '', 'italic', 'italic')

" ── Markdown ────────────────────────────────────────────────
call s:paint('markdownH1', 'amber1', '', 'bold', 'bold')
call s:paint('markdownH2', 'amber0', '', 'bold', 'bold')
call s:paint('markdownH3', 'jade0', '', 'bold', 'bold')
call s:paint('markdownH4', 'teal0', '', 'bold', 'bold')
call s:paint('markdownH5', 'fg0', '', 'bold', 'bold')
call s:paint('markdownH6', 'fg1', '', 'bold', 'bold')
call s:paint('markdownRule', 'gutter', '')
call s:paint('markdownBold', 'amber0', '', 'bold', 'bold')
call s:paint('markdownItalic', 'amber0', '', 'italic', 'italic')
call s:paint('markdownBoldItalic', 'amber0', '', 'bold,italic', 'bold,italic')
call s:paint('markdownCode', 'jade0', 'bg1')
call s:paint('markdownCodeBlock', 'jade0', 'bg1')
call s:paint('markdownCodeDelimiter', 'sienna1', '')
call s:paint('markdownListMarker', 'amber0', '', 'bold', 'bold')
call s:paint('markdownOrderedListMarker', 'amber0', '', 'bold', 'bold')
call s:paint('markdownLink', 'teal1', '', 'underline', 'underline')
call s:paint('markdownUrl', 'jade0', '', 'underline', 'underline')
call s:paint('markdownLinkText', 'teal0', '')
call s:paint('markdownBlockquote', 'fg2', '', 'italic', 'italic')

" ── Pascal ──────────────────────────────────────────────────
call s:paint('pascalKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('pascalStatement', 'amber1', '', 'bold', 'bold')
highlight! link pascalType NebulaType
highlight! link pascalString NebulaString
highlight! link pascalNumber NebulaConstant
highlight! link pascalFloat NebulaConstant
call s:paint('pascalBoolean', 'olive1', '', 'bold', 'bold')
highlight! link pascalIdentifier NebulaVariable
highlight! link pascalVariable NebulaVariable
highlight! link pascalParam NebulaParameter
highlight! link pascalOperator NebulaOperator
highlight! link pascalFunction NebulaFunction
call s:paint('pascalPredefined', 'teal0', '')
call s:paint('pascalComment', 'fg2', '', 'italic', 'italic')
call s:paint('pascalTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')
call s:paint('pascalLabel', 'sienna1', '')

" ── Vimscript ───────────────────────────────────────────────
" Core commands & statements
call s:paint('vimCommand', 'amber1', '', 'bold', 'bold')
call s:paint('vimStatement', 'amber1', '', 'bold', 'bold')
call s:paint('vimLet', 'amber1', '', 'bold', 'bold')
call s:paint('vimSet', 'amber1', '', 'bold', 'bold')
call s:paint('vimSetEqual', 'sienna0', '')
call s:paint('vimNotFunc', 'amber1', '', 'bold', 'bold')
call s:paint('vimKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('vimMap', 'amber0', '', 'bold', 'bold')
call s:paint('vimMapModKey', 'sienna1', '', 'bold', 'bold')
call s:paint('vimMapLhs', 'jade0', '')
call s:paint('vimMapRhs', 'fg0', '')
call s:paint('vimUnmap', 'rose0', '', 'bold', 'bold')
call s:paint('vimAugroupKey', 'amber1', '', 'bold', 'bold')
call s:paint('vimAutoCmd', 'amber0', '')
call s:paint('vimAutoEvent', 'teal1', '')
call s:paint('vimAutoCmdSpace', 'fg2', '')
call s:paint('vimAutoCmdSfxList', 'jade0', '')

" Functions
call s:paint('vimFunction', 'teal1', '', 'bold', 'bold')
highlight! link vimUserFunc NebulaFunction
call s:paint('vimFuncName', 'teal1', '', 'bold', 'bold')
highlight! link vimFuncVar NebulaVariable
call s:paint('vimFuncSID', 'sienna1', '')
call s:paint('vimFuncBody', 'fg0', '')
call s:paint('vimEndfunction', 'amber1', '', 'bold', 'bold')
call s:paint('vimFuncKey', 'amber1', '', 'bold', 'bold')
call s:paint('vimBuiltinFunc', 'teal0', '')
highlight! link vimFunc NebulaFunction
call s:paint('vimCallParen', 'fg1', '')

" Variables & scope
highlight! link vimVar NebulaVariable
call s:paint('vimScriptFuncName', 'teal1', '', 'bold', 'bold')
highlight! link vimEnvVar NebulaVariable
call s:paint('vimRegister', 'sienna1', '')

" Options
call s:paint('vimOption', 'jade1', '')
call s:paint('vimSetMod', 'amber0', '')

" Highlight groups
call s:paint('vimGroup', 'teal0', '', 'bold', 'bold')
call s:paint('vimHiGroup', 'teal0', '')
call s:paint('vimHiAttrib', 'amber0', '')
call s:paint('vimHiGuiFgBg', 'olive0', '')
call s:paint('vimHiGui', 'jade0', '')
call s:paint('vimHiGuiFont', 'jade0', '')
call s:paint('vimHiTerm', 'jade1', '')
call s:paint('vimHiTermcap', 'jade1', '')
call s:paint('vimHiCtermFgBg', 'olive0', '')
call s:paint('vimHiCterm', 'olive0', '')
call s:paint('vimHiKeyList', 'amber0', '')
call s:paint('vimHiBang', 'rose0', '', 'bold', 'bold')
call s:paint('vimHighlight', 'amber1', '', 'bold', 'bold')

" Strings & numbers
highlight! link vimString NebulaString
highlight! link vimStringCont NebulaString
highlight! link vimNumber NebulaConstant
highlight! link vimFloat NebulaConstant

" Operators & syntax
call s:paint('vimOper', 'sienna0', '')
call s:paint('vimOperParen', 'sienna0', '')
call s:paint('vimSep', 'fg2', '')
call s:paint('vimParenSep', 'fg2', '')
call s:paint('vimBracket', 'fg1', '')
call s:paint('vimNotation', 'sienna1', '', 'bold', 'bold')
call s:paint('vimContinue', 'fg2', '')
call s:paint('vimIsCommand', 'amber0', '')

" Comments
call s:paint('vimComment', 'fg2', '', 'italic', 'italic')
call s:paint('vimCommentString', 'fg2', '', 'italic', 'italic')
call s:paint('vimCommentTitle', 'amber0', '', 'bold,italic', 'bold,italic')
call s:paint('vimLineComment', 'fg2', '', 'italic', 'italic')

" Control flow
call s:paint('vimCondHL', 'amber1', '', 'bold', 'bold')
call s:paint('vimElseif', 'amber1', '', 'bold', 'bold')
call s:paint('vimFor', 'amber1', '', 'bold', 'bold')
call s:paint('vimWhile', 'amber1', '', 'bold', 'bold')
call s:paint('vimReturn', 'amber1', '', 'bold', 'bold')
call s:paint('vimExecute', 'amber0', '')
call s:paint('vimEcho', 'amber0', '')
call s:paint('vimEchoHL', 'amber0', '')

" Special
call s:paint('vimTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')
call s:paint('vimError', 'rose1', '', 'bold', 'bold')
call s:paint('vimSubst', 'teal0', '')
call s:paint('vimSubst1', 'teal0', '')
call s:paint('vimSubstRange', 'jade0', '')
call s:paint('vimSubstRep', 'jade0', '')
call s:paint('vimCollection', 'sienna1', '')
call s:paint('vimPatSepR', 'sienna1', '')
call s:paint('vimPatSep', 'sienna1', '')

" ── Diagnostics (LSP / ALE / CoC) ───────────────────────────
call s:paint('DiagnosticError', 'rose1', '')
call s:paint('DiagnosticWarn', 'gold0', '')
call s:paint('DiagnosticInfo', 'teal1', '')
call s:paint('DiagnosticHint', 'jade0', '')
call s:paint('DiagnosticUnderlineError', '', '', 'undercurl', 'underline', 'rose1')
call s:paint('DiagnosticUnderlineWarn', '', '', 'undercurl', 'underline', 'gold0')
call s:paint('DiagnosticUnderlineInfo', '', '', 'undercurl', 'underline', 'teal1')
call s:paint('DiagnosticUnderlineHint', '', '', 'undercurl', 'underline', 'jade0')
call s:paint('DiagnosticVirtualTextError', 'rose1', '', 'italic', 'italic')
call s:paint('DiagnosticVirtualTextWarn', 'gold0', '', 'italic', 'italic')
call s:paint('DiagnosticVirtualTextInfo', 'teal1', '', 'italic', 'italic')
call s:paint('DiagnosticVirtualTextHint', 'jade0', '', 'italic', 'italic')

" ── Git Signs ───────────────────────────────────────────────
" Gitsigns and mini.diff share the built-in diff foreground colours.
highlight! link GitSignsAdd Added
highlight! link GitSignsChange Changed
highlight! link GitSignsDelete Removed
highlight! link GitSignsTopdelete Removed
highlight! link GitSignsChangedelete Changed
highlight! link GitSignsUntracked Added
highlight! link MiniDiffSignAdd Added
highlight! link MiniDiffSignChange Changed
highlight! link MiniDiffSignDelete Removed
let s:kind_function = 'NebulaFunction'
let s:kind_variable = 'NebulaVariable'
let s:kind_type = 'PmenuKind'
" @links
hi! link TelescopeResultsComment PmenuExtra
hi! link NvimTreeGitFileIgnoredHL Comment
hi! link NvimTreeSymbolicLink NvimTreeSymlink
hi! link NeoTreeRootFolder NeoTreeRootName
hi! link WhichKeyIcon NebulaFunction

call s:paint('MiniStatuslineModeNormal', 'bg0', 'teal1', 'bold', 'bold')
call s:paint('MiniStatuslineModeInsert', 'bg0', 'jade0', 'bold', 'bold')
call s:paint('MiniStatuslineModeVisual', 'bg0', 'amber1', 'bold', 'bold')
call s:paint('MiniStatuslineModeReplace', 'bg0', 'rose1', 'bold', 'bold')
call s:paint('MiniStatuslineModeCommand', 'bg0', 'sienna1', 'bold', 'bold')

call s:paint('GitGutterAdd', 'jade0', 'bg0')
call s:paint('GitGutterChange', 'amber0', 'bg0')
call s:paint('GitGutterDelete', 'rose0', 'bg0')
call s:paint('GitGutterChangeDelete', 'sienna1', 'bg0')


" Floating windows and completion menus
call s:paint('FloatBorder', 'teal1', 'bg2')
call s:paint('FloatTitle', 'amber1', 'bg2', 'bold', 'bold')
highlight! link FloatFooter FloatBorder
" Keep auxiliary text legible on both normal and selected popup rows.
call s:paint('PmenuKind', 'menuKind', '')
call s:paint('PmenuExtra', 'fg1', '', 'italic', 'italic')
call s:paint('PmenuMatch', 'amber1', 'bg2', 'bold', 'bold')
highlight! link PmenuMatchSel PmenuSel

" Signify
highlight! link SignifySignAdd Added
highlight! link SignifySignChange Changed
highlight! link SignifySignDelete Removed
highlight! link SignifySignDeleteFirstLine Removed
highlight! link SignifySignChangeDelete Changed

" File explorers
for s:tree in ['NeoTree', 'NvimTree']
  for [s:suffix, s:target] in items({
        \ 'Normal': 'Normal', 'NormalNC': 'NormalNC', 'WinSeparator': 'WinSeparator',
        \ 'CursorLine': 'CursorLine', 'GitUntracked': 'Added', 'GitDeleted': 'Removed',
        \ 'GitIgnored': 'Comment', 'GitRenamed': 'Changed', 'GitConflict': 'DiagnosticError'})
    execute 'highlight! link ' . s:tree . s:suffix . ' ' . s:target
  endfor
endfor
highlight! link NeoTreeDirectoryIcon Directory
highlight! link NeoTreeRootName Title
highlight! link NeoTreeGitAdded Added
highlight! link NeoTreeGitModified Changed
highlight! link NeoTreeFileNameOpened NebulaFunction
highlight! link NeoTreeIndentMarker Comment
highlight! link NeoTreeSymbolicLink Underlined
highlight! link NvimTreeFolderIcon Directory
highlight! link NvimTreeOpenedFolderName NebulaFunction
highlight! link NvimTreeRootFolder Title
highlight! link NvimTreeGitNew Added
highlight! link NvimTreeGitNewIcon Added
highlight! link NvimTreeGitDirtyIcon Changed
highlight! link NvimTreeGitStagedIcon Added
highlight! link NvimTreeGitMergeIcon DiagnosticError
highlight! link NvimTreeGitIgnoredIcon Comment
highlight! link NvimTreeGitDeletedIcon Removed
highlight! link NvimTreeGitRenamedIcon Changed
highlight! link NvimTreeGitDirty Changed
highlight! link NvimTreeGitStaged Added
highlight! link NvimTreeGitMerge DiagnosticError
highlight! link NvimTreeIndentMarker Comment
highlight! link NvimTreeSymlink Underlined

" which-key
highlight! link WhichKey Keyword
highlight! link WhichKeyGroup NebulaFunction
highlight! link WhichKeyDesc NebulaVariable
highlight! link WhichKeySeparator PmenuExtra
highlight! link WhichKeyValue NebulaString

" nvim-cmp and blink.cmp
call s:paint('CmpItemAbbr', 'fg0', '')
call s:paint('CmpItemAbbrDeprecated', 'fg1', '', 'strikethrough', 'strikethrough')
call s:paint('CmpItemAbbrMatch', 'amber1', '', 'bold', 'bold')
highlight! link CmpItemAbbrMatchFuzzy CmpItemAbbrMatch
highlight! link CmpItemMenu PmenuExtra
highlight! link CmpItemKind PmenuKind
highlight! link BlinkCmpLabel CmpItemAbbr
highlight! link BlinkCmpLabelMatch CmpItemAbbrMatch
highlight! link BlinkCmpKind CmpItemKind
" ── Telescope ───────────────────────────────────────────────
call s:paint('TelescopeNormal', 'fg0', 'bg1')
call s:paint('TelescopeBorder', 'jade1', 'bg1')
call s:paint('TelescopePromptBorder', 'amber1', 'bg1')
call s:paint('TelescopeResultsBorder', 'jade1', 'bg1')
call s:paint('TelescopePreviewBorder', 'teal0', 'bg1')
call s:paint('TelescopeSelection', 'fg0', 'bg3', 'bold', 'bold')
call s:paint('TelescopeMatching', 'amber1', '', 'bold', 'bold')
call s:paint('TelescopePromptPrefix', 'amber0', '', 'bold', 'bold')

" ── NERDTree / Netrw ────────────────────────────────────────
call s:paint('NERDTreeDir', 'teal0', '')
call s:paint('NERDTreeDirSlash', 'gutter', '')
call s:paint('NERDTreeFile', 'fg1', '')
call s:paint('NERDTreeExecFile', 'jade0', '', 'bold', 'bold')
call s:paint('NERDTreeOpenable', 'amber0', '')
call s:paint('NERDTreeClosable', 'amber0', '')
call s:paint('netrwDir', 'teal0', '', 'bold', 'bold')
call s:paint('netrwExe', 'jade0', '', 'bold', 'bold')
call s:paint('netrwSymLink', 'teal1', '')
call s:paint('netrwLink', 'jade0', '', 'underline', 'underline')

" ── C ───────────────────────────────────────────────────────
call s:paint('cStatement', 'amber1', '', 'bold', 'bold')
call s:paint('cLabel', 'amber0', '', 'bold', 'bold')
call s:paint('cConditional', 'amber1', '', 'bold', 'bold')
call s:paint('cRepeat', 'amber1', '', 'bold', 'bold')
call s:paint('cTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')
highlight! link cSpecial SpecialChar
call s:paint('cFormat', 'sienna1', '')
highlight! link cString NebulaString
highlight! link cCppString NebulaString
highlight! link cCharacter Character
highlight! link cSpecialCharacter SpecialChar
highlight! link cNumber NebulaConstant
highlight! link cFloat NebulaConstant
call s:paint('cOctal', 'olive0', '')
call s:paint('cOctalZero', 'olive1', '', 'bold', 'bold')
highlight! link cType NebulaType
call s:paint('cStorageClass', 'jade1', '', 'bold', 'bold')
highlight! link cStructure NebulaType
call s:paint('cTypedef', 'jade1', '', 'italic', 'italic')
highlight! link cIdentifier NebulaVariable
highlight! link cVariable NebulaVariable
highlight! link cFunction NebulaFunction
highlight! link cFunctionCall NebulaFunction
highlight! link cOperator NebulaOperator
call s:paint('cInclude', 'teal0', '')
call s:paint('cPreCondit', 'amber0', '')
call s:paint('cDefine', 'amber0', '', 'bold', 'bold')
call s:paint('cPreProc', 'sienna1', '')
call s:paint('cComment', 'fg2', '', 'italic', 'italic')
call s:paint('cCommentL', 'fg2', '', 'italic', 'italic')
call s:paint('cPointer', 'sienna1', '')
call s:paint('cErrInParen', 'rose1', '', 'bold', 'bold')
call s:paint('cErrInBracket', 'rose1', '', 'bold', 'bold')

" ── C++ ─────────────────────────────────────────────────────
call s:paint('cppStatement', 'amber1', '', 'bold', 'bold')
call s:paint('cppAccess', 'amber1', '', 'bold', 'bold')
highlight! link cppType NebulaType
call s:paint('cppExceptions', 'rose0', '', 'bold', 'bold')
highlight! link cppOperator NebulaOperator
call s:paint('cppCast', 'teal0', '', 'bold', 'bold')
call s:paint('cppStorageClass', 'jade1', '', 'bold', 'bold')
highlight! link cppStructure NebulaType
call s:paint('cppBoolean', 'olive1', '', 'bold', 'bold')
highlight! link cppNumber NebulaConstant
highlight! link cppString NebulaString
highlight! link cppRawString NebulaString
call s:paint('cppNamespace', 'teal1', '', 'bold', 'bold')
call s:paint('cppTemplate', 'teal0', '')
call s:paint('cppTemplateArg', 'jade1', '')
highlight! link cppIdentifier NebulaVariable
highlight! link cppVariable NebulaVariable
highlight! link cppFunction NebulaFunction
highlight! link cppFunctionName NebulaFunction
highlight! link cppFunctionCall NebulaFunction
highlight! link cppMember NebulaMember
call s:paint('cppMinMax', 'sienna0', '')
call s:paint('cppModifier', 'amber0', '')
call s:paint('cppConstant', 'olive1', '', 'bold', 'bold')
call s:paint('cppSTLnamespace', 'teal1', '', 'italic', 'italic')
highlight! link cppSTLtype NebulaType
highlight! link cppSTLfunction NebulaFunction
call s:paint('cppSTLconstant', 'olive1', '', 'bold', 'bold')
call s:paint('cppSTLexception', 'rose0', '')
call s:paint('cppSTLiterator', 'teal0', '', 'italic', 'italic')
call s:paint('cppNullPtr', 'olive1', '', 'bold', 'bold')
call s:paint('cppLambda', 'sienna1', '')

" ── Java ────────────────────────────────────────────────────
call s:paint('javaStatement', 'amber1', '', 'bold', 'bold')
call s:paint('javaExternal', 'amber1', '', 'bold', 'bold')
call s:paint('javaAnnotation', 'sienna1', '', 'italic', 'italic')
call s:paint('javaClassDecl', 'amber1', '', 'bold', 'bold')
call s:paint('javaScopeDecl', 'amber1', '', 'bold', 'bold')
call s:paint('javaStorageClass', 'jade1', '', 'bold', 'bold')
highlight! link javaType NebulaType
call s:paint('javaTypedef', 'jade1', '', 'italic', 'italic')
highlight! link javaOperator NebulaOperator
call s:paint('javaBoolean', 'olive1', '', 'bold', 'bold')
highlight! link javaNumber NebulaConstant
highlight! link javaFloat NebulaConstant
highlight! link javaString NebulaString
highlight! link javaCharacter Character
highlight! link javaSpecialChar SpecialChar
call s:paint('javaComment', 'fg2', '', 'italic', 'italic')
call s:paint('javaDocComment', 'fg2', '', 'italic', 'italic')
call s:paint('javaDocTags', 'amber0', '', 'bold,italic', 'bold,italic')
call s:paint('javaDocParam', 'teal0', '', 'italic', 'italic')
call s:paint('javaLineComment', 'fg2', '', 'italic', 'italic')
call s:paint('javaException', 'rose0', '', 'bold', 'bold')
call s:paint('javaMethodDecl', 'teal1', '', 'bold', 'bold')
highlight! link javaFuncDef NebulaFunction
call s:paint('javaLambdaDef', 'sienna0', '', 'bold', 'bold')
call s:paint('javaConstant', 'olive1', '', 'bold', 'bold')
call s:paint('javaNull', 'olive1', '', 'bold', 'bold')
call s:paint('javaAssert', 'rose0', '', 'bold', 'bold')
call s:paint('javaLabel', 'amber0', '', 'bold', 'bold')
call s:paint('javaTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')
highlight! link javaBraces Delimiter
highlight! link javaParen Delimiter
highlight! link javaParen1 Delimiter
highlight! link javaParen2 Delimiter

" ── Rust ────────────────────────────────────────────────────
call s:paint('rustKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('rustConditional', 'amber1', '', 'bold', 'bold')
call s:paint('rustRepeat', 'amber1', '', 'bold', 'bold')
call s:paint('rustTypedef', 'jade1', '', 'italic', 'italic')
highlight! link rustStructure NebulaType
call s:paint('rustModPath', 'teal0', '')
call s:paint('rustModPathSep', 'fg2', '')
call s:paint('rustSelf', 'sienna1', '', 'italic', 'italic')
call s:paint('rustSuper', 'sienna1', '', 'italic', 'italic')
call s:paint('rustLifetime', 'gold0', '', 'italic', 'italic')
call s:paint('rustLabel', 'gold0', '', 'italic', 'italic')
call s:paint('rustMacro', 'teal1', '', 'bold', 'bold')
call s:paint('rustMacroVariable', 'sienna1', '')
call s:paint('rustPanic', 'rose1', '', 'bold', 'bold')
call s:paint('rustTrait', 'teal0', '', 'bold', 'bold')
call s:paint('rustDeriveTrait', 'teal0', '', 'italic', 'italic')
call s:paint('rustEnum', 'jade1', '', 'bold', 'bold')
call s:paint('rustEnumVariant', 'jade0', '')
highlight! link rustString NebulaString
highlight! link rustCharacter Character
highlight! link rustNumber NebulaConstant
highlight! link rustFloat NebulaConstant
call s:paint('rustBoolean', 'olive1', '', 'bold', 'bold')
highlight! link rustOperator NebulaOperator
call s:paint('rustArrowCharacter', 'sienna0', '', 'bold', 'bold')
call s:paint('rustFatArrow', 'sienna0', '', 'bold', 'bold')
call s:paint('rustQuestionMark', 'rose0', '', 'bold', 'bold')
call s:paint('rustComment', 'fg2', '', 'italic', 'italic')
call s:paint('rustCommentLine', 'fg2', '', 'italic', 'italic')
call s:paint('rustCommentLineDoc', 'fg2', '', 'italic', 'italic')
call s:paint('rustCommentBlock', 'fg2', '', 'italic', 'italic')
call s:paint('rustAttribute', 'sienna1', '', 'italic', 'italic')
call s:paint('rustDerive', 'sienna1', '', 'italic', 'italic')
call s:paint('rustStorage', 'jade1', '', 'bold', 'bold')
highlight! link rustType NebulaType
call s:paint('rustSigil', 'sienna1', '', 'bold', 'bold')
highlight! link rustEscape SpecialChar
call s:paint('rustTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')
highlight! link rustFuncName NebulaFunction
highlight! link rustFuncCall NebulaFunction
call s:paint('rustExternCrate', 'amber1', '', 'bold', 'bold')
call s:paint('rustUnsafeKeyword', 'rose0', '', 'bold,italic', 'bold,italic')
call s:paint('rustImplKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('rustWhere', 'amber0', '')
call s:paint('rustClosure', 'sienna0', '')
call s:paint('rustPubScope', 'amber0', '')

" ── Go ──────────────────────────────────────────────────────
call s:paint('goStatement', 'amber1', '', 'bold', 'bold')
call s:paint('goConditional', 'amber1', '', 'bold', 'bold')
call s:paint('goRepeat', 'amber1', '', 'bold', 'bold')
call s:paint('goLabel', 'amber0', '', 'bold', 'bold')
call s:paint('goKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('goPackage', 'amber1', '', 'bold', 'bold')
call s:paint('goImport', 'teal0', '')
call s:paint('goVarKeyword', 'amber0', '', 'bold', 'bold')
call s:paint('goConst', 'amber0', '', 'bold', 'bold')
highlight! link goType NebulaType
call s:paint('goSignedInts', 'jade1', '')
call s:paint('goUnsignedInts', 'jade1', '')
call s:paint('goFloats', 'jade1', '')
highlight! link goTypeName NebulaType
call s:paint('goTypeDecl', 'jade1', '', 'bold', 'bold')
call s:paint('goReceiverType', 'jade1', '', 'italic', 'italic')
highlight! link goFunctionCall NebulaFunction
highlight! link goMethodCall NebulaFunction
call s:paint('goBuiltins', 'teal0', '')
highlight! link goString NebulaString
highlight! link goRawString NebulaString
highlight! link goCharacter Character
highlight! link goNumber NebulaConstant
highlight! link goFloat NebulaConstant
call s:paint('goBoolean', 'olive1', '', 'bold', 'bold')
highlight! link goOperator NebulaOperator
call s:paint('goPointerOperator', 'sienna1', '', 'bold', 'bold')
call s:paint('goInterface', 'teal0', '', 'bold', 'bold')
call s:paint('goStruct', 'jade1', '', 'bold', 'bold')
call s:paint('goDeclaration', 'amber1', '', 'bold', 'bold')
highlight! link goDeclType NebulaType
call s:paint('goComment', 'fg2', '', 'italic', 'italic')
call s:paint('goTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')
call s:paint('goFormatSpecifier', 'sienna1', '')
call s:paint('goNil', 'olive1', '', 'bold', 'bold')
call s:paint('goConstants', 'olive1', '', 'bold', 'bold')
call s:paint('goErrorType', 'rose0', '')
call s:paint('goSpaceError', 'rose1', 'bg2', 'bold', 'bold')

" ── YAML ────────────────────────────────────────────────────
call s:paint('yamlKey', 'amber1', '', 'bold', 'bold')
call s:paint('yamlAnchor', 'sienna1', '', 'bold', 'bold')
call s:paint('yamlAlias', 'sienna0', '', 'italic', 'italic')
call s:paint('yamlDocumentStart', 'fg2', '', 'bold', 'bold')
call s:paint('yamlDocumentEnd', 'fg2', '', 'bold', 'bold')
call s:paint('yamlDirective', 'amber0', '')
call s:paint('yamlNodeTag', 'teal0', '', 'italic', 'italic')
highlight! link yamlString NebulaString
call s:paint('yamlPlainScalar', 'fg0', '')
highlight! link yamlInteger NebulaConstant
highlight! link yamlFloat NebulaConstant
call s:paint('yamlBool', 'olive1', '', 'bold', 'bold')
call s:paint('yamlNull', 'olive1', '', 'bold', 'bold')
call s:paint('yamlComment', 'fg2', '', 'italic', 'italic')
call s:paint('yamlBlockMappingKey', 'amber1', '', 'bold', 'bold')
call s:paint('yamlFlowMappingKey', 'amber0', '')
highlight! link yamlFlowString NebulaString
call s:paint('yamlFlowStringDelim', 'jade1', '')
call s:paint('yamlBlockScalar', 'jade0', '')
call s:paint('yamlBlockScalarHeader', 'sienna1', '')
call s:paint('yamlKeyValueDelimiter', 'sienna0', '')
call s:paint('yamlConstant', 'olive1', '', 'bold', 'bold')
call s:paint('yamlBlockCollectionItemStart', 'sienna0', '')

" ── LISP ────────────────────────────────────────────────────
call s:paint('lispKey', 'amber1', '', 'bold', 'bold')
call s:paint('lispAtom', 'jade0', '')
call s:paint('lispAtomList', 'jade0', '')
call s:paint('lispAtomMark', 'sienna1', '', 'bold', 'bold')
call s:paint('lispList', 'fg0', '')
call s:paint('lispFunc', 'teal1', '', 'bold', 'bold')
highlight! link lispVar NebulaVariable
highlight! link lispString NebulaString
highlight! link lispNumber NebulaConstant
highlight! link lispFloat NebulaConstant
call s:paint('lispSpecial', 'sienna1', '')
call s:paint('lispSpecialForm', 'amber1', '', 'bold', 'bold')
highlight! link lispOperator NebulaOperator
call s:paint('lispBarSymbol', 'sienna0', '')
call s:paint('lispComment', 'fg2', '', 'italic', 'italic')
call s:paint('lispParen', 'fg2', '')
call s:paint('lispSexp', 'fg1', '')
call s:paint('lispTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')
call s:paint('lispDecl', 'amber0', '', 'bold', 'bold')
call s:paint('lispSymbol', 'teal0', '')
call s:paint('lispNil', 'olive1', '', 'bold', 'bold')
call s:paint('lispBooleanSymbol', 'olive1', '', 'bold', 'bold')

" ── Scheme ──────────────────────────────────────────────────
call s:paint('schemeKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('schemeSyntax', 'amber1', '', 'bold', 'bold')
call s:paint('schemeFunc', 'teal1', '', 'bold', 'bold')
call s:paint('schemeDefine', 'amber0', '', 'bold', 'bold')
call s:paint('schemeLet', 'amber0', '', 'bold', 'bold')
call s:paint('schemeIf', 'amber1', '', 'bold', 'bold')
call s:paint('schemeCond', 'amber1', '', 'bold', 'bold')
call s:paint('schemeAnd', 'amber1', '', 'bold', 'bold')
call s:paint('schemeOr', 'amber1', '', 'bold', 'bold')
highlight! link schemeIdentifier NebulaVariable
highlight! link schemeVariable NebulaVariable
highlight! link schemeOperator NebulaOperator
highlight! link schemeString NebulaString
highlight! link schemeCharacter Character
highlight! link schemeNumber NebulaConstant
highlight! link schemeFloat NebulaConstant
call s:paint('schemeBoolean', 'olive1', '', 'bold', 'bold')
call s:paint('schemeSymbol', 'teal0', '')
call s:paint('schemeParen', 'fg2', '')
call s:paint('schemeVector', 'sienna1', '')
call s:paint('schemePair', 'fg1', '')
call s:paint('schemeComment', 'fg2', '', 'italic', 'italic')
call s:paint('schemeMultilineComment', 'fg2', '', 'italic', 'italic')
call s:paint('schemeTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')
call s:paint('schemeError', 'rose1', '', 'bold', 'bold')
call s:paint('schemeQuote', 'sienna0', '')
call s:paint('schemeQuoted', 'sienna1', '')
call s:paint('schemeLambda', 'teal0', '', 'bold', 'bold')
call s:paint('schemeSpecialSyntax', 'amber0', '', 'italic', 'italic')

" ── Popular Plugins ─────────────────────────────────────────
" @plugins
hi! link CocPumDetail PmenuExtra
call s:paint('IlluminatedWordText', '', '', 'underline', 'underline', 'amber1')
call s:paint('IlluminatedWordRead', '', '', 'underline', 'underline', 'teal1')
call s:paint('IlluminatedWordWrite', '', '', 'bold,underline', 'bold,underline', 'rose1')

" vim-fugitive
call s:paint('fugitiveHash', 'teal1', '')
call s:paint('fugitiveStagedSection', 'jade0', '', 'bold', 'bold')
call s:paint('fugitiveUnstagedSection', 'gold0', '', 'bold', 'bold')
call s:paint('fugitiveUntrackedSection', 'fg2', '', 'italic', 'italic')
call s:paint('fugitiveHeader', 'amber1', '', 'bold', 'bold')
call s:paint('fugitiveSymbolicRef', 'teal0', '', 'bold', 'bold')
call s:paint('fugitiveCount', 'olive0', '')

" CoC
call s:paint('CocErrorSign', 'rose1', '', 'bold', 'bold')
call s:paint('CocWarningSign', 'gold0', '', 'bold', 'bold')
call s:paint('CocInfoSign', 'teal1', '')
call s:paint('CocHintSign', 'jade0', '')
call s:paint('CocErrorHighlight', '', '', 'undercurl', 'underline', 'rose1')
call s:paint('CocWarningHighlight', '', '', 'undercurl', 'underline', 'gold0')
call s:paint('CocInfoHighlight', '', '', 'undercurl', 'underline', 'teal1')
call s:paint('CocHintHighlight', '', '', 'undercurl', 'underline', 'jade0')
call s:paint('CocSelectedText', 'amber1', '', 'bold', 'bold')
call s:paint('CocMenuSel', 'fg0', 'bgMenu', 'bold', 'bold')
call s:paint('CocFloating', 'fg0', 'bg2')

" fzf
call s:paint('fzf1', 'amber1', 'bg3', 'bold', 'bold')
call s:paint('fzf2', 'teal1', 'bg3')
call s:paint('fzf3', 'fg1', 'bg3')

" vim-indent-guides
call s:paint('IndentGuidesOdd', '', 'bg1')
call s:paint('IndentGuidesEven', '', 'bg2')

" vim-illuminate
call s:paint('illuminatedWord', '', 'bg3')
call s:paint('illuminatedCurWord', '', 'bg4', 'bold', 'bold')


" ── TypeScript ──────────────────────────────────────────────
" (Extends JS — adds type-specific groups)
call s:paint('typescriptKeyword', 'amber1', '', 'bold', 'bold')
highlight! link typescriptOperator NebulaOperator
highlight! link typescriptIdentifier NebulaVariable
highlight! link typescriptVariable NebulaVariable
highlight! link typescriptVariableDeclaration NebulaVariable
highlight! link typescriptType NebulaType
highlight! link typescriptTypeBracket Delimiter
highlight! link typescriptTypeAnnotation NebulaType
highlight! link typescriptTypeReference NebulaType
call s:paint('typescriptTypeCast', 'jade1', '', 'italic', 'italic')
call s:paint('typescriptTypeParameter', 'jade1', '', 'italic', 'italic')
call s:paint('typescriptInterfaceName', 'teal0', '', 'bold', 'bold')
call s:paint('typescriptInterface', 'amber1', '', 'bold', 'bold')
call s:paint('typescriptEnum', 'amber1', '', 'bold', 'bold')
call s:paint('typescriptEnumKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('typescriptClassName', 'jade1', '', 'bold', 'bold')
call s:paint('typescriptClassKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('typescriptClassHeritage', 'jade1', '', 'italic', 'italic')
call s:paint('typescriptExport', 'amber1', '', 'bold', 'bold')
call s:paint('typescriptImport', 'amber1', '', 'bold', 'bold')
highlight! link typescriptFuncName NebulaFunction
highlight! link typescriptFuncType NebulaType
call s:paint('typescriptArrowFunc', 'sienna0', '', 'bold', 'bold')
highlight! link typescriptArrowFuncArg NebulaParameter
call s:paint('typescriptMember', 'teal1', '')
call s:paint('typescriptAccessibilityModifier', 'amber0', '', 'bold', 'bold')
call s:paint('typescriptReadonlyModifier', 'amber0', '', 'bold', 'bold')
call s:paint('typescriptDecorator', 'sienna1', '', 'italic', 'italic')
highlight! link typescriptString NebulaString
call s:paint('typescriptTemplate', 'jade0', '')
highlight! link typescriptStringS NebulaString
highlight! link typescriptNumber NebulaConstant
call s:paint('typescriptBoolean', 'olive1', '', 'bold', 'bold')
call s:paint('typescriptNull', 'olive1', '', 'bold', 'bold')
call s:paint('typescriptUndefined', 'olive1', '', 'bold', 'bold')
call s:paint('typescriptComment', 'fg2', '', 'italic', 'italic')
call s:paint('typescriptLineComment', 'fg2', '', 'italic', 'italic')
highlight! link typescriptFuncCall NebulaFunction
call s:paint('typescriptProp', 'teal0', '')
call s:paint('typescriptObjectLabel', 'teal0', '')
highlight! link typescriptParameter NebulaParameter
call s:paint('typescriptException', 'rose0', '', 'bold', 'bold')
call s:paint('typescriptTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')

" ── Bash / Shell ────────────────────────────────────────────
call s:paint('shStatement', 'amber1', '', 'bold', 'bold')
call s:paint('shConditional', 'amber1', '', 'bold', 'bold')
call s:paint('shRepeat', 'amber1', '', 'bold', 'bold')
call s:paint('shLoop', 'amber1', '', 'bold', 'bold')
call s:paint('shFunction', 'teal1', '', 'bold', 'bold')
call s:paint('shFunctionKey', 'teal1', '', 'bold', 'bold')
highlight! link shFunctionOne NebulaFunction
highlight! link shVariable NebulaVariable
call s:paint('shSetList', 'var0', '')
call s:paint('shDerefSimple', 'var0', '')
call s:paint('shDerefVar', 'var0', '', 'bold', 'bold')
call s:paint('shDerefSpecial', 'sienna1', '', 'bold', 'bold')
call s:paint('shDerefOff', 'sienna1', '')
highlight! link shOperator NebulaOperator
call s:paint('shParen', 'fg1', '')
call s:paint('shArithmetic', 'sienna0', '')
highlight! link shString NebulaString
call s:paint('shSingleQuote', 'jade0', '')
call s:paint('shDoubleQuote', 'jade0', '')
call s:paint('shStringSpecial', 'sienna1', '')
highlight! link shNumber NebulaConstant
call s:paint('shComment', 'fg2', '', 'italic', 'italic')
call s:paint('shTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')
call s:paint('shExpr', 'fg0', '')
call s:paint('shTestOpr', 'sienna0', '')
call s:paint('shTestPattern', 'jade0', '')
call s:paint('shCmdSubRegion', 'teal0', '')
call s:paint('shCommandSub', 'teal0', '')
call s:paint('shHereDoc', 'jade0', '')
call s:paint('shHereDocDelim', 'amber0', '', 'bold', 'bold')
call s:paint('shPipe', 'sienna0', '', 'bold', 'bold')
call s:paint('shRange', 'sienna0', '')
call s:paint('shOption', 'teal0', '')
call s:paint('shSpecial', 'sienna1', '')
call s:paint('shAlias', 'teal1', '')
call s:paint('shCaseIn', 'amber1', '', 'bold', 'bold')
call s:paint('shCaseCommandSub', 'teal0', '')
call s:paint('shCaseLabel', 'jade0', '')
call s:paint('shCaseSingleQuote', 'jade0', '')
call s:paint('shCaseDoubleQuote', 'jade0', '')
call s:paint('bashStatement', 'amber1', '', 'bold', 'bold')
call s:paint('bashAdminStatement', 'rose0', '', 'bold', 'bold')

" ── PowerShell ──────────────────────────────────────────────
call s:paint('ps1Keyword', 'amber1', '', 'bold', 'bold')
call s:paint('ps1Statement', 'amber1', '', 'bold', 'bold')
call s:paint('ps1Conditional', 'amber1', '', 'bold', 'bold')
call s:paint('ps1Repeat', 'amber1', '', 'bold', 'bold')
highlight! link ps1Variable NebulaVariable
call s:paint('ps1Boolean', 'olive1', '', 'bold', 'bold')
highlight! link ps1Number NebulaConstant
highlight! link ps1String NebulaString
call s:paint('ps1StringDelimiter', 'jade1', '')
highlight! link ps1HereString NebulaString
highlight! link ps1Type NebulaType
highlight! link ps1TypeBracket NebulaType
call s:paint('ps1Function', 'teal1', '', 'bold', 'bold')
call s:paint('ps1FunctionInvocation', 'teal1', '')
call s:paint('ps1CommandName', 'teal0', '')
highlight! link ps1Operator NebulaOperator
call s:paint('ps1Comment', 'fg2', '', 'italic', 'italic')
call s:paint('ps1CommentDoc', 'fg2', '', 'italic', 'italic')
highlight! link ps1Escape SpecialChar
call s:paint('ps1Parameter', 'sienna1', '', 'italic', 'italic')
call s:paint('ps1Attribute', 'sienna1', '', 'italic', 'italic')
call s:paint('ps1Exception', 'rose0', '', 'bold', 'bold')
call s:paint('ps1Todo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')

" ── Lua ─────────────────────────────────────────────────────
call s:paint('luaStatement', 'amber1', '', 'bold', 'bold')
call s:paint('luaCond', 'amber1', '', 'bold', 'bold')
call s:paint('luaRepeat', 'amber1', '', 'bold', 'bold')
call s:paint('luaLabel', 'amber0', '', 'bold', 'bold')
call s:paint('luaIn', 'amber0', '', 'bold', 'bold')
highlight! link luaOperator NebulaOperator
highlight! link luaSymbolOperator NebulaOperator
highlight! link luaFunction NebulaFunction
highlight! link luaFunc NebulaFunction
highlight! link luaFuncCall NebulaFunction
highlight! link luaFuncArgName NebulaParameter
call s:paint('luaLocal', 'amber0', '', 'bold', 'bold')
call s:paint('luaSpecialValue', 'olive1', '', 'bold', 'bold')
highlight! link luaConstant NebulaConstant
highlight! link luaNumber NebulaConstant
highlight! link luaString NebulaString
highlight! link luaStringLong NebulaString
highlight! link luaTable Delimiter
highlight! link luaBraces Delimiter
highlight! link luaParen Delimiter
call s:paint('luaComment', 'fg2', '', 'italic', 'italic')
call s:paint('luaCommentLong', 'fg2', '', 'italic', 'italic')
call s:paint('luaCommentTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')

" ── SCSS ────────────────────────────────────────────────────
highlight! link scssVariable NebulaVariable
call s:paint('scssVariableValue', 'fg0', '')
call s:paint('scssVariableAssignment', 'sienna0', '')
call s:paint('scssMixinName', 'teal1', '', 'bold', 'bold')
call s:paint('scssMixin', 'amber1', '', 'bold', 'bold')
call s:paint('scssInclude', 'amber1', '', 'bold', 'bold')
call s:paint('scssExtend', 'amber0', '', 'bold', 'bold')
call s:paint('scssReturn', 'amber1', '', 'bold', 'bold')
call s:paint('scssIfWord', 'amber1', '', 'bold', 'bold')
call s:paint('scssElse', 'amber1', '', 'bold', 'bold')
call s:paint('scssEachWord', 'amber1', '', 'bold', 'bold')
call s:paint('scssForWord', 'amber1', '', 'bold', 'bold')
call s:paint('scssWhileWord', 'amber1', '', 'bold', 'bold')
highlight! link scssFunctionName NebulaFunction
call s:paint('scssFunction', 'amber1', '', 'bold', 'bold')
call s:paint('scssSelector', 'amber0', '')
call s:paint('scssSelectorName', 'amber0', '')
call s:paint('scssAttribute', 'jade0', '')
call s:paint('scssProperty', 'jade0', '')
highlight! link scssString NebulaString
highlight! link scssNumber NebulaConstant
call s:paint('scssBoolean', 'olive1', '', 'bold', 'bold')
call s:paint('scssNull', 'olive1', '', 'bold', 'bold')
call s:paint('scssUnit', 'sienna1', '')
call s:paint('scssComment', 'fg2', '', 'italic', 'italic')
call s:paint('scssLineComment', 'fg2', '', 'italic', 'italic')
call s:paint('scssImportant', 'rose0', '', 'bold', 'bold')
call s:paint('scssInterpolation', 'sienna1', '', 'bold', 'bold')
call s:paint('scssMap', 'fg1', '')
call s:paint('scssMapKey', 'teal0', '')
highlight! link scssOperator NebulaOperator
call s:paint('scssPlaceholder', 'sienna1', '', 'italic', 'italic')
call s:paint('scssTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')

" ── SASS (indented syntax) ───────────────────────────────────
hi link sassVariable          scssVariable
hi link sassVariableValue     scssVariableValue
hi link sassMixin             scssMixin
hi link sassMixinName         scssMixinName
hi link sassInclude           scssInclude
hi link sassExtend            scssExtend
hi link sassFunction          scssFunction
hi link sassFunctionName      scssFunctionName
hi link sassProperty          scssProperty
hi link sassString            scssString
hi link sassNumber            scssNumber
hi link sassBoolean           scssBoolean
hi link sassNull              scssNull
hi link sassUnit              scssUnit
hi link sassComment           scssComment
hi link sassInterpolation     scssInterpolation
hi link sassOperator          scssOperator

" ── Racket (extends Scheme) ──────────────────────────────────
call s:paint('racketKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('racketSyntax', 'amber1', '', 'bold', 'bold')
call s:paint('racketFunc', 'teal1', '', 'bold', 'bold')
call s:paint('racketDefine', 'amber0', '', 'bold', 'bold')
call s:paint('racketLet', 'amber0', '', 'bold', 'bold')
call s:paint('racketLambda', 'teal0', '', 'bold', 'bold')
highlight! link racketIdentifier NebulaVariable
highlight! link racketString NebulaString
highlight! link racketCharacter Character
highlight! link racketNumber NebulaConstant
highlight! link racketFloat NebulaConstant
call s:paint('racketBoolean', 'olive1', '', 'bold', 'bold')
call s:paint('racketSymbol', 'teal0', '')
call s:paint('racketParen', 'fg2', '')
call s:paint('racketComment', 'fg2', '', 'italic', 'italic')
call s:paint('racketBlockComment', 'fg2', '', 'italic', 'italic')
call s:paint('racketTodo', 'amber1', 'bg2', 'bold,italic', 'bold,italic')
call s:paint('racketRequire', 'amber1', '', 'bold', 'bold')
call s:paint('racketProvide', 'amber1', '', 'bold', 'bold')
call s:paint('racketContract', 'jade1', '')
call s:paint('racketStruct', 'jade1', '', 'bold', 'bold')
call s:paint('racketTypeAnnot', 'jade1', '', 'italic', 'italic')
highlight! link racketOperator NebulaOperator
hi link racketQuote             schemeQuote
hi link racketQuoted            schemeQuoted

" ── SQL dialect specifics (DB2, MySQL, PostgreSQL) ──────────
" These extend the base sqlKeyword groups already defined
" DB2
call s:paint('sqlDb2Statement', 'amber1', '', 'bold', 'bold')
highlight! link sqlDb2Type NebulaType
call s:paint('sqlDb2Special', 'sienna1', '')
call s:paint('sqlDb2Keyword', 'amber1', '', 'bold', 'bold')
call s:paint('sqlDb2Register', 'var0', '', 'italic', 'italic')
" MySQL
call s:paint('mysqlKeyword', 'amber1', '', 'bold', 'bold')
call s:paint('mysqlStatement', 'amber1', '', 'bold', 'bold')
highlight! link mysqlType NebulaType
highlight! link mysqlVariable NebulaVariable
highlight! link mysqlString NebulaString
highlight! link mysqlNumber NebulaConstant
call s:paint('mysqlComment', 'fg2', '', 'italic', 'italic')
highlight! link mysqlOperator NebulaOperator
call s:paint('mysqlSpecial', 'sienna1', '')
highlight! link mysqlFunction NebulaFunction
" PostgreSQL
highlight! link pgsqlKeyword sqlKeyword
highlight! link pgsqlStatement sqlStatement
highlight! link pgsqlType sqlType
highlight! link pgsqlFunction sqlFunction
highlight! link pgsqlString sqlString
highlight! link pgsqlNumber sqlNumber
highlight! link pgsqlComment sqlComment
highlight! link pgsqlOperator sqlOperator
call s:paint('plpgsqlKeyword', 'amber1', '', 'bold', 'bold')
highlight! link plpgsqlType NebulaType
highlight! link plpgsqlVariable NebulaVariable
highlight! link plpgsqlString NebulaString
highlight! link plpgsqlNumber NebulaConstant
call s:paint('plpgsqlComment', 'fg2', '', 'italic', 'italic')
highlight! link plpgsqlOperator NebulaOperator
highlight! link plpgsqlFunction NebulaFunction
call s:paint('plpgsqlException', 'rose0', '', 'bold', 'bold')

" ── Delphi / Pascal extended ─────────────────────────────────
call s:paint('delphiKeyword', 'amber1', '', 'bold', 'bold')
highlight! link delphiType NebulaType
call s:paint('delphiClass', 'jade1', '', 'bold', 'bold')
call s:paint('delphiInterface', 'teal0', '', 'bold', 'bold')
highlight! link delphiVariable NebulaVariable
call s:paint('delphiProperty', 'teal1', '')
call s:paint('delphiDirective', 'sienna1', '', 'italic', 'italic')
highlight! link delphiString NebulaString
highlight! link delphiNumber NebulaConstant
highlight! link delphiFloat NebulaConstant
highlight! link delphiOperator NebulaOperator
call s:paint('delphiComment', 'fg2', '', 'italic', 'italic')
call s:paint('delphiDocComment', 'fg2', '', 'italic', 'italic')
call s:paint('delphiException', 'rose0', '', 'bold', 'bold')
highlight! link delphiFunction NebulaFunction
hi link delphiProcedure         delphiFunction

" ── Update variable roles in typed languages ─────────────────
" C / C++ — variables distinct from types
highlight! link cVarDecl NebulaVariable
highlight! link cParameter NebulaParameter
highlight! link cppVarDecl NebulaVariable
highlight! link cppParameter NebulaParameter
call s:paint('cppAttribute', 'sienna1', '', 'italic', 'italic')

" Java — variables distinct from types
highlight! link javaVariableDef NebulaVariable
highlight! link javaParam NebulaParameter
call s:paint('javaField', 'var0', '')

" Rust — variables distinct from types
highlight! link rustLetBinding NebulaVariable
highlight! link rustPatBinding NebulaVariable
highlight! link rustFuncArg NebulaParameter

" Go — variables distinct from types
highlight! link goVar NebulaVariable
highlight! link goParamName NebulaParameter

" Python — variables distinct from types
highlight! link pythonParam NebulaParameter

" PHP — variables distinct from types
highlight! link phpMemberVar NebulaVariable

" TypeScript — explicit param and variable distinction
highlight! link typescriptParam NebulaParameter

" Lua — explicit variable and member distinction
highlight! link luaLocalVar NebulaVariable
call s:paint('luaGlobal', 'teal0', '')
call s:paint('luaDot', 'fg2', '')

" Heuristic fallback groups for sparse legacy syntax engines.
highlight! link NebulaHeuristicCall NebulaFunction
highlight! link NebulaHeuristicVar NebulaVariable
highlight! link NebulaHeuristicSymbol Delimiter
call s:paint('NebulaHeuristicKeywordGuard', 'amber1', '', 'bold', 'bold')

" ── Tree-sitter captures (Neovim) ───────────────────────────
if has("nvim")
  " LSP semantic token types, with language-specific fallback via Neovim.
  highlight! link @lsp.type.parameter NebulaParameter
  highlight! link @lsp.type.field NebulaMember
  highlight! link @lsp.type.property NebulaMember
  highlight! link @lsp.type.variable NebulaVariable
  highlight! link @lsp.type.function NebulaFunction
  highlight! link @lsp.type.method NebulaFunction
  highlight! link @lsp.type.type NebulaType
  highlight! link @lsp.type.class NebulaType
  highlight! link @lsp.type.struct NebulaType
  highlight! link @lsp.type.interface NebulaType
  highlight! link @lsp.type.typeParameter NebulaType
  highlight! link @lsp.type.decorator NebulaDecorator
  highlight! link @lsp.type.operator NebulaOperator
  highlight! link @lsp.type.enumMember NebulaConstant
  highlight! link @lsp.type.punctuation Delimiter
  highlight! link @lsp.type.delimiter Delimiter
  highlight! link @lsp.type.escapeSequence SpecialChar
  highlight! link @lsp.type.character Character
  highlight! link @attribute NebulaDecorator
  " Generic capture defaults
  highlight! link @variable NebulaVariable
  highlight! link @variable.parameter NebulaParameter
  highlight! link @variable.member NebulaMember
  highlight! link @property NebulaMember
  highlight! link @function NebulaFunction
  highlight! link @function.call NebulaFunction
  highlight! link @method NebulaFunction
  highlight! link @method.call NebulaFunction
  highlight! link @function.method NebulaFunction
  highlight! link @function.method.call NebulaFunction
  highlight! link @operator NebulaOperator
  highlight! link @escape SpecialChar
  highlight! link @string.escape SpecialChar
  highlight! link @character.special SpecialChar
  highlight! link @character Character
  call s:paint('@keyword', 'amber1', '', 'bold', 'bold')
  highlight! link @type NebulaType
  highlight! link @string NebulaString
  highlight! link @number NebulaConstant
  call s:paint('@boolean', 'olive1', '', 'bold', 'bold')
  highlight! link @type.builtin NebulaType
  highlight! link @punctuation.delimiter Delimiter
  highlight! link @punctuation.bracket Delimiter
  highlight! link @punctuation.special Delimiter

  " JavaScript and TypeScript specific overrides
  highlight! link @variable.javascript NebulaVariable
  highlight! link @variable.parameter.javascript NebulaParameter
  highlight! link @variable.member.javascript NebulaMember
  highlight! link @function.javascript NebulaFunction
  highlight! link @function.call.javascript NebulaFunction
  highlight! link @operator.javascript NebulaOperator
  highlight! link @type.javascript NebulaType
  highlight! link @type.builtin.javascript NebulaType
  highlight! link @variable.typescript NebulaVariable
  highlight! link @variable.parameter.typescript NebulaParameter
  highlight! link @variable.member.typescript NebulaMember
  highlight! link @function.typescript NebulaFunction
  highlight! link @function.call.typescript NebulaFunction
  highlight! link @operator.typescript NebulaOperator
  highlight! link @type.typescript NebulaType
  highlight! link @type.builtin.typescript NebulaType
  highlight! link @variable.tsx NebulaVariable
  highlight! link @function.tsx NebulaFunction
  highlight! link @operator.tsx NebulaOperator
  highlight! link @type.tsx NebulaType
  highlight! link @variable.jsx NebulaVariable
  highlight! link @function.jsx NebulaFunction
  highlight! link @operator.jsx NebulaOperator
  highlight! link @type.jsx NebulaType

  " C and C++ specific overrides
  highlight! link @variable.c NebulaVariable
  highlight! link @variable.parameter.c NebulaParameter
  highlight! link @property.c NebulaMember
  highlight! link @function.c NebulaFunction
  highlight! link @function.call.c NebulaFunction
  highlight! link @operator.c NebulaOperator
  highlight! link @type.c NebulaType
  highlight! link @type.builtin.c NebulaType
  highlight! link @variable.cpp NebulaVariable
  highlight! link @variable.parameter.cpp NebulaParameter
  highlight! link @variable.member.cpp NebulaMember
  highlight! link @property.cpp NebulaMember
  highlight! link @function.cpp NebulaFunction
  highlight! link @function.call.cpp NebulaFunction
  highlight! link @method.cpp NebulaFunction
  highlight! link @method.call.cpp NebulaFunction
  highlight! link @operator.cpp NebulaOperator
  highlight! link @type.cpp NebulaType
  highlight! link @type.builtin.cpp NebulaType

  " Java specific overrides
  highlight! link @variable.java NebulaVariable
  highlight! link @variable.parameter.java NebulaParameter
  highlight! link @variable.member.java NebulaMember
  highlight! link @property.java NebulaMember
  highlight! link @function.java NebulaFunction
  highlight! link @function.call.java NebulaFunction
  highlight! link @method.java NebulaFunction
  highlight! link @method.call.java NebulaFunction
  highlight! link @operator.java NebulaOperator
  highlight! link @type.java NebulaType
  highlight! link @type.builtin.java NebulaType

  " Lua specific overrides
  highlight! link @variable.lua NebulaVariable
  highlight! link @variable.parameter.lua NebulaParameter
  highlight! link @variable.member.lua NebulaMember
  highlight! link @function.lua NebulaFunction
  highlight! link @function.call.lua NebulaFunction
  highlight! link @operator.lua NebulaOperator
  highlight! link @type.lua NebulaType
  highlight! link @type.builtin.lua NebulaType
endif

function! s:define_matches() abort
  " Symbols: make punctuation visible even when language syntax is sparse.
  syntax match NebulaHeuristicSymbol display /[(){}\[\],.;]/

  " Variables: common assignment/initialization targets.
  syntax match NebulaHeuristicVar display /\<\h\w*\>\ze\s*\%([+\-*/%&|^]\)\?=[=>]\@!/

  " Function calls: generic and member-style invocations.
  syntax match NebulaHeuristicCall display /\%(\.\|->\|::\)\s*\zs\h\w*\ze\s*(/
  syntax match NebulaHeuristicCall display /\<\h\w*\>\ze\s*(/

  " Guard control-flow keywords from call-style matching.
  syntax keyword NebulaHeuristicKeywordGuard if else for while switch case return sizeof catch try throw do new delete
endfunction
