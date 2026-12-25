#import "../estilo.typ": *
== Módulo 4 --- Fontes de retorno das ações

#objetivos[
- Descrever dividendos, recompras, desdobramentos e grupamentos e reconhecer quais transferem dinheiro ao acionista.
- Calcular o efeito de uma recompra sobre o lucro por ação e sobre o valor patrimonial por ação.
- Ordenar as datas do processo de dividendo e determinar quem recebe.
- Calcular retorno de preço, rendimento de dividendo e retorno total, em um ou vários períodos.
- Ajustar retornos por desdobramentos e por variação cambial.
]

=== 4.1 De onde vem o ganho do acionista

O acionista recebe dinheiro por duas vias. A primeira é a *distribuição*, feita pela empresa em forma de dividendo ou de recompra de ações. A segunda é a *variação de preço*, realizada quando ele vende a ação a outro investidor. As duas estão ligadas: o dinheiro que sai da empresa como dividendo não está mais lá para sustentar o preço, e o lucro que fica retido só cria valor se for investido a retorno maior que o exigido.

Por isso, distribuir muito não é sinal inequívoco de saúde. Uma empresa madura, com poucos projetos rentáveis, devolve caixa; uma empresa em expansão retém. O que importa é a comparação entre o retorno dos projetos internos e o custo do capital próprio.

=== 4.2 Dividendos

O dividendo é declarado pelo conselho e só vira obrigação da empresa depois da declaração. As formas mais comuns são:

