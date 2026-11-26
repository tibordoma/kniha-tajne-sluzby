"""Kap. 15: Cambridgeská päťka – útek Burgessa a Macleana 1951, Volkov 1945, Philbyho útek z Bejrútu 1963."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

m = Mapa("+proj=lcc +lat_1=38 +lat_2=54 +lon_0=20 +lat_0=45 +datum=WGS84", (-7, 31, 52, 58), velkost=(16, 11))
m.podklad()
# Máj 1951: Southampton – Saint-Malo – Rennes – Paríž – Bern – Zürich – Praha – Moskva
m.trasa([(-1.40, 50.90), (-2.02, 48.65), (-1.68, 48.11), (2.35, 48.86), (7.45, 46.95), (8.54, 47.37),
         (14.42, 50.08), (37.62, 55.75)], farba=CERVENA, sirka=1.3)
# Január 1963: Bejrút – Odesa loďou Dolmatova (podľa Philbyho)
m.trasa([(35.50, 33.89), (33.6, 34.1), (29.5, 35.2), (27.2, 36.3), (25.9, 38.2), (26.2, 40.05),
         (27.4, 40.55), (28.98, 41.0), (29.15, 41.25), (30.2, 43.2), (30.73, 46.48)],
        farba=TMAVA, sirka=1.2, styl="--")
body = [
    (0.12, 52.21, "Cambridge", 6, 4, "left", False, TMAVA),
    (-0.13, 51.51, "Londýn", 6, -3, "left", False, TMAVA),
    (-1.40, 50.90, "Southampton", -6, 3, "right", True, CERVENA),
    (-2.02, 48.65, "Saint-Malo", -6, 0, "right", False, TMAVA),
    (2.35, 48.86, "Paríž", -2, -8, "center", False, TMAVA),
    (7.45, 46.95, "Bern", 0, -9, "center", False, TMAVA),
    (8.54, 47.37, "Zürich", 6, -4, "left", False, TMAVA),
    (14.42, 50.08, "Praha", 0, 9, "center", True, CERVENA),
    (16.37, 48.21, "Viedeň (Philby 1933 – 1934)", 6, -5, "left", False, TMAVA),
    (37.62, 55.75, "Moskva", 0, 9, "center", True, CERVENA),
    (50.10, 53.20, "Kujbyšev", -2, -9, "center", False, TMAVA),
    (28.98, 41.01, "Istanbul (Volkov, 1945)", 7, -5, "left", True, CERVENA),
    (35.50, 33.89, "Bejrút (Philby, 1963)", 7, -3, "left", True, CERVENA),
    (30.73, 46.48, "Odesa", 6, 3, "left", False, TMAVA),
]
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
m.nazov(-3.6, 56.0, "Británia", velkost=7.5, farba=TMAVA)
m.nazov(0.6, 46.4, "Francúzsko", velkost=7.5, farba=TMAVA)
m.nazov(40, 50.5, "Sovietsky zväz", velkost=9, farba=TMAVA)
m.nazov(37.5, 37.9, "Turecko", velkost=7.5, farba=TMAVA)
m.nazov(34.5, 43.3, "Čierne\nmore", velkost=7.5, voda=True)
m.nazov(18.5, 34.5, "Stredozemné more", velkost=7.5, voda=True)
m.legenda([("útek Burgessa a Macleana, máj 1951", CERVENA, "-"),
           ("Philbyho útek loďou Dolmatova, január 1963 (podľa jeho slov)", TMAVA, "--")],
          poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch15", "15-09-mapa-patka.svg"))
print("ok")
