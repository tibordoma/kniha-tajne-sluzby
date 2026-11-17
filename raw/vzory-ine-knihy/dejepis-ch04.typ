#import "@preview/bookly:5.1.1": *
#import "../styl.typ": *

// ---------------------------------------------------------------------
// Schéma: štyri vznešené pravdy ako lekárska diagnóza (kreslená v Typste)
// ---------------------------------------------------------------------
#let schema-pravdy = context {
  let p = states.colors.get().primary
  let karta(cislo, nazov, lekar, text-karty) = block(
    width: 100%,
    height: 3.3cm,
    fill: p.lighten(90%),
    stroke: (top: 2pt + p),
    radius: (bottom: 3pt),
    inset: (x: 6pt, y: 7pt),
    {
      set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
      align(center, text(weight: "bold", size: 0.85em, fill: p.darken(30%))[#cislo. #nazov])
      v(-0.2em)
      align(center, text(size: 0.7em, style: "italic", fill: p.darken(10%), lekar))
      v(0.1em)
      set text(size: 0.72em)
      text-karty
    },
  )
  let sipka = align(horizon + center, text(fill: p, size: 1.1em)[→])
  grid(
    columns: (1fr, 0.8em, 1fr, 0.8em, 1fr, 0.8em, 1fr),
    column-gutter: 3pt,
    karta("1", "Utrpenie", "diagnóza", [Život je poznačený nespokojnosťou: zrodenie, starnutie, choroba a smrť, strata toho, čo milujeme.]),
    sipka,
    karta("2", "Príčina", "príčina choroby", [Utrpenie spôsobuje túžba, „smäd“ a lipnutie na veciach, ľuďoch aj na sebe samom.]),
    sipka,
    karta("3", "Zánik", "prognóza", [Keď túžba vyhasne, vyhasne aj utrpenie. Tento stav sa nazýva nirvána.]),
    sipka,
    karta("4", "Cesta", "liečba", [K zániku utrpenia vedie osemdielna cesta, stredná cesta medzi rozkošou a odriekaním.]),
  )
  v(0.5em)
  let skupina(nazov, polozky) = block(
    width: 100%,
    fill: p.lighten(94%),
    radius: 3pt,
    inset: (x: 6pt, y: 6pt),
    {
      set par(justify: false, first-line-indent: 0pt, leading: 0.45em)
      align(center, text(weight: "bold", size: 0.78em, fill: p.darken(30%), nazov))
      v(-0.1em)
      align(center, text(size: 0.72em, polozky))
    },
  )
  grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 6pt,
    skupina("Múdrosť", [správny pohľad \ správne zmýšľanie]),
    skupina("Mravnosť", [správna reč \ správne konanie \ správne živobytie]),
    skupina("Sústredenie", [správne úsilie \ správna všímavosť \ správne sústredenie]),
  )
}

= Staroveká India: od miest na Inde po Ašoku

#uvodna-scena[
  V ôsmom roku vlády cisára Ašoku, okolo roku 261 pred~n.~l., vtiahli jeho vojská do Kalingy, bohatej krajiny na pobreží Bengálskeho zálivu, ktorá ako jedna z posledných v Indii odolávala moci jeho rodu. Vojna sa skončila víťazstvom. O jej priebehu nevieme takmer nič, okrem toho, čo dal neskôr vytesať do skál sám víťaz: stopäťdesiattisíc ľudí odvliekli, stotisíc zabili a mnohokrát viac ich zomrelo. Potom však v nápise nasleduje niečo, čo v oslavných textoch dobyvateľov nenájdeme nikde inde. „Milovaný bohmi pociťuje hlbokú ľútosť nad tým, že dobyl Kalingu,“ hovorí kráľ o sebe. „Bolí ho zabíjanie, umieranie a odvliekanie ľudí, ktoré sprevádza dobytie nepodrobenej krajiny.“ Spomína aj tých, ktorí vojnu prežili, no prišli o príbuzných a priateľov, a dodáva, že aj keby bola obetí len stotina či tisícina, stále by ho to bolelo.

  Nápis dal Ašoka vytesať na skaly na mnohých miestach svojej ríše. V samotnej Kalinge ho však nenájdeme. Na skalách v Dhauli a Džaugade ho nahrádzajú iné texty, v ktorých cisár prikazuje svojim úradníkom, aby s obyvateľmi dobytej krajiny zaobchádzali spravodlivo a trpezlivo. Ľútosť nad vojnou si mohli prečítať všade, len nie tam, kde žili pozostalí.
]

Ašoka patrí k najzvláštnejším panovníkom dejín. Na vrchole moci sa zriekol dobyvateľských vojen, prijal budhizmus a pokúsil sa vládnuť podľa zásad, ktoré nazýval _dhamma_ -- spravodlivosť, súcit a úcta ku všetkému živému. Jeho ríša však stála na civilizácii, ktorá bola v jeho čase už stará takmer dve a pol tisícročia. Na indickom subkontinente, ohraničenom na severe Himalájami a na juhu oceánom, vyrástli mestá rovnako staré ako tie v Mezopotámii, zrodili sa náboženstvá, ku ktorým sa dnes hlási takmer dve miliardy ľudí, a vznikla matematika, bez ktorej by sme dnes nevedeli zapísať ani bežné číslo. V tejto kapitole prejdeme dejinami Indie od prvých miest až po zlatý vek Guptovcov.

#mapa(
  image("../obrazky/ch04/04-01-mapa-indus.svg", width: 100%),
  [Civilizácia na Inde v čase najväčšieho rozkvetu. Na východe sú vyznačené aj rieky Ganga a Jamuna, ku ktorým sa neskôr presunulo ťažisko indických dejín],
) <map:indus>

#minitoc

== Civilizácia na Inde: mestá bez palácov

V 50. rokoch 19. storočia stavali britskí inžinieri železnicu z Lahauru do Multánu v dnešnom Pakistane. Kameň na podklad koľají v rovinách Pandžábu chýbal, a tak robotníci rozoberali staré tehlové pahorky pri dedine Harappa. Pálené tehly, pevné a krásne pravidelné, odvážali na vozoch. Že ide o mesto staré ako egyptské pyramídy, si nikto nevšimol. Pozornosť bádateľov upútali až drobné kamenné pečate s obrázkami zvierat a neznámymi znakmi, ktoré sa v Harappe občas našli. V roku 1922 začal indický archeológ Rakhaldas Banerji kopať pod budhistickou stúpou na pahorku Mohendžodaro, „pahorku mŕtvych“, pri dolnom toku Indu, a narazil na rovnaké pečate. O dva roky neskôr oznámil riaditeľ Archeologickej služby Indie John Marshall v londýnskom týždenníku svetu, že v Indii objavili dovtedy neznámu civilizáciu.

Dnes vieme, že to bola civilizácia s najväčším územím zo všetkých civilizácií doby bronzovej (mapa~@map:indus). Jej sídla sa našli od hôr Afganistanu po pobrežie Gudžarátu a od Arabského mora až za dnešné Dillí, na ploche väčšej ako Egypt a Mezopotámia dohromady. Archeológovia poznajú vyše tisíc jej osád, od dedín po veľké mestá. Rozkvet dosiahla približne v rokoch 2600 až 1900 pred~n.~l., no jej korene siahajú hlboko do minulosti: v Mehrgarhu na úpätí iránskej vysočiny pestovali ľudia jačmeň a chovali dobytok už okolo roku 7000 pred~n.~l. Historici ju podľa prvého náleziska nazývajú harappskou civilizáciou alebo jednoducho civilizáciou na Inde. Ako ju nazývali jej obyvatelia, nevieme.

