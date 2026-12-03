# Zostaví EPUB 3 z HTML výstupu Typstu (epub/build/kniha.html).
#   python3 -I epub/priprav.py 9 26           # kópie kapitol a epub/build/kniha.typ
#   python3 -I epub/zostav.py [nazov.epub]     # preklad do HTML a zostavenie EPUB
# Čiernobiely štýl (epub/epub.css), riešenia úloh ako vyskakovacie poznámky,
# fotografie zmenšené na JPEG, mapy a schémy vykreslené Typstom do PNG.
import sys, os, re, io, base64, zipfile, uuid, datetime, shutil, html as htmlmod
import typst
from bs4 import BeautifulSoup, NavigableString
from PIL import Image
import lxml.html, lxml.etree

KOREN = os.getcwd()
BUILD = 'epub/build'
OUT = sys.argv[1] if len(sys.argv) > 1 else 'epub/prisne-tajne-skuska.epub'
OEBPS = os.path.join(BUILD, 'OEBPS')
MAX_SIRKA = 1100          # px, fotografie
MAX_VYSKA = 1500          # px, fotografie (výška obrazovky čítačky)
PNG_SIRKA = 1400          # px, mapy a schémy
NAZOV = 'Prísne tajné'
PODTITUL = 'Dejiny špionáže, jej remesla a vynálezov'
AUTOR = 'Erik Kučera'
POZNAMKA = sys.argv[2] if len(sys.argv) > 2 else ''

# ---- 1. Typst → HTML -------------------------------------------------
h, warn = typst.compile_with_warnings(os.path.join(BUILD, 'kniha.typ'), root='.', format='html',
                                      font_paths=['/root/.fonts'])
h = h.decode('utf-8')
soup = BeautifulSoup(h, 'html.parser')
body = soup.body

if os.path.isdir(OEBPS): shutil.rmtree(OEBPS)
os.makedirs(os.path.join(OEBPS, 'img'))

# ---- 2. Rozdelenie podľa <h1> -----------------------------------------
casti = []   # (subor, nadpis, [uzly])
for uzol in list(body.children):
    if getattr(uzol, 'name', None) == 'h1':
        trieda = uzol.get('class', [])
        if 'kapitola' in trieda:
            n = int(re.search(r'\d+', uzol.find(class_='kap-cislo').get_text()).group())
            casti.append((f'kap{n:02d}.xhtml', uzol, [uzol]))
        elif 'cast' in trieda:
            rim = uzol.find(class_='cast-cislo').get_text().split()[-1]
            casti.append((f'cast-{rim.lower()}.xhtml', uzol, [uzol]))
        elif 'nonum' in trieda:
            meno = 'epilog' if 'Epilóg' in uzol.get_text() else 'predhovor'
            casti.append((f'{meno}.xhtml', uzol, [uzol]))
        elif 'slovnik' in trieda:
            casti.append(('slovnik.xhtml', uzol, [uzol]))
        else:
            casti.append(('literatura.xhtml', uzol, [uzol]))
    elif casti:
        casti[-1][2].append(uzol)

# ---- 3. Obrázky -------------------------------------------------------
svg_na_vykreslenie = []   # (cesta_png, svg_text, sirka_pt)
obr_index = {}

def alt_z_popisu(fig):
    cap = fig.find('figcaption') if fig else None
    if not cap: return ''
    t = cap.get_text(' ', strip=True)
    t = re.sub(r'^(Obrázok|Mapa|Tabuľka)\s+\d+\.\d+\s*', '', t)
    t = re.sub(r'\s*(Foto|Podklad|Wikimedia|Dokument)[:\s].*$', '', t)
    if len(t) > 220:
        k = t.rfind('.', 0, 220)
        t = t[:k + 1] if k > 60 else t[:217] + '…'
    return t

def nove_meno(subor, pripona):
    zaklad = subor.replace('.xhtml', '')
    obr_index[zaklad] = obr_index.get(zaklad, 0) + 1
    return f'img/{zaklad}-{obr_index[zaklad]:02d}.{pripona}'

