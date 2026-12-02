#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *

= Veľká vojna: Miestnosť 40, Zimmermannov telegram, Mata~Hari a Somerset Maugham

#casova-os("svetové vojny")

#uvodna-scena[
  V stredu 17. januára 1917 ráno sa v starej budove britskej Admirality v Londýne, v kancelárii s oknami do uzavretého dvora, skláňali dvaja muži nad telegramom, ktorý nemal byť nikdy prečítaný. Na papieri boli len stĺpce čísel. Nigel de Grey, útly tridsaťročný vydavateľ, ktorému kolegovia hovorili „Plch“, vypisoval nad čísla slová, ktoré už poznali. Reverend William Montgomery, presbyteriánsky duchovný a prekladateľ nemeckej teológie, listoval v ručne písanom slovníku, ktorý lúštitelia za dva roky zostavili z tisícok zachytených správ. Telegram poslal nemecký minister zahraničných vecí Arthur Zimmermann svojmu vyslancovi v Mexiku. Nad mnohými číslami zostávalo prázdne miesto, no slová, ktoré sa medzi nimi objavovali, stačili. Neobmedzená ponorková vojna. Spojenectvo. Mexiko. Texas, Nové Mexiko, Arizona. Japonsko. De Grey vstal, vzal papier a išiel za šéfom námornej rozviedky.
]

#figure(
  placement: auto,
  image("../obrazky/ch08/08-10-room40-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Nigel de Grey a reverend William Montgomery lúštia v Miestnosti 40 Zimmermannov telegram. Ilustrácia vytvorená umelou inteligenciou],
) <fig:room40-ai>

Telegram, ktorý v to ráno začali skladať, dnes historici pokladajú za najväčší britský spravodajský úspech prvej svetovej vojny a za jeden z prvých prípadov, keď zachytená a rozlúštená správa zmenila dejiny sveta. O necelé tri mesiace neskôr vyhlásili Spojené štáty Nemecku vojnu. Nikto z dvoch mužov v kancelárii pritom nebol vyzvedač. Za nikoho sa neprezliekali, nikoho nepodplácali a za nepriateľské línie sa nedostali. Sedeli pri stole v Londýne a počúvali.

Prvá svetová vojna bola vojnou, v ktorej sa tajomstvá prvý raz vo veľkom posielali vzduchom. Rádio umožnilo veliteľom hovoriť s loďami na mori a s armádami stovky kilometrov ďaleko, no každý, kto mal anténu, ich mohol počúvať tiež. Táto kapitola rozpráva o tom, ako sa z počúvania stala zbraň, o Britoch, ktorí prestrihli nepriateľovi káble a potom čítali jeho správy, a o telegrame, ktorý pomohol priviesť do vojny Ameriku (mapa~@map:telegram). Potom sa pozrieme na najslávnejšiu vyzvedačku vojny, o ktorej vieme oveľa menej, ako si myslíme, a na spisovateľa, ktorý zo svojej tajnej služby urobil literatúru. Skončíme pri francúzskom profesorovi, ktorého dvadsaťšesť hodín nad jednou správou si Francúzi dodnes pamätajú ako záchranu Paríža.

#mapa(
  image("../obrazky/ch08/08-01-mapa-telegram.svg", width: 100%),
  [Ako putoval Zimmermannov telegram v januári 1917 (zjednodušene). Všetky káblové cesty viedli cez britské uzly a končili v Miestnosti 40. Podklad: Natural Earth, voľné dielo],
  placement: auto,
) <map:telegram>

#minitoc

== Prestrihnuté káble

Briti sa na vojnu s Nemeckom pripravovali roky a jeden z ich plánov bol nenápadný. V roku 1911 výbor pre obranu ríše rozhodol, že sa v prípade vojny nemecké podmorské telegrafné káble musia zničiť. Krátko po polnoci 5. augusta 1914, len pár hodín po tom, ako Británia vyhlásila Nemecku vojnu, vyplávala do Lamanšského prielivu britská káblová loď Alert. Jej posádka vyťahovala z morského dna jeden kábel za druhým a pretínala ich (obrázok~@fig:kable-ai). Do rána bolo prerušených všetkých päť nemeckých káblov, ktoré viedli cez Atlantik, a čoskoro aj šesť káblov medzi Britániou a Nemeckom.

#ako-to-funguje[
  Telegraf posielal správy elektrickým prúdom po drôte. Telegrafista ťukal kľúčom krátke a dlhé impulzy, bodky a čiarky Morseovej abecedy, a jeho kolega na druhom konci linky ich zapisoval a prepisoval na písmená. Prvý kábel cez Atlantik položili v roku 1858 medzi írskym ostrovom Valentia a Newfoundlandom, no po niekoľkých týždňoch zlyhal a trvalé spojenie fungovalo až od roku 1866. Na začiatku 20. storočia opásala zemeguľu sieť podmorských káblov a väčšinu z nich vlastnili britské spoločnosti. Správa z Berlína do Ameriky prechádzala viacerými stanicami, kde ju telegrafisti prijali a znova odoslali ďalej, a v každej ju mohol niekto prečítať. Preto sa dôležité telegramy šifrovali. Rádio fungovalo podobne, len bez drôtu: vysielačka vyžarovala tie isté bodky a čiarky do vzduchu a zachytiť ich mohol ktokoľvek s anténou a prijímačom. Navyše prezrádzalo, odkiaľ vysiela. Dve prijímacie stanice s otočnými anténami, ktoré od seba stáli dosť ďaleko, zistili, z ktorého smeru signál prichádza, a kde sa oba smery na mape pretli, tam stála nepriateľská vysielačka. Briti si za vojny postavili celú sieť takých zameriavacích staníc.
]

#figure(
  placement: auto,
  image("../obrazky/ch08/08-11-kable-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: posádka britskej káblovej lode Alert pretína v auguste 1914 nemecký podmorský kábel. Ilustrácia vytvorená umelou inteligenciou],
) <fig:kable-ai>

