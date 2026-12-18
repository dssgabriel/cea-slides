#import "@preview/touying:0.8.1": *
#import "@local/cea-slides:0.2.3": *

#show: cea-theme.with()

#outline-slide(title: [Today’s questions])

= Physical model

== How does temperature change?

$ (partial T)/(partial t) = alpha (partial^2 T)/(partial x^2) $

= Numerical method

== How do we approximate the derivative?

Use the temperatures at the two neighbouring points.
