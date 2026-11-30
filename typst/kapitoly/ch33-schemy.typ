// ---------------------------------------------------------------------
// Schéma ku kap. 33 (kreslená priamo v Typste), v ch33.typ zväčšená
// scale(118%). Pomocné funkcie ako v ch26-schemy.typ.
// Optický rozdeľovač v budove AT&T na Folsom Street 611 podľa
// vyhlásenia Marka Kleina (2006). Zjednodušené, nie v mierke.
// ---------------------------------------------------------------------

#let _popis(t, velkost: 0.66em, farba: black, zarovnaj: left) = text(size: velkost, fill: farba, align(zarovnaj, t))

#let _sipka(x1, y1, x2, y2, farba, hrubka: 1pt, prerusovana: false) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let h = 0.22
  let s = 0.11
  place(line(start: (x1 * 1cm, y1 * 1cm), end: ((x2 - ux * h * 0.8) * 1cm, (y2 - uy * h * 0.8) * 1cm),
    stroke: (paint: farba, thickness: hrubka, dash: if prerusovana { "dashed" } else { none })))
  place(polygon(fill: farba, stroke: none,
    (x2 * 1cm, y2 * 1cm),
    ((x2 - ux * h - uy * s) * 1cm, (y2 - uy * h + ux * s) * 1cm),
    ((x2 - ux * h + uy * s) * 1cm, (y2 - uy * h - ux * s) * 1cm)))
}

#let _na(x, y, obsah) = place(dx: x * 1cm, dy: y * 1cm, obsah)

#let _ram(x, y, s, v, obsah, p, plny: true) = _na(x, y, rect(width: s * 1cm, height: v * 1cm, radius: 3pt,
  fill: if plny { p.lighten(90%) } else { luma(240) }, stroke: 0.8pt + (if plny { p } else { luma(90) }),
  inset: 3pt, align(center + horizon, _popis(obsah, zarovnaj: center))))

#let schema-rozdelovac(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  box(width: 12.4cm, height: 5.3cm, {
    // obe strany vlákna
    _ram(0, 0.55, 2.5, 1.2, [siete iných \ operátorov \ a uzly internetu], p, plny: false)
    _ram(9.9, 0.55, 2.5, 1.2, [sieť AT&T \ WorldNet \ (7. poschodie)], p, plny: false)
    // vlákno pred rozdeľovačom a za ním
    _sipka(2.6, 1.15, 5.45, 1.15, p, hrubka: 1.6pt)
    _sipka(6.95, 1.15, 9.8, 1.15, p, hrubka: 1.6pt)
    _na(2.75, 0.62, _popis([optické vlákno], farba: p))
    _na(7.1, 0.2, _popis([pôvodný signál pokračuje, \ slabší, ale úplný], farba: p))
    // rozdeľovač
    _na(5.5, 0.65, rect(width: 1.4cm, height: 1.0cm, radius: 2pt, fill: luma(225), stroke: 0.9pt + siva))
    place(line(start: (5.55cm, 1.15cm), end: (6.85cm, 1.15cm), stroke: 1pt + siva))
    place(line(start: (5.85cm, 1.15cm), end: (6.2cm, 1.6cm), stroke: 1pt + siva))
    _na(2.2, 1.85, box(width: 3.8cm, _popis([rozdeľovač v skrini \ na 7.~poschodí odkloní \ časť svetla do druhého vlákna], zarovnaj: right)))
    // kópia nadol
    _sipka(6.2, 1.7, 6.2, 3.55, p, hrubka: 1.6pt, prerusovana: true)
    _na(6.45, 2.35, _popis([kópia všetkého, \ čo vláknom prechádza, \ o poschodie nižšie], farba: p))
    // miestnosť 641A
    _na(3.2, 3.6, rect(width: 7.1cm, height: 1.55cm, radius: 3pt, fill: p.lighten(90%), stroke: (paint: p, thickness: 1.2pt, dash: "dashed")))
    _na(3.35, 3.68, _popis([*miestnosť 641A* (6. poschodie, prístup len s previerkou NSA)]))
    _ram(3.45, 4.1, 2.6, 0.9, [analyzátor \ Narus STA 6400], p)
    _ram(6.4, 4.1, 2.6, 0.9, [servery \ a smerovače], p)
    _sipka(6.1, 4.55, 6.35, 4.55, p)
  })
}
