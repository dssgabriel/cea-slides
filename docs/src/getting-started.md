# Getting started

**cea-slides** is an unofficial [Touying](https://typst.app/universe/package/touying/)
theme for presentations in the visual style of the [CEA](https://www.cea.fr/).
CEA does not endorse this package.

Of the three bundled fonts, only Poppins is an official CEA typeface.
The theme’s author chose Libertinus Math as the default for equations, and Geist Mono for code.
Both complement the rest of the theme and are freely licensed under the SIL Open Font License (OFL).

![The heat diffusion example with the red CEA logo, title and author](generated/quickstart-1.svg)

## Install from source

This manual follows the `main` branch. Install
[Typst](https://github.com/typst/typst/releases) 0.15.0 or later and
[just](https://just.systems/) 1.46 or later. Run the following commands
in Bash on Linux or macOS, or in PowerShell on Windows. The font installation
step requires `unzip` on Linux and macOS.

```sh
git clone https://github.com/dssgabriel/cea-slides.git
cd cea-slides
just install --fonts text,math,code
```

Run `just install` alone if the fonts are already available. To install a
subset, pass a comma-separated list to `-f` or `--fonts`.

```sh
just install -f text,math
just install --fonts code
just install --fonts=text,code
```

Typst downloads Touying 0.8.1 on the first build unless it is cached.

| Option | Family | Used for |
| --- | --- | --- |
| `text` | Poppins | Headings, body text and captions |
| `math` | Libertinus Math | Equations |
| `code` | Geist Mono | Inline code and code blocks |

The installer writes to your user account. It uses
`$XDG_DATA_HOME/typst/packages` (usually `~/.local/share/typst/packages`)
on Linux, `~/Library/Application Support/typst/packages` on macOS, and
`%APPDATA%\typst\packages` on Windows. Set `TYPST_PACKAGE_PATH` to
choose a different package root.

If a font looks wrong, run `typst fonts` and check for these names. You can
also extract the archives in `fonts/` and install the fonts manually.

## Start with the template

```sh
typst init @local/cea-slides:0.2.3 my-talk
typst watch my-talk/main.typ
```

The version after the colon comes from the package’s `typst.toml`. Both
the v0.2.3 release and the current development tree declare `0.2.3`.
Installing one over the other replaces the same local package. Use a
separate `TYPST_PACKAGE_PATH` for both installation and compilation if
you need to keep them apart.

## Start with a blank file

Save this as `talk.typ` and run `typst compile talk.typ`.

```typst
{{#include ../examples/quickstart.typ}}
```

The first import supplies Touying’s configuration functions. The second
supplies the theme and slide constructors. The title slide appears above.
The level-two heading starts the second slide.

![A slide headed “After the heater switches off”](generated/quickstart-2.svg)

Next, [set the language and slide size](configuration.md) or
[add authors and affiliations](metadata.md).
