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

Use a GUI or true-colour terminal. Set the style to `light` for the light palette.

```vim
set termguicolors
let g:nebula_drift_omega_style = 'dark'
colorscheme nebula-drift-omega
```

### Rosette

Rosette supports true colour and xterm-256. Choose `background=light` for light mode.

```vim
set background=dark
colorscheme nebula-drift-rosette
```

Both themes support high contrast and transparency. See
[:help nebula-drift-omega](doc/nebula-drift-omega.txt) and
[:help nebula-drift-rosette](doc/nebula-drift-rosette.txt) for options.
For Lualine, use the same hyphenated theme name after loading the scheme.

## Plugin examples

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

## Palette sources

[Omega](palettes/omega.toml) and [Rosette](palettes/rosette.toml) share one
generator for their embedded palettes and terminal profiles. Run
`python3 scripts/generate.py` after editing the TOML. The committed Vim
files work on their own without Python.

See [engineering and migration notes](ENGINEERING.md) for tests and history.
