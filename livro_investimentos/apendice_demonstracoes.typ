#import "estilo.typ": *

== Apêndice F --- Demonstrações complementares

Os capítulos trazem, no corpo do texto, as demonstrações que constroem a intuição (Redington, CAPM, equivalente certo com utilidade exponencial, Modigliani e Miller, preço a termo, paridade put-call e razão de hedge). Este apêndice reúne as que ficaram de fora e que o leitor mais avançado costuma procurar. Os símbolos são os do Apêndice A.

=== F.1 Prêmio de risco de Arrow e Pratt (Capítulo 8)

#proposicao("prêmio de risco para riscos pequenos")[
  Seja $U$ duas vezes diferenciável, com $U' > 0$ e $U'' < 0$, e $epsilon$ um risco com $bb(E)[epsilon] = 0$ e variância $sigma^2$. O prêmio de risco $pi_R$, definido por $bb(E)[U(W + epsilon)] = U(W - pi_R)$, satisfaz $pi_R approx 1/2 A(W) sigma^2$, com $A = -U'' \/ U'$.
]

*Demonstração.* Expandindo $U$ em série de Taylor de segunda ordem em torno de $W$, $bb(E)[U(W + epsilon)] approx U(W) + U'(W) bb(E)[epsilon] + 1/2 U''(W) bb(E)[epsilon^2] = U(W) + 1/2 U''(W) sigma^2$. Do outro lado, $U(W - pi_R) approx U(W) - pi_R U'(W)$. Igualando, $pi_R U' approx -1/2 U'' sigma^2$, isto é, $pi_R approx 1/2 (-U'' \/ U') sigma^2$. $square$

=== F.2 Variância de uma carteira igualmente ponderada (Capítulo 9)

#proposicao("limite da diversificação")[
  Para $n$ ativos com pesos $1 \/ n$, variância média $overline(sigma^2)$ e covariância média entre pares distintos $overline("cov")$,
  $ sigma_p^2 = 1/n overline(sigma^2) + (1 - 1/n) overline("cov"). $
  Quando $n -> infinity$, $sigma_p^2 -> overline("cov")$: a diversificação elimina a variância própria de cada ativo, mas não a covariância média.
]

*Demonstração.* $sigma_p^2 = sum_i sum_j w_i w_j sigma_(i j)$ com $w_i = 1 \/ n$ tem $n$ termos diagonais, de valor médio $overline(sigma^2) \/ n^2$, e $n (n - 1)$ termos fora da diagonal, de valor médio $overline("cov") \/ n^2$. Somando, $sigma_p^2 = overline(sigma^2) \/ n + (n - 1) overline("cov") \/ n$. $square$

Com $sigma = 30%$ para todos os ativos e correlação de 0,3 ($overline("cov") = "0,027"$), a volatilidade da carteira é de 18,2% com $n = 10$, de 17,1% com $n = 30$ e tende a 16,4% quando $n$ cresce: mais de 85% da redução possível (de 30% a 16,4%) já ocorre com dez ativos, e o restante é risco de mercado.

=== F.3 Carteira de variância mínima com dois ativos (Capítulo 9)

#proposicao("pesos da GMV")[
  Com dois ativos, a carteira de variância mínima investe a fração $w_1^* = (sigma_2^2 - rho sigma_1 sigma_2) \/ (sigma_1^2 + sigma_2^2 - 2 rho sigma_1 sigma_2)$ no ativo 1.
]

*Demonstração.* A variância é $f(w) = w^2 sigma_1^2 + (1 - w)^2 sigma_2^2 + 2 w (1 - w) rho sigma_1 sigma_2$. Derivando, $f'(w) = 2 w sigma_1^2 - 2 (1 - w) sigma_2^2 + 2 (1 - 2 w) rho sigma_1 sigma_2$. Igualando a zero e agrupando, $w (sigma_1^2 + sigma_2^2 - 2 rho sigma_1 sigma_2) = sigma_2^2 - rho sigma_1 sigma_2$. A segunda derivada, $2 (sigma_1^2 + sigma_2^2 - 2 rho sigma_1 sigma_2) = 2 "Var"(R_1 - R_2) >= 0$, garante que é um mínimo. $square$

Com $sigma_1 = 25%$, $sigma_2 = 15%$ e $rho = "0,3"$ (dados do Capítulo 9, com os rótulos dos ativos trocados): $w_1^* = "0,01125" \/ "0,0625" = 18%$, e a volatilidade mínima é de 14,3%, menor que a do ativo menos arriscado (15%).

