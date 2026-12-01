// Caixas e utilidades compartilhadas por todas as partes do livro.
#let caixa(titulo, cor, fundo, corpo) = block(
  width: 100%, inset: (x: 10pt, y: 8pt), radius: 3pt, fill: fundo,
  stroke: (left: 3pt + cor), above: 1em, below: 1em, breakable: true,
)[
  #block(sticky: true, below: 4pt)[#text(weight: "bold", fill: cor, size: 9.5pt)[#titulo]]
  #corpo
]
#let definicao(titulo, corpo) = caixa("Definição — " + titulo, rgb("#1d4f91"), rgb("#edf3fb"), corpo)
#let proposicao(titulo, corpo) = caixa("Proposição — " + titulo, rgb("#5b3a8c"), rgb("#f4f0fa"), corpo)
#let exemplo(titulo, corpo) = caixa("Exemplo — " + titulo, rgb("#1f6f4a"), rgb("#eef7f1"), corpo)
#let atencao(corpo) = caixa("Atenção", rgb("#a33a1c"), rgb("#fcf1ec"), corpo)
#let mercado(corpo) = caixa("No mercado brasileiro", rgb("#8a6100"), rgb("#fdf6e3"), corpo)
#let resumo(corpo) = caixa("Síntese do capítulo", rgb("#444444"), rgb("#f2f2f2"), corpo)
#let exercicios(corpo) = caixa("Exercícios", rgb("#2c3e50"), rgb("#f7f9fb"), corpo)
