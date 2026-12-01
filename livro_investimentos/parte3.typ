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

=== 9.1 Retorno e risco de uma carteira

Seja uma carteira com pesos $bold(w) = (w_1, dots, w_n)^T$ que somam 1, vetor de retornos esperados $bold(mu)$ e matriz de covariância $Sigma$. Então
$ mu_p = bold(w)^T bold(mu), quad sigma_p^2 = bold(w)^T Sigma bold(w) = sum_i sum_j w_i w_j sigma_(i j). $
Com dois ativos, $sigma_p^2 = w_1^2 sigma_1^2 + w_2^2 sigma_2^2 + 2 w_1 w_2 rho sigma_1 sigma_2$. Quando $rho < 1$, a volatilidade da carteira é #strong[menor] que a média ponderada
das volatilidades: esse é o efeito da diversificação, formalizado por Markowitz (1952).

=== 9.2 Carteira de mínima variância e fronteira eficiente

#proposicao("carteira de variância mínima global")[
  Sem restrição de venda a descoberto, a carteira de menor variância é
  $ bold(w)_"MV" = (Sigma^(-1) bold(1)) / (bold(1)^T Sigma^(-1) bold(1)). $
  A #strong[fronteira eficiente] é o conjunto de carteiras de maior retorno esperado para cada nível de risco, acima da carteira de variância mínima.
]

#exemplo("dois ativos")[
  Ativo 1: $mu_1 = "10%"$, $sigma_1 = "15%"$. Ativo 2: $mu_2 = "14%"$, $sigma_2 = "25%"$. Para correlações $rho = "0,3"$ e $rho = -"0,5"$:
]

```python
import numpy as np
mu = np.array([.10, .14]); s = np.array([.15, .25]); one = np.ones(2)
for rho in (.3, -.5):
    C = np.array([[s[0]**2, rho*s[0]*s[1]], [rho*s[0]*s[1], s[1]**2]])
    w = np.linalg.solve(C, one); w /= w.sum()
    print(f"rho={rho:+.1f}  w={w.round(3)}  sigma={np.sqrt(w@C@w):.4f}  mu={w@mu:.4f}")
```

```
rho=+0.3  w=[0.82 0.18]  sigma=0.1431  mu=0.1072
rho=-0.5  w=[0.663 0.337]  sigma=0.0928  mu=0.1135
```

#exemplo("leitura")[
  Com correlação de 0,3, a carteira de variância mínima tem volatilidade de 14,3%, abaixo da do ativo menos arriscado (15%). Com correlação de −0,5, ela cai para 9,3% e ainda alcança retorno esperado maior (11,35%).
  A queda do risco vem inteiramente da imperfeição da correlação. No caso limite de $rho = 1$ a matriz $Sigma$ é singular e não há ganho de diversificação.
]

=== 9.3 Ativo livre de risco, carteira tangente e CML

Com um ativo livre de risco de retorno $r_f$, o investidor combina o ativo livre de risco com uma carteira de ativos de risco. A reta de maior inclinação, tangente à fronteira eficiente,
define a #strong[carteira tangente] $bold(w)_T prop Sigma^(-1)(bold(mu) - r_f bold(1))$ (normalizada para somar 1), que maximiza o #strong[índice de Sharpe]
$ S = (mu_p - r_f) / sigma_p. $
A reta que liga $r_f$ à carteira tangente chama-se #strong[Linha do Mercado de Capitais] (CML). O #strong[teorema da separação] (Tobin, 1958) afirma que todos os investidores avessos ao risco
mantêm a mesma carteira de ativos de risco (a tangente) e diferem apenas na proporção alocada ao ativo livre de risco.

Com $r_f = "6%"$ e $rho = "0,3"$ no exemplo anterior, a carteira tangente tem pesos de 54,2% e 45,8%, retorno esperado de 11,83%, volatilidade de 15,9% e índice de Sharpe de 0,367.

=== 9.4 Limitações práticas

- *Erro de estimação*: a otimização é muito sensível aos retornos esperados; pequenas perturbações geram carteiras extremas, que "maximizam erros" (Michaud, 1989).
- *Instabilidade da covariância*: correlações aumentam em crises, exatamente quando a diversificação é mais necessária.
- *Distribuições não normais*: variância ignora assimetria e caudas gordas.
- *Remédios*: restrições de pesos, encolhimento (#emph[shrinkage]) da covariância (Ledoit e Wolf), o modelo de Black-Litterman e a otimização robusta.

#atencao[
  Otimizar uma carteira com retornos esperados históricos e sem restrições é uma receita clássica para uma carteira concentrada e instável. Em prática, a covariância é mais confiável que a média.
]

