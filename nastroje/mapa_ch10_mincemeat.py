"""Kap. 10: operácia Mincemeat (1943) – Huelva, klamné ciele a skutočný cieľ."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

SIVA = "#6E6E6E"
m = Mapa("+proj=lcc +lat_1=35 +lat_2=45 +lon_0=9 +lat_0=40 +datum=WGS84", (-11.5, 32.5, 27.5, 48.5), velkost=(16, 10.5))
m.podklad()
m.trasa([(-11.0, 52.0), (-10.0, 38.0), (-7.2, 37.0)], farba=CERVENA, sirka=1.4, styl=":")
m.trasa([(-6.95, 37.26), (-6.2, 36.5)], farba=SIVA, sirka=1.1, styl="--", sipka=False)
m.trasa([(-6.2, 36.5), (-3.7, 40.42)], farba=SIVA, sirka=1.1, styl="--")
m.trasa([(4.5, 46.5), (13.0, 45.5), (22.94, 40.64)], farba=SIVA, sirka=1.4, styl=(0, (4, 1.5, 1, 1.5)))
m.trasa([(10.18, 36.8), (13.6, 37.3)], farba=CERVENA, sirka=1.8)
body = [
    (-6.95, 37.26, "Huelva (30. 4. 1943)", 6, 7, "left", True),
    (-6.2, 36.5, "San Fernando", 6, -7, "left", False),
    (-3.7, 40.42, "Madrid (Abwehr)", 6, 4, "left", False),
    (14.0, 37.5, "Sicília – skutočný cieľ\n(9. – 10. 7. 1943)", 8, -10, "left", True),
    (9.0, 40.0, "Sardínia\n(klamný cieľ)", -8, 0, "right", False),
    (22.0, 37.6, "Grécko\n(klamný cieľ)", 6, -8, "left", False),
    (22.94, 40.64, "Solún", 6, 6, "left", False),
    (10.18, 36.8, "Tunis", -7, -6, "right", False),
]
for lon, lat, t, dx, dy, ha, v in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v)
m.nazov(-4.0, 39.3, "Španielsko", velkost=8.5, farba=TMAVA)
m.nazov(4.5, 38.6, "Stredozemné more", velkost=8, voda=True)
m.nazov(2.5, 46.6, "Francúzsko", velkost=8.5, farba=TMAVA)
m.nazov(12.5, 42.6, "Taliansko", velkost=8, farba=TMAVA)
m.legenda([("ponorka Seraph z Greenocku", CERVENA, ":"), ("cesta kufríka s dokumentmi", SIVA, "--"),
           ("1. tanková divízia z Francúzska do Solúnu", SIVA, (0, (4, 1.5, 1, 1.5))),
           ("vylodenie spojencov", CERVENA, "-")], poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch10", "10-01-mapa-mincemeat.svg"))
print("ok")
