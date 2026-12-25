#import "../estilo.typ": *
== Módulo 7 --- Swaps de juros e outros swaps

#objetivos[
- Interpretar um swap de juros como série de contratos a termo e apontar as diferenças entre os dois.
- Enxergar o mesmo swap como troca entre um título de taxa fixa e um de taxa flutuante.
- Calcular a taxa par que zera o valor inicial.
- Avaliar o swap depois da contratação e identificar quem ganha com o movimento da curva.
- Descrever swaps de moedas, de ações e de commodities.
]

=== 7.1 O swap como série de FRAs

Um FRA troca uma taxa fixa por uma flutuante em *um* período. Um swap faz o mesmo em *vários* períodos seguidos. Quem paga taxa fixa em um swap de três anos com liquidação anual tem uma posição parecida com três compromissos: um para o primeiro ano, um para o segundo e um para o terceiro.

A semelhança é grande. Nos dois casos há obrigação das duas partes, nocional que não é trocado, valor inicial zero, exposição ao risco de contraparte e resultado linear em relação à taxa de referência. As diferenças estão na forma de fixar a taxa e de liquidar.

#table(columns: (1.25fr, 1.7fr, 1.7fr),
  table.header([Aspecto], [Série de FRAs], [Swap de juros]),
  [Taxa fixa], [Uma para cada período, igual à taxa a termo daquele período], [Uma única taxa para todos os períodos],
  [Valor inicial de cada período], [Zero em todos], [Diferente de zero em cada um; *soma* igual a zero],
  [Data de pagamento], [Costuma ser o início do período, com desconto], [Costuma ser o fim do período, sem desconto],
  [Usuário típico], [Bancos, para ajustes de prazo curto], [Empresas e investidores, para prazos longos],
  [Contratação], [Vários contratos], [Um contrato],
)

A segunda linha da tabela contém a ideia central. Como a curva a termo raramente é plana, uma taxa única estará acima de algumas taxas a termo e abaixo de outras. O swap é, então, um pacote de contratos a termo *fora do preço de mercado*, com valores que se compensam. Diz-se que ele é composto de #emph[off-market forwards].

#definicao("taxa do swap")[A taxa fixa que torna zero o valor inicial do swap é a *taxa par* ou *taxa do swap* (#emph[par swap rate]). Ela é o *preço* do swap.]

=== 7.2 O swap como troca de títulos

Acrescente ao swap uma troca fictícia de principais no início e no fim. Como os valores são iguais e opostos, nada muda. Mas agora o pagador de taxa fixa parece ter emitido um título prefixado e comprado um título de taxa flutuante, ambos com o mesmo nocional:

$ V_"pagador de fixa" = "PV"("título flutuante") - "PV"("título fixo") $

Essa leitura resolve duas questões de uma vez. O título flutuante vale o par em cada data de repactuação, porque seu cupom é reajustado ao mercado. E o título fixo cai de preço quando os juros sobem, o que explica por que o pagador de taxa fixa ganha com a alta: ele está vendido no título fixo. Pagar fixa em um swap *reduz* a duração de uma carteira de títulos; receber fixa a *aumenta*.

=== 7.3 Cálculo da taxa par

