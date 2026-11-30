#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *
#import "ch36-schemy.typ": schema-poloha

= Špión vo vrecku: telefón, poloha a Pegasus

#casova-os("digitálny vek")

#uvodna-scena[
  V stredu 10.~augusta 2016 pípol v Spojených arabských emirátoch iPhone Ahmeda Mansúra. Prišla mu správa v arabčine. Sľubovala „nové tajomstvá o mučení Emiratčanov v štátnych väzniciach“ a pod ňou bol odkaz. Na druhý deň prišla ďalšia, podobná. Mansúr bol inžinier a básnik a patril k posledným ľuďom v Emirátoch, ktorí ešte verejne písali o porušovaní ľudských práv. Za kritiku vládcov už raz sedel vo väzení, nesmel vycestovať z krajiny a od roku 2011 sa niekto opakovane pokúšal dostať do jeho počítačov a telefónov, najprv programom FinFisher a potom programom talianskej firmy Hacking Team. Takéto správy dostávali ľudia ako on a vedeli, čo môžu znamenať. Mansúr na odkaz neklikol. Obe správy preposlal výskumníkom v Toronte, ktorí sa zaoberajú práve tým, ako vlády sledujú svojich kritikov.
]

#figure(
  placement: auto,
  image("../obrazky/ch36/36-10-mansur-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: aktivista Ahmed Mansúr si v auguste 2016 číta správu s podozrivým odkazom. Podoba aj prostredie sú vymyslené; kde správu čítal, nie je známe. Ilustrácia vytvorená umelou inteligenciou],
) <fig:mansur-ai>

Výskumníci z laboratória Citizen Lab pri Torontskej univerzite otvorili odkaz v bezpečnom prostredí a spolu s bezpečnostnou firmou Lookout zistili, čo by sa stalo, keby naň Mansúr klikol. Odkaz by spustil reťaz troch útokov, ktoré by zneužili tri dovtedy neznáme diery v operačnom systéme iPhonu. Útočníci by telefón ovládli a nainštalovali doň program, ktorý by odosielal jeho správy, hovory, heslá aj polohu, a Mansúr by si nič nevšimol. V kóde našli stopy, ktoré viedli k izraelskej firme NSO Group a k jej programu s názvom Pegasus. Apple diery opravil v aktualizácii, ktorú vydal 25.~augusta, v deň, keď Citizen Lab zverejnil správu. Výskumníci ju nazvali _Disident za milión dolárov_ (_The Million Dollar Dissident_).

V tejto kapitole sa pozrieme, čo všetko o nás prezrádza telefón, ktorý nosíme celý deň pri sebe. Začneme pri programoch, ktoré z neho urobia dokonalú plošticu, potom sa pozrieme na to, ako ho možno sledovať, aj keď do neho nikto nevnikne, a skončíme pri telefónoch, ktoré si zločinci kupovali, aby ich nikto nepočúval.

#minitoc

== Odkaz, na ktorý neklikol

Firmu NSO Group založili v roku 2010 traja Izraelčania a firma mala prvú verziu Pegasu hotovú o rok neskôr. Takmer všetci jej výskumníci prišli z izraelskej vojenskej rozviedky. Firma program predáva len vládam a len so súhlasom izraelského ministerstva obrany, ktoré ho pokladá za vojenský vývozný tovar. Podľa firmy slúži na boj proti terorizmu a zločinu a jej zmluvy zakazujú použiť ho na čokoľvek iné. Mansúr nebol ani terorista, ani zločinec. Amnesty International ho po odsúdení vyhlásila za väzňa svedomia.

To, že na odkaz neklikol, ho nezachránilo. V marci 2017 ho emirátska polícia zatkla doma v Adžmáne a v máji 2018 ho súd v Abú Zabí odsúdil na desať rokov väzenia za to, čo písal na sociálnych sieťach. Najvyšší súd trest v decembri potvrdil. Jeho príbeh však zmenil to, čo svet vedel o odpočúvaní telefónov. Ukázal, že netreba vložiť plošticu do steny ani sa napojiť na vedenie. Stačí, aby človek, ktorého chcú sledovať, raz klikol (obrázok~@fig:mansur).

