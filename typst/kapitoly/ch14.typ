#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *

= Atómoví špióni a Venona

#casova-os("studená vojna")

#uvodna-scena[
  V stredu 5. septembra 1945 okolo deviatej večer vošiel do redakcie novín _Ottawa Journal_ mladý muž v obleku a chcel hovoriť so šéfredaktorom. Šéfredaktor už odišiel domov a nočný redaktor Chester Frowde mal pred sebou rozrušeného cudzinca s takým silným ruským prízvukom, že mu takmer nerozumel. Muž opakoval: „Je vojna. Je vojna. Je to Rusko.“ Po desiatich minútach to Frowde vzdal a poslal ho na neďaleké veliteľstvo kráľovskej jazdnej polície. Muž tam nešiel, pretože sa bál, že aj v polícii má sovietska tajná služba svojich ľudí. Zamieril na ministerstvo spravodlivosti na Wellington Street, no budova bola na noc zatvorená a strážnik mu poradil, aby prišiel ráno. Mladý muž sa volal Igor Gouzenko, bol šifrantom sovietskej vojenskej rozviedky na veľvyslanectve v Ottawe a v ten večer pri sebe mal dokumenty, ktoré sa už do trezoru vrátiť nemohli. Vrátil sa s nimi domov, k manželke a malému synovi, do bytu na Somerset Street. O deň neskôr, krátko pred polnocou, mu štyria muži zo sovietskeho veľvyslanectva vylomili dvere.
]

#figure(
  placement: auto,
  image("../obrazky/ch14/14-10-gouzenko-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Igor Gouzenko odchádza v septembri 1945 večer od sovietskeho veľvyslanectva v Ottawe. Ilustrácia vytvorená umelou inteligenciou],
) <fig:gouzenko-ai>

Gouzenko tú noc prežil, pretože sa s rodinou ukryl v byte suseda cez chodbu. Muži z veľvyslanectva, medzi nimi šéf sovietskej tajnej služby v Ottawe Vitalij Pavlov, prehľadávali prázdny byt, kým neprišla mestská polícia. Bolo to len tri dni po tom, ako sa skončila druhá svetová vojna, a Sovietsky zväz bol stále spojencom Kanady. Kanadský premiér William Lyon Mackenzie King sa spočiatku nechcel s prebehlíkom zaoberať vôbec a do denníka si zapísal, že správa o ňom prišla „ako bomba navrch všetkého ostatného“. Gouzenko mal so sebou stodeväť dokumentov, okolo dvesto päťdesiat strán. Boli medzi nimi telegramy medzi jeho šéfom, vojenským atašé plukovníkom Nikolajom Zabotinom, a centrálou v Moskve, strany zo Zabotinovho zápisníka a správy o spojeneckých zbraniach vrátane novej zbrane, ktorá o mesiac skôr zničila Hirošimu a Nagasaki.

#do-slovnika("prebehlík")[príslušník tajnej služby alebo úradník, ktorý prejde na stranu protivníka a prinesie mu svoje znalosti a často aj dokumenty; anglicky _defector_.]

Táto kapitola rozpráva o tom, ako Sovietsky zväz vyzvedel tajomstvo atómovej bomby od ľudí, ktorí na nej pracovali, o kuriéroch, ktorí ho niesli cez celý kontinent (mapa~@map:atom), a o lúštiteľoch, ktorí na to prišli až zo sovietskych depeší. Kanadský historik Jack Granatstein nazval jeho útek začiatkom studenej vojny pre verejnosť.

#mapa(
  image("../obrazky/ch14/14-09-mapa-atom.svg", width: 100%),
  [Atómová špionáž v Severnej Amerike v rokoch 1944 – 1950: laboratórium v Los Alamos a závody v Oak Ridge a Hanforde, mestá, kde sa Fuchs a Greenglass stretávali s kuriérom Goldom, Ottawa, odkiaľ ušiel Gouzenko, a Arlington Hall, kde sa lúštila Venona. Trasa správ je zjednodušená. Podklad: Natural Earth, voľné dielo],
  placement: auto,
) <map:atom>

#minitoc

== Enormous

Bomba, ktorej tajomstvo Gouzenko vyniesol, vznikala v projekte Manhattan. Americká armáda ho viedla s Britmi a Kanaďanmi na viacerých miestach naraz. V Oak Ridge v Tennessee obohacovali urán, v Hanforde v štáte Washington vyrábali plutónium a v Los Alamos, v laboratóriu postavenom na odľahlej náhornej plošine v Novom Mexiku, z nich fyzici navrhovali zbraň. V sovietskych depešiach mal celý projekt krycí názov Enormous, po anglicky „obrovský“.

Sovietska rozviedka sa oň zaujímala už počas vojny. V roku 1943 ukázal minister zahraničných vecí Vjačeslav Molotov fyzikovi Igorovi Kurčatovovi, ktorý viedol sovietsky atómový výskum, materiály o americkom projekte, ktoré získali sovietski agenti v Británii a v Amerike. Kurčatov si ich prečítal a odpovedal: „Materiály sú nádherné. Pridávajú presne to, čo nám chýbalo.“ Sovietsky výskum mal vtedy málo uránu, málo ľudí a nijakú istotu, ktorou cestou sa vydať. Kurčatov sa zo správ dozvedel aj to, že bombu možno namiesto ťažko obohacovaného uránu postaviť z plutónia, ktoré vzniká v reaktore.

