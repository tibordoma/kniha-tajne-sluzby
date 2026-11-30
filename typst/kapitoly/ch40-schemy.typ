// ---------------------------------------------------------------------
// Schéma ku kap. 40 (kreslená priamo v Typste), v ch40.typ zväčšená
// scale(118%). Pomocné funkcie ako v ch26-schemy.typ.
// Šifrovanie verejným kľúčom (RSA), Shorov algoritmus a „zbieraj teraz, dešifruj neskôr“.
// Zjednodušené: RSA stojí na rozklade súčinu dvoch veľkých prvočísel.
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

#let schema-kvant(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  box(width: 12.4cm, height: 6.9cm, {
    // --- dnes ---
    _na(0, 0, _popis([*šifrovanie verejným kľúčom (napr. RSA)*]))
    _ram(0, 0.45, 3.0, 0.95, [verejný kľúč: \ veľké číslo $N = p times q$ \ (pozná ho každý)], p, plny: false)
    _ram(0, 1.65, 3.0, 0.95, [súkromný kľúč: \ odvodený z prvočísel $p$, $q$ \ (pozná len príjemca)], p)
    _sipka(3.05, 0.92, 4.0, 0.92, siva)
    _ram(4.05, 0.45, 2.6, 0.95, [správa zamknutá \ verejným kľúčom], p, plny: false)
    _sipka(3.05, 2.12, 4.0, 2.12, p, hrubka: 1.2pt)
    _ram(4.05, 1.65, 2.6, 0.95, [odomkne ju \ len súkromný kľúč], p)
    // klasický vs kvantový
    _ram(7.2, 0.45, 5.1, 0.95, [*bežný počítač:* rozložiť $N$ s vyše 600 \ číslicami na $p$ a $q$ nevie v nijakom \ rozumnom čase], p, plny: false)
    _ram(7.2, 1.65, 5.1, 0.95, [*veľký kvantový počítač so Shorovým \ algoritmom:* $p$ a $q$ by našiel rýchlo \ a odomkol by takto chránené správy], p)
    // zbieraj teraz
    _na(0, 3.05, _popis([*zbieraj teraz, dešifruj neskôr*]))
    place(line(start: (0.2cm, 4.55cm), end: (12.2cm, 4.55cm), stroke: 1pt + siva))
    _sipka(11.8, 4.55, 12.3, 4.55, siva)
    for (x, t) in ((0.6, [dnes: protivník \ zachytí a uloží \ zašifrované správy]), (5.0, [roky čaká; správy \ ležia v archíve]), (9.0, [deň, keď má kvantový \ počítač: správy otvorí \ naraz]))  {
      _na(x - 0.1, 4.45, circle(radius: 0.1cm, fill: p))
      _na(x - 0.5, 3.45, box(width: 3.3cm, _popis(t)))
    }
    _ram(0, 5.0, 12.3, 1.2, [*obrana:* postkvantové šifry, ktoré stoja na úlohách, na aké Shorov algoritmus neplatí (napr. mriežky), USA ich prijali ako štandard v auguste 2024; kto chce chrániť tajomstvo na desaťročia, musí prejsť na ne už dnes], p, plny: false)
  })
}
