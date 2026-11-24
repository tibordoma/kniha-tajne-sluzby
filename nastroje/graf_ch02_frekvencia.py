import sys
"""Kap. 2: početnosť písmen v slovenčine (raw/pramene/frekvencia-pismen-sk.json).
Statický graf do tlače: jedna séria, bez legendy, popisy len pri prvých šiestich."""
import json, os, sys
sys.path.insert(0, os.path.dirname(__file__))
from mapy import KOREN, CERVENA, TEXT  # nastaví písmo Lato a SVG s krivkami
import matplotlib.pyplot as plt

d = json.load(open(os.path.join(KOREN, "raw", "pramene", "frekvencia-pismen-sk.json")))
fr = sorted(d["frekvencia_percent"].items(), key=lambda x: -x[1])
fr = [(k, v) for k, v in fr if v >= 0.005]  # q sa v texte prakticky nevyskytuje
pis = [k.upper() for k, _ in fr]; hod = [v for _, v in fr]

fig, ax = plt.subplots(figsize=(16 / 2.54, 6.2 / 2.54))
ax.bar(range(len(hod)), hod, width=0.78, color=CERVENA, zorder=3)
ax.set_xticks(range(len(pis)), pis, fontsize=8, color=TEXT)
ax.tick_params(axis="x", length=0, pad=3)
ax.set_yticks([0, 2, 4, 6, 8, 10, 12])
ax.set_yticklabels(["0", "2", "4", "6", "8", "10", "12 %"], fontsize=7.5, color="#8C857A")
ax.tick_params(axis="y", length=0)
ax.grid(axis="y", color="#E6E1D8", linewidth=0.6, zorder=0)
for s in ("top", "right", "left"):
    ax.spines[s].set_visible(False)
ax.spines["bottom"].set_color("#BDB5A8"); ax.spines["bottom"].set_linewidth(0.8)
for i in range(6):
    ax.text(i, hod[i] + 0.25, f"{hod[i]:.1f}".replace(".", ","), ha="center", va="bottom", fontsize=7.5, color=TEXT)
ax.set_xlim(-0.7, len(hod) - 0.3); ax.set_ylim(0, 12.6)
fig.tight_layout(pad=0.3)
fig.savefig(os.path.join(KOREN, "typst", "obrazky", "ch02", "02-01-frekvencia-pismen.svg"), format="svg")
sys.path.insert(0, os.path.dirname(__file__))
from oprav_svg import oprav_subor   # obdĺžnikové glyfy pre Adobe Reader
oprav_subor(os.path.join(KOREN, "typst", "obrazky", "ch02", "02-01-frekvencia-pismen.svg"))
print("ok", len(hod))
