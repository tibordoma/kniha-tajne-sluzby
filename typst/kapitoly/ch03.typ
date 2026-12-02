#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *

// ---------------------------------------------------------------------
// Schéma: cesta listov Márie Stuartovnej v roku 1586 (kreslená v Typste)
// ---------------------------------------------------------------------
#let schema-cesta-listov = context {
  let p = states.colors.get().primary
  let uzol(nazov, popis, zvyrazni: false) = block(
    width: 100%,
    fill: if zvyrazni { p } else { p.lighten(92%) },
    stroke: (top: 2pt + p),
    radius: (bottom: 3pt),
    height: 4.1em,
    inset: (x: 5pt, y: 5pt),
    {
      set par(justify: false, first-line-indent: 0pt, leading: 0.45em)
      align(center, text(weight: "bold", size: 0.78em, fill: if zvyrazni { white } else { p.darken(30%) }, nazov))
      align(center, text(size: 0.66em, fill: if zvyrazni { white } else { black }, popis))
    },
  )
  let sipka(t) = align(center + horizon, text(fill: p, size: 1.1em, t))
  set par(first-line-indent: 0pt)
  grid(
    columns: (1fr, 0.7em, 1fr, 0.7em, 1fr, 0.7em, 1fr),
    column-gutter: 3pt,
    row-gutter: 6pt,
    align: horizon,
    // Walsingham dostáva len odpis: bočná vetva nad Phelippesom.
    [], [], [], [], uzol([Walsingham], [číta odpis v Londýne]), [], [],
    [], [], [], [], align(center, text(fill: p, size: 0.66em)[↑ odpis]), [], [],
    uzol([Babington], [a francúzsky vyslanec v Londýne]),
    sipka[→],
    uzol([Gifford], [kuriér, ktorému všetci veria]),
    sipka[→],
    uzol([Phelippes], [otvorí, rozlúšti, odpíše, znova zapečatí], zvyrazni: true),
    sipka[→],
    uzol([Gifford], [dostane originál späť zapečatený]),
    [], [], [], [], [], [], align(center, text(fill: p, size: 1.1em)[↓]),
    [], [],
    uzol([Mária], [v Chartley, verí, že nik nečíta]),
    sipka[←],
    uzol([sud piva], [krabička v zátke]),
    sipka[←],
    uzol([sládok], [z Burtonu, platia mu obe strany]),
  )
  v(0.3em)
  align(center, text(size: 0.72em, style: "italic", fill: p.darken(20%))[Máriine odpovede putovali presne opačnou cestou -- a tiež cez Phelippesov stôl.])
}

// ---------------------------------------------------------------------
// Malý nomenklátor pre úlohu Vyskúšajte si 3.1
// ---------------------------------------------------------------------
#let nomenklator-ukazka = context {
  let p = states.colors.get().primary
  let abc = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".clusters()
  let sif = "RXNKJGSBFQTAWVIUPDHOYMZCEL".clusters()
  let bunka(t, f, biele: false) = box(width: 100%, height: 1.2em, fill: f,
    align(center + horizon, text(size: 0.74em, fill: if biele { white } else { black }, weight: if biele { "bold" } else { "regular" }, t)))
  set par(first-line-indent: 0pt, justify: false)
  grid(
    columns: (auto,) + (1fr,) * 26,
    column-gutter: 1pt,
    row-gutter: 2pt,
    align: horizon,
    text(size: 0.68em)[písmeno#h(0.3em)], ..abc.map(c => bunka(c, p.lighten(90%))),
    text(size: 0.68em)[znak#h(0.3em)], ..sif.map(c => bunka(c, p, biele: true)),
  )
  v(0.4em)
  grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 8pt,
    row-gutter: 4pt,
    text(size: 0.8em)[*Ω* -- kráľovná], text(size: 0.8em)[*Σ* -- šiesti šľachtici], text(size: 0.8em)[*Φ* -- list],
    text(size: 0.8em)[*Ψ* -- pošlite], text(size: 0.8em)[*Δ, Λ* -- nuly (nič neznamenajú)], [],
  )
}

= Šifra, ktorá stála hlavu: Walsingham a Mária Stuartovná

