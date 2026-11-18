#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *

// ---------------------------------------------------------------------
// Vigenèrova tabuľka (tabula recta) -- 26 posunutých abecied
// ---------------------------------------------------------------------
#let vigenerova-tabulka = context {
  let p = states.colors.get().primary
  let abc = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".clusters()
  set par(first-line-indent: 0pt, justify: false)
  set text(size: 8pt)
  table(
    columns: (1fr,) * 27,
    inset: (x: 0pt, y: 1.8pt),
    align: center + horizon,
    stroke: none,
    fill: (x, y) => if x == 0 or y == 0 { p } else if calc.rem(x + y, 2) == 0 { p.lighten(93%) } else { none },
    text(fill: white, weight: "bold")[↓→], ..abc.map(c => text(fill: white, weight: "bold", c)),
    ..range(26).map(r => (
      text(fill: white, weight: "bold", abc.at(r)),
      ..range(26).map(c => abc.at(calc.rem(r + c, 26))),
    )).flatten(),
  )
}

= Čierne komory: keď štát čítal cudzie listy

#casova-os(("stredovek a renesancia", "vek revolúcií"))

#uvodna-scena[
  Vo Viedni bolo sedem hodín ráno a cez dvor Stallburgu, krídla cisárskeho paláca, prešiel posol s koženými vrecami. Niesol poštu, ktorá v noci prišla pre zahraničné vyslanectvá, listy z Paríža, Londýna, Petrohradu a Madridu, zapečatené erbmi kráľov a ministrov. Na poštu však posol ešte nešiel. Najprv sa zastavil v miestnostiach, ktoré oficiálne nemali nijaké meno a o ktorých sa na dvore hovorilo len šeptom. Za dlhými stolmi tam už sedeli muži v parochniach. Prvý zohrial nad sviečkou tenkú čepeľ a jediným pohybom ňou podrezal pečať tak, aby sa nezlomila. Druhý list rozložil a rozdelil medzi pisárov, ktorí ho súčasne odpisovali po kúskoch. Tretí siahol do zásuvky, kde mal v radoch zoradené odtlačky cudzích pečatí, a pripravil si vosk tej istej farby. Kým hodiny na stene odbili desať, boli všetky listy odpísané, zalepené a znova zapečatené tak, že by ani ich adresát nespoznal rozdiel. Posol ich odniesol na poštu a vyslanci si o hodinu neskôr čítali svoje tajné správy. Cisár vo Viedni ich mal na stole skôr ako oni.
]

#figure(
  placement: auto,
  image("../obrazky/ch04/04-10-viedenska-kancelaria-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: viedenská tajná kancelária pár minút po siedmej ráno. Jeden úradník podrezáva pečať, druhý odpisuje list, tretí vtláča do vosku falošné pečatidlo. Ilustrácia vytvorená umelou inteligenciou],
) <fig:viden-ai>

V predchádzajúcej kapitole čítal cudzie listy jediný muž s brkom a platil ho jediný minister zo svojho vrecka. O storočie neskôr to už bola každodenná práca štátnych úradov s pravidelným rozpočtom, služobným postupom a pečatidlami vo vlastných zásuvkách. Po celej Európe vznikali miestnosti, v ktorých sa otvárala cudzia pošta, a Francúzi pre ne vymysleli meno, ktoré prevzali všetky jazyky: _cabinet noir_, čierna komora. V tejto kapitole navštívime tri najslávnejšie, na francúzskom kráľovskom dvore, vo Viedni a v Londýne, nazrieme do šifry, ktorú dvesto rokov nikto nedokázal prečítať, a dozvieme sa, čo sa stalo, keď sa o čítaní listov dozvedeli tí, ktorých listy sa čítali.

#minitoc

== Pošta, ktorá patrí kráľovi

Ešte v stredoveku si každý, kto chcel poslať list, musel nájsť vlastného posla alebo požiadať niekoho, kto sa práve vydával na cestu. Panovníci mali svojich kuriérov, kláštory a univerzity svojich, kupci sa spoliehali na obchodných partnerov. Na prelome 15. a 16. storočia sa to zmenilo. V roku 1490 poveril rímsky kráľ Maximilián~I. Habsburský rodinu Taxisovcov, aby zriadila pravidelnú poštovú linku z Innsbrucku do Mechelenu v Nizozemsku, s výmenou koní a jazdcov na staniciach vzdialených od seba v priemere asi 35 – 40 kilometrov. Jazdci sa tak striedali niekoľkokrát za deň a jazdilo sa aj v noci. Z linky sa stala sieť, ktorá v nasledujúcich storočiach pokryla veľkú časť Európy, a podobné poštové služby si zakladali aj Francúzsko, Anglicko a ďalšie krajiny.

