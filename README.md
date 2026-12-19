# CEAnema

CEAnema (pronounced /si.ne.ma/, like the French word *cinéma*) is an unofficial [Touying][touying] theme for scientific [Typst][typst] presentations in the brand identity of the [French Atomic and alternative Energies Commission (CEA)][cea].
CEA does not endorse this package.

You can preview the theme [here][preview].

## Installation

Download the latest tarball from the [release page][latest] and extract it into a directory named `ceanema`.
From the command line, replace `<TAG>` with the release tag.

```sh
curl -fsSL -o ceanema.tar.gz https://github.com/dssgabriel/ceanema/archive/refs/tags/<TAG>.tar.gz
mkdir ceanema
tar -xzf ceanema.tar.gz --strip-components=1 -C ceanema
```

Releases through `v0.2.3` do not include a justfile.
If the release lacks a justfile or you want the development version, clone the tip of `main` instead.

```sh
git clone https://github.com/dssgabriel/ceanema.git
```

With Typst 0.15.0 or later and [just][just] 1.46 or later installed, run the following commands from the parent directory.

```sh
cd ceanema
just install
```

To install the Poppins, Libertinus Math and Geist Mono fonts alongside the package, run `just install --fonts text,math,code` instead.
The installer is supported on all three major platforms: Linux, macOS, and Windows.
Font installation on Linux and macOS requires `unzip`.

## Usage

Save the following as `talk.typ` and run `typst compile talk.typ`.

```typst
#import "@preview/touying:0.8.1": *
#import "@local/ceanema:0.2.3": *

#show: ceanema.with(
  config-info(title: [Heat diffusion], author: [Alex Martin]),
)

#title-slide()

== After the heater switches off

Heat flows from warmer regions to cooler ones.
```

The local import uses the version declared in [typst.toml][manifest].
See the [user guide][guide] for installation details, rendered examples and the API reference.
An optional [agent skill][skill] helps you prepare and review scientific presentations.

## Contributing

Anyone can [report a problem or suggest a feature][issues].
For rendering problems, include a minimal example, your Typst version and a screenshot of the result.

Only pull requests from CEA employees can be accepted.
Before opening one, run `just test` with [Tytanic 0.4.1][tytanic] and `just docs` with [mdBook 0.5.4][mdbook].
For intentional visual changes, review the differences in `tests/<case>/diff/` and refresh only the affected cases with `tests/run.sh update <case>`.

[cea]: https://www.cea.fr/
[guide]: https://dssgabriel.github.io/ceanema/
[issues]: https://github.com/dssgabriel/ceanema/issues
[just]: https://just.systems/
[latest]: https://github.com/dssgabriel/ceanema/releases/latest
[manifest]: typst.toml
[mdbook]: https://github.com/rust-lang/mdBook/releases/tag/v0.5.4
[preview]: docs/preview.pdf
[skill]: https://dssgabriel.github.io/ceanema/agent-skill.html
[touying]: https://typst.app/universe/package/touying/
[typst]: https://typst.app/
[tytanic]: https://github.com/typst-community/tytanic/releases/tag/v0.4.1
