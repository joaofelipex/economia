#import "estilo.typ": *

= Parte V --- Risco, Desempenho e Alocação

== Capítulo 15 --- Medidas de risco
#objetivos[
  - Estimar volatilidade (EWMA, GARCH) e calcular VaR e Expected Shortfall.
  - Decompor o risco de uma carteira e fazer backtesting.
  - Entender os limites do VaR, testes de estresse, liquidez e governança de risco.
]


=== 15.1 Tipologia e medidas elementares

O risco financeiro divide-se em categorias que exigem tratamentos distintos:

#table(
  columns: (auto, 1fr),
  table.header([Risco], [Definição e exemplo]),
  [Mercado], [Perdas por variação de preços de ações, juros, câmbio, #emph[commodities] e volatilidades.],
  [Crédito], [Perdas por inadimplência ou deterioração da qualidade de crédito da contraparte ou do emissor (Capítulo 7).],
  [Liquidez], [De #emph[mercado]: não conseguir desfazer posições sem perda relevante; de #emph[financiamento]: não conseguir honrar saques ou chamadas de margem.],
  [Operacional], [Perdas por falhas de processos, pessoas, sistemas ou eventos externos (Capítulo 18).],
  [Legal e regulatório], [Perdas por descumprimento de normas ou invalidade de contratos.],
  [Modelo], [Perdas por uso de um modelo inadequado ou mal calibrado.],
)

#strong[Volatilidade e medidas assimétricas.] A volatilidade é o desvio-padrão dos retornos e trata ganhos e perdas simetricamente. Investidores, porém, preocupam-se com perdas. Duas medidas alternativas são a #strong[semivariância] (variância apenas dos retornos abaixo de um alvo) e o #strong[desvio de baixa] (#emph[downside deviation], sua raiz quadrada), usado no índice de Sortino (Capítulo 16). O #strong[#emph[drawdown]] mede a queda desde o último máximo, $"DD"_t = W_t / max_(s <= t) W_s - 1$, e o #strong[#emph[drawdown] máximo] é seu mínimo: capta a pior perda de quem investiu no pior momento.

#exemplo("drawdown máximo")[
  Retornos anuais de +10%, −20%, +15%, −25% e +30%. A riqueza, partindo de 1, evolui para 1,100; 0,880; 1,012; 0,759 e 0,987. O pico é 1,100 e o vale, 0,759, de modo que o #emph[drawdown] máximo é $"0,759" / "1,100" - 1 = -"31,0%"$, embora o retorno acumulado seja de apenas $-"1,3%"$. Uma série de perda pequena pode esconder uma queda profunda no caminho.
]

=== 15.2 Estimação da volatilidade

A volatilidade não é constante: períodos calmos e turbulentos se agrupam (#emph[volatility clustering], Mandelbrot, 1963). Três estimadores:

- *Amostral com janela fixa*: desvio-padrão dos últimos $n$ retornos. Simples, mas pesa igualmente observações antigas e novas e reage mal a choques.
- *EWMA (RiskMetrics)*: $sigma_t^2 = lambda sigma_(t-1)^2 + (1 - lambda) r_(t-1)^2$, com $lambda approx "0,94"$ para dados diários. Os pesos decaem geometricamente.
- *GARCH(1,1)* (Engle, 1982; Bollerslev, 1986): $sigma_t^2 = omega + alpha r_(t-1)^2 + beta sigma_(t-1)^2$. A variância de longo prazo é $omega / (1 - alpha - beta)$, e a #emph[persistência] é $alpha + beta < 1$. Capta a reversão à média da volatilidade.

#exemplo("EWMA e GARCH")[
  Volatilidade diária anterior de 1,0% e retorno de −3,0% no dia. Com $lambda = "0,94"$: $sigma^2 = "0,94" times "0,01"^2 + "0,06" times "0,03"^2 = "0,000148"$, ou seja, $sigma = "1,22%"$: um único choque eleva a estimativa em 22%. Para um GARCH com $omega = "0,000002"$, $alpha = "0,08"$ e $beta = "0,90"$, a variância de longo prazo é $"0,000002" / "0,02" = "0,0001"$, volatilidade diária de 1,0% (15,9% ao ano), e a persistência é 0,98: os choques têm efeito prolongado.
]

#atencao[
  A regra da raiz do tempo, $sigma_h = sigma_1 sqrt(h)$, supõe retornos independentes e de mesma distribuição. Com autocorrelação ou volatilidade que varia no tempo, ela é uma aproximação, e subestima o risco em horizontes longos quando os retornos têm autocorrelação positiva (tendência) e o superestima quando há reversão à média.
]

=== 15.3 Value at Risk

#definicao("Value at Risk")[
  O VaR com confiança $alpha$ e horizonte $h$ é o menor valor $l$ tal que a probabilidade de a perda $L$ exceder $l$ no horizonte não supere $1 - alpha$:
  $ "VaR"_alpha (L) = inf { l : P(L > l) <= 1 - alpha } = F_L^(-1)(alpha). $
  É o #emph[quantil] $alpha$ da distribuição de perdas.
]

#strong[Abordagens.]

+ *Paramétrico (variância-covariância).* Com retornos normais de média $mu$ e desvio $sigma$ e valor da carteira $V$: $"VaR"_alpha = V (z_alpha sigma sqrt(h) - mu h)$, com $z_("95%") = "1,645"$ e $z_("99%") = "2,326"$. Para uma carteira de pesos $bold(w)$ e covariância $Sigma$, $sigma_p = sqrt(bold(w)^T Sigma bold(w))$. Rápido e decomponível, mas depende da normalidade e da linearidade.
+ *Simulação histórica.* Aplica à carteira atual os retornos de $n$ dias passados e toma o quantil empírico. Com 250 observações, o VaR de 95% é a perda situada entre a 12ª e a 13ª pior, e o de 99%, aproximadamente a 3ª pior. Não supõe distribuição, mas depende da janela, trata todo o passado como equiprovável e não gera cenários novos.
+ *Monte Carlo.* Simula milhares de cenários de fatores de risco a partir de um modelo estocástico e reavalia a carteira em cada um (#emph[full revaluation]). Adequado a instrumentos não lineares, ao custo de risco de modelo e de esforço computacional.

#exemplo("VaR de dois ativos e diversificação")[
  Carteira de R\$ 1.000.000, com 70% no ativo 1 (volatilidade anual 20%) e 30% no ativo 2 (30%), correlação de 0,4. A volatilidade da carteira é $sqrt("0,49" times "0,04" + "0,09" times "0,09" + 2 times "0,7" times "0,3" times "0,4" times "0,2" times "0,3") = "19,44%"$ ao ano, ou 1,224% ao dia. O VaR de 99% em 1 dia é $"2,326" times "1,224%" times "1.000.000" = $ R\$ 28.484. Os VaRs isolados de cada posição são R\$ 20.516 e R\$ 13.189, somando R\$ 33.706; o #strong[benefício de diversificação] é de R\$ 5.221 (15,5%).
]

#strong[Decomposição do risco.] Como $sigma_p$ é homogêneo de grau 1 nos pesos, o teorema de Euler dá $"VaR" = sum_i w_i dot partial "VaR" / partial w_i$. O #strong[VaR marginal] da posição $i$ é $z_alpha (Sigma bold(w))_i / sigma_p$, e o #strong[VaR componente] é $w_i$ vezes o marginal. Os VaRs componentes #emph[somam] o VaR total, ao contrário dos VaRs isolados. No exemplo, os componentes são R\$ 18.577 (65,2%) e R\$ 9.907 (34,8%): o ativo 1, com 70% do capital, responde por 65% do risco, e o ativo 2, com 30% do capital, por 35%. Os VaR marginais dizem onde reduzir risco com menor custo de retorno: a posição de maior marginal por unidade de retorno esperado.

