#import "../estilo.typ": *
== Módulo 10 --- Risco de taxa de juros e retorno

#objetivos[
- Separar o retorno de um título prefixado em cupons, juros sobre cupons reinvestidos e ganho ou perda de capital.
- Calcular o retorno realizado em um horizonte escolhido, com reinvestimento e venda a taxas diferentes da contratada.
- Explicar por que risco de preço e risco de reinvestimento atuam em sentidos contrários.
- Calcular a duração de Macaulay em uma data de cupom e entre datas de cupom, e interpretá-la como prazo médio ponderado.
- Usar o gap de duração para dizer se o investidor teme a alta ou a queda dos juros.
]

=== 10.1 De onde vem o retorno de um título

Quem compra um título prefixado e o mantém por algum tempo pode receber dinheiro de três fontes:

+ *Cupons e principal* nas datas prometidas. O recebimento integral depende de o emissor honrar os pagamentos.
+ *Juros sobre os cupons reinvestidos*. Cada cupom recebido antes do fim do horizonte volta ao mercado, à taxa que existir naquele dia.
+ *Ganho ou perda de capital* (#emph[capital gain or loss]) na venda antes do vencimento, se o rendimento de mercado na data da venda for diferente do rendimento contratado na compra.

O rendimento até o vencimento só será o retorno realizado se três condições valerem ao mesmo tempo: não há inadimplência; o título é mantido até o vencimento; e todos os cupons são reinvestidos ao próprio rendimento até o vencimento. A segunda condição pode ser relaxada: se o título for vendido antes, a um preço coerente com o mesmo rendimento, o retorno também será igual a ele. A terceira não admite exceção em títulos com cupom.

#definicao("retorno por horizonte")[
O *retorno por horizonte* (#emph[horizon yield], ou #emph[holding period return] anualizado) é a taxa interna de retorno entre o preço de compra e o valor total acumulado na data final, com $T$ em anos:
$ "retorno" = ("Valor acumulado na data final" / "Preço de compra")^(1 \/ T) - 1 $
O valor acumulado é a soma dos cupons, dos juros sobre eles e do preço de venda ou do resgate.
]

Neste módulo e nos dois seguintes usaremos o mesmo título fictício, da Companhia Vale Claro: *prazo de 7 anos, cupom anual de 5%, rendimento até o vencimento de 6%*. Seu preço é
$ "PV" = sum_(t=1)^7 5 / "1,06"^t + 100 / "1,06"^7 = "94,4176" $

#exemplo("as três fontes, com o título mantido até o vencimento")[
Suponha reinvestimento dos cupons a 6% durante os 7 anos.

*Cupons:* $7 times 5 = "35,00"$.

*Valor futuro dos cupons:* $5 times ("1,06"^7 - 1) / "0,06" = "41,9692"$. Portanto, os juros sobre cupons são $"41,9692" - "35,00" = "6,9692"$.

*Principal:* recebem-se 100 por um título que custou 94,4176; a diferença de 5,5824 é o desconto que se acumula ao longo do prazo.

*Retorno:* $ (("41,9692" + 100) / "94,4176")^(1 \/ 7) - 1 = "6,00%" $

O investidor obteve o rendimento contratado, mas 6,97 dos 47,55 de ganho total, cerca de 15%, dependeram da taxa de reinvestimento.
]

==== Juros não são ganho de capital

Um título comprado com desconto valoriza-se com a simples passagem do tempo, mesmo que as taxas não mudem. Esse aumento é *juro*, e não ganho de capital. O caminho de preço que mantém o rendimento original é a *trajetória de rendimento constante* (#emph[constant-yield price trajectory]), e o valor nessa trajetória é o *valor contábil* (#emph[carrying value]) do título. O ganho ou a perda de capital é a diferença entre o preço de venda e esse valor:
$ "Ganho de capital" = "Preço de venda" - "Valor na trajetória de rendimento constante" $

#exemplo("separando desconto acumulado de ganho de capital")[
O título da Vale Claro, comprado a 94,4176, é vendido após 2 anos. Restam 5 anos, e o rendimento de mercado caiu para 5%, de modo que o preço de venda é 100,00.

*Valor na trajetória:* título de 5 anos, cupom de 5%, rendimento original de 6%: 95,7876.

*Desconto acumulado (juro):* $"95,7876" - "94,4176" = "1,37"$.

*Ganho de capital:* $"100,00" - "95,7876" = "4,21"$.

A alta total de 5,58 no preço combina os dois efeitos. Só 4,21 se devem à queda dos juros.
]

