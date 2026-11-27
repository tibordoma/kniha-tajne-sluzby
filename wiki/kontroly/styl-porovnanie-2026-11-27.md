# Porovnanie štýlu hlavného textu – kap. 1–4, 7–9, 19–21, 24–25 a 27 (2026-11-27)

Iba analýza, bez rozhodnutí. Na pokyn autora. Rámčeky, obrázky, nadpisy a zhrnutia sa vynechali. Úvodné scény sa merali zvlášť.
Skripty: scratchpad/styl/text.py, metriky.py, syntax.py. Ide o heuristiku: vety sa delia podľa interpunkcie a skratiek, mená sa rozpoznávajú podľa veľkého písmena.

## Skupiny
- **A** kap. 1–4 (Časť I; kap. 1 je etalón)
- **B** kap. 7–9 (kap. 7 je etalón)
- **C** kap. 19–21 (Časť IV, po kontrole B)
- **D** kap. 24, 25, 27 (najnovšie, zatiaľ bez kontroly)

## Hlavné čísla (hlavný text)

| ukazovateľ | A | B | C | D |
|---|---|---|---|---|
| priemerná veta (slová) | 16,5 | 16,6 | 18,5 | 18,2 |
| medián vety | 15,5 | 15,7 | 18,3 | 17,2 |
| vety ≤ 5 slov | 6,3 % | 5,6 % | 4,2 % | 2,9 % |
| vety ≥ 30 slov | 7,0 % | 7,5 % | 10,8 % | 9,6 % |
| viet na odsek | 6,3 | 6,1 | 5,8 | 5,3 |
| vety začínajúce predložkou (V roku…, Na jar…) | 13,6 % | 19,4 % | 23,8 % | 18,6 % |
| vety začínajúce konektorom (A, No, Teda, Pritom, Potom…) | 7,1 % | 4,0 % | 2,0 % | 4,4 % |
| rečnícke otázky / 1000 slov | 0,41 | 0,10 | 0,11 | 0,00 |
| kondicionál „by“ / 1000 | 3,3 | 2,4 | 1,7 | 1,8 |
| „vraj“ / 1000 | 1,2 | 0,8 | 0,1 | 0,5 |
| „podľa“ / 1000 | 1,5 | 3,1 | 3,2 | 2,7 |
| čísla / 1000 slov | 9,7 | 16,6 | 21,9 | 16,3 |
| vlastné mená / 100 slov | 5,2 | 8,3 | 11,0 | 6,9 |
| „, ktor-“ (vzťažná veta) / 100 viet | 25 | 24 | 26 | 29 |
| dvojbodka / 100 viet | 9,4 | 4,3 | 2,7 | 6,5 |
| odkazy „bola reč / sme videli“ / 1000 | 0,1 | 0,0 | 0,1 | 1,6 (kap. 22–23: 0,95) |
| autorské „my“ (uvidíme, začneme…) / 1000 | 0,8 | 0,4 | 0,0 | 1,1 |
| priemerná veta v úvodnej scéne | 15,5 | 13,5 | 16,3 | 17,5 |
| MATTR (lexikálna pestrosť) | 0,75 | 0,75 | 0,74 | 0,74 |

Burrows Delta na 86 funkčných slovách (vzdialenosť od kap. 1–4):
01 0,77 · 02 0,77 · 03 0,72 · 04 0,83 · 05 0,80 · 06 0,88 · 07 0,94 · 08 0,82 · 09 1,03 · 10 0,93 · 11 0,95 · 12 1,20 · 13 0,98 · 14 1,09 · 15 1,02 · 16 1,09 · 17 1,26 · 18 1,00 · 19 1,12 · 20 1,31 · 21 1,06 · 22 0,94 · 23 1,00 · 24 1,15 · 25 1,02 · 26 0,84 · 27 0,96.
Kapitoly v rámci A sa navzájom líšia v priemere o 1,25. Priemerná vzdialenosť kapitol k A-kapitolám: B 1,19, C 1,36, D 1,27.
Funkčné slová častejšie v A: len, aj, toho, ak, nie, by, takže, či, ale, teda, sa, to. Častejšie v D: na, ktoré, nad, predtým, im, podľa, z, ich, ktorej.

Funkcia krátkych viet:
- A: argumentačné kĺby („Beduíni teda nepovedali nič nové.“, „Lenže zhoda ešte nie je overenie.“, „Prečo Ramesses beduínom uveril?“).
- C: holé fakty („Zomrel v roku 2002 v Rusku.“, „Boli Hanssenove.“).
- D: zmiešané.