Nemecko tým nestratilo spojenie so svetom, ale stratilo spojenie, ktoré mohlo považovať za vlastné. Správy do Ameriky, do kolónií, na veľvyslanectvá a lodiam na mori odvtedy museli nemecký generálny štáb aj ministerstvo zahraničia posielať buď rádiom, ktoré mohol zachytiť ktokoľvek, alebo cez káble neutrálnych krajín, ktoré takmer všetky prechádzali cez britské územie. Briti tak nemuseli nič kradnúť, nemecké tajomstvá im začali prichádzať samy. Stačilo ich prečítať, lenže práve to v prvých týždňoch nikto nevedel. Zachytené správy prichádzali na Admiralitu a nikto netušil, čo s nimi. Boli to rady písmen a čísel, kódované a navyše šifrované, a britské námorníctvo nemalo jediného človeka, ktorý by sa lúšteniu venoval. Takto sa z bezradnosti a z náhody začala jedna z najúspešnejších spravodajských služieb dejín a s ňou moderný rádiový odposluch.

#do-slovnika("rádiový odposluch (SIGINT)")[získavanie informácií zachytávaním a lúštením cudzích rádiových, telegrafných a neskôr aj elektronických správ; anglická skratka znamená _signals intelligence_.]

== Miestnosť 40

Šéf námornej rozviedky admirál Henry Oliver sa so zachytenými správami obrátil na priateľa, sira Alfreda Ewinga. Ewing bol riaditeľom námorného vzdelávania, bývalým profesorom inžinierstva, rozumel rádiu a zo záľuby si vymýšľal šifry. Vojna sa mala skončiť do Vianoc a vzdelávanie nebolo prioritou, takže mal čas. Na pomoc si zavolal učiteľov z námorných kadetských škôl, ktorí mali práve prázdniny, a neskôr aj klasických filológov, jazykovedcov a ľudí, ktorí čosi vedeli o nemčine. Spočiatku sedeli v Ewingovej kancelárii, a keď prišla návšteva v bežných veciach, schovávali sa v izbe jeho sekretárky. Šiesteho novembra 1914 sa presťahovali do miestnosti číslo 40 v starej budove Admirality a podľa nej dostali meno, ktoré si ponechali aj vtedy, keď sa rozrástli do ďalších kancelárií.

Prvý veľký prielom im nepriniesla matematika, ale hmla nad Baltským morom. V noci na 26. augusta 1914 sa nemecký ľahký krížnik Magdeburg pri prieskume vo Fínskom zálive stratil v hmle svojim druhom a o jednej hodine a trinástich minútach narazil pri majáku na ostrove Odensholm, neďaleko pobrežia Estónska, ktoré vtedy patrilo Rusku, na plytčinu. Loď sa nedala uvoľniť. Posádku mal prevziať torpédový čln a kapitán Habenicht dal pripraviť nálože, aby krížnik vyhodil do vzduchu. Kým sa námorníci presúvali, hmla sa začala dvíhať a vynorili sa z nej ruské krížniky Pallada a Bogatyr, ktoré spustili paľbu. Nálože vybuchli predčasne, skôr ako stihli tajné papiere preniesť na čln alebo zničiť. Habenicht a päťdesiatsedem jeho mužov padlo do zajatia a Rusi na vraku našli tri zo štyroch výtlačkov signálnej knihy cisárskeho námorníctva, takzvanej SKM, aj mapu Baltu rozdelenú na kódované štvorce. Dva výtlačky si nechali a tretí, s číslom 151, poslali spojencom. Trinásteho októbra ho v Londýne odovzdali prvému lordovi Admirality Winstonovi Churchillovi. Ďalšie dve kódové knihy prišli krátko nato, jedna z nemeckého obchodného parníka v Austrálii a druhá z mora pri holandskom ostrove Texel.

#ako-to-fungovalo[
  Nemecké námorníctvo nepoužívalo len kód, ale kód s preklíčovaním. Signálna kniha SKM obsahovala vyše tridsaťštyritisíc pokynov a viet, od „nepriateľ na dohľad“ po hlásenia o počasí, a každá položka mala svoju trojicu písmen. To bol kód, aký sme poznali už pri nomenklátoroch. Kto mal knihu, vedel ho prečítať. Nemci však skupiny písmen ešte raz zašifrovali podľa kľúča, ktorý sa pravidelne menil, napríklad zámenou písmen podľa tabuľky. Kódová kniha bez kľúča bola preto spočiatku takmer na nič. Briti z nej dostávali nezmysly, kým si neuvedomili, že správy sú ešte raz zašifrované. Kľúč potom prelomili zo série očíslovaných správ jednej nemeckej vysielačky a odvtedy dokázali nový kľúč odhaliť obyčajne za tri či štyri dni. Diplomatické kódy fungovali podobne, len namiesto písmen používali čísla: každé slovo alebo slabika mali svoje najviac päťmiestne číslo a tie sa dali ďalej šifrovať. Prednosťou takého systému je, že aj keď nepriateľ ukoristí knihu, bez kľúča mu nepomôže. Slabinou je, že sa kniha mení len zriedka, pretože jej vytlačenie a rozoslanie trvá mesiace, a lúštiteľ, ktorý ju raz má, potrebuje rozlúštiť už len kľúč.
]

#do-slovnika("preklíčovanie")[dodatočné zašifrovanie správy, ktorá už bola zakódovaná podľa kódovej knihy; aj nepriateľ, ktorý má knihu, ju bez kľúča neprečíta.]

V novembri 1914 sa šéfom námornej rozviedky stal kapitán William Reginald Hall, syn prvého šéfa tej istej služby. Zo zdravotných dôvodov musel odísť z velenia na mori a z kancelárie urobil vlastnú bojovú loď. Pre tik, ktorým často žmurkal, mu vraj hovorili „Blinker“, žmurkač. Americký veľvyslanec v Londýne o ňom písal, že je to „jasný prípad génia“, a jeho tajomník, že je to úžasný človek, ale „najchladnokrvnejší, akého kedy stretol: zjedol by vám srdce a vrátil vám ho“. Do Miestnosti 40 prichádzali ľudia, ktorí by inak nikdy nevkročili do budovy Admirality: profesori klasickej filológie, archeológovia, vydavatelia aj kňazi.

