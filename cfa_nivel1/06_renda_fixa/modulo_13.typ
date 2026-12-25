#import "../estilo.typ": *
== Módulo 13 --- Medidas de risco baseadas na curva e medidas empíricas

#objetivos[
- Explicar por que o rendimento até o vencimento deixa de servir como variável de risco quando há opções embutidas.
- Calcular duração e convexidade efetivas a partir de preços de modelo e usá-las para estimar variações de preço.
- Descrever como opções de resgate e de venda alteram a relação entre preço e juros em ambientes de taxas altas e baixas.
- Calcular o efeito de mudanças não paralelas da curva por meio de durações por taxa-chave.
- Contrastar a duração obtida por fórmula com a duração estimada em dados de mercado, sobretudo em períodos de estresse.
]

=== 13.1 Quando o rendimento até o vencimento não basta

As medidas dos Módulos 11 e 12 dependem de uma hipótese implícita: os fluxos do título são conhecidos e não mudam quando os juros mudam. Só assim faz sentido manter o numerador fixo e variar o rendimento no denominador. Títulos com *opções embutidas* (#emph[embedded options]) violam essa hipótese:

- O *título resgatável* (#emph[callable bond]) dá ao emissor o direito de recomprá-lo a um preço prefixado. Se os juros caem, o emissor resgata e se refinancia mais barato. O investidor deixa de receber os cupons restantes.
- O *título com opção de venda* (#emph[putable bond]) dá ao investidor o direito de devolvê-lo a um preço prefixado. Se os juros sobem, o investidor exerce e reaplica a taxas maiores.
- Os *títulos lastreados em hipotecas* (#emph[mortgage-backed securities]) embutem a opção de os mutuários pagarem antes do prazo, o que tende a ocorrer quando os juros caem.

Nesses casos, os fluxos futuros são *contingentes*: dependem do caminho dos juros. Não há um rendimento até o vencimento bem definido, pois não se sabe qual será o vencimento de fato. A saída é mudar a variável de risco. Em vez de perguntar quanto o preço varia com o rendimento do próprio título, pergunta-se quanto ele varia quando a *curva de referência* (#emph[benchmark yield curve]), em geral a de títulos públicos, se desloca. Um modelo de apreçamento de opções refaz os fluxos esperados em cada cenário.

=== 13.2 Duração e convexidade efetivas

#definicao("duração efetiva e convexidade efetiva")[
A *duração efetiva* (#emph[effective duration], EffDur) é a sensibilidade percentual do preço a um deslocamento paralelo da curva de referência:
$ "EffDur" = ("PV"_- - "PV"_+) / (2 times Delta "Curva" times "PV"_0) $
A *convexidade efetiva* (#emph[effective convexity], EffCon) mede a curvatura dessa mesma relação:
$ "EffCon" = ("PV"_- + "PV"_+ - 2 times "PV"_0) / ((Delta "Curva")^2 times "PV"_0) $
Os preços $"PV"_-$ e $"PV"_+$ vêm de um modelo de apreçamento reavaliado com a curva deslocada, mantido o spread do título.
]

As fórmulas parecem iguais às da duração e convexidade modificadas aproximadas. A diferença está no que é deslocado e no que se permite mudar:

#table(columns: (1.1fr, 1.4fr, 1.4fr), table.header([Aspecto], [Medidas baseadas no rendimento], [Medidas baseadas na curva]),
[Variável deslocada], [Rendimento do próprio título], [Curva de referência],
[Fluxos nos cenários], [Fixos], [Podem mudar com o exercício da opção],
[Origem dos preços], [Fórmula de valor presente], [Modelo de apreçamento com volatilidade de juros],
[Uso adequado], [Títulos sem opções], [Qualquer título; indispensável com opções],
[Nome], [Macaulay, modificada], [Efetiva, por taxa-chave],
)

Mesmo para um título sem opções, duração modificada e duração efetiva não são idênticas. Um deslocamento paralelo da curva ao par ou à vista não muda o rendimento do título exatamente na mesma quantidade, a menos que a curva seja plana. As diferenças costumam ser pequenas e crescem com a inclinação da curva, com o prazo e com o afastamento do preço em relação ao par.

#exemplo("medidas efetivas de um título resgatável")[
Um título fictício de 10 anos, com cupom anual de 5%, pode ser resgatado ao par em qualquer data de cupom a partir do terceiro ano. Um modelo de taxas em árvore binomial, com volatilidade de 18% e curva de referência plana em 4,00%, fornece:

#table(columns: (1.4fr, 1fr, 1fr, 1fr), table.header([Curva de referência], [3,75%], [4,00%], [4,25%]),
[Preço do título resgatável], [102,465], [101,358], [100,177],
)
$ "EffDur" = ("102,465" - "100,177") / (2 times "0,0025" times "101,358") = "2,288" / "0,50679" = "4,51" $
$ "EffCon" = ("102,465" + "100,177" - 2 times "101,358") / ("0,0025"^2 times "101,358") = -"0,074" / "0,00063349" approx -117 $

O título de mesmo prazo e cupom, sem opção, teria preço de 108,111, duração de 7,88 e convexidade de +77,5. A opção de resgate reduziu o preço em 6,75 (o valor da opção que o investidor vendeu ao emissor), encurtou a duração e tornou a convexidade *negativa*.
]

=== 13.3 Como as opções deformam a curva de preços

A @fig-p2-opcoes compara o título comum com versões que têm opção de resgate e opção de venda.

==== Título resgatável

O investidor detém um título comum e vendeu ao emissor uma opção de compra:
$ "PV"_"resgatável" = "PV"_"sem opção" - "Valor da opção de resgate" $

Com juros altos, o resgate é improvável, a opção vale pouco, e o título se comporta como um comum. Com juros baixos, o resgate é provável, e o preço fica comprimido: por que alguém pagaria muito acima de 100 por um título que pode ser recomprado a 100? Nessa região a duração efetiva encolhe e a *convexidade é negativa* (#emph[negative convexity]): o preço sobe cada vez menos quando os juros caem.

#fig("06_renda_fixa/figuras/p2_opcoes", [Preços de títulos de 10 anos com cupom de 5%, exercíveis ao par a partir do terceiro ano, segundo um modelo em árvore com volatilidade de 18%. A opção de resgate limita o ganho; a de venda limita a perda.], largura: 100%) <fig-p2-opcoes>

==== Título com opção de venda

O investidor detém um título comum e também uma opção de venda:
$ "PV"_"com opção de venda" = "PV"_"sem opção" + "Valor da opção de venda" $

Com juros baixos, a opção vale pouco. Com juros altos, o direito de devolver o título ao par sustenta o preço, e a duração efetiva encolhe. A convexidade continua positiva e pode até superar a do título comum na região em que o exercício se torna provável.

#table(columns: (1.1fr, 1fr, 1fr, 1fr), table.header([Duração efetiva], [Curva a 3%], [Curva a 5%], [Curva a 7%]),
[Sem opção], [8,03], [7,72], [7,42],
[Resgatável], [3,36], [5,65], [6,73],
[Com opção de venda], [7,37], [5,02], [3,34],
)

A tabela usa os mesmos títulos da figura. Em todas as colunas, *a opção reduz a duração efetiva*, seja do emissor, seja do investidor. O que muda é a região em que a redução é grande: juros baixos para o resgatável, juros altos para o que tem opção de venda.

#atencao[
Na faixa de juros em que o resgate é plausível, a duração efetiva de um título resgatável *aumenta* quando os juros sobem, ao contrário do que ocorre com um título comum. Só com juros muito altos, quando a opção quase não vale nada, os dois passam a se comportar da mesma forma. O investidor tem duração curta quando gostaria de tê-la longa (juros em queda) e longa quando gostaria de tê-la curta (juros em alta). É por esse desconforto que o resgatável paga rendimento maior.
]

=== 13.4 Estimando a variação do preço

A expressão é a mesma do Módulo 12, com a mudança da curva de referência no lugar da mudança do rendimento:
$ % Delta "PV"^"cheio" approx - "EffDur" times Delta "Curva" + 1 / 2 times "EffCon" times (Delta "Curva")^2 $

#exemplo("resgatável e título comum sob o mesmo choque")[
Partindo da curva em 4%, usamos as medidas já calculadas.

*Resgatável, queda de 100 bps.*
$ +"4,51" times "0,01" + 1 / 2 times (-117) times "0,01"^2 = +"4,51%" - "0,59%" = +"3,92%" $

*Resgatável, alta de 100 bps.*
$ -"4,51" times "0,01" + 1 / 2 times (-117) times "0,01"^2 = -"4,51%" - "0,59%" = -"5,10%" $

*Título comum, queda de 100 bps.*
$ +"7,88" times "0,01" + 1 / 2 times "77,5" times "0,01"^2 = +"7,88%" + "0,39%" = +"8,27%" $

O resgatável perde mais na alta do que ganha na queda, o oposto do título comum. Recalculando no modelo, as variações do resgatável seriam de +3,99% e −4,99%: a aproximação é razoável, mas, com opções, a curvatura muda depressa e convém usar choques pequenos.
]

#prova[
Se o enunciado menciona opção embutida, hipoteca com pagamento antecipado ou deslocamento da curva de referência, a resposta é duração *efetiva*. Convexidade negativa só é típica de títulos resgatáveis e hipotecários com juros baixos; nunca de título com opção de venda. Ao aplicar a fórmula com convexidade negativa, o ajuste é subtraído nos dois sentidos.
]

