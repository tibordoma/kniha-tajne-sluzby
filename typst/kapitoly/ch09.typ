#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *
#import "ch09-schemy.typ": schema-enigma

= Enigma: Poliaci, Bletchley Park a Turing

#casova-os("svetové vojny")

#uvodna-scena[
  V utorok 25. júla 1939 ráno prišli do lesa Kabaty pri obci Pyry južne od Varšavy dvaja Francúzi a traja Briti. Medzi stromami tu stáli budovy, ktoré si poľská šifrovacia kancelária dala postaviť pred dvoma rokmi, aby mala kde pracovať v tajnosti. Jedným z Britov bol Alastair Denniston, šéf britskej vládnej lúštiteľskej služby, druhým Dilly Knox, výstredný klasický filológ, ktorý už za prvej svetovej vojny lúštil nemecké správy v Miestnosti 40 a ktorý sa teraz roky márne trápil s nemeckým šifrovacím strojom Enigma. Poľskí hostitelia ich zaviedli dovnútra a ukázali im kópie vojenskej Enigmy, akú nikto z nich nikdy nemal v rukách, a vedľa nich skrine s otočnými valcami, ktoré Poliaci nazývali bombami. Knox sa najprv nespýtal, ako to dokázali. Spýtal sa na jedinú vec, ktorá ho celé roky zastavovala: ako sú zapojené písmená vo vstupnom valci. Odpoveď znela, že podľa abecedy. A, B, C, D, jedno za druhým. Do vojny zostávalo päť týždňov.
]

#figure(
  placement: auto,
  image("../obrazky/ch09/09-10-pyry-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: poľskí dôstojníci v júli 1939 v Pyroch odkrývajú pred britskými a francúzskymi hosťami kópie Enigmy a lúštiace stroje. Ilustrácia vytvorená umelou inteligenciou],
) <fig:pyry-ai>

Knox bol podľa Rejewského spomienok zdrvený. Britskí a francúzski odborníci predpokladali, že Nemci zapojili písmená na vstupe v nejakom premyslenom, tajnom poradí, napríklad podľa klávesnice, a márne hľadali, v akom. Mladý poľský matematik, ktorý stroj prelomil už pred siedmimi rokmi, zato uhádol, že ich nezapojili nijako zvláštne. Najväčšia prekážka sa ukázala byť obyčajnou abecedou. O týždeň neskôr poslal Knox do Varšavy ďakovný list, a napísal ho po poľsky. Ďakoval v ňom „za spoluprácu a trpezlivosť“ a priložil šál s obrázkom dostihov v Derby, akoby priznával, že preteky, ktoré chcel vyhrať, vyhral niekto iný.

V tejto kapitole sa pozrieme na stroj, ktorému Nemci verili tak, ako kedysi Mária Stuartovna verila svojej šifre, a na ľudí, ktorí ho prelomili. Začneme pri jeho vynálezcovi a pri balíku, ktorý v jednu sobotu uviazol na varšavskej colnici. Potom budeme sledovať troch mladých matematikov z Poznane, ktorí stroj prelomili ceruzkou a papierom, a nemeckého úradníka, ktorý im k tomu nechtiac pomohol, keď predal tajomstvá Francúzom. Z Varšavy pôjdeme s poľskými lúštiteľmi cez Rumunsko do Francúzska (mapa~@map:utek), do zámočka Bletchley Park, kde z ich objavu vyrástla továreň na lúštenie, a na paluby nemeckých ponoriek v Atlantiku. A skončíme pri tajomstve, ktoré vydržalo tridsať rokov po vojne a ktoré niektorým z jeho tvorcov prinieslo viac bolesti ako slávy.

#mapa(
  image("../obrazky/ch09/09-09-mapa-utek.svg", width: 100%),
  [Miesta príbehu Enigmy a cesta poľských lúštiteľov v rokoch 1939 – 1943: z Varšavy cez Rumunsko do Francúzska a napokon cez Pyreneje, Španielsko a Gibraltár do Británie. Podklad: Natural Earth, voľné dielo],
  placement: auto,
) <map:utek>

#minitoc

== Stroj na tajomstvá

Vo februári 1918, keď sa na západnom fronte ešte bojovalo, podal inžinier Arthur Scherbius z Frankfurtu nad Mohanom patentovú prihlášku na šifrovací stroj s otočnými kotúčmi. Prvá svetová vojna ukázala, že rádio je pre armádu nepostrádateľné a že každý, kto má anténu, počúva s ňou. Kódové knihy sa dali ukoristiť, ako sa to stalo na krížniku Magdeburg, a lúštitelia z nich potom roky čítali. Scherbius ponúkal niečo iné: stroj, ktorý každé písmeno zašifruje inak a ktorého tajomstvo nespočíva v knihe, ale v nastavení, ktoré sa dá zmeniť každý deň. Najprv ho predával bankám a firmám pod menom Enigma, grécky „hádanka“. Nemecké námorníctvo ho prevzalo v roku 1926 a armáda v roku 1928 a o dva roky neskôr k nemu pribudla prepojovacia doska, o ktorej bude ešte reč (obrázok~@fig:enigma).

#figure(
  placement: auto,
  image("../obrazky/ch09/09-01-enigma.jpg", width: 62%),
  caption: [Trojrotorová Enigma: vpredu prepojovacia doska s káblami, nad klávesnicou rad žiaroviek s písmenami a pod vekom tri rotory. Múzeum vedy a techniky v Miláne. Foto: Alessandro Nassiri, CC~BY-SA~4.0],
) <fig:enigma>

