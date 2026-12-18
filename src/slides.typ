#import "@preview/touying:0.8.1": config-common, touying-slide, touying-slide-wrapper, utils
#import "components.typ": header, footer, cover-page, section-page, cover, author-details, contact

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

  self = utils.merge-dicts(self, footer, header)

  set text(fill: self.colors.text, size: 14pt)
  touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    setting: setting,
    composer: composer,
    ..bodies,
  )
})

/// Introduce the presentation and underline the first author.
#let title-slide(config: (:), affiliations: true) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(self, cover-page(self.colors))
  let body = cover(
    self, self.info.title, self.info.subtitle,
    ..author-details(self.info.authors, affiliations: affiliations),
  )
  touying-slide(self: self, config: config, body)
})

/// Close with the presenter's contact details. Exclude this slide from the total by default.
#let end-slide(
  config: (:),
  thanks: "Thank you for your attention",
  questions: "Questions?",
  affiliations: true,
) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(self, cover-page(self.colors), config-common(freeze-slide-counter: true))
  let body = cover(
    self, thanks, text(weight: "bold", questions),
    contact(self.info.authors.first(), affiliations: affiliations),
  )
  touying-slide(self: self, config: config, body)
})

/// List the top-level sections with links to their dividers.
#let outline-slide(title: auto, config: (:)) = touying-slide-wrapper(self => {
  self.store.title = if title == auto { "Contents" } else { title }
  self = utils.merge-dicts(self, footer, header)
  let body = {
    show outline.entry: it => {
      let location = it.element.location()
      let number = counter(heading).at(location).first()
      let prefix = {
        set text(fill: self.colors.primary)
        text(size: 20pt, weight: "bold", str(number))
        text(size: 8pt, sym.square.filled)
      }
      let inner = text(size: 20pt, weight: "bold", fill: self.colors.text, it.element.body)
      set block(spacing: 2em)
      link(location, it.indented(prefix, inner))
    }
    align(top, block(outline(title: "", target: heading.where(level: 1))))
  }
  touying-slide(self: self, config: config, body)
})

// Touying supplies the heading through self and renders section text separately.
#let new-section-slide(config: (:), _body) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(self, footer, section-page(self.colors))
  set text(fill: self.colors.text)
  let body = stack(
    dir: ttb,
    grid(
      align: (right + bottom, right + bottom, left + horizon),
      columns: (0.22fr, auto, 0.7fr),
      column-gutter: (1pt, 3em),
      text(weight: "bold", size: 128pt, fill: self.colors.primary,
        utils.display-current-heading-number(level: 1, numbering: "1")),
      text(weight: "bold", size: 48pt, fill: self.colors.primary, sym.square.filled),
      text(weight: "bold", size: 64pt, utils.display-current-heading(level: 1, numbered: false)),
    ),
    v(75pt + 5em),
  )
  touying-slide(self: self, config: config, setting: align.with(bottom), body)
})
