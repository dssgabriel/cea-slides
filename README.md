# cea-slides

**cea-slides** is a [Touying][touying] theme for crafting [Typst][typst] presentations in accordance with the corporate identity of the [French Atomic Energy and Alternative Energies Commission (CEA)][cea].

Please be aware that it is an **unofficial** theme not endorsed by the CEA, and may not fully adhere to the design specifications.


[Preview the slides](docs/preview.pdf)

## Installation

Use Typst 0.15.0 or newer. The theme and starter deck use Touying 0.8.1.

On Linux or macOS, install the package and all three fonts with Bash and `unzip`.

```sh
git clone https://github.com/dssgabriel/cea-slides.git
cd cea-slides
./install.sh --with-fonts=text,math,code
```

Run `./install.sh` alone to skip font installation. The script respects
`TYPST_PACKAGE_PATH` and asks before replacing an installed version.

### Start a presentation

```sh
typst init @local/cea-slides:0.2.3 my-talk
typst watch my-talk/main.typ
```

For an existing presentation, copy the imports and the `cea-theme.with`
configuration from [the starter deck](template/main.typ). The first author
appears in the footer and provides the contact details on the closing slide.

### Manual package installation

From the repository root, copy the package into the `local` namespace.

```sh
case "$(uname -s)" in
    Darwin) root="$HOME/Library/Application Support/typst/packages" ;;
    *) root="${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages" ;;
esac
dest="${TYPST_PACKAGE_PATH:-$root}/local/cea-slides/0.2.3"
mkdir -p "$dest"
cp -R src assets template typst.toml LICENSE README.md "$dest/"
```

See the [Typst documentation][typst-pkg-doc] for other platforms.

## Theme API

[The package entrypoint](src/lib.typ) exports `cea-theme`, four slide
constructors, `cube-pattern`, `color-palette`, and the individual CEA colors.
Import Touying separately for its configuration and animation functions.

| Constructor | Purpose |
| --- | --- |
| `title-slide()` | Show the title, authors and affiliations. |
| `outline-slide()` | Link to each top-level section. |
| `slide[...]` | Create a content slide with the standard header and footer. |
| `end-slide()` | Show the presenter’s contact details and closing message. |

Use `= Section` for an automatic divider and `== Title` for a content slide.
For explicit layouts, `slide` accepts Touying’s `composer`, `setting`, and
`repeat` arguments.

```typ
#slide(title: [Results], composer: (2fr, 1fr))[
  Measurements
][
  Interpretation
]
```

### Custom cube patterns

Use `#` for a cube and `.` for a gap. The second row shifts half a cube
to the right, and the third aligns with the first.

```typ
#cube-pattern((
  "###..",
  ".####",
  "..###",
), color: cea-blue.dark, size: 12pt)
```

The default color is `cea-red`. The default `size` of `18pt` draws a cube
36pt wide before the outline. The graphic fits the occupied cells, so
empty outer rows and columns add no padding. An empty pattern draws nothing.

## Fonts

The bundled archives include their Open Font License (OFL 1.1) files.

| Installer option | Typeface | Used for |
| --- | --- | --- |
| `text` | Poppins | Body text and headings |
| `math` | Libertinus Math | Equations |
| `code` | Geist Mono | Inline code and code blocks |

To install a subset, pass a comma-separated list such as
`./install.sh --with-fonts=text,code`. To install fonts manually, extract
the archives in `fonts/` and use your operating system’s font installer.

Check which families Typst detects with

```sh
typst fonts | grep -Ex 'Poppins|Libertinus Math|Geist Mono'
```

Alternatively, you can obtain these fonts directly from the official repositories:
- [Poppins](https://github.com/itfoundry/Poppins)
- [Libertinus](https://github.com/alerque/libertinus)
- [Geist](https://github.com/vercel/geist-font)

## Visual regression tests

Install [Tytanic 0.4.1](https://github.com/typst-community/tytanic/releases/tag/v0.4.1)
and put `tt` on your PATH. Run the same checks as CI with Bash and `unzip`.

```sh
tests/run.sh run --no-fail-fast
```

The runner installs the checkout and unpacks the bundled fonts in a temporary
directory. It fixes the date so the starter deck renders consistently. The
first run needs network access to download Touying unless it is already cached.

Each case has a `test.typ` and one reference PNG per page in `ref/`.
Inspect the rendered pages in `out/` and differences in `diff/`, or download
the `slide-comparisons` artifact from a failed GitHub Actions run.

For an intentional layout change, update only the affected cases and review
the new images before committing them. For example, to refresh the section
divider and run the full suite again, use

```sh
tests/run.sh update sections
tests/run.sh
```

[cea]: https://www.cea.fr/
[touying]: https://typst.app/universe/package/touying/
[typst]: https://typst.app/
[typst-pkg-doc]: https://github.com/typst/packages?tab=readme-ov-file#local-packages
