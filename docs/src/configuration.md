# Theme configuration

Apply `cea-theme` once with a document-level show rule. Its named arguments
select language, slide dimensions and fonts. Pass Touying configuration
dictionaries such as `config-info(...)` and `config-colors(...)` as positional
arguments.

## A French presentation in 16:10

```typst
{{#include ../examples/configuration.typ}}
```

![French slide with a blue heading, blue list markers and a date in day/month/year order](generated/configuration-1.svg)

The default aspect ratio is `"16-9"`. For a projector with a different
shape, use `"4-3"`, `"16-10"` or another pair of positive numbers separated
by a hyphen. Check the cover and long headings on unusually wide or tall
slides. The logo, type sizes and margins do not all scale together.

## Language and dates

The theme supplies these labels. Your own titles and slide text stay as written.

| Element | `lang: "en"` | `lang: "fr"` |
| --- | --- | --- |
| Outline | Contents | Sommaire |
| Closing line | Thank you for your attention | Merci de votre attention |
| Prompt | Questions? | Des questions ? |
| Final author separator | & | et |
| Example date | 2026-03-14 | 14/03/2026 |

Other languages use English labels. To change one label, pass
`title:` to `outline-slide` or `thanks:` and `questions:` to `end-slide`.
Use `config-common(datetime-format: "[year]")` to show only the year.
Date formatting applies to `datetime` values. Content such as
`date: [Spring 2026]` appears verbatim.

![Closing slide with “Merci de votre attention” and “Des questions ?”](generated/configuration-2.svg)

## Fonts and overrides

Use `text-font`, `math-font` and `code-font` to change the
[default families](getting-started.md#install-from-source).
The fonts must be available to the compiler.

A setting passed to the theme applies across the deck. A slide’s
`config:` argument takes precedence for that slide. For example, use
`config-page(footer: none)` to suppress the footer, or
`config-colors(primary: cea-archipel)` to change the accent.
See the [two-column example](slides.md#two-columns).
