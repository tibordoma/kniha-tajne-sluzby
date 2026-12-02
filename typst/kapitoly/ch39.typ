#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *
#import "ch39-schemy.typ": schema-pavucina

= Ukrajina: vojna rozviedok

#casova-os("digitálny vek")

#uvodna-scena[
  Olenegorsk je mestečko na polostrove Kola, za polárnym kruhom, kde v júni slnko nezapadá ani o polnoci. Neďaleko od neho leží letecká základňa Olenja, odkiaľ štartujú ruské strategické bombardéry Tu-95, obrovské vrtuľové stroje, ktorých prvá verzia vzlietla v 50. rokoch a ktoré v tretej zime vojny niesli riadené strely na ukrajinské mestá. V máji 2025 ich tam podľa satelitných snímok stálo viac ako zvyčajne. Základňu delí od Ukrajiny takmer dvetisíc kilometrov a útok odtiaľ sa zdal nemožný. Na čerpacej stanici pri ceste neďaleko základne zastal 1.~júna 2025 nákladiak. Na korbe viezol drevené prenosné domčeky, aké sa v Rusku bežne prevážajú na stavby a do záhradných osád. Šoférovi niekto telefonicky povedal, kde má zastaviť. Po chvíli sa strechy domčekov samy zdvihli a spod nich jeden za druhým vyleteli malé čierne drony. Zamierili k základni. O niekoľko minút neskôr stúpali nad stojiskami Olenje čierne stĺpy dymu.
]

#figure(
  placement: auto,
  image("../obrazky/ch39/39-10-olenja-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: nákladiak s drevenými domčekmi na čerpacej stanici na severe Ruska 1.~júna 2025. Skutočné drony boli malé čierne kvadrokoptéry, ktoré piloti riadili na diaľku. Ilustrácia vytvorená umelou inteligenciou],
) <fig:olenja-ai>

V ten istý deň zaútočili drony z podobných nákladiakov na ďalšie štyri ruské letecké základne, od Ivanova a Riazane pri Moskve po Amurskú oblasť na Ďalekom východe. Ukrajinská bezpečnostná služba SBU, ktorá akciu pripravovala vyše roka priamo na ruskom území, ju nazvala operáciou Pavučina (ukrajinsky Pavutyna). Bola to jedna z najodvážnejších tajných operácií od čias studenej vojny a zároveň výsledok vojny, v ktorej tajné služby hrajú od prvého dňa takú veľkú úlohu ako azda nikdy predtým.

Aby drony vôbec doleteli k bombardérom tisíce kilometrov od frontu (mapa~@map:pavucina), bolo treba najprv nájsť sklad, založiť firmu, kúpiť nákladiaky a najať šoférov, a to všetko na území štátu, s ktorým je Ukrajina vo vojne. Takú prípravu by poznal každý vyzvedač zo starších kapitol tejto knihy, nové sú len nástroje. Do tejto vojny sa však tajné služby zapojili skôr, než sa začalo strieľať.

#mapa(
  image("../obrazky/ch39/39-01-mapa-pavucina.svg", width: 100%),
  [Operácia Pavučina 1.~júna 2025: zo skladu v Čeľabinsku odišli nákladiaky s dronmi k piatim leteckým základniam. Útok na Ukrainku zlyhal, na Ďagilevo nezasiahol nijaké lietadlo. Cesty nákladiakov sú len schematické. Krym je zakreslený ako súčasť Ukrajiny. Podklad: Natural Earth, voľné dielo],
  placement: auto,
) <map:pavucina>

#minitoc

== Varovanie, ktoré zverejnili

Začiatkom novembra 2021 priletel do Moskvy riaditeľ CIA William Burns (obrázok~@fig:burns). Bývalý diplomat, ktorý bol v rokoch 2005 až 2008 americkým veľvyslancom v Moskve a hovorí po rusky, sa 2. a 3.~novembra spolu s veľvyslancom Johnom Sullivanom stretol s Putinovým bezpečnostným poradcom Nikolajom Patruševom. Prišiel mu povedať, že Spojené štáty vedia o ruských plánoch invázie na Ukrajinu a že ak sa Rusko k nej odhodlá, Západ odpovie tvrdo. To, že sa pri ukrajinskej hranici zhromažďujú ruské vojská, ukazovali vtedy už aj komerčné satelitné snímky.

