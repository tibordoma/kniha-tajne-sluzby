// ---------------------------------------------------------------------
// Schéma ku kap. 24: ako vzniká mikrobodka (dvojstupňové zmenšenie
// podľa Goldberga, 1925). Kreslená priamo v Typste; najmenšie písmo
// 0,72 em (asi 7,9 pt).
// ---------------------------------------------------------------------

#let _krok(cislo, nazov, popis, p, obrazok, plny: false) = box(
  width: 100%, height: 4.1cm, inset: (x: 5pt, y: 5pt), radius: 3pt,
  fill: if plny { p.lighten(82%) } else { white },
  stroke: 0.7pt + p.darken(10%),
  align(left + top, {
    text(size: 0.8em, weight: "bold", fill: p.darken(25%))[#cislo. #nazov]
    v(3pt)
    align(center, box(height: 1cm, align(horizon, obrazok)))
    v(3pt)
    text(size: 0.72em, popis)
  }),
)

#let _strana(p, s, v) = rect(width: s, height: v, fill: white, stroke: 0.6pt + luma(90), inset: 2pt,
  stack(spacing: 1.6pt, ..range(6).map(_ => line(length: s * 0.75, stroke: 0.5pt + luma(140)))))

#let schema-mikrobodka(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
  let s = text(size: 1.15em, fill: p.darken(20%), sym.arrow.r)
  box(width: 12.4cm, grid(
    columns: (1fr, 0.42cm, 1fr, 0.42cm, 1fr, 0.42cm, 1fr),
    align: center + horizon,
    _krok(1, [Strana], [List, nákres alebo strana dokumentu v normálnej veľkosti.], p, _strana(p, 0.8cm, 1.05cm)),
    s,
    _krok(2, [Negatív], [Fotoaparát ju odfotí a zmenší na malý negatív.], p, rect(width: 0.42cm, height: 0.55cm, fill: luma(60), stroke: none)),
    s,
    _krok(3, [Mikroskop], [Obraz negatívu sa premietne opačne cez mikroskop na citlivú vrstvu.], p, text(size: 1.6em, fill: p.darken(20%), sym.circle.stroked), plny: true),
    s,
    _krok(4, [Bodka], [Bodka sa vystrihne a nalepí do listu namiesto bodky za vetou.], p, circle(radius: 1.6pt, fill: black), plny: true),
  ))
  v(0.3em)
  align(left, text(size: 0.72em, fill: luma(70))[Emanuel Goldberg v roku 1925 takto zmenšil stranu textu na plochu jednej stotiny štvorcového milimetra. Príjemca bodku prečíta mikroskopom alebo ju premietne na stenu.])
}
