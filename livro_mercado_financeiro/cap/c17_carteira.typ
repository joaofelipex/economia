= Gestão de Carteira e Alocação de Ativos

#objetivos(
  [Aplicar a teoria de carteiras: retorno, risco, correlação, fronteira eficiente, carteira de mínima variância e carteira tangente.],
  [Usar CAPM, beta, alfa, Sharpe, Treynor, Sortino, drawdown e atribuição de desempenho para avaliar carteiras e gestores.],
  [Definir alocação estratégica e tática, política de investimento (IPS) e regras de rebalanceamento.],
  [Reconhecer limites da teoria (estimativa, caudas pesadas, comportamento) e adaptar a carteira ao perfil e ao horizonte.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Os retornos e riscos dos exemplos são *hipotéticos e didáticos*, e as alocações por perfil *não são recomendação de investimento*. Teorias e episódios citados vêm do meu conhecimento e não foram conferidos em fontes oficiais nesta sessão.
]

== Contexto e Conceitos

=== O que é e para que existe

Investir bem raramente é escolher "o melhor ativo": é combinar ativos para obter o *retorno desejado com o risco aceitável*, ao longo do tempo, dadas as restrições de cada investidor (prazo, liquidez, tributação, necessidades de caixa e tolerância a perdas). A *gestão de carteira* organiza essa decisão em passos: definir objetivos e restrições, escolher a *alocação de ativos* (que explica a maior parte da variação de retornos entre carteiras), selecionar os ativos, monitorar, rebalancear e avaliar o desempenho.

=== Como surgiu e evoluiu

*Harry Markowitz* (1952) mostrou que o risco de uma carteira depende das *correlações*, não só dos ativos individuais, e que existe uma *fronteira eficiente* (Nobel, 1990). *Tobin* (1958) introduziu o ativo livre de risco e a separação; *Sharpe, Lintner e Mossin* (1964–66) criaram o *CAPM*; *Ross* (1976) a *APT*; *Fama e French* (1993) os fatores de tamanho e valor; *Black e Litterman* (1990) uma forma robusta de incorporar visões. A indústria evoluiu para fundos indexados (Bogle, 1976), gestão por fatores e *risk parity*, e, no Brasil, a regulação de suitability e de fundos formalizou o processo.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Retorno esperado e volatilidade], [Média ponderada dos retornos; desvio-padrão da carteira],
  [Correlação e covariância], [Medidas de co-movimento entre ativos],
  [Diversificação], [Redução do risco específico pela combinação de ativos],
  [Fronteira eficiente], [Conjunto de carteiras de maior retorno para cada nível de risco],
  [Carteira de mínima variância (GMV)], [Menor risco possível entre os ativos de risco],
  [Carteira tangente e linha de alocação de capital (CAL)], [Maior Sharpe; linha que combina o ativo livre de risco com a tangente],
  [CAPM, SML e beta], [Retorno exigido em função do risco sistemático],
  [Alfa e alfa de Jensen], [Retorno em excesso ao esperado pelo CAPM],
  [Sharpe, Treynor, Sortino, informação], [Medidas de retorno ajustado ao risco],
  [Drawdown máximo], [Maior queda do pico ao vale],
  [Tracking error], [Desvio do retorno em relação ao benchmark],
  [Alocação estratégica e tática], [Pesos de longo prazo; desvios de curto prazo],
  [Rebalanceamento], [Retorno aos pesos-alvo],
  [IPS (Declaração de Política de Investimento)], [Documento com objetivos, restrições e regras],
  [Risk parity], [Alocação em que cada ativo contribui igualmente ao risco],
  [TWR e MWR], [Retorno ponderado pelo tempo e pelo dinheiro],
)

== Mecânica Detalhada

=== O processo de gestão de carteira

1. *Planejamento:* objetivos (retorno necessário), *restrições* (horizonte, liquidez, impostos, legais, circunstâncias únicas) e *perfil de risco* (capacidade e disposição).
2. *Alocação estratégica:* definir os pesos-alvo por classe de ativo (pós-fixado, inflação, prefixado, ações, FIIs, exterior, alternativos).
3. *Seleção:* escolher os veículos (títulos, fundos, ETFs, ações) por custo, qualidade e adequação.
4. *Implementação:* execução com atenção a custos e impostos.
5. *Monitoramento e rebalanceamento:* acompanhar desvios e metas.
6. *Avaliação de desempenho:* retorno, risco, atribuição e comparação com o benchmark.

=== Alocação estratégica por perfil (exemplo didático)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr, 1fr),
  header: ([Perfil], [Pós e caixa], [Inflação e prefixados], [Ações e FIIs], [Exterior e outros]),
  [Conservador], [60%], [25%], [10%], [5%],
  [Moderado], [30%], [30%], [30%], [10%],
  [Arrojado], [10%], [20%], [50%], [20%],
)

