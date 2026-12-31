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

## Neovim files, diagnostics and messages

The full plugin and standalone colours both include these highlights. Enable the features in your own plugin configuration. Switching between Omega and Rosette updates the colours without another setup call.

| Plugin | Try it | Look for |
| --- | --- | --- |
| oil.nvim | Open `:Oil` in a directory with symlinks | Separate colours for folders, link targets and broken links |
| trouble.nvim | Run `:Trouble diagnostics toggle` with diagnostics available | Severity, source, code and position |
| snacks.nvim | Run `:lua Snacks.picker.files()` or `:lua Snacks.explorer()` | Highlighted matches and a selected row that keeps file details visible |
| snacks.nvim notifier | Run `:lua Snacks.notifier.notify("Saved", "info")` | Severity colours on the title, icon and border |
| noice.nvim | Type `:colorscheme nebula-drift-` and press Tab, then try `:Noice history` | Command prompt, matching text, selected result and message metadata |
| mini.files and mini.pick | Run `:lua MiniFiles.open()` or `:Pick files` | Focused folder, selected file and matched characters |

If a plugin replaces a colour, use `:verbose highlight` with the group name, for example `:verbose highlight SnacksPickerListCursorLine`. Apply your own overrides after the colour scheme loads.

## Plugin gallery

The editor on the right shows a changed Lua file. In Oil on the left, `archive.csv` points to a missing file and `stars.csv` points to an existing one. Compare the error, warning and information rows in Trouble at the bottom. Select an image for the full-size view.

| Palette | Standard | High contrast |
|---|---|---|
| Omega Dark | [![Omega Dark with Oil and Trouble](assets/plugins/omega-dark-workbench.png)](assets/plugins/omega-dark-workbench.png) | [![Omega Dark high contrast with Oil and Trouble](assets/plugins/omega-dark-hc-workbench.png)](assets/plugins/omega-dark-hc-workbench.png) |
| Omega Light | [![Omega Light with Oil and Trouble](assets/plugins/omega-light-workbench.png)](assets/plugins/omega-light-workbench.png) | [![Omega Light high contrast with Oil and Trouble](assets/plugins/omega-light-hc-workbench.png)](assets/plugins/omega-light-hc-workbench.png) |
| Rosette Dark | [![Rosette Dark with Oil and Trouble](assets/plugins/rosette-dark-workbench.png)](assets/plugins/rosette-dark-workbench.png) | [![Rosette Dark high contrast with Oil and Trouble](assets/plugins/rosette-dark-hc-workbench.png)](assets/plugins/rosette-dark-hc-workbench.png) |
| Rosette Light | [![Rosette Light with Oil and Trouble](assets/plugins/rosette-light-workbench.png)](assets/plugins/rosette-light-workbench.png) | [![Rosette Light high contrast with Oil and Trouble](assets/plugins/rosette-light-hc-workbench.png)](assets/plugins/rosette-light-hc-workbench.png) |

### Pickers and messages

The Snacks picker and mini.pick filter for `or`. The explorer shows a notification in the upper right. Noice offers both colour schemes in its command menu. These examples use text icons so they work with a standard monospace font.

| Window | Omega | Rosette |
|---|---|---|
| Snacks picker | [![Omega dark with Snacks picker](assets/plugins/omega-dark-picker.png)](assets/plugins/omega-dark-picker.png) | [![Rosette dark with Snacks picker](assets/plugins/rosette-dark-picker.png)](assets/plugins/rosette-dark-picker.png) |
| Snacks explorer and notifier | [![Omega light with Snacks explorer and notifier](assets/plugins/omega-light-explorer.png)](assets/plugins/omega-light-explorer.png) | [![Rosette light with Snacks explorer and notifier](assets/plugins/rosette-light-explorer.png)](assets/plugins/rosette-light-explorer.png) |
| Noice command palette | [![Omega dark with Noice command palette](assets/plugins/omega-dark-noice.png)](assets/plugins/omega-dark-noice.png) | [![Rosette dark with Noice command palette](assets/plugins/rosette-dark-noice.png)](assets/plugins/rosette-dark-noice.png) |
| mini.pick | [![Omega light with mini.pick](assets/plugins/omega-light-pick.png)](assets/plugins/omega-light-pick.png) | [![Rosette light with mini.pick](assets/plugins/rosette-light-pick.png)](assets/plugins/rosette-light-pick.png) |

## Check other integrations

| Area | Examples | What to inspect |
| --- | --- | --- |
| Completion | nvim-cmp, blink.cmp, coc.nvim | Move the selection and compare label, kind and detail text |
| Navigation | Telescope, WhichKey, Neo-tree, nvim-tree, NERDTree | Check matched text, selected rows and folder names |
| Git | Gitsigns, GitGutter, Signify, Fugitive, mini.diff | Compare added, changed and deleted lines |
| Editor UI | mini.statusline, vim-illuminate | Switch modes and move between repeated identifiers |

Both themes cover all 25 LSP completion kinds in nvim-cmp and blink.cmp. Run `:verbose highlight PmenuSel` to see which script last set the selected completion row.
