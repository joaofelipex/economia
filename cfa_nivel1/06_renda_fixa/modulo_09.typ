#import "../estilo.typ": *
== Módulo 9 --- A estrutura a termo: curvas à vista, ao par e a termo

#objetivos[
- Definir taxa à vista e explicar por que ela é a taxa correta para descontar um fluxo único de determinada data.
- Apreçar um título com uma taxa à vista para cada fluxo e relacionar o resultado ao rendimento até o vencimento.
- Obter taxas ao par a partir da curva à vista e, no sentido inverso, extrair taxas à vista de títulos negociados ao par.
- Calcular taxas a termo implícitas, reconstruir taxas à vista a partir delas e usá-las para apreçar um título.
- Ler a notação de taxas a termo sem ambiguidade.
- Comparar o nível e a inclinação das três curvas em ambientes de curva crescente, decrescente e plana.
]

=== 9.1 O que uma curva de juros precisa manter constante

A *estrutura a termo das taxas de juros* (#emph[term structure of interest rates]) descreve como a taxa varia com o prazo. Para que a comparação isole o prazo, todo o resto deve ser igual: mesma moeda, mesmo risco de crédito, mesma liquidez, mesmo tratamento tributário, mesma periodicidade e ausência de opções embutidas. Títulos públicos de um emissor soberano são a aproximação mais usada, porque compartilham emissor e moeda.

Mesmo entre títulos públicos, os rendimentos até o vencimento não formam uma curva perfeita. O rendimento de um título com cupom é uma média complexa das taxas de várias datas. Dois títulos de 10 anos com cupons diferentes podem ter rendimentos diferentes sem que haja erro de preço, apenas porque distribuem os pagamentos de modo distinto no tempo. A curva que elimina essa ambiguidade é a de títulos sem cupom.

#definicao("taxa à vista e curva à vista")[
A *taxa à vista* (#emph[spot rate]) de prazo $t$, $z_t$, é o rendimento até o vencimento de um título sem cupom que paga um único fluxo em $t$. A sequência $z_1, z_2, ..., z_N$ é a *curva à vista* (#emph[spot curve]), também chamada de curva zero ou de curva de cupom zero (#emph[zero curve], #emph[strip curve]).
]

Associado a cada taxa à vista há um *fator de desconto* (#emph[discount factor]), o preço hoje de uma unidade monetária em $t$:
$ "DF"_t = 1 / (1 + z_t)^t $

Fatores de desconto são preços de mercado; taxas são apenas maneiras de expressá-los. As três curvas deste módulo, à vista, ao par e a termo, são três leituras do mesmo conjunto de fatores. Quem conhece uma conhece as outras.

=== 9.2 Preço de um título pelas taxas à vista

Um título com cupom é uma carteira de títulos sem cupom. O fluxo do primeiro ano deve ser descontado à taxa de um ano, o do segundo ano à taxa de dois anos, e assim por diante:
$ "PV" = "PMT" / (1 + z_1)^1 + "PMT" / (1 + z_2)^2 + dots.c + ("PMT" + "FV") / (1 + z_N)^N $

O preço assim calculado é o *preço sem arbitragem* (#emph[no-arbitrage price]). Se o título fosse negociado abaixo dele, alguém compraria o título, venderia separadamente cada fluxo pelo valor da curva e ficaria com a diferença; se fosse negociado acima, faria a operação inversa.

Ao longo do módulo usaremos uma curva fictícia, com pagamentos anuais:

#table(columns: (auto, 1fr, 1fr, 1fr, 1.2fr), table.header([Prazo (anos)], [Taxa ao par], [Taxa à vista], [Fator de desconto], [Taxa a termo de 1 ano]),
[1], [3,000%], [3,0000%], [0,970874], [3,000% (0y1y)],
[2], [3,600%], [3,6109%], [0,931514], [4,225% (1y1y)],
[3], [4,200%], [4,2344%], [0,883013], [5,493% (2y1y)],
[4], [4,700%], [4,7661%], [0,830073], [6,378% (3y1y)],
)

#exemplo("preço e rendimento de um título de 4 anos")[
Um título de 4 anos paga cupom anual de 5%. Pelas taxas à vista da tabela,
$ "PV" = 5 / "1,030000"^1 + 5 / "1,036109"^2 + 5 / "1,042344"^3 + 105 / "1,047661"^4 $
$ "PV" = "4,8544" + "4,6576" + "4,4151" + "87,1576" = "101,08" $

O *rendimento até o vencimento* é a taxa única que produz o mesmo preço: 4,696%. Ele fica entre a menor e a maior taxa à vista, e muito mais perto da taxa de 4 anos, pois é lá que está quase todo o valor. O rendimento é uma *consequência* do preço, e não a causa.
]

#atencao[
Descontar todos os fluxos pela taxa à vista do vencimento (4,7661%) daria um preço menor do que o correto, porque os cupons intermediários seriam descontados a uma taxa alta demais. O erro é pequeno em curvas quase planas e grande em curvas inclinadas.
]

