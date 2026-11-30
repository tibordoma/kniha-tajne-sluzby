#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *

// ---------------------------------------------------------------------
// Schéma: sieť vyzvedačov podľa Arthašástry (kreslená priamo v Typste)
// ---------------------------------------------------------------------
#let schema-kautilja = context {
  let p = states.colors.get().primary
  let karta(nazov, popis) = block(
    width: 100%,
    fill: p.lighten(92%),
    stroke: (left: 2pt + p),
    radius: (right: 3pt),
    inset: (x: 6pt, y: 5pt),
    below: 4pt,
    {
      set par(justify: false, first-line-indent: 0pt, leading: 0.45em)
      text(weight: "bold", size: 0.8em, fill: p.darken(30%), nazov)
      linebreak()
      text(size: 0.7em, popis)
    },
  )
  let stlpec(nadpis, ..karty) = {
    align(center, text(weight: "bold", size: 0.8em, fill: p.darken(20%), nadpis))
    v(0.1em)
    for k in karty.pos() { k }
  }
  set align(center)
  block(fill: p, radius: 3pt, inset: (x: 14pt, y: 7pt),
    text(fill: white, weight: "bold", size: 0.9em)[kráľ a jeho najvyšší ministri])
  // Rozvetvenie od kráľa k obom stĺpcom (T).
  block(width: 100%, height: 14pt, above: 0pt, below: 3pt, {
    place(line(start: (50%, 0pt), end: (50%, 7pt), stroke: 1pt + p))
    place(line(start: (25%, 7pt), end: (75%, 7pt), stroke: 1pt + p))
    place(line(start: (25%, 7pt), end: (25%, 14pt), stroke: 1pt + p))
    place(line(start: (75%, 7pt), end: (75%, 14pt), stroke: 1pt + p))
  })
  set align(left)
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    stlpec([päť usadených „ústavov“],
      karta([falošný žiak], [bystrý človek, ktorý vie odhadnúť myšlienky iných]),
      karta([pustovník], [s peniazmi a pôdou živí askétov a posiela ich vyzvedať]),
      karta([hospodár], [zbankrotovaný roľník na štátnej pôde]),
      karta([obchodník], [zbankrotovaný kupec so štátnou dielňou]),
      karta([askéta], [falošný svätec, ktorý „veští“ budúcnosť]),
    ),
    stlpec([štyria putujúci],
      karta([spolužiak], [sirota vychovaná a vyškolená štátom]),
      karta([ohnivák], [odvážlivec, ktorý nosí kráľovi dáždnik či sandále]),
      karta([travič], [kuchár, holič, masér, sluha]),
      karta([žobravá mníška], [nosí správy z domov ministrov]),
    ),
  )
  v(0.2em)
  block(width: 100%, inset: 6pt, stroke: 0.6pt + p.lighten(40%), radius: 3pt, {
    set par(justify: false, first-line-indent: 0pt)
    text(size: 0.75em)[*Pravidlá siete:* ústavy a putujúci vyzvedači sa navzájom nepoznajú. Správy putujú cez hudobné nástroje, tajné písmo alebo znamenia. Za spoľahlivú sa pokladá len správa, ktorú nezávisle od seba potvrdia tri zdroje.]
  })
}

= Kráľove oči a uši: vyzvedači staroveku

#casova-os("starovek")

#uvodna-scena[
  Bol máj roku 1274 pred~n.~l. a mladý faraón Ramesses~II. tiahol s vojskom na sever, do Sýrie, aby Chetitom vytrhol z rúk mesto Kadéš na rieke Orontes. Mal so sebou štyri divízie pomenované po bohoch Amonovi, Reovi, Ptahovi a Sutechovi a pochodovali tak, že sa medzi nimi roztiahli kilometre cesty. Južne od mesta, pri brode cez rieku, sa v tábore objavili dvaja beduíni z kočovného kmeňa Šasu. Povedali, že sú poslami náčelníkov, ktorí chcú opustiť Chetitov a slúžiť faraónovi. A priniesli správu, ktorú chcel Ramesses počuť: chetitský kráľ je vraj ďaleko na severe, v krajine Halab, a bojí sa ísť faraónovi naproti. Ramesses prešiel brodom s jedinou divíziou, ostatné nechal za sebou a utáboril sa severozápadne od Kadéša. Sedel na zlatom tróne, keď mu jeho hliadka priviedla dvoch zajatcov. Boli to chetitskí vyzvedači. Vojaci ich bili palicami tak dlho, kým nepovedali, kde je ich kráľ. Nebol v Halabe. Stál so všetkými vojskami, ktoré zhromaždil, hneď za mestom, „početnejšími ako piesok na brehu mora“. V tej chvíli už jeho vozy prechádzali cez rieku.
]

#figure(
  placement: auto,
  image("../obrazky/ch01/01-10-kades-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: egyptskí vojaci vypočúvajú pred faraónovým stanom dvoch chetitských vyzvedačov, v pozadí mesto Kadéš na rieke Orontes. Ilustrácia vytvorená umelou inteligenciou],
) <fig:kades-ai>

Ramesses bitku prežil, no len o vlások. Vďaka výsluchu na poslednú chvíľu stihol povolať zvyšok vojska, a keď chetitské vozy rozbili divíziu, ktorá práve pochodovala k táboru, a vtrhli do samotného tábora, dokázal sa s hŕstkou mužov ubrániť, kým nedorazila pomoc. Kadéš však nedobyl a domov sa vrátil bez neho. Napriek tomu dal bitku vytesať do stien svojich chrámov ako veľké víťazstvo, a to hneď šesťkrát. Na jednom z výjavov sedí faraón na tróne uprostred porady so svojimi veliteľmi a pod ním dvaja egyptskí vojaci mlátia dvoch kľačiacich mužov. Je to najstarší obraz výsluchu, aký poznáme, a zároveň najstarší prípad, o ktorom máme správu, keď jeden panovník podstrčil druhému nepravdivú správu, aby ho vlákal do pasce.

V tejto kapitole začneme na samom počiatku, pri ľuďoch, ktorí v staroveku chodili k nepriateľovi zisťovať, čo sa nesmelo vedieť. Navštívime dva biblické príbehy o vyzvedačoch, otvoríme najstaršiu knihu, ktorá sa venuje vyzvedačom celou kapitolou, a pozrieme sa do indickej príručky vládnutia, ktorá opisuje sieť donášačov tak dôkladne, akoby ju písal náčelník tajnej služby. Skončíme v Ríme, kde sa z kuriérov, ktorí mali na starosti obilie, stala tajná polícia (mapa~@map:staroveky). Uvidíme, že takmer všetko, čím sa zaoberá táto kniha, už starovekí poznali, len to inak nazývali.

#mapa(
  image("../obrazky/ch01/01-01-mapa-staroveky-svet.svg", width: 100%),
  [Miesta príbehov o vyzvedačoch staroveku, o ktorých rozpráva táto kapitola. Podklad: Natural Earth, voľné dielo],
) <map:staroveky>

