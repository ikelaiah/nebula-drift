# Options and colours

Set options **before** loading the scheme. Reload it after changing a setting. The editor command uses hyphens and option names use underscores.

## Shared switches

Replace `THEME` with `omega` or `rosette`. Use `g:` in Vimscript and `vim.g.` in Lua.

| Vimscript option | Default | Effect when set to 1 |
| --- | --- | --- |
| `g:nebula_drift_THEME_high_contrast` | 0 | Increase text contrast in the active palette |
| `g:nebula_drift_THEME_transparent` | 0 | Inherit the terminal background on the canvas and gutters |
| `g:nebula_drift_THEME_terminal` | 1 | Set the ANSI palette for new Neovim terminals |
| `g:nebula_drift_THEME_heuristic_syntax` | 0 | Match additional calls, assignment targets and punctuation in C, C++, Java, JavaScript and TypeScript |

The optional syntax matches can override native syntax. Set the switch back to `0` and reload if a match looks wrong.

## Follow the editor background

This Vim configuration starts in dark Omega and allows `:set background=light` to switch palettes.

```vim
set termguicolors
set background=dark
let g:nebula_drift_omega_style = 'auto'
let g:nebula_drift_omega_high_contrast = 1
colorscheme nebula-drift-omega
```

Set `g:nebula_drift_omega_style` to `'dark'` or `'light'` to pin Omega. Rosette always follows `background`. Classic Vim can start with an implicit light background, in which case Omega defaults to dark. Set your preference explicitly at startup.

## Change Rosette colours

This Neovim example changes functions in dark and light mode. Each pair contains a six-digit RGB colour and a terminal index from 0 to 255.

```lua
vim.g.nebula_drift_rosette_colors = {
  dark = { violet = { '#D7AFFF', 183 } },
  light = { violet = { '#5F0087', 54 } },
}
vim.cmd.colorscheme('nebula-drift-rosette')
```

Use `orange` for operators, `punctuation` for delimiters and `escape` for character literals and escapes. Rosette applies overrides after high contrast. It ignores unknown roles and malformed pairs. To reset, set `vim.g.nebula_drift_rosette_colors = nil` and reload.

## Keep an Omega override across reloads

Define the autocommand before loading Omega. This example makes functions bold and preserves their palette colour.

```vim
augroup my_omega_colors
  autocmd!
  autocmd ColorScheme nebula-drift-omega highlight NebulaFunction gui=bold cterm=bold
augroup END
colorscheme nebula-drift-omega
```

Run `:highlight NebulaFunction` to inspect the result. Other shared groups include `NebulaVariable`, `NebulaType`, `NebulaOperator` and `NebulaString`. For more examples, open `:help nebula-omega-colors`.