Essas proporções são *ilustrações didáticas*, não recomendação. A alocação adequada depende do horizonte (dinheiro para daqui a 2 anos não deve estar em ações), da renda e da capacidade de suportar perdas (*capacidade de risco*) e do conforto emocional (*tolerância ao risco*).

=== Alocação tática e rebalanceamento

A *alocação tática* faz desvios temporários dos pesos estratégicos para aproveitar oportunidades; deve ser limitada e disciplinada. O *rebalanceamento* restabelece os pesos-alvo quando a valorização desigual os distorce. Regras: *por calendário* (trimestral, anual), *por limiar* (quando um peso se afasta mais de 5 pontos) ou *combinadas*. Considere *custos* e *impostos*: use aportes e proventos para rebalancear sem vender.

=== Avaliação de desempenho

- *Retorno ponderado pelo tempo (TWR):* elimina o efeito de aportes e resgates; adequado para avaliar o gestor.
- *Retorno ponderado pelo dinheiro (MWR/TIR):* inclui o efeito do momento dos aportes; mede o resultado do investidor.
- *Atribuição (Brinson):* separa o efeito da *alocação* (pesos diferentes do benchmark), da *seleção* (retornos diferentes nas classes) e da *interação*.
- *Benchmarks adequados:* CDI, IPCA+, Ibovespa, índices de renda fixa, índices compostos conforme a política.

=== Veículos e custos

Fundos (gestão ativa e passiva), ETFs, fundos de fundos, carteiras administradas e produtos de previdência. Custos relevantes: taxas de administração e performance, corretagem, impostos e *spread*. Em horizonte longo, taxas pequenas importam (ver o capítulo de Fundos).

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou fonte (a conferir)]),
  [Suitability e perfil do investidor], [Resolução CVM 30],
  [Administração de carteiras], [Resolução CVM 21 e códigos ANBIMA],
  [Fundos de investimento], [Resolução CVM 175],
  [Limites de investimento de previdência e seguros], [Resoluções do CMN e do CNSP],
  [Padrões de desempenho (GIPS)], [CFA Institute (referência internacional)],
)

== Matemática da Gestão de Carteira

=== Retorno e risco de uma carteira

$ mu_p = sum w_i mu_i #h(2em) sigma_p^2 = sum_i sum_j w_i w_j sigma_i sigma_j rho_(i j) $
Para dois ativos: $sigma_p^2 = w^2 sigma_A^2 + (1 - w)^2 sigma_B^2 + 2 w (1 - w) rho sigma_A sigma_B$. Ativo A: retorno de 14%, volatilidade de 20%; ativo B: 9% e 10%; correlação $rho = 0,3$.

=== Carteira de mínima variância

Derivando $sigma_p^2$ em relação a $w$ e igualando a zero:
$ w_A^* = (sigma_B^2 - rho sigma_A sigma_B) / (sigma_A^2 + sigma_B^2 - 2 rho sigma_A sigma_B) $
Com os números: $w_A^* = (0,0100 - 0,0060) / (0,0400 + 0,0100 - 0,0120) = 10,5\%$ em A (89,5% em B): retorno de 9,53% e volatilidade de 9,79%, *menor que a do ativo B isolado (10%)*: diversificar reduz o risco abaixo do ativo mais seguro.

=== Fronteira eficiente e carteira tangente

#figure(
  graf-linhas(
    series: (
      ([Fronteira de A e B (ρ = 0,3)], rgb("#2B6CB0"), range(0, 21).map(i => {
        let w = i / 20
        let vol = calc.sqrt(w * w * 400 + (1 - w) * (1 - w) * 100 + 2 * w * (1 - w) * 0.3 * 20 * 10)
        (vol, 9 + 5 * w)
      })),
      ([Linha de alocação de capital (taxa livre de risco 6%)], rgb("#C53030"), ((0, 6), (20, 14.85))),
    ),
    xmin: 0, xmax: 22, ymin: 5, ymax: 16,
    xticks: range(0, 23, step: 4).map(v => (v, str(v) + "%")),
    yticks: range(6, 17, step: 2).map(v => (v, str(v) + "%")),
    xlabel: [Volatilidade (risco)],
    ylabel: [Retorno esperado],
  ),
  caption: [Fronteira de dois ativos e linha de alocação de capital. A carteira tangente (ponto de contato) tem o maior índice de Sharpe.],
  supplement: [Figura],
)

Com taxa livre de risco $r_f = 6\%$, o peso da carteira tangente em A (dois ativos de risco) é:
$ w_A^T = ((mu_A - r_f) sigma_B^2 - (mu_B - r_f) rho sigma_A sigma_B) / ((mu_A - r_f) sigma_B^2 + (mu_B - r_f) sigma_A^2 - (mu_A - r_f + mu_B - r_f) rho sigma_A sigma_B) $
$w_A^T = (8 times 100 - 3 times 60) / (8 times 100 + 3 times 400 - 11 times 60) = 620 / 1.340 = 46,3\%$; retorno de 11,31%, volatilidade de 12,01% e Sharpe de $0,44$, maior que o de A ($0,40$) e o de B ($0,30$).

