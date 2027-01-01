# Terminal presets

Match your shell to your editor. Each terminal has **eight presets** covering Omega and Rosette on dark and light backgrounds, with standard and high contrast.

## Choose an external profile

Download the [v2.5.1 terminal ZIP](https://github.com/ikelaiah/nebula-drift/releases/download/v2.5.1/nebula-drift-terminals-v2.5.1.zip) or browse [the presets on GitHub](https://github.com/ikelaiah/nebula-drift/tree/main/terminals). If you already use a standard profile, its filename and colours are unchanged.

| Palette | Dark | Light |
|---|---|---|
| Omega | `omega-dark` | `omega-light` |
| Rosette | `rosette-dark` | `rosette-light` |

Add `-hc` before the file extension for high contrast. For example, choose `omega-dark-hc.toml` for Alacritty. Ghostty files have no extension.

Back up your settings and keep a working window open. Run the shell commands from the extracted ZIP root, which contains the `terminals` folder. These examples use default Linux paths. Replace the sample name with your choice and merge settings into existing sections. Open a new window to check the result.

### Alacritty

```sh
install -Dm644 terminals/alacritty/omega-dark-hc.toml ~/.config/alacritty/omega-dark-hc.toml
```

Add the path to your existing `general.import` list in `alacritty.toml`. For Alacritty 0.14 or later with no existing imports, use the following.

```toml
[general]
import = ["~/.config/alacritty/omega-dark-hc.toml"]
```

### kitty

```sh
install -Dm644 terminals/kitty/rosette-light.conf ~/.config/kitty/rosette-light.conf
```

Add this line to `kitty.conf` after other colour settings.

```text
include rosette-light.conf
```

### Ghostty

```sh
install -Dm644 terminals/ghostty/omega-dark ~/.config/ghostty/themes/omega-dark
```

Set the theme in your Ghostty configuration.

```text
theme = omega-dark
```

### WezTerm

```sh
install -Dm644 terminals/wezterm/rosette-dark-hc.toml ~/.config/wezterm/colors/rosette-dark-hc.toml
```

In `wezterm.lua`, set this on the configuration table before returning it.

```lua
config.color_scheme = 'rosette-dark-hc'
```

### foot

```sh
install -Dm644 terminals/foot/omega-light.ini ~/.config/foot/omega-light.ini
foot --check-config --config="$HOME/.config/foot/omega-light.ini"
```

Include the file in the main section of `foot.ini`. Replace `/home/you` with your absolute home path.

```ini
[main]
include=/home/you/.config/foot/omega-light.ini
```

### Rio

```sh
install -Dm644 terminals/rio/rosette-dark.toml ~/.config/rio/themes/rosette-dark.toml
```

Set the top-level theme in `config.toml` before the first section.

```toml
theme = "rosette-dark"
```

### Mintty and Git Bash

In Git Bash, inspect the colour entries and open your settings.

```sh
cat terminals/mintty/omega-light.minttyrc
notepad.exe "$(cygpath -w ~/.minttyrc)"
```

Copy the displayed entries into `~/.minttyrc`, replacing matching keys. Keep unrelated settings. Save and restart Mintty.

### Windows Terminal

Copy the scheme from PowerShell.

```powershell
Get-Content -Raw .\terminals\windows-terminal\rosette-light-hc.json | Set-Clipboard
```

Open **Settings → Open JSON file**. Paste the object into the top-level `schemes` array, separating objects with commas. Add this property to the profile you use. For another file, use its exact `name` value.

```json
"colorScheme": "Rosette Light High Contrast"
```

## Terminal gallery

[Compare terminals interactively](https://ikelaiah.github.io/nebula-drift/assets/content/assets/compare.html) or jump to a gallery below. Select a screenshot to open it at full size.

[Alacritty](#alacritty-screenshots) · [foot](#foot-screenshots) · [Ghostty](#ghostty-screenshots) · [kitty](#kitty-screenshots) · [Mintty](#mintty-screenshots) · [Rio](#rio-screenshots) · [WezTerm](#wezterm-screenshots) · [Windows Terminal](#windows-terminal-screenshots)

Each application shows the same Bash sample in DejaVu Sans Mono. The top swatch row shows normal ANSI colours and the bottom row shows bright colours. Font metrics and window spacing vary. Rio 0.6.1 renders the ANSI swatches with a colour conversion, so they can look different from their preset hex values.

### Alacritty screenshots

- **Omega · dark** [![Omega · dark in Alacritty](assets/terminals/omega-dark.png)](assets/terminals/omega-dark.png)
- **Rosette · dark** [![Rosette · dark in Alacritty](assets/terminals/rosette-dark.png)](assets/terminals/rosette-dark.png)

- **Omega · dark · high contrast** [![Omega · dark · high contrast in Alacritty](assets/terminals/omega-dark-hc.png)](assets/terminals/omega-dark-hc.png)
- **Rosette · dark · high contrast** [![Rosette · dark · high contrast in Alacritty](assets/terminals/rosette-dark-hc.png)](assets/terminals/rosette-dark-hc.png)

- **Omega · light** [![Omega · light in Alacritty](assets/terminals/omega-light.png)](assets/terminals/omega-light.png)
- **Rosette · light** [![Rosette · light in Alacritty](assets/terminals/rosette-light.png)](assets/terminals/rosette-light.png)

- **Omega · light · high contrast** [![Omega · light · high contrast in Alacritty](assets/terminals/omega-light-hc.png)](assets/terminals/omega-light-hc.png)
- **Rosette · light · high contrast** [![Rosette · light · high contrast in Alacritty](assets/terminals/rosette-light-hc.png)](assets/terminals/rosette-light-hc.png)

### foot screenshots

- **Omega · dark** [![Omega · dark in foot](assets/terminals/foot/omega-dark.png)](assets/terminals/foot/omega-dark.png)
- **Rosette · dark** [![Rosette · dark in foot](assets/terminals/foot/rosette-dark.png)](assets/terminals/foot/rosette-dark.png)

- **Omega · dark · high contrast** [![Omega · dark · high contrast in foot](assets/terminals/foot/omega-dark-hc.png)](assets/terminals/foot/omega-dark-hc.png)
- **Rosette · dark · high contrast** [![Rosette · dark · high contrast in foot](assets/terminals/foot/rosette-dark-hc.png)](assets/terminals/foot/rosette-dark-hc.png)

- **Omega · light** [![Omega · light in foot](assets/terminals/foot/omega-light.png)](assets/terminals/foot/omega-light.png)
- **Rosette · light** [![Rosette · light in foot](assets/terminals/foot/rosette-light.png)](assets/terminals/foot/rosette-light.png)

- **Omega · light · high contrast** [![Omega · light · high contrast in foot](assets/terminals/foot/omega-light-hc.png)](assets/terminals/foot/omega-light-hc.png)
- **Rosette · light · high contrast** [![Rosette · light · high contrast in foot](assets/terminals/foot/rosette-light-hc.png)](assets/terminals/foot/rosette-light-hc.png)

### Ghostty screenshots

- **Omega · dark** [![Omega · dark in Ghostty](assets/terminals/ghostty/omega-dark.png)](assets/terminals/ghostty/omega-dark.png)
- **Rosette · dark** [![Rosette · dark in Ghostty](assets/terminals/ghostty/rosette-dark.png)](assets/terminals/ghostty/rosette-dark.png)

- **Omega · dark · high contrast** [![Omega · dark · high contrast in Ghostty](assets/terminals/ghostty/omega-dark-hc.png)](assets/terminals/ghostty/omega-dark-hc.png)
- **Rosette · dark · high contrast** [![Rosette · dark · high contrast in Ghostty](assets/terminals/ghostty/rosette-dark-hc.png)](assets/terminals/ghostty/rosette-dark-hc.png)

- **Omega · light** [![Omega · light in Ghostty](assets/terminals/ghostty/omega-light.png)](assets/terminals/ghostty/omega-light.png)
- **Rosette · light** [![Rosette · light in Ghostty](assets/terminals/ghostty/rosette-light.png)](assets/terminals/ghostty/rosette-light.png)

- **Omega · light · high contrast** [![Omega · light · high contrast in Ghostty](assets/terminals/ghostty/omega-light-hc.png)](assets/terminals/ghostty/omega-light-hc.png)
- **Rosette · light · high contrast** [![Rosette · light · high contrast in Ghostty](assets/terminals/ghostty/rosette-light-hc.png)](assets/terminals/ghostty/rosette-light-hc.png)

### kitty screenshots

- **Omega · dark** [![Omega · dark in kitty](assets/terminals/kitty/omega-dark.png)](assets/terminals/kitty/omega-dark.png)
- **Rosette · dark** [![Rosette · dark in kitty](assets/terminals/kitty/rosette-dark.png)](assets/terminals/kitty/rosette-dark.png)

- **Omega · dark · high contrast** [![Omega · dark · high contrast in kitty](assets/terminals/kitty/omega-dark-hc.png)](assets/terminals/kitty/omega-dark-hc.png)
- **Rosette · dark · high contrast** [![Rosette · dark · high contrast in kitty](assets/terminals/kitty/rosette-dark-hc.png)](assets/terminals/kitty/rosette-dark-hc.png)

- **Omega · light** [![Omega · light in kitty](assets/terminals/kitty/omega-light.png)](assets/terminals/kitty/omega-light.png)
- **Rosette · light** [![Rosette · light in kitty](assets/terminals/kitty/rosette-light.png)](assets/terminals/kitty/rosette-light.png)

- **Omega · light · high contrast** [![Omega · light · high contrast in kitty](assets/terminals/kitty/omega-light-hc.png)](assets/terminals/kitty/omega-light-hc.png)
- **Rosette · light · high contrast** [![Rosette · light · high contrast in kitty](assets/terminals/kitty/rosette-light-hc.png)](assets/terminals/kitty/rosette-light-hc.png)

### Mintty screenshots

- **Omega · dark** [![Omega · dark in Mintty](assets/terminals/mintty/omega-dark.png)](assets/terminals/mintty/omega-dark.png)
- **Rosette · dark** [![Rosette · dark in Mintty](assets/terminals/mintty/rosette-dark.png)](assets/terminals/mintty/rosette-dark.png)

- **Omega · dark · high contrast** [![Omega · dark · high contrast in Mintty](assets/terminals/mintty/omega-dark-hc.png)](assets/terminals/mintty/omega-dark-hc.png)
- **Rosette · dark · high contrast** [![Rosette · dark · high contrast in Mintty](assets/terminals/mintty/rosette-dark-hc.png)](assets/terminals/mintty/rosette-dark-hc.png)

- **Omega · light** [![Omega · light in Mintty](assets/terminals/mintty/omega-light.png)](assets/terminals/mintty/omega-light.png)
- **Rosette · light** [![Rosette · light in Mintty](assets/terminals/mintty/rosette-light.png)](assets/terminals/mintty/rosette-light.png)

- **Omega · light · high contrast** [![Omega · light · high contrast in Mintty](assets/terminals/mintty/omega-light-hc.png)](assets/terminals/mintty/omega-light-hc.png)
- **Rosette · light · high contrast** [![Rosette · light · high contrast in Mintty](assets/terminals/mintty/rosette-light-hc.png)](assets/terminals/mintty/rosette-light-hc.png)

### Rio screenshots

- **Omega · dark** [![Omega · dark in Rio](assets/terminals/rio/omega-dark.png)](assets/terminals/rio/omega-dark.png)
- **Rosette · dark** [![Rosette · dark in Rio](assets/terminals/rio/rosette-dark.png)](assets/terminals/rio/rosette-dark.png)

- **Omega · dark · high contrast** [![Omega · dark · high contrast in Rio](assets/terminals/rio/omega-dark-hc.png)](assets/terminals/rio/omega-dark-hc.png)
- **Rosette · dark · high contrast** [![Rosette · dark · high contrast in Rio](assets/terminals/rio/rosette-dark-hc.png)](assets/terminals/rio/rosette-dark-hc.png)

- **Omega · light** [![Omega · light in Rio](assets/terminals/rio/omega-light.png)](assets/terminals/rio/omega-light.png)
- **Rosette · light** [![Rosette · light in Rio](assets/terminals/rio/rosette-light.png)](assets/terminals/rio/rosette-light.png)

- **Omega · light · high contrast** [![Omega · light · high contrast in Rio](assets/terminals/rio/omega-light-hc.png)](assets/terminals/rio/omega-light-hc.png)
- **Rosette · light · high contrast** [![Rosette · light · high contrast in Rio](assets/terminals/rio/rosette-light-hc.png)](assets/terminals/rio/rosette-light-hc.png)

### WezTerm screenshots

- **Omega · dark** [![Omega · dark in WezTerm](assets/terminals/wezterm/omega-dark.png)](assets/terminals/wezterm/omega-dark.png)
- **Rosette · dark** [![Rosette · dark in WezTerm](assets/terminals/wezterm/rosette-dark.png)](assets/terminals/wezterm/rosette-dark.png)

- **Omega · dark · high contrast** [![Omega · dark · high contrast in WezTerm](assets/terminals/wezterm/omega-dark-hc.png)](assets/terminals/wezterm/omega-dark-hc.png)
- **Rosette · dark · high contrast** [![Rosette · dark · high contrast in WezTerm](assets/terminals/wezterm/rosette-dark-hc.png)](assets/terminals/wezterm/rosette-dark-hc.png)

- **Omega · light** [![Omega · light in WezTerm](assets/terminals/wezterm/omega-light.png)](assets/terminals/wezterm/omega-light.png)
- **Rosette · light** [![Rosette · light in WezTerm](assets/terminals/wezterm/rosette-light.png)](assets/terminals/wezterm/rosette-light.png)

- **Omega · light · high contrast** [![Omega · light · high contrast in WezTerm](assets/terminals/wezterm/omega-light-hc.png)](assets/terminals/wezterm/omega-light-hc.png)
- **Rosette · light · high contrast** [![Rosette · light · high contrast in WezTerm](assets/terminals/wezterm/rosette-light-hc.png)](assets/terminals/wezterm/rosette-light-hc.png)

### Windows Terminal screenshots

- **Omega · dark** [![Omega · dark in Windows Terminal](assets/terminals/windows-terminal/omega-dark.png)](assets/terminals/windows-terminal/omega-dark.png)
- **Rosette · dark** [![Rosette · dark in Windows Terminal](assets/terminals/windows-terminal/rosette-dark.png)](assets/terminals/windows-terminal/rosette-dark.png)

- **Omega · dark · high contrast** [![Omega · dark · high contrast in Windows Terminal](assets/terminals/windows-terminal/omega-dark-hc.png)](assets/terminals/windows-terminal/omega-dark-hc.png)
- **Rosette · dark · high contrast** [![Rosette · dark · high contrast in Windows Terminal](assets/terminals/windows-terminal/rosette-dark-hc.png)](assets/terminals/windows-terminal/rosette-dark-hc.png)

- **Omega · light** [![Omega · light in Windows Terminal](assets/terminals/windows-terminal/omega-light.png)](assets/terminals/windows-terminal/omega-light.png)
- **Rosette · light** [![Rosette · light in Windows Terminal](assets/terminals/windows-terminal/rosette-light.png)](assets/terminals/windows-terminal/rosette-light.png)

- **Omega · light · high contrast** [![Omega · light · high contrast in Windows Terminal](assets/terminals/windows-terminal/omega-light-hc.png)](assets/terminals/windows-terminal/omega-light-hc.png)
- **Rosette · light · high contrast** [![Rosette · light · high contrast in Windows Terminal](assets/terminals/windows-terminal/rosette-light-hc.png)](assets/terminals/windows-terminal/rosette-light-hc.png)

## Check ANSI text

Reimport your preset and open a new shell. Run this sample in Bash or Git Bash.
Check the four labels and both prompt combinations.

```sh
for slot in 30 37 90 97; do
  printf '\033[%smANSI %s on default\033[0m\n' "$slot" "$slot"
done
printf '\033[37;40mwhite on black\033[0m  \033[30;47mblack on white\033[0m\n'
```

On the supplied opaque canvas, the 16 foreground slots each reach 4.5:1.
Black against white or bright white reaches 3:1. Arbitrary colour pairs,
bold-to-bright remapping, transparency and personal overrides can change the result.

## Keep Neovim terminal colours independent

By default, each theme supplies 16 ANSI slots for new terminal buffers. To keep your own slots, set the switches before loading a scheme.

```lua
vim.g.nebula_drift_omega_terminal = 0
vim.g.nebula_drift_rosette_terminal = 0
vim.cmd.colorscheme('nebula-drift-omega')
```

Open a new `:terminal` to check the result. When switching away, the theme restores previous slots and preserves slots you edited while it was active.
