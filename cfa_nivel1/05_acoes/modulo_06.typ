#import "../estilo.typ": *
== Módulo 6 --- Fluxos de caixa descontados e modelos de crescimento

#objetivos[
- Explicar a lógica do valor presente e combinar cada fluxo com a taxa de desconto correta.
- Comparar dividendos, fluxo de caixa ao acionista, fluxo de caixa da empresa e lucro residual como base de avaliação.
- Calcular o valor de uma ação com crescimento constante, em dois ou mais estágios e com dividendos que só começam no futuro.
- Estimar crescimento sustentável e interpretar o crescimento embutido no preço.
- Avaliar ações preferenciais e prever o efeito de resgate, venda ao emissor e conversão.
- Reconhecer quando cada modelo deixa de funcionar e por quê.
]

=== 6.1 A lógica do valor presente

Quem compra uma ação por um ano recebe o dividendo e o preço de venda. O valor hoje é a soma dos dois, descontada pelo *retorno exigido* (#emph[required return]) $r$:

$ V_0 = (D_1 + P_1) / (1 + r) $

Com dividendo de \$~1,20, preço esperado de \$~43,20 e $r$ de 11%, o valor é $"44,40"\/"1,11"$ = \$~40,00. Mas de onde vem $P_1$? O próximo comprador fará o mesmo raciocínio, com base em $D_2$ e $P_2$. Substituindo sucessivamente, os preços futuros desaparecem e resta apenas a sequência de dividendos:

$ V_0 = D_1 / (1 + r) + D_2 / (1 + r)^2 + D_3 / (1 + r)^3 + ... $

Esse é o *modelo de dividendos descontados* (#emph[dividend discount model], DDM). Ele não exige que o investidor segure a ação para sempre; diz que o preço de venda, em qualquer data, depende dos dividendos posteriores a ela.

O processo prático tem cinco passos: entender a empresa e o setor; projetar os fluxos por um período explícito; estimar um *valor terminal* (#emph[terminal value]) para tudo o que vem depois; descontar pela taxa coerente com o risco; e comparar o resultado com o preço, testando as premissas que mais pesam.

=== 6.2 Quatro definições de fluxo

O que muda entre os modelos de valor presente é a definição do benefício. Três cuidados decorrem dela: a taxa de desconto, o resultado que a conta entrega e a informação necessária.

#table(columns: (0.9fr, 1.5fr, 0.95fr, 1.05fr, 1.5fr),
  table.header([Modelo], [Fluxo], [Taxa], [Resultado], [Quando preferir]),
  [DDM], [Dividendos pagos aos ordinaristas], [Custo do capital próprio], [Valor do capital próprio], [Dividendo ligado ao lucro; visão de minoritário],
  [FCFE], [Caixa disponível aos ordinaristas depois de investimentos e dívida], [Custo do capital próprio], [Valor do capital próprio], [Dividendo diferente da capacidade de pagar; dívida estável],
  [FCFF], [Caixa disponível a todos os financiadores], [WACC], [Valor das operações; subtrair a dívida líquida], [Dívida alta ou em mudança; FCFE negativo],
  [Lucro residual], [Lucro acima do custo do capital próprio, somado ao patrimônio inicial], [Custo do capital próprio], [Valor do capital próprio], [Sem dividendo ou com fluxo livre negativo; contabilidade confiável])

#definicao("fluxos de caixa livres")[
*FCFF* (#emph[free cash flow to the firm]): caixa das operações depois dos investimentos, antes de qualquer pagamento a credores ou acionistas.
$ "FCFF" = "lucro líquido" + "D&A" + "juros" times (1 - t) - "invest. fixo" - "invest. em giro" $
*FCFE* (#emph[free cash flow to equity]): o que resta para os acionistas depois do serviço da dívida.
$ "FCFE" = "FCFF" - "juros" times (1 - t) + "captação líquida de dívida" $
]

Quando se parte do *fluxo de caixa operacional* (CFO) em US GAAP, em que os juros já foram descontados, valem as formas $"FCFE" = "CFO" - "invest. fixo" + "captação líquida"$ e $"FCFF" = "CFO" + "juros" times (1 - t) - "invest. fixo"$. Em IFRS, confira antes onde os juros pagos foram classificados.

#exemplo("do lucro ao valor por dois caminhos")[
A Rio Largo tem 50 milhões de ações. Em milhões: lucro líquido de 120, D&A de 45, juros de 30, alíquota de 25%, investimento fixo de 70, investimento em giro de 15 e captação líquida de 20.

- FCFF: $120 + 45 + 30 times "0,75" - 70 - 15 = "102,5"$.
- FCFE: $"102,5" - "22,5" + 20 = "100,0"$.

O crescimento perpétuo é de 4%, o custo do capital próprio, 11%, o WACC, 9%, e a dívida líquida, 640.

- *Pelo FCFE*: $(100 times "1,04")\/("0,11" - "0,04") = "1.485,7"$, ou \$~29,71 por ação.
- *Pelo FCFF*: $("102,5" times "1,04")\/("0,09" - "0,04") = "2.132,0"$; menos 640, restam 1.492,0, ou \$~29,84 por ação.

Os dois caminhos chegam a valores próximos porque as premissas são compatíveis entre si. Se diferissem muito, o analista procuraria a incoerência, quase sempre no WACC ou na captação líquida.
]

#atencao[
Nunca misture fluxo e taxa. FCFF com custo do capital próprio subestima o valor; FCFE com WACC superestima. E não esqueça a ponte: o FCFF descontado dá o valor das operações, do qual se subtraem dívida, preferenciais e não controladores, somando-se o caixa, antes de dividir pelo número de ações.
]

=== 6.3 Crescimento constante: o modelo de Gordon

Se os dividendos crescem a uma taxa $g$ para sempre, a soma infinita se reduz a uma expressão simples, o *modelo de crescimento de Gordon* (#emph[Gordon growth model] ou #emph[constant growth DDM]):

$ V_0 = D_1 / (r - g) = (D_0 (1 + g)) / (r - g) $

O modelo tem três exigências: $r$ maior que $g$; $r$ e $g$ constantes; e crescimento compatível com o da economia no longo prazo, pois uma empresa que crescesse mais que o PIB para sempre acabaria maior que ele. Serve para empresas maduras, pouco cíclicas e com política estável de dividendos.

#exemplo("valor, preço e expectativas embutidas")[
Uma empresa acaba de pagar dividendo de \$~1,80. O crescimento esperado é de 4% e o retorno exigido, de 10%.

$ V_0 = ("1,80" times "1,04") / ("0,10" - "0,04") = "1,872" / "0,06" = "31,20" $

A ação é negociada a \$~36. Pelo modelo, está superavaliada. O que o mercado estaria supondo?

- *Retorno esperado* a esse preço, com $g$ de 4%: $r = D_1\/P_0 + g = "1,872"\/36 + "4%" = "9,2%"$.
- *Crescimento implícito*, com $r$ de 10%: $g = (P_0 r - D_0)\/(P_0 + D_0) = ("3,60" - "1,80")\/"37,80" = "4,76%"$.

A pergunta passa a ser econômica: crescer 4,76% para sempre é plausível para essa empresa?
]

A fórmula do retorno esperado separa duas fontes de ganho: o rendimento de dividendo projetado e o crescimento, que no modelo é também a taxa de valorização do preço.

O ponto fraco aparece no denominador. A diferença $r - g$ costuma ser de poucos pontos percentuais, e uma alteração pequena a muda muito. Para o mesmo dividendo corrente de \$~1,80:

#table(columns: (1.2fr, 1fr, 1fr, 1fr),
  table.header([Valor por ação (\$)], [$r$ de 9%], [$r$ de 10%], [$r$ de 11%]),
  [$g$ de 3%], [30,90], [26,49], [23,18],
  [$g$ de 4%], [37,44], [31,20], [26,74],
  [$g$ de 5%], [47,25], [37,80], [31,50])

