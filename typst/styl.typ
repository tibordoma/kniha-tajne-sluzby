#import "@preview/bookly:5.3.0": *
#import "@preview/bookly:5.3.0": minitoc as bookly-minitoc
#import "@preview/hydra:0.6.3": hydra
#import "@preview/tiaoma:0.4.0": qrcode

// Obsah kapitoly sa nesmie rozdeliť na dve strany.
#let minitoc = block(breakable: false, width: 100%, bookly-minitoc)

// =====================================================================
//  ŠTÝL KNIHY „Prísne tajné“
//  Rámčeky, karty (spis operácie, agent, prístroj, osobnosť), stav
//  spisu, začiernený text, časová os, mapy, odkazy na videá
//  a slovenská typografia. Základ je zo šablón Prehistórie a Záhad.
// =====================================================================

// ---------------------------------------------------------------------
// Farby, ktoré nie sú súčasťou palety bookly (tá je v main.typ).
// Primárna farba sa v rámčekoch, kartách a časovej osi berie priamo
// z palety, takže pri zmene palety sa prefarbia samy.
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
    // Značka v popise: podľa nej zoznamy obrázkov, máp a tabuliek zistia
    // stranu, na ktorej je plávajúci obrázok naozaj vysádzaný (pozri
    // zoznamy-strany nižšie). Nesie počítadlo, kapitolu a číslo obrázka.
    [#context [#metadata((pocitadlo: it.counter, kapitola: counter(heading).get().at(0, default: 0), cislo: it.counter.get()))<popis-znacka>]#context text(weight: "bold", fill: states.colors.get().primary)[#it.supplement~#cislo]#h(0.6em)#it.body]
  }
  body
}

// ---------------------------------------------------------------------
// Zoznamy obrázkov, máp a tabuliek: číslo strany a odkaz sa berú zo
// značky v popise, nie z miesta, kde je obrázok ukotvený v texte.
// Pri `placement: auto` Typst inak uvádza stranu ukotvenia, ktorá
// sa často líši o jednu. Vzhľad položky je ako v téme modern.
// Používa sa ako `#show: zoznamy-strany` v main.typ.
// ---------------------------------------------------------------------
#let zoznamy-strany(body) = {
  show outline.entry: it => if it.element.func() != figure { it } else {
    context {
      let colors = states.colors.get()
      let el = it.element
      let kap = counter(heading).at(el.location()).at(0, default: 0)
      let cislo = el.counter.at(el.location())
      let znacky = query(<popis-znacka>).filter(m => (m.value.pocitadlo == el.counter
        and m.value.kapitola == kap and m.value.cislo == cislo))
      let ciel = if znacky.len() > 0 { znacky.first().location() } else { el.location() }
      let vzor = ciel.page-numbering()
      let strana = if vzor == none { str(counter(page).at(ciel).first()) } else { numbering(vzor, ..counter(page).at(ciel)) }
      block(above: 1.25em, below: 0em)
      v(0.25em)
      // Mriežka: popis sa láme vo svojom stĺpci, číslo strany ostáva
      // vpravo na poslednom riadku a nikdy neodpadne na nový riadok.
      block(breakable: false, link(ciel, grid(
        columns: (auto, 1fr, auto),
        column-gutter: 0.6em,
        align: (left + top, left + top, right + bottom),
        text(it.prefix(), fill: colors.primary),
        [#it.body() #box(width: 1fr, it.fill)],
        strana,
      )))
    }
  }
  body
}

// ---------------------------------------------------------------------
// Živé záhlavie ako v téme modern, ale na nepárnej strane bez
// podkapitoly (Obsah, Literatúra, zoznamy) sa namiesto prázdneho
// miesta zobrazí názov nadpisu 1. úrovne. Strany, na ktorých sa
// začína kapitola alebo časť, ostávajú bez záhlavia.
// Používa sa ako `#show: zahlavie-stran` v main.typ.
// ---------------------------------------------------------------------
#let zahlavie-stran(body) = {
  let hlavicka = context {
    let colors = states.colors.get()
    set par(first-line-indent: 0em) if states.par-indent.get()
    show metadata.where(label: <bookly-title>): it => it.value.short
    show linebreak: none
    set text(style: "italic", fill: colors.header)
    let ciara(smer) = stack(dir: smer,
      line(length: 100% - 0.5em, stroke: 0.5pt + colors.primary),
      circle(fill: colors.primary, stroke: none, radius: 0.25em))
    let vpravo(head) = grid(columns: (1fr, auto), column-gutter: 0.5em, align: horizon,
      ciara(ltr), align(right)[#head])
    let strana = here().page()
    if calc.odd(strana) {
      let h1-tu = query(heading.where(level: 1)).any(h => h.location().page() == strana)
      let pred = query(heading.where(level: 1).before(here()))
      let ma-h2 = pred.len() == 0 or query(heading.where(level: 2).after(pred.last().location()))
        .any(h => h.location().page() <= strana)
      if h1-tu {
        none
      } else if ma-h2 {
        align(right)[#hydra(2, display: (_, it) => {
          let head = if it.numbering != none {
            numbering(it.numbering, ..counter(heading).at(it.location())) + " " + it.body
          } else { it.body }
          vpravo(head)
        })]
      } else {
        let h = pred.last()
        let head = if h.numbering != none {
          numbering(h.numbering, ..counter(heading).at(h.location())) + " " + h.body
        } else { h.body }
        align(right, vpravo(head))
      }
    } else {
      align(left)[#hydra(1, display: (_, it) => {
        let head = if it.numbering != none {
          // Číslo kapitoly z počítadla nadpisov (funguje aj pri kapitole
          // vysádzanej mimo poradia s nastaveným počítadlom).
          // V prílohe sa číslo vysádza písmenom (A. Slovník špióna).
          numbering(it.numbering, counter(heading).at(it.location()).first()).trim(".") + ". " + it.body
        } else { it.body }
        grid(columns: (auto, 1fr), column-gutter: 0.5em, align: horizon,
          align(left)[#head], ciara(rtl))
      })]
    }
  }
  set page(header: hlavicka)
  body
}

