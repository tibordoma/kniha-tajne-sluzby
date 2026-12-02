# Porovnanie štýlu hlavného textu – A (kap. 1 – 4) a F (kap. 31 – 40, Epilóg), pohľad slovakistky (2026-11-30)

Iba analýza, bez rozhodnutí a bez návrhov úprav. Posudzuje sa hlavný text (odseky) a úvodné scény zvlášť; rámčeky, karty, popisky, zhrnutia a nadpisy sú vynechané. Nadväzuje na `styl-porovnanie-2026-11-27.md` (skupiny A – D).

Metóda: kópia skriptov z minulého porovnania (`text.py`) a nové počítadlá v `scratchpad/styl/2026-11-30/slovakistka/` (`m.py`, `x.py`, `r.py`, `i.py`). Vety sa delia heuristicky podľa interpunkcie, mená a inštitúcie podľa veľkého písmena a zoznamov slov. Hodnoty A sú prepočítané nanovo, preto sa o desatiny líšia od tabuľky z 27. 11.; porovnávať treba v rámci tejto správy. Citáty sú presné reťazce zo súborov `.typ` (vrátane `~`).

Rozsah: A 10 643 slov hlavného textu (101 odsekov, 638 viet), F 24 347 slov (250 odsekov, 1 341 viet). Scény: A 642 slov, F 1 463 slov (Epilóg scénu nemá).

## 1. Hlavné čísla

| ukazovateľ | A | D (kap. 24, 25, 27) | F | kap. 7 | kap. 26 |
|---|---|---|---|---|---|
| priemerná veta (slová) | 16,7 | 18,1 | 18,2 | 16,8 | 16,6 |
| medián / dolný kvartil | 15 / 10 | 17 / 12 | 17 / 12 | 15 | 16 |
| vety ≤ 5 slov | 6,0 % | 3,5 % | 4,4 % | 6,7 % | 10,3 % |
| vety ≥ 30 slov | 7,5 % | 10,3 % | **11,7 %** | 10,4 % | 8,2 % |
| po dlhej vete (≥ 25) príde krátka (≤ 10) | 33 % | 27 % | 24 % | – | – |
| priemerný rozdiel dĺžok susedných viet | 10,5 | 10,0 | 10,6 | – | – |
| viet na odsek | 6,3 | 5,6 | 5,4 | 5,2 | 6,0 |
| čiarky na vetu | 1,67 | 1,56 | 1,59 | 1,57 | 1,53 |
| „, ktor-“ / 100 viet | 28,7 | 32,6 | **33,8** | 24,6 | 28,0 |
| „, že“ / 100 viet | 14,6 | 14,7 | **19,7** | 13,4 | 13,4 |
| „keď“ / 100 viet | 6,9 | 7,7 | **3,7** | 7,5 | 5,2 |
| „pretože/lebo/keďže“ / 100 viet | 4,2 | 3,7 | 2,5 | 0,0 | 3,0 |
| dvojbodka / 100 viet | 9,4 | 6,5 | 4,6 | 4,5 | 9,1 |
| veta začína predložkou | 14,4 % | 19,8 % | **23,4 %** | 17,2 % | 19,0 % |
| veta začína časovým údajom (V roku, V marci 2019, Koncom…) | 1,7 % | 4,2 % | **8,0 %** | 1,5 % | 3,9 % |
| **odsek** začína časovým údajom | 4,0 % | 5,2 % | **14,4 %** | 3,9 % | 10,3 % |
| veta začína konektorom (A, No, Lenže, Teda, Potom…) | 7,7 % | 3,7 % | 3,1 % | 4,5 % | 5,2 % |
| rečnícke otázky / 1000 slov | 0,38 | 0,00 | 0,12 | 0,00 | 0,00 |
| kondicionál „by“ / 1000 | 3,3 | 1,8 | 2,6 | 3,1 | 1,6 |
| „vraj“ / 1000 | 1,2 | 0,5 | **0,16** | 1,3 | 0,8 |
| „podľa“ / 1000 | 1,5 | 3,2 | **5,6** | 4,0 | 2,6 |
| „podľa“ + inštitúcia, médium, dokument / 1000 | 0,4 | 0,6 | **3,5** | 0,9 | 0,8 |
| vyhlasovacie slovesá (oznámil, potvrdil, uviedol, obvinil, poprel…) / 1000 | 0,7 | 2,4 | **5,2** | 1,8 | 0,3 |
| súdne a procesné slová / 1000 | 0,9 | 1,8 | **8,5** | 2,2 | 1,3 |
| inštitúcie (súd, polícia, ministerstvo, FBI…) / 1000 | 2,8 | – | **19,1** | – | – |
| funkcia + meno („minister vnútra Daniel Lipšic“) / 1000 | 0,3 | – | **1,8** | – | – |
| čísla / 1000 slov | 8,3 | 19,4 | 22,3 | 10,2 | 16,1 |
| mesiace / 1000 slov | 1,3 | 5,9 | **12,2** | 2,2 | 4,7 |
| vlastné mená / 100 slov | 4,9 | 7,3 | 7,4 | 7,2 | 5,4 |
| skratky veľkými písmenami / 1000 | 0,9 | 10,2 | 9,2 | 1,8 | 6,7 |
| pasívum byť + príčastie / 1000 | 3,9 | 1,8 | 2,1 | 3,6 | 2,6 |
| zvratné pasívum (sa + 3. os.) / 1000 | 9,9 | 8,8 | 7,4 | 7,1 | 7,8 |
| podstatné mená na -nie/-tie/-osť / 100 | 1,72 | 1,66 | 1,68 | 1,64 | 2,20 |
| priemerná dĺžka slova | 5,28 | 5,31 | 5,39 | 5,33 | 5,28 |
| posledná veta odseku obsahuje číslo | 5 % | 19 % | **22 %** | 8 % | 5 % |
| posledná veta odseku je všeobecná (bez čísla, „je, možno, treba…“) | 19 % | 10 % | 11 % | 8 % | 18 % |
| generické vety „Kto…, Ak…“ na začiatku / 1000 | 1,4 | – | 0,7 | – | – |
| autorské „my“ (uvidíme, sme videli, nás…) / 1000 | 1,8 | 0,9 | 0,4 | 0,4 | 1,6 |

