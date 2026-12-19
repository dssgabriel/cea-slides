# Scientific content

## From source material to a talk

Identify the question the audience should be able to answer at the end.
Select the evidence that supports that answer.
For each quantitative claim, keep a working link to the source page, equation, figure, dataset or calculation so the author can check it.
If the manuscript and slides disagree, show the author the discrepancy and ask which result to use.

Choose an order suited to the occasion.

| Occasion | Question to settle with the author | Material to prioritize |
| --- | --- | --- |
| Conference talk | What is the new result? | The gap, the decisive comparison, its scope and limitations |
| Research seminar | What background can the audience assume? | Motivation, intuition, key derivation and evidence |
| Defense | Which contributions are the candidate's? | Individual contributions, validation and limitations, with technical backup |
| Project review | What decision or feedback is needed? | Progress against the baseline, risks, alternatives and next experiment |
| Teaching | What should learners be able to do? | A worked example, a likely misconception and a check for understanding |

When adapting a paper, use the manuscript for notation and claims and the rendered paper to verify figures, captions and context.
Reorder material around the argument of the talk.
For a short slot, agree on the result to protect, then move secondary experiments or derivations into backup slides.
Leave time to explain dense visuals and to distinguish observations from proposed explanations.

## Claims, equations and citations

Write a title that states the question or the supported result.
For example, “Runtime falls as the mesh grows” needs a sequence of measurements at increasing mesh sizes.
If the data only compare two implementations at one mesh size, name the implementations and the tested size.
Ask before interpreting a correlation as a mechanism.

- Preserve symbols, units, uncertainty, sample sizes, normalization, baselines and experimental conditions relevant to the comparison.
- Define unfamiliar symbols before or alongside an equation. Typeset the equation in Typst and explain the term the audience should follow.
- Check numerical transformations against the original data. Distinguish relative changes from percentage points and measured results from projections.
- Cite borrowed results and figures on the slide where they appear. Use supplied bibliographic records or verified source details. Mark an adaptation when the figure has changed.
- If the author supplies conflicting numbers, ask a concrete question such as “Table 2 reports a median while the abstract reports a mean. Which statistic should headline the comparison?”

## Figures and data

### Reuse supplied material

Prefer the author's existing plot function, diagram or vector artwork.
If a Typst paper already defines a Lilaq plot or CeTZ diagram, reuse the relevant definition and dependencies without importing the paper's document-wide styling.
Keep the original data, ordering, scales, colors, legends and annotations when they serve the talk.
Check how the figure renders in the deck before suggesting changes.

Compare typography across the full set of figures and against the theme at presentation size.
When the lettering clashes with the deck or varies inconsistently between figures, **ask the author which font to use** before restyling or carrying the conflict into the final deck.
The author may prefer a family outside the theme.
For example, “The plots use Inter and the diagrams use Helvetica. Which family should I use for figure labels throughout?”
Apply the agreed choice to figure text, preserving mathematical notation and intentional typographic distinctions.
If the labels are embedded in a bitmap or outlined in an SVG, ask for editable source or permission to redraw.
Continue with unaffected slides while awaiting guidance.

### Create new visuals

Choose a chart that exposes the relevant comparison.
Use the plotting library's defaults as a starting point, including Lilaq's palettes for charts and CeTZ's defaults for diagrams.
Reserve CEA colors for theme elements or deliberate emphasis where they help the reader.
Keep established meanings stable across slides, such as a particular color for a reference method.
Use labels, markers or line styles when color alone cannot distinguish series.

Check labels, legends, line weights and contrast at projected size.
If a paper figure is too dense, propose a specific adaptation to the author, such as showing one panel with its original axes and placing the complete figure in the appendix.
Retain uncertainty bands, reference lines and relevant context when adapting it.
