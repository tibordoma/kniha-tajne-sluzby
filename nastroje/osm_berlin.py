"""Podklad pre prehľadný plán celého Berlína (kap. 16).

Z extraktu BBBike Berlin.osm.pbf vyberie:
  - hranice štvrtí (boundary=administrative, admin_level=10, Ortsteile) – z nich sa
    v skripte mapy skladajú sektory a Západný Berlín (štvrte sa od roku 1945 nemenili
    tak, aby to na prehľadnej mape bolo vidieť);
  - hranicu spolkovej krajiny Berlín (admin_level=4);
  - väčšie vodné plochy (natural=water, plocha nad prah) a rieky/kanály (waterway);
  - hlavné cesty (motorway, trunk, primary).
Geometrie sa zjednodušia, aby výstup ostal malý.

  python3 -I nastroje/osm_berlin.py Berlin.osm.pbf berlin-celok

Licencia dát: © prispievatelia OpenStreetMap, ODbL 1.0.
"""
import json, os, sys
import osmium
from shapely.geometry import Polygon, MultiPolygon, LineString, mapping
from shapely.ops import unary_union

KOREN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
pbf, nazov = sys.argv[1], sys.argv[2]
TOL = 0.0002          # ~15 m
MIN_VODA = 4e-6       # ~0.03 km² v stupňoch² (zhruba)


def polygon(a):
    polys = []
    for outer in a.outer_rings():
        ring = [(p.lon, p.lat) for p in outer]
        inner = [[(p.lon, p.lat) for p in i] for i in a.inner_rings(outer)]
        if len(ring) >= 4:
            polys.append(Polygon(ring, [r for r in inner if len(r) >= 4]))
    if not polys:
        return None
    g = unary_union([p.buffer(0) for p in polys])
    return g


class H(osmium.SimpleHandler):
    def __init__(self):
        super().__init__()
        self.prvky = []

    def pridaj(self, g, vlastnosti, tol=TOL):
        g = g.simplify(tol, preserve_topology=True)
        if g.is_empty:
            return
        self.prvky.append({"type": "Feature", "geometry": mapping(g), "properties": vlastnosti})

    def area(self, a):
        t = {k.k: k.v for k in a.tags}
        try:
            if t.get("boundary") == "administrative" and t.get("admin_level") in ("4", "10"):
                if t.get("admin_level") == "4" and t.get("name") != "Berlin":
                    return
                g = polygon(a)
                if g is not None:
                    self.pridaj(g, {"druh": "hranica" if t["admin_level"] == "4" else "stvrt",
                                    "name": t.get("name")}, tol=0.0001)
            elif t.get("natural") == "water" or t.get("water") or t.get("waterway") == "riverbank":
                g = polygon(a)
                if g is not None and g.area > MIN_VODA:
                    self.pridaj(g, {"druh": "voda", "name": t.get("name")})
        except (osmium.InvalidLocationError, ValueError):
            return

    def way(self, w):
        t = {k.k: k.v for k in w.tags}
        druh = None
        if t.get("highway") in ("motorway", "trunk", "primary"):
            druh = "cesta"
        elif t.get("waterway") in ("river", "canal"):
            druh = "tok"
        if druh is None:
            return
        try:
            body = [(n.lon, n.lat) for n in w.nodes]
        except osmium.InvalidLocationError:
            return
        if len(body) < 2:
            return
        self.pridaj(LineString(body), {"druh": druh, "highway": t.get("highway"), "name": t.get("name")})


h = H()
h.apply_file(pbf, locations=True)
cesta = os.path.join(KOREN, "raw", "mapy", "osm", nazov + ".geojson")
with open(cesta, "w") as f:
    json.dump({"type": "FeatureCollection", "bbox": [13.08, 52.33, 13.77, 52.68],
               "zdroj": "OpenStreetMap (BBBike " + os.path.basename(pbf) + "), ODbL 1.0",
               "features": h.prvky}, f, ensure_ascii=False)
print(cesta, len(h.prvky), "prvkov", os.path.getsize(cesta) // 1024, "kB")
