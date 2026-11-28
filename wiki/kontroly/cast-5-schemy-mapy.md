# Kontrola Časti V – schémy a mapy

Nezávislá kontrola Časti V (kap. 22 – 30), 2026-11-28. Rola: schémy, mapy a grafy.

Metóda: Kópie ôsmich skriptov som spustil v scratchpade (`python3 -I -B`). SVG sú zhodné so súbormi v `typst/obrazky` (líšia sa len náhodné ID `clip-path` a `marker` a dátum). V PDF majú všetky mapy šírku 453,54 pt, teda 16,00 cm, a mierka je 1,00. Písmo v mape preto má v PDF rovnakú veľkosť, akú má v skripte (text je uložený ako krivky). Písmo schém som zmeral cez pdfplumber. Strany PDF a výrezy (300 dpi) som prezrel.

Návrhy: upravené kópie skriptov sú v `scratchpad/kontrola5-mapy/navrh/nastroje/`, náhľady v `navrh/nahlady/*.png`, rozdiel oproti repozitáru v `navrh/zmeny-skriptov.diff`. Náhľady vyrába `scratchpad/kontrola5-mapy/nahlad.py`: spustí skript a uloží aj PNG. Kópie súčasného stavu sú v `kopia/`, výrezy z PDF vo `vyrezy/`. Do projektu som nič nezapísal.

## Veľkosť písma (vysadené v PDF)
| prvok | najmenšie (pt) | 7 pt? |
|---|---|---|
| 22.3 cyklus verbovania (schéma) | 9,35 | áno |
| 23.1 Moskva (OSM) | 7,0 (RIEKA MOSKVA) | áno, na hranici |
| 24.3 mikrobodka (schéma) | 9,35 | áno |
| 26.1 Moskva (OSM) | 7,0 (RIEKA MOSKVA) | áno, na hranici |
| 26.4 rezonátor (schéma) | 8,57 | áno |
| 26.7 Selectric (schéma) | 8,57 | áno |
| 26.10 laserový mikrofón (schéma) | 8,57 | áno |
| 27.1 let U-2 | 7,5 | áno |
| 27.2 Kuba, dolet rakiet | **6,5** (FLORIDA) | **nie** |
| 28.1 severný Pacifik | **5,5** (OCHOTSKÉ MORE), 6,5 (HAVAJSKÉ OSTROVY) | **nie** |
| 28.2 severný Atlantik | **6,5** (NÓRSKE MORE) | **nie** |
| 28.3 Baltské more | **5,5** (BALTICCONNECTOR, ESTLINK, BCS, BORNHOLM, GOTLAND), 6,5 (FÍNSKY ZÁLIV) | **nie** |
| 29.5 detektor lži (schéma) | 8,57 | áno |
| 30.1 Londýn (OSM) | **6,5** (COVENT GARDEN) | **nie** |

V návrhoch nič neklesne pod 7 pt.

## Nálezy

[SM-1] Mapa 28.3 Balt | Päť popisov má 5,5 pt a „Fínsky záliv“ 6,5 pt. Popis „Balticconnector 2023“ prečiarkuje Nord Stream aj čiara samotného kábla, „Bornholm“ prečiarkuje trasa Andromedy, „Gotland“ čiara BCS a „Fínsky záliv“ čiara Estlinku | chyba | jasná oprava | Popisy káblov 7 pt so svetlým lemom pri konci kábla na súši: „Balticconnector (2023)“ pri Inkoo, „Estlink 2 (2024)“ pri Porvoo, „BCS (2024)“ pri Šventoji. „Bornholm“ 7 pt naľavo od trasy Andromedy, „Christiansø“ vyššie (dx -5, dy 10), „Gotland“ (18,0; 57,15), „Fínsky záliv“ 7 pt (27,95; 59,97). Pozri navrh/nahlady/28-09-mapa-balt.png.

[SM-2] Mapa 28.1 Pacifik | „Ochotské more“ má 5,5 pt a leží na pobreží Sachalinu a Kamčatky, „Havajské ostrovy“ 6,5 pt | chyba | jasná oprava | „Ochotské\nmore“ 7 pt (150,2; 56,4), „Havajské ostrovy“ 7 pt.

