"""Kap. 5: ťaženie roku 1805 – od Boulogne cez Ulm k Slavkovu a Prešporku."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

m = Mapa("+proj=lcc +lat_1=46 +lat_2=51 +lon_0=10 +lat_0=49 +datum=WGS84", (0.8, 46.6, 20.2, 51.6), velkost=(14, 8))
m.podklad(hranice=False)
m.rieky(["Danube", "Donau", "Rhine", "Rhein", "Rhin"], mierka="50m", sirka=1.1)
m.trasa([(1.61, 50.73), (4.5, 50.0), (8.45, 49.4), (10.0, 49.1), (10.78, 48.72)], farba=CERVENA, sirka=1.6, sipka=False)
m.trasa([(10.78, 48.72), (10.45, 48.5), (10.08, 48.41)], farba=CERVENA, sirka=1.6)
m.trasa([(7.85, 48.55), (8.45, 48.2)], farba="#6E6E6E", sirka=1.2, styl="--")
m.trasa([(10.05, 48.38), (12.5, 48.3), (16.3, 48.22)], farba=CERVENA, sirka=1.6)
m.trasa([(16.45, 48.3), (16.85, 49.12)], farba=CERVENA, sirka=1.6)
body = [
    (1.61, 50.73, "Boulogne (tábor Veľkej armády)", 0, 10, "left", False),
    (7.75, 48.58, "Štrasburg", -7, -6, "right", False),
    (9.99, 48.40, "Ulm\n(kapitulácia 20. 10.)", 6, -17, "left", True),
    (16.37, 48.21, "Viedeň (13. 11.)", -6, -10, "right", True),
    (16.88, 49.15, "Slavkov (2. 12.)", 7, 3, "left", True),
    (17.11, 48.14, "Prešporok\n(mier 26. 12.)", 2, -22, "center", True),
]
for lon, lat, t, dx, dy, ha, v in body:
    if t:
        m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v)
m.nazov(13.0, 48.65, "Dunaj", velkost=7, voda=True)
m.nazov(7.0, 50.45, "Rýn", velkost=7, voda=True)
m.nazov(4.0, 47.6, "Francúzsko", velkost=8.5, farba=TMAVA)
m.nazov(11.6, 49.15, "Bavorsko", velkost=7.5, farba=TMAVA)
m.nazov(14.3, 47.05, "Rakúsko", velkost=8.5, farba=TMAVA)
m.legenda([("pochod Veľkej armády", CERVENA, "-"), ("Muratova jazda v Schwarzwalde (klam)", "#6E6E6E", "--")], poloha="upper right")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch05", "05-09-mapa-1805.svg"))
print("ok")
