// =====================================================================
//  Štýl pre EPUB (HTML výstup Typstu).
//  Tie isté mená a argumenty ako typst/styl.typ, ale výstupom sú
//  jednoduché HTML prvky s triedami, ktoré štýluje epub/epub.css.
//  Čiernobielo, bez farieb a ikon; rámček = čiara vľavo + tučný nadpis.
//  Kapitoly sa sem prepájajú v kópiách (epub/zostav.py), PDF sa nemení.
// =====================================================================

// Náhrada stavu šablóny bookly (kapitoly volajú states.colors.get().primary).
#let _cierna = rgb("#000000")
#import "states.typ"
#let farba-pojmu = _cierna
#let farba-zhrnutia = _cierna
#let farba-osobnosti = _cierna
#let farba-zamyslenia = _cierna
#let farba-filmu = _cierna
#let farba-knihy = _cierna

#let _el(tag, trieda, body) = html.elem(tag, attrs: (class: trieda), body)
#let _nadpis(text) = _el("p", "ramec-nadpis", text)

// V tlačenej knihe plávajúce rámčeky; v EPUB stoja na svojom mieste.
#let place(..args) = args.pos().last()
#let bez-prvej-zarazky(body) = body
// Mriežky (šifrové tabuľky, nomenklátor) HTML nepozná -- mimo obrázkov sa
// vykreslia ako obrázok; vnútri vykreslenej schémy ostávajú obyčajnou mriežkou.
#let _sirka = 453pt   // šírka textu v PDF: vykreslené schémy a mriežky majú rovnaké rozmery
#let grid(..args) = context {
  if target() == "html" { html.frame(block(width: _sirka, std.grid(..args))) } else { std.grid(..args) }
}
// align HTML zahodí aj s obsahom -- priprav.py v kópiách kapitol mení
// „#align(“ na „#epub-align(“: obsah sa ponechá (centrovaný).
#let epub-align(..args) = context {
  let obsah = args.pos().last()
  if target() == "html" {
    let kde = if args.pos().len() > 1 { args.pos().first() } else { left }
    if kde == center or kde == center + horizon { html.elem("div", attrs: (class: "stred"), obsah) } else { obsah }
  } else { std.align(..args) }
}
#let minitoc = none

// ---- Rámčeky --------------------------------------------------------
#let ram(title: none, color: none, body) = _el("div", "ramec", {
  if title != none { _nadpis(title) }
  body
})
#let ikonovy-box(nazov, icon: none, color: none) = body => ram(title: nazov, body)
#let vedeli-ste = ikonovy-box("Vedeli ste, že…?")
#let na-cestach = ikonovy-box("Na cestách")
#let mytus = ikonovy-box("Mýtus a skutočnosť")
#let ako-to-fungovalo = ikonovy-box("Ako to fungovalo?")
#let ako-to-funguje = ikonovy-box("Ako to funguje?")
#let ako-to-vieme = ikonovy-box("Ako to vieme?")
#let co-by-ste-usudili = ikonovy-box("Čo by ste usúdili vy?")
#let hadanka = ikonovy-box("Hádanka")
#let dolezite-box = ikonovy-box("Dôležité")
#let osobnost(meno, body) = ram(title: "Osobnosť: " + meno, body)
#let na-zamyslenie(body) = ram(title: "Na zamyslenie", body)
#let medzitym(body) = ram(title: "Medzitým u nás", body)
#let zhrnutie(body) = ram(title: "Zhrnutie", body)
#let film-box(film, body) = ram(title: [Film a skutočnosť: #film], body)
#let kniha-box(kniha, body) = ram(title: [Kniha a skutočnosť: #kniha], body)

#let _ukazka(nadpis, zdroj, body) = _el("div", "ramec ukazka", {
  _nadpis(nadpis)
  emph(body)
  _el("p", "zdroj", [— #zdroj])
})
#let z-pramena(zdroj, body) = _ukazka("Z prameňa", zdroj, body)
#let z-archivu(zdroj, body) = _ukazka("Z odtajneného spisu", zdroj, body)
#let slovami-svedka(zdroj, body) = _ukazka("Slovami svedka", zdroj, body)

#let zaciernene(znakov) = _el("span", "zaciernene", "█" * znakov)

#let uvodna-scena(body) = _el("div", "uvodna-scena", body)

#let stav-spisu(stav, body) = ram(title: [Stav spisu: #upper(stav)], body)

// ---- Slovník a pojmy ------------------------------------------------
#let do-slovnika(heslo, vysvetlenie) = [#metadata((heslo: heslo, text: vysvetlenie))<slovnik-heslo>]
#let pojem-box(nazov, body, slovnik: auto) = {
  if slovnik != none { do-slovnika(nazov, if slovnik == auto { body } else { slovnik }) }
  ram(title: "Pojem: " + nazov, body)
}

