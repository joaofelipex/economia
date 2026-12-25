#import "../estilo.typ": *
== Módulo 6 --- Avaliação de títulos: preços e yields
#objetivos[
- Calcular o preço de um título de taxa fixa a partir do yield, com cupons anuais, semestrais ou sem cupom.
- Calcular o preço entre datas de cupom e separar preço cheio, juros corridos e preço limpo.
- Aplicar as convenções de contagem de dias 30/360 e actual/actual.
- Prever como o preço reage ao yield conforme o cupom, o prazo e o sentido da mudança.
- Traçar a trajetória do preço até o vencimento com yield constante.
- Estimar o preço de um título pouco negociado por matrix pricing.
]

=== 6.1 Do yield ao preço
Um título é uma lista de pagamentos com datas. Seu preço é o valor presente dessa lista, e a taxa usada é a que o mercado exige para um título com aquele risco e prazo. Quando se usa a #strong[mesma] taxa para todos os fluxos, ela é o yield até o vencimento (YTM), ou, vista como entrada do cálculo, a taxa de desconto de mercado (#emph[market discount rate] ou #emph[required yield]).

$ "PV" = "PMT" / (1 + r)^1 + "PMT" / (1 + r)^2 + dots.c + ("PMT" + "FV") / (1 + r)^N $

Aqui, $"PMT"$ é o cupom #strong[por período], $"FV"$ é o principal, $N$ é o número de períodos e $r$ é a taxa #strong[por período]. Os cupons formam uma anuidade, o que dá a forma compacta:

$ "PV" = "PMT" times (1 - (1 + r)^(-N)) / r + "FV" / (1 + r)^N $

Preços são expressos em porcentagem do par, usando $"FV" = 100$. O resultado se aplica a qualquer valor de principal.

#exemplo("Título com cupom anual")[
Um título de cinco anos paga cupom anual de 4%. O mercado exige 5% ao ano.

#table(columns: (1fr, 1fr, 1.4fr, 1fr),
  table.header([Ano], [Fluxo], [Fator $1\/"1,05"^t$], [Valor presente]),
  [1], [4], [0,95238], [3,810],
  [2], [4], [0,90703], [3,628],
  [3], [4], [0,86384], [3,455],
  [4], [4], [0,82270], [3,291],
  [5], [104], [0,78353], [81,487],
  [Total], [120], [], [95,671],
)

O preço é 95,671% do par. O cupom fica um ponto abaixo do exigido em cada ano, e o desconto de 4,329 é o valor presente dessa insuficiência: $1 times (1 - "1,05"^(-5))\/"0,05" = "4,329"$. Se o yield fosse de 3%, a conta daria 104,580, com prêmio de 4,580, e a 4% o preço seria exatamente 100.
]

#calculadora[
Para o exemplo: 2ND CLR TVM; 5 N; 5 I/Y; 4 PMT; 100 FV; CPT PV mostra −95,671. O sinal negativo significa desembolso. Para obter o yield a partir do preço, digite 95.671 +/− PV com os demais dados e peça CPT I/Y. Digite o PV com sinal contrário ao de PMT e FV; com os três iguais, a calculadora devolve erro. Mantenha P/Y = 1 e converta você mesmo a taxa e o número de períodos.
]

==== Cupons semestrais e cupom zero
Com pagamentos semestrais, tudo muda de unidade: o cupom é dividido por 2, a taxa anual cotada também, e o número de períodos dobra. O yield anual assim cotado é uma taxa com capitalização semestral.

#exemplo("Cupom semestral e cupom zero")[
*Semestral.* Título de oito anos, cupom de 6% pago semestralmente, YTM de 6,80%. Por período: $"PMT" = 3$, $r = "3,40%"$ e $N = 16$.
$ "PV" = 3 times (1 - "1,034"^(-16)) / "0,034" + 100 / "1,034"^16 = "95,126" $

*Cupom zero.* Título de sete anos, YTM de 4,50% em base semestral. Mesmo sem cupons, usa-se o período semestral para que o yield seja comparável ao dos demais títulos:
$ "PV" = 100 / "1,0225"^14 = "73,234" $

Descontar com $"1,045"^7$ daria 73,483. O erro é pequeno aqui, mas suficiente para conduzir à alternativa errada.
]

==== O que o YTM supõe
O YTM só será o retorno efetivo do investidor se três condições valerem: ele fica com o título até o vencimento; o emissor paga tudo nas datas; e os cupons são reinvestidos ao próprio YTM. A terceira é a mais esquecida. O YTM é, portanto, um retorno #strong[prometido] e uma forma de expressar o preço, não uma previsão.

