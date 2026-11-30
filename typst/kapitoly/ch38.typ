#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *
#import "ch38-schemy.typ": schema-tien

= Tajomstvá na očiach: OSINT a Bellingcat

#casova-os("digitálny vek")

#uvodna-scena[
  Torez je banícke mestečko na východe Ukrajiny, kde sa nad domami týčia haldy hlušiny a ťažné veže šácht. V lete 2014 ho ovládali separatisti, ktorých podporovalo Rusko, a po cestách Donbasu sa presúvali tanky, obrnené autá a nákladiaky so zbraňami. Ľudia si na ne zvykli, no niektoré stroje predsa len vzbudili pozornosť. Vo štvrtok 17.~júla krátko po poludní začali obyvatelia Torezu písať na Twitter a na ruskú sociálnu sieť VKontakte, že cez mesto prechádza ťahač s podvalníkom a na ňom pásové vozidlo s raketami prikryté maskovacou sieťou. Prvá správa prišla o 12.07, ďalšie o 12.15 a 12.26. Niekto vozidlo odfotografoval a fotografia sa objavila v miestnej skupine na VKontakte. Konvoj pokračoval na východ k susednému Snižnému. Krátko po štvrť na päť popoludní sa nad poľami severne od Torezu ozval výbuch a z neba začali padať kusy lietadla, kufre a ľudia. Boeing 777 spoločnosti Malaysia Airlines letel z Amsterdamu do Kuala Lumpuru a na palube mal 283 cestujúcich a 15 členov posádky. Nikto neprežil. Večer ruské televízie hlásili, že separatisti zostrelili ukrajinské vojenské lietadlo. Ľudia z Torezu, ktorí napoludnie písali o raketách na podvalníku, ešte nevedeli, že práve zaznamenali dôkaz.
]

#figure(
  placement: auto,
  image("../obrazky/ch38/38-11-torez-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: obyvateľ banského mestečka na Donbase fotí 17. júla 2014 podvalník s pásovým vozidlom pod maskovacou sieťou. Skutočný ťahač bol civilný a jeho majiteľ neskôr tvrdil, že mu ho ukradli. Ilustrácia vytvorená umelou inteligenciou],
) <fig:torez-ai>

Za iných čias by sa svet o raketách na podvalníku dozvedel len od tajných služieb, ktoré by sa o nich dozvedeli zo satelitu, z odpočúvania alebo od agenta, a vlády by potom rozhodli, čo z toho prezradia. V roku 2014 však mal fotoaparát takmer každý obyvateľ Torezu vo vrecku, a čo odfotografoval, mohol o minútu ukázať celému svetu. O niekoľko dní začala skupina dobrovoľníkov okolo britského blogera zbierať tieto fotografie a videá a skladať z nich cestu raketového systému, ktorý lietadlo zostrelil.

Bloger, okolo ktorého sa dobrovoľníci zoskupili, sa o zbraniach naučil všetko sám z videí zo sýrskej vojny. Remeslo, ktorým sa riadil, je však staršie ako internet: tajné služby čítali noviny a počúvali rozhlas protivníka odjakživa, len to robili potichu a pre vlastné vlády. Dobrovoľníci zverejňovali každý svoj krok, aby si ho mohol ktokoľvek preveriť, a z drobností, ktoré po sebe každý zanecháva, sa takto dalo poskladať nielen to, odkiaľ prišla raketa, ale aj totožnosť ľudí, ktorí si veľmi želali zostať neznámi. Tí sa im napokon začali venovať rovnako pozorne.

#minitoc

== Muž, ktorý pozeral videá

V roku 2012 bol Eliot Higgins bez práce. Predtým pracoval v Anglicku vo financiách a administratíve, zbrane nikdy neštudoval a v armáde neslúžil. Doma sa staral o malé dieťa a vo voľných chvíľach sledoval boje v Sýrii, kde sa povstanie proti Bašárovi al-Asadovi zmenilo na občiansku vojnu. Zahraniční novinári sa do krajiny dostávali len ťažko, no z frontu prichádzali na internet každý deň stovky videí, ktoré natáčali bojovníci, aktivisti aj obyčajní ľudia na mobilné telefóny. Takmer nikto ich nesledoval sústavne (obrázok~@fig:higgins-ai).

Higgins začal v marci 2012 písať blog pod prezývkou „Brown Moses“, ktorú si požičal z piesne Franka Zappu. Každý deň prechádzal vyše štyristopäťdesiat kanálov na YouTube a hľadal v nich zbrane: aké sa na fronte objavili, kde a v čích rukách. Sám o sebe hovoril, že pred arabskou jarou nevedel o zbraniach viac ako priemerný majiteľ hernej konzoly. Všetko sa naučil sám, a to tak dôkladne, že jeho rozbory onedlho citovali noviny aj organizácie na ochranu ľudských práv.

#figure(
  placement: auto,
  image("../obrazky/ch38/38-10-higgins-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Eliot Higgins v roku 2012 doma v kuchyni prezerá videá zo sýrskej vojny a kreslí si zbrane, ktoré v nich vidí. Ilustrácia vytvorená umelou inteligenciou],
) <fig:higgins-ai>

