"""Kapitola 1: miesta príbehov o vyzvedačoch staroveku -- od Ríma po Čínu."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

m = Mapa("+proj=robin +lon_0=62 +datum=WGS84", (-6, 13, 126, 58), velkost=(16, 7.6))
m.podklad(hranice=False)

body = [
    # (lon, lat, popis, dx, dy, ha)
    (12.49, 41.90, "Rím", -7, 0, "right"),
    (10.06, 37.06, "Utika (Syfaxov tábor,\n203 pred n. l.)", 0, -15, "center"),
    (8.13, 52.41, "Teutoburský les (9 n. l.)", 7, 4, "left"),
    (36.51, 34.57, "Kadéš (1274 pred n. l.)", 7, 3, "left"),
    (35.44, 31.87, "Jericho", -7, -3, "right"),
    (48.25, 32.19, "Súsy (Perzská ríša)", 7, -1, "left"),
    (85.14, 25.60, "Pátaliputra (Maurjovci)", 7, -2, "left"),
    (120.62, 31.30, "Wu (Sun-c')", -7, -6, "right"),
]
for lon, lat, txt, dx, dy, ha in body:
    m.bod(lon, lat, txt, dx=dx, dy=dy, ha=ha, velky=True)

m.nazov(64, 18, "Arabské more", velkost=7, voda=True)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch01", "01-01-mapa-staroveky-svet.svg"))
print("ok")