Pre ľudí to bol obrovský pokrok. List z Bruselu do Viedne už nepotreboval dôveryhodného známeho, stačilo zaplatiť poštovné. Pre panovníkov to však znamenalo aj niečo iné. Ak všetky listy v krajine prechádzajú rukami kráľovských poštárov, potom sa kráľ môže pozrieť do ktoréhokoľvek z nich. Pečať z vosku, ktorou sa list zatváral, mala chrániť pred zvedavosťou, no proti štátu, ktorý mal čas, zručných úradníkov a odtlačky pečatí, bola bezmocná. Pošta sa stala prvou sieťou, ktorú štát nielen prevádzkoval, ale aj počúval.

#do-slovnika("čierna komora (cabinet noir)")[tajný štátny úrad, v ktorom sa v 17. až 19. storočí otvárali, odpisovali a lúštili cudzie listy; neskôr označenie pre akýkoľvek úrad na lúštenie šifier.]

== _Cabinet noir_: kráľovi lúštitelia

Keď francúzske vojsko koncom 20. rokov 17. storočia obliehalo mestečko Réalmont na juhu Francúzska, kde sa zabarikádovali vzbúrení protestanti, hugenoti, zachytili vojaci posla, ktorý sa snažil prekĺznuť z mesta. Niesol zašifrovaný list a nikto v tábore ho nevedel prečítať. Niekto si však spomenul na mladého matematika z neďalekého Albi, ktorý sa vraj šiframi zaoberal pre zábavu. Antoine Rossignol mal necelých tridsať rokov a list rozlúštil v ten istý deň. Obrancovia v ňom prosili svojich spojencov o strelivo, pretože ho mali už len na niekoľko dní. Veliteľ obliehania, princ de Condé, poslal list s rozlúštením späť do mesta a pridal výzvu, aby sa vzdali. Hugenoti pochopili, že ich slabina je prezradená, a otvorili brány (obrázok~@fig:rossignol-ai).

#figure(
  placement: auto,
  image("../obrazky/ch04/04-11-rossignol-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: mladý Antoine Rossignol podáva princovi de Condé rozlúštený list obrancov Réalmontu. Ilustrácia vytvorená umelou inteligenciou],
) <fig:rossignol-ai>

Správa o mladom lúštiteľovi sa dostala ku kardinálovi Richelieuovi, prvému ministrovi Ľudovíta~XIII., a Rossignol sa ocitol v službách koruny. V roku 1628 lúštil listy obliehanej La Rochelle, najväčšej pevnosti hugenotov, a postupne sa stal najdôležitejším mužom francúzskej diplomacie, o ktorom takmer nikto nevedel. Ľudovít~XIII. vraj na smrteľnej posteli povedal kráľovnej, že Rossignol patrí k ľuďom, ktorí sú pre dobro štátu najpotrebnejší. Aj jeho priezvisko akoby si vybral sám osud: francúzske slovo _rossignol_ znamená slávik, ale už od stredoveku sa ním označuje aj paklúč, nástroj, ktorým zlodeji otvárajú cudzie zámky.

Rossignol však nebol len lúštiteľ. Vedel, že čo dokáže on, dokážu aj lúštitelia na cudzích dvoroch, a preto zdokonaľoval aj francúzske šifry. V nomenklátoroch tej doby boli kódové čísla priradené slovám v abecednom poradí, takže lúštiteľ, ktorý uhádol, že 15 znamená „Artois“, mohol tušiť, že 16 bude slovo, ktoré v abecede nasleduje tesne za ním. Rossignol zaviedol nomenklátory, v ktorých boli čísla rozhádzané bez akéhokoľvek poradia. Potrebovali dve tabuľky, jednu na šifrovanie a druhú na lúštenie, no lúštiteľovi tým zobrali jednu z najdôležitejších opôr. Za Ľudovíta~XIV. potom Antoine Rossignol so synom Bonaventurom pracoval v miestnosti hneď vedľa kráľovej pracovne. Spolu vytvorili šifru, ktorá dostala meno Veľká šifra.