#minitoc

== Dvaja beduíni a jeden kráľ

O bitke pri Kadéši vieme neobvykle veľa, pretože Ramesses o nej zanechal až dve rozsiahle správy: oslavnú báseň a strohejší úradný záznam, ktorý egyptológovia nazývajú bulletinom. A práve v tomto zázname je veta, akú by sme v oslavnom texte faraóna nečakali. Keď opíše príchod oboch beduínov, dodáva: „Títo Šasu hovorili jeho veličenstvu tie slová falošne, lebo ich poslal chetitský kráľ, aby vyzvedeli, kde je jeho veličenstvo, a aby vojsko jeho veličenstva nebolo pripravené na boj“ @breasted1906. Faraón teda priznal, že ho oklamali. Treba však pamätať, že celý príbeh poznáme len z egyptskej strany. Chetitské pramene o Kadéši takmer mlčia a rozprávanie o zákernej lsti a nedbalých úradníkoch faraónovi pohodlne vysvetľovalo, prečo sa dal zaskočiť. Beduíni pritom neboli len poslami nepravdy. Boli zároveň vyzvedačmi, ktorí mali zistiť, kde presne egyptské vojsko je, a ich lož mala Egypťanov ukolísať, aby pochodovali rozptýlení a bez opatrnosti. Chetitský kráľ Muwatalli~II. tak jediným ťahom získal správy o protivníkovi a zároveň mu do hlavy vložil to, čo chcel, aby si myslel.

#pojem-box("dezinformácia", slovnik: [nepravdivá správa, ktorú niekto zámerne podstrčí protivníkovi, aby sa podľa nej rozhodol zle.])[
  Nepravdivá správa, ktorú niekto zámerne podstrčí protivníkovi, aby sa podľa nej rozhodol zle. Nejde o obyčajnú lož ani omyl: dezinformácia je premyslený ťah, ktorý počíta s tým, ako protivník správu prijme. Najlepšie funguje vtedy, keď potvrdzuje to, čo si protivník už aj tak myslí alebo čo si želá.
]

Prečo Ramesses beduínom uveril? Odpoveď je v tom istom zázname a je prekvapivo súčasná. Keď zajatí vyzvedači priznali, kde stojí chetitské vojsko, zvolal faraón svojich veliteľov a dal im vypočuť každé slovo. Potom im vyčítal, že mu jeho miestodržitelia a úradníci v pohraničí deň čo deň hlásili, že chetitský kráľ je v Halabe a že pred faraónom utiekol. Beduíni teda nepovedali nič nové. Zopakovali presne to, čo mu tvrdili jeho vlastní ľudia, a tak lož zapadla do pripraveného miesta ako kľúč do zámky. Dezinformácia, ktorá by protirečila všetkému, čo kráľ vedel, by ho možno zarazila. Táto ho len utvrdila v tom, čomu už veril, a k tomu mu ponúkla príležitosť, o akú každý mladý vojvodca stojí: zmocniť sa mesta skôr, než nepriateľ stihne prísť.

#figure(
  placement: auto,
  image("../obrazky/ch01/01-03-vysluch-vyzvedacov.png", width: 85%),
  caption: [Egyptskí vojaci bijú palicami zajatých vyzvedačov, aby prezradili, kde sa skrýva chetitské vojsko. Časť reliéfu bitky pri Kadéši. Voľné dielo],
) <fig:vysluch>

Zvyšok príbehu poznáme z reliéfov, ktoré Ramesses dal vytesať v Abydose, v Tébach, v Derre a vo veľkom chráme v Abú Simbel (obrázky~@fig:vysluch a~@fig:kades-relief). Faraón na nich vyzerá ako obor, ktorý takmer sám rozháňa nepriateľské vozy, a Chetiti sa topia v rieke. Skutočnosť bola skromnejšia. Egypťanom síce prišli na pomoc oddiely, ktoré pochodovali od pobrežia, a Ramesses sa udržal na bojisku, no bitka sa skončila nerozhodne a Kadéš zostal chetitský. Je to vlastne prvá spravodajská katastrofa, ktorú poznáme, aj s prvým vyšetrovaním: faraón už v ten deň presne vedel, kto ho zle informoval, a nechal to zapísať. Vina úradníkov však ostala v strohom bulletine. Na veľké výjavy dal vytesať víťazstvo.

#figure(
  placement: auto,
  image("../obrazky/ch01/01-02-kades-relief.jpg", width: 100%),
  caption: [Bitka pri Kadéši na reliéfe v Ramesseu, faraónovom zádušnom chráme v Tébach. Vľavo Ramesses na voze, vpravo opevnený Kadéš obtečený riekou, z ktorej vyťahujú utopených Chetitov. Kresba z knihy Jamesa H. Breasteda _A History of Egypt_ (1905), voľné dielo],
) <fig:kades-relief>

#vedeli-ste[
  Šestnásť rokov po bitke pri Kadéši uzavreli Ramesses~II. a chetitský kráľ Hattušili~III. mierovú zmluvu, jednu z najstarších, aké sa zachovali. Egyptská verzia je vytesaná na stenách chrámov v Karnaku a v Ramesseu, chetitská sa našla na hlinených tabuľkách v chetitskom hlavnom meste Hattuši v dnešnom Turecku. Jej kópia visí v sídle Organizácie Spojených národov v New Yorku ako pripomienka, že aj zarytí nepriatelia sa môžu dohodnúť.
]

Pri Kadéši sa po prvý raz objavuje takmer všetko, čo bude túto knihu sprevádzať: vyzvedač, ktorý predstiera, že je niekým iným, správa podstrčená nepriateľovi, výsluch, pri ktorom zajatca prinútia hovoriť, a napokon vládca, ktorý svoje zlyhanie zakryje oslavou. Chýba len slovo, ktorým by sa to všetko dalo pomenovať.

#pojem-box("spravodajstvo", slovnik: [získavanie a vyhodnocovanie informácií, ktoré chce protivník utajiť; aj inštitúcie, ktoré to robia (rozviedka). Kontrarozviedka chráni vlastné tajomstvá pred cudzími vyzvedačmi.])[
  Získavanie a vyhodnocovanie informácií, ktoré chce protivník utajiť, aby sa podľa nich mohol rozhodnúť panovník, veliteľ alebo vláda. Slovom spravodajstvo alebo rozviedka sa označujú aj inštitúcie, ktoré to robia, napríklad tajné služby. Ich zrkadlovým obrazom je _kontrarozviedka_, ktorá chráni vlastné tajomstvá pred cudzími vyzvedačmi. Dôležité je slovo _vyhodnocovanie_: samotná správa ešte nič nerozhodne, rozhodne až to, či jej niekto správne porozumie.
]

== Vyzvedači v zasľúbenej krajine

