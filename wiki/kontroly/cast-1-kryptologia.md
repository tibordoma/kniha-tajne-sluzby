KRYPTOLOGICKÁ A TECHNICKÁ KONTROLA ČASTI I (predhovor, kap. 1 – 4)

Do súborov som nič nezapisoval. Všetky výpočty som robil v Pythone. Skripty sú v adresári /tmp/claude-0/-home-user-kniha-tajne-sluzby/4a83fbb5-554a-511a-a385-aa18947064c0/scratchpad (ex.py, n.py, svg2.py, corp.py).

Celkovo: všetky štyri úlohy sú bez chyby. Šifrové texty, kľúče aj riešenia sedia písmeno po písmene. Čísla v kryptologickom výklade sú správne a graf frekvencie presne zodpovedá dátam. Našiel som dve skutočné vecné chyby: smer pri skytalé (K-1) a údaje o Máriinom nomenklátore, ktoré nesedia s obrázkom (K-2). Ostatné nálezy sú spresnenia a drobnosti.

== NÁLEZY ==

[K-1] Kapitola 2 | box „Ako to fungovalo“ pri skytalé: „Ak má palica taký obvod, že sa na jeden závit zmestí napríklad päť písmen pod sebou, potom na odmotanom pásiku nasleduje po prvom písmene správy šieste, potom jedenáste, šestnáste…“
- Problém: smer je obrátený. Pri piatich písmenách na závit ležia po sebe idúce písmená správy na pásiku päť miest od seba. Druhé písmeno správy je teda na pásiku šieste, tretie jedenáste. Tvrdenie z knihy, že na pásiku ide po 1. písmene správy jej 6. písmeno, platí len pre jedinú dĺžku riadku, keď je text štvorcový (5 × 5). Vo všeobecnosti to nie je pravda: pri správe so 40 písmenami nasleduje na pásiku po 1. písmene správy jej 9. písmeno.
- Závažnosť: chyba | typ: jasná oprava
- Návrh: „… potom na odmotanom pásiku ležia po sebe idúce písmená správy vždy päť miest od seba: prvé písmeno správy je na pásiku prvé, druhé šieste, tretie jedenáste a tak ďalej. Kto pozná hrúbku palice, prečíta správu tak, že z pásika vyberá každé piate písmeno.“
- Overenie: simulácia namotania (5 riadkov po 8 písmen). Druhé písmeno správy je na pásiku na 6. mieste, druhé miesto pásika obsadzuje 9. písmeno správy.

[K-2] Kapitola 3 | box pri nomenklátore: „Podľa historikov šifrovania mal Máriin nomenklátor dvadsaťtri znakov pre písmená, tridsaťšesť znakov pre slová a štyri nuly @singh1999. Proti frekvenčnej analýze bol bezbranný: písmená sa v ňom opakovali rovnako často…“ spolu s obrázkom 03-04 („Šifrové a kódové tabuľky Márie Stuartovnej… stovky kódových znakov“)
- Problém: Singhove čísla patria šifre, ktorú si Mária dohodla s Babingtonom. Je to dolná časť obrázka 03-05 („Babingtonov záznam“). Prezrel som ju: jeden znak na písmeno, 4 nuly, znak „Doublets“ a asi 36 slov. Obrázok 03-04, ktorý text uvádza ako „Máriin nomenklátor“, je iná a oveľa väčšia tabuľka:
  - pre každé písmeno má štyri rôzne znaky (homofóny),
  - má znaky aj pre dvojice písmen a zakončenia (ing, ion, ent…),
  - má vyše 30 núl a skoro 200 kódových skupín.
  Čitateľ porovná text s obrázkom a uvidí rozpor. Navyše homofóny znamenajú, že o tejto tabuľke neplatí, že sa v nej „písmená opakovali rovnako často ako v bežnom texte“.
- Závažnosť: chyba | typ: jasná oprava v texte, výber obrázka je sporný
- Návrh:
  - V texte písať „Nomenklátor, ktorý si Mária dohodla s Babingtonom, mal 23 znakov pre písmená (bez J, V, W), 36 pre slová, 4 nuly a znak pre zdvojenie (obrázok @fig:dovetok, dole)“.
  - Do popisu 03-04 doplniť, že ide o iný, väčší Máriin nomenklátor, v ktorom má každé písmeno štyri zameniteľné znaky. Je to prvá obrana proti počítaniu písmen. Babingtonova šifra ju nemala.
  - „stovky kódových znakov“ zmeniť na „takmer dvesto“.
