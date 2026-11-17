#import "@preview/bookly:5.1.1": *
#import "../styl.typ": *

// ---------------------------------------------------------------------
// Schéma: druhy historických prameňov (kreslená priamo v Typste)
// ---------------------------------------------------------------------
#let schema-pramenov = context {
  let p = states.colors.get().primary
  let karta(nazov, priklady) = block(
    width: 100%,
    height: 2.6cm,
    fill: p.lighten(90%),
    stroke: (top: 2pt + p),
    radius: (bottom: 3pt),
    inset: (x: 6pt, y: 7pt),
    {
      set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
      align(center, text(weight: "bold", size: 0.85em, fill: p.darken(30%), nazov))
      v(0.2em)
      set text(size: 0.72em)
      priklady
    },
  )
  set align(center)
  block(
    fill: p,
    radius: 3pt,
    inset: (x: 14pt, y: 7pt),
    text(fill: white, weight: "bold", size: 0.95em)[Historické pramene],
  )
  v(-0.4em)
  line(start: (0pt, 0pt), end: (0pt, 10pt), stroke: 1pt + p)
  v(-0.4em)
  grid(
    columns: (1fr,) * 5,
    rows: (auto,),
    column-gutter: 6pt,
    karta([písomné], [listiny, kroniky, zákony, listy, účty, nápisy na kameni či minciach]),
    karta([hmotné], [nástroje, zbrane, stavby, hroby, kosti, semená, pozostatky jedla]),
    karta([obrazové], [maľby, reliéfy, mapy, fotografie, plagáty]),
    karta([ústne], [spomienky pamätníkov, rozprávania, piesne, ľudová tradícia]),
    karta([zvukové, filmové a digitálne], [nahrávky, filmy, e-maily, webové stránky]),
  )
  v(0.5em)
  grid(
    columns: (1fr, 1fr),
    column-gutter: 6pt,
    block(width: 100%, inset: 6pt, stroke: 0.6pt + p.lighten(40%), radius: 3pt, text(size: 0.75em)[
      *úmyselné pramene* -- vznikli preto, aby niečo odovzdali ďalej: kronika, pamätný nápis, životopis panovníka
    ]),
    block(width: 100%, inset: 6pt, stroke: 0.6pt + p.lighten(40%), radius: 3pt, text(size: 0.75em)[
      *neúmyselné pramene* -- zostali po ľuďoch mimochodom: odpadová jama, daňový súpis, stratená minca, telo v ľadovci
    ]),
  )
}

= Ako poznáme minulosť

#uvodna-scena[
  Popoludní 19. septembra 1991 sa manželia Erika a Helmut Simonovci z Norimbergu vracali z výstupu v Ötztalských Alpách. Pod sedlom Tisenjoch, vo výške vyše tritisícdvesto metrov, si skrátili cestu mimo značeného chodníka a v plytkom žľabe, kde sa po teplom lete roztápal ľad, zbadali hnedú postavu. Z ľadu vytŕčala hlava, plecia a chrbát človeka, ležiaceho tvárou nadol. Simonovci ho odfotografovali a v najbližšej chate ohlásili nález mŕtveho horolezca. Usúdili, že tu zahynul pred niekoľkými rokmi, možno desaťročiami. Mýlili sa približne o päťtisíc rokov.
]

Telo vyslobodzovali z ľadu niekoľko dní a spočiatku s ním zaobchádzali ako s obeťou horskej nehody, nie ako s archeologickým nálezom. Pneumatické dláto, ktorým sa záchranári prekopávali ľadom, poškodilo mŕtvemu bok, pri vyťahovaní sa zlomila ruka a viaceré predmety, ktoré ležali okolo, sa pomiešali alebo stratili skôr, než si ktokoľvek zapísal, kde presne boli. Až keď si nález prezrel archeológ Konrad Spindler z Univerzity v Innsbrucku, situácia sa obrátila. Pri tele ležala sekera s čepeľou z takmer čistej medi a Spindler odhadol, že jej majiteľ musí byť starý najmenej štyritisíc rokov @spindler1993. Neskoršie rádiouhlíkové datovanie, ktoré si v tejto kapitole ešte vysvetlíme, ukázalo, že bol ešte starší: zomrel niekedy medzi rokmi 3350 a 3100 pred~n.~l., teda v čase, keď sa v Mezopotámii len rodilo písmo.

Novinári mu dali meno podľa údolia -- Ötzi. Aj jeho ďalší osud ukazuje, ako veľmi sa poznanie minulosti spolieha na zdanlivé maličkosti. Keďže sa našiel priamo na hrebeni hôr, kadiaľ vedie hranica, nebolo jasné, komu vlastne patrí. Rakúske úrady ho odviezli do Innsbrucku, no presné geodetické meranie začiatkom októbra ukázalo, že ležal 92,56~metra na talianskej strane (mapa~@map:otzi). Od roku 1998 je preto uložený v Juhotirolskom archeologickom múzeu v Bolzane, v chladenej komore, ktorá napodobňuje podmienky ľadovca.

#mapa(
  image("../obrazky/ch01/01-01-mapa-otzi.svg", width: 88%),
  [Miesto nálezu Ötziho na rakúsko-talianskej hranici v Ötztalských Alpách],
) <map:otzi>

O človeku, ktorý nenapísal ani slovo a ktorého meno nikdy nespoznáme, dnes vieme prekvapivo veľa. Mal okolo štyridsaťpäť rokov a meral asi stošesťdesiat centimetrov. Na tele mal šesťdesiatjeden tetovaní, ktoré tvoria najmä krátke čiarky v miestach, kde ho zrejme boleli kĺby. Jeho posledným jedlom bolo mäso kozorožca a jeleňa a obilie -- pšenica jednozrnka, jedna z najstarších pestovaných plodín. A v roku 2001, desať rokov po náleze, odhalila röntgenová snímka v jeho ľavom pleci kamenný hrot šípu, ktorý predtým všetci prehliadli. Ötzi teda nezahynul pri nešťastí na horách. Niekto ho zastrelil zozadu a on zrejme krátko nato vykrvácal.

Všetky tieto poznatky pochádzajú z jediného tela a z niekoľkých predmetov, ktoré ležali okolo neho. Nikto z jeho súčasníkov nám o ňom nič neodkázal, a napriek tomu o ňom vieme viac než o mnohých ľuďoch, ktorí žili o tisícky rokov neskôr a ktorých mená sú zapísané v kronikách. Táto kapitola je o tom, ako je to možné: z čoho historici poznávajú minulosť, ako určujú vek nálezov, ako ľudia v rôznych častiach sveta počítali roky a prečo vlastne delíme dejiny na pravek, starovek, stredovek a novovek.