for subor, _, uzly in casti:
    for uzol in uzly:
        if not hasattr(uzol, 'find_all'): continue
        for img in uzol.find_all('img'):
            src = img.get('src', '')
            m = re.match(r'data:image/([a-z+]+);base64,(.*)', src, re.S)
            if not m: continue
            fmt, data = m.group(1), base64.b64decode(m.group(2))
            fig = img.find_parent('figure')
            if fmt.startswith('svg'):
                meno = nove_meno(subor, 'png')
                sirka = re.search(r'width="([\d.]+)', data.decode('utf-8', 'ignore'))
                svg_na_vykreslenie.append((meno, data.decode('utf-8'), None))
            else:
                im = Image.open(io.BytesIO(data))
                if im.mode in ('RGBA', 'LA', 'P'):
                    im = im.convert('RGBA'); pozadie = Image.new('RGB', im.size, 'white')
                    pozadie.paste(im, mask=im.split()[-1]); im = pozadie
                else:
                    im = im.convert('RGB')
                mierka = min(1.0, MAX_SIRKA / im.width, MAX_VYSKA / im.height)
                if mierka < 1.0:
                    im = im.resize((round(im.width * mierka), round(im.height * mierka)), Image.LANCZOS)
                meno = nove_meno(subor, 'jpg')
                im.save(os.path.join(OEBPS, meno), 'JPEG', quality=75, optimize=True, progressive=False)
            nove = soup.new_tag('img', src=meno, alt=alt_z_popisu(fig))
            img.replace_with(nove)
        for svg in uzol.find_all('svg'):
            if svg.find_parent('svg'): continue
            fig = svg.find_parent('figure')
            meno = nove_meno(subor, 'png')
            s = str(svg)
            if 'xmlns="http://www.w3.org/2000/svg"' not in s:
                s = s.replace('<svg', '<svg xmlns="http://www.w3.org/2000/svg"', 1)
            svg_na_vykreslenie.append((meno, s, None))
            svg.replace_with(soup.new_tag('img', src=meno, alt=alt_z_popisu(fig)))

# Vykreslenie SVG (mapy, schémy) Typstom do PNG, každé na vlastnú stranu.
if svg_na_vykreslenie:
    docasne = os.path.join(BUILD, 'svg'); os.makedirs(docasne, exist_ok=True)
    riadky = ['#set page(width: auto, height: auto, margin: 6pt, fill: white)']
    for i, (meno, s, _) in enumerate(svg_na_vykreslenie):
        cesta = os.path.join(docasne, f's{i:03d}.svg')
        open(cesta, 'w', encoding='utf-8').write(s)
        m = re.search(r'viewBox="[\d.\-]+ [\d.\-]+ ([\d.]+) ([\d.]+)"', s)
        w = float(m.group(1)) if m else 400
        if i: riadky.append('#pagebreak()')
        riadky.append(f'#image("svg/s{i:03d}.svg", width: {w:.1f}pt)')
    open(os.path.join(BUILD, 'svg.typ'), 'w').write('\n'.join(riadky) + '\n')
    strany = typst.compile(os.path.join(BUILD, 'svg.typ'), root='.', format='png', ppi=200,
                           font_paths=['/root/.fonts'])
    if not isinstance(strany, list): strany = [strany]
    for (meno, _, _), png in zip(svg_na_vykreslenie, strany):
        im = Image.open(io.BytesIO(png)).convert('RGB')
        # orezať prázdne okraje (rámec schémy býva väčší ako kresba)
        from PIL import ImageOps
        bbox = ImageOps.invert(im.convert('L')).point(lambda v: 255 if v > 8 else 0).getbbox()
        if bbox:
            okraj = 12
            im = im.crop((max(0, bbox[0] - okraj), max(0, bbox[1] - okraj),
                          min(im.width, bbox[2] + okraj), min(im.height, bbox[3] + okraj)))
        if im.width > PNG_SIRKA:
            im = im.resize((PNG_SIRKA, round(im.height * PNG_SIRKA / im.width)), Image.LANCZOS)
        # mapy a schémy majú málo farieb: paleta 256 farieb (bez rozptylu) zmenší súbor
        im = im.quantize(colors=256, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE)
        im.save(os.path.join(OEBPS, meno), 'PNG', optimize=True)