#strong[Não linearidade.] Para um portfólio com opções, o VaR paramétrico baseado em delta ($Delta$) ignora o gama. Uma posição #emph[long straddle] com delta zero teria VaR delta-normal nulo, mas tem perda possível se o ativo ficar parado e ganho caso se mova muito; a posição vendida tem delta zero e perda potencialmente grande. A correção de segunda ordem usa $d V approx Delta d S + 1/2 Gamma (d S)^2$, ou a reavaliação completa por Monte Carlo.

#mercado[
  A regulação de risco de mercado para bancos (Basileia) migrou do VaR de 99% em 10 dias para o #emph[Expected Shortfall] de 97,5% sob a revisão fundamental da carteira de negociação, com horizontes de liquidez distintos por classe de risco. Em fundos de investimento, VaR e testes de estresse são medidas de controle de risco previstas em política e acompanhadas pelo administrador e pelo gestor; consulte a regulação e o regulamento do fundo.
]

=== 15.4 Coerência e Expected Shortfall

Artzner, Delbaen, Eber e Heath (1999) propõem quatro axiomas para uma medida de risco $rho$ ser #strong[coerente]:

+ *Monotonicidade*: se $X <= Y$, então $rho(X) >= rho(Y)$ (mais perda, mais risco).
+ *Invariância a translação*: $rho(X + c) = rho(X) - c$ (adicionar caixa $c$ reduz o risco em $c$).
+ *Homogeneidade positiva*: $rho(lambda X) = lambda rho(X)$ para $lambda > 0$.
+ *Subaditividade*: $rho(X + Y) <= rho(X) + rho(Y)$ (diversificar não aumenta o risco).

O VaR satisfaz os três primeiros, mas #strong[não] a subaditividade em geral.

#exemplo("VaR que viola a subaditividade")[
  Dois títulos independentes, cada um com perda de 100 com probabilidade de 4% e perda nula caso contrário. Para cada um, $P("perda" = 0) = "96%" >= "95%"$, logo $"VaR"_("95%") = 0$. Na carteira dos dois, a probabilidade de nenhuma perda é $"0,96"^2 = "92,16%" < "95%"$, e então $"VaR"_("95%")(X + Y) = 100 > 0 + 0$. O VaR sugere que diversificar #emph[aumentou] o risco, um resultado paradoxal que aponta o problema de ignorar a cauda além do quantil.
]

O #strong[Expected Shortfall] (ES, ou CVaR) é a perda média nos piores $(1 - alpha)$ casos:
$ "ES"_alpha = 1 / (1 - alpha) integral_alpha^1 "VaR"_u d u = bb(E)[L | L >= "VaR"_alpha]. $
A segunda igualdade vale para distribuições contínuas. Quando há probabilidade concentrada no quantil, como no exemplo dos dois títulos, o ES se calcula pela primeira expressão, a média dos VaRs da cauda. O ES é coerente. Para perdas normais com média $0$ e desvio $sigma$, $"ES"_alpha = sigma phi(z_alpha) / (1 - alpha)$: 2,063$sigma$ a 95% e 2,665$sigma$ a 99%.

#strong[Caudas gordas.] Retornos financeiros têm curtose maior que a da normal. Para uma $t$ de Student com 4 graus de liberdade, normalizada à variância 1:

#table(
  columns: (auto, auto, auto, auto, auto),
  table.header([Nível], [VaR normal], [VaR $t_4$], [ES normal], [ES $t_4$]),
  [95%], [1,645], [1,507], [2,063], [2,265],
  [97,5%], [1,960], [1,963], [2,338], [2,824],
  [99%], [2,326], [2,649], [2,665], [3,692],
)

Duas lições: (i) a normalidade pode #emph[superestimar] o VaR a 95% e #emph[subestimar] a 99%, pois a $t$ concentra mais massa no centro e nas caudas; (ii) o ES é muito mais sensível à cauda (no nível 99%, é 38% maior que o ES normal, enquanto o VaR é 14% maior), o que o torna mais informativo para risco extremo, ao custo de estimação mais difícil.

#fig("fig22_var_es", [Esquerda: VaR e Expected Shortfall de 95% para perdas normais. Direita: cauda da normal e da t com 4 graus de liberdade (mesma variância), em escala logarítmica.])

=== 15.5 Backtesting

Um modelo de VaR de 99% deve gerar, em $N$ dias, número de exceções $X tilde.op "Binomial"(N, "1%")$ se bem calibrado. Para $N = 250$, espera-se 2,5 exceções.

#strong[Teste de Kupiec (cobertura incondicional).] Compara a frequência observada $hat(p) = x / N$ com $p = 1 - alpha$:
$ "LR"_"POF" = -2 ln [(1 - p)^(N - x) p^x] + 2 ln [(1 - x slash N)^(N - x) (x slash N)^x] tilde.op chi^2_1. $
Para $N = 250$ e $p = "1%"$: $x = 2$ dá $"LR" = "0,11"$ (p-valor de 0,74); $x = 5$, 1,96 (0,16); $x = 6$, 3,56 (0,059); $x = 10$, 12,96 (0,0003). Dez exceções rejeitam o modelo com folga, e seis já o colocam na fronteira de rejeição a 5%.

#strong[Zonas de Basileia.] O comitê classifica o modelo, com 250 observações de VaR de 99%, em zona #emph[verde] (0 a 4 exceções), #emph[amarela] (5 a 9) e #emph[vermelha] (10 ou mais). Sob a hipótese de calibração correta, $P(X >= 5) = "10,8%"$ (um modelo correto pode cair na amarela) e $P(X >= 10) = "0,025%"$ (a vermelha é praticamente evidência de erro).

#strong[Independência.] O teste de Christoffersen (1998) verifica se as exceções se agrupam: exceções consecutivas indicam que o modelo é lento para reagir a mudanças de volatilidade, mesmo com a frequência correta. Um modelo pode ter a frequência certa e ainda assim falhar em momentos de crise.

=== 15.6 Testes de estresse, liquidez e o que o VaR não vê

O VaR resume o que acontece em condições #emph[normais]. Complementam-no:

- *Análise de sensibilidade*: efeito de um choque unitário em um fator (DV01, delta, vega, convexidade). Útil para limites e #emph[hedge], mas não capta correlações em crise.
- *Cenários históricos*: reaplicar variações de crises passadas (por exemplo, a crise de 2008, a de 2015 no Brasil, o choque da pandemia em março de 2020).
- *Cenários hipotéticos*: combinações plausíveis de choques, mesmo sem precedente exato (por exemplo, alta de 20% do dólar com alta de 300 pontos-base nos juros).
- *Teste de estresse reverso*: parte de um resultado inaceitável e identifica os cenários que o causam. Evita a "ilusão do conhecido".

