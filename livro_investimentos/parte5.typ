#import "estilo.typ": *

= Parte V --- Risco, Desempenho e Alocação

== Capítulo 15 --- Medidas de risco

=== 15.1 Tipologia de riscos

O risco financeiro divide-se em categorias que exigem tratamentos distintos: #strong[risco de mercado] (variação de preços, juros, câmbio), #strong[risco de crédito] (inadimplência da contraparte), #strong[risco de liquidez]
(impossibilidade de desfazer posições sem perda relevante, ou de honrar resgates), #strong[risco operacional] (falhas de processos, pessoas, sistemas ou eventos externos) e #strong[risco legal e regulatório].
A volatilidade captura apenas parte do risco de mercado e trata ganhos e perdas simetricamente.

=== 15.2 Value at Risk (VaR)

#definicao("Value at Risk")[
  O VaR com nível de confiança $alpha$ e horizonte $h$ é a perda máxima que não deve ser excedida com probabilidade $alpha$ naquele horizonte, ou seja, o quantil da distribuição de perdas $L$:
  $ "VaR"_alpha = inf { l : P(L <= l) >= alpha }. $
]

Três abordagens de cálculo:

- *Paramétrico (variância-covariância)*: supõe retornos normais; $"VaR"_alpha = z_alpha sigma V sqrt(h)$, com $z_("95%") = "1,645"$ e $z_("99%") = "2,326"$. Rápido, mas subestima caudas gordas.
- *Simulação histórica*: usa o quantil empírico dos retornos passados; sem hipótese de distribuição, mas depende da janela e assume que o passado representa o futuro.
- *Monte Carlo*: simula cenários a partir de um modelo estocástico; flexível para instrumentos não lineares, ao custo de risco de modelo e de esforço computacional.

#exemplo("VaR paramétrico")[
  Carteira de R\$ 1.000.000, volatilidade anual de 18% e média zero. A volatilidade diária é $"18%" / sqrt(252) = "1,134%"$.
]

```python
import numpy as np
from scipy.stats import norm
V, sd = 1_000_000, 0.18 / np.sqrt(252)
print(f"sigma diario={sd:.4%}")
print(f"VaR 95% 1d = R$ {norm.ppf(.95)*sd*V:,.0f} | VaR 99% 1d = R$ {norm.ppf(.99)*sd*V:,.0f}")
print(f"ES 95% 1d  = R$ {sd*norm.pdf(norm.ppf(.95))/.05*V:,.0f} | VaR 95% 10d = R$ {norm.ppf(.95)*sd*np.sqrt(10)*V:,.0f}")
```

```
sigma diario=1.1339%
VaR 95% 1d = R$ 18,651 | VaR 99% 1d = R$ 26,378
ES 95% 1d  = R$ 23,389 | VaR 95% 10d = R$ 58,979
```

=== 15.3 Limitações e Expected Shortfall

O VaR não informa #emph[quanto] se perde quando o limite é excedido, e não é uma medida coerente porque pode violar a subaditividade: o VaR da carteira pode superar a soma dos VaRs individuais (Artzner et al., 1999).
O #strong[Expected Shortfall] (ES, ou CVaR) é a perda esperada condicionada a exceder o VaR,
$ "ES"_alpha = bb(E)[L | L >= "VaR"_alpha], $
é coerente, e vem sendo adotado em regulação (Basileia). No exemplo, o ES de 95% (R\$ 23.389) supera o VaR (R\$ 18.651).

=== 15.4 Backtesting

Valida-se o modelo contando violações: com VaR de 99% e 250 dias, espera-se cerca de $250 times "1%" = "2,5"$ violações. O teste de Kupiec compara a frequência observada com a esperada. A regra do "semáforo" de Basileia
classifica 0 a 4 violações em 250 dias como zona verde, 5 a 9 como amarela e 10 ou mais como vermelha.

=== 15.5 Testes de estresse e risco de liquidez

Como VaR e ES são estimados em condições "normais", complementam-se com #strong[testes de estresse] (cenários históricos, como crises passadas, e hipotéticos, como choques de juros e câmbio) e com análise de #strong[liquidez]
(prazo para liquidar a posição a um custo aceitável, e descasamento entre prazo de resgate do fundo e liquidez dos ativos).

#atencao[
  Um VaR baixo não significa risco baixo. Em crises, correlações sobem, a liquidez some e a distribuição de perdas tem caudas mais gordas do que a normal. Use VaR como limite de gestão diária, não como retrato de pior caso.
]

#resumo[
  VaR é um quantil de perdas; ES é a média das perdas além dele. O cálculo paramétrico, histórico e Monte Carlo diferem em hipóteses. Backtesting valida o modelo, e testes de estresse tratam do que ele não captura.
]

