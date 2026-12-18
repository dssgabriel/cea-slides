#import "colors.typ": cea-red

#let raw-data = read("../assets/cea-logo.svg", encoding: none)

#let logo(background, text) = {
  bytes(
    raw-data.slice(0, 383) + bytes(background.to-hex()) + raw-data.slice(390, 404) + bytes(text.to-hex()) + raw-data.slice(411),
  )
}

// SVG coordinates use ASCII hyphens, including for negative viewBox origins.
#let svg-number(value) = str(value).replace("−", "-")

#let svg-header(width, height) = {
  let start = bytes(
    "<?xml version=\"1.0\" encoding=\"utf-8\"?> <svg version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" x=\"0\" y=\"0\" viewBox=\"0 0 ",
  )
  let middle-0 = bytes("pt ")
  let middle-1 = bytes("pt\" width=\"")
  let middle-2 = bytes("pt\" height=\"")
  let end = bytes("pt\" xml:space=\"preserve\">")

  bytes(
    start + bytes(str(width.abs.pt())) + middle-0 + bytes(str(height.abs.pt())) + middle-1 + bytes(str(width.abs.pt())) + middle-2 + bytes(str(height.abs.pt())) + end,
  )
}

#let svg-style(color) = {
  let start = bytes("<style type=\"text/css\"> .st0{fill:")
  let middle = bytes("; stroke:none;} .st1{fill: none; stroke:")
  let end = bytes("; stroke-width: 0.03;} </style>")

  bytes(start + bytes(color.to-hex()) + middle + bytes(color.to-hex()) + end)
}

// The original artwork uses a rounded reciprocal of the row pitch (1 / 1.67).
// Preserve that scale so the cube strokes rasterize as before.
#let svg-cube-def = bytes("
<defs><g id=\"cube\" transform=\"scale(1, 0.5988)\">
  <path class=\"st1\" d=\"m 0,0.9 -1,-0.77 0,-0.9 1,-0.77 1,0.77 0,0.9 -1,0.77 z\"/>
  <path class=\"st1\" d=\"m 0,0 0,0.9\"/>
  <path class=\"st1\" d=\"m 0,0 1,-0.77\"/>
  <path class=\"st1\" d=\"m 0,0 -1,-0.77\"/>
  <path class=\"st0\" d=\"m 0,0 0,0.9 -1,-0.77 0,-0.9 1,0.77 z\"/>
</g></defs>")

#let svg-new-cube(x, y) = {
  let start = bytes("<use href=\"#cube\" x=\"")
  let middle = bytes("\" y=\"")
  let end = bytes("\" />")

  bytes(start + bytes(svg-number(x)) + middle + bytes(str(y)) + end)
}

#let svg-cube-group(positions) = {
  // Each cube spans two horizontal units. Rows are 1.67 × 18 units apart.
  let start = bytes("<g transform=\"scale(18, 30.06)\">")
  let end = bytes("</g>")

  bytes(start + positions.map(pos => {
    svg-new-cube(..pos)
  }).sum(default: bytes("")) + end)
}

#let svg-footer = bytes("</svg>")

#let cubes(header, color, positions) = {
  header + svg-style(color) + svg-cube-def + svg-cube-group(positions) + svg-footer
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

#let decoration(color, pattern) = layout(size =>
  image(cubes(svg-header(size.width, size.height), color, pattern))
)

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

  // Bound the occupied cells, allowing for the stroke at the cube vertices.
  let xs = positions.map(pos => pos.first() * 18)
  let ys = positions.map(pos => pos.last() * 30.06)
  let left = calc.min(..xs) - 18.5
  let top = calc.min(..ys) - 1.54 * 18 - 0.5
  let width = calc.max(..xs) + 18.5 - left
  let height = calc.max(..ys) + 0.9 * 18 + 0.5 - top
  let bounds = (left, top, width, height).map(svg-number).join(" ")
  let header = bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"" + bounds + "\">")
  image(cubes(header, color, positions), width: size * (width / 18))
}
