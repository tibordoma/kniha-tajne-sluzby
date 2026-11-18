// ---------------------------------------------------------------------
// Schémy ku kap. 26 (kreslené priamo v Typste)
// ---------------------------------------------------------------------

#let _popis(t, velkost: 0.62em, farba: black, zarovnaj: left) = text(size: velkost, fill: farba, align(zarovnaj, t))

// Šípka z bodu (x1, y1) do (x2, y2), súradnice v cm.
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

// Zvukové vlny: oblúky vľavo od bodu (x, y).
#let _vlny(x, y, farba, smer: -1) = {
  for i in range(3) {
    let r = 0.25 + i * 0.22
    place(dx: (x + smer * 0.0) * 1cm - r * 1cm, dy: y * 1cm - r * 1cm,
      circle(radius: r * 1cm, stroke: (paint: farba.lighten(20% * i), thickness: 0.7pt), fill: none))
  }
}

// ---------------------------------------------------------------------
// Pasívny rezonátor v erbe („Vec“, Zlatoust)
// ---------------------------------------------------------------------
#let schema-rezonator(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  box(width: 12.4cm, height: 5.2cm, {
    // stanica v budove oproti
    _na(0, 1.3, rect(width: 2.5cm, height: 1.7cm, radius: 3pt, fill: p.lighten(90%), stroke: 0.8pt + p,
      inset: 5pt, _popis([*vysielač a prijímač* \ v neďalekej budove \ (ožaruje erb rádiovým lúčom)], zarovnaj: center)))
    // lúč tam a späť
    _sipka(2.6, 1.75, 4.15, 1.75, p, hrubka: 1.2pt)
    _na(2.65, 1.05, _popis([lúč \ asi 330 MHz], farba: p))
    _sipka(4.15, 2.55, 2.6, 2.55, p, hrubka: 1.2pt, prerusovana: true)
    _na(2.65, 2.7, _popis([odrazený lúč \ nesie reč], farba: p))
    // anténa
    place(line(start: (4.2cm, 2.15cm), end: (6.55cm, 2.15cm), stroke: 1.6pt + siva))
    _na(4.25, 1.65, _popis([anténa 23 cm]))
    // izolačná priechodka
    place(dx: 6.5cm, dy: 1.95cm, rect(width: 0.22cm, height: 0.4cm, fill: luma(200), stroke: 0.5pt + siva))
    // dutina (plechovka) – horná, dolná a zadná stena
    let x0 = 6.72
    let x1 = 8.9
    let y0 = 1.0
    let y1 = 3.3
    place(line(start: (x0 * 1cm, y0 * 1cm), end: (x1 * 1cm, y0 * 1cm), stroke: 2.2pt + rgb("#B87333")))
    place(line(start: (x0 * 1cm, y1 * 1cm), end: (x1 * 1cm, y1 * 1cm), stroke: 2.2pt + rgb("#B87333")))
    place(line(start: (x0 * 1cm, y0 * 1cm), end: (x0 * 1cm, 1.95cm), stroke: 2.2pt + rgb("#B87333")))
    place(line(start: (x0 * 1cm, 2.35cm), end: (x0 * 1cm, y1 * 1cm), stroke: 2.2pt + rgb("#B87333")))
    // kotúčik na konci antény
    place(line(start: (6.95cm, 1.75cm), end: (6.95cm, 2.55cm), stroke: 1.6pt + siva))
    // kolík s plochou hlavičkou
    place(dx: 7.35cm, dy: 2.0cm, rect(width: 1.0cm, height: 0.3cm, fill: luma(170), stroke: none))
    place(dx: 8.35cm, dy: 1.55cm, rect(width: 0.16cm, height: 1.2cm, fill: luma(140), stroke: none))
    // membrána
    place(line(start: (x1 * 1cm + 0.12cm, y0 * 1cm), end: (x1 * 1cm + 0.12cm, y1 * 1cm), stroke: 0.9pt + p))
    // popisy dutiny
    _na(6.75, 3.45, _popis([dutina (strieborná medená \ „plechovka“, Ø 19 mm)]))
    _na(5.2, 0.15, _popis([kolík: s membránou tvorí \ kondenzátorový mikrofón]))
    place(line(start: (7.3cm, 0.6cm), end: (8.38cm, 1.5cm), stroke: 0.4pt + siva))
    // membrána popis
    _na(9.75, 3.3, _popis([membrána \ 0,075 mm], farba: p))
    place(line(start: (9.75cm, 3.4cm), end: (9.08cm, 3.05cm), stroke: 0.4pt + p))
    // zvuk
    for i in range(3) {
      let r = 0.35 + i * 0.3
      place(dx: (9.15 + r) * 1cm - 2 * r * 1cm + 0.6cm, dy: 2.15cm - r * 1cm,
        box(width: 2 * r * 1cm, height: 2 * r * 1cm, clip: true,
          place(dx: r * 1cm, circle(radius: r * 1cm, stroke: 0.7pt + p.lighten(15% * i)))))
    }
    _na(10.75, 1.75, _popis([*hlasy* \ v pracovni \ veľvyslanca]))
    // poznámka dole
    _na(0, 4.35, block(width: 12.4cm, _popis([Bez batérie a bez jedinej súčiastky: kým lúč nesvieti, zariadenie mlčí a nedá sa nájsť. Hlas rozkmitá membránu, tá mení vzdialenosť od kolíka a tým aj to, ako dutina odráža lúč späť k anténe.], velkost: 0.66em, farba: siva)))
  })
}