Jeho blog čoskoro začali čítať aj profesionáli. Higgins doložil, že sýrska armáda zhadzuje na mestá sudové bomby (sudy naplnené výbušninou a kovovým šrotom) a kazetové bomby, ktorých použitie vláda popierala. Sledoval, ako sa k povstalcom dostávajú zbrane z Chorvátska, a príbeh potom rozpracoval denník _The New York Times_. Po útoku sarinom na predmestie Damasku Ghúta v auguste 2013, pri ktorom zomreli stovky ľudí, podrobne rozoberal zábery zvyškov rakiet, ktoré jed priniesli. Peter Bouckaert z organizácie Human Rights Watch o ňom v tom roku povedal, že „Brown Moses“ patrí v sledovaní zbraní v Sýrii k najlepším. Vojnový reportér C.~J.~Chivers z _The New York Times_ napísal, že sa mnohí novinári, či to priznajú alebo nie, spoliehajú na každodennú prácu blogu, ktorý prechádza nespočetné videá z konfliktu.

#karta-osobnosti(
  [Eliot Higgins],
  zil: [nar. 1979],
  posobil: [blog Brown Moses (2012 – 2014), Bellingcat (od roku 2014)],
  povolanie: [úradník, potom novinár a analytik samouk],
  uloha: [založil Bellingcat a ukázal, ako sa z verejne dostupných záberov a údajov dajú vyšetrovať vojny a tajné akcie],
  obrazok: image("../obrazky/ch38/38-03-higgins.jpg"),
)[Bellingcat sídlil najprv v Leicestri, v roku 2018 sa pre brexit presťahoval do Amsterdamu. Higgins o jeho začiatkoch napísal knihu _We Are Bellingcat_ (2021). V roku 2015 dostal s Bellingcatom nemeckú novinársku Cenu Hannsa Joachima Friedrichsa a v roku 2025 mu Leidenská univerzita udelila čestný doktorát za to, že pomocou otvorených zdrojov prispieva k historickej presnosti a spravodlivému súdnemu procesu. V roku 2023 si vyskúšal, ako ľahko sa dá klamať obrazom: dal umelej inteligencii vytvoriť fotografie zatknutého Donalda Trumpa a zverejnil ich, za čo mu služba Midjourney zablokovala účet. Na fotografii pri odovzdávaní ceny v Kolíne nad Rýnom v októbri 2015. Foto: Superbass, CC~BY-SA~4.0.]

V júli 2014 Higgins spustil novú stránku, kde mali podobne pracovať aj ďalší. Nazval ju Bellingcat podľa stredovekej bájky o myšiach, ktoré sa radili, ako sa zbaviť mačky. Jedna navrhla zavesiť jej na krk zvonček, aby ju bolo počuť, kamkoľvek pôjde. Všetky myši nápad pochválili, no ani jedna sa nepodujala zvonček mačke zavesiť. Higgins chcel, aby sa našiel niekto, kto zvonček zavesí. Peniaze na začiatok, päťdesiattisíc libier, vyzbieral v nasledujúcom mesiaci na internete od drobných darcov, a v prvom roku s ním pracovalo osem dobrovoľníkov. Stránku spustil len pár dní pred zostrelením lietadla nad Donbasom a toto vyšetrovanie sa stalo jej prvým veľkým prípadom.

== Staré remeslo

Hľadať tajomstvá v tom, čo je verejné, nie je nový nápad. Tajné služby odjakživa čítali noviny protivníka a v časoch studenej vojny mali celé oddelenia analytikov, ktorí študovali sovietske noviny a prejavy a sledovali, kto stojí na tribúne Leninovho mauzólea pri prvomájovej prehliadke a kto už nie. Pre túto prácu sa ujal názov kremlinológia. Z poradia mien v úradnej správe sa dalo usúdiť, kto v Kremli stúpa a kto padá, skôr než to niekto oznámil.

Prvú veľkú inštitúciu na sledovanie verejných zdrojov založili Američania tesne pred vstupom do vojny. Vo februári 1941 pridelil prezident Franklin D. Roosevelt stopäťdesiattisíc dolárov na službu, ktorá mala nahrávať, prekladať a rozoberať rozhlasové vysielanie, ktorým nemecké, talianske a japonské stanice mierili na Ameriku. Prvá odpočúvacia stanica začala pracovať v októbri 1941 v Portlande v štáte Oregon. Po útoku na Pearl Harbor sa služba premenovala, aby jej názov znel vojnovejšie, a zaznamenávala vysielanie na plastové platne. Jej ľudia počúvali prejavy Hitlera, Goebbelsa aj Mussoliniho, ale aj šesťdesiat „čiernych“ staníc, ktoré sa vydávali za niečo, čím neboli, napríklad za americké stanice zo Stredozápadu, ktoré útočili na prezidenta Roosevelta. Britská BBC podobnú službu založila už v roku 1939.

Po vojne sa americká služba volala Foreign Broadcast Information Service (FBIS) a stala sa súčasťou CIA. Mala asi dvadsať staníc po celom svete, ktoré nepracovali tajne, ale so súhlasom hostiteľských vlád, a pre vyše sedemsto odberateľov prekladala noviny, rozhlas a neskôr aj televíziu z desiatok krajín. Akademici ju v 90. rokoch nazvali službou, ktorá zo všetkých amerických tajných služieb prináša za každý dolár najviac. Práve tu takmer tridsať rokov pracoval aj Larry #box[Wu-tai] Chin, ktorého príbeh sme rozpovedali v kapitole o čínskej špionáži. Aj služba, ktorá prekladala verejné noviny, mala svoje tajomstvá a svojho krtka. V roku 2005 sa FBIS premenovala na Open Source Center, Stredisko otvorených zdrojov.

