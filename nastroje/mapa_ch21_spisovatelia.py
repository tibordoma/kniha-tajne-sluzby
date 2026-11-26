"""Kap. 21: Špióni s perom – kde spisovatelia slúžili tajným službám.
Londýn (MI6, námorná rozviedka), Atény (Mackenzie 1916), Freetown (Greene),
Lisabon (nemeckí agenti s vymyslenými hláseniami), Washington a New York (Dahl, BSC),
Havana (Náš človek v Havane), Jamajka (Goldeneye), Bonn a Hamburg (le Carré),
Drážďany (Forsyth 1973), Biafra (Forsyth 1967 – 1970), Moskva (Greene u Philbyho 1987).
Pramene: wiki-en-Graham_Greene, -Our_Man_in_Havana, -Roald_Dahl, -British_Security_Coordination,
-Ian_Fleming, -Goldeneye_(estate), -John_le_Carré, -Frederick_Forsyth, -Compton_Mackenzie, AFP 2015.
"""
import sys, os, json
sys.path.insert(0, os.path.dirname(__file__))
from shapely.geometry import shape
from mapy import Mapa, CERVENA, TMAVA, KOREN, ZVYRAZNENIE

m = Mapa("+proj=robin +lon_0=-25 +datum=WGS84", (-98, 2, 50, 60), velkost=(16, 9.5))
m.podklad(zvyraznit=("GBR",))
with open(os.path.join(KOREN, "raw", "mapy", "ndr-1949-1990.geojson")) as f:
    ndr = shape(json.load(f)["features"][0]["geometry"])
m._polygon(ndr, facecolor=ZVYRAZNENIE, edgecolor=TMAVA, linewidth=0.6, zorder=2)
body = [
    (-0.13, 51.51, "Londýn", -6, -9, "right", True, CERVENA),
    (7.10, 50.73, None, 0, 0, "left", False, TMAVA),
    (9.99, 53.55, "Hamburg a Bonn (le Carré)", 3, 14, "left", False, TMAVA),
    (13.74, 51.05, "Drážďany\n(Forsyth 1973)", 5, -12, "left", True, CERVENA),
    (37.62, 55.75, "Moskva (Greene\nu Philbyho 1987)", 5, -4, "left", False, TMAVA),
    (23.73, 37.98, "Atény\n(Mackenzie 1916)", 5, -7, "left", False, TMAVA),
    (-9.14, 38.72, "Lisabon", -5, -3, "right", False, TMAVA),
    (-13.23, 8.48, "Freetown (Greene)", -5, -2, "right", True, CERVENA),
    (7.49, 5.53, "Biafra\n(Forsyth 1967 – 1970)", 5, -10, "left", True, CERVENA),
    (-77.04, 38.91, "Washington\n(Dahl 1942)", 5, -12, "left", True, CERVENA),
    (-73.98, 40.76, "New York (BSC)", 5, 2, "left", False, TMAVA),
    (-82.38, 23.13, "Havana", -5, 2, "right", False, TMAVA),
    (-76.95, 18.40, "Goldeneye\n(Fleming 1952)", 5, -10, "left", True, CERVENA),
]
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
m.nazov(-42, 32, "Atlantický oceán", velkost=8, voda=True)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch21", "21-09-mapa-spisovatelia.svg"))
print("ok")