#uvodna-scena[
  Každý týždeň v lete roku 1586 zastavil na nádvorí panského sídla Chartley v grófstve Staffordshire voz sládka z neďalekého Burtonu. Vykladal sudy piva pre domácnosť, ktorá tu žila pod prísnou strážou: pre škótsku kráľovnú Máriu Stuartovnú, jej sluhov a dvorné dámy a pre ich žalárnika, puritána sira Amiasa Pauleta. Jeden zo sudov bol však iný. V jeho zátke bola ukrytá malá vodotesná krabička a v nej zašifrované listy. Mária už osemnásť rokov nemala nijaký slobodný kontakt so svetom a teraz sa jej konečne otvorila cesta, cez ktorú mohla písať priateľom, vyslancom katolíckych kráľov aj mladému šľachticovi, ktorý sľuboval, že ju oslobodí. Odpovede sa vracali v prázdnych sudoch. Mária písala čoraz otvorenejšie. Netušila, že každý jej list predtým, ako odišiel z Chartley, starostlivo otvoril, rozlúštil a odpísal muž, ktorý býval len o niekoľko dverí ďalej, a že odpis putoval rovno do Londýna na stôl Francisa Walsinghama.
]

#figure(
  placement: auto,
  image("../obrazky/ch03/03-10-pivny-sud-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: na nádvorí v Chartley vyťahuje sluha z otvoru v sude puzdro s listami, z okna sa pozerá Mária Stuartovná a pri bráne stojí stráž. Ilustrácia vytvorená umelou inteligenciou],
) <fig:sud-ai>

Mária Stuartovná bola o pol roka neskôr mŕtva. Príbeh, ktorý ju priviedol na popravisko, je jedným z najznámejších v dejinách špionáže, pretože sa v ňom stretlo všetko, o čom sme doteraz hovorili: vyzvedači, ktorí predstierali, že slúžia inému pánovi, ako je ten, ktorému naozaj slúžili, správy ukryté v predmete, ktorý nikto nekontroloval, šifra, ktorej jej používatelia slepo verili, a lúštiteľ, ktorý ju prelomil počítaním písmen presne tak, ako to o sedemsto rokov skôr opísal al-Kindí v Bagdade. Pribudlo však aj niečo nové a znepokojivé: tajná služba, ktorá sprisahanie nielen odhalila, ale nechala ho dozrieť a v správnej chvíli mu trochu pomohla.

#mapa(
  image("../obrazky/ch03/03-01-mapa-anglicko-1586.svg", width: 62%),
  [Miesta Babingtonovho sprisahania v Anglicku v roku 1586. Podklad: Natural Earth, voľné dielo],
) <map:anglicko>

#minitoc

== Väznená kráľovná

Životopis Márie Stuartovnej by obstál ako román, keby mu čitatelia uverili. Kráľovnou Škótska sa stala ako šesťdňová, keď jej zomrel otec, vychovávala sa na francúzskom dvore a ako šestnásťročná bola nakrátko aj francúzskou kráľovnou. Po návrate do Škótska nevládla šťastne. Jej druhého manžela zavraždili a o tri mesiace neskôr sa vydala za grófa Bothwella, ktorý bol z vraždy podozrivý a ktorý ju pred svadbou uniesol. Či o vražde vedela, nie je jasné dodnes. Škótski šľachtici ju v roku 1567 prinútili vzdať sa trónu v prospech ročného syna Jakuba. O rok neskôr utiekla z väzenia a prešla hranicu do Anglicka, kde dúfala v pomoc anglickej kráľovnej Alžbety~I., sesternice svojho otca. Namiesto pomoci ju čakalo devätnásť rokov v rôznych hradoch a panských sídlach pod dozorom Alžbetiných ľudí.

Prečo ju Alžbeta držala a prečo ju zároveň tak dlho nechcela dať popraviť? Mária bola katolíčka a pravnučka anglického kráľa Henricha~VII. Pre katolíkov v Anglicku aj v celej Európe bola zákonnou dedičkou anglického trónu a v očiach mnohých dokonca jeho právoplatnou majiteľkou, pretože protestantku Alžbetu pokladali za nemanželskú dcéru Henricha~VIII. V roku 1570 pápež Pius~V. Alžbetu vyobcoval z cirkvi a zbavil jej poddaných povinnosti poslúchať ju. Od tej chvíle mohol každý horlivý katolík veriť, že odstránenie anglickej kráľovnej je zbožný čin. Väčšina anglických katolíkov zostala kráľovnej verná, no štát ich odvtedy pokladal za možných zradcov. Za neúčasť na anglikánskych bohoslužbách platili pokuty a kňazov vyškolených v cudzine popravovali ako velezradcov, ako jezuitu Edmunda Campiona v roku 1581. Strach a nedôvera rástli na oboch stranách. Mária vo väzení tak bola stredobodom, okolo ktorého sa sprisahania tvorili samy, ako kryštály okolo zrnka soli. Popraviť pomazanú kráľovnú však bolo niečo, pred čím Alžbeta cúvala: vytvorila by tým nebezpečný príklad, že aj panovníka možno súdiť ako obyčajného zločinca.

