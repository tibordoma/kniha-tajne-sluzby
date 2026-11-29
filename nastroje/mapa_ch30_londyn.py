"""Mapa ku kap. 30: centrum Londýna – Waterloo Bridge (Markov, 7. 9. 1978) a Bush House
(BBC World Service, kam išiel do práce), hotel Millennium na Grosvenor Square (Litvinenko,
1. 11. 2006, čaj v Pine Bar) a reštaurácia Itsu na Piccadilly (stretnutie 1. 11. 2006).
Polohy približné. Podklad: OpenStreetMap (raw/mapy/osm/londyn-centrum)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import PlanMesta, CERVENA, TMAVA, KOREN

m = PlanMesta("londyn-centrum", rozsah=(-0.160, 51.500, -0.106, 51.517), velkost=(16, 10.5))
# [SM] bez tunela Elizabeth Line (otvorená 2022, pod zemou)
m.data["features"] = [f for f in m.data["features"]
                      if not (f["properties"]["druh"] == "zeleznica" and f["properties"].get("name") == "Elizabeth Line")]
m.podklad()
m.bod(-0.1173, 51.5094, "Waterloo Bridge\n(Markov, 1978)", velky=True, tucne=True, dx=8, dy=-8)
m.bod(-0.1176, 51.5129, "Bush House\n(BBC World Service)", velky=True, farba=TMAVA, dx=8, dy=6)
m.bod(-0.1515, 51.5116, "hotel Millennium\n(Litvinenko, 2006)", velky=True, tucne=True, dx=8, dy=6)
m.bod(-0.1395, 51.5086, "Itsu", velky=True, farba=TMAVA, dx=8, dy=-4)
m.nazov(-0.1235, 51.5052, "Temža", velkost=8, voda=True)
m.nazov(-0.1545, 51.5065, "Hyde Park", velkost=7, farba=TMAVA)
m.nazov(-0.1245, 51.5125, "Covent Garden", velkost=7, farba=TMAVA)
m.mierka(500)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch30", "30-01-mapa-londyn.svg"))
print("ok")
