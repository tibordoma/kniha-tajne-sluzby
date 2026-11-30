#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *
#import "ch35-schemy.typ": schema-prienik

= Nový protivník: čínska špionáž, hackeri a balón nad Amerikou

#casova-os("digitálny vek")

#uvodna-scena[
  V nedeľu 1.~apríla 2018 priletel do Belgicka pán, ktorý sa predstavoval ako Qu Hui, riaditeľ asociácie pre vedu a techniku čínskej provincie Ťiang-su. V batožine mal prázdny pevný disk, pamäťové karty, čítačku kariet, obálky so siedmimi tisíckami dolárov a papier s ručne písanými otázkami o lopatkách ventilátora leteckých motorov z kompozitných materiálov. Prišiel na stretnutie s inžinierom americkej firmy GE Aviation, s ktorým sa takmer pred rokom zoznámil v Číne. Inžinier mal priniesť pracovný počítač, na ktorom boli podľa slov pána Qu „celkom dobré veci“. Na stretnutie si vybrali kaviareň, aby ich nevideli inžinierovi kolegovia. Pán Qu bol opatrný a v správach svojim spoločníkom používal krycie mená. Nevedel však, že inžinier už päť mesiacov pracuje pre FBI a že správy, ktoré od neho dostával, písali spolu s ním americkí agenti. Belgická polícia ho na žiadosť FBI zatkla spolu s kolegom.
]

#figure(
  placement: auto,
  image("../obrazky/ch35/35-10-brusel-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: belgickí policajti zadržiavajú v apríli 2018 dôstojníka čínskej tajnej služby Jen-ťüna Süa. Kde presne v Belgicku ho zatkli, súdne dokumenty neuvádzajú, a stretnutie s inžinierom sa malo konať v kaviarni. Ilustrácia vytvorená umelou inteligenciou],
) <fig:brusel-ai>

Pán Qu sa v skutočnosti volal Jen-ťün Sü a bol zástupcom riaditeľa jedného z odborov ministerstva štátnej bezpečnosti v provincii Ťiang-su, teda čínskej tajnej služby. V októbri 2018 ho Belgicko vydalo na súd do Spojených štátov. Ešte nikdy predtým nijaká krajina Američanom nevydala čínskeho spravodajského dôstojníka. Riaditeľ FBI Christopher Wray to opísal jednou vetou: čínska vláda poverila dôstojníka svojej tajnej služby, aby kradol americké firemné tajomstvá.

Sü nehľadal vojenské plány ani mená agentov, ale vedomosti, ako vyrobiť lepší motor. Krajina, ktorá chcela za pár desaťročí dobehnúť to, čo iní budovali storočie, potrebovala technológie a know-how a jej tajné služby ich zháňali po celom svete. Niekedy na to stačilo pozvanie na prednášku, inokedy človek, ktorého nasadili k Američanom ešte počas druhej svetovej vojny, a čoraz častejšie počítač, z ktorého sa dalo potichu prejsť do cudzej siete. Rovnako vytrvalo sa Čína bránila a americká CIA, ktorá v nej mala svojich agentov, to pocítila na vlastnej sieti. Väčšinu tohto zápasu verejnosť nevidela a poznala ho len zo súdnych spisov a zo správ bezpečnostných firiem, až kým sa v roku 2023 neobjavila nad Spojenými štátmi biela guľa, ktorá zo zeme pripomínala hviezdu (mapa~@map:balon).

#mapa(
  image("../obrazky/ch35/35-01-mapa-balon.svg", width: 100%),
  [Trasa čínskeho balóna od 28.~januára do 4.~februára 2023: nad Aleutskými ostrovmi do vzdušného priestoru USA, cez Aljašku a Kanadu, nad Montanou s raketovou základňou Malmstrom a ďalej na juhovýchod k pobrežiu Južnej Karolíny. Trasa je zjednodušená, cesta z ostrova Chaj-nan cez Tichý oceán len naznačená. Podklad: Natural Earth, voľné dielo],
  placement: auto,
) <map:balon>

#minitoc

== Tisíc zrniek piesku?

