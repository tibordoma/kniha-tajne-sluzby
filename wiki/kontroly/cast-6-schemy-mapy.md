# Kontrola Časti VI – schémy a mapy

Nezávislá kontrola Časti VI (kap. 31 – 40), 2026-11-29/30. Rola: schémy a mapy (kód SM).

Metóda: Kópie šiestich mapových skriptov a `nastroje/mapy.py` som spustil v scratchpade (`python3 -I -B`). SVG z kap. 31 a 39 sú zhodné so súbormi v `typst/obrazky`. SVG 33-06, 34-01, 35-01 a 38-01 vznikli pred zmenou `mapy.py` z 29. 11. (Krym), ale vykreslené pri 300 dpi sa od nových nelíšia ani v jednom pixeli (pozri SM-26). V PDF (`kontrola6-kniha.pdf`) majú všetky mapy šírku 16,00 cm a mierku 1,00, takže písmo v mape má v knihe tú veľkosť, ktorú nastavuje skript (text je uložený ako krivky). Písmo schém som zmeral cez pdfplumber. Strany PDF (150 dpi) a náhľady máp (300 dpi) som prezrel. Polohy bodov som porovnal s prameňmi v `raw/pramene` a s výrezom OSM. Križovatku Karloveská – Botanická som vypočítal z `raw/mapy/osm/bratislava-okolie.geojson`. Geometriu Slnka v schéme 38.4 som prepočítal.

Návrhy: upravené kópie skriptov sú v `scratchpad/kontrola6/mapy/navrh/nastroje/`, náhľady PNG v `navrh/nahlady/`, SVG v `navrh/typst/obrazky/` a rozdiel oproti repozitáru v `navrh/zmeny-skriptov.diff`. Náhľady vyrába `scratchpad/kontrola6/mapy/nahlad.py` a súradnice v pixeloch `pix.py`. Kópie súčasného stavu sú v `kopia/` a strany PDF v `strany/`. Schémy som neprekladal (typst v prostredí nie je), opravy schém sú preto len v texte správy. Do projektu som okrem tejto správy nič nezapísal.

## Veľkosť písma (vysadené v PDF)
| prvok | najmenšie (pt) | 7 pt? |
|---|---|---|
| 31.1 okolie Bratislavy (OSM) | 7,5 | áno |
| 33.1 Päť očí | 7,5 | áno |
| 33.3 rozdeľovač (schéma) | 8,57 | áno |
| 34.1 Afganistan a Pakistan | 7,5 | áno |
| 35.1 trasa balóna | **6,5** („z ostrova Chaj-nan (Čína)“) | **nie** |
| 35.2 prienik do siete (schéma) | 8,57 | áno |
| 36.4 poloha telefónu (schéma) | 8,57 | áno |
| 37.3 Stuxnet v S7 (schéma) | 8,57 | áno |
| 38.1 trasa Buku | 7,5 | áno |
| 38.4 čas podľa tieňa (schéma) | 8,57 | áno |
| 39.1 Pavučina | 7,0 („UKRAJINA“) | áno, na hranici |
| 39.4 Pavučina (schéma) | 8,57 | áno |
| 40.3 kvantový počítač (schéma) | 8,57 | áno |

V návrhoch nič neklesne pod 7 pt („UKRAJINA“ má 7,5 pt).

## Nálezy

### Schémy

[SM-1] Kap. 33, obr. 33.3 | „*miestnosť 641A* (6. poschodie, prístup len s previerkou NSA)“ (ch33-schemy.typ r. 54) | Nadpis presahuje čiarkovaný rámik miestnosti asi o 1 cm (v PDF „…previerkou NSA)“ vytŕča za pravú stranu, s. 487). Rámik má šírku 6,0 cm, text okolo 6,9 cm | chyba | jasná oprava | r. 53: `rect(width: 7.1cm, …)` (rámik od 3,2 po 10,3 cm sa do škatule 12,4 cm zmestí). Iná možnosť je kratší text „*miestnosť 641A* (6. posch., len s previerkou NSA)“.