# ---- 4. Úpravy HTML -----------------------------------------------------
# Mená, ktoré sa v knihe nedelia (zoznam zo styl.typ), a šifrové reťazce veľkých písmen.
_styl = open('typst/styl.typ', encoding='utf-8').read()
_m = re.search(r'show regex\("\\\\b\(((?:Dahl|[^)])*)\)\\\\w\*"\)', _styl)
NEDELIT = re.compile(r'\b(?:' + _m.group(1) + r')\w*|\b[A-ZÁČĎÉÍĽŇÓŠŤÚÝŽ]{6,}\b') if _m else None
# Slovenské pravidlá zalomenia ako v PDF (predlozky-sk v styl.typ):
# jednopísmenová predložka/spojka, radová číslovka, „s. 251“, rozsah rokov.
NBSP, WJ = ' ', '⁠'
def nezlomit(s):
    s = re.sub(r'(?<!\w)([aiksvzouAIKSVZOU]) ', r'\1' + NBSP, s)
    s = re.sub(r'(\d+\.) (?=\S)', r'\1' + NBSP, s)
    s = re.sub(r'(?<!\w)([sS]\.) (\d)', r'\1' + NBSP + r'\2', s)
    s = re.sub(r'(\d)[  ]–[  ](\d)', r'\1' + NBSP + '–' + WJ + NBSP + r'\2', s)
    return s
NEZALAMOVAT = re.compile(r'CC[  ]BY(?:-NC)?(?:-ND)?(?:-SA)?[  ]\d\.\d|Pas-de-Calais|Redl-Zipfe|Wu-tai|Fu-čou|Curie-Skłodowsk\w*|Sun-c\b')

def nedelit(uzol):
    for t in list(uzol.find_all(string=True)):
        if t.parent.name in ('script', 'style'): continue
        s2 = nezlomit(str(t))
        if s2 != str(t):
            n = NavigableString(s2); t.replace_with(n); t = n
    for t in list(uzol.find_all(string=True)):
        s = str(t)
        zhody = list(NEZALAMOVAT.finditer(s))
        if not zhody: continue
        posl = 0
        for m in zhody:
            if m.start() > posl: t.insert_before(NavigableString(s[posl:m.start()]))
            sp = soup.new_tag('span', attrs={'class': 'nowrap'}); sp.string = m.group(0)
            t.insert_before(sp); posl = m.end()
        if posl < len(s): t.insert_before(NavigableString(s[posl:]))
        t.extract()
    if NEDELIT is None: return
    for t in list(uzol.find_all(string=True)):
        if t.parent.name in ('script', 'style', 'span') and 'nodel' in (t.parent.get('class') or []): continue
        s = str(t)
        if not NEDELIT.search(s): continue
        novy = []
        posl = 0
        for m in NEDELIT.finditer(s):
            novy.append(s[posl:m.start()])
            sp = soup.new_tag('span', attrs={'class': 'nodel'}); sp.string = m.group(0)
            novy.append(sp); posl = m.end()
        novy.append(s[posl:])
        for x in novy:
            if isinstance(x, str):
                if x: t.insert_before(NavigableString(x))
            else:
                t.insert_before(x)
        t.extract()

for subor, _, uzly in casti:
    for uzol in uzly:
        if not hasattr(uzol, 'find_all'): continue
        # Široké tabuľky s dlhým textom (3+ stĺpce) -> zoznam riadkov (úzka obrazovka čítačky)
        for tab in uzol.find_all('table'):
            riadky = tab.find_all('tr')
            if not riadky: continue
            hlav = [c.get_text(' ', strip=True) for c in riadky[0].find_all(['th', 'td'])]
            ma_hlavicku = bool(riadky[0].find('th'))
            telo = riadky[1:] if ma_hlavicku else riadky
            najdlhsia = max((len(c.get_text(' ', strip=True)) for r in telo for c in r.find_all(['td', 'th'])), default=0)
            if len(hlav) < 3 or najdlhsia <= 70: continue
            zoznam = soup.new_tag('div', attrs={'class': 'tab-zoznam'})
            for r in telo:
                bunky = r.find_all(['td', 'th'])
                blok = soup.new_tag('div', attrs={'class': 'tab-riadok'})
                for i, c in enumerate(bunky):
                    pp = soup.new_tag('p', attrs={'class': 'tab-prvy' if i == 0 else 'tab-bunka'})
                    if i == 0:
                        s = soup.new_tag('strong'); s.extend(list(c.contents)); pp.append(s)
                    else:
                        if ma_hlavicku and i < len(hlav):
                            h = soup.new_tag('span', attrs={'class': 'tab-hlav'}); h.string = hlav[i] + ': '; pp.append(h)
                        pp.extend(list(c.contents))
                    blok.append(pp)
                zoznam.append(blok)
            tab.replace_with(zoznam)
        # „10. septembra“ na začiatku poľa Typst chápe ako číslovaný zoznam
        for ol in uzol.find_all('ol'):
            lis = ol.find_all('li', recursive=False)
            if len(lis) == 1 and ol.parent and ol.parent.name in ('dd', 'td', 'p', 'div'):
                cislo = lis[0].get('value') or ol.get('start') or '1'
                lis[0].insert(0, NavigableString(f'{cislo}. '))
                lis[0].unwrap(); ol.unwrap()
        nedelit(uzol)