Úvodné scény:

| | A | D | F |
|---|---|---|---|
| priemerná veta | 15,3 | 16,7 | 15,6 |
| vety ≤ 5 slov | 14,3 % | 3,2 % | 10,6 % |
| vety ≥ 30 slov | 4,8 % | 0 % | 5,3 % |
| veta začína predložkou | 14 % | 42 % | 29 % |
| čísla / 1000 | 4,7 | 17,4 | 22,6 |

F podľa kapitol (hlavný text):

| kap. | priem. veta | ≥ 30 sl. | odsek začína dátumom | „podľa“ /1000 | súdne slová /1000 | posl. veta s číslom | posl. veta všeobecná |
|---|---|---|---|---|---|---|---|
| A spolu | 16,7 | 7,5 % | 4 % | 1,5 | 0,9 | 5 % | 19 % |
| 31 Únos | 17,6 | 10,5 % | 12 % | 4,3 | **32,5** | **38 %** | 4 % |
| 32 Gorila, Tiergarten | 18,7 | 17,1 % | **24 %** | 5,9 | **26,8** | **59 %** | 6 % |
| 33 Veľké uši | 20,0 | 14,3 % | 7 % | 5,2 | 6,2 | 31 % | 14 % |
| 34 Bin Ládin | 17,7 | 11,8 % | **29 %** | 5,6 | 1,9 | 11 % | 11 % |
| 35 Čína | 17,6 | 9,8 % | 13 % | 6,0 | 5,1 | 13 % | 17 % |
| 36 Pegasus | 16,6 | 7,5 % | 10 % | 4,0 | 5,1 | 15 % | 20 % |
| 37 Stuxnet | 17,2 | 8,1 % | 11 % | 5,3 | 1,8 | **37 %** | 0 % |
| 38 Bellingcat | 18,4 | 13,1 % | 12 % | 5,9 | 5,6 | 18 % | 12 % |
| 39 Ukrajina | 18,7 | 14,3 % | 15 % | **8,4** | 8,4 | 15 % | 8 % |
| 40 Umelá inteligencia | 17,8 | 9,1 % | 17 % | 5,5 | 0,4 | 4 % | 13 % |
| Epilóg | 20,1 | 14,7 % | 0 % | 2,9 | 0,0 | 0 % | 17 % |

## 2. Dĺžka, stavba a rytmus viet

