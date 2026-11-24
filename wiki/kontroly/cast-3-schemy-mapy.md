# Kontrola Časti III – schémy a mapy

Nezávislá kontrola Časti III (kap. 9 – 13), 2026-11-20. Správa agenta bez úprav.

KONTROLA SCHÉM, MÁP A GRAFOV: Časť III (kap. 9 – 13)

Do projektu som nič nezapísal. Skripty som spúšťal len ako kópie v scratchpade s `-I -B`, takže v nastroje/ nevznikol ani __pycache__. Rendery strán, výrezy a upravené kópie skriptov s overenými návrhmi sú v /tmp/claude-0/-home-user-kniha-tajne-sluzby/4a83fbb5-554a-511a-a385-aa18947064c0/scratchpad/kontrola3/schemy/ (skúšobné PNG v podpriečinku test/). Simulácia Enigmy je v /tmp/claude-0/-home-user-kniha-tajne-sluzby/4a83fbb5-554a-511a-a385-aa18947064c0/scratchpad/kontrola3/schemy/enigma.py.

**Ako som meral:** Všetkých šesť SVG má šírku 453,54 pt (16 cm) a v PDF sú vysadené na šírku 945 px pri 150 dpi, čo je 453,6 pt. Mierka je teda u všetkých máp 1,000 a veľkosť písma v PDF sa rovná hodnote v skripte. Písmo vysadené v Typste som vytiahol z PDF cez pdfplumber (strany 137, 172, 173, 210) a zhoduje sa s výpočtom z kódu: 0,66 em × 11 pt × 1,18 = 8,57 pt a 0,62 em × 11 × 1,18 = 8,05 pt. Náhľad PDF (12:28) je novší ako všetky SVG a .typ súbory, takže zodpovedá aktuálnemu stavu.

1) VEĽKOSŤ PÍSMA

| prvok | najmenšie písmo (pt) | spĺňa 7 pt? |
|---|---|---|
| Mapa 9.1 útek lúštiteľov (×1,0) | 7,0 (PORTUGALSKO); body a legenda 7,5 | áno, presne na hranici |
| Obr. 9.3 cesta prúdu Enigmou (scale 118 %) | 8,57 (popisy aj písmená v krúžkoch) | áno |
| Mapa 10.1 Mincemeat | 7,5 (body, legenda) | áno |
| Mapa 10.2 Fortitude | 7,5 | áno |
| Mapa 11.1 cesty Noor a Hallovej | **6,5 (ŠVAJČIARSKO)**; Lamanšský prieliv 7,0 | **NIE** |
| Obr. 11.6 bezpečnostná kontrola (scale 118 %) | 8,05 („Dohoda…“, riadky výsledkov); písmená 9,09; nadpisy riadkov 8,57 | áno |
| Úloha 11.1 (tabuľku nemá, len šifrový riadok) | 9,35 (odkaz na riešenie); šifra 11,0 | áno |
| Mapa 12.1 odboj | 7,5 (Rakúsko, Maďarsko, body, legenda) | áno |
| Mapa 13.1 Tichomorie | **6,5 (NOVÁ GUINEA)**; Japonsko 7,5 | **NIE** |
| Tabuľka navajskej abecedy v úlohe 13.1 | 9,68 (0,88 em) | áno |

2) NÁLEZY

[SM-1] Mapa 11.1 (kap. 11) | písmo: „Švajčiarsko“ má 6,5 pt | chyba | jasná oprava | nastroje/mapa_ch11_cesty.py: `m.nazov(8.2, 46.9, "Švajčiarsko", velkost=7.5, …)` (overené, zmestí sa).

[SM-2] Mapa 13.1 (kap. 13) | písmo: „Nová Guinea“ má 6,5 pt | chyba | jasná oprava | nastroje/mapa_ch13_tichomorie.py: `m.nazov(142, -4, "Nová Guinea", velkost=7.5, …)` (overené).

[SM-3] Mapa 12.1 (kap. 12) | správnosť a zrozumiteľnosť: z riek sa kreslí len Labe a Dunaj. Vltava a Morava v Natural Earth 50m nie sú, takže Praha nestojí na nijakej rieke. Váh nie je ani v dátach 1:10m, takže „Skalka nad Váhom“ stojí bez Váhu. Chyba sa nikde neohlási | odporúčanie | Vltava a Morava sú jasná oprava, Váh je sporný | `m.rieky(["Vltava", "Elbe", "Danube", "Morava"], mierka="10m")`; overené, Vltava aj Morava sa vykreslia a s popismi sa nezrazia. Váh treba doplniť z OSM, alebo ho zo zoznamu vymazať, aby nemiatol.

