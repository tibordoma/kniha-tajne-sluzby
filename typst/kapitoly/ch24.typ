#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *
#import "ch24-schemy.typ": schema-mikrobodka

= Spojenie: mŕtve schránky, mikrobodky a hlasy, ktoré čítajú čísla

#casova-os(("studená vojna", "digitálny vek"))

#uvodna-scena[
  V októbri 2011 žili Andreas a Heidrun Anschlagovci v Marburgu, pokojnom univerzitnom meste neďaleko Frankfurtu, a susedia o nich vedeli len málo zaujímavého. On bol inžinier v automobilovej firme, ona sa starala o domácnosť a o dcéru. Do Nemecka prišli koncom 80. rokov s rakúskymi pasmi a hovorili s prízvukom, ktorý vysvetľovali detstvom v Južnej Amerike, on v Argentíne, ona v Peru. Jediné, čo sa niekomu zdalo zvláštne, boli ich dlhé telefonáty v záhrade, aj uprostred zimy. V utorok 18. októbra 2011 sedela Heidrun v pracovni pri krátkovlnnom prijímači, ktorý bol káblom pripojený k počítaču. Z reproduktora sa ozývali tóny, ktoré počítač menil na rady čísel, a čísla na správu z Moskvy. Vtedy do domu vtrhli muži nemeckej protiteroristickej jednotky GSG 9. Podľa denníka _The Guardian_ sa Heidrun tak zľakla, že spadla zo stoličky a strhla so sebou prepojovací kábel.
]

#figure(
  placement: auto,
  image("../obrazky/ch24/24-10-marburg-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: príslušníci nemeckej polície vtrhnú 18. októbra 2011 do pracovne, kde Heidrun Anschlagová prijíma šifrovanú správu z Moskvy. Nápisy na prístrojoch sú dotvorené. Ilustrácia vytvorená umelou inteligenciou],
) <fig:marburg-ai>

Anschlagovci sa v skutočnosti volali Alexander a Olga Abramovovci a boli dôstojníkmi sovietskej, neskôr ruskej zahraničnej rozviedky. Ich dcéra sa o tom dozvedela až v deň, keď ich zatkli. Patrili k ilegálom, o akých bola reč v sedemnástej kapitole, ľuďom, ktorí celý život žijú pod cudzím menom. Zaujímavé na nich však nie je to, kým boli, ale ako sa za dvadsaťtri rokov dorozumievali s centrálou. V ich prípade sa ako vo vitríne múzea zišli takmer všetky spôsoby tajného spojenia, ktoré špióni používali za posledné storočie, od morzeovky po komentáre na YouTube.

Spojenie je najslabším miestom každej tajnej siete. Agent, ktorý nič neodovzdá, je bezcenný a každé odovzdanie zanecháva stopu: stretnutie, ktoré niekto môže vidieť, list, ktorý niekto môže otvoriť, vysielanie, ktoré niekto môže zamerať. Dejiny tajného spojenia sú preto dejinami pokusov tú stopu zmenšiť, až kým takmer nezmizne.

#minitoc

== Rádio v pracovni

Anschlagovci prišli do Nemecka v rokoch 1988 a 1990, keď ešte existovali Sovietsky zväz a KGB. Ich legendu postavila sovietska rozviedka na dokladoch získaných v Rakúsku a po rozpade Sovietskeho zväzu ich v novembri 1991 prevzala ruská zahraničná rozviedka SVR. Moskva im platila asi deväťdesiattisíc eur ročne. Spočiatku prijímali pokyny morzeovkou, neskôr na krátkych vlnách ako sled tónov, ktorý dekódoval špeciálny program v počítači. Na odoslanie správ používali aj satelitné spojenie a s riadiacimi dôstojníkmi sa občas stretávali osobne.