#figure(
  placement: auto,
  image("../obrazky/ch36/36-01-mansur.png", width: 45%),
  caption: [Ahmed Mansúr na kresbe, ktorú zverejnila americká organizácia Electronic Frontier Foundation počas kampane za jeho prepustenie. Kresba: EFF, CC~BY~3.0],
) <fig:mansur>

#karta-pristroja(
  [Pegasus],
  krajina: [Izrael],
  autor: [NSO Group, Herzlija],
  pouzivany: [od roku 2011; podľa firmy len vlády, so súhlasom izraelského ministerstva obrany],
  rozmery: [program bez hmotnosti a rozmerov, inštaluje sa na diaľku do telefónov iPhone a Android],
  napajanie: [batéria napadnutého telefónu],
  dosah: [celý svet, všade, kde má telefón signál; údaje posiela cez sieť skrytých serverov],
  odhalenie: [august 2016, vďaka odkazu, ktorý Ahmed Mansúr neotvoril a poslal výskumníkom Citizen Lab],
)

Pegasus je ploštica, akú si Lev Termen nemohol ani predstaviť. Ako mikrofón slúži Pegasu mikrofón telefónu, ako kamera kamera telefónu, energiu berie z batérie telefónu a cestou von je internetové pripojenie, ktoré majiteľ platí. Číta správy ešte predtým, ako ich aplikácie zašifrujú, a teda obchádza šifrovanie. Zbiera heslá, polohu, kontakty a fotografie a dokáže tajne zapnúť mikrofón. Ak sa nemôže dlhšie spojiť so svojimi servermi, sám sa zničí, aby nezostala stopa.

== Bez jediného kliknutia

Pri Mansúrovi potreboval Pegasus ešte pomoc obete: niekto musel kliknúť. Firma NSO a jej zákazníci sa však o pár rokov naučili, ako sa obísť aj bez nej. V máji 2019 zistil WhatsApp, že útočníci zneužívajú dieru v jeho hovoroch. Stačilo, aby obeti zavolali, a program sa nainštaloval, aj keď hovor nezdvihla. Neskôr sa ukázalo, že takto napadli asi tisícštyristo používateľov, medzi nimi novinárov, právnikov a aktivistov.

#pojem-box("nultý deň a útok bez kliknutia", slovnik: [nultý deň (_zero-day_): chyba v programe, o ktorej výrobca ešte nevie, a preto proti nej nemá opravu; útok bez kliknutia (_zero-click_): útok, pri ktorom obeť nemusí nič urobiť, ani otvoriť odkaz.])[
  Diera nultého dňa je chyba v programe, o ktorej výrobca ešte nevie. Nemal teda ani jeden deň na to, aby ju opravil, a preto sa jej hovorí nultý deň. Takéto diery sa kupujú a predávajú, a čím populárnejší je program, tým sú drahšie. Útok bez kliknutia je taký, pri ktorom obeť nemusí urobiť nič: neotvorí prílohu, neklikne na odkaz, len jej príde správa alebo hovor, ktorý telefón spracuje sám. Proti takému útoku nepomôže opatrnosť. Pomôže až aktualizácia, keď výrobca dieru odhalí a zavrie, a dovtedy aspoň režim, ktorý vypína najzraniteľnejšie funkcie telefónu.
]

V septembri 2021 našiel Citizen Lab na iPhone saudskoarabského aktivistu ešte dômyselnejší útok, ktorý výskumníci nazvali FORCEDENTRY, čiže vynútený vstup. Útočníci poslali cez aplikáciu iMessage súbor, ktorý sa vydával za obrázok. Telefón sa ho pri spracovaní pokúsil zobraziť a chyba v jeho programe na dekódovanie obrázkov útočníkom otvorila cestu dnu. Výskumníci z Googlu, ktorí útok v decembri rozobrali, ho na svojom blogu označili za jeden z technicky najprepracovanejších, aké videli. Apple dieru opravil šesť dní po tom, ako sa o nej dozvedel.