Čínska komunistická strana mala vlastnú tajnú službu už v roku 1927, dve desaťročia predtým, ako prevzala moc. Ministerstvo štátnej bezpečnosti vzniklo 1.~júla 1983 zlúčením zahraničnej rozviedky a kontrarozviedky a dnes patrí k najväčším a najutajenejším tajným službám sveta. Sídli v pekinskej štvrti Si-jüan a popri ústredí má silné, do veľkej miery samostatné pobočky v provinciách. Jednou z nich je práve ministerstvo štátnej bezpečnosti provincie Ťiang-su, ktoré poslalo Süa do Belgicka.

O tom, ako čínske služby pracujú, sa na Západe dlho šírila jednoduchá predstava. Kým Rusi verbujú zradcov a platia im, Číňania vraj posielajú tisíce obyčajných ľudí, študentov, turistov a podnikateľov, a každý z nich prinesie domov len jedno zrnko piesku. Z tisícov zrniek potom doma poskladajú celú pláž. Predstava sa ujala, pretože vysvetľovala, prečo sa čínskych špiónov chytá tak málo, a zároveň robila podozrivým každého Číňana v cudzine.

#mytus[
  Obraz o tisícke zrniek piesku rozšírili v 80. a 90. rokoch americkí kontrarozviedčici a novinári, ktorí s nimi hovorili. Analytik Peter Mattis v rokoch 2011 a 2012 v odbornom časopise americkej spravodajskej komunity ukázal, že nezodpovedá ani dejinám čínskych služieb, ani prípadom, ktoré sa dostali pred súd. Čínski spravodajskí dôstojníci verbujú agentov, platia im, riadia ich a používajú krycie mená a krycie firmy rovnako ako ostatné služby. Amatérskych zberateľov informácií Čína využíva, no nie sú hlavnou metódou. Mýtus bol nebezpečný dvojnásobne: kontrarozviedka pri ňom prehliadala profesionálov, ktorí robili presne to, čo profesionáli robia, a podozrievala ľudí, ktorí nerobili nič, len pochádzali z Číny.
]

Ako vyzerá skutočný čínsky krtko, ukázal už v 80. rokoch Larry Wu-tai Chin. Čínski komunisti ho naverbovali v roku 1944, keď mal niečo vyše dvadsať rokov, a dali mu jedinú úlohu: zamestnať sa u Američanov. Dostal miesto prekladateľa pri americkej armáde, potom na konzulátoch v Šanghaji a Hongkongu a za kórejskej vojny prekladal výsluchy čínskych zajatcov. Čínskej strane pritom prezrádzal mená zajatcov, ktorí vypovedali alebo sa nechceli vrátiť do komunistickej Číny. Od roku 1952 pracoval pre CIA ako prekladateľ a analytik čínskej tlače a za takmer tridsať rokov odovzdal Pekingu spravodajské hlásenia o Číne aj posudky na kolegov. Na stopu mu prišli až v roku 1985, keď na Západ prebehol vysoký dôstojník čínskej tajnej služby a prezradil ho. Súd ho vo februári 1986 uznal vinným a v deň, keď mal počuť trest, ho našli v cele mŕtveho.

#karta-agenta(
  [Larry Wu-tai Chin],
  zil: [1922 – 1986],
  povolanie: [prekladateľ a analytik],
  pracoval-pre: [čínsku komunistickú tajnú službu, od roku 1944; v americkej armáde a od roku 1952 v CIA],
  motiv: [peniaze; za služby mu pravidelne a dobre platili],
  ako-ho-odhalili: [prezradil ho dôstojník čínskej tajnej služby Jü Čchiang-šeng, ktorý v roku 1985 prebehol do USA],
  koniec: [zatknutý 23. novembra 1985 a uznaný vinným; vo februári 1986 ho v deň, keď mal súd vyniesť trest, našli mŕtveho v cele],
)[Narodil sa v Pekingu a študoval na Univerzite Jen-čching. Z CIA odišiel do dôchodku v roku 1981, no čínskej službe posielal informácie aj potom. Bol americkým občanom a mal ženu a tri deti. V cele si podľa pitvy vzal život tak, že si cez hlavu natiahol igelitové vrece.]

== Pasca v Belgicku