=== CAPM, SML e alfa

$ E[R_i] = r_f + beta_i (E[R_m] - r_f) #h(2em) alpha_i = R_i - [r_f + beta_i (R_m - r_f)] $
Com $r_f = 10\%$, $beta = 1,2$ e mercado de 13%: esperado $= 10\% + 1,2 times 3\% = 13,6\%$; se o retorno realizado foi de 15%, $alpha = 1,4\%$ (alfa de Jensen).

=== Medidas de retorno ajustado ao risco

$ "Sharpe" = (R_p - R_f) / sigma_p #h(2em) "Treynor" = (R_p - R_f) / beta_p #h(2em) "Sortino" = (R_p - R_f) / sigma_("downside") #h(2em) "IR" = (R_p - R_b) / "TE" $
Com $R_p = 15\%$, $R_f = 10\%$, $beta = 1,2$ e desvio de 12%: Treynor $= 4,17\%$; Sharpe $= 0,42$. O Sharpe usa o risco total (adequado para uma carteira inteira); o Treynor usa o risco sistemático (para ativos em uma carteira já diversificada); o Sortino penaliza só a volatilidade negativa; o *information ratio* mede o retorno ativo por unidade de tracking error.

=== Drawdown

Valores do patrimônio: 100, 110, 120, 105, 90, 95, 115, 130, 117. O pico anterior ao vale de 90 é 120: *drawdown máximo* $= 90 / 120 - 1 = -25\%$. A recuperação exige $1 / 0,75 - 1 = 33,3\%$.

=== TWR versus MWR

Investidor aplica R\$ 100; no fim do ano 1, o valor sobe 20% (R\$ 120) e ele aporta mais R\$ 120 (total de R\$ 240); no ano 2, a carteira cai 10% (R\$ 216). *TWR* $= 1,20 times 0,90 - 1 = +8,0\%$ em dois anos; *MWR (TIR dos fluxos $-100$, $-120$, $+216$)* $= -1,25\%$ ao ano: o investidor *perdeu dinheiro* ao aportar no topo, mesmo que o gestor tenha obtido retorno positivo.

=== Atribuição de Brinson

Carteira com pesos 60% ações e 40% renda fixa; benchmark 50% e 50%. Retornos da carteira: 12% e 4%; do benchmark: 10% e 5%. Retorno da carteira $= 8,8\%$; do benchmark $= 7,5\%$; excesso de $1,3$ ponto. *Alocação* $= (0,60 - 0,50)(10\% - 7,5\%) + (0,40 - 0,50)(5\% - 7,5\%) = 0,5$; *seleção* $= 0,5 times (12 - 10) + 0,5 times (4 - 5) = 0,5$; *interação* $= 0,1 times 2 + (-0,1)(-1) = 0,3$; total $= 1,3$.

=== Rebalanceamento e risk parity

Carteira 60/40 (ações/renda fixa); ações sobem 30% e a renda fixa 5%: $78 / (78 + 42) = 65\%$ em ações. O rebalanceamento vende 5 pontos de ações e compra renda fixa. No *risk parity*, os pesos são inversamente proporcionais à volatilidade: com volatilidades de 20% e 10%, os pesos são 1/3 e 2/3.

== Exemplos Graduados

=== Nível 1 — Retorno e risco de duas posições

Carteira com 50% em A (14%, 20%) e 50% em B (9%, 10%) e $rho = 0,3$: retorno de 11,5% e volatilidade de $sqrt(0,25 times 0,04 + 0,25 times 0,01 + 2 times 0,25 times 0,3 times 0,02) = 12,45\%$, abaixo da média ponderada das volatilidades (15%). A diversificação reduz risco sem sacrificar retorno proporcionalmente.

=== Nível 2 — Escolhendo a carteira

Um investidor com taxa livre de risco de 6% que investe 70% na carteira tangente e 30% no ativo livre de risco tem retorno $0,7 times 11,31\% + 0,3 times 6\% = 9,7\%$ e volatilidade de $0,7 times 12,01\% = 8,4\%$: *melhor* que a carteira de mínima variância (9,53% com volatilidade de 9,79%). A escolha entre pontos da linha depende do conforto com risco.

=== Nível 3 — Avaliação de um gestor

Gestor com retorno de 15%, beta de 1,2 e mercado de 13% (CDI de 10%): alfa de 1,4%; Sharpe $0,42$; Treynor $4,2\%$; Sortino com desvio negativo de 12% $= 0,42$. Com tracking error de 4% e excesso sobre o benchmark de 2%, o IR é de $0,5$. Antes de concluir que há habilidade, é preciso *significância estatística* (ver o capítulo de Estatística): com $t < 2$, o alfa pode ser sorte.

=== Nível 4 — Política de investimento de uma família