#figure(
  placement: auto,
  image("../obrazky/ch39/39-03-burns.jpg", width: 42%),
  caption: [William J. Burns, riaditeľ CIA v rokoch 2021 – 2025, na oficiálnom portréte. Foto: CIA, voľné dielo],
) <fig:burns>

Potom Washington a Londýn urobili to, čo tajné služby robia len výnimočne, a začali verejne hovoriť, čo vedia. V decembri sa v amerických novinách objavil odhad, podľa ktorého môže Rusko pri hranici sústrediť vyše stosedemdesiatpäťtisíc vojakov. O mesiac neskôr britské ministerstvo zahraničných vecí oznámilo, že Moskva chystá v Kyjeve proruskú vládu, a menovalo aj bývalého ukrajinského poslanca Jevhena Murajeva, ktorý ju mal viesť. Začiatkom februára americká vláda varovala, že Rusko pripravuje falošné video údajného ukrajinského útoku s hercami a mŕtvolami, ktoré malo poslúžiť ako zámienka na vojnu. Moskva všetko popierala a Murajev britské tvrdenie nazval nezmyslom. Šesť dní pred inváziou prezident Joe Biden vyhlásil, že je presvedčený, že sa Putin rozhodol zaútočiť.

#do-slovnika("prebunking")[pozri heslo vopred vyvrátená lož (prebunking).]
#do-slovnika("vopred vyvrátená lož (prebunking)")[zverejnenie klamstva či zámienky, ktoré protivník iba chystá, skôr než ich použije, aby im už nikto neuveril.]

Zverejňovanie malo jasný cieľ. Ak svet vopred vie, že Rusko chystá zámienku, zámienka stratí cenu, a ak vie, kde stoja vojská, invázia neprekvapí. Služby tým riskovali, že Rusi zistia, odkiaľ informácie pochádzajú, a zdroj zatvoria. V tomto prípade vlády usúdili, že varovanie má väčšiu cenu ako zdroj. Odborníci tomu hovoria _prebunking_, vyvrátenie lži vopred.

#figure(
  placement: auto,
  image("../obrazky/ch39/39-11-analytici-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: analytici v zime 2022 porovnávajú satelitné snímky vojenských táborov pri hranici. Ilustrácia vytvorená umelou inteligenciou],
) <fig:analytici-ai>

Ukrajinský minister obrany Oleksij Reznikov americký odhad spochybňoval s tým, že na dobytie Ukrajiny by stosedemdesiatpäťtisíc vojakov nestačilo, a ukrajinská vláda vyzývala, aby sa nešírila panika. Pochybovali aj niektorí spojenci. Francúzska vojenská rozviedka podľa francúzskych médií odhadovala, že Rusko nezaútočí, a jej šéf, generál Éric Vidaud, musel koncom marca 2022, sedem mesiacov po nástupe, z funkcie odísť. Šéf nemeckej spravodajskej služby BND Bruno Kahl bol práve na Ukrajine, keď sa invázia začala, a podľa nemeckého časopisu _Focus_ ho domov dva dni viezli po zemi príslušníci špeciálnych jednotiek, pretože vzdušný priestor bol zatvorený. Rozdiel nebol v tom, kto mal lepšie satelity. Američania a Briti vychádzali z toho, čo Rusko pripravovalo, kým v Paríži a Berlíne zvažovali, či by sa invázia Kremľu oplatila, a vychádzalo im, že nie. Putin však neuvažoval tak, ako by na jeho mieste uvažovali oni.

== Výsadok v Hostomeli

Ráno 24.~februára 2022 priletelo z Bieloruska dvadsať až tridsať ruských vrtuľníkov a vysadilo dvesto až tristo výsadkárov na letisko Antonov v Hostomeli na severozápadnom okraji Kyjeva. Letisko s dlhou dráhou, kde mal domov najväčšie lietadlo sveta An-225 Mrija, malo slúžiť ako brána. Výsadkári ho mali obsadiť a udržať, kým na ňom nepristanú transportné lietadlá s ďalšími vojakmi a technikou, a z Hostomeľa sa potom malo postupovať do hlavného mesta. Letisko bránilo asi tristo príslušníkov Národnej gardy. Výsadkári ho napokon obsadili, dráhu však ostreľovalo ukrajinské delostrelectvo a transportné lietadlá na ňu nemohli pristáť. Mrija zhorela v hangári a v apríli, keď sa ruské vojská od Kyjeva stiahli, sa letisko vrátilo Ukrajine.

