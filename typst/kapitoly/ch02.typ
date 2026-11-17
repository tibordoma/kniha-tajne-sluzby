#import "@preview/bookly:5.3.0": *
#import "../styl.typ": *

// ---------------------------------------------------------------------
// Caesarov posun: dva riadky abecedy (kreslené v Typste)
// ---------------------------------------------------------------------
#let caesar-posun(k) = context {
  let p = states.colors.get().primary
  let abc = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".clusters()
  let bunka(t, farba, tucne: false) = box(width: 100%, height: 1.25em, fill: farba,
    align(center + horizon, text(size: 0.78em, weight: if tucne { "bold" } else { "regular" }, t)))
  set par(first-line-indent: 0pt)
  grid(
    columns: (auto,) + (1fr,) * 26,
    column-gutter: 1pt,
    row-gutter: 2pt,
    align: horizon,
    text(size: 0.7em, fill: p.darken(30%))[otvorený text#h(0.4em)],
    ..abc.map(c => bunka(c, p.lighten(90%))),
    text(size: 0.7em, fill: p.darken(30%))[šifrový text#h(0.4em)],
    ..abc.enumerate().map(((i, c)) => bunka(text(fill: white, abc.at(calc.rem(i + k, 26))), p, tucne: true)),
  )
}

// ---------------------------------------------------------------------
// Polybiov štvorec v dnešnej podobe (I a J v jednom poli)
// ---------------------------------------------------------------------
#let polybiov-stvorec = context {
  let p = states.colors.get().primary
  let riadky = ("ABCDE", "FGHIK", "LMNOP", "QRSTU", "VWXYZ")
  set par(first-line-indent: 0pt)
  table(
    columns: (2.2em,) * 6,
    rows: 2em,
    align: center + horizon,
    stroke: 0.5pt + p.lighten(60%),
    fill: (x, y) => if x == 0 or y == 0 { p } else { none },
    [], ..range(1, 6).map(i => text(fill: white, weight: "bold", str(i))),
    ..riadky.enumerate().map(((i, r)) => (
      text(fill: white, weight: "bold", str(i + 1)),
      ..r.clusters().map(c => if c == "I" { [I/J] } else { [#c] }),
    )).flatten(),
  )
}

= Tajné písmo: od vytetovanej hlavy po frekvenčnú analýzu

#casova-os(("starovek", "stredovek a renesancia"))

#uvodna-scena[
  V Súsach, hlavnom meste Perzskej ríše, žil okolo roku 500 pred~n.~l. muž, ktorému nič nechýbalo okrem slobody. Histiaios bol kedysi vládcom gréckeho prístavného mesta Milétos na pobreží dnešného Turecka a perzský kráľ Dareios si ho vážil natoľko, že ho povolal k sebe ako radcu. Odísť však nesmel. Doma v Miléte vládol jeho zať Aristagoras a Histiaios tušil, že ak sa Gréci na pobreží vzbúria, kráľ ho pošle vzburu upokojiť a on sa konečne dostane domov. Musel teda Aristagorovi poslať správu, ktorá by ho k vzbure povzbudila. Cesty však strážili kráľovi muži a každý list by mohli otvoriť. Histiaios si preto zavolal najvernejšieho otroka, dal mu oholiť hlavu a na holú kožu mu vypichať správu. Potom čakal. Týždeň za týždňom sledoval, ako otrokovi rastú vlasy, a keď správu úplne zakryli, poslal ho na cestu. Otrok neniesol nijaký list. Mal pre Aristagora len jedinú ústnu prosbu: aby ho oholil a pozrel sa mu na hlavu.
]

#figure(
  placement: auto,
  image("../obrazky/ch02/02-10-histiaios-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: Histiaios v Súsach sleduje, ako tetovač vypichuje správu na oholenú hlavu otroka. Ilustrácia vytvorená umelou inteligenciou],
) <fig:histiaios-ai>

Správa došla a v roku 499 pred~n.~l. sa grécke mestá na pobreží Malej Ázie vzbúrili proti perzskej nadvláde. Povstanie trvalo šesť rokov a skončilo sa porážkou, no Histiaiov plán vyšiel aspoň čiastočne: kráľ ho naozaj poslal na pobrežie. Príbeh zaznamenal grécky dejepisec Herodotos @herodotos1920 a stal sa najslávnejšou ukážkou toho, ako možno správu prepašovať cez hranicu, ktorú stráži nepriateľ. Pri všetkej dômyselnosti mal však Histiaiov trik dve slabiny. Bol neznesiteľne pomalý a stačilo, aby niektorý strážca pojal podozrenie a otroka oholil, a tajomstvo bolo prezradené.

V prvej kapitole sme videli, že správa od vyzvedača má cenu len vtedy, ak sa dostane domov. Táto kapitola rozpráva, ako sa ľudia naučili posielať správy tak, aby ich cestou nikto nemohol prečítať. Uvidíme, že na to existujú dve cesty: správu sa dá ukryť, alebo zamknúť. A uvidíme aj to, že na každý zámok sa skôr či neskôr nájde niekto, kto ho dokáže otvoriť. V Bagdade 9. storočia napokon jeden učenec prišiel na postup, ktorým sa dali prečítať takmer všetky šifry, aké dovtedy ľudstvo poznalo, a na ktorý Európa prišla až o šesť storočí neskôr.

#minitoc

== Ukryť, alebo zamknúť?

Herodotos rozpráva ešte jeden príbeh o tajnej správe z perzského dvora a ten sa mu možno páčil ešte viac. Spartský kráľ Démaratos, ktorého vlastní krajania zosadili z trónu, žil ako vyhnanec v Súsach, keď sa kráľ Xerxes rozhodol vytiahnuť proti Grécku. Či chcel svojich krajanov varovať zo starej lásky, alebo z trpkej škodoradosti, si Herodotos netrúfa posúdiť. Démaratos vzal dvojitú drevenú tabuľku, akú Gréci používali na písanie, a zoškrabal z nej vosk. Plán perzského kráľa vyryl priamo do dreva a potom tabuľku znova zalial voskom, takže vyzerala ako čistá, nepopísaná tabuľka. Strážcovia na cestách ju nechali prejsť. V Sparte si však s ňou nevedeli rady. Prázdna tabuľka od vyhnanca v Súsach, čo to môže znamenať? Prišla na to až Gorgó, dcéra kráľa Kleomena a manželka Leónida, ktorý o niekoľko rokov neskôr padne v priesmyku Termopyly. Poradila, aby vosk zoškrabali, a pod ním našli správu (obrázok~@fig:gorgo-ai).

#figure(
  placement: auto,
  image("../obrazky/ch02/02-11-gorgo-ai.jpg", width: 100%),
  caption: [Gorgó zoškrabuje vosk z Démaratovej tabuľky a starší Sparťania prekvapene sledujú, ako sa pod ním objavujú písmená. Ilustrácia vytvorená umelou inteligenciou],
) <fig:gorgo-ai>

Démaratos aj Histiaios ukryli samotnú existenciu správy. Kto by o nej nevedel, prešiel by okolo nej bez povšimnutia. Grécky vojenský spisovateľ Aineias Taktikos, ktorý v 4. storočí pred~n.~l. napísal príručku o obrane obliehaného mesta, venoval takým trikom celú kapitolu @aineias1923. Radí do nevinného listu nenápadne označiť bodkami písmená, ktoré po prečítaní dajú tajnú správu. Inokedy treba poslať posla s obyčajným listom a bez jeho vedomia mu do podrážky sandála zašiť tenký plech s textom. Ženy vraj môžu nosiť správy na tenkých olovených plieškoch zvinutých namiesto náušníc. Aineias opisuje aj jazdca, ktorý mal pri výpade spadnúť z koňa, nechať sa zajať a v nepriateľskom tábore odovzdať papyrus zašitý pod plátmi pancierika, a mechúr popísaný atramentom, ktorý sa nafúkne vnútri fľašky, naleje sa doňho olej a fľaška putuje do mesta ako obyčajný tovar. A za „najtajnejší spôsob zo všetkých“ považuje správu bez jediného písmena: kostičku s dvadsiatimi štyrmi dierkami, ktoré zodpovedajú písmenám gréckej abecedy, a niť, ktorá cez ne prechádza v poradí slov. Kto nevie, čo hľadať, uvidí v nej len hračku s namotaným špagátom.

#pojem-box("steganografia", slovnik: [ukrývanie správy tak, aby nikto netušil, že vôbec existuje (vytetovaná hlava, neviditeľný atrament, mikrobodka). Na rozdiel od kryptografie, ktorá správu nechá na očiach, ale urobí ju nečitateľnou.])[
  Ukrývanie správy tak, aby nikto netušil, že vôbec existuje: pod vlasmi, pod voskom, v podrážke či neviditeľným atramentom. Slovo pochádza z gréckeho _steganos_, „zakrytý“, a _grafein_, „písať“. Jej opakom je _kryptografia_ (z gréckeho _kryptos_, „skrytý“), ktorá správu neskrýva, ale mení ju tak, aby jej nerozumel nik, kto nepozná tajomstvo, ako ju čítať.
]
#do-slovnika("kryptografia")[šifrovanie: premena správy na text, ktorému nerozumie nikto, kto nepozná postup a kľúč. Správa ostáva na očiach, ale je „zamknutá“.]

