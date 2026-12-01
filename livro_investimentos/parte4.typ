#import "estilo.typ": *

= Parte IV --- Renda Variável, Valuation e Derivativos

== Capítulo 12 --- Valuation de ações

=== 12.1 O valor de uma ação como valor presente

O valor de um ativo é o valor presente dos fluxos que ele gera, descontados a uma taxa que reflete seu risco. Para uma ação, os fluxos são os dividendos futuros:
$ P_0 = sum_(t=1)^infinity D_t / (1 + r)^t. $
Aqui $r$ é o custo do capital próprio, tipicamente estimado pelo CAPM (Capítulo 10). Se os dividendos crescem à taxa constante $g < r$, obtém-se o #strong[modelo de Gordon]:
$ P_0 = D_1 / (r - g). $

#exemplo("modelo de Gordon")[
  Dividendo esperado de R\$ 2,00 no próximo ano, $r = "14%"$ e $g = "6%"$: $P_0 = "2,00" / ("0,14" - "0,06") = $ R\$ 25,00. Uma pequena revisão da taxa de crescimento altera muito o preço: com $g = "7%"$,
  o valor sobe a R\$ 28,57 (+14%). A elevada sensibilidade a $(r - g)$ é uma fonte central de incerteza em avaliações.
]

=== 12.2 Fluxo de caixa descontado (DCF)

Em vez de dividendos, o DCF avalia o fluxo de caixa livre para a firma (FCFF) a uma taxa que reflete o custo médio ponderado de capital (WACC):
$ "WACC" = E / (E + D) r_E + D / (E + D) r_D (1 - tau), $
em que $E$ e $D$ são valores de mercado do capital próprio e da dívida, $r_E$ e $r_D$ os custos respectivos e $tau$ a alíquota de imposto (o juro é dedutível). O valor da empresa é
$ V = sum_(t=1)^N "FCFF"_t / (1 + "WACC")^t + "VT" / (1 + "WACC")^N, quad "VT" = ("FCFF"_N (1 + g)) / ("WACC" - g). $
O valor das ações é $V$ menos a dívida líquida.

```python
fcf = [100, 110, 120]; wacc = 0.12; g = 0.04
vt = fcf[-1] * (1 + g) / (wacc - g)
vp_fcf = sum(f / (1 + wacc) ** (i + 1) for i, f in enumerate(fcf))
vp_vt = vt / (1 + wacc) ** len(fcf)
print(f"VT={vt:.0f}  VP(VT)={vp_vt:.1f}  Valor da firma={vp_fcf + vp_vt:.1f}  Peso do VT={vp_vt / (vp_fcf + vp_vt):.1%}")
```

```
VT=1560  VP(VT)=1110.4  Valor da firma=1372.8  Peso do VT=80.9%
```

#atencao[
  Neste exemplo, 81% do valor vem da perpetuidade. Isso é típico: projeções explícitas de poucos anos pesam pouco, e o valor depende de $g$ e do WACC. Faça sempre uma análise de sensibilidade
  da avaliação a ambos e verifique se $g$ é compatível com o crescimento de longo prazo da economia.
]

=== 12.3 Valuation relativo: múltiplos

Os múltiplos comparam o preço a uma medida de desempenho: P/L (preço/lucro), EV/EBITDA, P/VPA (preço/valor patrimonial), #emph[dividend yield]. Eles são rápidos, mas mascaram hipóteses
de crescimento, risco e retorno sobre o capital. Há relações teóricas: no modelo de Gordon, $P_0 / L_1 = ("payout") / (r - g)$, de modo que um P/L alto reflete crescimento alto, risco baixo ou payout alto.

=== 12.4 O teorema de Modigliani-Miller

#proposicao("Modigliani-Miller (1958)")[
  Em mercados perfeitos (sem impostos, custos de falência ou assimetria de informação), o valor da firma independe de sua estrutura de capital e de sua política de dividendos. A alavancagem eleva o custo do capital próprio
  de modo a compensar o menor custo da dívida, mantendo o WACC constante.
]

Com impostos corporativos, o benefício fiscal da dívida aumenta o valor da firma, e com custos de falência e de agência surge a #emph[teoria do trade-off]: a estrutura ótima equilibra benefício fiscal e custos de dificuldades financeiras.
Na vertente da #emph[pecking order] (Myers e Majluf, 1984), assimetrias de informação levam as empresas a preferirem lucros retidos, depois dívida, e por último emissão de ações.

#mercado[
  No Brasil, a distribuição de lucros a acionistas pode ocorrer por dividendos e por juros sobre capital próprio (JCP), com tratamentos tributários distintos e sujeitos a alterações legislativas;
  verifique a norma vigente antes de comparar o #emph[yield] líquido de empresas.
]

