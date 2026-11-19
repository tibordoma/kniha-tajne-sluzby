KONTROLA SCHÉM, MÁP A GRAFOV – Časť I (kap. 1 – 4) a kap. 26

Do projektu som nič nezapísal. Rendery a pomocný skript sú v /tmp/claude-0/-home-user-kniha-tajne-sluzby/4a83fbb5-554a-511a-a385-aa18947064c0/scratchpad/kontrola-schemy/

Ako som meral: Šírku sadzby som zmeral z renderu mapy 1.1 (945 px pri 150 dpi). Vychádza 453,5 pt = 16,0 cm, teda A4 s okrajmi auto. Pri písme vysadenom v Typste som veľkosti vytiahol priamo z PDF cez pdfplumber a sedia s výpočtom z kódu. Pri SVG s textom prevedeným na krivky som veľkosť vypočítal ako pt v skripte × (vysadená šírka / šírka SVG).

1) VEĽKOSŤ PÍSMA

| prvok | najmenšie písmo (pt) | spĺňa 7 pt? |
|---|---|---|
| Mapa 1.1 staroveký svet (16 cm → 100 %, mierka 1,000) | 6,0 („ARABSKÉ MORE“); body 7,5 | NIE |
| Obr. 1.6 Kautiljova sieť | 7,7 (popis karty 0,7 em) | áno |
| Tab. 1.1 Sun-c' | 9,68 (0,88 em) | áno |
| Tab. 2.1 Polybiov štvorec | 11,0 | áno |
| Obr. 2.4 Caesarov posun | 7,7 („otvorený/šifrový text“) | áno |
| Obr. 2.7 frekvencia písmen (16 cm → 100 %) | 7,0 (os y, hodnoty nad stĺpcami) | áno, presne na hranici |
| Mapa 3.1 Anglicko (10 cm → 62 % = 9,92 cm, mierka 0,992) | 5,46 („Lamanšský prieliv“ 5,5 pt); body 7,44 | NIE |
| Obr. 3.2 cesta listov | 7,26 (popis uzla 0,66 em) | áno, tesne |
| Nomenklátor v úlohe 3.1 | 7,48 („písmeno/znak“ 0,68 em) | áno |
| Obr. 4.4 Albertiho kotúč (viewBox 320 → 45 % = 204,1 pt, mierka 0,638) | 6,38 („otočný kruh“, „(Mobilis)“: 10 jednotiek); písmená 8,93 / 9,57 | NIE |
| Tab. 4.1 Vigenèrova tabuľka | 7,0 (set text 7pt) | áno, presne na hranici |
| Mapa 26.1 Moskva (16 cm → 100 %) | 6,5 („RIEKA MOSKVA“); body 7,5; mierka 7,0 | NIE |
| Obr. 26.3 rezonátor | 8,05 (0,62 em × 11 × 1,18) | áno |
| Obr. 26.9 laserový mikrofón | 8,05 | áno |

2) NÁLEZY

[SM-1] Mapa 1.1 (kap. 1) | písmo: „Arabské more“ má 6 pt | chyba | jasná oprava | nastroje/mapa_ch01_staroveky_svet.py: `m.nazov(64, 18, "Arabské more", velkost=7, voda=True)`.

[SM-2] Mapa 3.1 (kap. 3) | písmo aj čitateľnosť: „Lamanšský prieliv“ má 5,46 pt, zasahuje do francúzskeho pobrežia a takmer naráža na pravý okraj | chyba | jasná oprava | nastroje/mapa_ch03_anglicko_1586.py: `m.nazov(-1.6, 50.3, "Lamanšský prieliv", velkost=7.5, voda=True)`. Pri 7 až 7,5 pt sa nápis zmestí celý do vody stredného prielivu.

[SM-3] Mapa 3.1 (kap. 3) | čitateľnosť: bod Tixall čiastočne prekrýva veľký bod Chartley (sú od seba 5 km) | odporúčanie | sporné | V mape_ch03 dať Tixall menší posun (dx=-9, dy=-8) a Chartley `velky=False`, alebo výrez zmenšiť zo severu (rozsah lat_max 55.9 → 54.8), čím sa mapa zväčší a Škótsko s Írskom nezaberú tretinu plochy.

[SM-4] Mapa 3.1 (kap. 3) | správnosť a úplnosť: chýba Rye, kde zadržali Gifforda, hoci ho text spomína | drobnosť | sporné | Podľa želania pridať `(0.733, 50.950, "Rye (Giffordovo zatknutie)", ...)`.

[SM-5] Mapa 26.1 (kap. 26) | správnosť aj písmo: „RIEKA MOSKVA“ (6,5 pt) leží na súši, asi 160 m od vody (overené proti vodným plochám v moskva-centrum.geojson) | chyba | jasná oprava | nastroje/mapa_ch26_moskva.py: `m.nazov(37.627, 55.7489, "rieka Moskva", velkost=7, voda=True)`. Na tejto rovnobežke je voda medzi 37,620 a 37,634, nápis sa celý zmestí do koryta východne od Kremľa.

