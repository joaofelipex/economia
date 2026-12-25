// Modelo de página, títulos e capa. Uso: #show: livro.with(titulo: "...", sub: "...", etiqueta: "...")
#import "estilo.typ": *
#let livro(titulo: "", sub: "", etiqueta: "", rodape: "", profundidade: 2, corpo) = {
  set document(title: titulo + " · CFA Nível I", author: "Felipe")
  set text(font: fonte-texto, lang: "pt", region: "br", size: 10.5pt, fill: cor-texto, hyphenate: true)
  show math.equation: set text(font: ("Libertinus Math", "New Computer Modern Math"), size: 10.5pt)
  set par(justify: true, leading: 0.66em, spacing: 0.95em)
  set list(indent: 0.6em, body-indent: 0.5em, marker: ([•], [–]))
  set enum(indent: 0.6em, body-indent: 0.5em)
  show link: set text(fill: cor-primaria)
  show strong: set text(weight: "semibold")
  set page(paper: "a4", margin: (x: 2.2cm, top: 2.3cm, bottom: 2.5cm), numbering: "1", footer: context {
    let n = counter(page).get().first()
    if n > 1 [
      #set text(font: fonte-titulo, size: 8.5pt, fill: luma(120))
      #line(length: 100%, stroke: 0.5pt + luma(220))
      #v(-3pt)
      #rodape #h(1fr)
      #box(fill: cor-primaria, inset: (x: 7pt, y: 3pt), radius: 8pt)[#text(fill: white, weight: "semibold")[#n]]
    ]
  })
  set heading(numbering: none)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(1.2cm)
    block(width: 100%, inset: (x: 22pt, y: 24pt), radius: 12pt, fill: cor-primaria, below: 1.4em)[
      #set par(justify: false, leading: 0.6em)
      #text(font: fonte-titulo, size: 25pt, weight: "bold", fill: white, hyphenate: false)[#it.body]
      #v(8pt)
      #rect(width: 56pt, height: 5pt, radius: 3pt, fill: cor-destaque)
    ]
  }
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    v(0.2cm)
    block(width: 100%, below: 1.2em)[
      #set par(justify: false, leading: 0.6em)
      #rect(width: 44pt, height: 5pt, radius: 3pt, fill: cor-destaque)
      #v(8pt)
      #text(font: fonte-titulo, size: 20pt, weight: "bold", fill: cor-escura, hyphenate: false)[#it.body]
      #v(2pt)
      #line(length: 100%, stroke: 1pt + cor-primaria.lighten(55%))
    ]
  }
  show heading.where(level: 3): it => block(above: 1.6em, below: 0.8em, sticky: true)[
    #set par(justify: false)
    #text(font: fonte-titulo, size: 13.2pt, weight: "semibold", fill: cor-primaria)[#it.body]
  ]
  show heading.where(level: 4): it => block(above: 1.3em, below: 0.7em, sticky: true)[
    #text(font: fonte-titulo, size: 11.2pt, weight: "semibold", fill: cor-escura)[#it.body]
  ]
  set table.cell(breakable: false)
  // Frações no meio do texto ficam na horizontal (a/b); as de bloco continuam empilhadas.
  show math.equation.where(block: false): set math.frac(style: "horizontal")
  set table(inset: (x: 7pt, y: 6pt), stroke: (x: none, y: 0.5pt + luma(220)),
    fill: (x, y) => if y == 0 { cor-primaria } else if calc.odd(y) { luma(249) } else { white }, align: left + horizon)
  show table.cell.where(y: 0): set text(fill: white, weight: "semibold", font: fonte-titulo, size: 9.6pt)
  show table: set text(size: 10pt)
  show table: set par(justify: false)
  show table: set block(above: 1.1em, below: 1.1em)
  set figure(supplement: "Figura", gap: 8pt)
  set figure.caption(separator: [. ])
  show figure: set block(above: 1.3em, below: 1.3em)
  show figure.caption: it => {
    set text(size: 9pt, fill: luma(80), font: fonte-titulo)
    set par(justify: false, leading: 0.55em)
    strong(text(fill: cor-primaria)[#it.supplement #context it.counter.display(it.numbering)#it.separator])
    it.body
  }
  show outline.entry.where(level: 1): it => { v(8pt, weak: true); text(font: fonte-titulo, weight: "semibold", fill: cor-escura)[#it] }
  show outline.entry.where(level: 2): set text(size: 10pt)

  page(margin: 0pt, footer: none)[
    #block(width: 100%, height: 100%, fill: cor-escura)[
      #place(top + right, dx: 30pt, dy: -30pt, circle(radius: 150pt, fill: cor-primaria.darken(8%)))
      #place(bottom + left, dx: -60pt, dy: 60pt, circle(radius: 120pt, fill: cor-primaria.darken(12%)))
      #place(bottom + right, dx: -50pt, dy: -90pt)[
        #stack(dir: ltr, spacing: 10pt, ..(40, 70, 55, 105, 90, 150).map(h => align(bottom, rect(width: 22pt, height: h * 1pt, radius: (top: 5pt), fill: if h == 150 { cor-destaque } else { white.transparentize(75%) }))))
      ]
      #place(bottom + left, dx: 2.6cm, dy: -1.1cm)[#block(width: 15.8cm)[#set par(justify: false, leading: 0.5em); #text(size: 8pt, fill: white.transparentize(25%))[Material de estudo independente, com texto, exemplos e questões originais. O CFA Institute não endossa, não promove nem garante a exatidão ou a qualidade deste material. CFA® e Chartered Financial Analyst® são marcas registradas do CFA Institute.]]]
      #pad(left: 2.6cm, right: 2.6cm, top: 6.2cm)[
        #set par(justify: false, leading: 0.55em)
        #text(font: fonte-titulo, size: 11pt, weight: "semibold", fill: cor-destaque, tracking: 2pt)[#etiqueta]
        #v(0.7cm)
        #text(font: fonte-titulo, size: 34pt, weight: "bold", fill: white, hyphenate: false)[#titulo]
        #v(0.7cm)
        #rect(width: 70pt, height: 6pt, radius: 3pt, fill: cor-destaque)
        #v(0.7cm)
        #text(font: fonte-titulo, size: 15pt, fill: white.transparentize(15%))[#sub]
      ]
    ]
  ]
  outline(title: "Sumário", depth: profundidade, indent: auto)
  corpo
}
