= Finanças Corporativas e Mercado de Capitais

#objetivos(
  [Explicar as três decisões da firma (investir, financiar e distribuir) e como se combinam para criar valor.],
  [Calcular WACC, o efeito da alavancagem e o valor com escudo fiscal; avaliar projetos por VPL, TIR, TIR modificada e índice de lucratividade.],
  [Descrever ofertas públicas (IPO, follow-on), fusões e aquisições, LBO, private equity e dívida estruturada.],
  [Analisar política de dividendos e recompras e interpretar covenants e riscos de endividamento.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Normas, práticas de mercado e casos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Percentuais de custos de ofertas e prêmios são ilustrativos.
]

== Contexto e Conceitos

=== O que é e para que existe

*Finanças corporativas* estudam como as empresas decidem *onde investir* (orçamento de capital), *como financiar* esses investimentos (estrutura de capital) e *quanto distribuir* aos acionistas (política de dividendos), com o objetivo de *maximizar o valor da empresa*. As três decisões se interligam: um projeto só deve ser aceito se criar valor acima do custo de capital; a forma de financiá-lo altera o custo e o risco; e o que sobra é distribuído ou reinvestido. O *mercado de capitais* é o canal para captar recursos (ações e dívida) e para o controle societário (fusões e aquisições).

=== Como surgiu

A teoria moderna nasceu com *Modigliani e Miller* (1958), que mostraram, em mercados perfeitos, a irrelevância da estrutura de capital; seguiram-se as correções por impostos (1963), a teoria do *trade-off*, a da *hierarquia de financiamento* (_pecking order_, Myers e Majluf, 1984) e a da *agência* (Jensen e Meckling, 1976). O Brasil modernizou o mercado de capitais com a *Lei 6.404/1976*, a CVM, o *Novo Mercado* (2000) e a *Resolução CVM 160* (ofertas públicas).

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Orçamento de capital], [Seleção de projetos de investimento],
  [Estrutura de capital], [Proporção entre capital próprio e de terceiros],
  [Custo de capital (WACC)], [Retorno mínimo exigido pelos financiadores],
  [Escudo fiscal], [Economia de imposto por dedutibilidade dos juros],
  [Alavancagem financeira e operacional], [Efeito da dívida e dos custos fixos sobre o retorno e o risco],
  [Payout], [Parcela do lucro distribuída],
  [Dividendos, JCP e recompra], [Formas de devolver caixa aos acionistas],
  [IPO, follow-on e rito automático], [Oferta inicial, oferta subsequente e oferta a investidores profissionais],
  [Bookbuilding e lote suplementar (green shoe)], [Coleta de intenções de compra e opção para estabilização do preço],
  [Lock-up], [Período em que acionistas ficam proibidos de vender],
  [Fusão, incorporação, cisão e OPA], [Reorganizações e oferta pública de aquisição],
  [Prêmio de controle e sinergia], [Valor extra pago pelo controle; ganhos da combinação],
  [LBO], [Aquisição alavancada, financiada em grande parte por dívida],
  [Private equity e venture capital], [Capital para empresas fechadas maduras ou em estágio inicial],
  [Covenant], [Cláusula de proteção ao credor],
  [Project finance e SPE], [Financiamento de projeto por sociedade de propósito específico],
  [Securitização], [Transformação de recebíveis em títulos],
)

== Mecânica Detalhada

=== Orçamento de capital

A empresa gera uma lista de oportunidades, projeta *fluxos de caixa incrementais* (após impostos, incluindo capital de giro, capex e valor residual), escolhe a taxa de desconto de acordo com o *risco do projeto* (e não só da empresa), aplica os critérios (VPL, TIR, TIR modificada, índice de lucratividade, payback) e executa análises de *sensibilidade e cenários*. Opções reais (de adiar, expandir ou abandonar) agregam valor em projetos com incerteza.

=== Estrutura de capital

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Teoria], [Ideia], [Implicação]),
  [Modigliani-Miller (sem impostos)], [Em mercados perfeitos, a estrutura de capital não altera o valor], [O valor vem dos ativos, não da forma de financiar],
  [MM com impostos], [Os juros reduzem o imposto: $V_L = V_U + t D$], [Dívida cria valor via escudo fiscal],
  [Trade-off], [Pesa o escudo fiscal contra os custos de dificuldades financeiras], [Existe um nível "ótimo" de dívida],
  [Hierarquia (pecking order)], [Prefere lucros retidos, depois dívida, depois ações novas], [Emissão de ações sinaliza má notícia],
  [Agência], [Conflitos entre acionistas, credores e gestores], [Dívida disciplina gestores; excesso gera risco],
)

=== Política de dividendos e recompras