// ---------------------------------------------------------------------
// Piktogramy kreslené priamo (16 × 16, obrysové ako ikony bookly).
// ---------------------------------------------------------------------
#let _ikona(farba, cesty, sirka: 1.5em) = image(bytes(
  "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'>"
  + "<g fill='none' stroke='" + farba.to-hex() + "' stroke-width='1.4' stroke-linejoin='round' stroke-linecap='round'>"
  + cesty
  + "</g></svg>"), format: "svg", width: sirka)
#let _klapka(farba) = _ikona(farba,
  "<rect x='1.7' y='6.7' width='12.6' height='7.6' rx='1.2'/>"
  + "<path d='M1.6 5.3 L13.6 2.1 L14.2 4.2 L2.2 7.4 Z'/>"
  + "<path d='M5.1 4.4 L6.6 6.4 M9.0 3.3 L10.5 5.3'/>")
#let _kniha(farba) = _ikona(farba,
  "<path d='M8 4.2 C6.4 3.0 4.0 2.6 1.6 2.9 L1.6 12.9 C4.0 12.6 6.4 13.0 8 14.2 Z'/>"
  + "<path d='M8 4.2 C9.6 3.0 12.0 2.6 14.4 2.9 L14.4 12.9 C12.0 12.6 9.6 13.0 8 14.2'/>"
  + "<path d='M3.6 5.6 C4.7 5.5 5.7 5.7 6.4 6.1 M3.6 8.1 C4.7 8.0 5.7 8.2 6.4 8.6'/>")
#let _lupa(farba, sirka: 1.5em) = _ikona(farba,
  "<circle cx='6.6' cy='6.6' r='4.6'/>"
  + "<path d='M10.0 10.0 L14.3 14.3'/>"
  + "<path d='M4.3 5.2 C4.8 4.3 5.6 3.8 6.6 3.8'/>", sirka: sirka)
// Zakladač spisu (spis operácie, stav spisu)
#let _spis(farba, sirka: 1.5em) = _ikona(farba,
  "<path d='M1.6 4.0 L1.6 13.4 L14.4 13.4 L14.4 5.4 L7.6 5.4 L6.2 3.4 L2.2 3.4 Z'/>"
  + "<path d='M1.6 7.0 L14.4 7.0'/>"
  + "<path d='M4.2 9.6 L9.6 9.6 M4.2 11.3 L7.8 11.3'/>", sirka: sirka)
// Ozubené koliesko (karta prístroja)
#let _pristroj(farba, sirka: 1.5em) = _ikona(farba,
  "<circle cx='8' cy='8' r='2.4'/>"
  + "<path d='M8 1.6 L8 3.6 M8 12.4 L8 14.4 M1.6 8 L3.6 8 M12.4 8 L14.4 8 M3.5 3.5 L4.9 4.9 M11.1 11.1 L12.5 12.5 M3.5 12.5 L4.9 11.1 M11.1 4.9 L12.5 3.5'/>"
  + "<circle cx='8' cy='8' r='4.6'/>", sirka: sirka)
// Postava (karta agenta, karta osobnosti)
#let _postava(farba, sirka: 1.5em) = _ikona(farba,
  "<circle cx='8' cy='5.2' r='2.8'/>"
  + "<path d='M2.4 14.4 C2.8 10.8 5.0 9.2 8 9.2 C11.0 9.2 13.2 10.8 13.6 14.4'/>", sirka: sirka)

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
// vkladáme tučne do prvého riadka obsahu. Rámček sa nedelí cez stranu
// (kontrola Časti I), preto doň patria len krátke texty, zhruba do pol strany.
// ---------------------------------------------------------------------
#let ikonovy-box(nazov, icon: "info", color: rgb(29, 144, 208)) = body => block(breakable: false, width: 100%, custom-box(icon: icon, color: color)[
  #block(below: 0.6em, sticky: true, text(weight: "bold", fill: color.darken(20%), nazov))
  #bez-prvej-zarazky(body)
])

// Zaujímavosť, ktorá spestrí výklad
#let vedeli-ste = ikonovy-box("Vedeli ste, že…?")

// Kam sa dá ísť pozrieť -- múzeá špionáže, Bletchley Park, Glienický
// most, budovy a miesta udalostí
#let na-cestach = ikonovy-box("Na cestách", icon: "tip", color: rgb(0, 166, 81))

// Rozšírená predstava, ktorá nie je pravdivá, a ako to bolo naozaj
#let mytus = ikonovy-box("Mýtus a skutočnosť", icon: "alert", color: orange)

// Ako fungoval prístroj, šifra alebo postup -- ploštica, Enigma, mŕtva
// schránka -- krok za krokom, s číslami a schémou
#let ako-to-fungovalo = ikonovy-box("Ako to fungovalo?", icon: "tip", color: rgb("#4F6D7A"))
// To isté pre techniku, ktorá sa používa dodnes
#let ako-to-funguje = ikonovy-box("Ako to funguje?", icon: "tip", color: rgb("#4F6D7A"))