Gouzenkove dokumenty ukázali, ako takáto sieť vyzerá v praxi. Zabotin v Kanade naverboval komunistického poslanca, úradníkov a vedcov. Kanadská polícia na základe Gouzenkových dokumentov zatkla dvadsaťjeden ľudí, odsúdiť sa však podarilo len jedenástich. Zabotinovým najcennejším zdrojom bol britský fyzik Alan Nunn May, ktorý pracoval v laboratóriu v Montreale. Nunn May dal Sovietom aj vzorky uránu. Na veľvyslanectve ich dva týždne skladovali v obyčajnom trezore a potom ich jeden z dôstojníkov odviezol do Moskvy. Nunna Maya zatkli v Londýne v marci 1946 a odsúdili na desať rokov. Sovietskych zdrojov v Los Alamos však Gouzenkove dokumenty neodhalili. Riadila ich iná sovietska služba. Vojenská rozviedka, pre ktorú Gouzenko šifroval, sa s ňou o svojich agentov nedelila.

#pojem-box("sovietske tajné služby", slovnik: none)[
  Sovietska politická polícia a rozviedka menila meno takmer pri každej reorganizácii, no v podstate zostávala tou istou službou. Lenin založil v decembri 1917 Čeku, v 20. rokoch ju nahradila GPU a OGPU a v roku 1934 ju pohltil Ľudový komisariát vnútra, NKVD. Za vojny sa z neho vyčlenil komisariát štátnej bezpečnosti NKGB, po vojne ministerstvo MGB a od roku 1954 Výbor štátnej bezpečnosti, KGB, ktorý fungoval až do rozpadu Sovietskeho zväzu v roku 1991. Dnes jeho prácu robia dve ruské služby, zahraničná rozviedka SVR a vnútorná FSB. Popri nich celý čas existovala samostatná vojenská rozviedka GRU, pre ktorú pracoval aj Gouzenko. Keď sa v knihe hovorí o sovietskej tajnej službe, myslí sa spravidla tá prvá línia.
]

Gouzenko dostal s rodinou novú totožnosť a do konca života žil pod menom George Brown. Keď vystupoval v televízii, aby propagoval svoje knihy, mal na hlave kapucňu s otvormi na oči. Jeho deti sa pravdu dozvedeli až ako šestnásťroční či osemnásťroční. Dovtedy si mysleli, že rodičia spolu doma hovoria po česky, a pri hokeji fandili Československu.

#mytus[
  Útek Igora Gouzenka sa najčastejšie rozpráva takto: šifrant si celé týždne potajomky zahýbal rohy tajných dokumentov, ktoré chcel vziať, a v posledný večer si všetkých stodeväť napchal do vreciek a pod košeľu. Deň však bol nezvyčajne teplý a Gouzenko mal na sebe ľahké oblečenie, pod ktorým by sa dvesto päťdesiat strán nedalo skryť. Zahýbať rohy by bolo navyše nebezpečné tam, kde sa za porušenie bezpečnostných predpisov mohlo popravovať. Pri výsluchoch napokon sám uviedol, že dokumenty vynášal z veľvyslanectva postupne niekoľko týždňov. Večer 5. septembra už teda nemusel nič riskovať naraz, len odísť a nevrátiť sa.
]

== Muž z Los Alamos

Klaus Fuchs (obrázok~@fig:fuchs) bol tichý, zdvorilý mládenec, ktorého v Los Alamos radi pozývali na večierky a ktorý občas strážil kolegom deti. Fyzikovi Richardovi Feynmanovi požičiaval svoj Buick, aby mohol navštevovať umierajúcu manželku v nemocnici v Albuquerque. Vedúci teoretického oddelenia Hans Bethe ho pokladal za jedného z najlepších teoretických fyzikov, akých mali. V auguste 1944 začal Fuchs v Los Alamos pracovať na tom najťažšom, na implózii. Pri uránovej bombe stačilo vystreliť jeden kus uránu proti druhému ako v kanóne. Plutónium z reaktora by však pri takom pomalom spojení začalo reagovať priskoro a bomba by sa rozletela skôr, ako by naplno vybuchla. Plutóniové jadro sa preto muselo v zlomku sekundy stlačiť výbuchom zo všetkých strán naraz, tak presne, aby vznikla reťazová reakcia.

#figure(
  placement: auto,
  image("../obrazky/ch14/14-01-fuchs.jpg", width: 38%),
  caption: [Klaus Fuchs na fotografii z preukazu laboratória v Los Alamos, okolo roku 1944. Los Alamos National Laboratory, voľné dielo],
) <fig:fuchs>

Bol synom luteránskeho farára z Nemecka, ktorý sa stal socialistom a neskôr kvakerom. Jemu a súrodencom sa v škole posmievali, že sú „červené líšky“, pretože _Fuchs_ znamená po nemecky líška. Na univerzite v Kieli vstúpil Klaus do komunistickej strany, a keď sa s bratom pokúsili narušiť nacistické zhromaždenie, zbili ho a hodili do rieky. Keď vo februári 1933 horel Ríšsky snem, cestoval práve vlakom na tajnú schôdzu strany. Pochopil, že vinu hodia na komunistov, a nenápadne si z kabáta odopol odznak s kosákom a kladivom. V septembri toho roku odišiel do Anglicka, doktorát urobil v Bristole a potom pracoval v Edinburghu v skupine fyzika Maxa Borna, tiež utečenca z Nemecka.