=== 9.3 Taxas ao par

#definicao("taxa ao par e curva ao par")[
A *taxa ao par* (#emph[par rate]) de prazo $N$ é a taxa de cupom que faz um título de prazo $N$ valer exatamente o par, quando seus fluxos são descontados pela curva à vista. A *curva ao par* (#emph[par curve]) reúne essas taxas para todos os prazos. Como o preço é o par, cupom e rendimento coincidem.
]

Para um valor de face de 100, a condição é
$ 100 = "PMT" times ("DF"_1 + "DF"_2 + dots.c + "DF"_N) + 100 times "DF"_N $
e, isolando o cupom,
$ "PMT" = 100 times (1 - "DF"_N) / ("DF"_1 + "DF"_2 + dots.c + "DF"_N) $

A interpretação é útil. O numerador é o valor que se perde por esperar $N$ períodos pelo principal. O denominador é o valor presente de receber uma unidade por período. O cupom ao par é o pagamento periódico que compensa exatamente a espera.

#exemplo("taxa ao par de 3 anos")[
Com os fatores de desconto da tabela,
$ "PMT" = 100 times (1 - "0,883013") / ("0,970874" + "0,931514" + "0,883013") = 100 times "0,116987" / "2,785401" = "4,20" $
A taxa ao par de 3 anos é 4,20%, ligeiramente inferior à taxa à vista de 4,2344%. A diferença existe porque o título ao par recebe parte dos fluxos nos anos 1 e 2, a taxas menores.
]

==== O caminho inverso: extração recursiva

No mercado observam-se títulos com cupom, sobretudo os recém-emitidos, que negociam perto do par. A curva à vista é então extraída por *extração recursiva* (#emph[bootstrapping]): usa-se a taxa de um ano para resolver a de dois, as duas primeiras para resolver a de três, e assim em diante. Cada etapa tem uma única incógnita.

#exemplo("extração recursiva de três taxas à vista")[
São conhecidos três títulos ao par, com cupons anuais: 3,00% em 1 ano, 3,60% em 2 anos e 4,20% em 3 anos.

*Ano 1.* O título de 1 ano já é um título sem cupom: $z_1 = "3,00%"$ e $"DF"_1 = 1 / "1,03" = "0,970874"$.

*Ano 2.* $ 100 = "3,60" / "1,03" + "103,60" / (1 + z_2)^2 $
O primeiro termo vale 3,4951. Resta $"96,5049" = "103,60" \/ (1 + z_2)^2$, de onde $(1 + z_2)^2 = "1,073521"$ e $z_2 = "3,6109%"$.

*Ano 3.* $ 100 = "4,20" / "1,03" + "4,20" / "1,036109"^2 + "104,20" / (1 + z_3)^3 $
Os dois primeiros termos valem 4,0777 e 3,9124. Resta $"92,0100" = "104,20" \/ (1 + z_3)^3$, de onde $(1 + z_3)^3 = "1,132486"$ e $z_3 = "4,2344%"$.
]

#calculadora[
Para achar $z_3$ no exemplo: 104.20 [÷] 92.01 [=] [$y^x$] 3 [1/x] [=] [−] 1 [=]. Guarde os fatores intermediários nas memórias ([STO] 1, [STO] 2) em vez de redigitar valores arredondados; em uma cadeia recursiva, o erro de arredondamento se acumula.
]

