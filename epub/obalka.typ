// Obálka EPUB 1600 × 2560 px (pomer 1 : 1,6), z prvkov titulnej strany PDF.
// Vykresľuje epub/zostav.py: PNG pri 288 ppi (400 pt × 288 / 72 = 1600 px).
#let cervena = rgb("#A51F24")
#let tmava = rgb("#5A1013")
#set page(width: 400pt, height: 640pt, margin: (top: 66pt, bottom: 56pt, x: 28pt), fill: rgb("#FBF8F5"),
  background: {
    place(top, block(width: 100%, height: 34pt, fill: cervena,
      align(center + horizon, text(font: "Lato", fill: white, weight: "bold", size: 12pt, tracking: 0.04em)[História · Technika · Súčasnosť])))
    place(bottom, block(width: 100%, height: 34pt, fill: cervena,
      align(center + horizon, text(font: "Lato", fill: white, weight: "bold", size: 12pt)[Osobná knižnica])))
  })
#set text(font: "Lato", lang: "sk", hyphenate: false)
#set par(leading: 0.5em)

#line(length: 100%, stroke: 1.4pt + tmava)
#v(14pt)
#text(size: 44pt, weight: "bold", fill: rgb("#1A1A1A"))[Prísne tajné]
#v(2pt)
#text(size: 15.5pt, fill: rgb("#2A2A2A"))[Dejiny špionáže, jej remesla a vynálezov]
#v(12pt)
#text(size: 14pt, fill: rgb("#2A2A2A"))[Erik Kučera]
#v(10pt)
#line(length: 100%, stroke: 1.4pt + tmava)
#v(18pt)
#block(width: 100%, height: 1fr, clip: true, image("../typst/obrazky/obalka.jpg", width: 100%, height: 100%, fit: "cover"))
