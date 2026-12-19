"""Build the standalone CEAnema skill from a source tree (Python 3.11+)."""

import argparse
import gzip
import io
from pathlib import Path
import posixpath
import re
import tarfile
import tomllib

ROOT = Path(__file__).resolve().parents[2]
SKILL = ROOT / "skills/ceanema"
DOCS = ROOT / "docs"
CHAPTERS = ("getting-started", "configuration", "metadata", "slides", "graphics", "reference")
INCLUDE = re.compile(r"{{#include \.\./examples/([\w-]+\.typ)}}")
PREVIEW = re.compile(r"^!\[.*?\]\(generated/[^)]+\.svg\)\n\n?", re.MULTILINE)
MANUAL = re.compile(r"\(https://dssgabriel\.github\.io/ceanema/([\w-]+)\.html\)")


def collect(version):
    files = {"LICENSE": (ROOT / "LICENSE").read_bytes()}
    files["SKILL.md"] = (SKILL / "SKILL.md").read_bytes()
    for path in (SKILL / "references").glob("*.md"):
        text = path.read_text(encoding="utf-8")
        files[f"references/{path.name}"] = MANUAL.sub(r"(api/\1.md)", text).encode()

    def include(match):
        name = match[1]
        example = (DOCS / "examples" / name).read_bytes()
        files[f"examples/{name}"] = example
        return example.decode().rstrip()

    for chapter in CHAPTERS:
        text = (DOCS / "src" / f"{chapter}.md").read_text(encoding="utf-8")
        text = INCLUDE.sub(include, PREVIEW.sub("", text))
        if "{{#" in text or "](generated/" in text:
            raise ValueError(f"{chapter}.md: unresolved mdBook directive or preview")
        files[f"references/api/{chapter}.md"] = text.encode()

    for name, data in files.items():
        text = data.decode()
        for pin in re.findall(r"@local/ceanema:([\w.+-]+)", text):
            if pin != version:
                raise ValueError(f"{name}: expected CEAnema {version}, found {pin}")
        if name.endswith(".md"):
            for link in re.findall(r"\]\(([^)#]+)", text):
                if "://" in link:
                    continue
                target = posixpath.normpath(posixpath.join(posixpath.dirname(name), link))
                if target not in files:
                    raise ValueError(f"{name}: missing local link target {link}")
    return files


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=ROOT / "dist")
    parser.add_argument("--tag", help="require the release tag to match typst.toml")
    args = parser.parse_args()
    with (ROOT / "typst.toml").open("rb") as manifest:
        version = tomllib.load(manifest)["package"]["version"]
    if args.tag and args.tag != f"v{version}":
        parser.error(f"tag {args.tag} does not match v{version}")

    try:
        files = collect(version)
    except (ValueError, FileNotFoundError) as error:
        parser.error(str(error))
    args.output.mkdir(parents=True, exist_ok=True)
    path = args.output / f"ceanema-skill-{version}.tar.gz"
    # Stable paths, permissions and timestamps keep CI and local archives comparable.
    with gzip.GzipFile(path, "wb", mtime=0) as stream:
        with tarfile.open(fileobj=stream, mode="w") as archive:
            for name, data in sorted(files.items()):
                entry = tarfile.TarInfo(f"ceanema/{name}")
                entry.size = len(data)
                archive.addfile(entry, io.BytesIO(data))
    print(path)


if __name__ == "__main__":
    main()
