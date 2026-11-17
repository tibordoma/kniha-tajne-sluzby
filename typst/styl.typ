#import "@preview/bookly:5.3.0": *
#import "@preview/bookly:5.3.0": minitoc as bookly-minitoc

// Obsah kapitoly sa nesmie rozdeliť na dve strany.
#let minitoc = block(breakable: false, width: 100%, bookly-minitoc)

// =====================================================================
//  ŠTÝL KNIHY o tajných službách (prevzatý z Prehistórie)
//  Rámčeky, mapy, časová os, karty tvorov a slovenská typografia.
//  Časová os a karta tvora sú zatiaľ geologické -- prerobia sa podľa
//  dohody s autorom (pozri wiki/rozhodnutia.md).
// =====================================================================

// ---------------------------------------------------------------------
// Farby, ktoré nie sú súčasťou palety bookly (tá je v main.typ).
// Primárna farba sa v rámčekoch, časovej osi a kartách berie priamo
// z palety v main.typ, takže pri zmene palety sa prefarbia samy.
// Pojem a zhrnutie sú naladené na paletu -- menia sa spolu s ňou.
// ---------------------------------------------------------------------
#let farba-pojmu = rgb("#3D4A57")      // bridlicová modrosivá (ako grafit na spise) -- pojmy
#let farba-zhrnutia = rgb("#5A1013")   // tmavá červená (ako záhlavie strán) -- zhrnutie
#let farba-osobnosti = rgb("#0F9D6B")  // zelená -- portréty osobností
#let farba-zamyslenia = rgb("#7B5EA7") // fialová -- otázky na zamyslenie

// ---------------------------------------------------------------------
// Slovenské popisy obrázkov a tabuliek.
// Používa sa ako `#show: popisy-sk` -- v main.typ a znova v každom
// súbore, kde je `#show: chapter-nonum` (ten si popisy prepíše späť
// na "Figure").
// ---------------------------------------------------------------------
#let popisy-sk(body) = {
  show figure.where(kind: image): set figure(supplement: [Obrázok])
  show figure.where(kind: table): set figure(supplement: [Tabuľka])
  // Popis menším písmom, označenie tučne vo farbe nadpisov, za ním medzera.
  show figure.caption: it => {
    set text(size: 0.9em)
    let cislo = context it.counter.display(it.numbering)
    [#context text(weight: "bold", fill: states.colors.get().primary)[#it.supplement~#cislo]#h(0.6em)#it.body]
  }
  body
}

// ---------------------------------------------------------------------
// Základný rámček s farebným pruhom vľavo.
//
// Rámček `ram` je postavený na `block(breakable: true)`, takže sa cez
// stranu zalomí korektne. Nadpis je „lepkavý“ (sticky), takže nikdy
// neostane sám na konci strany.
// ---------------------------------------------------------------------
// V rámčekoch sa prvý odsek za nadpisom neodsadzuje (bookly inak odsadzuje
// všetky odseky, aj prvý); ďalšie odseky v tom istom rámčeku áno.
#let bez-prvej-zarazky(body) = {
  set par(first-line-indent: (amount: 1.5em, all: false))
  body
}

#let ram(title: none, color: rgb("#3C8DC5"), body) = block(
  breakable: true,
  width: 100%,
  fill: color.lighten(93%),
  stroke: (left: 1.5pt + color),
  inset: (x: 1em, y: 0.9em),
  radius: (right: 3pt),
  {
    if title != none {
      block(below: 0.7em, sticky: true, text(size: 0.95em, weight: "bold", fill: color.darken(15%), title))
    }
    bez-prvej-zarazky(body)
  },
)

// ---------------------------------------------------------------------
// Rámčeky s piktogramom (farby a ikony z bookly ostávajú).
// Téma modern pri týchto rámčekoch nadpis nezobrazuje, preto ho
// vkladáme tučne do prvého riadka obsahu. Od verzie bookly 5 sa dajú zalomiť cez stranu, no aj tak patria do
// nich krátke texty (zhruba do pol strany).
// ---------------------------------------------------------------------
#let ikonovy-box(nazov, icon: "info", color: rgb(29, 144, 208)) = body => custom-box(icon: icon, color: color)[
  #block(below: 0.6em, sticky: true, text(weight: "bold", fill: color.darken(20%), nazov))
  #bez-prvej-zarazky(body)
]