Veľká šifra bola taká dobrá, že po smrti posledného z Rossignolovcov ju už nik nedokázal prečítať, ani francúzski úradníci. Tisíce listov Ľudovíta~XIV. a jeho ministrov zostali vo francúzskych archívoch ako stĺpce nezrozumiteľných čísel a historici museli celé kapitoly francúzskych dejín písať bez nich. Až v roku 1890 sa listov ujal francúzsky dôstojník Étienne Bazeries, muž, ktorý sa k šifrám dostal tak, že pre zábavu lúštil šifrované inzeráty zaľúbencov v novinách (obrázok~@fig:bazeries-ai). Pracoval na nich tri roky. Najprv predpokladal, že každé číslo zastupuje jedno písmeno, ale čísel bolo príliš veľa. Potom skúsil dvojice písmen a tiež neuspel. Napokon prišiel na to, že čísla znamenajú celé slabiky. V jednom liste si všimol opakovanú skupinu 124-22-125-46-345 a vyskúšal, či by to nemohli byť slabiky slov _les ennemis_, „nepriatelia“. Sedelo to, a od toho miesta sa celá šifra začala rozplietať @kahn1996.

#figure(
  placement: auto,
  image("../obrazky/ch04/04-12-bazeries-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Étienne Bazeries v 90. rokoch 19. storočia nad listami zašifrovanými Veľkou šifrou Ľudovíta~XIV. Ilustrácia vytvorená umelou inteligenciou],
) <fig:bazeries-ai>

#ako-to-fungovalo[
  Veľká šifra bola nomenklátor, ale mimoriadne rafinovaný. Jej základ tvorilo 587 čísel, z ktorých väčšina zastupovala celé slabiky, nie jednotlivé písmená. Frekvenčná analýza tak strácala pôdu pod nohami, pretože slabík je oveľa viac ako písmen a ich početnosť sa vyrovnáva. Najčastejšie zvuky, napríklad francúzske e, mali viacero rôznych čísel, takže sa v texte nevynárali tak nápadne. Medzi nimi boli roztrúsené nuly, ktoré nič neznamenali, a dokonca pasca: číslo, ktoré prikazovalo príjemcovi vynechať predchádzajúcu skupinu. Lúštiteľ, ktorý o nej nevedel, sa márne pokúšal zladiť slabiky, ktoré k sebe vôbec nepatrili.
]

#mytus[
  Bazeries v jednom z rozlúštených listov našiel rozkaz ministra vojny Louvoisa, aby generála Viviena de Bulonde, ktorého v roku 1691 obvinili zo zbabelosti, keď v Taliansku ustúpil pred nepriateľom, zatkli a odviezli do pevnosti Pignerol. Za slovami o tom, že sa smie cez deň prechádzať po hradbách, nasledovali dve kódové skupiny, 330 a 309, ktoré sa inde v listoch nevyskytovali. Bazeries usúdil, že znamenajú „s maskou“, a vyhlásil, že vyriešil záhadu Muža so železnou maskou, ktorého poznáme z Dumasovho románu. Teória však neobstojí. Väzeň, ktorý sa neskôr stal legendou, bol zatknutý už v roku 1669 pod menom Eustache Dauger a v rôznych pevnostiach strávil tridsaťštyri rokov až do smrti v Bastile v roku 1703. Bulonde sa do väzenia dostal až o dvadsaťdva rokov neskôr. A Bazeriesov výklad dvoch skupín, ktoré sa nikde inde neopakujú, sa navyše nedá ničím overiť.
]

== Viedeň: najrýchlejšia čierna komora Európy

