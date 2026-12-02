# Porovnanie štýlu hlavného textu – A (kap. 1–4) a F (kap. 31–40, Epilóg) – pohľad redaktora (2026-11-30)

Iba analýza, bez rozhodnutí a bez návrhov úprav. Na pokyn autora. Posudzuje sa hlavný text a úvodné scény (scény osobitne). Rámčeky, karty, pojmy, zhrnutia, Na zamyslenie, Na cestách a popisky sú vynechané.

- **A** = kap. 1–4 (Časť I; kap. 1 je etalón), 10 643 slov hlavného textu.
- **F** = kap. 31–40 (Časť VI, po kontrole a redakcii), 23 663 slov; Epilóg (684 slov) sa hodnotí zvlášť.
- Na orientáciu: etalóny kap. 7 (dokumentárny príbeh) a kap. 26 (technický).
- Nadväzuje na porovnanie z 27. 11. (skupiny A–D). Čísla A sú v oboch meraniach takmer rovnaké. Kde sa líšia, je to len iným vymedzením ukazovateľa.

Skripty: `scratchpad/styl/2026-11-30/redaktor/` (met.py, red.py, red2.py, red3.py, konce*.py; text z `text.py`). Čísla sú heuristiky: vety sa delia podľa interpunkcie, mená podľa veľkého písmena a dátumy podľa vzorov. Citáty sú presné reťazce z `.typ`. Nezlomiteľná medzera `~` je v nich prepísaná ako medzera a kurzíva bez podčiarkovníkov.

## Hlavné čísla (redakčne podstatné)

| ukazovateľ | A | F | kap. 7 + 26 | pozn. |
|---|---|---|---|---|
| priemerná / mediánová veta (slová) | 16,5 / 15,5 | 18,0 / 16,9 | 16,7 / 15,5 | Epilóg 20,1 |
| vety ≤ 5 slov | 6,3 % | 4,3 % | – | |
| vety ≥ 30 slov | 7,0 % | 11,6 % | – | |
| číslice na 1000 slov | 9,7 | 23,0 | 10,2 / 16,1 | bez čísloviek písaných slovom |
| názvy mesiacov na 1000 slov | 1,6 | 12,9 | 2,2 / 4,7 | |
| odseky bez jedinej číslice | 52 % | 18 % | 45 % | |
| odseky, ktoré sa začínajú dátumom | 4 % | 15 % | 9 % | |
| vety, ktoré sa začínajú predložkou | 13,7 % | 23,8 % | 17,2 / 19,0 % | C (27. 11.) 23,8 % |
| rôzne vlastné mená v prvých 1500 slovách kapitoly | 60 | 78 (kap. 31–34: 86–92) | 61 / 57 | |
| rôzne skratky (SIS, NSA, GRU…) | 7 | 50 | 9 | 9,5 výskytu / 1000 v F, 0,8 v A |
| „podľa“ na 1000 slov | 1,2 | 5,6 (kap. 39: 8,4) | 4,0 / 2,6 | D (27. 11.) 2,7 |
| vety, ktoré sa začínajú „Podľa“ | 0,8 % | 2,8 % | 1,6 % | |
| slová úradov a konania (súd, prokuratúra, obžaloba, vyšetrovanie, ministerstvo, médiá…) na 1000 | 1,4 | 12,3 | 7,5 / 3,4 | |
| „vraj“ na 1000 | 1,2 | 0,1 | 1,3 / 0,8 | |
| úvahové častice (teda, takže, lenže, totiž, vlastne, predsa, možno, azda) na 1000, priemer kapitol | 2,7 | 1,0 | – | |
| rečnícke otázky rozprávača v hlavnom texte | 4 (v každej kapitole jedna) | 1 (koniec kap. 39) | 0 | ďalšia otázka v kap. 40 je pripísaná iným („otázku, ktorú si odvtedy kladú vývojári aj vlády“) |
| autorské „my“ (navštívime, uvidíme, vieme, poznáme, nás…) na 1000 | 2,0 | 0,8 | 0,9 / 1,8 | |
| oslovenie čitateľa „vy“ | 1 | 0 | – | |
| posledná veta odseku obsahuje dátum alebo číslo | 5 % | 24 % | 6 % | |
| posledná veta odseku odkazuje na úrad, súd alebo „podľa“ | 6 % | 25 % | 12 % | |
| posledná veta odseku je bez čísla aj bez mena (zovšeobecnenie, pointa) | 65 % | 44 % | 65 % | |
| úvodná scéna: priemerná veta / posledné tri vety | 15,5 / 12,9 | 15,7 / 12,9 | – | |
| úvodná scéna: číslice na 100 slov | 0,5 | 2,1 (kap. 38: 5,7) | – | |

Podľa kapitol (koniec odseku dátumom / koniec zovšeobecnením / „podľa“ na 1000):

| | koniec dátumom | koniec zovšeobecnením | „podľa“ |
|---|---|---|---|
| kap. 1 · 2 · 3 · 4 | 0 · 12 · 5 · 5 % | 81 · 71 · 33 · 63 % | 2,8 · 0,9 · 0,0 · 1,0 |
| kap. 31 | 38 % | 19 % | 4,3 |
| kap. 32 | 59 % | 24 % | 5,9 |
| kap. 33 | 31 % | 38 % | 5,2 |
| kap. 34 | 14 % | 29 % | 5,6 |
| kap. 35 | 13 % | 57 % | 6,0 |
| kap. 36 | 15 % | 50 % | 4,0 |
| kap. 37 | 37 % | 47 % | 5,3 |
| kap. 38 | 18 % | 42 % | 5,9 |
| kap. 39 | 19 % | 50 % | 8,4 |
| kap. 40 | 4 % | 91 % | 5,5 |