#table(columns: (1.1fr, 2.5fr),
  table.header([Tipo], [Descrição e sinal ao mercado]),
  [Regular em dinheiro (#emph[regular cash dividend])], [Pago em intervalos conhecidos. A administração evita cortá-lo, e o aumento costuma ser lido como confiança em lucros duradouros],
  [Extra ou especial (#emph[special dividend])], [Pagamento único, após venda de ativo ou ano excepcional. Não cria expectativa de repetição],
  [Em ações (#emph[stock dividend])], [Entrega de novas ações aos sócios na proporção da participação. Não há saída de caixa],
  [De liquidação (#emph[liquidating dividend])], [Devolução de capital, quando a empresa encerra atividades ou distribui mais do que lucros acumulados])

Três índices resumem a política. O *dividendo por ação* (#emph[dividend per share], DPS) é o total distribuído dividido pelas ações em circulação. O *índice de distribuição* (#emph[payout ratio]) é a parcela do lucro paga em dividendos, $"DPS"\/"EPS"$. O *rendimento de dividendo* (#emph[dividend yield]) divide o dividendo pelo preço. Um rendimento muito alto merece desconfiança: pode vir de preço deprimido porque o mercado espera corte.

Muitas empresas oferecem um *plano de reinvestimento* (#emph[dividend reinvestment plan], DRIP), que usa o dividendo para comprar novas ações do participante sem corretagem, às vezes com desconto.

=== 4.3 Recompra de ações

Na *recompra* (#emph[share repurchase] ou #emph[buyback]) a empresa usa caixa para comprar as próprias ações. Quem vende recebe dinheiro; quem fica passa a ter fração maior da empresa. Há quatro métodos: compras no *mercado aberto* (#emph[open market]), flexíveis e graduais; *oferta a preço fixo* (#emph[fixed-price tender offer]), rápida e com prêmio; *leilão holandês* (#emph[Dutch auction tender offer]), em que os acionistas indicam os preços aos quais aceitam vender; e *negociação direta* com um grande acionista.

As empresas preferem recomprar a pagar dividendo por alguns motivos: a recompra não cria compromisso de repetição, pode ser ajustada ao caixa, compensa a emissão de ações para empregados, pode ter vantagem tributária em certos países e sinaliza que a administração considera a ação barata. O sinal deve ser lido com cuidado, pois muitas recompras ocorrem com preço alto, quando sobra caixa.

==== Efeito no lucro por ação

A recompra reduz o denominador do *lucro por ação* (#emph[earnings per share], EPS), mas também reduz o numerador, porque o caixa usado rendia juros ou porque a empresa tomou dívida. O resultado depende da comparação entre dois percentuais: o *rendimento do lucro* (#emph[earnings yield]), $"EPS"\/P$, e o custo após impostos do dinheiro usado.

#proposicao("quando a recompra aumenta o EPS")[
O EPS sobe se o rendimento do lucro, calculado ao preço de recompra, for maior que o custo após impostos dos recursos (juros da dívida nova ou rendimento perdido do caixa). Cai se for menor e não muda se forem iguais.
]

#exemplo("recompra com quatro custos de financiamento")[
A Vale do Sol lucra \$~60 milhões, tem 30 milhões de ações e preço de \$~40. O EPS é \$~2,00 e o rendimento do lucro, $2\/40 = "5%"$. Ela recompra \$~90 milhões, ou $90\/40 = "2,25"$ milhões de ações, e ficam 27,75 milhões.

#table(columns: (1.7fr, 1fr, 1fr, 1fr),
  table.header([Fonte do dinheiro], [Custo anual], [Lucro novo], [EPS novo]),
  [Caixa que rendia 2% após impostos], [\$~1,8 mi], [\$~58,2 mi], [\$~2,10],
  [Dívida a 4% após impostos], [\$~3,6 mi], [\$~56,4 mi], [\$~2,03],
  [Dívida a 5% após impostos], [\$~4,5 mi], [\$~55,5 mi], [\$~2,00],
  [Dívida a 6% após impostos], [\$~5,4 mi], [\$~54,6 mi], [\$~1,97])

O ponto de equilíbrio está em 5%, igual ao rendimento do lucro.
]

EPS maior não significa mais valor. A recompra financiada por dívida aumenta a alavancagem e o risco, o que eleva o retorno exigido e pode reduzir o múltiplo que o mercado paga pelo lucro.

==== Efeito no valor patrimonial por ação

O *valor patrimonial por ação* (#emph[book value per share], BVPS) é o patrimônio dos ordinaristas dividido pelas ações em circulação. A recompra reduz o patrimônio pelo valor pago. Se a empresa paga mais que o BVPS, cada ação que sai leva mais patrimônio do que lhe cabia, e o BVPS das restantes *cai*. Se paga menos, *sobe*.

#exemplo("preço acima e abaixo do patrimonial")[
A Vale do Sol tem patrimônio de \$~450 milhões, logo BVPS de $450\/30$ = \$~15,00, e gasta \$~90 milhões.

- Recompra a \$~40: restam $(450 - 90)\/"27,75"$ = \$~12,97 por ação. O BVPS caiu.
- Se o preço fosse \$~12, seriam compradas $90\/12 = "7,5"$ milhões de ações, e o BVPS iria a $360\/"22,5"$ = \$~16,00. O BVPS subiu.
]

==== Recompra e dividendo são equivalentes?

Em mercado sem impostos, sem custos e com preço igual ao valor, sim. A Vale do Sol vale \$~1.200 milhões, incluídos os \$~90 milhões de caixa. Se paga dividendo de \$~3,00 por ação, o preço cai para \$~37 e o acionista fica com $37 + 3$ = \$~40. Se recompra a \$~40, a empresa passa a valer \$~1.110 milhões para 27,75 milhões de ações, ou \$~40 por ação. A riqueza é a mesma.

A equivalência deixa de valer quando o preço de recompra difere do valor. Comprar acima do valor transfere riqueza dos que ficam para os que vendem; comprar abaixo faz o contrário. Também há transferência em operações diretas com prêmio a um único acionista.

=== 4.4 Desdobramento, grupamento e dividendo em ações

O *desdobramento* (#emph[stock split]) aumenta o número de ações e reduz o preço na mesma proporção. Em um desdobramento de 3 para 1, quem tinha 100 ações de \$~90 passa a ter 300 de \$~30. O *grupamento* (#emph[reverse stock split]) faz o inverso: em 1 para 8, 800 ações de \$~1,50 viram 100 ações de \$~12. Nenhum dos dois muda ativos, dívidas, lucro total, participação de cada sócio ou valor de mercado.

Por que fazê-los? O desdobramento coloca o preço em faixa mais acessível a pequenos investidores e costuma ocorrer depois de altas longas, o que lhe dá fama de sinal positivo. O grupamento é típico de empresas com preço muito baixo, que tentam cumprir o preço mínimo exigido pela bolsa ou melhorar a imagem; por isso costuma ser visto como sinal negativo. A causa do sinal é a situação da empresa, não a operação.

O dividendo em ações tem o mesmo efeito econômico de um desdobramento pequeno. Uma bonificação de 5% multiplica as ações por 1,05 e divide o preço por 1,05. A diferença é contábil: parte dos lucros acumulados é transferida para o capital.

#table(columns: (1.35fr, 1fr, 1.15fr, 1.1fr, 1.1fr),
  table.header([Efeito sobre], [Dividendo em dinheiro], [Recompra com caixa], [Dividendo em ações ou desdobramento], [Grupamento]),
  [Caixa da empresa], [Cai], [Cai], [Não muda], [Não muda],
  [Patrimônio total], [Cai], [Cai], [Não muda], [Não muda],
  [Ações em circulação], [Não muda], [Cai], [Sobe], [Cai],
  [EPS], [Quase não muda no curto prazo], [Depende do custo], [Cai], [Sobe],
  [Preço teórico por ação], [Cai o valor pago], [Não muda, se a preço justo], [Cai na proporção], [Sobe na proporção],
  [Dívida sobre patrimônio], [Sobe], [Sobe], [Não muda], [Não muda],
  [Liquidez corrente], [Cai], [Cai], [Não muda], [Não muda])

#prova[
O modo mais rápido de responder a essas questões é perguntar se saiu dinheiro da empresa. Se não saiu, nenhum índice de liquidez, de endividamento ou de retorno sobre o patrimônio muda; só mudam os números por ação. Se saiu, caixa e patrimônio caem juntos, e a alavancagem sobe.
]

=== 4.5 Cronologia do dividendo

Entre a decisão e o pagamento, quatro datas definem quem recebe:

+ *Data de declaração* (#emph[declaration date]): o conselho aprova e anuncia valor e calendário. Nasce a obrigação da empresa.
+ *Data ex-dividendo* (#emph[ex-dividend date] ou #emph[ex-date]): primeiro dia em que a ação é negociada sem direito ao dividendo. Quem compra nessa data ou depois não recebe. O último dia com direito é a véspera útil (#emph[cum-dividend date]).
+ *Data de registro* (#emph[holder-of-record date]): a empresa verifica quem consta como acionista.
+ *Data de pagamento* (#emph[payment date]): o dinheiro é entregue, em geral algumas semanas depois.

A distância entre a data ex e a de registro depende do prazo de liquidação, porque o comprador só aparece no registro quando a compra é liquidada. Em mercado T+2, a data ex é o dia útil *anterior* ao registro. Em mercado T+1, a data ex e a de registro *coincidem*.

#fig("05_acoes/figuras/cronologia_dividendo", [Exemplo em mercado com liquidação T+1. O registro é na sexta-feira, 21 de agosto de 2026, e a data ex é a mesma. Em mercado T+2, a data ex seria 20 de agosto, e o último dia com direito, 19 de agosto.])

O que ocorre com o preço na data ex? Em mercado sem impostos nem custos, ele abre menor no valor do dividendo, pois o comprador não receberá essa quantia. Com impostos diferentes para dividendos e ganhos de capital, a queda tende a ser menor que o dividendo quando o dividendo é mais tributado. Essa queda não é perda: o acionista troca parte do preço por dinheiro na mão.

#atencao[
A data que importa para quem quer comprar ou vender é a ex-dividendo, e não a de registro nem a de pagamento. Quem vende *na* data ex continua com direito ao dividendo, mesmo que já não tenha a ação no dia do pagamento. A recompra em mercado aberto não segue essa cronologia.
]

=== 4.6 Retorno de preço e retorno total

Para um período com preço inicial $P_0$, preço final $P_1$ e dividendo $D_1$ recebido no fim:

$ "retorno de preço" = (P_1 - P_0) / P_0 #h(2em) "rendimento de dividendo" = D_1 / P_0 $

$ "retorno total" = (P_1 - P_0 + D_1) / P_0 $

#exemplo("um período")[
Compra a \$~48,00, dividendo de \$~1,92 e preço final de \$~52,80.

Retorno de preço: $"4,80"\/48 = "10,0%"$. Rendimento: $"1,92"\/48 = "4,0%"$. Retorno total: $"6,72"\/48 = "14,0%"$.
]

O retorno em vários períodos exige uma hipótese sobre os dividendos. A convenção é supor *reinvestimento* na própria ação: calcula-se o retorno total de cada período e multiplicam-se os fatores. A média geométrica dá a taxa anual equivalente.

#exemplo("três anos com reinvestimento")[
#block(breakable: false)[#table(columns: (0.6fr, 1fr, 1fr, 2.2fr),
  table.header([Ano], [Preço no fim], [Dividendo], [Retorno total do ano]),
  [0], [50,00], [--], [--],
  [1], [54,00], [1,50], [$("54,00" + "1,50")\/50 - 1 = "11,00%"$],
  [2], [51,00], [1,60], [$("51,00" + "1,60")\/54 - 1 = -"2,59%"$],
  [3], [60,00], [1,80], [$("60,00" + "1,80")\/51 - 1 = "21,18%"$])]

Fator acumulado: $"1,1100" times "0,9741" times "1,2118" = "1,3102"$, ou retorno de 31,0%.

Taxa anual: $"1,3102"^(1\/3) - 1 = "9,42%"$.

Sem reinvestir, o ganho seria $(60 + "4,90")\/50 - 1 = "29,8%"$. A diferença é o rendimento dos dividendos reinvestidos.
]

==== De onde veio o retorno

O preço é o produto do lucro por ação pelo múltiplo, $P = "EPS" times ("P/E")$. O retorno de preço, então, se divide em crescimento do lucro e mudança do múltiplo:

$ 1 + "retorno de preço" = (1 + "crescimento do EPS") times (1 + "variação do P/E") $

Se o EPS cresce 8% e o P/E passa de 15 para 15,75, alta de 5%, o retorno de preço é $"1,08" times "1,05" - 1 = "13,4%"$. Com rendimento de dividendo de 2,5%, o total é de 15,9%. A decomposição ajuda a projetar: crescimento de lucro pode se repetir, mas expansão de múltiplo tem limite.

A recompra não aparece no rendimento de dividendo, embora devolva caixa. Por isso alguns analistas usam o *rendimento de recompra* (#emph[buyback yield]), valor líquido recomprado dividido pelo valor de mercado, e o somam ao de dividendo para obter o *rendimento ao acionista* (#emph[shareholder yield]). Se a Vale do Sol pagasse \$~36 milhões em dividendos e recomprasse \$~90 milhões, com valor de mercado de \$~1.200 milhões, teria rendimento de 3,0% e 7,5%, ou 10,5% no total.

==== Ajuste por desdobramento e câmbio

O retorno calculado com preços não ajustados através de um desdobramento está errado. O correto é colocar tudo na mesma unidade.

#exemplo("desdobramento no meio do período")[
Compra a \$~90. Recebe dividendo de \$~1,20. A ação sofre desdobramento de 3 para 1, paga \$~0,45 por ação nova e termina a \$~33.

Cada ação original vale agora três: $3 times 33$ = \$~99,00, e os dividendos somam $"1,20" + 3 times "0,45"$ = \$~2,55.

Retorno de preço: $99\/90 - 1 = "10,0%"$. Retorno total: $"101,55"\/90 - 1 = "12,8%"$, sem reinvestimento. Quem comparasse \$~33 com \$~90 concluiria, por engano, que perdeu 63%.
]

Para ações estrangeiras, o retorno na moeda do investidor combina os dois componentes: $(1 + r_"local") times (1 + r_"câmbio") - 1$. Um ganho local de 14% com queda de 5% da moeda estrangeira resulta em $"1,14" times "0,95" - 1 = "8,3%"$, e não 9%.

#mercado[
No Brasil, a "data com" é o último dia em que a compra dá direito ao provento, e a "data ex" é o dia útil seguinte. As empresas também distribuem juros sobre capital próprio, com tratamento tributário distinto do dividendo. A Lei 15.270, de 2025, passou a prever, a partir de 2026, retenção de 10% sobre o total dos dividendos quando uma empresa paga à mesma pessoa física residente mais de R\$~50 mil no mês. Tributação brasileira não cai na prova.
]

#resumo[
- O retorno vem de distribuições e de variação de preço; as duas se afetam mutuamente.
- Dividendos regulares criam expectativa; especiais e recompras são flexíveis.
- Recompra aumenta o EPS quando o rendimento do lucro supera o custo após impostos dos recursos.
- Recompra acima do BVPS reduz o BVPS; abaixo, aumenta.
- Desdobramento, grupamento e dividendo em ações não mudam valor, caixa nem alavancagem.
- Ordem das datas: declaração, ex, registro, pagamento. Em T+1, ex e registro coincidem.
- Para receber o dividendo é preciso comprar antes da data ex.
- Retorno total é a soma do retorno de preço com o rendimento de dividendo; em vários períodos, multiplicam-se os fatores.
]

#questoes((
  (q: [Uma empresa com EPS de \$~3,00 e preço de \$~50 recompra ações com dívida cujo custo é de 8% antes dos impostos. A alíquota é de 30%. O EPS deve:],
   a: [aumentar.], b: [ficar inalterado.], c: [diminuir.], r: "A",
   e: [O rendimento do lucro é $3\/50 = "6,0%"$ e o custo após impostos, $"8%" times "0,70" = "5,6%"$. Como 6,0% é maior, o EPS sobe. C resulta de comparar 6% com 8%, sem o benefício fiscal. B exigiria custo líquido de 6%.]),
  (q: [Uma empresa tem patrimônio de \$~800 milhões e 40 milhões de ações. Ela recompra 4 milhões de ações a \$~35. O valor patrimonial por ação depois da operação é mais próximo de:],
   a: [\$~16,50.], b: [\$~18,33.], c: [\$~22,22.], r: "B",
   e: [$(800 - 4 times 35)\/36 = 660\/36 = "18,33"$, menor que os \$~20 iniciais, porque o preço superou o BVPS. A divide 660 pelas 40 milhões de ações antigas. C divide 800 por 36, sem retirar o caixa gasto.]),
  (q: [Em um mercado com liquidação T+2, a data de registro é quinta-feira, sem feriados na semana. O último dia para comprar a ação com direito ao dividendo é:],
   a: [segunda-feira.], b: [terça-feira.], c: [quarta-feira.], r: "B",
   e: [A compra de terça liquida na quinta, dia do registro. A data ex é quarta, e quem compra na quarta (C) já não recebe; C seria a resposta em mercado T+1. A também dá direito, mas não é o último dia.]),
  (q: [Um desdobramento de 2 para 1 tem como efeito mais provável:],
   a: [reduzir o índice de dívida sobre patrimônio.], b: [aumentar o valor de mercado da empresa na mesma proporção das ações.], c: [reduzir o EPS e manter o P/E.], r: "C",
   e: [EPS e preço caem à metade, logo a razão entre eles não muda. A é falsa, pois nem dívida nem patrimônio se alteram. B confunde número de ações com valor total.]),
  (q: [Uma ação foi comprada a \$~64,00, pagou dividendo de \$~2,24 e terminou o ano a \$~60,80. O retorno total é mais próximo de:],
   a: [$-"5,0%"$.], b: [$-"1,5%"$.], c: [$"3,5%"$.], r: "B",
   e: [$("60,80" + "2,24")\/64 - 1 = -"1,5%"$. A é apenas o retorno de preço. C é apenas o rendimento de dividendo, $"2,24"\/64$.]),
  (q: [Se uma empresa recompra ações a preço maior que o valor intrínseco, o efeito mais provável é:],
   a: [transferência de riqueza dos acionistas que ficam para os que vendem.], b: [aumento do valor patrimonial por ação sempre que o EPS subir.], c: [ganho para todos os acionistas, na proporção da redução de ações.], r: "A",
   e: [Quem vende recebe mais do que vale a ação, e o custo recai sobre quem permanece. B mistura duas comparações distintas: o EPS depende do rendimento do lucro, e o BVPS, do preço frente ao patrimonial. C ignora o preço pago.]),
  (q: [Uma ação custava \$~120. Houve desdobramento de 4 para 1, depois um dividendo de \$~0,60 por ação nova, e o preço final é \$~31,50. O retorno total, sem reinvestimento, é mais próximo de:],
   a: [5,0%.], b: [5,5%.], c: [7,0%.], r: "C",
   e: [Por ação original: $4 times ("31,50" + "0,60") = "128,40"$, e $"128,40"\/120 - 1 = "7,0%"$. A considera só o preço, $126\/120$. B soma o dividendo de uma única ação nova: $"126,60"\/120$.]),
  (q: [Em comparação com um dividendo regular, a recompra de ações no mercado aberto oferece à administração a vantagem de:],
   a: [garantir aumento do valor intrínseco por ação.], b: [preservar o caixa da empresa.], c: [ajustar o valor e o ritmo sem criar expectativa de continuidade.], r: "C",
   e: [O programa pode ser reduzido ou suspenso com pouca reação. A depende do preço pago. B é falsa, pois a recompra usa caixa tanto quanto o dividendo.]),
  (q: [No último ano, o EPS de uma empresa cresceu 10%, o P/E caiu de 20 para 19 e o rendimento de dividendo foi de 3%. O retorno total foi mais próximo de:],
   a: [7,5%.], b: [13,0%.], c: [18,8%.], r: "A",
   e: [Retorno de preço: $"1,10" times "0,95" - 1 = "4,5%"$. Somando 3%, 7,5%. B ignora a queda do múltiplo. C inverte a razão dos múltiplos: $"1,10" times 20\/19 - 1 + "3%" = "18,8%"$.]),
))
