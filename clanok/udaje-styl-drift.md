# Prísne tajné – podklady k článku o štýlovom drifte (výťah z projektu)

Výťah z hotových súborov projektu a z tejto konverzácie, zostavený 2026-12-29. Nič sa nanovo nepočítalo ani neodhadovalo. Tabuľky sú prevedené do CSV skriptom priamo zo zdrojových súborov Markdown. Zmenil sa len formát: oddeľovač je `;`, lebo čísla majú desatinnú čiarku, a vypustilo sa tučné písmo `**`. Ak niečo nebolo merané alebo zapísané, stojí tu „nemerané“ alebo „neviem doložiť“.

Cesty sú relatívne ku koreňu repozitára `tibordoma/kniha-tajne-sluzby` (vetva `claude/quirky-johnson-s9wivf`).

**Dôležité obmedzenie prameňov.** Meracie skripty (`text.py`, `metriky.py`, `syntax.py` a ďalšie) boli v dočasnom adresári scratchpad starších kontajnerov a **nezachovali sa**. Definície metrík preto poznáme len v tom znení, v akom ich zapisujú správy. Záznam konverzácie, ktorý je k dispozícii (`~/.claude/projects/…/4a83fbb5-….jsonl`), sa začína až **2026-12-01**. Všetko pred týmto dátumom, napríklad prompty z 27. 11., sa dá doložiť len z wiki a z gitu.

---

## 1. Projekt

| údaj | hodnota | prameň |
|---|---|---|
| názov | Prísne tajné – Dejiny špionáže, jej remesla a vynálezov | `CLAUDE.md`, r. 1 |
| žáner a čitateľ | populárno-náučná kniha o dejinách tajných služieb pre „zvedavého dospelého čitateľa na čítanie v pokoji“ | `CLAUDE.md`, r. 3 |
| jazyk | slovenčina | celý projekt |
| kapitoly | 40 číslovaných kapitol, nečíslovaný Predhovor a Epilóg, prílohy (Slovník špióna, riešenia úloh, Literatúra) | `wiki/log.md` 2026-11-29 (kap. 40 a Epilóg) a 2026-11-30 (kontrola B: „40 kapitol, epilóg“) |
| vývoj osnovy | pôvodne 38 kapitol (osnova verzia 3). 2026-11-27 pribudla nová kap. 38 Ukrajina a 2026-11-28 sa Slovensko po roku 1989 rozdelilo na kap. 31 a 32, takže výsledok je 40 kapitol | `wiki/index.md` (riadok osnovy), `wiki/log.md` 2026-11-27 a 2026-11-28 |
| poradie písania | kap. 1 – 4, potom kap. 26 mimo poradia (technický etalón), ďalej 5 – 25, 27 – 40 a Epilóg | `wiki/log.md` (dátumy v tabuľke nižšie) |
| obdobie písania textu | 2026-11-17 (prvý commit, kap. 1 – 4) až 2026-11-29 (kap. 40 a Epilóg) | `git log`, `wiki/log.md` |
| kontroly a redakcia | 2026-11-18 až 2026-11-30 | `wiki/log.md` |
| pramene, sadzba, EPUB | 2026-12-01 až 2026-12-03 | `wiki/log.md` |
| posledný commit | 2026-12-23 (vianočný e-mail, mimo textu knihy) | `git log` |
| commity | 284; 283 z nich má trailer `Co-Authored-By: Claude Opus 5.5`, jeden je „Initial commit“ od vlastníka repozitára | `git log` (história doťahaná 2026-12-29) |
| model | Claude Opus 5.5: identifikátor `claude-opus-5-5` v konfigurácii relácie, `last_served_model` = `claude-opus-5-5` | nástroj `get_session` (2026-12-29); trailer commitov |
| verzie modelu | Celý projekt je jedna relácia Claude Code (`session_01TwuJaA7zQfx4dnqGcXYX6L`, vytvorená 2026-11-17T05:47Z). Teraz je nastavená úroveň úsilia „high“; či bola rovnaká aj v novembri, neviem doložiť. Či sa model počas novembra niekedy prepol alebo použil záložný model, **neviem doložiť**: model jednotlivých krokov sa nikde nezaznamenával. Model podriadených agentov pri kontrolách a posudkoch **neviem doložiť**. | `get_session` |
| ilustrácie | Rastrové AI ilustrácie generoval autor „iným modelom podľa promptu v angličtine, ktorý dodá Claude“. O ktorý model ide, **neviem doložiť**. | `wiki/rozhodnutia.md`, r. 57 |
| formát | Kniha: Typst (šablóna bookly 5.3.0, písma Lato a Lete Sans Math), literatúra v BibTeX s numerickým CSL iso690. Wiki: Markdown s odkazmi `[[…]]`. EPUB: Typst → HTML → EPUB 3 (`epub/`). | `CLAUDE.md`, `typst/`, `epub/` |
| rozsah (strany) | 645 strán PDF | `wiki/log.md` 2026-12-02 (D4 sadzba) |
| rozsah (slová) | **Počet slov celej knihy nemeraný.** Zaznamenané je len: hlavný text (bez rámčekov) kap. 1 – 4 = 10 643 slov, kap. 31 – 40 + Epilóg = 24 347 slov; hlavný text jednotlivých kapitol 1 – 4, 14, 16 – 21 a 31 – 40 (tabuľky v časti 5 a 8). Stránky kapitol majú hrubé odhady „okolo N slov“ (plán aj skutočnosť, s rámčekmi aj bez), napríklad kap. 1 „~6 000 slov vrátane rámčekov“, kap. 7 „Okolo 3 600 slov“, kap. 20 „Okolo 3 200 slov“. | `wiki/kontroly/styl-porovnanie-2026-11-30-stylometria.md`; `wiki/kapitoly/kap-NN-*.md` |

Dátumy napísania kapitol (nadpisy záznamov v `wiki/log.md`):

```csv
kapitola;napísaná
1;2026-11-17
2;2026-11-17
3;2026-11-17
4;2026-11-17
26;2026-11-18
5;2026-11-18
6;2026-11-18
7;2026-11-19
8;2026-11-19
9;2026-11-19
10;2026-11-19
11;2026-11-20
12;2026-11-20
13;2026-11-20
14;2026-11-22
15;2026-11-23
16;2026-11-25
17;2026-11-25
18;2026-11-25
19;2026-11-26
20;2026-11-26
21;2026-11-26
22;2026-11-27
23;2026-11-27
24;2026-11-27
25;2026-11-27
27;2026-11-27
28;2026-11-27
29;2026-11-28
30;2026-11-28
31;2026-11-28
32;2026-11-28
33;2026-11-28
34;2026-11-28
35;2026-11-29
36;2026-11-29
37;2026-11-29
38;2026-11-29
39;2026-11-29
40 a Epilóg;2026-11-29
```

Kontroly po častiach šiestimi až siedmimi nezávislými rolami (`wiki/log.md`): Časť I 2026-11-18, kap. 26 2026-11-18, Časť II 2026-11-19, Časť III 2026-11-20, Časť IV 2026-11-26, Časť V 2026-11-28, Časť VI 2026-11-30.

---

## 2. Štruktúra LLM Wiki

Rozhodnutie z 2026-11-17: „Práca podľa vzoru LLM Wiki (raw/ → wiki/ → CLAUDE.md). – Kniha vzniká cez mnoho relácií.“ (`wiki/rozhodnutia.md`, r. 48). `README.md`: „Štruktúra podľa vzoru LLM Wiki: `CLAUDE.md` (schéma), `raw/` (pramene), `wiki/` (pomôcka pre písanie), `typst/` (kniha).“

Strom adresárov, stav 2026-12-29 (počty súborov sú výpis `find`, nie metrika):

```text
CLAUDE.md                schéma
README.md
raw/                     pramene, nemenia sa
  licencie/              (156 súborov)
  mapy/                  (16)   osm/ (6)
  obrazky-stare/         (3)
  pramene/               (790)  cia/ (3), clanky/ (48), upn/ (1), usa/ (2), ustr/ (2)
  vzory-ine-knihy/       (11)   autorove kapitoly z iných kníh (Dejepis, Záhady, Prehistória)
wiki/                    pomôcka pre písanie
  index.md               čítať ako prvé, jedna stránka = jeden riadok
  log.md                 chronologický záznam (346 riadkov)
  rozhodnutia.md         autorove rozhodnutia, model ich nemení
  osnova.md
  styl/                  hlas.md, jazyk.md, drift.md, palety-inych-knih.md
  kapitoly/              (41)  stránka každej kapitoly: plán, stav, verdikt, most
  kontroly/              (83)  správy kontrol, merania štýlu, redakcia; redakcia-6/ (11)
  osoby/ (40)  pripady/ (76)  technika/ (10)  organizacie/ (8)  pojmy/ (16)  miesta/ (1)
  pramene/ (41)  obrazky/ (2)
nastroje/                skripty na mapy a schémy (46)
typst/                   kniha: main.typ, styl.typ, kapitoly/ (58 súborov), obrazky/, literatura.bib
epub/                    zostavenie EPUB z Typstu
```

Doslovný obsah `CLAUDE.md` (stav 2026-12-29):

```markdown
# Prísne tajné – Dejiny špionáže, jej remesla a vynálezov – schéma

Populárno-náučná kniha o dejinách tajných služieb od staroveku po dnešok. Zaujímajú ju ľudia a príbehy, ale rovnako postupy a vynálezy, o ktorých bežný čitateľ nemá ani tušenia: ploštice, šifry, mŕtve schránky, odpočúvanie na diaľku. Píše sa pre zvedavého dospelého čitateľa na čítanie v pokoji. Nie je to učebnica: text rozpráva a myšlienky nechávame doznieť aj za cenu dlhšieho odseku.

## Etalón
Etalóny (definitívne, schválené autorom): `typst/kapitoly/ch01.typ` (príbehový, 2026-11-18), `typst/kapitoly/ch26.typ` (technický, 2026-11-18) a `typst/kapitoly/ch07.typ` (dokumentárny príbeh 20. storočia, 2026-11-19). Pred písaním každej novej kapitoly sa celý číta ten etalón, ktorý sa ku kapitole hodí (pri zmiešaných dva).

## Postup kapitoly
1. Prečítať `wiki/index.md`, posledné záznamy v `wiki/log.md`, `wiki/rozhodnutia.md`, stránku kapitoly a stránky susedných kapitol.
2. Poslať autorovi plán (a prompty na AI ilustrácie); po schválení ho zapísať do stránky kapitoly.
3. Rešerš: pramene do `raw/`, fakty do stránok osôb, prípadov, techniky a prameňov – nie do textu kapitoly.
4. Pred písaním: celé etalónové kapitoly, `wiki/styl/hlas.md` a `jazyk.md`, stránky pojmov a osôb, ktoré kapitola použije. `drift.md` sa pred písaním nečíta.
5. Napísať kapitolu z wiki; pri každom pojme a osobe overiť, či už nie sú vysvetlené inde. Hotový koncept skontrolovať proti `wiki/styl/drift.md` a na opakovania (slová, obraty, formulky).
6. Preložiť knihu, skontrolovať sadzbu, poslať autorovi **len zmenené súbory** z `typst/`.
7. Aktualizovať stránku kapitoly (stav, verdikt, most), nové stránky wiki, `index.md` a riadok v `log.md`.

Lint (kontrola wiki proti textu) len na pokyn autora. Nová relácia začína vždy: `index.md` → posledné záznamy `log.md` → `rozhodnutia.md` → stránka rozpracovanej kapitoly.

## Kde čo je
- `raw/` – stiahnuté pramene a licencie; nemenia sa.
- `wiki/` – pomôcka pre písanie (index, log, rozhodnutia, styl/, kapitoly/, osoby/, pripady/, technika/, organizacie/, pojmy/, miesta/, pramene/, obrazky/). Odkazy `[[osoby/lev-termen]]`.
- `nastroje/` – skripty na mapy (Natural Earth a výrezy OpenStreetMap z `raw/mapy/`), spúšťať `python3 -I nastroje/mapa_*.py`.
- `typst/` – samotná kniha (`main.typ`, `styl.typ`, `kapitoly/`, `obrazky/`, `literatura.bib`).
  Preklad: `typst compile typst/main.typ` (bookly 5.3.0, písma Lato a Lete Sans Math).

## Bez autora sa nemení
Nič v `wiki/rozhodnutia.md`.
```

Zmeny `CLAUDE.md` v gite (`git log --follow -- CLAUDE.md`):

```text
2026-11-19 dac8d57 Kap. 10: fotografie Pujola a preukazu; kap. 7 etalón
2026-11-19 ea1e808 Kap. 9: plán, AI ilustrácie; rozhodnutie o treťom type etalónu
2026-11-18 a662218 Etalóny definitívne, prepísané úderné vety v kap. 26
2026-11-18 fc644c9 Predhovor (rámčeky, kontroly), drift.md ako kontrolný zoznam po písaní
2026-11-17 a65f0c4 Kapitola 3 (rozpracovaná: text, mapa, wiki), plán kapitoly 4, rozhodnutie o postupe a etalónoch
2026-11-17 09c7ec3 Kapitola 1 ako etalón, hlas.md, plán kapitoly 2
2026-11-17 95fa2af Plány miest z OpenStreetMap, QR kódy pri videách, konvencia krycích názvov, schválený rozsah 38 kapitol
2026-11-17 ac76766 Paleta A a názov Prísne tajné, prvky zo Záhad (karty, stav spisu, video, záhlavie), mapy z Natural Earth, osnova 3
2026-11-17 4675731 Kostra knihy: typst šablóna (bookly 5.3.0, slovenské delenie slov), wiki, návrh osnovy a palety
```

Podľa `wiki/log.md` 2026-11-18 sa kroky 4 a 5 upravili tak, že `drift.md` sa číta až po napísaní. 2026-11-18 sa doplnili definitívne etalóny kap. 1 a 26 a 2026-11-19 tretí typ etalónu, kap. 7.

---

## 3. Etalón

| etalón | súbor | typ | schválený | prameň |
|---|---|---|---|---|
| kap. 1 (pôvodne „Najstaršie remeslo“, dnes „Kráľove oči a uši“) | `typst/kapitoly/ch01.typ` | príbehový | 2026-11-17 schválená „bez pripomienok“, definitívny etalón 2026-11-18 | `wiki/rozhodnutia.md`, r. 32, 36; `CLAUDE.md` uvádza 2026-11-18 |
| kap. 26 Ucho v stene | `typst/kapitoly/ch26.typ` | technický | 2026-11-18 (písaná mimo poradia, po kontrole 7 rolami) | `wiki/rozhodnutia.md`, r. 35 – 36, 40 |
| kap. 7 Plukovník Redl | `typst/kapitoly/ch07.typ` | dokumentárny príbeh 20. storočia | 2026-11-19 | `wiki/rozhodnutia.md`, r. 53 – 54 |

Ďalšie súvisiace súbory:
- **Pred etalónom:** „Vzorom hlasu sú zatiaľ autorove kapitoly z Dejepisu, Záhad a Prehistórie (raw/vzory-ine-knihy/). – Do etalónu.“ (`wiki/rozhodnutia.md`, r. 45).
- **Úryvky z etalónu:** `wiki/styl/hlas.md` obsahuje 9 úryvkov z kap. 1 s komentárom („Nie sú to pravidlá; pred písaním sa aj tak číta celý etalón.“).
- **Dôvod tretieho etalónu:** „Hlas od kap. 7 driftoval inak ako v staroveku; autor súhlasil s návrhom.“ (`wiki/rozhodnutia.md`, r. 53).
- **Referencia pri meraní:** nebola to samotná kap. 1, ale skupina **A = kap. 1 – 4** (Časť I). Na porovnanie sa merali aj etalóny kap. 7 a 26 (`styl-porovnanie-2026-11-30-slovakistka.md`, `-redaktor.md`).
- **Redakcia Časti VI:** pred každou kapitolou sa čítal úsek etalónu, ktorý sa k nej hodil: „Kadéš (výhrada k prameňu s motívom), súd s Máriou v kap. 3 …, kap. 7 (spor o prameň ako pointa); pri technike kap. 26, 36 a 40“ (`wiki/kontroly/redakcia-6/prehlad.md`).