## 1. Ako kapitola vťahuje: úvodné scény

Scény sú najsilnejšou a najmenej posunutou časťou F. Majú rovnakú dĺžku viet ako v A a končia sa rovnako krátkymi vetami (posledné tri vety majú v oboch skupinách priemerne 12,9 slova). Väčšina sa končí v bode zlomu bez vysvetľovania, ako to opisuje hlas.md:
- A: „V tej chvíli už jeho vozy prechádzali cez rieku.“ / „Mal pre Aristagora len jedinú ústnu prosbu: aby ho oholil a pozrel sa mu na hlavu.“ / „Cisár vo Viedni ich mal na stole skôr ako oni.“
- F: „Ten otec sa tiež volal Michal Kováč a bol prezidentom Slovenskej republiky.“ (kap. 31) / „Kľúč od nej Klein nikdy nedostal.“ (kap. 33) / „O niekoľko minút neskôr stúpali nad stojiskami Olenje čierne stĺpy dymu.“ (kap. 39) / „Každý človek, ktorého zamestnanec v ten deň videl a počul, bol napodobeninou, ktorú vyrobil počítač.“ (kap. 40)

Aj nadväzovanie po scéne funguje rovnako ako v etalóne. Prvý odsek pridá, čo scéna nepovedala, a neopakuje ju (drift 4 sa v F nevyskytuje): „Kto Rakúšanom zatelefonoval, zistila až slovenská polícia.“ (kap. 31), „Pán Qu sa v skutočnosti volal Jen-ťün Sü…“ (kap. 35), podobne ako v A „Mária Stuartovná bola o pol roka neskôr mŕtva.“

Rozdiely:
- **Vstup cez kalendár.** Osem z desiatich scén F sa začína dátumom, päť aj dňom v týždni: „Vo štvrtok 31. augusta 1995 okolo piatej popoludní…“, „V nedeľu 23. júla 2017…“, „V noci na pondelok 2. mája 2011…“, „V nedeľu 1. apríla 2018…“, „V stredu 10. augusta 2016…“. Je to úvod spravodajskej reportáže. A vstupuje do času literárne: „Bol máj roku 1274 pred n. l. a mladý faraón…“, „V Súsach… žil okolo roku 500 pred n. l. muž, ktorému nič nechýbalo okrem slobody.“, „Vo Viedni bolo sedem hodín ráno…“. Výnimkou sú kap. 38 a 39, ktoré sa začínajú miestom, no ide o dve scény za sebou s rovnakou šablónou („Torez je banícke mestečko…“, „Olenegorsk je mestečko…“).
- **Čísla v scéne.** F má v scénach štyrikrát viac číslic: „Prvá správa prišla o 12.07, ďalšie o 12.15 a 12.26.“ a „na palube mal 283 cestujúcich a 15 členov posádky“ (kap. 38), „pätnásť prevodov, spolu dvesto miliónov hongkonských dolárov, čo bolo vyše dvadsaťpäť miliónov amerických“ (kap. 40). V kap. 38 sú časy samy dôkazom, o ktorom kapitola rozpráva. Tam ide o prednosť, nie o odchýlku.
- **Pripisovanie prameňu aj v scéne.** „Jedným z nich bol podľa berlínskeho súdu muž, ktorého v nedeľu uniesli v Tiergartene.“ (kap. 32) – pointa scény sa tu končí výhradou. V scénach A nie je ani jedno „podľa“. Jediné „vraj“ v nich patrí podvrhnutej správe beduínov, takže slúži rozprávaniu.
- **Záver typu nevedel/netušil, že…** majú štyri scény F z desiatich: „Nevedel, že na druhom konci mesta práve vtrhli americkí vojaci…“ (34), „Nevedel však, že inžinier už päť mesiacov pracuje pre FBI…“ (35), „Nikto ešte netušil, že program…, je prvá známa zbraň, ktorá vo fyzickom svete ničí iba kódom.“ (37), „…ešte nevedeli, že práve zaznamenali dôkaz.“ (38). V A je to jedna scéna zo štyroch („Netušila, že každý jej list…“). V kap. 37 scéna na konci zároveň vysvetľuje význam udalosti („prvá známa zbraň“), hoci etalón nevysvetľuje nič.

**Miera odchýlky: malá.** Remeslo scén sa zachovalo. Posunulo sa ich vstupné gesto (dátum a deň v týždni) a pribudla opakovaná záverečná formulka.

## 2. Programový odsek: zo sprievodcu upútavka

V A druhý odsek kapitoly sľubuje čitateľovi cestu a rozprávač ide s ním: „V tejto kapitole začneme na samom počiatku… Navštívime dva biblické príbehy… Skončíme v Ríme… Uvidíme, že takmer všetko, čím sa zaoberá táto kniha, už starovekí poznali, len to inak nazývali.“ (kap. 1); „V tejto kapitole navštívime tri najslávnejšie…, nazrieme do šifry… a dozvieme sa…“ (kap. 4). Kap. 3 takýto odsek nemá.

V F ho má všetkých desať kapitol, takže z neho je pevné miesto v stavbe kapitoly. Je však neosobný a podmetom býva kapitola alebo príbeh, nie „my“:
- „Únos z Tiergartenu preto chvíľu počká a kapitola sa vráti do roku 2005. K Thanhovi sa dostane potom a po ňom k ruským diplomatom…“ (32)
- „Hon na bin Ládina trval takmer desať rokov a nie je to príbeh len o komandách a helikoptérach. Je to príbeh o informáciách: o tom, …“ (34)
- „Z Hainburgu potom vedie stopa späť do Bratislavy, k vyšetrovateľom…, k autu, ktoré vybuchlo na Karloveskej ulici, a k amnestii, ktorá mala celý prípad navždy uzavrieť.“ (31)
- Odsek sa často končí naznačením, ktoré nič nepovie: „Tí sa im napokon začali venovať rovnako pozorne.“ (38), „Jej tichšia časť sa medzitým presunula aj do európskych miest…“ (39), „Jeden taký útok zasiahol v januári 2025 aj slovenský kataster.“ (37; v hlavnom texte sa už neobjaví, je len v rámčeku Medzitým).