#strong[Risco de liquidez.] Uma perda de mercado só se realiza se a posição for vendida. Em crises, o #emph[spread] aumenta e a profundidade cai. O #strong[VaR ajustado à liquidez] soma ao VaR o custo de sair: $"LVaR" = "VaR" + 1/2 sum_i |P_i| s_i$, em que $s_i$ é o #emph[spread] relativo. Para uma posição de R\$ 1.000.000 com spread de 0,4%, o custo de saída é R\$ 2.000. O #emph[prazo de liquidação] é igual a $"posição" / ("participação" times "volume médio diário")$: uma posição de 5 milhões de ações, com volume médio de 2 milhões e participação máxima de 20% do volume, leva 12,5 dias para ser liquidada, durante os quais o preço pode se mover contra o gestor. O #strong[risco de financiamento] em fundos aparece no descasamento entre o prazo de resgate prometido e a liquidez dos ativos, e em chamadas de margem que forçam vendas em baixa.

#atencao[
  Um VaR baixo não significa risco baixo. Em crises, as correlações convergem para 1, a liquidez some e as caudas são mais pesadas do que a distribuição ajustada em tempos calmos. Use o VaR como limite de gestão diária, e o estresse como medida do que o VaR não enxerga.
]

=== 15.7 Governança de risco

Um sistema de risco eficaz exige mais que um cálculo:

- *Função de risco independente* da área que assume posições, com acesso à diretoria, para evitar que o gestor "meça o próprio risco".
- *Limites*: de VaR, de perda máxima (#emph[stop loss]), de concentração por emissor e setor, de alavancagem, de liquidez e de exposição a fatores. Limites devem ser escalonados (alerta e corte).
- *Orçamento de risco*: alocar um total de risco entre estratégias e gestores segundo a contribuição marginal ao risco e ao retorno esperado.
- *Risco de modelo*: validação independente, #emph[backtesting] regular e documentação das hipóteses; modelos são aproximações e se degradam.
- *Cultura*: mecanismos de incentivo que não premiem a assunção de risco de cauda sem compensação.

No Brasil, a estrutura de gerenciamento de riscos e de capital de instituições financeiras é regulamentada pelo Conselho Monetário Nacional (por exemplo, a Resolução CMN 4.557), e as câmaras de compensação calculam margens de garantia por modelos baseados em risco. Para fundos, a política de risco e os limites constam do regulamento e das normas da CVM e da Anbima; confira a versão vigente.

#resumo[
  O risco tem várias faces (mercado, crédito, liquidez, operacional, modelo). A volatilidade é variável no tempo, e EWMA e GARCH a estimam. O VaR é um quantil de perdas, calculado por métodos paramétrico, histórico e Monte Carlo; o VaR componente decompõe o risco da carteira, e a regra da raiz do tempo é uma aproximação. O VaR não é coerente (viola a subaditividade) e ignora a cauda, o que motiva o Expected Shortfall. O backtesting (Kupiec, zonas de Basileia, Christoffersen) valida o modelo; os testes de estresse e o risco de liquidez cobrem o que ele não vê. A governança dá efetividade à medição.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Ler o VaR como a pior perda possível: ele é o limiar excedido com uma probabilidade pequena, e nada diz sobre o tamanho das perdas além dele.
  - Supor normalidade dos retornos em carteiras com opções ou crédito, onde as caudas são pesadas.
  - Somar VaRs de carteiras: a soma ignora diversificação, e o VaR não é subaditivo em geral.
]

#exercicios[
  + Para uma carteira de R\$ 5.000.000 e volatilidade diária de 0,9%, calcule o VaR paramétrico de 99% em um dia e em dez dias.
  + Com $lambda = "0,94"$, volatilidade diária anterior de 1,5% e retorno de +2,0%, calcule a volatilidade EWMA do dia seguinte.
  + Mostre, com o exemplo de dois títulos independentes (perda de 100 com probabilidade de 4%), que o VaR de 95% não é subaditivo. O que acontece com o ES?
  + Retornos anuais de +20%, −30%, +25%, −10%. Calcule o retorno acumulado e o #emph[drawdown] máximo.
  + Carteira de R\$ 2.000.000 com 50% no ativo A (volatilidade anual de 24%), 50% no ativo B (36%) e correlação de 0,5. Calcule a volatilidade da carteira, o VaR de 95% em 1 dia, e o benefício de diversificação.
  + Em 250 dias, um modelo de VaR de 99% tem 7 exceções. Em qual zona de Basileia ele se encontra? Qual a probabilidade de 7 ou mais exceções se o modelo estiver correto (calcule qualitativamente)?
  + Por que a perda condicional (ES) é mais informativa que o VaR em distribuições de cauda gorda?
  + Uma posição de 8 milhões de ações, com volume médio diário de 4 milhões e participação máxima de 25%, leva quantos dias para ser liquidada? Qual o custo de saída se o #emph[spread] for de 0,6% e a posição valer R\$ 40 milhões?
  + Explique por que os VaRs componentes somam ao VaR total e os VaRs isolados não.
  + Dê dois exemplos de cenário hipotético para um fundo de renda fixa brasileiro com NTN-B e prefixados.
]

== Capítulo 16 --- Avaliação de desempenho
#objetivos[
  - Calcular retornos ponderados pelo tempo e pelo dinheiro e medidas ajustadas ao risco.
  - Aplicar a atribuição de Brinson e reconhecer vieses na avaliação de gestores.
  - Avaliar benchmarks e custos.
]


=== 16.1 Medindo o retorno

#strong[Retorno simples e acumulado.] Para uma série de retornos $R_1, dots, R_n$, o retorno acumulado é $product_t (1 + R_t) - 1$, e a taxa equivalente por período é a #strong[média geométrica] $[product_t (1 + R_t)]^(1/n) - 1$. A média aritmética $overline(R)$ sempre excede a geométrica quando há variação, e para retornos aproximadamente lognormais
$ R_"geom" approx overline(R) - 1/2 sigma^2. $
O termo $1/2 sigma^2$ é o #emph[arrasto de volatilidade]. Um ativo que sobe 50% e depois cai 50% tem média aritmética de 0%, mas retorno acumulado de $"1,5" times "0,5" - 1 = -"25%"$, ou $-"13,4%"$ ao período em média geométrica. Com $overline(R) = "10%"$ e $sigma = "20%"$, a taxa geométrica é cerca de 8%. Por isso, projeções de patrimônio de longo prazo devem usar retornos #emph[geométricos], e não aritméticos.

#strong[Retorno ponderado pelo tempo e pelo dinheiro.] O #strong[retorno ponderado pelo tempo] (TWR) encadeia os retornos de subperíodos delimitados pelos fluxos externos (aportes e resgates), neutralizando o efeito do tamanho e do momento dos fluxos: $"TWR" = product_k (1 + R_k) - 1$. Mede a habilidade do gestor, que não controla os fluxos do cliente. O #strong[retorno ponderado pelo dinheiro] (MWR) é a taxa interna de retorno do fluxo de caixa do investidor (aportes e resgates, mais o valor final): mede a experiência do investidor, incorporando seu #emph[timing].

Quando não há valorização na data de cada fluxo, usa-se uma aproximação, o #strong[método de Dietz modificado]: o retorno do período é o lucro dividido pelo capital médio ponderado no tempo,
$ R_"MD" = (V_1 - V_0 - F) / (V_0 + sum_i F_i w_i), quad w_i = (T - t_i) / T, $
em que $F_i$ é o fluxo externo na data $t_i$ e $F = sum F_i$.

#exemplo("Dietz modificado")[
  Patrimônio inicial 100, patrimônio final 130, aporte de 20 no meio do período ($w = "0,5"$). Lucro: $130 - 100 - 20 = 10$. Capital médio: $100 + "0,5" times 20 = 110$. $R_"MD" = 10 / 110 = "9,09%"$. A aproximação ignora o fato de o lucro ter ocorrido antes ou depois do aporte; o TWR exato exige a avaliação do portfólio na data do fluxo.
]