A empresa pode *distribuir* (dividendos, JCP), *recomprar ações* ou *reter* os lucros. Em termos teóricos (MM), sob mercados perfeitos, a política é irrelevante; na prática, há *impostos* (a tributação de proventos e ganhos de capital), *sinalização* (aumentos de dividendos sinalizam confiança), *clientelas* (investidores de renda preferem dividendos) e *restrições* (covenants e necessidade de caixa). No Brasil, a lei das S.A. prevê dividendo obrigatório (a parcela fixada no estatuto; se o estatuto for omisso, 50% do lucro líquido ajustado, e, quando a assembleia introduz a regra, o piso é de 25%, conforme o art. 202), e o JCP é dedutível dentro de limites.

=== Ofertas públicas e IPO

#tabela(
  columns: (auto, 1.7fr),
  header: ([Etapa], [O que acontece]),
  [1. Preparação], [Contratação do coordenador líder e assessores; adequação de governança e demonstrações],
  [2. Due diligence], [Análise jurídica, contábil e financeira; redação do prospecto],
  [3. Registro], [Pedido de registro de emissor e de oferta à CVM; listagem na B3],
  [4. Roadshow e bookbuilding], [Apresentações a investidores; coleta de intenções para definir o preço],
  [5. Precificação e alocação], [Fixação do preço e distribuição das ações],
  [6. Liquidação e estabilização], [Liquidação financeira; lote suplementar (até 15% da quantidade inicialmente ofertada, conforme a Resolução CVM 160, lida no texto consolidado da CVM) para estabilizar o preço],
  [7. Pós-oferta], [Período de silêncio, divulgação de resultados e fim do lock-up],
)

*Primária:* a empresa emite novas ações e recebe os recursos; *secundária:* acionistas vendem; *mista:* ambas. O *follow-on* é uma nova oferta da companhia já listada. Ofertas destinadas só a *investidores profissionais* podem seguir o *rito de registro automático* da Resolução CVM 160, que substituiu o antigo regime de esforços restritos (ICVM 476). Custos típicos incluem comissões dos coordenadores (uma porcentagem do volume), taxas de registro e despesas com assessores.

=== Fusões, aquisições e reorganizações

- *Fusão:* duas empresas se unem em uma nova. *Incorporação:* uma empresa absorve outra. *Cisão:* divisão de uma empresa. *Compra de controle:* aquisição de participação majoritária.
- *OPA:* oferta pública para todos os acionistas, nos casos de aquisição de controle, saída do mercado e outros previstos em lei ou estatuto.
- *Valuation de M&A:* FCD, múltiplos de empresas comparáveis e de transações, com *prêmio de controle* e *sinergias* (redução de custos, ganhos de escala e receitas adicionais).
- *LBO:* o comprador usa dívida para financiar a maior parte da aquisição, pagando-a com o caixa da própria empresa.
- *Private equity e venture capital:* gestores levantam fundos para comprar participações; o _venture capital_ foca em startups (semente, séries A, B, C...), e a saída (_exit_) se dá por IPO ou venda estratégica.

=== Dívida corporativa e estruturas financeiras

- *Debêntures:* título de dívida com escritura, agente fiduciário e covenants.
- *Covenants financeiros:* por exemplo, dívida líquida/EBITDA máxima de 3,0x e cobertura de juros mínima; o descumprimento pode levar ao vencimento antecipado.
- *Garantias:* reais (bens, recebíveis) ou fidejussórias (aval, fiança).
- *Project finance:* a SPE capta dívida paga pelos fluxos do próprio projeto, com garantias contratuais e _non-recourse_ ou _limited recourse_.
- *Securitização:* recebíveis viram CRI, CRA ou cotas de FIDC.
- *Hedge:* derivativos para proteger dívida em moeda estrangeira ou a taxas variáveis.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Sociedades por ações e dividendo mínimo], [Lei 6.404/1976],
  [JCP], [Lei 9.249/1995],
  [Ofertas públicas de distribuição], [Resolução CVM 160],
  [OPA], [Lei 6.404/1976 e resoluções da CVM],
  [Segmentos de listagem], [Regulamentos da B3],
  [Debêntures], [Lei 6.404/1976 e normas da CVM],
  [Recuperação judicial e falência], [Lei 11.101/2005],
)

== Matemática das Finanças Corporativas

=== Alavancagem financeira e ROE

Seja $"ROIC"$ o retorno sobre o capital investido (antes do custo da dívida), $k_d (1 - t)$ o custo da dívida líquido de impostos e $D / E$ a razão dívida/capital próprio. O ROE é
$ "ROE" = "ROIC" + ("ROIC" - k_d (1 - t)) times D / E $
Com ROIC de 14%, $k_d (1 - t) = 7,92\%$ e $D / E = 0,5$: $"ROE" = 14\% + 6,08\% times 0,5 = 17,04\%$. Se o ROIC cair para 6%, o ROE será de $6\% + (6\% - 7,92\%) times 0,5 = 5,04\%$: a alavancagem amplia retornos *e* perdas.

