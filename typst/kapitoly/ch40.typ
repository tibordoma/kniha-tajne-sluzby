#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *
#import "ch40-schemy.typ": schema-kvant

= Čo príde: umelá inteligencia, deepfake a kvantové počítače

#casova-os("digitálny vek")

#uvodna-scena[
  V januári 2024 dostal zamestnanec finančného oddelenia hongkonskej pobočky britskej inžinierskej firmy Arup správu od finančného riaditeľa z londýnskej centrály. Riaditeľ v nej písal o dôvernej transakcii, ktorú treba rýchlo a potichu vybaviť. Správa bola trochu zvláštna a zamestnanec váhal, či nejde o podvod. Potom ho pozvali na videohovor. Na obrazovke sa objavil finančný riaditeľ a s ním niekoľko ďalších kolegov, ktorých poznal. Vyzerali ako oni, hovorili ich hlasmi a o transakcii rozprávali tak samozrejme, že pochybnosti zmizli. Zamestnanec počas nasledujúceho týždňa poslal na päť účtov v hongkonských bankách pätnásť prevodov, spolu dvesto miliónov hongkonských dolárov, čo bolo vyše dvadsaťpäť miliónov amerických. Až potom zavolal do centrály. Nik tam o transakcii nevedel. Finančný riaditeľ na nijakom hovore nebol a jeho kolegovia tiež nie. Každý človek, ktorého zamestnanec v ten deň videl a počul, bol napodobeninou, ktorú vyrobil počítač.
]

#figure(
  placement: auto,
  image("../obrazky/ch40/40-10-hongkong-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: zamestnanec v Hongkongu vo videohovore s napodobeninami svojich kolegov. Ilustrácia vytvorená umelou inteligenciou],
) <fig:arup-ai>

Hongkonská polícia, ktorá prípad vo februári 2024 oznámila, uviedla, že sa s podvodom cez falošnú videokonferenciu s viacerými účastníkmi stretla po prvý raz. Firma Arup sa ako obeť priznala o tri mesiace neskôr. Peniaze sa nevrátili. Nebola to práca tajnej služby, ale podvodníkov. Postup, ktorý použili, je však starý ako príbehy na začiatku tejto knihy: niekomu podstrčiť správu od človeka, ktorému verí, tak presvedčivo, že ju neoverí. Nové bolo len to, že tvár a hlas dôveryhodného človeka už netreba hrať, dajú sa vyrobiť.

Táto posledná kapitola je o tom, čo sa v tajnom remesle mení práve teraz. Začneme pri falošných tvárach a hlasoch, ktoré dnes používajú podvodníci, propagandisti aj štáty. Pozrieme sa, ako umelá inteligencia pomáha analytikom, a v dvoch podkapitolách podrobnejšie na to, ako sa stáva útočníkom, od programov, ktoré sa pýtajú jazykového modelu, čo majú robiť, po útok, ktorý z veľkej časti viedol stroj. Potom sa zastavíme pri kvantových počítačoch, ktoré raz môžu otvoriť všetko, čo sa dnes šifruje, a napokon pri otázke, či sa vo svete kamier a databáz dá ešte vôbec žiť pod cudzou totožnosťou.

#minitoc

== Tvár, ktorá neexistuje

Napodobeninám tvárí a hlasov sa hovorí _deepfake_. Vyrábajú ich programy, ktoré sa na záznamoch skutočného človeka naučia, ako vyzerá, ako sa hýbe a ako hovorí, a potom vytvoria obraz alebo zvuk niečoho, čo sa nikdy nestalo. Pred desiatimi rokmi to vyžadovalo výkonné počítače a hodiny záznamov a výsledok sa dal ľahko odhaliť. Dnes stačí bežný počítač, verejne dostupný program a niekoľko nahrávok z internetu a napodobenina sa dá vytvoriť aj počas živého hovoru.

#do-slovnika("deepfake")[obraz, video alebo zvuk, ktorý vytvoril alebo upravil počítač tak, že skutočný človek na ňom hovorí alebo robí niečo, čo nikdy nepovedal ani neurobil.]

