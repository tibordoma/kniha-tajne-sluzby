// ---------------------------------------------------------------------
// Schéma ku kap. 9 (kreslená priamo v Typste). V ch09.typ je zväčšená
// scale(118%); popisy 0,66 em (≈ 8,6 pt po zväčšení).
// Písmená na ceste zodpovedajú skutočnej Enigme I: rotory I, II, III,
// reflektor B, krúžky AAA, východzia poloha AAA (po stlačení AAB),
// prepojenia A–F a Q–Z. Stlačené A rozsvieti E (overené simuláciou).
// ---------------------------------------------------------------------
#import "ch26-schemy.typ": _popis, _sipka, _na, _ram

#let _pismeno(x, y, t, farba) = _na(x - 0.22, y - 0.23,
  box(width: 0.44cm, height: 0.44cm, radius: 50%, fill: white, stroke: 0.6pt + farba,
    align(center + horizon, text(size: 0.66em, weight: "bold", fill: farba, t))))

#let schema-enigma(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  let spat = luma(70)
  let hore = 1.25
  let dole = 3.75
  box(width: 12.6cm, height: 5.4cm, {
    // prvky
    _ram(0, 0.75, 1.7, 1.0, [*kláves A*], p)
    _ram(0, 3.25, 1.7, 1.0, [*svieti E*], p, plny: false)
    let stlpce = ((2.45, [prepojovacia \ doska]), (4.45, [pravý \ rotor]), (6.3, [stredný \ rotor]),
      (8.15, [ľavý \ rotor]), (10.2, [reflektor]))
    for (x, nazov) in stlpce {
      place(dx: x * 1cm, dy: 0.55cm, rect(width: 1.05cm, height: 3.9cm, radius: 3pt,
        fill: if x > 10 { luma(225) } else { p.lighten(88%) }, stroke: 0.8pt + (if x > 10 { luma(90) } else { p })))
      _na(x - 0.3, 4.6, box(width: 1.65cm, _popis(nazov, zarovnaj: center)))
    }
    // cesta tam (hore)
    let tam = ((1.7, 2.45, "A"), (3.5, 4.45, "F"), (5.5, 6.3, "B"), (7.35, 8.15, "J"), (9.2, 10.2, "Z"))
    for (x1, x2, t) in tam {
      _sipka(x1, hore, x2, hore, p, hrubka: 1.1pt)
      _pismeno((x1 + x2) / 2, hore - 0.42, t, p)
    }
    // reflektor otočí prúd
    _sipka(10.72, hore + 0.05, 10.72, dole - 0.05, spat, hrubka: 1.1pt)
    // cesta späť (dole)
    let spet = ((10.2, 9.2, "T"), (8.15, 7.35, "L"), (6.3, 5.5, "K"), (4.45, 3.5, "E"), (2.45, 1.7, "E"))
    for (x1, x2, t) in spet {
      _sipka(x1, dole, x2, dole, spat, hrubka: 1.1pt, prerusovana: true)
      _pismeno((x1 + x2) / 2, dole + 0.42, t, spat)
    }
    // vysvetlivky
    _na(0, 0.0, box(width: 12.6cm, _popis([Po každom stlačení sa pravý rotor pootočí o jedno písmeno, takže to isté A nabudúce prejde inou cestou.])))
    _na(0, 2.05, box(width: 2.2cm, _popis([prúd ide tam \ (plná čiara) a späť \ inou cestou \ (prerušovaná)], farba: luma(60))))
  })
}
