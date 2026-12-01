#import "livro_investimentos/estilo.typ": *
#set document(title: "Investimentos, Economia e Mercado Financeiro", author: "Felipe")
#set text(lang: "pt", region: "br", size: 10.5pt)
#set page(paper: "a4", margin: (x: 2.3cm, y: 2.5cm), numbering: "1",
  footer: context [
    #set text(size: 8.5pt, fill: luma(110))
    Investimentos, Economia e Mercado Financeiro #h(1fr) #counter(page).display("1")
  ])
#set par(justify: true, leading: 0.65em)
#set heading(numbering: none)
#set math.equation(numbering: "(1)")
#show heading.where(level: 1): it => { pagebreak(weak: true); block(above: 0em, below: 1.2em)[#set text(size: 22pt, fill: rgb("#2c3e50")); #it.body #v(-0.2em) #line(length: 100%, stroke: 1.5pt + rgb("#2c3e50"))] }
#show heading.where(level: 2): it => { pagebreak(weak: true); block(above: 0em, below: 1em)[#set text(size: 17pt); #it.body #v(-0.3em) #line(length: 100%, stroke: 0.8pt + rgb("#2c3e50"))] }
#show heading.where(level: 3): set block(above: 1.4em, below: 0.7em)
#show raw: set text(size: 8.5pt)
#show raw.where(block: true): it => block(width: 100%, fill: luma(247), stroke: 0.5pt + luma(215), inset: 7pt, radius: 2pt, it)
#set table(inset: 5pt, stroke: 0.4pt + luma(175), fill: (x, y) => if y == 0 { luma(232) })
#show table: set text(size: 9.5pt)

#align(center)[
  #v(5cm)
  #text(size: 30pt, weight: "bold", fill: rgb("#2c3e50"))[Investimentos, Economia\ e Mercado Financeiro]
  #v(0.6cm)
  #text(size: 14pt)[Fundamentos teóricos, instrumentos e infraestrutura]
  #v(3cm)
  #text(size: 11pt)[Rascunho completo --- primeira edição]
]
#pagebreak()

= Prefácio e nota ao leitor
Este livro apresenta, em registro acadêmico, a teoria que sustenta as decisões de investimento e o funcionamento do mercado financeiro, com ênfase
no mercado brasileiro. O fio condutor é a pergunta central das finanças: #emph[como atribuir valor a fluxos de caixa incertos no tempo, e como
organizar carteiras e instituições em torno desse valor]. A obra divide-se em seis partes: fundamentos econômicos e institucionais; valor no tempo
e renda fixa; teoria de carteiras e precificação de ativos; renda variável, valuation e derivativos; risco, desempenho e alocação; e infraestrutura,
regulação e tributação.

*Pré-requisitos.* Cálculo diferencial básico, álgebra linear elementar (vetores e matrizes), probabilidade e estatística de nível introdutório. A
matemática financeira operacional (juros, anuidades, sistemas de amortização) é tratada de forma resumida no Capítulo 4; o leitor que deseje
o tratamento operacional completo e a prática em Python pode consultar as demais apostilas deste repositório.

*Sobre números e normas.* Os exemplos numéricos são ilustrativos e foram calculados para este texto; não representam cotações reais. Alíquotas,
limites e normas citados refletem o entendimento na data de redação e #strong[mudam com frequência]: confirme sempre a regulamentação vigente
(CMN, Banco Central, CVM, Receita Federal) antes de qualquer decisão. Este material tem finalidade educacional e não constitui recomendação de investimento.

*Convenções.* Retornos são expressos em decimais ou percentuais conforme o contexto; $bb(E)[dot]$ denota esperança, $"Var"$ variância e $"Cov"$ covariância.
O símbolo $bold(w)$ denota vetor de pesos. O apêndice A reúne a notação.

#outline(title: "Sumário", depth: 2, indent: auto)

#include "livro_investimentos/parte1.typ"
#include "livro_investimentos/parte2.typ"
#include "livro_investimentos/parte3.typ"
#include "livro_investimentos/parte4.typ"
#include "livro_investimentos/parte5.typ"
#include "livro_investimentos/parte6.typ"
#include "livro_investimentos/apendices.typ"