- **Veta sa predĺžila o 1,5 slova a posunulo sa celé rozdelenie**, nie len konce: dolný kvartil 10 → 12, medián 15 → 17, deväťdesiaty percentil 28 → 30. Podiel veľmi dlhých viet (≥ 30 slov) je v F najvyšší zo všetkých doteraz meraných skupín (A 7,5 %, C 10,8 %, D 10,3 %, F 11,7 %). Najdlhšie vety má kap. 33 (priemer 20,0) a Epilóg (20,1); ten však dlhými vetami rozvíja úvahu, nie fakty.
- **Kontrast susedných viet zostal** (priemerný rozdiel 10,5 → 10,6), F teda nie je monotónne. Ubudol však konkrétny pohyb, ktorý hlas.md opisuje pri etalóne: dlhá veta, po nej krátka. V A nasleduje po vete s 25 a viac slovami krátka veta v tretine prípadov, v F v štvrtine. Krátke vety v F častejšie stoja samostatne medzi strednými.
- **Funkcia krátkej vety je zmiešaná.** Argumentačné kĺby ako v A („Proti nevzdelanému poslovi alebo náhodnému zlodejovi stačila aj takáto šifra. Proti premýšľavému protivníkovi nie.“, ch02; „Mária Stuartovná neprehrala preto, že jej šifra bola zlá. Prehrala preto, že jej verila.“, ch03) v F žijú najmä v kap. 34 – 38: „Keď dvaja najvyšší muži organizácie bagatelizujú to isté meno, je to podozrivé.“ (ch34), „Bomba po výbuchu zmizne.“ (ch37), „Taký stroj sa nedá schovať do garáže a na ceste ho vidí každý.“ (ch38), „Stačí, ak vie, koho sa spýtať.“ (ch40). V kap. 31, 32 a 39 je krátka veta skôr holý údaj: „Svěchota zomrel v roku 2004.“ (ch31), „Ďalší štyria dostali sedem až dvanásť rokov.“ (ch39).
- **Viet na odsek ubudlo** (6,3 → 5,4), slov na odsek takmer nie (105 → 97). Odsek v F má menej, ale dlhších viet.

## 3. Typy súvetí a vedľajšie vety

- **Súvetie rastie pripájaním prívlastkových viet.** „, ktor-“ stúplo z 29 na 34 na 100 viet (najviac zo všetkých skupín). Vzťažná veta v F zväčša identifikuje osobu či inštitúciu, nie rozvíja myšlienku: „Bývalý diplomat, ktorý bol v rokoch 2005 až 2008 americkým veľvyslancom v Moskve a hovorí po rusky, sa 2. a 3.~novembra spolu s veľvyslancom Johnom Sullivanom stretol s Putinovým bezpečnostným poradcom Nikolajom Patruševom.“ (ch39) – podmet a prísudok rozdeľuje 20 slov vloženej vety. V A má vzťažná veta častejšie výkladovú funkciu: „Dezinformácia, ktorá by protirečila všetkému, čo kráľ vedel, by ho možno zarazila.“ (ch01).
- **Pribudli obsahové vety s „že“** (14,6 → 19,7 na 100 viet). Ide takmer vždy o vetu závislú od vyhlasovacieho slovesa (oznámil, tvrdil, rozhodol, skonštatoval, priznal, že…). Je to syntaktická stopa referovania o tom, čo kto vyhlásil, typická pre spravodajský štýl.
- **Časová vedľajšia veta ustúpila časovému príslovkovému určeniu.** „keď“ kleslo na polovicu (6,9 → 3,7 na 100 viet), kým vety a odseky začínajúce dátumom sa strojnásobili. V A sa čas vyjadruje dejom („Keď zajatí vyzvedači priznali, kde stojí chetitské vojsko, zvolal faraón svojich veliteľov…“, ch01), v F kalendárom („V roku 2010 zachytilo odpočúvanie iného podozrivého telefonát s „al-Kuvajtím“.“, ch34). Ide o posun od vetného k mennému vyjadreniu okolnosti, ktorý pomenúva drift 10.
- **Príčinné a podmienkové vety mierne ubudli** (pretože/lebo 4,2 → 2,5; ak/keby 2,5 → 1,9 na 100 viet). Kondicionál zostal (3,3 → 2,6 / 1000), mení však funkciu: v A slúži psychologickej úvahe (Ramesses, Varus), v F prevažne technickej či operačnej hypotéze („Odkaz by spustil reťaz troch útokov, ktoré by zneužili tri dovtedy neznáme diery…“, ch36; „ak by mal dom podzemný bunker, bolo by treba dvaatridsať bômb…“, ch34). Úvahový kondicionál sa vracia v Epilógu („Dvaja beduíni by sa faraónovi mohli ukázať vo videohovore.“).
- **Odporovacie súvetia „nie X, ale Y“** sú spoločné obom skupinám a v F ostali živé: A „Tajné písmo sa teda nezrodilo vo vojenskom stane, ale v dielni, a odvtedy stráži obchodné tajomstvá rovnako horlivo ako štátne.“ (ch02), F „Rozdiel nebol v tom, kto mal lepšie satelity.“ (ch39), Epilóg „Ako pri Kadéši nerozhodlo, kto vedel viac, ale kto bol ochotný pripustiť, že sa mýli.“ Veta z ch39 je takmer doslovnou ozvenou etalónu („Rozdiel nebol v tom, čo zistili, ale v tom, čo z toho vyvodili.“, ch01).
- **Dvojbodka** ako výkladový kĺb vety (typický pre etalón: „…a je prekvapivo súčasná… o akú každý mladý vojvodca stojí: zmocniť sa mesta…“) klesla na polovicu (9,4 → 4,6 / 100 viet). Epilóg ju má najviac zo všetkých (17,6).
- Prechodníky, bodkočiarky a pomlčky sú v oboch skupinách okrajové; tu rozdiel nie je.

