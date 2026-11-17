#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *

// =====================================================================
//  DOČASNÁ KAPITOLA -- ukážka palety a všetkých prvkov sadzby.
//  Text je len na posúdenie vzhľadu, nie návrh kapitoly. Po napísaní
//  prvej skutočnej kapitoly sa súbor aj s riadkom v main.typ odstráni.
// =====================================================================

= Ukážka sadzby: ucho v erbe

#casova-os("studená vojna")

#uvodna-scena[
  Bolo leto 1945 a vojna v Európe sa práve skončila. Do rezidencie amerického veľvyslanca v Moskve prišla skupina sovietskych pionierov s darom: ručne vyrezávaným dreveným erbom Spojených štátov, orlom so štítom a zväzkom šípov. Veľvyslanec Averell Harriman bol dojatý a erb dal zavesiť vo svojej pracovni. Visel tam celé roky a prežil aj niekoľko jeho nástupcov. Nik netušil, že orol celý ten čas počúva.
]

Tento odsek ukazuje bežný text knihy so zarážkou a slovenským delením slov. Ploštica ukrytá v erbe nemala batériu, nemala drôty a sama od seba nevysielala nič. Preto ju dlho nenašla ani jedna z prehliadok, pri ktorých technici hľadali zdroj elektrického prúdu alebo signál vychádzajúci z miestnosti. Ožila až vtedy, keď na budovu zvonka namierili rádiový lúč -- a vtedy sa z nej stalo malé zrkadlo, ktoré odrážalo späť to, čo sa v pracovni hovorilo (obrázok~@fig:zlatoust).#footnote[Takto vyzerá poznámka pod čiarou.]

#karta-pristroja(
  [Erb s plošticou („Zlatoúst“)],
  krajina: [Sovietsky zväz],
  autor: [Lev Termen],
  pouzivany: [1945 – 1952],
  napajanie: [nijaké -- napájal ho rádiový lúč zvonka],
  odhalenie: [ukážkový text],
)[Ukážka karty prístroja. Údaje sú zatiaľ neoverené -- ide len o vzhľad.]

#minitoc

== Karty a spis

#spis-operacie(
  [Ukážková operácia],
  sluzba: [ukážková služba],
  kde: [ukážkové miesto],
  kedy: [ukážkový dátum],
  ciel: [ukážkový cieľ],
  prostriedky: [ukážkové prostriedky],
  odtajnene: [ukážkový rok],
)

#karta-agenta(
  [Ukážkový agent],
  skutocne-meno: [—],
  krycie-meno: [—],
  zil: [—],
  sluzba: [—],
  pracoval-pre: [—],
  motiv: [peniaze, ideológia, vydieranie alebo ego],
  ako-ho-odhalili: [—],
  koniec: [—],
)

#karta-osobnosti(
  [Ukážková osobnosť],
  zil: [—],
  posobil: [—],
  povolanie: [—],
  uloha: [—],
)

#z-archivu[ukážkový odtajnený dokument][
  Agent #zaciernene(12) sa stretol s dôstojníkom #zaciernene(18) v parku. Začiernený text sa používa len tam, kde je začiernený aj originál.
]

#stav-spisu[čiastočne odtajnené][Ukážka záveru kapitoly o operácii: čo sa dnes vie a čo ostáva utajené.]

#video("https://www.example.com")[Ukážka odkazu na video (adresa je zástupná)]

== Mapa

#mapa(
  placement: auto,
  image("../obrazky/ukazka/00-02-mapa-u2.svg", width: 100%),
  [Ukážka mapy: let lietadla U-2 Francisa Garyho Powersa 1. mája 1960. Plánovaná trasa je zjednodušená. Podklad: Natural Earth, voľné dielo],
) <map:u2>

#mapa(
  placement: auto,
  image("../obrazky/ukazka/00-03-plan-moskva.svg", width: 100%),
  [Ukážka plánu mesta: centrum Moskvy. V rezidencii Spaso House visel erb s plošticou. Podklad: © prispievatelia OpenStreetMap],
) <map:moskva>