Najväčšie mestá, Mohendžodaro a Harappa, mali podľa odhadov okolo tridsať až štyridsaťtisíc obyvateľov. Na prvý pohľad zaujmú poriadkom. Hlavné ulice sú rovné a pretínajú sa približne v pravom uhle, domy sú postavené z pálených tehál, ktorých rozmery majú v celej oblasti rovnaký pomer 1 : 2 : 4. Väčšina domov mala vlastnú kúpeľňu a mnohé aj záchod, z ktorého odtekala voda do zakrytých kanálov popod ulice. V Mohendžodare je studní asi sedemsto (obrázok~@fig:ulica). Starostlivosť o vodu a čistotu v takom rozsahu nenájdeme v žiadnom inom meste vtedajšieho sveta a v Európe až o tisícročia neskôr. Na vyvýšenej časti Mohendžodara, ktorú archeológovia nazývajú citadelou, stojí najznámejšia stavba civilizácie, takzvaný Veľký kúpeľ: nádrž dlhá dvanásť a široká sedem metrov, utesnená vrstvou asfaltu, ku ktorej z dvoch strán vedú schody (obrázok~@fig:kupel). Zrejme slúžila na obradné umývanie, čo by bola stopa, ktorá vedie až k dnešnému hinduizmu s jeho dôrazom na očistu vodou.

#figure(
  image("../obrazky/ch04/04-06-mohendzodaro-ulica.jpg", width: 100%),
  caption: [Ilustračná rekonštrukcia ulice v Mohendžodare okolo roku 2300 pred~n.~l. so zakrytým odtokovým kanálom a domami z pálených tehál (vytvorené pomocou AI)],
) <fig:ulica>

#figure(
  image("../obrazky/ch04/04-02-velky-kupel.jpg", width: 85%),
  caption: [Veľký kúpeľ na citadele v Mohendžodare (asi 2500 pred~n.~l.). V pozadí stojí budhistická stúpa, postavená na troskách mesta o vyše dve tisícročia neskôr. Foto: Saqib Qayyum, CC~BY-SA~3.0],
) <fig:kupel>

Rovnako nápadné je však to, čo v mestách na Inde chýba. Archeológovia v nich nenašli nič, čo by sa podobalo na kráľovský palác, okázalý chrám alebo bohatú hrobku vládcu. Nie sú tu sochy panovníkov, nápisy oslavujúce víťazstvá ani výjavy bitiek a zbraní sa našlo prekvapivo málo. Domy sa líšia veľkosťou, ale nie natoľko, aby prezrádzali priepastné rozdiely medzi bohatými a chudobnými. Kto teda mestá riadil, kto rozhodoval o stavbe kanalizácie a kto dohliadal na to, aby tehly a závažia mali v celej obrovskej krajine rovnaké rozmery? Mohla to byť rada kupcov či kňazov alebo viacero miestnych vládcov. Odpoveď nepoznáme. Najznámejšia soška z Mohendžodara, bradatý muž v plášti zdobenom trojlístkami, sa síce nazýva „kňaz-kráľ“, ale toto meno jej dali archeológovia, nie jej tvorcovia (obrázok~@fig:sosky).

#obrazky-vedla(
  figure(image("../obrazky/ch04/04-03-knaz-kral.jpg", height: 6.5cm), caption: []),
  figure(image("../obrazky/ch04/04-04-tanecnica.jpg", height: 6.5cm), caption: []),
  columns: (1fr, 1fr),
  caption: [Dve najznámejšie diela umenia civilizácie na Inde (asi 2500 -- 2000 pred~n.~l.): (a) kamenný „kňaz-kráľ“ z Mohendžodara, vysoký necelých osemnásť centimetrov, a (b) bronzová „tanečnica“, ktorá meria len asi desať centimetrov. Národné múzeum v Karáčí a Národné múzeum v Dillí. Foto: (a) Mamoon Mengal, CC~BY-SA~1.0, (b) Gary Todd (CC0)],
  label: <fig:sosky>,
)

Obyvatelia miest na Inde pestovali pšenicu, jačmeň a strukoviny, chovali zebu, teda dobytok s hrbom, a ako jedni z prvých na svete pestovali bavlnu a tkali z nej látky. Remeselníci vyrábali korálky z karneolu, ktoré vŕtali takými jemnými vrtákmi, že ich postup dodnes obdivujú odborníci, a tovar vážili pomocou závaží z presne opracovaných kociek kameňa. Sústava závaží platila v celej krajine a jej hodnoty sa zdvojnásobovali: 1, 2, 4, 8, 16, 32, 64. Obchodníci sa plavili po Arabskom mori do Maganu a Dilmunu a ďalej až do Mezopotámie, kde krajinu na Inde poznali pod menom Meluhha. Karneolové korálky z Indu ležali aj v kráľovských hroboch v Ure a medzi akkadskými pečaťami sa zachovala pečať muža menom Šu-ilišu, ktorý bol „tlmočníkom jazyka Meluhhy“. Kupci z Indu teda prichádzali do Mezopotámie tak pravidelne, že tam niekto žil z prekladania ich reči.

#figure(
  image("../obrazky/ch04/04-05-pecat.jpg", width: 70%),
  caption: [Pečať zo steatitu (vpravo) so zvieraťom, ktoré sa zvyčajne nazýva „jednorožec“, a s nápisom v písme civilizácie na Inde, vedľa nej jej zväčšený odtlačok. Samotná pečať meria len asi tri centimetre. Indické múzeum, Kalkata. Foto: Royroydeb, CC~BY-SA~4.0],
) <fig:pecat>

Najväčšou záhadou civilizácie na Inde je jej písmo. Poznáme ho z vyše štyroch tisícok krátkych nápisov, väčšinou na štvorcových pečatiach, ktoré obchodníci zrejme používali na označovanie tovaru (obrázok~@fig:pecat). Rozlíšiť sa v nich dá asi štyristo rôznych znakov, čo je príliš veľa na abecedu a príliš málo na písmo, v ktorom by každý znak označoval celé slovo. Ide teda pravdepodobne o kombináciu znakov pre slová a slabiky, podobne ako v klinovom písme. Rozlúštiť ho však zatiaľ nikto nedokázal.

#ako-to-vieme[
  Prečo sa písmo z Indu nedarí prečítať, keď sa to podarilo pri hieroglyfoch aj klinovom písme? Chýbajú tri veci, ktoré mali Champollion aj Rawlinson. Neexistuje žiadny dvojjazyčný nápis, ako bola Rozetská doska. Nevieme, akým jazykom obyvatelia miest hovorili -- najčastejšie sa uvažuje o predchodcovi drávidských jazykov, ktorými dnes hovoria najmä na juhu Indie, ale dôkaz chýba. A nápisy sú veľmi krátke, v priemere len päť znakov, takže sa v nich ťažko hľadajú opakujúce sa vzorce. Najdlhší nápis na jednej ploche má len sedemnásť znakov. Najväčší, nájdený v Dholávíre v Gudžaráte, mal desať veľkých znakov a zrejme visel nad mestskou bránou ako vývesný štít. V januári 2025 vypísala vláda indického štátu Tamilnádu odmenu vo výške milióna dolárov tomu, kto písmo presvedčivo rozlúšti.
]

