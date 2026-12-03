# Kontrola celej knihy – návrh (2026-11-30)

Stav: kniha dopísaná, 641 strán, Časti I – VI skontrolované po častiach. Návrh čaká na rozhodnutie autora.

## Čo je v knihe
- 40 kapitol + Predhovor a Epilóg; prílohy: Slovník špióna (156 hesiel), Riešenia úloh (6 úloh), Literatúra (53 položiek, `full: true`), Zoznam máp, obrázkov a tabuliek.
- 17 schém (súbory `chNN-schemy.typ` a schémy v kap. 1, 3), 37 máp (`#mapa`), asi 310 obrázkov, 93 licenčných záznamov v `raw/licencie`.
- Citácie v texte (okrem odkazov na obrázky): kap. 1: 14, 2: 8, 3: 4, 4: 6, 5: 12, 6: 5, 7: 2, 8: 1, 9 – 13: 1 – 3, **kap. 14 – 40: takmer nula** (výnimky kap. 26: 14, kap. 33 a 40: po 1). Stránky prameňov vo wiki existujú pre kap. 2 – 21, 26, 33 – 35 a 38; pre ostatné sú pramene len na stránkach prípadov a v `raw/`.

## A. Schémy, mapy a farebné prvky na čiernobielej čítačke
Cieľ: čitateľnosť v odtieňoch sivej (farebný význam sa zachovávať nemusí).
- Každú schému a mapu vysadiť samostatne, previesť do 16 odtieňov sivej (e-ink) vo veľkosti 6-palcovej čítačky a pozrieť: text na farebnej ploche, čiary a plochy rozlíšené len farbou, legenda len farbou, tenké svetlé čiary, malé písmo.
- Oprava: tmavšie výplne, šrafy alebo prerušované čiary namiesto farby, popisy priamo pri objekte namiesto farebnej legendy, väčšie písmo.
- Popri tom: hlavičky tabuliek (biely text na farbe palety), farebné rámčeky, nadpisy rámčekov v sivej.

## B. Prílohy
- Slovník: duplicity, odkazové heslá vedú na existujúce heslo, abecedné radenie podľa slovenských pravidiel (ch, diakritika), definícia v slovníku zodpovedá textu, heslá bez použitia.
- Riešenia úloh: každá úloha má riešenie, odkazy na strany oboma smermi.
- Literatúra: úplnosť a jednotnosť záznamov, funkčné adresy.
- Zoznamy obrázkov a máp: každá stiahnutá fotografia má licenčný záznam a správny údaj o autorovi a licencii v popise; AI ilustrácie majú dovetok.
- Predhovor: sľubuje to, čo kniha naozaj obsahuje (po prestavbe Časti VI).

## C. Pramene v texte a v Literatúre (najväčšia úloha)
- Pravidlo podľa etalónov: citovať tam, kde text priamo cituje alebo sa opiera o konkrétny dokument, sporné číslo či výrok (správa komisie, rozsudok, odtajnený dokument, kniha, novinárske vyšetrovanie). Nie pri všeobecne známych faktoch. Najviac 1 – 2 citácie v odseku, väčšina odsekov bez citácie; orientačne 5 – 12 na kapitolu.
- Wikipédia sa necituje; pri každej citácii treba nájsť a overiť pôvodný prameň (existencia, údaje, že tvrdenie naozaj obsahuje).
- Odhad: kap. 9 – 40 asi 200 nových záznamov v `literatura.bib`. Postup po častiach (najprv tam, kde sú stránky prameňov vo wiki), záznamy aj do `wiki/pramene/`.

## D. Ďalšie kontroly celej knihy
1. **Súdržnosť naprieč knihou:** krížové odkazy („v kapitole 30“, „v štrnástej kapitole“), tie isté osoby, dátumy a čísla v rôznych kapitolách (napr. Krasikov 17/32, Vrbětice 30/32/38/39, Venona 14/33/40), prepis mien.
2. **Opakovania naprieč celou knihou:** tá istá anekdota alebo citát dvakrát, opakované morálky a formulky (drift 12).
3. **Aktuálnosť:** zoznam viet „k uzávierke“, „dodnes“, „zatiaľ“, „v roku 2026“ na poslednú kontrolu pred vydaním.
4. **Sadzba celej knihy** (až na konci, po všetkých zmenách): delenie mien, vdovy a siroty, obrázky ďaleko od odkazu, rámčeky cez stranu.
5. **EPUB** (ak sa bude robiť): alternatívne texty obrázkov, tabuľky na malej obrazovke, spôsob prevodu.
6. Voliteľne **register mien**.

