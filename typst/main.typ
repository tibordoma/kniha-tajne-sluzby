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
      cover: image("obrazky/obalka.jpg", width: 75%),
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

#show: front-matter

#include "kapitoly/predhovor.typ"

// Hlavná časť musí začínať na pravej (nepárnej) strane, aby kapitoly
// otvárané vpravo mali nepárne čísla strán.
#pagebreak(to: "even", weak: true)

#show: main-matter

#tableofcontents

#part[Tajomstvá starého sveta]
#include "kapitoly/ch01.typ"      // Kráľove oči a uši: vyzvedači staroveku
#include "kapitoly/ch02.typ"      // Tajné písmo: od vytetovanej hlavy po frekvenčnú analýzu
#include "kapitoly/ch03.typ"      // Šifra, ktorá stála hlavu: Walsingham a Mária Stuartovná
#include "kapitoly/ch04.typ"      // Čierne komory: keď štát čítal cudzie listy

#part[Vek telegrafu a revolúcií]
#include "kapitoly/ch05.typ"      // Neviditeľný atrament: Washingtonovi špióni a Napoleonov Schulmeister
#include "kapitoly/ch06.typ"      // Tajná polícia a súkromní detektívi
#include "kapitoly/ch07.typ"      // Plukovník Redl: špión, ktorý predal monarchiu
#include "kapitoly/ch08.typ"      // Veľká vojna: Miestnosť 40, Zimmermannov telegram, Mata Hari, Maugham

#part[Vojna mozgov]
#include "kapitoly/ch09.typ"      // Enigma: Poliaci, Bletchley Park a Turing
#include "kapitoly/ch10.typ"      // Umenie klamu: Mincemeat, Garbo, Fortitude, Bernhard
#include "kapitoly/ch11.typ"      // Dielne pána Q a ženy v teréne: SOE, OSS, Hallová, Noor Inayat Khanová
#include "kapitoly/ch12.typ"      // Československý odboj: A-54, Moravec, Traja králi, Anthropoid
#include "kapitoly/ch13.typ"      // Tichomorie: Sorge, Purpur, Pearl Harbor, Midway, navajskí radisti

#part[Studená vojna: ľudia a služby]
#include "kapitoly/ch14.typ"      // Atómoví špióni a Venona: Gouzenko, Fuchs, Gold, Hall, Rosenbergovci
#include "kapitoly/ch15.typ"      // Cambridgeská päťka: Philby, Maclean, Burgess, Blunt, Cairncross
#include "kapitoly/ch16.typ"      // Berlín: tunel (operácia Gold), Blake, múr, Glienický most
#include "kapitoly/ch17.typ"      // Ilegáli: Abel, Lonsdale a Krogerovci, Illegals Program 2010, Ankara 2024
#include "kapitoly/ch18.typ"      // Za železnou oponou: akcia Kameň, ŠtB, Koecher, Asanácia, Stasi, Wolf a Romeovia
#include "kapitoly/ch19.typ"      // Krtkovia: Penkovskij, Gordijevskij a Pimlico, Ames, Howard, Hanssen
#include "kapitoly/ch20.typ"      // Mossad: Eichmann, proces, Wisliceny na Slovensku, Mníchov, Boží hnev, Lillehammer
#include "kapitoly/ch21.typ"      // Špióni s perom: Mackenzie, Fleming, Dahl, Greene, le Carré, Forsyth