=== 10.2 Dois riscos que se opõem

O *risco de taxa de juros* (#emph[interest rate risk]) do detentor de um título prefixado tem duas faces:

#table(columns: (1.2fr, 1.3fr, 1.3fr, 1.1fr), table.header([Risco], [Se os juros sobem], [Se os juros caem], [Pesa mais quando]),
[*Risco de preço de mercado* (#emph[market price risk])], [O preço de venda cai: perda], [O preço de venda sobe: ganho], [O horizonte é curto],
[*Risco de reinvestimento* (#emph[reinvestment risk])], [Os cupons rendem mais: ganho], [Os cupons rendem menos: perda], [O horizonte é longo],
)

Um título sem cupom mantido até o vencimento não tem nenhum dos dois. Um título com cupom vendido na semana seguinte tem apenas risco de preço. Um título com cupom mantido até o vencimento tem apenas risco de reinvestimento. Entre os extremos, os efeitos se compensam em parte, e existe um horizonte em que a compensação é quase perfeita.

#exemplo("nove retornos para um só título")[
Logo após a compra a 94,4176, e antes do primeiro cupom, os rendimentos de mercado passam de 6% para 5%, ou para 7%, ou ficam em 6%, e lá permanecem. Cupons são reinvestidos à nova taxa, e o título é vendido ao preço coerente com ela. Os retornos anualizados são:

#table(columns: (1.3fr, 1fr, 1fr, 1fr), table.header([Horizonte], [Juros a 5%], [Juros a 6%], [Juros a 7%]),
[2 anos], [8,06%], [6,00%], [4,01%],
[6 anos], [6,01%], [6,00%], [6,00%],
[7 anos (vencimento)], [5,87%], [6,00%], [6,14%],
)

*Detalhe da célula de 2 anos com juros a 7%.* Valor futuro dos cupons: $5 times "1,07" + 5 = "10,35"$. Preço de venda com 5 anos restantes e rendimento de 7%: 91,7996. Total: 102,1496. Retorno: $("102,1496" / "94,4176")^(1 \/ 2) - 1 = "4,01%"$.

*Detalhe da célula de 7 anos com juros a 7%.* Valor futuro dos cupons: 43,2701. Resgate: 100. Retorno: $("143,2701" / "94,4176")^(1 \/ 7) - 1 = "6,14%"$.

Com horizonte curto, o investidor lamenta a alta dos juros; com horizonte longo, ele a comemora. Em 6 anos, é quase indiferente.
]

A indiferença em torno de 6 anos não é coincidência. Ela corresponde à duração de Macaulay do título.

=== 10.3 Duração de Macaulay

#definicao("duração de Macaulay")[
A *duração de Macaulay* (#emph[Macaulay duration], MacDur) é a média ponderada dos prazos até o recebimento dos fluxos, em que o peso de cada prazo é a fração do preço cheio representada pelo valor presente do fluxo correspondente:
$ "MacDur" = sum_(t=1)^N t times ("CF"_t \/ (1 + r)^t) / "PV"^"cheio" $
em que $"CF"_t$ é o fluxo do período $t$ e $r$ é o rendimento por período. O resultado sai em *períodos*; divida pelo número de períodos por ano para anualizar.
]

#exemplo("cálculo em tabela para o título de 7 anos")[
#table(columns: (auto, auto, 1fr, 1fr, 1fr), table.header([$t$], [Fluxo], [Valor presente a 6%], [Peso], [$t$ × peso]),
[1], [5], [4,7170], [0,04996], [0,0500],
[2], [5], [4,4500], [0,04713], [0,0943],
[3], [5], [4,1981], [0,04446], [0,1334],
[4], [5], [3,9605], [0,04195], [0,1678],
[5], [5], [3,7363], [0,03957], [0,1979],
[6], [5], [3,5248], [0,03733], [0,2240],
[7], [105], [69,8310], [0,73960], [5,1772],
[Soma], [], [94,4176], [1,00000], [6,0444],
)
A duração de Macaulay é de 6,04 anos: menor do que os 7 anos do vencimento, porque cerca de 26% do valor chega antes.
]