Keď sa začala vojna, Briti ho ako nemeckého občana internovali na ostrove Man a potom v Kanade, no Born sa zaňho prihováral a na Vianoce 1940 sa Fuchs vrátil. O niekoľko mesiacov neskôr ho fyzik Rudolf Peierls získal pre britský výskum atómovej bomby a v roku 1942 sa Fuchs stal britským občanom a podpísal vyhlásenie podľa zákona o úradnom tajomstve. So sovietskou vojenskou rozviedkou sa však cez známeho z nemeckej emigrácie spojil už v roku 1941, krátko po tom, ako začal pracovať pre Peierlsa. Jeho kuriérkou v Anglicku bola Ursula Kuczynská, krycím menom „Sonia“, skúsená agentka, ktorá predtým pracovala na Ďalekom východe so sieťou Richarda Sorgeho.

Koncom roka 1943 odišiel Fuchs s Peierlsom do New Yorku a v auguste 1944 do Los Alamos. Odovzdal Sovietom takmer všetko, čo o bombe vedel: princíp implózie aj náčrt bomby s rozmermi, kritické hmotnosti plutónia a uránu, teda najmenšie množstvá, pri ktorých sa reťazová reakcia sama udrží, čo Američanom trvalo dlho zistiť, opis zariadenia, ktoré malo v strede bomby spustiť reakciu, a v júni 1945 aj to, že sa bomba bude skúšať v júli, kde a že je určená proti Japonsku. Na skúške Trinity, prvom atómovom výbuchu v dejinách, 16. júla 1945 stál medzi ostatnými vedcami. Bethe po rokoch povedal, že Fuchs je jediný fyzik, o ktorom vie, že naozaj zmenil dejiny.

#figure(
  placement: auto,
  image("../obrazky/ch14/14-11-santa-fe-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Klaus Fuchs odovzdáva v lete 1945 v Santa Fe kuriérovi Harrymu Goldovi obálku s údajmi o plutóniovej bombe. Ilustrácia vytvorená umelou inteligenciou],
) <fig:santa-fe-ai>

V sovietskych depešiach mal krycie meno „Rest“ a od mája 1944 „Charles“. Prečo to robil, vysvetlil po zatknutí Peierlsovi, keď ho jeho niekdajší šéf navštívil vo väzení:

#z-pramena[Klaus Fuchs Rudolfovi Peierlsovi vo väzení, 1950, vlastný preklad][
  Poznatky o atómovom výskume by nemali byť súkromným majetkom jednej krajiny, ale mali by patriť celému svetu na prospech ľudstva.
]

Norris Bradbury, ktorý po Oppenheimerovi viedol laboratórium v Los Alamos, to povedal inak. Fuchs podľa neho tvrdo pracoval pre Ameriku a rovnako tvrdo pre Rusko, nenávidel Nemcov a myslel si, že Amerika nerobí dosť, aby Rusom pomohla ich poraziť. „Trpel dvojitou lojalitou.“

== Krabička od želé

Fuchs sa so Sovietmi nestretával priamo. Medzi ním a sovietskym konzulátom v New Yorku stál kuriér Harry Gold, chemik z Philadelphie, malý, nenápadný muž, ktorý sa narodil v Berne ako Heinrich Golodnický a ako štvorročný prišiel s rodičmi do Ameriky. Sovietom predával priemyselné tajomstvá už od roku 1934 a ochotne cestoval, kam bolo treba. V januári 1945 sa s Fuchsom stretol v Cambridgei v štáte Massachusetts, kde Fuchs navštevoval sestru, a prevzal od neho balík papierov. Ďalšie stretnutie si dohodli v Santa Fe v Novom Mexiku, neďaleko Los Alamos, na prvú júnovú sobotu.

Koncom mája dostal Gold od svojho sovietskeho riadiaceho dôstojníka Anatolija Jakovleva, úradníka sovietskeho konzulátu v New Yorku, ešte jednu úlohu. V Albuquerque mal navštíviť ďalšieho človeka z Los Alamos. Na tenkom papieri dostal meno Greenglass, adresu na High Street a heslo „Prichádzam od Juliusa“. A k tomu nerovno odstrihnutý kúsok kartónu z obalu jedla. Druhý kúsok mal mať človek, ktorého hľadal.

V sobotu 2. júna 1945 prevzal Gold v Santa Fe od Fuchsa ďalší balík a popoludní odišiel autobusom do Albuquerque (obrázok~@fig:santa-fe-ai). Greenglassovci neboli doma, a tak prespal v podnájme. Na druhý deň mu dvere otvoril mladý vojak a Gold povedal: „Prichádzam od Juliusa.“ David Greenglass ho pustil dnu, z kabelky svojej manželky Ruth vytiahol kúsok kartónu a priložil ho k Goldovmu. Boli to dva kúsky tej istej bočnej steny krabičky od želé značky Jell-O. Krabičku rozstrihol v New Yorku Julius Rosenberg, manžel Davidovej sestry Ethel; jednu polovicu dostala Ruth, druhá sa cez Sovietov dostala ku Goldovi. Greenglass povedal, že správu musí najprv napísať. Kým sa Gold vrátil, nakreslil náčrty pokusov, opísal ich a pridal zoznam ľudí, ktorých by sa podľa neho dalo získať. Gold mu dal obálku s päťsto dolármi. V septembri 1945, mesiac po Hirošime a Nagasaki, sa s Fuchsom stretol v Santa Fe ešte raz.

