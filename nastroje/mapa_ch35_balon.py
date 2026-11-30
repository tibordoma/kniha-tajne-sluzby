"""Kap. 35: trasa čínskeho balóna 28. 1. – 4. 2. 2023 podľa wiki-en-2023_Chinese_balloon_incident:
Aleutské ostrovy (28. 1.), Aljaška, Yukon a Severozápadné teritóriá (30. 1.), Britská Kolumbia, severné Idaho (31. 1.),
Montana – Billings (1. 2.), severozápad Missouri pri Kansas City (3. 2.), zostrelenie pri Myrtle Beach (4. 2.).
Vypustený z ostrova Chaj-nan (sledovaný od 15. 1.), cez Tichý oceán len naznačené. Trasa zjednodušená, polohy približné.
Upravené po kontrole Časti VI (2026-11-30): popis Chaj-nanu 7 pt, popisy Idaha a Malmstromu na území USA."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

m = Mapa("+proj=lcc +lat_1=35 +lat_2=62 +lat_0=50 +lon_0=-122 +datum=WGS84", (-176, 27, -60, 70), velkost=(16, 10.5))
m.podklad(zvyraznit=("USA",))
trasa = [(-174, 52.3), (-156, 60.5), (-140, 63.5), (-127, 58.0), (-116.6, 48.4), (-108.5, 45.8),
         (-100, 41.5), (-94.6, 39.5), (-85, 36.0), (-78.7, 33.6)]
m.trasa([(-179.5, 47.0), (-174, 52.3)], farba=CERVENA, sirka=1.2, styl=(0, (2, 2)), sipka=False)
m.trasa(trasa, farba=CERVENA, sirka=1.6, sipka=True)
m.bod(-174, 52.3, "Aleutské ostrovy\n(28. 1.)", dx=6, dy=-14)
m.bod(-140, 63.5, "Yukon (30. 1.)", dx=6, dy=5)
m.bod(-116.6, 48.4, "Idaho\n(31. 1.)", dx=-5, dy=-11, ha="right")
m.bod(-108.5, 45.8, "Billings (1. 2.)", dx=7, dy=4, velky=True, tucne=True)
m.krizik(-111.2, 47.5, "Malmstrom\n(jadrové rakety)", dx=3, dy=-26, ha="center")
m.bod(-94.6, 39.5, "Kansas City (3. 2.)", dx=0, dy=-11, ha="center")
m.krizik(-78.7, 33.6, "Myrtle Beach\n(zostrelený 4. 2.)", dx=8, dy=-16, ha="left")
m.nazov(-167, 40, "Tichý oceán", velkost=8, voda=True)
m.nazov(-164, 44.5, "z ostrova Chaj-nan\n(Čína)", velkost=7, farba=CERVENA)
m.nazov(-102, 57, "KANADA", velkost=9, farba="#8C857A")
m.nazov(-100, 36, "USA", velkost=9, farba=TMAVA)
m.legenda([("trasa balóna 28. 1. – 4. 2. 2023 (zjednodušene)", CERVENA, "-")], poloha="lower right")
os.makedirs(os.path.join(KOREN, "typst", "obrazky", "ch35"), exist_ok=True)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch35", "35-01-mapa-balon.svg"))
print("ok")
