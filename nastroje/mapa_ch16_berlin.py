"""Kap. 16: Berlín 1945 – 1990 – sektory, hranica Západného Berlína (múr od 1961),
tunel operácie Gold, Checkpoint Charlie, Teufelsberg, Spojenecké múzeum, Glienický most.

Podklad: raw/mapy/osm/berlin-celok.geojson (nastroje/osm_berlin.py, © prispievatelia OSM).
Sektory sa skladajú z dnešných štvrtí (Ortsteile) podľa obvodov z rokov 1945 – 1990;
hranica je preto len približná (napr. Staaken, výmeny území pri Gatowe).
Súradnice bodov: wiki-de-Operation_Gold (tunel), wiki-en-Glienicke_Bridge,
wiki-en-Checkpoint_Charlie, wiki-en-Teufelsberg, wiki-en-Allied_Museum.
"""
import sys, os, json
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN, TEXT, VODA_TEXT
from shapely.geometry import shape
from shapely.ops import unary_union

USA = ["Kreuzberg", "Neukölln", "Britz", "Buckow", "Rudow", "Gropiusstadt", "Tempelhof", "Mariendorf",
       "Marienfelde", "Lichtenrade", "Schöneberg", "Friedenau", "Steglitz", "Lichterfelde", "Lankwitz",
       "Zehlendorf", "Dahlem", "Nikolassee", "Wannsee", "Schlachtensee"]
GB = ["Tiergarten", "Moabit", "Hansaviertel", "Charlottenburg", "Charlottenburg-Nord", "Westend",
      "Wilmersdorf", "Halensee", "Schmargendorf", "Grunewald", "Spandau", "Haselhorst", "Siemensstadt",
      "Staaken", "Gatow", "Kladow", "Hakenfelde", "Falkenhagener Feld", "Wilhelmstadt"]
FR = ["Wedding", "Gesundbrunnen", "Reinickendorf", "Tegel", "Konradshöhe", "Heiligensee", "Frohnau",
      "Hermsdorf", "Waidmannslust", "Lübars", "Wittenau", "Märkisches Viertel", "Borsigwalde"]

with open(os.path.join(KOREN, "raw", "mapy", "osm", "berlin-celok.geojson")) as f:
    F = json.load(f)["features"]
berlin = [shape(x["geometry"]) for x in F if x["properties"]["druh"] == "hranica"][0].simplify(0.0001)
stvrte = {x["properties"]["name"]: shape(x["geometry"]).buffer(0) for x in F
          if x["properties"]["druh"] == "stvrt" and shape(x["geometry"]).buffer(0).intersection(berlin).area
          > 0.5 * shape(x["geometry"]).buffer(0).area}
for n in USA + GB + FR:
    assert n in stvrte, n
spoj = lambda zoznam: unary_union([stvrte[n].buffer(0.00005) for n in zoznam]).buffer(-0.00005)
sektor = {k: v.simplify(0.0001) for k, v in {"USA": spoj(USA), "GB": spoj(GB), "FR": spoj(FR)}.items()}
zapad = unary_union(list(sektor.values())).buffer(0.0001).buffer(-0.0001)
vychod = berlin.buffer(0).difference(zapad)

m = Mapa("+proj=tmerc +lon_0=13.4 +lat_0=52.5 +k=1 +datum=WGS84 +units=m", (13.06, 52.34, 13.78, 52.68),
         velkost=(16, 11.5))
SUS_OKOLIE = "#F1EEE8"
m.ax.set_facecolor(SUS_OKOLIE); m.fig.patch.set_facecolor(SUS_OKOLIE)
FARBY = {"USA": "#E8DCCB", "GB": "#E2E2D2", "FR": "#DCE2E4"}
m._polygon(vychod, facecolor="#E2C3BF", edgecolor="none", zorder=1)
for k, g in sektor.items():
    m._polygon(g, facecolor=FARBY[k], edgecolor="#B9B0A3", linewidth=0.5, zorder=1)
# voda a toky (len väčšie plochy; čiary spojené do jednej cesty kvôli veľkosti SVG)
for x in F:
    if x["properties"]["druh"] == "voda" and shape(x["geometry"]).area > 2e-5:
        m._polygon(shape(x["geometry"]).simplify(0.0003), facecolor="#D5E0E8", edgecolor="none", zorder=2)
def ciary(filter_, farba, sirka, z):
    X, Y = [], []
    for x in F:
        if filter_(x["properties"]):
            xs, ys = zip(*[m.p(*q) for q in shape(x["geometry"]).simplify(0.0003).coords])
            X += list(xs) + [float("nan")]; Y += list(ys) + [float("nan")]
    m.ax.plot(X, Y, color=farba, linewidth=sirka, zorder=z, solid_capstyle="round")
ciary(lambda v: v["druh"] == "tok" and v.get("name") in ("Spree", "Havel", "Teltowkanal", "Dahme"), "#C3D3DF", 0.7, 2)
ciary(lambda v: v["druh"] == "cesta" and v["highway"] in ("motorway", "trunk"), "#FFFFFF", 0.9, 3)
# hranica mesta a múr (hranica Západného Berlína)
def obrys(g, **kw):
    for p in getattr(g, "geoms", [g]):
        xs, ys = zip(*[m.p(*q) for q in p.exterior.coords])
        m.ax.plot(xs, ys, **kw)
obrys(berlin.buffer(0), color="#7E7468", linewidth=0.8, linestyle=(0, (4, 2)), zorder=4)
obrys(zapad, color=CERVENA, linewidth=2.0, zorder=5)

m.nazov(13.285, 52.588, "Francúzsky\nsektor", velkost=7.5, farba=TMAVA)
m.nazov(13.205, 52.545, "Britský\nsektor", velkost=7.5, farba=TMAVA)
m.nazov(13.33, 52.425, "Americký\nsektor", velkost=7.5, farba=TMAVA)
m.nazov(13.56, 52.53, "Sovietsky sektor\n(Východný Berlín)", velkost=7.5, farba=TMAVA)
m.nazov(13.72, 52.64, "NDR", velkost=8, farba=TEXT)
m.nazov(13.12, 52.362, "Potsdam", velkost=7, farba=TEXT)

body = [
    (13.5283, 52.4122, "tunel operácie Gold\n(Rudow – Altglienicke)", 7, -9, "left", True, CERVENA),
    (13.3903, 52.5075, "Checkpoint Charlie", 7, 9, "left", True, CERVENA),
    (13.0901, 52.4134, "Glienický most", 0, 10, "center", True, CERVENA),
    (13.2411, 52.4975, "Teufelsberg", 7, 3, "left", False, TMAVA),
    (13.2725, 52.4558, "Spojenecké múzeum", 7, -2, "left", False, TMAVA),
]
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
m.legenda([("hranica Západného Berlína (od roku 1961 múr)", CERVENA, "-"),
           ("hranica dnešného Berlína", "#7E7468", "--")], poloha="lower right")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch16", "16-09-mapa-berlin.svg"))
print("ok")
