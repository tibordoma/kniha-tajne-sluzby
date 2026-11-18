"""Kap. 4: Albertiho šifrovací kotúč (1467) podľa jeho opisu v De componendis cifris.
Vonkajší pevný kruh: ABCDEFGILMNOPQRSTVXZ1234, vnútorný otočný: gklnprtuz&xysomqihfdbace."""
import math, os
KOREN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
von = list("ABCDEFGILMNOPQRSTVXZ1234")
vnu = list("gklnprtuz&xysomqihfdbace")
C = "#A51F24"; T = "#3A3A3A"
cx = cy = 160
r1, r2, r3, r4 = 150, 118, 116, 84   # vonkajší kruh medzi r1–r2, vnútorný medzi r3–r4
s = ['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 320 320" font-family="Lato, sans-serif">']
s.append(f'<circle cx="{cx}" cy="{cy}" r="{r1}" fill="#F7EFEA" stroke="{C}" stroke-width="2"/>')
s.append(f'<circle cx="{cx}" cy="{cy}" r="{r3}" fill="#FFFFFF" stroke="{T}" stroke-width="1.4"/>')
s.append(f'<circle cx="{cx}" cy="{cy}" r="{r4}" fill="#F1F1F1" stroke="{T}" stroke-width="1"/>')
n = 24
for i in range(n):
    a = 2 * math.pi * i / n - math.pi / 2 - math.pi / n
    for (ra, rb, col, w) in ((r1, r2, C, 0.8), (r3, r4, T, 0.6)):
        s.append(f'<line x1="{cx+ra*math.cos(a):.1f}" y1="{cy+ra*math.sin(a):.1f}" x2="{cx+rb*math.cos(a):.1f}" y2="{cy+rb*math.sin(a):.1f}" stroke="{col}" stroke-width="{w}"/>')
    am = 2 * math.pi * i / n - math.pi / 2
    deg = math.degrees(am) + 90
    # Písmená v dolnej polovici otočiť o 180°, aby nestáli hore nohami (q × b, m × w).
    if 90 < deg % 360 < 270:
        deg += 180
    for (rr, t, col, fs, fw) in (((r1 + r2) / 2, von[i], C, 15, "bold"), ((r3 + r4) / 2, vnu[i], T, 14, "normal")):
        x, y = cx + rr * math.cos(am), cy + rr * math.sin(am)
        s.append(f'<text x="{x:.1f}" y="{y:.1f}" font-size="{fs}" font-weight="{fw}" fill="{col}" text-anchor="middle" dominant-baseline="central" transform="rotate({deg:.1f} {x:.1f} {y:.1f})">{t.replace("&","&amp;")}</text>')
s.append(f'<circle cx="{cx}" cy="{cy}" r="5" fill="{C}"/>')
s.append(f'<text x="{cx}" y="{cy-30}" font-size="12" fill="{T}" text-anchor="middle">otočný kruh</text>')
s.append(f'<text x="{cx}" y="{cy+38}" font-size="12" fill="{T}" text-anchor="middle">(Mobilis)</text>')
s.append('</svg>')
cesta = os.path.join(KOREN, "typst", "obrazky", "ch04", "04-02-alberti-disk.svg")
open(cesta, "w").write("\n".join(s)); print(cesta)
