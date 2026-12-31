-- Exercise the optional plugins in isolation from users' configuration.
local theme = assert(arg[1])
local omega = theme == 'omega'
local scheme = 'nebula-drift-' .. theme
vim.opt.rtp:prepend('.')
for _, line in ipairs(vim.fn.readfile('tests/ecosystem.lock')) do
  vim.opt.rtp:append(assert(vim.env.NEBULA_PLUGINS) .. '/' .. line:match('/([^ ]+) '))
end
vim.o.termguicolors = true
vim.g.coc_start_at_startup = 0
vim.g.indent_guides_auto_colors = 0
vim.g.fzf_colors = {prompt={'fg', 'fzf1'}, pointer={'fg', 'fzf2'}, info={'fg', 'fzf3'}}
vim.cmd.colorscheme(scheme)
for _, plugin in ipairs({'fugitive', 'fzf', 'indent_guides', 'coc'}) do
  vim.cmd('runtime plugin/' .. plugin .. '.vim')
end
assert(vim.g.did_coc_loaded and vim.g.loaded_fugitive and vim.g.loaded_indent_guides)
require('oil').setup({default_file_explorer=false})
require('trouble').setup({})
require('snacks').setup({picker={enabled=true}, notifier={enabled=true}})
require('mini.files').setup({options={use_as_default_explorer=false}})
require('mini.pick').setup()
require('gitsigns').setup({auto_attach=false})
require('mini.statusline').setup({use_icons=false})
local diff = require('mini.diff')
diff.setup({source = diff.gen_source.none()})
local function hl(name)
  return vim.api.nvim_get_hl(0, {name=name, link=false})
end

for _, enhanced in ipairs({false, true}) do
  vim.g['nebula_drift_' .. theme .. '_high_contrast'] = enhanced
  for _, style in ipairs({'dark', 'light'}) do
    if omega then vim.g.nebula_drift_omega_style = style end
    vim.o.background = style
    vim.cmd.colorscheme(scheme)
    local transparent = 'nebula_drift_' .. theme .. '_transparent'
    for _, value in ipairs({true, false}) do
      vim.g[transparent] = value
      vim.cmd.colorscheme(scheme)
      assert((hl('Normal').bg == nil) == value)
      assert(hl('NormalFloat').bg and hl('PmenuSel').bg)
      for group, target in pairs({
        OilDir='Directory', OilOrphanLink='DiagnosticError', TroubleCode='Identifier',
        TroubleNormal='NormalFloat', SnacksPickerListCursorLine='PmenuSel',
        SnacksNotifierTitleWarn='DiagnosticWarn', MiniFilesCursorLine='PmenuSel',
        MiniPickMatchRanges='TelescopeMatching', NoiceCmdlinePopup='NormalFloat',
        NoicePopupmenuSelected='PmenuSel',
      }) do
        assert(hl(target).fg and vim.deep_equal(hl(group), hl(target)), group)
      end
    end
    assert(MiniStatusline.active():find('MiniStatuslineModeNormal'))
    assert(hl('MiniStatuslineModeNormal').bg == hl(omega and 'NebulaFunction' or 'Identifier').fg)
    for suffix, group in pairs({Add='GitSignsAdd', Change='GitSignsChange', Delete='GitSignsDelete'}) do
      assert(hl(group).fg, group)
      if omega then
        local base = ({Add='Added', Change='Changed', Delete='Removed'})[suffix]
        assert(hl(group).fg == hl(base).fg, group)
      end
      assert(hl('MiniDiffSign' .. suffix).fg == hl(group).fg, suffix)
    end
    assert(hl('CocMenuSel').bg == hl('PmenuSel').bg)
    assert(hl('CocWarningSign').fg == hl('DiagnosticWarn').fg)
    assert(hl('CocErrorHighlight').undercurl)
    assert(hl('IndentGuidesOdd').bg ~= hl('IndentGuidesEven').bg)
    local options = vim.fn['fzf#wrap']('test', {source={'x'}}, 1).options:lower()
    for key, group in pairs({prompt='fzf1', pointer='fzf2', info='fzf3'}) do
      assert(options:find(('%s:#%06x'):format(key, hl(group).fg), 1, true), options)
    end
  end
end

vim.api.nvim_buf_set_lines(0, 0, -1, false, {'updated', 'extra'})
diff.set_ref_text(0, {'original'})
assert(vim.wait(3000, function()
  local data = diff.get_buf_data(0)
  return data and #data.hunks > 0
end), 'missing mini.diff hunk')

local buf = vim.api.nvim_get_current_buf()
require('illuminate.highlight').range(buf, {0,0}, {0,4}, vim.lsp.protocol.DocumentHighlightKind.Read)
local ns = vim.api.nvim_get_namespaces()['illuminate.highlight']
local marks = vim.api.nvim_buf_get_extmarks(buf, ns, 0, -1, {details=true})
assert(marks[1][4].hl_group == 'IlluminatedWordRead')

vim.cmd('enew!')
vim.cmd('syntax on')
vim.api.nvim_buf_set_lines(0, 0, -1, false, {'Staged (1)', 'M example.lua', ''})
vim.bo.syntax = 'fugitive'
local id = vim.fn.synID(1, 1, 1)
assert(vim.fn.synIDattr(id, 'name') == 'fugitiveStagedHeading')
assert(vim.fn.synIDtrans(id) == vim.fn.hlID('GitGutterAdd'))

-- Use an isolated index so the checkout and the user's Git settings are untouched.
local dir = vim.fn.tempname()
vim.fn.mkdir(dir, 'p')
local function git(...)
  local cmd = {'git', '-C', dir}
  local result = vim.system(vim.list_extend(cmd, {...})):wait()
  assert(result.code == 0, result.stderr)
end
git('init', '-q')
vim.fn.writefile({'original'}, dir .. '/example.txt')
git('add', 'example.txt')
vim.cmd('edit! ' .. vim.fn.fnameescape(dir .. '/example.txt'))
require('gitsigns').attach(vim.api.nvim_get_current_buf())
assert(vim.wait(4000, function() return vim.b.gitsigns_status_dict ~= nil end), 'Gitsigns attach failed')
vim.api.nvim_buf_set_lines(0, 0, -1, false, {'changed'})
assert(vim.wait(4000, function()
  local hunks = require('gitsigns').get_hunks()
  return hunks and #hunks > 0
end), 'Gitsigns did not detect the edit')
require('gitsigns').detach()
vim.fn.delete(dir, 'rf')
