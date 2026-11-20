"""Kap. 12: miesta československého odboja 1939 – 1945 (A-54, Anthropoid, Silver A, Heydrichiáda)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

SIVA = "#7A7A7A"
m = Mapa("+proj=lcc +lat_1=48 +lat_2=51 +lon_0=16.5 +lat_0=49.5 +datum=WGS84", (12.0, 47.6, 21.0, 51.2), velkost=(16, 10))
m.podklad()
m.rieky(["Vltava", "Elbe", "Danube", "Morava"], mierka="10m")
# Gabčík: Skalka nad Váhom → Poľsko (1939, zjednodušene)
m.trasa([(18.03, 48.89), (18.685, 49.125), (19.9, 50.06)], farba=TMAVA, sirka=1.2, styl="--")
body = [
    (14.42, 50.08, "Praha", 2, -12, "center", True, CERVENA),
    (14.19, 50.14, "Lidice (10. 6. 1942)", -6, 7, "right", True, CERVENA),
    (14.73, 50.13, "Nehvizdy – zoskok\nAnthropoid (29. 12. 1941)", 4, 12, "left", False, TMAVA),
    (15.89, 49.84, "Ležáky (24. 6. 1942)", 6, -4, "left", True, CERVENA),
    (15.78, 50.04, "Pardubice", 6, 5, "left", False, TMAVA),
    (14.15, 50.51, "Terezín – poprava A-54\n(20. 4. 1945)", -6, 6, "right", False, TMAVA),
    (13.38, 49.75, "Plzeň", -6, -2, "right", False, TMAVA),
    (18.685, 49.125, "Poluvsie – rodisko\nJozefa Gabčíka", 7, -9, "left", False, TMAVA),
    (19.94, 50.06, "Krakov", 0, 10, "center", False, TMAVA),
    (18.03, 48.89, "Skalka nad Váhom", -6, -6, "right", False, TMAVA),
    (17.56, 47.88, "Gabčíkovo", 6, -2, "left", False, TMAVA),
]
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
m.nazov(15.2, 49.25, "Čechy a Morava", velkost=8.5, farba=TMAVA)
m.nazov(19.6, 48.6, "Slovensko", velkost=8.5, farba=TMAVA)
m.nazov(13.0, 50.9, "Nemecko", velkost=8, farba=TMAVA)
m.nazov(19.8, 50.75, "Poľsko", velkost=8, farba=TMAVA)
m.nazov(14.6, 48.0, "Rakúsko", velkost=7.5, farba=TMAVA)
m.nazov(20.5, 47.85, "Maďarsko", velkost=7.5, farba=TMAVA)
m.legenda([("Gabčíkov útek do Poľska (1939, zjednodušene)", TMAVA, "--")], poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch12", "12-09-mapa-odboj.svg"))
print("ok")