Alžbetini radcovia boli menej zdržanliví. V roku 1584 podpísali najprv kráľovnini radcovia a potom tisíce Angličanov po celej krajine takzvaný Zväz na ochranu kráľovnej a o rok neskôr z neho parlament urobil zákon: ak by sa niekto pokúsil kráľovnú zavraždiť v prospech niekoho, kto by po nej zdedil trón, mohol by byť popravený aj ten, v ktorého prospech sa sprisahanie robilo. Zákon mal adresu. Stačilo už len dokázať, že Mária o niektorom zo sprisahaní vedela a súhlasila s ním. A to bola úloha pre jedného muža.

== Muž, ktorý vedel čakať

#karta-osobnosti(
  [Sir Francis Walsingham],
  zil: [asi 1532 – 1590],
  posobil: [Cambridge, Padova, Paríž, Londýn],
  povolanie: [právnik, diplomat, hlavný tajomník kráľovnej],
  uloha: [riadil sieť informátorov a operáciu, ktorá usvedčila Máriu Stuartovnú],
  obrazok: image("../obrazky/ch03/03-02-walsingham.jpg", height: 5cm),
)[Walsingham chodil oblečený do čierneho a Alžbeta ho pre jeho tmavú pleť a vážnosť vraj nazývala svojím „Maurom“. Počas vlády katolíckej kráľovnej Márie~I. žil ako protestant v emigrácii v Taliansku a Švajčiarsku, kde sa naučil jazyky aj to, ako sa žije v cudzine pod dohľadom. Pre kráľovnú obetoval aj vlastný majetok: na informátorov doplácal zo svojho. #text(size: 0.85em)[(Portrét pripisovaný Johnovi de Critzovi, okolo 1589, voľné dielo.)]]

Francis Walsingham bol v roku 1572 anglickým vyslancom v Paríži, keď sa tam v Bartolomejskú noc začalo vraždenie hugenotov, francúzskych protestantov. Za niekoľko dní zahynuli v Paríži a vo francúzskych mestách tisíce ľudí. Walsinghamov dom sa stal útočiskom pre protestantov, ktorí utekali pred ozbrojeným davom, a čo Walsingham v tých dňoch videl, ho poznačilo na celý život. Odvtedy bol presvedčený, že katolícke mocnosti sa nezastavia pred ničím a že protestantské Anglicko prežije len vtedy, ak bude vedieť o ich plánoch skôr, ako ich uskutočnia.

Keď sa v decembri 1573 stal hlavným tajomníkom kráľovnej, teda niečím ako dnešným ministrom zahraničia a vnútra v jednej osobe, začal budovať to, čo niektorí historici nazývajú prvou modernou tajnou službou Anglicka. Nemala budovu ani rozpočet, mala len Walsinghama a jeho korešpondenciu. V európskych prístavoch a na kráľovských dvoroch platil desiatky informátorov: obchodníkov, diplomatov, študentov, kňazov aj dobrodruhov, ktorí za peniaze alebo z presvedčenia posielali do Londýna, čo videli a počuli. Mal pomocníkov, ktorí vedeli nepozorovane otvoriť zapečatený list a znova ho zapečatiť, falšovať pečate aj rukopisy a lúštiť šifry. A mal jednu vlastnosť, ktorá z neho robila nebezpečného protivníka: trpezlivosť. Kým jeho kolegovia chceli sprisahancov zatknúť hneď, Walsingham ich radšej nechal pokračovať a sledoval, kam ho dovedú.

V roku 1583 sa táto trpezlivosť vyplatila po prvý raz. Jeho ľudia sledovali mladého katolíka Francisa Throckmortona, ktorý nosil listy medzi Máriou a španielskym vyslancom v Londýne Bernardinom de Mendozom. Keď ho zatkli, našli u neho zoznam anglických katolíkov ochotných podporiť španielsky vpád a plány prístavov, kde by sa mohlo vojsko vylodiť. Throckmortona popravili a Mendozu vyhostili z krajiny. Bol to posledný španielsky vyslanec v Londýne na dlhé roky. Mária však z prípadu vyviazla, pretože priamy dôkaz jej viny chýbal. Walsingham si z toho vzal ponaučenie. Nabudúce musí mať dôkaz z jej vlastnej ruky.

#z-pramena[Francis Walsingham grófovi z Leicesteru, 1586, vlastný preklad, porovnaj @read1925][
  Kým bude tá diabolská žena žiť, nemôže si byť Jej Veličenstvo isté pokojným držaním svojej koruny a jej verní služobníci si nemôžu byť istí svojimi životmi.
]

== Pivný sud

