"""Spoločné funkcie na kreslenie máp knihy (Natural Earth, voľné dielo).

Dáta: raw/mapy/ne_50m_*.geojson (https://www.naturalearthdata.com/).
Štýl: plochá mapa ako zo spisu -- béžová súš, bledá voda, trasy
a body vo farbe palety. Text sa ukladá ako krivky (nezávisí od písma).
"""
import json, os
import matplotlib
matplotlib.use("svg")
import matplotlib.pyplot as plt
from matplotlib import font_manager
from shapely.geometry import shape, box, LineString
from shapely.ops import unary_union, transform
from pyproj import Transformer

KOREN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RAW = os.path.join(KOREN, "raw", "mapy")

for f in os.listdir(os.path.expanduser("~/.fonts")):
    if f.startswith("Lato"):
        font_manager.fontManager.addfont(os.path.expanduser("~/.fonts/" + f))
plt.rcParams.update({"font.family": "Lato", "svg.fonttype": "path"})

# Farby (paleta A -- signálna červená)
CERVENA = "#A51F24"
TMAVA = "#5A1013"
SUS = "#ECE7DF"
SUS_HRANICA = "#C9C1B4"
VODA = "#F4F6F8"
ZVYRAZNENIE = "#F3DEDC"
TEXT = "#3A3A3A"
VODA_TEXT = "#8A9BAA"


def nacitaj(nazov):
    with open(os.path.join(RAW, nazov + ".geojson")) as f:
        return json.load(f)["features"]


def krajiny():
    return {f["properties"]["ADM0_A3"]: shape(f["geometry"]) for f in nacitaj("ne_50m_admin_0_countries")}


class Mapa:
    def __init__(self, proj, rozsah, velkost=(16, 11)):
        """proj: reťazec PROJ; rozsah: (lon_min, lat_min, lon_max, lat_max) v stupňoch."""
        self.tr = Transformer.from_crs("EPSG:4326", proj, always_xy=True)
        self.fig = plt.figure(figsize=(velkost[0] / 2.54, velkost[1] / 2.54))
        self.ax = self.fig.add_axes([0, 0, 1, 1])
        self.ax.set_axis_off()
        lon0, lat0, lon1, lat1 = rozsah
        okraj = LineString([(lon0 + (lon1 - lon0) * i / 50, lat0) for i in range(51)]
                           + [(lon1, lat0 + (lat1 - lat0) * i / 50) for i in range(51)]
                           + [(lon1 - (lon1 - lon0) * i / 50, lat1) for i in range(51)]
                           + [(lon0, lat1 - (lat1 - lat0) * i / 50) for i in range(51)])
        xs, ys = self.tr.transform(*zip(*okraj.coords))
        self.ax.set_xlim(min(xs), max(xs))
        self.ax.set_ylim(min(ys), max(ys))
        self.ax.set_facecolor(VODA)
        self.fig.patch.set_facecolor(VODA)
        self.ax.set_aspect("equal")
        self.orez = box(lon0 - 20, lat0 - 15, lon1 + 20, lat1 + 15)

    def p(self, lon, lat):
        return self.tr.transform(lon, lat)

    def _polygon(self, geom, **kw):
        geom = geom.intersection(self.orez)
        if geom.is_empty:
            return
        g = transform(lambda x, y, z=None: self.tr.transform(x, y), geom)
        for poly in getattr(g, "geoms", [g]):
            if poly.geom_type != "Polygon":
                continue
            x, y = poly.exterior.xy
            self.ax.fill(x, y, **kw)

    def podklad(self, zvyraznit=(), zvyraznenie=None):
        k = krajiny()
        for kod, g in k.items():
            self._polygon(g, facecolor=SUS, edgecolor=SUS_HRANICA, linewidth=0.35, zorder=1)
        if zvyraznit:
            spolu = unary_union([k[c] for c in zvyraznit if c in k])
            self._polygon(spolu, facecolor=zvyraznenie or ZVYRAZNENIE, edgecolor=TMAVA,
                          linewidth=0.8, zorder=2)
        for f in nacitaj("ne_50m_lakes"):
            self._polygon(shape(f["geometry"]), facecolor=VODA, edgecolor="none", zorder=3)

    def trasa(self, body, farba=CERVENA, sirka=1.6, styl="-", sipka=True, zorder=6):
        """body: zoznam (lon, lat); kreslí sa po hlavnej kružnici medzi bodmi."""
        from pyproj import Geod
        geod = Geod(ellps="WGS84")
        pts = []
        for (a, b) in zip(body, body[1:]):
            medzi = geod.npts(a[0], a[1], b[0], b[1], 30)
            pts += [a] + medzi
        pts.append(body[-1])
        xs, ys = zip(*[self.p(*q) for q in pts])
        self.ax.plot(xs, ys, color=farba, linewidth=sirka, linestyle=styl, zorder=zorder,
                     solid_capstyle="round")
        if sipka:
            self.ax.annotate("", xy=(xs[-1], ys[-1]), xytext=(xs[-4], ys[-4]), zorder=zorder,
                             arrowprops=dict(arrowstyle="-|>", color=farba, lw=sirka,
                                             mutation_scale=11, shrinkA=0, shrinkB=0))

    def bod(self, lon, lat, popis=None, dx=6, dy=0, ha="left", farba=CERVENA, velky=False, tucne=False):
        x, y = self.p(lon, lat)
        self.ax.plot(x, y, "o", markersize=6.5 if velky else 4, color=farba,
                     markeredgecolor="white", markeredgewidth=0.9, zorder=8)
        if popis:
            self.ax.annotate(popis, (x, y), xytext=(dx, dy), textcoords="offset points",
                             ha=ha, va="center", fontsize=7.5, color=TEXT, zorder=9,
                             fontweight="bold" if tucne else "normal")

    def krizik(self, lon, lat, popis=None, dx=7, dy=0, ha="left"):
        x, y = self.p(lon, lat)
        self.ax.plot(x, y, marker="X", markersize=9, color=TMAVA, markeredgecolor="white",
                     markeredgewidth=0.9, zorder=8)
        if popis:
            self.ax.annotate(popis, (x, y), xytext=(dx, dy), textcoords="offset points",
                             ha=ha, va="center", fontsize=7.5, color=TMAVA, fontweight="bold", zorder=9)

    def nazov(self, lon, lat, text, velkost=9, farba=TEXT, voda=False, rozostup=0.18):
        x, y = self.p(lon, lat)
        self.ax.text(x, y, text.upper(), ha="center", va="center", fontsize=velkost,
                     color=VODA_TEXT if voda else farba, fontweight="bold",
                     fontstyle="italic" if voda else "normal", zorder=5,
                     **({} if voda else {}))

    def legenda(self, polozky, poloha="lower left"):
        from matplotlib.lines import Line2D
        h = [Line2D([0], [0], color=f, lw=1.6, linestyle=s, label=t) for (t, f, s) in polozky]
        leg = self.ax.legend(handles=h, loc=poloha, fontsize=7.5, frameon=True, framealpha=0.92,
                             edgecolor=SUS_HRANICA, borderpad=0.7)
        leg.get_frame().set_linewidth(0.5)
        leg.set_zorder(10)

    def uloz(self, cesta):
        self.fig.savefig(cesta, format="svg", facecolor=self.fig.get_facecolor())
        plt.close(self.fig)
