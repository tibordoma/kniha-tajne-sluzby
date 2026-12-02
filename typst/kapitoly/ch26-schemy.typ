// ---------------------------------------------------------------------
// Schémy ku kap. 26 (kreslené priamo v Typste). V ch26.typ sú zväčšené
// scale(118%); popisy majú 0,66 em (11 pt × 0,66 × 1,18 ≈ 8,6 pt), aby
// najmenšie vysadené písmo neklesol pod 7 pt.
// ---------------------------------------------------------------------

#let _popis(t, velkost: 0.66em, farba: black, zarovnaj: left) = text(size: velkost, fill: farba, align(zarovnaj, t))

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

// Rámček s textom zarovnaným na stred.
#let _ram(x, y, s, v, obsah, p, plny: true) = _na(x, y, rect(width: s * 1cm, height: v * 1cm, radius: 3pt,
  fill: if plny { p.lighten(90%) } else { luma(240) }, stroke: 0.8pt + (if plny { p } else { luma(90) }),
  inset: 3pt, align(center + horizon, _popis(obsah, zarovnaj: center))))

// Zvukové vlny: oblúky otvorené doľava (zvuk ide doľava), stred v (x, y).
#let _vlny(x, y, farba, pocet: 3, krok: 0.26, r0: 0.3) = {
  for i in range(pocet) {
    let r = r0 + i * krok
    place(dx: (x - r) * 1cm, dy: (y - r) * 1cm,
      box(width: r * 1cm, height: 2 * r * 1cm, clip: true,
        circle(radius: r * 1cm, stroke: 0.7pt + farba.lighten(15% * i))))
  }
}

// ---------------------------------------------------------------------
// Pasívny rezonátor v erbe („Vec“, Zlatoust) – podľa správy FBI (1952):
// valcová dutina, kolík (hríbik) spojený so zadnou stenou, membrána
// vpredu, anténa vstupuje izolovanou priechodkou zboku a končí kotúčikom
// pri kolíku (kapacitná väzba). Nie v mierke.
// ---------------------------------------------------------------------
#let schema-rezonator(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  let med = rgb("#B87333")
  box(width: 12.4cm, height: 5.0cm, {
    // stanica
    _ram(0, 2.75, 2.6, 1.35, [*vysielač a prijímač* \ v neďalekej budove], p)
    // lúč tam a späť
    _sipka(2.7, 3.15, 6.75, 3.6, p, hrubka: 1.2pt)
    _na(3.3, 2.55, _popis([lúč (podľa FBI \ okolo 1~700~MHz)], farba: p))
    _sipka(6.75, 3.95, 2.7, 3.75, p, hrubka: 1.2pt, prerusovana: true)
    _na(3.6, 4.05, _popis([odraz nesie reč], farba: p))
    // dutina: zadná stena (vľavo), plášť hore a dole
    let x0 = 6.0
    let x1 = 8.6
    let y0 = 0.75
    let y1 = 2.55
    place(line(start: (x0 * 1cm, y0 * 1cm), end: (x0 * 1cm, y1 * 1cm), stroke: 2.4pt + med))
    place(line(start: (x0 * 1cm, y0 * 1cm), end: (x1 * 1cm, y0 * 1cm), stroke: 2.4pt + med))
    place(line(start: (x0 * 1cm, y1 * 1cm), end: (x1 * 1cm, y1 * 1cm), stroke: 2.4pt + med))
    // kolík spojený so zadnou stenou, s plochou hlavičkou pred membránou
    place(dx: x0 * 1cm, dy: 1.53cm, rect(width: 2.05cm, height: 0.24cm, fill: luma(150), stroke: none))
    place(dx: 8.05cm, dy: 1.05cm, rect(width: 0.16cm, height: 1.2cm, fill: luma(120), stroke: none))
    // membrána vpredu
    place(line(start: (x1 * 1cm + 0.1cm, y0 * 1cm), end: (x1 * 1cm + 0.1cm, y1 * 1cm), stroke: 1pt + p))
    // anténa zboku cez priechodku v plášti, kotúčik pri kolíku
    place(dx: 6.78cm, dy: 2.45cm, rect(width: 0.24cm, height: 0.22cm, fill: luma(210), stroke: 0.5pt + siva))
    place(line(start: (6.9cm, 1.95cm), end: (6.9cm, 4.75cm), stroke: 1.6pt + siva))
    place(line(start: (6.62cm, 1.95cm), end: (7.18cm, 1.95cm), stroke: 1.6pt + siva))
    _na(7.1, 3.35, _popis([anténa 23~cm \ (s kolíkom spojená \ len cez kotúčik, \ bez dotyku)]))
    // popisy
    _na(5.7, 0.0, _popis([dutina: medená, zvnútra postriebrená]))
    _na(3.2, 0.95, _popis([kolík spojený \ so zadnou stenou]))
    place(line(start: (5.3cm, 1.45cm), end: (6.2cm, 1.62cm), stroke: 0.4pt + siva))
    _na(8.95, 2.75, _popis([membrána \ tenká ako vlas], farba: p))
    place(line(start: (9.0cm, 2.8cm), end: (8.75cm, 2.4cm), stroke: 0.4pt + p))
    // zvuk prichádza sprava
    _vlny(10.3, 1.65, p)
    _na(10.45, 1.35, _popis([*hlasy* \ v miestnosti]))
  })
}