Miestnosť 40 podľa odhadov rozlúštila za vojny okolo pätnásťtisíc nemeckých správ. Vďaka nej britské loďstvo vedelo, kedy nemecká flotila vyplávala na more, a stretlo sa s ňou v roku 1915 pri Dogger Banke a v roku 1916 pri Jutsku. Úspech mal však jednu slabinu, ktorú si Admiralita spôsobila sama. Lúštitelia smeli správy rozlúštiť, ale nesmeli ich vykladať – to bola výsada námorných dôstojníkov operačného oddelenia. Ľudia, ktorí vedeli o nemeckom námorníctve najviac, tak nesmeli povedať, čo si o tom myslia, a dôstojníci, ktorí rozhodovali, sa ich nepýtali. Ráno 31. mája 1916 prišiel šéf operačného oddelenia kontradmirál Thomas Jackson do Miestnosti 40 a spýtal sa, odkiaľ práve vysiela volací znak DK, ktorý používal veliteľ nemeckej flotily admirál Reinhard Scheer. Lúštitelia odpovedali pravdivo, že z Wilhelmshavenu. Nepovedali, lebo sa ich na to nikto nepýtal, že Scheer pri vyplávaní svoj znak vždy nechával v prístave a na mori používal iný. Admiralita potom oznámila veliteľovi loďstva, že nemecká vlajková loď je ešte v prístave. V tej chvíli už bola nemecká flotila niekoľko hodín na mori a o pár hodín neskôr sa s ňou britské lode stretli pri Jutsku.

Hall vedel z rozlúštených správ aj to, čo sa netýkalo mora. V apríli 1916 sa z nemeckých telegramov dozvedel, že Nemci posielajú do Írska loď so zbraňami pre povstalcov a že sa chystá povstanie. Loď zadržali a írskeho vodcu Rogera Casementa zatkli, keď vystúpil z nemeckej ponorky na pobreží. O povstaní však Hall svojich nadriadených informoval tak, aby neprezradil, odkiaľ to vie, a keď sa správa dostala k vláde, nik jej celkom neveril. O niekoľko dní vypuklo v Dubline Veľkonočné povstanie. Hall už vtedy riešil otázku, ktorá sprevádza spravodajcov dodnes: čo má väčšiu cenu, informácia, alebo tajomstvo, že ju máme.

Casementa súdili za velezradu. Keď sa zaňho prihovárali vplyvní ľudia v Británii aj v Amerike, britská rozviedka a polícia ukazovali novinárom a politikom strojopisy jeho údajných denníkov s opismi homosexuálnych stykov. Žiadosti o milosť stratili podporu a 3. augusta 1916 Casementa obesili. O tom, či boli denníky pravé, sa historici stále prú. Zbraň, ktorú si verejnosť o tri roky skôr predstavovala v rukách ruských vydieračov plukovníka Redla, tu použil britský štát proti vlastnému väzňovi.

== Telegram do Mexika

Na začiatku roka 1917 sa nemecké velenie rozhodlo pre krok, o ktorom vedelo, že je riskantný. Od 1. februára chcelo vyhlásiť neobmedzenú ponorkovú vojnu a potápať bez varovania každú loď v okolí Británie, aj loď neutrálnych krajín. Rátalo s tým, že Británia, odrezaná od dovozu, sa do niekoľkých mesiacov vzdá. Rátalo aj s tým, že Spojené štáty, ktorých lode budú klesať ku dnu, pravdepodobne vstúpia do vojny. Zimmermann preto chcel Amerike pripraviť starosti na vlastnom prahu.

#z-pramena[Telegram Arthura Zimmermanna nemeckému vyslancovi v Mexiku, 16. januára 1917, vlastný preklad, porovnaj @kahn1996][
  Od 1. februára zamýšľame začať neobmedzenú ponorkovú vojnu. Napriek tomu sa pokúsime udržať Ameriku neutrálnu. Ak by sa to nepodarilo, navrhujeme Mexiku spojenectvo na tomto základe: spoločné vedenie vojny, spoločné uzavretie mieru, štedrá finančná podpora a náš súhlas s tým, aby Mexiko znova dobylo kedysi stratené územie v Texase, Novom Mexiku a Arizone. (…) Uvedené prednesiete prezidentovi v najprísnejšej dôvernosti, len čo bude vypuknutie vojny so Spojenými štátmi isté, a pridáte návrh, aby z vlastného podnetu vyzval Japonsko na okamžité pripojenie a zároveň sprostredkoval medzi nami a Japonskom.
]

Najzaujímavejšie na telegrame nie je jeho obsah, ale cesta, ktorou putoval. Nemecko po prerušení káblov požiadalo prezidenta Woodrowa Wilsona, aby smelo na diplomatickú korešpondenciu používať americké káblové spojenie. Wilson, ktorý chcel vojnu ukončiť vyjednávaním, súhlasil, pretože dúfal, že lepšie spojenie s Berlínom pomôže mieru. Nemci odovzdávali správy americkému veľvyslanectvu v Berlíne, odtiaľ šli do Kodane a ďalej americkými telegrafistami do Washingtonu, a pokladali túto cestu za bezpečnú. Zimmermannov telegram odišiel touto cestou 16. januára. Podľa tradičného výkladu ho Nemci poslali pre istotu aj cez švédske diplomatické spojenie zo Štokholmu do Buenos Aires a odtiaľ káblami americkej spoločnosti do Mexika, a napokon aj rádiom. Všetky káblové trasy však viedli cez Britániu a všetko, čo nimi prešlo, putovalo aj do Miestnosti 40.