#minitoc

== Minulosť a dejiny: čo sa stalo a čo o tom vieme

V bežnej reči tie dve slová často zamieňame, no stojí za to ich na chvíľu oddeliť. *Minulosť* je všetko, čo sa kedy stalo -- každý deň každého človeka, ktorý kedy žil, každá úroda, každá búrka, každý rozhovor. Je uzavretá a nemenná, nikto ju už nezmení, ale zároveň je nám nedostupná. Nemôžeme sa do nej vrátiť a overiť si, ako to bolo. *Dejiny* sú naproti tomu to, čo o minulosti vieme a ako o nej rozprávame. Sú rekonštrukciou poskladanou zo stôp, ktoré minulosť zanechala, a keďže tých stôp je málo a sú nerovnomerne rozložené, je to rekonštrukcia vždy neúplná. O dvore čínskeho cisára z 2. storočia pred~n.~l. máme celé knihy záznamov, o roľníkoch, ktorí v tom istom čase obrábali polia na Záhorí, nevieme takmer nič -- hoci ich bolo neporovnateľne viac a ich životy neboli o nič menej skutočné.

Slovenčina má pre tento rozdiel pekné slovo. _Dejepis_ je doslova „písanie o dejoch“, teda nie minulosť samotná, ale to, čo o nej niekto zapísal. Grécke slovo _historia_, z ktorého pochádza väčšina európskych pomenovaní, znamenalo pôvodne „skúmanie“ alebo „vyzvedanie“. Tak svoje dielo nazval grécky dejepisec Herodotos v 5. storočí pred~n.~l. Obe slová teda už vo svojom pôvode prezrádzajú, že dejiny nie sú hotové, ale treba ich vyskúmať a napísať.

Práca historika sa preto v mnohom podobá práci vyšetrovateľa. Svedkov nemôže vypočuť, môže len skúmať stopy, ktoré po sebe zanechali: listinu, kosť, zvyšky ohniska, zápis v kronike. Každú stopu musí overiť, porovnať s ostatnými a zvážiť, čo z nej naozaj vyplýva a čo si k nej len domýšľa. A podobne ako pri vyšetrovaní platí, že kto nepoloží správnu otázku, nedostane ani odpoveď. Ötziho skúmali vedci desať rokov, kým si niekto pozornejšie prezrel röntgenové snímky jeho pleca.

#pojem-box("historiografia")[
  Písanie o dejinách, teda dejepisectvo. Označuje aj súhrn prác, ktoré o určitom období alebo téme vznikli, a vedný odbor, ktorý skúma, ako sa dejiny v rôznych dobách písali a prečo práve tak.
]

Z toho vyplýva aj to, prečo sa dejiny píšu stále nanovo, hoci minulosť sa už nemení. Prvým dôvodom sú nové pramene. Pred rokom 1991 nikto netušil, že v ľadovci leží päťtisíc rokov starý človek aj s oblečením a výzbrojou, a každý podobný nález môže doplniť alebo prevrátiť to, čo sme si mysleli. Druhým dôvodom sú nové metódy. Ešte pred sto rokmi nikto nedokázal z kúska kosti určiť, kedy zviera uhynulo, a dnes z nej laboratórium vyčíta nielen vek, ale často aj to, čím sa živilo a odkiaľ pochádzalo. Tretím a možno najdôležitejším dôvodom sú nové otázky. Dejepisci 19. storočia písali najmä o panovníkoch, vojnách a štátoch, pretože to považovali za podstatu dejín. Ich nasledovníci sa začali pýtať, ako žili obyčajní ľudia, čo jedli, ako sa správali k deťom, ako sa menila klíma alebo aké postavenie mali ženy. Tie isté pramene, na ktoré sa predtým pozerali celé generácie, zrazu začali odpovedať na otázky, ktoré im dovtedy nikto nepoložil.

Nemecký historik Leopold von Ranke v roku 1824 napísal, že úlohou dejepisu nie je súdiť minulosť, ale ukázať, „ako to vlastne bolo“. Tá veta sa stala heslom celých generácií historikov a ako cieľ platí dodnes: historik nemá minulosť prikrášľovať ani ohýbať podľa potrieb svojej doby. Zároveň však dnes vieme, že úplne nestranný pohľad je nedosiahnuteľný. Už samotný výber toho, čo považujeme za dôležité, je rozhodnutie a každý historik ho robí zo svojej doby a so svojimi otázkami @carr1961. Dobre to vidno na udalostiach, ktoré sa dotýkajú viacerých národov. Obdobie, keď bola Kórea japonskou kolóniou (1910 – 1945), opisujú kórejské a japonské školské učebnice odlišne, a spory o to, čo v nich má stáť, patria k opakujúcim sa napätiam medzi oboma krajinami. Nestrannosť teda nie je stav, ktorý by historik raz dosiahol, ale skôr poctivosť, ktorú musí stále udržiavať: priznať, odkiaľ sa pozerá, a nezamlčať pramene, ktoré sa mu nehodia.

#na-zamyslenie[
  Pergamenové listiny z 13. storočia sa dajú prečítať dodnes. Ako budú historici o tisíc rokov poznávať našu dobu, keď sa väčšina toho, čo dnes píšeme, odohráva v e-mailoch, správach a na webových stránkach, ktoré po rokoch zmiznú alebo sa stanú nečitateľnými? Niektorí odborníci pre to už zaviedli pojem „digitálna temná doba“.
]

== Historické pramene: komu a prečo veriť

Všetko, z čoho môžeme minulosť poznávať, nazývame historickými prameňmi. Je to pojem oveľa širší, než by sa mohlo zdať, a práve jeho šírka je jedným z hlavných rozdielov medzi tým, ako sa dejiny písali kedysi a ako sa píšu dnes.

#pojem-box("historický prameň")[
  Všetko, čo vzniklo v minulosti ľudskou činnosťou alebo s ňou súvisí a z čoho môžeme minulosť poznávať: listina, minca, stavba, kosť so stopami po noži, fotografia aj spomienka pamätníka.
]

Dlho sa za skutočné pramene považovali najmä *písomné* pramene -- kroniky, listiny, zákony a listy. Pre obdobia a oblasti, kde sa nepísalo, sú však rovnako dôležité *hmotné* pramene, ktoré skúma archeológia: nástroje, stavby, hroby, ale aj semená, peľ či zvyšky jedla v odpadovej jame. K nim patria *obrazové* pramene, od jaskynných malieb po fotografie, *ústne* pramene, teda spomienky a rozprávania, ktoré sa odovzdávali z generácie na generáciu, a pre posledné storočie aj zvukové a filmové záznamy. Pre našu dobu k nim pribúdajú aj pramene digitálne (obrázok~@fig:pramene).

