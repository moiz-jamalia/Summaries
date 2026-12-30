#let main-font = "JetBrains Mono"
#let accent = rgb("#1a56b0")

#let summary(title: "", body) = {
  set document(title: title)
  set page(paper: "a4", margin: 2cm, numbering: "1")
  set text(font: main-font, size: 9.5pt, lang: "de")
  set par(leading: 0.75em, spacing: 1.2em)
  set heading(numbering: "1.1")

  show heading: set text(fill: accent)
  show heading: set block(above: 1.6em, below: 1em)
  show link: set text(fill: accent)

  show raw: set text(font: main-font, size: 9pt)
  show raw.where(block: true): block.with(
    fill: luma(245), inset: 10pt, radius: 4pt, width: 100%,
  )
  show raw.where(block: false): box.with(
    fill: luma(240), inset: (x: 3pt), outset: (y: 3pt), radius: 2pt,
  )

  text(size: 20pt, weight: "bold", fill: accent, title)
  outline()
  pagebreak()
  body
}

#let definition(name, body) = block(
  fill: rgb("#e8f0fe"), inset: 10pt, radius: 4pt, width: 100%,
)[*#name* \ #body]