#part[Remeslo a technika]
#include "kapitoly/ch22.typ"      // Ako sa verbuje: Dejean, MICE, Walker, Montesová, Vassall, lastovičky, Stonehouse
#include "kapitoly/ch23.typ"      // Moskovské pravidlá: Petersonová, Trigon, Tolkačov, sledovanie, JIB, IV. správa SNB
#include "kapitoly/ch24.typ"      // Spojenie: Anschlagovci, číselné stanice, mikrobodky, mŕtve schránky, Jelínek
#include "kapitoly/ch25.typ"      // Masky a pasy: Argo, Mendezovci, Howard, Deň šakala, Dubaj 2010
#include "kapitoly/ch26.typ"      // Ucho v stene: ploštice, rezonátory a lúč na okne
#include "kapitoly/ch27.typ"      // Oči na oblohe: U-2, Powers, Corona, kubánska kríza, Javor
#include "kapitoly/ch28.typ"      // Pod hladinou: SOSUS, K-129 a Azorian, Ivy Bells, Nord Stream, baltské káble
#include "kapitoly/ch29.typ"      // Čudné projekty: MKUltra a Olson, Stargate, detektor lži, zvieratá, Hvaldimir, psychotronika
#include "kapitoly/ch30.typ"      // Jedy: Markov, Stašinskij, Litvinenko, Skripaľ a Sturgessová, Kim Čong-nam, Navaľnyj, Vrbětice

#part[Súčasnosť]
#include "kapitoly/ch31.typ"      // Únos do Hainburgu: ŠtB → SIS, Lexa, Kováč ml., Fegyveres, Remiáš, amnestie a ich zrušenie
#include "kapitoly/ch32.typ"      // Gorila, únos Trinh Xuan Thanha cez Bratislavu, Krasikov a vízum, Garbár, SIS 2016 – 2026
#include "kapitoly/ch33.typ"      // Veľké uši: Klein a miestnosť 641A, UKUSA a Päť očí, Echelon, Snowden, metadáta
#include "kapitoly/ch34.typ"      // Hon na bin Ládina: varovania pred 11. septembrom, Tora Bora, kuriér, Chóst, Abbottábád, Atta v Prahe
#include "kapitoly/ch35.typ"      // Nový protivník: Sü a GE Aviation, Larry Chin, sieť CIA v Číne, Aurora, 61398, OPM, Equifax, balón, tajfúny
#include "kapitoly/ch36.typ"      // Špión vo vrecku: Mansúr a Pegasus, zero-click, Projekt Pegasus, Maďarsko a Poľsko, poloha a Strava, EncroChat, Sky ECC, Anom
#include "kapitoly/ch37.typ"      // Kybernetické zbrane: Stuxnet a S7, Shamoon, Shadow Brokers a WannaCry, Sandworm, NotPetya, Viasat, Colonial Pipeline, kataster
#include "kapitoly/ch38.typ"      // Tajomstvá na očiach: Higgins a Bellingcat, FBIS, Buk a MH17, chronolokácia, Petrov a Boširov, sledovatelia Navaľného, Grozev
#include "kapitoly/ch39.typ"      // Ukrajina: vojna rozviedok – Burns a zverejnené varovania, Hostomeľ a 5. oddelenie FSB, Makijivka, Pavučina, sabotáže v Európe, Voice of Europe
#include "kapitoly/ch40.typ"      // Čo príde: deepfake (Arup, Zelenskyj, Rubio, KĽDR), Maven, LAMEHUG, GTG-1002, Big Sleep, Mission: Impossible, kvantový zlom, koniec legiend
#include "kapitoly/epilog.typ"    // Epilóg: Dvaja beduíni (nečíslovaný)

#show: appendix

= Slovník špióna
#slovnik-spiona

= Riešenia úloh
#riesenia-uloh

// Štýl iso-690-numeric vysádza „(prel..)“ a „…?.“ – opraví sa to tu.
#show bibliography: it => {
  // Adresy sa nedelia so spojovníkom (spojovník v URL by zavádzal).
  // Slovenské pravidlo opakuje spojovník na začiatku riadka – v adrese by
  // zavádzal, preto sa adresy sádzajú ako „anglický“ text bez delenia.
  show link: set text(hyphenate: false, lang: "en")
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

// Zoznamy máp, obrázkov a tabuliek patria aj do Obsahu.
#show outline: set heading(outlined: true)
#zoznam-map
#listoffigures
#listoftables