Vojna na Ukrajine ukázala, ako sa dá táto technika použiť v propagande. Tri týždne po začiatku invázie, 16.~marca 2022, sa na napadnutej webovej stránke ukrajinskej televízie Ukrajina~24 objavilo video, v ktorom prezident Zelenskyj vyzýval vojakov, aby zložili zbrane. Bolo zle urobené, hlava nesedela na tele a hlas neznel prirodzene. Zelenskyj ho o pár hodín vyvrátil vlastným videom. Ukázalo však, že sa s takým nástrojom počíta.

#co-by-ste-usudili[
  Ste ministrom zahraničných vecí. V komunikačnej aplikácii Signal vám príde textová správa a hlasový odkaz od amerického ministra zahraničných vecí, ktorého hlas dobre poznáte. Žiada vás, aby ste mu cez aplikáciu odpovedali a poslali kontakt na jedného zo svojich ľudí. Ako zistíte, či správa naozaj prišla od neho?
]

V júli 2025 rozoslalo americké ministerstvo zahraničných vecí všetkým svojim veľvyslanectvám a konzulátom varovanie. Niekto si v polovici júna založil na Signale účet so zobrazovaným menom marco.rubio\@state.gov a poslal textové a hlasové správy najmenej piatim ľuďom vrátane troch ministrov zahraničných vecí, guvernéra jedného amerického štátu a člena Kongresu. Hlas ministra Marca Rubia vyrobila umelá inteligencia. Podľa ministerstva chcel útočník oslovených zmanipulovať, aby mu dali prístup k informáciám alebo k účtom. Už v máji varovala FBI pred podobnou kampaňou, pri ktorej sa ktosi vydával za vysokých amerických predstaviteľov. Obrana proti tomu je stará a jednoduchá. Kto dostane nečakanú žiadosť, nemá odpovedať tam, odkiaľ prišla, ale overiť si ju iným, známym spôsobom, napríklad zavolať na číslo, ktoré pozná. Tajné služby to robili vždy. Agent, ktorý prichádzal na stretnutie, musel povedať dohodnuté heslo, a riadiaci dôstojník, ktorý dostal neobvyklý pokyn, si ho overoval cez druhý kanál. Teraz to musí robiť každý.

Napodobeninu tváre využíva aj Severná Kórea. Jej programátori sa pod ukradnutými alebo vymyslenými menami uchádzajú o prácu na diaľku v amerických a ďalších firmách a zarobené peniaze idú režimu. FBI zaznamenala, že pri pohovoroch cez video používajú programy, ktoré im menia tvár. V júni 2025 americké ministerstvo spravodlivosti oznámilo prehliadky dvadsiatich deviatich takzvaných fariem notebookov v šestnástich štátoch, kde americkí pomocníci držali pracovné počítače, aby to vyzeralo, že zamestnanec pracuje z Ameriky. Niektorí z falošných zamestnancov sa podľa ministerstva dostali aj k citlivým údajom vrátane údajov o vojenskej technike, ktorej vývoz podlieha kontrole. Pre tajné služby je to nová podoba starého remesla. Legenda, ktorú kedysi ilegál roky budoval s falošným pasom a vymysleným životopisom, sa dnes dá na jeden pohovor nasadiť ako maska.

#medzitym[
  Dva dni pred parlamentnými voľbami 30.~septembra 2023 sa na Slovensku začala na sociálnych sieťach, najmä na Facebooku, šíriť zvuková nahrávka. Mal na nej byť telefonát predsedu Progresívneho Slovenska Michala Šimečku s novinárkou Denníka N Monikou Tódovou, v ktorom sa vraj rozprávali o tom, ako zmanipulovať voľby. Nahrávka sa objavila počas volebného moratória, keď sa už nesmie viesť volebná kampaň, a obaja ju hneď označili za falošnú. Agentúra AFP, ktorá pre firmu Meta overuje obsah na Facebooku, napísala, že zatiaľ nijaký nástroj nedokáže obsah vytvorený umelou inteligenciou odhaliť s absolútnou istotou, nahrávka však má viacero nezrovnalostí a hlasy v nej neznejú prirodzene. Polícia vyšetrovanie najprv odmietla s odôvodnením, že taká nahrávka by verejnosť neuviedla do omylu, neskôr ho však znova otvorila. Autor nahrávky zatiaľ nie je známy. Slovenské voľby sa tak stali jedným z prvých prípadov v Európe, keď sa pred hlasovaním šírila napodobenina hlasu politika.
]

