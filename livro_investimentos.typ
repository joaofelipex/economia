#import "livro_investimentos/estilo.typ": *
#set document(title: "Investimentos, Economia e Mercado Financeiro", author: "Felipe")

// ---- Tipografia -----------------------------------------------------------
#set text(font: fonte-texto, lang: "pt", region: "br", size: 10.5pt, fill: cor-texto, hyphenate: true)
#show math.equation: set text(font: ("Libertinus Math", "New Computer Modern Math"), size: 10.5pt)
#show raw: set text(font: ("DejaVu Sans Mono", "Liberation Mono"), size: 9pt)
#set par(justify: true, leading: 0.66em, spacing: 0.95em)
#set list(indent: 0.6em, body-indent: 0.5em, marker: ([•], [–]))
#set enum(indent: 0.6em, body-indent: 0.5em)
#set math.equation(numbering: "(1)")
#show link: set text(fill: cor-primaria)
#show strong: set text(weight: "semibold")

// ---- Página: rodapé com número em destaque ------------------------------------
#set page(
  paper: "a4",
  margin: (x: 2.2cm, top: 2.3cm, bottom: 2.5cm),
  numbering: "1",
  footer: context {
    let n = counter(page).get().first()
    if n > 1 [
      #set text(font: fonte-titulo, size: 8.5pt, fill: luma(120))
      #line(length: 100%, stroke: 0.5pt + luma(220))
      #v(-3pt)
      Investimentos, Economia e Mercado Financeiro #h(1fr)
      #box(fill: cor-primaria, inset: (x: 7pt, y: 3pt), radius: 8pt)[#text(fill: white, weight: "semibold")[#n]]
    ]
  },
)

// ---- Títulos --------------------------------------------------------------
#set heading(numbering: none)
// Nível 1: abertura de parte, em bloco colorido e arredondado.
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(1.2cm)
  block(width: 100%, inset: (x: 22pt, y: 24pt), radius: 12pt, fill: cor-primaria, below: 1.4em)[
    #set par(justify: false, leading: 0.6em)
    #text(font: fonte-titulo, size: 25pt, weight: "bold", fill: white)[#it.body]
    #v(8pt)
    #rect(width: 56pt, height: 5pt, radius: 3pt, fill: cor-destaque)
  ]
}
// Nível 2: capítulo, com faixa de acento e linha suave.
#show heading.where(level: 2): it => {
  pagebreak(weak: true)
  v(0.2cm)
  block(width: 100%, below: 1.2em)[
    #set par(justify: false, leading: 0.6em)
    #rect(width: 44pt, height: 5pt, radius: 3pt, fill: cor-destaque)
    #v(8pt)
    #text(font: fonte-titulo, size: 21pt, weight: "bold", fill: cor-escura)[#it.body]
    #v(2pt)
    #line(length: 100%, stroke: 1pt + cor-primaria.lighten(55%))
  ]
}
// Nível 3: seção.
#show heading.where(level: 3): it => block(above: 1.6em, below: 0.8em, sticky: true)[
  #set par(justify: false)
  #text(font: fonte-titulo, size: 13.2pt, weight: "semibold", fill: cor-primaria)[#it.body]
]

// ---- Tabelas: cabeçalho colorido, linhas alternadas, cantos suaves ------------------
#set table(
  inset: (x: 7pt, y: 6pt),
  stroke: (x: none, y: 0.5pt + luma(220)),
  fill: (x, y) => if y == 0 { cor-primaria } else if calc.odd(y) { luma(249) } else { white },
  align: left + horizon,
)
#show table.cell.where(y: 0): set text(fill: white, weight: "semibold", font: fonte-titulo, size: 9.6pt)
#show table: set text(size: 10pt)
#show table: set par(justify: false)
#show table: set block(above: 1.1em, below: 1.1em)

// ---- Figuras ---------------------------------------------------------------
#set figure(supplement: "Figura", gap: 8pt)
#set figure.caption(separator: [. ])
#show figure: set block(above: 1.3em, below: 1.3em)
#show figure.caption: it => {
  set text(size: 9pt, fill: luma(80), font: fonte-titulo)
  set par(justify: false, leading: 0.55em)
  strong(text(fill: cor-primaria)[#it.supplement #context it.counter.display(it.numbering)#it.separator])
  it.body
}

// ---- Sumário ------------------------------------------------------------------
#show outline.entry.where(level: 1): it => {
  v(8pt, weak: true)
  text(font: fonte-titulo, weight: "semibold", fill: cor-escura)[#it]
}
#show outline.entry.where(level: 2): set text(size: 10pt)

// ---- Capa ---------------------------------------------------------------------
#page(margin: 0pt, footer: none)[
  #block(width: 100%, height: 100%, fill: cor-escura)[
    #place(top + right, dx: 30pt, dy: -30pt, circle(radius: 150pt, fill: cor-primaria.darken(8%)))
    #place(bottom + left, dx: -60pt, dy: 60pt, circle(radius: 120pt, fill: cor-primaria.darken(12%)))
    // barras ascendentes: motivo de crescimento
    #place(bottom + right, dx: -50pt, dy: -70pt)[
      #stack(dir: ltr, spacing: 10pt, ..(40, 70, 55, 105, 90, 150).map(h => align(bottom, rect(width: 22pt, height: h * 1pt, radius: (top: 5pt), fill: if h == 150 { cor-destaque } else { white.transparentize(75%) }))))
    ]
    #pad(left: 2.6cm, right: 2.6cm, top: 6.2cm)[
      #set par(justify: false, leading: 0.55em)
      #text(font: fonte-titulo, size: 11pt, weight: "semibold", fill: cor-destaque, tracking: 2pt)[LIVRO-TEXTO · PRIMEIRA EDIÇÃO]
      #v(0.7cm)
      #text(font: fonte-titulo, size: 36pt, weight: "bold", fill: white)[Investimentos, Economia e Mercado Financeiro]
      #v(0.7cm)
      #rect(width: 70pt, height: 6pt, radius: 3pt, fill: cor-destaque)
      #v(0.7cm)
      #text(font: fonte-titulo, size: 15pt, fill: white.transparentize(15%))[Fundamentos teóricos, instrumentos e infraestrutura do mercado]
    ]
  ]
]

