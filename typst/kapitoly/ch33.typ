#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *
#import "ch33-schemy.typ": schema-rozdelovac

= Veľké uši: od Echelonu po Snowdena

#casova-os(("studená vojna", "digitálny vek"))

#uvodna-scena[
  V januári 2003 sa technik Mark Klein vybral s niekoľkými kolegami na obchôdzku budovy na Folsom Street 611 v San Franciscu. Pre telefónnu spoločnosť AT&T pracoval vyše dvadsať rokov, najprv v New Yorku, potom v Kalifornii, a poznal jej siete tak, ako iní poznajú vlastný byt. Budova na Folsom Street bola jedným z uzlov, ktorými prechádzali diaľkové telefonáty a internet celého regiónu, a na šiestom poschodí v nej stála ústredňa, cez ktorú sa smerovali hovory obyčajných ľudí. Hneď vedľa jej miestnosti si Klein všimol novú miestnosť, ktorá bola takmer hotová. Pri dverách pracoval robotník, podľa všetkého na zámke. Rok predtým prišiel do kancelárie, kde Klein pracoval, agent Národnej bezpečnostnej agentúry a pohovoril si s jedným z technikov vo vedúcej funkcii o akejsi „zvláštnej práci“. Neskôr sa Klein dozvedel, že práve ten muž v novej miestnosti montuje zariadenie. V dokumentoch AT&T sa miestnosť volala SG3 Secure Room a mala číslo 641A. Kľúč od nej Klein nikdy nedostal.
]

#figure(
  placement: auto,
  image("../obrazky/ch33/33-10-room641a-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: technik Mark Klein pred zamknutou miestnosťou 641A v budove AT&T v San Franciscu. Klein mal vtedy takmer šesťdesiat rokov a ako vyzerali dvere miestnosti, nevieme. Ilustrácia vytvorená umelou inteligenciou],
) <fig:641a-ai>

Klein sa o miestnosti dozvedel viac, až keď ho na jeseň preložili do tej istej budovy. Z dokumentov, ktoré mu prešli rukami, pochopil, že do zamknutej miestnosti vedú vlákna s kópiou všetkého, čo prechádza cez internetové spojenia jeho firmy. Keď to v roku 2006 zverejnil, nikto mu nepotvrdil, čo sa v miestnosti robí. Celý obraz sa ukázal až o sedem rokov neskôr, z dokumentov samotnej agentúry.

V tejto kapitole sa pozrieme, ako sa z odpočúvania jednotlivých telefónov stal zber, ktorý nehľadá konkrétneho človeka, ale ukladá všetko. Začneme v miestnosti 641A a pri tom, ako sa dá potichu skopírovať svetlo v optickom vlákne. Potom sa vrátime o šesťdesiat rokov k dohode, ktorou si päť anglicky hovoriacich štátov rozdelilo odpočúvanie sveta (mapa~@map:paet-oci), a k satelitným anténam, o ktorých sa celé desaťročia len šepkalo. Prejdeme k dokumentom Edwarda Snowdena a zastavíme sa pri slove, ktoré sa po jeho odhaleniach naučil celý svet: metadáta. Na konci si položíme otázku, ktorá zostala otvorená dodnes: bol Snowden hrdina, alebo zradca?

#mapa(
  image("../obrazky/ch33/33-06-mapa-paet-oci.svg", width: 100%),
  [Päť očí: štáty dohody UKUSA (zvýraznené), centrály NSA vo Fort Meade a GCHQ v Cheltenhame a vybrané odpočúvacie stanice, ktoré uviedla správa Európskeho parlamentu z roku 2001 alebo Snowdenove dokumenty. Niektoré už nefungujú, Yakima sa zatvorila v roku 2013. Krížik označuje budovu AT&T na Folsom Street v San Franciscu. Polohy približné. Podklad: Natural Earth, voľné dielo],
  placement: auto,
) <map:paet-oci>

#minitoc

== Miestnosť 641A

Na Folsom Street mal Klein od októbra 2003 na starosti internetovú miestnosť služby WorldNet na siedmom poschodí. Cez jej smerovače prechádzali e-maily, prehliadanie webu a ďalšia komunikácia zákazníkov, ktorí sa k internetu pripájali cez AT&T. Kľúče mali technici od všetkých dverí v budove, pretože v nej často pracovali sami. Od miestnosti 641A na poschodí pod nimi ich nemali. Dnu sa dalo dostať len s kľúčom od zámky a s kódom, ktorý sa zadával na klávesnici pri dverách, a kľúč aj kód mali podľa Kleina len dvaja ľudia, ktorých preverila NSA: najprv technik, s ktorým sa agent v roku 2002 rozprával, a po ňom jeho nástupca. Ako veľmi bola miestnosť uzavretá, ukázala príhoda z roku 2003. Z veľkej klimatizácie v 641A začala unikať voda a presakovala cez podlahu na zariadenie inej firmy o poschodie nižšie. Nikto z bežných technikov nemal prístup, a tak voda tiekla niekoľko dní, kým prišiel jeden z dvoch, ktorí ho mali. Klein sa do miestnosti dostal len raz, na pár minút, keď ho nástupca vzal so sebou po náhradnú dosku zo skrine a ukázal mu zle uložený kábel.

