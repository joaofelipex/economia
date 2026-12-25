= Estatística e Gestão de Riscos Financeiros

#objetivos(
  [Calcular e interpretar retornos, médias, desvios, correlações, intervalos de confiança e regressões.],
  [Medir risco de mercado com volatilidade, VaR (paramétrico e histórico), Expected Shortfall e testes de estresse.],
  [Classificar os riscos financeiros e organizar a gestão de riscos com limites, mitigação e linhas de defesa.],
  [Reconhecer limites e armadilhas de modelos (caudas pesadas, viés de sobrevivência, overfitting, risco de modelo).],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Normas e episódios citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Os números dos exemplos são ilustrativos e calculados por script.
]

== Contexto e Conceitos

=== O que é e para que existe

Finanças lidam com *incerteza*; a *estatística* é a linguagem para descrevê-la e a *gestão de riscos* é a disciplina que decide quais incertezas assumir, quais mitigar e quais evitar. Sem estatística, não há como medir retorno esperado, volatilidade, correlação ou probabilidade de perdas; sem gestão de riscos, até boas estratégias quebram em um dia ruim. Bancos, gestoras, seguradoras e empresas têm áreas de risco, e a regulação (Basileia, CVM, Susep) exige processos formais.

=== Como surgiu

A estatística financeira moderna nasce com *Bachelier* (1900, passeio aleatório de preços), *Markowitz* (1952, média-variância) e *Sharpe* (1964). O *Value at Risk (VaR)* tornou-se padrão com o *RiskMetrics* do banco J.P. Morgan (1994) e foi incorporado a Basileia (1996). As crises de 1998 (LTCM), 2008 e outras expuseram os limites desses modelos e levaram a *testes de estresse*, *Expected Shortfall* (Basileia III) e à ênfase em governança e cultura de risco.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Retorno simples e logarítmico], [$P_1 / P_0 - 1$ e $ln(P_1 / P_0)$],
  [Média, variância e desvio-padrão], [Centro e dispersão dos retornos],
  [Volatilidade], [Desvio-padrão anualizado dos retornos],
  [Covariância e correlação], [Medidas de movimento conjunto],
  [Distribuição normal], [Curva simétrica em sino; regra 68-95-99,7],
  [Assimetria e curtose], [Falta de simetria; peso das caudas],
  [Intervalo de confiança], [Faixa calculada por um método que, em amostras repetidas, contém o parâmetro verdadeiro na proporção indicada (por exemplo, 95% das vezes)],
  [Teste de hipótese e estatística t], [Avalia se um efeito difere de zero além do acaso],
  [Regressão, beta e R²], [Relação linear; sensibilidade; proporção explicada],
  [VaR], [Perda máxima em um horizonte, com certo nível de confiança],
  [Expected Shortfall (CVaR)], [Perda média nos casos piores que o VaR],
  [Teste de estresse e cenário], [Perda sob choques extremos definidos],
  [Backtesting], [Comparação das previsões do modelo com resultados reais],
  [Risco de mercado, crédito, liquidez, operacional], [Perdas por preços, inadimplência, falta de liquidez e falhas internas],
  [Risco de modelo], [Perdas por premissas ou erros de modelagem],
  [Risco sistêmico], [Contágio entre instituições e mercados],
  [Três linhas de defesa], [Modelo de governança de risco],
)

== Mecânica Detalhada

=== Estatística descritiva e inferência

- *Retornos:* use retornos (e não preços) para análise; os logarítmicos somam ao longo do tempo.
- *Média e desvio:* $overline(r) = (1 / n) sum r_i$ e $s = sqrt(sum (r_i - overline(r))^2 / (n - 1))$.
- *Anualização:* $sigma_("anual") = sigma_("diária") times sqrt(252)$ (e $mu_("anual") approx 252 mu_("diário")$ em retornos logarítmicos).
- *Distribuição normal:* 68% dos valores dentro de $plus.minus 1 sigma$, 95% em $plus.minus 1,96 sigma$, 99,7% em $plus.minus 3 sigma$; retornos reais têm *caudas pesadas* (curtose maior que 3).
- *Intervalo de confiança da média:* $overline(r) plus.minus 1,96 times s / sqrt(n)$ para 95%.
- *Teste t:* $t = overline(r) / (s / sqrt(n))$; $|t| > 2$ aproximadamente indica significância a 5%.
- *Regressão:* $R_a = alpha + beta R_m + epsilon$; $beta = "Cov"(R_a, R_m) / "Var"(R_m)$; $R^2$ é a proporção da variância explicada.

=== Os métodos de VaR

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Método], [Como funciona], [Limites]),
  [Paramétrico (variância-covariância)], [Supõe normalidade; $"VaR" = z sigma V$], [Subestima caudas; instrumentos não lineares],
  [Histórico], [Usa a distribuição dos retornos passados], [Depende da janela; não prevê eventos novos],
  [Monte Carlo], [Simula milhares de cenários com um modelo], [Depende das premissas e do poder computacional],
)

