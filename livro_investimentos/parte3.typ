#import "estilo.typ": *

= Parte III --- Teoria de Carteiras e Precificação de Ativos

== Capítulo 8 --- Retorno, risco e utilidade

=== 8.1 Retornos

O retorno simples de um ativo entre $t-1$ e $t$, incluindo rendimentos distribuídos $D_t$, é
$ R_t = (P_t + D_t) / P_(t-1) - 1. $
O retorno logarítmico é $r_t = ln(1 + R_t)$. Retornos simples agregam-se #emph[entre ativos] de forma linear (o retorno de uma carteira é a média ponderada dos retornos dos ativos),
enquanto retornos logarítmicos agregam-se #emph[no tempo] por soma. A escolha depende do uso: carteiras em um período usam retorno simples; modelos de séries temporais costumam usar retornos logarítmicos.

=== 8.2 Média, variância e covariância

Seja $R$ uma variável aleatória de retornos. Seu retorno esperado é $mu = bb(E)[R]$, sua variância é $sigma^2 = "Var"(R) = bb(E)[(R - mu)^2]$ e o desvio-padrão $sigma$, chamado de #strong[volatilidade],
é a medida padrão de risco total. Para dois ativos,
$ "Cov"(R_i, R_j) = sigma_(i j) = rho_(i j) sigma_i sigma_j, quad -1 <= rho_(i j) <= 1. $
A volatilidade anualiza-se, sob hipótese de independência temporal, por $sigma_"anual" = sigma_"dia" sqrt(252)$, e a média por $mu_"anual" = 252 mu_"dia"$ para retornos logarítmicos.

=== 8.3 Utilidade esperada e aversão ao risco

Para formalizar a preferência por retorno e aversão a risco, a teoria da utilidade esperada (von Neumann e Morgenstern) supõe que o agente maximiza $bb(E)[U(W)]$, com $U$ crescente.
O agente é #strong[avesso ao risco] se $U$ é côncava: $bb(E)[U(W)] < U(bb(E)[W])$ (desigualdade de Jensen). O #strong[equivalente certo] $"EC"$ é o valor certo que gera a mesma utilidade que a loteria,
e o #strong[prêmio de risco] é $bb(E)[W] - "EC"$.

Para pequenas variâncias, o prêmio de risco é aproximadamente $1/2 A sigma_W^2$, em que $A = -U''(W) / U'(W)$ é o coeficiente de aversão absoluta ao risco de Arrow-Pratt.
Uma função de utilidade comum em finanças é a média-variância,
$ U = mu_p - 1/2 A sigma_p^2. $

#exemplo("equivalente certo")[
  Uma loteria paga R\$ 100 ou R\$ 0 com iguais probabilidades. Um agente com $U(W) = sqrt(W)$ tem utilidade esperada $"0,5" sqrt(100) + "0,5" sqrt(0) = 5$, logo $"EC" = 5^2 = $ R\$ 25.
  O valor esperado é R\$ 50, e o prêmio de risco é R\$ 25.
]

=== 8.4 Dominância média-variância

Dadas duas carteiras, A domina B se $mu_A >= mu_B$ e $sigma_A <= sigma_B$, com pelo menos uma desigualdade estrita. O investidor avesso ao risco, sob preferências média-variância,
só escolhe carteiras #strong[eficientes], isto é, as que não são dominadas.

#resumo[
  Retornos simples agregam-se entre ativos; logarítmicos, no tempo. A volatilidade é a medida de risco total da teoria média-variância. A concavidade da utilidade gera aversão a risco e prêmio de risco.
]

#exercicios[
  + Um ativo cai 20% e depois sobe 25%. Qual o retorno acumulado e o retorno logarítmico?
  + Se a volatilidade diária é de 1,2%, qual a volatilidade anual aproximada (252 dias)?
  + Por que a utilidade logarítmica $U(W) = ln W$ representa aversão ao risco?
]

== Capítulo 9 --- Teoria moderna de carteiras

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

  Metade do ganho possível obtém-se com poucos ativos; depois de algumas dezenas de ativos, o ganho adicional é pequeno. O piso de 16,4% é $sqrt(overline(c))$: é o risco que sobra quando as correlações são positivas. Estudos clássicos de ações americanas (Evans e Archer, 1968; Elton e Gruber, 1977) encontram o mesmo padrão.
]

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

  Para $rho = "0,3"$, $w_1 = ("0,0625" - "0,01125") / ("0,0225" + "0,0625" - "0,0225") = "0,82"$. A volatilidade de 14,3% é menor que a do ativo menos arriscado (15%), o que é impossível numa carteira de um único ativo: o ativo 2, bem mais arriscado, #emph[reduz] o risco da carteira porque suas oscilações não coincidem com as do ativo 1. Com $rho = 1$ a carteira de ativos arriscados não teria essa propriedade, e a matriz $Sigma$ seria singular (os ativos seriam redundantes).
]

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
  No plano $(sigma^2, m)$ a fronteira é uma parábola; no plano $(sigma, m)$ é a #strong[metade direita de uma hipérbole], com vértice na GMV, que tem retorno $A/C$ e variância $1/C$, e pesos $bold(w)_"MV" = Sigma^(-1) bold(1) / C$. O trecho com $m > A/C$ é a #strong[fronteira eficiente]; o trecho com $m < A/C$ é ineficiente, pois há uma carteira com mesmo risco e retorno maior.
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