[SM-3] Mapa 28.1 Pacifik | Výrez `orez` (lon 98 – 273) odreže súš: v ľavom hornom rohu vznikla falošná hranica ZSSR v tvare priamky a súš za ňou vyzerá ako more. Na Čukotke vidno šev na 180. poludníku, pretože časti Ruska sa kreslia zvlášť a dvakrát | chyba | jasná oprava | V `cez_poludnik` posunúť časti so zápornou dĺžkou o +360° a zlúčiť ich (`unary_union`), `m.orez = box(40, 0, 300, 89)`. Náhľad v navrh/.

[SM-4] Mapa 28.1 Pacifik | Popis „Long Beach“ prečiarkuje trasa lode Glomar Explorer | chyba | jasná oprava | `dx=5, dy=-8` (popis vpravo dole, na súši).

[SM-5] Mapa 27.1 U-2 | V pravom hornom rohu je diagonálna tmavá čiara. Je to okraj výrezu `orez` (114° v. d.), na ktorom sa zvýraznenie ZSSR odrezáva, a vyzerá ako hranica | chyba | jasná oprava | `m.orez = box(-40, 0, 200, 89)` pred podkladom.

[SM-6] Mapa 27.1 U-2 | Mapa roku 1960 ukazuje dnešné hranice: zjednotené Nemecko, Česko a Slovensko zvlášť, rozpadnutú Juhosláviu. Mapa 28.2 aj mapy Časti IV už majú dobový podklad | odporúčanie | jasná oprava | `m.podklad_dobovy(zvyraznit=["ZSSR"])`.

[SM-7] Mapa 27.1, text kap. 27 (r. 56) a wiki u2-powers-1960 | Uzavreté mesto pri Kyštyme sa v roku 1960 volalo Čeľabinsk-40, názov Čeľabinsk-65 nieslo až v rokoch 1966 – 1994. Prameň wiki-en-1960_U-2_incident používa neskorší názov spätne, raw/pramene/wiki-en-Soviet_atomic_bomb_project uvádza „Chelyabinsk-40, later Mayak“ | odporúčanie | na rozhodnutie autora | „Čeľabinsk-40 (dnes Ozjorsk)“, alebo ponechať a v texte vysvetliť.

[SM-8] Mapa 27.2 Kuba | „Florida“ má 6,5 pt a leží východne od polostrova, nad Bahamami | chyba | jasná oprava | 7 pt na polostrove pod popisom McCoy (-81,2; 27,0).

[SM-9] Mapa 27.2 Kuba | Popisy kruhov „SS-4…“ a „SS-5…“ nemajú svetlý lem a kružnica prečiarkuje ich prvé písmeno. Kružnica SS-4 pretína aj „Atlantický oceán“ a pobrežie Kuby pretína „Kuba“ | odporúčanie | jasná oprava | Popisy kruhov `xytext=(9, 2)` a `path_effects=HALO`. „Atlantický\noceán“ (-68,5; 30,8) vnútri kruhu, „Kuba“ (-80,9; 20,75) pod ostrovom.

[SM-10] Mapa 27.2 a popiska | Kruh SS-5 je len na mape, text rakety R-14/SS-5 nespomína. Podľa môjho poznania sa tieto rakety na Kubu pre karanténu nedostali a ich stanovištia sa stavali pri Guanajay a Remedios, nie pri San Cristóbale (z prameňa v raw/ som to neoveril; prameň potvrdzuje len tri stanovištia R-14) | odporúčanie | na rozhodnutie autora (overiť) | Popiska: „…SS-4 a SS-5 zo západu Kuby. Rakety SS-5 sa na ostrov pre karanténu nedostali.“

[SM-11] Mapa 28.2 Atlantik | „Nórske more“ má 6,5 pt a prečiarkuje ho trasa ponoriek. „Keflavík“ prečiarkuje trasa aj čiara GIUK, „Severomorsk“ trasa | chyba | jasná oprava | „Nórske\nmore“ 7 pt (4,5; 66,4). Schematickú trasu som posunul od Nórska: (-1; 70,3), (-10,5; 64,0). „Keflavík“ vľavo dole, „GIUK“ (-30; 58,5), „Severomorsk“ vpravo hore. Pozri náhľad.

[SM-12] Mapa 30.1 Londýn | „Covent Garden“ má 6,5 pt | chyba | jasná oprava | 7 pt, (-0,1245; 51,5125), bližšie k trhu.