Okolo roku 1900 pred~n.~l. sa mestá začali vyľudňovať. Nezanikli naraz ani v plameňoch. Obyvatelia ich počas niekoľkých storočí postupne opúšťali, prestali udržiavať kanalizáciu, prestali používať pečate aj písmo a presunuli sa do menších dedín na východe a juhu. Príčin bolo zrejme viacero. Slabnúce monzúnové dažde menili podnebie, rieky sa presúvali a jedna z nich, ktorú dnes poznáme ako Ghaggar-Hakra a pozdĺž ktorej ležali desiatky osád, postupne vyschla. S úpadkom Mezopotámie sa navyše prerušil námorný obchod, z ktorého mestá bohatli. Civilizácia na Inde tak nezmizla v katastrofe, ale rozplynula sa v dedinskej Indii, ktorá po nej prišla.

== Védske obdobie: Árjovia, védy a sanskrit

V tom istom čase, keď sa mestá na Inde vyľudňovali, prichádzali do Pandžábu zo severozápadu, cez priesmyky Hindúkušu, skupiny pastierov. Nazývali sami seba _árja_, čo znamená „vznešení“ alebo „ušľachtilí“, chovali dobytok a kone, poznali voz s ľahkými kolesami so špicami a hovorili jazykom, ktorý sa neskôr vyvinul do sanskritu. Ich predkovia pochádzali zo stepí Strednej Ázie, z rovnakého prostredia ako pastieri, ktorí krátko po roku 3000 pred~n.~l. prenikli do Európy. Stará DNA, ktorú genetici v posledných rokoch získali z kostí z Indu aj zo stepí, ukazuje, že pastieri zo stepí prichádzali postupne počas stáročí, a to prevažne muži. Či to bolo pokojné sťahovanie, alebo aj násilná nadvláda, sa z DNA vyčítať nedá. Prišelci sa miešali s pôvodným obyvateľstvom a v dnešnej Indii majú ich genetický podiel prakticky všetky skupiny obyvateľstva, hoci rôzne veľký.

#mytus[
  V polovici 20. storočia sa britský archeológ Mortimer Wheeler domnieval, že harappské mestá zničili Árjovia v krvavej invázii. Ako dôkaz uvádzal kostry, ktoré sa našli nepochované v uliciach Mohendžodara, a verše Rigvédy, v ktorých boh Indra rúca pevnosti nepriateľov. „Indra stojí obžalovaný,“ napísal. Neskoršie výskumy však ukázali, že kostry pochádzajú z rôznych období a nenesú stopy po boji a že mestá upadali postupne, ešte predtým, než do Pandžábu prišli prví pastieri hovoriaci indoárijskými jazykmi. Árjovia teda harappskú civilizáciu nezničili. Prišli do krajiny, kde už nebola.
]

O najstarších dejinách Árjov sa nedozvedáme z archeológie, ale z poézie. Ich kňazi skladali hymny pre bohov a odovzdávali si ich ústne z pokolenia na pokolenie. Najstaršia zbierka, Rigvéda, obsahuje vyše tisíc hymnov a vznikla zrejme medzi rokmi 1500 a 1200 pred~n.~l. Spieva sa v nich o bohoch Indrovi, ktorý vládne búrke a vojne, Agnim, bohovi ohňa, cez ktorého ľudia posielajú bohom obete, a Varunovi, strážcovi vesmírneho poriadku. Slovo _véda_ znamená „poznanie“. Neskôr k Rigvéde pribudli ďalšie tri védy, zbierky obetných nápevov a zaklínadiel. Najpozoruhodnejšie na nich je, ako sa zachovali: vyše dve tisícročia bez písma. Brahmani, kňazi, sa ich učili naspamäť od detstva, každý hymnus viacerými spôsobmi -- slovo za slovom, po dvojiciach slov, odzadu --, takže sa akákoľvek chyba hneď prezradila. Zapísali ich až v stredoveku, a zápisy z rôznych kútov Indie sa napriek tomu takmer v ničom nelíšia. Tradíciu védskeho spevu zapísalo UNESCO v roku 2008 do zoznamu nehmotného kultúrneho dedičstva ľudstva.

#z-pramena[Rigvéda X, 129, hymnus o stvorení, vlastný preklad, porovnaj @doniger1981][
  Vtedy nebolo bytie ani nebytie, \
  nebolo ovzdušia ani neba nad ním. \
  Čo sa hýbalo? Kde? Pod čou ochranou? \
  Bola tam voda, bezodná a hlboká? \
  … \
  Kto naozaj vie? Kto to tu môže povedať, \
  odkiaľ to vzniklo, odkiaľ prišlo toto stvorenie? \
  Bohovia prišli až po stvorení sveta. \
  Kto teda vie, odkiaľ vzniklo? \
  … \
  Ten, kto naň dohliada z najvyššieho neba, \
  ten to azda vie -- a možno ani on nevie.
]

Sanskrit, jazyk véd, prezradil Európanom jedno z najväčších prekvapení novoveku. V roku 1786 upozornil britský sudca v Kalkate William Jones, ktorý sa naučil sanskrit, že tento jazyk sa nápadne podobá na gréčtinu a latinčinu, „viac, než by to mohla spôsobiť náhoda“, a že všetky tri museli vzniknúť zo spoločného predka, ktorý už neexistuje. Tak sa zrodila myšlienka indoeurópskej jazykovej rodiny, do ktorej patrí aj slovenčina. Podobnosť si všimneme aj sami. Sanskritské _dvá_, _trajas_ a _nava_ sú naše dva, tri a nový, _súnu_ je syn, _dama_ dom, _džíva_ živý, _dadáti_ dáva a _agni_ oheň. A samotné slovo _véda_ má rovnaký koreň ako naše sloveso vedieť a slovo veda. Keď teda hovoríme o vede, používame slovo, ktoré by kňazi spred troch tisícročí pri Inde pochopili.

Árjovia spočiatku žili ako polokočovní pastieri. Bohatstvo sa u nich meralo počtom kráv a slovo, ktoré v Rigvéde označuje vojnu, znamenalo pôvodne „túžbu po kravách“. Okolo roku 1000 pred~n.~l. sa začali presúvať na východ, do úrodnej nížiny okolo Gangy a Jamuny, kde ich čakali husté lesy. Tie postupne vypaľovali a klčovali, k čomu im pomohli nové nástroje zo železa. Namiesto pastvín tu vznikali ryžové polia a dediny, z kmeňových náčelníctiev sa stávali kráľovstvá s hlavnými mestami a okolo roku 600 pred~n.~l. ich už bolo na severe Indie šestnásť. Gangská nížina sa stala srdcom Indie a zostala ním dodnes.

V tomto období sa ustálilo aj rozdelenie spoločnosti, ktoré Indiu sprevádza až do súčasnosti. Jeden z neskorších hymnov Rigvédy opisuje, ako bohovia obetovali prvého obrovského človeka a z jeho tela stvorili svet. Z jeho úst vznikli brahmani, kňazi a učenci, z rúk kšatrijovia, bojovníci a vládcovia, zo stehien vaišjovia, roľníci a obchodníci, a z nôh šúdrovia, ktorí mali slúžiť ostatným. Tieto štyri vrstvy sa nazývajú varny. Hymnus tak spoločenský poriadok vyhlásil za súčasť poriadku vesmíru, a preto ho bolo také ťažké spochybniť.

