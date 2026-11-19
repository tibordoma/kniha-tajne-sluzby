# Prísne tajné – Dejiny špionáže, jej remesla a vynálezov – schéma

Populárno-náučná kniha o dejinách tajných služieb od staroveku po dnešok. Zaujímajú ju ľudia a príbehy, ale rovnako postupy a vynálezy, o ktorých bežný čitateľ nemá ani tušenia: ploštice, šifry, mŕtve schránky, odpočúvanie na diaľku. Píše sa pre zvedavého dospelého čitateľa na čítanie v pokoji. Nie je to učebnica: text rozpráva a myšlienky nechávame doznieť aj za cenu dlhšieho odseku.

## Etalón
Etalóny (definitívne, schválené autorom 2026-11-18 po nezávislých kontrolách): `typst/kapitoly/ch01.typ` (príbehový) a `typst/kapitoly/ch26.typ` (technický). Pred písaním každej novej kapitoly sa celý číta ten etalón, ktorý sa ku kapitole hodí (pri zmiešaných oba). Tretí typ, dokumentárny príbeh 20. storočia: kandidát `typst/kapitoly/ch07.typ`, platí až po schválení autorom (rozhodnutie 2026-11-19).

## Postup kapitoly
1. Prečítať `wiki/index.md`, posledné záznamy v `wiki/log.md`, `wiki/rozhodnutia.md`, stránku kapitoly a stránky susedných kapitol.
2. Poslať autorovi plán (a prompty na AI ilustrácie); po schválení ho zapísať do stránky kapitoly.
3. Rešerš: pramene do `raw/`, fakty do stránok osôb, prípadov, techniky a prameňov – nie do textu kapitoly.
4. Pred písaním: celé etalónové kapitoly, `wiki/styl/hlas.md` a `jazyk.md`, stránky pojmov a osôb, ktoré kapitola použije. `drift.md` sa pred písaním nečíta.
5. Napísať kapitolu z wiki; pri každom pojme a osobe overiť, či už nie sú vysvetlené inde. Hotový koncept skontrolovať proti `wiki/styl/drift.md` a na opakovania (slová, obraty, formulky).
6. Preložiť knihu, skontrolovať sadzbu, poslať autorovi **len zmenené súbory** z `typst/`.
7. Aktualizovať stránku kapitoly (stav, verdikt, most), nové stránky wiki, `index.md` a riadok v `log.md`.

Lint (kontrola wiki proti textu) len na pokyn autora. Nová relácia začína vždy: `index.md` → posledné záznamy `log.md` → `rozhodnutia.md` → stránka rozpracovanej kapitoly.

## Kde čo je
- `raw/` – stiahnuté pramene a licencie; nemenia sa.
- `wiki/` – pomôcka pre písanie (index, log, rozhodnutia, styl/, kapitoly/, osoby/, pripady/, technika/, organizacie/, pojmy/, miesta/, pramene/, obrazky/). Odkazy `[[osoby/lev-termen]]`.
- `nastroje/` – skripty na mapy (Natural Earth a výrezy OpenStreetMap z `raw/mapy/`), spúšťať `python3 -I nastroje/mapa_*.py`.
- `typst/` – samotná kniha (`main.typ`, `styl.typ`, `kapitoly/`, `obrazky/`, `literatura.bib`).
  Preklad: `typst compile typst/main.typ` (bookly 5.3.0, písma Lato a Lete Sans Math).

## Bez autora sa nemení
Nič v `wiki/rozhodnutia.md`.
