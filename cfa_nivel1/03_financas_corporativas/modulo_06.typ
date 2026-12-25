#import "../estilo.typ": *
== Módulo 6 --- Estrutura de capital

#objetivos[
  - Calcular o custo médio ponderado de capital com pesos de mercado e pesos-alvo e interpretar o resultado.
  - Explicar os fatores internos e externos que elevam ou reduzem a capacidade de endividamento.
  - Aplicar as proposições de Modigliani e Miller, sem e com imposto corporativo, para obter valor da empresa e custo do capital próprio.
  - Mostrar como custos de dificuldade financeira, conflitos de agência e informação assimétrica modificam essas conclusões.
  - Diferenciar estrutura ótima, estrutura-alvo e estrutura observada.
]

=== 6.1 O custo médio ponderado de capital

A *estrutura de capital* (#emph[capital structure]) é a combinação de dívida e capital próprio que financia a empresa. Cada fonte tem um custo, que é o retorno exigido por quem fornece o dinheiro. O *custo médio ponderado de capital* (#emph[weighted-average cost of capital], WACC) reúne esses custos:

$ "WACC" = w_d times r_d times (1 - t) + w_p times r_p + w_e times r_e $

em que $w_d$, $w_p$ e $w_e$ são as proporções de dívida, ações preferenciais e capital próprio ordinário; $r_d$, $r_p$ e $r_e$, os retornos exigidos; e $t$, a alíquota marginal de imposto da empresa.

Cada componente merece atenção:

- *Custo da dívida* ($r_d$): o rendimento que os credores exigem #emph[hoje], estimado pelo rendimento até o vencimento dos títulos da empresa ou de títulos comparáveis. O cupom de uma dívida antiga não serve. O fator $(1 - t)$ reflete a dedução dos juros, e só vale se houver lucro tributável suficiente.
- *Custo das preferenciais* ($r_p$): o dividendo fixo dividido pelo preço. Não há ajuste fiscal, porque o dividendo não é dedutível.
- *Custo do capital próprio* ($r_e$): não é observado diretamente. A forma mais comum de estimá-lo é o CAPM: $r_e = r_f + beta times ("prêmio de risco de mercado")$. Mesmo quando a empresa não paga dividendos, esse custo existe: é o retorno que o acionista obteria em outro investimento de igual risco.
- *Pesos*: proporções a valor de *mercado*, porque é a esse valor que os investidores comprariam os direitos hoje. O ideal são os pesos da *estrutura-alvo* (#emph[target capital structure]), que a empresa pretende manter.

#exemplo("WACC com três fontes")[
  A Umbu Logística tem como alvo 40% de dívida, 10% de preferenciais e 50% de capital próprio. Seus títulos rendem 8% até o vencimento, e o imposto é de 25%. As preferenciais pagam \$~7 por ano e custam \$~100. A taxa livre de risco é de 4%, o beta é 1,2 e o prêmio de risco de mercado, 5%.

  Dívida: $"8%" times (1 - "0,25") = "6,0%"$. Preferenciais: $7\/100 = "7,0%"$. Capital próprio: $"4%" + "1,2" times "5%" = "10,0%"$.
  $ "WACC" = "0,40" times "6,0%" + "0,10" times "7,0%" + "0,50" times "10,0%" = "2,4%" + "0,7%" + "5,0%" = "8,1%" $
  Um projeto com risco igual ao da empresa precisa render mais de 8,1% para criar valor. O WACC é o custo de oportunidade do conjunto dos investidores, e não a taxa de juros que a empresa paga.
]

#atencao[
  Se o enunciado fornecer a relação *dívida sobre capital próprio* (#emph[debt-to-equity], D/E), converta-a em peso: $w_d = ("D/E")\/(1 + "D/E")$. Com D/E de 0,60, a dívida representa 37,5% do capital, e não 60%. A troca é uma das alternativas erradas mais frequentes.
]

O WACC serve a projetos com o risco médio da empresa. Usá-lo em um projeto mais arriscado leva a aceitar investimentos ruins, e em um projeto mais seguro, a recusar bons. Convém ainda lembrar que financiar um projeto específico com dívida não autoriza descontá-lo pelo custo da dívida: ela só foi possível porque existe capital próprio absorvendo o risco.

=== 6.2 O que determina a estrutura e o custo de capital

==== Fatores internos

- *Modelo de negócio e estabilidade da receita*: receita recorrente e pouco cíclica suporta mais dívida. Custos fixos operacionais altos aumentam a variabilidade do lucro e recomendam menos.
- *Natureza dos ativos*: imóveis, máquinas de uso geral e estoques padronizados servem de garantia. Marca, pesquisa e pessoal, não. Quanto mais tangíveis e revendáveis os ativos, maior a capacidade de endividamento.
- *Endividamento já existente*: cada dívida nova encarece a seguinte.
- *Alíquota de imposto e lucro*: a dedução vale mais para empresas com imposto alto e lucro regular.
- *Porte e transparência*: empresas grandes e conhecidas acessam o mercado de títulos com custo menor.

==== Fatores externos

- *Mercado*: o custo das fontes acompanha a taxa livre de risco e os prêmios de crédito e de ações. Na recessão, os #emph[spreads] aumentam, principalmente para emissores fracos.
- *Setor*: concorrência, ciclo e exigências regulatórias. Bancos, por exemplo, têm capital mínimo definido por reguladores, e concessionárias têm receita regulada que comporta dívida elevada.
- *País*: sistema jurídico, tributação, profundidade do mercado de capitais e risco cambial.

==== O ciclo de vida

#table(
  columns: (1.05fr, 1.2fr, 1.2fr, 1.3fr),
  table.header([], [Início], [Crescimento], [Maturidade]),
  [Fluxo de caixa], [Negativo], [Aumentando, ainda absorvido pelo investimento], [Positivo e previsível],
  [Risco do negócio], [Alto], [Médio], [Baixo],
  [Ativos para garantia], [Poucos], [Alguns recebíveis e estoques], [Muitos],
  [Fonte predominante], [Capital próprio, às vezes títulos conversíveis], [Capital próprio e dívida garantida], [Dívida de mercado, lucros retidos],
  [Dívida típica], [Perto de zero], [Moderada], [Mais alta, com distribuição de caixa],
)

