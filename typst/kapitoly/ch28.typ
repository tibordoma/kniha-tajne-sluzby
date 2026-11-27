#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *

= Pod hladinou: SOSUS, Ivy Bells a projekt Azorian

#casova-os(("studená vojna", "digitálny vek"))

#uvodna-scena[
  Začiatkom augusta 1974 stála v Tichom oceáne, vyše dvetisíc päťsto kilometrov severozápadne od Havaja, loď, akú námorníci dovtedy nevideli. Bola dlhá takmer dvesto metrov, uprostred paluby sa týčila vrtná veža ako na ropnej plošine a pred ňou a za ňou dve obrovské oceľové nohy. Volala sa Hughes Glomar Explorer. Podľa novín patrila výstrednému miliardárovi Howardovi Hughesovi a mala skúšať, či sa dajú z oceánskeho dna zbierať mangánové hrudy, ktoré tam ležia ako zemiaky na poli. V predchádzajúcich týždňoch ju takmer dva týždne obchádzali sovietske lode a posádka nakopila na heliport debny, aby na ňom nemohol pristáť cudzí vrtuľník. Pod loďou visela na rúrach dlhých päť kilometrov oceľová ruka s pazúrmi, ktorú jej konštruktéri volali Clementine. Na dne pod ňou ležala sovietska ponorka, ktorá sa tam pred šiestimi rokmi potopila s celou posádkou a s tromi jadrovými raketami. Pazúry ju objali a zdvihli. Rúry sa vyťahovali po dvojiciach, jedna dvojica za druhou, a ruka s nákladom stúpala k hladine. Potom sa niekoľko pazúrov zlomilo.
]

#figure(
  placement: auto,
  image("../obrazky/ch28/28-01-glomar.jpg", width: 100%),
  caption: [Hughes Glomar Explorer. Uprostred lode je vrtná veža, pod ktorou bol dok na vtiahnutie ponorky, pred ňou a za ňou dve dokovacie nohy. Fotografia americkej vlády, voľné dielo],
) <fig:glomar>

Väčšia časť ponorky sa vyšmykla a padala späť do tmy, z ktorej ju práve vytiahli. Na palubu sa dostala len jej predná časť. Loď pritom Hughesovi nepatrila a mangán ju nezaujímal. Postavila ju americká CIA za stovky miliónov dolárov s jediným cieľom: potajomky ukradnúť zo dna oceánu sovietsku ponorku aj s raketami a šiframi.

Táto kapitola je o vojne, ktorú nikto nevidel, pretože sa viedla pod hladinou. Kamera na lietadle či satelite vidí len to, čo je na povrchu, a ponorky s jadrovými raketami boli pre ňu neviditeľné. Najprv sa preto pozrieme, ako sa Američania naučili počúvať celý oceán a ako sa Sovieti s pomocou jedného špióna a dvoch západných firiem naučili byť tichší. Potom sa vrátime k ponorke, ktorá zmizla v roku 1968, a k lodi, ktorá ju mala vyzdvihnúť (mapa~@map:pacifik). Zostúpime ku káblu na dne Ochotského mora, ktorý roky počúvali americkí potápači, kým ich nepredal zadlžený analytik. Napokon sa presunieme do Baltského mora, kde v septembri 2022 vybuchli plynovody Nord Stream a kde kotvy lodí odvtedy trhajú káble, a pozrieme sa, čo o tom zistili vyšetrovatelia a súdy.

#mapa(
  image("../obrazky/ch28/28-08-mapa-pacifik.svg", width: 100%),
  [Severný Tichý oceán: miesto, kde sa v marci 1968 potopila K-129, cesta lode Hughes Glomar Explorer z Long Beach v lete 1974, stanice Adak a Point Sur, ktoré zachytili zvuk potápajúcej sa ponorky, a Ochotské more, kde Američania odpočúvali sovietsky kábel. Poloha vraku je približná. Vlastná mapa, podklad Natural Earth],
  placement: auto,
) <map:pacifik>

#minitoc

== Hlasy oceánu

Svetlo sa vo vode stráca po niekoľkých desiatkach metrov, rádiové vlny ešte skôr. Zvuk však voda vedie lepšie ako vzduch, a v oceáne je navyše vrstva, v ktorej sa šíri neuveriteľne ďaleko. Počas druhej svetovej vojny ju objavili americkí geofyzici Maurice Ewing a J.~Lamar Worzel z Kolumbijskej univerzity a nezávisle od nich sovietsky fyzik Leonid Brechovskich. Ewing a Worzel v roku 1944 spustili do mora hydrofón, podvodný mikrofón, z výskumnej plachetnice a druhá loď odpaľovala nálože čoraz ďalej. Výbuchy počuli až zo vzdialenosti asi tisíc šesťsto kilometrov. Vrstve sa začalo hovoriť zvukový kanál, v angličtine SOFAR.

#do-slovnika("hydrofón")[podvodný mikrofón; zachytáva zvuky v mori, napríklad hluk lodných skrutiek a strojov ponoriek.]

#ako-to-funguje[
  Zvuk sa vo vode šíri tým rýchlejšie, čím je voda teplejšia a čím väčší tlak na ňu pôsobí. Pri hladine je voda teplá, a preto zvuk letí rýchlo. Smerom nadol sa ochladzuje a zvuk spomaľuje, no v istej hĺbke, v miernych zemepisných šírkach okolo jedného kilometra, už teplota ďalej neklesá a začne prevládať rastúci tlak, takže zvuk sa smerom ku dnu zase zrýchľuje. V tejto hĺbke je zvuk najpomalší. Vlna, ktorá z nej vybočí nahor alebo nadol, sa ohne späť, podobne ako sa svetlo ohýba v optickom vlákne, a nikdy nenarazí na hladinu ani na dno, kde by stratila energiu. Hlboké tóny tak v kanáli prejdú tisíce kilometrov. Hydrofón položený v tejto hĺbke na podmorský svah počuje do vzdialenosti stoviek až tisícov kilometrov. Kto zachytí ten istý zvuk na dvoch či troch miestach, z rozdielov v smere alebo v čase príchodu vypočíta, odkiaľ prišiel.
]

Námorníctvo ho najprv chcelo využiť na záchranu ľudí. Zostrelený pilot, ktorý pristál na mori, mal hodiť do vody malú bombu, ktorá vybuchla v hĺbke kanála, a pobrežné stanice mali podľa času, keď výbuch zachytili, určiť, kde ho treba hľadať. Námorníctvo si však rýchlo uvedomilo, že to, čo funguje pre trosečníka, funguje aj pre ponorku. Sovietsky zväz mal na konci 40. rokov veľkú flotilu dieselových ponoriek a v roku 1949 požiadalo americké námorníctvo vedcov, aby vymysleli, ako ich nájsť. Skupina pod vedením Massachusettského technologického inštitútu odporučila dávať na boj proti ponorkám desať miliónov dolárov ročne a okrem iného počúvať nízke tóny vo zvukovom kanáli.