=== Modigliani-Miller e o escudo fiscal

Sem custos de dificuldades, $V_L = V_U + t D$. Com $V_U = 1.000$, dívida $D = 400$ e $t = 34\%$: escudo fiscal de $0,34 times 400 = 136$ e $V_L = 1.136$; o capital próprio vale $1.136 - 400 = 736$. O custo do capital próprio alavancado é $k_e = k_(e U) + (k_(e U) - k_d)(1 - t) D / E$. Com $k_(e U) = 12\%$ e $k_d = 10\%$: $k_e = 12\% + 2\% times 0,66 times 400 / 736 = 12,72\%$ e $"WACC" = 0,648 times 12,72\% + 0,352 times 10\% times 0,66 = 10,56\%$, *menor* que os 12% da empresa sem dívida: o efeito do escudo.

=== Critérios de investimento

$ "VPL" = sum_(t=0)^n F_t / (1 + k)^t #h(2em) "IL" = "VP dos fluxos futuros" / "Investimento" #h(2em) "TIRM": #h(0.5em) (("VF dos fluxos positivos" / "VP dos negativos"))^(1 / n) - 1 $
Projeto com investimento de R\$ 1.000 e fluxos de R\$ 400 por 4 anos, a 10%: $"VPL" = 400 times 3,1699 - 1.000 = 267,95$; $"IL" = 1.267,95 / 1.000 = 1,27$; TIR $= 21,86\%$; payback simples $= 2,5$ anos; payback descontado $approx 3,0$ anos (o acumulado descontado chega a R\$ 994,7 no ano 3 e R\$ 1.267,9 no ano 4); TIRM (reinvestimento a 10%) $= 16,73\%$, mais realista que a TIR, que supõe reinvestimento a 21,86%.

=== Projetos com vidas diferentes: valor anual equivalente

Para comparar projetos de vidas diferentes, use o *valor anual equivalente* (VAE): $"VAE" = "VPL" / a_(n, k)$ com $a_(n,k) = (1 - (1 + k)^(-n)) / k$. Projeto A (3 anos): VPL de 100; $a_(3;10\%) = 2,4869$; VAE $= 40,21$. Projeto B (5 anos): VPL de 140; $a_(5;10\%) = 3,7908$; VAE $= 36,93$. *O projeto A é melhor* por unidade de tempo, apesar do VPL menor.

=== Valor em M&A: sinergia e prêmio

O valor criado para o comprador é $"VPL"_("aquisição") = "Sinergias" - "Prêmio"$. Empresa-alvo vale R\$ 1.000 isolada; sinergias valem R\$ 150: o comprador só cria valor se pagar menos de R\$ 1.150. Se pagar R\$ 1.100 (prêmio de R\$ 100): VPL de $+50$; se pagar R\$ 1.200 (prêmio de R\$ 200): $-50$.

=== LBO: retorno do acionista

Compra por EV de R\$ 1.000 com *dívida de R\$ 600* e *capital próprio de R\$ 400*. Em 5 anos, EBITDA cresce de 150 para 200 e a saída é a 7x: EV de R\$ 1.400; dívida amortizada a R\$ 300; capital próprio na saída de R\$ 1.100. *Múltiplo do capital:* $1.100 / 400 = 2,75$x; TIR $= 2,75^(1 / 5) - 1 = 22,4\%$. A TIR vem de crescimento do EBITDA, redução da dívida e expansão do múltiplo.

=== Recompra de ações

Lucro de R\$ 100 milhões e 50 milhões de ações: LPA $= 2,00$. Recompra de 10 milhões de ações a R\$ 25 (gasto de R\$ 250 milhões): 40 milhões de ações e LPA $= 2,50$ (se o lucro não mudar). O efeito é contábil; o valor da empresa cai pelo caixa gasto. Recompra cria valor se o preço de compra for *inferior ao valor intrínseco*.

=== Custo de uma oferta

Oferta primária de R\$ 1.000 milhões com comissão total de 4% e despesas: os recursos líquidos são de cerca de R\$ 960 milhões; um lote suplementar de 15% (R\$ 150 milhões) pode ser exercido se a demanda for forte. O *desconto de estreia* (_underpricing_) é o ganho no primeiro dia: um custo implícito para os acionistas vendedores.

== Exemplos Graduados

=== Nível 1 — Calculando um projeto

Investimento de R\$ 1.000 e fluxos de R\$ 400 por 4 anos, custo de capital de 10%: VPL de R\$ 267,95, TIR de 21,86%, índice de lucratividade de 1,27: *aceite*.