Výsadok, ktorý mal niekoľko dní držať letisko bez posíl, dával zmysel len vtedy, ak sa Ukrajina nebude dlho brániť. S tým rátal celý plán, a ak by sa naplnil, mohla by v Kyjeve vzniknúť vláda, o akej hovorili Briti v januári. Na Ukrajinu sa vo FSB sústreďovalo takzvané piate oddelenie, služba pre operatívne informácie a medzinárodné vzťahy. Denník _The Washington Post_ v auguste 2022 napísal, že toto oddelenie roky platilo na Ukrajine informátorov a politikov a pred inváziou Kremľu hlásilo, že odpor bude slabý. Jeho prameňmi však boli ukrajinskí a západní spravodajskí činitelia, teda protivníci FSB, ktorí mali dôvod opisovať ju ako skorumpovanú a neschopnú, kým FSB sama o svojich hláseniach mlčí. Ako opatrne treba brať aj správy o nej, ukázal prípad šéfa piateho oddelenia, generála Sergeja Besedu. Ruský novinár Andrej Soldatov v marci 2022 napísal, že je v domácom väzení, no nepotvrdil to Kremeľ ani americkí predstavitelia a Beseda zostal na čele oddelenia až do roku 2024. Že ruský plán stál na mylnom obraze Ukrajiny, ukazuje sám výsadok v Hostomeli. Kto ten obraz Kremľu namaľoval, vieme zatiaľ len od jeho protivníkov.

Aj na ukrajinskej strane sa ukázalo, že protivník mal v službách svojich ľudí. V júli 2022 prezident Volodymyr Zelenskyj pozastavil výkon funkcie šéfovi SBU Ivanovi Bakanovovi, svojmu priateľovi z detstva, a o dva dni ho parlament odvolal. Zelenskyj vtedy hovoril o stovkách trestných konaní pre vlastizradu a spoluprácu s nepriateľom proti príslušníkom bezpečnostných zložiek a prokurátorom a o desiatkach zamestnancov SBU a prokuratúry, ktorí na okupovanom území pracovali pre Rusko. Výsledky vyšetrovania Bakanovovej zodpovednosti zostali utajené. Skôr ako SBU mohla zasahovať hlboko v Rusku, musela hľadať zradcov vo vlastných radoch.

== Telefón v zákope

V marci 2019 podpísal Putin zákon, ktorý zakázal ruským vojakom nosiť do služby smartfóny a zverejňovať na internete, kde sú a čo robia. Dôvod bol zjavný. Vojaci, ktorí v roku 2014 bojovali na Donbase, si tam robili fotografie a dávali ich na sociálne siete. Novinári a dobrovoľníci z nich potom skladali dôkazy, že na Ukrajine bojuje ruská armáda. Za porušenie zákazu mohli vojenské súdy uložiť päť až pätnásť dní väzenia. Mobil vo vrecku vojaka však zostal.

V noci na Nový rok 2023 zasiahli ukrajinské rakety systému HIMARS budovu odborného učilišťa v Makijivke na okupovanom Donbase, kde boli ubytované stovky čerstvo mobilizovaných ruských vojakov a v suteréne bola uskladnená munícia. Ruské ministerstvo obrany najprv priznalo šesťdesiattri mŕtvych, potom osemdesiatdeväť, čo bolo najviac, koľko pri jednom útoku kedy priznalo. Ruská služba BBC do marca napočítala podľa nekrológov a správ rodín stotridsaťdeväť mŕtvych. Vysvetlenie, ktoré ministerstvo potom ponúklo, bolo preň pohodlné. Generálporučík Sergej Sevrjukov vyhlásil, že hlavnou príčinou bolo, že vojaci v dosahu nepriateľských zbraní napriek zákazu hromadne používali mobilné telefóny, podľa ktorých protivník určil súradnice budovy. Vina tak padla na mŕtvych, a nie na veliteľov, ktorí ubytovali vojakov v jednej budove s muníciou na dostrel ukrajinských rakiet, a práve to ministerstvu vyčítali ruskí vojnoví blogeri. Odborníci pripúšťali, že telefóny mohli pomôcť, no nepokladali ich za jedinú príčinu.

