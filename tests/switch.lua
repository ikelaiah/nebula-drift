-- Re-evaluate each module to catch stale colours when the palette changes.
local name = vim.g.colors_name
local theme = dofile('lua/lualine/themes/' .. name .. '.lua')
assert(theme.normal.a.bg, name)
if name == 'nebula_drift_rosette' then
  local canonical = dofile('lua/lualine/themes/nebula-drift-rosette.lua')
  assert(vim.deep_equal(theme, canonical), 'legacy Lualine module diverged')
end
