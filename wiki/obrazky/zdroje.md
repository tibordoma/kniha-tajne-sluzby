# Zdroje obrázkov

Ku každému použitému obrázku patrí stránka `wiki/obrazky/<súbor>.md`: súbor, autor, licencia overená na zdroji (wikitext licencie v `raw/`), kapitola.

## Druhy obrázkov
- **Fotografie z Wikimedia Commons** – overiť licenciu priamo na stránke súboru; uviesť autora a licenciu v popise.
- **Diela vlády USA** (CIA, NSA, FBI, NARA) – spravidla voľné dielo; overiť, či nejde o prevzatú fotografiu s inými právami.
- **Vlastné schémy a mapy v SVG** – kreslí Claude (princípy prístrojov, šifry, mapy operácií, časové osi).
- **Mapy** – Claude skriptom v `nastroje/` (podklad Natural Earth, voľné dielo; v popise „Podklad: Natural Earth“). Historické hranice (ZSSR, ČSSR, NDR) sa skladajú z dnešných štátov.
- **Videá** – len oficiálne a archívne zdroje (CIA, NSA, FBI, NARA, OSN, IWM, British Pathé), adresa overená pri písaní kapitoly; rámček `#video`.
- **Grafy z údajov** – Claude (napr. frekvencia písmen v slovenčine).
- **AI ilustrácie** – generuje autor podľa promptu; súbor `-ai.jpg`, v popise „Ilustrácia vytvorená umelou inteligenciou“.

Názvy súborov: `typst/obrazky/chNN/NN-PP-nazov.ext`.
