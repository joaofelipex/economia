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

  O lucro líquido projetado é $"0,132" times 2.400 = "316,8"$, e o retido, $"316,8" times "0,5" = "158,4"$. A diferença entre os ativos necessários e as fontes é $3.000 - "2.698,4" = "301,6"$. A forma direta é a mesma: $"NFE" = Delta "Ativo" - Delta "Passivos espontâneos" - "Lucro retido" = 500 - 40 - "158,4" = "301,6"$. Se a NFE for financiada por dívida, o endividamento sobre o PL sobe de 0,77 para $"1.301,6" / "1.458,4" = "0,89"$ (e o juro adicional reduzirá o lucro projetado, o que cria uma circularidade que se resolve por iteração).
]

As alavancas para fechar a NFE são: reter mais lucro, emitir ações, endividar-se mais, aumentar a eficiência do capital de giro (reduzir PMR e PME), alugar em vez de comprar ativos ou desacelerar o crescimento.

=== 4.3 Crescimento interno e sustentável

Como a NFE depende do crescimento, é útil saber até onde a empresa cresce sem financiamento externo, ou apenas com dívida proporcional.

- A #strong[taxa de crescimento interno] é a maior taxa que se atinge só com lucros retidos (sem nova dívida nem ações): $g_"int" = ("ROA" times b) / (1 - "ROA" times b)$, com $b$ a taxa de retenção.
- A #strong[taxa de crescimento sustentável] é a maior taxa que se atinge sem emitir ações e mantendo o endividamento sobre o PL constante: $g^* = ("ROE" times b) / (1 - "ROE" times b)$.

Para a Alfa, com ROA de 10,56%, ROE de 20,31% e $b = "50%"$: $g_"int" = "5,28%" / "94,72%" = "5,6%"$ e $g^* = "10,15%" / "89,85%" = "11,3%"$. Esse último valor coincide com o crescimento observado do PL (132 sobre 1.168). Uma empresa que quer crescer 20%, como no exemplo, está acima da taxa sustentável e precisa alterar a política financeira: aumentar o endividamento sobre o PL (e o risco), reter mais, melhorar a margem e o giro ou captar capital.

A taxa de crescimento interno, por essa fórmula, supõe que todo o ativo novo é financiado pela retenção, sem contar as fontes espontâneas (fornecedores e obrigações operacionais) que a NFE da Seção 4.2 desconta. Com elas, a NFE da Alfa é nula a um crescimento de cerca de 6,1%, um pouco acima dos 5,6%. As duas medidas respondem à mesma pergunta com hipóteses diferentes, e convém dizer qual foi usada.

A relação mostra por que o ROE é uma limitação do crescimento: $g^*$ depende da margem, do giro, da alavancagem e da retenção, os mesmos fatores do DuPont (Capítulo 3).

=== 4.4 Alavancagem operacional e financeira

Os custos da empresa se dividem em #strong[variáveis] (proporcionais ao volume) e #strong[fixos] (independentes do volume no curto prazo, como aluguel, depreciação e parte da folha). A margem de contribuição é a receita menos os custos variáveis. Seja, na Alfa, custo variável de 1.100 e custo fixo de 400 (incluindo a depreciação de 120): contribuição de 900 (45% da receita) e EBIT de $900 - 400 = 500$.

O #strong[grau de alavancagem operacional] (GAO) mede quanto o EBIT varia em proporção à variação das vendas:
$ "GAO" = ("Margem de contribuição") / "EBIT" = 900 / 500 = "1,8". $
Um aumento de 10% nas vendas eleva o EBIT em 18%; uma queda de 10% o reduz em 18%. O #strong[grau de alavancagem financeira] (GAF) mede quanto o lucro antes do imposto varia em proporção à variação do EBIT:
$ "GAF" = "EBIT" / ("EBIT" - "Juros líquidos") = 500 / 400 = "1,25". $
O #strong[grau de alavancagem total] é o produto: $"GAT" = "GAO" times "GAF" = "2,25"$. Um aumento de 10% na receita eleva o lucro antes do imposto (e o líquido, com alíquota proporcional) em 22,5%: com a receita em 2.200, a contribuição é $"0,45" times 2.200 = 990$, o EBIT é 590 (+18%) e o lucro antes do imposto é $590 - 100 = 490$ (+22,5%).

#proposicao("alavancagem e risco")[
  A alavancagem operacional e a financeira ampliam, nas duas direções, a variação das vendas sobre o lucro. Uma empresa com muitos custos fixos (alavancagem operacional alta) deve manter dívida moderada, pois o risco do acionista é o produto dos dois efeitos. Quanto mais cíclica a receita, mais prudente deve ser a combinação.
]

Os #strong[pontos de equilíbrio] são os níveis de receita em que o resultado é nulo, conforme o critério:

- *Contábil*: $"custos fixos" / "margem de contribuição percentual" = 400 / "0,45" = "888,9"$.
- *Financeiro*: cobre também os juros: $(400 + 100) / "0,45" = "1.111,1"$.
- *De caixa*: exclui a depreciação, que não é saída de caixa: $(400 - 120) / "0,45" = "622,2"$. Não inclui os juros; com eles, o caixa se equilibra em $(400 - 120 + 100) / "0,45" = "844,4"$.

A terminologia varia: parte da literatura brasileira de custos chama de #emph[financeiro] o ponto que exclui a depreciação (aqui, o de caixa) e de #emph[econômico] o que acrescenta aos custos fixos o retorno exigido sobre o capital próprio. Ao comparar fontes, confira o que entra no numerador, e não o nome.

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

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Incluir juros e amortização no fluxo de caixa livre da firma: o custo do capital já está na taxa de desconto.
  - Esquecer a variação da necessidade de capital de giro e o investimento de reposição.
  - Planejar um crescimento acima do sustentável sem identificar de onde virá o financiamento externo; e confundir alavancagem operacional com financeira.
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

