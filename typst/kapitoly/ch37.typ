#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *
#import "ch37-schemy.typ": schema-stuxnet

= Kybernetické zbrane: od Stuxnetu po vojnu v sieti

#casova-os("digitálny vek")

#uvodna-scena[
  V júni 2010 bol programátor Sergej Ulasen na svadbe. Pracoval pre malú antivírusovú firmu VirusBlokAda v Minsku a o pár rokov skôr sa stal vedúcim tímu, ktorý vyvíjal jej antivírusový program. Hostina bola v plnom prúde, keď mu zavolal známy z Iránu, ktorý sa staral o počítače jedného z ich zákazníkov. Počítače sa mu neustále reštartovali a zamŕzali s chybovým hlásením na modrej obrazovke. Neboli to len staré stroje: to isté robili aj počítače, na ktoré práve nainštaloval čistý Windows. Ulasen strávil zvyšok večera pri telefóne, kým ostatní tancovali. Nijaký známy vírus to nevysvetľoval. Keď sa jeho tím na vec pozrel zblízka, našiel program, ktorý sa šíril cez USB kľúče, vydával sa za ovládač podpísaný certifikátmi dvoch známych tchajwanských firiem a zneužíval dieru vo Windowse, o ktorej Microsoft nevedel. VirusBlokAda vydala varovanie. Nikto ešte netušil, že program, na ktorý v ten večer upozornil telefonát zo svadby, je prvá známa zbraň, ktorá vo fyzickom svete ničí iba kódom.
]

#figure(
  placement: auto,
  image("../obrazky/ch37/37-10-svadba-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: programátor Sergej Ulasen telefonuje počas svadby so známym z Iránu, ktorému sa reštartujú počítače. Podoba je vymyslená a budova za oknom pripomína skôr moskovské výškové domy ako Minsk. Ilustrácia vytvorená umelou inteligenciou],
) <fig:svadba-ai>

Program dostal meno Stuxnet podľa slov, ktoré odborníci našli v jeho kóde. Ešte v lete 2010 sa ukázalo, že vôbec nejde o obyčajný vírus. Z počítačov, ktoré napadol, bolo podľa firmy Symantec šesťdesiat percent v Iráne. Na väčšine z nich neurobil nič. Hľadal jedinú vec: počítač s programom firmy Siemens na riadenie priemyselných strojov a za ním konkrétny druh riadiaceho automatu, ktorý ovláda motory s otáčkami, aké majú len plynové centrifúgy na obohacovanie uránu. Takéto centrifúgy mal Irán v podzemnom závode v Natanze.

Kto chcel dovtedy iránske centrifúgy poškodiť, potreboval sabotéra, pokazené súčiastky alebo bomby. Stuxnet to dokázal bez výbuchu, a aby sme pochopili ako, musíme sa pozrieť tam, kam bežný používateľ počítača nikdy nenazrie: do riadiacich automatov, ktoré v továrňach a elektrárňach otvárajú ventily a menia otáčky motorov. Po Stuxnete sa objavili ďalšie programy, ktoré nekradli údaje, ale mazali disky, vypínali rozvodne a šifrovali súbory, a dostali sa do rúk vojenských rozviedok aj zločincov, ktorým išlo len o výkupné. Jeden taký útok zasiahol v januári 2025 aj slovenský kataster.

#minitoc

== Červ z Bieloruska

Stuxnet bol na počítačový vírus obrovský a nezvyčajne prepracovaný. Odborníci ho zaradili medzi červy, teda programy, ktoré sa samy šíria z počítača na počítač. Mal asi pol megabajtu a využíval štyri rôzne diery vo Windowse, o ktorých výrobca nevedel, takzvané nulté dni, ktoré sme spoznali v predchádzajúcej kapitole. Pre zločincov, ktorí na nich zarábajú, je už jediný nultý deň cenný tovar a štyri naraz v jednom programe nikto predtým nevidel. Jedna z dier dovolila programu spustiť sa už vtedy, keď si niekto v Prieskumníkovi Windowsu len prezrel obsah USB kľúča. Kľúč bol dôležitý, pretože závod v Natanze nebol pripojený na internet. Program sa doň musel dostať v niečom vrecku.

