-- Exercise the site's real discovery and extraction APIs with no user options.
vim.opt.rtp:prepend(assert(arg[1], 'Pass the extractor.nvim checkout'))
vim.o.termguicolors = true
vim.cmd('syntax on')
vim.cmd.colorscheme('default')

local extractor = require('extractor')
local defaults = {}
for _, name in ipairs(extractor.colorschemes()) do defaults[name] = true end
vim.opt.rtp:prepend('.')
local names = vim.tbl_filter(function(name)
  return not defaults[name]
end, extractor.colorschemes())
local expected = {
  ['nebula-drift-omega'] = {dark = '#0C1A1E', light = '#FFF8EB'},
  ['nebula-drift-rosette'] = {dark = '#0D0918', light = '#FAF7F5'},
}
assert(vim.deep_equal(vim.fn.sort(names), vim.fn.sort(vim.tbl_keys(expected))),
  'Unexpected Nebula Drift schemes: ' .. vim.inspect(names))
vim.api.nvim_buf_set_lines(0, 0, -1, false, {'" Colour sample', 'let star = "Vega"'})
vim.bo.filetype = 'vim'
local data = extractor.extract({colorschemes = names})
for name, modes in pairs(expected) do
  for mode, background in pairs(modes) do
    local groups = assert(data[name] and data[name][mode], name .. ' missing ' .. mode)
    local colors = {}
    for _, group in ipairs(groups) do
      colors[group.name] = group.hexCode:upper()
    end
    local seen = {[background] = true}
    for _, role in ipairs({'NormalFg', 'vimLetFg', 'vimStringFg', 'vimLineCommentFg'}) do
      local color = assert(colors[role], name .. ' missing ' .. mode .. ' ' .. role)
      assert(not seen[color], name .. ' indistinguishable ' .. mode .. ' ' .. role)
      seen[color] = true
    end
    assert(colors.NormalBg == background, name .. ' wrong background for ' .. mode .. ': ' .. vim.inspect(groups))
  end
  print(name .. ' passed dark and light extraction')
end