#resumo[
  Diversificação reduz risco quando $rho < 1$. A fronteira eficiente reúne as melhores combinações de retorno e risco; com ativo livre de risco, a carteira tangente maximiza o índice de Sharpe e todos os
  investidores combinam-na com o caixa. A prática exige tratar o erro de estimação.
]

#exercicios[
  + Calcule a volatilidade de uma carteira 50/50 de dois ativos com $sigma = "20%"$ e $rho = "0,5"$. Resposta: aproximadamente 17,3%.
  + Mostre que, com $rho = -1$, é possível obter uma carteira com volatilidade zero e encontre os pesos.
  + Explique o teorema da separação em termos de decisão em duas etapas.
]

== Capítulo 10 --- CAPM e modelos de fatores

=== 10.1 Risco sistemático e idiossincrático

Decomponha a variância de um ativo em uma parte que depende do mercado e outra específica. Em carteiras bem diversificadas, o risco específico (#emph[idiossincrático]) tende a desaparecer, e resta o risco #strong[sistemático],
que não pode ser diversificado. Como somente o risco que não se diversifica deve ser remunerado, o prêmio de risco de um ativo depende de sua exposição ao mercado, e não de sua volatilidade total.

=== 10.2 O CAPM

O Modelo de Precificação de Ativos de Capital (Sharpe, 1964; Lintner, 1965; Mossin, 1966) deriva, sob hipóteses de investidores média-variância homogêneos, mercado sem fricções e existência de ativo livre de risco, a relação
$ bb(E)[R_i] - r_f = beta_i (bb(E)[R_M] - r_f), quad beta_i = "Cov"(R_i, R_M) / "Var"(R_M). $
A relação linear entre retorno esperado e $beta$ é a #strong[Linha do Mercado de Títulos] (SML). A carteira de mercado é a carteira tangente de todos os investidores.

#exemplo("custo do capital próprio")[
  Com $r_f = "6%"$, prêmio de mercado de 5% e $beta = "1,2"$, o retorno exigido é $"6%" + "1,2" times "5%" = "12%"$.
]

O #strong[alfa de Jensen] é o retorno acima do previsto pelo CAPM: $alpha_i = bar(R)_i - r_f - beta_i(bar(R)_M - r_f)$. Estima-se por regressão
$ R_(i t) - r_(f t) = alpha_i + beta_i (R_(M t) - r_(f t)) + epsilon_(i t). $

=== 10.3 Evidências e críticas

O CAPM é analiticamente elegante, mas o teste empírico é difícil: Roll (1977) mostra que a carteira de mercado verdadeira é inobservável. Dados mostram que a SML é mais plana do que prevista (ativos de baixo beta têm alfa
positivo) e que outras características (tamanho, valor, momento) explicam retornos médios.

=== 10.4 APT e modelos multifatoriais

A Teoria de Precificação por Arbitragem (Ross, 1976) assume que retornos seguem um modelo de fatores,
$ R_i = a_i + sum_(k=1)^K b_(i k) F_k + epsilon_i, $
e que, na ausência de arbitragem, o retorno esperado é $bb(E)[R_i] = r_f + sum_k b_(i k) lambda_k$, em que $lambda_k$ é o prêmio por unidade de exposição ao fator $k$. O APT exige menos hipóteses que o CAPM, mas não identifica
quais são os fatores.

O modelo de três fatores de Fama e French (1993) adiciona ao mercado os fatores #emph[tamanho] (SMB, pequenas menos grandes) e #emph[valor] (HML, valor menos crescimento); extensões incluem #emph[momento] (Jegadeesh e Titman, 1993),
#emph[rentabilidade] e #emph[investimento] (Fama e French, 2015). Esses fatores sustentam produtos de #emph[smart beta] e a análise de atribuição de desempenho.

#atencao[
  Um fator robusto precisa de explicação econômica (compensação por risco ou viés comportamental) e de persistência fora da amostra. Fatores descobertos por mineração de dados tendem a desaparecer depois da publicação.
]

#resumo[
  O CAPM afirma que apenas o risco sistemático (beta) é remunerado. Modelos multifatoriais ampliam essa lógica com fatores como tamanho, valor e momento. O alfa é o retorno não explicado pelos fatores e deve ser testado com cautela.
]

#exercicios[
  + Um ativo tem beta 0,8, $r_f = "6%"$ e prêmio de mercado de 5,5%. Qual o retorno esperado pelo CAPM?
  + Um fundo rendeu 14% com beta de 1,1; o mercado rendeu 12% e $r_f = "6%"$. Calcule o alfa de Jensen. Resposta: $14 - 6 - "1,1" times 6 = "1,4%"$.
  + Por que o risco idiossincrático não é remunerado no CAPM?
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
