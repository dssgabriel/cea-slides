#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
source .github/scripts/typst-env.sh

mkdir -p "$work/generated"
for file in docs/examples/*.typ; do
    name=$(basename "$file" .typ)
    typst compile --ignore-system-fonts "$file" "$work/generated/$name-{p}.svg"
done

# Check the page numbers before replacing the previous previews.
while IFS= read -r image; do
    if [[ ! -f "$work/$image" ]]; then
        echo "Missing example page: $image" >&2
        exit 1
    fi
done < <(grep -hoE 'generated/[a-zA-Z0-9_-]+\.svg' docs/src/*.md)

mkdir -p docs/src/generated
rm -f docs/src/generated/*.svg
cp "$work"/generated/*.svg docs/src/generated/
mdbook build docs