- Overenie: vizuálna kontrola oboch obrázkov. Wiki pramene kap. 3, riadok 13, majú pri Singhových číslach poznámku „NEOVERENÉ“.
- Poznámka: znak, ktorý v knihe „zdvojoval predchádzajúce písmeno“, je podľa obrázka 03-04 správne („This note shall alwayes double the Caractere preceding the same“).

[K-3] Kapitola 4 | Alberti: „Od tej chvíle znamenal ten istý znak v šifrovom texte zakaždým iné písmeno a to isté písmeno sa šifrovalo zakaždým inak.“
- Problém: Alberti otáčal kotúč až po troch či štyroch slovách. Dovtedy platí tá istá zámena, takže „zakaždým“ nie je pravda.
- Závažnosť: odporúčanie | typ: jasná oprava
- Návrh: „… po každom pootočení znamenal ten istý znak iné písmeno a to isté písmeno sa šifrovalo inak.“
- Overenie: Alberti, De cifris, kap. XIV („When I have written three or four words I will change the position of the index“), raw/pramene/wiki-en-Alberti_cipher.html.

[K-4] Kapitola 3 | „Dôverný tajomník mohol takto zašifrovať list za hodinu a tajomník na druhej strane ho za hodinu rozlúštil.“
- Problém: kniha sama definuje lúštenie (kryptoanalýzu) ako prácu „bez znalosti kľúča“ a pre adresáta používa slovo „rozšifrovať“ (heslo „kľúč“). Tajomník s kľúčom správu rozšifruje, nelúšti. Pri laikovi to zahmlieva rozdiel, ktorý kniha inde starostlivo buduje.
- Závažnosť: odporúčanie | typ: jasná oprava
- Návrh: „… ho za hodinu rozšifroval.“ (Pri úlohách 2.1, 3.1 a 4.1, kde je kľúč daný, je „rozlúštite“ hovorovo prijateľné; ak sa ujednocuje, tak „rozšifrujte“.)
- Overenie: porovnanie s heslami „kryptoanalýza“ a „kľúč“ v kap. 2.

[K-5] Kapitola 2 | „Jednopísmenové slová sú v slovenčine takmer vždy A, V, Z, S, K, O alebo I.“
- Problém: chýba predložka U („u nej“, „u neho“, „u francúzskeho vyslanca“), ktorá je aj v texte knihy (kap. 1, r. 138; kap. 3, r. 122, 132, 149). Poradie ostatných v texte knihy je a > v > o > z > s > k > i, takže zoznam inak sedí.
- Závažnosť: odporúčanie | typ: jasná oprava
- Návrh: „… A, V, Z, S, K, O, U alebo I.“
- Overenie: počítanie v ch01 – ch04 a overenie výskytov „u“ v texte.

[K-6] Kapitola 4 | „lúštiteľ, ktorý uhádol, že 15 znamená ‚Artois‘, mohol tušiť, že 16 bude slovo na písmeno B.“
- Problém: z abecedného poradia vyplýva len to, že 16 je slovo, ktoré nasleduje v abecede za „Artois“. Nemusí sa začínať na B (napr. „assez“, „au“).
- Závažnosť: drobnosť | typ: jasná oprava
- Návrh: „… mohol tušiť, že 16 bude slovo, ktoré nasleduje v abecede tesne za ním.“
- Overenie: logika abecedného (jednodielneho) nomenklátora.

[K-7] Kapitola 2 | Augustus: „namiesto toho, aby sa na konci abecedy vrátil na jej začiatok, písal za X dve písmená AA“
- Problém: „písal za X“ sa dá prečítať aj ako „písal po X“. Čitateľ s dnešnou abecedou A – Z zároveň nevie, prečo práve X.
- Závažnosť: drobnosť | typ: jasná oprava
- Návrh: „… namiesto X písal AA (X bolo vtedy posledným písmenom latinskej abecedy).“
- Overenie: raw/pramene/suetonius-aug-en.html („using AA for X“).

[K-8] Kapitola 2 | popis obrázka @fig:caesar: „z PRÍSNE TAJNÉ sa stane SULVQH WDMQH“
- Problém: výpočet sedí (P→S, R→U, I→L, S→V, N→Q, E→H; T→W, A→D, J→M). Schéma však nemá Í ani É, a úloha 2.1 výslovne hovorí, že diakritika sa vynecháva.
- Závažnosť: drobnosť | typ: jasná oprava
- Návrh: „z PRISNE TAJNE sa stane SULVQH WDMQH“.
- Overenie: caesar("PRISNE TAJNE", 3) = SULVQH WDMQH.