== Capítulo 5 --- Orçamento de capital
#objetivos[
  - Aplicar e comparar as regras de decisão de investimento: VPL, TIR, payback, índice de lucratividade e TIR modificada.
  - Explicar por que o VPL é o critério coerente com o objetivo de maximizar valor e quando a TIR o contradiz.
  - Construir os fluxos de caixa incrementais de um projeto, tratando corretamente impostos, capital de giro, custos irrecuperáveis, custos de oportunidade e canibalização.
  - Comparar projetos de vidas desiguais pelo custo anual equivalente e tratar inflação e racionamento de capital.
]

=== 5.1 O processo de orçamento de capital

#strong[Orçamento de capital] é o processo de planejar e decidir os investimentos de longo prazo da empresa em ativos reais: equipamentos, instalações, desenvolvimento de produtos, aquisições. É a decisão que mais diretamente cria (ou destrói) valor, porque define onde o capital escasso será aplicado e por muitos anos. O processo envolve gerar propostas, estimar fluxos de caixa, avaliá-los com um critério e uma taxa de desconto, escolher entre alternativas e, depois, acompanhar os resultados efetivos contra os previstos.

Os projetos se classificam pela relação entre si. São #strong[independentes] quando a aceitação de um não afeta os demais; #strong[mutuamente excludentes] quando só um pode ser escolhido (duas tecnologias para a mesma fábrica); #strong[contingentes] quando um depende do outro (a rede de distribuição só faz sentido com a nova fábrica). A classificação importa porque os critérios de decisão se comportam de modo diferente em cada caso: com projetos independentes e sem restrição de capital, basta aceitar todos os que criam valor; com projetos excludentes, é preciso ordenar.

O fundamento é o que se viu nos Capítulos 1 e 4: o projeto deve ser avaliado pelos #emph[fluxos de caixa livres que gera], descontados a uma taxa que reflita o risco desses fluxos. A taxa de desconto é o assunto do Capítulo 7 e o tratamento do risco é o do Capítulo 6; neste capítulo, a taxa é um dado (14% ao ano, nominal, nos exemplos) e os fluxos são o objeto.

=== 5.2 Regras de decisão

#definicao("valor presente líquido (VPL)")[
  O VPL de um projeto com fluxos $F_0, F_1, dots, F_n$ (com $F_0 < 0$, o investimento inicial) e custo de capital $r$ é
  $ "VPL" = sum_(t=0)^n F_t / (1 + r)^t. $
  A regra: aceitar o projeto se $"VPL" > 0$; entre projetos excludentes, escolher o de maior VPL.
]

O VPL mede, em reais de hoje, quanto o projeto acrescenta ao valor da empresa depois de remunerar o capital ao custo exigido. Tem duas propriedades decisivas. A primeira é a #strong[aditividade]: o VPL de um conjunto de projetos é a soma de seus VPLs, o que permite avaliar cada projeto isoladamente e somar. A segunda é que ele #emph[usa todos os fluxos] e os desconta à taxa correta do capital. Aceitar projetos de VPL positivo aumenta a riqueza dos acionistas em exatamente o valor do VPL, o que liga a regra ao objetivo do Capítulo 1.

#definicao("taxa interna de retorno (TIR)")[
  A TIR é a taxa $"TIR"$ que anula o VPL: $sum_(t=0)^n F_t \/ (1 + "TIR")^t = 0$. A regra: aceitar o projeto se $"TIR" > r$.
]

A TIR é a taxa de retorno anual composta que o projeto rende sobre o capital que permanece investido; é atraente por ser um número fácil de comunicar e comparável ao custo de capital. #strong[Payback simples] é o tempo necessário para que os fluxos acumulados recuperem o investimento; o #strong[payback descontado] faz o mesmo com os fluxos descontados a $r$. O #strong[índice de lucratividade] (IL) é o valor presente dos fluxos futuros dividido pelo investimento, $"IL" = (sum_(t=1)^n F_t \/ (1 + r)^t) / (-F_0)$; vale mais que 1 quando o VPL é positivo. A #strong[TIR modificada] (TIRM) responde a outra pergunta: quanto rende ao ano o investimento #emph[inicial], até o fim do projeto, contando o que se ganha com os fluxos intermediários. A TIR só responde a essa pergunta se os fluxos puderem ser reinvestidos à própria TIR, o que em geral é otimista; como retorno sobre o capital ainda investido, ela não depende de reinvestimento. Para calcular a TIRM, leva-se cada fluxo positivo ao valor futuro na data final, à taxa de reinvestimento (em geral o custo de capital), e calcula-se a taxa que iguala esse valor futuro ao investimento inicial.

#exemplo("as cinco medidas de um projeto (R$ milhões)")[
  Investimento de 1.000 e fluxos de 300, 400, 500 e 600 nos anos 1 a 4, com custo de capital de 14%.
  - Valores presentes dos fluxos: $300/"1,14" = "263,16"$; $400/"1,14"^2 = "307,78"$; $500/"1,14"^3 = "337,49"$; $600/"1,14"^4 = "355,25"$; soma $"1.263,68"$. Logo $"VPL" = "1.263,68" - 1.000 = "263,68"$ e $"IL" = "1,264"$.
  - TIR: a taxa que anula o VPL é de 24,89% ao ano, bem acima de 14%.
  - Payback simples: após dois anos recuperaram-se 700; faltam 300, e o terceiro fluxo é 500, de modo que o payback é de $2 + 300/500 = "2,6"$ anos. O payback descontado, com os valores presentes acumulados (263,16; 570,94; 908,43; 1.263,68), é de $3 + "91,57"/"355,25" = "3,26"$ anos.
  - TIRM: o valor futuro dos fluxos a 14% é $300 times "1,14"^3 + 400 times "1,14"^2 + 500 times "1,14" + 600 = "2.134,30"$, e $("2.134,30"/1.000)^(1/4) - 1 = "20,87%"$, menor que a TIR de 24,89%, porque o reinvestimento é feito a 14% e não a 24,89%.
  Todas as regras aceitam o projeto, e o VPL diz quanto ele vale: R\$ 263,68 milhões em valor presente.
]

