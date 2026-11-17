#import "@preview/bookly:5.3.0": *
#import "sk-lokalizacia.typ": sk
#import "styl.typ": *

// ---- Farebná paleta (pečiatka „prísne tajné“ -- signálna červená) ----
// Pojem a zhrnutie sú naladené na paletu v styl.typ (farba-pojmu, farba-zhrnutia).
#let paleta = (
  primary: rgb("#A51F24"),    // nadpisy kapitol, banner, hlavičky tabuliek, časová os
  secondary: rgb("#F1D9D9"),  // striedavé riadky tabuliek
  boxeq: rgb("#FAF1F1"),      // pozadie zvýraznených blokov
  header: rgb("#5A1013"),     // živé záhlavie strán
)
// -----------------------------------------------------------------------

// Dátum aktualizácie na titulnej strane: mesiac a rok, keď sa PDF vygenerovalo.
#let mesiace-lokal = ("januári", "februári", "marci", "apríli", "máji", "júni",
  "júli", "auguste", "septembri", "októbri", "novembri", "decembri")
#let dnes = datetime.today()
#let aktualizacia = "Aktualizované v " + mesiace-lokal.at(dnes.month() - 1) + " " + str(dnes.year())

#show: bookly.with(
  title: [Prísne tajné],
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
      subtitle: [Dejiny špionáže, jej remesla a vynálezov],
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
#show: zoznamy-strany
#show: zahlavie-stran
#show heading.where(level: 1): set text(hyphenate: false)
// Šablóna bookly pridáva za každý vzorec medzeru; pri vzorcoch v texte
// by sa potom vysádzala medzera pred bodkou či čiarkou („a³ .“).
#show math.equation.where(block: false): it => box(it)
// -----------------------------------------------------------------------

// Verzia knihy: "osobna" (s chránenými fotografiami) alebo "web".
#nastav-verziu("osobna")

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