Poliaci o stroji vedeli skôr, ako si ho nemecká armáda zaviedla. Podľa rozprávania, ktoré sa v poľskej literatúre opakuje dodnes, prišiel koncom roka 1927 alebo začiatkom roka 1928 na varšavskú colnicu z Nemecka balík, ktorý mal podľa sprievodných papierov obsahovať rádiové zariadenie. Zástupca nemeckej firmy potom naliehavo žiadal, aby ho vrátili ešte pred preclením, lebo ho vraj poslali omylom. Práve tá naliehavosť colníkov zarazila a tí upozornili poľský generálny štáb. Bola sobota popoludní a odborníci šifrovacej kancelárie mali na balík celý víkend. Opatrne ho otvorili, našli v ňom šifrovací stroj, dôkladne si ho prezreli a vrátili do debny tak, aby nikto nič nespozoroval. Bola to obchodná Enigma, ešte bez prepojovacej dosky. Poliaci si potom jeden taký stroj kúpili celkom legálne.

#ako-to-funguje[
  Enigma vyzerá ako písací stroj v drevenej skrinke, no nič nepíše. Keď šifrant stlačí kláves, rozsvieti sa jedna z dvadsiatich šiestich žiaroviek a šifrant si zapíše jej písmeno. Prúd z batérie prejde najprv prepojovacou doskou, kde krátke káble navzájom vymenia vybrané dvojice písmen, potom pevným vstupným valcom, ktorý písmená len privedie ku kontaktom rotorov, a napokon tromi rotormi, kotúčmi s dvadsiatimi šiestimi kontaktmi na každej strane, ktoré sú vo vnútri pokrížené tak, že každý z nich písmená poprehadzuje podľa svojho zapojenia. Za posledným rotorom stojí reflektor, ktorý prúd otočí a pošle ho späť cez rotory a dosku inou cestou k žiarovke (obrázok~@fig:schema-enigma). Keby to bolo všetko, bola by Enigma len zložitou zámennou šifrou. Pri každom stlačení klávesu sa však pravý rotor pootočí o jedno písmeno a raz za otáčku posunie aj stredný a ten zasa ľavý, takže to isté písmeno sa zakaždým zašifruje inak, ako pri Vigenèrovej šifre zo štvrtej kapitoly, len s kľúčom dlhým takmer sedemnásťtisíc písmen. Nastavenie, ktoré sa menilo denne, tvorili poradie rotorov, ich počiatočná poloha a prepojenia na doske. Za vojny mal nemecký šifrant na výber tri rotory z piatich a na doske desať káblov. To dáva vyše sto päťdesiat triliónov možností, čo je číslo, ktoré má dvadsaťjeden číslic. Reflektor mal jednu príjemnú vlastnosť: ak stroj s tým istým nastavením zmenil A na E, zmenil aj E na A, takže ten istý prístroj šifroval aj dešifroval. A jednu nepríjemnú, ktorú si Nemci nevšímali: nijaké písmeno sa nikdy nemohlo zašifrovať samo na seba.
]

#figure(
  context scale(118%, reflow: true, schema-enigma(states.colors.get().primary)),
  caption: [Cesta prúdu Enigmou pri jednom stlačení klávesu. Písmená zodpovedajú skutočnému stroju (rotory I, II a III v polohe AAA, reflektor B, prepojené dvojice A – F a Q – Z). Rotory sa volajú podľa polohy v stroji, prúd vchádza najprv do pravého. Zjednodušené, vstupný valec nie je zakreslený. Vlastná schéma],
) <fig:schema-enigma>

#karta-pristroja(
  [Enigma I (armádna)],
  krajina: [Nemecko],
  autor: [Arthur Scherbius (patent 1918); vojenskú verziu vyrábala firma Chiffriermaschinen AG],
  pouzivany: [námorníctvo od roku 1926, armáda od roku 1928, letectvo a ďalšie zložky až do roku 1945],
  rozmery: [drevená skrinka asi 34 × 28 × 15~cm, okolo 12~kg],
  napajanie: [batéria 4,5~V],
  dosah: [stroj nevysiela; zašifrovaný text sa posielal rádiom v Morseovej abecede],
  odhalenie: [zapojenie rotorov zrekonštruoval Marian Rejewski koncom roka 1932],
)

#do-slovnika("rotor")[otočný kotúč šifrovacieho stroja s pokríženým vnútorným zapojením; každý rotor písmená poprehadzuje podľa svojho zapojenia a po každom stlačení klávesu sa pootočí, takže sa mení aj zámena.]

Nemci boli presvedčení, že stroj s takým množstvom možností prelomiť nemožno. Ani keby nepriateľ jeden ukoristil, nevedel by, ako je stroj v ten deň nastavený, a vyskúšať všetky nastavenia by mu trvalo dlhšie, ako trvá vesmír. Ten výpočet bol správny. Chyba bola v predpoklade, že lúštiteľ bude skúšať naslepo.

== Traja matematici z Poznane

V Poznani sa v januári 1929, v miestnosti vojenského objektu neďaleko univerzity, začal tajný kurz kryptológie. Poľská šifrovacia kancelária, Biuro Szyfrów, si s pomocou profesora Zdzisława Krygowského vybrala študentov matematiky, ktorí ovládali nemčinu. Poznaň patrila do konca prvej svetovej vojny Prusku a nemčina tam nebola cudzou rečou. Myšlienka bola na svoj čas odvážna. Šifry dovtedy lúštili najmä jazykovedci, ľudia so zmyslom pre slová ako Knox alebo de Grey. Poliaci usúdili, že na stroj treba matematikov.

Z kurzu vzišli traja mladí muži, ktorí potom pracovali spolu celé desaťročie. Marian Rejewski mal dvadsaťtri rokov a pochádzal z Bydgoszczi, Jerzy Różycki bol o štyri roky mladší a Henryk Zygalski pochádzal priamo z Poznane. Rejewski chvíľu študoval poistnú matematiku v Göttingene, potom sa vrátil ako asistent na univerzitu a popri tom pracoval niekoľko hodín týždenne pre šifrovaciu kanceláriu v podzemnej miestnosti pri matematickom ústave, ktorej sa so smiechom hovorilo čierna komora. Všetci traja nastúpili 1. septembra 1932 ako civilní zamestnanci do generálneho štábu vo Varšave, do sídla v Saskom paláci (obrázok~@fig:rejewski-ai). Koncom októbra dostal Rejewski za úlohu vojenskú Enigmu.

