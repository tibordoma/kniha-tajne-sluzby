# Kontrola Časti III – kryptológia a technika

Nezávislá kontrola Časti III (kap. 9 – 13), 2026-11-20. Správa agenta bez úprav.

## Kryptologická a technická kontrola Časti III (kap. 9 – 13)

Všetky tri úlohy aj schéma cesty prúdu sedia písmeno po písmene. Overil som ich výpočtom, nie odhadom. Našiel som jednu vecnú chybu: v kap. 9 nesedí poradie príčiny a následku pri Turingovej bombe. Ostatné nálezy sú odporúčania a drobnosti. Do projektu som nič nezapisoval.

**Ako som overoval.** Napísal som simulátor Enigmy I: rotory I – V, reflektory B a C, dvojitý krok stredného rotora, prstence. Overil som ho na známom testovacom vektore (I II III, AAA, AAAAA → BDZGO). Skripty sú v `/tmp/claude-0/-home-user-kniha-tajne-sluzby/4a83fbb5-554a-511a-a385-aa18947064c0/scratchpad/kontrola3/krypto/`: `enigma.py`, `t91.py`, `t111.py`, `t3.py`.

### Nálezy

**[K1] Kapitola 9** | „Briti ju museli postaviť sami, pretože Nemci v máji 1940 zrušili zdvojovanie kľúča správy … Turing preto navrhol nový stroj … Prvá, nazvaná Victory, začala pracovať v marci 1940.“
- **Problém:** príčina nasleduje po následku. Turing navrhol bombu v roku 1939 a Victory bežala od 18. 3. 1940. Zdvojovanie kľúča Nemci zrušili až 1. – 10. 5. 1940, teda po spustení Victory.
- **Závažnosť:** chyba | **typ:** jasná oprava
- **Návrh:** „Briti ju museli postaviť sami a Turing počítal s tým, že Nemci zdvojovanie kľúča správy, na ktorom stáli Rejewského aj Zygalského metódy, skôr či neskôr zrušia (stalo sa to v máji 1940). Už na jeseň 1939 preto navrhol nový stroj…“
- **Overenie:** raw/pramene wiki-en-Bombe (ř. 10, 190), wiki-en-Cryptanalysis_of_the_Enigma (ř. 296, 308).

**[K2] Kapitola 9** | „Rovníc bolo viac, ako sa dalo vyriešiť, chýbalo mu niekoľko neznámych.“
- **Problém:** matematicky to nedáva zmysel. Neznáme sa nemôžu „chýbať“. Problém bol, že neznámych (zapojenie rotorov a prepojenia dosky) bolo priveľa.
- **Závažnosť:** odporúčanie | **typ:** jasná oprava
- **Návrh:** „Neznámych však bolo priveľa a sústava sa nedala vyriešiť. Chýbalo mu najmä nastavenie prepojovacej dosky.“
- **Overenie:** Rejewského metóda, wiki-en-Marian_Rejewski.

**[K3] Kapitola 9, rámček „Ako to funguje“** | Vstupný valec v ňom chýba.
- **Problém:** na vstupnom valci stojí úvodná scéna (Knoxova otázka) aj odsek o Rejewskom („Poslednú prekážku, vstupný valec…“). Čitateľ sa však nikde nedozvie, čo to je. Popis schémy ho len spomenie („vstupný valec nie je zakreslený“).
- **Závažnosť:** odporúčanie | **typ:** jasná oprava
- **Návrh:** do rámčeka za prepojovaciu dosku doplniť: „…potom pevným vstupným valcom, ktorý písmená len prevedie na kontakty rotorov, a tromi rotormi…“