#pojem-box("OSINT", slovnik: [spravodajstvo z otvorených zdrojov (_open-source intelligence_): zber a rozbor verejne dostupných informácií, ako sú tlač, rozhlas, internet, sociálne siete, úradné registre, satelitné snímky či odborné práce.])[
  Skratka OSINT z anglického _open-source intelligence_ znamená spravodajstvo z otvorených zdrojov. Patrí doň všetko, čo môže získať ktokoľvek bez toho, aby niekoho podplatil, odpočúval alebo niekam vnikol: noviny, rozhlas a televízia, internetové stránky a sociálne siete, úradné registre a rozpočty, odborné články a patenty, komerčné satelitné snímky aj mapy. Spravodajstvom sa z nich stáva až rozborom, ktorý odpovie na konkrétnu otázku. Hranica otvorených zdrojov nie je vždy ostrá. Uniknutá databáza, ktorá sa predáva na čiernom trhu, je dostupná každému, kto zaplatí, no otvoreným zdrojom v pravom zmysle nie je.
]

Až do konca 20. storočia však mali pri otvorených zdrojoch prevahu štáty. Len ony mali prekladateľov z desiatok jazykov, archívy a satelity, a snímky, ktoré satelity v 60. rokoch robili nad sovietskymi raketovými základňami, boli prísne tajné. Po roku 2010 sa to zmenilo za pár rokov. Telefón s fotoaparátom a pripojením na internet mal takmer každý, zábery sa šírili po sociálnych sieťach v reálnom čase a Mapy Google ponúkali satelitné snímky celej planéty zadarmo, a to aj staršie, takže sa dalo porovnať, ako miesto vyzeralo pred mesiacom a pred rokom. Kto mal čas a trpezlivosť, mohol od kuchynského stola robiť to, na čo bol kedysi potrebný celý štát.

== Buk z Kurska

Hneď po zostrelení sa ukázalo, ako rýchlo sa na internete mení príbeh. Krátko po páde lietadla sa na stránke Igora Girkina, ktorý vtedy velil separatistom v Doneckej oblasti, objavila správa, že povstalci zostrelili ukrajinský vojenský transportný An-26. Ruský portál LifeNews a televízia Rossija~24 hlásili ďalšie víťazstvo doneckých domobrancov. Keď vyšlo najavo, že na zemi ležia trosky civilného lietadla, správa zmizla a z Moskvy sa začali šíriť iné verzie, podľa ktorých lietadlo zostrelila ukrajinská armáda raketou alebo stíhačkou.

Higgins a jeho dobrovoľníci sa rozhodli zistiť, odkiaľ sa na Donbase vzal raketový systém, o ktorom písali obyvatelia Torezu. Buk je sovietsky protilietadlový systém stredného dosahu. Jeho samohybné odpaľovacie zariadenie na pásovom podvozku nesie štyri rakety a vlastný radar, takže dokáže zamieriť a vystreliť aj samo, bez veliteľského stanovišťa a vyhľadávacieho radaru, ktoré k nemu bežne patria (obrázok~@fig:buk). Taký stroj sa nedá schovať do garáže a na ceste ho vidí každý.

#figure(
  placement: auto,
  image("../obrazky/ch38/38-02-buk.jpg", width: 62%),
  caption: [Odpaľovacie zariadenie systému Buk (novšia verzia M1-2) so štyrmi raketami na leteckej výstave pri Moskve v roku 2005. Nad pásmi sú bočnice, podľa ktorých dobrovoľníci rozpoznali konkrétne vozidlo. Foto: .:Ajvol:., voľné dielo],
) <fig:buk>

#co-by-ste-usudili[
  Na internete sa objaví fotografia vojenského vozidla na ulici neznámeho mesta. Nie je pri nej meno autora ani dátum, len komentár, že ju niekto odfotil „dnes ráno“. Ako by ste zistili, kde a kedy vznikla, a ako by ste si overili, že nie je stará alebo podvrhnutá?
]

Dobrovoľníci zbierali všetko, čo z 17.~júla našli (mapa~@map:buk). Francúzsky týždenník _Paris Match_ uverejnil fotografiu Buku na podvalníku na hlavnej ceste v Donecku. Podľa tieňov vznikla okolo jedenástej dopoludnia. Týždenník vypátral majiteľa ťahača a ten povedal, že mu ho ukradli. Na videu z mestečka Zuhres, tridsaťšesť kilometrov ďalej na východ, išiel ten istý náklad. Potom prišla fotografia z Torezu, podľa tieňov z pol jednej. Zo Snižného sa zachovala fotografia aj video, na ktorých Buk už nejde na podvalníku, ale sám po vlastných pásoch smerom na juh z mesta, a podľa tieňov to bolo okolo pol druhej. Novinár agentúry Associated Press v ten deň v Snižnom raketový systém skutočne videl, asi tri hodiny pred zostrelením. Ráno 18.~júla zverejnilo ukrajinské ministerstvo vnútra video z Luhanska. Buk bol na ňom znova na podvalníku a chýbala mu najmenej jedna raketa. Ruské ministerstvo obrany tvrdilo, že video vzniklo v meste Krasnoarmijsk na území, ktoré ovládala ukrajinská armáda. Dobrovoľníci podľa budov a reklamných tabúľ dokázali, že ho natočili v Luhansku.

