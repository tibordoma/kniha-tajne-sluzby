# Porovnanie štýlu – štylometria: A (kap. 1–4) a F (kap. 31–40, Epilóg) (2026-11-30)

Iba analýza, bez rozhodnutí a bez návrhov úprav. Nadväzuje na [[kontroly/styl-porovnanie-2026-11-27]].
Meria sa hlavný text: odseky a zvlášť úvodné scény. Rámčeky, karty, pojmy, heslá do slovníka, obrázky, nadpisy a zhrnutia sa vynechali.
Skripty sú v scratchpad/styl/2026-11-30/stylometria/ (zaklad.py, metriky2.py, delta.py, extra.py). Text vyťahuje skript text.py z minulého porovnania.

## Metóda a rozdiely oproti 27. 11.
- **Delenie viet je opravené.** Číslo s bodkou sa teraz berie ako radová číslovka len vtedy, keď po ňom nasleduje malé písmeno („25. júna“). Starý skript zlučoval vetu končiacu rokom s nasledujúcou vetou („…až 25. júna 2010. Viditeľné boli…“), a tým nadsadzoval dĺžku viet práve v textoch s mnohými letopočtami.
- **Skupiny A – D sú prepočítané na dnešnom znení.** Preto sa čísla mierne líšia od tabuľky z 27. 11. (napríklad priemerná veta v A je 16,6, vtedy 16,5). Smer rozdielov medzi skupinami sa nezmenil.
- **Skupina sa počíta ako celok.** Hodnota je vážená počtom slov alebo viet, nie priemerom kapitol. F obsahuje 24 347 slov a 1 358 viet, A 10 643 slov a 640 viet.
- **Hranica bežného kolísania.** Je to rozpätie štyroch kapitol A (min – max). Ďalej sa uvádza z-skóre: odchýlka F od priemeru kapitol A delená smerodajnou odchýlkou kapitol A (n − 1).
  - **●●** znamená hodnotu mimo rozpätia A a zároveň |z| ≥ 2. Taký rozdiel je za hranicou bežného kolísania.
  - **●** znamená hodnotu mimo rozpätia A pri |z| < 2. Ide o hraničný rozdiel.
  - Stĺpec „F mimo“ udáva, koľko z 11 textov F leží mimo rozpätia A.
- **Burrows Delta** sa počíta na 84 funkčných slovách (zoznam zo syntax.py bez duplicít). Normalizácia je teraz na 41 textoch (kap. 1–40 a Epilóg), nie na 27. Absolútne hodnoty preto nie sú totožné s tabuľkou z 27. 11.; porovnávať sa dajú poradie a pomery.

## 1. Hlavné ukazovatele (rovnaké ako 27. 11.)