[SM-2] Kap. 37, obr. 37.3 | „Stuxnet útočí, len ak nájde meniče Vacon alebo Fararo \ Paya a motory v pásme 807 – 1 210 Hz, \ v akom sa točia plynové centrifúgy“ (ch37-schemy.typ r. 53) | Prvý riadok je dlhší ako rámik, preto sa zalomí. Vznikne riadok s jediným slovom „Fararo“ a meno firmy sa roztrhne na dva riadky. Štyri riadky sa do rámika vysokého 1,2 cm sotva zmestia a posledný sa dotýka okraja (s. 536) | chyba | jasná oprava | `[Stuxnet útočí, len ak nájde meniče Vacon alebo \ Fararo Paya a motory v pásme 807 – 1 210 Hz, \ v akom sa točia plynové centrifúgy]`

[SM-3] Kap. 40, obr. 40.3 | „[dnes: protivník \ zachytí a uloží \ zašifrované správy]“ (ch40-schemy.typ r. 51) | Tretí riadok troch popisov leží na osi času: čiaru a bod prečiarkujú slová „zašifrované“ a „naraz“ (s. 576) | chyba | jasná oprava | Os a body posunúť o 0,25 cm nižšie: r. 49 `4.3cm` → `4.55cm` (oba konce), r. 50 `_sipka(11.8, 4.55, 12.3, 4.55, siva)`, r. 52 `_na(x - 0.1, 4.45, circle(…))`. Rámik „obrana“ (y = 5,0) ostáva.

[SM-4] Kap. 40, obr. 40.3 | „a odomkol by všetko“ (ch40-schemy.typ r. 46) | Zavádza. Shorov algoritmus láme šifry s verejným kľúčom (RSA, eliptické krivky), nie symetrické šifry, ako je AES. Tie Groverov algoritmus len oslabuje a stačí dlhší kľúč. Text kapitoly hovorí správne o „šifrovaní verejným kľúčom“ | odporúčanie | jasná oprava | „…$p$ a $q$ by našiel rýchlo \ a odomkol by správy chránené týmto spôsobom“.

[SM-5] Kap. 36, obr. 36.4 | „a prezradí svoje číslo a identitu“ (ch36-schemy.typ r. 63) | Falošný vysielač získa IMSI (identitu SIM) a IMEI (prístroj), nie telefónne číslo. To sa v sieti pri prihlásení neposiela. Text kapitoly (ch36.typ r. 79) píše správne „prezradia svoje identifikačné čísla“ | odporúčanie | jasná oprava | „a prezradí identifikačné čísla \ SIM karty a prístroja“.

[SM-6] Kap. 37, obr. 37.3 | „bežne asi 1 064 Hz (63 000 ot./min)“ (ch37-schemy.typ r. 59) | 1 064 Hz × 60 = 63 840 ot./min, zaokrúhlené je to 64 000. Ostatné prepočty sedia: 1 410 Hz = 84 600 a 2 Hz = 120 ot./min | drobnosť | jasná oprava | „bežne asi 1 064 Hz (asi 64 000 ot./min)“.

[SM-7] Kap. 40, obr. 40.3 | „musí prejsť na ne už dnes“ (ch40-schemy.typ r. 55) | Ručný zlom riadka v rámiku „obrana“ nechá na treťom riadku osamotené slovo „dnes“ | drobnosť | jasná oprava | Zlom ` \ ` presunúť za „(napr. mriežky),“ → „…(napr. mriežky), \ USA ich prijali ako štandard v auguste 2024; kto chce chrániť tajomstvo na desaťročia, \ musí prejsť na ne už dnes“, alebo ho vypustiť a nechať sadzbu zalomiť sama.

