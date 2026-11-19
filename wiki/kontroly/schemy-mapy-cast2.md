# Kontrola schém a máp – Časť II

Nezávislá kontrola Časti II (kap. 5 – 8), 2026-11-19. Správa agenta bez úprav.

KONTROLA SCHÉM, MÁP A GRAFOV: Časť II (kap. 5 – 8)

Do projektu som nič nezapísal. Rendery, výrezy a upravené kópie skriptov s overenými návrhmi opráv sú v /tmp/claude-0/-home-user-kniha-tajne-sluzby/4a83fbb5-554a-511a-a385-aa18947064c0/scratchpad/kontrola-schemy2/ (skúšobné rendery sú v podpriečinku test/: mapa_ch05_newyork.png, mapa_ch05_1805.png, mapa_ch06_lincoln.png, mapa_ch07_vieden.png, mapa_ch08_telegram.png). Skripty som spúšťal s `-I -B`, takže nevznikol ani __pycache__ v nastroje/.

Ako som meral: Všetky mapy sú vysadené na šírku 946 px pri 150 dpi, čo je 454 pt = 16,0 cm. Podľa toho vychádzajú mierky: NY 340,2 pt → 1,333, mapa 1805 396,9 pt → 1,143, Lincoln 368,5 pt → 1,231, Viedeň a telegram 453,5 pt → 1,000. Písmo vysadené v Typste som vytiahol z PDF cez pdfplumber (strany 66 – 125) a zhoduje sa s výpočtom z kódu. Náhľad PDF (09:43) je novší ako posledný commit, takže zodpovedá aktuálnemu stavu.

1) VEĽKOSŤ PÍSMA

| prvok | najmenšie písmo (pt) | spĺňa 7 pt? |
|---|---|---|
| Časová os „Kde sme v čase“ (úvod kap. 5, 6, 7, 8; styl.typ) | 5,8 (roky „3000 pred n. l.“ … „1991“), 6,0 (podnadpis), 6,5 („KDE SME V ČASE“); názvy období 7,0 | NIE |
| Mapa 5.1 New York (12 → 16 cm, ×1,333) | 9,33 (Hudson, Long Island Sound, Atlantický oceán); body a legenda 10,0 | áno |
| Mapa 5.2 ťaženie 1805 (14 → 16 cm, ×1,143) | 8,0 (Dunaj, Rýn); body a legenda 8,57 | áno |
| Tabuľka Tallmadgeovej abecedy v úlohe 5.1 | 9,9 (0,9 em) | áno |
| Úloha 6.1: vlastnú tabuľku nemá, odkazuje na tab. 2.1 (Polybios) | 11,0 | áno |
| Mapa 6.1 Lincoln (13 → 16 cm, ×1,231) | 8,62 (Chesapeake); body 9,23 | áno |
| Mapa 7.1 Viedeň (16 → 16 cm, ×1,0) | 7,0 („Dunajský kanál“, mierka „200 m“); body 7,5 | áno, presne na hranici |
| Mapa 8.1 telegram (16 → 16 cm, ×1,0) | 7,5 (body, legenda) | áno |
| Štvorec ADFGX v úlohe 8.1 | 10,12 (0,92 em) | áno |
| Karta agenta (kap. 5 – 8) | 7,48 („KARTA AGENTA“) | áno |

2) NÁLEZY

[SM-1] Časová os (úvod kap. 5 – 8; v Časti I je rovnaká a minulá kontrola ju neodhalila) | písmo: roky majú 5,8 pt, podnadpis 6 pt, nadpis 6,5 pt | chyba | jasná oprava | V typst/styl.typ (funkcia casova-os) zmeniť: roky `size: 5.8pt` → `7pt`, podnadpis `6pt` → `7pt`, nadpis `6.5pt` → `7.5pt`. Názvy období nechať na 7 pt, pretože „stredovek a renesancia“ už teraz vypĺňa celú šírku políčka.

[SM-2] Mapa 5.2 ťaženie 1805 (kap. 5) | správnosť: trasa ide z Boulogne cez Štrasburg a Stuttgart priamo na Ulm zo západu, teda presne tam, odkiaľ Francúzov čakal Mack. Text pritom hovorí, že hlavné zbory Macka „obchádzali zo severu“, a popis mapy, že ho „obkľúčili“. Mapa tak zobrazuje Mackov omyl ako skutočnosť | chyba | smer je jasná oprava, podoba je sporná | V nastroje/mapa_ch05_1805.py nahradiť prvú `m.trasa` týmito tromi (overené renderom):
`m.trasa([(1.61, 50.73), (4.5, 50.0), (8.45, 49.4), (10.0, 49.1), (10.78, 48.72)], farba=CERVENA, sirka=1.6, sipka=False)` (Rýn pri Mannheime, Dunaj pri Donauwörthe),
`m.trasa([(10.78, 48.72), (10.45, 48.5), (10.08, 48.41)], farba=CERVENA, sirka=1.6)` (zovretie Ulmu z východu),
`m.trasa([(7.85, 48.55), (8.45, 48.2)], farba="#8A8A8A", sirka=1.2, styl="--")`.
Do legendy pridať `("Muratova jazda v Schwarzwalde (klam)", "#8A8A8A", "--")`. Mŕtvy riadok `(7.93, 48.67, None, …)` sa dá vymazať.