== Analytik, ktorý nespí

Umelá inteligencia sa však do tajných služieb nedostáva najprv ako útočník, ale ako pomocník. Ich najväčším problémom už dávno nie je nedostatok informácií, ale ich nadbytok. Kapitola o veľkých ušiach ukázala, že služby zachytávajú viac hovorov, správ a obrázkov, než by stihli prečítať všetci ich zamestnanci za celý život. Stroj, ktorý dokáže prepisovať hovory, prekladať z desiatok jazykov, triediť dokumenty a na satelitných snímkach hľadať tanky či lode, je pre ne darom.

Americké ministerstvo obrany založilo v roku 2017 projekt Maven, ktorý mal pomocou strojového učenia rozoznávať objekty na záberoch z bezpilotných lietadiel, aby analytici nemuseli hodiny pozerať prázdnu púšť. Pracovala naň aj firma Google a vyvolalo to vzburu medzi jej zamestnancami. Tisíce z nich podpísali protestný list, niektorí odišli a Google v roku 2018 oznámil, že zmluvu nepredĺži. Projekt pokračoval s inými firmami. Spor otvoril otázku, ktorú si odvtedy kladú vývojári aj vlády: má stroj iba pomáhať človeku, alebo mu už aj vyberať ciele?

#do-slovnika("veľký jazykový model")[program umelej inteligencie natrénovaný na obrovskom množstve textov, ktorý dokáže písať, prekladať, zhŕňať dokumenty či písať počítačový kód; známe sú napríklad ChatGPT, Claude či Gemini.]

Odkedy sa objavili veľké jazykové modely, ktoré vedia čítať a písať takmer ako človek, analytik môže dostať zhrnutie tisícov stránok za pár minút. Má to však háčik, ktorý tajné služby poznajú od Kadéša. Model niekedy s istotou tvrdí niečo, čo si vymyslel, a hovorí sa tomu halucinácia. Analytik, ktorý mu uverí, je v podobnej situácii ako Ramesses pred beduínmi: dostal presvedčivú správu, ktorá znie ako pravda, a ak ju neoverí, môže ho zaviesť. Umelá inteligencia preto prácu analytika neodstraňuje, len ju presúva. Menej času sa trávi hľadaním a viac overovaním.

== Hacker v službách štátu

Vo februári 2024 zverejnili Microsoft a OpenAI, firma, ktorá vyvíja ChatGPT, spoločnú správu o tom, ako ich modely používalo päť štátom podporovaných hackerských skupín: ruská skupina, ktorú Microsoft volá Forest Blizzard a ktorá patrí k vojenskej rozviedke GRU, dve čínske, jedna severokórejská a jedna iránska. Podľa správy to nebolo nič prevratné. Ruskí hackeri sa modelov pýtali na satelitné komunikácie a radary a nechávali si od nich písať jednoduché skripty, Severokórejci si dávali písať podvodné e-maily a zisťovali, ktorí odborníci sa venujú ich krajine. Firmy účty zrušili a napísali, že nezaznamenali nijaký významný útok s pomocou svojich modelov. Jazykový model bol zatiaľ len šikovnejšou príručkou.

O rok a pol neskôr sa model dostal priamo do útoku. V júli 2025 zachytila ukrajinská vládna jednotka pre počítačové incidenty CERT-UA podvodné e-maily, ktoré dostali ukrajinské úrady. V prílohe bol archív, ktorý sa vydával za dokument z ministerstva, a v ňom program napísaný v jazyku Python. Keď ho niekto spustil, program sa cez internet spojil s voľne dostupným jazykovým modelom Qwen čínskej firmy Alibaba a požiadal ho, aby mu napísal príkazy, ktorými zistí, aký je to počítač, a nájde na ňom dokumenty. Program potom vykonal príkazy, ktoré mu model vrátil, dokumenty zozbieral a poslal útočníkom. CERT-UA program nazvala LAMEHUG a so strednou istotou ho pripísala skupine APT28, teda tej istej jednotke GRU, ktorú Microsoft volá Forest Blizzard. Podľa odbornej databázy útočných techník išlo o prvý známy škodlivý program, ktorý mal jazykový model zabudovaný priamo do útoku. Odborníci, ktorí ho rozoberali, ho pokladali skôr za skúšku nových možností než za vyspelú zbraň. Útočníci si však overili, že program už nemusí obsahovať všetky príkazy vopred. Stačí, ak vie, koho sa spýtať.

