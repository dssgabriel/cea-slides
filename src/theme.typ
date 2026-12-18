#import "@preview/touying:0.8.1": (
  config-colors, config-common, config-page, config-store, touying-slides, utils,
)
#import "colors.typ": color-palette
#import "slides.typ": slide, new-section-slide

#let cea-theme(
  aspect-ratio: "16-9",
  lang: "en",
  text-font: "Poppins",
  math-font: "Libertinus Math",
  code-font: "Geist Mono",
  ..args,
  body
) = {
  let colors = config-colors(..color-palette)
  // Reapply explicit page options after each slide selects its decorations.
  let overrides = utils.merge-dicts((:), ..args.pos())
  let store = config-store(title: none, page-overrides: overrides.at("page", default: (:)))
  let page = config-page(..utils.page-args-from-aspect-ratio(aspect-ratio))

  let common = config-common(
    slide-fn: slide,
    new-section-slide-fn: new-section-slide,
    receive-body-for-new-section-slide-fn: false,
    datetime-format: "[year]-[month]-[day]",
  )

  show: touying-slides.with(page, common, colors, store, ..args)

  show math.equation: set text(font: math-font)

  show raw: set text(font: code-font, size: 12pt)
  show raw.where(block: false): box.with(
    fill: luma(240),
    inset: (x: 3pt, y: 0pt),
    outset: (y: 3pt),
    radius: 2pt,
  )
  show raw.where(block: true): block.with(
    fill: luma(240),
    inset: 10pt,
    radius: 4pt,
  )

  set heading(numbering: "1.")
  set text(lang: lang, font: text-font)

  body
}