| ukazovateľ | A | B | C | D | F | rozpätie A | z(F) | F mimo | |
|---|---|---|---|---|---|---|---|---|---|
| priemerná veta (slová) | 16,6 | 16,4 | 17,4 | 17,6 | 17,9 | 15,8–17,5 | +1,9 | 8/11 | ● |
| medián vety | 15 | 15 | 17 | 17 | 17 | 14,5–16 | +2,2 | 7/11 | ●● |
| vety ≤ 5 slov | 5,9 % | 5,4 % | 4,2 % | 3,8 % | 4,4 % | 4,6–8,7 | −1,0 | 8/11 | ● |
| vety ≥ 30 slov | 7,5 % | 6,5 % | 8,0 % | 8,4 % | 10,8 % | 5,0–10,3 | +1,6 | 6/11 | ● |
| vety ≥ 40 slov | 0,9 % | 0,7 % | 0,4 % | 0,7 % | 1,6 % | 0,7–1,5 | +1,8 | 7/11 | ● |
| viet na odsek | 6,3 | 6,2 | 6,0 | 5,7 | 5,4 | 5,8–6,6 | −2,6 | 11/11 | ●● |
| vety začínajúce predložkou | 14,1 % | 19,4 % | 25,0 % | 19,5 % | 23,6 % | 10,7–16,7 | +3,8 | 11/11 | ●● |
| vety začínajúce konektorom (A, No, Ale, Lenže, Teda, Takže, Pritom, Potom, Napokon, Preto, Tak…) | 6,1 % | 2,2 % | 0,6 % | 2,3 % | 1,7 % | 3,3–7,9 | −2,0 | 10/11 | ●● |
| vety začínajúce dátumom/rokom („V roku…“, „V marci 1994…“) | 1,3 % | 3,6 % | 4,2 % | 2,3 % | 6,0 % | 0–2,9 | +3,1 | 10/11 | ●● |
| otázky v hlavnom texte / 1000 slov | 0,38 | 0,11 | 0,24 | 0,00 | 0,12 | 0,24–0,50 | −2,4 | 8/11 | ●● |
| kondicionál „by“ / 1000 | 3,3 | 2,4 | 1,8 | 1,8 | 2,6 | 1,0–4,5 | −0,2 | 5/11 | |
| „vraj“ / 1000 | 1,22 | 0,80 | 0,24 | 0,51 | 0,16 | 0,45–1,50 | −2,1 | 9/11 | ●● |
| „podľa“ / 1000 | 1,5 | 3,1 | 3,2 | 3,2 | 5,6 | 0–2,8 | +3,7 | 11/11 | ●● |
| čísla / 1000 slov | 8,3 | 17,3 | 22,3 | 19,4 | 22,3 | 2,8–15,5 | +2,4 | 8/11 | ●● (látka) |
| vlastné mená / 100 slov | 4,9 | 8,3 | 10,8 | 7,2 | 7,3 | 4,1–6,9 | +1,7 | 10/11 | ● (látka) |
| „, (predl.) ktor-“ / 100 viet | 33 | 30 | 32 | 35 | 38 | 27–37,5 | +1,1 | 7/11 | ● |
| dvojbodka / 100 viet | 9,4 | 4,3 | 2,3 | 6,3 | 4,5 | 5,0–11,4 | −1,5 | 9/11 | ● |
| odkazy „bola reč / sme videli / v kapitole o…“ / 1000 | 0,56 | 0,34 | 0,49 | 1,54 | 0,37 | 0–0,95 | −0,2 | 0/11 | |
| autorské „my“, úzke (uvidíme, pozrieme, nás…) / 1000 | 1,03 | 0,34 | 0,00 | 0,64 | 0,21 | 0–2,1 | −0,6 | 1/11 | |
| autorské „my“, široké (všetky tvary 1. os. mn. č.) / 1000 | 3,7 | 1,7 | 0,5 | 1,5 | 1,1 | 1,4–6,6 | −0,7 | 9/11 | ● |
| priemerná veta v úvodnej scéne | 15,3 | 13,1 | 15,6 | 16,2 | 15,4 | 14,1–18,1 | −0,1 | 2/10 | |
| MATTR (lexikálna pestrosť, okno 300) | 0,75 | 0,75 | 0,74 | 0,74 | 0,75 | 0,73–0,76 | −0,2 | 5/11 | |
| priemerná dĺžka slova (znaky) | 5,30 | 5,38 | 5,29 | 5,30 | 5,37 | 5,20–5,40 | +0,6 | 7/11 | |

Rozdelenie dĺžok viet (decily, slová):
A 7 · 9 · 11 · 13 · 15 · 18 · 20 · 24 · 28, F 8 · 10 · 12 · 15 · 17 · 19 · 22 · 25 · 30.
V F sa posunulo nahor celé rozdelenie o 1 – 2 slová, rovnako ako v C a D. Nejde len o niekoľko extrémne dlhých viet.

## 2. Po kapitolách