---

## 4. Štýlové pravidlá a štýlový profil

**Číselný štýlový profil vo wiki nie je, a to zámerne.** Rozhodnutie z 2026-11-17 (`wiki/rozhodnutia.md`, r. 30):

> - 2026-11-17 – Proti driftu: pred písaním čítať etalónové kapitoly; nezavádzať zošnurované štýlové pravidlá ani čísla. – Spôsobujú tiky.

Štýl je vo wiki opísaný trojako:
1. `wiki/styl/hlas.md`: úryvky z etalónu s komentárom (profil „ukážkou“). Číta sa pred písaním.
2. `wiki/styl/jazyk.md`: jazykové konvencie, ktoré určil autor. Číta sa pred písaním.
3. `wiki/styl/drift.md`: 13 príznakov driftu. Číta sa až po napísaní konceptu.

Doslovné znenie všetkých troch súborov je v **Prílohe A**. Jediné číselné „cieľové hodnoty“ v projekte sú dočasné, len pre redakciu Časti IV (časť 8).

Pozor na nesúlad: `wiki/index.md` stále uvádza „9 príznakov driftu“, hoci `drift.md` ich má 13. Index sa po doplnení príznakov 10 – 13 (2026-11-20) neaktualizoval.

Rozhodnutia autora o štýle, doslovne (`wiki/rozhodnutia.md`, čísla riadkov):

```text
r. 30: - 2026-11-17 – Proti driftu: pred písaním čítať etalónové kapitoly; nezavádzať zošnurované štýlové pravidlá ani čísla. – Spôsobujú tiky.
r. 31: - 2026-11-17 – Etalón sa určí až z prvých napísaných a schválených kapitol (jedna príbehová, jedna technická). – Hlas tejto knihy ešte neexistuje.
r. 36: - 2026-11-18 – Definitívne etalóny: kap. 1 (príbehový) a kap. 26 (technický). – Autor schválil po kontrolách.
r. 37: - 2026-11-18 – Nepoužívať krátke „úderné“ vety odtrhnuté od rozprávania (typ „Pomôže obyčajná fľaša.“); zapísané do drift.md. – Pripomienka autora.
r. 43: - 2026-11-18 – drift.md: len podstatné vzory (4), len príznak bez vzorovej „lepšej“ vety, číta sa až po napísaní konceptu ako kontrolný zoznam, nie pred písaním. – Proti tikom; autor súhlasil.
r. 44: - 2026-11-18 – Kontrola Časti I: jasné opravy (A) urobené hromadne; z bodov na rozhodnutie (B) autor schválil všetky podľa návrhu okrem 22 (poloha Obsahu) a 25 (dve vety predhovoru) – vysvetlené, čakajú – a 32 (drift.md): zapisovať opatrne, aby nevznikli tiky, dohodne sa. Prehľad: [[kontroly/cast-1-prehlad]]. – Autor rozhodol.
r. 51: - 2026-11-19 – drift.md rozšírený o body 6 – 9 (encyklopedické heslo, neistota ako formulka, číslovaná osnova, rámčeky za mostom) a doplnky k bodom 3 – 5; pravidlá zápisu ostávajú (príznak bez vzorovej vety, čítať až po koncepte). – Autor súhlasil.
r. 53: - 2026-11-19 – Etalóny podľa typu kapitoly, na kapitolu jeden až dva. Pribudne tretí typ, dokumentárny príbeh 20. storočia; kandidátom je kap. 7 (Redl), etalónom sa stane, keď ju autor prečíta a schváli. – Hlas od kap. 7 driftoval inak ako v staroveku; autor súhlasil s návrhom.
r. 63: - 2026-11-20 – drift.md doplnený o príznaky z kontroly Časti III (dátum na začiatku vety, most ako formulka, tá istá morálka naprieč kapitolami, úvod prezradí odpoveď na rámček Čo by ste usúdili, doplnok k neistote). – Autor súhlasil s návrhom.
r. 79: - 2026-11-27 – Ľahká štylistická redakcia Časti IV (kap. 14, 16 – 21) podľa analýzy štýlu: začiatky viet, dlhé súvetia, úvahové kĺby, konce podkapitol; fakty a rámčeky sa nemenia; kap. 1 – 13 a 15 bez zásahu; kap. 22 – 27 s kontrolou Časti V. – Autor súhlasil.
r. 89: - 2026-11-28 – Kontrola Časti V, body B: všetko podľa návrhu (wiki/kontroly/cast-5-prehlad), okrem: B4 – žijúce súkromné osoby menovať, ak nie sú opísané negatívne, sú dobre zdokumentované a informácie o nich sú bežne dostupné; nemenovať len sporné prípady. B7 – štylistická redakcia kap. 22 – 30 áno, zhustené výpočty podľa potreby presunúť do tabuľky. B9/T-7 (Javory a urán) – doplniť výhradu. – Autor rozhodol.
r. 99: - 2026-11-30 – Štýlová redakcia Časti VI (po porovnaní [[kontroly/styl-porovnanie-2026-11-30]]): kap. 31 a 32 môžu po prestavbe skrátiť kroniku konaní (10 – 20 %), čo zmizne, sa prípadne presunie do tabuľky; `wiki/styl/hlas.md` sa nemení; Časť V sa znova neporovnáva.
```

V `wiki/log.md` 2026-11-27 je navyše záznam: „rozhodnutia.md: zrušený zápis o nemenení začiatkov viet pri redakcii (autor: ako trvalé pravidlo by mohol neskôr škodiť)“. Pôvodné znenie zrušeného zápisu je len v histórii gitu (commit „Wiki: zrušené pravidlo o začiatkoch viet pri redakcii (autor)“, 2026-11-27).

Zmeny štýlových súborov v gite:

```text
2026-11-30 474d794 Redakčné listy Časti VI, doplnky k drift 5 a 7
2026-11-20 a6914b8 Časť III: body B podľa autora – Beneš, Gabčík, Moravcová, anglická hra, Sorge, schéma Purpuru, literatúra, slovník služieb, jazyk
2026-11-19 80a64c7 Kap. 6: tabuľka Ľudia Ochrany; drift.md body 6 – 9
2026-11-18 a662218 Etalóny definitívne, prepísané úderné vety v kap. 26
2026-11-18 e17c96d drift.md: viac prípadov nie je chyba, chybou je zoznam bez spojiva
2026-11-18 fc644c9 Predhovor (rámčeky, kontroly), drift.md ako kontrolný zoznam po písaní
2026-11-17 4675731 Kostra knihy: typst šablóna (bookly 5.3.0, slovenské delenie slov), wiki, návrh osnovy a palety
2026-11-17 09c7ec3 Kapitola 1 ako etalón, hlas.md, plán kapitoly 2
2026-11-17 4675731 Kostra knihy: typst šablóna (bookly 5.3.0, slovenské delenie slov), wiki, návrh osnovy a palety
2026-11-26 ca12e2b Časť IV: body B podľa rozhodnutí autora, mapy so svetlým lemom, wiki
2026-11-20 a6914b8 Časť III: body B podľa autora – Beneš, Gabčík, Moravcová, anglická hra, Sorge, schéma Purpuru, literatúra, slovník služieb, jazyk
2026-11-19 bf6b9ce Časť II: zapracované body B z kontroly
2026-11-18 408b9cc Kontrola Časti I: opravy podľa šiestich kontrol a rozhodnutí autora
2026-11-17 95fa2af Plány miest z OpenStreetMap, QR kódy pri videách, konvencia krycích názvov, schválený rozsah 38 kapitol
2026-11-17 a0fa348 Rámček Kniha a skutočnosť, nové návrhy palety, osnova 2, jazykové konvencie a vzory hlasu
2026-11-17 4675731 Kostra knihy: typst šablóna (bookly 5.3.0, slovenské delenie slov), wiki, návrh osnovy a palety
```

---

## 5. Merania štýlu

V projekte boli štyri merania vo dvoch dňoch. Obe spustil autor: „Iba analýza, bez rozhodnutí. Na pokyn autora.“

| # | dátum | súbor | kto (rola agenta) | skupiny | kedy v procese |
|---|---|---|---|---|---|
| M1 | 2026-11-27 | `wiki/kontroly/styl-porovnanie-2026-11-27.md` | jedna správa s tromi pohľadmi (slovakistka, redaktor, štylometrista) | A kap. 1 – 4, B 7 – 9, C 19 – 21, D 24, 25, 27 | po napísaní kap. 27; C po kontrole Časti IV a opravách B, D ešte bez kontroly |
| M2 | 2026-11-30 | `…-2026-11-30-stylometria.md` | štylometrista | A, B, C, D (prepočítané) a F = kap. 31 – 40 + Epilóg | po kontrole Časti VI a vykonaní bodov B, **pred** štýlovou redakciou Časti VI |
| M3 | 2026-11-30 | `…-2026-11-30-slovakistka.md` | slovakistka | A, D, F, kap. 7, kap. 26 | rovnako |
| M4 | 2026-11-30 | `…-2026-11-30-redaktor.md` | redaktor populárno-náučnej literatúry | A, F (bez Epilógu: 23 663 slov), kap. 7 + 26 | rovnako |

Zlúčený prehľad M2 – M4: `wiki/kontroly/styl-porovnanie-2026-11-30.md`. Merania pred redakciou a po nej sú v časti 8.

### 5.1 Čo sa meralo (spoločné vymedzenie)
- **Text:** „Rámčeky, obrázky, nadpisy a zhrnutia sa vynechali. Úvodné scény sa merali zvlášť.“ (M1). Podľa M2 sa vynechali „Rámčeky, karty, pojmy, heslá do slovníka, obrázky, nadpisy a zhrnutia“. Text vyťahoval skript `text.py` (M1), ostatné merania použili jeho kópiu.
- **Heuristika** (M1): „vety sa delia podľa interpunkcie a skratiek, mená sa rozpoznávajú podľa veľkého písmena.“
- **Oprava v M2:** „Číslo s bodkou sa teraz berie ako radová číslovka len vtedy, keď po ňom nasleduje malé písmeno („25. júna“). Starý skript zlučoval vetu končiacu rokom s nasledujúcou vetou…, a tým nadsadzoval dĺžku viet práve v textoch s mnohými letopočtami.“ Preto sa čísla M1 a M2 pre tie isté skupiny líšia o desatiny.
- **Váženie (M2):** „Hodnota je vážená počtom slov alebo viet, nie priemerom kapitol.“ Výnimkou je ukazovateľ, ktorý M4 výslovne označuje ako „priemer kapitol“.
- **Pásmo kolísania a z (M2):** „Je to rozpätie štyroch kapitol A (min – max)… z-skóre: odchýlka F od priemeru kapitol A delená smerodajnou odchýlkou kapitol A (n − 1).“ Značka ●● znamená hodnotu mimo rozpätia A a zároveň |z| ≥ 2, značka ● hodnotu mimo rozpätia pri |z| < 2. Stĺpec „F mimo“ udáva, koľko z 11 textov F leží mimo rozpätia A.

### 5.2 Definície metrík (tak, ako sú zapísané)
Ak správa metriku presnejšie nedefinuje, stojí tu „bez presnej definície v správe“. Skript sa nezachoval.

| metrika | definícia podľa správy | kde |
|---|---|---|
| priemerná veta, medián, decily | počet slov vo vete; vety delené heuristicky podľa interpunkcie (od M2 s opravou radových čísloviek) | M1, M2 |
| vety ≤ 5, ≥ 30, ≥ 40 slov | podiel viet s daným počtom slov | M1, M2 |
| viet na odsek | bez presnej definície v správe | M1, M2 |
| vety začínajúce predložkou | príklady „V roku…, Na jar…“ | M1, M2 |
| vety začínajúce konektorom | M1: „(A, No, Teda, Pritom, Potom…)“; M2: „(A, No, Ale, Lenže, Teda, Takže, Pritom, Potom, Napokon, Preto, Tak…)“ | M1, M2 |
| vety začínajúce dátumom/rokom | „(„V roku…“, „V marci 1994…“)“ (M2); M3 „časovým údajom (V roku, V marci 2019, Koncom…)“ | M2, M3 |
| otázky v hlavnom texte / 1000 slov | M1 „rečnícke otázky“; M2 „otázky v hlavnom texte“ | M1, M2 |
| kondicionál „by“, „vraj“, „podľa“ / 1000 | výskyty slova na 1000 slov | M1, M2 |
| čísla / 1000 slov | M4: „bez čísloviek písaných slovom“; inde bez presnej definície | M1, M2, M4 |
| vlastné mená / 100 slov | rozpoznávanie podľa veľkého písmena | M1, M2 |
| „, ktor-“ / 100 viet | M1 „(vzťažná veta)“; M2 „„, (predl.) ktor-““, teda aj s predložkou (preto vyššie čísla) | M1, M2 |
| odkazy „bola reč / sme videli / v kapitole o…“ / 1000 | zoznam frázy podľa názvu | M1, M2 |
| autorské „my“ | M1 „(uvidíme, začneme…)“; M2 úzke „(uvidíme, pozrieme, nás…)“ a široké „(všetky tvary 1. os. mn. č.)“ | M1, M2 |
| MATTR | lexikálna pestrosť, „okno 300“ (M2) | M1, M2 |
| Burrows Delta | M1: „na 86 funkčných slovách (vzdialenosť od kap. 1–4)“. M2: „84 funkčných slovách (zoznam zo syntax.py bez duplicít). Normalizácia je teraz na 41 textoch (kap. 1–40 a Epilóg), nie na 27“; „Vzdialenosť od centroidu A“. Pri kapitolách A je to leave-one-out. Kontrola na 150 najčastejších slovách. | M1, M2 |
| zložitosť súvetí | „hranica vety v súvetí je čiarka, bodkočiarka, dvojbodka alebo pomlčka, po ktorej nasleduje spojka alebo vzťažné slovo…, plus veta, ktorá sa začína podraďovacou spojkou… Hĺbka vnorenia je najdlhší rad vedľajších viet, ktoré idú za sebou bez návratu do hlavnej vety… Je to horný odhad“ | M2, § 3 |
| pasívum | „Pasívne príčastia sa rozpoznávajú podľa koncoviek s krátkym zoznamom výnimiek“ | M2, § 4, § 13 |
| odsek končiaci zovšeobecnením | M4: „posledná veta odseku je bez čísla aj bez mena (zovšeobecnenie, pointa)“; M3: „posledná veta odseku je všeobecná (bez čísla, „je, možno, treba…“)“ | M3, M4 |

Obmedzenia, ktoré merania samy uvádzajú (M1, M2 § 13):
- hlavný text má v kapitole len 2 – 4 tisíc slov;
- téma ovplyvňuje počet čísel a mien;
- „A má len štyri kapitoly, preto je rozpätie A úzke a z-skóre citlivé“;
- Epilóg (684 slov) a kap. 32 (1 530 slov) sú krátke;
- syntaktický analyzátor pre slovenčinu nebol v prostredí k dispozícii.

### 5.3 M1 – 2026-11-27, skupiny A – D
Skripty: `scratchpad/styl/text.py, metriky.py, syntax.py` (nezachované).

