#import "estilo.typ": *

= Parte III --- Teoria de Carteiras e Precificação de Ativos

== Capítulo 8 --- Retorno, risco e utilidade
#objetivos[
  - Calcular e agregar retornos (simples, logarítmicos, reais, em moeda).
  - Aplicar a utilidade esperada e as medidas de aversão ao risco de Arrow-Pratt.
  - Reconhecer dominância estocástica e os limites da utilidade esperada.
]


=== 8.1 Retornos: definições e agregação

O #strong[retorno simples] de um ativo entre $t-1$ e $t$, incluindo rendimentos distribuídos $D_t$ (dividendos, cupons), é
$ R_t = (P_t + D_t) / P_(t-1) - 1. $
Esse é o retorno #emph[total], que difere da simples variação de preço: uma ação que sobe de 100 para 110 e paga 5 de dividendos rendeu $(110 + 5) / 100 - 1 = "15%"$, e não 10%. O #strong[retorno logarítmico] é $r_t = ln(1 + R_t)$. As duas medidas diferem pouco para variações pequenas, mas divergem nas grandes: um ganho de 50% equivale a $ln "1,5" = +"40,5%"$ e uma perda de 50%, a $ln "0,5" = -"69,3%"$ (retornos logarítmicos são simétricos em torno de zero em termos de fator de capitalização, enquanto os simples não: perder 50% exige ganhar 100% para voltar ao ponto de partida).

#strong[Agregação.] O retorno simples de uma carteira é a média ponderada dos retornos dos ativos, $R_p = sum_i w_i R_i$ (agregação #emph[entre ativos]). O retorno logarítmico soma-se #emph[no tempo]: $r_(0,T) = sum_t r_t$, enquanto o simples multiplica-se: $1 + R_(0,T) = product_t (1 + R_t)$. A escolha depende do uso: carteiras em um período usam retorno simples; modelos de séries temporais usam, em geral, retornos logarítmicos.

#strong[Retorno real, em excesso e em moeda.] O retorno #emph[real] desconta a inflação: $(1 + R) / (1 + pi) - 1$. O retorno em #emph[excesso] subtrai a taxa livre de risco: $R - r_f$. O retorno de um ativo estrangeiro para um investidor local compõe-se do retorno local e do câmbio: $(1 + R_"BRL") = (1 + R_"local")(1 + R_"câmbio")$. Uma ação americana que sobe 10% em dólares, com o dólar se valorizando 5% frente ao real, rende $"1,10" times "1,05" - 1 = "15,5%"$ em reais. Em carteiras internacionais, o câmbio é, muitas vezes, parte relevante do risco e do retorno.

=== 8.2 Distribuição dos retornos: momentos e fatos estilizados

Os momentos resumem a distribuição de $R$:

- *Média* $mu = bb(E)[R]$ e *variância* $sigma^2 = bb(E)[(R - mu)^2]$; a #strong[volatilidade] $sigma$ é a medida padrão de risco total.
- *Assimetria* $S = bb(E)[(R - mu)^3] / sigma^3$: positiva se há cauda longa à direita (ganhos extremos), negativa se à esquerda.
- *Curtose* $K = bb(E)[(R - mu)^4] / sigma^4$: a normal tem $K = 3$; $K > 3$ indica caudas mais pesadas (#emph[leptocurtose]).

Para dois ativos, $"Cov"(R_i, R_j) = sigma_(i j) = rho_(i j) sigma_i sigma_j$ com $-1 <= rho_(i j) <= 1$. A volatilidade anualiza-se, sob independência temporal, por $sigma_"anual" = sigma_"dia" sqrt(252)$.

#strong[Fatos estilizados dos retornos de ativos financeiros:]

+ *Caudas pesadas*: eventos extremos são muito mais frequentes do que na normal. O pior dia da bolsa americana, em 19 de outubro de 1987, com queda de cerca de 20%, seria, com volatilidade diária de 1%, um evento de aproximadamente 20 desvios-padrão, de probabilidade praticamente nula sob a normal.
+ *Agrupamento de volatilidade*: períodos de alta volatilidade se agrupam (Capítulo 15).
+ *Assimetria negativa* em índices de ações e *efeito alavancagem*: quedas de preço elevam a volatilidade futura.
+ *Baixa autocorrelação dos retornos*, mas alta autocorrelação dos retornos absolutos ou ao quadrado.
+ *Gaussianidade agregacional*: em horizontes mais longos (mensais, anuais), a distribuição se aproxima mais da normal, embora o risco de cauda persista.

#strong[Teste de normalidade.] A estatística de Jarque-Bera combina assimetria e curtose: $"JB" = n / 6 (S^2 + (K - 3)^2 / 4) tilde.op chi^2_2$ sob normalidade. Com $n = 250$ dias, $S = -"0,5"$ e $K = 5$: $"JB" = 250 / 6 times ("0,25" + 1) = "52,1"$, muito acima do valor crítico de 5,99 (5% de significância): rejeita-se a normalidade.

#strong[Lognormalidade.] Se os retornos logarítmicos são normais, $r tilde.op N(m, s^2)$, os #emph[preços] são lognormais, e o retorno simples esperado é $bb(E)[1 + R] = e^(m + s^2 slash 2)$. Com $m = "8%"$ e $s = "20%"$, $bb(E)[1 + R] = e^("0,08" + "0,02") = "1,1052"$: o retorno simples esperado é de 10,5%, ou 10% em taxa contínua, e excede o retorno logarítmico esperado, de 8%, exatamente pela metade da variância, $s^2 slash 2 = 2%$ (arrasto de volatilidade, Capítulo 16).

=== 8.3 Utilidade esperada

A teoria da utilidade esperada de von Neumann e Morgenstern (1944) mostra que, se as preferências do agente sobre loterias satisfazem quatro axiomas, existe uma função de utilidade $U$ tal que o agente prefere a loteria com maior $bb(E)[U(W)]$:

+ *Completude*: para quaisquer loterias A e B, o agente prefere A a B, B a A, ou é indiferente.
+ *Transitividade*: se A é preferida a B e B a C, então A é preferida a C.
+ *Continuidade*: nenhuma loteria é infinitamente melhor ou pior que outra (sempre existe uma combinação de uma loteria melhor e uma pior que iguala uma intermediária).
+ *Independência*: se A é preferida a B, então uma loteria que dá A com probabilidade $p$ e C com $1 - p$ é preferida à que dá B com $p$ e C com $1 - p$, para qualquer C.

#definicao("atitudes perante o risco")[
  O agente é #strong[avesso ao risco] se $U$ é côncava ($U'' < 0$), pois, pela desigualdade de Jensen, $bb(E)[U(W)] < U(bb(E)[W])$. O #strong[equivalente certo] $"EC"$ é o valor certo que gera a mesma utilidade que a loteria, $U("EC") = bb(E)[U(W)]$, e o #strong[prêmio de risco] é $pi_R = bb(E)[W] - "EC"$.
]

#strong[O paradoxo de São Petersburgo.] Bernoulli (1738) propõe um jogo em que uma moeda justa é lançada até sair cara; se isso ocorre no lançamento $n$, o prêmio é $2^n$. O valor esperado é $sum_(n=1)^infinity 2^n 2^(-n) = infinity$, mas quase ninguém pagaria muito para jogar. Com utilidade logarítmica, $bb(E)[ln X] = sum_(n=1)^infinity n ln 2 / 2^n = 2 ln 2$, e o equivalente certo é $e^(2 ln 2) = 4$: um agente com $U = ln W$ paga no máximo 4 para jogar. A resolução de Bernoulli, a utilidade marginal decrescente, é o primeiro argumento histórico para a aversão ao risco.

=== 8.4 Medidas de aversão ao risco

Arrow (1965) e Pratt (1964) definem duas medidas:
$ A(W) = - (U''(W)) / (U'(W)) quad "(aversão absoluta)", quad R(W) = - W (U''(W)) / (U'(W)) quad "(aversão relativa)". $
Para um risco pequeno $epsilon$ de variância $sigma^2$, o prêmio de risco é aproximadamente
$ pi_R approx 1/2 A(W) sigma^2. $

#strong[Funções de utilidade usuais.]

#table(
  columns: (1fr, 1.2fr, 1fr, 2.4fr),
  table.header([Classe], [$U(W)$], [Aversão], [Implicação]),
  [CARA (exponencial)], [$-e^(-a W)$], [$A = a$, constante], [Aversão absoluta constante: o valor monetário de risco aceito não depende da riqueza.],
  [CRRA (potência)], [$W^(1 - gamma) / (1 - gamma)$; $ln W$ se $gamma = 1$], [$R = gamma$, constante], [Fração da riqueza em risco constante; consistente com carteiras que crescem com a riqueza.],
  [Quadrática], [$W - b W^2 / 2$], [$A$ crescente em $W$], [Gera preferências média-variância, mas tem saciedade (utilidade decrescente para $W$ alto) e aversão crescente com a riqueza.],
)