[SM-8] Kap. 39, obr. 39.4 a mapa 39.1 | „*kamión s „mobilným domčekom“*“ (ch39-schemy.typ r. 48); v skripte mapy legenda „cesta kamiónov s dronmi (schematicky)“ | Text, popisky aj karta prístroja píšu všade „nákladiak“ a „drevené prenosné domčeky“. Schéma a legenda mapy majú „kamión“ a domček v úvodzovkách | drobnosť | jasná oprava | Schéma: „*nákladiak s dreveným domčekom*“, legenda mapy: „cesta nákladiakov s dronmi (schematicky)“ (je v návrhu).

[SM-9] Kap. 38, obr. 38.4 | „Hodnoty platia pre 48° severnej šírky v polovici júla, časy sú miestne.“ (ch38.typ r. 96) | Geometria je správna. Výška Slnka na poludnie je 63°, tri hodiny pred poludním a po ňom 45° pri azimute 111° a 249°. Tiene 1 m a 2 m pri stĺpe vysokom 2 m sú nakreslené v mierke. Hodiny 9:30, 12:30 a 15:30 však nie sú „miestny“ slnečný čas (v ňom by poludnie bolo o 12:00), ale čas na hodinkách na Donbase (UTC+3). Pravé poludnie na 38,6° v. d. nastalo v polovici júla asi o 12:32 UTC+3 | odporúčanie | jasná oprava | „…v polovici júla, časy sú podľa vtedajších hodín na Donbase (UTC+3).“

[SM-10] Kap. 38, obr. 38.4 | „[na poludnie \ (na sever)]“ (ch38-schemy.typ r. 59) | V rámiku širokom 1,2 cm sa popis zalomí na tri riadky „na / poludnie / (na sever)“, kým ostatné dva popisy tieňa majú dva riadky | drobnosť | jasná oprava | `box(width: 1.6cm, …)` a `_na(x0 - 0.8, y0 - 1.6, …)`.

[SM-11] Kap. 35, obr. 35.2 | „(pri Equifaxe 34 \ v 20 krajinách)“ (ch35-schemy.typ r. 57) | Obžaloba ministerstva spravodlivosti USA (10. 2. 2020) uvádza „approximately 34 servers located in nearly 20 countries“, teda „takmer 20“. Wiki (pripady/cina-kyber) má „34 serverov v 20 krajinách“. Overené podľa pamäti, nie z prameňa v raw/ | drobnosť | na rozhodnutie autora (overiť) | „(pri Equifaxe 34 \ v takmer 20 krajinách)“.

### Mapy

[SM-12] Kap. 31, mapa 31.1 | v skripte `m.nazov(16.975, 48.210, "Rakúsko", …)`, popiska „Okolie Bratislavy: Svätý Jur…“ | Nápis „RAKÚSKO“ stojí z väčšej časti na slovenskom brehu Moravy, nad Devínskou Novou Vsou. Hranica (bodkočiarkovaná) ho pretína pri písmene „A“ (s. 463). Čitateľ ho priradí k Záhoriu | chyba | jasná oprava | `m.nazov(16.995, 48.098, "Rakúsko", …)` – na juh od Dunaja medzi Hainburg a hranicu pri Petržalke. Náhľad: navrh/nahlady/31-01-mapa-unos.png.

[SM-13] Kap. 31, mapa 31.1 | v skripte `m.nazov(17.125, 48.160, "Bratislava", …)` | Prerušovanú trasu zo Svätého Jura do Petržalky prečiarkuje nápis „BRATISLAVA“ pri písmenách „VA“ | drobnosť | jasná oprava | `m.nazov(17.10, 48.170, "Bratislava", …)` (v návrhu).