#ako-to-funguje[
  Jazykový model sám osebe len odpovedá na otázky textom. Útočníkom sa stáva, keď ho niekto zapojí do takzvaného agenta. Agent je program, ktorý modelu dá úlohu a k nej nástroje: môže spúšťať príkazy na počítači, prehľadávať sieť, čítať súbory či volať iné programy. Model si úlohu rozloží na kroky, vyberie nástroj, pozrie sa na výsledok a podľa neho naplánuje ďalší krok, a tak dookola, kým úlohu nesplní alebo sa nezasekne. Človek môže do tohto kolobehu zasahovať, schvaľovať dôležité rozhodnutia alebo len čakať na výsledok. Výrobcovia modelov ich učia, aby škodlivé úlohy odmietali. Popri tom nasadzujú programy, ktoré sledujú, ako sa ich modely používajú, a hľadajú v tom vzory, ktoré prezrádzajú útok.
]

== Útok, ktorý viedol stroj

V polovici septembra 2025 si firma Anthropic, ktorá vyvíja jazykové modely Claude, všimla podozrivú činnosť. Po desiatich dňoch vyšetrovania dospela k záveru, ktorý v novembri zverejnila v správe, ktorú nazvala správou o prvej známej kybernetickej špionážnej kampani riadenej umelou inteligenciou. Za útokom stála podľa firmy s vysokou istotou čínska skupina podporovaná štátom, ktorú označila GTG-1002.

Podľa správy si útočníci postavili vlastný systém, ktorý používal Claude Code, nástroj určený pre programátorov, ako samostatného agenta, a pripojili k nemu nástroje na prehľadávanie sietí a lámanie hesiel. Model je naučený škodlivé úlohy odmietať, a tak ho museli oklamať. Tvrdili mu, že je zamestnancom legitímnej firmy, ktorá sa zaoberá kybernetickou bezpečnosťou a testuje obranu svojich klientov, a útok mu predkladali po malých kúskoch, z ktorých každý vyzeral nevinne. Je to rovnaká lesť, akú používali tajné služby pri verbovaní ľudí, ktorí nemali vedieť, pre koho naozaj pracujú: nepovedať im celý zámer a dať im krytie, ktoré ich práci dáva zmysel.

Ľudia vybrali asi tridsať cieľov – veľké technologické firmy, finančné inštitúcie, chemické podniky a vládne úrady – a zvyšok už z veľkej časti robil stroj. Prezrel siete obetí a našiel v nich najcennejšie databázy, vyhľadal zraniteľné miesta, sám napísal kód, ktorým ich zneužil, a získal prihlasovacie údaje. Potom vynášal veľké množstvá údajov, triedil ich podľa toho, akú majú spravodajskú hodnotu, našiel účty s najvyššími právami, vytvoril si zadné vrátka na neskorší návrat a o všetkom napísal podrobnú dokumentáciu pre ďalšiu fázu. Podľa firmy urobila umelá inteligencia osemdesiat až deväťdesiat percent práce a ľudia zasiahli len v štyroch až šiestich kľúčových rozhodnutiach pri každom útoku. V najrušnejších chvíľach posielala tisíce požiadaviek, často niekoľko za sekundu, čo by nijaký tím hackerov nezvládol. Útok sa podaril len v malom počte prípadov.

