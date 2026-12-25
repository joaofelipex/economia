#import "../estilo.typ": *
== Módulo 11 --- Duração baseada no rendimento: medidas e propriedades

#objetivos[
- Converter a duração de Macaulay em duração modificada e estimar com ela a variação percentual do preço.
- Obter uma duração modificada aproximada com três preços, sem conhecer cada fluxo.
- Traduzir a sensibilidade percentual em dinheiro por meio da duração monetária e do valor de um ponto-base.
- Prever como prazo, cupom, rendimento e tempo decorrido alteram o risco de taxa de juros, com atenção aos casos em que a intuição falha.
- Reconhecer a duração de títulos perpétuos, sem cupom e de taxa flutuante.
]

=== 11.1 Da média de prazos à sensibilidade de preço

No Módulo 10, a duração de Macaulay era um prazo. Neste, ela vira uma medida de sensibilidade. A ligação aparece quando se pergunta quanto muda o preço de um título, em porcentagem, para uma pequena mudança no seu próprio rendimento até o vencimento. Escrevendo o preço como soma de valores presentes e derivando em relação a $r$, cada parcela $"CF"_t (1 + r)^(-t)$ contribui com $-t times "CF"_t (1 + r)^(-t-1)$. Reunindo os termos e dividindo pelo preço,
$ (Delta "PV") / "PV" approx - "MacDur" / (1 + r) times Delta r $

O prazo médio dos fluxos reaparece porque cada fluxo é descontado tantas vezes quantos são os períodos até ele: quanto mais longe, mais vezes a mudança de taxa incide.

#definicao("duração modificada")[
A *duração modificada* (#emph[modified duration], ModDur) é a duração de Macaulay dividida por um mais o rendimento *por período*:
$ "ModDur" = "MacDur" / (1 + r) $
Ela estima a variação percentual do preço *cheio* para uma variação do rendimento anual:
$ % Delta "PV"^"cheio" approx - "AnnModDur" times Delta "rendimento" $
em que AnnModDur é a duração modificada anualizada. O sinal negativo registra que preço e rendimento andam em sentidos opostos.
]

As medidas deste módulo e do próximo chamam-se *baseadas no rendimento* (#emph[yield-based], ou #emph[yield durations]) porque a mudança considerada é a do rendimento até o vencimento do próprio título. No Módulo 13, a mudança será a da curva de referência.

#exemplo("duração modificada do título de 7 anos")[
O título da Vale Claro (7 anos, cupom anual de 5%, rendimento de 6%, preço de 94,4176) tem duração de Macaulay de 6,0444 anos.
$ "ModDur" = "6,0444" / "1,06" = "5,7023" $

*Se o rendimento sobe 50 bps,* a estimativa é $-"5,7023" times "0,0050" = -"2,851%"$. O preço recalculado a 6,50% é 91,7732, queda de 2,801%.

*Se o rendimento cai 50 bps,* a estimativa é $+"2,851%"$. O preço recalculado a 5,50% é 97,1585, alta de 2,903%.

A duração é uma boa aproximação para mudanças pequenas, mas comete erros sistemáticos: exagera a queda e subestima a alta. O Módulo 12 corrige isso com a convexidade.
]

#atencao[
Em um título semestral, divida por um mais o rendimento *semestral*, e não anual. Com duração de Macaulay de 1,7902 ano e rendimento de 5% em convenção semestral, a duração modificada é $"1,7902" \/ "1,025" = "1,7465"$, e não $"1,7902" \/ "1,05" = "1,7050"$.
]

=== 11.2 Duração modificada aproximada

Nem sempre se tem a lista de fluxos à mão. A inclinação da curva de preços pode ser medida diretamente: recalcula-se o preço com o rendimento um pouco menor e um pouco maior e toma-se a inclinação da reta que liga os dois pontos.

#definicao("duração modificada aproximada")[
Sejam $"PV"_0$ o preço cheio atual, $"PV"_-$ o preço quando o rendimento cai $Delta$ e $"PV"_+$ o preço quando ele sobe $Delta$. Então
$ "ApproxModDur" = ("PV"_- - "PV"_+) / (2 times Delta "rendimento" times "PV"_0) $
A duração de Macaulay aproximada é obtida multiplicando o resultado por $1 + r$.
]

