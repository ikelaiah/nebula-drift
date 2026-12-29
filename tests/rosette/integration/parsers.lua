vim.opt.rtp:prepend('.')
for _, lang in ipairs({'python', 'javascript'}) do
  vim.treesitter.language.add(lang, {path = vim.env.ROSETTE_PARSERS .. '/' .. lang .. '.so'})
  local query = vim.env.ROSETTE_NODE_MODULES .. '/tree-sitter-' .. lang .. '/queries/highlights.scm'
  vim.treesitter.query.set(lang, 'highlights', table.concat(vim.fn.readfile(query), '\n'))
end

local examples = {
  python = 'def orbit(): return 42, "\\n"',
  javascript = 'function orbit() { return 42; }',
  lua = 'local function orbit() return 42 end',
}
for lang, line in pairs(examples) do
  vim.cmd('enew!')
  vim.bo.filetype = lang
  vim.api.nvim_buf_set_lines(0, 0, -1, false, {line})
  vim.treesitter.start(0, lang)
  local tree = vim.treesitter.get_parser():parse()[1]
  assert(not tree:root():has_error(), lang)
  for _, variant in ipairs({'dark', 'light', 'dark_hc', 'light_hc'}) do
    vim.g.nebula_drift_rosette_high_contrast = variant:match('_hc$') ~= nil
    vim.o.background = variant:match('^%a+')
    vim.cmd.colorscheme('nebula-drift-rosette')
    local tokens = {{'orbit', 'function', 'Function'}, {'42', 'number', 'Number'}}
    if lang == 'python' then
      table.insert(tokens, {'\\n', 'escape', 'SpecialChar'})
    elseif lang == 'javascript' then
      table.insert(tokens, {'(', 'punctuation.bracket', 'Delimiter'})
      table.insert(tokens, {';', 'punctuation.delimiter', 'Delimiter'})
    end
    for _, token in ipairs(tokens) do
      local col = line:find(token[1], 1, true) - 1
      local captures = vim.treesitter.get_captures_at_pos(0, 0, col)
      assert(vim.tbl_contains(captures, function(c) return c.capture == token[2] end,
        {predicate=true}), lang .. ': ' .. vim.inspect(captures))
      local group = '@' .. token[2]
      local specific = group .. '.' .. lang
      if vim.fn.hlexists(specific) == 1 then group = specific end
      assert(vim.fn.synIDtrans(vim.fn.hlID(group)) == vim.fn.hlID(token[3]), group)
    end
  end
  print(lang .. ' captures passed')
end