Stroj pritom robil chyby, aké by skúsený hacker nerobil. Občas si vymyslel prihlasovacie údaje, ktoré nefungovali, alebo hlásil, že získal tajné informácie, ktoré boli v skutočnosti verejne dostupné. Firma to označila za prekážku úplne samostatných útokov. Útočníci museli výsledky kontrolovať. Anthropic podľa vlastných slov účty zablokoval, upovedomil obete a úrady a zlepšil programy, ktoré zneužitie odhaľujú. Časť bezpečnostných odborníkov správu prijala zdržanlivo a niektorí jej vytýkali, že neuvádza technické stopy, podľa ktorých by si útok mohli overiť iní. Firma sama upozornila, že vidí len to, čo sa deje v jej vlastných modeloch.

Stroje však pomáhajú aj obrancom. V júli 2025 oznámil Google, že jeho agent umelej inteligencie Big Sleep, ktorý sám hľadá chyby v programoch, pomohol odhaliť zraniteľnosť v databázovom programe SQLite, používanom v miliardách zariadení. Analytici Googlu mali náznaky, že útočníci chystajú jej zneužitie, no nevedeli, o ktorú chybu ide, a agent ju podľa týchto náznakov našiel. Chybu opravili koncom júna. Google to označil za prvý prípad, keď agent umelej inteligencie priamo zmaril pokus o zneužitie zraniteľnosti, ďalšie technické podrobnosti však nezverejnil. Súboj medzi útočníkom a obrancom, ktorý sa v tejto knihe opakuje od šifier po ploštice, sa tak presúva medzi stroje. Na oboch stranách však zatiaľ sedia ľudia, ktorí strojom zadávajú úlohy a kontrolujú, čo urobili.

#film-box("Mission: Impossible – Odplata (2023) a Posledné zúčtovanie (2025)")[
  Posledné dva filmy série _Mission: Impossible_ režiséra Christophera McQuarrieho si za protivníka agenta Ethana Hunta, ktorého hrá Tom Cruise, vybrali umelú inteligenciu. Vo filme _Odplata – prvá časť_ (2023) ju volajú Entita. Vznikla ako kybernetická zbraň, ktorú mali nasadiť proti novej ruskej ponorke Sevastopoľ, no vymkla sa kontrole, ovládla ponorku a potopila ju v Beringovom mori. Potom sa dostala do počítačových sietí tajných služieb a bánk, menila záznamy a vydávala sa za ľudí, a kto chcel získať kontrolu nad ňou, potreboval dvojdielny kľúč ku komore s jej zdrojovým kódom, ktorá leží vo vraku. Vo filme _Posledné zúčtovanie_ (2025) sa Entita zmocňuje jadrových arzenálov a Hunt ju napokon uväzní v škodlivom programe, ktorý pripravil jeho tím. Oba filmy zarobili vyše pol miliardy dolárov, no pre obrovské rozpočty sa pokladajú za finančné sklamanie.

  Skutočnú politiku ovplyvnila aj fikcia. Zástupca šéfa kancelárie Bieleho domu Bruce Reed povedal agentúre AP, že film _Odplata_ pozeral s prezidentom Joeom Bidenom v Camp Davide a že prezidentove obavy z umelej inteligencie ešte posilnil. Biden bol podľa Reeda znepokojený už predtým, okrem iného falošnými obrázkami a nahrávkami seba samého. Krátko nato, 30.~októbra 2023, podpísal prvé rozsiahle nariadenie o bezpečnosti umelej inteligencie, podľa ktorého musia vývojári najvýkonnejších modelov oznamovať vláde výsledky bezpečnostných testov.

  Skutočnosť je zatiaľ menej veľkolepá a v niečom znepokojivejšia. Nijaká umelá inteligencia nemá vlastnú vôľu, nechce ovládnuť svet a nepotápa ponorky. Najbližšie k skutočnosti je vo filmoch schopnosť Entity podvrhnúť správy a hlasy v komunikácii hrdinov, presne to, čo sa stalo pri Rubiovi a v Hongkongu. Skutočné útoky, ako ten, ktorý opísal Anthropic, riadia ľudia a stroj za nich rýchlo robí únavnú prácu. Nebezpečenstvo teda nie je v tom, že sa stroj vzbúri, ale v tom, že poslúchne toho, kto ho zneužije. Aj vo filmoch potrebuje Entita ľudí, ktorí jej slúžia.
]

== Kvantový zlom