Nasledujúci deň mal de Grey telegram čiastočne rozlúštený. Telegram prišiel v novom diplomatickom kóde 0075, ktorý Nemci zaviedli len nedávno a ktorý lúštitelia poznali len sčasti. Preto v ňom zostávalo toľko prázdnych miest a de Grey s Montgomerym ho dopĺňali ešte tri týždne. Hall však telegram tri týždne nikomu neukázal. Mal dva problémy. Keby ho zverejnil, Nemci by sa dozvedeli, že Briti čítajú ich kódy, a Američania by sa dozvedeli, že Briti čítajú aj ich vlastnú diplomatickú poštu. Prvého februára Nemecko vyhlásilo neobmedzenú ponorkovú vojnu a 3. februára Spojené štáty prerušili s Nemeckom diplomatické styky. Do vojny však ešte nevstúpili.

Hall medzitým vymyslel, ako zakryť, odkiaľ telegram má. Vedel, že nemecké veľvyslanectvo vo Washingtone poslalo telegram do Mexika obyčajnou obchodnou telegrafnou linkou a že v mexickej telegrafnej kancelárii musí zostať jeho kópia. Britský agent v Mexiku, ktorého pramene označujú len ako „pána H.“, podplatil úradníka a kópiu získal (obrázok~@fig:telegram). Bola v starom kóde 13040, ktorý sa používal už roky a ktorý Miestnosť 40 poznala dobre, a navyše ju bolo možné porovnať so záznamom americkej telegrafnej spoločnosti. Briti tak mohli Američanom dokázať pravosť telegramu a zároveň tvrdiť, že ho „kúpili v Mexiku“. Devätnásteho februára ukázal Hall telegram tajomníkovi amerického veľvyslanectva. Ten najprv neveril a pokladal ho za podvrh, potom sa rozzúril. Dvadsiateho tretieho februára odovzdal britský minister zahraničia Arthur Balfour americkému veľvyslancovi Walterovi Pageovi kódovaný text, nemecké znenie aj preklad.

#figure(
  placement: auto,
  image("../obrazky/ch08/08-02-telegram.jpg", width: 70%),
  caption: [Zimmermannov telegram tak, ako ho 19. januára 1917 poslalo nemecké veľvyslanectvo vo Washingtone obchodnou linkou Western Union cez Galveston do Mexika, podpísaný veľvyslancom Bernstorffom. Okrem prvých dvoch skupín (číslo depeše a označenie kódu) zastupuje každé číslo slovo alebo slabiku podľa starého kódu 13040. Práve takúto kópiu získal britský agent v Mexiku. Národný archív USA, voľné dielo],
) <fig:telegram>

Wilson zverejnil telegram 1. marca 1917. Mnohí Američania, najmä tí nemeckého a írskeho pôvodu, si mysleli, že ide o britský podvrh, ktorý má Ameriku zatiahnuť do cudzej vojny, a niektoré noviny to aj písali. Wilson nemohol dokázať opak bez toho, aby prezradil britských lúštiteľov. Problém mu vyriešil sám Zimmermann. Tretieho marca sa ho na tlačovej konferencii americký novinár spýtal, či je telegram pravý, a minister odpovedal: „Nemôžem to poprieť. Je to pravda.“ Neskôr to zopakoval aj v Ríšskom sneme. V polovici marca potopili nemecké ponorky niekoľko amerických obchodných lodí. Šiesteho apríla 1917 schválil americký Kongres vyhlásenie vojny Nemecku. Nemecké ministerstvo zahraničia medzitým poslalo svojho vyslanca v Mexiku hľadať zradcu medzi vlastnými úradníkmi. Nenašiel ho, pretože nijaký nebol. Myšlienka, že by mohli byť prelomené jeho kódy, Berlínu nenapadla.

A Mexiko? Prezident Venustiano Carranza dal nemeckú ponuku posúdiť vojenskej komisii. Generáli usúdili, že krajina, ktorá ešte neukončila vlastnú občiansku vojnu a zbrane aj peniaze mohla zohnať len so súhlasom Spojených štátov, by vojnu so severným susedom nemohla vyhrať, a Carranza spojenectvo neprijal. Mexiko zostalo neutrálne a Spojené štáty v auguste 1917 jeho vládu oficiálne uznali.

#vedeli-ste[
  Pôvodný strojopis rozlúšteného telegramu, ktorý v roku 1917 ukázali americkému veľvyslancovi, sa dlho pokladal za stratený, pretože väčšinu dokumentov z prípadu zničili. V roku 2005 ho však objavil historik pri práci na dejinách GCHQ (Vládneho komunikačného ústredia), britskej služby elektronického odposluchu, ktorá je dedičkou Miestnosti 40. V hornej časti je Hallovou rukou poznámka: „Toto je ten, ktorý dostal Dr. Page a ktorý zverejnil prezident.“ Niektoré spisy o telegrame v britskom Národnom archíve nie sú prístupné dodnes.
]

#do-slovnika("GCHQ")[Vládne komunikačné ústredie, britská služba elektronického odposluchu a lúštenia, nástupkyňa lúštiteľov z Bletchley Parku.]

== Tanečnica, ktorá vraj zradila Francúzsko

Margaretha Geertruida Zelleová sa narodila v roku 1876 v holandskom Leeuwardene. Ako osemnásťročná sa na novinový inzerát vydala za dôstojníka koloniálnej armády o dvadsať rokov staršieho a odišla s ním do Holandskej Východnej Indie, dnešnej Indonézie. Manželstvo bolo nešťastné. Manžel pil a bil ju a jej syn tam zomrel. V roku 1903 prišla sama do Paríža a o dva roky neskôr sa zo dňa na deň stala hviezdou. V Múzeu ázijského umenia Guimet vystúpila s „posvätnými chrámovými tancami“, ktoré si sama vymyslela, a vydávala sa za jávsku princeznú. Volala sa Mata Hari, čo v malajčine znamená „oko dňa“, slnko. Mala mnoho milencov a medzi nimi nechýbali dôstojníci ani bohatí priemyselníci.