=== 6.2 Preço entre datas de cupom
Títulos são negociados todos os dias, mas pagam cupom duas vezes por ano. Quem vende no meio do período carregou o título por parte dele e tem direito à parte correspondente do próximo cupom, que será pago por inteiro ao comprador. A solução é cobrar do comprador, além do preço cotado, os juros corridos.

#definicao("preço cheio, juros corridos e preço limpo")[
O preço cheio (#emph[full price], #emph[invoice price] ou #emph[dirty price]) é o que o comprador paga. Os juros corridos (#emph[accrued interest], AI) são a fração do cupom já "ganha" pelo vendedor. O preço limpo (#emph[flat price], #emph[quoted price] ou #emph[clean price]) é a diferença entre os dois e é o que aparece nas cotações.
]

$ "preço cheio" = "preço limpo" + "AI" quad quad "AI" = t / T times "PMT" $

$T$ é o número de dias do período de cupom e $t$, o número de dias desde o último pagamento até a liquidação. O preço cheio é obtido em dois passos: calcula-se o valor presente na data do #strong[último] cupom e leva-se esse valor até a liquidação, à taxa do período.

$ "PV"^"cheio" = "PV" times (1 + r)^(t\/T) $

A fórmula equivale a descontar cada fluxo pelo tempo exato que falta: o primeiro por $1 - t\/T$ períodos, o segundo por $2 - t\/T$, e assim por diante.

==== Convenções de contagem de dias
#table(columns: (1.1fr, 2.4fr, 1.6fr),
  table.header([Convenção], [Regra], [Uso típico]),
  [30/360], [Todos os meses têm 30 dias e o ano, 360], [Títulos corporativos],
  [Actual/actual], [Dias corridos reais sobre os dias reais do período], [Títulos de governo],
)

#exemplo("O mesmo título, duas convenções")[
Um título paga cupom de 5% ao ano, em 15 de maio e 15 de novembro, e vence em 15 de novembro de 2032. Ele é negociado para liquidação em 20 de agosto de 2027 com YTM de 4,60%.

*Passo 1: contar os cupons.* Do pagamento de novembro de 2027 ao de novembro de 2032 são 11 cupons de 2,50. A taxa do período é 2,30%.

*Passo 2: valor em 15 de maio de 2027,* com 11 períodos inteiros:
$ "PV" = "2,5" times (1 - "1,023"^(-11)) / "0,023" + 100 / "1,023"^11 = "101,924" $

*Passo 3: contar os dias.*
- 30/360: três meses de 30 dias (15 de maio a 15 de agosto) mais 5 dias são 95; o período tem 180.
- Actual/actual: 16 dias em maio, 30 em junho, 31 em julho e 20 em agosto somam 97; de 15 de maio a 15 de novembro são 184 dias.

*Passo 4: preços.*
#table(columns: (1.4fr, 1fr, 1fr),
  table.header([], [30/360], [Actual/actual]),
  [Fração $t\/T$], [95/180 = 0,5278], [97/184 = 0,5272],
  [Preço cheio: $"101,924" times "1,023"^(t\/T)$], [103,155], [103,154],
  [Juros corridos: $"2,5" times t\/T$], [1,319], [1,318],
  [Preço limpo], [101,836], [101,836],
)

Para \$1 milhão de principal, o comprador desembolsa cerca de \$1.031.550, embora a cotação exibida seja 101,836.
]

Por que cotar o preço limpo? Porque o cheio tem um padrão de serra: sobe um pouco a cada dia, pelo acúmulo de juros, e cai de uma vez no dia do pagamento. Quem olhasse o gráfico pensaria que o valor do título despencou. O preço limpo elimina esse efeito e muda somente quando o yield muda ou, lentamente, pela convergência ao par.

#atencao[
Os juros corridos usam proporção simples, sem desconto a valor presente, por convenção. O preço cheio usa a taxa composta. Outro erro comum é calcular o valor presente na data do último cupom e parar aí: o resultado, 101,924 no exemplo, não é o preço cheio nem o limpo.
]

=== 6.3 As relações entre preço, cupom, prazo e yield
A fórmula permite deduzir regras que a prova cobra sem pedir contas. A tabela compara quatro títulos de cupom anual, inicialmente a um yield de 6%.