#mapa(
  image("../obrazky/ch38/38-01-mapa-buk.svg", width: 100%),
  [Cesta raketového systému Buk 17. júla 2014 podľa fotografií a videí, ktoré zozbieral Bellingcat, a podľa medzinárodného vyšetrovacieho tímu: z Donecka cez Zuhres a Torez do Snižného a na pole pri dedine Pervomajske, odkiaľ raketa zasiahla lietadlo. Časy prejazdov sú odhadnuté podľa tieňov, čas odpálenia podľa záznamov letu. Na druhý deň ráno zachytilo video Buk s chýbajúcou raketou v Luhansku. Zjednodušené, polohy približné. Podklad: Natural Earth, voľné dielo],
  placement: auto,
) <map:buk>

Pri každom zábere museli dobrovoľníci zistiť, kde a kedy vznikol. Pri určovaní miesta hľadali v obraze všetko, čo sa dá porovnať s mapou: tvar križovatky, stĺpy elektrického vedenia, nápisy na obchodoch, obrys hôr či háld na obzore. Potom prechádzali satelitné snímky a panoramatické fotografie ulíc, kým nenašli miesto, kde všetko súhlasí. Pri určovaní času im pomohlo Slnko.

#ako-to-funguje[
  Určovanie miesta záberu sa volá geolokácia, určovanie času chronolokácia. Pri chronolokácii pomáhajú tiene (obrázok~@fig:tien). Slnko prejde po oblohe za hodinu pätnásť stupňov svojej dennej dráhy a tieň stĺpa, auta či človeka sa otáča s ním: ráno ukazuje na západ, na poludnie na sever a popoludní na východ. Neotáča sa však rovnomerne. V lete sa okolo poludnia stočí aj o tridsať stupňov za hodinu, ráno a podvečer len o polovicu, a na presný čas preto treba výpočet, nie odhad. Ak vieme z geolokácie, kadiaľ vedie ulica, stačí porovnať smer tieňa so smerom ulice na mape a dostaneme hodinu. Druhú pomôcku dáva dĺžka tieňa. Na východnej Ukrajine stojí Slnko v polovici júla na poludnie asi šesťdesiattri stupňov nad obzorom a tieň dvojmetrového stĺpa meria asi meter. O tri hodiny skôr alebo neskôr je Slnko štyridsaťpäť stupňov nad obzorom a tieň je rovnako dlhý ako stĺp. Výpočty dnes robia bezplatné programy, ktoré pre každé miesto a deň ukážu polohu Slnka. Rovnako sa dá overiť aj dátum. Ak tiene nezodpovedajú tvrdenému dňu, záber je starší alebo upravený. Pri dôkladnom rozbore sa porovnávajú aj ďalšie stopy: počasie v ten deň, oblečenie ľudí, úroda na poliach či lešenie na dome, ktoré na satelitnej snímke z iného mesiaca chýba.
]

#figure(
  context scale(118%, reflow: true, schema-tien(states.colors.get().primary)),
  caption: [Čas podľa tieňa. Smer tieňa prezradí, kde je Slnko, a teda koľko je hodín, dĺžka tieňa zasa to, ako vysoko Slnko stojí. Hodnoty platia pre 48° severnej šírky v polovici júla, časy sú podľa vtedajších hodín na Donbase (UTC+3). Zjednodušené. Vlastná schéma],
) <fig:tien>

Kde Buk začal svoju cestu, hľadali dobrovoľníci v záberoch z Ruska. Koncom júna 2014 smeroval z Kurska k ukrajinskej hranici dlhý vojenský konvoj 53. protilietadlovej raketovej brigády, oficiálne na cvičenie. Ľudia popri ceste ho natáčali z okien a z áut a videá dávali na internet. Dobrovoľníci ich našli šestnásť. Na ôsmich z nich sa objavuje odpaľovacie zariadenie s číslom, ktorého prostredná číslica bola zotretá, a tak ho nazvali „3×2“. Porovnali ho s Bukom z Donbasu a hľadali to, čo je na každom vozidle iné. Vojaci nanášajú značky, čísla a symboly ručne a nie vždy rovnako a bočnice nad pásmi sa časom roztrhajú a pokrčia vždy inak. Vzor poškodenia na bočniciach fungoval ako odtlačok prsta. V novembri 2014 vyšla správa, podľa ktorej je Buk z fotografie v Donecku a vozidlo 3×2 z ruského konvoja jeden a ten istý stroj. Bellingcat ho neskôr označoval celým číslom 332.

Oficiálne vyšetrovanie viedli Holanďania, pretože na palube zahynulo stodeväťdesiattri holandských občanov. Holandská bezpečnostná rada v októbri 2015 potvrdila, že lietadlo zasiahla hlavica rakety systému Buk. Medzinárodný vyšetrovací tím, v ktorom boli Holandsko, Austrália, Belgicko, Malajzia a Ukrajina, oznámil v septembri 2016, že raketa vyletela z poľa pri dedine Pervomajske šesť kilometrov južne od Snižného, z územia, ktoré ovládali separatisti. Buk podľa neho prišiel z Ruska v deň zostrelenia a potom sa vrátil s jednou raketou menej. Vyšetrovatelia vypočuli svedkov, skúmali forenzné vzorky, satelitné údaje a informácie z internetu a mali k dispozícii odpočuté telefonáty. V máji 2018 dospeli „po rozsiahlom porovnávaní“ k záveru, že Buk patril 53. brigáde z Kurska. Holandsko a Austrália potom vyhlásili, že za zostrelenie zodpovedá Rusko.

