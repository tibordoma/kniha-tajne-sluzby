#import "@preview/bookly:5.3.0": *
#import "sk-lokalizacia.typ": sk
#import "styl.typ": *

// ---- Farebná paleta (pečiatka „prísne tajné“ -- karmín a grafit) -------
// NÁVRH, čaká na schválenie autorom (wiki/rozhodnutia.md).
#let paleta = (
  primary: rgb("#8E2A2F"),    // nadpisy kapitol, banner, hlavičky tabuliek, časová os
  secondary: rgb("#EEDDDD"),  // striedavé riadky tabuliek
  boxeq: rgb("#F8F2F2"),      // pozadie zvýraznených blokov
  header: rgb("#5E1F24"),     // živé záhlavie strán
)
// -----------------------------------------------------------------------

// Dátum aktualizácie na titulnej strane: mesiac a rok, keď sa PDF vygenerovalo.
#let mesiace-lokal = ("januári", "februári", "marci", "apríli", "máji", "júni",
  "júli", "auguste", "septembri", "októbri", "novembri", "decembri")
#let dnes = datetime.today()
#let aktualizacia = "Aktualizované v " + mesiace-lokal.at(dnes.month() - 1) + " " + str(dnes.year())

#show: bookly.with(
  title: [Tajné služby],                    // pracovný názov
  author: "Erik Kučera",
  theme: modern,
  lang: "sk",
  colors: paleta,
  fonts: (
    size: 11pt,
    body: "Lato",
    math: "Lete Sans Math",
  ),
  title-page: {
    set par(first-line-indent: 0pt, justify: false)
    set text(hyphenate: false)
    book-title-page(
      subtitle: [Príbehy, postupy a vynálezy, o ktorých sa nehovorí],  // pracovný podtitul
      series: "História · Technika · Súčasnosť",
      institution: "Osobná knižnica",
      edition: aktualizacia,
      version-usage: "Tento text je určený na osobné použitie.",
    )
  },
  config-options: (
    open-right: true,
    par-indent: true,
    part-numbering: "I",      // Časť I, II, III ...
  ),
)

// ---- Slovenčina a štýl -------------------------------------------------
// Bookly 5.3.0 slovenčinu nepozná: pri lang: "sk" prepne text na angličtinu
// a slová by sa delili podľa anglických pravidiel. Jazyk sa preto nastaví
// znova až tu -- platí pre celý text knihy (slovenské delenie slov).
#set text(lang: "sk")
#states.localization.update(sk)
#show: popisy-sk
#show: predlozky-sk
#show: cislovanie-styl
#show heading.where(level: 1): set text(hyphenate: false)
// Šablóna bookly pridáva za každý vzorec medzeru; pri vzorcoch v texte
// by sa potom vysádzala medzera pred bodkou či čiarkou („a³ .“).
#show math.equation.where(block: false): it => box(it)
// -----------------------------------------------------------------------

#show: front-matter

// #include "kapitoly/predhovor.typ"   // napíše sa, keď bude jasná štruktúra

// Hlavná časť musí začínať na pravej (nepárnej) strane, aby kapitoly
// otvárané vpravo mali nepárne čísla strán.
#pagebreak(to: "even", weak: true)

#show: main-matter

#tableofcontents

// Dočasná kapitola: ukážka farieb a všetkých prvkov sadzby.
// Po napísaní prvej skutočnej kapitoly sa odstráni.
#include "kapitoly/ukazka.typ"

#show: appendix

// Štýl iso-690-numeric vysádza „(prel..)“ a „…?.“ – opraví sa to tu.
#show bibliography: it => {
  show "..)": ".)"
  show "?.": "?"
  it
}
#bibliography(
  "literatura.bib",
  title: [Literatúra],
  full: true,                 // vypíše aj necitované položky
  style: "iso690-numeric-kniha.csl",
)

#zoznam-map
#listoffigures
#listoftables