Ukrajinská vojenská rozviedka zasa pravidelne zverejňuje odpočuté hovory ruských vojakov s rodinami, v ktorých sa sťažujú na velenie, opisujú straty alebo rozprávajú o tom, čo robili na okupovanom území. Jeden z nich, zverejnený v januári 2023, sa týkal práve Makijivky: žena v ňom manželovi rozprávala, že tam podľa známeho vojaka zahynulo šesťstodesať ľudí, čo bolo číslo, ktoré nik nemohol overiť. Pri odpočutých hovoroch, rovnako ako pri všetkom, čo služby vo vojne zverejňujú, je ťažké oddeliť informáciu od propagandy. Telefón však o svojej polohe neklame a vojak ho nosí so sebou na oboch stranách frontu.

== Pavučina

Prezident Zelenskyj neskôr povedal, že od začiatku plánovania po útok uplynulo osemnásť mesiacov a deväť dní. Operáciu riadil šéf SBU Vasyľ Maľuk so svojimi ľuďmi a prezident na ňu osobne dohliadal. Spojené štáty podľa amerických aj ukrajinských zdrojov vopred informované neboli. Základnú myšlienku vystihuje jej názov. Drony vypúšťané z Ukrajiny nemohli dosiahnuť základne na Sibíri ani za polárnym kruhom, vzdialené tisíce kilometrov, a tak SBU dopravila drony k základniam po zemi, schované v obyčajných nákladoch, a odpálila ich zblízka.

Drony boli ukrajinské kvadrokoptéry Osa, ktoré unesú niečo vyše troch kilogramov výbušniny. Podľa _The Wall Street Journal_ ich do Ruska prepašovali po častiach a zostavili až na mieste. Sklad bol v Čeľabinsku na Urale, asi stopäťdesiat kilometrov od hranice s Kazachstanom. Tam ich ukryli do priestorov pod strechami drevených prenosných domčekov, asi tridsaťšesť do každého. Domčeky naložili na nákladiaky a ruských šoférov najali, aby ich odviezli na určené miesto. Ruský kanál Baza, ktorý má blízko k bezpečnostným zložkám, potom zverejnil, že úrady podozrievajú tridsaťsedemročného Ukrajinca, ktorý sa presťahoval do Čeľabinska, v októbri 2024 si tam otvoril prepravnú firmu a v decembri kúpil niekoľko nákladiakov. Taký kanál zverejňuje najmä to, čo chcú zverejniť samotné služby, takže jeho správa hovorí viac o tom, koho podozrievala FSB, než o tom, ako to naozaj bolo. Zelenskyj neskôr dodal, že „kancelária“ operácie v Rusku stála vedľa kancelárie FSB.

#ako-to-funguje[
  Každý dron Osa mal vlastného pilota, ktorý ho riadil z Ukrajiny cez kameru na palube (obrázok~@fig:pavucina). Drony používali riadiaci program ArduPilot, otvorený softvér, ktorý si môže stiahnuť ktokoľvek. Ako sa obraz a povely dostali cez tisíce kilometrov, Ukrajina nepovedala. Podľa analytikov mali drony v sebe SIM karty a spájali sa s pilotmi cez ruské mobilné siete. Rušenie satelitnej navigácie by im tak neprekážalo, pretože let zvládali aj bez nej, a signál z mobilnej siete dovoľoval posielať obraz vo vysokom rozlíšení. Na diaľkové spojenie sa však nedá úplne spoľahnúť, má oneskorenie a môže vypadnúť. Pre takú chvíľu mali drony podľa ukrajinských zdrojov program na automatické rozpoznávanie cieľa, ktorý vedel nájsť lietadlo a jeho zraniteľné miesta sám. Umelú inteligenciu naň trénovali na bombardéroch Tu-22M3, ktoré stoja v Múzeu diaľkového a strategického letectva v Poltave. Piloti mierili najmä na krídla, kde sú palivové nádrže. Ohnivé gule na videách SBU naznačovali, že nádrže boli plné a lietadlá pripravené na útok na Ukrajinu.
]

#figure(
  context scale(118%, reflow: true, schema-pavucina(states.colors.get().primary)),
  caption: [Operácia Pavučina: drony v drevených domčekoch na nákladiaku a cesta povelov od pilota k cieľu. Riadenie cez ruskú mobilnú sieť je odhad analytikov. Zjednodušené. Vlastná schéma],
) <fig:pavucina>