Pri práci sa Kleinovi dostali do rúk dva technické postupy z 13. a 24.~januára 2003, podľa ktorých mali technici pripojiť už fungujúce optické linky k takzvanej rozdeľovacej skrini na siedmom poschodí (obrázok~@fig:folsom). Skriňa delila svetlo v ich vláknach a časť ho posielala káblami do miestnosti 641A. Išlo o linky, ktorými sa sieť AT&T spájala so sieťami iných operátorov a s veľkými uzlami, kde si internetové firmy vymieňajú prevádzku. Podľa ďalšieho dokumentu z decembra 2002 stáli v miestnosti servery, výkonné smerovače a prístroj Narus STA 6400, ktorý jeho výrobca predával ako „sémantický analyzátor prevádzky“. Od iného technika sa Klein dozvedel, že podobné skrine pribúdajú aj v Seattli, San Jose, Los Angeles a San Diegu.

#figure(
  placement: auto,
  image("../obrazky/ch33/33-03-folsom.jpg", width: 62%),
  caption: [Budova AT&T na Folsom Street 611 v San Franciscu, uzol diaľkových telefonátov a internetu, v ktorom bola miestnosť 641A. Foto: Dllu, CC~BY-SA~4.0],
) <fig:folsom>

#ako-to-funguje[
  Kto chcel v časoch medených drôtov odpočúvať telefón, nemusel vedenie ani prerušiť. Prúd v drôte vytvára okolo seba elektromagnetické pole a to sa dá zachytiť cievkou priloženou k vedeniu. Optické vlákno je iné. Svetlo, ktoré v ňom nesie údaje, sa odráža od jeho stien a z rovného vlákna von nepresakuje. Kto ho chce čítať, musí vlákno buď ohnúť tak ostro, že časť svetla unikne a zachytí ju priložený prístroj, alebo ho prerušiť a vložiť doň rozdeľovač, malú súčiastku, ktorá svetlo rozdelí do dvoch vlákien. Na Folsom Street zvolili rozdeľovač (obrázok~@fig:rozdelovac). Každá vetva má potom slabší signál, no obe nesú tú istú informáciu. Jedna pokračuje k pôvodnému cieľu, akoby sa nič nestalo, a druhá vedie inam. Nie je to výber, ale kópia: rozdeľovač nevie, čo je e-mail podozrivého a čo nákupný zoznam, a odkloní všetko, čo vláknom prechádza. Triediť sa musí až za ním, v prístrojoch, ktoré rozoznajú, kto s kým komunikuje a čo si posiela. Jeden optický kábel pritom obsahuje desiatky vlákien, v sieti AT&T až deväťdesiatšesť, a každé vlákno nesie naraz tisíce spojení.
]

#figure(
  context scale(118%, reflow: true, schema-rozdelovac(states.colors.get().primary)),
  caption: [Rozdeľovač na Folsom Street podľa vyhlásenia Marka Kleina. Prevádzka ide vláknom oboma smermi, šípky ukazujú zjednodušene jeden. Nie v mierke. Vlastná schéma],
) <fig:rozdelovac>

Klein odišiel z AT&T do dôchodku v máji 2004. O svojich podozreniach mlčal, kým v decembri 2005 neuverejnil _The New York Times_ článok o tom, že prezident George W. Bush po útokoch z 11.~septembra 2001 tajne povolil NSA odpočúvať bez súhlasu súdu a že jej pri tom pomáhajú telefónne spoločnosti. V januári 2006 prišiel Klein so zložkou dokumentov do Electronic Frontier Foundation, organizácie, ktorá sa súdi za súkromie na internete. Na ich základe podala 31.~januára 2006 hromadnú žalobu proti AT&T a Klein k nej v marci pripojil svoje vyhlásenie pod prísahou. Za ten krok neskôr dostal od EFF cenu.

Vláda však vyhlásila, že by spor prezradil štátne tajomstvá, a súd sa k samotnej miestnosti nedostal. V roku 2008 prijal Kongres zákon, ktorý telefónnym spoločnostiam spätne udelil imunitu za spoluprácu so spravodajskými službami. Žalobu potom zamietli. V ďalšom spore, ktorý EFF viedla proti samotnej NSA, súd v roku 2019 skonštatoval, že Klein môže o účele miestnosti „len špekulovať“, pretože do nej nevidel. Formálne mal súd pravdu: Klein dokázal, že sa svetlo kopíruje do zamknutej miestnosti, kam smeli len ľudia preverení NSA, ale nie to, čo sa s ním dnu deje. Až Snowdenove dokumenty ukázali, že NSA mala s AT&T spoločný program s krycím názvom FAIRVIEW a že si v ňom chválila jej „mimoriadnu ochotu pomôcť“. Novinári z _The Intercept_ v roku 2018 podľa tých istých dokumentov určili osem budov AT&T, ktoré slúžili ako uzly odpočúvania, a jednou z nich bola budova na Folsom Street. Klein, ktorý zomrel v marci 2025 vo veku sedemdesiatdeväť rokov, sa tak dožil toho, že to, čo videl pred zamknutými dverami, potvrdili papiere zvnútra.