Com variação de um ponto para cada lado, o valor vai de 23,18 a 47,25, mais que o dobro.

#fig("05_acoes/figuras/crescimento_valor", [À esquerda, três hipóteses para o crescimento do dividendo. À direita, valor pelo modelo de Gordon para dividendo corrente de 1,80: a curva dispara quando g se aproxima de r.], largura: 98%)

==== Parte do preço que vem do crescimento

Uma empresa que distribuísse todo o lucro e não crescesse valeria $E_1\/r$, em que $E_1$ é o lucro por ação do próximo ano. O que exceder é o *valor presente das oportunidades de crescimento* (#emph[present value of growth opportunities], PVGO):

$ V_0 = E_1 / r + "PVGO" $

Se no exemplo o lucro esperado for de \$~2,88 por ação, o valor sem crescimento é $"2,88"\/"0,10"$ = \$~28,80, e o PVGO, $"31,20" - "28,80"$ = \$~2,40. O PVGO só é positivo quando o reinvestimento rende mais que $r$. Crescer com projetos que rendem exatamente o custo de capital aumenta o tamanho, não o valor.

=== 6.4 Crescimento sustentável

De onde tirar $g$? Uma base coerente é a *taxa de crescimento sustentável* (#emph[sustainable growth rate]), a que a empresa mantém reinvestindo lucros, sem emitir ações e com estrutura de capital constante:

$ g = b times "ROE" $

em que $b$ é a *taxa de retenção* (#emph[retention rate]), igual a 1 menos o índice de distribuição. Com ROE de 15% e distribuição de 60%, $g = "0,40" times "15%" = "6%"$.

A relação mostra uma troca. Aumentar o dividendo eleva $D_1$, mas reduz a retenção e, portanto, $g$. O efeito líquido depende de o ROE superar ou não $r$. Também se pode usar a média histórica, projeções do setor ou o crescimento da economia; para o estágio final, a prudência recomenda não passar do crescimento nominal de longo prazo do país.

=== 6.5 Crescimento em vários estágios

Poucas empresas crescem a taxa constante. É mais realista supor uma fase inicial forte e uma fase madura. O *modelo de dois estágios* (#emph[two-stage DDM]) projeta cada dividendo da primeira fase e resume a segunda no valor terminal, calculado por Gordon na data em que o crescimento já é constante:

$ V_0 = sum_(t=1)^n D_t / (1 + r)^t + "TV"_n / (1 + r)^n, #h(1.5em) "TV"_n = D_(n+1) / (r - g_L) $

#exemplo("dois estágios")[
Dividendo corrente de \$~2,00; crescimento de 15% por três anos e de 4% depois; retorno exigido de 11%.

#table(columns: (0.7fr, 1.6fr, 1.1fr, 1.3fr),
  table.header([Ano], [Fluxo], [Valor], [Valor presente a 11%]),
  [1], [$"2,00" times "1,15"$], [2,3000], [2,0721],
  [2], [$"2,30" times "1,15"$], [2,6450], [2,1467],
  [3], [$"2,645" times "1,15"$], [3,0418], [2,2241],
  [3], [$"TV" = ("3,0418" times "1,04")\/"0,07"$], [45,1917], [33,0438],
  [], [*Soma*], [], [*39,49*])

O valor terminal responde por 84% do total. Quase todo o resultado depende da hipótese sobre o que acontece depois do terceiro ano.
]

#calculadora[
O fluxo do ano 3 soma o dividendo e o valor terminal: $"3,0418" + "45,1917" = "48,2335"$. Use `CF`: `CF0 = 0`, `C01 = 2,30`, `C02 = 2,645`, `C03 = 48,2335`, cada frequência igual a 1. Depois `NPV`, `I = 11`, `CPT`. O visor mostra 39,49.
]

O *modelo de três estágios* (#emph[three-stage model]) acrescenta uma fase de transição. Ela pode ser um patamar intermediário ou uma queda gradual do crescimento.

#exemplo("três estágios")[
Dividendo corrente de \$~1,00; crescimento de 20% por dois anos, 10% por mais dois e 4% em seguida; retorno exigido de 10%.

- Dividendos: 1,2000; 1,4400; 1,5840; 1,7424.
- Valores presentes: 1,0909; 1,1901; 1,1901; 1,1901. Nos anos 3 e 4 o crescimento é igual à taxa de desconto, e o valor presente não muda.
- Valor terminal no ano 4: $("1,7424" times "1,04")\/("0,10" - "0,04") = "30,2016"$; valor presente de 20,6281.
- Total: $"4,6612" + "20,6281" = "25,29"$.
]

==== O modelo H

Quando o crescimento cai de forma linear, de $g_S$ para $g_L$, ao longo de $2 H$ anos, o *modelo H* (#emph[H-model]) dá uma aproximação direta:

$ V_0 = (D_0 (1 + g_L) + D_0 times H times (g_S - g_L)) / (r - g_L) $

A primeira parcela é o valor de Gordon com crescimento maduro; a segunda, o prêmio pela fase de crescimento alto. $H$ é *metade* da duração do declínio. Com $D_0$ de \$~2,00, crescimento que cai de 15% a 4% em seis anos ($H = 3$) e $r$ de 11%: $("2,08" + 2 times 3 times "0,11")\/"0,07" = "2,74"\/"0,07"$ = \$~39,14. O modelo H aparece mais em níveis seguintes; aqui basta entender a ideia.

==== Empresas que ainda não pagam dividendos

Se os dividendos começam no futuro, aplica-se Gordon na data anterior ao primeiro pagamento e traz-se o resultado a hoje. Suponha primeiro dividendo de \$~1,50 no fim do ano 5, crescimento de 5% e $r$ de 11%. O valor no fim do ano *4* é $"1,50"\/"0,06"$ = \$~25,00, e hoje, $25\/"1,11"^4$ = \$~16,47.

==== Dois estágios com fluxo de caixa da empresa

A mecânica é idêntica para FCFE e FCFF.

#exemplo("FCFF em dois estágios")[
FCFF projetado de 40, 46 e 52 milhões; depois, crescimento de 3%. WACC de 8%, dívida de 250, caixa de 30 e 20 milhões de ações.

- Valores presentes: $"37,04" + "39,44" + "41,28" = "117,75"$, com arredondamento.
- Valor terminal: $(52 times "1,03")\/("0,08" - "0,03") = "1.071,2"$; valor presente de 850,35.
- Valor das operações: 968,11.
- Capital próprio: $"968,11" - 250 + 30 = "748,11"$, ou \$~37,41 por ação.
]

#prova[
O índice do valor terminal é a fonte número um de erro. O fluxo do ano $n + 1$ dividido por $r - g$ dá o valor no ano $n$, e deve ser descontado por $n$ períodos. Alternativas erradas costumam descontar por $n + 1$, esquecer de crescer o fluxo uma vez ou deixar de somar um dividendo intermediário. Leia também se o enunciado diz "acaba de pagar" ($D_0$) ou "pagará no próximo ano" ($D_1$).
]

