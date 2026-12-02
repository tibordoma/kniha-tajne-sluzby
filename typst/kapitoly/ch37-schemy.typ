// ---------------------------------------------------------------------
// Schéma ku kap. 37 (kreslená priamo v Typste), v ch37.typ zväčšená
// scale(118%). Pomocné funkcie ako v ch26-schemy.typ.
// Stuxnet medzi inžinierskym počítačom a automatom Siemens S7-315
// (Wikipedia/Symantec, Langner 2013). Zjednodušené.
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

#let schema-stuxnet(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  box(width: 12.4cm, height: 6.6cm, {
    // inžiniersky počítač
    _na(0, 0, rect(width: 4.3cm, height: 3.3cm, radius: 3pt, fill: luma(246), stroke: 0.8pt + siva))
    _na(0.15, 0.08, _popis([*inžiniersky počítač (Windows)*]))
    _ram(0.2, 0.55, 3.9, 0.75, [Step 7 / WinCC: projekt \ a obrazovky operátora], p, plny: false)
    _ram(0.2, 1.45, 3.9, 0.75, [*podvrhnutá* s7otbxdx.dll \ (Stuxnet), čo číta a zapisuje], p)
    _ram(0.2, 2.35, 3.9, 0.75, [pôvodná knižnica, premenovaná \ na s7otbxsx.dll], p, plny: false)
    _sipka(2.15, 1.3, 2.15, 1.45, siva)
    _sipka(2.15, 2.2, 2.15, 2.35, siva)
    // kábel do PLC
    _sipka(4.35, 2.7, 6.0, 2.7, p, hrubka: 1.3pt)
    _sipka(6.0, 2.95, 4.35, 2.95, siva, prerusovana: true)
    _na(4.4, 3.05, box(width: 1.7cm, _popis([pri čítaní \ vráti čistý kód], farba: siva)))
    // PLC
    _na(6.05, 0, rect(width: 6.3cm, height: 3.3cm, radius: 3pt, fill: p.lighten(92%), stroke: 0.9pt + p))
    _na(6.2, 0.08, _popis([*automat Siemens S7-315*]))
    _ram(6.25, 0.55, 2.9, 1.25, [hlavný cyklus (OB1) \ a prerušenie OB35: \ vložený kód Stuxnetu], p)
    _ram(9.3, 0.55, 2.9, 1.25, [legitímny program \ pozastavený, \ hodnoty sa nemenia], p, plny: false)
    _ram(6.25, 1.95, 5.95, 1.2, [Stuxnet útočí, len ak nájde meniče Vacon alebo \ Fararo Paya a motory v pásme 807 – 1 210 Hz, \ v akom sa točia plynové centrifúgy], p, plny: false)
    // Profibus a meniče
    _sipka(9.2, 3.35, 9.2, 4.2, p, hrubka: 1.3pt)
    _na(9.35, 3.55, _popis([Profibus], farba: p))
    _ram(6.05, 4.25, 6.3, 0.95, [frekvenčné meniče → motory 164 centrifúg kaskády], p, plny: false)
    // priebeh útoku
    _na(0, 4.0, box(width: 5.7cm, _popis([*priebeh (podľa rozborov):* \ bežne asi 1 064 Hz (asi 64 000 ot./min) \ → 15 minút 1 410 Hz (84 600 ot./min) \ → o mesiac neskôr 50 minút takmer \ zastavenie (2 Hz, 120 ot./min) \ rotory prechádzajú kritickými otáčkami, \ trpia a praskajú])))
    _na(6.05, 5.5, box(width: 6.3cm, _popis([Staršia verzia útočila cez automat S7-417 na ventily \ a tlak v kaskáde a operátorom prehrávala 21 sekúnd \ zaznamenaných normálnych hodnôt dookola.], farba: siva)))
  })
}
