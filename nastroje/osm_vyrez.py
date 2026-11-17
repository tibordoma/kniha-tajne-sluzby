"""Vyrez z OpenStreetMap pre plán mesta.

Z veľkého súboru .osm.pbf (BBBike, https://download.bbbike.org/osm/bbbike/)
vyberie v obdĺžniku cesty, vodu, parky a železnice a uloží ich ako malý
GeoJSON do raw/mapy/osm/. Veľký .pbf sa do repozitára neukladá.

  python3 -I nastroje/osm_vyrez.py Moscow.osm.pbf moskva-centrum 37.555 55.735 37.665 55.775

Licencia dát: © prispievatelia OpenStreetMap, ODbL 1.0 -- v popise mapy
uviesť „Podklad: © prispievatelia OpenStreetMap“.
"""
import json, os, sys
import osmium

KOREN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
pbf, nazov = sys.argv[1], sys.argv[2]
x0, y0, x1, y1 = map(float, sys.argv[3:7])

CESTY = {"motorway", "trunk", "primary", "secondary", "tertiary", "residential",
         "unclassified", "living_street", "pedestrian", "motorway_link", "trunk_link",
         "primary_link", "secondary_link", "tertiary_link"}


def vnutri(lon, lat):
    return x0 <= lon <= x1 and y0 <= lat <= y1


class H(osmium.SimpleHandler):
    def __init__(self):
        super().__init__()
        self.prvky = []

    def way(self, w):
        t = {k.k: k.v for k in w.tags}
        druh = None
        if t.get("highway") in CESTY:
            druh = "cesta"
        elif t.get("railway") in ("rail",) and t.get("service") is None:
            druh = "zeleznica"
        elif t.get("waterway") in ("river", "canal"):
            druh = "tok"
        if druh is None:
            return
        try:
            body = [(round(n.lon, 5), round(n.lat, 5)) for n in w.nodes]
        except osmium.InvalidLocationError:
            return
        if not any(vnutri(*b) for b in body):
            return
        self.prvky.append({"type": "Feature", "geometry": {"type": "LineString", "coordinates": body},
                           "properties": {"druh": druh, "highway": t.get("highway"),
                                          "name": t.get("name"), "name:en": t.get("name:en")}})

    def area(self, a):
        t = {k.k: k.v for k in a.tags}
        if t.get("natural") == "water" or t.get("waterway") == "riverbank" or t.get("water"):
            druh = "voda"
        elif t.get("leisure") in ("park", "garden") or t.get("landuse") in ("grass", "forest") or t.get("natural") == "wood":
            druh = "park"
        elif t.get("historic") == "castle" or t.get("diplomatic"):
            druh = "objekt"
        else:
            return
        polys = []
        try:
            for outer in a.outer_rings():
                ring = [(round(p.lon, 5), round(p.lat, 5)) for p in outer]
                if any(vnutri(*b) for b in ring):
                    polys.append([ring])
        except osmium.InvalidLocationError:
            return
        if polys:
            self.prvky.append({"type": "Feature", "geometry": {"type": "MultiPolygon", "coordinates": polys},
                               "properties": {"druh": druh, "name": t.get("name"), "name:en": t.get("name:en"),
                                              "osm_id": a.orig_id()}})


h = H()
h.apply_file(pbf, locations=True)
os.makedirs(os.path.join(KOREN, "raw", "mapy", "osm"), exist_ok=True)
cesta = os.path.join(KOREN, "raw", "mapy", "osm", nazov + ".geojson")
with open(cesta, "w") as f:
    json.dump({"type": "FeatureCollection", "bbox": [x0, y0, x1, y1],
               "zdroj": "OpenStreetMap (BBBike " + os.path.basename(pbf) + "), ODbL 1.0",
               "features": h.prvky}, f, ensure_ascii=False)
print(cesta, len(h.prvky), "prvkov", os.path.getsize(cesta) // 1024, "kB")
