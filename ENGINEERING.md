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

Each generated Vim file embeds the engine and works without Python.
The only public names for colourschemes and Lualine themes are
`nebula-drift-omega` and `nebula-drift-rosette`. Keep option identifiers
unchanged. See [the v2 migration guide](MIGRATION.md).

## Baseline

Run from the repository root with Python 3.11+, Vim 9.1 and Neovim 0.11.5.

```sh
python3 tests/check.py
python3 tests/check.py --theme omega
python3 tests/check.py --theme rosette
python3 tests/check.py --nvim-only
```

The default exercises both themes, their independent help and smoke suites,
isolated standalone installs, native package discovery and transitions in
both directions. The native package test generates help tags in a temporary
installation and loads both Lualine modules through Neovim's runtime path.
Explicit theme selection scopes the run to one suite. The combined switch test runs
only in the default and combined Neovim modes. Use the Neovim subset on
Windows and macOS. Keep the editor runtime independent of Python and Node.

Both themes check resolved text against its actual host background, including
both completion rows and all 25 LSP completion kinds in nvim-cmp and blink.cmp.
The RGB minimum is 4.5:1 for tested text in both modes. High contrast raises
the target for primary syntax, diagnostics, line numbers and normal text to
7:1. Omega reserves fg3 for the scroll thumb and ANSI bright black. Rosette
also checks xterm-256. Custom colours and transparent surfaces can change
contrast. Review changes before updating any references.

Both themes check key syntax on the cursor line, 3:1 selection
background differentiation and 6:1 for key RGB syntax groups on the canvas.
The shared RGB audit models protanopia, deuteranopia and tritanopia using
linear RGB matrices. These checks measure contrast under simulation.
They cannot certify that a particular font or colour pair works for everyone.

## Linux integration

The [workflow](.github/workflows/test.yml) pins Neovim and dependencies and
specifies the complete commands. Set NEBULA_PLUGINS to an external
cache directory for the revisions in [ecosystem.lock](tests/ecosystem.lock).
Use a C compiler, Node, clangd, rustc
and rust-analyzer for the parser and local server tests.

```sh
set -e
npm ci --prefix tests/integration --ignore-scripts
export PATH="$PWD/tests/integration/node_modules/.bin:$PATH"
sh tests/ecosystem.sh
export OMEGA_MINI="$NEBULA_PLUGINS/mini.nvim"
for theme in omega rosette; do
  sh tests/$theme/integration/parsers.sh
  nvim --headless -u NONE -i NONE -l tests/$theme/integration/servers.lua
done
for test in tokens screenshots; do
  nvim --headless -u NONE -i NONE -l tests/omega/$test.lua
done
xvfb-run -a gvim -f -Nu NONE -U NONE -n -i NONE -S tests/omega/smoke.vim
python3 tests/frame_stability.py
xvfb-run -a bash scripts/screenshots.sh captures
python3 tests/visual.py captures
```

The GUI tests require GVim, Xvfb, xauth, xdotool, ImageMagick, DejaVu Sans
Mono and Pillow. Keep the two Omega reference grids and the 36 GVim
captures across both themes under review. Preserve per-theme sample paths and asset directories.

The capture script requests 86 columns for a single file and 100 for a
split. After startup, `scripts/capture-ready.vim` waits for the expected
geometry across a redraw. A split needs 49 columns on the left, one divider
and 50 columns on the right. If the layout never settles, capture fails
after 15 seconds.

Once GVim signals readiness, `scripts/capture_frame.py` samples the window
with a 100 ms pause between grabs. It requires three consecutive identical
PNGs with metadata stripped and fails after 20 samples. Only then does
`tests/visual.py` compare the saved frame with the reviewed reference.
A mismatch fails the check without recapturing.

For a pixel mismatch, check the annotated filename and
bounding box, then compare the capture and `.diff.png` in the
`gvim-screenshots` artifact before changing any reference.

### Native terminal gallery

