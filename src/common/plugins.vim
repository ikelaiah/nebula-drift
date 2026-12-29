" Semantic-token fallback groups used by Vim LSP/Coc ecosystems.
" These are safe no-ops when the plugin/group is absent.
hi! link CocSemVariable Identifier
hi! link CocSemParameter Identifier
hi! link CocSemProperty Identifier
hi! link CocSemField Identifier
hi! link CocSemFunction Function
hi! link CocSemMethod Function
hi! link CocSemOperator Operator
hi! link CocSemClass Type
hi! link CocSemStruct Type
hi! link CocSemInterface Type
hi! link CocSemEnum Type
hi! link CocSemEnumMember Constant
hi! link CocSemType Type
hi! link CocSemTypeParameter Type
hi! link CocSemNamespace Include

hi! link LspSemanticVariable Identifier
hi! link LspSemanticParameter Identifier
hi! link LspSemanticProperty Identifier
hi! link LspSemanticField Identifier
hi! link LspSemanticFunction Function
hi! link LspSemanticMethod Function
hi! link LspSemanticOperator Operator
hi! link LspSemanticClass Type
hi! link LspSemanticStruct Type
hi! link LspSemanticInterface Type
hi! link LspSemanticEnum Type
hi! link LspSemanticEnumMember Constant
hi! link LspSemanticType Type
hi! link LspSemanticTypeParameter Type
hi! link LspSemanticNamespace Include

hi! link LspCxxHlSymVariable Identifier
hi! link LspCxxHlSymParameter Identifier
hi! link LspCxxHlSymField Identifier
hi! link LspCxxHlSymMember Identifier
hi! link LspCxxHlSymFunction Function
hi! link LspCxxHlSymMethod Function
hi! link LspCxxHlSymStaticMethod Function
hi! link LspCxxHlSymClass Type
hi! link LspCxxHlSymStruct Type
hi! link LspCxxHlSymTypeAlias Type
hi! link LspCxxHlSymEnum Type
hi! link LspCxxHlSymEnumMember Constant
hi! link LspCxxHlSymNamespace Include

for s:severity in ['Error', 'Warning', 'Info', 'Hint']
  for s:surface in ['VirtualText', 'Float']
    execute 'highlight! link Coc' . s:severity . s:surface . ' Coc' . s:severity . 'Sign'
  endfor
endfor

hi! link CocPumMenu Pmenu
hi! link CocSearch CocSelectedText
hi! link CocPumSearch CocSelectedText
hi! link CocPumShortcut CocPumDetail
hi! link fugitiveHeading Title
hi! link fugitiveStagedHeading GitGutterAdd
hi! link fugitiveStagedModifier GitGutterAdd
hi! link fugitiveUnstagedHeading GitGutterChange
hi! link fugitiveUnstagedModifier GitGutterChange
hi! link fugitiveUntrackedHeading Comment
hi! link fugitiveUntrackedModifier Comment

hi! link SignifyLineAdd DiffAdd
hi! link SignifyLineChange DiffChange
hi! link SignifyLineDelete DiffDelete
hi! link SignifyLineDeleteFirstLine DiffDelete
hi! link SignifyLineChangeDelete DiffChange