Ovládače, ktorými sa Stuxnet ukrýval v systéme, mal podpísané digitálnymi certifikátmi dvoch tchajwanských firiem, JMicron a Realtek. Certifikáty niekto ukradol, aby Windows programu dôveroval ako legitímnemu ovládaču. Stuxnet sa navyše šíril opatrne. Každý nakazený USB kľúč smel nakaziť najviac tri počítače a potom sa z neho červ odstránil. Tam, kde Stuxnet nenašiel program Siemens, neurobil nič. Nosil v sebe aj dátum 24.~júna 2012, keď sa mal sám vymazať. Jeden z odborníkov to nazval prácou ostreľovača: útočníci sa veľmi snažili, aby zasiahli len svoj cieľ.

Že cieľom sú centrifúgy, zistil v septembri 2010 nemecký odborník na priemyselné riadenie Ralph Langner. Jeho tím rozobral časť Stuxnetu, ktorá sa týkala automatov Siemens, a pochopil, že program nekradne údaje, ale chce niečo zničiť. Langner to povedal verejne a vyslovil podozrenie, že za ním stoja štáty, ktoré chcú zabrániť Iránu, aby získal jadrovú zbraň.

#do-slovnika("SCADA")[pozri heslo PLC a SCADA.]
#pojem-box("PLC a SCADA", slovnik: [PLC (programovateľný logický automat): malý odolný počítač, ktorý riadi stroje v továrni, napríklad motory, ventily a čerpadlá; SCADA: systém, ktorým operátori na obrazovkách sledujú a riadia celý technologický proces.])[
  Továreň, elektráreň či vodáreň neriadi bežný počítač, ale programovateľné automaty, označované skratkou PLC. Automat je odolný počítač v rozvádzači, ktorý v nekonečnom cykle číta vstupy zo snímačov, vyhodnocuje ich podľa programu a nastavuje výstupy, napríklad otvára ventil alebo mení otáčky motora. Program doň nahráva inžinier zo svojho počítača cez špeciálny softvér, pri automatoch Siemens je to Step 7. Nad automatmi je systém SCADA, ktorý zbiera ich hodnoty a ukazuje ich operátorom na obrazovkách, aby mohli dohliadať na celý proces.
]

#co-by-ste-usudili[
  Ste inžinier v Natanze v roku 2009. Centrifúgy sa kazia častejšie ako kedykoľvek predtým, a vždy inak. Hľadáte výrobné chyby, preverujete kvalitu dodaných súčiastok aj zručnosť technikov. Na obrazovkách však vidíte, že otáčky aj tlaky sú celý čas v norme, a automaty, ktoré ste si dali skontrolovať, obsahujú presne ten program, ktorý ste do nich nahrali. Čo by ste začali podozrievať ako prvé a ako by ste svoje podozrenie overili, keď nemôžete veriť vlastným prístrojom?
]

#figure(
  placement: auto,
  image("../obrazky/ch37/37-01-s7-300.jpg", width: 80%),
  caption: [Automat Siemens SIMATIC S7-300 s procesorom CPU 319-3 PN/DP a modulmi vstupov a výstupov. Stuxnet útočil na automaty tohto radu s procesorom S7-315, ktoré riadili motory centrifúg. Foto: Ulli1105, CC~BY-SA~2.5],
) <fig:s7>

== Olympijské hry

V júni 2012 napísal _The New York Times_ s odvolaním na amerických predstaviteľov, že Stuxnet bol súčasťou tajnej operácie s krycím názvom Olympic Games (Olympijské hry). Pripravila ju americká Národná bezpečnostná agentúra so spojencami z Izraela, schválil ju prezident George W. Bush a pokračoval v nej prezident Barack Obama. Ani jedna vláda to oficiálne nepotvrdila. Svetu sa tak ukázal plán, ktorý mal spomaliť iránsky jadrový program bez bômb a bez vojakov, a pritom tak nenápadne, aby to Iránci čo najdlhšie pokladali za technické poruchy.