| kap. | slov | veta ⌀ | medián | ≤5 % | ≥30 % | viet/odsek | zač. predl. % | zač. konekt. % | otázky ‰ | by ‰ | vraj ‰ | podľa ‰ | čísla ‰ | mená % | dvojb./100v | „my“ šir. ‰ | scéna ⌀ | Delta k A |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 4229 | 17,5 | 16 | 4,5 | 10,3 | 6,5 | 14,9 | 7,9 | 0,24 | 4,5 | 1,42 | 2,8 | 2,8 | 4,1 | 10,7 | 6,6 | 14,5 | 0,98* |
| 2 | 2235 | 16,0 | 15 | 5,0 | 5,0 | 5,8 | 10,7 | 5,0 | 0,45 | 2,7 | 0,45 | 0,9 | 10,7 | 4,3 | 11,4 | 1,8 | 14,1 | 1,00* |
| 3 | 2180 | 15,8 | 14,5 | 8,7 | 5,8 | 6,6 | 13,8 | 6,5 | 0,46 | 3,7 | 1,38 | 0,0 | 9,6 | 6,9 | 8,7 | 1,4 | 18,1 | 0,90* |
| 4 | 1999 | 16,7 | 16 | 6,7 | 6,7 | 6,3 | 16,7 | 3,3 | 0,50 | 1,0 | 1,50 | 1,0 | 15,5 | 5,2 | 5,0 | 2,0 | 15,3 | 1,07* |
| 31 | 2340 | 16,7 | 15,5 | 3,6 | 6,4 | 5,4 | 30,0 | 0,7 | 0 | 0,4 | 0 | 4,3 | **41,9** | 8,1 | 2,1 | 0,4 | 14,3 | 1,03 |
| 32 | 1530 | 18,2 | 17 | 1,2 | 14,3 | 4,9 | **32,1** | 0,0 | 0 | 2,0 | 0 | 5,9 | **35,3** | 8,6 | 2,4 | 0,0 | 16,3 | **1,25** |
| 33 | 3087 | **19,5** | 18 | 3,8 | 13,3 | 5,5 | 20,9 | 1,9 | 0,32 | 1,9 | 0,32 | 5,2 | 28,8 | 9,5 | 8,2 | 0,0 | 17,6 | 0,97 |
| 34 | 2695 | 17,7 | 16,5 | 6,6 | 11,8 | 5,4 | 23,7 | 1,3 | 0 | 4,5 | 0 | 5,6 | 16,7 | 7,8 | 5,3 | 0,0 | 16,5 | 0,93 |
| 35 | 2340 | 17,6 | 16 | 5,3 | 9,8 | 5,8 | 22,6 | 1,5 | 0 | 0,9 | 0,85 | 6,0 | 19,7 | 7,1 | 4,5 | 3,0 | 17,6 | 1,05 |
| 36 | 1758 | 16,6 | 16 | 2,8 | 7,6 | 5,3 | 25,5 | 0,9 | 0 | 5,1 | 0 | 4,0 | 14,8 | 5,8 | 3,8 | 0,0 | 13,9 | 1,08 |
| 37 | 1707 | 17,1 | 16 | 4,0 | 7,0 | 5,3 | 21,0 | 2,0 | 0 | 0,6 | 0 | 5,3 | 20,5 | 7,1 | 3,0 | 2,3 | 15,7 | 1,04 |
| 38 | 3372 | 18,1 | 17,5 | 3,2 | 12,4 | 5,6 | 24,2 | 2,7 | 0 | 2,1 | 0 | 5,9 | 22,2 | 8,0 | 3,8 | 1,2 | 16,1 | 1,04 |
| 39 | 2488 | 18,7 | 17 | 4,5 | 14,3 | 5,1 | 20,3 | 3,8 | 0,40 | 2,4 | 0 | **8,4** | 19,3 | 8,2 | 3,0 | 1,2 | 14,6 | **1,22** |
| 40 | 2346 | 17,8 | 17 | 8,3 | 9,1 | 5,7 | 19,7 | 0,8 | 0,43 | 5,5 | 0 | 5,5 | 10,7 | 3,1 | 3,8 | 1,3 | 12,6 | 0,88 |
| Epilóg | 684 | 20,1 | 19 | 2,9 | 14,7 | 5,7 | 17,6 | 2,9 | 0 | 4,4 | 1,46 | 2,9 | 2,9 | 3,1 | 17,6 | 7,3 | – | **1,49** |

\* Pri kapitolách A je Delta počítaná metódou leave-one-out, teda k priemeru ostatných troch kapitol A. Až tieto hodnoty (0,90 – 1,07) sú férová miera bežného kolísania.

Vnútri F je rozptyl veľký:
- **Kap. 31 a 32 (slovenské kauzy)** sú najkronikárskejšie: 30 – 32 % viet začína predložkou, 35 – 42 čísel na 1000 slov, takmer nijaké konektory, otázky ani „my“.
- **Kap. 40** má profil najbližší A: veľa krátkych viet (8,3 %), kondicionál 5,5 ‰, najnižšia hustota mien a Delta 0,88.
- **Epilóg** je osobitný text. Je bohatý na úvahu (dvojbodka 17,6/100 viet, „my“ 7,3 ‰, „vraj“, „by“), no tvoria ho dlhé súvetia (20 slov na vetu). Pre jeho dĺžku (684 slov) sú jeho čísla nestabilné.

## 3. Zložitosť súvetí

Heuristika: hranica vety v súvetí je čiarka, bodkočiarka, dvojbodka alebo pomlčka, po ktorej nasleduje spojka alebo vzťažné slovo (aj s predložkou: „, v ktorom“), plus veta, ktorá sa začína podraďovacou spojkou („Keď…, …“). Hĺbka vnorenia je najdlhší rad vedľajších viet, ktoré idú za sebou bez návratu do hlavnej vety („…, ktorý…, že…, aby…“). Je to horný odhad, lebo niektoré takéto vety sú súradené, nie vnorené. Bezspojkové súvetia a priraďovanie bez čiarky („…uveril a prešiel rieku“) heuristika nezachytí.