id_subor = {}
for subor, _, uzly in casti:
    for uzol in uzly:
        if hasattr(uzol, 'find_all'):
            if uzol.get('id'): id_subor[uzol['id']] = subor
            for e in uzol.find_all(id=True): id_subor[e['id']] = subor

for subor, _, uzly in casti:
    for uzol in uzly:
        if not hasattr(uzol, 'find_all'): continue
        for e in [uzol] + uzol.find_all(True):
            if e.has_attr('style'): del e['style']
            if e.name == 'img':
                for a in ('width', 'height'):
                    if e.has_attr(a): del e[a]
            if e.name == 'a' and e.get('href', '').startswith('#'):
                ciel = e['href'][1:]
                if ciel in id_subor and id_subor[ciel] != subor:
                    e['href'] = id_subor[ciel] + '#' + ciel
        # holý text v rámčeku alebo v riešení zabaliť do <p>
        for box in uzol.find_all(['div', 'aside']) + ([uzol] if uzol.name in ('div', 'aside') else []):
            deti = list(box.children)
            beh = []
            def zabal():
                if beh and any((isinstance(x, NavigableString) and x.strip()) or getattr(x, 'name', None) in ('em', 'strong', 'a', 'span', 'sup', 'sub') for x in beh):
                    p = soup.new_tag('p'); beh[0].insert_before(p)
                    for x in beh: p.append(x.extract())
                beh.clear()
            for x in deti:
                if isinstance(x, NavigableString) or getattr(x, 'name', None) in ('em', 'strong', 'a', 'span', 'sup', 'sub'):
                    beh.append(x)
                else:
                    zabal()
            zabal()

# ---- 5. XHTML súbory ----------------------------------------------------
def xhtml(nazov, telo_html, trieda=''):
    frag = lxml.html.fragment_fromstring(telo_html, create_parent='div')
    vnutro = ''.join(lxml.etree.tostring(d, method='xml', encoding='unicode') for d in frag)
    if frag.text and frag.text.strip(): vnutro = htmlmod.escape(frag.text) + vnutro
    vnutro = vnutro.replace(' epub_type=', ' epub:type=')
    return ('<?xml version="1.0" encoding="utf-8"?>\n<!DOCTYPE html>\n'
            '<html xmlns="http://www.w3.org/1999/xhtml" xmlns:epub="http://www.idpf.org/2007/ops" '
            'xml:lang="sk" lang="sk">\n<head>\n<meta charset="utf-8"/>\n'
            f'<title>{htmlmod.escape(nazov)}</title>\n<link rel="stylesheet" type="text/css" href="epub.css"/>\n'
            f'</head>\n<body{" class=" + chr(34) + trieda + chr(34) if trieda else ""}>\n{vnutro}\n</body>\n</html>\n')

def obsah_html(uzly):
    t = ''.join(str(u) for u in uzly)
    # lxml.html nepozná menný priestor epub: -- dočasne premenovať
    return t.replace('epub:type=', 'epub_type=')

spine, toc = [], []
for subor, h1, uzly in casti:
    if subor.startswith('kap'):
        titul = h1.find(class_='kap-cislo').get_text() + ': ' + h1.find(class_='kap-nazov').get_text()
        uroven = 1 if any(s.startswith('cast-') for s, _, _ in casti) else 0
    elif subor.startswith('cast-'):
        titul = h1.find(class_='cast-cislo').get_text() + ': ' + h1.find(class_='cast-nazov').get_text()
        uroven = 0
    else:
        titul = h1.get_text(); uroven = 0
    # kotvy pre podkapitoly v obsahu
    podkap = []
    for i, h2 in enumerate([u for u in uzly if getattr(u, 'name', None) == 'h2']):
        h2['id'] = f'{subor[:-6]}-s{i + 1}'
        podkap.append((h2['id'], h2.get_text()))
    h1['id'] = subor[:-6]
    open(os.path.join(OEBPS, subor), 'w', encoding='utf-8').write(xhtml(titul, obsah_html(uzly)))
    spine.append(subor); toc.append((subor, titul, podkap, uroven))

