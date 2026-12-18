#import "@preview/touying:0.8.1": *
#import "/src/lib.typ": *

#show: cea-theme.with(
  config-info(title: [Configuration], author: [Alex Martin]),
  config-colors(primary: cea-blue.dark),
  config-page(footer: [Custom footer]),
)

#title-slide(config: config-info(title: [Local title]))

== Global colors

- A blue bullet
+ A blue number

#slide(
  title: [Local colors],
  config: utils.merge-dicts(
    config-colors(primary: cea-glycine, text: cea-blue.dark),
    config-page(footer: [Local footer]),
  ),
)[
  - A purple bullet
  + A purple number
]