Zákazku dostala telefónna spoločnosť AT&T so svojimi Bellovými laboratóriami a nebola to náhoda. Systém sa skladal z rovnakých vecí ako medzinárodné telefónne spojenie: z káblov na morskom dne, zosilňovačov a pobrežných staníc. Pri analýze zvuku pomohol prístroj, ktorý Bellove laboratóriá vyvinuli na skúmanie ľudskej reči. Nové tu nebolo ani tak zariadenie, ako skôr poznanie oceánu. V roku 1951 položili na dno pri ostrove Eleuthera na Bahamách skúšobné pole so šiestimi hydrofónmi, o rok neskôr pole dlhé tristo metrov so štyridsiatimi hydrofónmi, a keď sa ukázalo, že sa ním dá sledovať ponorka, objednávky rástli. V 50. rokoch vznikla reťaz staníc od Nového Škótska po Barbados a ďalšie na tichomorskom pobreží (mapa~@map:atlantik). Systém dostal meno SOSUS, z anglického _Sound Surveillance System_, čiže systém zvukového sledovania.

#mapa(
  image("../obrazky/ch28/28-07-mapa-atlantik.svg", width: 100%),
  [Severný Atlantik: niektoré pozorovacie stanice SOSUS a priechod GIUK medzi Grónskom, Islandom a Britániou, ktorým museli sovietske ponorky zo Severného loďstva preplávať do Atlantiku. Trasa ponoriek je schematická. Vlastná mapa, podklad Natural Earth],
  placement: auto,
) <map:atlantik>

Utajený bol celý systém vrátane mena a stavba sa robila pod krycím názvom Caesar. Stanice na pobreží sa volali námorné zariadenia a oficiálne slúžili na oceánografický výskum. Velenia, ktorým podliehali, sa volali Oceánske systémy, a vojaci, ktorí v nich slúžili, nosili označenie oceánsky technik. Dovnútra sa dostali len ľudia s osobitnou previerkou a zariadenia v nich inštalovali technici firmy Western Electric, ktorí ju tiež mali. Ani vlastné loďstvo nevedelo, odkiaľ správy o sovietskych ponorkách prichádzajú. Dostávalo ich v strohej podobe, ktorá zdroj neprezrádzala, a mnohí námorníci roky netušili, akú úlohu systém má. Verejne ju námorníctvo priznalo až v roku 1991.

#figure(
  placement: auto,
  image("../obrazky/ch28/28-06-pracovisko.png", width: 80%),
  caption: [Pracovisko pobrežnej stanice SOSUS: rady prístrojov, ktoré zapisovali lofargramy. Americké námorníctvo, CC0],
) <fig:pracovisko>

Na staniciach sa more ani tak nepočúvalo, ako skôr čítalo (obrázok~@fig:pracovisko). Hydrofóny posielali zvuk do prístrojov, ktoré ho rozložili na jednotlivé tóny a zapisovali na pás elektrostatického papiera, podobného tomu, na ktorý kreslia hĺbku dna lodné echoloty. Výsledku sa hovorilo lofargram (obrázok~@fig:lofargram). Hluk oceánu na ňom vytvoril sivé pozadie a stroje ponorky, ktoré sa točia stále rovnako rýchlo, čiary s presnými frekvenciami. Každý typ ponorky mal vlastný vzor, akoby podpis, a operátori sa ho učili rozpoznávať ako ornitológ hlasy vtákov. Problém bol, že na začiatku nemali s čím porovnávať. Prvé stanice začali pracovať skôr, než niekto vedel, ako znie sovietska ponorka pod vodou.

#figure(
  placement: auto,
  image("../obrazky/ch28/28-03-lofargram.png", width: 55%),
  caption: [Výrez z lofargramu. Hluk oceánu tvorí sivé pozadie, zvislé čiary sú tóny strojov, ktoré sa točia stále rovnako rýchlo. Zdroj: Wikimedia Commons, CC0],
) <fig:lofargram>

Pomohla až kubánska kríza, keď v októbri 1962 vyhlásili Američania okolo Kuby námornú blokádu a lodná doprava v okolitých vodách na čas takmer utíchla. Operátori SOSUS si na lofargramoch všimli nezvyčajné záznamy a lietadlá, ktoré vyslali na miesto, našli sovietske ponorky, ktoré sa pri hladine dobíjali s vysunutou dýchacou trubicou. Odvtedy vedeli, ako takáto ponorka znie, hoci niektorí odborníci pochybovali ešte rok či dva. SOSUS si potom zostavil knižnicu podpisov, z ktorej čerpalo celé americké námorníctvo. Už predtým, 6.~júla 1962, zaznamenala stanica na Barbadose, na druhom konci oceánu, prvú sovietsku jadrovú ponorku, ktorá sa západne od Nórska predierala do Atlantiku. Sovietske Severné loďstvo malo základne pri Murmansku a do Atlantiku sa jeho ponorky dostávali cez priechod medzi Grónskom, Islandom a Britániou, ktorému sa podľa začiatočných písmen v angličtine hovorí GIUK. V roku 1966 pribudla stanica na Islande a priechod GIUK mali Američania odvtedy pod dohľadom zblízka.

Utajenie viedlo aj k omylom, ktoré dnes pôsobia komicky. V roku 1962 zachytila stanica na aljašskom ostrove Adak neznámu ponorku pri sovietskej základni Petropavlovsk na Kamčatke a hlásenie o nej putovalo velením nahor, kým ho nezastavilo velenie amerických ponoriek v Tichomorí. Ponorka bola americká a robila pri Petropavlovsku tajnú prácu, o ktorej operátori nesmeli vedieť. V roku 1973 sa to takmer zopakovalo a omyl odhalil až civilný odborník, ktorý ten zvuk poznal. Keď ponorka napokon vplávala na Adak pre chorého námorníka, jej lodný denník sa so záznamami stanice zhodoval. Velitelia amerických ponoriek si zase dlho mysleli, že ich SOSUS nepočuje, hoci SOSUS sledoval ponorku George Washington na ceste cez Atlantik už v roku 1961.

== Tichšia ponorka

SOSUS fungoval len dovtedy, kým boli sovietske ponorky hlučné. Každá ponorka hučí: točia sa v nej čerpadlá, motory a turbíny a skrutka víri vodu. Keď Američania zistili, že SOSUS počuje aj ich vlastné ponorky, začali ich sústavne stíšovať, a v tichu boli pred Sovietmi dlho napred. V tejto výhode sa skrývalo aj ich veľké tajomstvo, a kto ho poznal, mohol ho predať.

Predal ho John Walker, radista amerického námorníctva, ktorý od roku 1967 do roku 1985 dodával KGB šifrovacie kľúče a prezradil jej aj to, ako pracuje SOSUS. Od neho sa Sovieti dozvedeli, že Američania sledujú ich ponorky podľa hluku, ktorý vydávajú ich lodné skrutky. Vedieť, čo vás prezrádza, je však len polovica. Skrutka, ktorá ide vodou potichu, musí mať lopatky so zložitým zakrivením, vyrobené s presnosťou, na akú sovietske stroje nestačili. Potrebovali frézy, ktoré vedia obrábať kov naraz vo viacerých osiach, a tie sa do sovietskeho bloku nesmeli vyvážať.