=== 9.4 Taxas a termo

#definicao("taxa a termo implícita")[
A *taxa a termo* (#emph[forward rate]) é a taxa de juros, definida hoje, para um empréstimo que começa em uma data futura. A *taxa a termo implícita* (#emph[implied forward rate], IFR) é a que torna equivalentes duas estratégias: investir até o prazo longo, ou investir até o prazo curto e reinvestir à taxa a termo.
]

==== A notação

Na notação usual de mercado, *AyBy* indica um empréstimo que começa em A anos e dura B anos. O primeiro número é a *data de início*; o segundo é o *prazo* da taxa, não a data de fim.

#table(columns: (auto, 1fr, auto, auto, 1.1fr), table.header([Símbolo], [Leitura], [Início], [Fim], [Taxas à vista usadas]),
[0y1y], [Taxa à vista de 1 ano], [0], [1], [$z_1$],
[1y1y], [Taxa de 1 ano, daqui a 1 ano], [1], [2], [$z_1$ e $z_2$],
[2y1y], [Taxa de 1 ano, daqui a 2 anos], [2], [3], [$z_2$ e $z_3$],
[1y2y], [Taxa de 2 anos, daqui a 1 ano], [1], [3], [$z_1$ e $z_3$],
[2y2y], [Taxa de 2 anos, daqui a 2 anos], [2], [4], [$z_2$ e $z_4$],
[3m6m], [Taxa de 6 meses, daqui a 3 meses], [3 meses], [9 meses], [3 e 9 meses],
)

Outros autores escrevem $f_("2,1")$ ou "taxa a termo de 1 ano daqui a 2 anos" (#emph[one-year forward rate two years from now]). A lógica é a mesma, e sempre vale conferir na definição da questão o que cada índice significa.

#proposicao("relação entre taxas à vista e a termo")[
Sejam A e B, com B maior que A, dois prazos em períodos. Então
$ (1 + z_A)^A times (1 + "IFR"_(A,B-A))^(B-A) = (1 + z_B)^B $
em que $"IFR"_(A,B-A)$ começa em A e dura B − A períodos. Se essa igualdade falhasse, seria possível tomar emprestado por um caminho e aplicar pelo outro com lucro certo.
]

#exemplo("três taxas a termo")[
*2y1y.* Usa $z_2$ e $z_3$:
$ "IFR"_("2,1") = "1,042344"^3 / "1,036109"^2 - 1 = "1,132486" / "1,073521" - 1 = "5,493%" $

*1y2y.* Usa $z_1$ e $z_3$. O intervalo tem 2 anos, logo é preciso extrair a raiz quadrada:
$ "IFR"_("1,2") = ("1,042344"^3 / "1,030000"^1)^(1 \/ 2) - 1 = "4,857%" $

*2y2y.* Usa $z_2$ e $z_4$:
$ "IFR"_("2,2") = ("1,047661"^4 / "1,036109"^2)^(1 \/ 2) - 1 = "5,934%" $

*Conferência.* A taxa 1y2y deve ser a média geométrica de 1y1y e 2y1y: $("1,04225" times "1,05493")^("0,5") - 1 = "4,857%"$.
]

#atencao[
Para uma estimativa rápida, use a média simples: $"IFR"_("2,1") approx 3 times "4,2344%" - 2 times "3,6109%" = "5,48%"$. A aproximação é boa para eliminar alternativas, desde que as taxas não sejam muito altas. Dois erros comuns são esquecer a raiz quando o prazo da taxa a termo é maior que 1 e ler 2y3y como período do ano 2 ao ano 3; 2y3y vai do ano 2 ao ano 5.
]

==== Taxas com periodicidade semestral

Quando as taxas à vista estão em convenção semestral, trabalhe em semestres e anualize no fim. Suponha taxa à vista de 1,5 ano de 4,00% e de 2 anos de 4,20%, ambas semestrais. A taxa a termo de 6 meses daqui a 18 meses é
$ (1 + "0,0420" / 2)^4 / (1 + "0,0400" / 2)^3 - 1 = "2,4006%" $
por semestre, ou 4,801% ao ano na mesma convenção.