Súd v Haagu vyniesol rozsudok 17.~novembra 2022 po procese, ktorý prebehol v neprítomnosti obžalovaných. Igora Girkina, Sergeja Dubinského a Leonida Charčenka odsúdil na doživotie za vraždu všetkých dvestodeväťdesiatich ôsmich ľudí na palube. Štvrtého obžalovaného oslobodil. Súd zároveň konštatoval, že Rusko malo v tom čase nad separatistami v Doneckej oblasti celkovú kontrolu. Nikto z odsúdených nenastúpil do väzenia. Rusko ich nevydalo a zodpovednosť popiera.

Bellingcat nebol pre súd hlavným svedkom. Vyšetrovatelia mali odpočúvanie, svedkov a forenzné rozbory, ku ktorým sa dobrovoľníci nikdy nedostali. Dobrovoľníci však prišli k tým istým záverom o niekoľko rokov skôr a celý svoj postup zverejnili, takže si ho mohol ktokoľvek preveriť. Nie každá ich analýza obstála. Keď v roku 2015 tvrdili, že ruské ministerstvo obrany upravilo satelitné snímky, ktoré mali ukazovať ukrajinské Buky, nemecký odborník na rozbor obrazu Jens Kriese ich metódu odmietol ako nevhodnú. Bellingcat potom svoje tvrdenie podoprel ďalšími snímkami, no spor pripomenul, že sa aj otvorené zdroje dajú vykladať rôzne a že záver je len taký pevný ako najslabší krok, ktorý k nemu vedie.

#na-cestach[
  Pri obci Vijfhuizen neďaleko amsterdamského letiska Schiphol, odkiaľ lietadlo MH17 odletelo, stojí od roku 2017 Národný pamätník MH17. Tvorí ho dvestodeväťdesiatosem stromov vysadených do tvaru stuhy, jeden za každú obeť, a uprostred nich nerezové „oko“, do ktorého sú vyryté mená všetkých obetí. Miesto dopadu trosiek pri obci Hrabove na Donbase je na území, ktoré ovláda Rusko, a pre návštevníkov nie je prístupné.
]

== Turisti s pasmi z jednej série

V kapitole o jedoch sme opísali, ako v marci 2018 v Salisbury otrávili novičokom bývalého dôstojníka GRU Sergeja Skripaľa a jeho dcéru, ako britská polícia v septembri 2018 zverejnila fotografie dvoch Rusov, ktorí podľa nej jed priniesli, a ako ich ruská televízia RT ukázala v rozhovore, v ktorom tvrdili, že prišli obdivovať katedrálu. Na britských fotografiách mali mená z pasov, Alexander Petrov a Ruslan Boširov. Prezident Vladimir Putin o nich deň pred rozhovorom povedal, že sú to civilisti a nie je na nich nič kriminálne.

Hneď na druhý deň po rozhovore, 14.~septembra, zverejnil Bellingcat s ruským nezávislým webom _The Insider_ údaje z ruskej pasovej evidencie, ktoré získali od zdrojov s prístupom k úradným databázam. Obaja muži dostali vnútorné pasy v roku 2009 a pred týmto rokom o ľuďoch s takými menami nebol nijaký záznam. Petrohradský web _Fontanka_ si už predtým všimol, že sa čísla ich cestovných pasov líšia len o tri. Pasy s číslami medzi nimi patrili dvom ďalším ľuďom, ktorých spisy boli rovnako neúplné. V spise Petrova bola pečiatka „Neposkytovať nijaké informácie“ a na prázdnej strane s osobnými údajmi rukou pripísané „Je list. S. S.“ Podľa zdroja novinárov znamenali iniciály v úradnom žargóne „prísne tajné“. Zdroj s prístupom k policajným databázam podľa novinárov také označenie na spise civilistu nikdy nevidel.

#do-slovnika("vnútorný pas")[ruský občiansky preukaz v podobe knižky, ktorý slúži na preukázanie totožnosti doma; na cesty do zahraničia sa vydáva osobitný cestovný pas.]

Pasy prezradili, že ide o falošné totožnosti, no nie, kto sa za nimi skrýva. Pri Boširovovi postupovali novinári ako detektívi. Usúdili, že ak muž vedie tajné akcie v západnej Európe, patrí k elitným jednotkám vojenskej rozviedky, a bývalí dôstojníci im povedali, ktoré vojenské učilište ich vychováva najčastejšie: Ďalekovýchodné vyššie veliteľské učilište v Blagoveščensku. Podľa veku muža z fotografie hľadali absolventov z rokov 2001 – 2003, ktorí bojovali v Čečensku a dostali vyznamenanie. Na stránke učilišťa, ktorá s hrdosťou uvádzala absolventov s titulom Hrdina Ruska, a na stránke dobrovoľníckeho zväzu našli plukovníka Anatolija Čepigu. Uniknuté databázy adries a telefónov ukázali, že sa narodil 5.~apríla 1979 a že v roku 2003 býval vo vojenskom útvare 20662 v Chabarovsku, kde sídlila brigáda špeciálneho určenia. Od dvoch nezávislých zdrojov potom novinári získali jeho pasový spis s fotografiou z roku 2003. Muž na nej sa podobal na mladšieho Boširova. Titul Hrdina Ruska dostal Čepiga v decembri 2014 tajným prezidentským dekrétom. Hovorca Kremľa Dmitrij Peskov na otázku novinárov odpovedal, že nemá informácie o tom, že by človek s takým menom vyznamenanie dostal.

