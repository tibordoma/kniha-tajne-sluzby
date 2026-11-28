"""Kap. 28: severný Atlantik – SOSUS a priechod GIUK (Grónsko – Island – Spojené kráľovstvo).
Stanice (wiki-en-SOSUS): Eleuthera (Bahamy, skúšobné pole 1951), Barbados (prvý kontakt
sovietskej jadrovej ponorky 6. 7. 1962), Argentia (Newfoundland), Keflavík (1966), Brawdy (Wales).
Základňa Severného loďstva Severomorsk pri Murmansku. Trasa ponoriek len schematicky."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN, TEXT

m = Mapa("+proj=lcc +lat_1=30 +lat_2=65 +lat_0=45 +lon_0=-30 +datum=WGS84",
         (-82, 9, 38, 76), velkost=(16, 13))
from shapely.geometry import box
m.orez = box(-130, 0, 120, 89)
m.podklad_dobovy(zvyraznit=["ZSSR"])
# priechod GIUK
m.trasa([(-40.0, 65.4), (-22.5, 66.2), (-13.5, 64.9), (-7.0, 62.1), (-3.5, 58.6)], farba=TMAVA, sirka=1.2, styl=(0, (4, 2.5)), sipka=False)
# sovietske ponorky zo Severného loďstva (schematicky)
# [SM] trasa posunutá od pobrežia Nórska, aby neprečiarkla „Nórske more“ (je len schematická)
m.trasa([(33.4, 69.1), (20, 72.3), (-1, 70.3), (-10.5, 64.0), (-22, 55), (-38, 45)], farba=CERVENA, sirka=1.4, sipka=True)

for lon, lat, meno, dx, dy, ha in ((-76.2, 25.2, "Eleuthera", 6, -6, "left"), (-59.6, 13.3, "Barbados", 6, 0, "left"),
                                   (-54.0, 47.3, "Argentia", -6, -6, "right"), (-22.6, 64.0, "Keflavík", -6, -9, "right"),
                                   (-5.1, 51.9, "Brawdy", -6, -7, "right"), (-64.8, 32.3, "Bermudy", 6, 0, "left")):  # stanice SOSUS (výber)
    m.bod(lon, lat, meno, dx=dx, dy=dy, ha=ha)
m.bod(33.4, 69.1, "Severomorsk", dx=5, dy=8, farba=TMAVA)
m.nazov(-30, 58.5, "GIUK", velkost=7.5, farba=TMAVA)
m.nazov(-41, 72.5, "Grónsko", velkost=8)
m.nazov(-100, 40, "USA", velkost=9)
m.nazov(-62, 56, "Kanada", velkost=8)
m.nazov(42, 61, "ZSSR", velkost=9, farba=TMAVA)
m.nazov(-45, 35, "Atlantický oceán", velkost=9, voda=True)
m.nazov(4.5, 66.4, "Nórske\nmore", velkost=7, voda=True)
m.legenda([("cesta sovietskych ponoriek (schematicky)", CERVENA, "-"),
           ("priechod GIUK", TMAVA, (0, (4, 2.5)))], poloha="lower right")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch28", "28-07-mapa-atlantik.svg"))
print("ok")