Uma imagem útil é a de uma régua com pesos: cada fluxo é um peso, colocado na sua data, proporcional ao seu valor presente. A duração de Macaulay é o ponto em que a régua se equilibra. Cupons maiores põem peso à esquerda e deslocam o equilíbrio para perto de hoje. Um título sem cupom tem um único peso, no vencimento, e sua duração de Macaulay é igual ao prazo.

==== Fórmula fechada

Quando se conhecem cupom, rendimento e prazo, a soma pode ser substituída por
$ "MacDur" = (1 + r) / r - (1 + r + N times (c - r)) / (c times [(1 + r)^N - 1] + r) - t / T $
em que $c$ é a taxa de cupom por período, $r$ é o rendimento por período, $N$ é o número de períodos do início do período de cupom corrente até o vencimento e $t \/ T$ é a fração já decorrida desse período. Para o título de 7 anos, com $t \/ T = 0$,
$ "MacDur" = "1,06" / "0,06" - ("1,06" + 7 times ("0,05" - "0,06")) / ("0,05" times ("1,06"^7 - 1) + "0,06") = "17,6667" - "11,6222" = "6,0444" $

==== Entre datas de cupom

Se já passou parte do período, cada fluxo está mais perto, na mesma proporção. A duração de Macaulay simplesmente diminui da fração decorrida: é o que faz o termo $t \/ T$.

#exemplo("título semestral, 45 dias depois do cupom")[
Um título paga 6% ao ano em cupons semestrais (3 por semestre), tem quatro cupons a receber, rende 5% ao ano em convenção semestral (2,5% por período) e foi liquidado 45 dias após o último cupom, em um período de 180 dias. A fração decorrida é $45 \/ 180 = "0,25"$.

#table(columns: (auto, auto, auto, 1fr, 1fr), table.header([Períodos até o fluxo], [Fluxo], [Valor presente], [Peso], [Períodos × peso]),
[0,75], [3], [2,9450], [0,02873], [0,0215],
[1,75], [3], [2,8731], [0,02803], [0,0490],
[2,75], [3], [2,8030], [0,02734], [0,0752],
[3,75], [103], [93,8907], [0,91590], [3,4346],
[Soma], [], [102,5119], [1,00000], [3,5804],
)

A duração é de 3,5804 semestres, ou $"3,5804" \/ 2 = "1,79"$ ano. Pelo atalho: no início do período a duração era 3,8304 semestres, e $"3,8304" - "0,25" = "3,5804"$.
]

#atencao[
Os pesos usam o preço *cheio* (#emph[full price]), pois a soma dos valores presentes inclui os juros acumulados. Subtraia $t \/ T$ em *períodos*, antes de dividir por 2. Subtrair 0,25 do valor já anualizado é um erro frequente.
]

Entre dois cupons, portanto, a duração cai um dia a cada dia. Quando o cupom é pago, sai da régua o peso mais próximo de hoje, e a duração sobe um pouco. O gráfico da duração ao longo da vida do título tem o formato de dentes de serra com tendência de queda.

=== 10.4 Duração, horizonte e gap

A duração de Macaulay tem agora dois significados. O primeiro é aritmético: prazo médio dos fluxos. O segundo é econômico.

#proposicao("horizonte de compensação")[
Para uma mudança única do rendimento, ocorrida logo após a compra e antes do primeiro cupom, a duração de Macaulay indica o horizonte em que a perda (ou o ganho) de preço é compensada, aproximadamente, pelo ganho (ou perda) de reinvestimento. Nesse horizonte, o retorno realizado fica muito próximo do rendimento contratado.
]

A @fig-p2-horizonte mostra a compensação com o título de 7 anos. As linhas de juros em queda e em alta se cruzam junto dos 6 anos.

#fig("06_renda_fixa/figuras/p2_horizonte", [Retorno anualizado do título de 7 anos em função do horizonte, após uma mudança única dos juros para 5% ou 7%. As curvas se encontram perto da duração de Macaulay, de 6,04 anos.]) <fig-p2-horizonte>

#definicao("gap de duração")[
O *gap de duração* (#emph[duration gap]) de um investimento é
$ "Gap de duração" = "Duração de Macaulay" - "Horizonte de investimento" $
]

#table(columns: (1fr, 1.2fr, 1.3fr, 1.2fr), table.header([Gap], [Relação], [Risco dominante], [O investidor teme]),
[Positivo], [MacDur > horizonte], [Preço], [Alta dos juros],
[Zero], [MacDur = horizonte], [Os dois se compensam], [Nem alta nem queda moderadas],
[Negativo], [MacDur < horizonte], [Reinvestimento], [Queda dos juros],
)

