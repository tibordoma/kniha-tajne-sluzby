"""Kap. 11: cesty Noor Inayat Khanovej (1943 – 1944) a Virginie Hallovej (1942 a 1944)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

m = Mapa("+proj=lcc +lat_1=43 +lat_2=51 +lon_0=3.5 +lat_0=47 +datum=WGS84", (-6.0, 41.3, 13.2, 53.2), velkost=(16, 12))
m.podklad()
# Noor: Londýn → Angers (Lysander) → Paríž → Pforzheim → Dachau
m.trasa([(-0.13, 51.51), (-0.55, 47.47)], farba=CERVENA, sirka=1.3, styl=":")
m.trasa([(-0.55, 47.47), (2.35, 48.86)], farba=CERVENA, sirka=1.6)
m.trasa([(2.35, 48.86), (8.70, 48.89)], farba=CERVENA, sirka=1.6)
m.trasa([(8.70, 48.89), (11.43, 48.26)], farba=CERVENA, sirka=1.6)
# Hallová 1942: Lyon → Perpignan → Pyreneje
m.trasa([(4.84, 45.76), (4.89, 44.93), (4.81, 43.95), (3.0, 43.18), (2.90, 42.70), (2.25, 42.30)], farba=TMAVA, sirka=1.6, styl=(0, (4, 1.5, 1, 1.5)))
# Hallová 1944: Bretónsko (Beg-an-Fry) → Haute-Loire
m.trasa([(-3.75, 48.70), (2.3, 47.9), (4.30, 45.06)], farba=TMAVA, sirka=1.3, styl="--")
body = [
    (-0.13, 51.51, "Londýn (SOE, Baker Street)", 6, 3, "left", True, TMAVA),
    (-0.55, 47.47, "Angers – pristátie Noor\n(16./17. 6. 1943)", -7, -9, "right", False, CERVENA),
    (2.35, 48.86, "Paríž – Noor zatknutá\n(okolo 13. 10. 1943)", 4, 18, "left", True, CERVENA),
    (8.70, 48.89, "Pforzheim (väzenie,\n1943 – 1944)", 6, 6, "left", False, CERVENA),
    (11.43, 48.26, "Dachau (13. 9. 1944)", 0, -10, "center", True, CERVENA),
    (4.84, 45.76, "Lyon – sieť Hallovej\n(1941 – 1942)", 7, 3, "left", True, TMAVA),
    (2.90, 42.70, "Perpignan", 7, 2, "left", False, TMAVA),
    (2.25, 42.30, "cez Pyreneje (nov. 1942)", -7, -8, "right", False, TMAVA),
    (-3.75, 48.70, "Beg-an-Fry – návrat Hallovej\n(21. 3. 1944)", -2, 9, "center", False, TMAVA),
    (4.30, 45.06, "Haute-Loire (1944)", -6, -9, "right", False, TMAVA),
]
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
m.nazov(-4.5, 45.3, "Atlantický\noceán", velkost=8, voda=True)
m.nazov(-1.0, 50.25, "Lamanšský prieliv", velkost=7, voda=True)
m.nazov(1.8, 46.6, "Francúzsko", velkost=8.5, farba=TMAVA)
m.nazov(-1.8, 52.6, "Anglicko", velkost=8, farba=TMAVA)
m.nazov(-3.0, 42.2, "Španielsko", velkost=8, farba=TMAVA)
m.nazov(10.2, 51.0, "Nemecko", velkost=8.5, farba=TMAVA)
m.nazov(8.2, 46.9, "Švajčiarsko", velkost=7.5, farba=TMAVA)
m.legenda([("Noor Inayat Khanová (1943 – 1944)", CERVENA, "-"), ("let Lysanderom", CERVENA, ":"),
           ("Virginia Hallová – útek (1942)", TMAVA, (0, (4, 1.5, 1, 1.5))), ("Hallová – návrat (1944, zjednodušene)", TMAVA, "--")],
          poloha="lower right")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch11", "11-09-mapa-cesty.svg"))
print("ok")
