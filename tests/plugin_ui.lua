-- Inspect Neovim grids with the same plugin configuration used in the gallery.
local env, api = vim.env, vim.api
local scene, theme = env.ND_SCENE, env.ND_THEME
vim.opt.rtp:prepend(vim.fn.getcwd())
for _, line in ipairs(vim.fn.readfile('tests/ecosystem.lock')) do
  local path = assert(env.NEBULA_PLUGINS) .. '/' .. line:match('/([^ ]+) ')
  vim.opt.rtp:append(vim.fn.fnamemodify(path, ':p'))
end
vim.cmd('set termguicolors number cursorline noswapfile noshowmode noruler shortmess+=FI laststatus=3')
vim.cmd('syntax on')
vim.cmd('filetype plugin on')
vim.cmd.cd(env.ND_PROJECT)
vim.cmd.edit('main.lua')
vim.o.background = env.ND_MODE:match('^%a+')
vim.g['nebula_drift_' .. theme .. '_high_contrast'] = env.ND_MODE:find('hc') ~= nil
local function apply()
  vim.cmd.colorscheme('nebula-drift-' .. theme)
end
-- Vary load order across both themes and both contrast settings.
local theme_first = (theme == 'omega') ~= vim.g['nebula_drift_' .. theme .. '_high_contrast']
if theme_first then apply() end
require('mini.statusline').setup({use_icons=false, content={active=function()
  local mode, group = MiniStatusline.section_mode({trunc_width=0})
  return MiniStatusline.combine_groups({
    {hl=group, strings={mode}},
    {hl='MiniStatuslineFilename', strings={'observatory', vim.bo.filetype}},
    '%=', {hl='MiniStatuslineFileinfo', strings={vim.g.colors_name, env.ND_MODE}},
  })
end}})
local function workbench()
  require('oil').setup({columns = {}, default_file_explorer = false})
  require('trouble').setup({
    icons = {indent = {fold_open = '- ', fold_closed = '+ '}},
    modes = {diagnostics = {groups = {{'filename', format = '{basename} {count}'}}}},
    win = {size = 5},
  })
  require('gitsigns').setup({signs = {change = {text = '|'}}})
  vim.diagnostic.config({virtual_text = false, signs = false})
  vim.diagnostic.set(api.nvim_create_namespace('observations'), 0, {
    {lnum=5, col=19, severity=1, message='Unknown field distance', source='Lua', code='E104'},
    {lnum=9, col=22, severity=2, message='Expected a list of stars', source='Lua', code='W213'},
    {lnum=10, col=2, severity=3, message='Debug output enabled', source='Lua', code='I112'},
  })
  require('trouble').open('diagnostics')
  vim.cmd('topleft 33vsplit')
  require('oil').open('.')
end
local function snacks()
  require('snacks').setup({
    picker = {enabled = true, prompt = '> ', icons = {files = {enabled=false}, git = {enabled=false}}},
    explorer = {enabled = true, replace_netrw = false},
    notifier = {enabled = true, timeout = 10000, icons = {info='i'}},
  })
  if scene == 'picker' then
    Snacks.picker.files({cmd='find', pattern='or', layout='select', preview=false})
  else
    Snacks.explorer({git_status=false, diagnostics=false})
    Snacks.notifier.notify('3 observations saved', 'info', {title='Catalogue', icon='i'})
  end
end
local function noice()
  require('noice').setup({
    format={level={icons={info='i '}}},
    presets={command_palette=true}, notify={enabled=false}, popupmenu={kind_icons=false},
    cmdline={format={cmdline={icon=':'}}},
    messages={view='mini'}, commands={history={filter={event='notify'}}}, lsp={progress={enabled=false}},
  })
  vim.defer_fn(function()
    if scene == 'history' then
      require('noice').notify('Catalogue loaded')
      vim.defer_fn(function() require('noice').cmd('history') end, 120)
    else
      vim.o.wildmenu = true
      api.nvim_input(':colorscheme nebula-drift-')
      vim.defer_fn(function() api.nvim_input('<Tab>') end, 150)
    end
  end, 80)
end
local function completion()
  vim.cmd('runtime plugin/cmp.lua')
  local cmp = require('cmp')
  cmp.setup({sources={{name='observations'}}})
  cmp.register_source('observations', {
    complete = function(_, _, done)
      done({{label='orbit', kind=9}, {label='orbital_period', kind=3}, {label='origin', kind=6}})
    end,
  })
  vim.cmd('normal! Go')
  api.nvim_input('ior')
  vim.defer_fn(function() cmp.complete() end, 150)
