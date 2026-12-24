#import "livro_financas_corporativas/estilo.typ": *
#set document(title: "Finanças Corporativas", author: "Felipe")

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
      Finanças Corporativas #h(1fr)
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
      #text(font: fonte-titulo, size: 36pt, weight: "bold", fill: white)[Finanças Corporativas]
      #v(0.7cm)
      #rect(width: 70pt, height: 6pt, radius: 3pt, fill: cor-destaque)
      #v(0.7cm)
      #text(font: fonte-titulo, size: 15pt, fill: white.transparentize(15%))[Contabilidade para finanças, decisões de investimento e financiamento, e eventos corporativos]
    ]
  ]
]

= Prefácio e nota ao leitor

Este livro apresenta, em registro acadêmico, a teoria e a prática das finanças corporativas: como as empresas leem seus números, decidem onde investir, escolhem como se financiar e como distribuir resultados, administram o caixa e se reorganizam. É o segundo livro de uma série. O primeiro, #emph[Investimentos, Economia e Mercado Financeiro], trata do ponto de vista do investidor (avaliação de títulos, carteiras, derivativos e risco); este trata do ponto de vista da empresa, que emite esses títulos e decide sobre ativos reais. Os dois se encontram no #emph[custo de capital]: o retorno que o investidor exige é o custo que a empresa paga. Onde o assunto já foi tratado no primeiro livro (como valuation de ações, CAPM e opções), o texto remete a ele em vez de repetir.

=== Estado desta edição

Esta é a primeira edição completa do plano: os Capítulos 1 a 16 estão escritos; os Capítulos 1 a 14 trazem exercícios com respostas, o 15 reúne estudos de caso integrados com solução comentada e exercícios de revisão, e o 16 traz casos internacionais, com fatos documentados, questões e análise. Cada capítulo traz, no início, os objetivos de aprendizagem e, no fim, uma síntese e exercícios (os Capítulos 15 e 16, de natureza integradora, trazem estudos de caso, sem síntese); as respostas de todos os exercícios, numéricos e conceituais, estão no Apêndice C.

=== Como o livro está organizado

#table(
  columns: (auto, auto, 1fr, auto),
  table.header([Parte], [Capítulos], [Tema], [Situação]),
  [I], [1 a 3], [A empresa, suas demonstrações e sua análise: objetivo e agência, demonstrações financeiras, indicadores e DuPont.], [Pronta],
  [II], [4 a 6], [Planejamento e decisões de investimento: fluxo de caixa livre, planejamento e alavancagem (4); orçamento de capital (5); risco em projetos e opções reais (6).], [Pronta],
  [III], [7 a 10], [Financiamento: custo de capital (7), estrutura de capital (8), dividendos e recompras (9), fontes de financiamento (10).], [Pronta],
  [IV], [11 e 12], [Gestão financeira de curto prazo: capital de giro (11); tesouraria, crédito e hedge corporativo (12).], [Pronta],
  [V], [13 e 14], [Eventos corporativos: fusões e aquisições (13); reestruturação e insolvência (14).], [Pronta],
  [VI], [15 e 16], [Integração: quatro estudos de caso hipotéticos que combinam diagnóstico, planejamento, orçamento de capital, custo de capital, aquisições e reestruturação, e cinco casos internacionais reais.], [Pronta],
)

#definicao("convenção do exemplo contínuo")[A Alfa Indústria S.A. é uma empresa industrial hipotética usada nos Capítulos 2 a 11, com demonstrações que se conectam. Os valores estão em R\$ milhões, e as demonstrações do ano 1 e do ano 0 estão no Capítulo 2.]

=== Pré-requisitos, normas e convenções

#strong[Pré-requisitos.] Matemática financeira básica (valor presente, taxa de juros) e noções de contabilidade; o Capítulo 2 retoma o essencial. O livro é conceitual e não usa programação.

#strong[Sobre números e normas.] Os exemplos são ilustrativos e foram calculados para este texto. Alíquotas, limites e normas refletem consultas feitas em dezembro de 2026 e mudam com frequência; a Lei 6.404/1976 e a Lei 11.101/2005 foram conferidas no texto consolidado da Câmara dos Deputados, e as Resoluções CVM 77/2022 e 215/2024, no texto da CVM; as demais normas citadas (pronunciamentos do CPC, regulamentos da B3, normas tributárias e outras) devem ser conferidas na versão vigente antes de qualquer uso formal. Este livro não é aconselhamento contábil, jurídico nem tributário.

#strong[Convenções.] Usa-se a vírgula como separador decimal e o ponto para milhares (R\$ 1.000,50). Valores em R\$ milhões, salvo indicação. Siglas: BP (balanço patrimonial), DRE, DFC, PL (patrimônio líquido), NCG (necessidade de capital de giro), FCFF e FCFE (fluxos de caixa livres da firma e do acionista), WACC (custo médio ponderado de capital).

#outline(title: "Sumário", depth: 2, indent: auto)

#pagebreak(weak: true)
#outline(title: "Lista de figuras", target: figure)

#include "livro_financas_corporativas/parte1.typ"
#include "livro_financas_corporativas/parte2.typ"
#include "livro_financas_corporativas/parte3.typ"
#include "livro_financas_corporativas/parte4.typ"
#include "livro_financas_corporativas/parte5.typ"
#include "livro_financas_corporativas/parte6.typ"
#include "livro_financas_corporativas/apendices.typ"
#include "livro_financas_corporativas/apendice_demonstracoes.typ"
#include "livro_financas_corporativas/apendice_problemas.typ"
#include "livro_financas_corporativas/apendice_indice.typ"