Na Západe nad tým bdel výbor COCOM, ktorý určoval, čo sa nesmie predávať komunistickým krajinám. Japonská firma Toshiba Machine, dcérska spoločnosť koncernu Toshiba, napriek tomu v rokoch 1982 až 1984 cez obchodnú firmu, ktorá patrila skupine Itočú, dodala do Sovietskeho zväzu osem veľkých fréz s riadením v deviatich osiach. Na vývoznom povolení stálo, že ide o oveľa jednoduchší sústruh, a japonské ministerstvo, ktoré vývoz kontrolovalo, podvod nespoznalo. Počítačové riadenie k frézam dodala nórska zbrojovka Kongsberg. Na konci roka 1986 o tom americkú vládu informoval zamestnanec obchodnej firmy a Pentagón usúdil, že práve tieto stroje pomohli sovietskym ponorkám tak nápadne stíšiť skrutky.

Aféra prepukla na jar 1987. Japonská polícia prehľadala sídlo Toshiby Machine a zatkla dvoch manažérov. Súd v Tokiu ich v marci 1988 odsúdil na desať mesiacov a na rok väzenia podmienečne a firmu na pokutu dva milióny jenov, čo bolo vtedy asi pätnásťtisíc dolárov. Predseda aj prezident materského koncernu odstúpili. V Spojených štátoch to nestačilo a kongresmani pred novinármi rozbíjali kladivami rádiomagnetofóny a televízory Toshiba a Kongres schválil proti koncernu sankcie. Kongresman Duncan Hunter tvrdil, že americké ponorky odvtedy počujú sovietske len na polovičnú vzdialenosť a že náprava bude stáť tridsať miliárd dolárov. Japonský minister obchodu sa v júni 1988 vo Washingtone americkému ministrovi obrany oficiálne ospravedlnil.

Pre tajné služby z toho plynulo poučenie, ktoré sa odvtedy opakuje pri každom embargu: najcennejšia vojenská technika nemusí byť vojenská. Fréza, ktorá obrába lodnú skrutku, je obyčajný priemyselný stroj, a kto ju predá, nemusí ani vedieť, čo s ňou kupujúci urobí. Sovieti si navyše nemuseli kradnúť plány. Stačilo im kúpiť nástroj, ktorým sa tichá skrutka vyrába.

#film-box("Hon na Červený október (1990)")[
  Tom Clancy pracoval ako poisťovací agent vo firme rodiny svojej vtedajšej manželky, keď v roku 1984 vydal v námornom vydavateľstve svoj prvý román _Hon na Červený október_. Rozpráva o sovietskom kapitánovi Markovi Ramiusovi, ktorý chce s najnovšou ponorkou triedy Tajfún prebehnúť na Západ. Ponorka má tajný „húsenicový“ pohon, ktorý ju robí takmer nepočuteľnou, a sonarista na americkej ponorke Dallas zachytí zvláštny zvuk, ktorý najprv vôbec nepokladá za ponorku. Kniha je plná techniky a spomína aj zvukový kanál. Prezident Ronald Reagan ju verejne chválil a z neznámeho autora sa stal autor bestsellerov. Film Johna McTiernana so Seanom Connerym a Alecom Baldwinom prišiel do kín v marci 1990 a získal Oscara za strih zvukových efektov, čo k príbehu o počúvaní pristane. Skutočné ponorky nijaký húsenicový pohon nemali. Román však vystihol podstatu podmorskej vojny, v ktorej vyhráva tichší a ten, kto lepšie počúva. Keď vyšiel, stáli už v sovietskych závodoch frézy z Japonska.
]

== Ponorka, ktorá zmizla

Zo základne Rybačij pri Petropavlovsku na Kamčatke vyplávala 24.~februára 1968 sovietska ponorka K-129 (obrázok~@fig:k129). Bola to dieselelektrická ponorka triedy, ktorú NATO volalo Golf~II, a vo vysokej veži niesla tri balistické rakety s jadrovými hlavicami. Mala na palube deväťdesiatosem mužov a mala sa hlásiť, keď prekročí 180. poludník a keď dorazí do určenej oblasti. Nehlásila sa ani raz. V treťom marcovom týždni ju veliteľstvo vyhlásilo za nezvestnú a na more vyrazili lietadlá a lode. Pátrali na trase, kadiaľ ponorky tejto triedy zvyčajne chodili na hliadku.

#figure(
  placement: auto,
  image("../obrazky/ch28/28-05-k129.jpg", width: 75%),
  caption: [Ponorka K-129 s číslom 722 na veži, ktoré niesla aj na poslednej plavbe. Vo vysokej veži boli šachty na tri rakety. Fotografia CIA, voľné dielo],
) <fig:k129>

Na pátranie sa pozerali aj Američania. Námorná rozviedka si všimla, že sa sovietske lode v severnom Pacifiku správajú nezvyčajne, a usúdila, že Sovieti stratili ponorku. Sovieti nemali nič podobné ako SOSUS a nevedeli, kde hľadať. Američania mali záznamy hydrofónov z celého oceánu.

#co-by-ste-usudili[
  Je jar 1968. Sovietske lietadlá a lode už niekoľko týždňov krúžia po severnom Pacifiku a vy tušíte, že hľadajú stratenú ponorku. V archíve máte kilometre lofargramov zo všetkých staníc na Aljaške, na Havaji a na americkom pobreží. Nikto však na nich nič nápadné neohlásil. Ako by ste v nich ponorku hľadali?
]

Analytici sa nepozerali na podpis ponorky, ale na udalosť. Ponorka, ktorá klesne pod najväčšiu hĺbku, akú vydrží jej trup, sa zrúti dovnútra a vydá krátky, mohutný zvuk, ktorý zvukový kanál donesie ďaleko. Stanica Point Sur na kalifornskom pobreží, južne od Monterey, takýto zvuk našla v záznamoch z 8.~marca 1968. Keď poznali presný čas, našli ho aj stanica Adak na Aleutách a ďalšie stanice SOSUS, a tiež štyri stanice letectva, ktoré odhaľovali skúšky jadrových zbraní. Podľa smerov, z ktorých zvuk prišiel na päť z nich, určila námorná rozviedka miesto s presnosťou asi na desať kilometrov. Bolo to neďaleko dátumovej hranice, približne na 40.~rovnobežke, stovky kilometrov od miesta, kde hľadali Sovieti. Oceán je tam hlboký vyše päť kilometrov.

Zvuk však neprezradí, v akom stave vrak je, a na to, aby ho Američania uvideli, malo námorníctvo jedinú vhodnú loď, jadrovú ponorku Halibut, ktorú prestavalo na hľadanie predmetov na dne. Za ňou sa na kábli dlhom niekoľko kilometrov vliekla „ryba“, takmer štvormetrový nosič kamier, svetiel a sonaru, ktorý vydržal tlak vo veľkých hĺbkach. V lete 1968 vyplávala Halibut (obrázok~@fig:halibut) z Pearl Harbor a po troch týždňoch hľadania vrak našla. Ďalšie týždne ho fotografovala zo všetkých strán a vraj urobila vyše dvadsaťtisíc záberov. Pre porovnanie: americkú jadrovú ponorku Scorpion, ktorá sa v tom istom roku stratila v Atlantiku, hľadalo námorníctvo takmer päť mesiacov.