Steganografia má jednu veľkú prednosť: nevzbudí podozrenie. Zašifrovaný list každému strážcovi prezradí, že nesie tajomstvo, kým čistá tabuľka či obyčajný posol nie. Má však aj veľkú slabinu. Keď ju niekto odhalí, správa leží pred ním celá a čitateľná. Stačí, aby strážca, ktorý už raz počul o vytetovaných hlavách, siahol po britve. Preto ľudia hľadali aj druhú cestu: nechať správu na očiach, ale zamknúť ju tak, aby ju bez kľúča nikto neprečítal.

== Prvé šifry

Najstaršie pokusy meniť písmo zámerne nie sú vojenské. Okolo roku 1900 pred~n.~l. dal vytesať jeden vznešený Egypťan do steny svojej hrobky nápis, v ktorom pisár nahradil bežné hieroglyfy menej obvyklými a hral sa s ich zvukmi. Nebola to ešte šifra, ktorá by niečo tajila. Skôr hádanka, ktorá mala okoloidúceho zaujať a dodať nápisu na vážnosti. O niekoľko storočí neskôr, okolo roku 1500 pred~n.~l., zapísal remeselník v Mezopotámii na hlinenú tabuľku recept na glazúru na keramiku a klinové znaky v ňom zámerne zamieňal za iné, menej obvyklé. Tu už ide o skutočné tajomstvo, hoci nie štátne, ale obchodné. Dobrá glazúra bola peniaze a recept nemal skončiť u konkurencie.

