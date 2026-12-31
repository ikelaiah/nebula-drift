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

if has('nvim')
  " File names inherit the row background, including cursor and selection.
  hi! link OilDir Directory
  hi! link OilDirIcon Directory
  hi! link OilFile CmpItemAbbr
  hi! link OilHidden Comment
  hi! link OilLink Identifier
  hi! link OilLinkTarget Special
  hi! link OilOrphanLink DiagnosticError
  hi! link OilOrphanLinkTarget DiagnosticError
  hi! link OilCreate GitSignsAdd
  hi! link OilCopy GitSignsAdd
  hi! link OilMove GitSignsChange
  hi! link OilChange GitSignsChange
  hi! link OilDelete GitSignsDelete
  hi! link MiniFilesNormal NormalFloat
  hi! link MiniFilesBorder FloatBorder
  hi! link MiniFilesTitleFocused FloatTitle
  hi! link MiniFilesCursorLine PmenuSel
  hi! link MiniFilesDirectory Function
  hi! link MiniFilesFile CmpItemAbbr
  hi! link MiniPickNormal NormalFloat
  hi! link MiniPickBorder FloatBorder
  hi! link MiniPickBorderText FloatTitle
  hi! link MiniPickPrompt Keyword
  hi! link MiniPickMatchCurrent PmenuSel
  hi! link MiniPickMatchRanges TelescopeMatching
  hi! link MiniPickMatchMarked Visual

  hi! link TroubleNormal NormalFloat
  hi! link TroubleNormalNC NormalFloat
  hi! link TroubleText CmpItemAbbr
  hi! link TroubleFilename Function
  hi! link TroubleDirectory Directory
  hi! link TroubleSource Comment
  hi! link TroublePos CmpItemMenu
  hi! link TroubleCount Special
  hi! link TroubleIndent CmpItemMenu
  hi! link TroubleDiagnosticsItemSource Comment
  hi! link TroubleCode Identifier
  hi! link TroubleDiagnosticsCode TroubleCode
  hi! link TroublePreview Visual

  hi! link SnacksPicker NormalFloat
  hi! link SnacksPickerBorder FloatBorder
  hi! link SnacksPickerTitle FloatTitle
  hi! link SnacksPickerPrompt Keyword
  hi! link SnacksPickerMatch TelescopeMatching
  hi! link SnacksPickerListCursorLine PmenuSel
  hi! link SnacksPickerSelected Special
  hi! link SnacksPickerFile CmpItemAbbr
  hi! link SnacksPickerDirectory Function
  hi! link SnacksPickerDir CmpItemMenu
  hi! link SnacksPickerTree CmpItemMenu
  hi! link SnacksPickerLink CmpItemMenu
  hi! link SnacksPickerLinkBroken Special
  hi! link SnacksPickerPathHidden CmpItemMenu
  hi! link SnacksPickerPathIgnored CmpItemMenu
  hi! link SnacksPickerTotals CmpItemMenu
  hi! link SnacksNotifierHistory NormalFloat
  for s:level in ['Error', 'Warn', 'Info', 'Debug', 'Trace']
    execute 'hi! link SnacksNotifier' . s:level . ' NormalFloat'
    let s:severity = index(['Debug', 'Trace'], s:level) >= 0 ? 'Comment' : 'Diagnostic' . s:level
    for s:part in ['Title', 'Icon', 'Border', 'Footer']
      execute 'hi! link SnacksNotifier' . s:part . s:level . ' ' . s:severity
    endfor
  endfor

  hi! link NoiceCmdlinePopup NormalFloat
  hi! link NoiceCmdlinePopupBorder FloatBorder
  hi! link NoiceCmdlinePopupTitle FloatTitle
  hi! link NoiceCmdlinePopupBorderSearch DiagnosticWarn
  hi! link NoiceCmdlineIcon Keyword
  hi! link NoiceCmdlineIconSearch DiagnosticWarn
  hi! link NoicePopup NormalFloat
  hi! link NoicePopupBorder FloatBorder
  hi! link NoicePopupmenu Pmenu
  hi! link NoicePopupmenuBorder FloatBorder
  hi! link NoicePopupmenuSelected PmenuSel
  hi! link NoicePopupmenuMatch TelescopeMatching
  hi! link NoiceSplit NormalFloat
  hi! link NoiceSplitBorder FloatBorder
  hi! link NoiceFormatEvent Identifier
  hi! link NoiceFormatKind CmpItemMenu
  hi! link NoiceFormatDate Special
endif