// Zaujímavosť, ktorá spestrí výklad
#let vedeli-ste = ikonovy-box("Vedeli ste, že…?")

// Čo sa z danej doby dá vidieť dnes -- múzeá, náleziská, geologické lokality
#let na-cestach = ikonovy-box("Na cestách", icon: "tip", color: rgb(0, 166, 81))

// Rozšírená predstava, ktorá nie je pravdivá, a ako to bolo naozaj
#let mytus = ikonovy-box("Mýtus a skutočnosť", icon: "alert", color: orange)

// Ako fungovalo telo, proces alebo nástroj (dýchanie sauropoda, let
// pterosaura, štiepanie pästného klinu) -- krok za krokom, s číslami a schémou
#let ako-to-fungovalo = ikonovy-box("Ako to fungovalo?", icon: "tip", color: rgb("#4F6D7A"))

// Odkiaľ to vedci vedia -- datovanie, CT snímky, izotopy, DNA, výskum v teréne
#let ako-to-vieme = ikonovy-box("Ako to vieme?", icon: "report", color: eastern)

// Krátka ukážka z textu prírodovedca alebo objaviteľa (vlastný preklad
// voľne dostupného originálu, napr. Darwin 1859).
//   #slovami-objavitela[Charles Darwin, O pôvode druhov (1859)][...]
#let slovami-objavitela(zdroj, body) = custom-box(icon: "report", color: eastern)[
  #block(below: 0.6em, sticky: true, text(weight: "bold", fill: eastern.darken(20%), "Slovami objaviteľa"))
  #bez-prvej-zarazky(emph(body))
  #align(right, text(size: 0.9em)[-- #zdroj])
]
// Pôvodný názov zo šablóny Dejín sveta -- ponechaný kvôli kompatibilite
#let z-pramena = slovami-objavitela

// ---------------------------------------------------------------------
// Film a skutočnosť -- čo z filmov (James Bond, Most špiónov, Argo a iné)
// zodpovedá skutočnosti a čo nie. Rovnaký vzhľad ako rámčeky bookly, vlastný
// piktogram filmovej klapky.
//   #film-box("Jurský park (1993)")[...]
// ---------------------------------------------------------------------
#let farba-filmu = rgb("#A23B72")      // slivkovo-purpurová -- film
#let _klapka(farba) = image(bytes(
  "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'>"
  + "<g fill='none' stroke='" + farba.to-hex() + "' stroke-width='1.4' stroke-linejoin='round' stroke-linecap='round'>"
  + "<rect x='1.7' y='6.7' width='12.6' height='7.6' rx='1.2'/>"
  + "<path d='M1.6 5.3 L13.6 2.1 L14.2 4.2 L2.2 7.4 Z'/>"
  + "<path d='M5.1 4.4 L6.6 6.4 M9.0 3.3 L10.5 5.3'/>"
  + "</g></svg>"), format: "svg", width: 1.5em)
#let film-box(film, body) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.75em,
  align: top + left,
  [#v(0.5em)#_klapka(farba-filmu)],
  block(
    stroke: (left: 1.25pt + farba-filmu),
    fill: farba-filmu.lighten(90%),
    inset: 1em,
    width: 100%,
    breakable: true,
  )[
    #block(below: 0.6em, sticky: true, text(weight: "bold", fill: farba-filmu.darken(20%))[Film a skutočnosť: #film])
    #bez-prvej-zarazky(body)
  ],
)

// ---------------------------------------------------------------------
// Kniha a skutočnosť -- čo zo špionážnych románov (Forsyth, Clancy,
// Ludlum, le Carré, Fleming) zodpovedá skutočnosti a čo nie. Rovnaký
// vzhľad ako film-box, piktogram otvorenej knihy, atramentová modrá.
// V jednej kapitole ich môže byť aj viac.
//   #kniha-box("Frederick Forsyth: Deň Šakala (1971)")[...]
// ---------------------------------------------------------------------
#let farba-knihy = rgb("#2C3E73")      // atramentová modrá -- román
#let _kniha-ikona(farba) = image(bytes(
  "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'>"
  + "<g fill='none' stroke='" + farba.to-hex() + "' stroke-width='1.4' stroke-linejoin='round' stroke-linecap='round'>"
  + "<path d='M8 4.2 C6.4 3 4 2.7 1.6 3.1 L1.6 13 C4 12.6 6.4 12.9 8 14 C9.6 12.9 12 12.6 14.4 13 L14.4 3.1 C12 2.7 9.6 3 8 4.2 Z'/>"
  + "<path d='M8 4.2 L8 14'/>"
  + "</g></svg>"), format: "svg", width: 1.5em)