#figure(
  placement: auto,
  image("../obrazky/ch08/08-03-mata-hari.jpg", width: 45%),
  caption: [Margaretha Zelleová-MacLeodová, Mata Hari, na fotografii z holandského cestovného pasu s jej podpisom a pečiatkou úradu v Haagu. Ako občianka neutrálneho Holandska mohla za vojny cestovať medzi bojujúcimi štátmi. Voľné dielo],
) <fig:mata-hari>

Keď vypukla vojna, mala Mata Hari takmer štyridsať rokov a jej sláva vyhasínala. Ako občianka neutrálneho Holandska mohla cestovať cez hranice (obrázok~@fig:mata-hari), čo bolo podozrivé samo osebe, a veľa cestovala. V máji 1916 jej nemecký konzul v Amsterdame Carl Cramer ponúkol dvadsaťtisíc frankov, ak bude Nemcom posielať správy z Francúzska, a Mata Hari peniaze prijala. Zamilovala sa do mladého ruského kapitána Vadima Maslova, ktorý bojoval vo Francúzsku a v roku 1916 prišiel o oko. Aby ho mohla navštíviť v nemocnici neďaleko frontu, potrebovala povolenie, a to jej sprostredkoval kapitán Georges Ladoux z francúzskej kontrarozviedky. Za povolenie chcel službu: mala sa stať francúzskou agentkou, zviesť nemeckého korunného princa a vyzvedieť od neho nemecké plány. Ponúkol jej za to milión frankov.

Čo sa stalo potom, je dodnes predmetom sporov. V novembri 1916 ju na ceste zo Španielska zadržali v britskom prístave Falmouth a vypočúval ju šéf kriminálnej polície Scotland Yardu Basil Thomson. Podľa neho mu priznala, že pracuje pre Francúzov. Potom odišla do Madridu, zoznámila sa s nemeckým vojenským atašé majorom Arnoldom Kallem a ponúkla mu, že mu za peniaze prezradí francúzske tajomstvá. Či to myslela vážne, alebo sa tým chcela dostať ku korunnému princovi, sa nevie. V januári 1917 poslal Kalle do Berlína rádiom niekoľko správ o nemeckej agentke s krycím označením H-21, ktoré Nemci používali už predtým. Francúzska odposluchová služba ich zachytila a rozlúštila. Opis agentky sa tak presne zhodoval s Matou Hari, že nebolo pochýb, o koho ide. Správy však boli v kóde, o ktorom Nemci vedeli, že ho Francúzi prelomili @polmar1998. To naznačuje, že ich Kalle možno poslal zámerne, aby sa nepohodlnej dvojitej agentky zbavil rukami jej vlastných zamestnávateľov.

#figure(
  placement: auto,
  image("../obrazky/ch08/08-12-mata-hari-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: francúzski policajti zatýkajú 13. februára 1917 Matu Hari v jej izbe v parížskom hoteli Élysée Palace. Ilustrácia vytvorená umelou inteligenciou],
) <fig:mata-hari-ai>

Trinásteho februára 1917 ju zatkli v izbe hotela Élysée Palace na Champs-Élysées (obrázok~@fig:mata-hari-ai). Súdili ju 24. júla pred vojenským súdom a obžaloba tvrdila, že jej vyzvedanie stálo život najmenej päťdesiattisíc francúzskych vojakov. Dôkaz nepredložila nijaký. Mata Hari priznala, že od Nemcov dostala dvadsaťtisíc frankov, no tvrdila, že za ne nikdy nič neurobila a že ich pokladala za náhradu za veci, ktoré jej na začiatku vojny zhabali v Nemecku. Jej obhajca nesmel vypočúvať svedkov obžaloby. Vyšetrovateľ použil ako dôkaz aj to, že je žena: podľa neho bola „bez škrupúľ, zvyknutá využívať mužov, typ ženy, ktorý sa narodil na to, aby bol špiónom“. Maslov, pre ktorého sa do celej veci zaplietla, odmietol za ňu svedčiť.

Francúzsko bolo v tom roku na pokraji zrútenia. Jarná ofenzíva generála Nivella skončila krvavým neúspechom, vo vojsku sa vzbúrili celé pluky a v továrňach štrajkovali robotníci. Nemecká špiónka prišla vláde vhod ako vysvetlenie neúspechov a noviny z nej urobili najnebezpečnejšiu ženu Európy. Ráno 15. októbra 1917 ju v priekope zámku Vincennes zastrelila čata dvanástich vojakov. Podľa novinára Henryho Walesa, ktorý bol pri poprave, nebola zviazaná, odmietla si dať zaviazať oči a čate poslala bozk. Mala štyridsaťjeden rokov. Spis z jej procesu, tisícdvestosedemdesiatpäť strán, francúzska armáda odtajnila až v roku 2017, sto rokov po poprave.

Francúzi neboli jediní, kto za vojny popravoval ženy, ani jediní, kto z nich robil legendy. V októbri 1915 zastrelili Nemci v Bruseli britskú zdravotnú sestru Edith Cavellovú, ktorá pomohla asi dvesto spojeneckým vojakom utiecť z okupovaného Belgicka. Odsúdili ju za vojnovú zradu, a nie za špionáž, no britská propaganda z nej urobila mučeníčku tak, ako francúzske noviny urobili z Maty Hari beštiu. Skutočnou ženou nemeckej rozviedky pritom nebola tanečnica, ale Elsbeth Schragmüllerová, jedna z prvých Nemiek s univerzitným titulom. Začínala v poštovej cenzúre v Bruseli, kde čítala cudzie listy, a od roku 1915 viedla v Antverpách stanicu, ktorá cvičila agentov. Legenda z nej urobila tajomnú „Fräulein Doktor“, o skutočnej práci sa však vie len málo.

