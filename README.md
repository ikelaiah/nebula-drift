# Nebula Drift

Two colour schemes for Vim, Neovim, VS Code, VSCodium, Zed, Helix, Kate and KDevelop. Omega pairs amber and teal with
deep blue-green or warm cream backgrounds. Rosette pairs violet and gold
with plum or soft white backgrounds. Both include high-contrast variants.

**[Nebula Drift v2.3.1](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.3.1)**
makes split windows easier to distinguish, improves matching brackets in
Omega Light and restores visibility to terminal text that blended into the background. Explore the [guides](https://ikelaiah.github.io/nebula-drift/)
or read the [changelog](CHANGELOG.md). Upgrading from v1? Follow the
[migration guide](MIGRATION.md) before updating Rosette.

| Omega | Rosette |
|---|---|
| ![Omega dark](assets/omega/dark/py.png) | ![Rosette dark](assets/rosette/dark/py.png) |
| ![Omega light](assets/omega/light/py.png) | ![Rosette light](assets/rosette/light/py.png) |

[![vimcolorschemes previews](https://img.shields.io/badge/vimcolorschemes-4%20previews-416f80)](https://vimcolorschemes.com/r/ikelaiah/nebula-drift) · [Omega dark](https://vimcolorschemes.com/r/ikelaiah/nebula-drift?colorscheme=nebula-drift-omega&background=dark) · [Omega light](https://vimcolorschemes.com/r/ikelaiah/nebula-drift?colorscheme=nebula-drift-omega&background=light) · [Rosette dark](https://vimcolorschemes.com/r/ikelaiah/nebula-drift?colorscheme=nebula-drift-rosette&background=dark) · [Rosette light](https://vimcolorschemes.com/r/ikelaiah/nebula-drift?colorscheme=nebula-drift-rosette&background=light)

[Documentation](https://ikelaiah.github.io/nebula-drift/) · [Compare themes](docs/index.md) · [Install and verify](docs/install.md) · [Customise colours](docs/options.md) · [Troubleshooting](docs/troubleshooting.md)

## Zed, Helix, Kate and KDevelop

[Download the editors ZIP](https://github.com/ikelaiah/nebula-drift/releases/download/v2.3.1/nebula-drift-editors-v2.3.1.zip) and
[follow the illustrated guide](docs/editors.md). Copy the JSON files for Zed,
the TOML files for Helix or the shared KDE theme files for Kate and KDevelop.

| Omega Dark in Zed | Rosette Light in Helix |
|---|---|
| ![Omega Dark in Zed](assets/editors/zed.png) | ![Rosette Light in Helix](assets/editors/helix.png) |

## VS Code and VSCodium

The v2.3.1 extension includes all eight variants, workbench colours, TextMate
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

### Split windows and matching brackets

The cursor is on the opening parenthesis on line 9. Look for its partner on
line 11 and the divider between the Python and JavaScript panes.
[Compare all eight GVim screenshots](docs/contrast.md#split-windows).

| Omega Light | Rosette Dark |
|---|---|
| ![Omega Light split windows](assets/omega/light/split.png) | ![Rosette Dark split windows](assets/rosette/dark/split.png) |

<details>
<summary>Historical plugin examples from v1</summary>


| Omega | Rosette |
|---|---|
| ![Omega plugins in dark mode](assets/omega/plugins-dark.png) | ![Rosette Git changes in dark mode](assets/rosette/dark/git.png) |
| ![Omega plugins in light mode](assets/omega/plugins-light.png) | ![Rosette Git changes in light mode](assets/rosette/light/git.png) |

The original [Omega gallery](https://github.com/ikelaiah/nebula-drift-omega/tree/v1.5.1)
and [Rosette gallery](https://github.com/ikelaiah/nebula-drift-rosette/tree/v1.5.0)
contain additional examples. Use the installation instructions above for the combined plugin.

</details>

## Terminal presets

Choose `omega` or `rosette` and `dark` or `light` under [terminals](terminals).
The terminal ZIP contains the same 16 presets. Back up your settings before
merging a profile. To pick up the v2.3.1 ANSI changes, reimport your
preset and open a new terminal. The existing profile names are unchanged.
[Check your terminal colours](docs/terminals.md#check-ansi-text).

| Terminal | Apply the preset |
|---|---|
| [Alacritty](terminals/alacritty) | Add the TOML file to `general.import` in your Alacritty config. |
| [kitty](terminals/kitty) | Add `include /path/to/omega-dark.conf` to `kitty.conf`, using your chosen file. |
| [Mintty / Git Bash](terminals/mintty) | Merge the colour entries into `~/.minttyrc` and restart Mintty. |
| [Windows Terminal](terminals/windows-terminal) | Add the JSON object to `schemes`, then set your profile's `colorScheme` to its `name`. |

## Release downloads

Choose the files you need from the [v2.3.1 release](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.3.1).

| File | Contents |
|---|---|
| `nebula-drift-v2.3.1.zip` | Both themes, Lualine, Vim help, licence and migration guide |
| `nebula-drift-terminals-v2.3.1.zip` | All 16 terminal presets and licence |
| `nebula-drift-omega.vim` | Standalone Omega colourscheme |
| `nebula-drift-rosette.vim` | Standalone Rosette colourscheme |
| `nebula-drift-v2.3.1.vsix` | Eight themes for VS Code and VSCodium |
| `nebula-drift-editors-v2.3.1.zip` | Zed, Helix, Kate and KDevelop themes, illustrated guide and licence |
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