**[K4] Kapitola 9, rámček a heslo „rotor“** | „…pokrížené tak, že každý z nich mení písmeno na iné“; v slovníku „každý rotor zamení písmeno na iné“.
- **Problém:** doslova to neplatí. Rotor I posiela S na S, rotor II A na A a Q na Q, rotor III N na N. Takýto pevný bod rotor zachová v každej polohe. Že sa písmeno nikdy nezašifruje samo na seba, spôsobuje reflektor, nie rotory, a tak to kniha správne hovorí inde.
- **Závažnosť:** drobnosť | **typ:** jasná oprava
- **Návrh:** „…pokrížené tak, že každý z nich písmená poprehadzuje podľa svojho zapojenia.“
- **Overenie:** výpočet pevných bodov zapojení rotorov I – V (`t3.py`). IV a V pevný bod nemajú.

**[K5] Kapitola 9, rámček** | „…pravý rotor sa pootočí … a raz za otáčku posunie aj stredný … kľúčom dlhým takmer sedemnásťtisíc písmen“.
- **Problém:** samo číslo je správne. Simulácia dáva periódu 16 900 = 26 × 25 × 26. Chýba však, že stredný rotor posúva aj ľavý. Bez toho by čitateľ dopočítal len 676.
- **Závažnosť:** drobnosť | **typ:** jasná oprava
- **Návrh:** „…posunie aj stredný a ten zasa ľavý…“

**[K6] Kapitola 9, rámček** | „Nastavenie, ktoré sa menilo denne, tvorilo poradie rotorov, ich počiatočná poloha a prepojenia na doske.“
- **Problém:** denný kľúč obsahoval aj nastavenie prstencov (Ringstellung), ako uvádza aj wiki/technika/enigma.md. Číslo 1,59 · 10²⁰ je s týmto zoznamom vnútorne konzistentné, prstence vynecháva. Ide o prijateľné zjednodušenie.
- **Závažnosť:** drobnosť | **typ:** sporné
- **Návrh:** buď nechať, alebo doplniť „(a nastavenie krúžkov na rotoroch)“. Číslo potom treba ponechať ako „vyše“.

**[K7] Kapitola 9** | „armáda v roku 1928, keď k nemu pribudla prepojovacia doska“.
- **Problém:** pramene si odporujú. Wiki-en-Enigma_machine (ř. 151, Bauer) uvádza rok 1928. Wiki-en-Bombe (ř. 26) a Enigma_machine ř. 367 – 376 (Kahn, Kruh/Deavours) uvádzajú, že Enigma G z roku 1928 dosku nemala a doska prišla s Enigmou I v júni 1930.
- **Závažnosť:** drobnosť | **typ:** sporné
- **Návrh:** „armáda v roku 1928 a o dva roky neskôr k nemu pribudla prepojovacia doska“.

**[K8] Kapitola 9** | „diagonálnu dosku, ktorá prácu stroja niekoľkonásobne zrýchlila“.
- **Problém:** doska stroj nezrýchlila. Prudko znížila počet falošných zastavení, takže stačili kratšie jasle.
- **Závažnosť:** drobnosť | **typ:** sporné
- **Návrh:** „…ktorá vylúčila väčšinu falošných zastavení, takže bombe stačili oveľa kratšie jasle“.
- **Overenie:** wiki-en-Bombe ř. 179, Cryptanalysis ř. 120.

**[K9] Kapitola 9** | „už s poľskou bombou nemali spoločné nič okrem mena“.
- **Problém:** prehnané. Obe mechanicky prechádzali polohy rotorov napodobnených Enigiem. Líšil sa princíp hľadania: zdvojený kľúč proti jasliam.
- **Závažnosť:** drobnosť | **typ:** sporné
- **Návrh:** „…mali s poľskou bombou spoločné len meno a myšlienku nechať stroj preskúšať polohy rotorov“.
- **Overenie:** wiki-en-Marian_Rejewski ř. 98 („cryptologic methods … were different“).

