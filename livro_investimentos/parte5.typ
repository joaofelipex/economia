#import "estilo.typ": *

= Parte V --- Risco, Desempenho e Alocação

== Capítulo 15 --- Medidas de risco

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
  A regra da raiz do tempo, $sigma_h = sigma_1 sqrt(h)$, supõe retornos independentes e de mesma distribuição. Com autocorrelação ou volatilidade que varia no tempo, ela é uma aproximação, e pode subestimar o risco em horizontes longos de ativos com reversão a tendência ou, ao contrário, superestimá-lo em ativos com reversão à média.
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
  Carteira de R\$ 1.000.000, com 70% no ativo 1 (volatilidade anual 20%) e 30% no ativo 2 (30%), correlação de 0,4. A volatilidade da carteira é $sqrt("0,49" times "0,04" + "0,09" times "0,09" + 2 times "0,7" times "0,3" times "0,4" times "0,2" times "0,3") = "19,44%"$ ao ano, ou 1,224% ao dia. O VaR de 99% em 1 dia é $"2,326" times "1,224%" times 1.000.000 = $ R\$ 28.484. Os VaRs isolados de cada posição são R\$ 20.516 e R\$ 13.189, somando R\$ 33.706; o #strong[benefício de diversificação] é de R\$ 5.221 (15,5%).
]

#strong[Decomposição do risco.] Como $sigma_p$ é homogêneo de grau 1 nos pesos, o teorema de Euler dá $"VaR" = sum_i w_i dot partial "VaR" / partial w_i$. O #strong[VaR marginal] da posição $i$ é $z_alpha (Sigma bold(w))_i / sigma_p$, e o #strong[VaR componente] é $w_i$ vezes o marginal. Os VaRs componentes #emph[somam] o VaR total, ao contrário dos VaRs isolados. No exemplo, os componentes são R\$ 18.577 (65,2%) e R\$ 9.907 (34,8%): o ativo 1, com 70% do capital, responde por 65% do risco, e o ativo 2, com 30% do capital, por 35%. Os VaR marginais dizem onde reduzir risco com menor custo de retorno: a posição de maior marginal por unidade de retorno esperado.

#strong[Não linearidade.] Para um portfólio com opções, o VaR paramétrico baseado em delta ($Delta$) ignora o gama. Uma posição #emph[long straddle] com delta zero teria VaR delta-normal nulo, mas tem perda possível se o ativo ficar parado e ganho se se mover muito; a posição vendida tem delta zero e perda potencialmente grande. A correção de segunda ordem usa $d V approx Delta d S + 1/2 Gamma (d S)^2$, ou a reavaliação completa por Monte Carlo.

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
O ES é coerente. Para perdas normais com média $0$ e desvio $sigma$, $"ES"_alpha = sigma phi(z_alpha) / (1 - alpha)$: 2,063$sigma$ a 95% e 2,665$sigma$ a 99%.

#strong[Caudas gordas.] Retornos financeiros têm curtose maior que a da normal. Para uma $t$ de Student com 4 graus de liberdade, normalizada à variância 1:

#table(
  columns: (auto, auto, auto, auto, auto),
  table.header([Nível], [VaR normal], [VaR $t_4$], [ES normal], [ES $t_4$]),
  [95%], [1,645], [1,507], [2,063], [2,265],
  [97,5%], [1,960], [1,963], [2,338], [2,824],
  [99%], [2,326], [2,649], [2,665], [3,692],
)

Duas lições: (i) a normalidade pode #emph[superestimar] o VaR a 95% e #emph[subestimar] a 99%, pois a $t$ concentra mais massa no centro e nas caudas; (ii) o ES é muito mais sensível à cauda (no nível 99%, é 38% maior que o ES normal, enquanto o VaR é 14% maior), o que o torna mais informativo para risco extremo, ao custo de estimação mais difícil.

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
- *Cenários hipotéticos*: choques plausíveis, mas sem precedente (queda do câmbio em 20% e alta de 300 pontos-base nos juros).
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