Funkcia sa posunula od sprievodcu, ktorý pozýva („navštívime“), k anotácii, ktorá vymenuje tri zastávky a naznačí pointu. Odsek je dobre napísaný, no v desiatich kapitolách za sebou má rovnaký tvar (výpočet troch zastávok, záverečný náznak). Čitateľ súvislej Časti VI si to môže všimnúť ako šablónu.

**Miera odchýlky: stredná** (nová ustálená schéma; v drift.md nie je zapísaná).

## 3. Príbeh a výklad: kronika konania

V A má každá kapitola jeden či dva rozpovedané príbehy a medzi nimi úvahu. Polovica odsekov A neobsahuje jedinú číslicu, v F je to necelá pätina. Kapitoly F sa delia na dva typy.

**Kapitoly s kauzou (31, 32, 33, čiastočne 34, 38, 39).** Dejom je tu priebeh konania: vyšetrovanie, obžaloba, amnestia, súdy, odvolania. Rozprávač ho podáva úplne, štádium za štádiom, a nevyberá z neho. Príklady:
- Kap. 31, odsek o amnestiách, má na deviatich vetách dvanásť dátumov: „Zmenu priniesol až rok 2017. V marci prišiel do kín film Únos… Parlament 30. marca 2017 zmenil ústavu…, a 5. apríla zrušil Mečiarove amnestie… Za zrušenie hlasovalo 129 zo 144 prítomných poslancov. Na veľkom protikorupčnom pochode 18. apríla… Ústavný súd 31. mája 2017 rozhodol… Polícia sa od leta 2017 zaoberala aj Mečiarom… generálna prokuratúra však v októbri 2017 rozhodla… na jeseň 2021 vyšetrovateľ uzavrel, že udelenie amnestií trestným činom nebolo.“
- Kap. 32, striedanie riaditeľov SIS, je čistý zoznam funkcií a dátumov: „Jeho nástupca Michal Aláč viedol službu do augusta 2023. … Za riaditeľa ho vymenoval až Peter Pellegrini v auguste 2024.“
- Kap. 39 radí kauzy za sebou cez bodkočiarky: „…v Litve v septembri 2025 obvinili z terorizmu pätnásť ľudí; poľská vláda rok po tom, ako v máji 2024 vyhorelo obrovské varšavské nákupné centrum Marywilska, vyhlásila…; a premiér Donald Tusk v novembri 2025 oznámil…“. Zodpovedá to drift 1 (položky vedľa seba). Spojivo síce existuje (vzor ruských sabotáží), príde však až v ďalšom odseku.

Kap. 3 je pre porovnanie rovnako hustá látka zo súdnej siene (súd s Máriou), no súd sa v nej zmestí do jedného odseku. Kapitola sa potom zastaví pri význame: „Mária Stuartovná neprehrala preto, že jej šifra bola zlá. Prehrala preto, že jej verila.“ Toto zastavenie v kauzálnych kapitolách F býva krátke, napríklad v kap. 31 dva odseky na konci („Prípad zavlečenia prezidentovho syna ukázal…“, „Služba, ktorej spojenci prestanú dôverovať…“) po dvadsiatich troch odsekoch faktov.

**Kapitoly o mechanizme (35, 36, 37, 40).** Tieto kapitoly sú bližšie k technickému etalónu (kap. 26) a obsahujú úvahové odseky v duchu A:
- „Pegasus je ploštica, akú si Lev Termen nemohol ani predstaviť. Ako mikrofón slúži Pegasu mikrofón telefónu, ako kamera kamera telefónu, energiu berie z batérie telefónu a cestou von je internetové pripojenie, ktoré majiteľ platí.“ (36)
- „Pre tajnú službu je taká databáza cennejšia ako ktorýkoľvek dokument. Kto vie, kto sa uchádza o prácu v tajnej službe, s kým žije a s kým sa stýka v cudzine, vie, koho skúsiť verbovať. A odtlačky prstov si človek nezmení ako krycie meno.“ (35)
- „Umelá inteligencia preto prácu analytika neodstraňuje, len ju presúva. Menej času sa trávi hľadaním a viac overovaním.“ (40)

Aj tu však niekedy ide séria prípadov za sebou (kap. 37: Shamoon, WannaCry, Ukrajina 2015 a 2016, NotPetya, Viasat, Colonial Pipeline). Pri každom je malá pointa a celok drží jedna myšlienka („Bomba po výbuchu zmizne. Kybernetická zbraň zostane…“), takže to nie je čistý drift 1. Tempo je však zhustené.

**Miera odchýlky: veľká v kap. 31 a 32, stredná v kap. 33, 34, 37, 38 a 39, malá v kap. 35, 36 a 40.**

## 4. Ako sa uvádzajú postavy

V A postava vstupuje do situácie a životopis prichádza neskôr: „Francis Walsingham bol v roku 1572 anglickým vyslancom v Paríži, keď sa tam v Bartolomejskú noc začalo vraždenie hugenotov.“; „Antoine Rossignol mal necelých tridsať rokov a list rozlúštil v ten istý deň.“; Phelippes je opísaný očami obete („drobného, chudého a krátkozrakého muža s plavou bradou a tvárou zjazvenou od kiahní“). Vedľajších mien je málo a väčšinou patria pisateľom prameňov (Livius, Frontinus, Velleius Paterculus), ktorí sú súčasťou rozprávaného sveta.