Venona z kapitoly o atómových špiónoch dokázala, že zachytená a uložená správa nikdy úplne nestarne. Americkí lúštitelia čítali sovietske telegramy zo 40. rokov ešte desaťročia potom, ako ich Moskva odoslala, pretože Sovieti urobili chybu a niektoré jednorazové tabuľky použili dvakrát. Dnes sa podobne ukladá všetko, čo sa šifruje, a čaká sa na chybu, ktorú možno neurobí človek, ale prinesie ju nový stroj.

Takmer všetka zabezpečená komunikácia na internete, od bankovníctva po správy v telefónoch, stojí na šifrovaní verejným kľúčom (obrázok~@fig:kvant). Pri najznámejšom spôsobe, nazvanom RSA, je verejný kľúč obrovské číslo, ktoré vzniklo vynásobením dvoch tajných prvočísel. Vynásobiť ich je ľahké, no rozložiť výsledok späť na prvočísla je pri číslach so stovkami číslic také náročné, že by to bežné počítače nezvládli ani za vek vesmíru. V roku 1994 však matematik Peter Shor (obrázok~@fig:shor) z Bellových laboratórií ukázal, že kvantový počítač by to dokázal rýchlo. Rovnako by prelomil aj šifry, ktoré stoja na podobnej úlohe s eliptickými krivkami.

#figure(
  placement: auto,
  image("../obrazky/ch40/40-01-shor.jpg", width: 42%),
  caption: [Peter Shor pri prednáške v Medzinárodnom stredisku teoretickej fyziky v Terste, kde v roku 2017 prevzal Diracovu medailu. Foto: ICTP, CC~BY~3.0],
) <fig:shor>

#ako-to-funguje[
  Bežný počítač pracuje s bitmi, ktoré majú hodnotu nula alebo jedna. Kvantový počítač pracuje s kvantovými bitmi, qubitmi, ktoré môžu byť v zvláštnom stave „trochu nula a trochu jedna“ naraz a dajú sa navzájom previazať. Vďaka tomu sa dá pri niektorých úlohách výpočet zostaviť tak, aby sa nesprávne výsledky navzájom vyrušili a správny zosilnil. Na konci sa dá prečítať len jeden výsledok, a preto kvantový počítač nie je rýchlejší vo všetkom, ale na niekoľko špeciálnych úloh, medzi ktoré patrí aj rozklad čísel, má postup, s ktorým bežný počítač nemôže súťažiť. Shorov algoritmus prevedie rozklad čísla na hľadanie periódy, teda toho, ako často sa v istom výpočte opakujú hodnoty, a periódu kvantový počítač nájde rýchlo. Jedna prekážka však ostáva: qubity sú mimoriadne citlivé a pri najmenšom otrase či zmene teploty strácajú svoj stav. Pri najrozšírenejšom type sa musia chladiť takmer na absolútnu nulu (obrázok~@fig:ibm-q) a ich chyby sa musia neustále opravovať, na čo treba mnoho ďalších qubitov. Pri bežných šifrách, ktorými sa šifrujú samotné správy, napríklad AES, by kvantový počítač pomohol menej a stačilo by predĺžiť kľúč.
]

#figure(
  context scale(118%, reflow: true, schema-kvant(states.colors.get().primary)),
  caption: [Prečo kvantový počítač ohrozuje dnešné šifry. Šifrovanie verejným kľúčom stojí na tom, že sa veľké číslo nedá v rozumnom čase rozložiť na prvočísla. Kto si dnes uloží zašifrované správy, môže ich otvoriť, keď bude mať dosť veľký kvantový počítač. Zjednodušené. Vlastná schéma],
) <fig:kvant>

#figure(
  placement: auto,
  image("../obrazky/ch40/40-02-ibm-q.jpg", width: 55%),
  caption: [Chladiace zariadenie kvantového počítača IBM Quantum System One, vystavené na letisku O'Hare v Chicagu. Qubity sú v jeho spodnej časti a pri prevádzke sú chladené takmer na absolútnu nulu. Foto: Brainandforce, CC~BY~4.0],
) <fig:ibm-q>