#karta-agenta(
  [Mata Hari],
  skutocne-meno: [Margaretha Geertruida Zelleová, vydatá MacLeodová],
  krycie-meno: [H-21 (v nemeckých rádiogramoch z Madridu)],
  zil: [1876 – 1917],
  zena: true,
  povolanie: [tanečnica a kurtizána, občianka neutrálneho Holandska],
  pracoval-pre: [podľa obžaloby nemeckú rozviedku, od ktorej prijala 20~000 frankov; súčasne dostala ponuku pracovať pre francúzsku kontrarozviedku],
  motiv: [peniaze; možno aj snaha dostať sa ku korunnému princovi, ako jej uložili Francúzi],
  ako-ho-odhalili: [Francúzi rozlúštili nemecké rádiogramy o agentke H-21, ktoré Nemci možno poslali v kóde, o ktorom vedeli, že je prelomený],
  koniec: [zatknutá 13. februára 1917, odsúdená vojenským súdom, zastrelená 15. októbra 1917 vo Vincennes],
)

#mytus[
  Mata Hari je dodnes symbolom ženy, ktorá z mužov vymámi tajomstvá v posteli a pošle tisíce vojakov na smrť. Z prameňov, ktoré poznáme, však nevyplýva, že by Nemcom odovzdala čokoľvek, čo by stálo za zmienku. Francúzska ani britská služba proti nej nemali jednoznačný dôkaz, a obvinenie z päťdesiattisíc mŕtvych sa nikdy ničím nepodložilo. Väčšina dnešných životopiscov si myslí, že bola márnivá, zadlžená a neopatrná, že brala peniaze od oboch strán a že pre obe bola skôr na príťaž. Sama na súde vraj povedala: „Kurtizána? Áno. Ale zradkyňa nikdy!“
]

#film-box("Mata Hari (1931)")[
  Film režiséra Georgea Fitzmauricea s Gretou Garbovou v hlavnej úlohe bol najúspešnejším filmom jej kariéry a vytvoril obraz Maty Hari, ktorý pretrval dodnes: chladná, nádherná a osudová žena, ktorá zvádza ruských dôstojníkov kvôli tajomstvám a napokon obetuje život z lásky. S Margarethou Zelleovou nemá filmová postava takmer nič spoločné okrem mena, tanca a popravy. Pre jej skutočný príbeh by Hollywood ťažko našiel hrdinku: tanečnica na konci kariéry, bez peňazí, ktorú dve rozviedky použili a jedna z nich obetovala. Garbová však ukázala, prečo sa mýtus ujal. Na plátne aj v novinách bola _femme fatale_ zaujímavejšia ako žena, ktorá hrala hru, ktorej pravidlá určovali iní, a prehrala ju.
]

== Spisovateľ vo Švajčiarsku

V tých istých rokoch, keď Francúzi chystali proces s Matou Hari, žil v neutrálnom Švajčiarsku britský spisovateľ, ktorého hry sa vtedy hrali v Londýne s veľkým úspechom. William Somerset Maugham pracoval pre britskú tajnú službu. Naverboval ho sir John Wallinger, ktorého neskôr opísal ako plukovníka „R.“, a Maugham mal potom vyše roka v Ženeve na starosti britských agentov na nepriateľskom území: prijímal ich hlásenia a posielal ich do Londýna, a to na vlastné náklady a v rozpore so švajčiarskymi zákonmi o neutralite. Krytím mu bola vlastná práca: písal komédiu _Caroline_, ktorá mala vo februári 1916 premiéru v Londýne, a nikoho neprekvapilo, že spisovateľ potrebuje pokoj a cestuje. Britská sieť, pre ktorú pracoval, sledovala aj indických nacionalistov, ktorí s nemeckou pomocou bojovali za nezávislosť Indie spod britskej vlády, a niektorých sa pokúšala zlikvidovať. Jeden z nich, Virendranath Chattopadhyaya, sa neskôr stal predlohou postavy v Maughamovej najslávnejšej špionážnej poviedke.

#figure(
  placement: auto,
  image("../obrazky/ch08/08-13-maugham-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Somerset Maugham píše vo švajčiarskom hoteli hlásenie pre britskú tajnú službu. Ilustrácia vytvorená umelou inteligenciou],
) <fig:maugham-ai>

V roku 1917 dostal Maugham úlohu, ktorá bola všetko, len nie nudná. V Rusku padol cár a Dočasná vláda Alexandra Kerenského sa ťažko držala. Briti a Američania sa obávali, že Rusko uzavrie s Nemeckom samostatný mier a nemecké divízie z východného frontu sa presunú na západ. Sir William Wiseman z britskej rozviedky vybral Maughama, aby odcestoval do Petrohradu, podporoval Kerenského vládu a pomohol udržať Rusko vo vojne. Do Petrohradu prišiel v auguste. Sprevádzali ho štyria českí vlastenci, medzi nimi Emanuel Voska. Misia sa nepodarila, pretože boľševici v novembri 1917 prevzali moc a Rusko z vojny vystúpilo, a Maugham sa domov vrátil chorý na tuberkulózu. Ani najlepší agent nezastaví revolúciu niekoľkými rozhovormi v salónoch. K spisovateľom, ktorí slúžili tajným službám, sa v tejto knihe ešte vrátime.

