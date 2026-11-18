#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *
#import "ch26-schemy.typ": schema-rezonator, schema-laser, schema-selectric

= Ucho v stene: ploštice, rezonátory a lúč na okne

#casova-os(("studená vojna", "digitálny vek"))

#uvodna-scena[
  Štvrtého augusta 1945 sa vojna v Európe skončila pred necelými tromi mesiacmi a v Moskve sa ešte oslavovalo spojenectvo. Americký veľvyslanec Averell Harriman prijal v ten deň delegáciu sovietskych pionierov v bielych košeliach a červených šatkách. Deti mu priniesli dar, ktorý vyzeral ako dielo trpezlivého rezbára: veľký štátny znak Spojených štátov vyrezaný z dreva, orla s roztiahnutými krídlami, štítom na hrudi, olivovou ratolesťou v jednom pazúre a šípmi v druhom. Bolo to gesto priateľstva od národa, ktorý práve s Američanmi porazil Hitlera, a odmietnuť ho by bolo urážkou. Harriman sa poďakoval a dal erb zavesiť v knižnici Spaso House, rezidencie amerických veľvyslancov, ktorá slúžila aj ako pracovňa. Visel tam za stolom, pod ním sa diktovali depeše do Washingtonu a pri ňom sa rozprávalo o Stalinovi a o budúcnosti povojnovej Európy. Visel tam sedem rokov. Celý ten čas počúval.
]

#figure(
  placement: auto,
  image("../obrazky/ch26/26-10-erb-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: sovietski pionieri odovzdávajú v auguste 1945 veľvyslancovi Averellovi Harrimanovi vyrezávaný erb Spojených štátov. Ilustrácia vytvorená umelou inteligenciou],
) <fig:erb-ai>

Erb patril k najdômyselnejším odpočúvacím prístrojom dejín a jeho tajomstvo nespočívalo v tom, čo v ňom bolo, ale v tom, čo v ňom chýbalo. Keď ho americkí technici napokon otvorili, dlho nemohli uveriť, že taký kúsok kovu dokáže počúvať.

Táto kapitola je o uchu, ktoré tajné služby vkladajú do cudzích stien. Začneme pri erbe a pri jeho tvorcovi, jednom z priekopníkov elektronickej hudby, ktorý zariadenie zostrojil ako väzeň. Potom rozoberieme, z čoho sa skladá každá ploštica, a navštívime americké veľvyslanectvo v Moskve, kde Sovieti počúvali aj písacie stroje a kde sa napokon ukázalo, že počúva celá budova (mapa~@map:moskva). Z Moskvy sa presunieme do Washingtonu, kde sa niekoľko mužov pokúsilo umiestniť plošticu a nechtiac tým spustili pád prezidenta. A skončíme pri lúči namierenom na okno a pri obyčajnej žiarovke, ktorá dokáže prezradiť rozhovor v miestnosti, do ktorej nikto nevstúpil.

#mapa(
  image("../obrazky/ch26/26-01-mapa-moskva.svg", width: 100%),
  [Centrum Moskvy: Spaso House, kde v rokoch 1945 až 1952 visel erb s plošticou, budovy amerického veľvyslanectva a Lubianka, sídlo sovietskej tajnej polície. Podklad: © prispievatelia OpenStreetMap (ODbL)],
  placement: auto,
) <map:moskva>

#minitoc

== Dar od pionierov

Prvé podozrenie neprišlo od Američanov. Na jeseň 1951 počúval britský vojenský operátor v Moskve vysielačky sovietskeho letectva a na ich kanáli zrazu zreteľne začul hlas britského leteckého atašé. Prehliadka britských priestorov nenašla nič. Technik, ktorého poslali z Londýna, usúdil, že Sovieti zariadenie včas vypli, no zaznamenal silné rádiové signály, aké obyčajný vysielač nevydáva. Krátko nato zachytil americký vojenský operátor rozhovor, ktorý podľa všetkého pochádzal z knižnice v Spaso House. Technici ministerstva zahraničných vecí John Ford a Joseph Bezjian dom prehľadali, a tiež nenašli nič @cryptomuseum-thing.

Na jar 1952 prišiel do Moskvy nový veľvyslanec George Kennan. Pred jeho príchodom Spaso House opravovali sovietski robotníci a Kennan predpokladal, že to využili. Dal dom pravidelne prehľadávať, no prehliadky stále nič nenachádzali. V septembri 1952 sa Bezjian vrátil a tentoraz to skúsil inak. Usúdil, že Sovieti predchádzajúcich technikov videli prichádzať, a tak sa ubytoval ako hosť, ktorý u veľvyslanca strávi tri dni, a prístroje si dal poslať vopred. S Kennanom mali dohodnutý plán. Veľvyslanec v knižnici nahlas diktoval nevinný text, akoby pracoval na dôležitej depeši, a Bezjian zatiaľ chodil po dome s jednoduchým prijímačom, ktorý zachytí signál na akomkoľvek kmitočte. Veľvyslanec Spojených štátov tak diktoval pre sovietskych poslucháčov.

Desiateho septembra 1952 to vyšlo. Signál vychádzal zo steny za dreveným erbom v rohu knižnice. Keď Bezjian erb zvesil, signál zmizol, a vtedy pochopil, že ucho nie je v stene, ale v samotnom erbe a že ho niekto zvonka zapína a vypína. Erb sa dal otvoriť. V priestore vyrezanom pod orlím zobákom bol prístroj podobný malému mikrofónu s pripojenou anténou, bez drôtov a bez batérie. Aby mu ho v noci nikto neukradol, spal s ním Bezjian pod vankúšom. Vo Washingtone mu pre jeho záhadnosť začali hovoriť „Vec“ (_The Thing_). V ruštine sa mu hovorí Zlatoust, „zlatoústy“, ako prezývali výrečného kazateľa svätého Jána Zlatoústeho.

#figure(
  placement: auto,
  image("../obrazky/ch26/26-11-objavenie-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: technik ministerstva zahraničných vecí zvesuje v roku 1952 erb zo steny v Spaso House a nachádza v ňom plošticu. Ilustrácia vytvorená umelou inteligenciou],
) <fig:objavenie-ai>