[SM-3] Mapa 5.2 (kap. 5) | správnosť: Rýn chýba v celom úseku Bazilej – Karlsruhe. Štrasburg preto stojí ďaleko od rieky, hoci text Schulmeisterovo rodisko umiestňuje „na pravom brehu Rýna neďaleko Štrasburgu“. Príčina je, že Natural Earth má tento úsek pod menom „Rhin“ | chyba | jasná oprava | mapa_ch05_1805.py: `m.rieky(["Danube", "Donau", "Rhine", "Rhein", "Rhin"], …)`. Nová trasa z SM-2 by inak preťala nápis Rýn, preto ho presunúť na `m.nazov(7.0, 50.45, "Rýn", …)`.

[SM-4] Mapa 5.2 (kap. 5) | čitateľnosť: horný tok Dunaja vedie popod nápis „Ulm (kapitulácia 20. 10.)“ a Dunaj za Prešporkom preťal „12.)“ | drobnosť | jasná oprava | Popis Ulmu `("Ulm\n(kapitulácia 20. 10.)", 6, -17, "left")`, Prešporku `(…, 2, -22, "center")` a názov `m.nazov(14.3, 47.05, "Rakúsko", …)`, aby sa nezrazil s Prešporkom (overené).

[SM-5] Mapa 5.1 New York (kap. 5) | čitateľnosť: popis „Oyster Bay (Townsendov dom)“ leží nad oboma bodmi a „dom)“ sedí priamo na bode Huntingtonu. Popis „Huntington (Hale sa vylodil)“ je zasa pod bodom Oyster Bay. Laik si miesta ľahko zamení | odporúčanie | jasná oprava | nastroje/mapa_ch05_newyork.py: Oyster Bay `-6, 2, "right"`, Huntington `0, 15, "center"` (overené).

[SM-6] Mapa 5.1 (kap. 5) | čitateľnosť: šípka Roeovej trasy prechádza slovom „Setauket“, Brewsterova bodkovaná čiara cez „L“ v „LONG ISLAND SOUND“ a „ATLANTICKÝ OCEÁN“ leží na pieskovom ostrove Rockaway/Long Beach | drobnosť | jasná oprava | Setauket `("Setauket\n(Woodhull)", 8, -12, "left")`, `m.nazov(-72.94, 41.03, "Long Island Sound", …)`, `m.nazov(-73.80, 40.548, "Atlantický oceán", …)` (overené). Polohy všetkých deviatich miest som overil, odchýlky sú do 1 – 2 km.

[SM-7] Mapa 6.1 Lincoln (kap. 6) | zrozumiteľnosť: na mape nie sú hranice štátov. Čitateľ nevidí, kde začína Maryland, o ktorý v texte ide, a trasa prechádza neoznačeným Delawarom | odporúčanie | sporné | Najlepšie doplniť do raw/mapy/ súbor ne_10m_admin_1_states_provinces (Natural Earth, voľné dielo) a nakresliť hranice PA/MD/DE tenkou čiarou SUS_HRANICA. Minimálne pridať `m.nazov(-75.55, 39.15, "Delaware", velkost=7.5, farba=TMAVA)`. Trasa, časy aj prestupy sedia s textom.

[SM-8] Mapa 6.1 (kap. 6) | čitateľnosť: nápis „CHESAPEAKE“ leží z polovice na súši západného brehu | drobnosť | jasná oprava | mapa_ch06_lincoln.py: `m.nazov(-76.33, 39.12, "Chesapeake", …)` (overené).

[SM-9] Mapa 7.1 Viedeň (kap. 7) | správnosť polohy: bod pošty (16.3776, 48.21045) leží uprostred Fleischmarktu, asi 100 – 150 m (0,7 – 1 cm na mape) západne od hlavnej pošty. Budova Alte Post stojí medzi Fleischmarktom, Postgasse a Dominikanerbastei a vchod má z Fleischmarkt 19 | odporúčanie | jasná oprava | nastroje/mapa_ch07_vieden.py: bod aj začiatok trasy dať na `(16.3790, 48.2100)`, popis `dx=-8, ha="right", dy=-14` (vpravo by narazil na Dunajský kanál; overené). Hotel Klomser je v poriadku: stál na Herrengasse 19 v Palais Batthyány a bod je od paláca asi 30 m.