[SM-14] Kap. 33, mapa 33.1 | „Päť očí: štáty dohody UKUSA (zvýraznené), centrály NSA vo Fort Meade a GCHQ v Cheltenhame…“ (ch33.typ r. 25) | Tri britské body (Cheltenham, Menwith Hill, Bude) ležia v mierke sveta 2 až 3 mm od seba a prekrývajú sa. Veľký červený bod Cheltenhamu, jednej z dvoch centrál v popiske, prekrývajú body Bude a Menwith Hill, lebo sa kreslia po ňom. Popis „Bude“ visí pod popisom Cheltenhamu nad oceánom a nedá sa určiť, ktorý bod je ktorý | chyba | jasná oprava | Výrez Británie v ľavom dolnom rohu (prázdny južný Pacifik) s tromi stanicami 7,5 pt a rámik okolo Británie na hlavnej mape. „Tichý oceán“ posunúť na (-128; 5). Je to v návrhu: navrh/nahlady/33-06-mapa-paet-oci.png.

[SM-15] Kap. 33, mapa 33.1 | Na spodnom okraji ležia útržky Antarktídy s vodorovným „rovným pobrežím“. Je to okraj výrezu `orez` na 70° j. š. a pôsobí ako chyba kresby | drobnosť | jasná oprava | `m.orez = box(-180, -58, 180, 89)` pred `podklad` (v návrhu).

[SM-16] Kap. 34, mapa 34.1 | „Afganistan a Pakistan: Tora Bora…“ (ch34.typ r. 24) | Zvýraznený Pakistan zahŕňa aj Gilgit-Baltistan a Azad Kašmír. Línia kontroly s Indiou je nakreslená rovnako ako riadna štátna hranica a sporné územie nie je nijako označené. Abbottábád leží asi 30 km od Azad Kašmíru, takže hranica je priamo pri hlavnom bode mapy. Pri Kryme kniha od 29. 11. kreslí uznané hranice, pri Kašmíre nie je vyznačené nič | odporúčanie | na rozhodnutie autora | Líniu kontroly kresliť prerušovane (hranica PAK – IND severne od 32,5° s. š. z Natural Earth) a pridať sivý popis „Kašmír (sporné územie)“ 7 pt. Je to v návrhu (navrh/nahlady/34-01-mapa-afpak.png). Inak aspoň do popisky „Hranice v Kašmíre podľa skutočného stavu (línia kontroly).“

[SM-17] Kap. 34, mapa 34.1 | v skripte `m.bod(73.242, 34.169, "Abbottábád\n(2. 5. 2011)", dx=8, dy=4, …)` | Popis hlavného bodu mapy leží z väčšej časti za líniou kontroly, na území Indiou spravovaného Kašmíru. Čiara hranice ho pretína pri „d“ a pri „2011“ | odporúčanie | jasná oprava | `dx=-4, dy=17, ha="right"` – nad trasou, celý v Pakistane (v návrhu).

[SM-18] Kap. 34, mapa 34.1 | v skripte `m.rieky(["Indus", "Kabul"])` | Rieka „Kabul“ v `ne_50m_rivers_lake_centerlines` nie je, preto sa nekreslí. Je to mŕtvy kód, mapa je inak v poriadku | drobnosť | jasná oprava | `m.rieky(["Indus"])`, alebo Kábul doplniť z `ne_10m_rivers_lake_centerlines`, ak tam je.

[SM-19] Kap. 35, mapa 35.1 | v skripte `m.nazov(-164, 44.5, "z ostrova Chaj-nan\n(Čína)", velkost=6.5, …)` | Písmo 6,5 pt je pod hranicou 7 pt | chyba | jasná oprava | `velkost=7` (v návrhu).

[SM-20] Kap. 35, mapa 35.1 | „nad Montanou s raketovou základňou Malmstrom“ (ch35.typ r. 25) | Popis „Malmstrom (jadrové rakety)“ leží celý v Kanade nad 49. rovnobežkou a hranica USA – Kanada ho pretína v slove „rakety“. Popis „Idaho (31. 1.)“ leží nad pobrežím Washingtonu a čiara pobrežia ho pretína | odporúčanie | jasná oprava | Malmstrom: `dx=3, dy=-26, ha="center"` (pod trasou v Montane), Idaho: `"Idaho\n(31. 1.)", dx=-5, dy=-11, ha="right"` (v návrhu).