Najcennejšie materiály im nedodávali Nemci, ale holandský úradník ministerstva zahraničných vecí Raymond Poeteray, ktorý mal prístup k dokumentom NATO a Európskej únie. Od roku 2008 im na najmenej dvadsiatich dvoch stretnutiach odovzdal stovky dokumentov a časť z nich ukladal na kľúče USB, ktoré nechával na vopred dohodnutých miestach. Anschlagovci ich odtiaľ vyzdvihovali a posielali ďalej. Poeteray dostal v Holandsku dvanásť rokov väzenia.

V posledných mesiacoch pred zatknutím skúšali Anschlagovci aj niečo nové. V máji 2011 si založili účet na YouTube a ich riadiaci dôstojníci v Moskve, ktorí mali vlastný účet už mesiac, s nimi začali komunikovať komentármi pod videami portugalského futbalistu Cristiana Ronalda. Komentáre ako „Je to veľmi pekné video a pieseň je tiež veľmi dobrá“ by bežnému čitateľovi nepovedali nič. Podľa vyšetrovateľov a britského novinára Gordona Coreru v nich však bola dohodnutá interpunkcia, ktorá sa dala previesť na čísla, a čísla na pokyny. Bola to tá istá myšlienka ako pri vysielaní, ktoré Heidrun prijímala v deň zatknutia, len prenesená na internet.

Súd v Stuttgarte poslal v júli 2013 Andreasa na šesť a pol roka a Heidrun na päť a pol roka do väzenia. Heidrun prepustili predčasne v roku 2014 po zložení kaucie pol milióna eur, o ktorej nemecké médiá špekulovali, že ju zaplatilo Rusko, a Andreasa v roku 2015 vyhostili do Ruska. Ich dcéra zostala v Nemecku. Z celého ich spojenia sa však do novín dostal najmä najstarší obraz: žena pri rádiu, ktorá zapisuje čísla.

#co-by-ste-usudili[
  Ste dôstojník kontrarozviedky a už roky počúvate na krátkych vlnách stanicu, ktorá každý týždeň v rovnakú hodinu číta ženským hlasom päťčíselné skupiny. Viete, odkiaľ vysiela, a tušíte, že jej poslucháčom je cudzí agent vo vašej krajine. Ako by ste ho našli?
]

== Hlasy, ktoré čítajú čísla

Číselné stanice, ako sa týmto vysielačom hovorí, existovali podľa poslucháčov a zberateľov nahrávok už za prvej svetovej vojny a najviac ich vysielalo za studenej vojny. Kto naladí krátkovlnný prijímač na správnu frekvenciu, začuje najprv úvodný signál, niekedy melódiu, niekedy slovo, napríklad „¡Atención!“ alebo „Achtung!“, a potom hlas, často ženský a často strojový, ktorý číta skupiny čísel. Stanice nikto oficiálne neohlasuje, vlády ich prevádzku spravidla nepriznávajú a ich poslucháčmi sú okrem agentov aj rádioamatéri, ktorí im dávajú prezývky a zbierajú nahrávky. Britská stanica, ktorej sa podľa úvodných taktov ľudovej piesne hovorilo „Lincolnshire Poacher“ (Pytliak z Lincolnshiru), vysielala anglickým ženským hlasom päťčíselné skupiny najmenej od 70. rokov až do roku 2008. Rádioamatéri ju vystopovali až k anténam britskej leteckej základne Akrotiri na Cypre.

#ako-to-funguje[
  Číselná stanica je jednosmerné spojenie, pri ktorom sa nedá vystopovať príjemca. Centrála správu najprv zašifruje jednorazovou tabuľkou, ktorú sme opísali v štrnástej kapitole: k číslam správy pripočíta, cifru po cifre a bez prenosu do vyššieho rádu, čísla z jednej strany bloku náhodných čísel, ktorého jediný ďalší exemplár má agent. Výsledok prečíta stanica do éteru v skupinách po piatich, často s číslom strany, ktorú má agent použiť. Agent v dohodnutý deň a hodinu zapne obyčajný krátkovlnný prijímač, aký sa dá kúpiť v každom obchode s elektronikou, zapíše si čísla, odpočíta od nich čísla zo svojej strany tabuľky a stranu zničí. Prijímač takmer nič nevysiela. Britská MI5 sa síce v 50. rokoch pokúšala zachytiť slabé vyžarovanie, ktoré prijímač vydáva pri ladení, no na hľadanie agentov to nestačilo. A keďže stanica vysiela pravidelne, aj keď práve nemá čo povedať, a do vysielania pridáva prázdne správy, z počtu a dĺžky správ sa nedá vyčítať, kedy sa niečo deje. Slabinou je len samotná tabuľka. Agent ju musí niekde schovávať, a keby sa niektorá strana použila dvakrát, šifra by sa dala prelomiť.
]