Na pohľad nebolo čo obdivovať. Kovová plechovka s priemerom asi dva a pol centimetra, uzavretá na jednej strane membránou tenkou ako vlas, a k nej pripojená rovná tyčka dlhá dvadsaťtri centimetrov (obrázok~@fig:erb-otvoreny). Celé zariadenie vážilo tridsaťjeden gramov. Nemalo batériu ani jedinú elektronickú súčiastku, nič, čo by sa vybilo alebo opotrebovalo. Práve preto bolo také nebezpečné. Bežná ploštica potrebuje zdroj energie, ktorý sa raz minie, a vysielač, ktorý ju prezradí každému, kto prelaďuje prijímač. Táto mlčala. Ožila len vtedy, keď na ňu niekto zvonka namieril rádiový lúč, neviditeľný ako signál rozhlasu, a keď lúč vypli, bol z nej opäť len kúsok kovu v drevenom vtákovi. Sovieti ju zapínali, keď čakali dôležitý rozhovor.

#figure(
  placement: auto,
  image("../obrazky/ch26/26-05-erb-otvoreny.jpg", width: 80%),
  caption: [Replika erbu otvorená zozadu. V hornej časti vyrezaného priestoru je kovový rezonátor, od neho vedie nadol tenká anténa. Foto: Austin Mills, CC~BY-SA~2.0],
) <fig:erb-otvoreny>

#ako-to-fungovalo[
  Zariadenie v erbe bol pasívny dutinový rezonátor (obrázok~@fig:rezonator). Pomôže obyčajná fľaša. Keď do nej fúknete, zahučí jediným tónom, pretože vzduch v nej sa najochotnejšie rozkmitá práve pri ňom. Keď do nej nalejete trochu vody, zahučí inak. Kovová dutina v erbe sa správala podobne, len nie k zvuku, ale k rádiovým vlnám: bola naladená na jeden veľmi vysoký kmitočet. Sovieti na erb mierili rádiový lúč práve s týmto kmitočtom. Tyčka v erbe ho zachytila ako anténa a dutina, ktorá sa pri ňom rozkmitala, vracala časť energie späť cez anténu do priestoru. Prednou stenou dutiny bola membrána a tesne za ňou stál kovový kolík. Keď v miestnosti niekto hovoril, zvuk prenikol k membráne cez drobné otvory pod orlím zobákom, rozkmital ju a ona sa približovala ku kolíku a vzďaľovala od neho. Tým nepatrne menila ladenie dutiny, ako keď sa vo fľaši pohne hladina. Dutina potom vracala raz viac, raz menej energie a odrazený signál kolísal v rytme reči. Slabý odraz stačilo oddeliť od silného lúča na tom istom kmitočte a dal sa počúvať ako rozhlas. Akým kmitočtom Sovieti erb ožarovali, sa v prameňoch líši: odtajnená správa FBI z roku 1952 uvádza okolo 1~700~MHz, staršie výklady 330~MHz.
]

#figure(
  context scale(118%, reflow: true, schema-rezonator(states.colors.get().primary)),
  caption: [Ako počúval erb. Anténa zachytí lúč, dutina naladená na jeho kmitočet ho cez anténu vracia späť a membrána rozkmitaná hlasmi mení, koľko sa ho vráti. Nie v mierke. Vlastná schéma],
) <fig:rezonator>

#karta-pristroja(
  [„Vec“ (Zlatoust)],
  krajina: [Sovietsky zväz],
  autor: [Lev Termen v tajnom laboratóriu NKVD],
  pouzivany: [1945 – 1952 v knižnici a pracovni amerických veľvyslancov v Moskve],
  rozmery: [plechovka s priemerom asi 24~mm, anténa 23~cm, spolu 31~g],
  napajanie: [nijaké, energiu dodával rádiový lúč zvonka],
  dosah: [závisel od sily vysielača; FBI ho skúšala na vzdialenosť 23~m],
  odhalenie: [10. septembra 1952, prijímačom počas sovietskeho ožarovania],
)

Vo Washingtone prevzalo zariadenie laboratórium FBI. Jeho technici ho skúmali 16. a 17. septembra a už vtedy určili, že ide o dutinový rezonátor. Spolu s Námorným výskumným laboratóriom do 1. decembra 1952 napísali podrobnú správu a mali dve vlastné funkčné kópie. Na rozbore sa podieľali aj Briti. Peter Wright, vtedy inžinier vo firme Marconi a neskôr dôstojník britskej kontrarozviedky MI5, zariadenie po večeroch skúmal desať týždňov a sprevádzkoval ho na kmitočte 800~MHz. Vo svojich pamätiach neskôr písal, že Američania si s erbom nevedeli rady, odtajnené dokumenty FBI však ukazujú opak @cryptomuseum-thing. Briti podľa neho postavili vlastný systém s krycím názvom Satyr a v 50. rokoch ho používali spolu s Američanmi, Kanaďanmi a Austrálčanmi. CIA si zasa dala podobné ploštice vyvíjať v holandskom radarovom laboratóriu v Noordwijku, ktoré pre ňu pod krycím názvom Easy Chair od roku 1955 vyrábalo celé generácie odpočúvacích zariadení. Ucho, ktoré Sovieti vymysleli proti Západu, začalo počúvať aj pre Západ. A Západ nepočúval len cudzími vynálezmi: americké a britské služby sa v tých istých rokoch napojili v Berlíne tunelom na sovietske telefónne linky.

Širšia verejnosť sa o erbe dozvedela až o osem rokov neskôr. Krátka zmienka v novinách z roku 1953 zapadla a americká vláda mlčala, pretože chcela zariadenie najprv preskúmať a nechávala si ho na chvíľu, keď sa bude hodiť @cia2020. Tá prišla v máji 1960. Sovieti 1. mája zostrelili nad Uralom americké špionážne lietadlo U-2 a zajali jeho pilota. Americká vláda najprv tvrdila, že išlo o lietadlo na výskum počasia, a lety priznala, až keď Sovieti ukázali živého pilota. Sovietsky zväz potom zvolal Bezpečnostnú radu OSN, aby celý svet videl, ako Američania porušujú cudzí vzdušný priestor. Na štvrtý deň rokovania, 26. mája 1960, ukázal americký veľvyslanec pri OSN Henry Cabot Lodge delegátom drevený erb, podľa CIA repliku. Otvoril ho, ukázal anténu pod orlím zobákom a vysvetlil, ako sa zariadenie dostalo do veľvyslancovej pracovne. Sovietsky minister zahraničných vecí Andrej Gromyko sa posmešne spýtal, z akej divadelnej hry sú tie „obrázky“. Lodge odvetil:

#z-pramena[Henry Cabot Lodge v Bezpečnostnej rade OSN, 26. mája 1960, vlastný preklad, porovnaj @un1960][
  Nepredložil som nijaké obrázky ani umelecké diela. Predložil som drevenú rezbu veľkej pečate Spojených štátov, ktorú niekoľkí Rusi darovali americkému veľvyslancovi v Sovietskom zväze a ktorá visela v jeho pracovni za stolom. Bolo v nej elektronické zariadenie, vďaka ktorému mohli ľudia zvonka, vybavení istým druhom technického prístroja, počuť všetko, čo sa tam dialo. Je to priamy, čerstvý a pravý dôkaz toho, aká účinná a dôkladná je sovietska špionáž.
]

Lodgeovo vystúpenie sa stalo slávnym, no slovo „čerstvý“ celkom neplatilo. Objav bol osem rokov starý a erb pätnásť. Washington ho tajil, aj preto, že prezradiť, že ste niečo našli, znamená prezradiť aj to, že viete, čo hľadať, a vytiahol ho, až keď potreboval ukázať, že špehujú obe strany.

== Hudobník v šaraške

Zariadenie v erbe zostrojil muž, ktorého meno pozná každý milovník elektronickej hudby. Lev Termen, na Západe známy ako Leon Theremin, sa narodil v roku 1896 v Petrohrade. Ako mladý fyzik pracoval v Ioffeho fyzikálno-technickom ústave a zostrojil tam vysokofrekvenčný prístroj na presné meranie vlastností plynov. V roku 1920 si všimol, že sa tón prístroja mení, keď okolo neho hýbe rukou. Z náhodného objavu vznikol jeden z prvých elektronických hudobných nástrojov na svete, theremin, na ktorý sa hrá bez dotyku: jedna ruka pri anténe mení výšku tónu, druhá pri druhej anténe jeho hlasitosť (obrázok~@fig:termen-1928).

#figure(
  placement: auto,
  image("../obrazky/ch26/26-03-termen-1928.jpg", width: 72%),
  caption: [Lev Termen ukazuje vnútro svojho nástroja, na ktorý sa hrá „zo vzduchu“. Fotografia z novín _The New York Times_ z 29. januára 1928, voľné dielo],
) <fig:termen-1928>

#osobnost("Lev Termen (1896 – 1993)")[
  Termen predviedol svoj nástroj v 20. rokoch v Európe a koncom roka 1927 odcestoval do Spojených štátov, kde hral s Newyorskou filharmóniou a v New Yorku si otvoril laboratórium. Vymyslel aj elektronické violončelo a prístroj, ktorý menil pohyby tanečníkov na zvuk. Oženil sa s afroamerickou baletkou Laviniou Williamsovou, čo vo vtedajšej Amerike vyvolalo pohoršenie. V roku 1938 náhle zmizol. Jeho žena tvrdila, že ho z ateliéru odviedli Rusi. Podľa iných svedectiev mal v Amerike problémy s daňami a dlhmi a on sám neskôr hovoril, že odišiel z obáv z blížiacej sa vojny. Čo z toho je pravda, sa presne nevie. Doma ho zatkli, poslali do zlatých baní na Kolyme a potom do šarašky, tajného väzenského laboratória, kde pracoval spolu s leteckým konštruktérom Andrejom Tupolevom a budúcim otcom sovietskych rakiet Sergejom Koroľovom. Na slobodu sa dostal v roku 1947, pre tajnú službu pracoval do roku 1966 a potom učil na konzervatóriu a na Moskovskej univerzite. Na Západ sa dostal až v roku 1989 ako deväťdesiatdvaročný, v roku 1991 vystúpil na Stanfordovej univerzite. Zomrel v Moskve v roku 1993.
]

Šaraška bola zvláštny vynález stalinského systému. Väzni v nej mali lepšie jedlo ako v tábore, mali knihy, prístroje a kolegov, ale nemali slobodu, a o tom, či ju niekedy dostanú, rozhodovali výsledky ich práce. Termen v nej dostal na starosť ďalších väzňov a okrem erbu vraj zostrojil ešte jedno zariadenie. Vie sa o ňom oveľa menej a väčšinou len z neskorších rozprávaní. Bol to systém s krycím názvom Buran, ktorý mal z diaľky mieriť infračervený lúč na okno a z chvenia skla zachytávať rozhovory v miestnosti. Zaň vraj dostal v roku 1947 Stalinovu cenu, najvyššiu sovietsku štátnu cenu za vedu. Ak je to pravda, dostal väzeň, ktorý práve vyšiel zo šarašky, štátnu cenu za to, že naučil štát lepšie počúvať.

#figure(
  placement: auto,
  image("../obrazky/ch26/26-13-termen-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Lev Termen v tajnom väzenskom laboratóriu v 40. rokoch, pri dverách stráž. Ilustrácia vytvorená umelou inteligenciou],
) <fig:termen-ai>

Erb a theremin majú viac spoločného, než by sa zdalo. V oboch prípadoch Termen využil to, že nepatrná zmena v okolí rozladí vysokofrekvenčný obvod: pri theremine ju spôsobí ruka pri anténe, v erbe membrána, ktorá sa pri slove chveje pred kolíkom. Hudobník a konštruktér ploštíc bol ten istý človek s tou istou myšlienkou. Raz ju použil na to, aby ľudia počuli hudbu zo vzduchu, inokedy na to, aby iní počuli to, čo im nikto nechcel povedať.

== Mikrofón, energia, cesta von

Erb je výnimočný tým, ako obišiel podmienky, ktoré musí splniť každá iná ploštica. Ak ich poznáme, rozumieme takmer celým dejinám odpočúvania, od tajomníka s uchom pri dverách po program v mobilnom telefóne. Sú tri. Najprv treba zvuk zachytiť. Potom treba mať energiu, z ktorej zariadenie žije. A napokon treba zachytený zvuk dostať von, k niekomu, kto ho bude počúvať.

#pojem-box("ploštica", slovnik: [skryté odpočúvacie zariadenie: mikrofón so zdrojom energie a cestou, ktorou sa zvuk dostane k počúvajúcemu (drôt, rádio, záznam).])[
  Skryté zariadenie, ktoré zachytáva zvuk v miestnosti a prenáša ho k tomu, kto počúva. V angličtine sa mu hovorí _bug_, chrobák. Od ploštice treba odlíšiť odpočúvanie linky, pri ktorom sa do miestnosti nič nevkladá a stačí sa napojiť na telefónne vedenie.
]
#do-slovnika("odpočúvanie linky")[odpočúvanie telefónu napojením na vedenie alebo ústredňu; do miestnosti sa pritom nič nevkladá.]