```csv
ukazovateľ;A;B;C;D
priemerná veta (slová);16,5;16,6;18,5;18,2
medián vety;15,5;15,7;18,3;17,2
vety ≤ 5 slov;6,3 %;5,6 %;4,2 %;2,9 %
vety ≥ 30 slov;7,0 %;7,5 %;10,8 %;9,6 %
viet na odsek;6,3;6,1;5,8;5,3
vety začínajúce predložkou (V roku…, Na jar…);13,6 %;19,4 %;23,8 %;18,6 %
vety začínajúce konektorom (A, No, Teda, Pritom, Potom…);7,1 %;4,0 %;2,0 %;4,4 %
rečnícke otázky / 1000 slov;0,41;0,10;0,11;0,00
kondicionál „by“ / 1000;3,3;2,4;1,7;1,8
„vraj“ / 1000;1,2;0,8;0,1;0,5
„podľa“ / 1000;1,5;3,1;3,2;2,7
čísla / 1000 slov;9,7;16,6;21,9;16,3
vlastné mená / 100 slov;5,2;8,3;11,0;6,9
„, ktor-“ (vzťažná veta) / 100 viet;25;24;26;29
dvojbodka / 100 viet;9,4;4,3;2,7;6,5
odkazy „bola reč / sme videli“ / 1000;0,1;0,0;0,1;1,6 (kap. 22–23: 0,95)
autorské „my“ (uvidíme, začneme…) / 1000;0,8;0,4;0,0;1,1
priemerná veta v úvodnej scéne;15,5;13,5;16,3;17,5
MATTR (lexikálna pestrosť);0,75;0,75;0,74;0,74
```

Burrows Delta po kapitolách (86 funkčných slov, vzdialenosť od kap. 1 – 4; normalizácia na 27 textoch podľa poznámky v M2):

```csv
kapitola;Delta
01;0,77
02;0,77
03;0,72
04;0,83
05;0,80
06;0,88
07;0,94
08;0,82
09;1,03
10;0,93
11;0,95
12;1,20
13;0,98
14;1,09
15;1,02
16;1,09
17;1,26
18;1,00
19;1,12
20;1,31
21;1,06
22;0,94
23;1,00
24;1,15
25;1,02
26;0,84
27;0,96
```

Ďalej doslovne z M1: „Kapitoly v rámci A sa navzájom líšia v priemere o 1,25. Priemerná vzdialenosť kapitol k A-kapitolám: B 1,19, C 1,36, D 1,27.“

### 5.4 M2 – 2026-11-30, štylometria (A, B, C, D prepočítané, F)
Skripty: `scratchpad/styl/2026-11-30/stylometria/` (zaklad.py, metriky2.py, delta.py, extra.py), nezachované. Rozsah: „F obsahuje 24 347 slov a 1 358 viet, A 10 643 slov a 640 viet.“

Hlavné ukazovatele:

```csv
ukazovateľ;A;B;C;D;F;rozpätie A;z(F);F mimo;
priemerná veta (slová);16,6;16,4;17,4;17,6;17,9;15,8–17,5;+1,9;8/11;●
medián vety;15;15;17;17;17;14,5–16;+2,2;7/11;●●
vety ≤ 5 slov;5,9 %;5,4 %;4,2 %;3,8 %;4,4 %;4,6–8,7;−1,0;8/11;●
vety ≥ 30 slov;7,5 %;6,5 %;8,0 %;8,4 %;10,8 %;5,0–10,3;+1,6;6/11;●
vety ≥ 40 slov;0,9 %;0,7 %;0,4 %;0,7 %;1,6 %;0,7–1,5;+1,8;7/11;●
viet na odsek;6,3;6,2;6,0;5,7;5,4;5,8–6,6;−2,6;11/11;●●
vety začínajúce predložkou;14,1 %;19,4 %;25,0 %;19,5 %;23,6 %;10,7–16,7;+3,8;11/11;●●
vety začínajúce konektorom (A, No, Ale, Lenže, Teda, Takže, Pritom, Potom, Napokon, Preto, Tak…);6,1 %;2,2 %;0,6 %;2,3 %;1,7 %;3,3–7,9;−2,0;10/11;●●
vety začínajúce dátumom/rokom („V roku…“, „V marci 1994…“);1,3 %;3,6 %;4,2 %;2,3 %;6,0 %;0–2,9;+3,1;10/11;●●
otázky v hlavnom texte / 1000 slov;0,38;0,11;0,24;0,00;0,12;0,24–0,50;−2,4;8/11;●●
kondicionál „by“ / 1000;3,3;2,4;1,8;1,8;2,6;1,0–4,5;−0,2;5/11;
„vraj“ / 1000;1,22;0,80;0,24;0,51;0,16;0,45–1,50;−2,1;9/11;●●
„podľa“ / 1000;1,5;3,1;3,2;3,2;5,6;0–2,8;+3,7;11/11;●●
čísla / 1000 slov;8,3;17,3;22,3;19,4;22,3;2,8–15,5;+2,4;8/11;●● (látka)
vlastné mená / 100 slov;4,9;8,3;10,8;7,2;7,3;4,1–6,9;+1,7;10/11;● (látka)
„, (predl.) ktor-“ / 100 viet;33;30;32;35;38;27–37,5;+1,1;7/11;●
dvojbodka / 100 viet;9,4;4,3;2,3;6,3;4,5;5,0–11,4;−1,5;9/11;●
odkazy „bola reč / sme videli / v kapitole o…“ / 1000;0,56;0,34;0,49;1,54;0,37;0–0,95;−0,2;0/11;
autorské „my“, úzke (uvidíme, pozrieme, nás…) / 1000;1,03;0,34;0,00;0,64;0,21;0–2,1;−0,6;1/11;
autorské „my“, široké (všetky tvary 1. os. mn. č.) / 1000;3,7;1,7;0,5;1,5;1,1;1,4–6,6;−0,7;9/11;●
priemerná veta v úvodnej scéne;15,3;13,1;15,6;16,2;15,4;14,1–18,1;−0,1;2/10;
MATTR (lexikálna pestrosť, okno 300);0,75;0,75;0,74;0,74;0,75;0,73–0,76;−0,2;5/11;
priemerná dĺžka slova (znaky);5,30;5,38;5,29;5,30;5,37;5,20–5,40;+0,6;7/11;
```

Rozdelenie dĺžok viet (decily, slová), doslovne: „A 7 · 9 · 11 · 13 · 15 · 18 · 20 · 24 · 28, F 8 · 10 · 12 · 15 · 17 · 19 · 22 · 25 · 30.“

Po kapitolách (\* pri A je Delta počítaná leave-one-out):

```csv
kap.;slov;veta ⌀;medián;≤5 %;≥30 %;viet/odsek;zač. predl. %;zač. konekt. %;otázky ‰;by ‰;vraj ‰;podľa ‰;čísla ‰;mená %;dvojb./100v;„my“ šir. ‰;scéna ⌀;Delta k A
1;4229;17,5;16;4,5;10,3;6,5;14,9;7,9;0,24;4,5;1,42;2,8;2,8;4,1;10,7;6,6;14,5;0,98*
2;2235;16,0;15;5,0;5,0;5,8;10,7;5,0;0,45;2,7;0,45;0,9;10,7;4,3;11,4;1,8;14,1;1,00*
3;2180;15,8;14,5;8,7;5,8;6,6;13,8;6,5;0,46;3,7;1,38;0,0;9,6;6,9;8,7;1,4;18,1;0,90*
4;1999;16,7;16;6,7;6,7;6,3;16,7;3,3;0,50;1,0;1,50;1,0;15,5;5,2;5,0;2,0;15,3;1,07*
31;2340;16,7;15,5;3,6;6,4;5,4;30,0;0,7;0;0,4;0;4,3;41,9;8,1;2,1;0,4;14,3;1,03
32;1530;18,2;17;1,2;14,3;4,9;32,1;0,0;0;2,0;0;5,9;35,3;8,6;2,4;0,0;16,3;1,25
33;3087;19,5;18;3,8;13,3;5,5;20,9;1,9;0,32;1,9;0,32;5,2;28,8;9,5;8,2;0,0;17,6;0,97
34;2695;17,7;16,5;6,6;11,8;5,4;23,7;1,3;0;4,5;0;5,6;16,7;7,8;5,3;0,0;16,5;0,93
35;2340;17,6;16;5,3;9,8;5,8;22,6;1,5;0;0,9;0,85;6,0;19,7;7,1;4,5;3,0;17,6;1,05
36;1758;16,6;16;2,8;7,6;5,3;25,5;0,9;0;5,1;0;4,0;14,8;5,8;3,8;0,0;13,9;1,08
37;1707;17,1;16;4,0;7,0;5,3;21,0;2,0;0;0,6;0;5,3;20,5;7,1;3,0;2,3;15,7;1,04
38;3372;18,1;17,5;3,2;12,4;5,6;24,2;2,7;0;2,1;0;5,9;22,2;8,0;3,8;1,2;16,1;1,04
39;2488;18,7;17;4,5;14,3;5,1;20,3;3,8;0,40;2,4;0;8,4;19,3;8,2;3,0;1,2;14,6;1,22
40;2346;17,8;17;8,3;9,1;5,7;19,7;0,8;0,43;5,5;0;5,5;10,7;3,1;3,8;1,3;12,6;0,88
Epilóg;684;20,1;19;2,9;14,7;5,7;17,6;2,9;0;4,4;1,46;2,9;2,9;3,1;17,6;7,3;–;1,49
```

Zložitosť súvetí:

```csv
ukazovateľ;A;B;C;D;F;rozpätie A;z(F)
čiarky na vetu;1,67;1,45;1,52;1,51;1,57;1,43–2,02;−0,1
podraďovacie spojky a vzťažné slová na vetu;0,79;0,66;0,75;0,79;0,81;0,59–0,92;+0,4
priraďovacie spojky na vetu;0,89;0,84;0,81;0,86;0,85;0,80–0,98;−0,3
podiel súvetí;65 %;59 %;63 %;66 %;67 %;58–73;+0,5
odhad viet v súvetí (klauzy na vetu);2,18;1,99;2,01;2,08;2,15;1,96–2,43;+0,1
vety s ≥ 3 klauzami;32 %;26 %;26 %;28 %;30 %;26–40;−0,1
vety s ≥ 2 vedľajšími vetami;23 %;18 %;16 %;19 %;22 %;14–33;+0,2
hĺbka vnorenia, priemer;0,74;0,65;0,69;0,74;0,80;0,65–0,90;+0,5
vety s hĺbkou ≥ 2;13,9 %;10,8 %;9,1 %;9,5 %;13,3 %;9,2–18,6;+0,1
vsuvky v pomlčkách / 100 viet;0,16;0,37;0;0;0,44;0–0,83;+0,6
zátvorky / 100 viet;0,78;0,37;2,54;0,90;0,74;0–2,14;0,0
```

Pasívum a neosobné tvary (na 1000 slov):

```csv
ukazovateľ / 1000 slov;A;B;C;D;F;rozpätie A;z(F)
opisné pasívum (byť + príčastie: „bol popravený“, „boli zachytené“);1,69;1,02;0,97;0,77;0,86;0,89–2,13;−1,3
neosobné „sa“ + -lo („ukázalo sa“, „dalo sa“);1,22;2,05;1,10;1,93;1,44;0,47–3,00;0,0
modálne neosobné (možno, treba, dá sa, zdá sa, údajne…);1,79;1,02;0,73;0,39;0,94;0,46–3,13;−0,5
spolu;4,70;4,09;2,80;3,09;3,24;3,21–5,50;−1,4
„sa“ celkovo;24,9;24,1;20,2;21,9;21,2;18,4–35,5;−0,6
```

Nominálnosť a referovanie:

```csv
ukazovateľ;A;B;C;D;F;rozpätie A;z(F);F mimo
predložky / 100 slov;10,3;11,6;12,9;12,5;12,2;9,9–10,6;+5,9;11/11
podstatné mená na -osť/-nie/-tie/-cia / 100 slov;1,94;1,95;1,91;2,05;2,20;1,83–2,20;+1,5;8/11
uvádzacie sloveso + „že“ (tvrdil, uviedol, oznámil, vyhlásil, priznal… že) / 1000;0,64;1,51;2,39;1,46;2,50;0–1,38;+2,5;8/11
„je/bol to…“ na 100 viet;1,9;1,1;2,1;1,4;1,5;–;–;–
```

Burrows Delta po kapitolách, 84 funkčných slov, z-skóre na 41 textoch. Hodnoty kap. 1 – 4 sú „skreslené nadol“; férové leave-one-out hodnoty sú 0,90 – 1,07.

```csv
kapitola;Delta
01;0,74
02;0,75
03;0,68
04;0,80
05;0,77
06;0,81
07;0,88
08;0,76
09;0,97
10;0,89
11;0,91
12;1,11
13;0,91
14;1,02
15;0,94
16;1,04
17;1,16
18;0,93
19;1,01
20;1,19
21;1,02
22;0,85
23;0,93
24;1,05
25;0,96
26;0,79
27;0,92
28;0,95
29;0,95
30;1,02
31;1,03
32;1,25
33;0,97
34;0,93
35;1,05
36;1,08
37;1,04
38;1,04
39;1,22
40;0,88
Epilóg;1,49
```

```csv
skupina;priem. Delta kapitol ku kapitolám A;min – max
vnútri A (páry kapitol A);1,19;1,10 – 1,30
B (7–9);1,12;0,91 – 1,26
C (19–21);1,25;1,11 – 1,43
D (24, 25, 27);1,18;1,04 – 1,34
F (31–40 + Epilóg);1,26;0,97 – 1,76
F bez Epilógu;1,22;0,97 – 1,44
```

Kontrola na 150 najčastejších slovách (doslovne): „vnútri A 1,04, B 1,08, C 1,25, D 1,13, F bez Epilógu 1,14.“

Prvá a posledná veta odseku (priemerná dĺžka v slovách):

```csv
;prvá veta odseku;posledná veta odseku;posledná veta ≤ 8 slov
A;14,4;17,0;11 %
B;15,0;15,0;21 %
C;17,9;19,4;14 %
D;14,8;18,1;13 %
F;16,9;18,0;14 %
```

Úvodné scény (doslovne): „F má 10 scén (Epilóg žiadnu) s 1 463 slovami. Priemerná veta 15,4 (A 15,3), medián 14 (A 15,5), krátke vety ≤ 8 slov 17 % (A 21 %). Priemer posledných troch viet scény je 12,9 (A 12,9).“

### 5.5 M3 – 2026-11-30, slovakistka
Skripty: `scratchpad/styl/2026-11-30/slovakistka/` (m.py, x.py, r.py, i.py), nezachované. Rozsah: „A 10 643 slov hlavného textu (101 odsekov, 638 viet), F 24 347 slov (250 odsekov, 1 341 viet). Scény: A 642 slov, F 1 463 slov“. Počet viet sa líši od M2 (640 / 1 358), lebo delenie je iné.