Príbeh, ktorý sa skončil v Belgicku, sa začal správou na sociálnej sieti LinkedIn. V marci 2017 dostal inžinier GE Aviation, odborník na lopatky ventilátorov z kompozitných materiálov, pozvanie, aby prednášal na Nankinskej univerzite letectva a kozmonautiky. Pozval ho muž, ktorý sa predstavil ako vedúci odboru univerzity pre medzinárodnú spoluprácu. Univerzita mu mala zaplatiť cestu a inžinier spojil prednášku s rodinnou dovolenkou. Svojej firme o pozvaní nepovedal, hoci podpísal záväzok, že nebude zverejňovať jej informácie, a pred cestou si do súkromného počítača stiahol päť školiacich dokumentov GE, ktoré podliehali kontrole vývozu. V Číne ho hostiteľ zoznámil s pánom Qu. Po prednáške dostal tri a pol tisíca dolárov a pozvanie prísť znova.

#pojem-box("priemyselná špionáž", slovnik: [tajné získavanie obchodných a technických tajomstiev firiem; ak ju riadi alebo podporuje štát, hovorí sa o hospodárskej špionáži.])[
  Krádež obchodných a technických tajomstiev: výrobných postupov, výkresov, zdrojových kódov, receptúr či plánov. Robia ju konkurenčné firmy, ale aj štáty, ktoré chcú, aby ich priemysel dobehol iných bez rokov vlastného výskumu. Americké zákony od roku 1996 rozlišujú obyčajnú krádež firemného tajomstva a hospodársku špionáž, pri ktorej má mať z krádeže prospech cudzia vláda. Za tú druhú hrozia prísnejšie tresty.
]

Pozvania na prednášky boli podľa súdu Süovou metódou. Od roku 2013 pozýval do Číny odborníkov na letectvo z Ameriky aj z Európy, platil im cestu a honoráre a postupne zisťoval, čo vedia a čo by mohli priniesť. Medzi firmami, na ktorých zamestnancov sa zameral, súd menoval aj Honeywell, francúzsky Safran, holandský Stork Fokker a Boeing. Takéto verbovanie má tú výhodu, že sa nezačína zradou. Inžinier najprv len prednáša o tom, čo pozná, a za honorár, ktorý sa zdá primeraný. Až neskôr sa ukáže, že hostiteľ chce viac.

V prípade tohto inžiniera sa však FBI o jeho ceste dozvedela. V novembri 2017 ho vypočula a inžinier súhlasil, že bude spolupracovať. Ďalšiu korešpondenciu so Süom potom písal pod dohľadom agentov. Navrhol novú „výmenu“, tentoraz v Európe, kam ho vraj posiela firma. Sü súhlasil a jeho požiadavky boli čoraz konkrétnejšie: aby inžinier urobil zoznam všetkých súborov vo svojom pracovnom počítači a poslal mu ho, aby súbory skopíroval aj na prenosný disk pre istotu, aby na citlivé veci nepoužíval firemný e-mail. Bol to typický postup, ktorý by poznal každý dôstojník rozviedky. Najprv malá služba, potom väčšia a nakoniec agent, ktorý už nemôže cúvnuť.

Porota v Cincinnati uznala Süa v novembri 2021 vinným zo všetkých štyroch bodov obžaloby, zo sprisahania a pokusu o hospodársku špionáž aj o krádež firemných tajomstiev, a súd ho o rok neskôr odsúdil na dvadsať rokov väzenia. Pre FBI mal jeho prípad aj ďalšiu cenu. Z jeho telefónov a počítača sa dozvedela o ďalších operáciách ministerstva štátnej bezpečnosti v Ťiang-su, napríklad o čínskom študentovi v Chicagu, ktorý preň vyberal ľudí vhodných na verbovanie.

== Rozpadnutá sieť

Zatiaľ čo Čína kradla v Amerike, Američania sa pokúšali špehovať v Číne a v rokoch 2010 až 2012 o takmer všetko prišli. Podľa amerických predstaviteľov, ktorých citoval _The New York Times_, začala čínska kontrarozviedka jedného po druhom zatýkať a zabíjať ľudí, ktorí pre CIA pracovali. Americkí úradníci najprv odhadovali, že zahynulo osemnásť až dvadsať zdrojov, neskôr hovorili o najmenej tridsiatich stratených. Porovnávali to so škodami, ktoré v 80. a 90. rokoch spôsobili krtkovia Aldrich Ames a Robert Hanssen. CIA potom roky budovala sieť v Číne odznova.

