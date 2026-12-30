# Contrast and syntax

Open a file you edit often and run `:set cursorline`. Compare comments, operators and numbers on and off the highlighted line. Use your everyday font size.

## High contrast

- **Omega · dark** [![Omega high contrast on a dark canvas](assets/omega/dark/py-hc.png)](assets/omega/dark/py-hc.png)
- **Rosette · dark** [![Rosette high contrast on a dark canvas](assets/rosette/dark/py-hc.png)](assets/rosette/dark/py-hc.png)
- **Omega · light** [![Omega high contrast on a light canvas](assets/omega/light/py-hc.png)](assets/omega/light/py-hc.png)
- **Rosette · light** [![Rosette high contrast on a light canvas](assets/rosette/light/py-hc.png)](assets/rosette/light/py-hc.png)

To try high contrast for both schemes, run the following in Vim or Neovim. Switch between them with `:colorscheme`.

```vim
let g:nebula_drift_omega_high_contrast = 1
let g:nebula_drift_rosette_high_contrast = 1
colorscheme nebula-drift-rosette
```

Set the corresponding value to `0` and reload for standard contrast. [Compare the standard palettes](index.md).

## Read small symbols

Look for the escaped newline inside `join("\n")`. Both themes use bold gold for recognised escapes. Omega pairs warm neutral punctuation with sienna operators. Rosette pairs lavender-grey punctuation with orange operators.

- **Omega · dark** [![Omega dark JavaScript with a highlighted filter expression](assets/omega/dark/js.png)](assets/omega/dark/js.png)
- **Rosette · dark** [![Rosette dark JavaScript with nested calls and escaped text](assets/rosette/dark/js.png)](assets/rosette/dark/js.png)
- **Omega · light** [![Omega light JavaScript with gold escapes](assets/omega/light/js.png)](assets/omega/light/js.png)
- **Rosette · light** [![Rosette light JavaScript with orange operators](assets/rosette/light/js.png)](assets/rosette/light/js.png)

Vim syntax, Tree-sitter and language servers can divide the same line into different tokens. In Neovim, run `:Inspect` on the character to see which groups apply. If the character is part of a larger string token, an escape-specific colour may never appear.

## Split windows

Each capture shows the same Python and JavaScript files. Check the divider,
then follow the opening parenthesis on line 9 to the closing one on line 11.
Select any image to see it at full size.

| Palette | Standard | High contrast |
|---|---|---|
| Omega Dark | [![Omega Dark standard split view](assets/omega/dark/split.png)](assets/omega/dark/split.png) | [![Omega Dark high contrast split view](assets/omega/dark/split-hc.png)](assets/omega/dark/split-hc.png) |
| Omega Light | [![Omega Light standard split view](assets/omega/light/split.png)](assets/omega/light/split.png) | [![Omega Light high contrast split view](assets/omega/light/split-hc.png)](assets/omega/light/split-hc.png) |
| Rosette Dark | [![Rosette Dark standard split view](assets/rosette/dark/split.png)](assets/rosette/dark/split.png) | [![Rosette Dark high contrast split view](assets/rosette/dark/split-hc.png)](assets/rosette/dark/split-hc.png) |
| Rosette Light | [![Rosette Light standard split view](assets/rosette/light/split.png)](assets/rosette/light/split.png) | [![Rosette Light high contrast split view](assets/rosette/light/split-hc.png)](assets/rosette/light/split-hc.png) |

## What the tests measure

| Test on the default opaque palettes | Target |
| --- | --- |
| Split separator against the canvas | At least 3:1 |
| Matched brackets on their own background | At least 4.5:1 |
| Tested text on its background | At least 4.5:1 |
| Key true-colour syntax on the canvas | At least 6:1 |
| High-contrast primary syntax, normal text, line numbers and diagnostics | At least 7:1 |
| Selection background against the canvas | At least 3:1 |

The RGB checks simulate protanopia, deuteranopia and tritanopia for selected syntax on the canvas and cursor line. They measure foreground contrast. They cannot predict how easily one person will distinguish two hues or read a particular font. Transparency and [custom colours](options.md) can change the results.