=== F.4 Duration de títulos clássicos (Capítulo 5)

#proposicao("três casos fechados")[
  (i) Zero cupom de prazo $n$: $D = n$. (ii) Perpetuidade: $D = (1 + y) \/ y$. (iii) Título com cupom igual ao #emph[yield] (ao par), de prazo $n$: $D = (1 + y) \/ y [1 - (1 + y)^(-n)]$.
]

*Demonstração.* Use $D_"mod" = -P' \/ P$ e $D = (1 + y) D_"mod"$. (i) $P = (1 + y)^(-n)$ dá $P' = -n (1 + y)^(-n-1)$ e $D_"mod" = n \/ (1 + y)$. (ii) $P = c \/ y$ dá $P' = -c \/ y^2$ e $D_"mod" = 1 \/ y$. (iii) Com valor de face 1 e cupom $c$, $P(y) = (c \/ y)[1 - (1 + y)^(-n)] + (1 + y)^(-n)$ e
$ P'(y) = -(c \/ y^2) [1 - (1 + y)^(-n)] + (c \/ y) n (1 + y)^(-n-1) - n (1 + y)^(-n-1). $
Em $c = y$, os dois últimos termos se cancelam, e $P' = -[1 - (1 + y)^(-n)] \/ y$, com $P = 1$. Logo $D_"mod" = [1 - (1 + y)^(-n)] \/ y$. $square$

Verificação: $n = 3$ e $y = 12%$ dão $D = ("1,12" \/ "0,12") times (1 - "0,7118") = "2,690"$, o valor do Capítulo 5.

=== F.5 A fórmula de Black-Scholes-Merton pela esperança neutra ao risco (Capítulo 14)

Parta do resultado de que o preço de uma call europeia é o valor presente da esperança do payoff sob a medida neutra ao risco $Q$, sob a qual
$ ln S_T = ln S + (r - q - sigma^2 \/ 2) T + sigma sqrt(T) Z, quad Z tilde.op N(0, 1). $

#proposicao("fórmula fechada")[
  $c = e^(-r T) bb(E)^Q [max(S_T - K, 0)] = S e^(-q T) N(d_1) - K e^(-r T) N(d_2)$, com $d_1$ e $d_2$ como no Capítulo 14.
]

*Demonstração.* O payoff é positivo se e somente se $S_T > K$, o que equivale a $Z > -d_2$, pois $ln(S_T \/ K) > 0 <=> sigma sqrt(T) Z > -(ln(S \/ K) + (r - q - sigma^2 \/ 2) T) = -d_2 sigma sqrt(T)$. Separe a esperança em duas partes:
$ bb(E)^Q [max(S_T - K, 0)] = bb(E)^Q [S_T bb(1)_(Z > -d_2)] - K bb(Q)(Z > -d_2). $
A segunda parcela é $K N(d_2)$, pela simetria da normal. Na primeira, $S_T = S e^((r - q) T) e^(sigma sqrt(T) Z - sigma^2 T \/ 2)$, e
$ bb(E)^Q [e^(sigma sqrt(T) Z - sigma^2 T \/ 2) bb(1)_(Z > -d_2)] = integral_(-d_2)^(infinity) phi(z) e^(sigma sqrt(T) z - sigma^2 T \/ 2) d z = integral_(-d_2)^(infinity) phi(z - sigma sqrt(T)) d z = N(d_2 + sigma sqrt(T)) = N(d_1), $
pois $phi(z) e^(sigma sqrt(T) z - sigma^2 T \/ 2) = phi(z - sigma sqrt(T))$ (completar o quadrado no expoente). Logo a esperança vale $S e^((r - q) T) N(d_1) - K N(d_2)$, e descontando por $e^(-r T)$ obtém-se o resultado. $square$

A demonstração explica as duas leituras de $N(d_1)$ e $N(d_2)$ dadas no Capítulo 14: $N(d_2)$ é a probabilidade, sob $Q$, de exercício, e $N(d_1)$ é a mesma probabilidade sob a medida em que o ativo é o numerário (o termo $e^(sigma sqrt(T) Z - sigma^2 T \/ 2)$ é a mudança de medida).

=== F.6 Retorno aritmético e retorno geométrico (Capítulo 8)