// Odkiaľ to vieme -- odtajnené dokumenty, archívy, výpovede prebehlíkov,
// súdne spisy, rozbor fotografií
#let ako-to-vieme = ikonovy-box("Ako to vieme?", icon: "report", color: eastern)

// Výzva pre čitateľa: tu sú stopy, čo by ste usúdili vy? Odpoveď
// prichádza v ďalšom texte, najneskôr do jednej až dvoch strán.
// Vzhľad question-box z bookly. Nie v každej kapitole.
#let co-by-ste-usudili = ikonovy-box("Čo by ste usúdili vy?", icon: "question", color: purple)

// Krátka hádanka (rovnaký vzhľad, iný nadpis)
#let hadanka = ikonovy-box("Hádanka", icon: "question", color: purple)

// ---------------------------------------------------------------------
// Vyskúšajte si -- skutočná šifra alebo úloha na rozlúštenie. Úlohy sa
// číslujú v rámci kapitoly (2.1, 2.2) a riešenia sa samy zozbierajú do
// prílohy #riesenia-uloh. Odkazy na stranu idú oboma smermi.
//   #vyskusajte-si[Rozlúštite: SULVQH WDMQH][Posun o tri: PRÍSNE TAJNÉ.]
// ---------------------------------------------------------------------
#let _uloha = counter("vyskusajte-si")
#let vyskusajte-si(zadanie, riesenie) = {
  _uloha.step()
  context {
    let kap = counter(heading).get().at(0, default: 0)
    let n = _uloha.get().first()
    let id = str(kap) + "." + str(n)
    let lab = "riesenie-" + str(kap) + "-" + str(n)
    [#metadata((id: id, lab: lab, riesenie: riesenie))<uloha-zadanie>]
    let ciel = query(label(lab))
    block(breakable: false, width: 100%, custom-box(icon: "question", color: purple)[
      #block(below: 0.6em, sticky: true, text(weight: "bold", fill: purple.darken(20%))[Vyskúšajte si #id])
      #bez-prvej-zarazky(zadanie)
      #if ciel.len() > 0 {
        let loc = ciel.first().location()
        let strana = numbering(loc.page-numbering(), ..counter(page).at(loc))
        align(right, text(size: 0.85em, style: "italic", fill: purple.darken(20%),
          link(loc)[Riešenie je v prílohe na strane #strana.]))
      }
    ])
  }
}

#let riesenia-uloh = context {
  let p = states.colors.get().primary
  set par(first-line-indent: 0pt, justify: true)
  for m in query(<uloha-zadanie>) {
    let loc = m.location()
    let strana = numbering(loc.page-numbering(), ..counter(page).at(loc))
    [#block(above: 1.1em, below: 0em)[
      #text(weight: "bold", fill: p)[Vyskúšajte si #m.value.id]
      #text(size: 0.85em, fill: p)[#link(loc)[(zadanie na s.~#strana)]]
      #linebreak()
      #m.value.riesenie
    ]#label(m.value.lab)]
  }
}

// ---------------------------------------------------------------------
// Ukážky z prameňov (vlastný preklad voľne dostupného originálu).
//   #z-pramena[Zimmermannov telegram (1917)][...]       -- dokument
//   #z-archivu[CIA, hlásenie z 8. mája 1952][...]       -- odtajnený spis
//   #slovami-svedka[Oleg Gordijevskij, spomienky][...]  -- aktér, svedok
// ---------------------------------------------------------------------
#let _ukazka(nadpis, zdroj, body) = block(breakable: false, width: 100%, custom-box(icon: "report", color: eastern)[
  #block(below: 0.6em, sticky: true, text(weight: "bold", fill: eastern.darken(20%), nadpis))
  #bez-prvej-zarazky(emph(body))
  #align(right, text(size: 0.9em)[-- #zdroj])
])
#let z-pramena(zdroj, body) = _ukazka("Z prameňa", zdroj, body)
#let z-archivu(zdroj, body) = _ukazka("Z odtajneného spisu", zdroj, body)
#let slovami-svedka(zdroj, body) = _ukazka("Slovami svedka", zdroj, body)

// ---------------------------------------------------------------------
// Začiernený text -- len tam, kde je začiernený aj originál
// odtajneného dokumentu. Dĺžka pruhu sa zadá ako približný počet
// skrytých znakov.
//   #z-archivu[...][Agent #zaciernene(14) odovzdal ...]
// ---------------------------------------------------------------------
#let zaciernene(znakov) = box(
  fill: black,
  width: znakov * 0.5em,
  height: 0.85em,
  baseline: 0.12em,
)

// ---------------------------------------------------------------------
// Film a skutočnosť, Kniha a skutočnosť -- čo z filmov a románov
// zodpovedá skutočnosti a čo nie. V jednej kapitole ich môže byť viac.
//   #film-box("Most špiónov (2015)")[...]
//   #kniha-box("Frederick Forsyth: Deň Šakala (1971)")[...]
// ---------------------------------------------------------------------
#let farba-filmu = rgb("#A23B72")      // slivkovo-purpurová -- film
#let farba-knihy = rgb("#2C3E73")      // atramentová modrá -- román
#let _fikcia-box(ikona, farba, nadpis, body) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.75em,
  align: top + left,
  [#v(0.5em)#ikona],
  block(
    stroke: (left: 1.25pt + farba),
    fill: farba.lighten(90%),
    inset: 1em,
    width: 100%,
    breakable: true,
  )[
    #block(below: 0.6em, sticky: true, text(weight: "bold", fill: farba.darken(15%), nadpis))
    #bez-prvej-zarazky(body)
  ],
)
#let film-box(film, body) = _fikcia-box(_klapka(farba-filmu), farba-filmu, [Film a skutočnosť: #film], body)
#let kniha-box(kniha, body) = _fikcia-box(_kniha(farba-knihy), farba-knihy, [Kniha a skutočnosť: #kniha], body)

