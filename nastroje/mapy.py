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
from matplotlib import patheffects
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
# svetlý lem okolo popisov bodov: čiary (hranice, trasy), ktoré popis pretnú, ho neprečiarknu
HALO = [patheffects.withStroke(linewidth=2.2, foreground="white", alpha=0.75)]


def nacitaj(nazov):
    with open(os.path.join(RAW, nazov + ".geojson")) as f:
        return json.load(f)["features"]


def krajiny():
    """Štáty z Natural Earth; Krym (v Natural Earth pri Rusku) sa kreslí ako súčasť Ukrajiny
    podľa medzinárodne uznaných hraníc (doplnené 2026-11-29, kap. 39)."""
    k = {f["properties"]["ADM0_A3"]: shape(f["geometry"]) for f in nacitaj("ne_50m_admin_0_countries")}
    if "RUS" in k and "UKR" in k:
        krym = k["RUS"].buffer(0).intersection(box(32.3, 44.2, 36.60, 46.25))
        if not krym.is_empty:
            k["UKR"] = unary_union([k["UKR"].buffer(0), krym])
            k["RUS"] = k["RUS"].buffer(0).difference(krym)
    return k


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
        # Pomer strán sa dorovná rozšírením výrezu (nie zmenšením mapy),
        # aby okolo mapy neostali prázdne pásy.
        self.ax.set_aspect("equal", adjustable="datalim")
        self.orez = box(lon0 - 30, lat0 - 20, lon1 + 30, lat1 + 20)

    def p(self, lon, lat):
        return self.tr.transform(lon, lat)

    def _polygon(self, geom, **kw):
        if not geom.is_valid:
            geom = geom.buffer(0)
        geom = geom.intersection(self.orez).simplify(0.00002)
        if geom.is_empty:
            return
        g = transform(lambda x, y, z=None: self.tr.transform(x, y), geom)
        for poly in getattr(g, "geoms", [g]):
            if poly.geom_type != "Polygon":
                continue
            x, y = poly.exterior.xy
            self.ax.fill(x, y, **kw)

    def podklad(self, zvyraznit=(), zvyraznenie=None, hranice=True):
        """hranice=False: bez dnešných štátnych hraníc (staroveké mapy)."""
        k = krajiny()
        for kod, g in k.items():
            self._polygon(g, facecolor=SUS, edgecolor=SUS_HRANICA if hranice else SUS, linewidth=0.35, zorder=1)
        if zvyraznit:
            spolu = unary_union([k[c] for c in zvyraznit if c in k])
            self._polygon(spolu, facecolor=zvyraznenie or ZVYRAZNENIE, edgecolor=TMAVA,
                          linewidth=0.8, zorder=2)
        for f in nacitaj("ne_50m_lakes"):
            self._polygon(shape(f["geometry"]), facecolor=VODA, edgecolor="none", zorder=3)

    def podklad_dobovy(self, zvyraznit=(), zvyraznenie=None, nemecko_rozdelene=True):
        """Podklad s hranicami studenej vojny: ZSSR, Československo, Juhoslávia, NDR a SRN.
        zvyraznit môže obsahovať kódy štátov aj skupín "ZSSR", "CSR", "JUH", "NDR", "SRN"."""
        k = krajiny()
        skupiny = {"ZSSR": ["RUS", "UKR", "BLR", "EST", "LVA", "LTU", "MDA", "GEO", "ARM", "AZE",
                            "KAZ", "UZB", "TKM", "KGZ", "TJK"],
                   "CSR": ["CZE", "SVK"],
                   "JUH": ["SVN", "HRV", "BIH", "SRB", "MNE", "MKD", "KOS"]}
        clenovia = {c for v in skupiny.values() for c in v}
        if nemecko_rozdelene:
            clenovia.add("DEU")
        tvary = {kod: g for kod, g in k.items() if kod not in clenovia}
        for nazov, kody in skupiny.items():
            tvary[nazov] = unary_union([k[c] for c in kody if c in k])
        if nemecko_rozdelene:
            with open(os.path.join(RAW, "ndr-1949-1990.geojson")) as f:
                ndr = shape(json.load(f)["features"][0]["geometry"])
            tvary["NDR"] = ndr
            tvary["SRN"] = k["DEU"].difference(ndr.buffer(0.02))
        for kod, g in tvary.items():
            farba = (zvyraznenie or ZVYRAZNENIE) if kod in zvyraznit else SUS
            self._polygon(g, facecolor=farba, edgecolor=TMAVA if kod in zvyraznit else SUS_HRANICA,
                          linewidth=0.8 if kod in zvyraznit else 0.35, zorder=2 if kod in zvyraznit else 1)
        for f in nacitaj("ne_50m_lakes"):
            self._polygon(shape(f["geometry"]), facecolor=VODA, edgecolor="none", zorder=3)

    def podklad_10m(self):
        """Podrobná súš (Natural Earth 1:10m) bez hraníc -- pre malé výrezy (pobrežia, zálivy)."""
        for f in nacitaj("ne_10m_land"):
            self._polygon(shape(f["geometry"]), facecolor=SUS, edgecolor=SUS_HRANICA, linewidth=0.35, zorder=1)

    def rieky(self, nazvy, mierka="50m", sirka=0.9):
        """Vybrané rieky podľa anglického názvu (Natural Earth name)."""
        for f in nacitaj("ne_%s_rivers_lake_centerlines" % mierka):
            if f["properties"].get("name") not in nazvy:
                continue
            g = shape(f["geometry"]).intersection(self.orez)
            for ln in getattr(g, "geoms", [g]):
                if ln.geom_type != "LineString" or ln.is_empty:
                    continue
                xs, ys = zip(*[self.p(x, y) for x, y in ln.coords])
                self.ax.plot(xs, ys, color="#B9CBD8", linewidth=sirka, zorder=3, solid_capstyle="round")

    def hranice_statov(self, krajina="USA", sirka=0.6):
        """Hranice štátov či provincií (ne_50m_admin_1_states_provinces_lines) – tenká prerušovaná čiara."""
        for f in nacitaj("ne_50m_admin_1_states_provinces_lines"):
            if f["properties"].get("ADM0_A3") != krajina:
                continue
            g = shape(f["geometry"]).intersection(self.orez)
            for ln in getattr(g, "geoms", [g]):
                if ln.geom_type != "LineString" or ln.is_empty:
                    continue
                xs, ys = zip(*[self.p(x, y) for x, y in ln.coords])
                self.ax.plot(xs, ys, color="#A89F92", linewidth=sirka, linestyle=(0, (3, 2)), zorder=2)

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
                             fontweight="bold" if tucne else "normal", path_effects=HALO)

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
        from oprav_svg import oprav_subor   # obdĺžnikové glyfy (napr. „l“) pre Adobe Reader
        oprav_subor(cesta)


