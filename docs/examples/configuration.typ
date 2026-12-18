#import "@preview/touying:0.8.1": *
#import "@local/cea-slides:0.2.3": *

#show: cea-theme.with(
  lang: "fr",
  aspect-ratio: "16-10",
  config-info(
    title: [Diffusion thermique],
    author: [Alex Martin],
    date: datetime(year: 2026, month: 3, day: 14),
  ),
  config-colors(primary: cea-blue.dark),
)

== Conditions aux limites

- La barre est isolée à gauche.
- La température est imposée à droite.

#end-slide()