| ukazovateľ | A | B | C | D | F | rozpätie A | z(F) |
|---|---|---|---|---|---|---|---|
| čiarky na vetu | 1,67 | 1,45 | 1,52 | 1,51 | 1,57 | 1,43–2,02 | −0,1 |
| podraďovacie spojky a vzťažné slová na vetu | 0,79 | 0,66 | 0,75 | 0,79 | 0,81 | 0,59–0,92 | +0,4 |
| priraďovacie spojky na vetu | 0,89 | 0,84 | 0,81 | 0,86 | 0,85 | 0,80–0,98 | −0,3 |
| podiel súvetí | 65 % | 59 % | 63 % | 66 % | 67 % | 58–73 | +0,5 |
| odhad viet v súvetí (klauzy na vetu) | 2,18 | 1,99 | 2,01 | 2,08 | 2,15 | 1,96–2,43 | +0,1 |
| vety s ≥ 3 klauzami | 32 % | 26 % | 26 % | 28 % | 30 % | 26–40 | −0,1 |
| vety s ≥ 2 vedľajšími vetami | 23 % | 18 % | 16 % | 19 % | 22 % | 14–33 | +0,2 |
| hĺbka vnorenia, priemer | 0,74 | 0,65 | 0,69 | 0,74 | 0,80 | 0,65–0,90 | +0,5 |
| vety s hĺbkou ≥ 2 | 13,9 % | 10,8 % | 9,1 % | 9,5 % | 13,3 % | 9,2–18,6 | +0,1 |
| vsuvky v pomlčkách / 100 viet | 0,16 | 0,37 | 0 | 0 | 0,44 | 0–0,83 | +0,6 |
| zátvorky / 100 viet | 0,78 | 0,37 | 2,54 | 0,90 | 0,74 | 0–2,14 | 0,0 |

**Stavba súvetia sa v F od A nelíši.** Všetky ukazovatele zložitosti ležia v pásme kapitol A, väčšinou blízko ich priemeru. Vety v F sú dlhšie o 1,3 slova, no nemajú viac viet v súvetí, viac čiarok ani hlbšie vnorenie. Predĺženie teda vzniká **vo vnútri jednoduchej vety**: pribudli predložkové skupiny, prívlastky, mená, dátumy a pripisovanie prameňu („podľa obžaloby“). Ukazuje to aj hustota predložiek v časti 5. Oproti C (Časť IV) sa F v súvetí skôr vrátila k A: vety s dvomi a viac vedľajšími vetami a s hĺbkou ≥ 2 sú opäť na úrovni A.

## 4. Pasívum a neosobné tvary

| ukazovateľ / 1000 slov | A | B | C | D | F | rozpätie A | z(F) |
|---|---|---|---|---|---|---|---|
| opisné pasívum (byť + príčastie: „bol popravený“, „boli zachytené“) | 1,69 | 1,02 | 0,97 | 0,77 | 0,86 | 0,89–2,13 | −1,3 |
| neosobné „sa“ + -lo („ukázalo sa“, „dalo sa“) | 1,22 | 2,05 | 1,10 | 1,93 | 1,44 | 0,47–3,00 | 0,0 |
| modálne neosobné (možno, treba, dá sa, zdá sa, údajne…) | 1,79 | 1,02 | 0,73 | 0,39 | 0,94 | 0,46–3,13 | −0,5 |
| spolu | 4,70 | 4,09 | 2,80 | 3,09 | 3,24 | 3,21–5,50 | −1,4 |
| „sa“ celkovo | 24,9 | 24,1 | 20,2 | 21,9 | 21,2 | 18,4–35,5 | −0,6 |

**Pasíva a neosobných tvarov F nemá viac, skôr menej** (na dolnom okraji pásma A). Text F nie je úradne neosobný. Činiteľ je takmer vždy pomenovaný, často inštitúciou („polícia“, „súd“, „NSA“, „FBI“): „V roku 1999 obvinila polícia dvoch údajných vykonávateľov…“. Neosobnosť F je iného druhu: rozprávač prenecháva tvrdenie prameňu („podľa vyšetrovania“, „podľa obžaloby“), nie neosobnému tvaru. Najčastejší neosobný tvar F je „ukázalo sa“ (10-krát).

## 5. Nominálnosť a referovanie

