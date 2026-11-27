"""Kap. 14: atómová špionáž 1942 – 1950 – miesta projektu Manhattan, stretnutia špiónov, Venona a Gouzenkova Ottawa."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

m = Mapa("+proj=lcc +lat_1=33 +lat_2=45 +lon_0=-96 +lat_0=39 +datum=WGS84", (-124, 27, -58, 47.5), velkost=(16, 9))
m.podklad()
m.hranice_statov("USA", sirka=0.4)
# Fuchs → Gold → New York (zjednodušene)
m.trasa([(-105.94, 35.69), (-90, 40.5), (-74.01, 40.71)], farba=CERVENA, sirka=1.2, styl="--")
body = [
    (-106.30, 35.88, "Los Alamos\n(Fuchs, Hall, Greenglass)", -7, 13, "right", True, CERVENA),
    (-105.94, 35.69, "Santa Fe (Fuchs – Gold, 1945)", 7, -9, "left", False, TMAVA),
    (-106.65, 35.08, "Albuquerque\n(Gold – Greenglass)", -7, -10, "right", False, TMAVA),
    (-84.27, 36.01, "Oak Ridge (Koval)", 6, -6, "left", False, TMAVA),
    (-119.49, 46.55, "Hanford (plutónium)", 6, 4, "left", False, TMAVA),
    (-77.10, 38.87, "Arlington Hall (Venona)", -6, -8, "right", True, CERVENA),
    (-74.01, 40.71, "New York (Rosenbergovci,\nsovietsky konzulát)", 6, -10, "left", False, TMAVA),
    (-71.11, 42.37, "Cambridge (Fuchs – Gold, 1945)", 6, 3, "left", False, TMAVA),
    (-75.70, 45.42, "Ottawa (Gouzenko, 5. 9. 1945)", -6, 6, "right", True, CERVENA),
    (-73.57, 45.50, "Montreal (Nunn May)", 6, 3, "left", False, TMAVA),
]
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
m.nazov(-100, 41.5, "Spojené štáty", velkost=9, farba=TMAVA)
m.nazov(-100, 48.6, "Kanada", velkost=9, farba=TMAVA)
m.nazov(-104, 29.2, "Mexiko", velkost=8, farba=TMAVA)
m.nazov(-62, 31.5, "Atlantický\noceán", velkost=8, voda=True)
m.nazov(-121.5, 29.5, "Tichý\noceán", velkost=8, voda=True)
m.legenda([("Fuchsove správy cez kuriéra Golda do New Yorku (zjednodušene)", CERVENA, "--")], poloha="lower right")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch14", "14-09-mapa-atom.svg"))
print("ok")