Mikrofón je najmenší problém. Malý mikrofón sa dal postaviť už v 40. rokoch a dnes majú mikrofóny v telefónoch rozmery niekoľkých milimetrov. Ťažšia je energia. Batéria sa vybije, a kto ju chce vymeniť, musí sa do miestnosti vrátiť, čím riskuje, že ho chytia. Preto si ploštice odjakživa kradnú energiu, kde sa dá: z elektrickej siete, z telefónneho vedenia, zo zariadenia, v ktorom sú ukryté. Termenov erb nekradol nič, energiu dostával zvonka spolu s lúčom. Lúče na americké veľvyslanectvo mierili Sovieti aj neskôr. Od roku 1953 do roku 1976 ožarovali budovu na Novinskom bulvári mikrovlnami z obytného domu cez ulicu. Na čo presne, sa nikdy oficiálne nevysvetlilo, a epizóda vošla do dejín pod názvom moskovský signál.

Najťažšia je však cesta von. Drôt v stene prezradí každá prehliadka, ktorá stenu otvorí. Rádiový vysielač sa dá zachytiť prijímačom, a preto technici pri prehliadke prelaďujú celé pásmo a hľadajú signál, ktorý tam nepatrí. Záznam na pásku či do pamäte je bezpečnejší, ale niekto si ho musí vyzdvihnúť. Každá ploštica je preto kompromisom medzi tým, ako dlho vydrží, ako ďaleko dosiahne a ako ľahko ju nájdu, a jej tvorcovia ho riešia s každou novou technikou znova.

#co-by-ste-usudili[
  Predstavte si, že ste začiatkom 80. rokov zodpovední za bezpečnosť amerického veľvyslanectva v Moskve. Miestnosti sa prehľadávajú, najtajnejšie depeše sa píšu v tienenej miestnosti, ktorú strážia vojaci námornej pechoty, a z budovy odchádzajú zašifrované. Rádiové pásma sú čisté. Kde by ste ploštice hľadali, keby ste mali dôvod myslieť si, že Moskva aj tak vie, čo v depešiach stojí, a šifra je bezpečná?
]

== Budova, ktorá počúvala

Nápoveď prišla od spojenca. V roku 1983 našli podľa neskorších správ Francúzi na svojom veľvyslanectve plošticu v ďalekopise, zariadení, ktoré prenášalo depeše po linke a tlačilo ich na papier, a upozornili na to Američanov. Americká Národná bezpečnostná agentúra (NSA), ktorá zodpovedala za ochranu vládnej komunikácie, z toho vyvodila znepokojivý záver. Ak sú ploštice v strojoch, ktoré píšu, šifra nepomôže, pretože text unikne skôr, ako ho niekto zašifruje.

Podľa histórie, ktorú o projekte neskôr napísala a odtajnila sama NSA, agentúra nedôverovala ani ministerstvu zahraničných vecí, ani CIA, a tak si plán pripravila sama. Vo februári 1984 ho schválil prezident Ronald Reagan. Plán dostal krycí názov Gunman. Na veľvyslanectve v Moskve mali vymeniť všetku elektroniku, ktorá spracúvala utajované informácie, od písacích strojov po šifrovacie zariadenia, a starú techniku previezť domov a rozobrať. Úloha to bola ťažšia, než sa zdá. V sovietskej sieti bolo napätie 220~voltov a americké obchody predávali stroje na 110. NSA preto zohnala len päťdesiat z asi dvestopäťdesiatich písacích strojov, ktoré potrebovala, a vymieňala najprv tie najcitlivejšie. Zásielky putovali v obaloch, na ktorých by sa prezradil každý pokus o otvorenie. Keď prvé debny dorazili do Moskvy, sovietska strana na druhý deň vypla výťah v budove „pre preventívnu údržbu“. Američania tak vyniesli ručne na povalu desať ton novej techniky, odtiaľ ju rozniesli do kancelárií a jedenásť ton starej zniesli dolu @cryptomuseum-selectric.

V centrále NSA vo Fort Meade potom technici prezerali každú súčiastku. Vedúci tímu Walter Deeley sľúbil päťtisíc dolárov tomu, kto ako prvý nájde plošticu. Podarilo sa to 23. júla 1984 večer. Jeden z technikov, ktorého meno pramene uvádzajú rôzne, si všimol nezvyčajný detail pri vypínači elektrického písacieho stroja IBM Selectric a dal celý stroj prežiariť röntgenom. Na snímke sa okolo klávesnice objavila spleť elektroniky, ktorú tam nikto nečakal. Odmena patrila jemu. Postupne našli ploštice v šestnástich strojoch. Všetky tieto stroje poslali na veľvyslanectvo v Moskve a na konzulát v Leningrade v rokoch 1976 až 1984, a teda niektoré počúvali osem rokov.

#ako-to-fungovalo[
  Písací stroj IBM Selectric nemal páky s písmenami, ale guľatú hlavicu so všetkými znakmi, ktorá sa pri každom stlačení klávesu otočila a naklonila tak, aby na papier dopadol správny znak (obrázok~@fig:selectric). Pokyn, ako sa má hlavica pohnúť, dávalo šesť páčok, ktoré sa pri každom klávese nastavili do inej kombinácie, podobne ako šesť bodov Braillovho písma tvorí pre každé písmeno iný vzor. Sovietska ploštica mala všetky tri časti každej ploštice. Mikrofón nahradilo šesť drobných magnetov: Sovieti vymenili šesť páčok za rovnako vyzerajúce s magnetom na špičke a do dutej hliníkovej tyče, ktorá nesie mechanizmus klávesnice, vložili oproti nim šesť citlivých snímačov magnetického poľa. Z ich kombinácie sa dalo takmer vždy určiť, ktoré písmeno sa práve napísalo; veľké a malé písmená ploštica nerozlišovala a zvyšok sa dopočítal. Energiu brala z napájania stroja cez súčiastku ukrytú pri vypínači, niektoré verzie z batérie. A cestou von bolo rádio: znaky ukladala do malej pamäte na osem znakov, a keď sa naplnila, odoslala ich v krátkej dávke na kmitočte blízko televízneho vysielania, aby v ňom zanikla, k neďalekému sovietskemu odpočúvaciemu stanovišťu. Sovieti ju zapínali na diaľku, keď bol stroj zapnutý @cryptomuseum-selectric.
]

#figure(
  context scale(118%, reflow: true, schema-selectric(states.colors.get().primary)),
  caption: [Ploštica v písacom stroji IBM Selectric: magnety na šiestich páčkach, snímače v dutej tyči, pamäť na osem znakov a krátke rádiové dávky. Zjednodušené, nie v mierke. Vlastná schéma podľa opisu NSA a Crypto Museum],
) <fig:selectric>

