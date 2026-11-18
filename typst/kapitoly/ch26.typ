#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *
#import "ch26-schemy.typ": schema-rezonator, schema-laser

= Ucho v stene: ploštice, rezonátory a lúč na okne

#casova-os(("studená vojna", "digitálny vek"))

#uvodna-scena[
  Štvrtého augusta 1945 sa vojna v Európe skončila pred necelými tromi mesiacmi a v Moskve sa ešte oslavovalo spojenectvo. Americký veľvyslanec Averell Harriman prijal v ten deň delegáciu sovietskych pionierov v bielych košeliach a červených šatkách. Deti mu priniesli dar, ktorý vyzeral ako dielo trpezlivého rezbára: veľký štátny znak Spojených štátov vyrezaný z dreva, orla s roztiahnutými krídlami, štítom na hrudi, olivovou ratolesťou v jednom pazúre a šípmi v druhom. Bolo to gesto priateľstva od národa, ktorý práve s Američanmi porazil Hitlera, a odmietnuť ho by bola urážka. Harriman sa poďakoval a dal erb zavesiť do svojej pracovne v Spaso House, rezidencii amerických veľvyslancov. Visel tam za stolom, pod ním sa diktovali depeše do Washingtonu a pri ňom sa rozprávalo o Stalinovi a o budúcnosti povojnovej Európy. Visel tam sedem rokov. Celý ten čas počúval.
]

#figure(
  placement: auto,
  image("../obrazky/ch26/26-10-erb-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: sovietski pionieri odovzdávajú v auguste 1945 veľvyslancovi Averellovi Harrimanovi vyrezávaný erb Spojených štátov. Ilustrácia vytvorená umelou inteligenciou],
) <fig:erb-ai>

Erb nemal batériu ani drôty a nikdy nevyslal ani jediný signál, ktorý by sa dal zachytiť obyčajným prijímačom. Napriek tomu sa každé slovo vyslovené v pracovni dostalo k ľuďom, ktorí sedeli v neďalekej budove. Keď ho americkí technici v roku 1952 konečne rozobrali, našli v ňom kúsok kovu veľký ako náprstok a tenkú tyčku. Nič viac. Kým pochopili, ako to funguje, museli si na pomoc zavolať britských odborníkov.

Táto kapitola je o uchu, ktoré tajné služby vkladajú do cudzích stien. Začneme pri erbe a pri jeho tvorcovi, vynálezcovi elektronickej hudby, ktorý zariadenie zostrojil ako väzeň. Potom rozoberieme, z čoho sa skladá každá ploštica, a navštívime americké veľvyslanectvo v Moskve, kde Sovieti počúvali aj písacie stroje a kde sa napokon ukázalo, že počúva celá budova. Z Moskvy sa presunieme do Washingtonu, kde sa niekoľko mužov pokúsilo nainštalovať plošticu a zvrhli tým prezidenta. A skončíme pri lúči namierenom na okno a pri obyčajnej žiarovke, ktorá dokáže prezradiť rozhovor v miestnosti, do ktorej nikto nevstúpil (mapa~@map:moskva).

#mapa(
  image("../obrazky/ch26/26-01-mapa-moskva.svg", width: 100%),
  [Centrum Moskvy: Spaso House, kde v rokoch 1945 až 1952 visel erb s plošticou, budovy amerického veľvyslanectva a Lubianka, sídlo sovietskej tajnej polície. Podklad: © prispievatelia OpenStreetMap (ODbL)],
) <map:moskva>

#minitoc

== Dar od pionierov

Prvý, kto erb počul, nebol Američan. V roku 1951 si britský rádiový operátor na veľvyslanectve v Moskve všimol, že na kanáli, ktorý používalo sovietske letectvo, počuť americké hlasy. Neboli to vojaci ani piloti. Boli to diplomati, ktorí sa rozprávali v kancelárii, a operátor podľa obsahu rýchlo pochopil, v ktorej. Američania jeho zistenie overili jednoduchým prijímačom bez ladenia a z Washingtonu poslali do Moskvy dvoch technikov ministerstva zahraničných vecí, Johna Forda a Josepha Bezjiana. Ich úlohou bolo preveriť americké, britské a kanadské priestory a nájsť, odkiaľ rozhovory unikajú @cryptomuseum-thing.

Bezjian postupoval spôsobom, ktorý sa pri prehliadkach používa dodnes. Do miestnosti priniesol generátor signálu a prijímač a postupne ladil jeden kmitočet za druhým. Ak v miestnosti niečo prenáša zvuk na tom kmitočte, ktorým ju práve ožaruje, zvuk z reproduktora prijímača sa vráti do miestnosti, prenesie sa znova a vznikne prenikavé zavýjanie, aké pozná každý, kto stál s mikrofónom príliš blízko pri reproduktore. V roku 1952, keď bol veľvyslancom George Kennan, sa v jeho pracovni v Spaso House ozvalo. Zvuk viedol k erbu. Bezjian ho zvesil, otočil a v dutine vyrezanej v dreve za orlím zobákom našiel zariadenie, ktoré Američania nazvali jednoducho „Vec“ (_The Thing_). V ruštine sa mu hovorí Zlatoust, „zlatoústy“, ako sa prezýval výrečný kazateľ svätý Ján Zlatoústy.

#figure(
  placement: auto,
  image("../obrazky/ch26/26-11-objavenie-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: technik ministerstva zahraničných vecí v roku 1952 zvesil erb zo steny v Spaso House a hľadá, odkiaľ unikajú rozhovory. Ilustrácia vytvorená umelou inteligenciou],
) <fig:objavenie-ai>

