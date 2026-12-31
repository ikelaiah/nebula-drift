-- Re-evaluate each module to catch stale colours when the palette changes.
local name = vim.g.colors_name
local theme = dofile('lua/lualine/themes/' .. name .. '.lua')
assert(theme.normal.a.bg, name)

-- Ignore cleared definitions left in Neovim's highlight table after a switch.
local groups = {}
for group in pairs(vim.api.nvim_get_hl(0, {})) do
  for _, prefix in ipairs({
    'BlinkCmp', 'CmpItem', 'Coc', 'GitGutter', 'GitSigns', 'Illuminated', 'IndentGuides',
    'LspCxxHlSym', 'LspSemantic', 'MiniDiff', 'MiniStatusline', 'NERDTree', 'NeoTree',
    'MiniFiles', 'MiniPick', 'Noice', 'Oil', 'SnacksPicker', 'SnacksNotifier', 'Trouble',
    'NvimTree', 'Signify', 'Telescope', 'WhichKey', 'fugitive', 'fzf', 'illuminated',
  }) do
    if vim.startswith(group, prefix) then
      local resolved = vim.api.nvim_get_hl(0, {name=group, link=false})
      if next(resolved) then groups[group] = true end
      break
    end
  end
end
if vim.g.previous_plugin_groups then
  local previous = vim.g.previous_plugin_groups
  for group in pairs(previous) do assert(groups[group], name .. ' missing ' .. group) end
  for group in pairs(groups) do assert(previous[group], name .. ' alone defines ' .. group) end
end
vim.g.previous_plugin_groups = groups