A sequência é uma tendência, não uma lei. Há negócios que exigem ativos caros e revendáveis desde o início e que por isso usam dívida cedo, e há empresas maduras que preferem manter caixa.

=== 6.3 Modigliani e Miller sem impostos

Será que a mistura altera o valor da empresa? Modigliani e Miller (1958) responderam que, sob certas condições, não. A utilidade do teorema está em isolar o que #emph[poderia] fazer diferença.

As hipóteses são: não há impostos, custos de transação nem custos de insolvência; investidores e empresas tomam emprestado à mesma taxa; todos têm a mesma informação e as mesmas expectativas; as decisões de investimento e os fluxos operacionais não dependem do financiamento; e os gestores agem no interesse dos acionistas.

#proposicao("MM I, sem impostos")[
  O valor da empresa alavancada é igual ao da empresa sem dívida: $V_L = V_U$. O valor é determinado pelos fluxos de caixa operacionais e pelo seu risco, e não pela forma de reparti-los.
]

O argumento é de arbitragem. Se a empresa alavancada valesse mais, o investidor poderia reproduzir a sua posição por conta própria: compraria ações da empresa sem dívida e tomaria dinheiro emprestado, o que se chama *alavancagem caseira* (#emph[homemade leverage]). Ninguém paga prêmio por algo que pode fazer sozinho sem custo.

#proposicao("MM II, sem impostos")[
  O custo do capital próprio cresce linearmente com a alavancagem:
  $ r_e = r_0 + (r_0 - r_d) times D / E $
  em que $r_0$ é o custo de capital da empresa sem dívida. O aumento de $r_e$ compensa exatamente o uso da fonte mais barata, e o WACC permanece igual a $r_0$.
]

#exemplo("trocar ações por dívida em um mundo sem impostos")[
  A Angico tem lucro operacional esperado de \$~100 milhões por ano, em perpetuidade, e custo de capital sem dívida de 10%. Seu valor é $100\/"0,10" = "1.000"$ milhões. Ela emite \$~400 milhões de dívida a 6% e recompra ações. O valor total não muda, e o capital próprio passa a \$~600 milhões.

  $ r_e = "10%" + ("10%" - "6%") times 400 / 600 = "12,67%" $
  Conferindo: o acionista recebe $100 - "0,06" times 400 = 76$ milhões, e $76\/600 = "12,67%"$. O WACC é $"0,4" times "6%" + "0,6" times "12,67%" = "10,0%"$, igual ao anterior.

  *De onde vem o retorno maior?* Do risco maior, como mostra a tabela.
  #table(
    columns: (1.9fr, 1fr, 1fr, 1fr, 1fr),
    table.header([EBIT do ano (\$ milhões)], [40], [60], [100], [140]),
    [Retorno do acionista sem dívida], [4,0%], [6,0%], [10,0%], [14,0%],
    [Retorno do acionista com dívida], [2,7%], [6,0%], [12,7%], [19,3%],
  )
  Quando a operação rende mais do que os 6% da dívida, a alavancagem aumenta o retorno; quando rende menos, diminui. No ponto em que rende 6%, é indiferente.

  *A versão caseira.* Um investidor com \$~600 mil próprios e \$~400 mil emprestados a 6% compra \$~1 milhão em ações da empresa sem dívida. Recebe 100 e paga 24 de juros: 76 mil sobre 600 mil, os mesmos 12,67%.
]

