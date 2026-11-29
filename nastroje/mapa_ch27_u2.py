"""Kap. 27: let U-2 Francisa Garyho Powersa 1. mája 1960 (misia Grand Slam).
Trasa zjednodušene: Péšávar – Ťuratam (Bajkonur) – Čeľabinsk-40 (neskôr -65, dnes Ozjorsk) – Sverdlovsk (zostrelenie)
– Pleseck – Bodø. Ciele podľa wiki-en-1960_U-2_incident (Bajkonur, Pleseck, Čeľabinsk-65)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN
from shapely.geometry import box

ZSSR = ["RUS", "UKR", "BLR", "KAZ", "UZB", "TKM", "KGZ", "TJK", "GEO", "ARM", "AZE",
        "MDA", "LTU", "LVA", "EST"]

m = Mapa("+proj=lcc +lat_1=45 +lat_2=65 +lat_0=52 +lon_0=48 +datum=WGS84",
         (12, 30, 84, 72), velkost=(16, 12))
# [SM] širší orez: inak zvýraznenie ZSSR odrezané na 114° v. d. kreslí falošnú hranicu v pravom hornom rohu
m.orez = box(-40, 0, 200, 89)
# [SM] hranice z roku 1960 (NDR/SRN, ČSR, Juhoslávia) namiesto dnešných
m.podklad_dobovy(zvyraznit=["ZSSR"])

plan = [(71.58, 34.01), (63.31, 45.62), (60.80, 55.70), (60.85, 56.80),
        (40.60, 62.90), (14.40, 67.28)]
m.trasa(plan[3:], farba=CERVENA, sirka=1.1, styl=(0, (4, 2.5)), sipka=True)
m.trasa(plan[:4], farba=CERVENA, sirka=2.0, sipka=False)

m.bod(71.58, 34.01, "Péšávar (štart)", tucne=True, velky=True)
m.bod(63.31, 45.62, "Ťuratam (Bajkonur)")
m.bod(60.80, 55.70, "Čeľabinsk-40", dx=-7, ha="right")
m.krizik(60.85, 56.80, "zostrelený pri Sverdlovsku")
m.bod(40.60, 62.90, "Pleseck")
m.bod(14.40, 67.28, "Bodø (cieľ)", tucne=True, velky=True, dx=-8, dy=0, ha="right")

m.nazov(70, 63, "ZSSR", velkost=11, farba=TMAVA)
m.legenda([("prelietaná trasa", CERVENA, "-"), ("plánovaná trasa", CERVENA, (0, (4, 2.5)))],
          poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch27", "27-08-mapa-u2.svg"))
print("ok")