# =====================================================================
#  PLÁN MESTA z výrezu OpenStreetMap (raw/mapy/osm/<nazov>.geojson,
#  vytvorí ho nastroje/osm_vyrez.py). V popise mapy uviesť
#  „Podklad: © prispievatelia OpenStreetMap“.
# =====================================================================
PLAN_POZADIE = "#F6F3EE"
PLAN_PARK = "#E2E6D8"
PLAN_VODA = "#D5E0E8"
PLAN_CESTA = "#FFFFFF"
PLAN_OBRYS = "#CFC8BC"
SIRKY = {"motorway": 3.2, "trunk": 3.0, "primary": 2.4, "secondary": 1.9, "tertiary": 1.4,
         "motorway_link": 1.2, "trunk_link": 1.2, "primary_link": 1.2, "secondary_link": 1.0,
         "tertiary_link": 0.9, "residential": 0.75, "unclassified": 0.75,
         "living_street": 0.6, "pedestrian": 0.6}


class PlanMesta(Mapa):
    def __init__(self, nazov, rozsah=None, velkost=(16, 11)):
        with open(os.path.join(RAW, "osm", nazov + ".geojson")) as f:
            self.data = json.load(f)
        x0, y0, x1, y1 = rozsah or self.data["bbox"]
        lon0, lat0 = (x0 + x1) / 2, (y0 + y1) / 2
        proj = f"+proj=tmerc +lon_0={lon0} +lat_0={lat0} +k=1 +datum=WGS84 +units=m"
        self.tr = Transformer.from_crs("EPSG:4326", proj, always_xy=True)
        self.fig = plt.figure(figsize=(velkost[0] / 2.54, velkost[1] / 2.54))
        self.ax = self.fig.add_axes([0, 0, 1, 1])
        self.ax.set_axis_off()
        (ax0, ay0), (ax1, ay1) = self.tr.transform(x0, y0), self.tr.transform(x1, y1)
        # Rozsah sa prispôsobí pomeru strán obrázka, aby sa mapa nedeformovala.
        sirka, vyska = ax1 - ax0, ay1 - ay0
        pomer = velkost[0] / velkost[1]
        if sirka / vyska > pomer:
            stred = (ay0 + ay1) / 2; vyska = sirka / pomer; ay0, ay1 = stred - vyska / 2, stred + vyska / 2
        else:
            stred = (ax0 + ax1) / 2; sirka = vyska * pomer; ax0, ax1 = stred - sirka / 2, stred + sirka / 2
        self.ax.set_xlim(ax0, ax1)
        self.ax.set_ylim(ay0, ay1)
        self.ax.set_aspect("equal")
        self.ax.set_facecolor(PLAN_POZADIE)
        self.fig.patch.set_facecolor(PLAN_POZADIE)
        self.orez = box(x0 - 0.05, y0 - 0.05, x1 + 0.05, y1 + 0.05)

    def podklad(self, zvyraznit=()):
        """zvyraznit: názvy objektov (name), ktoré sa vyfarbia farbou knihy."""
        f = self.data["features"]
        for druh, farba, z in (("park", PLAN_PARK, 1), ("voda", PLAN_VODA, 2)):
            for p in f:
                if p["properties"]["druh"] == druh:
                    self._polygon(shape(p["geometry"]), facecolor=farba, edgecolor="none", zorder=z)
        for p in f:
            if p["properties"]["druh"] == "tok":
                xs, ys = zip(*[self.p(*q) for q in p["geometry"]["coordinates"]])
                self.ax.plot(xs, ys, color=PLAN_VODA, linewidth=2.5, zorder=2)
        def xy(coords, tol=2.5):
            # Zjednodušenie čiary (tolerancia v metroch) -- menšie SVG.
            from shapely.geometry import LineString as L
            pts = [self.p(*q) for q in coords]
            if len(pts) > 2:
                pts = list(L(pts).simplify(tol).coords)
            return zip(*pts)
        cesty = [p for p in f if p["properties"]["druh"] == "cesta"]
        cesty.sort(key=lambda p: SIRKY.get(p["properties"]["highway"], 0.6))
        for obrys in (True, False):
            for p in cesty:
                w = SIRKY.get(p["properties"]["highway"], 0.6)
                xs, ys = xy(p["geometry"]["coordinates"])
                self.ax.plot(xs, ys, color=PLAN_OBRYS if obrys else PLAN_CESTA,
                             linewidth=w + (0.7 if obrys else 0), zorder=3 if obrys else 4,
                             solid_capstyle="round", solid_joinstyle="round")
        for p in f:
            if p["properties"]["druh"] == "zeleznica":
                xs, ys = zip(*[self.p(*q) for q in p["geometry"]["coordinates"]])
                self.ax.plot(xs, ys, color="#A9A39A", linewidth=0.9, linestyle=(0, (3, 2)), zorder=4)
        for p in f:
            if p["properties"]["druh"] == "objekt" and p["properties"].get("name") in zvyraznit:
                self._polygon(shape(p["geometry"]), facecolor=ZVYRAZNENIE, edgecolor=CERVENA,
                              linewidth=0.8, zorder=5)

    def mierka(self, metrov=500, poloha=(0.04, 0.05)):
        x0, x1 = self.ax.get_xlim(); y0, y1 = self.ax.get_ylim()
        x = x0 + (x1 - x0) * poloha[0]; y = y0 + (y1 - y0) * poloha[1]
        self.ax.plot([x, x + metrov], [y, y], color=TEXT, linewidth=1.6, zorder=10, solid_capstyle="butt")
        for xx in (x, x + metrov):
            self.ax.plot([xx, xx], [y - 25, y + 25], color=TEXT, linewidth=0.8, zorder=10)
        popis = f"{metrov} m" if metrov < 1000 else f"{metrov // 1000} km"
        self.ax.text(x + metrov / 2, y + 45, popis, ha="center", va="bottom", fontsize=7.5, color=TEXT, zorder=10)

    def popis_ulice(self, lon, lat, text, uhol=0, velkost=6.5):
        x, y = self.p(lon, lat)
        self.ax.text(x, y, text, ha="center", va="center", fontsize=velkost, color="#8C857A",
                     fontstyle="italic", rotation=uhol, zorder=6)
