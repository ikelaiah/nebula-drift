# Terminal presets

There are two places to set terminal colours. An external terminal profile colours the shell that launches your editor. Neovim also has a palette for processes started with `:terminal`.

## Choose an external profile

Download the terminal ZIP from [the current release](https://github.com/ikelaiah/nebula-drift/releases/latest) or open [the terminal presets](https://github.com/ikelaiah/nebula-drift/tree/main/terminals) in the repository. Choose a terminal, then one of `omega-dark`, `omega-light`, `rosette-dark` or `rosette-light`. The 16 profiles use the standard palettes.

Back up the configuration first. Keep an existing terminal window open while testing a new one.

### Alacritty

Copy `alacritty/omega-dark.toml` to `~/.config/alacritty/omega-dark.toml`. Add the file to your existing `general.import` array. With no existing imports, use this in `alacritty.toml`.

```toml
[general]
import = ["~/.config/alacritty/omega-dark.toml"]
```

### kitty

Place `kitty/rosette-light.conf` next to `kitty.conf` and add this line to `kitty.conf`.

```text
include rosette-light.conf
```

### Mintty and Git Bash

Merge the colour entries from `mintty/omega-light.minttyrc` into `~/.minttyrc`. Replace existing entries with the same keys and keep unrelated settings. Restart Mintty.

### Windows Terminal

Add the complete object from `windows-terminal/rosette-light.json` to the top-level `schemes` array in `settings.json`. In the profile you use, set `"colorScheme": "Rosette Light"`. When switching files, copy the exact `name` value from that file.

## Keep Neovim terminal colours independent

By default, each theme supplies 16 ANSI slots for new terminal buffers. To keep your own slots, set the switches before loading a scheme.

```lua
vim.g.nebula_drift_omega_terminal = 0
vim.g.nebula_drift_rosette_terminal = 0
vim.cmd.colorscheme('nebula-drift-omega')
```

Open a new `:terminal` to check the result. When switching away, the theme restores previous slots and preserves slots you edited while it was active.