=== 6.4 Modigliani e Miller com imposto corporativo

Quando os juros são dedutíveis, a dívida reduz o imposto pago e, com isso, aumenta o total que sobra para os investidores. Essa economia é o *benefício fiscal da dívida* (#emph[interest tax shield]). Para uma dívida permanente $D$, o benefício anual é $t times r_d times D$, e seu valor presente, descontado a $r_d$, é $t D$.

#proposicao("MM I e II, com impostos")[
  $ V_L = V_U + t D wide r_e = r_0 + (r_0 - r_d) times (1 - t) times D / E $
  O valor cresce com a dívida, o custo do capital próprio aumenta mais devagar do que no caso sem impostos, e o WACC cai continuamente à medida que a dívida aumenta.
]

#exemplo("a mesma empresa com imposto de 25%")[
  EBIT de \$~100 milhões, $r_0$ de 10%, imposto de 25% e dívida permanente de \$~300 milhões a 6%.

  *Sem dívida:* $V_U = (100 times "0,75")\/"0,10" = 750$. *Com dívida:* $V_L = 750 + "0,25" times 300 = 825$. Capital próprio: $825 - 300 = 525$.
  $ r_e = "10%" + ("10%" - "6%") times "0,75" times 300 / 525 = "11,71%" $
  Conferência pelo fluxo do acionista: $(100 - 18) times "0,75" = "61,5"$, e $"61,5"\/525 = "11,71%"$.
  $ "WACC" = 525 / 825 times "11,71%" + 300 / 825 times "6%" times "0,75" = "9,09%" $
  E $75\/"0,0909" = 825$, de volta ao valor da empresa. Os \$~75 milhões adicionais são o valor presente do imposto que deixou de ser pago: $"0,25" times "0,06" times 300 = "4,5"$ por ano, dividido por 6%.
]

#table(
  columns: (1.3fr, 1.4fr, 1.6fr),
  table.header([Quando a dívida aumenta], [MM sem impostos], [MM com impostos]),
  [Valor da empresa], [Constante], [Aumenta em $t D$],
  [Custo do capital próprio], [Aumenta: $(r_0 - r_d) D\/E$], [Aumenta menos: fator $(1 - t)$],
  [WACC], [Constante, igual a $r_0$], [Diminui],
  [Estrutura ótima], [Nenhuma em particular], [Dívida máxima, no limite 100%],
)

#fig("03_financas_corporativas/figuras/m06_mm", [Custo de capital em função da alavancagem, com os dados dos exemplos. O eixo horizontal é a proporção de dívida a valor de mercado.])

Levado ao extremo, o segundo caso recomenda financiar a empresa só com dívida. Como isso não se observa, faltam custos no modelo.

=== 6.5 Custos de dificuldade financeira e a teoria do trade-off

