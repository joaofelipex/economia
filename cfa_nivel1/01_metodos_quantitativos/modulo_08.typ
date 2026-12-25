#import "../estilo.typ": *
== Módulo 8 --- Retorno e risco de uma carteira

#objetivos[
- Calcular retorno esperado, variância, desvio-padrão, covariância e correlação de uma carteira, a partir de cenários ou de estimativas.
- Explicar por que a correlação, e não o risco isolado de cada ativo, determina o ganho da diversificação.
- Encontrar a carteira de mínima variância com dois ativos e situá-la na fronteira eficiente.
- Escolher a combinação ótima de um investidor com base na aversão ao risco e na linha de alocação de capital.
- Mostrar como a linha de alocação se transforma na linha de mercado de capitais quando a carteira de risco é a de mercado.
]

Uma carteira não herda o risco dos seus ativos por simples média. Se um ativo tende a ir bem quando o outro vai mal, parte das oscilações se cancela, e o conjunto pode ser menos arriscado do que o mais seguro dos componentes. Este módulo desenvolve a aritmética desse efeito e, em seguida, mostra como ela leva a uma regra de escolha. A apostila de Construção de Carteiras parte daqui para tratar do CAPM e do risco sistemático.

=== 8.1 Retorno esperado, covariância e correlação

Seja $w_i$ o peso do ativo $i$, isto é, seu valor de mercado dividido pelo valor total da carteira. Os pesos somam 1; pesos negativos representam *venda a descoberto* (#emph[short position]). O *retorno esperado da carteira* (#emph[expected portfolio return]) é a média ponderada:

$ E(R_p) = sum_(i=1)^N w_i E(R_i) $

Para o risco, é preciso saber como os ativos se movem juntos. A *covariância* (#emph[covariance]) é o valor esperado do produto dos desvios em relação às médias:

$ "Cov"(R_i, R_j) = E[(R_i - E(R_i)) (R_j - E(R_j))] $

O sinal indica a direção do movimento conjunto; o tamanho é difícil de interpretar, porque a unidade é retorno ao quadrado. A *correlação* (#emph[correlation]) padroniza a covariância e fica sempre entre $-1$ e $+1$:

$ rho_(i j) = "Cov"(R_i, R_j) / (sigma_i sigma_j) quad arrow.l.r.double quad "Cov"(R_i, R_j) = rho_(i j) sigma_i sigma_j $

A covariância de um ativo consigo mesmo é sua variância. Com histórico em vez de cenários, a *covariância amostral* soma os produtos dos desvios e divide por $n - 1$.

#exemplo("covariância a partir de cenários")[
Um analista atribui probabilidades a três cenários para uma ação e um título:

#table(columns: (1.5fr, 1.2fr, 1fr, 1fr, 1.3fr), align: center,
  table.header([Cenário], [Probabilidade], [Ação], [Título], [Produto dos desvios]),
  [Recessão], [0,25], [−10%], [6%], [−10,0],
  [Normal], [0,50], [12%], [7%], [3,0],
  [Expansão], [0,25], [26%], [2%], [−56,0],
)

+ *Médias.* Ação: $"0,25"(-10) + "0,50"(12) + "0,25"(26) = "10,0%"$. Título: $"0,25"(6) + "0,50"(7) + "0,25"(2) = "5,5%"$.
+ *Desvios.* Ação: $-20$, $2$, $16$. Título: $"0,5"$, $"1,5"$, $-"3,5"$. Os produtos estão na última coluna.
+ *Variâncias.* Ação: $"0,25"(400) + "0,50"(4) + "0,25"(256) = 166$, logo $sigma = "12,88%"$. Título: $"0,25"("0,25") + "0,50"("2,25") + "0,25"("12,25") = "4,25"$, logo $sigma = "2,06%"$.
+ *Covariância.* $"0,25"(-10) + "0,50"(3) + "0,25"(-56) = -15$ (em pontos percentuais ao quadrado, ou $-"0,0015"$ em decimais).
+ *Correlação.* $-15\/sqrt(166 times "4,25") = -15\/"26,56" = -"0,56"$.

O título tende a compensar a ação, sobretudo na expansão, quando os juros sobem.
]

#atencao[Cuidado com as unidades. Uma covariância de $-15$ em pontos percentuais ao quadrado equivale a $-"0,0015"$ em decimais (divide-se por 10.000). Misturar as duas convenções na mesma conta é erro comum e produz variâncias absurdas.]

=== 8.2 Variância da carteira

A variância não é a média ponderada das variâncias, pois depende de todas as covariâncias:

$ sigma_p^2 = sum_(i=1)^N sum_(j=1)^N w_i w_j "Cov"(R_i, R_j) $

Para dois ativos, a soma dupla tem quatro termos, dois deles iguais:

$ sigma_p^2 = w_1^2 sigma_1^2 + w_2^2 sigma_2^2 + 2 w_1 w_2 rho_12 sigma_1 sigma_2 $

Para três ativos, são três termos de variância e três pares de covariância, cada um multiplicado por 2. Em geral, uma carteira de $N$ ativos exige $N$ variâncias e $N(N-1)\/2$ covariâncias distintas. Com 100 ativos, são 100 variâncias e 4.950 covariâncias, o que explica o interesse por modelos de fatores, que reduzem o número de estimativas.

#exemplo("carteira de três ativos")[
Pesos de 50%, 30% e 20%; desvios-padrão de 18%, 10% e 5%; correlações $rho_12 = "0,4"$, $rho_13 = "0,1"$ e $rho_23 = "0,2"$.

Termos de variância:
$ "0,5"^2 ("0,0324") + "0,3"^2 ("0,0100") + "0,2"^2 ("0,0025") = "0,00810" + "0,00090" + "0,00010" = "0,00910" $
Covariâncias: $"0,4" times "0,18" times "0,10" = "0,0072"$; $"0,1" times "0,18" times "0,05" = "0,0009"$; $"0,2" times "0,10" times "0,05" = "0,0010"$. Termos cruzados:
$ 2("0,5")("0,3")("0,0072") &+ 2("0,5")("0,2")("0,0009") + 2("0,3")("0,2")("0,0010") \
 &= "0,00216" + "0,00018" + "0,00012" = "0,00246" $
A variância total é 0,01156 e o desvio-padrão, 10,75%. A média ponderada dos desvios-padrão seria 13,0%; a diferença é o efeito da diversificação.
]

