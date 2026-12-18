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

source .github/scripts/typst-env.sh
tt "$@" --warnings promote