Biblia ukrýva šifru, ktorú si čitatelia dlho ani nevšimli. Prorok Jeremiáš hovorí na dvoch miestach o kráľovi a meste Šešak, ktoré nikde inde neexistuje. Vykladači si však všimli, že ak v hebrejskej abecede zameníme prvé písmeno za posledné, druhé za predposledné a tak ďalej, zmení sa Šešak na Bábel, teda Babylon. Tento postup sa podľa prvých a posledných písmen hebrejskej abecedy (_alef, tav, bet, šin_) nazýva atbaš. Prečo Jeremiáš meno Babylonu zakryl, nevieme. Možno z opatrnosti, možno len ako básnický prostriedok. Aj v Indii sa tajné písmo pokladalo za užitočnú zručnosť: _Kámasútra_ ho počíta medzi šesťdesiatštyri umení, ktoré by mal ovládať vzdelaný človek, a radí ho najmä milencom. Ako presne vyzeralo, však nevieme.

#pojem-box("šifra a kód", slovnik: [šifra mení jednotlivé písmená (zámenou alebo prešmykom) podľa kľúča; kód nahrádza celé slová či vety dohodnutými slovami alebo číslami z kódovej knihy.])[
  _Šifra_ pracuje s jednotlivými písmenami: každé nahradí iným znakom (zámena, odborne substitúcia) alebo ich poprehadzuje (prešmyk, transpozícia). _Kód_ nahrádza celé slová alebo vety dohodnutými slovami či číslami z kódovej knihy, napríklad „zlatá ryba“ namiesto „útok sa začne zajtra“. Pôvodnej správe sa hovorí _otvorený text_, zašifrovanej _šifrový text_. _Kľúč_ je tajomstvo, ktoré musia poznať odosielateľ aj príjemca: o koľko sa posúvajú písmená, ktorá abeceda nahrádza ktorú, aká hrubá je palica.
]
#do-slovnika("kľúč")[tajomstvo, ktoré musí poznať odosielateľ aj príjemca šifrovanej správy, aby ju mohli zašifrovať a rozšifrovať.]
#do-slovnika("zámena (substitúcia)")[šifra, v ktorej sa každé písmeno nahradí iným písmenom alebo znakom.]
#do-slovnika("prešmyk (transpozícia)")[šifra, v ktorej písmená ostanú tie isté, ale poprehadzujú sa podľa dohodnutého pravidla.]

== Palica a fakle

Najznámejšou šifrou antického Grécka je spartská skytalé. Grécky životopisec Plutarchos ju opisuje v životopise vojvodcu Lysandra takto: keď spartskí úradníci, eforovia, vysielali vojvodcu do poľa, dali vyrobiť dve presne rovnako hrubé a dlhé palice. Jednu si nechali a druhú dostal vojvodca. Keď mu chceli poslať tajný rozkaz, namotali na svoju palicu dlhý úzky pásik pergamenu, závit vedľa závitu, a napísali naň správu pozdĺž palice. Odmotaný pásik niesol len rad písmen bez súvislosti. Až keď ho vojvodca namotal na svoju palicu, písmená sa zoradili do riadkov @plutarchos1916. Práve takýmto pásikom eforovia odvolali domov aj samotného Lysandra, keď sa naňho sťažoval perzský miestodržiteľ.