=== Nível 2 — WACC e alavancagem

Estrutura com 60% de capital próprio (17,2%) e 40% de dívida (12%, IR de 34%): WACC $= 0,6 times 17,2\% + 0,4 times 7,92\% = 13,49\%$. O mesmo projeto, com retorno de 13%, é rejeitado pelo critério; a 14%, aprovado. Se a dívida crescer para 60%, o WACC cai inicialmente (escudo fiscal), mas, com o risco de dificuldades financeiras, $k_e$ e $k_d$ sobem, e há um ponto ótimo.

=== Nível 3 — Dividendos, recompra e covenants

Uma empresa gera lucro de R\$ 100, retém 50% e investe a 14% (acima do custo de capital): crescimento sustentável $= "ROE" times "retenção"$. Se não houver projetos com retorno acima do custo, distribuir é melhor. Sobre covenants: dívida líquida de R\$ 290 e EBITDA de R\$ 200 dão 1,45x (limite de 3,0x: confortável); se o EBITDA cair para R\$ 90, a razão vai a 3,2x, *violando* o covenant, o que pode antecipar o vencimento da dívida.

=== Nível 4 — IPO, LBO e M&A

*IPO:* oferta de R\$ 1 bilhão a R\$ 20 por ação (50 milhões de ações), comissão de 4% e lote suplementar de 15%; no primeiro dia, a ação sobe 20% (desconto de estreia). *LBO:* a TIR de 22,4% exige crescimento operacional; se o múltiplo de saída fosse 6x (EV de R\$ 1.200 e capital próprio de R\$ 900), o retorno cairia para $(900 / 400)^(1 / 5) - 1 = 17,6\%$. *M&A:* uma compra a R\$ 1.200 com sinergias de R\$ 150 destrói R\$ 50 de valor do comprador, ainda que "pareça estratégica".

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, anos 1980 — LBOs], [Aquisições alavancadas como a da RJR Nabisco criaram a imagem de "predadores corporativos"], [Alavancagem exige fluxos estáveis; excesso leva à falência],
  [Mundo, 2000 — AOL e Time Warner], [Fusão sem integração gerou grandes baixas contábeis (impairment)], [Sinergias prometidas muitas vezes não se concretizam],
  [Brasil, 2000 — Novo Mercado], [Criação do segmento para melhorar a governança e atrair investidores], [Governança reduz o custo de capital],
  [Brasil, 2007 e 2020–2021 — Ondas de IPOs], [Dezenas de empresas abriram o capital; muitas caíram bem mais da metade depois], [Preço de entrada e qualidade importam],
  [Brasil, 2017 — JBS e J&F], [A colaboração premiada dos controladores e o acordo de leniência da J&F derrubaram as ações e levaram à venda de empresas do grupo], [Governança e risco regulatório afetam o valor],
  [Mundo, 2008 — Lehman], [Alavancagem de mais de 30 vezes e descasamento causaram a quebra], [Alavancagem excessiva destrói valor],
  [Brasil, 2023 — Americanas], [Fraude contábil e dívida elevada levaram à recuperação judicial], [Covenants e transparência],
  [Mundo, 2021 — SPACs], [Onda de empresas de aquisição com propósito específico, com muitos resultados fracos], [Modas de mercado exigem análise independente],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Usar Cada Alternativa

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Fonte de recursos], [Vantagem], [Custo e risco], [Quando usar]),
  [Lucros retidos], [Sem diluição; sem custo explícito], [Custo de oportunidade; limitada], [Empresas com bons projetos],
  [Dívida bancária], [Rápida; confidencial], [Juros, covenants, garantias], [Capital de giro e projetos conhecidos],
  [Debêntures], [Prazos e volumes maiores], [Custo de emissão; exposição pública], [Empresas maduras e rating decente],
  [Ações (IPO e follow-on)], [Capital permanente; sem vencimento], [Diluição; custo regulatório; exposição], [Crescimento com grandes necessidades],
  [Private equity e venture capital], [Capital e governança; empresas fechadas], [Perda de controle; saída exigida], [Empresas em expansão sem acesso a bolsa],
  [Project finance], [Isola o risco do projeto], [Estruturação complexa e custosa], [Infraestrutura e grandes projetos],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Distribuição], [Vantagem], [Desvantagem]),
  [Dividendos], [Renda previsível ao acionista], [Compromisso percebido; tributação conforme a lei],
  [JCP], [Dedutível para a empresa], [Retenção de IR na fonte; limites],
  [Recompra], [Flexível; aumenta a participação], [Pode destruir valor se feita a preço elevado],
  [Retenção], [Financia crescimento], [Só faz sentido com retorno acima do custo de capital],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Usar o WACC da empresa para projetos com risco muito diferente.