Em pesquisas com diretores financeiros norte-americanos, como a de Graham e Harvey (2001), cerca de três quartos dizem usar VPL ou TIR sempre ou quase sempre, e pouco mais da metade, o payback. O payback é fácil de calcular e informa sobre liquidez e exposição ao risco (quanto mais cedo o capital volta, menos incerteza se carrega), mas ignora o valor do dinheiro no tempo (o simples), ignora os fluxos posteriores à data de corte e não tem referência objetiva de aceitação. Serve como filtro auxiliar, nunca como critério de criação de valor.

=== 5.3 Quando a TIR e o VPL discordam

Para projetos independentes, convencionais (um desembolso seguido de entradas) e sem restrição de capital, VPL e TIR dão a mesma resposta, pois $"VPL" > 0$ se e somente se $"TIR" > r$. Os conflitos aparecem em três situações.

#strong[Escala diferente.] Entre excludentes, a TIR ignora o tamanho do investimento. O projeto A investe 100 e devolve 150 em um ano (TIR de 50%, VPL de 31,58 a 14%); o projeto B investe 1.000 e devolve 1.400 (TIR de 40%, VPL de 228,07). Pela TIR, A vence; mas o capital não usado em A (900) não rende 50% de graça, e o que importa para o acionista é a riqueza total criada, de modo que B é melhor.

#strong[Distribuição no tempo.] Considere dois projetos excludentes com investimento de 1.000: o projeto P rende 700, 500 e 300; o projeto Q rende 200, 500 e 1.000. A TIR de P é 27,61% e a de Q, 24,57%; mas o VPL a 14% é de 201,26 para P e de 235,14 para Q. A discordância ocorre porque o ordenamento depende da taxa de desconto. As curvas de VPL contra a taxa, o #strong[perfil do VPL] da Figura 6, se cruzam na #strong[taxa de Fisher], que é a TIR do #emph[projeto incremental] (fluxos de Q menos os de P: 0, −500, 0, +700), de 18,32%. Com custo de capital abaixo de 18,32%, Q é melhor; acima, P. O projeto incremental ensina o procedimento correto com a TIR: comparar, em vez de ordenar as TIRs, a TIR do investimento adicional com o custo de capital.

#fig("fig_vpl_perfil", [Perfil do VPL de dois projetos excludentes. A TIR de P é maior, mas, com custo de capital abaixo da taxa de Fisher (18,3%), o VPL de Q é maior; é o VPL que mede a riqueza criada.])

#strong[Fluxos não convencionais.] Se os sinais dos fluxos mudam mais de uma vez, a equação da TIR pode ter várias raízes ou nenhuma. Uma mina com custo de recuperação ambiental ao final tem fluxos de $-1.000$, $+5.000$ e $-6.000$: o VPL é nulo tanto a 100% como a 200%, e a 14% vale $-"1.230,84"$. Nenhuma das duas "TIR" tem significado econômico, e o VPL, que independe da multiplicidade, rejeita o projeto. Também podem confundir os projetos do tipo financiamento (entrada primeiro, saída depois), em que a regra se inverte: aceita-se quando a TIR é #emph[menor] que o custo de capital.

#proposicao("por que o VPL é o critério de referência")[
  O VPL (i) usa todos os fluxos de caixa, (ii) desconta-os ao custo de oportunidade do capital, (iii) é aditivo, e (iv) mede diretamente a variação de riqueza dos acionistas, sem exigir hipóteses sobre o reinvestimento. A TIR e o IL só coincidem com ele em casos restritos, e o payback não é uma medida de valor.
]

#atencao[
  A TIR é um bom #emph[complemento] ao VPL, pois informa a margem de segurança sobre o custo de capital: no projeto do exemplo, a TIR de 24,89% contra 14% mostra que o custo de capital poderia subir muito antes de o VPL se anular. Mas, em caso de conflito, prevalece o VPL.
]

=== 5.4 Fluxos de caixa incrementais

A parte mais difícil do orçamento de capital não é a conta, é a #emph[definição dos fluxos]. Os princípios abaixo reúnem os erros mais comuns.

+ #strong[Fluxos incrementais.] Conta-se apenas o que muda com a decisão: a diferença entre os fluxos da empresa com o projeto e sem ele.
+ #strong[Caixa, não lucro.] Usa-se o fluxo de caixa livre do Capítulo 4: $"FCFF" = (R - C - D)(1 - t) + D - "Capex" - Delta "NCG"$, com $R$ a receita, $C$ os custos e despesas de caixa e $D$ a depreciação. De modo equivalente, $"FCFF" = (R - C)(1 - t) + t D - "Capex" - Delta "NCG"$: o termo $t D$ é o #strong[escudo fiscal da depreciação], que torna a depreciação relevante embora não seja saída de caixa.
+ #strong[Custos irrecuperáveis (afundados) são irrelevantes.] O estudo de viabilidade já pago não muda com a decisão de seguir adiante.
+ #strong[Custos de oportunidade são relevantes.] Se o projeto usa um terreno ou uma máquina que a empresa já possui, o custo é o que se obteria com o melhor uso alternativo (a venda), líquido dos impostos sobre a venda, e não o custo contábil.
+ #strong[Efeitos sobre outros produtos.] A #emph[canibalização] (vendas perdidas de produtos existentes) reduz o fluxo incremental; sinergias o aumentam.
+ #strong[Capital de giro.] O projeto exige aumento da NCG no início (estoques, recebíveis) e a libera no fim; ambos entram no fluxo.
+ #strong[Valor residual.] Ao final, contam-se o valor de venda dos ativos e o imposto sobre o ganho (venda por mais que o valor contábil residual).
+ #strong[Financiamento fora do fluxo.] Os juros e as amortizações da dívida não entram no FCFF, pois o custo do capital já está na taxa de desconto; incluí-los seria contar a mesma coisa duas vezes.