#karta-pristroja(
  [Dron Osa v drevenom domčeku],
  krajina: [Ukrajina],
  autor: [ukrajinská výroba, operáciu pripravila SBU],
  pouzivany: [1.~júna 2025 pri útoku na päť ruských leteckých základní],
  rozmery: [malá kvadrokoptéra s nákladom vyše 3,2~kg; v jednom domčeku asi 36 kusov],
  napajanie: [batérie dronu],
  dosah: [niekoľko kilometrov od miesta štartu; nákladiaky zastali v blízkosti základní, pri Belaji asi 7~km od nej],
  odhalenie: [až pri štarte, keď sa strechy domčekov otvorili],
)

Útok prišiel naraz v piatich oblastiach, medzi ktorými je až šesťhodinový časový rozdiel, a nie všade sa podaril. Najviac zasiahol Belaju v Irkutskej oblasti, štyritisíctristo kilometrov od Ukrajiny, kde podľa analytikov satelitných snímok stálo deň predtým vyše päťdesiat strategických bombardérov, a útok tam potvrdil aj gubernátor. Pri Ivanove dosadli dva drony podľa videí SBU na radarové antény lietadiel včasnej výstrahy A-50, pri Riazani nezasiahli na základni Ďagilevo nijaké lietadlo a pri Ukrainke v Amurskej oblasti útok zlyhal, keď nákladiak začal horieť a vybuchol. Gubernátor hovoril o zranenom šoférovi, podľa nezávislého ruského webu Mediazona však zahynul. Pri jednom z nákladiakov v Irkutskej oblasti sa ľudia z okolia, podľa ruských médií aj šoféri z parkoviska, pokúšali drony zraziť kameňmi a streľbou, a bol to jediný priamy odpor, s ktorým sa drony stretli.

#figure(
  placement: auto,
  image("../obrazky/ch39/39-02-olenja-sbu.jpg", width: 62%),
  caption: [Záber z kamery dronu nad základňou Olenja 1.~júna 2025: na stojisku horia bombardéry Tu-95. Foto: Služba bezpečnosti Ukrajiny, CC~BY~4.0],
) <fig:olenja-sbu>

SBU vyhlásila, že drony zasiahli vyše štyridsať lietadiel, a Zelenskyj hovoril o tridsiatich štyroch percentách ruských nosičov strategických riadených striel. Ukrajinskí predstavitelia odhadli škody na sedem miliárd dolárov. Nezávislé odhady sú skromnejšie. Dvaja americkí predstavitelia povedali agentúre Reuters, že zasiahnutých bolo asi dvadsať lietadiel a zničených asi desať. Satelitné snímky potvrdili v Belaji zničenie štyroch Tu-22M3 a troch Tu-95 a analytici našli zničené lietadlá aj v Olenji (obrázok~@fig:olenja-sbu). Denník _Financial Times_ odhadol, že zasiahnuté stroje tvorili asi pätinu prevádzkyschopného ruského diaľkového letectva. Ani skromnejší odhad však neznamená malú stratu. Tu-95 ani Tu-22M3 sa nevyrábajú od začiatku 90. rokov a zničené kusy sa nedajú nahradiť.

#co-by-ste-usudili[
  Ste vyšetrovateľ ruskej kontrarozviedky deň po útoku. Máte štyroch zadržaných šoférov, ktorí zhodne tvrdia, že viezli drevené domčeky pre zákazníka, ktorého nikdy nevideli, a že im niekto telefonicky povedal, kde majú zastaviť. Máte prenajatý sklad v Čeľabinsku a firmu, ktorej majiteľ zmizol. Veríte šoférom? A kde budete hľadať ľudí, ktorí operáciu pripravili?
]