#exemplo("o mesmo risco sob três utilidades")[
  Loteria 50/50: riqueza de 50 ou 150 (média 100). (i) CRRA com $gamma = 3$: $bb(E)[U] = "0,5" times 50^(-2) / (-2) + "0,5" times 150^(-2) / (-2)$, o que dá $"EC" = "67,08"$ e prêmio de risco de 32,92. A aproximação $1/2 gamma (sigma / W)^2 W = "37,5"$ erra por ser de segunda ordem. (ii) Utilidade logarítmica ($gamma = 1$): $"EC" = sqrt(50 times 150) = "86,60"$, prêmio de 13,40. (iii) CARA com $a = "0,02"$: $"EC" = -(1 / a) ln("0,5" e^(-a 50) + "0,5" e^(-a 150)) = "78,31"$, prêmio de 21,69. Quanto maior a aversão ao risco, maior o prêmio exigido para aceitar a mesma loteria.
]

#proposicao("média-variância como caso particular")[
  Se a riqueza final $W tilde.op N(mu, sigma^2)$ e a utilidade é CARA, $U = -e^(-a W)$, então $bb(E)[U] = -exp(-a mu + 1/2 a^2 sigma^2)$ e o equivalente certo é exatamente
  $ "EC" = mu - 1/2 a sigma^2. $
]

#strong[Demonstração.] Pela função geradora de momentos da normal, $bb(E)[e^(-a W)] = exp(-a mu + 1/2 a^2 sigma^2)$. O equivalente certo satisfaz $-e^(-a "EC") = -exp(-a mu + 1/2 a^2 sigma^2)$, ou seja, $"EC" = mu - 1/2 a sigma^2$. $square$

Assim, o critério média-variância do Capítulo 9, $U = mu_p - 1/2 A_r sigma_p^2$, é exato sob normalidade e utilidade exponencial, e uma aproximação de segunda ordem em geral (Taylor da utilidade). Fora da normalidade, momentos de ordem superior (assimetria, curtose) também importam: investidores gostam de assimetria positiva e detestam caudas esquerdas pesadas.

#fig("fig10_utilidade", [Utilidade côncava (CRRA, γ = 3) e loteria 50/50 entre 50 e 150: o equivalente certo (67,1) é menor que o valor esperado (100), e a diferença é o prêmio de risco.])

#exemplo("demanda por seguro")[
  Um agente com $U = ln W$ e riqueza de 100 enfrenta 20% de chance de perder 50. Sem seguro, $"EC" = 100^("0,8") times 50^("0,2") = "87,06"$. O prêmio justo é $"0,2" times 50 = 10$, e com seguro integral o agente fica com $100 - 10 = 90 > "87,06"$: contrata. Com carregamento, o prêmio máximo que aceita pagar é $100 - "87,06" = "12,94"$, isto é, 29% acima do prêmio justo. Um agente neutro ao risco não pagaria mais que 10. Assim, a aversão ao risco explica por que existe um mercado de seguros em que o segurador cobra mais do que a perda esperada.
]

=== 8.5 Dominância estocástica

Uma forma de comparar loterias sem especificar $U$ é a #strong[dominância estocástica]:

- *Primeira ordem (FSD)*: A domina B se $F_A(x) <= F_B(x)$ para todo $x$ (a distribuição de A está sempre à direita). Equivale a todo agente com $U' > 0$ preferir A.
- *Segunda ordem (SSD)*: A domina B se $integral_(-infinity)^x [F_B(t) - F_A(t)] d t >= 0$ para todo $x$. Equivale a todo agente avesso ao risco ($U' > 0$, $U'' < 0$) preferir A. Uma condição suficiente é que B seja uma #emph[dispersão com preservação da média] de A (Rothschild e Stiglitz, 1970).

#exemplo("dispersão com preservação da média")[
  A paga 50 ou 150 com iguais probabilidades; B paga 40 ou 160, com a mesma média de 100, porém mais dispersa. Todo agente avesso ao risco prefere A, qualquer que seja $U$. Em A, o desvio-padrão é 50; em B, 60. O critério média-variância concorda aqui, porque as médias são iguais e A tem menor variância. Em geral, porém, os dois critérios não coincidem: fora da normalidade ou da utilidade quadrática, uma distribuição de menor variância pode não dominar outra, pois a assimetria e as caudas também contam.
]

=== 8.6 Além da utilidade esperada

#strong[Paradoxo de Allais.] Considere as loterias: A: R\$ 1 milhão com certeza; B: 10% de R\$ 5 milhões, 89% de R\$ 1 milhão e 1% de zero; C: 11% de R\$ 1 milhão e 89% de zero; D: 10% de R\$ 5 milhões e 90% de zero. Muita gente prefere A a B e D a C. Normalizando $U(0) = 0$: preferir A a B implica $U(1) > "0,10" U(5) + "0,89" U(1)$, isto é, $"0,11" U(1) > "0,10" U(5)$; preferir D a C implica $"0,10" U(5) > "0,11" U(1)$: as duas preferências são #emph[incompatíveis] com a utilidade esperada. O axioma da independência é violado: a certeza tem um peso especial (#emph[certainty effect]).

#strong[Paradoxo de Ellsberg.] Agentes preferem apostas com probabilidades conhecidas a apostas com probabilidades desconhecidas (#emph[aversão à ambiguidade]), o que é inconsistente com crenças probabilísticas únicas. Essas evidências motivam alternativas, como a teoria do prospecto (Capítulo 11), utilidades dependentes da posição (#emph[rank-dependent]) e preferências robustas à ambiguidade.

=== 8.7 Quão avessos ao risco somos?

Estimativas de aversão relativa ao risco a partir de escolhas de carteira e de experimentos situam-se em geral entre 1 e 5. Em contraste, o #strong[quebra-cabeça do prêmio de risco das ações] (Mehra e Prescott, 1985) mostra que, com utilidade CRRA e dados de consumo agregado, é necessário um $gamma$ muito alto para explicar o prêmio histórico das ações. Em um modelo de consumo, $bb(E)[R] - r_f approx gamma "Cov"(Delta ln C, R)$. Com volatilidade do crescimento do consumo de 2%, volatilidade das ações de 18% e correlação de 0,2 (valores hipotéticos), $"Cov" = "0,02" times "0,18" times "0,2" = "0,00072"$, e um prêmio de 6% exigiria $gamma = "0,06" / "0,00072" approx 83$. Respostas teóricas incluem preferências com formação de hábito, risco de desastres raros, aversão à perda e heterogeneidade de investidores. A lição prática é que o prêmio de risco observado é maior do que o que um investidor moderadamente avesso, com consumo estável, exigiria.

#resumo[
  Retornos simples agregam-se entre ativos e logarítmicos no tempo; retornos reais e em moeda compõem-se multiplicativamente. Retornos reais têm caudas pesadas, volatilidade agrupada e assimetria, o que questiona a normalidade (Jarque-Bera). A utilidade esperada, sob os axiomas de von Neumann-Morgenstern, representa preferências; a concavidade gera aversão ao risco, medida por $A(W)$ e $R(W)$; sob normalidade e CARA, o equivalente certo é exatamente $mu - 1/2 a sigma^2$. A dominância estocástica ordena loterias sem especificar $U$. O paradoxo de Allais e o quebra-cabeça do prêmio de risco mostram os limites do modelo-base.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Confundir média aritmética com média geométrica: a segunda é a que descreve o crescimento composto da riqueza, e é menor quanto maior a volatilidade.
  - Tratar o desvio-padrão como o único risco: caudas, assimetria e liquidez também importam.
  - Somar retornos simples em vários períodos: eles se compõem, enquanto os retornos logarítmicos se somam.
]

#exercicios[
  + Um ativo cai 20% e depois sobe 25%. Calcule o retorno acumulado, o logarítmico total e o retorno geométrico por período.
  + Uma ação paga dividendo de 4, e o preço sobe de 80 para 90. Calcule o retorno total e o retorno só de preço.
  + Um fundo de ações americanas rendeu 8% em dólares, enquanto o dólar caiu 6% frente ao real. Calcule o retorno em reais.
  + Se a volatilidade diária é de 1,2%, qual a volatilidade anual aproximada (252 dias)?
  + Com $n = 500$, $S = -"0,3"$ e $K = "4,2"$, calcule a estatística de Jarque-Bera e conclua sobre a normalidade.
  + Para retornos logarítmicos $N("0,09"; "0,25"^2)$, calcule o retorno simples esperado $bb(E)[1 + R]$.
  + Utilidade $U(W) = ln W$ e loteria 50/50 entre 80 e 120. Calcule o equivalente certo e o prêmio de risco.
  + Mostre que $U(W) = ln W$ tem aversão relativa ao risco constante igual a 1.
  + Sob CARA com $a = "0,04"$ e riqueza normal com média 100 e desvio 15, calcule o equivalente certo.
  + Um agente com $U = ln W$ e riqueza de 200 enfrenta 10% de chance de perder 100. Calcule o prêmio justo e o prêmio máximo que aceitaria pagar por seguro integral.
  + Mostre, com as preferências típicas do paradoxo de Allais, que elas violam o axioma da independência.
]