F to pri hlavných postavách robí rovnako dobre, niekedy výborne: „V roku 2012 bol Eliot Higgins bez práce. … Doma sa staral o malé dieťa a vo voľných chvíľach sledoval boje v Sýrii…“ (38); „V tom čase pracoval na Havaji… dvadsaťdeväťročný správca systémov Edward Snowden.“ (33).

Rozdiely sú dva.
- **Heslový vstup.** „Jedným z nich bol Jaroslav Svěchota. Do ŠtB nastúpil začiatkom 60. rokov v Bratislave…“ a „Michala Kováča zvolil parlament za prvého prezidenta samostatného Slovenska 15. februára 1993.“ (31); „Firmu NSO Group založili v roku 2010 traja Izraelčania…“ (36); dejiny ministerstva v kap. 35 („Ministerstvo štátnej bezpečnosti vzniklo 1. júla 1983…“). Je to mierny drift 6. Svěchotov životopis je síce naviazaný na predchádzajúcu vetu, no čitateľ ešte nevie, prečo ho má počúvať.
- **Komparzisti s titulom.** Na scénu prichádza veľa ľudí len na jednu vetu, vždy podľa vzorca [funkcia] [inštitúcia] [meno] [kedy] [povedal]: „Riaditeľ FBI Christopher Wray to opísal jednou vetou…“, „Generál Tommy Franks žiadosť odmietol.“, „Generálporučík Sergej Sevrjukov 4. januára vyhlásil…“, „Šéf britskej kontrarozviedky MI5 Ken McCallum v októbri 2024 povedal…“, „Peter Bouckaert z organizácie Human Rights Watch o ňom v tom roku povedal…“, „Profesor Hassan Ugail z Bradfordskej univerzity…“. Odtiaľ pochádza väčšina rozdielu v počte mien (78 oproti 60 na 1500 slov, v kap. 31–34 až 86–92). Sú to postavy, ktoré nekonajú, len potvrdzujú.

Čiastočne ide o prirodzený rozdiel látky: pri súčasných kauzách treba povedať, kto čo tvrdí. **Miera odchýlky: stredná.**

## 5. Ako sa narába s prameňmi

**A.** Prameň je postava a rozprávač ho hodnotí: „Odpoveď je v tom istom zázname a je prekvapivo súčasná.“; „Neskorý a nie vždy spoľahlivý životopis cisára Hadriána rozpráva…“; „To číslo je zrejme prehnané, ako to už v rímskych správach o víťazstvách býva…“; „Treba však pamätať, že celý príbeh poznáme len z egyptskej strany. Chetitské pramene o Kadéši takmer mlčia a rozprávanie o zákernej lsti a nedbalých úradníkoch faraónovi pohodlne vysvetľovalo, prečo sa dal zaskočiť.“ Výhradu vysloví raz, s menom a s motívom. Ľahký odstup nesie „vraj“: „Cisár Augustus vraj ešte mesiace potom búchal hlavou o dvere…“.

**F.** Prameňom je inštitúcia a pripisuje sa takmer pri každom spornom tvrdení. „Podľa“ je 4,7-krát častejšie ako v A, v kap. 39 sedemkrát. Na miestach sa hromadí:
- „V Hainburgu ho podľa obžaloby nechali v kufri jeho mercedesa, podľa policajného vyšetrovania na zadnom sedadle. Cieľom podľa vyšetrovania bolo zdiskreditovať prezidenta…“ (31: tri „podľa“ v dvoch vetách)
- „Podľa sudkyne bol únos naplánovaný na ministerskej úrovni vo Vietname. Thanha podľa súdu a nemeckých novín odviezli…“ (32)
- „Podľa The Wall Street Journal ich do Ruska prepašovali po častiach… Podľa ruského kanála Baza, ktorý má blízko k bezpečnostným zložkám, podozrievajú ruské úrady…“ (39)

Pribudol aj nový typ vety, **metodická poznámka o stave prameňa**:
- „Súd o nej zatiaľ nerozhodol, a preto ide o zistenia vyšetrovateľov a tvrdenia obžaloby, nie o fakty potvrdené súdom.“ (31)
- „Spoľahlivo doložených je však len niekoľko prípadov a v tejto kapitole sa držíme tých, ktoré potvrdili súdy alebo vlády.“ (39)
- „Ostatné prípady sa pred súdom ešte neuzavreli a poznáme ich len z obvinení prokurátorov a z vyhlásení vlád.“ (39)
- „Ak sa tieto správy potvrdia, ukáže sa, že to bol jeden z najdrahších omylov tajnej služby v moderných dejinách.“ (39)
- „Firma sama upozornila, že vidí len to, čo sa deje v jej vlastných modeloch, a útok zatiaľ poznáme len z jej opisu.“ (40)

V duchu je to ten istý ťah ako v A („poznáme len z egyptskej strany“, „Treba však poctivo dodať…“). Pri živých ľuďoch a neuzavretých konaniach je to nevyhnutné aj právne rozumné. Rozdiel je v tom, kam ťah smeruje. V A sa výhrada mení na myšlienku: faraón mal dôvod klamať a z toho vyplýva poučenie o prameňoch. V F výhrada uvádza právny stav a ďalej nevedie.

Kap. 7 ukazuje, že dokumentárny etalón pripisuje tiež často (4,0 na 1000), no ľuďom s motívom, a spor o prameň premení na pointu: „Jeho futbalový príbeh je taký dobrý, že sa ho nikto nechce vzdať.“ V F sa to podarí zriedka. Výnimkou je kap. 38: „…spor pripomenul, že sa aj otvorené zdroje dajú vykladať rôzne a že záver je len taký pevný ako najslabší krok, ktorý k nemu vedie.“