#exemplo("expansão da Alfa (R$ milhões)")[
  A Alfa avalia uma nova linha de produção. Equipamento de 1.000, depreciado linearmente em cinco anos (200 por ano, sem valor contábil ao final); aumento da NCG de 100 no início, recuperada ao final; receita incremental de 900 por ano e custos de caixa de 500 por ano; perda, nas linhas existentes, de uma contribuição de 50 por ano (canibalização); alíquota de 34%; valor de venda do equipamento ao final do ano 5 de 150, sobre valor contábil zero. Um estudo de mercado de 40, já pago, não entra. Custo de capital: 14%.

  Lucro operacional incremental: $900 - 500 - 50 - 200 = 150$; NOPAT $= 150 times "0,66" = 99$; FCFF anual $= 99 + 200 = 299$. Em outra forma: $(900 - 500 - 50) times "0,66" + "0,34" times 200 = 231 + 68 = 299$. No ano 5, soma-se a recuperação da NCG (100) e a venda do equipamento líquida do imposto, $150 - "0,34" times 150 = 99$.

  #table(
    columns: (1fr, auto, auto, auto, auto, auto, auto),
    table.header([Ano], [0], [1], [2], [3], [4], [5]),
    [Investimento e NCG], [(1.100)], [], [], [], [], [],
    [FCFF operacional], [], [299], [299], [299], [299], [299],
    [NCG recuperada e residual líquido], [], [], [], [], [], [199],
    [Fluxo total], [(1.100)], [299], [299], [299], [299], [498],
  )

  $"VPL" = -1.100 + 299 times (1 - "1,14"^(-4)) / "0,14" + 498 / "1,14"^5 = "29,85"$, com TIR de 15,04%, payback de 3,68 anos e IL de 1,027. O projeto cria um pequeno valor, e sua margem sobre o custo de capital é estreita (um ponto percentual), o que torna o Capítulo 6 indispensável. Sem a canibalização, o VPL seria de 143,14; esquecer a NCG o elevaria artificialmente a 77,91; incluir o estudo de 40 o rebaixaria erroneamente para $-"10,15"$.
]

#mercado[
  No Brasil, vários pontos exigem cuidado. A #emph[depreciação fiscal] segue taxas fixadas pela Receita Federal (hoje, o Anexo III da IN RFB 1.700/2017, por bem), que podem diferir da depreciação contábil; o escudo fiscal usa a fiscal. Os tributos sobre a receita (ICMS, PIS/Cofins, ISS, e, na transição da reforma do consumo, IBS e CBS) reduzem a receita líquida e geram ou não créditos sobre investimentos conforme a regra vigente; empresas no lucro presumido não usam o escudo da depreciação. Incentivos setoriais e regionais podem alterar fluxos e devem ser modelados como tal. Confira sempre a norma vigente.
]

=== 5.5 Projetos com vidas desiguais

Para escolher entre equipamentos com vidas diferentes, comparar o valor presente dos custos é enganoso: o de vida mais curta parece mais barato apenas porque cobre menos tempo. A solução é o #strong[custo anual equivalente] (CAE): a parcela uniforme que tem o mesmo valor presente do custo do ativo, em sua vida útil,
$ "CAE" = "VP dos custos" / a_(n, r), quad a_(n,r) = (1 - (1 + r)^(-n)) / r. $
Supõe-se que o ativo será substituído por outro idêntico ao final da vida, o que torna comparável a escolha entre ciclos diferentes.

#exemplo("máquina A ou máquina B")[
  A máquina A custa 1.000, dura três anos e tem manutenção de 100 por ano; a B custa 1.400, dura cinco anos e tem manutenção de 60 por ano. Custo de capital de 12% (sem impostos, para simplificar). Valores presentes dos custos: $1.000 + 100 times "2,4018" = "1.240,18"$ para A e $1.400 + 60 times "3,6048" = "1.616,29"$ para B. O CAE de A é $"1.240,18"/"2,4018" = "516,35"$ por ano e o de B é $"1.616,29"/"3,6048" = "448,37"$ por ano. A B, apesar de mais cara, é menos custosa por ano de serviço.
]

=== 5.6 Inflação

Taxa de desconto e fluxos devem ser expressos na mesma base: fluxos #strong[nominais] (em reais correntes) com taxa nominal, ou fluxos #strong[reais] (em reais constantes) com taxa real. A relação é de Fisher: $(1 + r_"nom") = (1 + r_"real")(1 + pi)$.

#exemplo("fluxos reais e nominais")[
  Investimento de 250 e fluxos reais de 100 por ano durante três anos; taxa real de 8% e inflação de 5%. A taxa nominal é $"1,08" times "1,05" - 1 = "13,4%"$ e os fluxos nominais são 105; 110,25 e 115,76. O VPL é o mesmo nas duas bases, 7,71. O erro frequente é misturar: descontar fluxos nominais à taxa real superestima o valor.
]

Há uma assimetria importante: a depreciação fiscal é fixada em reais nominais históricos, e por isso o escudo fiscal perde valor real com a inflação. Se o equipamento de 250 do exemplo é depreciado em três anos, o escudo fiscal é de $250/3 times "0,34" = "28,33"$ por ano, cujo valor presente a 13,4% é $"66,45"$; tratá-lo como fluxo real, descontado a 8%, daria 73,02, superestimando em 6,57.

=== 5.7 Racionamento de capital

Quando a empresa tem mais projetos de VPL positivo do que capital para financiá-los, ocorre o #strong[racionamento de capital]. Em teoria, uma empresa em mercados eficientes captaria o que fosse preciso; na prática, há limites internos (orçamento, risco, capacidade gerencial) ou externos (acesso a crédito). O critério passa a ser maximizar o VPL total sujeito ao orçamento. O IL ajuda a ordenar (aceitam-se os projetos por ordem de $"VPL"\/"investimento"$ até esgotar o orçamento), mas só garante o ótimo quando os projetos são divisíveis; em geral é preciso comparar as combinações possíveis, ou usar programação inteira em casos maiores.

