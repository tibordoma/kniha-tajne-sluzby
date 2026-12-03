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

## Stav
- 2026-12-03: skúšobný EPUB kap. 9 a 26 (4,5 MB, 24 obrázkov), epubcheck bez chýb. Čaká na skúšku autora na Kindli a v Play Knihách.
- Pred celou knihou doplniť: časti (Časť I – VI), Predhovor, Epilóg, Slovník špióna, obsah kapitoly (minitoc) vynechaný, `obrazky-vedla`, tabuľky v úzkom zobrazení (39.1), `video`.