Ruské ministerstvo obrany nazvalo útok teroristickým, tvrdilo, že ho v troch oblastiach odrazilo, a priznalo požiare lietadiel v Murmanskej a Irkutskej oblasti. Oznámilo aj, že niekoľkých „účastníkov“ zadržalo. Boli to štyria šoféri, ktorí prežili. Ruské úrady ich obvinili z terorizmu a nezákonnej prepravy výbušnín a hrozilo im doživotie. Ruské médiá pritom od začiatku citovali ich zhodné výpovede, že o nákladoch nič nevedeli. Moskovský mestský súd ich 16.~septembra 2026 prepustil z väzby, pretože generálna prokuratúra pre nedostatok dôkazov neschválila obžalobu a vec vrátila vyšetrovateľom. Ľudia, ktorí operáciu naozaj pripravili, podľa ukrajinských zdrojov opustili Rusko ešte pred útokom. Ruská kontrarozviedka si nevšimla, že sa jej v Čeľabinsku rok a pol pod nosom stavia sklad dronov.

#na-cestach[
  Múzeum diaľkového a strategického letectva v Poltave na mieste bývalej sovietskej leteckej základne vystavuje bombardéry Tu-22M3, Tu-95 a Tu-160. Ukrajina ich zdedila po Sovietskom zväze, časť odovzdala Rusku a väčšinu zošrotovala podľa dohôd o jadrovom odzbrojení. Stroje, ktoré v múzeu zostali, podľa ukrajinských zdrojov poslúžili pri tréningu dronov na Pavučinu.
]

== Vojna v tieni Európy

Kým SBU útočila v Rusku, ruské služby viedli vlastnú tichú vojnu v Európe. K výbuchom muničných skladov vo Vrběticiach (kapitola~30) pribudli od roku 2022 podpaľačstvá, zápalné balíky a sabotáže na železniciach. Šéf britskej kontrarozviedky MI5 Ken McCallum v októbri 2024 povedal, že ruská vojenská rozviedka GRU je na „sústavnej misii vyvolávať chaos na britských a európskych uliciach“.

Ruské služby pritom zmenili spôsob práce. Po roku 2022 Európa vyhostila stovky ruských diplomatov, medzi nimi mnoho spravodajských dôstojníkov, a služby, ktoré predtým pracovali pod diplomatickým krytím, si začali najímať cudzích ľudí cez internet: drobných zločincov a ľudí, ktorí potrebovali peniaze. Naverbovali ich cez Telegram, zaplatili im po kúskoch a dali im úlohu, ktorej zmysel ako celku nepoznali. Taký agent je lacný a možno sa ho kedykoľvek zriecť. Ak ho chytia, nevie prezradiť nič viac než prezývku na Telegrame. Celá metóda je teda postavená tak, aby stopa končila pri človeku, ktorý nevie, pre koho pracoval, a preto je spoľahlivo doložených prípadov zatiaľ len niekoľko. Má však aj slabinu: agent, ktorý pracuje pre peniaze a nikomu nie je verný, sa pred súdom priznáva ľahšie ako dôstojník.

Presne tak sa to stalo v Londýne. V noci na 20.~marca 2024 vyhoreli vo štvrti Leyton na východe mesta priemyselné haly firiem spojených s Ukrajinou a škoda dosiahla asi milión libier. Požiar založila skupina mladých mužov, ktorých na objednávku Wagnerovej skupiny, žoldnierskej armády konajúcej v mene ruského štátu, naverboval Dylan Earl. Spojil sa s ňou cez Telegram a za podpálenie mal dostať peniaze. Earl sa priznal k podpaľačstvu aj k trestnému činu podľa nového britského zákona o národnej bezpečnosti z roku 2023 a súd ho v októbri 2025 poslal na sedemnásť rokov do väzenia. Ďalší štyria dostali sedem až dvanásť rokov @oldbailey2025leyton.

Ostatné prípady sa pred súdom ešte neuzavreli a poznáme ich len z obvinení prokurátorov a z vyhlásení vlád (tabuľka~@tab:sabotaze). Najviac z nich prezrádzajú zápalné balíky, pretože ukazujú, kam mohli sabotéri mieriť. V júli 2024 začal horieť balík v triediacom centre firmy DHL v Lipsku tesne pred naložením do lietadla a ďalší v Birminghame. Poľská prokuratúra potom oznámila zatknutie štyroch ľudí a podľa nej mali zásielky vyskúšať cestu pre podobné balíky do Spojených štátov a Kanady, teda pre balíky, ktoré by leteli nad oceánom.