#let kniha-box(kniha, body) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.75em,
  align: top + left,
  [#v(0.5em)#_kniha-ikona(farba-knihy)],
  block(
    stroke: (left: 1.25pt + farba-knihy),
    fill: farba-knihy.lighten(90%),
    inset: 1em,
    width: 100%,
    breakable: true,
  )[
    #block(below: 0.6em, sticky: true, text(weight: "bold", fill: farba-knihy.darken(10%))[Kniha a skutočnosť: #kniha])
    #bez-prvej-zarazky(body)
  ],
)

// Skutočný zlom (zásadná udalosť, ktorá zmenila pravidlá hry)
// -- používať výnimočne
#let dolezite-box = ikonovy-box("Dôležité", icon: "stop", color: rgb("#E05252"))

// ---------------------------------------------------------------------
// Pojem -- vysvetlenie dôležitého pojmu (nečíslované).
//   #pojem-box("feudalizmus")[...]
// ---------------------------------------------------------------------
#let pojem-box(nazov, body) = ram(title: "Pojem: " + nazov, color: farba-pojmu)[#body]

// Pôvodný názov z predhovoru -- ponechaný kvôli kompatibilite
#let pojem-box-ukazka = pojem-box

// Krátky portrét osobnosti: #osobnost("Mary Anningová (1799 – 1847)")[...]
#let osobnost(meno, body) = ram(title: "Osobnosť: " + meno, color: farba-osobnosti)[#body]

// Otázka na zamyslenie (bez číslovania a bez odpovedí v prílohe)
#let na-zamyslenie = ram.with(title: "Na zamyslenie", color: farba-zamyslenia)

// Čo sa v tom istom čase dialo na území dnešného Slovenska
// (Slovensko patrí do bežného textu, rámček len výnimočne)
#let medzitym(body) = context ram(title: "Medzitým u nás", color: states.colors.get().primary)[#body]

// Zhrnutie kapitoly
// Zhrnutie sa nedelí cez stranu, aby sa čítalo naraz.
#let zhrnutie(body) = block(breakable: false, width: 100%, ram(title: "Zhrnutie", color: farba-zhrnutia, body))

// ---------------------------------------------------------------------
// Mapy -- samostatný druh obrázka s vlastným číslovaním (Mapa 3.1)
// a vlastným zoznamom na konci knihy, aby sa dali hľadať ako v atlase.
//   #mapa(image("../obrazky/ch03/03-01-mezopotamia.svg"),
//         [Mezopotámia okolo roku 2000 pred n. l.]) <map:mezopotamia>
// ---------------------------------------------------------------------
#let mapa(obrazok, popis, ..args) = figure(
  obrazok,
  kind: "mapa",
  supplement: [Mapa],
  caption: popis,
  gap: 1.5em,
  ..args,
)

// Dva (alebo viac) obrázkov vedľa seba so spoločným popisom -- subfigure
// z bookly so slovenským označením „Obrázok“.
#let obrazky-vedla = subfigure.with(
  supplement: [Obrázok],
  // Označenia (a), (b) pod jednotlivými obrázkami rovnako veľké ako popisy.
  show-sub: it => {
    set figure.caption(position: bottom)
    show figure.caption: set text(size: 0.9em)
    it
  },
)

#let zoznam-map = outline(title: [Zoznam máp], target: figure.where(kind: "mapa"))

// ---------------------------------------------------------------------
// Číslovanie máp v tvare <kapitola>.<poradie> + reset na
// začiatku každej kapitoly. Používa sa ako `#show: cislovanie-styl`.
// ---------------------------------------------------------------------
#let cislovanie-styl(body) = {
  let cislo = n => numbering("1.1", counter(heading).get().first(), n)
  show figure.where(kind: "mapa"): set figure(numbering: cislo)
  show heading.where(level: 1): it => {
    counter(figure.where(kind: "mapa")).update(0)
    it
  }
  body
}