Família com patrimônio de R\$ 1.000.000: *objetivo* de renda real de R\$ 4.000 por mês em 10 anos; *restrições:* reserva de R\$ 60.000, necessidade de R\$ 200.000 em 3 anos; *horizonte:* 10 anos. A política: *reserva e metas de 3 anos* em renda fixa conservadora (R\$ 260.000), *núcleo de longo prazo* (R\$ 740.000) com 50% IPCA+, 30% ações e FIIs e 20% exterior. Rebalancear anualmente ou ao desviar mais de 5 pontos; aportes mensais direcionam para o ativo mais abaixo do alvo. Revisar a política a cada mudança de vida.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [1952 — Markowitz], [Formalizou a diversificação e a fronteira eficiente], [O risco da carteira depende das correlações],
  [1973–1974], [Queda forte das bolsas e inflação; carteiras 60/40 sofreram], [Cenários de inflação e juros altos desafiam a diversificação tradicional],
  [2000–2002 e 2008], [Colapso de ações; títulos de governo valorizaram-se], [Correlação entre ações e títulos pode ser negativa em crises de crescimento],
  [2022], [Ações e títulos caíram juntos com a alta dos juros], [Correlação ação-título pode ser positiva em choques de inflação],
  [Brasil, 2015–2016 e 2020], [Quedas fortes, com circuit breakers em março de 2020; renda fixa pós-fixada protegeu], [Reservas de liquidez evitam vendas forçadas],
  [Brasil, 2021–2022], [Alta da Selic: pós-fixado rendeu bem; prefixados longos e FIIs sofreram], [Alocação deve considerar o regime de juros],
  [Berkshire, Yale e fundos patrimoniais], [Estratégias de longo prazo e alocação em alternativos geraram bons retornos em alguns períodos], [Disciplina e horizonte longo diferenciam],
  [EUA, SPIVA (estudos periódicos)], [A maioria dos fundos ativos fica abaixo do índice no longo prazo, líquida de custos], [Custos e dificuldade de gerar alfa justificam a gestão passiva],
)

Os resumos acima são fatos amplamente noticiados ou resultados de estudos; confira fontes primárias antes de citar.

== Comparativos e Quando Usar Cada Abordagem

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Abordagem], [Vantagem], [Limite], [Quando usar]),
  [Média-variância (Markowitz)], [Formaliza diversificação], [Sensível a estimativas de retorno; supõe normalidade], [Ponto de partida e intuição],
  [Alocação estratégica por perfil], [Simples e robusta], [Pouco adaptativa], [Maior parte dos investidores],
  [Risk parity], [Equilibra contribuições de risco], [Depende de alavancagem e de estimativas], [Carteiras sofisticadas],
  [Fatores], [Explora prêmios sistemáticos], [Prêmios variam; custo e implementação], [Gestão sistemática],
  [LDI (casamento de passivos)], [Protege metas e passivos], [Menor retorno esperado], [Fundos de pensão e seguradoras],
  [Gestão passiva], [Custo baixo, previsível], [Segue o mercado, inclusive nas quedas], [Núcleo da carteira],
  [Gestão ativa], [Chance de alfa], [Custos; maioria não supera o índice], [Nichos ilíquidos ou ineficientes],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Método de rebalanceamento], [Vantagem], [Desvantagem]),
  [Calendário (por exemplo, anual)], [Simples; disciplina], [Pode ignorar grandes desvios],
  [Limiar (por exemplo, ±5 pontos)], [Reage a desvios], [Exige monitoramento; mais negociações],
  [Por aportes e proventos], [Sem custo nem imposto], [Pode ser lento],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Diversificar em muitos ativos *parecidos* (a correlação continua alta).
2. Olhar só o retorno e ignorar risco, drawdown e prazo.
3. Nunca rebalancear e deixar a carteira virar uma aposta concentrada.
4. Confiar em estimativas de retorno esperado como se fossem certas.
5. Medir o gestor apenas pelo retorno do último ano.
6. Misturar horizontes: usar dinheiro de curto prazo em ativos de longo prazo.
7. Ignorar custos e impostos no resultado líquido.
8. Aportar no topo e resgatar no fundo (MWR muito menor que TWR).

*Casos-limite*
- *Correlações instáveis:* as de períodos calmos não valem em crises.
- *Estimativas de retorno esperado:* pequenas mudanças alteram muito a fronteira.
- *Ativos ilíquidos ou com preços suavizados:* subestimam risco e correlação.
- *Horizonte curto e metas fixas:* a otimização média-variância não captura passivos específicos.
- *Carteira com vendas restritas:* a tangente com pesos negativos é inviável.
- *Rebalancear em tendência de forte alta ou queda:* pode reduzir ou aumentar o retorno, dependendo do regime.

== Exercícios

