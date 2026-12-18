#import "colors.typ": cea-red

#let cea-logo = read("../assets/cea-logo.svg", encoding: none)

// Geometry in SVG user units. The rounded vertical scale preserves the
// original artwork's stroke placement.
#let half-width = 18
#let row-height = 1.67 * half-width
#let cube = "
<defs>
  <g id=\"cube\" transform=\"scale(1, 0.5988)\">
    <g fill=\"none\" stroke=\"currentColor\" stroke-width=\"0.03\">
      <path d=\"m 0,0.9 -1,-0.77 0,-0.9 1,-0.77 1,0.77 0,0.9 -1,0.77 z\"/>
      <path d=\"m 0,0 0,0.9\"/>
      <path d=\"m 0,0 1,-0.77\"/>
      <path d=\"m 0,0 -1,-0.77\"/>
    </g>
    <path fill=\"currentColor\" d=\"m 0,0 0,0.9 -1,-0.77 0,-0.9 1,0.77 z\"/>
  </g>
</defs>"

// Typst uses a Unicode minus sign, but SVG expects an ASCII hyphen.
#let svg-number(value) = str(value).replace("−", "-")

#let cubes(viewport, color, positions) = {
  let scale = str(half-width) + " " + str(row-height)
  let cells = positions.map(((x, y)) =>
    "<use href=\"#cube\" x=\"" + svg-number(x) + "\" y=\"" + svg-number(y) + "\"/>"
  ).join()
  bytes(
    "<svg xmlns=\"http://www.w3.org/2000/svg\" " + viewport + " color=\"" + color.to-hex() + "\">"
    + cube + "<g transform=\"scale(" + scale + ")\">" + cells + "</g></svg>"
  )
}

// In cube units the width is 2 and adjacent rows share a sloping edge.
// Stagger alternate rows by half a cube, centered on the pattern origin.
#let pattern(rows, offset: 0) = {
  let positions = ()
  for (row, cells) in rows.enumerate() {
    let stagger = calc.rem(row, 2) - 0.5
    for (column, cell) in cells.clusters().enumerate() {
      if cell == "#" {
        positions.push((2 * (offset + column) + stagger, row + 0.5))
      }
    }
  }
  positions
}

#let header-pattern = pattern((
  "##.#######",
  "...##.####",
  ".......###",
), offset: 23)

#let cover-pattern = pattern((
  "###########",
  "###########",
  "###########",
  "##..#######",
  "....#######",
  "....#######",
  "....#######",
  "....##.####",
  "........###",
), offset: 21)

#let section-pattern = pattern((
  "################################",
  "################################",
))

// Slide decorations use the full page or header as their clipping viewport.
#let decoration(color, pattern) = layout(size => {
  let viewport = "width=\"" + str(size.width.pt()) + "pt\" height=\"" + str(size.height.pt()) + "pt\""
  image(cubes(viewport, color, pattern))
})

/// Draw a staggered grid of cubes. Each # marks a cube and each . a gap.
/// Size is half the width of one cube, excluding its outline.
#let cube-pattern(rows, color: cea-red, size: 18pt) = {
  assert(type(rows) == array, message: "Expected an array of pattern strings.")
  assert(type(size) == length and size > 0pt, message: "Expected a positive cube size.")
  for row in rows {
    assert(type(row) == str and row.match(regex("[^.#]")) == none,
      message: "Pattern rows must contain only '#' and '.'.")
  }
  let positions = pattern(rows)
  if positions.len() == 0 { return none }

  // Fit the occupied cells, including the stroke at each vertex.
  let padding = 0.5
  let xs = positions.map(pos => pos.first() * half-width)
  let ys = positions.map(pos => pos.last() * row-height)
  let left = calc.min(..xs) - half-width - padding
  let top = calc.min(..ys) - 1.54 * half-width - padding
  let width = calc.max(..xs) + half-width + padding - left
  let height = calc.max(..ys) + 0.9 * half-width + padding - top
  let bounds = (left, top, width, height).map(svg-number).join(" ")
  let svg = cubes("viewBox=\"" + bounds + "\"", color, positions)
  image(svg, width: size * (width / half-width))
}