#figure(
  placement: auto,
  image("../obrazky/ch09/09-11-rejewski-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Marian Rejewski v zime 1932 nad stĺpcami písmen v kancelárii generálneho štábu vo Varšave. Ilustrácia vytvorená umelou inteligenciou],
) <fig:rejewski-ai>

Mal obchodnú Enigmu a zachytené vojenské správy, ale nepoznal zapojenie vojenských rotorov ani nastavenie prepojovacej dosky. Všimol si však jeden zvyk nemeckých šifrantov. Každá správa sa začínala tromi písmenami, počiatočnou polohou rotorov, ktorú si šifrant vybral sám. Aby sa pri prenose nič nepokazilo, zašifroval ich podľa denného nastavenia dvakrát za sebou. Prvých šesť písmen každej správy teda skrývalo to isté trojpísmenové slovo zašifrované dvakrát, a to pri všetkých správach toho dňa rovnakým nastavením. Prvé a štvrté písmeno tak spolu súviseli, rovnako druhé a piate a tretie a šieste. Z desiatok správ z jedného dňa sa dali tieto súvislosti poskladať do reťazcov a Rejewski ich opísal rovnicami z teórie permutácií, odboru matematiky, ktorý sa zaoberá tým, ako sa dajú prehádzať prvky množiny. Neznámych však bolo priveľa, najmä preto, že nepoznal nastavenie prepojovacej dosky, a sústava sa nedala vyriešiť. Chýbajúce údaje mu v decembri 1932 priniesli Francúzi.

Francúzska rozviedka mala od jesene 1931 v Berlíne zdroj, akého sa iným službám nedostalo. Hans-Thilo Schmidt bol bývalý dôstojník, ktorého z armády vyradila otrava plynom z prvej svetovej vojny. Jeho brat Rudolf to v armáde dotiahol ďaleko a vybavil mu miesto v šifrovacom úrade ministerstva obrany, kde mal prístup k tajným predpisom o Enigme. Schmidt potreboval peniaze. Začiatkom roka 1931 sa preto ponúkol francúzskej rozviedke. V novembri 1931 ho v hoteli Grand Hôtel v belgickom meste Verviers neďaleko nemeckých hraníc stretol francúzsky agent s krycím menom „Rex“ a Schmidt mu tam odovzdal návod na obsluhu Enigmy a návod na nastavovanie kľúčov (obrázok~@fig:verviers-ai). Neskôr pridal aj zoznamy denných nastavení na september a október 1932. Kapitán Gustave Bertrand, ktorý viedol francúzsku šifrovaciu rozviedku, dal dokumenty preskúmať vlastným lúštiteľom a ukázal ich aj Britom. Nikto z nich si s nimi nevedel rady. V decembri 1932 ich preto odovzdal Poliakom.

#figure(
  placement: auto,
  image("../obrazky/ch09/09-12-verviers-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Hans-Thilo Schmidt odovzdáva v novembri 1931 v hotelovej izbe vo Verviers francúzskemu agentovi dokumenty o Enigme a ďalší muž ich fotografuje. Ilustrácia vytvorená umelou inteligenciou],
) <fig:verviers-ai>

#karta-agenta(
  [Hans-Thilo Schmidt],
  krycie-meno: [„Asché“, Source D (vo francúzskych spisoch)],
  zil: [1888 – 1943],
  sluzba: [úradník šifrovacieho úradu nemeckého ministerstva obrany],
  pracoval-pre: [francúzsku rozviedku, od roku 1931],
  motiv: [peniaze],
  ako-ho-odhalili: [jeho francúzskeho riadiaceho dôstojníka „Rexa“ zatklo v roku 1943 gestapo a ten Schmidta prezradil],
  koniec: [zatknutý 1. apríla 1943 v Berlíne, v septembri 1943 zomrel vo väzení, podľa všetkého si vzal život],
)

So Schmidtovými zoznamami nastavení sa Rejewskému podarilo vyriešiť rovnice a zrekonštruovať zapojenie všetkých troch rotorov aj reflektora. Stroj, ktorý nikdy nevidel, si postavil na papieri. Poslednú prekážku, vstupný valec, prekonal odhadom, že písmená sú v ňom zapojené jednoducho podľa abecedy, na čom sa o sedem rokov nato zastavil Knox. Rejewski po rokoch zdôrazňoval, že bez francúzskych dokumentov by to trvalo oveľa dlhšie a možno by to bez nich nedokázal vôbec. Francúzi a Briti však tie isté dokumenty mali tiež, a nepomohli im. Rejewski sa na ne pozeral ako matematik.

Poliaci si potom dali vo varšavskej firme AVA vyrobiť kópie vojenskej Enigmy a začali nemecké správy čítať. Rejewski s kolegami vymýšľali čoraz dômyselnejšie pomôcky, ktoré im ušetrili prácu. Cyklometer, prístroj z dvoch prepojených súprav rotorov, im pomohol zostaviť katalóg, v ktorom ku každému z vyše stotisíc možných nastavení rotorov našli charakteristický vzor, „odtlačok prsta“, aký zanechával v prvých šiestich písmenách správ. S katalógom Poliaci v januári 1938 pri dvojtýždňovej skúške rozlúštili asi tri štvrtiny nemeckých správ. Keď v septembri 1938 Nemci zmenili postup, katalóg prestal stačiť. Rejewski preto navrhol bombu, elektrický stroj zložený zo šiestich prepojených Enigiem, ktorý mechanicky preskúšal všetky polohy rotorov. Meno vraj dostala podľa tlmeného hrmotu, ktorý pri chode vydávala. Zygalski zasa vymyslel sadu perforovaných kartónových listov, ktoré sa kládli na seba nad svetelný stôl. Kde presvitlo svetlo cez všetky vrstvy, tam bolo hľadané nastavenie (obrázok~@fig:zygalski).

