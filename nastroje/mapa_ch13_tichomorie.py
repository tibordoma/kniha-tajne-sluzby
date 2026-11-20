"""Kap. 13: Tichomorie 1941 – 1945 (Sorge v Tokiu, Pearl Harbor, Midway, Guadalcanal, Bougainville, Iwodžima).
Mapa prechádza cez 180. poludník: súš sa kreslí aj posunutá o 360°, body východne od neho majú lon > 180."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from shapely.affinity import translate
from shapely.geometry import box
from mapy import Mapa, CERVENA, TMAVA, KOREN, SUS, SUS_HRANICA, krajiny

m = Mapa("+proj=lcc +lat_1=10 +lat_2=40 +lon_0=170 +lat_0=20 +datum=WGS84", (112, -14, 212, 52), velkost=(16, 11))
m.orez = box(80, -40, 260, 75)
for kod, g in krajiny().items():
    for gg in (g, translate(g, xoff=360)):
        m._polygon(gg, facecolor=SUS, edgecolor=SUS_HRANICA, linewidth=0.35, zorder=1)
body = [
    (139.69, 35.69, "Tokio – Sorge (1933 – 1941)", 7, -2, "left", True, CERVENA),
    (121.47, 31.23, "Šanghaj (Sorge\n1930 – 1932)", -6, -8, "right", False, TMAVA),
    (202.05, 21.35, "Pearl Harbor (7. 12. 1941),\nStation HYPO", -6, -12, "right", True, CERVENA),
    (182.63, 28.21, "Midway (4. – 7. 6. 1942)", 0, 9, "center", True, CERVENA),
    (160.0, -9.6, "Guadalcanal", 6, -4, "left", False, TMAVA),
    (155.5, -6.5, "Bougainville – zostrelenie\nJamamota (18. 4. 1943)", -6, 6, "right", False, TMAVA),
    (141.32, 24.78, "Iwodžima (1945)", 6, -2, "left", False, TMAVA),
]
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
m.nazov(170, 5, "Tichý oceán", velkost=9, voda=True)
m.nazov(141, 42.5, "Japonsko", velkost=7.5, farba=TMAVA)
m.nazov(113.5, 40, "Čína", velkost=8, farba=TMAVA)
m.nazov(142, -4, "Nová Guinea", velkost=6.5, farba=TMAVA)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch13", "13-09-mapa-tichomorie.svg"))
print("ok")