#pojem-box("varna a kasta")[
  _Varna_ (v sanskrite „farba“ alebo „druh“) je jedna zo štyroch veľkých vrstiev védskej spoločnosti: brahmani, kšatrijovia, vaišjovia a šúdrovia. Kasta, ktorú Portugalci nazvali podľa svojho slova _casta_, „rod“, zodpovedá skôr indickému pojmu _džáti_, „zrodenie“. Džáti sú tisíce menších skupín, často spojených s určitým povolaním, v ktorých sa ľudia rodili, uzatvárali manželstvá a ktoré nemohli opustiť. Mimo systému stáli ľudia považovaní za „nečistých“, neskôr nazývaní nedotknuteľní. Indická ústava z roku 1950 nedotknuteľnosť zakázala a diskrimináciu podľa kasty postavila mimo zákon, no v každodennom živote, najmä pri uzatváraní manželstiev, hrá kasta dodnes dôležitú úlohu.
]

Na konci védskeho obdobia, okolo roku 600 pred~n.~l., bola India krajinou bohatých kráľovstiev, rastúcich miest a obchodu. Brahmani mali v spoločnosti výsadné postavenie, pretože len oni poznali obete, ktoré udržiavali svet v chode, a obrady boli čoraz zložitejšie a nákladnejšie. Práve v tomto svete sa však začali objavovať ľudia, ktorí sa pýtali, či je to naozaj všetko -- či pravé poznanie nespočíva niekde inde než v obetiach. Z ich otázok sa zrodili myšlienky, ktoré dodnes formujú život stoviek miliónov ľudí.

== Hinduizmus: dharma, karma a kolobeh životov

Slovo hinduizmus vymysleli cudzinci. Perzskí susedia vyslovovali meno rieky Sindhu, Indus, ako Hindu a podľa neho pomenovali krajinu za ňou aj jej obyvateľov. Európania z toho v 19. storočí vytvorili meno pre náboženstvo, ktoré tam našli. Samotní hinduisti ho často nazývajú _sanátana dharma_, „večný poriadok“. Hinduizmus nemá zakladateľa, jedinú posvätnú knihu ani ústrednú autoritu, ktorá by rozhodovala o tom, čo je správna viera. Je to skôr široký prúd tradícií, ktorý sa formoval tri tisícročia a do ktorého sa vlievali védske hymny, miestne kulty, filozofické školy aj ľudová zbožnosť. Hlási sa k nemu asi miliarda dvesto miliónov ľudí, čo z neho robí tretie najväčšie náboženstvo sveta.

Rozhodujúci obrat nastal na sklonku védskeho obdobia, v textoch nazývaných upanišady, ktoré vznikali približne od 8. do 3. storočia pred~n.~l. Ich autori už neriešili, ako správne vykonať obeť, ale kto je človek a čo je skutočnosť za svetom, ktorý vidíme. Odpoveď, ku ktorej dospeli, vyrozprávali v jednej z nich ako rozhovor otca so synom. Mladý Švétakétu sa vrátil po dvanástich rokoch štúdia domov a bol na svoje vedomosti veľmi hrdý. Otec ho požiadal, aby večer vhodil do vody hrudku soli a ráno mu ju priniesol. Soľ sa samozrejme rozpustila. „Napi sa z povrchu. Aké je to?“ „Slané.“ „Napi sa zo stredu.“ „Slané.“ „Napi sa zo dna.“ „Slané.“ Tak ako soľ, ktorú nevidíš, ale je v celej vode, vysvetlil otec, je v celom svete prítomná jemná podstata všetkého. „To je skutočnosť, to je duša. To si ty, Švétakétu.“ Najhlbšie ja človeka, _átman_, je podľa upanišád totožné s _brahmanom_, neosobnou podstatou celého vesmíru. Kto to skutočne pochopí, nielen rozumom, ale celou bytosťou, je slobodný.

Slobodný od čoho? Od kolobehu, v ktorom sa podľa indických predstáv ocitá každá živá bytosť. Po smrti sa duša znovu rodí v novom tele, človeka, zvieraťa alebo boha, a to, v akom tele sa narodí, určujú jej skutky z predchádzajúcich životov. Kto koná dobro, narodí sa v lepšom postavení, kto zlo, v horšom. Tento zákon nie je trestom ani odmenou, ktorú by udeľoval nejaký boh. Je to prirodzený zákon príčiny a následku, rovnako neosobný ako zákon gravitácie. A keďže aj najšťastnejší život sa končí smrťou a ďalším zrodením, cieľom nie je dobre sa narodiť, ale z kolobehu úplne vystúpiť.

#pojem-box("karma, samsára a mókša")[
  _Samsára_ je nekonečný kolobeh zrodenia, smrti a nového zrodenia, v ktorom sa podľa hinduizmu, budhizmu aj džinizmu ocitá každá živá bytosť. _Karma_ (doslova „čin“) je zákon, podľa ktorého každý skutok prináša svoje následky, či už v tomto, alebo v niektorom z budúcich životov. _Mókša_ je vyslobodenie z kolobehu samsáry, konečný cieľ, ku ktorému podľa hinduizmu vedie poznanie, oddanosť bohu alebo nesebecké konanie. Budhisti tento cieľ nazývajú _nirvánou_.
]

Ľudová zbožnosť sa však nezastavila pri neosobnom brahmane. V nasledujúcich storočiach sa do popredia dostali bohovia, ku ktorým sa dalo modliť a ktorých sochy bolo možné ozdobiť kvetmi a obetovať im ovocie a svetlo. Neskoršia tradícia hovorí o trojici najvyšších bohov: Brahma svet tvorí, Višnu ho udržiava a Šiva ho na konci vekov ničí, aby mohol vzniknúť nový. V skutočnosti sa však hinduisti delia najmä na ctiteľov Višnua, ktorý zostupuje na zem v rôznych podobách, napríklad ako hrdina Ráma alebo pastier Krišna, a ctiteľov Šivu, askétu a tanečníka, ktorý tancom tvorí aj ničí vesmír. Ďalší uctievajú najvyššie božstvo v ženskej podobe ako bohyňu Déví, napríklad ako bojovnú Durgu. Najobľúbenejší je azda Ganéša so sloňou hlavou, ktorý odstraňuje prekážky a ktorého prosia o pomoc na začiatku každého podujatia, od svadby po kúpu auta. Mnohí hinduisti však chápu všetkých bohov ako rôzne tváre jedinej skutočnosti.

Hinduistická tradícia nepozná jedinú cestu k vyslobodeniu, ale hneď niekoľko. Jedni hľadajú poznanie, druhí sa celým srdcom oddávajú bohu, ďalší sa usilujú plniť svoje povinnosti bez sebectva. Táto posledná cesta je ústrednou myšlienkou Bhagavadgíty, „Piesne Vznešeného“, ktorá je súčasťou obrovského eposu Mahábhárata. Mahábhárata patrí s takmer stotisíc dvojveršiami k najdlhším básňam sveta a je asi desaťkrát dlhšia ako Iliada a Odysea dohromady. Rozpráva o vojne medzi dvoma vetvami jedného kráľovského rodu. Pred rozhodujúcou bitkou hrdina Ardžuna zbadá v nepriateľskom vojsku svojich bratrancov, učiteľov a priateľov, odhodí luk a odmieta bojovať. Jeho vozataj, ktorým je v skutočnosti boh Krišna, mu potom vysvetľuje, prečo musí splniť svoju povinnosť bojovníka -- a čo je zmyslom ľudského konania.

#z-pramena[Bhagavadgíta II, 22 a 47, vlastný preklad, porovnaj @miller1986][
  Tak ako človek odloží obnosené šaty a oblečie si nové, \
  tak aj duša odkladá opotrebované telá a vstupuje do nových. \
  … \
  Máš právo len na samotný čin, nikdy na jeho plody. \
  Nech ťa nepoháňa túžba po výsledku, \
  no nepoddávaj sa ani nečinnosti.
]

