#import "@preview/touying:0.8.1": *
#import "/src/lib.typ": *

#show: cea-theme.with(config-info(
  title: [Collaboration],
  authors: (
    (name: [Alex Martin], affiliations: ([Saclay],)),
    (name: [Lou Petit], affiliations: ([Grenoble],), email: "lou@example.org"),
  ),
  corresponding-author-idx: 1,
))

#title-slide()

== Results

Lou presents the joint work.

#end-slide()
