# Pripraví kópie kapitol pre EPUB a epub/build/kniha.typ so zvolenými časťami.
#   python3 -I epub/priprav.py 1          # Predhovor + Časť I + Slovník + Literatúra
#   python3 -I epub/priprav.py 1 2 3 4 5 6  # celá kniha (aj Epilóg)
#   python3 -I epub/priprav.py k9 k26     # len vybrané kapitoly (skúška)
# Kópie idú do typst/_epub_kap/ (rovnaká hĺbka ako kapitoly, aby relatívne
# cesty ../obrazky platili); import styl.typ sa v nich nahradí epub-styl.typ.
# PDF sa nemení.
import sys, os, glob, shutil

CASTI = [
    ('I', 'Tajomstvá starého sveta', range(1, 5)),
    ('II', 'Vek telegrafu a revolúcií', range(5, 9)),
    ('III', 'Vojna mozgov', range(9, 14)),
    ('IV', 'Studená vojna: ľudia a služby', range(14, 22)),
    ('V', 'Remeslo a technika', range(22, 31)),
    ('VI', 'Súčasnosť', range(31, 41)),
]

argy = sys.argv[1:]
kapitoly_len = [int(a[1:]) for a in argy if a.startswith('k')]
casti = [int(a) for a in argy if not a.startswith('k')]

dst = 'typst/_epub_kap'
if os.path.isdir(dst): shutil.rmtree(dst)
os.makedirs(dst)
for f in glob.glob('typst/kapitoly/*.typ'):
    t = open(f, encoding='utf-8').read()
    t = t.replace('#import "../styl.typ": *', '#import "/epub/epub-styl.typ": *')
    t = t.replace('#align(', '#epub-align(')
    open(os.path.join(dst, os.path.basename(f)), 'w', encoding='utf-8').write(t)

os.makedirs('epub/build', exist_ok=True)
r = ['#import "/epub/epub-styl.typ": *', '#show: epub-pravidla', '']

def kapitola(n):
    return [f'#_nonum.update(false)', f'#counter(heading).update({n - 1})',
            '#counter(figure.where(kind: image)).update(0)', '#counter(figure.where(kind: "mapa")).update(0)',
            '#counter(figure.where(kind: table)).update(0)', '#counter("vyskusajte-si").update(0)',
            f'#include "/typst/_epub_kap/ch{n:02d}.typ"', f'#riesenia-kapitoly({n})', '']

if kapitoly_len:
    for n in kapitoly_len: r += kapitola(n)
else:
    r += ['#include "/typst/_epub_kap/predhovor.typ"', '']
    for c in casti:
        rim, nazov, kap = CASTI[c - 1]
        r += [f'#html.elem("h1", attrs: (class: "cast"))[#html.elem("span", attrs: (class: "cast-cislo"))[Časť {rim}]#html.elem("span", attrs: (class: "cast-nazov"))[{nazov}]]', '']
        for n in kap: r += kapitola(n)
    if 6 in casti:
        r += ['#include "/typst/_epub_kap/epilog.typ"', '']

r += ['#_nonum.update(true)',
      '#html.elem("h1", attrs: (class: "slovnik"))[Slovník špióna]', '#slovnik-spiona', '',
      '#html.elem("h1", attrs: (class: "literatura"))[Literatúra]',
      '#show bibliography: it => { show "..)": ".)"; show "?.": "?"; it }',
      '#bibliography("/typst/literatura.bib", style: "/typst/iso690-numeric-kniha.csl", title: none, full: '
      + ('true' if casti == [1, 2, 3, 4, 5, 6] else 'false') + ')']
open('epub/build/kniha.typ', 'w', encoding='utf-8').write('\n'.join(r) + '\n')
print('ok', 'časti', casti, 'kapitoly', kapitoly_len)