#exemplo("orçamento de 800")[
  Quatro projetos independentes (investimento; VPL): A (500; 120), B (300; 90), C (400; 100), D (200; 40). Pelo VPL por real investido, a ordem é B (0,30), C (0,25), A (0,24) e D (0,20). Aceitando B e C, usam-se 700 e obtém-se VPL de 190; sobram 100, que não financiam A nem D. A combinação A e B usa 800 e rende 210, a melhor entre as viáveis. A regra do IL falhou porque os projetos são indivisíveis e o orçamento não foi esgotado.
]

Duas observações completam o quadro. O racionamento tem um custo implícito: o #emph[preço-sombra] do capital, que é o VPL adicional obtido por real extra de orçamento, e que sinaliza se vale expandir a capacidade de captação. E a restrição é, em geral, uma decisão gerencial que merece escrutínio: se o orçamento exclui projetos de VPL positivo por razões não econômicas, o problema pode estar na política, não nos projetos.

=== 5.8 Prática e acompanhamento

A boa prática de orçamento de capital inclui: premissas explícitas e documentadas; análise de sensibilidade (Capítulo 6); #emph[pós-auditoria] dos projetos aprovados, comparando fluxos previstos e realizados; separação entre quem propõe e quem avalia, pois proponentes tendem ao otimismo; e atenção aos #emph[vieses de escala e de ancoragem]: projetos grandes e de patrocinadores influentes são aprovados com menos escrutínio. A pós-auditoria é também a única forma de calibrar o processo: se os projetos realizam sistematicamente menos do que o previsto, as projeções estão enviesadas.

#resumo[
  O orçamento de capital avalia investimentos pelos fluxos de caixa livres incrementais, descontados ao custo de capital. O VPL mede a riqueza criada, é aditivo e é o critério de referência. A TIR dá uma margem de segurança, mas pode contradizer o VPL em projetos de escalas ou perfis temporais diferentes, e pode ser múltipla ou inexistente com fluxos não convencionais; o payback e o IL são auxiliares. Os fluxos devem ser incrementais, após impostos, incluir o capital de giro, o valor residual e os custos de oportunidade, e excluir custos irrecuperáveis e juros. Projetos de vidas diferentes comparam-se pelo custo anual equivalente; fluxos e taxa devem estar na mesma base, nominal ou real; sob racionamento, maximiza-se o VPL total dentro do orçamento.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Escolher entre projetos excludentes pela TIR, sem comparar o VPL ou o projeto incremental.
  - Incluir custos afundados ou esquecer custos de oportunidade e canibalização.
  - Misturar fluxos reais com taxa nominal, ou descontar a depreciação sem considerar que o escudo fiscal é fixado em valores históricos.
]

#exercicios[
  + Investimento de 800 e fluxos de 250, 300, 350 e 400 nos anos 1 a 4, com custo de capital de 12%. Calcule o payback simples, o payback descontado, o VPL, o índice de lucratividade e a TIR (por tentativa, com precisão de um décimo de ponto percentual).
  + Dois projetos excludentes, com custo de capital de 10%: X investe 2.000 e rende 900 por ano durante quatro anos; Y investe 2.000 e rende 4.500 de uma vez ao final do ano 4. Calcule VPL e TIR de cada um, indique qual escolher e explique.
  + Os fluxos de um projeto são $-100$, $+230$ e $-132$. Mostre que 10% e 20% são TIRs, calcule o VPL a 15% e explique por que a regra da TIR é inaplicável.
  + Investimento de 1.000 e fluxos de 400 por ano durante quatro anos. Calcule a TIR e a TIRM, supondo reinvestimento a 8%. Explique a diferença.
  + Um projeto exige equipamento de 600, depreciado linearmente em quatro anos sem valor residual. A receita incremental é de 500 por ano e os custos de caixa, de 250 por ano; a alíquota é de 34% e o custo de capital, de 12%. Calcule o FCFF anual e o VPL.
  + Um projeto usará um terreno da empresa, de valor contábil 100 e valor de mercado 300 (a venda geraria imposto de 34% sobre o ganho). O valor presente das entradas líquidas do projeto é de 780 e a construção custa 400. Calcule o VPL correto e o VPL errado que resultaria do uso do valor contábil do terreno.
  + A máquina X custa 800, dura quatro anos e tem manutenção de 50 por ano; a Y custa 500, dura dois anos e tem manutenção de 80 por ano. Custo de capital de 10%, sem impostos. Qual tem o menor custo anual equivalente?
  + Investimento de 520 e fluxos reais de 200 por ano durante quatro anos; taxa real de 9% e inflação de 6%. Calcule a taxa nominal e o VPL em termos reais e nominais.
  + Orçamento de 1.000. Projetos (investimento; VPL): A (600; 150), B (400; 90), C (300; 80), D (500; 110), E (200; 60). Calcule o IL de cada um e as combinações viáveis; qual maximiza o VPL?
  + Por que o payback ainda é usado, apesar de suas falhas? Cite duas situações em que ele é um filtro razoável e uma em que é perigoso.
]

== Capítulo 6 --- Risco em projetos e opções reais
#objetivos[
  - Distinguir o risco do projeto de sua contribuição ao risco da empresa e dos acionistas.
  - Aplicar análise de sensibilidade, de cenários e de equilíbrio, e entender o papel e os limites da simulação.
  - Usar árvores de decisão para avaliar investimentos em etapas e o valor da informação.
  - Comparar a taxa ajustada ao risco com o equivalente-certeza.
  - Avaliar opções reais (adiar, abandonar, expandir) pelos modelos binomial e de Black-Scholes, e reconhecer seus limites.
]

=== 6.1 Incerteza e risco em projetos

Toda estimativa de fluxo de caixa é uma previsão. O VPL de um projeto calculado com os valores mais prováveis é uma única realização de uma distribuição. O Capítulo 5 mostrou, com a expansão da Alfa, um VPL de 29,85 e uma TIR de apenas um ponto acima do custo de capital: uma pequena variação nas premissas muda a decisão. Este capítulo trata de duas perguntas complementares: o quanto o resultado depende de premissas incertas, e como a possibilidade de reagir à incerteza altera o valor.

