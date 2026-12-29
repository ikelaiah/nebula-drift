" ============================================================
"  nebula-drift-rosette.vim — Nebula Drift: Rosette
"  A Cosmic Vim Colour Scheme
"  by Iwan Kelaiah & Claude, in the spirit of C.S. Lewis & Dr. Seuss
" ============================================================
"
"  Inspired by the stellar nursery in Monoceros, 5,000 light-years away
"  Palette drawn from ESA/PACS imagery of NGC 2244
"
"  Installation:
"    Plugin manager (vim-plug):
"         Plug 'ikelaiah/nebula-drift'
"    Manual:
"         Copy this file to ~/.vim/colors/ (or ~\vimfiles\colors\ on Windows)
"    Then add to your .vimrc:
"         " Optional in a true-colour terminal: set termguicolors
"         colorscheme nebula-drift-rosette
"
"  Supports: SQL, Python, JS, TS, PHP, HTML, CSS, SCSS/SASS,
"            C, C++, Java, Rust, Go, Bash/Shell, PowerShell,
"            YAML, JSON, Markdown, Pascal/Delphi, Vimscript,
"            LISP, Scheme, Racket
" ============================================================

let s:style = 'auto'
let s:transparent_groups = ['Normal', 'NormalNC', 'LineNr', 'SignColumn', 'FoldColumn']
let s:flag = 'rosette_matches'
let s:match_groups = ['RosetteCall', 'RosetteAssignment', 'RosettePunctuation']
let s:require_syntax = 1

" @engine

" Validate user data before interpolating any value into :highlight.
function! s:customize(options) abort
  if type(a:options) != v:t_dict
    return
  endif
  let overrides = get(a:options, &background, {})
  if type(overrides) != v:t_dict
    return
  endif
  for [role, pair] in items(overrides)
    if has_key(s:palette, role) && type(pair) == v:t_list && len(pair) == 2
          \ && type(pair[0]) == v:t_string && pair[0] =~# '^#\x\{6}$'
          \ && type(pair[1]) == v:t_number && pair[1] >= 0 && pair[1] <= 255
      let s:palette[role] = pair
    endif
  endfor
endfunction
call s:customize(get(g:, 'nebula_drift_rosette_colors', {}))

" ============================================================
" EDITOR CHROME
" ============================================================
call s:paint('Normal', 'text', 'void')
call s:paint('NormalNC', 'muted', 'shade')
call s:paint('LineNr', 'dust', 'void')
call s:paint('CursorLine', '', 'line')
call s:paint('CursorLineNr', 'violet', 'line')
call s:paint('SignColumn', 'dust', 'void')
call s:paint('ColorColumn', '', 'line')
call s:paint('VertSplit', 'edge', 'void')
call s:paint('StatusLine', 'text', 'panel', 'bold', 'bold')
call s:paint('StatusLineNC', 'dust', 'quiet')
call s:paint('Pmenu', 'text', 'panel')
call s:paint('PmenuSel', 'bright', 'menuSelection', 'bold,underline', 'bold,underline')
call s:paint('PmenuSbar', '', 'edge')
call s:paint('PmenuThumb', '', 'purple')
call s:paint('TabLine', 'dust', 'void')
call s:paint('TabLineSel', 'bright', 'purple', 'bold', 'bold')
call s:paint('TabLineFill', '', 'shade')
call s:paint('WildMenu', 'void', 'gold')

" ============================================================
" SEARCH & SELECTION
" ============================================================
call s:paint('Visual', 'bright', 'selected')
call s:paint('VisualNOS', 'bright', 'selected')
call s:paint('Search', 'void', 'gold')
call s:paint('IncSearch', 'void', 'yellow', 'bold', 'bold')
call s:paint('MatchParen', 'void', 'yellow', 'bold,underline', 'bold,underline')

" ============================================================
" MESSAGES & PROMPTS
" ============================================================
call s:paint('ModeMsg', 'blue', '', 'bold', 'bold')
call s:paint('MoreMsg', 'teal', '')
call s:paint('Question', 'violet', '')
call s:paint('ErrorMsg', 'bright', 'error')
call s:paint('WarningMsg', 'orange', '')
call s:paint('Directory', 'blue', '')
call s:paint('Title', 'yellow', '', 'bold', 'bold')

" ============================================================
" DIFFS
" ============================================================
call s:paint('DiffAdd', 'yellow', 'added')
call s:paint('DiffChange', 'blue', 'changed')
call s:paint('DiffDelete', 'red', 'removed')
call s:paint('DiffText', 'bright', 'diff')

" ============================================================
" FOLDS & MISC
" ============================================================
call s:paint('Folded', 'violet', 'quiet')
call s:paint('FoldColumn', 'dust', 'void')
call s:paint('NonText', 'dust', '')
call s:paint('SpecialKey', 'dust', '')
call s:paint('Conceal', 'violet', '')
call s:paint('SpellBad', '', '', 'undercurl', 'underline', 'red')
call s:paint('SpellCap', '', '', 'undercurl', 'underline', 'iris')
call s:paint('SpellRare', '', '', 'undercurl', 'underline', 'violet')
call s:paint('SpellLocal', '', '', 'undercurl', 'underline', 'gold')
call s:paint('Cursor', 'void', 'bright')
call s:paint('CursorIM', 'void', 'yellow')
call s:paint('lCursor', 'void', 'gold')

" ============================================================
" SYNTAX — THE STELLAR MATTER ITSELF
" ============================================================

" Comments — muted violet against the void
call s:paint('Comment', 'comment', '', 'italic', 'none')

" Constants — golden starlight, steady and sure
call s:paint('Constant', 'gold', '')
call s:paint('String', 'yellow', '')
call s:paint('Character', 'escape', '')
call s:paint('Number', 'gold', '')
call s:paint('Boolean', 'violet', '')
call s:paint('Float', 'gold', '')

" Identifiers — the cool blue gas, calm and expansive
call s:paint('Identifier', 'blue', '')
call s:paint('Function', 'violet', '', 'bold', 'bold')

" Statements — stellar red, the hot heart of the nebula
call s:paint('Statement', 'red', '', 'bold', 'bold')
call s:paint('Conditional', 'red', '')
call s:paint('Repeat', 'red', '')
call s:paint('Label', 'orange', '')
call s:paint('Operator', 'orange', '')
call s:paint('Keyword', 'red', '', 'bold', 'bold')
call s:paint('Exception', 'red', '', 'bold', 'bold')

" Pre-processor — violet flame, mysterious and powerful
call s:paint('PreProc', 'violet', '')
call s:paint('Include', 'violet', '')
call s:paint('Define', 'violet', '')
call s:paint('Macro', 'violet', '')
call s:paint('PreCondit', 'violet', '')

