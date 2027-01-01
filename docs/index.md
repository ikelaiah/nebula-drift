# Nebula Drift

Choose Omega or Rosette for [Vim and Neovim](install.md), [VS Code and VSCodium](vscode.md), [GNU Emacs, Geany and Micro](editors.md#editor-gallery) or [Zed, Helix, Kate and KDevelop](editors.md). Each editor has eight variants.

[Compare all eight variants and inspect colour swatches](assets/compare.html). Select an editor, terminal, palette, background and contrast to see the editor and terminal together. The [terminal gallery](terminals.md#terminal-gallery) also offers all 64 screenshots without JavaScript. Each swatch lists its role and hexadecimal value.

## Compatibility

| Application | Variants | Installation |
|---|---|---|
| Vim and Neovim | All eight in true colour | [Plugin or standalone](install.md) |
| VS Code and VSCodium | All eight | [VSIX](vscode.md) |
| GNU Emacs, Geany and Micro | All eight | [Install and compare](editors.md) |
| Zed, Helix, Kate and KDevelop | All eight | [Native themes](editors.md) |
| Alacritty, foot, Ghostty and kitty | All eight | [Terminal profiles](terminals.md) |
| Mintty, Rio, WezTerm and Windows Terminal | All eight | [Terminal profiles](terminals.md) |

## Live previews

Try the standard palettes on vimcolorschemes. Use the comparison page above for high contrast.

[Omega dark](https://vimcolorschemes.com/r/ikelaiah/nebula-drift?colorscheme=nebula-drift-omega&background=dark) · [Omega light](https://vimcolorschemes.com/r/ikelaiah/nebula-drift?colorscheme=nebula-drift-omega&background=light) · [Rosette dark](https://vimcolorschemes.com/r/ikelaiah/nebula-drift?colorscheme=nebula-drift-rosette&background=dark) · [Rosette light](https://vimcolorschemes.com/r/ikelaiah/nebula-drift?colorscheme=nebula-drift-rosette&background=light)

## Dark backgrounds

Compare the same Python file in both themes. Select a screenshot to see the code at full size.

- **Omega · dark** [![Omega dark with amber keywords and teal functions](assets/omega/dark/py.png)](assets/omega/dark/py.png)
- **Rosette · dark** [![Rosette dark with violet functions on plum](assets/rosette/dark/py.png)](assets/rosette/dark/py.png)

## Light backgrounds

- **Omega · light** [![Omega light with dark teal functions on cream](assets/omega/light/py.png)](assets/omega/light/py.png)
- **Rosette · light** [![Rosette light with purple functions on soft white](assets/rosette/light/py.png)](assets/rosette/light/py.png)

## Try both in Vim or Neovim

After [installing the full plugin](install.md), open a familiar file. In a true-colour editor, run these commands one at a time. Watch how comments, function names and the current line change.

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

[Download Nebula Drift v2.6.0](https://github.com/ikelaiah/nebula-drift/releases/tag/v2.6.0) for the Vim plugin, standalone Vim files, terminal presets, VSIX and editors ZIP. To verify a download, compare its SHA-256 hash with the matching entry in [SHA256SUMS](https://github.com/ikelaiah/nebula-drift/releases/download/v2.6.0/SHA256SUMS).

## Change the guide’s appearance

Use **Style** to change the layout and **Mode** to switch between light, dark and system colours. On small screens, open **Display** first. For the editor itself, see [Options and colours](options.md).
