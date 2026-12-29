-- Compare Neovim with the committed presets. Only scripts/generate.py writes them.
vim.opt.rtp:prepend('.')
vim.g.terminal_color_1 = "#123456"
vim.g.terminal_color_3 = nil

for _, style in ipairs({'dark', 'light'}) do
  vim.g.nebula_drift_omega_style = style
  vim.cmd.colorscheme('nebula-drift-omega')
  local kitty = {}
  for _, line in ipairs(vim.fn.readfile('terminals/kitty/omega-' .. style .. '.conf')) do
    local key, value = line:match('^(%S+) (%S+)$')
    if key then kitty[key] = value end
  end
  local function color(group, attr)
    return ('#%06x'):format(vim.api.nvim_get_hl(0, {name=group, link=false})[attr])
  end
  assert(kitty.foreground == color('Normal', 'fg') and kitty.background == color('Normal', 'bg'))
  assert(kitty.cursor == kitty.foreground and kitty.cursor_text_color == kitty.background)
  assert(kitty.selection_background == color('Visual', 'bg'))
  assert(kitty.selection_foreground == color('Visual', 'fg'))
  for i = 0, 15 do
    assert(kitty['color' .. i] == vim.g['terminal_color_' .. i], style .. ' slot ' .. i)
  end
end

-- A reload must not replace the original snapshot with Omega's own palette.
vim.g.terminal_color_5 = '#112233'
vim.cmd.colorscheme('default')
assert(vim.g.terminal_color_1 == '#123456')
assert(vim.g.terminal_color_3 == nil)
assert(vim.g.terminal_color_5 == '#112233')
vim.cmd.colorscheme('nebula-drift-omega')
vim.cmd.colorscheme('default')
assert(vim.g.terminal_color_1 == '#123456')
assert(vim.g.terminal_color_3 == nil)