#figure(
  placement: auto,
  image("../obrazky/ch09/09-03-zygalskeho-listy.jpg", width: 70%),
  caption: [Ukážka Zygalského perforovaných listov na výstave v Bletchley Parku. Listy sa kládli na seba nad svetelný stôl a hľadalo sa miesto, kde svetlo prejde všetkými vrstvami. Foto: Toby Oxborrow, CC~BY-SA~2.0],
) <fig:zygalski>


V polovici decembra 1938 však Nemci pridali k trom rotorom dva nové a šifrant odvtedy vyberal tri z piatich. Možností pribudlo desaťkrát viac. Na rovnakú prácu by Poliaci potrebovali šesťdesiat bômb namiesto šiestich a desaťkrát viac Zygalského listov, a to bolo viac, ako celá šifrovacia kancelária dokázala zaplatiť. Zapojenie nových rotorov síce zistili, no čítali čoraz menej. Na jar 1939 bolo jasné, že vojna príde a že ju Poľsko samo nezvládne. Generálny štáb sa preto rozhodol odovzdať tajomstvo spojencom. Tak sa začalo júlové stretnutie v lese pri Pyroch, ktorým sme túto kapitolu otvorili.

== Útek s tajomstvom

Hostia z Pyr dostali od Poliakov všetko, čo mali: zapojenie rotorov, opis bômb a listov a prísľub kópií Enigmy. V auguste 1939 putovali dve kópie do Paríža a Bertrand jednu z nich osobne priviezol do Londýna. Na nástupišti stanice Victoria ju odovzdal Stewartovi Menziesovi, zástupcovi šéfa britskej tajnej služby, ktorej sa hovorí aj MI6 (šéfom sa Menzies stal až v novembri 1939). Gordon Welchman, ktorý za vojny v Bletchley Parku viedol lúštenie správ nemeckej armády a letectva, o tom po vojne napísal:

#z-pramena[Gordon Welchman o poľskom príspevku, vlastný preklad][
  Ultra [spravodajstvo z lúštenia Enigmy] by sa v našom oddelení nikdy nepohla z miesta, keby sme sa od Poliakov v poslednej chvíli nedozvedeli podrobnosti o nemeckej vojenskej verzii obchodného stroja Enigma aj o postupoch, ktoré sa pri nej používali.
]

Nemci prekročili poľské hranice 1. septembra 1939 a o štyri dni neskôr dostala šifrovacia kancelária rozkaz zničiť časť spisov a evakuovať sa. Špeciálny vlak ju viezol na východ a potom na juh, a keď 17. septembra prekračovala hranicu Rumunska, zostal jej z celého vybavenia jediný preplnený nákladný automobil a všetko citlivé bolo zničené. Rumunský dôstojník na hranici auto zabavil a oddelil vojakov od civilistov. Traja matematici využili zmätok a jeho pokyny nedodržali. Báli sa, že ich v internačnom tábore spozná rumunská polícia, v ktorej mali nemecké služby donášačov. Došli na najbližšiu železničnú stanicu, zamenili peniaze, kúpili si lístky a nastúpili do prvého vlaku na juh. Po vyše dvanástich hodinách boli v Bukurešti. Na britskom veľvyslanectve im povedali, aby prišli o pár dní. Na francúzskom sa predstavili ako „priatelia Boleka“, čo bolo krycie meno, ktoré Bertrandovi dali Poliaci, a francúzsky plukovník po telefonáte do Paríža zariadil, aby ich odviezli do Francúzska.

K práci sa vrátili 20. októbra 1939 v zámku Vignolles v Gretz-Armainvilliers, štyridsať kilometrov od Paríža, v stredisku s krycím názvom PC Bruno. Lúštili tam spolu s Francúzmi a s Bletchley Parkom, s ktorým ich spájala telegrafná linka zabezpečená Enigmou. Nemecké šifry tak čítali Nemcom ich vlastným strojom. V januári 1940 ich prišiel na niekoľko dní navštíviť britský matematik Alan Turing a priniesol im celú sadu Zygalského listov, ktoré podľa poľských podkladov vyrobili v Anglicku. Poliaci tam 17. januára 1940 ako prví rozlúštili správu z vojnovej Enigmy. Do pádu Francúzska v júni 1940 pochádzalo zo strediska Bruno sedemnásť percent všetkých kľúčov, ktoré spojenci našli.

Po porážke Francúzska pracovali ďalej v neobsadenej južnej časti krajiny, v zámku Fouzes pri meste Uzès, v stredisku s krycím názvom Cadix. Rejewski mal doklady na meno Pierre Ranaud, profesor lýcea z Nantes (obrázok~@fig:cadix). Enigmu tam podľa všetkého už nelúštili, venovali sa iným nemeckým šifrám. Jerzy Różycki sa 9. januára 1942 vracal do Cadixu zo služobnej cesty do Alžírska. Osobná loď Lamoricière, na ktorej plával, sa za nejasných okolností potopila pri Baleárskych ostrovoch. Mal tridsaťdva rokov.

#figure(
  placement: auto,
  image("../obrazky/ch09/09-02-cadix-bridz.jpg", width: 85%),
  caption: [Poľskí lúštitelia pri bridži v stredisku Cadix na juhu Francúzska okolo roku 1941: vľavo Jerzy Różycki, v strede dole Henryk Zygalski, vpravo Marian Rejewski. Zo zbierky Marie a Gerarda Bryschakovcov, voľné dielo (CC0)],
) <fig:cadix>

