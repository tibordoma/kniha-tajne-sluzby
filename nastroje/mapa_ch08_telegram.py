"""Kap. 8: cesty Zimmermannovho telegramu (január 1917) – zjednodušene.
Americká diplomatická linka Berlín – Kodaň – (britské káble) – Washington, odtiaľ
obchodným telegrafom do Mexika; „švédska okľuka“ Štokholm – Buenos Aires – Mexiko;
rádio Nauen – Sayville. Všetky káblové cesty viedli cez britské uzly."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

m = Mapa("+proj=robin +lon_0=-40 +datum=WGS84", (-112, -40, 26, 64), velkost=(16, 10.5))
m.podklad(hranice=False)
MODRA = "#3D4A57"
# americká diplomatická linka
m.trasa([(13.4, 52.5), (12.6, 55.7), (-0.1, 51.5), (-77.0, 38.9)], farba=CERVENA, sirka=1.6, sipka=True)
m.trasa([(-77.0, 38.9), (-94.8, 29.3), (-99.1, 19.4)], farba=CERVENA, sirka=1.3, styl=(0, (4, 1.5, 1, 1.5)), sipka=True)
# švédska okľuka
m.trasa([(18.1, 59.3), (-0.1, 51.5), (-58.4, -34.6), (-99.1, 19.4)], farba=MODRA, sirka=1.3, styl="--", sipka=True)
# rádio
m.trasa([(12.9, 52.6), (-73.1, 40.7)], farba="#8A8A8A", sirka=1.1, styl=":", sipka=True)
body = [
    (13.4, 52.5, "Berlín", 8, -9, "left", True),
    (18.1, 59.3, "Štokholm", 7, 3, "left", False),
    (12.6, 55.7, "Kodaň", -2, 9, "right", False),
    (-0.1, 51.5, "Londýn\n(Miestnosť 40)", -24, -12, "right", True),
    (-77.0, 38.9, "Washington", -8, 2, "right", True),
    (-99.1, 19.4, "Mexiko", -8, -2, "right", True),
    (-58.4, -34.6, "Buenos Aires", 8, -2, "left", False),
    (-73.1, 40.7, "Sayville", 6, -5, "left", False),
]
for lon, lat, t, dx, dy, ha, v in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v)
m.nazov(-42, 30, "Atlantický oceán", velkost=8, voda=True)
m.legenda([("americká diplomatická linka (16. 1. 1917)", CERVENA, "-"), ("obchodný telegraf cez Galveston (19. 1.)", CERVENA, (0, (4, 1.5, 1, 1.5))),
           ("„švédska okľuka“", MODRA, "--"),
           ("rádio Nauen – Sayville", "#8A8A8A", ":")], poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch08", "08-01-mapa-telegram.svg"))
print("ok")