2. Ignorar capital de giro, impostos e valor residual nos fluxos.
3. Usar TIR para escolher entre projetos mutuamente exclusivos de escalas diferentes.
4. Achar que dívida é sempre melhor por ser mais barata.
5. Pagar prêmio de controle maior que as sinergias reais.
6. Recomprar ações a qualquer preço.
7. Ignorar covenants e cláusulas de vencimento antecipado.
8. Acreditar em "sinergias" sem plano e prazo.

*Casos-limite*
- *Fluxos com múltiplas TIRs:* use o VPL ou a TIRM.
- *Racionamento de capital:* use o índice de lucratividade para ranquear.
- *Opção de abandono ou expansão:* o VPL tradicional subestima o valor de projetos flexíveis.
- *Empresas fechadas:* sem preço de mercado, o custo de capital é estimado por comparáveis.
- *Estrutura de capital em empresas reguladas:* a regulação define remuneração e alavancagem.
- *Distress:* o valor do capital próprio pode ter valor de opção mesmo com patrimônio negativo.

== Exercícios

*Nível 1 — Básico*
1. Projeto de R\$ 1.000 com fluxos de R\$ 400 por 4 anos, a 10%: calcule o VPL e a decisão.
2. Qual o índice de lucratividade do projeto da questão 1?
3. O que é escudo fiscal?
4. Defina payout e dê um exemplo.
5. Diferencie oferta primária e secundária.
6. O que é um LBO?
7. O que é lock-up?
8. Qual o dividendo obrigatório da Lei das S.A. quando o estatuto é omisso, e qual o piso quando a assembleia introduz a regra?

*Nível 2 — Intermediário*
9. Calcule o WACC: capital próprio de 60% a 17,2%, dívida de 40% a 12% e IR de 34%.
10. ROIC de 14%, custo da dívida líquido de 7,92% e $D / E = 0,5$: ROE.
11. Com $V_U = 1.000$, $D = 400$ e $t = 34\%$: valor da empresa alavancada e do capital próprio.
12. Calcule o VAE dos projetos A (VPL de 100, 3 anos) e B (VPL de 140, 5 anos) a 10%.
13. Valor da aquisição: alvo vale 1.000, sinergias de 150; preço de 1.100: VPL do comprador.
14. Recompra: lucro de 100, 50 milhões de ações, recompra de 10 milhões. Novo LPA.
15. LBO: EV de entrada de 1.000, dívida de 600, saída com EV de 1.400 e dívida de 300. Múltiplo e TIR do capital próprio.
16. Covenant de dívida líquida/EBITDA de 3,0x: dívida líquida de 290 e EBITDA de 90. Há violação?

*Nível 3 — Avançado*
17. Calcule a TIR e a TIRM do projeto da questão 1 (reinvestimento a 10%).
18. Mostre que $V_L = V_U + t D$ no caso de dívida perpétua.
19. No LBO da questão 15, qual a TIR se o múltiplo de saída for 6x?
20. Discuta o trade-off entre escudo fiscal e custo de dificuldades financeiras.
21. Por que o prêmio de controle pode destruir valor para o comprador?
22. Explique a hierarquia de financiamento (pecking order).

== Gabarito Comentado

*Nível 1*
1. $"VPL" = 400 times 3,1699 - 1.000 = "R\$" 267,95$: *aceite*.
2. $1.267,95 / 1.000 = 1,27$.
3. Economia de imposto pela dedução dos juros: $t times D$.
4. Parcela do lucro distribuída: lucro de R\$ 100 e dividendos de R\$ 50 dão payout de 50%.
5. *Primária:* a empresa emite e capta; *secundária:* acionistas vendem.
6. Aquisição financiada majoritariamente por dívida, paga pelo caixa da própria empresa.
7. Período em que acionistas ficam proibidos de vender após a oferta.
8. Se o estatuto é omisso, *50%* do lucro líquido ajustado (art. 202 da Lei 6.404/1976); se a assembleia introduz a regra, o piso é de *25%*; muitos estatutos fixam 25%. A lei admite não pagar no exercício em que o dividendo for incompatível com a situação financeira, com parecer do conselho fiscal.

*Nível 2*
9. $0,6 times 17,2\% + 0,4 times 12\% times 0,66 = 13,49\%$.
10. $14\% + (14\% - 7,92\%) times 0,5 = 17,04\%$.
11. $V_L = 1.000 + 136 = 1.136$; capital próprio $= 736$.
12. VAE de A: $100 / 2,4869 = 40,21$; VAE de B: $140 / 3,7908 = 36,93$; *A é melhor*.
13. $150 - 100 = +50$.
14. $100 / 40 = "R\$" 2,50$ (contra R\$ 2,00).
15. Capital na saída: $1.400 - 300 = 1.100$; múltiplo $= 2,75$x; TIR $= 2,75^(1 / 5) - 1 = 22,4\%$.
16. $290 / 90 = 3,2$x: *há violação* do limite de 3,0x.