== Capítulo 9 --- Teoria moderna de carteiras
#objetivos[
  - Derivar a fronteira eficiente e a Linha do Mercado de Capitais.
  - Calcular carteiras de variância mínima e tangente, e a alocação ótima.
  - Avaliar os limites práticos da otimização média-variância.
]


=== 9.1 O problema de Markowitz

Harry Markowitz (1952) formalizou a escolha de carteira como um problema de otimização em dois momentos da distribuição de retornos: o investidor deseja retorno esperado alto e variância baixa. Três hipóteses sustentam o desenvolvimento:

+ O investidor avalia carteiras apenas por $(mu_p, sigma_p)$ (preferências média-variância, exatas se os retornos são normais conjuntos ou se a utilidade é quadrática).
+ Prefere mais retorno esperado a menos e menos variância a mais (insaciabilidade e aversão ao risco).
+ O horizonte é de um período e as estimativas de $bold(mu)$ e $Sigma$ são tratadas como conhecidas.

Para $n$ ativos de risco, seja $bold(w) = (w_1, dots, w_n)^T$ o vetor de pesos, com $bold(1)^T bold(w) = 1$, $bold(mu)$ o vetor de retornos esperados e $Sigma$ a matriz de covariância, suposta definida positiva (nenhum ativo é combinação linear exata dos outros). Então
$ mu_p = bold(w)^T bold(mu), quad sigma_p^2 = bold(w)^T Sigma bold(w) = sum_(i=1)^n sum_(j=1)^n w_i w_j sigma_(i j). $
O primeiro resultado é de natureza aritmética: a variância de uma carteira contém $n$ variâncias e $n(n-1)$ covariâncias. Para $n$ grande, as covariâncias dominam, e é delas que provém o efeito da diversificação.

=== 9.2 Diversificação: o que ela elimina e o que não elimina

Considere uma carteira igualmente ponderada de $n$ ativos, com variância média $overline(sigma)^2$ e covariância média $overline(c)$. Então
$ sigma_p^2 = (overline(sigma)^2) / n + (1 - 1/n) overline(c) quad arrow.r quad overline(c) " quando " n arrow.r infinity. $
O risco que se dilui é o das variâncias individuais, isto é, o risco específico de cada ativo. O que permanece é a covariância média, o risco comum a todos, que não é eliminado por diversificar.

#exemplo("quanto a diversificação ajuda")[
  Ativos com $sigma = "30%"$ e correlação média $rho = "0,3"$, de modo que $overline(c) = "0,3" times "0,09" = "0,027"$. A volatilidade da carteira igualmente ponderada, em função de $n$:

  #table(
    columns: (auto, auto, auto, auto, auto, auto, auto),
    table.header([$n$], [1], [2], [10], [30], [100], [$infinity$]),
    [$sigma_p$], [30,0%], [24,2%], [18,2%], [17,1%], [16,6%], [16,4%],
  )

  Com dez ativos já se obtém mais de 85% da redução possível; depois de algumas dezenas, o ganho adicional é pequeno. O piso de 16,4% é $sqrt(overline(c))$: é o risco que sobra quando as correlações são positivas. Estudos clássicos de ações americanas (Evans e Archer, 1968; Elton e Gruber, 1977) encontram o mesmo padrão.
]

#fig("fig11_diversificacao", [Volatilidade de uma carteira igualmente ponderada em função do número de ativos (σ = 30% por ativo, correlação média de 0,3).])

=== 9.3 Dois ativos: a geometria da diversificação

Com dois ativos, e peso $w$ no ativo 1,
$ sigma_p^2 = w^2 sigma_1^2 + (1 - w)^2 sigma_2^2 + 2 w (1 - w) rho sigma_1 sigma_2. $
No plano $(sigma_p, mu_p)$, a curva traçada ao variar $w$ depende de $rho$:

- $rho = 1$: segmento de reta entre os dois ativos; não há ganho de diversificação.
- $-1 < rho < 1$: curva côncava à esquerda da reta; quanto menor $rho$, mais ela se curva.
- $rho = -1$: dois segmentos que tocam o eixo vertical; é possível anular o risco.

Derivando $sigma_p^2$ em relação a $w$ e igualando a zero obtém-se a carteira de variância mínima global (GMV):
$ w_1^"MV" = (sigma_2^2 - rho sigma_1 sigma_2) / (sigma_1^2 + sigma_2^2 - 2 rho sigma_1 sigma_2). $
No caso $rho = -1$, $w_1 = sigma_2 / (sigma_1 + sigma_2)$ e $sigma_p = 0$.

#exemplo("valores numéricos")[
  Ativo 1: $mu_1 = "10%"$, $sigma_1 = "15%"$. Ativo 2: $mu_2 = "14%"$, $sigma_2 = "25%"$.

  #table(
    columns: (auto, auto, auto, auto),
    table.header([$rho$], [Pesos (1, 2) da GMV], [Volatilidade da GMV], [Retorno esperado da GMV]),
    [0,3], [82,0% / 18,0%], [14,31%], [10,72%],
    [-0,5], [66,3% / 33,7%], [9,28%], [11,35%],
  )

  Para $rho = "0,3"$, $w_1 = ("0,0625" - "0,01125") / ("0,0225" + "0,0625" - "0,0225") = "0,82"$. A volatilidade de 14,3% é menor que a do ativo menos arriscado (15%), o que é impossível numa carteira de um único ativo: o ativo 2, bem mais arriscado, #emph[reduz] o risco da carteira porque suas oscilações não coincidem com as do ativo 1. Com $rho = 1$ e sem venda a descoberto, a carteira de ativos arriscados não teria essa propriedade, e a matriz $Sigma$ seria singular (os ativos seriam redundantes).
]

#fig("fig12_dois_ativos", [Combinações de dois ativos (μ₁ = 10%, σ₁ = 15%; μ₂ = 14%, σ₂ = 25%) para diferentes correlações. GMV: carteira de variância mínima.])

=== 9.4 A fronteira eficiente com $n$ ativos

Para um retorno-alvo $m$, a carteira de menor variância resolve
$ min_(bold(w)) 1/2 bold(w)^T Sigma bold(w) quad "s.a." quad bold(w)^T bold(mu) = m, quad bold(w)^T bold(1) = 1. $
O Lagrangiano é $cal(L) = 1/2 bold(w)^T Sigma bold(w) - lambda (bold(w)^T bold(mu) - m) - gamma (bold(w)^T bold(1) - 1)$, e a condição de primeira ordem $Sigma bold(w) = lambda bold(mu) + gamma bold(1)$ dá
$ bold(w) = lambda Sigma^(-1) bold(mu) + gamma Sigma^(-1) bold(1). $
Definindo as constantes escalares
$ A = bold(1)^T Sigma^(-1) bold(mu), quad B = bold(mu)^T Sigma^(-1) bold(mu), quad C = bold(1)^T Sigma^(-1) bold(1), quad D = B C - A^2 > 0, $
e impondo as duas restrições, obtém-se $lambda = (C m - A) / D$ e $gamma = (B - A m) / D$. Substituindo, a variância mínima para o retorno $m$ é
$ sigma^2 (m) = (C m^2 - 2 A m + B) / D = C / D (m - A / C)^2 + 1 / C. $

#proposicao("forma da fronteira")[
  No plano $(sigma^2, m)$ a fronteira é uma parábola; no plano $(sigma, m)$ é a #strong[metade direita de uma hipérbole], com vértice na GMV, que tem retorno $A/C$ e variância $1/C$, e pesos $bold(w)_"MV" = Sigma^(-1) bold(1) / C$. O trecho com $m > A/C$ é a #strong[fronteira eficiente]\; o trecho com $m < A/C$ é ineficiente, pois há uma carteira com mesmo risco e retorno maior.
]

#proposicao("teorema dos dois fundos")[
  Como $bold(w)$ é função linear de $m$, qualquer carteira da fronteira é combinação de duas carteiras da fronteira. Logo, dois "fundos" bastam para que investidores com preferências distintas atinjam toda a fronteira.
]

=== 9.5 Ativo livre de risco e carteira tangente