= Prefácio e nota ao leitor

Este livro apresenta, em registro acadêmico, a teoria que sustenta as decisões de investimento e o funcionamento do mercado financeiro, com ênfase no mercado brasileiro. O fio condutor é a pergunta central das finanças: #emph[como atribuir valor a fluxos de caixa incertos no tempo, e como organizar carteiras e instituições em torno desse valor].

=== Como o livro está organizado

#table(
  columns: (auto, auto, 1fr),
  table.header([Parte], [Capítulos], [Tema]),
  [I], [1 a 3], [Fundamentos econômicos e institucionais: função do sistema financeiro, estrutura do mercado brasileiro, moeda, juros e política monetária.],
  [II], [4 a 7], [Valor no tempo e renda fixa: matemática financeira, títulos, estrutura a termo, risco de crédito.],
  [III], [8 a 11], [Teoria de carteiras e precificação: retorno e utilidade, Markowitz, CAPM e fatores, eficiência e finanças comportamentais.],
  [IV], [12 a 14], [Renda variável, valuation e derivativos: avaliação de ações, futuros e swaps, opções.],
  [V], [15 a 17], [Risco, desempenho e alocação: VaR, avaliação de gestores, alocação de ativos e gestão patrimonial.],
  [VI], [18 a 20], [Infraestrutura, regulação e tributação: operações, suitability e PLD, impostos e previdência.],
)

Cada capítulo traz, no início, os objetivos de aprendizagem e, no fim, uma síntese e uma lista de exercícios. As respostas de todos os exercícios, numéricos e conceituais, estão no Apêndice C. Os destaques ao longo do texto seguem esta legenda:

#definicao("conceito")[Definição formal de um conceito-chave.]
#proposicao("resultado")[Resultado demonstrável, em geral acompanhado de demonstração.]
#exemplo("aplicação")[Exemplo numérico resolvido; os valores marcados como hipotéticos são ilustrativos.]
#atencao[Erro comum, limitação ou cautela de interpretação.]
#mercado[Instituições, instrumentos e regras do mercado brasileiro.]

=== Roteiros de leitura

#table(
  columns: (auto, 1fr),
  table.header([Perfil], [Sugestão]),
  [Curso semestral completo], [Partes I a VI, na ordem; os Capítulos 4 e 8 podem ser revisão para quem já tem base.],
  [Renda fixa e crédito], [Capítulos 3 a 7 e 13, com o 15 para risco e o 20 para tributação.],
  [Teoria de carteiras e gestão], [Capítulos 8 a 11, 15 a 17.],
  [Derivativos], [Capítulos 4, 6, 13 e 14.],
  [Operações e conformidade], [Capítulos 2, 18, 19 e 20.],
)

=== Pré-requisitos, normas e convenções

#strong[Pré-requisitos.] Cálculo diferencial básico, álgebra linear elementar (vetores e matrizes), probabilidade e estatística de nível introdutório. O livro é deliberadamente conceitual e não usa programação: a ênfase está na lógica dos modelos, nas demonstrações e nos exemplos numéricos resolvidos à mão.

#strong[Sobre números e normas.] Os exemplos numéricos são ilustrativos e foram calculados para este texto; não representam cotações reais. Alíquotas, limites e normas refletem informações consultadas em dezembro de 2026, em grande parte de fontes secundárias, e #strong[mudam com frequência]: confirme sempre a regulamentação vigente (CMN, Banco Central, CVM, Receita Federal) antes de qualquer decisão. As referências bibliográficas foram compiladas sem consulta direta às fontes originais, e o texto deve ser lido como material de estudo, e não como recomendação de investimento. A pasta do livro contém também um relatório de auditoria editorial com os pontos que mais merecem verificação.

#strong[Convenções.] Usa-se a vírgula como separador decimal e o ponto para milhares (R\$ 1.000,50). Retornos são expressos em decimais ou em percentuais, conforme o contexto; $bb(E)[dot]$ denota esperança, $"Var"$ variância e $"Cov"$ covariância; vetores e matrizes aparecem em negrito e maiúsculas. O Apêndice A reúne a notação e o Apêndice B, o glossário. Termos em inglês de uso corrente no mercado (#emph[hedge], #emph[swap], #emph[spread], #emph[duration]) são mantidos; os demais aparecem em itálico na primeira ocorrência.

#outline(title: "Sumário", depth: 2, indent: auto)

#pagebreak(weak: true)
#outline(title: "Lista de figuras", target: figure)

#include "livro_investimentos/parte1.typ"
#include "livro_investimentos/parte2.typ"
#include "livro_investimentos/parte3.typ"
#include "livro_investimentos/parte4.typ"
#include "livro_investimentos/parte5.typ"
#include "livro_investimentos/parte6.typ"
#include "livro_investimentos/apendices.typ"
#include "livro_investimentos/apendice_demonstracoes.typ"
#include "livro_investimentos/apendice_problemas.typ"
#include "livro_investimentos/apendice_indice.typ"