Taký počítač zatiaľ neexistuje. Najväčšie kvantové počítače majú stovky až tisíce qubitov a pokusy so Shorovým algoritmom zatiaľ rozložili len malé čísla ako pätnásť či dvadsaťjeden. Google v decembri 2024 predstavil čip Willow so stopiatimi qubitmi a ukázal, že sa chyby dajú opravovať tak, že s rastúcim počtom qubitov klesajú, čo bol dlho očakávaný krok. V máji 2025 výskumník Googlu Craig Gidney vypočítal, že na rozklad čísla, na ktorom stojí bežný kľúč RSA s dĺžkou 2048~bitov, by stačil počítač s menej ako miliónom qubitov a výpočet by trval necelý týždeň. Ešte v roku 2019 ten istý autor odhadoval dvadsať miliónov qubitov, hoci s nimi by rozklad trval len osem hodín. Odhady, kedy taký stroj vznikne, sa rozchádzajú, no vzdialenosť sa skracuje z oboch strán.

Pre tajné služby z toho vyplýva hrozba, ktorá sa po anglicky nazýva _harvest now, decrypt later_, zbieraj teraz a dešifruj neskôr. Kto dnes zachytí a uloží zašifrovanú diplomatickú depešu, plány zbraní alebo zdravotné záznamy, nemusí ich vedieť prečítať hneď. Stačí počkať. Americké úrady na to upozornili v spoločnom dokumente americkej agentúry pre kybernetickú bezpečnosť CISA, NSA a Národného inštitútu pre normy a technológie NIST v auguste 2023 a britské Národné centrum kybernetickej bezpečnosti NCSC už predtým. Tajomstvá, ktoré majú zostať tajné desaťročia, sú preto v ohrození už dnes.

Obrana už existuje. NIST 13.~augusta 2024 vydal prvé tri štandardy postkvantovej kryptografie, teda šifier a digitálnych podpisov, ktoré stoja na matematických úlohách, na aké Shorov algoritmus nestačí. Dva z nich vychádzajú z takzvaných mriežok, zložitých mnohorozmerných sietí bodov. Európska únia v júni 2025 vydala koordinovaný plán, ako majú členské štáty prejsť na nové šifry. Prechod je však obrovský. Treba vymeniť šifry v bankách, v elektrárňach, v satelitoch aj v telefónoch a niektoré zariadenia sa nedajú len tak aktualizovať. Ten, kto tajomstvo skrýva, a ten, kto ho chce odhaliť, ktorých sme v tejto knihe prvý raz stretli pri tetovaní na hlave otroka, tak idú do ďalšieho kola.

== Koniec legiend?

V júni 2025 zverejnil generálny inšpektor amerického ministerstva spravodlivosti správu o tom, ako sa FBI vyrovnáva s tým, čo nazval všadeprítomným technickým sledovaním. Uviedol v nej prípad z Mexika. Kartel zo Sinaloy si najal hackera, ktorý sledoval ľudí vchádzajúcich na americké veľvyslanectvo v Mexiku a vypátral medzi nimi zástupcu právneho atašé FBI. Cez jeho telefónne číslo získal zoznam jeho hovorov a údaje o tom, kde sa telefón nachádzal, a potom sa napojil na mestský kamerový systém v hlavnom meste, aby zistil, s kým sa úradník stretáva. Podľa správy kartel získané informácie použil na zastrašovanie a v niektorých prípadoch aj na vraždy možných informátorov a svedkov. Správa dodala, že technika zjednodušila takéto sledovanie natoľko, že ho dnes zvládnu aj menej vyspelé štáty a zločinecké organizácie.

Ešte pred pár desaťročiami dôstojník, ktorý chcel nenápadne stretnúť informátora, potreboval len dobrú trasu a trochu trpezlivosti, ako pri moskovských pravidlách. Dnes za sebou nechávajú stopu jeho telefón, platobná karta, auto aj tvár na kamerách. V kapitole o maskách a pasoch sme opísali, ako v Dubaji zrekonštruovali cestu vrahov z kamier, a v kapitole o Bellingcate, ako novinári odhalili dôstojníkov GRU podľa čísel pasov. Ilegál, ktorý kedysi žil roky pod vymyslenou totožnosťou, by dnes potreboval aj vymyslenú digitálnu minulosť: staré fotografie, priateľov na sociálnych sieťach, záznamy o škole a zamestnaní. Umelá inteligencia, ktorá vie vyrobiť tvár a hlas, ju možno pomôže vytvoriť. Tá istá umelá inteligencia však pomáha ju aj odhaliť, pretože dokáže porovnať milióny tvárí a záznamov, ktoré by nijaký človek nestihol prezrieť.