== Dohoda piatich

Miestnosť 641A nebola začiatkom, ale len novým článkom v reťazi, ktorá sa začala ťahať za vojny. Briti a Američania si už v roku 1943 dohodli, že sa budú deliť o výsledky lúštenia nemeckých a japonských správ, a na sovietskych depešiach programu Venona pracovali spolu aj po vojne (kapitola~14). Spoluprácu potom nezrušili, ale upevnili. Zástupcovia britskej a americkej rady pre rádiové spravodajstvo podpísali 5.~marca 1946 dohodu, ktorej sa dnes hovorí UKUSA (obrázok~@fig:ukusa). Zaviazali sa v nej, že si budú vymieňať zachytené správy, postupy lúštenia aj výsledky a že o tom nebudú hovoriť s nikým iným. V roku 1948 pristúpila Kanada a v roku 1956 Austrália a Nový Zéland.

#figure(
  placement: auto,
  image("../obrazky/ch33/33-01-ukusa-1946.jpg", width: 70%),
  caption: [Strana s podpismi dohody UKUSA z 5.~marca 1946. Za britskú stranu podpísal plukovník Patrick Marr-Johnson, za americkú generál Hoyt Vandenberg. Úplné znenie dohody zverejnili NSA a GCHQ až v roku 2010. Dokument: Public Record Office, voľné dielo],
) <fig:ukusa>

Spojenectvo dostalo meno podľa značky na najtajnejších dokumentoch, ktoré smeli čítať len občania piatich štátov: AUS/CAN/NZ/UK/US EYES ONLY, „len pre oči“ Austrálie, Kanady, Nového Zélandu, Británie a Spojených štátov. Zostalo z nej označenie Päť očí. Každý z partnerov odpočúva tú časť sveta, ku ktorej má najbližšie, a o úlovky sa delí s ostatnými. Najviac peňazí aj techniky má americká NSA, najdlhšiu tradíciu britská GCHQ, ktorá nadviazala na lúštiteľov z Bletchley Parku.

#do-slovnika("Päť očí")[spojenectvo služieb elektronického odposluchu USA, Británie, Kanady, Austrálie a Nového Zélandu, založené dohodou UKUSA z roku 1946; podľa označenia dokumentov určených len pre ich občanov.]

Dohoda bola taká tajná, že o nej dlho nevedeli ani predsedovia vlád krajín, ktoré ju podpísali. Austrálsky premiér Gough Whitlam sa o nej dozvedel až v roku 1973, sedemnásť rokov po tom, ako k nej jeho krajina pristúpila. Britská a americká vláda celé desaťročia nepriznávali ani to, že vôbec existuje, a jej úplné znenie zverejnili až 25.~júna 2010. Viditeľné boli len stavby. Na vresoviskách v Yorkshire vyrástla pri Menwith Hill americká stanica na britskej pôde s veľkými bielymi guľami, ktoré chránia antény pred vetrom a pred zvedavými očami (obrázok~@fig:menwith). Podobné gule a antény stoja pri Pine Gap v austrálskej púšti, na Cypre aj v Japonsku a do roku 2022 stáli aj v údolí Waihopai na Novom Zélande. Ľudia, ktorí okolo nich chodili, vedeli, že sa tam niečo počúva. Čo počúvajú a koho, sa nedozvedeli.

#figure(
  placement: auto,
  image("../obrazky/ch33/33-02-menwith-hill.jpg", width: 85%),
  caption: [Radómy stanice Menwith Hill v anglickom Yorkshire, americkej odpočúvacej základne na britskej pôde, v novembri 2005. Foto: Matt Crypto, voľné dielo],
) <fig:menwith>

== Echelon

Telefonáty medzi kontinentmi išli od polovice 60. rokov čoraz častejšie cez komunikačné satelity organizácie Intelsat. Satelit vysiela svoj signál na veľké územie, a kto má na zemi vhodnú anténu, môže ho zachytiť rovnako ako pozemná stanica, pre ktorú je určený. Britská GCHQ preto v rokoch 1970 až 1971 postavila na útese pri Morwenstow neďaleko Bude v Cornwalle stanicu, ktorá zachytávala prenosy satelitov nad Atlantikom a Indickým oceánom. NSA krátko nato postavila podobnú pri Yakime v štáte Washington pre satelity nad Tichým oceánom. Ako sa so zachytenými hovormi, telexmi a faxmi zaobchádzalo, opísal v roku 1996 novozélandský novinár Nicky Hager v knihe _Secret Power_ (Tajná moc). Podľa neho prechádzali počítačmi, ktoré v nich hľadali zadané mená, čísla a slová, a čo našli, posielali partnerom. Zoznamy hľadaných výrazov, ktoré si stanice navzájom zadávali, sa podľa Hagera volali „slovníky“.