*Nível 1 — Básico*
1. Retorno e volatilidade de 50% A (14%, 20%) e 50% B (9%, 10%) com $rho = 0,3$.
2. Qual o peso de A na carteira de mínima variância (mesmos dados)?
3. O que é fronteira eficiente?
4. Defina Sharpe e calcule: $R_p = 15\%$, $R_f = 10\%$, $sigma = 12\%$.
5. O que é rebalanceamento? Cite duas regras.
6. Diferencie alocação estratégica e tática.
7. O que é drawdown máximo?
8. O que é IPS?

*Nível 2 — Intermediário*
9. CAPM: $r_f = 10\%$, $beta = 1,2$, mercado de 13%. Retorno esperado e alfa se o realizado foi 15%.
10. Treynor com $R_p = 15\%$, $R_f = 10\%$, $beta = 1,2$.
11. Carteira 60/40: ações +30% e renda fixa +5%. Pesos após a valorização.
12. TWR e MWR: R\$ 100 sobem 20%; aporta-se R\$ 120; no ano 2, queda de 10%.
13. Drawdown máximo da série 100, 110, 120, 105, 90, 95, 115, 130, 117.
14. Information ratio com retorno ativo de 2% e tracking error de 4%.
15. Risk parity com volatilidades de 20% e 10%: pesos.
16. Brinson: pesos 60/40 versus 50/50, retornos da carteira de 12% e 4%, do benchmark de 10% e 5%. Calcule alocação, seleção e interação.

*Nível 3 — Avançado*
17. Deduza a carteira de mínima variância de dois ativos.
18. Calcule o peso da carteira tangente com $r_f = 6\%$ e os dados dos ativos A e B.
19. Retorno e volatilidade de 70% na tangente e 30% no ativo livre de risco.
20. Por que a carteira de mínima variância tem risco menor que o do ativo mais seguro?
21. Critique a otimização média-variância na prática.
22. Elabore uma política de investimento simples para um investidor com meta de 3 anos e outra de 20 anos.

== Gabarito Comentado

*Nível 1*
1. Retorno de 11,5%; volatilidade $sqrt(0,25 times 0,04 + 0,25 times 0,01 + 2 times 0,25 times 0,3 times 0,02) = 12,45\%$.
2. $w_A^* = (0,01 - 0,006) / (0,04 + 0,01 - 0,012) = 10,5\%$.
3. Conjunto de carteiras de maior retorno esperado para cada nível de risco.
4. Sharpe $= (15 - 10) / 12 = 0,42$.
5. Retornar aos pesos-alvo; por calendário e por limiar (também por aportes).
6. *Estratégica:* pesos de longo prazo; *tática:* desvios temporários.
7. A maior queda percentual do pico ao vale seguinte.
8. Declaração de Política de Investimento: objetivos, restrições, alocação e regras.

*Nível 2*
9. Esperado $= 13,6\%$; $alpha = 1,4\%$.
10. $(15 - 10) / 1,2 = 4,17\%$.
11. $78 / (78 + 42) = 65\%$ em ações e 35% em renda fixa.
12. TWR $= +8,0\%$; MWR $= -1,25\%$ ao ano.
13. $90 / 120 - 1 = -25\%$.
14. $2 / 4 = 0,5$.
15. $(1 / 0,2) / (1 / 0,2 + 1 / 0,1) = 1/3$ e $2/3$.
16. Alocação 0,5; seleção 0,5; interação 0,3; total 1,3 ponto.

*Nível 3*
17. Derive $sigma_p^2(w)$: $d sigma_p^2 / d w = 2 w sigma_A^2 - 2 (1 - w) sigma_B^2 + 2 (1 - 2 w) rho sigma_A sigma_B = 0$, isolando $w$ obtém-se $w^* = (sigma_B^2 - rho sigma_A sigma_B) / (sigma_A^2 + sigma_B^2 - 2 rho sigma_A sigma_B)$.
18. $w_A^T = 620 / 1.340 = 46,3\%$.
19. Retorno $= 0,7 times 11,31\% + 0,3 times 6\% = 9,7\%$; volatilidade $= 0,7 times 12,01\% = 8,4\%$.
20. Porque a correlação menor que 1 faz as oscilações se compensarem parcialmente: a variância total é menor que a do ativo mais estável, desde que $rho < sigma_B / sigma_A$.
21. É sensível a estimativas de retorno e correlação; supõe retornos normais; ignora custos, impostos e liquidez; pesos extremos; por isso usam-se restrições, robustez e julgamento.
22. *3 anos:* priorizar liquidez e baixa volatilidade (renda fixa curta ou vencimentos casados com a meta), com baixa exposição a ativos de risco; *20 anos:* maior peso em ativos de risco (ações, IPCA+ longo, exterior), com rebalanceamento anual e aportes regulares; ambos com reserva de emergência fora da política.


== Contribuição ao Risco e Concentração Oculta

=== Peso de capital não é peso de risco