=== 6.6 Lucro residual

O lucro contábil desconta o custo da dívida, mas não o custo do capital próprio. O *lucro residual* (#emph[residual income], RI) faz isso:

$ "RI"_t = E_t - r times B_(t-1) = ("ROE"_t - r) times B_(t-1) $

em que $B$ é o patrimônio por ação no início do período. O valor é o patrimônio de hoje mais o valor presente dos lucros residuais:

$ V_0 = B_0 + "RI"_1 / (1 + r) + "RI"_2 / (1 + r)^2 + ... $

A interpretação é direta. Se a empresa ganhar exatamente $r$ sobre o patrimônio, vale o patrimônio. Se ganhar mais, vale mais. O patrimônio futuro evolui por $B_t = B_(t-1) + E_t - D_t$, relação conhecida como #emph[clean surplus].

#exemplo("vantagem competitiva que dura três anos")[
Patrimônio de \$~20 por ação, ROE de 16%, retorno exigido de 10%, distribuição de metade do lucro. Depois do terceiro ano, a concorrência leva o ROE a 10%, e o lucro residual a zero.

#table(columns: (0.5fr, 1.1fr, 0.9fr, 1.1fr, 1fr, 1.1fr),
  table.header([Ano], [Patrimônio inicial], [Lucro], [Custo do capital], [RI], [Valor presente]),
  [1], [20,0000], [3,2000], [2,0000], [1,2000], [1,0909],
  [2], [21,6000], [3,4560], [2,1600], [1,2960], [1,0711],
  [3], [23,3280], [3,7325], [2,3328], [1,3997], [1,0516])