Opakuje sa aj novinárska vyváženosť: tvrdenie, po ktorom nasleduje popretie, a popretím sa končí odsek: „Mečiar aj Lexa jeho pravosť popierajú a nikdy sa ju nepodarilo dokázať.“, „Čína tvrdí, že skupina neexistuje.“, „Firma NSO akúkoľvek účasť na vražde poprela.“, „Rusko ich nevydalo a zodpovednosť popiera.“ (v A ani raz).

**Miera odchýlky: veľká oproti A, stredná oproti kap. 7.** Z väčšej časti je to daň za látku. Redakčne však mení hlas: rozprávač prestáva byť sudcom prameňov a stáva sa ich zapisovateľom. Úbytok „vraj“ (1,2 → 0,1) znamená, že zmizol ľahký, mierne ironický odstup a nahradilo ho formálne „podľa X“.

## 6. Istota, opatrnosť, hodnotenie a irónia

**Hodnotenie.** Rozprávač A hodnotí otvorene a krátko: „Skutočnosť bola skromnejšia.“, „Zákon mal adresu.“, „Je to vlastne prvá spravodajská katastrofa, ktorú poznáme…“. Spor historikov podá ako spor dvoch strán s argumentmi: „Tak to vidí väčšina dnešných historikov. Walsinghamovi obhajcovia namietajú…“. V F hodnotenie často vyslovujú inštitúcie, nie rozprávač: Ústavný súd („je očividné, že ju zneužil“), Mitrova správa („porušilo zákon“), komisia pre 11. september („v zbieraní informácií, ale v predstavivosti“). Vlastné súdy rozprávača F sú opatrné a zovšeobecňujúce: „Riaditeľa tajnej služby navrhuje vláda, a tak je služba vždy blízko politike. Nemusí robiť nič zlé, no je v pokušení…“ (32); „Chóst pripomenul lekciu, na ktorú tajné služby rady zabúdajú…“ (34).

**Neistota.** Slov ako možno, azda, zrejme je v oboch skupinách podobne veľa. A však uvažuje v hypotézach, ktoré rozvíja kondicionálom a úvahovými časticami („Možno z opatrnosti, možno len ako básnický prostriedok.“; „Dezinformácia, ktorá by protirečila všetkému, čo kráľ vedel, by ho možno zarazila.“). F neistotu prevažne pripisuje prameňu. Úvahových častíc ubudlo na tretinu (2,7 → 1,0 na 1000), „vlastne“ a „predsa“ v hlavnom texte F takmer chýbajú. Formulka z drift 7 sa vracia len slabo: „Ako na to prišla, dodnes nepovedala.“ (34), „Ako Čína agentov odhalila, je dodnes predmetom sporov.“ (35, tu ju však hneď nasledujú dve konkrétne vysvetlenia).

**Irónia sa zachovala**, je však iného druhu. V A vzniká z odstupu storočí: „Zo symbolu prvej spravodajskej výpravy sa tak stal symbol krajiny, kam stojí za to ísť.“, „Lúštiteľ cudzích listov tak skončil v biskupskom rúchu.“, rossignol ako slávik aj paklúč, „Džentlmeni si poštu nečítajú, kým nie je vojna.“ V F vzniká zo samej kauzy a je suchá, často na konci odseku:
- „Muž, ktorý mal tajnú službu v mene parlamentu kontrolovať, ju odvtedy viedol.“ (31)
- „Vietnamský minister, ktorý v Bratislave nastúpil do lietadla, sa medzitým stal najmocnejším mužom Vietnamu, generálnym tajomníkom komunistickej strany.“ (32)
- „Z úcty k cennému zdroju ho nikto neprehľadal a na privítanie mu dokonca upiekli narodeninovú tortu.“ (34)
- „Zločinci, ktorí si kupovali telefóny, aby ich nikto nepočúval, si ich v skutočnosti kúpili od tých, pred ktorými sa skrývali.“ (36)
- „Štát, ktorý o svojich občanoch zbiera všetko, nedokázal ochrániť ani údaje o vlastných tajných agentoch.“ (38)
- „Ruská kontrarozviedka si nevšimla, že sa jej v Čeľabinsku rok a pol pod nosom stavia sklad dronov.“ (39)

Je to silná stránka F a prispieva k tomu, že kauzy nepôsobia ako holé spravodajstvo. Viacero týchto pointí má však rovnakú stavbu: podmet, vložená vzťažná veta a paradoxný výsledok („Služba, ktorej spojenci prestanú dôverovať…“, „Spravodajská informácia, ktorá mala vláde včas povedať o korupcii, sa nestala ani včasnou informáciou, ani dôkazom.“, „Sledovanie, ktoré ho nedokázalo nájsť cez telefóny…“, „Systémy, ktoré štát zriadil, aby mohol počúvať…“, „Ľudia, ktorí roky sledovali sledovateľov…“, „Legenda, ktorú kedysi ilegál roky budoval…“). Takýchto koncov je v F asi dvanásť, v A asi štyri („Aj staroveký autor, ktorý tak ochotne radí klamať, tušil…“, „Pošta sa stala prvou sieťou, ktorú štát nielen prevádzkoval, ale aj počúval.“). Pomerne k počtu odsekov je to porovnateľné. V F sa však táto stavba počuje výraznejšie, pretože ostatné druhy pointy ubudli: obraz, otázka a irónia času.