#exercicios[
  + Para uma carteira de R\$ 5.000.000 e volatilidade diária de 0,9%, calcule o VaR paramétrico de 99% em um dia. Resposta: cerca de R\$ 104.670.
  + Por que o VaR pode violar a subaditividade?
  + Quantas violações, em 250 dias, indicam o modelo na zona amarela segundo o semáforo de Basileia?
]

== Capítulo 16 --- Avaliação de desempenho

=== 16.1 Retorno ponderado pelo tempo e pelo dinheiro

O #strong[retorno ponderado pelo tempo] (TWR) encadeia os retornos de subperíodos e elimina o efeito de aportes e resgates; mede a qualidade da decisão do gestor. O #strong[retorno ponderado pelo dinheiro] (MWR, ou TIR da carteira)
considera o momento e o tamanho dos fluxos; mede a experiência do investidor.

#exemplo("TWR versus MWR")[
  Patrimônio inicial R\$ 100; no primeiro período, retorno de +10%, e o patrimônio vai a R\$ 110; o cliente aporta R\$ 100 (R\$ 210); no segundo período, retorno de −5%, e o patrimônio final é R\$ 199,50.
  O TWR é $"1,10" times "0,95" - 1 = "4,5%"$. A TIR do fluxo $(-100, -100, +"199,5")$ é de aproximadamente −0,17% por período. O gestor entregou +4,5% pelo tempo, mas o cliente, que aportou antes da queda,
  teve retorno ligeiramente negativo.
]

=== 16.2 Medidas ajustadas ao risco

#table(
  columns: (auto, auto, 1fr),
  table.header([Medida], [Fórmula], [Interpretação]),
  [Sharpe], [$(R_p - r_f) / sigma_p$], [Excesso de retorno por unidade de risco total],
  [Treynor], [$(R_p - r_f) / beta_p$], [Excesso de retorno por unidade de risco sistemático],
  [Alfa de Jensen], [$R_p - [r_f + beta_p (R_M - r_f)]$], [Retorno acima do previsto pelo CAPM],
  [Sortino], [$(R_p - r_"min") / sigma_"down"$], [Considera apenas a volatilidade abaixo do retorno mínimo aceitável],
  [Information ratio], [$(R_p - R_B) / "TE"$], [Retorno ativo por unidade de #emph[tracking error] (desvio do retorno ativo)],
)

#exemplo("Sharpe")[
  Fundo A: retorno de 12% e volatilidade de 10%. Fundo B: 15% e 20%. Com $r_f = "6%"$, $S_A = "0,60"$ e $S_B = "0,45"$. B rende mais, mas A rende mais por unidade de risco; um investidor que pode alavancar ou
  desalavancar com o ativo livre de risco prefere A.
]

O Sharpe pressupõe que a volatilidade capta o risco: estratégias que vendem caudas (por exemplo, vender opções fora do dinheiro) exibem Sharpe alto até a perda rara se materializar.

=== 16.3 Atribuição de desempenho (Brinson)

A atribuição decompõe a diferença entre o retorno da carteira $R_P$ e do #emph[benchmark] $R_B$ em efeito de #strong[alocação] (pesos diferentes do benchmark em cada classe), #strong[seleção] (retornos diferentes dentro de cada classe) e #strong[interação]:
$ R_P - R_B = underbrace(sum_i (w_i^P - w_i^B)(R_i^B - R_B), "alocação") + underbrace(sum_i w_i^B (R_i^P - R_i^B), "seleção") + underbrace(sum_i (w_i^P - w_i^B)(R_i^P - R_i^B), "interação"). $

#exemplo("Brinson")[
  Benchmark: 60% em ações (retorno de 10%) e 40% em renda fixa (8%): $R_B = "9,2%"$. Carteira: 70% em ações (12%) e 30% em renda fixa (8%): $R_P = "10,8%"$. O excesso é de 1,6 ponto percentual, formado por 0,2 de alocação,
  1,2 de seleção e 0,2 de interação. A maior parte vem de escolher melhores ativos dentro de ações, e não de ter mais ações.
]

=== 16.4 Escolha do #emph[benchmark]

Um #emph[benchmark] adequado é #strong[investível], #strong[mensurável], #strong[transparente] e #strong[apropriado] ao mandato (Bailey et al.). Comparar um fundo multimercado com o Ibovespa, ou um fundo de crédito
com o CDI sem considerar prazo e liquidez, produz conclusões enganosas.

#atencao[
  Rentabilidade passada não garante rentabilidade futura. Avalie sempre janelas longas, custos (taxa de administração e de performance), o risco assumido e o viés de sobrevivência (fundos que fecharam não aparecem nas bases).
]

#resumo[
  TWR mede o gestor, MWR mede o investidor. Sharpe, Treynor, Jensen, Sortino e IR ajustam o retorno ao risco de formas diferentes. A atribuição de Brinson separa alocação, seleção e interação. Um bom #emph[benchmark] é condição para conclusões válidas.
]

