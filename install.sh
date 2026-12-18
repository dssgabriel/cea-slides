#!/usr/bin/env bash
set -eo pipefail

# Resolve relative package paths before changing to the repository directory.
if [[ -n ${TYPST_PACKAGE_PATH:-} ]]; then
    PACKAGE_ROOT=$TYPST_PACKAGE_PATH
    if [[ $PACKAGE_ROOT != /* ]]; then
        PACKAGE_ROOT=$PWD/$PACKAGE_ROOT
    fi
elif [[ $OSTYPE == darwin* ]]; then
    PACKAGE_ROOT="$HOME/Library/Application Support/typst/packages"
else
    PACKAGE_ROOT="${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages"
fi

cd "$(dirname "$0")"
PKG_NAME=$(awk -F '"' '/^name *=/ {print $2; exit}' typst.toml)
PKG_VERSION=$(awk -F '"' '/^version *=/ {print $2; exit}' typst.toml)
TYPST_PKG_DEST="$PACKAGE_ROOT/local/${PKG_NAME:?}/${PKG_VERSION:?}"

install_package() {
    if [[ -e $TYPST_PKG_DEST ]]; then
        printf 'Package already installed at %s\n' "$TYPST_PKG_DEST"
        if ! read -r -p 'Replace? [y/N] ' || [[ $REPLY != [Yy] ]]; then
            return 0
        fi
    fi

    mkdir -p "$PACKAGE_ROOT/local/$PKG_NAME"
    stage=$(mktemp -d "$PACKAGE_ROOT/local/$PKG_NAME/.install.XXXXXXXX")
    trap 'rm -rf "$stage"' EXIT
    cp -R src assets template typst.toml LICENSE README.md "$stage/"
    if [[ -e $TYPST_PKG_DEST ]]; then
        mv "$TYPST_PKG_DEST" "$stage.previous"
    fi
    if ! mv "$stage" "$TYPST_PKG_DEST"; then
        if [[ -e $stage.previous ]]; then
            mv "$stage.previous" "$TYPST_PKG_DEST"
        fi
        return 1
    fi
    trap - EXIT
    rm -rf "$stage.previous"
    printf 'Installed %s\n' "$TYPST_PKG_DEST"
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