Najznámejšie príbehy o vyzvedačoch staroveku nepochádzajú z kronik, ale z Biblie. Kniha Numeri rozpráva, ako Mojžiš na púšti Paran vyslal dvanásť mužov, z každého izraelského kmeňa jedného, aby prešli Kanaán, krajinu, do ktorej mal ľud vstúpiť. Ešte zaujímavejšie než samotná výprava je však to, čo im Mojžiš uložil. Jeho slová znejú takmer ako zadanie, ktoré dnes dostáva dôstojník rozviedky pred cestou do cudzej krajiny.

#z-pramena[Numeri 13, 17 – 20, vlastný preklad, porovnaj @seb][
  Choďte tadiaľto na juh a vystúpte na hory. Pozrite si krajinu, aká je, a ľud, ktorý v nej býva, či je silný, alebo slabý, či ho je málo, alebo veľa. Aká je krajina, v ktorej býva, dobrá, alebo zlá, a aké sú mestá, v ktorých býva, či sú to tábory, alebo pevnosti. Aká je pôda, úrodná, alebo chudobná, a či sú na nej stromy, alebo nie. Buďte odvážni a prineste niečo z ovocia krajiny.
]

Vyzvedači putovali po krajine štyridsať dní. Na spiatočnej ceste odťali v údolí Eškol strapec hrozna taký veľký, že ho dvaja museli niesť na žrdi, a pribalili aj granátové jablká a figy. Ich správa sa začínala dobre: krajina vraj naozaj oplýva mliekom a medom a tu je jej ovocie. Potom však prišlo „ale“. Ľud, ktorý tam býva, je silný, mestá sú opevnené a veľmi veľké a videli tam aj potomkov obrov. Desať z dvanástich mužov z toho vyvodilo, že do krajiny ísť nemožno. „Pripadali sme si ako kobylky,“ hovorili, „a takí sme boli aj v ich očiach.“ Len dvaja, Káleb a Jozue, tvrdili, že krajinu možno dobyť. Ľud uveril väčšine, celú noc plakal a chcel sa vrátiť do Egypta. Za trest, hovorí Biblia, putoval Izrael po púšti štyridsať rokov, rok za každý deň výpravy.

Na tom príbehu je pozoruhodné, že všetci dvanásti videli to isté. Nikto si nevymýšľal, hrozno bolo skutočné a hradby tiež. Rozdiel nebol v tom, čo zistili, ale v tom, čo z toho vyvodili. Vyzvedači tu prekročili hranicu, ktorú si moderné tajné služby veľmi strážia: od hlásenia faktov prešli k radám, čo robiť, a strach desiatich sa preniesol na celý národ. Strapec hrozna na žrdi, ktorý nesú dvaja muži, si pritom vybralo za znak izraelské ministerstvo cestovného ruchu. Zo symbolu prvej spravodajskej výpravy sa tak stal symbol krajiny, kam stojí za to ísť.

O štyridsať rokov neskôr, keď mal Izrael konečne prekročiť Jordán, poslal Jozue, ktorý kedysi sám patril k tým dvom odvážnym, na prieskum Jericha vlastných vyzvedačov. Tentoraz len dvoch a, ako zdôrazňuje Kniha Jozue, „tajne“. Akoby sa poučil z toho, čo zažil: malý tím, ktorý podá správu len veliteľovi, a nie celému zhromaždeniu. Muži vošli do mesta a ubytovali sa v dome ženy menom Rahab. Biblia ju nazýva nevestkou, niektorí vykladači skôr hostinskou, a v oboch prípadoch to bol dom, kam chodili cudzinci a kde sa nikto nečudoval neznámej tvári. Taverny, hostince a nevestince zostanú miestami, kde sa vyzvedači cítia ako doma, ešte celé tisícročia.

#figure(
  placement: auto,
  image("../obrazky/ch01/01-11-rahab-ai.jpg", width: 100%),
  caption: [Ako to opisuje Biblia: Rahab pomáha Jozuovým vyzvedačom uniknúť z Jericha oknom svojho domu, ktorý stál priamo na hradbe. Ilustrácia vytvorená umelou inteligenciou],
) <fig:rahab-ai>

Vyzvedačov však ktosi zbadal a jerišský kráľ poslal k Rahab svojich mužov. Tá ich medzitým ukryla na plochej streche pod stonkami ľanu, ktoré tam mala rozložené, a kráľovým poslom povedala, že cudzinci u nej síce boli, ale odišli za súmraku, tesne predtým, ako sa zatvárala mestská brána, a ak sa ponáhľajú, ešte ich dostihnú. Prenasledovatelia vybehli z mesta a brána sa za nimi zavrela. Rahab potom vystúpila na strechu a povedala vyzvedačom vetu, ktorá bola cennejšia než akékoľvek počítanie hradieb: „Viem, že Hospodin vám dal túto krajinu, lebo strach z vás na nás padol a všetci obyvatelia krajiny sa pred vami chvejú.“ Za svoju pomoc si vyžiadala sľub, že ju a jej rodinu pri dobytí mesta ušetria. Vyzvedačov spustila po povraze oknom, pretože jej dom stál priamo na hradbe, a poradila im, aby sa tri dni skrývali v horách, kým ich prestanú hľadať. Ako znamenie mala do okna zavesiť šarlátovú šnúru, aby ju útočníci spoznali (obrázok~@fig:rahab-ai). Keď sa vyzvedači vrátili, Jozuovi nepriniesli správu o počte vojakov ani o výške múrov. Priniesli správu o náladách: „Všetci obyvatelia krajiny sa pred nami trasú.“ Aj to je spravodajstvo, a často to najcennejšie.

Spravodajci majú pre svoje povolanie žartovné pomenovanie „druhé najstaršie remeslo“ a austrálsky novinár Phillip Knightley, ktorý pôsobil v Londýne, si ho v roku 1986 vybral za názov svojej knihy o špionáži 20. storočia. K príbehu o Rahab sa hodí ako máloktorý, pretože sa v ňom prvé a druhé najstaršie remeslo stretli pod jednou strechou. Tradícia jej pomoc nezabudla: Matúšovo evanjelium ju uvádza medzi predkami Ježiša a List Hebrejom ju chváli pre jej vieru. Treba však poctivo dodať, že biblické príbehy nie sú spravodajskými hláseniami. Podľa väčšiny bádateľov ich zapísali až o stáročia neskôr, keď mali vysvetliť, ako Izrael prišiel k svojej krajine. Archeologička Kathleen Kenyonová, ktorá v Jerichu kopala v 50. rokoch 20. storočia, ukázala, že mohutné hradby, ktoré jej predchodca John Garstang pokladal za biblické, sú o stáročia staršie a že podľa všetkého v čase, do ktorého sa príbeh o Jozuovi zvyčajne kladie, bolo Jericho nanajvýš malou a chudobnou osadou @kenyon1957. O datovanie jednotlivých vrstiev sa archeológovia ešte sporia, väčšina však jej záver prijíma. Pre nás je však dôležitejšie niečo iné: ľudia, ktorí tie príbehy zapisovali, vedeli, ako vyzvedači pracujú. Vedeli, že treba prísť nenápadne, ubytovať sa tam, kde nikto nekladie otázky, mať pomocníka v meste a dohodnúť si s ním znamenie. A vedeli aj to, že najviac o nepriateľovi niekedy prezradí jeho strach.