#ako-to-fungovalo[
  Skytalé je prešmyková šifra: písmená ostávajú tie isté, mení sa len ich poradie. Ak má palica taký obvod, že sa na jeden závit zmestí napríklad päť písmen pod sebou, potom na odmotanom pásiku nasleduje po prvom písmene správy šieste, potom jedenáste, šestnáste a tak ďalej. Kľúčom je hrúbka palice (obrázok~@fig:skytale). Kto ju nepozná, môže pásik skúšať namotávať na palice rôznej hrúbky, kým sa písmená nezoradia do zmysluplných slov. Pri niekoľkých desiatkach pokusov sa to podarí aj bez akejkoľvek teórie.
]

#figure(
  placement: auto,
  image("../obrazky/ch02/02-03-skytale.jpg", width: 32%),
  caption: [Moderná rekonštrukcia skytalé: na palici vľavo sa pásik namotal nesprávne, na palici vpravo sa písmená zoradili do čitateľného textu. Foto: Burkhard Mücke, CC~BY-SA~4.0],
) <fig:skytale>

#mytus[
  Skytalé sa uvádza takmer v každej knihe o šifrách ako prvý šifrovací prístroj dejín. Americký historik Thomas Kelly však v roku 1998 upozornil, že najstaršie grécke texty, ktoré skytalé spomínajú, o šifrovaní nehovoria nič @kelly1998. Slovo _skytalé_ v nich označuje jednoducho úradnú spartskú správu alebo palicu, na ktorej sa nosila, a Plutarchos, ktorý písal o päťsto rokov neskôr, si jej tajný mechanizmus možno domyslel. Ak skytalé naozaj niečo zabezpečovala, mohla skôr overovať, že správa prichádza od eforov, a nie od podvodníka. Šifrou v pravom zmysle slova byť nemusela.
]

O dve storočia neskôr opísal grécky dejepisec Polybios zariadenie, ktoré správu nešifrovalo, ale prenášalo na diaľku rýchlosťou svetla. Signálne ohne poznali Gréci aj predtým, no oheň dokázal oznámiť len vopred dohodnutú správu, napríklad „nepriateľ prichádza“. Ak sa stalo niečo nečakané, bol zbytočný. Polybios preto zdokonalil nápad dvoch mužov, Kleoxena a Démokleita @polybios1925. Grécku abecedu rozdelili na päť tabuliek po päť písmen. Signalista zdvihol vľavo za zástenou toľko fakieľ, koľkú tabuľku má príjemca vziať, a potom vpravo toľko fakieľ, koľké písmeno na nej má zapísať. Príjemca sledoval obe strany cez dve zameriavacie rúry a písmeno po písmene skladal správu. Bola to pomalá, no jedna z prvých skutočných telegrafií dejín, schopná preniesť akúkoľvek správu.

#figure(
  polybiov-stvorec,
  kind: table,
  caption: [Polybiov štvorec v dnešnej podobe pre latinskú abecedu. Každé písmeno je dané dvoma číslami, riadkom a stĺpcom: S je 4 – 3, teda štyri fakle vľavo a tri vpravo. Polybios mal pre 24 písmen gréckej abecedy päť tabuliek, posledná bola o jedno písmeno kratšia],
) <tab:polybios>

Polybiov nápad prežil svoju dobu o dvetisíc rokov. Keď sa každé písmeno dá vyjadriť dvoma číslami, dá sa vyťukať aj na stenu väzenskej cely: tak sa už v 19. storočí dorozumievali politickí väzni v cárskych väzniciach a v 60. rokoch 20. storočia americkí piloti zajatí vo Vietname.

== Caesar posúva abecedu

Zatiaľ čo o Spartanoch a ich palici sa historici prú, o tom, ako šifroval Julius Caesar, máme svedectvo, ktoré nespochybňuje nik. Rímsky životopisec Suetonius, ktorý mal ako cisársky tajomník prístup k archívom, opísal Caesarove listy takto:

#z-pramena[Suetonius, Božský Julius 56, vlastný preklad, porovnaj @suetonius1914][
  Ak mal niečo dôverné povedať, písal to šifrou, teda tak zmenil poradie písmen abecedy, že sa z toho nedalo vyčítať ani slovo. Ak by ich niekto chcel rozlúštiť a pochopiť ich zmysel, musí namiesto A dosadiť štvrté písmeno, teda D, a tak ďalej s ostatnými.
]

Caesarova šifra je zámena v najjednoduchšej podobe: celá abeceda sa posunie o tri miesta, takže z A sa stane D, z B sa stane E a z posledných písmen abecedy sa znova začína od začiatku (obrázok~@fig:caesar). Caesarov nástupca Augustus to robil ešte jednoduchšie. Podľa toho istého Suetonia posúval písmená len o jedno miesto a namiesto toho, aby sa na konci abecedy vrátil na jej začiatok, písal za X dve písmená AA. Rímski úradníci, ktorí také listy dostávali, zrejme veľa námahy s lúštením nemali.

