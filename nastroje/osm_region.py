"""Výrez z OpenStreetMap pre regionálnu mapu (desiatky kilometrov).

Na rozdiel od osm_vyrez.py (plán mesta) berie len hlavné cesty, rieky,
väčšie vodné plochy, lesy, zastavané územie a štátne hranice, všetko
zjednodušené. Vstupom môže byť viac súborov .osm.pbf (napr. kraje dvoch
štátov z https://download.openstreetmap.fr/extracts/); veľké .pbf sa do
repozitára neukladajú.

  python3 -I nastroje/osm_region.py bratislava-okolie 16.85 48.03 17.33 48.31 bratislavsky.osm.pbf niederosterreich.osm.pbf

Licencia dát: © prispievatelia OpenStreetMap, ODbL 1.0.
"""
import json, os, sys
import osmium
from shapely.geometry import LineString, Polygon, box, mapping
from shapely.ops import unary_union

KOREN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
nazov = sys.argv[1]
x0, y0, x1, y1 = map(float, sys.argv[2:6])
subory = sys.argv[6:]
OREZ = box(x0, y0, x1, y1)
TOL = 0.00015          # zjednodušenie v stupňoch (asi 10 – 15 m)

CESTY = {"motorway", "trunk", "primary", "secondary", "motorway_link", "trunk_link"}
MIN_PLOCHA = {"voda": 2e-6, "les": 2e-5, "zastavane": 4e-6}


class H(osmium.SimpleHandler):
    def __init__(self):
        super().__init__()
        self.ciary = []
        self.plochy = {"voda": [], "les": [], "zastavane": []}

    def way(self, w):
        t = {k.k: k.v for k in w.tags}
        druh = None
        if t.get("highway") in CESTY:
            druh = "cesta"
        elif t.get("waterway") == "river":
            druh = "tok"
        elif t.get("boundary") == "administrative" and t.get("admin_level") == "2":
            druh = "hranica"
        if druh is None:
            return
        try:
            body = [(n.lon, n.lat) for n in w.nodes]
        except osmium.InvalidLocationError:
            return
        if len(body) < 2:
            return
        g = LineString(body)
        if not g.intersects(OREZ):
            return
        g = g.intersection(OREZ).simplify(TOL)
        if g.is_empty:
            return
        self.ciary.append({"type": "Feature", "geometry": mapping(g),
                           "properties": {"druh": druh, "highway": t.get("highway"), "name": t.get("name"),
                                          "osm_id": w.id}})

    def area(self, a):
        t = {k.k: k.v for k in a.tags}
        if t.get("natural") == "water" or t.get("waterway") == "riverbank":
            druh = "voda"
        elif t.get("landuse") == "forest" or t.get("natural") == "wood":
            druh = "les"
        elif t.get("landuse") in ("residential", "industrial", "commercial", "retail"):
            druh = "zastavane"
        else:
            return
        try:
            for outer in a.outer_rings():
                ring = [(p.lon, p.lat) for p in outer]
                if len(ring) < 4:
                    continue
                g = Polygon(ring)
                if not g.is_valid:
                    g = g.buffer(0)
                if g.area < MIN_PLOCHA[druh] or not g.intersects(OREZ):
                    continue
                self.plochy[druh].append(g.intersection(OREZ))
        except osmium.InvalidLocationError:
            return


h = H()
for s in subory:
    h.apply_file(s, locations=True)

prvky = list({(p["properties"]["druh"], p["properties"]["osm_id"]): p for p in h.ciary}.values())
for druh, gs in h.plochy.items():
    if not gs:
        continue
    spolu = unary_union(gs).simplify(TOL)
    prvky.append({"type": "Feature", "geometry": mapping(spolu), "properties": {"druh": druh}})

cesta = os.path.join(KOREN, "raw", "mapy", "osm", nazov + ".geojson")
with open(cesta, "w") as f:
    json.dump({"type": "FeatureCollection", "bbox": [x0, y0, x1, y1],
               "zdroj": "OpenStreetMap (" + ", ".join(os.path.basename(s) for s in subory) + "), ODbL 1.0",
               "features": prvky}, f, ensure_ascii=False)
print(cesta, len(prvky), "prvkov", os.path.getsize(cesta) // 1024, "kB")