#vedeli-ste[
  Ráno 16. júla 1945 vybuchla v Novom Mexiku prvá atómová bomba. Vedúci projektu Robert Oppenheimer, ktorý sa v 30. rokoch naučil sanskrit, neskôr spomínal, že mu pri pohľade na ohnivý mrak prišiel na um verš z jedenásteho spevu Bhagavadgíty, v ktorom sa Krišna zjavuje Ardžunovi vo svojej hrozivej vesmírnej podobe: „Teraz som sa stal smrťou, ničiteľom svetov.“
]

K hinduizmu patrí aj predstava, že ľudský život má štyri ciele: _dharmu_, teda plnenie povinností a život v súlade s poriadkom sveta, _arthu_, blahobyt a úspech, _kámu_, lásku a radosť zo života, a napokon _mókšu_, vyslobodenie. Žiadny z nich nie je hriešny, každý má svoj čas. Ideálny život muža z vyšších varien sa preto delil na štyri obdobia: učenie, život hospodára s rodinou, postupné stiahnutie sa zo sveta a napokon život pútnika bez majetku. Kámasútra, ktorá je v Európe známa ako príručka erotiky, je v skutočnosti učebnicou kámy, jedného z týchto štyroch cieľov, a venuje sa aj tomu, ako má vzdelaný mešťan zariadiť dom či vybrať priateľov.

Dnes je hinduizmus živým náboženstvom, ktoré sa dá ťažko pochopiť z kníh. Najsilnejšie ho človek zažije vo Váránasí, najposvätnejšom meste Indie na brehu Gangy (obrázok~@fig:varanasi). Pútnici sa tu za svitania ponárajú do rieky, ktorá podľa viery zmýva hriechy, a na kamenných schodiskách pri vode, ghatoch, dňom aj nocou horia pohrebné hranice. Kto zomrie vo Váránasí a jeho popol sa dostane do Gangy, ten sa podľa tradície vymaní z kolobehu znovuzrodení. Každých dvanásť rokov sa pri sútoku Gangy a Jamuny v Prajágrádži koná slávnosť Kumbhaméla. Pri tej poslednej, začiatkom roku 2025, napočítali úrady počas šiestich týždňov vyše 660 miliónov návštev pútnikov. Aj keď je toto číslo len odhadom, išlo o najväčšie zhromaždenie ľudí v dejinách.

#figure(
  image("../obrazky/ch04/04-07-varanasi.jpg", width: 45%),
  caption: [Ranný obrad árati na ghate vo Váránasí: kňaz obetuje posvätnej rieke Gange svetlo ohňa. Foto: orvalrochefort, CC~BY~2.0],
) <fig:varanasi>

== Budha a Mahávíra: cesty k vyslobodeniu

V 6. a 5. storočí pred~n.~l. putovali po severovýchodnej Indii stovky potulných askétov. Opúšťali domovy, žili z almužny a hľadali odpovede na otázky, ktoré nastolili upanišady. Mnohí z nich odmietali autoritu brahmanov aj krvavé védske obete a zakladali vlastné školy. Nemecký filozof Karl Jaspers neskôr upozornil, že v tom istom období, zhruba medzi rokmi 800 a 200 pred~n.~l., žili v Číne Konfucius a zakladatelia taoizmu, v Izraeli proroci a v Grécku prví filozofi. Toto obdobie, keď sa na viacerých miestach sveta nezávisle od seba zrodili myšlienky, na ktorých stoja veľké náboženstvá a filozofie dodnes, nazval osovou dobou. V Indii dali tejto dobe tvár dvaja muži: Mahávíra a Budha.

Siddhártha Gautama sa narodil v Lumbiní na úpätí Himalájí, v dnešnom Nepále, ako syn náčelníka kmeňa Šákjov. Žil zrejme v 5. storočí pred~n.~l., staršia tradícia ho kladie asi o storočie skôr. Jeho príbeh poznáme z textov spísaných až stáročia po jeho smrti a legenda sa v ňom prelína so skutočnosťou. Podľa nej ho otec chránil pred všetkým nepríjemným, no mladý princ pri vychádzkach z paláca uvidel starca, chorého človeka, mŕtvolu a napokon pokojného pustovníka. Pochopil, že staroba, choroba a smrť čakajú každého, a v dvadsiatich deviatich rokoch opustil manželku, malého syna aj palác a odišiel hľadať cestu z utrpenia. Šesť rokov žil v najprísnejšom odriekaní, až bol taký vychudnutý, že si vraj cez brucho nahmatal chrbticu. Napokon pochopil, že ani týranie tela nevedie k cieľu, a prijal misku ryže s mliekom od dedinskej dievčiny. Jeho spoločníci ho za to opustili. Potom sa posadil pod strom v Bódhgaji a rozhodol sa, že nevstane, kým nepochopí podstatu utrpenia. Jednej noci sa mu to podarilo. Od tej chvíle ho nazývali Budha, „Prebudený“.

Svoju prvú kázeň predniesol v jelenom parku v Sárnáthe pri Váránasí práve piatim askétom, ktorí ho predtým opustili. Vysvetlil im v nej štyri vznešené pravdy a osemdielnu cestu, ktoré sú dodnes jadrom budhistického učenia (obrázok~@fig:pravdy). Budha ich podáva podobne, ako lekár podáva svoj nález: najprv choroba, potom jej príčina, potom uistenie, že sa dá vyliečiť, a napokon liečba. Cestu, ktorú odporúča, nazval strednou cestou, pretože sa vyhýba obom krajnostiam, ktoré sám zažil: pôžitkárstvu v paláci aj sebatrýzneniu v lese.

#z-pramena[Budhova prvá kázeň v Sárnáthe, vlastný preklad, porovnaj @rhysdavids1881][
  Toto je, mnísi, vznešená pravda o utrpení: Zrodenie je utrpenie, starnutie je utrpenie, choroba je utrpenie, smrť je utrpenie. Spojenie s tým, čo nemáme radi, je utrpenie, odlúčenie od toho, čo máme radi, je utrpenie. Nedosiahnuť to, po čom túžime, je utrpenie.
]

#figure(
  schema-pravdy,
  caption: [Štyri vznešené pravdy a osemdielna cesta. Budha ich vysvetľuje podobne ako lekár: diagnóza, príčina, prognóza a liečba],
) <fig:pravdy>

Budhovo učenie sa od upanišád v jednom zásadnom bode odlišovalo. Kým upanišady hľadali v človeku večné ja, átman, Budha učil, že žiadne trvalé ja neexistuje. To, čo považujeme za seba, je len neustále sa meniaci prúd telesných pocitov, myšlienok a nálad, podobne ako plameň sviečky, ktorý sa nám zdá rovnaký, hoci horí stále iným voskom. Lipnúť na sebe samom je preto rovnaký omyl ako lipnúť na majetku. Budha zároveň odmietol rozdelenie ľudí podľa varien: do jeho rádu mníchov, sanghy, mohol vstúpiť každý, brahman aj šúdra, a neskôr na naliehanie svojej nevlastnej matky prijal aj ženy. O bohoch hovoril málo. Nepopieral ich, no považoval ich za bytosti, ktoré sú rovnako ako ľudia zajatcami kolobehu samsáry, a otázky o počiatku sveta odmietal ako zbytočné. Človeku zasiahnutému otráveným šípom predsa nepomôže, ak sa najprv bude vypytovať, kto ho vystrelil a z akého dreva bol luk -- treba šíp vytiahnuť.