#exemplo("um fundo de bolsas de estudo")[
A fictícia Fundação Horizonte Norte precisará de recursos em 6 anos. O gestor compara três títulos de mesmo emissor e rendimento parecido: X, com duração de Macaulay de 2,8; Y, o título da Vale Claro, com 6,04; e Z, com 11,5.

*X:* gap de $"2,8" - 6 = -"3,2"$. O título vence antes, ou devolve dinheiro cedo demais; a fundação terá de reinvestir várias vezes e sofre se os juros caírem.

*Y:* gap de $+"0,04"$. A meta fica quase protegida contra uma mudança única e paralela dos juros.

*Z:* gap de $+"5,5"$. Será preciso vender um título longo daqui a 6 anos; uma alta dos juros reduz o valor disponível.

O gestor que quer segurança escolhe Y. O que tem opinião firme de que os juros vão cair pode preferir Z, sabendo que assume risco de preço.
]

O gap muda com o tempo. Passado um ano, o horizonte diminui um ano, mas a duração do título com cupom diminui menos do que isso, porque o pagamento de cupons a empurra para cima. Uma estratégia de casamento precisa ser reequilibrada, assunto que o curso retoma em níveis posteriores. Além disso, a compensação só é quase exata para mudanças pequenas, únicas e iguais em toda a curva.

#prova[
Questões de horizonte seguem um roteiro. Compare a duração de Macaulay com o horizonte. Se a duração é maior, a alta dos juros prejudica; se é menor, a queda prejudica. Use a duração de *Macaulay*, não a modificada. Em contas de retorno, separe com cuidado: a taxa de reinvestimento afeta os cupons, e o rendimento na data da venda afeta o preço. Se o título é mantido até o vencimento, não há ganho de capital, por mais que os juros tenham mudado no caminho.
]

#calculadora[
Retorno por horizonte em duas etapas. Etapa 1, valor futuro dos cupons: 2 [N], 7 [I/Y], 0 [PV], 5 [+/−] [PMT], [CPT] [FV] = 10.35. Etapa 2, preço de venda: 5 [N], 7 [I/Y], 5 [PMT], 100 [FV], [CPT] [PV] = −91.80. Some e calcule o retorno: 2 [N], 94.4176 [+/−] [PV], 0 [PMT], 102.1496 [FV], [CPT] [I/Y] = 4.01.
]

#resumo[
- O retorno tem três fontes: cupons e principal, juros sobre cupons reinvestidos e ganho ou perda de capital.
- O rendimento até o vencimento só se realiza com pagamento integral e taxas de reinvestimento e de venda iguais a ele.
- Ganho de capital mede-se contra a trajetória de rendimento constante, não contra o preço de compra.
- Juros em alta reduzem o preço e aumentam a renda de reinvestimento; juros em queda fazem o contrário.
- A duração de Macaulay é o prazo médio dos fluxos, ponderado pelo valor presente; em um título sem cupom, é igual ao prazo.
- Entre datas de cupom, ela diminui da fração $t \/ T$ do período.
- No horizonte igual à duração de Macaulay, risco de preço e de reinvestimento quase se anulam.
- Gap = duração de Macaulay − horizonte. Positivo: teme-se a alta dos juros. Negativo: teme-se a queda.
]

#questoes((
(q: [Um investidor compra um título prefixado com cupom e o mantém até o vencimento. O emissor paga tudo em dia. O retorno anualizado do investidor será igual ao rendimento até o vencimento da compra se os cupons forem reinvestidos:],
 a: [à taxa de cupom.], b: [às taxas de mercado vigentes em cada data.], c: [ao rendimento até o vencimento da compra.], r: "C",
 e: [O rendimento até o vencimento supõe reinvestimento a essa mesma taxa. A só coincidiria se o título fosse comprado ao par. B descreve o que ocorre na prática e, em geral, gera retorno diferente do contratado.]),
(q: [Um título de 4 anos com cupom anual de 6% é comprado ao par. Imediatamente depois, os juros caem para 4% e lá permanecem. Se o título é mantido até o vencimento e os cupons são reinvestidos a 4%, o retorno anualizado é mais próximo de:],
 a: [5,00%.], b: [5,84%.], c: [6,00%.], r: "B",
 e: [Valor futuro dos cupons: $6 times ("1,04"^4 - 1) \/ "0,04" = "25,48"$. Retorno: $("125,48" \/ 100)^(1 \/ 4) - 1 = "5,84%"$. A é a média simples entre 4% e 6%, mas só os cupons, e não o principal, são afetados pela nova taxa. C ignora a queda na taxa de reinvestimento.]),
