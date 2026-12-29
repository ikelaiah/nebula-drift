"""Validate committed presets independently of the shared generator."""
import json
from pathlib import Path
import tomllib

root = Path('terminals')
for style in ('dark', 'light'):
    def preset(folder, ext):
        return (root / folder / f'omega-{style}.{ext}').read_text(encoding='utf-8')

    kitty = dict(line.split() for line in preset('kitty', 'conf').splitlines() if line)
    mintty = dict(line.split('=') for line in preset('mintty', 'minttyrc').splitlines())
    windows = json.loads(preset('windows-terminal', 'json'))
    alacritty = tomllib.loads(preset('alacritty', 'toml'))['colors']

    assert windows['name'] == f'Nebula Drift Omega {style.title()}'
    assert alacritty['cursor']['text'] == kitty['cursor_text_color']
    assert alacritty['selection']['text'] == kitty['selection_foreground']
    assert bytes(map(int, mintty['HighlightForegroundColour'].split(','))).hex() == kitty['selection_foreground'][1:]

    def compare(slot, key, name, color):
        rgb = bytes(map(int, mintty[name].split(',')))
        assert len(rgb) == 3
        assert '#' + rgb.hex() == windows[key] == kitty[slot] == color, (style, slot)

    for attr in ('foreground', 'background'):
        compare(attr, attr, attr.title() + 'Colour', alacritty['primary'][attr])
    compare('cursor', 'cursorColor', 'CursorColour', alacritty['cursor']['cursor'])
    compare('selection_background', 'selectionBackground', 'HighlightBackgroundColour',
            alacritty['selection']['background'])
    for i, name in enumerate('black red green yellow blue magenta cyan white'.split()):
        compare(f'color{i}', name, name.title(), alacritty['normal'][name])
        compare(f'color{i+8}', 'bright' + name.title(), 'Bold' + name.title(),
                alacritty['bright'][name])
    print(style, 'terminal presets agree')
