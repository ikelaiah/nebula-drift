-- Read the current palette on every Lualine reload.
local path = vim.api.nvim_get_runtime_file('lua/lualine/themes/nebula-drift-rosette.lua', false)[1]
return dofile(assert(path, 'Missing nebula-drift-rosette Lualine theme'))