#figure(
  placement: auto,
  image("../obrazky/ch28/28-02-halibut.jpg", width: 90%),
  caption: [Jadrová ponorka Halibut pri moste Golden Gate v San Franciscu, už po prestavbe na špeciálne úlohy. Americké námorníctvo, voľné dielo],
) <fig:halibut>

Fotografie putovali k analytikom CIA, ktorí sa učili čítať snímky z lietadiel U-2. Ponorka ležala na dne rozbitá, no podľa nich bola dobrá šanca, že jedna z troch rakiet ostala vo svojej šachte celá. Na dne teda ležala sovietska balistická raketa s jadrovou hlavicou, možno aj šifrovacie stroje a kódy, a Sovieti nevedeli kde.

Príčinu potopenia vysvetľujú rôzni autori rozlične. Sovietske námorníctvo usúdilo, že pri plavbe tesne pod hladinou s vysunutou dýchacou trubicou klesla pod bezpečnú hĺbku a voda ju zaplavila. Iní hľadali príčinu vo výbuchu vodíka z batérií alebo v zrážke s americkou ponorkou. V tom istom roku zmizli ešte tri ponorky: izraelská Dakar, francúzska Minerve a americký Scorpion, ktorého vrak tiež pomohol nájsť SOSUS.

== Najdrahšia krádež

V roku 1970 navrhli minister obrany Melvin Laird a poradca pre národnú bezpečnosť Henry Kissinger, aby Spojené štáty K-129 vyzdvihli. Prezident Richard Nixon súhlasil. Úloha nepripadla námorníctvu, ale CIA, aby operácia ostala úplne tajná a navonok s ňou štát nemal nič spoločné. Agentúra na ňu zriadila osobitné oddelenie, ktoré viedol John Parangosky, a projektu dala krycí názov Azorian. Novinári mu neskôr hovorili Jennifer, no to bol len názov bezpečnostného režimu, v ktorom sa projekt utajoval.

Nikto dovtedy nevytiahol z hĺbky päť kilometrov nič podobné a celá loď sa musela postaviť tak, aby to nikto nevidel. CIA sa obrátila na firmu Global Marine, ktorá mala skúsenosti s vrtaním do morského dna, a tá navrhla loď s vrtnou vežou a s veľkým dokom v strede trupu, takzvaným mesačným bazénom, ktorý sa dal zospodu otvoriť a zatvoriť. Chápadlo sa malo spustiť cez dok na rúrach ako vrták, zachytiť ponorku a vtiahnuť ju do doku. Celé vyzdvihovanie sa tak dialo pod hladinou, mimo pohľadu lodí, lietadiel aj satelitov. Loď postavila lodenica pri Philadelphii, chápadlo zostrojila firma Lockheed a ako vlastník sa uviedol Howard Hughes, ktorého firmy už predtým pracovali pre armádu a ktorý súhlasil, že požičia svoje meno. Výstredný miliardár, ktorý sa roky neukazoval na verejnosti, bol ideálny majiteľ, pretože sa od neho čakalo čokoľvek, a príbeh o ťažbe mangánových hrúd z oceánskeho dna znel dosť vedecky na to, aby mu ľudia uverili. Bol taký presvedčivý, že sa ťažbou z dna potom začali vážne zaoberať aj iní.

#do-slovnika("krycia firma")[skutočná alebo naoko fungujúca firma, za ktorou tajná služba skrýva svoju činnosť, peniaze či ľudí.]

Hughes Glomar Explorer vyplávala z Long Beach v Kalifornii 20.~júna 1974 a 4.~júla dorazila na miesto. Práca sa ťahala vyše mesiaca a sovietske námorníctvo sa prišlo pozrieť. Remorkér a loď na sledovanie raketových skúšok krúžili okolo nej takmer dva týždne. Podľa článku, ktorý o operácii napísal pre interný časopis CIA jeden z jej účastníkov, sa vedúci misie 18.~júla obával, že by Sovieti mohli na loď vysadiť ľudí z vrtuľníka, a dal heliport zatarasiť debnami. Posádka sa mala pripraviť na zničenie tajných materiálov, keby sa Sovieti pokúsili vystúpiť na palubu, a skupina, ktorá mala dovtedy brániť riadiacu miestnosť, bola v pohotovosti, hoci zbrane nedostala. Sovieti sa o nič nepokúsili. Ako sa po roku 1991 ukázalo, Moskva mala varovanie, že CIA chystá nejakú vyzdvihovaciu operáciu, no velenie námorníctva pokladalo za nemožné, aby niekto vytiahol ponorku z takej hĺbky.

Chápadlo ponorku zachytilo a zdvihlo zo dna. Na ceste nahor sa však zlomilo niekoľko jeho pazúrov, podľa niektorých účastníkov preto, že boli z ocele veľmi pevnej, ale krehkej, a asi tridsať metrov ponorky aj s vežou, v ktorej boli rakety, sa vrátilo na dno. Do doku vtiahli len prednú časť, dlhú asi dvanásť metrov. Podľa neskorších správ v nej boli dve torpéda s jadrovými hlavicami a telá šiestich sovietskych námorníkov. Pre rádioaktívne znečistenie ich v septembri 1974 pochovali na mori v oceľovej schránke s vojenskými poctami a obrad natočili. Záznam odovzdal riaditeľ CIA Robert Gates v roku 1992 v Moskve ruskej vláde.

#mytus[
  Podľa knihy Kennetha Sewella _Red Star Rogue_ (2005) vyzdvihla CIA v skutočnosti takmer celú ponorku aj s posádkou a príbeh o zlomenom chápadle bol len ďalšie krytie. Hovorí sa to dodnes, pretože CIA o tom, čo vytiahla, oficiálne mlčí. Tri muži, ktorí navrhli zdvíhacie zariadenie a chápadlo a počas operácie boli na palube, však v dokumentárnom filme z roku 2009 potvrdili, že loď vyzdvihla iba prednú časť ponorky. Michael White a Norman Polmar, ktorí v roku 2010 vydali o projekte knihu, k ich svedectvám pridali čiernobiely záznam samotného vyzdvihovania. Ľudia, ktorí stáli pri chápadle, hovoria o dvanástich metroch.
]

Druhá výprava, ktorá mala vyzdvihnúť zvyšok, sa neuskutočnila. Vo februári 1975 uverejnil denník _Los Angeles Times_ krátku správu o tajnej operácii CIA, v marci o nej v rozhlase hovoril novinár Jack Anderson a 19.~marca uverejnil podrobný článok Seymoura Hersha _The New York Times_. Hersh mal informácie už v roku 1974, no riaditeľ CIA William Colby ho presvedčil, aby počkal, kým operácia potrvá. V deň, keď článok vyšiel, sa prezident Gerald Ford radil s kabinetom, čo robiť. Minister obrany James Schlesinger chcel úspech aspoň čiastočne priznať. Colby bol proti a pripomenul, ako dopadlo priznanie letov U-2 v roku 1960. Vláda mlčala.