=== 9.5 Da curva a termo à curva à vista, e o preço pelas taxas a termo

Uma taxa à vista é a *média geométrica* das taxas a termo de um período que cobrem o seu prazo:
$ (1 + z_N)^N = (1 + "IFR"_("0,1")) times (1 + "IFR"_("1,1")) times dots.c times (1 + "IFR"_(N-1,1)) $

#exemplo("taxas à vista a partir de taxas a termo")[
Com 0y1y = 3,000%, 1y1y = 4,225% e 2y1y = 5,493%,
$ z_2 = ("1,03000" times "1,04225")^(1 \/ 2) - 1 = "3,611%" $
$ z_3 = ("1,03000" times "1,04225" times "1,05493")^(1 \/ 3) - 1 = "4,234%" $
São os mesmos valores obtidos pela extração recursiva.
]

O preço também pode ser calculado diretamente com taxas a termo, descontando cada fluxo ano a ano:
$ "PV" = "PMT" / (1 + "IFR"_("0,1")) + "PMT" / ((1 + "IFR"_("0,1")) (1 + "IFR"_("1,1"))) + dots.c $

#exemplo("o mesmo título de 4 anos, agora por taxas a termo")[
Cupom de 5% e taxas a termo de 3,000%, 4,225%, 5,493% e 6,378%.

#table(columns: (auto, auto, 1.6fr, 1fr, 1fr), table.header([Ano], [Fluxo], [Divisor acumulado], [Valor do divisor], [Valor presente]),
[1], [5], [1,03000], [1,03000], [4,8544],
[2], [5], [1,03000 × 1,04225], [1,07352], [4,6576],
[3], [5], [anterior × 1,05493], [1,13249], [4,4151],
[4], [105], [anterior × 1,06378], [1,20471], [87,1576],
[Total], [], [], [], [101,08],
)

O preço é o mesmo do método das taxas à vista. Não poderia ser diferente: os divisores acumulados são os inversos dos fatores de desconto.
]

==== O que uma taxa a termo informa

A taxa a termo é uma *taxa de equilíbrio* (#emph[breakeven rate]). Se hoje $z_1 = "3,00%"$ e $z_2 = "3,61%"$, a taxa 1y1y de 4,225% é o reinvestimento que iguala, em dois anos, comprar um título de 1 ano e renovar ou comprar logo o de 2 anos.

#exemplo("decisão de prazo com base na taxa a termo")[
A tesouraria da fictícia Porto Claro Energia tem \$10 milhões para aplicar por 2 anos. A equipe acredita que a taxa de 1 ano, daqui a 1 ano, será de 3,70%.

*Comprar 2 anos:* $"10.000.000" times (1 + z_2)^2 = "10.735.211"$, com a taxa à vista sem arredondamento.

*Comprar 1 ano e renovar:* $"10.000.000" times "1,03" times "1,0370" = "10.681.100"$.

A previsão de 3,70% está abaixo da taxa de equilíbrio de 4,225%, e por isso o prazo longo rende mais. Se a equipe previsse 4,80%, a conclusão se inverteria. A decisão não depende de os juros subirem ou caírem em relação a hoje, e sim de ficarem acima ou abaixo do que a curva já embute.
]

Taxas a termo não são previsões puras. Podem conter um prêmio exigido por investidores para carregar prazos maiores, e a teoria que as iguala às taxas esperadas é apenas uma hipótese. Para a aritmética da prova, trate-as como taxas de equilíbrio.

=== 9.6 Comparando as três curvas

Numa curva à vista crescente, a relação entre as três é sempre a mesma, e o raciocínio de *média e marginal* a explica. A taxa à vista de $N$ anos é a média das taxas a termo até $N$. Se a média sobe quando se acrescenta mais um ano, o ano acrescentado, o valor marginal, está acima da média. Logo, a curva a termo fica acima da curva à vista. Já a taxa ao par é uma média ponderada das taxas à vista, com algum peso nos prazos curtos; numa curva crescente esses prazos têm taxas menores, e a taxa ao par fica um pouco abaixo da taxa à vista de mesmo prazo.