Ako to dosiahli, je dnes známe do veľkých podrobností, pretože Stuxnet rozobrali analytici zo Symantecu, z Langnerovej firmy a z ďalších laboratórií. Útok mal tri vrstvy. Prvou bol Windows, cez ktorý sa program dostal na počítače v závode. Druhou boli programy Step 7 a WinCC od Siemensu, ktorými technici programovali automaty a sledovali proces. Treťou boli samotné automaty Siemens S7 (obrázok~@fig:s7). Kto pracoval s automatmi, ocení, kam útočníci mierili. Stuxnet nenapadol automat cez dieru v jeho firmvéri, ale vkliesnil sa medzi inžiniera a automat.

#ako-to-funguje[
  Softvér Step 7 komunikuje s automatom cez knižnicu s7otbxdx.dll (obrázok~@fig:stuxnet). Stuxnet ju na napadnutom počítači premenoval na s7otbxsx.dll a pod pôvodným menom vložil vlastnú, ktorá všetky príkazy posielala ďalej, no niektoré cestou menila. Cez túto knižnicu nahral Stuxnet do automatu vlastné bloky kódu, ktoré sa spúšťali na samom začiatku hlavného cyklu automatu (blok OB1), a podľa rozboru Symantecu nakazil aj blok OB35, ktorý systém spúšťa každých 100~milisekúnd. Keď sa technik pokúsil prečítať, čo v automate je, knižnica mu ukázala pôvodný, čistý kód. Klamal teda počítač, nie automat. Kto by automat načítal z nového, čistého notebooku, cudzie bloky by v ňom uvidel. Bol to prvý známy program, ktorý sa takto ukrýval priamo v automate. Útočný kód zisťoval, či sú na zbernici Profibus pripojené frekvenčné meniče od fínskej firmy Vacon alebo iránskej Fararo Paya a či ženú motory s frekvenciou medzi 807 a 1~210 hertzmi. Takou rýchlosťou sa v priemysle točí máloktorý stroj, plynové centrifúgy však áno. Ak všetko súhlasilo, Stuxnet raz za čas na štvrťhodinu zvýšil frekvenciu z bežných asi 1~064 hertzov na 1~410 a o mesiac neskôr centrifúgy takmer zastavil a nechal ich päťdesiat minút točiť sa veľmi pomaly. Pri prekročení otáčok rastie odstredivá sila na rotor so štvorcom rýchlosti a pri 1~410 hertzoch bola o tri štvrtiny väčšia ako bežne. Pri spomaľovaní zasa rotory prechádzajú takzvanými kritickými otáčkami, pri ktorých sa rozkmitajú. Hliníkové rúrky sa tým namáhajú tak, že sa poškodia alebo prasknú. Pôvodný program automatu bol počas útoku pozastavený a hodnoty, ktoré posielal na obrazovky, sa nemenili, takže operátori nevideli nič neobvyklé.
]

#figure(
  context scale(118%, reflow: true, schema-stuxnet(states.colors.get().primary)),
  caption: [Ako Stuxnet ovládol automat S7-315, ktorý riadil motory centrifúg. Zjednodušené podľa rozborov Symantecu a Ralpha Langnera. Vlastná schéma],
) <fig:stuxnet>

Langner v roku 2013 ukázal, že existovala aj staršia verzia Stuxnetu, ktorá útočila inak. Mierila na väčší automat S7-417, ktorý riadil ventily a snímače tlaku kaskád centrifúg. Uzavrela ventily na odvode plynu a tlak v centrifúgach rástol. Aby si to nikto nevšimol, zaznamenala vopred dvadsaťjeden sekúnd normálnych hodnôt zo snímačov a tie potom operátorom aj bezpečnostnému systému prehrávala stále dookola. Bola to digitálna obdoba starého triku z filmov o lúpežiach, kde strážnik sleduje na monitore nahrávku prázdnej chodby. Okolo roku 2009 útočníci podľa Langnera prešli na novšiu verziu, ktorá menila otáčky a šírila sa agresívnejšie, a tá sa napokon dostala aj mimo Iránu.