Sejam $"DF"_i$ os fatores de desconto (#emph[discount factors]) obtidos da curva à vista, $"DF"_i = 1\/(1 + z_i)^i$ em períodos anuais. Por unidade de nocional, a perna fixa vale $s times sum "DF"_i$ mais $"DF"_N$ pelo principal; a perna flutuante vale 1. Igualando:

$ s = (1 - "DF"_N) / ("DF"_1 + "DF"_2 + dots.c + "DF"_N) $

O denominador é o valor presente de uma anuidade de uma unidade, chamado muitas vezes de *fator de anuidade*. O numerador é o valor presente da perna flutuante sem o principal. A fórmula diz que a taxa par é o cupom de um título negociado a 100% do valor de face.

#exemplo("taxa de um swap de três anos")[
Curva à vista: 3,0%, 3,6% e 4,0% para um, dois e três anos. Liquidação anual e nocional de \$50 milhões.

$ "DF"_1 = 1 / "1,03" = "0,97087" quad "DF"_2 = 1 / "1,036"^2 = "0,93171" quad "DF"_3 = 1 / "1,04"^3 = "0,88900" $

Soma: $"2,79158"$.

$ s = (1 - "0,88900") / "2,79158" = "3,976%" $

*Conferência pelas taxas a termo.* As taxas são 3,00% (ano 1), $"1,036"^2\/"1,03" - 1 = "4,20%"$ (ano 2) e $"1,04"^3\/"1,036"^2 - 1 = "4,80%"$ (ano 3). A média ponderada pelos fatores de desconto reproduz a taxa do swap:

$ ("3,00%" times "0,97087" + "4,20%" times "0,93171" + "4,80%" times "0,88900") / "2,79158" = "3,976%" $

*Valor de cada parcela para o pagador de taxa fixa*, em \$ mil:

#table(columns: (1fr, 1.2fr, 1.2fr, 1.2fr, 1.3fr), align: (left, right, right, right, right),
  table.header([Ano], [Taxa a termo], [Taxa fixa], [Diferença], [Valor presente]),
  [1], [3,000%], [3,976%], [−0,976%], [−474],
  [2], [4,203%], [3,976%], [+0,227%], [+106],
  [3], [4,805%], [3,976%], [+0,828%], [+368],
  [Soma], [], [], [], [0],
)

O swap começa com valor zero, mas o pagador espera desembolsar no primeiro ano e receber nos seguintes, se as taxas a termo se confirmarem.
]

#fig("07_derivativos/figuras/swap_termos", [Taxas a termo de cada ano e a taxa única do swap do exemplo. As distâncias, ponderadas pelos fatores de desconto, somam zero.], largura: 76%)

Essa sequência cria *risco de crédito assimétrico*: com curva crescente, o pagador de taxa fixa desembolsa primeiro e recebe depois, portanto acumula crédito contra a outra parte ao longo da vida do contrato.

#atencao[
Se os períodos não são anuais, a fórmula devolve a taxa *por período*. Com fatores semestrais de 0,9780, 0,9555, 0,9320 e 0,9080, a taxa é $(1 - "0,9080")\/"3,7735" = "2,438%"$ por semestre, ou 4,876% ao ano na convenção simples. Verifique qual das duas o enunciado pede.
]

=== 7.4 Valor depois da contratação

A taxa contratada $s_0$ não muda. A cada data, porém, a curva define uma nova taxa par $s_t$ para o prazo restante. O ganho do pagador de taxa fixa é a economia de pagar $s_0$ em vez de $s_t$ em todos os períodos que faltam:

$ V_t = "nocional" times (s_t - s_0) times sum "DF"_i $

com os fatores de desconto da curva atual e a soma sobre as datas restantes. A expressão é exata nas datas de repactuação, logo após a liquidação. Para o recebedor de taxa fixa, o sinal é o contrário.

#exemplo("o mesmo swap um ano depois")[
*Primeira liquidação.* A taxa flutuante do primeiro ano era 3,0%. O pagador de fixa entrega $("3,976%" - "3,000%") times "50.000.000" approx "488.000"$.

*Nova curva.* As taxas à vista agora são 4,5% e 4,9% para um e dois anos.

$ "DF"_1 = 1 / "1,045" = "0,95694" quad "DF"_2 = 1 / "1,049"^2 = "0,90876" quad "soma" = "1,86570" $

$ s_1 = (1 - "0,90876") / "1,86570" = "4,890%" $

$ V = "50.000.000" times ("0,04890" - "0,03976") times "1,86570" approx "852.700" $

*Conferência pela troca de títulos.* O título flutuante vale 50 milhões. O título fixo vale $"50.000.000" times ("0,039764" times "1,86570" + "0,90876") approx "49.147.300"$. A diferença é de 852,7 mil.

O pagador ganhou por dois motivos: os juros subiram, e o período ruim para ele, o primeiro, já passou.
]

O segundo motivo merece destaque. Mesmo que a curva evolua exatamente como as taxas a termo previam, o valor do swap deixa de ser zero depois da primeira liquidação. Com curva crescente, ele se torna positivo para o pagador de taxa fixa, porque restam as parcelas de valor positivo.