#exercicios[
  + Calcule o Sharpe de uma carteira com retorno de 10%, $r_f = "7%"$ e volatilidade de 6%. Resposta: 0,5.
  + Por que o TWR não depende do tamanho e do momento dos aportes?
  + O alfa de Jensen de um fundo com retorno de 11%, beta de 0,9, $r_f = "6%"$ e retorno de mercado de 10% é de quanto? Resposta: $11 - 6 - "0,9" times 4 = "1,4%"$.
]

== Capítulo 17 --- Alocação de ativos e gestão patrimonial

=== 17.1 A decisão de alocação

Estudos empíricos clássicos (Brinson, Hood e Beebower, 1986) atribuem a maior parte da #emph[variabilidade ao longo do tempo] dos retornos de carteiras à política de alocação, e não à seleção de ativos ou à escolha do momento de mercado.
A leitura correta é de variabilidade, e não do nível do retorno; ainda assim, a alocação é a decisão de maior impacto.

=== 17.2 Política de investimento

Um #strong[Investment Policy Statement] (IPS) documenta objetivos, restrições e regras. Seus elementos usuais são:

#table(
  columns: (auto, 1fr),
  table.header([Elemento], [Conteúdo]),
  [Objetivos], [Retorno requerido (por exemplo, o necessário para atingir uma meta de patrimônio) e tolerância a risco (capacidade e disposição)],
  [Horizonte], [Prazo e eventos previstos (compra de imóvel, aposentadoria, sucessão)],
  [Liquidez], [Reserva de emergência e necessidades de caixa],
  [Tributação e legal], [Regime fiscal, restrições, previdência, sucessão],
  [Preferências], [Exclusões, critérios ESG, restrições de concentração],
)

Distinguem-se #strong[capacidade] de assumir risco (objetiva: patrimônio, horizonte, estabilidade da renda) e #strong[disposição] (subjetiva: tolerância psicológica). A alocação deve respeitar o menor dos dois.

=== 17.3 Alocação estratégica e tática

A #strong[alocação estratégica] (SAA) define os pesos-alvo de longo prazo por classe (por exemplo, 60% renda variável e 40% renda fixa), a partir de retornos, riscos e correlações esperados. A #strong[alocação tática] (TAA) admite desvios temporários
em torno desses pesos para aproveitar avaliações de curto prazo. O rebalanceamento por bandas (por exemplo, ±5 pontos percentuais) ou periódico restaura o alvo e disciplina a compra do que caiu e a venda do que subiu.

#exemplo("deriva da carteira")[
  Carteira de 60% em ações e 40% em renda fixa. Em um ano, as ações sobem 20% e a renda fixa 4%: os pesos passam a 63,4% e 36,6%. Se a banda é de ±5 pontos, não é necessário rebalancear, mas depois de mais um ano de altas
  sucessivas o desvio ultrapassaria a banda e acionaria a venda de ações.
]

=== 17.4 Modelo de Black-Litterman

O modelo de Black e Litterman (1992) parte dos retornos #emph[implícitos] no equilíbrio de mercado, $bold(Pi) = delta Sigma bold(w)_"mkt"$, e os combina, por meio de uma formulação bayesiana, com visões subjetivas do gestor com graus de confiança variáveis,
gerando retornos esperados mais estáveis e carteiras menos extremas do que a otimização pura de Markowitz.

=== 17.5 Ciclo de vida e passivos

O planejamento de ciclo de vida sugere reduzir a exposição a risco à medida que o horizonte se encurta (#emph[glide path]), pois o capital humano (valor presente de rendimentos futuros do trabalho) se converte em capital financeiro. Em gestão de ativos e passivos (ALM),
o foco desloca-se do retorno absoluto para o financiamento dos passivos, associando duration e fluxo dos ativos aos do passivo (Capítulo 5).

=== 17.6 Wealth management

A gestão patrimonial de famílias combina alocação, planejamento tributário e sucessório, gestão de liquidez, proteção (seguros e previdência) e governança. Seu valor decorre menos de "ganhar do mercado" e mais de decisões consistentes de
alocação, custos baixos, eficiência tributária e disciplina comportamental.

#resumo[
  A alocação é a decisão central. O IPS traduz objetivos e restrições em política; SAA e TAA operacionalizam a política; o rebalanceamento a mantém. Black-Litterman melhora a robustez das estimativas, e o ciclo de vida e o passivo dão o contexto de risco.
]

#exercicios[
  + Defina capacidade e disposição de risco e dê um exemplo de cliente com alta capacidade e baixa disposição.
  + Uma carteira de 50% em ações e 50% em renda fixa tem, após um ano, ações +30% e renda fixa +6%. Calcule os novos pesos.
  + Explique por que rebalancear tende a ser uma estratégia "contrária" (#emph[contrarian]).
]