Budha putoval po Gangskej nížine a kázal ešte štyridsaťpäť rokov. Zomrel v Kušinagare vo veku osemdesiatich rokov a jeho posledné slová vraj zneli: „Všetko, čo vzniklo, zaniká. Usilujte sa vytrvalo.“ Mnísi jeho učenie po celé storočia odovzdávali ústne, rovnako ako brahmani védy, a písomne ho zaznamenali až v 1. storočí pred~n.~l. na Srí Lanke. Budhove sochy sa objavili ešte neskôr. Prví budhisti ho zobrazovali len symbolmi, napríklad odtlačkom chodidiel, prázdnym trónom alebo kolesom učenia. Prvé sochy Budhu vznikli až okolo prelomu letopočtov v Mathure a v Gandháre na severozápade subkontinentu. V Gandháre žili potomkovia gréckych osadníkov z čias Alexandra Veľkého a tamojší sochári zobrazovali Budhu pod vplyvom gréckeho umenia, v zriasenom plášti, podobne ako grécke božstvá (obrázok~@fig:gandhara).

#figure(
  image("../obrazky/ch04/04-08-budha-gandhara.jpg", width: 45%),
  caption: [Stojaci Budha z Gandháry (1. -- 2. storočie n.~l.). Zvlnené vlasy a zriasený plášť prezrádzajú vplyv gréckeho umenia. Foto: Rama, CC~BY-SA~3.0~FR],
) <fig:gandhara>

V tom istom čase ako Budha a v tej istej krajine pôsobil aj Vardhamána, ktorého nasledovníci nazývali Mahávírom, „Veľký hrdina“, a považovali ho za posledného z dvadsiatich štyroch veľkých učiteľov svojej viery. Jeho učenie, džinizmus, kladie ešte väčší dôraz na nenásilie, _ahinsu_, ako budhizmus. Džinistickí mnísi nesmú ublížiť žiadnej živej bytosti, ani hmyzu, a preto si pred sebou zametajú cestu metličkou a niektorí nosia na ústach rúško, aby nechtiac nevdýchli drobného tvora. Džinisti sú prísni vegetariáni a vyhýbajú sa povolaniam, pri ktorých by mohli zabíjať, napríklad roľníctvu, preto sa mnohí z nich venovali obchodu a peňažníctvu. Dnes ich je v Indii len asi štyri a pol milióna, no ich vplyv ďaleko presahuje ich počet. Myšlienka ahinsy sa o dve a pol tisícročia neskôr dostala cez džinistického priateľa k mladému advokátovi Mohandásovi Gándhímu a stala sa základom jeho nenásilného boja za nezávislosť Indie, ktorý inšpiroval aj Martina Luthera Kinga.

Z Indie pochádza aj podobenstvo, ktoré rozprávajú džinisti, budhisti aj hinduisti a ktoré dnes pozná celý svet. Niekoľko slepcov ohmatáva slona. Ten, kto chytil chobot, tvrdí, že slon je ako had, ten, kto chytil nohu, že je ako stĺp, ďalší, ktorý nahmatal ucho, že je ako vejár. Každý má pravdu a zároveň sa mýli, pretože pozná len časť celku. Džinisti z toho odvodili zásadu, že žiadny pohľad na svet nemá monopol na pravdu -- myšlienku, ktorá by sa zišla aj historikom.

Budhizmus sa po Budhovej smrti šíril pomaly, kým ho o dve storočia neskôr nepodporil cisár Ašoka. Odvtedy sa stal jedným z prvých náboženstiev, ktoré sa cieľavedome šírili ďaleko za hranice krajiny, v ktorej vzniklo. Cez Srí Lanku sa dostal do juhovýchodnej Ázie, cez Strednú Áziu do Číny a odtiaľ do Kórey a Japonska, kde ho budeme sledovať v ďalších kapitolách. V samotnej Indii však postupne splynul s hinduizmom, ktorý Budhu prijal za jedno zo zostúpení boha Višnua, a po zničení veľkých kláštorov v 12. a 13. storočí takmer zanikol. Dnes sa k nemu v krajine jeho zrodu hlási menej ako jedno percento obyvateľov. Väčšinu z nich tvoria potomkovia nedotknuteľných, ktorí v roku 1956 prestúpili na budhizmus spolu so svojím vodcom, právnikom Bhímraom Ambédkarom, hlavným autorom indickej ústavy. Hľadali v ňom presne to, čo v ňom našli prví Budhovi učeníci: náboženstvo, ktoré nedelí ľudí podľa toho, kde sa narodili.

== Ríša Maurjovcov: od Čandraguptu po Ašoku

Do svetových dejín vstúpila India prostredníctvom cudzincov. Koncom 6. storočia pred~n.~l. pripojil perzský kráľ Dareios~I. k svojej ríši Gandháru a údolie Indu a podľa Herodota platila táto provincia najvyšší poplatok zo všetkých, zlatý prach. Herodotos o Indii vedel len z počutia, a tak zapísal aj príbeh o mravcoch väčších ako líška, ktoré v púšti vyhrabávajú zlatý piesok. V roku 326 pred~n.~l. prekročil Indus Alexander Veľký. Pri rieke Hydaspes porazil kráľa Póra, ktorého vojsko malo bojové slony, a keď sa ho po bitke spýtal, ako s ním má zaobchádzať, Póros mu vraj odpovedal: „Ako s kráľom.“ Alexandrovi sa odpoveď tak páčila, že mu kráľovstvo ponechal. Ďalej na východ, do Gangskej nížiny, však jeho vyčerpaní vojaci odmietli ísť a Alexander sa musel obrátiť.

Na odchod Grékov a na slabosť kráľov z Magadhy v Gangskej nížine čakal mladý dobrodruh Čandragupta. Okolo roku 321 pred~n.~l. zvrhol vládnucu dynastiu, zmocnil sa hlavného mesta Pátaliputry pri dnešnej Patne a založil dynastiu Maurjovcov (mapa~@map:maurjovci). Potom vytlačil grécke posádky zo severozápadu a postavil sa Alexandrovmu nástupcovi Seleukovi~I., ktorý chcel indické provincie získať späť. Výsledkom bola zmluva: Seleukos postúpil Čandraguptovi územia až po dnešný Afganistan a dostal za ne päťsto bojových slonov, ktoré mu o niekoľko rokov neskôr pomohli vyhrať rozhodujúcu bitku o nadvládu nad Prednou Áziou. Na dvor v Pátaliputre poslal Seleukos vyslanca Megasthena a ten zanechal opis mesta, aké Gréci dovtedy nevideli: dlhé vyše štrnásť kilometrov, obohnané drevenou palisádou s 570 vežami a 64 bránami.

#mapa(
  image("../obrazky/ch04/04-09-mapa-maurjovci.svg", width: 82%),
  [Ríša Maurjovcov v čase najväčšieho rozsahu za Ašoku a miesta, kde sa zachovali jeho nápisy],
) <map:maurjovci>

Za Čandraguptovým úspechom stál podľa tradície jeho poradca Kautilja, nazývaný aj Čánakja. Pripisuje sa mu Arthašástra, „Náuka o prospechu“, rozsiahla príručka vládnutia, ktorú objavil v rukopise knihovník v Majsúre až v roku 1905. Opisuje, ako vyberať dane, viesť úrady, budovať pevnosti a viesť vojnu, ale aj to, ako zriadiť sieť špiónov, ktorí sa prezliekajú za mníchov, obchodníkov či tanečnice, ako odhaľovať sprisahania a kedy je výhodné zradiť spojenca. Nemecký sociológ Max Weber o nej napísal, že v porovnaní s ňou je Machiavelliho _Vladár_ neškodná knižka. Sám Čandragupta však podľa džinistickej tradície skončil celkom inak: zriekol sa trónu, stal sa džinistickým mníchom a ukončil život dobrovoľným hladovaním v kláštore na juhu Indie.