Ploštica v písacom stroji patrí k prvým známym útokom, ktoré namiesto šifry mierili na samotný text. Jej najdôležitejšie poučenie však presahuje šifry: zariadenie, ktoré si kúpite a prinesiete do kancelárie, môže byť nebezpečnejšie ako mikrofón v stene, pretože mu veríte. Dnes sa uvádza ako učebnicový príklad útoku na dodávateľský reťazec, v ktorom nejde len o to, čo stroj robí, ale aj o to, kadiaľ k vám prišiel a kto ho mal cestou v rukách.

Na americkom veľvyslanectve v Moskve sa medzitým odohrával ešte väčší príbeh. Stará budova na Novinskom bulvári bola od začiatku tesná, a tak sa obe vlády v časoch uvoľnenia dohodli, že si každá postaví nové sídlo v hlavnom meste tej druhej. Dohoda z roku 1972 mala jednu drobnosť, na ktorú sa neskôr často spomínalo: americké veľvyslanectvo mala stavať sovietska firma a betónové stĺpy a nosníky si smela vyrobiť mimo staveniska, kam Američanov nepustili. Sovieti pri stavbe svojho veľvyslanectva vo Washingtone naopak stáli pri každom kroku a oceľové nosníky si dali prežiariť röntgenom @csmonitor1987. V máji 1980 utiekol na Západ dôstojník KGB Viktor Šejmov a CIA povedal, že budova bude jediným obrovským odpočúvacím systémom. Výbor pod vedením CIA sa však rozhodol nechať Sovietov stavať a ploštice potom odstrániť @seattletimes1990.

Odchýlky od projektu sa objavovali od roku 1982 a v auguste 1985 Američania sovietskych robotníkov bez varovania vykázali zo stavby. Protišpionážne tímy potom pracovali v úplnom tichu, pretože predpokladali, že niektoré ploštice počúvajú. Búrali steny a prežarovali betón röntgenom. Ploštice našli zaliate v prefabrikovaných dieloch spolu s plechovkami, rúrkami aj kľúčmi, ktoré tam niekto nahádzal, aby hľadanie sťažil. Iné boli ukryté v miestach, kde sa zvárali oceľové nosníky, a vyrobené z materiálu s rovnakou hustotou ako kov, aby ich röntgen nerozoznal. Mikrofónom tu bola samotná stavba. Ako sa zachytené dostávalo von, sa úplne nevie, no technikov zaujali zlaté drôtiky spájajúce výstuž v betóne a podľa amerických novín aj predmet v tvare motýlika, ktorému dali meno Batwing a ktorý pokladali za zdroj energie na sto rokov. Člen výboru Snemovne reprezentantov o budove neskôr povedal, že je to „osemposchodový mikrofón“ @seattletimes1990.

Stavbu zastavili. Vo Washingtone sa na oplátku sovietski diplomati nesmeli nasťahovať do svojho nového veľvyslanectva. Spor sa ťahal takmer desať rokov, prežil Gorbačovovu vládu aj Sovietsky zväz a vyriešil sa až v roku 1994. Američania horné tri poschodia budovy zbúrali a namiesto nich vlastnými robotníkmi postavili štyri nové. Do budovy sa nasťahovali v roku 2000. Utajované veci sa v nej odvtedy riešia len na horných poschodiach, ktoré postavili Američania. V dolných, ktoré stavali Sovieti, sa dlho vybavovali víza.

== Páska na dverách

Trinásť rokov predtým, ako Američania vykázali sovietskych robotníkov zo stavby, sa vo Washingtone jedna ploštica postarala o škandál, ktorý sa dodnes pokladá za najväčší v dejinách amerického prezidentstva. Nebol pri nej nijaký geniálny vynálezca, len skupina mužov, ktorí si mysleli, že vedia, čo robia.

Na jar 1972 sa americký prezident Richard Nixon uchádzal o druhé funkčné obdobie. Výbor pre jeho znovuzvolenie mal šéfa bezpečnosti Jamesa McCorda, bývalého dôstojníka CIA, a v tichosti financoval skupinu, ktorej sa hovorilo „inštalatéri“, pretože vznikla v roku 1971 v Bielom dome na upchávanie únikov utajovaných informácií. Dostala za úlohu odpočúvať ústredie Demokratickej strany v administratívnej budove komplexu Watergate na brehu Potomacu (obrázok~@fig:watergate). Na tretí pokus sa jej ľudia dostali do kancelárií 28. mája. McCord tam umiestnil ploštice do dvoch telefónov. Energiu brali, ako bolo pri telefónnych plošticiach bežné, z vedenia a hovory posielali slabým rádiom do motela cez ulicu, kde ich jeho pomocník nahrával. Jeden vysielač však nefungoval a druhý zachytával väčšinou súkromné rozhovory sekretárok, ktoré si požičiavali telefón. Šéf volebného výboru John Mitchell bol prepismi vraj sklamaný.

#figure(
  placement: auto,
  image("../obrazky/ch26/26-04-watergate.jpg", width: 85%),
  caption: [Komplex Watergate vo Washingtone na fotografii, ktorá slúžila ako vládny dôkaz č. 1 na súde s vlamačmi. Národný archív USA, voľné dielo],
) <fig:watergate>

Muži sa preto rozhodli vrátiť a chybnú plošticu vymeniť. V noci zo 16. na 17. júna 1972 prelepil McCord jazýčky zámkov na niekoľkých dverách z garáže do schodiska lepiacou páskou, aby sa za nimi dvere nezamkli. Prelepil ich však vodorovne, takže páska vytŕčala z hrany dverí a bolo ju vidieť. Krátko po polnoci nastúpil na nočnú zmenu dvadsaťštyriročný strážnik súkromnej bezpečnostnej agentúry Frank Wills, ktorý zarábal osemdesiat dolárov týždenne. Asi o jednej v noci si pásku všimol, pomyslel si, že ju tam nechal niekto z údržby, odlepil ju a pokračoval v obchôdzke. Keď sa okolo tých istých dverí vracal asi o trištvrte na dve, páska tam bola znova (obrázok~@fig:watergate-ai).

#figure(
  placement: auto,
  image("../obrazky/ch26/26-12-watergate-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: strážnik Frank Wills v noci na 17. júna 1972 nachádza na dverách v suteréne Watergate lepiacu pásku cez zámok. Ilustrácia vytvorená umelou inteligenciou],
) <fig:watergate-ai>

