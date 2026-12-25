#import "../estilo.typ": *
= Renda Fixa

Esta apostila trata de um mercado que aparece menos no noticiário do que o de ações, embora financie governos e empresas em volume muito maior. Tesouros, bancos, companhias e veículos de securitização se financiam com títulos e empréstimos, e quase todo o restante das finanças usa o que se aprende aqui: a taxa livre de risco que entra no custo de capital, a curva de juros que precifica derivativos, o spread de crédito que antecipa problemas de uma empresa. No programa de 2027 do CFA Nível I, renda fixa responde por *11% a 14%* da prova, o que equivale a algo entre 20 e 25 das 180 questões. É também o assunto com mais módulos.

O percurso tem três etapas. A primeira, nos Módulos 1 a 7, apresenta os instrumentos, os contratos e os mercados e termina com a avaliação de títulos e as medidas de yield e spread. A segunda, nos Módulos 8 a 13, trata de flutuantes, mercado monetário, curvas à vista, ao par e a termo, e mede o risco de taxa de juros com duração e convexidade. A terceira, nos Módulos 14 a 19, passa ao risco de crédito de governos e empresas e à securitização.

#table(columns: (auto, 2.1fr, 2.5fr, 1fr),
  table.header([Módulo], [Assunto], [A pergunta que ele responde], [Natureza]),
  [1], [Características dos instrumentos], [O que está escrito no contrato?], [Conceitual],
  [2], [Fluxos de caixa e tipos de títulos], [Quando e quanto se paga?], [Mista],
  [3], [Emissão e negociação], [Quem emite, quem compra, onde?], [Conceitual],
  [4], [Emissores corporativos], [Como as empresas se financiam?], [Mista],
  [5], [Emissores governamentais], [Como os governos se financiam?], [Mista],
  [6], [Preços e yields], [Quanto vale o título?], [Cálculo],
  [7], [Yields e spreads de taxa fixa], [Quanto rende e em relação a quê?], [Cálculo],
  [8], [Flutuantes e mercado monetário], [Como medir o que varia ou é curto?], [Cálculo],
  [9], [Curvas à vista, ao par e a termo], [Qual é a taxa para cada prazo?], [Cálculo],
  [10], [Risco e retorno de taxa de juros], [De onde vem o retorno?], [Cálculo],
  [11], [Duração baseada em yield], [Quanto o preço cai se o yield sobe?], [Cálculo],
  [12], [Convexidade e carteiras], [E se a mudança for grande?], [Cálculo],
  [13], [Medidas de curva e empíricas], [E se houver opções ou a curva torcer?], [Mista],
  [14], [Risco de crédito], [Quanto se perde, e com que chance?], [Mista],
  [15], [Crédito de governos], [O país pode e quer pagar?], [Conceitual],
  [16], [Crédito de empresas], [A empresa gera caixa suficiente?], [Mista],
  [17], [Securitização], [Por que empacotar empréstimos?], [Conceitual],
  [18], [Títulos lastreados em ativos], [Quem absorve a primeira perda?], [Conceitual],
  [19], [Títulos lastreados em hipotecas], [E se o devedor pagar antes?], [Mista],
)

=== Ligações com outras apostilas
- *Métodos Quantitativos:* o valor do dinheiro no tempo é a base dos Módulos 6 a 12. Se a anuidade e a conversão de taxas não estiverem automáticas, volte a ela primeiro.
- *Economia:* política monetária e fiscal explicam o nível da taxa de referência.
- *Análise das Demonstrações Financeiras* e *Finanças Corporativas:* fornecem os índices e a estrutura de capital usados na análise de crédito.
- *Derivativos:* swaps, taxas a termo e opções aparecem aqui dentro dos títulos e voltam lá como contratos próprios.
- *Construção de Carteiras:* o papel da renda fixa em uma alocação depende dos passivos do investidor, tema do Módulo 3.

=== Como estudar
+ Siga a ordem. Os Módulos 6, 7, 9 e 11 formam uma cadeia: preço, yield, curva e sensibilidade. Uma lacuna em um deles compromete os seguintes.
+ Refaça cada exemplo na calculadora, com a página coberta. A meta é calcular um preço semestral em menos de um minuto.
+ Antes de cada conta, escreva três coisas: taxa por período, número de períodos e cupom por período. A maior parte dos erros nasce aí.
+ Diante de opções embutidas, pergunte a quem a opção pertence. A resposta indica o sinal do efeito no preço, no yield e no spread.
+ Leia o termo em inglês em voz alta quando ele aparecer em itálico. O enunciado da prova usa só ele, e o glossário no fim da apostila reúne todos.

As questões ao fim de cada módulo têm gabarito comentado; o comentário das alternativas erradas ensina tanto quanto o da certa. Os textos, exemplos e questões são originais, e as empresas citadas nos exemplos são fictícias.
