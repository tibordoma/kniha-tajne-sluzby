# Kontrola Časti V – štruktúra a sadzba

Nezávislá kontrola Časti V „Remeslo a technika“ (kap. 22 – 30, s. 327 – 452 v knihe, PDF 335 – 460), 2026-11-28. Zdroj: typst/kapitoly/ch22.typ – ch30.typ, styl.typ, main.typ a PDF kontrola5-kniha.pdf. Strany sa uvádzajú ako „kniha/PDF“ (PDF = kniha + 8). Projekt som nemenil a knihu som neprekladal: typst v prostredí nie je, takže všetko je overené len na dodanom PDF.

**V poriadku:**
- Kapitoly 22 – 30 začínajú na nepárnych stranách (329, 343, 355, 365, 375, 393, 409, 427, 441). Prázdne strany sú len ľavé strany pred kapitolou (342, 354, 374, 426) a strana za titulom časti (328).
- Poradie prvkov vo všetkých deviatich kapitolách: časová os, scéna, ilustrácia či fotografia k scéne, úvod, mapa (23, 26, 28, 30), minitoc, podkapitoly, záverečná podkapitola s mostom. Za mostom nasleduje len Na cestách, Na zamyslenie a Zhrnutie. Jediná výnimka je plávajúci obrázok v kap. 23 (S-14).
- Mosty 21 → 22 → … → 30 nadväzujú a most kap. 30 správne vedie na kap. 31 (únos 1995, Slovensko I). Odkaz „kapitola~24“ (kap. 22) sedí s osnovou. Odkaz na kapitolu o OSINT je bez čísla, takže ho posun čísel kapitol 31 – 40 nezasiahne. Spätné odkazy „v piatej / štrnástej / pätnástej / sedemnástej / osemnástej / devätnástej / dvadsiatej šiestej kapitole“ a „v kapitole o krtkoch / Berlíne / Moskve / verbovaní / špiónoch s perom“ obsahovo sedia. Výnimkou je kap. 26 → 18 (S-3).
- Všetkých 28 AI ilustrácií má popis „Ako to mohlo vyzerať: … Ilustrácia vytvorená umelou inteligenciou“. Ilustrácie v kap. 22 – 30 sú v pomere 16 : 9 (1672 × 941), v kap. 26 v pomere 3 : 2 podľa rozhodnutia z 18. 11. Počty AI ilustrácií (2 – 3 na kapitolu, v kap. 28 jedna) zodpovedajú rozhodnutiu z 20. 11.
- Licencie v popisoch sedia s údajmi na stránkach kapitol (wiki/kapitoly/kap-22 … kap-30) a s JSON 26-xx. „Foto:“ má všade dvojbodku (ostatné nejednotnosti sú v S-8).
- Mapy 23.1, 26.1 a 30.1 majú „Podklad: © prispievatelia OpenStreetMap (ODbL)“, mapy 27.1 a 27.2 „Podklad: Natural Earth, voľné dielo“. Nedostatok z Časti IV (S-1) sa tu neopakuje, odchýlka je len v kap. 28 (S-7).
- Obsah: všetkých 56 podkapitol 22.1 – 30.6 má správne strany. Zoznam máp a Zoznam obrázkov: všetkých 69 položiek Časti V má správne strany a nijaká položka nie je rozdelená cez stranu.
- Slovník: heslá z Časti V ukazujú na správne strany, okrem troch v S-19. V knihe nie sú duplicitné heslá (duplicity sú len v ukazka.typ, ktorý sa nekompiluje).
- V PDF nie sú jednopísmenové predložky na konci riadka, nijaké slovo sa nedelí na konci nepárnej strany, iniciály ani skratky sa neodtrhli od mena či čísla. Najmenšie písmo je 7,0 pt (časová os). Text v schémach sádzaných v Typste nie je menší ako 7 pt.
- Nedelia sa: ikonové rámčeky, karty, Medzitým, Osobnosť, Zhrnutie, minitoc ani úvodné scény. Výnimky sú v S-1 a S-2.
- Menovanie osôb (Montesová, Lonetree, Petersonová, Anschlagovci, Poeteray, Pavlita, Stašinskij, nemenovaní podozriví v Dubaji, Salisbury a Kuala Lumpur) zodpovedá rozhodnutiam z 25. – 28. 11. Dva filmové rámčeky v kap. 30 a dva Medzitým v kap. 27 sú podľa rozhodnutia.