// ---- Úlohy: riešenie ako vyskakovacia poznámka na konci kapitoly -----
#let _uloha = counter("vyskusajte-si")
#let vyskusajte-si(zadanie, riesenie) = {
  _uloha.step()
  context {
    let kap = counter(heading).get().at(0, default: 0)
    let n = _uloha.get().first()
    let id = str(kap) + "." + str(n)
    let ident = "riesenie-" + str(kap) + "-" + str(n)
    [#metadata((id: id, ident: ident, kap: kap, riesenie: riesenie))<uloha-epub>]
    _el("div", "ramec uloha", {
      _nadpis[Vyskúšajte si #id]
      zadanie
      html.elem("p", attrs: (class: "riesenie-odkaz", id: "uloha-" + str(kap) + "-" + str(n)),
        html.elem("a", attrs: ("epub:type": "noteref", href: "#" + ident))[Riešenie])
    })
  }
}
// Riešenia úloh kapitoly kap -- volá sa na konci kapitoly.
#let riesenia-kapitoly(kap) = context {
  for m in query(<uloha-epub>).filter(m => m.value.kap == kap) {
    let v = m.value
    html.elem("aside", attrs: ("epub:type": "footnote", id: v.ident, class: "riesenie"), {
      html.elem("p", attrs: (class: "ramec-nadpis"))[Riešenie úlohy #v.id]
      v.riesenie
      html.elem("p", attrs: (class: "spat"),
        html.elem("a", attrs: (href: "#uloha-" + v.ident.slice("riesenie-".len())))[späť na úlohu])
    })
  }
}
#let riesenia-uloh = none

// ---- Karty ------------------------------------------------------------
#let karta(meno, druh: "Karta", polia: (), obrazok: none, telo: none, ikona: none) = _el("div", "ramec karta", {
  _nadpis[#druh: #meno]
  if obrazok != none { _el("div", "karta-obrazok", obrazok) }
  let polia = polia.filter(pole => pole.at(1) != none)
  html.elem("dl", {
    for (nazov, hodnota) in polia {
      html.elem("dt", nazov)
      html.elem("dd", hodnota)
    }
  })
  if telo != none { telo }
})
#let _telo(args) = if args.pos().len() > 0 { args.pos().first() } else { none }
#let spis-operacie(meno, sluzba: none, kde: none, kedy: none, ciel: none,
  prostriedky: none, odtajnene: none, obrazok: none, ..telo) = karta(
  meno, druh: "Spis operácie", obrazok: obrazok, telo: _telo(telo), polia: (
    ("Kto ju viedol", sluzba), ("Kde", kde), ("Kedy", kedy),
    ("Cieľ", ciel), ("Prostriedky", prostriedky), ("Odtajnené", odtajnene),
  ))
#let karta-agenta(meno, skutocne-meno: none, krycie-meno: none, zil: none, sluzba: none,
  povolanie: none, pracoval-pre: none, motiv: none, ako-ho-odhalili: none, koniec: none, obrazok: none,
  zena: false, ..telo) = karta(
  meno, druh: "Karta agenta", obrazok: obrazok, telo: _telo(telo), polia: (
    ("Skutočné meno", skutocne-meno), ("Krycie meno", krycie-meno),
    (if zena { "Žila" } else { "Žil" }, zil),
    (if zena { "Oficiálne slúžila" } else { "Oficiálne slúžil" }, sluzba), ("Povolanie", povolanie),
    (if zena { "Pracovala pre" } else { "Pracoval pre" }, pracoval-pre), ("Motív", motiv),
    (if zena { "Ako ju odhalili" } else { "Ako ho odhalili" }, ako-ho-odhalili),
    (if zena { "Ako skončila" } else { "Ako skončil" }, koniec),
  ))
#let karta-pristroja(meno, krajina: none, autor: none, pouzivany: none, rozmery: none,
  napajanie: none, dosah: none, odhalenie: none, obrazok: none, ..telo) = karta(
  meno, druh: "Karta prístroja", obrazok: obrazok, telo: _telo(telo), polia: (
    ("Krajina", krajina), ("Autor", autor), ("Používaný", pouzivany), ("Rozmery", rozmery),
    ("Napájanie", napajanie), ("Dosah", dosah), ("Ako ho odhalili", odhalenie),
  ))
#let karta-osobnosti(meno, zil: none, posobil: none, povolanie: none, uloha: none,
  diela: none, obrazok: none, zena: false, ..telo) = karta(
  meno, druh: "Karta osobnosti", obrazok: obrazok, telo: _telo(telo), polia: (
    (if zena { "Žila" } else { "Žil" }, zil),
    (if zena { "Pôsobila" } else { "Pôsobil" }, posobil), ("Povolanie", povolanie),
    ("Úloha v príbehu", uloha), ("Hlavné diela", diela),
  ))