É útil separar fontes de risco: de #emph[mercado] (demanda, preço, câmbio), #emph[operacional] (custos, produtividade, prazos de obra), #emph[tecnológico], #emph[regulatório] e #emph[financeiro]. A teoria de carteiras (Livro de Investimentos, Capítulos 9 e 10) ensina que um investidor diversificado exige prêmio apenas pelo risco #emph[sistemático], a parte do risco que se correlaciona com o mercado, e que o risco idiossincrático do projeto, diversificável pelos acionistas, não deveria afetar a taxa de desconto. Há duas qualificações práticas. Primeiro, o risco do projeto que não se correlaciona com o mercado ainda pode importar para a empresa se esta enfrenta custos de dificuldades financeiras ou tem acionistas pouco diversificados (um controlador concentrado, por exemplo). Segundo, o beta de projetos individuais não é observável; o que se faz é estimar o beta do #emph[setor] ou do negócio (Capítulo 7) e analisar o risco específico por métodos de cenário e de simulação, sem misturar as duas coisas.

=== 6.2 Sensibilidade, cenários e equilíbrio

A #strong[análise de sensibilidade] varia uma premissa por vez, mantendo as demais, e mede o efeito sobre o VPL. Para o projeto de expansão da Alfa (VPL base de 29,85), os resultados são:

#table(
  columns: (1fr, auto, auto),
  table.header([Premissa], [VPL no valor desfavorável], [VPL no valor favorável]),
  [Receita anual: 810 a 990 (±10%)], [(174,08)], [233,77],
  [Custo de caixa anual: 550 a 450 (±10%)], [(83,45)], [143,14],
  [Valor residual do equipamento: 0 a 300], [(21,57)], [81,26],
  [Taxa de desconto: 16% a 12%], [(26,24)], [90,75],
)

O #strong[gráfico de tornado] (Figura 7) ordena as barras pela amplitude: a receita é a premissa dominante, e merece a maior parte do esforço de estimação. A análise de sensibilidade é simples e informativa, mas tem limites: varia as premissas isoladamente, quando em geral se movem juntas (receita e custos variáveis), e não diz nada sobre a #emph[probabilidade] de cada valor.

#fig("fig_tornado", [Sensibilidade do VPL da expansão da Alfa a quatro premissas. As barras vermelhas são os valores desfavoráveis e as verdes, os favoráveis; a receita tem de longe o maior efeito.])

A #strong[análise de cenários] varia premissas conjuntamente, em cenários coerentes, com probabilidades. Para a expansão da Alfa, suponha um cenário pessimista (receita de 720 e custos de caixa de 520; probabilidade 25%), um base (receita de 900 e custos de 500; 50%) e um otimista (receita de 1.080 e custos de 480; 25%). Os VPLs são $-"423,32"$; 29,85 e 483,01. O VPL esperado, 29,85, coincide com o base porque o fluxo é linear nas premissas e os cenários são simétricos; o desvio-padrão é de 320,44, enorme perante o valor esperado, e há probabilidade de 25% de perda (no cenário pessimista, de 423). Com assimetrias entre cenários (mais comuns na prática: os maus cenários costumam ser piores que os bons são favoráveis), o VPL esperado difere do VPL do caso base.

A #strong[análise de equilíbrio] procura o valor de uma variável que anula o VPL, o #emph[ponto de equilíbrio do VPL] (diferente do ponto de equilíbrio contábil do Capítulo 4, que usa o lucro). No projeto da Alfa, o VPL se anula com receita de 886,83 por ano (uma queda de apenas 1,5% sobre a premissa), com custo de caixa de 513,17 (aumento de 2,6%) ou com taxa de desconto de 15,04% (a própria TIR). Esses números dizem que o projeto aprovado com a premissa central não tem margem de segurança: erros pequenos de projeção revertem a decisão.

=== 6.3 Simulação de Monte Carlo

A #strong[simulação de Monte Carlo] sorteia valores das variáveis incertas, a partir de distribuições de probabilidade especificadas, calcula o VPL em cada sorteio e, após milhares de repetições, produz uma distribuição do VPL: média, dispersão, probabilidade de VPL negativo, percentis. É uma extensão natural da análise de cenários, e o modelo de fluxo de caixa permanece o do Capítulo 5; o que se acrescenta é a distribuição das entradas. Seu valor depende, porém, das hipóteses: se as distribuições e as #emph[correlações] entre as variáveis (preço e volume, custo e câmbio) forem mal especificadas, o resultado é uma falsa precisão. Duas cautelas: a simulação mede a dispersão dos resultados #emph[dadas] as distribuições, mas não diz se o risco é remunerado (a taxa de desconto continua devendo refletir o risco sistemático); e, sendo um instrumento de apoio, não elimina a necessidade de julgamento sobre as premissas dominantes, que a análise de sensibilidade já identificou.

=== 6.4 Árvores de decisão e o valor da informação

Muitos investimentos podem ser feitos em etapas, com decisões que dependem do que se aprende no caminho. A #strong[árvore de decisão] representa as decisões (quadrados) e os eventos incertos (círculos), e é resolvida de trás para frente: calcula-se, em cada nó de decisão, a melhor ação, e em cada nó de evento, o valor esperado.

#exemplo("teste de mercado antes de investir (R$ milhões)")[
  Um projeto custa 500. Se o mercado for favorável (probabilidade de 50%), o valor presente dos fluxos será 900; se desfavorável, 300. Sem informação adicional, o VPL esperado é $"0,5" times 900 + "0,5" times 300 - 500 = 100$. Um teste de mercado, com custo de 40 e executado em poucos meses (o que permite desprezar o desconto), revela o estado antes do compromisso. Com o teste, investe-se só se o mercado for favorável: o valor esperado é $-40 + "0,5" times (900 - 500) + "0,5" times 0 = 160$. O teste acrescenta 60 ao valor. O #strong[valor bruto da informação] é de 100 (a perda de 200 que se evita no estado desfavorável, com probabilidade de 50%) e o valor líquido, depois do custo de 40, é de 60.
]