#figure(
  schema-pramenov,
  caption: [Druhy historických prameňov a ich delenie podľa toho, či chceli niečo odovzdať ďalej],
) <fig:pramene>

Ešte užitočnejšie než delenie podľa materiálu je však delenie podľa toho, prečo prameň vznikol. Nemeckí historici Johann Gustav Droysen a po ňom Ernst Bernheim v 19. storočí rozlíšili pramene, ktoré vznikli úmyselne, aby niečo odovzdali ďalším generáciám, od tých, ktoré po ľuďoch zostali mimochodom. Kronika, pamätný nápis na stĺpe alebo životopis panovníka chcú čitateľovi niečo povedať, a preto mu to aj hovoria tak, ako to ich autor potreboval. Daňový súpis, stratená minca, smetisko pod hradbami alebo telo v ľadovci nechcú povedať nič. Sú to obyčajné pozostatky, a práve preto nie sú zaťažené úmyslom niekoho presvedčiť. Ötzi je dokonalým príkladom neúmyselného prameňa: nikto ho tam nenechal preto, aby sme sa o ňom niečo dozvedeli, a o to spoľahlivejšie je to, čo nám o sebe prezradil.

Okrem toho rozlišujeme pramene _primárne_, ktoré vznikli v skúmanej dobe, a _sekundárne_, ktoré o nej neskôr napísal niekto iný. List, ktorý si v roku 1848 písali dvaja účastníci revolúcie, je primárny prameň. Učebnica, ktorá o tej revolúcii vyšla o sto rokov neskôr, je sekundárna literatúra. Hranica však nie je vždy ostrá: stredoveká kronika, ktorá opisuje udalosti spred dvoch storočí, je pre tieto udalosti sekundárnym zdrojom, no zároveň je primárnym prameňom pre to, ako o nich uvažovali ľudia v dobe, keď kronika vznikla.

Žiadny prameň sa nedá brať tak, ako je. Prvým krokom je *vonkajšia kritika* prameňa: historik overuje, či je prameň pravý, kedy a kde vznikol a kto je jeho autorom. Skúma materiál, písmo, jazyk aj to, či obsah neprotirečí tomu, čo o danej dobe vieme z iných zdrojov. Nejde o zbytočnú opatrnosť: falzifikáty sú v dejinách bežnejšie, než by sa zdalo. Aj v našom susedstve sa celé 19. storočie viedli spory o takzvané Rukopisy královédvorský a zelenohorský, ktoré „našli“ v rokoch 1817 a 1818 a ktoré mali dokazovať starobylosť českej literatúry. Až dôkladný rozbor jazyka a písma v 80. rokoch 19. storočia ukázal, že ide o novodobé podvrhy.

#ako-to-vieme[
  Celé stáročia sa pápeži odvolávali na takzvanú _Konštantínovu donáciu_, listinu, v ktorej im rímsky cisár Konštantín Veľký údajne daroval vládu nad Západom. V roku 1440 taliansky humanista Lorenzo Valla podľa jej latinčiny dokázal, že ide o falzifikát @valla1440. Ako sa listina objavila a čo v nej Valla našiel, rozpráva kapitola o germánskych kráľovstvách a Frankoch.
]

Druhým krokom je *vnútorná kritika*. Aj keď je prameň pravý, neznamená to, že hovorí pravdu. Historik sa preto pýta, kto ho napísal, kedy, pre koho a s akým cieľom, čo jeho autor mohol vedieť a čo naopak vedieť nemohol, a prečo niektoré veci zdôrazňuje a o iných mlčí. Pekným príkladom sú dve najstaršie japonské kroniky, _Kojiki_ (古事記, 712) a _Nihon shoki_ (日本書紀, 720). Vznikli na objednávku cisárskeho dvora a ich hlavným zmyslom bolo ukázať, že vládnuca dynastia pochádza priamo od bohyne slnka Amaterasu a vládne Japonsku v neprerušenej línii od počiatku časov. Pre poznanie raných japonských dejín sú nenahraditeľné, no čítať ich treba so zreteľom na to, komu mali slúžiť. To isté platí o víťazných nápisoch egyptských faraónov, o životopisoch rímskych cisárov aj o oficiálnych dejinách, ktoré si dávali spisovať čínske dynastie.

Herodotos, ktorého rímsky rečník Cicero nazval „otcom dejepisu“, si toho bol vedomý už v 5. storočí pred~n.~l. Na mnohých miestach svojho diela poctivo uvádza, že to, čo zapisuje, mu niekto len rozprával a že on sám tomu neverí. Jeho _Dejiny_ sa začínajú vetou, ktorá dodnes výstižne opisuje, prečo sa ľudia vôbec púšťajú do písania o minulosti.

#z-pramena[Herodotos, Dejiny I, úvod, vlastný preklad, porovnaj @godley1920][
  Herodotos z Halikarnassu tu predkladá výsledky svojho skúmania, aby sa to, čo ľudia vykonali, časom nevytratilo z pamäti, aby veľké a obdivuhodné činy, ktoré predviedli sčasti Heléni a sčasti barbari, neostali bez slávy, a najmä aby sa vedelo, z akej príčiny spolu viedli vojny.
]

Približne o tri storočia neskôr a na opačnom konci Eurázie písal svoje dielo čínsky dvorný historik S'-ma Čchien (v pinyine Sima Qian). Od Herodota sa nemohol nič naučiť, pretože o ňom nikdy nepočul. Napriek tomu sledoval podobný cieľ: zaznamenať minulosť verne, porovnávať pramene a nebáť sa súdiť ani mocných. Grécky a čínsky dejepis tak vznikli nezávisle od seba a obe tradície ovplyvnili celé civilizácie, ktoré z nich vyrástli (obrázok~@fig:otcovia).

#obrazky-vedla(
  figure(image("../obrazky/ch01/01-02-herodotos.jpg", height: 6.5cm), caption: []),
  figure(image("../obrazky/ch01/01-03-sima-qian.jpg", height: 6.5cm), caption: []),
  columns: (1fr, 1fr),
  caption: [Dvaja otcovia dejepisu: (a) Herodotos na rímskej mramorovej kópii gréckej busty (Metropolitan Museum of Art, New York; CC0) a (b) S'-ma Čchien na neskoršom tradičnom čínskom portréte, voľné dielo -- ako v skutočnosti vyzeral, nevieme],
  label: <fig:otcovia>,
)

