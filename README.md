# cea-slides

An (unofficial) [Touying][touying] theme for crafting scientific [Typst][typst] presentations in the corporate identity of the [French Atomic and alternative Energies Commission (CEA)][cea].
CEA does not endorse this package.

You can preview the theme [here][preview].

## Installation

Download **Source code (tar.gz)** from the [latest release][latest] and extract it into a directory named `cea-slides`.
From the command line, replace `<TAG>` with the release tag.

```sh
curl -fsSL -o cea-slides.tar.gz https://github.com/dssgabriel/cea-slides/archive/refs/tags/<TAG>.tar.gz
mkdir cea-slides
tar -xzf cea-slides.tar.gz --strip-components=1 -C cea-slides
```

Releases through `v0.2.3` do not include a justfile.
If the release lacks a justfile or you want the development version, clone the tip of `main` instead.

```sh
git clone https://github.com/dssgabriel/cea-slides.git
```

With Typst 0.15.0 or later and [just][just] 1.46 or later installed, run the following commands from the parent directory.

```sh
cd cea-slides
just install
```

To install the Poppins, Libertinus Math and Geist Mono fonts alongside the package, run `just install --fonts text,math,code` instead.
The installer is supported on all three major platforms: Linux, macOS, and Windows.
Font installation on Linux and macOS requires `unzip`.

The installer respects `TYPST_PACKAGE_PATH` and asks before replacing an installed version.

### Start a presentation

```sh
typst init @local/cea-slides:0.2.3 my-talk
typst watch my-talk/main.typ
```

For an existing presentation, copy the imports and the `cea-theme.with` configuration from [the starter deck][template].
The first author appears in the footer and provides the contact details on the closing slide.

## Theme API

[The package entrypoint][entrypoint] exports `cea-theme`, four slide constructors, `cube-pattern`, `color-palette`, and the individual CEA colors.
Import Touying separately for its configuration and animation functions.

| Constructor | Purpose |
| --- | --- |
| `title-slide()` | Show the title, authors and affiliations. |
| `outline-slide()` | Link to each top-level section. |
| `slide[...]` | Create a content slide with the standard header and footer. |
| `end-slide()` | Show the presenter’s contact details and closing message. |

Use `= Section` for an automatic divider and `== Title` for a content slide.
For explicit layouts, `slide` accepts Touying’s `composer`, `setting`, and `repeat` arguments.

```typ
#slide(title: [Results], composer: (2fr, 1fr))[
  Measurements
][
  Interpretation
]
```

### Custom cube patterns

Use `#` for a cube and `.` for a gap.
The second row shifts half a cube to the right, and the third aligns with the first.

```typ
#cube-pattern((
  "###..",
  ".####",
  "..###",
), color: cea-blue.dark, size: 12pt)
```

The default color is `cea-red`.
The default `size` of `18pt` draws a cube 36pt wide before the outline.
The graphic fits the occupied cells, so empty outer rows and columns add no padding.
An empty pattern draws nothing.

## Fonts

Of the three bundled fonts, only Poppins is an official CEA typeface.
The theme’s author chose Libertinus Math as the default for equations, and Geist Mono for code.
Both complement the rest of the theme and are freely licensed under the SIL Open Font License (OFL).
Each archive includes its OFL 1.1 license file.

| Installer option | Typeface | Used for |
| --- | --- | --- |
| `text` | Poppins | Body text and headings |
| `math` | Libertinus Math | Equations |
| `code` | Geist Mono | Inline code and code blocks |

To install a subset, pass a comma-separated list such as `just install -f text,code`.

Run `typst fonts` to check which families Typst detects.

## Visual regression tests

Install [Tytanic 0.4.1][tytanic] and put `tt` on your PATH.
Run the same checks as CI with Bash and `unzip`.

```sh
just test
```

The runner installs the checkout and unpacks the bundled fonts in a temporary directory.
It fixes the date so the starter deck renders consistently.
The first run needs network access to download Touying unless it is already cached.

Each case has a `test.typ` and one reference PNG per page in `ref/`.
Inspect the rendered pages in `out/` and differences in `diff/`, or download the `slide-comparisons` artifact from a failed GitHub Actions run.

For an intentional layout change, update only the affected cases and review the new images before committing them.
The following commands refresh the section divider and rerun the full suite.

```sh
tests/run.sh update sections
tests/run.sh
```

[cea]: https://www.cea.fr/
[entrypoint]: src/lib.typ
[just]: https://just.systems/
[latest]: https://github.com/dssgabriel/cea-slides/releases/latest
[preview]: docs/preview.pdf
[template]: template/main.typ
[touying]: https://typst.app/universe/package/touying/
[typst]: https://typst.app/
[tytanic]: https://github.com/typst-community/tytanic/releases/tag/v0.4.1