Najslávnejšia čierna komora 18. storočia však nebola vo Versailles, ale vo Viedni. Cisársky dvor ju zriadil v roku 1711 v Stallburgu, jednom z krídel Hofburgu, a kvôli utajeniu jej niekoľkokrát zmenil meno, kým ju Mária Terézia v roku 1763 nenazvala Tajnou kabinetnou kanceláriou @bauer2000. Pri všetkej sláve to nebol veľký úrad. Podľa organizačného plánu z roku 1734 v ňom pracovali tajný kabinetný tajomník, šifrový tajomník a jeho pomocník, traja odpisovači zachytených listov, jeden úradník, ktorý chodil na „tajné návštevy“ na poštu, a jeden doručovateľ @behre1963. Osem ľudí čítalo poštu celej diplomacie, ktorá sa schádzala vo Viedni.

Ranný kolotoč zo začiatku kapitoly sa opakoval deň čo deň a na všetko mali úradníci najviac tri hodiny, aby si nikto nevšimol, že pošta mešká. Lúštiteľ to mal ľahšie, jemu stačil odpis. Cisári si ich prácu vážili. Karol~VI. osobne odovzdával odmeny úradníkom, ktorí dobre pracovali, a Mária Terézia zblízka sledovala, ako sa lúštia cudzie šifry a ako vznikajú vlastné. Remeslo sa v úrade dedilo. Úradníci pochádzali z rodín, v ktorých kabinetu slúžila generácia za generáciou, a od roku 1751 sa noví adepti školili ako praktikanti priamo v kancelárii @behre1963. Viedeň si tak vychovávala lúštiteľov tak, ako si iné úrady vychovávajú pisárov, a tajomstvo, ako sa otvára cudzí list, neopustilo rodinu.

Najviac však o viedenskej komore prezrádza prípad, keď sa prezradila ona sama. Na jar 1745 sa ruská vláda sťažovala Švédsku na jeho vyslanca v Istanbule Carlsona, ktorý vraj viedol politiku namierenú proti Rusku. Svoje obvinenia opierala o jeho zašifrované listy, ktoré cestou otvorila Viedeň a ich obsah poslala spojencovi do Petrohradu. Švédsky kráľ sa podivoval nad „nezákonným krokom“ viedenského dvora, ktorý otvoril list vyslanca neutrálnej krajiny, a úradníci v Štokholme usúdili, že Carlsonova šifra je zrejme „vo viacerých rukách“. Poslali mu novú @behre1963. Viedeň tak prišla o zdroj, pretože jej spojenec použil tajomstvo príliš otvorene. Je to lekcia, ktorú sa budú tajné služby učiť znova a znova: rozlúštenú správu treba chrániť rovnako starostlivo ako vlastnú šifru.

Viedeň z toho urobila aj obchod. Odpisy a rozlúštenia sa nehodili len cisárovi. Viedenskí úradníci ich predávali aj iným dvorom a napríklad v roku 1774 sa dohodli s tajomníkom francúzskeho vyslanectva abbé Georgelom, že za tisíc dukátov bude pravidelne dostávať balík správ. Čierna komora sa tak zmenila na podnik, ktorý obchodoval s cudzími tajomstvami. Pracovala až do revolučného roku 1848, keď zanikla spolu s mnohým iným.

== Londýn: lúštiteľ v biskupskom rúchu

Anglicko malo vlastnú tajnú službu pri pošte, takzvaný Tajný úrad, a pri ňom oddelenie lúštiteľov. Jeho najslávnejším členom bol muž, ktorého by ste v takejto spoločnosti nečakali. Edward Willes sa šifrovanie naučil ako študent v Oxforde a v roku 1716 začal lúštiť listy pre anglického kráľa. V tom čase sa jakobiti, prívrženci vyhnaného katolíckeho rodu Stuartovcov, pokúšali s pomocou cudzích dvorov dostať Stuartovcov späť na trón. Willes lúštil listy švédskych diplomatov, ktorí s nimi sympatizovali, a v rokoch 1719 až 1722 aj korešpondenciu biskupa z Rochesteru Francisa Atterburyho s jakobitmi v exile. Jeho svedectvo na súde dostalo biskupa do vyhnanstva. Willesa za to vláda odmenila cirkevnými úradmi: postupne sa stal kanonikom vo Westminsteri, dekanom v Lincolne a napokon biskupom v Bath and Wells. Lúštiteľ cudzích listov tak skončil v biskupskom rúchu. Lúštenie sa potom v rodine Willesovcov dedilo ďalšie desaťročia a anglická čierna komora pracovala ešte vyše storočia.