#osobnost("S'-ma Čchien (asi 145 – asi 86 pred~n.~l.)")[
  S'-ma Čchien (司馬遷) zdedil po otcovi úrad dvorného astrológa a archivára dynastie Chan (v pinyine Han) a s ním aj nedokončené dejiny celého známeho sveta, _Záznamy historika_ (_Š'-ťi_, v pinyine _Shiji_), ktoré sa stali vzorom pre oficiálne dejiny ďalších čínskych dynastií a ovplyvnili aj najstaršiu zachovanú kórejskú kroniku _Samguk sagi_ @watson1993. Za to, že sa pred cisárom zastal porazeného generála, zaplatil krutým trestom, no dielo dokončil -- jeho príbeh rozpráva kapitola o starovekej Číne a jej susedoch.
]

Kritika prameňov je teda vždy pátraním po tom, kto k nám prostredníctvom prameňa hovorí a prečo. Pre staršie obdobia je o to dôležitejšia, že pramene sú vzácne a každý z nich nesie neúmerne veľkú váhu. Platí to aj pre naše územie, o ktorom sa v písomných prameňoch dlho nepíše takmer nič, a keď áno, tak takmer výlučne z pera cudzincov.

#vedeli-ste[
  Najstaršie nápisy z územia Slovenska sú na keltských minciach z 1. storočia pred~n.~l. Prvé správy antických autorov o našom území pochádzajú z 1. storočia n.~l., najzaujímavejšie z nich však súvisia s markomanskými vojnami, ktoré Rím viedol v 2. storočí proti germánskym kmeňom za Dunajom. Z tých čias pochádza aj najslávnejšia zmienka o našej krajine v celej antickej literatúre. Kto ju napísal a za akých okolností, rozpráva kapitola o Rímskej ríši, kresťanstve a našom území.
]

Písomné pramene však majú jednu nevýhodu, ktorú žiadna kritika neodstráni: pred vznikom písma neexistujú a aj neskôr ich mnohé oblasti sveta dlho nepoznali. Väčšina ľudských dejín sa preto odohrala bez nich. Aby sa dali poznať aj tieto obdobia, prizval si dejepis postupne na pomoc celý rad ďalších vied.

== Pomocné vedy historické: od pečatí po DNA

Keď historik v archíve otvorí stredovekú listinu, nečíta ju tak, ako čítame noviny. Najprv sa pozrie na písmo, ktoré sa v priebehu storočí menilo natoľko, že sa podľa neho dá listina datovať často s presnosťou na niekoľko desaťročí. Potom si všimne, ako je text zostavený: stredoveké kancelárie písali listiny podľa ustálených vzorcov, s presne daným úvodom, oslovením a záverom, a každá odchýlka môže prezradiť falzifikát alebo neskorší odpis. Napokon si prezrie pečať, ktorá na listine visí, a erb, ktorý je na nej vyrytý. Každý z týchto krokov je samostatnou disciplínou s vlastnými príručkami a odborníkmi a spolu tvoria to, čo sa tradične nazýva pomocnými vedami historickými.

#pojem-box("pomocné vedy historické")[
  Disciplíny, ktoré skúmajú jednotlivé druhy prameňov alebo ich stránky a pomáhajú ich správne určiť a vyložiť. Patrí k nim napríklad paleografia (vývoj písma), diplomatika (listiny), sfragistika (pečate), heraldika (erby), genealógia (rodokmene), numizmatika (mince a platidlá), epigrafia (nápisy na kameni a kove), chronológia (počítanie času) a historická geografia.
]

Pre naše územie to dobre vidno na takzvaných Zoborských listinách z rokov 1111 a 1113, najstarších zachovaných listinách, ktoré sa týkajú územia dnešného Slovenska. Súpis majetkov kláštora na Zobore pri Nitre, spísaný dedina za dedinou aj s hranicami polí, je pre diplomatikov, jazykovedcov aj historických geografov jedinečným obrazom západného Slovenska na začiatku 12. storočia, ako rozpráva kapitola o Veľkej Morave a vzniku Uhorska.

Podobne je to s mincami. Numizmatika sa nezaoberá len ich vzácnosťou, ale tým, čo o svojej dobe prezrádzajú: kto ich razil, z akého kovu, aké nápisy a obrazy na ne dal, kde sa našli a s čím. Minca nájdená v hrobe pomáha datovať celý hrob, poklad mincí zakopaný v zemi svedčí o nepokojných časoch a mince z ďalekých krajín ukazujú, kadiaľ viedli obchodné cesty. Keltské strieborné mince, ktoré sa v 1. storočí pred~n.~l. razili na mieste dnešnej Bratislavy, patria k najznámejším pamiatkam nášho praveku a ešte sa k nim vrátime.

Rovnakú úlohu zohrávajú nápisy vytesané do kameňa, ktorými sa zaoberá epigrafia. Na rozdiel od kroník ich nikto neprepisoval a nemohol do nich vniesť chyby, no aj ony sa dajú vykladať rôzne. Stéla kráľa Gwanggaeta z roku 414, ktorá stojí v dnešnej severovýchodnej Číne neďaleko hraníc so Severnou Kóreou, je najdlhším zachovaným nápisom z raných kórejských dejín. Jedna jej veta hovorí o tom, že ľudia z Wa -- teda z Japonska -- prekročili more a porazili kórejské kráľovstvá na juhu polostrova. Japonskí historici z nej v minulosti vyvodzovali, že Japonsko malo v tom čase na polostrove vlastné panstvo, kórejskí bádatelia vetu čítajú inak a niektorí dokonca podozrievali japonských dôstojníkov, že v 19. storočí nápis upravili. Staršie odtlačky nápisu toto podozrenie nepotvrdili, no spor o výklad niekoľkých znakov trvá dodnes a ukazuje, že ani kameň nehovorí sám za seba.

Najväčšou z vied, na ktoré sa dejepis spolieha, je však archeológia. Ešte v 18. storočí bola skôr hľadaním pokladov a krásnych predmetov do zbierok šľachticov a pri vykopávkach sa bez rozmyslu ničilo všetko, čo nevyzeralo cenne. Dnes vieme, že rovnako dôležité ako samotný predmet je to, kde presne ležal, v akej vrstve a vedľa čoho. Archeologický výskum je pritom zvláštny tým, že svoj prameň pri skúmaní nevyhnutne ničí. Vrstvu, ktorá sa raz odkope, už nikto nevráti do pôvodného stavu, a preto sa každý krok dôkladne zakresľuje, fotografuje a dokumentuje. Aj preto je škoda, že Ötziho vyslobodzovali z ľadu záchranári, a nie archeológovia.

