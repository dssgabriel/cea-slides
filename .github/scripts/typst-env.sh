# Source from the repository root in a build or test script.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# Use this checkout, even with other versions installed.
export TYPST_PACKAGE_PATH="$work/packages"
just install
export TYPST_FONT_PATHS="$work/fonts"
# The baseline uses Poppins Regular from TTF and the other weights from OTF.
# Loading both formats lets filesystem enumeration order decide which face wins.
unzip -qo fonts/poppins.zip '*.otf' '*/Poppins-Regular.ttf' -x '*/Poppins-Regular.otf' -d "$TYPST_FONT_PATHS"
unzip -qo fonts/geist-mono.zip '*.otf' -d "$TYPST_FONT_PATHS"
unzip -qo fonts/libertinus-math.zip '*.otf' -d "$TYPST_FONT_PATHS"

# Freeze datetime.today() in the starter deck at noon UTC on 2026-12-18.
export TZ=UTC SOURCE_DATE_EPOCH=1797595200
