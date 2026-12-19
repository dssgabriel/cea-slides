# Writing slides

A single `=` starts a section and generates a numbered divider. A double
`==` starts a content slide and supplies its header. A paragraph directly
after a section title gets its own slide after the divider.

## Sections and the outline

```typst
{{#include ../examples/structure.typ}}
```

The outline lists top-level sections. Select an entry in the PDF to jump
to its divider.

![Outline with links to Physical model and Numerical method](generated/structure-1.svg)

The first section creates a numbered divider.

![Numbered Physical model section divider](generated/structure-2.svg)

The next heading opens the first content slide. Its footer counts the
outline and divider as slides 1 and 2.

![Heat equation on the third slide](generated/structure-3.svg)

For a long heading, append `#short-heading[Compact title]` to the heading
line. Touying can then use the short form when the full title does not fit.

## Two columns

Use `slide` directly to control layout. Each content block supplies one
column. In this example the first column gets twice the width of the second.
The teal accent applies only to this slide.

```typst
{{#include ../examples/columns.typ}}
```

![Two columns showing a mesh refinement explanation and the change in grid spacing](generated/columns-1.svg)

## Reveals and numbering

Insert `#pause` between two paragraphs to reveal the second on the next
step. Both PDF pages keep the same slide number.

By default, `#end-slide()` leaves the closing slide out of the total.
Use `#end-slide(config: config-common(freeze-slide-counter: false))`
to count it. Place `#show: appendix` before your backup slides to keep
them out of the main total.

See [Authors and metadata](metadata.md#corresponding-author) for the
closing contact block and [the API reference](reference.md) for all four
slide constructors.
