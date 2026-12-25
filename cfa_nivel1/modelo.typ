// Modelo de página, títulos e capa. Uso: #show: livro.with(titulo: "...", sub: "...", etiqueta: "...")
#import "estilo.typ": *
#let livro(titulo: "", sub: "", etiqueta: "", rodape: "", profundidade: 2, corpo) = {
  set document(title: titulo + " · CFA Nível I", author: "Felipe")
  set text(font: fonte-texto, lang: "pt", region: "br", size: 10.8pt, fill: cor-texto, hyphenate: true)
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
      #line(length: 100%, stroke: 0.6pt + cor-destaque)
      #v(-3pt)
      #rodape #h(1fr)
      #text(size: 10pt, fill: cor-primaria, weight: "bold")[#n]
    ]
  })
  set heading(numbering: none)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(2.4cm)
    block(width: 100%, below: 2em)[
      #set par(justify: false, leading: 0.55em)
      #line(length: 100%, stroke: 2.5pt + cor-primaria)
      #v(14pt)
      #text(font: fonte-titulo, size: 28pt, weight: "bold", fill: cor-escura, hyphenate: false)[#it.body]
      #v(14pt)
      #line(length: 100%, stroke: 0.6pt + cor-destaque)
    ]
  }
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    v(0.3cm)
    block(width: 100%, below: 1.4em, inset: (left: 14pt, y: 3pt), stroke: (left: 4pt + cor-destaque))[
      #set par(justify: false, leading: 0.55em)
      #text(font: fonte-titulo, size: 19pt, weight: "bold", fill: cor-primaria, hyphenate: false)[#it.body]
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
  set table(inset: (x: 7pt, y: 6pt), align: left + horizon,
    stroke: (x, y) => (top: if y == 0 { 1.4pt + cor-primaria } else if y == 1 { 0.8pt + cor-primaria } else { 0.4pt + luma(215) }, bottom: 0.4pt + luma(215)),
    fill: (x, y) => if y == 0 { cor-suave } else { none })
  show table.cell.where(y: 0): set text(fill: cor-escura, weight: "bold", font: fonte-titulo, size: 9.4pt)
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
      #place(top + left, dx: 1.1cm, dy: 1.1cm, rect(width: 100% - 2.2cm, height: 100% - 2.2cm, stroke: 0.8pt + cor-destaque))
      #place(bottom + right, dx: -1.1cm, dy: -3.2cm)[
        #for k in range(7) { place(bottom + right, line(start: (0pt, 0pt), end: (-260pt + k * 30pt, -(k * 24pt + 40pt)), stroke: 0.6pt + cor-destaque.transparentize(35%))) }
      ]
      #place(bottom + left, dx: 2.6cm, dy: -1.6cm)[#block(width: 15.8cm)[#set par(justify: false, leading: 0.5em); #text(size: 8pt, fill: white.transparentize(30%))[Material de estudo independente, com texto, exemplos e questões originais. O CFA Institute não endossa, não promove nem garante a exatidão ou a qualidade deste material. CFA® e Chartered Financial Analyst® são marcas registradas do CFA Institute.]]]
      #pad(left: 2.6cm, right: 2.6cm, top: 6.5cm)[
        #set par(justify: false, leading: 0.55em)
        #text(font: fonte-titulo, size: 10.5pt, weight: "semibold", fill: cor-destaque, tracking: 3pt)[#etiqueta]
        #v(0.9cm)
        #text(font: fonte-titulo, size: 34pt, weight: "bold", fill: white, hyphenate: false)[#titulo]
        #v(0.8cm)
        #line(length: 90pt, stroke: 2pt + cor-destaque)
        #v(0.8cm)
        #text(size: 15pt, style: "italic", fill: white.transparentize(10%))[#sub]
      ]
    ]
  ]
  outline(title: "Sumário", depth: profundidade, indent: auto)
  corpo
}