# Titulná strana a obálka
open(os.path.join(OEBPS, 'titul.xhtml'), 'w', encoding='utf-8').write(xhtml(NAZOV,
    f'<div class="titul"><p class="titul-nazov">{NAZOV}</p><p class="titul-podtitul">{nezlomit(PODTITUL)}</p>'
    f'<p class="titul-autor">{AUTOR}</p>'
    + ('' if POZNAMKA == '' else f'<p class="titul-poznamka">{POZNAMKA}</p>') + '</div>'))
obalka = os.path.join(BUILD, 'obalka.jpg')
_png = typst.compile('epub/obalka.typ', root='.', format='png', ppi=288, font_paths=['/root/.fonts'])
if isinstance(_png, list): _png = _png[0]
Image.open(io.BytesIO(_png)).convert('RGB').save(obalka, 'JPEG', quality=88)
ma_obalku = os.path.exists(obalka)
if ma_obalku:
    shutil.copy(obalka, os.path.join(OEBPS, 'img', 'obalka.jpg'))
    open(os.path.join(OEBPS, 'obalka.xhtml'), 'w', encoding='utf-8').write(xhtml('Obálka',
        f'<div class="obalka"><img src="img/obalka.jpg" alt="{NAZOV}: {PODTITUL}"/></div>', 'obalka'))
shutil.copy('epub/epub.css', os.path.join(OEBPS, 'epub.css'))

# Navigácia (EPUB 3) a NCX (staršie čítačky, Calibre)
def strom():
    # [(subor, titul, podkap, [deti])] -- kapitoly pod časťami
    vysl = []
    for subor, titul, podkap, uroven in toc:
        if uroven == 1 and vysl and vysl[-1][0].startswith('cast-'):
            vysl[-1][3].append((subor, titul, podkap, []))
        else:
            vysl.append((subor, titul, podkap, []))
    return vysl
def nav_li(subor, titul, podkap, deti):
    s = f'<li><a href="{subor}">{htmlmod.escape(titul)}</a>'
    vnut = ''.join(f'<li><a href="{subor}#{i}">{htmlmod.escape(t)}</a></li>' for i, t in podkap)
    vnut += ''.join(nav_li(*d) for d in deti)
    return s + (f'<ol>{vnut}</ol>' if vnut else '') + '</li>'
nav = ['<nav epub:type="toc" id="toc"><h1>Obsah</h1><ol>' + ''.join(nav_li(*u) for u in strom()) + '</ol></nav>']
nav.append('<nav epub:type="landmarks" hidden=""><ol>'
           + (f'<li><a epub:type="cover" href="obalka.xhtml">Obálka</a></li>' if ma_obalku else '')
                      + f'<li><a epub:type="bodymatter" href="{next(s for s in spine if s.startswith(("cast-", "kap")))}">Text</a></li>'
           + '<li><a epub:type="bibliography" href="literatura.xhtml">Literatúra</a></li></ol></nav>')
open(os.path.join(OEBPS, 'nav.xhtml'), 'w', encoding='utf-8').write(xhtml('Obsah', ''.join(nav).replace('epub:type=', 'epub_type=')))

ident = 'urn:uuid:' + str(uuid.uuid5(uuid.NAMESPACE_URL, 'prisne-tajne-epub'))
ncx = []
poc = 0
def ncx_bod(subor, titul, podkap, deti, kotva=''):
    global poc
    poc += 1
    s = f'<navPoint id="np{poc}" playOrder="{poc}"><navLabel><text>{htmlmod.escape(titul)}</text></navLabel><content src="{subor}{kotva}"/>'
    for i, t in podkap:
        s += ncx_bod(subor, t, [], [], '#' + i)
    for d in deti:
        s += ncx_bod(*d)
    return s + '</navPoint>'
for u in strom():
    ncx.append(ncx_bod(*u))