#figure(
  caesar-posun(3),
  kind: image,
  caption: [Caesarova šifra s posunom o tri miesta v dnešnej abecede. Horný riadok je otvorený text, dolný šifrový: z PRÍSNE TAJNÉ sa stane SULVQH WDMQH],
) <fig:caesar>

Proti nevzdelanému poslovi alebo náhodnému zlodejovi stačila aj takáto šifra. Proti premýšľavému protivníkovi nie. Caesarova šifra má totiž len toľko kľúčov, koľko je písmen v abecede mínus jedna: v dnešnej abecede s dvadsiatimi šiestimi písmenami len dvadsaťpäť. Kto dostane do rúk zašifrovaný list a tuší, že ide o posun, vyskúša prvé slovo s posunom o jedno miesto, potom o dve a tak ďalej. Najneskôr pri dvadsiatom piatom pokuse sa mu z nezmyselných písmen vynorí latinčina. Odborníci tomuto postupu hovoria útok hrubou silou a je to najjednoduchší spôsob lúštenia: vyskúšať všetky kľúče jeden po druhom.

#vyskusajte-si[
  Táto správa je zašifrovaná Caesarovou šifrou s posunom o tri miesta. Pomocou obrázka~@fig:caesar ju rozlúštite (diakritiku sme vynechali, ako to pri šifrách býva zvykom):

  #align(center, text(weight: "bold", tracking: 0.08em)[QHSULDWHO FLWD QDVH OLVWB])
][
  Každé písmeno posunieme o tri miesta späť (Q → N, H → E, S → P…): *NEPRIATEL CITA NASE LISTY*, teda „nepriateľ číta naše listy“.
]

Šifra by bola oveľa bezpečnejšia, keby sa abeceda neposúvala, ale úplne poprehadzovala, napríklad tak, že A nahradí W, B nahradí J, C nahradí X a tak ďalej bez akéhokoľvek pravidla. Takýchto zámen existuje 26 faktoriál, teda číslo s dvadsiatimi siedmimi číslicami, a keby ich niekto skúšal jednu po druhej rýchlosťou miliardy za sekundu, trvalo by mu to takmer tak dlho, ako existuje vesmír. Starovekí šifranti takéto zámeny poznali a celé stáročia ich pokladali za nerozlúštiteľné. Mali pravdu, pokiaľ šlo o hrubú silu. Mýlili sa však v tom, že hrubá sila je jediná cesta.

== Bagdad: muž, ktorý počítal písmená

V 9. storočí patril Bagdad k najväčším mestám sveta. Abbásovskí kalifovia ho založili v roku 762 na brehu Tigrisu a do niekoľkých desaťročí z neho urobili centrum ríše, ktorá sa tiahla od Stredozemného mora po Indiu. Kalifovia podporovali učencov, platili prekladateľov a v takzvanom Dome múdrosti dávali prekladať do arabčiny grécke, perzské a indické knihy o filozofii, lekárstve, matematike a astronómii. A ríša, ktorá vyberala dane od Egypta po Strednú Áziu, potrebovala aj spoľahlivú poštu a úradníkov, ktorí vedeli, ako chrániť tajné listiny.

#osobnost("Al-Kindí (asi 801 – 873)")[
  Abú Júsuf Jakúb ibn Isḥák al-Kindí sa narodil v meste Kúfa v dnešnom Iraku a vzdelanie získal v Bagdade. Abbásovskí kalifovia ho poverili dohľadom nad prekladmi gréckych filozofov a vedcov do arabčiny a on sám napísal stovky spisov o filozofii, matematike, lekárstve, optike, hudbe aj astronómii. Arabi ho nazývajú „filozofom Arabov“, pretože ako prvý spájal islamskú vieru s myslením Aristotela a Platóna. Spis o lúštení šifier bol v jeho diele len jedným z mnohých, no dnes je z nich možno najslávnejší.
]

Arabskí učenci mali pre lúštenie šifier zvláštnu prípravu. Celé generácie skúmali text Koránu a zbierky výrokov proroka Mohameda tak podrobne, že počítali, ako často sa v nich vyskytujú jednotlivé slová a písmená, aby rozlíšili staršie zjavenia od mladších a pravé výroky od podvrhnutých. Kto takto strávi život nad textom, nevyhnutne si všimne, že písmená nie sú rovnocenné. Niektoré sa opakujú na každom riadku, iné sa objavia raz za celú stranu. Už v 8. storočí zostavil gramatik al-Chalíl z Basry knihu o šifrovaných správach, v ktorej sa pokúsil vypočítať všetky možné arabské slová. A al-Kindí, ktorý bol filozof aj matematik, z toho pozorovania urobil metódu.

