"""Wikimedia Commons: hľadanie, licencia a stiahnutie obrázka (najviac 1000 px na šírku).

  python3 -I nastroje/wikimedia.py hladaj "Kadesh relief"          -- zoznam súborov
  python3 -I nastroje/wikimedia.py info "File:XYZ.jpg"              -- autor, licencia, rozmery
  python3 -I nastroje/wikimedia.py stiahni "File:XYZ.jpg" cesta.jpg -- stiahne + uloží licenciu do raw/licencie/
"""
import json, os, re, sys, urllib.parse, urllib.request, urllib.error, html

KOREN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
API = "https://commons.wikimedia.org/w/api.php"
UA = {"User-Agent": "kniha-tajne-sluzby/0.1 (book research; python urllib)"}


def _otvor(url):
    import time
    for pokus in range(6):
        try:
            return urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=120)
        except urllib.error.HTTPError as e:
            if e.code != 429 or pokus == 5:
                raise
            time.sleep(10 * (pokus + 1))   # Wikimedia obmedzuje rýchlosť -- počkať a skúsiť znova


def api(**p):
    p.setdefault("format", "json")
    return json.load(_otvor(API + "?" + urllib.parse.urlencode(p)))


def cisti(t):
    return html.unescape(re.sub(r"<[^>]+>", "", t or "")).strip()


def info(nazov, sirka=1000):
    d = api(action="query", titles=nazov, prop="imageinfo",
            iiprop="url|size|extmetadata|mime", iiurlwidth=sirka)
    p = next(iter(d["query"]["pages"].values()))
    ii = p["imageinfo"][0]
    m = ii.get("extmetadata", {})
    g = lambda k: cisti(m.get(k, {}).get("value"))
    return {"subor": nazov, "stranka": ii.get("descriptionurl"), "sirka": ii.get("width"),
            "vyska": ii.get("height"), "url": ii.get("thumburl") or ii.get("url"),
            "autor": g("Artist"), "licencia": g("LicenseShortName"), "licencia_url": g("LicenseUrl"),
            "popis": g("ImageDescription")[:400], "datum": g("DateTimeOriginal"), "kredit": g("Credit")[:200]}


if __name__ == "__main__":
    cmd = sys.argv[1]
    if cmd == "hladaj":
        d = api(action="query", list="search", srsearch=sys.argv[2], srnamespace=6, srlimit=int(sys.argv[3]) if len(sys.argv) > 3 else 15)
        for r in d["query"]["search"]:
            print(r["title"])
    elif cmd == "info":
        print(json.dumps(info(sys.argv[2]), ensure_ascii=False, indent=1))
    elif cmd == "stiahni":
        i = info(sys.argv[2])
        ciel = sys.argv[3]
        with open(ciel, "wb") as f:
            f.write(_otvor(i["url"]).read())
        # Commons posiela najbližší štandardný náhľad (napr. 1280 px) --
        # zmenšiť na najviac 1000 px šírky (rozhodnutie autora).
        from PIL import Image
        im = Image.open(ciel)
        if im.width > 1000:
            im = im.resize((1000, round(im.height * 1000 / im.width)), Image.LANCZOS)
            im.save(ciel, quality=90) if ciel.lower().endswith((".jpg", ".jpeg")) else im.save(ciel)
        os.makedirs(os.path.join(KOREN, "raw", "licencie"), exist_ok=True)
        with open(os.path.join(KOREN, "raw", "licencie", os.path.basename(ciel) + ".json"), "w") as f:
            json.dump(i, f, ensure_ascii=False, indent=1)
        print(ciel, i["licencia"], "|", i["autor"])