O VaR é definido por *horizonte* (1 dia, 10 dias), *nível de confiança* (95%, 99%) e *distribuição*. Basileia III usa o *Expected Shortfall* em seu modelo interno de risco de mercado, por captar melhor as caudas.

=== Testes de estresse e backtesting

Os *testes de estresse* aplicam choques severos e plausíveis (queda de 30% da bolsa, alta de 5 pontos nos juros, dólar +40%) ou reproduzem *cenários históricos* (2008, 2020). O *backtesting* conta as *exceções* (dias em que a perda superou o VaR): com VaR de 99% e 250 dias, espera-se cerca de 2,5 exceções; muito mais do que isso indica subestimação.

=== Taxonomia dos riscos

#tabela(
  columns: (auto, 1.7fr),
  header: ([Risco], [Descrição e controles]),
  [Mercado], [Variação de preços de ações, juros, câmbio e commodities; limites de exposição e VaR],
  [Crédito e contraparte], [Inadimplência e piora de qualidade; análise de crédito, garantias, limites por contraparte],
  [Liquidez], [Incapacidade de vender sem perda ou de honrar saídas de caixa; testes de resgate e reservas],
  [Operacional], [Falhas de processos, pessoas, sistemas e fraude; controles internos, segregação de funções e continuidade],
  [Legal e de conformidade], [Descumprimento de normas e contratos; compliance e jurídico],
  [Modelo], [Premissas inadequadas ou erros de implementação; validação independente],
  [Reputacional e estratégico], [Danos à imagem e decisões erradas de negócio],
  [Sistêmico], [Contágio entre instituições; supervisão macroprudencial],
  [Climático e cibernético], [Riscos físicos e de transição; ataques e falhas tecnológicas],
)

=== Governança de risco: as três linhas

A *1ª linha* (áreas de negócio) é dona do risco e dos controles do dia a dia; a *2ª linha* (risco, compliance e controles internos) define políticas, mede e monitora de forma independente; a *3ª linha* (auditoria interna) avalia de forma independente a eficácia da gestão. O *conselho* e os *comitês de risco* aprovam o *apetite de risco*, os *limites* e as políticas. Instituições de grande porte têm *CRO (Chief Risk Officer)* independente.

=== Processo de gestão

1. *Identificar* riscos e suas fontes.
2. *Mensurar* (VaR, estresse, exposições, sensibilidades).
3. *Estabelecer apetite e limites* (por mesa, ativo, emissor, setor).
4. *Monitorar e reportar* diariamente à alta administração.
5. *Mitigar:* diversificação, hedge, garantias, seguros, reservas de liquidez.
6. *Revisar* modelos e cenários e aprender com eventos.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou fonte (a conferir)]),
  [Gerenciamento de riscos em instituições financeiras], [Resoluções do CMN e do Banco Central (estrutura de gerenciamento contínuo de riscos)],
  [Capital e Basileia], [Normas do CMN e do BCB alinhadas a Basileia III],
  [Gestão de riscos em fundos], [Resolução CVM 175 e anexos; códigos da ANBIMA],
  [Controles internos e compliance], [Normas do CMN, BCB e CVM],
  [Risco de mercado (internacional)], [Documentos do Comitê de Basileia (FRTB)],
)

== Matemática: Estatística e Risco

=== Retornos simples e logarítmicos

Para um ativo de R\$ 100 que sobe a R\$ 110 e depois cai 10% a R\$ 99: simples $+10\%$ e $-10\%$, acumulado $1,10 times 0,90 - 1 = -1,00\%$; logarítmicos $ln(1,10) = 9,53\%$ e $ln(0,90) = -10,54\%$, soma $-1,01\%$ ($= ln(0,99)$). Os retornos logarítmicos *somam*; os simples, não.

=== Um exemplo numérico completo

Vinte retornos diários (em %): $-2,1$; $0,5$; $1,2$; $-0,8$; $0,3$; $-3,5$; $1,8$; $0,9$; $-1,1$; $2,2$; $-0,4$; $0,7$; $-1,6$; $1,1$; $0,2$; $-2,8$; $1,4$; $0,6$; $-0,3$; $1,0$. Média $= -0,035\%$ e desvio-padrão $= 1,54\%$. *VaR histórico a 90% (2º pior)*: a perda de $2,8\%$; *a 95% (pior)*: $3,5\%$. *VaR paramétrico a 95%*: $-0,035\% - 1,645 times 1,54\% = -2,56\%$. *Expected Shortfall a 10%*: média das duas piores perdas: $(3,5 + 2,8) / 2 = 3,15\%$. O VaR histórico a 95% (3,5%) supera o paramétrico (2,56%): a distribuição tem *cauda mais pesada* que a normal.

