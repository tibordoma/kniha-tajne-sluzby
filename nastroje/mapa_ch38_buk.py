"""Kap. 38: trasa raketového systému Buk 17. – 18. 7. 2014 podľa Bellingcatu (Origin of the Separatists' Buk, 8. 11. 2014)
a JIT (28. 9. 2016): Doneck (foto Paris Match, asi 11:00) – Zuhres – Torez (asi 12:30) – Snižne (asi 13:30) – pole pri
Pervomajskom (odpálenie, JIT); trosky MH17 pri Hrabove; video z Luhanska 18. 7. (chýba raketa); návrat do Ruska.
Trasa zjednodušená, polohy približné.
Upravené po kontrole Časti VI (2026-11-30): popis Snižného mimo trasy, legenda aj pre úsek do Ruska, mierka 20 km."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN, TEXT

m = Mapa("+proj=lcc +lat_1=47 +lat_2=49 +lat_0=48.2 +lon_0=38.8 +datum=WGS84", (37.5, 47.62, 40.3, 48.8), velkost=(16, 9.5))
m.podklad(zvyraznit=("UKR",))
cesta = [(37.80, 48.00), (37.97, 48.04), (38.27, 48.02), (38.45, 48.05), (38.61, 48.03), (38.77, 48.03), (38.763, 47.975)]
m.trasa(cesta, farba=CERVENA, sirka=1.6, sipka=True)
m.trasa([(38.77, 48.03), (39.05, 48.30), (39.31, 48.57)], farba=CERVENA, sirka=1.2, styl=(0, (4, 2.5)), sipka=True)
m.trasa([(39.31, 48.57), (39.95, 48.40)], farba=TMAVA, sirka=1.0, styl=(0, (2, 2)), sipka=True)
m.bod(37.80, 48.00, "Doneck\n(asi 11:00)", dx=0, dy=-14, ha="center", velky=True)
m.bod(38.27, 48.02, "Zuhres", dx=0, dy=-9, ha="center")
m.bod(38.61, 48.03, "Torez\n(asi 12:30)", dx=-4, dy=-14, ha="center")
m.bod(38.77, 48.03, "Snižne (asi 13:30)", dx=9, dy=-1)
m.bod(38.763, 47.975, "pole pri Pervomajskom\n(odpálenie, 16:20)", dx=8, dy=-8, velky=True, tucne=True)
m.krizik(38.65, 48.13, "trosky MH17\n(Hrabove)", dx=-10, dy=10, ha="right")
m.bod(39.31, 48.57, "Luhansk\n(18. 7., chýba raketa)", dx=-16, dy=-12, ha="right")
m.nazov(38.15, 48.55, "UKRAJINA", velkost=10, farba=TMAVA)
m.nazov(39.3, 47.72, "RUSKO", velkost=10, farba="#6E675D")
m.legenda([("17. 7. 2014 (podľa fotografií a videí)", CERVENA, "-"),
           ("po zostrelení, ráno 18. 7. v Luhansku", CERVENA, (0, (4, 2.5))),
           ("potom do Ruska (smer, presná cesta neznáma)", TMAVA, (0, (2, 2)))], poloha="upper right")
# mierka 20 km (LCC so štandardnými rovnobežkami 47° a 49°, skreslenie zanedbateľné)
x0, x1 = m.ax.get_xlim(); y0, y1 = m.ax.get_ylim()
x = x0 + (x1 - x0) * 0.04; y = y0 + (y1 - y0) * 0.06
m.ax.plot([x, x + 20000], [y, y], color=TEXT, linewidth=1.6, zorder=10, solid_capstyle="butt")
for xx in (x, x + 20000):
    m.ax.plot([xx, xx], [y - 700, y + 700], color=TEXT, linewidth=0.8, zorder=10)
m.ax.text(x + 10000, y + 1200, "20 km", ha="center", va="bottom", fontsize=7.5, color=TEXT, zorder=10)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch38", "38-01-mapa-buk.svg"))
print("ok")
