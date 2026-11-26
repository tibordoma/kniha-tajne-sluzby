# Kontrola Časti IV – schémy a mapy

Nezávislá kontrola Časti IV (kap. 14 – 21), 2026-11-26. Správa agenta (návrhy skrátené, nálezy úplné).

Metóda: kópie ôsmich skriptov v scratchpade (python3 -I -B) dávajú SVG zhodné so súbormi v typst/obrazky (bez metadát). Mierka v PDF 1,00. Upravené kópie skriptov: scratchpad/kontrola4-mapy/navrh/nastroje/ (náhľady v navrh/nahlady/), schéma navrh/typst/ch16-schemy.typ.

## Veľkosť písma
| prvok | najmenšie (pt) | 7 pt? |
|---|---|---|
| 14.1 atómová špionáž | 7,5 | áno |
| 15.1 Cambridgeská päťka | 7,5 | áno |
| 16.1 Berlín | 7,0 (POTSDAM) | áno, na hranici |
| 16.3 rez tunelom | 8,57 | áno |
| 17.1 ilegáli | 7,5 | áno |
| 18.1 železná opona | 7,5 | áno |
| 19.1 Pimlico | 7,0 | áno, na hranici |
| 20.1 Mossad | 7,0 | áno, na hranici |
| 21.1 spisovatelia | 7,5 | áno |
| karty agenta | 7,48 | áno |
| úlohy Vyskúšajte si | 9,35 | áno |

## Nálezy
[SM-1] Mapy 15.1, 17.1 – 21.1 | chýba „Podklad: Natural Earth, voľné dielo“ (pri 18.1 po SM-2 aj OSM) | odporúčanie | jasná oprava

[SM-2] Mapa 18.1 | celý Berlín vyfarbený ako NDR; Západný Berlín nepatril NDR (rozpor s 16.1) | chyba | jasná oprava | odčítať Západný Berlín z OSM štvrtí ako v 16.1, legenda „v Berlíne od roku 1961 múr“

[SM-3] Mapa 18.1 | popis Berlína preťatý hranicou, „Runde Ecke“ na hranici ČSSR | odporúčanie | jasná oprava | „Berlín\n(centrála Stasi)“ 6, -17, right; NDR (12.4, 53.35); Lipsko 6, 2

[SM-4] Mapa 20.1 | popis Mníchova leží na bode Bratislavy | chyba | jasná oprava | Mníchov 0, 10, center; Bratislava 6, -4, left

[SM-5] Mapa 20.1 | trasa letu prečiarkuje vlastný popis aj „Stredozemné more“ | chyba | jasná oprava | poznámka kurzívou pod čiaru; more (17.5, 37.4)

[SM-6] Mapa 20.1 | „let z Buenos Aires (20. – 21. 5. 1960)“, „Lod (prílet, máj 1960)“ – prílet podľa prameňov 22. 5. | odporúčanie | na rozhodnutie autora (overiť v prameni)

[SM-7] Mapa 19.1 | červená čiara „v kufri“ už od Leningradu; v kufri bol až od miesta stretnutia južne od Vyborgu | chyba | jasná oprava

[SM-8] Mapa 19.1 | popisy preťaté trasou a hranicou; chýba dvojbodka pri Moskve | odporúčanie | jasná oprava

[SM-9] Mapy 19.1, 20.1 | poznámky k trasám ako tučné verzálky 7 pt (m.nazov) | drobnosť | jasná oprava | červená kurzíva 7,5 pt

[SM-10] Mapa 16.1 | hranica Západného Berlína preťala „Britský“, „Glienický most“, dotýka sa „Francúzsky“, „Checkpoint Charlie“ | odporúčanie | jasná oprava

[SM-11] Obr. 16.3 | popis „hovory a ďalekopisy po kábloch…“ preťatý hranicou sektorov | drobnosť | jasná oprava | box s výplňou (ch16-schemy.typ r. 85)

[SM-12] Obr. 16.3 | káble pod vozovkou vs. „v jarku popri ceste“ | drobnosť | na rozhodnutie autora | zjednotiť podľa CIA (pozri T-19)

[SM-13] Mapa 17.1 | zhluk siedmich popisov v strednej Európe, trasa preťala „Portland“ | odporúčanie | Portland jasná oprava, inak na rozhodnutie

[SM-14] Mapa 21.1 | jeden popis „Hamburg a Bonn“ pre dva body; dotyk s popisom Moskvy | odporúčanie | jasná oprava | Bonn a Hamburg zvlášť

[SM-15] Mapa 21.1 | popiska nevymenúva Lisabon, Havanu, Atény, Moskvu; Lisabon na mape bez vysvetlenia | drobnosť | na rozhodnutie autora

[SM-16] Mapy 15.1, 20.1 (menej 17.1) | dnešné hranice (zjednotené Nemecko, samostatné Česko a Slovensko, Ukrajina, rozpadnutá Juhoslávia) | odporúčanie | na rozhodnutie autora | dobové hranice ako v 18.1 a 19.1, alebo „hranice štátov sú dnešné“

[SM-17] Mapa 15.1 | „Viedeň (Philby 1934)“ vs. text 1933 – 1934 | drobnosť | jasná oprava

[SM-18] Mapy 15.1, 19.1 | legenda s veľkým písmenom; „SOVIETSKY ZVÄZ“ vs. „ZSSR“ | drobnosť | jasná oprava

[SM-19] Mapa 14.1 | popis Los Alamos pri okraji, body sa prekrývajú | drobnosť | jasná oprava

[SM-20] Mapa 14.1 | horná tretina prázdna Kanada | drobnosť | na rozhodnutie autora

[SM-21] Mapa 18.1 | „Cheb – Svätý Kríž“ | drobnosť | na rozhodnutie autora | „Cheb“ alebo „Cheb (Svatý Kříž)“

[SM-22] mapy.py | popisy bez svetlého lemu | odporúčanie | na rozhodnutie autora (mení všetky mapy knihy) | HALO patheffects

[SM-23] Časť IV | bez časovej osi „Kde sme v čase“ | drobnosť | na rozhodnutie autora | #casova-os("studená vojna") v kap. 14

## Bez nálezu
Schéma tunela vecne správna; úloha Venona prepočítaná; železná opona na 18.1 okrem Berlína; mapa 16.1 (sektory, Steinstücken, polohy) v poriadku; polohy a dátumy kap. 14 – 21 súhlasia s textom; štýl jednotný okrem SM-9, SM-18.

## Verdikt
Nič pod 7 pt. Pred tlačou opraviť SM-2, SM-7 (vecné), SM-4, SM-5 (čitateľnosť 20.1), SM-1. Na rozhodnutie: SM-16, SM-22, SM-6, SM-23.
