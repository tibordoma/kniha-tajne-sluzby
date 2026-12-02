"""Kap. 33: Päť očí (UKUSA) a vybrané odpočúvacie stanice podľa správy Európskeho parlamentu (2001),
wiki-en-ECHELON a wiki-en-UKUSA_Agreement; Bude (Morwenstow) a Yakima ako prvé satelitné stanice;
Fort Meade a Cheltenham ako centrály NSA a GCHQ. Polohy približné.
Upravené po kontrole Časti VI (2026-11-30): britské stanice vo výreze, bez Antarktídy odrezanej na 70° j. š."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from shapely.geometry import box
from shapely.ops import transform
from pyproj import Transformer
from mapy import Mapa, CERVENA, TMAVA, KOREN, SUS, SUS_HRANICA, VODA, ZVYRAZNENIE, TEXT, HALO, krajiny

m = Mapa("+proj=robin +lon_0=0 +datum=WGS84", (-180, -50, 180, 72), velkost=(16, 8.6))
m.orez = box(-180, -58, 180, 89)          # bez zvyškov Antarktídy s rovným okrajom
m.podklad(zvyraznit=("USA", "CAN", "GBR", "AUS", "NZL"))
body = [
    (-76.77, 39.11, "Fort Meade (NSA)", 6, -6, "left", True, CERVENA),
    (12.01, 47.86, "Bad Aibling", 6, -3, "left", False, TMAVA),
    (33.88, 35.09, "Ayios Nikolaos (Cyprus)", 6, -4, "left", False, TMAVA),
    (-120.36, 46.68, "Yakima", -6, 4, "right", False, TMAVA),
    (-79.28, 38.51, "Sugar Grove", -6, 4, "right", False, TMAVA),
    (141.37, 40.70, "Misawa", 6, 2, "left", False, TMAVA),
    (133.74, -23.80, "Pine Gap", 6, 2, "left", False, TMAVA),
    (114.84, -28.69, "Geraldton", -6, -2, "right", False, TMAVA),
    (173.74, -41.58, "Waihopai", -8, -4, "right", False, TMAVA),
]
m.krizik(-122.40, 37.78, "San Francisco\n(Folsom Street 611)", dx=-7, dy=-12, ha="right")
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
# rámik okolo Británie na hlavnej mape
ram = [(-11, 49.4), (3, 49.4), (3, 59.5), (-11, 59.5), (-11, 49.4)]
xs, ys = zip(*[m.p(*q) for q in ram])
m.ax.plot(xs, ys, color=TEXT, linewidth=0.6, zorder=7)
m.nazov(-35, 15, "Atlantický\noceán", velkost=7.5, voda=True)
m.nazov(-128, 5, "Tichý\noceán", velkost=7.5, voda=True)
m.nazov(78, -22, "Indický\noceán", velkost=7.5, voda=True)

# výrez: Británia
v = m.fig.add_axes([0.012, 0.035, 0.25, 0.40])
v.set_axis_off()
tr = Transformer.from_crs("EPSG:4326", "+proj=tmerc +lon_0=-3 +lat_0=54 +datum=WGS84", always_xy=True)
def p(lon, lat): return tr.transform(lon, lat)
orez = box(-12, 49, 4, 60)
k = krajiny()
for kod, g in k.items():
    g = g.buffer(0).intersection(orez)
    if g.is_empty: continue
    g = transform(lambda x, y, z=None: tr.transform(x, y), g)
    for poly in getattr(g, "geoms", [g]):
        if poly.geom_type != "Polygon": continue
        x, y = poly.exterior.xy
        v.fill(x, y, facecolor=ZVYRAZNENIE if kod == "GBR" else SUS,
               edgecolor=TMAVA if kod == "GBR" else SUS_HRANICA, linewidth=0.6 if kod == "GBR" else 0.35)
(x0, y0), (x1, y1) = p(-8.4, 49.8), p(4.6, 58.8)
v.set_xlim(x0, x1); v.set_ylim(y0, y1); v.set_aspect("equal", adjustable="datalim")
v.set_facecolor(VODA)
for s in v.spines.values(): s.set_visible(True)
v.patch.set_edgecolor(TEXT); v.patch.set_linewidth(0.6)
v.add_patch(__import__("matplotlib").patches.Rectangle((0, 0), 1, 1, transform=v.transAxes, fill=False,
                                                        edgecolor=TEXT, linewidth=0.8, zorder=20))
for lon, lat, t, dx, dy, ha, velky, f in [(-2.12, 51.90, "Cheltenham\n(GCHQ)", 6, 0, "left", True, CERVENA),
                                          (-1.69, 54.01, "Menwith Hill", 6, 0, "left", False, TMAVA),
                                          (-4.55, 50.89, "Bude", -6, 0, "right", False, TMAVA)]:
    x, y = p(lon, lat)
    v.plot(x, y, "o", markersize=6.5 if velky else 4, color=f, markeredgecolor="white", markeredgewidth=0.9, zorder=8)
    v.annotate(t, (x, y), xytext=(dx, dy), textcoords="offset points", ha=ha, va="center", fontsize=7.5,
               color=TEXT, fontweight="bold" if velky else "normal", zorder=9, path_effects=HALO)

m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch33", "33-06-mapa-paet-oci.svg"))
print("ok")