The 64 reference images are captures of the applications themselves. On
Linux we used Alacritty 0.15.1, foot 1.21.0 under Weston, Ghostty 1.4.0,
kitty 0.41.1, Rio 0.6.1 and WezTerm 20240203. On Windows Server 2025 we used
Git for Windows Mintty and Windows Terminal 1.25.3551.0 in portable mode.

Load the matching preset in a clean profile with DejaVu Sans Mono at 13 pt
(17 px in Rio). Use a 52 × 15 grid or a similar 540 × 340 window. Run
`bash samples/shared/terminal.sh Omega 'Dark · High contrast'` with the
matching labels. Capture the terminal content without window chrome or a
mouse pointer. Press a key to exit. Review text, glyphs and both ANSI rows.

Save the PNG under `assets/terminals/<app>/<stem>.png`. Alacritty retains
the original flat paths. Mirror the file under `docs/assets/terminals` and
run `python3 tests/terminal_gallery.py` with Pillow. CI checks the committed
screenshots against the shipped profiles. It does not launch the terminals.
Rio's Vulkan captures match sRGB to Display P3 conversion within one level
per channel on ANSI swatches. All other swatches and all backgrounds must
match exactly. The separate GVim comparison still runs against live renders.

### Neovim plugin screens

`tests/ecosystem.sh` runs ten layouts per variant with pinned plugins. Each
run uses a temporary Git repository, a clean profile and a real Neovim grid.
The tests check visible text, highlights applied by plugins and window
mappings. The Noice command line uses the Linux `script` utility for a TTY.
Run the tests from the repository root with an absolute `NEBULA_PLUGINS`
path. For a single layout, use `python3 tests/plugin_ui.py --scene picker`.