| ukazovateľ | A | B | C | D | F | rozpätie A | z(F) | F mimo |
|---|---|---|---|---|---|---|---|---|
| predložky / 100 slov | 10,3 | 11,6 | 12,9 | 12,5 | 12,2 | 9,9–10,6 | **+5,9** | 11/11 |
| podstatné mená na -osť/-nie/-tie/-cia / 100 slov | 1,94 | 1,95 | 1,91 | 2,05 | 2,20 | 1,83–2,20 | +1,5 | 8/11 |
| uvádzacie sloveso + „že“ (tvrdil, uviedol, oznámil, vyhlásil, priznal… že) / 1000 | 0,64 | 1,51 | 2,39 | 1,46 | 2,50 | 0–1,38 | +2,5 | 8/11 |
| „je/bol to…“ na 100 viet | 1,9 | 1,1 | 2,1 | 1,4 | 1,5 | – | – | – |

Hustota predložiek je **najostrejší a najstabilnejší rozdiel celého merania**. Všetkých desať kapitol 31–39 a Epilóg je nad maximom A, kap. 40 tesne pod jeho minimom. Ten istý posun majú B, C aj D, takže nejde o novinku Časti VI. Je to znak toho, že informácia sa ukladá do rozvitých vetných členov („v berlínskom parku Kleiner Tiergarten“, „na americkom veľvyslanectve v Afrike“), nie do slovies a viet. Referovanie cudzej reči cez „uviedol, že / vyhlásil, že“ je v F štvornásobné oproti A a je najvyššie zo všetkých skupín. Rekord má kap. 32 (5,9 ‰).

## 6. Burrows Delta na funkčných slovách

Vzdialenosť od centroidu A (84 funkčných slov, z-skóre na 41 textoch):

01 0,74 · 02 0,75 · 03 0,68 · 04 0,80 · 05 0,77 · 06 0,81 · 07 0,88 · 08 0,76 · 09 0,97 · 10 0,89 · 11 0,91 · 12 1,11 · 13 0,91 · 14 1,02 · 15 0,94 · 16 1,04 · 17 1,16 · 18 0,93 · 19 1,01 · 20 1,19 · 21 1,02 · 22 0,85 · 23 0,93 · 24 1,05 · 25 0,96 · 26 0,79 · 27 0,92 · 28 0,95 · 29 0,95 · 30 1,02 · **31 1,03 · 32 1,25 · 33 0,97 · 34 0,93 · 35 1,05 · 36 1,08 · 37 1,04 · 38 1,04 · 39 1,22 · 40 0,88 · Epilóg 1,49**

Hodnoty kap. 1–4 sú v tomto zozname skreslené nadol, lebo každá kapitola je súčasťou centroidu. Férovo porovnateľné sú hodnoty leave-one-out: **0,90 – 1,07**.

| skupina | priem. Delta kapitol ku kapitolám A | min – max |
|---|---|---|
| vnútri A (páry kapitol A) | **1,19** | 1,10 – 1,30 |
| B (7–9) | 1,12 | 0,91 – 1,26 |
| C (19–21) | 1,25 | 1,11 – 1,43 |
| D (24, 25, 27) | 1,18 | 1,04 – 1,34 |
| F (31–40 + Epilóg) | 1,26 | 0,97 – 1,76 |
| F bez Epilógu | **1,22** | 0,97 – 1,44 |

Kontrola na 150 najčastejších slovách dáva to isté poradie: vnútri A 1,04, B 1,08, C 1,25, D 1,13, F bez Epilógu 1,14.

Výklad:
- **F ako celok je v profile funkčných slov v pásme prirodzeného rozptylu A.** Priemer 1,22 je len o 0,03 nad priemerom párov vnútri A a pod ich maximom. Je na úrovni C (Časť IV) a o niečo ďalej než D.
- **Mimo pásma sú kap. 32 (1,25), kap. 39 (1,22) a Epilóg (1,49).** Hraničná je kap. 36 (1,08). Kap. 32 a 39 sú v pásme kapitol 12, 17 a 20 z predchádzajúcich častí (1,11 – 1,19), ktoré sa vtedy hodnotili ako vrchol odklonu. Epilóg je krátky (684 slov) a žánrovo iný (úvaha bez príbehu), preto je jeho Delta málo spoľahlivá.
- Kap. 33, 34 a 40 sú od A bližšie (0,88 – 0,97) než kap. 9 alebo 12.

### Funkčné slová: čo v F ubudlo a čo pribudlo
Rozdiel z-skóre centroidov a výskyt na 1000 slov v A → F (v zátvorke B, C, D).