=== 8.3 Correlação e diversificação

Use dois ativos que servirão até o fim do módulo: *Ações*, com retorno esperado de 12% e desvio-padrão de 20%, e *Títulos*, com 6% e 8%. A tabela mostra uma carteira meio a meio, cujo retorno esperado é sempre 9%:

#table(columns: (1.6fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: center,
  table.header([Correlação], [$+$1,0], [$+$0,5], [$+$0,1], [0,0], [−1,0]),
  [Desvio-padrão da carteira], [14,00%], [12,49%], [11,14%], [10,77%], [6,00%],
)

O retorno esperado não depende da correlação; o risco, sim. Três casos resumem a ideia, com pesos positivos nos dois ativos:

- *$rho = +1$*: o desvio-padrão da carteira é a média ponderada dos desvios-padrão. Não há benefício de diversificação.
- *$-1 < rho < +1$*: o desvio-padrão é *menor* que a média ponderada. Portanto, a diversificação ajuda sempre que a correlação é menor que $+1$; não é preciso que seja negativa.
- *$rho = -1$*: existe uma combinação de risco nulo, com $w_1 = sigma_2\/(sigma_1 + sigma_2)$. No exemplo, 28,6% em Ações, com retorno de 7,7%.

#fig("01_metodos_quantitativos/figuras/08_correlacao", [Combinações de Ações e Títulos para cinco correlações. Quanto menor a correlação, mais a curva se afasta para a esquerda.], largura: 80%)

==== O limite da diversificação

