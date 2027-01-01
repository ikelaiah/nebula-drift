"""Run both theme suites and the combined installation checks."""
import argparse
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

THEMES = ("omega", "rosette")


def run(*args, cwd=None, **env):
    print("+", *args, flush=True)
    subprocess.run(args, check=True, cwd=cwd, env={**os.environ, **env})


def check_theme(theme, editors):
    print("Testing", theme, flush=True)
    folder = f"tests/{theme}"
    run(sys.executable, "scripts/generate.py", "--theme", theme, "--check")
    if theme == "rosette":
        run(sys.executable, f"{folder}/terminals.py")
    else:
        run(sys.executable, f"{folder}/integration/terminals.py")

    with tempfile.TemporaryDirectory() as tmp:
        colors = Path(tmp) / "colors"
        colors.mkdir()
        name = f"nebula-drift-{theme}"
        shutil.copyfile(f"colors/{name}.vim", colors / (name + ".vim"))
        for editor in editors:
            report = str(Path(tmp) / (editor[0] + ".json"))
            for test in ("smoke", "help"):
                run(*editor, "-S", f"{folder}/{test}.vim", **{f"{theme.upper()}_REPORT": report})
            run(sys.executable, f"{folder}/contrast.py", report)
            run(*editor, "-c", "set runtimepath^=. termguicolors",
                "-c", "colorscheme " + name,
                "-c", f"if get(g:, 'colors_name', '') !=# '{name}' || !empty(v:errmsg) | cquit | endif",
                "-c", "qa!", cwd=tmp)

    run(*editors[-1], "-l", "tests/highlights.lua", theme)
    if theme == "omega":
        for test in ("terminal", "completion"):
            run(*editors[-1], "-l", f"{folder}/{test}.lua")


def check_package(editors):
    # Test native package discovery without prepending the checkout to runtimepath.
    with tempfile.TemporaryDirectory() as tmp:
        package = Path(tmp) / "pack/nebula/start/nebula-drift"
        for folder in ("colors", "doc", "lua"):
            shutil.copytree(folder, package / folder, ignore=shutil.ignore_patterns("tags"))
        for editor in editors:
            # Generate the index once, then exercise a fresh editor startup.
            run(*editor, "-c", "helptags " + str(Path("pack/nebula/start/nebula-drift/doc")), "-c", "qa!", cwd=tmp)
            run(*editor, "--cmd", "set packpath=.", "-S",
                str(Path("tests/installation.vim").resolve()), cwd=tmp)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--nvim-only", action="store_true")
    parser.add_argument("--theme", choices=THEMES, help="run just one theme in isolation")
    args = parser.parse_args()
    os.chdir(Path(__file__).resolve().parents[1])
    if not __debug__:
        sys.exit("Assertions must be enabled for the test suite")
    editors = [["nvim", "--headless", "-u", "NONE", "-n", "-i", "NONE"]]
    if not args.nvim_only:
        editors.insert(0, ["vim", "-Nu", "NONE", "-es", "-n", "-i", "NONE"])
    for theme in (args.theme,) if args.theme else THEMES:
        check_theme(theme, editors)
    if not args.theme:
        run(sys.executable, "tests/vscode/themes.py")
        run(sys.executable, "tests/native.py")
        run(sys.executable, "tests/terminal_profiles.py")
        check_package(editors)
        run(sys.executable, "tests/generation.py")
        for editor in editors:
            for test in ("switch", "preferences"):
                run(*editor, "-S", f"tests/{test}.vim")


if __name__ == "__main__":
    main()
