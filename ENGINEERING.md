# Nebula Drift development

## Source history

The import commit 31facef31e1558e85af2c70cdb12e05468e5a4aa has two parents.
Its imports/omega and imports/rosette trees preserve the corresponding
source trees exactly. The next commit moves files into the shared layout.
Both projects use the same MIT licence. The original repositories retain
their releases. Source tag names in the migration bundle are qualified
with omega/ or rosette/ to avoid collisions.

| Project | Import tip | History |
|---|---|---|
| Omega v1.5.1 | [4348c2e](https://github.com/ikelaiah/nebula-drift-omega/commit/4348c2e1ea7a08742263a40291b2dff9e3e5d8bf) | [Changes](CHANGELOG-omega.md) |
| Rosette v1.5.0 | [dd4df61](https://github.com/ikelaiah/nebula-drift-rosette/commit/dd4df611f551a438e9c230b7ccf76fe21d640155) | [Changes](CHANGELOG-rosette.md) |

Both standalone themes are self-contained. Rosette's legacy Vimscript entry
point loads its sibling and preserves the requested alias. Keep the two
palette implementations separate during the coexistence phase.

## Baseline

Run from the repository root with Python 3.11+, Vim 9.1 and Neovim 0.11.5.

```sh
python3 tests/check.py
python3 tests/check.py --theme omega
python3 tests/check.py --theme rosette
python3 tests/check.py --nvim-only
```

The default exercises both themes, their independent help and smoke suites,
isolated standalone installs, and transitions in both directions. Explicit
theme selection scopes the run to one suite. The combined switch test runs
only in the default and combined Neovim modes. Use the Neovim subset on
Windows and macOS. Keep the editor runtime independent of Python and Node.

Both palettes check 17 common resolved highlights at 4.5:1 in standard mode.
Omega permits 3:1 for fg3 in standard mode. High contrast targets 7:1 for
primary text. Rosette also checks xterm-256. User overrides and transparent
surfaces can affect contrast. Review changes before updating any references.

## Linux integration

The [workflow](.github/workflows/test.yml) pins Neovim and dependencies and
specifies the complete commands. Set OMEGA_PLUGINS and ROSETTE_PLUGINS to
external cache directories. Set OMEGA_MINI and OMEGA_GITSIGNS to the pinned
mini.nvim and gitsigns.nvim checkouts. Use a C compiler, Node, clangd, rustc
and rust-analyzer for the parser and local server tests.

```sh
set -e
npm ci --prefix tests/integration --ignore-scripts
export PATH="$PWD/tests/integration/node_modules/.bin:$PATH"
for theme in omega rosette; do
  sh tests/$theme/ecosystem.sh
  sh tests/$theme/integration/parsers.sh
  nvim --headless -u NONE -i NONE -l tests/$theme/integration/servers.lua
done
for test in tokens plugins screenshots; do
  nvim --headless -u NONE -i NONE -l tests/omega/$test.lua
done
xvfb-run -a gvim -f -Nu NONE -U NONE -n -i NONE -S tests/omega/smoke.vim
xvfb-run -a bash scripts/screenshots.sh captures
python3 tests/rosette/visual.py captures
```

The GUI tests require GVim, Xvfb, xauth, xdotool, ImageMagick, DejaVu Sans
Mono and Pillow. Keep the two Omega reference grids and the 16 Rosette
captures under review. Preserve per-theme sample paths and asset directories.

## Maintenance

Refresh Rosette with `python3 scripts/generate.py` after editing palette.toml.
For Omega use `UPDATE_TERMINAL=1 nvim --headless -u NONE -i NONE -l tests/omega/terminal.lua`.
Inspect the diffs for all 16 presets. Keep test dependency revisions pinned.
The read-only workflow only builds preview archives after Linux, Windows,
macOS and visual checks pass. Release publication is disabled during migration.
