# Nebula Drift changelog

## [v2.6.0](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.6.0) — 2027-01-01

- Added all eight Omega and Rosette variants to GNU Emacs, Geany and Micro. The [editors ZIP](https://github.com/ikelaiah/nebula-drift/releases/download/v2.6.0/nebula-drift-editors-v2.6.0.zip) includes 48 theme files for seven editors.
- Added [24 native screenshots and installation instructions](docs/editors.md) and an editor selector in the [interactive comparison](https://ikelaiah.github.io/nebula-drift/assets/content/assets/compare.html).
- Added checks for theme generation, Emacs activation, Micro cursor lines, Geany selection colours and screenshot palettes.

## [v2.5.1](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.5.1) — 2027-01-01

- Added 56 native screenshots to complete the [terminal gallery](docs/terminals.md#terminal-gallery). The terminal ZIP includes all 64 captures for offline viewing.
- Added a terminal selector to the [interactive comparison](https://ikelaiah.github.io/nebula-drift/assets/content/assets/compare.html). Compare the same Bash sample across eight terminals alongside GVim.
- Added checks for missing or repeated screenshots, background colours and all 1,024 ANSI swatches. The themes and presets are unchanged.

## [v2.5.0](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.5.0) — 2027-01-01

- Added Ghostty, WezTerm, foot and Rio profiles and high-contrast options for Alacritty, kitty, Mintty and Windows Terminal. The [terminal ZIP](https://github.com/ikelaiah/nebula-drift/releases/download/v2.5.0/nebula-drift-terminals-v2.5.0.zip) includes 64 profiles and an illustrated guide. Existing standard profiles are unchanged.
- Added an [interactive comparison and colour reference](https://ikelaiah.github.io/nebula-drift/assets/content/assets/compare.html) with GVim and Alacritty screenshots for all eight variants.
- Added checks for terminal profile formats, ANSI order, cursor and selection contrast, and archive contents.
- Fixed intermittent GVim screenshots taken during resize or repaint. The checks still reject visual differences at the original thresholds.

- Added an editor compatibility table, installation links, contribution and security guides, and issue forms for bugs, accessibility and editor requests.
- Added weekly dependency updates and automated checks for documentation links and heading anchors.

## [v2.4.0](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.4.0) — 2026-12-31

- Added Neovim highlights for Oil, Trouble, Snacks, Noice, mini.files and mini.pick to both schemes. These plugins remain optional.
- Replaced the historical README examples with a [plugin gallery](docs/plugins.md#plugin-gallery) comparing the same project in all eight variants.
- Added tests for ten plugin layouts in every variant, including NERDTree, Telescope, Gitsigns and nvim-cmp. The contrast checks now cover file links, diagnostic details, selected rows and notifications.

## [v2.3.1](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.3.1) — 2026-12-31

- Improved split dividers in Omega and classic Vim Rosette. Omega Light uses a deeper amber for matching brackets.
- Adjusted neutral ANSI slots for Neovim, VS Code, VSCodium, Zed and all 16 terminal presets. Reimport external presets to update existing profiles.
- Added eight [split-window comparisons](docs/contrast.md#split-windows) and links to the four [live previews](https://vimcolorschemes.com/r/ikelaiah/nebula-drift).
- Added checks for terminal and split contrast, malformed settings, preview syntax colours, documentation links and release filenames.

## [v2.3.0](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.3.0) — 2026-12-30

- Added all eight Omega and Rosette variants to Zed, Helix, Kate and KDevelop. Each palette has dark, light and high-contrast options.
- Bundled 24 native theme files in the [editors ZIP](https://github.com/ikelaiah/nebula-drift/releases/download/v2.3.0/nebula-drift-editors-v2.3.0.zip) with an [illustrated installation guide](docs/editors.md). Kate and KDevelop share one set of files.
- Added checks for palette consistency, syntax contrast and rendered colours across the four editors. Generated files now keep consistent line endings on Windows.

## [v2.2.0](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.2.0) — 2026-12-30

- Added a VS Code and VSCodium extension with all eight Omega and Rosette variants. It includes TextMate and semantic token styles, workbench and terminal colours, and high-contrast support.
- Added a shared colour mapping, VSIX packaging and checks against the committed palettes and extension files.

## [v2.1.0](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.1.0) — 2026-12-30

- Omega now uses warm neutral punctuation, sienna operators and gold character literals. Bold gold escapes stand out inside strings. Highlighting follows the tokens supplied by Vim syntax, Tree-sitter or the language server.
- Omega uses a more visible cursor line in all four variants. Comments have stronger contrast in both standard palettes. Dark Omega also brightens types, members, numbers and operators. The four dark terminal presets reflect the revised ANSI colours.
- Both themes now check key syntax on the canvas and cursor line under three colour-vision simulations. New Omega JavaScript screenshots cover all four variants.
- The new [searchable documentation](https://ikelaiah.github.io/nebula-drift/) covers installation, theme comparisons, configuration, terminal presets and troubleshooting. The Style menu lets readers switch between Classic, Paper, E-ink and Glassmorphic.

## [v2.0.1](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.0.1)

- Rosette distinguishes punctuation, operators and escapes across all four variants. Added independent `punctuation` and `escape` overrides.
- Improved Rosette's selection and cursor-line visibility and added colour-vision simulations. Omega was unchanged.

## [v2.0.0](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.0.0)

- Combined Omega and Rosette in one plugin with shared highlighting, help, Lualine support, standalone Vim files and 16 terminal presets.
- **Breaking change** for Rosette users. Rename the colourscheme and Lualine theme to `nebula-drift-rosette`. Option names keep their underscores.
- Omega follows `background` by default. Its terminal profiles moved from `terminal/` to `terminals/`. See the [migration guide](MIGRATION.md).

## Earlier releases

The [Omega v1 changelog](CHANGELOG-omega.md) and [Rosette v1 changelog](CHANGELOG-rosette.md) preserve the independent release histories.
