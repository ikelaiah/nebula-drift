"""Build or verify Nebula Drift assets against the checked-out Git commit."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
import zipfile

THEMES = ("nebula-drift-omega", "nebula-drift-rosette")
PLUGIN = ("colors", "lua", "doc", "LICENSE", "MIGRATION.md")
PRESETS = ("terminals", "LICENSE", "docs/terminals.md", "docs/assets/terminals")
EDITORS = ("editors/zed", "editors/helix", "editors/kde", "editors/emacs",
           "editors/geany", "editors/micro", "LICENSE", "docs/editors.md", "docs/assets/editors")
NUMBER = r"(?:0|[1-9][0-9]*)"


def version(tag):
    if not re.fullmatch(rf"v{NUMBER}\.{NUMBER}\.{NUMBER}", tag):
        raise ValueError(f"Expected a stable tag like v2.0.0, got {tag!r}")
    return tag


def git(*args):
    return subprocess.check_output(["git", *args])


def archives(label):
    return {f"nebula-drift-{label}.zip": PLUGIN,
            f"nebula-drift-editors-{label}.zip": EDITORS,
            f"nebula-drift-terminals-{label}.zip": PRESETS}


def vsix_name(label):
    return f"nebula-drift-{label}.vsix"


def build_vsix(folder, label):
    # Like the Vim ZIPs, package only the committed sources.
    tool = Path(__file__).resolve().parents[1] / "tools/vsce/node_modules/.bin/vsce"
    if not tool.is_file():
        raise SystemExit("Run npm ci --prefix tools/vsce --ignore-scripts first")
    with tempfile.TemporaryDirectory() as tmp:
        subprocess.run(["tar", "-xf", "-", "-C", tmp],
                       input=git("archive", "HEAD", "editors/vscode"), check=True)
        subprocess.run([str(tool), "package", "--no-dependencies", "--out",
                        str(folder.resolve() / vsix_name(label))],
                       cwd=Path(tmp) / "editors/vscode", check=True)


def verify_vsix(folder, label, installed):
    pkg = json.loads(git("show", "HEAD:editors/vscode/package.json"))
    if label != "preview" and label != "v" + pkg["version"]:
        raise ValueError("VSIX version must match the release tag")
    paths = {"package.json": "package.json", "LICENSE.txt": "LICENSE", "readme.md": "README.md"}
    for item in pkg["contributes"]["themes"]:
        path = item["path"].removeprefix("./")
        if not re.fullmatch(r"themes/[a-z-]+\.json", path):
            raise ValueError("Invalid VSIX theme path")
        paths[path] = path
    expected = ["extension/" + name for name in paths] + ["extension.vsixmanifest", "[Content_Types].xml"]
    with zipfile.ZipFile(folder / vsix_name(label)) as archive:
        if sorted(archive.namelist()) != sorted(expected) or archive.testzip():
            raise ValueError("Unexpected or missing VSIX files")
        identity = ET.fromstring(archive.read("extension.vsixmanifest")).find(".//{*}Identity")
        if identity is None or any(identity.get(key) != pkg[field] for key, field in
                                   (("Id", "name"), ("Publisher", "publisher"), ("Version", "version"))):
            raise ValueError("Invalid VSIX identity")
        for name, path in paths.items():
            data = archive.read("extension/" + name)
            if data != git("show", "HEAD:editors/vscode/" + path):
                raise ValueError(f"VSIX {name} differs from HEAD")
            target = installed / "editors/vscode" / path
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(data)


def manifest(folder, label):
    names = [*archives(label), vsix_name(label), *(f"{theme}.vim" for theme in THEMES)]
    if {p.name for p in folder.iterdir()} - {"SHA256SUMS"} != set(names):
        raise ValueError("Unexpected or missing release assets")
    return "".join(f"{hashlib.sha256((folder / name).read_bytes()).hexdigest()}  {name}\n"
                   for name in names).encode()


def build(folder, label):
    folder.mkdir(parents=True, exist_ok=False)
    build_vsix(folder, label)
    for name, paths in archives(label).items():
        git("archive", "--format=zip", "-o", str(folder / name), "HEAD", *paths)
    for theme in THEMES:
        name = f"{theme}.vim"
        (folder / name).write_bytes(git("show", "HEAD:colors/" + name))
    (folder / "SHA256SUMS").write_bytes(manifest(folder, label))


def verify(folder, label, installed):
    if manifest(folder, label) != (folder / "SHA256SUMS").read_bytes():
        raise ValueError("SHA256SUMS does not match the complete asset set")
    verify_vsix(folder, label, installed)
    for name, paths in archives(label).items():
        expected = git("ls-tree", "-r", "--name-only", "HEAD", "--", *paths).decode().splitlines()
        with zipfile.ZipFile(folder / name) as archive:
            files = [item.filename for item in archive.infolist() if not item.is_dir()]
            if sorted(files) != sorted(expected):
                raise ValueError(f"Unexpected or missing files in {name}")
            # Install only expected paths, after matching bytes against the tested commit.
            for path in expected:
                data = archive.read(path)
                if data != git("show", "HEAD:" + path):
                    raise ValueError(f"{name}: {path} differs from HEAD")
                target = installed / path
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_bytes(data)
    for theme in THEMES:
        name = f"{theme}.vim"
        if (folder / name).read_bytes() != (installed / "colors" / name).read_bytes():
            raise ValueError(f"Standalone {name} differs from plugin ZIP")
    print(f"Verified {label} assets and checksums against HEAD", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("build", "verify"))
    parser.add_argument("folder", type=Path)
    parser.add_argument("--tag", type=version, help="omit for a preview")
    args = parser.parse_args()
    label = args.tag or "preview"
    if args.action == "build":
        build(args.folder, label)
    with tempfile.TemporaryDirectory() as tmp:
        installed = Path(tmp)
        verify(args.folder, label, installed)
        if args.action == "verify":
            # Only the test harness comes from Git. All runtime files come from the ZIPs.
            harness = git("archive", "HEAD", "tests", "scripts", "samples", "palettes", "src", "README.md")
            subprocess.run(["tar", "-xf", "-", "-C", tmp], input=harness, check=True)
            subprocess.run([sys.executable, "tests/check.py"], cwd=tmp, check=True)


if __name__ == "__main__":
    main()