Wills nič nevyšetroval a nehral sa na hrdinu. Zdvihol telefón a zavolal políciu. Do zápisníka si poznamenal čas: 1.47~h. Policajti z najbližšieho okrsku dorazili do troch minút, oblečení ako hipisáci, pretože mali službu v civile. Poschodie za poschodím prehľadávali budovu, kým v kanceláriách Demokratickej strany nenašli päť mužov s fotoaparátom, vysielačkami a novou plošticou, ktorá bola maskovaná ako hlásič dymu. Pozorovateľ v motele oproti videl, ako sa na poschodí rozsvecujú svetlá, a varoval ich vysielačkou, no príliš neskoro.

To, čo nasledovalo, už nebol príbeh o plošticiach, ale o tom, ako sa zametajú stopy. Novinári Bob Woodward a Carl Bernstein z denníka _The Washington Post_ zistili, že McCord pracoval pre prezidentov volebný výbor a že peniaze vlamačov pochádzali z volebných darov. Vyšetrovanie sa dostávalo čoraz bližšie k Bielemu domu a v lete 1973 zaznela pred senátnym výborom veta, ktorá rozhodla. Jeden z Nixonových pomocníkov priznal, že si prezident od februára 1971 dával tajne nahrávať rozhovory. Tajne nahrávali už Roosevelt, Kennedy aj Johnson, no nikto tak sústavne ako Nixon: celý systém v Oválnej pracovni a v ďalších miestnostiach zaznamenal vyše 3~400 hodín. Na jednej z nahrávok z 23. júna 1972, len šesť dní po vlámaní, Nixon schválil plán, podľa ktorého mala CIA zastaviť vyšetrovanie FBI. Keď Najvyšší súd v lete 1974 nariadil pásky vydať, nemal Nixon už nijakú obranu. Odstúpil 9. augusta 1974, aby predišiel odvolaniu v Kongrese, ako prvý americký prezident v dejinách. Pred súd sa nikdy nepostavil: o mesiac mu jeho nástupca Gerald Ford udelil milosť.

Nixona tak nezničila ploštica, ktorú jeho ľudia umiestnili v cudzej kancelárii, ale mikrofóny, ktoré si dal nainštalovať vo vlastnej. Ucho v stene počúva každého, aj toho, kto ho tam dal. A strážnik, ktorý celú vec spustil, z nej nemal nič. Podľa novín dostal po vlámaní zvýšenie platu o dva a pol dolára týždenne, z práce odišiel, zahral si sám seba vo filme _Všetci prezidentovi muži_ a zomrel v roku 2000 v chudobe.

#film-box("Rozhovor (1974)")[
  Film Francisa Forda Coppolu _Rozhovor_ (_The Conversation_) rozpráva o Harrym Caulovi, ktorého hrá Gene Hackman. Je to najlepší odborník na odpočúvanie v San Franciscu, uzavretý samotár, ktorý tvrdí, že ho nezaujíma, čo jeho klienti so záznamami urobia. Do kín prišiel v apríli 1974, štyri mesiace pred Nixonovou demisiou, a v máji vyhral Zlatú palmu v Cannes. Diváci ho preto brali ako film o Watergate, hoci Coppola napísal scenár už v polovici 60. rokov a film natočil skôr, ako sa najväčšie odhalenia dostali do novín. Technickým poradcom bol súkromný detektív Hal Lipset a technika vo filme zodpovedá tomu, čo sa vtedy naozaj používalo. Najsilnejšia je záverečná scéna. Caul je presvedčený, že ho niekto odpočúva vo vlastnom byte. Rozoberie podlahu, steny aj telefón, no nenájde nič a celý zničený si sadne a hrá na saxofón, jedinú vec, ktorú nechal celú. Martin Kaiser, ktorý podľa vlastných slov filmárom radil, neskôr povedal, že scénu inšpirovali Termenove pasívne ploštice: Caul plošticu nemohol nájsť, pretože bola v samotnom nástroji.
]

#mytus[
  Ploštica v olivke v pohári martini patrí k najznámejším obrazom odpočúvania 60. rokov. V pohári mala byť napodobenina olivky s paprikou, v paprike mikrofón a v špáradle drôtik ako anténa. Vymyslel ju Hal Lipset, ten istý detektív, ktorý neskôr radil filmárom pri _Rozhovore_. Vo februári 1965 ju predviedol pri vypočúvaní v americkom Senáte a fotografie „odpočúvajúceho martini“ sa objavili v novinách aj v časopise _Life_. Podľa historika Briana Hochmana to však bolo najmä dobre pripravené divadlo. Predsedajúci senátor vopred súhlasil, že Lipset ukryje v sále mikrofón a sám bude predstierať prekvapenie, a podobnú šou predviedol Lipset Senátu už v roku 1959. V spomienkach sa z toho napriek tomu stal príbeh o martini, ktoré odpočúvalo Kongres a vraj urýchlilo zákony proti odpočúvaniu @hochman2016.
]

== Lúč na okne a žiarovka

Termenov Buran, ak fungoval tak, ako sa o ňom rozpráva, naznačil ešte jednu cestu, ako sa dostať k rozhovoru: nevkladať do miestnosti nič a počúvať predmety, ktoré už v nej sú. Každý zvuk je chvenie vzduchu a vzduch rozochveje všetko, na čo narazí, aj okennú tabuľu. Chvenie je nepatrné, no merateľné. Stačí na sklo namieriť lúč svetla a sledovať, ako sa odráža.

#ako-to-funguje[
  Laserový mikrofón je ucho bez mikrofónu v miestnosti: mikrofónom je samotné okno, energiu dodáva lúč zvonka a cestou von je odrazené svetlo (obrázok~@fig:laser). Prístroj mieri na okno neviditeľný infračervený lúč. Hlasy rozkmitajú sklo a to sa okom nepostrehnuteľne prehýba dnu a von. Odrazený lúč sa preto chveje ako „zajačik“ zo zrkadla na stene, ktorý sa roztrasie pri najmenšom pohybe ruky, a jeho stopa sa na snímači posúva. Presnejšie prístroje merajú interferenciou priamo, o koľko sa predĺžila alebo skrátila dráha svetla, čo sú zlomky jeho vlnovej dĺžky. Snímač tieto zmeny premení na elektrický signál, z ktorého po odfiltrovaní šumu vznikne zvuk. Lúč môže mieriť aj na predmet za oknom, napríklad na obraz alebo vázu. Brániť sa dá záclonami, hudbou, zariadením, ktoré sklo jemne rozochveje šumom, alebo sklom, ktoré pohltí infračervené svetlo. Dvojité okno útok aspoň sťaží.
]