A lógica é geral: informação só tem valor se puder mudar a decisão, e a possibilidade de decidir depois, com mais informação, é uma #emph[flexibilidade] que tem valor. Isso leva diretamente às opções reais.

=== 6.5 Taxa ajustada ao risco e equivalente-certeza

Há duas maneiras de descontar fluxos incertos. A mais usada é a #strong[taxa ajustada ao risco]: descontam-se os fluxos esperados a uma taxa $r$ acima da livre de risco $r_f$, que inclui o prêmio de risco. A outra é o #strong[equivalente-certeza]: substitui-se cada fluxo esperado $E[F_t]$ pelo valor certo $"EC"_t$ que o decisor trocaria por ele, e desconta-se pela taxa livre de risco: $"EC"_t = alpha_t E[F_t]$, com $alpha_t <= 1$, e
$ V = sum_t (alpha_t E[F_t]) / (1 + r_f)^t = sum_t E[F_t] / (1 + r)^t. $
A igualdade vale quando $alpha_t = ((1 + r_f)/(1 + r))^t$: a taxa ajustada constante equivale a um fator de certeza que decai à taxa constante: o risco aumenta com o tempo.

#exemplo("equivalência entre as duas abordagens")[
  Fluxos esperados de 300 nos anos 1 a 3, $r = "14%"$ e $r_f = "10%"$. Os fatores são $alpha_1 = "1,10"/"1,14" = "0,9649"$, $alpha_2 = "0,9311"$ e $alpha_3 = "0,8984"$, e os equivalentes-certeza são 289,47; 279,32 e 269,52. O valor presente é de 696,49 nas duas formas. Se, em vez disso, o risco estiver concentrado no primeiro ano (por exemplo, a aceitação do produto se revela na entrada e depois os fluxos são seguros), o fator cai uma vez e não volta a cair: com 0,90 nos três anos, o valor é $300 times "0,90" times "2,4869" = "671,45"$. As taxas ajustadas equivalentes seriam de 22,2% para o fluxo do ano 1, 15,95% para o do ano 2 e 13,9% para o do ano 3: nenhuma taxa única descreve esse perfil de risco, e a taxa alta que serve ao primeiro ano puniria demais os fluxos distantes.
]

A prática de somar um "adicional de risco" à taxa para projetos de risco maior é aceitável como aproximação, mas só se esse adicional reflete o risco #emph[sistemático]. Somar prêmios arbitrários de "conservadorismo" a taxas e, ao mesmo tempo, usar fluxos pessimistas, conta o mesmo risco duas vezes.

=== 6.6 Opções reais

Em 1986, McDonald e Siegel mostraram que, quando um investimento é irreversível e o futuro é incerto, esperar tem valor, e que a regra "invista se VPL > 0" é insuficiente: pode ser melhor esperar, mesmo com VPL positivo. Dixit e Pindyck (1994) e Trigeorgis (1996) sistematizaram a teoria. O #strong[valor presente líquido expandido] é
$ "VPL expandido" = "VPL tradicional" + "valor das opções embutidas". $
As opções mais comuns são: #strong[adiar] (uma call: o direito de investir mais tarde), #strong[abandonar] (uma put: o direito de vender o ativo por um valor mínimo), #strong[expandir] (uma call sobre o aumento de escala), #strong[reduzir ou suspender operações] e #strong[trocar insumos ou produtos]. A correspondência com opções financeiras (Livro de Investimentos, Capítulo 14) é: o valor presente dos fluxos do projeto faz o papel do preço do ativo; o investimento, o do preço de exercício; o prazo da oportunidade, o do vencimento; a volatilidade do valor do projeto, a da volatilidade do ativo; e os fluxos perdidos por esperar, o do dividendo.

#exemplo("opção de adiar (modelo binomial)")[
  O valor presente dos fluxos de um projeto é 900 e o investimento exigido, 1.000: o VPL é de $-100$, e a regra tradicional rejeita. Mas a empresa pode esperar um ano e decidir; nesse prazo, o valor do projeto sobe para 1.200 (fator $u = "1,3333"$) ou cai para 675 ($d = "0,75"$). A taxa livre de risco é 10%. A probabilidade neutra ao risco é $p = (1 + r_f - d)/(u - d) = ("1,10" - "0,75")/("1,3333" - "0,75") = "0,60"$. Em um ano, investe-se só no estado favorável, com retorno de $1.200 - 1.000 = 200$ (no desfavorável, não se investe: 0). O valor da opção hoje é $"0,60" times 200/"1,10" = "109,09"$. Com a opção, a oportunidade vale 109,09 (o VPL expandido): o VPL tradicional de $-100$ mais um valor de flexibilidade de 209,09, que é o ganho de poder decidir depois de conhecer o estado. Comparado ao $-100$ do investimento imediato (e ao zero de abandonar a ideia), a decisão correta é esperar.
]

O exemplo omite o custo de esperar (os fluxos que se perdem ou que a concorrência captura). Incluí-lo reduz o valor da opção, e se ele for suficientemente alto, investir imediatamente é melhor. A regra é: #emph[a opção de esperar vale mais quando a incerteza é alta, a irreversibilidade é grande, e o custo de esperar é baixo].

#exemplo("opção de abandonar")[
  Um projeto de valor 1.000 pode ser vendido ao final do ano 1 por 700 (valor residual contratado). O valor do projeto em um ano será 1.300 ($u = "1,3"$) ou 600 ($d = "0,6"$), e $r_f = "10%"$. A probabilidade neutra ao risco é $p = ("1,10" - "0,6")/("1,3" - "0,6") = "0,7143"$. Só no estado desfavorável vale a pena exercer, vendendo por 700 e evitando a perda de 100 abaixo do valor de venda: o valor da put é $(1 - "0,7143") times 100/"1,10" = "25,97"$. O projeto com a opção vale $1.000 + "25,97"$: o piso de 700 protege o investidor de cenários ruins.
]