O fator 2 aparece porque a distância total entre os dois rendimentos é o dobro de $Delta$. A subtração é feita na ordem que produz número positivo: o preço com rendimento menor é o maior.

#exemplo("aproximação com deslocamento de 5 bps")[
Para o título da Vale Claro:
- a 5,95%: $"PV"_- = "94,687300"$;
- a 6,00%: $"PV"_0 = "94,417619"$;
- a 6,05%: $"PV"_+ = "94,148902"$.
$ "ApproxModDur" = ("94,687300" - "94,148902") / (2 times "0,0005" times "94,417619") = "0,538398" / "0,094418" = "5,7023" $
O valor coincide com o exato até a quarta casa decimal. A duração de Macaulay aproximada é $"5,7023" times "1,06" = "6,0444"$.
]

#calculadora[
Use preços com pelo menos quatro casas decimais. Com $Delta$ de 5 bps, a diferença entre os preços é da ordem de meio ponto; arredondar para duas casas introduz erro relevante. Na BA II Plus: [2ND] [FORMAT] 9 [ENTER] mostra todas as casas. Depois de calcular o preço, basta alterar [I/Y] e pedir [CPT] [PV] novamente, pois os demais dados permanecem na memória.
]

=== 11.3 Do percentual ao dinheiro

Gestores e tesourarias precisam saber quanto dinheiro ganham ou perdem, sobretudo quando comparam posições de tamanhos diferentes ou montam proteções.

#definicao("duração monetária")[
A *duração monetária* (#emph[money duration], ou #emph[dollar duration]) é o produto da duração modificada anualizada pelo valor cheio da posição:
$ "MoneyDur" = "AnnModDur" times "PV"^"cheio" $
A variação em dinheiro é
$ Delta "PV"^"cheio" approx - "MoneyDur" times Delta "rendimento" $
Pode ser expressa por 100 de face ou para a posição inteira.
]

#definicao("valor de um ponto-base")[
O *valor de um ponto-base* (#emph[price value of a basis point], PVBP), também chamado de BPV, PV01 ou, nos Estados Unidos, DV01, é a variação do preço cheio para uma mudança de 1 bp no rendimento:
$ "PVBP" = ("PV"_- - "PV"_+) / 2 $
com $"PV"_-$ e $"PV"_+$ calculados com deslocamentos de 1 bp. Equivale, com ótima aproximação, a $"MoneyDur" times "0,0001"$.
]

#exemplo("uma posição de 20 milhões de face")[
Uma seguradora fictícia tem \$20.000.000 de valor de face do título da Vale Claro, em data de cupom.

*Valor de mercado:* $"20.000.000" times "0,94417619" = "18.883.524"$.

*Duração monetária:* $"18.883.524" times "5,702289" = "107.679.310"$, aproximadamente.

*Perda se o rendimento sobe 30 bps:* $"107.679.310" times "0,0030" = "323.038"$.

*PVBP por 100 de face:* os preços a 5,99% e a 6,01% diferem de 0,107679; a metade é 0,05384. Para a posição: $"0,0538397" \/ 100 times "20.000.000" = "10.768"$.

*Conferência:* $"107.679.310" times "0,0001" = "10.768"$.
]

#atencao[
A duração monetária usa o valor *de mercado cheio*, não o de face. Se a questão informa valor de face e preço por 100, multiplique os dois antes de aplicar a duração. Outro cuidado: multiplicar por 0,01 em vez de 0,0001 dá o efeito de 100 bps, cem vezes maior do que o PVBP.
]

=== 11.4 O que torna um título mais sensível

As propriedades abaixo consideram uma mudança por vez, mantendo o resto constante.

#table(columns: (1.2fr, 1fr, 2.1fr), table.header([Se aumenta...], [A duração], [Por quê]),
[Prazo até o vencimento], [Em geral aumenta], [O principal, fluxo de maior peso, fica mais distante. Há exceção em títulos longos com desconto],
[Taxa de cupom], [Diminui], [Mais valor chega cedo; o ponto de equilíbrio dos fluxos se aproxima de hoje],
[Rendimento até o vencimento], [Diminui], [Fluxos distantes perdem mais valor presente do que os próximos; seus pesos encolhem],
[Fração decorrida do período de cupom], [Diminui], [Todos os fluxos ficam mais próximos; no pagamento do cupom a duração dá um pequeno salto para cima],
)