Meno, pod ktorým sa systém dostal na verejnosť, prezradila v roku 1988 Margaret Newshamová, ktorá v rokoch 1974 až 1984 pracovala na jeho softvéri pre firmu Lockheed v Kalifornii a v Menwith Hill. Jednému z členov Kongresu povedala, že systém zachytával aj telefonáty amerického senátora Stroma Thurmonda. V tom istom roku uverejnil britský novinár Duncan Campbell v týždenníku _New Statesman_ článok s názvom „Niekto počúva“ a v ňom slovo Echelon. NSA ho nikdy nepotvrdila. Až v roku 2015 zverejnil internetový denník _The Intercept_ medzi Snowdenovými dokumentmi interné noviny NSA, podľa ktorých bol Echelon naozaj krycím názvom časti programu FROSTING, ktorý NSA založila v roku 1966 na zachytávanie prenosov z komunikačných satelitov.

Najviac pozornosti vzbudilo v Európe podozrenie, že spojenci nepočúvajú len nepriateľov, ale aj európske firmy. Novinári Campbell a Hager v 90. rokoch tvrdili, že Američania z odpočúvania ťažili v obchodných súťažiach. Uvádzali napríklad nemeckú firmu Enercon, ktorá vyvinula nový typ veternej turbíny a pri žiadosti o americký patent zistila, že americký konkurent krátko predtým podal takmer rovnakú žiadosť. Iným príkladom bol kontrakt na lietadlá pre Saudskú Arábiu, ktorý v roku 1994 prehral európsky Airbus. Bývalý riaditeľ CIA James Woolsey v roku 2000 v amerických novinách priznal, že Spojené štáty európske firmy sledujú, no vysvetlil to po svojom: nie preto, aby im kradli technológie, ale preto, že podplácajú, a Spojené štáty potom na úplatky upozornia.

Európsky parlament zriadil v júli 2000 dočasný výbor, ktorý mal zistiť, čo je na Echelone pravdy. Jeho poslanci v máji 2001 odcestovali do Washingtonu, no americké úrady im plánované stretnutia na poslednú chvíľu zrušili. Správu dokončili aj tak. Konštatovali v nej, že existencia celosvetového systému odpočúvania, ktorý prevádzkujú štáty dohody UKUSA, „už nie je pochybná“, a odporučili občanom aj firmám, aby šifrovali e-maily. Ako motto si zvolili otázku rímskeho básnika Juvenalisa: „Kto bude strážiť strážcov?“ Parlament správu schválil 5.~septembra 2001 @ep2001. O šesť dní neskôr narazili do newyorských mrakodrapov unesené lietadlá a o odpočúvaní spojencov už v Európe takmer nikto nehovoril.

== Hotel v Hongkongu

Útoky z 11.~septembra 2001 zmenili, čo si americká verejnosť od tajných služieb želala. Predtým sa obávala, že ju služby budú sledovať priveľmi, teraz, že nepriateľov sledovali primálo. Kongres o necelé dva mesiace schválil zákon, ktorý sa skrátene volá Patriot Act a ktorý službám rozšíril právomoci, a prezident Bush povolil NSA odpočúvať bez súdu. Miestnosť 641A vznikla o necelý rok a pol neskôr. V rokoch 2007 a 2008 potom Kongres tieto praktiky dodatočne uzákonil a NSA na ich základe vybudovala programy, o ktorých verejnosť nevedela nič. Pred senátnym výborom pre spravodajské služby sa 12.~marca 2013 senátor Ron Wyden spýtal riaditeľa národného spravodajstva Jamesa Clappera, či NSA zbiera nejaké údaje o miliónoch či stovkách miliónov Američanov. „Nie, pane,“ odpovedal Clapper, a keď sa ho senátor spýtal znova, dodal: „Nie vedome.“

V tom čase pracoval na Havaji pre poradenskú firmu Booz Allen Hamilton, ktorá mala zmluvu s NSA, dvadsaťdeväťročný správca systémov Edward Snowden. Podľa NSA si vtedy už takmer rok kopíroval tajné dokumenty a v januári 2013 sa pod menom „Citizenfour“ ozval šifrovaným e-mailom dokumentaristke Laure Poitrasovej. Clapperovu odpoveď potom nazval chvíľou, keď pochopil, že niet cesty späť. Vo firme požiadal o voľno, vraj na liečbu epilepsie, a 20.~mája 2013 odletel do Hongkongu. Ubytoval sa v hoteli Mira v štvrti Kowloon a z izby takmer nevychádzal.