**[K10] Kapitola 9, úloha 9.1** | „Celá znie ANXWETTERBERICHTXNORD, teda ‚An, hlásenie počasia, sever‘“.
- **Problém:** nemecké „An“ (komu) zostalo nepreložené a slovenský čitateľ mu nerozumie.
- **Závažnosť:** drobnosť | **typ:** jasná oprava
- **Návrh:** „teda ‚Komu: hlásenie počasia, sever‘ (nemecké an = pre, komu)“.

**[K11] Kapitola 9, popis schémy Enigmy** | „rotory I, II a III, prepojené dvojice A – F a Q – Z“.
- **Problém:** v popise chýba reflektor B a východisková poloha AAA, po stlačení AAB. Bez nich si čitateľ cestu nezopakuje. V zdrojovom komentári údaje sú.
- **Závažnosť:** drobnosť | **typ:** sporné (voliteľné)
- **Návrh:** „…rotory I, II a III v polohe AAA, reflektor B, prepojené dvojice…“

**[K12] Kapitola 10** | „kontajnera so suchým ľadom, ktorý sa menil na oxid uhličitý a vytlačil zvnútra kyslík“.
- **Problém:** suchý ľad už je oxid uhličitý, len tuhý. Mení sa (sublimuje) na plyn.
- **Závažnosť:** drobnosť | **typ:** jasná oprava
- **Návrh:** „…so suchým ľadom, teda zmrznutým oxidom uhličitým, ktorý sa menil na plyn a vytlačil zvnútra kyslík“.

**[K13] Kapitola 11, rámček o hodvábnej mape** | „Hodváb … nešuchoce, nepremokne…“
- **Problém:** hodváb premokne. Výhodou bolo, že sa za mokra nerozpadne a nerozmočí. Kniha to o odsek vyššie správne píše „nesmie sa rozmočiť“, rovnako wiki/technika/dielne-soe-mi9.md („nerozmočí sa“).
- **Závažnosť:** drobnosť | **typ:** jasná oprava
- **Návrh:** „…nešuchoce, ani namočený sa nerozmočí…“

**[K14] Kapitola 13** | Heslo „analýza prevádzky“ je v slovníku, no pojem sa v texte kapitoly vôbec nepoužije.
- **Problém:** čitateľ dostane definíciu bez príbehu, ktorý by ju ukázal.
- **Závažnosť:** odporúčanie | **typ:** jasná oprava
- **Návrh:** jednu vetu doplniť do časti o AF, napr.: „Kde lúštitelia čítali len útržky, pomáhala analýza prevádzky: aj bez rozlúštenia bolo vidieť, kto komu vysiela a ako narastá počet správ.“ Podľa wiki-en-JN-25 ř. 37 lúštitelia v apríli 1942 čítali „asi každé piate slovo; analýza prevádzky bola oveľa užitočnejšia“. Druhá možnosť je heslo presunúť do kapitoly, ktorá pojem používa.

**[K15] Kapitola 13, úvod** | „kód, ktorý Japonci nikdy neprelomili, pretože to nebola šifra, ale jazyk“.
- **Problém:** kniha v 2. kapitole presne odlišuje šifru od kódu. Táto veta naznačuje, že kód sa prelomiť nedá, lebo nie je šifra. Kódy sa však lámali (JN-25 v tej istej kapitole). Navajský kód odolal preto, že stál na jazyku, ktorému protivník nerozumel, a nemal knihu, ktorá by sa dala ukoristiť.
- **Závažnosť:** odporúčanie | **typ:** sporné
- **Návrh:** „…pretože nestál v knihe ani v stroji, ale v jazyku, ktorému nepriateľ nerozumel“.

**[K16] Kapitola 13, záver** | „najbezpečnejšia šifra nemusí byť v stroji, ale v hlavách ľudí“.
- **Problém:** kapitola sama nazýva navajský systém kódom.
- **Závažnosť:** drobnosť | **typ:** jasná oprava
- **Návrh:** „najbezpečnejší kód“ alebo „najlepšie utajenie“.