Na pohľad nebolo na čom obdivovať. Kovová plechovka s priemerom necelé dva centimetre, uzavretá na jednej strane tenučkou blankou, a k nej pripojená rovná tyčka dlhá dvadsaťtri centimetrov. Celé zariadenie vážilo tridsaťjeden gramov. Nemalo batériu, nemalo nijaké elektrónky, cievky ani spoje, nemalo jedinú súčiastku, ktorá by sa dala pokaziť. Práve preto bolo také nebezpečné. Bežná ploštica potrebuje zdroj energie, ktorý sa raz vybije, a vysielač, ktorý ju prezradí každému, kto ladí prijímačom po kmitočtoch. Táto mlčala. Ožila len vtedy, keď na ňu niekto zvonka namieril rádiový lúč, a hneď ako lúč zhasol, bola z nej opäť len kúsok kovu v drevenom vtákovi.

#ako-to-fungovalo[
  Zariadenie v erbe bolo pasívny dutinový rezonátor (obrázok~@fig:rezonator). Z neďalekej budovy naň Sovieti mierili rádiový lúč, podľa väčšiny výkladov s kmitočtom okolo 330~MHz. Tyčka v erbe fungovala ako anténa: lúč zachytila a odovzdala ho dutine, ktorá ho odrážala späť. Prednú stenu dutiny tvorila membrána hrubá sedem stotín milimetra a hneď za ňou stál kovový kolík. Membrána a kolík spolu tvorili kondenzátorový mikrofón. Keď niekto v pracovni prehovoril, zvukové vlny prešli tenkým drevom, rozkmitali membránu a tá sa nepatrne približovala ku kolíku a vzďaľovala od neho. Tým sa menilo, ako dutina odráža lúč, a odrazený signál niesol v sebe priebeh reči. Prijímač v neďalekej budove stačilo naladiť a zvuk z neho počúvať ako z rádia.
]

#figure(
  context scale(118%, reflow: true, schema-rezonator(states.colors.get().primary)),
  caption: [Ako počúval erb. Lúč z neďalekej budovy rozochvel anténu, dutina ho odrážala späť a membrána rozkmitaná hlasmi menila, ako silno sa odráža. Rozmery podľa amerických a britských rozborov. Vlastná schéma],
) <fig:rezonator>

#karta-pristroja(
  [„Vec“ (Zlatoust)],
  krajina: [Sovietsky zväz],
  autor: [Lev Termen, v tajnom laboratóriu NKVD],
  pouzivany: [1945 – 1952 v pracovni amerického veľvyslanca v Moskve],
  rozmery: [dutina s priemerom 19~mm, anténa 23~cm, spolu 31~g],
  napajanie: [nijaké, energiu dodával rádiový lúč zvonka],
  dosah: [stovky metrov, podľa sily vysielača],
  odhalenie: [1952, pri prehliadke so signálnym generátorom],
  obrazok: image("../obrazky/ch26/26-02-erb-replika.jpg", height: 5.2cm),
)[Replika erbu s fotografiami Henryho Cabota Lodgea v OSN je dnes vystavená v Národnom kryptologickom múzeu americkej NSA. #text(size: 0.85em)[(Foto: Daderot, voľné dielo CC0.)]]

Ako zariadenie funguje, si Američania nevedeli dlho vysvetliť. Membránu pri manipulácii poškodili a rezonátor mal okrem hlavného niekoľko vedľajších kmitočtov, takže sa nechcel správať tak, ako čakali. Pomoc prišla z Británie. Peter Wright, vtedy mladý technik firmy Marconi a neskôr dôstojník britskej kontrarozviedky MI5, membránu vymenil a zariadenie rozchodil pri kmitočte 800~MHz (obrázok~@fig:erb-otvoreny). Briti potom podľa neho postavili vlastný systém s krycím názvom SATYR a v 50. rokoch ho používali spolu s Američanmi, Kanaďanmi a Austrálčanmi @cryptomuseum-thing. Ucho, ktoré Sovieti vymysleli proti Západu, začalo počúvať pre Západ.

#figure(
  placement: auto,
  image("../obrazky/ch26/26-05-erb-otvoreny.jpg", width: 80%),
  caption: [Replika erbu otvorená zozadu. V hornej časti dutiny je kovový rezonátor, od neho vedie nadol tenká anténa. Národné kryptologické múzeum, Fort Meade. Foto: Austin Mills, CC~BY-SA~2.0],
) <fig:erb-otvoreny>

Verejnosť sa o erbe dozvedela až o osem rokov neskôr, a to za okolností, ktoré by si nevymyslel ani autor špionážneho románu. V máji 1960 zostrelili Sovieti nad Uralom americké špionážne lietadlo U-2 a zajali jeho pilota. Sovietsky zväz zvolal Bezpečnostnú radu OSN, aby celý svet videl, ako Američania porušujú cudzí vzdušný priestor. Na štvrtý deň rokovania, 26. mája 1960, vstal americký veľvyslanec pri OSN Henry Cabot Lodge s erbom v rukách. Otvoril ho, ukázal delegátom zariadenie pod orlím zobákom a vysvetlil, čo je zač. Pred radou to zhrnul vetou, ktorá mala obrátiť pozornosť od lietadla k tomu, kto vlastne s špehovaním začal:

#z-pramena[Henry Cabot Lodge v Bezpečnostnej rade OSN, 26. mája 1960, vlastný preklad, porovnaj @un1960][
  Predložil som drevenú rezbu veľkej pečate Spojených štátov, ktorú niekoľkí Rusi darovali americkému veľvyslancovi v Sovietskom zväze a ktorá visela v jeho pracovni za stolom. Bolo v nej elektronické zariadenie, vďaka ktorému mohli ľudia zvonka, vybavení istým druhom technického prístroja, počuť všetko, čo sa tam dialo. Je to priamy, čerstvý a pravý dôkaz toho, aká účinná a dôkladná je sovietska špionáž.
]