À medida que a dívida cresce, aumenta a probabilidade de a empresa não conseguir pagá-la. Os *custos de dificuldade financeira* (#emph[costs of financial distress]) são de dois tipos. Os *diretos* são honorários de advogados e consultores e despesas judiciais. Os *indiretos* costumam ser maiores: clientes que desistem por receio de ficar sem assistência, fornecedores que exigem pagamento à vista, empregados que saem, projetos bons recusados, ativos vendidos às pressas. O custo esperado depende da probabilidade e da perda em caso de insolvência. Esta última é menor quando os ativos têm mercado de revenda, como aviões, e maior quando o valor está em pessoas e reputação.

#proposicao("trade-off estático")[
  $ V_L = V_U + t D - "PV"("custos de dificuldade financeira") $
  Segundo a *teoria do trade-off* (#emph[static trade-off theory]), a dívida deve aumentar até que o benefício fiscal de mais uma unidade se iguale ao acréscimo no custo esperado de dificuldade financeira. Nesse ponto, o valor da empresa é máximo, e o WACC, mínimo.
]

#exemplo("localizando o ponto ótimo")[
  A empresa do exemplo anterior, com $V_U = 750$ e imposto de 25%, estima o valor presente dos custos de dificuldade para vários níveis de dívida (em \$ milhões).

  #table(
    columns: (1.8fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    table.header([Dívida], [0], [100], [200], [300], [400], [500]),
    [Benefício fiscal ($t D$)], [0], [25], [50], [75], [100], [125],
    [Custo de dificuldade], [0], [2], [8], [20], [50], [100],
    [*Valor da empresa*], [750], [773], [792], [*805*], [800], [775],
  )
  De 200 para 300, o benefício aumenta 25 e o custo, 12: compensa. De 300 para 400, o benefício aumenta 25 e o custo, 30: não compensa. O melhor nível entre os testados é 300. Observe que 400 e 500 ainda superam a empresa sem dívida; a questão é o ponto máximo, e não a comparação com zero.
]

#fig("03_financas_corporativas/figuras/m06_tradeoff", [Valor da empresa conforme a dívida. A distância entre as linhas é o valor presente dos custos de dificuldade financeira.])

O mesmo raciocínio pode ser feito pelo custo de capital. No quadro abaixo, com imposto de 25%, o WACC mínimo ocorre com 40% de dívida.

#table(
  columns: (1.7fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  table.header([Dívida sobre valor total], [0%], [20%], [40%], [50%], [60%]),
  [Custo da dívida antes do imposto], [--], [5,5%], [6,0%], [7,0%], [8,8%],
  [Custo do capital próprio], [10,0%], [10,9%], [12,4%], [13,9%], [16,5%],
  [WACC], [10,00%], [9,55%], [*9,24%*], [9,58%], [10,56%],
)

O custo da dívida e o do capital próprio aumentam em toda a tabela, e mesmo assim o WACC cai no começo, porque se substitui a fonte cara pela barata. Depois de 40%, o encarecimento das duas fontes domina.

=== 6.6 Agência, informação e hierarquia

==== Custos de agência do capital próprio e da dívida

A dívida também disciplina. Empresas maduras com muito caixa e poucos projetos tendem a desperdiçá-lo, e a obrigação de pagar juros reduz o *fluxo de caixa livre* à disposição dos gestores, ideia associada a Jensen (1986). Assim, mais dívida diminui os custos de agência entre gestores e acionistas. Em excesso, porém, aumenta os custos de agência entre acionistas e credores, vistos nos Módulos 2 e 3.

==== Informação assimétrica e pecking order

Gestores sabem mais sobre a empresa do que investidores. Quando ela emite ações, o mercado desconfia de que estejam caras e reduz o preço. Emitir dívida sugere confiança na capacidade de pagar. As escolhas de financiamento funcionam, portanto, como *sinais* (#emph[signaling]).

#definicao("teoria da hierarquia")[
  Segundo a *pecking order theory* (Myers, 1984; Myers e Majluf, 1984), as empresas preferem as fontes que revelam menos e sofrem menor desconto por falta de informação: primeiro os *recursos internos*, depois a *dívida* e, por último, a *emissão de ações*. A alavancagem observada resulta da história de lucros e investimentos, e não de uma meta.
]

A teoria explica por que empresas muito lucrativas têm, com frequência, pouca dívida, fato que o trade-off tem dificuldade em explicar: pela lógica fiscal, elas deveriam ser as mais endividadas.

#table(
  columns: (1.15fr, 1.65fr, 1.5fr),
  table.header([Teoria], [O que determina a dívida], [Há estrutura ótima?]),
  [MM sem impostos], [Nada\; a estrutura é irrelevante], [Não],
  [MM com impostos], [Benefício fiscal], [Sim, no extremo de dívida máxima],
  [Trade-off estático], [Benefício fiscal contra custo de dificuldade], [Sim, em ponto intermediário],
  [Hierarquia], [Diferença entre investimento e recursos internos], [Não há meta],
  [Agência], [Disciplina do caixa contra conflito com credores], [Sim, em ponto intermediário],
)

=== 6.7 Estrutura ótima, estrutura-alvo e o que se observa

