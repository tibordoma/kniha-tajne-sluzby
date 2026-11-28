"""Výrez z OpenStreetMap cez Overpass API (pre malé mestá a výrezy, kde nie je .pbf).

Uloží rovnaký GeoJSON ako osm_vyrez.py do raw/mapy/osm/:
  python3 -I nastroje/osm_overpass.py londyn-centrum -0.165 51.497 -0.100 51.522

Licencia dát: © prispievatelia OpenStreetMap, ODbL 1.0.
"""
import json, os, sys, time, urllib.parse, urllib.request

KOREN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
nazov = sys.argv[1]
x0, y0, x1, y1 = map(float, sys.argv[2:6])
bb = f"{y0},{x0},{y1},{x1}"
CESTY = "motorway|trunk|primary|secondary|tertiary|residential|unclassified|living_street|pedestrian|motorway_link|trunk_link|primary_link|secondary_link|tertiary_link"
q = f"""[out:json][timeout:120];
(
  way["highway"~"^({CESTY})$"]({bb});
  way["railway"="rail"][!"service"]({bb});
  way["waterway"~"^(river|canal)$"]({bb});
  way["natural"="water"]({bb});
  relation["natural"="water"]({bb});
  way["leisure"~"^(park|garden)$"]({bb});
  way["landuse"~"^(grass|forest)$"]({bb});
);
out geom;"""
data = urllib.parse.urlencode({"data": q}).encode()
for pokus in range(4):
    try:
        req = urllib.request.Request("https://overpass-api.de/api/interpreter", data=data,
                                     headers={"User-Agent": "kniha-mapy/1.0"})
        with urllib.request.urlopen(req, timeout=180) as r:
            res = json.load(r)
        break
    except Exception as e:
        print("chyba", e); time.sleep(10 * (pokus + 1))
else:
    sys.exit(1)

prvky = []
for el in res["elements"]:
    t = el.get("tags", {})
    if el["type"] == "way" and "geometry" in el:
        body = [(round(p["lon"], 5), round(p["lat"], 5)) for p in el["geometry"]]
        if t.get("highway"):
            druh = "cesta"
        elif t.get("railway"):
            druh = "zeleznica"
        elif t.get("waterway"):
            druh = "tok"
        elif t.get("natural") == "water":
            druh = "voda"
        else:
            druh = "park"
        if druh in ("voda", "park"):
            if body[0] != body[-1]:
                continue
            geom = {"type": "MultiPolygon", "coordinates": [[body]]}
        else:
            geom = {"type": "LineString", "coordinates": body}
        prvky.append({"type": "Feature", "geometry": geom,
                      "properties": {"druh": druh, "highway": t.get("highway"), "name": t.get("name"), "name:en": t.get("name:en")}})
    elif el["type"] == "relation":
        rings = []
        for m in el.get("members", []):
            if m.get("role") == "outer" and "geometry" in m:
                rings.append([(round(p["lon"], 5), round(p["lat"], 5)) for p in m["geometry"]])
        # spojiť úseky do uzavretých kruhov
        spojene = []
        while rings:
            r = rings.pop(0)
            zmena = True
            while r[0] != r[-1] and zmena:
                zmena = False
                for i, s in enumerate(rings):
                    if s[0] == r[-1]: r += s[1:]; rings.pop(i); zmena = True; break
                    if s[-1] == r[-1]: r += s[-2::-1]; rings.pop(i); zmena = True; break
            if r[0] == r[-1]:
                spojene.append([r])
        if spojene:
            prvky.append({"type": "Feature", "geometry": {"type": "MultiPolygon", "coordinates": spojene},
                          "properties": {"druh": "voda", "name": t.get("name"), "name:en": None}})
cesta = os.path.join(KOREN, "raw", "mapy", "osm", nazov + ".geojson")
with open(cesta, "w") as f:
    json.dump({"type": "FeatureCollection", "bbox": [x0, y0, x1, y1],
               "zdroj": "OpenStreetMap (Overpass API), ODbL 1.0", "features": prvky}, f, ensure_ascii=False)
print(cesta, len(prvky), "prvkov", os.path.getsize(cesta) // 1024, "kB")
