// Paleta, fontes e caixas compartilhadas por todas as partes do livro.
#let fonte-texto = ("Source Sans Pro", "Source Sans 3", "Inter", "Liberation Sans")
#let fonte-titulo = ("Hanken Grotesk", "Inter", "Source Sans Pro", "Liberation Sans")

#let cor-primaria = rgb("#0f766e")
#let cor-escura = rgb("#134e4a")
#let cor-destaque = rgb("#f59e0b")
#let cor-suave = rgb("#f0fdfa")
#let cor-texto = rgb("#1f2937")

// Caixa de destaque: cantos arredondados, faixa lateral e marcador colorido no título.
#let caixa(titulo, cor, fundo, corpo) = block(
  width: 100%, inset: (x: 12pt, y: 10pt), radius: 6pt, fill: fundo,
  stroke: (left: 3.5pt + cor, rest: 0.6pt + cor.lighten(65%)),
  above: 1.1em, below: 1.1em, breakable: true,
)[
  #block(sticky: true, below: 5pt)[
    #box(baseline: 1pt, circle(radius: 3.2pt, fill: cor)) #h(3pt)
    #text(font: fonte-titulo, weight: "semibold", fill: cor, size: 10pt)[#titulo]
  ]
  #corpo
]
#let definicao(titulo, corpo) = caixa("Definição · " + titulo, rgb("#2563eb"), rgb("#eff6ff"), corpo)
#let proposicao(titulo, corpo) = caixa("Proposição · " + titulo, rgb("#7c3aed"), rgb("#f5f3ff"), corpo)
#let exemplo(titulo, corpo) = caixa("Exemplo · " + titulo, rgb("#059669"), rgb("#ecfdf5"), corpo)
#let atencao(corpo) = caixa("Atenção", rgb("#ea580c"), rgb("#fff7ed"), corpo)
#let mercado(corpo) = caixa("No mercado brasileiro", rgb("#b45309"), rgb("#fffbeb"), corpo)
#let resumo(corpo) = caixa("Síntese do capítulo", cor-primaria, cor-suave, corpo)
#let exercicios(corpo) = caixa("Exercícios", rgb("#475569"), rgb("#f8fafc"), corpo)
#let objetivos(corpo) = caixa("O que você vai aprender", cor-primaria, cor-suave, corpo)

// Figura vetorial da pasta figuras/, com legenda numerada.
#let fig(arquivo, legenda, largura: 100%) = figure(
  image("figuras/" + arquivo + ".svg", width: largura),
  caption: legenda,
)