Seja $r_f$ a taxa livre de risco. O investidor aloca $w_0$ ao ativo livre de risco e o restante às carteiras de risco, com $w_0 = 1 - bold(1)^T bold(w)$. O retorno esperado é $r_f + bold(w)^T (bold(mu) - r_f bold(1))$. Para um excesso de retorno alvo $m - r_f$, o problema de minimizar a variância dá
$ bold(w) = (m - r_f) / H dot Sigma^(-1) (bold(mu) - r_f bold(1)), quad H = (bold(mu) - r_f bold(1))^T Sigma^(-1) (bold(mu) - r_f bold(1)). $
Daí $sigma_p = |m - r_f| / sqrt(H)$ ou, equivalentemente,
$ m = r_f + sqrt(H) sigma_p. $
A fronteira de carteiras com o ativo livre de risco é uma #strong[reta] (a Linha do Mercado de Capitais, CML), cuja inclinação $sqrt(H)$ é o #strong[maior índice de Sharpe] alcançável. A carteira de ativos de risco sobre essa reta é a #strong[carteira tangente],
$ bold(w)_T = (Sigma^(-1) (bold(mu) - r_f bold(1))) / (bold(1)^T Sigma^(-1) (bold(mu) - r_f bold(1))). $
Ela só é uma carteira "investível" (pesos que somam 1, com retorno acima do da GMV) se $r_f < A/C$, o retorno da GMV; se $r_f$ fosse maior, a tangência ocorreria no ramo ineficiente da hipérbole.

Para dois ativos, a tangente tem forma fechada: $w_1 prop (mu_1 - r_f) sigma_2^2 - (mu_2 - r_f) rho sigma_1 sigma_2$ e $w_2 prop (mu_2 - r_f) sigma_1^2 - (mu_1 - r_f) rho sigma_1 sigma_2$, normalizados para somar 1.

#exemplo("carteira tangente")[
  Dados do exemplo anterior, com $rho = "0,3"$ e $r_f = "6%"$: $w_1 prop "0,04" times "0,0625" - "0,08" times "0,01125" = "0,0016"$ e $w_2 prop "0,08" times "0,0225" - "0,04" times "0,01125" = "0,00135"$. Normalizando, $w_1 = "54,2%"$ e $w_2 = "45,8%"$. A carteira tangente tem retorno esperado de 11,83%, volatilidade de 15,9% e Sharpe de 0,367, melhor que o de qualquer dos ativos isolados (0,267 e 0,32).
]

#fig("fig13_fronteira", [Fronteira eficiente e Linha do Mercado de Capitais (ρ = 0,3; taxa livre de risco de 6%). A carteira tangente maximiza o índice de Sharpe.])

=== 9.6 Separação e escolha ótima do investidor

#proposicao("teorema da separação (Tobin, 1958)")[
  Na presença de um ativo livre de risco, todos os investidores que usam o critério média-variância mantêm a #emph[mesma] carteira de ativos de risco, a tangente. A decisão se separa em duas etapas: (i) determinar a carteira tangente, igual para todos; (ii) decidir quanto alocar a ela e ao ativo livre de risco, o que depende da aversão ao risco.
]

Com utilidade média-variância $U = mu_c - 1/2 A_r sigma_c^2$ (aqui $A_r$ é o coeficiente de aversão ao risco) e fração $y$ na carteira tangente, o retorno e a variância da carteira completa são $mu_c = r_f + y (mu_T - r_f)$ e $sigma_c^2 = y^2 sigma_T^2$. Maximizando em $y$:
$ y^* = (mu_T - r_f) / (A_r sigma_T^2). $

#exemplo("alocação ótima")[
  Com $mu_T = "11,83%"$, $sigma_T = "15,9%"$ e $r_f = "6%"$: para $A_r = 4$, $y^* = "0,0583" / (4 times "0,0253") approx "57,6%"$ na carteira tangente e 42,4% no ativo livre de risco. Um investidor menos avesso ($A_r = 2$) teria $y^* approx 115%$, isto é, alavancaria a carteira tangente tomando emprestado à taxa livre de risco.
]

=== 9.7 Restrições e extensões

Sem a hipótese de venda a descoberto, exige-se $w_i >= 0$, e o problema deixa de ter solução em forma fechada: resolve-se por programação quadrática com as condições de Kuhn-Tucker. A fronteira restrita fica #emph[abaixo] da irrestrita (toda restrição só piora ou mantém o ótimo), e algumas das carteiras da fronteira passam a ter pesos zero em alguns ativos. Restrições práticas incluem limites de concentração, de turnover, de exposição setorial e de custos de transação.

=== 9.8 O problema do erro de estimação

Na prática, $bold(mu)$ e $Sigma$ são estimados, e o otimizador trata estimativas como verdades. Três fatos centrais:

- *Sensibilidade a $bold(mu)$*: pequenas mudanças nos retornos esperados alteram muito os pesos ótimos, e o otimizador tende a concentrar-se nos ativos cujo erro de estimação é favorável (Michaud, 1989, chama-o de "maximizador de erros"). Chopra e Ziemba (1993) mostram que, em ordem de grandeza, erros nas médias são muito mais danosos que erros nas variâncias, e esses mais que nas covariâncias.
- *Dimensão*: a matriz $Sigma$ tem $n(n+1)/2$ parâmetros distintos; com $n$ grande e poucas observações ela é mal condicionada ou singular. Estimadores de #emph[encolhimento] (Ledoit e Wolf, 2004) misturam a covariância amostral com uma estrutura mais simples.
- *Evidência fora da amostra*: DeMiguel, Garlappi e Uppal (2009) comparam diversas carteiras otimizadas com a regra ingênua $1/n$ e encontram que, em amostras realistas, nenhuma delas a supera de forma consistente. A regra simples é um #emph[benchmark] difícil de bater.

Respostas práticas: restringir pesos; usar estimativas de equilíbrio como ponto de partida (modelo de Black-Litterman, Capítulo 17); minimizar a variância, que independe de $bold(mu)$; e adotar carteiras de #emph[risk parity].

#atencao[
  A otimização média-variância é uma #emph[ferramenta de raciocínio] antes de ser uma máquina de gerar pesos. A lição de maior valor é a estrutural: o risco de uma carteira vem das covariâncias, e o ativo deve ser avaliado pelo que acrescenta ao risco do conjunto, não pelo risco que tem sozinho.
]

#resumo[
  A variância de uma carteira é determinada principalmente pelas covariâncias, e a diversificação elimina o risco específico, mas não o comum. A fronteira eficiente é uma hipérbole no plano $(sigma, mu)$ e vale o teorema dos dois fundos. Com um ativo livre de risco, a fronteira é uma reta (CML) de inclinação igual ao maior Sharpe, a carteira de risco ótima é a tangente para todos, e a aversão ao risco determina apenas a fração alocada a ela. O erro de estimação limita a aplicação direta, e a regra $1/n$ é um #emph[benchmark] exigente.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Tratar retornos esperados estimados como se fossem conhecidos: o otimizador amplifica os erros de estimação e produz carteiras extremas.
  - Acreditar que a diversificação elimina todo o risco: ela elimina o idiossincrático, não o sistemático.
  - Supor que correlações são estáveis: em crises elas costumam subir justamente quando a diversificação é mais necessária.
]

#exercicios[
  + Calcule a volatilidade de uma carteira 50/50 de dois ativos com $sigma = "20%"$ e $rho = "0,5"$.
  + Mostre que, com $rho = -1$, é possível obter variância zero. Quais os pesos se $sigma_1 = "10%"$ e $sigma_2 = "30%"$?
  + Para $sigma_1 = "20%"$, $sigma_2 = "40%"$ e $rho = 0$, obtenha os pesos e a volatilidade da GMV.
  + Uma carteira igualmente ponderada de 20 ativos tem $sigma = "25%"$ para cada ativo e covariância média de 0,0125. Calcule sua volatilidade e o limite quando $n arrow.r infinity$.
  + Com $mu_1 = "8%"$, $mu_2 = "12%"$, $sigma_1 = "10%"$, $sigma_2 = "20%"$, $rho = 0$ e $r_f = "4%"$, determine a carteira tangente e seu Sharpe.
  + Um investidor com $A_r = 4$ considera uma carteira tangente de retorno 10% e volatilidade 15%, com $r_f = "6%"$. Qual a fração ótima na carteira de risco?
  + Explique, sem fórmulas, o teorema da separação e por que ele implica que gestores de fundos de risco não precisam conhecer a aversão ao risco do cliente para montar a carteira de ativos de risco.
  + Por que a fronteira com restrição de venda a descoberto não pode estar acima da fronteira sem restrição?
]