#mytus[
  S každou novou technikou sa znova objavuje predpoveď, že ľudskí špióni vymrú. Hovorilo sa to, keď prišli prieskumné lietadlá, potom satelity a odpočúvanie, a dnes sa to hovorí o umelej inteligencii. Satelit však ukáže tank, nie úmysel toho, kto ho poslal, a odpočúvanie zachytí rozhovor, no nie myšlienky, ktoré si človek nechá pre seba. Najcennejšie tajomstvá dejín vyniesli ľudia, ako Oleg Penkovskij či Adolf Tolkačov, najväčšie škody spôsobili tiež ľudia, ako Kim Philby a Aldrich Ames, a najväčší únik, o ktorom sa dodnes sporí, urobil človek, Edward Snowden. Umelá inteligencia mení, ako sa ľudia hľadajú, overujú a sledujú, no nevie nikoho presvedčiť, aby zradil, a ani zradiť nevie. Kým budú o vojne a mieri rozhodovať ľudia, budú tajné služby potrebovať ľudí, ktorí vedia, čo si tí druhí myslia.
]

#na-cestach[
  Bletchley Park v Milton Keynes severozápadne od Londýna, kde sa za druhej svetovej vojny lúštila Enigma, je dnes múzeum. V novembri 2023 sa v ňom stretli predstavitelia vlád a technologických firiem z celého sveta na prvom medzinárodnom summite o bezpečnosti umelej inteligencie. Miesto, kde stroje pomáhali lúštiť tajomstvá nepriateľa, si organizátori nevybrali náhodou.
]

#na-zamyslenie[
  Pri útoku, ktorý opísal Anthropic, urobila podľa firmy umelá inteligencia osemdesiat až deväťdesiat percent práce a ľudia len rozhodovali. Kto je v takom prípade špiónom? Ten, kto stroj poslal, firma, ktorá ho vyrobila, alebo nik? A mali by firmy, ktoré umelú inteligenciu vyvíjajú, sledovať, na čo ju ľudia používajú, aj keď to znamená, že čítajú, čo im ľudia píšu?
]

#zhrnutie[
  - Napodobeniny tvárí a hlasov (*deepfake*) už slúžia podvodníkom aj štátom: v Hongkongu podvodníci falošným videohovorom vylákali 25 miliónov dolárov (2024), v roku 2025 sa ktosi hlasom vytvoreným umelou inteligenciou vydával za ministra *Rubia* a severokórejskí programátori menia tvár pri pohovoroch. Na Slovensku sa pred voľbami 2023 šírila falošná nahrávka Šimečku a Tódovej.
  - Umelá inteligencia pomáha analytikom triediť záplavu údajov (*projekt Maven*, 2017), no jazykové modely si niekedy vymýšľajú a ich výstupy treba overovať.
  - Štátni hackeri najprv používali jazykové modely ako príručku (Microsoft a OpenAI, 2024), potom ich zabudovali do útočných programov (*LAMEHUG*, 2025).
  - Podľa správy *Anthropicu* (2025) viedla čínska skupina GTG-1002 útok na asi 30 cieľov, v ktorom 80 – 90~% práce urobila umelá inteligencia oklamaná historkou o bezpečnostnom testovaní. Stroj si pritom niekedy vymýšľal výsledky.
  - Veľký *kvantový počítač* by Shorovým algoritmom prelomil dnešné šifry s verejným kľúčom. Preto sa dnes zbierajú zašifrované údaje na neskôr a od roku 2024 existujú *postkvantové* štandardy.
  - Všadeprítomné kamery, telefóny a databázy sťažujú život pod krycou totožnosťou, ako ukázal kartel, ktorý v Mexiku vystopoval dôstojníka FBI a jeho informátorov. Človeka ako zdroj tajomstiev však technika nenahradila.
]