Ako Čína agentov odhalila, je dodnes predmetom sporov. Jedno vysvetlenie hovorí o krtkovi. V januári 2018 zatkli bývalého dôstojníka CIA Jerryho Chun Shing Leeho a ten sa neskôr k spolupráci s čínskou službou priznal. Druhé vysvetlenie je technické. CIA používala na spojenie so zdrojmi systém nenápadných webových stránok, ktorý sa jej predtým osvedčil na Blízkom východe a ktorý pokladala za nedobytný. Novinári neskôr zistili, že sa stránky dali nájsť šikovne zostaveným vyhľadávaním na Googli, a agentúra Reuters v roku 2022 opísala vyše tristopäťdesiat takých stránok, určených pre zdroje v najmenej dvadsiatich krajinách. Ak to bola pravda, kontrarozviedke stačilo zistiť, kto stránky navštevuje. Mŕtva schránka na internete sa ukázala ako rovnako zraniteľná ako schránka pod kameňom v parku, len sa dala prehľadať naraz na celom svete.

== Hackeri v uniformách

Útok, o ktorom Google písal v januári 2010, trval už od polovice predchádzajúceho roka. Napadnuté boli aj desiatky ďalších firiem a organizácií a niektoré, napríklad Adobe a Juniper, to potvrdili. Útočníci sa dostali dnu cez verejne neznámu dieru v prehliadači Internet Explorer, o ktorej Microsoft vedel už od septembra. Odborníci z bezpečnostnej firmy McAfee pomenovali útok operácia Aurora podľa slova, ktoré našli v ceste k súborom v škodlivom programe. Hlavným cieľom podľa nich boli zdrojové kódy, recepty, z ktorých sa skladajú programy, a tie boli vo firmách podľa jedného z nich „úplne otvorené“.

#ako-to-funguje[
  Prienik do siete firmy alebo úradu má väčšinou podobné kroky (obrázok~@fig:prienik). Útočník najprv musí dostať do siete prvý škodlivý program. Najčastejšie pošle zamestnancovi e-mail, ktorý vyzerá ako správa od kolegu, s prílohou alebo odkazom, alebo nakazí webovú stránku, ktorú zamestnanci napadnutej firmy radi a často navštevujú. Program na napadnutom počítači otvorí zadné vrátka, cez ktoré môže útočník počítač na diaľku ovládať. Potom hľadá heslá, najlepšie heslá správcov, s ktorými sa dostane všade. S nimi sa potichu presúva zo servera na server, kým nenájde, čo hľadá: zdrojové kódy, databázy zákazníkov alebo osobné spisy. Napokon údaje zbalí, zašifruje a posiela von v malých dávkach, často cez servery v iných krajinách, aby stopa nikam neviedla. Novšie skupiny sa vyhýbajú aj vlastným programom a používajú len nástroje, ktoré v sieti už sú, takže ich činnosť vyzerá ako práca správcu. Obrana preto nestojí len na antivírusoch, ale aj na tom, kto si všimne, že sa v sieti deje niečo nezvyčajné.
]

#figure(
  context scale(118%, reflow: true, schema-prienik(states.colors.get().primary)),
  caption: [Šesť krokov prieniku do siete, zjednodušene podľa opisov útokov z rokov 2009 až 2017. Vlastná schéma],
) <fig:prienik>

Tri roky po Aurore americká bezpečnostná firma Mandiant zverejnila správu o skupine, ktorú sledovala od roku 2006 a nazvala APT1 (z anglického _advanced persistent threat_, pokročilá trvalá hrozba; tak bezpečnostné firmy označujú hackerské skupiny, za ktorými stojí štát). Stopy viedli k dvanásťposchodovej budove v šanghajskej štvrti Pchu-tung, sídlu jednotky 61398 Čínskej ľudovej oslobodeneckej armády. V máji 2014 obvinilo americké ministerstvo spravodlivosti piatich jej dôstojníkov z krádeže obchodných tajomstiev amerických firiem. Nikoho z nich nezatkli (obrázok~@fig:fbi-61398). Obžaloba však mala iný účel. Ukázala, že americká vláda je ochotná pripísať útoky konkrétnym vojakom s menami, tvárami a hodnosťami.