#karta-pristroja(
  [Stuxnet],
  krajina: [podľa amerických predstaviteľov USA a Izrael; oficiálne to nepotvrdil nikto],
  autor: [neznámi programátori, podľa _The New York Times_ NSA a izraelskí partneri],
  pouzivany: [najneskôr od roku 2007 (staršia verzia) do roku 2010 v závode na obohacovanie uránu v Natanze],
  rozmery: [program s veľkosťou asi pol megabajtu, napísaný vo viacerých programovacích jazykoch],
  napajanie: [počítače s Windowsom a automaty Siemens S7-315 a S7-417],
  dosah: [šíril sa cez USB kľúče a vnútorné siete, nakazil vyše stotisíc počítačov po celom svete, najviac v Iráne],
  odhalenie: [jún 2010, vďaka počítačom iránskeho zákazníka bieloruskej firmy VirusBlokAda],
)

Podľa _The Washington Post_ zaznamenali kamery Medzinárodnej agentúry pre atómovú energiu, že Iránci v období, keď mal byť Stuxnet v Natanze aktívny, náhle demontovali a vyniesli deväťsto až tisíc centrifúg. Prezident Mahmúd Ahmadínežád 29.~novembra 2010 prvý raz priznal, že nepriatelia „spôsobili problémy obmedzenému počtu našich centrifúg softvérom, ktorý nainštalovali do elektronických súčastí“.

#mytus[
  O Stuxnete sa často píše, že zastavil iránsky jadrový program. Tak to nebolo. Iránci poškodené centrifúgy rýchlo nahradili zo zásob a podľa rozboru Federácie amerických vedcov kapacita obohacovania v Iráne v roku 2010 dokonca vzrástla. Ralph Langner, ktorý Stuxnet poznal najlepšie, odhadol, že program spomalil iránske obohacovanie asi o dva roky, a opísal ho ako zbraň s malým účinkom, ktorej cieľom bolo skrátiť životnosť centrifúg, nie zničiť závod.
]

== Zbraň, ktorá sa vráti

Bomba po výbuchu zmizne. Kybernetická zbraň zostane na cudzích počítačoch a ktokoľvek si ju môže rozobrať a naučiť sa z nej. Langner to po rokoch zhrnul tak, že šíritelia jadrových zbraní prichádzajú a odchádzajú, no kybernetická vojna tu zostane. O dva roky po odhalení Stuxnetu, 15.~augusta 2012, začal program nazvaný Shamoon prepisovať disky vyše tridsiatich tisíc počítačov saudskoarabskej ropnej spoločnosti Aramco a namiesto súborov na nich zostal útržok fotografie horiacej americkej vlajky. Firma ich obnovovala viac ako týždeň a k útoku sa prihlásila neznáma skupina, ktorá sa nazývala Ostrý meč spravodlivosti. Podľa _The New York Times_ ho však americkí predstavitelia v októbri 2012 pripísali Iránu, ktorý tak podľa nich odpovedal na útoky proti svojmu jadrovému programu a ropnému priemyslu; dôkazy nezverejnili.

