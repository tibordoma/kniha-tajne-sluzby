"""Kap. 10: operácia Fortitude South (1944) – fiktívna armáda v Kente, Pas-de-Calais a Normandia."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

SIVA = "#6E6E6E"
m = Mapa("+proj=tmerc +lon_0=0.5 +lat_0=50.5 +k=0.9996 +datum=WGS84", (-2.6, 48.2, 3.6, 52.3), velkost=(16, 10.5))
m.podklad_10m()
m.trasa([(1.1, 51.2), (1.75, 50.85)], farba=SIVA, sirka=1.6, styl="--")
m.trasa([(-1.1, 50.75), (-0.75, 49.5)], farba=CERVENA, sirka=1.9)
body = [
    (1.08, 51.28, "Kent: fiktívna 1. armádna skupina USA\n(FUSAG, „generál Patton“)", -8, -4, "right", True),
    (1.86, 50.95, "Pas-de-Calais:\nnemecká 15. armáda čaká", 8, 4, "left", True),
    (-0.6, 49.33, "Normandia: skutočné vylodenie\n(6. 6. 1944)", 8, -10, "left", True),
    (-1.09, 50.8, "Portsmouth", -7, 4, "right", False),
    (-0.13, 51.5, "Londýn (Garbo)", -7, 7, "right", False),
]
for lon, lat, t, dx, dy, ha, v in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v)
m.nazov(0.6, 50.2, "Lamanšský prieliv", velkost=8, voda=True)
m.nazov(2.3, 49.75, "Francúzsko", velkost=8.5, farba=TMAVA)
m.nazov(-1.6, 51.9, "Anglicko", velkost=8.5, farba=TMAVA)
m.legenda([("hrozba, ktorej mali Nemci veriť", SIVA, "--"), ("skutočné vylodenie", CERVENA, "-")], poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch10", "10-02-mapa-fortitude.svg"))
print("ok")