[SM-13] Mapa 30.1 Londýn | Cez celý West End vedie prerušovaná „železnica“: je to tunel Elizabeth Line, otvorený v roku 2022, ktorý pri udalostiach z rokov 1978 a 2006 mätie | odporúčanie | jasná oprava | V skripte vyradiť `name == "Elizabeth Line"`, je to v návrhu. Do budúcna v `osm_vyrez.py` vynechávať `tunnel=yes`.

[SM-14] Mapa 30.1 Londýn a text kap. 30 (r. 9) | Bod „Waterloo Bridge“ stojí na severnom konci mosta. Bush House je od severného konca asi 300 m, takže autobus odtiaľ nedáva zmysel. Bežné opisy kladú zastávku na južný koniec mosta (Markov parkoval na South Bank). Text („prešiel… a na druhom konci mosta čakal“) a wiki-en-Georgi_Markov („walked across“) sú nejednoznačné | odporúčanie | na rozhodnutie autora (overiť v prameni) | Ak je zastávka na južnom konci, bod (-0,1150; 51,5065) a v texte „pri južnom konci mosta“.

[SM-15] Popisky máp 28.1 – 28.3 | Majú „Vlastná mapa, podklad Natural Earth“, ostatné mapy knihy „Podklad: Natural Earth, voľné dielo“ | drobnosť | jasná oprava | Zjednotiť.

[SM-16] Mapy 27.1, 28.1, 28.2 | Na 27.1 je „Sovietsky zväz“, na ostatných mapách knihy „ZSSR“. Na 28.1 a 28.2 je „ZSSR“ sivý, na 15.1 a 19.1 tmavočervený | drobnosť | jasná oprava | Všade „ZSSR“ s `farba=TMAVA`.

[SM-17] raw/mapy/README.md | Chýba pôvod výrezov `osm/moskva-zapad.geojson` (mapa 23.1) a `osm/londyn-centrum.geojson` (mapa 30.1): dátum, md5 .pbf a výrez. V GeoJSON je len „zdroj: BBBike…, ODbL“ | odporúčanie | jasná oprava | Doplniť riadky podľa vzoru moskva-centrum (bbox 37.515 – 37.66 E, 55.705 – 55.775 N; -0.162 – -0.104 E, 51.499 – 51.518 N).

[SM-18] Mapa 26.1 Moskva | Popis „Lubianka (NKVD, neskôr KGB)“ končí asi 0,2 mm od pravého okraja mapy | drobnosť | jasná oprava | `dx=-8, dy=10, ha="right"`.

[SM-19] Mapa 23.1 Moskva | Obrys Kremľa prečiarkuje popis „Kremeľ“ | drobnosť | jasná oprava | (37,6183; 55,7511), 8 pt.

[SM-20] Mapy 23.1, 26.1, 30.1 | Plány ukazujú dnešné ulice, napríklad Tretí okruh (2003) priamo pri Krasnolužskom moste, hoci udalosti sú z rokov 1945 – 2006 | drobnosť | na rozhodnutie autora | Do popisky „Ulice podľa dnešného stavu.“

[SM-21] Mapa 28.3 Balt | Text (r. 232) spomína aj kábel medzi Fínskom a Nemeckom (C-Lion1, 11/2024), ten na mape chýba. Popiska pôsobí ako úplný zoznam | drobnosť | na rozhodnutie autora | Doplniť miesto poškodenia, alebo v popiske „vybrané poškodené káble“.

[SM-22] Mapa 28.3 Balt | Časy 02:03 a 19:03 sú bez časového pásma (prameň: CEST) | drobnosť | jasná oprava | Popiska: „…s časom prvých otrasov (letný stredoeurópsky čas)“.

[SM-23] Mapa 28.3 Balt | Jedna schematická čiara spája obe miesta výbuchov, ktoré ležia na rôznych plynovodoch (02:03 Nord Stream 2, 19:03 Nord Stream 1) | drobnosť | na rozhodnutie autora | V popiske „obe vetvy zjednodušene jednou čiarou“.

[SM-24] Obr. 26.4 rezonátor | Vodiaca čiara ku „kolíku“ začína v slove „stenou“ | drobnosť | jasná oprava | ch26-schemy.typ r. 81: `start: (5.3cm, 1.45cm)`.