#exemplo("TWR versus MWR")[
  Patrimônio inicial 100; no primeiro período, +10%, e o patrimônio vai a 110; o cliente aporta 100 (210); no segundo período, $-"5%"$, e o patrimônio final é 199,50. O TWR é $"1,10" times "0,95" - 1 = "4,5%"$. A TIR do fluxo $(-100, -100, +"199,5")$ é de $-"0,17%"$ por período. O gestor entregou +4,5%, mas o cliente aportou antes da queda. A diferença é o efeito do #emph[timing] dos fluxos.
]

Para comparação entre gestores, o padrão da indústria é o TWR; os padrões #emph[GIPS] (CFA Institute) exigem TWR e regras de composição, para evitar a escolha seletiva de contas. É preciso distinguir retorno #strong[bruto] (antes de custos) e #strong[líquido] de taxas de administração, performance e custos de negociação.

=== 16.2 Medidas ajustadas ao risco

Comparar apenas retornos é insuficiente: um gestor pode ter retorno maior simplesmente por assumir mais risco. As medidas abaixo normalizam o retorno por risco, de modo diferente.

#table(
  columns: (1fr, 1.6fr, 2fr),
  table.header([Medida], [Fórmula], [Quando usar]),
  [Sharpe (1966)], [$(R_p - r_f) / sigma_p$], [Carteira que será a #emph[única] exposição do investidor; risco total.],
  [Treynor (1965)], [$(R_p - r_f) / beta_p$], [Fundo que é parte de uma carteira diversificada; risco sistemático.],
  [Alfa de Jensen (1968)], [$R_p - [r_f + beta_p (R_M - r_f)]$], [Retorno em excesso do previsto pelo CAPM.],
  [$M^2$ de Modigliani], [$r_f + S_p sigma_M$], [Sharpe em unidades de retorno: retorno que a carteira teria se alavancada ou desalavancada à volatilidade do mercado.],
  [Sortino], [$(R_p - R_"mín") / sigma_"baixa"$], [Quando só o risco de queda importa; usa o desvio de baixa.],
  [Índice de informação], [$alpha / omega = (R_p - R_B) / "TE"$], [Gestão ativa contra #emph[benchmark]\; $"TE"$ é o #emph[tracking error] (desvio do retorno ativo).],
  [Calmar], [$R_p / abs("MDD")$], [Quando o #emph[drawdown] é a medida de risco relevante (por exemplo, estratégias alternativas).],
)

#exemplo("dois fundos")[
  $r_f = "6%"$, mercado com retorno de 12% e volatilidade de 15%. Fundo A: retorno 10,8%, volatilidade 10%, beta 0,6. Fundo B: retorno 15%, volatilidade 20%, beta 1,3.

  #table(
    columns: (auto, auto, auto, auto, auto),
    table.header([], [Sharpe], [Treynor], [Jensen], [$M^2$]),
    [Fundo A], [0,48], [0,080], [1,2%], [13,2%],
    [Fundo B], [0,45], [0,069], [1,2%], [12,75%],
    [Mercado], [0,40], [0,060], [0,0%], [12,0%],
  )

  Os dois fundos têm o mesmo alfa de Jensen (1,2%), mas A é melhor por Sharpe e Treynor: obtém o mesmo alfa com menos risco. O $M^2$ expressa isso em retorno: com a volatilidade do mercado, A teria rendido 13,2%, 1,2 ponto acima do mercado, e B, 12,75%. Note que, pelo retorno bruto, a ordem seria a inversa.

  #strong[Uma verificação útil.] Beta e volatilidade não são livres: como $beta = rho sigma_p slash sigma_M$ e $rho <= 1$, vale sempre $sigma_p >= |beta| sigma_M$. Aqui, $"0,6" times 15% = 9% <= 10%$ e $"1,3" times 15% = "19,5%" <= 20%$. Um relatório que mostre beta de 0,8 e volatilidade de 10% com mercado a 15% contém um erro, ou usa janelas diferentes para cada medida.
]

#strong[Incerteza estatística.] Uma medida de desempenho estimada é uma variável aleatória. O erro-padrão do índice de Sharpe estimado com $T$ períodos é aproximadamente $sqrt((1 + S^2 / 2) / T)$ (Lo, 2002). Para um Sharpe anual de 0,5, o erro-padrão é de 0,47 com 5 anos, 0,34 com 10 e 0,24 com 20 anos de dados. Com 5 anos, a estatística $t$ é cerca de 1,05: não se pode rejeitar que o verdadeiro Sharpe seja zero. A mensagem é geral: distinguir habilidade de sorte exige amostras muito longas, e histórico curto de um fundo informa pouco.

#strong[A lei fundamental da gestão ativa.] Grinold (1989) mostra que, para um gestor que faz $N$ apostas independentes por ano, com coeficiente de informação $"IC"$ (correlação entre previsão e retorno realizado), o índice de informação esperado é aproximadamente
$ "IR" approx "IC" times sqrt(N). $
Com $"IC" = "0,05"$ e 100 apostas independentes, $"IR" = "0,5"$; com $"IC" = "0,10"$ e 25 apostas, também 0,5. Habilidade (IC) pode ser trocada por amplitude (N). Isso explica por que gestores sistemáticos, que operam muitos ativos com pequena vantagem em cada um, podem rivalizar com gestores concentrados de alta convicção: um IC de 0,05 é modesto, mas aplicado a muitas apostas independentes rende um IR relevante. A contrapartida: as apostas devem ser de fato independentes, e o IC se degrada com a capacidade e a concorrência.

#fig("fig23_sharpe", [Retorno e risco de dois fundos e do mercado (taxa livre de risco de 6%): a inclinação da reta até cada ponto é o índice de Sharpe.])

=== 16.3 Modelos de fatores e evidência sobre gestores ativos

O alfa de Jensen mede o retorno em excesso do CAPM, mas gestores podem apenas ter exposição a fatores conhecidos (tamanho, valor, momento) e cobrar taxa por algo que se obtém barato em produtos passivos. Estima-se, então, o alfa em uma regressão com os fatores relevantes (Capítulo 10):
$ R_(p t) - r_(f t) = alpha + b (R_(M t) - r_(f t)) + s "SMB"_t + h "HML"_t + m "MOM"_t + epsilon_t. $
O alfa é #emph[estatisticamente] significativo se $|t| = |hat(alpha) / "ep"(hat(alpha))| > 2$, aproximadamente. Um alfa mensal de 0,3% com erro-padrão de 0,2% tem $t = "1,5"$: sem evidência convincente de habilidade.

#strong[Análise de estilo.] Sharpe (1992) propõe regredir o retorno do fundo sobre retornos de classes de ativos, com coeficientes não negativos que somam 1. Os coeficientes dão a #emph[alocação efetiva] do fundo a cada classe, útil para verificar se um fundo se comporta como declara (por exemplo, um multimercado que na prática é uma carteira de ações).

#strong[Evidência.] Jensen (1968), Carhart (1997) e Fama e French (2010), entre outros, encontram que, líquido de custos, o gestor ativo médio de ações não gera alfa positivo; a distribuição de alfas é centrada em torno de zero ou levemente negativa, com uma minoria de gestores de bom desempenho. A persistência é fraca: o melhor quartil de hoje não é, de modo confiável, o melhor de amanhã (exceto, um pouco, a persistência dos piores). Barras, Scaillet e Wermers (2010) estimam a fração de gestores com habilidade real e concluem que ela é pequena. Fatores que atrapalham a avaliação:

- *Viés de sobrevivência*: fundos que fecham saem da base; a média dos que restam é maior que a de todos que existiram.
- *Viés de seleção e preenchimento retroativo* (#emph[backfill]): gestores divulgam históricos favoráveis.
- *Teste múltiplo*: com 1.000 gestores sem habilidade alguma, espera-se que cerca de 25 apresentem $t > "1,96"$ por acaso (o limite unilateral de 2,5%). Escolher o "melhor" fundo entre muitos seleciona, em parte, sorte.
- *Retornos não lineares*: estratégias que vendem opções fora do dinheiro têm Sharpe alto e alfa positivo, até a perda rara.

=== 16.4 Atribuição de desempenho

A atribuição de #strong[Brinson-Hood-Beebower] e a variante #strong[Brinson-Fachler] decompõem o retorno ativo $R_P - R_B$ em efeitos de alocação, seleção e interação:
$ R_P - R_B = underbrace(sum_i (w_i^P - w_i^B)(R_i^B - R_B), "alocação") + underbrace(sum_i w_i^B (R_i^P - R_i^B), "seleção") + underbrace(sum_i (w_i^P - w_i^B)(R_i^P - R_i^B), "interação"). $
O termo de alocação, na forma de Brinson-Fachler, usa $(R_i^B - R_B)$: sobrepesar uma classe só ajuda se ela supera o #emph[benchmark] como um todo. (A forma original de Brinson-Hood-Beebower usa $R_i^B$ sem subtrair $R_B$; o total é igual, mas a decomposição por classe difere.)

#exemplo("atribuição com três classes")[
  #table(
    columns: (auto, auto, auto, auto, auto),
    table.header([Classe], [Peso carteira], [Peso #emph[benchmark]], [Retorno carteira], [Retorno #emph[benchmark]]),
    [Renda variável], [50%], [40%], [14,0%], [12,0%],
    [Renda fixa pós], [30%], [40%], [10,5%], [10,0%],
    [Renda fixa pré], [20%], [20%], [9,0%], [9,5%],
  )

  $R_B = "10,70%"$ e $R_P = "11,95%"$: excesso de 1,25 ponto percentual. Alocação: $"0,10" times ("12,0" - "10,7") + (-"0,10")("10,0" - "10,7") + 0 = "0,20"$. Seleção: $"0,4" times "2,0" + "0,4" times "0,5" + "0,2" times (-"0,5") = "0,90"$. Interação: $"0,10" times "2,0" + (-"0,10")("0,5") + 0 = "0,15"$. Soma: $"0,20" + "0,90" + "0,15" = "1,25"$. A maior parte do ganho vem de selecionar melhores ativos em renda variável, e não de pesar mais essa classe. Na renda fixa pré, a seleção foi negativa.
]

#strong[Limitações.] (a) A atribuição de um período não se soma, de modo simples, ao longo de vários períodos, pois os retornos compõem-se geometricamente; usam-se #emph[ajustes de ligação] (Carino, Menchero) para que os efeitos somem ao retorno ativo acumulado. (b) A decomposição depende da classificação em classes e do #emph[benchmark]. (c) Em renda fixa, a atribuição decompõe o retorno em #emph[carry] (renda), efeito de curva (movimentos de nível, inclinação e curvatura) e efeito de spread de crédito (Capítulos 5 a 7). (d) A atribuição por fatores (exposição a fatores contra retorno específico) é complementar à setorial.

#fig("fig24_brinson", [Atribuição de desempenho do exemplo de três classes: alocação, seleção e interação somam o retorno ativo de 1,25 ponto percentual.])

=== 16.5 Benchmarks, custos e armadilhas

Um bom #emph[benchmark] é (i) especificado antecipadamente, (ii) apropriado ao mandato, (iii) mensurável, (iv) inequívoco quanto à composição, (v) refletivo das visões atuais do gestor, (vi) aceito pelo gestor e (vii) #strong[investível], isto é, replicável a custo baixo (critérios conhecidos pela sigla #emph[SAMURAI] do CFA Institute). Benchmarks inadequados (um multimercado com o Ibovespa, ou um fundo de crédito privado com o CDI sem considerar liquidez e prazo) distorcem a conclusão. No Brasil, referências usuais incluem o CDI para renda fixa pós-fixada, os índices IMA e IDA da Anbima para títulos públicos e debêntures, o Ibovespa e o IBrX para ações, e o IFIX para fundos imobiliários. Comparações entre fundos de uma mesma categoria (#emph[peer group]) são úteis, mas sofrem de viés de sobrevivência e de composição.

#strong[Custos.] O custo é determinístico, e o excesso de retorno, incerto. Uma taxa de 1% ao ano reduz o patrimônio final, após 20 anos a 8% ao ano, de 4,66 para 3,87 por unidade investida (7% líquidos): uma perda de 17%. Fundos de gestão ativa cobram, em geral, taxa de administração e taxa de performance. Se um fundo rende 15% com CDI de 10%, cobra 20% do que excede o CDI (taxa de performance de 1 ponto percentual) e 1% de administração, o retorno líquido é de 13%. Cobranças de performance devem usar uma #emph[marca d'água] (#emph[high-water mark]), de modo que o gestor só cobre sobre ganhos acima do maior valor anterior da cota.

#atencao[
  Rentabilidade passada não garante rentabilidade futura. Compare fundos pela mesma janela, em retorno líquido, ajustado por risco e por categoria; examine o #emph[drawdown], a consistência e a estrutura de custos, não apenas o retorno do último ano.
]

#resumo[
  Retornos devem ser comparados em base geométrica, e o TWR isola a habilidade do gestor do timing dos fluxos do cliente. Sharpe, Treynor, Jensen, $M^2$, Sortino, índice de informação e Calmar respondem a perguntas distintas. As medidas são estimadas com erro: com poucos anos de dados, não se distingue habilidade de sorte, e a evidência sugere que o gestor ativo médio não supera o #emph[benchmark] líquido de custos. A lei fundamental relaciona IR a habilidade e amplitude. A atribuição de Brinson separa alocação, seleção e interação, e exige cuidado para vários períodos. Benchmarks adequados e custos completam a avaliação.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Comparar Sharpes de gestores sem usar o mesmo período e a mesma frequência, ou com retornos de ativos ilíquidos suavizados.
  - Escolher o benchmark depois do fato ou um benchmark inadequado ao mandato.
  - Ignorar o viés de sobrevivência: fundos que fecharam saem das amostras e inflam as médias.
]