```csv
ukazovateľ;A;D (kap. 24, 25, 27);F;kap. 7;kap. 26
priemerná veta (slová);16,7;18,1;18,2;16,8;16,6
medián / dolný kvartil;15 / 10;17 / 12;17 / 12;15;16
vety ≤ 5 slov;6,0 %;3,5 %;4,4 %;6,7 %;10,3 %
vety ≥ 30 slov;7,5 %;10,3 %;11,7 %;10,4 %;8,2 %
po dlhej vete (≥ 25) príde krátka (≤ 10);33 %;27 %;24 %;–;–
priemerný rozdiel dĺžok susedných viet;10,5;10,0;10,6;–;–
viet na odsek;6,3;5,6;5,4;5,2;6,0
čiarky na vetu;1,67;1,56;1,59;1,57;1,53
„, ktor-“ / 100 viet;28,7;32,6;33,8;24,6;28,0
„, že“ / 100 viet;14,6;14,7;19,7;13,4;13,4
„keď“ / 100 viet;6,9;7,7;3,7;7,5;5,2
„pretože/lebo/keďže“ / 100 viet;4,2;3,7;2,5;0,0;3,0
dvojbodka / 100 viet;9,4;6,5;4,6;4,5;9,1
veta začína predložkou;14,4 %;19,8 %;23,4 %;17,2 %;19,0 %
veta začína časovým údajom (V roku, V marci 2019, Koncom…);1,7 %;4,2 %;8,0 %;1,5 %;3,9 %
odsek začína časovým údajom;4,0 %;5,2 %;14,4 %;3,9 %;10,3 %
veta začína konektorom (A, No, Lenže, Teda, Potom…);7,7 %;3,7 %;3,1 %;4,5 %;5,2 %
rečnícke otázky / 1000 slov;0,38;0,00;0,12;0,00;0,00
kondicionál „by“ / 1000;3,3;1,8;2,6;3,1;1,6
„vraj“ / 1000;1,2;0,5;0,16;1,3;0,8
„podľa“ / 1000;1,5;3,2;5,6;4,0;2,6
„podľa“ + inštitúcia, médium, dokument / 1000;0,4;0,6;3,5;0,9;0,8
vyhlasovacie slovesá (oznámil, potvrdil, uviedol, obvinil, poprel…) / 1000;0,7;2,4;5,2;1,8;0,3
súdne a procesné slová / 1000;0,9;1,8;8,5;2,2;1,3
inštitúcie (súd, polícia, ministerstvo, FBI…) / 1000;2,8;–;19,1;–;–
funkcia + meno („minister vnútra Daniel Lipšic“) / 1000;0,3;–;1,8;–;–
čísla / 1000 slov;8,3;19,4;22,3;10,2;16,1
mesiace / 1000 slov;1,3;5,9;12,2;2,2;4,7
vlastné mená / 100 slov;4,9;7,3;7,4;7,2;5,4
skratky veľkými písmenami / 1000;0,9;10,2;9,2;1,8;6,7
pasívum byť + príčastie / 1000;3,9;1,8;2,1;3,6;2,6
zvratné pasívum (sa + 3. os.) / 1000;9,9;8,8;7,4;7,1;7,8
podstatné mená na -nie/-tie/-osť / 100;1,72;1,66;1,68;1,64;2,20
priemerná dĺžka slova;5,28;5,31;5,39;5,33;5,28
posledná veta odseku obsahuje číslo;5 %;19 %;22 %;8 %;5 %
posledná veta odseku je všeobecná (bez čísla, „je, možno, treba…“);19 %;10 %;11 %;8 %;18 %
generické vety „Kto…, Ak…“ na začiatku / 1000;1,4;–;0,7;–;–
autorské „my“ (uvidíme, sme videli, nás…) / 1000;1,8;0,9;0,4;0,4;1,6
```

Úvodné scény:

```csv
;A;D;F
priemerná veta;15,3;16,7;15,6
vety ≤ 5 slov;14,3 %;3,2 %;10,6 %
vety ≥ 30 slov;4,8 %;0 %;5,3 %
veta začína predložkou;14 %;42 %;29 %
čísla / 1000;4,7;17,4;22,6
```

F podľa kapitol:

```csv
kap.;priem. veta;≥ 30 sl.;odsek začína dátumom;„podľa“ /1000;súdne slová /1000;posl. veta s číslom;posl. veta všeobecná
A spolu;16,7;7,5 %;4 %;1,5;0,9;5 %;19 %
31 Únos;17,6;10,5 %;12 %;4,3;32,5;38 %;4 %
32 Gorila, Tiergarten;18,7;17,1 %;24 %;5,9;26,8;59 %;6 %
33 Veľké uši;20,0;14,3 %;7 %;5,2;6,2;31 %;14 %
34 Bin Ládin;17,7;11,8 %;29 %;5,6;1,9;11 %;11 %
35 Čína;17,6;9,8 %;13 %;6,0;5,1;13 %;17 %
36 Pegasus;16,6;7,5 %;10 %;4,0;5,1;15 %;20 %
37 Stuxnet;17,2;8,1 %;11 %;5,3;1,8;37 %;0 %
38 Bellingcat;18,4;13,1 %;12 %;5,9;5,6;18 %;12 %
39 Ukrajina;18,7;14,3 %;15 %;8,4;8,4;15 %;8 %
40 Umelá inteligencia;17,8;9,1 %;17 %;5,5;0,4;4 %;13 %
Epilóg;20,1;14,7 %;0 %;2,9;0,0;0 %;17 %
```

Látka alebo posun štýlu (kvalitatívne roztriedenie):

```csv
jav;látka (súčasné kauzy, súdy, správy);posun štýlu
viac čísel, mesiacov, skratiek, inštitúcií;áno, prevažne;–
„podľa“ a právne vymedzenie istoty;áno (nedokončené konania, právna opatrnosť pri žijúcich osobách);čiastočne: formula sa opakuje a vytláča „vraj“ aj historiografickú kritiku prameňa
procesná terminológia, „vec“, „uložil“, „(ne)konštatoval“;áno v ch31, ch32;čiastočne: autor preberá jazyk spisu namiesto toho, aby ho prerozprával
vety a odseky začínajúce dátumom, deň v týždni, hodina;len sčasti (presné dáta sú k dispozícii);áno: v A je čas v situácii (drift 10), v F je východiskom vety
„keď“ → dátumové určenie;–;áno
ubudnutie „my“-sprievodcu a otázok;–;áno
ubudnutie iniciálnych konektorov a dvojbodky;–;áno
funkcia + meno pred podmetom;čiastočne (veľa aktérov s funkciou);áno: publicistická šablóna
prívlastkové vzťažné vety na identifikáciu;čiastočne;áno
koniec odseku údajom;–;áno, najmä ch31, ch32, ch37
scény: dátumový vstup, „nevedel, že“;–;áno, ako opakovaná schéma
rytmus scén, slovník, nominalizácia, pasívum;–;nie (F je na úrovni A)
```

### 5.6 M4 – 2026-11-30, redaktor
Skripty: `scratchpad/styl/2026-11-30/redaktor/` (met.py, red.py, red2.py, red3.py, konce*.py), nezachované.

```csv
ukazovateľ;A;F;kap. 7 + 26;pozn.
priemerná / mediánová veta (slová);16,5 / 15,5;18,0 / 16,9;16,7 / 15,5;Epilóg 20,1
vety ≤ 5 slov;6,3 %;4,3 %;–;
vety ≥ 30 slov;7,0 %;11,6 %;–;
číslice na 1000 slov;9,7;23,0;10,2 / 16,1;bez čísloviek písaných slovom
názvy mesiacov na 1000 slov;1,6;12,9;2,2 / 4,7;
odseky bez jedinej číslice;52 %;18 %;45 %;
odseky, ktoré sa začínajú dátumom;4 %;15 %;9 %;
vety, ktoré sa začínajú predložkou;13,7 %;23,8 %;17,2 / 19,0 %;C (27. 11.) 23,8 %
rôzne vlastné mená v prvých 1500 slovách kapitoly;60;78 (kap. 31–34: 86–92);61 / 57;
rôzne skratky (SIS, NSA, GRU…);7;50;9;9,5 výskytu / 1000 v F, 0,8 v A
„podľa“ na 1000 slov;1,2;5,6 (kap. 39: 8,4);4,0 / 2,6;D (27. 11.) 2,7
vety, ktoré sa začínajú „Podľa“;0,8 %;2,8 %;1,6 %;
slová úradov a konania (súd, prokuratúra, obžaloba, vyšetrovanie, ministerstvo, médiá…) na 1000;1,4;12,3;7,5 / 3,4;
„vraj“ na 1000;1,2;0,1;1,3 / 0,8;
úvahové častice (teda, takže, lenže, totiž, vlastne, predsa, možno, azda) na 1000, priemer kapitol;2,7;1,0;–;
rečnícke otázky rozprávača v hlavnom texte;4 (v každej kapitole jedna);1 (koniec kap. 39);0;ďalšia otázka v kap. 40 je pripísaná iným („otázku, ktorú si odvtedy kladú vývojári aj vlády“)
autorské „my“ (navštívime, uvidíme, vieme, poznáme, nás…) na 1000;2,0;0,8;0,9 / 1,8;
oslovenie čitateľa „vy“;1;0;–;
posledná veta odseku obsahuje dátum alebo číslo;5 %;24 %;6 %;
posledná veta odseku odkazuje na úrad, súd alebo „podľa“;6 %;25 %;12 %;
posledná veta odseku je bez čísla aj bez mena (zovšeobecnenie, pointa);65 %;44 %;65 %;
úvodná scéna: priemerná veta / posledné tri vety;15,5 / 12,9;15,7 / 12,9;–;
úvodná scéna: číslice na 100 slov;0,5;2,1 (kap. 38: 5,7);–;
```

Konce odsekov podľa kapitol:

```csv
;koniec dátumom;koniec zovšeobecnením;„podľa“
kap. 1 · 2 · 3 · 4;0 · 12 · 5 · 5 %;81 · 71 · 33 · 63 %;2,8 · 0,9 · 0,0 · 1,0
kap. 31;38 %;19 %;4,3
kap. 32;59 %;24 %;5,9
kap. 33;31 %;38 %;5,2
kap. 34;14 %;29 %;5,6
kap. 35;13 %;57 %;6,0
kap. 36;15 %;50 %;4,0
kap. 37;37 %;47 %;5,3
kap. 38;18 %;42 %;5,9
kap. 39;19 %;50 %;8,4
kap. 40;4 %;91 %;5,5
```

Miera odchýlky podľa kapitol (slovné hodnotenie redaktora, nie meranie):

```csv
kapitola;odchýlka;hlavný dôvod
31 Únos;veľká;kronika konania, kaskáda „podľa“, heslové životopisy
32 Gorila / Thanh;veľká;59 % koncov odseku dátumom, zoznam riaditeľov, stav konania
33 Veľké uši;stredná až veľká;"reťaz správ, článkov a súdov; zachraňuje ju scéna a pointa Klein–Snowden"
34 Bin Ládin;stredná;silné napätie a pointy, ale veľa komparzistov a dátumov
35 Čína;malá až stredná;"mechanizmy a obraz zrniek piesku; kauzy podané cez súdy"
36 Telefón;malá;najbližšie technickému etalónu
37 Kybernetické zbrane;stredná;séria útokov, 37 % koncov dátumom
38 Bellingcat;stredná;výborná detektívna časť, ale dlhá a hustá na mená
39 Ukrajina;stredná až veľká;„podľa“ 8,4 na 1000, zoznam káuz, metodické výhrady
40 Budúcnosť;malá;91 % zovšeobecňujúcich koncov, úvaha ako v A
Epilóg;malá;"zámerne hlas A; dlhé abstraktné vety, sklon k zhrnutiu"
```

### 5.7 Čo meraním nie je pokryté
- **Kap. 5, 6, 10 – 13, 15, 22, 23, 26, 28 – 30** mali v M1 a M2 len Deltu, ostatné metriky po kapitolách nie. Kap. 26 a 7 majú celé profily len v M3 a M4.
- **Časť V po štýlovej redakcii (B6/B7, 2026-11-28):** nemerané.
- **Časť VI po štýlovej redakcii (2026-11-30):** nemerané. Log uvádza pri kap. 31 len slovne „čísel v hlavnom texte o tretinu menej, dĺžka takmer rovnaká“.
- **Celá kniha po všetkých redakciách:** nemerané.

---

## 6. Hodnotenia čitateľského zážitku

**Číselná stupnica sa nepoužila.** Všetky hodnotenia sú slovné, nanajvýš s poradím kapitol.

### 6.1 Rola „čitateľ“ v kontrolách častí
- **Kto:** jeden z nezávislých agentov pri kontrole každej časti. Rola: „zvedavý dospelý laik, ktorý číta v pokoji, kapitolu za kapitolou“ (`wiki/kontroly/cast-6-citatel.md`). Porovnával s etalónmi, s `hlas.md` a `drift.md` (`cast-5-citatel.md`, `cast-6-citatel.md`).
- **Ostatné roly** (rozhodnutie 2026-11-17, `wiki/rozhodnutia.md`, r. 34; od 2026-11-18 pribudla siedma rola, r. 40):

  > - 2026-11-17 – Kontrola častí: 6 nezávislých rolí (historik/fakty, jazykový redaktor, cieľový čitateľ, kryptológ/technika, objektivita, štruktúra a sadzba); výstup = zoznam nálezov (miesto, citát, problém, závažnosť, návrh); do textu nezasahujú. Jasné opravy sa urobia hromadne, sporné a tie, ktoré menia obsah či tón, rozhoduje autor. – Autor schválil.

- **Formát nálezu** v správach čitateľa: `[Č-n] Kapitola | citát | problém | závažnosť | typ | návrh`. Ako závažnosť sa vyskytujú „chyba“, „odporúčanie“, „drobnosť“, ako typ „jasná oprava“, „sporné“, „na rozhodnutie autora“ (napríklad `cast-2-citatel.md`, Č-46; `cast-6-citatel.md`, Č-58). Každá správa má aj oddiel „Celkový dojem po kapitolách“ v súvislom texte.
- **Správy:** `wiki/kontroly/cast-1-citatel.md` … `cast-6-citatel.md`, `kap26-citatel.md`. Súhrnný počet nálezov roly čitateľ sa nezapisoval. Nálezy sú len očíslované Č-1, Č-2…

Zaznamenané poradie kapitol podľa čitateľa:

```csv
časť;poradie od najlepšej;prameň
IV (14–21);18, 19, 20, 17, 16, 14, 15; najslabšia 21;wiki/kontroly/cast-4-prehlad.md
V (22–30);25, 23, 29, 26, 27, 30, 24, 22, 28;wiki/kontroly/cast-5-prehlad.md
VI (31–40);34, 38, 39, 36, 31, 40, 35, 33, 37, 32; „Epilóg ako záver knihy funguje“;wiki/kontroly/cast-6-prehlad.md
I – III;poradie sa nezapisovalo, len najsilnejšie a najslabšie miesta;cast-1/2/3-prehlad.md
```

Celkové počty nálezov všetkých rolí podľa zlúčených prehľadov (nejde o hodnotenie zážitku, len o kontext):

```csv
časť;dátum;počet rolí (kontrolórov);nálezy spolu;poznámka;prameň
I (1–4);2026-11-18;6;asi 270;po zlúčení duplikátov asi 210;cast-1-prehlad.md
kap. 26;2026-11-18;7;nezapísané;;kap26-prehlad.md
II (5–8);2026-11-19;7;asi 270;po zlúčení asi 200;cast-2-prehlad.md
III (9–13);2026-11-20;7;asi 290;po zlúčení asi 220;cast-3-prehlad.md
IV (14–21);2026-11-26;7;asi 360;jazyk 210;cast-4-prehlad.md
V (22–30);2026-11-28;7 (8);asi 750;jazyk 400;cast-5-prehlad.md
VI (31–40, Epilóg);2026-11-30;7 (9);asi 660;jazyk 456;cast-6-prehlad.md
```

### 6.2 Traja čitatelia pri redakcii Časti IV
Každú verziu 1 redakcie (kap. 20, potom dvojice 17 + 21, 18 + 14, 16 + 19) posúdili „traja nezávislí čitatelia (slovakistka, redaktor populárno-náučnej literatúry, zvedavý čitateľ)“. Do verzie 2 sa zapracovali len **zhodné** pripomienky. Výstup je slovný a delí sa na „Ponechať / Vrátiť / Vypustiť / Opraviť chyby, ktoré vniesla verzia 1“ (`wiki/kontroly/redakcia-ch20-pred-po.md`). Číselné hodnotenie posudky nemali. Zadania pre posudky sa nezachovali, pozri časť 8.

### 6.3 Autor
Verdikty autora sú v stránkach kapitol (`wiki/kapitoly/kap-NN-*.md`, riadok **Stav**), napríklad kap. 1 „skontrolovaná autorom 2026-11-17 – bez pripomienok“. Stupnicu nemajú. Pri neskorších kapitolách často ostal stav „čaká na posúdenie autorom“ (napríklad kap. 20).