## Navrhované poradie
A (schémy a mapy) → B (prílohy) → D1 – D2 (súdržnosť, opakovania) → C (pramene, po častiach) → D3 – D5 (aktuálnosť, sadzba, EPUB) na úplný koniec.

## Výsledok A (2026-11-30)
Všetkých 56 strán so schémami a mapami prezreté v 16 odtieňoch sivej pri šírke 758 px (6-palcová čítačka).
- Schémy: čitateľné; opravené dve – 26.10 (bodkovaná čiara Lamphone žltá, v sivej takmer neviditeľná → tmavá jantárová, hrubšia) a 40.3 (text „súkromný kľúč“ pretekal z rámčeka – aj vo farbe).
- Mapy: zvýraznené štáty takmer splývali so súšou (ZVYRAZNENIE #F3DEDC → #E2C3BF, aj v kap. 16 a 19), svetlosivé trasy a popisy stmavené (#8A8A8A → #6E6E6E, #8C857A → #6E675D, #9C9284 → #7E7468, popisy vôd #8A9BAA → #6E7F8E); dve legendy rozlišovali čiary len farbou – 10.1 (tanková divízia) a 11.1 (útek Hallovej) teraz čiarkobodkovane. Všetkých 37 máp pregenerovaných.
- Na neskôr (sadzba): str. 79 – jediný riadok textu medzi obrázkom a mapou.

## Výsledok B (2026-11-30)
- Slovník (113 hesiel): bez duplicít a odkazov bez cieľa; GCHQ sa radilo ako s písmenom „ch“ (radenie opravené pre skratky), „dvojitý agent – pozri heslo…“ zjednotené.
- Riešenia úloh (12): všetky majú riešenie; 2.1, 2.2 (aj tvrdenie o najčastejších znakoch), 4.1, 6.1 a 14.1 prepočítané – správne.
- Literatúra (53): úplná; 4 webové záznamy bez roku (seb, cryptomuseum-thing, cryptomuseum-selectric, cia-revolucia) – doplniť pri časti C.
- Obrázky: všetkých 148 fotografií má licenčný záznam v `raw/licencie` a autora a licenciu v popise; 119 AI ilustrácií má dovetok; tri scény z legiend zjednotené („Ako to opisuje Biblia / Herodotos / antickí autori:“).
- Predhovor: „tridsaťosem kapitol“ → štyridsať, doplnené jedy a čudné projekty v Časti V a epilóg, vypustený sľub „stavu spisu“ (je len v kap. 3), veta o žijúcich ľuďoch zladená s rozhodnutím o novinových prameňoch.

## Výsledok D1 – D2 (2026-11-30)
- Krížové odkazy (70 výskytov „kapitola N“, „v N-tej kapitole“, „v kapitole o…“): všetky vedú na správnu kapitolu a cieľ v nej naozaj je.
- Fakty o osobách vo viacerých kapitolách (Krasikov, Vrbětice, Venona, Skripaľ, Navaľnyj, Abel a Powers, Blake a Goleniewski, Koecher, Penkovskij, Gordijevskij, Tolkačov a Howard, Jurčenko, Petersonová, Wolf, Cairncross, Chin): bez rozporov. Prepis mien jednotný.
- Doslovné opakovania naprieč kapitolami: Fleming a prvý Bond (kap. 10 rámček / kap. 21), Walker a hluk skrutiek (kap. 22 / 28), rozhovor v RT (kap. 30 / 38), otázka „A zmenilo by sa niečo…“ v piatich rámčekoch Na zamyslenie (kap. 26 a 33 prepísané, ostávajú tri). Zámerné ozveny (kap. 1 → 2, kap. 1 → Epilóg) ponechané.

## Výsledok C (2026-12-01 – 02)
Postup podľa rozhodnutia autora („kombinácia“): v texte len to, čo sa dalo overiť v uloženom prameni alebo v odkaze Wikipédie s konkrétnym dielom a stranou; štandardné knihy len v Literatúre. Najviac 1 – 2 citácie v odseku.
- Časť IV (kap. 14 – 21): asi 45 citácií → `wiki/pramene/kap14…21-citacie.md`.
- Časť III a II (kap. 8 – 13): 15 citácií → `wiki/pramene/kap09-13-citacie.md`; kap. 5 – 7 bez zmeny.
- Časť V (kap. 22 – 30): 28 citácií → `wiki/pramene/kap22-30-citacie.md`; kap. 26 bez zmeny.
- Časť VI (kap. 31 – 40): 26 citácií → `wiki/pramene/kap31-40-citacie.md`; pri Slovensku len súdy, úradné dokumenty a TASR.
- Webové záznamy bez roku: Crypto Museum doplnené (2015); seb a cia-revolucia ostávajú bez roku.
- Otvorené pre D3: dátum správy Citizen Lab (24. alebo 25. 8. 2016) v kap. 36; chýbajúce spisové značky pri piatich súdnych záznamoch.
Kniha 647 strán, bez varovaní.

## Výsledok D3 (2026-12-02)
Zoznam viet na overenie tesne pred vydaním: [[kontroly/aktualnost-pred-vydanim]] (jednotný dátum uzávierky, 13 bežiacich konaní, 15 stavov vecí, technológie, úmrtia, miesta). Opravené hneď: kap. 27 – U-2 „lieta dodnes“ → „od roku 2024 ho letectvo postupne vyraďuje“.

## Výsledok D4 – sadzba (2026-12-02)
Automatická kontrola PDF (pdfplumber, pypdf) a vizuálna kontrola sporných strán.
- Pretečenie riadkov za okraj: žiadne. Vdovy a siroty: žiadne (typst ich drží sám; dva nálezy boli nadpis a titulná strana).
- Delenie vlastných mien: do zoznamu bez delenia v `styl.typ` pridané Stuartov, Ľudovít, Charles, Napole(on), Churchill, Montagu, Smolianoff, Christopher, Plewman, Gabčík, Rochefort, Winston (delil sa cez stranu), Bartolomej, Göttingen, Zygalsk, Nemc (typst delil „Ne-mcami“). Ostáva delenie bežných slov a miestnych názvov (Petro-hrade, Lon-dýne), čo slovenská sadzba pripúšťa.
- Str. 79: osamelý riadok medzi obrázkom a mapou – obrázok Ulmu presunutý za nasledujúci odsek; str. 79 je teraz mapa a obrázok s niekoľkými riadkami.
- Úvodné mapy kap. 18, 20, 31 boli pevné bloky, ktoré nechávali na strane s úvodnou AI ilustráciou dve tretiny prázdne – dostali `placement: auto`.
- Mapy, na ktoré text odkazoval až o 3 – 7 strán neskôr: odkaz doplnený do úvodu kap. 5, 23, 31, 34.
- Rámčeky, ktoré sa nezmestili a nechávali 30 – 40 % strany prázdnej, umiestnené ako plávajúce (`place(auto, float: true)`): Medzitým u nás v kap. 29, Ako to funguje a karta Higginsa v kap. 38, Ako to funguje v kap. 24, Vyskúšajte si 5.1.
- Pokus o plávajúcu schému Enigmy (kap. 9) spôsobil, že dokument nekonvergoval (nestabilné čísla strán) – vrátené.
- Ostáva (prijateľné): rámček Zhrnutie na novej strane na konci šiestich kapitol (str. 27, 162, 327, 365, 454, 567), medzera asi 30 % na str. 133 (karta Enigmy a schéma) a 390.
Kniha 645 strán, bez varovaní.

## Výsledok D5 – EPUB (2026-12-03)
Celá kniha ako EPUB 3 (`epub/prisne-tajne.epub`, 36,7 MB), čiernobiely štýl, riešenia úloh ako vyskakovacie poznámky, obálka 1 600 × 2 560 px; epubcheck bez chýb, čísla obrázkov, úloh a citácií zhodné s PDF. Postup a pravidlá: [[kontroly/epub]].