V posledných desaťročiach pribudli k tradičným vedám metódy, o ktorých sa historikom pred sto rokmi ani nesnívalo. Analýza starej DNA dokáže z kostí zistiť, kto bol s kým príbuzný, odkiaľ pochádzali predkovia pochovaných ľudí a ako sa celé populácie v minulosti presúvali. Rozbor izotopov v zuboch a kostiach prezradí, kde človek vyrastal a čím sa živil -- u Ötziho ukázal, že detstvo prežil v údoliach južne od miesta, kde ho našli. A letecké skenovanie lidarom, ktoré laserovými lúčmi „vidí“ cez koruny stromov na povrch zeme, odhalilo v kambodžskej džungli okolo chrámov Angkor celé zaniknuté mestá a v Guatemale desaťtisíce mayských stavieb, ktoré stáročia ležali skryté pod pralesom.

#ako-to-vieme[
  V auguste 1485 padol v bitke pri Bosworthe anglický kráľ Richard~III. a jeho telo pochovali bez veľkých poct v kostole františkánov v Leicestri. Kostol neskôr zbúrali a hrob sa stratil. V roku 2012 ho archeológovia našli pod mestským parkoviskom. Kostra mala výrazne zakrivenú chrbticu a stopy smrteľných zranení na lebke, ale rozhodujúci dôkaz priniesla až genetika: DNA z kostí sa zhodovala s DNA dvoch žijúcich potomkov Richardovej sestry. Kráľa v roku 2015 slávnostne pochovali v katedrále v Leicestri.
]

== Datovanie: ako sa určuje vek nálezov

Pri každom náleze si historik ako prvú kladie otázku, z akej doby pochádza. Odpoveď môže byť dvojakého druhu. Pri *relatívnom datovaní* sa dozvieme len to, či je jedna vec staršia alebo mladšia ako iná, no nevieme, o koľko rokov. Pri *absolútnom datovaní* dostaneme konkrétny vek, aj keď zvyčajne s určitou neistotou, napríklad „medzi rokmi 3350 a 3100 pred~n.~l.“

Najstarším a dodnes najpoužívanejším spôsobom relatívneho datovania je stratigrafia, teda skúmanie vrstiev. Jej základnú myšlienku vyslovil už v roku 1669 dánsky prírodovedec Nicolaus Steno: ak sa vrstvy usádzajú jedna na druhú, spodná musí byť staršia ako tá, ktorá na nej leží. Na mieste, kde ľudia žili stáročia, sa tak pod nohami hromadí akási kniha dejín, v ktorej sa čítajú strany odspodu nahor (obrázok~@fig:stratigrafia). Archeológ ju však nečíta len mechanicky. Ľudia v minulosti kopali jamy, studne a základy domov, a tým do starších vrstiev zanášali predmety z neskoršej doby. Minca, ktorá leží hlboko, preto nemusí byť stará; mohla sa tam dostať v stredovekej jame, ktorá prerazila rímske aj praveké vrstvy.

#figure(
  image("../obrazky/ch01/01-06-stratigrafia.svg", width: 92%),
  caption: [Schéma archeologických vrstiev. Hlbšie vrstvy sú staršie, no jama vykopaná v stredoveku zaniesla mladší materiál medzi staršie vrstvy],
) <fig:stratigrafia>

K relatívnemu datovaniu pomáha aj typológia, ktorú v 19. storočí rozpracoval švédsky archeológ Oscar Montelius. Vychádza z pozorovania, že tvary a výzdoba predmetov sa vyvíjajú postupne a predvídateľne, podobne ako sa dnes postupne menia tvary áut či telefónov. Keď poznáme poradie, v akom sa typy nádob, spôn alebo mečov menili, dokážeme aj neznámy nález zaradiť do správneho obdobia. Na tejto metóde stojí veľká časť nášho poznania praveku a aj dnešné delenie praveku na dobu kamennú, bronzovú a železnú vychádza z podobného pozorovania.

Skutočný prelom však nastal až v polovici 20. storočia, keď fyzika dala archeológii hodiny. V roku 1949 americký chemik Willard Libby so spolupracovníkmi predstavil *rádiouhlíkovú metódu*, za ktorú v roku 1960 dostal Nobelovu cenu. Jej princíp je prekvapivo jednoduchý. Vo vysokých vrstvách atmosféry vzniká pôsobením kozmického žiarenia neustále malé množstvo rádioaktívneho uhlíka C-14. Rastliny ho spolu s bežným uhlíkom prijímajú z ovzdušia, živočíchy z potravy, a kým organizmus žije, pomer rádioaktívneho a bežného uhlíka v jeho tele zostáva rovnaký ako v okolí. Po smrti sa však príjem zastaví a rádioaktívny uhlík sa začne rozpadať. Každých približne 5730 rokov ubudne polovica toho, čo v tele zostalo (obrázok~@fig:c14). Keď teda v kúsku dreva, kosti alebo látky zmeriame, koľko rádioaktívneho uhlíka v ňom ešte je, vieme vypočítať, ako dávno organizmus zomrel.

#figure(
  image("../obrazky/ch01/01-05-rozpad-c14.svg", width: 100%),
  caption: [Rozpad rádioaktívneho uhlíka C-14 po smrti organizmu. Po každých približne 5730 rokoch zostane polovica množstva, ktoré v ňom bolo na začiatku tohto obdobia],
) <fig:c14>

Metóda má svoje hranice. Dá sa ňou datovať iba to, čo kedysi žilo, teda drevo, kosti, semená, kožu alebo textil, nie kameň či kov. Po zhruba päťdesiatich tisícoch rokov už v predmete zostáva rádioaktívneho uhlíka tak málo, že sa nedá spoľahlivo zmerať. A keďže množstvo uhlíka C-14 v atmosfére sa v priebehu tisícročí mierne menilo, surový výsledok treba ešte prepočítať, kalibrovať, podľa vzoriek so známym vekom. Napriek tomu ide o jeden z najdôležitejších nástrojov, aké historici a archeológovia majú. Práve ním sa určil aj vek Ötziho; viaceré laboratóriá nezávisle od seba získali zhodný výsledok. Takto sa v roku 1988 datovalo aj Turínske plátno: tri laboratóriá ho zaradili do rokov 1260 až 1390, hoci tento výsledok niektorí dodnes spochybňujú.

#mytus[
  Rádiouhlíkom sa nedá datovať všetko. Kosti dinosaurov, ktoré vymreli pred 66~miliónmi rokov, sú preň tisíckrát príliš staré, a kameň ani kov uhlík zo vzduchu nikdy neprijímali. Na veľmi staré nálezy sa preto používajú iné rádioaktívne prvky a produkty ich rozpadu, napríklad dvojice draslík – argón alebo urán – olovo, ktorými sa datujú vrstvy sopečného popola nad a pod nálezom.
]