// ---- Časová os: riadok s obdobiami, aktuálne tučne --------------------
#let _obdobia = (
  ("starovek", "3000 pred n. l."),
  ("stredovek a renesancia", "500"),
  ("vek revolúcií", "1775"),
  ("svetové vojny", "1914"),
  ("studená vojna", "1945"),
  ("digitálny vek", "1991"),
)
#let casova-os(zvyraznit) = {
  let zv = if type(zvyraznit) == str { (zvyraznit,) } else { zvyraznit }
  _el("p", "casova-os", {
    [Kde sme v čase: ]
    _obdobia.map(((nazov, od)) => if nazov in zv { strong(nazov) } else { nazov }).join([ · ])
  })
}

// ---- Tabuľka, video, mapa, obrázky vedľa seba --------------------------
#let tabulka(stlpce, hlavicka, ..bunky) = table(
  columns: stlpce.len(),
  table.header(..hlavicka),
  ..bunky,
)
#let video(url, popis) = _el("p", "video", [Video: #link(url, popis)])
#let mapa(obrazok, popis, ..args) = figure(
  obrazok, kind: "mapa", supplement: [Mapa], caption: popis,
  ..args.named().pairs().filter(((k, v)) => k != "placement").to-dict(),
)
#let obrazky-vedla(..args) = {
  let named = args.named()
  figure(
    { for f in args.pos() { f } },
    kind: image, supplement: [Obrázok],
    caption: named.at("caption", default: none),
  )
}

// Nečíslovaná kapitola (Predhovor, Epilóg) a popisy -- v EPUB stačí stav.
#let _nonum = state("epub-nonum", false)
#let chapter-nonum(body) = { _nonum.update(true); body }
#let popisy-sk(body) = body

// Slovník špióna: heslá zo všetkých kapitol, slovenská abeceda (ako v PDF).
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
    if c == "c" and i + 1 < z.len() and z.at(i + 1) == "h" and not (o.at(i) == "C" and o.at(i + 1) == "H") { c = "ch"; i += 1 }
    let c = _zaklad.at(c, default: c)
    let k = _poradie.position(x => x == c)
    out += if k == none { "99" } else if k < 10 { "0" + str(k) } else { str(k) }
    i += 1
  }
  out + "|" + lower(slovo)
}
#let slovnik-spiona = context {
  let videne = ()
  let hesla = ()
  for m in query(<slovnik-heslo>) {
    let h = lower(m.value.heslo)
    if h not in videne { videne.push(h); hesla.push(m) }
  }
  for m in hesla.sorted(key: m => _kluc-sk(m.value.heslo)) {
    html.elem("p", attrs: (class: "heslo"))[#strong(m.value.heslo) – #m.value.text]
  }
}
#let zoznam-map = none

// ---- Pravidlá pre celý dokument (volá epub/kniha.typ) -----------------
#let epub-pravidla(body) = {
    set text(lang: "sk", font: "Lato")
  set heading(numbering: "1.1")
  show figure.where(kind: image): set figure(supplement: [Obrázok])
  show figure.where(kind: table): set figure(supplement: [Tabuľka])
  set figure(numbering: n => numbering("1.1", counter(heading).get().first(), n))
  // Odkaz na obrázok, mapu, tabuľku: len číslo, text pred ním píše „obrázok~“.
  show ref: it => {
    let el = it.element
    if el != none and el.func() == figure {
      link(el.location(), numbering(el.numbering, ..el.counter.at(el.location())))
    } else { it }
  }
  // Obrázok, mapa, schéma: <figure> s popisom; schéma (nie obrázok) ako vykreslený rámec.
  show figure: it => {
    let telo = if it.kind == table { it.body } else if it.body.func() == image { it.body } else { html.frame(block(width: _sirka, it.body)) }
    let cislo = context it.counter.display(it.numbering)
    html.elem("figure", attrs: (class: "obr " + if type(it.kind) == str { it.kind } else { repr(it.kind) }), {
      telo
      if it.caption != none {
        html.elem("figcaption", [#strong[#it.supplement #cislo] #it.caption.body])
      }
    })
  }
  // Kapitola: „Kapitola N“ nad názvom; podkapitoly s číslom N.M.
  show heading.where(level: 1): it => context {
    if _nonum.get() {
      html.elem("h1", attrs: (class: "nonum"), html.elem("span", attrs: (class: "kap-nazov"), it.body))
    } else {
      html.elem("h1", attrs: (class: "kapitola"), {
        html.elem("span", attrs: (class: "kap-cislo"))[Kapitola #counter(heading).display("1")]
        html.elem("span", attrs: (class: "kap-nazov"), it.body)
      })
    }
  }
  show heading.where(level: 2): it => html.elem("h2", context {
    if _nonum.get() { it.body } else [#counter(heading).display("1.1") #it.body]
  })
  show heading.where(level: 3): it => html.elem("h3", it.body)
  body
}
