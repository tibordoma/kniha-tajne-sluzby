// ---------------------------------------------------------------------
// Schéma ku kap. 35 (kreslená priamo v Typste), v ch35.typ zväčšená
// scale(118%). Pomocné funkcie ako v ch26-schemy.typ.
// Prienik do firemnej siete krok za krokom podľa opisov útokov
// Aurora (2010), OPM (2014 – 2015) a Equifax (2017). Zjednodušené.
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

#let schema-prienik(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  box(width: 12.4cm, height: 6.2cm, {
    // firemná sieť
    _na(2.95, 0.0, rect(width: 9.45cm, height: 4.1cm, radius: 4pt, fill: luma(246), stroke: (paint: siva, thickness: 0.8pt, dash: "dashed")))
    _na(3.1, 0.08, _popis([*sieť firmy alebo úradu*]))
    // 1 vstup
    _ram(0, 0.55, 2.55, 1.35, [*1 vstup* \ podvodný e-mail \ alebo napadnutá \ webová stránka], p)
    _sipka(2.6, 1.2, 3.35, 1.2, p, hrubka: 1.3pt)
    // 2 zadné vrátka
    _ram(3.4, 0.55, 2.6, 1.35, [*2 zadné vrátka* \ škodlivý program \ na počítači \ zamestnanca], p)
    _sipka(6.05, 1.2, 6.8, 1.2, p, hrubka: 1.3pt)
    // 3 heslá
    _ram(6.85, 0.55, 2.5, 1.35, [*3 heslá* \ útočník získa \ prístupové údaje \ správcov], p)
    _sipka(9.4, 1.2, 9.75, 1.2, p, hrubka: 1.3pt)
    // 4 pohyb
    _ram(9.8, 0.55, 2.45, 1.35, [*4 pohyb sieťou* \ zo servera \ na server, \ potichu], p)
    _sipka(11.0, 1.95, 11.0, 2.45, p, hrubka: 1.3pt)
    // 5 cieľ
    _ram(9.2, 2.5, 3.05, 1.35, [*5 cieľ* \ zdrojové kódy, \ databázy, osobné \ spisy, e-maily], p)
    _sipka(9.15, 3.17, 6.6, 3.17, p, hrubka: 1.3pt)
    // 6 von
    _ram(3.4, 2.5, 3.15, 1.35, [*6 von* \ údaje zbalené \ a zašifrované, \ v malých dávkach], p)
    _sipka(3.35, 3.17, 1.75, 4.55, p, hrubka: 1.3pt, prerusovana: true)
    _ram(0, 4.6, 3.3, 1.3, [prestupné servery \ v iných krajinách \ (pri Equifaxe 34 \ v takmer 20 krajinách)], p, plny: false)
    _na(4.0, 4.45, box(width: 8.2cm, _popis([Pri Equifaxe si obrancovia útok všimli až vyše dva mesiace po vstupe, keď 29.~7.~2017 vymenili certifikát, ktorý zariadeniu na kontrolu šifrovanej prevádzky 19~mesiacov chýbal.], farba: siva)))
  })
}