#table(columns: (1.3fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  table.header([Título], [Preço a 5%], [Preço a 6%], [Preço a 7%], [Yield −1 p.p.], [Yield +1 p.p.]),
  [3%, 5 anos], [91,341], [87,363], [83,599], [+4,55%], [−4,31%],
  [8%, 5 anos], [112,988], [108,425], [104,100], [+4,21%], [−3,99%],
  [3%, 20 anos], [75,076], [65,590], [57,624], [+14,46%], [−12,15%],
  [8%, 20 anos], [137,387], [122,940], [110,594], [+11,75%], [−10,04%],
)

#proposicao("quatro relações entre preço e yield")[
Para um título de taxa fixa sem opções:
+ #strong[Efeito inverso.] O preço cai quando o yield sobe e sobe quando o yield cai.
+ #strong[Efeito da convexidade.] Para mudanças de mesmo tamanho, a alta do preço em porcentagem é maior do que a queda.
+ #strong[Efeito do cupom.] Com o mesmo prazo e a mesma mudança de yield, o título de cupom menor tem variação percentual maior.
+ #strong[Efeito do prazo.] Com o mesmo cupom e a mesma mudança de yield, o título mais longo tem, em geral, variação percentual maior.
]

Confira na tabela. A inversão aparece em todas as linhas. A convexidade, na comparação das duas últimas colunas: 14,46% contra 12,15%. O efeito do cupom, comparando 14,46% com 11,75% nos títulos de 20 anos. O do prazo, comparando 4,55% com 14,46%.

A intuição é a da distância. No título de cupom baixo, quase todo o valor está no pagamento final, e o fluxo distante é o mais sensível à taxa. O cupom alto devolve parte do dinheiro cedo e encurta o tempo médio de espera. A palavra "em geral" no efeito do prazo tem razão de ser: em títulos de cupom baixo, muito longos e negociados com grande desconto, a sensibilidade pode diminuir quando o prazo aumenta. Para títulos com cupom zero, ao par ou com prêmio, a regra vale sempre.

#fig("06_renda_fixa/figuras/p1_preco_yield", [À esquerda, a relação inversa e convexa entre preço e yield, mais inclinada no título longo. À direita, a convergência ao par de títulos de dez anos com yield constante de 6%.])

=== 6.4 O preço ao longo do tempo
Se o yield não mudar, o preço de um título com prêmio cai aos poucos até 100, e o de um título com desconto sobe até 100. É a trajetória de preço com yield constante (#emph[constant-yield price trajectory]), também chamada de convergência ao par (#emph[pull to par]). No vencimento, qualquer título sem inadimplemento vale o principal.

#exemplo("O que acontece em um ano, com yield constante")[
Um título de dez anos com cupom anual de 8% e yield de 6% vale 114,72. Um ano depois, com nove anos pela frente e o mesmo yield, vale 113,60. O investidor recebeu 8,00 de cupom e perdeu 1,12 em preço:

$ ( 8 + "113,60" - "114,72" ) / "114,72" = "6,88" / "114,72" = "6,0%" $

O retorno é exatamente o yield. O cupom de 8% não significa ganho de 8%, porque parte dele devolve o prêmio pago. No título de cupom de 4%, o preço vai de 85,28 a 86,40, e o retorno também é de 6%: $(4 + "1,12" )\/"85,28" = "6,0%"$.
]

A queda previsível do título com prêmio #strong[não] é prejuízo econômico, e a alta do título com desconto não é ganho inesperado. Ganho ou perda de capital verdadeiro é o desvio em relação a essa trajetória, causado por mudança no yield.

=== 6.5 Matrix pricing: avaliar o que não negocia
Grande parte dos títulos passa semanas sem um negócio. A avaliação por matriz (#emph[matrix pricing]) estima o yield exigido a partir de títulos semelhantes em qualidade de crédito, cupom e prazo que tenham preço observável. O procedimento é:

+ escolher títulos comparáveis, com prazos abaixo e acima do prazo do título de interesse;
+ calcular o YTM de cada um;
+ tirar a média dos yields em cada prazo;
+ interpolar linearmente para o prazo desejado;
+ calcular o preço com o yield estimado.

$ y = y_1 + (N - N_1) / (N_2 - N_1) times ( y_2 - y_1 ) $

#exemplo("Preço de um título sem negociação")[
Deseja-se avaliar um título de quatro anos, cupom anual de 5%, que não é negociado. Há quatro títulos comparáveis, com cupons anuais:

#table(columns: (1fr, 1fr, 1fr, 1fr),
  table.header([Prazo], [Cupom], [Preço], [YTM]),
  [3 anos], [4,0%], [98,10], [4,694%],
  [3 anos], [5,5%], [101,95], [4,787%],
  [6 anos], [4,5%], [97,00], [5,093%],
  [6 anos], [6,0%], [104,60], [5,091%],
)