**[K17] Kapitola 13, popis obrázka úlomku Purpuru** | „Ramienka na osi sa po každom písmene posunú o jeden z dvadsiatich piatich kontaktov.“
- **Problém:** po každom písmene sa posunie volič šestiek a len jeden z troch voličov dvadsiatok. Rámček v texte to vysvetľuje správne.
- **Závažnosť:** drobnosť | **typ:** jasná oprava
- **Návrh:** „Ramienko na osi sa pri kroku posunie o jeden z dvadsiatich piatich kontaktov.“
- **Overenie:** wiki-en-Type_B_Cipher_Machine ř. 74 – 76.

**[K18] Kapitola 13** | „Navajský kód je jediný hovorený vojenský kód, ktorý nikdy nikto nerozlúštil.“
- **Problém:** tvrdenie sa bežne opakuje, no v tom istom odseku kniha spomína komančských rádistov a ani ich kód nik neprelomil.
- **Závažnosť:** drobnosť | **typ:** sporné
- **Návrh:** „…sa uvádza ako hovorený vojenský kód, ktorý nikto nikdy nerozlúštil“, slovo „jediný“ vypustiť.

**[K19] Kapitola 13, zhrnutie** | „kód námorníctva JN-25 ešte nečítali“.
- **Problém:** text kapitoly hovorí opatrnejšie, „nemali veľké pokroky“. Spojenci útržky čítali, no prevádzky bolo málo (wiki-en-JN-25 ř. 39).
- **Závažnosť:** drobnosť | **typ:** sporné
- **Návrh:** „kód námorníctva JN-25 ešte takmer nečítali“.

**[K20] Kapitola 13** | „pre každé písmeno … bežné anglické slovo, ktoré sa na to písmeno začína“.
- **Problém:** výnimkou je X = CROSS (AL-NA-AS-DZOH, raw/pramene/navajo-abeceda-cia.md).
- **Závažnosť:** drobnosť | **typ:** sporné (voliteľné)
- **Návrh:** nechať, alebo doplniť „(s výnimkou X)“.

### Výsledky úloh a schém

| Prvok | Výsledok | Overenie |
|---|---|---|
| **9.1 jasle WETTERBERICHT** | **OK** | Simulácia Enigmy I s reflektorom B: rotory IV V I, poloha SRF, 10 prepojení, prstence AAA. ANXWETTERBERICHTXNORD dá presne WWZFFLVUSEXENECVRPIBK. Spomedzi všetkých 17 576 nastavení prstencov sedí jediné, AAA. Zhody pod jasľami: pol. 1 W, 2 W, 3 E(8), 4 žiadna, 5 E(8)+C(11), 6 E(5), 7 E(8), 8 E(5), 9 E(2)+R(9). Všetko presne podľa riešenia v knihe; vyhovuje len poloha 4 (FFLVUSEXENECV). Zadanie dáva čitateľovi dosť informácií: 21 písmen, 13 písmen slova, 9 polôh. Riešenie je zrozumiteľné (len K10). |
| **11.1 básňový kľúč** | **OK** | Hymna má 16 slov, EF = 5 a 6, HROMYDIVO. Čísla H2 R7 O5 M4 Y9 D1 I3 V8 O6 sedia. Prešmyk SIETPROSPERPADLAOSTAVAMSAMA dá presne RLSSETOAATAAEPVPSAIRASOMPDM a spätne sa text dešifruje bezchybne. Stĺpce RLS/SET/OAA/TAA/EPV/PSA/IRA/SOM/PDM sedia. Ide o stĺpcový prešmyk (transpozíciu), nie zámenu, a v súlade s Poem_code wiki. Zadanie je úplné vrátane pravidla pre rovnaké písmená. |
| **13.1 navajská abeceda** | **OK** | TSIN-TLITI=MATCH, TKIN=ICE, BE=DEER, GLOE-IH=WEASEL, WOL-LA-CHEE=ANT, TSAH-AS-ZIH=YUCCA, výsledok MIDWAY. Návnady DIBEH=SHEEP a GAH=RABBIT aj všetky slovenské preklady sedia s CIA/US Navy 1945. |
| **Schéma cesty prúdu Enigmou (ch09-schemy.typ)** | **OK** | Rotory I II III, prstence AAA, poloha AAA, po stlačení AAB, reflektor B, prepojenia AF a QZ. Simulácia dáva A → F → B → J → Z → (reflektor) T → L → K → E → E. Zhoduje sa so všetkými desiatimi písmenami v schéme. |
| **Schéma bezpečnostnej kontroly (ch11-schemy.typ)** | **OK** | Zvýraznené K je naozaj 11. písmeno textu (PRISLI → PRISKI). HH je zvýraznené na správnych pozíciách. Logika riadkov sedí s textom kapitoly. |