#figure(
  placement: auto,
  image("../obrazky/ch35/35-04-fbi-61398.jpg", width: 80%),
  caption: [Plagát FBI s piatimi dôstojníkmi jednotky 61398, ktorých americké ministerstvo spravodlivosti v máji 2014 obvinilo z hackerskej špionáže. Foto: FBI, voľné dielo],
) <fig:fbi-61398>

Najväčší úlovok však neboli tajomstvá firiem. V júni 2015 oznámil americký Úrad pre personálny manažment, ktorý vedie spisy zamestnancov federálnej vlády, že sa do jeho systémov dostali hackeri. Pri jednom z útokov sa dostali dnu s prihlasovacími údajmi zamestnanca dodávateľskej firmy, ktorá robila previerky. Ukradli záznamy o vyše dvadsiatich dvoch miliónoch ľudí: zamestnancoch, uchádzačoch o prácu aj ich príbuzných. Medzi nimi boli dotazníky k bezpečnostným previerkam, ktoré majú vyše sto strán a obsahujú mená príbuzných a spolubývajúcich, kontakty v cudzine aj údaje o psychickom zdraví, a päť a pol milióna odtlačkov prstov. Riaditeľka úradu odstúpila. Americkí predstavitelia označili za hlavného podozrivého Čínu a bezpečnostné firmy útok pripísali ministerstvu štátnej bezpečnosti provincie Ťiang-su, tomu istému, ktoré poslalo Süa do Belgicka. Čína to odmieta. Pre tajnú službu je taká databáza cennejšia ako ktorýkoľvek dokument. Kto vie, kto sa uchádza o prácu v tajnej službe, s kým žije a s kým sa stýka v cudzine, vie, koho skúsiť verbovať. A odtlačky prstov si človek nezmení ako krycie meno.

V roku 2017 ukradli hackeri z úverovej agentúry Equifax údaje o takmer stoštyridsiatich ôsmich miliónoch Američanov vrátane čísel sociálneho poistenia a dátumov narodenia. Dostali sa dnu cez dieru v bežnom webovom programe, na ktorú už dva mesiace existovala oprava, a firma ju nenainštalovala. V sieti zostali vyše dva mesiace a nikto si ich nevšimol. Podľa vyšetrovania výboru americkej Snemovne reprezentantov to bolo preto, že zariadeniu, ktoré malo kontrolovať šifrovanú prevádzku, už devätnásť mesiacov chýbal platný bezpečnostný certifikát, a tak nekontrolovalo nič. Keď ho technici 29.~júla 2017 vymenili, podozrivú prevádzku zbadali hneď. V roku 2020 americké ministerstvo spravodlivosti obvinilo z útoku štyroch príslušníkov čínskej armády. Kto skladá spisy o ľuďoch z úradu pre personál, z úverovej agentúry a z ďalších databáz, nepotrebuje tisíc zrniek piesku. Stačí mu niekoľko dobre vybraných sietí.

== Balón

V stredu 1.~februára 2023 si bývalý redaktor novín _Billings Gazette_ Chase Doak všimol, že vzdušný priestor nad mestom Billings v Montane je uzavretý. Keď sa pozrel na oblohu, uvidel na nej bielu guľu, ktorú najprv pokladal za hviezdu alebo za neidentifikovaný lietajúci objekt. Zavolal priateľovi, fotografovi novín, a obaja ju odfotili teleobjektívom. Ich fotografie obleteli svet a na druhý deň Pentagón oznámil, že nad Spojenými štátmi letí čínsky prieskumný balón a že ho armáda sleduje už niekoľko dní (obrázok~@fig:balon-ai).

#figure(
  placement: auto,
  image("../obrazky/ch35/35-11-balon-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: obyvatelia Billingsu v Montane sa 1.~februára 2023 pozerajú na balón vysoko na oblohe. Balón letel vo výške asi osemnásť kilometrov a zo zeme pripomínal skôr hviezdu. Ilustrácia vytvorená umelou inteligenciou],
) <fig:balon-ai>

