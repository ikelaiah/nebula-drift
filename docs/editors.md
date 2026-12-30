# Zed, Helix, Kate and KDevelop

Choose **Omega** for amber keywords and teal functions or **Rosette** for violet functions and gold strings. Each comes in dark and light, with a high-contrast option for both.

## Get the preview

These themes are separate from v2.2.0. Download the [open-editors branch ZIP](https://github.com/ikelaiah/nebula-drift/archive/refs/heads/open-editors.zip) and extract it. Open the folder that contains `editors/`. If you already have the editors preview ZIP, extract it instead.

The examples use a Linux shell from that folder. Create the destination directory before copying. If you set `XDG_CONFIG_HOME` or `XDG_DATA_HOME`, use those locations in place of the defaults. Files ending in `-hc` provide higher contrast.

## Zed

Copy the JSON files into your user themes directory.

```sh
mkdir -p ~/.config/zed/themes
cp editors/zed/*.json ~/.config/zed/themes/
```

Restart Zed and open the command palette. Run **theme selector: toggle**, type **Nebula Drift** and press Enter on a variant. To pin a theme in your settings, set `"theme": "Nebula Drift Omega Dark"`.

[![Omega Dark in Zed with amber Python keywords on a deep blue-green background](assets/editors/zed.png)](assets/editors/zed.png)

## Helix

Use a terminal with true colour support. Copy the TOML files into your Helix configuration directory.

```sh
mkdir -p ~/.config/helix/themes
cp editors/helix/*.toml ~/.config/helix/themes/
```

Start Helix and run `:theme nebula-drift-rosette-light`. To keep it, set the top-level `theme` in `~/.config/helix/config.toml` before any section headers.

```toml
theme = "nebula-drift-rosette-light"
```

Use the filename without `.toml` for another variant. For example, try `:theme nebula-drift-omega-dark-hc`.

[![Rosette Light in Helix with violet functions and a lavender cursor line](assets/editors/helix.png)](assets/editors/helix.png)

## Kate and KDevelop

Both use KDE’s syntax highlighting engine. Copy the theme files once for both applications.

```sh
mkdir -p ~/.local/share/org.kde.syntax-highlighting/themes
cp editors/kde/*.theme ~/.local/share/org.kde.syntax-highlighting/themes/
```

Restart the editor. Open **Settings** and choose **Configure Kate** or **Configure KDevelop**. Find **Color Themes** under the editor settings. Switch from the automatic theme to a named Nebula Drift variant and apply. The theme changes the code area. The desktop colour scheme controls menus and toolbars.

- **Kate** [![Omega Light High Contrast in the Kate code area](assets/editors/kate.png)](assets/editors/kate.png)
- **KDevelop** [![Rosette Dark High Contrast in the KDevelop code area](assets/editors/kdevelop.png)](assets/editors/kdevelop.png)

## Switch back

Select your previous theme first. In Helix, also restore your previous `theme` setting. Remove only the files you copied with names starting with `nebula-drift-` and restart the editor.
