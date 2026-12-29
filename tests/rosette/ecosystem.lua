-- Run against the exact plugin revisions in ecosystem.lock.
local root = assert(vim.env.NEBULA_PLUGINS)
vim.opt.rtp:prepend('.')
for _, line in ipairs(vim.fn.readfile('tests/ecosystem.lock')) do
  local name = assert(line:match('/([^ ]+) '))
  vim.opt.rtp:append(root .. '/' .. name)
end
vim.o.termguicolors = true
vim.cmd.colorscheme('nebula-drift-rosette')
vim.cmd('runtime plugin/signify.vim')
vim.cmd('runtime plugin/gitgutter.vim')
assert(vim.g.loaded_signify == 1 and vim.g.loaded_gitgutter == 1)
require('lualine').setup({options = {theme = 'nebula-drift-rosette', icons_enabled = false}})
require('telescope').setup({})
require('nvim-tree').setup({})
require('neo-tree').setup({})
require('which-key').setup({})
require('cmp').setup({})
require('blink.cmp').setup({fuzzy = {implementation = 'lua'}})

local function hl(name)
  return vim.api.nvim_get_hl(0, {name = name, link = false})
end

for _, enhanced in ipairs({false, true}) do
  vim.g.nebula_drift_rosette_high_contrast = enhanced
  for _, style in ipairs({'dark', 'light', 'dark'}) do
    vim.o.background = style
    vim.cmd.colorscheme('nebula-drift-rosette')
    assert(vim.wait(1000, function()
      return hl('lualine_a_normal').bg == hl('Identifier').fg
    end), 'Lualine failed to follow the active palette')
    for group, target in pairs({
      NvimTreeFolderName = 'Directory', NeoTreeDirectoryName = 'Directory',
      NvimTreeGitFileDeletedHL = 'GitSignsDelete', NeoTreeGitAdded = 'GitSignsAdd',
      SignifySignAdd = 'GitSignsAdd', GitGutterAdd = 'GitSignsAdd', WhichKey = 'RosetteAccent',
      CmpItemAbbrMatch = 'RosetteMatch', BlinkCmpLabelMatch = 'RosetteMatch',
      TelescopeBorder = 'FloatBorder', BlinkCmpMenuSelection = 'PmenuSel',
      CmpItemKindFunction = 'Function',
    }) do
      assert(hl(group).fg and hl(group).fg == hl(target).fg, style .. ': ' .. group)
    end
  end
end
vim.g.nebula_drift_rosette_high_contrast = false

-- Existing Lualine configurations can still use the v1 spelling.
vim.cmd.colorscheme('nebula_drift_rosette')
require('lualine').setup({options = {theme = 'nebula_drift_rosette', icons_enabled = false}})
for _, style in ipairs({'light', 'dark'}) do
  vim.o.background = style
  assert(vim.g.colors_name == 'nebula_drift_rosette')
  assert(vim.wait(1000, function()
    return hl('lualine_a_normal').bg == hl('Identifier').fg
  end), 'Legacy Lualine theme failed to follow ' .. style)
end
