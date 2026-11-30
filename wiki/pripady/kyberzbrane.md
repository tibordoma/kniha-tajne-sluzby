# Kybernetické zbrane (kap. 37)

Pramene: wiki-en-Stuxnet, Natanz_Nuclear_Facility, December_2015_Ukraine_power_grid_cyberattack, 2017_Ukraine_ransomware_attacks, WannaCry_ransomware_attack, The_Shadow_Brokers, EternalBlue, Shamoon, Sandworm_(hacker_group), Viasat_hack, Colonial_Pipeline_ransomware_attack, Zero_Days; Langner „To Kill a Centrifuge“ (2013, archive.org – web-fetch 2026-11-29); WebSearch 2026-11-29 (Kaspersky/CSO – Ulasen na svadbe; E&E News – kurzory; Axios – Biely dom 2/2018; TechCrunch/CNBC – Viasat; ÚGKK/STVR/lupa.cz/noviny.sk/TASR – kataster; Netflix – Zero Day).
- Stuxnet: objavený 17. 6. 2010 (VirusBlokAda, Sergej Ulasen – hovor od iránskeho známeho počas svadby, počítače sa reštartovali aj s čistým Windowsom); Krebs 15. 7. 2010; Symantec 8/2010 – 60 % nakazených v Iráne; pol MB, 4 nulté dni (LNK, tlačiareň), USB, certifikáty JMicron a Realtek; max. 3 ďalšie počítače; samovymazanie 24. 6. 2012; Langner 9/2010.
- S7: s7otbxdx.dll podvrhnutá, pôvodná premenovaná na s7otbxsx.dll (Langner: kontrola prítomnosti s7otbxsx.dll); kód na začiatku hlavného cyklu (OB1); skrývanie pred čítaním; prvý rootkit v PLC. S7-315: meniče Vacon / Fararo Paya, 807 – 1 210 Hz, DB890, Profibus; 1 064 → 1 410 Hz 15 min, po 27 dňoch 50 min pomaly (Langner: 63 000 → 84 600 ot./min, potom 120 ot./min; legitímny kód pozastavený). S7-417 (staršia verzia, ventily a tlak, kaskády 164 centrifúg, 1 automat až 6 kaskád = 984): záznam 21 s vstupov a prehrávanie dookola. Prechod na útok s otáčkami 2009 (Langner).
- NYT 1. 6. 2012 – Olympijské hry (NSA + Izrael, Bush, Obama). IAEA kamery 900 – 1 000 centrifúg (WaPo). Ahmadínežád 29. 11. 2010. FAS – kapacita 2010 vzrástla; Langner – spomalenie asi 2 roky, „low-yield weapon“; „Nuclear proliferators come and go, but cyber warfare is here to stay.“
- Shamoon 15. 8. 2012 11.08 – 30 000 počítačov Aramco, obrázok americkej vlajky, „Cutting Sword of Justice“.
- Shadow Brokers 13. 8. 2016, 14. 4. 2017 EternalBlue; MS oprava 3/2017; WannaCry 12. 5. 2017, >300 000 počítačov, NHS (Anglicko, Škótsko), Hutchins kill switch; USA → Severná Kórea 18. 12. 2017.
- Sandworm = GRU 74455; 23. 12. 2015 Prykarpattiaoblenergo, 30 rozvodní, ~230 000 ľudí 1 – 6 h, BlackEnergy, KillDisk, DoS call centra, UPS; kurzory sa hýbali (E&E News); 17. 12. 2016 Kyjev (pätina, hodina, Industroyer); NotPetya 27. 6. 2017 (M.E.Doc, wiper, EternalBlue, Černobyľ monitorovanie); Biely dom 15. 2. 2018 „najničivejší a najnákladnejší“; obžaloba 6 dôstojníkov 19. 10. 2020; Olympic Destroyer 2018 falošné stopy.
- Viasat KA-SAT 24. 2. 2022 hodinu pred inváziou, AcidRain, Enercon ~5 800 turbín týždne; EÚ, UK, USA 10. 5. 2022.
- Colonial Pipeline 7. 5. 2021, DarkSide, fakturácia, zastavenie, panika, výkupné zaplatené.
- Kataster SR: útok zistený v nedeľu 5. 1. 2025 o 8.50, ransomvér, všetky systémy odstavené, ministerstvo vnútra – rozsiahly útok zo zahraničia, polícia vyšetruje; Celler – nijaký právny vzťah ani vlastníctvo nezasiahnuté; postupná obnova; ukrajinské veľvyslanectvo odmietlo obvinenia politikov; páchatelia neznámi (stopy zo štyroch krajín); NBÚ medzi najväčšie incidenty 2025.
- Zero Days (Gibney 2016, Berlinale); Zero Day (Netflix 20. 2. 2025, De Niro – George Mullen, komisia).
Kapitola: [[kapitoly/kap-37-kyberzbrane]]


## Oprava po kontrole Časti VI (2026-11-30)
- Limit troch nákaz platil pre kópiu na USB kľúči (po treťom nakazenom počítači sa z kľúča vymazala), nie pre každý napadnutý počítač (Symantec, W32.Stuxnet Dossier).
- Stuxnet skrýval upravené bloky len pri čítaní cez napadnutý počítač; z čistého počítača by ich technik videl.