#figure(
  placement: auto,
  image("../obrazky/ch14/14-04-greenglass-nacrt.jpg", width: 55%),
  caption: [Náčrt formy na výbušnú šošovku implóznej bomby, ktorý David Greenglass nakreslil pre súd s Rosenbergovcami ako ukážku toho, čo odovzdal Sovietom. Dôkazný exponát vlády č.~6. Národný archív USA, voľné dielo],
) <fig:greenglass>

Greenglass bol strojník, ktorý v dielni v Los Alamos vyrábal formy na výbušné šošovky, starostlivo tvarované nálože, ktoré mali plutónium stlačiť zo všetkých strán (obrázok~@fig:greenglass). Vzdelanie fyzika nemal a zďaleka nevedel toľko ako Fuchs. Jeho náčrty boli hrubé, no pochádzali z toho istého miesta, a Sovieti tak mohli porovnávať, čo im hovoria dva zdroje, ktoré o sebe nevedeli.

#do-slovnika("kuriér")[spojka, ktorá prenáša správy, dokumenty alebo peniaze medzi agentom a jeho službou, aby sa agent nemusel stretávať priamo s jej príslušníkmi.]

== Najmladší

Fuchs ani Greenglass nevedeli, kto ďalší v Los Alamos pracuje pre Sovietov. V októbri 1944 odišiel najmladší fyzik projektu Manhattan, Theodore Hall, do New Yorku pod zámienkou, že ide domov na svoje devätnáste narodeniny. Hall v škole preskočil tri ročníky, na vysokú školu sa dostal ako štrnásťročný, Harvard skončil v osemnástich a do Los Alamos ho odporučil jeho profesor. Pracoval na skúškach implózie a čoskoro, stále ako tínedžer, viedol skupinu, ktorá ju overovala. V New Yorku zašiel do sovietskej obchodnej spoločnosti Amtorg a ponúkol sa sám. Dostal adresu sovietskeho novinára, ktorý bol v skutočnosti agentom tajnej služby, a odovzdal mu správu o Los Alamos, o ľuďoch, ktorí tam pracovali, a o fyzike bomby. Moskva mu pridelila krycie meno „Mlad“, mladý.

Svoj dôvod vysvetlil len nepriamo, v písomnom vyhlásení z roku 1997, dva roky pred smrťou. Keď v lete 1944 videl, že Nemecko vojnu prehrá a bombu mať nebude, začal sa báť, čo urobí s atómovým monopolom Amerika po vojne. Taký monopol bol podľa neho nebezpečný a bolo treba mu zabrániť. Sovietsky novinár o ňom do Moskvy napísal, že je ostrý a pružný „ako meč“ a že si topánky dlho nečistil.

Ešte hlbšie bol ukrytý George Koval, rodák zo Sioux City v Iowe. Jeho rodičia, židovskí prisťahovalci z dnešného Bieloruska, sa za hospodárskej krízy vrátili do Sovietskeho zväzu a vzali ho so sebou. Tam ho získala sovietska vojenská rozviedka GRU a v roku 1940 ho poslala späť do Ameriky. V roku 1943 ho povolali do americkej armády, ktorá ho ako inžiniera pridelila k projektu Manhattan. V Oak Ridge dohliadal na úroveň radiácie, takže smel chodiť takmer všade, a v lete 1945 prešiel do tajného laboratória v Daytone, kde sa vyrábali polóniové iniciátory, malé zdroje neutrónov, ktoré mali v strede bomby spustiť reťazovú reakciu. Za vojny ho neodhalili. Širšia verejnosť sa o ňom dozvedela až v roku 2007, keď mu ruský prezident Vladimir Putin posmrtne udelil titul Hrdina Ruskej federácie.

== Venona

Kým sa sovietski agenti vkrádali do Los Alamos, v bývalej dievčenskej vysokej škole Arlington Hall pri Washingtone, ktorú v júni 1942 zabrala americká armáda pre svoju lúštiteľskú službu, sa začala tichá práca, ktorá ich mala o niekoľko rokov dostihnúť. Úlohu dostala 1. februára 1943 dvadsaťdvaročná Gene Grabeelová. Pochádzala z farmy vo Virgínii, kde matka chovala sliepky a otec pestoval tabak, a na strednej škole učila dievčatá varenie a šitie. Do armádnej lúštiteľskej služby nastúpila len päť týždňov predtým na odporúčanie priateľa a otec jej poradil, nech si ide na pol roka do Washingtonu „prekladať papiere“. Zostala tridsaťšesť rokov.

#figure(
  placement: auto,
  image("../obrazky/ch14/14-12-venona-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: lúštitelia v Arlington Hall porovnávajú stĺpce čísel zo sovietskych depeší. Ilustrácia vytvorená umelou inteligenciou],
) <fig:venona-ai>

Mala začať čítať sovietske diplomatické depeše, ktoré americké, britské a austrálske odpočúvacie stanice zachytávali po tisícoch (obrázok~@fig:venona-ai). Plukovník Carter Clarke, ktorý program dal zriadiť, nedôveroval Stalinovi a bál sa, že Sovietsky zväz uzavrie s Nemeckom separátny mier. Sovietske depeše sa pritom pokladali za neprelomiteľné, pretože ich chránila jednorazová tabuľka. Grabeelová s kolegami celé mesiace triedila tisíce uložených aj nových telegramov a hľadala v nich, čo sa opakuje.