Pri Petrovovi by táto cesta nefungovala, a tak novinári vyskúšali predpoklad, že si tvorcovia falošnej totožnosti niečo zo skutočného života nechali. Petrov mal v pase meno a otcovské meno Alexander Jevgeňjevič a dátum narodenia 13.~júla 1979. V petrohradských databázach vyhľadali všetkých mužov s takým menom, otcovským menom a dátumom narodenia a našli jediného: Alexandra Jevgeňjeviča Miškina, ktorý v rokoch 2003 až 2006 býval oproti Vojenskej lekárskej akadémii. Jeho telefónne číslo viedlo k poisteniu auta Volvo XC90 a v poistnej databáze z roku 2014 bola ako adresa majiteľa uvedená ulica Choroševskoje šosse 76B v Moskve, kde sídli ústredie GRU. Miškin sa podľa záznamov narodil v Lojge, dedine s asi tisíckou obyvateľov v Archangeľskej oblasti, kam nevedie cesta. Falošný Petrov sa narodil v Kotlase, asi sto kilometrov odtiaľ. Najmenej piati obyvatelia Lojgy novinárom potvrdili, že doktor Miškin, rodák z dediny, dostal titul Hrdina Ruska. Profesor Hassan Ugail z Bradfordskej univerzity, ktorý sa zaoberá rozpoznávaním tvárí, porovnal Miškinovu fotografiu z pasu z roku 2001 s fotografiou Petrova a usúdil, že patria tomu istému človeku.

Britská polícia tri roky mlčala a potom, 21.~septembra 2021, potvrdila, že Petrov a Boširov sú v skutočnosti Alexander Miškin a Anatolij Čepiga, dôstojníci GRU. Zároveň obvinila tretieho muža, Denisa Sergejeva, ktorý cestoval ako Sergej Fedotov a podľa polície bol v Salisbury veliteľom akcie na mieste. Na všetkých troch vydala zatykač. Moskva ich nevydala a nijaký súd ich dosiaľ nesúdil. Podľa ruského nezávislého webu _Agentstvo_, ktorý tiež čerpal z uniknutých databáz, si Čepigova rodina rok po odhalení zmenila priezvisko, akoby sa pred databázami dalo ukryť pod novým menom.

#medzitym[
  Muži zo Salisbury sa podľa českej polície pohybovali v októbri 2014 aj okolo muničných skladov vo Vrběticiach, ktoré potom vybuchli. Policajné vyšetrovanie poznáme z kapitoly~30. Ďalšie stopy pridali novinári. V apríli 2021 zverejnili Bellingcat, _The Insider_, _Der Spiegel_ a český týždenník _Respekt_ spoločné zistenia z leteniek, prenájmov áut, hotelových záznamov a telefónov. Podľa nich sa na akcii podieľalo najmenej šesť príslušníkov jednotky 29155, niektorí v Prahe a v Ostrave, iní vo Viedni. Do Viedne pricestoval pod falošným menom aj generál, ktorý bol podľa novinárov veliteľom tejto jednotky a patril k vedeniu GRU, a odletel odtiaľ večer v deň výbuchu 16.~októbra. Česká polícia tieto zistenia verejne nepotvrdila. Sama sa opierala o e-mail, v ktorom niekto ohlásil návštevu dvoch mužov v areáli, a podľa jej znalcov z neho niekto odstránil údaje, podľa ktorých by sa dal vystopovať jeho pôvod. Priamy dôkaz, že muži do areálu vstúpili, polícia nemala, no pokladala to za vysoko pravdepodobné.
]

== Trh s tajomstvami

Otravu Alexeja Navaľného v auguste 2020 aj jeho telefonát s jedným z dôstojníkov FSB, ktorí ho sledovali, už poznáme (kapitola~30). Tu nás zaujíma, ako sa vyšetrovatelia k týmto dôstojníkom dostali. Bellingcat a _The Insider_ to s nemeckým týždenníkom _Der Spiegel_ a americkou CNN zverejnili 14.~decembra 2020 a pripojili podrobný opis svojho postupu.

Novinári sa opierali o ruský čierny trh s údajmi. Ruské úrady, banky, letecké spoločnosti aj mobilní operátori zbierajú o ľuďoch množstvo údajov a tie z ich databáz unikajú a predávajú sa ďalej. Na internete a cez automatické programy (boty) v aplikácii Telegram sa dajú kúpiť výpisy hovorov s polohou telefónu, zoznamy cestujúcich v lietadlách, pasové údaje, záznamy o autách aj o parkovaní. Podľa Bellingcatu stálo vyhľadanie jedného človeka cez bota asi desať eur a výsledok prišiel za dve až tri minúty. BBC si pri vlastnom pokuse kúpila pasový spis asi za dvetisíc rubľov a výpis hovorov za necelých desaťtisíc. Výpis hovorov jedného dôstojníka za niekoľko mesiacov stál podľa Bellingcatu pár stoviek eur.

