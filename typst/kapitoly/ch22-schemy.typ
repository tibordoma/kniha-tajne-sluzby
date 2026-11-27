// ---------------------------------------------------------------------
// Schéma ku kap. 22: cyklus verbovania (podľa Burketta, CIA 2013,
// a stránky Recruitment of spies). Kreslená priamo v Typste;
// najmenšie písmo 0,72 em (asi 7,9 pt).
// ---------------------------------------------------------------------

#let _faza(cislo, nazov, popis, p, plny: false) = box(
  width: 100%, height: 2.35cm, inset: (x: 5pt, y: 5pt), radius: 3pt,
  fill: if plny { p.lighten(82%) } else { white },
  stroke: 0.7pt + p.darken(10%),
  align(left + top, {
    text(size: 0.8em, weight: "bold", fill: p.darken(25%))[#cislo. #nazov]
    v(2pt)
    text(size: 0.72em, popis)
  }),
)

#let _sipka(p, smer) = text(size: 1.15em, fill: p.darken(20%), smer)

#let schema-verbovanie(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
  let s = _sipka(p, sym.arrow.r)
  let dole = _sipka(p, sym.arrow.b)
  let c = grid.cell
  box(width: 12.4cm, grid(
    columns: (1fr, 0.45cm, 1fr, 0.45cm, 1fr),
    row-gutter: 3pt, align: center + horizon,
    _faza(1, [Vyhliadnutie], [Kto má prístup k tomu, čo potrebujeme, alebo k ľuďom, ktorí ho majú?], p),
    s,
    _faza(2, [Posúdenie], [Čo ho trápi a čo chce? Nie je nastrčený protivníkom alebo sledovaný?], p),
    s,
    _faza(3, [Rozvíjanie], [Stretnutia, priateľstvo, drobné služby a prvé nevinné prosby.], p),
    [], [], [], [], dole,
    _faza(6, [Odovzdanie alebo koniec], [Agenta prevezme iný dôstojník, alebo sa spolupráca ukončí.], p),
    _sipka(p, sym.arrow.l),
    _faza(5, [Riadenie], [Úlohy, výcvik, spojenie, bezpečné stretnutia a odmeny.], p, plny: true),
    _sipka(p, sym.arrow.l),
    _faza(4, [Ponuka], [Otvorená otázka, či bude pracovať pre cudziu službu.], p, plny: true),
  ))
  v(0.3em)
  align(left, text(size: 0.72em, fill: luma(70))[Rozvíjanie trvá často mesiace. Sovietska vojenská rozviedka poznala aj „lásku na prvý pohľad“, ponuku hneď pri prvom stretnutí, ale až po dlhom tajnom vyhliadnutí. Dobrovoľník, ktorý príde sám, preskočí prvé fázy, no posúdenie ho čaká o to prísnejšie.])
}