Na otázku, ako nájsť poslucháča číselnej stanice, je teda odpoveď nepríjemná: rádiom takmer nijako. Kontrarozviedky preto poslucháčov hľadali inak, cez prebehlíkov, sledovanie, chyby v krytí alebo cez agentov, ktorí sa prezradili niečím iným, a vysielanie im potom poslúžilo ako dôkaz. Prvý veľký prípad, v ktorom sa obsah číselnej stanice dostal až pred súd, sa začal v Miami. Kuba tam v 90. rokoch mala sieť agentov, ktorá dostala meno Osa a ktorá sledovala exilové organizácie kubánskych emigrantov. Jej členovia dostávali pokyny zo stanice, ktorá začínala slovom „¡Atención!“, zapisovali čísla z prenosných prijímačov Sony a dešifrovali ich v notebookoch. FBI sa v roku 1995 tajne dostala do bytu jedného z nich a skopírovala dešifrovací program. Odvtedy čítala ich správy.

Keď v roku 1998 členov siete zatkli, prokurátori predložili na súde rozlúštené správy. Jedna z nich nariaďovala, že agenti „za nijakých okolností“ nesmú v určité dni letieť lietadlami exilovej organizácie Bratia na záchranu, ktorá nad Floridským prielivom hľadala utečencov na pltiach. Lietadlá organizácie predtým niekoľkokrát úmyselne vleteli nad Kubu a zhadzovali letáky. Vo februári 1996 zostrelili kubánske stíhačky dve z nich nad medzinárodnými vodami a štyria ľudia zahynuli. Šéf siete Gerardo Hernández dostal za spoluúčasť na príprave zostrelenia dva tresty doživotia. Iná správa vyzývala, aby agenti „zablahoželali všetkým súdružkám k Medzinárodnému dňu žien“. Päť hlavných obžalovaných, ktorých Kuba dodnes oslavuje ako „Kubánsku päťku“, dostalo v roku 2001 tresty od pätnástich rokov po doživotie. Pracovná skupina OSN pre svojvoľné zadržiavanie v roku 2005 spochybnila, že sa proces v Miami konal v ovzduší objektivity a nestrannosti. Posledných troch z nich vymenili v decembri 2014 za agenta, ktorý roky pracoval pre americkú rozviedku na Kube. Z kubánskeho vysielania na krátkych vlnách dostávala pokyny aj Ana Montesová, o ktorej bola reč v kapitole o verbovaní, a z východonemeckého Gabriele Gastová z osemnástej kapitoly.

