# Upgrade from v1

The v2 plugin bundles Omega and Rosette. Replace both old plugin entries with [one installation](install.md) of `ikelaiah/nebula-drift`. Keep a backup of your working configuration until you have restarted and verified the new setup.

## Rename only the Rosette selectors

| Where | Old | Current |
| --- | --- | --- |
| Colourscheme | `colorscheme nebula_drift_rosette` | `colorscheme nebula-drift-rosette` |
| Lualine theme | `'nebula_drift_rosette'` | `'nebula-drift-rosette'` |
| Autocommand pattern | `ColorScheme nebula_drift_rosette` | `ColorScheme nebula-drift-rosette` |

Keep underscores in option names such as `g:nebula_drift_rosette_high_contrast`. Check key mappings and comparisons with `g:colors_name` too.

## Check Omega paths and background

Omega keeps its name. Update preset paths from `terminal/` to `terminals/`. Omega follows the editor background unless you pinned a style. Use `let g:nebula_drift_omega_style = 'auto'` and reload to follow it again.

## Find duplicate copies

Run these commands after restarting.

```vim
:echo getcompletion('nebula', 'color')
:echo globpath(&runtimepath, 'colors/nebula_drift_rosette.vim')
:echo globpath(&runtimepath, 'lua/lualine/themes/nebula_drift_rosette.lua')
```

Expect the two hyphenated names and empty results for both old files. If a path appears, identify its owner. Remove the old plugin with its manager or move the obsolete manual copy outside your runtime directories. Restart and repeat the checks.
