![A gold spacecraft crosses from a teal ringed planet to a violet nebula](docs/assets/nebula-drift.webp)

# Nebula Drift

[![Theme checks](https://github.com/ikelaiah/nebula-drift/actions/workflows/test.yml/badge.svg?branch=main)](https://github.com/ikelaiah/nebula-drift/actions/workflows/test.yml)
[![Latest release](https://img.shields.io/github/v/release/ikelaiah/nebula-drift?color=416f80)](https://github.com/ikelaiah/nebula-drift/releases/latest)
[![Documentation](https://img.shields.io/badge/docs-installation_guide-694095)](https://ikelaiah.github.io/nebula-drift/)
[![MIT licence](https://img.shields.io/badge/licence-MIT-006477)](LICENSE)

**Omega** pairs amber and teal with deep blue-green or warm cream.
**Rosette** pairs violet and gold with plum or soft white.
Both come in dark and light, each with a high-contrast option.

[Compare the eight variants](docs/index.md) · [Customise colours](docs/options.md) · [Troubleshoot](docs/troubleshooting.md) · [Contribute](CONTRIBUTING.md) · [Report a security concern](SECURITY.md)

## Choose your editor

| Editor | Compatibility | Installation |
|---|---|---|
| Vim and Neovim | Tested with Vim 9.1 and Neovim 0.11.5. Omega needs true colour. Rosette also supports xterm-256. | [Plugin or standalone Vim file](docs/install.md) |
| VS Code and VSCodium | VS Code API 1.85 or newer | [Install the VSIX](docs/vscode.md#install-the-vsix) |
| GNU Emacs | Graphical Emacs 30.1 | [Load a custom theme](docs/editors.md#gnu-emacs) |
| Geany | Geany 2.0 colour schemes | [Install the configuration files](docs/editors.md#geany) |
| Micro | Micro 2.0.14 in a true-colour terminal | [Select a colour scheme](docs/editors.md#micro) |
| Zed | Native JSON themes | [Copy the theme files](docs/editors.md#zed) |
| Helix | TOML themes and a true-colour terminal | [Install and select a theme](docs/editors.md#helix) |
| Kate and KDevelop | Shared KDE syntax highlighting themes | [Install once for both editors](docs/editors.md#kate-and-kdevelop) |

[Match your terminal](docs/terminals.md) with [eight variants](#terminal-presets) for each of eight terminals.

## Compare Omega and Rosette

| Omega | Rosette |
|---|---|
| ![Omega dark](assets/omega/dark/py.png) | ![Rosette dark](assets/rosette/dark/py.png) |
| ![Omega light](assets/omega/light/py.png) | ![Rosette light](assets/rosette/light/py.png) |

[![vimcolorschemes previews](https://img.shields.io/badge/vimcolorschemes-4%20previews-416f80)](https://vimcolorschemes.com/r/ikelaiah/nebula-drift) · [Omega dark](https://vimcolorschemes.com/r/ikelaiah/nebula-drift?colorscheme=nebula-drift-omega&background=dark) · [Omega light](https://vimcolorschemes.com/r/ikelaiah/nebula-drift?colorscheme=nebula-drift-omega&background=light) · [Rosette dark](https://vimcolorschemes.com/r/ikelaiah/nebula-drift?colorscheme=nebula-drift-rosette&background=dark) · [Rosette light](https://vimcolorschemes.com/r/ikelaiah/nebula-drift?colorscheme=nebula-drift-rosette&background=light)

**[Nebula Drift v2.6.0](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.6.0)**
adds **GNU Emacs, Geany and Micro** in all eight variants.
[Browse 24 native screenshots](docs/editors.md#editor-gallery) or
[switch editors in the interactive comparison](https://ikelaiah.github.io/nebula-drift/assets/content/assets/compare.html).
Upgrading from v1? Follow the
[migration guide](MIGRATION.md) before updating Rosette.

## Native editor themes

[Download the editors ZIP](https://github.com/ikelaiah/nebula-drift/releases/download/v2.6.0/nebula-drift-editors-v2.6.0.zip) and
[follow the illustrated guide](docs/editors.md). Choose your editor’s folder after extracting the ZIP. Kate and KDevelop share the KDE files.

| Emacs · Omega Dark | Geany · Rosette Light | Micro · Omega Light High Contrast |
|---|---|---|
| ![Emacs with Omega Dark](assets/editors/emacs/nebula-drift-omega-dark.png) | ![Geany with Rosette Light](assets/editors/geany/nebula-drift-rosette-light.png) | ![Micro with Omega Light High Contrast](assets/editors/micro/nebula-drift-omega-light-hc.png) |

| Omega Dark in Zed | Rosette Light in Helix |
|---|---|
| ![Omega Dark in Zed](assets/editors/zed.png) | ![Rosette Light in Helix](assets/editors/helix.png) |

## VS Code and VSCodium

The v2.6.0 extension includes all eight variants, workbench colours, TextMate
and semantic highlighting, Git decorations and integrated terminal colours.
[Install the VSIX and compare screenshots](docs/vscode.md). In the Command
Palette, choose **Preferences: Color Theme** and search for **Nebula Drift**.
The extension contains no executable code.

| Omega in VS Code | Rosette in VS Code |
| --- | --- |
| ![Dark Omega in VS Code](assets/vscode/omega-dark.png) | ![Dark Rosette in VS Code](assets/vscode/rosette-dark.png) |

## Installation

### Vim and Neovim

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

Omega uses warm neutral punctuation, sienna operators and gold character
literals. Escapes are bold gold when the syntax engine recognises them.

<details>
<summary>Compare Omega’s punctuation, cursor line and escapes</summary>

| Standard | High contrast |
|---|---|
| ![Dark Omega JavaScript](assets/omega/dark/js.png) | ![Dark high-contrast Omega JavaScript](assets/omega/dark/js-hc.png) |
| ![Light Omega JavaScript](assets/omega/light/js.png) | ![Light high-contrast Omega JavaScript](assets/omega/light/js-hc.png) |

</details>

### Rosette

Rosette supports true colour and xterm-256. Choose `background=light` for light mode.

```vim
set background=dark
colorscheme nebula-drift-rosette
```

Rosette uses lavender-grey for punctuation, orange for operators and warm
gold for character literals and escapes. Escapes also use bold. Your syntax
engine determines which tokens receive these colours. Vim syntax and
Tree-sitter can recognise different parts of the same expression.

<details>
<summary>Compare Rosette’s punctuation, cursor line and small glyphs</summary>

| Standard | High contrast |
|---|---|
| ![Dark JavaScript with operators and escapes](assets/rosette/dark/js.png) | ![Dark high-contrast JavaScript](assets/rosette/dark/js-hc.png) |
| ![Light JavaScript with operators and escapes](assets/rosette/light/js.png) | ![Light high-contrast JavaScript](assets/rosette/light/js-hc.png) |

Open the [symbol sample](samples/rosette/symbols.js) in your editor to
compare `0 O o`, `1 l I |` and `rn m` at your usual font size. Glyph shapes
depend on the font.

</details>

Both themes support high contrast and transparency. For custom colours,
Omega uses a `ColorScheme` hook and Rosette accepts RGB and xterm pairs.
[Compare the configuration examples](docs/options.md). To leave Neovim's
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

Both themes target at least 6:1 for key syntax on the default true-colour
canvas and 3:1 between the selection and editor backgrounds. In Rosette, set
`punctuation` or `escape` in `g:nebula_drift_rosette_colors` to customise
these roles independently. Existing `violet` and `orange` overrides still
control functions and operators.

[Compare standard and high-contrast themes and inspect colour codes](https://ikelaiah.github.io/nebula-drift/assets/content/assets/compare.html).

Both themes provide highlights for these optional integrations.

- **Completion and diagnostics** – nvim-cmp, blink.cmp, coc.nvim, Trouble and Neovim LSP.
- **Files and navigation** – Telescope, fzf, which-key.nvim, Neo-tree, nvim-tree, NERDTree, Oil, mini.files, mini.pick and the Snacks picker and explorer.
- **Git** – Gitsigns, GitGutter, Signify, Fugitive and mini.diff.
- **Editor UI** – Lualine, mini.statusline, vim-illuminate, vim-indent-guides, Noice and the Snacks notifier.

Completion colours cover all 25 LSP item kinds in nvim-cmp and blink.cmp.
See the theme help for fzf colour mappings and indent guide settings.

### Split windows and matching brackets

The cursor is on the opening parenthesis on line 9. Look for its partner on
line 11 and the divider between the Python and JavaScript panes.
[Compare all eight GVim screenshots](docs/contrast.md#split-windows).

| Omega Light | Rosette Dark |
|---|---|
| ![Omega Light split windows](assets/omega/light/split.png) | ![Rosette Dark split windows](assets/rosette/dark/split.png) |

### Neovim plugins

Oil shows a broken link to `lost.csv` and a working link to `data/stars.csv`.
Gitsigns marks the edit on line 6. Trouble lists three diagnostics with
letter markers for severity.

| Omega Dark | Rosette Light |
|---|---|
| ![Omega Dark with Oil and Trouble](assets/plugins/omega-dark-workbench.png) | ![Rosette Light with Oil and Trouble](assets/plugins/rosette-light-workbench.png) |

[See all eight variants and compare pickers, notifications and command menus](docs/plugins.md#plugin-gallery).

## Terminal presets

[Compare the terminal screenshots](docs/terminals.md#terminal-gallery) or
[open the installation guide](docs/terminals.md). Each terminal has Omega and
Rosette in dark and light, with standard and high contrast. Add `-hc` before
the extension for high contrast, for example `omega-dark-hc.toml`.

| Terminal | Preset | Where to use it |
|---|---|---|
| [Alacritty](terminals/alacritty) | TOML | Import in `alacritty.toml` |
| [foot](terminals/foot) | INI | Include in `foot.ini` |
| [Ghostty](terminals/ghostty) | No extension | Copy to `themes/` and set `theme` |
| [kitty](terminals/kitty) | CONF | Include in `kitty.conf` |
| [Mintty and Git Bash](terminals/mintty) | MINTTYRC | Merge colour entries into `~/.minttyrc` |
| [Rio](terminals/rio) | TOML | Copy to `themes/` and set `theme` |
| [WezTerm](terminals/wezterm) | TOML | Copy to `colors/` and set `color_scheme` |
| [Windows Terminal](terminals/windows-terminal) | JSON | Add to `schemes` and set `colorScheme` |

## Release downloads

Choose the files you need from the [v2.6.0 release](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.6.0).

| File | Contents |
|---|---|
| `nebula-drift-v2.6.0.zip` | Both themes, Lualine, Vim help, licence and migration guide |
| `nebula-drift-terminals-v2.6.0.zip` | 64 terminal presets, installation guide, 64 screenshots and licence |
| `nebula-drift-omega.vim` | Standalone Omega colourscheme |
| `nebula-drift-rosette.vim` | Standalone Rosette colourscheme |
| `nebula-drift-v2.6.0.vsix` | Eight themes for VS Code and VSCodium |
| `nebula-drift-editors-v2.6.0.zip` | 48 theme files for seven editors, illustrated guide and licence |
| `SHA256SUMS` | SHA-256 checksums for the six files above |

To verify a complete download, place all seven files in one directory and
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