**Zriedkavejšie v F:**
- argumentačné a logické spojky a častice:
  - napokon 1,03 → 0,29 (0,45 / 0,73 / 0,64)
  - tak 3,48 → 1,85 (2,05 / 1,58 / 3,22)
  - preto 1,41 → 0,53 (1,71 / 0,85 / 0,77)
  - len 4,89 → 2,79 (1,93 / 1,83 / 2,32)
  - takže 0,38 → 0,12
  - totiž 0,09 → 0
  - ale 2,44 → 1,56
  - alebo 1,79 → 1,03
- časovo-podmienková spojka **keď** 4,32 → 2,05, menej než v B, C aj D (3,5 – 4,2). Toto je nové.
- porovnávacie **ako** 8,74 → 6,24
- sponové a existenčné tvary **je** 7,05 → 4,03, **sú** 2,82 → 0,82, **bola** 2,16 → 0,66. Ubudli charakterizujúce a hodnotiace vety typu „X je/bol(a) Y“.
- **ona, jej** (látka: A má Rahab, Alžbetu a Máriu Stuartovnu, F takmer výlučne mužských aktérov a inštitúcie)
- ukazovacie **ten**, **ku**

**Častejšie v F:**
- **podľa** 1,50 → 5,59 (3,07 / 3,17 / 3,22): najsilnejší jednotlivý signál celého merania, takmer dvojnásobok úrovne B – D
- predložky **na** 13,9 → 19,8, **v** 25,0 → 31,6, **z** 8,6 → 11,6, **so** 0,66 → 1,44, **nad**, **pri**, **od**
- vzťažné **ktoré** 2,72 → 4,72, **ktorým** 0,38 → 0,78
- **že** 9,9 → 12,0 (referovanie)
- **predtým** 0,47 → 0,90
- **ho**, **im**, **tom**

Je to ten istý vzorec, ktorý 27. 11. ukázala skupina D: modálno-argumentačný súbor slov A (len, tak, preto, napokon, takže, ale, keď) proti opisno-pripisovaciemu súboru (na, v, z, podľa, ktoré, že). V F je silnejší v „podľa“, predložkách a v úbytku „keď“. Slabší je v „ktor-“ (D 5,66 pri „ktoré“).

## 7. Úvodné scény
F má 10 scén (Epilóg žiadnu) s 1 463 slovami. Priemerná veta 15,4 (A 15,3), medián 14 (A 15,5), krátke vety ≤ 8 slov 17 % (A 21 %). Priemer posledných troch viet scény je 12,9 (A 12,9). **Scény sú v pásme A** a, na rozdiel od D (16,2 a 14,6 na konci), sa opäť končia kratšími vetami. Najdlhšie vety majú scény kap. 33 a 35 (17,6), najkratšie kap. 40 (12,6).

## 8. Odseky: prvá a posledná veta
| | prvá veta odseku | posledná veta odseku | posledná veta ≤ 8 slov |
|---|---|---|---|
| A | 14,4 | 17,0 | 11 % |
| B | 15,0 | 15,0 | 21 % |
| C | 17,9 | 19,4 | 14 % |
| D | 14,8 | 18,1 | 13 % |
| F | 16,9 | 18,0 | 14 % |

Odseky v F vstupujú dlhšou vetou než v A (o 2,5 slova). Najčastejšie je to dátum alebo predložková skupina, napríklad „V januári 2000 cestoval Saudskoarabčan Chálid al-Mihdhár do Malajzie na stretnutie, o ktorom CIA vedela, že ho organizuje al-Káida.“ (kap. 34). Odseky F sú kratšie (5,4 vety, A 6,3). Je ich však viac, takže text je členitejší, no každý odsek obsahuje menej viet úvahy.

## 9. Citáty na porovnanie (presné reťazce zo súborov)

**Otázka v hlavnom texte.**
- A, 4 otázky na 10,6 tisíc slov, všetky otvárajú výklad:
  - „Prečo Ramesses beduínom uveril?“ (kap. 1)
  - „Prečo potom čierne komory nezostali bez práce?“ (kap. 4)
- F, 3 otázky na 24,3 tisíc slov, z toho jedna je citát motta:
  - „Čo sa stane s tajnými službami a s tajomstvami vôbec, keď časť práce, ktorú doteraz robili ľudia, prevezmú stroje?“ (kap. 39)
  - V kap. 31, 32 a 34–38 nie je v hlavnom texte ani jedna otázka.