#figure(
  placement: auto,
  image("../obrazky/ch02/02-12-alkindi-ai.jpg", width: 100%),
  caption: [Ako to mohlo vyzerať: učenec v bagdadskom Dome múdrosti počíta, koľkokrát sa v texte opakujú jednotlivé písmená. Ilustrácia vytvorená umelou inteligenciou],
) <fig:alkindi-ai>

Jeho _Spis o lúštení šifrovaných listov_ upadol na stáročia do zabudnutia. Bádatelia ho z istanbulského archívu vydali až koncom 20. storočia @singh1999 (obrázok~@fig:alkindi-rukopis). Postup, ktorý v ňom al-Kindí opísal, je taký jednoduchý, že ho dokáže pochopiť každý, kto vie čítať a počítať.

#z-pramena[al-Kindí, Spis o lúštení šifrovaných listov, vlastný preklad, porovnaj @singh1999][
  Jeden zo spôsobov, ako rozlúštiť šifrovanú správu, ak poznáme jej jazyk, je nájsť iný text v tom istom jazyku, dosť dlhý na to, aby zaplnil jeden list, a spočítať, koľkokrát sa v ňom vyskytuje každé písmeno. Najčastejšie písmeno nazveme „prvým“, druhé najčastejšie „druhým“, ďalšie „tretím“ a tak ďalej. Potom sa pozrieme na šifrový text, ktorý chceme rozlúštiť, a zoradíme aj jeho znaky. Najčastejší znak nahradíme „prvým“ písmenom, druhý najčastejší „druhým“ a tak ďalej, až kým nevystriedame všetky znaky šifry.
]

#figure(
  placement: auto,
  image("../obrazky/ch02/02-05-alkindi-rukopis.png", width: 42%),
  caption: [Prvá strana al-Kindího spisu o lúštení šifier z 9. storočia, najstaršieho známeho opisu frekvenčnej analýzy. Voľné dielo],
) <fig:alkindi-rukopis>

Na tom postupe je geniálne to, že sa nestará o kľúč. Šifrant mohol abecedu poprehadzovať akokoľvek a vybrať si ktorúkoľvek z tých nepredstaviteľne mnohých zámen. Jednu vec však zmeniť nemohol: v jeho správe sa každé písmeno opakuje rovnako často ako v bežnom jazyku, len je prezlečené za iný znak. Prezlečenie zakryje tvár, ale nie postavu. V každom jazyku majú písmená svoju typickú početnosť, akýsi odtlačok prsta, ktorý sa nedá zmazať zámenou (obrázok~@fig:frekvencia).

#ako-to-fungovalo[
  Frekvenčná analýza krok za krokom: spočítame, koľkokrát sa v šifrovom texte vyskytuje každý znak, a zoradíme ich od najčastejšieho. Najčastejší znak bude v slovenskom texte s veľkou pravdepodobnosťou A alebo O, ďalšie E a I. V krátkych textoch sa však poradie môže trochu posunúť, a preto sa postup kombinuje s ďalšími stopami. Jednopísmenové slová sú v slovenčine takmer vždy A, V, Z, S, K, O alebo I. Niektoré dvojice písmen sa opakujú často (NE, NA, PO, ST), iné takmer nikdy. Keď sa podarí uhádnuť niekoľko písmen, začnú sa v šifrovom texte vynárať kúsky slov a zvyšok sa doplní ako v krížovke.
]

#figure(
  placement: auto,
  image("../obrazky/ch02/02-01-frekvencia-pismen.svg", width: 100%),
  caption: [Ako často sa vyskytujú písmená v slovenskom texte, v percentách. Vypočítané z vyše 500~000 písmen bežného slovenského textu, písmená s diakritikou sú zarátané k základným (á k A, č k C). Písmeno Q sa v slovenských textoch prakticky nevyskytuje],
) <fig:frekvencia>

Al-Kindí tak ako prvý opísal kryptoanalýzu, umenie lúštiť šifry bez znalosti kľúča. Jeho nasledovníci ju rozvinuli. Ibn ad-Durajhim z Mosulu v 14. storočí podrobne opísal osem rôznych šifrových systémov a egyptský úradník al-Kalkašandí zaradil kapitolu o šifrách do obrovskej, štrnásťzväzkovej príručky pre pisárov štátnej kancelárie, ktorú dokončil v roku 1412. V arabskom svete bolo lúštenie šifier súčasťou vzdelania úradníkov o celé storočia skôr, než o ňom niekto začal uvažovať v Európe.

#do-slovnika("kryptoanalýza")[lúštenie šifier bez znalosti kľúča; jej najstaršou metódou je frekvenčná analýza.]
#do-slovnika("frekvenčná analýza")[lúštenie zámennej šifry podľa toho, ako často sa vyskytujú jednotlivé znaky: najčastejší znak zodpovedá najčastejšiemu písmenu jazyka. Prvý ju opísal al-Kindí v 9. storočí.]

