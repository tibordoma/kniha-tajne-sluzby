"""Mapa ku kap. 23: Moskva studenej vojny -- Krasnolužský železničný most
(zatknutie Marthy Petersonovej 15. 7. 1977), veľvyslanectvo USA na Novinskom
bulvári, výšková budova na Kudrinskom námestí (Tolkačovov byt asi 400 m od
veľvyslanectva), Veľké divadlo (prvý telefonát CIA Tolkačovovi 5. 3. 1978)
a Lubianka. Podklad: OpenStreetMap (raw/mapy/osm/moskva-zapad.geojson)."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from mapy import PlanMesta, CERVENA, TMAVA, KOREN

m = PlanMesta("moskva-zapad", rozsah=(37.532, 55.716, 37.642, 55.768), velkost=(16, 12.5))
m.podklad(zvyraznit=("Московский Кремль", "Посольство США"))

m.bod(37.5477, 55.7281, "Krasnolužský most\n(Petersonová zatknutá\n15. júla 1977)", velky=True, tucne=True, dx=8, dy=-4)
m.bod(37.5791, 55.75619, "veľvyslanectvo USA", velky=True, tucne=True, dx=-8, ha="right", dy=-6)
m.bod(37.5822, 55.7591, "výšková budova na Kudrinskom\nnámestí (Tolkačovov byt)", velky=True, tucne=True, dx=-8, ha="right", dy=8)
m.bod(37.6186, 55.7601, "Veľké divadlo\n(prvý telefonát CIA\nTolkačovovi 1978)", velky=True, tucne=True, dx=-8, ha="right", dy=10)
m.bod(37.62682, 55.75957, "Lubianka\n(KGB)", velky=True, tucne=True, farba=TMAVA, dx=8, dy=-4)
m.nazov(37.6175, 55.7505, "Kremeľ", velkost=8.5, farba=TMAVA)
m.nazov(37.5575, 55.7212, "Lužniki", velkost=8, farba=TMAVA)
m.nazov(37.553, 55.7512, "rieka Moskva", velkost=7, voda=True)
m.mierka(1000)
m.uloz(os.path.join(KOREN, "typst", "obrazky", "ch23", "23-01-mapa-moskva.svg"))
print("ok")