=== Intervalo de confiança e teste

Média mensal de 1,0%, desvio de 6% e $n = 36$ meses: erro-padrão $= 6 / sqrt(36) = 1,0\%$; intervalo de 95% $= 1,0 plus.minus 1,96 = [-0,96\%, 2,96\%]$; $t = 1,0 / 1,0 = 1,0$: *não se rejeita* que a média seja zero. Muitos "bons retornos" em amostras curtas são consistentes com o acaso.

=== Risco de carteira com várias posições

$ sigma_p^2 = sum_i sum_j w_i w_j sigma_i sigma_j rho_(i j) $
Três ativos com pesos $0,5$, $0,3$ e $0,2$, volatilidades de 20%, 15% e 10% e correlações $rho_(12) = 0,5$, $rho_(13) = 0,2$ e $rho_(23) = 0,3$: $sigma_p = 13,5\%$, menor que a média ponderada das volatilidades ($0,5 times 20 + 0,3 times 15 + 0,2 times 10 = 16,5\%$): o efeito da diversificação.

=== VaR paramétrico e escala de tempo

$ "VaR"_(alpha, h) = z_alpha times sigma_("diária") times sqrt(h) times V $
com $z_(95\%) = 1,645$ e $z_(99\%) = 2,326$. Para carteira de R\$ 1.000.000 com volatilidade anual de 15% (diária $0,945\%$): VaR de 95% em 1 dia $= 15.544$; de 99% $= 21.979$; de 95% em 10 dias $= 49.154$. A raiz do tempo vale para retornos independentes; em crises, a dependência serial e a baixa liquidez tornam o risco maior.

=== Beta e correlação

Retornos do mercado $(2, -1, 3, 0, 1)\%$ e do ativo $(3, -2, 5, 0, 2)\%$: médias de $1,0$ e $1,6$; $sum (r_m - overline(r)_m)(r_a - overline(r)_a) = 17$ e $sum (r_m - overline(r)_m)^2 = 10$; $beta = 17 / 10 = 1,70$; correlação $= 17 / sqrt(10 times 29,2) = 0,995$.

=== Risco de ruína e tamanho de posição

Se uma estratégia arrisca 1% do capital por operação, uma sequência de 10 perdas seguidas reduz o capital em $1 - 0,99^(10) = 9,6\%$; se arrisca 10% por operação, a sequência o reduz em $1 - 0,90^(10) = 65\%$. O tamanho da posição determina a sobrevivência.

== Exemplos Graduados

=== Nível 1 — Média, desvio e VaR simples

Retornos mensais de uma carteira com média de 1,0% e desvio de 4%: em 95% dos meses, o retorno deve ficar entre $1,0 plus.minus 1,96 times 4 = [-6,84\%, 8,84\%]$ (supondo normalidade). O VaR mensal de 95% (parte esquerda unilateral): $1,0 - 1,645 times 4 = -5,58\%$; em R\$ 500.000, cerca de R\$ 27.900 de perda em 5% dos meses.

=== Nível 2 — VaR de uma carteira

Carteira de R\$ 1.000.000, volatilidade anual de 15%: VaR de 95% em 1 dia de R\$ 15.544; em 10 dias, R\$ 49.154. Com hedge parcial que reduz a volatilidade para 9%: VaR de 1 dia cai para R\$ 9.326 (queda de 40%). O VaR de 99% é 41% maior que o de 95% em qualquer caso ($2,326 / 1,645 = 1,41$).

=== Nível 3 — Estresse e backtesting

Um banco com VaR de 99% em 1 dia de R\$ 20 milhões vê 9 exceções em 250 dias (esperadas: 2,5). Isso indica *subestimação* do risco e leva à revisão do modelo (e, em Basileia, ao aumento do capital por multiplicador de "zona"). Um teste de estresse de queda de 30% na bolsa e alta de 4 pontos nos juros, aplicado a uma carteira de ações e prefixados, estima perdas de R\$ 120 milhões, muito acima do VaR: o estresse captura *o que o VaR não vê*.

=== Nível 4 — Regressão e qualidade de evidência