A tabela seguinte quantifica as três primeiras linhas. Os valores são durações modificadas de títulos com cupom anual.

#table(columns: (auto, auto, 1fr, 1fr, 1fr, 1fr, 1fr), table.header([Rendimento], [Cupom], [2 anos], [5 anos], [10 anos], [20 anos], [30 anos]),
[3%], [0%], [1,94], [4,85], [9,71], [19,42], [29,13],
[3%], [5%], [1,90], [4,44], [8,03], [13,59], [17,72],
[5%], [0%], [1,90], [4,76], [9,52], [19,05], [28,57],
[5%], [2%], [1,89], [4,56], [8,59], [14,84], [18,77],
[5%], [5%], [1,86], [4,33], [7,72], [12,46], [15,37],
[5%], [9%], [1,83], [4,10], [7,05], [11,14], [13,86],
[8%], [0%], [1,85], [4,63], [9,26], [18,52], [27,78],
[8%], [5%], [1,81], [4,18], [7,26], [10,81], [12,19],
)

Leia por coluna e por linha. Com prazo de 2 anos, cupom e rendimento quase não importam: a duração está sempre perto de 1,9. Com 30 anos, passar de um cupom de 9% para zero dobra a sensibilidade. O cupom importa pouco no curto prazo e muito no longo.

==== A exceção dos títulos longos com desconto

É tentador concluir que mais prazo sempre significa mais duração. Vale para títulos sem cupom, ao par e com ágio. Para títulos com cupom *baixo em relação ao rendimento*, negociados com desconto, a duração cresce com o prazo, atinge um máximo e depois *diminui* lentamente.

A explicação está no limite. Quando o prazo tende ao infinito, qualquer título com cupom se torna uma perpetuidade, cuja duração de Macaulay é $(1 + r) \/ r$ e não depende do cupom. Um título com desconto se aproxima desse limite por cima. Como os cupons são pequenos, em prazos longos, porém finitos, o principal ainda pesa bastante e está muito distante, o que puxa a média dos prazos para além do limite. Só quando o prazo é tão longo que o valor presente do principal se torna desprezível a duração volta a cair em direção ao limite.

#exemplo("a duração que sobe e desce")[
Títulos com cupom anual de 2% e rendimento de 9% têm as seguintes durações de Macaulay:

#table(columns: (1.4fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), table.header([Prazo (anos)], [10], [20], [30], [50], [80], [Perpétuo]),
[MacDur], [8,79], [13,81], [15,12], [13,66], [12,34], [12,11],
)

O máximo ocorre em torno de 30 anos. O limite é $"1,09" \/ "0,09" = "12,11"$. Um gestor que trocasse o título de 30 anos pelo de 50 *reduziria* a duração.
]

#fig("06_renda_fixa/figuras/p2_duracao_prazo", [Duração de Macaulay em função do prazo, com rendimento de 9% e cupons anuais. Todos os títulos com cupom convergem para a duração da perpetuidade, mas o de cupom baixo a ultrapassa antes de convergir.]) <fig-p2-duracao>

A figura também mostra o caso do título sem cupom, em que a duração de Macaulay é o próprio prazo e a linha é reta. Ele não converge para o limite da perpetuidade, porque não tem cupons.

=== 11.5 Casos particulares

*Título sem cupom.* MacDur $= N - t \/ T$, e a duração modificada é esse valor dividido por $1 + r$. Para um mesmo prazo, é a maior duração possível entre títulos de cupom não negativo.