#exemplo("opção de expandir")[
  A empresa pode, ao final do ano 1, expandir em 50% a escala do projeto de valor 1.000 mediante investimento adicional de 600. O valor do projeto cai a 700 ou sobe a 1.300 ($r_f = "10%"$, $p = ("1,10" - "0,7")/("1,3" - "0,7") = "0,6667"$). A expansão acrescenta $"0,5" times V - 600$ se positivo: $"0,5" times 1.300 - 600 = 50$ no estado favorável e nada no desfavorável. A opção vale $"0,6667" times 50/"1,10" = "30,30"$.
]

Quando o horizonte é longo e a volatilidade pode ser estimada, o modelo de Black-Scholes-Merton (Livro de Investimentos, Capítulo 14) é uma aproximação. Com valor presente dos fluxos $V = 900$, investimento $I = 1.000$, prazo de dois anos, volatilidade de 30% ao ano e taxa contínua de 9,53% ao ano (equivalente a 10% efetivos), a opção de investir vale 184,67; se esperar custa 5% ao ano do valor do projeto (dividendo implícito), a opção cai para 131,86. Mesmo assim, é bem maior que o VPL imediato de $-100$. O modelo supõe que a decisão só possa ser tomada no fim dos dois anos (opção europeia). Quando esperar tem custo e a empresa pode investir a qualquer momento antes disso, a oportunidade vale pelo menos tanto, e o cálculo pede um modelo de opção americana, como o binomial com vários períodos.

#atencao[
  A teoria de opções reais é poderosa e frequentemente mal usada. Os cuidados principais: (i) a opção precisa ser #emph[real e exercível], com direitos assegurados (concessões, patentes, terrenos, contratos), não uma esperança vaga de "flexibilidade"; (ii) o valor da opção depende da volatilidade, que dificilmente se observa para projetos reais; (iii) muitas opções "embutidas" são exercidas por terceiros (concorrentes) e perdem valor; (iv) somar opções sem exame de interações superestima o valor; (v) o método não substitui boas premissas de fluxo de caixa. Use-o para decidir #emph[quando] investir e para valorizar a flexibilidade, não para justificar VPLs negativos.
]

=== 6.7 Boas práticas

Para decidir sob incerteza, combinam-se as ferramentas: a análise de sensibilidade (identifica as premissas dominantes), os cenários e a simulação (medem a dispersão), as árvores de decisão e as opções reais (valorizam a flexibilidade) e um custo de capital que reflita o risco sistemático (Capítulo 7). A exposição a erros é reduzida por: escalonar o investimento, quando possível, para criar opções de espera e abandono; contratar insumos e vendas a prazo, para estreitar a incerteza; e acompanhar o realizado, de modo a abandonar cedo o projeto que fracassa.

#resumo[
  A avaliação de projetos incertos deve responder a quanto o VPL depende das premissas e quanto vale a possibilidade de reagir. A sensibilidade identifica as premissas dominantes (no exemplo, a receita), os cenários e a simulação medem a dispersão, e o ponto de equilíbrio do VPL mostra a margem de segurança. As árvores de decisão resolvem investimentos em etapas de trás para frente, e informação só tem valor se puder mudar a decisão. A taxa ajustada ao risco equivale ao equivalente-certeza quando o risco cresce à taxa constante no tempo. As opções reais (adiar, abandonar, expandir) acrescentam valor ao VPL tradicional e explicam por que, em condições de incerteza e irreversibilidade, esperar pode ser melhor que investir com VPL positivo; seu uso exige direitos exercíveis e estimativas honestas de volatilidade.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Somar prêmios arbitrários de conservadorismo à taxa e usar fluxos pessimistas ao mesmo tempo: o risco é contado duas vezes.
  - Supor que qualquer flexibilidade é uma opção real: ela precisa ser exercível e ter direitos assegurados.
  - Fazer a sensibilidade variando uma premissa por vez quando as variáveis se movem juntas.
]

#exercicios[
  + Um projeto exige investimento de 800 e gera fluxo de 280 por ano durante quatro anos, com custo de capital de 12%. Calcule o VPL, o fluxo anual de equilíbrio (VPL nulo) e a margem de segurança percentual sobre os 280.
  + Cenários de VPL: pessimista (25%), $-200$; base (50%), 100; otimista (25%), 400. Calcule o VPL esperado, o desvio-padrão e a probabilidade de VPL negativo.
  + Um teste custa 30 e revela se o mercado é favorável (probabilidade de 40%), caso em que o projeto, de custo 600, tem valor presente de 1.100; se desfavorável, o valor presente é de 200. Calcule o VPL esperado sem o teste e com o teste, e o valor da informação.
  + Fluxos esperados de 500 nos anos 1 e 2; taxa ajustada ao risco de 15% e taxa livre de risco de 9%. Calcule os fatores de certeza, os equivalentes-certeza e o valor presente pelas duas vias.
  + Explique por que descontar a uma taxa ajustada constante supõe que o risco cresce com o tempo, e dê um exemplo de projeto em que a hipótese é inadequada.
  + Valor presente dos fluxos de 800, investimento de 900, taxa livre de risco de 8%. Em um ano, o valor sobe 40% ou cai 20%. Calcule a probabilidade neutra ao risco e o valor da opção de adiar. Decida entre investir já e esperar.
  + Projeto de valor 500 com possibilidade de venda por 400 em um ano; o valor pode subir 50% ou cair 40%; taxa livre de risco de 10%. Calcule o valor da opção de abandono.
  + Valor presente dos fluxos de 1.000, investimento de 1.100, prazo de dois anos, volatilidade de 35%, taxa livre de risco contínua de 9%, sem dividendos. Calcule o valor da opção de investir pelo modelo de Black-Scholes e compare com o VPL imediato.
  + Por que a simulação de Monte Carlo pode dar falsa precisão? Cite duas fontes do problema e como mitigá-las.
  + Cite três condições para que o valor de uma opção real seja confiável e dois casos em que o argumento de opções reais é usado indevidamente.
]