Na konci roku 1585 zadržali v prístave Rye na juhu Anglicka mladého muža, ktorý sa vracal z Francúzska. Gilbert Gifford pochádzal zo starej katolíckej rodiny zo Staffordshire, študoval v kňazských seminároch v Douai a v Ríme a pri sebe mal odporúčací list od Thomasa Morgana, Máriinho agenta v Paríži, adresovaný samotnej škótskej kráľovnej. Walsinghamovi ľudia ho priviedli do Londýna. Čo sa odohralo pri výsluchu, presne nevieme, ale Gifford z neho vyšiel ako Walsinghamov agent s krycím menom „číslo~4“. Či slúžil Walsinghamovi z presvedčenia, za peniaze alebo zo strachu, a či v hĺbke duše neostal verný katolíckej veci, na to sú medzi historikmi rôzne názory. Pre Walsinghama bolo podstatné, že Gifford mal to, čo nemal nikto z jeho ľudí: dôveru Máriiných priateľov.

Mária bola v tom čase práve prevezená do Chartley (mapa~@map:anglicko) a dlhé mesiace nedostala ani jeden list. Walsingham jej teraz pripravil cestu, ktorú sama považovala za zázrak. Gifford sa prihlásil u francúzskeho vyslanca v Londýne, ktorý pre Máriu zbieral poštu, a ponúkol sa ako kuriér. S pomocou žalárnika Pauleta naverboval sládka, ktorý do Chartley vozil pivo. Listy sa vkladali do vodotesnej krabičky a krabička do zátky suda. Sládok dostával peniaze od Máriiných priateľov za to, že listy vozí, a od Walsinghama za to, že o nich vie. Do Chartley sa nasťahoval aj Walsinghamov lúštiteľ Thomas Phelippes. Každý list, ktorý prišiel alebo odišiel, prešiel najprv jeho rukami (obrázok~@fig:cesta-listov).

#figure(
  schema-cesta-listov,
  caption: [Cesta listov Márie Stuartovnej v roku 1586. Vlastná schéma],
) <fig:cesta-listov>

#spis-operacie(
  [Pivný sud (Babingtonovo sprisahanie)],
  sluzba: [hlavný tajomník Francis Walsingham a jeho ľudia],
  kde: [Chartley, Londýn, Paríž],
  kedy: [december 1585 – august 1586],
  ciel: [získať písomný dôkaz, že Mária Stuartovná súhlasí s vraždou kráľovnej Alžbety],
  prostriedky: [dvojitý agent Gilbert Gifford, podplatený sládok, lúštiteľ Thomas Phelippes, odpisy všetkých listov],
  odtajnene: [listy a odpisy sú v anglických štátnych spisoch, dnes v Národnom archíve v Londýne],
)
#do-slovnika("dvojitý agent")[pozri heslo obrátený (dvojitý) agent.]

Pre Máriu to po rokoch mlčania znamenalo nový život. Celé balíky listov, ktoré sa na ňu nahromadili u francúzskeho vyslanca, k nej odrazu začali prúdiť, a ona na ne odpovedala. Písala Morganovi do Paríža, španielskemu vyslancovi, ktorý medzitým sídlil vo Francúzsku, aj svojim priaznivcom v Anglicku. Walsingham čítal všetko a čakal. Vedel, že v Anglicku sa medzitým pripravuje sprisahanie. Kňaz John Ballard, ktorý prichádzal z Francúzska, presvedčil mladého, bohatého a romanticky založeného katolíckeho šľachtica Anthonyho Babingtona, aby sa postavil na čelo skupiny priateľov, ktorí chceli Máriu oslobodiť a Alžbetu odstrániť. Walsingham mal v ich okolí ďalších informátorov a vedel o nich takmer všetko. Chýbalo mu len jediné: Máriin podpis pod ich plánom.

== Lúštiteľ

Thomas Phelippes bol syn londýnskeho obchodníka so súknom, vyštudoval v Cambridgei a hovoril po francúzsky, taliansky, španielsky, latinsky a nemecky. Mária ho v Chartley zahliadla a vo svojom liste ho opísala ako drobného, chudého a krátkozrakého muža s plavou bradou a tvárou zjazvenou od kiahní. Nemohla tušiť, že práve tento nenápadný úradník číta každé jej slovo. Phelippes nemal nijaké stroje ani tabuľky, mal len pero, papier, jazyky a trpezlivosť. A mal výhodu, o ktorej Máriini tajomníci nevedeli: poznal postup, na ktorý v Bagdade prišiel al-Kindí a ktorý medzitým nezávisle objavili aj lúštitelia na európskych dvoroch.