Ešte zreteľnejšie sa táto lekcia ukázala o niekoľko rokov neskôr. V auguste 2016 sa na internete ozvala skupina, ktorá si hovorila Shadow Brokers, a začala zverejňovať hackerské nástroje skupiny, ktorú bezpečnostné firmy nazvali Equation Group a ktorú pokladali za súčasť americkej NSA. V apríli 2017 zverejnila aj nástroj EternalBlue, ktorý zneužíval dieru v spôsobe, akým si počítače s Windowsom zdieľajú súbory. Microsoft dieru opravil už v marci, no mnohé počítače aktualizáciu nemali. O mesiac neskôr, 12.~mája 2017, sa po svete rozšíril vydieračský program (ransomvér) WannaCry, ktorý cez EternalBlue preskakoval z počítača na počítač, šifroval súbory a žiadal výkupné v bitcoinoch. Podľa odhadov napadol vyše tristotisíc počítačov po celom svete, medzi nimi aj počítače nemocníc britskej štátnej zdravotnej služby v Anglicku a Škótsku. Zastavil ho britský výskumník Marcus Hutchins, ktorý v kóde našiel adresu internetovej domény, ktorú nikto nevlastnil. Keď ju zaregistroval, program sa prestal šíriť. Vláda USA v decembri 2017 obvinila z útoku Severnú Kóreu.

#do-slovnika("ransomvér")[vydieračský program, ktorý zašifruje súbory na napadnutých počítačoch a za ich odomknutie žiada výkupné, najčastejšie v kryptomene.]

== Tma na Ukrajine

V stredu 23.~decembra 2015 sedeli dispečeri ukrajinskej distribučnej spoločnosti Prykarpattjaoblenerho v Ivano-Frankivsku pri počítačoch a sledovali, ako sa im kurzory myší samy pohybujú po obrazovkách. Niekto na diaľku klikal na rozvodne v ich riadiacom systéme a jednu po druhej vypínal (obrázok~@fig:ukrajina-ai). Tridsať rozvodní prestalo dodávať prúd a asi dvestotridsaťtisíc ľudí zostalo na jednu až šesť hodín bez elektriny. Útok v menšom rozsahu zasiahol v tom istom čase aj dve ďalšie distribučné spoločnosti, Černivcioblenerho a Kyjivoblenerho. Útočníci zároveň zničili súbory na serveroch, vyradili záložné napájanie dispečingu a zahltili telefonickú linku pre zákazníkov, aby sa ľudia nemohli dozvedieť, čo sa deje. Do siete sa dostali o mesiace skôr cez e-maily s nakazenými prílohami. Bol to prvý verejne potvrdený prípad, keď kybernetický útok vypol elektrickú sieť.

#figure(
  placement: auto,
  image("../obrazky/ch37/37-11-ukrajina-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: dispečer ukrajinskej distribučnej siete sleduje 23.~decembra 2015, ako útočníci na jeho obrazovke vypínajú rozvodne. Obrazovka aj miestnosť sú vymyslené. Ilustrácia vytvorená umelou inteligenciou],
) <fig:ukrajina-ai>

Za útokom stála podľa bezpečnostných firiem a neskôr aj podľa americkej vlády skupina, ktorej výskumníci hovoria Sandworm a ktorá patrí k jednotke 74455 ruskej vojenskej rozviedky GRU. O rok neskôr, v decembri 2016, vypla na hodinu prúd asi pätine Kyjeva, tentoraz programom, ktorý sám ovládal rozvodne cez ich priemyselné protokoly, bez klikania myšou.

Najväčšiu škodu však spôsobila v júni 2017. Deň pred ukrajinským Dňom ústavy, 27.~júna, sa cez aktualizáciu účtovného programu M.E.Doc, ktorý používala väčšina firiem v krajine, rozšíril program nazvaný NotPetya. Vydával sa za vydieračský, no súbory šifroval tak, že sa nedali obnoviť ani po zaplatení. Na šírenie používal aj EternalBlue. Za pár hodín ochromil ukrajinské ministerstvá, banky, letisko, železnice aj monitorovanie radiácie v Černobyle a cez pobočky na Ukrajine sa dostal do nadnárodných firiem po celom svete. Biely dom ho vo februári 2018 pripísal ruskej armáde a nazval najničivejším a najnákladnejším kybernetickým útokom v dejinách. V októbri 2020 obvinilo americké ministerstvo spravodlivosti šesť dôstojníkov jednotky 74455 z útokov na Ukrajinu, na olympijské hry v Pjongčangu a z ďalších akcií.