Tie vzorky so známym vekom, podľa ktorých sa rádiouhlíkové výsledky kalibrujú, poskytuje iná, na pohľad celkom obyčajná metóda -- *dendrochronológia*, čiže datovanie podľa letokruhov. Stromu každý rok pribudne jeden letokruh, ktorého šírka závisí od počasia: v teplom a vlhkom roku je široký, v suchom alebo studenom úzky. Všetky stromy v jednej oblasti tak nesú v sebe rovnaký „čiarový kód“ striedajúcich sa dobrých a zlých rokov. Keď sa takéto vzory z čoraz starších kmeňov, trámov a stromov zachovaných v rašelinách navzájom prekrývajú, dajú sa spojiť do súvislého radu. Pre strednú Európu siaha takýto rad nemeckých dubov a borovíc vyše dvanásťtisíc rokov dozadu. Ak sa v stredovekej stavbe zachoval trám aj s posledným letokruhom pod kôrou, dendrochronológia dokáže určiť nielen rok, ale niekedy aj ročné obdobie, keď bol strom vyťatý.

Okrem toho existuje celý rad ďalších metód. Termoluminiscencia určuje, kedy bola naposledy vypálená keramika, vŕtané jadrá z grónskeho a antarktického ľadu uchovávajú v ročných vrstvách stopy po veľkých sopečných výbuchoch, a z usadenín na dne jazier sa dá vyčítať, ako sa menila krajina a podnebie. Najspoľahlivejší výsledok však vzniká vždy vtedy, keď sa viaceré metódy navzájom potvrdia: keď stratigrafia, typológia, rádiouhlík a letokruhy ukazujú na rovnaké obdobie, je výsledok veľmi spoľahlivý.

== Kalendáre a letopočty: ako ľudia počítali čas

Aby sa dalo o minulosti rozprávať, treba udalosti nielen datovať, ale aj zapísať tak, aby im rozumel každý. To sa zdá samozrejmé len dovtedy, kým si neuvedomíme, že ľudstvo počítalo čas dlho a na rôznych miestach sveta úplne odlišne, a robí to v niektorých ohľadoch dodnes.

Príroda ponúka tri prirodzené jednotky času: deň, mesiac, za ktorý Mesiac prejde všetkými fázami (asi 29,5 dňa), a rok, za ktorý sa Slnko vráti do rovnakej polohy na oblohe (asi 365,24 dňa). Nešťastím všetkých tvorcov kalendárov je, že tieto jednotky sa do seba nedajú vložiť bez zvyšku. Rok nemá celý počet dní ani celý počet mesiacov, a každý kalendár je preto kompromisom. Niektoré kultúry sa riadili Mesiacom, iné Slnkom a ďalšie sa pokúšali spojiť oboje.

Kalendár, ktorý dnes používa takmer celý svet, má korene v starovekom Ríme. Julius Caesar ho vyhlásil v roku 46 pred~n.~l. na radu alexandrijského astronóma Sosigena, platiť začal od roku 45 pred~n.~l. a podľa Caesara sa nazýva *juliánsky*. Rok mal 365 dní a každý štvrtý rok sa pridal jeden deň navyše. Priemerný rok tak trval 365,25 dňa, čo je o jedenásť minút viac, než koľko trvá skutočný slnečný rok, a do 16. storočia sa kalendár rozišiel so Slnkom už o desať dní.

Napravil to až pápež Gregor~XIII. reformou z roku 1582, ktorá desať dní jednoducho vypustila a upravila pravidlo o priestupných rokoch. Ako sa to stalo a prečo protestantské a pravoslávne krajiny prijímali *gregoriánsky kalendár* ešte celé stáročia, rozpráva kapitola o reformácii a náboženských vojnách. Mimo Európy sa nový kalendár šíril spolu s modernizáciou: Japonsko ho zaviedlo v roku 1873, Kórea v roku 1896 a Čína v roku 1912.

Kalendár hovorí, ako sa delí rok, no nehovorí, od čoho sa roky počítajú. Gréci ich počítali podľa olympiád, prvá sa podľa tradície konala v roku 776 pred~n.~l. Rímski historici niekedy rátali roky od založenia Ríma, ktoré kládli do roku 753 pred~n.~l., v bežnom živote však roky označovali menami konzulov, ktorí v ten rok úradovali. Letopočet, ktorý používame dnes, vymyslel až v roku 525 mních Dionysius Exiguus v Ríme, keď zostavoval tabuľky na výpočet dátumu Veľkej noci. Rozhodol sa počítať roky od narodenia Ježiša Krista, ktoré podľa svojich prepočtov kládol do roku 1. Do bežného používania sa však jeho letopočet dostal až o dve storočia neskôr vďaka anglickému mníchovi Bedovi Ctihodnému. Paradoxom je, že Dionysius sa pri výpočte zrejme pomýlil o niekoľko rokov. Kráľ Herodes, ktorý podľa evanjelií vládol v čase Ježišovho narodenia, zomrel s najväčšou pravdepodobnosťou v roku 4 pred~n.~l., a Ježiš sa teda narodil skôr -- podľa väčšiny historikov niekedy medzi rokmi 7 a 4 pred~n.~l.

#mytus[
  Tretie tisícročie sa nezačalo 1. januára 2000, ale až 1. januára 2001. V našom letopočte totiž neexistuje rok nula: po roku 1 pred~n.~l. nasleduje priamo rok 1 n.~l. Prvé tisícročie preto zahŕňalo roky 1 až 1000, druhé roky 1001 až 2000 a tretie sa začalo rokom 2001. Oslavy na prelome rokov 1999 a 2000 boli teda o rok predčasné -- čo, pravda, nikomu neprekážalo.
]

Úplne iný je *islamský kalendár*. Je čisto lunárny: jeho dvanásť mesiacov sa riadi fázami Mesiaca a rok má 354 alebo 355 dní, teda asi o jedenásť dní menej ako rok slnečný. Mesiac pôstu ramadán sa preto každý rok posúva o jedenásť dní skôr a za približne 33 rokov prejde všetkými ročnými obdobiami. Roky sa počítajú od hidžry, teda od odchodu proroka Mohameda z Mekky do Mediny v roku 622, a v islamskom svete sa tento letopočet dodnes používa pri náboženských sviatkoch a v mnohých krajinách aj v úradnom styku. Saudská Arábia ho mala ako hlavný úradný kalendár až do roku 2016, keď štátna správa prešla pri výplatách a rozpočte na gregoriánsky kalendár.