#figure(
  context scale(118%, reflow: true, schema-laser(states.colors.get().primary)),
  caption: [Laserový mikrofón: lúč sa odráža od okna, ktoré rozochvela reč, a jeho chvenie sa v prijímači mení na zvuk. Bodkovaná čiara ukazuje novší postup, pri ktorom sa ďalekohľadom sleduje svetlo visiacej žiarovky. Vlastná schéma],
) <fig:laser>

Laserové mikrofóny sa dnes dajú kúpiť a vo filmoch ich používa každý druhý agent. Výskum medzitým zašiel ďalej. V roku 2014 predstavili vedci z Massachusettského technologického inštitútu, Microsoftu a Adobe „vizuálny mikrofón“. Videokamerou natáčali predmety v miestnosti, kde znela reč alebo hudba, napríklad vrecko od čipsov, alobal, hladinu vody v pohári či listy izbovej rastliny, a z nepatrných pohybov, ktoré oko nevidí, počítač zrekonštruoval zvuk. Zrozumiteľnú reč získali z vrecka od čipsov natočeného zo vzdialenosti asi štyri a pol metra cez zvukotesné sklo. Potrebovali na to rýchlu kameru, ktorá nasníma tisíce snímok za sekundu, no aj obyčajné video podľa nich môže prezradiť, koľko ľudí v miestnosti hovorí a či ide o muža, alebo o ženu @davis2014.

O šesť rokov neskôr ukázali výskumníci z izraelskej Ben-Gurionovej univerzity a Weizmannovho inštitútu, že stačí ešte menej. Ich postup nazvaný Lamphone používa ďalekohľad a elektrooptický snímač za niekoľko stoviek dolárov, namierené na visiacu žiarovku. Zvuk v miestnosti žiarovku jemne rozkýve a do ďalekohľadu z nej preto dopadá raz o niečo viac, raz o niečo menej svetla. Snímač tieto zmeny meria priebežne, takže sa dá počúvať v reálnom čase. Zo vzdialenosti asi dvadsaťpäť metrov zachytili prehrávaný prejav tak zreteľne, že ho zvládol program na automatický prepis reči, a pieseň skupiny Beatles _Let It Be_ spoznala aplikácia na určovanie hudby. Postup zatiaľ funguje len pri visiacej žiarovke a pri hlasnejšom zvuku, než je bežný rozhovor @nassi2020. Kryptológ Dan Boneh zo Stanfordovej univerzity to napriek tomu nazval krásnou ukážkou postranného kanála a pripomenul, že útoky sa časom iba zlepšujú @greenberg2020.

Žiarovka a vrecko od čipsov sú zatiaľ skôr vedeckým pokusom než nástrojom tajných služieb, no ukazujú, kam sa odpočúvanie posunulo. Termenov erb bolo treba vniesť do miestnosti ako dar. Laserový mikrofón už nepotreboval do miestnosti vstúpiť, ale musel vidieť okno. Dnešné postupy si vystačia s čímkoľvek, čo sa chveje a na čo sa dá pozrieť. Odborníci na bezpečnosť tomu hovoria postranný kanál: informácia neuniká dverami, ktoré strážime, ale cestou, o ktorej sme nevedeli, že existuje.

#do-slovnika("postranný kanál")[nečakaná cesta, ktorou unikajú informácie mimo stráženého spojenia: chvenie okna či žiarovky, zvuk klávesnice, spotreba prúdu, elektromagnetické vyžarovanie prístrojov.]

== Proti uchu

Kto vie, že ho môžu počúvať, bráni sa najprv tým, že hľadá. Prehliadky priestorov, ktoré začali s Bezjianovým prijímačom, sa stali bežnou súčasťou života veľvyslanectiev, ministerstiev a veľkých firiem. Technici prelaďujú rádiové pásma, špeciálnym detektorom hľadajú polovodiče aj vo vypnutej elektronike, prežarujú predmety röntgenom a kontrolujú elektrické rozvody. Po projekte Gunman k tomu pribudla kontrola všetkého, čo sa do budovy prinesie, či už ide o písací stroj, alebo o dar od pionierov.

#do-slovnika("prehliadka priestorov (sweep)")[systematické hľadanie ploštíc v miestnosti, aute či telefóne: prelaďovanie rádiových pásiem, hľadanie elektroniky detektorom polovodičov, prežarovanie predmetov röntgenom, kontrola elektrických rozvodov.]

Druhou obranou je miestnosť, do ktorej sa zvuk nedostane a z ktorej sa nič nevyžiari. Americké úrady ju nazývajú SCIF. Písmeno C v skratke znamená „oddelený“ a pripomína zásadu, ktorú poznal už Kautilja: kto nič nevie, nič neprezradí. Môže to byť miestnosť bez okien s tienenými stenami v budove ministerstva, ale aj dočasný priestor zriadený v hotelovej izbe. Keď bol prezident Barack Obama v marci 2016 na Kube a v Bruseli vtedy vybuchli bomby, dostával správy v takejto miestnosti v Havane. Ani americký prezident sa v cudzom meste nespolieha na steny, ktoré nepostavili jeho ľudia.

#do-slovnika("SCIF (zabezpečená miestnosť)")[tienená miestnosť na prácu s najcitlivejšími utajovanými informáciami, z ktorej neunikne zvuk ani elektromagnetické vyžarovanie; môže byť aj dočasná, napríklad v hotelovej izbe.]

Treťou obranou, najstaršou a najlacnejšou, je mlčanie. Diplomati v krajinách, kde predpokladali odpočúvanie, si dôležité veci písali na papier a ten potom pálili, púšťali rádio, kým sa rozprávali, alebo chodili na prechádzky do parku. Ako hlboko sa táto opatrnosť zaryje do človeka, ukazuje príbeh z Prahy. Václav Havel, ktorého Štátna bezpečnosť roky odpočúvala, ešte na Štedrý večer roku 1989, päť dní pred voľbou za prezidenta, presúval rokovania zo svojho bytu o poschodie nižšie k susedom. Nebolo to bezdôvodné: Štátna bezpečnosť vtedy ešte existovala a zrušili ju až vo februári 1990. Aj ako prezident zvolával dôležité porady do hradnej reštaurácie Vikárka, pretože predpokladal, že v jej stredovekých klenbách na rozdiel od prezidentskej kancelárie nebudú ploštice. Týždeň po nástupe do funkcie prišiel na obhliadku zámku v Lánoch a jeho sprievod tam objavil akúsi obrovskú vysielačku. Havel si do dôverného záznamu poznamenal: „Všetko je nepochybne stále odpočúvané, vrátane parku. Ale to nám je jedno“ @kaiser2019. Ako Štátna bezpečnosť odpočúvala byty disidentov a celé hotely, bude jednou z tém osemnástej kapitoly. Havlova poznámka však hovorí ešte o niečom: ucho v stene sa z budovy odstraňuje ťažšie, než sa zdá, a nedôvera, ktorú zasialo, mizne ešte pomalšie.