*Nível 3*
17. TIR $= 21,86\%$; TIRM: VF dos fluxos a 10% $= 400 times (1,331 + 1,21 + 1,1 + 1) = 1.856,4$; $(1.856,4 / 1.000)^(1 / 4) - 1 = 16,73\%$.
18. Dívida perpétua $D$ com juros $r D$ gera escudo anual $t r D$; descontado a $r$: $t r D / r = t D$. Assim, $V_L = V_U + t D$.
19. EV de saída $= 6 times 200 = 1.200$; capital próprio $= 900$; TIR $= (900 / 400)^(1 / 5) - 1 = 17,6\%$.
20. O escudo fiscal reduz o custo da dívida e cria valor; mas, quanto maior a dívida, maior a probabilidade e o custo de dificuldades financeiras (perda de clientes, fornecedores, falência) e de conflitos de agência; o nível ótimo equilibra os dois.
21. Se o prêmio exceder o valor presente das sinergias realizáveis, o comprador transfere valor aos vendedores; além disso, as sinergias costumam ser superestimadas e a integração, custosa.
22. As empresas preferem financiar-se com lucros retidos (sem custo de emissão e de sinalização), depois dívida, e só por último com ações novas, porque a emissão de ações sinaliza que o preço pode estar elevado.


== Capital de Giro: Ciclos Operacional e Financeiro

=== Prazos médios e ciclo de caixa

O *capital de giro* financia a diferença de tempo entre pagar fornecedores e receber dos clientes. Três prazos medem a gestão: o *prazo médio de recebimento* $ "PMR" = "Contas a receber" / "Receita" times 360 $, o *prazo médio de estocagem* $ "PME" = "Estoques" / "CMV" times 360 $ e o *prazo médio de pagamento* $ "PMP" = "Fornecedores" / "CMV" times 360 $. O *ciclo operacional* é $"PMR" + "PME"$ e o *ciclo financeiro* (ou de caixa) é $"PMR" + "PME" - "PMP"$. Exemplo: receita de R\$ 3.600, CMV de R\$ 2.400, contas a receber de R\$ 400, estoques de R\$ 300 e fornecedores de R\$ 200 (todos em milhões). Então $"PMR" = 400/3.600 times 360 = 40$ dias, $"PME" = 300/2.400 times 360 = 45$ dias e $"PMP" = 200/2.400 times 360 = 30$ dias: ciclo operacional de *85 dias* e ciclo financeiro de *55 dias*.

=== Necessidade de capital de giro e seu custo

A *necessidade de capital de giro (NCG)* é $"Contas a receber" + "Estoques" - "Fornecedores"$, ou seja, $400 + 300 - 200 = 500$ milhões. Se esse valor for financiado a 1,5% ao mês (cerca de 19,6% ao ano), o custo anual é de cerca de $500 times 19,56% approx "R\$" 97,8$ milhões. Cada dia de ciclo financeiro tem preço: reduzir o PMR em 10 dias libera $3.600 times 10 / 360 = "R\$" 100$ milhões de caixa e economiza cerca de $100 times 19,56% approx "R\$" 19,6$ milhões por ano em juros. Por isso empresas negociam prazos com fornecedores, antecipam recebíveis (desconto de duplicatas, cessão de cartões), giram estoques mais rápido e financiam o giro com linhas adequadas.

=== Riscos da gestão agressiva

Alongar demais o prazo de pagamento prejudica fornecedores e pode elevar o custo ou limitar o crédito futuro; estoques mínimos aumentam o risco de ruptura; e financiar necessidade permanente de capital de giro com dívida de curto prazo gera *risco de refinanciamento*. A análise deve acompanhar a *qualidade* das contas a receber (inadimplência) e a *sazonalidade*. Um crescimento rápido de vendas *consome* caixa, porque o giro cresce junto: empresas lucrativas podem quebrar por falta de caixa (*overtrading*).

== Fusões e Aquisições em Números: Diluição do LPA, Caixa versus Ações

=== A pergunta da conta

Quando uma empresa compra outra, a primeira pergunta de muitos analistas é se a operação *aumenta ou diminui o lucro por ação (LPA)* da compradora. A resposta depende de *como* a compra é paga. Considere uma compradora com lucro líquido de R\$ 500 milhões, 200 milhões de ações (LPA de R\$ 2,50) e preço de R\$ 40,00 por ação (*P/L de 16,0*). Ela compra uma empresa com lucro de R\$ 120 milhões por R\$ 1.800 milhões (*P/L de 15,0*), sem sinergias.