#vyskusajte-si[
  Tento slovenský text o vyzvedačoch je zašifrovaný zámennou šifrou: každé písmeno abecedy nahradilo iné, bez akéhokoľvek pravidla. Medzery medzi slovami sme ponechali a diakritiku vynechali. Rozlúštite ho rovnako ako al-Kindí. Spočítajte znaky, porovnajte ich s grafom na obrázku~@fig:frekvencia a nezabudnite na jednopísmenové slová.

  #align(center, block(width: 92%, text(size: 0.92em, weight: "bold", tracking: 0.04em, hyphenate: false)[
    NFDNUBWX LZEK STKEH BI LUEHW AUAWSWBAU W ZJFHINWH EW HWL CBU EW AKCHI AUSFHW WC AKUXI DKEHK AWSKEU HI HWOAFL SKELIL W SIEVU HI SI XVINUCZ CHITULZ NUTK AUSTKWHUV NEWC LIDU VKEH DWXYFHKH W ESIXKHWH N AIL DAWCF CHI NKU CHITU SKELUAW EW N AWEUO TUXK ISWCZOZ AWOXWEHUOEKU HUA STUXKHW WO ESTWNZ CHITZ AKCBF AULWV NKBKUH
  ]))
][
  Najčastejšie znaky šifrového textu sú W, U a H. W stojí aj samostatne ako jednopísmenové slovo, a tak je to A. Zodpovedá to aj grafu, podľa ktorého je A v slovenčine najčastejšie. Odhalený text znie: *VYZVEDAC MUSI PRIST DO MESTA NENAPADNE A UBYTOVAT SA TAM KDE SA NIKTO NEPYTA AK NIECO ZISTI NAPISE TO TAJNYM PISMOM A POSLE TO PO CLOVEKU KTOREMU VERI NEPRIATEL VSAK MOZE LIST ZACHYTIT A SPOCITAT V NOM ZNAKY KTO VIE KTORE PISMENA SA V NASEJ RECI OPAKUJU NAJCASTEJSIE TEN PRECITA AJ SPRAVU KTORU NIKDY NEMAL VIDIET.* Kľúčom bola zámena A → W, B → J, C → X, D → B, E → U, F → G, G → M, H → Y, I → K, J → O, K → C, L → V, M → L, N → A, O → I, P → S, Q → R, R → T, S → E, T → H, U → Z, V → N, W → Q, X → P, Y → F, Z → D. V takomto krátkom texte je poradie početností trochu iné ako v grafe (napríklad T je tu častejšie ako O), preto pomáhajú jednopísmenové slová a časté dvojice písmen.
]

Frekvenčná analýza sa stala aj obľúbeným námetom literatúry. Čitatelia detektívok ju poznajú lepšie, ako tušia.

#kniha-box("Edgar Allan Poe: Zlatý chrobák (1843)")[
  V Poeovej poviedke nájde podivín William Legrand na pobreží Južnej Karolíny kúsok pergamenu, na ktorom sa po zohriatí nad ohňom objaví rad čísel a znakov (obrázok~@fig:zlaty-chrobak). Legrand ho rozlúšti presne ako al-Kindí: spočíta, že najčastejším znakom je osmička, usúdi, že to bude E, najčastejšie písmeno angličtiny, a krok za krokom odhalí návod k pokladu kapitána Kidda. Poviedka vyhrala v roku 1843 súťaž filadelfských novín Dollar Newspaper a stala sa najčítanejším Poeovým dielom za jeho života. Mnoho čitateľov sa z nej po prvý raz dozvedelo, že šifra sa dá prelomiť logikou. Poe ju však trochu prikrášlil. Text, ktorý Legrand lúšti, je na frekvenčnú analýzu dosť krátky a v skutočnosti by mu poradie znakov nepomohlo tak hladko ako v poviedke.
]

#figure(
  placement: auto,
  image("../obrazky/ch02/02-06-zlaty-chrobak.jpg", width: 100%),
  caption: [Šifrový text z Poeovej poviedky Zlatý chrobák. Najčastejší znak, osmička, zastupuje písmeno E. Voľné dielo],
) <fig:zlaty-chrobak>

