#!/usr/bin/env bash
set -eo pipefail

PKG_NAME=$(grep 'name' typst.toml | cut -d'"' -f2)
PKG_VERSION=$(grep 'version' typst.toml | cut -d'"' -f2)
TYPST_PKG_DEST=$HOME/.local/share/typst/packages/local/${PKG_NAME}/${PKG_VERSION}
print_phase() {
    pkg=$1
    phase=$2
    printf '\033[34m==>\033[0m %s: Executing phase `%s`\n' $pkg $phase
}
install_package() {
    # Check if package is already installed
    if [ -d "$TYPST_PKG_DEST" ]; then
        printf '\033[1;32m[+]\033[0m package already installed (%s-%s)\n' $PKG_NAME $PKG_VERSION
        read -p "replace? [y/N]: " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            return
        fi
        rm -rf "$TYPST_PKG_DEST"
    fi

    printf '\033[1;34m==>\033[0;1m Installing local Typst package `\033[32m%s-%s\033[0m`\n' $PKG_NAME $PKG_VERSION

    print_phase "$PKG_NAME" "prepare"
    mkdir -p $TYPST_PKG_DEST

    print_phase "$PKG_NAME" "install"
    cp -r src/ assets/ template/ typst.toml LICENSE README.md $TYPST_PKG_DEST

    printf '\033[1;32m[+]\033[0m %s\n' $TYPST_PKG_DEST
}
if [[ $OSTYPE == darwin* ]]; then
    FONT_DIR="$HOME/Library/Fonts"
else
    FONT_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/fonts"
fi

install_font() {
    local name archive
    case "$1" in
        text) name=Poppins; archive=poppins ;;
        math) name="Libertinus Math"; archive=libertinus-math ;;
        code) name="Geist Mono"; archive=geist-mono ;;
    esac

    if typst fonts | grep -Fx "$name" >/dev/null; then
        printf '%s is already available in Typst.\n' "$name"
        if ! read -r -p 'Install anyway? [y/N] ' || [[ $REPLY != [Yy] ]]; then
            return 0
        fi
    fi

    mkdir -p "$FONT_DIR"
    unzip -qo "fonts/$archive.zip" -d "$FONT_DIR"
    if [[ $OSTYPE != darwin* ]] && command -v fc-cache >/dev/null; then
        fc-cache -f "$FONT_DIR"
    fi
    printf 'Installed %s in %s\n' "$name" "$FONT_DIR"
}

fonts=()
for arg in "$@"; do
    if [[ ! $arg =~ ^--with-fonts=(text|math|code)(,(text|math|code))*$ ]]; then
        printf 'Usage: %s [--with-fonts=text,math,code]\n' "$0" >&2
        exit 1
    fi
    IFS=',' read -ra types <<< "${arg#*=}"
    fonts+=("${types[@]}")
done

install_package
for font in "${fonts[@]}"; do
    install_font "$font"
done
