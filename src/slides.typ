#import "@preview/touying:0.8.1": config-common, touying-slide, touying-slide-wrapper, utils
#import "components.typ": header, footer, cover-page, section-page, cover, author-details, contact

// Touying applies config when rendering. Resolve it here too for components
// built before touying-slide, including covers and list markers.
#let page-defaults(self, ..defaults) = utils.merge-dicts(
  self, ..defaults.pos(), (page: self.store.page-overrides),
)

#let content-style(colors, body) = {
  set list(marker: x => {
    let markers = (text(fill: colors.primary, sym.square.filled), sym.square.filled)
    markers.at(calc.min(x, markers.len() - 1))
  })
  set enum(full: true, numbering: (..n) => {
    let level = n.pos().len()
    if level == 1 {
      text(fill: colors.primary)[*#n.pos().last().*]
    } else if level == 2 {
      [*#n.pos().last().*]
    } else {
      [#n.pos().last().]
    }
  })
  body
}

/// Render a content slide with the standard header and footer.
#let slide(
  title: auto,
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  if title != auto {
    self.store.title = title
  }

  self = page-defaults(self, footer, header)

  let colors = utils.merge-dicts(self, config).colors
  set text(fill: colors.text, size: 14pt)
  touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    setting: body => content-style(colors, setting(body)),
    composer: composer,
    ..bodies,
  )
})

/// Introduce the presentation and underline the corresponding author.
#let title-slide(config: (:), affiliations: true) = touying-slide-wrapper(self => {
  let resolved = utils.merge-dicts(self, config)
  self = page-defaults(self, cover-page(resolved.colors))
  let body = cover(
    resolved, resolved.info.title, resolved.info.subtitle,
    ..author-details(resolved, affiliations: affiliations),
  )
  touying-slide(self: self, config: config, body)
})

/// Close with the corresponding author's contact details. Exclude this slide from the total by default.
#let end-slide(
  config: (:),
  thanks: auto,
  questions: auto,
  affiliations: true,
) = touying-slide-wrapper(self => {
  let resolved = utils.merge-dicts(self, config)
  let locale = resolved.store.locale
  let thanks = if thanks == auto { locale.thanks } else { thanks }
  let questions = if questions == auto { locale.questions } else { questions }
  self = page-defaults(self, cover-page(resolved.colors), config-common(freeze-slide-counter: true))
  let body = cover(
    resolved, thanks, if questions != none { text(weight: "bold", questions) },
    contact(resolved.info, affiliations: affiliations),
  )
  touying-slide(self: self, config: config, body)
})

/// List the top-level sections with links to their dividers.
#let outline-slide(title: auto, config: (:)) = touying-slide-wrapper(self => {
  let resolved = utils.merge-dicts(self, config)
  self.store.title = if title == auto { resolved.store.locale.contents } else { title }
  self = page-defaults(self, footer, header)
  let colors = resolved.colors
  let body = {
    show outline.entry: it => {
      let location = it.element.location()
      let number = counter(heading).at(location).first()
      let prefix = {
        set text(fill: colors.primary)
        text(size: 20pt, weight: "bold", str(number))
        text(size: 8pt, sym.square.filled)
      }
      let inner = text(size: 20pt, weight: "bold", fill: colors.text, it.element.body)
      set block(spacing: 2em)
      link(location, it.indented(prefix, inner))
    }
    align(top, block(outline(title: "", target: heading.where(level: 1))))
  }
  touying-slide(self: self, config: config, body)
})

// Touying supplies the heading through self and renders section text separately.
#let new-section-slide(config: (:), _body) = touying-slide-wrapper(self => {
  let colors = utils.merge-dicts(self, config).colors
  self = page-defaults(self, footer, section-page(colors))
  set text(fill: colors.text)
  let body = stack(
    dir: ttb,
    grid(
      align: (right + bottom, right + bottom, left + horizon),
      columns: (0.22fr, auto, 0.7fr),
      column-gutter: (1pt, 3em),
      text(weight: "bold", size: 128pt, fill: colors.primary,
        utils.display-current-heading-number(level: 1, numbering: "1")),
      text(weight: "bold", size: 48pt, fill: colors.primary, sym.square.filled),
      text(weight: "bold", size: 64pt, utils.display-current-heading(level: 1, numbered: false)),
    ),
    v(75pt + 5em),
  )
  touying-slide(self: self, config: config, setting: align.with(bottom), body)
})
