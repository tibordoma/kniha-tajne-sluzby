// ---------------------------------------------------------------------
// Schéma ku kap. 16 (kreslená priamo v Typste), rovnaké pomôcky ako
// ch26-schemy. V ch16.typ zväčšená scale(118%); popisy 0,66 em, aby
// najmenšie vysadené písmo neklesol pod 7 pt.
// Podklad: CIA, Engineering the Berlin Tunnel (Studies in Intelligence
// 52/1, 2008) – sklad s pivnicou na zeminu a magnetofónmi Ampex na
// prízemí, tunel 1 476 stôp (450 m), priemer 6 stôp, oceľové vlnité platne,
// vrecia s pieskom do polovice stien, drevená koľajnica; britská zvislá
// šachta, odpočúvacia komora a miestnosť so zosilňovačmi pod cestou;
// tri káble v jarku pri Schönefelder Chaussee (necelý pol metra pod zemou). Nie v mierke.
// ---------------------------------------------------------------------

#let _popis(t, velkost: 0.66em, farba: black, zarovnaj: left) = text(size: velkost, fill: farba, align(zarovnaj, t))
#let _na(x, y, obsah) = place(dx: x * 1cm, dy: y * 1cm, obsah)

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

#let _obdlz(x, y, s, v, vypln, ciara) = _na(x, y, rect(width: s * 1cm, height: v * 1cm, fill: vypln, stroke: ciara))

#let schema-tunel(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  let zem = rgb("#E9E1D3")
  let zem-tmava = rgb("#D9CDB8")
  let ocel = luma(150)
  box(width: 12.4cm, height: 6.2cm, {
    // zem pod povrchom (povrch v y = 1,6)
    _obdlz(0, 1.6, 12.4, 4.6, zem, none)
    place(line(start: (0cm, 1.6cm), end: (12.4cm, 1.6cm), stroke: 1pt + luma(110)))

    // hranica sektorov
    place(line(start: (6.2cm, 0.15cm), end: (6.2cm, 6.1cm), stroke: (paint: p, thickness: 0.9pt, dash: "dashed")))
    _na(4.05, 0.05, _popis([*americký sektor*], farba: p, zarovnaj: right))
    _na(6.35, 0.05, _popis([*sovietsky sektor*], farba: p))
    _na(6.3, 5.75, _popis([hranica sektorov], farba: p))

    // sklad v Rudowe
    _obdlz(0.3, 0.55, 2.8, 1.05, luma(245), 0.8pt + siva)
    place(polygon(fill: luma(225), stroke: 0.8pt + siva, (0.3cm, 0.55cm), (1.7cm, 0.2cm), (3.1cm, 0.55cm)))
    _na(0.35, 0.75, box(width: 2.05cm, _popis([prízemie: zosilňovače \ a magnetofóny], zarovnaj: center)))
    // hlboká pivnica na zeminu
    _obdlz(0.3, 1.6, 2.8, 1.1, zem-tmava, 0.8pt + siva)
    _na(0.35, 1.85, box(width: 2.05cm, _popis([pivnica na \ vykopanú zeminu], zarovnaj: center)))
    // zvislý vstup do tunela
    _obdlz(2.45, 2.7, 0.55, 1.3, luma(235), 0.8pt + siva)

    // tunel (y 4,0 – 4,6)
    _obdlz(2.45, 4.0, 7.45, 0.6, luma(235), 1.2pt + ocel)
    // drevená koľajnica
    place(line(start: (2.55cm, 4.52cm), end: (9.8cm, 4.52cm), stroke: (paint: rgb("#8B6B43"), thickness: 0.8pt, dash: "dotted")))
    _na(6.45, 4.75, _popis([tunel asi 450~m, priemer 1,8~m, oceľové platne, \ vrecia s pieskom a drevená koľajnica]))

    // miestnosť so zosilňovačmi a odpočúvacia komora pod cestou
    _obdlz(9.9, 3.6, 1.4, 1.0, p.lighten(85%), 1pt + p)
    _na(9.95, 3.75, box(width: 1.3cm, _popis([zosilňo- \ vače], zarovnaj: center)))
    _obdlz(10.25, 2.15, 0.7, 1.45, p.lighten(85%), 1pt + p)
    _na(11.05, 2.45, box(width: 1.3cm, _popis([odpočúvacia \ komora \ (britská \ šachta)], farba: p)))

    // cesta a káble
    _obdlz(11.0, 1.45, 1.4, 0.15, luma(120), none)
    _na(10.6, 0.55, box(width: 1.8cm, _popis([cesta Schönefelder \ Chaussee], zarovnaj: center)))
    for i in range(3) {
      place(dx: (10.35 + i * 0.2) * 1cm, dy: 1.85cm, circle(radius: 0.07cm, fill: black))
    }
    _na(6.5, 1.75, box(width: 2.9cm, _popis([tri sovietske káble \ v jarku pri ceste], zarovnaj: right)))
    _sipka(9.55, 1.95, 10.25, 1.92, siva, hrubka: 0.7pt)

    // cesta signálov späť do skladu
    place(line(start: (9.85cm, 4.22cm), end: (2.72cm, 4.22cm), stroke: (paint: p, thickness: 1pt, dash: "dashed")))
    _sipka(2.72, 4.22, 2.72, 1.0, p, hrubka: 1pt, prerusovana: true)
    _na(3.4, 3.55, box(fill: zem, outset: 1.5pt, _popis([hovory a ďalekopisy po kábloch v tuneli do skladu], farba: p)))
  })
}