#karta-osobnosti(
  [Edward Snowden],
  zil: [nar. 1983],
  posobil: [CIA (2006 – 2009), zmluvný pracovník NSA (2009 – 2013)],
  povolanie: [správca počítačových systémov],
  uloha: [odovzdal novinárom tisíce dokumentov o hromadnom sledovaní, ktoré robila NSA s partnermi],
  obrazok: image("../obrazky/ch33/33-04-snowden.jpg"),
)[Narodil sa v Severnej Karolíne v rodine príslušníka pobrežnej stráže a vyrastal v Marylande, neďaleko Fort Meade, kde sídli NSA. Strednú školu nedokončil a s počítačmi sa naučil pracovať najmä sám. Pre CIA pracoval aj v Ženeve, potom ako zmluvný pracovník firmy Dell pre NSA v Japonsku a na Havaji a napokon pre firmu Booz Allen Hamilton. Od roku 2013 žije v Rusku, v roku 2017 sa oženil s Lindsay Millsovou a v roku 2019 vydal pamäti _Permanent Record_ (Trvalý záznam). Na fotografii v hoteli Mira v Hongkongu v júni 2013. Foto: Laura Poitras, Praxis Films, CC~BY~3.0.]

Na začiatku júna za ním do hotela prišli Poitrasová, novinár Glenn Greenwald a reportér britského denníka _The Guardian_ Ewen MacAskill. Poitrasová ich rozhovory natáčala a z jej záznamov vznikol film. Je v ňom vidieť, ako veľmi sa Snowden bál, že ho niekto pozoruje. Keď zadával do počítača heslá, prehodil si cez hlavu a notebook červenú prikrývku, aby jeho prsty nezachytila nijaká kamera v miestnosti, a žartom ju nazval svojím „plášťom moci“. Keď sa uprostred rozhovoru rozozvučal požiarny poplach, dlho sa nevedel zbaviť podozrenia, že ho niekto spustil zámerne. Bola to bežná skúška (obrázok~@fig:hongkong-ai).

#figure(
  placement: auto,
  image("../obrazky/ch33/33-11-hongkong-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Edward Snowden zadáva heslo pod prikrývkou v hongkonskom hoteli, pri ňom novinári. Laura Poitrasová v skutočnosti väčšinu času stála za kamerou. Ilustrácia vytvorená umelou inteligenciou],
) <fig:hongkong-ai>

Prvý článok vyšiel v _The Guardian_ 5.~júna 2013. Zverejnil tajný súdny príkaz, podľa ktorého musel telefónny operátor Verizon odovzdávať NSA každý deň záznamy o všetkých hovoroch svojich zákazníkov v Spojených štátoch. Na druhý deň napísali _The Guardian_ aj _The Washington Post_ o programe PRISM, cez ktorý NSA získavala e-maily, čety, fotografie a ďalší obsah priamo od veľkých internetových firiem: od Microsoftu od roku 2007, od Yahoo, Googlu, Facebooku, YouTubu, Skypu a AOL a od roku 2012 aj od firmy Apple (obrázok~@fig:prism). Snowden sa 9.~júna na vlastnú žiadosť predstavil vo videu, ktoré natočila Poitrasová. Povedal, že nechce žiť vo svete, kde sa zaznamenáva všetko, čo robí a hovorí.

#figure(
  placement: auto,
  image("../obrazky/ch33/33-05-prism.jpg", width: 80%),
  caption: [Snímka z prísne tajnej prezentácie NSA o programe PRISM, ktorú zverejnil Snowden. Vľavo sú poskytovatelia, od ktorých agentúra údaje dostávala (P1 Microsoft až PA Apple), uprostred druhy obsahu: e-maily, čety, hovory cez internet, videá a príspevky zo sociálnych sietí. Dokument: NSA, voľné dielo],
) <fig:prism>

Ďalšie články prichádzali celé mesiace a najviac zarážalo, ako sa jednotlivé programy dopĺňali. Čo NSA nezískala od firiem, zachytávala z káblov. Program, ktorý dokumenty nazývali Upstream, kopíroval prevádzku na optických linkách veľkých operátorov, podobne ako to Klein videl na Folsom Street. Britská GCHQ mala vlastný program Tempora, ktorý od konca roka 2011 zachytával prevádzku z vyše dvesto optických liniek, okrem iného z káblov vystupujúcich na breh v Cornwalle, a naraz z nich dokázal spracúvať asi päťdesiat. Obsah si ukladala na tri dni a údaje o spojeniach na tridsať, aby v nich mohli analytici spätne hľadať. Na hľadanie slúžil systém XKeyscore, do ktorého analytik zadával e-mailovú adresu, telefónne číslo či adresu počítača a dostával, čo o nich systém našiel. A program Bullrun mal za úlohu obísť šifrovanie, aj tým, že NSA nenápadne oslabovala šifrovacie štandardy a výrobky, ktorým ľudia verili. Šifrované správy, ktoré sa nedali prečítať hneď, sa uchovávali na neskôr.

V októbri 2013 nemecký týždenník _Der Spiegel_ napísal, že NSA odpočúvala mobilný telefón kancelárky Angely Merkelovej a podľa dokumentov sledovala telefóny tridsiatich piatich svetových politikov. Merkelová na summite v Bruseli povedala, že sa priatelia jednoducho nešpehujú. Interné dokumenty NSA pritom hovorili o cieli bez okolkov. Na jednej snímke stálo „zbierať všetko“ a strategický plán na roky 2012 až 2016 sľuboval údaje „od kohokoľvek, kedykoľvek a odkiaľkoľvek“.