// Skutočný zlom (zásadná udalosť, ktorá zmenila pravidlá hry)
// -- používať výnimočne
#let dolezite-box = ikonovy-box("Dôležité", icon: "stop", color: rgb("#E05252"))

// =====================================================================
//  SLOVNÍK ŠPIÓNA -- heslá sa zbierajú samy z rámčekov s pojmom
//  a z neviditeľných značiek #do-slovnika; na konci knihy ich
//  #slovnik-spiona vypíše v slovenskej abecede aj so stranou, kde sú
//  vysvetlené. Pri opakovanom hesle platí prvý výskyt.
//   #pojem-box("mŕtva schránka")[Dlhé vysvetlenie v texte.]
//   #pojem-box("legenda", slovnik: [Krátka verzia do slovníka.])[...]
//   #pojem-box("rozviedka", slovnik: none)[...]   -- do slovníka nejde
//   #do-slovnika("krtko")[agent, ktorý roky pracuje vo vnútri ...]
// =====================================================================
#let do-slovnika(heslo, vysvetlenie) = [#metadata((heslo: heslo, text: vysvetlenie))<slovnik-heslo>]

// Pojem -- vysvetlenie dôležitého pojmu (nečíslované).
#let pojem-box(nazov, body, slovnik: auto) = {
  if slovnik != none { do-slovnika(nazov, if slovnik == auto { body } else { slovnik }) }
  ram(title: "Pojem: " + nazov, color: farba-pojmu)[#body]
}

// Kľúč na triedenie podľa slovenskej abecedy: č, ch, š, ž sú samostatné
// písmená, ostatné písmená s diakritikou sa radia ako základné
// (á ako a, ô ako o); pri zhode rozhodne pôvodný zápis.
#let _poradie = "a b c č d e f g h ch i j k l m n o p q r s š t u v w x y z ž".split(" ")
#let _zaklad = (
  "á": "a", "ä": "a", "ď": "d", "é": "e", "ě": "e", "í": "i", "ĺ": "l", "ľ": "l",
  "ň": "n", "ó": "o", "ô": "o", "ö": "o", "ŕ": "r", "ť": "t", "ú": "u", "ü": "u", "ý": "y",
)
#let _kluc-sk(slovo) = {
  let z = lower(slovo).clusters()
  let o = slovo.clusters()
  let out = ""
  let i = 0
  while i < z.len() {
    let c = z.at(i)
    // „ch“ je samostatné písmeno, nie však v skratke (GCHQ)
    if c == "c" and i + 1 < z.len() and z.at(i + 1) == "h" and not (o.at(i) == "C" and o.at(i + 1) == "H") { c = "ch"; i += 1 }
    let c = _zaklad.at(c, default: c)
    let k = _poradie.position(x => x == c)
    out += if k == none { "99" } else if k < 10 { "0" + str(k) } else { str(k) }
    i += 1
  }
  out + "|" + lower(slovo)
}

#let slovnik-spiona = context {
  let p = states.colors.get().primary
  let videne = ()
  let hesla = ()
  for m in query(<slovnik-heslo>) {
    let h = lower(m.value.heslo)
    if h not in videne { videne.push(h); hesla.push(m) }
  }
  hesla = hesla.sorted(key: m => _kluc-sk(m.value.heslo))
  set par(first-line-indent: 0pt, justify: true, hanging-indent: 1em)
  for m in hesla {
    let loc = m.location()
    let strana = numbering(loc.page-numbering(), ..counter(page).at(loc))
    block(above: 0.9em, below: 0em)[
      #text(weight: "bold", fill: p.darken(10%), m.value.heslo) -- #m.value.text
      #text(size: 0.85em, fill: p)[#link(loc)[(s.~#strana)]]
    ]
  }
}

// Krátky portrét vedľajšej postavy: #osobnost("Lev Termen (1896 – 1993)")[...]
// Rámček sa nedelí (inak doň môže vbehnúť plávajúci obrázok); patrí doň do pol strany textu.
#let osobnost(meno, body) = block(breakable: false, width: 100%, ram(title: "Osobnosť: " + meno, color: farba-osobnosti)[#body])

// Otázka na zamyslenie (bez číslovania a bez odpovedí v prílohe)
#let na-zamyslenie(body) = block(breakable: false, width: 100%, ram(title: "Na zamyslenie", color: farba-zamyslenia, body))

// Čo sa v tom istom čase dialo u nás (Uhorsko, Československo,
// Slovensko) -- patrí skôr do bežného textu, rámček len výnimočne
#let medzitym(body) = context block(breakable: false, width: 100%, ram(title: "Medzitým u nás", color: states.colors.get().primary)[#body])

// Zhrnutie kapitoly
// Zhrnutie sa nedelí cez stranu, aby sa čítalo naraz.
#let zhrnutie(body) = block(breakable: false, width: 100%, ram(title: "Zhrnutie", color: farba-zhrnutia, body))