#table(columns: (1.2fr, 1.4fr, 1.4fr),
  table.header([], [Preço do swap], [Valor do swap]),
  [O que é], [Taxa fixa $s_0$], [Valor presente dos fluxos líquidos restantes],
  [Na contratação], [Taxa par], [Zero],
  [Ao longo da vida], [Não muda], [Positivo para um lado e negativo para o outro],
  [Se as taxas a termo sobem], [Não muda], [Aumenta para quem paga fixa],
  [Se as taxas a termo caem], [Não muda], [Aumenta para quem recebe fixa],
)

=== 7.5 Outros swaps

==== Moedas

No *swap de moedas* (#emph[currency swap]), as pernas estão em moedas diferentes, e os principais são normalmente trocados no início e devolvidos no fim. Serve à empresa que obtém financiamento barato em uma moeda e precisa de outra. Como há troca de principal, o risco de contraparte é bem maior que no swap de juros. Se uma das pernas for flutuante e a outra fixa, ou se ambas forem flutuantes, a lógica de apreçamento é a mesma: cada perna é descontada pela curva de sua moeda.

==== Ações

No *swap de ações* (#emph[equity swap]), uma parte paga o retorno total de uma ação ou índice e recebe uma taxa fixa, flutuante ou o retorno de outro índice. Como o retorno pode ser negativo, quem recebe o retorno do índice pode ter de pagar as *duas* pernas.

#exemplo("swap de ações trimestral")[
Um gestor recebe o retorno de um índice e paga 4,8% ao ano, com liquidação trimestral e nocional de \$25 milhões. A perna fixa é de $"4,8%"\/4 = "1,2%"$ por trimestre.

*Índice sobe 3,2%*: recebe $("3,2%" - "1,2%") times "25.000.000" = "500.000"$.

*Índice cai 1,0%*: paga $("1,0%" + "1,2%") times "25.000.000" = "550.000"$.

O fluxo da perna de ações só é conhecido no fim do período, ao contrário do que ocorre na perna flutuante de juros.
]

==== Commodities

No *swap de commodities*, uma parte paga um preço fixo e recebe o preço médio de mercado em cada período. É usado por produtores e consumidores que desejam estabilizar preços por vários meses. A taxa fixa, aqui, é um preço por barril ou tonelada, e corresponde à média dos preços a termo ponderada pelos fatores de desconto.

=== 7.6 Usos

- Um emissor de dívida flutuante *paga fixa* para estabilizar a despesa financeira.
- Um emissor de dívida fixa *recebe fixa* para aproveitar uma queda de juros ou casar o passivo com ativos flutuantes.
- Um gestor de renda fixa paga fixa para reduzir a duração sem vender os títulos, ou recebe fixa para alongá-la.
- Um banco ajusta o descasamento entre captações curtas e empréstimos longos.

#prova[
As cobranças mais comuns: diferença entre swap e série de FRAs (uma taxa única, componentes com valor não nulo); quem ganha com a alta das taxas (pagador de fixa); e o preço do swap comparado a seu valor. A palavra #emph[price] se refere à taxa fixa, que não se altera depois do início. Se a alternativa disser que "o preço do swap subiu" ao longo da vida do contrato, ela está errada.
]

#resumo[
- Um swap equivale a uma série de contratos a termo com uma taxa única.
- Cada componente pode ter valor diferente de zero no início; a soma é zero.
- O pagador de taxa fixa equivale a quem compra um título flutuante e emite um título fixo.
- Taxa par: $s = (1 - "DF"_N)\/(sum "DF"_i)$, por período.
- Ela é a média das taxas a termo ponderada pelos fatores de desconto.
- Depois do início, $V_t = "nocional" times (s_t - s_0) times sum "DF"_i$ para o pagador de fixa.
- A alta de juros favorece o pagador de fixa e a queda favorece o recebedor.
- Swaps de moedas costumam trocar principais; em swaps de ações, um retorno negativo obriga o recebedor do índice a pagar as duas pernas.
]