=== 9.6 Separação e escolha ótima do investidor

#proposicao("teorema da separação (Tobin, 1958)")[
  Na presença de um ativo livre de risco, todos os investidores que usam o critério média-variância mantêm a #emph[mesma] carteira de ativos de risco, a tangente. A decisão se separa em duas etapas: (i) determinar a carteira tangente, igual para todos; (ii) decidir quanto alocar a ela e ao ativo livre de risco, o que depende da aversão ao risco.
]

Com utilidade média-variância $U = mu_c - 1/2 A_r sigma_c^2$ (aqui $A_r$ é o coeficiente de aversão ao risco) e fração $y$ na carteira tangente, o retorno e a variância da carteira completa são $mu_c = r_f + y (mu_T - r_f)$ e $sigma_c^2 = y^2 sigma_T^2$. Maximizando em $y$:
$ y^* = (mu_T - r_f) / (A_r sigma_T^2). $

#exemplo("alocação ótima")[
  Com $mu_T = "11,83%"$, $sigma_T = "15,9%"$ e $r_f = "6%"$: para $A_r = 4$, $y^* = "0,0583" / (4 times "0,0253") approx "57,7%"$ na carteira tangente e 42,3% no ativo livre de risco. Um investidor menos avesso ($A_r = 2$) teria $y^* approx 115%$, isto é, alavancaria a carteira tangente tomando emprestado à taxa livre de risco.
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

Uma leitura equivalente: o prêmio de risco de cada ativo é proporcional à sua #emph[contribuição marginal ao risco da carteira de mercado]; como a variância do mercado é $sigma_M^2$, essa contribuição é $sigma_(i M)$, e o preço do risco, $(mu_M - r_f) / sigma_M^2$, é o mesmo para todos os ativos.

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
  $r_f = "6%"$; prêmios: mercado 5%, SMB 2%, HML 4%. Ação com $b = "1,1"$, $s = "0,4"$, $h = "0,3"$: retorno esperado $= "6%" + "1,1" times "5%" + "0,4" times "2%" + "0,3" times "4%" = "13,5%"$. Um CAPM que ignorasse tamanho e valor daria apenas $6% + 5,5% = 11,5%$; os dois pontos adicionais correspondem a exposição a fatores de risco ou de características remuneradas.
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

=== 11.1 A hipótese dos mercados eficientes

Fama (1970) define um mercado eficiente como aquele em que os preços refletem plenamente a informação disponível. Distinguem-se três formas:

#table(
  columns: (auto, 1fr),
  table.header([Forma], [Conjunto de informação refletido]),
  [Fraca], [Preços e volumes passados; a análise técnica não produz retornos anormais.],
  [Semiforte], [Toda informação pública; a análise fundamentalista não produz retornos anormais.],
  [Forte], [Toda informação, inclusive privada; nem o #emph[insider] ganha de forma consistente.],
)

A HME é #strong[conjunta] com um modelo de equilíbrio (#emph[joint hypothesis problem]): testar a eficiência exige supor um modelo de retornos esperados, e um alfa pode refletir ineficiência ou um modelo errado.

=== 11.2 Evidências

Estudos de evento mostram ajuste rápido a anúncios; a maioria dos gestores ativos não supera o índice após custos; mas há anomalias (momento, valor, efeito calendário, #emph[post-earnings announcement drift]). Grossman e Stiglitz (1980)
argumentam que a eficiência plena é impossível: se os preços refletissem toda a informação, ninguém teria incentivo para pagar por ela.

=== 11.3 Finanças comportamentais

Em contraste com o agente racional, a literatura comportamental documenta desvios sistemáticos. Kahneman e Tversky (1979) propõem a #strong[teoria do prospecto]: agentes avaliam ganhos e perdas em relação a um ponto de referência,
são avessos a perdas (a dor de perder supera o prazer de ganhar o mesmo valor) e distorcem probabilidades. Vieses frequentes:

- *Excesso de confiança*: negociação excessiva e subestimação de riscos.
- *Efeito disposição*: tendência a vender vencedores cedo e a manter perdedores por tempo demais.
- *Ancoragem e viés de confirmação*: apego a valores de referência e a informações que confirmam crenças.
- *Comportamento de manada*: imitação de outros, que amplifica bolhas e quedas.

Os limites à arbitragem (Shleifer e Vishny, 1997) explicam por que preços podem permanecer distantes dos fundamentos: arbitrar é arriscado, exige capital e horizonte, e o preço pode se afastar ainda mais antes de convergir.

=== 11.4 Implicações práticas

Se o mercado é aproximadamente eficiente, estratégias passivas de baixo custo e diversificadas são a referência razoável. Se há ineficiências, elas são limitadas, instáveis e disputadas. A disciplina de processo (regras de
rebalanceamento, políticas de investimento escritas) funciona, em parte, como proteção contra vieses.

#resumo[
  A eficiência de mercado é uma hipótese conjunta e um benchmark útil, não um dogma. Finanças comportamentais documentam vieses e limites à arbitragem; juntas, indicam cautela com a promessa de superar o mercado de modo consistente.
]

#exercicios[
  + Explique por que um gestor que identifica persistentemente retornos anormais pode ser compatível com a hipótese semiforte, ou não.
  + Descreva o efeito disposição e uma regra de processo que o mitigue.
  + O que diz o paradoxo de Grossman-Stiglitz?
]