#medzitym[
  Aj Československo malo svoje číselné stanice a české ministerstvo vnútra to po roku 1989 priznalo. Jedna z nich vysielala pod oficiálnou volacou značkou OLX, ktorú mala pridelenú Česká tisková kancelář, a čísla v nej čítal po česky strojový ženský hlas. Bola zrejme jedinou číselnou stanicou na svete, ktorá poslucháčom, ktorí si o ne napísali, posielala potvrdenky o príjme, aké si medzi sebou vymieňajú rádioamatéri. Šifrované správy na krátkych vlnách prijímal aj Václav Jelínek z pražských Modřan, príslušník Štátnej bezpečnosti, ktorý v roku 1975 prišiel do Londýna s pravým holandským pasom na meno Erwin van Haarlem. Skutočný Erwin van Haarlem sa narodil v roku 1944, ako malého ho dali na adopciu v Prahe a jeho matka ho v Holandsku hľadala. Keď sa v roku 1977 ozvala Jelínkovi v presvedčení, že našla svojho syna, dostal Jelínek z Prahy príkaz hrať tú úlohu ďalej a navštívil aj jej rodinu. Matka sa so skutočným synom stretla až v roku 1992. Jelínek pracoval v Londýne ako čašník a potom ako obchodník s umením a špehoval pre Štátnu bezpečnosť aj pre KGB, ktorá ho v roku 1986 vyznamenala. Britská polícia ho zatkla 22. apríla 1988 v jeho byte práve vo chvíli, keď prijímal šifrovanú správu. Jednorazové tabuľky mal na mikrofilme ukryté v kúskoch mydla a detektívi podľa nich rozlúštili aj niektoré správy, ktoré predtým prijal. Na jeho procese svedčila pod menom „slečna J“ Stella Rimingtonová, neskoršia šéfka britskej kontrarozviedky MI5. Porota sa radila štyridsaťpäť minút a sudca ho v marci 1989 poslal na desať rokov do väzenia. Prepustili ho v apríli 1993 a vyhostili do Česka, ktoré vtedy existovalo len tri mesiace.
]

#figure(
  placement: auto,
  image("../obrazky/ch24/24-12-jelinek-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Václav Jelínek, v Londýne Erwin van Haarlem, zapisuje v apríli 1988 čísla z krátkovlnného prijímača. Jednorazové tabuľky mal na mikrofilme ukrytom v mydle. Ilustrácia vytvorená umelou inteligenciou],
) <fig:jelinek-ai>

== Strana v bodke

Kým rádio vysielalo pokyny agentom, opačným smerom, od agenta k centrále, putovali za druhej svetovej vojny často listy. Cenzúra ich otvárala a čítala, a tak sa tajná správa musela ukryť tam, kde ju nikto nebude hľadať: do bodky za vetou. Mikrobodka je fotografia celej strany textu zmenšená na veľkosť typografickej bodky, ktorá sa vlepí do obyčajného listu. Kto o nej nevie, prehliadne ju. Kto vie, kde hľadať, prečíta ju mikroskopom (obrázok~@fig:mikrobodka).

#figure(
  context scale(118%, reflow: true, schema-mikrobodka(states.colors.get().primary)),
  caption: [Ako vzniká mikrobodka: strana sa najprv odfotí na malý negatív a ten sa potom ešte raz zmenší mikroskopom, ktorým svetlo prechádza opačným smerom ako pri pozorovaní. Zjednodušené, nie v mierke. Vlastná schéma podľa opisu Goldbergovho postupu],
) <fig:mikrobodka>

Myšlienka zmenšiť správu je staršia ako mikrobodky, ktoré ju preslávili. Keď v roku 1870 pruská armáda obliehala Paríž, do mesta sa správy dostávali najmä holubmi. Holub však unesie veľmi málo, a tak parížsky fotograf René Dagron, ktorý mal od roku 1859 prvý patent na mikrofilm, navrhol úradom, že správy zmenší. Fotografoval celé strany novín a správ a zmenšoval ich na dĺžku vyše štyridsaťkrát. Jeden film vážil asi päť stotín gramu, nieslo sa na ňom niekoľko strán, každá s tisíckami krátkych správ, a holub ich uniesol až dvadsať, zvinuté v trubičke na chvostových perách. V Paríži filmy premietali laternou magikou na stenu a pisári ich odpisovali. Do kapitulácie mesta koncom januára 1871 doručili holuby takto stopätnásťtisíc správ.

Skutočnú mikrobodku predstavil v roku 1925 na fotografickom kongrese v Paríži Emanuel Goldberg, profesor v Drážďanoch. Stranu textu najprv odfotil na zmenšený negatív a ten potom premietol cez okulár upraveného mikroskopu na citlivú vrstvu tam, kde sa pri pozorovaní kladie preparát. Strana textu sa tak zmestila na stotinu štvorcového milimetra. V Nemecku sa mikrobodky medzi vojnami začali používať na tajné správy a za druhej svetovej vojny ich nemecká rozviedka posielala do celého sveta. Na fotografii americkej NSA je obálka, ktorú nemeckí agenti poslali z Mexika do Lisabonu a na ktorej mali mikrobodky prilepené pod štítkom (obrázok~@fig:mikrobodky), a FBI má vo svojej zbierke bábiku, v ktorej istý nemecký agent až do zatknutia v roku 1942 pašoval do Nemecka mikrobodky s fotografiami. Neskôr sa namiesto striebornej emulzie používal film s anilínovým farbivom, ktorý sa hľadal ešte ťažšie.