=== 13.5 Duração por taxa-chave

A duração efetiva resume em um número a exposição a um deslocamento *paralelo*. O exemplo dos halteres, no Módulo 12, mostrou que carteiras de mesma duração podem reagir de formas muito diferentes quando a curva se inclina. É preciso saber *em que ponto da curva* está o risco.

#definicao("duração por taxa-chave")[
A *duração por taxa-chave* (#emph[key rate duration], KRD, ou #emph[partial duration]) é a sensibilidade percentual do preço a uma mudança da taxa de referência em um único vencimento $k$, mantidas as demais:
$ "KeyRateDur"_k = - 1 / "PV" times (Delta "PV") / (Delta r_k) $
A soma das durações por taxa-chave é igual à duração efetiva:
$ sum_(k=1)^n "KeyRateDur"_k = "EffDur" $
]

A variação do preço para uma mudança qualquer da curva é aproximada pela soma dos efeitos de cada ponto:
$ % Delta "PV" approx - sum_(k=1)^n "KeyRateDur"_k times Delta r_k $

O risco de que a curva mude de forma, e não apenas de nível, é o *risco de forma* (#emph[shaping risk], ou #emph[yield curve risk]). Dois movimentos têm nome próprio: *inclinação* (#emph[steepening]), quando a diferença entre taxas longas e curtas aumenta, e *achatamento* (#emph[flattening]), quando diminui.

#exemplo("decompondo o risco de um título")[
Voltemos ao título de 4 anos com cupom de 5% do Módulo 9, de preço 101,0846, e adotemos como taxas-chave as próprias taxas à vista de 1 a 4 anos. Como cada fluxo depende de uma só taxa, a duração parcial é o prazo, vezes o peso do fluxo, dividido por $1 + z_k$.

#table(columns: (auto, 1fr, 1fr, 1fr, 1fr), table.header([Prazo], [Taxa à vista], [Valor presente], [KRD], [Contribuição no cenário]),
[1], [3,0000%], [4,8544], [0,0466], [+0,014%],
[2], [3,6109%], [4,6576], [0,0889], [+0,009%],
[3], [4,2344%], [4,4151], [0,1257], [−0,025%],
[4], [4,7661%], [87,1576], [3,2920], [−1,646%],
[Total], [], [101,0846], [3,5533], [−1,648%],
)

