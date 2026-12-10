#import "estilo.typ": *

= Parte II --- Planejamento e Decisões de Investimento

== Capítulo 4 --- Fluxo de caixa livre, planejamento financeiro e alavancagem
#objetivos[
  - Calcular o fluxo de caixa livre da firma (FCFF) e do acionista (FCFE) a partir das demonstrações.
  - Construir um plano financeiro pelo método do percentual das vendas e calcular a necessidade de financiamento externo.
  - Calcular as taxas de crescimento interno e sustentável.
  - Medir alavancagem operacional e financeira e os pontos de equilíbrio contábil, financeiro e de caixa.
  - Elaborar um orçamento de caixa de curto prazo.
]

=== 4.1 Fluxo de caixa livre

O valor de uma empresa depende dos fluxos de caixa que ela gera para quem a financia, e não do lucro contábil. O #strong[fluxo de caixa livre da firma] (FCFF, #emph[free cash flow to the firm]) é o caixa operacional após impostos, depois de repor e expandir os ativos, e disponível para credores e acionistas:
$ "FCFF" = "EBIT" (1 - t) + "Depreciação" - "Investimento em imobilizado" - Delta "NCG". $
O primeiro termo é o NOPAT (Capítulo 3). O investimento em imobilizado (#emph[capex]) é a aquisição bruta de ativos de longo prazo, e $Delta "NCG"$ é a variação da necessidade de capital de giro. O #strong[fluxo de caixa livre do acionista] (FCFE) é o que sobra após pagar os credores:
$ "FCFE" = "FCFF" - "Juros" (1 - t) + "Captação líquida de dívida". $
É o montante que pode ser distribuído aos acionistas sem alterar o caixa; na prática, $"FCFE" = "dividendos" + "recompras" + Delta "caixa" - "aumentos de capital"$.

#exemplo("FCFF e FCFE da Alfa, ano 1")[
  NOPAT $= 500 times "0,66" = 330$. Depreciação, 120. Investimento em imobilizado, $100 + 120 = 220$. Aumento da NCG de 310 (ano 0: $260 + 220 - 130 - 40$) para 350 (ano 1): $Delta "NCG" = 40$. Então
  $ "FCFF" = 330 + 120 - 220 - 40 = 190. $
  Pela demonstração dos fluxos de caixa (Capítulo 2): caixa operacional de 344 mais os juros líquidos após o imposto de 66 ($100 times "0,66"$), menos o investimento de 220: $344 + 66 - 220 = 190$, igual. O FCFE é $190 - 66 + 58 = 182$, o que concilia com o caixa distribuído e retido: dividendos de 132 mais aumento de caixa de 50.

  A #strong[taxa de conversão] do NOPAT em caixa foi de $190 / 330 = "57,6%"$, e a #strong[taxa de reinvestimento] ($("capex" - "depreciação" + Delta "NCG") / "NOPAT" = 140 / 330$) de 42,4%. A parcela do NOPAT não reinvestida (57,6%) é o que a empresa poderia distribuir a credores e acionistas sem deixar de crescer à taxa atual.
]

#fig("fig_fcff", [Do NOPAT ao FCFF da Alfa (ano 1, R\$ milhões): a depreciação não é saída de caixa, mas o investimento e o aumento do capital de giro consomem 260 do que o lucro operacional gerou.])

Dois pontos de atenção. Primeiro, um FCFF negativo não é necessariamente mau: empresas em crescimento investem mais do que geram, e o que importa é se o retorno dos investimentos (ROIC) supera o custo de capital. Segundo, um FCFF alto por corte de investimentos é insustentável: o capex abaixo da depreciação consome a base de ativos. O valor da empresa é o valor presente dos FCFF descontados pelo WACC, e o do capital próprio, o dos FCFE descontados pelo custo do capital próprio (Capítulo 12 do livro de Investimentos).

=== 4.2 Planejamento financeiro pelo percentual das vendas

O planejamento financeiro projeta as demonstrações para um cenário de vendas e responde à pergunta: quanto financiamento externo a empresa precisará? O método do #strong[percentual das vendas] supõe que as contas ligadas à operação variam na mesma proporção das vendas, enquanto as contas financeiras (dívida, capital) são decisões. Um plano mínimo exige:

+ projetar a receita e o lucro líquido (margem líquida constante);
+ projetar os ativos que acompanham as vendas (caixa, recebíveis, estoques e, se a capacidade está esgotada, o imobilizado) e os passivos espontâneos (fornecedores, obrigações operacionais);
+ definir a política de dividendos para encontrar o lucro retido;
+ calcular a diferença entre os ativos necessários e os recursos disponíveis: a #strong[necessidade de financiamento externo] (NFE).

