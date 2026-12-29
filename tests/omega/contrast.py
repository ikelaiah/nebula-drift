"""Check the true-colour roles independently of generated Vimscript syntax."""
import tomllib
from pathlib import Path


def luminance(color):
    channels = [int(color[i:i+2], 16) / 255 for i in (1, 3, 5)]
    linear = [c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4
              for c in channels]
    return sum(c * w for c, w in zip(linear, (0.2126, 0.7152, 0.0722)))


for style, colors in tomllib.loads(Path('palettes/omega.toml').read_text()).items():
    background = luminance(colors['bg0'])
    for name, color in colors.items():
        if name.startswith('bg') or name in ('selection', 'selectionText', 'ansi', 'high_contrast'):
            continue
        low, high = sorted((background, luminance(color)))
        ratio = (high + 0.05) / (low + 0.05)
        print(f'{style} {name} {ratio:.2f}')
        assert ratio >= (3 if name == 'fg3' else 4.5), (style, name, ratio)
