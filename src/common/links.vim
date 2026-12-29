" Shared completion, status, navigation and diff links.
hi! link MiniDiffOverAdd DiffAdd
hi! link MiniDiffOverChange DiffText
hi! link MiniDiffOverDelete DiffDelete
hi! link MiniStatuslineModeOther IncSearch
hi! link MiniStatuslineFilename StatusLine
hi! link MiniStatuslineInactive StatusLineNC
hi! link PmenuBorder FloatBorder
hi! link PmenuSelBorder FloatBorder
hi! link PmenuKindSel PmenuSel
hi! link PmenuExtraSel PmenuSel
hi! link NeoTreeDirectoryName Directory
hi! link NeoTreeFloatBorder FloatBorder
hi! link NvimTreeFolderName Directory
hi! link WhichKeyNormal NormalFloat
hi! link WhichKeyBorder FloatBorder
hi! link WhichKeyTitle FloatTitle
hi! link BlinkCmpMenu Pmenu
hi! link BlinkCmpMenuBorder FloatBorder
hi! link BlinkCmpMenuSelection PmenuSel
hi! link BlinkCmpGhostText Comment
hi! link BlinkCmpDoc NormalFloat
hi! link BlinkCmpDocBorder FloatBorder
hi! link MiniDiffOverChangeBuf DiffChange
hi! link MiniDiffOverContext DiffChange
hi! link MiniDiffOverContextBuf DiffChange
hi! link MiniStatuslineDevinfo StatusLine
hi! link MiniStatuslineFileinfo StatusLine
hi! link TelescopeTitle FloatTitle
hi! link TelescopeSelectionCaret TelescopeSelection
hi! link TelescopeMultiSelection Visual
hi! link NvimTreeGitFileDirtyHL GitSignsChange
hi! link NvimTreeGitFileNewHL GitSignsAdd
hi! link NvimTreeGitFileDeletedHL GitSignsDelete
hi! link NvimTreeGitFileMergeHL DiagnosticError
hi! link NeoTreeFileName Normal
hi! link NeoTreeGitStaged GitSignsAdd
hi! link NvimTreeFloatBorder FloatBorder
hi! link BlinkCmpLabelDeprecated CmpItemAbbrDeprecated
hi! link BlinkCmpSignatureHelp NormalFloat
hi! link BlinkCmpSignatureHelpBorder FloatBorder
hi! link BlinkCmpLabelDetail CmpItemMenu
hi! link BlinkCmpLabelDescription CmpItemMenu
hi! link BlinkCmpSource CmpItemMenu

" All 25 LSP CompletionItemKind values, with theme-specific colour roles.
for [s:target, s:kinds] in [
      \ [s:kind_function, 'Function Method Constructor'],
      \ [s:kind_variable, 'Variable'],
      \ ['Keyword', 'Keyword'],
      \ ['CmpItemMenu', 'Text Snippet Operator Unit Value'],
      \ ['CmpItemKind', 'Field Property Module Constant File Folder Color Reference Event EnumMember'],
      \ [s:kind_type, 'Class Interface Struct Enum TypeParameter']]
  for s:kind in split(s:kinds)
    execute 'hi! link CmpItemKind' . s:kind . ' ' . s:target
    execute 'hi! link BlinkCmpKind' . s:kind . ' ' . s:target
  endfor
endfor
