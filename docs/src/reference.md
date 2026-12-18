# API reference

These are the public functions exported by `cea-slides`. The signatures
show default values. Import `config-info`, `config-page`, `config-colors`
and `config-common` from [Touying](https://typst.app/universe/package/touying/).

## cea-theme

```typst
cea-theme(
  aspect-ratio: "16-9",
  lang: "en",
  text-font: "Poppins",
  math-font: "Libertinus Math",
  code-font: "Geist Mono",
  ..args,
  body,
)
```

Apply with `#show: cea-theme.with(...)`. The show rule supplies `body`.
Pass Touying configuration dictionaries as positional arguments.
See [theme settings](configuration.md) and [metadata fields](metadata.md).

## Slide constructors

All four accept a `config` dictionary that applies to that slide.
Use `utils.merge-dicts(...)` from Touying to combine configurations.

### slide

```typst
slide(title: auto, config: (:), repeat: auto, setting: body => body,
      composer: auto, ..bodies)
```

| Argument | Use |
| --- | --- |
| `title` | Override the current level-two heading. |
| `repeat` | Set the number of animation steps explicitly. |
| `setting` | Apply a function to the slide body, such as `align.with(center)`. |
| `composer` | Arrange the bodies using column widths or a custom function. |
| `..bodies` | Supply one or more content blocks. |

[Two-column example](slides.md#two-columns)

### title-slide

```typst
title-slide(config: (:), affiliations: true)
```

Show the title, subtitle, authors and event details.
[Multiple-author example](metadata.md#multiple-authors)

### outline-slide

```typst
outline-slide(title: auto, config: (:))
```

List top-level sections. The default title follows the selected language.
[Outline example](slides.md#sections-and-the-outline)

### end-slide

```typst
end-slide(config: (:), thanks: auto, questions: auto, affiliations: true)
```

Show the corresponding author’s contact details. Override either
[localized message](configuration.md#language-and-dates) or pass
`none` to omit it.

## cube-pattern

```typst
cube-pattern(rows, color: cea-red, size: 18pt)
```

Supply an array of strings containing `#` and `.`. The positive length
`size` is half a cube’s width. See the [rendered example](graphics.md)
and [color constants](graphics.md#palette).