Considere $N$ ativos com pesos iguais. Com $overline(sigma^2)$ para a variância média e $overline("Cov")$ para a covariância média entre os pares,

$ sigma_p^2 = overline(sigma^2) / N + (1 - 1/N) overline("Cov") $

O primeiro termo desaparece quando $N$ cresce; o segundo tende à covariância média. Com desvio-padrão de 30% e correlação média de 0,20 (covariância média de 0,018), o risco da carteira cai de 30% com um ativo para 15,9% com 10 e 13,9% com 50, mas nunca passa abaixo de $sqrt("0,018") = "13,4%"$. O que desaparece é o risco *específico* (#emph[unsystematic risk]); o que fica é o risco *sistemático* (#emph[systematic risk]), comum a todos.

#mercado[Um investidor que diversifica apenas entre ações brasileiras elimina boa parte do risco de cada empresa, mas não os choques comuns de câmbio, juros e risco fiscal. A diversificação internacional reduz a covariância média e, com ela, o piso de risco. O ponto conceitual cai na prova; o caso brasileiro, não.]

=== 8.4 Carteira de mínima variância

Entre todas as combinações de dois ativos de risco, uma tem a menor variância. Substituindo $w_2 = 1 - w_1$ na fórmula da variância, derivando em relação a $w_1$ e igualando a zero, obtém-se:

#proposicao("mínima variância com dois ativos")[
$ w_1^* = (sigma_2^2 - "Cov"(R_1, R_2)) / (sigma_1^2 + sigma_2^2 - 2 "Cov"(R_1, R_2)), quad quad w_2^* = 1 - w_1^* $
O retorno esperado não aparece na fórmula: a carteira de mínima variância depende só dos riscos e da correlação.
]

#exemplo("mínima variância de Ações e Títulos")[
Com correlação de 0,10, a covariância é $"0,10" times "0,20" times "0,08" = "0,0016"$.
$ w_("Ações") = ("0,0064" - "0,0016") / ("0,0400" + "0,0064" - 2 times "0,0016") = "0,0048" / "0,0432" = "11,1%" $
Com 88,9% em Títulos:

- retorno esperado: $"0,111" times "12%" + "0,889" times "6%" = "6,67%"$;
- variância: $"0,111"^2 ("0,0400") + "0,889"^2 ("0,0064") + 2("0,111")("0,889")("0,0016") = "0,005867"$;
- desvio-padrão: 7,66%.

O resultado é instrutivo: incluir um pouco do ativo *mais* arriscado reduziu o risco abaixo dos 8% dos Títulos e ainda aumentou o retorno. Quem tem só Títulos está em uma posição dominada.
]

=== 8.5 Fronteira de mínima variância e fronteira eficiente

Com muitos ativos de risco, as carteiras possíveis preenchem uma região do plano risco e retorno. Para cada retorno esperado, há uma carteira de menor variância; o conjunto delas é a *fronteira de mínima variância* (#emph[minimum-variance frontier]). O ponto mais à esquerda é a *carteira global de mínima variância* (#emph[global minimum-variance portfolio]).

#definicao("fronteira eficiente (Markowitz efficient frontier)")[
Parte da fronteira de mínima variância situada na carteira global de mínima variância ou acima dela. Cada carteira eficiente oferece o maior retorno esperado para o seu nível de risco.
]

Abaixo da carteira global, a curva contém carteiras *dominadas*: para o mesmo risco, há outra com retorno maior. Um investidor avesso ao risco nunca escolheria a parte de baixo. Ativos isolados costumam ficar dentro da região, pois carregam risco que poderia ser diversificado. À medida que se sobe pela fronteira eficiente, cada unidade adicional de risco compra um acréscimo cada vez menor de retorno; por isso a curva é côncava.

Para traçar a fronteira na prática, usa-se um otimizador que recebe retornos esperados, variâncias e covariâncias. O resultado é muito sensível a pequenos erros nos retornos esperados, e o otimizador tende a concentrar a carteira nos ativos cujas estimativas estão exageradas. Limites de peso e a simulação do Módulo 9 ajudam a lidar com isso.

