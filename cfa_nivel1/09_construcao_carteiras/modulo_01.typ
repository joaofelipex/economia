#import "../estilo.typ": *

== Módulo 1 --- Risco e retorno de carteiras: parte I

#objetivos[
- Comparar as principais classes de ativos quanto a retorno, risco, liquidez e formato da distribuição.
- Medir média, variância, covariância e correlação a partir de uma série de retornos.
- Representar a aversão a risco por uma função de utilidade e por curvas de indiferença.
- Calcular o risco de carteiras com dois, três ou muitos ativos e explicar o papel da correlação.
- Identificar a carteira de mínima variância global e a fronteira eficiente.
- Combinar a linha de alocação de capital com a aversão a risco para escolher a carteira ótima de um investidor.
]

=== 1.1 Por que estudar a carteira, e não o ativo

Quem avalia um investimento isolado faz duas perguntas: quanto ele deve render e quanto esse rendimento pode variar. A teoria de carteiras acrescenta uma terceira, que muda a resposta das outras duas: como o rendimento desse ativo se comporta em relação aos demais ativos que o investidor já possui. Um ativo muito volátil pode reduzir o risco do conjunto se costuma subir quando os outros caem. Um ativo de volatilidade moderada pode não acrescentar proteção alguma se anda sempre junto com o restante.

