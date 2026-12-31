# Contributing to Nebula Drift

Use the [issue forms](https://github.com/ikelaiah/nebula-drift/issues/new/choose) to report a bug, describe a contrast problem or propose an editor. Check [existing issues](https://github.com/ikelaiah/nebula-drift/issues) first. For sensitive reports, follow the [security policy](SECURITY.md).

## Make a change

1. Fork the unified repository, branch from `main` and keep each pull request focused on one change.
2. For colours, edit `palettes/omega.toml` or `palettes/rosette.toml`. For highlighting, start with `src/` or the relevant editor mapping in `scripts/generators/`.
3. Run `python3 scripts/generate.py` and commit the generated files with their sources. Review the diff for changes to other editors and terminal presets.
4. Include a regression test for a bug. For visual changes, show the same sample before and after, identify the editor and variant, and check both backgrounds and high contrast. Remove private paths and data.

## Check your work

Run from the repository root with Python 3.11 or newer, Vim 9.1 and Neovim 0.11.5.

```sh
python3 scripts/generate.py --check
python3 tests/check.py
```

For a focused run, add `--theme omega` or `--theme rosette` to the second command. On Windows and macOS use `--nvim-only`. For packaging, plugin tests and visual comparisons, see [ENGINEERING.md](ENGINEERING.md).

For documentation, follow the [DocSprout build instructions](docs/contribute.md#build-these-guides). With Lychee installed, check local links, images and heading fragments from the repository root.

```sh
lychee --offline --include-fragments './*.md' './docs/*.md' './editors/vscode/README.md'
```

## Open a pull request

Target `main` in `ikelaiah/nebula-drift`. Explain the user-visible change, link any related issue and list the checks you ran. Mention platforms you could not test. Keep release tags and version bumps separate from routine changes.
