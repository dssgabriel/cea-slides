#import "@preview/touying:0.8.1": *
#import "@local/cea-slides:0.2.3": *

#show: cea-theme.with()

#slide(
  title: [Refining the mesh],
  composer: (2fr, 1fr),
  config: config-colors(primary: cea-archipel),
)[
  Halving the grid spacing doubles the number of intervals
  along the rod.
][
  *Grid spacing* \
  $ h arrow.r h / 2 $
]