#medzitym[
  Emanuel Voska sa narodil v roku 1875 v Kutnej Hore a ako mladík odišiel do Spojených štátov. Za vojny vybudoval medzi krajanmi v Amerike spravodajskú sieť, ktorá spolupracovala s Tomášom Garrigueom Masarykom a s britskou a americkou rozviedkou. Jeho ľudia sledovali nemeckých a rakúsko-uhorských diplomatov a agentov a podieľali sa na odhalení viacerých nemeckých sprisahaní v Amerike vrátane nemeckej pomoci indickým bojovníkom za nezávislosť. V roku 1917 odcestoval s Maughamom do Petrohradu. Doma v Čechách zatiaľ pôsobila tajná organizácia Maffie, ktorú v roku 1914 po Masarykovom odchode do emigrácie založili Edvard Beneš a ďalší českí politici. Rakúska polícia ju v roku 1915 čiastočne odhalila a jej vodcov Karla Kramářa a Aloisa Rašína odsúdili na smrť, no cisár Karol~I. ich neskôr omilostil. Pre Viedeň boli Voska aj muži Maffie velezradcami rovnako ako Redl. Pre budúce Československo boli zakladateľmi štátu. Rozdiel nebol v tom, čo robili, ale prečo: Redl predával tajomstvá za peniaze, oni pracovali za samostatnosť svojho národa. Voskov koniec je smutnou poznámkou k tejto knihe: zomrel v roku 1960 vo väzení v pražskej Ruzyni, kam ho poslal komunistický režim.
]

#kniha-box("W. Somerset Maugham: Ashenden alebo Britský agent (1928)")[
  Zbierka voľne prepojených poviedok o spisovateľovi Ashendenovi, ktorého plukovník britskej rozviedky, známy len ako „R.“, vyšle do Švajčiarska, vychádza z Maughamových vlastných skúseností a postava je z veľkej časti autoportrétom. Ashenden nestrieľa, nenaháňa sa za nikým autom a nezvádza krásne ženy. Svoje úlohy plní presviedčaním, úplatkami, vydieraním a náhodou, a často sa ani nedozvie, či mali nejaký zmysel. V jednej poviedke donúti taliansku tanečnicu, aby vylákala svojho milenca, indického nacionalistu, cez hranicu do Francúzska, kde ho zatknú. Muž sa radšej zabije a tanečnica potom príde za Ashendenom vypýtať si hodinky, ktoré kedysi darovala milencovi. Poviedka spája skutočné britské pokusy zbaviť sa Chattopadhyayu s príbehom Maty Hari. V záverečných poviedkach Ashenden cestuje do revolučného Petrohradu. Kniha vyšla v roku 1928 a jej Ashendena často pokladajú za prvého v dlhom rade literárnych špiónov, ktorí nie sú hrdinami, ale úradníkmi neistého remesla. Alfred Hitchcock podľa nej v roku 1936 natočil film _Tajný agent_.
]

== Vojna lúštiteľov

V auguste 1914 posielali ruské armády vo Východnom Prusku denné rozkazy rádiom často bez šifry a Nemci ich zachytávali. Podľa nich naplánovali pri Tannenbergu obkľúčenie ruskej 2. armády. Keď Rusi začali šifrovať, ich šifry lúštil rakúsko-uhorský major Hermann Pokorny, rodák z Kroměříža, ktorý viedol ruskú lúštiteľskú skupinu generálneho štábu. Zistil, že Rusi zjednodušili abecedu z tridsiatich piatich písmen na dvadsaťštyri, a počas celej vojny dodával veleniu ruské rozkazy tak, že rakúsko-uhorské a nemecké vojská mohli neraz predbehnúť ruské presuny. Rusi, ktorí pred vojnou vďaka Redlovi čítali rakúske plány, teraz písali pre rakúskych lúštiteľov.

Kým britská Miestnosť 40 čítala nemecké námorníctvo a diplomatov, francúzska vojenská lúštiteľská služba, dedička starých čiernych komôr, čítala nemeckú armádu. Jej najlepším lúštiteľom bol Georges Painvin, profesor paleontológie z Banskej akadémie v Paríži a výborný violončelista, ktorý o kryptológii pred vojnou nevedel nič. Ako dôstojník štábu sa začal zaujímať o zachytené nemecké telegramy, a keď sa ukázalo, že ich vie lúštiť, preložili ho k lúštiteľom, kde zostal až do konca vojny.

Na jar 1918 chystalo Nemecko poslednú veľkú ofenzívu na západe. Od 1. marca začali nemecké jednotky používať novú šifru, ktorú vymyslel poručík spojovacích vojsk Fritz Nebel a ktorú Nemci pokladali za neprelomiteľnú. Šifrový text sa skladal len z písmen A, D, F, G a X, ktoré sa v Morseovej abecede ťažko zamenia. Painvin ju prelomil 5. apríla. Hľadal správy, ktoré Nemci odoslali v ten istý deň tým istým kľúčom a ktoré sa začínali rovnako, napríklad rovnakým hlásením, a z podobných vzorov v šifrovom texte postupne odhalil, v akom poradí sa stĺpce čítali. Bola to mravčia práca s ceruzkou a tabuľkami a dala sa urobiť len vtedy, keď Nemci vysielali veľa. Na prelome mája a júna Nemci šifru zdokonalili a pridali šieste písmeno V, aby mohli šifrovať aj číslice. Prvého júna zachytila francúzska odposluchová stanica na Eiffelovej veži správu, v ktorej sa prvý raz objavilo nové písmeno. Painvin nad ňou presedel dvadsaťšesť hodín, až do úplného vyčerpania, a 2. júna ju prečítal: „Urýchliť zásobovanie muníciou. Kde nie ste pozorovaní, aj cez deň.“ Správa neuvádzala nijaké miesto, no prišla od nemeckých jednotiek pri Remaugies severne od Compiègne, a naliehavá prosba o muníciu prezradila, že útok je blízko. Maršal Foch sústredil pri Compiègne posledné zálohy a varovanie potvrdili aj výpovede zajatcov. Keď Nemci 9. júna zaútočili na rieke Matz, postúpili o niekoľko kilometrov, no 11. júna ich zastavil nečakaný protiútok generála Charlesa Mangina s tankami, bez prípravnej delostreleckej paľby. Správa vošla do dejín ako „rádiogram víťazstva“.