Uma carteira 60/40 parece diversificada, mas o *capital* alocado diz pouco sobre de onde vem o *risco*. A contribuição de cada ativo à variância é $ "CR"_i = w_i dot "Cov"(r_i, r_p) / sigma_p^2 $, e a soma das contribuições é 100%. Com ações de volatilidade 20%, renda fixa de 5% e correlação zero (hipótese simplificadora), a carteira 60/40 tem volatilidade de $sqrt((0,6 times 0,20)^2 + (0,4 times 0,05)^2) = 12,17%$. As ações respondem por $0,0144/0,0148 = 97,3%$ da variância; a renda fixa, por apenas 2,7%. A carteira "60/40" é, em risco, quase 100% ações.

=== Risk parity com duas classes

Igualar a contribuição ao risco exige, com correlação zero, pesos inversamente proporcionais às volatilidades: $w_i prop 1/sigma_i$. Com volatilidades de 20% e 5%, os pesos são *20% em ações e 80% em renda fixa*, e a volatilidade da carteira é de $sqrt((0,2 times 0,20)^2 + (0,8 times 0,05)^2) = 5,66%$, com 50% do risco em cada classe. A carteira é muito menos arriscada em termos absolutos, e o retorno esperado tende a ser menor; por isso as estratégias de risk parity costumam usar *alavancagem* para trazer a volatilidade ao nível desejado, o que acrescenta risco de funding e de liquidez.

=== Limites do método

As contribuições ao risco dependem das volatilidades e correlações *estimadas*, instáveis exatamente nas crises, quando as correlações sobem e a diversificação some. Um portfólio balanceado por risco com correlação zero pode deixar de ser balanceado quando a correlação entre ações e títulos sobe, como em períodos de alta de juros e inflação. Por isso a prática complementa o método com testes de estresse e limites de concentração por fator (juros, inflação, crescimento, câmbio), não só por classe de ativo.

== Black-Litterman: Combinando o Mercado com Opiniões

=== O problema da otimização ingênua

O otimizador de média-variância é muito sensível aos retornos esperados: pequenas mudanças produzem carteiras extremas e instáveis. O modelo de *Black-Litterman* parte dos *retornos de equilíbrio implícitos nos pesos de mercado* e os ajusta por *opiniões* do gestor, cada uma com um grau de confiança. Os retornos de equilíbrio (excessos sobre a taxa livre de risco) são $ Pi = delta Sigma w $, em que $delta$ é a aversão ao risco do mercado, $Sigma$ a matriz de covariância e $w$ os pesos de mercado. Com opiniões expressas por $P$ (quais ativos) e $Q$ (retornos relativos esperados) e uma matriz de incerteza $Omega$, o retorno ajustado é $ mu = Pi + tau Sigma P^T (tau P Sigma P^T + Omega)^(-1) (Q - P Pi) $, em que $tau$ é um parâmetro de escala da incerteza do equilíbrio.

=== Exemplo com duas classes

Ações com volatilidade de 20% e renda fixa de 8%, correlação de 0,30, pesos de mercado de 60% e 40% e $delta = 2,5$. Os retornos de equilíbrio são de *6,48%* para ações e *1,36%* para renda fixa (excessos): as ações rendem 5,12 pontos percentuais a mais que a renda fixa. Considere a opinião "as ações superam a renda fixa em apenas 2 pontos percentuais" (visão cautelosa) com $tau = 0,05$ e $Omega = tau P Sigma P^T$ (confiança moderada). Os retornos ajustados são de *4,99%* para ações e *1,43%* para renda fixa, e a carteira ótima sem restrições passa a *43% em ações e 57% em renda fixa*, em vez de 60/40. Com a opinião oposta, "as ações superam a renda fixa em 8 pontos percentuais", os retornos ajustados ficam em *7,86%* e *1,30%*, e a carteira vai a *75,7% em ações e 24,3% em renda fixa*. A carteira só se afasta do mercado na direção e na intensidade das opiniões, em proporção à confiança nelas, e volta aos pesos de mercado sem opinião.

=== Limites

O resultado depende de $delta$, $tau$, $Omega$ e da qualidade das estimativas de $Sigma$; o modelo organiza as opiniões, mas *não* as torna corretas. Na prática, usa-se com restrições (sem vendas a descoberto, limites por classe) e com testes de estresse. Os parâmetros e os números do exemplo são ilustrativos.

== Exercícios Complementares: Risk Parity

1. Duas classes têm volatilidades de 15% e 5% e correlação zero. Quais os pesos de risk parity e a volatilidade da carteira? *Resposta:* pesos inversos às volatilidades: *25% e 75%*; volatilidade $= sqrt((0,25 times 0,15)^2 + (0,75 times 0,05)^2) = 5,3%$, com 50% do risco em cada classe.

== Alocação ao Longo da Vida, Núcleo-Satélite e Rebalanceamento por Bandas

=== Glide path: reduzir risco com a idade