## Nálezy

[S-1] Kap. 22 / s. 338 – 339 (PDF 346 – 347) | rámček Kniha a skutočnosť: Malá bubeníčka | rámček sa delí cez stranu (tri riadky na s. 338, zvyšok na s. 339) a s. 339 je z polovice prázdna, pretože sa za rámček nezmestil nedeliteľný, dlhý Medzitým o Stonehousovi | chyba | jasná oprava | v styl.typ dať `_fikcia-box` `breakable: false` (ako ikonové rámčeky), prípadne ukotviť Medzitým pred kniha-box alebo ho skrátiť

[S-2] Kap. 22 / s. 340 – 341 (PDF 348 – 349) a kap. 25 / s. 372 – 373 (PDF 380 – 381) | rámček Na zamyslenie | posledný riadok otázky (kap. 22: „tej istej práce? A zmenilo by sa…“; kap. 25: „„požičia“ totožnosť…“) sa preniesol na ďalšiu stranu nad Zhrnutie. `na-zamyslenie = ram.with(…)` a `ram` má `breakable: true` | chyba | jasná oprava | v styl.typ zabaliť na-zamyslenie do `block(breakable: false, …)` tak ako osobnost a zhrnutie. Rovnako sa môže rozdeliť pojem-box (v Časti V sa to zatiaľ nestalo).

[S-3] Kap. 26 / s. 390 (ch26.typ:214) | „Ako Štátna bezpečnosť odpočúvala byty disidentov a celé hotely, bude jednou z tém osemnástej kapitoly.“ | budúci čas pri kapitole, ktorá je v knihe skôr (pozostatok písania kap. 26 mimo poradia). Kap. 18 navyše o odpočúvaní ŠtB nepíše, odpočúvanie je v nej len vo filmovom rámčeku o Stasi | chyba | jasná oprava (veta) / na rozhodnutie autora (či doplniť tému do kap. 18) | vetu odkázať na Medzitým v kap. 23 (IV. správa SNB, odbor pre hotely a reštaurácie) alebo ju vypustiť

[S-4] Kap. 22 / s. 341, zhrnutie (ch22.typ:191) | „Novší prístup *RASCLS* sa namiesto slabín opiera…“ | skratka RASCLS sa v texte nevyskytuje, 22.6 hovorí len „Burkett preto navrhol skratku nahradiť inou“. Zhrnutie tak zavádza nový pojem. Na konci riadka je navyše nadbytočná medzera | chyba | jasná oprava | v 22.6 skratku pomenovať a rozpísať (vzájomnosť, autorita, vzácnosť, dôslednosť, sympatia, príklad iných), alebo v zhrnutí písať „Burkettov návrh“

[S-5] Karty až po odhalení | karta prezrádza odhalenie alebo koniec skôr, než ich rozpovie text: kap. 22 Walker (karta ch22:84 na s. 334 pred odsekom o udaní na s. 335), kap. 22 Montesová (ch22:113 pred zatknutím, spôsob odhalenia – kolega, kabelka – je len v karte), kap. 23 Tolkačov (ch23:74 na s. 348: Howard, Ames a poprava dve strany pred textom), kap. 28 karta prístroja Ivy Bells (ch28:166 „prezradil ho … Pelton“) a karta Pelton (ch28:183: Jurčenko a hlas) pred odsekom o odhalení, kap. 30 Stašinskij (ch30:62: útek a priznanie pred textom). Slabšie kap. 25 Howard: odhalenie je pred kartou, no pole „Ako skončil“ prezradí útek ešte pred odsekom o figuríne | chyba | jasná oprava | karty presunúť za odsek, v ktorom text odhalenie rozpovie: Walker za ch22:95, Montesová za :125, Tolkačov za ch23:89, Ivy Bells a Pelton za ch28:196, Stašinskij za ch30:75, Howard za ch25:80

