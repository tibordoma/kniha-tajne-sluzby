"""Mapa ku kap. 26: centrum Moskvy -- Spaso House (rezidencia veľvyslanca
USA, kde v rokoch 1945 -- 1952 visel erb s plošticou), budovy amerického
veľvyslanectva (Mochovaja 1934 -- 1953, Novinský bulvár od 1953, nová budova
od 2000), Kremeľ a Lubianka. Podklad: OpenStreetMap (raw/mapy/osm/)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import PlanMesta, CERVENA, TMAVA, KOREN

m = PlanMesta("moskva-centrum", rozsah=(37.566, 55.740, 37.640, 55.766), velkost=(16, 10.5))
m.podklad(zvyraznit=("Московский Кремль", "Спасо-хаус", "Посольство США"))

m.bod(37.58812, 55.75091, "Spaso House\n(rezidencia veľvyslanca,\nerb s plošticou 1945 – 1952)", velky=True, tucne=True, dx=8, dy=-6)
m.bod(37.5791, 55.75619, "veľvyslanectvo USA\n(od 1953, nová budova od 2000)", velky=True, tucne=True, dx=8, dy=10)
m.bod(37.6124, 55.7552, "veľvyslanectvo USA\n1934 – 1953 (Mochovaja)", velky=True, tucne=True, dx=-8, ha="right", dy=6)
m.bod(37.62682, 55.75957, "Lubianka\n(NKVD, neskôr KGB)", velky=True, tucne=True, farba=TMAVA, dx=-8, dy=10, ha="right")
m.nazov(37.6175, 55.7500, "Kremeľ", velkost=8.5, farba=TMAVA)
m.nazov(37.627, 55.7489, "rieka Moskva", velkost=7, voda=True)
m.mierka(500)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch26", "26-01-mapa-moskva.svg"))
print("ok")