## 4. Aktuálne členenie, začiatky viet a odsekov

- **Východiskom vety je v F častejšie okolnosť (čas, miesto) než téma predchádzajúcej vety.** Vety začínajúce predložkou: A 14 %, F 23 % (úroveň Časti IV). Odsek začínajúci dátumom: A 4 %, F 14 %, v kap. 32 24 % a v kap. 34 29 %. Rematické jadro vety (čo sa stalo) sa tak posúva doprava a tému odseku nesie kalendár. Typický rad z ch31: „Vo februári 1995 odišiel z funkcie riaditeľ Mitro a v marci vládna koalícia zmenila zákon… Vláda potom 18.~apríla 1995 vymenovala za riaditeľa Lexu.“
- Pre spravodlivosť: chronologický rad nie je v A neznámy. Kap. 3 (Babington) má 19 % odsekov začínajúcich dátumom a časť o zatýkaní sprisahancov je kronika („Kňaza Ballarda zatkli 4. augusta a pri mučení prezradil Babingtona.“). Rozdiel je v rozsahu: v A je to jedna epizóda jednej kapitoly, v F väčšina kapitol.
- **Nový prvok F je presný dátum s dňom v týždni a hodinou** („Vo štvrtok 31.~augusta 1995 okolo piatej popoludní…“, ch31; „V pondelok 29.~apríla 1996 o 22.15…“, ch31; „V sobotu 4.~februára o 14.39…“, ch35). V A sa nevyskytuje ani raz; v F 13 dní v týždni a 4 hodinové údaje. Je to prostriedok spravodajskej reportáže (presnosť ako dôveryhodnosť).
- **Konektory na začiatku vety** (A, No, Lenže, Teda, Potom) ubudli o viac ako polovicu (7,7 % → 3,1 %). Iniciálne „A“ – obľúbený prostriedok etalónu („A priniesli správu, ktorú chcel Ramesses počuť…“, „A práve v tomto zázname je veta…“) – kleslo z asi 2 na 0,6 na 1000 slov. Kohéziu v F nesie viac lexikálne opakovanie a časový rad, menej logické spojky. „Lenže“ ostalo na dôležitých miestach (ch33 [29]).

## 5. Nominálnosť, terminológia, pasívum, podmet

- **Nominalizácia sa nezvýšila** (-nie/-tie/-osť 1,72 → 1,68 / 100 slov), slovo je dlhšie len nepatrne (5,28 → 5,39, vplyv skratiek a názvov). Opisné pasívum je v F dokonca zriedkavejšie (3,9 → 2,1 / 1000), zvratné tiež (9,9 → 7,4). F nie je „pasívnejšie“ ani „podstatnejšie“ ako A.
- **Zmenil sa typ podmetu.** Inštitúcie (súd, polícia, ministerstvo, prokuratúra, FBI, NSA…) sa v F vyskytujú sedemkrát hustejšie (2,8 → 19,1 / 1000) a 7,5 % viet nimi začína (A 0,6 %). Činná veta s inštitucionálnym podmetom a vyhlasovacím či procesným prísudkom („Krajská prokuratúra v Bratislave 2.~septembra 2024 všetky obvinenia zrušila…“, ch32; „Biely dom ho vo februári 2018 pripísal ruskej armáde…“, ch37) je stavebný kameň F. V A je činiteľom takmer vždy človek.
- **Menné zhluky „funkcia + meno“** pred menom osoby (publicistická apozícia) sú šesťkrát častejšie (0,3 → 1,8 / 1000): „Bývalý riaditeľ NSA aj CIA Michael Hayden v apríli 2014 na verejnej debate na Univerzite Johnsa Hopkinsa priznal…“ (ch33), „námestník federálneho ministra vnútra Jan Ruml“ (ch31). Ľavé rozvitie podmetu predlžuje vetu pred prísudkom a posúva ju k novinovej správe. Postavy v A vstupujú príbehom alebo opisom („Thomas Phelippes bol syn londýnskeho obchodníka so súknom…“, ch03).
- Terminológia (nulté dni, metadáta, ransomvér, prebunking, postkvantová kryptografia) je zavádzaná rovnako ako v A (prešmyk, steganografia, kryptoanalýza): pomenovanie, výklad vo vete, niekedy „teda“ alebo „takzvaný“. Tu posun nevidím.

## 6. Štýlová vrstva: publicistický, odborný, úradný a umelecký prvok