[SM-25] Obr. 26.10 laserový mikrofón | Bodkovaná čiara Lamphone pretína popis „odrazený lúč nesie reč“ (pri „reč“) | drobnosť | jasná oprava | ch26-schemy.typ r. 115: `_na(2.6, 2.95, …)`.

[SM-26] Obr. 29.5 detektor lži | Schéma nehovorí, ktorý výsledok krivky ukazujú. Silnejšie reagujú kontrolné otázky (K), čo sa číta ako pravda | drobnosť | na rozhodnutie autora | Posledný riadok: „…ako pravda, opačne ako klamstvo. Krivky na obrázku ukazujú prvý prípad.“

[SM-27] Obr. 22.3 verbovanie | Schéma sa volá „cyklus“, ale nemá návrat od fázy 6 k fáze 1. Fázy 4 a 5 sú vyplnené farbou a nikde nie je vysvetlené prečo | drobnosť | na rozhodnutie autora | Popisku zmeniť na „Fázy verbovania“, alebo vysvetliť výplň v poznámke („tu je človek už agentom“).

[SM-28] ch22-schemy.typ, ch24-schemy.typ (hlavička) | Komentár uvádza „najmenšie písmo… asi 7,9 pt“, so `scale(118%)` je to 9,35 pt | drobnosť | jasná oprava | Opraviť komentár.

[SM-29] Obr. 26.7 Selectric | Šípka „energia“ mieri do medzery medzi snímačmi a pamäťou, nie na konkrétny rámček | drobnosť | na rozhodnutie autora | Mieriť na rámček „pamäť“, alebo vodorovnou čiarou pod celú reťaz.

[SM-30] Mapa 28.1 Pacifik | Midway je na mape, ale text ani popiska ho nespomínajú. Slúži len na orientáciu | drobnosť | na rozhodnutie autora | Ponechať, alebo vypustiť.

## Bez nálezu
- **Polohy:** Krasnolužský most, Novinský bulvár, Kudrinské námestie (asi 380 m od veľvyslanectva, text uvádza asi 400 m), Veľké divadlo, Lubianka, Spaso House, Mochovaja, Péšávar, Ťuratam, Sverdlovsk, Pleseck, Bodø, San Cristóbal, Banes, McCoy, stanice SOSUS (Eleuthera, Barbados, Argentia, Bermudy, Keflavík, Brawdy podľa wiki-en-SOSUS), K-129 (40,1° s. š., 179,9° v. d.), Adak, Point Sur, miesta výbuchov a koncové body Balticconnectora, Estlinku 2 a BCS, Grosvenor Square, Itsu, Bush House.
- **Dátumy:** Glomar jún – júl 1974 (20. 6. – 4. 7.), K-129 február – marec 1968, Ivy Bells 1971 – 1981, časy výbuchov 02:03 a 19:03 sú v súlade s prameňmi v raw/.
- **Mierky:** grafické mierky 23.1 (1 km), 26.1 a 30.1 (500 m) som prepočítal a súhlasia.
- **Zdroje v popiskách:** uvedenie Natural Earth alebo OSM (ODbL) je v každej popiske mapy, ale pozri SM-15.
- **Dolety a hranice:** kruhy doletu sú geodetické, Washington leží tesne vnútri 2 000 km. ZSSR na 28.2 je správny: silno natočená LCC iba pôsobí nezvykle.
- **Schémy:** sú vecne v súlade s textom (1 700 MHz a 23 cm v 26.4, 8 znakov v 26.7, Goldbergova stotina mm² v 24.3). Majú šírku 14,6 cm, menej ako text. Legendy sú všade, kde treba.

## Verdikt
Pod 7 pt je päť máp: 27.2, 28.1, 28.2, 28.3 a 30.1. Najhoršia je 28.3 s piatimi popismi po 5,5 pt. Pred tlačou treba opraviť:
- písmo: SM-1, SM-2, SM-8, SM-11, SM-12;
- chyby kreslenia: SM-3 a SM-5 (falošné hranice z výrezu `orez`);
- čitateľnosť: SM-4 a SM-9;
- popisky a pôvod podkladu: SM-15 a SM-17.

Všetky tieto opravy sú v navrhnutých kópiách skriptov s náhľadmi. Na rozhodnutie autora sú hlavne SM-7 (Čeľabinsk-40), SM-10 (SS-5), SM-14 (strana mosta) a SM-20 (dnešné ulice).
