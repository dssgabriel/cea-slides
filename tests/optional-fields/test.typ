#import "@preview/touying:0.6.1": *
#import "/src/lib.typ": *

#show: cea-theme.with(config-info(
  title: [No conference or affiliations],
  authors: ((name: "Alex Martin", email: "alex@example.org"),),
  date: [2026],
))

#title-slide(affiliations: false)

== The closing slide counts

The footer should read 2/3.

#end-slide(config: config-common(freeze-slide-counter: false))