[SM-21] Kap. 38, mapa 38.1 | v skripte legenda `("18. 7. 2014, späť do Ruska", CERVENA, (0, (4, 2.5)))` | Mapa má tri druhy čiar, legenda len dva. Tmavá bodkovaná šípka z Luhanska k hranici v legende chýba. Červený prerušovaný úsek Snižne – Luhansk legenda opisuje ako „späť do Ruska“, hoci končí v Luhansku a prebehol v noci zo 17. na 18. 7. | odporúčanie | jasná oprava | Legenda: „17. 7. 2014 (podľa fotografií a videí)“, „v noci na 18. 7. 2014 do Luhanska“, „potom do Ruska (smer, presná cesta neznáma)“ (v návrhu).

[SM-22] Kap. 38, mapa 38.1 | Miestna mapa (asi 200 × 130 km) nemá mierku. Text pritom pracuje so vzdialenosťami („tridsaťšesť kilometrov ďalej na východ“, „šesť kilometrov južne od Snižného“) | odporúčanie | jasná oprava | Grafická mierka 20 km vľavo dole. Overil som ju na vzdialenosti Doneck – Zuhres (35 km). Je to v návrhu.

[SM-23] Kap. 38, mapa 38.1 | v skripte `m.bod(38.77, 48.03, "Snižne\n(asi 13:30)", dx=8, dy=6)` | Prerušovaná čiara do Luhanska prečiarkuje začiatok slova „Snižne“. Po úprave legendy (SM-21) by do väčšej legendy narážal popis „Luhansk“ | drobnosť | jasná oprava | `"Snižne (asi 13:30)", dx=9, dy=-1`, Luhansk `dx=-16, dy=-12, ha="right"` (v návrhu).

[SM-24] Kap. 38, mapa 38.1 | „Časy sú odhadnuté podľa tieňov.“ (ch38.typ r. 84) | Platí to pre Doneck, Torez a Snižne. Čas odpálenia 16:20 na mape pochádza zo záznamov letu (strata spojenia o 13:20 UTC), nie z tieňov | drobnosť | jasná oprava | „Časy prejazdov sú odhadnuté podľa tieňov, čas odpálenia podľa záznamov letu.“

[SM-25] Kap. 39, mapa 39.1 | v skripte `((40.98, 57.06), "Ivanovo-Severnyj", 2, 11, "left")`, `((39.57, 54.64), "Ďagilevo", 4, -12, "left")`, `m.nazov(34.5, 49.2, "UKRAJINA", velkost=7, …)` | Trasa do Olenje prečiarkuje „Ivanovo-Severnyj“ a trasa do Ďagileva koniec popisu „Ďagilevo“. „UKRAJINA“ má len 7 pt a východnú hranicu Ukrajiny pretína pri „N“ | drobnosť | jasná oprava | Ivanovo `-4, 11, "right"`, Ďagilevo `0, -11, "center"`, „UKRAJINA“ (30,6; 48,7) 7,5 pt, Kyjev `dx=-6, dy=4, ha="right"` (v návrhu).

[SM-26] nastroje/mapy.py, funkcia `krajiny()` | `box(32.3, 44.2, 36.66, 46.25)` | Obdĺžnik na výrez Krymu siaha až po 36,66° v. d. a zachytí aj západný cíp Tamanského polostrova (ruská pevnina, 36,62 – 36,66° v. d., asi 20 km²). Ten sa potom kreslí ako Ukrajina a v Rusku zostane rovný zvislý rez. Pri dnešných mierkach to nevidno, ale pri podrobnejšej mape by vznikla chyba. Krym siaha najďalej po 36,575° v. d. | odporúčanie | jasná oprava | `box(32.3, 44.2, 36.60, 46.25)` (v návrhu, overené: Krym celý, Taman celý v Rusku).