[K-9] Kapitola 2 | Aineias: „niť, ktorá cez ne prechádza v poradí slov“
- Problém: podľa Aineia (XXXI, 17 – 19) niť prechádza dierkami písmeno po písmene, teda v poradí písmen správy.
- Závažnosť: drobnosť | typ: jasná oprava
- Návrh: „… v poradí písmen správy“.
- Overenie: raw/pramene/aineias-1923.txt, r. 8352 – 8466 (príklad s menom „Aineias“, ktoré sa navlieka písmeno po písmene).

[K-10] Kapitola 4 | zhrnutie: „Mnohoabecedné šifry (Alberti 1467, Bellaso a Vigenère v 16. storočí) odolávali frekvenčnej analýze. Prelomili ich až Babbage a Kasiski…“
- Problém: Babbageova a Kasiského metóda je proti šifre s opakujúcim sa kľúčom (periodickej). Nie je to všeobecné prelomenie všetkých mnohoabecedných šifier: Albertiho nepravidelné otáčanie ani Vigenèrova autokľúčová šifra tým nepadajú automaticky. Box v tele kapitoly je napísaný presne („Slabinou je, že kľúč sa opakuje“), len zhrnutie zovšeobecňuje.
- Závažnosť: drobnosť | typ: sporné
- Návrh: „… Vigenèrovu šifru s opakujúcim sa kľúčom prelomili až Babbage (1854, nezverejnil) a Kasiski (1863).“
- Overenie: raw/pramene/wiki-en-Vigenère_cipher.html (Babbage „broken a variant… 1854“, odolávala „until 1863“).

[K-11] Kapitola 4 | box o Vigenèrovej šifre: „Ak lúštiteľ zistí jeho dĺžku, rozdelí text na niekoľko obyčajných Caesarových šifier… Prvý na to prišiel… Babbage“
- Problém: výklad je správny, len nehovorí, ako sa dĺžka kľúča zistí. Laik si nespojí „na to“ s konkrétnym postupom.
- Závažnosť: odporúčanie | typ: sporné (štýl)
- Návrh: jedna veta navyše: „Prezradia ju opakujúce sa skupiny písmen v šifrovom texte. Ich vzdialenosti bývajú násobkom dĺžky kľúča.“
- Overenie: Kasiského test (štandardný výklad).

[K-12] Kapitola 4 | popis Albertiho kotúča (04-02)
- Stav: schéma je správna. Vonkajší kruh ABCDEFGILMNOPQRSTVXZ1234 a vnútorný gklnprtuz&xysomqihfdbace idú v tom istom smere, A je zarovnané s g, 24 polí, presne podľa Wikipédie a De cifris. Pevný kruh nesie veľké písmená a čísla 1 – 4, otočný malé písmená. Zhoduje sa s popisom.
- Odporúčanie (drobnosť, sporné): čitateľ si všimne, že vo vonkajšom kruhu chýbajú H, K, Y (a J, U, W). Stačí krátke vysvetlenie v popise: „latinčina ich nepotrebovala alebo splývali s I a V“. Schéma má nápis len pri otočnom kruhu (Mobilis), pevný (Stabilis) je pomenovaný len v popise. Je to prijateľné.
- Overenie: výpis textových prvkov SVG; raw/pramene/wiki-en-Alberti_cipher.html.

[K-13] Kapitola 3 | „poznal postup, ktorý v Bagdade opísal al-Kindí a ktorý sa medzitým rozšíril aj medzi lúštiteľmi na európskych dvoroch“
- Problém: veta naznačuje, že sa metóda z Bagdadu prenášala do Európy. Kap. 2 pritom správne hovorí, že ju Európa „znovu objavila“, a prenos nie je doložený.
- Závažnosť: drobnosť | typ: sporné
- Návrh: „… poznal postup, na ktorý v Bagdade prišiel al-Kindí a ktorý medzitým nezávisle objavili aj lúštitelia na európskych dvoroch“.
- Overenie: súlad s kap. 2 a so štandardným výkladom (Kahn, Singh).

== ČO SOM OVERIL A JE BEZ CHYBY ==

