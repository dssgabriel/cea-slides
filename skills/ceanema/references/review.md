# Reviewing a CEAnema deck

## Build a clean preview

Use the project's documented build command and entry point.
For a standalone deck, the following commands produce a PDF and one image per physical page.
Use a fresh preview directory outside the sources so an earlier build cannot leave stale pages in the review.

```sh
preview=$(mktemp -d)
typst compile main.typ "$preview/talk.pdf"
typst compile --format png --ppi 144 main.typ "$preview/page-{p}.png"
```

Keep the same package and font paths, root, inputs and other project options for both builds.
Resolve missing assets, unresolved references, unexpected substitutions and compilation warnings relevant to the task.
If the environment cannot render the presentation, identify the blocker and distinguish source-only findings from visual findings.

## Inspect the rendered pages

Review pages in numerical order, including intermediate reveals.
For a localized edit, inspect the affected pages and their neighbors.
Expand to the full deck when a change affects shared styling, section boundaries, fonts or numbering.

- **Covers** — Compare the names, author order, highlighted correspondent, affiliations, event, date, partner logos and closing contact against the brief. Look for clipping and collisions.
- **Navigation** — Check that the outline matches the sections and links to the intended dividers. Look for accidental slides between a divider and its first heading.
- **Counters** — Distinguish PDF page numbers from logical slide numbers. Reveals share a slide number. By default the closing slide and appendix do not increase the main total.
- **Layout** — Inspect long headings, the footer, column boundaries, display equations and code. Check for overlap, truncation, orphaned labels and unintended extra pages.
- **Figures** — Read axes, units, legends, citations and annotations at presentation size. Check consistency across figures. Follow the [font decision procedure](scientific-content.md#figures-and-data) if they conflict.
- **Reveals** — Verify that each step keeps the context needed to interpret it and that nothing shifts or disappears unintentionally.

## Check the argument

Read the slide titles in sequence.
Can the intended audience follow how the evidence leads to the conclusion?
Trace headline results back to the supplied sources and check that the slide preserves relevant qualifications.
Look for undefined symbols, unexplained acronyms, missing credit and inconsistent terminology.
Assess pacing against the available speaking time, allowing for demonstrations and questions.
Label timing as an estimate unless the author supplied rehearsal measurements.

## Report or repair

For a review, put the most consequential findings first.
Give the slide title, logical number and PDF page or reveal where useful, the observed issue and a concrete remedy.
For example, “Mesh convergence, slide 7, PDF page 10 — the legend covers the two finest meshes. Move it above the plot so the convergence trend is visible.”
Separate factual corrections from questions for the author and optional editorial suggestions.

When editing, fix issues within scope and render again.
For crowded slides, try a shorter heading, a clearer layout or a split at a natural break before reducing type size.
Check the final PDF against the reviewed source and deliver it with the requested editable files.
Keep temporary page images out of the deliverable unless requested.