*Perpetuidade* (#emph[perpetual bond], ou #emph[consol]). Em uma data de cupom, MacDur $= (1 + r) \/ r$ e, portanto, ModDur $= 1 \/ r$. Uma perpetuidade com rendimento de 5% tem duração modificada de 20: o preço é o cupom dividido pela taxa, e uma alta de 5,00% para 5,05% reduz o preço em cerca de 1%.

*Título de taxa flutuante.* Se a margem cotada é igual à exigida, o preço volta ao par na próxima redefinição. Para efeito de taxa de referência, tudo se passa como se o título vencesse nessa data. Sua duração de Macaulay é a fração do período que falta:
$ "MacDur"_"flutuante" = (T - t) / T $
medida em períodos de cupom.

#exemplo("um flutuante de 10 anos com duração de quatro meses")[
Um flutuante semestral de 10 anos está a 60 dias da última redefinição, em um período de 180 dias. A duração de Macaulay é $(180 - 60) \/ 180 = "0,667"$ semestre, ou $"0,667" \/ 2 = "0,33"$ ano. Um prefixado do mesmo emissor e de mesmo prazo teria duração de vários anos. A sensibilidade ao *spread de crédito*, no entanto, continua a depender do prazo de 10 anos, porque a margem cotada não se ajusta.
]

=== 11.6 Escolhendo a medida

#table(columns: (1.1fr, 1fr, 1.8fr), table.header([Medida], [Unidade], [Responde à pergunta]),
[Macaulay], [Anos (ou períodos)], [Em que horizonte preço e reinvestimento se compensam?],
[Modificada], [% por 1 ponto percentual], [Quanto cai o preço, em %, se o rendimento subir 1 ponto percentual?],
[Monetária], [Dinheiro por unidade de rendimento], [Quanto dinheiro está em jogo na posição?],
[PVBP], [Dinheiro por ponto-base], [Quanto se ganha ou perde com 1 bp? Quantos títulos cobrem outra posição?],
)

As medidas são complementares. Uma posição pequena em títulos longos pode ter duração modificada alta e PVBP baixo. Para montar uma proteção, o gestor iguala o PVBP das duas pontas, e não a duração.

#mercado[
No Brasil, a Nota do Tesouro Nacional série B (NTN-B, ou Tesouro IPCA+ com juros semestrais) corrige o principal pelo IPCA e paga cupom real de 6% ao ano, em parcelas semestrais. Nos vencimentos longos, sua duração é bem menor do que o prazo, e mede a sensibilidade à taxa *real*. Já a Letra do Tesouro Nacional (LTN), sem cupom, tem duração de Macaulay igual ao prazo. O PVBP é conhecido nas mesas locais como DV01. Os princípios são os mesmos da prova; as convenções de 252 dias úteis não são cobradas.
]

#prova[
Fique atento a três detalhes. A duração modificada divide a de Macaulay por $1 + r$ *periódico*. Na fórmula aproximada, $Delta$ entra em decimal (25 bps = 0,0025) e multiplicado por 2. E a afirmação "duração sempre aumenta com o prazo" é falsa, por causa dos títulos longos com desconto; em geral, a questão usa a palavra "sempre" ou "mais provavelmente" para sinalizar a diferença. Entre dois títulos, o de maior risco costuma combinar *prazo mais longo, cupom menor e rendimento menor*.
]

#resumo[
- ModDur = MacDur dividida por $1 + r$, com $r$ por período; o resultado anualizado multiplica a variação do rendimento anual.
- A estimativa é $-"ModDur" times Delta "rendimento"$ sobre o preço cheio.
- A versão aproximada usa três preços e o divisor $2 times Delta times "PV"_0$.
- Duração monetária = ModDur × valor cheio da posição. PVBP é a variação em dinheiro para 1 bp.
- A duração cresce com o prazo (em geral) e diminui com cupom, rendimento e tempo decorrido no período.
- Títulos longos com desconto podem ter duração menor do que outros um pouco mais curtos.
- Título sem cupom: MacDur igual ao prazo. Perpetuidade: $(1 + r) \/ r$. Flutuante: tempo até a próxima redefinição.
]

#questoes((
(q: [Um título semestral tem duração de Macaulay anualizada de 7,80 anos e rendimento até o vencimento de 5,00% em convenção semestral. Sua duração modificada anualizada é mais próxima de:],
 a: [7,43.], b: [7,61.], c: [7,80.], r: "B",
 e: [$"7,80" \/ (1 + "0,05" \/ 2) = "7,61"$. A divide por 1,05, usando o rendimento anual em vez do periódico. C é a própria duração de Macaulay.]),
