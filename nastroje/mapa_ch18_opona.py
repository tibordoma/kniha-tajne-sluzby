"""Kap. 18: Za železnou oponou – ČSSR a NDR (hranice 1949 – 1990), železná opona, miesta z kapitoly.

Podklad: Natural Earth 1:50m (štáty) a raw/mapy/ndr-1949-1990.geojson (NDR zložená z dnešných
spolkových krajín podľa Natural Earth 1:10m admin-1; hranica je preto približná).
Súradnice: Všeruby (wiki-cs-Akce_Kámen, PaD 2013/02), Svatý Kříž pri Chebe (Lukeš 2011),
Normannenstraße (wiki-en-Stasi_Museum), Runde Ecke Lipsko, Bonn, Pullach (wiki-en-Gabriele_Gast).
"""
import sys, os, json
sys.path.insert(0, os.path.dirname(__file__))
from mapy import Mapa, CERVENA, TMAVA, KOREN, TEXT, ZVYRAZNENIE, SUS, krajiny
from shapely.geometry import shape
from shapely.ops import unary_union

k = krajiny()
with open(os.path.join(KOREN, "raw", "mapy", "ndr-1949-1990.geojson")) as f:
    ndr = shape(json.load(f)["features"][0]["geometry"])
cssr = unary_union([k["CZE"], k["SVK"]])
# Západný Berlín (tri západné sektory) z rovnakého výrezu OSM ako mapa 16.1 – nepatril NDR
with open(os.path.join(KOREN, "raw", "mapy", "osm", "berlin-celok.geojson")) as f:
    _F = json.load(f)["features"]
_ZB = ["Kreuzberg", "Neukölln", "Britz", "Buckow", "Rudow", "Gropiusstadt", "Tempelhof", "Mariendorf",
       "Marienfelde", "Lichtenrade", "Schöneberg", "Friedenau", "Steglitz", "Lichterfelde", "Lankwitz",
       "Zehlendorf", "Dahlem", "Nikolassee", "Wannsee", "Schlachtensee",
       "Tiergarten", "Moabit", "Hansaviertel", "Charlottenburg", "Charlottenburg-Nord", "Westend",
       "Wilmersdorf", "Halensee", "Schmargendorf", "Grunewald", "Spandau", "Haselhorst", "Siemensstadt",
       "Staaken", "Gatow", "Kladow", "Hakenfelde", "Falkenhagener Feld", "Wilhelmstadt",
       "Wedding", "Gesundbrunnen", "Reinickendorf", "Tegel", "Konradshöhe", "Heiligensee", "Frohnau",
       "Hermsdorf", "Waidmannslust", "Lübars", "Wittenau", "Märkisches Viertel", "Borsigwalde"]
zapadny_berlin = unary_union([shape(x["geometry"]).buffer(0.0005) for x in _F
                              if x["properties"]["druh"] == "stvrt" and x["properties"]["name"] in _ZB]).buffer(-0.0005)
ndr = ndr.difference(zapadny_berlin)
# jadro SRN bez NDR (s rezervou, aby sa nezapočítali úzke pásy na pobreží a pri Odre,
# kde sa obrys NDR z mierky 1:10m nekryje so štátom z mierky 1:50m)
frg = k["DEU"].difference(ndr.buffer(0.15))
zapad = unary_union([frg, k["AUT"]])
vychod = unary_union([cssr, ndr, k["HUN"]])

m = Mapa("+proj=lcc +lat_1=46 +lat_2=54 +lon_0=13 +lat_0=50 +datum=WGS84", (5.2, 46.6, 22.8, 55.2), velkost=(16, 13))
m.podklad()
m._polygon(cssr, facecolor=ZVYRAZNENIE, edgecolor=TMAVA, linewidth=0.7, zorder=2)
m._polygon(ndr, facecolor=ZVYRAZNENIE, edgecolor=TMAVA, linewidth=0.7, zorder=2)
# železná opona: spoločná hranica Východu (ČSSR, NDR, Maďarsko) so Západom (SRN, Rakúsko)
opona = vychod.boundary.intersection(zapad.buffer(0.2))
for ln in getattr(opona, "geoms", [opona]):
    if ln.geom_type == "LineString" and ln.length > 0.05:
        xs, ys = zip(*[m.p(*q) for q in ln.coords])
        m.ax.plot(xs, ys, color=CERVENA, linewidth=2.2, zorder=4, solid_capstyle="round")

# Západný Berlín: ostrov Západu s hranicou (od 1961 múr) vo farbe železnej opony
m._polygon(zapadny_berlin, facecolor=SUS, edgecolor=CERVENA, linewidth=1.0, zorder=4)
m.nazov(12.4, 53.35, "NDR", velkost=9, farba=TMAVA)
m.nazov(16.6, 49.35, "ČSSR", velkost=9, farba=TMAVA)
m.nazov(9.2, 51.6, "SRN", velkost=9, farba=TEXT)
m.nazov(14.6, 47.45, "Rakúsko", velkost=8, farba=TEXT)
m.nazov(19.3, 52.4, "Poľsko", velkost=8, farba=TEXT)
m.nazov(11.5, 54.75, "Baltské more", velkost=7.5, voda=True)

body = [
    (12.99, 49.34, "Všeruby (falošná\nhranica 1948)", 9, 0, "left", True, CERVENA),
    (12.42, 50.08, "Cheb – Svätý Kríž", -6, 2, "right", False, TMAVA),
    (14.42, 50.08, "Praha", 6, 4, "left", True, CERVENA),
    (17.11, 48.15, "Bratislava", 6, -2, "left", False, TMAVA),
    (13.49, 52.51, "Berlín\n(centrála Stasi)", 6, -17, "right", True, CERVENA),
    (12.37, 51.34, "Lipsko\n(Runde Ecke)", 6, 2, "left", False, TMAVA),
    (11.03, 50.98, "Erfurt", 6, -3, "left", False, TMAVA),
    (7.10, 50.73, "Bonn (sekretárky\na Romeovia)", 0, -16, "center", True, CERVENA),
    (11.52, 48.06, "Pullach (BND)", -6, -4, "right", False, TMAVA),
]
for lon, lat, t, dx, dy, ha, v, f in body:
    m.bod(lon, lat, t, dx=dx, dy=dy, ha=ha, velky=v, tucne=v, farba=f)
m.legenda([("železná opona (hranica Východu so Západom,\nv Berlíne od roku 1961 múr)", CERVENA, "-")], poloha="lower left")
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch18", "18-09-mapa-opona.svg"))
print("ok")