**Opakovaná morálka beztrestnosti.** Viaceré kapitoly sa končia tým, že nikto nesedí: „V auguste 2026, tridsaťjeden rokov po únose, Ivan Lexa pred súdom ešte nestál.“ (31); „K uzávierke tejto knihy nikoho na Slovensku za účasť na únose neodsúdili.“ (32); „Nikoho z nich nezatkli.“ (35); „A útočníci, ktorých obvinia, sedia doma, kam ich nikto nevydá.“ (37); „Nikto z odsúdených nenastúpil do väzenia.“ a „Moskva ich nevydala a nijaký súd ich dosiaľ nesúdil.“ (38). Jednotlivo je každý taký koniec vecný a nesie tichú iróniu. Za sebou v šiestich kapitolách sa z neho stáva refrén. Je to riziko podobné drift 12.

**Miera odchýlky: stredná.** Irónia ostala. Ubudol úsudok rozprávača a pribudla delegovaná istota.

## 7. Pointy a doznievanie odsekov

Najjasnejší číselný rozdiel je v poslednej vete odseku. V A a v oboch etalónoch sa 65 % odsekov končí vetou bez čísla a bez mena, teda zovšeobecnením, obrazom alebo úsudkom. V F je to 44 %. Odseky F sa štyrikrát častejšie končia dátumom (24 % oproti 5 %) a štyrikrát častejšie úradným prameňom (25 % oproti 6 %).

Typické holé konce F (drift 2):
- „Svěchota zomrel v roku 2004.“ (31)
- „V januári 2018 ho súd v Hanoji odsúdil na doživotie za spreneveru.“ (32)
- „V auguste 2024 ho Nemecko vydalo Rusku pri veľkej výmene väzňov.“ (32)
- „V roku 1948 pristúpila Kanada a v roku 1956 Austrália a Nový Zéland.“ (33)
- „Za ten krok neskôr dostal od EFF cenu.“ (33)

Kapitoly sa v tom líšia. Kap. 32 sa dátumom končí v 59 % odsekov, kap. 31 v 38 %, kap. 37 v 37 % a kap. 33 v 31 %. Naopak kap. 40 sa zovšeobecnením končí v 91 % odsekov, viac ako ktorákoľvek kapitola A.

F však vie doznieť aj na úrovni etalónu:
- „Údaje, o ktorých obchodníci tvrdia, že sú anonymné, sú anonymné len dovtedy, kým sa niekto nepozrie, kde telefón spí.“ (36)
- „Starší technik videl, ako sa svetlo kopíruje do zamknutej miestnosti, a nevedel dokázať, čo sa s ním deje. Mladší správca systémov videl, čo sa s ním deje, a ukázal to celému svetu za cenu domova.“ (33; zrkadlenie dvoch príbehov, ako Kadéš a Teutoburský les v kap. 1)
- „Kto skladá spisy o ľuďoch z úradu pre personál, z úverovej agentúry a z ďalších databáz, nepotrebuje tisíc zrniek piesku. Stačí mu niekoľko dobre vybraných sietí.“ (35; obraz zavedený skôr sa vráti a nesie myšlienku, ako „škára“ v kap. 1)
- „Strieľať však nemalo čím.“ (34)

**Krátke vety** ubudli (6,3 → 4,3 %) a v F menej často slúžia ako myšlienkový kĺb. V A ním bývajú: „Lenže zhoda ešte nie je overenie.“, „Skutočnosť bola skromnejšia.“, „Prečo Ramesses beduínom uveril?“. V F nesú najčastejšie fakt: „Nikto sa nezranil.“, „Bola to bežná skúška.“, „Peniaze sa nevrátili.“, „Čína to odmieta.“. Odsek sa krátkou vetou začína v A v 7 % prípadov a v F v 4 %. V kap. 40 pritom krátka úvodná veta trikrát slúži ako téza vopred („Taký počítač zatiaľ neexistuje.“, „Obrana už existuje.“, „Stroje však pomáhajú aj obrancom.“), čo je mierny drift 5.

**Miera odchýlky: stredná až veľká v kap. 31, 32, 33 a 37, malá v kap. 35, 36 a 40.**

## 8. Prítomnosť autora: „my“, otázky, oslovenie

- **Rečnícka otázka** je v A v každej kapitole a nesie výklad: „Prečo Ramesses beduínom uveril?“, „Prázdna tabuľka od vyhnanca v Súsach, čo to môže znamenať?“, „Prečo ju Alžbeta držala a prečo ju zároveň tak dlho nechcela dať popraviť?“, „Prečo potom čierne komory nezostali bez práce?“. V hlavnom texte F je jediná, na konci kap. 39 ako most: „Čo sa stane s tajnými službami a s tajomstvami vôbec, keď časť práce, ktorú doteraz robili ľudia, prevezmú stroje?“. Otázka v kap. 40 je pripísaná iným („otázku, ktorú si odvtedy kladú vývojári aj vlády“). Trend z 27. 11. (D: 0,00) pokračuje: otázky sa presunuli do rámčekov Čo by ste usúdili a Na zamyslenie.
- **„My“ zmenilo funkciu.** V A je to my sprievodcu („navštívime“, „pozrieme sa“, „Pre nás je však dôležitejšie niečo iné…“) a my spoločného poznania („O bitke pri Kadéši vieme neobvykle veľa…“, „Čo sa odohralo pri výsluchu, presne nevieme…“). V F je „my“ najmä navigačné a metodické: „V kapitole o jedoch sme opísali…“, „…už poznáme. Tu nás zaujíma, ako sa vyšetrovatelia k týmto dôstojníkom dostali.“, „…v tejto kapitole sa držíme tých, ktoré potvrdili súdy alebo vlády.“. Výnimkou je pekné inkluzívne my v kap. 35: „…kde sme boli, s kým sme hovorili, čo sme hľadali a čo sme si fotili – nosíme celý deň vo vrecku.“
- **Odkazy na iné kapitoly** sa v A pozerajú dopredu („ako uvidíme v desiatej kapitole“, „ako uvidíme v osemnástej kapitole“), v F dozadu („ako sme videli v štrnástej kapitole“, „ktoré sme spoznali v predchádzajúcej kapitole“, v kap. 40 štyri odkazy). Pri konci knihy je to prirodzené. Formulku z D („o ktorom bola reč v kapitole o…“) F nepreberá.
- **Oslovenie „vy“** („muž, ktorého by ste v takejto spoločnosti nečakali“, kap. 4) sa v hlavnom texte F nevyskytuje.