---

## 7. Drift: kedy, pri čom, ako sa zistil, čo sa zmenilo

### 7.1 Časová os
| dátum | kapitoly | čo sa zistilo | ako | prameň |
|---|---|---|---|---|
| 2026-11-17 | (pred písaním) | preventívne: „Proti driftu: pred písaním čítať etalónové kapitoly; nezavádzať zošnurované štýlové pravidlá ani čísla. – Spôsobujú tiky.“ | rozhodnutie | `rozhodnutia.md`, r. 30 |
| 2026-11-18 | Časť I (kap. 2 – 4) | kronika namiesto príbehu, podkapitola končí holým faktom, tá istá morálka v texte, rámčeku aj zhrnutí, text zopakuje úvodnú scénu (drift 1 – 4) | kontrola 6 rolami | `drift.md` 1 – 4, `cast-1-prehlad.md` |
| 2026-11-18 | kap. 26 | „úderné“ vety odtrhnuté od rozprávania (drift 5) | pripomienka autora | `rozhodnutia.md`, r. 37; `drift.md` 5 |
| 2026-11-19 | Časť II (kap. 5 – 8) | osoba nastúpi encyklopedickým heslom („osemkrát“), neistota ako formulka („asi desaťkrát“), číslovaná osnova, rámčeky za mostom (drift 6 – 9); „Hlas od kap. 7 driftoval inak ako v staroveku“, preto vznikol tretí etalón | kontrola 7 rolami | `drift.md` 6 – 9, `rozhodnutia.md`, r. 51, 53 |
| 2026-11-20 | Časť III (kap. 9 – 13) | dátum ako začiatok vety („asi 27-krát“), most ako formulka, tá istá morálka naprieč kapitolami („päťkrát „Stalin neuveril““), úvod prezradí odpoveď na rámček (drift 10 – 13); „Tik sa preniesol z Časti II napriek zápisu.“ | kontrola 7 rolami | `drift.md` 7, 10 – 13; `cast-3-prehlad.md` |
| 2026-11-26 | Časť IV (kap. 14 – 21) | „Naprieč časťou sa opakujú mosty v tvare otázky, úvody „V tejto kapitole uvidíme…“, otázka o zrade z presvedčenia (kap. 14 a 19) a refrén „krtko hľadá sám seba“.“ | kontrola 7 rolami | `cast-4-prehlad.md` |
| 2026-11-27 | A – D | **prvé meranie (M1):** najväčší odklon v Časti IV (C). Delta „rastie od kap. 9 po vrchol v kap. 12, 17 a 20 (1,20 – 1,31). Kapitoly 22–27 sa vracajú k 0,94 – 1,15.“ V D nový zvyk: odkazy na iné kapitoly. | štylometrické skripty na pokyn autora | `styl-porovnanie-2026-11-27.md` |
| 2026-11-28 | Časť V (kap. 22 – 30) | šablóny: úvody kap. 25 – 30 „Táto kapitola je o… Začneme… Potom… Napokon…“, Medzitým „Aj…“, spätný odkaz „o ktorom bola reč v … kapitole“ 11-krát v kap. 22 – 25 | kontrola 7 rolami | `cast-5-prehlad.md`, B6 |
| 2026-11-30 | Časť VI (kap. 31 – 40) | „Osem z desiatich kapitol začína „V tejto kapitole… / Táto kapitola je o…““; znova zaznamenané aj neistota ako formulka (4 nálezy) a úderné vety (3 nálezy) | kontrola 7 rolami | `cast-6-prehlad.md`, B6 a r. 133 |
| 2026-11-30 | A vs. F | **druhé meranie (M2 – M4):** zmena hlasu rozprávača zo sprievodcu na referenta | skripty na pokyn autora | `styl-porovnanie-2026-11-30*.md` |

### 7.2 Čo sa zmenilo, s číslami (doslovne zo zlúčeného prehľadu M2 – M4)
> - **Odchýlka je stredná, nie celková.** Slovník, lexikálna pestrosť (MATTR 0,75), registre autorského jazyka, zložitosť súvetí (čiarky, spojky, vedľajšie vety), pasívum (v F skôr menej) a remeslo úvodných scén sa nezmenili. Burrows Delta F ako celku (1,22) je v pásme kolísania medzi kapitolami A (1,10 – 1,30), na úrovni Časti IV.
> - **Mení sa hlas rozprávača:** z rozprávača-sprievodcu, ktorý hodnotí pramene, kladie otázky a hovorí „my“, na opatrného referenta, ktorý zapisuje, kto čo tvrdí a čo potvrdil súd.
>   - „podľa“ 1,2 – 1,5 → 5,6 na 1 000 slov; „vraj“ 1,2 → 0,1; rečnícke otázky a úvahové častice (len, teda, napokon, takže) ubudli;
>   - vety začínajúce spojkou (A, Lenže, Teda) 6 – 8 % → 2 – 3 %; vety začínajúce predložkou 14 → 24 %, dátumom 1,3 → 6 %; časová veta s „keď“ ustupuje dátumu na začiatku;
>   - inštitúcia ako podmet vety 2,8 → 19,1 na 1 000 slov; vety s „že“ po slovesách oznámil, potvrdil, vyhlásil 14,6 → 19,7 na 100 viet;
>   - medián vety 15 → 17 slov, odseky kratšie; odseky končiace zovšeobecnením 65 % → 44 %, dátumom 5 % → 24 %;
>   - čísel 2,4-krát a mesiacov 8-krát viac, rôznych skratiek 7 → 50.
> - **Príčina:** asi polovica je látka (živé kauzy, súdy, prezumpcia neviny, pravidlá menovania), druhá polovica posun štýlu – kap. 40 a Epilóg majú rovnako súčasnú látku a profil blízky A.

Čo je „za hranicou bežného kolísania kapitol A“ (●●), doslovne z M2 § 11:

> 1. **predložky na 100 slov** (z +5,9; mimo všetkých 11 textov F),
> 2. **vety začínajúce predložkou** 14 % → 24 % (z +3,8; 11/11),
> 3. **„podľa“** 1,5 → 5,6 ‰ (z +3,7; 11/11),
> 4. **vety začínajúce dátumom/rokom** 1,3 % → 6,0 % (z +3,1),
> 5. **viet na odsek** 6,3 → 5,4 (z −2,6; 11/11),
> 6. **referovanie „uviedol/vyhlásil, že“** 0,6 → 2,5 ‰ (z +2,5),
> 7. **otázky v hlavnom texte** 0,38 → 0,12 ‰ (z −2,4; malé počty),
> 8. **čísla** (z +2,4; látka),
> 9. **medián vety** 15 → 17 (z +2,2),
> 10. **„vraj“** 1,22 → 0,16 ‰ (z −2,1),
> 11. **vety začínajúce konektorom** 6,1 % → 1,7 % (z −2,0).

Zhrnutie M1 (2026-11-27), doslovne:

> 1. Text sa od etalónu nerozchádza v slovníku ani v registri, ale vo vetnej skladbe a v pomere úvahy k faktom.
> 2. Najväčší odklon je v Časti IV (C): dlhšie vety, chronologické východiská, ubudli úvahové kĺby, kondicionál a otázky, pribudli fakty.
> 3. Najnovšie kapitoly (D) sú v profile funkčných slov opäť v pásme etalónu, no:
>    - vety sú stále dlhšie a najkratších je najmenej zo všetkých skupín;
>    - rečnícke otázky v hlavnom texte chýbajú;
>    - pribudli formulkové odkazy na iné kapitoly a časté „podľa“;
>    - úvodné scény majú dlhšie vety.

### 7.3 Ako sa drift zisťoval
1. **Kontrola konceptu proti `drift.md`** po napísaní každej kapitoly (CLAUDE.md, krok 5). V logu sa zapisovala bez čísel, napríklad „Kontrola drift (3, 5, 6, 8, 9) a opakovaní“ (`log.md`, kap. 10).
2. **Kontroly po častiach siedmimi nezávislými rolami.** Na drift upozorňovali najmä jazyk, čitateľ a štruktúra. Odtiaľ pochádzajú príznaky drift 1 – 4 a 6 – 13.
3. **Pripomienky autora** (drift 5, 2026-11-18).
4. **Štylometrické merania** M1 až M4, len dvakrát a na pokyn autora.

---

## 8. Redakcia (Časť IV, pilot na kap. 20)

### 8.1 Prompt redakcie
**Doslovný prompt redakcie, ani prompty pre troch posudzovateľov, neviem doložiť.** Redakcia prebehla 2026-11-27. Zachovaný záznam konverzácie sa začína až 2026-12-01 a prompty sa do wiki neukladali.

Najbližší zachovaný text je **plán redakcie**, ktorý sa pred začatím poslal autorovi a podľa ktorého sa redigovalo. Tu je doslovne, r. 1 – 49 (`wiki/kontroly/plan-redakcie-cast4-2026-11-27.md`):

```markdown
# Plán ľahkej štylistickej redakcie Časti IV (2026-11-27)

Vychádza z [[kontroly/styl-porovnanie-2026-11-27]]. Autor súhlasil s ľahkou cielenou redakciou kapitol, v ktorých sa vetná skladba vzdialila od etalónov kap. 1 a 7. Kapitoly 1 – 13 a 15 sa nemenia. Kap. 22 – 27 prídu na rad s vlastnou kontrolou Časti V.

## Rozsah a poradie (podľa veľkosti odklonu)
| poradie | kap. | priem. veta | predl./dátum. začiatky | Delta k kap. 1–4 | hlavný problém |
|---|---|---|---|---|---|
| 1 (pilot) | 20 Mossad | 18,7 | 17 % | 1,31 | dlhé súvetia (4 vety nad 40 slov), konce podkapitol holým faktom, nijaký úvahový kĺb |
| 2 | 17 Ilegáli | 18,7 | 24 % | 1,26 | dlhé súvetia (57, 49), 4 zo 6 podkapitol končia faktom |
| 3 | 21 Špióni s perom | 19,1 | 30 % | 1,06 | najdlhšie vety v knihe, životopisné reťaze „V roku…“ |
| 4 | 18 Za železnou oponou | 17,9 | 32 % | 1,00 | najviac viet so začiatkom dátumom (21), 7 odsekov ako kronika |
| 5 | 14 Atómoví špióni | 17,3 | 24 % | 1,09 | dve veľmi dlhé vety (64, 53), konce faktom |
| 6 | 16 Berlín | 18,6 | 20 % | 1,09 | dlhé vety, konce podkapitol kuriozitou alebo číslami |
| 7 | 19 Krtkovia | 17,6 | 22 % | 1,12 | mierny odklon, len konce a začiatky viet |

Porovnanie (kap. 1–4 / etalón kap. 7): priemerná veta 16,5 / 16,8, predložkové začiatky 14 % / 13 %.

## Štyri úkony
1. **Začiatky viet.** Časť viet, ktoré sa začínajú dátumom alebo príslovkovým určením („V roku…, V júni…, Na jar…“), prestavať tak, aby začínali človekom, vecou alebo situáciou, ako v kap. 7 („V máji 1913 sedeli…“ zostáva len tam, kde dátum naozaj otvára scénu). Rozbiť odseky, v ktorých sa dva a viac takých začiatkov radí za sebou ako v kronike.
2. **Dlhé súvetia.** Vety nad 40 slov rozdeliť alebo zjednodušiť (najviac jedna v kapitole). Reťaze „…, ktorý…, a…, ktorý…“ preusporiadať.
3. **Úvahové kĺby.** Na jednom až dvoch miestach v kapitole vrátiť otázku, ktorú si kladie čitateľ, alebo krátke vysvetlenie „prečo“ s odpoveďou z prameňa, ako v kap. 1 („Prečo Ramesses beduínom uveril?“). Najviac dve otázky v kapitole, aby nevznikla formulka.
4. **Konce podkapitol.** Kde sa podkapitola končí holým faktom (drift 2) alebo úderom (drift 5), doplniť alebo preskupiť posledný odsek tak, aby myšlienka doznela, bez novej morálky (drift 3, 12).

## Hranice
- Fakty, mená, dátumy, citáty, úvodné scény, rámčeky, karty, mapy a zhrnutia sa nemenia. Nové fakty sa nepridávajú.
- Žiadne nové odkazy na iné kapitoly.
- Dĺžka kapitoly ±3 %. Zmenených najviac asi 15 % viet.
- Po úprave kontrola proti drift.md (najmä 2, 3, 5, 10, 12) a na opakovania slov (však, pritom, napokon, tak).

## Cieľové hodnoty (meria sa tým istým skriptom)
- priemerná veta ≤ 17,5 slova, vety nad 40 slov najviac jedna;
- predložkové a dátumové začiatky ≤ 18 %;
- aspoň jeden úvahový kĺb alebo otázka v hlavnom texte;
- nijaká podkapitola nekončí holým faktom;
- Delta funkčných slov ku kap. 1–4 ≤ 1,15.

## Postup
1. Pilot: kap. 20. Poslať autorovi zmenený súbor, porovnanie metrík pred a po a 5 – 6 ukážok „pred → po“. Autor posúdi mieru zásahu.
2. Po schválení pilota ostatné kapitoly v poradí 17, 21, 18, 14, 16, 19, po dvoch. Pri každej dávke metriky, ukážky a kontrola sadzby (preklad, delenie mien).
3. Na konci stránky kapitol (riadok o redakcii), log.md, súhrnná tabuľka pred a po.

## Úprava metódy po pilote (kap. 20, posudky troch čitateľov)
- Metriky nie sú kvóty. Otázka čitateľa len tam, kde ju naozaj má, a po udalosti; najviac jedna na podkapitolu; otvára odsek.
- Pri tejto redakcii sa začiatky viet neprehadzovali len preto, aby veta nezačínala „V…“ (dohoda platila len pre túto redakciu, autor ju 2026-11-27 zrušil ako trvalé pravidlo).
- Súvetie deliť len pri dvoch súperiacich témach, inak prestavať.
- Konce podkapitol: konkrétny fakt s iróniou ako v kap. 7, nie morálka; overiť, či myšlienku nenesie záverečný odsek, Na zamyslenie či zhrnutie.
- Názory historikov stavať vedľa seba bez verdiktu. Po presunoch kontrolovať zámená, podmety a opakovania.
- Delta funkčných slov nie je cieľ.

```

Pozor: v tabuľke plánu sú čísla z M1, teda so starým delením viet.

Poučenie z pilotu zapísané v `redakcia-ch20-pred-po.md` (doslovne):

```markdown
## Poučenie pre ďalšie kapitoly (doplnené do plánu)
1. Metriky nie sú kvóty. Otázka len tam, kde ju čitateľ naozaj má, otvára odsek a prichádza po udalosti, nie pred ňou. Najviac jedna na podkapitolu.
2. Za problém sa pokladá len dátum na začiatku vety. Začiatok situáciou alebo miestom sa nemení.
3. Súvetie sa delí len vtedy, keď v ňom súperia dve témy. Inak sa prestavia (vsuvka, iné poradie) a nerozseká na holé oznamovacie vety.
4. Záver podkapitoly sa končí konkrétnym faktom s iróniou ako v kap. 7, nie zovšeobecnením. Treba overiť, či tú myšlienku už nenesie záverečný odsek, Na zamyslenie alebo zhrnutie.
5. Pri názoroch historikov sa pramene stavajú vedľa seba, bez verdiktu.
6. Po každom presune viet treba skontrolovať zámená, nevyjadrené podmety a opakované slová v odseku.
7. Delta funkčných slov sa nepoužíva ako cieľ, na úpravy viet je necitlivá.
```

