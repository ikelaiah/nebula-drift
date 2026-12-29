# Nebula Drift

Omega and Rosette for Vim and Neovim. This is the development tree for v2.0.0.

| Omega | Rosette |
|---|---|
| ![Omega dark](assets/omega/omega-void.png) | ![Rosette dark](assets/rosette/dark/py.png) |
| ![Omega light](assets/omega/stellar-dawn.png) | ![Rosette light](assets/rosette/light/py.png) |

## Installation

Install `ikelaiah/nebula-drift` with your plugin manager. Remove earlier copies
of the individual plugins to avoid duplicate runtime files. For a manual
installation, copy either hyphenated file from `colors/` into your own
`colors/` directory. The full plugin includes Vim help and Lualine themes.

### Omega

Use a GUI or true-colour terminal. Omega now follows `background` by default.
If you already set `g:nebula_drift_omega_style` to `'dark'` or `'light'`, your
choice takes priority. Set it to `'auto'` or remove it to follow the editor.

```vim
set termguicolors
set background=dark
colorscheme nebula-drift-omega
```

### Rosette

Rosette supports true colour and xterm-256. Choose `background=light` for light mode.

```vim
set background=dark
colorscheme nebula-drift-rosette
```

Both themes support high contrast and transparency. To leave Neovim's
terminal colours alone, set `g:nebula_drift_omega_terminal` or
`g:nebula_drift_rosette_terminal` to `0` before loading the corresponding theme. See
[:help nebula-drift-omega](doc/nebula-drift-omega.txt) and
[:help nebula-drift-rosette](doc/nebula-drift-rosette.txt) for options.
For Lualine, use the same hyphenated theme name after loading the scheme.

## Accessibility and plugin support

Enable high contrast before loading the scheme you use.

```vim
let g:nebula_drift_omega_high_contrast = 1
let g:nebula_drift_rosette_high_contrast = 1
```

Both themes target at least 4.5:1 for tested text on opaque backgrounds.
High contrast raises the target to 7:1 for primary syntax, diagnostics,
line numbers and normal text. Transparent backgrounds and personal colour
overrides can change those ratios.

Both themes provide highlights for these optional integrations.

- **Completion and diagnostics** – nvim-cmp, blink.cmp, coc.nvim and Neovim LSP.
- **Files and navigation** – Telescope, fzf, which-key.nvim, Neo-tree, nvim-tree and NERDTree.
- **Git** – Gitsigns, GitGutter, Signify, Fugitive and mini.diff.
- **Editor UI** – Lualine, mini.statusline, vim-illuminate and vim-indent-guides.

Completion colours cover all 25 LSP item kinds in nvim-cmp and blink.cmp.
See the theme help for fzf colour mappings and indent guide settings.

### Plugin examples

| Omega | Rosette |
|---|---|
| ![Omega plugins in dark mode](assets/omega/plugins-dark.png) | ![Rosette Git changes in dark mode](assets/rosette/dark/git.png) |
| ![Omega plugins in light mode](assets/omega/plugins-light.png) | ![Rosette Git changes in light mode](assets/rosette/light/git.png) |

The original [Omega gallery](https://github.com/ikelaiah/nebula-drift-omega/tree/v1.5.1)
and [Rosette gallery](https://github.com/ikelaiah/nebula-drift-rosette/tree/v1.5.0)
contain additional examples. Use the installation instructions above for the combined plugin.

## Upgrading from v1

The full plugin retains `nebula_drift_rosette` as a colourscheme and Lualine
alias. Each spelling fires its own ColorScheme event and sets g:colors_name
to the requested name. Update matching callbacks when changing spelling.
Vimscript option names keep their underscores. Standalone Rosette users
should replace the old file with `nebula-drift-rosette.vim` and update their
colourscheme command. Omega retains its original filename.

Find all 16 [terminal presets](terminals) under Alacritty, kitty, Mintty
or Windows Terminal. Omega's old `terminal/` path is now `terminals/`.

## Theme sources

[Omega](palettes/omega.toml) and [Rosette](palettes/rosette.toml) use the same
[highlighting engine](src/common). Edit the palettes or the
[theme definitions](src/themes), then run `python3 scripts/generate.py`.
Each generated Vim file includes the engine and works without Python.
CI uses [vimcolorschemes' extractor](https://github.com/vimcolorschemes/extractor.nvim)
to check both backgrounds. The legacy Rosette name also appears in colour
completion and can appear as a separate preview.

See [engineering and migration notes](ENGINEERING.md) for tests and history.