O *capital humano* (o valor presente da renda futura do trabalho) é grande no início da vida e diminui com o tempo; por isso, em geral, o investidor mais jovem pode assumir mais risco financeiro e o mais velho, menos. A *trajetória de alocação* (*glide path*) reduz gradualmente a renda variável: a *regra prática* "100 menos a idade" sugeriria 75% em ações aos 25 anos, 65% aos 35, 55% aos 45, 45% aos 55 e 35% aos 65. É um *ponto de partida didático*, não uma recomendação: a decisão correta depende de *tolerância ao risco*, *estabilidade da renda*, *patrimônio*, *metas e prazos* e de seguros, e fundos de *data-alvo* aplicam trajetórias desse tipo.

=== Núcleo-satélite

A estratégia *núcleo-satélite* mantém a maior parte da carteira (*núcleo*) em investimentos baratos e diversificados (ETFs, fundos de índice, títulos públicos) e uma parte pequena (*satélites*, por exemplo 10% a 20%) em apostas ativas, temas ou ativos específicos. Ela limita o risco de erro da gestão ativa e os custos, e cada satélite precisa ter uma *tese* e um *limite de perda*.

=== Rebalanceamento por bandas e seu custo

Rebalancear com *calendário* (anual, por exemplo) é simples; o rebalanceamento por *bandas* só age quando uma classe se afasta do alvo mais do que uma tolerância (por exemplo, ±5 pontos percentuais), o que reduz o número de operações. Considere uma carteira de R\$ 1.000.000 em 60% ações e 40% renda fixa. Se as ações sobem 30% e a renda fixa fica parada, a carteira vale R\$ 1.200.000, com *65%* em ações: a volatilidade (com volatilidades de 20% e 5% e correlação de 0,2) sobe de *12,6%* para *13,5%*. Rebalancear para 60% exige vender R\$ 60.000 de ações. Se metade desse valor for ganho, o imposto a 15% é de $60.000 times 50% times 15% = "R\$" 4.500$, isto é, *0,375% da carteira* (R\$ 4.500 sobre R\$ 1.200.000). O custo do rebalanceamento (impostos e taxas) deve ser comparado com o benefício de manter o *risco alvo*; usar *novos aportes* e *resgates* para rebalancear (comprando a classe abaixo do alvo) reduz ou elimina o custo tributário. As regras de tributação dependem do produto e da legislação vigente.

== Fronteira Eficiente com Três Ativos: Mínima Variância e Carteira Tangente

=== Os dados

Três classes de ativos, com retornos esperados, volatilidades e correlações hipotéticas, e taxa livre de risco de 10,5%:

#tabela(
  columns: (1.6fr, auto, auto, auto),
  header: ([Ativo], [Retorno esperado], [Volatilidade], [Índice de Sharpe]),
  [Ações], [14,0%], [25%], [0,14],
  [Renda fixa prefixada], [11,5%], [8%], [0,13],
  [Ouro], [12,0%], [18%], [0,08],
)

Correlações: ações e renda fixa 0,15, ações e ouro 0,05, renda fixa e ouro 0,10.

=== Mínima variância e carteira tangente

A carteira de *mínima variância* (sem restrição de vendas a descoberto) tem pesos $w = Sigma^(-1) 1 / (1^T Sigma^(-1) 1)$: *Ações 4,5%, Renda fixa prefixada 82,2%, Ouro 13,3%*, com retorno esperado de 11,68% e volatilidade de 7,48%. A *carteira tangente* (máximo índice de Sharpe) tem pesos proporcionais a $Sigma^(-1) (mu - r_f)$, normalizados: *Ações 23,1%, Renda fixa prefixada 59,2%, Ouro 17,7%*, com retorno de 12,16%, volatilidade de 8,88% e *Sharpe de 0,19*, acima do melhor ativo isolado (0,14). A diversificação, portanto, aumenta o retorno por unidade de risco.

=== Cuidados

Os pesos são *muito sensíveis* aos retornos esperados e às correlações: uma pequena mudança no retorno esperado do ouro ou das ações altera bastante a carteira tangente, e a solução sem restrições pode sugerir *posições vendidas* ou concentradas. Na prática, usam-se *restrições* (limites por classe), *estimativas robustas* e modelos como o de Black-Litterman visto antes neste capítulo. Os números são ilustrativos.

== Aportes Periódicos Versus Aporte Único: a Matemática do Preço Médio

=== O preço médio de aportes iguais

Quem investe um *valor fixo* a cada período compra *mais cotas quando o preço cai* e menos quando sobe. Considere cinco aportes de R\$ 1.000, com os preços abaixo:

#tabela(
  columns: (auto, auto, auto),
  header: ([Mês], [Preço], [Cotas compradas]),
  [1], [R\$ 10,00], [100,0],
  [2], [R\$ 8,00], [125,0],
  [3], [R\$ 12,00], [83,3],
  [4], [R\$ 9,00], [111,1],
  [5], [R\$ 11,00], [90,9],
)