#vedeli-ste[
  Vyzvedača nájdeme aj v najstaršej gréckej literatúre. V desiatom speve Homérovej Iliady sa Trójan Dolón v noci vyberie zahalený vlčou kožušinou do gréckeho tábora vyzvedieť, či Gréci chystajú útek. Cestou ho však chytia Odyseus a Diomédes, ktorí sa vybrali na rovnakú výpravu opačným smerom. Vystrašený Dolón im výmenou za život prezradí všetko, aj to, že v tábore Trójanov práve spí tráčsky kráľ Rhésos s nádhernými koňmi. Diomédes ho napriek tomu zabije, Gréci prepadnú spiaceho kráľa a odvedú jeho kone. Je to jeden z najstarších výsluchov v európskej literatúre a zároveň prvé varovanie, že vyzvedač, ktorý všetko vyzradil, už nemá čím zaplatiť.
]

== Sun-c': poznať protivníka

Na opačnom konci Ázie vznikla kniha, ktorá o vyzvedačoch po prvý raz neuvažuje ako o príbehu, ale ako o remesle s vlastnými pravidlami. _Umenie vojny_, ktoré tradícia pripisuje generálovi Sun-c'ovi (v pinyine Sunzi), patrí k najčítanejším knihám sveta. Dnes ju poznajú skôr manažéri a športoví tréneri ako vojaci, ale jej posledná, trinásta kapitola sa venuje výlučne vyzvedačom. Je to najstarší známy text, ktorý sa pokúša vysvetliť, prečo štát vyzvedačov potrebuje, akých druhov sú a ako s nimi zaobchádzať.

#osobnost("Sun-c' (koniec 6. storočia pred\u{a0}n.\u{a0}l.?)")[
  Čínsky historik S'-ma Čchien (v pinyine Sima Qian) okolo roku 100 pred~n.~l. rozpráva, že Sun Wu z kniežatstva Čchi ponúkol svoje služby kráľovi Che-lüovi (Helü) zo štátu Wu. Kráľ ho chcel vyskúšať a dal mu na vycvičenie stoosemdesiat žien zo svojho paláca. Sun-c' ich rozdelil na dva oddiely a za veliteľky určil dve kráľove obľúbenkyne. Keď sa ženy pri poveloch len smiali, dal obe veliteľky popraviť, hoci ho kráľ prosil, aby ich ušetril. Potom už ženy cvičili bez chyby. Či sa to naozaj stalo, a dokonca či Sun-c' vôbec žil, nevieme. Jeho meno však stojí na knihe, ktorú Čína, Kórea a Japonsko čítali dve tisícročia.
]

Sun-c' začína kapitolu o vyzvedačoch účtom, ktorý by pochopil každý minister financií. Vyslať do poľa stotisíc mužov stojí vraj tisíc uncí striebra denne, ľudia doma sú vyčerpaní a sedemstotisíc rodín nemôže obrábať polia. Armády pritom stoja proti sebe aj celé roky a čakajú na jediný deň, ktorý rozhodne. Kto by v takej situácii ľutoval sto uncí striebra na vyzvedačov, ktorí by mu prezradili, čo robí nepriateľ, ten je podľa Sun-c'a „vrcholom neľudskosti“, pretože predlžuje vojnu a s ňou utrpenie ľudu @giles1910. Spravodajstvo je tu najlacnejšou zbraňou a lakomosť na ňom zločinom. Potom nasleduje veta, pre ktorú sa celá kapitola oplatí čítať.

#z-pramena[Sun-c', Umenie vojny XIII, 4 – 6, vlastný preklad, porovnaj @giles1910][
  Čo umožňuje múdremu panovníkovi a dobrému vojvodcovi útočiť a víťaziť a dosiahnuť to, čo je pre obyčajných ľudí nedosiahnuteľné, je predvídanie. Predvídanie však nemožno získať od duchov ani od bohov, nemožno ho odvodiť z podobných prípadov ani vypočítať. Musí sa získať od ľudí, ktorí poznajú situáciu nepriateľa.
]

V čase, keď sa vojvodcovia pred bitkou radili s vešticami a čítali budúcnosť z prasklín na korytnačích pancieroch, je to odvážna myšlienka. Sun-c' nehovorí, že bohovia neexistujú, len že nepriateľove plány nepoznajú. Poznajú ich ľudia. Aj čínske slovo, ktoré Sun-c' pre vyzvedača používa, je pekné. Znak 間 (ťien) znamená pôvodne škáru alebo medzeru, podľa starých výkladov tú, ktorou v noci preniká mesačné svetlo pomedzi zatvorené dvere. Vyzvedač je teda ten, kto sa pozerá škárou, a zároveň ten, kto stojí medzi dvoma stranami.

Sun-c' rozlišuje päť druhov vyzvedačov (tabuľka~@tab:sunc). _Miestni_ sú obyčajní obyvatelia nepriateľskej krajiny, ktorí poznajú cesty, úrody a nálady. _Vnútorní_ sú nepriateľovi úradníci, ktorých sa podarí získať, pretože sú nespokojní, urazení alebo chamtiví. _Obrátení_ sú nepriateľovi vyzvedači, ktorých sme odhalili a prehovorili, aby pracovali pre nás. _Obetovaní_, doslova „mŕtvi“ vyzvedači, sú naši ľudia, ktorým zámerne prezradíme niečo nepravdivé a pošleme ich k nepriateľovi, aby sa dali chytiť a nepravdu mu vyzradili. Keď nepriateľ zistí, že ho oklamali, zaplatia za to životom. A~_vracajúci sa_, doslova „živí“ vyzvedači, sú tí, ktorí sa vydajú k nepriateľovi a vrátia sa so správou. Keď pracuje všetkých päť druhov naraz a nepriateľ nevie, ako sa ich správy spájajú, nazýva to Sun-c' „božským pradením nití“ a pokladá to za najvzácnejší dar panovníka.

#figure(
  tabulka((auto, auto, 1fr),
    ([Druh], [Kto to je], [Na čo slúži]),
    [miestny \ 因間], [obyvateľ nepriateľskej krajiny], [prezradí, aká je krajina a ľudia v nej],
    [vnútorný \ 內間], [úradník nepriateľa], [prezradí, čo sa deje na nepriateľovom dvore],
    [obrátený \ 反間], [nepriateľov vyzvedač, ktorý prešiel k nám], [cez neho sa dajú získať ostatní a nepriateľovi sa dá poslať, čo chceme, aby vedel],
    [obetovaný \ 死間], [náš človek, ktorý nesie nepravdu], [podstrčí nepriateľovi klam; keď sa klam odhalí, zahynie],
    [vracajúci sa \ 生間], [náš vyzvedač], [vydá sa k nepriateľovi a vráti sa so správou],
  ),
  kind: table,
  caption: [Päť druhov vyzvedačov podľa Sun-c'a. Pod slovenským názvom je pôvodný čínsky výraz, v ktorom sa opakuje znak 間 („škára“, vyzvedač)],
) <tab:sunc>

