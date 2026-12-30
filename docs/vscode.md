# VS Code and VSCodium

The Nebula Drift extension includes eight themes. Omega pairs amber with teal. Rosette pairs violet with gold. Both offer dark and light backgrounds with an optional high-contrast palette.

## Install the VSIX

The extension is in development for v2.2.0. The v2.1.0 release contains Vim files and terminal presets only. Use a VSIX from a [preview build](https://github.com/ikelaiah/nebula-drift/actions/workflows/test.yml) or [build it locally](#build-it-locally).

1. If you downloaded the **nebula-drift-preview** artifact, extract the ZIP first. Keep the file ending in `.vsix` intact.
2. Open the Command Palette with **Ctrl+Shift+P** or **Cmd+Shift+P**.
3. Run **Extensions: Install from VSIX...** and choose the file. Install only from a source you trust.
4. Run **Preferences: Color Theme**, type **Nebula Drift**, then highlight a theme to preview it. Press Enter to keep it.

Alternatively, install from a terminal. Use the command for your editor and substitute your VSIX path.

```sh
code --install-extension nebula-drift-preview.vsix
codium --install-extension nebula-drift-preview.vsix
```

## Compare standard colours

These screenshots show the same Python file in VS Code. Select an image to enlarge it.

- **Omega · dark** [![Amber keywords and teal functions on dark Omega](assets/vscode/omega-dark.png)](assets/vscode/omega-dark.png)
- **Rosette · dark** [![Violet functions and gold strings on dark Rosette](assets/vscode/rosette-dark.png)](assets/vscode/rosette-dark.png)
- **Omega · light** [![Light Omega on a cream background](assets/vscode/omega-light.png)](assets/vscode/omega-light.png)
- **Rosette · light** [![Light Rosette on a soft white background](assets/vscode/rosette-light.png)](assets/vscode/rosette-light.png)

## Compare high contrast

- **Omega · dark** [![Dark Omega with high-contrast text and borders](assets/vscode/omega-dark-hc.png)](assets/vscode/omega-dark-hc.png)
- **Rosette · dark** [![Dark Rosette with high-contrast text and borders](assets/vscode/rosette-dark-hc.png)](assets/vscode/rosette-dark-hc.png)
- **Omega · light** [![Light Omega with high-contrast text and borders](assets/vscode/omega-light-hc.png)](assets/vscode/omega-light-hc.png)
- **Rosette · light** [![Light Rosette with high-contrast text and borders](assets/vscode/rosette-light-hc.png)](assets/vscode/rosette-light-hc.png)

## Follow your system

Run **Preferences: Open User Settings (JSON)** and merge these entries into the existing object. Replace Omega with Rosette to use the other palette.

```json
{
  "window.autoDetectColorScheme": true,
  "window.autoDetectHighContrast": true,
  "workbench.preferredDarkColorTheme": "Nebula Drift Omega Dark",
  "workbench.preferredLightColorTheme": "Nebula Drift Omega Light",
  "workbench.preferredHighContrastColorTheme": "Nebula Drift Omega Dark High Contrast",
  "workbench.preferredHighContrastLightColorTheme": "Nebula Drift Omega Light High Contrast"
}
```

For a fixed theme, turn off automatic detection and select the theme again. If a workspace changes the colours, check its settings for `workbench.colorTheme`, `workbench.colorCustomizations` and `editor.tokenColorCustomizations`.

## Check syntax and terminal colours

The theme styles TextMate scopes and semantic tokens. Language extensions supply the tokens. For Pascal and Object Pascal, install a compatible Pascal grammar. Run **Developer: Inspect Editor Tokens and Scopes** on a word to see which rule sets its colour.

Each theme provides 16 colours for the integrated terminal. Open a new terminal after switching themes. For a separate terminal application, see [Terminal presets](terminals.md).

## Build it locally

From a repository checkout with Python 3.11+ and Node.js 24, run the following commands. The packaging tool is a development dependency. The installed extension contains no JavaScript.

```sh
python3 scripts/generate.py --check
npm ci --prefix tools/vsce --ignore-scripts
cd editors/vscode
../../tools/vsce/node_modules/.bin/vsce package --no-dependencies
```

Select the resulting `.vsix` in the installation dialog. On Windows, use `..\\..\\tools\\vsce\\node_modules\\.bin\\vsce.cmd` for the last command.