*Conferência da linha 4:* $4 times "87,1576" \/ "101,0846" \/ "1,047661" = "3,292"$.

*Cenário de inclinação:* as taxas de 1, 2, 3 e 4 anos mudam −30, −10, +20 e +50 bps. Para o prazo de 4 anos, $-"3,2920" times "0,0050" = -"1,646%"$. Somando as quatro parcelas, a queda estimada é de 1,65%; o recálculo exato dá 1,63%. Quase todo o risco está no último ponto, porque o título devolve o principal nessa data.
]

#exemplo("mesma duração, exposições diferentes")[
Duas carteiras têm duração efetiva de 5,00. A figura mostra como ela se distribui.

#fig("06_renda_fixa/figuras/p2_taxas_chave", [Durações por taxa-chave de duas carteiras fictícias com a mesma duração efetiva, de 5,00.]) <fig-p2-krd>

*Deslocamento paralelo de +25 bps:* as duas perdem $"5,00" times "0,25%" = "1,25%"$.

*Inclinação, com mudanças de −30, −10, +10 e +40 bps em 2, 5, 10 e 30 anos:*

Concentrada: $-("0,10" times -"0,30%" + "0,60" times -"0,10%" + "4,30" times "0,10%" + 0) = -"0,34%"$.

Em halteres: $-("0,90" times -"0,30%" + "0,60" times -"0,10%" + "0,50" times "0,10%" + "3,00" times "0,40%") = -"0,92%"$.