Vo východnej Ázii sa používal *lunisolárny* kalendár, ktorý sa riadi Mesiacom, no raz za dva až tri roky doň vkladá trinásty mesiac, aby sa nerozišiel s ročnými obdobiami. Čínsky Nový rok preto nepripadá na pevný dátum, ale vždy na niektorý deň medzi 21. januárom a 20. februárom. Roky sa v Číne, Kórei aj Japonsku počítali dvoma spôsobmi. Prvým bol šesťdesiatročný cyklus, v ktorom sa spájalo desať takzvaných nebeských kmeňov s dvanástimi pozemskými vetvami. Tie druhé sú dnes známe ako dvanásť zvierat čínskeho zverokruhu, no k úplnému menu roka patrí aj jeden z piatich živlov. Druhým spôsobom bolo počítanie rokov vlády panovníka, prípadne období, ktorým panovník dával slávnostné mená.

#vedeli-ste[
  Rok 1966 bol v šesťdesiatročnom cykle rokom _ohnivého koňa_ (po japonsky _hinoeuma_). Podľa starej japonskej povery majú ženy narodené v takom roku prudkú povahu a prinášajú nešťastie svojim manželom. V roku 1966 sa preto v Japonsku narodilo asi o štvrtinu menej detí ako v rokoch predchádzajúcich a nasledujúcich. Ďalším rokom ohnivého koňa je rok 2026.
]

Japonsko si tento druhý spôsob zachovalo dodnes. Od roku 645 (súvisle od roku 701) sa japonské dejiny delia na _éry_ (_nengó_) so slávnostnými názvami a od roku 1868 sa éra mení vždy s nástupom nového cisára. Súčasná éra _Reiwa_ (令和, „krásna harmónia“) sa začala 1. mája 2019, keď na trón nastúpil cisár Naruhito. Rok 2026 je teda v Japonsku rokom Reiwa 8 a tento údaj sa bežne uvádza na úradných dokumentoch, vodičských preukazoch aj bankových formulároch (tabuľka~@tab:kalendare).

#figure(
  {
    set text(size: 0.85em)
    set par(justify: false, first-line-indent: 0pt)
    table(
      columns: (auto, auto, 1fr, auto),
      inset: (x: 6pt, y: 5pt),
      align: left + top,
      stroke: (x, y) => (bottom: 0.4pt + rgb("#D9C9A8")),
      fill: (x, y) => if y == 0 { rgb("#9A6A16") } else if x == 0 { rgb("#F6EEDC") },
      table.header(..([Kalendár], [Druh], [Od čoho počíta roky], [Rok 2026]).map(t => text(fill: white, weight: "bold", t))),
      [*gregoriánsky*], [solárny], [od narodenia Krista podľa výpočtu Dionysia Exigua], [2026],
      [*islamský*], [lunárny], [od hidžry (622)], [1447/1448],
      [*židovský*], [lunisolárny], [od stvorenia sveta podľa tradície (3761 pred~n.~l.)], [5786/5787],
      [*čínsky*], [lunisolárny], [šesťdesiatročný cyklus, roky sa nečíslujú], [rok ohnivého koňa (od 17. 2.)],
      [*japonský*], [gregoriánsky s érami], [od nástupu cisára Naruhita (2019)], [Reiwa 8],
      [*thajský budhistický*], [solárny], [od smrti Budhu podľa tradície (543 pred~n.~l.)], [2569],
    )
  },
  caption: [Ako sa zapisuje rok 2026 v niektorých kalendároch sveta. Lomka znamená, že sa v priebehu roka 2026 začína nový rok daného kalendára],
  kind: table,
) <tab:kalendare>

Pre historika z toho vyplýva praktická opatrnosť. Ak kronika uvádza, že sa niečo stalo „v treťom roku vlády kráľa“, alebo listina nesie dátum podľa juliánskeho kalendára, treba ho najprv prepočítať. Pri udalostiach z obdobia, keď susedné krajiny používali rôzne kalendáre, môže dátum tej istej udalosti v prameňoch z oboch strán vyzerať úplne inak. V tejto knihe uvádzame dátumy v našom letopočte, pre udalosti pred rokom 1582 podľa juliánskeho a pre neskoršie podľa gregoriánskeho kalendára, tak ako je to v historickej literatúre zvykom. Výnimkou sú len miesta, kde je pôvodný zápis sám osebe zaujímavý.

== Periodizácia: ako delíme dejiny na obdobia

Dejiny sú súvislý prúd, no aby sa v nich dalo orientovať, delíme ich na obdobia. Každý, kto chodil na slovenskú školu, pozná delenie na pravek, starovek, stredovek a novovek, prípadne aj na najnovšie dejiny. Je natoľko zaužívané, že si len zriedka uvedomujeme, že nie je danosťou prírody, ale dohodou, ktorá má svoj pôvod, svoju logiku aj svoje slabiny.

*Pravek* je obdobie, z ktorého nemáme písomné pramene a ktoré poznáme len z archeológie. Už táto definícia ukazuje, že pravek sa neskončil všade naraz. V Mezopotámii a Egypte sa skončil okolo roku 3200 pred~n.~l., keď tam vzniklo písmo, no v strednej Európe trval o tri tisícročia dlhšie. *Starovek* zahŕňa prvé civilizácie a vrcholí antickým Gréckom a Rímom. Za jeho koniec sa tradične považuje rok 476, keď bol zosadený posledný západorímsky cisár. *Stredovek* trvá približne tisíc rokov, do konca 15. storočia, a ako jeho hranica sa najčastejšie uvádza rok 1492, keď Krištof Kolumbus doplával do Ameriky; niekedy aj rok 1453, keď Turci dobyli Konštantínopol. *Novovek* potom siaha až do súčasnosti, pričom sa ďalej delí na raný novovek, obdobie od Francúzskej revolúcie do prvej svetovej vojny a najnovšie dejiny. Hranice týchto období sa v rôznych krajinách aj v rôznych učebniciach líšia o niekoľko desaťročí a nemožno ich brať doslovne. Nikto sa ráno 5. septembra 476 nezobudil s pocitom, že sa práve skončil starovek.

Samotná myšlienka trojdielneho delenia na starovek, stredovek a novovek vznikla v 14. až 17. storočí medzi talianskymi a neskôr nemeckými učencami. Humanisti, ktorí obdivovali antickú vzdelanosť a chceli ju obnoviť, považovali stáročia, ktoré ich od antiky delili, za úpadok, za akési temné medziobdobie. Nazvali ich „stredným vekom“ (latinsky _medium aevum_), teda dobou medzi slávnou antikou a jej znovuzrodením v ich vlastnej dobe. Do učebníc sa toto delenie dostalo koncom 17. storočia vďaka nemeckému učiteľovi Christophovi Cellariovi. Pomenovanie „stredovek“ teda v sebe nesie hodnotenie, s ktorým dnešní historici nesúhlasia: stredovek dal Európe univerzity, gotické katedrály, mestá aj základy parlamentov a s temnotou má spoločné oveľa menej, než si mysleli renesanční učenci.