== Capítulo 10 --- CAPM e modelos de fatores
#objetivos[
  - Derivar o CAPM e estimar e ajustar betas.
  - Distinguir CAPM, APT e modelos de fatores (Fama-French).
  - Avaliar alfas com rigor estatístico.
]


=== 10.1 Risco sistemático e idiossincrático

Seja $R_M$ o retorno de uma carteira de referência (o mercado). Projetando o retorno de um ativo sobre $R_M$,
$ R_i - r_f = alpha_i + beta_i (R_M - r_f) + epsilon_i, quad bb(E)[epsilon_i] = 0, quad "Cov"(epsilon_i, R_M) = 0, $
com $beta_i = "Cov"(R_i, R_M) / "Var"(R_M)$. Como o resíduo é não correlacionado com o mercado, a variância se decompõe em
$ sigma_i^2 = underbrace(beta_i^2 sigma_M^2, "sistemático") + underbrace(sigma_epsilon^2, "idiossincrático"). $
O $R^2$ da regressão, $beta_i^2 sigma_M^2 / sigma_i^2 = rho_(i M)^2$, é a fração do risco explicada pelo mercado. Numa carteira bem diversificada, os resíduos se compensam e o risco idiossincrático tende a zero, de modo que o risco que o investidor suporta é o #emph[sistemático]. Como esse risco idiossincrático pode ser eliminado sem custo por diversificação, o mercado não tem motivo para remunerá-lo.

#exemplo("decomposição do risco")[
  $sigma_M = "15%"$, $sigma_i = "24%"$ e $rho_(i M) = "0,75"$. Então $beta_i = rho sigma_i / sigma_M = "0,75" times "0,24" / "0,15" = "1,2"$. A variância total é $"0,0576"$; a parte sistemática é $"1,44" times "0,0225" = "0,0324"$ (56,25%); a idiossincrática é $"0,0252"$ (43,75%), equivalente a uma volatilidade residual de 15,9%. Quase metade do risco do ativo é diversificável.
]

Duas propriedades úteis: o beta de uma carteira é a média ponderada dos betas dos ativos, $beta_p = sum_i w_i beta_i$ (linearidade da covariância), e o beta do próprio mercado é 1, o do ativo livre de risco é 0.

=== 10.2 Hipóteses do CAPM

O CAPM (Sharpe, 1964; Lintner, 1965; Mossin, 1966) assume:

+ Investidores avessos ao risco, que escolhem por média-variância em um período.
+ #strong[Expectativas homogêneas]: todos têm as mesmas estimativas de $bold(mu)$ e $Sigma$.
+ É possível emprestar e tomar emprestado sem limite à mesma taxa livre de risco $r_f$.
+ Mercado sem fricções: sem impostos nem custos de transação; ativos infinitamente divisíveis; investidores são tomadores de preço.
+ Todos os ativos são negociáveis e estão incluídos na carteira de mercado.

=== 10.3 Derivação do CAPM

Com expectativas homogêneas, todos enxergam a mesma fronteira e, pelo teorema da separação, todos mantêm a carteira tangente. Em equilíbrio, a soma das posições deve ser igual à oferta total de ativos; logo, a carteira tangente é a #strong[carteira de mercado] $M$ (cada ativo com peso proporcional ao seu valor de mercado).

#proposicao("CAPM")[
  Em equilíbrio, para todo ativo $i$,
  $ bb(E)[R_i] - r_f = beta_i (bb(E)[R_M] - r_f), quad beta_i = sigma_(i M) / sigma_M^2. $
]

#strong[Demonstração.] Forme a carteira $P(epsilon)$ com fração $epsilon$ no ativo $i$ e $1 - epsilon$ em $M$. Então
$ mu_P = epsilon mu_i + (1 - epsilon) mu_M, quad sigma_P^2 = epsilon^2 sigma_i^2 + (1 - epsilon)^2 sigma_M^2 + 2 epsilon (1 - epsilon) sigma_(i M). $
Quando $epsilon$ varia, $P(epsilon)$ traça uma curva no plano $(sigma, mu)$ que contém o ponto $M$ em $epsilon = 0$ e nunca fica acima da CML (que é a fronteira). Como $M$ está sobre a CML, a curva é #emph[tangente] à CML em $M$: as inclinações coincidem em $epsilon = 0$. Calculando:
$ (d mu_P) / (d epsilon) lr(|)_(epsilon = 0) = mu_i - mu_M, quad (d sigma_P) / (d epsilon) lr(|)_(epsilon = 0) = (sigma_(i M) - sigma_M^2) / sigma_M. $
A inclinação da curva em $M$ é a razão entre elas, e a da CML é $(mu_M - r_f) / sigma_M$. Igualando:
$ ((mu_i - mu_M) sigma_M) / (sigma_(i M) - sigma_M^2) = (mu_M - r_f) / sigma_M. $
Resolvendo, $mu_i - mu_M = (mu_M - r_f)(beta_i - 1)$, ou seja, $mu_i - r_f = beta_i (mu_M - r_f)$. $square$

Uma leitura equivalente: o prêmio de risco de cada ativo é proporcional à sua #emph[contribuição marginal ao risco da carteira de mercado]\; como a variância do mercado é $sigma_M^2$, essa contribuição é $sigma_(i M)$, e o preço do risco, $(mu_M - r_f) / sigma_M^2$, é o mesmo para todos os ativos.

=== 10.4 A Linha do Mercado de Títulos e a Linha do Mercado de Capitais

#table(
  columns: (auto, 1fr, 1fr),
  table.header([], [CML], [SML]),
  [Eixo horizontal], [Volatilidade $sigma$ (risco total)], [Beta (risco sistemático)],
  [Aplica-se a], [Carteiras eficientes (combinações de $r_f$ e $M$)], [Qualquer ativo ou carteira, eficiente ou não],
  [Equação], [$mu_p = r_f + (mu_M - r_f) / sigma_M sigma_p$], [$mu_i = r_f + beta_i (mu_M - r_f)$],
  [Inclinação], [Sharpe do mercado], [Prêmio de risco de mercado],
)

Um ativo acima da SML tem alfa positivo (retorno esperado maior que o exigido pelo seu risco sistemático): é "barato", e sua demanda faria o preço subir até o alfa desaparecer. Abaixo da SML, é "caro".

#exemplo("custo do capital próprio e alfa")[
  Com $r_f = "6%"$, prêmio de mercado de 5% e $beta = "1,2"$, o retorno exigido é $"6%" + "1,2" times "5%" = "12%"$. Se a expectativa de retorno do analista para o ativo é 13,5%, o alfa esperado é de 1,5 ponto percentual.
]

#fig("fig14_sml", [Linha do Mercado de Títulos com valores hipotéticos: um ativo acima da linha tem alfa positivo, e abaixo da linha, negativo.])

=== 10.5 Estimação do beta

O beta estima-se pela regressão (em excesso de retorno) de $R_i$ sobre $R_M$ numa janela de dados, frequentemente 60 meses ou 2 anos de dados semanais. O estimador é $hat(beta) = hat("Cov")(R_i, R_M) / hat("Var")(R_M)$ e tem erro-padrão que deve ser reportado. Cuidados:

- *Escolha do índice*: o índice usado no lugar da carteira de mercado verdadeira (Ibovespa, por exemplo) afeta o beta, e o Ibovespa é concentrado em poucas ações.
- *Janela e frequência*: dados diários de ações pouco líquidas subestimam o beta (negociação não sincronizada); janelas curtas têm erro alto.
- *Instabilidade*: betas variam no tempo. Blume (1971) mostra que betas estimados tendem à média 1; um ajuste usual é $beta_"aj" = 2/3 hat(beta) + 1/3$.
- *Alavancagem*: o beta do capital próprio inclui o risco financeiro. Hamada (1972) relaciona o beta alavancado ao desalavancado:
  $ beta_L = beta_U [1 + (1 - tau) D / E]. $
  Para comparar empresas de endividamento diferente, desalavanca-se, tira-se a média por setor e realavanca-se com a estrutura-alvo.

#exemplo("beta desalavancado")[
  Setor com $beta_U = "0,80"$, empresa com $D slash E = "0,5"$ e alíquota de 34%: $beta_L = "0,80" times [1 + "0,66" times "0,5"] = "1,064"$. Beta bruto estimado de 1,40 tem valor ajustado $2/3 times "1,40" + 1/3 = "1,267"$.
]

=== 10.6 Testes e críticas

#strong[Testes de série temporal] (Black, Jensen e Scholes, 1972) estimam $alpha_i$ para carteiras e testam $alpha_i = 0$, individualmente ou em conjunto (teste GRS de Gibbons, Ross e Shanken, 1989). #strong[Testes de corte transversal] (Fama e MacBeth, 1973) regridem retornos médios sobre betas e testam se o intercepto é $r_f$ e a inclinação, o prêmio de risco. Resultados típicos:

- A relação é positiva, mas a SML estimada é mais #emph[plana] do que a prevista: ativos de beta baixo rendem mais, e os de beta alto menos, que o CAPM prevê (Black, Jensen e Scholes, 1972; Frazzini e Pedersen, 2014, interpretam isso por restrições de alavancagem).
- O beta não explica sozinho o corte transversal: tamanho, valor e momento têm poder explicativo adicional.

#strong[Crítica de Roll (1977).] A carteira de mercado do CAPM inclui todos os ativos (imóveis, capital humano, ativos no exterior). Como é inobservável, o CAPM é #emph[em princípio] infalsificável: testar contra um índice testa a eficiência desse índice, não a teoria. #strong[Variantes]: o CAPM sem ativo livre de risco, ou de beta zero (Black, 1972), substitui $r_f$ pelo retorno de uma carteira de beta zero; o CAPM intertemporal (Merton, 1973) acrescenta fatores que cobrem variações nas oportunidades de investimento.

=== 10.7 APT: precificação por arbitragem

Ross (1976) parte de uma estrutura de fatores para os retornos,
$ R_i = bb(E)[R_i] + sum_(k=1)^K b_(i k) F_k + epsilon_i, $
com fatores $F_k$ de média zero, resíduos $epsilon_i$ não correlacionados entre si e com os fatores. A ideia é de #emph[arbitragem]: um ativo cujo preço desvie da relação linear com as exposições permite montar uma carteira sem investimento líquido, sem risco, e com lucro positivo.

#proposicao("APT (esboço)")[
  Considere carteiras de custo zero ($sum_i w_i = 0$) com exposição nula a todos os fatores ($sum_i w_i b_(i k) = 0$ para todo $k$) e resíduo diversificado (pesos pequenos em muitos ativos). Seu retorno é aproximadamente determinístico: $sum_i w_i bb(E)[R_i]$. Na ausência de arbitragem, esse retorno deve ser zero. Pela álgebra linear, isso implica que o vetor de retornos esperados pertence ao espaço gerado por $bold(1)$ e pelas colunas das exposições:
  $ bb(E)[R_i] = r_f + sum_(k=1)^K b_(i k) lambda_k, $
  em que $lambda_k$ é o prêmio de risco por unidade de exposição ao fator $k$.
]

O APT é mais geral que o CAPM (não exige carteira de mercado nem preferências média-variância), mas tem duas fraquezas: a relação vale apenas de forma #emph[aproximada] para a maioria dos ativos, e a teoria não diz quais são os fatores. O CAPM é o caso de um único fator, o mercado.

=== 10.8 Modelos de fatores empíricos

O modelo de #strong[três fatores] de Fama e French (1993) especifica
$ R_i - r_f = alpha_i + b_i (R_M - r_f) + s_i "SMB" + h_i "HML" + epsilon_i, $
em que SMB (small minus big) é o retorno de uma carteira comprada em empresas pequenas e vendida em grandes, e HML (high minus low), o de uma carteira comprada em empresas com alto valor patrimonial sobre preço (#emph[value]) e vendida em baixo (#emph[growth]). Os fatores são construídos por classificação cruzada de tamanho e razão valor contábil/preço. Extensões:

- *Momento* (Jegadeesh e Titman, 1993; Carhart, 1997): vencedores dos últimos 3 a 12 meses tendem a continuar superando os perdedores.
- *Cinco fatores* (Fama e French, 2015): adicionam rentabilidade (RMW) e investimento (CMA).

#exemplo("retorno esperado por fatores (valores hipotéticos)")[
  $r_f = "6%"$; prêmios: mercado 5%, SMB 2%, HML 4%. Ação com $b = "1,1"$, $s = "0,4"$, $h = "0,3"$: retorno esperado $= "6%" + "1,1" times "5%" + "0,4" times "2%" + "0,3" times "4%" = "13,5%"$. Um CAPM que ignorasse tamanho e valor daria apenas $6% + "5,5%" = "11,5%"$; os dois pontos adicionais correspondem a exposição a fatores de risco ou de características remuneradas.
]

#strong[Interpretação.] Há duas leituras. A #emph[racional]: SMB e HML compensam risco não diversificável (por exemplo, risco de dificuldades financeiras). A #emph[comportamental]: refletem erros sistemáticos de precificação. O debate permanece; e a escolha da leitura tem consequência prática sobre a persistência esperada dos prêmios.

=== 10.9 Alfa, mineração de dados e uso em gestão

O alfa de um fundo é o intercepto da regressão sobre os fatores relevantes, e a #strong[significância estatística] exige a estatística $t = hat(alpha) / "ep"(hat(alpha))$. Um alfa mensal de 0,5% com erro-padrão de 0,3% tem $t = "1,67"$, não significativo ao nível de 5%. Harvey, Liu e Zhu (2016) documentam centenas de "fatores" publicados e argumentam que, dado o volume de testes, o limiar de significância deveria ser mais alto (um $t$ em torno de 3). Em gestão, os modelos de fatores servem a três usos:

+ *Atribuição de desempenho*: separar a parcela do retorno devida a exposição a fatores (beta) da parcela devida a habilidade (alfa).
+ *Controle de risco*: monitorar exposições a fatores e limitar apostas não intencionais.
+ *Construção de carteiras*: estratégias que replicam fatores de modo transparente e de baixo custo (#emph[smart beta]).

#atencao[
  Um fator que "funciona" na amostra pode ser um acaso estatístico, uma compensação por risco ou uma ineficiência arbitrada depois da publicação. Exija explicação econômica, evidência em mercados e períodos diferentes, e custos de implementação.
]

#resumo[
  O risco de um ativo decompõe-se em sistemático e idiossincrático, e só o primeiro é remunerado no CAPM, cuja relação $bb(E)[R_i] - r_f = beta_i (bb(E)[R_M] - r_f)$ decorre da tangência da carteira de mercado à CML. O beta se estima por regressão, exige cuidados de janela, índice e alavancagem, e a crítica de Roll limita a testabilidade da teoria. O APT deriva uma relação linear com vários fatores por ausência de arbitragem; os modelos de Fama-French dão-lhe conteúdo empírico. Alfas devem ser avaliados com rigor estatístico.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Confundir beta com volatilidade: o beta mede a sensibilidade ao fator de mercado, não o risco total.
  - Usar um beta estimado em janela curta e com um índice inadequado como se fosse preciso.
  - Interpretar um alfa positivo como habilidade sem testar significância e sem ajustar a todos os fatores de risco.
]

#exercicios[
  + Calcule o beta de um ativo com $sigma_i = "30%"$, $sigma_M = "20%"$ e $rho = "0,6"$.
  + Para $beta = "1,4"$, $r_f = "6%"$ e prêmio de mercado de 5%, qual o retorno esperado do CAPM?
  + Com $beta_U = "0,9"$, $D slash E = "0,8"$ e $tau = "34%"$, qual o beta alavancado?
  + Ajuste de Blume: o beta bruto estimado é 0,6. Qual o beta ajustado ($2/3$ e $1/3$)?
  + Com $r_f = "6%"$, prêmios de 5% (mercado), 2% (SMB) e 4% (HML), e exposições $b = "0,9"$, $s = "0,5"$, $h = -"0,2"$, calcule o retorno esperado.
  + Um ativo tem $beta = "0,8"$, $sigma_M = "20%"$ e $sigma_i = "25%"$. Qual a fração do risco explicada pelo mercado e qual o risco idiossincrático?
  + Um fundo rendeu 11%, com $beta = "0,9"$, $r_f = "6%"$ e retorno de mercado de 10%. Calcule o alfa de Jensen.
  + Explique por que a SML vale para qualquer ativo, enquanto a CML vale apenas para carteiras eficientes.
  + Em que sentido a crítica de Roll torna o CAPM difícil de testar?
  + Por que a alavancagem eleva o beta do capital próprio, mesmo que o risco operacional da empresa não mude?
]

== Capítulo 11 --- Eficiência de mercado e finanças comportamentais
#objetivos[
  - Distinguir as formas de eficiência e os testes empíricos.
  - Explicar os limites à arbitragem.
  - Aplicar a teoria do prospecto e identificar vieses de comportamento.
]


=== 11.1 A hipótese dos mercados eficientes

Fama (1970) define um mercado #strong[eficiente] como aquele em que os preços refletem plenamente a informação disponível. Distinguem-se três formas, segundo o conjunto de informação:

#table(
  columns: (auto, 1fr, 1fr),
  table.header([Forma], [Informação refletida nos preços], [Implicação testável]),
  [Fraca], [Preços e volumes passados.], [A análise técnica não gera retornos anormais.],
  [Semiforte], [Toda informação pública.], [A análise fundamentalista não gera retornos anormais; preços reagem rápido a anúncios.],
  [Forte], [Toda informação, inclusive privada.], [Nem o #emph[insider] ganha de forma consistente.],
)

#strong[Eficiência e passeio aleatório.] Eficiência não implica que os preços sigam um passeio aleatório. Em geral, ela implica que o retorno esperado ajustado ao risco não pode ser previsto com a informação disponível: $bb(E)[P_(t+1) | Omega_t] = P_t (1 + bb(E)[R_(t+1) | Omega_t])$, em que o retorno esperado pode variar no tempo com o risco. Se o retorno esperado é constante, o preço descontado é uma #emph[martingale] (Samuelson, 1965: "preços corretamente antecipados flutuam aleatoriamente"). O passeio aleatório, com incrementos independentes, é um caso particular.

#strong[O problema da hipótese conjunta.] Testar a eficiência exige um modelo de retornos esperados (CAPM, Fama-French). Um retorno anormal pode refletir ineficiência ou um modelo mal especificado. Por isso, resultados empíricos devem ser lidos como testes #emph[conjuntos].

=== 11.2 Testes de eficiência

#strong[Forma fraca: previsibilidade.] Os testes usam autocorrelações e a razão de variâncias (Lo e MacKinlay, 1988). Sob passeio aleatório, a variância do retorno em $q$ períodos é $q$ vezes a de um período, de modo que $"VR"(q) = "Var"(r_t (q)) / (q "Var"(r_t)) = 1$. Aproximadamente, $"VR"(q) approx 1 + 2 sum_(k=1)^(q-1) (1 - k / q) rho_k$. Se o desvio diário é de 1% e o de 5 dias é de 2,5%, $"VR"(5) = "0,025"^2 / (5 times "0,01"^2) = "1,25"$: autocorrelações positivas (#emph[momentum] de curto prazo, como em carteiras de ações menos líquidas).

#strong[Estudos de evento (forma semiforte).] Medem a reação de preços a anúncios. O retorno anormal é $"AR"_t = R_t - bb(E)[R_t]$, em que o esperado vem de um modelo (por exemplo, o modelo de mercado, $R_t = alpha + beta R_(M t) + epsilon_t$), e o #strong[retorno anormal acumulado] é $"CAR" = sum_t "AR"_t$. Com erro-padrão diário do retorno anormal de 1,5% e retornos anormais de 1,8%, 1,2% e 1,5% nos três dias do evento, $"CAR" = "4,5%"$, e $t = "4,5" / ("1,5" sqrt(3)) = "1,73"$. Resultados clássicos: o preço reage rapidamente a anúncios de resultados, de dividendos e de fusões, em um dia ou menos nos mercados líquidos (Fama, Fisher, Jensen e Roll, 1969).

#fig("fig33_car", [Retorno anormal acumulado (CAR) em torno de um anúncio, em três cenários ilustrativos: reação eficiente (o preço salta no dia 0 e não se move mais), subreação (deriva posterior) e sobrerreação (reversão). Valores hipotéticos.])

#strong[Anomalias.] Os padrões não explicados pelos modelos usuais incluem:

- *Momentum* (Jegadeesh e Titman, 1993): ações vencedoras nos últimos 3 a 12 meses tendem a superar as perdedoras nos meses seguintes.
- *Reversão de longo prazo* (De Bondt e Thaler, 1985): perdedoras de 3 a 5 anos tendem a superar as vencedoras.
- *Valor* e *tamanho* (Fama e French, 1992, 1993): ações baratas em relação ao valor contábil, e pequenas, rendem mais.
- *Deriva pós-anúncio de resultados* (Ball e Brown, 1968; Bernard e Thomas, 1989): o preço continua a se ajustar por meses após surpresas positivas ou negativas de lucro.
- *Efeitos de calendário* (janeiro, dia da semana), em geral menos robustos.

#strong[Volatilidade excessiva e previsibilidade dos retornos.] Shiller (1981) argumenta que preços de ações oscilam mais do que seria justificado pelas mudanças nos dividendos futuros (limite de variância). Campbell e Shiller (1988) e a literatura posterior mostram que razões como dividendo/preço e lucro/preço (ajustado ao ciclo) preveem retornos de longo prazo; Cochrane (2008) interpreta o resultado como #emph[variação no tempo do prêmio de risco], em vez de ineficiência. Na prática, o poder preditivo é baixo no curto prazo e exige amostras longas.

#strong[Sorte e habilidade: a taxa-base.] A representatividade leva a ver habilidade em sequências curtas de acertos. Suponha que 10% dos gestores sejam habilidosos e superem o #emph[benchmark] em cada ano com probabilidade de 70%, enquanto os demais o fazem com probabilidade de 50%. Dado que um gestor superou o #emph[benchmark] três anos seguidos, a probabilidade de que seja habilidoso é, pelo teorema de Bayes,
$ P("habilidoso" | "3 anos") = ("0,1" times "0,7"^3) / ("0,1" times "0,7"^3 + "0,9" times "0,5"^3) = "0,0343" / ("0,0343" + "0,1125") approx "23,4%". $
Mesmo após três anos, é mais de três vezes mais provável que seja sorte. Por isso, a persistência de desempenho se mede em amostras longas e em muitos gestores (Capítulo 16).

#strong[Gestores profissionais.] A evidência indica que o gestor ativo médio não supera o #emph[benchmark] líquido de custos, o que é compatível com mercados razoavelmente eficientes (Capítulo 16). Em mercados emergentes e menos líquidos, os resultados são mistos e dependem do período, da liquidez e dos custos de transação; a eficiência pode ser menor para ativos pouco líquidos, mas a capacidade de explorar ineficiências é limitada por esses mesmos custos.

=== 11.3 Limites à arbitragem

Se os preços se afastam dos fundamentos, arbitradores racionais deveriam corrigi-los. O argumento falha quando arbitrar é arriscado e custoso (Shleifer e Vishny, 1997):

- *Risco fundamental*: não há substitutos perfeitos.
- *Risco de investidores irracionais (noise trader risk)*: o desvio de preço pode aumentar antes de diminuir (De Long, Shleifer, Summers e Waldmann, 1990).
- *Custos de implementação*: custos de transação, de empréstimo de ativos e restrições de venda a descoberto.
- *Risco de financiamento e de horizonte*: arbitradores usam capital de terceiros e são avaliados periodicamente. Se o desvio piora, são forçados a liquidar no pior momento.

#exemplo("por que o arbitrador pode ser forçado a sair")[
  Um arbitrador com capital de 100 monta uma posição de 500 (alavancagem de 5 vezes) em um desvio de preço de 2% entre dois ativos quase idênticos. Se o desvio aumenta em outros 2% antes de convergir, a perda é $"0,02" times 500 = 10$, isto é, 10% do capital; com chamadas de margem e investidores resgatando, a posição é liquidada exatamente quando o desvio é maior. A convergência esperada não paga o risco de ser liquidado antes dela. Isso explica a persistência de desvios, como a da diferença entre o valor das empresas controladas e controladoras em casos históricos (por exemplo, a 3Com e a Palm em 2000, em que a participação de 3Com na Palm valia mais do que a própria 3Com, implicando valor negativo para o restante da empresa: Lamont e Thaler, 2003).
]

Grossman e Stiglitz (1980) reforçam o ponto: se os preços refletissem toda a informação, ninguém teria incentivo para pagar por ela, e o mercado não poderia ser eficiente. Em equilíbrio, os mercados são #emph[eficientemente ineficientes] (Pedersen, 2015): a ineficiência é suficiente para remunerar os custos de produção de informação, e não mais.

=== 11.4 Finanças comportamentais: a teoria do prospecto

As finanças comportamentais substituem o agente racional por agentes com psicologia realista. A teoria do prospecto (Kahneman e Tversky, 1979; versão cumulativa, Tversky e Kahneman, 1992) tem quatro elementos:

+ *Ponto de referência*: ganhos e perdas são avaliados em relação a um ponto de referência (em geral, o status quo), e não à riqueza total.
+ *Aversão à perda*: a perda pesa mais que o ganho de mesmo tamanho.
+ *Sensibilidade decrescente*: a função de valor é côncava para ganhos e convexa para perdas.
+ *Ponderação de probabilidades*: pequenas probabilidades são sobreavaliadas e grandes são subavaliadas.

A função de valor estimada é $v(x) = x^alpha$ para $x >= 0$ e $v(x) = -lambda (-x)^beta$ para $x < 0$, com $alpha = beta approx "0,88"$ e $lambda approx "2,25"$. A função de ponderação é $w(p) = p^delta / (p^delta + (1 - p)^delta)^(1/delta)$, com $delta approx "0,61"$ para ganhos.