+ Média em 3 anos: 4,740%. Média em 6 anos: 5,092%.
+ Interpolação para 4 anos: $"4,740%" + (4 - 3)\/(6 - 3) times ( "5,092%" - "4,740%" ) = "4,857%"$.
+ Preço: $5 times (1 - "1,04857"^(-4))\/"0,04857" + 100\/"1,04857"^4 = "100,51"$.

O preço fica um pouco acima do par, coerente com cupom maior que o yield.
]

==== Spread exigido em uma nova emissão
A mesma lógica ajuda a definir o yield de uma emissão nova. Trabalha-se então com o spread sobre um título de referência (#emph[required yield spread]), a diferença entre o yield do título e o de um título público de prazo próximo, porque o spread varia menos do que o yield total. O conjunto de spreads por prazo forma a estrutura a termo dos spreads de crédito (#emph[term structure of credit spreads]).

#exemplo("Yield de uma emissão de seis anos")[
Uma empresa tem em circulação um título de cinco anos com YTM de 5,10%. O título público de cinco anos rende 3,80%, e o de seis anos, 3,92%. Títulos de empresas com o mesmo rating indicam que o spread cresce cerca de 6 pontos-base por ano de prazo nessa faixa.

+ Spread atual da empresa em cinco anos: $"5,10%" - "3,80%" = "1,30%"$, ou 130 pontos-base.
+ Spread estimado para seis anos: $130 + 6 = 136$ pontos-base.
+ Yield estimado: $"3,92%" + "1,36%" = "5,28%"$.

Repetir os 5,10% do título existente ignoraria dois efeitos: a inclinação da curva pública e a do spread. Na prática, o emissor ainda pode oferecer uma pequena concessão de nova emissão (#emph[new issue concession]).
]

#prova[
- Converta cupom, taxa e número de períodos #strong[antes] de calcular.
- Cotação é preço limpo; pagamento é preço cheio. AI = fração do período × cupom do período.
- Corporativos: 30/360. Governos: actual/actual.
- Maior sensibilidade: cupom baixo, prazo longo, yield inicial baixo.
- Sem mudança de yield, prêmio cai e desconto sobe rumo ao par, com retorno igual ao yield.
- Em #emph[matrix pricing], interpole pelo prazo; a média simples das pontas só serve se o prazo for o do meio.
]

#mercado[
No Brasil, títulos públicos prefixados e indexados são precificados com taxa anual composta e dias úteis sobre 252, e a cotação divulgada, o preço unitário (PU), é cheia. O método do valor presente é o mesmo; a contagem de tempo é outra. A prova usa somente as convenções apresentadas no texto.
]

#resumo[
- O preço é o valor presente dos fluxos prometidos ao yield exigido.
- Semestral: metade do cupom, metade da taxa, dobro de períodos; vale também para cupom zero.
- YTM é retorno prometido, condicionado a carregar, receber e reinvestir à mesma taxa.
- Preço cheio = PV no último cupom × (1 + r) elevado à fração do período; limpo = cheio − juros corridos.
- 30/360 usa meses de 30 dias; actual/actual usa os dias reais.
- Relação inversa e convexa; mais sensível com cupom menor e prazo maior.
- Com yield constante, o preço converge ao par, e o retorno do período é igual ao yield.
- #emph[Matrix pricing] interpola yields de títulos comparáveis; em novas emissões, interpolam-se spreads.
]