#na-cestach[
  Závod na obohacovanie uránu leží pri meste Natanz v strednom Iráne a jeho podzemné haly sú pre verejnosť nedostupné. Ivano-Frankivsk je univerzitné mesto pri Karpatoch na západe Ukrajiny. V Minsku sídlila firma VirusBlokAda, ktorá Stuxnet objavila.
]

== Vojna v sieti

Ráno 24.~februára 2022, hodinu predtým, ako ruské vojská prekročili ukrajinské hranice, prestali fungovať desaťtisíce satelitných modemov siete KA-SAT americkej firmy Viasat. Útočníci do nich nahrali program, ktorý vymazal ich pamäť, a modemy sa už nezapli. Útok zasiahol tisíce ukrajinských zákazníkov, ale aj desaťtisíce ďalších v Európe. V Nemecku stratil výrobca Enercon na týždne možnosť na diaľku sledovať a ovládať takmer šesťtisíc veterných turbín, ktoré mali modemy tejto siete. Európska únia, Spojené kráľovstvo a Spojené štáty v máji 2022 útok spoločne pripísali Rusku. Ukázalo sa, že kybernetická zbraň použitá vo vojne nerešpektuje hranice frontu.

Hranica medzi vojnou a zločinom je v kybernetickom svete nejasná. V máji 2021 napadla zločinecká skupina DarkSide vydieračským programom americkú firmu Colonial Pipeline, ktorej potrubie privádza benzín a letecké palivo z Texasu na juhovýchod USA. Útočníci zasiahli najmä systém na fakturáciu, čerpadlá fungovali ďalej, no firma zastavila celé potrubie, pretože nemohla zákazníkom účtovať dodávky. Ľudia v panike kupovali benzín do zásoby, na čerpacích staniciach v niekoľkých štátoch chýbalo palivo a firma zaplatila výkupné. Útočníkom nešlo o vojnu, ale o peniaze, a predsa ochromili kus amerického hospodárstva tak, ako by to chcela akákoľvek armáda.

#medzitym[
  Na Slovensku zažili ľudia následky kybernetického útoku v januári 2025. Úrad geodézie, kartografie a katastra oznámil, že v nedeľu 5.~januára ráno zistil útok vydieračským programom na svoj informačný systém. Úrad musel odstaviť všetky systémy katastra, katastrálne odbory zostali zatvorené a ľudia nemohli dať zapísať predaj nehnuteľnosti do katastra ani čerpať hypotéky. Ministerstvo vnútra potvrdilo, že išlo o rozsiahly útok zo zahraničia, a vec vyšetruje polícia. Predseda úradu uviedol, že útok nezasiahol nijaký právny vzťah ani vlastníctvo nehnuteľností. Služby katastra sa potom niekoľko týždňov postupne obnovovali a Národný bezpečnostný úrad zaradil útok medzi najvážnejšie kybernetické incidenty roka. Kto za ním stál, sa stalo politickou otázkou: niektorí politici tvrdili, že útok prišiel z Ukrajiny, čo ukrajinské veľvyslanectvo poprelo, a polícia páchateľa k uzávierke tejto knihy nepomenovala.
]

== Čo je kybernetická zbraň

Stuxnet, NotPetya aj útok na Viasat majú spoločné to, čo ich odlišuje od bômb. Kto ich použil, sa takmer nikdy nedá dokázať tak, ako sa dá dokázať, odkiaľ priletela raketa. Útočníci používajú cudzie servery, kradnuté certifikáty a niekedy aj falošné stopy. Pri útoku na zimné olympijské hry v Pjongčangu v roku 2018 vložili do programu kúsky kódu, ktoré mali ukazovať na čínskych a severokórejských hackerov. Štáty preto útočníkov menujú verejne až po mesiacoch alebo rokoch, väčšinou spoločne so spojencami, a často bez toho, aby ukázali dôkazy. A útočníci, ktorých obvinia, sedia doma, kam ich nikto nevydá.