Essa mudança de foco foi formalizada por Harry Markowitz em 1952 e é a base da chamada teoria moderna de carteiras (#emph[modern portfolio theory]). O módulo segue a ordem em que o problema se resolve na prática. Começamos descrevendo os ativos disponíveis e medindo suas características com dados. Depois descrevemos as preferências do investidor. Em seguida montamos todas as combinações possíveis de ativos arriscados, descartamos as que são dominadas e, por fim, usamos as preferências para escolher uma entre as que sobraram.

Uma convenção útil: tratamos o retorno futuro como variável aleatória. A média dessa variável é o retorno esperado (#emph[expected return]), e o desvio-padrão (#emph[standard deviation]) é a medida de risco. Usar apenas média e variância é uma simplificação, plenamente justificada quando os retornos são normais ou quando o investidor se importa só com esses dois momentos. Na próxima seção veremos em que os dados reais se afastam disso.

=== 1.2 As classes de ativos

Uma classe de ativos (#emph[asset class]) reúne investimentos com características econômicas parecidas, que respondem de modo semelhante aos mesmos eventos. As classes tradicionais são ações, renda fixa e caixa. Imóveis, commodities, private equity e fundos de hedge costumam ser agrupados como alternativos.

O registro mais longo e estudado é o do mercado norte-americano, com séries a partir de 1926. Nele aparece uma relação que a prova espera que você conheça: classes de retorno médio maior tiveram, em geral, desvio-padrão maior. Do maior para o menor retorno médio, a sequência é ações de empresas pequenas (#emph[small-cap stocks]), ações de empresas grandes (#emph[large-cap stocks]), títulos longos de empresas, títulos longos do governo e, por último, letras do Tesouro de curto prazo (#emph[Treasury bills]). Pelo desvio-padrão a ordem é quase a mesma, com uma exceção: os títulos longos do governo oscilaram um pouco mais que os de empresas, embora tenham rendido um pouco menos. O prêmio dos títulos de empresas remunera sobretudo o risco de crédito, que o desvio-padrão capta mal. As letras são a aproximação usual do ativo livre de risco (#emph[risk-free asset]).

#table(columns: (1.1fr, 0.8fr, 0.8fr, 0.8fr, 1.6fr),
  table.header([Classe], [Retorno médio], [Volatilidade], [Liquidez], [Principal fonte de risco]),
  [Ações de empresas pequenas], [Muito alto], [Muito alta], [Média ou baixa], [Resultado da empresa, ciclo econômico, custo de negociação],
  [Ações de empresas grandes], [Alto], [Alta], [Alta], [Lucros futuros e taxa de desconto],
  [Títulos de empresas], [Médio], [Média], [Média], [Taxa de juros e inadimplência],
  [Títulos públicos longos], [Médio ou baixo], [Média], [Muito alta], [Taxa de juros e inflação inesperada],
  [Letras curtas do governo], [Baixo], [Muito baixa], [Muito alta], [Reinvestimento e perda de poder de compra],
  [Alternativos], [Variável], [Subestimada nos índices], [Baixa], [Avaliação, alavancagem, escolha do gestor],
)

Três ressalvas acompanham essa tabela. A primeira é que a relação vale para janelas longas. Em períodos de cinco ou dez anos, ações já renderam menos que títulos, e é justamente essa possibilidade que explica por que as ações pagam um prêmio (#emph[risk premium]) na média. A segunda é que retornos nominais (#emph[nominal returns]) incluem inflação. Descontada a inflação, a remuneração real das letras curtas foi próxima de zero em boa parte do século XX, enquanto a das ações continuou claramente positiva. A terceira é que médias históricas são estimativas do passado, não promessas: o retorno exigido hoje depende do nível atual de juros e de preços.

==== Além da média e da variância

Se os retornos fossem normais, média e desvio-padrão descreveriam tudo. Os dados mostram dois desvios importantes. A assimetria (#emph[skewness]) dos retornos de ações costuma ser negativa: há mais quedas extremas do que altas extremas de mesmo tamanho. E a curtose (#emph[kurtosis]) é superior à da normal, o que se descreve como caudas gordas (#emph[fat tails]): eventos extremos ocorrem com frequência maior do que a curva normal prevê. A consequência prática é que o desvio-padrão, sozinho, subestima a probabilidade de perdas muito grandes.

A liquidez (#emph[liquidity]) completa a descrição. Ativos com grande diferença entre preço de compra e de venda, ou com pouco volume, custam caro para negociar e exigem retorno esperado maior. O efeito é pequeno em títulos públicos e em ações grandes de mercados desenvolvidos, e relevante em mercados emergentes, empresas pequenas e títulos privados.

#prova[A ordem entre as classes costuma aparecer em questões conceituais. Desconfie de alternativas que prometem retorno alto com risco baixo: no longo prazo, as ações renderam mais que os títulos e as letras, e também oscilaram mais. Lembre também que um retorno médio histórico alto não garante retorno futuro alto, e que a assimetria negativa e a curtose elevada são argumentos contra o uso exclusivo do desvio-padrão.]

=== 1.3 Medindo retorno e risco com dados históricos

O ponto de partida é uma série de $T$ retornos periódicos. O retorno de um período é o ganho de preço mais a renda recebida, dividido pelo preço inicial:

$ R_t = (P_t - P_(t-1) + D_t) / P_(t-1) $

A média aritmética (#emph[arithmetic mean]) estima o retorno esperado de um período isolado. A média geométrica (#emph[geometric mean]) informa a taxa constante que levaria ao mesmo patrimônio final. A geométrica nunca supera a aritmética, e a diferença cresce com a volatilidade.

A variância amostral (#emph[sample variance]) e o desvio-padrão medem a dispersão em torno da média:

$ s_i^2 = (sum_(t=1)^T (R_(i t) - overline(R)_i)^2) / (T - 1) $

O divisor $T-1$ corrige o viés que surge por usarmos a média estimada em vez da verdadeira. Se o enunciado disser que os dados formam a população inteira, o divisor passa a ser $T$.

Para saber como dois ativos se movem em conjunto usamos a covariância (#emph[covariance]):

$ "Cov"(R_i, R_j) = (sum_(t=1)^T (R_(i t) - overline(R)_i)(R_(j t) - overline(R)_j)) / (T - 1) $

O sinal da covariância é fácil de ler: positivo quando os dois ativos tendem a ficar acima ou abaixo da média ao mesmo tempo, negativo quando tendem a se compensar. O tamanho é difícil de ler, porque depende das unidades. Por isso padronizamos, dividindo pelos dois desvios-padrão, e obtemos a correlação (#emph[correlation]):

$ rho_(i j) = "Cov"(R_i, R_j) / (sigma_i sigma_j), quad -1 <= rho_(i j) <= 1 $

Da mesma relação sai a forma que mais usaremos adiante: $"Cov"(R_i, R_j) = rho_(i j) sigma_i sigma_j$.

#exemplo("estatísticas de dois ativos a partir de cinco anos de dados")[
A ação da Ipê Papéis e um fundo de títulos chamado Jatobá renderam, em cinco anos:

#table(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  table.header([Ano], [Ipê], [Jatobá], [Desvio Ipê], [Desvio Jatobá], [Produto]),
  [1], [12%], [5%], [4], [−1], [−4],
  [2], [−4%], [9%], [−12], [3], [−36],
  [3], [18%], [−1%], [10], [−7], [−70],
  [4], [6%], [7%], [−2], [1], [−2],
  [5], [8%], [10%], [0], [4], [0],
)

*Médias.* Ipê: $(12 - 4 + 18 + 6 + 8)/5 = "8%"$. Jatobá: $(5 + 9 - 1 + 7 + 10)/5 = "6%"$.

*Variâncias amostrais*, em pontos percentuais ao quadrado. Ipê: $(16 + 144 + 100 + 4 + 0)/4 = 66$, e o desvio-padrão é $sqrt(66) = "8,12%"$. Jatobá: $(1 + 9 + 49 + 1 + 16)/4 = 19$, com desvio-padrão de $sqrt(19) = "4,36%"$.

*Covariância:* $(-4 - 36 - 70 - 2 + 0)/4 = -28$. Em decimais, −0,0028.

*Correlação:* $-28 \/ ("8,124" times "4,359") = "−0,79"$.

*Leitura.* Nos anos em que a ação foi mal, o fundo de títulos foi bem, e vice-versa. A correlação de −0,79 indica que juntar os dois deve reduzir bastante o risco, o que confirmaremos na seção 1.5. Cinco observações, porém, são poucas para uma decisão real: o erro de estimação é grande.
]

#calculadora[
Para média e desvio-padrão de duas séries: `[2nd][DATA]` abre a lista; digite X01, `[ENTER]`, seta para baixo, Y01, `[ENTER]`, e assim por diante. Em `[2nd][STAT]` escolha LIN. As setas mostram $overline(x)$, $S_x$ (amostral), $sigma_x$ (populacional), as mesmas medidas de $y$, a interseção $a$, a inclinação $b$ e a correlação $r$. A covariância sai de $r times S_x times S_y$. Limpe a memória com `[2nd][CLR WORK]` antes de cada série.
]

=== 1.4 Aversão a risco, utilidade e curvas de indiferença

Imagine que alguém ofereça \$50 certos ou uma moeda que paga \$100 ou nada. O valor esperado é o mesmo. Quem escolhe os \$50 é avesso a risco (#emph[risk averse]); quem se declara indiferente é neutro a risco (#emph[risk neutral]); quem prefere a moeda é propenso a risco (#emph[risk seeking]). A teoria de carteiras supõe investidores avessos a risco. Isso não significa que eles recusem riscos: significa que só aceitam mais risco se o retorno esperado subir o suficiente. A existência de prêmios de risco positivos e a demanda por seguros são coerentes com essa hipótese.

O grau de aversão pode ser representado por uma função de utilidade (#emph[utility function]). A mais usada no Nível I é:

$ U = E(r) - 1/2 A sigma^2 $

em que $E(r)$ e $sigma$ são escritos em decimais e $A$ é o coeficiente de aversão a risco (#emph[risk aversion coefficient]). A leitura é intuitiva: a utilidade é o retorno esperado menos uma penalidade, que cresce com a variância e com o desconforto do investidor. $A$ é positivo para o avesso a risco, zero para o neutro e negativo para o propenso.

A utilidade tem uma interpretação prática. Como um ativo sem risco tem $sigma = 0$, sua utilidade é o próprio retorno. Logo, a utilidade de uma carteira arriscada é a taxa certa que deixaria o investidor igualmente satisfeito, chamada equivalente certo (#emph[certainty equivalent]). A utilidade serve para ordenar alternativas de um mesmo investidor. Comparar o número obtido por um investidor com o de outro não tem significado.

#exemplo("a mesma lista de carteiras para três investidores")[
Três carteiras estão disponíveis: P1, com retorno esperado de 6% e desvio-padrão de 8%; P2, com 9% e 15%; P3, com 14% e 25%. Calculemos a utilidade para $A = 2$, $A = 3$ e $A = 4$.

Para $A = 3$ e P2: $U = "0,09" - "0,5" times 3 times "0,15"^2 = "0,09" - "0,03375" = "5,63%"$. Repetindo a conta:

#table(columns: (1fr, 1fr, 1fr, 1fr),
  table.header([Carteira], [$A = 2$], [$A = 3$], [$A = 4$]),
  [P1 (6%; 8%)], [5,36%], [5,04%], [*4,72%*],
  [P2 (9%; 15%)], [6,75%], [*5,63%*], [4,50%],
  [P3 (14%; 25%)], [*7,75%*], [4,63%], [1,50%],
)

O menos avesso escolhe P3, o intermediário fica com P2 e o mais avesso prefere P1. Nenhuma das carteiras é melhor em termos absolutos: nenhuma domina a outra, pois quem ganha em retorno perde em risco. Se houvesse um título livre de risco pagando 5%, o investidor de $A = 4$ o preferiria às três carteiras, já que 5% supera 4,72%.
]

#atencao[O erro mais comum nessa fórmula é misturar unidades. Com percentuais inteiros (9 e 15), a conta $9 - "0,5" times 3 times 225$ produz um número absurdo. Use decimais: 0,09 e 0,15. Outro deslize é usar o desvio-padrão no lugar da variância.]

==== Curvas de indiferença

Fixe um nível de utilidade e pergunte quais pares de risco e retorno o entregam. A resposta é uma curva de indiferença (#emph[indifference curve]). Isolando o retorno esperado:

$ E(r) = U + 1/2 A sigma^2 $

Com o risco no eixo horizontal e o retorno no vertical, a curva do investidor avesso a risco é crescente e convexa. É crescente porque risco adicional precisa ser compensado, e convexa porque a compensação exigida por unidade extra de risco aumenta à medida que o risco se acumula. A inclinação em cada ponto é $A sigma$: quanto maior $A$, mais inclinada a curva para o mesmo risco. Para o neutro a risco ela é horizontal, e para o propenso é decrescente.

Curvas mais altas (mais para cima e para a esquerda) correspondem a mais utilidade, e duas curvas do mesmo investidor nunca se cruzam. O investidor com $A = 3$ do exemplo, ao nível de utilidade de 5,625%, aceita 15% de risco com retorno de 9%. Para aceitar 20% de risco no mesmo nível de satisfação, ele exigiria $"0,05625" + "0,5" times 3 times "0,20"^2 = "11,63%"$.

=== 1.5 Risco e retorno de uma carteira

O retorno de uma carteira (#emph[portfolio]) é a média dos retornos dos ativos, ponderada pelos pesos $w_i$, que somam 1:

$ E(R_p) = sum_(i=1)^N w_i E(R_i) $

O risco não segue essa regra. Como parte das oscilações de um ativo compensa as do outro, o desvio-padrão da carteira é, em geral, menor que a média ponderada dos desvios. Para dois ativos:

$ sigma_p^2 = w_1^2 sigma_1^2 + w_2^2 sigma_2^2 + 2 w_1 w_2 rho_(12) sigma_1 sigma_2 $

e o desvio-padrão é a raiz quadrada. Os dois primeiros termos são o risco próprio de cada ativo. O terceiro é o termo de interação, que aumenta o risco quando $rho > 0$ e o reduz quando $rho < 0$.

#exemplo("conferindo a fórmula com os dados históricos")[
Volte aos dados de Ipê e Jatobá, com metade do capital em cada um.

*Pela fórmula* (em pontos percentuais ao quadrado): $sigma_p^2 = "0,25" times 66 + "0,25" times 19 + 2 times "0,5" times "0,5" times (-28) = "16,5" + "4,75" - 14 = "7,25"$, e $sigma_p = "2,69%"$.

*Pela série da carteira.* Os retornos anuais da carteira são 8,5%, 2,5%, 8,5%, 6,5% e 9,0%, com média de 7% (a média entre 8% e 6%). Os quadrados dos desvios somam $"2,25" + "20,25" + "2,25" + "0,25" + "4,00" = 29$, e $29\/4 = "7,25"$.

Os dois caminhos coincidem. O risco da carteira, 2,69%, é menor que o do ativo menos arriscado, 4,36%, e muito menor que a média dos desvios, 6,24%.
]

==== O efeito da correlação

Quando $rho = +1$, a expressão vira um quadrado perfeito e $sigma_p = w_1 sigma_1 + w_2 sigma_2$: não há ganho com a combinação. Quando $rho = -1$, $sigma_p = |w_1 sigma_1 - w_2 sigma_2|$, e existe uma combinação com risco nulo, em que $w_1 = sigma_2 \/ (sigma_1 + sigma_2)$. Em todos os casos intermediários o risco fica entre esses dois extremos. Portanto, o benefício da diversificação (#emph[diversification]) existe sempre que a correlação é menor que +1. Ela não precisa ser negativa.

#exemplo("mesmos ativos, correlações diferentes")[
O ativo 1 tem retorno esperado de 8% e desvio-padrão de 12%. O ativo 2 tem 14% e 22%. A carteira aplica 60% no ativo 1 e 40% no ativo 2. O retorno esperado é $"0,6" times 8 + "0,4" times 14 = "10,4%"$, qualquer que seja a correlação.

Com $rho = "0,2"$: $sigma_p^2 = "0,36" times "0,0144" + "0,16" times "0,0484" + 2 times "0,6" times "0,4" times "0,2" times "0,12" times "0,22"$, isto é, $"0,005184" + "0,007744" + "0,002534" = "0,015462"$. O desvio-padrão é 12,43%.

#table(columns: (1.4fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  table.header([Correlação], [+1], [0,5], [0,2], [0], [−0,5], [−1]),
  [Desvio-padrão], [16,00%], [13,88%], [12,43%], [11,37%], [8,12%], [1,60%],
  [Redução ante $rho = 1$], [0], [2,12 p.p.], [3,57 p.p.], [4,63 p.p.], [7,88 p.p.], [14,40 p.p.],
)

O retorno esperado não muda ao longo da linha. A redução de risco é um ganho obtido sem sacrificar retorno, e por isso a diversificação é tratada como a principal vantagem de montar carteiras.
]

#fig("09_construcao_carteiras/figuras/correlacao", [Combinações dos ativos 1 (8%; 12%) e 2 (14%; 22%) para diferentes correlações. Quanto menor a correlação, mais a curva se desloca para a esquerda. Com $rho = +1$ a curva é uma reta; com $rho = -1$ ela toca o eixo vertical.])

==== Três ou mais ativos

A regra geral soma todos os pares:

$ sigma_p^2 = sum_(i=1)^N sum_(j=1)^N w_i w_j "Cov"(R_i, R_j) $

Na prática, some $w_i^2 sigma_i^2$ para cada ativo e $2 w_i w_j rho_(i j) sigma_i sigma_j$ para cada par distinto. Com três ativos há três variâncias e três pares. Com $N$ ativos há $N$ variâncias e $N(N-1)\/2$ covariâncias distintas, de modo que uma carteira de 50 ativos já exige 1.225 covariâncias.

#exemplo("carteira de três ativos")[
Pesos de 50%, 30% e 20%; desvios-padrão de 15%, 20% e 10%; correlações $rho_12 = "0,4"$, $rho_13 = "0,1"$ e $rho_23 = "−0,2"$.

Variâncias: $"0,25" times "0,0225" + "0,09" times "0,04" + "0,04" times "0,01" = "0,009625"$.

Pares: $2 times "0,5" times "0,3" times "0,012" = "0,0036"$\; $2 times "0,5" times "0,2" times "0,0015" = "0,0003"$\; $2 times "0,3" times "0,2" times ("−0,004") = "−0,00048"$.

Soma: 0,013045. O desvio-padrão é 11,42%, contra uma média ponderada de $"7,5" + 6 + 2 = "15,5%"$.
]

=== 1.6 Até onde vai a diversificação

Suponha $N$ ativos com pesos iguais. Seja $overline(sigma^2)$ a variância média e $overline("Cov")$ a covariância média entre pares. A variância da carteira se simplifica:

$ sigma_p^2 = overline(sigma^2) / N + (N - 1) / N overline("Cov") $

À medida que $N$ cresce, o primeiro termo tende a zero e o segundo tende à covariância média. Em uma carteira grande, a variância individual de cada ativo deixa de importar, e o que sobra é o risco compartilhado por todos. Se cada ativo tem desvio-padrão de 30% e a correlação entre pares é 0,3, a covariância média é $"0,3" times "0,09" = "0,027"$ e:

#table(columns: (1.6fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  table.header([Número de ativos], [1], [5], [20], [100], [Limite]),
  [Desvio-padrão], [30,0%], [19,9%], [17,4%], [16,6%], [16,4%],
)

Os cinco primeiros ativos eliminam a maior parte do que pode ser eliminado, e de 20 para 100 o ganho é inferior a um ponto. O piso de 16,4% não cede por mais ativos que se acrescentem. O Módulo 2 dará nome às duas parcelas: risco específico, que desaparece, e risco sistemático, que permanece.

==== Caminhos para diversificar

- *Combinar classes de ativos.* Correlações entre ações, títulos e ativos reais são menores que as correlações dentro de cada classe.
- *Usar fundos de índice e ETFs*, que entregam centenas de títulos com custo baixo.
- *Investir em outros países*, já que os ciclos econômicos não coincidem totalmente. A diversificação cambial faz parte do efeito.
- *Evitar excesso de ações do próprio empregador*, porque salário e patrimônio passam a depender da mesma empresa.
- *Avaliar cada ativo novo pelo seu efeito na carteira.* A inclusão melhora o conjunto quando o índice de Sharpe do ativo novo supera o índice de Sharpe da carteira atual multiplicado pela correlação entre os dois.
- *Comprar proteção.* Seguros e opções de venda têm retorno esperado baixo ou negativo, mas correlação negativa com a carteira.

O critério do penúltimo item merece uma conta. Se a carteira atual tem índice de Sharpe de 0,40, o ativo novo tem 0,25 e a correlação é 0,5, o mínimo exigido é $"0,40" times "0,5" = "0,20"$. Como $"0,25" > "0,20"$, uma pequena parcela do ativo novo melhora a carteira, embora ele seja pior quando visto isoladamente.

#atencao[Correlações não são constantes. Em crises elas costumam subir, justamente quando a proteção seria mais necessária. Uma carteira que parece diversificada em anos tranquilos pode revelar um único grande risco em um choque de mercado.]

=== 1.7 Fronteira de mínima variância e fronteira eficiente

Com muitos ativos, os pares possíveis de risco e retorno formam uma região no plano, o conjunto de oportunidades de investimento (#emph[investment opportunity set]). Ela é fechada à esquerda por uma curva. Para cada retorno esperado, essa curva marca a carteira de menor risco. É a fronteira de mínima variância (#emph[minimum-variance frontier]).

#definicao("fronteira eficiente")[
O ponto mais à esquerda da fronteira de mínima variância é a *carteira de mínima variância global* (#emph[global minimum-variance portfolio], GMV): nenhuma combinação de ativos arriscados tem risco menor. O trecho da curva acima da GMV é a *fronteira eficiente* (#emph[efficient frontier]): cada carteira nela oferece o maior retorno esperado para o seu nível de risco.
]

O trecho abaixo da GMV também tem variância mínima para o retorno correspondente, mas é ineficiente: na mesma vertical há outra carteira com o mesmo risco e mais retorno. Ativos individuais costumam ficar dentro da região, à direita da curva, porque um ativo sozinho carrega risco diversificável.

A fronteira eficiente tem inclinação decrescente. Perto da GMV, um pouco mais de risco compra bastante retorno adicional; à medida que se avança para a direita, cada unidade extra de risco compra menos.

#fig("09_construcao_carteiras/figuras/fronteira", [Fronteira de mínima variância de quatro ativos fictícios. O trecho cheio, acima da carteira de mínima variância global (GMV), é a fronteira eficiente. O trecho tracejado é ineficiente. A reta que sai do ativo livre de risco e tangencia a fronteira é a melhor linha de alocação de capital.])

Para dois ativos, o peso da carteira de mínima variância tem solução direta:

$ w_1^"GMV" = (sigma_2^2 - rho_12 sigma_1 sigma_2) / (sigma_1^2 + sigma_2^2 - 2 rho_12 sigma_1 sigma_2) $

#exemplo("mínima variância com dois ativos")[
Use os ativos do exemplo anterior, com $sigma_1 = "12%"$, $sigma_2 = "22%"$ e $rho = "0,2"$, de modo que a covariância é $"0,2" times "0,12" times "0,22" = "0,00528"$.

$ w_1 = ("0,0484" - "0,00528") / ("0,0144" + "0,0484" - 2 times "0,00528") = "0,04312" / "0,05224" = "82,5%" $

A carteira tem retorno esperado de $"0,825" times 8 + "0,175" times 14 = "9,05%"$ e desvio-padrão de 11,32%. Repare que ela tem *menos risco e mais retorno* que o ativo 1 sozinho (8% e 12%). O ativo 1, embora seja o menos volátil, não é uma escolha eficiente quando o ativo 2 está disponível.
]

=== 1.8 A escolha final: CAL e carteira ótima

Incluir um ativo livre de risco muda o desenho. Como $sigma_f = 0$ e a correlação com qualquer ativo é zero, a carteira que aplica $y$ na carteira arriscada $P$ e $1 - y$ no ativo livre de risco tem:

$ E(R_C) = r_f + y [E(R_P) - r_f], quad sigma_C = y sigma_P $

O risco é proporcional a $y$, e as combinações formam uma reta, a linha de alocação de capital (#emph[capital allocation line], CAL):

$ E(R_C) = r_f + (E(R_P) - r_f) / sigma_P sigma_C $

A inclinação é o prêmio por unidade de risco, o índice de Sharpe de $P$. Cada carteira arriscada gera uma CAL diferente. Todo investidor avesso a risco prefere a mais inclinada, que é a que tangencia a fronteira eficiente. Essa separação em duas etapas é o *teorema da separação em dois fundos* (#emph[two-fund separation theorem]): a composição da carteira arriscada depende só dos ativos disponíveis e é igual para todos os investidores com as mesmas estimativas; as preferências entram apenas ao decidir quanto aplicar nela e quanto no ativo livre de risco.

A segunda etapa é resolvida pela utilidade. A *carteira ótima do investidor* (#emph[optimal investor portfolio]) é o ponto em que a CAL tangencia a curva de indiferença mais alta possível. Maximizando $U$ em relação a $y$, chegamos a:

$ y^* = (E(R_P) - r_f) / (A sigma_P^2) $

A parcela arriscada aumenta com o prêmio de risco e diminui com a aversão e com a variância.

#exemplo("três investidores, uma única carteira arriscada")[
A taxa livre de risco é 4%. A carteira arriscada ótima tem retorno esperado de 12% e desvio-padrão de 20%, com índice de Sharpe de 0,40.

*Investidora Lia, $A = 4$.* $y^* = "0,08" \/ (4 times "0,04") = "50%"$. Retorno esperado: $4 + "0,5" times 8 = "8%"$. Risco: 10%. Utilidade: $"0,08" - "0,5" times 4 times "0,01" = "6%"$, melhor que os 4% certos e que os $"0,12" - "0,08" = "4%"$ da carteira arriscada pura.

*Investidor Noé, $A = 2$.* $y^* = "0,08" \/ (2 times "0,04") = "100%"$. Aplica tudo na carteira arriscada, com utilidade de 8%.

*Investidora Rute, $A = "1,25"$.* $y^* = "0,08" \/ ("1,25" times "0,04") = "160%"$. Toma emprestados 60% do próprio capital a 4% e aplica 160% na carteira arriscada. Retorno esperado de $4 + "1,6" times 8 = "16,8%"$ e risco de 32%.

As três carteiras estão sobre a mesma reta e têm o mesmo índice de Sharpe. O que muda é o ponto da reta.
]

#fig("09_construcao_carteiras/figuras/utilidade_cal", [Curvas de indiferença e linha de alocação de capital do exemplo. A investidora mais avessa ($A = 4$) tem curva mais inclinada e tangencia a reta mais perto do ativo livre de risco. O investidor com $A = 2$ tangencia exatamente na carteira arriscada.])

Posições à esquerda da carteira arriscada são chamadas de carteiras com empréstimo concedido (#emph[lending portfolios]), porque o investidor aplica parte do dinheiro em títulos livres de risco. À direita ficam as carteiras alavancadas (#emph[borrowing portfolios]).

#prova[
Três formas frequentes de cobrança. (1) Calcular o desvio-padrão de dois ativos: verifique se o enunciado deu correlação ou covariância e não esqueça o fator 2 nem a raiz quadrada. (2) Reconhecer que carteiras abaixo da GMV pertencem à fronteira de mínima variância, mas não à eficiente. (3) Prever o efeito da aversão a risco: $A$ maior significa curvas mais inclinadas, tangência mais à esquerda e menor peso em ativos arriscados. A carteira arriscada ótima, porém, não muda com $A$.
]

#mercado[
No Brasil, a referência usual de taxa livre de risco em reais é a Selic ou o CDI, e o Tesouro Selic faz o papel das letras curtas. O nível historicamente alto dessa taxa eleva o ponto de partida da CAL e ajuda a explicar a grande participação de renda fixa nas carteiras locais. Esse contexto não é cobrado na prova.
]

#resumo[
- No longo prazo, as classes com maior retorno médio também tiveram, em geral, maior volatilidade. Assimetria negativa e caudas gordas mostram que o desvio-padrão não conta toda a história.
- Covariância indica a direção do movimento conjunto; a correlação a padroniza entre −1 e +1.
- A utilidade $U = E(r) - 1/2 A sigma^2$ é o equivalente certo da carteira. Quanto maior $A$, mais inclinada a curva de indiferença.
- O retorno da carteira é uma média ponderada. O risco só é uma média ponderada quando a correlação é +1.
- Em carteiras grandes, a variância individual some e resta a covariância média.
- A GMV é a carteira arriscada de menor risco. Acima dela fica a fronteira eficiente.
- Com um ativo livre de risco, o investidor combina esse ativo com a carteira de tangência. A aversão a risco decide a proporção: $y^* = [E(R_P) - r_f] \/ (A sigma_P^2)$.
]

#questoes((
  (q: [Um investidor deve escolher entre receber \$1.000 com certeza ou participar de um sorteio que paga \$2.000 ou nada, com probabilidades iguais. Ele aceita os \$1.000. Esse comportamento é mais coerente com um investidor:],
   a: [neutro a risco.], b: [avesso a risco.], c: [propenso a risco.], r: "B",
   e: [O sorteio tem valor esperado de \$1.000, igual ao pagamento certo. Quem prefere a certeza quando os valores esperados coincidem é avesso a risco. O neutro seria indiferente entre as opções, e o propenso escolheria o sorteio.]),
  (q: [Um investidor com $A = 5$ avalia três carteiras: X, com retorno esperado de 7% e desvio-padrão de 10%; Y, com 10% e 18%; Z, com 5% e 4%. Pela função $U = E(r) - 1/2 A sigma^2$, a carteira preferida é:],
   a: [X.], b: [Y.], c: [Z.], r: "C",
   e: [As utilidades são 4,5% para X ($"0,07" - "2,5" times "0,01"$), 1,9% para Y ($"0,10" - "2,5" times "0,0324"$) e 4,6% para Z ($"0,05" - "2,5" times "0,0016"$). Y tem o maior retorno, mas a penalidade de 8,1 pontos a elimina. X tem mais retorno que Z, porém o risco adicional custa 2,1 pontos de utilidade e só acrescenta 2 pontos de retorno.]),
  (q: [Em três anos, o fundo M rendeu 4%, 10% e 1%, e o fundo N rendeu 2%, 8% e 5%. A correlação amostral entre os retornos é mais próxima de:],
   a: [0,44.], b: [0,65.], c: [0,98.], r: "B",
   e: [As médias são 5% e 5%. Os desvios são −1, 5, −4 e −3, 3, 0. A covariância amostral é $(3 + 15 + 0)/2 = 9$ e as variâncias amostrais são 21 e 9. Logo $rho = 9 \/ ("4,583" times 3) = "0,65"$. O valor 0,44 divide a covariância por $T$ e mantém desvios amostrais; 0,98 faz o contrário, com covariância amostral e desvios populacionais.]),
  (q: [Uma carteira tem 70% em um ativo com desvio-padrão de 10% e 30% em outro com desvio-padrão de 20%. A correlação é 0,25. O desvio-padrão da carteira é mais próximo de:],
   a: [10,3%.], b: [13,0%.], c: [15,0%.], r: "A",
   e: [$sigma_p^2 = "0,49" times "0,01" + "0,09" times "0,04" + 2 times "0,7" times "0,3" times "0,25" times "0,1" times "0,2" = "0,0106"$ e a raiz é 10,3%. O valor 13,0% é a média ponderada dos desvios, correta só com $rho = 1$. O valor 15,0% é a média simples, que ignora também os pesos.]),
  (q: [Combinar dois ativos arriscados, sem vendas a descoberto, produz desvio-padrão menor que a média ponderada dos desvios individuais desde que a correlação entre eles seja:],
   a: [negativa.], b: [igual a zero.], c: [menor que +1.], r: "C",
   e: [A igualdade entre o risco da carteira e a média ponderada só ocorre com $rho = +1$. Qualquer valor inferior já reduz o risco, inclusive correlações positivas como 0,8. As opções A e B descrevem casos em que há benefício, mas impõem uma condição mais restritiva que a necessária.]),
  (q: [Dois ativos não correlacionados têm desvios-padrão de 10% e 20%. Na carteira de mínima variância global, o peso do ativo menos volátil é mais próximo de:],
   a: [20,0%.], b: [66,7%.], c: [80,0%.], r: "C",
   e: [Com $rho = 0$, $w_1 = sigma_2^2 \/ (sigma_1^2 + sigma_2^2) = "0,04" \/ "0,05" = "80%"$. O valor 66,7% usa desvios em vez de variâncias (20/30), que seria a solução para $rho = -1$. O valor 20,0% é o peso do ativo mais volátil.]),
  (q: [Uma carteira situada na fronteira de mínima variância, abaixo da carteira de mínima variância global, é mais bem descrita como:],
   a: [ineficiente, pois outra carteira oferece retorno maior com o mesmo risco.],
   b: [eficiente, pois tem o menor risco para o seu nível de retorno esperado.],
   c: [impossível de obter com os ativos arriscados disponíveis.], r: "A",
   e: [No trecho inferior da fronteira existe sempre uma carteira na mesma vertical, acima da GMV, com risco igual e retorno superior. A opção B descreve corretamente a mínima variância, mas essa condição não basta para eficiência. A opção C se aplicaria a pontos à esquerda da fronteira.]),
  (q: [A carteira arriscada ótima tem retorno esperado de 11% e desvio-padrão de 16%. A taxa livre de risco é 3%. Para um investidor com $A = 5$, a proporção ótima na carteira arriscada é mais próxima de:],
   a: [10,0%.], b: [62,5%.], c: [85,9%.], r: "B",
   e: [$y^* = ("0,11" - "0,03") \/ (5 times "0,16"^2) = "0,08" \/ "0,128" = "62,5%"$. O valor 10,0% divide pelo desvio-padrão em vez da variância. O valor 85,9% esquece de subtrair a taxa livre de risco do retorno.]),
  (q: [Comparada a um investidor pouco avesso a risco, uma investidora muito avessa a risco, com as mesmas expectativas e acesso aos mesmos ativos, terá mais provavelmente curvas de indiferença:],
   a: [mais inclinadas e menor proporção da carteira arriscada ótima.],
   b: [menos inclinadas e menor proporção da carteira arriscada ótima.],
   c: [mais inclinadas e uma carteira arriscada ótima de composição diferente.], r: "A",
   e: [Maior $A$ exige mais retorno por unidade adicional de risco, o que torna a curva mais inclinada e leva a tangência para perto do ativo livre de risco. A opção B erra a inclinação. A opção C contraria a separação em dois fundos: a composição da carteira arriscada é a mesma, só muda a quantidade.]),
  (q: [Em uma carteira com número muito grande de ativos e pesos iguais, a variância média dos ativos é 0,16 e a covariância média entre pares é 0,04. O desvio-padrão da carteira tende a:],
   a: [4%.], b: [20%.], c: [40%.], r: "B",
   e: [Quando $N$ cresce, a variância da carteira converge para a covariância média, 0,04, e a raiz é 20%. O valor 4% confunde variância com desvio-padrão. O valor 40% é a raiz da variância média, que é o risco de um ativo isolado.]),
  (q: [Considerando os registros históricos de longo prazo do mercado norte-americano, a classe de ativos com maior desvio-padrão de retornos anuais é mais provavelmente a de:],
   a: [títulos longos do governo.], b: [ações de empresas grandes.], c: [ações de empresas pequenas.], r: "C",
   e: [Ações de empresas pequenas combinaram o maior retorno médio com a maior volatilidade. Ações de empresas grandes vêm em seguida. Títulos longos do governo oscilam com os juros, mas menos que as ações.]),
  (q: [Uma investidora com $A = 4$ é indiferente entre a carteira J, com retorno esperado de 8% e desvio-padrão de 10%, e a carteira K, com desvio-padrão de 20%. O retorno esperado de K é mais próximo de:],
   a: [10,0%.], b: [14,0%.], c: [16,0%.], r: "B",
   e: [A utilidade de J é $"0,08" - 2 times "0,01" = "6%"$. Para K ter a mesma utilidade, $E(r) = "0,06" + 2 times "0,04" = "14%"$. O valor 10,0% eleva ao quadrado a diferença dos desvios em vez de calcular a diferença dos quadrados. O valor 16,0% supõe retorno proporcional ao risco.]),
))