Lodgeovo vystúpenie sa stalo slávnym, no jeho slová o „čerstvom“ dôkaze nesedeli celkom. Erb bol osem rokov starý a Američania o ňom vedeli od roku 1952. Celý ten čas ho tajili, pretože prezradiť, že ste niečo našli, znamená prezradiť aj to, že viete, čo hľadať. Vytiahli ho až vo chvíli, keď sa im hodil do politického zápasu. Aj objavená ploštica je informácia a s informáciou sa narába opatrne.

== Hudobník v šarage

Zariadenie v erbe zostrojil muž, ktorého meno pozná každý milovník elektronickej hudby. Lev Termen, na Západe známy ako Leon Theremin, sa narodil v roku 1896 v Petrohrade a ako mladý fyzik pracoval v laboratóriu, ktoré merało vlastnosti plynov pomocou vysokofrekvenčných obvodov. V roku 1920 si všimol, že tón jeho prístroja sa mení, keď okolo neho hýbe rukou. Z náhodného objavu vznikol jeden z prvých elektronických hudobných nástrojov na svete, théremin, na ktorý sa hrá bez dotyku: jedna ruka pri anténe mení výšku tónu, druhá pri druhej anténe jeho hlasitosť (obrázok~@fig:termen-1928).

#figure(
  placement: auto,
  image("../obrazky/ch26/26-03-termen-1928.jpg", width: 72%),
  caption: [Lev Termen ukazuje vnútro svojho nástroja, ktorý hrá „zo vzduchu“. Fotografia z novín The New York Times z 29. januára 1928, voľné dielo],
) <fig:termen-1928>

#osobnost("Lev Termen (1896 – 1993)")[
  Termen predviedol svoj nástroj v 20. rokoch v Európe a koncom roka 1927 odcestoval do Spojených štátov, kde hral s Newyorskou filharmóniou, predal licenciu firme RCA a v New Yorku si otvoril laboratórium. Vymyslel aj elektronické violončelo, prístroj, ktorý menil pohyby tanečníkov na zvuk, a pre väznicu Alcatraz detektor kovov. Oženil sa s afroamerickou baletkou Laviniou Williamsovou, čo v vtedajšej Amerike vyvolalo pohoršenie. V roku 1938 náhle zmizol. Jeho žena tvrdila, že ho z ateliéru odviedli Rusi. Neskôr vyšlo najavo, že mal v Amerike problémy s daňami a dlhmi, a on sám hovoril o obavách z blížiacej sa vojny. Doma ho zatkli, poslali do zlatých baní na Kolyme a potom do šaragy, tajného väzenského laboratória, kde pracoval spolu s leteckým konštruktérom Andrejom Tupolevom a budúcim otcom sovietskych rakiet Sergejom Koroľovom. Na slobodu sa dostal v roku 1947, pre tajnú službu pracoval do roku 1966 a potom učil na konzervatóriu a na Moskovskej univerzite. Na Západ sa vrátil až ako vyše deväťdesiatročný, v roku 1991 vystúpil na Stanfordovej univerzite. Zomrel v Moskve v roku 1993.
]

Šaraška bola zvláštny vynález stalinského systému. Väzni v nej mali lepšie jedlo ako v tábore, mali knihy, prístroje a kolegov, ale nemali slobodu, a o tom, či ju niekedy dostanú, rozhodovali výsledky ich práce. Termen v nej dostal na starosť ďalších väzňov a vyvinul dve zariadenia, ktoré zmenili odpočúvanie. Jedným bol erb. O druhom sa vie menej. Podľa neskorších svedectiev to bol systém s krycím menom Buran, ktorý z diaľky mieril infračervený lúč na okno a z chvenia skla zachytával rozhovory v miestnosti. Za neho vraj dostal v roku 1947 Stalinovu cenu, najvyššie sovietske vyznamenanie pre vedcov. Väzeň, ktorý práve vyšiel zo šaragy, tak dostal štátnu cenu za to, že naučil štát lepšie počúvať.

#figure(
  placement: auto,
  image("../obrazky/ch26/26-13-termen-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Lev Termen v tajnom väzenskom laboratóriu koncom 40. rokov, pri dverách stráž. Ilustrácia vytvorená umelou inteligenciou],
) <fig:termen-ai>

Erb a théremin majú spoločnejší základ, než by sa zdalo. V oboch prípadoch Termen pracoval s tým, že elektromagnetické pole reaguje na nepatrné zmeny v okolí: na pohyb ruky pri anténe alebo na chvenie blany pri slove. Hudobník a konštruktér ploštíc bol ten istý človek s tou istou myšlienkou. Raz ju použil na to, aby ľudia počuli hudbu zo vzduchu, inokedy na to, aby iní počuli to, čo im nikto nechcel povedať.

== Mikrofón, energia, cesta von

Erb je výnimočný tým, ako obišiel podmienky, ktoré musí splniť každá iná ploštica. Ak ich poznáme, rozumieme takmer celým dejinám odpočúvania, od tajomníka s uchom pri dverách po program v mobilnom telefóne. Sú tri. Najprv treba zvuk zachytiť. Potom treba mať energiu, z ktorej zariadenie žije. A napokon treba zachytený zvuk dostať von, k niekomu, kto ho bude počúvať.

#pojem-box("ploštica", slovnik: [skryté odpočúvacie zariadenie: mikrofón so zdrojom energie a cestou, ktorou sa zvuk dostane k počúvajúcemu (drôt, rádio, záznam).])[
  Skryté zariadenie, ktoré zachytáva zvuk v miestnosti alebo v telefóne a prenáša ho k tomu, kto počúva. V angličtine sa mu hovorí _bug_, chrobák. Každá ploštica sa skladá z troch častí: mikrofónu, zdroja energie a cesty von. Odpočúvanie telefónu, pri ktorom sa nič nevkladá do miestnosti a stačí sa napojiť na linku, sa nazýva odpočúvanie linky.
]