Jej koniec prišiel v roku 1844 a spôsobil ho taliansky revolucionár. Giuseppe Mazzini žil v Londýne v exile a odtiaľ organizoval povstania proti rakúskej nadvláde v Taliansku. V roku 1844 sa dvaja mladí dôstojníci rakúskeho námorníctva, bratia Bandierovci, s jeho podporou pokúsili vyvolať povstanie v Neapolskom kráľovstve. Krátko po vylodení ich chytili a v júli 1844 popravili. Mazzini obvinil britskú vládu, že jeho listy otvárala a ich obsah prezradila Rakúsku a Neapolu. Vec sa dostala do parlamentu a vláda musela priznať, že je to pravda. Britskí liberáli boli pobúrení. Satirické časopisy sa vláde vysmievali a objavili sa aj posmešné obálky, ktoré mali úradníkov odradiť od otvárania listov. Krátko nato lúštiteľské oddelenie zaniklo. Prvý raz sa ukázalo, že čítanie cudzích listov môže vláde uškodiť viac, keď sa prevalí, než jej pomôže, kým je utajené.

== Zámočníci odpovedajú

Šifranti medzitým nezaháľali a ich najlepší nápad bol v tom čase už storočia starý. Jednoduchá zámena, aj keď ju doplnili kódy a nuly, mala stále tú istú slabinu, ktorú v Bagdade odhalil al-Kindí: každé písmeno sa zakaždým nahrádza tým istým znakom, a preto si zachováva svoju početnosť. Riešenie vymyslel už v roku 1467 taliansky architekt, maliar a učenec Leon Battista Alberti, ktorý postavil kostoly v Mantove a vo Florencii a pri rozhovore s pápežským tajomníkom sa začal zaujímať aj o šifry. Zostrojil dva kotúče s abecedami, jeden pevný a jeden otočný, a odporučil ich po niekoľkých slovách pootočiť (obrázok~@fig:alberti). Po každom pootočení znamenal ten istý znak v šifrovom texte iné písmeno a to isté písmeno sa šifrovalo inak. Bola to prvá mnohoabecedná šifra.

#do-slovnika("mnohoabecedná šifra")[šifra, v ktorej sa to isté písmeno správy šifruje na rôznych miestach rôzne, podľa kľúča (Alberti, Vigenère); odoláva jednoduchej frekvenčnej analýze.]

#figure(
  placement: auto,
  image("../obrazky/ch04/04-02-alberti-disk.svg", width: 45%),
  caption: [Albertiho šifrovací kotúč z roku 1467 podľa jeho vlastného opisu. Vonkajší pevný kruh (_Stabilis_) nesie veľké písmená otvoreného textu a čísla 1 až 4 pre kódové slová, vnútorný otočný kruh (_Mobilis_) poprehadzované malé písmená šifry. Pootočením po niekoľkých slovách sa zmení celá abeceda. Písmená H, K a Y Alberti vynechal, latinčina ich takmer nepotrebovala. Vlastná schéma],
) <fig:alberti>

O storočie neskôr ju taliansky tajomník Giovan Battista Bellaso premenil na systém, ktorý sa dal ľahko zapamätať. Namiesto otáčania kotúča navrhol použiť kľúčové slovo. Každé písmeno kľúča určuje, o koľko sa má posunúť príslušné písmeno správy, a keď sa kľúč minie, začne sa znova od začiatku. Šifra sa neskôr omylom pripísala francúzskemu diplomatovi Blaisovi de Vigenèrovi, ktorý v roku 1586 opísal jej zdokonalenú podobu, a pod jeho menom ju poznáme dodnes. Francúzi jej hovorili _le chiffre indéchiffrable_, nerozlúštiteľná šifra, a dlho to bola pravda.