[S-6] Kap. 22 / s. 340 – 341 (ch22.typ:172, 192) | „StB“ (česká podoba) 3× v Medzitým a v zhrnutí | kniha všade inde používa „ŠtB“ (jazyk.md, kap. 18, 23, 26) | chyba | jasná oprava

[S-7] Kap. 28 / mapy 28.1 – 28.3 (ch28.typ:24, 46, 204) | „Vlastná mapa, podklad Natural Earth“ | ostatné mapy majú „Podklad: Natural Earth, voľné dielo“ | drobnosť | jasná oprava | zjednotiť

[S-8] Kredity v popiskoch – nejednotné | (a) chýba „Foto:“: 26.5 „Fotografia z novín The New York Times …, voľné dielo“, 26.8 „Národný archív USA, voľné dielo“, 28.1 „Fotografia americkej vlády“, 28.2 „Americké námorníctvo, CC0“, 28.3 „Zdroj: Wikimedia Commons, CC0“ (bez autora), 28.4 „Fotografia CIA“, 28.5 „Americké námorníctvo“, 28.6 „Múzeum CIA“; (b) 29.2 (memorandum MKUltra) len „Voľné dielo“ bez pôvodcu; (c) 27.3 (C-119) „Foto: voľné dielo (CC0)“ bez autora | drobnosť | jasná oprava | jednotne „Foto: <autor či inštitúcia>, <licencia>“, pri dokumente „Dokument: CIA, voľné dielo“

[S-9] raw/licencie/ | JSON so záznamom licencie (stránka Commons, autor, licencia) existuje pre kap. 1 – 21 a 26. Pre fotografie kap. 22 – 25 a 27 – 30 (asi 31 súborov) chýba a licencie sú len v poznámkach na stránkach kapitol. Stránka kap-30 vedie 30-07 (gulôčka, RicHard-59) ešte ako „Čaká“, hoci obrázok je v texte. Pri 30-02 (Stašinskij, „neznámy autor, voľné dielo“) nie je zaznamenaný dôvod voľného diela | odporúčanie | jasná oprava | doplniť JSON z Commons ako pri predchádzajúcich častiach, aktualizovať kap-30 a overiť licenciu 30-02

[S-10] Nízke rozlíšenie pre tlač (ppi v sadzbe) | 28.3 lofargram 87 ppi (300 px), 30-02 Stašinskij v karte 95, 28.4 K-129 108, 28.2 pracovisko SOSUS 109, 27.3 C-119 114, 29.2 memorandum 120, 30-07 gulôčka 125, 22.7 Stonehouse 147 (len 240 × 300 px) | drobnosť | na rozhodnutie autora | ako S-16 Časti IV: väčšie zdroje alebo menšia sadzba

[S-11] Delenie slov | vlastné a cudzie mená: „Kronber-govej“ (s. 330), „Lincolns-hire“ (s. 357), „Lock-heed“ (s. 395), „Skri-paľovi“ (s. 451); delenie cez predponu či šev zloženého slova: „stoš-tyroch“ (s. 332), „neprez-radila“ (s. 349), „prek-vapenie“ a „nepos-trehnuteľne“ (s. 388), „vysokoš-kolského“ (s. 419), „psychot-roniky“ (s. 432) | drobnosť | jasná oprava | v predlozky-sk doplniť medzi nedeliteľné mená Kronberg, Lincolnshire, Lockheed, Skripaľ a do zoznamu delenia sto-šty-roch, ne-pre-zra-di-la, pre-kva-pe-nie, ne-po-streh-nu-teľ-ne, vy-so-ko-škol-ské-ho, psy-cho-tro-ni-ky