### Technické tvrdenia, ktoré sedia
- **Enigma, počty:** 60 poradí × 17 576 polôh × 150 738 274 937 250 prepojení = 158 962 555 217 826 360 000. To je 21 číslic a „vyše 150 triliónov“ v slovenskej dlhej škále (10¹⁸). Vyskúšať všetko po jednom za sekundu by trvalo asi 5 · 10¹² rokov, takže „dlhšie, ako trvá vesmír“ platí.
- **Enigma, ďalšie čísla:** perióda 16 900 a „vyše stotisíc“ nastavení rotorov pre katalóg (6 × 17 576 = 105 456) sedia. Desaťkrát viac možností po prechode na 3 z 5 rotorov (60/6) a 60 bômb namiesto 6 sedia.
- **Enigma, princípy:** súmernosť šifrovania (A↔E) a pravidlo, že písmeno sa nezašifruje samo na seba, sú správne. Platí aj, že poľská bomba bola „šesť Enigiem“, a opis zdvojeného kľúča (1.–4., 2.–5., 3.–6. písmeno).
- **Zygalského listy, cyklometer, jasle:** vysvetlené správne.
- **Purpur:** delenie 6/20 cez prepojovaciu dosku a 25 polôh sedia. Šestky majú jeden volič a krok pri každom písmene. Dvadsiatky majú tri voliče v sérii a z nich sa pohne práve jeden. Ktorý je rýchly, stredný a pomalý, určoval indikátor každej správy. Sedí aj slabina delenia prevzatá zo stroja Červený (wiki-en-Type_B ř. 74 – 81).
- **JN-25:** opis superšifrovaného kódu (kódová kniha a aditívna tabuľka) je správny a kód sa nezamieňa so šifrou.
- **Trik s AF:** nezašifrovaná správa, pokyn podmorským káblom, výbuch odsoľovacieho zariadenia, odpoveď „AF má problémy s vodou“, odsoľovacie zariadenia navyše a útok „pred polovicou júna“ – všetko sedí s wiki-en-Joseph_Rochefort ř. 56 – 58 (Layton).
- **Básňový kľúč a Englandspiel:** básňový kľúč je správne opísaný ako stĺpcový prešmyk s indikátorom a opakovaním. Bezpečnostné kontroly, Lauwers (CAU/GHT), skúška HH a „bezchybné“ holandské správy sedia s prameňmi.
- **Prístroje kap. 11 a 12:** údaje o Welrode a Welbiku sedia s wiki stránkou Station IX. Libuše = Mark VI C, kufor 43 × 27,5 × 18 cm a 15 kg, Hallicrafters 25 kg, 1 098 telegramov („vyše tisíc“) sedia s cs wiki.
- **Operácia Bernhard:** papier z handier, čierna tlač, asi 150 tajných znakov a rozbor systému sériových čísel sedia.

Mimo technických vecí som si všimol jazykovú drobnosť v kap. 9: „S Schmidtovými zoznamami“ má byť „So Schmidtovými zoznamami“.