== Metadáta

Prvý Snowdenov dokument, príkaz pre Verizon, sa netýkal toho, čo si ľudia hovoria. NSA podľa neho nedostávala nahrávky hovorov, ale len záznamy o nich: ktoré číslo volalo ktorému, kedy a ako dlho. Americkí politici sa preto hneď bránili, že nikto nikoho nepočúva. Zákon a súdy takéto záznamy dlho chránili menej ako obsah rozhovoru, pretože ich telefónna spoločnosť potrebuje na vyúčtovanie a zákazník jej ich teda dobrovoľne zveruje.

#co-by-ste-usudili[
  Máte pred sebou len záznamy hovorov jedného človeka za mesiac, bez jediného slova z obsahu. V utorok o 2.10 v noci volal na linku pre ľudí v kríze. O týždeň neskôr v jeden deň trikrát volal na číslo kliniky, ktorá robí testy na vážne choroby, a potom svojmu lekárovi a poisťovni. Vo štvrtok večer volal z mesta, kde nebýva, na číslo, na ktoré každý víkend volá z vlastného bytu. Čo by ste o ňom usúdili? A čo by ste usúdili, keby ste takéto záznamy mali o celom meste?
]

#pojem-box("metadáta", slovnik: [údaje o komunikácii, nie jej obsah: kto s kým, kedy, ako dlho, odkiaľ a z akého zariadenia komunikoval.])[
  Údaje o správe, nie samotná správa. Pri telefonáte sú to čísla volajúceho a volaného, čas a dĺžka hovoru a často aj vysielač, cez ktorý telefón práve komunikoval, a teda približná poloha. Pri e-maile odosielateľ, príjemcovia, čas a adresa počítača. Na rozdiel od obsahu sa dajú strojovo spracovať v obrovskom množstve a z ich súvislostí sa dá vyčítať, s kým sa človek stýka, kde býva, kde spí a čo robí. Obálka listu tiež nie je list, no kto si roky zapisuje všetky obálky, ktoré niekto dostal a poslal, vie o ňom veľmi veľa.
]

Bývalý riaditeľ NSA aj CIA Michael Hayden v apríli 2014 na verejnej debate na Univerzite Johnsa Hopkinsa priznal, že metadáta prezradia veľmi veľa, a dodal vetu, ktorú potom citovali noviny po celom svete: „Zabíjame ľudí na základe metadát.“ Hneď však pripomenul, že to nie je to, čo sa robí s metadátami, ktoré NSA zbiera o Američanoch.

O tom, či je hromadný zber záznamov o hovoroch zákonný, rozhodovali americké súdy roky. Odvolací súd v New Yorku v máji 2015 rozhodol, že zákon, na ktorý sa NSA odvolávala, jej taký zber nepovoľoval. V júni 2015 Kongres schválil zákon nazvaný USA Freedom Act, podľa ktorého záznamy ostávajú v rukách operátorov a služby si ich smú vyžiadať len na konkrétne čísla so súhlasom súdu. Odvolací súd v San Franciscu v septembri 2020 skonštatoval, že program bol nezákonný a možno aj protiústavný a že to, čo predstavitelia o programe verejne tvrdili, nezodpovedalo utajovaným dokumentom. Nezávislý vládny výbor pre súkromie a občianske slobody už v januári 2014 napísal, že nenašiel jediný prípad, v ktorom by program rozhodujúcim spôsobom pomohol odvrátiť hrozbu pre Spojené štáty.

Rakúsky študent práva Max Schrems sa na základe Snowdenových dokumentov sťažoval, že Facebook posiela jeho údaje do Spojených štátov, kde k nim má prístup NSA. Súdny dvor Európskej únie mu 6.~októbra 2015 dal za pravdu a zrušil rozhodnutie Európskej komisie, podľa ktorého sa údaje Európanov smeli voľne prenášať do Ameriky. Európsky súd pre ľudské práva v Štrasburgu v máji 2021 v spore britských organizácií vrátane Big Brother Watch rozhodol, že britský hromadný odposluch porušoval právo na súkromie, pretože ho nepovoľoval nezávislý orgán a chýbali mu záruky. Zároveň však dodal, že hromadný odposluch sám osebe zakázaný nie je, ak má štát dostatočné poistky.

#medzitym[
  Na Slovensku smú tajné služby aj polícia použiť odpočúvanie, skryté kamery či sledovanie elektronickej komunikácie len s predchádzajúcim písomným súhlasom sudcu, najviac na šesť mesiacov a s možnosťou predĺženia vždy o ďalších šesť. Upravuje to zákon z roku 2003 o ochrane pred odpočúvaním. Súhlas vydáva spravidla sudca krajského súdu a odvolať sa proti nemu nemožno. Prax ukazuje, kde je slabé miesto. Pri akcii Gorila z rokov 2005 a 2006 (kapitola~32) súd odpočúvanie povolil, v roku 2020 oba súhlasy zrušil a Európsky súd pre ľudské práva v roku 2021 rozhodol, že SIS mala pri akcii prakticky neobmedzenú moc. Čo smela s nahrávkami robiť po skončení odpočúvania a ako dlho ich smela uchovávať, upravovali len jej vlastné tajné predpisy, ktoré nikto zvonka nekontroloval. Sudca teda strážil vstup do bytu, ale nie to, čo sa s nahrávkami dialo potom.
]