V júli 2021 sa Pegasus dostal na titulné strany. Novinárska organizácia Forbidden Stories a Amnesty International získali zoznam vyše päťdesiatich tisíc telefónnych čísel, ktoré si podľa nich vytypovali zákazníci NSO. Sedemnásť redakcií, od _The Guardian_ po _The Washington Post_, ich mesiace preverovalo pod spoločným názvom projekt Pegasus. Zoznam ešte nedokazoval, že telefóny niekto napadol, a firma tvrdila, že zoznam s Pegasom nemá nič spoločné. V časti telefónov, ktoré technici Amnesty preskúmali, však našli stopy programu. Medzi číslami na zozname bolo aj číslo francúzskeho prezidenta Emmanuela Macrona.

Najtemnejšia stopa viedla k vražde novinára Džamála Chášukdžího, ktorého v októbri 2018 zabili na saudskoarabskom konzuláte v Istanbule. Citizen Lab už v tom mesiaci uviedol, že Pegasus bol mesiace predtým nainštalovaný v telefóne saudskoarabského disidenta Umara Abdulazíza v Kanade, s ktorým si Chášukdží písal a plánoval spoločné projekty. Abdulazíz tvrdí, že program prezradil saudskoarabským úradom ich súkromnú kritiku vládcov. Firma NSO akúkoľvek účasť na vražde poprela.

Americký súd v decembri 2024 rozhodol, že NSO porušila zákony o počítačovej kriminalite, keď cez WhatsApp napadla tisícštyristo telefónov, a porota v máji 2025 jej nariadila zaplatiť vyše stošesťdesiatsedem miliónov dolárov. Sudkyňa v októbri 2025 sumu znížila asi na štyri milióny, firme však natrvalo zakázala útočiť na používateľov WhatsAppu. Spojené štáty ju už v novembri 2021 zaradili na zoznam firiem, ktorým americké spoločnosti nesmú bez povolenia nič predávať.

== Pegasus v Európe

Pegasus nekupovali len diktátori. Podľa zistení novinárov a výskumníkov ho používali aj vlády členských štátov Európskej únie. V Maďarsku sa medzi cieľmi objavili novinári a podnikatelia a v novembri 2021 predseda parlamentného výboru pre obranu Lajos Kósa ako prvý vysoký predstaviteľ priznal, že ministerstvo vnútra Pegasus kúpilo a používa. Nevidel na tom nič zlé a pripomenul, že veľké technologické firmy sledujú ľudí oveľa viac. V Grécku vypukla v roku 2022 aféra s iným programom tohto druhu s názvom Predator, ktorým podľa vyšetrovaní sledovali novinárov aj politikov. Európsky parlament zriadil vyšetrovací výbor, ktorý mal zistiť, ako členské štáty takéto programy používajú.

#medzitym[
  V susednom Poľsku sa Pegasus stal politickou aférou. Licenciu dohodli podľa dostupných správ premiéri Benjamin Netanjahu a Beata Szydłová v júli 2017. V decembri 2021 Citizen Lab oznámil, že programom napadli telefón advokáta Romana Giertycha a prokurátorky Ewy Wrzosekovej, ktorí kritizovali vládnu stranu Právo a spravodlivosť, a tridsaťtrikrát telefón opozičného senátora Krzysztofa Brejzu. Brejza viedol v roku 2019 volebnú kampaň opozície a jeho ukradnuté správy potom upravené použila v kampani proti opozícii štátna televízia. Senát zriadil vyšetrovací výbor a po zmene vlády zriadil v januári 2024 vyšetrovaciu komisiu aj Sejm. Bývalý líder Práva a spravodlivosti Jarosław Kaczyński pred ňou vypovedal, že Pegasus sa používal v súlade so zákonom a v deväťdesiatich deviatich prípadoch zo sto proti zločincom. Podľa vyšetrovania generálnej prokuratúry ho tri poľské služby v rokoch 2017 až 2022 použili proti 578 ľuďom.
]

== Kde práve ste

