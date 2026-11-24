# Kontrola Časti III – fakty

Nezávislá kontrola Časti III (kap. 9 – 13), 2026-11-20. Správa agenta bez úprav.

KONTROLA FAKTOV – ČASŤ III (kap. 9 – 13). Do projektu som nič nezapisoval.

Čo som urobil: celé kapitoly ch09 – ch13 som porovnal s wiki/pramene/kap09 – 13, s textami v raw/pramene/*.wiki, s oss-slovensko-1944-zhrnutie.md, navajo-abeceda-cia.md a s raw/licencie/*.json. Niekoľko vecí som overil na cs.wikipedia (Marie Moravcová, Operace Silver B, znenie depeše ÚVOD). Prepočítal som úlohy na vyskúšanie: Enigma (jasle) a básňový kľúč HROMYDIVO sú správne, rovnako navajská abeceda podľa slovníka z roku 1945. Pozrel som sa aj na obrázok 11-04: je to naozaj „Bulletin de naissance“, popis sedí.

=== KAPITOLA 9 ===

[F-1] Kap. 9 | „Na nástupišti stanice Victoria ju odovzdal šéfovi britskej tajnej služby Stewartovi Menziesovi.“ | V auguste 1939 bol šéfom MI6 ešte Sinclair, ktorého tak kapitola sama volá o pár strán ďalej. Menzies sa šéfom stal až 28. 11. 1939. | chyba | jasná oprava | „…odovzdal Stewartovi Menziesovi, zástupcovi šéfa britskej tajnej služby (šéfom sa stal až v novembri 1939).“ | raw/pramene/wiki-en-Cryptanalysis_of_the_Enigma.wiki („Menzies of Britain's SIS“); https://en.wikipedia.org/wiki/Stewart_Menzies

[F-2] Kap. 9 | „…a historik John Keegan odhadoval rozdiel len na niekoľko mesiacov.“ | Odhad „o tri mesiace“ uvádza prameň pri Jeffreym T. Richelsonovi, nie pri Keeganovi. Rovnaká chyba je aj vo wiki/pramene/kap09-pramene.md. | chyba | jasná oprava | „…a historik spravodajstva Jeffrey Richelson odhadoval rozdiel len na tri mesiace.“ | raw/pramene/wiki-en-Ultra_(cryptography).wiki, r. 219

[F-3] Kap. 9 | „Briti ju museli postaviť sami, pretože Nemci v máji 1940 zrušili zdvojovanie kľúča správy… Turing preto navrhol nový stroj…“ | Príčina a dôsledok sú naopak v čase. Prvá britská bomba (Victory) pracovala od 18. 3. 1940, teda pred májovou zmenou. Turing ju navrhol na jeseň 1939, lebo zmenu predvídal (Knox v Pyroch varoval, že zdvojovanie „môže byť kedykoľvek zrušené“). | chyba | jasná oprava | „…továreň museli postaviť sami. Knox už v Pyroch varoval, že poľské metódy stoja na zdvojovaní kľúča správy, ktoré môžu Nemci kedykoľvek zrušiť, a v máji 1940 sa to naozaj stalo. Turing preto už na jeseň 1939 navrhol nový stroj…“ | raw/pramene/wiki-en-Cryptanalysis_of_the_Enigma.wiki, r. 276 a 382

[F-4] Kap. 9 | „O Enigme a jej prelomení sa verejnosť dozvedela až v rokoch 1973 a 1974.“ | V Poľsku zverejnil prelomenie Enigmy Władysław Kozaczuk už v knihe Bitwa o tajemnice (1967). | odporúčanie | jasná oprava | „Západná verejnosť sa o Enigme… dozvedela až v rokoch 1973 a 1974 (v Poľsku poľský podiel opísal už v roku 1967 historik Władysław Kozaczuk).“ | raw/pramene/wiki-en-Marian_Rejewski.wiki, r. 173

[F-5] Kap. 9 | „…ktorý už za prvej svetovej vojny v Miestnosti 40 pomáhal lúštiť Zimmermannov telegram…“ | Opiera sa to len o en-wiki, kde chýba strana citácie („page needed“). Kapitola 8 pripisuje lúštenie de Greyovi a Montgomerymu, takže kniha si môže protirečiť. | odporúčanie | sporné | „…ktorý už za prvej svetovej vojny lúštil v Miestnosti 40…“ | raw/pramene/wiki-en-Dilly_Knox.wiki, r. 39; typst/kapitoly/ch08.typ, r. 9 a 78

[F-6] Kap. 9 | „…no cestou ju zámerne nechali potopiť, aby Nemci nezistili…“ | Úmyselné potopenie tvrdí en-wiki. Väčšina podrobných opisov (uboat.net, Sebag-Montefiore) uvádza, že U-110 sa 10. 5. potopila pri vlečení v zlom počasí. | odporúčanie | sporné | „…na druhý deň sa však pri vlečení potopila, čo napokon pomohlo udržať v tajnosti, že ju Briti mali v rukách.“ | raw/pramene/wiki-en-German_submarine_U-110_(1940).wiki, r. 122; https://uboat.net/boats/u110.htm

[F-7] Kap. 9 | „V januári 1938 Poliaci pri dvojtýždňovej skúške rozlúštili asi tri štvrtiny nemeckých správ.“ | Veta stojí za opisom bomby a listov z jesene 1938, takže to vyzerá ako ich výsledok. Úspech však priniesol cyklometer a katalóg. | odporúčanie | jasná oprava | Vetu presunúť pred „Keď v septembri 1938 Nemci zmenili postup…“, napr.: „S katalógom Poliaci v januári 1938 pri dvojtýždňovej skúške rozlúštili asi tri štvrtiny nemeckých správ.“ | raw/pramene/wiki-en-Hans-Thilo_Schmidt.wiki

[F-8] Kap. 9 | „…dvaja Francúzi a traja Angličania.“ | Denniston bol Škót (Greenock). | drobnosť | jasná oprava | „…dvaja Francúzi a traja Briti.“ | https://en.wikipedia.org/wiki/Alastair_Denniston

[F-9] Kap. 9 | „…armáda v roku 1928, keď k nemu pribudla prepojovacia doska“ (aj v karte „armáda od roku 1928“) | Rok 1928 uvádza en-wiki. Enigma I s prepojovacou doskou sa však zavádzala od roku 1930, ako uvádza aj popis predlohy v licenčnom JSON („in use from 1930“). | drobnosť | sporné | „…armáda v roku 1928 a od roku 1930 jej verziu s prepojovacou doskou…“ | raw/licencie/09-01-enigma.jpg.json; https://www.cryptomuseum.com/crypto/enigma/i/index.htm

[F-10] Kap. 9 | „Od decembra 1942 do konca vojny čítali spojenci ponorkové správy znova…“ | Lúštenie malo krátke výpadky, napr. v marci 1943. | drobnosť | jasná oprava | „…čítali spojenci ponorkové správy, s krátkymi prestávkami, znova…“ | https://en.wikipedia.org/wiki/Cryptanalysis_of_the_Enigma

[F-11] Kap. 9 | „…v poľskom stredisku v Boxmoore…“ | Miesto sa píše Boxmoor. | drobnosť | jasná oprava | „v Boxmoore“ ponechať ako tvar 6. pádu, ale pri prvom výskyte uviesť „Boxmoor“; prípadne „v obci Boxmoor“. | raw/pramene/wiki-en-Marian_Rejewski.wiki

[F-12] Kap. 9 | „…že Poľsko ju sám nezvládne.“ / „…patrila k najprísnejšie strážených tajomstvám…“ | Jazykové chyby. | drobnosť | jasná oprava | „samo nezvládne“; „k najprísnejšie stráženým tajomstvám“ | –

=== KAPITOLA 10 ===

[F-13] Kap. 10 | „Po víťazstve v severnej Afrike sa na konferencii v Casablance dohodli, že ďalším cieľom bude Sicília.“ | Anachronizmus. Konferencia bola v januári 1943, ťaženie v Tunisku skončilo až 13. 5. 1943. | chyba | jasná oprava | „Na konferencii v Casablance v januári 1943, keď sa ťaženie v severnej Afrike chýlilo k víťazstvu, sa dohodli…“ | raw/pramene/wiki-en-Operation_Mincemeat.wiki, r. 57

[F-14] Kap. 10 | „…z falošných lietadiel a nafukovacích tankov rozostavených tak, aby ich nemecký prieskum zbadal…“ | Ide o mýtus. Nemecké lietadlá nad Anglicko takmer nelietali, a tak plánovači FUSAG makety vozidiel zámerne nepoužili. Fyzický klam bol „takmer bezvýznamný“, jedinou výnimkou boli makety vyloďovacích člnov. | chyba | jasná oprava | „Jeho armáda však bola z rádiových správ… a predovšetkým zo správ dvojitých agentov. V prístavoch na východe a juhovýchode stáli aj makety vyloďovacích člnov, no nemecké prieskumné lietadlá sa nad Anglicko už takmer nedostali.“ | raw/pramene/wiki-en-Operation_Fortitude.wiki, r. 92 a 125

[F-15] Kap. 10 | „Podozrivé mohlo byť len to, že tak cenné tajomstvo nosí v kufríku jediný kuriér, a na to Nemci prišli až po vojne.“ | Tvrdenie nemá oporu v prameňoch, a „prišli až po vojne“ ani nedáva jasný zmysel. | odporúčanie | sporné | Vetu vypustiť, alebo: „Podozrivé mohlo byť, že také cenné tajomstvo nesie jediný kuriér.“ | raw/pramene/wiki-en-Operation_Mincemeat.wiki (nič také tam nie je)

[F-16] Kap. 10 | „Skončila sa začiatkom roka 1942, keď jej vedúci upadol do nemilosti.“ | Naujocks upadol do nemilosti koncom roka 1940. Dielňa potom pokračovala pod Langerom a zanikla, keď Langer začiatkom roka 1942 odišiel. | drobnosť | jasná oprava | „Jej veliteľ Alfred Naujocks upadol koncom roka 1940 do nemilosti a dielňa sa začiatkom roka 1942 zatvorila.“ | raw/pramene/wiki-en-Operation_Bernhard.wiki, r. 37

[F-17] Kap. 10 | „…a britský konzul nechcel, aby si lekári všimli…“ | Haselden bol vicekonzul, ako ho text o odsek vyššie aj volá. | drobnosť | jasná oprava | „…a britský vicekonzul nechcel…“ | raw/pramene/wiki-en-Operation_Mincemeat.wiki, r. 139

[F-18] Kap. 10 | „…Basil Thomson, ten istý šéf londýnskej kontrarozviedky…“ | Thomson bol zástupca policajného komisára, šéf kriminálnej polície (CID) a Special Branch Scotland Yardu. Kontrarozviedkou bola MI5 (Kell). Rovnaké označenie je aj v ch08, r. 108. | drobnosť | jasná oprava | „…ten istý šéf kriminálnej polície Scotland Yardu…“ | https://en.wikipedia.org/wiki/Basil_Thomson

[F-19] Kap. 10 | „Masterman v roku 1972 napísal…“ | Správu napísal v roku 1945, vyšla v roku 1972. | drobnosť | jasná oprava | „Masterman v správe z roku 1945, ktorá vyšla v roku 1972, napísal…“ | raw/pramene/wiki-en-Double-Cross_System.wiki, r. 110

[F-20] Kap. 10 | karta: „„Alaric“ (u Nemcov), jeho fiktívna sieť „Arabal““ | V nemeckej depeši, ktorú prameň cituje, stojí „Arabel“. V literatúre sa nemecké označenie uvádza aj ako „Arabel“. | drobnosť | sporné | „„Alaric“ alebo „Arabel“ (u Nemcov)“ | raw/pramene/wiki-en-Juan_Pujol_García.wiki, r. 27 a 94

[F-21] Kap. 10 | popis obr. 10-05: „…Fotografoval ich vodič St John Horsfall. Wikimedia Commons, voľné dielo (britská vláda)“ | JSON uvádza iba „Public domain“ a kredit „The Times“. Dôvod „britská vláda“ ani rozmiestnenie osôb (vľavo/vpravo) nie sú doložené. | drobnosť | jasná oprava | „…Wikimedia Commons, voľné dielo“ (alebo doplniť dôvod do JSON) | raw/licencie/10-05-montagu-cholmondeley.jpg.json

[F-22] Kap. 10 | „Už v roku 1945 vyšlo jeho svedectvo _Číslo 64401 mluví_…“ | Knihu napísali Sylva a Oskar Krejčí podľa Burgerovho rozprávania. | drobnosť | jasná oprava | „Už v roku 1945 vyšla podľa jeho rozprávania kniha Sylvy a Oskara Krejčích _Číslo 64401 mluví_…“ | raw/pramene/wiki-en-Adolf_Burger.wiki, r. 56

=== KAPITOLA 11 ===

[F-23] Kap. 11 | „Nasledujúci deň naozaj prišli.“ (po 7. 11. 1942) | Nemci obsadili južnú zónu (Case Anton) až 11. 11. 1942. Formulácia „the following day“ v en-wiki je nepresná. | chyba | jasná oprava | „O štyri dni neskôr, 11. novembra, naozaj prišli.“ | https://en.wikipedia.org/wiki/Case_Anton; raw/pramene/wiki-en-Virginia_Hall.wiki

[F-24] Kap. 11 | karta Welrod: „od roku 1942… vyrobených okolo 14 000 kusov“ | Za vojny ich vyrobili asi 2 800. Číslo 14 000 je odhad aj s povojnovou výrobou. | chyba | jasná oprava | „…za vojny asi 2 800 kusov, s povojnovou výrobou možno okolo 14 000“ | raw/pramene/wiki-en-Welrod.wiki, r. 30

[F-25] Kap. 11 | „Od roku 1931 pracovala… vo Varšave. V roku 1933 pri poľovačke na vtáky zakopla o plot…“ | Nehoda sa stala v tureckej Smyrne (Izmir), kam ju preložili. Text navodzuje dojem, že to bolo vo Varšave. | odporúčanie | jasná oprava | „…vo Varšave a potom v tureckej Smyrne. Tam v roku 1933 pri poľovačke…“ | raw/pramene/wiki-en-Virginia_Hall.wiki

[F-26] Kap. 11 | „Hru napokon ukončili dvaja väzni.“ | Zjednodušenie, ktoré mení zmysel. RAF lety do Holandska zastavila už po máji 1943. Dourleina a Ubbinka (utiekli 30. 8. 1943) v Londýne pre Giskesovu falošnú depešu zavreli ako podozrivých zradcov. Hru ukončil sám Giskes posmešnou depešou 1. 4. 1944. | odporúčanie | sporné | „Hra sa končila pomaly. RAF po máji 1943 lety do Holandska zastavila pre straty. V auguste 1943 utiekli Pieter Dourlein a John Ubbink z väznice v Haarene a cez Švajčiarsko varovali Londýn, no Giskes ich predbehol depešou, že sú zradcovia, a Briti ich po príchode zavreli. Hru ukončil 1. apríla 1944 sám Giskes posmešnou depešou do Londýna.“ | raw/pramene/wiki-en-Englandspiel.wiki; https://en.wikipedia.org/wiki/Hermann_Giskes

[F-27] Kap. 11 | „…ako mladík pomáhal kúzelníkovi Harrymu Houdinimu pri triku s únikom z drevenej debny.“ | Hutton (vtedy v strýkovej píle) Houdiniho vyzval, aby ušiel z debny ich firmy. Houdini podplatil tesára a únik bol podvod. Hutton mu teda nepomáhal, bol pri tom ako vyzývateľ. | drobnosť | sporné | „…ako mladík vyzval Harryho Houdiniho, aby ušiel z debny, ktorú zbila strýkova firma, a zažil, ako ho kúzelník prekabátil.“ | raw/pramene/wiki-en-Christopher_Clayton_Hutton.wiki, r. 44

[F-28] Kap. 11 | popis obr. 11-01: „Imperial War Museum, voľné dielo (britská vláda)“ | JSON uvádza iba „Public domain“, autor neznámy. Dôvod „britská vláda“ nie je doložený. | drobnosť | jasná oprava | „Imperial War Museum, voľné dielo“ | raw/licencie/11-01-noor.jpg.json

=== KAPITOLA 12 ===

[F-29] Kap. 12 | „…bombardér Halifax s deviatimi parašutistami troch skupín.“ | Lietadlo nieslo sedem mužov: Anthropoid 2, Silver A 3 (Bartoš, Valčík, Potůček) a Silver B 2 (Zemek, Škacha). Číslo 9 je chyba v en-wiki. | chyba | jasná oprava | „…so siedmimi parašutistami troch skupín.“ | https://cs.wikipedia.org/wiki/Operace_Silver_B; raw/pramene/wiki-cs-Jiří_Potůček.wiki

[F-30] Kap. 12 | „Jej sedemnásťročného syna Vlastimila, ktorému hovorili Ata…“ | Vlastimil Moravec sa narodil 17. 3. 1921, mal teda 21 rokov. Číslo 17 je chyba v en-wiki. | chyba | jasná oprava | „Jej dvadsaťjedenročného syna Vlastimila…“ | https://cs.wikipedia.org/wiki/Marie_Moravcová (oddiel „Syn Vlastimil Moravec“)

[F-31] Kap. 12 | z-pramena: „Atentát na Heydrichov život by nebol spojencom na nijaký úžitok a jeho následky pre náš národ by boli nedozierne.“ (preklad z angličtiny) | Český originál je zdržanlivejší: „Tento atentát by asi ničím nepřispěl spojencům, a pro náš národ by měl nedozírné následky.“ Preklad cez angličtinu vypustil „asi“. | odporúčanie | jasná oprava | Hlavička „…vlastný preklad z češtiny“; text: „Tento atentát by spojencom asi ničím neprispel a pre náš národ by mal nedozierne následky.“ | cs.wikipedia, fulltextové vyhľadávanie „nedozírné následky atentát“; raw/pramene/wiki-en-Operation_Anthropoid.wiki, r. 59

[F-32] Kap. 12 | „Beneš však osobne odkázal, že akcia sa má uskutočniť.“ | Opiera sa to o jediný prameň (Mastný 1971). Českí historici (VHÚ) priamu Benešovu odpoveď nedokladajú. | odporúčanie | sporné | „Podľa historika Vojtecha Mastného Beneš trval na tom, aby sa akcia uskutočnila. Po vojne svoju účasť poprel.“ | raw/pramene/wiki-en-Operation_Anthropoid.wiki, r. 59

[F-33] Kap. 12 | zhrnutie: „Británia potom vyhlásila, že Mníchovská dohoda neplatí.“ | Edenova nóta z 5. 8. 1942 uviedla, že Nemecko dohodu zničilo a Británia sa ňou necíti viazaná. Neplatnosť od začiatku vyhlásil francúzsky výbor. V texte kapitoly je to opísané správne, zhrnutie to zjednodušuje. | odporúčanie | jasná oprava | „Británia potom vyhlásila, že sa Mníchovskou dohodou necíti viazaná.“ | ch12.typ, r. 237; https://en.wikipedia.org/wiki/Munich_Agreement

[F-34] Kap. 12 | „Anthropoid zostal počas celej vojny jediným úspešným atentátom na vysokého nacistu, ktorý zorganizovala vláda.“ | Je to bežné tvrdenie, no sporné. Ten istý prameň uvádza zabitie Wilhelma Kubeho v roku 1943 sovietskymi partizánmi riadenými štátom. | odporúčanie | sporné | „Anthropoid sa často uvádza ako jediný úspešný atentát na vysokého nacistu, ktorý zorganizovala vláda.“ | raw/pramene/wiki-en-Operation_Anthropoid.wiki, r. 133

[F-35] Kap. 12 | „Stalin mu prvej správe neuveril a druhej áno.“ | Protirečí kap. 13, ktorá to správne nechá otvorené („Možno áno, no nie je to isté“). | odporúčanie | jasná oprava | „Prvej správe Stalin neuveril. Či ho presvedčila druhá, sa dodnes nevie.“ | ch13.typ, r. 76; raw/pramene/wiki-en-Richard_Sorge.wiki

=== KAPITOLA 13 ===

[F-36] Kap. 13 | „Sorge bol od roku 1933 agentom sovietskej vojenskej rozviedky…“ | Protirečí textu ďalej aj karte („od roku 1929“). K 4. oddeleniu prešiel v roku 1929, v roku 1933 prišiel do Tokia. | chyba | jasná oprava | „Sorge bol od roku 1929 agentom sovietskej vojenskej rozviedky a od roku 1933 viedol jej sieť v Tokiu…“ | raw/pramene/wiki-en-Richard_Sorge.wiki

[F-37] Kap. 13 | „Japonská vojenská polícia zachytávala vysielanie jeho siete a 18. októbra 1941 zatkla Sorgeho aj Clausena.“ (karta: „prezradilo ho rádiové vysielanie siete“) | Sporné. Podľa Prangeho a ďalších sieť odhalila civilná politická polícia Tokkó po zatknutí Kitabajaši Tomo, Mijagiho a Ozakiho (14. 10.). Vysielania sa síce zachytávali, no nevedeli ich zamerať ani rozlúštiť. En-wiki uvádza Kempeitai. | odporúčanie | sporné | „Japonská polícia zachytávala jeho vysielania, no nevedela ich prečítať. Sieť prezradili až výsluchy zatknutých členov. Po Mijagim a Ozakim zatkli 18. októbra aj Sorgeho a Clausena.“ Karta: „prezradili ho výsluchy zatknutých členov siete“. | Prange–Goldstein–Dillon, Target Tokyo (1984); raw/pramene/wiki-en-Richard_Sorge.wiki (uvádza opak, Kempeitai)

[F-38] Kap. 13 | „Z toho istého hlásenia sa navyše dozvedeli, že útok príde pred polovicou júna.“ | Bez opory. HYPO určila dátum (4. alebo 5. júna) z iných rozlúštených správ, nie z hlásenia o vode. | odporúčanie | jasná oprava | Vetu nahradiť: „Z ďalších správ potom HYPO určila aj dátum útoku: 4. alebo 5. júna.“ | raw/pramene/wiki-en-Battle_of_Midway.wiki

[F-39] Kap. 13 | „Navajský kód je jediný hovorený vojenský kód, ktorý nikdy nikto nerozlúštil.“ | Formulka „jediný“ pochádza z NYT a en-wiki. Nerozlúštené zostali aj komančský, čoktavský či meskwakijský kód, ktoré kapitola sama spomína. | odporúčanie | sporné | „Navajský kód Japonci nikdy nerozlúštili.“ | raw/pramene/wiki-en-Navajo_code_talkers.wiki; https://en.wikipedia.org/wiki/Code_talker

[F-40] Kap. 13 | „…vrátane pláží, kde sa o rok neskôr vylodili spojenci.“ | Ošima obišiel Atlantický val na jeseň 1943 (október – november), teda asi pol roka pred vylodením. | drobnosť | jasná oprava | „…kde sa o pol roka neskôr vylodili spojenci.“ | https://en.wikipedia.org/wiki/Hiroshi_Ōshima

[F-41] Kap. 13 | „…japonský novinár Jotoku Mijagi…“ | Mijagi bol maliar, ktorý sa vrátil z Kalifornie. Raw ho označuje za novinára v Japan Advertiser, životopisy ako umelca. | drobnosť | sporné | „…japonský maliar Jotoku Mijagi…“ | https://en.wikipedia.org/wiki/Yotoku_Miyagi; raw/pramene/wiki-en-Richard_Sorge.wiki

[F-42] Kap. 13 | „…štyrom pôvodným rádistom, ktorí sa toho dožili.“ | Žilo ich päť, piaty sa obradu nemohol zúčastniť. | drobnosť | jasná oprava | „…štyrom z piatich žijúcich pôvodných rádistov.“ | raw/pramene/wiki-en-Navajo_code_talkers.wiki

[F-43] Kap. 13 | „…rozlúštili Američania 7. decembra skôr ako japonské veľvyslanectvo…“ | Prvých 13 častí rozlúštili 6. 12., štrnástu ráno 7. 12. | drobnosť | jasná oprava | „…rozlúštili Američania 6. a 7. decembra…“ | raw/pramene/wiki-en-Pearl_Harbor_advance-knowledge_conspiracy_theory.wiki

[F-44] Kap. 13 | „Americký historik Gordon Prange… však v roku 1984 dospel k záveru…“ | Prange zomrel v roku 1980, kniha Target Tokyo vyšla posmrtne (Goldstein a Dillon). | drobnosť | jasná oprava | „…Gordon Prange, ktorý Sorgeho prípad dôkladne preskúmal, dospel v knihe vydanej posmrtne v roku 1984 k záveru…“ | https://en.wikipedia.org/wiki/Gordon_Prange

=== ZHRNUTIE ===
Spolu 44 nálezov: 10 chýb (F-1, 2, 3, 13, 14, 23, 24, 29, 30, 36), 15 odporúčaní a 19 drobností.

Treba opraviť aj pomôcky. Chyba F-2 (Keegan) je aj vo wiki/pramene/kap09-pramene.md. Chyby F-29 (deväť parašutistov) a F-30 (Ata 17) pochádzajú z en-wiki v raw/ a môžu byť prepísané aj na stránkach wiki/pripady/anthropoid-1942.

Tvrdenia, ktoré som nedokázal overiť ani vyvrátiť:
- Presné znenie citátu Atkinsovej z Helmovej knihy (2005).
- Footov výrok o holandskej sekcii („nebola vždy známa výkonnosťou“).
- Marksov priemer šiestich týždňov prežitia radistu.
- Lauwersove písmená CAU/GHT; v raw/ nie sú, pochádzajú z jeho vlastného svedectva.
- Že Burger je jednou z dvoch postáv väzňov so skutočným menom vo filme Falšovatelia.
- „Zákaz prístupu“ Rocheforta a Laytona k diplomatickým správam od Washingtonu.
- Tri japonské ponuky vymeniť Sorgeho; mám ich len z en-wiki.
- Že list generála Nyea sám vysvetľoval, prečo nešiel telegramom.
- Kto stojí na fotografii 10-05 vľavo a kto vpravo.
- Hmotnosť prijímača Hallicrafters (25 kg).
- Knoxovo „zdrvenie“ podľa Rejewského spomienok.
- Thümmelov odkaz: znenie sedí s cs-wiki, no jeho jediným prameňom sú Moravcove pamäti.
- Lovellova účasť na netopierích bombách; v raw/ nie je.
- Hutton ako „filmový propagátor“ pred vojnou.