#exercicios[
  + Um ativo sobe 30% e cai 20%. Calcule o retorno acumulado, a média aritmética e a média geométrica por período.
  + Patrimônio inicial de 200, final de 260, com aporte de 40 aos três quartos do período ($w = "0,25"$). Calcule o retorno pelo método de Dietz modificado.
  + $r_f = "7%"$; mercado com 13% de retorno e 18% de volatilidade; fundo com 15%, 17% de volatilidade e beta 0,9. Calcule Sharpe, Treynor, alfa de Jensen e $M^2$.
  + Um fundo tem Sharpe anual estimado de 0,8 em 4 anos de dados. Calcule o erro-padrão aproximado e a estatística $t$. O que se pode concluir?
  + Um gestor tem $"IC" = "0,04"$ e faz 225 apostas independentes por ano. Qual o índice de informação esperado?
  + Em uma regressão de fatores, o alfa mensal é de 0,25% com erro-padrão de 0,15%. Calcule $t$ e interprete.
  + Para as classes (renda variável, renda fixa) com pesos da carteira de 60% e 40%, pesos do #emph[benchmark] de 50% e 50%, retornos da carteira de 15% e 9%, e do #emph[benchmark] de 13% e 10%, calcule a alocação, a seleção e a interação (forma de Brinson-Fachler).
  + Qual é o efeito de uma taxa de 1,5% ao ano em 30 anos, com retorno bruto de 9%? Compare o patrimônio final por unidade investida.
  + Explique por que o viés de sobrevivência eleva a média aparente de retornos de fundos.
  + Quando o índice de Sharpe é preferível ao de Treynor, e quando o inverso?
]

== Capítulo 17 --- Alocação de ativos e gestão patrimonial
#objetivos[
  - Montar uma política de investimento e aplicar a regra de Merton e o capital humano.
  - Usar Black-Litterman, paridade de risco, rebalanceamento e CPPI.
  - Aplicar gestão por metas e entender os componentes da gestão patrimonial.
]


=== 17.1 A decisão de alocação

Brinson, Hood e Beebower (1986) concluíram que a política de alocação explica cerca de 90% da variabilidade ao longo do tempo dos retornos de fundos de pensão americanos. Ibbotson e Kaplan (2000) esclarecem a interpretação: a alocação explica aproximadamente 90% da #emph[variabilidade ao longo do tempo] dos retornos de um fundo, cerca de 40% da #emph[diferença entre fundos] em um dado período (40% em fundos mútuos e 35% em fundos de pensão, na amostra do estudo) e cerca de 100% do #emph[nível] do retorno (o retorno médio de longo prazo vem da exposição aos mercados). Não significa que a seleção e o #emph[timing] não importam; significa que, para a maioria dos investidores, a decisão de quanto manter em renda variável, renda fixa, caixa e outros ativos pesa mais do que escolher os títulos.

=== 17.2 Perfil, objetivos e a política de investimento

A #strong[política de investimento] (IPS) traduz o investidor em restrições operacionais. O núcleo é o par #emph[retorno requerido]/#emph[risco tolerado]:

- *Retorno requerido*: o necessário para atingir as metas (aposentadoria, compra de imóvel, educação) dado o patrimônio e os aportes.
- *Capacidade de risco* (objetiva): patrimônio, horizonte, estabilidade da renda, passivos e liquidez.
- *Disposição ao risco* (subjetiva): tolerância psicológica a perdas. Questionários de perfil medem-na com erro, e a resposta muda após perdas ou ganhos recentes.
- *Restrições*: liquidez, horizonte, tributação, legais e preferências (exclusões, critérios socioambientais).

A alocação deve respeitar o #emph[menor] entre capacidade e disposição: um cliente com alta capacidade e baixa disposição venderá em baixa; um com alta disposição e baixa capacidade pode perder o que não pode.

#strong[Capital humano.] O patrimônio total de um indivíduo inclui, além do financeiro, o #strong[capital humano]: o valor presente da renda futura do trabalho (Merton, 1971; Bodie, Merton e Samuelson, 1992). Para um jovem, é a maior parte do patrimônio. Se a renda é estável (servidor público), o capital humano comporta-se como um título; se é correlacionada com a economia e a bolsa (comissões, ações da própria empresa), como uma ação.

Na solução de Merton para um investidor com aversão relativa ao risco constante $gamma$, a fração do #emph[patrimônio total] aplicada em ativos de risco é
$ y^* = (mu - r_f) / (gamma sigma^2). $
Com prêmio de risco de 5%, volatilidade de 18% e $gamma = 3$, $y^* = "51,4%"$; com $gamma = 6$, 25,7%. Se o patrimônio total é 1.000, dos quais 400 financeiros e 600 de capital humano, #emph[estável e semelhante a renda fixa], e $gamma = 6$, o risco desejado é $"0,257" times 1.000 = 257$. Como esse valor deve estar no patrimônio financeiro (400), a participação em ativos de risco é de $257 / 400 = "64,3%"$: bem maior que os 25,7% que se obtêm ao ignorar o capital humano. O capital humano estável permite mais risco no patrimônio financeiro; se fosse muito correlacionado com a bolsa, já conteria parte do risco desejado, e a participação em ações no patrimônio financeiro deveria ser menor.

=== 17.3 Alocação estratégica

A alocação estratégica (SAA) define os pesos-alvo de longo prazo por classe, a partir das premissas de mercado. As etapas: (i) definir as classes (renda fixa pós, pré, inflação, renda variável local, exterior, imobiliário, alternativos), (ii) estimar retornos esperados, volatilidades e correlações, (iii) otimizar sujeito a restrições, (iv) testar a robustez, (v) documentar.

#strong[Premissas.] Retornos esperados de longo prazo são construídos por blocos: taxa livre de risco mais prêmios (prazo, crédito, ações, liquidez) mais ajustes de avaliação. Covariâncias são estimadas de séries históricas, com encolhimento e atenção a regimes. Como o resultado da otimização é muito sensível aos retornos esperados (Capítulo 9), usa-se: restrições de peso, premissas de equilíbrio, #emph[resampling] e o modelo de Black-Litterman.

#strong[Black-Litterman.] A ideia é partir dos retornos de equilíbrio implícitos nos pesos de mercado e deslocá-los apenas na medida das visões do gestor. Se $w_"mkt"$ são os pesos de mercado, $Sigma$ a covariância e $delta$ a aversão ao risco do mercado, o retorno de equilíbrio (em excesso) é
$ bold(Pi) = delta Sigma bold(w)_"mkt" . $
Com visões $bold(P) bold(mu) = bold(q) + bold(epsilon)$ de incerteza $Omega$, o retorno combinado é
$ bold(mu)_"BL" = [(tau Sigma)^(-1) + bold(P)^T Omega^(-1) bold(P)]^(-1) [(tau Sigma)^(-1) bold(Pi) + bold(P)^T Omega^(-1) bold(q)], $
em que $tau$ mede a incerteza sobre o equilíbrio. Sem visões, $bold(mu)_"BL" = bold(Pi)$, e a otimização devolve os pesos de mercado; com visões, os pesos se deslocam em direção às visões, proporcionalmente à confiança.

#exemplo("retornos de equilíbrio por otimização reversa")[
  Dois ativos: ações (volatilidade 20%) e títulos (5%), correlação 0,2, pesos de mercado de 60% e 40%, $delta = 3$. A covariância é $Sigma = mat("0,04", "0,002"; "0,002", "0,0025")$. $Sigma bold(w) = ("0,0248"; "0,0022")$ e $bold(Pi) = 3 times ("0,0248"; "0,0022") = ("7,44%"; "0,66%")$. O mercado, em equilíbrio, "exige" 7,44% de prêmio nas ações e 0,66% nos títulos; resolvendo $bold(w) = (1 / delta) Sigma^(-1) bold(Pi)$, recuperam-se os pesos de 60% e 40%.
]

#strong[Alternativas à otimização.] Paridade de risco: aloca de modo que cada ativo contribua igualmente ao risco; com ativos não correlacionados, os pesos são inversamente proporcionais às volatilidades. Para volatilidades de 15% (ações) e 5% (títulos), os pesos são de 25% e 75%, com volatilidade da carteira de 5,3%, e cada classe contribui com 50% do risco; para atingir um retorno-alvo maior, a estratégia usa alavancagem em títulos. Outras opções: variância mínima, igual ponderação e o simples 60/40. A escolha depende da confiança nas premissas: quanto menos se confia nos retornos esperados, mais as regras que não os usam (variância mínima, paridade de risco, $1/n$) se justificam.