Novinárka Harriet Ann Phillippiová potom požiadala CIA podľa zákona o slobodnom prístupe k informáciám o dokumenty, ktoré by ukázali, ako agentúra presviedčala noviny, aby o lodi nepísali. CIA jej 21.~mája 1975 odpovedala listom, ktorý vošiel do dejín.

#z-pramena[Odpoveď CIA novinárke Harriet Ann Phillippiovej z 21. mája 1975, vlastný preklad][
  Pán Duckett rozhodol, že v záujme národnej bezpečnosti nemožno účasť vlády Spojených štátov na činnosti, ktorej sa vaša žiadosť týka, ani potvrdiť, ani poprieť. Rozhodol preto, že skutočnosť, či existujú, alebo neexistujú materiály či dokumenty, ktoré by prezradili akékoľvek spojenie CIA s činnosťou lode Glomar Explorer alebo jej záujem o ňu, je náležite utajená ako tajná.
]

Phillippiová sa súdila, no súdy dali agentúre napokon za pravdu. Odpovedi „nemôžeme potvrdiť ani poprieť“ sa odvtedy podľa lode hovorí glomarovská. CIA k nej mala presný dôvod: Sovieti nesmeli zistiť, čo Američania vedia a čo nevedia, a list, ktorý by povedal „áno, taká operácia bola, no podrobnosti sú tajné“, by im povedal veľa.

#pojem-box("glomarovská odpoveď", slovnik: [úradná odpoveď „nemôžeme potvrdiť ani poprieť“, ktorou úrad odmietne priznať aj samotnú existenciu požadovaných dokumentov; podľa lode Glomar Explorer.])[
  Úrad, ktorý dostane žiadosť o dokumenty, zvyčajne musí povedať, či ich má, aj keď ich obsah nesmie vydať. Glomarovská odpoveď ide o krok ďalej: úrad ani nepotvrdí, ani nepoprie, že také dokumenty existujú. Používa sa vtedy, keď by už samotné „áno“ alebo „nie“ niečo prezradilo, napríklad že sa niekto vyšetruje alebo že nejaká operácia prebehla. Súdy ju v Spojených štátoch uznávajú, ak úrad dokáže vysvetliť, prečo je potrebná. Keď CIA v roku 2014 založila konto na sieti Twitter, jej prvý príspevok znel: „Nemôžeme potvrdiť ani poprieť, že je to náš prvý tweet.“
]

Projekt Azorian stál podľa rôznych odhadov päťsto až osemsto miliónov vtedajších dolárov a čo presne priniesol, CIA nezverejnila. Loď, ktorú si naň postavila, bola po prezradení na nič. Štátna správa ju v roku 1976 ponúkla na prenájom a z ponúk, ktoré prišli, bola jedna od vysokoškolského študenta z Nebrasky na dva doláre. Od roku 1977 stála v rezervnej flotile v Kalifornii, no už v roku 1978 si ju prenajalo konzorcium, v ktorom boli aj ropné firmy Standard Oil a Shell, a skúšalo s ňou v Tichom oceáne prototyp zariadenia na ťažbu mangánových hrúd. Krytie, ktoré si CIA vymyslela, sa tak na chvíľu stalo skutočnosťou, a jednu skutočnú hrudu z oceánskeho dna má dnes CIA vo svojom múzeu (obrázok~@fig:hruda). Neskôr loď prestavali na vrtnú loď a osemnásť rokov vŕtala ropné vrty od Mexického zálivu po Indiu. V roku 2015 ju rozobrali na šrotovisku v Číne.

#figure(
  placement: auto,
  image("../obrazky/ch28/28-04-hruda.jpg", width: 55%),
  caption: [Mangánová hruda, ktorú loď Glomar Explorer vyzdvihla z morského dna, zaliata do priehľadného plastu. Múzeum CIA, voľné dielo],
) <fig:hruda>

== Kábel na dne

Tri roky po tom, ako našla K-129, sa Halibut vybrala na ešte odvážnejšiu výpravu. Na začiatku 70. rokov sa Američania dozvedeli o kábli, ktorý ležal na dne Ochotského mora a spájal základňu jadrových ponoriek v Petropavlovsku s veliteľstvom Tichomorského loďstva vo Vladivostoku. Sovietsky zväz pokladal Ochotské more za svoje výsostné vody, cudzie lode doň nesmeli a na jeho dne ležali hydrofóny. V októbri 1971 sa Halibut napriek tomu prekradla dnu.

Na palube mala komoru pre potápačov, ktorí pracovali takzvaným saturačným potápaním: dýchali zmes plynov s héliom a ich telá sa plynom nasýtili, takže sa nemuseli po každom ponore pomaly vynárať, ale len raz, na konci práce. Pre okolie bola komora maskovaná ako maketa záchrannej ponorky a peniaze na ňu tajne presunuli z programu, ktorý mal zachraňovať posádky potopených ponoriek. Potápači našli kábel v hĺbke asi stodvadsať metrov a pripevnili k nemu zariadenie dlhé šesť metrov. Kábel neprerezali ani nenavŕtali. Zariadenie ho len objalo a zachytávalo elektromagnetické pole, ktoré okolo neho vytváral prúd s hovormi, takzvanou indukciou. Keby Sovieti kábel vytiahli na opravu, zariadenie sa malo samo oddeliť a ostať na dne. Operácia dostala krycí názov Ivy Bells.

#figure(
  placement: auto,
  image("../obrazky/ch28/28-11-potapaci-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: americkí potápači pripevňujú odpočúvacie zariadenie ku káblu na dne Ochotského mora, nad nimi ponorka Halibut. Skutoční potápači pracovali v hĺbke asi 120~metrov v úplnej tme a namiesto starých mosadzných prilieb mali výstroj na dýchanie zmesi plynov s héliom. Ilustrácia vytvorená umelou inteligenciou],
) <fig:potapaci-ai>

#karta-pristroja(
  [Odpočúvacie zariadenie Ivy Bells],
  krajina: [Spojené štáty (námorníctvo, NSA, CIA)],
  autor: [americké námorníctvo a NSA, neskoršie verzie Bellove laboratóriá],
  pouzivany: [1971 – 1981 na kábli v Ochotskom mori, neskôr podobné zariadenia aj inde],
  rozmery: [dĺžka asi 6~m],
  napajanie: [neskoršie verzie rádioizotopovým generátorom, ktorý vydržal roky],
  dosah: [zachytávalo hovory jedného kábla indukciou, bez narušenia jeho obalu],
  odhalenie: [prezradil ho bývalý analytik NSA Ronald Pelton v roku 1980; Sovieti ho vyzdvihli v roku 1981],
)

Väčšina posádky nesmela vedieť, prečo plávajú do Ochotského mora. Dostala vysvetlenie, že majú zo dna vyzbierať trosky novej sovietskej protilodnej rakety, ktorú Sovieti skúšali na strelnici v tejto oblasti. Krytie malo jednu zvláštnosť: bolo pravdivé. Potápači naozaj vyzbierali vyše dvoch miliónov úlomkov, z ktorých najväčší nemal ani pätnásť centimetrov, a v Námornom výskumnom laboratóriu raketu poskladali. Zistili, že ju navádza len radar, a nie infračervené čidlo, ako sa obávali.