#ako-to-fungovalo[
  Vigenèrova šifra je vlastne niekoľko Caesarových šifier, ktoré sa striedajú. Odosielateľ a príjemca sa dohodnú na kľúčovom slove, napríklad VIEDEN. Pod správu sa kľúč napíše toľkokrát, koľkokrát treba. Prvé písmeno správy sa potom zašifruje posunom podľa prvého písmena kľúča (ak A znamená posun o nula miest, V je posun o 21), druhé podľa druhého (I je posun o 8) a tak ďalej. Najpohodlnejšie sa to robí pomocou tabuľky~@tab:vigenere: v riadku pre písmeno kľúča a v stĺpci pre písmeno správy nájdeme písmeno šifrového textu. Z rovnakého písmena správy sa tak raz stane W, inokedy S alebo R a frekvenčná analýza sa nemá čoho chytiť. Slabinou je, že kľúč sa opakuje. Ak lúštiteľ zistí jeho dĺžku, rozdelí text na niekoľko obyčajných Caesarových šifier a každú prelomí zvlášť. Dĺžku kľúča prezradia skupiny písmen, ktoré sa v šifrovom texte opakujú: ich vzdialenosti bývajú násobkom dĺžky kľúča. Prvý na to prišiel anglický matematik Charles Babbage, ktorý navrhol predchodcu dnešného počítača, v roku 1854, svoj postup však nezverejnil. Pruský dôstojník Friedrich Kasiski ho opísal v roku 1863.
]

#figure(
  vigenerova-tabulka,
  kind: table,
  caption: [Vigenèrova tabuľka. Riadok (↓) určuje písmeno kľúča, stĺpec (→) písmeno správy, v ich priesečníku je písmeno šifrového textu: kľúč V a správa P dajú K],
) <tab:vigenere>

#vyskusajte-si[
  Táto krátka správa je zašifrovaná Vigenèrovou šifrou s kľúčom VIEDEN. Pomocou tabuľky~@tab:vigenere ju rozlúštite: v riadku písmena kľúča nájdite písmeno šifrového textu a hore v záhlaví stĺpca prečítajte písmeno správy. Medzery medzi slovami sme ponechali, kľúč pokračuje cez ne bez prerušenia.

  #align(center, text(weight: "bold", tracking: 0.1em)[KWWWE CMQHH S FDMHPIW MIRR])
][
  Pod šifrový text si napíšeme kľúč: VIEDE NVIED E NVIEDEN VIED. V riadku V nájdeme K v stĺpci P, v riadku I nájdeme W v stĺpci O a tak ďalej. Správa znie *POSTA PRIDE O SIEDMEJ RANO*, teda „pošta príde o siedmej ráno“. Všimnite si, že trojica WWW na začiatku zastupuje tri rôzne písmená O, S a T, kým písmeno O v slovách „pošta“, „o“ a „ráno“ je zakaždým zašifrované inak: W, S a R.
]

Prečo potom čierne komory nezostali bez práce? Pretože mnohoabecedné šifry boli pomalé a náročné. Pisár, ktorý mal zašifrovať dlhú diplomatickú depešu písmeno po písmene podľa tabuľky, sa ľahko pomýlil, a jediná chyba mohla zničiť zvyšok správy. Vyslanectvá preto ešte dve storočia uprednostňovali nomenklátory, ktoré sa dali používať rýchlo a pohodlne, a čierne komory ich naďalej s úspechom lúštili. Vigenèrova šifra sa presadila až s telegrafom, keď začali šifrovať vojská a keď sa ukázalo, že aj ona sa dá prelomiť. Súboj zámočníkov s kasármi sa tým len presunul na nové bojisko.

#vedeli-ste[
  Aj tretí prezident Spojených štátov Thomas Jefferson bol vášnivým šifrantom. Okolo roku 1795 navrhol šifrovacie zariadenie z tridsiatich šiestich drevených kotúčov navlečených na osi, na ktorých obvode boli rozhádzané písmená abecedy. Zariadenie upadlo do zabudnutia a nezávisle od neho ho o storočie neskôr znova vymyslel Étienne Bazeries, ten istý, ktorý rozlúštil Veľkú šifru. Americká armáda ho potom v 20. rokoch 20. storočia zaviedla do výzbroje pod označením M-94.
]

== Džentlmeni a cudzia pošta

Čierne komory zmenili čítanie cudzích listov z odvahy jednotlivcov na rutinu úradov. Rossignol, viedenskí úradníci aj biskup Willes neboli dobrodruhovia, boli to štátni zamestnanci s pravidelným platom, ktorí každé ráno prichádzali do práce a večer odchádzali domov. Z toho plynie poznatok, ktorý sa v tejto knihe bude opakovať čoraz naliehavejšie. Keď má štát v rukách sieť, ktorou prúdi komunikácia jeho obyvateľov, ťažko odolá pokušeniu nazrieť do nej. Na začiatku to bola pošta, neskôr telegraf, telefón a napokon internet a mobilné telefóny. Princíp sa nezmenil, zmenil sa len rozsah.