#ako-to-funguje[
  Sovietsky šifrant najprv preložil text depeše podľa kódovej knihy na skupiny čísel. K nim potom pripočítal čísla z jednorazovej tabuľky, bloku strán s náhodnými číslami, ktorého jediný ďalší exemplár mala centrála v Moskve. Každá strana sa mala použiť raz a potom zničiť. Keď je kľúč náhodný, dlhý ako správa, nikdy sa nezopakuje a nikto okrem odosielateľa a príjemcu ho nemá, šifra je naozaj neprelomiteľná: zašifrovaný text môže znamenať čokoľvek, pretože ku každému možnému otvorenému textu existuje kľúč, ktorý ho naň premení. Ak však niekto tú istú stranu použije dvakrát, kľúč sa dá odstrániť. Lúštiteľ od seba odpočíta dve správy zašifrované tou istou stranou, kľúč sa pri tom vyruší a zostane rozdiel dvoch otvorených textov. Ak potom v jednej správe uhádne jediné slovo, napríklad meno alebo pozdrav, dopočíta príslušný kúsok druhej správy. Uhádnuté slovo, ktorému lúštitelia Enigmy hovorili jasle, pomáhalo aj tu a lúštitelia Venony s ním pracovali podobne, len namiesto písmen počítali s číslami z kódovej knihy, ktorú museli najprv sami poskladať.
]

#do-slovnika("jednorazová tabuľka")[šifrovací kľúč z náhodných čísel alebo písmen, ktorý je dlhý ako správa a použije sa len raz; ak sa tieto podmienky dodržia, šifra je neprelomiteľná. Anglicky _one-time pad_.]

Sovieti urobili chybu z nedostatku času. Keď v roku 1941 Nemci postupovali na Moskvu, vojna zrazu vyžadovala oveľa viac šifrovaných správ a tlačiareň jednorazových tabuliek, ktorá ich vyrábala ručne a pomaly, vytlačila v roku 1942 okolo tridsaťpäťtisíc strán dvakrát. Duplikáty potom poslali používateľom, ktorí boli od seba čo najďalej, aby sa dvojice správ s rovnakým kľúčom ťažko hľadali. V Arlington Hall si to všimli pri sovietskych obchodných depešiach a malý tím, väčšinou mladých žien, medzi nimi Genevieve Grotjanová, ktorá v roku 1940 prelomila japonský Purpur, začal skladať kúsky kľúčov.

Rozhodujúci krok urobil jazykovedec Meredith Gardner, ktorý dokázal z dvojíc správ postupne zrekonštruovať aj samotnú kódovú knihu. Kód prvý raz prelomil 20. decembra 1946 a už prvé prečítané kúsky prezradili, že Sovieti majú v projekte Manhattan agentov. Od jesene 1948 pracoval s Gardnerom agent FBI Robert Lamphere, ktorý mená a krycie mená z depeší porovnával s tým, čo o ľuďoch vedela polícia.

#vyskusajte-si[
  Tieto dve krátke správy zašifroval sovietsky šifrant tou istou stranou jednorazovej tabuľky. Šifroval písmená, nie čísla z kódovej knihy: písmená mal očíslované A~=~0, B~=~1 až Z~=~25 a ku každému písmenu správy pripočítal písmeno kľúča (ak súčet presiahol 25, odpočítal 26).

  #align(center, text(weight: "bold", tracking: 0.1em)[1: RWVKV XQDTN GZHJK VIXK \ 2: YRIXA JHADK JLUEA GXJN])

  Lúštiteľ predpokladá, že sa prvá správa začína slovami ENORMOUS HLÁSI. Čo stojí na začiatku druhej správy? Kľúč nepotrebujete: písmeno druhej správy = písmeno prvej správy + písmeno druhého šifrového textu − písmeno prvého šifrového textu (výsledok zväčšite alebo zmenšite o 26, aby ležal medzi 0 a 25). Ako znie koniec prvej správy, ak uhádnete, ako sa končí druhá?
][
  Prvé písmeno: E (4) + Y (24) − R (17) = 11, teda L. Druhé: N (13) + R (17) − W (22) = 8, teda I. Tretie: O (14) + I (8) − V (21) = 1, teda B. Takto pokračujeme cez všetkých trinásť písmen slov ENORMOUSHLASI a dostaneme LIBERALPRIDEV, teda LIBERAL PRÍDE V… Druhá správa zrejme pokračuje slovom PIATOK. Ak ho priložíme na zvyšných šesť miest a počítame opačne (písmeno prvej správy = písmeno druhej správy + písmeno prvého šifrového textu − písmeno druhého), vyjde USPECH. Obe správy teda znejú ENORMOUS HLÁSI ÚSPECH a LIBERAL PRÍDE V PIATOK. Lúštitelia Venony postupovali rovnako, no namiesto správ vymyslených pre túto úlohu skladali kúsky skutočných depeší, ktoré sa nikdy nedali prečítať celé.
]

Gardnerova práca sa podobala skladaniu rozbitej vázy, z ktorej sa zachovala len časť. Zo stoviek tisíc zachytených šifrových textov sa podarilo prečítať, aspoň sčasti, menej ako tri tisícky. Z depeší sovietskej tajnej služby z roku 1944 sa podarilo rozlúštiť asi polovicu, z roku 1945 už len jeden a pol percenta, pretože duplikátne strany sa minuli. V roku 1949 Gardner prečítal sovietsky text, ktorý sa ukázal ako telegram Winstona Churchilla prezidentovi Trumanovi z roku 1945. Sovieti teda mali za vojny agenta, ktorý videl aj tajnú korešpondenciu amerického prezidenta s britským premiérom.