=== 17.4 Rebalanceamento

Com os retornos diferentes entre classes, os pesos se afastam do alvo (#emph[deriva]). Rebalancear é restaurar o alvo. Regras comuns: #strong[calendário] (trimestral, anual), #strong[bandas] (rebalancear quando uma classe desvia mais que $plus.minus 5$ pontos percentuais do alvo) ou combinação. As bandas respondem ao mercado e reduzem o número de operações.

#strong[Por que rebalancear.] (i) #emph[Controle de risco]: sem rebalanceamento, a carteira vai ficando mais concentrada na classe de maior retorno e mais arriscada. (ii) #emph[Bônus de rebalanceamento]: se os ativos têm baixa correlação e volatilidade alta, vender os vencedores e comprar os perdedores aumenta o retorno geométrico. Para duas classes não correlacionadas, cada uma com retorno aritmético de 10% e volatilidade de 20%, o retorno geométrico individual é aproximadamente $"10%" - 1/2 times "4%" = "8%"$. A carteira 50/50 rebalanceada tem variância de $"0,25" times "0,04" + "0,25" times "0,04" = "0,02"$, e geométrico $approx "10%" - 1/2 times "2%" = "9%"$: um bônus de um ponto percentual por ano sobre os ativos isolados, decorrente da redução do arrasto de volatilidade. A comparação exige cuidado: contra uma carteira que começa em 50/50 e nunca é rebalanceada, que também se diversifica no início, a vantagem é menor e pode ser negativa se um dos ativos superar o outro de forma persistente.

#strong[Custos.] O rebalanceamento tem custos de transação e tributários, e rende pouco quando as classes são fortemente correlacionadas ou têm tendências persistentes (#emph[momentum]). O rebalanceamento é uma estratégia de #emph[reversão à média] (vende o que subiu): em mercados com tendência, tende a perder para a carteira sem rebalanceamento; em mercados com reversão, ganha. Na prática, a tolerância à deriva deve considerar o custo e o benefício, e o rebalanceamento pode ser feito com novos aportes e resgates.

=== 17.5 Alocação tática, seguro de carteira e estratégias dinâmicas

A #strong[alocação tática] (TAA) desvia dos pesos estratégicos para explorar avaliações de curto prazo. A evidência de habilidade consistente em #emph[market timing] é fraca (Henriksson e Merton, 1981, e Treynor e Mazuy, 1966, propõem testes baseados em regressões com termo quadrático ou de opção). O limite de TAA deve ser pequeno (por exemplo, $plus.minus 5$ pontos), de modo que erros não destruam a política estratégica.

#strong[Seguro de carteira por proporção constante (CPPI).] Fixa-se um #emph[piso] (valor mínimo aceitável) $F$, mede-se a #emph[folga] $C = V - F$ e investe-se em ativos de risco a quantia $E = m times C$, com multiplicador $m$. O restante vai para o ativo sem risco.

#exemplo("CPPI")[
  $V = 100$, $F = 80$ e $m = 4$: folga de 20; exposição ao risco de $4 times 20 = 80$ e 20 em renda fixa. Se o ativo de risco cai 10%, a exposição passa para 72, e $V = 92$ e a folga cai para 12. A nova exposição-alvo é $4 times 12 = 48$: vende-se 24 do ativo de risco. A estratégia vende na queda e compra na alta (dinâmica #emph[convexa], oposta à do rebalanceamento) e protege o piso desde que se consiga negociar. Se houver um salto de preço de mais de $1 / m = "25%"$ antes de ajustar, o piso é violado (#emph[gap risk]).
]

#strong[Critério de Kelly.] Uma regra de dimensionamento de posições pergunta que fração do capital apostar em uma oportunidade favorável para maximizar a taxa de crescimento de longo prazo do patrimônio. Em uma aposta binária que paga $b$ por unidade apostada com probabilidade $p$ e perde a unidade com probabilidade $q = 1 - p$, a fração $f$ do capital que maximiza $g(f) = p ln(1 + b f) + q ln(1 - f)$ é
$ f^* = (b p - q) / b = p - q / b. $
Maximizar $g$ equivale a maximizar a utilidade esperada logarítmica ($gamma = 1$, Capítulo 8), e o resultado é a carteira que maximiza a taxa de crescimento geométrico esperada (Kelly, 1956). No caso contínuo, com ativo de risco de retorno esperado $mu$ e volatilidade $sigma$ e ativo livre de risco $r_f$, a fração ótima é $f^* = (mu - r_f) / sigma^2$, que é a solução de Merton com $gamma = 1$ e a carteira tangente do Capítulo 9 em escala. O crescimento esperado é $g(f) = r_f + f (mu - r_f) - f^2 sigma^2 slash 2$.

#exemplo("Kelly em uma aposta e em um ativo")[
  Em uma aposta com $p = "55%"$ e $b = 1$, $f^* = "0,55" - "0,45" = "10%"$, com crescimento de $"0,50%"$ por aposta. Apostar a metade ($f = "5%"$) rende $"0,375%"$, isto é, 75% do máximo, com risco muito menor; apostar o dobro ($f = "20%"$) rende $-"0,014%"$, isto é, crescimento nulo com risco muito maior. Para um ativo com $mu - r_f = "6%"$ e $sigma = "18%"$, $f^* = "0,06" / "0,0324" approx "1,85"$: o critério pede alavancagem de 1,85 vez o capital, e a metade de Kelly, $"0,93"$, é uma exposição moderada.
]

A curva $g(f)$ é assimétrica: o custo de apostar acima de $f^*$ é maior que o de apostar abaixo, e acima de $2 f^*$ o crescimento esperado fica abaixo do que se obteria sem apostar ($r_f$, ou zero na aposta binária). Como $mu$ e $sigma$ são estimados com erro (Capítulo 9), o excesso de confiança leva à superapostagem, e por isso se usa na prática uma fração de Kelly (em geral, metade). O critério ignora restrições de liquidez, custos e aversão a quedas profundas (o #emph[drawdown] esperado de uma carteira de Kelly é alto), e, para um investidor com aversão relativa $gamma > 1$, a fração ótima é $f^* slash gamma$.

=== 17.6 Gestão baseada em passivos e em metas

Para fundos de pensão e seguradoras, o objetivo é financiar passivos: gestão #strong[ativo-passivo] (ALM) e #strong[LDI] (#emph[liability-driven investing]) tratam o #emph[excedente] (ativo menos passivo) como a variável de risco, e imunizam a sensibilidade a juros e à inflação (Capítulo 5). O índice de cobertura (ativos sobre passivos) mede a saúde do plano.

Para famílias, a abordagem de #strong[gestão por metas] (#emph[goals-based]) organiza o patrimônio em #emph[camadas] ligadas a objetivos: segurança (reserva e despesas essenciais, em ativos de baixo risco), mercado (acumulação em carteira diversificada) e aspiração (apostas de alto risco para metas ambiciosas) (Das, Markowitz, Scheid e Statman, 2010). A pergunta de cada camada é a #emph[probabilidade de atingir a meta] no prazo, mais relevante para o cliente que a volatilidade.

#exemplo("probabilidade de atingir uma meta")[
  Patrimônio inicial de 100 e horizonte de 10 anos, com patrimônio lognormal e retornos esperados em taxa contínua (deriva logarítmica $mu - sigma^2 slash 2$). Carteira agressiva: retorno esperado 9% e volatilidade 15%. Carteira conservadora: 6% e 5%. A probabilidade de atingir 160 (4,8% ao ano) é de 74,8% para a agressiva e 77,1% para a conservadora: a mais arriscada não é a melhor para uma meta modesta. Para a meta de 250 (9,6% ao ano), as probabilidades são 39,3% (agressiva) e 1,9% (conservadora). O risco "ótimo" depende da meta, não apenas do apetite do cliente.
]