- **A** je populárno-náučný výklad s výraznými prvkami umeleckého rozprávania (scény, priama reč z prameňov, obraz „škáry“, „kľúč do zámky“) a úvahy. Odborný štýl sa ozýva v technických pasážach (Caesarova šifra, hrubá sila).
- **F** pridáva tretiu vrstvu, ktorá v A takmer chýba: **spravodajsko-publicistickú a miestami úradno-právnu.** Prejavuje sa tým, že
  - text referuje o vyhláseniach (oznámil, potvrdil, poprel, odmietol, pripísal; 0,7 → 5,2 / 1000),
  - výroky a zistenia sa pripisujú zdroju formulou „podľa + inštitúcia/médium“ (0,4 → 3,5 / 1000): „podľa obžaloby“, „podľa vyšetrovania“, „podľa amerických predstaviteľov, ktorých citoval The New York Times“, „s odvolaním na amerických predstaviteľov“,
  - objavuje sa procesná terminológia a kancelárske väzby, sústredené v kap. 31 a 32: „Prvému vyšetrovateľovi Jaroslavovi Šimuničovi vec odňali už 7.“, „ho v máji 1996 uložil pre nedostatok dôkazov.“, „Že by slovenskí úradníci o únose vedeli, súd nekonštatoval.“, „O mesiac neskôr dozorujúci prokurátor obvinenie zrušil ako nezákonné a vec vrátil inšpekcii.“; sloveso „(s)konštatovať“ sa v F objavuje šesťkrát, v A ani raz.
- Klasické kancelarizmy (v rámci, za účelom, realizovať, následne, predmetný) sa nevyskytujú; „na základe“ (4×) a „v súvislosti s“ (1×) sú ojedinelé. Úradnosť F je teda **úradnosť citovaných zdrojov** (súdne rozhodnutia, obžaloby, správy ministerstiev), nie úradnosť autorského jazyka. V kap. 33 – 40 je viazaná na jednotlivé vety, v kap. 31 a 32 tvorí súvislé odseky (ch31 [12] – [15], [19] – [23]; ch32 [6], [7], [10]).
- Umelecká vrstva v F nezmizla: ch33 („žartom ju nazval svojím „plášťom moci““, voda z klimatizácie, ktorá tečie niekoľko dní), ch34 (narodeninová torta pre al-Balavího), ch38 (bájka o mačke a zvončeku, tiene na fotografiách). Je však sústredená do niekoľkých scén, kým v A preniká aj výkladové odseky (Rossignol – „slávik“ a paklúč, Phelippes „s plavou bradou a tvárou zjazvenou od kiahní“).

## 7. Hlas rozprávača

- **Rozprávač-sprievodca (my, otázky) ustúpil rozprávačovi-referentovi.**
  - Autorské „my“: 1,8 → 0,4 / 1000. A otvára kapitoly sprievodcovským plánom („V tejto kapitole začneme na samom počiatku… Navštívime… pozrieme sa… Uvidíme…“, ch01; „V tejto kapitole navštívime tri najslávnejšie… nazrieme… a dozvieme sa…“, ch04). F má na tom mieste neosobný prehľad, kde je činiteľom kapitola či príbeh: „Únos z Tiergartenu preto chvíľu počká a kapitola sa vráti do roku 2005.“ (ch32), „Hon na bin Ládina trval takmer desať rokov a nie je to príbeh len o komandách a helikoptérach.“ (ch34). Výnimkou je „a aby sme pochopili ako, musíme sa pozrieť tam, kam bežný používateľ počítača nikdy nenazrie“ (ch37).
  - „My“ v F zato žije v inej funkcii: **spätný odkaz** („ako sme videli v štrnástej kapitole“, ch35; „V kapitole o jedoch sme opísali, ako v marci 2018…“, ch38; „Kapitola o veľkých ušiach ukázala…“, ch40; v ch40 sú tri také odkazy). A odkazuje dopredu (uvidíme), F dozadu (sme opísali). Na konci knihy je to prirodzené, no odkazy sú formulované ustálene a v ch40 sa hromadia.
  - Rečnícka otázka v hlavnom texte: A 4 (Ramesses, Alžbeta, čierne komory, prázdna tabuľka), F 2, obe v záverečnej funkcii (ch39 most do ch40, ch40 [8]) a jedna citovaná (Juvenalis, ch33). Otázka ako vstup do výkladu („Prečo Ramesses beduínom uveril? Odpoveď je v tom istom zázname a je prekvapivo súčasná.“) v F chýba.