Keď v novembri 1942 Nemci obsadili aj juh Francúzska, zostávala jediná cesta. Rejewski a Zygalski putovali cez Cannes, Marseille, Toulouse a Perpignan až k pyrenejským horám a 29. januára 1943 sa so sprievodcom vydali v noci cez hory do Španielska. Neďaleko hranice vytiahol sprievodca pištoľ a vzal im posledné peniaze. Na španielskej strane ich zatkli a vyše troch mesiacov strávili vo väzniciach v Seu d'Urgell a v Lleide, kde Rejewski dostal reumatizmus, ktorý sa ho už nepustil. Na zásah Poľského červeného kríža ich v máji prepustili a cez Madrid, Portugalsko a Gibraltár sa 3. augusta 1943 dostali lietadlom do Londýna. Vstúpili do poľskej armády ako vojaci a v poľskom stredisku v Boxmoore lúštili ručné šifry SS. Do Bletchley Parku ich nepustili. Britom sa zdalo príliš riskantné prizvať ľudí, ktorí prešli okupovaným Francúzskom. Britský kryptológ Alan Stripp to po vojne nazval zapriahaním dostihových koní do voza. Muži, ktorí položili základy spojeneckého lúštenia Enigmy, sa o jeho ďalšom osude nedozvedeli takmer nič.

Nikto z nich ani z ďalších ľudí zo strediska Bruno, ktorých Nemci zajali, neprezradil, že sa Enigma číta aj za vojny. Nemci mali podozrenia a viackrát ich preverovali, no vždy uverili, že ich stroj je bezpečný.

== Bletchley Park

V máji 1938 kúpil šéf britskej tajnej služby admirál Hugh Sinclair za šesťtisíc libier, a to z vlastných peňazí, pretože vláda na to nemala rozpočet, viktoriánsky zámoček so záhradou v mestečku Bletchley severozápadne od Londýna (obrázok~@fig:bletchley). Vybral ho preto, že ležal pri železničnej trati medzi Oxfordom a Cambridgeom, odkiaľ mali prísť noví lúštitelia, a pri hlavnej trati do Londýna. Pri prehliadke sa jeho ľudia vydávali za poľovnícku spoločnosť „kapitána Ridleyho“. V polovici augusta 1939 sa sem z Londýna presťahovala vládna lúštiteľská služba, ktorú od dvadsiatych rokov viedol Alastair Denniston, a čoskoro ju začali dopĺňať mladí matematici, šachisti a jazykovedci. Deň po tom, ako Británia vyhlásila Nemecku vojnu, 4. septembra 1939, prišiel aj dvadsaťsedemročný Alan Turing.

#figure(
  placement: auto,
  image("../obrazky/ch09/09-04-bletchley.jpg", width: 85%),
  caption: [Zámoček v Bletchley Parku, za vojny sídlo britskej lúštiteľskej služby. Lúštitelia pracovali väčšinou v drevených barakoch v jeho záhrade. Foto: DeFacto, CC~BY-SA~4.0],
) <fig:bletchley>

#osobnost("Alan Turing (1912 – 1954)")[
  Turing bol v roku 1939 mladý matematik z Cambridgea, ktorý už mal za sebou prácu, akú matematika nezabúda. V roku 1936 v nej opísal pomyselný stroj, ktorý podľa jednoduchých pravidiel číta a zapisuje znaky na nekonečnú pásku, a ukázal, čo sa dá a čo sa nedá vypočítať. Dnes sa jeho stroj pokladá za teoretický základ každého počítača. V Bletchley Parku si vybral nemeckú námornú Enigmu, podľa vlastných slov preto, že na nej nikto nepracoval a mohol ju mať pre seba. Viedol barak 8, ktorý ju lúštil, hoci ho viac než riadenie zaujímali problémy. Po vojne navrhoval jeden z prvých počítačov a uvažoval o tom, či stroje môžu myslieť. V roku 1952 priznal polícii vzťah s mužom a súd ho odsúdil za „hrubú neslušnosť“, ako britský zákon nazýval pohlavný styk medzi mužmi. Väzeniu sa vyhol len tak, že súhlasil s hormonálnou liečbou, takzvanou chemickou kastráciou, a prišiel o bezpečnostnú previerku. Zomrel v júni 1954 na otravu kyanidom. Vyšetrovanie uzavrelo jeho smrť ako samovraždu, no niektorí jeho životopisci a príbuzní o tom pochybujú. V roku 2009 sa mu za britskú vládu ospravedlnil premiér Gordon Brown a v roku 2013 dostal od kráľovnej milosť. Mnohí namietali, že milosť predpokladá vinu, a v roku 2017 sa podobná milosť rozšírila na tisíce ďalších mužov odsúdených podľa tých istých zákonov.
]

Poliaci nechali Britom do vienka metódu, ale nie továreň. Briti ju museli postaviť sami a Turing počítal s tým, že Nemci zdvojovanie kľúča správy, na ktorom stáli Rejewského aj Zygalského metódy, skôr či neskôr zrušia. Stalo sa to v máji 1940. Turing už na jeseň 1939 navrhol nový stroj, ktorý nehľadal vzory v úvode správy, ale vychádzal z kúska textu, o ktorom lúštiteľ predpokladal, čo v ňom stojí. Britskí lúštitelia tomu hovorili _crib_, „jasle“ alebo „ťahák“. Matematik Gordon Welchman k nemu pridal diagonálnu dosku, ktorá vylúčila väčšinu falošných zastavení, takže bombe stačili oveľa kratšie jasle. Britské bomby, vysoké skrine s desiatkami farebných bubnov, ktoré cvakali a hučali celé hodiny (obrázok~@fig:bomba), mali s poľskou bombou spoločné len meno a myšlienku nechať stroj preskúšať polohy rotorov. Prvá, nazvaná Victory, začala pracovať v marci 1940.