Americké služby ho podľa neskorších vyjadrení sledovali od chvíle, keď ho vypustili z čínskeho ostrova Chaj-nan, a predpokladali, že mal letieť ku Guamu a Havaju. Prúdenie vo veľkej výške ho však zanieslo nad Aljašku. Nad Aleutskými ostrovmi vletel 28.~januára do amerického vzdušného priestoru, cez Kanadu prešiel do Idaha a 1.~februára bol nad Montanou, kde pri základni Malmstrom stoja v podzemných silách americké medzikontinentálne jadrové rakety. Letel vo výške okolo osemnástich kilometrov, vyššie ako dopravné lietadlá. Obal mal priemer vyše štyridsať metrov a pod ním visel náklad vážiaci takmer tonu, so šestnástimi solárnymi panelmi, vrtuľami a kormidlami a s anténami, ktoré podľa amerických úradov dokázali zachytávať a zameriavať signály. Čína tvrdila, že ide o civilnú vzducholoď na meteorologický výskum, ktorú vietor odviedol z kurzu. Ako balón vyzeral zblízka, ukázala fotografia pilota amerického prieskumného lietadla U-2, ktorý k nemu vyletel (obrázok~@fig:balon-u2).

#figure(
  placement: auto,
  image("../obrazky/ch35/35-02-balon-u2.jpg", width: 70%),
  caption: [Čínsky balón nad strednou časťou Spojených štátov 3.~februára 2023, odfotený z kabíny prieskumného lietadla U-2. Vpravo hore je krídlo lietadla, na obale balóna jeho tieň, dole náklad so solárnymi panelmi. Foto: ministerstvo obrany USA, voľné dielo],
) <fig:balon-u2>

#co-by-ste-usudili[
  Je 1.~februára 2023. Nad Montanou letí cudzí balón s anténami a vy ste americký prezident. Ak ho dáte zostreliť hneď, trosky vážiace tonu dopadnú z výšky osemnástich kilometrov na zem a môžu niekoho zabiť, ale zabránite tomu, aby preletel nad ďalšími vojenskými základňami. Ak počkáte, kým bude nad morom, preletí celou krajinou, ale trosky sa dajú vyloviť a preskúmať. Ak ho necháte letieť, vyhnete sa sporu s Čínou, no doma vás obvinia zo slabosti. Ako sa rozhodnete a čo by ste urobili, aby balón nad krajinou nič užitočné nezachytil?
]

Prezident Joe Biden dal súhlas na zostrelenie už 1.~februára, ale armáda mu odporučila počkať, kým balón nebude nad vodou. Minister zahraničných vecí Antony Blinken odložil návštevu Pekingu, ktorá mala po rokoch napätia zlepšiť vzťahy. V sobotu 4.~februára o 14.39 vystrelila stíhačka F-22 z výšky vyše sedemnástich kilometrov raketu, ktorá balón zasiahla nad pobrežnými vodami pri Myrtle Beach v Južnej Karolíne. Bolo to prvé zostrelenie v dejinách týchto stíhačiek a podľa odborníkov možno najvyššie vo vzdušnom boji vôbec. Námorníctvo z mora vylovilo veľkú časť nákladu (obrázok~@fig:trosky). Podľa úradov boli medzi súčiastkami aj americké a európske čipy a satelitný modem americkej firmy. Senzory balóna nad Spojenými štátmi podľa rozboru neboli zapnuté a neposielali údaje.

#figure(
  placement: auto,
  image("../obrazky/ch35/35-03-balon-trosky.jpg", width: 85%),
  caption: [Potápači námorníctva USA vyťahujú 5.~februára 2023 z mora pri Myrtle Beach obal zostreleného balóna. Foto: námorníctvo USA, Tyler Thompson, voľné dielo],
) <fig:trosky>