Najdôležitejší je podľa Sun-c'a obrátený vyzvedač. Len cez neho sa dozvieme, koho z nepriateľových ľudí sa oplatí získať, len cez neho sa dá dostať obetovaný vyzvedač s nepravdivou správou tam, kam treba, a len od neho sa dozvieme, kedy majú naši vyzvedači vyraziť. Preto s ním treba zaobchádzať „s najväčšou štedrosťou“. Kto si spomenie na dvoch beduínov pri Kadéši, vidí, že podobnú hru hrali Chetiti s Egypťanmi už takmer osemsto rokov pred Sun-c'om. O tisícročia neskôr na nej Briti postavia za druhej svetovej vojny celú operáciu, v ktorej podľa vlastných záznamov britskej kontrarozviedky chytia takmer všetkých nemeckých vyzvedačov v Anglicku a najschopnejších z nich obrátia, ako uvidíme v desiatej kapitole.

#do-slovnika("obrátený (dvojitý) agent")[vyzvedač protivníka, ktorého odhalili a získali na svoju stranu; naďalej predstiera, že pracuje pre pôvodnú službu, a tá od neho dostáva len to, čo chce jeho nový pán.]

Rovnako súčasne znie, ako Sun-c' hovorí o dôvere a tajnosti. S nikým v celom vojsku nemá mať vojvodca dôvernejší vzťah ako s vyzvedačmi, nikoho nemá štedrejšie odmeňovať a nikde nemá byť väčšie mlčanie. Kto však vyzradí tajnú správu skôr, než nastane čas, má zomrieť on aj ten, komu ju povedal. Vyzvedač je teda najbližší a zároveň najpodozrivejší človek. Vojvodca ho potrebuje, pretože vidí škárou do nepriateľovho tábora, a bojí sa ho z toho istého dôvodu: škára je priechodná oboma smermi. Tento rozpor sa nevyrieši nikdy. Budú v ňom žiť všetci velitelia, ministri a náčelníci tajných služieb, o ktorých bude v tejto knihe reč.

#ako-to-vieme[
  Dlho sa pochybovalo, či _Umenie vojny_ nie je oveľa mladší podvrh. V apríli 1972 však robotníci pri stavbe na úpätí kopca Jin-čchüe-šan pri meste Lin-i v provincii Šan-tung narazili na dva hroby z čias dynastie Chan, z 2. storočia pred~n.~l. Ležali v nich tisíce bambusových doštičiek popísaných tušom, staroveké knihy previazané šnúrkou, ktorá sa už dávno rozpadla. Medzi nimi boli aj zlomky všetkých trinástich kapitol _Umenia vojny_ a ďalší, dovtedy stratený spis o vojenstve od Sun Pina (Sun Bin), Sun-c'ovho potomka (obrázok~@fig:dosticky). Text je teda starší ako dvadsaťjeden storočí a v podstatných veciach sa zhoduje s tým, ktorý sa odpisoval ďalej.
]

#figure(
  placement: auto,
  image("../obrazky/ch01/01-05-bambusove-dosticky.jpg", width: 70%),
  caption: [Bambusové doštičky s textom _Umenia vojny_ z hrobu v Jin-čchüe-šane, 2. storočie pred~n.~l. Foto: AlexHe34, CC~BY-SA~3.0],
) <fig:dosticky>

#mytus[
  Sun-c' vraj sedel v 6. storočí pred~n.~l. nad zväzkom bambusových doštičiek a od prvej po poslednú vetu napísal _Umenie vojny_ sám. Text však opisuje vojny s obrovskými armádami a mnohoročným obliehaním, aké Čína poznala až v nasledujúcich storočiach, v takzvanom období bojujúcich štátov. Väčšina bádateľov si preto myslí, že kniha dostala dnešnú podobu v 5. alebo 4. storočí pred~n.~l. a že do nej prispeli viacerí. Sun-c' je skôr menom školy ako podpisom jedného autora.
]

== Kautilja: štát, ktorý počúva

Okolo roku 321 pred~n.~l. sa v Indii zmocnil vlády mladý Čandragupta Maurja a založil ríšu so sídlom v Pátaliputre, dnešnej Patne, ktorá sa neskôr rozprestierala od dnešného Afganistanu po Bengálsko. Podľa tradície stál za jeho úspechom radca menom Kautilja, nazývaný aj Čánakja, a jemu sa pripisuje _Arthašástra_, „náuka o prospechu“, rozsiahla príručka vládnutia. Tá bola stáročia zabudnutá, kým ju v roku 1905 nenašiel v rukopise knihovník v Majsúre na juhu Indie. Nakoľko je dielom jedného človeka, na to majú bádatelia rôzne názory. Text v dnešnej podobe je zrejme o niekoľko storočí mladší ako Čandragupta, no opisuje svet, v ktorom vládnu králi s hlavnými mestami, pokladnicami a desiatkami úradov. A v tom svete sú vyzvedači všade.

Kým Sun-c' hovorí o vyzvedačoch vo vojne, Arthašástra hovorí predovšetkým o vyzvedačoch v mieri a vo vlastnej krajine. Kráľ podľa nej potrebuje vedieť, čo robia jeho ministri, kňazi, vojvodcovia, dedič trónu, vrátnici, správca harému, výberca daní aj veliteľ mestskej stráže. A pre každého z nich má mať niekoho, kto sa pozerá. Kniha rozlišuje deväť druhov vyzvedačov (obrázok~@fig:kautilja). Piati z nich sú usadení ľudia, ktorí vedú dôveryhodný život a pod jeho rúškom zbierajú správy, napríklad zbankrotovaný kupec, ktorému štát pomôže znova začať, alebo falošný svätec. Štyria ďalší sú putujúci a pohybujú sa tesne pri ľuďoch, ktorých sledujú, od odvážlivcov, ktorí pri dvore nosia kráľovský dáždnik či sandále, až po „travičov“ prezlečených za kuchárov, holičov a sluhov.

#figure(
  schema-kautilja,
  caption: [Sieť vyzvedačov podľa prvej knihy Arthašástry. Usadení vyzvedači majú dôveryhodné zamestnanie, putujúci sa pohybujú blízko ľudí, ktorých sledujú. Vlastná schéma],
) <fig:kautilja>