**Miera odchýlky: stredná.** Autor v F nechýba, ale je menej spoločníkom a viac zostavovateľom.

## 9. Hustota mien, skratiek a čísel; tempo

- Číslic je 2,4-krát viac ako v A a názvov mesiacov osemkrát viac. Až 82 % odsekov F obsahuje aspoň jednu číslicu (v A 48 %). Rôznych skratiek je v F 50, v A 7. Pri súčasných službách (NSA, GCHQ, FSB, GRU, SBU, SIS, BND, MI5…) je to nevyhnutné, ale vo vetách ako „Americké úrady na to upozornili v spoločnom dokumente agentúry pre kybernetickú bezpečnosť CISA, NSA a Národného inštitútu pre normy a technológie NIST v auguste 2023 a britské Národné centrum kybernetickej bezpečnosti NCSC už predtým.“ (40) sa skratky stretnú v jednej vete.
- Treba rozlišovať, kedy čísla nesú príbeh a kedy ho len zaťažujú. V detektívnych pasážach kap. 38 sú dátumy, čísla pasov a vojenského útvaru samotnou zápletkou („Pasy s číslami medzi nimi patrili dvom ďalším ľuďom…“). Je to najlepšie využitie čísel v F, porovnateľné s etalónom kap. 26. V kap. 31 a 32 čísla väčšinou len zaznamenávajú priebeh konania.
- **Tempo.** F postupuje rovnomerným krokom správy: odsek s dátumom, po ňom ďalší odsek s dátumom. Dátumom sa začína 15 % odsekov (v A 4 %, v etalónoch 9 %), napríklad v kap. 34 „V auguste 1998 vybuchli…“, „V júli 2001 poslal agent FBI…“, „V októbri 2001 sa začala vojna…“, „V roku 2010 zachytilo odpočúvanie…“. Formula dňa v týždni prešla zo scén aj do textu: „V stredu 1. februára 2023 si bývalý redaktor…“ (35), „V stredu 23. decembra 2015 sedeli dispečeri…“ (37). Drift 10 hovorí o dátume vypísanom slovom, takže v doslovnom zmysle sa neporušuje, no účinok (vstup kalendárom, nie situáciou) je ten istý. A strieda rýchle prerozprávanie so zastavením na úvahu a dĺžka odsekov sa v ňom viac mení. V F majú odseky podobnú dĺžku ako v A (96 oproti 104 slovám), majú však menej viet a viety sú dlhšie a husté.

**Miera odchýlky: veľká** v hustote, **stredná** v tempe. Asi polovica rozdielu pripadá na látku.

## 10. Mosty do ďalšej kapitoly

V tomto bode je F na tom lepšie ako časť A. Kap. 3 („O týchto čiernych komorách bude ďalšia kapitola.“) a kap. 4 majú formulkové mosty, ktoré drift 11 neskôr zapísal ako chybu. Kap. 2 má most-háčik („…jeho počítanie písmen rozhodlo o osude inej kráľovnej, ktorá verila, že jej listy nikto neprečíta.“). F tento typ používa takmer vždy: „Akcia, z ktorej mal pochádzať, sa volala Gorila.“ (31), „…keď bývalý zmluvný pracovník… Edward Snowden odovzdal novinárom v hongkonskom hoteli tisíce tajných dokumentov.“ (32), „…softvér, ktorý nepočúval, ale ničil.“ (36). Iba kap. 33 má formulkový koniec („…je ďalší príbeh tejto knihy.“).

Mosty F majú takmer jednotný tvar: dátum, nová udalosť a z nej plynúci náznak („V januári 2010…“, „V roku 2010 objavili…“, „Na prelome rokov 2021 a 2022…“). Ďalšia kapitola ich preberá bez rekapitulácie („Útok, o ktorom Google písal v januári 2010, trval už od polovice predchádzajúceho roka.“), takže drift 11 sa nevracia.

**Miera odchýlky: malá; v porovnaní s kap. 3 a 4 skôr zlepšenie.**

## 11. Epilóg (osobitne)

Epilóg nemá scénu a je napísaný hlasom A zámerne. Vracia sa ku Kadéšu, Kautiljovi a k Sun-c'ovej „škáre“ (obraz z hlas.md) a vracia sa doň aj „my“: „Na konci prvej kapitoly sme si položili niekoľko otázok…“, „Nám zostávajú pochybnosť, trpezlivosť a otázka…“. Má najmenej čísel (2,9 na 1000) a najviac úvahy, takže na konci knihy prevažuje pôvodný hlas.

Vety sú tu však najdlhšie v knihe (20,1 slova, krátkych len 2,9 %) a abstraktnejšie ako v A, ktoré myšlienku vždy viaže na konkrétny obraz. Tretí odsek prechádza otázky z kap. 1 jednu po druhej („Otázka, odkiaľ sa správy berú, sa tým obrátila…“, „Ako pri Kadéši nerozhodlo, kto vedel viac, ale kto bol ochotný pripustiť, že sa mýli.“). Záver je preto bližšie k zhrnutiu ako k doznievaniu. Myšlienka o Kadéši zaznieva už druhý raz (prvý raz v kap. 1). Na mieste, ktoré má uzavrieť knihu, je to pochopiteľné, ale je to riziko drift 3 a 12. Posledná veta s „škárou“ hlas etalónu naplno dosahuje.