Balón sa stal symbolom, no ako špionážny nástroj bol skôr anachronizmom. Spojené štáty samy v 50. rokoch v projekte Genetrix vypúšťali stovky prieskumných balónov, aby fotografovali územie Sovietskeho zväzu, východného bloku aj Číny, a tiež tvrdili, že slúžia meteorológom. Satelity dnes dokážu z obežnej dráhy vidieť viac a nevyvolávajú taký rozruch. Balón ukázal niečo iné: Čína sa už neskrýva s tým, že chce vidieť, čo robí Amerika, a Amerika už neskrýva, že sa jej to nepáči. Podľa amerického ministerstva zahraničných vecí podobné balóny preleteli nad vyše štyridsiatimi krajinami.

== Tajfúny v sieťach

Kým sa svet pozeral na balón, americké služby riešili tichšiu hrozbu. Skupina, ktorú Microsoft nazval Volt Typhoon, sa od roku 2021 dostávala do sietí kritickej infraštruktúry v Spojených štátoch a na Guame, kde má americká armáda základne. Zbierala v nich prístupové údaje a vyhýbala sa vlastným programom, aby ju nikto nezbadal. Podľa amerických úradov a ich spojencov z Piatich očí sa tam pripravovala, aby mohla v prípade krízy, napríklad pri čínskom útoku na Taiwan, ochromiť infraštruktúru a spomaliť presun amerických vojsk. FBI v decembri 2023 so súhlasom súdu vymazala jej program zo stoviek domácich a kancelárskych smerovačov v Spojených štátoch, cez ktoré útočníci skrývali, odkiaľ prichádzajú. Čína tvrdí, že skupina neexistuje.

V septembri 2024 sa ukázalo, že sa iná skupina, nazvaná Salt Typhoon a pripisovaná ministerstvu štátnej bezpečnosti, najmenej rok či dva pohybovala v sieťach deviatich amerických telefónnych operátorov vrátane AT&T a Verizonu. Získala metadáta hovorov a správ vyše milióna ľudí, väčšinou v okolí Washingtonu, a v niektorých prípadoch aj nahrávky hovorov vysokých predstaviteľov. Ešte znepokojivejšie bolo, že sa dostala k systémom, ktoré operátori používajú na odpočúvanie povolené americkými súdmi. Zariadenia, ktoré mali slúžiť americkým službám na sledovanie podozrivých, mohli prezradiť cudzej službe, koho Američania sledujú. Systémy, ktoré štát zriadil, aby mohol počúvať, sa tak stali dverami aj pre iných.

#medzitym[
  Spory, ktoré Washington a Peking vedú o siete a technológie, dorazili aj do strednej Európy. V decembri 2018 varoval český Národný úrad pre kybernetickú a informačnú bezpečnosť správcov dôležitých systémov pred technikou čínskych firiem Huawei a ZTE. Čínske veľvyslanectvo protestovalo a premiér Andrej Babiš sa stretol s veľvyslancom. Veľvyslanectvo potom vo vyhlásení napísalo, že berie na vedomie úsilie českej vlády o nápravu chýb, akoby sa vláda od varovania dištancovala. Babiš to označil za nezmysel a lož a Bezpečnostná rada štátu potvrdila, že úrad smie také varovanie vydať samostatne. V roku 2022 zverejnila organizácia na obranu ľudských práv Safeguard Defenders správy o vyše stovke čínskych „policajných staníc“ v cudzine, ktoré mali podľa nej sledovať čínskych občanov v zahraničí a nútiť ľudí stíhaných Pekingom, aby sa vrátili domov. Na jej zozname boli dve stanice v Prahe a jedna v Bratislave, napojené na policajné úrady z miest Fu-čou a Čching-tchien. Čínske veľvyslanectvá tvrdili, že ide len o „služobné stanice“, ktoré krajanom pomáhajú s úradnými vecami, a niektorí odborníci správe vyčítali chyby. Český minister zahraničných vecí Jan Lipavský však v decembri 2022 oznámil, že Čína obe pražské stanice, ktoré podľa neho fungovali bez povolenia, zatvorila. V máji 2025 česká vláda verejne obvinila skupinu APT31, spojenú s čínskym ministerstvom štátnej bezpečnosti, že najmenej od roku 2022 útočila na jednu z neutajovaných sietí českého ministerstva zahraničných vecí, a minister predvolal čínskeho veľvyslanca. Peking obvinenia odmietol. Za necelých sedem rokov sa tak Česko dostalo od sporu o to, čo premiér povedal veľvyslancovi, k tomu, že vláda sama a nahlas ukázala na skupinu spojenú s čínskou tajnou službou.
]