#do-slovnika("jasle (crib)")[kúsok otvoreného textu, o ktorom lúštiteľ predpokladá, že sa v zašifrovanej správe nachádza (napríklad „počasie“ alebo „nič nové“); pomáha nájsť nastavenie šifrovacieho stroja.]

#figure(
  placement: auto,
  image("../obrazky/ch09/09-05-bomba.jpg", width: 85%),
  caption: [Funkčná replika britskej bomby v Bletchley Parku. Každá trojica farebných bubnov napodobňuje rotory jednej Enigmy. Foto: Antoine Taveneaux, CC~BY-SA~3.0],
) <fig:bomba>

Jasle pritom dodávali Nemci sami: meteorologické stanice posielali každé ráno hlásenie počasia, ktoré sa začínalo slovom WETTER, ponorky hlásili „nič zvláštne na hlásenie“ a mnohé správy končili rovnakými pozdravmi a hodnosťami. Niektorí šifranti používali ako kľúč správy iniciály priateľky alebo tri písmená vedľa seba na klávesnici. A každý lúštiteľ poznal nemilosrdné pravidlo, ktoré Enigme vtlačil reflektor: písmeno sa nikdy nezašifruje samo na seba. Ak sa pod predpokladaným slovom niektoré písmeno zhodovalo s písmenom šifrového textu, slovo na tom mieste stáť nemohlo.

#vyskusajte-si[
  Táto správa bola naozaj zašifrovaná Enigmou (simuláciou skutočného stroja). Lúštiteľ predpokladá, že sa v nej niekde skrýva slovo WETTERBERICHT, „hlásenie počasia“, ktoré má trinásť písmen. Šifrový text má dvadsaťjeden písmen, takže slovo môže začínať na prvom až deviatom mieste. Na ktorom? Pomôže vám jediné pravidlo: Enigma nikdy nezašifruje písmeno samo na seba.

  #align(center, text(weight: "bold", tracking: 0.1em)[WWZFF LVUSE XENEC VRPIB K])

  Rada: napíšte šifrový text na okraj papiera a slovo WETTERBERICHT na pásik, ktorý pod ním posúvate o jedno miesto. Na každom mieste hľadajte, či niektoré písmeno pásika nestojí presne pod rovnakým písmenom šifry.
][
  Ak slovo položíme od prvého písmena, stojí W pod W, a to Enigma nedovolí. Od druhého písmena stojí znova W pod W. Od tretieho stojí ôsme písmeno slova, E, pod E. Od štvrtého písmena (FFLVUSEXENECV) sa nezhoduje nič. Od piateho je zhoda pri E aj pri C, od šiesteho pri piatom písmene E, od siedmeho pri ôsmom E, od ôsmeho pri piatom E a od deviateho pri E a R. Slovo WETTERBERICHT teda môže začínať jedine na štvrtom mieste a správa sa začína tromi písmenami pred ním. Celá znie ANXWETTERBERICHTXNORD, teda „Pre: hlásenie počasia, sever“ (nemecké _an_ znamená pre, komu), X nahrádza medzeru. Takto lúštitelia v Bletchley Parku vyberali, kde jasle priložiť. Až potom prišla na rad bomba, ktorá hľadala nastavenie rotorov, pri ktorom by sa slovo na tomto mieste naozaj zašifrovalo na FFLVUSEXENECV.
]

V Bletchley Parku pracovalo v januári 1945 so všetkými pobočkami 8~995 ľudí a asi tri štvrtiny z nich boli ženy (obrázok~@fig:bombe-ai). Obsluhovali bomby, triedili zachytené správy, prepisovali ich, porovnávali a zakladali do kartoték, a mnohé z nich lúštili. Dilly Knox mal skupinu, ktorej sa hovorilo „Knox a jeho dievčatá“. V tejto skupine rozlúštila devätnásťročná Mavis Leverová na jar 1941 správy talianskej námornej Enigmy, ktoré prezradili, že talianske loďstvo vyplávalo proti britským konvojom. Admirál Andrew Cunningham pri myse Matapan koncom marca 1941 Talianov prekvapil a potopil im tri krížniky a dva torpédoborce. Neskôr prišiel do Bletchley Parku osobne poďakovať Knoxovi a jeho spolupracovníčkam. Všetci, čo tam pracovali, podpísali zákon o úradnom tajomstve a mnohí z nich o svojej práci nepovedali ani najbližším.

#figure(
  placement: auto,
  image("../obrazky/ch09/09-13-bletchley-bombe-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: príslušníčky ženskej námornej služby obsluhujú v roku 1943 britskú bombu. Ilustrácia vytvorená umelou inteligenciou],
) <fig:bombe-ai>

Spravodajským informáciám z rozlúštených správ dali Briti meno Ultra, pretože boli tajnejšie ako všetko, čo dovtedy nieslo označenie „prísne tajné“. Najväčšou starosťou nebolo správu prečítať, ale použiť ju tak, aby Nemci neprišli na to, odkiaľ ju protivník má. Platilo pravidlo, ktoré poznáme už od admirála Halla: informácia nesmie prezradiť svoj zdroj. Keď Briti z Ultry vedeli, kadiaľ poplávajú zásobovacie lode do severnej Afriky, poslali najprv nad more prieskumné lietadlo alebo ponorku, ktorá sa dala vidieť, a zaútočili až potom. Taliani a Nemci uverili, že Briti majú v Stredozemnom mori okolo štyristo ponoriek a obrovskú flotilu prieskumných lietadiel na Malte. V skutočnosti tam mali dvadsaťpäť ponoriek a niekedy len tri lietadlá.

#do-slovnika("Ultra")[britské označenie informácií získaných lúštením nemeckých (a iných) šifier za druhej svetovej vojny, najmä Enigmy; utajenie bolo prísnejšie ako pri čomkoľvek inom. Americkou obdobou pre japonské šifry bola Magic.]

== Ponorky v Atlantiku

