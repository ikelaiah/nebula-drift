"""Build the offline comparison page from the editor role mappings."""
import json
from pathlib import Path
import tomllib

from generate import MODES, ROOT, THEMES, parse
from generators.roles import resolve


def render():
    palettes = {}
    for theme in THEMES:
        path = ROOT / "palettes" / f"{theme}.toml"
        source = parse(theme, tomllib.loads(path.read_text(encoding="utf-8")))
        for mode in MODES:
            for suffix in ("", "-hc"):
                roles, _ = resolve(theme, source[mode], bool(suffix))
                palettes[theme + "-" + mode + suffix] = {
                    key.replace("_", " ").capitalize(): value.upper()
                    for key, value in roles.items()
                }
    template = Path(__file__).with_name("compare.html").read_text(encoding="utf-8")
    return template.replace("PALETTES", json.dumps(palettes, indent=2))


if __name__ == "__main__":
    (ROOT / "docs/assets/compare.html").write_text(render(), encoding="utf-8", newline="\n")