#figure(
  placement: auto,
  image("../obrazky/ch24/24-04-mikrobodky-obalka.jpg", width: 80%),
  caption: [Mikrobodky prilepené pod štítkom obálky, ktorú nemeckí agenti počas druhej svetovej vojny poslali z Mexika do Lisabonu. Spojenecká rozviedka obálku zachytila. Foto: NSA, voľné dielo],
) <fig:mikrobodky>

#figure(
  placement: auto,
  image("../obrazky/ch24/24-11-mikrobodka-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: technik FBI v 40. rokoch skúma mikroskopom bodku na obálke a na svetelnom paneli sa objavuje zväčšený text. Text na paneli je vymyslený. Ilustrácia vytvorená umelou inteligenciou],
) <fig:mikrobodka-ai>

Za studenej vojny mikrobodky používali obe strany. Krogerovci, o ktorých bola reč v sedemnástej kapitole, ich vkladali do chrbtov kníh zo svojho antikvariátu a Jelínek mal na mikrofilme svoje jednorazové tabuľky. Mikrobodka mala oproti rádiu jednu veľkú výhodu: nevysielala nič a mohla putovať obyčajnou poštou medzi tisícmi iných listov. Jej nevýhodou bolo, že potrebovala laboratórium a čas a že list mohol skončiť na stole cenzora, ktorý už vedel, čo hľadá.

#mytus[
  Vynález mikrobodky sa v literatúre o špionáži desaťročia pripisoval „slávnemu profesorovi Zappovi z Technickej univerzity v Drážďanoch“. Pochádza to z populárneho článku šéfa FBI J. Edgara Hoovera o špionáži v časopise _Reader's Digest_ z roku 1946. Článok sa prekladal a citoval bez overenia, no profesor Zapp na drážďanskej univerzite nikdy nebol. Hoover podľa všetkého spojil dvoch ľudí. Profesorom v Drážďanoch bol Emanuel Goldberg, ktorý mikrobodku predstavil v roku 1925. Kurt Zapp bol muž, ktorý ku koncu vojny učil v Drážďanoch nemeckých špiónov mikrobodky vyrábať. Mýtus neskôr ešte zamotalo meno Waltera Zappa, vynálezca miniatúrneho fotoaparátu Minox, ktorý špióni naozaj používali, no mikrobodky sa ním robiť nedali.
]

== Schránka v parku

Mikrobodka a rádio riešili, ako správu skryť. Oveľa staršia je otázka, ako ju odovzdať bez stretnutia. Odpoveďou je mŕtva schránka, ktorú sme spoznali už v piatej kapitole pri Culperovom krúžku a jeho škatuli ukrytej na poli: dohodnuté miesto, kde jeden niečo nechá a druhý si to neskôr vyzdvihne. Odosielateľ a príjemca sa nemusia nikdy vidieť, a keď sledovatelia jedného z nich chytia pri schránke, druhého nepoznajú.

Za studenej vojny sa schránky stali malým priemyslom. CIA používala dutý bodec dlhý asi dvadsať centimetrov, ktorý vyzeral ako kovový kolík z cintorína a dal sa zapichnúť do zeme alebo položiť do plytkého potoka, pretože nepremokal a nesplesnivel. KGB na to mala dutú priemyselnú skrutku. Používali sa duté kamene a tehly, duté mince, ako bol nikel z Brooklynu zo sedemnástej kapitoly, a v Moskve aj uhynuté potkany. Každá schránka potrebovala aj signál, ktorým jeden druhému oznámi, že je čo vyzdvihnúť a že zásielka zmizla: krieda na stĺpe, kúsok pásky na dopravnej značke, zaparkované auto otočené tak či onak. Robert Hanssen takto celé roky nechával balíky pod drevenou lávkou v parku a dával o tom znamenie páskou na tabuli pri vchode do parku, ako sme videli v kapitole o krtkoch.