// ---------------------------------------------------------------------
// Laserový mikrofón a žiarovka (Lamphone)
// ---------------------------------------------------------------------
#let schema-laser(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  let sklo = rgb("#9CC3D5")
  let cervena = rgb("#D0312D")
  box(width: 12.4cm, height: 5.4cm, {
    // budova – stena s oknom
    place(dx: 7.6cm, dy: 0.2cm, rect(width: 4.7cm, height: 3.4cm, fill: luma(245), stroke: 0.8pt + siva))
    place(line(start: (7.6cm, 1.1cm), end: (7.6cm, 2.7cm), stroke: 3pt + sklo))
    _na(7.75, 2.8, _popis([okno = membrána: \ sklo sa pri reči nepatrne chveje]))
    // ľudia v miestnosti
    _vlny(10.3, 1.75, p, krok: 0.24, r0: 0.25)
    _na(10.45, 1.55, _popis([*rozhovor*]))
    // žiarovka
    place(line(start: (9.4cm, 0.2cm), end: (9.4cm, 0.6cm), stroke: 0.6pt + siva))
    place(dx: 9.15cm, dy: 0.6cm, circle(radius: 0.25cm, fill: rgb("#F6E7A1"), stroke: 0.6pt + siva))
    _na(9.75, 0.45, _popis([visiaca žiarovka \ sa nepatrne kýve]))
    // laser a prijímač
    _ram(0, 0.55, 2.4, 0.8, [*laser*], p)
    _ram(0, 2.45, 2.4, 0.8, [*prijímač* → zvuk], p)
    _sipka(2.45, 0.95, 7.55, 1.85, cervena, hrubka: 1pt)
    _sipka(7.55, 1.95, 2.45, 2.85, cervena, hrubka: 1pt, prerusovana: true)
    _na(3.3, 0.55, _popis([lúč na okno], farba: cervena))
    _na(2.6, 2.95, _popis([odrazený lúč nesie reč], farba: cervena))
    // ďalekohľad na žiarovku
    _ram(0, 4.3, 2.9, 0.9, [ďalekohľad + snímač], p, plny: false)
    place(line(start: (2.95cm, 4.75cm), end: (9.15cm, 0.95cm), stroke: (paint: rgb("#8A6D0B"), thickness: 1.1pt, dash: "dotted")))
    _na(3.2, 4.95, _popis([svetlo žiarovky (Lamphone, 2020)], farba: rgb("#8A6D0B")))
  })
}

// ---------------------------------------------------------------------
// Ploštica v písacom stroji IBM Selectric (projekt Gunman, 1984) –
// zjednodušene podľa opisu NSA a Crypto Museum, rozdelené na
// mikrofón – energiu – cestu von.
// ---------------------------------------------------------------------
#let schema-selectric(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  box(width: 12.4cm, height: 4.4cm, {
    // reťaz: kláves → páčky s magnetmi → snímače → pamäť → rádio → stanovište
    _ram(0.0, 0.5, 1.9, 1.3, [*kláves* \ stlačené písmeno], p, plny: false)
    _sipka(1.95, 1.15, 2.35, 1.15, p)
    _ram(2.4, 0.5, 2.2, 1.3, [*6 páčok* \ s magnetom \ na špičke], p)
    _sipka(4.65, 1.15, 5.05, 1.15, p)
    _ram(5.1, 0.5, 2.2, 1.3, [*6 snímačov* \ v dutej tyči \ klávesnice], p)
    _sipka(7.35, 1.15, 7.75, 1.15, p)
    _ram(7.8, 0.5, 1.9, 1.3, [*pamäť* \ na 8 znakov], p)
    _sipka(9.75, 1.15, 10.15, 1.15, p)
    _ram(10.2, 0.5, 2.2, 1.3, [*krátka dávka* \ rádiom \ k stanovišťu], p)
    // energia zdola
    _ram(5.1, 2.75, 4.6, 0.85, [*energia:* napájanie stroja (pri vypínači), niektoré verzie batéria], p, plny: false)
    _sipka(7.4, 2.7, 7.4, 1.85, siva)
    // príslušnosť k rámcu
    place(line(start: (2.4cm, 2.1cm), end: (7.3cm, 2.1cm), stroke: 0.8pt + p))
    _na(3.6, 2.2, _popis([mikrofón], farba: p))
    place(line(start: (7.8cm, 2.1cm), end: (12.4cm, 2.1cm), stroke: 0.8pt + p))
    _na(10.4, 2.2, _popis([cesta von], farba: p))
    _na(0, 3.85, block(width: 12.4cm, _popis([Každý kláves nastaví šesť páčok do inej kombinácie, ako šesť bodov Braillovho písma. Snímače zachytia magnety, a teda aj písmeno.], farba: siva)))
  })
}
