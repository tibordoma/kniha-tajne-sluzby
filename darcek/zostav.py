# Zostaví vianočný e-mail zo šablóny a doplní odkazy a podpis.
#   python3 -I darcek/zostav.py ODKAZ_AZW3 ODKAZ_PDF "Podpis" [ODKAZ_OBRAZKA]
# Vytvorí:
#   darcek/email.html  -- obrázok vložený priamo (na náhľad v prehliadači)
#   darcek/darcek.html -- obrázok z webu (ODKAZ_OBRAZKA); toto sa posiela e-mailom,
#                         lebo Gmail obrázky vložené priamo v HTML nezobrazuje
import sys, base64
azw3 = sys.argv[1] if len(sys.argv) > 1 else '#'
pdf = sys.argv[2] if len(sys.argv) > 2 else '#'
podpis = sys.argv[3] if len(sys.argv) > 3 else 'Erik'
obr_web = sys.argv[4] if len(sys.argv) > 4 else 'obalka-email.jpg'
sablona = open('darcek/email-sablona.html', encoding='utf-8').read()
def zostav(obr):
    return (sablona.replace('{{OBRAZOK}}', obr).replace('{{ODKAZ_AZW3}}', azw3)
            .replace('{{ODKAZ_PDF}}', pdf).replace('{{PODPIS}}', podpis))
vlozeny = 'data:image/jpeg;base64,' + base64.b64encode(open('darcek/obalka-email.jpg', 'rb').read()).decode()
for subor, obr in (('darcek/email.html', vlozeny), ('darcek/darcek.html', obr_web)):
    t = zostav(obr)
    open(subor, 'w', encoding='utf-8').write(t)
    print(subor, round(len(t.encode('utf-8')) / 1000, 1), 'kB')