" Types — nebula teal, structured and cool
call s:paint('Type', 'teal', '', 'bold', 'bold')
call s:paint('StorageClass', 'teal', '')
call s:paint('Structure', 'teal', '')
call s:paint('Typedef', 'teal', '')

" Special — teal wisps and young-star glow
call s:paint('Special', 'teal', '')
call s:paint('SpecialChar', 'escape', '', 'bold', 'bold')
call s:paint('Tag', 'gold', '')
call s:paint('Delimiter', 'punctuation', '')
call s:paint('SpecialComment', 'dust', '', 'italic', 'none')
call s:paint('Debug', 'red', '')

" Symbols — iris blue, cool and clear
call s:paint('Symbol', 'iris', '')

" Underlined & Errors
call s:paint('Underlined', 'blue', '', 'underline', 'underline')
call s:paint('Ignore', 'dust', '')
call s:paint('Error', 'bright', 'error')
call s:paint('Todo', 'void', 'gold', 'bold', 'bold')

" Tree-sitter capture links (Neovim)
if has("nvim")
  hi! link @variable Identifier
  hi! link @variable.builtin Identifier
  hi! link @variable.parameter Identifier
  hi! link @variable.member Identifier
  hi! link @parameter Identifier
  hi! link @field Identifier
  hi! link @property Identifier

  hi! link @constant Constant
  hi! link @constant.builtin Constant

  hi! link @type Type
  hi! link @type.builtin Type
  hi! link @type.definition Type

  hi! link @symbol Symbol
  hi! link @character Character
  hi! link @character.special SpecialChar
  hi! link @string.escape SpecialChar
  hi! link @escape SpecialChar

  hi! link @number Number
  hi! link @function Function
  hi! link @function.builtin Function
  hi! link @function.call Function
  hi! link @function.method Function
  hi! link @function.method.call Function
  hi! link @method Function
  hi! link @method.call Function
  hi! link @constructor Function

  hi! link @operator Operator
  hi! link @keyword.operator Operator
  hi! link @punctuation.delimiter Delimiter
  hi! link @punctuation.bracket Delimiter
  hi! link @punctuation.special Delimiter

  " LSP semantic token fallback links
  hi! link @lsp.type.variable Identifier
  hi! link @lsp.type.parameter Identifier
  hi! link @lsp.type.property Identifier
  hi! link @lsp.type.field Identifier
  hi! link @lsp.type.function Function
  hi! link @lsp.type.method Function
  hi! link @lsp.type.operator Operator
  hi! link @lsp.type.delimiter Delimiter
  hi! link @lsp.type.punctuation Delimiter
  hi! link @lsp.type.character Character
  hi! link @lsp.type.escapeSequence SpecialChar
  hi! link @lsp.type.type Type
  hi! link @lsp.type.class Type
  hi! link @lsp.type.struct Type
  hi! link @lsp.type.interface Type
  hi! link @lsp.type.enum Type

  " Language-specific semantic token groups used by some servers.
  hi! link @lsp.type.variable.cpp Identifier
  hi! link @lsp.type.function.cpp Function
  hi! link @lsp.type.method.cpp Function
  hi! link @lsp.type.operator.cpp Operator
  hi! link @lsp.type.variable.go Identifier
  hi! link @lsp.type.function.go Function
  hi! link @lsp.type.method.go Function
  hi! link @lsp.type.operator.go Operator
  hi! link @lsp.type.variable.java Identifier
  hi! link @lsp.type.function.java Function
  hi! link @lsp.type.method.java Function
  hi! link @lsp.type.operator.java Operator
  hi! link @lsp.type.variable.python Identifier
  hi! link @lsp.type.function.python Function
  hi! link @lsp.type.method.python Function
  hi! link @lsp.type.operator.python Operator
  hi! link @lsp.type.variable.javascript Identifier
  hi! link @lsp.type.function.javascript Function
  hi! link @lsp.type.method.javascript Function
  hi! link @lsp.type.operator.javascript Operator
  hi! link @lsp.type.variable.typescript Identifier
  hi! link @lsp.type.function.typescript Function
  hi! link @lsp.type.method.typescript Function
  hi! link @lsp.type.operator.typescript Operator
endif

" Vim syntax fallback links for function/operator groups that vary by plugin.
" (No-op if a group is not present in the active syntax.)
" Follow the parser's token boundaries, including escapes inside strings.
hi! link pythonEscape SpecialChar
hi! link rustEscape SpecialChar
hi! link javaScriptSpecial SpecialChar
hi! link javaScriptSpecialCharacter SpecialChar
hi! link javaScriptBraces Delimiter
hi! link javaScriptParens Delimiter
hi! link typescriptBraces Delimiter
hi! link typescriptParens Delimiter
hi! link typescriptTypeBracket Delimiter
hi! link typescriptEndColons Delimiter
hi! link typescriptObjectColon Delimiter
hi! link typescriptDotNotation Delimiter
hi! link typescriptAssign Operator
hi! link typescriptBinaryOp Operator
hi! link javaBlockStart Delimiter
hi! link javaBlockOtherStart Delimiter
hi! link jsSpecial SpecialChar
hi! link typescriptSpecial SpecialChar
hi! link goSpecialString SpecialChar
hi! link javaSpecialChar SpecialChar
hi! link phpSpecialChar SpecialChar
hi! link jsonEscape SpecialChar
hi! link luaSpecial SpecialChar
hi! link cSpecialCharacter SpecialChar
hi! link cppSpecialCharacter SpecialChar
hi! link pythonFunction Function
hi! link pythonFuncName Function
hi! link pythonLambda Function
hi! link pythonBuiltinFunction Function
hi! link javaScriptFuncName Function
hi! link javaScriptFuncCall Function
hi! link javaScriptFunction Function
hi! link jsFuncName Function
hi! link jsFuncCall Function
hi! link cFunction Function
hi! link cUserFunction Function
hi! link cCppOut Function
hi! link cppFunction Function
hi! link cppSTLfunction Function
hi! link cppUserFunction Function
hi! link cppMethod Function
hi! link cppMethodCall Function
hi! link cppMemberFunction Function
hi! link cppGlobalFunction Function
hi! link javaFuncDef Function
hi! link javaFuncCall Function
hi! link javaMethodDecl Function
hi! link javaMethodCall Function
hi! link javaMethod Function
hi! link goFunctionCall Function
hi! link goMethodCall Function
hi! link goFuncCall Function
hi! link cOperator Operator
hi! link cppOperator Operator
hi! link javaScriptOperator Operator
hi! link jsOperator Operator
hi! link typescriptOperator Operator
hi! link goOperator Operator
hi! link javaOperator Operator
hi! link javaParen Delimiter
hi! link javaParen1 Delimiter
hi! link javaParen2 Delimiter
hi! link javaParen3 Delimiter
hi! link javaParen4 Delimiter
hi! link javaBraces Delimiter
hi! link javaBrackets Delimiter
hi! link javaDot Delimiter
hi! link javaMethodRef Operator
hi! link javaLambdaDef Operator
hi! link javaLambdaFunc Function
hi! link javaIdentifier Identifier
hi! link javaField Identifier
hi! link javaMember Identifier
hi! link javaVariable Identifier
hi! link javaLocalVar Identifier