#resumo[
  O valor de uma ação é o valor presente dos fluxos futuros, descontados a uma taxa de risco. O DCF depende fortemente da perpetuidade; múltiplos são atalhos comparativos. Modigliani-Miller estabelece a irrelevância da estrutura de capital em mercado perfeito,
  e as fricções reintroduzem o debate.
]

#exercicios[
  + Calcule o preço pelo modelo de Gordon com $D_1 = $ R\$ 3,00, $r = "12%"$ e $g = "5%"$. Resposta: R\$ 42,86.
  + Explique por que um P/L alto não indica, por si só, que a ação está cara.
  + Qual o efeito, em MM com imposto, de substituir capital próprio por dívida sobre o valor da firma?
]

== Capítulo 13 --- Contratos a termo, futuros e swaps

=== 13.1 Derivativos e suas funções

Um derivativo é um contrato cujo valor deriva de outro ativo ou variável (o #emph[ativo subjacente]). Servem a três funções: #strong[proteção] (#emph[hedge]), #strong[especulação] e #strong[arbitragem].
Contratos a termo são bilaterais e feitos sob medida; contratos futuros são padronizados, negociados em bolsa, com contraparte central e ajuste diário de margens.

=== 13.2 Preço a termo e custo de carregamento

Sob ausência de arbitragem, o preço futuro de um ativo que não gera rendimento e que pode ser guardado sem custo, com vencimento em $T$ anos e taxa livre de risco $r$ (contínua), é
$ F_0 = S_0 e^(r T). $
Se o ativo paga rendimento contínuo $q$ (dividendos, #emph[carry]) e tem custo de armazenagem $u$, vale $F_0 = S_0 e^((r - q + u) T)$.

#proposicao("argumento de arbitragem")[
  Se $F_0 > S_0 e^(r T)$, compra-se o ativo a vista financiado a taxa $r$ e vende-se o futuro, travando lucro sem risco. Se $F_0 < S_0 e^(r T)$, faz-se a operação inversa. Em equilíbrio, vale a relação acima.
]

#exemplo("futuro de um ativo")[
  $S_0 = 100$, $r = "10%"$ a.a. em capitalização composta, $T = "0,5"$. $F_0 = 100 times ("1,10")^("0,5") approx "104,88"$. Se o futuro estiver sendo negociado a 106, vende-se o futuro e compra-se o ativo financiado;
  ao vencimento obtém-se $106 - "104,88" = "1,12"$ por unidade sem risco.
]

=== 13.3 Hedge

Um exportador que receberá dólares em 3 meses pode vender dólar futuro para travar a taxa de câmbio. O #strong[risco de base] surge quando o ativo ou o vencimento do hedge não coincide com o do contrato.
A razão de hedge de variância mínima é $h^* = rho sigma_S / sigma_F$, em que $rho$ é a correlação entre variações do preço a vista e do futuro, e $sigma_S$, $sigma_F$ as volatilidades respectivas.

=== 13.4 Swaps

Um #strong[swap] troca fluxos de caixa de dois indexadores sobre um valor nocional. Um swap #emph[DI × pré] troca o CDI acumulado por uma taxa prefixada: quem recebe pré e paga CDI
se beneficia da queda dos juros e quem faz o inverso protege-se da alta. O valor de um swap é a diferença entre os valores presentes das duas pernas; no início, a taxa fixa é escolhida de modo que o valor seja zero.

#atencao[
  Derivativos alavancam: o ganho e a perda são proporcionais ao nocional, e não ao capital investido em margem. O risco principal não é o instrumento, e sim a posição sem controle de limites.
]

#resumo[
  O preço a termo decorre do custo de carregamento por arbitragem. Futuros são padronizados e liquidados diariamente; swaps trocam indexadores. O hedge reduz risco, mas sobra o risco de base.
]

#exercicios[
  + Calcule o preço futuro de um ativo a vista de R\$ 50, $r = "12%"$ a.a. (composta), por 1 ano e sem rendimento. Resposta: R\$ 56,00.
  + Se $rho = "0,9"$, $sigma_S = "20%"$ e $sigma_F = "18%"$, qual a razão de hedge de variância mínima? Resposta: 1,0.
  + Descreva a posição em swap DI × pré de quem espera queda dos juros.
]

== Capítulo 14 --- Opções

=== 14.1 Definições e payoffs

Uma #strong[opção de compra] (#emph[call]) dá o direito, mas não a obrigação, de comprar o ativo por um preço de exercício $K$ até (ou em) uma data de vencimento. Uma #strong[opção de venda] (#emph[put]) dá o direito de vender.
No vencimento, com preço $S_T$ do ativo:
$ "payoff"_"call" = max(S_T - K, 0), quad "payoff"_"put" = max(K - S_T, 0). $
O comprador paga um prêmio e limita a perda a esse prêmio; o lançador recebe o prêmio e assume perdas potencialmente grandes.

=== 14.2 Paridade put-call

