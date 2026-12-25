#import "../estilo.typ": *
== Módulo 4 --- O valor do dinheiro no tempo em finanças

#objetivos[
- Calcular o valor presente de títulos sem cupom, com cupom, amortizáveis e perpétuos.
- Avaliar ações com dividendos constantes, crescentes a taxa constante e em estágios.
- Inverter o cálculo: do preço para o retorno implícito, a taxa exigida ou o crescimento implícito.
- Explicar por que fluxos se somam e por que isso impede ganhos sem risco.
- Obter taxas a termo, câmbio a termo e valor de opções comparando estratégias com os mesmos fluxos.
]

=== 4.1 Uma só ideia

Todo ativo financeiro é um conjunto de fluxos de caixa futuros. Seu valor é o que se pagaria hoje por esses fluxos, isto é, a soma dos valores presentes:
$ "PV" = sum_(t=1)^N "CF"_t / (1 + r)^t $
O que muda de um instrumento para outro é o desenho dos fluxos e a taxa apropriada ao risco. Decorar uma fórmula por instrumento é desnecessário se o estudante consegue desenhar a linha do tempo.

Levar para o futuro é *capitalizar* (#emph[compounding]); trazer ao presente é *descontar* (#emph[discounting]):
$ "FV" = "PV" (1 + r)^N quad quad "PV" = "FV" (1 + r)^(-N) $

Com $m$ capitalizações por ano, usa-se a taxa $r\/m$ e $m N$ períodos. Com capitalização contínua, $"FV" = "PV" e^(r N)$. A taxa e o número de períodos precisam estar na mesma unidade: taxa mensal com meses, taxa anual com anos.

Com taxas positivas, três efeitos valem para qualquer fluxo a receber: taxa maior, valor presente menor; fluxo mais distante, valor presente menor; e quanto mais distante o fluxo, maior a sensibilidade do valor à taxa.

=== 4.2 Instrumentos de renda fixa

==== Título sem cupom

O *título de desconto puro* (#emph[zero-coupon] ou #emph[discount bond]) faz um só pagamento, o valor de face (#emph[face value] ou #emph[par]), no vencimento. Todo o ganho está na diferença entre preço e face:
$ "PV" = "FV" / (1 + r)^N $

Com face de \$1.000, cinco anos e taxa de 4,2%, o preço é $"1.000"\/"1,042"^5 = "814,07"$. Com taxa *negativa* de −0,4%, o preço seria $"1.000"\/"0,996"^5 = "1.020,24"$, acima da face: o investidor paga para guardar dinheiro. Nada muda na fórmula.

==== Título com cupom

O *título com cupom* (#emph[coupon bond]) paga juros periódicos e devolve o principal no fim. É uma anuidade somada a um título sem cupom:
$ "PV" = "PMT" times (1 - (1 + r)^(-N)) / r + "FV" / (1 + r)^N $

#exemplo("título com cupom de 6%")[
Um título de quatro anos, face 100, paga cupom anual de 6. O mercado exige 5%.

Anuidade dos cupons: $6 times (1 - "1,05"^(-4))\/"0,05" = 6 times "3,5460" = "21,28"$.

Principal: $100\/"1,05"^4 = "82,27"$.

Preço: $"21,28" + "82,27" = "103,55"$. O preço supera a face porque o cupom de 6% é maior que os 5% exigidos. O comprador paga 3,55 a mais para receber um ponto a mais por ano.
]

A relação geral ajuda a conferir contas: cupom maior que a taxa exigida, preço acima da face (#emph[premium]); cupom igual, preço ao par; cupom menor, preço abaixo da face (#emph[discount]).

==== Título amortizável

Em empréstimos com *amortização plena* (#emph[fully amortizing]), como a maioria das hipotecas, cada parcela constante contém juros e principal, e o saldo chega a zero na última. A parcela sai da fórmula da anuidade invertida:
$ A = (r times "PV") / (1 - (1 + r)^(-N)) $

Para \$250.000 em vinte anos, com parcelas mensais e taxa nominal de 6% ao ano, a taxa mensal é 0,5% e há 240 parcelas: $A = ("0,005" times "250.000")\/(1 - "1,005"^(-240)) = "1.791,08"$. Na primeira, \$1.250,00 são juros e \$541,08 abatem a dívida. A cada mês o saldo diminui, os juros caem e a parte do principal cresce.

==== Título perpétuo

Quando não há vencimento, a anuidade não termina e o termo $(1 + r)^(-N)$ desaparece:
$ "PV" = "PMT" / r $
Um *título perpétuo* (#emph[perpetual bond] ou #emph[consol]) que paga 4,50 por ano, com taxa exigida de 6%, vale $"4,50"\/"0,06" = "75,00"$. A fórmula supõe que o primeiro pagamento ocorra daqui a um período.

=== 4.3 Ações

Ações não têm vencimento nem pagamento prometido, mas a lógica é a mesma. O valor é a soma dos dividendos esperados, descontados à taxa exigida pelo acionista. Como não dá para projetar cada dividendo até o infinito, adota-se um padrão de crescimento.

==== Dividendos constantes

É o caso da ação preferencial de dividendo fixo e sem vencimento: $"PV" = D\/r$. Com dividendo de \$3,20 e taxa de 8%, o valor é \$40,00.

==== Crescimento constante

Se os dividendos crescem para sempre à taxa $g$, com $g < r$, a soma infinita se reduz ao *modelo de crescimento constante* (#emph[constant growth dividend discount model]), ou modelo de Gordon:
$ "PV"_0 = (D_0 (1 + g)) / (r - g) = D_1 / (r - g) $

Uma empresa que acaba de pagar \$1,50, com dividendos crescendo 4% e taxa exigida de 9%, vale $("1,50" times "1,04")\/("0,09" - "0,04") = "1,56"\/"0,05" = "31,20"$.

#atencao[
O numerador é o dividendo do *próximo* ano. "Just paid" ou "most recent dividend" é $D_0$ e precisa crescer uma vez. "Expected next year" já é $D_1$. Usar um no lugar do outro erra o valor pelo fator $(1 + g)$, e essa alternativa costuma estar entre as opções.
]

==== Crescimento em dois estágios

Empresas jovens crescem rápido por alguns anos e depois se acomodam. O modelo de *dois estágios* (#emph[two-stage growth]) desconta os dividendos da fase rápida um a um e aplica Gordon ao que vem depois. O valor obtido por Gordon no fim da fase rápida é o *valor terminal*:
$ "PV"_0 = sum_(t=1)^n (D_0 (1 + g_s)^t) / (1 + r)^t + 1 / (1 + r)^n times D_(n+1) / (r - g_L) $

#exemplo("ação em dois estágios")[
A Tecnologia Pequi pagou dividendo de \$2,00. Espera-se crescimento de 15% por três anos e de 4% depois. A taxa exigida é 10%.

#table(columns: (auto, 1fr, 1fr),
  table.header([Ano], [Dividendo], [Valor presente a 10%]),
  [1], [2,3000], [2,09],
  [2], [2,6450], [2,19],
  [3], [3,0418], [2,29],
)
Dividendo do ano 4: $"3,0418" times "1,04" = "3,1634"$. Valor terminal no ano 3: $"3,1634"\/("0,10" - "0,04") = "52,72"$. Valor presente dele: $"52,72"\/"1,10"^3 = "39,61"$.

Valor da ação: $"2,09" + "2,19" + "2,29" + "39,61" = "46,17"$, com arredondamento no fim. O valor terminal responde por cerca de 86% do total, o que mostra como a avaliação depende da hipótese de longo prazo.
]

O erro mais comum é descontar o valor terminal pelo número de anos do dividendo usado no cálculo. O dividendo é do ano 4, mas a fórmula de Gordon dá o valor *um ano antes*, no ano 3. O desconto é de três anos.

=== 4.4 Do preço para a taxa: renda fixa

Quando o preço é conhecido, a pergunta se inverte: que retorno ele embute?

*Sem cupom.* Isola-se $r$: $r = ("FV"\/"PV")^(1\/N) - 1$. Um título de face 1.000 em quatro anos, vendido por 812, rende $("1.000"\/812)^(1\/4) - 1 = "5,34%"$ ao ano. Esse é o ganho de quem segura até o vencimento e recebe o prometido.

*Com cupom.* A taxa que iguala o valor presente dos fluxos ao preço é o *rendimento até o vencimento* (#emph[yield to maturity], YTM). Não há fórmula fechada; usa-se a calculadora. Um título de três anos, cupom anual de 5 e preço 97,30 tem YTM de 6,01%. O retorno realizado só será igual ao YTM se três condições se cumprirem: o título fica em carteira até o fim, o emissor paga tudo em dia e os cupons são reinvestidos à mesma taxa.

A YTM é uma taxa única que resume uma curva inteira. Duas dívidas do mesmo emissor com vencimentos diferentes costumam ter YTMs diferentes, assunto da apostila de Renda Fixa.

=== 4.5 Do preço para as hipóteses: ações

O modelo de crescimento constante pode ser resolvido para qualquer uma de suas variáveis:
$ r = D_1 / "PV"_0 + g quad quad g = r - D_1 / "PV"_0 $

A primeira expressão diz que o retorno exigido é a soma do *rendimento de dividendos* (#emph[dividend yield]) esperado e do crescimento. A segunda dá o *crescimento implícito* (#emph[implied growth]): o que o mercado precisa acreditar para que o preço faça sentido.

#exemplo("o que o preço está dizendo")[
A ação da Construtora Embaúba custa \$42,00 e deve pagar \$1,89 no próximo ano. Investidores exigem 9,5%.

Rendimento de dividendos: $"1,89"\/"42,00" = "4,5%"$. Crescimento implícito: $"9,5%" - "4,5%" = "5,0%"$ ao ano, para sempre.

O número é um teste de razoabilidade. Se a economia em que a empresa atua cresce 3% ao ano em termos nominais, 5% perpétuos fariam a empresa se tornar maior que o país. Ou a taxa exigida está exagerada, ou o preço está alto.
]

Dividindo os dois lados do modelo pelo lucro esperado $E_1$, chega-se ao *múltiplo preço/lucro projetado* (#emph[forward P/E]):
$ "PV"_0 / E_1 = (D_1 \/ E_1) / (r - g) $
em que $D_1\/E_1$ é a taxa de distribuição (#emph[payout ratio]). Com distribuição de 40%, $r = "10%"$ e $g = "6%"$, o múltiplo é $"0,40"\/"0,04" = 10$. Múltiplo alto pode vir de crescimento maior, de risco menor ou de maior distribuição *sem* prejuízo do crescimento. Na prática, reter menos lucro costuma reduzir $g$, e os dois efeitos se compensam em parte. Um múltiplo sobre o lucro passado (#emph[trailing]) usa $D_0 (1 + g)\/E_0$ no numerador.

=== 4.6 Fluxos se somam, e por isso não há almoço grátis

#proposicao("aditividade dos fluxos de caixa")[
Valores expressos na *mesma data* podem ser somados. Por isso, o valor presente de um conjunto de fluxos é igual à soma dos valores presentes de suas partes, seja qual for a divisão (#emph[cash flow additivity principle]).
]

A consequência econômica é a *lei do preço único*: duas estratégias que geram os mesmos fluxos, nas mesmas datas e com o mesmo risco, precisam custar o mesmo. Se não custarem, compra-se a barata, vende-se a cara, e a diferença é embolsada hoje sem risco nem capital. Essa operação é a *arbitragem* (#emph[arbitrage]). Como muitos procuram essas oportunidades, elas desaparecem depressa, e a hipótese de *ausência de arbitragem* (#emph[no arbitrage]) é o ponto de partida da precificação.

#exemplo("somar para comparar")[
A Estratégia X paga 100 no ano 1 e 100 no ano 2. A Estratégia Y paga 40 no ano 1 e 163,60 no ano 2. A taxa é 6%. A diferença X menos Y é +60 no ano 1 e −63,60 no ano 2.

Valor presente da diferença: $60\/"1,06" - "63,60"\/"1,06"^2 = "56,60" - "56,60" = 0$.

Não foi preciso avaliar cada estratégia: basta avaliar a diferença. Como ela vale zero, X e Y valem o mesmo a 6%.
]

O roteiro das três aplicações seguintes é igual: *montar duas estratégias com os mesmos fluxos finais e igualar seus valores hoje*.

=== 4.7 Taxas a termo implícitas

Quem tem dinheiro por dois anos pode comprar um título de dois anos, à taxa $z_2$, ou um título de um ano, à taxa $z_1$, e combinar hoje a taxa da renovação. Essa taxa combinada hoje para um período futuro é a *taxa a termo* (#emph[forward rate]), escrita $F_("1,1")$: começa daqui a um ano e dura um ano. As duas estratégias não têm risco, então rendem o mesmo:
$ (1 + z_2)^2 = (1 + z_1)(1 + F_("1,1")) quad arrow.r.double quad F_("1,1") = (1 + z_2)^2 / (1 + z_1) - 1 $

No caso geral, para uma taxa que começa em $A$ e dura $B - A$ anos,
$ (1 + z_A)^A (1 + F_("A,B-A"))^(B - A) = (1 + z_B)^B $

#exemplo("taxa a termo de um ano daqui a um ano")[
Títulos sem cupom do governo rendem 3,0% em um ano e 3,8% em dois. Então
$ F_("1,1") = "1,038"^2 / "1,030" - 1 = "4,61%" $

Se um banco oferecesse hoje 5,0% para aplicar no segundo ano, haveria arbitragem. Para cada \$1.000, toma-se emprestado por dois anos a 3,8%, com dívida final de $"1.000" times "1,038"^2 = "1.077,44"$, e aplica-se a 3,0% no primeiro ano e a 5,0% no segundo, com $"1.000" times "1,030" times "1,050" = "1.081,50"$. Sobram \$4,06 sem risco.
]

A taxa a termo não é a taxa de um ano no futuro, que ninguém conhece; é a taxa que se pode *travar* hoje. Com a curva subindo, ela fica acima das duas taxas à vista, porque precisa puxar a média de 3,0% para 3,8%.

=== 4.8 Câmbio a termo

Um investidor com moeda doméstica (D) pode aplicar em casa à taxa $r_D$. Ou pode comprar moeda estrangeira (F) no câmbio à vista, aplicar à taxa $r_F$ e contratar hoje a venda futura dessa moeda. As duas saídas dão moeda doméstica sem risco no fim do período e, portanto, valem o mesmo. Com $S_0$ e $F_0$ em unidades de moeda *doméstica por unidade de moeda estrangeira*:
$ F_0 = S_0 times (1 + r_D)^T / (1 + r_F)^T quad quad "ou, com capitalização contínua," quad quad F_0 = S_0 e^((r_D - r_F) T) $

#exemplo("câmbio a termo de um ano")[
Uma unidade de moeda F custa 1,0800 em moeda D. As taxas de um ano são 5% em D e 3% em F.

Capitalização anual: $F_0 = "1,0800" times "1,05"\/"1,03" = "1,1010"$.

Capitalização contínua: $F_0 = "1,0800" times e^("0,05" - "0,03") = "1,1018"$.

A moeda F é mais cara a termo. Isso compensa quem a mantém pelo juro menor. Se o câmbio a termo fosse igual ao à vista, bastaria tomar emprestado em F, aplicar em D e ganhar os dois pontos de diferença sem risco.
]

Regra para verificar o sinal: *a moeda com juros maiores fica mais barata a termo* (#emph[forward discount]), e a de juros menores fica mais cara (#emph[forward premium]). A apostila de Economia usa a mesma relação, chamada de paridade coberta de juros.

=== 4.9 Valor de uma opção por replicação

Uma *opção de compra* (#emph[call]) dá o direito de comprar um ativo por um preço combinado, o *preço de exercício* $K$. Seu resultado depende do preço futuro, e por isso parece exigir uma opinião sobre as probabilidades de alta e de queda. Não exige.

Suponha que em um período o preço só possa ir a dois valores, $S^u$ ou $S^d$: o modelo binomial de um período (#emph[one-period binomial]). Uma posição com $h$ ações e uma opção vendida pode ser montada para valer o mesmo nos dois cenários. Se vale o mesmo, não tem risco, e deve render a taxa livre de risco. O número de ações por opção é a *razão de hedge* (#emph[hedge ratio]):
$ h = (c^u - c^d) / (S^u - S^d) $
em que $c^u$ e $c^d$ são os valores da opção em cada cenário. O valor hoje sai da igualdade
$ h S_0 - c_0 = (h S^u - c^u) / (1 + r) $

#exemplo("compra e venda sobre a mesma ação")[
Uma ação vale \$50. Em um ano valerá \$60 ou \$45. A taxa livre de risco é 4%. O preço de exercício é \$54.

*Opção de compra.* Resultados: 6 na alta, 0 na baixa. $h = (6 - 0)\/(60 - 45) = "0,40"$. A carteira comprada em 0,40 ação e vendida em uma opção vale $"0,40" times 60 - 6 = 18$ na alta e $"0,40" times 45 - 0 = 18$ na baixa. Seu valor hoje é $18\/"1,04" = "17,31"$. Logo
$ c_0 = "0,40" times 50 - "17,31" = "2,69" $

*Opção de venda* (#emph[put]). Resultados: 0 na alta, 9 na baixa. $h = (0 - 9)\/(60 - 45) = "−0,60"$. O sinal negativo indica que ação e opção de venda andam em sentidos opostos, e a carteira sem risco tem as *duas compradas*: $"0,60" times 60 + 0 = 36$ na alta e $"0,60" times 45 + 9 = 36$ na baixa. Hoje vale $36\/"1,04" = "34,62"$, e
$ p_0 = "34,62" - "0,60" times 50 = "4,62" $
]

#fig("01_metodos_quantitativos/figuras/m04_replicacao", [Carteira com 0,40 ação comprada e uma opção de compra vendida: 18 nos dois cenários. Por não ter risco, vale hoje 18 descontados à taxa livre de risco.])

O ponto surpreendente é que a probabilidade de alta *não aparece*. Ela já está embutida no preço da ação. Dois investidores que discordam sobre o futuro da empresa concordam sobre o valor da opção, desde que aceitem o preço de \$50 e os dois cenários. A apostila de Derivativos retoma o método com mais detalhe.

#prova[
- Desenhe a linha do tempo. A maior parte dos erros é de data, não de fórmula.
- Verifique se o dividendo dado é $D_0$ ou $D_1$, e se a taxa é anual com pagamentos mensais ou semestrais.
- Em dois estágios, o valor terminal é descontado pelo último ano da fase rápida.
- Taxa a termo: em curva crescente, a resposta precisa ser *maior* que a taxa longa. Alternativas menores podem ser eliminadas sem conta.
- Câmbio: a taxa da moeda do numerador da cotação vai no numerador da fórmula.
- Opção: descontar com taxa livre de risco, nunca com a taxa da ação, e não usar as probabilidades que o enunciado oferecer.
]

#calculadora[
Título de 6%: `4 [N] 5 [I/Y] 6 [PMT] 100 [FV] [CPT] [PV]` mostra −103,55. YTM: `3 [N] 97.3 [+/−] [PV] 5 [PMT] 100 [FV] [CPT] [I/Y]` mostra 6,01. Empréstimo: `240 [N] 0.5 [I/Y] 250000 [PV] 0 [FV] [CPT] [PMT]` mostra −1.791,08. Deixe P/Y = 1 (`[2nd] [P/Y] 1 [ENTER]`) e informe a taxa por período. Limpe antes com `[2nd] [CLR TVM]`. No cálculo da YTM, PV precisa ter sinal oposto ao de PMT e FV; sem isso, a calculadora acusa erro ou devolve uma taxa absurda.
]

#resumo[
- Valor é a soma dos fluxos descontados; os instrumentos diferem só no desenho dos fluxos e na taxa.
- Título com cupom é uma anuidade mais um título sem cupom; perpétuo é $"PMT"\/r$.
- Gordon usa $D_1$ e exige $r > g$; em dois estágios, some os dividendos da fase rápida ao valor terminal descontado.
- Do preço se extraem a YTM, na renda fixa, e $r = D_1\/"PV"_0 + g$ ou $g = r - D_1\/"PV"_0$, nas ações.
- O múltiplo projetado é a taxa de distribuição dividida por $(r - g)$.
- Fluxos iguais com risco igual têm o mesmo preço; caso contrário, há arbitragem.
- Taxas a termo são as taxas que se podem travar hoje a partir da curva à vista.
- No câmbio a termo, a moeda de juros maiores fica com desconto.
- A opção vale o custo de replicar seus resultados; a probabilidade de alta não entra na conta.
]

#questoes((
(q: [Um título sem cupom com valor de face de \$1.000 vence em oito anos. Com taxa exigida de 5,5% ao ano, capitalização anual, o preço é mais próximo de:],
 a: [\$651,60], b: [\$687,44], c: [\$694,44], r: "A",
 e: [$"1.000"\/"1,055"^8 = "651,60"$. B desconta por sete anos em vez de oito. C usa juros simples, $"1.000"\/(1 + 8 times "0,055")$.]),
(q: [Um título de cinco anos com face 100 paga cupom anual de 4,5%. Se o rendimento exigido é de 3,2%, o preço é mais próximo de:],
 a: [94,29], b: [100,00], c: [105,92], r: "C",
 e: [Cinco cupons de 4,5 e o principal, descontados a 3,2%, somam 105,92. O cupom supera o rendimento, logo o preço tem de estar acima da face, o que elimina A e B. A troca o cupom pelo rendimento. B só ocorreria com cupom igual ao rendimento.]),
(q: [Um empréstimo de \$180.000 será pago em 15 anos com parcelas mensais iguais. A taxa nominal é de 7,2% ao ano, com capitalização mensal. A parcela é mais próxima de:],
 a: [\$1.000,00], b: [\$1.638,08], c: [\$2.080,00], r: "B",
 e: [Taxa de 0,6% ao mês e 180 parcelas: $("0,006" times "180.000")\/(1 - "1,006"^(-180)) = "1.638,08"$. A só devolve o principal, $"180.000"\/180$, sem juros. C soma essa amortização aos juros do primeiro mês, \$1.080, e mantém o valor fixo, o que cobra juros sobre dívida já paga.]),
(q: [Uma ação preferencial sem vencimento paga dividendo fixo anual de \$4,20, o próximo daqui a um ano. Com taxa exigida de 7%, o valor da ação é mais próximo de:],
 a: [\$56,07], b: [\$60,00], c: [\$64,20], r: "B",
 e: [$"4,20"\/"0,07" = "60,00"$. A desconta esse valor por um ano adicional, sem necessidade, pois a fórmula já supõe o primeiro pagamento em um ano. C soma um dividendo imediato, que o enunciado não prevê.]),
(q: [Uma empresa acaba de pagar dividendo de \$2,40. Os dividendos devem crescer 5% ao ano indefinidamente e a taxa exigida é de 11%. O valor da ação é mais próximo de:],
 a: [\$22,91], b: [\$40,00], c: [\$42,00], r: "C",
 e: [$D_1 = "2,40" times "1,05" = "2,52"$ e $"2,52"\/("0,11" - "0,05") = "42,00"$. B usa o dividendo já pago, sem crescimento. A divide $D_1$ por $r$, o que ignora todo o crescimento posterior ao primeiro ano.]),
(q: [Uma ação custa \$36,00, deve pagar \$1,44 de dividendo no próximo ano e seus dividendos crescem 6% ao ano. O retorno exigido implícito é mais próximo de:],
 a: [4,00%], b: [10,00%], c: [10,24%], r: "B",
 e: [$"1,44"\/"36,00" + "6%" = "10%"$. A é só o rendimento de dividendos. C aplica o crescimento de novo a um dividendo que já é o do próximo ano.]),
(q: [Títulos sem cupom do governo rendem 4,0% ao ano para dois anos e 4,5% ao ano para três anos. A taxa a termo de um ano, daqui a dois anos, é mais próxima de:],
 a: [4,25%], b: [5,00%], c: [5,51%], r: "C",
 e: [$"1,045"^3\/"1,04"^2 - 1 = "5,51%"$. A é a média das duas taxas; em uma curva crescente, a taxa a termo tem de ficar acima da mais longa. B prolonga a curva com mais meio ponto, sem relação com a ausência de arbitragem.]),
(q: [O câmbio à vista é de 1,2500 unidade de moeda doméstica por unidade de moeda estrangeira. As taxas livres de risco de um ano são 3% na moeda doméstica e 6% na estrangeira, com capitalização anual. O câmbio a termo de um ano é mais próximo de:],
 a: [1,2146], b: [1,2500], c: [1,2864], r: "A",
 e: [$"1,2500" times "1,03"\/"1,06" = "1,2146"$. A moeda estrangeira, de juro maior, fica mais barata a termo. C inverte as taxas. B permitiria arbitragem: tomar emprestado a 3%, aplicar a 6% e voltar pelo mesmo câmbio.]),
(q: [Uma ação vale \$80 e em um ano valerá \$100 ou \$70. A taxa livre de risco é de 5%. Uma opção de compra de um ano com preço de exercício de \$85 vale hoje aproximadamente:],
 a: [\$5,00], b: [\$6,67], c: [\$7,14], r: "B",
 e: [$h = 15\/30 = "0,5"$; a carteira vale $"0,5" times 70 = 35$ nos dois cenários e $35\/"1,05" = "33,33"$ hoje; a opção vale $40 - "33,33" = "6,67"$. A deixa de descontar os 35. C supõe chance de 50% para cada cenário, $"7,50"\/"1,05"$, probabilidade que o enunciado não deu e que o método dispensa.]),
(q: [Duas estratégias sem risco geram fluxos idênticos nas mesmas datas, mas a primeira custa hoje menos que a segunda. A ação mais adequada para um arbitrador é:],
 a: [comprar a primeira e vender a segunda.], b: [vender a primeira e comprar a segunda.], c: [comprar as duas e esperar os preços convergirem.], r: "A",
 e: [Os fluxos futuros se anulam e a diferença de preço é ganha hoje, sem risco nem capital. B faz o oposto e garante uma perda. C exige capital e não elimina a posição nos fluxos, portanto não é arbitragem.]),
))