- **Hodnotenie a irónia** sú v F striedmejšie a viazané na pointu odseku, nie rozptýlené vo vete. Hodnotiace prídavné mená a príslovky (prekvapivo, pozoruhodné, dômyselný, geniálne) 0,9 → 0,4 / 1000. Irónia z dneška ako v etalóne (izraelské ministerstvo cestovného ruchu) má v F obdobu v ch36 („Zločinci, ktorí si kupovali telefóny, aby ich nikto nepočúval, si ich v skutočnosti kúpili od tých, pred ktorými sa skrývali.“) a ch38 (Čepigova rodina si mení priezvisko).
- **Neistota zmenila podobu.** A vyjadruje neistotu historiografickou kritikou prameňa a „vraj“ („Treba však pamätať, že celý príbeh poznáme len z egyptskej strany.“, ch01; „Ľudovít~XIII. vraj na smrteľnej posteli povedal…“, ch04). „Vraj“ v F takmer zmizlo (1,2 → 0,16 / 1000). Nahradilo ho **právne a procesné vymedzenie istoty**: „Súd o nej zatiaľ nerozhodol, a preto ide o zistenia vyšetrovateľov a tvrdenia obžaloby, nie o fakty potvrdené súdom.“ (ch31), „Spoľahlivo doložených je však len niekoľko prípadov a v tejto kapitole sa držíme tých, ktoré potvrdili súdy alebo vlády.“ (ch39), „Ak sa tieto správy potvrdia, ukáže sa, že to bol jeden z najdrahších omylov tajnej služby v moderných dejinách.“ (ch39). Rozprávač tu vystupuje ako opatrný referent, ktorý vymedzuje svoju zodpovednosť. Je to iný druh prítomnosti autora než v A, nie jeho absencia. Najotvorenejší prejav je v ch40: „Treba tiež otvorene povedať, že pri písaní tejto knihy pomáhal aj model Claude od tej istej firmy.“
- Formula neistoty z driftu 7 je v oboch skupinách približne rovnako zriedkavá („Či o vražde vedela, nie je jasné dodnes.“, ch03; „Ako Čína agentov odhalila, je dodnes predmetom sporov.“, ch35); „dodnes“ A 4×, F 5× pri dvojnásobnom rozsahu.
- **Gnómická veta** (všeobecný záver v prítomnom čase, často s „Kto…“) je v F zriedkavejšia, no nezmizla: A „Kto dostane do rúk zašifrovaný list a tuší, že ide o posun, vyskúša prvé slovo s posunom o jedno miesto, potom o dve a tak ďalej.“ (ch02), F „Kto dnes zachytí a uloží zašifrovanú diplomatickú depešu, plány zbraní alebo zdravotné záznamy, nemusí ich vedieť prečítať hneď. Stačí počkať.“ (ch40). Generické vety „Kto…/Ak…“ na začiatku: 1,4 → 0,7 / 1000; všeobecná posledná veta odseku: 19 % → 11 %.

## 8. Úvodné scény

- **Rytmus scén sa vrátil k etalónu.** Priemerná veta 15,6 (A 15,3; C 16,1; D 16,7), krátke vety 10,6 % (A 14,3 %, D 3,2 %). Scény v F majú opäť krátke údery uprostred („Nikto neprežil.“ ch38; v A napríklad „Potom čakal.“ ch02).
- **Vstup scény je dátumový.** Sedem z desiatich scén F sa začína presným dátumom, štyri aj dňom v týždni („V~noci na pondelok 2.~mája 2011 sedel Sohaib Athar pri počítači vo svojom dome v Abbottábáde.“ ch34; „V stredu 10.~augusta 2016 pípol v Spojených arabských emirátoch iPhone Ahmeda Mansúra.“ ch36). Scény A začínajú situáciou, v ktorej je čas rozpustený („Bol máj roku 1274…“, „Vo Viedni bolo sedem hodín ráno…“). Výnimky v F sú ch38 a ch39 („Torez je banícke mestečko…“, „Olenegorsk je mestečko na polostrove Kola…“), ktoré začínajú miestom.
- **Hustota čísel v scénach je päťnásobná** (4,7 → 22,6 / 1000): čas na minútu (12.07, 12.15, 12.26 v ch38), sumy, počty.
- **Opakuje sa zakončenie „Nevedel/Netušil, že…“.** V A raz (ch03, Mária: „Netušila, že každý jej list…“), v F v štyroch scénach z desiatich (ch34, ch35, ch37, ch38: „ešte nevedeli, že práve zaznamenali dôkaz.“). Je to prolepsa, ktorá scénu uzatvára vysvetlením, kým hlas.md chváli etalón za to, že sa v scéne „nič nevysvetľuje“. Najsilnejšie konce F sú tie, kde zlom nesie samotný fakt: „Ten otec sa tiež volal Michal Kováč a bol prezidentom Slovenskej republiky.“ (ch31), „Kľúč od nej Klein nikdy nedostal.“ (ch33).
- **Do scény preniká pripisovanie zdroju**: „Jedným z nich bol podľa berlínskeho súdu muž, ktorého v nedeľu uniesli v Tiergartene.“ (ch32). V A sa v scéne zdroj neuvádza nikdy.

