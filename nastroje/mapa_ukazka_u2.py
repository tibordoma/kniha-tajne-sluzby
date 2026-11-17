"""Ukážková mapa: let U-2 Francisa Garyho Powersa 1. mája 1960 (misia Grand Slam).
Plánovaná trasa zjednodušene podľa odtajnených dokumentov CIA; overiť pri písaní kapitoly."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

# Republiky bývalého ZSSR (hranice dnešné, pre rok 1960 dostatočné)
ZSSR = ["RUS", "UKR", "BLR", "KAZ", "UZB", "TKM", "KGZ", "TJK", "GEO", "ARM", "AZE",
        "MDA", "LTU", "LVA", "EST"]

m = Mapa("+proj=lcc +lat_1=45 +lat_2=65 +lat_0=52 +lon_0=48 +datum=WGS84",
         (12, 30, 84, 72), velkost=(16, 12))
m.podklad(zvyraznit=ZSSR)

plan = [(71.58, 34.01), (63.31, 45.62), (60.61, 56.84), (49.66, 58.60),
        (40.30, 62.71), (33.08, 68.97), (14.40, 67.28)]
m.trasa(plan, farba=CERVENA, sirka=1.1, styl=(0, (4, 2.5)), sipka=True)
m.trasa(plan[:3], farba=CERVENA, sirka=2.0, sipka=False)

m.bod(71.58, 34.01, "Péšávar (štart)", tucne=True, velky=True)
m.bod(63.31, 45.62, "Ťuratam (kozmodróm)")
m.krizik(60.61, 56.84, "zostrelený pri Sverdlovsku")
m.bod(49.66, 58.60, "Kirov", dx=0, dy=-9, ha="center")
m.bod(40.30, 62.71, "Pleseck")
m.bod(33.08, 68.97, "Murmansk", dx=7, dy=4)
m.bod(14.40, 67.28, "Bodø (cieľ)", tucne=True, velky=True, dx=0, dy=-10, ha="center")

m.nazov(70, 63, "Sovietsky zväz", velkost=11, farba=TMAVA)


m.legenda([("prelietaná trasa", CERVENA, "-"), ("plánovaná trasa", CERVENA, (0, (4, 2.5)))],
          poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ukazka", "00-02-mapa-u2.svg"))
print("ok")