#vyskusajte-si[
  Nemecká šifra ADFGX z jari 1918 spájala oba postupy z druhej kapitoly, zámenu aj prešmyk, a mala preto dva kroky. Najprv sa každé písmeno nahradilo dvojicou písmen podľa štvorca, ktorý poznáme ako Polybiov, len riadky a stĺpce neboli očíslované, ale označené písmenami A, D, F, G, X (Nemci štvorec navyše vypĺňali premiešanou abecedou, my použijeme obyčajnú). Potom sa takto vzniknuté písmená zapísali po riadkoch pod kľúčové slovo a stĺpce sa prečítali v abecednom poradí písmen kľúča. Kľúčové slovo je VLAK.

  #align(center, text(size: 0.92em, table(
    columns: 6, inset: 3pt, stroke: 0.4pt + luma(170), align: center,
    [], [*A*], [*D*], [*F*], [*G*], [*X*],
    [*A*], [A], [B], [C], [D], [E],
    [*D*], [F], [G], [H], [I/J], [K],
    [*F*], [L], [M], [N], [O], [P],
    [*G*], [Q], [R], [S], [T], [U],
    [*X*], [V], [W], [X], [Y], [Z],
  )))

  #align(center, text(weight: "bold", tracking: 0.1em)[GDDXFD XGGAGG DFFAFF FFAAFA])

  Rada: kľúč má štyri písmená, a teda štyri stĺpce po šesť písmen. Prvá skupina je stĺpec pod písmenom A, druhá pod K, tretia pod L a štvrtá pod V. Stĺpce postavte vedľa seba v poradí V, L, A, K a čítajte po riadkoch.
][
  Stĺpce v poradí V, L, A, K sú FFAAFA, DFFAFF, GDDXFD a XGGAGG. Postavené vedľa seba dávajú riadky FDGX, FFDG, AFDG, AAXA, FFFG a AFDG, teda dokopy FD GX FF DG AF DG AA XA FF FG AF DG. Podľa štvorca je FD riadok F a stĺpec D, teda M, GX je U, FF je N, DG je I, AF je C, DG znova I, AA je A, XA je V, FF je N, FG je O, AF je C a DG je I. Správa znie *MUNICIA V NOCI*, rovnako naliehavá ako tá, ktorú Painvin prečítal v júni 1918. Šifra ADFGX je silnejšia ako jednoduchá zámena, pretože prešmyk rozdelí obe písmená každej dvojice do rôznych stĺpcov. Prelomiť ju dokázal len lúštiteľ, ktorý mal veľa správ zašifrovaných tým istým kľúčom, a Painvin ich za ofenzívy mal.
]

Keď sa vojna v novembri 1918 skončila, tajné služby si z nej zapamätali niečo, na čo politici rýchlo zabudli. Vojnu nevyhrali vyzvedači v prestrojení ani osudové ženy z novinových titulkov. Vyhrali ju v nemalej miere ľudia pri stoloch v Londýne a v Paríži, profesori, kňazi a vydavatelia, ktorí čítali nepriateľovi správy skôr, ako sa dostali k adresátovi. Briti zlúčili Miestnosť 40 s lúštiteľmi armády do jednej civilnej služby, ktorá mala lúštiť aj v mieri. Viedol ju Alastair Denniston a o dvadsať rokov neskôr sa presťahovala do viktoriánskeho zámočku Bletchley Park.

Nemci z porážky vyvodili opačný záver. Keď sa v 20. rokoch dozvedeli, ako dôkladne im Briti čítali poštu, rozhodli sa, že ľudská ruka a kódová kniha už nestačia. Potrebovali šifru, ktorú nedokáže prelomiť nijaký profesor, ani keby nad ňou sedel dvadsaťšesť hodín. Našli ju v stroji, ktorý pôvodne predávali bankám. Volal sa Enigma a o tom, ako ho prelomili poľskí matematici, sa začína tretia časť tejto knihy.

#na-cestach[
  Miestnosť 40 stále existuje v starej budove Admirality na Whitehalle v Londýne, na prvom poschodí s oknami do uzavretého dvora, hoci má dnes iné číslo. V holandskom Leeuwardene, rodisku Maty Hari, má Frízske múzeum miestnosť venovanú jej životu, s jej albumami a s kobercom vyšitým stopami jej tanca. Pri zámku Vincennes na okraji Paríža si možno prezrieť hradnú priekopu, kde ju zastrelili.
]

#na-zamyslenie[
  Matu Hari odsúdili hlavne na základe nemeckých rádiogramov, ktoré mohol nepriateľ poslať práve preto, aby ich Francúzi rozlúštili. Rozlúštená správa sa nedá vypočuť ako svedok, nedá sa jej položiť otázka a obžalovaný nemôže overiť, odkiaľ pochádza. Môže byť zachytená a rozlúštená správa sama osebe dôkazom viny? A ako by sa mal súd brániť tomu, aby sa stal nástrojom cudzej rozviedky?
]

#zhrnutie[
  - Briti 5. augusta 1914 prerušili nemecké podmorské káble a Nemecko muselo posielať správy *rádiom* a cez cudzie linky, ktoré viedli cez Britániu.
  - *Miestnosť 40* na Admiralite, zložená z profesorov, kňazov a vydavateľov, rozlúštila za vojny okolo pätnásťtisíc nemeckých správ. Kľúčovú kódovú knihu získali Rusi z krížnika *Magdeburg*.
  - *Zimmermannov telegram* (16. januára 1917) ponúkal Mexiku spojenectvo proti USA. Briti ho rozlúštili, zakryli zdroj a Zimmermann jeho pravosť sám priznal. USA vstúpili do vojny 6. apríla 1917.
  - *Mata Hari* bola zastrelená 15. októbra 1917 vo Vincennes na základe nemeckých rádiogramov o agentke H-21. Od Nemcov prijala peniaze, no väčšina historikov pokladá dôkazy o jej vyzvedaní za slabé a trest za neprimeraný.
  - *Somerset Maugham* slúžil britskej rozviedke vo Švajčiarsku a v roku 1917 v Petrohrade. *Georges Painvin* prelomil nemeckú šifru *ADFGVX* a prečítal „rádiogram víťazstva“.
]