## 9. Koniec odseku a pointa

- Posledná veta odseku obsahuje číslo v 5 % odsekov A a v 22 % odsekov F; v kap. 32 v 59 %, v kap. 31 v 38 %, v kap. 37 v 37 %. To je presne prípad, ktorý drift 2 pomenúva ako koniec holým faktom („V roku 1948 pristúpila Kanada a v roku 1956 Austrália a Nový Zéland.“ ch33; „Britská BBC podobnú službu založila už v roku 1939.“ ch38; „Vláda USA v decembri 2017 obvinila z útoku Severnú Kóreu.“ ch37).
- Ani A nie je čisté: „Lúštenie sa potom v rodine Willesovcov dedilo ďalšie desaťročia a anglická čierna komora pracovala ešte vyše storočia.“ (ch04) je dodnes obmenou pôvodného príkladu z driftu 2.
- Pointy v duchu etalónu má F najmä v kap. 34 – 38 a v ch40: „Sledovanie, ktoré ho nedokázalo nájsť cez telefóny, ho napokon našlo cez človeka, ktorý mu nosil správy.“ (ch34), „A odtlačky prstov si človek nezmení ako krycie meno.“ (ch35), „Spravodajská informácia, ktorá mala vláde včas povedať o korupcii, sa nestala ani včasnou informáciou, ani dôkazom.“ (ch32). Zrkadlenie dvoch príbehov („Teutoburský les je zrkadlovým obrazom Kadéša.“) má v F priamu obdobu: „Klein a Snowden sa nikdy nestretli, no ich príbehy sa dopĺňajú.“ (ch33 [28]).

## 10. Porovnateľné pasáže

**a) Odsek hneď po scéne**
- A: „Ramesses bitku prežil, no len o vlások. Vďaka výsluchu na poslednú chvíľu stihol povolať zvyšok vojska…“ (ch01) – dej pokračuje, scéna sa neprerozpráva, podmetom je postava.
- F: „Kto Rakúšanom zatelefonoval, zistila až slovenská polícia. Podľa jej vyšetrovania to bol dôstojník Slovenskej informačnej služby…“ (ch31) – vstup otázkou v podobe vedľajšej vety (dobré), hneď nato dvojité „podľa“ a podmetom je inštitúcia. Ch34 („Athar sa ráno dozvedel z televízie, čo opisoval.“) je naopak bližšie k etalónu.
Rozdiel je čiastočne daný látkou (živý prípad bez rozsudku), čiastočne voľbou podmetu.

**b) Plán kapitoly**
- A: „V tejto kapitole začneme na samom počiatku…“ (ch01), sprievodca v 1. osobe plurálu.
- F: „Únos z Tiergartenu preto chvíľu počká a kapitola sa vráti do roku 2005.“ (ch32), neosobne, kapitola ako činiteľ. Posun hlasu, nie látky.

**c) Otázka a odpoveď**
- A: „Prečo potom čierne komory nezostali bez práce? Pretože mnohoabecedné šifry boli pomalé a náročné.“ (ch04)
- F: zodpovedajúca konštrukcia sa realizuje oznamovacou vetou: „Keď dvaja najvyšší muži organizácie bagatelizujú to isté meno, je to podozrivé.“ (ch34), alebo podmienkovým súvetím „Ak nevedeli, bolo to zlyhanie, ak vedeli, bola to zrada spojenca.“ (ch34). Úvaha je prítomná, chýba jej otázková forma.

**d) Súdny epilóg prípadu**
- A: „Súd čítal Phelippesove odpisy jej listov a Mária tvrdila, že Babingtona nepozná a že listy sú podvrhnuté.“ (ch03) – súd je scéna s ľuďmi.
- F: „Okresný súd v Bratislave preto v júni 2019 konanie prerušil a spýtal sa Súdneho dvora Európskej únie. Ten v decembri 2021 rozhodol, že konanie môže pokračovať.“ (ch31) – súd je inštitúcia a proces. Tu prevažuje vplyv látky (nedokončený proces, právna opatrnosť), štýlový dôsledok je však výrazný: tri odseky (ch31 [21] – [23]) sú kronikou procesných krokov.

**e) Technický výklad**
- A: „Kto dostane do rúk zašifrovaný list a tuší, že ide o posun, vyskúša prvé slovo s posunom o jedno miesto…“ (ch02)
- F: „Kto dnes zachytí a uloží zašifrovanú diplomatickú depešu…, nemusí ich vedieť prečítať hneď. Stačí počkať.“ (ch40)
Tá istá stratégia (generický človek, krok za krokom, krátky záver). V technickom výklade F od A nediverguje.