== Čo zostalo

Keď novinári zistili, v ktorom hoteli Snowden býva, presťahoval sa a dva týždne sa skrýval u utečencov, ktorí v meste čakali na azyl. Americké ministerstvo spravodlivosti 21.~júna zverejnilo, že ho obvinilo z porušenia zákona o špionáži z roku 1917 a z krádeže vládneho majetku a na druhý deň mu úrady zrušili pas. Spolu so Sarah Harrisonovou z organizácie WikiLeaks potom 23.~júna 2013 nastúpil na pravidelnú linku Aeroflotu do Moskvy. Chcel pokračovať cez Havanu do Ekvádoru, no na letisku Šeremeťjevo zistil, že s neplatným pasom ďalej nepoletí. V tranzitnom priestore strávil tridsaťdeväť dní, kým mu Rusko 1.~augusta 2013 udelilo dočasný azyl. V septembri 2022 mu Vladimir Putin dekrétom priznal ruské občianstvo, v čase, keď Rusko viedlo vojnu proti Ukrajine a povolávalo mužov do armády.

Greenwald hovoril o deviatich až desiatich tisícoch dokumentov, ktoré dostali novinári. NSA odhadovala, že ich Snowden skopíroval päťdesiattisíc až dvestotisíc, a britské úrady len o britských dokumentoch hovorili najmenej ako o päťdesiatich ôsmich tisícoch. Úrady tvrdili, že odhalenia ohrozili ľudí a pomohli teroristom aj nepriateľským štátom. Clapper hovoril o obrovskej a vážnej škode, bývalý riaditeľ CIA Woolsey o tom, že ak by Snowdena odsúdili za vlastizradu, mal by visieť. Iní ho pokladajú za človeka, ktorý obetoval kariéru, domov aj slobodu, aby sa verejnosť dozvedela, čo sa robí v jej mene. Daniel Ellsberg, ktorý v roku 1971 vyniesol tajné dokumenty o vojne vo Vietname, označil jeho čin za najvýznamnejší únik v amerických dejinách.

#do-slovnika("oznamovateľ (whistleblower)")[zamestnanec, ktorý zverejní alebo oznámi nezákonné či škodlivé konanie vlastnej organizácie; v spravodajských službách naráža na povinnosť mlčanlivosti.]

Snowden sám seba nepokladá za špióna, ale za oznamovateľa, ktorý ukázal porušovanie zákona. Americké zákony však zamestnancom spravodajských služieb dávajú len jednu cestu, ako na nezákonnosti upozorniť: vnútri služby a v Kongrese. Snowden tvrdí, že by ho nikto nevypočul, a ako príklad uvádza ľudí, ktorí to skúsili pred ním a skončili pred súdom. Prezident Barack Obama v roku 2016 povedal, že mu milosť udeliť nemôže, kým sa Snowden nepostaví pred americký súd. Snowden by sa bol ochotný vrátiť, keby mohol pred porotou vysvetliť, prečo to urobil, no zákon o špionáži takú obhajobu nepripúšťa. Spor o to, či je zradca, alebo hrdina, sa preto nikdy nedostal pred súd.

#film-box("Citizenfour (2014)")[
  Dokumentárny film Laury Poitrasovej sa skladá najmä zo záznamov, ktoré natočila v hongkonskom hoteli v dňoch, keď Snowden odovzdával dokumenty a keď vychádzali prvé články. Premiéru mal 10.~októbra 2014 na filmovom festivale v New Yorku a vo februári 2015 dostal Oscara za najlepší dokumentárny film. Divák v ňom nevidí špionáž, ale niekoľko ľudí v hotelovej izbe, ktorí sa rozprávajú, píšu a čakajú. Práve preto pôsobí silnejšie ako väčšina hraných filmov: Snowden pod prikrývkou pri zadávaní hesla alebo pri požiarnom poplachu je skutočný človek v skutočnom strachu, a nie herec. Film je však aj súčasťou príbehu, ktorý rozpráva. Natočila ho jedna z hlavných postáv a treba to mať pri sledovaní na pamäti.
]

#film-box("Snowden (2016)")[
  Hraný film Olivera Stonea s Josephom Gordonom-Levittom v hlavnej úlohe rozpráva Snowdenov život od vojenského výcviku po Hongkong. Stone ho natáčal z veľkej časti v Mníchove, pretože sa obával, že by mu NSA v Amerike sťažovala prácu, a scény v hoteli Mira nakrúcal na skutočnom mieste. Snowden sa v ňom krátko objaví ako on sám. Film vychádza z dvoch kníh, z ktorých jednu napísal Snowdenov ruský advokát, a dramatizuje, čo dokumentárny film len naznačil. Pridáva scény, ktoré sa nedajú overiť, napríklad tú, v ktorej Snowden vynesie z budovy NSA pamäťovú kartu ukrytú v Rubikovej kocke. Stone stojí jednoznačne na Snowdenovej strane, a kto chce poznať aj druhú, musí ju hľadať inde.
]