Jeho vnuk Ašoka (vládol asi 268 -- 232 pred~n.~l.) zdedil ríšu, ktorá siahala od Afganistanu po Bengálsko. Ako mladý princ mal povesť krutého a ctižiadostivého muža a budhistická tradícia o ňom neskôr rozprávala, že sa k moci dostal po krvavom boji so svojimi bratmi. Po dobytí Kalingy, opísanom na začiatku kapitoly, sa však zmenil. Prijal budhizmus a začal po celej ríši dávať tesať do skál a na vysoké leštené kamenné stĺpy nápisy, ktoré oznamovali jeho poddaným, ako chce vládnuť. Zachovalo sa ich vyše tridsať. Väčšinou sú písané v ľudovom jazyku, aby ich mohli čítať -- alebo počúvať, keď ich úradníci predčítali -- obyčajní ľudia. Na severozápade, kde žili Gréci a Peržania, ich dal preložiť do gréčtiny a aramejčiny.

Ašoka v nich hovorí o _dhamme_, čo nie je len budhistické učenie, ale skôr súbor zásad, s ktorými mohol súhlasiť každý: poslušnosť voči rodičom, štedrosť voči priateľom a príbuzným, ohľaduplnosť voči otrokom a sluhom a nenásilie voči živým tvorom. Oznamuje, že dal pozdĺž ciest vysadiť stromy, ktoré poskytujú tieň, a vykopať studne, že zriadil liečebne pre ľudí aj pre zvieratá a že ustanovil zvláštnych úradníkov, ktorí mali dohliadať na dodržiavanie dhammy. V prvom edikte priznáva, že kedysi sa v kráľovskej kuchyni zabíjali každý deň státisíce zvierat na prípravu jedál, teraz už len dva pávy a jedna antilopa, „a ani tá nie vždy“, a že čoskoro sa prestane zabíjať úplne. Najpozoruhodnejšia je jeho výzva k znášanlivosti voči všetkým náboženstvám.

#z-pramena[Ašoka, 12. skalný edikt, vlastný preklad, porovnaj @thapar1961][
  Milovaný bohmi, kráľ Prijadarší, ctí všetky náboženstvá, pustovníkov aj ľudí žijúcich v domácnosti … Kto ctí vlastné náboženstvo a haní iné len z oddanosti k svojmu, s myšlienkou „oslávim svoje náboženstvo“, ten mu naopak ešte viac škodí. Preto je dobrá svornosť: aby ľudia počúvali učenie iných a vážili si ho.
]

Ašoka posielal vyslancov s posolstvom dhammy aj k piatim gréckym kráľom, od Sýrie a Egypta až po Macedóniu, a podľa tradície vyslal svojho syna Mahindu na Srí Lanku, ktorá sa odvtedy stala jedným z centier budhizmu. Podľa legendy dal tiež rozdeliť ostatky Budhu, uložené v niekoľkých mohylách, a postaviť nad nimi až 84~000 stúp po celej ríši. Jedna z nich, v Sánčí v strednej Indii, sa zachovala dodnes, rozšírená a obohatená o kamenné brány, ktoré k nej pridali neskorší panovníci (obrázok~@fig:sanci).

#figure(
  image("../obrazky/ch04/04-10-sanci.jpg", width: 100%),
  caption: [Veľká stúpa v Sánčí. Jej jadro dal postaviť Ašoka v 3. storočí pred~n.~l., kamenný plášť a bohato zdobené brány, ako je táto západná, pribudli o storočie až dve neskôr. Foto: Bernard Gagnon, CC~BY-SA~3.0],
) <fig:sanci>

Po Ašokovej smrti sa ríša Maurjovcov rýchlo rozpadla a o pol storočia neskôr posledného z nich zavraždil vlastný vojvodca. Pamäť na Ašoku sa v Indii takmer stratila. Budhisti na Srí Lanke a v Číne si síce pripomínali zbožného kráľa Ašoku, no nápisy na skalách a stĺpoch nikto nevedel prečítať, pretože ich písmo, bráhmí, sa časom zmenilo na nepoznanie. V roku 1837 ho rozlúštil James Prinsep, britský úradník mincovne v Kalkate, ktorý porovnával krátke darovacie nápisy zo stúpy v Sánčí a všimol si, že sa v nich opakujú tie isté znaky. Keď prečítal nápisy na stĺpoch, zistil, že ich dal vytesať kráľ, ktorý sa nazýva _Dévánampija Prijadarší_, „milovaný bohmi, ktorý hľadí láskavo“. Až porovnanie s kronikami zo Srí Lanky ukázalo, že ide o Ašoku, a v roku 1915 sa na juhu Indie našiel nápis, ktorý ho nazýva aj jeho vlastným menom. Z cisára, ktorého poznali len z legiend, sa tak stal jeden z najlepšie zdokumentovaných panovníkov staroveku.

Keď India v roku 1947 získala nezávislosť, hľadala symbol, ktorý by nepatril žiadnemu náboženstvu ani žiadnej kaste. Našla ho u Ašoku. Štyri levy z hlavice jeho stĺpa v Sárnáthe, otočené chrbtami k sebe, sú od roku 1950 štátnym znakom Indickej republiky a nájdeme ich na každej bankovke (obrázok~@fig:levy-sarnath). Koleso dhammy z tej istej hlavice je uprostred indickej zástavy.

#figure(
  image("../obrazky/ch04/04-11-levia-hlavica.jpg", width: 45%),
  caption: [Levia hlavica Ašokovho stĺpa zo Sárnáthu (3. storočie pred~n.~l.), dnes štátny znak Indie. Archeologické múzeum v Sárnáthe. Foto: lisa bat, CC~BY~2.0],
) <fig:levy-sarnath>

== India a svet: korenie, monzúny a nula

Po páde Maurjovcov sa India na niekoľko storočí rozpadla na menšie štáty, no jej spojenie so zvyškom sveta sa nepretrhlo. Na severozápade vládli grécki králi, potomkovia Alexandrových vojakov. Jeden z nich, Menandros, sa podľa budhistickej tradície dlho rozprával s mníchom Nágasénom o povahe duše a nakoniec sa stal budhistom. Z ich rozhovorov vznikla kniha _Milindove otázky_, jedno z mála miest, kde sa grécke a indické myslenie stretli tvárou v tvár. Neskôr ovládli sever Indie Kušáni, kočovníci zo Strednej Ázie, ktorých ríša sa tiahla od Gangy po Amudarju a kontrolovala obchodné cesty medzi Čínou, Indiou a Rímom.

Najživší obchod však prebiehal po mori. Grécki moreplavci z Egypta zistili, že vetry nad Arabským morom pravidelne menia smer: v lete fúka monzún od juhozápadu a v zime od severovýchodu. Loď, ktorá v júli vyplávala od ústia Červeného mora, mohla preplávať otvorené more priamo k pobrežiu Indie a v zime sa s opačným vetrom vrátiť. Keď Rím po roku 30 pred~n.~l. ovládol Egypt, odplávalo podľa geografa Strabóna z jeho prístavov do Indie každoročne vyše sto lodí. Vracali sa s čiernym korením, škoricou, drahými kameňmi, perlami, bavlnenými látkami a slonovinou. Rímsky učenec Plínius starší sa sťažoval, že India odčerpáva z ríše každý rok päťdesiat miliónov sesterciov. V južnej Indii sa dodnes nachádzajú poklady rímskych mincí, v prístave Arikamédu na východnom pobreží rímske amfory a v Pompejách, zasypaných sopkou v roku 79, archeológovia našli indickú sošku zo slonoviny (obrázok~@fig:pompeje).

