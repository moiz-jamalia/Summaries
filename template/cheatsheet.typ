#let main-font = "JetBrains Mono"
#let accent = rgb("#1a56b0")

#let cheatsheet(cols: 3, size: 6.5pt, body) = {
  set page(
    paper: "a4", flipped: true, columns: cols, margin: 0.5cm,
    background: for i in range(1, cols) {
      place(top + left, dx: i * 100% / cols, dy: 0.5cm,line(end: (0%, 100% - 1cm)))
    },
  )
  set columns(gutter: 1cm)
  set text(font: main-font, size: size, lang: "de")
  set par(leading: 0.5em, spacing: 0.7em)
  set list(indent: 0pt, body-indent: 0.4em, spacing: 0.5em)
  set table(inset: 2.5pt, stroke: 0.4pt + luma(180))

  show heading.where(level: 1): it => block(
    stroke: 1pt + accent, inset: 3pt, radius: 2pt, width: 100%,
    above: 0.9em, below: 0.6em, sticky: true,
    text(size: size + 1pt, fill: accent, it.body),
  )

  show heading.where(level: 2): it => block(
    above: 0.8em, below: 0.5em, sticky: true,
    text(size: size + 0.5pt, fill: accent, it.body),
  )

  show raw: set text(font: main-font, size: size, features: (calt: 0))
  show raw.where(block: true): block.with(
    fill: luma(245), inset: 3pt, radius: 2pt, width: 100%,
  )
  body
}