#kniha-box("Arthur Conan Doyle: Tancujúci panáčikovia (1903)")[
  V poviedke, ktorá vyšla v decembri 1903 v časopise _The Strand_, prinesie statkár Hilton Cubitt Sherlockovi Holmesovi papier s radmi panáčikov, ktorí akoby tancovali. Takéto kresby sa objavujú v jeho záhrade a jeho manželka Elsie pri pohľade na ne bledne. Holmes spozná zámennú šifru a rozlúšti ju frekvenčnou analýzou: najčastejší panáčik musí byť E a panáčik s vlajočkou označuje koniec slova (obrázok~@fig:tancujuci). Jej autor rátal s ešte jednou prednosťou: kresby vyzerali ako detská čmáranica, a tak bola šifra zároveň aj trochu steganografiou. Conan Doyle tu spojil obe cesty, ktorými sa správa dá chrániť, a ukázal, že ani spolu nestačia proti niekomu, kto vie počítať.
]

#figure(
  placement: auto,
  image("../obrazky/ch02/02-07-tancujuci-panacikovia.jpg", width: 34%),
  caption: [Sherlock Holmes skúma tancujúcich panáčikov. Ilustrácia Sidneyho Pageta v časopise _The Strand_ (1903), voľné dielo],
) <fig:tancujuci>

== Čo z toho vyplýva

Do konca 9. storočia ľudia vyskúšali obe cesty, ako ochrániť správu. Ukrývali ju pod vlasmi, voskom a v podrážkach a zamykali ju prešmykom a zámenou písmen. A obe cesty narazili na rovnakú hranicu: tajomstvo vydrží len dovtedy, kým protivník nevie, čo má hľadať. Strážca, ktorý počul o vytetovaných hlavách, siahne po britve. Lúštiteľ, ktorý pozná al-Kindího spis, siahne po počítaní písmen. Od tých čias sa dejiny šifier podobajú na nekonečný súboj zámočníkov s kasármi. Každý nový zámok vydrží, kým niekto nevymyslí nový spôsob, ako ho otvoriť, a každý nový spôsob otvárania prinúti zámočníkov vymyslieť dokonalejší zámok.

Z al-Kindího objavu plynie aj ponaučenie, ktoré šifranti pochopili až o tisíc rokov neskôr. Šifra nie je bezpečná preto, že protivník nepozná jej postup. Postup sa skôr či neskôr prezradí, ukradne alebo uhádne. Bezpečná je len vtedy, keď ju protivník nedokáže prelomiť ani vtedy, keď postup pozná a nevie len kľúč. Zámenná šifra túto skúšku nespĺňa, lebo jej kľúč prezradí sama správa svojimi písmenami. Holandský lingvista Auguste Kerckhoffs túto zásadu sformuloval až v roku 1883, no celé dejiny šifier pred ním aj po ňom sú v podstate dejinami ľudí, ktorí ju podcenili.

Európa o al-Kindího objave dlho nevedela. Stredovekí panovníci a pápeži používali šifry, ktoré by bagdadský pisár prečítal za jedno popoludnie. Až v 15. storočí, keď talianske mestské štáty začali posielať stálych vyslancov na cudzie dvory, sa šifrovanie a lúštenie stalo v Európe remeslom. V Miláne napísal v roku 1474 tajomník vojvodu Sforzu Cicco Simonetta príručku o lúštení latinských a talianskych šifier a o storočie neskôr mali svojich lúštiteľov všetky európske dvory. Jeden z nich sedel v Londýne v službách anglickej kráľovnej Alžbety a jeho počítanie písmen rozhodlo o osude inej kráľovnej, ktorá verila, že jej listy nikto neprečíta.

#na-zamyslenie[
  Steganografia nevzbudí podozrenie, ale keď ju niekto odhalí, správa je celá na očiach. Šifra podozrenie vzbudí, ale bez kľúča správu ochráni. Ktorú cestu by ste si vybrali vy, keby ste museli poslať správu cez krajinu plnú nepriateľských stráží? A dá sa obe cesty spojiť tak, ako to urobili tancujúci panáčikovia?
]

#zhrnutie[
  - Správu možno chrániť dvoma spôsobmi: *ukryť* ju (steganografia – Histiaiova vytetovaná hlava, Démaratova vosková tabuľka, triky Aineia Taktika) alebo *zašifrovať* (kryptografia).
  - Najstaršie zámerné úpravy písma pochádzajú z Egypta a Mezopotámie (recept na glazúru okolo 1500 pred~n.~l.). Biblický *atbaš* obracia hebrejskú abecedu.
  - *Skytalé* je prešmyková šifra s palicou ako kľúčom, no jej šifrovací účel je sporný. *Polybios* opísal fakľovú telegrafiu, z ktorej vznikol Polybiov štvorec.
  - *Caesar* posúval písmená o tri miesta. Takú šifru prelomí aj vyskúšanie všetkých 25 posunov.
  - *Al-Kindí* v Bagdade v 9. storočí opísal *frekvenčnú analýzu*, ktorá prelomí každú jednoduchú zámennú šifru, lebo písmená si zachovávajú svoju početnosť. Európa ju znovu objavila až v renesancii.
]
