# Nebula Drift

Eight colour themes for VS Code and VSCodium. Omega combines amber and teal on blue-green or cream. Rosette uses violet and gold on plum or soft white.

Open **Preferences: Color Theme** from the Command Palette and type **Nebula Drift**. Choose Omega or Rosette, then Dark or Light. Each has a High Contrast alternative.

To follow your system appearance, merge these keys into your user settings.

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

The extension supplies workbench colours, TextMate rules, semantic token styles and terminal colours. It contains no executable code. Language extensions determine the tokens available for highlighting.

[Documentation](https://ikelaiah.github.io/nebula-drift/) · [Source and issues](https://github.com/ikelaiah/nebula-drift)