[SM-6] Obr. 4.4 Albertiho kotúč (kap. 4) | písmo: „otočný kruh“ a „(Mobilis)“ majú 6,38 pt | chyba | jasná oprava | nastroje/schema_ch04_alberti.py: `font-size="10"` → `font-size="12"` (7,66 pt). Iná možnosť je zväčšiť obrázok v ch04.typ na `width: 50%` a zároveň písmo nastaviť na 11.

[SM-7] Obr. 4.4 Albertiho kotúč (kap. 4) | čitateľnosť a správnosť: písmená sú otočené po polomere, takže v dolnej polovici stoja hore nohami. Vnútorný kruh pritom obsahuje dvojice b/q, d/p a n/u, a otočené „q“ vyzerá ako „b“, „m“ ako „w“. Laik si šifrovú abecedu nemusí prečítať správne | odporúčanie | sporné (radiálne písmo je historicky verné) | V schema_ch04_alberti.py pre uhly 90° < deg < 270° pridať +180° (písmená budú čitateľné zvonka), alebo transform rotate pri vnútornom kruhu vynechať.

[SM-8] Obr. 4.4 (kap. 4) | zrozumiteľnosť: popis spomína „pevný kruh (Stabilis)“, ale na obrázku popísaný nie je | drobnosť | jasná oprava | Pridať text „pevný kruh (Stabilis)“ mimo kotúča alebo vetu z popisu upraviť.

[SM-9] Obr. 3.2 Cesta listov (kap. 3) | správnosť logiky toku: šípka ↓ ide od Phelippesa k sládkovi (stĺpec 4), ale Gifford v dolnom rade („odovzdá list sládkovi“) nemá odnikiaľ prívod. Z obrázka sa tak zdá, že list ide Phelippes → sládok a zároveň Gifford → sládok, a Walsingham je v hlavnej reťazi | chyba | jasná oprava | V ch03.typ (schema-cesta-listov) dať ↓ do posledného stĺpca: `[], [], [], [], [], [], align(center, text(fill: p, size: 1.1em)[↓])`. Popis Walsinghama zmeniť na napr. „číta odpis, originál ide späť Giffordovi“. Iná možnosť je dať Walsinghama ako bočnú vetvu s prerušovanou šípkou „odpis“.

[SM-10] Obr. 3.2 (kap. 3) | čitateľnosť: uzly majú rôznu výšku (dva verzus jeden riadok), takže červené pruhy navrchu nie sú v jednej línii | drobnosť | jasná oprava | V `uzol` pridať `height: 3.4em` alebo `height: 100%`, prípadne nastaviť zarovnanie mriežky na `top`.

[SM-11] Obr. 26.3 rezonátor (kap. 26) | správnosť: „strieborná medená ‚plechovka‘“ je protirečivé spojenie | odporúčanie | jasná oprava | ch26-schemy.typ: „postriebrená medená ‚plechovka‘“. Rovnako opraviť wiki/pripady/erb-spaso-1945.md.

[SM-12] Obr. 26.3 (kap. 26) | správnosť, nesúlad s textom: schéma uvádza membránu 0,075 mm, text „sedem stotín milimetra“ (0,07) | drobnosť | jasná oprava | Zjednotiť: v texte „necelých osem stotín“, alebo v schéme „0,07 mm“.

[SM-13] Obr. 26.3 (kap. 26) | čitateľnosť: odkazová čiara kolíka prechádza slovom „mikrofón“ | drobnosť | jasná oprava | ch26-schemy.typ: začiatok čiary `(7.3cm, 0.6cm)` → `(7.6cm, 0.95cm)`.

[SM-14] Obr. 26.3 (kap. 26) | zrozumiteľnosť: anténa (23 cm) a dutina (19 mm) sú nakreslené približne rovnako veľké, a popis „Rozmery podľa … rozborov“ môže naznačovať, že ide o mierku | odporúčanie | sporné | Do popisu doplniť „(nie v mierke)“.

[SM-15] Obr. 26.9 laserový mikrofón (kap. 26) | čitateľnosť: bodkovaná čiara Lamphone prechádza nápisom „odrazený lúč sa chveje s rečou“ (cez „chveje s“) | odporúčanie | jasná oprava | ch26-schemy.typ: popis posunúť na `_na(3.0, 3.05, …)` alebo ho skrátiť na „odrazený lúč nesie reč“, či zalomiť na 2 riadky pri x = 3.3.

[SM-16] Obr. 26.9 (kap. 26) | čitateľnosť: „laser“ a „prijímač → zvuk“ sú v rámčekoch prilepené k hornému okraju. „ďalekohľad + senzor“ sa láme do dvoch riadkov v rámčeku vysokom 0,65 cm. Vonkajší oblúk zvuku sa dotýka žiarovky | drobnosť | jasná oprava | V rámčekoch obsah `align(center + horizon, …)`, rámček ďalekohľadu zvýšiť na 0.9cm alebo rozšíriť na 2.8cm, polomer oblúkov zmenšiť (`0.3 + i * 0.25`).