Raz za mesiac sa potápači ku káblu vrátili, vybrali nahrávky a vložili nové pásky. Nahrávky putovali do NSA a prvé z nich priniesli prekvapenie. Sovieti boli o bezpečnosti kábla takí presvedčení, že sa v ňom väčšinou rozprávali bez šifrovania. Americkí analytici tak roky počúvali, ako sa dôstojníci Tichomorského loďstva rozprávajú o ponorkách, ktoré nosili jadrové rakety. Neskôr sa podobné zariadenia, ktoré už navrhli Bellove laboratóriá, objavili aj na iných sovietskych kábloch. Napájal ich malý rádioizotopový generátor, aký sa používa vo vesmírnych sondách, a záznam vydržal rok.

Ivy Bells napokon neprezradili sovietske hydrofóny, ale človek z vlastných radov. Ronald Pelton bol analytik NSA, ktorý sa v letectve naučil po rusky a v agentúre roky pracoval na sovietskych správach. Mal dlhy, v roku 1979 vyhlásil osobný bankrot a z NSA odišiel. V januári 1980 zatelefonoval na sovietske veľvyslanectvo vo Washingtone a dohodol si stretnutie. FBI telefón veľvyslanectva odpočúvala a vedela, že niekto príde, no nestihla ho pri vstupe identifikovať. Pelton nemal ani jediný dokument. Mal výbornú pamäť.

#karta-agenta(
  [Ronald Pelton],
  skutocne-meno: [Ronald William Pelton],
  zil: [1941 – 2022],
  povolanie: [analytik NSA (do roku 1979), potom rôzne zamestnania mimo tajných služieb],
  pracoval-pre: [KGB (1980 – 1983)],
  motiv: [peniaze; mal dlhy a v roku 1979 vyhlásil bankrot],
  ako-ho-odhalili: [prezradil ho prebehlík z KGB Vitalij Jurčenko a FBI spoznala jeho hlas z nahrávky telefonátu na sovietske veľvyslanectvo],
  koniec: [v roku 1986 odsúdený na tri doživotia, prepustený v roku 2015],
)

Na veľvyslanectve sa s ním rozprával dôstojník KGB Vitalij Jurčenko. Neskôr sa Pelton dvakrát stretol s ľuďmi z KGB vo Viedni, v rezidencii sovietskeho veľvyslanca, a v rozhovoroch, ktoré niekedy trvali osem hodín denne, odpovedal na ich otázky. Za všetko dostal asi tridsaťpäťtisíc dolárov. V roku 1981 ukázali americké satelity nad miestom odpočúvania sovietske lode vrátane záchrannej. Ponorka Parche, ktorá tam potom zamierila, zariadenie nenašla. Sovieti ho vyzdvihli a ešte koncom 90. rokov ho vystavovali v moskovskom Múzeu Veľkej vlasteneckej vojny.

Kto Američanov zradil, sa zistilo až v roku 1985, keď Jurčenko utiekol na Západ. Spomenul si, že v roku 1980 hovoril s ryšavým bývalým analytikom NSA. FBI prezrela osobné spisy agentúry, vybrala ryšavých analytikov a porovnávala ich hlasy s nahrávkou telefonátu z januára 1980. Pri Peltonovi sa zhodoval. Agenti ho potom niekoľko týždňov sledovali a odpočúvali mu auto aj dom, no nenašli nič. Rozhodli sa preto, že ho pozvú na rozhovor a pustia mu nahrávku. Pelton napokon priznal, že Rusom odpovedal na otázky za peniaze. V roku 1986 ho súd odsúdil na tri doživotia, ktoré si odpykával súčasne, a pokutu sto dolárov. Keďže ho súdili podľa starších pravidiel, ktoré ešte dovoľovali podmienečné prepustenie, vyšiel z väzenia v novembri 2015. Operáciu, do ktorej námorníctvo vložilo ponorky, potápačov a roky práce, predal Pelton vraj za päťtisíc dolárov, a prezradil ho telefonát, ktorý si FBI nahrala skôr, ako vôbec vošiel na veľvyslanectvo.

== Plynovod pri Bornholme

Studená vojna sa skončila a ponorky prestali byť najväčšou starosťou tých, čo počúvali more. Na dne však pribúdali iné veci: káble, ktoré prenášajú internet a elektrinu, a plynovody. Jeden z nich, Nord Stream, viedol po dne Baltského mora z Ruska do Nemecka a v septembri 2022 sa stal miestom činu (mapa~@map:balt).

#mapa(
  image("../obrazky/ch28/28-09-mapa-balt.svg", width: 100%),
  [Baltské more: plynovody Nord Stream (trasa len schematicky) a miesta výbuchov 26.~septembra 2022 pri Bornholme s časom prvých otrasov, cesta jachty Andromeda podľa správ médií o nemeckom vyšetrovaní a poškodené káble a plynovod z rokov 2023 a 2024. Vlastná mapa, podklad Natural Earth],
  placement: auto,
) <map:balt>

Nord Stream mal dve vetvy a každá z nich dve rúry z ocele hrubej niekoľko centimetrov, obalené betónom. V septembri 2022 nimi plyn netiekol. Nord Stream~2 bol dokončený rok predtým, no Nemecko zastavilo jeho spustenie vo februári 2022, keď Rusko uznalo odtrhnuté republiky na východe Ukrajiny, dva dni pred inváziou. Cez Nord Stream~1 zastavil ruský Gazprom dodávky na konci augusta pre údajnú údržbu. Rúry však boli plné plynu pod vysokým tlakom.

V noci na 26.~septembra 2022 o druhej hodine a troch minútach zaznamenal seizmograf na dánskom ostrove Bornholm otras s magnitúdou 2,3. Večer o siedmej a troch minútach prišiel ďalší. Zachytili ich stanice vo Švédsku, v Nemecku, vo Fínsku aj v Nórsku a seizmológovia hneď videli, že nejde o zemetrasenie, ale o výbuchy. Tlak v Nord Streame~2 klesol zo sto piatich na sedem barov. Dánska stíhačka našla juhovýchodne od Bornholmu miesto, kde voda vrela ako v hrnci, a neskôr pribudli ďalšie úniky severovýchodne od ostrova. Bublina na hladine mala na najväčšom z nich priemer asi kilometer. Poškodené boli tri zo štyroch rúr a všetky miesta ležali v medzinárodných vodách, v dánskej a švédskej výhradnej ekonomickej zóne. Do ovzdušia uniklo okolo stopäťdesiattisíc ton metánu, najviac, koľko kedy uniklo naraz.

#do-slovnika("výhradná ekonomická zóna")[pás mora do vzdialenosti 200 námorných míľ od pobrežia, v ktorom má pobrežný štát právo na ryby, ropu a iné bohatstvo; nie je to však jeho územie a lode v ňom plávajú slobodne.]

