// ---------------------------------------------------------------------
// Schéma ku kap. 36 (kreslená priamo v Typste), v ch36.typ zväčšená
// scale(118%). Pomocné funkcie ako v ch26-schemy.typ.
// Ako telefón prezrádza polohu: vysielače operátora, GPS, siete Wi-Fi
// a falošný vysielač (IMSI catcher). Zjednodušené, nie v mierke.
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

#let _veza(x, y, p) = {
  place(line(start: ((x - 0.25) * 1cm, (y + 0.9) * 1cm), end: (x * 1cm, y * 1cm), stroke: 1pt + p))
  place(line(start: ((x + 0.25) * 1cm, (y + 0.9) * 1cm), end: (x * 1cm, y * 1cm), stroke: 1pt + p))
  place(line(start: ((x - 0.15) * 1cm, (y + 0.5) * 1cm), end: ((x + 0.15) * 1cm, (y + 0.5) * 1cm), stroke: 0.8pt + p))
  place(dx: (x - 0.08) * 1cm, dy: (y - 0.08) * 1cm, circle(radius: 0.08cm, fill: p))
}

#let schema-poloha(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  box(width: 12.4cm, height: 6.4cm, {
    // telefón uprostred
    _na(5.75, 2.9, rect(width: 0.9cm, height: 1.5cm, radius: 3pt, fill: p.lighten(85%), stroke: 1pt + p))
    _na(3.9, 3.5, box(width: 1.75cm, _popis([*telefón*], zarovnaj: right)))
    // tri vysielače a kružnice vzdialenosti
    _veza(1.2, 0.6, siva)
    _veza(10.9, 0.9, siva)
    _veza(2.0, 4.7, siva)
    _sipka(1.5, 1.4, 5.65, 3.3, siva, prerusovana: true)
    _sipka(10.6, 1.7, 6.75, 3.3, siva, prerusovana: true)
    _sipka(2.4, 5.0, 5.65, 4.0, siva, prerusovana: true)
    _na(0.0, 2.75, box(width: 3.2cm, _popis([vysielače operátora: \ ku ktorému sa telefón \ hlási a ako silno ho \ počuje (stovky metrov \ až kilometre)])))
    // satelit GPS
    _na(5.4, 0.0, rect(width: 1.6cm, height: 0.45cm, radius: 2pt, fill: luma(235), stroke: 0.8pt + siva))
    _na(5.4, 0.08, box(width: 1.6cm, _popis([GPS], zarovnaj: center)))
    _sipka(6.2, 0.5, 6.2, 2.8, p)
    _na(6.4, 1.0, box(width: 3.2cm, _popis([satelity: telefón sám \ určí polohu na metre \ a aplikácie ju odosielajú], farba: p)))
    // Wi-Fi
    _ram(9.6, 3.0, 2.7, 1.1, [siete Wi-Fi okolo: \ databázy ich polôh], p, plny: false)
    _sipka(9.55, 3.55, 6.75, 3.65, siva, prerusovana: true)
    // falošný vysielač
    _ram(6.9, 5.0, 5.4, 1.2, [*falošný vysielač* (IMSI catcher): silnejší \ ako skutočný, telefón sa k nemu prihlási \ a prezradí čísla SIM karty a prístroja], p)
    _sipka(6.85, 5.5, 6.35, 4.45, p, hrubka: 1.2pt)
  })
}
