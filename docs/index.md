# Nebula Drift

Choose a colour scheme for Vim or Neovim. Compare the same Python code in both themes, then [install the plugin](install.md) to switch between them.

To change the appearance of this guide, choose **Style** in the header. On narrow screens, open **Display** first. Use **Mode** to follow your system or choose light or dark. These controls affect the guide only.

## Dark backgrounds

| Omega | Rosette |
| --- | --- |
| ![Omega dark with amber keywords and teal functions](assets/omega/dark/py.png) | ![Rosette dark with violet functions on plum](assets/rosette/dark/py.png) |

## Light backgrounds

| Omega | Rosette |
| --- | --- |
| ![Omega light with dark teal functions on cream](assets/omega/light/py.png) | ![Rosette light with purple functions on soft white](assets/rosette/light/py.png) |

## Try both in one session

After installing the full plugin, open a familiar file. In a true-colour editor, run these commands one at a time. Watch how comments, function names and the current line change.

```vim
:set termguicolors cursorline
:colorscheme nebula-drift-omega
:colorscheme nebula-drift-rosette
:set background=light
:set background=dark
```

On an xterm-256 terminal, use Rosette with `:set notermguicolors`. To keep your choice after restarting, [save it in your editor configuration](install.md#save-your-choice).

## Where to go next

- [Compare high contrast and small symbols](contrast.md) if punctuation disappears at your usual font size.
- [Match your terminal](terminals.md) if the shell and editor backgrounds clash.
- [Upgrade from the individual plugins](upgrade.md) if you used either theme before v2.

[Download Nebula Drift v2.1.0](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.1.0) for both themes, standalone Vim files and terminal presets.