#karta-pristroja(
  [Bodec na mŕtvu schránku],
  obrazok: image("../obrazky/ch24/24-05-bodec.jpg"),
  krajina: [Spojené štáty (CIA)],
  autor: [technické služby CIA],
  pouzivany: [od konca 60. rokov],
  rozmery: [dutý kovový valec dlhý 20,6~cm s priemerom 3,7~cm, zakončený hrotom],
  napajanie: [nijaké],
  dosah: [nijaký, zásielku treba preniesť a vyzdvihnúť],
)[Bodec nevzbudzoval pozornosť, pretože vyzeral ako kolík z cintorína; jeden kus vystavuje múzeum CIA. Na fotografii je bodec so skrutkovacím viečkom a kazetou filmu, ktorá sa doň zmestí. Foto: CIA, voľné dielo.]

Schránka má slabinu, s ktorou si nijaká technika neporadí. Niekto ju musí naplniť a niekto vybrať, a obaja musia prísť na to isté miesto. Kto sleduje schránku, ktorú objavil, môže čakať, kým si po ňu niekto príde, tak ako KGB v roku 1977 pri Krasnolužskom moste čakala na Marthu Petersonovú. CIA dala Tolkačovovi v roku 1981 ako záložné spojenie zariadenie, ktoré slabinu aspoň zmenšovalo. Malý vysielač s krátkym dosahom posielal správu prijímaču dôstojníka CIA, ktorý stál na inom mieste, dosť blízko na spojenie, no dosť ďaleko na to, aby ich nikto nemohol vidieť spolu. Agent dal najprv znamenie, a či správu prijal, potvrdil tak, ako bolo v Moskve zvykom, inak zaparkovaným autom. Prvé zariadenie nefungovalo, výmena sa podarila až v marci 1982.

== Kameň, ktorý vysielal

Ruská televízia v januári 2006 ukázala, ako dôkladne sa táto myšlienka dá dotiahnuť. Na zábere z moskovského parku bol muž, ktorý dvíhal obyčajný kameň pri ceste, a ruská kontrarozviedka FSB tvrdila, že v kameni je elektronika britskej tajnej služby. Agent podľa nej prešiel okolo kameňa s vreckovým prístrojom a bezdrôtovo do neho nahral údaje, a britský diplomat si ich neskôr rovnako bezdrôtovo stiahol. FSB obvinila štyroch britských diplomatov a Briti celú vec dlhé roky odmietali komentovať. Moskva ju však využila. FSB tvrdila, že jeden z diplomatov posielal peniaze ruským mimovládnym organizáciám, a prezident Putin aférou obhajoval zákon, ktorý krátko predtým podpísal a ktorý ich zahraničné financovanie obmedzil.

V januári 2012 prekvapil svet Jonathan Powell, bývalý šéf kancelárie britského premiéra Tonyho Blaira. V dokumentárnom filme BBC priznal, že kameň bol naozaj britský a že Briti boli prichytení pri čine. Podľa neho Rusi o kameni vedeli dlhšie a jeho odhalenie si odložili na chvíľu, keď sa im politicky hodilo. Je to ten istý postup, aký uvidíme pri americkom erbe s plošticou v dvadsiatej šiestej kapitole, len s opačnými úlohami: kto nájde cudziu techniku, nemusí ju prezradiť hneď, ale až vtedy, keď sa mu to hodí.