// ---------------------------------------------------------------------
// Odkaz na video (oficiálne videá služieb a múzeí, dobové zábery).
// V PDF (a neskôr v EPUB) sa naň dá kliknúť; v tlačenej knihe ho
// otvorí QR kód vpravo, pod popisom je aj adresa.
// Len výnimočne a len na stabilné zdroje (CIA, NSA, FBI, NARA, OSN, IWM).
//   #video("https://...")[Henry Cabot Lodge ukazuje erb v OSN (1960)]
// ---------------------------------------------------------------------
#let _play(farba) = image(bytes(
  "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'>"
  + "<circle cx='8' cy='8' r='6.6' fill='none' stroke='" + farba.to-hex() + "' stroke-width='1.4'/>"
  + "<path d='M6.4 5.1 L11.2 8 L6.4 10.9 Z' fill='" + farba.to-hex() + "'/>"
  + "</svg>"), format: "svg", width: 1.5em)
#let video(url, popis) = context {
  let p = states.colors.get().primary
  block(breakable: false, width: 100%, above: 1.1em, below: 1.1em, grid(
    columns: (auto, 1fr, auto),
    column-gutter: 0.75em,
    align: (horizon + left, horizon + left, horizon + right),
    link(url, _play(p)),
    {
      set par(first-line-indent: 0pt, justify: false)
      text(size: 0.9em)[#text(weight: "bold", fill: p)[Video:] #link(url, popis)]
      linebreak()
      text(size: 0.72em, fill: p.lighten(35%), font: "DejaVu Sans Mono", url)
    },
    link(url, qrcode(url, width: 1.7cm)),
  ))
}

// ---------------------------------------------------------------------
// Mapy -- samostatný druh obrázka s vlastným číslovaním (Mapa 3.1)
// a vlastným zoznamom na konci knihy. Kreslia sa skriptami v
// nastroje/ (Natural Earth, voľné dielo).
//   #mapa(image("../obrazky/ch27/27-01-mapa-u2.svg"),
//         [Let U-2 1. mája 1960]) <map:u2>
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
// z bookly so slovenským označením „Obrázok“. Hodí sa na porovnania:
// prístroj a jeho schéma, letecká snímka a mapa, pred a po.
#let obrazky-vedla = subfigure.with(
  supplement: [Obrázok],
  show-sub: it => {
    set figure.caption(position: bottom)
    show figure.caption: set text(size: 0.9em)
    it
  },
)

#let zoznam-map = {
  set par(first-line-indent: 0pt)
  outline(title: [Zoznam máp], target: figure.where(kind: "mapa"))
}