$ V_0 = 20 + "1,0909" + "1,0711" + "1,0516" = "23,21" $

O patrimônio contábil explica 86% do valor. É a diferença mais marcante em relação ao DDM, em que o valor terminal domina.
]

Se o lucro residual cresce a taxa constante, vale a forma compacta $V_0 = B_0 + (("ROE" - r) B_0)\/(r - g)$. Com $B_0$ de \$~20, ROE de 13%, $r$ de 10% e $g$ de 4%, o valor é $20 + "0,60"\/"0,06"$ = \$~30. O DDM dá o mesmo número: a retenção é $"4%"\/"13%" = "30,8%"$, o dividendo é $"2,60" times "0,692" = "1,80"$, e $"1,80"\/"0,06"$ = \$~30. Com premissas coerentes, os modelos concordam; o que muda é a parte do valor que cada um reconhece cedo.

O modelo tem um requisito: a contabilidade precisa ser confiável. Itens lançados diretamente no patrimônio, sem passar pelo resultado, e ativos mal medidos exigem ajuste.

=== 6.7 Ações preferenciais

Uma preferencial não conversível e não resgatável, com dividendo fixo e sem vencimento, é uma *perpetuidade* (#emph[perpetuity]). É o modelo de Gordon com $g$ igual a zero:

$ V_0 = D_p / r_p $

#exemplo("perpétua e com vencimento")[
*Perpétua.* Face de \$~100, dividendo de 5,5% e retorno exigido de 6,875%: $"5,50"\/"0,06875"$ = \$~80,00. O preço fica abaixo da face porque o dividendo é menor que o exigido. Se a taxa cair a 5%, o valor sobe a \$~110,00.

*Com vencimento.* Face de \$~25, dividendo anual de \$~1,75, resgate pela face em 8 anos e taxa de 6%. É a conta de um título: `N = 8`, `I/Y = 6`, `PMT = 1,75`, `FV = 25`, e `CPT PV` dá \$~26,55 em valor absoluto.
]