// ---------------------------------------------------------------------
// Synchronoptická tabuľka: riadky = prostredie alebo oblasť (more, súš,
// vzduch; Afrika, Európa, Ázia), stĺpce = obdobia.
// V tejto knihe sa používa len výnimočne -- orientáciu v čase dáva
// časová os na začiatku kapitoly (#casova-os nižšie).
//   #synchro(
//     ([750 – 799], [800 – 849]),
//     (
//       ([Slovensko], [], [#rok(833)[vznik Veľkej Moravy]]),
//       ([Východná Ázia], [#rok(794)[Heian-kyō]], [#rok-hl(907)[koniec Tang]]),
//     ),
//   )
// Vkladá sa do #figure(..., kind: table, caption: [...]).
// ---------------------------------------------------------------------
#let synchro(pasma, riadky) = context {
  let p = states.colors.get().primary
  set text(size: 0.8em)
  set par(justify: false, first-line-indent: 0pt)
  table(
    columns: (auto,) + (1fr,) * pasma.len(),
    inset: (x: 5pt, y: 6pt),
    stroke: (x, y) => (
      bottom: 0.4pt + p.lighten(60%),
      left: if x > 0 { 0.4pt + p.lighten(75%) } else { none },
    ),
    fill: (x, y) => if y == 0 { p } else if x == 0 { p.lighten(88%) },
    table.header(..([], ..pasma).map(t => text(fill: white, weight: "bold", t))),
    ..riadky.map(r => (text(weight: "bold", r.at(0)), ..r.slice(1))).flatten(),
  )
}
#let rok(r, t) = [#text(weight: "bold")[#r] #t \ ]
#let rok-hl(r, t) = context [#text(weight: "bold", fill: states.colors.get().primary)[#r #t] \ ]

// ---------------------------------------------------------------------
// Úvodná scéna kapitoly -- krátky príbeh pred prvou podkapitolou.
// Sadzá sa kurzívou s jemnou čiarou vľavo, aby sa odlíšila od výkladu.
// ---------------------------------------------------------------------
#let uvodna-scena(body) = context block(
  width: 100%,
  inset: (left: 1.2em, y: 0.3em),
  stroke: (left: 0.75pt + states.colors.get().primary),
  below: 1.6em,
  text(style: "italic", body),
)

// ---------------------------------------------------------------------
// Jednopísmenové predložky a spojky (v, z, s, k, a, i, o, u) nesmú podľa
// slovenských typografických zvyklostí zostať na konci riadka. Toto
// pravidlo za ne automaticky vkladá nezalomiteľnú medzeru.
// ---------------------------------------------------------------------
#let predlozky-sk(body) = {
  show regex("\\b[aiksvzouAIKSVZOU] "): it => it.text.slice(0, 1) + "\u{00A0}"
  // Radová číslovka (19. storočie, 7. novembra) sa nesmie oddeliť od
  // nasledujúceho slova na koniec riadka.
  show regex("\\d+\\. "): it => it.text.trim() + "\u{00A0}"
  // Označenie licencie (CC BY-SA 4.0) sa nesmie rozdeliť na konci riadka.
  show regex("CC[ \u{00A0}]BY(-NC)?(-ND)?(-SA)?[ \u{00A0}]\d\.\d"): it => box(it)
  body
}

// =====================================================================
//  ČASOVÁ OS -- „Kde sme v čase“
//  Pásik pod nadpisom kapitoly. Hore sú eóny v správnom pomere (celé
//  dejiny Zeme), pod nimi je fanerozoikum roztiahnuté na éry a útvary.
//  Zvýrazní sa to, o čom je kapitola:
//    #casova-os("karbón")
//    #casova-os(("krieda", "paleogén"))      // viac útvarov naraz
//    #casova-os("proterozoikum")             // kapitoly o prahorách
//  Hranice podľa ICS International Chronostratigraphic Chart v2026/06.
// =====================================================================
#let _eony = (
  // (názov, začiatok, koniec) v mil. rokov pred dneškom
  ("hadaikum", 4567, 4031),
  ("archaikum", 4031, 2500),
  ("proterozoikum", 2500, 538.8),
  ("fanerozoikum", 538.8, 0),
)
#let _eony-popis = ("4567", "4031", "2500", "539")
#let _utvary = (
  // (názov, éra, začiatok -- ako sa vypíše)
  ("kambrium", "prvohory", "539"),
  ("ordovik", "prvohory", "487"),
  ("silúr", "prvohory", "443"),
  ("devón", "prvohory", "420"),
  ("karbón", "prvohory", "359"),
  ("perm", "prvohory", "299"),
  ("trias", "druhohory", "252"),
  ("jura", "druhohory", "201"),
  ("krieda", "druhohory", "143"),
  ("paleogén", "treťohory", "66"),
  ("neogén", "treťohory", "23"),
  ("kvartér", "štvrtohory", "2,6"),
)
#let _ery = ("prvohory", "druhohory", "treťohory", "štvrtohory")