[S-12] Obrázky ďaleko od odkazu | obr. 30.3 (Litvinenkov hrob, s. 447) má jediný odkaz až v Na cestách na s. 452; mapa 27.2 (Kuba, s. 402) je za odkazom zo s. 400 až po otočení listu; mapa 28.1 (s. 411) je od odkazu v úvode na s. 409 tiež za otočením listu; v etalóne kap. 26 mapa 26.1 (s. 377, odkaz s. 375) a obr. 26.3 (s. 379, odkaz s. 377) | drobnosť | jasná oprava (30.3) / ponechať ostatné | pri 30.3 pridať odkaz v podkapitole 30.3 alebo obrázok ukotviť pri Na cestách; ostatné ukotviť bližšie, ak to sadzba dovolí

[S-13] Prázdne miesto pred nedeliteľnými rámčekmi | s. 339 (strana do 49 %, pozri S-1), s. 406 (text do 70 %, Medzitým Javor na s. 407), s. 449 (72 %, Medzitým Vrbětice na s. 450), s. 399 (64 %, Ako to fungovalo – Corona na s. 400), s. 363 (65 %, Zhrnutie na s. 364), s. 388 (66 %) | drobnosť | na rozhodnutie autora | dlhé Medzitým (kap. 22, 23, 24, 27, 30) skrátiť alebo ich ukotviť inde; pri ostatných stačí iné ukotvenie

[S-14] Kap. 23 / s. 352 (ch23.typ:129) | obr. 23.5 (Krasnolužský most 1908) je ukotvený za mostom, medzi poslednou vetou a Na cestách (drift 9) | drobnosť | jasná oprava | ukotviť pri prvej zmienke o moste (23.1 alebo 23.2); odkaz v Na cestách ostane

[S-15] Kap. 29 / s. 439 (ch29.typ:180) | kniha-box Ludlum (Bourne, Treadstone, mazanie pamäti) je v záverečnej podkapitole tesne pred mostom, hoci sa viaže k MKUltra a Cameronovi v 29.1 (drift 9) | odporúčanie | na rozhodnutie autora | presunúť do 29.1

[S-16] Kap. 25 – 30 / úvody | päť kapitol za sebou začína úvod rovnakou šablónou: „Táto kapitola je o … / rozpráva …“ a za ňou itinerár „Začneme … Potom … Napokon / A skončíme …“ (ch26:21, ch27:20, ch28:20, ch29:21, ch30:20; podobne ch25:20 „táto kapitola ich sleduje“). Ide o obdobu S-5 z Časti IV a drift 8 (číslovaná osnova) | odporúčanie | na rozhodnutie autora | úvody kap. 27 – 30 prepísať tak, aby vyrastali zo scény (kap. 26 je etalón)

[S-17] Kap. 28 → 29 | most kap. 28 ohlasuje belugu s postrojom z Petrohradu a úvod kap. 29 ju ohlasuje znova („Na konci kapitoly sa vrátime k beluge…“). Ide o ozvenu mostu (drift 11) | odporúčanie | na rozhodnutie autora | v úvode kap. 29 vetu vypustiť

[S-18] Kap. 28 a 29 / Na cestách | takmer doslovné opakovanie: „múzeum CIA … bežný návštevník sa nedostane, no časť zbierky ukazuje (agentúra) na svojom webe“ | drobnosť | jasná oprava | v kap. 29 skrátiť na „múzeum CIA v Langley“

[S-19] Slovník špióna | „ploštica“ a „odpočúvanie linky“ ukazujú na s. 383 (rámček je na s. 382), „glomarovská odpoveď“ na s. 419 (rámček je na s. 418). Pojem-box stojí na konci strany a neviditeľná značka #do-slovnika za ním sa prenesie na ďalšiu stranu | drobnosť | jasná oprava | v pojem-box dať do-slovnika pred ram; v ch26.typ:114 dať #do-slovnika("odpočúvanie linky") pred pojem-box

