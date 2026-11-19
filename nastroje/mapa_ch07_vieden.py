"""Kap. 7: centrum Viedne v máji 1913 – pošta na Fleischmarkte, kde si Redl
24. 5. 1913 vyzdvihol obálky, a hotel Klomser v Herrengasse, kde sa v noci
zastrelil. Podklad: OpenStreetMap (raw/mapy/osm/wien-centrum.geojson)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import PlanMesta, CERVENA, TMAVA, KOREN

m = PlanMesta("wien-centrum", rozsah=(16.356, 48.2015, 16.384, 48.2165), velkost=(16, 10.5))
m.podklad(zvyraznit=("Hofburg",))
m.trasa([(16.3790, 48.2100), (16.3776, 48.21045), (16.3745, 48.2115), (16.3700, 48.2128), (16.3660, 48.2118), (16.3650, 48.21055)],
        farba=CERVENA, sirka=1.4, styl="--", sipka=True)
m.bod(16.3790, 48.2100, "pošta na Fleischmarkte\n(24. 5. 1913)", velky=True, tucne=True, dx=-8, ha="right", dy=-14)
m.bod(16.3650, 48.21055, "hotel Klomser (Herrengasse)\n(noc z 24. na 25. 5. 1913)", velky=True, tucne=True, dx=-8, ha="right", dy=-10)
m.nazov(16.3731, 48.2086, "Dóm sv. Štefana", velkost=7.5, farba=TMAVA)
m.nazov(16.3649, 48.2071, "Hofburg", velkost=7.5, farba=TMAVA)
m.nazov(16.3810, 48.2150, "Dunajský kanál", velkost=7.5, voda=True)
m.mierka(200)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch07", "07-01-mapa-vieden.svg"))
print("ok")