#let casova-os(zvyraznit) = context {
  let p = states.colors.get().primary
  let zv = if type(zvyraznit) == str { (zvyraznit,) } else { zvyraznit }
  // Éra a eón sa zvýraznia slabšie, keď je zvýraznený útvar v nich.
  let ery-zv = _utvary.filter(u => u.at(0) in zv).map(u => u.at(1))
  let fanero-slabo = ery-zv.len() > 0 or _ery.any(e => e in zv)
  let silno = p
  let slabo = p.lighten(55%)
  let nic = p.lighten(88%)
  let bunka(w, h, nazov, stav, velkost: 6.5pt) = box(
    width: w,
    height: h,
    fill: if stav == 2 { silno } else if stav == 1 { slabo } else { nic },
    stroke: 0.5pt + white,
    align(center + horizon, text(
      size: velkost,
      weight: if stav == 2 { "bold" } else { "regular" },
      fill: if stav == 2 { white } else { p.darken(45%) },
      hyphenate: false,
      nazov,
    )),
  )
  let cislo(t) = text(size: 5.8pt, fill: p.darken(35%), t)

  block(breakable: false, width: 100%, above: 1.2em, below: 1.6em, layout(rozmer => {
    let w = rozmer.width
    let celkom = 4567
    let x(t) = w * (1 - t / celkom)
    // výšky riadkov
    let h-nadpis = 10pt
    let h-cisla = 8pt
    let h-eon = 13pt
    let h-lievik = 11pt
    let h-era = 11pt
    let h-utvar = 14pt
    let y-eon = h-nadpis + h-cisla
    let y-lievik = y-eon + h-eon
    let y-era = y-lievik + h-lievik
    let y-utvar = y-era + h-era
    let y-cisla2 = y-utvar + h-utvar
    let vyska = y-cisla2 + h-cisla
    let sirka-utvaru = w / _utvary.len()

    box(width: w, height: vyska, {
      // nadpis pásika
      place(top + left, text(size: 6.5pt, weight: "bold", fill: p.darken(30%), tracking: 0.06em, upper[Kde sme v čase]))
      place(top + right, text(size: 6pt, style: "italic", fill: p.darken(30%))[údaje v miliónoch rokov pred dneškom])

      // eóny v správnom pomere
      for (i, e) in _eony.enumerate() {
        let (nazov, od, po) = e
        let stav = if nazov in zv { 2 } else if nazov == "fanerozoikum" and fanero-slabo { 1 } else { 0 }
        place(top + left, dx: x(od), dy: y-eon, bunka(x(po) - x(od), h-eon, nazov, stav))
        place(top + left, dx: x(od) + 1pt, dy: h-nadpis + 1pt, cislo(_eony-popis.at(i)))
      }

      // lievik: fanerozoikum sa roztiahne na celú šírku
      place(top + left, polygon(
        fill: p.lighten(93%),
        stroke: none,
        (x(538.8), y-lievik),
        (w, y-lievik),
        (w, y-era),
        (0pt, y-era),
      ))

      // éry -- šírka podľa počtu útvarov
      let zaciatok = 0
      for era in _ery {
        let n = _utvary.filter(u => u.at(1) == era).len()
        let stav = if era in zv { 2 } else if era in ery-zv { 1 } else { 0 }
        place(top + left, dx: sirka-utvaru * zaciatok, dy: y-era,
          bunka(sirka-utvaru * n, h-era, era, stav, velkost: 6.2pt))
        zaciatok += n
      }

      // útvary (periódy) -- rovnaká šírka, aby sa dali prečítať
      for (i, u) in _utvary.enumerate() {
        let (nazov, era, od) = u
        let stav = if nazov in zv { 2 } else { 0 }
        place(top + left, dx: sirka-utvaru * i, dy: y-utvar,
          bunka(sirka-utvaru, h-utvar, nazov, stav, velkost: 7pt))
        place(top + left, dx: sirka-utvaru * i + 1pt, dy: y-cisla2 + 1pt, cislo(od))
      }
      place(top + right, dy: y-cisla2 + 1pt, cislo[dnes])
    })
  }))
}