open(os.path.join(OEBPS, 'toc.ncx'), 'w', encoding='utf-8').write(
    '<?xml version="1.0" encoding="utf-8"?>\n<ncx xmlns="http://www.daisy.org/z3986/2005/ncx/" version="2005-1">'
    f'<head><meta name="dtb:uid" content="{ident}"/></head><docTitle><text>{NAZOV}</text></docTitle>'
    f'<navMap>{"".join(ncx)}</navMap></ncx>\n')

# ---- 6. OPF -------------------------------------------------------------
polozky, spine_xml = [], []
def mt(p):
    return {'xhtml': 'application/xhtml+xml', 'jpg': 'image/jpeg', 'png': 'image/png', 'css': 'text/css',
            'ncx': 'application/x-dtbncx+xml'}[p.rsplit('.', 1)[1]]
poradie = (['obalka.xhtml'] if ma_obalku else []) + ['titul.xhtml', 'nav.xhtml'] + spine
for i, f in enumerate(poradie):
    vl = ' properties="nav"' if f == 'nav.xhtml' else ''
    polozky.append(f'<item id="x{i}" href="{f}" media-type="application/xhtml+xml"{vl}/>')
    spine_xml.append(f'<itemref idref="x{i}"/>')
for i, f in enumerate(sorted(os.listdir(os.path.join(OEBPS, 'img')))):
    vl = ' properties="cover-image"' if f == 'obalka.jpg' else ''
    polozky.append(f'<item id="{"cover" if f == "obalka.jpg" else "i%d" % i}" href="img/{f}" media-type="{mt(f)}"{vl}/>')
polozky.append('<item id="css" href="epub.css" media-type="text/css"/>')
polozky.append('<item id="ncx" href="toc.ncx" media-type="application/x-dtbncx+xml"/>')
teraz = datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ')
opf = f'''<?xml version="1.0" encoding="utf-8"?>
<package xmlns="http://www.idpf.org/2007/opf" version="3.0" unique-identifier="bookid" xml:lang="sk">
<metadata xmlns:dc="http://purl.org/dc/elements/1.1/">
<dc:identifier id="bookid">{ident}</dc:identifier>
<dc:title>{NAZOV}</dc:title>
<dc:creator>{AUTOR}</dc:creator>
<dc:language>sk</dc:language>
<dc:description>{PODTITUL}</dc:description>
<meta property="dcterms:modified">{teraz}</meta>
<meta property="schema:accessMode">textual</meta>
<meta property="schema:accessMode">visual</meta>
<meta property="schema:accessModeSufficient">textual</meta>
<meta property="schema:accessibilityFeature">alternativeText</meta>
<meta property="schema:accessibilityFeature">tableOfContents</meta>
<meta property="schema:accessibilityHazard">none</meta>
<meta property="schema:accessibilitySummary">Obrázky, mapy a schémy majú alternatívny text podľa popisu.</meta>
{'<meta name="cover" content="cover"/>' if ma_obalku else ''}
</metadata>
<manifest>
{chr(10).join(polozky)}
</manifest>
<spine toc="ncx">
{chr(10).join(spine_xml)}
</spine>
</package>
'''
open(os.path.join(OEBPS, 'content.opf'), 'w', encoding='utf-8').write(opf)

# ---- 7. Balík -------------------------------------------------------------
with zipfile.ZipFile(OUT, 'w') as z:
    z.writestr(zipfile.ZipInfo('mimetype'), 'application/epub+zip', compress_type=zipfile.ZIP_STORED)
    z.writestr('META-INF/container.xml', '<?xml version="1.0" encoding="utf-8"?>\n<container version="1.0" '
               'xmlns="urn:oasis:names:tc:opendocument:xmlns:container"><rootfiles><rootfile '
               'full-path="OEBPS/content.opf" media-type="application/oebps-package+xml"/></rootfiles></container>\n',
               compress_type=zipfile.ZIP_DEFLATED)
    for koren, _, subory in os.walk(OEBPS):
        for f in sorted(subory):
            cesta = os.path.join(koren, f)
            z.write(cesta, os.path.relpath(cesta, BUILD), compress_type=zipfile.ZIP_DEFLATED)
print('EPUB:', OUT, round(os.path.getsize(OUT) / 1e6, 1), 'MB;',
      len(os.listdir(os.path.join(OEBPS, 'img'))), 'obrázkov;', len(svg_na_vykreslenie), 'vykreslených SVG')