" ============================================================
" LANGUAGE-SPECIFIC EXTRAS
" ============================================================

" ------------------------------------------------------------
" Lua and INI (Vim's dosini filetype).
hi! link luaFunction Function
hi! link luaFunc Function
hi! link luaMetaMethod Function
hi! link luaStatement Statement
hi! link luaOperator Operator
hi! link luaSymbolOperator Operator
hi! link luaConstant Constant
hi! link luaTable Delimiter
hi! link luaNumber Number
hi! link luaString String
hi! link luaComment Comment
hi! link dosiniHeader Title
hi! link dosiniLabel Identifier
hi! link dosiniNumber Number
hi! link dosiniValue String
hi! link dosiniComment Comment

" SQL (DB2, MySQL, PostgreSQL)
" ------------------------------------------------------------
call s:paint('sqlKeyword', 'red', '', 'bold', 'bold')
call s:paint('sqlType', 'teal', '')
call s:paint('sqlString', 'yellow', '')
call s:paint('sqlOperator', 'orange', '')
call s:paint('sqlSpecial', 'violet', '')
call s:paint('sqlNumber', 'gold', '')
call s:paint('sqlComment', 'comment', '', 'italic', 'none')
call s:paint('sqlFunction', 'violet', '', 'bold', 'bold')
call s:paint('sqlIdentifier', 'blue', '')

" ------------------------------------------------------------
" Python
" ------------------------------------------------------------
call s:paint('pythonBuiltin', 'teal', '')
call s:paint('pythonBuiltinObj', 'teal', '')
call s:paint('pythonBuiltinFunc', 'violet', '', 'bold', 'bold')
call s:paint('pythonDecorator', 'violet', '', 'bold', 'bold')
call s:paint('pythonDecoratorName', 'violet', '')
hi! link pythonDot Delimiter
call s:paint('pythonException', 'red', '', 'bold', 'bold')
call s:paint('pythonExceptions', 'red', '')
call s:paint('pythonImport', 'violet', '')
call s:paint('pythonRun', 'comment', '')
call s:paint('pythonOperator', 'orange', '')
call s:paint('pythonSelf', 'iris', '', 'italic', 'none')
call s:paint('pythonStatement', 'red', '', 'bold', 'bold')
call s:paint('pythonString', 'yellow', '')
call s:paint('pythonTripleQuotes', 'gold', '')
call s:paint('pythonDocstring', 'doc', '', 'italic', 'none')
call s:paint('pythonNumber', 'gold', '')
call s:paint('pythonBoolean', 'violet', '')
call s:paint('pythonNone', 'violet', '')

" ------------------------------------------------------------
" JavaScript / TypeScript
" ------------------------------------------------------------
call s:paint('javaScript', 'text', '')
call s:paint('javaScriptNumber', 'gold', '')
call s:paint('javaScriptNull', 'violet', '')
call s:paint('javaScriptBoolean', 'violet', '')
call s:paint('javaScriptRegexpString', 'teal', '')
call s:paint('jsFunction', 'red', '', 'bold', 'bold')
call s:paint('jsFuncName', 'violet', '', 'bold', 'bold')
call s:paint('jsArrowFunction', 'red', '')
call s:paint('jsFuncCall', 'violet', '')
call s:paint('jsThis', 'iris', '', 'italic', 'none')
call s:paint('jsSuper', 'iris', '')
call s:paint('jsReturn', 'red', '', 'bold', 'bold')
call s:paint('jsImport', 'violet', '')
call s:paint('jsExport', 'violet', '')
call s:paint('jsFrom', 'violet', '')
call s:paint('jsModuleKeyword', 'violet', '')
call s:paint('jsClassKeyword', 'red', '', 'bold', 'bold')
call s:paint('jsClassDefinition', 'teal', '', 'bold', 'bold')
hi! link jsTemplateBraces Delimiter
call s:paint('jsTemplateString', 'yellow', '')
call s:paint('jsObjectKey', 'blue', '')
call s:paint('jsObjectValue', 'text', '')
call s:paint('jsDestructuringBlock', 'blue', '')
call s:paint('jsSpreadOperator', 'orange', '')
call s:paint('tsxTagName', 'red', '')
call s:paint('tsxComponentName', 'teal', '')
call s:paint('typescriptKeyword', 'red', '', 'bold', 'bold')
call s:paint('typescriptType', 'teal', '')
call s:paint('typescriptDecorator', 'violet', '')

" ------------------------------------------------------------
" PHP
" ------------------------------------------------------------
" Variables — flame orange, unmistakably distinct from all else
" Covering all known group names across php.vim plugin variants:
call s:paint('phpVarSelector', 'blue', '', 'bold', 'bold')
call s:paint('phpVar', 'blue', '', 'bold', 'bold')
call s:paint('phpVariableSelector', 'blue', '', 'bold', 'bold')
call s:paint('phpVariable', 'blue', '', 'bold', 'bold')
call s:paint('phpSuperGlobal', 'iris', '', 'bold', 'bold')
call s:paint('phpSuperGlobalArray', 'iris', '', 'bold', 'bold')
call s:paint('phpSuperGlobalValue', 'iris', '', 'bold', 'bold')
call s:paint('phpThis', 'iris', '', 'bold,italic', 'bold,')
" Member/object access
call s:paint('phpMemberSelector', 'text', '')
call s:paint('phpObjectOperator', 'orange', '')
call s:paint('phpNullCoalescing', 'orange', '')
hi! link phpParent Delimiter
call s:paint('phpStaticOperator', 'orange', '')
" Values
call s:paint('phpNullValue', 'violet', '')
call s:paint('phpBoolean', 'violet', '')
call s:paint('phpNumber', 'gold', '')
call s:paint('phpFloat', 'gold', '')
call s:paint('phpStringSingle', 'yellow', '')
call s:paint('phpStringDouble', 'yellow', '')
call s:paint('phpStringDelimiter', 'gold', '')
call s:paint('phpBacktick', 'teal', '')
call s:paint('phpHereDoc', 'yellow', '')
call s:paint('phpNowDoc', 'yellow', '')
" Functions, classes, types
call s:paint('phpFunctions', 'violet', '', 'bold', 'bold')
call s:paint('phpMethods', 'violet', '', 'bold', 'bold')
call s:paint('phpClasses', 'teal', '', 'bold', 'bold')
call s:paint('phpKeyword', 'red', '', 'bold', 'bold')
call s:paint('phpType', 'teal', '')
call s:paint('phpCast', 'violet', '')
call s:paint('phpOperator', 'orange', '')
call s:paint('phpFatArrow', 'orange', '', 'bold', 'bold')
call s:paint('phpAssignByRef', 'orange', '')
" Namespaces
call s:paint('phpDefine', 'violet', '')
call s:paint('phpUseNamespaceSeparator', 'text', '')
call s:paint('phpNamespaceSeparator', 'text', '')
call s:paint('phpUseClass', 'teal', '')
" Docblocks
call s:paint('phpDocTags', 'iris', '', 'italic', 'none')
call s:paint('phpDocParam', 'blue', '', 'italic', 'none')
call s:paint('phpDocIdentifier', 'blue', '', 'italic', 'none')