=== Pagando com ações

Para pagar com ações, a compradora emite 45 milhões de ações novas (R\$ 1.800 milhões ÷ R\$ 40,00). O lucro combinado é de R\$ 620 milhões, dividido por 245 milhões de ações: *LPA de R\$ 2,5306*, uma variação de *1,2%*. A operação é *acretiva* porque a compradora usa ações com P/L maior (16,0) para comprar lucros com P/L menor (15,0): ela "compra lucro mais barato do que o que vende".

=== Pagando com dívida

Se pagar à vista com dívida a 12% ao ano e alíquota de 34%, o custo líquido de juros é de R\$ 1.800 × 12% × (1 − 34%) = R\$ 142,56 milhões. O lucro combinado, após juros, é de R\$ 477,44 milhões em 200 milhões de ações: *LPA de R\$ 2,3872*, variação de *-4,5%* (diluição). O motivo é que a *taxa de lucro* do alvo (6,7% do preço pago) é menor que o *custo da dívida após impostos* (7,92%). Para a operação financiada por dívida ficar neutra, seriam necessárias *sinergias após impostos de cerca de R\$ 22,56 milhões por ano*.

=== O que o LPA não diz

A acretividade do LPA *não* mede criação de valor: pagar um *prêmio alto* por um alvo pode aumentar o LPA e ainda assim destruir valor se o retorno sobre o capital investido ficar abaixo do custo de capital; e financiar com dívida mais cara que o lucro do alvo dilui o LPA mesmo em uma boa operação. O teste correto compara o *valor presente das sinergias* com o *prêmio pago* e o *risco de integração*. Os números são ilustrativos.

== Bookbuilding em Números: Como se Forma o Preço de um IPO

=== O livro de ofertas do IPO

No *bookbuilding*, os coordenadores coletam *intenções de investimento* com *preços máximos* dos investidores e constroem uma *curva de demanda*. Em uma oferta de 800 milhões de ações, as intenções de investimento (milhões de ações, com preço máximo) e a demanda *acumulada* foram:

#tabela(
  columns: (auto, auto, auto),
  header: ([Preço máximo], [Demanda no preço], [Demanda acumulada]),
  [R\$ 22,00], [100], [100],
  [R\$ 21,00], [150], [250],
  [R\$ 20,00], [250], [500],
  [R\$ 19,00], [300], [800],
  [R\$ 18,00], [200], [1.000],
  [R\$ 17,00], [150], [1.150],
)

O *preço de corte* é o *maior preço* para o qual a demanda acumulada cobre a oferta: R\$ 19,00, com demanda acumulada de 800 milhões, ou *1,00 vez* a oferta. Todos os investidores que aceitam pagar R\$ 19,00 ou mais são atendidos ao preço único de R\$ 19,00, e a *alocação* entre eles é decisão dos coordenadores (que podem privilegiar investidores de longo prazo).

=== Desconto de estreia

Se a ação fechar a R\$ 21,28 no primeiro dia, uma alta de 12% sobre o preço da oferta, a emissora e os vendedores *deixaram de captar* cerca de R\$ 1.824 milhões em relação ao preço de fechamento do primeiro dia: o *underpricing*. Ele é interpretado como *compensação* aos investidores por assumirem o risco de uma empresa nova e informação limitada, e como *incentivo* a revelar sua demanda verdadeira, mas é um *custo real* para quem vende. Um preço de corte muito alto, em contraste, arrisca um *início de negociação abaixo do preço* e a necessidade de *estabilização* (lote suplementar). Os números são ilustrativos.

== Estrutura Ótima de Capital: o WACC Mínimo em uma Tabela

=== O trade-off

Mais dívida *reduz o WACC* no início (juros são dedutíveis e a dívida é mais barata que o capital próprio), mas *aumenta o risco* do acionista (beta alavancado) e o *custo da dívida* (o credor exige spread maior). O nível de dívida que *minimiza o WACC* é a *estrutura ótima de capital*. Parâmetros hipotéticos: taxa livre de risco de 10,5%, prêmio de risco de 6,5%, beta desalavancado de 0,9 e alíquota de 34%. O beta alavancado é $beta_u (1 + (1 - t) D/E)$ e o custo da dívida sobe com a alavancagem (12% mais um spread crescente):

#tabela(
  columns: (auto, auto, auto, auto, auto),
  header: ([D/E], [Beta alavancado], [Custo do capital próprio], [Custo da dívida], [WACC]),
  [0,00], [0,90], [16,35%], [12,00%], [16,35%],
  [0,25], [1,05], [17,32%], [12,25%], [15,47%],
  [0,50], [1,20], [18,28%], [13,00%], [15,05%],
  [0,75], [1,35], [19,25%], [14,25%], [15,03%],
  [1,00], [1,49], [20,21%], [16,00%], [15,39%],
  [1,50], [1,79], [22,14%], [21,00%], [17,17%],
)

