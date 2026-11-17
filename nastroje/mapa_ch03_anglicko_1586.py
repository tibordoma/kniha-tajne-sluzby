"""Kap. 3: miesta Babingtonovho sprisahania v Anglicku, 1586."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

m = Mapa("+proj=tmerc +lon_0=-2 +lat_0=53 +k=0.9996 +datum=WGS84", (-6.5, 50.0, 2.2, 55.9), velkost=(10, 12))
m.podklad()
body = [
    (-1.977, 52.853, "Chartley (Máriino väzenie)", 0, 11, "center", True),
    (-1.636, 52.807, "Burton (sládok)", 7, -5, "left", False),
    (-2.053, 52.799, "Tixall", -7, -4, "right", False),
    (-0.437, 52.525, "Fotheringhay\n(súd a poprava)", 7, -6, "left", True),
    (-0.128, 51.507, "Londýn (Walsingham, Phelippes)", -7, -7, "right", True),
]
for lon, lat, t, dx, dy, ha, v in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v)
m.nazov(-1.6, 54.7, "Anglicko", velkost=9, farba=TMAVA)
m.nazov(1.4, 50.3, "Lamanšský prieliv", velkost=5.5, voda=True)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch03", "03-01-mapa-anglicko-1586.svg"))
print("ok")
