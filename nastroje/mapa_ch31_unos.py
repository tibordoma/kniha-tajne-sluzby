"""Mapa ku kap. 31: Svätý Jur (dom Michala Kováča ml., prepadnutie neďaleko obce 31. 8. 1995),
Petržalka (odovzdanie druhej skupine podľa obžaloby), Hainburg (auto pred policajnou stanicou)
a križovatka Karloveskej a Botanickej ulice (výbuch auta Róberta Remiáša 29. 4. 1996).
Trasa únosu je len naznačená, presná cesta nie je známa. Polohy približné.
Podklad: OpenStreetMap (raw/mapy/osm/bratislava-okolie, nastroje/osm_region.py)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from shapely.geometry import shape
from mapy import (PlanMesta, CERVENA, TMAVA, TEXT, KOREN, PLAN_POZADIE, PLAN_PARK, PLAN_VODA,
                  PLAN_CESTA, PLAN_OBRYS)

m = PlanMesta("bratislava-okolie", rozsah=(16.90, 48.085, 17.29, 48.275), velkost=(16, 11.5))
f = m.data["features"]
ZASTAVANE = "#E6E0D6"
for druh, farba, z in (("les", PLAN_PARK, 1), ("zastavane", ZASTAVANE, 1.5), ("voda", PLAN_VODA, 2)):
    for p in f:
        if p["properties"]["druh"] == druh:
            m._polygon(shape(p["geometry"]), facecolor=farba, edgecolor="none", zorder=z)


def ciary(geom):
    return [g for g in getattr(geom, "geoms", [geom]) if g.geom_type == "LineString"]


for p in f:
    if p["properties"]["druh"] == "tok":
        for g in ciary(shape(p["geometry"])):
            xs, ys = zip(*[m.p(*q) for q in g.coords])
            m.ax.plot(xs, ys, color=PLAN_VODA, linewidth=1.6, zorder=2)
SIRKA = {"motorway": 1.6, "trunk": 1.4, "primary": 1.1, "secondary": 0.7, "motorway_link": 0.6, "trunk_link": 0.6}
cesty = sorted([p for p in f if p["properties"]["druh"] == "cesta"],
               key=lambda p: SIRKA.get(p["properties"]["highway"], 0.6))
for obrys in (True, False):
    for p in cesty:
        w = SIRKA.get(p["properties"]["highway"], 0.6)
        for g in ciary(shape(p["geometry"])):
            xs, ys = zip(*[m.p(*q) for q in g.coords])
            m.ax.plot(xs, ys, color=PLAN_OBRYS if obrys else PLAN_CESTA, linewidth=w + (0.6 if obrys else 0),
                      zorder=3 if obrys else 4, solid_capstyle="round", solid_joinstyle="round")
for p in f:
    if p["properties"]["druh"] == "hranica":
        for g in ciary(shape(p["geometry"])):
            xs, ys = zip(*[m.p(*q) for q in g.coords])
            m.ax.plot(xs, ys, color="#7A7368", linewidth=1.0, linestyle=(0, (5, 2, 1, 2)), zorder=5)

# naznačená trasa únosu (nie skutočná cesta)
m.trasa([(17.205, 48.247), (17.115, 48.122)], farba=CERVENA, sirka=1.4, styl=(0, (4, 2.5)), sipka=True)
m.trasa([(17.100, 48.118), (16.955, 48.145)], farba=CERVENA, sirka=1.4, styl=(0, (4, 2.5)), sipka=True)

m.bod(17.2155, 48.2520, "Svätý Jur\n(prepadnutie, 31. 8. 1995)", velky=True, tucne=True, dx=-8, dy=8, ha="right")
m.bod(17.108, 48.118, "Petržalka\n(odovzdanie druhej skupine)", velky=True, dx=8, dy=-12)
m.bod(16.940, 48.147, "Hainburg\n(auto pred policajnou\nstanicou)", velky=True, tucne=True, dx=-2, dy=24, ha="center")
m.krizik(17.064, 48.1485, "Karloveská ulica\n(Remiáš, 29. 4. 1996)", dx=-9, dy=12, ha="right")

m.nazov(17.125, 48.160, "Bratislava", velkost=10, farba=TMAVA)
m.nazov(17.02, 48.128, "Dunaj", velkost=8, voda=True)
m.nazov(16.975, 48.210, "Rakúsko", velkost=8.5, farba="#8C857A")
m.nazov(17.255, 48.150, "Slovensko", velkost=8.5, farba="#8C857A")

# mierka 5 km
x0, x1 = m.ax.get_xlim(); y0, y1 = m.ax.get_ylim()
x = x0 + (x1 - x0) * 0.04; y = y0 + (y1 - y0) * 0.05
m.ax.plot([x, x + 5000], [y, y], color=TEXT, linewidth=1.6, zorder=10, solid_capstyle="butt")
for xx in (x, x + 5000):
    m.ax.plot([xx, xx], [y - 180, y + 180], color=TEXT, linewidth=0.8, zorder=10)
m.ax.text(x + 2500, y + 300, "5 km", ha="center", va="bottom", fontsize=7.5, color=TEXT, zorder=10)

os.makedirs(os.path.join(KOREN, "typst", "obrazky", "ch31"), exist_ok=True)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch31", "31-01-mapa-unos.svg"))
print("ok")