" ------------------------------------------------------------
" C / C++
" ------------------------------------------------------------
" Types — nebula teal, clearly distinct from blue identifiers
call s:paint('cType', 'teal', '', 'bold', 'bold')
call s:paint('cStorageClass', 'teal', '', 'bold', 'bold')
call s:paint('cConditional', 'red', '')
call s:paint('cRepeat', 'red', '')
call s:paint('cOperator', 'orange', '')
call s:paint('cStructure', 'teal', '', 'bold', 'bold')
call s:paint('cLabel', 'orange', '')
" C++ — types teal, modifiers violet, keywords red
call s:paint('cppType', 'teal', '', 'bold', 'bold')
call s:paint('cppStorageClass', 'teal', '', 'bold', 'bold')
call s:paint('cppModifier', 'violet', '')
call s:paint('cppAccess', 'red', '', 'bold', 'bold')
call s:paint('cppStatement', 'red', '', 'bold', 'bold')
call s:paint('cppStructure', 'teal', '', 'bold', 'bold')
call s:paint('cppExceptions', 'red', '')
call s:paint('cppOperator', 'orange', '')
call s:paint('cppCast', 'violet', '')
call s:paint('cppBoolean', 'violet', '')
call s:paint('cppRawStringDelimiter', 'gold', '')
call s:paint('cppNumber', 'gold', '')
" Preprocessor
call s:paint('cPreCondit', 'violet', '')
call s:paint('cDefine', 'violet', '')
call s:paint('cInclude', 'violet', '')
call s:paint('cIncluded', 'yellow', '')

" ------------------------------------------------------------
" Java
" ------------------------------------------------------------
call s:paint('javaType', 'teal', '', 'bold', 'bold')
call s:paint('javaTypedef', 'teal', '')
call s:paint('javaClassDecl', 'red', '', 'bold', 'bold')
call s:paint('javaScopeDecl', 'red', '', 'bold', 'bold')
call s:paint('javaStorageClass', 'teal', '')
call s:paint('javaBoolean', 'violet', '')
call s:paint('javaConstant', 'gold', '')
call s:paint('javaAnnotation', 'violet', '', 'bold', 'bold')
call s:paint('javaDocComment', 'doc', '', 'italic', 'none')
call s:paint('javaDocTags', 'iris', '', 'italic', 'none')
call s:paint('javaDocParam', 'blue', '', 'italic', 'none')
call s:paint('javaLangObject', 'teal', '')
call s:paint('javaOperator', 'orange', '')
call s:paint('javaExceptions', 'red', '')
call s:paint('javaStatement', 'red', '', 'bold', 'bold')

" ------------------------------------------------------------
" Rust
" ------------------------------------------------------------
call s:paint('rustKeyword', 'red', '', 'bold', 'bold')
call s:paint('rustModifier', 'violet', '')
call s:paint('rustStorage', 'teal', '')
call s:paint('rustStructure', 'teal', '', 'bold', 'bold')
call s:paint('rustType', 'teal', '', 'bold', 'bold')
call s:paint('rustTrait', 'teal', '', 'bold', 'bold')
call s:paint('rustEnum', 'teal', '')
call s:paint('rustEnumVariant', 'orange', '')
call s:paint('rustMacro', 'violet', '', 'bold', 'bold')
call s:paint('rustMacroVariable', 'blue', '')
call s:paint('rustLifetime', 'orange', '', 'italic', 'none')
call s:paint('rustLabel', 'orange', '')
call s:paint('rustSelf', 'iris', '', 'italic', 'none')
call s:paint('rustFuncName', 'violet', '', 'bold', 'bold')
call s:paint('rustSigil', 'iris', '')
call s:paint('rustOperator', 'orange', '')
call s:paint('rustArrowCharacter', 'orange', '')
call s:paint('rustFatArrowCharacter', 'orange', '')
call s:paint('rustString', 'yellow', '')
call s:paint('rustStringDelimiter', 'gold', '')
call s:paint('rustNumber', 'gold', '')
call s:paint('rustBoolean', 'violet', '')
call s:paint('rustAttribute', 'violet', '')
call s:paint('rustDerive', 'violet', '', 'italic', 'none')
call s:paint('rustCommentLine', 'comment', '', 'italic', 'none')
call s:paint('rustCommentLineDoc', 'doc', '', 'italic', 'none')

" ------------------------------------------------------------
" Go
" ------------------------------------------------------------
call s:paint('goKeyword', 'red', '', 'bold', 'bold')
call s:paint('goDeclaration', 'red', '', 'bold', 'bold')
call s:paint('goStatement', 'red', '')
call s:paint('goDeclType', 'teal', '', 'bold', 'bold')
call s:paint('goType', 'teal', '')
call s:paint('goBuiltins', 'violet', '', 'bold', 'bold')
call s:paint('goBuiltinVariable', 'blue', '')
call s:paint('goBoolean', 'violet', '')
call s:paint('goConst', 'gold', '')
call s:paint('goVar', 'blue', '')
call s:paint('goField', 'blue', '')
call s:paint('goFunction', 'violet', '', 'bold', 'bold')
call s:paint('goMethod', 'violet', '', 'bold', 'bold')
call s:paint('goPackage', 'violet', '')
call s:paint('goImport', 'violet', '')
call s:paint('goOperator', 'orange', '')
call s:paint('goSignedInts', 'teal', '')
call s:paint('goUnsignedInts', 'teal', '')
call s:paint('goFloats', 'teal', '')
call s:paint('goComplexes', 'teal', '')
call s:paint('goFormatSpecifier', 'teal', '')
call s:paint('goVarArgs', 'orange', '')
call s:paint('goReceiverType', 'teal', '', 'italic', 'none')
hi! link goEscapeC SpecialChar

