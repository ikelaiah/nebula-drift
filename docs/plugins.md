# Plugins and Lualine

Nebula Drift supplies highlight groups. Install the plugins you want separately. Start with the [full plugin](install.md) for Lualine support.

## Match the status line

In Neovim, load the editor theme before configuring Lualine. Use the same name for both. If you already call `setup`, merge the `theme` field into your existing `options` table.

```lua
local theme = 'nebula-drift-omega'
vim.cmd.colorscheme(theme)
require('lualine').setup({ options = { theme = theme } })
```

Set `theme` to `'nebula-drift-rosette'` for Rosette. If the module fails to load, check that Lualine is installed and the full Nebula Drift package contains `lua/lualine/themes/`.

## Connect fzf highlights

Merge these entries into your `g:fzf_colors` dictionary before opening fzf.

```vim
let g:fzf_colors = {
      \ 'prompt': ['fg', 'fzf1'],
      \ 'pointer': ['fg', 'fzf2'],
      \ 'info': ['fg', 'fzf3']}
```

For vim-indent-guides, set `let g:indent_guides_auto_colors = 0` before loading the plugin so it keeps the theme's guide colours.

## Check other integrations

| Area | Examples | What to inspect |
| --- | --- | --- |
| Completion | nvim-cmp, blink.cmp, coc.nvim | Move the selection and compare label, kind and detail text |
| Navigation | Telescope, WhichKey, Neo-tree, nvim-tree, NERDTree | Check matched text, selected rows and folder names |
| Git | Gitsigns, GitGutter, Signify, Fugitive, mini.diff | Compare added, changed and deleted lines |
| Editor UI | mini.statusline, vim-illuminate | Switch modes and move between repeated identifiers |

Both themes cover all 25 LSP completion kinds in nvim-cmp and blink.cmp. Run `:verbose highlight PmenuSel` to see which script last set the selected completion row.
