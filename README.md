# Nebula Drift

Two colour schemes for Vim and Neovim. Omega pairs amber and teal with
deep blue-green or warm cream backgrounds. Rosette pairs violet and gold
with plum or soft white backgrounds. Both include high-contrast variants.

**[Nebula Drift v2.0.0](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.0.0)**
brings Omega and Rosette together in one plugin. Upgrading from v1?
Read the [migration guide](MIGRATION.md) before updating Rosette.

| Omega | Rosette |
|---|---|
| ![Omega dark](assets/omega/dark/py.png) | ![Rosette dark](assets/rosette/dark/py.png) |
| ![Omega light](assets/omega/light/py.png) | ![Rosette light](assets/rosette/light/py.png) |

## Installation

Install `ikelaiah/nebula-drift` once with your plugin manager. Remove older
copies of the individual plugins to avoid duplicate runtime files.
For example, add this line inside your vim-plug configuration and run
`:PlugInstall`.

```vim
Plug 'ikelaiah/nebula-drift'
```

### Manual installation

Choose a directory for your editor. These paths assume the default Linux
or macOS configuration.

| Editor | Full plugin ZIP | Standalone Vim file |
|---|---|---|
| Vim | `~/.vim/pack/nebula/start/nebula-drift/` | `~/.vim/colors/` |
| Neovim | `~/.local/share/nvim/site/pack/nebula/start/nebula-drift/` | `~/.config/nvim/colors/` |

- **Full plugin** — Extract the plugin ZIP so `colors/`, `doc/` and `lua/`
  sit directly inside `nebula-drift/`. Restart the editor, then run
  `:helptags /path/to/nebula-drift/doc` with the actual path.
- **Standalone** — Copy either file from [colors](colors) into the
  standalone directory. This installs the colourscheme without help or Lualine.

For custom locations or Windows, use `:set packpath?` to find a package
root and append `pack/nebula/start/nebula-drift/`.

## Choosing a theme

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

For Neovim with Lua, place the following after plugin setup and change the
last line to select the other theme.

```lua
vim.opt.termguicolors = true
vim.o.background = 'dark'
vim.cmd.colorscheme('nebula-drift-omega')
```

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

<details>
<summary>Compare high-contrast variants</summary>

| Omega | Rosette |
|---|---|
| ![Omega dark high contrast](assets/omega/dark/py-hc.png) | ![Rosette dark high contrast](assets/rosette/dark/py-hc.png) |
| ![Omega light high contrast](assets/omega/light/py-hc.png) | ![Rosette light high contrast](assets/rosette/light/py-hc.png) |

</details>

Both themes provide highlights for these optional integrations.

- **Completion and diagnostics** – nvim-cmp, blink.cmp, coc.nvim and Neovim LSP.
- **Files and navigation** – Telescope, fzf, which-key.nvim, Neo-tree, nvim-tree and NERDTree.
- **Git** – Gitsigns, GitGutter, Signify, Fugitive and mini.diff.
- **Editor UI** – Lualine, mini.statusline, vim-illuminate and vim-indent-guides.

Completion colours cover all 25 LSP item kinds in nvim-cmp and blink.cmp.
See the theme help for fzf colour mappings and indent guide settings.

### Plugin examples from v1

| Omega | Rosette |
|---|---|
| ![Omega plugins in dark mode](assets/omega/plugins-dark.png) | ![Rosette Git changes in dark mode](assets/rosette/dark/git.png) |
| ![Omega plugins in light mode](assets/omega/plugins-light.png) | ![Rosette Git changes in light mode](assets/rosette/light/git.png) |

The original [Omega gallery](https://github.com/ikelaiah/nebula-drift-omega/tree/v1.5.1)
and [Rosette gallery](https://github.com/ikelaiah/nebula-drift-rosette/tree/v1.5.0)
contain additional examples. Use the installation instructions above for the combined plugin.

## Terminal presets

Choose `omega` or `rosette` and `dark` or `light` under [terminals](terminals).
The terminal ZIP contains the same 16 presets. Back up your settings before
merging a profile.

| Terminal | Apply the preset |
|---|---|
| [Alacritty](terminals/alacritty) | Add the TOML file to `general.import` in your Alacritty config. |
| [kitty](terminals/kitty) | Add `include /path/to/omega-dark.conf` to `kitty.conf`, using your chosen file. |
| [Mintty / Git Bash](terminals/mintty) | Merge the colour entries into `~/.minttyrc` and restart Mintty. |
| [Windows Terminal](terminals/windows-terminal) | Add the JSON object to `schemes`, then set your profile's `colorScheme` to its `name`. |

## Release downloads

Choose the files you need from the [v2.0.0 release](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.0.0).

| File | Contents |
|---|---|
| `nebula-drift-v2.0.0.zip` | Both themes, Lualine, Vim help, licence and migration guide |
| `nebula-drift-terminals-v2.0.0.zip` | All 16 terminal presets and licence |
| `nebula-drift-omega.vim` | Standalone Omega colourscheme |
| `nebula-drift-rosette.vim` | Standalone Rosette colourscheme |
| `SHA256SUMS` | SHA-256 checksums for the four files above |

To verify a complete download, place all five files in one directory and
run `sha256sum -c SHA256SUMS` there. On macOS, use `shasum -a 256 -c SHA256SUMS`.
For preview builds, the ZIP filenames use `preview` in place of the version.

## Upgrading from v1

**Breaking change in v2.0.0** — Rosette now uses `nebula-drift-rosette`
for both the colourscheme and Lualine. Replace `nebula_drift_rosette` in
theme selections, `ColorScheme` callbacks and `g:colors_name` comparisons.
Keep underscores in Vimscript and Lua option names. Omega keeps its name.

Follow the [migration guide](MIGRATION.md) or run `:help nebula-drift-migration`
for upgrade steps and instructions for finding old runtime files.

Omega's old `terminal/` path is now `terminals/`.

## Theme sources

[Omega](palettes/omega.toml) and [Rosette](palettes/rosette.toml) use the same
[highlighting engine](src/common). Edit the palettes or the
[theme definitions](src/themes), then run `python3 scripts/generate.py`.
Each generated Vim file includes the engine and works without Python.
CI uses [vimcolorschemes' extractor](https://github.com/vimcolorschemes/extractor.nvim)
to verify that the plugin exposes exactly two schemes and that both
produce dark and light previews.

See [engineering and migration notes](ENGINEERING.md) for tests and history.