" ------------------------------------------------------------
" Pascal / Delphi
" ------------------------------------------------------------
call s:paint('pascalKeyword', 'red', '', 'bold', 'bold')
call s:paint('pascalString', 'yellow', '')
call s:paint('pascalNumber', 'gold', '')
call s:paint('pascalFloat', 'gold', '')
call s:paint('pascalType', 'teal', '', 'bold', 'bold')
call s:paint('pascalBoolean', 'violet', '')
call s:paint('pascalOperator', 'orange', '')
call s:paint('pascalLabel', 'orange', '')
call s:paint('pascalFunction', 'violet', '', 'bold', 'bold')
call s:paint('pascalProcedure', 'violet', '', 'bold', 'bold')
call s:paint('pascalIdentifier', 'blue', '')
call s:paint('pascalSymbol', 'iris', '')
call s:paint('pascalPreProc', 'violet', '')
call s:paint('pascalTodo', 'void', 'gold', 'bold', 'bold')

" ------------------------------------------------------------
" JSON
" ------------------------------------------------------------
call s:paint('jsonKeyword', 'blue', '')
call s:paint('jsonString', 'yellow', '')
call s:paint('jsonBoolean', 'violet', '')
call s:paint('jsonNull', 'violet', '')
call s:paint('jsonNumber', 'gold', '')
hi! link jsonBraces Delimiter
hi! link jsonBrackets Delimiter
hi! link jsonComma Delimiter
call s:paint('jsonQuote', 'doc', '')
hi! link jsonNoise Delimiter

" ------------------------------------------------------------
" YAML
" ------------------------------------------------------------
call s:paint('yamlKey', 'blue', '', 'bold', 'bold')
call s:paint('yamlAnchor', 'violet', '')
call s:paint('yamlAlias', 'teal', '')
call s:paint('yamlDocumentStart', 'red', '', 'bold', 'bold')
call s:paint('yamlDocumentEnd', 'red', '', 'bold', 'bold')
call s:paint('yamlBlockCollectionItemStart', 'orange', '')
call s:paint('yamlFlowIndicator', 'text', '')
call s:paint('yamlBool', 'violet', '')
call s:paint('yamlNull', 'violet', '')
call s:paint('yamlInteger', 'gold', '')
call s:paint('yamlFloat', 'gold', '')
call s:paint('yamlString', 'yellow', '')
call s:paint('yamlPlainScalar', 'text', '')
call s:paint('yamlComment', 'comment', '', 'italic', 'none')
call s:paint('yamlTag', 'orange', '')

" ------------------------------------------------------------
" Markdown
" ------------------------------------------------------------
call s:paint('markdownH1', 'bright', '', 'bold', 'bold')
call s:paint('markdownH2', 'yellow', '', 'bold', 'bold')
call s:paint('markdownH3', 'gold', '', 'bold', 'bold')
call s:paint('markdownH4', 'orange', '', 'bold', 'bold')
call s:paint('markdownH5', 'red', '')
call s:paint('markdownH6', 'violet', '')
call s:paint('markdownHeadingDelimiter', 'red', '', 'bold', 'bold')
call s:paint('markdownBold', 'bright', '', 'bold', 'bold')
call s:paint('markdownItalic', 'yellow', '', 'italic', 'none')
call s:paint('markdownBoldItalic', 'bright', '', 'bold,italic', 'bold,')
call s:paint('markdownCode', 'teal', 'line')
call s:paint('markdownCodeBlock', 'teal', '')
call s:paint('markdownCodeDelimiter', 'gold', '')
call s:paint('markdownBlockquote', 'doc', '', 'italic', 'none')
call s:paint('markdownListMarker', 'red', '', 'bold', 'bold')
call s:paint('markdownOrderedListMarker', 'orange', '', 'bold', 'bold')
call s:paint('markdownRule', 'dust', '')
call s:paint('markdownLinkText', 'blue', '', 'underline', 'underline')
hi! link markdownLinkDelimiter Delimiter
call s:paint('markdownUrl', 'iris', '', 'underline', 'underline')
call s:paint('markdownUrlTitle', 'yellow', '')
call s:paint('markdownIdDeclaration', 'violet', '')
call s:paint('markdownId', 'gold', '')
call s:paint('markdownAutomaticLink', 'iris', '', 'underline', 'underline')

" ------------------------------------------------------------
" BASH / Shell
" ------------------------------------------------------------
call s:paint('bashStatement', 'red', '', 'bold', 'bold')
call s:paint('shStatement', 'red', '', 'bold', 'bold')
call s:paint('shCommandSub', 'teal', '')
call s:paint('shDeref', 'blue', '')
call s:paint('shVariable', 'blue', '')
call s:paint('shVarAssign', 'blue', '')
call s:paint('shSpecialVar', 'blue', '', 'bold', 'bold')
call s:paint('shOperator', 'orange', '')
call s:paint('shOption', 'text', '')
call s:paint('shPipe', 'red', '')
call s:paint('shCtrlSeq', 'orange', '')
call s:paint('shRange', 'gold', '')
call s:paint('shTestOpr', 'orange', '')
call s:paint('shCmdSubRegion', 'teal', '')
call s:paint('shFunctionKey', 'red', '', 'bold', 'bold')
call s:paint('shFunction', 'violet', '', 'bold', 'bold')
call s:paint('shHereDoc', 'yellow', '')
call s:paint('shQuote', 'yellow', '')
call s:paint('shDoubleQuote', 'yellow', '')
call s:paint('shSingleQuote', 'yellow', '')
call s:paint('shComment', 'comment', '', 'italic', 'none')

" ------------------------------------------------------------
" PowerShell
" ------------------------------------------------------------
call s:paint('ps1Keyword', 'red', '', 'bold', 'bold')
call s:paint('ps1Function', 'violet', '', 'bold', 'bold')
call s:paint('ps1Variable', 'blue', '')
call s:paint('ps1Boolean', 'violet', '')
call s:paint('ps1Number', 'gold', '')
call s:paint('ps1String', 'yellow', '')
call s:paint('ps1Type', 'teal', '', 'bold', 'bold')
call s:paint('ps1CmdletBinding', 'violet', '')
call s:paint('ps1Comment', 'comment', '', 'italic', 'none')
call s:paint('ps1CommentDoc', 'doc', '', 'italic', 'none')
call s:paint('ps1Operator', 'orange', '')
call s:paint('ps1BuiltIn', 'teal', '')
call s:paint('ps1Cmdlet', 'violet', '')
call s:paint('ps1Constant', 'gold', '')
hi! link ps1Escape SpecialChar

