"""Kap. 17: ilegáli – Abelova cesta do Ameriky 1948 a miesta prípadov a výmen 1957 – 2024.
Pramene: wiki-en-Rudolf_Abel (Moskva – Varšava – Československo – Švajčiarsko – Paríž – Le Havre – Quebec –
Montreal – USA), wiki-en-Portland_spy_ring, wiki-en-Illegals_Program, wiki-en-2024_Ankara_prisoner_exchange.
"""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

m = Mapa("+proj=lcc +lat_1=35 +lat_2=60 +lon_0=-20 +lat_0=48 +datum=WGS84", (-84, 34, 46, 62), velkost=(16, 9.5))
m.podklad()
# Abelova cesta 1948 (schematicky; úsek cez Československo a Švajčiarsko len približne)
m.trasa([(37.62, 55.75), (21.01, 52.23), (14.42, 50.08), (8.54, 47.37), (2.35, 48.86), (0.11, 49.49),
         (-30, 50), (-71.21, 46.81), (-73.57, 45.50), (-73.95, 40.65)], farba=CERVENA, sirka=1.2, styl="--")
body = [
    (-73.95, 40.65, "New York\n(Abel 1948 – 1957;\nMurphyovci, Chapmanová 2010)", 6, -16, "left", True, CERVENA),
    (-71.21, 46.81, "Quebec", -6, 3, "right", False, TMAVA),
    (-0.13, 51.51, "Londýn (Lonsdale,\nKrogerovci)", -6, 8, "right", True, CERVENA),
    (-2.43, 50.55, "Portland", -6, -6, "right", False, TMAVA),
    (2.35, 48.86, "Paríž (Häyhänen 1957)", 2, -13, "center", False, TMAVA),
    (14.42, 50.08, "Praha", 6, 5, "left", False, TMAVA),
    (13.40, 52.52, "Berlín (výmeny\n1962, 1964)", -6, 8, "right", False, TMAVA),
    (16.37, 48.21, "Viedeň (2010)", 6, -2, "left", True, CERVENA),
    (14.51, 46.06, "Ľubľana (Dulcevovci)", 6, -6, "left", False, TMAVA),
    (32.85, 39.93, "Ankara (2024)", 0, 10, "center", True, CERVENA),
    (37.62, 55.75, "Moskva", 6, 3, "left", True, CERVENA),
]
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
m.nazov(-40, 42, "Atlantický\noceán", velkost=8, voda=True)
m.legenda([("Abelova cesta do Ameriky, 1948 (schematicky)", CERVENA, "--")], poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch17", "17-09-mapa-ilegali.svg"))
print("ok")