Telefón nemusí nikto napadnúť, aby prezradil, kde jeho majiteľ je. Robí to sám, celý deň, pretože bez toho by nefungoval. Aby mohol prijať hovor, musí sieť vedieť, ku ktorému vysielaču je pripojený, a operátor si to zaznamenáva. Polohu na metre určuje satelitný systém GPS, z ktorého ju potom používajú mapy, počasie, fitnes aplikácie aj reklamné siete. Aj telefón, ktorý nemá zapnutú GPS, sa prezradí sieťami Wi-Fi, ktoré vidí okolo seba, pretože firmy vedú databázy, kde ktorá sieť je.

#ako-to-funguje[
  Telefón zisťuje polohu viacerými spôsobmi naraz (obrázok~@fig:poloha). Operátor vie, ku ktorému vysielaču sa telefón hlási a ako silno ho počuje, a z viacerých vysielačov dokáže polohu určiť v meste na stovky metrov, na vidieku na kilometre. Satelity GPS posielajú presný čas a telefón z rozdielov v čase príchodu signálov vypočíta vlastnú polohu na niekoľko metrov. Zapnutá Wi-Fi zachytáva názvy a adresy okolitých sietí, a keďže ich polohy majú firmy v databázach, telefón vie, kde je, aj v budove, kam satelity nevidia. Polícia a tajné služby majú navyše falošné vysielače, známe ako IMSI catcher alebo podľa jedného výrobku Stingray. Zariadenie v aute alebo v lietadle sa tvári ako vysielač operátora a vysiela silnejšie ako skutočný. Telefóny v okolí sa k nemu samy prihlásia a prezradia svoje identifikačné čísla, a niektoré zariadenia dokážu odpočúvať aj hovory.
]

#figure(
  placement: auto,
  image("../obrazky/ch36/36-02-stingray.png", width: 80%),
  caption: [Falošný vysielač v aute: telefóny v okolí sa namiesto k skutočnému vysielaču operátora pripoja k nemu a ich spojenie ide cez zariadenie v aute. Kresba: EFF, CC~BY~3.0],
) <fig:stingray>

#figure(
  context scale(118%, reflow: true, schema-poloha(states.colors.get().primary)),
  caption: [Ako telefón prezrádza polohu: vysielače operátora, satelity GPS, okolité siete Wi-Fi a falošný vysielač. Zjednodušené, nie v mierke. Vlastná schéma],
) <fig:poloha>

Polohové údaje nezostávajú len u operátora. Aplikácie ich posielajú reklamným firmám a obchodníci s údajmi ich ďalej predávajú každému, kto zaplatí. Ako ľahko sa z nich dá zistiť, kto je kto, ukázal v roku 2021 prípad z Ameriky. Katolícky internetový časopis kúpil od obchodníka údaje o polohách telefónov, ktoré mali v údajne anonymných záznamoch len číselné označenie. Porovnaním s miestami, kde sa jeden z telefónov zdržiaval, novinári určili, komu patrí. Bol to vysoký úradník americkej biskupskej konferencie a údaje ukazovali, že používa zoznamovaciu aplikáciu pre gejov a chodí do gay barov. Po zverejnení z funkcie odstúpil. Údaje, o ktorých obchodníci tvrdia, že sú anonymné, sú anonymné len dovtedy, kým sa niekto nepozrie, kde telefón spí.

Ešte jednoduchšie sa poloha prezradí, keď ju ľudia zverejnia sami. V januári 2018 si študent bezpečnostných štúdií v austrálskom Sydney Nathan Ruser prezeral globálnu mapu behov, ktorú zverejnila športová aplikácia Strava. Mapa ukazovala, kade po celom svete behajú a jazdia na bicykli jej používatelia, a v mestách svietila ako nočná obloha. Ruser si všimol, že svieti aj tam, kde by nemala, uprostred púští v Sýrii a v Afganistane. Svetlé obrysy tvorili vojaci, ktorí behali okolo plotov a medzi budovami vojenských základní (obrázok~@fig:strava-ai). Na Twitteri napísal, že mapa nie je pre utajenie práve ideálna. Pentagón potom v auguste 2018 zakázal vojakom v nasadení používať polohové funkcie telefónov a hodiniek.