- Caesar:
  - 25 kľúčov (bez nulového posunu) sedí.
  - 26! = 403 291 461 126 605 635 584 000 000 má 27 číslic.
  - Pri miliarde pokusov za sekundu trvá prejdenie všetkých kľúčov 12,8 mld. rokov, teda 93 % veku vesmíru (13,8 mld.). „Takmer tak dlho“ platí.
- Polybiov štvorec: S = riadok 4 (QRSTU), stĺpec 3, teda 4 – 3. Grécka abeceda 24 = 5 + 5 + 5 + 5 + 4, posledná tabuľka je o jedno písmeno kratšia. Fakle vľavo/vpravo a dve rúry sedia s Polybiom.
- Vigenère: V = 21, I = 8. Kľúč V a správa P dajú K ((21 + 15) mod 26 = 10). Tabuľka v Typste (riadok = kľúč, stĺpec = správa, bunka = (r + c) mod 26) zodpovedá návodu aj popisu.
- Atbaš: Šešak (ששך) → Bábel (בבל): š↔b, k↔l. Názov alef-tav-bet-šin a dve miesta v knihe Jeremiáš sedia.
- Frekvenčná analýza: A > O > E > I podľa JSON sedí s boxom. Citát al-Kindího verne zodpovedá Singhovmu prekladu.
- Dvojice písmen: v texte kapitol 1 – 4 je ST na 1. mieste, NA na 5., NE na 7. a PO na 10., takže „opakujú sa často“ platí.
- Graf 02-01: všetkých 25 stĺpcov v SVG zodpovedá hodnotám v JSON na 0,01 %. Q je vynechané, poradie A O E I N S R T L V K D C U M P Z Y H J B G F W X je zostupné. Popisky prvých šiestich (11,1; 9,7; 8,4; 7,4; 6,0; 5,5) sedia. Súčet v JSON je 100,00 %, korpus má 502 097 písmen („vyše 500 000“).
- Veľká šifra: 587 čísel pre slabiky, 124-22-125-46-345 = les-en-ne-mi-s (5 skupín), 330/309, rok 1691, 1669 → 1703 = 34 rokov, 1691 – 1669 = 22 rokov.
- Šifra a kód, substitúcia a transpozícia: rozlíšené presne. Nomenklátor je správne opísaný ako zámena plus kód.
- Kerckhoffsova zásada: formulácia aj rok 1883 sú správne.
- Babbage 1854 (nezverejnil) a Kasiski 1863 sú správne.
- Jeffersonov valec: 36 kotúčov, okolo 1795, Bazeries, M-94 sú správne.
- Predhovor: tvrdenie, že riešenia sú v prílohe, sedí s makrom vyskusajte-si (odkaz na prílohu cez riesenia-uloh).
- Kapitola 1 nemá kryptologický obsah okrem slova gúdhalekhja, ktoré je v poriadku.

== TABUĽKA ÚLOH ==

| Úloha | Výsledok | Poznámka |
|---|---|---|
| 2.1 Caesar | OK | QHSULDWHO FLWD QDVH OLVWB s posunom −3 dá NEPRIATEL CITA NASE LISTY. Spätné zašifrovanie dá zhodný text. |
| 2.2 zámenná šifra | OK | Zašifrovanie riešenia kľúčom z knihy dá šifrový text zhodný na všetkých 313 znakoch. Kľúč je permutácia bez pevných bodov („každé nahradilo iné“ platí). Najčastejšie znaky sú W 30, U 26, H 25, teda „W, U, H“ platí. Samostatne stojace W = A (3×), N = V (2×). T (25) je častejšie ako O (18), platí. Text má 258 písmen a medzery, takže na ručné riešenie stačí. Písmená F, G, Q, W, X sa v otvorenom texte nevyskytujú: čitateľ ich časť kľúča nezistí, čo nevadí. |
| 3.1 nomenklátor | OK | EIET = CHCE, DTFQ = MENA, OEI = ICH, C = V (inverzia QWERTY abecedy). Nuly Λ, Δ a kódové znaky Ω, Σ, Ψ, Φ zodpovedajú tabuľke. Zadanie je úplné. |
| 4.1 Vigenère | OK | Kľúč pod textom VIEDE NVIED E NVIEDEN VIED, dešifrovanie dá POSTA PRIDE O SIEDMEJ RANO. WWW zastupuje O, S, T. O je zašifrované ako W, S a R. Všetky tvrdenia v riešení platia. |
