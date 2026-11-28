"""Kap. 28: severný Tichý oceán – K-129 (1968), Halibut, Glomar Explorer (1974), Ivy Bells.
Miesto vraku podľa wiki-en-Project_Azorian: 40,1° s. š., 179,9° v. d. (približne).
Stanice SOSUS/AFTAC, ktoré zachytili zvuk: Adak, Point Sur (wiki-en-Project_Azorian).
Mapa prechádza cez 180. poludník: geometrie so zápornou dĺžkou sa posúvajú o 360°."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN, TEXT
from shapely.affinity import translate

m = Mapa("+proj=lcc +lat_1=30 +lat_2=55 +lat_0=40 +lon_0=-175 +datum=WGS84",
         (128, 14, 243, 63), velkost=(16, 11))
from shapely.geometry import box
from shapely.ops import unary_union
povodny = m._polygon
# [SM] časti so zápornou dĺžkou sa posunú o 360° a zlúčia so zvyškom: zmizne šev na 180. poludníku
# (Čukotka) a širší orez nekreslí falošnú hranicu ZSSR na 98° v. d.
m.orez = box(40, 0, 300, 89)
def cez_poludnik(geom, **kw):
    if not geom.is_valid:
        geom = geom.buffer(0)
    zap = geom.intersection(box(-180, -90, 0, 90))
    vych = geom.intersection(box(0, -90, 180, 90))
    povodny(unary_union([vych, translate(zap, xoff=360)]).buffer(0), **kw)
m._polygon = cez_poludnik
m.podklad(zvyraznit=["RUS"])

def L(lon):  # dĺžka v rozsahu 0 – 360
    return lon % 360

# trasa K-129 z Kamčatky (schematicky) a Glomar Explorer z Long Beach
m.trasa([(L(158.6), 52.9), (L(165), 47), (L(179.9), 40.1)], farba=TMAVA, sirka=1.0, styl=(0, (3, 2)), sipka=True)
m.trasa([(L(-118.2), 33.75), (L(-140), 37.5), (L(-160), 39.5), (L(179.95), 40.1)], farba=CERVENA, sirka=1.3, sipka=True)
m.krizik(L(179.9), 40.1, "K-129 (1968)", dx=-7, dy=-9, ha="right")
m.bod(L(158.6), 52.9, "Petropavlovsk-Kamčatskij", dx=7, dy=3)
m.bod(L(131.9), 43.1, "Vladivostok", dx=6, dy=-4)
m.bod(L(-176.6), 51.9, "Adak", dx=5, dy=-7)
m.bod(L(-121.9), 36.3, "Point Sur", dx=-6, dy=8, ha="right")
m.bod(L(-118.2), 33.75, "Long Beach", dx=5, dy=-8)
m.bod(L(-157.95), 21.35, "Pearl Harbor", dx=6, dy=-5)
m.bod(L(-177.37), 28.2, "Midway", dx=6, dy=-4)

m.nazov(L(150.2), 56.4, "Ochotské\nmore", velkost=7, voda=True)
m.ax.annotate("Ivy Bells (1971 – 1981)", m.p(L(152.5), 52.0), xytext=m.p(L(-168), 60.5), fontsize=7,
              color=CERVENA, fontweight="bold", ha="center", zorder=9,
              arrowprops=dict(arrowstyle="->", color=CERVENA, linewidth=0.9))
m.nazov(L(105), 60, "ZSSR", velkost=10, farba=TMAVA)
m.nazov(L(-150), 62.5, "Aljaška", velkost=7.5)
m.nazov(L(-112), 50, "Kanada", velkost=8)
m.nazov(L(-112), 40, "USA", velkost=8)
m.nazov(L(138), 37.5, "Japonsko", velkost=7)
m.nazov(L(-152), 24.5, "Havajské ostrovy", velkost=7)
m.nazov(L(-150), 45, "Tichý oceán", velkost=9, voda=True)
m.legenda([("Glomar Explorer, jún – júl 1974", CERVENA, "-"), ("K-129, február – marec 1968 (schematicky)", TMAVA, (0, (3, 2)))], poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch28", "28-08-mapa-pacifik.svg"))
print("ok")