Mikrofón je najmenší problém. Malý mikrofón sa dal postaviť už v 40. rokoch a dnes majú mikrofóny v telefónoch rozmery niekoľkých milimetrov. Ťažšia je energia. Batéria sa vybije a kto ju chce vymeniť, musí sa do miestnosti vrátiť, čím riskuje, že ho chytia. Preto si ploštice odjakživa kradnú energiu, kde sa dá: z elektrickej siete, z telefónneho vedenia, zo zariadenia, v ktorom sú ukryté. Termenov erb ju nekradol vôbec, dostával ju ako dar spolu s lúčom. Sovieti, mimochodom, s lúčmi namierenými na americké veľvyslanectvo neprestali ani po objavení erbu. Od roku 1953 do roku 1976 ožarovali budovu na Novinskom bulvári mikrovlnami z neďalekého obytného domu a táto epizóda vošla do dejín pod názvom moskovský signál.

Najťažšia je však cesta von. Drôt sa dá nájsť, ak niekto vŕta do steny. Rádiový vysielač sa dá zachytiť prijímačom, a preto technici pri prehliadke ladia celé pásmo kmitočtov a hľadajú signál, ktorý tam nemá čo robiť. Záznam na pásku či do pamäte je bezpečnejší, ale niekto ho musí vyzdvihnúť. Každá ploštica je preto kompromisom medzi tým, ako dlho vydrží, ako ďaleko dosiahne a ako ľahko ju nájdu. Erb tento kompromis nemusel robiť. Bez lúča nevysielal nič a pri lúči vysielal len odraz, ktorý sa skrýval v silnom signále zo sovietskej strany.

#do-slovnika("prehliadka priestorov (sweep)")[systematické hľadanie ploštíc v miestnosti, aute či telefóne: preladenie rádiových pásiem, röntgen predmetov, kontrola elektrických rozvodov.]

#co-by-ste-usudili[
  Začiatkom 80. rokov sú americkí technici na veľvyslanectve v Moskve ostražití. Miestnosti prehľadávajú, steny majú dvojité, najtajnejšie depeše sa píšu v tienenej miestnosti, ktorú strážia vojaci námornej pechoty, a odchádzajú zašifrované. Rádiové pásma sú čisté. Napriek tomu sa zdá, že Moskva vie veci, ktoré mohla poznať len z týchto depeší. Kde by ste ploštice hľadali vy, keď nie sú v stenách ani na linke a šifra je bezpečná?
]

== Budova, ktorá počúvala

Odpoveď prišla od spojenca. V roku 1983 našli Francúzi na svojom veľvyslanectve plošticu v ďalekopise, zariadení, ktoré prepisovalo depeše na papier, a upozornili na to Američanov. Americká Národná bezpečnostná agentúra (NSA), ktorá zodpovedala za ochranu vládnej komunikácie, z toho vyvodila znepokojivý záver. Ak sú ploštice v strojoch, ktoré píšu, potom šifra nepomôže, pretože text unikne skôr, ako ho niekto zašifruje.

NSA nedôverovala ani ministerstvu zahraničných vecí, ani CIA, a tak si plán pripravila sama. Vo februári 1984 ho podpísal prezident Ronald Reagan a dostal krycí názov GUNMAN. Na veľvyslanectve v Moskve mali vymeniť všetku elektroniku, ktorá spracúvala utajované informácie, od písacích strojov po šifrovacie zariadenia, a starú techniku previezť domov a rozobrať. Úloha to bola ťažšia, než znie. Sovietsky zväz mal napätie 220 voltov, americké obchody predávali stroje na 110, a NSA tak zohnala len päťdesiat z asi dvesto päťdesiatich písacích strojov, ktoré potrebovala, takže vymieňala najprv tie najcitlivejšie. Zásielky putovali v obaloch, na ktorých by sa prezradil každý pokus o otvorenie. Keď prvé debny dorazili do Moskvy, sovietska strana na druhý deň vypla výťah v budove „pre preventívnu údržbu“. Američania tak vyniesli na povalu ručne desať ton novej techniky a jedenásť ton starej zniesli dolu @cryptomuseum-selectric.

V centrále NSA vo Fort Meade potom technici prezerali každú súčiastku. Vedúci tímu Walter Deeley sľúbil päťtisíc dolárov tomu, kto ako prvý nájde plošticu. Podarilo sa to 23. júla 1984 večer. Jeden z technikov si všimol, že vypínač elektrického písacieho stroja IBM Selectric vyzerá inak, ako má, a dal celý stroj prežiariť röntgenom. Na snímke sa okolo klávesnice objavila spleť elektroniky, ktorá tam nemala čo robiť. Postupne našli ploštice v šestnástich strojoch. Všetky boli odoslané na veľvyslanectvo v Moskve a na konzulát v Leningrade v rokoch 1976 až 1984, a teda niektoré počúvali osem rokov.

#ako-to-fungovalo[
  Písací stroj IBM Selectric nemal páky s písmenami, ale guľatú hlavicu so všetkými znakmi, ktorá sa pri každom stlačení klávesu otočila a naklonila tak, aby na papier dopadol správny znak. O tom, ako sa hlavica pohne, rozhodovala pod každým klávesom kombinácia šiestich malých výčnelkov. Sovietski technici nahradili hliníkovú tyč, ktorá nesie mechanizmus klávesnice, dutou tyčou rovnakého tvaru a ukryli do nej elektroniku. Šiestim dielom pod klávesmi pridali drobné magnety a do tyče vložili šesť citlivých snímačov magnetického poľa. Každé stlačenie klávesu tak vytvorilo šesťmiestny „podpis“, z ktorého sa dalo určiť, ktoré písmeno sa práve napísalo. Ploštica písmená ukladala do malej pamäte a keď sa naplnila, odoslala ich v krátkej dávke rádiom na kmitočte blízko televízneho vysielania, aby v ňom zanikla. Signál zachytili antény ukryté v budove a odtiaľ smeroval k sovietskym počúvajúcim. Napájanie si ploštica brala zo siete stroja, niektoré verzie z batérie @cryptomuseum-selectric.
]