#exemplo("rejeitando uma aposta favorável")[
  Com os parâmetros acima, $v(100) = 100^("0,88") = "57,5"$ e $v(-100) = -"2,25" times "57,5" = -"129,5"$. A aposta 50/50 de ganhar 120 ou perder 100 tem valor esperado positivo (+10), mas, na teoria do prospecto (sem ponderação de probabilidades), seu valor é $"0,5" times "67,6" + "0,5" times (-"129,5") = -"31,0" < 0$: o agente rejeita. Para aceitá-la, o ganho teria de ser de cerca de 250 (valor de $-"0,3"$, próximo da indiferença). A ponderação distorce probabilidades: $w("1%") = "5,5%"$ e $w("99%") = "91,2%"$, o que explica a compra simultânea de seguros e de loterias.
]

#strong[Implicações para investimentos.] A aversão à perda e o ponto de referência explicam o #strong[efeito disposição] (Shefrin e Statman, 1985): investidores vendem vencedores cedo e mantêm perdedores. Odean (1998) mostra que investidores de corretoras americanas realizavam uma proporção maior dos ganhos (cerca de 14,8%) do que das perdas (cerca de 9,8%), o contrário do que sugeriria o planejamento tributário. A aversão à perda também ajuda a explicar o #emph[quebra-cabeça do prêmio de risco] (Benartzi e Thaler, 1995): quem avalia a carteira com frequência vê mais perdas, e exige um prêmio de risco alto (#emph[myopic loss aversion]).

#fig("fig15_prospecto", [Teoria do prospecto: função de valor (α = β = 0,88; λ = 2,25) e função de ponderação de probabilidades (δ = 0,61).])

=== 11.5 Vieses de julgamento e comportamento

#table(
  columns: (auto, 1fr, 1fr),
  table.header([Viés], [Descrição], [Manifestação nos mercados]),
  [Excesso de confiança], [Superestimar a precisão da própria informação e capacidade.], [Negociação excessiva: Barber e Odean (2000) encontram que os domicílios que mais negociavam obtiveram retorno anual de cerca de 11,4%, contra 17,9% do mercado (66.465 domicílios de uma corretora, 1991 a 1996; a média dos domicílios foi de 16,4%).],
  [Ancoragem], [Apoiar-se em valores de referência irrelevantes.], [Preço de compra como referência para venda; metas arbitrárias de preço.],
  [Representatividade], [Julgar por semelhança, ignorando a taxa-base.], [Extrapolar tendências recentes; falácia do apostador; crença em mãos quentes.],
  [Disponibilidade], [Superestimar eventos de fácil lembrança.], [Subestimar riscos raros em calmaria; exagerar após crises.],
  [Viés de confirmação], [Buscar informação que confirma crenças.], [Gestão de carteira apegada a teses; resistência a reconhecer erros.],
  [Contabilidade mental], [Separar o dinheiro em "contas" distintas (Thaler).], [Tratar dividendos como "renda" e gastar, preferindo-os ao resgate de cotas de mesmo valor; aposta com o "dinheiro da casa".],
  [Viés doméstico], [Concentrar a carteira em ativos locais (French e Poterba, 1991).], [Pouca diversificação internacional; concentração no mercado nacional.],
  [Manada], [Imitar outros.], [Amplifica bolhas e quedas.],
)

#strong[Sentimento e bolhas.] O sentimento do investidor pode afetar preços quando há limites à arbitragem (Baker e Wurgler, 2006): ações difíceis de avaliar e de arbitrar (pequenas, jovens, sem lucro, de crescimento) são mais sensíveis. O ciclo de uma bolha segue o padrão de Kindleberger e Minsky: deslocamento (inovação), expansão do crédito e do preço, euforia, realização de lucros e pânico. Bolhas são mais fáceis de identificar depois do que durante.

#strong[Modelos comportamentais de preços.] Barberis, Shleifer e Vishny (1998) e Daniel, Hirshleifer e Subrahmanyam (1998) ligam #emph[subreação] a notícias (momentum) e #emph[sobrereação] a sequências de notícias (reversão) a vieses de conservadorismo e de excesso de confiança. Hong e Stein (1999) combinam difusão gradual da informação e extrapolação por agentes de momentum.

=== 11.6 Eficiência racional e comportamental: síntese

A divisão não é estanque. Os fatos documentados admitem três leituras: (i) #strong[risco]: os retornos médios mais altos compensam riscos que o modelo omite (valor como risco de dificuldades financeiras); (ii) #strong[erros de precificação]: vieses e limites à arbitragem explicam desvios; (iii) #strong[acaso e mineração de dados]: parte das anomalias não resiste fora da amostra (Capítulo 10). Lo (2004) propõe a #strong[hipótese dos mercados adaptativos]: a eficiência varia no tempo e entre mercados, conforme as condições competitivas e a evolução dos participantes.

#strong[Implicações práticas.]

- Se o mercado é aproximadamente eficiente, estratégias passivas, diversificadas e de baixo custo são a referência razoável.
- Se há ineficiências, elas são limitadas, instáveis e disputadas; exigem capacidade de assumir risco e de resistir a períodos de desempenho ruim.
- #strong[Arquitetura de escolha]: o comportamento dos investidores é sensível ao desenho das opções. Madrian e Shea (2001) mostram que a adesão automática a planos de poupança (a omissão é participar) elevou em 48 pontos percentuais a participação entre os contratados recentes (de cerca de 37% para 86%, segundo o estudo). Padrões bem escolhidos (#emph[defaults]), poupança automática, rebalanceamento por regras e uma política de investimento escrita (Capítulo 17) ajudam a mitigar vieses.
- #strong[Disciplina de processo]: listas de verificação, registro das teses de investimento com critérios de saída, revisão independente e limites de perda aumentam a consistência.

#atencao[
  Conhecer os vieses não garante evitá-los. Eles afetam também profissionais, e o remédio mais eficaz é institucional: regras, processos e incentivos que não dependam de força de vontade.
]

#resumo[
  A eficiência é uma hipótese conjunta com um modelo de retornos esperados, com três formas. A evidência é mista: reação rápida a anúncios e dificuldade de o gestor médio superar o mercado, mas também anomalias (momentum, valor, deriva pós-anúncio), volatilidade excessiva e previsibilidade de longo prazo, interpretadas por variação no prêmio de risco ou por erros de precificação. Limites à arbitragem (risco de financiamento e de investidores irracionais) permitem a persistência de desvios, e Grossman-Stiglitz mostra que a eficiência plena é impossível. A teoria do prospecto (ponto de referência, aversão à perda, ponderação de probabilidades) e os vieses (excesso de confiança, disposição, ancoragem) explicam comportamentos de investidores. Na prática, convém combinar bom desenho de processos com cautela perante a promessa de superar o mercado.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Entender eficiência como "preços sempre corretos" ou "ninguém ganha": significa que não há ganho anormal sistemático depois de custos e risco.
  - Ver todo desvio como irracionalidade: ele pode ser prêmio de risco ainda não modelado.
  - Confiar em backtests sem corrigir pela mineração de dados: testar muitas regras garante achar uma que funcionou no passado.
]

#exercicios[
  + Explique por que um mercado pode ser eficiente sem que os preços sigam um passeio aleatório.
  + A volatilidade diária é 1,2% e a de 10 dias, 4,5%. Calcule a razão de variâncias $"VR"(10)$ e interprete.
  + Em um estudo de evento, os retornos anormais em 5 dias foram 0,5%, 2,0%, 1,0%, -0,3% e 0,8%, com erro-padrão diário de 1,2%. Calcule o CAR e a estatística $t$.
  + Calcule $v(150)$ e $v(-150)$ com $alpha = beta = "0,88"$ e $lambda = "2,25"$. A aposta 50/50 entre ganhar 150 e perder 100 é aceita sem ponderação de probabilidades?
  + Um arbitrador com capital de 200 e alavancagem de 8 vezes enfrenta um aumento do desvio de 1,5% antes da convergência. Qual a perda em relação ao capital?
  + Descreva o efeito disposição e uma regra de processo que o mitigue.
  + Por que a hipótese conjunta dificulta concluir que uma anomalia indica ineficiência?
  + O paradoxo de Grossman-Stiglitz implica que mercados são ineficientes? Explique.
  + Diferencie as explicações de risco e comportamental para o prêmio de valor.
  + Dê um exemplo de #emph[default] bem desenhado que melhora a poupança de longo prazo e explique por quê.
  + Com 20% de gestores habilidosos (acertam o #emph[benchmark] com probabilidade de 70% ao ano) e os demais com 50%, calcule a probabilidade de que um gestor que superou o #emph[benchmark] em dois anos seguidos seja habilidoso.
]