#proposicao("paridade put-call (opções europeias, sem dividendos)")[
  Para uma call $c$ e uma put $p$ europeias de mesmo $K$ e $T$:
  $ c - p = S_0 - K e^(-r T). $
  A relação decorre de arbitragem: comprar a call e vender a put equivale a comprar o ativo a prazo.
]

=== 14.3 Modelo binomial

Em um modelo de um período, o ativo em $S_0$ pode subir para $u S_0$ ou cair para $d S_0$, e o juro simples é $r$. Constrói-se uma carteira replicante da opção, e o preço da opção é o valor presente de sua
esperança sob a medida #strong[neutra ao risco], com probabilidade
$ q = (1 + r - d) / (u - d), quad c_0 = (q c_u + (1 - q) c_d) / (1 + r). $

#exemplo("call com um passo")[
  $S_0 = 100$, $u = "1,2"$, $d = "0,8"$, $r = "5%"$, $K = 100$. Então $c_u = 20$ e $c_d = 0$. $q = ("1,05" - "0,8")/("1,2" - "0,8") = "0,625"$ e $c_0 = "0,625" times 20 / "1,05" approx$ R\$ 11,90.
  A carteira replicante usa $Delta = (20 - 0)/(120 - 80) = "0,5"$ ação e empréstimo equivalente. Note que a probabilidade #emph[real] de alta não aparece no preço.
]

A ideia central é que o preço da opção depende da possibilidade de replicação, e não das crenças sobre a direção do ativo. Com muitos passos, o modelo converge ao de Black-Scholes (Cox, Ross e Rubinstein, 1979).

=== 14.4 O modelo de Black-Scholes-Merton

Sob a hipótese de que $S$ segue um movimento geométrico browniano, $d S = mu S d t + sigma S d W$, com volatilidade constante e juro $r$ constante, o preço de uma call europeia sem dividendos é (Black e Scholes, 1973; Merton, 1973)
$ c = S_0 N(d_1) - K e^(-r T) N(d_2), $
$ d_1 = (ln(S_0 slash K) + (r + sigma^2 slash 2) T) / (sigma sqrt(T)), quad d_2 = d_1 - sigma sqrt(T), $
em que $N$ é a função de distribuição normal padrão. $N(d_2)$ é a probabilidade, sob a medida neutra ao risco, de exercício; $N(d_1)$ é o #emph[delta] da call.

```python
import numpy as np
from scipy.stats import norm
def bs(S, K, T, r, sg):
    d1 = (np.log(S / K) + (r + sg**2 / 2) * T) / (sg * np.sqrt(T)); d2 = d1 - sg * np.sqrt(T)
    c = S * norm.cdf(d1) - K * np.exp(-r * T) * norm.cdf(d2)
    p = c - S + K * np.exp(-r * T)          # paridade put-call
    return c, p, norm.cdf(d1)
c, p, delta = bs(100, 100, 1, 0.05, 0.20)
print(f"call={c:.3f}  put={p:.3f}  delta={delta:.3f}")
```

```
call=10.451  put=5.574  delta=0.637
```

=== 14.5 As gregas

#table(
  columns: (auto, auto, 1fr),
  table.header([Medida], [Símbolo], [Sensibilidade a]),
  [Delta], [$Delta = partial c / partial S$], [Preço do ativo (para a call BS: $N(d_1)$)],
  [Gama], [$Gamma = partial^2 c / partial S^2$], [Variação do delta; é a convexidade da opção],
  [Vega], [$nu = partial c / partial sigma$], [Volatilidade],
  [Teta], [$Theta = partial c / partial t$], [Passagem do tempo (a opção "derrete")],
  [Rô], [$rho = partial c / partial r$], [Taxa de juros],
)

O #strong[hedge dinâmico] mantém a carteira neutra em delta, rebalanceando conforme o preço se move; seu custo reflete a diferença entre a volatilidade realizada e a implícita.

=== 14.6 Volatilidade implícita e o #emph[smile]

A volatilidade implícita é o valor de $sigma$ que iguala o preço do modelo ao preço observado. Se o modelo fosse exato, ela seria a mesma para todos os preços de exercício; na prática ela forma um #emph[smile]
ou #emph[skew], o que indica que a distribuição real tem caudas mais gordas e assimetria em relação à lognormal. A volatilidade implícita é usada como medida de expectativa de risco do mercado.

#resumo[
  Opções têm payoff não linear. A paridade put-call decorre de arbitragem; o preço binomial e o de Black-Scholes usam replicação e a medida neutra ao risco. As gregas medem sensibilidades e orientam o hedge, e o #emph[smile] revela as limitações da lognormalidade.
]

#exercicios[
  + Verifique a paridade put-call com os valores do exemplo: $"10,451" - "5,574"$ deve ser igual a $100 - 100 e^(-"0,05")$.
  + Desenhe o payoff de uma compra de call de $K = 100$ com prêmio 10 e explique o ponto de equilíbrio.
  + Por que a probabilidade real de alta não afeta o preço da opção no modelo binomial?
]
