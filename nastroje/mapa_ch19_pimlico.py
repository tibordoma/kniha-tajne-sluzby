"""Kap. 19: útek Olega Gordijevského (operácia Pimlico), 19. – 20. júla 1985.

Trasa schematicky: Moskva – vlak do Leningradu – stretnutie južne od Vyborgu – v kufri auta cez hranicu
pri Vaalimaa – Fínsko – Nórsko (odtiaľ letecky do Británie). Pramene: wiki-en-Oleg_Gordievsky,
Foy 2019 (recenzia Macintyre, Studies in Intelligence 63/1). Presné miesto stretnutia len približne.
"""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN, TEXT

m = Mapa("+proj=lcc +lat_1=56 +lat_2=66 +lon_0=28 +lat_0=60 +datum=WGS84", (21.5, 54.9, 40.0, 64.2), velkost=(16, 12))
m.podklad(zvyraznit=("RUS", "EST", "LVA", "LTU", "BLR", "UKR"), zvyraznenie="#E2C3BF")
# vlak Moskva – Leningrad a sám ďalej k miestu stretnutia južne od Vyborgu
m.trasa([(37.62, 55.75), (30.31, 59.94), (28.95, 60.55)], farba=TMAVA, sirka=1.2, styl="--", sipka=False)
# autom Leningrad – stretnutie – hranica – cez Fínsko do Nórska (schematicky)
m.trasa([(28.95, 60.55), (27.80, 60.57), (26.95, 60.87), (25.9, 62.0), (25.8, 63.7)],
        farba=CERVENA, sirka=1.6, sipka=True)
body = [
    (37.62, 55.75, "Moskva (19. 7. 1985:\nbeh a útek pred sledovaním)", -6, -12, "right", True, CERVENA),
    (30.31, 59.94, "Leningrad", -7, -8, "right", True, TMAVA),
    (28.95, 60.55, "stretnutie s autami\nbritských diplomatov", 7, 7, "left", False, TMAVA),
    (27.80, 60.57, "hranica\n(Vaalimaa)", -8, -9, "right", True, CERVENA),
    (24.94, 60.17, "Helsinki", -6, -4, "right", False, TMAVA),
]
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
m.nazov(36.3, 57.6, "ZSSR", velkost=9, farba=TMAVA)
m.nazov(23.6, 62.6, "Fínsko", velkost=8.5, farba=TEXT)
m.nazov(25.9, 59.72, "Fínsky záliv", velkost=7.5, voda=True)
m.ax.annotate("ďalej do Nórska, odtiaľ\nletecky do Británie", m.p(25.8, 63.7), xytext=(-7, -6), textcoords="offset points",
              ha="right", va="top", fontsize=7.5, color=CERVENA, fontstyle="italic", zorder=9)
m.legenda([("vlakom do Leningradu a ďalej k miestu stretnutia", TMAVA, "--"), ("v kufri auta a ďalej cez Fínsko (schematicky)", CERVENA, "-")], poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch19", "19-09-mapa-pimlico.svg"))
print("ok")