Najťažšie sa lúštila námorná Enigma, pretože nemecké námorníctvo šifrovalo dôslednejšie ako armáda, malo viac rotorov na výber a kľúče menilo prísnejšie. Pre Britániu však šlo o všetko. Ponorky v Atlantiku potápali lode s potravinami, palivom a zbraňami z Ameriky a ich velenie ich riadilo rádiom z Francúzska. Kto čítal tieto správy, vedel, kde na konvoje číhajú. Turing a jeho barak 8 potrebovali na to, čo matematika nedokázala sama, ukoristené dokumenty.

Ponorka U-110 kapitána Fritza-Juliusa Lempa zaútočila 9. mája 1941 v severnom Atlantiku na britský konvoj. Sprievodné lode ju hĺbkovými náložami prinútili vynoriť sa a posádka ju v domnení, že sa potápa, opustila. Torpédoborec Bulldog spustil na vodu čln a výsadok pod vedením podporučíka Davida Balmea vyšiel na palubu (obrázok~@fig:u110-ai). Ponorka sa nepotápala. Námorníci z nej vyniesli všetko, čo sa dalo, aj Enigmu, kódovú knihu krátkych signálov a kľúče. Ponorku potom vliekli k Británii, no na druhý deň sa pri vlečení potopila, čo napokon pomohlo utajiť, že ju Briti mali v rukách. Operácia, ktorej dali krycí názov Primrose, patrila k najprísnejšie stráženým tajomstvám vojny.

#figure(
  placement: auto,
  image("../obrazky/ch09/09-14-u110-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: britskí námorníci v máji 1941 vynášajú z poškodenej ponorky U-110 šifrovací stroj a kódové knihy. Ilustrácia vytvorená umelou inteligenciou],
) <fig:u110-ai>

Vo februári 1942 sa však správy ponoriek v Atlantiku zmenili. Nemci pre ne zaviedli novú Enigmu so štvrtým rotorom a lúštitelia, ktorí tejto sieti hovorili Shark, „žralok“, zrazu nevedeli prečítať nič. Výpadok trval do decembra a pre konvoje to bol najhorší rok vojny. Výpadok ukončila opäť odvaha námorníkov: 30. októbra 1942 prinútili britské torpédoborce severne od delty Nílu vynoriť sa ponorku U-559 a posádka ju opustila. Z torpédoborca Petard sa na ňu dostali poručík Anthony Fasson, námorník Colin Grazier a šestnásťročný pomocník z lodnej kantíny Tommy Brown, ktorý si pri odvode pridal roky. Vo vnútri ponorky, do ktorej sa valila voda, našli kľúče a malú knižku kódu na hlásenia počasia a vynášali ich von, kým sa ponorka náhle nepotopila. Fasson a Grazier sa z nej už nedostali.

Knižka hlásení počasia bola presne tým, čo lúštitelia potrebovali. Ponorky posielali hlásenia počasia skrátené do niekoľkých písmen a podľa nej sa dalo určiť, čo v nich stojí, a z toho zasa nastavenie stroja. Od decembra 1942 do konca vojny čítali spojenci ponorkové správy, s krátkymi prestávkami, znova a konvoje sa vďaka nim mohli vyhýbať miestam, kde na ne ponorky čakali. Fasson a Grazier dostali in memoriam Jurajov kríž a Brown Jurajovu medailu. O najvyššom vyznamenaní, Viktóriinom kríži, sa uvažovalo, no neudelili ho, vraj preto, že sa ich čin neodohral „tvárou v tvár nepriateľovi“.

== Tajomstvo, ktoré prežilo vojnu

Keď sa vojna skončila, lúštenie v Bletchley Parku sa v roku 1946 zastavilo a všetko, čo sa tam dialo, zostalo utajené a tisíce ľudí o tom mlčali. Západná verejnosť sa o Enigme a jej prelomení dozvedela až v rokoch 1973 a 1974. V Poľsku poľský podiel opísal už v roku 1967 historik Władysław Kozaczuk. Najprv vydal knihu Gustave Bertrand, ktorý v nej opísal aj poľský podiel, a o rok po ňom britský dôstojník Frederick Winterbotham, ktorý Ultru za vojny rozdeľoval veliteľom. Jeho kniha _Tajomstvo Ultra_ bola písaná spamäti a mala chyby, no prelomila mlčanie. Mnohí bývalí lúštitelia sa pritom aj potom cítili viazaní sľubom celý život.

Poliaci čakali na uznanie najdlhšie. Rejewski sa v roku 1946 vrátil do Poľska za rodinou, ktorú nevidel sedem rokov. V lete 1947 mu na detskú obrnu zomrel jedenásťročný syn. Ponuku miesta na univerzite neprijal a zamestnal sa ako vedúci predaja v podniku na výrobu káblov v Bydgoszczi. Komunistická štátna bezpečnosť ho niekoľko rokov preverovala ako bývalého príslušníka poľskej armády na Západe. Rejewski mlčal, a až keď v roku 1967 odišiel do dôchodku, napísal pre Vojenský historický ústav svoje spomienky. Zomrel v roku 1980 vo Varšave. Zygalski zostal v Anglicku a až do dôchodku učil matematickú štatistiku na univerzite. O svojej práci pre Enigmu nesmel hovoriť. Až potom, ako Bertrand a Rejewski prehovorili, začali britskí autori pripúšťať, že Bletchley Park nezačínal od nuly.

Generál Dwight Eisenhower nazval Ultru po vojne rozhodujúcou. Harry Hinsley, ktorý v Bletchley Parku pracoval a po vojne napísal oficiálne dejiny britskej rozviedky, odhadol, že bez nej by sa vojna predĺžila o dva roky, možno o tri alebo štyri. Sám však upozorňoval, že dejiny toho, čo sa nestalo, sa píšu ťažko, a historik spravodajstva Jeffrey Richelson odhadoval rozdiel len na tri mesiace. Rovnako sa líšia odhady poľského podielu. Peter Calvocoressi, ktorý v Bletchley Parku viedol jedno z oddelení, napísal, že Poliaci Britom prelomenie Enigmy urýchlili asi o rok. Welchman tvrdil, že bez nich by sa nepohli z miesta. Obidvaja sa zhodovali v jednom: začiatok patril Varšave.

