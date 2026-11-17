"""Ukážkový plán mesta: centrum Moskvy -- Spaso House (rezidencia
veľvyslanca USA, kde visel erb s plošticou), veľvyslanectvo USA,
Kremeľ a Lubianka. Polohy budov z OpenStreetMap (raw/mapy/osm/)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import PlanMesta, CERVENA, TMAVA, KOREN

m = PlanMesta("moskva-centrum", rozsah=(37.565, 55.739, 37.645, 55.768), velkost=(16, 10.5))
m.podklad(zvyraznit=("Московский Кремль",))

m.bod(37.58834, 55.75086, "Spaso House\n(rezidencia veľvyslanca USA)", velky=True, tucne=True, dx=8, dy=-4)
m.bod(37.57936, 55.75605, "veľvyslanectvo USA\n(od roku 1953)", velky=True, tucne=True, dx=-8, ha="right")
m.bod(37.62682, 55.75957, "Lubianka\n(sídlo KGB)", velky=True, tucne=True, farba=TMAVA, dx=8)
m.nazov(37.6175, 55.7500, "Kremeľ", velkost=8.5, farba=TMAVA)
m.nazov(37.6105, 55.7466, "rieka Moskva", velkost=6.5, voda=True)
m.mierka(500)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ukazka", "00-03-plan-moskva.svg"))
print("ok")