Švédska bezpečnostná služba v novembri 2022 oznámila, že na rúrach našla stopy výbušnín, a nazvala čin hrubou sabotážou. Švédsko, Dánsko aj Nemecko začali vyšetrovať každé zvlášť. Švédsko spoločný tím odmietlo, pretože by sa muselo deliť s informáciami, ktoré sa týkali jeho bezpečnosti. Rusko požadovalo vyšetrovanie pod hlavičkou OSN, no Bezpečnostná rada jeho návrh neprijala. Za hlasovali len Rusko, Čína a Brazília a ostatní sa zdržali.

Kým vyšetrovatelia pracovali, šírili sa teórie. Rusko obvinilo najprv Britániu, potom Spojené štáty. Vo februári 2023 napísal americký novinár Seymour Hersh, ten istý, ktorý v roku 1975 písal o Azoriane, na svojom blogu, že nálože počas námorného cvičenia v júni 2022 položili americkí potápači na príkaz Bieleho domu. Opieral sa o jediný anonymný zdroj. Biely dom to nazval úplnou fikciou, Nórsko, ktoré sa malo na operácii podieľať, nezmyslom, a nijaké vyšetrovanie jeho verziu nepotvrdilo. Iní ukazovali na Rusko. Dánske námorníctvo neskôr potvrdilo, že štyri dni pred výbuchmi pri mieste činu urobilo stodvanásť fotografií šiestich ruských vojnových lodí, medzi nimi záchrannej lode, ktorá nesie malú ponorku. Ruské lode tam však mohli byť aj na hliadke a nemeckí vyšetrovatelia sa podľa týždenníka _Der Spiegel_ skôr prikláňali k tomuto vysvetleniu.

Švédsko a Dánsko svoje vyšetrovania vo februári 2024 uzavreli bez toho, aby niekoho obvinili. Švédi uviedli, že vec nespadá pod ich súdnu právomoc, a Dáni, že nemajú základ na trestné stíhanie. Pokračovalo len vyšetrovanie nemeckého generálneho prokurátora, ktoré viedlo k plachetnici. Podľa nemeckých a ďalších médií si v septembri 2022 skupina so sfalšovanými pasmi prenajala v Rostocku pätnásťmetrovú jachtu Andromeda, zastavila sa s ňou na ostrove Rujana a na dánskom ostrovčeku Christiansø, asi dvadsať kilometrov od miesta výbuchov, a vyšetrovatelia na nej našli stopy výbušniny, ktoré sa zhodovali so stopami na plynovode. Experti pochybovali, či sa z takej jachty dá potápať do hĺbky sedemdesiat až osemdesiat metrov, a nemecká televízia ARD sa to s tou istou Andromedou pokúsila zopakovať, ale neuspela. V júni 2023 uverejnil denník _The Washington Post_ správu, že spravodajská služba jedného európskeho spojenca, podľa holandskej verejnoprávnej televízie holandská vojenská rozviedka, varovala CIA tri mesiace pred výbuchmi pred plánom ukrajinskej armády zaútočiť na plynovod. Ukrajina akúkoľvek účasť popiera.

Od roku 2024 vydávalo Nemecko európske zatykače. V auguste 2025 zatkla talianska polícia pri Rimini bývalého ukrajinského dôstojníka, ktorého nemeckí prokurátori pokladajú za veliteľa skupiny. Podľa zatykača ju tvorili kapitán, štyria potápači a odborník na výbušniny a v hĺbke sedemdesiat až osemdesiat metrov odpálili najmenej štyri nálože, každú s hmotnosťou štrnásť až dvadsaťsedem kilogramov. Taliansky najvyšší súd jeho vydanie najprv zablokoval a v novembri 2025 povolil. V Poľsku zatkli v septembri 2025 ďalšieho Ukrajinca, potápača, ale okresný súd vo Varšave ho v októbri prepustil a vydanie do Nemecka odmietol. Sudca uviedol, že Nemecko poslalo len veľmi všeobecné informácie a že aj keby sa skutok stal, išlo o vojenskú akciu v spravodlivej obrannej vojne proti krajine, ktorá napadla Ukrajinu, a navyše o ruský majetok v medzinárodných vodách. V auguste 2026 toho istého muža zadržali v Chorvátsku. Súd v Pule vydanie v septembri povolil, no chorvátsky odvolací súd koncom novembra 2026 jeho rozhodnutie zrušil a vec vrátil na nové konanie.

Proces s údajným veliteľom sa začal 14.~októbra 2026 pred Hanzovým vyšším krajinským súdom v Hamburgu. Spolková prokuratúra ho obžalovala okrem iného zo spôsobenia výbuchu, protiústavnej sabotáže a vojnového zločinu útoku na civilnú infraštruktúru a tvrdí, že konal s ďalšími vojakmi na príkaz ukrajinských štátnych orgánov, aby Rusko prišlo o peniaze z plynu, ktorými financuje vojnu. Obžalovaný účasť popiera a vypovedať odmieta. Jeho obhajcovia upozorňujú, že na jachte Andromeda sa nenašli jeho odtlačky prstov ani jeho DNA, a navrhli proces zastaviť, pretože by sa ich klient nemohol brániť bez porušenia vojenských rozkazov. Súd návrh zamietol. Pojednávania sú naplánované do februára 2027. K uzávierke tejto knihy nikoho za útok na Nord Stream neodsúdili a obžalovaný je pred zákonom nevinný.

Švajčiarska spoločnosť Nord Stream AG, ktorej väčšinu vlastní Gazprom, žalovala v Londýne poisťovne a žiadala vyše päťsto miliónov eur za zničené rúry Nord Streamu~1. Znalci oboch strán sa pred súdom zhodli, že rúry prerazili smerové nálože a že na jednom mieste nálož spadla vedľa rúry a len ju preliačila. V júli 2026 londýnsky Vysoký súd žalobu zamietol, pretože poistná zmluva sa nevzťahovala na škody spôsobené vojnou a ruská vojna proti Ukrajine bola podľa sudkyne podstatnou príčinou útoku. Kto nálože položil, či Rusko, Ukrajina, ukrajinská skupina konajúca bez vedomia štátu, alebo Spojené štáty, súd výslovne nerozhodol. Na posúdenie poistky to nebolo potrebné.

== Dno, na ktorom sa bojuje

Podmorské káble sa trhajú bežne. Ročne sa na svete poškodí asi dvesto z nich a takmer vždy za to môžu rybárske siete alebo kotvy, ktoré lode nechtiac vlečú po dne. V Baltskom mori sa však takéto nehody od roku 2023 začali množiť a štáty okolo neho ich vyšetrujú ako možné sabotáže. Pri Nord Streame vybuchli nálože, tu ide o obyčajné kotvy, a pri kotve sa najťažšie dokazuje, že ju niekto spustil úmyselne.

V októbri 2023 sa poškodil plynovod Balticconnector medzi Fínskom a Estónskom a s ním aj dátové káble. Fínska polícia vytiahla z dna pri plynovode kotvu a na plynovode našla farbu z nej. Vyšetrovatelia zistili, že kotva patrila kontajnerovej lodi Newnew Polar Bear plávajúcej pod vlajkou Hongkongu. Loď s fínskymi úradmi nespolupracovala a odplávala, Čína akúkoľvek úlohu odmietla a sľúbila spoluprácu.

