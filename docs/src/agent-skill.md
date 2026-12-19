# Agent skill

The optional CEAnema skill helps an agent plan a scientific talk, write editable Typst slides and review the rendered PDF.
It includes the matching API documentation and runnable examples so the agent can consult them offline.
You still need to [install the theme](getting-started.md#install-from-source) separately to compile slides.

## Get the archive

Look for `ceanema-skill-<version>.tar.gz` under **Assets** on the [release page][releases] for your version of CEAnema.
The skill first appeared after v0.2.3.
If you are working from source or your release has no skill asset, [build the archive](#build-from-source) from a checkout that includes the skill.

## Install the skill

Extract the archive into the skills directory used by your agent.
It contains a top-level `ceanema/` directory, so the resulting path should end in `ceanema/SKILL.md`.
When upgrading, move your existing `ceanema/` directory outside the skills directory first to preserve any local edits.

| Agent | For your account | For one project |
| --- | --- | --- |
| [Codex][codex] | `~/.agents/skills/` | `.agents/skills/` |
| [Claude Code][claude] | `~/.claude/skills/` | `.claude/skills/` |

For example, to install for your Codex account, run these commands in Bash from the download directory.
Replace `VERSION` with the number in the downloaded filename, without the leading `v`.

```sh
mkdir -p "$HOME/.agents/skills"
tar -xzf ceanema-skill-VERSION.tar.gz -C "$HOME/.agents/skills"
```

For another agent, choose its documented skill directory.
Start a new session in your presentation project and select the skill with `$ceanema` in Codex or `/ceanema` in Claude Code.

## Try it

> Turn the supplied paper into a 15-minute CEAnema talk for a numerical methods seminar.
> Propose an outline before writing the slides.
> Reuse the plots from the paper and ask me about any conflicting figure fonts.

For a review, you can ask for specific checks without granting permission to edit the deck.

> Review the PDF and Typst sources for this talk.
> Check the equations, overlays and figure readability.
> Report findings by slide number and leave the sources untouched.

## Build from source

Run the following command at the root of the CEAnema source tree with Python 3.11 or later.

```sh
python3 .github/scripts/package-skill.py
```

The script writes the archive to `dist/` using the version in `typst.toml`.
It needs only the Python standard library.
The source directory `skills/ceanema/` alone omits the manual and examples.

For a release, download `ceanema-skill-<version>.tar.gz` from the tag's CI run and attach it to the matching GitHub release.
The build checks that the tag matches the package version.

[releases]: https://github.com/dssgabriel/ceanema/releases
[codex]: https://developers.openai.com/codex/skills/
[claude]: https://code.claude.com/docs/en/skills
