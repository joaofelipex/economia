#import "../estilo.typ": *
== Módulo 2 --- Compromissos a termo e direitos contingentes

#objetivos[
- Descrever contratos a termo, futuros e swaps e explicar por que todos obrigam as duas partes.
- Acompanhar uma conta de margem com ajuste diário, chamada de margem e preço de disparo.
- Descrever opções de compra e de venda e calcular payoff, lucro, ponto de equilíbrio e resultado extremo de cada posição.
- Explicar o funcionamento de um CDS e estimar a variação de seu valor quando o spread muda.
- Contrastar compromissos a termo com direitos contingentes quanto a obrigação, pagamento inicial e simetria.
]

=== 2.1 As duas grandes famílias

Os derivativos se dividem conforme a resposta a uma pergunta: as duas partes são obrigadas a cumprir o contrato?

#definicao("compromisso a termo")[Contrato (#emph[forward commitment]) em que *as duas partes* têm a obrigação de realizar uma transação futura em condições fixadas hoje. Termo, futuro e swap pertencem a esta família.]

#definicao("direito contingente")[Contrato (#emph[contingent claim]) cujo pagamento depende de um evento ou da decisão de uma das partes. Opções e derivativos de crédito pertencem a esta família.]

A consequência financeira aparece já na assinatura. Um compromisso a termo com preço justo não custa nada para nenhuma das partes, porque a obrigação de uma tem o mesmo valor que a da outra. Um direito sem obrigação correspondente é uma vantagem, e vantagens são pagas: o comprador de uma opção desembolsa um prêmio (#emph[option premium]).

=== 2.2 Contrato a termo

No *contrato a termo* (#emph[forward contract]), negociado no balcão, o comprador se obriga a comprar e o vendedor a vender o subjacente em $T$ pelo preço a termo $F_0 (T)$, fixado em $t = 0$. Se $S_T$ é o preço à vista no vencimento, os resultados são:

$ "Comprado:" quad S_T - F_0 (T) quad quad quad "Vendido:" quad F_0 (T) - S_T $

O resultado é linear e simétrico: cada unidade de alta do subjacente vale uma unidade para o comprado e custa uma unidade ao vendido. Como não houve pagamento inicial, payoff e lucro coincidem. A perda do comprado é limitada, porque $S_T$ não cai abaixo de zero, mas pode ser grande; a perda do vendido não tem teto.

=== 2.3 Contrato futuro e ajuste diário

O *contrato futuro* (#emph[futures contract]) é a versão padronizada e negociada em bolsa do termo. A diferença que mais importa é o *ajuste diário* (#emph[daily settlement]): ao fim de cada pregão, a câmara apura o preço de ajuste (#emph[settlement price]), credita os ganhos e debita as perdas. O funcionamento da conta segue quatro passos.

+ Comprado e vendido depositam a *margem inicial*.
+ A cada dia, o saldo muda pela variação do preço futuro multiplicada pelo tamanho do contrato.
+ Se o saldo fica *abaixo* da *margem de manutenção* (#emph[maintenance margin]), há uma *chamada de margem* (#emph[margin call]).
+ O depósito exigido recompõe o saldo até a margem *inicial*, e não apenas até a de manutenção.

#exemplo("conta de margem de um comprado em petróleo")[
A gestora Ipê compra 2 contratos futuros a \$80,00 o barril. Cada contrato tem 1.000 barris, margem inicial de \$6.000 e margem de manutenção de \$4.500. Para a posição, os valores são \$12.000 e \$9.000. Cada \$1 de variação no preço vale \$2.000.

#table(columns: (auto, auto, auto, auto, auto, auto), align: right,
  table.header([Dia], [Ajuste], [Resultado], [Saldo antes], [Depósito], [Saldo final]),
  [0], [80,00], [], [], [12.000], [12.000],
  [1], [79,20], [−1.600], [10.400], [], [10.400],
  [2], [78,10], [−2.200], [8.200], [3.800], [12.000],
  [3], [78,90], [+1.600], [13.600], [], [13.600],
  [4], [80,60], [+3.400], [17.000], [], [17.000],
)

No dia 2 o saldo de 8.200 fica abaixo de 9.000, e a chamada é de $"12.000" - "8.200" = "3.800"$.

*Conferência.* Os depósitos somaram $"12.000" + "3.800" = "15.800"$. O saldo final é 17.000, logo o ganho é 1.200. O mesmo número vem da variação total do preço: $("80,60" - "80,00") times "2.000" = "1.200"$.

*Preço que dispara a chamada.* A folga por barril é $("6.000" - "4.500") div "1.000" = "1,50"$. A primeira chamada ocorre com ajuste abaixo de $"80,00" - "1,50" = "78,50"$. Para um vendido, o gatilho seria um ajuste acima de $"81,50"$.
]

#atencao[
A reposição leva o saldo à margem *inicial*. Quem completa só até a manutenção escolhe a alternativa errada, que costuma estar entre as opções. Outro deslize é disparar a chamada quando o saldo está abaixo da inicial, mas ainda acima da manutenção: nesse caso nada precisa ser depositado.
]

A bolsa pode ainda impor *limites de preço* (#emph[price limits]), que travam a negociação além de uma faixa em relação ao ajuste anterior, e interrupções temporárias (#emph[circuit breakers]). O número de contratos em aberto é o *open interest*; ele cresce quando compradores e vendedores novos se encontram e cai quando ambos encerram posições.

=== 2.4 Swap

No *swap*, as partes trocam séries de fluxos de caixa em datas definidas. O tipo mais comum é o *swap de juros* (#emph[interest rate swap]) fixo contra flutuante: uma parte paga uma taxa fixa e recebe a *taxa de referência de mercado* (MRR); a outra faz o contrário. O *principal nocional* (#emph[notional principal]) serve apenas de base de cálculo e não é trocado quando os fluxos estão na mesma moeda. Em cada data, apenas a diferença é paga.

Para o *pagador de taxa fixa* (#emph[fixed-rate payer]), que por convenção é a posição comprada, o recebimento líquido em um período é:

$ "Nocional" times ("MRR" - s) times "fração do ano" $

em que $s$ é a taxa fixa do swap. Se o nocional é \$10 milhões, a taxa fixa é 4,2%, a MRR do período foi 4,9% e a liquidação é semestral, o pagador recebe $"10.000.000" times ("0,049" - "0,042") times "0,5" = "35.000"$. Com MRR de 3,5% ele pagaria os mesmos 35.000. A taxa flutuante costuma ser conhecida no início do período e paga no fim.

O swap se parece com um conjunto de contratos a termo assinados ao mesmo preço, ideia que o módulo 7 desenvolve. Existem ainda swaps de moedas, de ações e de commodities.

=== 2.5 Opções

#definicao("opção de compra e opção de venda")[A *opção de compra* (#emph[call]) dá ao titular o direito, e não a obrigação, de comprar o subjacente pelo *preço de exercício* (#emph[exercise price] ou #emph[strike]) $X$. A *opção de venda* (#emph[put]) dá o direito de vendê-lo por $X$.]

Quem compra a opção (#emph[option holder], posição comprada) paga o prêmio e decide. Quem vende (#emph[option writer], posição vendida) recebe o prêmio e obedece. A opção *europeia* só pode ser exercida no vencimento; a *americana*, a qualquer momento até ele. Os nomes não têm relação com o local de negociação.

==== Payoff no vencimento e lucro

O titular exerce somente se isso lhe convém. Por isso o valor no vencimento, chamado aqui de *payoff*, nunca é negativo para o comprado:

$ c_T = max(0, S_T - X) quad quad quad p_T = max(0, X - S_T) $

O *lucro* (#emph[profit]) desconta o prêmio pago: $Pi = c_T - c_0$ para a call comprada e $Pi = p_T - p_0$ para a put comprada. O vendido tem exatamente o sinal contrário. Ignora-se, na conta do lucro, o valor do dinheiro no tempo entre o pagamento do prêmio e o vencimento.

#table(columns: (1.25fr, 1.45fr, 1.15fr, 1.15fr, 1fr),
  table.header([Posição], [Lucro no vencimento], [Ganho máximo], [Perda máxima], [Equilíbrio]),
  [Call comprada], [$max(0, S_T - X) - c_0$], [Ilimitado], [$c_0$], [$X + c_0$],
  [Call vendida], [$c_0 - max(0, S_T - X)$], [$c_0$], [Ilimitada], [$X + c_0$],
  [Put comprada], [$max(0, X - S_T) - p_0$], [$X - p_0$], [$p_0$], [$X - p_0$],
  [Put vendida], [$p_0 - max(0, X - S_T)$], [$p_0$], [$X - p_0$], [$X - p_0$],
)

#fig("07_derivativos/figuras/payoffs", [Payoff (tracejado) e lucro (linha cheia) no vencimento das quatro posições básicas, com $X = 50$, prêmio da call de 3,20 e prêmio da put de 2,40.], largura: 96%)

#exemplo("uma call e uma put sobre a mesma ação")[
As opções da Avelar Metais têm preço de exercício de \$50. A call custa \$3,20 e a put, \$2,40.

*A ação fecha a \$56.* A call paga $"56" - "50" = "6"$. O comprador lucra $"6" - "3,20" = "2,80"$ e o vendedor perde 2,80. A put expira sem valor: seu comprador perde 2,40 e o vendedor ganha 2,40.

*A ação fecha a \$44.* A put paga 6, com lucro de $"6" - "2,40" = "3,60"$ para o comprador. A call expira sem valor.

*A ação fecha a \$52.* A call paga 2 e o comprador perde $"3,20" - "2" = "1,20"$. Mesmo com prejuízo, exercer foi correto: sem exercício, a perda seria de 3,20.

*Pontos de equilíbrio.* Call: $"50" + "3,20" = "53,20"$. Put: $"50" - "2,40" = "47,60"$. O maior lucro possível da put comprada também é 47,60, quando a ação vale zero.
]

#atencao[
Leia a pergunta com cuidado: *value at expiration* é o payoff, sem prêmio; *profit* desconta o prêmio. E lembre que o prêmio já pago não influencia a decisão de exercer. Uma opção com $S_T$ entre $X$ e o ponto de equilíbrio deve ser exercida, embora a operação feche no prejuízo.
]

=== 2.6 Derivativos de crédito

No *credit default swap* (CDS), o comprador de proteção (#emph[credit protection buyer]) paga um prêmio periódico, o *spread do CDS*, sobre um nocional. Em troca, recebe do vendedor de proteção uma compensação se ocorrer um *evento de crédito* (#emph[credit event]) com a entidade de referência, como falência, falta de pagamento ou, em certos contratos, reestruturação. O valor da compensação é a perda dada a inadimplência:

$ "Pagamento" = "Nocional" times (1 - "taxa de recuperação") $

Apesar do nome, o CDS é classificado como direito contingente: o pagamento de um lado só acontece se houver o evento. Na prática, ele se parece com um seguro, com duas diferenças. O comprador não precisa possuir o título protegido, e o contrato é marcado a mercado e pode ser revendido.

O comprador de proteção está *vendido em risco de crédito* (#emph[short credit risk]): ele ganha quando a qualidade do devedor piora e o spread aumenta, mesmo sem inadimplência. A variação aproximada do valor de mercado é:

$ "Ganho do comprador" approx Delta"spread" times "duração efetiva do spread" times "nocional" $

#exemplo("CDS da Transportes Beira-Mar")[
O Fundo Ipê compra proteção sobre \$20 milhões por 1,20% ao ano.

*Custo anual*: $"20.000.000" times "1,20%" = "240.000"$.

*O spread sobe para 1,70% e a duração efetiva do spread é 4,3.* Ganho aproximado: $"0,0050" times "4,3" times "20.000.000" = "430.000"$, sem que tenha ocorrido inadimplência alguma.

*Ocorre um evento de crédito com recuperação de 35%.* Pagamento: $"20.000.000" times (1 - "0,35") = "13.000.000"$, e os prêmios futuros deixam de ser devidos.
]

Os contratos padronizados costumam ter cupom fixo, em geral de 1% ou 5% ao ano, e a diferença em relação ao spread de mercado é acertada na entrada. Se o spread de mercado é 1,20%, o cupom é 1% e a duração efetiva é 4,5, o comprador paga à vista cerca de $("1,20%" - "1,00%") times "4,5" = "0,90%"$ do nocional.

=== 2.7 As famílias lado a lado

#table(columns: (1.2fr, 1fr, 1fr, 1fr, 1.1fr, 1.1fr),
  table.header([], [Termo], [Futuro], [Swap], [Opção], [CDS]),
  [Família], [Compromisso], [Compromisso], [Compromisso], [Direito contingente], [Direito contingente],
  [Negociação usual], [Balcão], [Bolsa], [Balcão], [Bolsa e balcão], [Balcão],
  [Pagamento inicial], [Nenhum], [Só margem], [Nenhum], [Prêmio], [Prêmio periódico; possível acerto inicial],
  [Fluxos], [Um, no fim], [Ajuste diário], [Vários, em datas fixas], [Se exercida], [Se houver evento],
  [Perfil], [Linear], [Linear], [Linear], [Assimétrico], [Assimétrico],
)

Uma exposição de alta pode ser obtida com termo comprado, call comprada ou put vendida, mas os perfis diferem. O termo ganha e perde na mesma proporção. A call comprada limita a perda ao prêmio e preserva a alta. A put vendida recebe um prêmio em troca de suportar a queda. Escolher entre elas depende de quanto se paga pela assimetria: se o ativo terminar exatamente no preço a termo, e este for também o preço de exercício das opções, o termo não dá ganho nem perda, a call perde o prêmio e a put vendida o embolsa.

#prova[
As contas deste módulo são rápidas e aparecem quase sempre com a posição *vendida*, porque é nela que os candidatos trocam o sinal. Método seguro: calcule o payoff do comprado, subtraia o prêmio e só então inverta o sinal. Cuidado também com a palavra #emph[put seller]: ele perde quando o preço cai, portanto tem visão de alta ou neutra.
]

#resumo[
- Compromissos a termo obrigam as duas partes; direitos contingentes dependem de um evento ou da escolha de uma delas.
- O termo paga $S_T - F_0 (T)$ ao comprado; não há pagamento inicial, logo payoff e lucro coincidem.
- O futuro liquida o resultado todo dia; a chamada ocorre abaixo da margem de manutenção e recompõe a inicial.
- No swap de juros, o pagador de taxa fixa ganha quando a taxa flutuante supera a fixa.
- Payoffs das opções: $max(0, S_T - X)$ para a call e $max(0, X - S_T)$ para a put.
- O lucro desconta o prêmio; o equilíbrio é $X + c_0$ na call e $X - p_0$ na put.
- O comprador de opção perde no máximo o prêmio; o vendedor de call tem perda potencial ilimitada.
- O comprador de proteção em CDS está vendido em risco de crédito e ganha com a abertura do spread.
]

#questoes((
  (q: [Um investidor vendeu uma put com preço de exercício de \$70 e recebeu prêmio de \$4,50. No vencimento, a ação vale \$61. O lucro do investidor é:],
   a: [−\$9,00.], b: [−\$4,50.], c: [\$4,50.], r: "B",
   e: [A put paga $"70" - "61" = "9"$ ao titular. O vendedor tem $"4,50" - "9" = -"4,50"$. A é o payoff do vendido, sem o prêmio. C é o lucro do comprador, com sinal trocado.]),
  (q: [Uma call comprada tem preço de exercício de \$32 e prêmio de \$2,10. No vencimento, a ação vale \$33. O titular deve:],
   a: [exercer, com lucro de −\$1,10.], b: [deixar expirar, com lucro de −\$2,10.], c: [exercer, com lucro de \$1,00.], r: "A",
   e: [O exercício vale 1 e reduz a perda de 2,10 para 1,10. B ignora que o prêmio é custo já incorrido e não deve influenciar a decisão. C confunde payoff com lucro.]),
  (q: [Uma posição vendida em 3 contratos futuros de 500 unidades foi aberta a \$42,00. A margem inicial é de \$1.800 por contrato e a de manutenção, \$1.350. No primeiro dia, o ajuste é \$43,10. O depósito exigido é:],
   a: [\$0.], b: [\$300.], c: [\$1.650.], r: "C",
   e: [Perda do vendido: $"1,10" times "500" times "3" = "1.650"$. O saldo cai de 5.400 para 3.750, abaixo da manutenção de 4.050, e deve voltar a 5.400: depósito de 1.650. A supõe que o vendido ganhou com a alta. B recompõe apenas até a manutenção: $"4.050" - "3.750" = "300"$.]),
  (q: [Contratos a termo diferem de opções principalmente porque:],
   a: [obrigam as duas partes e, com preço justo, não exigem pagamento inicial entre elas.], b: [são sempre liquidados por entrega física.], c: [dão ao comprador o direito de desistir do negócio.], r: "A",
   e: [O termo é um compromisso bilateral com valor inicial nulo. B erra: termos também podem ter liquidação financeira. C descreve a opção, não o termo.]),
  (q: [Um swap de juros tem nocional de \$40 milhões, liquidação trimestral e taxa fixa de 3,60%. A MRR aplicável ao trimestre foi de 3,20%. O pagador de taxa fixa:],
   a: [recebe \$40.000.], b: [paga \$40.000.], c: [paga \$160.000.], r: "B",
   e: [$"40.000.000" times ("3,20%" - "3,60%") times "0,25" = -"40.000"$: ele paga a diferença. A inverte o sinal. C esquece de multiplicar pela fração do ano.]),
  (q: [Uma gestora compra proteção por CDS sobre \$15 milhões. O spread passa de 200 para 260 pontos-base e a duração efetiva do spread é 3,8. O resultado aproximado é:],
   a: [perda de \$342.000.], b: [ganho de \$90.000.], c: [ganho de \$342.000.], r: "C",
   e: [$"0,0060" times "3,8" times "15.000.000" = "342.000"$, a favor do comprador de proteção, que está vendido em risco de crédito. A tem o sinal do vendedor de proteção. B multiplica a variação pelo nocional e esquece a duração.]),
  (q: [A perda máxima possível é ilimitada para quem:],
   a: [vende uma call sem possuir o subjacente.], b: [vende uma put.], c: [compra uma put.], r: "A",
   e: [Não há teto para $S_T$, e o vendedor da call descoberta paga $S_T - X$. O vendedor da put perde no máximo $X - p_0$, quando o ativo vale zero. O comprador da put perde no máximo o prêmio.]),
  (q: [Uma put com preço de exercício de \$25 custa \$1,80. O ponto de equilíbrio e o ganho máximo do comprador são, respectivamente:],
   a: [\$23,20 e \$23,20.], b: [\$23,20 e \$25,00.], c: [\$26,80 e ilimitado.], r: "A",
   e: [Equilíbrio: $"25" - "1,80" = "23,20"$. Ganho máximo com $S_T = 0$: $"25" - "1,80" = "23,20"$. B não desconta o prêmio do ganho máximo. C aplica à put o raciocínio da call.]),
  (q: [Um CDS é classificado como direito contingente porque:],
   a: [as duas partes trocam pagamentos fixos em datas definidas.], b: [o pagamento do vendedor de proteção depende de um evento de crédito.], c: [o comprador pode exercê-lo quando o spread aumenta.], r: "B",
   e: [A obrigação do vendedor só se concretiza se houver o evento. A descreve um compromisso a termo do tipo swap. C sugere um exercício discricionário que não existe; com o spread mais alto, o comprador pode realizar o ganho desfazendo a posição, e não exercendo um direito.]),
))
