-- Exercise the site's real discovery and extraction APIs with no user options.
vim.opt.rtp:prepend(assert(arg[1], 'Pass the extractor.nvim checkout'))
vim.opt.rtp:prepend('.')
vim.o.termguicolors = true
vim.cmd('syntax on')
vim.cmd.colorscheme('default')

local extractor = require('extractor')
local names = vim.tbl_filter(function(name)
  return name:match('^nebula[-_]drift[-_]')
end, extractor.colorschemes())
local expected = {
  ['nebula-drift-omega'] = {dark = '#0C1A1E', light = '#FFF8EB'},
  ['nebula-drift-rosette'] = {dark = '#0D0918', light = '#FAF7F5'},
}
assert(vim.deep_equal(vim.fn.sort(names), vim.fn.sort(vim.tbl_keys(expected))),
  'Unexpected Nebula Drift schemes: ' .. vim.inspect(names))
local data = extractor.extract({colorschemes = names})
for name, modes in pairs(expected) do
  for mode, background in pairs(modes) do
    local groups = assert(data[name] and data[name][mode], name .. ' missing ' .. mode)
    local found = false
    for _, group in ipairs(groups) do
      if group.name == 'NormalBg' then
        found = group.hexCode:upper() == background
      end
    end
    assert(found, name .. ' wrong background for ' .. mode .. ': ' .. vim.inspect(groups))
  end
  print(name .. ' passed dark and light extraction')
end
