# Pripraví kópie kapitol pre EPUB: typst/_epub_kap/ (rovnaká hĺbka ako kapitoly,
# aby relatívne cesty k obrázkom ../obrazky platili). Import styl.typ sa nahradí
# epub-styl.typ. Vytvorí epub/build/kniha.typ so zvolenými kapitolami.
# python3 -I epub/priprav.py 9 26
import sys, os, re, glob, shutil
kap = [int(x) for x in sys.argv[1:]]
dst = 'typst/_epub_kap'
if os.path.isdir(dst): shutil.rmtree(dst)
os.makedirs(dst)
for f in glob.glob('typst/kapitoly/*.typ'):
    t = open(f, encoding='utf-8').read()
    t = t.replace('#import "../styl.typ": *', '#import "/epub/epub-styl.typ": *')
    open(os.path.join(dst, os.path.basename(f)), 'w', encoding='utf-8').write(t)
os.makedirs('epub/build', exist_ok=True)
riadky = ['#import "/epub/epub-styl.typ": *', '#show: epub-pravidla', '']
for n in kap:
    riadky += [f'#counter(heading).update({n - 1})', f'#counter(figure.where(kind: image)).update(0)',
               f'#counter(figure.where(kind: "mapa")).update(0)', f'#counter(figure.where(kind: table)).update(0)',
               f'#include "/typst/_epub_kap/ch{n:02d}.typ"', f'#riesenia-kapitoly({n})', '']
riadky += ['#html.elem("h1", attrs: (class: "literatura"))[Literatúra]',
           '#bibliography("/typst/literatura.bib", style: "/typst/iso690-numeric-kniha.csl", title: none, full: false)']
open('epub/build/kniha.typ', 'w', encoding='utf-8').write('\n'.join(riadky) + '\n')
print('ok', kap)