// ---------------------------------------------------------------------
// Laserový mikrofón a žiarovka (Lamphone)
// ---------------------------------------------------------------------
#let schema-laser(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  let sklo = rgb("#9CC3D5")
  box(width: 12.4cm, height: 5.3cm, {
    // budova – stena s oknom
    place(dx: 7.6cm, dy: 0.2cm, rect(width: 4.7cm, height: 3.4cm, fill: luma(245), stroke: 0.8pt + siva))
    place(line(start: (7.6cm, 1.1cm), end: (7.6cm, 2.7cm), stroke: 3pt + sklo))
    _na(7.75, 2.85, _popis([okno = membrána: \ sklo sa pri reči nepatrne chveje]))
    // ľudia v miestnosti
    _na(10.3, 1.7, _popis([*rozhovor*]))
    for i in range(3) {
      let r = 0.3 + i * 0.28
      place(dx: 10.2cm - 2 * r * 1cm, dy: 1.9cm - r * 1cm,
        box(width: r * 1cm, height: 2 * r * 1cm, clip: true,
          circle(radius: r * 1cm, stroke: 0.7pt + p.lighten(15% * i))))
    }
    // žiarovka
    place(line(start: (9.4cm, 0.2cm), end: (9.4cm, 0.7cm), stroke: 0.6pt + siva))
    place(dx: 9.15cm, dy: 0.7cm, circle(radius: 0.25cm, fill: rgb("#F6E7A1"), stroke: 0.6pt + siva))
    _na(9.75, 0.55, _popis([visiaca žiarovka \ sa tiež chveje]))
    // laser a prijímač
    _na(0, 0.55, rect(width: 2.3cm, height: 0.8cm, radius: 3pt, fill: p.lighten(90%), stroke: 0.8pt + p, inset: 4pt,
      _popis([*laser*], zarovnaj: center)))
    _na(0, 2.45, rect(width: 2.3cm, height: 0.8cm, radius: 3pt, fill: p.lighten(90%), stroke: 0.8pt + p, inset: 4pt,
      _popis([*prijímač* → zvuk], zarovnaj: center)))
    _sipka(2.35, 0.95, 7.55, 1.85, rgb("#D0312D"), hrubka: 1pt)
    _sipka(7.55, 1.95, 2.35, 2.85, rgb("#D0312D"), hrubka: 1pt, prerusovana: true)
    _na(3.3, 0.55, _popis([lúč na okno], farba: rgb("#D0312D")))
    _na(3.3, 2.85, _popis([odrazený lúč sa chveje s rečou], farba: rgb("#D0312D")))
    // ďalekohľad na žiarovku
    _na(0, 4.4, rect(width: 2.3cm, height: 0.65cm, radius: 3pt, fill: luma(235), stroke: 0.6pt + siva, inset: 3pt,
      _popis([ďalekohľad + senzor], zarovnaj: center)))
    place(line(start: (2.35cm, 4.72cm), end: (9.15cm, 0.95cm), stroke: (paint: rgb("#C9A227"), thickness: 0.7pt, dash: "dotted")))
    _na(2.5, 4.85, _popis([svetlo žiarovky zachytené ďalekohľadom (Lamphone, 2020)], farba: rgb("#8A6D0B")))
  })
}