Novinári najprv prešli zoznamy cestujúcich na letoch, ktorými Navaľnyj cestoval, a hľadali ľudí, ktorí s ním leteli opakovane. Jeden cestujúci letel 13.~augusta 2020 tým istým lietadlom ako on z Moskvy do Novosibirska a mal kúpenú letenku z Tomska na 21.~augusta, do lietadla však nenastúpil. S ním cestoval muž, ktorého telefónne číslo si iní ľudia uložili pod menom „FSB“, ako ukázala aplikácia, ktorá zbiera mená z cudzích adresárov. Keď novinári pochopili, ako služba vymýšľa falošné mená, šlo to rýchlejšie. Dôstojníci si nechávali skutočné krstné meno aj deň a mesiac narodenia a menili len priezvisko a rok narodenia, zvyčajne o jeden. Z výpisov hovorov potom vyčítali, kto komu volal a kde bol ktorý telefón.

Zo všetkého sa poskladal obraz skupiny najmenej pätnástich príslušníkov FSB, odborníkov na chemické látky, z ktorých jadro tvorilo sedem mužov. Od januára 2017 sledovali Navaľného na tridsiatich siedmich cestách. Lietali po dvoch až troch, často deň pred ním. Telefón jedného z nich sa 14.~augusta 2020 prihlásil k vysielaču neďaleko Navaľného hotela v Novosibirsku a 20.~augusta krátko po polnoci v Tomsku blízko hotela, kde Navaľnyj spal. Ráno mu v lietadle prišlo zle.

Bellingcat nezakrýval, odkiaľ výpisy hovorov má. Vysvetľoval, že údaje sú dostupné pre nedbanlivosť ruského štátu a samotných služieb, a dôsledky takého trhu pre súkromie nazval zjavnými a desivými. Štát, ktorý o svojich občanoch zbiera všetko, nedokázal ochrániť ani údaje o vlastných tajných agentoch. Rovnaký trh, ktorý pomohol odhaliť sledovateľov Navaľného, môže pomôcť komukoľvek nájsť bývalú manželku, svedka alebo novinára.

#mytus[
  Rozšírená predstava o OSINT hovorí, že ide o hľadanie na Googli a že vyšetrovanie z otvorených zdrojov zvládne každý, kto vie zadať správne slová. V apríli 2013, po bombovom útoku na Bostonský maratón, začali používatelia diskusnej stránky Reddit hľadať páchateľov vo fotografiách z davu a ako podozrivého označili nezvestného študenta, ktorý s útokom nemal nič spoločné a ktorého neskôr našli mŕtveho. Jeho rodina medzitým čelila záplave nenávistných správ a vedenie Redditu sa neskôr ospravedlnilo. Tisíce ľudí sa pozerali na tie isté verejné fotografie, no bez metódy a bez overovania z nich vyčítali len obvinenie nevinného človeka.
]

== Lovci a lovení

V októbri 2021 zaradilo Rusko Bellingcat medzi „zahraničných agentov“ a v júli 2022 ho spolu s _The Insider_ vyhlásilo za nežiaducu organizáciu. Ruskí vojenskí a diplomatickí predstavitelia ho podľa denníka _The Guardian_ už predtým označovali za zásterku západných tajných služieb, ktorá si dôkazy vymýšľa, a ruské médiá poukazovali na granty, ktoré dostáva aj od nadácií financovaných vládami, napríklad od americkej National Endowment for Democracy. Bellingcat má asi polovicu príjmov z kurzov a Higgins odpovedal, že väčšina grantov s vyšetrovaniami o Rusku nesúvisí. Ruskému občanovi, ktorý by im pomáhal, odvtedy hrozí trestné stíhanie. Bulharského novinára Christa Grozeva, ktorý v Bellingcate viedol vyšetrovania ruských služieb a stál za odhalením Čepigu, Miškina aj sledovateľov Navaľného, zaradilo v decembri 2022 ruské ministerstvo vnútra na zoznam hľadaných osôb a moskovský súd v apríli 2023 nariadil jeho zatknutie v neprítomnosti.

Grozeva však nesledovala ruská polícia, ale skupina Bulharov žijúcich v Británii. Od decembra 2020 do januára 2023 ho sledovali vo Viedni, kde vtedy býval, v Čiernej Hore a v Španielsku. Ich vedúci Orlin Rusev dostával pokyny od sprostredkovateľa ruských služieb a v ich správach sa uvažovalo aj o tom, že by Grozeva omámili a uniesli. Sledovali aj šéfredaktora _The Insider_ Romana Dobrochotova. Jedna z členiek skupiny, Katrin Ivanovová, si v lietadle z Budapešti do Berlína sadla vedľa neho tak blízko, že si zapísala kód, ktorým odomykal telefón. Britská polícia skupinu zatkla a súd v Londýne v máji 2025 poslal šiestich jej členov do väzenia, Ruseva na desať rokov a osem mesiacov. Sudca o nich povedal, že ich poháňali peniaze. Ľudia, ktorí roky sledovali sledovateľov, sa tak sami stali cieľom sledovania, a to rovnakými prostriedkami: cestovnými záznamami, nenápadnými susedmi v lietadle a trpezlivosťou.

