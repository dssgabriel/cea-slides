#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
if [[ $# == 0 ]]; then
    set -- run
fi

# Without references Tytanic can compile a fixture without comparing it.
if [[ $1 == run ]]; then
    for test in tests/*/test.typ; do
        if [[ ! -f ${test%/*}/ref/1.png ]]; then
            echo "Missing reference images for $test" >&2
            exit 1
        fi
    done
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# Exercise the starter deck against this checkout, even with other versions installed.
export TYPST_PACKAGE_PATH="$work/packages"
./install.sh
export TYPST_FONT_PATHS="$work/fonts"
for archive in fonts/*.zip; do
    unzip -qo "$archive" -d "$TYPST_FONT_PATHS"
done

# Freeze datetime.today() in the starter deck at noon UTC on 2026-12-18.
export TZ=UTC SOURCE_DATE_EPOCH=1797595200
tt "$@" --warnings promote