#figure(
  placement: auto,
  image("../obrazky/ch14/14-02-venona-depesa.jpg", width: 85%),
  caption: [Rozlúštená depeša Venony o oddeľovaní izotopov uránu v projekte Manhattan, ako ju vystavuje americké Národné kryptologické múzeum. Medzery v texte sú miesta, ktoré sa nepodarilo prečítať. Foto: Arnold Reinhold, CC~BY-SA~4.0],
) <fig:venona>

Jedna z najstarších rozlúštených depeší, poslaná z Moskvy do New Yorku 10. apríla 1945, chválila informácie od „Charlesa“ ako „veľmi cenné“ (obrázok~@fig:venona). Z ďalších depeší sa o ňom dalo zistiť dosť na to, aby ho britská kontrarozviedka v septembri 1949 identifikovala: Klaus Fuchs, vedúci teoretického oddelenia britského atómového strediska v Harwelli. Dôkaz z Venony však nemohla použiť na súde, pretože by tým Sovietom prezradila, čo všetko sa o nich vie. Fuchsa sa preto pokúsili presvedčiť, aby sa priznal sám.

Vyšetrovateľ britskej kontrarozviedky William Skardon s ním hovoril štyrikrát. Podľa neskoršieho Fuchsovho podpísaného vyhlásenia mu naznačil, že ak sa prizná, môže v Harwelli zostať. Pri štvrtom rozhovore, 24. januára 1950, sa Fuchs priznal. Zatkli ho 2. februára, súd trval necelých deväťdesiat minút a sudca mu uložil štrnásť rokov, najvyšší trest za špionáž. Za zradu, ktorá sa trestala smrťou, ho súdiť nemohli, pretože Sovietsky zväz bol v tom čase spojenec. Britské občianstvo mu odňali, po deviatich rokoch ho prepustili a Fuchs odišiel do východného Nemecka, kde sa stal zástupcom riaditeľa ústavu jadrovej fyziky v Drážďanoch.

#karta-agenta(
  [„Charles“],
  skutocne-meno: [Klaus Fuchs],
  krycie-meno: [„Rest“, od mája 1944 „Charles“],
  zil: [1911 – 1988],
  povolanie: [teoretický fyzik, člen britskej misie v projekte Manhattan (Los Alamos), potom vedúci teoretického oddelenia v Harwelli],
  pracoval-pre: [sovietsku vojenskú rozviedku GRU (od roku 1941), v Amerike sovietsku tajnú službu NKGB (od konca roka 1943)],
  motiv: [presvedčený komunista; atómové poznatky podľa neho nemali patriť jednej krajine],
  ako-ho-odhalili: [rozlúštené sovietske depeše Venony; priznal sa vyšetrovateľovi Williamovi Skardonovi],
  koniec: [v marci 1950 odsúdený na 14 rokov, prepustený v roku 1959, odišiel do NDR; zomrel v roku 1988],
)

Fuchs na fotografiách najprv nespoznal svojho kuriéra. Keď ho napokon označil, FBI zatkla Harryho Golda. Gold začal vypovedať a prezradil Greenglassa. Greenglass, aby ochránil manželku, prezradil sestru a švagra.

#osobnost("Meredith Gardner (1912 – 2002)")[
  Gardner bol pred vojnou docentom nemčiny na univerzite v Akrone a armáda ho najprv zamestnala pri nemeckých šifrách. Potom sa preradil na japonské a japončinu sa vraj naučil za niekoľko mesiacov. Na Venone pracoval ako na matematickej úlohe a jeho kolegovia ho obdivovali. Britský kontrarozviedčik Peter Wright neskôr spomínal, ako mu Gardner rozprával o mladom Angličanovi s fajkou, ktorý k nemu chodil a nazeral mu cez plece. Bol to Kim Philby, sovietsky agent v britskej tajnej službe. Gardnera ťažilo, že jeho práca viedla k elektrickému kreslu a prispela k honu na komunistov, ktorý rozpútal senátor Joseph McCarthy. „Nikdy som nechcel, aby sa niekto dostal do problémov,“ povedal Wrightovi. Do dôchodku odišiel v roku 1972 a verejne ho uctili až v roku 1996.
]

== Rosenbergovci

Julius Rosenberg bol inžinier z New Yorku. Sovietska tajná služba ho získala v roku 1942 a cez neho celý okruh inžinierov, ktorí dodávali technické tajomstvá z vojenského priemyslu. Sám odovzdal tisíce správ zo závodu Emerson Radio a celý bezdotykový zapaľovač, ktorý odpáli granát tesne pri cieli. Jeho priateľ William Perl priniesol kompletné výkresy prvej bojovo nasadenej americkej prúdovej stíhačky. V depešiach mal Julius krycie meno „Antenna“ a neskôr „Liberal“. Jeho manželka Ethel krycie meno nemala.

Juliusa zatkli v júli 1950 na základe Greenglassovej výpovede, Ethel o mesiac neskôr. Proti nej mala obžaloba málo. Člen prokurátorského tímu Myles Lane priznal, že prípad proti nej „nie je príliš silný“, no je „veľmi dôležité, aby ju odsúdili tiež“, a riaditeľ FBI J.~Edgar Hoover napísal, že stíhanie manželky „poslúži ako páka“, aby Julius začal hovoriť. David Greenglass vypovedal výmenou za to, že jeho manželku Ruth, ktorá pri všetkom bola, nebudú stíhať. Súd sa začal v marci 1951 a jeho hlavným svedkom bol Ethelin brat. Desať dní pred začiatkom procesu David a Ruth Greenglassovci zmenili výpoveď. David pôvodne hovoril, že Juliusovi odovzdal správy na rohu ulice, teraz uviedol, že v obývačke Rosenbergovcov, a Ruth dodala, že ich tam Ethel prepísala na stroji. Rozsudok smrti odôvodnil sudca Irving Kaufman aj tým, že Rosenbergovci sú zodpovední za americké obete vo vojne v Kórei.

