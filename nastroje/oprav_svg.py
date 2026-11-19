"""Oprava písma v SVG z matplotlibu pre Adobe Reader.

Glyfy, ktoré sú čistým obdĺžnikom (napr. „l“, „i“, „I“ v písme Lato), Adobe Reader
zarovná na pixely a vykreslí hrubšie ako ostatné písmená. Každému takému obrysu
pridáme jeden bod navyše (stred hornej hrany posunutý o 2 jednotky glyfu, t. j.
asi 0,03 pt), takže už nie je obdĺžnikom a vykreslí sa ako ostatné.

  python3 -I nastroje/oprav_svg.py [súbory.svg ...]   (bez argumentov: všetky v typst/obrazky)
"""
import glob, os, re, sys

KOREN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CISLO = r"-?\d+(?:\.\d+)?"
OBDLZNIK = re.compile(r"M ({c}) ({c})\s+L ({c}) ({c})\s+L ({c}) ({c})\s+L ({c}) ({c})\s+(?:L ({c}) ({c})\s+)?z".format(c=CISLO))


def _uprav(m):
    p = [float(m.group(i)) for i in range(1, 9)]
    xs, ys = p[0::2], p[1::2]
    if len(set(xs)) != 2 or len(set(ys)) != 2:
        return m.group(0)                      # nie je to osovo rovnobežný obdĺžnik
    body = [(p[i], p[i + 1]) for i in range(0, 8, 2)]
    hore = max(ys)
    # nájdi hranu na vrchu a vlož do jej stredu bod o 2 jednotky vyššie
    for i in range(4):
        a, b = body[i], body[(i + 1) % 4]
        if a[1] == b[1] == hore:
            stred = ((a[0] + b[0]) / 2, hore + 2)
            nove = body[:i + 1] + [stred] + body[i + 1:]
            break
    else:
        return m.group(0)
    f = lambda v: ("%g" % v)
    d = "M %s %s " % (f(nove[0][0]), f(nove[0][1]))
    d += " ".join("L %s %s" % (f(x), f(y)) for x, y in nove[1:])
    return d + " z"


def oprav_text(svg):
    def path(m):
        return m.group(1) + OBDLZNIK.sub(_uprav, m.group(2)) + m.group(3)
    return re.sub(r'(<path id="[^"]+" d=")([^"]*)(")', path, svg)


def oprav_subor(cesta):
    s = open(cesta, encoding="utf-8").read()
    n = oprav_text(s)
    if n != s:
        open(cesta, "w", encoding="utf-8").write(n)
        return True
    return False


if __name__ == "__main__":
    subory = sys.argv[1:] or glob.glob(os.path.join(KOREN, "typst", "obrazky", "**", "*.svg"), recursive=True)
    for c in sorted(subory):
        if oprav_subor(c):
            print("opravené:", os.path.relpath(c, KOREN))