Kameň v moskovskom parku bol pritom len medzistupňom. Anschlagovci a ich riadiaci dôstojníci o päť rokov neskôr už nepotrebovali ani park, ani kameň, ani prístroj, ktorý by sa dal nájsť. Stačili im komentáre pod videom, ktoré si pozreli milióny ľudí. Mŕtva schránka sa presťahovala na internet, kde sa správa dá ukryť medzi miliardami iných správ a kde nijaký sledovateľ nemôže čakať pri chodníku. Ruskí ilegáli zatknutí v roku 2010 v Spojených štátoch ukrývali správy do obyčajných fotografií na webe, ako sme videli v sedemnástej kapitole. Steganografia, umenie ukryť správu tak, aby nikto netušil, že existuje, sa tak vrátila k svojim začiatkom z druhej kapitoly, k oholenej hlave otroka, na ktorú vytetovali správu a ktorú potom prekryli vlasy.

== Spojenie, ktoré nevidno

Za sto rokov sa zmenila technika, ale nie úloha. Holub s mikrofilmom, žena pri rádiu, bodec v zemi a komentár pod futbalovým videom riešia ten istý problém: dostať správu od jedného človeka k druhému tak, aby ju nikto neprečítal a nikto nespojil tých dvoch ľudí dohromady. Šifra chráni obsah, no nie spojenie samo, a pre kontrarozviedku je často cennejšie vedieť, kto s kým hovorí, než čo si hovoria. Najlepší spôsob spojenia je preto ten, ktorý vyzerá ako nič: vysielanie, ktoré počúvajú aj tisíce rádioamatérov, list, akých pošta doručí milióny, kameň, okolo ktorého chodia všetci, video, ktoré pozerá celý svet.

Každý z týchto spôsobov však potrebuje človeka, ktorý vie, kam ísť, čo počúvať a čo hľadať, a ten človek musí niekde žiť, mať meno, doklady a minulosť. Anschlagovci mali rakúske pasy a južnoamerický pôvod, Jelínek holandský pas a cudzí život. Ich spojenie s centrálou bolo len také bezpečné ako ich krytie. Meniť ľuďom tvár, vyrábať pasy a robiť z jedného človeka iného je samostatné remeslo so svojimi majstrami.

#na-zamyslenie[
  Anschlagovci a ich riadiaci dôstojníci si posielali správy v komentároch pod futbalovými videami, ktoré si pozreli milióny ľudí. Ak môže tajnú správu niesť ktorýkoľvek komentár, fotografia či video, mali by tajné služby smieť prezerať všetko, čo ľudia na internete zverejnia a pošlú, aby takú správu našli? A kde by sa podľa vás malo také hľadanie zastaviť?
]

#zhrnutie[
  - Ruskí ilegáli *Andreas a Heidrun Anschlagovci* žili v Nemecku od konca 80. rokov. S Moskvou udržiavali spojenie morzeovkou, krátkovlnným vysielaním, satelitom, mŕtvymi schránkami s kľúčmi USB od holandského úradníka *Raymonda Poeteraya* a nakoniec komentármi pod videami na YouTube. Zatkli ich 18. októbra 2011, ju v Marburgu, jeho v Balingene.
  - *Číselné stanice* čítajú na krátkych vlnách skupiny čísel zašifrované *jednorazovou tabuľkou*. Agent len počúva, a preto sa nedá zamerať. Správy kubánskej stanice *Atención* rozlúštila FBI a predložila ich na súde s členmi *siete Osa*.
  - *Mikrobodka* je strana textu zmenšená na bodku. Jej predchodcom bol *Dagronov* mikrofilm na holuboch z obliehaného Paríža (1870 – 1871), vynálezcom *Emanuel Goldberg* (1925). „Profesor Zapp z Technickej univerzity v Drážďanoch“ z Hooverovho článku nikdy neexistoval.
  - *Mŕtva schránka* umožňuje odovzdanie bez stretnutia: dutý bodec, kameň, minca či potkan a signál kriedou alebo páskou. V Moskve v roku 2006 Rusi odhalili britský *kameň s vysielačom*, Briti to priznali v roku 2012.
  - Československý ilegál *Václav Jelínek* (v Londýne Erwin van Haarlem) prijímal v Londýne správy z číselnej stanice. Zatkli ho v roku 1988 pri prijímaní a jednorazové tabuľky našli v mydle.
]