[S-20] Nedeliteľné medzery | ch27:206 „21 km“ (zhrnutie), ch27:210 „3 000 dolárov“ a ch29:196 „20 000 strán“ (inde v knihe „350~000“), ch26:158 popis „dôkaz č. 1“ | drobnosť | jasná oprava | 21~km, 3~000, 20~000, č.~1

[S-21] Kap. 24 / s. 361, karta prístroja Bodec (ch24:107) | pole „Ako ho odhalili“ obsahuje „nevzbudzoval pozornosť …; jeden kus vystavuje múzeum CIA“, čo nie je odhalenie | drobnosť | jasná oprava | pole vynechať a údaj presunúť do tela karty

[S-22] Odkazy na obrázky | bez odkazu v texte sú AI ilustrácie 22.1, 22.2, 23.1, 23.3, 24.1, 24.2, 24.5, 25.1 – 25.3, 26.1, 26.2, 26.6, 27.1, 28.7, 29.1, 29.3, 29.9, 30.1, 30.2 a fotografie 28.1 (Glomar) a 29.7 (snímky Neubronnerových holubov). Odkaz na 22.5 (policajná fotografia Montesovej z roku 2001) stojí pri vete „kolegovia jej hovorili ‚kráľovná Kuby‘“ | drobnosť | na rozhodnutie autora | rovnaké ako S-14 Časti IV; pri 22.5 odkaz presunúť k zatknutiu (ch22:125), 29.7 pridať k odkazu na 29.6

[S-23] Kap. 22 – 30 / Medzitým u nás | rámček je v 7 z 9 kapitol (22, 23, 24, 25, 27 dvakrát, 29, 30), hoci styl.typ ho opisuje ako výnimočný. Viaceré sú dlhé a nedeliteľné, čo spôsobuje medzery v S-13 | odporúčanie | na rozhodnutie autora | obdoba S-20 Časti IV

[S-24] Kap. 25 / s. 370 (ch25.typ:82) | podkapitola 25.3 končí jednovetovým odsekom „Howard použil proti FBI presne to, čo CIA vymyslela proti KGB, figurínu na sedadle a nahraný hlas…“ (odtrhnutá pointa, rozhodnutie z 18. 11.) | odporúčanie | na rozhodnutie autora | pripojiť k predchádzajúcemu odseku

[S-25] typst/obrazky | v typst/ sú nepoužité súbory 26-02-erb-replika.jpg, 28-10-glomar-ai.jpg a 28-12-sosus-ai.jpg (pri 28-10 a 28-12 je ponechanie podľa kap-28 zámer autora) | drobnosť | na rozhodnutie autora | ako S-24 Časti IV presunúť do raw/obrazky-stare

[S-26] main.typ | `#counter("part").update(4)` a `#counter(heading).update(25)` s komentárom o kap. 26 „mimo poradia“ už po dopísaní kap. 22 – 25 nemajú účinok | drobnosť | jasná oprava | riadky aj komentár odstrániť (číslovanie sa nezmení)

## Verdikt
Časť V je štrukturálne úplná a súvislá: poradie prvkov, mosty, Obsah, zoznamy aj označenie AI ilustrácií sedia. Chyby sú:
- rozdelené rámčeky (S-1, S-2),
- odkaz na kap. 18 v budúcom čase, ktorý vedie na tému, ktorú kap. 18 nemá (S-3),
- RASCLS v zhrnutí bez výkladu v texte (S-4),
- karty agentov pred odhalením v piatich kapitolách (S-5),
- „StB“ namiesto „ŠtB“ (S-6).

Jasné opravy sú S-7, S-8, S-11, S-12 (30.3), S-14, S-18 až S-21 a S-26. Licencie (S-9) treba doplniť do raw/licencie. Na rozhodnutie autora sú najmä S-13 a S-23 (dlhé Medzitým a medzery v sadzbe) a S-15 až S-17 (umiestnenie rámčekov, šablóna úvodov kap. 26 – 30, ozvena mostu 28 → 29).
