#import "@preview/touying:0.8.1": config-page, utils
#import "graphics.typ" as graphics

#let event-info(self) = {
  let conference = self.info.at("conference", default: none)
  (conference, utils.display-info-date(self))
    .filter(field => field not in (none, "", []))
    .join([ --- ])
}

#let footer = config-page(
  footer: self => {
    set text(size: 10pt, fill: self.colors.text)
    let info = self.info
    let title = if info.short-title == auto { info.title } else { info.short-title }

    align(bottom, block(
      width: 100%,
      height: 40pt,
      inset: (rest: 8pt, right: 8pt + 1em),
      fill: self.colors.white,
      grid(
        align: (center + horizon, left + horizon, left + horizon, right + horizon),
        columns: (4%, 1fr, auto, auto),
        column-gutter: 1em,
        image(graphics.logo(self.colors.primary, self.colors.white), height: 24pt),
        block(width: 100%)[#title --- #info.authors.first().name],
        event-info(self),
        text(weight: "bold", fill: self.colors.primary, context {
          utils.slide-counter.display("1/") + utils.last-slide-number
        }),
      ),
    ))
  },
  footer-descent: 0%,
  margin: (bottom: 20pt + 5%),
)

#let header = config-page(
  header: self => {
    set text(weight: "bold", fill: self.colors.primary, size: 28pt)
    let title = if self.store.title != none {
      utils.call-or-display(self, self.store.title)
    } else {
      utils.display-current-heading(level: 2, numbered: false)
    }

    align(top, block(width: 100%, height: 70pt, fill: self.colors.white, {
      place(top + right, graphics.decoration(self.colors.primary, graphics.header-pattern))
      block(height: 100%, width: 100%, inset: 1em, title)
    }))
  },
  header-ascent: 0%,
  margin: (top: 50pt + 5%),
)

#let cover-page(colors) = config-page(
  fill: colors.white,
  background: place(top + right, graphics.decoration(colors.primary, graphics.cover-pattern)),
)

#let section-page(colors) = config-page(
  fill: colors.white,
  background: graphics.decoration(colors.primary, graphics.section-pattern),
)

// Keep each detail as a separate stack item so the cover controls spacing.
#let cover(self, title, subtitle, ..details) = {
  set text(fill: self.colors.text)
  stack(
    dir: ttb,
    spacing: 5%,
    stack(
      dir: ltr,
      spacing: 5%,
      image(graphics.logo(self.colors.primary, self.colors.white), height: 40%),
      self.info.at("extra-logos", default: none),
    ),
    v(10%),
    text(size: 36pt, weight: "bold", title),
    text(size: 24pt, subtitle),
    v(1fr),
    ..details.pos(),
    text(size: 12pt, {
      box(width: 1fr, repeat(" "))
      event-info(self)
    }),
  )
}

#let author-details(authors, affiliations: true) = {
  let affiliations-of(author) = if affiliations {
    author.at("affiliations", default: ())
  } else {
    ()
  }
  let institutions = authors.map(affiliations-of).flatten().dedup()
  let names = authors.enumerate().map(((i, author)) => {
    if i == 0 { underline(author.name) } else { author.name }
    let indices = affiliations-of(author).map(aff => str(institutions.position(a => a == aff) + 1))
    if indices.len() > 0 {
      super(typographic: false, indices.join[,])
    }
  })
  let labels = institutions.enumerate().map(
    ((i, aff)) => super(str(i + 1)) + [ ] + aff
  ).join[\ ]
  (
    text(size: 16pt, names.join([, ], last: [ & ])),
    if institutions.len() > 0 { text(size: 12pt, labels) },
  )
}

#let contact(author, affiliations: true) = text(size: 16pt, {
  if affiliations {
    let affiliation = author.at("affiliations", default: ()).at(0, default: none)
    if affiliation != none {
      text(weight: "bold", affiliation)
      linebreak()
    }
  }
  author.name
  linebreak()
  link("mailto:" + author.email)
})