Niektoré z týchto rolí sú vymyslené s takou rafinovanosťou, že by sa nimi nemusel hanbiť ani dnešný scenárista. Falošný askéta sa podľa Arthašástry usadí na okraji mesta so zástupom oholených či zarastených učeníkov a predstiera, že sa živí len hrsťou trávy raz za mesiac, hoci tajne jedáva, čo má rád. Vyzvedači prezlečení za obchodníkov ho uctievajú ako svätca a jeho učeníci rozhlasujú, že má nadprirodzené schopnosti. Keď k nemu prídu ľudia vypočuť si svoju budúcnosť, veští im z dlane, no v skutočnosti hovorí to, čo mu vopred posunkami prezradili učeníci, ktorí si o návštevníkoch všetko zistili. Predpovie im malé zisky, požiar, zlodejov, odmenu od kráľa alebo zmenu na ministerstve, a keďže kráľov minister potom naozaj koná tak, aby sa veštba splnila, sláva veštca rastie a ľudia mu prezrádzajú čoraz viac. Veštiareň sa tak stáva najlepšou kanceláriou tajnej služby v celom meste.

Rovnako premyslený je výber ľudí na sledovanie súkromného života ministrov. Arthašástra radí využívať tých, ktorých si nikto nevšíma: kuchárov, holičov, sluhov, ktorí ministrovi pripravujú kúpeľ či posteľ, ale aj „hrbáčov, trpaslíkov, hluchých, nemých a slabomyseľných“, ako ich kniha bez okolkov vymenúva, a k tomu hercov, tanečníkov, spevákov a muzikantov. Ľudia, pred ktorými sa nikto neovláda, pretože ich nikto nepokladá za dôležitých, vidia všetko. O dvetisíc rokov neskôr sa tajné služby budú rovnako zaujímať o čašníkov, upratovačky a šoférov veľvyslanectiev.

Najprekvapivejšie sú však pravidlá, ktoré majú sieť chrániť a ktoré majú overovať, či správy nie sú len klebety.

#z-pramena[Arthašástra I, 12, vlastný preklad, porovnaj @shamasastry1915][
  Ani ústavy vyzvedačov, ani putujúci vyzvedači sa nesmú navzájom poznať. (…) Keď sa správa získaná z troch rôznych zdrojov zhoduje, treba ju pokladať za spoľahlivú. Ak sa tri zdroje často rozchádzajú, vyzvedačov treba potajomky potrestať alebo prepustiť.
]

V týchto dvoch vetách sú dve zásady, na ktorých stoja tajné služby dodnes. Prvá hovorí, že kto nepozná ostatných, nemôže ich ani prezradiť, keď ho chytia. Moderné služby to nazývajú oddelením alebo kompartmentalizáciou a ešte sa k nemu vrátime pri Cambridgeskej päťke aj pri teroristických bunkách.#do-slovnika("oddelenie (kompartmentalizácia)")[zásada, podľa ktorej každý člen siete vie len to, čo nevyhnutne potrebuje, a nepozná ostatných; kto nič nevie, nemôže nič prezradiť.] Druhá hovorí, že jedinému zdroju sa nedá veriť, nech je akokoľvek presvedčivý, pretože aj on sa môže mýliť, klamať alebo byť nepriateľovým obráteným vyzvedačom. Ramesses pri Kadéši vlastne viac zhodných správ mal: beduíni hovorili presne to, čo jeho miestodržitelia. Lenže zhoda ešte nie je overenie. Ak všetci opakujú tú istú povesť, tri hlasy sú len jedna ozvena, a preto Kautilja trvá na tom, aby sa vyzvedači navzájom nepoznali. Arthašástra dokonca opisuje, ako sa správy dostávajú zo sledovaných domov von: vrátnici, prezlečení „rodičia“, remeselníčky, speváci či nevestky ich vynesú ukryté v hudobných nástrojoch, zašifrované tajným písmom, ktoré kniha nazýva _gúdhalekhja_, alebo vo forme dohodnutých znamení. O tom, ako sa také písmo dá vymyslieť a ako sa dá prelomiť, bude nasledujúca kapitola.

Kráľ v Arthašástre neverí ani vlastným ministrom a dáva ich preto skúšať. Vyzvedači, ktorí predstierajú, že sú ich priatelia, im postupne ponúknu štyri druhy pokušenia. Najprv náboženské: vraj je kráľ bezbožný a bolo by spravodlivé dosadiť na trón niekoho iného. Potom peňažné, potom ľúbostné a napokon strach, keď im naznačia, že ich kráľ chce zničiť a jediná záchrana je pripojiť sa k sprisahaniu. Kto odolá všetkým štyrom, môže sa stať prvým ministrom. Kto obstojí v peňažnej skúške, môže spravovať dane a pokladnicu. Kto neobstojí čo i len v jednej, pôjde pracovať do baní, lesov a dielní, kde nemôže narobiť škodu. Kautilja pritom pridáva zaujímavú výhradu: kráľ nesmie ako návnadu na skúšku vernosti použiť seba ani svoju kráľovnú, pretože by tým mohol skaziť aj čestného človeka, „tak ako jed pokazí čistú vodu“. Aj staroveký autor, ktorý tak ochotne radí klamať, tušil, že aj skúška vernosti môže vernosť naštrbiť.

Indickí králi neboli jediní, kto chcel vidieť do všetkých kútov svojej ríše. Grécky spisovateľ Xenofón v 4. storočí pred~n.~l. opisuje vo svojom poučnom rozprávaní o výchove ideálneho panovníka, ako perzský kráľ Kýros získal „kráľove oči“ a „kráľove uši“. Nebola to vraj nijaká tajná organizácia, len odmena: kto kráľovi doniesol užitočnú správu, dostal dar a poctu, a tak sa mnohí ľudia začali sami od seba rozhliadať a načúvať, čo by mohli kráľovi oznámiť @xenofon1914. Výsledok bol podľa Xenofónta taký, že si nikto nedovolil povedať o kráľovi zlé slovo, pretože nevedel, či ho práve nepočúvajú kráľove uši. Takú atmosféru budú o dvetisícpäťsto rokov neskôr dobre poznať aj obyvatelia komunistického Československa.

#vedeli-ste[
  Perzská ríša mala aj najrýchlejšiu poštu staroveku. Po kráľovskej ceste sa správy niesli štafetou jazdcov, ktorí si ich odovzdávali na staniciach vzdialených deň jazdy. Grécky dejepisec Herodotos o nich napísal, že ich nezastaví ani sneh, ani dážď, ani horúčava, ani tma noci. Táto veta je dnes vytesaná na priečelí veľkej poštovej budovy v New Yorku a pokladá sa za neoficiálne heslo americkej pošty.
]

== Rím: prieskumníci, prestrojenci a tajná polícia