A carteira em halteres perde quase o triplo, porque 60% do seu risco está no ponto de 30 anos, o que mais subiu. Um gestor que teme a inclinação da curva reduziria a exposição nesse vértice sem alterar a duração total.
]

==== Durações parciais negativas

Quando as taxas-chave são taxas *ao par*, a duração parcial de alguns pontos pode ser negativa. O caso típico é o de títulos sem cupom ou de cupom muito baixo. Considere um título sem cupom de 2 anos, com taxas ao par de 3,00% e 3,60%, que vale 93,1514. Se apenas a taxa ao par de 1 ano sobe 10 bps, o primeiro fator de desconto cai. Para que o título ao par de 2 anos continue valendo 100, o segundo fator precisa *subir*. O título sem cupom passa a valer 93,1547, e sua duração parcial de 1 ano é $-"0,04"$, aproximadamente. A soma das parciais continua igual à duração efetiva.

=== 13.6 Duração analítica e duração empírica

Até aqui, toda duração veio de uma fórmula ou de um modelo. São *durações analíticas* (#emph[analytical durations]). Elas supõem, em geral, que a curva de referência muda enquanto o spread de crédito fica parado, isto é, que os dois são independentes. Em períodos normais, a hipótese é razoável, sobretudo para títulos de baixo risco.

#definicao("duração empírica")[
A *duração empírica* (#emph[empirical duration]) é estimada com dados históricos: mede-se, em geral por regressão, quanto os preços efetivamente variaram quando as taxas de referência mudaram. Ela incorpora qualquer relação que tenha existido entre taxas de referência e spreads no período.
]

O caso importante é o do *estresse de mercado*. Em uma fuga para a qualidade (#emph[flight to quality]), investidores vendem ativos arriscados e compram títulos públicos. As taxas públicas caem e os spreads de crédito sobem ao mesmo tempo. O rendimento de um título corporativo é a soma das duas parcelas, e a alta do spread neutraliza parte da queda da taxa de referência, ou toda ela.

#exemplo("um trimestre de estresse")[
A taxa pública cai 80 bps. Os três títulos abaixo são fictícios, e a convexidade é ignorada.

#table(columns: (1.3fr, 0.9fr, 1fr, 1fr, 1fr, 0.9fr), table.header([Título], [Duração analítica], [Mudança do spread], [Mudança do rendimento], [Variação do preço], [Duração empírica]),
[Público], [6,0], [0 bp], [−80 bps], [+4,80%], [6,0],
[Corporativo de grau de investimento], [6,0], [+55 bps], [−25 bps], [+1,50%], [1,9],
[Alto rendimento], [4,0], [+200 bps], [+120 bps], [−4,80%], [−6,0],
)

A duração empírica é a variação do preço dividida pela mudança da taxa *pública*, com sinal trocado. Para o corporativo: $-"1,50%" \/ (-"0,80%") = "1,9"$. O de alto rendimento perdeu valor enquanto os juros públicos caíam: sua duração empírica no trimestre foi negativa.
]