=== 8.6 Aversão ao risco e utilidade

A fronteira diz o que é possível; falta dizer o que é preferido. Supõe-se que o investidor seja *avesso ao risco* (#emph[risk averse]): entre dois investimentos de mesmo retorno esperado, escolhe o de menor risco, e só aceita mais risco se for compensado. O *neutro ao risco* (#emph[risk neutral]) olha só para o retorno e o *propenso ao risco* (#emph[risk seeking]) aceita pagar por ele. Uma forma simples de representar a preferência é a *função de utilidade* (#emph[utility function])

$ U = E(R) - 1/2 A sigma^2 $

em que $A$ é o *coeficiente de aversão ao risco* (#emph[risk aversion coefficient]): positivo para avessos, zero para neutros, negativo para propensos. As taxas entram em *decimais*. A utilidade serve apenas para ordenar alternativas do mesmo investidor; ela não compara pessoas.

O conjunto de pares de risco e retorno com a mesma utilidade forma uma *curva de indiferença* (#emph[indifference curve]). Para o avesso ao risco, ela é crescente e convexa: cada unidade de risco adicional exige uma compensação maior. Quanto maior $A$, mais inclinada a curva. Curvas mais altas representam mais satisfação, e curvas do mesmo investidor nunca se cruzam.

=== 8.7 Linha de alocação de capital

Introduza agora um ativo livre de risco com taxa $r_f$. Seu desvio-padrão é zero, e a covariância com qualquer ativo também. Se a fração $w$ é aplicada em uma carteira de risco $P$ e o resto no ativo livre de risco,

$ E(R_C) = r_f + w [E(R_P) - r_f] quad quad sigma_C = w sigma_P $

Eliminando $w$, obtém-se uma reta no plano risco e retorno, a *linha de alocação de capital* (#emph[capital allocation line], CAL):

$ E(R_C) = r_f + [ (E(R_P) - r_f) / sigma_P ] sigma_C $

A inclinação é o *índice de Sharpe* (#emph[Sharpe ratio]) da carteira de risco, isto é, o retorno excedente por unidade de risco total. Pontos com $w < 1$ emprestam à taxa livre de risco; com $w > 1$, tomam emprestado para comprar mais da carteira de risco.

==== A carteira de tangência

Cada carteira da fronteira gera sua própria CAL. A melhor é a mais inclinada, que apenas toca a fronteira eficiente. O ponto de contato é a *carteira ótima de risco* (#emph[optimal risky portfolio]), ou carteira de tangência.

#exemplo("comparando inclinações")[
Com $r_f = "3%"$ e os mesmos dois ativos (correlação de 0,10), calcule o índice de Sharpe de três carteiras:

#table(columns: (1.8fr, 1fr, 1fr, 1fr), align: (left, center, center, center),
  table.header([Carteira], [$E(R)$], [$sigma$], [Sharpe]),
  [Mínima variância (11,1% em Ações)], [6,67%], [7,66%], [0,479],
  [33,3% em Ações], [8,00%], [8,94%], [0,559],
  [60% em Ações], [9,60%], [12,72%], [0,519],
)

Para a do meio: variância de $"0,333"^2 ("0,0400") + "0,667"^2 ("0,0064") + 2("0,333")("0,667")("0,0016") = "0,0080"$, desvio-padrão de 8,94% e Sharpe de $("8%" - "3%")\/"8,94%" = "0,559"$. Ela é a carteira de tangência: nenhuma outra combinação dos dois ativos tem Sharpe maior. A de mínima variância é a mais segura, mas não a que melhor remunera o risco.
]

==== Quanto colocar na carteira de risco

Todos os investidores que concordam com as estimativas escolhem a *mesma* carteira de risco; eles diferem apenas na proporção aplicada nela. Essa conclusão é o *teorema da separação de dois fundos* (#emph[two-fund separation theorem]): a decisão de investimento (qual carteira de risco) separa-se da decisão de financiamento (quanto emprestar ou tomar). A proporção ótima está onde a curva de indiferença mais alta tangencia a CAL e, com a função de utilidade acima, vale

$ w^* = (E(R_P) - r_f) / (A sigma_P^2) $

#exemplo("dois investidores, uma carteira")[
A carteira de tangência tem $E(R) = "8%"$, $sigma^2 = "0,0080"$ e $r_f = "3%"$.

- *Investidora com $A = 8$:* $w^* = "0,05"\/(8 times "0,0080") = "78,1%"$. Ela aplica 21,9% no ativo livre de risco. Retorno esperado: $"3%" + "0,781" times "5%" = "6,91%"$; risco: $"0,781" times "8,94%" = "6,99%"$.
- *Investidor com $A = 4$:* $w^* = "0,05"\/(4 times "0,0080") = "156,3%"$. Ele toma emprestados 56,3% do patrimônio. Retorno esperado: 10,81%; risco: 13,98%.

A investidora mais avessa não troca Ações por Títulos dentro da carteira de risco: apenas compra menos da mesma carteira.
]

#fig("01_metodos_quantitativos/figuras/08_fronteira", [Fronteira eficiente, linha de alocação de capital e as escolhas ótimas dos dois investidores do exemplo.], largura: 86%)

=== 8.8 Do investidor individual ao mercado: a CML

Se todos os investidores tiverem as mesmas expectativas, o mesmo horizonte e acesso à mesma taxa livre de risco, todos chegarão à mesma carteira de tangência. Como tudo o que existe precisa pertencer a alguém, essa carteira só pode ser a *carteira de mercado* (#emph[market portfolio]): todos os ativos de risco, ponderados pelo valor de mercado. Na prática, usa-se um índice amplo como aproximação.

#definicao("linha de mercado de capitais (capital market line, CML)")[
A CAL cuja carteira de risco é a carteira de mercado $M$:
$ E(R_C) = r_f + [ (E(R_M) - r_f) / sigma_M ] sigma_C $
A inclinação é o *preço de mercado do risco* (#emph[market price of risk]).
]

Toda CML é uma CAL, mas nem toda CAL é uma CML. Carteiras sobre a CML são eficientes; as que ficam abaixo dela têm risco diversificável ou custo excessivo. A CML vale para carteiras *eficientes* e usa o risco *total* no eixo horizontal. Para precificar um ativo isolado, a medida é o beta, e a reta correspondente é a *linha do mercado de títulos* (#emph[security market line], SML), estudada na apostila de Construção de Carteiras.

#exemplo("posições na CML")[
Mercado com retorno esperado de 11% e desvio-padrão de 16%; $r_f = "4%"$. A inclinação é $("11%" - "4%")\/"16%" = "0,4375"$.

*Meta de risco de 12%.* Aplica-se $w = 12/16 = "75%"$ no mercado e 25% no ativo livre de risco. O retorno esperado é $"4%" + "0,4375" times "12%" = "9,25%"$.

*Posição de 125% no mercado.* Toma-se emprestado 25% do patrimônio a 4%. O retorno esperado é $"4%" + "1,25" times "7%" = "12,75%"$, com risco de 20%.

*Se o custo do empréstimo for 6%*, o retorno esperado da posição alavancada cai para $"1,25" times "11%" - "0,25" times "6%" = "12,25%"$. A reta perde inclinação à direita de $M$: de 0,4375 para $("11%" - "6%")\/"16%" = "0,3125"$.
]

#table(columns: (1.1fr, 1.7fr, 1.7fr),
  table.header([Aspecto], [CAL], [CML]),
  [Carteira de risco], [Qualquer uma, conforme as expectativas de quem investe], [Somente a carteira de mercado],
  [Expectativas], [Podem variar de um investidor para outro], [Homogêneas],
  [Inclinação], [Sharpe da carteira escolhida], [Sharpe do mercado],
  [Risco no eixo horizontal], [Total, $sigma$], [Total, $sigma$],
)

#prova[
- A fórmula da carteira de dois ativos é cobrada diretamente. Verifique se o enunciado deu *correlação* ou *covariância*: o termo cruzado é $2 w_1 w_2 "Cov"$ ou $2 w_1 w_2 rho sigma_1 sigma_2$, nunca uma mistura.
- A questão pode dar a variância e pedir o desvio-padrão. As alternativas erradas exploram a raiz esquecida.
- "Há benefício de diversificação" exige apenas $rho < 1$, não $rho < 0$.
- Na utilidade, use decimais: $sigma = "0,20"$, não 20. Com porcentagens inteiras, o fator $1/2$ precisa ser trocado por 0,005.
- A carteira global de mínima variância pertence à fronteira eficiente, mas não é, em geral, a carteira de tangência.
- A CML usa risco total; a SML usa risco sistemático.
]

#calculadora[
Para $sigma_p$ com dois ativos, guarde cada parcela na memória: calcule $w_1^2 sigma_1^2$ e tecle `STO` `1`; $w_2^2 sigma_2^2$, `STO` `2`; o termo cruzado, `STO` `3`. Some com `RCL` `1` `+` `RCL` `2` `+` `RCL` `3` `=` e tecle a raiz quadrada. Para covariância e correlação com dados históricos, digite os pares em `2nd` `DATA`, escolha `LIN` em `2nd` `STAT` e leia `r`. A covariância amostral é $r times S_x times S_y$.
]

#resumo[
- O retorno esperado da carteira é média ponderada; a variância depende também das covariâncias entre todos os pares.
- Covariância é $rho sigma_i sigma_j$; a correlação é a versão padronizada, entre $-1$ e $+1$.
- Qualquer correlação menor que $+1$ reduz o risco abaixo da média ponderada dos desvios-padrão.
- Em carteiras grandes, sobra a covariância média: o risco específico desaparece e o sistemático permanece.
- A carteira de mínima variância depende só de riscos e correlações; a fronteira eficiente começa nela.
- A CAL combina o ativo livre de risco com uma carteira de risco, e sua inclinação é o índice de Sharpe.
- Todos escolhem a carteira de tangência; a aversão ao risco define apenas o peso, $w^* = (E(R_P) - r_f)\/(A sigma_P^2)$.
- Com expectativas homogêneas, a tangência é a carteira de mercado e a CAL passa a se chamar CML.
]

#questoes((
  (q: [Uma carteira tem 70% no ativo X ($sigma = "15%"$) e 30% no ativo Y ($sigma = "25%"$). A correlação entre eles é 0,20. O desvio-padrão da carteira é mais próximo de:],
   a: [12,9%.], b: [14,1%.], c: [18,0%.], r: "B",
   e: [Variância: $"0,49" ("0,0225") + "0,09" ("0,0625") + 2("0,7")("0,3")("0,2")("0,15")("0,25") = "0,011025" + "0,005625" + "0,00315" = "0,0198"$; a raiz é 14,07%. A alternativa A omite o termo cruzado; a C é a média ponderada dos desvios-padrão, válida só com correlação de $+1$.]),
  (q: [A covariância entre os retornos de dois ativos é 0,0084 e os desvios-padrão são 14% e 20%. A correlação é mais próxima de:],
   a: [0,03.], b: [0,21.], c: [0,30.], r: "C",
   e: [$"0,0084"\/("0,14" times "0,20") = "0,0084"\/"0,028" = "0,30"$. A alternativa A é 0,028, o produto dos desvios-padrão, que é só o denominador. A B, 0,21, resulta de dividir a covariância pela variância do segundo ativo (0,04), conta de um beta e não de uma correlação.]),
  (q: [Dois ativos têm desvios-padrão iguais e correlação de 0,60. Em comparação com investir tudo em um deles, uma carteira com pesos iguais tem risco mais provavelmente:],
   a: [menor.], b: [igual.], c: [maior.], r: "A",
   e: [Com correlação menor que $+1$, o desvio-padrão da carteira fica abaixo da média ponderada, que aqui é o próprio desvio-padrão de cada ativo. Seria igual (B) apenas com $rho = 1$. Risco maior (C) não ocorre com pesos positivos e desvios iguais. Correlação positiva não impede a diversificação.]),
  (q: [O ativo 1 tem variância de 0,0400 e o ativo 2, de 0,0225. A covariância entre eles é 0,0100. O peso do ativo 1 na carteira de mínima variância é mais próximo de:],
   a: [20%.], b: [29%.], c: [71%.], r: "B",
   e: [$w_1 = ("0,0225" - "0,0100")\/("0,0400" + "0,0225" - "0,0200") = "0,0125"\/"0,0425" = "29,4%"$. A alternativa A esquece de subtrair as covariâncias do denominador ($"0,0125"\/"0,0625"$). A C é o peso do ativo 2.]),
  (q: [Três carteiras são possíveis para um investidor. A que mais provavelmente está fora da fronteira eficiente, por ser dominada por outra, tem:],
   a: [retorno esperado de 7% e desvio-padrão de 9%.], b: [retorno esperado de 9% e desvio-padrão de 12%.], c: [retorno esperado de 8% e desvio-padrão de 13%.], r: "C",
   e: [A carteira C é dominada pela B, que oferece mais retorno com menos risco. Entre A e B não há dominância: a B rende mais, mas também arrisca mais. Ambas podem ser eficientes.]),
  (q: [Um investidor tem coeficiente de aversão ao risco igual a 5 e usa $U = E(R) - 1/2 A sigma^2$. A alternativa que ele mais provavelmente escolhe tem:],
   a: [retorno esperado de 9% e desvio-padrão de 12%.], b: [retorno esperado de 12% e desvio-padrão de 20%.], c: [retorno esperado de 15% e desvio-padrão de 28%.], r: "A",
   e: [Utilidades: A, $"0,09" - "2,5" ("0,0144") = "0,054"$; B, $"0,12" - "2,5" ("0,04") = "0,020"$; C, $"0,15" - "2,5" ("0,0784") = -"0,046"$. A opção C, de maior retorno, seria a escolhida por quem ignora o risco; a B é intermediária nos dois critérios.]),
  (q: [Um investidor que combina o ativo livre de risco com a carteira ótima de risco passa a ser mais avesso ao risco. A mudança mais adequada é:],
   a: [aumentar o peso dos ativos menos voláteis dentro da carteira de risco.], b: [reduzir a fração do patrimônio aplicada na carteira de risco.], c: [migrar para uma linha de alocação de capital menos inclinada.], r: "B",
   e: [Pela separação de dois fundos, a composição da carteira de risco não depende da aversão ao risco, o que elimina A. A linha mais inclinada continua sendo a melhor para qualquer investidor avesso ao risco, o que elimina C. Muda apenas a posição sobre a mesma linha.]),
  (q: [A taxa livre de risco é de 3%, o retorno esperado do mercado é de 10% e o desvio-padrão do mercado é de 14%. O retorno esperado de uma carteira eficiente com desvio-padrão de 21% é mais próximo de:],
   a: [10,5%.], b: [13,5%.], c: [15,0%.], r: "B",
   e: [A CML dá $"3%" + ("7%"\/"14%") times "21%" = "3%" + "10,5%" = "13,5%"$. A alternativa A omite a taxa livre de risco; a C multiplica o retorno total do mercado por 1,5 ($"1,5" times "10%"$), sem descontar o custo do empréstimo.]),
  (q: [A linha de mercado de capitais é mais bem descrita como a linha de alocação de capital em que:],
   a: [o eixo horizontal mede o risco sistemático.], b: [cada investidor escolhe sua própria carteira de risco.], c: [a carteira de risco é a carteira de mercado.], r: "C",
   e: [A CML é o caso particular da CAL com a carteira de mercado, resultado de expectativas homogêneas. O risco sistemático (A) aparece na SML. Carteiras próprias (B) descrevem a CAL em geral.]),
))