As *cláusulas contingentes* (#emph[contingency features]) dão a uma das partes um direito que depende de preço, data ou evento. O valor da ação com a cláusula é o da ação simples ajustado pelo valor da opção:

#table(columns: (1.15fr, 1fr, 1.1fr, 1.9fr),
  table.header([Cláusula], [Quem decide], [Efeito no valor], [Raciocínio]),
  [Resgate pela empresa (#emph[call])], [Emissor], [Diminui], [A empresa resgata quando a taxa cai; o ganho do investidor fica limitado perto do preço de resgate],
  [Venda ao emissor (#emph[put], #emph[retraction])], [Investidor], [Aumenta], [O investidor devolve quando a taxa sobe ou o risco piora; a perda fica limitada],
  [Conversão em ordinárias], [Investidor], [Aumenta], [Permite participar da alta das ordinárias])

Na preferencial do exemplo, se houver resgate possível a \$~102, o valor não chega a \$~110 quando a taxa cai a 5%, pois ninguém pagaria tanto por um papel que pode ser retirado a 102. Por isso, a fórmula $D_p\/r_p$ aplicada a uma preferencial resgatável *superestima* o valor; aplicada a uma conversível ou com opção de venda, *subestima*. A avaliação exata exige modelos de opções, fora do que se cobra aqui.

=== 6.8 Limites dos modelos

As hipóteses de crescimento são o ponto mais frágil da avaliação por valor presente. O modelo de *estágio único* falha em empresas jovens, cíclicas, em reestruturação ou que não pagam dividendos, e nada diz quando $g$ é maior ou igual a $r$. A sensibilidade a $r - g$ torna o resultado instável.

Os modelos em *vários estágios* são mais flexíveis, mas trazem outros problemas:

- A duração de cada fase é arbitrária, e a passagem brusca de uma taxa a outra raramente ocorre.
- O valor terminal concentra a maior parte do resultado e herda todas as fraquezas do modelo de estágio único.
- O risco muda ao longo da vida da empresa, mas quase sempre se usa uma única taxa $r$.
- O crescimento alto exige investimento. Projetar lucro crescente sem o investimento correspondente superestima o fluxo de caixa.
- Mais parâmetros dão aparência de precisão e facilitam ajustar a conta ao resultado desejado.

A resposta profissional não é abandonar o modelo, e sim tratá-lo como instrumento para organizar premissas: fazer tabelas de sensibilidade, montar cenários, conferir o valor terminal com um múltiplo razoável e comparar com métodos de outra família.

#mercado[
No Brasil, juros e inflação mais altos elevam $r$ e o crescimento nominal. O erro comum é misturar fluxo em termos reais com taxa nominal, ou o contrário. Fluxo nominal pede taxa nominal; fluxo real pede taxa real. A regra de coerência vale em qualquer país, mas os números brasileiros não são cobrados.
]

#resumo[
- Valor é a soma dos benefícios futuros descontados à taxa compatível com o fluxo.
- DDM, FCFE e lucro residual usam o custo do capital próprio; FCFF usa WACC e exige a ponte da dívida líquida.
- Gordon: $V_0 = D_1\/(r - g)$, para empresas maduras e com $r$ maior que $g$.
- Crescimento sustentável é a retenção multiplicada pelo ROE; crescer só cria valor se o ROE superar $r$.
- Em vários estágios, o valor terminal fica no último ano da fase anterior e é descontado por esse número de anos.
- Lucro residual parte do patrimônio e soma o que excede o custo do capital próprio.
- Preferencial perpétua simples vale $D_p\/r_p$; resgate reduz o valor, venda ao emissor e conversão aumentam.
- Os resultados são muito sensíveis a $r$, $g$ e ao valor terminal, e por isso pedem análise de sensibilidade.
]

#questoes((
  (q: [Uma ação acaba de pagar dividendo de \$~2,50. O crescimento esperado é de 3% ao ano para sempre e o retorno exigido, de 8%. O valor intrínseco é mais próximo de:],
   a: [\$~50,00.], b: [\$~51,50.], c: [\$~53,05.], r: "B",
   e: [$("2,50" times "1,03")\/("0,08" - "0,03") = "2,575"\/"0,05" = "51,50"$. A usa $D_0$ sem crescer. C cresce o dividendo duas vezes.]),
  (q: [Uma empresa pagou dividendo de \$~1,00. Ele crescerá 25% ao ano por dois anos e 5% depois. Com retorno exigido de 12%, o valor da ação é mais próximo de:],
   a: [\$~19,04.], b: [\$~20,16.], c: [\$~21,05.], r: "C",
   e: [$D_1 = "1,25"$, $D_2 = "1,5625"$ e $"TV"_2 = ("1,5625" times "1,05")\/"0,07" = "23,4375"$. Valor: $"1,1161" + "1,2456" + "18,6842" = "21,05"$. A desconta o valor terminal por três anos. B calcula o valor terminal com $D_2$ sem crescer.]),
  (q: [Uma empresa lucrou \$~90 milhões, distribuiu \$~36 milhões e tem patrimônio de \$~600 milhões. A taxa de crescimento sustentável é mais próxima de:],
   a: [6,0%.], b: [9,0%.], c: [15,0%.], r: "B",
   e: [ROE de $90\/600 = "15%"$ e retenção de $1 - 36\/90 = "60%"$, logo $g = "9%"$. A usa a taxa de distribuição, 40%. C é o ROE, que só seria o crescimento com retenção de 100%.]),
  (q: [Em milhões, uma empresa tem FCFF de 85, juros de 20, alíquota de 30% e captação líquida de dívida de 12. O FCFE é mais próximo de:],
   a: [59.], b: [77.], c: [83.], r: "C",
   e: [$85 - 20 times "0,70" + 12 = 83$. A subtrai a captação em vez de somar. B desconta os juros sem o benefício fiscal: $85 - 20 + 12$.]),
  (q: [Uma empresa em expansão não paga dividendos, terá fluxo de caixa livre negativo por muitos anos e apresenta contabilidade transparente. O modelo mais adequado é o de:],
   a: [lucro residual.], b: [crescimento constante de dividendos.], c: [fluxo de caixa livre ao acionista em estágio único.], r: "A",
   e: [O lucro residual parte do patrimônio atual e não depende de dividendos ou de fluxo livre positivo no curto prazo. B não se aplica sem dividendos estáveis. C exige fluxo positivo e crescimento constante desde já.]),
  (q: [Uma preferencial perpétua, sem opções, tem face de \$~50 e dividendo de 6,5%. Com retorno exigido de 7,5%, seu valor é mais próximo de:],
   a: [\$~43,33.], b: [\$~50,00.], c: [\$~57,69.], r: "A",
   e: [$"3,25"\/"0,075" = "43,33"$, abaixo da face porque o dividendo é menor que a taxa exigida. B supõe taxas iguais. C inverte as taxas: $"3,75"\/"0,065"$.]),
  (q: [Uma ação tem patrimônio de \$~30, ROE de 12% e retorno exigido de 9%. O lucro residual do próximo ano crescerá 3% ao ano para sempre. O valor da ação é mais próximo de:],
   a: [\$~40,00.], b: [\$~45,00.], c: [\$~60,00.], r: "B",
   e: [$"RI"_1 = ("12%" - "9%") times 30 = "0,90"$ e $V_0 = 30 + "0,90"\/("0,09" - "0,03") = 45$. A ignora o crescimento: $30 + "0,90"\/"0,09"$. C divide o lucro inteiro, \$~3,60, por 6% e não soma o patrimônio.]),
  (q: [Um analista avalia uma preferencial resgatável pelo emissor com a fórmula da perpetuidade simples. Em relação ao valor correto, o resultado provavelmente será:],
   a: [superestimado, porque a opção pertence à empresa.], b: [subestimado, porque o investidor receberá prêmio no resgate.], c: [igual, porque a opção só importa na data do exercício.], r: "A",
   e: [A empresa resgatará quando isso lhe convier, o que limita o ganho do investidor e reduz o valor. B confunde o preço de resgate com benefício líquido. C ignora que a possibilidade futura já afeta o preço de hoje.]),
  (q: [Em um modelo de crescimento constante com $r$ de 9% e $g$ de 4%, o analista eleva $g$ para 5% e mantém $D_1$. O valor estimado:],
   a: [aumenta 1%.], b: [aumenta 20%.], c: [aumenta 25%.], r: "C",
   e: [O denominador cai de 5% para 4%, e o valor é multiplicado por $5\/4 = "1,25"$. A trata a mudança como linear na taxa. B usa a queda percentual do denominador, que não é igual à alta do valor.]),
))