[SM-10] Mapa 7.1 (kap. 7) | správnosť a čitateľnosť: `zvyraznit=("Hofburg", "Stephansdom")` Dóm nezvýrazní, lebo vo výreze wien-centrum.geojson žiadny „Stephansdom“ nie je, a chyba sa nikde neohlási. Nápis HOFBURG navyše križuje červený obrys | drobnosť | jasná oprava | Stephansdom doplniť do výrezu (nastroje/osm_vyrez.py), alebo ho zo `zvyraznit` vymazať. Hofburg: `m.nazov(16.3657, 48.2072, "Hofburg", velkost=7.5, …)` (overené, nápis sa celý zmestí do plochy).

[SM-11] Mapa 7.1 (kap. 7) | písmo: „200 m“ a „Dunajský kanál“ majú presne 7,0 pt, pretože mapa sa nezmenšuje | drobnosť | jasná oprava | nastroje/mapy.py, `PlanMesta.mierka`: `fontsize=7` → `7.5` (týka sa aj mapy 26.1), a v mapa_ch07_vieden.py dať „Dunajský kanál“ `velkost=7.5`.

[SM-12] Mapa 8.1 telegram (kap. 8) | správnosť: úsek Washington → Mexiko je nakreslený rovnako ako americká diplomatická linka a legenda ho datuje 16. 1. 1917. Text aj popis obr. 8.2 pritom hovoria, že telegram poslalo veľvyslanectvo 19. 1. obchodnou linkou Western Union cez Galveston | chyba | jasná oprava | nastroje/mapa_ch08_telegram.py: `m.trasa([(-77.0, 38.9), (-94.8, 29.3), (-99.1, 19.4)], farba=CERVENA, sirka=1.3, styl=(0, (4, 1.5, 1, 1.5)), sipka=True)` a do legendy `("obchodný telegraf cez Galveston (19. 1.)", CERVENA, (0, (4, 1.5, 1, 1.5)))` (overené).

[SM-13] Mapa 8.1 (kap. 8) | správnosť a nadväznosť na text: „švédska okľuka“ na mape pokračuje z Buenos Aires do Mexika, a to naprieč Andami. Text hovorí len „zo Štokholmu do Buenos Aires“ | drobnosť | sporné | Šípku ukončiť v Buenos Aires (z trasy vynechať `(-99.1, 19.4)`), alebo do textu doplniť, ako sa telegram dostal z Buenos Aires ďalej.

[SM-14] Mapa 8.1 (kap. 8) | čitateľnosť: modrá prerušovaná čiara prechádza cez „(Miestnosť 40)“ a „OCEÁN“, červená cez „Sayville“ a koniec slova „Washington“ | drobnosť | jasná oprava | Londýn `-24, -12, "right"`, Washington `-8, 2, "right"`, Sayville `6, -5, "left"`, `m.nazov(-42, 30, "Atlantický oceán", …)` (overené).

Bez nálezu:
- Tallmadgeova abeceda `efghijabcdomnpqrkluvwxyzst` sedí so stĺpcom na obr. 5.4 („heart“ → „bielv“, „but“ → „fwv“). Riešenie úlohy 5.1 BRITI CHYSTAJU UTOK NA je správne.
- Úloha 6.1: všetkých 11 čísel som prepočítal a vychádza AZEF JE AGENT.
- Štvorec ADFGX aj úloha 8.1 sú správne: UTOK RANO s kľúčom VLAK dáva GDAF GXAG XGDF GFGF.
- Dátumy na mape 1805 (20. 10., 13. 11., 2. 12., 26. 12.) a polohy miest na všetkých mapách sú správne.

3) CELKOVÉ HODNOTENIE

Šifrové tabuľky a úlohy v Časti II sú vecne bezchybné a všetko písmo na mapách aj v tabuľkách spĺňa 7 pt. Mapy sú navyše vysadené vo väčšej mierke než v Časti I, takže sú výrazne čitateľnejšie. Pod hranicou je len spoločná časová os na začiatku každej kapitoly (5,8 – 6,5 pt, SM-1), ktorú treba opraviť v styl.typ pre celú knihu. Vecne najvážnejšie sú dve chyby: mapa ťaženia 1805 kreslí francúzsky pochod presne tak, ako ho mylne čakal Mack, a chýba na nej Rýn pri Štrasburgu (SM-2, SM-3). Mapa telegramu zasa vydáva obchodnú linku z 19. 1. za diplomatickú linku zo 16. 1. (SM-12). Zvyšok sú posuny popisov o pár bodov a pošta na pláne Viedne posunutá asi o 120 m. Všetky navrhnuté súradnice som overil skúšobným renderom.