#exemplo("a Alfa cresce 20%")[
  A receita sobe de 2.000 para 2.400. Todos os ativos (caixa, recebíveis, estoques e imobilizado, pois a capacidade está plena), os fornecedores e as obrigações operacionais crescem 20%; a margem líquida permanece 13,2% e o payout, 50%.

  #table(
    columns: (2.4fr, 1fr, 1fr),
    table.header([Item], [Ano 1], [Projetado]),
    [Ativo total], [2.500], [3.000],
    [Fornecedores e obrigações operacionais], [200], [240],
    [Dívida (curto e longo prazos), mantida], [1.000], [1.000],
    [Patrimônio líquido (1.300 + lucro retido)], [1.300], [1.458,4],
    [Passivo mais PL antes do financiamento externo], [2.500], [2.698,4],
  )

  O lucro líquido projetado é $"0,132" times 2.400 = "316,8"$, e o retido, $"316,8" times "0,5" = "158,4"$. A diferença entre os ativos necessários e as fontes é $3.000 - "2.698,4" = "301,6"$. A forma direta é a mesma: $"NFE" = Delta "Ativo" - Delta "Passivos espontâneos" - "Lucro retido" = 500 - 40 - "158,4" = "301,6"$. Se a NFE for financiada por dívida, o endividamento sobre o PL sobe de 0,77 para $1.301,6 / 1.458,4 = "0,89"$ (e o juro adicional reduzirá o lucro projetado, o que cria uma circularidade que se resolve por iteração).
]

As alavancas para fechar a NFE são: reter mais lucro, emitir ações, endividar-se mais, aumentar a eficiência do capital de giro (reduzir PMR e PME), alugar em vez de comprar ativos ou desacelerar o crescimento.

=== 4.3 Crescimento interno e sustentável

Como a NFE depende do crescimento, é útil saber até onde a empresa cresce sem financiamento externo, ou apenas com dívida proporcional.

- A #strong[taxa de crescimento interno] é a maior taxa que se atinge só com lucros retidos (sem nova dívida nem ações): $g_"int" = ("ROA" times b) / (1 - "ROA" times b)$, com $b$ a taxa de retenção.
- A #strong[taxa de crescimento sustentável] é a maior taxa que se atinge sem emitir ações e mantendo o endividamento sobre o PL constante: $g^* = ("ROE" times b) / (1 - "ROE" times b)$.

Para a Alfa, com ROA de 10,56%, ROE de 20,31% e $b = "50%"$: $g_"int" = "5,28%" / "94,72%" = "5,6%"$ e $g^* = "10,15%" / "89,85%" = "11,3%"$. Esse último valor coincide com o crescimento observado do PL (132 sobre 1.168). Uma empresa que quer crescer 20%, como no exemplo, está acima da taxa sustentável e precisa alterar a política financeira: aumentar o endividamento sobre o PL (e o risco), reter mais, melhorar a margem e o giro ou captar capital.

A relação mostra por que o ROE é uma limitação do crescimento: $g^*$ depende da margem, do giro, da alavancagem e da retenção, os mesmos fatores do DuPont (Capítulo 3).

=== 4.4 Alavancagem operacional e financeira

Os custos da empresa se dividem em #strong[variáveis] (proporcionais ao volume) e #strong[fixos] (independentes do volume no curto prazo, como aluguel, depreciação e parte da folha). A margem de contribuição é a receita menos os custos variáveis. Seja, na Alfa, custo variável de 1.100 e custo fixo de 400 (incluindo a depreciação de 120): contribuição de 900 (45% da receita) e EBIT de $900 - 400 = 500$.

O #strong[grau de alavancagem operacional] (GAO) mede quanto o EBIT varia em proporção à variação das vendas:
$ "GAO" = ("Margem de contribuição") / "EBIT" = 900 / 500 = "1,8". $
Um aumento de 10% nas vendas eleva o EBIT em 18%; uma queda de 10% o reduz em 18%. O #strong[grau de alavancagem financeira] (GAF) mede quanto o lucro antes do imposto varia em proporção à variação do EBIT:
$ "GAF" = "EBIT" / ("EBIT" - "Juros líquidos") = 500 / 400 = "1,25". $
O #strong[grau de alavancagem total] é o produto: $"GAT" = "GAO" times "GAF" = "2,25"$. Um aumento de 10% na receita eleva o lucro antes do imposto (e o líquido, com alíquota proporcional) em 22,5%: com a receita em 2.200, a contribuição é $0,45 times 2.200 = 990$, o EBIT é 590 (+18%) e o lucro antes do imposto é $590 - 100 = 490$ (+22,5%).

#proposicao("alavancagem e risco")[
  A alavancagem operacional e a financeira ampliam, nas duas direções, a variação das vendas sobre o lucro. Uma empresa com muitos custos fixos (alavancagem operacional alta) deve manter dívida moderada, pois o risco do acionista é o produto dos dois efeitos. Quanto mais cíclica a receita, mais prudente deve ser a combinação.
]

Os #strong[pontos de equilíbrio] são os níveis de receita em que o resultado é nulo, conforme o critério:

- *Contábil*: $"custos fixos" / "margem de contribuição percentual" = 400 / "0,45" = "888,9"$.
- *Financeiro*: cobre também os juros: $(400 + 100) / "0,45" = "1.111,1"$.
- *De caixa*: exclui a depreciação, que não é saída de caixa: $(400 - 120) / "0,45" = "622,2"$.

Com receita de 2.000, a Alfa tem folga de 55,6% sobre o equilíbrio contábil, o que mede a #emph[margem de segurança] operacional.

#fig("fig_equilibrio", [Resultado da Alfa em função da receita: EBIT (inclinação 45% da receita) e lucro antes do imposto, com os pontos de equilíbrio contábil e financeiro. As linhas se cruzam em zero em 889 e 1.111.])

=== 4.5 Orçamento de caixa de curto prazo

O plano financeiro é anual; o #strong[orçamento de caixa] organiza as entradas e saídas por mês, e antecipa os períodos de falta ou de sobra de caixa. Os passos: projetar as vendas, converter em recebimentos conforme o prazo de cobrança, projetar os pagamentos (compras, custos, impostos, investimentos), calcular o saldo e comparar com o saldo mínimo desejado.

#exemplo("orçamento de caixa trimestral (R$ mil)")[
  Vendas: dezembro, 90; janeiro, 100; fevereiro, 120; março, 150. Recebimentos: 40% à vista e 60% no mês seguinte. As compras de cada mês são 50% das vendas do mês seguinte e pagas no mês seguinte (os pagamentos do mês $m$ valem $"0,5"$ das vendas de $m$). Outras despesas pagas: 30 por mês; investimento de 40 em fevereiro; impostos de 20 em março. Saldo inicial de 20 e mínimo desejado de 15.

  #table(
    columns: (2.4fr, 1fr, 1fr, 1fr),
    table.header([Item], [Janeiro], [Fevereiro], [Março]),
    [Recebimentos], [94], [108], [132],
    [Pagamentos], [(80)], [(130)], [(125)],
    [Fluxo líquido do mês], [14], [(22)], [7],
    [Saldo antes de financiamento], [34], [12], [22],
    [Financiamento (+) ou amortização (−)], [0], [3], [(3)],
    [Saldo final], [34], [15], [19],
  )

  Em fevereiro, o investimento faz o saldo (12) cair abaixo do mínimo (15), e é preciso captar 3, que são pagos em março. O orçamento mostra, com antecedência, que o problema é pontual e pequeno; uma linha de crédito de curto prazo resolve.
]

#resumo[
  O FCFF é o NOPAT mais a depreciação, menos o investimento e o aumento do capital de giro, e é o caixa disponível a credores e acionistas; o FCFE desconta juros após impostos e soma a captação líquida. O plano financeiro pelo percentual das vendas calcula a necessidade de financiamento externo, a diferença entre o aumento dos ativos e o das fontes espontâneas e do lucro retido. As taxas de crescimento interno e sustentável mostram até onde a empresa cresce sem novos recursos ou sem alterar a estrutura de capital. A alavancagem operacional (custos fixos) e a financeira (juros) ampliam a variação do lucro; os pontos de equilíbrio contábil, financeiro e de caixa medem a folga. O orçamento de caixa antecipa a falta e a sobra de caixa ao longo do ano.
]

#exercicios[
  + EBIT de 400, alíquota de 34%, depreciação de 50, investimento em imobilizado de 110 e aumento da NCG de 30. Calcule o NOPAT e o FCFF.
  + Com o FCFF do exercício anterior, juros de 60 antes do imposto (alíquota de 34%) e captação líquida de dívida de 25, calcule o FCFE.
  + O caixa operacional é de 280, os juros pagos são de 50 (já deduzidos do lucro), a alíquota é de 34% e o investimento é de 120. Calcule o FCFF.
  + Receita de 1.000, ativos de 800 e passivos espontâneos de 150 (todos proporcionais às vendas), margem líquida de 8% e payout de 40%. Se a receita crescer 25%, calcule a necessidade de financiamento externo.
  + ROA de 8%, ROE de 16% e retenção de 60%. Calcule as taxas de crescimento interno e sustentável.
  + Preço de venda de 50 por unidade, custo variável de 30 por unidade, custos fixos de 600 e juros de 200. Para 60 unidades, calcule EBIT, GAO, GAF e GAT. Estime o efeito de um aumento de 10% das unidades sobre o EBIT e sobre o lucro antes do imposto.
  + Custos fixos de 600 (incluindo depreciação de 100), margem de contribuição de 40% e juros de 80. Calcule os pontos de equilíbrio contábil, financeiro e de caixa.
  + Saldo inicial de caixa de 50, recebimentos de 200, pagamentos de 260 e saldo mínimo de 40. Qual o financiamento necessário no mês?
  + Por que o FCFE pode ser maior que os dividendos pagos? Dê um uso para a diferença e um risco da escolha.
  + Uma empresa quer crescer 20% ao ano, mas sua taxa de crescimento sustentável é de 11%. Cite quatro alternativas para fechar a diferença e um custo associado a cada uma.
]