Rimania dlho nemali nič, čo by sa dalo nazvať tajnou službou. Republika sa spoliehala na jazdecké hliadky, ktoré v poli zisťovali, kde je nepriateľ, na správy od spojencov a obchodníkov a na vyslancov, ktorí sa pri rokovaniach pozorne rozhliadali. Napriek tomu z rímskych dejín poznáme jednu z najdôvtipnejších spravodajských operácií staroveku. Odohrala sa na jar roku 203 pred~n.~l. v severnej Afrike, kam Publius Cornelius Scipio, neskôr nazývaný Africanus, rok predtým prepravil vojsko a vylodil sa neďaleko Kartága. Proti nemu stáli dve armády, kartáginská pod velením Hasdrubala a numídska pod velením kráľa Syfaxa, a utáborili sa neďaleko mesta Utika na zimu.

Scipio najprv začal so Syfaxom rokovať o mieri. Rokovania sa ťahali celé týždne a Scipio ich, ako píše rímsky dejepisec Livius, zámerne naťahoval, aby mali jeho ľudia dôvod chodiť do nepriateľského tábora @livius1949. S každým poselstvom posielal aj skupinu sluhov. V skutočnosti to boli skúsení centurióni, vyberaní pre statočnosť a rozvahu, ktorí sa prezliekli do otrockého odevu. Kým vyslanci rokovali, „sluhovia“ sa túlali po tábore a zisťovali, kde sú vchody a východy, ako je tábor rozložený, aká vzdialenosť delí Kartágincov od Numíďanov, kde stoja stráže a kedy sa striedajú. Zakaždým chodili iní, aby tábor poznalo čo najviac ľudí. Rímsky spisovateľ Frontinus k tomu pridal príhodu, ktorá ukazuje, ako málo stačilo na prezradenie. Jeden z centuriónov, Lucius Statorius, bol v tábore už toľkokrát, že ho niektorí Numíďania začali spoznávať. Veliteľ poselstva Gaius Laelius ho preto pred ich očami zbil palicou ako neposlušného otroka. Nijaký rímsky dôstojník by predsa nedovolil, aby s ním zaobchádzali ako s otrokom, a tak podozrenie zmizlo @frontinus1925.

#figure(
  placement: auto,
  image("../obrazky/ch01/01-12-scipio-ai.jpg", width: 100%),
  caption: [Ako to opisujú antickí autori: rímske poselstvo prechádza numídskym táborom pri Utike. Muži v jednoduchých tunikách vľavo nie sú otroci, ale prezlečení centurióni, ktorí si zapamätávajú vchody, stráže a trstinové chatrče. Ilustrácia vytvorená umelou inteligenciou],
) <fig:scipio-ai>

Najdôležitejší poznatok, ktorý centurióni priniesli, sa týkal stavebného materiálu. Kartáginci si postavili zimné prístrešky z dreva, ktoré narýchlo pozbierali po okolí, a Numíďania z trstiny a rohoží, mnohí z nich dokonca mimo valu a bez akéhokoľvek poriadku (obrázok~@fig:scipio-ai). Keď mal Scipio všetko, čo potreboval, rokovania formálne ukončil. Livius to zdôrazňuje zámerne: už starovekí autori cítili, že prepadnúť nepriateľa uprostred prímeria by bolo na hrane cti. V noci jeho vojsko podpálilo numídsky tábor, a keď Kartáginci vybehli zo svojho tábora na pomoc v domnení, že ide o nešťastnú náhodu, Rimania podpálili aj ten. Podľa Livia v plameňoch a pri útoku zahynulo okolo štyridsaťtisíc mužov. To číslo je zrejme prehnané, ako to už v rímskych správach o víťazstvách býva, no z oboch armád zostali po tej noci len zvyšky. Rokovania o mieri, prezlečení dôstojníci, palica na chrbte jedného z nich a trstina, ktorá horí: na úspech nebolo treba nič zložitejšie.

O dve storočia neskôr dostal rímsky vojvodca varovanie, ktoré by mu bolo zachránilo život, keby mu uveril. Publius Quinctilius Varus, miestodržiteľ v Germánii, mal medzi svojimi dôverníkmi mladého germánskeho šľachtica Arminia z kmeňa Cheruskov. Arminius slúžil v rímskom vojsku, mal rímske občianstvo a dokonca hodnosť jazdca. V skutočnosti však chystal vzburu. Iný germánsky náčelník, Segestes, Varovi sprisahanie prezradil, a podľa Tacita dokonca opakovane a naposledy na hostine v predvečer pochodu, keď Varovi radil, aby dal do okov jeho samého, Arminia aj ostatných náčelníkov, kým sa veci nevyjasnia. Rímsky dejepisec Velleius Paterculus, ktorý v Germánii sám slúžil, napísal, že Varus „odmietol uveriť a priateľstvo Germánov k sebe meral vlastnou zásluhou“ @velleius1924. V septembri roku 9 n.~l. viedol Arminius tri rímske légie do lesov a močiarov, kde na ne čakali Germáni. Légie zahynuli takmer do posledného muža a Varus si vzal život. Cisár Augustus vraj ešte mesiace potom búchal hlavou o dvere a volal: „Quinctilius Varus, vráť mi légie!“ @suetonius1914. Pre Rimanov bol Arminius zradca. Tacitus ho však o storočie neskôr nazval „nepochybne osloboditeľom Germánie“ @tacitus1931 a Nemci 19. storočia mu ako Hermannovi postavili obrovský pomník. Či je dvojitý hráč zradca, alebo hrdina, závisí od toho, kto rozpráva.

#figure(
  placement: auto,
  image("../obrazky/ch01/01-08-kalkriese-maska.jpg", width: 38%),
  caption: [Železná maska z jazdeckej prilby, ktorá sa našla v Kalkriese na mieste bitky v Teutoburskom lese. Múzeum a park Kalkriese. Foto: Marco Prins, voľné dielo (CC0)],
) <fig:kalkriese>

Teutoburský les je zrkadlovým obrazom Kadéša. Ramesses uveril nepravde, pretože potvrdzovala to, čo chcel počuť. Varus neuveril pravde, pretože jej uveriť nechcel: Arminius bol jeho priateľ, rímsky jazdec a človek, ktorého si sám vybral, a priznať si, že ho zradí, by znamenalo priznať si vlastný omyl. Ani jednému z nich nechýbali správy. Chýbala im ochota pochybovať o sebe. Ako uvidíme, tá istá slabosť postihne o dvetisíc rokov neskôr Stalina, ktorý dostal desiatky varovaní pred nemeckým útokom, aj britských spravodajcov, ktorí roky nechceli pripustiť, že ich kolega Kim Philby je sovietsky agent.

Rímske cisárstvo si napokon stálu službu predsa len vytvorilo, a to zo zvláštneho materiálu. Frumentarii boli pôvodne vojaci, ktorí mali na starosti zásobovanie légií obilím. Keďže neustále cestovali medzi provinciami a Rímom, začali slúžiť aj ako kuriéri, a kto nosí listy, ten vie, čo sa v nich píše. V 2. storočí n.~l. sa z nich stala cisárova tajná polícia. Neskorý a nie vždy spoľahlivý životopis cisára Hadriána rozpráva, že Hadrián bol zvedavý nielen na to, čo sa deje v jeho dome, ale aj u priateľov, a cez frumentariov zisťoval všetky ich tajnosti. Jednému z priateľov raz manželka napísala, že sa mu k nej nechce vrátiť, lebo ho držia kúpele a zábavy. Keď ten priateľ potom žiadal cisára o dovolenku, Hadrián mu vyčítal práve kúpele a zábavy. „Aj tebe moja žena písala to, čo mne?“ spýtal sa zarazený priateľ @magie1921.