**Krátka veta.**
- V A je to myšlienkový kĺb:
  - „Beduíni teda nepovedali nič nové.“ / „Lenže zhoda ešte nie je overenie.“ (kap. 1)
  - „Phelippes však nepotreboval kľúč.“ / „A textu mal čoraz viac.“ (kap. 3)
- V F prevažuje holý fakt alebo uzáver kauzy:
  - „Svěchota zomrel v roku 2004.“ (kap. 31)
  - „Riaditeľka úradu odstúpila.“ (kap. 35)
  - „Rusko to poprelo.“ (kap. 39)
- Kĺby typu A sa vracajú hlavne v kap. 40: „Tajné služby to robili vždy.“ … „Teraz to musí robiť každý.“, „Stačí počkať.“

**Konektor na začiatku vety.**
- A má 39 takých viet (6,1 %), napríklad „Lenže zhoda ešte nie je overenie.“
- F má 23 (1,7 %). Keď sa konektor objaví, má rovnakú funkciu ako v A: „Lenže práve útoky z 11.~septembra ukázali, že ani najväčšie uši sveta nestačia, ak nikto nespojí, čo počuli.“ (kap. 33), „A odtlačky prstov si človek nezmení ako krycie meno.“ (kap. 35)

**Pripisovanie prameňu.**
- A: „vraj“ 13-krát, napríklad „Ľudovít XIII. vraj na smrteľnej posteli povedal kráľovnej…“ (kap. 4).
- F: „podľa“ 136-krát, „vraj“ 4-krát. Príklady:
  - „Akciu podľa obžaloby riadil Svěchota a jej priebeh kontroloval Lexa.“ (kap. 31)
  - „…ho podľa obžaloby nechali v kufri jeho mercedesa, podľa policajného vyšetrovania na zadnom sedadle.“ (kap. 31): dve pripísania v jednej vete
  - „Číňania vraj posielajú tisíce obyčajných ľudí…“ (kap. 35)

**Referovanie so zreťazeným „že“.** „A 18.~februára prezident Joe Biden vyhlásil, že je presvedčený, že sa Putin rozhodol zaútočiť.“ (kap. 39) Je to súčasne začiatok konektorom, dátum, uvádzacie sloveso a vnorenie hĺbky 2.

**Dvojbodka.**
- V A uzatvára úvahu: „…ponúkla príležitosť, o akú každý mladý vojvodca stojí: zmocniť sa mesta skôr, než nepriateľ stihne prísť.“ (kap. 1)
- V F častejšie uvádza zoznam alebo fakt: „Hromadné sledovanie pritom nie je len americká a britská vec: v Rusku musia telekomunikační operátori podľa zákona prevádzkovať zariadenia systému SORM, …“ (kap. 33, 55 slov).

**Autorské „my“.**
- A: „…ako uvidíme v desiatej kapitole“ (kap. 1). Má výhľadový charakter, sprevádza čitateľa dopredu.
- F: „Tu nás zaujíma, ako sa vyšetrovatelia k týmto dôstojníkom dostali.“ (kap. 38). Spolu s „ako sme videli v štrnástej kapitole“ (kap. 35) a „V kapitole o jedoch sme opísali…“ (kap. 38) má „my“ v F prevažne spätný, odkazovací charakter.

## 10. Látka, alebo štýl
Aj s ohľadom na látku sa dajú rozdiely roztriediť do troch skupín.

**Prevažne látka:**
- čísla (súdne konania, dátumy, peniaze),
- vlastné mená a skratky inštitúcií (SIS, NSA, FBI, GRU),
- úbytok „ona/jej“,
- časť „podľa“ a referovania „že“. Súčasná kauza sa inak ako cez obžalobu, rozsudok a správu rozpovedať nedá; v A boli prameňom Herodotos a Tacitus a stačilo „vraj“.

**Prevažne štýl** (nevysvetlí sa témou, lebo kap. 40 a Epilóg s rovnakou súčasnou látkou majú profil bližší A):
- úbytok konektorov na začiatku vety a slov „napokon, preto, tak, takže, len, keď“,
- úbytok otázok a „vraj“,
- menej viet na odsek,
- prírastok dátumových a predložkových začiatkov viet. V kap. 31 a 32 je to 30 – 32 % viet.

**Zmiešané:**
- dlhšia veta a vyššia hustota predložiek. Súčasná látka má viac rozvitých pomenovaní („Vrchný krajinský súd v Berlíne“), no rovnaký posun mali už C a D,
- hustota „podľa“: až 136 výskytov a nárast, ktorý presahuje aj C a D so silne dokumentárnou látkou, ukazujú aj na návyk.