#figure(
  image("../obrazky/ch04/04-12-pompeje-soska.jpg", width: 28%),
  caption: [Indická soška zo slonoviny, ktorá sa našla v roku 1938 v jednom z domov v Pompejách. Do Talianska sa dostala po obchodných cestách cez Arabské more a Egypt. Národné archeologické múzeum, Neapol. Foto: Sailko, CC~BY-SA~3.0],
) <fig:pompeje>

#vedeli-ste[
  Vo Viedni, len pár desiatok kilometrov od Bratislavy, sa v Rakúskej národnej knižnici uchováva papyrus z 2. storočia n.~l. s úverovou zmluvou na náklad lode _Hermapollón_, ktorá sa plavila z prístavu Muziris na juhozápadnom pobreží Indie do Egypta. Viezla korenie, slonovinu a jemné látky v hodnote, za ktorú sa v Egypte dalo podľa odhadov kúpiť takmer tisíc hektárov najlepšej pôdy. Jediná loď tak prevážala bohatstvo, ktoré by stačilo na celé panstvo.
]

V roku 320 n.~l. sa v Gangskej nížine opäť zrodila veľká ríša, tentoraz za vlády Guptovcov. Ich vláda trvala do polovice 6. storočia a neskorší Indovia ju považovali za zlatý vek. Básnik Kálidása napísal drámu _Šakuntala_, ktorá o štrnásť storočí neskôr nadchla Goetheho. Kováči ukuli železný stĺp vysoký vyše sedem metrov, ktorý dnes stojí v Dillí a už vyše šestnásť storočí nehrdzavie -- prečo, vysvetľuje kapitola o Ázii v stredoveku. V kláštore v Nálande vznikla univerzita, kam prichádzali študenti až z Číny a Kórey. A matematik Árjabhata okolo roku 500 vypočítal číslo pí s presnosťou na štyri desatinné miesta a tvrdil, že pohyb hviezd po oblohe je len zdanlivý, pretože sa v skutočnosti otáča Zem.

Najväčším darom indickej matematiky je však spôsob, akým dnes zapisujeme čísla. Rimania písali tisícdeväťstoosemdesiatdeväť ako MCMLXXXIX a pre výpočty potrebovali počítadlo. Indickí počtári prišli na to, že stačí desať znakov, ak im hodnotu určuje poloha: tá istá päťka znamená v čísle 5 päť, v čísle 50 päťdesiat a v čísle 500 päťsto. Aby to fungovalo, potrebovali znak pre prázdne miesto -- nulu. Indický astronóm Brahmagupta v roku 628 ako prvý opísal, ako s nulou počítať ako s plnohodnotným číslom, napríklad že číslo, od ktorého odčítame to isté číslo, dáva nulu. Od Indov sa nový spôsob počítania naučili Arabi a od nich v 12. a 13. storočí Európania, a preto tieto číslice nazývame arabskými. Arabi samotní ich dodnes volajú indickými.

#vedeli-ste[
  Z Indie čias Guptovcov alebo krátko po nich pochádza aj šach. Jeho predchodca, hra _čaturanga_, napodobňoval štyri zložky indického vojska: pešiakov, jazdu, slony a vozy. Z Indie sa hra dostala do Perzie a od Arabov do Európy. Slon sa u nás zmenil na strelca, voz na vežu a kráľovský radca na dámu. Perzský pôvod si zachovalo spojenie _šach mat_, z perzského _šáh mát_, „kráľ je bezmocný“.
]

#medzitym[
  Koncom 5. storočia oslabili ríšu Guptovcov nájazdy kočovníkov zo Strednej Ázie, ktorých Indovia nazývali _húna_. Asi o storočie skôr prenikli z tých istých stepí do Európy Huni. Ich vládca Attila mal sídlo v Karpatskej kotline a jeho moc siahala aj na územie dnešného Slovenska. O tom, či boli indickí a európski Huni jedným národom, sa bádatelia dodnes prú. Tie isté stepi však v rovnakom čase otriasli dvoma vzdialenými civilizáciami.
]

India v staroveku nebola jednotnou ríšou s dlhou radou panovníkov, ako bol Egypt alebo Čína. Jej jednota bola iného druhu: vznikla z jazyka véd, z predstavy o karme a kolobehu životov, z putovania pútnikov k posvätným riekam a z neustáleho rozhovoru medzi brahmanmi, budhistami a džinistami. Táto kultúrna jednota prežila politické rozdrobenie aj cudzie nadvlády a z Indie sa prostredníctvom budhizmu, obchodu a matematiky šírila do celej Ázie a nakoniec do celého sveta.

#na-cestach[
  Sárnáth pri Váránasí, kde Budha predniesol prvú kázeň, ponúka ruiny kláštorov, Dhamekovu stúpu a múzeum s Ašokovou leviou hlavicou. Veľká stúpa v Sánčí je pamiatkou UNESCO a jednou z najzachovalejších budhistických stavieb staroveku. Najväčšie zbierky z Mohendžodara a Harappy majú Národné múzeum v Dillí a Národné múzeum v Karáčí, samotné Mohendžodaro na juhu Pakistanu je tiež na zozname UNESCO. V Európe stojí za návštevu Musée Guimet v Paríži s nádhernou zbierkou umenia z Gandháry.
]

#na-zamyslenie[
  Ašoka dal vytesať svoju ľútosť nad vojnou do skál po celej ríši, no v samotnej Kalinge ju vynechal. Bol jeho obrat k dhamme úprimnou premenou, rozumnou politikou panovníka, ktorý už mal všetko dobyté, alebo oboje? A dá sa vôbec od panovníka očakávať, že bude vládnuť podľa morálky, a nie podľa Kautiljovej Arthašástry?
]

#zhrnutie[
  - V dolinách Indu a jeho prítokov sa okolo rokov 2600 až 1900 pred~n.~l. rozvinula *civilizácia na Inde* s plánovitými mestami Harappa a Mohendžodaro, s kanalizáciou a jednotnými mierami. Jej písmo dodnes nikto nerozlúštil.
  - Od polovice 2. tisícročia pred~n.~l. prichádzali do Indie pastieri hovoriaci *indoárijskými* jazykmi. V tomto *védskom období* vznikli védy, sanskrit a delenie spoločnosti na *varny*.
  - *Hinduizmus* nemá zakladateľa ani jednotný posvätný text. Jeho základom sú predstavy o karme, kolobehu znovuzrodení (samsára) a vyslobodení z neho (mókša).
  - V 5. storočí pred~n.~l. vystúpili *Budha* so štyrmi vznešenými pravdami a osemdielnou cestou a *Mahávíra*, zakladateľ džinizmu s dôrazom na nenásilie.
  - *Ríšu Maurjovcov* založil okolo roku 321 pred~n.~l. Čandragupta. Jeho vnuk *Ašoka* sa po krvavej vojne v Kalinge obrátil k budhizmu a nechal po celej ríši vytesať nápisy o spravodlivej vláde.
  - India obchodovala s Rímom cez Arabské more. Za *Guptovcov* (320 -- asi 550) prežívala zlatý vek a dala svetu desiatkovú pozičnú sústavu s nulou a šach.
]