Mária a jej priatelia používali šifru, akú vtedy používali takmer všetky európske dvory. Nazývala sa nomenklátor. Bola to kombinácia zámennej šifry, v ktorej každé písmeno nahradil vymyslený znak, a malého kódového slovníka, v ktorom vlastné znaky dostali aj často používané slová a mená. Dôverný tajomník mohol takto zašifrovať list za hodinu a tajomník na druhej strane ho za hodinu rozšifroval. Phelippes však nepotreboval kľúč. Stačilo mu dosť textu.

A textu mal čoraz viac. Šifra, ktorú si Mária s Babingtonom dohodli, sa počas celého leta nezmenila, a tak každý nový list, ktorý prešiel jeho stolom, bol ďalším kusom toho istého hlavolamu. Ako dlho mu trvalo, kým ju zlomil, a z koľkých listov ku kľúču prišiel, pramene nezaznamenali. Vieme len, že od istej chvíle čítal listy skôr než ich adresáti a že ich nezdržiaval natoľko, aby si niekto všimol, že pošta mešká. Lúštiteľ, ktorý má čas a stály prísun textu v tej istej šifre, nepotrebuje zázrak. Potrebuje trpezlivosť, a tej mal Phelippes rovnako veľa ako jeho pán.

#pojem-box("kód", slovnik: [nahradenie celých slov či viet dohodnutými slovami, znakmi alebo číslami z kódovej knihy; na rozdiel od šifry nepracuje s jednotlivými písmenami.])[
  _Kód_ nenahrádza jednotlivé písmená, ale celé slová alebo vety, a to dohodnutými slovami, znakmi či číslami z kódovej knihy, napríklad „zlatá ryba“ namiesto „útok sa začne zajtra“. Kódová kniha je vlastne slovník, ktorý musia mať obe strany. Jej slabinou je, že sa dá ukradnúť. Jej silou, že sa z nej nedá nič odvodiť: kto nepozná slovník, z jedného kódového slova neuhádne nič o ostatných.
]

#ako-to-fungovalo[
  Nomenklátor spájal zámennú šifru s kódom. Každé písmeno abecedy malo svoj znak, často vymyslený symbol pripomínajúci číslicu alebo grécke písmeno. Okrem toho mali vlastné znaky časté slová ako „kráľovná“, „list“, „poslať“, „Anglicko“ či mená ľudí. Na zmätenie lúštiteľa sa do textu vkladali _nuly_, znaky, ktoré nič neznamenali, a niektoré nomenklátory mali aj znak, ktorý zdvojoval predchádzajúce písmeno. Nomenklátor, ktorý si Mária dohodla s Babingtonom, mal dvadsaťtri znakov pre písmená (bez J, V a W), tridsaťšesť znakov pre slová, štyri nuly a znak pre zdvojenie (obrázok~@fig:dovetok, dole) @singh1999. Máriine väčšie tabuľky, ktoré používala inokedy, boli dômyselnejšie: každé písmeno v nich malo štyri zameniteľné znaky, takže sa početnosť písmen rozmazala (obrázok~@fig:nomenklator). Šifra pre Babingtona však bola jednoduchá a proti frekvenčnej analýze bezbranná: písmená sa v ňom opakovali rovnako často ako v bežnom texte, kódové slová sa dali uhádnuť z kontextu a nuly sa prezradili tým, že nikdy nezapadli do zmysluplného slova.
]

#do-slovnika("nomenklátor")[šifra európskych dvorov 15. až 19. storočia: zámena písmen spojená s malým kódovým slovníkom pre časté slová a mená, často doplnená nulami.]
#do-slovnika("nula")[znak v šifrovom texte, ktorý nič neznamená a má len zmiasť lúštiteľa.]

#figure(
  placement: auto,
  image("../obrazky/ch03/03-04-mariin-nomenklator.jpg", width: 62%),
  caption: [Jedna z väčších šifrových tabuliek Márie Stuartovnej, iná ako šifra, ktorú používala s Babingtonom. Každé písmeno má štyri zameniteľné znaky, pribudli znaky pre dvojice písmen a zakončenia, nuly a takmer dvesto kódových znakov pre panovníkov, šľachticov, krajiny, mesiace a časté slová. Štátne spisy, Národný archív v Londýne, voľné dielo],
) <fig:nomenklator>

#figure(
  placement: auto,
  image("../obrazky/ch03/03-12-phelippes-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Thomas Phelippes lúšti pri sviečke Máriin list a Walsingham mu číta cez plece. Ilustrácia vytvorená umelou inteligenciou],
) <fig:phelippes-ai>