#film-box("Navaľnyj (2022)")[
  Dokumentárny film kanadského režiséra Daniela Rohera vznikol v Nemecku koncom roka 2020, keď sa Alexej Navaľnyj zotavoval z otravy. Pre túto kapitolu sú v ňom najzaujímavejšie zábery, na ktorých Christo Grozev pri notebooku skladá z kúpených údajov zoznam dôstojníkov, ktorí Navaľného sledovali. Kamera zachytila aj to, ako Navaľnyj s Grozevovou pomocou telefonuje dôstojníkom a predstavuje sa vymyslenými menami. Film sa končí v januári 2021 Navaľného návratom do Moskvy a zatknutím na letisku. V roku 2023 dostal Oscara za najlepší dokumentárny film. Navaľnyj bol vtedy už vo väzení, kde o rok neskôr zomrel.
]

Otvorené zdroje medzitým prenikli aj tam, kam sa dobrovoľníci v roku 2014 nedostali. V roku 2017 vydal Medzinárodný trestný súd prvý zatykač, ktorý sa vo veľkej miere opieral o videá zo sociálnych sietí: sedem záberov z Líbye ukazovalo veliteľa, ako dáva popravovať zajatcov. Úrad OSN pre ľudské práva vydal v roku 2020 s Kalifornskou univerzitou v Berkeley príručku, podľa ktorej majú vyšetrovatelia digitálne otvorené zdroje zbierať, overovať a uchovávať tak, aby obstáli pred súdom. Tajné služby zriadili celé oddelenia na prácu s otvorenými zdrojmi a Bellingcat dnes na kurzoch učí svoje postupy ďalších vyšetrovateľov a novinárov.

Z odhalení sa poučili služby rovnako ako ich protivníci. Služby vedia, že každá fotografia vojaka na sociálnej sieti, každá letenka a každý telefón môže prezradiť akciu, a tak FSB po prvých odhaleniach z roku 2018 podľa ruských médií zakročila proti ľuďom, ktorí predávali údaje z pasových databáz. Vyšetrovatelia zasa vedia, že sa tie isté siete dajú zaplaviť falošnými zábermi a že umelá inteligencia dokáže vyrobiť fotografiu, ktorá nikdy nevznikla. Tajomstvo, ktoré kedysi stačilo zamknúť do trezoru, dnes uniká cez tiene, pečiatky a zoznamy cestujúcich. A pravda, ktorú predtým strážili archívy tajných služieb, sa dnes musí brániť aj na verejnosti.

Na prelome rokov 2021 a 2022 sa na TikToku a ďalších sieťach začali množiť videá vlakov s tankami, delami a raketometmi, ktoré sa presúvali z celého Ruska k ukrajinskej hranici. Dobrovoľníci ich geolokovali rovnako ako Buk na ceste do Snižného a počítali, koľko techniky sa pri hranici zhromaždilo. Tentoraz sa však na tie isté zábery pozerali aj najväčšie tajné služby sveta a čoskoro mali povedať nahlas, čo z nich a z vlastných zdrojov vyčítali.

#na-zamyslenie[
  Bellingcat odhalil dôstojníkov, ktorí sledovali a podľa všetkého otrávili ruského opozičného politika, aj vďaka údajom, ktoré úradníci a zamestnanci operátorov nelegálne predávali. Je v poriadku použiť takto získané údaje, ak pomôžu odhaliť zločin štátu, ktorý by inak zostal nepotrestaný? A ak áno, kto má rozhodnúť, kedy je cieľ dosť dôležitý na to, aby ospravedlnil prostriedky, keď to už nie je štát ani súd?
]

#zhrnutie[
  - *OSINT*, spravodajstvo z otvorených zdrojov, je staré remeslo: americká služba FBIS od roku 1941 prekladala a rozoberala cudzie vysielanie a noviny. Po roku 2010 ho mobilné telefóny, sociálne siete a bezplatné satelitné mapy sprístupnili aj jednotlivcom.
  - *Eliot Higgins* sa ako samouk naučil rozpoznávať zbrane z videí zo Sýrie a v júli 2014 založil *Bellingcat*.
  - Raketový systém *Buk*, ktorý 17. júla 2014 zostrelil lietadlo *MH17*, vystopovali dobrovoľníci podľa fotografií a videí z Donbasu a podľa vzoru poškodenia ho priradili ku konvoju *53. brigády z Kurska*. Medzinárodní vyšetrovatelia to potvrdili v roku 2018 a súd v Haagu v roku 2022 odsúdil troch mužov na doživotie.
  - Miesto záberu sa určuje porovnaním s mapou (*geolokácia*), čas podľa smeru a dĺžky tieňov (*chronolokácia*).
  - Falošných turistov zo Salisbury prezradili čísla pasov z jednej série, pečiatka „Neposkytovať nijaké informácie“ a uniknuté databázy. Britská polícia v roku 2021 potvrdila, že ide o dôstojníkov GRU *Anatolija Čepigu* a *Alexandra Miškina*. Nikto z nich nebol odsúdený.
  - Sledovateľov *Navaľného* z FSB odhalili kúpené zoznamy cestujúcich a výpisy hovorov z ruského čierneho trhu s údajmi.
  - Rusko vyhlásilo Bellingcat za nežiaducu organizáciu. Bulharskú skupinu, ktorá na príkaz ruských služieb sledovala novinára *Christa Grozeva*, odsúdil londýnsky súd v roku 2025.
]