[SM-4] Mapa 12.1 (kap. 12) | zrozumiteľnosť: šípka Gabčíkovho úteku končí v prázdnom priestore bez názvu. Text (krabica „Na cestách“) hovorí, že v Krakove vstúpil do čs. vojska. Navyše prerušovaná čiara preťala „P“ v popise Poluvsia | odporúčanie | jasná oprava | Do `body` pridať `(19.94, 50.06, "Krakov", 0, 10, "center", False, TMAVA)` a Poluvsiu dať posun `7, -9, "left"` (overené).

[SM-5] Mapa 12.1 (kap. 12) | správnosť polohy: bod Poluvsia (18.67, 49.03) leží asi 11 km južne od Rajeckých Teplíc, za Rajcom. Poluvsie je časť Rajeckých Teplíc, približne (18.69, 49.14) | drobnosť | jasná oprava (presné súradnice overiť v OSM) | mapa_ch12_odboj.py: bod Poluvsia aj medzibod trasy posunúť na skutočnú polohu a potom znova skontrolovať popis.

[SM-6] Mapa 10.1 Mincemeat (kap. 10) | správnosť: legenda „cesta tela a dokumentov“ nesedí. Telo zostalo v Huelve (pitva, hrob na cintoríne Soledad) a do San Fernanda a Madridu putoval len kufrík. Popis mapy aj text hovoria o ceste dokumentov | odporúčanie | jasná oprava | mapa_ch10_mincemeat.py: položku legendy zmeniť na `("cesta kufríka s dokumentmi", SIVA, "--")` (overené, zmestí sa).

[SM-7] Mapa 10.1 (kap. 10) | čitateľnosť: bodkovaná trasa Seraphu začína uprostred mora pri 43,5° s. š., hoci legenda hovorí „z Greenocku“, a prechádza cez „Hu“ v nápise Huelva | drobnosť | jasná oprava | `m.trasa([(-11.0, 52.0), (-10.0, 38.0), (-7.2, 37.0)], farba=CERVENA, sirka=1.4, styl=":")` (overené: trasa vchádza od horného okraja a nápis Huelva je voľný).

[SM-8] Mapa 11.1 (kap. 11) | správnosť a čitateľnosť: Hallovej návrat (prerušovaná čiara Beg-an-Fry → Haute-Loire) prechádza presne bodom Angers, takže to vyzerá, akoby išla cez miesto, kde pristála Noor. Text hovorí, že vysielala „z dedín južne od Paríža“. Šípka zároveň prekrýva „H“ v popise Haute-Loire | odporúčanie | jasná oprava | `m.trasa([(-3.75, 48.70), (2.3, 47.9), (4.30, 45.06)], farba=TMAVA, sirka=1.3, styl="--")` a popis `(4.30, 45.06, "Haute-Loire (1944)", -6, -9, "right", …)` (overené: nekríži ani Angers, ani Hallovej trasu z Lyonu).

[SM-9] Mapa 9.1 (kap. 9) | správnosť: plná čiara vedie z Cadixu priamo k Ax-les-Thermes. Text pritom opisuje cestu cez Cannes, Marseille, Toulouse a Perpignan a plná čiara je v legende „útek“, nie „zjednodušene“ | drobnosť | sporné | V mapa_ch09_utek.py dať úseku Cadix → Pyreneje `styl="--"`, alebo trasu viesť cez Perpignan (2.90, 42.70) s bodom (neoverené renderom).

[SM-10] Mapa 9.1 (kap. 9) | čitateľnosť: let Gibraltár → Londýn preťal „PC“ v „PC Bruno“ a trasa Bruno → Cadix preťala „FRANCÚZSKO“. Obe bodkované čiary (more do Gibraltáru a let do Londýna) v Portugalsku splývajú a pretínajú „PORTUGALSKO“ | drobnosť | prvá časť je jasná oprava, splývanie čiar je sporné | `m.trasa([(-5.35, 36.14), (-10.4, 41.0), (-6.5, 48.4), (-0.24, 51.6)], …, styl=":")` a `m.nazov(0.9, 46.3, "Francúzsko", …)` (overené: oba nápisy voľné). Na odlíšenie súbežných čiar rozdeliť legendu na „loďou“ (`":"`) a „lietadlom“ (napr. `(0, (4, 1.5, 1, 1.5))`).

[SM-11] Mapa 13.1 (kap. 13) | čitateľnosť: popis „Bougainville – zostrelenie Jamamota“ leží na Novej Británii a pri Novej Guinei, takže ho laik ľahko priradí k nesprávnemu ostrovu | drobnosť | jasná oprava | Bougainville `7, 2, "left"`, Guadalcanal `7, -4, "left"` (overené, oba popisy ležia v mori vedľa svojho bodu).

