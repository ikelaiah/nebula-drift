"""Build or verify Nebula Drift assets against the checked-out Git commit."""
import argparse
import hashlib
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import zipfile

THEMES = ("nebula-drift-omega", "nebula-drift-rosette")
PLUGIN = ("colors", "lua", "doc", "LICENSE", "MIGRATION.md")
PRESETS = ("terminals", "LICENSE")
NUMBER = r"(?:0|[1-9][0-9]*)"


def version(tag):
    if not re.fullmatch(rf"v{NUMBER}\.{NUMBER}\.{NUMBER}", tag):
        raise ValueError(f"Expected a stable tag like v2.0.0, got {tag!r}")
    return tag


def git(*args):
    return subprocess.check_output(["git", *args])


def archives(label):
    return {f"nebula-drift-{label}.zip": PLUGIN,
            f"nebula-drift-terminals-{label}.zip": PRESETS}


def manifest(folder, label):
    names = [*archives(label), *(f"{theme}.vim" for theme in THEMES)]
    if {p.name for p in folder.iterdir()} - {"SHA256SUMS"} != set(names):
        raise ValueError("Unexpected or missing release assets")
    return "".join(f"{hashlib.sha256((folder / name).read_bytes()).hexdigest()}  {name}\n"
                   for name in names).encode()


def build(folder, label):
    folder.mkdir(parents=True, exist_ok=False)
    for name, paths in archives(label).items():
        git("archive", "--format=zip", "-o", str(folder / name), "HEAD", *paths)
    for theme in THEMES:
        name = f"{theme}.vim"
        (folder / name).write_bytes(git("show", "HEAD:colors/" + name))
    (folder / "SHA256SUMS").write_bytes(manifest(folder, label))


def verify(folder, label, installed):
    if manifest(folder, label) != (folder / "SHA256SUMS").read_bytes():
        raise ValueError("SHA256SUMS does not match the complete asset set")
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
