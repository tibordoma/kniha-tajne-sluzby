// ---------------------------------------------------------------------
// Schéma ku kap. 13: ako Purpur (typ B) delil písmená na šestky a dvadsiatky.
// Kreslená priamo v Typste; najmenšie písmo 0,72 em (asi 7,9 pt).
// ---------------------------------------------------------------------

#let _skatula(obsah, p, sirka: 2.3cm, plny: false) = box(
  width: sirka, inset: (x: 4pt, y: 5pt), radius: 3pt,
  fill: if plny { p.lighten(80%) } else { white },
  stroke: 0.7pt + p.darken(10%),
  align(center + horizon, text(size: 0.72em, obsah)),
)

#let _sipka(p) = text(size: 1.1em, fill: p.darken(20%), sym.arrow.r)

#let schema-purpur(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
  let c = grid.cell
  let s = _sipka(p)
  let nadpis(x) = text(size: 0.72em, weight: "bold", fill: p.darken(25%), x)
  box(width: 12.4cm, grid(
    columns: (1.7cm, 0.4cm, 1.8cm, 0.4cm, 1.6cm, 0.4cm, 1.6cm, 0.4cm, 1.6cm, 0.4cm, 1.9cm),
    column-gutter: 0pt, row-gutter: 3pt, align: center + horizon,
    c(rowspan: 4, _skatula([písmeno \ z klávesnice], p, sirka: 100%)),
    c(rowspan: 4, s),
    c(rowspan: 4, _skatula([prepojovacia \ doska], p, sirka: 100%)),
    [], c(colspan: 5, nadpis[šestky: 6 písmen]), [],
    c(rowspan: 4, _skatula([prepojovacia \ doska a \ zašifrované \ písmeno], p, sirka: 100%)),
    s, c(colspan: 5, _skatula([jeden volič s 25 polohami, krok pri každom písmene], p, sirka: 100%, plny: true)), s,
    [], c(colspan: 5, nadpis[dvadsiatky: 20 písmen]), [],
    s, _skatula([rýchly \ volič], p, sirka: 100%, plny: true), s,
    _skatula([stredný \ volič], p, sirka: 100%, plny: true), s,
    _skatula([pomalý \ volič], p, sirka: 100%, plny: true), s,
  ))
  v(0.3em)
  align(left, text(size: 0.72em, fill: luma(70))[Pri každom písmene sa pohne volič šestiek a práve jeden z voličov dvadsiatok. Ktorý z nich je rýchly a ktorý pomalý, určoval kľúč správy.])
}