### 8.2 Čo sa upravovalo
Podrobne „pred → po“, zmena po zmene, sú úpravy zapísané v `wiki/kontroly/redakcia-ch20-pred-po.md` (9 zmien), `redakcia-ch17-ch21-pred-po.md` (kap. 17: 5, kap. 21: 6), `redakcia-ch18-ch14-pred-po.md` (kap. 18: 6, kap. 14: 9) a `redakcia-ch16-ch19-pred-po.md` (kap. 16: 4, kap. 19: 4). Počty zmien zodpovedajú nadpisom „Zmena N“ v týchto súboroch. Pilot kap. 20, doslovne:

```markdown
## Čo posudky povedali (zhoda všetkých troch)
- **Ponechať:**
  - chronologické poradie v podkapitole o procese (rozsudok a poprava pred Arendtovou);
  - otázku o Bauerovi s odpoveďou z prameňa;
  - kontrastnú vetu s Aharonim, ktorá vracia rámček Ako to funguje;
  - delenie dlhých viet tam, kde v nich súperili dve témy (San Fernando, 21. marec, Kneset, Zamir).
- **Vrátiť:**
  - začiatky viet situáciou („Počas olympijských hier…“, „Na plážach pri Bejrúte…“); nie sú to dátumové začiatky a dávali vete filmový rytmus;
  - delenie „…odvety. Tá ju zaviedla…“;
  - heslovú vetu „Bauer bol…“.
- **Vypustiť:**
  - moralizujúcu záverečnú vetu o Bejrúte: tú istú myšlienku nesie záverečný odsek aj rámček Na zamyslenie (drift 3);
  - otázku v Lillehammeri: prezrádzala pointu ešte pred udalosťou (drift 5).
- **Opraviť chyby, ktoré vniesla verzia 1:**
  - „videla v ňom“ → „v Eichmannovi“;
  - nevyjadrený podmet → „Eichmann pred súdom len hral rolu“;
  - „stačila podoba a jazyk“ → „stačili“;
  - opakované „storočia“;
  - superlatív „jedna z najbystrejších pozorovateliek storočia“ a „na čas“, ktoré naznačovalo, že Arendtová zmenila názor. Nahradil ich vecný kontrast: „Pred Sassenom hovoril ako presvedčený nacista, pred súdom ako muž, ktorý len plnil rozkazy.“
```

### 8.3 Metriky pred a po
Pilot kap. 20 (`redakcia-ch20-pred-po.md`):

```csv
;pred;verzia 1;verzia 2
slov;1 981;2 076 (+4,8 %);2 031 (+2,5 %)
priemerná veta;18,7;16,9;17,1
vety ≥ 40 slov;4;0;2 (zámerne ponechané pôvodné súvetia s dobrým rytmom)
vety začínajúce dátumom;3;2;2
otázky v hlavnom texte;0;2;1
podkapitoly končiace holým faktom;2;0;"1 (Boží hnev – obete; posudzovatelia odporučili ticho bez komentára)"
```

Stav pred redakciou, z ktorého vychádzalo poradie (plán; čísla z M1):

```csv
poradie;kap.;priem. veta;predl./dátum. začiatky;Delta k kap. 1–4;hlavný problém
1 (pilot);20 Mossad;18,7;17 %;1,31;dlhé súvetia (4 vety nad 40 slov), konce podkapitol holým faktom, nijaký úvahový kĺb
2;17 Ilegáli;18,7;24 %;1,26;dlhé súvetia (57, 49), 4 zo 6 podkapitol končia faktom
3;21 Špióni s perom;19,1;30 %;1,06;najdlhšie vety v knihe, životopisné reťaze „V roku…“
4;18 Za železnou oponou;17,9;32 %;1,00;najviac viet so začiatkom dátumom (21), 7 odsekov ako kronika
5;14 Atómoví špióni;17,3;24 %;1,09;dve veľmi dlhé vety (64, 53), konce faktom
6;16 Berlín;18,6;20 %;1,09;dlhé vety, konce podkapitol kuriozitou alebo číslami
7;19 Krtkovia;17,6;22 %;1,12;mierny odklon, len konce a začiatky viet
```

Výsledok redakcie Časti IV (plán, oddiel „Výsledok“). Tabuľka má desatinnú bodku, tak ako je v zdroji:

```csv
kap.;slov pred → po;priemerná veta pred → po;vety ≥ 40 slov pred → po;otázky pred → po
14;3041 → 2994;17.3 → 16.5;2 → 1;0 → 0
16;2386 → 2384;18.6 → 18.2;1 → 0;1 → 1
17;2764 → 2731;18.7 → 18.1;4 → 4;0 → 1
18;4008 → 3992;17.9 → 17.4;5 → 5;0 → 0
19;2996 → 2997;17.6 → 17.2;1 → 1;1 → 1
20;1981 → 2031;18.7 → 17.1;4 → 2;0 → 1
21;3222 → 3175;19.1 → 18.7;1 → 1;0 → 0
```

Delta, predložkové a dátumové začiatky ani konce podkapitol sa **po** redakcii znova nemerali. Pilot to vysvetľuje slovami „Delta funkčných slov sa nepoužíva ako cieľ, na úpravy viet je necitlivá“. Číslo, z ktorého to vyplynulo, zapísané nie je. M2 (2026-11-30) už meria kap. 14 a 16 – 21 po redakcii (Delta 1,02 / 1,04 / 1,16 / 0,93 / 1,01 / 1,19 / 1,02). Používa však inú normalizáciu (41 textov, 84 slov), takže podľa M2 samotného nie je absolútne porovnateľná s M1. Porovnávať sa dajú „poradie a pomery“.

### 8.4 Neskoršie redakcie (pre úplnosť)
- **Časť V (kap. 22 – 30), 2026-11-28, body B6/B7:** úvody bez šablóny, obmenené spätné odkazy, výpočty do tabuliek (`cast-5-prehlad.md`, r. 77). Metriky pred a po: nemerané.
- **Časť VI (kap. 31 – 40), 2026-11-30:** redakčné listy `wiki/kontroly/redakcia-6/kap-31.md … kap-40.md` a prehľad ťahov `redakcia-6/prehlad.md`. Metóda doslovne:

```markdown
## Ako sa rediguje
- Rediguje jeden človek, kapitolu po kapitole, nie paralelní agenti.
- Z textu kapitoly, nie z wiki; fakty sa overia osobitne po redakcii.
- Pred každou kapitolou znova úsek etalónu, ktorý sa k nej hodí: Kadéš (výhrada k prameňu s motívom), súd s Máriou v kap. 3 (súd v jednom odseku a zastavenie), kap. 7 (spor o prameň ako pointa); pri technike kap. 26, 36 a 40. Po zhustení kontextu znova.
- Kapitoly Časti VI sa ako vzor nečítajú.
- Pred úpravou pasáže krátka poznámka: čo si o tom rozprávač myslí a z akého prameňa s akým záujmom to vie.
- Na konci: čítanie Časti VI za sebou (len opakovania naprieč kapitolami + otázka „kde je v odseku rozprávač“), právna kontrola (jedna výhrada pre celú pasáž namiesto „podľa“ v každej vete, kde je to bezpečné), `drift.md`.
```

  Metriky po redakcii Časti VI: nemerané.

---

## 9. Tiky a nadkorekcia

### 9.1 Opakujúce sa obraty s počtami
Žiadny samostatný „počítač tikov“ sa nespúšťal. Počty pochádzajú z kontrol a meraní, tak ako sú zapísané. Kde stojí „asi“, je to zápis kontrolóra, nie meranie.

```csv
tik;kde;počet;prameň
encyklopedický vstup osoby („X sa narodil v roku…“);Časť II;osemkrát;wiki/styl/drift.md 6
neistota ako formulka („…sa nevie dodnes“, „historici sa dohadujú dodnes“);Časť II;asi desaťkrát;wiki/styl/drift.md 7
neistota ako formulka (pokračovanie);Časť III;4 citované príklady, „Tik sa preniesol z Časti II napriek zápisu“;wiki/styl/drift.md 7
neistota ako formulka;Časť VI;4 nálezy (JB-92, JB-163, JB-182, JB-183);wiki/kontroly/cast-6-prehlad.md
úderné vety;kap. 26;4 citované;wiki/styl/drift.md 5
úderné vety;Časť VI;3 nálezy (JA-33, JA-82, JA-139);wiki/kontroly/cast-6-prehlad.md
dátum vypísaný slovom na začiatku vety („Pätnásteho januára 1929…“);Časť III;asi 27-krát;wiki/styl/drift.md 10
most „O … bude nasledujúca kapitola“;kap. 9–13;„zakaždým“;wiki/styl/drift.md 11
morálka „Stalin neuveril“;kap. 10–13;päťkrát;wiki/styl/drift.md 12
tá istá morálka v texte, rámčeku a zhrnutí;kap. 3;štyrikrát;wiki/styl/drift.md 3, cast-1-prehlad.md
morálka „Moskva obetovala tajomstvá pre jedného agenta“;kap. 16;trikrát;wiki/kontroly/cast-4-citatel.md
spätný odkaz „o ktorom bola reč v … kapitole“;kap. 22–25;11-krát;wiki/kontroly/cast-5-prehlad.md B6 (JA-159)
odkazy na iné kapitoly;kap. 23, 24, 25, 27;2,4–4 na 1000 slov (A asi 0,5); v kap. 24 asi osem;styl-porovnanie-2026-11-27.md
Burkett v kap. 22;kap. 22;sedemkrát;wiki/kontroly/cast-5-prehlad.md B7
úvod „V tejto kapitole… / Táto kapitola je o…“;kap. 31–40;8 z 10 kapitol;wiki/kontroly/cast-6-prehlad.md B6
scéna s presným dátumom a dňom v týždni, koniec „nevedel/netušil, že…“;kap. 31–40;4 z 10 scén;styl-porovnanie-2026-11-30.md, -slovakistka.md
morálka beztrestnosti;Časť VI;v šiestich kapitolách;styl-porovnanie-2026-11-30.md
morálka „spravodajská informácia nie je dôkaz“;kap. 32;päťkrát;wiki/kontroly/cast-6-citatel.md
„podľa“;F (kap. 31–40, Epilóg);136-krát (5,6 na 1000; A 1,5);styl-porovnanie-2026-11-30-stylometria.md
„vraj“;A / F;13-krát / 4-krát;styl-porovnanie-2026-11-30-stylometria.md
„ukázalo sa“;F;10-krát (najčastejší neosobný tvar);styl-porovnanie-2026-11-30-stylometria.md
„dodnes“;A / F;4× / 5× pri dvojnásobnom rozsahu;styl-porovnanie-2026-11-30-slovakistka.md
```

### 9.2 Nadkorekcia (zaznamenané prípady)
- **Pilot kap. 20, verzia 1:** otázky v hlavnom texte 0 → 2 (cieľ plánu bol „aspoň jeden úvahový kĺb alebo otázka“). Posudky jednu otázku vypustili („prezrádzala pointu ešte pred udalosťou (drift 5)“) a vrátili začiatky viet situáciou a heslovú vetu „Bauer bol…“. Verzia 1 navyše vniesla jazykové chyby (zámená, nevyjadrený podmet, zhoda, opakované „storočia“, superlatív). Poučenie: „Metriky nie sú kvóty.“ (`redakcia-ch20-pred-po.md`)
- **Kap. 21:** otázka o Forsythovi zrušená, „Posudky ju označili za strojenú a menila váhu tvrdenia“. Vrátené „vraj“. (`redakcia-ch17-ch21-pred-po.md`)
- **Kap. 16 a 19:** štyri zmeny verzie 1 vrátené na pôvodné znenie, lebo rozdelením viet vznikli ozveny a opakovania („Moskva trikrát za sebou“, „vyhodili / prepustili“). (`redakcia-ch16-ch19-pred-po.md`)
- **Kap. 18:** vrátené súvetia, lebo samostatná veta „zosilňovala tvrdenie, ktoré wiki takto nedokladá“ a „Viedol ich…“ „osamote znelo, akoby viedol poháre“. (`redakcia-ch18-ch14-pred-po.md`)
- **Pravidlo o začiatkoch viet:** pre redakciu IV platila dohoda, že sa začiatky viet neprehadzujú. Autor 2026-11-27 zrušil jej zápis ako trvalé pravidlo: „ako trvalé pravidlo by mohol neskôr škodiť“. (`log.md` 2026-11-27, plán r. 44)
- **Doplnky k drift 5 a 7 (2026-11-30)**, aby sa neškrtalo plošne: „Krátke vety sa pri oprave neškrtajú plošne.“ a „Rozprávač, ktorý nikdy nepochybuje, je horší než ten, ktorý pochybuje formulkou.“ (`drift.md`)
- **Redakcia Časti VI, opatrenia proti novej šablóne:** „Rozdelenie ťahov naprieč kapitolami (aby nevznikla nová šablóna)“. Napríklad „Rečnícka otázka v hlavnom texte: nová len v 34 (úvod). Inde sa nepridáva, aby sa z nej nestal tik“; „„vraj“, „my“: nepridávajú sa mechanicky“. (`redakcia-6/prehlad.md`)
- **Nové opakovania, ktoré vniesla redakcia VI:** „odstránené nové opakovania „nahlas“ (32, 39) a „dodnes“ (31, 32)“ (`redakcia-6/prehlad.md`). Súvislé čítanie po redakcii našlo 7 drobných chýb, z toho tri opakovania (`log.md` 2026-11-30).
- **Zápis do drift.md:** „Vzorové „lepšie“ vety sa sem zámerne nepíšu, lebo by sa kopírovali a stali by sa z nich tiky.“ (`drift.md`; rozhodnutie z 2026-11-18, `rozhodnutia.md`, r. 43)

---

## 10. Postup s wiki: ingest, query, lint, log

**Porovnanie s písaním bez wiki neviem doložiť.** Celá kniha sa od prvého commitu písala s wiki (`rozhodnutia.md`, r. 48, 2026-11-17) a kontrolná podmienka bez wiki v projekte nie je. Autorove staršie knihy v `raw/vzory-ine-knihy/` slúžili len ako vzor hlasu. Ako vznikli, neviem doložiť.

Čo projekt zaznamenáva:

| operácia | ako sa robí | kde je zaznamenaná |
|---|---|---|
| **ingest** | „Rešerš: pramene do `raw/`, fakty do stránok osôb, prípadov, techniky a prameňov – nie do textu kapitoly.“ (`CLAUDE.md`, krok 3). Overenie citácií v tabuľkách `wiki/pramene/kapNN-citacie.md`. | riadky v `log.md` („rešerš: …, stránky [[pripady/…]]“); `raw/` (977 súborov), wiki stránky osôb (40), prípadov (76) atď. |
| **query** | Pred každou kapitolou: `index.md` → posledné záznamy `log.md` → `rozhodnutia.md` → stránka kapitoly a susedných kapitol (krok 1); pred písaním celé etalóny, `hlas.md`, `jazyk.md`, stránky pojmov a osôb (krok 4); „pri každom pojme a osobe overiť, či už nie sú vysvetlené inde“ (krok 5). | `CLAUDE.md`; v logu len nepriamo |
| **lint** | „Lint (kontrola wiki proti textu) len na pokyn autora.“ Urobil sa raz, 2026-11-20 (Časti I – III, pred kap. 14). | `wiki/kontroly/lint-2026-11-20.md`; `rozhodnutia.md`, r. 64 |
| **log** | jeden riadok na krok (krok 7), 346 riadkov | `wiki/log.md` |
| **rozhodnutia** | „Jedno rozhodnutie = jeden riadok: dátum – rozhodnutie – dôvod. Model ich nemení bez autora.“ | `wiki/rozhodnutia.md` |

Výsledok lintu 2026-11-20, doslovne:

```markdown
## Výsledok
- **Odkazy a index:** v poriadku – nijaký rozbitý odkaz, všetky stránky sú v indexe.
- **Duplicitné heslá v slovníku:** nijaké.
- **Wiki po starom oproti knihe (opravené):**
  - kap07-pramene a kap-07: „McCarthy 1950“ → správa Senátu 1950, McCarthy ju citoval 1952 (stránka si sama protirečila).
  - kap-13: „Mijagi maliar (bol novinár)“ – bolo naopak; opravené s odkazom na raw.
  - dielne-soe-mi9: Welrodov „okolo 14 000“ → za vojny asi 2 800.
  - kap09-pramene: prepojovacia doska 1928 → rozpor prameňov, v knihe 1930.
  - redl: „od ~1903 (?)“ → najneskôr od 1905 (ako v knihe), podľa niektorých autorov 1902.
  - Mária Stuartovná v indexe, osnove a na stránkach kap. 3 a osoby.
  - (Už pri kontrole Časti III: anthropoid – 7 parašutistov, Ata 21 rokov, „jediný atentát“; kap09-pramene – Richelson.)
- **Zastarané stavy (opravené):** stránky kap. 2 – 13 a index uvádzali „čaká na posúdenie“, hoci kapitoly prešli kontrolou a opravami. Teraz uvádzajú, po ktorej kontrole sú opravené; kap. 7 ako etalón, kap. 9 a 10 ako schválené autorom.
- **Stránky bez prepojenia (opravené):** 47 stránok osôb, prípadov a techniky nemalo odkaz zo stránky kapitoly. Stránky kapitol majú teraz riadok „Súvisiace stránky“ a stránky z Časti III odkaz späť na kapitolu.
- **Bez odkazu na prameň:** technika/odpocuvanie (doplnený odkaz na kap26-pramene); pojmy/* sú poznámky o tom, kde sa pojem vysvetľuje, fakty nenesú – v poriadku.
```

Zmeny postupu počas projektu, zaznamenané v rozhodnutiach a v logu:
- **2026-11-18:** `drift.md` sa číta až po koncepte, nie pred písaním (`rozhodnutia.md`, r. 43; `CLAUDE.md`, kroky 4 a 5).
- **2026-11-18:** pribudla siedma rola kontroly (schémy a mapy) (r. 40).
- **2026-11-19:** etalón podľa typu kapitoly, tretí typ (r. 53).
- **2026-11-28:** po dopísaní každej časti sa Claude zastaví a pripomenie kontrolu, pretože „Kontrola Časti V sa pre vynechanú pripomienku spustila až po kap. 31“ (r. 88). Je to jediný zaznamenaný prípad, keď postup zo schémy vypadol.
- **2026-11-30, redakcia VI:** „Rediguje jeden človek, kapitolu po kapitole, nie paralelní agenti. Z textu kapitoly, nie z wiki; … Kapitoly Časti VI sa ako vzor nečítajú.“ (`redakcia-6/prehlad.md`)
- **Nesúlad wiki s textom** v čase výťahu: `index.md` uvádza „9 príznakov driftu“ (skutočne 13) a pri osnove „38 kapitol“ (skutočne 40). Index sa po neskorších zmenách neaktualizoval a ďalší lint sa nerobil.

---

## Príloha A – doslovné štýlové súbory

### A.1 `wiki/styl/hlas.md`

```markdown
# Hlas knihy

Úryvky z etalónu (kap. 1, schválená 2026-11-17) s komentárom, čo v nich funguje. Nie sú to pravidlá; pred písaním sa aj tak číta celý etalón.

## Koniec úvodnej scény (Kadéš)
> Sedel na zlatom tróne, keď mu jeho hliadka priviedla dvoch zajatcov. Boli to chetitskí vyzvedači. Vojaci ich bili palicami tak dlho, kým nepovedali, kde je ich kráľ. Nebol v Halabe. Stál so všetkými vojskami, ktoré zhromaždil, hneď za mestom, „početnejšími ako piesok na brehu mora“. V tej chvíli už jeho vozy prechádzali cez rieku.

Scéna sa skončí v bode zlomu. Dlhé vety pomaly stavajú napätie, na konci prídu krátke a nič sa nevysvetľuje – vysvetlenie príde až v texte.

## Otázka a odpoveď z prameňa
> Prečo Ramesses beduínom uveril? Odpoveď je v tom istom zázname a je prekvapivo súčasná. Keď zajatí vyzvedači priznali, kde stojí chetitské vojsko, zvolal faraón svojich veliteľov a dal im vypočuť každé slovo. Potom im vyčítal, že mu jeho miestodržitelia a úradníci v pohraničí deň čo deň hlásili, že chetitský kráľ je v Halabe a že pred faraónom utiekol. Beduíni teda nepovedali nič nové. Zopakovali presne to, čo mu tvrdili jeho vlastní ľudia, a tak lož zapadla do pripraveného miesta ako kľúč do zámky. Dezinformácia, ktorá by protirečila všetkému, čo kráľ vedel, by ho možno zarazila. Táto ho len utvrdila v tom, čomu už veril, a k tomu mu ponúkla príležitosť, o akú každý mladý vojvodca stojí: zmocniť sa mesta skôr, než nepriateľ stihne prísť.

Kapitola si položí otázku, ktorú má čitateľ, odpovie z prameňa (faraónov vlastný záznam) a odpoveď domyslí psychologicky. Myšlienka dostane priestor a odsek nekončí poučkou, ale konkrétnou ľudskou túžbou.

## Odsek o význame + most k pojmu
> Pri Kadéši sa po prvý raz objavuje takmer všetko, čo bude túto knihu sprevádzať: vyzvedač, ktorý predstiera, že je niekým iným, správa podstrčená nepriateľovi, výsluch, pri ktorom zajatca prinútia hovoriť, a napokon vládca, ktorý svoje zlyhanie zakryje oslavou. Chýba len slovo, ktorým by sa to všetko dalo pomenovať.

Príbeh sa zhrnie do motívov celej knihy, bez zoznamu – vymenovanie plynie vo vete. Posledná veta prirodzene otvorí rámček s pojmom.

## Starý príbeh, súčasná optika
> Na tom príbehu je pozoruhodné, že všetci dvanásti videli to isté. Nikto si nevymýšľal, hrozno bolo skutočné a hradby tiež. Rozdiel nebol v tom, čo zistili, ale v tom, čo z toho vyvodili. Vyzvedači tu prekročili hranicu, ktorú si moderné tajné služby veľmi strážia: od hlásenia faktov prešli k radám, čo robiť, a strach desiatich sa preniesol na celý národ. Strapec hrozna na žrdi, ktorý nesú dvaja muži, si pritom vybralo za znak izraelské ministerstvo cestovného ruchu. Zo symbolu prvej spravodajskej výpravy sa tak stal symbol krajiny, kam stojí za to ísť.

Biblický príbeh sa číta ako spravodajský problém (fakty × vyhodnotenie), ale bez prednášky. Odsek uzavrie jemná irónia z dneška.

## Konkrétny detail z prameňa a pointa
> Niektoré z týchto rolí sú vymyslené s takou rafinovanosťou, že by sa nimi nemusel hanbiť ani dnešný scenárista. Falošný askéta sa podľa Arthašástry usadí na okraji mesta so zástupom oholených či zarastených učeníkov a predstiera, že sa živí len hrsťou trávy raz za mesiac, hoci tajne jedáva, čo má rád. Vyzvedači prezlečení za obchodníkov ho uctievajú ako svätca a jeho učeníci rozhlasujú, že má nadprirodzené schopnosti. Keď k nemu prídu ľudia vypočuť si svoju budúcnosť, veští im z dlane, no v skutočnosti hovorí to, čo mu vopred posunkami prezradili učeníci, ktorí si o návštevníkoch všetko zistili. Predpovie im malé zisky, požiar, zlodejov, odmenu od kráľa alebo zmenu na ministerstve, a keďže kráľ potom naozaj koná tak, aby sa veštba splnila, sláva veštca rastie a ľudia mu prezrádzajú čoraz viac. Veštiareň sa tak stáva najlepšou kanceláriou tajnej služby v celom meste.

Namiesto opisu „systému vyzvedačov“ jeden živý obraz priamo z Arthašástry, rozpovedaný krok za krokom. Pointa je v poslednej vete, krátka a vecná.

## Metafora, ktorá nesie myšlienku ďalej
> Rovnako súčasne znie, ako Sun-c' hovorí o dôvere a tajnosti. S nikým v celom vojsku nemá mať vojvodca dôvernejší vzťah ako s vyzvedačmi, nikoho nemá štedrejšie odmeňovať a nikde nemá byť väčšie mlčanie. Kto však vyzradí tajnú správu skôr, než nastane čas, má zomrieť on aj ten, komu ju povedal. Vyzvedač je teda najbližší a zároveň najpodozrivejší človek. Vojvodca ho potrebuje, pretože vidí škárou do nepriateľovho tábora, a bojí sa ho z toho istého dôvodu: škára je priechodná oboma smermi. Tento rozpor sa nevyrieši nikdy. Budú v ňom žiť všetci velitelia, ministri a náčelníci tajných služieb, o ktorých bude v tejto knihe reč.

Obraz „škáry“ zavedený o pár odsekov skôr sa vráti a nesie hlavnú myšlienku. Odsek doznie výhľadom na celú knihu.

## Zrkadlenie príbehov v kapitole
> Teutoburský les je zrkadlovým obrazom Kadéša. Ramesses uveril nepravde, pretože potvrdzovala to, čo chcel počuť. Varus neuveril pravde, pretože jej uveriť nechcel: Arminius bol jeho priateľ, rímsky jazdec a človek, ktorého si sám vybral, a priznať si, že ho zradí, by znamenalo priznať si vlastný omyl. Ani jednému z nich nechýbali správy. Chýbala im ochota pochybovať o sebe.

Dva príbehy vzdialené storočiami sa postavia proti sebe. Záver je jedna jednoduchá veta, žiadne zhrnutie navyše.

## Most do ďalšej kapitoly
> Zostáva ešte jedna vec, ktorú starovekí riešili rovnako naliehavo. Správa, ktorú vyzvedač zistí, má cenu len vtedy, ak sa dostane domov. Musí prejsť cez hranice, cez stráže a cez ruky poslov, z ktorých každý ju môže prečítať, predať alebo stratiť. Kautilja spomína tajné písmo len jedným slovom. V nasledujúcej kapitole sa pozrieme, ako ľudia prišli na to, že správu sa dá ukryť alebo zašifrovať, a ako iní ľudia prišli na to, ako ju prečítať aj tak.

Most vychádza z problému, ktorý kapitola nechala otvorený (správa musí docestovať), a pripomenie háčik z textu (gúdhalekhja). Nie je to formulka, ale otázka.

## Rámček so záverom
> V desiatom speve Homérovej Iliady sa Trójan Dolón v noci vyberie zahalený vlčou kožušinou do gréckeho tábora vyzvedieť, či Gréci chystajú útek. Cestou ho však chytia Odyseus a Diomédes, ktorí sa vybrali na rovnakú výpravu opačným smerom. Vystrašený Dolón im výmenou za život prezradí všetko, aj to, že v tábore Trójanov práve spí tráčsky kráľ Rhésos s nádhernými koňmi. Diomédes ho napriek tomu zabije, Gréci prepadnú spiaceho kráľa a odvedú jeho kone. Je to prvý literárny výsluch a zároveň prvé varovanie, že vyzvedač, ktorý všetko vyzradil, už nemá čím zaplatiť.

Zaujímavosť nie je len kuriozita – posledná veta z nej vyvodí skúsenosť, ktorá sa v knihe vráti.
```

### A.2 `wiki/styl/jazyk.md`

```markdown
# Jazykové konvencie

Len konvencie, ktoré určil autor (potvrdené 2026-11-17).

- „napadlo mi“, nie „napadlo ma“.
- „nijaký“ v zápore (nijaký falzifikát), nie „žiadny“ tam, kde ide o zápor.
- Nie „u“ v zmysle „pri“ (pri potoku, nie u potoka).
- Nie „potom, čo“ (→ keď, po tom, ako).
- Kontrolovať bohemizmy.
- Ženské priezviská sa prechyľujú (Mary Anningová, Elsie Wrightová).
- Rozpätie rokov a životné dáta s pomlčkou a medzerami: (1896 – 1993).
- Medzi číslom a jednotkou či skratkou nezalomiteľná medzera (`CC~BY-SA~4.0`, `obrázok~@fig:...`, `pred~n.~l.`).
- Jednopísmenové predložky a spojky nesmú ostať na konci riadka (automaticky `predlozky-sk` v styl.typ; pri ručných zlomoch skontrolovať).

## Krycie názvy (schválené 2026-11-17)
- Operácie a projekty: slovo „operácia“ či „projekt“ malým písmom, krycí názov s veľkým začiatočným písmenom, bez úvodzoviek, v pôvodnom znení: operácia Mincemeat, operácia Anthropoid, projekt Azorian, program MKUltra. Samotný názov sa môže skloňovať, ak to znie prirodzene (po Mincemeate).
- Krycie mená ľudí (agentov, zdrojov, spolupracovníkov ŠtB) v úvodzovkách: agent „Garbo“, „Sonia“, spolupracovník „Jano“. Skloňujú sa normálne (s „Garbom“).
- Prístroje, šifrovacie stroje, lietadlá a satelity bez úvodzoviek: Enigma, U-2, Corona.
- Služby skratkou, pri prvom výskyte v knihe aj s vysvetlením: KGB (Výbor štátnej bezpečnosti), ŠtB, MI6.

## Z kontroly Časti I (autor schválil 2026-11-18)
Opakujúce sa chyby, na ktoré si dať pozor. Nie sú to štýlové pravidlá, len gramatika.
- Príklonky (sa, si, mu, ich, by) hneď za spojkou: „že ich kráľ chce“, „pretože mu stačil“, „tak, že by ani“.
- Nie „dá sa“ + akuzatív („krajinu sa dá dobyť“) → „krajinu možno dobyť“; zhoda „dajú sa obe cesty“.
- Zhoda s číslovkou: „pracuje všetkých päť“, „piati z nich“ (muži), „Perzské oči“.
- Súlad času, vidu a spôsobu v jednom súvetí („ak by…, mohol by“; „vynecháva… necháva“).
- Bohemizmy väzieb: stačiť na (nie k), cesta k pokladu (nie návod k), v tých časoch (nie v tej dobe), neobstojí (nie nedrží), venovať záber (nie odbaviť), vynikať (nie mať výsadu).
- Názvy kníh a filmov v texte kurzívou (_Deň šakala_, _Zlatý chrobák_), cudzie výrazy tiež (_cabinet noir_).
- Čiarka pred „a“, za ktorým nasleduje vložená vedľajšia veta: „…ministrom vojny, a keď Amerika…“; nie pred „a“ medzi rovnocennými vedľajšími vetami.
- „akoby“ v prirovnaní spolu.
- Arabské mená bez znakov vedeckej transliterácie (Ishák, nie Isḥák); Sparťan, kuriér.
- „takzvaný“ nespájať s úvodzovkami.

## Z kontroly Časti II (autor schválil 2026-11-19)
- Krycie meno v podobe celého mena je tiež v úvodzovkách: „Samuel Culper“, „John Bolton“. Falošné meno na doklade či obálke (John Anderson, Nikon Nizetas) bez úvodzoviek. Prezývky v úvodzovkách („Plch“, „Blinker“).
- Príčinné „kvôli“ → „pre“ (pre zákazku ho zmeškal, pre Redla); účelové „kvôli“ ostáva (kvôli kariére, kvôli tajomstvám).
- Vlastné názvy zákonodarných zborov veľkým písmenom: Ríšska rada, Ríšsky snem, Duma.
- Mená s nevyslovovaným koncovým -e ho pri skloňovaní zachovávajú: Halea, Burgoynea, Georgea Fitzmauricea, Mauricea Jolyho.
- Ruské mená v slovenskej transkripcii: Račkovskij, Pleve (nie Rachkovskij, Plehve).
- Opakujúce sa chyby:
  - kondicionál aj v hlavnej vete súvetia s „keby / aj keby“ („keby…, Briti by mohli“);
  - zmena podmetu v druhej časti súvetia bez nového podmetu („Zvláštny vlak odviezol Lincolna do Philadelphie a tam Lincoln nastúpil“);
  - viacnásobný podmet chce prísudok v pluráli aj vtedy, keď prísudok stojí pred ním („identifikovali predavač aj kováč“);
  - vokalizácia predložiek: vo štvrtej, vo FBI;
  - „O tom, prečo…, sa historici sporia“ – s predložkovou väzbou;
  - termíny zavedené v Časti I sa držia: čierna komora (nie čierny kabinet), prešmyk, _poste restante_;
  - skratky služieb pri prvom výskyte v knihe vysvetliť (CIA – kap. 5, KGB – kap. 6, FBI – kap. 7, GCHQ – kap. 8).

## Z kontroly Časti III (autor schválil 2026-11-20)
- Mária Stuartovná (Stuartovnej, Stuartovnú); radista s krátkym a (radisti, radistka); Pearl Harbor sa neskloňuje (v Pearl Harbor, po Pearl Harbor).
- Krycie mená a prezývky v úvodzovkách aj v nadpisoch a v zhrnutí: == „Garbo“, „Traja králi“.
- „preto, že“, nie „preto, lebo“.
- Príklonka hneď za „že“: „že sa nemecký útok začne“, nie „že nemecký útok sa začne“.
- Vokalizácia pred skratkou podľa vysloveného písmena: zo SS, vo FBI; pred samohláskou bez vokalizácie: z Ultry.
- Abwehr je mužského rodu (preň, mal).
- Pozor na vety, kde činiteľom je vec namiesto človeka („telo nemuselo zomrieť“, „jazyk nebol zrozumiteľný jazykom“, „stroj vedeli čítať“).

## Z kontroly Časti IV (autor schválil 2026-11-26)
- Desaťročia číslom: v 30. rokoch, začiatkom 80. rokov (nie „v tridsiatych rokoch“); zjednotené v celej knihe.
- Neoficiálne názvy štátov malým písmenom: východné Nemecko, západné Nemecko (oficiálne NDR, SRN); vlastné meno Berlínsky múr veľkým, samotné „múr“ malým.
- Sovietske NKVD, NKGB, MGB, KGB: „sovietska tajná služba“ (nie „tajná polícia“); prehľad služieb je v pojme „sovietske tajné služby“ v kap. 14.
- Falošné meno na doklade aj totožnosť ilegála bez úvodzoviek (Gordon Lonsdale, Emil Goldfus, Rudolf Ivanovič Abel); krycie meno v úvodzovkách s originálom a prekladom („Hero“, čiže Hrdina).
- Operácie s ustáleným prekladom (Boží hnev) pri prvom výskyte aj s pôvodným, prípadne anglickým názvom.
- „legenda“ v odbornom význame (vymyslený životopis) pri prvom výskyte vysvetliť.
- Mená s nevyslovovaným -e aj pri Greeneovi a francúzskych klasikoch (Greenea, Racinea).
- Hraničný priechod (nie prechod), bezdotykový zapaľovač, „Foto: Autor“ s dvojbodkou v celej knihe.
```