#questoes((
  (q: [Em relação a uma série de FRAs com os mesmos prazos, um swap de juros difere porque:],
   a: [tem valor inicial diferente de zero.], b: [aplica a mesma taxa fixa a todos os períodos.], c: [obriga apenas o pagador de taxa fixa.], r: "B",
   e: [A taxa única faz com que cada componente tenha valor próprio, mas o total é zero na contratação, o que descarta A. C erra porque ambos são compromissos bilaterais.]),
  (q: [Os fatores de desconto anuais são 0,960, 0,915 e 0,865. A taxa par de um swap de três anos com liquidação anual está mais próxima de:],
   a: [4,50%.], b: [4,93%.], c: [5,20%.], r: "B",
   e: [$(1 - "0,865")\/("0,960" + "0,915" + "0,865") = "0,135"\/"2,740" = "4,93%"$. A divide 0,135 por 3, sem usar os fatores. C é $"0,135"\/"2,595"$, erro de quem substitui a soma por três vezes o último fator.]),
  (q: [Um ano após a contratação, a taxa par para o prazo restante caiu de 5,0% para 4,2%. O swap tem valor:],
   a: [positivo para quem paga taxa fixa.], b: [zero, porque o preço do swap não muda.], c: [positivo para quem recebe taxa fixa.], r: "C",
   e: [O recebedor ganha 5,0% enquanto o mercado paga 4,2%. A inverte a posição. B confunde preço, que é fixo, com valor, que varia.]),
  (q: [Um swap com nocional de \$30 milhões e liquidação anual tem taxa contratada de 3,50%. Logo após uma liquidação, a taxa par do prazo restante é 4,10%, e a soma dos fatores de desconto restantes é 2,75. O valor para o pagador de taxa fixa está mais próximo de:],
   a: [\$180.000.], b: [\$495.000.], c: [\$3.382.500.], r: "B",
   e: [$"30.000.000" times ("0,0410" - "0,0350") times "2,75" = "495.000"$. A considera um só período, sem a anuidade. C multiplica a taxa nova inteira pela anuidade, sem subtrair a contratada.]),
  (q: [Com curva de juros crescente, o pagador de taxa fixa em um swap contratado à taxa par espera mais provavelmente:],
   a: [desembolsar nas primeiras liquidações e receber nas últimas.], b: [receber nas primeiras liquidações e desembolsar nas últimas.], c: [não ter fluxos líquidos, porque o valor inicial é zero.], r: "A",
   e: [As primeiras taxas a termo ficam abaixo da taxa única e as últimas, acima. B descreve a curva decrescente. C confunde valor presente total nulo com fluxos nulos.]),
  (q: [A posição do recebedor de taxa fixa em um swap de juros é equivalente a:],
   a: [comprar um título fixo e emitir um título flutuante.], b: [comprar um título flutuante e emitir um título fixo.], c: [comprar um título fixo e um título flutuante.], r: "A",
   e: [Ele recebe cupons fixos e paga flutuantes. B é a posição do pagador de fixa. C não tem pagamentos a fazer e, portanto, não representa uma troca.]),
  (q: [Um gestor de títulos quer reduzir a duração da carteira sem vender ativos. O swap mais adequado é aquele em que ele:],
   a: [recebe taxa fixa e paga flutuante.], b: [recebe o retorno de um índice de títulos e paga flutuante.], c: [paga taxa fixa e recebe flutuante.], r: "C",
   e: [Pagar fixa equivale a vender um título prefixado, o que reduz a duração. A e B acrescentam exposição a títulos e a aumentam.]),
  (q: [Um investidor recebe o retorno de um índice de ações e paga 1,5% por trimestre sobre \$10 milhões. No trimestre, o índice cai 2%. O fluxo do investidor é:],
   a: [pagamento de \$50.000.], b: [pagamento de \$200.000.], c: [pagamento de \$350.000.], r: "C",
   e: [Ele paga a queda e a taxa fixa: $("2%" + "1,5%") times "10.000.000" = "350.000"$. A subtrai em vez de somar. B esquece a perna fixa.]),
  (q: [Em comparação com um swap de juros na mesma moeda, um swap de moedas mais provavelmente:],
   a: [não envolve troca de principais.], b: [apresenta maior exposição ao risco de contraparte.], c: [utiliza uma única curva de desconto para as duas pernas.], r: "B",
   e: [A troca de principais no fim eleva o valor em risco. A inverte a característica dos dois tipos. C erra porque cada perna é descontada pela curva de sua moeda.]),
))
