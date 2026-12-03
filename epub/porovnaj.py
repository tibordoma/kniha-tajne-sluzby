# Porovná čísla obrázkov, máp, tabuliek a úloh v EPUB (epub/build/OEBPS) s PDF.
#   python3 -I epub/porovnaj.py prisne-tajne-nahlad.pdf 21    # kapitoly 1 – 21
import sys, re, glob
import pypdf
pdf_subor, po = sys.argv[1], int(sys.argv[2])
r = pypdf.PdfReader(pdf_subor)
pdf, ul = set(), set()
for p in r.pages:
    t = p.extract_text().replace('\xa0', ' ')
    for m in re.finditer(r'^(Obrázok|Mapa|Tabuľka) (\d+)\.(\d+) ', t, re.M):
        if int(m.group(2)) <= po: pdf.add(f'{m.group(1)} {m.group(2)}.{m.group(3)}')
    ul.update(x for x in re.findall(r'Vyskúšajte si (\d+\.\d+)', t) if int(x.split('.')[0]) <= po)
ep, eu = set(), set()
for f in glob.glob('epub/build/OEBPS/kap*.xhtml'):
    h = open(f, encoding='utf-8').read()
    ep.update(re.findall(r'<strong>((?:Obrázok|Mapa|Tabuľka) \d+\.\d+)</strong>', h))
    eu.update(re.findall(r'Vyskúšajte si (\d+\.\d+)', h))
print('obrázky: PDF', len(pdf), 'EPUB', len(ep), '| len v PDF:', sorted(pdf - ep), '| len v EPUB:', sorted(ep - pdf))
print('úlohy:   PDF', len(ul), 'EPUB', len(eu), '| len v PDF:', sorted(ul - eu), '| len v EPUB:', sorted(eu - ul))