#vyskusajte-si[
  Ste Thomas Phelippes a Walsingham od vás chce, aby ste k Máriinmu listu pridali dovetok: „Kráľovná chce mená šiestich šľachticov. Pošlite ich v liste.“ Zašifrujte ho jej nomenklátorom tak, aby ho Babington nespoznal od pravého. Kde sa dá, použite kódový znak namiesto slova, ostatné slová šifrujte po písmenách a vložte do textu jednu alebo dve nuly. (Diakritiku vynechajte.)

  #block(breakable: false)[
    #nomenklator-ukazka
  ]
][
  *Ω NBNJ WJVR Σ. Ψ FNB M Φ.* Kódové znaky: Ω = kráľovná, Σ = šiestich šľachticov, Ψ = pošlite, Φ = list. Po písmenách sa šifrujú slová CHCE → NBNJ, MENA → WJVR, ICH → FNB a V → M. Nuly Δ a Λ môžete vložiť kamkoľvek, napríklad Ω Λ NBNJ WJVR Σ. Ψ Δ FNB M Φ. Presne takú úlohu mal v lete 1586 Phelippes: dovetok musel vyzerať, akoby ho zašifroval Máriin tajomník. Babington v ňom videl vlastnú šifru, a preto nemal prečo neveriť.
]

== Šibenica na liste

Začiatkom júla 1586 napísal Anthony Babington Márii dlhý list, v ktorom jej prezradil všetko. Do jej rúk sa dostal 14. júla. Babington v ňom sľuboval, že s desiatimi šľachticmi a stovkou ich ľudí ju vyslobodí, kým zahraniční spojenci vylodia vojsko. A pridal vetu, ktorou sa jeho osud uzavrel: o „odstránenie uzurpátorky“, teda kráľovnej Alžbety, sa vraj postará šesť urodzených pánov, jeho dôverných priateľov, ktorí z oddanosti katolíckej veci a Jej Veličenstvu vykonajú „tú tragickú popravu“. Phelippes list rozlúštil skôr, ako ho Mária dostala.

Mária váhala tri dni. Potom 17. júla nadiktovala svojim tajomníkom Claudovi Nauovi a Gilbertovi Curllovi dlhú odpoveď (obrázok~@fig:maria-ai). Nau ju napísal po francúzsky, Curll ju preložil do angličtiny a zašifroval. Mária v nej Babingtonovi radila, ako zabezpečiť pomoc zo zahraničia, ako zhromaždiť ľudí a ako ju vyslobodiť, a vyjadrila sa aj k šiestim šľachticom.

#figure(
  placement: auto,
  image("../obrazky/ch03/03-11-maria-diktuje-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Mária Stuartovná v Chartley diktuje odpoveď Babingtonovi, jeden tajomník píše, druhý šifruje. Ilustrácia vytvorená umelou inteligenciou],
) <fig:maria-ai>

#z-pramena[Mária Stuartovná Anthonymu Babingtonovi, 17. júla 1586, vlastný preklad, porovnaj @singh1999 a @pollen1922][
  Keď budú veci takto pripravené a sily v pohotovosti v krajine aj mimo nej, potom bude čas dať šiestim šľachticom pokyn, aby sa pustili do diela, a zariadiť, aby som bola po vykonaní ich zámeru náhle odvezená z tohto miesta.
]

Keď Phelippes list rozlúštil, nakreslil na jeho obálku šibenicu a poslal ho Walsinghamovi. Walsingham však ešte nebol spokojný. Mal Máriin súhlas, no nemal mená všetkých šiestich šľachticov. Phelippes preto na jeho pokyn urobil niečo, čo prekročilo hranicu medzi čítaním cudzích listov a ich tvorbou. Na koniec Máriinho listu pridal v jej vlastnej šifre dovetok, v ktorom „Mária“ žiadala Babingtona, aby jej prezradil mená a postavenie šiestich šľachticov, ktorí majú čin vykonať, a všetkých ďalších zasvätených (obrázok~@fig:dovetok). List s podvrhnutým dovetkom potom pokračoval obvyklou cestou k Babingtonovi.

#figure(
  placement: auto,
  image("../obrazky/ch03/03-05-babington-dovetok.jpg", width: 58%),
  caption: [Hore dovetok, ktorý Thomas Phelippes na Walsinghamov pokyn pridal k listu Márie Stuartovnej. Je napísaný Máriinou šifrou a žiada Babingtona o mená sprisahancov. Dole Babingtonov vlastnoručný záznam šifry, ktorú používal v korešpondencii s Máriou: abeceda, nuly, zdvojenia a znaky pre časté slová. Podpísal ho vo väzení 1. septembra 1586. Národný archív v Londýne, voľné dielo],
) <fig:dovetok>

