"""Kap. 28: Baltské more – Nord Stream (26. 9. 2022) a poškodené káble a plynovod (2023 – 2024).
Miesta únikov: wiki-en-Nord_Stream_pipelines_sabotage (tabuľka; 54°52,6' s. š. 15°24,6' v. d. a
skupina pri 55°33' s. š. 15°46' v. d.). Trasa plynovodu len schematicky.
Andromeda: Rostock – Wiek (Rujana) – Christiansø (podľa správ médií o vyšetrovaní).
Káble: Balticconnector (Inkoo – Paldiski, 10/2023), Estlink 2 (Porvoo – Püssi, 12/2024),
BCS East-West Interlink (Šventoji – Gotland, 11/2024)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN, TEXT, HALO

m = Mapa("+proj=lcc +lat_1=54 +lat_2=60 +lat_0=57 +lon_0=19 +datum=WGS84",
         (9.5, 53.3, 30.5, 61.2), velkost=(16, 12))
m.podklad()
SIVA = "#7a6f66"

ns = [(28.75, 60.71), (27.0, 60.15), (25.2, 59.85), (23.3, 59.55), (21.4, 58.9), (20.3, 57.9),
      (19.3, 56.9), (17.6, 56.1), (16.2, 55.75), (15.78, 55.54), (15.55, 55.1), (15.41, 54.88),
      (14.6, 54.5), (13.66, 54.14)]
m.trasa(ns, farba=SIVA, sirka=1.6, sipka=False, zorder=5)
m.trasa([(12.14, 54.09), (13.29, 54.62), (15.19, 55.32)], farba=TMAVA, sirka=1.0, styl=(0, (3, 2)), sipka=True)
for kabel in ([(23.99, 60.04), (24.05, 59.35)], [(25.68, 60.37), (27.05, 59.36)], [(21.08, 56.03), (18.86, 57.43)]):
    m.trasa(kabel, farba=CERVENA, sirka=1.1, styl=(0, (1, 1.3)), sipka=False, zorder=6)

m.krizik(15.41, 54.88, "02:03", dx=7, dy=-4)
m.krizik(15.78, 55.54, "19:03", dx=7, dy=3)
m.bod(13.66, 54.14, "Lubmin", dx=4, dy=-9)
m.bod(12.14, 54.09, "Rostock", dx=-6, dy=-6, ha="right")
m.bod(13.29, 54.62, "Wiek", dx=-6, dy=5, ha="right")
m.bod(15.19, 55.32, "Christiansø", dx=-5, dy=10, ha="right")
m.bod(28.75, 60.71, "Vyborg", dx=-5, dy=7, ha="right")
m.bod(28.40, 59.68, "Usť-Luga", dx=5, dy=-8)
m.bod(24.94, 60.17, "Helsinki", dx=-5, dy=8, ha="right")
m.bod(24.75, 59.44, "Tallinn", dx=6, dy=-7)
m.bod(18.07, 59.33, "Štokholm", dx=-6, dy=0, ha="right")
m.bod(12.57, 55.68, "Kodaň", dx=-6, dy=4, ha="right")
m.bod(20.51, 54.71, "Kaliningrad", dx=6, dy=-5)

# [SM] popisy káblov 7 pt (predtým 5,5 pt), pri konci kábla na súši, so svetlým lemom
def kabel(lon, lat, text, dx, dy, ha):
    m.ax.annotate(text, m.p(lon, lat), xytext=(dx, dy), textcoords="offset points", ha=ha, va="center",
                  fontsize=7, color=CERVENA, fontweight="bold", zorder=9, path_effects=HALO)
kabel(23.99, 60.04, "Balticconnector (2023)", -4, 7, "right")
kabel(25.68, 60.37, "Estlink 2 (2024)", 4, 6, "left")
kabel(21.08, 56.03, "BCS (2024)", 5, -5, "left")
def ostrov(lon, lat, text, dx=0, dy=0, ha="center"):
    m.ax.annotate(text, m.p(lon, lat), xytext=(dx, dy), textcoords="offset points", ha=ha, va="center",
                  fontsize=7, color=TEXT, fontweight="bold", zorder=9, path_effects=HALO)
ostrov(14.68, 55.15, "Bornholm", dx=-3, dy=6, ha="right")   # medzi trasou Andromedy a Kodaňou
ostrov(18.0, 57.15, "Gotland")
m.nazov(18.5, 59.85, "Švédsko", velkost=9)
m.nazov(23.6, 60.85, "Fínsko", velkost=9)
m.nazov(26.0, 58.6, "Estónsko", velkost=7)
m.nazov(24.5, 56.9, "Lotyšsko", velkost=7)
m.nazov(23.5, 55.4, "Litva", velkost=7)
m.nazov(18.5, 53.75, "Poľsko", velkost=8)
m.nazov(11.2, 53.6, "Nemecko", velkost=7)
m.nazov(9.9, 56.3, "Dánsko", velkost=7)
m.nazov(29.6, 58.3, "Rusko", velkost=8)
m.nazov(27.95, 59.97, "Fínsky záliv", velkost=7, voda=True)
m.nazov(18.0, 55.2, "Baltské more", velkost=8, voda=True)
m.legenda([("Nord Stream (schematicky)", SIVA, "-"), ("jachta Andromeda (podľa správ)", TMAVA, (0, (3, 2))),
           ("poškodené káble a plynovod", CERVENA, (0, (1, 1.3)))], poloha="lower right")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch28", "28-09-mapa-balt.svg"))
print("ok")