#strong[Risco de sequência na aposentadoria.] Na fase de retiradas, a ordem dos retornos importa, mesmo que a média seja a mesma. Com patrimônio inicial de 1.000 e retiradas de 50 por ano durante 5 anos, a sequência de retornos +20%, +10%, 0%, −10%, −20% deixa 751; a mesma sequência invertida (−20% primeiro) deixa 651, uma diferença de 13%, embora o retorno acumulado seja idêntico (−5%). Perdas no início, quando o patrimônio está no auge e os saques se somam, são as mais danosas. Isso justifica reduzir o risco perto da aposentadoria e manter reservas de liquidez para os primeiros anos de saques. Regras de retirada (como a de 4% ao ano, popularizada por Bengen, 1994) são heurísticas dependentes de premissas de mercado e de longevidade, e devem ser revistas.

#fig("fig25_metas", [Probabilidade de atingir uma meta de riqueza em 10 anos, conforme o nível da meta, para uma carteira agressiva e uma conservadora.])

#fig("fig26_sequencia", [Risco de sequência: os mesmos retornos (+20%, +10%, 0%, −10%, −20%), em ordem inversa, geram patrimônios finais diferentes quando há retiradas.])

=== 17.7 Gestão patrimonial (#emph[wealth management])

A gestão patrimonial de famílias é multidimensional: além da alocação, envolve:

- *Planejamento tributário e uso de veículos*: previdência (PGBL e VGBL), fundos exclusivos, #emph[holdings] patrimoniais, escolha entre ativos com e sem come-cotas (Capítulo 20).
- *Planejamento sucessório*: testamento, doações com reserva de usufruto, holding familiar; no Brasil, o imposto sobre transmissão causa mortis e doação (ITCMD) é estadual e varia por unidade da federação.
- *Proteção*: seguros de vida, invalidez e patrimonial; previdência como proteção sucessória.
- *Liquidez e crédito*: reserva de emergência, passivos e alavancagem prudente.
- *Governança familiar*: regras de decisão em patrimônios familiares com várias gerações.

#exemplo("diferimento tributário")[
  Um ativo rende 10% ao ano por 20 anos e ganhos são tributados a 15% quando realizados. Se a posição for vendida e recomprada todo ano (realizando o ganho), o retorno líquido anual é 8,5% e 1 real vira $"1,085"^20 = "5,11"$. Se a posição for mantida por 20 anos e o imposto pago uma vez, no fim, 1 real vira $1 + ("1,10"^20 - 1) times "0,85" = "5,87"$: 14,8% a mais. O diferimento do imposto equivale a um empréstimo do governo, e é uma das fontes mais seguras de retorno adicional.
]

#strong[Custos e conflitos.] A remuneração do assessor pode ser por percentual do patrimônio, por comissão de produtos ou por honorários fixos. Cada modelo gera incentivos: a comissão por produto estimula a venda de produtos mais caros; o percentual do patrimônio estimula captar mais patrimônio e desencoraja o uso do dinheiro para quitar dívidas ou comprar imóvel. O dever de adequação (Capítulo 19) e a transparência de custos são salvaguardas.

#strong[Finanças comportamentais na prática.] Parte do valor da gestão patrimonial está em evitar erros comportamentais: vender na baixa, perseguir retornos passados, concentrar demais, negligenciar a diversificação e o planejamento. Uma política de investimento escrita, com regras de rebalanceamento, funciona como acordo prévio (#emph[pre-commitment]) contra impulsos.

#mercado[
  Investidores institucionais, como fundos de pensão e regimes próprios de previdência, estão sujeitos a limites por classe de ativos e por emissor definidos em resoluções do Conselho Monetário Nacional e a requisitos de política de investimento e de governança. Confira a norma vigente para cada tipo de investidor.
]

#resumo[
  A alocação é a decisão de maior impacto sobre variabilidade e nível de retorno. Ela deve partir de um perfil que combine capacidade e disposição, considere o capital humano e traduza-se em uma política escrita. A alocação estratégica depende de premissas incertas; Black-Litterman, paridade de risco e variância mínima atenuam a sensibilidade a elas. Rebalancear controla risco e, com ativos pouco correlacionados, aumenta o retorno geométrico; CPPI é a estratégia convexa oposta. A gestão por passivos e por metas reposiciona o risco em termos do que importa ao investidor (financiar o passivo, atingir a meta). Na gestão patrimonial, tributação, sucessão, proteção, custos e comportamento têm peso comparável ao da alocação.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Confundir alocação estratégica, de longo prazo, com alocação tática, de curto prazo.
  - Rebalancear sem considerar custos e tributos, ou nunca rebalancear.
  - Projetar retornos passados como esperados e esquecer o passivo e o horizonte do investidor.
]

#exercicios[
  + Para $mu - r_f = "6%"$, $sigma = "20%"$ e $gamma = 4$, qual a fração ótima em ativos de risco de Merton?
  + Um indivíduo tem 400 em patrimônio financeiro e 600 em capital humano estável. Com $mu - r_f = "5%"$, $sigma = "18%"$ e $gamma = 5$, qual a participação ótima em risco no patrimônio financeiro?
  + Calcule os retornos de equilíbrio implícitos para dois ativos com volatilidade de 25% e 10%, correlação nula, pesos de mercado de 50% e 50% e $delta = "2,5"$.
  + Calcule os pesos de paridade de risco para ativos não correlacionados com volatilidades de 20%, 10% e 5%.
  + Dois ativos independentes, ambos com retorno aritmético de 8% e volatilidade de 25%. Estime o retorno geométrico individual e o da carteira 50/50 rebalanceada, e o bônus de rebalanceamento.
  + No CPPI com $V = 200$, $F = 160$ e $m = 3$, determine a exposição inicial. Após queda de 20% do ativo de risco, determine a nova exposição-alvo e a operação.
  + Por que a probabilidade de atingir uma meta modesta pode ser maior em uma carteira conservadora que em uma agressiva?
  + Um ativo rende 8% ao ano por 15 anos, com imposto de 15% sobre o ganho. Compare o resultado de realizar o ganho todo ano com o de pagar o imposto uma vez no fim.
  + Explique a diferença entre capacidade e disposição de risco e dê um exemplo de cliente em que divergem.
  + Por que o rebalanceamento é uma estratégia de reversão à média e quando ele tende a perder?
  + Calcule a fração de Kelly em uma aposta com $p = "60%"$ e $b = 1$, e em outra com $p = "40%"$ e $b = 2$, e o crescimento esperado por aposta no primeiro caso.
  + Para um ativo com $mu - r_f = "8%"$ e $sigma = "20%"$, calcule a fração de Kelly, o crescimento esperado em excesso de $r_f$ e o da meia Kelly. Que fração do crescimento máximo a meia Kelly preserva?
]
