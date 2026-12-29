-- The expected values come directly from TOML, independently of the generator.
local theme, style, enhanced = arg[1], arg[2], tonumber(arg[3])
local expected = vim.json.decode(arg[4])
vim.opt.rtp:prepend('.')
vim.o.background = style
vim.g.nebula_drift_omega_style = style
vim.g['nebula_drift_' .. theme .. '_high_contrast'] = enhanced
vim.cmd.colorscheme('nebula-drift-' .. theme)
assert(#expected == 16)
for i, colour in ipairs(expected) do
  local actual = vim.g['terminal_color_' .. (i - 1)]
  assert(actual:lower() == colour:lower(),
    ('%s %s hc=%d slot %d expected %s, got %s'):format(theme, style, enhanced, i - 1, colour, actual))
end