#figure(
  placement: auto,
  image("../obrazky/ch14/14-03-rosenbergovci.jpg", width: 70%),
  caption: [Julius a Ethel Rosenbergovci po vynesení rozsudku v roku 1951, oddelení drôteným pletivom vo väzenskom aute. Foto: Roger Higgins, _New York World-Telegram and the Sun_, Kongresová knižnica, voľné dielo],
) <fig:rosenbergovci>

Za milosť pre nich prosili Albert Einstein, Pablo Picasso aj pápež Pius XII. a v mnohých krajinách sa konali demonštrácie, ktoré sčasti organizovala Moskva. Prezident Dwight Eisenhower milosť odmietol. Večer 19. júna 1953 ich v newyorskej väznici Sing Sing popravili na elektrickom kresle (obrázok~@fig:rosenbergovci). Boli jedinými americkými civilistami, ktorých za studenej vojny popravili za špionáž.

Venona, zverejnená v roku 1995, potvrdila, že Julius bol sovietsky agent. O Ethel hovorí menej. Jedna depeša z roku 1944, v ktorej sa Ruth Greenglassová objavuje pod skutočným menom, uvádza, že Davida verbuje jeho sestra so svojím manželom, a poznámky z archívu KGB, ktoré si urobil bývalý dôstojník KGB Alexander Vasiljev a ktoré sa zverejnili v roku 2009, ukazujú, že o Juliusovej práci vedela a pomáhala pri verbovaní. KGB ju podľa nich pokladala za podporovateľku manželovej práce, nie za agentku, a Morton Sobell, odsúdený v tom istom procese, v roku 2008 povedal, že o manželových činoch vedela, no sama sa na nich nepodieľala. Po rokoch David Greenglass v rozhovoroch s novinárom Samom Robertsom priznal, že pri súde o sestre klamal. „Myslím, že na stroji písala moja žena, ale nepamätám sa,“ povedal. „Moja žena je pre mňa dôležitejšia ako sestra.“ Rozhodujúca výpoveď proti Ethel tak stála na slovách, ktoré jej brat neskôr sám odvolal, a trest smrti pre ňu zostáva najspornejšou časťou celého prípadu.

#mytus[
  Rosenbergovci sa dodnes často opisujú ako manželia, ktorí ukradli tajomstvo atómovej bomby. Najcennejšie atómové informácie však Sovietom dal Klaus Fuchs, ktorého v Británii odsúdili na štrnásť rokov, a informácie podobné Greenglassovým posielal aj Theodore Hall, ktorého nikdy nesúdili. Juliusov sovietsky riadiaci dôstojník Alexander Feklisov po rokoch povedal, že Julius „o atómovej bombe nerozumel ničomu a nemohol nám pomôcť“. Jeho skutočný prínos ležal inde, v radare, zapaľovačoch a lietadlách. Nikita Chruščov síce v pamätiach napísal, že podľa Stalina a Molotova Rosenbergovci výrazne pomohli urýchliť sovietsku bombu, no zároveň dodal, že nevie, akú pomoc poskytli. Juliusova špionáž bola skutočná a rozsiahla. Do dejín ich však zapísala práve bomba, na ktorej mali najmenší podiel.
]

== Čo stála bomba

Prvá sovietska atómová bomba vybuchla 29. augusta 1949 o siedmej ráno na skúšobnom polygóne pri Semipalatinsku v Kazachstane. Mala silu dvadsaťdva kiloton, rovnako ako bomba zhodená na Nagasaki, a bola postavená podobne. Šéf sovietskej tajnej služby Lavrentij Berija trval na tom, aby sa prvá bomba postavila ako implózna, podľa americkej predlohy, ktorú dodali špióni, pretože tá už raz fungovala. Sovietski konštruktéri mali hotový aj lepší vlastný návrh, no ten mohol počkať. Americká rozviedka predpokladala, že Sovieti budú mať bombu najskôr v roku 1953, britská v roku 1954.

O výbuchu sa Američania dozvedeli z lietadla, ktoré nad Tichým oceánom zbieralo vzorky vzduchu a 3. septembra zachytilo rádioaktívny prach. Prezident Truman oznámil svetu 23. septembra: „Máme dôkazy, že v posledných týždňoch došlo v ZSSR k atómovému výbuchu.“ O štyri mesiace neskôr sa priznal Fuchs.

Rýchlosť sovietskeho programu pritom určovalo hlavne množstvo uránu, ktoré dokázali získať, a Berija informáciám zo špionáže úplne neveril. Používal ich na kontrolu vlastných vedcov, z ktorých väčšina ani nevedela, že nejaké existujú. Americký historik Richard Rhodes odhadol, že materiály od špiónov urýchlili sovietsky program asi o dva roky. Sám Fuchs vyšetrovateľom povedal, že ušetril Sovietom „aspoň rok“, a dodal, že ho prekvapilo, ako rýchlo bombu postavili. Prvá sovietska bomba bola kópiou americkej a Stalin ju mal o štyri roky skôr, než s tým počítal Washington.