#figure(
  placement: auto,
  image("../obrazky/ch36/36-11-strava-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: trasy behov vojakov okolo plotu a medzi budovami vojenskej základne v púšti. Skutočná mapa Strava ukazovala len svietiace čiary na tmavom podklade, bez budov a plotov. Ilustrácia vytvorená umelou inteligenciou],
) <fig:strava-ai>

#co-by-ste-usudili[
  Ste veliteľom tajnej základne v púšti. Dozviete sa, že vaši vojaci roky behali okolo plota s hodinkami, ktoré trasy nahrávali do verejnej mapy, a že na nej je teraz vidieť obrys základne aj cesta, ktorou chodia na stráž. Čo urobíte so základňou, s vojakmi a s ich hodinkami? A čo by ste mohli z tých istých údajov vyčítať, keby ste boli na druhej strane plota?
]

Lekciu si nevzali k srdcu všetci. V januári 2025 francúzsky denník _Le Monde_ zistil, že na tej istej aplikácii majú verejné profily s vlastnými menami aj námorníci z ponorkovej základne Île Longue v Bretónsku, kde kotvia francúzske ponorky s jadrovými raketami. Z ich behov sa dalo odvodiť, kedy ponorky vyplávajú na hliadku. Francúzske námorníctvo odpovedalo, že nejde o veľké riziko.

== Telefóny pre zločincov

Zločinci vedia, že telefóny prezrádzajú, a preto si kupovali zvláštne. V Európe sa medzi nimi rozšírili telefóny siete EncroChat. Výrobca v nich vypol kameru, mikrofón aj GPS, mali šifrovaný chat a tajnú časť, ktorá sa zobrazila, len keď sa telefón zapol zvláštnou kombináciou tlačidiel. Stáli tisíc eur a ďalších tisíc päťsto za polročné predplatné a mali ich desiatky tisíc ľudí. Francúzska žandármeria však v roku 2020 so súhlasom súdu v Lille dostala do servera siete technický nástroj a s holandskou políciou a britskou agentúrou proti zločinu mesiace čítala správy. Keď si to v júni 2020 prevádzkovatelia všimli, poslali používateľom varovanie, aby telefóny zahodili. Bolo neskoro. Len britská polícia zatkla na základe správ vyše dvetisíc ľudí. O necelý rok neskôr, v marci 2021, rovnako skončila sieť Sky ECC so sedemdesiatimi tisíckami používateľov, ktorej správy dešifrovala belgická, holandská a francúzska polícia.

Najodvážnejší kúsok však urobila FBI. Keď v roku 2018 zrušila inú sieť pre zločincov, ponúkol sa jej jeden z jej distribútorov výmenou za miernejší trest, že vyvinie a medzi zločincami rozšíri nový šifrovaný telefón. Volal sa Anom a FBI s austrálskou federálnou políciou z neho urobili trójskeho koňa. Každá správa, ktorú si zločinci posielali, odišla v kópii aj polícii. Telefóny sa medzi gangmi šírili odporúčaniami, pretože ich vychválili sami zločinci, a polícia za necelé tri roky zachytila podľa Europolu dvadsaťsedem miliónov správ zo sto krajín. Polícia potom 8.~júna 2021 zasiahla vo vyše desiatke krajín naraz, zatkla vyše osemsto ľudí a zaistila osem ton kokaínu a vyše dvesto päťdesiat zbraní. Zločinci, ktorí si kupovali telefóny, aby ich nikto nepočúval, si ich v skutočnosti kúpili od tých, pred ktorými sa skrývali.

== Ako sa brániť

