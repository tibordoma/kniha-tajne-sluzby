"""Kap. 33: Päť očí (UKUSA) a vybrané odpočúvacie stanice podľa správy Európskeho parlamentu (2001),
wiki-en-ECHELON a wiki-en-UKUSA_Agreement; Bude (Morwenstow) a Yakima ako prvé satelitné stanice;
Fort Meade a Cheltenham ako centrály NSA a GCHQ. Polohy približné."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

m = Mapa("+proj=robin +lon_0=0 +datum=WGS84", (-180, -50, 180, 72), velkost=(16, 8.6))
m.podklad(zvyraznit=("USA", "CAN", "GBR", "AUS", "NZL"))
body = [
    (-76.77, 39.11, "Fort Meade (NSA)", 6, -6, "left", True, CERVENA),
    (-2.12, 51.90, "Cheltenham (GCHQ)", -8, -3, "right", True, CERVENA),
    (-1.69, 54.01, "Menwith Hill", 5, 7, "left", False, TMAVA),
    (-4.55, 50.89, "Bude", -8, -9, "right", False, TMAVA),
    (12.01, 47.86, "Bad Aibling", 6, -3, "left", False, TMAVA),
    (33.88, 35.09, "Ayios Nikolaos (Cyprus)", 6, -4, "left", False, TMAVA),
    (-120.36, 46.68, "Yakima", -6, 4, "right", False, TMAVA),
    (-79.28, 38.51, "Sugar Grove", -6, 4, "right", False, TMAVA),
    (141.37, 40.70, "Misawa", 6, 2, "left", False, TMAVA),
    (133.74, -23.80, "Pine Gap", 6, 2, "left", False, TMAVA),
    (114.84, -28.69, "Geraldton", -6, -2, "right", False, TMAVA),
    (173.74, -41.58, "Waihopai", -8, -4, "right", False, TMAVA),
]
m.krizik(-122.40, 37.78, "San Francisco\n(Folsom Street 611)", dx=-7, dy=-12, ha="right")
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
m.nazov(-35, 15, "Atlantický\noceán", velkost=7.5, voda=True)
m.nazov(-140, 10, "Tichý\noceán", velkost=7.5, voda=True)
m.nazov(78, -22, "Indický\noceán", velkost=7.5, voda=True)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch33", "33-06-mapa-paet-oci.svg"))
print("ok")