#figure(
  tabulka((22%, 1fr, 1.4fr),
    ([Kde a kedy], [Čo sa stalo], [Kto to tvrdí a stav]),
    [Londýn, marec 2024], [požiar hál firiem spojených s Ukrajinou na objednávku Wagnerovej skupiny], [britský súd: päť odsúdených, Dylan Earl 17~rokov (október 2025)],
    [Varšava, máj 2024], [požiar nákupného centra Marywilska], [poľská vláda (2025): nariadili ho ruské služby; zatvorila ruský konzulát v Krakove],
    [Lipsko a Birmingham, júl 2024], [zápalné balíky v triediacich centrách DHL], [poľská prokuratúra: skúška cesty pre balíky do USA a Kanady, štyria zatknutí; v Litve pätnásť obvinených z terorizmu],
    [trať Varšava – Lublin, november 2025], [výbuch na trati, po ktorej idú zásielky na Ukrajinu], [premiér Donald Tusk: dvaja Ukrajinci pracujúci pre ruskú rozviedku, ušli do Bieloruska],
    [Rumunsko, september 2026], [požiar v zbrojovke Carfil], [rumunská tajná služba a prokuratúra: sieť koordinovaná Ruskom],
  ),
  kind: table,
  caption: [Vybrané sabotáže v Európe, ktoré súdy alebo vlády pripísali ruským službám. Okrem prípadu z Londýna súd o páchateľoch zatiaľ nerozhodol],
) <tab:sabotaze>

#medzitym[
  V marci 2024 oznámila česká vláda, že na základe zistení Bezpečnostnej informačnej služby (BIS) uvalila sankcie na webový portál Voice of Europe, jeho riadiaceho manažéra a ukrajinského oligarchu Viktora Medvedčuka, Putinovho blízkeho priateľa, ktorého Ukrajina v roku 2022 vymenila za svojich zajatcov. Portál pôvodne vznikol v Holandsku, v máji 2023 ho znovu spustili v Prahe a šíril proruské postoje a protiukrajinskú propagandu. Európsky parlament v apríli 2024 v uznesení vyjadril zhrozenie nad podozreniami, že niektorí poslanci dostávali za šírenie ruskej propagandy peniaze. V tom istom mesiaci sa portál vrátil na internet, tentoraz z Kazachstanu, a o mesiac neskôr ho Európska únia zaradila na sankčný zoznam. Riaditeľ BIS Michal Koudelka v máji 2024 povedal, že sa sieť pokúšala zasahovať do volieb do Európskeho parlamentu a že išlo o špionáž vo vnútri Európskej únie.
]

== Čo vojna ukázala

Bojisko na Ukrajine je možno najlepšie pozorované v dejinách. Telefóny, sociálne siete a komerčné satelity prezradia takmer každý presun vojsk a tajné služby z nich čerpajú rovnako ako dobrovoľníci s notebookom. To, čo vo vojne rozhodovalo, sa však aj tak odohralo tam, kam kamera nedovidí: v úvahách, či zverejniť vlastné tajomstvo, v hláseniach z Kyjeva, ktoré skončili na stole v Kremli, a v nákladoch, ktoré nikto neotvoril.

Ďaleko od frontu sa ukrajinským službám pripisujú aj činy, o ktorých Kyjev nehovorí tak otvorene ako o Pavučine. V auguste 2022 zahynula pri výbuchu auta neďaleko Moskvy Darja Duginová, dcéra ruského nacionalistického ideológa Alexandra Dugina. Podľa amerických spravodajcov, ako v októbri 2022 písal denník _The New York Times_, útok schválili časti ukrajinskej vlády, Ukrajina však akúkoľvek účasť poprela. V decembri 2024 zahynul v Moskve pred obytným domom spolu so svojím pobočníkom generál Igor Kirillov, veliteľ ruských vojsk radiačnej, chemickej a biologickej ochrany, keď vybuchla bomba ukrytá v elektrickej kolobežke. Deň predtým ho SBU v neprítomnosti obvinila z použitia zakázaných chemických zbraní na fronte. Ukrajinské médiá s odvolaním na zdroje v SBU napísali, že išlo o operáciu tejto služby, oficiálne sa k nej však Kyjev nikdy neprihlásil. Útok na bombardéry na letisku sa obhajuje ľahko, výbuch na moskovskej ulici oveľa ťažšie, a o takých činoch tajné služby radšej mlčia.