**Miera odchýlky: malá.**

## Čo je prirodzený rozdiel látky a čo posun štýlu

Prirodzené, teda vyplývajúce z látky:
- súčasné kauzy nemajú rozuzlenie, preto konce typu „k uzávierke… neodsúdili“;
- pri žijúcich ľuďoch a neuzavretých konaniach treba prezumpciu neviny, preto „podľa obžaloby“ a metodické výhrady;
- 21. storočie je zdokumentované na deň a hodinu; v kap. 38 sú čísla priamo dôkazom;
- skratky súčasných služieb sa nedajú obísť;
- čitateľ niektoré mená pozná z médií, a tak je bežné uviesť ich funkciou.

Posun štýlu (redakčne):
1. **Typ rozprávača.** Rozprávač A je príbehár a zároveň sudca prameňov: kladie otázky, hodnotí, mení výhradu na myšlienku. Rozprávač F je skôr dôkladný referent, ktorý zapisuje, kto čo tvrdí, a úsudok prenecháva súdom, komisiám a vládam. Ukazuje sa to na „podľa“ (1,2 → 5,6), „vraj“ (1,2 → 0,1), úvahových časticiach (2,7 → 1,0), otázkach (4 → 1) aj na „my“.
2. **Kronika konania** v kap. 31 a 32 a čiastočne v kap. 33 a 39. Priebeh konania sa podáva úplne, štádium za štádiom, namiesto výberu.
3. **Menej doznievania.** Zovšeobecňujúcich koncov odsekov je 44 % namiesto 65 %, koncov dátumom 24 % namiesto 5 %.
4. **Nové ustálené schémy:** programový odsek ako upútavka v každej kapitole; scéna, ktorá sa začína dňom v týždni a dátumom; záver scény typu nevedel/netušil, že…; pointa s vloženou vzťažnou vetou; koniec odseku popretím; refrén beztrestnosti naprieč kapitolami.
5. **Hustota:** 2,4-krát viac čísel, osemkrát viac mesiacov, sedemkrát viac rôznych skratiek a o tretinu viac mien. Pribudli komparzisti s titulom, ktorí len potvrdzujú.

Čo F drží na úrovni A alebo ho prevyšuje: úvodné scény a ich nadviazanie, irónia vyplývajúca z faktov, mechanizmové odseky v kap. 35, 36 a 40, zrkadlenie príbehov (Klein a Snowden), obrazy, ktoré sa vracajú (zrnká piesku, mŕtva schránka), mosty a Epilóg.

## Miera odchýlky podľa kapitol (redaktor)

| kapitola | odchýlka | hlavný dôvod |
|---|---|---|
| 31 Únos | veľká | kronika konania, kaskáda „podľa“, heslové životopisy |
| 32 Gorila / Thanh | veľká | 59 % koncov odseku dátumom, zoznam riaditeľov, stav konania |
| 33 Veľké uši | stredná až veľká | reťaz správ, článkov a súdov; zachraňuje ju scéna a pointa Klein–Snowden |
| 34 Bin Ládin | stredná | silné napätie a pointy, ale veľa komparzistov a dátumov |
| 35 Čína | malá až stredná | mechanizmy a obraz zrniek piesku; kauzy podané cez súdy |
| 36 Telefón | malá | najbližšie technickému etalónu |
| 37 Kybernetické zbrane | stredná | séria útokov, 37 % koncov dátumom |
| 38 Bellingcat | stredná | výborná detektívna časť, ale dlhá a hustá na mená |
| 39 Ukrajina | stredná až veľká | „podľa“ 8,4 na 1000, zoznam káuz, metodické výhrady |
| 40 Budúcnosť | malá | 91 % zovšeobecňujúcich koncov, úvaha ako v A |
| Epilóg | malá | zámerne hlas A; dlhé abstraktné vety, sklon k zhrnutiu |

## Vzťah k porovnaniu z 27. 11.

Trendy zistené v novembri v Časti V a v F pokračujú alebo silnejú. Pribúda „podľa“ (A 1,2 → D 2,7 → F 5,6), rečnícke otázky miznú (A 0,41 → D 0,00 → F 0,04 na 1000), vety sa začínajú predložkovým či časovým východiskom (A 13,6 % → C 23,8 % → F 23,8 %) a čísel je dvojnásobok A (C 21,9, F 23,0). V hustote faktov je F na úrovni C, najodchýlenejšej skupiny z novembra. V pripisovaní prameňom ju prekonáva. Naopak scény, mosty a odkazy sú v F lepšie ako v C a D: formulka „o ktorom bola reč v kapitole o…“ sa nevrátila a scény sa končia krátko.

## Zhrnutie (bez rozhodnutí)

F sa od A **stredne odchyľuje**. Slovník ani remeslo scén sa nemenia, mení sa hlas rozprávača a celkové vyznenie. A je rozprávanie s úvahou, ktoré prameň hodnotí a otázku kladie čitateľovi. F je v polovici kapitol dokumentárna správa o kauze: presná, opatrná, pripisujúca, hustá na dátumy, mená a skratky, s menej doznievajúcimi odsekmi. Najväčší posun majú kap. 31, 32 a 39 (spolu s kap. 33), najmenší kap. 36, 40 a Epilóg, ktoré sa hlasu etalónu približujú. Asi polovicu rozdielu vysvetľuje látka (živé kauzy, súdy, prezumpcia neviny). Druhá polovica je posun štýlu: ubudol úsudok rozprávača, otázky a obrazy a pribudli nové ustálené schémy (upútavkový programový odsek, scéna otvorená dňom v týždni, záver typu netušil, že…, refrén beztrestnosti).
