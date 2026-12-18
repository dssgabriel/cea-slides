set windows-shell := ["powershell.exe", "-NoProfile", "-Command"]

manifest := read("typst.toml")
name := replace_regex(manifest, '(?ms).*?^name *= *"([a-z0-9-]+)".*', '$1')
version := replace_regex(manifest, '(?ms).*?^version *= *"([0-9]+\.[0-9]+\.[0-9]+)".*', '$1')
export PACKAGE := if name == manifest { error("Invalid package name") } else if version == manifest { error("Invalid package version") } else { name / version }

default:
    @just --list

# Install the package and optionally select fonts with -f text,math,code
[arg("fonts", short="f", long="fonts", pattern="^((text|math|code)(,(text|math|code))*)?$")]
install fonts="": (_install fonts)

[unix]
[script("bash")]
_install $fonts:
    set -eo pipefail
    if [[ $OSTYPE == darwin* ]]; then
        data="$HOME/Library/Application Support"
        font_dir="$HOME/Library/Fonts"
    else
        data="${XDG_DATA_HOME:-$HOME/.local/share}"
        font_dir="$data/fonts"
    fi
    dest="${TYPST_PACKAGE_PATH:-$data/typst/packages}/local/$PACKAGE"

    confirm() {
        local reply
        read -r -p "$1 [y/N] " reply && [[ $reply == [Yy] ]]
    }

    if [[ ! -e $dest ]] || confirm "Replace $dest?"; then
        mkdir -p "$(dirname "$dest")"
        stage=$(mktemp -d "$dest.XXXXXXXX")
        trap 'rm -rf "$stage"' EXIT
        mkdir "$stage/package"
        cp -R src assets template typst.toml LICENSE README.md "$stage/package/"
        if [[ -e $dest ]]; then mv "$dest" "$stage/previous"; fi
        if ! mv "$stage/package" "$dest"; then
            trap - EXIT
            if [[ -e $stage/previous ]]; then mv "$stage/previous" "$dest"; fi
            exit 1
        fi
        printf 'Installed %s\n' "$dest"
    fi

    IFS=',' read -ra families <<< "$fonts"
    for family in "${families[@]}"; do
        case "$family" in
            text) name=Poppins; archive=poppins ;;
            math) name="Libertinus Math"; archive=libertinus-math ;;
            code) name="Geist Mono"; archive=geist-mono ;;
        esac
        if typst fonts | grep -Fx "$name" >/dev/null && ! confirm "Reinstall $name?"; then
            continue
        fi
        mkdir -p "$font_dir"
        unzip -qo "fonts/$archive.zip" -d "$font_dir"
        printf 'Installed %s in %s\n' "$name" "$font_dir"
    done
    if [[ -n $fonts && $OSTYPE != darwin* ]] && command -v fc-cache >/dev/null; then
        fc-cache -f "$font_dir"
    fi

[windows]
[extension(".ps1")]
[script("powershell.exe", "-NoProfile", "-ExecutionPolicy", "RemoteSigned", "-File")]
_install $fonts:
    $ErrorActionPreference = 'Stop'
    $root = $env:TYPST_PACKAGE_PATH
    if (!$root) { $root = Join-Path $env:APPDATA 'typst\packages' }
    $dest = Join-Path $root "local\$env:PACKAGE"
    if (!(Test-Path -LiteralPath $dest) -or (Read-Host "Replace $dest? [y/N]") -eq 'y') {
        $stage = "$dest.$([guid]::NewGuid())"
        New-Item -ItemType Directory -Force -Path $stage | Out-Null
        Copy-Item src,assets,template,typst.toml,LICENSE,README.md -Destination $stage -Recurse
        if (Test-Path -LiteralPath $dest) { Move-Item -LiteralPath $dest -Destination "$stage.old" }
        try {
            Move-Item -LiteralPath $stage -Destination $dest
        } catch {
            if (Test-Path -LiteralPath "$stage.old") { Move-Item -LiteralPath "$stage.old" -Destination $dest }
            throw
        }
        if (Test-Path -LiteralPath "$stage.old") { Remove-Item -LiteralPath "$stage.old" -Recurse -Force }
        Write-Host "Installed $dest"
    }

    if (!$env:fonts) { exit 0 }
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $archives = @{ text = 'poppins'; math = 'libertinus-math'; code = 'geist-mono' }
    $names = @{ text = 'Poppins'; math = 'Libertinus Math'; code = 'Geist Mono' }
    $dir = Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Fonts'
    $key = 'HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts'
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    if (!(Test-Path $key)) { New-Item -Path $key -Force | Out-Null }
    foreach ($family in $env:fonts.Split(',')) {
        $name = $names[$family]
        if ((typst fonts) -contains $name -and (Read-Host "Reinstall $name? [y/N]") -ne 'y') { continue }
        $tmp = Join-Path $env:TEMP ([guid]::NewGuid().ToString())
        try {
            $archive = (Resolve-Path -LiteralPath "fonts\$($archives[$family]).zip").Path
            [IO.Compression.ZipFile]::ExtractToDirectory($archive, $tmp)
            foreach ($font in Get-ChildItem $tmp -Recurse -Filter *.otf) {
                $path = Join-Path $dir $font.Name
                Copy-Item -LiteralPath $font.FullName -Destination $path -Force
                New-ItemProperty -Path $key -Name "$($font.BaseName) (OpenType)" -Value $path -PropertyType String -Force | Out-Null
            }
            Write-Host "Installed $name in $dir"
        } finally {
            if (Test-Path $tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force }
        }
    }

# Run the visual regression suite
test:
    bash tests/run.sh run --no-fail-fast

# Render the examples and build the manual
docs:
    bash docs/build.sh