A lição prática é que duração analítica e empírica quase coincidem em títulos públicos e divergem tanto mais quanto maior o risco de crédito e a correlação negativa entre taxas de referência e spreads. Um gestor que protege uma carteira de alto rendimento vendendo títulos públicos com base na duração analítica venderá demais e poderá perder nas duas pontas: os títulos corporativos caem e os públicos sobem.

#table(columns: (1fr, 1.4fr, 1.4fr), table.header([Aspecto], [Analítica], [Empírica]),
[Origem], [Fórmula ou modelo], [Dados históricos de preços e taxas],
[Relação entre taxa e spread], [Supõe independência], [Captura a correlação observada],
[Ponto forte], [Disponível para qualquer título, a qualquer momento], [Reflete o comportamento real em cada regime de mercado],
[Limitação], [Pode enganar em crises, para títulos com risco de crédito], [Depende da amostra; relações passadas podem mudar],
)

#mercado[
Debêntures brasileiras com cláusula de resgate antecipado exigem o mesmo cuidado: o rendimento até o vencimento superestima o ganho possível quando os juros caem. Em momentos de resgates em fundos de crédito, os spreads locais também se abrem sem que a taxa básica mude, e a duração calculada por fórmula explica apenas parte da oscilação das cotas.
]

#resumo[
- Com opções embutidas, os fluxos mudam com os juros; o rendimento até o vencimento não é uma boa variável de risco.
- Duração e convexidade efetivas medem a reação do preço a deslocamentos paralelos da curva de referência, com preços de modelo.
- Resgatável: juros baixos comprimem o preço, encurtam a duração e geram convexidade negativa.
- Com opção de venda: juros altos sustentam o preço e encurtam a duração; a convexidade é positiva.
- Variação estimada: $-"EffDur" times Delta "Curva" + 1/2 times "EffCon" times (Delta "Curva")^2$.
- Durações por taxa-chave localizam o risco na curva, somam a duração efetiva e servem para mudanças de forma.
- Duração analítica vem de fórmula e supõe spread independente; a empírica vem de dados.
- No estresse, spreads sobem quando taxas públicas caem, e a duração empírica de títulos arriscados fica abaixo da analítica.
]

#questoes((
(q: [A duração modificada é inadequada para um título resgatável principalmente porque:],
 a: [os fluxos futuros dependem do nível dos juros.], b: [o emissor tem maior risco de crédito.], c: [o título paga cupons semestrais.], r: "A",
 e: [A possibilidade de resgate torna os fluxos contingentes, de modo que não há rendimento até o vencimento bem definido. B não é consequência da opção. C se resolve com a periodicidade correta e não invalida a medida.]),
(q: [Um modelo informa que um título com opção embutida vale 101,50. Com a curva de referência 25 bps mais baixa, valeria 102,10; com 25 bps a mais, 100,75. A duração efetiva é mais próxima de:],
 a: [1,33.], b: [2,66.], c: [5,32.], r: "B",
 e: [$("102,10" - "100,75") \/ (2 times "0,0025" times "101,50") = "1,35" \/ "0,5075" = "2,66"$. A divide por 2 duas vezes. C omite o 2 do denominador.]),