Foram investidos R\$ 5.000 e compradas 510,4 cotas, a um *preço médio de R\$ 9,80*, menor que a *média aritmética dos preços* (R\$ 10,00). O preço médio de aportes iguais é a *média harmônica* dos preços, sempre menor ou igual à aritmética: $ "PM" = n / (sum 1/p_i) $. Se o preço final for R\$ 11, o aporte periódico tem retorno de *12,3%*, contra *10,0%* de quem investiu tudo no primeiro mês a R\$ 10.

=== Quando o aporte único vence (e quando perde)

Em uma trajetória de *queda contínua* (R\$ 10, 9, 8, 7 e 6), o preço médio dos aportes periódicos é de R\$ 7,74 e o resultado final é de *-22,5%*, melhor que os *-40,0%* do aporte único no primeiro mês; em uma *alta contínua*, o aporte único, por estar investido desde o início, tende a vencer. Como o mercado, em média, *sobe com o tempo*, a evidência empírica é de que o aporte único supera o periódico na maior parte das vezes, em uma comparação do mesmo capital. O *aporte periódico* vale como *disciplina*: ele elimina a decisão de "quando entrar", acompanha a *renda* (quem recebe todo mês aplica todo mês) e reduz o arrependimento de investir tudo antes de uma queda. Os números são ilustrativos.

== Estudo de Caso Resolvido: O Valor do Rebalanceamento

*Situação.* Um investidor monta, em 1º de janeiro, uma carteira de *R\$ 100* com *60% em ações* e *40% em renda fixa*. Nos três anos seguintes, as ações rendem *+30%*, *−20%* e *+10%* e a renda fixa rende *5%*, *8%* e *10%* (valores hipotéticos). Ele compara duas políticas: *não rebalancear* e *rebalancear no fim de cada ano para 60/40*.

*Passo 1 — Sem rebalanceamento.* Ano 1: ações $60 times 1,30 = 78$; renda fixa $40 times 1,05 = 42$; total $120$; peso em ações $65\%$. Ano 2: ações $78 times 0,80 = 62,4$; renda fixa $42 times 1,08 = 45,36$; total $107,76$. Ano 3: ações $62,4 times 1,10 = 68,64$; renda fixa $45,36 times 1,10 = 49,90$; total $118,54$; peso final em ações de $57,9\%$.

*Passo 2 — Com rebalanceamento anual.* Ano 1: total 120, rebalanceado para 72 em ações e 48 em renda fixa. Ano 2: $72 times 0,80 + 48 times 1,08 = 57,6 + 51,84 = 109,44$; rebalanceado para 65,66 e 43,78. Ano 3: $65,66 times 1,10 + 43,78 times 1,10 = 72,23 + 48,15 = 120,38$.

*Passo 3 — Resultado.* Com rebalanceamento, a carteira termina em *R\$ 120,38* (retorno acumulado de 20,4%) contra *R\$ 118,54* (18,5%) sem rebalancear: *ganho de R\$ 1,85*. O efeito vem de *vender ações após a alta* (ano 1) e *comprá-las após a queda* (ano 2). Em um mercado só em tendência de alta, o rebalanceamento reduziria o retorno (vende o que sobe); seu benefício principal é o *controle de risco*: o peso em ações não se afasta do alvo.

*Passo 4 — Custos e tributos.* Rebalancear vendendo ações com lucro gera imposto (15%, respeitada a isenção de vendas até R\$ 20 mil em ações); em carteiras tributadas, é preferível rebalancear com *novos aportes e proventos*, ou dentro de veículos sem tributação periódica (como previdência ou fundos de ações, que só tributam no resgate). Há também custos de corretagem e spread.

*Conclusão.* O rebalanceamento é uma *disciplina de risco* com efeito de retorno que depende do regime de mercado; a regra deve ser definida antes (calendário ou limiar) e aplicada de forma mecânica, para evitar decisões emocionais.

== Resumo e Leituras Recomendadas

#checklist[
  - O risco de carteira depende das correlações; a diversificação reduz o risco específico, não o sistemático.
  - Mínima variância e carteira tangente (maior Sharpe) estão na fronteira eficiente; a CAL combina o ativo livre de risco com a tangente.
  - CAPM, alfa, Sharpe, Treynor, Sortino, IR e drawdown avaliam o desempenho; TWR avalia o gestor e MWR avalia o investidor.
  - Alocação estratégica por perfil e horizonte explica a maior parte dos resultados; rebalanceie por calendário ou limiar.
  - Cuidado com estimativas instáveis, correlações em crises e custos.
]

*Leituras recomendadas*
- MARKOWITZ, Harry. "Portfolio Selection". _Journal of Finance_ (1952).
- BODIE, Zvi; KANE, Alex; MARCUS, Alan. _Investments_. McGraw-Hill.
- SHARPE, William. "Capital Asset Prices" (1964).
- BERNSTEIN, William. _The Intelligent Asset Allocator_. McGraw-Hill.
- ELLIS, Charles. _Winning the Loser's Game_. McGraw-Hill.
- Portais: CVM (suitability), ANBIMA e CFA Institute.
