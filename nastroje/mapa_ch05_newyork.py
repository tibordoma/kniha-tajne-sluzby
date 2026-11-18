"""Kap. 5: New York, Long Island a dolný Hudson, 1776 – 1780 (Hale, Culperov krúžok, Arnold a André)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

m = Mapa("+proj=tmerc +lon_0=-73.5 +lat_0=41 +k=0.9996 +datum=WGS84", (-74.62, 40.55, -72.72, 41.47), velkost=(12, 9.5))
m.podklad_10m()
m.rieky(["Hudson"], mierka="10m", sirka=1.4)
# cesta správ Culperovho krúžku
m.trasa([(-74.0, 40.715), (-73.7, 40.71), (-73.3, 40.76), (-73.12, 40.915)], farba=CERVENA, sirka=1.3, styl="--", sipka=True)
m.trasa([(-73.11, 40.97), (-73.25, 41.12)], farba=CERVENA, sirka=1.3, styl=":", sipka=True)
body = [
    (-74.01, 40.71, "New York\n(Townsend; poprava Halea)", 6, -12, "left", True),
    (-73.53, 40.87, "Oyster Bay\n(Townsendov dom)", -5, 13, "center", False),
    (-73.11, 40.93, "Setauket (Woodhull)", 3, -10, "center", True),
    (-73.26, 41.14, "Fairfield (Tallmadge)", 7, 3, "left", False),
    (-73.43, 40.89, "Huntington\n(Hale sa vylodil)", 4, -15, "center", False),
    (-73.956, 41.39, "West Point", 7, 0, "left", True),
    (-73.99, 41.23, "Stony Point (Arnold a André)", -7, 0, "right", False),
    (-73.95, 41.03, "Tappan (poprava Andrého)", -7, 0, "right", False),
]
for lon, lat, t, dx, dy, ha, v in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v)
m.krizik(-73.86, 41.08, "Tarrytown (zajatie Andrého)", dx=8)
m.nazov(-72.95, 40.78, "Long Island", velkost=8, farba=TMAVA)
m.nazov(-73.0, 41.06, "Long Island Sound", velkost=7, voda=True)
m.nazov(-73.0, 41.38, "Connecticut", velkost=8, farba=TMAVA)
m.nazov(-74.4, 40.8, "New Jersey", velkost=8, farba=TMAVA)
m.nazov(-73.93, 41.3, "Hudson", velkost=7, voda=True)
m.nazov(-73.72, 40.575, "Atlantický oceán", velkost=7, voda=True)
m.legenda([("kuriér Roe po súši", CERVENA, "--"), ("Brewsterov čln cez úžinu", CERVENA, ":")], poloha="lower right")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch05", "05-01-mapa-new-york.svg"))
print("ok")