Um gestor mostra que seu fundo teve alfa de 3% ao ano com $t = 1,2$ em 5 anos de dados: *não é estatisticamente significativo*. Outro apresenta um backtest de estratégia com 40 parâmetros ajustados em 8 anos de dados: provável *overfitting*. A conclusão científica exige amostras longas, validação fora da amostra e ajuste para múltiplos testes.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [1987 — Segunda-feira Negra], [Queda de mais de 20% do Dow Jones em um dia, impulsionada por estratégias automáticas de proteção de portfólio], [Eventos de "25 sigma" sinalizam que a normal subestima caudas],
  [1998 — LTCM], [Fundo com modelos sofisticados e alavancagem enorme quebrou após a crise da Rússia], [Correlações mudam em crises; risco de modelo e liquidez],
  [2008 — Crise financeira], [VaRs de bancos subestimaram perdas em derivativos de crédito; houve fuga de liquidez], [Estresse, liquidez e risco sistêmico],
  [2012 — "London Whale" (JPMorgan)], [Perdas de cerca de US\$ 6 bilhões em posições de crédito derivativo; mudanças no modelo de VaR mascararam o risco], [Governança e validação de modelos],
  [Brasil, 2008 — Sadia e Aracruz], [Perdas bilionárias com derivativos cambiais], [Hedge mal calibrado e falta de controles],
  [Brasil, 2020], [Em março, fortes quedas e circuit breakers; alguns fundos de renda fixa tiveram perdas e resgates], [Liquidez de mercado desaparece rapidamente],
  [2021 — Archegos], [Fundo alavancado com derivativos _total return swap_ levou bancos a perdas de bilhões], [Concentração de risco de contraparte e transparência],
  [2023 — SVB], [Descasamento de duration e concentração de depositantes], [Risco de taxa de juros na carteira bancária],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Usar Cada Medida

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Medida], [Vantagem], [Limite], [Uso típico]),
  [Desvio-padrão], [Simples; padrão em carteira], [Simétrico; ignora caudas], [Comparar risco entre ativos],
  [VaR], [Resume em um número em reais], [Não diz o tamanho da perda além do VaR], [Limites diários e relatórios],
  [Expected Shortfall], [Captura caudas], [Mais difícil de estimar e testar], [Capital regulatório e gestão],
  [Drawdown máximo], [Intuitivo; mede perda de pico a vale], [Depende do período], [Comunicação a investidores],
  [Teste de estresse], [Prevê choques severos], [Subjetivo na escolha dos cenários], [Planejamento de capital e liquidez],
  [Beta], [Sensibilidade ao mercado], [Instável no tempo], [Hedge e atribuição],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Estratégia de mitigação], [Como], [Custo], [Quando]),
  [Diversificação], [Combinar ativos de baixa correlação], [Baixo], [Sempre],
  [Hedge com derivativos], [Futuros, opções ou swaps], [Prêmio, margem, base], [Exposições específicas],
  [Limites e stop], [Restringir exposição e perdas], [Pode realizar perdas], [Gestão ativa],
  [Garantias e colaterais], [Reduzir LGD], [Custo de estrutura], [Crédito],
  [Seguro e resseguro], [Transferir risco], [Prêmio], [Eventos raros e severos],
  [Reserva de liquidez], [Manter ativos líquidos], [Retorno menor], [Fundos e bancos],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Confiar cegamente em um número (VaR, rating) sem entender suas premissas.
2. Calibrar modelos apenas em períodos calmos.
3. Supor retornos normais para eventos extremos.
4. Ignorar o risco de liquidez e operacional.
5. Tirar conclusões de amostras pequenas (média, beta, correlação).
6. Viés de sobrevivência: analisar só os fundos que sobreviveram.
7. Overfitting e _data snooping_: testar muitas estratégias nos mesmos dados.
8. Confundir correlação com causalidade.

*Casos-limite*
- *Retornos não independentes:* a regra da raiz do tempo falha com autocorrelação.
- *Instrumentos não lineares:* opções exigem simulação ou gregas, não VaR paramétrico simples.
- *Correlações em crises:* tendem a 1; a diversificação some quando mais se precisa.
- *Janelas curtas ou longas:* um VaR histórico de 1 ano pode excluir a crise; um de 10 anos pode ser pouco reativo.
- *Dados faltantes ou preços ilíquidos:* subestimam a volatilidade.
- *Risco de modelo:* diferentes modelos dão VaRs diferentes para a mesma carteira.

== Exercícios

*Nível 1 — Básico*
1. Calcule os retornos simples e logarítmicos de um ativo que sobe de R\$ 100 para R\$ 110.
2. Anualize uma volatilidade diária de 1%.
3. Qual o VaR de 95% em 1 dia para R\$ 1.000.000 e volatilidade diária de 0,945%?
4. O que é expected shortfall?
5. Cite quatro tipos de risco financeiro.
6. O que são as três linhas de defesa?
7. O que é backtesting?
8. Diferencie correlação e causalidade.

*Nível 2 — Intermediário*
9. Calcule a média e o desvio de retornos de (2, −1, 3, 0, 1)%.
10. Calcule o beta e a correlação de um ativo com retornos (3, −2, 5, 0, 2)% contra o mercado (2, −1, 3, 0, 1)%.
11. Intervalo de 95% para uma média de 1,0% com desvio de 6% e $n = 36$.
12. VaR de 99% em 1 dia e de 95% em 10 dias para R\$ 1.000.000 e volatilidade anual de 15%.
13. Volatilidade de uma carteira de três ativos: pesos 0,5; 0,3; 0,2; volatilidades 20%, 15%, 10%; correlações 0,5; 0,2; 0,3.
14. VaR 99% de R\$ 20 milhões e 9 exceções em 250 dias: avalie.
15. Sequência de 10 perdas de 1% e de 10% por operação: perda acumulada.
16. Qual a proporção de dados dentro de 2 desvios na normal?