Čína nie je prvá veľmoc, ktorá kradne technológie. Briti v 18. storočí bránili vývozu textilných strojov a plány sa aj tak dostali do Ameriky v hlavách ľudí, ktorí pri strojoch pracovali. Sovietsky zväz postavil atómovú bombu aj vďaka špiónom v americkom projekte Manhattan, ako sme videli v štrnástej kapitole. Ani Spojené štáty sa nedržali bokom: podľa Snowdenových dokumentov, o ktorých v roku 2014 písali _The New York Times_ a _Der Spiegel_, sa americká NSA v operácii Shotgiant nabúrala do sietí čínskej firmy Huawei. Chcela zistiť, či firmu neovláda čínska armáda, a využiť jej zariadenia predávané do celého sveta na vlastné sledovanie. Nové je skôr to, v akom rozsahu sa dnes kradne a že na to už netreba posielať ľudí cez hranice.

#na-cestach[
  Billings v Montane, nad ktorým balón prvý raz zbadali, je mesto so stotisíc obyvateľmi pod pieskovcovými útesmi Rimrocks. Myrtle Beach, z ktorého pláže ľudia 4.~februára 2023 nakrúcali zostrelenie, je obľúbené letovisko na pobreží Južnej Karolíny. Trosky balóna skúmalo laboratórium FBI v Quanticu vo Virgínii, ktoré verejnosti prístupné nie je.
]

Spisy o ľuďoch dnes nemusí nikto kradnúť z úradov. Väčšinu toho, čo o nás vie úrad pre personál alebo úverová agentúra, a mnoho ďalšieho – kde sme boli, s kým sme hovorili, čo sme hľadali a čo sme si fotili – nosíme celý deň vo vrecku. Telefón je najlepší špión, akého si tajná služba môže priať, a väčšinou ho ani nemusí naverbovať.

#na-zamyslenie[
  Inžinier, ktorého pozvali prednášať do Nankingu, na prvý pohľad neurobil nič zvláštne: prednášal o svojom odbore a dostal zaň honorár, ako sa to robí na konferenciách po celom svete. Kde je hranica medzi bežnou vedeckou výmenou, ktorá posúva vedu dopredu, a prvým krokom verbovania? Mali by univerzity a firmy svojim odborníkom cesty a prednášky v niektorých krajinách obmedzovať, aj keď by tým trpela otvorenosť, na ktorej veda stojí?
]

#zhrnutie[
  - Dôstojník čínskeho ministerstva štátnej bezpečnosti *Jen-ťün Sü* roky pozýval zahraničných odborníkov na letectvo do Číny. Inžinier GE Aviation, ktorého chcel získať, spolupracoval s FBI a v apríli 2018 Süa zatkli v Belgicku. Ako prvého čínskeho spravodajského dôstojníka ho vydali na súd do USA, kde dostal dvadsať rokov.
  - *Larry Wu-tai Chin* pracoval pre čínsku tajnú službu od roku 1944, z toho takmer tridsať rokov v CIA. Prezradil ho v roku 1985 prebehlík.
  - V rokoch *2010 – 2012* Čína rozbila sieť CIA na svojom území. Príčinou bol podľa rôznych vysvetlení krtko alebo zraniteľný komunikačný systém.
  - Útoky *Aurora* (2009 – 2010), obžaloba piatich dôstojníkov *jednotky 61398* (2014), krádež spisov 22 miliónov ľudí z *úradu pre personál* (2015) a údajov z *Equifaxu* (2017) ukázali rozsah kybernetickej špionáže, ktorú USA pripisujú Číne.
  - Čínsky *balón* preletel v dňoch 28. januára – 4. februára 2023 nad Spojenými štátmi a stíhačka F-22 ho zostrelila nad morom. Skupiny *Volt Typhoon* a *Salt Typhoon* sa dostali do americkej infraštruktúry a telefónnych sietí.
]