(q: [Um título de 3 anos paga cupom anual de 4% e tem rendimento até o vencimento de 5%. Sua duração de Macaulay, em anos, é mais próxima de:],
 a: [2,75.], b: [2,88.], c: [3,00.], r: "B",
 e: [Valores presentes: 3,8095, 3,6281 e 89,8391; preço de 97,2768. Soma de prazo vezes valor presente: 280,583; dividindo pelo preço, 2,884. A divide esse resultado por 1,05 e obtém a duração modificada. C é o prazo até o vencimento, que só vale para título sem cupom.]),
(q: [Um investidor com horizonte de 9 anos compra um título com duração de Macaulay de 6,5 anos. O gap de duração e a principal preocupação do investidor são, respectivamente:],
 a: [−2,5 e queda dos juros.], b: [−2,5 e alta dos juros.], c: [+2,5 e alta dos juros.], r: "A",
 e: [Gap $= "6,5" - 9 = -"2,5"$. Com horizonte maior que a duração, domina o risco de reinvestimento, que machuca quando os juros caem. B acerta o sinal e erra o risco. C inverte a subtração.]),
(q: [Um título foi comprado com desconto, a um rendimento de 6%, e vendido três anos depois, antes do vencimento, também a um rendimento de 6%. O preço de venda superou o de compra. A diferença de preço é mais adequadamente classificada como:],
 a: [ganho de capital.], b: [juros sobre cupons reinvestidos.], c: [juro acumulado do desconto.], r: "C",
 e: [Sem mudança no rendimento, o título percorreu a trajetória de rendimento constante, e a valorização é o desconto que se transforma em juro. A exigiria venda a rendimento inferior a 6%. B vem do reinvestimento dos cupons, não do preço do título.]),
(q: [Um título sem cupom de 5 anos foi comprado a um rendimento anual de 4,00% e vendido 2 anos depois a um rendimento de 3,50%. O ganho de capital por 100 de face é mais próximo de:],
 a: [1,29.], b: [6,71.], c: [8,00.], r: "A",
 e: [Preço de venda: $100 / "1,035"^3 = "90,19"$. Valor na trajetória: $100 / "1,04"^3 = "88,90"$. Ganho de capital: 1,29. B é o juro acumulado, $"88,90" - "82,19"$. C é a variação total de preço, que mistura os dois componentes.]),
(q: [Um título semestral tinha duração de Macaulay de 8,40 semestres na data do último cupom. Passaram-se 60 dias de um período de cupom de 180 dias e o rendimento não mudou. A duração de Macaulay anualizada é mais próxima de:],
 a: [3,87.], b: [4,03.], c: [4,20.], r: "B",
 e: [$("8,40" - 60 \/ 180) \/ 2 = "4,03"$ anos. A subtrai 0,333 depois de anualizar ($"4,20" - "0,33"$). C ignora o tempo decorrido.]),
(q: [Um investidor compra um título com cupom cuja duração de Macaulay é maior do que o seu horizonte. Logo após a compra, os juros sobem e ficam no novo nível. Em relação ao rendimento até o vencimento da compra, o retorno por horizonte será mais provavelmente:],
 a: [inferior.], b: [igual.], c: [superior.], r: "A",
 e: [Com horizonte curto em relação à duração, a perda na venda supera o ganho de reinvestimento. B exigiria horizonte próximo da duração de Macaulay. C ocorreria com horizonte maior do que a duração.]),
(q: [Um título de 10 anos com cupom anual de 5% é comprado ao par. Um ano depois, logo após receber o cupom, o investidor vende o título a um rendimento de 5,50%. O retorno no período é mais próximo de:],
 a: [−3,48%.], b: [1,23%.], c: [1,52%.], r: "C",
 e: [Preço com 9 anos restantes a 5,50%: 96,52. Retorno: $("96,52" + 5) \/ 100 - 1 = "1,52%"$. A considera apenas a variação de preço e esquece o cupom. B calcula o preço como se ainda restassem 10 anos (96,23), sem notar que o prazo encurtou.]),
))
