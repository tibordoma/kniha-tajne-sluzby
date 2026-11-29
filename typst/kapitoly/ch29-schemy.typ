// ---------------------------------------------------------------------
// Schéma ku kap. 29: detektor lži a metóda kontrolných otázok.
// Kreslené priamo v Typste, v ch29.typ zväčšené scale(118%); popisy 0,66 em.
// Krivky sú ilustračné, nie skutočný záznam.
// ---------------------------------------------------------------------

#let _popis(t, velkost: 0.66em, farba: black, zarovnaj: left) = text(size: velkost, fill: farba, align(zarovnaj, t))
#let _na(x, y, obsah) = place(dx: x * 1cm, dy: y * 1cm, obsah)

// Lomená čiara cez body [(x, y), ...] v cm.
#let _ciara(body, farba, hrubka: 0.8pt) = {
  let (x0, y0) = body.first()
  place(curve(stroke: hrubka + farba,
    curve.move((x0 * 1cm, y0 * 1cm)),
    ..body.slice(1).map(((x, y)) => curve.line((x * 1cm, y * 1cm)))))
}

// Krivka: základná vlna (sínus) plus „reakcie“ na vybraných miestach.
// reakcie: [(stred x, výška, šírka)], kladná výška = výchylka nahor.
#let _zaznam(x0, x1, y, amp, perioda, reakcie, farba, krok: 0.05) = {
  let body = ()
  let n = int((x1 - x0) / krok)
  for i in range(n + 1) {
    let x = x0 + i * krok
    let v = amp * calc.sin(2 * calc.pi * (x - x0) / perioda)
    for (s, h, w) in reakcie {
      let d = (x - s) / w
      v = v + h * calc.exp(-d * d)
    }
    body.push((x, y - v))
  }
  _ciara(body, farba)
}

#let schema-polygraf(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let siva = luma(90)
  let jemna = luma(170)
  box(width: 12.4cm, height: 6.6cm, {
    // snímače vľavo
    _na(0, 0.35, _popis([*čo prístroj meria*]))
    _na(0, 1.0, rect(width: 3.1cm, inset: 3pt, radius: 3pt, stroke: 0.6pt + p, fill: p.lighten(90%),
      _popis([*dych* – pásy okolo hrudníka a brucha])))
    _na(0, 2.35, rect(width: 3.1cm, inset: 3pt, radius: 3pt, stroke: 0.6pt + p, fill: p.lighten(90%),
      _popis([*pulz a krvný tlak* – manžeta na ramene])))
    _na(0, 3.7, rect(width: 3.1cm, inset: 3pt, radius: 3pt, stroke: 0.6pt + p, fill: p.lighten(90%),
      _popis([*potenie* – elektródy na prstoch merajú vodivosť kože])))

    // pásy otázok
    let x0 = 3.6
    let x1 = 12.3
    let otazky = (("N", 4.35), ("K", 6.1), ("R", 7.85), ("K", 9.6), ("R", 11.35))
    for (o, x) in otazky {
      place(line(start: (x * 1cm, 0.85cm), end: (x * 1cm, 4.85cm), stroke: (paint: jemna, thickness: 0.5pt, dash: "dotted")))
      let farba = if o == "R" { p } else { siva }
      _na(x - 0.17, 0.35, _popis([*#o*], farba: farba))
    }
    // tri záznamy
    _zaznam(x0, x1, 1.45, 0.16, 0.55, ((6.1, 0.06, 0.25), (9.6, 0.05, 0.25)), siva)
    _zaznam(x0, x1, 2.8, 0.1, 0.28, ((6.2, 0.22, 0.3), (7.95, 0.12, 0.3), (9.7, 0.24, 0.3), (11.45, 0.1, 0.3)), siva)
    _zaznam(x0, x1, 4.35, 0.0, 1.0, ((6.3, 0.3, 0.35), (8.05, 0.18, 0.35), (9.8, 0.32, 0.35), (11.55, 0.16, 0.35)), p)

    // legenda dole
    _na(x0, 5.1, box(width: 8.7cm, _popis([*N* neutrálna otázka („Voláte sa Ján?“) · *K* kontrolná otázka, nepríjemná pre každého („Klamali ste niekedy nadriadenému?“) · *R* relevantná otázka („Stretli ste sa s cudzou rozviedkou?“)])))
    _na(x0, 6.05, box(width: 8.7cm, _popis([Silnejšia reakcia na *K* ako na *R* sa číta ako pravda, opačne ako klamstvo.], farba: p)))
  })
}