Ploštica v písacom stroji bola prvým známym útokom, ktorý namiesto šifry napadol samotný text, a dnes ju odborníci pokladajú za predchodcu programov, ktoré zaznamenávajú stlačené klávesy na počítačoch. Aj jej poučenie je súčasné. Na najlepšej šifre nezáleží, ak protivník číta text v chvíli, keď vzniká. A zariadenie, ktoré si kúpite a prinesiete domov, môže byť nebezpečnejšie ako mikrofón v stene, pretože mu veríte. Odborníci ho dnes uvádzajú ako učebnicový príklad útoku cez dodávateľský reťazec: dôležité je nielen to, čo stroj robí, ale aj to, kadiaľ k vám prišiel a kto ho cestou mal v rukách.

Na americkom veľvyslanectve v Moskve sa medzitým odohrával ešte väčší príbeh. Stará budova na Novinskom bulvári bola od začiatku tesná, a tak sa obe vlády v časoch uvoľnenia dohodli, že si navzájom postavia nové sídla, Američania v Moskve a Sovieti vo Washingtone. Dohoda z roku 1972 mala jednu drobnosť, na ktorú sa neskôr často spomínalo: americké veľvyslanectvo mali zväčša stavať sovietski robotníci. Stavba sa začala v roku 1979 a o šesť rokov neskôr, v roku 1985, zistili americkí technici, že stĺpy a steny novej administratívnej budovy sú prešpikované odpočúvacími zariadeniami. Neboli v nej len vložené. Boli ukryté priamo v stĺpoch a stenách, takže sa nedali odstrániť bez toho, aby sa budova rozobrala.

Stavbu zastavili a sovietskych robotníkov poslali preč. Vo Washingtone na oplátku nesmeli sovietski diplomati obsadiť svoje nové veľvyslanectvo. Spor sa ťahal takmer desať rokov, prežil Gorbačova aj Sovietsky zväz a vyriešil sa až v roku 1994. Američania horné tri poschodia budovy zbúrali a namiesto nich vlastnými robotníkmi postavili štyri nové. Do budovy sa nasťahovali v roku 2000. Utajované veci sa v nej odvtedy riešia len na horných poschodiach, ktoré postavili Američania. V dolných, ktoré stavali Sovieti, sa vybavujú víza.

== Páska na dverách

Kým sa v Moskve hľadali ploštice v stenách, vo Washingtone sa jedna ploštica postarala o najväčší politický škandál v dejinách Spojených štátov. Nebol pri nej nijaký geniálny vynálezca, len skupina mužov, ktorí si mysleli, že vedia, čo robia.

Na jar 1972 sa americký prezident Richard Nixon uchádzal o druhé funkčné obdobie. Výbor pre jeho znovuzvolenie mal šéfa bezpečnosti Jamesa McCorda, bývalého dôstojníka CIA, a v tichosti financoval skupinu, ktorá si sama hovorila „inštalatéri“, pretože mala pôvodne upchávať úniky informácií z Bieleho domu. Dostala za úlohu odpočúvať ústredie Demokratickej strany v administratívnej budove komplexu Watergate na brehu Potomacu (obrázok~@fig:watergate). Na tretí pokus sa do kancelárií dostali 28. mája. McCord tam umiestnil ploštice do dvoch telefónov a jeho pomocník potom v motele oproti nahrával hovory. Jedna z ploštíc však nefungovala a druhá zachytávala väčšinou súkromné rozhovory sekretárok, ktoré si požičiavali telefón. Šéf volebného výboru John Mitchell vraj nad prepismi len znechutene mávol rukou.

Muži sa preto rozhodli vrátiť a chybnú plošticu vymeniť. V noci zo 16. na 17. júna 1972 prelepil McCord jazýčky zámkov na niekoľkých dverách z garáže do schodiska lepiacou páskou, aby sa za nimi dvere nezamkli. Prelepil ich však vodorovne, takže páska vytŕčala z hrany dverí a bolo ju vidieť. Krátko po polnoci nastúpil do služby dvadsaťštyriročný strážnik súkromnej bezpečnostnej služby Frank Wills, ktorý zarábal osemdesiat dolárov týždenne. Asi o jednej v noci si pásku všimol, pomyslel si, že ju tam nechal niekto z údržby, odlepil ju a pokračoval v obchôdzke. Keď sa okolo tých istých dverí vracal asi o trištvrte na dve, páska tam bola znova (obrázok~@fig:watergate-ai).

#figure(
  placement: auto,
  image("../obrazky/ch26/26-12-watergate-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: strážnik Frank Wills v noci na 17. júna 1972 nachádza na dverách v suteréne Watergate lepiacu pásku cez zámok. Ilustrácia vytvorená umelou inteligenciou],
) <fig:watergate-ai>

Wills nič nevyšetroval a nehral sa na hrdinu. Zdvihol telefón a zavolal políciu. Do zápisníka si poznamenal čas, 1.47. Policajti z neďalekého okrsku dorazili do troch minút, oblečení ako hipisáci, pretože mali službu v civile. Poschodie za poschodím prehľadávali budovu, až v kanceláriách Demokratickej strany našli päť mužov s fotoaparátom, vysielačkami a novou plošticou, ktorá bola maskovaná ako hlásič dymu. Pozorovateľ v motele oproti videl, ako sa na poschodí rozsvecujú svetlá, a varoval ich vysielačkou, no príliš neskoro.