#fig("06_renda_fixa/figuras/p2_curvas", [As três curvas em ambientes de inclinação positiva e negativa. A curva a termo se afasta mais, e a curva ao par acompanha de perto a curva à vista.], largura: 100%) <fig-p2-curvas>

#table(columns: (auto, 1.3fr, 1.7fr), table.header([Curva à vista], [Ordem para o mesmo prazo], [Observação]),
[Crescente], [A termo > à vista > ao par], [O caso considerado normal],
[Decrescente], [A termo < à vista < ao par], [Curva invertida (#emph[inverted])],
[Plana], [A termo = à vista = ao par], [Só nesse caso a mesma taxa serve a todos os usos],
)

As diferenças entre a curva ao par e a curva à vista são pequenas em prazos curtos e crescem com o prazo e com a inclinação, pois os cupons passam a ter peso maior no valor do título. A curva a termo é a mais volátil das três: uma pequena irregularidade na curva à vista aparece ampliada nas taxas marginais.

#prova[
O programa cobra o cálculo nas duas direções: ao par a partir de à vista, à vista a partir de a termo, a termo a partir de à vista, e preço pelos dois métodos. Questões conceituais costumam pedir a ordem entre as curvas. Memorize apenas o caso crescente e inverta os sinais para o decrescente. Quando duas alternativas numéricas estiverem próximas, confirme se a questão pede uma taxa de um período ou de vários períodos, pois a raiz é a fonte mais comum de erro.
]

#mercado[
A curva prefixada de referência da B3, chamada DI x pré, é construída com as taxas de ajuste dos contratos futuros de DI. Cada vencimento equivale a um título sem cupom e fornece diretamente uma taxa à vista, sem extração recursiva. A ANBIMA divulga outra curva prefixada, estimada com os preços de títulos públicos (LTN e NTN-F). As taxas a termo entre vencimentos de DI, calculadas em base de 252 dias úteis, são lidas pelo mercado como a trajetória implícita da taxa DI, muito próxima da Selic, mais prêmios. Esse detalhe local não é cobrado na prova.
]

#resumo[
- Taxa à vista é o rendimento de um fluxo único em certa data; desconta corretamente cada fluxo de um título.
- O rendimento até o vencimento resume várias taxas à vista em uma só e decorre do preço.
- Taxa ao par é o cupom que faz o título valer o par: $(1 - "DF"_N)$ dividido pela soma dos fatores de desconto.
- A extração recursiva obtém taxas à vista de títulos ao par, um prazo de cada vez.
- Em AyBy, A é o início e B é a duração do empréstimo a termo.
- $(1 + z_B)^B$ dividido por $(1 + z_A)^A$ dá o crescimento a termo; extraia a raiz de ordem B − A.
- A taxa à vista é a média geométrica das taxas a termo de um período.
- Curva crescente: a termo > à vista > ao par. Curva decrescente: ordem inversa.
- A taxa a termo é a taxa de equilíbrio entre estratégias de prazos diferentes, não uma previsão garantida.
]

#questoes((
(q: [As taxas à vista anuais são 2,00% para 1 ano, 3,00% para 2 anos e 4,00% para 3 anos. O preço por 100 de um título de 3 anos com cupom anual de 4,00% é mais próximo de:],
 a: [100,00.], b: [100,15.], c: [102,83.], r: "B",
 e: [$4 / "1,02" + 4 / "1,03"^2 + 104 / "1,04"^3 = "3,9216" + "3,7704" + "92,4556" = "100,15"$. A desconta tudo a 4,00%. C usa a média simples das taxas, 3,00%, para todos os fluxos.]),
(q: [As taxas à vista anuais são 2,50% para 1 ano e 3,50% para 2 anos. A taxa ao par de 2 anos é mais próxima de:],
 a: [3,00%.], b: [3,48%.], c: [3,50%.], r: "B",
 e: [Fatores: 0,97561 e 0,93351. Cupom ao par: $(1 - "0,93351") \/ "1,90912" = "3,48%"$. A é a média simples das taxas à vista e ignora que o principal pesa no segundo ano. C é a taxa à vista de 2 anos, que só coincidiria com a taxa ao par se a curva fosse plana.]),