*Nível 3 — Avançado*
17. Mostre que retornos logarítmicos somam.
18. Calcule o VaR histórico a 90% e a 95% e o ES para os 20 retornos do capítulo.
19. Explique por que o VaR paramétrico pode subestimar o risco de uma carteira com opções.
20. Um gestor mostra alfa de 3% ao ano com $t = 1,2$. Interprete.
21. Discuta como a correlação em crises afeta a diversificação.
22. Defina apetite de risco e dê exemplos de limites.

== Gabarito Comentado

*Nível 1*
1. Simples: $+10\%$; logarítmico: $ln(1,10) = 9,53\%$.
2. $1\% times sqrt(252) = 15,87\%$ ao ano.
3. $1,645 times 0,945\% times 1.000.000 = "R\$" 15.544$.
4. Perda média nos casos em que a perda excede o VaR.
5. Mercado, crédito, liquidez e operacional (também legal, de modelo, sistêmico).
6. 1ª: áreas de negócio; 2ª: risco e compliance; 3ª: auditoria interna.
7. Comparar as previsões do modelo (exceções ao VaR) com os resultados efetivos.
8. Correlação mede movimento conjunto; causalidade exige que uma variável provoque a outra, o que a correlação não prova.

*Nível 2*
9. Média $= 1,0\%$; desvio amostral $= sqrt(10 / 4) = 1,58\%$.
10. $beta = 17 / 10 = 1,70$; correlação $= 0,995$.
11. $1,0 plus.minus 1,96 times 1,0 = [-0,96\%, 2,96\%]$.
12. 99% em 1 dia: R\$ 21.979; 95% em 10 dias: R\$ 49.154.
13. $sigma_p approx 13,5\%$.
14. 9 exceções contra 2,5 esperadas indicam *subestimação*; o modelo deve ser revisto.
15. 1%: $1 - 0,99^(10) = 9,6\%$; 10%: $1 - 0,90^(10) = 65\%$.
16. Cerca de 95%.

*Nível 3*
17. $ln(P_2 / P_0) = ln((P_2 / P_1)(P_1 / P_0)) = ln(P_2 / P_1) + ln(P_1 / P_0)$.
18. VaR histórico 90%: 2,8%; 95%: 3,5%; ES (10%) $= 3,15\%$.
19. Opções têm payoff não linear; o VaR paramétrico usa uma aproximação linear (delta), que ignora gama e vega; é preciso simulação ou reavaliação completa.
20. Com $t = 1,2$ (abaixo de 2), o alfa *não é estatisticamente significativo*; pode ser sorte.
21. Em crises, a correlação entre ativos de risco sobe e a diversificação diminui, de modo que as perdas conjuntas são maiores do que as estimadas em tempos normais.
22. Apetite de risco é o nível e o tipo de risco que a instituição aceita para atingir seus objetivos; exemplos de limites: VaR máximo, exposição por emissor ou setor, dívida líquida/EBITDA máxima, perda máxima por mesa.


== Cauda, Expected Shortfall e Custo de Ignorar a Assimetria

=== Por que o VaR não basta

O VaR diz *até quanto* se perde com certa confiança, mas nada sobre *quanto se perde quando se perde mais que isso*. Duas carteiras com o mesmo VaR de 99% podem ter perdas de cauda muito diferentes. O *Expected Shortfall* (ES, ou CVaR) é a perda média condicionada a ultrapassar o VaR; além de informativo, é *subaditivo* (coerente), propriedade que o VaR não garante. O Comitê de Basileia migrou o capital de risco de mercado do VaR para o ES na revisão conhecida como FRTB.

=== ES e VaR sob normalidade

Para retornos normais com média zero e desvio $sigma$, $ "VaR"_alpha = z_alpha dot sigma dot V $ e $ "ES"_alpha = sigma dot phi(z_alpha) / (1 - alpha) dot V $, em que $phi$ é a densidade normal padrão. Para uma carteira de R\$ 1.000.000 com desvio diário de 2%: a 95%, $z = 1,645$, VaR de *R\$ 32.897* e ES de *R\$ 41.254*; a 99%, $z = 2,326$, VaR de *R\$ 46.527* e ES de *R\$ 53.304*. Pela regra da raiz do tempo, o VaR 99% de 10 dias é $46.527 times sqrt(10) approx$ R\$ 147.131 e o ES de 10 dias R\$ 168.563 (a escala por $sqrt(T)$ supõe retornos independentes e identicamente distribuídos, hipótese frágil em crises).

=== Caudas gordas: a correção de Cornish-Fisher