Pre kybernetické zbrane navyše zatiaľ neplatia pravidlá, aké platia pre iné zbrane. Nie je jasné, kedy je kybernetický útok vojnovým aktom, ktorý oprávňuje odpovedať silou, a štáty sa na tom nevedia zhodnúť. Kto vyrába kybernetické zbrane, musí rátať s tým, že jedného dňa zasiahnu jeho vlastné nemocnice a elektrárne.

#film-box("Zero Days (2016)")[
  Dokumentárny film Alexa Gibneyho rekonštruuje príbeh Stuxnetu od objavenia po rozbor a pýta sa, kto ho vypustil a prečo. Hovoria v ňom odborníci zo Symantecu a ďalších firiem, novinár _The New York Times_ David Sanger aj bývalí americkí predstavitelia, ktorí však o tajnej operácii smú povedať len málo. Film končí úvahou o tom, že po Stuxnete svet nemá pravidlá pre vojnu v sieti. Podobnú tému spracúva v podobe thrilleru aj seriál Netflixu _Zero Day_ (Nultý deň, 2025), v ktorom Robert De Niro hrá bývalého prezidenta, ktorý vedie komisiu vyšetrujúcu ničivý kybernetický útok na Ameriku. Útok v seriáli je vymyslený a jeho následky sú oveľa dramatickejšie ako pri skutočných útokoch. Stuxnet je skutočný a jeho následky boli tichšie.
]

Útočníkov v sieti však neodhaľujú len tajné služby. Stuxnet rozlúštili bezpečnostné firmy a nemecký odborník na automaty a stopy Sandwormu skladali roky súkromní výskumníci, ktorí porovnávali kúsky kódu, adresy serverov a časy útokov. Rovnakú metódu dnes používajú novinári a nadšenci, ktorí z verejne dostupných fotografií, máp a záznamov z internetu zisťujú, kto zostrelil lietadlo alebo kto otrávil disidenta.

#na-zamyslenie[
  Stuxnet ničil len stroje v jednom závode, nikoho nezabil a možno odvrátil vojnu, ktorú by inak viedli bombardéry. Zároveň však ukázal celému svetu, ako sa dajú programom ničiť stroje, a jeho nástupcovia potom vypínali prúd a ochromili nemocnice aj firmy. Je kybernetická zbraň humánnejšia ako bomba, ak sa dá namieriť presne, alebo nebezpečnejšia, pretože sa po použití nedá vziať späť?
]

#zhrnutie[
  - *Stuxnet*, objavený v júni 2010 bieloruskou firmou VirusBlokAda, bol prvý známy program, ktorý ničil stroje vo fyzickom svete. Šíril sa cez USB kľúče, využíval štyri nulté dni vo Windowse a cez softvér Step 7 ovládol automaty *Siemens S7*, ktoré riadili centrifúgy v iránskom *Natanze*.
  - Podľa *The New York Times* bol súčasťou americko-izraelskej operácie *Olympijské hry*. Tým, že menil otáčky a operátorom ukazoval normálne hodnoty, poškodil asi tisíc centrifúg, iránsky program však nezastavil.
  - Nástroje pripisované NSA, ktoré zverejnila skupina *Shadow Brokers*, použil v máji 2017 vydieračský program *WannaCry*, ktorý USA pripísali Severnej Kórei.
  - Skupina *Sandworm*, ktorú USA a ich spojenci pripisujú ruskej GRU, vypla v decembri 2015 a 2016 na Ukrajine prúd a v júni 2017 rozšírila *NotPetya*, čo bol najničivejší kybernetický útok dovtedy.
  - Útok na satelitnú sieť *Viasat* 24. februára 2022 vyradil aj nemecké veterné turbíny. Na Slovensku útok vydieračským programom v januári 2025 na týždne ochromil *kataster*.
]