A *estrutura ótima* (#emph[optimal capital structure]) é a que maximiza o valor da empresa, o que, sob as hipóteses usuais, equivale a minimizar o WACC. Não confunda com maximizar o lucro por ação: a dívida pode elevar o lucro por ação e reduzir o preço, se o risco aumentar mais do que o retorno.

Como o ponto exato não é observável, a empresa define uma *estrutura-alvo*, frequentemente expressa em faixas de dívida sobre EBITDA, dívida sobre capital ou nota de crédito mínima. Metas em valor contábil são comuns, porque credores e agências acompanham índices contábeis e porque o valor de mercado oscila sem que a administração tenha feito nada. O analista, por seu lado, prefere valores de mercado para calcular o WACC.

A estrutura efetiva afasta-se da meta por vários motivos: queda ou alta da ação; oportunidade de emitir quando o mercado está favorável, o #emph[market timing]\; custo de emissão, que leva a fazer captações grandes e raras; e projetos que surgem antes do previsto. Sem conhecer a meta, o analista pode estimá-la pela estrutura atual, pela tendência e pelas declarações da empresa, ou pela média de empresas comparáveis.

#exemplo("peso contábil ou de mercado?")[
  A Cedro tem dívida de \$~300 milhões, a valor de mercado próximo do contábil, patrimônio contábil de \$~250 milhões e 10 milhões de ações a \$~60. Pelo balanço, a dívida seria $300\/550 = "54,5%"$ do capital. Pelo mercado, é $300\/(300 + 600) = "33,3%"$. Se a dívida custa 6%, o imposto é de 20% e o capital próprio custa 10,5%, o WACC com pesos de mercado é $"0,333" times "4,8%" + "0,667" times "10,5%" = "8,6%"$. Com pesos contábeis, seria 7,4%, e projetos com retorno de 8% pareceriam bons sem ser.
]

Os grupos de interesse avaliam a estrutura de modos distintos. Acionistas aceitam a alavancagem que aumenta o valor por ação. Credores preferem menos. Gestores com patrimônio concentrado na empresa podem preferir folga excessiva. Clientes e fornecedores de longo prazo valorizam a estabilidade. A decisão final é, também, um tema de governança.

#prova[
  Decore o contraste das duas versões de MM e o efeito em $V$, $r_e$ e WACC. Verifique qual dado foi fornecido, D/E ou D/V, pois a proposição II usa D/E e o WACC usa pesos sobre o total. Note que, no mundo com impostos de MM, a estrutura ótima é a dívida máxima; o ponto intermediário só aparece quando se acrescentam os custos de dificuldade financeira. E a ordem da hierarquia: interno, dívida, ações.
]

#mercado[
  No Brasil, além dos juros, a companhia pode pagar juros sobre o capital próprio, dedutíveis dentro de limites legais, o que reduz a vantagem tributária relativa da dívida. As alíquotas nominais sobre o lucro das empresas em geral somam cerca de 34%. Como a taxa livre de risco local costuma ser elevada, o uso de dívida é mais cauteloso, e o crédito de bancos de desenvolvimento tem peso em projetos longos. Nada disso é cobrado na prova.
]

#resumo[
  - $"WACC" = w_d r_d (1 - t) + w_p r_p + w_e r_e$, com pesos de mercado, de preferência os da estrutura-alvo.
  - Só a dívida recebe ajuste fiscal; o custo da dívida é o rendimento atual, não o cupom.
  - Suportam mais dívida as empresas maduras, com receita estável, ativos tangíveis e lucro tributável.
  - MM sem impostos: $V_L = V_U$, WACC constante, $r_e$ linear em D/E.
  - MM com impostos: $V_L = V_U + t D$, WACC decrescente.
  - Trade-off: o ótimo iguala o benefício fiscal marginal ao custo marginal de dificuldade financeira.
  - Hierarquia: recursos internos, depois dívida, por fim ações, em razão da informação assimétrica.
  - A dívida disciplina gestores com excesso de caixa, mas em nível alto agrava o conflito com credores.
  - A estrutura-alvo é uma aproximação da ótima, e a observada flutua em torno dela.
]