Zároveň sa však zrodila aj protiváha. Mazziniho škandál ukázal, že ľudia považujú tajomstvo listov za právo, nie za milosť panovníka. Rakúska ústava z roku 1867 vyhlásila listové tajomstvo za nedotknuteľné a podobné ustanovenie má dnes aj Ústava Slovenskej republiky. Tajné služby, ktoré chcú čítať cudzie správy, potrebujú zákon a súhlas sudcu. Ako ľahko sa tieto poistky obchádzajú, ukážu kapitoly o Štátnej bezpečnosti, ktorá ich nepoznala vôbec, aj o Edwardovi Snowdenovi, po ktorého odhaleniach americké súdy rozhodli, že tajné služby vyložili svoje povolenia širšie, než zákon dovoľoval.

Najvýstižnejšie zhrnul postoj, ktorý čierne komory vyvolávali, americký minister zahraničia Henry Stimson. Keď sa v roku 1929 dozvedel, že jeho úrad spolufinancuje tajnú kanceláriu, ktorá lúšti diplomatické telegramy spriatelených krajín, dal ju zrušiť. Takmer o dvadsať rokov neskôr to vo svojich pamätiach zdôvodnil vetou: „Džentlmeni si navzájom nečítajú poštu“ @kahn1996. Už v roku 1940 sa však stal ministrom vojny, a keď Amerika bojovala proti Japonsku a Nemecku, nezaobišiel sa bez rozlúštených nepriateľských správ ani deň. Džentlmeni si poštu nečítajú, kým nie je vojna. Ďalšia časť knihy rozpráva o storočí revolúcií a vojen, v ktorom sa tajné písmo presťahovalo z kancelárií na bojiská a v ktorom si vyzvedači posielali správy neviditeľným atramentom.

#na-cestach[
  Stallburg, renesančné krídlo viedenského Hofburgu, kde sídlila tajná kabinetná kancelária, slúži dnes ako stajne Španielskej jazdeckej školy. Lipicany v ňom bývajú tam, kde kedysi úradníci roztápali pečate cudzích vyslancov. V Londýne stojí za návštevu Westminsterské opátstvo, kde je pochovaný biskup a lúštiteľ Edward Willes, v tej istej budove ako Mária Stuartovna, ktorej listy o poldruha storočia skôr čítal Thomas Phelippes.
]

#na-zamyslenie[
  Viedenskí úradníci čítali každé ráno poštu cudzích vyslancov a nikto o tom nevedel. Keď sa podobné praktiky v Londýne prevalili, ľudia boli pobúrení. Dnes vieme, že tajné služby môžu za určitých podmienok čítať e-maily a správy. Je rozdiel, či štát otvára list, alebo číta správu v mobile? A kto by mal rozhodovať o tom, kedy smie?
]

#zhrnutie[
  - Zo štátnych pôšt, ktoré vznikali od konca 15. storočia, sa stala sieť, ktorú panovníci nielen prevádzkovali, ale aj čítali. Úrady na otváranie a lúštenie listov sa nazývali *čierne komory* (_cabinet noir_).
  - *Antoine Rossignol* rozlúštil listy hugenotov pri Réalmonte a La Rochelle a so synom vytvoril *Veľkú šifru* Ľudovíta~XIV. Rozlúštil ju až *Étienne Bazeries* v 90. rokoch 19. storočia.
  - *Viedenská tajná kancelária* (1711 – 1848) dostávala poštu vyslanectiev o siedmej ráno a do troch hodín ju vracala neporušenú. Informácie predávala aj iným dvorom a delila sa o ne so spojencami.
  - V Londýne lúštil listy jakobitov biskup *Edward Willes*. Anglická čierna komora zanikla po škandále s otváraním *Mazziniho* listov v roku 1844.
  - *Mnohoabecedné šifry* (Alberti 1467, Bellaso a Vigenère v 16. storočí) odolávali frekvenčnej analýze. Vigenèrovu šifru s opakujúcim sa kľúčom prelomili až Babbage (1854) a Kasiski (1863).
]