== Rámčeky knihy

#figure(
  placement: auto,
  image("../obrazky/ukazka/00-01-zlatoust-schema.svg", width: 100%),
  caption: [Ako fungovala ploštica v erbe -- ukážka vlastnej schémy v SVG. Zjednodušené],
) <fig:zlatoust>

#ako-to-fungovalo[
  Za orlím zobákom bola dutina uzavretá tenkou membránou, v nej kovový valček s anténou. Keď v miestnosti niekto hovoril, membrána sa nepatrne chvela a menila tým vlastnosti dutiny. Lúč z vysielača mimo budovy sa od antény odrážal a jeho odraz niesol stopu tých chvení. Poslucháči ich potom v prijímači premenili späť na reč.
]

#vedeli-ste[
  Ukážka rámčeka so zaujímavosťou. Kratšia poznámka, ktorá spestrí výklad.
]

#ako-to-vieme[
  Ukážka rámčeka „Ako to vieme?“ -- v tejto knihe napríklad odtajnené dokumenty, archívy a výpovede prebehlíkov.
]

#co-by-ste-usudili[
  Ukážka výzvy pre čitateľa: tu sú stopy, čo by ste usúdili vy? Odpoveď príde v ďalšom texte.
]

#mytus[
  Ukážka rámčeka „Mýtus a skutočnosť“.
]

#na-cestach[
  Ukážka rámčeka „Na cestách“ -- múzeá a miesta, kde sa dá niečo z kapitoly vidieť na vlastné oči.
]

#film-box("ukážkový film")[
  Ukážka rámčeka „Film a skutočnosť“.
]

#kniha-box("ukážkový román")[
  Ukážka rámčeka „Kniha a skutočnosť“ -- čo zo špionážnych románov zodpovedá skutočnosti. V jednej kapitole ich môže byť aj viac.
]

#dolezite-box[
  Ukážka rámčeka „Dôležité“ -- len výnimočne.
]

#z-pramena[ukážkový prameň][
  Ukážka krátkeho citátu z prameňa.
]

#slovami-svedka[ukážkový svedok][
  Ukážka citátu aktéra alebo svedka, napríklad zo spomienok agenta.
]

#pojem-box("ploštica", slovnik: [skryté odpočúvacie zariadenie, ktoré zachytáva zvuk v miestnosti a prenáša ho poslucháčom.])[
  Ukážka rámčeka s pojmom. Farba je naladená na paletu. Pojem sa sám zapíše do Slovníka špióna na konci knihy.
]

#do-slovnika("dezinformácia")[zámerne nepravdivá informácia podstrčená protivníkovi, aby sa rozhodol zle.]
#do-slovnika("agent")[človek, ktorý pre službu tajne získava informácie; dôstojník služby, ktorý ho vedie, sa nazýva riadiaci dôstojník.]

#vyskusajte-si[
  Julius Caesar podľa Suetonia posúval každé písmeno o tri miesta v abecede. Rozlúštite: *SULVQH WDMQH*
][
  Každé písmeno posunieme o tri miesta späť (S → P, U → R, L → I…): *PRISNE TAJNE*, teda „prísne tajné“.
]

#osobnost("Lev Termen (1896 – 1993)")[
  Ukážka portrétu vedľajšej osobnosti.
]

#na-zamyslenie[
  Ukážka otázky na zamyslenie.
]

#medzitym[
  Ukážka rámčeka „Medzitým u nás“ -- vo farbe palety.
]

== Tabuľka

#figure(
  tabulka((auto, 1fr), ([Rok], [Udalosť]),
    [1945], [Pionieri darujú erb americkému veľvyslancovi],
    [1960], [Erb s plošticou ukážu svetu v OSN],
  ),
  kind: table,
  caption: [Ukážka tabuľky v štýle knihy],
)

#zhrnutie[
  - Ukážka zhrnutia kapitoly. Farba je rovnaká ako záhlavie strán.
  - Zhrnutie sa nedelí cez stranu.
]