#questoes((
  (q: [Um título de quatro anos paga cupom anual de 6%. Se o yield até o vencimento for de 5% ao ano, o preço, por 100 de principal, é mais próximo de:],
    a: [96,53.], b: [103,55.], c: [104,00.], r: "B",
    e: [6 × (1 − 1,05#super[−4]) / 0,05 + 100 / 1,05⁴ = 103,55. A alternativa A troca cupom e yield (cupom de 5% descontado a 6%). A C soma a vantagem de 1 ponto por ano durante quatro anos sem trazê-la a valor presente.]),
  (q: [Um título de três anos paga cupom de 5% ao ano em parcelas semestrais, e o yield, em base semestral, é de 6% ao ano. O preço, por 100 de principal, é mais próximo de:],
    a: [82,79.], b: [97,29.], c: [102,75.], r: "B",
    e: [PMT = 2,5; r = 3%; N = 6; PV = 97,29. A alternativa A ajusta cupom e períodos, mas desconta a 6% por semestre. A C inverte cupom e yield; como o cupom é menor que o yield, um preço acima do par é impossível.]),
  (q: [Um título corporativo com cupom de 4,8% ao ano, pago semestralmente, liquida 72 dias depois do último cupom, pela convenção 30/360. Os juros corridos, por 100 de principal, são de:],
    a: [0,96.], b: [1,44.], c: [1,92.], r: "A",
    e: [72 / 180 × 2,40 = 0,96. A alternativa B usa os 108 dias que faltam até o próximo cupom, parcela que cabe ao comprador. A C aplica a fração ao cupom anual de 4,80.]),
  (q: [O valor presente de um título na data do último cupom é 102,40, à taxa de 2,1% por semestre. Já transcorreram 40% do período, e o cupom semestral é de 2,40. O preço limpo é mais próximo de:],
    a: [102,29.], b: [102,40.], c: [103,25.], r: "A",
    e: [Preço cheio: 102,40 × 1,021#super[0,4] = 103,25. Juros corridos: 0,4 × 2,40 = 0,96. Preço limpo: 102,29. A alternativa B é o valor na data do último cupom, e a C é o preço cheio.]),
  (q: [Um título de taxa fixa sem opções tem preço de 94 por 100 de principal. É correto concluir que:],
    a: [o cupom é maior que o yield até o vencimento.], b: [o emissor deixou de pagar algum cupom.], c: [o yield até o vencimento é maior que o cupom.], r: "C",
    e: [Desconto significa que o cupom não basta para remunerar o investidor; o yield exigido é maior. A alternativa A descreve um título com prêmio. Inadimplemento (B) derruba preços, mas não pode ser inferido apenas do desconto.]),
  (q: [Se os yields caírem 100 pontos-base para todos os títulos abaixo, hoje com yield de 6%, a maior variação percentual de preço ocorrerá no título de:],
    a: [dez anos com cupom de 9%.], b: [dez anos com cupom de 2%.], c: [três anos com cupom de 2%.], r: "B",
    e: [Prazo longo e cupom baixo aumentam a sensibilidade. O título A tem o mesmo prazo, porém cupom maior, e varia menos. O título C tem o mesmo cupom, mas prazo curto.]),
  (q: [O yield de um título de taxa fixa sem opções pode subir ou cair 50 pontos-base. O tamanho da variação de preço na queda do yield será:],
    a: [igual à variação na alta do yield.], b: [menor que a variação na alta do yield.], c: [maior que a variação na alta do yield.], r: "C",
    e: [A curva preço-yield é convexa: ganha-se mais na queda do que se perde na alta. A igualdade (A) só valeria se a relação fosse uma reta, e a B descreve convexidade negativa, comum em títulos com opção de resgate quando as taxas estão baixas.]),
  (q: [Um título com prêmio é mantido por um ano, sem alteração do yield. Ao final desse ano, o preço será mais provavelmente:],
    a: [menor, e o retorno total será igual ao yield.], b: [igual, e o retorno total será igual ao cupom.], c: [maior, e o retorno total será maior que o yield.], r: "A",
    e: [O preço converge ao par, e a queda compensa o excesso do cupom sobre o yield. Se o preço não mudasse (B), o retorno superaria o yield, o que é incompatível com yield constante. A C inverte o sentido da convergência.]),
  (q: [Títulos comparáveis de três anos têm yield médio de 4,10%, e os de seis anos, de 4,70%. Por #emph[matrix pricing], o yield estimado para um título semelhante de cinco anos é:],
    a: [4,30%.], b: [4,40%.], c: [4,50%.], r: "C",
    e: [4,10% + (5 − 3) / (6 − 3) × 0,60% = 4,50%. A alternativa A pondera ao contrário, como se o prazo fosse de quatro anos. A B é a média simples das duas pontas, correta apenas para 4,5 anos.]),
  (q: [Supondo yield constante, no dia em que um cupom é pago, o preço:],
    a: [limpo cai aproximadamente o valor do cupom, e o cheio não se altera de forma relevante.], b: [cheio cai aproximadamente o valor do cupom, e o limpo não se altera de forma relevante.], c: [cheio e o limpo caem aproximadamente o valor do cupom.], r: "B",
    e: [Os juros corridos voltam a zero com o pagamento, e só o preço cheio os continha. Por isso as cotações usam o preço limpo. A alternativa A inverte os papéis, e a C estende a queda ao preço limpo.]),
))