Koncom novembra 2026, keď sa uzatvára táto kniha, vojna pokračuje. Zelenskyj ponúkol prímerie na súčasnej línii frontu a rokovania pod americkým sprostredkovaním sa vedú v Abú Zabí, no Rusko na prímerie nepristúpilo a trvá na územných požiadavkách.

#kniha-box("Andrej Soldatov a Irina Borogan: The New Nobility (2010)")[
  Ruskí novinári Andrej Soldatov a Irina Borogan roky viedli web Agentura.ru, ktorý sledoval ruské tajné služby, a dnes žijú v exile v Londýne. Knihu _The New Nobility_ (Nová šľachta) napísali o tom, ako sa FSB po roku 2000 stala vládnucou vrstvou Ruska. Názov si požičali od Nikolaja Patruševa, ktorý ako riaditeľ FSB nazval jej príslušníkov „našou novou šľachtou“. Kniha opisuje, ako služba, ktorá mala chrániť štát, prerástla do štátu samotného a ako sa jej vedenie viac ako o pravdu staralo o to, čo chce počuť šéf v Kremli. Kto chce pochopiť, prečo sa FSB v roku 2022 tak hrubo pomýlila v odhade Ukrajiny, nájde v nej odpoveď napísanú dvanásť rokov pred inváziou. Autori potom napísali ešte knihy o ruskom internete (_The Red Web_, 2015) a o ruských emigrantoch a agentoch v zahraničí (_The Compatriots_, 2019).
]

Z Pavučiny však zostáva ešte jedna stopa, ktorá vedie ďalej ako k bombardérom. Drony, ktoré podľa ukrajinských zdrojov pri strate spojenia s pilotom hľadali cieľ samy podľa toho, čo sa naučili na lietadlách v poltavskom múzeu, ukázali, že sa umelá inteligencia stala súčasťou tajných operácií. Stroje, ktoré samy rozpoznávajú, vyhodnocujú a rozhodujú, menia spravodajstvo rovnako ako kedysi telegraf, rádio a satelity. Čo sa stane s tajnými službami a s tajomstvami vôbec, keď časť práce, ktorú doteraz robili ľudia, prevezmú stroje?

#na-zamyslenie[
  Pri operácii Pavučina viezli drony k cieľom ruskí šoféri, ktorí nevedeli, čo vezú. Jeden z nich podľa nezávislých ruských médií zahynul, keď jeho nákladiak vybuchol, a ostatní strávili vyše roka vo väzbe s obvinením z terorizmu. Je prípustné, aby tajná služba použila nič netušiacich civilistov z nepriateľskej krajiny, ak je cieľ vojenský? A zmenilo by sa niečo, keby ich použila vaša vlastná krajina?
]

#zhrnutie[
  - Riaditeľ CIA *William Burns* v novembri 2021 v Moskve povedal Putinovmu poradcovi, že USA vedia o plánoch invázie. Washington a Londýn potom nezvyčajne *zverejňovali* zistenia svojich služieb, aby Rusko pripravili o prekvapenie aj o zámienku. Francúzska a nemecká rozviedka invázii neverili.
  - Ruský plán na rýchly pád Kyjeva, vrátane výsadku na letisko *Hostomeľ*, stál podľa západných a ukrajinských zdrojov na mylných hláseniach *piateho oddelenia FSB*. Na Ukrajine musela SBU v roku 2022 riešiť zradu vo vlastných radoch a jej šéf *Bakanov* musel odísť.
  - Ruské ministerstvo obrany zvalilo vinu za útok na ubytovňu v *Makijivke* (najmenej 89 mŕtvych) na mobilné telefóny vojakov, hoci ich zakazoval zákon z roku 2019.
  - Pri operácii *Pavučina* 1.~júna 2025 vyleteli drony SBU z drevených domčekov na nákladiakoch pri piatich ruských základniach, pri Belaji 4~300~km od Ukrajiny. Ukrajina tvrdí, že zasiahla vyše 40 lietadiel, americkí predstavitelia odhadli asi 20 zasiahnutých a 10 zničených. Šoférov, ktorí nevedeli, čo vezú, súd v roku 2026 prepustil z väzby.
  - Rusko vedie v Európe sabotáže cez agentov najatých na internete. Za podpálenie skladu v *Leytone* v Londýne na objednávku Wagnerovej skupiny dostal Dylan Earl 17 rokov. Česká *BIS* v roku 2024 odhalila proruskú sieť *Voice of Europe*.
]