(q: [As taxas à vista anuais são 3,20% para 2 anos e 3,80% para 3 anos. A taxa a termo 2y1y é mais próxima de:],
 a: [3,50%.], b: [4,40%.], c: [5,01%.], r: "C",
 e: [$"1,038"^3 / "1,032"^2 - 1 = "5,01%"$. A é a média das duas taxas à vista. B calcula $2 times "3,80%" - "3,20%"$, como se o investimento longo tivesse 2 anos e o curto, 1 ano.]),
(q: [As taxas a termo de um ano são: 0y1y de 2,00%, 1y1y de 3,00% e 2y1y de 4,00%. A taxa à vista de 3 anos é mais próxima de:],
 a: [2,50%.], b: [3,00%.], c: [4,00%.], r: "B",
 e: [$("1,02" times "1,03" times "1,04")^(1 \/ 3) - 1 = "2,997%"$. A usa apenas os dois primeiros períodos. C confunde a última taxa a termo (marginal) com a taxa à vista (média).]),
(q: [Em um mercado com curva à vista decrescente, a ordem crescente das taxas para um mesmo prazo é mais provavelmente:],
 a: [a termo, à vista, ao par.], b: [ao par, à vista, a termo.], c: [à vista, a termo, ao par.], r: "A",
 e: [Na curva decrescente, a taxa marginal está abaixo da média, e a taxa ao par ainda incorpora prazos curtos com taxas mais altas. A ordem é a termo < à vista < ao par. B é a ordem da curva crescente. C não corresponde a nenhuma inclinação uniforme.]),
(q: [A taxa a termo 3y2y é a taxa aplicável a um empréstimo que:],
 a: [começa em 2 anos e termina em 3 anos.], b: [começa em 2 anos e termina em 5 anos.], c: [começa em 3 anos e termina em 5 anos.], r: "C",
 e: [O primeiro número é o início (3 anos) e o segundo é o prazo (2 anos). A lê os números como datas e em ordem trocada. B inverte início e prazo: descreve a taxa 2y3y.]),
(q: [Um título de 2 anos paga cupom anual de 6%. As taxas a termo de um ano são 3,00% (0y1y) e 5,00% (1y1y). O preço por 100 é mais próximo de:],
 a: [101,97.], b: [103,84.], c: [108,74.], r: "B",
 e: [$6 / "1,03" + 106 / ("1,03" times "1,05") = "5,8252" + "98,0120" = "103,84"$. A desconta o segundo fluxo por $"1,05"^2$, tratando a taxa a termo como taxa à vista de 2 anos. C desconta o segundo fluxo por um único ano, a 3,00%, esquecendo o segundo período.]),
(q: [Um investidor com horizonte de 2 anos acredita que a taxa de 1 ano, daqui a 1 ano, ficará abaixo da taxa 1y1y implícita na curva atual. Supondo ausência de risco de crédito, a estratégia que ele mais provavelmente prefere é:],
 a: [comprar o título sem cupom de 2 anos.], b: [comprar o título de 1 ano e reinvestir.], c: [qualquer das duas, pois rendem o mesmo.], r: "A",
 e: [A taxa a termo é a taxa de equilíbrio. Se o reinvestimento previsto rende menos do que ela, travar os 2 anos é melhor. B seria preferível se a previsão estivesse acima da taxa a termo. C só valeria se a previsão fosse igual à taxa a termo.]),
(q: [Títulos ao par com cupons anuais oferecem 2,00% em 1 ano e 3,00% em 2 anos. A taxa à vista de 2 anos é mais próxima de:],
 a: [3,00%.], b: [3,02%.], c: [4,04%.], r: "B",
 e: [$100 = 3 / "1,02" + 103 / (1 + z_2)^2$, de onde $(1 + z_2)^2 = 103 \/ "97,0588"$ e $z_2 = "3,015%"$. A supõe que a taxa ao par é igual à taxa à vista. C é a taxa a termo 1y1y, isto é, o ganho do segundo ano isolado.]),
))