#medzitym[
  Urán pre sovietsky atómový program sa ťažil aj v Československu. Jáchymov v Krušných horách patril k prvým miestam na svete, kde sa uránová ruda ťažila, a Marie Curie-Skłodowská v nej objavila rádium. V lete 1945 obsadila jáchymovské bane Červená armáda a 23. novembra 1945 podpísali vlády Československa a Sovietskeho zväzu prísne tajnú dohodu o ťažbe rúd s rádioaktívnymi prvkami. Od začiatku roka 1946 ich ťažil národný podnik Jáchymovské doly, ktorému v skutočnosti velila zmiešaná československo-sovietska komisia, a takmer všetok urán odišiel do Sovietskeho zväzu. Po komunistickom prevrate v roku 1948 pracovali v baniach okrem civilných baníkov aj väzni, najmä politickí, z pracovných táborov okolo Jáchymova. Člena tej istej komisie Svatopluka Radu obvinili zo špionáže a v súvislosti s procesom so Slánskym ho dohnali k samovražde.
]

#film-box("Oppenheimer (2023)")[
  Film Christophera Nolana o Robertovi Oppenheimerovi, vedúcom laboratória v Los Alamos, získal sedem Oscarov vrátane ceny za najlepší film. Klausa Fuchsa v ňom hrá Christopher Denham ako tichého, nenápadného člena britskej misie, ktorého prítomnosť si divák takmer nevšimne, kým sa o ňom nedozvie pravdu. Presne tak ho vnímali aj jeho kolegovia. Film sa sústreďuje na Oppenheimera a na to, ako sa v roku 1954 musel brániť pred komisiou, ktorá posudzovala jeho bezpečnostnú previerku. Fuchsov prípad tvorí jeho pozadie: atmosféra, v ktorej sa každý vedec s ľavicovou minulosťou stal podozrivým, vyrástla aj z toho, že jeden z nich naozaj zradil.
]

#na-cestach[
  V ottawskom Dundonald Parku na Somerset Street stoja dve pamätné tabule Igorovi Gouzenkovi z rokov 2003 a 2004. Práve odtiaľ sledovala polícia v noci zo 6. na 7. septembra 1945 jeho byt na druhej strane ulice. Hlavná budova Arlington Hall vo Virgínii, kde sa lúštila Venona, slúži dnes ako vzdelávacie stredisko amerického ministerstva zahraničných vecí (obrázok~@fig:arlington). Rosenbergovci sú pochovaní na židovskom cintoríne Wellwood v štáte New York.
]

#figure(
  placement: auto,
  image("../obrazky/ch14/14-05-arlington-hall.jpg", width: 50%),
  caption: [Arlington Hall vo Virgínii, bývalá dievčenská vysoká škola, za vojny sídlo lúštiteľskej služby americkej armády. NSA, voľné dielo],
) <fig:arlington>

Venona mala v rukách ešte jednu niť. V depešiach sa objavoval agent s krycím menom „Homer“, ktorý v roku 1945 posielal Moskve tajomstvá z britského veľvyslanectva vo Washingtone. Kim Philby, ktorý v roku 1949 prišiel do Washingtonu ako spojka britskej tajnej služby a o Venone vedel služobne, krycie meno nepoznal, no z depeší si domyslel, kto to je. Bol to jeho priateľ z Cambridgea Donald Maclean. Muž, ktorý chodil Gardnerovi nazerať cez plece, mal varovať Moskvu skôr, ako na to prídu Američania, a zároveň dávať pozor, aby sa pri tom neprezradil sám.


#na-zamyslenie[
  Klaus Fuchs a Theodore Hall nezradili pre peniaze. Obaja tvrdili, že atómová bomba nesmie patriť jedinej krajine a že rovnováha síl je bezpečnejšia ako monopol. Svoje tajomstvá však odovzdali Stalinovi, ktorý v tých istých rokoch posielal milióny ľudí do táborov. Je zrada z presvedčenia iná ako zrada pre peniaze? A záleží na tom, komu zradca slúžil, alebo len na tom, čo z toho vzišlo?
]

#zhrnutie[
  - *Igor Gouzenko*, šifrant sovietskej vojenskej rozviedky v Ottawe, ušiel 5. septembra 1945 so stodeviatimi dokumentmi o sovietskej špionáži v Kanade. Odhalil sieť plukovníka Zabotina a britského fyzika *Alana Nunna Maya*.
  - Sovietska rozviedka sledovala projekt Manhattan (krycí názov Enormous) od roku 1943. Najcennejšie informácie, princíp implóznej plutóniovej bomby, dal *Klaus Fuchs* cez kuriéra *Harryho Golda*. Ďalšími zdrojmi boli *Theodore Hall*, *David Greenglass* a *George Koval*.
  - Projekt *Venona* (od roku 1943, Arlington Hall) čítal sovietske depeše, pretože Sovieti v roku 1942 vytlačili časť strán *jednorazových tabuliek* dvakrát. *Meredith Gardner* prelomil sovietsky kód v decembri 1946 a v roku 1949 depeše usvedčili Fuchsa.
  - *Julius a Ethel Rosenbergovci* boli popravení 19. júna 1953. Julius bol sovietsky agent, Ethelin podiel je sporný a jej brat Greenglass neskôr priznal, že o nej vypovedal nepravdivo.
  - Prvá sovietska bomba vybuchla 29. augusta 1949, o štyri roky skôr, ako čakali Američania, a bola kópiou americkej.
]