V novembri 2024 sa v priebehu jedného dňa pretrhli dva dátové káble, jeden medzi Litvou a švédskym Gotlandom, ktorý niesol asi tretinu internetovej kapacity Litvy, a druhý medzi Fínskom a Nemeckom. Nad oboma miestami prešla v tom čase čínska nákladná loď Yi Peng 3, ktorá vyplávala z ruského prístavu Usť-Luga s hnojivom a na niekoľko hodín vypla vysielač, ktorý hlási jej polohu. Na zábere z dronu bolo vidieť, že má poškodenú kotvu. Dánske námorníctvo ju potom niekoľko týždňov strážilo v Kattegate, no zastaviť ju mohlo len so súhlasom Číny, pod ktorej vlajkou plávala. Prehliadku lode napokon v decembri viedli čínski vyšetrovatelia a Švédi, Nemci, Fíni a Dáni sa smeli len prizerať. Švédskeho prokurátora na palubu nepustili. O dva dni loď odplávala. Americké spravodajské služby podľa správ dospeli k záveru, že káble neprerezali úmyselne, a z poškodenia nikoho neobvinili.

Až pred súd sa dostal prípad tankera Eagle S. Na Prvý sviatok vianočný 2024 vliekol po dne Fínskeho zálivu kotvu asi deväťdesiat kilometrov a poškodil elektrický kábel Estlink~2 medzi Fínskom a Estónskom a štyri telekomunikačné káble. Tanker plával pod vlajkou Cookových ostrovov, viezol ruskú ropu a Európska únia ho zaradila do takzvanej tieňovej flotily, ktorou Rusko obchádza sankcie. Fínske úrady loď zadržali a prokuratúra obžalovala kapitána a dvoch dôstojníkov. Úmysel im nepripisovala. Tvrdila, že vedeli, v akom zlom stave je navijak kotvy, a zanedbali svoje povinnosti. Okresný súd v Helsinkách obžalobu v októbri 2025 odmietol, pretože Fínsko podľa neho nemá právomoc súdiť udalosť na lodi v medzinárodných vodách. Odvolací súd v Helsinkách v auguste 2026 jednomyseľne rozhodol opačne. Posádka totiž vliekla kotvu ďalej aj po tom, ako ju úrady vyzvali, aby ju skontrolovala, a keďže následky nastali vo Fínsku, fínsky súd ich súdiť môže. Vec vrátil okresnému súdu. Rozhodnutie zatiaľ nie je právoplatné a obžalovaní už vo Fínsku nie sú.

#do-slovnika("tieňová flotila")[staré tankery s nejasnými vlastníkmi a vlajkami, ktorými Rusko po roku 2022 prepravuje ropu mimo západných sankcií.]

Severoatlantická aliancia v januári 2025 vyslala do Baltského mora lode, lietadlá a drony, aby káble strážili, a misiu nazvala Baltic Sentry, čiže Baltská hliadka. Krajiny okolo Baltu sa tak učia to, čo Američania vedeli v 50. rokoch: dno treba počúvať a sledovať. Dnes však nestačí počúvať ponorky. Sledovať treba aj obyčajné nákladné lode a tankery, ktoré tadiaľ plávajú každý deň.

Pod hladinou sa tak za sedemdesiat rokov vystriedali počúvanie, krádež, zrada aj sabotáž, a všetky mali jedno spoločné. Čo je na dne, nevidno, a kto chce vedieť, čo sa tam stalo, musí sa spoliehať na nepriame stopy: na čiaru na lofargrame, farbu na kotve či otras na seizmografe na Bornholme.

More však tajné služby nepočúvali len hydrofónmi. Americké aj sovietske námorníctvo cvičili delfíny, a keď v apríli 2019 pripláva k nórskym rybárom krotká beluga s postrojom na kameru, stál na ňom nápis, že výstroj pochádza z Petrohradu. Tajné služby, ktoré sa naučili počúvať celý oceán, skúšali aj postupy, nad ktorými by inžinieri z Bellových laboratórií len krútili hlavou.

#na-cestach[
  Predmety z projektu Azorian vystavuje múzeum CIA v centrále agentúry v Langley. Do múzea sa bežný návštevník nedostane, no CIA časť zbierky ukazuje na svojom webe. Odpočúvacie zariadenie z Ochotského mora vystavovalo koncom 90. rokov Múzeum Veľkej vlasteneckej vojny v Moskve. Na dánsky ostrovček Christiansø, kde podľa správ zastavila jachta Andromeda, premáva loď z Bornholmu. Glomar Explorer už nenavštívite, rozobrali ju v roku 2015.
]

#na-zamyslenie[
  Glomarovská odpoveď „nemôžeme potvrdiť ani poprieť“ vznikla, aby Sovieti nezistili, čo Američania o ich ponorke vedia. Odvtedy ju úrady používajú aj pri žiadostiach občanov a novinárov, ktorí chcú vedieť, či ich štát sledoval. Je poctivejšia ako lož, alebo len pohodlnejšia? A kto by mal rozhodovať o tom, kedy úrad smie odmietnuť povedať aj to, či nejaký dokument vôbec existuje?
]

#zhrnutie[
  - Zvuk sa v oceáne šíri v *zvukovom kanáli* tisíce kilometrov. Američania na tom od 50. rokov postavili *SOSUS*, sieť hydrofónov na dne a pobrežných staníc, ktorá sledovala sovietske ponorky a bola tajná až do roku 1991.
  - Sovieti sa od Johna Walkera dozvedeli, že ich ponorky prezrádza hluk skrutiek. Frézy, ktoré im v rokoch 1982 – 1984 nelegálne dodali *Toshiba Machine* a *Kongsberg*, im pomohli vyrábať tichšie skrutky.
  - Sovietska ponorka *K-129* sa potopila 8. marca 1968. Sovieti ju nenašli, Američania ju určili podľa záznamov SOSUS a odfotografovali ponorkou Halibut.
  - V projekte *Azorian* sa ju CIA v roku 1974 pokúsila vyzdvihnúť loďou Hughes Glomar Explorer, maskovanou ako loď na ťažbu mangánu. Chápadlo sa zlomilo a na palubu sa dostala len predná časť ponorky. Odpoveď CIA novinárke dala meno *glomarovskej odpovedi*.
  - V operácii *Ivy Bells* americkí potápači od roku 1971 odpočúvali sovietsky vojenský kábel v Ochotskom mori. Prezradil ju bývalý analytik NSA *Ronald Pelton*, ktorý bol v roku 1986 odsúdený.
  - Plynovody *Nord Stream* poškodili 26. septembra 2022 výbuchy. Švédsko a Dánsko vyšetrovanie uzavreli bez obvinenia, v Hamburgu sa od októbra 2026 súdi bývalý ukrajinský dôstojník, ktorý vinu popiera. K uzávierke knihy nebol nikto odsúdený.
  - Káble a plynovody na dne Baltu poškodili v rokoch 2023 a 2024 kotvy lodí. V prípade tankera *Eagle S* fínsky odvolací súd v roku 2026 rozhodol, že Fínsko môže posádku súdiť.
]