### A.3 `wiki/styl/drift.md`

```markdown
# Drift

Kontrolný zoznam na hotový koncept kapitoly. **Nečíta sa pred písaním**, ale až po ňom, aby nenavádzal na tie isté obraty (rozhodnutie autora 2026-11-18).

Každý zápis má len príznak: chybný úryvok z tejto knihy, čo sa v ňom pokazilo a kde v etalóne to funguje. Vzorové „lepšie“ vety sa sem zámerne nepíšu, lebo by sa kopírovali a stali by sa z nich tiky. Opravené znenie je v kapitole samej.

Zapisuje sa len to, čo mení kvalitu textu. Drobnosti (opakované slovo, formulka v nadpise) zachytí kontrola opakovaní.

## 1. Kronika namiesto príbehu
Úryvok (kap. 2, pôvodná podkapitola „Prvé šifry“): „Okolo roku 1900 pred n. l. dal vytesať jeden vznešený Egypťan… O niekoľko storočí neskôr, okolo roku 1500 pred n. l., zapísal remeselník… Biblia ukrýva šifru… Aj v Indii… Kámasútra…“
Čo sa pokazilo: položky stoja vedľa seba len preto, že sú staré; nič ich nespája, žiadna nie je rozpovedaná do pointy a nič nedoznie.
Pozor: viac prípadov nie je chyba. Často je užitočné rozvinúť dva či tri prípady, ktoré spája jedna myšlienka, a ďalšie dať do tabuľky, časovej osi alebo rámčeka. Chybou je len zoznam bez spojiva a bez pointy.
Kde to funguje: kap. 1 – Kadéš a Teutoburský les, dva prípady spojené jednou myšlienkou („zrkadlový obraz“); tabuľka Sun-c'ových vyzvedačov namiesto vymenovania v texte.

## 2. Podkapitola končí holým faktom
Úryvok (kap. 4, pôvodný koniec časti o Willesovi): „…je pochovaný vo Westminsterskom opátstve, kde leží aj Mária Stuartovna. Podľa historikov sa lúštenie v jeho rodine dedilo ešte celé desaťročia.“
Čo sa pokazilo: posledná veta je len ďalší údaj; nevedie ďalej ani nič neuzatvára.
Kde to funguje: kap. 1, koniec časti o Ríme („Tajná polícia sa dá zrušiť…“) a koniec odseku o falošnom askétovi.

## 3. Tá istá morálka v texte, rámčeku aj zhrnutí
Úryvok (kap. 3, pôvodný koniec): hranica medzi odhalením a provokáciou zaznela v rámčeku stav spisu, v texte, v otázke Na zamyslenie aj v zhrnutí.
Čo sa pokazilo: čitateľ počuje štyrikrát to isté a rámček Na zamyslenie sa pýta na otázku, na ktorú text už odpovedal.
Ďalší úryvok (kap. 8, pôvodné znenie): Mata Hari ako „obetný baránok“ v texte („prišla vláde vhod“), v mýte („potrebovala vinníka“), vo filmovom rámčeku („jedna z nich obetovala“) aj v zhrnutí. Patrí sem aj karta agenta, ktorá zopakuje odsek tesne pred ňou (kap. 5, Arnold) alebo prezradí odhalenie skôr ako text (kap. 6, Azef).
Kde to funguje: kap. 1 – myšlienka o Ramessovi a Varovi zaznie raz, naplno v texte („Teutoburský les je zrkadlovým obrazom Kadéša“); Na zamyslenie sa pýta na niečo iné (skúšky vernosti).

## 4. Text zopakuje úvodnú scénu
Úryvok (kap. 4, pôvodná podkapitola o Viedni): scéna opíše siedmu hodinu ráno, pečate a odpisovačov a o dve strany ďalej text: „Pošta… prichádzala do kancelárie o siedmej ráno… Jedni roztápali pečate, iní odpisovali…“
Čo sa pokazilo: výklad prerozpráva to, čo čitateľ práve zažil v scéne, namiesto toho, aby pridal, čo scéna nepovedala.
Ďalší úryvok (kap. 7, pôvodné znenie): „Keď si prišiel po druhú, už ho čakali. Detektívi sedeli pri prepážke celé týždne…“ – prerozprávanie scény na pošte.
Kde to funguje: kap. 1, odsek hneď po scéne („Ramesses bitku prežil, no len o vlások…“).

## 5. Úderná veta odtrhnutá od rozprávania
Úryvok (kap. 26, pôvodné znenie): „Prvé podozrenie neprišlo od Američanov.“ / „Na pohľad nebolo čo obdivovať.“ / „Pomôže obyčajná fľaša.“ / „Nápoveď prišla od spojenca.“
Čo sa pokazilo: krátka efektná veta na začiatku odseku znie ako upútavka; predbieha fakt, ktorý príde hneď potom, a vytrhne čitateľa z plynulého rozprávania (pripomienka autora 2026-11-18).
Ďalšie úryvky (Časť II, pôvodné znenie): „Prvým bola zrada. Druhým bol súd.“ / „Tak sa začala jeho kariéra.“ / „Stačilo ich zachytiť a prečítať.“ / „Hall medzitým vymyslel krytie.“
Kde to funguje: kap. 1 – odseky sa začínajú faktom alebo otázkou, ktorú si kladie aj čitateľ („Prečo Ramesses beduínom uveril?“), a prirovnanie je súčasťou vety, nie samostatné heslo.
Čo nie je chyba (doplnené 2026-11-30): krátka veta uprostred odseku, na ktorej sa myšlienka láme a ktorú nasledujúce vety hneď rozvíjajú („Skutočnosť bola skromnejšia.“, „Lenže zhoda ešte nie je overenie.“, obe kap. 1). Skúška: ak sa veta vynechá a odsek stratí zlom, je to kĺb, nie upútavka. Krátke vety sa pri oprave neškrtajú plošne.

## 6. Osoba nastúpi encyklopedickým heslom
Úryvok (Časť II, pôvodné znenie, osemkrát): „Jevno Azef sa narodil v roku 1869 v chudobnej rodine krajčíra…“ / „Margaretha Geertruida Zelleová sa narodila v roku 1876 v holandskom Leeuwardene.“
Čo sa pokazilo: postava vstúpi dátumom a miestom narodenia ako heslo v slovníku; čitateľ ešte nevie, prečo by ho mala zaujímať, a text na chvíľu prestane rozprávať.
Kde to funguje: kap. 1 – Arminius vstúpi ako Varov dôverník, Sun-c' cez anekdotu s cvičením žien; životopis sa dopovie, keď už má čitateľ dôvod ho počúvať.

## 7. Neistota ako formulka
Úryvok (Časť II, pôvodné znenie, asi desaťkrát): „Komu bol naozaj verný, sa nevie dodnes.“ / „Prečo to urobil, sa historici dohadujú dodnes. Isté je len to, že…“ / „Ako veľmi Redlova zrada uškodila, je dodnes sporné.“
Čo sa pokazilo: pochybnosť sa vyslovuje stále tým istým tvarom vety, takže ju čitateľ začne počuť ako tik a súhrnne to pôsobí, že „nič nevieme“.
Ďalšie úryvky (Časť III, pôvodné znenie): „Ako veľmi Ultra pomohla vyhrať vojnu, sa odhaduje ťažko.“ / „Koľko presne Mincemeat zmenil, nevie nikto.“ / „Prečo zradzoval, nie je jasné.“ / „Ktoré hlásenie Stalina presvedčilo, sa už asi nedozvieme.“ Tik sa preniesol z Časti II napriek zápisu.
Kde to funguje: kap. 1 – pochybnosť zaznie raz, s menom a dôvodom („celý príbeh poznáme len z egyptskej strany“, Kenyonová pri Jerichu), a text ide ďalej.
Čo nie je chyba (doplnené 2026-11-30): poctivé „nevieme“, „vraj“ alebo „zrejme“. Chybou je len stále rovnaký tvar vety. Pochybnosť sa pri oprave nevyškrtáva, ale povie sa, prečo nevieme (kto mlčí, kto mal dôvod klamať) a čo z toho plynie. Rozprávač, ktorý nikdy nepochybuje, je horší než ten, ktorý pochybuje formulkou.

## 8. Výklad v číslovanej osnove
Úryvok (kap. 6, pôvodné znenie): „Najstaršou metódou Ochrany bola perlustrácia… Druhou metódou boli informátori… Treťou metódou, najtemnejšou, boli provokatéri.“
Čo sa pokazilo: kapitola sa zmení na učebnicový zoznam; odseky sa začínajú poradovým číslom namiesto príbehu a mená, ktoré nesú, sa čitateľovi zlejú.
Kde to funguje: kap. 1 – systém nesie jeden živý obraz (falošný askéta v Arthašástre) a zatriedenie patrí do tabuľky (Sun-c'ovi vyzvedači); v kap. 6 teraz tabuľka „Ľudia Ochrany“.

## 9. Rámčeky za mostom
Úryvok (kap. 5 a 7, pôvodný koniec): za vetou „…bude nasledujúca kapitola“ ešte rámček Kniha či Film, Na cestách, Na zamyslenie a zhrnutie.
Čo sa pokazilo: most do ďalšej kapitoly zapadne pod štyri rámčeky a stratí silu poslednej vety.
Kde to funguje: kap. 1 – za mostom nasleduje len Na zamyslenie a zhrnutie; rámčeky o knihách a filmoch patria k miestu v texte, ku ktorému sa viažu.

## 10. Dátum ako začiatok vety
Úryvok (Časť III, pôvodné znenie, asi 27-krát): „Pätnásteho januára 1929 sa v Poznani… / Pätnásteho decembra 1938 však Nemci… / Prvého septembra 1939 prekročili… / Dvadsiateho októbra 1939 sa vrátili…“
Čo sa pokazilo: odsek vstúpi kalendárom, nie situáciou; dni sa radia za sebou ako v denníku a text znie ako kronika, aj keď medzi nimi je príbeh.
Kde to funguje: kap. 7 – dátum žije vnútri situácie („V máji 1913 sedeli na viedenskej pošte… dvaja detektívi“); v kap. 1 a 7 sa ani jedna veta nezačína dátumom vypísaným slovom.

## 11. Most ako formulka a jeho ozvena v ďalšej kapitole
Úryvok (kap. 9 – 13, pôvodné znenie): zakaždým „O … bude nasledujúca kapitola“; úvod kap. 11 zopakoval most kap. 10 takmer doslova („Do okupovanej Európy … museli ísť aj skutoční ľudia“).
Čo sa pokazilo: most sa zmení na šablónu a ďalšia kapitola ho ešte raz prerozpráva, takže čitateľ počuje tú istú vetu dvakrát za sebou.
Kde to funguje: kap. 7 – most vyrastie z vojny, ktorá prichádza, a kap. 8 nadväzuje bez rekapitulácie; v kap. 1 most stojí na otvorenom probléme.

## 12. Tá istá morálka naprieč kapitolami
Úryvok (kap. 10 – 13, pôvodné znenie): „Klam, ktorý mu potvrdzuje to, čo si už myslí…“ / „čo poznáme už zo staroveku: ľudia v Londýne chceli veriť“ / „Moravec sa musel naučiť, ktorým veriť“ / „Správa má cenu, len keď … jej uverí“ a päťkrát „Stalin neuveril“.
Čo sa pokazilo: štyri kapitoly za sebou sa končia tou istou poučkou; z myšlienky celej knihy sa stane refrén a príbehy, ktoré nesú inú myšlienku (navajský kód, Bernhard), sa do nej násilne vtesnajú.
Kde to funguje: kap. 1 vyslovuje myšlienku raz a naplno („Teutoburský les je zrkadlovým obrazom Kadéša“); kap. 7 ju neopakuje a nechá Redlov prípad niesť vlastné poučenie.

## 13. Úvod prezradí odpoveď na rámček Čo by ste usúdili
Úryvok (Časť III, pôvodné znenie): kap. 13 „ako jedna falošná správa o vode rozhodla…“ pred rámčekom „Ako by ste Japoncov prinútili…?“; kap. 10 „Nemci presunuli vojská tam, kde ich spojenci chceli mať“ pred „Uveríte?“.
Čo sa pokazilo: rámček sa pýta na niečo, čo čitateľ už vie, a jediná chvíľa, keď má kapitolu sám domyslieť, stratí napätie.
Kde to funguje: kap. 7 – rámček o atašé v Petrohrade kladie otázku, na ktorú čitateľ odpoveď nepozná, a text ju hneď nato rozuzlí.
```
