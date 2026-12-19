"""Check or update CEAnema package versions in a Git checkout (Python 3.11+)."""

import argparse
from pathlib import Path
import re
import subprocess
import sys
import tomllib

ROOT = Path(__file__).resolve().parents[2]
# Typst and the installer expect three unsigned components.
NUMBER = r"(?:0|[1-9][0-9]*)"
VERSION = re.compile(rf"{NUMBER}\.{NUMBER}\.{NUMBER}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--check", action="store_true", help="report stale references without writing")
    mode.add_argument("version", nargs="?", help="new package version, e.g. 0.3.0")
    args = parser.parse_args()

    manifest = ROOT / "typst.toml"
    source = manifest.read_bytes().decode()
    package = tomllib.loads(source)["package"]
    current = package["version"]
    target = current if args.check else args.version
    if not VERSION.fullmatch(target):
        parser.error(f"expected MAJOR.MINOR.PATCH, got {target!r}")

    changes = {}
    if target != current:
        # Keep comments, formatting and unrelated TOML fields intact.
        field = re.compile(rf'(?m)^version *= *"{re.escape(current)}"')
        if len(field.findall(source)) != 1:
            parser.error("cannot identify a unique version field in typst.toml")
        changes[manifest] = field.sub(lambda m: m[0].replace(current, target), source)

    # Limit edits to tracked sources, excluding generated manuals and local drafts.
    files = subprocess.check_output(
        ["git", "ls-files", "-z", "--", "*.typ", "*.md"], cwd=ROOT
    )
    prefix = f"@local/{package['name']}:"
    reference = re.compile(re.escape(prefix) + r"([\w+-]*(?:\.[\w+-]+)*)")
    for name in files.decode().split("\0")[:-1]:
        path = ROOT / name
        text = path.read_bytes().decode()
        for match in reference.finditer(text):
            version = match[1]
            if version == target:
                continue
            line = text.count("\n", 0, match.start()) + 1
            if not VERSION.fullmatch(version):
                parser.error(f"{name}:{line}: invalid package reference {match[0]!r}")
            if args.check:
                print(f"{name}:{line}: found {version}, expected {target}", file=sys.stderr)
        updated = reference.sub(prefix + target, text)
        if updated != text:
            changes[path] = updated

    if args.check:
        return int(bool(changes))

    for path, text in changes.items():
        path.write_bytes(text.encode())
        print(path.relative_to(ROOT))
    return 0


if __name__ == "__main__":
    sys.exit(main())