#figure(
  placement: auto,
  image("../obrazky/ch26/26-04-watergate.jpg", width: 85%),
  caption: [Komplex Watergate vo Washingtone na fotografii, ktorá slúžila ako dôkaz na súde s vlamačmi (nálepka „Exhibit 1“). Federálny okresný súd pre District of Columbia, voľné dielo],
) <fig:watergate>

To, čo nasledovalo, už nebol príbeh o plošticiach, ale o tom, ako sa zakrýva stopa. Novinári Bob Woodward a Carl Bernstein z denníka _The Washington Post_ zistili, že McCord pracoval pre prezidentov volebný výbor a že peniaze vlamačov pochádzali z volebných darov. Vyšetrovanie sa dostávalo čoraz bližšie k Bielemu domu a v lete 1973 zaznela pred senátnym výborom veta, ktorá rozhodla. Jeden z Nixonových pomocníkov priznal, že prezident si od februára 1971 dával nahrávať všetky rozhovory vo svojej pracovni. Mikrofóny ukryté v stole a po miestnosti zaznamenali vyše tri tisíc štyristo hodín. Na jednej z nahrávok z 23. júna 1972, len šesť dní po vlámaní, Nixon schválil plán, podľa ktorého mala CIA zastaviť vyšetrovanie FBI. Keď najvyšší súd v lete 1974 nariadil pásky vydať, nemal Nixon už nijakú obranu. Odstúpil 9. augusta 1974 ako prvý americký prezident v dejinách.

Nixona tak nezničila ploštica, ktorú jeho ľudia nainštalovali v cudzej kancelárii, ale mikrofóny, ktoré si dal nainštalovať vo vlastnej. Ucho v stene počúva každého, aj toho, kto ho tam dal. A strážnik, ktorý celú vec spustil, z nej nemal nič. Podľa novín dostal po vlámaní prídavok dva a pol dolára týždenne, z práce odišiel, zahral si sám seba vo filme _Všetci prezidentovi muži_ a zomrel v roku 2000 v chudobe.

Watergate zmenil aj pravidlá, podľa ktorých smú americké tajné služby počúvať. V roku 1975 vyšetroval senátny výbor pod vedením senátora Franka Churcha, čo CIA, FBI a NSA robili za chrbtom verejnosti, a odhalil sledovanie a rozkladanie občianskych hnutí aj to, že CIA a FBI otvorili a odfotografovali vyše dvestopätnásťtisíc listov. Z jeho zistení vzišiel v roku 1978 zákon, podľa ktorého potrebujú služby na spravodajské odpočúvanie na americkej pôde povolenie zvláštneho súdu. Je to tá istá zásada, o ktorú sa ľudia pobili už pri čiernych komorách: súkromie rozhovoru je právo a štát doň smie vstúpiť len so súhlasom sudcu. Ako sa tieto pravidlá dajú vykladať priširoko, ukážu kapitoly o Snowdenovi a o telefóne vo vrecku.

#film-box("Rozhovor (1974)")[
  Film Francisa Forda Coppolu _Rozhovor_ (_The Conversation_) rozpráva o Harrym Caulovi, ktorého hrá Gene Hackman. Je to najlepší odborník na odpočúvanie v San Franciscu, uzavretý samotár, ktorý tvrdí, že ho nezaujíma, čo jeho klienti so záznamami urobia. Film vyhral Zlatú palmu v Cannes a do kín prišiel v apríli 1974, štyri mesiace pred Nixonovou demisiou. Diváci ho preto brali ako film o Watergate, hoci Coppola napísal scenár už v polovici 60. rokov a natočil ho skôr, ako sa najväčšie odhalenia dostali do novín. Technickým poradcom bol súkromný detektív Hal Lipset a výstroj vo filme zodpovedá tomu, čo sa vtedy naozaj používalo. Najsilnejšia je záverečná scéna. Caul je presvedčený, že ho niekto odpočúva v jeho vlastnom byte, rozoberie podlahu, steny aj telefón, a nenájde nič. Odborník na odpočúvanie Martin Kaiser, ktorý podľa vlastných slov filmárom radil, neskôr povedal, že scénu inšpirovali Termenove pasívne ploštice: Caul plošticu nemohol nájsť, pretože ňou bol samotný predmet.
]

== Lúč na okne a žiarovka

Termenov Buran ukázal ešte jednu cestu, ako sa dostať k rozhovoru: nevkladať do miestnosti nič a počúvať predmety, ktoré už v nej sú. Každý zvuk je chvenie vzduchu a vzduch rozochveje všetko, na čo narazí, aj okennú tabuľu. Chvenie je nepatrné, no merateľné. Stačí naň namieriť lúč svetla a sledovať, ako sa odráža.

#ako-to-funguje[
  Laserový mikrofón mieri neviditeľný infračervený lúč z diaľky na okno miestnosti, v ktorej sa ľudia rozprávajú (obrázok~@fig:laser). Hlasy rozkmitajú sklo a to sa nepatrne prehýba dnu a von. Lúč sa od neho odráža a vracia k prijímaču, a keďže sa sklo hýbe, mení sa aj dráha odrazeného lúča. Prijímač tieto zmeny premení na elektrický signál, z ktorého po odfiltrovaní šumu vznikne zvuk. Namiesto okna môže lúč mieriť aj na predmet v miestnosti, napríklad na obraz alebo vázu, ak je vidieť cez okno. Protiopatrenia sú jednoduché: dvojité okná, záclony, hudba alebo zariadenie, ktoré sklo jemne rozochveje šumom.
]

#figure(
  context scale(118%, reflow: true, schema-laser(states.colors.get().primary)),
  caption: [Laserový mikrofón: lúč sa odráža od okna, ktoré rozochvela reč, a jeho chvenie sa v prijímači mení na zvuk. Bodkovaná čiara ukazuje novší postup, pri ktorom sa ďalekohľadom sleduje svetlo visiacej žiarovky. Vlastná schéma],
) <fig:laser>