" ------------------------------------------------------------
" LISP (Common Lisp, Emacs Lisp)
" ------------------------------------------------------------
call s:paint('lispKey', 'red', '', 'bold', 'bold')
call s:paint('lispFunc', 'violet', '', 'bold', 'bold')
call s:paint('lispVar', 'blue', '')
call s:paint('lispDecl', 'red', '', 'bold', 'bold')
call s:paint('lispSymbol', 'iris', '')
call s:paint('lispAtom', 'gold', '')
call s:paint('lispString', 'yellow', '')
call s:paint('lispNumber', 'gold', '')
call s:paint('lispSpecial', 'violet', '')
hi! link lispBracket Delimiter
call s:paint('lispList', 'text', '')
call s:paint('lispBarSymbol', 'iris', '')
call s:paint('lispComment', 'comment', '', 'italic', 'none')
call s:paint('lispCommentString', 'doc', '', 'italic', 'none')

" ------------------------------------------------------------
" Scheme (Racket, Guile, R7RS)
" ------------------------------------------------------------
call s:paint('schemeKeyword', 'red', '', 'bold', 'bold')
call s:paint('schemeSyntax', 'violet', '', 'bold', 'bold')
call s:paint('schemeFunc', 'violet', '', 'bold', 'bold')
call s:paint('schemeBoolean', 'violet', '')
call s:paint('schemeNumber', 'gold', '')
call s:paint('schemeString', 'yellow', '')
hi! link schemeCharacter Character
call s:paint('schemeSymbol', 'iris', '')
call s:paint('schemeVector', 'teal', '')
hi! link schemeParen Delimiter
call s:paint('schemeComment', 'comment', '', 'italic', 'none')
call s:paint('racketKeyword', 'red', '', 'bold', 'bold')
call s:paint('racketSyntax', 'violet', '')
call s:paint('racketFunc', 'violet', '', 'bold', 'bold')

" ------------------------------------------------------------
" Vim script
" ------------------------------------------------------------
call s:paint('vimCommand', 'red', '', 'bold', 'bold')
call s:paint('vimVar', 'blue', '')
call s:paint('vimString', 'yellow', '')
call s:paint('vimOption', 'iris', '')
call s:paint('vimAutoCmd', 'violet', '')
call s:paint('vimFunction', 'violet', '', 'bold', 'bold')
call s:paint('vimUserFunc', 'violet', '')
call s:paint('vimHighlight', 'teal', '')
call s:paint('vimGroup', 'iris', '')
call s:paint('vimHiGroup', 'iris', '')
call s:paint('vimSet', 'orange', '')
call s:paint('vimSetEqual', 'orange', '')
call s:paint('vimCommentTitle', 'doc', '', 'italic,bold', 'bold')
call s:paint('vimContinue', 'comment', '')

" ------------------------------------------------------------
" HTML / HTML5
" ------------------------------------------------------------
call s:paint('htmlTag', 'dust', '')
call s:paint('htmlEndTag', 'dust', '')
call s:paint('htmlTagName', 'red', '', 'bold', 'bold')
call s:paint('htmlSpecialTagName', 'red', '', 'bold', 'bold')
call s:paint('htmlArg', 'blue', '')
call s:paint('htmlString', 'yellow', '')
call s:paint('htmlValue', 'yellow', '')
call s:paint('htmlTitle', 'bright', '', 'bold', 'bold')
call s:paint('htmlH1', 'bright', '', 'bold', 'bold')
call s:paint('htmlH2', 'yellow', '', 'bold', 'bold')
call s:paint('htmlH3', 'gold', '', 'bold', 'bold')
call s:paint('htmlH4', 'orange', '')
call s:paint('htmlH5', 'red', '')
call s:paint('htmlH6', 'violet', '')
call s:paint('htmlLink', 'iris', '', 'underline', 'underline')
call s:paint('htmlBold', 'bright', '', 'bold', 'bold')
call s:paint('htmlItalic', 'yellow', '', 'italic', 'none')
call s:paint('htmlBoldItalic', 'bright', '', 'bold,italic', 'bold,')
call s:paint('htmlComment', 'comment', '', 'italic', 'none')
call s:paint('htmlCommentPart', 'comment', '', 'italic', 'none')
hi! link htmlSpecialChar SpecialChar
call s:paint('htmlEvent', 'violet', '')
call s:paint('htmlCSSStyleComment', 'comment', '', 'italic', 'none')
call s:paint('htmlScriptTag', 'dust', '')
call s:paint('htmlPreStmt', 'violet', '')
call s:paint('htmlPreAttr', 'blue', '')
call s:paint('htmlPreError', 'red', '')

" ------------------------------------------------------------
" CSS / SCSS / SASS
" ------------------------------------------------------------
call s:paint('cssTagName', 'red', '', 'bold', 'bold')
call s:paint('cssClassName', 'yellow', '', 'bold', 'bold')
call s:paint('cssClassNameDot', 'gold', '')
call s:paint('cssIdentifier', 'yellow', '')
call s:paint('cssIdChar', 'orange', '')
call s:paint('cssPseudoClassId', 'violet', '')
call s:paint('cssPseudoClassFn', 'violet', '')
call s:paint('cssPseudoClass', 'violet', '')
call s:paint('cssAtRule', 'red', '', 'bold', 'bold')
call s:paint('cssAtKeyword', 'red', '', 'bold', 'bold')
call s:paint('cssMediaType', 'teal', '')
call s:paint('cssProperty', 'blue', '')
call s:paint('cssValueLength', 'gold', '')
call s:paint('cssValueNumber', 'gold', '')
call s:paint('cssValueAngle', 'gold', '')
call s:paint('cssValueTime', 'gold', '')
call s:paint('cssValueFrequency', 'gold', '')
call s:paint('cssValueInteger', 'gold', '')
call s:paint('cssColor', 'teal', '')
call s:paint('cssColorProp', 'teal', '')
call s:paint('cssStringQ', 'yellow', '')
call s:paint('cssStringQQ', 'yellow', '')
call s:paint('cssURL', 'iris', '', 'underline', 'underline')
call s:paint('cssImportant', 'red', '', 'bold', 'bold')
hi! link cssBraces Delimiter
hi! link cssBracket Delimiter
call s:paint('cssUnitDecorators', 'orange', '')
call s:paint('cssFunctionName', 'violet', '')
hi! link cssFunctionComma Delimiter
call s:paint('cssComment', 'comment', '', 'italic', 'none')
call s:paint('cssVendor', 'violet', '')
call s:paint('cssDefinition', 'blue', '')
hi! link cssNoise Delimiter
call s:paint('cssSelectorOp', 'orange', '')
call s:paint('cssSelectorOp2', 'orange', '')
call s:paint('cssAnimationProp', 'blue', '')
call s:paint('cssTransitionProp', 'blue', '')
" SCSS extras
call s:paint('scssVariable', 'blue', '')
call s:paint('scssVariableAssignment', 'text', '')
call s:paint('scssMixinName', 'violet', '', 'bold', 'bold')
call s:paint('scssInclude', 'violet', '')
call s:paint('scssExtend', 'violet', '')
call s:paint('scssReturn', 'red', '')
call s:paint('scssDefault', 'violet', '')
call s:paint('scssNestedProperty', 'blue', '')
call s:paint('scssComment', 'comment', '', 'italic', 'none')