// ---------------------------------------------------------------------
// Číslovanie máp v tvare <kapitola>.<poradie> + reset na
// začiatku každej kapitoly. Používa sa ako `#show: cislovanie-styl`.
// ---------------------------------------------------------------------
#let cislovanie-styl(body) = {
  let cislo = n => numbering("1.1", counter(heading).get().first(), n)
  show figure.where(kind: "mapa"): set figure(numbering: cislo)
  show heading.where(level: 1): it => {
    counter(figure.where(kind: "mapa")).update(0)
    _uloha.update(0)
    it
  }
  body
}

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
  // Skratka strany (s. 251, S. 32) sa nesmie oddeliť od čísla.
  show regex("\\b[sS]\\. \\d"): it => it.text.replace(" ", "\u{00A0}")
  // Rozsah rokov (1971 – 1972, aj 1953~–~1955) sa nesmie rozdeliť na konci
  // riadka. Za pomlčkou nestačí nezlomiteľná medzera (pomlčka dovoľuje
  // zlom za sebou), preto sa za ňu vkladá aj Word Joiner (U+2060).
  show regex("\\d[ \u{00A0}]–[ \u{00A0}]\\d"): it => {
    let t = it.text.clusters()
    t.first() + "\u{00A0}–\u{2060}\u{00A0}" + t.last()
  }
  // Označenie licencie (CC BY-SA 4.0) sa nesmie rozdeliť na konci riadka.
  show regex("CC[ \u{00A0}]BY(-NC)?(-ND)?(-SA)?[ \u{00A0}]\d\.\d"): it => box(it)
  // Delenie slov: pri niekoľkých slovách delí Typst slovo nesprávne
  // (cez predponu alebo v cudzom mene). Tie sa delia len na vyznačených
  // miestach (mäkký spojovník), cudzie mená sa nedelia vôbec.
  // Zoznam sa dopĺňa pri kontrole sadzby.
  let delenie = (
    "najpresvedčivejšie": "naj-pre-svedči-vej-šie",
    "Nepotrebuje": "Ne-po-tre-bu-je", "nepotrebuje": "ne-po-tre-bu-je",
    "nevysvetlené": "ne-vy-svet-le-né", "nevysvetlených": "ne-vy-svet-le-ných",
    "samovraždu": "samo-vraž-du", "samovražda": "samo-vraž-da", "samovraždy": "samo-vraž-dy",
    "neposlušnosti": "ne-po-sluš-nos-ti", "zaostávať": "za-o-stá-vať",
    "prostriedok": "pro-strie-dok", "nezakrýva": "ne-za-krý-va",
    "precestoval": "pre-ces-to-val", "odcestoval": "od-ces-to-val", "pricestoval": "pri-ces-to-val",
    "prelistovať": "pre-lis-to-vať", "pozostalých": "po-zo-sta-lých", "pozostalí": "po-zo-sta-lí",
    "roztiahnutými": "roz-tiah-nu-tý-mi", "roztiahnutý": "roz-tiah-nu-tý", "roztiahnuté": "roz-tiah-nu-té",
    // kontrola Časti VI
    "nedostatok": "ne-do-sta-tok", "nedostatku": "ne-do-stat-ku", "nepotrebujú": "ne-po-tre-bu-jú",
    "programu": "pro-gra-mu", "dvestotridsaťtisíc": "dve-sto-tridsať-ti-síc", "dvestodeväťdesiatosem": "dve-sto-de-väť-de-siat-osem",
    // kontrola Časti V
    "stoštyroch": "sto-šty-roch", "neprezradila": "ne-pre-zra-di-la", "prekvapenie": "pre-kva-pe-nie",
    "nepostrehnuteľne": "ne-po-streh-nu-teľ-ne", "vysokoškolského": "vy-so-ko-škol-ské-ho", "psychotroniky": "psy-cho-tro-ni-ky",
    // kontrola Časti III
    "pozostatky": "po-zo-stat-ky", "pozostatkov": "po-zo-stat-kov",
    "neprezrádzali": "ne-pre-zrá-dza-li", "neprezrádza": "ne-pre-zrá-dza",
    // kontrola Časti II
    "východonemecké": "vý-cho-do-ne-mec-ké", "východonemeckou": "vý-cho-do-ne-mec-kou", "východonemeckej": "vý-cho-do-ne-mec-kej", "východonemecký": "vý-cho-do-ne-mec-ký",
    "newyorskom": "new-yor-skom", "newyorského": "new-yor-ské-ho", "newyorskej": "new-yor-skej",
    "Petrohrade": "Pe-tro-hra-de", "Petrohrad": "Pe-tro-hrad", "Petrohradu": "Pe-tro-hra-du",
    "najúčinnejším": "naj-účin-nej-ším", "najúčinnejší": "naj-účin-nej-ší",
    // kontrola Časti I
    ..("ý", "á", "é", "ého", "ej", "om", "ú", "ých", "ým", "ými", "ému").map(k => (
      ("takzvan" + k, "tak-zva-n" + k),
      ("podvrhnut" + k, "pod-vrh-nu-t" + k),
      ("dvojit" + k, "dvo-ji-t" + k),
    )).flatten().chunks(2).to-dict(),
  )
  show regex("\\b(" + delenie.keys().join("|") + ")\\b"): it => text(hyphenate: false,
    delenie.at(it.text).replace("-", "\u{00AD}"))
  show regex("\\b(Dahl|WannaCry|Slovensk|Berlín|Berezovsk|Fínsk|Honolul|Mendez|Chambers|Sheardown|Mabhúh|Herrmann|Schatz|Anders|Anschlag|Poeteray|Jelínk|Haarlem|Dagron|Goldberg|Hernández|Rimington|Montesov|Stonehous|Krasnolužsk|Solženicyn|Ogorodnik|Tolkačov|Petersonov|Hathaway|Kudrinsk|Semionov|Jakeš|Walsingham|Gordijevsk|Penkovsk|Philby|Bletchley|Phelipp|Gilbert|Robbie|Babington|Throckmorton|Rossignol|Bazeries|Kerckhoffs|Harriman|Averell|Weizmann|OpenStreetMap|Bezjian|Lipset|Termen|Theremin|Selectric|Pinkerton|Warne|Račkovsk|Malinovsk|Bernstorff|Thomson|Masaryk|Frederick|Philadelph|Montgomer|Schulmeister|Tallmadge|Woodhull|Townsend|Zimmermann|Ridley|Cholmondeley|Hocumi|Macintyre|Molièr|Kroger|Häyhän|Goldfus|Lonsdal|Molod|William|Abrahamovi|Ludwigsburg|Stasimuse|Bohumil|Margol|Koecherov|Associated|Washington|Vertefeuil|Cumberbatch|Gordijevsk|Penkovsk|Hanssen|Foxstone|Tolkačov|Jurčenk|Chisholm|Benedict|Eichmann|Wisliceny|Bouchikhi|Lillehammer|Hamšarí|Zuajtir|Salámeh|Garibaldi|Aharoni|Stangneth|Gladnikoff|Roschmann|Hausner|Mengele|Jeruzal|Bratislav|Mníchov|Guinness|Dulcev|Rosari|Semionov|Stierlitz|Andropov|Naddžár|Adván|Násir|Fradkov|Fleming|Homer|Blunt|Fisher|Thatcher|Mahmúd|Klement|Ashenden|Rockefeller|Forester|Cornwell|Clanmorris|Wormold|Oracabessa|Mackenzie|Stephenson|Wünsdorf|Checkpoint|Glienick|Koecher|Teufelsberg|Cairncross|Burgess|Maclean|Golicyn|Modržinsk|Kronberg|Lincolnshire|Lockheed|Skripaľ|Brd|Cheltenham|Newsham|Snowden|Poitras|Greenwald|Waihopai|Menwith|Morwenstow|WorldNet|Athar|Abbottábád|Afrídí|Balav|Kuvajt|Mihdhár|Hazmí|Scheuer|Berntsen|Moussaoui|Zavahr|Chastain|Džalálábád|Mattis|Zheng|Equifax|Malmstrom|Billings|Lipavsk|Ťiang|Chaj-nan|Genetrix|Mansúr|Ruser|Brejz|Giertych|Wrzosek|EncroChat|Strava|Chášukdž|Abdulazíz|Brest|Ulasen|Langner|Stuxnet|Natanz|Sandworm|Viasat|Enercon|Hutchins|Prykarpat|Anthropic|Bellingcat|Higgins|Grozev|Rubio|Gidney|LAMEHUG|Tódov|Šimečk|Intercept|Foundation|VirusBlokAd|Krasnoarmijsk|Pervomajsk|Navaľn|Tiergarten|Stuartov|Ľudovít|Charles|Napole|Churchill|Montagu|Smolianoff|Christopher|Plewman|Gabčík|Rochefort|Winston|Bartolomej|Göttingen|Zygalsk|Nemc)\\w*"): it => text(hyphenate: false, it.text)
  // Viacdielne miestne názvy so spojovníkom sa nedelia.
  show regex("Pas-de-Calais|Redl-Zipfe|Wu-tai|Fu-čou|Curie-Skłodowsk\\w*"): it => box(it.text)
  // Sun-c' sa nesmie rozdeliť na spojovníku.
  show regex("Sun-c\\b"): it => box(it.text)
  body
}

