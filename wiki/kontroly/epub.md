# EPUB (D5) – postup a stav

Rozhodnutia autora (2026-12-03): hlavne Kindle (neskôr AZW3 cez Calibre) a Google Play Knihy na tablete; obálka podľa titulnej strany PDF; riešenie úlohy pod úlohou za odkazom; čiernobiely vzhľad.

## Postup
1. `python3 -I epub/priprav.py 9 26` – kópie kapitol do `typst/_epub_kap/` (import `styl.typ` → `epub/epub-styl.typ`), `epub/build/kniha.typ` so zvolenými kapitolami a Literatúrou. PDF sa nemení.
2. `python3 -I epub/zostav.py [výstup.epub]` – Typst → HTML, rozdelenie na kapitoly, fotografie JPEG max. 1 200 px, mapy a schémy vykreslené Typstom do PNG (orezané okraje), alternatívne texty z popisov, mená a šifrové reťazce bez delenia (zoznam zo `styl.typ`), obálka (`epub/obalka.typ`, 1 600 × 2 560 px), nav + NCX, OPF s metadátami prístupnosti.
3. Overenie: epubcheck 5.1.0 (jar z PyPI balíka epubcheck).

## Riešenia
- Rámčeky: `div.ramec` – čiara vľavo, tučný nadpis s typom rámčeka; bez farieb a ikon.
- Karty: zoznam `dl` (pole – hodnota).
- Úlohy: odkaz „Riešenie“ (`epub:type="noteref"`) → `aside epub:type="footnote"` na konci kapitoly s odkazom „späť na úlohu“ (Kindle a Play Knihy: vyskakovacie okno).
- Plávajúce rámčeky z PDF (`place`) stoja v EPUB na svojom mieste.
- Číslovanie citácií v EPUB podľa poradia v EPUB (pri celej knihe zhodné s PDF).

## Pravidlá zistené po častiach
- Jednopísmenové predložky a spojky, radové číslovky, „s. 251“, rozsah rokov: nezlomiteľná medzera ako v PDF (zostav.py, nezlomit); licencie CC BY… a mená so spojovníkom v `span.nowrap`.
- `grid` mimo obrázkov (šifrové tabuľky v úlohách, nomenklátor) sa vykreslí ako obrázok so šírkou textu PDF (453 pt); schémy v obrázkoch tiež.
- `#align(` v kapitolách → `#epub-align(` (Typst v HTML zahodí align aj s obsahom).
- Predhovor a Epilóg: `chapter-nonum` → nečíslovaný nadpis; Časť: vlastná stránka `cast-x.xhtml`; obsah vnorený podľa častí.

## Stav
- 2026-12-03: skúšobný EPUB kap. 9 a 26 (4,5 MB, 24 obrázkov), epubcheck bez chýb. Čaká na skúšku autora na Kindli a v Play Knihách.
- 2026-12-03: priebežný EPUB Predhovor + Časť I (4,9 MB, 33 obrázkov), epubcheck bez chýb; predložky opravené podľa autora.
- 2026-12-03: celá kniha `epub/prisne-tajne.epub` (36,7 MB, 331 obrázkov, 60 máp a schém ako PNG), epubcheck bez chýb; 330 obrázkov/máp/tabuliek a 11 úloh zhodných s PDF (`epub/porovnaj.py`), čísla citácií zhodné s PDF, Literatúra 168 položiek (aj necitované).
- Doplnené po častiach: číslovanie úloh od 1 v každej kapitole; fotky max. 1 100 × 1 500 px, JPEG 75; mapy a schémy PNG s paletou 256 farieb; široké tabuľky s dlhým textom (28.1, 28.2, 32.1, 39.1) ako zoznam riadkov; Predhovor a Epilóg bez čísel podkapitol; opravy štýlu citácií ako v main.typ.
- Zostavenie celej knihy: `python3 -I epub/priprav.py 1 2 3 4 5 6 && python3 -I epub/zostav.py epub/prisne-tajne.epub`.
- Otvorené: skúška autora na Kindli (vyskakovacie riešenia, AZW3 vs. Send to Kindle) a v Play Knihách.
- Pôvodne plánované doplniť (hotové): časti (Časť I – VI), Predhovor, Epilóg, Slovník špióna, obsah kapitoly (minitoc) vynechaný, `obrazky-vedla`, tabuľky v úzkom zobrazení (39.1), `video`.