To reproduce the [gallery](docs/plugins.md#plugin-gallery), install Alacritty
and ImageMagick and use a dedicated X11 display after fetching the plugins.

```sh
xvfb-run -a -s '-screen 0 1200x750x24' python3 tests/plugin_ui.py --capture captures/plugins
```

Inspect the screenshots before copying the selected files to both
`assets/plugins/` and `docs/assets/plugins/`. Capture times and cursor
positions can vary. CI checks the plugin windows independently of these PNGs.

## Shared highlighting engine

Edit `src/common/engine.vim` for background selection, high contrast,
transparency and RGB, xterm and special highlight channels. Vim and Neovim
share the plugin links in `src/common/plugins.vim`. The additional links
in `src/common/links.vim` are inserted in the appropriate scope for each
theme. The lifecycle code in `src/common/lifecycle.vim` manages Neovim ANSI
slots, syntax cleanup and theme-specific autocommand groups. It restores
only unchanged terminal slots and defers hidden-buffer cleanup until entry.

Each `src/themes/*.vim` template owns the theme's highlight order, style
and transparency rules, overrides and optional syntax patterns. The generator
fills the engine, plugins and links markers and appends the lifecycle code.
Keep all three markers unique.
Edit the source files and commit both generated outputs.

The split-window captures use the shared Python and JavaScript samples. Keep
the opening parenthesis on line 9 and its partner on line 11 in targets.js.
Compare both panes and the divider when reviewing palette changes.
The ANSI suite checks all 16 slots against the opaque canvas (4.5:1) and
slot 0 against slots 7 and 15 (3:1), including high-contrast overrides.
Use the [shell sample](docs/terminals.md#check-ansi-text) to inspect actual profiles.

CI runs the pinned vimcolorschemes extractor against the plugin with no
user overrides. To reproduce with the checkout specified in the workflow,
run `nvim --headless -u NONE -i NONE -l tests/extractor.lua .deps/extractor`.
The extractor must find exactly the two hyphenated Nebula Drift names and
return the expected dark and light backgrounds with distinct text, strings, comments and keywords. This check
runs locally and does not submit the repository to the website.

## Palette maintenance

Edit [Omega](palettes/omega.toml) or [Rosette](palettes/rosette.toml).
Each file contains dark and light tables with matching role names. Omega
uses RGB strings and Rosette uses RGB plus a fixed xterm index from 16 to
255. Each high_contrast table overrides existing roles. Each ansi table has
eight normal and eight bright entries. Slot values are role names or literal
RGB strings. References follow the active palette in Neovim. Standalone
profiles use the standard dark and light palettes.

```sh
python3 scripts/generate.py
python3 scripts/generate.py --check
python3 tests/check.py
```

Use `--theme omega` or `--theme rosette` to scope generation or verification.
The generator builds the two complete standalone Vim files
and writes 64 terminal presets across Alacritty, kitty, Mintty, Windows
Terminal, Ghostty, WezTerm, foot and Rio. Each has four standard and four
high-contrast profiles. Run `python3 tests/terminal_profiles.py` to compare
the decoded profiles with their source roles. CI also runs foot's native
parser. Selection backgrounds must reach 3:1 against the canvas. Selected
text must reach 4.5:1 where the format allows a separate foreground.
Terminals that choose their own cursor or selection text can render differently.

Commit the TOML and regenerated files together. Review the diff
for profile names, cursor and selection colours and ANSI slot order.
The check command reports missing or stale outputs without rewriting them.
Generation requires Python 3.11+ only during development.
After changing colour roles or the comparison template, run `python3 scripts/compare.py`
to refresh the interactive reference in `docs/assets/compare.html`.

## VS Code and VSCodium

The generator resolves the TOML palettes through `scripts/generators/roles.py`.
Edit `scripts/generators/vscode.py` for workbench keys, TextMate scopes and
semantic tokens. Regenerate all eight JSON files with the usual command.
The combined baseline checks the manifest, resolved colours and simulations.

For extension packaging use Node.js 24 and the lockfile under `tools/vsce`.
The [VSIX guide](docs/vscode.md) covers local packaging. To test a built
extension in disposable profiles on Linux, run from the root:

```sh
xvfb-run -a sh tests/vscode/smoke.sh /absolute/path/to/extension.vsix code
xvfb-run -a sh tests/vscode/smoke.sh /absolute/path/to/extension.vsix codium
```

Set `NEBULA_CAPTURES` to an empty absolute directory to save screenshots with
ImageMagick. Use a dedicated 1180×760 Xvfb display for the reference images.
Run `python3 tests/vscode/visual.py "$NEBULA_CAPTURES"` with Pillow to check the captured colours. Review the editor text before refreshing `assets/vscode/` and
`docs/assets/vscode/`. The reference captures used VS Code 1.143.1.

For TextMate integration run `node tools/vsce/grammars.cjs /path/to/resources/app/extensions /path/to/pascal.tmLanguage`.
The first path points to the installed editor’s built-in grammars. Use the
[Pascal grammar](https://github.com/alefragnani/vscode-language-pascal/blob/a1f5f94a5cbea5de71f18334d2b253919c113f0a/syntaxes/pascal.tmLanguage)
at that revision. This checks the samples with both standard and enhanced palettes.

## Release automation

Keep dependency revisions pinned. The [checks workflow](.github/workflows/test.yml)
runs Linux, Windows, macOS and visual tests before packaging. Branch pushes,
pull requests and manual runs build the seven-day `nebula-drift-preview`
artifact. The verification job downloads it and runs the editor baseline
from a fresh installation. A manual run on a tag also produces a preview.

### macOS runner capacity

If GitHub cannot assign a hosted macOS ARM64 runner, `retry-macos.yml`
can request up to two retries (three attempts total, including manual attempts).
It listens for completed **Nebula Drift checks** runs. It uses the default
branch's script, never a pull request checkout or artifact.

A retry requires an unassigned macOS job with no steps, both GitHub annotations
for capacity and runner acquisition, successful Linux, Windows and visual jobs,
and skipped packaging, publication and verification. The script checks that
the failed attempt is still current. GitHub reruns only that job and its
dependents. The package job still requires every platform to pass.

If capacity stays unavailable or GitHub changes its annotations, inspect the
original run. Use **Re-run jobs** on the macOS job after confirming no tests
started. A successful retry workflow only means the decision completed.
Check **Nebula Drift checks** for the actual result. Run
`python3 tests/retry_macos.py` to test the policy without GitHub access.

### Local rehearsal

Use Python 3.11+, Git, tar, Node.js 24, Vim and Neovim. Packaging reads committed files
from HEAD, so commit intended runtime changes before rehearsing.

```sh
npm ci --prefix tools/vsce --ignore-scripts
python3 tests/release.py
tmp=$(mktemp -d)
python3 scripts/release.py build "$tmp/assets" --tag v2.6.0
python3 scripts/release.py verify "$tmp/assets" --tag v2.6.0
```

These commands do not create a Git tag or contact GitHub. Omit both
`--tag` options to rehearse the preview. Build into a new directory.

### Publishing a stable release

Only a push of a stable `vMAJOR.MINOR.PATCH` tag publishes. Each component
is a non-negative decimal integer without leading zeros. Other `v*` tags,
including prereleases, fail validation. Tag deletions cannot publish.

1. Set the version in `editors/vscode/package.json` to the intended release
   without the leading `v`. Confirm repository visibility matches the intended
   audience. A private
   repository restricts release downloads to users with access. Confirm
   the intended commit on main has passed checks. Review the
   migration guide and preview files. Make sure the version is unused.
2. When ready to publish, tag the reviewed commit and push only that tag.
   For example, `git tag -a v2.6.0 <commit> -m "Nebula Drift v2.6.0"`
   followed by `git push origin refs/tags/v2.6.0` triggers publication.
3. Follow the tag run through **verify**. Only **publish** gets write access.
   It checks the manifest digest from the build, the file checksums and
   the remote tag's commit, then creates a GitHub Release with generated
   notes and the three ZIPs, two standalone Vim files, VSIX and SHA256SUMS.
4. Verification downloads the published assets with the read-only GitHub
   token, validates the original digest and every file against the tested
   commit, then reruns `tests/check.py` with both editors on the extracted
   plugin and presets. The tests and samples come from the tagged commit.

If verification fails after publication, the release remains visible.
Inspect the failed step and retry that job for transient download failures.
Do not move a published tag or replace its files. Use a new patch version
for corrections. Re-running publication cannot overwrite an existing release.

## Native editor themes

Edit the role mappings in `scripts/generators/native.py` and run
`python3 scripts/generate.py`. The KDE files serve both Kate and KDevelop.
Run `python3 tests/native.py` for cross-editor agreement and contrast checks.
The editors ZIP includes the installation guide, its screenshots and all 48 files.

For Emacs, Geany and Micro, open the same `samples/omega/python.py` with
DejaVu Sans Mono at 13 pt, line numbers and a highlighted first line.
Use a clean graphical Emacs session, a Geany profile without the sidebar
or message pane, and Micro with true colour in Alacritty. Save each window
under `assets/editors/<editor>/<stem>.png` using the Helix filename stem.
Mirror the images under `docs/assets/editors/`. Run `python3 tests/native_visual.py`
to check all 24 references and `emacs -Q --batch -l tests/emacs.el` to test
loading and disabling every Emacs theme.

For visual verification, use the [installation guide](docs/editors.md) in isolated
profiles. Open `samples/omega/python.py` in each host at the top of the file with
syntax highlighting on, at least 22 lines visible and no dialogs. Save lossless
window captures as `<editor>-<theme-stem>.png`, for example
`kate-nebula-drift-omega-dark-hc.png`. Use the editor names `zed`, `helix`,
`kate` and `kdevelop` and the eight Helix filename stems.
Run `python3 tests/native_visual.py captures` with Pillow. Inspect the layout
and syntax manually before updating the four examples in both `assets/editors/`
and `docs/assets/editors/`.
