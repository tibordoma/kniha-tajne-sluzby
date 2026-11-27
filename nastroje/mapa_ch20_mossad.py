"""Kap. 20: Mossad – Eichmannov let z Buenos Aires (1960, schematicky), proces v Jeruzaleme,
Mníchov 1972 a miesta operácie Boží hnev (Rím, Paríž, Bejrút, Lillehammer) a Bratislava (Wisliceny 1940 – 1944).
Pramene: wiki-en-Capture_of_Adolf_Eichmann, -Munich_massacre, -Operation_Wrath_of_God,
-1973_Israeli_raid_in_Lebanon, -Lillehammer_affair, Wisliceny UK-81. Trasa letu len schematická (medzipristátia neuvedené).
"""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN, TEXT

m = Mapa("+proj=lcc +lat_1=35 +lat_2=60 +lon_0=15 +lat_0=47 +datum=WGS84", (-12, 28.5, 44, 64), velkost=(16, 12.5))
m.podklad_dobovy(zvyraznit=("ISR",))
m.trasa([(-12, 34.0), (34.88, 32.0)], farba=CERVENA, sirka=1.4, styl="--", sipka=True)
body = [
    (34.88, 32.0, "Lod (prílet, máj 1960)", -7, -12, "right", True, CERVENA),
    (35.21, 31.78, "Jeruzalem\n(proces 1961)", 6, -16, "left", False, TMAVA),
    (11.55, 48.18, "Mníchov (5. 9. 1972)", 0, 10, "center", True, CERVENA),
    (12.48, 41.90, "Rím (10/1972)", 6, -2, "left", False, TMAVA),
    (2.35, 48.86, "Paríž (12/1972)", -6, 2, "right", False, TMAVA),
    (35.50, 33.89, "Bejrút (4/1973, 1/1979)", -7, 6, "right", True, CERVENA),
    (10.47, 61.12, "Lillehammer (21. 7. 1973)", 6, -2, "left", True, CERVENA),
    (17.11, 48.15, "Bratislava (Wisliceny 1940 – 1944)", 6, -4, "left", False, TMAVA),
]
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
m.ax.text(*m.p(-3.5, 30.6), "let z Buenos Aires\n(20. – 21. 5. 1960)", ha="center", va="center", fontsize=7.5,
          color=CERVENA, fontstyle="italic", zorder=9)
m.nazov(17.5, 37.4, "Stredozemné more", velkost=8, voda=True)
m.legenda([("Eichmannov let do Izraela (schematicky)", CERVENA, "--")], poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch20", "20-09-mapa-mossad.svg"))
print("ok")