(q: [Com os preços da questão anterior (101,50; 102,10 com 25 bps a menos; 100,75 com 25 bps a mais), a convexidade efetiva é mais próxima de:],
 a: [−236.], b: [−59.], c: [+236.], r: "A",
 e: [$("102,10" + "100,75" - 203) \/ ("0,0025"^2 times "101,50") = -"0,15" \/ "0,000634375" = -236$. B usa $(2 Delta)^2$ no denominador. C ignora o sinal: a alta de 0,60 é menor do que a queda de 0,75, sinal claro de convexidade negativa.]),
(q: [Um título tem duração efetiva de 4,5 e convexidade efetiva de −150. Se a curva de referência cair 100 bps, a variação percentual estimada do preço é mais próxima de:],
 a: [+3,75%.], b: [+4,50%.], c: [+5,25%.], r: "A",
 e: [$"4,5" times "0,01" + 1/2 times (-150) times "0,01"^2 = "4,50%" - "0,75%" = "3,75%"$. B omite a convexidade. C soma o ajuste, como se a convexidade fosse positiva.]),
(q: [Uma carteira tem durações por taxa-chave de 0,5 (2 anos), 1,5 (5 anos) e 4,0 (10 anos). As taxas mudam +40, +20 e −10 bps, respectivamente. A variação percentual estimada do valor da carteira é mais próxima de:],
 a: [−1,00%.], b: [−0,10%.], c: [+0,10%.], r: "B",
 e: [$-("0,5" times "0,40%" + "1,5" times "0,20%" - "4,0" times "0,10%") = -("0,20%" + "0,30%" - "0,40%") = -"0,10%"$. A multiplica a duração total, 6,0, pela média simples das mudanças, 16,7 bps. C troca o sinal do resultado.]),
(q: [Os juros sobem bastante acima da taxa de cupom de um título com opção de venda ao par. Em comparação com um título idêntico sem opção, sua duração efetiva será mais provavelmente:],
 a: [igual, porque prazo e cupom são os mesmos.], b: [maior, porque o preço cai mais.], c: [menor, porque o exercício se torna provável.], r: "C",
 e: [O direito de devolver o título ao par sustenta o preço e aproxima o prazo efetivo. A ignora a opção. B inverte o efeito: é o título comum que cai mais.]),
(q: [Em um episódio de fuga para a qualidade, as taxas públicas caem e os spreads de crédito se ampliam. Em relação à duração analítica, a duração empírica de um título de alto rendimento é mais provavelmente:],
 a: [maior.], b: [igual.], c: [menor.], r: "C",
 e: [A alta do spread compensa a queda da taxa pública, e o preço reage pouco, ou até cai. A exigiria que spreads e taxas públicas andassem na mesma direção. B se aproxima do que ocorre com títulos públicos, sem spread relevante.]),
(q: [A soma das durações por taxa-chave de um título é igual à sua:],
 a: [duração de Macaulay.], b: [duração efetiva.], c: [convexidade efetiva.], r: "B",
 e: [Mover todas as taxas-chave na mesma magnitude equivale a um deslocamento paralelo da curva de referência, que é o que a duração efetiva mede. A é um prazo médio. C é uma medida de segunda ordem.]),
(q: [Um título corporativo tem duração efetiva de 5,0. A taxa de referência cai 60 bps e o spread do título aumenta 90 bps. Desprezando a convexidade, a variação percentual do preço é mais próxima de:],
 a: [−7,50%.], b: [−1,50%.], c: [+3,00%.], r: "B",
 e: [O rendimento muda $-60 + 90 = +30$ bps, e o preço, $-"5,0" times "0,30%" = -"1,50%"$. A soma as duas mudanças em valor absoluto. C considera somente a taxa de referência.]),
))
