-- Check resolved text colours, including linked groups, on the same surfaces.
vim.opt.rtp:prepend('.')
vim.o.termguicolors = true
local theme = assert(arg[1], 'Pass omega or rosette')
assert(theme == 'omega' or theme == 'rosette')
local function luminance(rgb)
  local function linear(shift)
    local c = bit.band(bit.rshift(rgb, shift), 255) / 255
    if c <= 0.04045 then return c / 12.92 end
    return ((c + 0.055) / 1.055) ^ 2.4
  end
  return 0.2126 * linear(16) + 0.7152 * linear(8) + 0.0722 * linear(0)
end

local function hl(name)
  return vim.api.nvim_get_hl(0, {name=name, link=false, create=false})
end

local function audit(mode, enhanced)
  vim.g['nebula_drift_' .. theme .. '_high_contrast'] = enhanced
  vim.o.background = mode
  vim.cmd.colorscheme('nebula-drift-' .. theme)
  assert(vim.g.colors_name == 'nebula-drift-' .. theme)
  assert(vim.o.background == mode)
  local base = assert(hl('Normal').bg)
  local count = 0
  local function check(names, surface, minimum)
    for name in names:gmatch('%S+') do
      local group = hl(name)
      local fg = luminance(assert(group.fg, name .. ' missing foreground'))
      local bg = luminance(surface and assert(hl(surface).bg, surface) or group.bg or base)
      local ratio = (math.max(fg, bg) + 0.05) / (math.min(fg, bg) + 0.05)
      assert(ratio >= (minimum or 4.5), ('%s %s on %s contrast %.3f:1'):format(
        mode, name, surface or 'own background', ratio))
      count = count + 1
    end
  end
  check([[Normal LineNr Comment Keyword Function Identifier Type String Operator Number Boolean
    Special Directory DiagnosticError DiagnosticWarn DiagnosticInfo DiagnosticHint]],
    nil, enhanced and 7 or 4.5)
  check('WinSeparator NeoTreeWinSeparator NvimTreeWinSeparator', 'Normal', 3)
  check([[MatchParen Pmenu PmenuSel Visual NormalFloat StatusLine StatusLineNC
    MiniStatuslineModeNormal MiniStatuslineModeInsert MiniStatuslineModeVisual
    MiniStatuslineModeReplace MiniStatuslineModeCommand MiniStatuslineDevinfo
    MiniStatuslineFileinfo NeoTreeRootFolder NeoTreeFileNameOpened NeoTreeGitStaged
    NERDTreeDir NERDTreeDirSlash NvimTreeRootFolder NvimTreeSymlink
    GitGutterChangeDelete SignifySignChangeDelete SignifyLineAdd SignifyLineDelete
    fugitiveStagedHeading fugitiveUnstagedHeading fugitiveUntrackedHeading fzf1 fzf2 fzf3
    CocSemFunction LspSemanticVariable LspCxxHlSymClass CocMenuSel CocFloating
    BlinkCmpSignatureHelp BlinkCmpGhostText TelescopeSelection TelescopeTitle]])
  check('WhichKey WhichKeyDesc WhichKeyIcon WhichKeySeparator WhichKeyGroup WhichKeyValue',
    'WhichKeyNormal')
  check('TelescopeResultsComment TelescopeMatching TelescopePromptPrefix', 'TelescopeNormal')
  check('TelescopeMatching', 'TelescopeSelection')
  check([[OilDir OilFile OilLink OilLinkTarget OilHidden OilOrphanLink OilOrphanLinkTarget
    OilDirIcon]], 'CursorLine')
  check('OilCreate OilCopy OilMove OilChange OilDelete')
  check([[TroubleText TroubleFilename TroubleDirectory TroubleSource TroublePos TroubleCount
    TroubleIndent TroubleCode TroubleDiagnosticsCode TroubleDiagnosticsItemSource
    DiagnosticError DiagnosticWarn DiagnosticInfo DiagnosticHint]], 'TroubleNormal')
  check('NoiceFormatKind NoiceFormatDate NoiceFormatEvent', 'NoiceSplit')
  check('NoiceCmdlineIcon NoiceCmdlineIconSearch NoiceCmdlinePopupTitle', 'NoiceCmdlinePopup')
  check('NoicePopupmenuMatch', 'NoicePopupmenuSelected')
  check('MiniPickPrompt MiniPickMatchRanges MiniPickBorderText', 'MiniPickNormal')
  check('MiniPickMatchRanges', 'MiniPickMatchCurrent')
  check('SnacksPickerPrompt SnacksPickerTotals SnacksPickerTitle', 'SnacksPicker')
  for _, surface in ipairs({'SnacksPicker', 'SnacksPickerListCursorLine'}) do
    check([[SnacksPickerMatch SnacksPickerSelected SnacksPickerDirectory SnacksPickerDir
      SnacksPickerLink SnacksPickerLinkBroken SnacksPickerTree SnacksPickerFile SnacksPickerPathHidden SnacksPickerPathIgnored]], surface)
  end
  for _, surface in ipairs({'MiniFilesNormal', 'MiniFilesCursorLine'}) do
    check('MiniFilesFile MiniFilesDirectory', surface)
  end
  check('SnacksPickerBorder MiniPickBorder MiniFilesBorder NoiceCmdlinePopupBorder NoicePopupBorder',
    'NormalFloat', 3)
  for _, level in ipairs({'Error', 'Warn', 'Info', 'Debug', 'Trace'}) do
    local surface = 'SnacksNotifier' .. level
    check(surface)
    for _, part in ipairs({'Title', 'Icon', 'Border', 'Footer'}) do
      check('SnacksNotifier' .. part .. level, surface)
    end
  end
  for _, severity in ipairs({'Error', 'Warning', 'Info', 'Hint'}) do
    check('Coc' .. severity .. 'Float', 'CocFloating')
    check('Coc' .. severity .. 'VirtualText')
  end
  for _, state in ipairs({'Dirty', 'New', 'Deleted', 'Ignored', 'Merge', 'Renamed', 'Staged'}) do
    check('NvimTreeGit' .. state .. 'Icon')
  end
  for _, surface in ipairs({'Pmenu', 'PmenuSel'}) do
    check([[CmpItemAbbr CmpItemAbbrDeprecated CmpItemAbbrMatch CmpItemKind CmpItemMenu
      BlinkCmpLabel BlinkCmpLabelMatch BlinkCmpLabelDeprecated BlinkCmpLabelDetail
      BlinkCmpLabelDescription BlinkCmpKind BlinkCmpSource CocPumDetail CocPumShortcut]], surface)
    for _, kind in ipairs(vim.lsp.protocol.CompletionItemKind) do
      local cmp, blink = 'CmpItemKind' .. kind, 'BlinkCmpKind' .. kind
      check(cmp .. ' ' .. blink, surface)
      assert(hl(cmp).fg == hl(blink).fg, kind)
    end
  end
  print(('%s %s high contrast=%s: %d text pairs passed'):format(theme, mode, enhanced, count))
end

for _, mode in ipairs({'dark', 'light'}) do
  audit(mode, false)
  audit(mode, true)
end
