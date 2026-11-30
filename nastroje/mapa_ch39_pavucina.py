"""Kap. 39: operácia Pavučina 1. 6. 2025 podľa wiki-en-Operation_Spiderweb: sklad v Čeľabinsku, odkiaľ kamióny
s drevenými domčekmi a dronmi odišli k piatim základniam: Olenja (Murmanská obl.), Ivanovo-Severnyj, Ďagilevo (Riazaň),
Belaja (Irkutská obl., 4 300 km od Ukrajiny), Ukrainka (Amurská obl., útok zlyhal). Trasy len schematicky
(priame čiary zo skladu, skutočné cesty neznáme). Polohy približné.
Upravené po kontrole Časti VI (2026-11-30): popisy mimo trás, „UKRAJINA“ 7,5 pt vnútri štátu, legenda „nákladiakov“."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN

m = Mapa("+proj=lcc +lat_1=48 +lat_2=66 +lat_0=58 +lon_0=75 +datum=WGS84", (22, 43, 138, 72), velkost=(16, 9.5))
m.podklad(zvyraznit=("UKR",))
ch = (61.40, 55.16)
zakladne = [((33.46, 68.15), "Olenja", 8, 4, "left"),
            ((40.98, 57.06), "Ivanovo-Severnyj", -4, 11, "right"),
            ((39.57, 54.64), "Ďagilevo", 0, -11, "center"),
            ((103.57, 52.92), "Belaja\n(4 300 km od Ukrajiny)", 0, -16, "center"),
            ((128.45, 51.17), "Ukrainka\n(útok zlyhal)", 0, -16, "center")]
for (p, t, dx, dy, ha) in zakladne:
    m.trasa([ch, p], farba=CERVENA, sirka=1.0, styl=(0, (4, 2.5)), sipka=True)
for (p, t, dx, dy, ha) in zakladne:
    m.krizik(p[0], p[1], t, dx=dx, dy=dy, ha=ha)
m.bod(ch[0], ch[1], "Čeľabinsk\n(sklad)", dx=8, dy=-8, velky=True, tucne=True)
m.bod(30.52, 50.45, "Kyjev", dx=-6, dy=4, ha="right")
m.nazov(30.6, 48.7, "UKRAJINA", velkost=7.5, farba=TMAVA)
m.nazov(88, 62, "RUSKO", velkost=11, farba="#6E675D")
m.legenda([("cesta nákladiakov s dronmi (schematicky)", CERVENA, (0, (4, 2.5)))], poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch39", "39-01-mapa-pavucina.svg"))
print("ok")