**f) Úvaha na konci knihy**
- A: „Tajná polícia sa dá zrušiť, ale potreba vládcu vedieť, čo si myslia jeho poddaní, nezmizne nikdy.“ (ch01)
- F: „Nám zostávajú pochybnosť, trpezlivosť a otázka, ktorú si kládli všetci dobrí spravodajcovia od Sun-c'a po dnešok…“ (Epilóg). Epilóg sa vracia k hlasu etalónu vo všetkých meraných znakoch (dvojbodka, „my“, úvahový kondicionál, nula dátumov na začiatku viet, návrat obrazu škáry).

## 11. Čo je látka a čo posun

| jav | látka (súčasné kauzy, súdy, správy) | posun štýlu |
|---|---|---|
| viac čísel, mesiacov, skratiek, inštitúcií | áno, prevažne | – |
| „podľa“ a právne vymedzenie istoty | áno (nedokončené konania, právna opatrnosť pri žijúcich osobách) | čiastočne: formula sa opakuje a vytláča „vraj“ aj historiografickú kritiku prameňa |
| procesná terminológia, „vec“, „uložil“, „(ne)konštatoval“ | áno v ch31, ch32 | čiastočne: autor preberá jazyk spisu namiesto toho, aby ho prerozprával |
| vety a odseky začínajúce dátumom, deň v týždni, hodina | len sčasti (presné dáta sú k dispozícii) | áno: v A je čas v situácii (drift 10), v F je východiskom vety |
| „keď“ → dátumové určenie | – | áno |
| ubudnutie „my“-sprievodcu a otázok | – | áno |
| ubudnutie iniciálnych konektorov a dvojbodky | – | áno |
| funkcia + meno pred podmetom | čiastočne (veľa aktérov s funkciou) | áno: publicistická šablóna |
| prívlastkové vzťažné vety na identifikáciu | čiastočne | áno |
| koniec odseku údajom | – | áno, najmä ch31, ch32, ch37 |
| scény: dátumový vstup, „nevedel, že“ | – | áno, ako opakovaná schéma |
| rytmus scén, slovník, nominalizácia, pasívum | – | nie (F je na úrovni A) |

## 12. Zhrnutie zistení (bez rozhodnutí)

1. **F diverguje od A stredne**, viac než D a približne ako C, no inak: nejde o hustotu mien (tá je pod C), ale o **štýlovú vrstvu**. K populárno-náučnému rozprávaniu pribudla spravodajsko-publicistická a v kap. 31 – 32 úradno-právna vrstva: inštitucionálny podmet, vyhlasovacie slovesá s obsahovou vetou „že“, „podľa + zdroj“, procesná terminológia.
2. **Vetná skladba**: dlhšia veta (16,7 → 18,2), najviac veľmi dlhých viet zo všetkých skupín, súvetie rastie prívlastkovými vzťažnými vetami a obsahovými vetami po vyhlasovacích slovesách; časová veta s „keď“ ustupuje dátumu na začiatku vety. Kontrast susedných viet je zachovaný, menej často však po dlhej vete príde krátka.
3. **Aktuálne členenie**: východiskom vety a odseku je častejšie kalendár (odseky s dátumom 4 % → 14 %); konektory a dvojbodka, ktoré v A niesli logiku výkladu, ubudli o polovicu.
4. **Hlas**: sprievodca s „my“ a otázkou ustúpil opatrnému referentovi. Prítomnosť autora nezmizla, presunula sa do vymedzovania istoty („tvrdenia obžaloby, nie fakty potvrdené súdom“) a do spätných odkazov na kapitoly.
5. **Gradient v F**: najďalej od A sú kap. 31 a 32 (kronika konaní, koniec odseku údajom v 40 – 60 %), stredne kap. 33 a 39; kap. 34 – 38 a 40 sú v rozprávaní a pointách blízko A, odchýlky v nich vysvetľuje prevažne látka. Epilóg sa k etalónu vracia úplne.
6. **Čo sa nemení**: slovník a register autorského jazyka, nominalizácia, pasívum (F je dokonca menej pasívne), technický výklad, antitéza „nie X, ale Y“, rytmus úvodných scén (vrátil sa na úroveň A po poklese v C a D).
7. **Nové opakujúce sa schémy F**: scéna začína presným dátumom s dňom v týždni a končí „nevedel/netušil, že…“ (4 z 10); spätný odkaz „v kapitole o … sme opísali“ (v ch40 trikrát); „podľa + inštitúcia“ (3,5 / 1000, deväťkrát viac ako A).