(q: [Um título vale 96,40 por 100 de face. Se o rendimento cai 10 bps, o preço sobe para 96,92; se sobe 10 bps, o preço cai para 95,89. A duração modificada aproximada é mais próxima de:],
 a: [2,67.], b: [5,34.], c: [10,68.], r: "B",
 e: [$("96,92" - "95,89") \/ (2 times "0,0010" times "96,40") = "1,03" \/ "0,1928" = "5,34"$. A divide duas vezes por 2. C esquece o fator 2 no denominador.]),
(q: [Um fundo tem \$10 milhões de valor de face de um título cotado a um preço cheio de 104 por 100. A duração modificada é 6,0. Se o rendimento subir 25 bps, a variação estimada do valor da posição é mais próxima de:],
 a: [−\$156.000.], b: [−\$150.000.], c: [−\$62.400.], r: "A",
 e: [Valor de mercado: \$10.400.000. Variação: $-"6,0" times "0,0025" times "10.400.000" = -"156.000"$. B aplica a duração ao valor de face. C calcula o efeito de 10 bps.]),
(q: [Os preços cheios de um título, por 100 de face, são 101,234 com rendimento 1 bp menor e 101,156 com rendimento 1 bp maior. O PVBP para uma posição de \$5 milhões de face é mais próximo de:],
 a: [\$1.950.], b: [\$3.900.], c: [\$19.500.], r: "A",
 e: [Por 100 de face: $("101,234" - "101,156") \/ 2 = "0,039"$. Para a posição: $"0,039" \/ 100 times "5.000.000" = "1.950"$. B não divide a diferença por 2. C erra a conversão por 100 de face, com uma casa a mais.]),
(q: [Os três títulos abaixo têm o mesmo rendimento até o vencimento. O de maior duração modificada é o de:],
 a: [prazo de 10 anos e cupom de 8%.], b: [prazo de 15 anos e cupom de 8%.], c: [prazo de 15 anos e cupom de 3%.], r: "C",
 e: [Entre os de mesmo prazo, o cupom menor alonga a duração, o que põe C acima de B. Entre os de mesmo cupom, o prazo maior a alonga nessa faixa de prazo, o que põe B acima de A.]),
(q: [Um analista afirma que, com cupom e rendimento constantes, um prazo maior sempre produz duração de Macaulay maior. A afirmação falha mais provavelmente para títulos:],
 a: [longos negociados com grande desconto.], b: [longos negociados com ágio.], c: [sem cupom.], r: "A",
 e: [Em títulos de cupom baixo e prazo muito longo, a duração atinge um máximo e depois cai em direção à da perpetuidade. Em B, a duração se aproxima do limite por baixo e sempre cresce. Em C, a duração de Macaulay é o próprio prazo.]),
(q: [O rendimento até o vencimento de um título prefixado sem opções aumenta. Mantido o resto, sua duração de Macaulay mais provavelmente:],
 a: [diminui, porque os fluxos distantes perdem peso relativo.], b: [não muda, porque prazo e cupom são os mesmos.], c: [aumenta, porque o preço fica mais sensível.], r: "A",
 e: [Um rendimento maior reduz mais o valor presente dos fluxos distantes, e o peso migra para os próximos. B esquece que os pesos dependem do rendimento. C inverte o efeito: a curva de preços fica menos inclinada em rendimentos altos.]),
(q: [Uma perpetuidade paga cupom anual e rende 8,00%. Na data de pagamento do cupom, sua duração de Macaulay é mais próxima de:],
 a: [8,00.], b: [12,50.], c: [13,50.], r: "C",
 e: [$"1,08" \/ "0,08" = "13,50"$. B é a duração modificada, $1 \/ "0,08"$. A confunde a taxa com um prazo.]),
(q: [Um título flutuante semestral de 5 anos, com margem cotada igual à exigida, está a 45 dias da última redefinição de cupom, em um período de 180 dias. Sua duração de Macaulay, em anos, é mais próxima de:],
 a: [0,13.], b: [0,38.], c: [0,75.], r: "B",
 e: [Falta $(180 - 45) \/ 180 = "0,75"$ semestre, ou 0,375 ano. A usa o tempo já decorrido (0,25 semestre). C esquece de converter semestres em anos.]),
))