// =====================================================================
//  ČASOVÁ OS -- „Kde sme v čase“
//  Pásik pod nadpisom kapitoly: obdobia dejín spravodajstva rovnako
//  široké (nie v pomere), zvýrazní sa to, o čom je kapitola. Kapitoly
//  z V. časti (remeslo) môžu zvýrazniť viac období naraz.
//  Nie v každej kapitole -- len tam, kde orientácia v čase pomôže.
//    #casova-os("studená vojna")
//    #casova-os(("svetové vojny", "studená vojna"))
// =====================================================================
#let _obdobia = (
  // (názov, začiatok -- ako sa vypíše)
  ("starovek", "3000 pred n. l."),
  ("stredovek a renesancia", "500"),
  ("vek revolúcií", "1775"),
  ("svetové vojny", "1914"),
  ("studená vojna", "1945"),
  ("digitálny vek", "1991"),
)

#let casova-os(zvyraznit) = context {
  let p = states.colors.get().primary
  let zv = if type(zvyraznit) == str { (zvyraznit,) } else { zvyraznit }
  let n = _obdobia.len()
  block(breakable: false, width: 100%, above: 1.2em, below: 1.6em, {
    set par(first-line-indent: 0pt, justify: false)
    grid(
      columns: (1fr, auto),
      text(size: 7.5pt, weight: "bold", fill: p.darken(30%), tracking: 0.06em, upper[Kde sme v čase]),
      text(size: 7pt, style: "italic", fill: p.darken(30%))[obdobia dejín spravodajstva],
    )
    v(-0.5em)
    grid(
      columns: (1fr,) * n,
      column-gutter: 1.5pt,
      row-gutter: 2pt,
      ..(_obdobia.map(((nazov, od)) => {
        let ano = nazov in zv
        box(width: 100%, height: 15pt, fill: if ano { p } else { p.lighten(88%) },
          align(center + horizon, text(size: 7pt, weight: if ano { "bold" } else { "regular" },
            fill: if ano { white } else { p.darken(45%) }, hyphenate: false, nazov)))
      })),
      ..(_obdobia.map(((nazov, od)) => text(size: 7pt, fill: p.darken(35%), od))),
    )
  })
}

// =====================================================================
//  KARTY -- „občiansky preukaz“ hlavnej postavy kapitoly: operácie,
//  agenta, prístroja alebo osobnosti. Všetky údaje sú nepovinné,
//  vypíšu sa len zadané. Obrázok je napravo, nepovinný text na konci
//  pod údajmi. Používať len pre hlavné postavy kapitoly.
// =====================================================================
#let karta(meno, druh: "Karta", polia: (), obrazok: none, telo: none, ikona: none) = context {
  let p = states.colors.get().primary
  let polia = polia.filter(pole => pole.at(1) != none)
  let udaje = grid(
    columns: (auto, 1fr),
    column-gutter: 0.9em,
    row-gutter: 0.6em,
    ..polia.map(((nazov, hodnota)) => (
      text(size: 0.8em, weight: "bold", fill: p.darken(10%), nazov),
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
      {
        if ikona != none { box(baseline: 20%, ikona(p.lighten(70%), sirka: 1.1em)) + h(0.4em) }
        text(fill: p.lighten(70%), size: 0.68em, weight: "bold", tracking: 0.1em, upper(druh))
      },
    ))
    block(width: 100%, fill: p.lighten(94%), inset: (x: 1em, y: 0.9em), below: 0pt, {
      if obrazok == none { udaje } else {
        grid(columns: (1.1fr, 1fr), column-gutter: 1.2em, align: (top, horizon), udaje, obrazok)
      }
      if telo != none {
        v(0.4em)
        line(length: 100%, stroke: 0.4pt + p.lighten(50%))
        v(0.2em)
        set par(justify: true)
        text(size: 0.92em, telo)
      }
    })
  })
}
#let _telo(args) = if args.pos().len() > 0 { args.pos().first() } else { none }

// Spis operácie -- na začiatku kapitoly (po úvodnej scéne) zhrnie
// operáciu: krycí názov, kto ju viedol, kde, kedy, cieľ. Ako sa
// skončila, prezradí až text a #stav-spisu na konci. Nie v každej kapitole.
//   #spis-operacie([Operácia Mincemeat], sluzba: [...], kde: [...],
//     kedy: [...], ciel: [...], prostriedky: [...], odtajnene: [...])
#let spis-operacie(meno, sluzba: none, kde: none, kedy: none, ciel: none,
  prostriedky: none, odtajnene: none, obrazok: none, ..telo) = karta(
  meno, druh: "Spis operácie", ikona: _spis, obrazok: obrazok, telo: _telo(telo), polia: (
    ("Kto ju viedol", sluzba), ("Kde", kde), ("Kedy", kedy),
    ("Cieľ", ciel), ("Prostriedky", prostriedky), ("Odtajnené", odtajnene),
  ))

