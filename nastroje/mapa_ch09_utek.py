"""Kap. 9: miesta príbehu Enigmy a útek poľských lúštiteľov 1939 – 1943."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

SIVA = "#8A8A8A"
m = Mapa("+proj=lcc +lat_1=40 +lat_2=50 +lon_0=8 +lat_0=45 +datum=WGS84", (-10.5, 34.8, 28.5, 54.5), velkost=(16, 11.5))
m.podklad()
# 1939: Varšava → Rumunsko → Bukurešť → Paríž
m.trasa([(21.0, 52.2), (24.0, 50.0), (25.2, 48.26), (26.1, 44.43)], farba=CERVENA, sirka=1.5)
m.trasa([(26.1, 44.43), (16.0, 45.8), (2.74, 48.75)], farba=CERVENA, sirka=1.2, styl="--")
# 1940 – 1943: Bruno → Cadix → Pyreneje → Španielsko → Gibraltár → Londýn
m.trasa([(2.74, 48.75), (4.42, 44.01)], farba=CERVENA, sirka=1.5)
m.trasa([(4.42, 44.01), (2.90, 42.70), (1.46, 42.36), (0.62, 41.62), (-3.7, 40.42), (-8.6, 38.9)], farba=CERVENA, sirka=1.5, sipka=False)
m.trasa([(-8.6, 38.9), (-5.35, 36.14)], farba=CERVENA, sirka=1.2, styl=":")
m.trasa([(-5.35, 36.14), (-10.4, 41.0), (-6.5, 48.4), (-0.24, 51.6)], farba=CERVENA, sirka=1.2, styl=":")
# Różycki: Alžír → (Lamoricière, pri Baleároch)
m.trasa([(3.06, 36.75), (3.9, 39.6)], farba=SIVA, sirka=1.1, styl="--", sipka=False)
body = [
    (21.0, 52.23, "Varšava a Pyry\n(Biuro Szyfrów)", 6, 8, "left", True),
    (26.1, 44.43, "Bukurešť (sept. 1939)", -7, -9, "right", False),
    (2.74, 48.75, "PC Bruno pri Paríži\n(1939 – 1940)", -8, 4, "right", True),
    (4.42, 44.01, "Cadix pri Uzès\n(1940 – 1942)", 7, 2, "left", True),
    (1.46, 42.36, "Pyreneje (29. 1. 1943)", 6, -8, "left", False),
    (-3.7, 40.42, "Madrid", 0, 8, "center", False),
    (-5.35, 36.14, "Gibraltár", -6, -7, "right", False),
    (-0.74, 52.0, "Bletchley Park", -7, 4, "right", True),
    (-0.24, 51.55, "Londýn (3. 8. 1943)", 6, -8, "left", False),
    (5.86, 50.59, "Verviers (Schmidt, 1931)", 6, 3, "left", False),
    (3.06, 36.75, "Alžír", 6, -5, "left", False),
]
for lon, lat, t, dx, dy, ha, v in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v)
m.bod(3.9, 39.6, "Lamoricière (Różycki, 9. 1. 1942)", dx=7, dy=4, ha="left", farba=SIVA)
m.nazov(-5.2, 45.2, "Atlantický oceán", velkost=8, voda=True)
m.nazov(6.5, 38.3, "Stredozemné more", velkost=8, voda=True)
m.nazov(0.9, 46.3, "Francúzsko", velkost=8.5, farba=TMAVA)
m.nazov(-8.2, 40.3, "Portugalsko", velkost=7, farba=TMAVA)
m.nazov(-3.8, 39.4, "Španielsko", velkost=8, farba=TMAVA)
m.nazov(19.3, 51.1, "Poľsko", velkost=8.5, farba=TMAVA)
m.nazov(22.6, 46.4, "Rumunsko", velkost=8, farba=TMAVA)
m.nazov(11.5, 52.0, "Nemecko", velkost=8.5, farba=TMAVA)
m.legenda([("útek poľských lúštiteľov", CERVENA, "-"), ("cesta zjednodušene", CERVENA, "--"),
           ("loďou a lietadlom", CERVENA, ":")], poloha="lower right")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch09", "09-09-mapa-utek.svg"))
print("ok")