Laserové mikrofóny sa dnes dajú kúpiť a v kinách ich používa každý druhý agent. Výskum medzitým zašiel ďalej. V roku 2014 predstavili vedci z Massachusettského technologického inštitútu, Microsoftu a Adobe „vizuálny mikrofón“. Videokamerou natáčali predmety v miestnosti, kde znela reč alebo hudba, napríklad vrecko od čipsov, alobal, hladinu vody v pohári či listy izbovej rastliny, a z nepatrných pohybov, ktoré oko nevidí, počítač zrekonštruoval zvuk. Zrozumiteľnú reč získali z vrecka od čipsov natočeného zo vzdialenosti asi štyri a pol metra cez zvukotesné sklo. Potrebovali na to rýchlu kameru, ktorá nasníma tisíce obrázkov za sekundu, no aj obyčajné video podľa nich môže prezradiť, koľko ľudí v miestnosti hovorí a či ide o muža, alebo ženu @davis2014.

O šesť rokov neskôr ukázali izraelskí výskumníci z Ben-Gurionovej univerzity a Weizmannovho inštitútu, že stačí ešte menej. Ich postup nazvaný Lamphone používa ďalekohľad a elektrooptický snímač za niekoľko stoviek dolárov, namierené na visiacu žiarovku v miestnosti. Zvuk v miestnosti rozkmitá sklo žiarovky a s ním sa nepatrne mení aj svetlo, ktoré z nej dopadá do ďalekohľadu. Zo vzdialenosti asi dvadsaťpäť metrov tak zachytili nahrávku prejavu tak zreteľne, že ju prepísal automatický prepis reči, a pieseň Beatles _Let It Be_, ktorú spoznala aplikácia na rozpoznávanie hudby. Postup má zatiaľ obmedzenia: funguje pri visiacej žiarovke a pri hlasnejšom zvuku, než je bežný rozhovor @nassi2020. Kryptológ Dan Boneh zo Stanfordovej univerzity však k tomu poznamenal, že útoky sa časom iba zlepšujú.

#mytus[
  Ploštica v olive martini patrí k najznámejším obrazom odpočúvania 60. rokov. V pohári mala byť napodobenina olivky s paprikou, v paprike mikrofón a v špáradle drôtik ako anténa. Vymyslel ju súkromný detektív Hal Lipset zo San Francisca, ten istý, ktorý neskôr radil filmárom pri _Rozhovore_. Vo februári 1965 ju predviedol pri vypočúvaní v americkom Senáte a fotografie „odpočúvajúceho martini“ sa objavili v novinách aj v časopise _Life_. Podľa historika Briana Hochmana to však bolo najmä dobre pripravené divadlo. Predsedajúci senátor vopred súhlasil, že Lipset ukryje v sále mikrofón a on bude predstierať prekvapenie, a podobnú šou predviedol Lipset Senátu už v roku 1959. V spomienkach sa z toho napriek tomu stal príbeh o martini, ktoré odpočúvalo Kongres a vraj urýchlilo zákony proti odpočúvaniu @hochman2016.
]

Žiarovka a vrecko od čipsov sú zatiaľ viac vedeckou ukážkou ako nástrojom tajných služieb, no ukazujú, kam sa odpočúvanie posunulo. Termenov erb bolo treba vniesť do miestnosti ako dar. Laserový mikrofón už nepotreboval do miestnosti vstúpiť, ale musel vidieť okno. Dnešné postupy si vystačia s čímkoľvek, čo sa chveje a na čo sa dá pozrieť. Odborníci na bezpečnosť tomu hovoria bočný kanál: informácia neuniká dverami, ktoré strážime, ale cestou, o ktorej sme nevedeli, že existuje.

#do-slovnika("bočný kanál")[nečakaná cesta, ktorou unikajú informácie mimo stráženého spojenia: chvenie okna či žiarovky, zvuk klávesnice, spotreba prúdu, elektromagnetické vyžarovanie prístrojov.]

== Proti uchu

Kto vie, že ho môžu počúvať, bráni sa najprv tým, že hľadá. Prehliadky priestorov, ktoré začali s Bezjianovým generátorom, sa stali bežnou súčasťou života veľvyslanectiev, ministerstiev a veľkých firiem. Technici prechádzajú rádiové pásma, prežarujú predmety röntgenom, kontrolujú elektrické rozvody a hľadajú v stenách súčiastky, ktoré tam nepatria. Po projekte GUNMAN k tomu pribudla kontrola všetkého, čo sa do budovy prinesie, a to bez ohľadu na to, či ide o písací stroj, alebo o dar od pionierov.

Druhou obranou je miestnosť, do ktorej sa zvuk nedostane a z ktorej sa nič nevyžiari. Americké úrady ju nazývajú SCIF, zabezpečené zariadenie na prácu s najcitlivejšími informáciami. Môže to byť miestnosť bez okien s tienenými stenami v budove ministerstva, ale aj dočasný priestor zriadený v hotelovej izbe. Keď americký prezident Barack Obama v marci 2016 navštívil Kubu a v Bruseli práve vtedy vybuchli bomby, dostával správy v takejto zabezpečenej miestnosti v Havane. Prezident najmocnejšej krajiny sveta sa v cudzom meste nemohol spoľahnúť na steny, ktoré nepostavili jeho ľudia.