" ============================================================
" GIT / SIGNS (GitGutter, Signify etc.)
" ============================================================
call s:paint('GitGutterAdd', 'teal', '')
call s:paint('GitGutterChange', 'gold', '')
call s:paint('GitGutterDelete', 'red', '')
call s:paint('SignifySignAdd', 'teal', '')
call s:paint('SignifySignChange', 'gold', '')
call s:paint('SignifySignDelete', 'red', '')

" @plugins
hi! link GitGutterChangeDelete GitGutterChange
hi! link SignifySignChangeDelete SignifySignChange
hi! link SignifySignDeleteFirstLine SignifySignDelete
hi! link NERDTreeDir Directory
hi! link NERDTreeDirSlash LineNr
hi! link NERDTreeExecFile Function
hi! link NERDTreeFile Normal
hi! link NERDTreeOpenable Identifier
hi! link NERDTreeClosable Identifier

" Fugitive status sections, headings and file modifiers.
hi! link fugitiveHash Identifier
hi! link fugitiveHeader Title
hi! link fugitiveSymbolicRef Function
hi! link fugitiveCount Number

" Keep paths at normal text contrast, using colour on their status markers.
hi! link fugitiveStagedSection Normal
hi! link fugitiveUnstagedSection Normal
hi! link fugitiveUntrackedSection Normal

" CoC diagnostics, completion and floating windows in Vim and Neovim.
call s:paint('CocErrorSign', 'red', '', 'bold', 'bold')
call s:paint('CocWarningSign', 'orange', '', 'bold', 'bold')
call s:paint('CocInfoSign', 'blue', '')
call s:paint('CocHintSign', 'teal', '')
call s:paint('CocErrorHighlight', '', '', 'undercurl', 'underline', 'red')
call s:paint('CocWarningHighlight', '', '', 'undercurl', 'underline', 'orange')
call s:paint('CocInfoHighlight', '', '', 'undercurl', 'underline', 'blue')
call s:paint('CocHintHighlight', '', '', 'undercurl', 'underline', 'teal')
hi! link CocMenuSel PmenuSel
hi! link CocFloating Pmenu

call s:paint('CocSelectedText', '', '', 'bold,underline', 'bold,underline')

call s:paint('CocPumDetail', 'doc', '')

" fzf's Vim adapter reads these groups through g:fzf_colors.
call s:paint('fzf1', 'gold', 'panel', 'bold', 'bold')
call s:paint('fzf2', 'blue', 'panel')
call s:paint('fzf3', 'doc', 'panel')

" Indentation and symbol references. Preserve syntax foregrounds.
call s:paint('IndentGuidesOdd', '', 'line')
call s:paint('IndentGuidesEven', '', 'edge')
call s:paint('IlluminatedWordText', '', '', 'underline', 'underline', 'violet')
call s:paint('IlluminatedWordRead', '', '', 'underline', 'underline', 'blue')
call s:paint('IlluminatedWordWrite', '', '', 'bold,underline', 'bold,underline', 'orange')
hi! link illuminatedWord IlluminatedWordText
hi! link illuminatedCurWord IlluminatedWordWrite

