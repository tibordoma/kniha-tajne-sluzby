"""Kap. 27: dolet sovietskych rakiet z Kuby (1962). Kruhy z okolia San Cristóbalu:
R-12 / SS-4 asi 2 000 km, R-14 / SS-5 asi 4 500 km (wiki-en-Cuban_Missile_Crisis).
Miesta: San Cristóbal, Sagua la Grande, Havana, Banes (zostrelený Anderson), Guantánamo,
McCoy AFB pri Orlande (pristál Heyser)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN, TEXT, HALO
from pyproj import Geod

m = Mapa("+proj=lcc +lat_1=20 +lat_2=45 +lat_0=32 +lon_0=-88 +datum=WGS84",
         (-128, 8, -58, 54), velkost=(16, 12.5))
m.podklad(zvyraznit=["CUB"])
m.hranice_statov("USA", sirka=0.4)

geod = Geod(ellps="WGS84")
SC = (-83.05, 22.72)
for km, styl, popis, az in ((2000, "-", "SS-4: asi 2 000 km", 300), (4500, (0, (4, 2.5)), "SS-5: asi 4 500 km", 312)):
    pts = []
    for a in range(0, 361, 3):
        lon, lat, _ = geod.fwd(SC[0], SC[1], a, km * 1000)
        pts.append(m.p(lon, lat))
    xs, ys = zip(*pts)
    m.ax.plot(xs, ys, color=CERVENA, linewidth=1.3, linestyle=styl, zorder=6)
    lon, lat, _ = geod.fwd(SC[0], SC[1], az, km * 1000)
    x, y = m.p(lon, lat)
    m.ax.annotate(popis, (x, y), xytext=(9, 2), textcoords="offset points", fontsize=7.5,
                  color=TMAVA, fontweight="bold", zorder=9, path_effects=HALO)

m.bod(-83.05, 22.72, "San Cristóbal", tucne=True, dx=-6, dy=-7, ha="right")
m.bod(-80.08, 22.81, "Sagua la Grande", dx=4, dy=7)
m.bod(-82.38, 23.13, "Havana", dx=-6, dy=6, ha="right")
m.krizik(-75.77, 20.91, "Banes", dx=5, dy=7)
m.bod(-75.15, 19.90, "Guantánamo", dx=6, dy=-6)
m.bod(-81.33, 28.43, "McCoy (Orlando)", dx=6)
m.bod(-77.04, 38.90, "Washington", dx=6)
m.bod(-74.00, 40.71, "New York", dx=6)
m.bod(-87.63, 41.88, "Chicago", dx=6)
m.bod(-95.37, 29.76, "Houston", dx=6)
m.bod(-99.13, 19.43, "Mexiko", dx=6)

m.nazov(-100, 39, "USA", velkost=11)
m.nazov(-81.2, 27.0, "Florida", velkost=7)
m.nazov(-80.9, 20.75, "Kuba", velkost=8, farba=TMAVA)
m.nazov(-88, 25.5, "Mexický záliv", velkost=7, voda=True)
m.nazov(-68.5, 30.8, "Atlantický\noceán", velkost=8, voda=True)
m.legenda([("dolet SS-4", CERVENA, "-"), ("dolet SS-5", CERVENA, (0, (4, 2.5)))], poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch27", "27-09-mapa-kuba.svg"))
print("ok")
