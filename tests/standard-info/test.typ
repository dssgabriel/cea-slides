#import "@preview/touying:0.8.1": *
#import "/src/lib.typ": *

#show: cea-theme.with(config-info(
  title: [Scientific computing],
  author: [Alex Martin],
  institution: [CEA Saclay],
  contact: link("https://example.org")[Project website],
  logo: box(fill: cea-gray, inset: 6pt, text(white)[Lab]),
))

#title-slide()
#end-slide()
