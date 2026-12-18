#import "@preview/touying:0.8.1": *
#import "@local/cea-slides:0.2.3": *

#show: cea-theme.with(
  config-info(
    title: [Heat diffusion in a metal rod],
    subtitle: [A finite difference model],
    short-title: [Heat diffusion],
    authors: (
      (name: [Alex Martin], affiliations: ([Saclay], [Grenoble])),
      (name: [Lou Petit], affiliations: ([Grenoble],),
       email: "lou@example.org"),
    ),
    corresponding-author-idx: 1,
    conference: [Numerical methods workshop],
    date: datetime(year: 2026, month: 3, day: 14),
  ),
)

#title-slide()
#end-slide(thanks: [Thank you], questions: [Discussion])
