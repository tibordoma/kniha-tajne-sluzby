// ---------------------------------------------------------------------
// Schéma ku kap. 39 (kreslená priamo v Typste), v ch39.typ zväčšená
// scale(118%). Pomocné funkcie ako v ch26-schemy.typ.
// Operácia Pavučina (1. 6. 2025) podľa wiki-en-Operation_Spiderweb: drony Osa v drevených domčekoch na kamiónoch,
// strecha otváraná na diaľku, ArduPilot, riadenie cez mobilnú sieť (odhad analytika), AI pri strate spojenia. Zjednodušené.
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

#let _dron(x, y, p) = {
  // malý kvadrokoptéra: telo a štyri rotory
  _na(x - 0.09, y - 0.05, rect(width: 0.18cm, height: 0.1cm, fill: black, stroke: none))
  for (dx, dy) in ((-0.2, -0.12), (0.2, -0.12), (-0.2, 0.12), (0.2, 0.12)) {
    _na(x + dx - 0.09, y + dy - 0.04, ellipse(width: 0.18cm, height: 0.08cm, fill: none, stroke: 0.5pt + black))
  }
  place(line(start: ((x - 0.18) * 1cm, (y - 0.1) * 1cm), end: ((x + 0.18) * 1cm, (y + 0.1) * 1cm), stroke: 0.5pt + black))
  place(line(start: ((x - 0.18) * 1cm, (y + 0.1) * 1cm), end: ((x + 0.18) * 1cm, (y - 0.1) * 1cm), stroke: 0.5pt + black))
}

#let schema-pavucina(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  let drevo = rgb("#C9A66B")
  box(width: 12.4cm, height: 5.7cm, {
    // --- kamión ---
    _na(0, 0, _popis([*nákladiak s dreveným domčekom*]))
    // ťahač
    _na(0.1, 3.3, rect(width: 1.1cm, height: 1.0cm, radius: 2pt, fill: luma(200), stroke: 0.6pt + siva))
    _na(0.25, 3.45, rect(width: 0.5cm, height: 0.35cm, fill: luma(240), stroke: 0.4pt + siva))
    // plošina
    _na(1.2, 4.0, rect(width: 4.0cm, height: 0.3cm, fill: luma(120), stroke: none))
    for x in (0.5, 1.9, 2.6, 4.3, 4.9) { _na(x, 4.3, circle(radius: 0.22cm, fill: luma(60))) }
    // domček
    _na(1.5, 2.3, rect(width: 3.4cm, height: 1.7cm, fill: drevo.lighten(30%), stroke: 0.7pt + drevo.darken(30%)))
    _na(2.9, 2.85, rect(width: 0.5cm, height: 0.4cm, fill: white, stroke: 0.5pt + drevo.darken(30%)))
    // priečinok s dronmi pod strechou
    _na(1.55, 2.3, rect(width: 3.3cm, height: 0.35cm, fill: luma(50), stroke: none))
    // zdvihnutá strecha (naklonená)
    place(line(start: (1.5cm, 2.3cm), end: (4.6cm, 1.15cm), stroke: 2.2pt + drevo.darken(20%)))
    _na(4.75, 1.0, _popis([strecha sa \ otvorí na diaľku], farba: siva))
    _dron(2.3, 1.45, p)
    _dron(3.1, 0.95, p)
    _dron(3.9, 0.55, p)
    _na(0.1, 0.45, box(width: 1.9cm, _popis([v jednom domčeku \ asi 36 dronov Osa], farba: p)))
    _na(0.1, 5.05, box(width: 5.6cm, _popis([šofér nevie, čo vezie; kde zastaviť, \ sa dozvie telefonicky]), ))
    // --- riadenie ---
    let rx = 6.6
    _na(rx, 0, _popis([*riadenie*]))
    _ram(rx, 0.45, 2.5, 0.75, [pilot na Ukrajine \ (každý dron svoj)], p)
    _sipka(rx + 1.25, 1.2, rx + 1.25, 1.65, siva)
    _ram(rx, 1.65, 2.5, 0.75, [internet a ruská \ mobilná sieť (?)], p, plny: false)
    _sipka(rx + 1.25, 2.4, rx + 1.25, 2.85, siva)
    _ram(rx, 2.85, 2.5, 0.75, [dron s programom \ ArduPilot], p)
    _sipka(rx + 1.25, 3.6, rx + 1.25, 4.05, p, hrubka: 1.2pt)
    _ram(rx, 4.05, 2.5, 0.75, [lietadlo: palivové \ nádrže v krídlach], p, plny: false)
    _na(rx + 2.7, 1.65, box(width: 2.9cm, _popis([cez mobilnú sieť podľa \ odhadu analytikov, \ nie úradne potvrdené], farba: siva)))
    _na(rx + 2.7, 2.85, box(width: 2.9cm, _popis([pri výpadku spojenia \ rozpoznáva cieľ \ umelá inteligencia \ (trénovaná na Tu-22M3 \ v múzeu v Poltave; \ podľa ukrajinských zdrojov)], farba: p)))
    _na(rx, 5.05, box(width: 5.7cm, _popis([od plánovania po útok 18 mesiacov a 9 dní \ (podľa prezidenta Zelenského)], farba: siva)))
  })
}