Snowdenove dokumenty hromadné sledovanie nezrušili: pretrváva takmer všetko, čo opísali, a spojenectvo Päť očí funguje ďalej. Zmenilo sa však to, čo o ňom ľudia vedia. Internetové firmy začali šifrovať prenosy medzi svojimi dátovými centrami, ktorými podľa dokumentov tiekli údaje do rúk NSA bez ich vedomia, a šifrovanie správ od odosielateľa po príjemcu sa z výsady odborníkov stalo bežnou výbavou mobilných aplikácií. Súdy v Amerike aj v Európe po prvý raz rozhodovali o programoch, o ktorých existencii predtým nevedeli. A štáty, ktoré odpočúvanie dovtedy nepripúšťali, ho začali upravovať zákonmi. Británia napríklad v roku 2016 výslovne povolila hromadný odposluch, ktorý GCHQ dovtedy robila potichu.

Klein a Snowden sa nikdy nestretli, no ich príbehy sa dopĺňajú. Starší technik videl, ako sa svetlo kopíruje do zamknutej miestnosti, a nevedel dokázať, čo sa s ním deje. Mladší správca systémov videl, čo sa s ním deje, a ukázal to celému svetu za cenu domova. Obaja sa pritom pokúšali odpovedať na tú istú otázku, ktorú si Európsky parlament vybral za motto: kto bude strážiť strážcov, ak strážcovia sami rozhodujú, čo sa o nich verejnosť smie dozvedieť?

Všetky programy, ktoré Snowden odhalil, sa začali alebo rozšírili po jednom rannom útoku v septembri 2001 a ich obhajcovia sa naň odvolávali celé roky. Lenže práve útoky z 11.~septembra ukázali, že ani najväčšie uši sveta nestačia, ak nikto nespojí, čo počuli. NSA aj CIA mali pred útokom v rukách stopy, ktoré viedli k únoscom, a nedali ich dokopy. Ako sa to stalo a ako tie isté služby potom celé desaťročie hľadali muža, ktorý útok objednal, a napokon ho našli v Pakistane, je ďalší príbeh tejto knihy.

#na-cestach[
  Radómy stanice Menwith Hill vidno z ciest v okolí Harrogate v grófstve North Yorkshire a pri bráne základne sa dlhé roky schádzali na protesty odporcovia odpočúvania. Satelitné antény GCHQ Bude stoja na útesoch nad Atlantikom pri dedinke Morwenstow v Cornwalle, neďaleko turistického chodníka pozdĺž pobrežia. Budovu na Folsom Street 611 v San Franciscu možno vidieť len zvonka. Vo Fort Meade v Marylande, kde sídli NSA, sa dá navštíviť Národné kryptologické múzeum, o ktorom sme už písali v predchádzajúcich kapitolách.
]

#na-zamyslenie[
  Telefónny operátor, internetový obchod aj aplikácia v mobile o nás dnes zbierajú rovnaké metadáta, aké NSA získavala tajne, a my im ich dávame dobrovoľne výmenou za pohodlie. Prekáža vám viac, keď vaše údaje zbiera štát, ktorý ich má podľa zákona chrániť, alebo firma, ktorá na nich zarába? A zmenilo by sa niečo, keby ste vedeli, že si ich štát môže od firmy vyžiadať?
]

#zhrnutie[
  - Technik *Mark Klein* zistil, že AT&T od roku 2003 kopíruje svetlo z optických liniek vo svojej budove na Folsom Street v San Franciscu do zamknutej *miestnosti 641A*, kam smeli len ľudia preverení NSA. Žaloba, ktorú v roku 2006 podložil svojím vyhlásením, neuspela.
  - Dohodou *UKUSA* z 5.~marca 1946 sa Británia a USA, neskôr aj Kanada, Austrália a Nový Zéland, zaviazali deliť sa o výsledky odpočúvania. Spojenectvo sa volá *Päť očí*.
  - *Echelon* bol systém na zachytávanie satelitných prenosov. Európsky parlament v septembri 2001 potvrdil jeho existenciu a odporučil Európanom šifrovať.
  - *Edward Snowden* odovzdal v júni 2013 v Hongkongu novinárom tisíce dokumentov NSA. Odhalili hromadný zber záznamov o hovoroch, programy *PRISM*, *Upstream*, britský program *Tempora* a odpočúvanie spojeneckých politikov. Snowden od roku 2013 žije v Rusku.
  - *Metadáta* hovoria, kto s kým, kedy a odkiaľ komunikoval. Americké súdy v rokoch 2015 a 2020 uznali hromadný zber záznamov o hovoroch za nezákonný a Európsky súd pre ľudské práva v roku 2021 britský hromadný odposluch za porušenie práva na súkromie.
]