// Karta agenta -- hlavná postava kapitoly, ktorá pracovala v utajení
// (Redl, Philby, Penkovskij, Ames). Vedľajšie postavy majú #osobnost.
//   #karta-agenta([Kim Philby], skutocne-meno: [...], krycie-meno: [...],
//     zil: [...], sluzba: [...] alebo povolanie: [...], pracoval-pre: [...], motiv: [...],
//     ako-ho-odhalili: [...], koniec: [...])
#let karta-agenta(meno, skutocne-meno: none, krycie-meno: none, zil: none, sluzba: none,
  povolanie: none, pracoval-pre: none, motiv: none, ako-ho-odhalili: none, koniec: none, obrazok: none,
  zena: false, ..telo) = karta(
  meno, druh: "Karta agenta", ikona: _postava, obrazok: obrazok, telo: _telo(telo), polia: (
    ("Skutočné meno", skutocne-meno), ("Krycie meno", krycie-meno),
    (if zena { "Žila" } else { "Žil" }, zil),
    (if zena { "Oficiálne slúžila" } else { "Oficiálne slúžil" }, sluzba), ("Povolanie", povolanie),
    (if zena { "Pracovala pre" } else { "Pracoval pre" }, pracoval-pre), ("Motív", motiv),
    (if zena { "Ako ju odhalili" } else { "Ako ho odhalili" }, ako-ho-odhalili),
    (if zena { "Ako skončila" } else { "Ako skončil" }, koniec),
  ))

// Karta prístroja -- hlavný vynález kapitoly (erb s plošticou, Enigma,
// Minox, U-2). Obrázok je zvyčajne fotografia alebo schéma.
//   #karta-pristroja([Erb s plošticou], krajina: [...], autor: [...],
//     pouzivany: [...], rozmery: [...], napajanie: [...], dosah: [...],
//     odhalenie: [...])
#let karta-pristroja(meno, krajina: none, autor: none, pouzivany: none, rozmery: none,
  napajanie: none, dosah: none, odhalenie: none, obrazok: none, ..telo) = karta(
  meno, druh: "Karta prístroja", ikona: _pristroj, obrazok: obrazok, telo: _telo(telo), polia: (
    ("Krajina", krajina), ("Autor", autor), ("Používaný", pouzivany), ("Rozmery", rozmery),
    ("Napájanie", napajanie), ("Dosah", dosah), ("Ako ho odhalili", odhalenie),
  ))

// Karta osobnosti -- hlavná postava kapitoly, ktorá nebola agentom
// (Walsingham, Turing, Mendez). Vedľajšie postavy majú #osobnost.
#let karta-osobnosti(meno, zil: none, posobil: none, povolanie: none, uloha: none,
  diela: none, obrazok: none, zena: false, ..telo) = karta(
  meno, druh: "Karta osobnosti", ikona: _postava, obrazok: obrazok, telo: _telo(telo), polia: (
    (if zena { "Žila" } else { "Žil" }, zil),
    (if zena { "Pôsobila" } else { "Pôsobil" }, posobil), ("Povolanie", povolanie),
    ("Úloha v príbehu", uloha), ("Hlavné diela", diela),
  ))

// ---------------------------------------------------------------------
// Stav spisu -- na konci kapitoly o operácii alebo prípade: čo sa dnes
// vie a čo ostáva utajené. Prvý argument je krátke označenie:
// „odtajnené“, „čiastočne odtajnené“, „stále utajené“, „sporné“,
// „známe len zo svedectiev“. Nasleduje jedna-dve vety.
// Striedmo: len pri kapitolách o konkrétnej operácii či prípade, kde
// je otázka utajenia naozaj zaujímavá. Kniha nie je detektívka.
//   #stav-spisu[čiastočne odtajnené][CIA zverejnila ...]
// ---------------------------------------------------------------------
#let stav-spisu(stav, body) = context {
  let p = states.colors.get().primary
  block(breakable: false, width: 100%, above: 1.5em, below: 1.5em,
    stroke: (top: 0.8pt + p, bottom: 0.8pt + p), inset: (x: 0.3em, y: 0.85em), {
    set par(first-line-indent: 0pt, justify: true)
    grid(
      columns: (auto, 1fr),
      column-gutter: 0.9em,
      align: (top, top),
      _spis(p, sirka: 1.9em),
      {
        text(size: 0.72em, weight: "bold", tracking: 0.12em, fill: p, upper[Stav spisu])
        h(0.7em)
        box(stroke: 1.2pt + p, inset: (x: 0.6em, y: 0.28em), radius: 2pt,
          text(fill: p, weight: "bold", size: 0.85em, tracking: 0.04em, upper(stav)))
        v(0.45em)
        text(size: 0.95em, body)
      },
    )
  })
}

// =====================================================================
//  TABUĽKA v štýle knihy -- hlavička vo farbe palety, prvý stĺpec
//  jemne podfarbený. Vkladá sa do #figure(..., kind: table, caption: [...]).
//    #tabulka((auto, 1fr), ([Rok], [Udalosť]), [1945], [...], ...)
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