## Pohľad slovakistky (skladba a štylistika)
- Veta sa od Časti I predĺžila asi o dve slová a ubudli najkratšie vety. Rozdelenie dĺžok viet sa posunulo nahor celé, nie len na koncoch.
- Súvetia rastú najmä pripájaním. Pribudlo „, a“ (14 → 17 na 100 viet) a vzťažných viet s „ktorý“ (25 → 29). Text sa tak rozvíja do šírky informácie (prívlastkové doplnky, ďalší fakt), nie do hĺbky úvahy.
- Ubudli prostriedky úvahy a hypotézy: kondicionál, „ak“, „či“, „teda“, „takže“, otázky a „vraj“. Úvahovo-výkladový slohový postup z Časti I ustupuje rozprávaciemu a informačnému.
- Aktuálne členenie: v C začína takmer každá štvrtá veta časovým alebo miestnym východiskom („V roku…, Na jar…“). Text sa tak radí chronologicky, ako kronika. D je na tom lepšie, no úroveň A nedosahuje.
- Konektory na začiatku viet (A, No, Lenže, Teda, Pritom) z C takmer vymizli. Kohéziu vtedy nesie len poradie faktov a myšlienkové spojenie odsekov je menej zreteľné. V D sa čiastočne vracajú.
- Dvojbodka, typická pre výkladovú vetu etalónu („…je prekvapivo súčasná: …“), klesla a v D sa znovu zvyšuje.
- V D pribudla nová schéma vety, ktorá sa opakuje: vložená vzťažná veta s odkazom („…, o ktorom bola reč v kapitole o…“). Predlžuje vety a štylisticky ich vyrovnáva.

## Pohľad redaktora populárno-náučnej literatúry
- Najväčší posun je v C (Časť IV). Je to hustý dokumentárny text: dvakrát viac čísel a mien ako v A, málo zastavení a takmer nijaká priama otázka čitateľovi. Čiastočne to vysvetľuje téma (20. storočie má dáta a mená), no ubudli aj úvahové odseky, ktoré v A uzatvárali podkapitolu („Je to lekcia, ktorú…“, „zámočníci a kasári“).
- D sa k etalónu sčasti vrátil: posledné odseky podkapitol sú opäť dlhšie a úvahové, je viac priamej reči a autorských uvádzaní. Pribudli však dva nové zvyky:
  - **odkazy na iné kapitoly** (kap. 23, 24, 25 a 27 majú 2,4 – 4 na 1000 slov, A asi 0,5; v kap. 24 je to asi osem odkazov na necelé dve tisícky slov hlavného textu). Na čitateľa to môže pôsobiť učebnicovo;
  - **pripisovanie prameňom „podľa…“**, dvakrát častejšie ako v A. Svedčí to o poctivosti voči prameňom, no hromadí sa to a nahrádza starší, živší „vraj“.
- Rečnícka otázka, ktorú hlas.md uvádza ako silnú stránku etalónu („Prečo Ramesses beduínom uveril?“), sa v hlavnom texte D nevyskytuje ani raz. Otázky žijú už len v rámčekoch Čo by ste usúdili a Na zamyslenie.
- Úvodné scény majú čoraz dlhšie vety (15,5 → 17,5). Etalón stavia napätie dlhými vetami a končí krátkymi. V D sú dlhé aj konce scén (Powers, Mehrabád).
- Krátke vety v C a čiastočne v D zmenili funkciu: z myšlienkových kĺbov sa stali fakty na konci odseku („Boli Hanssenove.“). Takou vetou sa podkapitola končí holým faktom (drift 2) alebo úderom (drift 5).

## Pohľad štylometristu
- Podľa funkčných slov (tie najmenej závisia od témy) je D od A vzdialená v priemere 1,27. Kapitoly v rámci A sa od seba líšia v priemere o 1,25, takže **D je v pásme prirodzeného rozptylu**. C (1,36) je mierne nad ním.
- Trend: vzdialenosť rastie od kap. 9 po vrchol v kap. 12, 17 a 20 (1,20 – 1,31). Kapitoly 22–27 sa vracajú k 0,94 – 1,15. Etalón kap. 26 má 0,84, čo je najbližšie zo všetkých neskorších kapitol.
- Profil A tvorí argumentačný a modálny súbor slov: len, aj, ak, by, či, takže, teda, nie, ale. Profil D tvorí súbor slov opisu, vzťahov a pripisovania: na, nad, z, podľa, ktoré, ktorej, im, ich, predtým. Je to tá istá zmena, ktorú vidia slovakistka aj redaktor, len z čísel.
- Lexikálna pestrosť (MATTR 0,74 – 0,75) a priemerná dĺžka slova (5,3) sú stabilné. Slovník a register sa nemenia, mení sa skladba a pomer výkladu k rozprávaniu.
- Obmedzenia:
  - hlavný text má v kapitole len 2 – 4 tisíc slov;
  - téma ovplyvňuje počet čísel a mien;
  - kapitoly B a C prešli prepisom po kontrolách, kapitoly D zatiaľ nie;
  - vety sa delia heuristicky.

## Zhrnutie zistení (bez rozhodnutí)
1. Text sa od etalónu nerozchádza v slovníku ani v registri, ale vo vetnej skladbe a v pomere úvahy k faktom.
2. Najväčší odklon je v Časti IV (C): dlhšie vety, chronologické východiská, ubudli úvahové kĺby, kondicionál a otázky, pribudli fakty.
3. Najnovšie kapitoly (D) sú v profile funkčných slov opäť v pásme etalónu, no:
   - vety sú stále dlhšie a najkratších je najmenej zo všetkých skupín;
   - rečnícke otázky v hlavnom texte chýbajú;
   - pribudli formulkové odkazy na iné kapitoly a časté „podľa“;
   - úvodné scény majú dlhšie vety.