## 11. Čo je za hranicou bežného kolísania kapitol A (●●)
Zoradené približne podľa sily:
1. **predložky na 100 slov** (z +5,9; mimo všetkých 11 textov F),
2. **vety začínajúce predložkou** 14 % → 24 % (z +3,8; 11/11),
3. **„podľa“** 1,5 → 5,6 ‰ (z +3,7; 11/11),
4. **vety začínajúce dátumom/rokom** 1,3 % → 6,0 % (z +3,1),
5. **viet na odsek** 6,3 → 5,4 (z −2,6; 11/11),
6. **referovanie „uviedol/vyhlásil, že“** 0,6 → 2,5 ‰ (z +2,5),
7. **otázky v hlavnom texte** 0,38 → 0,12 ‰ (z −2,4; malé počty),
8. **čísla** (z +2,4; látka),
9. **medián vety** 15 → 17 (z +2,2),
10. **„vraj“** 1,22 → 0,16 ‰ (z −2,1),
11. **vety začínajúce konektorom** 6,1 % → 1,7 % (z −2,0).

**Hraničné (●):**
- priemerná veta 17,9 (z +1,9),
- vety ≥ 30 slov 10,8 %,
- vety ≤ 5 slov 4,4 %,
- vlastné mená,
- dvojbodka 4,5,
- „, ktor-“ 38 na 100 viet.

**V pásme A:**
- stavba súvetí (čiarky, spojky, podiel súvetí, počet klauz, hĺbka vnorenia),
- pasívum a neosobné tvary (skôr menej ako v A),
- kondicionál,
- odkazy na iné kapitoly (pokles z D 1,54 na 0,37 ‰),
- lexikálna pestrosť, dĺžka slova,
- úvodné scény,
- **Burrows Delta F ako celku**.

Mimo pásma Delty sú len kap. 32, 39 a Epilóg.

## 12. Porovnanie s minulými skupinami
- F pokračuje v smere, ktorý začal v B a vyvrcholil v C. V niektorých znakoch C prekonáva:
  - „podľa“,
  - dátumové začiatky viet,
  - vety ≥ 30 slov,
  - referovanie,
  - počet viet na odsek.
- V iných je bližšie k A než C:
  - menej mien,
  - viac dvojbodiek,
  - súvetia s viacerými vedľajšími vetami na úrovni A,
  - konektory a „my“ o niečo častejšie ako v C,
  - Delta na úrovni C (1,22 proti 1,25).
- Oproti D zmizol nový zvyk odkazov na iné kapitoly (1,54 → 0,37 ‰) a scény sa vrátili ku kratším koncovým vetám. Pribudli však dátumové začiatky a „podľa“ (3,2 → 5,6 ‰).

## 13. Obmedzenia
- Delenie viet a rozpoznávanie mien sú heuristické. Iniciála pred veľkým písmenom („typu B. Ak by…“) občas zlúči dve vety.
- Súvetia sa merajú len cez spojky po interpunkcii, bez syntaktického analyzátora (pre slovenčinu nie je v prostredí k dispozícii).
- Pasívne príčastia sa rozpoznávajú podľa koncoviek s krátkym zoznamom výnimiek, takže v číslach je šum.
- A má len štyri kapitoly, preto je rozpätie A úzke a z-skóre citlivé.
- Epilóg (684 slov) a kap. 32 (1 530 slov) sú krátke texty s nestabilnými číslami.

## Zhrnutie zistení (bez rozhodnutí)
1. F sa od A **nelíši slovníkom, registrom, stavbou súvetí ani podielom pasíva**. Vety nie sú zložitejšie: majú rovnako veľa vedľajších viet a rovnakú hĺbku vnorenia ako v A.
2. F sa od A líši **tým, čím sa veta plní a ako sa začína**. Veta je dlhšia o 1 – 2 slová, a to vďaka predložkovým skupinám, menám, dátumom a pripisovaniu prameňu. Každá štvrtá veta sa začína predložkou, každá šestnásta dátumom. Konektory, otázky, „vraj“ a argumentačné častice (napokon, preto, takže, len) ubudli. Pribudlo „podľa“ (takmer štvornásobne oproti A) a referovanie „vyhlásil, že“.
3. Podľa funkčných slov je F ako celok **v pásme prirodzeného rozptylu A**, na úrovni C (Časť IV). Odchyľujú sa kap. 32 a 39, najbližšie k A je kap. 40.
4. Úvodné scény sú v pásme etalónu. Hlas rozprávača je v hlavnom texte F výrazne referentskejší: tvrdenie pripisuje prameňom a málo sa pýta.