#questoes((
  (q: [Uma empresa mantém como alvo uma relação D/E de 0,60. O rendimento de seus títulos é de 7%, o custo do capital próprio é de 12% e o imposto é de 30%. O WACC é mais próximo de:],
   a: [7,7%.], b: [9,3%.], c: [10,1%.],
   r: "B", e: [$w_d$ = 0,60/1,60 = 37,5%. WACC = 0,375 × 4,9% + 0,625 × 12% = 9,3%. A usa 60% como peso da dívida. C esquece o benefício fiscal (0,375 × 7% + 7,5%).]),
  (q: [Sem impostos, uma empresa tem custo de capital sem dívida de 9%, custo da dívida de 5% e D/E de 0,50. Pela proposição II de MM, o custo do capital próprio é mais próximo de:],
   a: [7,0%.], b: [9,0%.], c: [11,0%.],
   r: "C", e: [9% + (9% − 5%) × 0,50 = 11,0%. A subtrai o prêmio em vez de somá-lo. B ignora o efeito da alavancagem sobre o risco do acionista.]),
  (q: [Uma empresa sem dívida tem EBIT perpétuo de \$~40 milhões, imposto de 25% e custo de capital de 12%. Se emitir \$~80 milhões de dívida permanente para recomprar ações, seu valor, segundo MM com impostos, será mais próximo de:],
   a: [\$~250 milhões.], b: [\$~270 milhões.], c: [\$~330 milhões.],
   r: "B", e: [$V_U$ = 40 × 0,75/0,12 = 250\; $V_L$ = 250 + 0,25 × 80 = 270. A é o valor sem dívida. C soma a dívida inteira, embora só o benefício fiscal acrescente valor.]),
  (q: [Segundo a teoria da hierarquia, uma empresa que precisa financiar um projeto recorrerá em primeiro lugar a:],
   a: [lucros retidos.], b: [emissão de títulos de dívida.], c: [emissão de ações ordinárias.],
   r: "A", e: [Recursos internos não exigem convencer investidores menos informados. A dívida (B) é a segunda opção, e as ações (C), a última, porque sofrem o maior desconto por informação assimétrica.]),
  (q: [Na teoria do trade-off estático, a dívida deve aumentar até que:],
   a: [o benefício fiscal adicional se iguale ao aumento do custo esperado de dificuldade financeira.],
   b: [o custo da dívida depois do imposto se iguale ao custo do capital próprio.],
   c: [o benefício fiscal total seja o maior possível.],
   r: "A", e: [O valor é máximo quando ganho e custo marginais se igualam. B não é condição de ótimo, pois a dívida permanece mais barata do que o capital próprio. C é a conclusão de MM com impostos, sem custos de insolvência.]),
  (q: [Uma empresa tem dívida com valor de mercado de \$~240 milhões, patrimônio contábil de \$~200 milhões e 20 milhões de ações cotadas a \$~28. O custo da dívida é de 7%, o imposto, de 30%, e o custo do capital próprio, de 11%. O WACC é mais próximo de:],
   a: [7,7%.], b: [9,2%.], c: [9,8%.],
   r: "B", e: [Capital próprio a mercado: 560. Pesos: 30% e 70%. WACC = 0,30 × 4,9% + 0,70 × 11% = 9,2%. A usa o patrimônio contábil (pesos de 54,5% e 45,5%). C esquece o benefício fiscal.]),
  (q: [Em um mundo sem impostos nem outras imperfeições, uma empresa emite dívida para recomprar ações. O resultado mais provável é:],
   a: [queda do WACC, porque a dívida custa menos do que o capital próprio.],
   b: [aumento do valor da empresa, porque o lucro por ação cresce.],
   c: [WACC inalterado, porque o custo do capital próprio aumenta.],
   r: "C", e: [O encarecimento do capital próprio anula o ganho da fonte mais barata. A esquece esse encarecimento. B confunde lucro por ação maior, que vem com mais risco, com criação de valor.]),
  (q: [Qual empresa tem, com maior probabilidade, a menor proporção de dívida em sua estrutura de capital?],
   a: [Uma desenvolvedora de medicamentos em fase de pesquisa, sem receita.],
   b: [Uma distribuidora de energia com tarifa regulada.],
   c: [Uma administradora de galpões com contratos longos de aluguel.],
   r: "A", e: [Fluxo de caixa negativo, risco alto e ativos intangíveis limitam a dívida. B e C têm receita previsível e ativos tangíveis, que sustentam endividamento maior.]),
  (q: [A estrutura de capital observada de uma empresa, medida a valor de mercado, pode afastar-se da estrutura-alvo mais provavelmente porque:],
   a: [o WACC é mínimo em qualquer estrutura.],
   b: [a estrutura-alvo é definida pela legislação.],
   c: [o preço da ação varia e novas emissões têm custo fixo relevante.],
   r: "C", e: [Oscilações de preço mudam os pesos, e o custo de emissão impede ajustes contínuos. A só vale em MM sem impostos e tornaria a meta desnecessária. B não corresponde à prática: a meta é escolha da administração, ainda que reguladores imponham limites a alguns setores.]),
))