Frumentarii si medzi ľuďmi získali takú povesť, že ich cisár Dioklecián koncom 3. storočia zrušil. Historik Aurelius Victor o nich napísal, že mali zisťovať a hlásiť nepokoje v provinciách, no namiesto toho si vymýšľali obvinenia, šírili strach a drancovali najmä tých najvzdialenejších. Hneď však dodal vetu, ktorá by sa hodila ako motto celej knihy: frumentariom sú vraj „teraz veľmi podobní“ _agentes in rebus_, ktorí ich nahradili @victor1994. Nová služba dostala nové meno a nového nadriadeného na cisárskom dvore, no robila to isté. Tajná polícia sa dá zrušiť, ale potreba vládcu vedieť, čo si myslia jeho poddaní, nezmizne nikdy.

#na-cestach[
  Bitku pri Kadéši si možno pozrieť na mieste, kde ju dal Ramesses vytesať: vo veľkom chráme v Abú Simbel na juhu Egypta, v prvej sieni na severnej stene, a na pylónoch Ramessea a chrámu v Luxore v Tébach. V Kalkriese pri Osnabrücku v Nemecku, kde britský dôstojník Tony Clunn v roku 1987 s detektorom kovov našiel prvé rímske mince a kde archeológovia odvtedy odkrývajú bojisko Varových légií, stojí múzeum s parkom (obrázok~@fig:kalkriese). Vidno v ňom aj zrekonštruovaný germánsky val, za ktorým útočníci čakali na Rimanov.
]

== Čo vedeli už starovekí

Od Kadéša po Diokleciána uplynulo pätnásť storočí a vyzvedači v tých časoch nemali nijaké prístroje. Nemali ploštice, fotoaparáty ani rádiá, mali len oči, uši, pamäť, prestrojenie a odvahu. A predsa už vtedy narazili na všetky otázky, ktorými sa tajné služby trápia dodnes. Prvou je, odkiaľ sa správy berú. Sun-c' na ňu odpovedal tak, že dnes by mu prisvedčil každý náčelník rozviedky: od ľudí. Technika neskôr pridá k ľudským zdrojom satelity a odpočúvanie, ale človeka, ktorý sedí pri stole s nepriateľom, nenahradí ani jedno.

Druhou otázkou je, ako rozoznať pravdu od klamu. Protivník nie je pasívny, sám vyzvedá a sám podstrkuje nepravdy, a preto každá správa môže byť nástrahou. Chetiti to vedeli pri Kadéši, Sun-c' z toho urobil systém s obrátenými a obetovanými vyzvedačmi a Kautilja odpovedal pravidlom troch nezávislých zdrojov. Treťou otázkou, a možno najťažšou, je vyhodnotenie. Všetky tri veľké zlyhania tejto kapitoly mali v skutočnosti dosť informácií. Ramesses uveril nepravde, pretože do nej vložil svoje želanie, desať Mojžišových vyzvedačov si z pravdivých faktov vyvodilo strach a Varus neuveril pravde, pretože by sa musel priznať k omylu. Ani najlepší vyzvedač nepomôže vládcovi, ktorý počuje len to, čo chce.

Štvrtou otázkou je dôvera. Vyzvedač je človek, ktorého remeslom je klamať, a ten, kto ho posiela, mu musí veriť. Sun-c' preto radil vyzvedačov štedro platiť a zároveň trestať smrťou za prezradenie, Kautilja ich delil tak, aby o sebe nevedeli, a skúšal aj vlastných ministrov. A napokon piata otázka, ktorá v tejto kapitole zaznela len potichu, no v knihe bude znieť čoraz hlasnejšie: proti komu sa oči a uši obrátia. Perzské „kráľove oči“, Kautiljovi traviči v kuchyniach ministrov aj Hadriánovi frumentarii sa nedívali na nepriateľa za hranicou, ale na vlastných ľudí. Hranica medzi spravodajskou službou, ktorá chráni štát, a tajnou políciou, ktorá chráni vládcu pred poddanými, bola tenká už v staroveku.

Zostáva ešte jedna vec, ktorú starovekí riešili rovnako naliehavo. Správa, ktorú vyzvedač zistí, má cenu len vtedy, ak sa dostane domov. Musí prejsť cez hranice, cez stráže a cez ruky poslov, z ktorých každý ju môže prečítať, predať alebo stratiť. Kautilja spomína tajné písmo len jedným slovom. V nasledujúcej kapitole sa pozrieme, ako ľudia prišli na to, že správu možno ukryť alebo zašifrovať, a ako iní ľudia prišli na to, ako ju prečítať aj tak.

#na-zamyslenie[
  Kautilja radí skúšať vernosť ministrov tak, že im vyzvedači ponúknu peniaze, lásku alebo účasť na sprisahaní, a podľa toho, ako obstoja, im zverí úrad. Podobné skúšky vernosti používajú dodnes niektoré polície a tajné služby. Je správne pokúšať čestného človeka, aby sa ukázalo, či je čestný? A čo ak ho skúška, ako sa obával aj sám Kautilja, pokazí?
]

#zhrnutie[
  - Pri *Kadéši* v roku 1274 pred~n.~l. oklamali faraóna Ramessa~II. dvaja beduíni, ktorých chetitský kráľ poslal ako falošných prebehlíkov. Egyptský výsluch dvoch zajatých chetitských vyzvedačov je najstarší zobrazený výsluch, aký poznáme.
  - *Biblické príbehy* o Mojžišových a Jozuových vyzvedačoch nie sú hlásenia, ale ukazujú, ako ľudia rozumeli remeslu: zadanie, nenápadný úkryt, pomocník v meste, dohodnuté znamenie a cena správy o nálade nepriateľa.
  - *Sun-c'* v 13. kapitole _Umenia vojny_ napísal, že predvídanie sa nedá získať od duchov, len od ľudí. Rozlíšil päť druhov vyzvedačov a za najcennejšieho pokladal obráteného, teda dvojitého agenta.
  - *Arthašástra* opisuje sieť deviatich druhov vyzvedačov v Indii, pravidlo, že sa vyzvedači nesmú navzájom poznať, overovanie správ tromi nezávislými zdrojmi a skúšky vernosti ministrov.
  - *Rimania* využívali prestrojených dôstojníkov (Scipio pri Utike, 203 pred~n.~l.), no aj prehliadali varovania (Varus v Teutoburskom lese, 9 n.~l.). Z frumentariov, pôvodne zásobovačov, sa stala cisárova tajná polícia.
]