#proposicao("o custo da volatilidade")[
  Se $1 + R$ é lognormal com $bb(E)[R] = mu$ e variância $sigma^2$, o retorno composto esperado por período, $g = e^(bb(E)[ln(1 + R)]) - 1$, é $g = (1 + mu) e^(-s^2 \/ 2) - 1$, com $s^2 = ln(1 + sigma^2 \/ (1 + mu)^2)$, e $g approx mu - sigma^2 \/ 2$ para $sigma$ pequeno.
]

*Demonstração.* Se $ln(1 + R) tilde.op N(m, s^2)$, então $bb(E)[1 + R] = e^(m + s^2 \/ 2)$ e $"Var"(1 + R) = (e^(s^2) - 1) e^(2 m + s^2) = (e^(s^2) - 1)(1 + mu)^2$. Isso dá $s^2 = ln(1 + sigma^2 \/ (1 + mu)^2)$ e $e^m = (1 + mu) e^(-s^2 \/ 2)$. Para $sigma$ pequeno, $s^2 approx sigma^2$ e $g approx mu - sigma^2 \/ 2$. $square$

Com $mu = 10%$ e $sigma = 20%$: $s^2 = "0,0325"$ e $g = "8,2%"$, contra a aproximação de 8,0%. A diferença entre as médias aritmética e geométrica cresce com a volatilidade, o que explica por que a riqueza acumulada de um ativo muito volátil cresce menos do que seu retorno esperado sugere.

=== F.7 VaR e ES paramétricos com perdas normais (Capítulo 15)

#proposicao("fórmulas fechadas")[
  Se a perda $L tilde.op N(mu_L, sigma_L^2)$, então, para o nível de confiança $alpha$ e $z_alpha = N^(-1)(alpha)$,
  $ "VaR"_alpha = mu_L + z_alpha sigma_L, quad "ES"_alpha = mu_L + sigma_L phi(z_alpha) \/ (1 - alpha). $
]

*Demonstração.* O VaR é o quantil $alpha$ da perda: $P(L <= "VaR") = alpha$, e $L = mu_L + sigma_L Z$ dá $"VaR" = mu_L + sigma_L z_alpha$. O ES é $bb(E)[L | L >= "VaR"] = mu_L + sigma_L bb(E)[Z | Z >= z_alpha]$. Como $phi'(z) = -z phi(z)$, $integral_(z_alpha)^infinity z phi(z) d z = phi(z_alpha)$, e dividindo pela probabilidade da cauda, $1 - alpha$, obtém-se $bb(E)[Z | Z >= z_alpha] = phi(z_alpha) \/ (1 - alpha)$. $square$

Com $mu_L = 0$, $sigma_L = 2%$ e $alpha = 99%$: $z = "2,326"$, $"VaR" = "4,65%"$ e $"ES" = "2,665" times 2% = "5,33%"$. Sob normalidade, o ES excede o VaR em cerca de 15%; com caudas pesadas, a diferença é maior.

=== F.8 O beta como coeficiente de regressão (Capítulo 10)

#proposicao("decomposição do risco")[
  O estimador de mínimos quadrados de $R_i = alpha_i + beta_i R_M + epsilon_i$ tem $beta_i = sigma_(i M) \/ sigma_M^2$, e, como o resíduo é não correlacionado com $R_M$ por construção, $sigma_i^2 = beta_i^2 sigma_M^2 + sigma_epsilon^2$.
]

*Demonstração.* Minimizar $bb(E)[(R_i - a - b R_M)^2]$ em $a$ e $b$ dá as condições de primeira ordem $bb(E)[epsilon] = 0$ e $bb(E)[epsilon R_M] = 0$, isto é, $"Cov"(epsilon, R_M) = 0$. Tomando a covariância de ambos os lados da equação do modelo com $R_M$: $sigma_(i M) = beta_i sigma_M^2 + 0$. A variância de $R_i$, com a covariância entre $R_M$ e $epsilon$ nula, é $beta_i^2 sigma_M^2 + sigma_epsilon^2$. $square$

O primeiro termo é o #emph[risco sistemático] e o segundo o #emph[idiossincrático] do Capítulo 10; a razão $beta_i^2 sigma_M^2 \/ sigma_i^2$ é o $R^2$ da regressão. Em uma carteira, os betas se somam linearmente (com os pesos), e o risco idiossincrático se dilui pelo efeito do item F.2.