Tretia obrana je najstaršia a najlacnejšia: nehovoriť. Diplomati v krajinách, kde predpokladali odpočúvanie, si dôležité veci písali na papier a ten potom spálili, púšťali rádio, kým sa rozprávali, alebo chodili na prechádzky do parku. Ako hlboko sa táto opatrnosť zaryje do človeka, ukazuje príbeh z Prahy. Václav Havel, ktorého Štátna bezpečnosť roky odpočúvala, ešte na Štedrý večer roku 1989, päť dní pred voľbou za prezidenta, presúval rokovania zo svojho bytu o poschodie nižšie k susedom. Aj ako prezident zvolával dôležité porady do hradnej reštaurácie Vikárka, pretože predpokladal, že v jej stredovekých klenbách na rozdiel od prezidentskej kancelárie nebudú ploštice. Týždeň po nástupe do funkcie prišiel na obhliadku zámku v Lánoch a jeho sprievod tam objavil akúsi obrovskú vysielačku. Havel si do dôverného záznamu poznamenal: „Všetko je nepochybne stále odpočúvané, vrátane parku. Ale to nám je jedno.“ @kaiser2019 Ako Štátna bezpečnosť odpočúvala byty disidentov a celé hotely, bude jednou z tém osemnástej kapitoly. Havlova poznámka však hovorí o niečom inom: ucho v stene sa z budovy odstraňuje ťažšie, než sa zdá, a z hlavy človeka, ktorý s ním roky žil, ešte ťažšie.

== Steny majú uši

Od erbu v pracovni Averella Harrimana uplynulo vyše osemdesiat rokov. Ploštice sa za ten čas zmenšili z plechovky veľkej ako náprstok na čip, ktorý by sa zmestil na necht. Ich podstata sa však nezmenila. Stále potrebujú zachytiť zvuk, mať z čoho žiť a dostať zachytené von. A stále platí, že najnebezpečnejšie je to ucho, o ktorom nevieme, že môže počúvať: dar, ktorý by bolo nezdvorilé odmietnuť, stroj od dodávateľa, ktorému veríme, okno, za ktorým sa cítime bezpečne, a žiarovka nad stolom.

Termenov princíp prežil studenú vojnu v podobe, ktorú by si sám nevedel predstaviť. Zariadenie bez batérie, ktoré ožije, až keď ho zasiahne rádiový signál zvonka, a odpovie odrazom, nosí dnes takmer každý z nás. Bezkontaktné platobné karty, cestovné lístky a čipy v tovare v obchodoch fungujú na podobnej myšlienke, a erb vo Spaso House sa preto pokladá za ich predchodcu @cryptomuseum-thing. Najväčšie ucho však už dávno nevisí na stene. Nosíme ho vo vrecku, nabíjame ho každý večer a sami mu dovoľujeme počúvať. O ňom bude reč v tridsiatej piatej kapitole.

Ucho v stene má jednu slabinu, ktorú žiadna technika neodstráni: musí byť blízko. Kto chce vedieť, čo sa deje za hranicami, v raketových základniach, na letiskách a v prístavoch krajiny veľkej ako svetadiel, s plošticou v stene nevystačí. Musí sa pozrieť zhora. O lietadlách a satelitoch, ktoré to dokázali, bude nasledujúca kapitola.

#na-cestach[
  Repliku erbu aj s fotografiami Henryho Cabota Lodgea z Bezpečnostnej rady OSN vystavuje Národné kryptologické múzeum americkej NSA vo Fort Meade v štáte Maryland, ktoré je prístupné verejnosti. Komplex Watergate vo Washingtone, so zaoblenými budovami pri rieke Potomac, slúži dodnes ako hotel, kancelárie a byty. Spaso House stojí na Spasopeskovskom námestí v moskovskej štvrti Arbat a je stále rezidenciou amerického veľvyslanca. Dnu sa bežný návštevník nedostane, no z ulice vidno priečelie domu, v ktorom sedem rokov visel erb.
]

#na-zamyslenie[
  Lamphone a vizuálny mikrofón ukazujú, že na odpočúvanie už netreba nič vniesť do miestnosti a stačí vidieť niečo, čo sa chveje. Ak môže rozhovor prezradiť žiarovka, okno alebo vrecko od čipsov, kde je hranica, za ktorou by bola ochrana pred odpočúvaním pre bežný život neúnosná? A mali by vedci takéto postupy zverejňovať, keď ich môže zneužiť ktokoľvek, alebo je lepšie, keď o nich vedia aj tí, ktorí sa majú brániť?
]

#zhrnutie[
  - *Erb s plošticou* darovali pionieri 4. augusta 1945 americkému veľvyslancovi Harrimanovi. Visel v jeho pracovni v Spaso House sedem rokov, objavili ho v roku 1952 a verejnosti ho ukázal Henry Cabot Lodge v OSN 26. mája 1960.
  - Zariadenie zostrojil *Lev Termen*, vynálezca théreminu, ako väzeň v šaraške. Bol to *pasívny rezonátor* bez batérie a súčiastok, ktorý ožil, až keď naň zvonka mierili rádiový lúč.
  - Každá ploštica potrebuje *mikrofón, energiu a cestu von*. Prehliadky priestorov hľadajú najmä tú tretiu.
  - Projekt *GUNMAN* (1984) odhalil ploštice v šestnástich písacích strojoch IBM Selectric na veľvyslanectve v Moskve, ktoré čítali text ešte pred zašifrovaním. Novú budovu veľvyslanectva postavenú sovietskymi robotníkmi museli pre ploštice v betóne čiastočne zbúrať.
  - Vlámanie do *Watergate* 17. júna 1972 prezradila páska na zámku, ktorú si všimol strážnik Frank Wills. Nixona napokon usvedčili jeho vlastné nahrávky a z vyšetrovania vzišli prísnejšie pravidlá odpočúvania (1978).
  - *Laserový mikrofón*, *vizuálny mikrofón* (2014) a *Lamphone* (2020) počúvajú bez vstupu do miestnosti cez chvenie okna, predmetov či žiarovky. Obranou sú prehliadky, zabezpečené miestnosti a opatrnosť v reči.
]
