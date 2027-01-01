# Native editor themes

Choose **Omega** for amber keywords and teal functions or **Rosette** for violet functions and gold strings. Each comes in dark and light, with a high-contrast option for both.

## Download the themes

[Download the v2.6.0 editors ZIP](https://github.com/ikelaiah/nebula-drift/releases/download/v2.6.0/nebula-drift-editors-v2.6.0.zip). Extract it and open the folder containing `editors/`. The archive includes these instructions and screenshots in `docs/`.

The examples use a Linux shell from that folder. Create the destination directory before copying. If you set `XDG_CONFIG_HOME` or `XDG_DATA_HOME`, use those locations in place of the defaults. Look for `-hc` in the name for higher contrast.

[GNU Emacs](#gnu-emacs) · [Geany](#geany) · [Micro](#micro) · [Zed](#zed) · [Helix](#helix) · [Kate and KDevelop](#kate-and-kdevelop)

[Compare all 24 new screenshots](#editor-gallery) or [switch editors interactively](https://ikelaiah.github.io/nebula-drift/assets/content/assets/compare.html).

## GNU Emacs

Copy the eight Lisp files into a dedicated directory under your Emacs configuration. This example assumes `~/.emacs.d/`. If you use another location, check `C-h v user-emacs-directory` and adjust the destination.

```sh
mkdir -p ~/.emacs.d/themes
cp editors/emacs/*-theme.el ~/.emacs.d/themes/
```

Add the directory to `custom-theme-load-path` in your init file and load one theme. Emacs themes contain executable Lisp. Review the file and confirm the trust prompt only if you trust the source.

```elisp
(add-to-list 'custom-theme-load-path
             (expand-file-name "themes" user-emacs-directory))
(load-theme 'nebula-drift-omega-dark)
```

To try another variant, use **M-x disable-theme** to turn off the active theme, then **M-x load-theme**. Enter the filename without `-theme.el`, for example `nebula-drift-rosette-light-hc`. Update the init file to keep your choice. The screenshots use graphical Emacs 30.1 with line numbers and current-line highlighting enabled.

## Geany

Install the colour schemes in your Geany configuration directory.

```sh
mkdir -p ~/.config/geany/colorschemes
cp editors/geany/*.conf ~/.config/geany/colorschemes/
```

Restart Geany and choose **View → Change Color Scheme**. Select a name such as **Nebula Drift Rosette Light High Contrast**. Open a source file with its filetype detected to see syntax colours. The theme controls the code area, line numbers and selection. GTK controls the menus and tabs. Screenshots use Geany 2.0.

## Micro

Use a true-colour terminal. Copy the eight files into Micro’s configuration directory.

```sh
mkdir -p ~/.config/micro/colorschemes
cp editors/micro/*.micro ~/.config/micro/colorschemes/
MICRO_TRUECOLOR=1 micro
```

Press **Ctrl+E**, enter the following command and press **Enter**.

```text
set colorscheme nebula-drift-rosette-dark-hc
```

Use any filename without `.micro`. To keep the theme, check the `colorscheme` key in `settings.json`. If colours appear limited, check that the terminal supports 24-bit colour and launch Micro with `MICRO_TRUECOLOR=1`. Screenshots use Micro 2.0.14 in Alacritty with `cursorline` enabled.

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

Select your previous theme first. In Emacs remove the corresponding `load-theme` line and run **M-x disable-theme**. In Helix, also restore your previous `theme` setting. Remove only the files you copied with names starting with `nebula-drift-` and restart the editor.

## Editor gallery

Compare the same Python sample in [GNU Emacs](#emacs-screenshots), [Geany](#geany-screenshots) and [Micro](#micro-screenshots). Open any screenshot at full size. Each editor uses its own syntax rules, so look for differences in function names, type hints and numbers.

### Emacs screenshots

- **Omega · dark** [![Omega · dark in Emacs](assets/editors/emacs/nebula-drift-omega-dark.png)](assets/editors/emacs/nebula-drift-omega-dark.png)
- **Rosette · dark** [![Rosette · dark in Emacs](assets/editors/emacs/nebula-drift-rosette-dark.png)](assets/editors/emacs/nebula-drift-rosette-dark.png)

- **Omega · dark · high contrast** [![Omega · dark · high contrast in Emacs](assets/editors/emacs/nebula-drift-omega-dark-hc.png)](assets/editors/emacs/nebula-drift-omega-dark-hc.png)
- **Rosette · dark · high contrast** [![Rosette · dark · high contrast in Emacs](assets/editors/emacs/nebula-drift-rosette-dark-hc.png)](assets/editors/emacs/nebula-drift-rosette-dark-hc.png)

- **Omega · light** [![Omega · light in Emacs](assets/editors/emacs/nebula-drift-omega-light.png)](assets/editors/emacs/nebula-drift-omega-light.png)
- **Rosette · light** [![Rosette · light in Emacs](assets/editors/emacs/nebula-drift-rosette-light.png)](assets/editors/emacs/nebula-drift-rosette-light.png)

- **Omega · light · high contrast** [![Omega · light · high contrast in Emacs](assets/editors/emacs/nebula-drift-omega-light-hc.png)](assets/editors/emacs/nebula-drift-omega-light-hc.png)
- **Rosette · light · high contrast** [![Rosette · light · high contrast in Emacs](assets/editors/emacs/nebula-drift-rosette-light-hc.png)](assets/editors/emacs/nebula-drift-rosette-light-hc.png)

### Geany screenshots

- **Omega · dark** [![Omega · dark in Geany](assets/editors/geany/nebula-drift-omega-dark.png)](assets/editors/geany/nebula-drift-omega-dark.png)
- **Rosette · dark** [![Rosette · dark in Geany](assets/editors/geany/nebula-drift-rosette-dark.png)](assets/editors/geany/nebula-drift-rosette-dark.png)

- **Omega · dark · high contrast** [![Omega · dark · high contrast in Geany](assets/editors/geany/nebula-drift-omega-dark-hc.png)](assets/editors/geany/nebula-drift-omega-dark-hc.png)
- **Rosette · dark · high contrast** [![Rosette · dark · high contrast in Geany](assets/editors/geany/nebula-drift-rosette-dark-hc.png)](assets/editors/geany/nebula-drift-rosette-dark-hc.png)

- **Omega · light** [![Omega · light in Geany](assets/editors/geany/nebula-drift-omega-light.png)](assets/editors/geany/nebula-drift-omega-light.png)
- **Rosette · light** [![Rosette · light in Geany](assets/editors/geany/nebula-drift-rosette-light.png)](assets/editors/geany/nebula-drift-rosette-light.png)

- **Omega · light · high contrast** [![Omega · light · high contrast in Geany](assets/editors/geany/nebula-drift-omega-light-hc.png)](assets/editors/geany/nebula-drift-omega-light-hc.png)
- **Rosette · light · high contrast** [![Rosette · light · high contrast in Geany](assets/editors/geany/nebula-drift-rosette-light-hc.png)](assets/editors/geany/nebula-drift-rosette-light-hc.png)

### Micro screenshots

- **Omega · dark** [![Omega · dark in Micro](assets/editors/micro/nebula-drift-omega-dark.png)](assets/editors/micro/nebula-drift-omega-dark.png)
- **Rosette · dark** [![Rosette · dark in Micro](assets/editors/micro/nebula-drift-rosette-dark.png)](assets/editors/micro/nebula-drift-rosette-dark.png)

- **Omega · dark · high contrast** [![Omega · dark · high contrast in Micro](assets/editors/micro/nebula-drift-omega-dark-hc.png)](assets/editors/micro/nebula-drift-omega-dark-hc.png)
- **Rosette · dark · high contrast** [![Rosette · dark · high contrast in Micro](assets/editors/micro/nebula-drift-rosette-dark-hc.png)](assets/editors/micro/nebula-drift-rosette-dark-hc.png)

- **Omega · light** [![Omega · light in Micro](assets/editors/micro/nebula-drift-omega-light.png)](assets/editors/micro/nebula-drift-omega-light.png)
- **Rosette · light** [![Rosette · light in Micro](assets/editors/micro/nebula-drift-rosette-light.png)](assets/editors/micro/nebula-drift-rosette-light.png)

- **Omega · light · high contrast** [![Omega · light · high contrast in Micro](assets/editors/micro/nebula-drift-omega-light-hc.png)](assets/editors/micro/nebula-drift-omega-light-hc.png)
- **Rosette · light · high contrast** [![Rosette · light · high contrast in Micro](assets/editors/micro/nebula-drift-rosette-light-hc.png)](assets/editors/micro/nebula-drift-rosette-light-hc.png)
