// ---------------------------------------------------------------------
// Schéma ku kap. 38 (kreslená priamo v Typste), v ch38.typ zväčšená
// scale(118%). Pomocné funkcie ako v ch26-schemy.typ.
// Čas podľa tieňa: 48° s. š., 17. júl (deklinácia asi 21°), pravé poludnie asi 12:30 miestneho času.
// Výpočet: na poludnie Slnko 63° nad obzorom, 3 hodiny pred a po ňom 45° a azimut 111° a 249°. Zjednodušené.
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

#let schema-tien(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  let tien = luma(60)
  box(width: 12.4cm, height: 5.5cm, {
    // --- pohľad zhora ---
    _na(0, 0, _popis([*pohľad zhora*]))
    // sever
    _sipka(5.6, 1.2, 5.6, 0.45, siva)
    _na(5.48, 0.0, _popis([*S*], farba: siva))
    // stĺp a tiene (1 m = 1 cm)
    let x0 = 2.9
    let y0 = 2.6
    place(line(start: (x0 * 1cm, y0 * 1cm), end: ((x0 - 1.87) * 1cm, (y0 - 0.70) * 1cm), stroke: 2.2pt + tien))
    place(line(start: (x0 * 1cm, y0 * 1cm), end: (x0 * 1cm, (y0 - 1.0) * 1cm), stroke: 2.2pt + tien))
    place(line(start: (x0 * 1cm, y0 * 1cm), end: ((x0 + 1.87) * 1cm, (y0 - 0.70) * 1cm), stroke: 2.2pt + tien))
    _na(x0 - 0.12, y0 - 0.12, circle(radius: 0.12cm, fill: black))
    _na(x0 + 0.18, y0 + 0.02, _popis([stĺp]))
    // slnko (opačný smer ako tieň)
    let slnko(x, y, t) = {
      _na(x - 0.2, y - 0.2, circle(radius: 0.2cm, fill: p.lighten(40%), stroke: 0.6pt + p))
      _na(x - 0.55, y + 0.25, box(width: 1.1cm, _popis(t, farba: p, zarovnaj: center)))
    }
    slnko(x0 + 2.3, y0 + 1.1, [ráno \ asi 9:30])
    slnko(x0, y0 + 1.5, [poludnie \ asi 12:30])
    slnko(x0 - 2.3, y0 + 1.1, [popoludní \ asi 15:30])
    _na(x0 - 2.95, y0 - 1.25, box(width: 1.6cm, _popis([tieň ráno \ (na západ)])))
    _na(x0 - 0.6, y0 - 1.95, box(width: 1.2cm, _popis([na poludnie \ (na sever)], zarovnaj: center)))
    _na(x0 + 1.45, y0 - 1.25, box(width: 1.7cm, _popis([popoludní \ (na východ)])))
    // --- pohľad zboku ---
    let zx = 6.9
    _na(zx, 0, _popis([*pohľad zboku*]))
    place(line(start: (zx * 1cm, 4.0cm), end: ((zx + 5.4) * 1cm, 4.0cm), stroke: 0.8pt + siva))
    // stĺp 2 m
    place(line(start: ((zx + 1.0) * 1cm, 4.0cm), end: ((zx + 1.0) * 1cm, 2.0cm), stroke: 2pt + black))
    _na(zx + 0.2, 2.8, _popis([2 m]))
    // poludnie: 63°, tieň 1,0 m
    place(line(start: ((zx + 1.0) * 1cm, 2.0cm), end: ((zx + 2.0) * 1cm, 4.0cm), stroke: (paint: p, thickness: 0.8pt, dash: "dashed")))
    place(line(start: ((zx + 1.0) * 1cm, 4.0cm), end: ((zx + 2.0) * 1cm, 4.0cm), stroke: 3pt + tien))
    // ráno: 45°, tieň 2,0 m
    place(line(start: ((zx + 1.0) * 1cm, 2.0cm), end: ((zx + 3.0) * 1cm, 4.0cm), stroke: (paint: p, thickness: 0.8pt, dash: "dotted")))
    place(line(start: ((zx + 2.0) * 1cm, 4.15cm), end: ((zx + 3.0) * 1cm, 4.15cm), stroke: 3pt + luma(150)))
    _na(zx + 1.25, 1.45, box(width: 3.9cm, _popis([poludnie: Slnko 63° nad obzorom, \ tieň asi 1 m], farba: p)))
    _na(zx + 2.9, 2.6, box(width: 2.0cm, _popis([o 3 hodiny skôr \ či neskôr: 45°, \ tieň asi 2 m], farba: p)))
    _na(zx, 4.45, box(width: 5.4cm, _popis([výška ÷ dĺžka tieňa = tangens výšky Slnka; \ výška Slnka a smer tieňa spolu určia hodinu], farba: siva)))
  })
}