Štvrtou obranou je zákon a jeho moderný príbeh sa začína pri Watergate. Po ňom a po novinových odhaleniach, že CIA sledovala vlastných občanov, vyšetroval v roku 1975 senátny výbor pod vedením senátora Franka Churcha, čo CIA, FBI a NSA robili za chrbtom verejnosti. Odhalil sledovanie a rozvracanie občianskych hnutí aj to, že CIA a FBI tajne otvorili a odfotografovali vyše dvestopätnásťtisíc listov. Z jeho zistení vzišiel v roku 1978 zákon, podľa ktorého potrebujú služby na spravodajské odpočúvanie na americkej pôde povolenie zvláštneho súdu. Je to tá istá zásada, o ktorú sa ľudia sporili už pri čiernych komorách: súkromie rozhovoru je právo a štát doň smie vstúpiť len so súhlasom sudcu. Že americké úrady svoje povolenia neskôr vyložili širšie, než zákon dovoľoval, rozhodli súdy až po odhaleniach Edwarda Snowdena.

== Steny majú uši

Od erbu v knižnici Spaso House uplynulo vyše osemdesiat rokov. Ploštice sa za ten čas zmenšili z plechovky veľkej ako náprstok na čip, ktorý by sa zmestil na necht. Ich podstata sa však nezmenila. Stále potrebujú zachytiť zvuk, mať z čoho žiť a dostať ho von. A stále platí, že najnebezpečnejšie je to ucho, o ktorom nevieme, že môže počúvať: dar, ktorý by bolo nezdvorilé odmietnuť, stroj od dodávateľa, ktorému veríme, budova, ktorú postavil niekto iný, okno, za ktorým sa cítime bezpečne, a žiarovka nad stolom.

Termenov princíp prežil studenú vojnu v podobe, ktorú by si sám nevedel predstaviť. Zariadenie bez batérie, ktoré ožije, až keď ho zasiahne signál zvonka, nosí dnes takmer každý z nás. Bezkontaktné platobné karty, cestovné lístky a čipy v tovare fungujú na podobnom princípe: energiu aj otázku im dodá čítačka a čip odpovie tak, že jej signál trochu pozmení. Erbu sú najbližšie štítky na tovare, ktoré odpovedajú odrazom rádiovej vlny, a preto sa erb pokladá za predchodcu týchto čipov. Najväčšie ucho však už dávno nevisí na stene. Nosíme ho vo vrecku, nabíjame ho každý večer a sami mu dovoľujeme, aby o nás vedelo viac než ktorákoľvek ploštica.

Ucho v stene má jednu slabinu, ktorú nijaká technika neodstráni: musí byť blízko. Kto chce vedieť, čo sa deje za hranicami, na raketových základniach, na letiskách a v prístavoch krajiny veľkej ako svetadiel, s plošticou v stene nevystačí. Musí sa pozrieť zhora. O lietadlách a satelitoch, ktoré to dokázali, bude nasledujúca kapitola.

#na-cestach[
  Repliku erbu aj s fotografiami Henryho Cabota Lodgea z Bezpečnostnej rady OSN vystavuje Národné kryptologické múzeum americkej NSA pri Fort Meade v štáte Maryland, ktoré je prístupné verejnosti. Komplex Watergate vo Washingtone, so zaoblenými budovami pri rieke Potomac, slúži dodnes ako hotel, kancelárie a byty. Spaso House stojí na Spasopeskovskom námestí v moskovskej štvrti Arbat a je stále rezidenciou amerického veľvyslanca. Dnu sa bežný návštevník nedostane, no z ulice vidno priečelie domu, v ktorom sedem rokov visel erb.
]

#na-zamyslenie[
  Lamphone a vizuálny mikrofón ukazujú, že na odpočúvanie už netreba nič vniesť do miestnosti. Mali by vedci takéto postupy zverejňovať, ak ich môže zneužiť ktokoľvek, alebo je lepšie, aby o nich vedeli aj tí, ktorí sa majú brániť? A zmenilo by sa niečo na vašej odpovedi, keby proti zverejnenému postupu zatiaľ neexistovala nijaká obrana?
]

#zhrnutie[
  - *Erb s plošticou* darovali pionieri 4. augusta 1945 americkému veľvyslancovi Harrimanovi. Visel sedem rokov v knižnici a pracovni amerických veľvyslancov v Spaso House, plošticu v ňom objavili 10. septembra 1952 a verejnosti ho ukázal Henry Cabot Lodge v OSN 26. mája 1960.
  - Zariadenie zostrojil *Lev Termen*, vynálezca thereminu, ako väzeň v šaraške. Bol to *pasívny rezonátor* bez batérie a bez elektronických súčiastok, ktorý ožíval, len keď naň zvonka namierili rádiový lúč.
  - Každá ploštica potrebuje *mikrofón, energiu a cestu von*. Prehliadky priestorov hľadajú najmä tú tretiu.
  - Projekt *Gunman* (1984) odhalil ploštice v šestnástich písacích strojoch IBM Selectric z veľvyslanectva v Moskve a konzulátu v Leningrade. Ploštice čítali text ešte pred zašifrovaním. Novú budovu veľvyslanectva postavenú sovietskou firmou museli pre ploštice v betóne čiastočne zbúrať.
  - Vlámanie do *Watergate* 17. júna 1972 prezradila páska na zámku, ktorú si všimol strážnik Frank Wills. Nixona napokon prezradili jeho vlastné nahrávky a z vyšetrovaní tajných služieb, ktoré nasledovali, vzišli prísnejšie pravidlá odpočúvania (1978).
  - *Laserový mikrofón*, *vizuálny mikrofón* (2014) a *Lamphone* (2020) počúvajú bez vstupu do miestnosti cez chvenie okna, predmetov či žiarovky. Obranou sú prehliadky, zabezpečené miestnosti, mlčanie a zákon.
]