#medzitym[
  Pre územie Slovenska sa pravek končí neskoro a postupne. Prvé písomné zmienky o ňom pochádzajú od Rimanov v 1. a 2. storočí, no ide o útržkovité správy cudzincov, preto sa toto obdobie niekedy nazýva _protohistória_. Súvislejšie písomné pramene sa objavujú až v 9. storočí s Veľkou Moravou, a skutočne bohaté až v uhorskom období od 11. a 12. storočia.
]

Ešte väčšie ťažkosti nastanú, keď sa toto európske delenie pokúsime preniesť na iné časti sveta. Rok 476 neznamenal pre Čínu nič. Keď v Európe „začínal novovek“, v Kórei práve rozkvitala dynastia Joseon a v Japonsku zúrili občianske vojny. Iné civilizácie si preto svoje dejiny tradične delili inak (tabuľka~@tab:obdobia). V Číne sa dejiny počítajú podľa vládnucich dynastií, od Šang a Čou cez Chan, Tchang a Sung až po Čching, ktorá padla v roku 1912 (v pinyine Shang, Zhou, Han, Tang, Song a Qing). Kórejské dejiny sa delia podľa štátov a dynastií: Gojoseon, tri kráľovstvá, Zjednotená Silla, Goryeo a Joseon. Japonskí historici pomenúvajú obdobia podľa sídla vlády alebo podľa vládnucich rodov, napríklad Nara, Heian, Kamakura alebo Edo, čo je staré meno dnešného Tokia. V islamskom svete sa dejiny tradične delia na obdobie pred islamom, ktoré moslimskí autori nazývali _džáhilíja_, „doba nevedomosti“, a na obdobie po ňom, ďalej členené podľa kalifátov a ríš.

#figure(
  synchro(
    ([do 476], [476 – 1492], [1492 – 1789], [1789 – 1918], [po 1918]),
    (
      ([Európa], [pravek, staroveké Grécko a Rím], [stredovek], [raný novovek], [„dlhé 19. storočie“], [najnovšie dejiny]),
      ([Blízky východ], [Mezopotámia, Egypt, Perzia, helenizmus, Rím], [vznik islamu (622), kalifáty, Seldžuci, Mamlúkovia, Osmani], [Osmanská a Safíovská ríša], [Osmanská ríša, Briti v Perzskom zálive], [rozpad Osmanskej ríše, vznik nových štátov]),
      ([Čína], [dynastie Šang a Čou, zjednotenie Čchin (221 pred~n.~l.), Chan], [Suej, Tchang, Sung, mongolská Jüan, Ming], [Ming, Čching (od 1644)], [Čching, republika (1912)], [republika, Čínska ľudová republika (1949)]),
      ([Kórea], [Gojoseon, tri kráľovstvá], [Zjednotená Silla (668), Goryeo (918), Joseon (1392)], [Joseon], [Joseon, Kórejské cisárstvo (1897), japonská kolónia (1910)], [rozdelenie (1945), dva kórejské štáty]),
      ([Japonsko], [Džómon, Jajoi, Kofun], [Asuka, Nara, Heian, Kamakura, Muromači], [vojny Sengoku, Edo (1603)], [Edo, Meidži (1868), Taišó (1912)], [Šówa, Heisei, Reiwa]),
    ),
  ),
  caption: [Delenie dejín na obdobia v Európe, na Blízkom východe a vo východnej Ázii. Stĺpce zodpovedajú európskemu deleniu, riadky ukazujú, ako svoje dejiny delia iné civilizácie],
  kind: table,
) <tab:obdobia>

Táto kniha sa drží európskeho delenia, pretože jej kostra sleduje dejiny Európy a Slovenska tak, ako sa učia v našich školách. V kapitolách o Ázii a Blízkom východe však budeme používať obdobia, ktoré sú tam zaužívané, a pri každom z nich si ukážeme, čo sa v tom istom čase dialo u nás. Práve tieto súvislosti a nezhody sú často zaujímavejšie než samotné letopočty. Ukazujú, že dejiny nemajú jeden stred, z ktorého sa dajú celé prehľadne rozdeliť, ale že každá civilizácia ich prežívala zo svojho miesta a vo svojom rytme.

#na-zamyslenie[
  Japonskí historici označujú obdobia Kamakura a Muromači (1185 – 1573) ako _čúsei_, teda „stredovek“. Vládli v nich vojenskí vodcovia a ich bojovníci, pôda sa udeľovala za vernosť a služby a cisár mal skôr symbolickú moc. Sú tieto podobnosti s európskym stredovekom dostatočné na to, aby sme obe obdobia nazývali rovnako? Alebo nás spoločné pomenovanie zvádza vidieť podobnosť tam, kde ide o celkom odlišné svety?
]

#na-cestach[
  Ötziho aj jeho výstroj si možno pozrieť v Juhotirolskom archeologickom múzeu v Bolzane. Telo vidno cez malé okienko chladenej komory. Vedľa je vystavená jeho medená sekera, luk, šípy, oblečenie z kože a trávy aj rekonštrukcia toho, ako mohol za života vyzerať.
]

#zhrnutie[
  - *Minulosť* sa stala raz a je nemenná, *dejiny* sú jej rekonštrukciou zo zachovaných stôp. Píšu sa stále nanovo, pretože pribúdajú nové pramene, nové metódy a nové otázky.
  - *Historické pramene* sú písomné, hmotné, obrazové, ústne a dnes aj digitálne. Delia sa na úmyselné a neúmyselné a každý z nich treba podrobiť vonkajšej kritike (pravosť) aj vnútornej kritike (dôveryhodnosť).
  - Grécka a čínska dejepisná tradícia vznikli nezávisle od seba; za ich zakladateľov sa tradične považujú Herodotos a S'-ma Čchien.
  - *Pomocné vedy historické* skúmajú jednotlivé druhy prameňov. K nim dnes pribúdajú metódy prírodných vied, napríklad analýza DNA, izotopov či letecké skenovanie lidarom.
  - Vek nálezov sa určuje *relatívne* (stratigrafia, typológia) alebo *absolútne* (rádiouhlíková metóda, dendrochronológia). Najistejší je výsledok, ktorý potvrdí viac metód.
  - Dnešný *gregoriánsky kalendár* vznikol reformou juliánskeho v roku 1582. Islamský kalendár je lunárny a počíta roky od hidžry (622), vo východnej Ázii sa používal lunisolárny kalendár, šesťdesiatročný cyklus a éry panovníkov.
  - Delenie na *pravek, starovek, stredovek a novovek* je európska dohoda z čias humanizmu. Čína, Kórea, Japonsko aj islamský svet delia svoje dejiny vlastným spôsobom.
]