Retornos reais têm assimetria e curtose em excesso. A expansão de Cornish-Fisher ajusta o quantil: $ z_"CF" = z + (z^2 - 1) S / 6 + (z^3 - 3 z) K / 24 - (2 z^3 - 5 z) S^2 / 36 $, com $S$ a assimetria *da perda* e $K$ a curtose em excesso. Com $S = 0,8$ e $K = 3$ a 99%, $z_"CF" = 3,375$, contra 2,326 da normal: o VaR sobe de R\$ 46.527 para *R\$ 67.502* (+45%). Ignorar caudas gordas, portanto, subestima o risco justamente onde ele mais importa. A fórmula é uma aproximação válida para assimetria e curtose moderadas; para caudas muito pesadas, usam-se distribuições como a t de Student, simulação histórica ou teoria de valores extremos.

=== Custos como risco certo: o arrasto das taxas

Entre os riscos controláveis, o custo é o único certo. Um aporte de R\$ 100.000 com retorno bruto de 8% ao ano por 20 anos chega a R\$ 466.096. Com taxa total de 0,5% ao ano, o retorno líquido de 7,5% leva a *R\$ 424.785*; com 2% ao ano, o líquido de 6% leva a *R\$ 320.714*: a diferença de 1,5 ponto percentual de taxa consome cerca de *R\$ 104 mil* (24,5% do valor final do cenário de 0,5%), muito além do que a linearidade intuitiva sugere, pelo efeito composto. A comparação vale também em fundos de gestão ativa: o gestor precisa superar o benchmark pelo custo total (taxa de administração, performance e custos de transação) apenas para empatar.

== Exercícios Complementares: Cauda e Custos

1. Uma carteira de R\$ 2.000.000 tem desvio diário de 1,5%. Calcule o VaR de 95% de 1 dia e o Expected Shortfall de 95%, supondo normalidade. *Resposta:* VaR $= 1,645 times 1,5% times 2.000.000 approx "R\$" 49.346$; ES $approx "R\$" 61.881$ (o ES é maior, porque mede a perda média além do VaR).
2. Um investidor aplica R\$ 50.000 por 15 anos com retorno bruto de 9% ao ano. Compare o valor final com taxa total de 1,0% e de 0,3% ao ano. *Resposta:* $50.000 times 1,08^15 approx "R\$" 158.608$ contra $50.000 times 1,087^15 approx "R\$" 174.748$: diferença de cerca de *R\$ 16.140* a favor da taxa menor.

== Volatilidade que Muda: EWMA e Backtesting do VaR

=== Volatilidade com memória curta (EWMA)

A volatilidade não é constante: períodos calmos e turbulentos se agrupam. O modelo de *média móvel com decaimento exponencial (EWMA)*, popularizado pelo RiskMetrics, atualiza a variância assim: $ sigma_t^2 = lambda sigma_(t-1)^2 + (1 - lambda) r_(t-1)^2 $, com $lambda$ em geral de 0,94 para dados diários. Com volatilidade diária de 1,0% e um retorno de −3% no dia anterior, a nova variância é $0,94 times 0,01^2 + 0,06 times 0,03^2 = 0,000148$, ou volatilidade de *1,22%*: um choque eleva a estimativa. Se os dias seguintes forem calmos (retornos próximos de zero), a estimativa *decai*: 1,18%, 1,14% e 1,11% nos três dias seguintes. Isso mostra por que o VaR calculado com volatilidade recente se ajusta mais rápido a crises que o calculado com média de longo prazo, embora também reaja a ruído.

=== Backtesting: o modelo de risco funciona?

O *backtesting* compara as perdas efetivas com o VaR previsto: um VaR de 99% deve ser *excedido* em cerca de 1% dos dias, isto é, 2,5 vezes em 250 dias. Se a contagem de exceções for muito diferente, o modelo está errado. O *teste de Kupiec* (proporção de falhas) usa a razão de verossimilhança, que, sob a hipótese de modelo correto, segue aproximadamente uma $chi^2$ com 1 grau de liberdade (valor crítico de 3,84 a 5%). Com 250 observações e VaR de 99%: com 2 exceções, a estatística é de *0,11*; com 4, *0,77*; com 7, *5,5* (rejeita); com 10, *13,0* (rejeita fortemente). A probabilidade de 5 ou mais exceções em 250 dias, com um modelo correto, é de cerca de *10,8%*, e a de 10 ou mais, de apenas *0,025%*.

=== As zonas do Comitê de Basileia

O Comitê de Basileia classifica os modelos de VaR de 99% em *zonas* conforme as exceções nos últimos 250 dias: *verde* (até 4 exceções), *amarela* (5 a 9, com possível ajuste do capital) e *vermelha* (10 ou mais, o modelo é rejeitado, em geral). A zona amarela é uma advertência. A literatura aponta também que o teste de contagem tem pouco poder para detectar modelos ruins com poucas observações, de modo que o backtesting deve ser acompanhado de testes de *agrupamento* das exceções (exceções seguidas indicam falha em captar a dinâmica da volatilidade) e de *testes de estresse*.

