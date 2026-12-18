// Normalize Touying's author field and the theme's structured authors.
// The corresponding author index is zero-based and refers to the displayed author list.
#let present(value) = value not in (none, "", [], ())

#let items(value) = {
  if type(value) == array { value.filter(present) }
  else if present(value) { (value,) }
  else { () }
}

#let contributors(info) = {
  let authors = items(info.at("authors", default: none))
  if authors.len() == 0 { authors = items(info.author) }
  let people = authors.map(entry => {
    let person = if type(entry) == dictionary { entry } else { (name: entry) }
    assert(present(person.at("name", default: none)), message: "Each author needs a name.")
    (
      name: person.name,
      affiliations: items(person.at("affiliations", default: info.institution)),
      email: person.at("email", default: none),
    )
  })
  let index = info.at("corresponding-author-idx", default: auto)
  if index == auto {
    index = if people.len() > 0 { 0 }
  } else {
    assert(type(index) == int and index >= 0 and index < people.len(),
      message: "corresponding-author-idx must be a valid zero-based index into the author list.")
  }
  let corresponding-author = if index != none { people.at(index) } else {
    (name: none, affiliations: items(info.institution), email: none)
  }
  (people: people, index: index, corresponding-author: corresponding-author)
}
