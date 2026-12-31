# Contribute

For bug reports, accessibility feedback and editor requests, [choose an issue form](https://github.com/ikelaiah/nebula-drift/issues/new/choose). Read the [contribution guide](https://github.com/ikelaiah/nebula-drift/blob/main/CONTRIBUTING.md) before opening a pull request.

Work from the repository root. The editor runtime is self-contained. Before running release tests, use Node.js 24 and run `npm ci --prefix tools/vsce --ignore-scripts`. For development, use Python 3.11 or newer, Vim 9.1 and Neovim 0.11.5.

## Change a colour

1. Edit `palettes/omega.toml` or `palettes/rosette.toml`. Keep the dark and light role names aligned. Rosette pairs RGB colours with fixed xterm indices from 16 through 255.
2. Update `src/themes/` for theme-specific links or `src/common/` for shared behaviour. The generator embeds shared code into both standalone files.
3. Regenerate and check the outputs.

```sh
python3 scripts/generate.py
python3 scripts/generate.py --check
python3 tests/check.py
```

Review `git diff` for the standalone files, native editor themes and affected terminal profiles. Commit the sources and generated outputs together. Avoid hand-editing the generated files in `colors/`.

## Check a change

For a focused run, use `python3 tests/check.py --theme omega` or `--theme rosette`. Run the combined suite before submitting so installation, theme switching and preference handling are covered. Use `python3 tests/check.py --nvim-only` on Windows and macOS.

Compare standard and high-contrast screenshots in both background modes. Check the same sample before and after the change. Review any changed pixels before replacing references. The [engineering guide](https://github.com/ikelaiah/nebula-drift/blob/main/ENGINEERING.md) covers pinned plugins, live language servers, GVim captures and release rehearsal.

## Build these guides

Install [DocSprout](https://github.com/ikelaiah/docsprout) in a Python virtual environment. The following commands use the version tested with this site.

```sh
python3 -m pip install "https://github.com/ikelaiah/docsprout/archive/refs/tags/v1.22.0.zip"
docsprout check
docsprout audit --writing --strict
docsprout build --manual --offline-archive build/nebula-drift-docs.zip
```

Open `build/docs-site/index.html` or run `docsprout serve` for live editing. Register new pages in `docs/layout.json`. DocSprout requires local images inside the documentation directory. After reviewing a changed screenshot in `assets/`, refresh the matching file under `docs/assets/` and run `python3 tests/release.py` to check for differences.

Keep the Markdown guides in `docs/` and editor help in `doc/`.
