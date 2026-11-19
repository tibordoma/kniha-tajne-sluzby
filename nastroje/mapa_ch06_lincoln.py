"""Kap. 6: Lincolnova nočná cesta cez Baltimore, 22. – 23. februára 1861."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, TEXT, KOREN

m = Mapa("+proj=tmerc +lon_0=-76.2 +lat_0=39.6 +k=0.9996 +datum=WGS84", (-78.2, 38.6, -73.9, 40.6), velkost=(13, 8.2))
m.podklad_10m()
m.hranice_statov("USA")
m.rieky(["Susquehanna", "Potomac", "Delaware"], mierka="10m", sirka=1.0)
# plánovaná trasa (Northern Central priamo do Baltimoru, cez deň 23. 2.)
m.trasa([(-76.88, 40.26), (-76.75, 39.85), (-76.61, 39.30)], farba="#8A8A8A", sirka=1.3, styl="--", sipka=False)
# skutočná nočná cesta
m.trasa([(-76.88, 40.26), (-76.3, 40.05), (-75.16, 39.95)], farba=CERVENA, sirka=1.7)
m.trasa([(-75.16, 39.95), (-75.55, 39.74), (-76.2, 39.5), (-76.61, 39.29)], farba=CERVENA, sirka=1.7)
m.trasa([(-76.61, 39.29), (-77.03, 38.90)], farba=CERVENA, sirka=1.7)
body = [
    (-76.88, 40.26, "Harrisburg\n(odchod večer 22. 2.)", -7, 6, "right", True),
    (-75.16, 39.95, "Philadelphia\n(prestup do spacieho vozňa)", 7, 8, "left", True),
    (-76.61, 39.29, "Baltimore (v noci, prejazd\nmestom medzi stanicami)", 8, -4, "left", True),
    (-77.03, 38.90, "Washington (ráno 23. 2.)", -7, -6, "right", True),
]
for lon, lat, t, dx, dy, ha, v in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v)
m.nazov(-76.33, 39.12, "Chesapeake", velkost=7, voda=True)
m.nazov(-77.35, 39.45, "Maryland", velkost=8, farba=TMAVA)
m.nazov(-76.0, 40.45, "Pensylvánia", velkost=8, farba=TMAVA)
m.nazov(-75.42, 38.82, "Delaware", velkost=7.5, farba=TMAVA)
m.nazov(-74.45, 40.25, "New Jersey", velkost=7.5, farba=TMAVA)
m.nazov(-77.75, 38.75, "Virgínia", velkost=7.5, farba=TMAVA)
m.legenda([("skutočná nočná cesta", CERVENA, "-"), ("ohlásená trasa", "#8A8A8A", "--")], poloha="lower right")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch06", "06-03-mapa-lincoln.svg"))
print("ok")