#mytus[
  Najrozšírenejší obraz tvrdí, že Enigmu prelomil Alan Turing, a to takmer sám. Turing patril k najdôležitejším ľuďom Bletchley Parku a bez jeho bomby by sa vojnová Enigma čítala oveľa ťažšie. Stroj však ako prví prelomili Poliaci už v roku 1932 a Bletchley Park bol továreň s tisíckami ľudí, kde k úspechu prispeli Knox, Welchman, desiatky ďalších lúštiteľov aj tisíce žien pri bombách a kartotékach, a k tomu námorníci, ktorí pre lúštiteľov získavali kľúče. Ešte ďalej zašiel americký film _U-571_ z roku 2000, v ktorom Enigmu z nemeckej ponorky ukoristia americkí námorníci. V skutočnosti to urobili Briti, a to ešte predtým, ako Spojené štáty vstúpili do vojny. Američania ukoristili Enigmu z ponorky U-505 až v júni 1944. Pobúrenie sa dostalo až do Dolnej snemovne, kde britský premiér Tony Blair súhlasil s poslancom, že film uráža pamiatku britských námorníkov, ktorí pri takých akciách zahynuli.
]

#film-box("Kód Enigmy (2014)")[
  Film Mortena Tylduma _Kód Enigmy_ (_The Imitation Game_) s Benedictom Cumberbatchom v úlohe Alana Turinga získal Oscara za scenár a vrátil Turingovo meno do povedomia miliónov ľudí. S históriou však zaobchádza voľne. Turing v ňom sám a proti vôli nadriadených stavia jediný stroj, ktorý pomenuje po priateľovi z mladosti Christopher, a lúštenie zachráni jediný zážitok v bare. Skutočné britské bomby niesli iné mená, postavili ich desiatky a vznikali v spolupráci mnohých ľudí. Film navyše zaplietol Turinga do vymysleného vzťahu so sovietskym špiónom Johnom Cairncrossom. Poliaci v ňom takmer nevystupujú. Je to dojemný príbeh o osamelom géniovi, ktorého štát najprv potreboval a potom odsúdil a ponížil, a tá časť je pravdivá.
]

#na-cestach[
  Bletchley Park, asi hodinu vlakom severozápadne od Londýna, je dnes múzeum. Zachovali sa v ňom zámoček, drevené baraky aj Turingova pracovňa v baraku 8 a funkčnú repliku britskej bomby tam predvádzajú návštevníkom. V Poznani stojí od roku 2007 pred cisárskym zámkom trojboký bronzový pamätník trom poľským matematikom a od roku 2021 Centrum Szyfrów Enigma, interaktívne múzeum ich práce. V Bydgoszczi, Rejewského rodnom meste, sedí na lavičke jeho bronzová socha.
]

Dilly Knox sa konca vojny nedožil. Zomrel na rakovinu lymfatických uzlín vo februári 1943, no ešte predtým, v roku 1941, prelomil Enigmu, ktorú používala nemecká vojenská rozviedka Abwehr. Jeho oddelenie potom do konca vojny rozlúštilo vyše stoštyridsaťtisíc jej správ. Briti tak vedeli nielen to, čo Abwehr chystá, ale aj to, čo si myslí o agentoch, ktorých mal v Británii. A Abwehr si o nich myslel, že pracujú preň. V skutočnosti pracovali pre Britov a posielali do Nemecka to, čo im Briti nadiktovali. Z tejto hry vyrástlo celé umenie klamu, ktoré v nasledujúcej kapitole presvedčí Hitlera o veciach, ktoré neboli pravda.

#na-zamyslenie[
  Briti často vedeli z Ultry, kde budú nemecké ponorky alebo lode, no útočili až vtedy, keď mali pripravené krytie, napríklad prieskumné lietadlo, ktoré cieľ „náhodou“ objavilo. Niekedy to znamenalo nechať nepriateľa konať. Je správne obetovať niečo dnes, aby zostalo zachované tajomstvo, ktoré zachráni viac zajtra? A kto má mať právo takúto rovnicu počítať?
]

#zhrnutie[
  - *Enigma* bola šifrovací stroj s rotormi, ktorý Nemci pokladali za neprelomiteľný. Nijaké písmeno sa v ňom nemohlo zašifrovať samo na seba a šifranti robili chyby, ktoré lúštiteľom pomáhali.
  - *Marian Rejewski* zrekonštruoval koncom roka 1932 zapojenie vojenskej Enigmy matematikou a s pomocou dokumentov, ktoré Francúzom predal nemecký úradník *Hans-Thilo Schmidt*. S Różyckim a Zygalským potom Poliaci roky čítali nemecké správy (cyklometer, bomba, Zygalského listy).
  - *V Pyroch* 25. – 26. júla 1939 odovzdali Poliaci svoje poznatky a kópie Enigmy Britom a Francúzom. Lúštitelia potom utiekli cez Rumunsko do Francúzska (PC Bruno, Cadix) a Rejewski so Zygalským napokon cez Pyreneje do Británie.
  - V~*Bletchley Parku* vznikla továreň na lúštenie s takmer deviatimi tisícami ľudí, väčšinou žien. Turingova a Welchmanova *bomba* hľadala nastavenie podľa predpokladaných slov (jaslí). Informácie dostali meno *Ultra*.
  - Námornú Enigmu pomohli prelomiť ukoristené dokumenty z ponoriek *U-110* (1941) a~*U-559* (1942). Tajomstvo Ultry vyšlo najavo až v rokoch 1973 – 1974.
]