[SM-27] SVG 33-06, 34-01, 35-01, 38-01 | Súbory vznikli pred zmenou `mapy.py` z 29. 11. a v SVG sa líšia (tvar polygónov RUS/UKR). Po vykreslení pri 300 dpi je rozdiel nulový: na mapách 34, 35 a 38 Krym nie je a na mape 33.1 ho celý zakrýva svetlý lem popisu „Bad Aibling“. Stránka kap. 39 vraví „staršie mapy sa nemenili“, kniha je teda vizuálne jednotná | drobnosť | jasná oprava | Pri najbližšom preklade skripty spustiť nanovo, aby sa SVG zhodovali so skriptmi. Popis „Bad Aibling“ by mohol ísť doľava (`dx=-6, ha="right"`), aby nezakrýval Čierne more.

[SM-28] Popisky máp 38.1 a 39.1 | „Zjednodušené, polohy približné. Podklad: Natural Earth]“ (ch38.typ), „Podklad: Natural Earth, Krym ako súčasť Ukrajiny]“ (ch39.typ) | Ostatné mapy Časti VI majú „Podklad: Natural Earth, voľné dielo“ | drobnosť | jasná oprava | „Podklad: Natural Earth, voľné dielo“, pri 39.1 „Podklad: Natural Earth, voľné dielo; Krym ako súčasť Ukrajiny“.

### Čiernobiela tlač