Babington na dovetok už nestihol odpovedať. Kňaza Ballarda zatkli 4. augusta a pri mučení prezradil Babingtona. Ten na niekoľko dní utiekol, skrýval sa v lesoch severne od Londýna a vraj si dokonca zafarbil tvár orechovou šťavou, ale do polovice augusta boli všetci sprisahanci za mrežami. Máriu pozvali 11. augusta na poľovačku. Keď sa k nej priblížil oddiel jazdcov, vraj si najprv myslela, že prichádzajú jej osloboditelia. Bol to však oddiel kráľovnej, ktorý ju odviezol do neďalekého sídla Tixall, kým kráľovnini ľudia v Chartley prehľadávali jej izby a odnášali celú truhlicu listín. Babingtona, Ballarda a ďalších sprisahancov popravili 20. septembra 1586 krutým spôsobom, aký sa vtedy používal pri velezrade: obesili ich, ešte živých sňali zo šibenice a rozštvrtili. Poprava vyvolala medzi divákmi také zhrozenie, že kráľovná nariadila, aby druhú skupinu odsúdených nechali na šibenici visieť, kým nezomrú.

V októbri 1586 stála Mária na hrade Fotheringhay pred súdom, v ktorom zasadlo vyše tridsať lordov, biskupov a vysokých úradníkov. Nemala obhajcu, nesmela si pozrieť dôkazy ani predvolať svedkov. Súd čítal Phelippesove odpisy jej listov a Mária tvrdila, že Babingtona nepozná a že listy sú podvrhnuté. Jej tajomníci Nau a Curll však pri výsluchoch priznali, že list zo 17. júla je v podstate pravý. Súd ju uznal vinnou, len jeden z lordov hlasoval proti. Alžbeta váhala ešte tri mesiace, kým podpísala rozsudok smrti. Mária Stuartovná bola popravená 8. februára 1587 vo veľkej sieni hradu Fotheringhay pred tromi stovkami svedkov.

#stav-spisu[sporné][Väčšina listov z Babingtonovho prípadu sa zachovala v anglických štátnych spisoch, dnes v Národnom archíve v Londýne: Babingtonov list, Phelippesove odpisy aj odpis Máriinej odpovede s podvrhnutým dovetkom. Pôvodný Máriin list sa však podľa všetkého nezachoval a na súde sa predkladali len odpisy. Že ho v podstate napísala, potvrdili jej vlastní tajomníci a väčšina historikov to prijíma. Či ho Phelippes na niektorých miestach neupravil, sa nevie. A keďže celé sprisahanie prechádzalo rukami Walsinghamových ľudí, kuriérom bol jeho dvojitý agent a dovetok podvrhol jeho lúštiteľ, mohla Mária s istým právom tvrdiť, že slová, ktoré jej pripisujú, poznajú len z rúk jej nepriateľov.]

#film-box("Mária, kráľovná škótska (2018)")[
  Film režisérky Josie Rourkeovej so Saoirse Ronanovou v úlohe Márie a Margot Robbieovou ako Alžbetou rozpráva Máriin život od návratu do Škótska. Jeho vrcholom je tajné stretnutie oboch kráľovien, pri ktorom si vyložia všetko, čo si o sebe myslia. Také stretnutie sa však nikdy neodohralo. Mária a Alžbeta sa za celý život ani raz nevideli, hoci si dlhé roky písali a Mária o osobné stretnutie opakovane žiadala. Babingtonovmu sprisahaniu venuje film len niekoľko záberov.
]

#kniha-box("Ken Follett: Stĺp ohňa (2017)")[
  Tretí diel Follettovej série z mestečka Kingsbridge sleduje vymysleného hrdinu Neda Willarda, ktorý slúži Walsinghamovi a pomáha mu budovať sieť informátorov. Follett sa pri Babingtonovom sprisahaní drží toho, čo o ňom vieme z prameňov, hlavnú zásluhu o jeho odhalenie však pripísal svojmu hrdinovi. Skutoční aktéri, Gifford a Phelippes, v knihe ustupujú do úzadia. Kto chce zažiť atmosféru Walsinghamovho Londýna, nájde ju vo Follettovom románe verne zachytenú. Kto chce vedieť, kto čo naozaj urobil, musí siahnuť po historikoch.
]

== Povinnosť, stratégia, provokácia

Mária Stuartovná neprehrala preto, že jej šifra bola zlá. Prehrala preto, že jej verila. Kto vie, že jeho list môže prečítať nepriateľ, píše opatrne, vynecháva mená a necháva dôležité veci na ústne odovzdanie. Mária a Babington písali tak otvorene, akoby sa rozprávali v zamknutej izbe, pretože boli presvedčení, že ich šifra je zámok, ktorý nikto neotvorí. Falošný pocit bezpečia, ktorý im šifra dávala, bol nebezpečnejší, než keby nešifrovali vôbec. Toto ponaučenie sa v knihe ešte veľakrát zopakuje, najdramatickejšie pri Enigme, ktorej nemeckí dôstojníci verili rovnako slepo.