Proti Pegasu sa bežný človek ubrániť nedokáže a väčšinou ani nemusí, pretože jeden útok stojí veľa peňazí a každá použitá diera hrozí, že ju niekto odhalí a výrobca zavrie. Pegasus je zbraň na ľudí, o ktorých sa vláda zaujíma: novinárov, opozičných politikov, aktivistov a advokátov. Pre nich je najdôležitejšie aktualizovať telefón hneď, ako príde nová verzia, pretože väčšina útokov zneužíva diery, ktoré výrobca medzitým opravil. Apple v roku 2022 pridal do iPhonov zvláštny režim pre ľudí, ktorým takýto útok hrozí. Vypína v ňom funkcie, cez ktoré sa útočníci najčastejšie dostávali dnu, napríklad automatické spracovanie príloh v správach. Amnesty International zverejnila nástroj, ktorým môžu odborníci v zálohe telefónu hľadať stopy Pegasu.

Proti sledovaniu polohy pomôže viac opatrnosti: vypnúť polohu aplikáciám, ktoré ju nepotrebujú, nezdieľať trasy behov a pamätať, že údaje, ktoré raz odídu z telefónu, sa už nedajú vziať späť. Úplne sa však neschová nikto, kto nosí telefón. Operátor vie, kde telefón je, kým je zapnutý, a štát sa to od neho v každej krajine môže dozvedieť, so súhlasom sudcu alebo bez neho.

Od erbu v Spaso House sa ploštica zmenšila na program a od pásky na dverách Watergate na odkaz v správe. Pegasus však stále robí to isté ako všetky ploštice pred ním: počúva a kradne informácie. V tých istých rokoch, keď vlády kupovali Pegasus, sa ukázalo, že program dokáže viac ako kradnúť. V roku 2010 objavili bezpečnostní odborníci v počítačoch iránskeho jadrového programu program, ktorý nepočúval, ale ničil. Riadil centrifúgy na obohacovanie uránu tak, aby sa rozbili, a operátori na obrazovkách pritom videli, že je všetko v poriadku.

#na-cestach[
  Citizen Lab sídli na Munkovej škole globálnych záležitostí a verejnej politiky Torontskej univerzity v Kanade. Ponorková základňa Île Longue leží na polostrove Crozon v Brestskej zátoke v Bretónsku. Do jej areálu sa bez povolenia nedostane nikto, no ako ukázal _Le Monde_, mnohé o jej živote sa dalo zistiť z verejnej aplikácie.
]

#na-zamyslenie[
  Pegasus sa predáva len vládam a podľa výrobcu slúži na boj proti teroristom a zločincom. Rovnaký nástroj však našli v telefónoch novinárov, advokátov a opozičných politikov, aj v štátoch Európskej únie, kde odpočúvanie povoľuje sudca. Stačí na ochranu súkromia, keď o použití takého programu rozhoduje súd, ak sudca nevie, čo všetko program dokáže? A mali by sa programy, ktoré ovládnu celý telefón, predávať vôbec, aj keby ich kupovali len demokratické vlády?
]

#zhrnutie[
  - Aktivista *Ahmed Mansúr* v auguste 2016 neklikol na odkaz v SMS a poslal ho výskumníkom *Citizen Lab*. Za odkazom našli *Pegasus* izraelskej firmy NSO Group, ktorý by cez tri neznáme diery ovládol jeho iPhone. Mansúr dostal v roku 2018 v Emirátoch desať rokov väzenia.
  - Novšie útoky Pegasu nepotrebujú ani kliknutie: zmeškaný hovor cez WhatsApp (2019) či podvrhnutý obrázok v iMessage (*FORCEDENTRY*, 2021). Americký súd v rokoch 2024 a 2025 uznal NSO za zodpovednú za napadnutie 1~400 používateľov WhatsAppu.
  - Pegasus používali aj vlády v Európskej únii, napríklad v *Maďarsku* a v *Poľsku*, kde ho podľa prokuratúry použili proti 578 ľuďom.
  - Telefón prezrádza polohu cez vysielače, GPS a siete Wi-Fi, polohové údaje sa predávajú a mapa behov *Strava* v roku 2018 odhalila vojenské základne.
  - Polícia prenikla do šifrovaných sietí zločincov *EncroChat* (2020) a *Sky ECC* (2021) a FBI so spojencami zločincom sama predávala telefóny *Anom* (zásah 8. júna 2021).
]