=== Leitura

O WACC é mínimo com $D/E$ de *0,75* (15,03%), e volta a subir com mais dívida: o *benefício fiscal* é compensado pelo aumento do risco de dificuldades financeiras. Na prática, a estrutura ótima é uma *faixa*, e não um ponto, e as empresas usam *alvos* de alavancagem (dívida líquida/EBITDA) conforme o setor, a *estabilidade do fluxo de caixa* e a *flexibilidade* desejada. A teoria da *hierarquia de financiamento* (usar primeiro recursos internos, depois dívida e por último ações) oferece outra visão. Os números são ilustrativos e dependem de premissas.

== Estudo de Caso Resolvido: Dívida ou Ações para Financiar um Projeto?

*Situação.* Uma empresa com lucro líquido de R\$ 100 milhões e 50 milhões de ações (LPA de R\$ 2,00; preço de R\$ 30, P/L de 15) investirá *R\$ 600 milhões* em um projeto que gerará *EBIT adicional de R\$ 120 milhões* (NOPAT de $120 times 0,66 = 79,2$). Opções: *emitir dívida* a 14% ao ano (custo após impostos de 9,24%) ou *emitir ações* a R\$ 30 (20 milhões de novas ações).

*Passo 1 — Dívida.* Juros líquidos: $600 times 14\% times 0,66 = 55,44$. Lucro líquido: $100 + 79,2 - 55,44 = 123,76$; LPA $= 123,76 / 50 = "R\$" 2,475$ (+23,8%).

*Passo 2 — Ações.* Lucro líquido: $100 + 79,2 = 179,2$; ações: $50 + 20 = 70$; LPA $= 179,2 / 70 = "R\$" 2,56$ (+28,0%).

*Passo 3 — Interpretação.* Com P/L de 15 (rendimento de lucros de 6,7%), emitir ações *dilui menos o LPA* que a dívida a 9,24%: cada real captado em ações "consome" 6,7% de lucro por ano, contra 9,24% na dívida. Isso *não* quer dizer que o capital próprio seja mais barato: o custo do capital próprio é o *retorno exigido* pelo acionista (CAPM), normalmente maior que o da dívida, e não o inverso do P/L. E falta incluir o risco: a dívida *aumenta a alavancagem* e o risco financeiro, enquanto ações diluem a participação e o controle. Se o preço caísse para R\$ 15 (P/L de 7,5), cada real em ações consumiria 13,3% de lucro, e a dívida passaria a preservar melhor o LPA.

*Passo 4 — Outros fatores.* *Escudo fiscal* da dívida (já considerado), *covenants* (a dívida/EBITDA subiria), *sinalização* (emitir ações pode sugerir que a empresa vê o preço como alto), *flexibilidade financeira* e *estrutura de capital-alvo*. O retorno do projeto (13,2% após impostos) supera o custo da dívida (9,24%), mas essa não é a comparação que decide: pelo VPL, com fluxo perpétuo, o projeto é aceitável se o WACC *do projeto* for menor que 13,2%.

*Conclusão.* A escolha depende de *preço das ações, custo da dívida, risco e controle*; compare o *WACC* e o *LPA*, mas sem ignorar o risco.

== Resumo e Leituras Recomendadas

#checklist[
  - Aceite projetos com VPL > 0 usando a taxa de risco do projeto; use VAE para vidas diferentes e IL para racionamento de capital.
  - Dívida cria valor pelo escudo fiscal ($V_L = V_U + t D$), mas aumenta o risco; o WACC mínimo equilibra os dois.
  - ROE = ROIC + (ROIC − custo da dívida líquido) × D/E: alavancagem amplia ganhos e perdas.
  - IPO: due diligence, bookbuilding, precificação, estabilização e lock-up; M&A cria valor só se sinergias > prêmio.
  - Covenants, garantias e a estrutura de dívida determinam a segurança do credor; recompra e dividendos devolvem caixa quando não há projetos melhores.
]

*Leituras recomendadas*
- BREALEY, Richard; MYERS, Stewart; ALLEN, Franklin. _Principles of Corporate Finance_. McGraw-Hill.
- ROSS, Stephen; WESTERFIELD, Randolph; JAFFE, Jeffrey. _Administração Financeira_. McGraw-Hill.
- MODIGLIANI, Franco; MILLER, Merton. "The Cost of Capital, Corporation Finance and the Theory of Investment" (1958).
- DAMODARAN, Aswath. _Finanças Corporativas_. Bookman.
- Portais: CVM (ofertas e documentos), B3 e ANBIMA.
