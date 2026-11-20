// ---------------------------------------------------------------------
// Schéma ku kap. 11: bezpečnostná kontrola a Marksova skúška „HH“.
// Kreslená priamo v Typste; v ch11.typ zväčšená scale(118%).
// ---------------------------------------------------------------------

// Rad písmen; pozície v `cervene` sú zvýraznené (chyba), v `chyba` je prázdne miesto.
#let _rad(text-spravy, p, zvyraznit: (), siva: false) = {
  let pismena = text-spravy.clusters()
  box(pismena.enumerate().map(((i, c)) => {
    let z = i in zvyraznit
    if c == " " { h(0.32em) } else {
      box(width: 0.95em, height: 1.25em, inset: 0pt, outset: 0pt,
        fill: if z { p } else if siva { luma(235) } else { p.lighten(90%) },
        stroke: 0.5pt + (if z { p.darken(20%) } else if siva { luma(150) } else { p.lighten(40%) }),
        radius: 1.5pt,
        align(center + horizon, text(size: 0.7em, weight: "bold", fill: if z { white } else { black }, c)))
      h(0.08em)
    }
  }).join())
}

#let _riadok(nadpis, rad, vysledok, p, ok: true) = {
  grid(columns: (3.0cm, 1fr), column-gutter: 8pt, align: (left + horizon, left + horizon),
    text(size: 0.66em, weight: "bold", fill: p.darken(25%), nadpis),
    {
      rad
      v(-0.35em)
      text(size: 0.62em, fill: if ok { luma(60) } else { p.darken(10%) }, vysledok)
    },
  )
  v(0.25em)
}

#let schema-kontrola(p) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  box(width: 12.4cm, {
    text(size: 0.62em, fill: luma(70))[Dohoda: v každej správe musí byť napríklad 11. písmeno úmyselne nesprávne (namiesto L stojí K).]
    v(0.3em)
    _riadok([Agent na slobode],
      _rad("ZBRANE PRISKI V PORIADKU", p, zvyraznit: (11,)),
      [chyba stojí na dohodnutom mieste → v Londýne vedia, že správa je pravá], p)
    _riadok([Agent pod nátlakom alebo Nemci],
      _rad("ZBRANE PRISLI V PORIADKU", p, siva: true),
      [správa je bez chyby → agent je zrejme zajatý; tak to vyzeralo v Holandsku], p, ok: false)
    _riadok([Marksova skúška],
      _rad("KONIEC SPRAVY HH", p, zvyraznit: (14, 15)),
      [Londýn pridá „HH“ (Heil Hitler); agent by nechápal, nemecký radista odpovie zo zvyku „HH“], p, ok: false)
  })
}