[SM-12] Obr. 11.6 schéma kontroly (kap. 11) | zrozumiteľnosť: v riadku „Marksova skúška“ sú HH červené rovnako ako dohodnutá chyba K v prvom riadku, kde červená znamená „všetko v poriadku“, a výsledok je vysadený červenou ako zlyhanie. Nie je ani jasné, že ide o správu z Londýna, nie od agenta | drobnosť | sporné | ch11-schemy.typ: nadpis riadku `[Marksova skúška (správa z Londýna)]`. Prípadne HH zvýrazniť sivou alebo obrysom namiesto plnej červenej.

[SM-13] Obr. 9.3 schéma Enigmy (kap. 9) | zrozumiteľnosť: „pravý rotor“ je na schéme vľavo a „ľavý“ vpravo. Vecne je to správne, lebo prúd vchádza najprv do pravého, ale laika to zarazí a text v „Ako to funguje“ to nevysvetľuje | drobnosť | sporné | Do vysvetlivky v ch09-schemy.typ (`_na(0, 2.05, …)`) alebo do popisu obrázka doplniť „rotory sa volajú podľa polohy v stroji; prúd vchádza najprv do pravého“.

[SM-14] Úloha 13.1 (kap. 13) | čitateľnosť: v riadku „Navajský rádista počuje…“ sa kódové slovo láme ako „WOL-LA-“ / „-CHEE“ (zopakovaný spojovník), takže čitateľ nevie, ako slovo presne vyzerá | drobnosť | jasná oprava | ch13.typ: každé kódové slovo obaliť do `#box[…]`, napr. `_#box[WOL-LA-CHEE]_`.

**Bez nálezu:**
- Obr. 9.3: simulácia Enigmy I (rotory I-II-III, reflektor B, krúžky AAA, poloha po stlačení AAB, prepojenia A–F a Q–Z) dáva presne A→F→B→J→Z→T→L→K→E→E ako na schéme.
- Obr. 11.6: K je naozaj 11. písmeno a indexy zvýraznenia sedia. Úloha 11.1: HROMYDIVO dáva 2-7-5-4-9-1-3-8-6 a výsledok SIEŤ PROSPER PADLA, OSTÁVAM SAMA; „EF“ označuje 5. a 6. slovo a počet slov 16 je správny.
- Úloha 13.1: všetkých osem dvojíc zodpovedá slovníku z roku 1945 a výsledok MIDWAY je správny.
- Polohy a dátumy na mapách sedia s textom aj wiki: Gretz-Armainvilliers, Uzès, Verviers 1931, Lamoricière 9. 1. 1942, Huelva 30. 4. 1943, Sicília 9. – 10. 7. 1943, Solún (zhodne s textom), Kent/Calais/Normandia, Angers 16./17. 6. 1943, zatknutie okolo 13. 10. 1943, Pforzheim, Dachau 13. 9. 1944, Beg-an-Fry 21. 3. 1944, Le Chambon (Haute-Loire), Lidice, Ležáky, Nehvizdy 29. 12. 1941, Terezín 20. 4. 1945, Tokio, Šanghaj, Midway, Pearl Harbor, Iwodžima, Guadalcanal, Bougainville.
- Prechod súše cez dátumovú hranicu na mape 13.1 funguje bez švov.
- Mapa 10.2 Fortitude je bez nálezu.
- Časová os v úvode kapitol má už 7 – 7,5 pt.

3) CELKOVÉ HODNOTENIE

Šifrové schémy a úlohy v Časti III sú vecne bezchybné: cestu prúdu Enigmou som overil simuláciou a obe úlohy prepočítal. Všetky mapy sú vysadené 1 : 1 (16 cm) a takmer všetko písmo má 7,5 pt alebo viac. Pod hranicou 7 pt sú len dva názvy krajín, „Švajčiarsko“ na mape 11.1 a „Nová Guinea“ na mape 13.1 (6,5 pt, SM-1 a SM-2), čo sa opraví zmenou jedného parametra. Vecne najvýznamnejšie je, že na mape 12.1 chýbajú Vltava, Morava a Váh a šípka do Poľska nikam nevedie (SM-3, SM-4). Ďalej legenda Mincemeatu posiela telo do Madridu (SM-6) a Hallovej návrat na mape 11.1 vedie cez Angers (SM-8). Zvyšok sú posuny popisov o pár bodov a navrhnuté súradnice som overil skúšobným renderom (okrem SM-5 a SM-9).
