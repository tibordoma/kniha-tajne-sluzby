# Mapové podklady

Natural Earth 1:50m (ne_50m_*.geojson), verzia z repozitára nvkelso/natural-earth-vector, stiahnuté 2026-11-17.
Natural Earth 1:10m (ne_10m_land, ne_10m_rivers_lake_centerlines) z toho istého repozitára, stiahnuté 2026-11-18 – pre malé výrezy (kap. 5).
Licencia: voľné dielo (public domain), https://www.naturalearthdata.com/about/terms-of-use/ – uvádzať „Podklad: Natural Earth“.
Hranice sú dnešné; pri historických mapách (ZSSR, Československo, NDR) sa štáty zlučujú v skripte.

## Plány miest – OpenStreetMap
`osm/*.geojson` sú malé výrezy (cesty, voda, parky, železnice, vybrané objekty) z extraktov BBBike
(https://download.bbbike.org/osm/bbbike/<Mesto>/<Mesto>.osm.pbf), vytvorené skriptom `nastroje/osm_vyrez.py`.
Veľké .pbf sa do repozitára neukladajú (stiahnuť znova, md5 v CHECKSUM.txt na BBBike).
Licencia: © prispievatelia OpenStreetMap, ODbL 1.0 – v popise mapy „Podklad: © prispievatelia OpenStreetMap“.
Server Overpass je z cloudového prostredia nedostupný; BBBike funguje.

- `osm/moskva-centrum.geojson` – Moscow.osm.pbf zo 15. 11. 2026 (md5 2c37dfaa58051f023e1823142fec386e), výrez 37.560–37.660 E, 55.738–55.772 N.
- `osm/wien-centrum.geojson` – Wien.osm.pbf z BBBike, stiahnuté 19. 11. 2026 (md5 0d7e8b2c1c48de7d6c37ea91081240fa), výrez 16.352–16.388 E, 48.198–48.219 N.
- `ne_50m_admin_1_states_provinces_lines.geojson` – Natural Earth 1:50m, hranice štátov a provincií, z nvkelso/natural-earth-vector, stiahnuté 19. 11. 2026 (mapa 6.1).
- `osm/berlin-celok.geojson` – Berlin.osm.pbf z BBBike, stiahnuté 25. 11. 2026 (md5 4e0a5a419227fc2c448e9e480cf788e5), skript `nastroje/osm_berlin.py`: štvrte (admin_level 10), hranica Berlína, väčšie vody, toky, hlavné cesty (mapa 16.2).
- `osm/moskva-zapad.geojson` – Moscow.osm.pbf z BBBike (skript `nastroje/osm_vyrez.py`), výrez 37.515 – 37.66 E, 55.705 – 55.775 N (mapa 23.1); dátum a md5 pôvodného .pbf neboli zaznamenané (kontrola Časti V, SM-17).
- `osm/londyn-centrum.geojson` – London.osm.pbf z BBBike, stiahnuté 28. 11. 2026 (skript `nastroje/osm_vyrez.py`), výrez −0.162 – −0.104 E, 51.499 – 51.518 N (mapa 30.1); md5 nezaznamenané.
- `osm/bratislava-okolie.geojson` – bratislavsky-latest.osm.pbf (md5 564663e5ee0fcceaa06f1e8446b082d6) a niederosterreich-latest.osm.pbf (md5 9c86806aed7c939ca0b87a6b3ba22af0) z https://download.openstreetmap.fr/extracts/europe/, stiahnuté 28. 11. 2026, skript `nastroje/osm_region.py`: hlavné cesty, rieky, vody, lesy, zastavané územie, štátne hranice; výrez 16.85–17.33 E, 48.03–48.31 N (mapa 31.1).

## ndr-1949-1990.geojson (kap. 18)
NDR zložená z dnešných spolkových krajín Mecklenburg-Vorpommern, Brandenburg, Berlín, Sachsen-Anhalt, Sachsen a Thüringen (Natural Earth 1:10m admin-1, ne_10m_admin_1_states_provinces, voľné dielo; stiahnuté 2026-11-25 z github.com/nvkelso/natural-earth-vector, zjednodušené na 0,005°). Hranica s SRN je preto len približná.
