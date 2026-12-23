# Zostaví vianočný e-mail z šablóny: obrázok vloží priamo do súboru (base64),
# doplní odkazy a podpis.
#   python3 -I darcek/zostav.py ODKAZ_AZW3 ODKAZ_PDF "Podpis"
# Bez argumentov ostanú v tlačidlách zástupné odkazy (#).
import sys, base64
azw3 = sys.argv[1] if len(sys.argv) > 1 else '#'
pdf = sys.argv[2] if len(sys.argv) > 2 else '#'
podpis = sys.argv[3] if len(sys.argv) > 3 else 'Erik'
t = open('darcek/email-sablona.html', encoding='utf-8').read()
obr = 'data:image/jpeg;base64,' + base64.b64encode(open('darcek/obalka-email.jpg', 'rb').read()).decode()
t = (t.replace('{{OBRAZOK}}', obr).replace('{{ODKAZ_AZW3}}', azw3)
      .replace('{{ODKAZ_PDF}}', pdf).replace('{{PODPIS}}', podpis))
open('darcek/email.html', 'w', encoding='utf-8').write(t)
print('darcek/email.html', len(t) // 1000, 'kB')