Srdcom celej operácie však nebol lúštiteľ, ale dvojitý agent. Bez Gifforda by sa Máriine listy k Walsinghamovi nedostali vôbec. Sun-c' takmer dvetisíc rokov predtým napísal, že obrátený vyzvedač je zo všetkých najcennejší, pretože cez neho sa dá ovládať celá nepriateľova sieť, a Walsingham to dokázal v praxi. Ovládal Máriinu poštu tak dokonale, že jej mohol do listu vložiť vlastné slová. A práve tu je hranica, ktorú Walsingham prekročil a ktorá od tých čias sprevádza každú tajnú službu. Odhaliť sprisahanie je povinnosť. Nechať ho dozrieť, aby sa dalo dokázať, je stratégia. No vložiť do cudzieho listu podvrhnuté slová a nastrčiť sprisahancovi otázku, na ktorú má odpovedať, je už provokácia. Tak to vidí väčšina dnešných historikov. Walsinghamovi obhajcovia namietajú, že sprisahanie bolo skutočné, že Mária sa k podobným plánom pridala už predtým, pri Ridolfiho a Throckmortonovom sprisahaní, a že dovetok len urýchlil zatknutie. Provokácia sa však stane obľúbeným nástrojom tajných polícií. Československá Štátna bezpečnosť ju o štyri storočia neskôr dovedie do krajnosti: sprisahania nebude len dopĺňať, ale celé vymýšľať, ako uvidíme v osemnástej kapitole.

Walsingham zomrel v roku 1590 zadlžený. Na informátorov doplácal zo svojho a ručil aj za dlhy svojho zaťa, básnika Philipa Sidneyho. Jeho ľudí si po jeho smrti rozobrali iní pánovia a nijaký úrad ich dielo neprevzal. Anglicko ešte nemalo inštitúciu, ktorá by pokračovala bez ohľadu na to, kto práve sedí v úrade tajomníka. Taká vznikla až neskôr. V nasledujúcich dvoch storočiach sa v Paríži, vo Viedni a napokon aj v Londýne otvárali cudzie listy každý deň, v úradoch s úradníkmi, pečatidlami a pravidelným platom. O týchto čiernych komorách bude ďalšia kapitola.

#na-cestach[
  Hrad Fotheringhay v grófstve Northamptonshire sa nezachoval; na mieste, kde Máriu popravili, je dnes len zatrávnený násyp nad riekou Nene. Mária aj Alžbeta však ležia v tej istej budove: vo Westminsterskom opátstve v Londýne, v kaplnke Henricha~VII., len niekoľko metrov od seba. Máriino telo dal do opátstva previezť jej syn Jakub, ktorý po Alžbetinej smrti v roku 1603 zdedil anglický trón. Kráľovná, ktorú Walsingham chcel za každú cenu odstrániť z následníctva, tak napokon dala Anglicku kráľovský rod.
]

#na-zamyslenie[
  Mária mala za sebou osemnásť rokov väzenia a vedela, že jej listy čítali už predtým. Napriek tomu uverila, že pošta v pivnom sude je bezpečná. Mohla spoznať, že je príliš dobrá na to, aby bola pravá? A podľa čoho by ste to spoznali vy, keby vám po rokoch mlčania odrazu niekto ponúkol spoľahlivého kuriéra?
]

#zhrnutie[
  - *Mária Stuartovná* bola v Anglicku väznená od roku 1568. Pre katolíkov bola dedičkou anglického trónu a okolo nej vznikali sprisahania proti Alžbete~I.
  - *Francis Walsingham*, hlavný tajomník kráľovnej od roku 1573, vybudoval sieť informátorov po celej Európe a v roku 1583 odhalil Throckmortonovo sprisahanie.
  - Pri *Babingtonovom sprisahaní* (1586) ovládal Walsingham celú Máriinu poštu cez dvojitého agenta Gilberta Gifforda a listy ukryté v sude piva.
  - Lúštiteľ *Thomas Phelippes* prelomil Máriin *nomenklátor* frekvenčnou analýzou, na list, v ktorom súhlasila s vraždou Alžbety, nakreslil šibenicu a k jej listu podvrhol dovetok s otázkou na mená sprisahancov.
  - Mária bola odsúdená na hrade Fotheringhay a 8. februára 1587 popravená. Ponaučenie: šifra, ktorej sa slepo verí, je nebezpečnejšia než nijaká, a hranica medzi odhalením sprisahania a provokáciou je tenká.
]
