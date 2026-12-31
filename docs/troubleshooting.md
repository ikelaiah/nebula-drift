# Troubleshooting

Start with `:echo g:colors_name` and `:set background? termguicolors?`. These show which scheme and display settings the editor actually uses.

## E185 cannot find colour scheme

Run these commands in a fresh session.

```vim
:echo getcompletion('nebula', 'color')
:echo globpath(&runtimepath, 'colors/nebula-drift-omega.vim')
:set packpath?
```

For Rosette, change the filename to `nebula-drift-rosette.vim`. If the list is empty, check the [package directory structure](install.md#install-a-native-package). A common cause is an extra ZIP directory between the package and `colors/`. With a plugin manager, load Nebula Drift before running `colorscheme`.

If a manual command works after startup, check your configuration order. If the old underscore name appears, [look for v1 files](upgrade.md#find-duplicate-copies).

## The wrong palette loads

- **Omega stays dark or light.** Run `:let g:nebula_drift_omega_style = 'auto'` and `:colorscheme nebula-drift-omega`. Then change `background`.
- **Another theme takes over.** Run `:verbose set background?` and `:verbose highlight Normal` to identify the last change.
- **Colours look washed out.** Check true-colour support along the entire terminal path, including any multiplexer. Try Rosette with `:set notermguicolors` in a 256-colour terminal.

## Help returns E149

Standalone files do not include help. With a full install, run `:echo globpath(&runtimepath, 'doc/nebula-drift-*.txt')`. If the files appear, run `:helptags` with the absolute path to their containing directory, then retry `:help nebula-drift-rosette`.

## A symbol has an unexpected colour

In Vim, put the cursor on the symbol and run this command to inspect the resolved syntax group.

```vim
:echo synIDattr(synIDtrans(synID(line('.'), col('.'), 1)), 'name')
```

In Neovim, use `:Inspect` to include Tree-sitter and semantic tokens. Try disabling [heuristic syntax](options.md#shared-switches) and reload the theme before changing highlight groups.

## Report a reproducible problem

Include the editor version, terminal or GUI, scheme name, background, contrast setting, filetype and a short code sample. Mention whether you use Vim syntax, Tree-sitter or an LSP client. Remove private paths and project data before sharing screenshots in [the issue forms](https://github.com/ikelaiah/nebula-drift/issues/new/choose).
