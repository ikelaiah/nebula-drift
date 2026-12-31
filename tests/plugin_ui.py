"""Exercise real plugin windows in an isolated Linux terminal."""
import argparse
import os
from pathlib import Path
import shlex
import subprocess
import tempfile

SCENES = ("workbench", "picker", "explorer", "noice", "history", "files", "pick",
          "nerdtree", "telescope", "completion")


def project(root, env):
    directory = root / "observatory"
    for folder in ("data", "docs", "tests"):
        (directory / folder).mkdir(parents=True)
    for name in ("README.md", "data/stars.csv", "docs/orbits.md", "tests/test_orbit.lua",
                 "catalogue.lua", "orbit.lua", "config.lua"):
        (directory / name).touch()
    (directory / "stars.csv").symlink_to("data/stars.csv")
    (directory / "archive.csv").symlink_to("lost.csv")
    source = directory / "main.lua"
    source.write_text("""-- Summarise a night of observations
local catalogue = require('catalogue')
local orbit = require('orbit')

local function describe(star)
  local distance = orbit.radius(star)
  return star.name .. ' at ' .. distance .. ' AU'
end

for _, star in ipairs(catalogue.visible()) do
  print(describe(star))
end
""")
    subprocess.run(["git", "init", "-q", directory], check=True, env=env)
    subprocess.run(["git", "-C", directory, "add", "."], check=True, env=env)
    subprocess.run(["git", "-C", directory, "-c", "user.name=Test", "-c",
                    "user.email=test@example.invalid", "commit", "-qm", "Initial data"], check=True, env=env)
    source.write_text(source.read_text().replace("radius", "distance"))
    return directory


def run(theme, mode, scene, capture):
    with tempfile.TemporaryDirectory() as tmp:
        env = dict(os.environ, HOME=tmp, TERM="xterm-256color", ND_THEME=theme, ND_MODE=mode,
                   ND_SCENE=scene, GIT_CONFIG_NOSYSTEM="1")
        for name in ("ND_CAPTURE", "NVIM", "GIT_DIR", "GIT_INDEX_FILE", "GIT_WORK_TREE", "GIT_CONFIG_GLOBAL"):
            env.pop(name, None)
        for key in ("CACHE", "CONFIG", "DATA", "STATE"):
            env["XDG_" + key + "_HOME"] = tmp + "/" + key
        env["ND_PROJECT"] = str(project(Path(tmp), env))
        command = ["nvim", "-u", "NONE", "-n", "-i", "NONE", "-c", "luafile tests/plugin_ui.lua"]
        if capture:
            env["ND_CAPTURE"] = str(capture.resolve() / f"{theme}-{mode}-{scene}.png")
            command = ["alacritty", "--config-file", "/dev/null", "-o", "window.dimensions.columns=96",
                       "-o", "window.dimensions.lines=25", "-o", "font.size=13.0", "-e", *command]
        elif scene == "noice":
            # Noice only draws the command line itself with a terminal attached.
            command = ["script", "-qec", "stty rows 25 cols 96; exec " + shlex.join(command), "/dev/null"]
        else:
            command[1:1] = ["--headless", "--cmd", "set lines=25 columns=96"]
        result = subprocess.run(command, env=env, timeout=15, stdout=subprocess.PIPE)
        report = Path(tmp, "result")
        if result.returncode or not report.exists() or report.read_text() != "ok\n":
            raise RuntimeError(f"{theme} {mode} {scene}\n" +
                               (report.read_text() if report.exists() else repr(result.stdout[-800:])))
        if capture and not Path(env["ND_CAPTURE"]).is_file():
            raise RuntimeError(f"Missing screenshot for {theme} {mode} {scene}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, help="save PNGs on a dedicated Xvfb display")
    parser.add_argument("--scene", choices=SCENES, action="append")
    args = parser.parse_args()
    if args.capture:
        args.capture.mkdir(parents=True, exist_ok=True)
    for theme in ("omega", "rosette"):
        for mode in ("dark", "light", "dark-hc", "light-hc"):
            print(f"Testing plugin windows in {theme} {mode}", flush=True)
            for scene in args.scene or SCENES:
                run(theme, mode, scene, args.capture)