== Risco de Liquidez: o Índice de Cobertura de Liquidez (LCR) em Números

=== A ideia

Um banco pode ser *solvente* (ativos maiores que passivos) e mesmo assim quebrar por *falta de liquidez* se os depositantes e credores retirarem recursos mais rápido do que ele consegue vender ativos. O *índice de cobertura de liquidez (LCR)* exige que o banco mantenha *ativos líquidos de alta qualidade (HQLA)* suficientes para cobrir as *saídas líquidas de caixa em 30 dias* de um cenário de estresse: $ "LCR" = "HQLA" / ("Saídas" - "Entradas") >= 100% $. As saídas são calculadas aplicando *taxas de fuga* a cada tipo de fonte de recursos (depósitos mais estáveis fogem menos), e as entradas têm um teto de 75% das saídas.

=== Exemplo

Considere um banco (R\$ milhões) com HQLA de R\$ 180 e as seguintes fontes de recursos e taxas de fuga (hipotéticas):

#tabela(
  columns: (1.6fr, auto, auto, auto),
  header: ([Fonte], [Saldo], [Taxa de fuga], [Saída em 30 dias]),
  [Varejo estável], [R\$ 400], [5%], [R\$ 20,0],
  [Varejo menos estável], [R\$ 200], [10%], [R\$ 20,0],
  [Atacado operacional], [R\$ 300], [25%], [R\$ 75,0],
  [Atacado não operacional], [R\$ 250], [40%], [R\$ 100,0],
)

As saídas totais são de R\$ 215,0 milhões. As entradas esperadas de R\$ 60 milhões respeitam o teto de 75% das saídas (R\$ 161,2 milhões). As *saídas líquidas* são de 215,0 − 60 = R\$ 155,0 milhões, e o $"LCR" = 180 / 155,0 =$ *116%*, acima do mínimo de 100%. Se os HQLA perderem 10% do valor (por exemplo, porque os títulos públicos caíram), o LCR cai a 105%, *ainda acima* do mínimo, mas com a folga reduzida de 16 para 5 pontos percentuais (e uma queda adicional de 5% nos HQLA já o levaria abaixo de 100%): o índice é sensível ao *valor de mercado* dos ativos líquidos e ao *comportamento* dos depositantes.

=== Limites e complementos

O LCR cobre 30 dias; o *NSFR (índice de financiamento estável líquido)* compara o *financiamento estável disponível* com o *necessário* em horizonte de um ano, para limitar o descasamento estrutural de prazos. Em crises recentes (como a dos bancos regionais americanos em 2023), a velocidade das retiradas por meios digitais superou as hipóteses dos modelos, o que levou a rever as *taxas de fuga* e o monitoramento em tempo real. A regulamentação brasileira de liquidez deve ser conferida nas normas vigentes do CMN e do Banco Central. Os números do exemplo são ilustrativos.

== Diversificação e seus Limites: Quando a Correlação Sobe na Crise

=== A conta da diversificação

Uma carteira de $n$ ativos igualmente ponderados, todos com volatilidade $sigma$ e correlação média $rho$ entre si, tem volatilidade $ sigma_p = sigma sqrt(1/n + (1 - 1/n) rho) $. Com $sigma$ = 20%, a tabela mostra como a volatilidade cai com o número de ativos, para correlações de 0,3, 0,6 e 0,9:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Ativos], [$rho$ = 0,3], [$rho$ = 0,6], [$rho$ = 0,9]),
  [1], [20,0%], [20,0%], [20,0%],
  [2], [16,1%], [17,9%], [19,5%],
  [5], [13,3%], [16,5%], [19,2%],
  [10], [12,2%], [16,0%], [19,1%],
  [30], [11,4%], [15,7%], [19,0%],
  [100], [11,1%], [15,5%], [19,0%],
)

=== O limite: o risco sistemático

Com muitos ativos, a volatilidade converge para $sigma sqrt(rho)$: 11,0% com $rho$ de 0,3, 15,5% com 0,6 e 19,0% com 0,9. O *risco específico* some com a diversificação, mas o *risco sistemático* (o que vem da correlação) *não*. Em crises, as correlações *sobem* (todos vendem tudo ao mesmo tempo): uma carteira de 30 ativos com $rho$ de 0,3 tem volatilidade de 11,4%, e se a correlação passar a 0,9 a volatilidade vai a 19,0%, *67% a mais* sem que nenhum ativo tenha mudado de volatilidade. Por isso a diversificação *por número de ativos* não protege de crises; protegem mais *classes de ativos com fontes de risco diferentes* (renda fixa de qualidade, caixa, ouro) e testes de estresse com *correlações elevadas*. Os números são ilustrativos.