[SM-29] Všetky mapy a schémy Časti VI | Zvýraznený štát (`ZVYRAZNENIE` #F3DEDC) a ostatná súš (`SUS` #ECE7DF) majú v odtieňoch sivej jas 228 a 232. V čiernobielej tlači sa líšia len tmavým obrysom, napríklad Pakistan na 34.1 alebo Ukrajina na 38.1. V schémach je „červený“ rámik (`p.lighten(90%)`, jas asi 237, obrys #A51F24 s jasom 72) od „sivého“ (`luma(240)`, obrys `luma(90)`) v čiernobielom prakticky na nerozoznanie. Na 37.3 tým zaniká rozdiel medzi časťami, ktoré Stuxnet ovládol, a legitímnymi. Na 40.3 zaniká rozdiel bežný a kvantový počítač a na 39.4 rozdiel medzi ukrajinskou a ruskou stranou riadenia | odporúčanie | na rozhodnutie autora (len ak sa plánuje čiernobiele vydanie) | Mapy: `ZVYRAZNENIE = "#E9C9C6"` (jas asi 209). Schémy: plné rámiky `p.lighten(80%)` a hrubší obrys 1,1 pt, alebo nevyplnené rámiky s čiarkovaným obrysom. Trasy a body sa rozlišujú už teraz aj čiarou (plná, prerušovaná, bodkovaná) a tvarom (bod, krížik), to je dobré.

## Bez nálezu
- **Polohy (proti prameňom):** Svätý Jur, Petržalka, Hainburg. Križovatka Karloveská – Botanická vyšla z OSM presne (17,064; 48,1485), wiki/pripady/remias-1996. Fort Meade, Cheltenham, Menwith Hill, Bude, Bad Aibling, Ayios Nikolaos, Yakima, Sugar Grove, Misawa, Pine Gap, Geraldton, Waihopai, Folsom Street 611. Abbottábád (dom 34,169° s. š., 73,242° v. d.), Džalálábád, Bagram, Kábul, Tora Bora, Chóst, Péšávar, Islamabad, Kandahár. Trasa balóna (Aleuty 28. 1., Yukon 30. 1., Idaho 31. 1., Billings 1. 2., severozápadné Missouri 3. 2., Myrtle Beach 4. 2.) podľa wiki-en-2023_Chinese_balloon_incident. Doneck, Zuhres (35 km od Donecka, text „tridsaťšesť“), Torez, Snižne, pole pri Pervomajskom (asi 6 km južne od Snižného), Hrabove, Luhansk. Olenja, Ivanovo-Severnyj, Ďagilevo, Belaja, Ukrainka, Čeľabinsk. Geodetická vzdialenosť Belaja – Ukrajina je 4 295 km, text uvádza „4 300 km“.
- **Mierka 31.1:** 5 km som prepočítal a súhlasí (tmerc v metroch).
- **Krym:** Na mape 39.1 je Krym správne pri Ukrajine a hranica Krym – pevnina nevznikla (zjednotenie bez švu). Popiska to uvádza.
- **Schéma 38.4:** Výšky Slnka, azimuty, dĺžky tieňov, smer severu, strany ráno a popoludní aj čas poludnia (12:30 UTC+3) sedia.
- **Schéma 33.3:** Poschodia (rozdeľovač na 7., miestnosť 641A na 6.), Narus STA 6400 a jeden smer prevádzky (uvedený v popiske) sú v súlade s textom a Kleinovým vyhlásením.
- **Schéma 37.3:** s7otbxdx.dll a s7otbxsx.dll, OB1, Vacon a Fararo Paya, 807 – 1 210 Hz, 1 410 Hz, 2 Hz, 164 centrifúg, staršia verzia s S7-417 a 21 sekundami sú v súlade s textom (okrem SM-6).
- **Schéma 39.4:** asi 36 dronov v domčeku, ArduPilot, pilot pre každý dron, AI trénovaná na Tu-22M3 v Poltave, mobilná sieť ako odhad analytikov (s „(?)“ aj v popiske) a 18 mesiacov a 9 dní sú v súlade s textom a wiki-en-Operation_Spiderweb.
- **Schéma 40.3:** „vyše 600 číslic“ (RSA-2048 má 617 číslic) a štandard USA z augusta 2024 sedia.
- **Legendy:** Mapy s trasou ich majú (31.1 vysvetľuje prerušovanú čiaru popiska). Svetové a kontinentálne mapy mierku nepotrebujú.

## Súhrn
Spolu 29 nálezov: 6 chýb (SM-1, 2, 3, 12, 14, 19), 10 odporúčaní (SM-4, 5, 9, 16, 17, 20, 21, 22, 26, 29) a 13 drobností (SM-6, 7, 8, 10, 11, 13, 15, 18, 23, 24, 25, 27, 28). Na rozhodnutie autora sú SM-11, SM-16 a SM-29.

Najzávažnejšie:
1. **SM-14** – na mape Päť očí sa tri britské stanice prekrývajú a centrála GCHQ je zakrytá. Návrh je výrez Británie.
2. **SM-12** – „Rakúsko“ na mape 31.1 stojí na slovenskom území.
3. **SM-1, SM-2, SM-3** – sadzba schém: nadpis vytŕča z rámika (33.3), zle zalomený rámik (37.3), os času prečiarkuje popisy (40.3).
4. **SM-16/17** – Kašmír na mape 34.1 bez vyznačenia sporného územia a popis Abbottábádu za líniou kontroly.
5. **SM-19** – 6,5 pt na mape 35.1. Je to jediné písmo pod 7 pt v Časti VI.

Neoveril som: priebeh hranice Ukrajina – Rusko južne od Snižného v Natural Earth 1 : 50 m. Vzdialenosť pola pri Pervomajskom od hranice (na mape asi 13 km) môže byť v skutočnosti menšia a dáta 1 : 10 m s hranicami v raw/ nie sú. Neoveril som ani údaj „takmer 20 krajín“ pri Equifaxe (SM-11, z pamäti) a presné miesto, kde Buk 18. 7. prešiel do Ruska (na mape len smer). Upravené schémy som nemohol preložiť, lebo typst v prostredí nie je. Web som nepoužil.
