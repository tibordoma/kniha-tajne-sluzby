# Log

## [2026-11-17] založenie | Kostra projektu
- Prevzatá šablóna z Prehistórie (styl.typ, sk-lokalizacia.typ, citačný štýl), bookly zvýšené na 5.3.0.
- Zistené: bookly 5.3.0 nepozná slovenčinu a pri `lang: "sk"` prepne text na angličtinu → slová sa delili po anglicky (týka sa aj Prehistórie). Opravené riadkom `#set text(lang: "sk")` v main.typ.
- V rámčekoch sa prvý odsek za nadpisom už neodsadzuje (v Prehistórii bol odsadený).
- Paleta: tri návrhy (A pečiatka, B atrament, C grafit a jantár); v main.typ je zatiaľ A. Čaká sa na autorove palety iných kníh.
- Dočasná kapitola `typst/kapitoly/ukazka.typ` s ukážkou všetkých rámčekov.
- Otvorené: rozsah, osnova, názov, paleta, etalón, nové prvky sadzby (časová os, karta prístroja).

## [2026-11-17] diskusia | Palety, rámček, osnova 2
- Autor poslal palety iných kníh → [[styl/palety-inych-knih]]. Porovnanie ΔE: grafit (C) ≈ Vesmír (4), karmín (A) blízko Senzorov (13), petrolejová (B) blízko Vesmíru (13) → vyradené. Nové návrhy: A signálna červená #A51F24 (ΔE 27 od Senzorov), D olivová #4B5320 (25 od Prehistórie), E hrdzavá #8C3B12 (26 od Dejepisu). V main.typ je A.
- Pridaný rámček `kniha-box` („Kniha a skutočnosť“, atramentová modrá #2C3E73, piktogram knihy).
- jazyk.md potvrdený autorom a doplnený o pravidlá z pamäte; rozhodnutia.md doplnené (obrázky, plány, etalón).
- Vzorové kapitoly z Dejepisu (1–4) a Záhad (1) uložené do raw/vzory-ine-knihy/.
- Osnova 2: 37 kapitol (nové: Redl, Pinkerton, Bernhard, ženy v teréne, čs. odboj, Sorge, ilegáli, Stasi, Mossad, spisovatelia-špióni, verbovanie, sledovanie, číselné stanice, masky, Watergate, SOSUS, zvieratá, bin Ládin, Čína).
- Otvorené: výber palety, rozsah osnovy, názov.

## [2026-11-17] rozhodnutia | Paleta, názov, prvky zo Záhad, mapy
- Autor vybral paletu A (signálna červená) a názov „Prísne tajné – Dejiny špionáže, jej remesla a vynálezov“; chce kapitolu o Slovensku po roku 1989 (osnova 3, 38 kapitol).
- styl.typ prepracovaný podľa Záhad: zoznamy-strany, zahlavie-stran (hydra 0.6.3), rozšírené predlozky-sk, video, karty (spis operácie, agent, prístroj, osobnosť), stav spisu, začiernený text, nová časová os (obdobia dejín spravodajstva), verzia osobná/web. Geologická časová os, karta tvora a synchronoptická tabuľka odstránené.
- Mapy: nastroje/mapy.py + ukážka U-2 (1. 5. 1960), podklad Natural Earth v raw/mapy/. Trasu U-2 overiť pri písaní kapitoly.
- Vzory hlasu doplnené o Prehistóriu.
- Otvorené: rozsah osnovy, návrhy „Vyskúšajte si“ s riešeniami v prílohe, slovník žargónu, QR kódy pri videách, konvencia pre krycie názvy.

## [2026-11-17] rozhodnutia | Rozsah, plány miest, QR, krycie názvy
- Rozsah 38 kapitol schválený; jedna verzia knihy (prepínač osobná/web odstránený); časovú os, stav spisu a karty nenadužívať.
- Plány miest z OpenStreetMap: Overpass je z prostredia nedostupný, extrakty BBBike fungujú. Nový nastroje/osm_vyrez.py a PlanMesta v nastroje/mapy.py; ukážka centrum Moskvy (Spaso House, veľvyslanectvo USA, Kremeľ, Lubianka) – polohy budov z OSM.
- QR kód pri #video (balík tiaoma 0.4.0).
- Konvencia krycích názvov zapísaná do jazyk.md.
- Otvorené: „Vyskúšajte si“ s riešeniami v prílohe, slovník žargónu (autor sa nevyjadril); plán prvej kapitoly.

## [2026-11-17] prvky + plán | Vyskúšajte si, Slovník špióna, plán kap. 1
- styl.typ: #vyskusajte-si (číslovanie v kapitole, riešenia v prílohe s odkazmi oboma smermi), #pojem-box s parametrom slovnik, #do-slovnika, #slovnik-spiona (slovenská abeceda: č, ch, š, ž samostatne), #riesenia-uloh. main.typ: prílohy Slovník špióna a Riešenia úloh.
- Pomery AI ilustrácií: kapitoly 16 : 9, obálka 1 : 1.
- Plán kap. 1 poslaný autorovi → [[kapitoly/kap-01-najstarsie-remeslo]].

## [2026-11-17] kapitola | Kap. 1 napísaná
- Autor poslal 3 AI ilustrácie + obálku a napísal „pokračuj“ → plán kap. 1 schválený. Kadéš-AI má chyby (voz, plášť, prilby) – navrhnutý opravený prompt.
- Rešerš: agenti zlyhali na Gutenbergu/Wikisource; texty stiahnuté curlom z archive.org (Breasted, Giles, Shamasastry), LacusCurtius (Frontinus, Velleius, Tacitus, HA), Latin Library, Perseus (Xenofón). Bitý centurión Statorius je u Frontina, nie u Livia.
- Wikimedia: nastroje/wikimedia.py (s čakaním pri 429); 4 obrázky s licenciou v raw/licencie/.
- typst: ch01.typ, nová Časť I, obálka na titulnej strane, ukážková kapitola vyradená z main.typ (súbor ostal). Mapy: adjustable datalim (bez prázdnych pásov).
- Otvorené: verdikt autora ku kap. 1, etalón, prípadné pregenerovanie Kadéša.

## [2026-11-17] predhovor | Predhovor, nový Kadéš, obrázky ≤ 1000 px
- Nový Kadéš-AI od autora prijatý (zostali ~10 špíc namiesto 6 – drobnosť).
- nastroje/wikimedia.py zmenšuje stiahnuté obrázky na ≤ 1000 px (Commons posielal 1280 px); 01-02 a 01-05 zmenšené.
- Predhovor (~1 000 slov, podľa najkratšieho – Dejepis): úvod cez romány, stavba šiestich častí, ako čítať (ukážka scény: Lodge v OSN 1960, 3 rámčeky), „Ako sa píše o tajomstvách“ (pramene, žijúce osoby, začiernenie), prepis a krycie názvy, ako kniha vznikla. Oba poslané súbory predhovoru boli totožné (Dejepis).

## [2026-11-17] etalón + plán | Kap. 1 schválená, plán kap. 2
- Autor: kap. 1 bez pripomienok → etalón (CLAUDE.md, rozhodnutia.md); hlas.md – 9 úryvkov s komentárom. Obrázky 1280 px z Commons sa nezmenšujú (wikimedia.py upravený). Veľké kontroly po celých častiach.
- Plán kap. 2 poslaný → [[kapitoly/kap-02-tajne-pismo]].

## [2026-11-17] kapitola | Kap. 2 napísaná
- Autor poslal 3 AI ilustrácie a „pokračuj“ → plán kap. 2 schválený. Gorgó-AI má v okne aténsku Akropolu s Parthenónom → navrhnutý nový prompt.
- Rešerš: Perseus (Herodotos), LacusCurtius (Suetonius, Plutarchos, Polybios), archive.org (Aineias Taktikos, Loeb 1923), Wikipédia. Frekvencia písmen v slovenčine vypočítaná z ~500 000 písmen (autorove texty + 2 články sk.wikipedia; API Wikipédie obmedzovalo dopyty).
- typst: ch02.typ (~6 000 slov), schémy Caesarov posun a Polybiov štvorec v Typste, graf v nastroje/graf_ch02_frekvencia.py, 2 úlohy Vyskúšajte si, 2 kniha-box. 4 obrázky z Commons, licencie v raw/licencie/.

## [2026-11-17] úprava + plán | Názov kap. 1, Gorgó, plán kap. 3
- Kap. 1 premenovaná na „Kráľove oči a uši: vyzvedači staroveku“ (autor: „Najstaršie remeslo“ pripomína kurtizány); podkap. 1.4 „Kautilja: štát, ktorý počúva“.
- Gorgó-AI 2. verzia prijatá a vymenená.
- Plán kap. 3 poslaný → [[kapitoly/kap-03-sifra-ktora-stala-hlavu]].

## [2026-11-17] kapitola | Kap. 3 napísaná, plán kap. 4
- Autor poslal 3 AI ilustrácie a „pokračuj“ → plán kap. 3 schválený; dohodnutý postup Časť I → kontrola agentmi → technická kapitola (26) → etalóny.
- Rešerš z Wikipédie (Babington Plot, Phelippes, Gifford, Walsingham, Chartley…); Wikimedia veľmi obmedzovala (429), sťahovanie na pozadí s dlhými prestávkami.
- typst: ch03.typ (~4 000 slov), karta osobnosti Walsingham, spis operácie Pivný sud, stav spisu „sporné“, schéma cesty listov, úloha 3.1 (nomenklátor), film-box, kniha-box, mapa Anglicka 1586.
- Plán kap. 4 (Čierne komory) poslaný → [[kapitoly/kap-04-cierne-komory]].

## [2026-11-17] kapitola | Kap. 4 napísaná – Časť I hotová
- Autor poslal 3 AI ilustrácie a „pokračuj“, s pokynom zastaviť sa pred kontrolou Časti I a dohodnúť roly kontrolórov.
- Rešerš: Wikipédia (en, de) – Geheime Kabinettskanzlei, Cabinet noir, Rossignol, Great Cipher, Bazeries, Iron Mask, Willes, Mazzini, Alberti, Vigenère, Kasiski. Wikimedia trvalo 429 → Albertiho kotúč nakreslený vlastným skriptom.
- typst: ch04.typ, Vigenèrova tabuľka v Typste, úloha 4.1. Kniha 73 strán.
- Ďalší krok: dohoda o roliach nezávislej kontroly Časti I (návrh poslaný autorovi).

## [2026-11-18] kontrola | Časť I – šesť kontrol, opravy
- Štyri kontroly prerušil limit; po obnovení dobehli všetky (fakty, jazyk, kryptológia, objektivita, čitateľ, štruktúra a sadzba). Správy v wiki/kontroly/, zlúčený prehľad poslaný autorovi.
- Autor: B všetko okrem 22 a 25 (vysvetlené, čakajú) a 32 (drift.md – dohodnúť, pozor na tiky).
- Urobené: vecné opravy (skytalé, nomenklátor, Knightley, Double Cross, Taxis, Stimson…), vyváženosť (Kadéš len z egyptskej strany, Arminius, Scipio, Bothwell, anglickí katolíci, Walsinghamovi obhajcovia, ŠtB, Snowden), prestavba „Prvé šifry“, Bagdad, koniec kap. 3, úloha 3.1 obrátená (čitateľ šifruje dovetok), Viedeň s ľuďmi a prípadom Carlson (Behre 1963), Kossuthov rámček vypustený, Histiaiov koniec, nové nadpisy, ~60 jazykových opráv.
- Sadzba: nedeliteľné úlohy a rámčeky, zoznamy v Obsahu, číslo strany v zoznamoch, delenie slov, CSL (Prel., vyd., cit.). Kniha 75 strán, bez varovaní.
- wiki: jazyk.md (vzorce z kontroly), rozhodnutia.md, pramene (Behre, SEB), stránky kapitol, index.
- Ďalej: rozhodnúť body 22, 25, dohodnúť drift.md; potom technická kapitola 26 (Ucho v stene).

## [2026-11-18] rozhodnutie | Body 22, 25, drift.md
- Autor: predhovor ostáva pred Obsahom; „s filmami a románmi“; kontroly v predhovore nerátať; drift.md len 4 podstatné príznaky bez vzorových viet, číta sa až po napísaní (CLAUDE.md krok 4 a 5 upravené).
- typst: predhovor.typ. Ďalej: plán kapitoly 26 (Ucho v stene).

## [2026-11-18] kapitola | Kap. 26 Ucho v stene (mimo poradia)
- Autor poslal 4 AI ilustrácie („skontroluj, pokračuj“): erb, Watergate, Termen prijaté; objavenie 1952 treba pregenerovať (ploštica bola v erbe, nie v stene; z okna Spaso House nevidno Kremeľ) – nový prompt poslaný.
- Rešerš: Wikipédia (Thing, Termen, GUNMAN, veľvyslanectvo, Spaso, Watergate, Wills, Church, FISA, SCIF, Rozhovor, laser), Crypto Museum (Thing, Selectric), MIT 2014, Lamphone 2020, Hochman (Post45) – olivka v martini, Echo24 (Kaiser) – Havel a ploštice. Pramene v raw/pramene, wiki: kap26-pramene, osoby/lev-termen, pripady (erb, gunman, watergate), technika/odpocuvanie.
- typst: ch26.typ, ch26-schemy.typ (rezonátor, laser), mapa 26.1 (nastroje/mapa_ch26_moskva.py), 4 fotky z Commons; main.typ – Časť V a počítadlá (kap. 26), styl.typ – záhlavie párnych strán berie číslo z počítadla nadpisov; bib – 7 položiek.
- Kniha 95 strán, bez varovaní. Kontrola proti drift.md urobená.

## [2026-11-18] obrázok | 26-11 objavenie erbu – 2. verzia prijatá (sneh a smer antény sú drobnosti, sneh zavinil môj prompt).

## [2026-11-18] kontrola | Kap. 26 – sedem kontrol spustených (6 rolí + nová rola schémy a mapy aj pre Časť I).

## [2026-11-18] kontrola | Kap. 26 + schémy Časti I – opravy
- Sedem kontrol (aj nová rola schémy a mapy); prehľad wiki/kontroly/kap26-prehlad.md. Autor: B všetko podľa návrhu, AI obrázky kap. 26 ostávajú 3 : 2.
- Kap. 26 prepracovaná: erb podľa FBI, rezonátor laicky, rámec pri každom prípade, budova podľa Seattle Times a CSM, Easy Chair, presuny (Church/FISA, mýtus), jazyk (~100 opráv), nová schéma Selectricu, rezonátor so správnou geometriou.
- Časť I: mapy (názvy vôd 7 – 7,5 pt, rieka Moskva vo vode, mapa 1.1 bez dnešných hraníc, mapa 3.1 s Rye a menším výrezom), Albertiho kotúč (čitateľné písmená, 7,7 pt), cesta listov (Walsingham ako bočná vetva odpisu), Kautilja (rozvetvenie), Caesar, Vigenère 8 pt, graf 7,5 pt, úloha 3.1 s náhodnou abecedou (RXNKJGSBFQTAWVIUPDHOYMZCEL).
- styl.typ: záhlavie prílohy (A.), osobnosť nedeliteľná, delenie; main.typ: adresy v literatúre bez opakovaného spojovníka; bib: 4 nové pramene, opravené formáty.
- Kniha 97 strán, bez varovaní.

## [2026-11-18] rozhodnutie | Etalóny definitívne (kap. 1 a 26); štyri „úderné“ vety v kap. 26 prepísané, nový príznak 5 v drift.md. Ďalej: plán kap. 5 (Časť II).
## [2026-11-18] plán | Kap. 5 Neviditeľný atrament – plán a 3 prompty (16 : 9) poslané autorovi.

## [2026-11-18] kapitola | Kap. 5 Neviditeľný atrament
- Autor poslal 3 AI ilustrácie (16 : 9) a „pokračuj“ → plán schválený. Drobnosti v ilustráciách hlásené autorovi (obálka, veža dómu v Ulme).
- Rešerš: CIA Intelligence in the War of Independence (PDF), Wikipédia (Culper, Hale, André, Arnold, Shippen, Agent 355, Roe, Townsend, Jay, atrament, knižná šifra, Ulm, Prešporský mier, Schulmeister en/de, Savary, Cooper, TURN), ADB 1891 a Fondation Napoléon (Schulmeister). Mount Vernon a Clements Library odmietajú automatické sťahovanie. wiki: pramene/kap05, pripady/culperov-kruzok-1778, pripady/arnold-andre-1780, osoby/schulmeister, osoby/nathan-hale.
- typst: ch05.typ, main.typ (Časť II), bib (3 položky), 4 fotky z Commons, 2 mapy (mapy.py: podklad_10m, rieky; Natural Earth 1:10m v raw/mapy).
- Kniha 119 strán, bez varovaní. Kontrola proti drift.md a na opakovania urobená.
## [2026-11-18] plán | Kap. 6 Tajná polícia a súkromní detektívi – plán a 4 prompty (16 : 9) poslané autorovi.

## [2026-11-18] kapitola | Kap. 6 Tajná polícia a súkromní detektívi
- Autor poslal 4 AI ilustrácie a „pokračuj“ → plán schválený (Azef na ilustrácii s bradou – drobnosť).
- Rešerš: Wikipédia (Saint-Nicaise, Fouché, Vidocq, Javert, Pinkerton, agentúra, Kate Warne, Baltimore Plot, Okhrana, Azef, Malinovskij, Bogrov, Burcev, Rachkovskij, Protokoly, nihilistická šifra, McParland, Údolie strachu, ru Perljustracija), CIA Fischer 1997 (Ochrana v Paríži), Izmozik 2000 (čierny kabinet v Rusku). Smithsonian odmieta automatické sťahovanie. wiki: pramene/kap06, pripady/saint-nicaise-1800, osoby/fouche-vidocq, osoby/pinkerton-warne, osoby/azef-malinovskij, pojmy/perlustracia.
- typst: ch06.typ, main.typ, bib (2 položky), mapa 6.1 (Lincoln), fotky z Commons; nastroje/wikimedia.py – štandardná šírka náhľadu 1280 px (neštandardných 1000 px Wikimedia blokovala chybou 429).
- Medzitým u nás vypustené (bez doloženého prepojenia), ťukací kód nahradený nihilistickou šifrou (ťukanie už je v kap. 2).
- Tri obrázky (Fouché, Antietam, Volck) dodal autor – Commons sťahovanie blokovalo. Kniha 137 strán, bez varovaní. Rámček Kniha a skutočnosť zostáva deliteľný (nedeliteľný spôsoboval nekonvergenciu sadzby).
## [2026-11-18] plán | Kap. 7 Plukovník Redl – plán a 3 prompty (16 : 9) poslané autorovi.

## [2026-11-19] kapitola | Kap. 7 Plukovník Redl
- Autor poslal 3 AI ilustrácie a „pokračuj“ → plán schválený.
- Rešerš: Wikipédia de/en (Redl, Evidenzbüro, Ronge, Kisch, Nicolai, film Oberst Redl). „Opernball 13“ sa v prameňoch nenašlo – adresát Nikon Nizetas. wiki: pramene/kap07, osoby/redl.
- typst: ch07.typ, main.typ; plán Viedne z OSM (raw/mapy/osm/wien-centrum.geojson, Wien.osm.pbf z BBBike).
## [2026-11-19] plán | Kap. 7 – autor dodal portrét Redla a Le Petit Journal (zaradené). Kap. 8 Veľká vojna – plán a 4 prompty (16 : 9) poslané autorovi.

## [2026-11-19] kapitola | Kap. 8 Veľká vojna – Časť II hotová
- Autor poslal 4 AI ilustrácie a „pokračuj“ → plán schválený.
- Rešerš: Wikipédia en (Room 40, Zimmermann telegram, Hall, de Grey, Montgomery, Magdeburg, Mata Hari, film 1931, Ashenden, Voska, Maffia, Dumba, ADFGVX, Painvin). wiki: pramene/kap08.
- typst: ch08.typ, main.typ; mapa 8.1 (cesty telegramu). Kniha 163 strán, bez varovaní.
- Ďalej: nezávislá kontrola Časti II (kap. 5 – 8) siedmimi rolami – na pokyn autora.

## [2026-11-19] kontrola | Časť II – nezávislá kontrola siedmimi rolami
- Správy: wiki/kontroly/cast-2-fakty, -jazyk, -kryptologia, -objektivita, -citatel, -struktura-sadzba, schemy-mapy-cast2; prehľad cast-2-prehlad (A/B).
- Mapy: 1805 (pochod okolo Ulmu, Rýn, Muratov klam), telegram (Western Union cez Galveston), Viedeň (poloha pošty), popisy NY a Lincoln; časová os a mierka plánov aspoň 7 pt.
- A: všetky jasné opravy v ch05 – ch08 (kód 0075/13040, Painvin, Ochrana, McCarthy, Philby, čierna komora, prešmyk, skratky, slovník, jazyk, sadzba). Kniha 165 strán, bez varovaní.
- Ďalej: rozhodnutia autora k 35 bodom B.

## [2026-11-19] kontrola | Časť II – body B
- Autor schválil B okrem B23 (mená → návrh tabuľky „Ľudia Ochrany“) a drift.md (návrhy bodov 6 – 9 poslané na posúdenie).
- Rešerš: raw/pramene wiki-en Armistead, Greenhow, Molly Maguires, Thalerhof, Pokorny, Tannenberg, Cavell, Schragmüller, Casement, Stolypin, Maugham, Jutland, Carranza, Paulding, Operation Gneisenau, telegraf, Morse, wiki-de Mata Hari → wiki/pramene/kap05 – kap08 (doplnky).
- typst: ch05 – ch08, styl.typ (karta agenta: pole Povolanie), literatura.bib (ronge1930, kisch1924), mapa 6.1 s hranicami štátov (raw/mapy/ne_50m_admin_1_states_provinces_lines), úloha 8.1 MUNICIA V NOCI. Licencia 08-03: File:Mata-Hari 1915.jpg. wiki/styl/jazyk.md: konvencie z Časti II. Kniha 167 strán, bez varovaní.

## [2026-11-19] kontrola | Časť II – posledné rozhodnutia autora
- Tabuľka 6.1 „Ľudia Ochrany“ (Račkovskij, Harting, Zubatov, Gapon, Azef, Malinovskij, Bogrov); vypustené mená Andrejuškin, Gordijevskij, Kalugin (kap. 6) a Scott (kap. 5). Pramene: wiki-en Rachkovsky, Zubatov, Gapon; CIA Fischer (Harting).
- drift.md: body 6 – 9 a doplnky 3 – 5; rozhodnutia.md: tri záznamy z 2026-11-19.

## [2026-11-19] kapitola | Kap. 9 Enigma – začiatok Časti III
- Autor poslal 5 AI ilustrácií a „pokračuj“; schválil tretí typ etalónu (dokumentárny 20. storočia, kandidát kap. 7 po schválení) – rozhodnutia.md, CLAUDE.md.
- Rešerš: Wikipédia en (Enigma, Rejewski, Różycki, Zygalski, Biuro Szyfrów, Schmidt + de/fr, Bertrand, Cryptanalysis of the Enigma, bomba, listy, Bletchley, Bombe, Turing, Welchman, Knox, Batey, Matapan, U-110, U-559, Ultra, Scherbius, PC Bruno, filmy, Centrum Enigmy), web (Verviers). wiki: pramene/kap09, osoby, pripady/pyry-1939, technika/enigma.
- typst: ch09.typ, ch09-schemy.typ, main.typ (#part Vojna mozgov); mapa 9.1, fotky z Commons (licencie v raw/licencie), simulácia Enigmy pre schému a úlohu 9.1. Kniha 189 strán, bez varovaní.

## [2026-11-19] sadzba | „l“ v mapách v Adobe Readeri
- Autor poslal screenshot (hrubé „l“ v pláne Viedne). Oprava: nastroje/oprav_svg.py (bod navyše v obdĺžnikových glyfoch), napojená na Mapa.uloz a graf frekvencie; prepísaných 12 SVG. Zápis v wiki/obrazky/zdroje.md.

## [2026-11-19] kapitola | Kap. 10 Umenie klamu napísaná
- typst/kapitoly/ch10.typ (≈ 4 800 slov), include v main.typ. Preklad bez varovaní, kniha 203 strán. Fakty preverené proti raw/pramene (opravy a vypustenia v kap-10 „Ako je napísaná“). Kontrola drift (3, 5, 6, 8, 9) a opakovaní. Poslané: ch10.typ, main.typ, dve mapy.

## [2026-11-19] rozhodnutia + obrázky | Kap. 7 etalón, fotografie kap. 10
- Autor schválil kap. 7 ako etalón tretieho typu (CLAUDE.md, rozhodnutia.md), prijal kap. 9 a 10; kontrola 7 rolí až po celej Časti III; oprava „l“ v Adobe Readeri potvrdená.
- Kap. 10: päť fotografií z Commons (Pujol, preukaz „majora Martina“, Montagu a Cholmondeley, maketa tanku, falošná libra), licencie overené. Kniha 205 strán, bez varovaní.

## [2026-11-20] plán | Kap. 11 Dielne pána Q a ženy v teréne
- Autor schválil plán a poslal 5 AI ilustrácií (typst/obrazky/ch11/11-10 až 11-14; poznámky k drobnostiam v stránke kapitoly). Rešerš: pramene v raw/pramene (SOE, OSS, Station IX, Welrod, Welbike, potkany, Paraset, Fraser-Smith, Hutton, Lovell, Marks, básňový kľúč, Englandspiel, Hallová, Noor, Atkinsová, Szabová, Gulovičová + zhrnutie CIA/JVL, A Call to Spy). Nové stránky: kap-11, organizacie/soe-oss, technika/dielne-soe-mi9, technika/basnovy-kluc, pripady/englandspiel-1942, pripady/misia-dawes-1944, osoby/noor-inayat-khan, osoby/virginia-hall, pramene/kap11-pramene.

## [2026-11-20] kapitola | Kap. 11 Dielne pána Q a ženy v teréne napísaná
- typst/kapitoly/ch11.typ + ch11-schemy.typ, include v main.typ, helm2005 v literatura.bib. Mapa 11.1, 5 fotografií z Commons (licencie v raw/licencie/11-0*), Welbike nestiahnutý (429). Preklad bez varovaní, kniha 227 strán. Fakty preverené proti raw/pramene, opravy v kap-11 „Ako je napísaná“. nastroje/wikimedia.py: pri chybe sťahovania už neostane prázdny súbor.

## [2026-11-20] kapitola | Kap. 12 Československý odboj napísaná
- Autor schválil plán a poslal 5 AI ilustrácií (poznámky v stránke kapitoly). Rešerš: Moravec, Thümmel (cs), Morávek, Balabán, Mašín, Anthropoid (en, cs), Gabčík (sk), Kubiš, Heydrich, Čurda, Lidice, Ležáky, Bartoš, Libuše, Potůček, Gorazd, film Anthropoid. Nové stránky: kap-12, osoby/moravec, osoby/thummel-a54, organizacie/traja-krali, pripady/anthropoid-1942, pramene/kap12-pramene.
- typst/kapitoly/ch12.typ, mapa 12.1, fotografie z Commons (licencie v raw/licencie/12-0*). Preklad bez varovaní.

## [2026-11-20] kapitola | Kap. 13 Tichomorie napísaná – Časť III hotová
- Autor schválil plán (bez medzitým u nás), poslal 4 AI ilustrácie (HYPO sa nevygenerovalo). Rešerš: Sorge, Ozaki, Purpur (typ B), Magic, Pearl Harbor (mýtus), HYPO, Rochefort, Midway, JN-25, Vengeance, Friedman, Grotjanová, navajskí radisti (+ abeceda z CIA podľa slovníka US Navy 1945), Windtalkers. Nové stránky: kap-13, osoby/sorge, technika/purpur-magic, pripady/midway-1942, pripady/navajski-radisti, pramene/kap13-pramene.
- typst/kapitoly/ch13.typ, mapa 13.1, 2 fotografie z Commons; kniha 259 strán, bez varovaní. Ďalší krok podľa autora: nezávislá kontrola celej Časti III (kap. 9 – 13) – na pokyn autora.

## [2026-11-20] kontrola | Časť III (kap. 9 – 13): 7 nezávislých rolí, opravy A
- Správy wiki/kontroly/cast-3-*.md, prehľad [[kontroly/cast-3-prehlad]]. Úlohy 9.1, 11.1, 13.1 a schémy bez chyby.
- Urobené opravy A v ch09 – ch13 (+ ch08 Thomson, spojka pred tučným textom v ch02, ch26, predhovore), styl.typ (delenie), main.typ, 5 máp; wiki: anthropoid (7 parašutistov, Ata 21, „jediný atentát“), kap09-pramene (Richelson). Kniha 259 strán, bez varovaní.
- Rozhodnutie autora: počet AI ilustrácií podľa kapitoly (rozhodnutia.md). Body B (27) čakajú na autora.

## [2026-11-20] kontrola | Časť III: body B podľa autora
- Rešerš do wiki (anthropoid, englandspiel, misia-dawes, sorge, navajski-radisti, purpur-magic, kap10/12/13-pramene); nové pramene v raw/ (Glyndwr Michael, Latchmere, Bad Nenndorf, Giskes, Marie Moravcová, Heydrichiáda, Atentát, Vyhlazení Lidic, Munich Agreement, Gabčíkovo, POHG, nl Englandspiel, Chester Nez, Code talker, Yotoku Miyagi).
- Prepísané ch09 – ch13 (+ heslá služieb v ch05 – ch08), nová schéma ch13-schemy.typ, 6 položiek v literatura.bib; Stuartovná a radista v celej knihe. Kniha 259 strán, bez varovaní.
- Nedoplnené: Váh na mape 12.1 (OSM nedostupné), četníci pri Lidiciach a popretie rozkazu námornou pechotou (bez prameňa), Folletova Ihla (na autorovi).

## [2026-11-20] lint | Wiki Častí I – III
- Odkazy a index v poriadku; opravené fakty po starom (McCarthy, Mijagi, Welrod, prepojovacia doska, Redl, Stuartovná), stavy kapitol 2 – 13 v stránkach a indexe, doplnené riadky „Súvisiace stránky“ a odkazy späť. Správa [[kontroly/lint-2026-11-20]]. Text knihy bez zmien.

## [2026-11-22] kapitola | Kap. 14 Atómoví špióni a Venona napísaná – Časť IV sa začala
- Autor schválil plán a poslal 3 AI ilustrácie. Rešerš: Gouzenko, Fuchs, Gold (FBI Famous Cases – Santa Fe, Jell-O), Hall, Koval, Greenglass, Nunn May, Venona (Grabeelová, Gardner, Lamphere, Weisband), Rosenbergovci, RDS-1, sovietsky program, Jáchymov, Oppenheimer; nové stránky wiki pripady/gouzenko-1945, atomova-spionaz, rosenbergovci, technika/venona, pramene/kap14-pramene.
- typst/kapitoly/ch14.typ, #part Studená vojna v main.typ, mapa 14.1, 5 fotografií z Commons (2 ako náhľady 500 px pre 429), úloha 14.1 prepočítaná. Kniha 277 strán, bez varovaní.

## [2026-11-23] kapitola | Kap. 15 Cambridgeská päťka napísaná
- Autor poslal 3 AI ilustrácie (plán schválený). Rešerš: Philby, Maclean, Burgess, Blunt, Cairncross, Deutsch, Modin, Volkov, Elliott, Golicyn, Straight, Albánsko, le Carré, Blake; list veľvyslanectva v Bejrúte z 28. 1. 1963 (The National Archives) prepísaný do raw. Nové stránky wiki: organizacie/cambridgeska-patka, osoby/philby, pripady/volkov-1945, pripady/utek-1951, pramene/kap15-pramene.
- typst/kapitoly/ch15.typ, include v main.typ, mapa 15.1, 4 fotografie z Commons (cez Special:FilePath pre 429), styl.typ (nedeliteľné mená). V kap. 14 opravené zhrnutie (Gardner). Kniha 295 strán, bez varovaní.

## [2026-11-23] doplnok | Filmové rámčeky v kap. 10, 12, 15; AI 16-12 nová
- Na pokyn autora doplnené filmy tam, kde sa hodia: kap. 10 Operácia Mincemeat (2021) + Muž, ktorý nikdy nežil (1956); kap. 12 Atentát (1964) pridaný do rámčeka Anthropoid; kap. 15 Cambridge Spies (2003) a A Spy Among Friends (2022). Kap. 1 a 4 bez filmu (nijaký vhodný). Kap. 16 dostane Most špiónov (2015).
- AI 16-12 vymenená (opravené strany výmeny, Powers 32-ročný).

## [2026-11-25] kapitola | Kap. 16 Berlín: tunel, Glienický most a múr napísaná
- Autor poslal 3 AI ilustrácie (16-12 opravená). Rešerš: operácia Gold (en, de, článok CIA Engineering the Berlin Tunnel – PDF v raw/pramene/cia), Harvey, Blake, múr, Checkpoint Charlie, Teufelsberg, Spojenecké múzeum, Glienický most, Abel – Powers – Pryor – Donovan, Ščaranskij, Koecher, le Carré, Most špiónov. Nové stránky: pripady/operacia-gold, pripady/glienicky-most, osoby/blake, pramene/kap16-pramene.
- typst/kapitoly/ch16.typ a ch16-schemy.typ, include v main.typ, mapa 16.1 z OSM (BBBike Berlin.osm.pbf, nastroje/osm_berlin.py, mapa_ch16_berlin.py), 5 fotografií, styl.typ (nedeliteľné mená). Kniha 315 strán, bez varovaní.

## [2026-11-25] kapitola | Kap. 17 Ilegáli napísaná
- Autor schválil plán (dutý nikel: príbeh tu, technika v kap. 24) a poslal 3 AI ilustrácie. Rešerš: Hollow Nickel, Häyhänen, Abel/Fisher, Molodyj, Portlandská sieť, Cohenovci, Wynne, Mŕtva sezóna, Illegals Program, Chapmanová, Skripaľ, Ankara 2024, Krasikov, Dulcevovci (výťah z vyhľadávania – raw/pramene/dulcevovci-2024.txt), The Americans, Guillaume. Stránky FBI nedostupné (403). Nové stránky: osoby/abel, pripady/portland-1961, pripady/ilegali-2010-2024, pramene/kap17-pramene.
- typst/kapitoly/ch17.typ, include v main.typ, mapa 17.1, 4 fotografie, styl.typ (nedeliteľné mená). Kniha 327 strán, bez varovaní.

## [2026-11-25] kapitola | Kap. 18 Za železnou oponou napísaná
- Autor schválil plán, poslal 3 AI ilustrácie a rozhodol: Romeovia tu, Koecher tu, spolupracovníkov ŠtB nemenovať. Rešerš: Jandečková (Paměť a dějiny 2013/02, ÚSTR), Lukeš (Studies in Intelligence 2011, CIA), cs/sk/en Wikipédia (Kámen, Asanace, ŠtB, Köcher, Wolf, HVA, Zersetzung, Romeo spy, Gast, Stasi, BStU, Stasimuseum, Hohenschönhausen, Životy tých druhých), Deutsches Spionagemuseum, GHDI, Tagesspiegel 2007. Wikimedia obmedzovala sťahovanie (429). Nové stránky: pripady/akcia-kamen, pripady/asanacia, technika/pachove-konzervy, organizacie/stb, organizacie/stasi-hva, osoby/koecher, pramene/kap18-pramene.
- typst/kapitoly/ch18.typ, include v main.typ, mapa 18.1 (nastroje/mapa_ch18_opona.py, raw/mapy/ndr-1949-1990.geojson), 3 fotografie, styl.typ (nedeliteľné mená). Kniha 341 strán, bez varovaní.
- Doplnok: autor poslal fotku Koecherovcov a návrh ŠtB z 5. 12. 1951 (Mikuláš u Margoliusovcov) → 18-04, 18-05, licencie, odsek v podkapitole Štátna bezpečnosť. Gastová ostáva menovaná (rozhodnutie autora). Kniha 343 strán, bez varovaní.

## [2026-11-26] kapitola | Kap. 19 Krtkovia napísaná
- Autor schválil plán a tri rozhodnutia (Ogorodnik a Tolkačov → kap. 23, Penkovskij celý tu, Howard stručne → kap. 25) a poslal 3 AI ilustrácie. Rešerš: správa Senátu o Amesovi (1994), správa OIG ministerstva spravodlivosti o Hanssenovi (2003), recenzia Macintyra v Studies in Intelligence (2019), Telegraph 2024, en/ru Wikipédia. Nové stránky: osoby/penkovskij, gordijevskij, ames, hanssen, pramene/kap19-pramene.
- typst/kapitoly/ch19.typ, include v main.typ, mapa 19.1 (nastroje/mapa_ch19_pimlico.py), 5 fotografií, styl.typ (nedeliteľné mená). Kniha 359 strán, bez varovaní.

## [2026-11-26] kapitola | Kap. 20 Mossad napísaná
- Autor schválil plán, poslal 3 AI ilustrácie a rozhodol: medzitým = Eichmann a deportácie zo Slovenska, koniec 1979, odsúdených agentov v Lillehammeri menovať. Kap. 19: nová AI 19-10 (zatvorený kufor), pôvodná ponechaná ako v1; chyba s čipsami v prompte (neoverený detail z pamäti) – prompty odteraz len z overených faktov.
- Rešerš: Haaretz 2010 (cez HNN), Wisliceny UK-81, ÚPN (Holokaust na Slovensku), Calahan 1995, en Wikipédia. Nové stránky: pripady/eichmann-1960, eichmann-slovensko-1942, bozi-hnev-lillehammer, pramene/kap20-pramene.
- typst/kapitoly/ch20.typ, include v main.typ, mapa 20.1 (nastroje/mapa_ch20_mossad.py), 4 fotografie, styl.typ. Kniha 373 strán, bez varovaní.

## [2026-11-26] kapitola | Kap. 21 Špióni s perom napísaná – Časť IV hotová
- Autor schválil plán a 3 AI ilustrácie (jemné duplicity s kap. 8, 10, 15, 16, 20 prípustné; bez medzitým, len zmienka Dominika Dána; scéna A – Forsyth v NDR).
- Rešerš: AFP a NPR 2015 (Forsyth, The Outsider), en Wikipédia (Fleming, 30AU, Goldeneye, Bondove vzory, Dahl, BSC, Žiješ len dvakrát, Greene, Havana, Human Factor, le Carré, Mackenzie, Spycatcher, Snepp, OSA 1989), sk Wikipédia (Dán). Nové stránky osôb a pramene/kap21-pramene.
- typst/kapitoly/ch21.typ, include v main.typ, mapa 21.1, 5 fotografií (Dahl sa napokon stiahol), styl.typ (nedeliteľné mená). Kniha 387 strán, bez varovaní.

## [2026-11-26] obrázky | Doplnené chýbajúce fotografie z Commons
- Autor poslal Welbike (kap. 11, 11-05, PD-USGov) a portrét Schulmeistera (kap. 5, 05-06, PD-Art). Licencie v raw/licencie/. Kniha 387 strán, bez varovaní.

## [2026-11-26] kontrola | Časť IV (kap. 14 – 21): 7 nezávislých rolí, opravy A
- Správy wiki/kontroly/cast-4-*.md, prehľad [[kontroly/cast-4-prehlad]]. Úloha Venona správna, nič pod 7 pt.
- Opravy A v ch14 – ch21 (fakty, technika, objektivita, čitateľ, asi 190 jazykových), ch16-schemy.typ, mapy 14.1 – 21.1 pregenerované (Západný Berlín na 18.1, trasa 19.1, popisy 20.1, podklady), styl.typ (delenie mien, zoznamy), kredity fotografií, wiki (Minox, Glienický, Asanácia, kap-16). Stará AI 19-10 v1 → raw/obrazky-stare/. Kniha 387 strán, bez varovaní.
- Body B (15 skupín) čakajú na autora.

## [2026-11-26] úprava | Časť IV (kap. 14 – 21): body B podľa autora
- B1 Ethel Rosenbergová (Lane, Hoover, imunita Ruth Greenglassovej, Vasiljev, Sobell); B2 gardisti a četníci, Pracovná skupina a úplatky; B3 akcia K, prešovský sobor, Gojdič, lustrácie na Slovensku; B4 súkromné osoby bez mien (Koecherova manželka, Hanssenova rodina, Schneider); B5 kap. 21 (scéna, Čo by ste usúdili, Hunt a Semionov, rekapitulácia ponechaná); B6 mosty a úvody bez šablóny; B7 – B13 podľa návrhov (presuny rámčekov, technika, sporné fakty, objektivita, čitateľ, mapy); B15 jazyk. Záhlavia bez zmeny.
- mapy.py: svetlý lem popisov (HALO), podklad_dobovy; všetky mapy knihy pregenerované. styl.typ: delenie ďalších mien. Nové stránky [[pripady/akcia-k-1950]], doplnky [[pripady/rosenbergovci]], [[pripady/eichmann-slovensko-1942]], [[kapitoly/kap-21-spioni-s-perom]]. Pramene v raw/pramene (Gehlen, Gouzenko, Able Archer, Hunt, Semionov, Fleischmannová, Weissmandl, akcia K, lustračné zákony a ďalšie).
- Nezmenené: O-31, Č-43, SM-6. Kniha 387 strán, bez varovaní.

## [2026-11-27] kapitola | Kap. 22 Ako sa verbuje
- Plán schválený (scéna Dejean, Medzitým Stonehouse, Montesová a Lonetree menovaní – rozhodnutia.md). AI 22-10 – 22-12 od autora.
- Rešerš: [[pripady/dejean-1958]], [[pripady/walker-1967-1985]], [[pripady/vydieranie-kgb]], [[pripady/stonehouse]], [[osoby/montes]], [[pojmy/verbovanie]]; pramene raw/pramene (ru/fr/en wiki, Burkett CIA 2013 v cia-studies-57-1-2013, LRB 2022, denik.cz, echo24, NPR, Hansard 1974).
- typst/kapitoly/ch22.typ, ch22-schemy.typ (cyklus verbovania), main.typ. Kniha 401 strán, bez varovaní. Fotky Vassalla a Montesovej sa nedali stiahnuť (Commons 429) – zakomentované, čakajú na autora.
- 2026-11-27 doplnené fotky kap. 22 (Vassall, Montesová od autora, Stonehouse výrez z Commons); kniha 403 strán.

## [2026-11-27] kapitola | Kap. 23 Moskovské pravidlá
- Plán schválený (Petersonová menovaná, dôstojník CIA z 1985 bez mena – rozhodnutia.md). AI 23-10 – 23-12 od autora.
- Rešerš: [[pripady/trigon-1977]], [[pripady/tolkacov-1977-1985]], [[pripady/sprava-sledovania-stb]], [[pojmy/sledovanie]]; pramene CIA (Royden 2003, TRIGON 2016, múzeum), Crypto Museum, ÚSTR, wiki.
- ch23.typ, mapa 23.1 (nový OSM výrez moskva-zapad), styl.typ (delenie mien Krasnolužsk, Solženicyn, Stonehous…), main.typ. Kniha 413 strán, bez varovaní.
- 2026-11-27 kap. 23: fotka Krasnolužského mosta 1908 od autora (obr. 23.5); kniha 415 strán.

## [2026-11-27] kapitola | Kap. 24 Spojenie
- Plán schválený (Anschlagovci a Poeteray menovaní, pri Jelínkovi len ukradnuté meno – rozhodnutia.md). AI 24-10 – 24-12 od autora.
- Rešerš: [[pripady/anschlagovci-2011]], [[pripady/jelinek-van-haarlem]], [[pojmy/spojenie-agenta]]; pramene wiki (en/de), CIA múzeum (bodec), Royden (SRAC), RFE/RL 2012 (kameň), numbers-stations.com (OLX), ciphermachines (Jelínek, mydlo).
- ch24.typ (6 podkapitol), ch24-schemy.typ, main.typ, styl.typ (delenie mien). Kniha 425 strán, bez varovaní.
- 2026-11-27 kap. 24: fotky mikrobodiek v obálke (NSA) a bodca (CIA) od autora; kniha 425 strán.

## [2026-11-27] kapitola | Kap. 25 Masky a pasy
- Plán schválený (Medzitým variant A – Herrmann a operácia Pokrok namiesto nedoložených dokladov ŠtB; v Dubaji bez mien z pasov, obeť menovaná – rozhodnutia.md). AI 25-10 – 25-12 od autora (25-10 preklep „CONTROAL“, 25-12 chybný čas → požiadané o pregenerovanie).
- Rešerš: [[pripady/argo-1980]], [[pojmy/krytie-a-doklady]]; Mendez (Studies 1999/2000), Robarge (2013), wiki en (Canadian Caper, Jonna Mendez, Howard, Day of the Jackal, al-Mabhouh), CSMonitor 1980, Seznam Zprávy 2025 (Walker).
- ch25.typ (6 podkapitol), main.typ, styl.typ (delenie mien). Kniha 437 strán, bez varovaní.
- 2026-11-27 kap. 25: nové AI 25-10 (opravený nápis) a 25-12 (čas 19. 1. 15.05) od autora; popisy upravené. Autor nechce deliť kap. 19 a 23.

## [2026-11-27] kapitola | Kap. 27 Oči na oblohe
- Plán schválený (scéna A – Powers; výnimočne dva rámčeky Medzitým u nás – rozhodnutia.md). AI 27-10 – 27-12 od autora (27-11: výhľad na Kapitol nepotvrdený, v popise nespomínaný).
- Rešerš: wiki en (U-2, 1960 U-2 incident, Powers, Corona, Discoverer 14, Cuban Missile Crisis, Anadyr, Heyser, Anderson, NPIC, Brugioni, Lundahl, KH-11, Kampiles, NTM, Treaty on Open Skies, Thirteen Days); Polnar BJMH 2024 (Javor), RFE/RL 2018; CWIHP Bulletin 17/18 (pražské dokumenty: Pavlíček, hlásenia Novotnému, Chruščov – Novotný 30. 10. 1962).
- ch27.typ (6 podkapitol), 2 mapy (nastroje/mapa_ch27_u2.py, mapa_ch27_kuba.py), main.typ, styl.typ (Honolul). Kniha 451 strán, bez varovaní. Čakajú fotky z Commons.
- 2026-11-27 kap. 27: doplnených 5 fotografií z Commons od autora (U-2 NASA, Powers, C-119, Bajkonur 1965, San Cristóbal); kniha 455 strán, bez varovaní.
- 2026-11-27 analýza: porovnanie štýlu hlavného textu (A kap. 1–4, B 7–9, C 19–21, D 24, 25, 27) – [[kontroly/styl-porovnanie-2026-11-27]]; bez rozhodnutí.
- 2026-11-27 plán: [[kontroly/plan-redakcie-cast4-2026-11-27]] (pilot kap. 20).
- 2026-11-27 kap. 20 pilot: posudky troch čitateľov (slovakistka, redaktor, čitateľ); verzia 2 zapracúva zhodné pripomienky (+2,5 % slov, priem. veta 17,1); metóda doplnená v pláne.
- 2026-11-27 redakcia kap. 17 a 21: posudky troch čitateľov, verzia 2 (otázka v kap. 21 zrušená, vrátené „z New Yorku“ a „vraj“, vypustené štyri opakované morálky) – [[kontroly/redakcia-ch17-ch21-pred-po]].
- 2026-11-27 redakcia kap. 18 a 14: posudky troch čitateľov, verzia 2 – [[kontroly/redakcia-ch18-ch14-pred-po]].
- 2026-11-27 redakcia kap. 16 a 19: posudky troch čitateľov, verzia 2 – [[kontroly/redakcia-ch16-ch19-pred-po]]. Štylistická redakcia Časti IV (kap. 14, 16 – 21) ukončená, súhrn v pláne.
- 2026-11-27 rozhodnutia.md: zrušený zápis o nemenení začiatkov viet pri redakcii (autor: ako trvalé pravidlo by mohol neskôr škodiť).
- 2026-11-27 kap. 28: plán schválený (scéna A, bez Medzitým, konkrétne prípady káblov); AI 28-10 – 28-12 od autora.
- 2026-11-27 osnova: nová kap. 38 Ukrajina (Pavučina ako ústredný príbeh), Čo príde → kap. 39; AI 28-10 Glomar prijatá.
- 2026-11-27 kap. 28 napísaná: rešerš (Azorian, SOSUS, Ivy Bells, Pelton, Toshiba, Nord Stream k 27. 11. 2026, Balticconnector, Yi Peng 3, Eagle S), stránky [[technika/sosus]], [[pripady/k-129-azorian]], [[pripady/ivy-bells]], [[pripady/nord-stream-2022]], [[pripady/baltske-kable]], tri mapy; kontrola drift a opakovaní; kniha 471 strán bez varovaní.
- 2026-11-27 kap. 28: štyri fotky od autora (Glomar, Halibut, lofargram, mangánová hruda); AI 28-10 nahradená skutočnou fotkou.
- 2026-11-27 kap. 28: fotky K-129 a pracoviska SOSUS; AI 28-12 nahradená skutočnou fotkou.
- 2026-11-28 kap. 29: plán schválený (scéna Olson, Bourne, psychotronika, 6 podkapitol); AI 29-10 – 29-12 od autora.
- 2026-11-28 kap. 29 napísaná: rešerš (MKUltra, Olson, Stargate a analýza CIA URDF-3, polygraf, Neubronner, Tacana, akustická mačka, NMMP, Hvaldimir, psychotronika a ŠtB – Rozhlas, Listy), stránky [[pripady/mkultra-olson]], [[pripady/stargate]], [[technika/polygraf]], [[pripady/zvierata-v-sluzbach]], [[pripady/psychotronika-cssr]], schéma detektora lži; drift a opakovania; kniha 485 strán bez varovaní.
- 2026-11-28 kap. 29: päť fotiek od autora zaradených; Pavlita menovaný (rozhodnutie autora).
- 2026-11-28 kap. 29: fotky delfína (Irak 2003) a Hvaldimira zaradené; kapitola uzavretá, čaká na posúdenie.
- 2026-11-28 kap. 30: plán schválený (scéna Markov, mená, Vrbětice, Navaľnyj, dva filmy); AI 30-10, 30-11 od autora.
- 2026-11-28 kap. 30 napísaná: rešerš (Markov – premlčanie 2013, Stašinskij, laboratórium, Litvinenko – Owen 2016 a ESĽP 2021, Skripaľ a správa o Sturgessovej 12/2025, Kim Čong-nam, Navaľnyj – epibatidín 2/2026, Vrbětice – NCOZ 4/2024), stránky [[pripady/jedy-sluzieb]], [[pripady/vrbetice-2014]], mapa Londýna; delenie Berezovsk-; kniha 499 strán bez varovaní. Časť V hotová.
- 2026-11-28 kap. 30: päť fotiek od autora zaradených (Stašinskij, Salisbury 2×, hrob Litvinenka, KLIA2); čaká nákres guľôčky.
- 2026-11-28 osnova: Slovensko po roku 1989 rozdelené na kap. 31 a 32, ďalšie kapitoly posunuté (Čo príde = 40); kap. 30: nákres guľôčky.
- 2026-11-28 kap. 31 a 32: plány schválené, AI 31-10, 31-11, 32-10, 32-11 od autora; Gorila – pravidlá menovania.
- 2026-11-28 kap. 31 napísaná (Únos do Hainburgu): rešerš ([[pripady/unos-kovac-1995]], [[pripady/remias-1996]], [[organizacie/sis]], [[pojmy/amnestia-abolicia]]), mapa okolia Bratislavy (nový nástroj osm_region.py, výrezy openstreetmap.fr), Časť VI v main.typ; stav súdu k 28. 11. 2026.
- 2026-11-28 kap. 31: štyri fotky od autora zaradené (Kováč, Hainburg, Lesná 1998, kríž Remiáš); autor upozornil na vynechanú kontrolu Časti V – čaká na pokyn.

## [2026-11-28] kontrola | Časť V (kap. 22 – 30): 7 rolí (8 kontrolórov), opravy A
- Kontrola sa spustila až po kap. 31 (vynechaná pripomienka; nové pravidlo v rozhodnutia.md). Limit API kontrolórov dvakrát prerušil, dobehli všetci. Správy wiki/kontroly/cast-5-*.md, prehľad [[kontroly/cast-5-prehlad]].
- Opravy A v ch18, ch22 – ch30 (asi 300 jazykových, fakty T-1, T-2/F-17, F-8, F-16, T-8 a ďalšie, objektivita, karty za odhalením, mosty bez ozveny), mapy 23.1 – 30.1 pregenerované (písmo ≥ 7 pt, orez), styl.typ (Na zamyslenie nedeliteľné, slovník, delenie), kredity, main.typ bez počítadiel, wiki (polygraf, sosus, corona, stargate, ivy-bells, nord-stream). Kniha 517 strán, bez varovaní.
- Body B (B1 – B11) čakajú na autora.
- 2026-11-28 Časť V – body B podľa autora (B1 – B11, B4 a B7 s úpravou, T-7 výhrada): Kuba a Jupitery, Osa, Mossad, mená, etalón 26, štylistická redakcia kap. 22 – 30 s tabuľkami v kap. 28, fakty, mapy, licencie. Kniha 519 strán, bez varovaní.
- 2026-11-28 kap. 32 napísaná (Gorila, únos Trinh Xuan Thanha cez Bratislavu, vízum pre Krasikova, Garbár, SIS 2016 – 2026); stránky [[pripady/gorila]], [[pripady/unos-thanh-2017]], [[pripady/rusi-sk-2020-2022]]. Kniha 527 strán, bez varovaní.
- 2026-11-28 kap. 32: štyri fotky od autora zaradené (Gorila, vládne lietadlo, Kleiner Tiergarten, SIS); hotel Pestana nepoužitý. Autor: v ďalších kapitolách sťahovať obrázky sám, autorovi posielať len to, čo sa nedá stiahnuť (nie ako pravidlo).
- 2026-11-28 kap. 33 napísaná (Klein a miestnosť 641A podľa jeho vyhlásenia, UKUSA a Päť očí, Echelon a EP 2001, Snowden v Hongkongu, PRISM/Upstream/Tempora, metadáta a súdy 2015 – 2021, povoľovanie odpočúvania v SR); mapa Päť očí, schéma rozdeľovača, 5 fotiek z Commons stiahnutých samostatne; stránky [[pripady/room-641a]], [[pripady/echelon]], [[pripady/snowden-2013]], [[organizacie/ukusa-paet-oci]], [[pojmy/metadata]], [[pramene/kap33-pramene]]; index doplnený aj o kap. 31 a 32. Kniha 545 strán, bez varovaní.
- 2026-11-28 kap. 34 napísaná podľa plánu (1A Athar, Medzitým Atta v Prahe, karta Balaví, 2 AI): varovania pred 11. septembrom, Tora Bora, kuriér, Chóst, Abbottábád, Afrídí; mapa Af-Pak, 4 fotky z Commons; stránky [[pripady/varovania-pred-11-septembrom]], [[pripady/abbottabad-2011]], [[pripady/chost-2009]], [[pripady/atta-praha]], [[pramene/kap34-pramene]]. Kniha 559 strán, bez varovaní.
- 2026-11-29 kap. 35 napísaná a preložená (plagát FBI poslal autor; kniha 571 strán, bez varovaní) podľa plánu (1B Sü v Belgicku, Medzitým obe – stanice a NÚKIB + APT31, karta Chin, schéma prieniku): MSS a mýtus zrniek piesku, sieť CIA 2010 – 2012, Aurora, 61398, OPM, Equifax, balón 2023, Volt a Salt Typhoon; mapa trasy balóna, schéma, fotky z Commons; stránky [[pripady/xu-ge-2018]], [[pripady/cina-kyber]], [[pripady/cina-agenti]], [[pramene/kap35-pramene]].
- 2026-11-29 kap. 36 napísaná podľa plánu (1A Mansúr, Medzitým Poľsko, karta Pegasus, schéma polohy, 2 AI): Pegasus a zero-click, Projekt Pegasus, Maďarsko, Poľsko, poloha, Strava, Pillar, EncroChat, Sky ECC, Anom; stránka [[pripady/pegasus]]. Kniha 581 strán, bez varovaní. Dve fotky z Commons čakajú na autora.
- 2026-11-29 kap. 36: kresby Mansúra a falošného vysielača od autora (EFF, CC BY 3.0, licencia overená cez API) zaradené; kniha 583 strán, bez varovaní.
- 2026-11-29 kap. 37 napísaná podľa plánu (1A Ulasen, Medzitým kataster, schéma Stuxnetu v S7 a karta, film Zero Days + seriál Zero Day; S7 podrobne): stránka [[pripady/kyberzbrane]]; fotka S7-300 z Commons (Ulli1105, CC BY-SA 2.5). Kniha 595 strán, bez varovaní.
- 2026-11-29 kap. 38 napísaná podľa plánu (1A Torez, 2B mená Čepiga a Miškin, Medzitým Vrbětice očami Bellingcatu, film Navaľnyj, mapa trasy Buku a schéma času podľa tieňa): stránka [[pripady/osint-bellingcat]]; fotky z Commons (Buk – Ajvol, voľné dielo; Higgins – Superbass, CC BY-SA 4.0), AI 38-10 a 38-11 od autora; v kap. 30 opravený zdvojený prívlastok pri Navaľnom. Kniha 609 strán, bez varovaní.
- 2026-11-29 kap. 39 napísaná podľa plánu (1A Olenja, Medzitým Voice of Europe, kniha The New Nobility, Beseda ako nepotvrdená správa, mapa + schéma + karta pri Pavučine): stránka [[pripady/ukrajina-rozviedky]]; fotky z Commons (Burns – CIA, voľné dielo; Olenja – SBU, CC BY 4.0), AI 39-10 a 39-11 od autora; nastroje/mapy.py kreslí Krym ako súčasť Ukrajiny. Kniha 623 strán, bez varovaní.
- 2026-11-29 kap. 40 a Epilóg napísané podľa plánu (1A Arup, Medzitým Šimečka–Tódová, dlhší rámček Mission: Impossible, AI ako útočník v dvoch podkapitolách vrátane správy Anthropicu, epilóg ako nečíslovaná kapitola): stránka [[pripady/co-pride]], schéma kvantového zlomu, AI 40-10 a 40-11 od autora, fotky z Commons nedostupné; do styl.typ pridané nedeliteľné mená (Anthropic, Bellingcat, Higgins, Grozev, Rubio, Gidney, LAMEHUG, Tódová, Šimečka). Kniha 637 strán, bez varovaní. Časť VI hotová – pripomenúť kontrolu siedmimi rolami.
- 2026-11-30 kontrola Časti VI (7 rolí, 9 kontrolórov, asi 660 nálezov): jasné opravy urobené v kap. 31 – 40 a Epilógu (5 opravárov), mapy 31.1, 33.1, 34.1, 35.1, 38.1, 39.1 prekreslené, delenie mien v styl.typ, opravy wiki; prehľad a body B v [[kontroly/cast-6-prehlad]]. Kniha 639 strán, bez varovaní. Čaká na rozhodnutia autora B1 – B12.
- 2026-11-30 kontrola Časti VI – body B vykonané podľa rozhodnutí autora (úvody kap. 31 – 40 bez šablóny, druhá strana pri Ukrajine a v kap. 33 – 38, Gorila – Ústavný súd 2012, kap. 40 a Epilóg, Kašmír, odkazové heslá). Kniha 641 strán, bez varovaní. Časť VI uzavretá; do budúcna mapy a schémy čitateľné aj čiernobielo (EPUB).
- 2026-11-30 porovnanie štýlu A (kap. 1 – 4) a F (kap. 31 – 40, Epilóg) – tri pohľady, len analýza: [[kontroly/styl-porovnanie-2026-11-30]].
- 2026-11-30 štýlová redakcia Časti VI: redakčné listy kap. 31 – 40 a prehľad ťahov naprieč kapitolami ([[kontroly/redakcia-6/prehlad]]); doplnky k drift 5 a 7 (krátka veta ako kĺb a poctivé „nevieme“ nie sú chyba). Čaká na schválenie autorom.
- 2026-11-30 štýlová redakcia kap. 31 (podľa [[kontroly/redakcia-6/kap-31]]): scéna bez dňa v týždni, výhrada k prameňu ako myšlienka, Svěchotovo priznanie samostatne, tabuľka 31.1 Tridsať rokov bez rozsudku, nová úvaha na konci; čísel v hlavnom texte o tretinu menej, dĺžka takmer rovnaká. Kniha 643 strán, bez varovaní.
- 2026-11-30 štýlová redakcia kap. 32 (podľa [[kontroly/redakcia-6/kap-32]]): os kapitoly „čo štát urobí s tým, čo vie“, Gorila zhustená, výhrada k prameňu pri Thanhovi, bez refrénu beztrestnosti, tabuľka 32.1 Riaditelia SIS; Slovensko a Berlín v styl.typ bez delenia. Kniha 643 strán.
- 2026-11-30 štýlová redakcia kap. 39 (podľa [[kontroly/redakcia-6/kap-39]]): výhrady k prameňom s motívom (piate oddelenie FSB, Baza), Makijivka, prestavaná časť o sabotážach v Európe (metóda pred prípadmi), tabuľka 39.1 Vybrané sabotáže v Európe (pribudol požiar v rumunskej zbrojovke Carfil z wiki). Kniha 643 strán.
- 2026-11-30 štýlová redakcia kap. 33 (podľa [[kontroly/redakcia-6/kap-33]]): menej dátumov pri Kleinovi, súdy po Snowdenovi v jednom odseku, Rusko a Čína samostatne. Kniha 641 strán.
- 2026-11-30 štýlová redakcia kap. 34: scéna bez dňa v týždni a bez „nevedel, že“, upútavka nahradená otázkou, vypustená formulka „dodnes nepovedala“.
- 2026-11-30 štýlová redakcia kap. 37: scéna bez „netušil“, upútavka bez náznaku katastra, WannaCry s pointou, deň v týždni preč, refrén beztrestnosti nahradený úvahou o pripisovaní útokov; WannaCry v styl.typ bez delenia.
- 2026-11-30 štýlová redakcia kap. 35: dni v týždni preč (scéna, Billings, zostrelenie), upútavka bez výpočtu a náznaku, mapa balóna presunutá do časti Balón, konce r. 128, 132, 134 prestavané.
- 2026-11-30 štýlová redakcia kap. 36: scéna bez dňa v týždni, kratšia upútavka, NSO bez heslového vstupu, súdy v chronologickom poradí s koncom zákazom útokov.
- 2026-11-30 štýlová redakcia kap. 38: scéna bez dňa v týždni a bez „nevedeli“, upútavka bez náznaku, jeden komparzista menej, FBIS, JIT a Haag bez holých koncov, refrén beztrestnosti preč, pointy r. 149 a 157 prestavané.
- 2026-11-30 štýlová redakcia kap. 40 (pointa r. 39, téza r. 120) a kontrola opakovaní naprieč Časťou VI; redakcia Časti VI hotová. Kniha 641 strán, bez varovaní.
- 2026-11-30 súvislé čítanie Časti VI po redakcii: 7 drobných opráv (dvojité „či“, nejasné „Jej“, slovosled pri obvinení dôstojníkov 74455, opakovanie „falošné zábery“, dvojitá vzťažná veta v scéne kap. 39, „už dávno predtým, skôr“, opakovanie „Ilegál… roky“ v kap. 40). Právna kontrola zmenených viet pri žijúcich ľuďoch bez nálezu.
- 2026-11-30 návrh kontroly celej knihy: [[kontroly/kniha-plan-kontroly]] (schémy a mapy čiernobielo, prílohy, pramene v texte – kap. 14 – 40 takmer bez citácií, súdržnosť, opakovania, aktuálnosť, sadzba, EPUB). Čaká na rozhodnutie autora.
- 2026-11-30 kontrola A (čiernobiele čítačky): schémy 26.10 a 40.3 opravené, mapy – tmavšie zvýraznenie, sivé trasy a popisy, čiarkobodkované trasy v 10.1 a 11.1; 37 máp pregenerovaných. Kniha 641 strán.
- 2026-11-30 kontrola B (prílohy): slovník (radenie GCHQ, odkazové heslo), riešenia úloh overené, licencie a popisy obrázkov úplné, tri popisy AI scén z legiend, predhovor zladený s hotovou knihou (40 kapitol, epilóg, pramene).
- 2026-11-30 kontrola D1 – D2: krížové odkazy a fakty naprieč knihou bez rozporov, prepis mien jednotný; doslovné opakovania v kap. 10, 26, 28, 33, 38 prepísané. Kniha 641 strán.
- 2026-11-30 kontrola C (pramene), ukážka kap. 14: 9 citácií v texte, 10 nových záznamov v literatura.bib, overenie v [[pramene/kap14-citacie]].
- 2026-12-01 Rozhodnutie autora: podoba citácií z ukážky kap. 14 schválená; odkaz na Rhodesa v texte vypustený.
- 2026-12-01 | Pramene C | kap. 21: 4 citácie (hellman1962, macdonald2001, singh2010, forsyth2015) → [[pramene/kap21-citacie]]; Časť IV hotová.
- 2026-12-02 | Pramene C | kap. 9 – 13: 14 citácií, 13 nových záznamov v Literatúre → [[pramene/kap09-13-citacie]]. Kniha 645 strán.
- 2026-12-02 | Pramene C | Časť II: kap. 8 + polmar1998; Crypto Museum rok 2015; kap. 5 – 7 bez zmeny. Úloha Časti III a II hotová.
- 2026-12-02 | Pramene C | Časť V: 28 citácií v kap. 22 – 25, 27 – 30, nová sekcia Literatúry → [[pramene/kap22-30-citacie]].
- 2026-12-02 | Pramene C | Časť VI: 26 citácií v kap. 31 – 40 (súdy, úradné správy, výskum) → [[pramene/kap31-40-citacie]]. Kontrola C hotová. Kniha 647 strán.
- 2026-12-02 | D3 | zoznam viet na poslednú kontrolu pred vydaním → [[kontroly/aktualnost-pred-vydanim]]; U-2 v kap. 27 opravené.
- 2026-12-02 | D4 sadzba | delenie mien, plávajúce mapy a rámčeky, str. 79 → [[kontroly/kniha-plan-kontroly]]. 645 strán.
- 2026-12-03 | EPUB | skúšobný EPUB kap. 9 a 26 (epub/), epubcheck bez chýb → [[kontroly/epub]].
- 2026-12-03 | EPUB | predložky (nezlomiteľná medzera), časti, Predhovor, Slovník; priebežný EPUB Časť I.
- 2026-12-03 | EPUB | Časť II: číslovanie úloh od 1 v každej kapitole (oprava), fotky max. 1600 px na výšku; čísla obrázkov a úloh zhodné s PDF.
- 2026-12-03 | EPUB | Časť III: 127 obrázkov a úlohy zhodné s PDF, epubcheck bez chýb (20,5 MB).
- 2026-12-03 | EPUB | Časť IV: 197 obrázkov, 11 úloh zhodných s PDF; epub/porovnaj.py.
- 2026-12-03 | EPUB | celá kniha (Časti I – VI, Epilóg), 36,7 MB, epubcheck bez chýb; čísla obrázkov, úloh a citácií zhodné s PDF → [[kontroly/epub]].
