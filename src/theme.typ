#import "@preview/touying:0.8.1": (
  config-colors, config-common, config-page, config-store, touying-slides,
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
  let colors = config-colors(
    // Neutral colors
    text: color-palette.text,
    black: color-palette.black,
    white: color-palette.white,

    // Primary color
    primary: color-palette.primary,

    // Complementary colors
    complementary-dark: color-palette.complementary-dark,
    complementary-light: color-palette.complementary-light,

    // Secondary color
    secondary: color-palette.secondary,
  )

  let store = config-store(title: none)

  let page = config-page(paper: "presentation-" + aspect-ratio)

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
  set list(marker: x => {
    let markers = (text(fill: color-palette.primary, sym.square.filled), sym.square.filled)
    markers.at(calc.min(x, markers.len() - 1))
  })
  set enum(full: true, numbering: (..n) => {
    let level = n.pos().len()
    if level == 1 {
      text(fill: color-palette.primary)[*#n.pos().last().*]
    } else if level == 2 {
      [*#n.pos().last().*]
    } else {
      [#n.pos().last().]
    }
  })

  body
}
