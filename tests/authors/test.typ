#import "@preview/touying:0.8.1": *
#import "/src/lib.typ": *

#show: cea-theme.with(config-info(
  title: [Shared affiliations],
  subtitle: [Only the presenter is underlined],
  authors: (
    (name: [Élise Martin], email: "elise@example.org", affiliations: ([Saclay], [Grenoble])),
    (name: [Marc Diaz], affiliations: ([Grenoble],)),
    (name: [Anna Roy],),
  ),
  extra-logos: box(fill: cea-blue.dark, inset: 8pt, text(white)[Partner]),
  conference: [Workshop],
  date: none,
))

#title-slide()
#end-slide(affiliations: false)