== Quantos Anos para Confiar em um Retorno? A Estatística do Índice de Sharpe

=== A regra do $sqrt(T)$

O índice de Sharpe anualizado estimado com $T$ anos de dados tem erro padrão de aproximadamente $1/sqrt(T)$, de modo que a estatística $t$ do Sharpe é $ t approx "SR" times sqrt(T) $. Para ter $t = 2$ (cerca de 95% de confiança de que o Sharpe verdadeiro é positivo), é preciso $ T = (2 / "SR")^2 $ anos. A tabela mostra o prazo necessário para distintos índices de Sharpe verdadeiros:

#tabela(
  columns: (auto, auto, auto),
  header: ([Sharpe verdadeiro], [Anos para $t = 2$], [Meses]),
  [0,3], [44,4], [533],
  [0,5], [16,0], [192],
  [0,8], [6,2], [75],
  [1,0], [4,0], [48],
  [1,5], [1,8], [21],
)

=== O que isso significa

Um gestor com *Sharpe verdadeiro de 0,5* (um valor respeitável) precisa de *16 anos* de resultados para que sua habilidade se distinga de sorte com 95% de confiança; com *Sharpe de 0,3*, seriam 44 anos. Por isso, *rankings de fundos por 1 a 3 anos* dizem muito pouco sobre habilidade: a maior parte da diferença entre gestores em janelas curtas é *sorte*. Para o investidor, a lição é *julgar o processo* (estratégia, custos, risco) mais que o *resultado recente*, e desconfiar de *históricos curtos* com retorno muito alto. Os números são resultado da fórmula e ilustrativos.

== Estudo de Caso Resolvido: VaR e Estresse de uma Carteira

*Situação.* Carteira de *R\$ 2.000.000*: 60% em ações (volatilidade anual de 22%) e 40% em prefixados (volatilidade anual de 6%, duration de 4 anos), correlação de 0,1.

*Passo 1 — Volatilidade da carteira.* $sigma_p = sqrt((0,6 times 22)^2 + (0,4 times 6)^2 + 2 times 0,6 times 0,4 times 0,1 times 22 times 6) = sqrt(174,24 + 5,76 + 6,34) = 13,65\%$ ao ano.

*Passo 2 — VaR paramétrico.* Volatilidade diária $= 13,65\% / sqrt(252) = 0,86\%$; *VaR de 95% em 1 dia* $= 1,645 times 0,86\% times 2.000.000 = "R\$" 28.291$. *VaR de 99% em 1 dia:* $2,326 times 0,86\% times 2.000.000 = "R\$" 40.000$ (aprox.).

*Passo 3 — Estresse.* Cenário: ações −30% e juros +3 pontos (os prefixados caem cerca de $4 times 3\% = 12\%$). Perda: $2.000.000 times (0,60 times 30\% + 0,40 times 12\%) = 2.000.000 times 22,8\% = "R\$" 456.000$ (ordem de grandeza; a simplificação supõe correlação 1 em crise). Isso é *16 vezes o VaR diário de 95%* e mostra por que *estresse* complementa o VaR: o VaR descreve *dias normais*, o estresse descreve *dias ruins*.

*Passo 4 — Limites e ações.* Se a política limita a perda em estresse a 15% do patrimônio (R\$ 300.000), a carteira *excede o limite*; opções: reduzir ações para 40% (perda de $2.000.000 times (0,4 times 30\% + 0,6 times 12\%) = 384.000$ ainda acima), reduzir a duration dos prefixados, comprar proteção (put de índice) ou aceitar o limite maior com justificativa. Monitorar diariamente e reportar à alta administração.

*Conclusão.* Medir risco é combinar *estatística* (VaR), *cenários* (estresse) e *limites* (apetite de risco).

== Resumo e Leituras Recomendadas

#checklist[
  - Use retornos (logarítmicos somam); anualize a volatilidade por $sqrt(252)$; intervalos e testes dizem se o acaso explica um resultado.
  - VaR resume perda máxima; complemente com Expected Shortfall, estresse e backtesting; caudas são mais pesadas que a normal.
  - Riscos: mercado, crédito, liquidez, operacional, legal, de modelo e sistêmico; use limites, hedge, garantias e reservas.
  - Governança: três linhas de defesa, apetite de risco, validação independente.
  - Cuidado com amostras curtas, overfitting, viés de sobrevivência e correlações que sobem em crises.
]

*Leituras recomendadas*
- JORION, Philippe. _Value at Risk_. McGraw-Hill.
- HULL, John. _Risk Management and Financial Institutions_. Wiley.
- TALEB, Nassim. _A Lógica do Cisne Negro_. Best Business.
- LOWENSTEIN, Roger. _Quando os Gênios Falham_. Campus.
- Portais: Banco Central (Gerenciamento de riscos), CVM, ANBIMA e Comitê de Basileia (BIS).
