#import "@preview/touying:0.8.1": *
#import "/src/lib.typ": *

#show: cea-theme.with(config-info(
  title: [Numerical methods],
  short-title: [Methods],
  authors: ((name: "Alex Martin",),),
  date: none,
))

== Finite differences

- Choose a grid.
  - Set the spacing to `h`.
+ Sample the function.
  + Evaluate both neighbours.
    + Use the same step size.
+ Compute the central difference.

$ f'(x) approx (f(x+h) - f(x-h)) / (2h) $

```python
def derivative(f, x, h):
    return (f(x + h) - f(x - h)) / (2 * h)
```