[SM-17] Obr. 26.3 a 26.9 (kap. 26) | písmo, skryté riziko: `_popis` má základ 0,62 em = 6,82 pt a 7 pt splní len vďaka scale(118%) v ch26.typ | drobnosť | sporné | V ch26-schemy.typ zvýšiť `velkost: 0.62em` na 0.66em, alebo zmenu mierky v ch26.typ držať zdokumentovanú.

[SM-18] Mapa 1.1 (kap. 1) | správnosť a nadväznosť na text: „Súsy“ ani „Pátaliputra“ sa v texte kap. 1 nevyskytujú (text hovorí len o perzskom Kýrovi a o Maurjovcoch) | drobnosť | sporné | Buď doplniť meno do textu, alebo štítok upraviť na „Perzská ríša (Súsy)“ / „ríša Maurjovcov (Pátaliputra)“. Ostatné polohy som overil (Kadéš, Jericho, Utika, Kalkriese, Rím, Suzhou, Patna, Súsy) a sú správne.

[SM-19] Mapa 1.1 (kap. 1) | čitateľnosť: na starovekej mape sú dnešné štátne hranice, ktoré hlavne v Afrike a Arábii robia šum | drobnosť | sporné | V mapy.py dať v `podklad` voliteľný parameter `hranice=False` (edgecolor = SUS) a použiť ho v ch01.

[SM-20] Obr. 1.6 Kautiljova sieť (kap. 1) | čitateľnosť: spojnica od kráľa visí vo vzduchu (medzera nad aj pod ňou) a nerozvetvuje sa k dvom stĺpcom | drobnosť | jasná oprava | V ch01.typ buď spojnicu vypustiť, alebo nakresliť T-rozvetvenie (vodorovná čiara cez oba stĺpce) a zrušiť `v(-0.3em)`, ktoré medzery nezatvorí. Obsahovo som 5 + 4 druhy proti Arthašástre I, 11 – 12 overil a sú v poriadku.

[SM-21] Obr. 2.4 Caesar (kap. 2) | čitateľnosť: „otvorený text“ a „šifrový text“ sú v stĺpci auto zarovnané rôzne | drobnosť | jasná oprava | V caesar-posun obaliť oba popisy do `align(right, …)`. Vecne je obrázok správny: PRISNE TAJNE → SULVQH WDMQH.

[SM-22] Tab. 4.1 Vigenère (kap. 4) | písmo a zrozumiteľnosť: písmo 7 pt je presne na hranici, hoci miesta je dosť (27 stĺpcov po 16,8 pt). Chýba aj označenie osí „kľúč / správa“ | odporúčanie | jasná oprava | V ch04.typ `set text(size: 8pt)`. Do rohovej bunky dať „kľúč↓ správa→“ (6,5 pt by bolo málo, preto radšej len šípky). Prípadne zvýrazniť riadok V a stĺpec P pre príklad V + P = K. Vecne je tabuľka správna a úlohu 4.1 som overil: KWWWE… s kľúčom VIEDEN = POSTA PRIDE O SIEDMEJ RANO.

[SM-23] Nomenklátor v úlohe 3.1 (kap. 3) | správnosť, anachronizmus: šifrová abeceda je rozloženie klávesnice QWERTY (až 19. storočie) a „znaky“ sú latinské písmená, nie symboly, ako ich opisuje text | drobnosť | sporné | Ak to nemá byť zámerný vtip, použiť náhodnú permutáciu alebo symboly. Riešenie (EIET DTFQ, OEI, C) som overil a je správne.

[SM-24] Obr. 2.7 graf frekvencie (kap. 2) | písmo: popisy osi y a hodnoty majú presne 7,0 pt, os y je v sivej #8C857A | drobnosť | jasná oprava | V nastroje/graf_ch02_frekvencia.py dať `fontsize=7.5` pre yticklabels aj hodnoty nad stĺpcami. Dáta sedia s JSON aj s textom (A > O > E > I), Q je správne vynechané.

Bez nálezu: Tab. 1.1 Sun-c' a Tab. 2.1 Polybios (S = 4 – 3 je správne).

3) CELKOVÉ HODNOTENIE

Schémy sú vecne vo veľkej väčšine správne. Polohy na mapách, abecedy, Caesarov posun, Polybiov štvorec, Vigenèrova tabuľka, Albertiho kruhy aj obe úlohy so šiframi som overil a sedia. Jediná skutočná logická chyba je v toku listov na obr. 3.2 (SM-9): šípka ↓ je v nesprávnom stĺpci. Ďalšie vecné chyby sú nápis rieky na súši na mape 26.1 (SM-5) a nesúlad „strieborná medená“ / 0,075 mm v schéme rezonátora (SM-11, SM-12). Hranicu 7 pt nesplnia štyri prvky: nápisy vodných plôch na všetkých troch mapách (6 / 5,5 / 6,5 pt) a stredový popis Albertiho kotúča (6,38 pt). Všetky štyri sa dajú opraviť jedným parametrom v skripte. Čitateľnosť ďalej zhoršujú hlavne prekryvy čiar s popismi v kap. 26 a otočené písmená na Albertiho kotúči; zvyšok sú kozmetické drobnosti v zarovnaní.