end
local scenes = {
  workbench=workbench, picker=snacks, explorer=snacks, noice=noice, history=noice,
  files=function()
    require('mini.files').setup({options={use_as_default_explorer=false}, content={prefix=function() return '' end}})
    MiniFiles.open('.')
  end,
  pick=function()
    require('mini.pick').setup()
    vim.defer_fn(function() api.nvim_input('or') end, 120)
    vim.schedule(function() MiniPick.builtin.files({tool='git'}, {source={show=MiniPick.default_show}}) end)
  end,
  nerdtree=function()
    vim.cmd('runtime plugin/NERD_tree.vim')
    vim.cmd('NERDTree .')
  end,
  telescope=function()
    require('telescope').setup({})
    require('telescope.builtin').git_files({default_text='or', previewer=false})
  end,
  completion=completion,
}

local function screen()
  vim.cmd('redraw!')
  local rows = {}
  for row = 1, vim.o.lines do
    local cells = {}
    for col = 1, vim.o.columns do cells[col] = vim.fn.screenstring(row, col) end
    rows[row] = table.concat(cells):gsub('%s+$','')
  end
  return table.concat(rows, '\n')
end
local function finish(msg)
  vim.fn.writefile(vim.split(msg, '\n'), env.HOME .. '/result')
  vim.cmd('qa!')
end

-- Look for both the rendered text and the highlights the plugins requested.
-- Between the grid checks and tests/highlights.lua we cover both ends of a link.
local expected = {
  workbench = {{'data/', 'archive.csv -> lost.csv', 'stars.csv -> data/stars.csv', '|   6',
                'E Unknown field', 'W Expected a list', 'I Debug output'},
               {'OilDir', 'OilOrphanLink', 'OilLinkTarget', 'TroubleCode', 'TroubleDiagnosticsPos'}},
  picker = {{'orbit.lua', 'test_orbit.lua'}, {'SnacksPickerMatch', 'SnacksPickerListCursorLine'}},
  explorer = {{'Explorer', 'archive.csv', '3 observations saved'},
              {'SnacksPickerTree', 'SnacksPickerDirectory', 'SnacksPickerLinkBroken', 'SnacksNotifierInfo'}},
  noice = {{'Cmdline', 'colorscheme nebula-drift-omega', 'nebula-drift-rosette'}, {'NoicePopupmenuMatch', 'NoicePopupmenuSelected'}},
  history = {{'notify.info Catalogue loaded'}, {'NoiceFormatEvent', 'NoiceSplit'}},
  files = {{'docs', 'config.lua'}, {'MiniFilesFile', 'MiniFilesDirectory', 'MiniFilesCursorLine'}},
  pick = {{'Files (git)', 'test_orbit.lua'}, {'MiniPickMatchCurrent', 'MiniPickMatchRanges'}},
  nerdtree = {{'docs/', 'README.md'}, {'NERDTreeDir'}},
  telescope = {{'Git Files', 'test_orbit.lua'}, {'TelescopeMatching', 'TelescopeSelection'}},
  completion = {{'orbital_period', 'Function', 'Variable'}, {'PmenuSel'}},
}
local function check(text)
  assert(vim.g.colors_name == 'nebula-drift-' .. theme, 'Plugin changed the colour scheme')
  local used = {}
  for _, win in ipairs(api.nvim_list_wins()) do
    local buf = api.nvim_win_get_buf(win)
    for group in vim.wo[win].winhl:gmatch(':([%w_]+)') do used[group] = true end
    for _, mark in ipairs(api.nvim_buf_get_extmarks(buf, -1, 0, -1, {details=true})) do
      local name = mark[4].hl_group
      if name then used[name] = true end
    end
    if vim.bo[buf].ft == 'nerdtree' then
      api.nvim_win_call(win, function()
        local row, col = unpack(vim.fn.searchpos('docs/', 'nw'))
        used[vim.fn.synIDattr(vim.fn.synID(row, col, 1), 'name')] = true
      end)
    end
  end
  for _, word in ipairs(expected[scene][1]) do
    assert(text:find(word, 1, true), 'Missing text ' .. word)
  end
  for _, name in ipairs(expected[scene][2]) do
    assert(used[name], 'Unused highlight ' .. name)
    assert(api.nvim_get_hl(0, {name=name, link=false}).fg, 'Missing colour for ' .. name)
  end
  assert(not text:find('Error detected') and not text:find('An error happened'), 'Plugin error')
end

local function inspect(attempt)
  local text = screen()
  local ok, err = pcall(check, text)
  if not ok and attempt < 30 then
    return vim.defer_fn(function() inspect(attempt + 1) end, 100)
  end
  if not ok then return finish(err .. '\n' .. text) end
  if env.ND_CAPTURE then
    if not env.WINDOWID then return finish('Use Alacritty on X11 for captures') end
    vim.fn.system({'import', '-window', env.WINDOWID, '-strip', env.ND_CAPTURE})
    if vim.v.shell_error ~= 0 then return finish('Could not capture Alacritty') end
  end
  finish('ok')
end

api.nvim_create_autocmd('VimEnter', {once=true, callback=function()
  vim.schedule(function()
    local ok, err = pcall(function()
      scenes[scene]()
      if not theme_first then apply() end
    end)
    if not ok then return finish(err) end
    vim.defer_fn(function() inspect(1) end, 450)
  end)
end})