// =====================================================================
//  KARTA TVORA -- „občiansky preukaz“ hlavnej postavy kapitoly
//  (v duchu encyklopédií Okná do sveta). Všetky údaje sú nepovinné,
//  vypíšu sa len tie, ktoré sú zadané. Obrázok je zvyčajne silueta
//  tvora vedľa človeka. Nepovinný text na konci je pod údajmi.
//    #karta-tvora(
//      [_Meganeura_],
//      skupina: [hmyz, príbuzná dnešných vážok],
//      vyznam: [„veľká žilnatina“],
//      kedy: [neskorý karbón, pred 305 – 299 mil. rokov],
//      kde: [Európa],
//      velkost: [rozpätie krídel okolo 70 cm],
//      potrava: [iný hmyz, lovila v lete],
//      obrazok: image("../obrazky/ch08/08-03-meganeura-velkost.svg"),
//    )[Voľný text.]
//  Používať len pre hlavné postavy, nie pre každý druh v kapitole.
// =====================================================================
#let karta-tvora(
  meno,
  skupina: none,
  vyznam: none,
  kedy: none,
  kde: none,
  velkost: none,
  hmotnost: none,
  potrava: none,
  obrazok: none,
  ..telo,
) = context {
  let p = states.colors.get().primary
  let polia = (
    ("Patrí medzi", skupina),
    ("Význam mena", vyznam),
    ("Kedy žil", kedy),
    ("Kde", kde),
    ("Veľkosť", velkost),
    ("Hmotnosť", hmotnost),
    ("Potrava", potrava),
  ).filter(pole => pole.at(1) != none)
  let udaje = grid(
    columns: (auto, 1fr),
    column-gutter: 0.9em,
    row-gutter: 0.6em,
    ..polia.map(((nazov, hodnota)) => (
      text(size: 0.8em, weight: "bold", fill: p.darken(30%), nazov),
      text(size: 0.88em, hodnota),
    )).flatten(),
  )
  block(breakable: false, width: 100%, above: 1.4em, below: 1.4em,
    stroke: 0.8pt + p, radius: 4pt, clip: true, {
    set par(first-line-indent: 0pt, justify: false)
    block(width: 100%, fill: p, inset: (x: 1em, y: 0.6em), below: 0pt, grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(fill: white, weight: "bold", size: 1.08em, meno),
      text(fill: p.lighten(70%), size: 0.68em, weight: "bold", tracking: 0.1em, upper[Karta tvora]),
    ))
    block(width: 100%, fill: p.lighten(94%), inset: (x: 1em, y: 0.9em), below: 0pt, {
      if obrazok == none { udaje } else {
        grid(columns: (1.1fr, 1fr), column-gutter: 1.2em, align: (top, horizon), udaje, obrazok)
      }
      if telo.pos().len() > 0 {
        v(0.4em)
        line(length: 100%, stroke: 0.4pt + p.lighten(50%))
        v(0.2em)
        set par(justify: true)
        text(size: 0.92em, telo.pos().first())
      }
    })
  })
}

// =====================================================================
//  TABUĽKA v štýle knihy -- hlavička vo farbe palety, prvý stĺpec
//  jemne podfarbený. Vkladá sa do #figure(..., caption: [...]).
//    #tabulka((auto, 1fr), ([Útvar], [Pôvod mena]), [kambrium], [...], ...)
// =====================================================================
#let tabulka(stlpce, hlavicka, ..bunky) = context {
  let p = states.colors.get().primary
  set text(size: 0.88em)
  set par(justify: false, first-line-indent: 0pt)
  table(
    columns: stlpce,
    inset: (x: 6pt, y: 5pt),
    align: left + top,
    stroke: (x, y) => (bottom: 0.4pt + p.lighten(60%)),
    fill: (x, y) => if y == 0 { p } else if x == 0 { p.lighten(92%) },
    table.header(..hlavicka.map(t => text(fill: white, weight: "bold", t))),
    ..bunky,
  )
}
