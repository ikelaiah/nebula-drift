# Upgrading to Nebula Drift v2.0.0

Omega and Rosette now ship together in `ikelaiah/nebula-drift`. Rosette's
underscore aliases for the colourscheme and Lualine have been removed.
Omega keeps its name. Both themes keep their existing option names.

## 1. Replace the old installation

- **Plugin manager** — Replace either or both individual repository entries
  with one entry for `ikelaiah/nebula-drift`. Sync your plugins and remove
  the old installations using your manager.
- **Manual installation** — Remove old copies of `colors/nebula_drift_rosette.vim`
  and `lua/lualine/themes/nebula_drift_rosette.lua` from your runtime directories.
  Extracting a ZIP over an older installation can leave these files behind.
  Extract the full plugin ZIP under a user directory listed by
  `:set packpath?`, in `pack/nebula/start/nebula-drift/`. Check that
  `colors/`, `doc/` and `lua/` are directly inside `nebula-drift/`.
  Restart and run `:helptags /path/to/nebula-drift/doc` using the actual path.
- **Standalone colourscheme** — Copy `colors/nebula-drift-omega.vim` or
  `colors/nebula-drift-rosette.vim` into your own `colors/` directory.
  Install the full plugin for Lualine and Vim help.

## 2. Update theme selections and callbacks

| Setting | v1 | v2 |
|---|---|---|
| Rosette command | `colorscheme nebula_drift_rosette` | `colorscheme nebula-drift-rosette` |
| Lualine theme | `'nebula_drift_rosette'` | `'nebula-drift-rosette'` |
| Event pattern | `ColorScheme nebula_drift_rosette` | `ColorScheme nebula-drift-rosette` |
| Omega command | `colorscheme nebula-drift-omega` | Unchanged |

Check key mappings, startup scripts and comparisons with `g:colors_name`
or `vim.g.colors_name` too. Leave settings like
`g:nebula_drift_rosette_high_contrast` and `vim.g.nebula_drift_omega_style`
unchanged. A global search and replace would rename those settings.

For example, a Neovim configuration using Rosette and Lualine can use

```lua
vim.o.background = 'dark'
vim.g.nebula_drift_rosette_high_contrast = 1
vim.cmd.colorscheme('nebula-drift-rosette')
require('lualine').setup({ options = { theme = 'nebula-drift-rosette' } })
```

Omega follows the editor background by default. An explicit
`g:nebula_drift_omega_style` of `'dark'` or `'light'` still takes priority.
If you reference Omega terminal presets directly, update paths from
`terminal/` to `terminals/`.

## 3. Verify after restarting

Run `:echo g:colors_name` to check the active scheme. With the full plugin,
`:echo getcompletion('nebula', 'color')` should include both hyphenated names.
If the old Rosette name still appears, locate the leftover files with

```vim
:echo globpath(&runtimepath, 'colors/nebula_drift_rosette.vim')
:echo globpath(&runtimepath, 'lua/lualine/themes/nebula_drift_rosette.lua')
```

If Vim reports E185, check the spelling in your configuration and confirm
the new file is on the runtime path before loading the colourscheme.

To stay on v1, keep your previous configuration and pin the individual
[Omega v1.5.1](https://github.com/ikelaiah/nebula-drift-omega/tree/v1.5.1)
or [Rosette v1.5.0](https://github.com/ikelaiah/nebula-drift-rosette/tree/v1.5.0)
installation.