" Neovim UI and optional plugin groups. No plugin is loaded by the theme.
if has('nvim')
  call s:paint('NormalFloat', 'text', 'panel')
  call s:paint('FloatBorder', 'doc', 'panel')
  call s:paint('FloatTitle', 'blue', 'panel', 'bold', 'bold')
  call s:paint('FloatFooter', 'doc', 'panel')
  call s:paint('PmenuKind', 'violet', 'panel')
  call s:paint('PmenuExtra', 'doc', 'panel')
  call s:paint('PmenuMatch', 'gold', 'panel', 'bold', 'bold')
  call s:paint('PmenuMatchSel', 'bright', 'menuSelection', 'bold,underline', 'bold,underline')
  call s:paint('RosetteAccent', 'blue', '')
  call s:paint('RosetteHint', 'teal', '')
  call s:paint('RosetteMuted', 'dust', '')
  call s:paint('RosetteFocus', 'orange', '')
  call s:paint('DiagnosticError', 'red', '')
  call s:paint('DiagnosticWarn', 'orange', '')
  call s:paint('DiagnosticInfo', 'blue', '')
  call s:paint('DiagnosticHint', 'teal', '')
  call s:paint('DiagnosticOk', 'teal', '')
  call s:paint('GitSignsAdd', 'teal', '')
  call s:paint('GitSignsChange', 'gold', '')
  call s:paint('GitSignsDelete', 'red', '')
  call s:paint('DiagnosticUnderlineError', '', '', 'undercurl', 'underline', 'red')
  call s:paint('DiagnosticUnderlineWarn', '', '', 'undercurl', 'underline', 'orange')
  call s:paint('DiagnosticUnderlineInfo', '', '', 'undercurl', 'underline', 'blue')
  call s:paint('DiagnosticUnderlineHint', '', '', 'undercurl', 'underline', 'teal')
  call s:paint('DiagnosticUnderlineOk', '', '', 'undercurl', 'underline', 'teal')
  hi! link MiniDiffSignAdd GitSignsAdd
  hi! link MiniDiffSignChange GitSignsChange
  hi! link MiniDiffSignDelete GitSignsDelete
  let s:kind_function = 'Function'
  let s:kind_variable = 'Identifier'
  let s:kind_type = 'Type'
  " @links
  hi! link TelescopePromptBorder TelescopeBorder
  hi! link TelescopeResultsBorder TelescopeBorder
  hi! link TelescopePreviewBorder TelescopeBorder
  hi! link NeoTreeRootName NeoTreeRootFolder
  hi! link NeoTreeFileNameOpened Function
  hi! link NvimTreeSymlink NvimTreeSymbolicLink
  hi! link NvimTreeGitRenamed RosetteHint
  hi! link NvimTreeGitStaged GitSignsAdd
  hi! link NvimTreeGitMerge DiagnosticError
  for s:state in ['Dirty', 'New', 'Deleted', 'Ignored', 'Merge', 'Renamed', 'Staged']
    execute 'hi! link NvimTreeGit' . s:state . 'Icon NvimTreeGit' . s:state
  endfor
  call s:paint('MiniStatuslineModeNormal', 'void', 'blue', 'bold', 'bold')
  call s:paint('MiniStatuslineModeInsert', 'void', 'teal', 'bold', 'bold')
  call s:paint('MiniStatuslineModeVisual', 'void', 'violet', 'bold', 'bold')
  call s:paint('MiniStatuslineModeReplace', 'void', 'red', 'bold', 'bold')
  call s:paint('MiniStatuslineModeCommand', 'void', 'gold', 'bold', 'bold')
  " Match spans must inherit the host row, including its selection colour.
  call s:paint('RosetteMatch', 'gold', '', 'bold,underline', 'bold,underline')
  call s:paint('RosetteLabel', 'text', '')
  call s:paint('RosetteDetail', 'doc', '')
  call s:paint('WinSeparator', 'dust', '')
  hi! link TelescopeNormal NormalFloat
  hi! link TelescopeBorder FloatBorder
  hi! link TelescopePromptPrefix RosetteFocus
  hi! link TelescopeMatching RosetteMatch
  hi! link TelescopeSelection PmenuSel
  hi! link TelescopeResultsComment RosetteDetail
  hi! link GitSignsTopdelete GitSignsDelete
  hi! link GitSignsChangedelete GitSignsChange
  hi! link GitSignsUntracked GitSignsAdd
  hi! link NvimTreeGitFileIgnoredHL RosetteMuted
  hi! link NeoTreeGitRenamed RosetteHint
  hi! link WhichKey RosetteAccent
  hi! link WhichKeyGroup Function
  hi! link WhichKeyDesc NormalFloat
  hi! link WhichKeySeparator RosetteMuted
  hi! link WhichKeyValue String
  hi! link WhichKeyIcon RosetteHint
  hi! link CmpItemAbbr RosetteLabel
  hi! link CmpItemAbbrMatch RosetteMatch
  hi! link CmpItemAbbrMatchFuzzy RosetteMatch
  hi! link CmpItemAbbrDeprecated RosetteMuted
  hi! link CmpItemKind PreProc
  hi! link CmpItemMenu RosetteDetail
  hi! link BlinkCmpLabel RosetteLabel
  hi! link BlinkCmpLabelMatch RosetteMatch
  hi! link BlinkCmpKind PreProc
  hi! link NeoTreeNormal Normal
  hi! link NeoTreeNormalNC NormalNC
  hi! link NeoTreeCursorLine Visual
  hi! link NeoTreeRootFolder Function
  hi! link NeoTreeDirectoryIcon RosetteAccent
  hi! link NeoTreeIndentMarker RosetteMuted
  hi! link NeoTreeGitAdded GitSignsAdd
  hi! link NeoTreeGitModified GitSignsChange
  hi! link NeoTreeGitDeleted GitSignsDelete
  hi! link NeoTreeGitIgnored RosetteMuted
  hi! link NeoTreeGitUntracked RosetteHint
  hi! link NeoTreeGitConflict DiagnosticError
  hi! link NeoTreeSymbolicLink RosetteHint
  hi! link NeoTreeWinSeparator WinSeparator
  hi! link NvimTreeNormal Normal
  hi! link NvimTreeNormalNC NormalNC
  hi! link NvimTreeCursorLine Visual
  hi! link NvimTreeRootFolder Function
  hi! link NvimTreeFolderIcon RosetteAccent
  hi! link NvimTreeOpenedFolderName Function
  hi! link NvimTreeIndentMarker RosetteMuted
  hi! link NvimTreeGitNew GitSignsAdd
  hi! link NvimTreeGitDirty GitSignsChange
  hi! link NvimTreeGitDeleted GitSignsDelete
  hi! link NvimTreeGitIgnored RosetteMuted
  hi! link NvimTreeGitUntracked RosetteHint
  hi! link NvimTreeGitConflict DiagnosticError
  hi! link NvimTreeSymbolicLink RosetteHint
  hi! link NvimTreeWinSeparator WinSeparator
  hi! link DiagnosticSignError DiagnosticError
  hi! link DiagnosticFloatingError DiagnosticError
  hi! link DiagnosticVirtualTextError DiagnosticError
  hi! link DiagnosticVirtualLinesError DiagnosticError
  hi! link DiagnosticSignWarn DiagnosticWarn
  hi! link DiagnosticFloatingWarn DiagnosticWarn
  hi! link DiagnosticVirtualTextWarn DiagnosticWarn
  hi! link DiagnosticVirtualLinesWarn DiagnosticWarn
  hi! link DiagnosticSignInfo DiagnosticInfo
  hi! link DiagnosticFloatingInfo DiagnosticInfo
  hi! link DiagnosticVirtualTextInfo DiagnosticInfo
  hi! link DiagnosticVirtualLinesInfo DiagnosticInfo
  hi! link DiagnosticSignHint DiagnosticHint
  hi! link DiagnosticFloatingHint DiagnosticHint
  hi! link DiagnosticVirtualTextHint DiagnosticHint
  hi! link DiagnosticVirtualLinesHint DiagnosticHint
  hi! link DiagnosticSignOk DiagnosticOk
  hi! link DiagnosticFloatingOk DiagnosticOk
  hi! link DiagnosticVirtualTextOk DiagnosticOk
  hi! link DiagnosticVirtualLinesOk DiagnosticOk
endif

" Optional legacy syntax fallback. Keep native keyword, string and comment rules.
hi! link RosetteCall Function
hi! link RosetteAssignment Identifier
hi! link RosettePunctuation Delimiter

function! s:define_matches() abort
  syntax match RosettePunctuation display /[(){}\[\],.;]/
  syntax match RosetteAssignment display /\<\h\w*\>\ze\s*\%([+\-*\/%&|^]\)\?=[=>]\@!/
  syntax match RosetteCall display containedin=typescriptIdentifierName,typescriptProp /\<\%(\%(if\|for\|while\|switch\|return\|sizeof\|catch\|throw\|new\|delete\|typeof\|function\)\>\)\@!\h\w*\ze\s*(/
endfunction
