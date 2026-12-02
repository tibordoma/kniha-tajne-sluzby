"""Kap. 34: Afganistan a Pakistan – Tora Bora (bin Ládin unikol v decembri 2001), Chóst (útok na základňu Chapman
30. 12. 2009), Bagram a Džalálábád (odlet helikoptér), Abbottábád (zásah 2. 5. 2011), Islamabad.
Trasa helikoptér zjednodušená (let asi 90 minút, nízko cez hornatý terén). Polohy podľa wiki-en (Killing of Osama
bin Laden, Battle of Tora Bora, Camp Chapman attack). Polohy približné."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from shapely.geometry import box
from shapely.ops import linemerge
from mapy import Mapa, CERVENA, TMAVA, KOREN, SUS, krajiny

m = Mapa("+proj=lcc +lat_1=30 +lat_2=37 +lat_0=33.5 +lon_0=70 +datum=WGS84", (62.5, 29.5, 76.5, 37.6), velkost=(16, 11))
m.podklad(zvyraznit=("PAK",))
m.rieky(["Indus"])
# Kašmír: línia kontroly (hranica PAK – IND severne od 32,5° s. š.) prerušovane, ako sporné územie
k = krajiny()
spol = linemerge(k["PAK"].buffer(0).boundary.intersection(k["IND"].buffer(0).boundary)).intersection(box(70, 32.5, 80, 40))
for ln in getattr(spol, "geoms", [spol]):
    xs, ys = zip(*[m.p(*q) for q in ln.coords])
    m.ax.plot(xs, ys, color=SUS, linewidth=2.2, zorder=4)
    m.ax.plot(xs, ys, color=TMAVA, linewidth=0.9, linestyle=(0, (3, 2)), zorder=4)
m.nazov(75.3, 35.55, "Kašmír\n(sporné územie)", velkost=7, farba="#6E675D")
m.trasa([(70.45, 34.43), (73.242, 34.169)], farba=CERVENA, sirka=1.4, styl=(0, (4, 2.5)), sipka=True)
m.bod(73.242, 34.169, "Abbottábád\n(2. 5. 2011)", dx=-4, dy=17, ha="right", velky=True, tucne=True)
m.bod(73.06, 33.69, "Islamabad", dx=8, dy=-6)
m.bod(70.45, 34.43, "Džalálábád", dx=-2, dy=9, ha="center")
m.bod(69.265, 34.946, "Bagram", dx=-7, dy=4, ha="right")
m.bod(69.17, 34.53, "Kábul", dx=-7, dy=-4, ha="right")
m.krizik(70.21, 34.12, "Tora Bora\n(december 2001)", dx=-12, dy=-12, ha="right")
m.krizik(69.92, 33.34, "Chóst\n(30. 12. 2009)", dx=-12, dy=-6, ha="right")
m.bod(71.58, 34.01, "Péšávar", dx=6, dy=-9)
m.bod(65.71, 31.61, "Kandahár", dx=7, dy=-3)
m.nazov(65.5, 34.2, "AFGANISTAN", velkost=10, farba="#6E675D")
m.nazov(70.3, 30.6, "PAKISTAN", velkost=10, farba=TMAVA)
m.legenda([("let helikoptér 1. – 2. 5. 2011 (zjednodušene)", CERVENA, (0, (4, 2.5)))], poloha="lower right")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch34", "34-01-mapa-afpak.svg"))
print("ok")
