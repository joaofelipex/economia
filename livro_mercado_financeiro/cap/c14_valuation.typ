= Análise Fundamentalista e Valuation

#objetivos(
  [Distinguir preço de valor e conduzir uma análise qualitativa e quantitativa de uma empresa.],
  [Calcular custo de capital (CAPM, beta alavancado, WACC) e valor pelo fluxo de caixa descontado, por dividendos e por múltiplos.],
  [Interpretar P/L, P/VP, EV/EBITDA, PEG e dividend yield, e saber quando cada um é adequado.],
  [Testar a sensibilidade de um modelo, reconhecer armadilhas de valor e aplicar margem de segurança.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Casos e referências citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Modelos de valuation dependem de premissas; os números são ilustrativos e *não são recomendação de investimento*.
]

== Contexto e Conceitos

=== O que é e para que existe

A *análise fundamentalista* estima o *valor intrínseco* de um ativo a partir dos seus *fundamentos*: lucros, fluxos de caixa, risco e crescimento. O princípio central é que *preço* é o que se paga e *valor* é o que se recebe; comprar abaixo do valor, com *margem de segurança*, é o fundamento da filosofia de _value investing_. É usada por gestores, analistas de _equity research_, bancos de investimento (em fusões e ofertas) e investidores de longo prazo.

=== Como surgiu e evoluiu

*Benjamin Graham* e *David Dodd* publicaram _Security Analysis_ em 1934, após a quebra de 1929, estabelecendo o método. *John Burr Williams* (1938) propôs o valor como valor presente dos dividendos; *Gordon* (1959) deu a fórmula do crescimento constante; *Modigliani e Miller* (1958) e *Sharpe* (1964, CAPM) fundamentaram o custo de capital; *Damodaran* popularizou o FCD e as boas práticas de valuation. *Warren Buffett*, aluno de Graham, ficou associado ao investimento em empresas de qualidade com vantagens competitivas duráveis (_moat_).

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Valor intrínseco], [Valor estimado com base nos fundamentos],
  [Margem de segurança], [Desconto do preço em relação ao valor estimado],
  [Moat], [Vantagem competitiva duradoura],
  [FCFF e FCFE], [Fluxo de caixa livre da firma e do acionista],
  [WACC], [Custo médio ponderado de capital],
  [CAPM e beta], [Modelo de retorno exigido e sensibilidade ao mercado],
  [Prêmio de risco de mercado], [Retorno esperado do mercado acima da taxa livre de risco],
  [Valor terminal], [Valor após o período explícito de projeção],
  [Crescimento na perpetuidade], [Taxa de crescimento de longo prazo, limitada ao crescimento da economia],
  [EV (valor da firma)], [Valor de mercado do capital próprio mais dívida líquida],
  [Múltiplos], [P/L, P/VP, EV/EBITDA, P/FCL, entre outros],
  [PEG], [P/L dividido pelo crescimento esperado],
  [Dividend yield e payout], [Dividendos ÷ preço; dividendos ÷ lucro],
  [ROE e ROIC], [Retornos sobre o patrimônio e sobre o capital investido],
  [Valor residual (RI)], [Lucro acima do custo do capital próprio],
  [Soma das partes], [Valuation separado por unidade de negócio],
  [Armadilha de valor (value trap)], [Ação barata por razões justas],
  [Análise top-down e bottom-up], [Do macro ao setor e à empresa; da empresa ao macro],
)

== Mecânica Detalhada

=== O processo de uma análise

1. *Entender o negócio:* produtos, clientes, concorrentes, fontes de receita e custos.
2. *Avaliar a vantagem competitiva (moat):* marca, escala, custos baixos, efeito de rede, regulação, tecnologia, custos de troca.
3. *Analisar a gestão e a governança:* histórico de alocação de capital, alinhamento com minoritários, transparência, segmento de listagem.
4. *Analisar o setor e o ciclo:* regulação, concorrência, sazonalidade, sensibilidade a juros e câmbio.
5. *Analisar as demonstrações:* crescimento, margens, retorno sobre capital, endividamento, geração de caixa e qualidade dos lucros (ver o capítulo de Contabilidade).
6. *Projetar* receitas, margens, investimentos e capital de giro para um horizonte explícito.
7. *Estimar o custo de capital e o valor*, por FCD, dividendos e múltiplos.
8. *Testar cenários e sensibilidades* e comparar com o preço de mercado.
9. *Decidir com margem de segurança* e acompanhar a tese.

=== Famílias de modelos

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Modelo], [Como funciona], [Quando usar]),
  [FCD (FCFF ou FCFE)], [Valor presente dos fluxos futuros descontados ao custo de capital], [Empresas com fluxos projetáveis; método de referência],
  [Dividendos descontados (DDM)], [Valor presente dos dividendos futuros], [Empresas maduras que distribuem de forma estável],
  [Lucro residual (RI) e P/VP], [Valor contábil mais lucros acima do custo de capital], [Bancos e seguradoras],
  [Múltiplos de comparáveis], [Aplica múltiplos de pares ao negócio], [Referência rápida e avaliação relativa],
  [Múltiplos de transações], [Preços pagos em aquisições], [Fusões e aquisições],
  [Soma das partes], [Avalia cada unidade separadamente], [Conglomerados e holdings],
  [Valor patrimonial ajustado], [Ativos e passivos a valor de mercado], [Empresas em liquidação ou de ativos],
)

=== Indicadores e múltiplos

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Múltiplo], [Cálculo], [Observação]),
  [P/L], [Preço ÷ lucro por ação], [Alto: crescimento esperado ou lucro deprimido; baixo: risco ou ciclo],
  [P/VP], [Preço ÷ valor patrimonial por ação], [Útil em bancos e empresas de ativos; liga-se ao ROE],
  [EV/EBITDA], [(Valor de mercado + dívida líquida) ÷ EBITDA], [Compara empresas com estruturas de capital diferentes],
  [EV/EBIT], [EV ÷ EBIT], [Considera depreciação],
  [P/FCL (ou FCF yield)], [Preço ÷ fluxo de caixa livre por ação], [Mede o caixa que sobra],
  [Dividend yield], [Dividendos dos últimos 12 meses ÷ preço], [Sustentabilidade do payout],
  [PEG], [P/L ÷ crescimento esperado dos lucros (%)], [Ajusta o P/L pelo crescimento],
)

=== Custo de capital: do CAPM ao WACC

O *CAPM* estima o retorno exigido do acionista: $k_e = r_f + beta (r_m - r_f)$. O *beta* de uma empresa depende do setor e da alavancagem: o *beta alavancado* é maior que o *desalavancado* (_unlevered_). Pela fórmula de Hamada: $beta_L = beta_U [1 + (1 - t) D / E]$. O custo da dívida é o rendimento atual de mercado de dívida da empresa, líquido de impostos: $k_d (1 - t)$. O *WACC*: $E / (E + D) k_e + D / (E + D) k_d (1 - t)$.

=== Fluxo de caixa descontado

$ "FCFF" = "EBIT" (1 - t) + "Depreciação" - "Capex" - Delta "NCG" $
O valor da firma é a soma dos FCFF projetados descontados ao WACC mais o *valor terminal*, que pode ser calculado por crescimento na perpetuidade ($"VT" = "FCFF"_n (1 + g) / ("WACC" - g)$) ou por múltiplo de saída. O *valor do capital próprio* é o valor da firma menos a dívida líquida (e outras obrigações como minoritários); dividido pelo número de ações, dá o valor por ação.

=== Valuation de bancos e empresas financeiras

Bancos não têm FCFF utilizável (dívida é matéria-prima). Usam-se *DDM*, *P/VP justificado* e *lucro residual*. O *P/VP justificado* é $"P/VP" = ("ROE" - g) / (k_e - g)$.

=== Fontes de dados

Formulário de Referência, DFP, ITR e releases de resultados (CVM e RI das empresas); consenso de analistas; dados setoriais; relatórios de agências; Banco Central (macro) e IBGE (setoriais).

== Matemática do Valuation

=== Gordon e DDM de dois estágios

Crescimento constante: $P_0 = D_1 / (k - g)$, com $k > g$. Para uma empresa com crescimento $g_1$ por $n$ anos e depois $g_2$ para sempre:
$ P_0 = sum_(t=1)^n D_t / (1 + k)^t + (D_(n+1) / (k - g_2)) / (1 + k)^n $
Com $D_0 = 2,00$, $g_1 = 10\%$ por 3 anos, $g_2 = 4\%$ e $k = 12\%$: $D_1 = 2,20$; $D_2 = 2,42$; $D_3 = 2,662$; $D_4 = 2,768$; $P_3 = 2,768 / 0,08 = 34,61$; $P_0 = 2,20 / 1,12 + 2,42 / 1,12^2 + 2,662 / 1,12^3 + 34,61 / 1,12^3 = 30,42$.

=== Beta alavancado e WACC

Com $beta_U = 0,8$, $D / E = 0,5$ e $t = 34\%$: $beta_L = 0,8 times [1 + 0,66 times 0,5] = 1,064$. Com $r_f = 10\%$ e prêmio de 6%: $k_e = 10\% + 1,064 times 6\% = 16,38\%$. Com $k_d = 12\%$, $k_d (1 - t) = 7,92\%$, pesos de capital próprio de 66,7% e de dívida de 33,3%: $"WACC" = 0,667 times 16,38\% + 0,333 times 7,92\% = 13,56\%$.

=== FCD com sensibilidade

Fluxos livres de R\$ 100, 110 e 120 milhões nos anos 1 a 3; dívida líquida de R\$ 300 milhões; 100 milhões de ações. Com WACC de 12% e $g = 3\%$: $"VT" = 120 times 1,03 / 0,09 = 1.373,3$; valor da firma de R\$ 1.239,9; capital próprio de R\$ 939,9; *R\$ 9,40 por ação*. O valor terminal responde por 78,8% do valor da firma. A sensibilidade é grande:

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Valor por ação (R\$)], [$g = 2\%$], [$g = 3\%$], [$g = 4\%$]),
  [WACC de 11%], [9,62], [10,97], [12,71],
  [WACC de 12%], [8,34], [9,40], [10,73],
  [WACC de 13%], [7,29], [8,14], [9,19],
)

=== Valor terminal por múltiplo e crescimento implícito

Se, em vez do crescimento, usa-se um múltiplo de saída de 7,5x sobre um EBITDA de R\$ 250 milhões no ano 3, o valor terminal é de R\$ 1.875 milhões, e o valor por ação sobe para R\$ 12,97. Esse múltiplo implica um *crescimento perpétuo de $g = ("VT" times "WACC" - "FCFF"_n) / ("VT" + "FCFF"_n) = (1.875 times 0,12 - 120) / (1.875 + 120) = 5,3\%$*, provavelmente *acima* do crescimento sustentável da economia: sinal de otimismo.

=== P/VP justificado e P/L justificado

Para um banco com ROE de 16%, $k_e = 14\%$ e $g = 5\%$: $"P/VP" = (0,16 - 0,05) / (0,14 - 0,05) = 1,22$. Para uma empresa com payout de 50%, $g = 5\%$ e $k_e = 14\%$: $"P/L" = 0,5 times 1,05 / 0,09 = 5,8$. Um ROE maior que $k_e$ justifica P/VP maior que 1.

=== Lucro residual

$ "RI" = ("ROE" - k_e) times "PL" $
Com PL de R\$ 100, ROE de 16% e $k_e = 14\%$: RI $= 2$ por ano; o valor da empresa é o PL mais o valor presente dos lucros residuais.

=== PEG e valor de Graham

$"PEG" = "P/L" / g$: com P/L de 15 e crescimento esperado de 10% ao ano, PEG $= 1,5$. A *fórmula de Graham* $sqrt(22,5 times "LPA" times "VPA")$ dá um valor de referência histórico: com LPA de R\$ 3,50 e VPA de R\$ 20, R\$ 39,69.

=== Soma das partes

Uma holding com a unidade A (EBITDA de R\$ 100 milhões a 5x, R\$ 500 milhões) e a unidade B (EBITDA de R\$ 50 milhões a 6x, R\$ 300 milhões) vale R\$ 800 milhões em ativos; se a holding é negociada por R\$ 600 milhões, o *desconto de holding* é de 25%.

== Exemplos Graduados

=== Nível 1 — Múltiplos simples

Ação a R\$ 25 com LPA de R\$ 3,50, VPA de R\$ 20 e DPA de R\$ 1,75: P/L $= 7,14$; P/VP $= 1,25$; dividend yield $= 7\%$; earnings yield $= 14\%$ (inverso do P/L); payout $= 50\%$; ROE $= 17,5\%$. Compare com a taxa de juros: um earnings yield de 14% com NTN-B a 7,5% real e inflação de 5% (cerca de 12,9% nominal) é *comparável*, sem folga clara. A comparação é aproximada: o lucro das empresas tende a crescer com a inflação, enquanto o juro nominal é fixo, e por isso muitos analistas comparam o earnings yield com o juro *real*.

=== Nível 2 — EV/EBITDA

Uma empresa com valor de mercado de R\$ 1.200 milhões, dívida líquida de R\$ 300 milhões e EBITDA de R\$ 200 milhões negocia a $1.500 / 200 = 7,5$x. Se pares negociam a 6x, seria 25% mais cara; se a 9x, mais barata. É preciso comparar *crescimento, margens, risco e alavancagem*.

=== Nível 3 — FCD e margem de segurança

O FCD indica R\$ 9,40 por ação; um investidor exige *margem de segurança de 25%* e só compra abaixo de $9,40 times 0,75 = "R\$" 7,05$. Se o mercado paga R\$ 8,00, o preço está abaixo do valor central, mas acima do preço de compra desejado; se a empresa tiver WACC real de 13% (valor R\$ 8,14), a margem desaparece. *O valor não é um ponto, é uma faixa.*

=== Nível 4 — Armadilha de valor versus oportunidade

Duas empresas negociam a P/L de 4: a *A* é uma empresa cíclica de commodities no topo do ciclo (lucros no pico); a *B* tem lucros estáveis, mas foi punida por um problema pontual de governança. Em A, o P/L baixo reflete lucro *inflado* e a queda esperada: o lucro "normalizado" é metade, e o P/L normalizado é 8. Em B, o P/L baixo pode ser oportunidade, mas só se o problema for resolvido. *A mesma métrica leva a conclusões opostas.*

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, 1999–2000], [Empresas de internet negociadas a múltiplos de receita sem lucros desabaram], [Narrativa sem fluxo de caixa não sustenta preço],
  [EUA, 2001 — Enron], [Lucros e dívidas manipulados; ações foram a zero], [Qualidade dos lucros e governança],
  [Brasil, 2008], [Fortes quedas de ações cíclicas em meio à crise global], [Normalizar lucros e considerar ciclo],
  [Brasil, 2011–2015], [Empresas estatais e de commodities perderam valor com intervenção e queda de preços], [Risco regulatório e de governança afetam o valor],
  [Brasil, 2023 — Americanas], [Fraude contábil derrubou o valor da empresa em dias], [A análise precisa verificar passivos fora do balanço],
  [Mundo, 2020–2021], [Ações de crescimento subiram a múltiplos elevados e depois caíram com a alta dos juros], [Valuation é sensível à taxa de desconto],
  [Berkshire Hathaway, décadas], [Estratégia de comprar empresas de qualidade com margem de segurança], [Disciplina e horizonte longo são difíceis de manter],
)

Os resumos acima são fatos amplamente noticiados; confira dados em fontes primárias.

== Comparativos e Quando Usar Cada Método

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Método], [Vantagem], [Limite], [Melhor uso]),
  [FCD], [Rigoroso; permite cenários], [Sensível a WACC e g; premissas subjetivas], [Empresas com fluxos projetáveis],
  [DDM], [Simples], [Depende da política de dividendos], [Empresas maduras e pagadoras],
  [Múltiplos], [Rápido; reflete o mercado], [Compara só o que é comparável], [Triagem e avaliação relativa],
  [P/VP e RI], [Adequado a bancos], [Depende de contabilidade e ROE], [Instituições financeiras],
  [Soma das partes], [Revela descontos de holding], [Exige dados por unidade], [Conglomerados],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Estilo], [Procura], [Risco]),
  [Valor], [Preço abaixo do valor intrínseco], [Armadilha de valor; paciência],
  [Crescimento], [Empresas que crescem acima da média], [Pagar caro; sensibilidade a juros],
  [Qualidade (GARP)], [Crescimento a preço razoável com retornos altos], [Definir "razoável"],
  [Dividendos], [Distribuição consistente], [Cortes e armadilhas de yield],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Achar que P/L baixo significa "barato" sem analisar ciclo e qualidade.
2. Usar um único cenário e um único número de WACC e g.
3. Deixar o valor terminal dominar o resultado sem checar o crescimento implícito.
4. Comparar múltiplos de setores e perfis de risco diferentes.
5. Ignorar itens não recorrentes e a qualidade dos lucros.
6. Esquecer dívida líquida, minoritários e outras obrigações na ponte do valor da firma para o da ação.
7. Confundir valor intrínseco com preço-alvo de curto prazo.
8. Projetar crescimento acima do da economia indefinidamente.

*Casos-limite*
- *Empresas com prejuízo ou sem histórico:* P/L não existe; use múltiplos de receita, FCD de cenários e opções reais.
- *Empresas cíclicas:* normalize margens e lucros pelo ciclo.
- *Empresas com dívida elevada:* o valor do capital próprio é muito sensível ao valor da firma.
- *Holdings e controladas:* evite dupla contagem.
- *Ações PN e ON, units:* trabalhe com o valor por classe e os direitos econômicos.
- *Taxa de desconto em moeda:* use fluxos nominais com taxa nominal (ou reais com taxa real).
- *WACC menor que $g$:* o modelo de perpetuidade quebra.

== Exercícios

*Nível 1 — Básico*
1. Ação a R\$ 25, LPA de R\$ 3,50 e DPA de R\$ 1,75: P/L, dividend yield e payout.
2. Empresa com valor de mercado de R\$ 1.200 mm, dívida líquida de R\$ 300 mm e EBITDA de R\$ 200 mm: EV/EBITDA.
3. O que é margem de segurança?
4. Dividendo esperado de R\$ 2,00, $k = 14\%$ e $g = 4\%$: valor pelo Gordon.
5. CAPM com $r_f = 10\%$, $beta = 1,2$ e prêmio de 6%.
6. O que é valor terminal?
7. Qual a diferença entre análise top-down e bottom-up?
8. O que é um moat?

*Nível 2 — Intermediário*
9. Calcule o beta alavancado com $beta_U = 0,8$, $D / E = 0,5$ e $t = 34\%$, e o custo do capital próprio com $r_f = 10\%$ e prêmio de 6%.
10. Calcule o WACC com pesos de 66,7% e 33,3%, $k_e$ de 16,38% e $k_d$ de 12% (alíquota de 34%).
11. Valor terminal com FCFF de 120, WACC de 12% e $g = 3\%$.
12. Valor por ação do FCD: fluxos de 100, 110 e 120; WACC de 12%; $g = 3\%$; dívida líquida de 300; 100 milhões de ações.
13. P/VP justificado com ROE de 16%, $k_e = 14\%$ e $g = 5\%$.
14. PEG com P/L de 15 e crescimento de 10%.
15. Lucro residual com PL de R\$ 100, ROE de 16% e $k_e = 14\%$.
16. DDM de dois estágios com $D_0 = 2,00$, $g_1 = 10\%$ por 3 anos, $g_2 = 4\%$ e $k = 12\%$.

*Nível 3 — Avançado*
17. Calcule o crescimento implícito de um valor terminal de R\$ 1.875 com FCFF de 120 e WACC de 12%.
18. Quanto o valor por ação do exercício 12 varia com WACC de 13% e $g = 3\%$? E de 11%?
19. Com margem de segurança de 25% sobre o valor de R\$ 9,40, qual o preço máximo de compra?
20. Soma das partes: unidades de R\$ 500 mm e R\$ 300 mm; a holding vale R\$ 600 mm. Qual o desconto?
21. Duas empresas com P/L de 4: uma cíclica no pico e outra estável. Como interpretar?
22. Por que $k > g$ é condição do modelo de Gordon?

== Gabarito Comentado

*Nível 1*
1. P/L $= 25 / 3,50 = 7,14$; DY $= 1,75 / 25 = 7\%$; payout $= 50\%$.
2. $(1.200 + 300) / 200 = 7,5$x.
3. O desconto entre o preço de compra e o valor estimado, para absorver erros de análise.
4. $2 / (0,14 - 0,04) = "R\$" 20,00$.
5. $10\% + 1,2 times 6\% = 17,2\%$.
6. O valor, na data final da projeção, de todos os fluxos posteriores.
7. *Top-down:* parte do cenário macro e do setor para a empresa; *bottom-up:* parte da empresa e agrega.
8. Vantagem competitiva duradoura que protege margens e retornos.

*Nível 2*
9. $beta_L = 0,8 times (1 + 0,66 times 0,5) = 1,064$; $k_e = 10\% + 1,064 times 6\% = 16,38\%$.
10. $0,667 times 16,38\% + 0,333 times 12\% times 0,66 = 10,93\% + 2,64\% = 13,56\%$.
11. $120 times 1,03 / (0,12 - 0,03) = 1.373,3$.
12. *R\$ 9,40* por ação.
13. $(0,16 - 0,05) / (0,14 - 0,05) = 1,22$.
14. $15 / 10 = 1,5$.
15. $(0,16 - 0,14) times 100 = 2$ por ano.
16. $P_0 approx "R\$" 30,42$.

*Nível 3*
17. $g = (1.875 times 0,12 - 120) / (1.875 + 120) = 5,3\%$.
18. WACC de 13%: R\$ 8,14 (−13,4%); WACC de 11%: R\$ 10,97 (+16,7%).
19. $9,40 times 0,75 = "R\$" 7,05$.
20. $(800 - 600) / 800 = 25\%$.
21. A cíclica provavelmente tem lucros inflados pelo ciclo (P/L normalizado maior); a estável pode estar com desconto por um problema pontual; é preciso analisar *por que* o P/L é baixo.
22. Se $g >= k$, a série dos dividendos descontados não converge e o valor seria infinito; economicamente, nenhuma empresa cresce acima da economia para sempre.


== Qualidade dos Lucros, ROIC e Criação de Valor

=== DuPont: de onde vem o ROE

O retorno sobre o patrimônio se decompõe em três alavancas: $ "ROE" = ("LL" / "Receita") times ("Receita" / "Ativo") times ("Ativo" / "PL") $, isto é, *margem líquida*, *giro do ativo* e *alavancagem*. Uma empresa com lucro líquido de R\$ 180, receita de R\$ 1.500, ativo de R\$ 2.400 e patrimônio de R\$ 1.200 tem margem de 12%, giro de 0,625 e alavancagem de 2,0 vezes, logo ROE de $0,12 times 0,625 times 2,0 = 15%$. Duas empresas com o mesmo ROE podem ser muito diferentes: uma por margem alta (marca, nicho), outra por giro alto (varejo de volume) ou por dívida (mais risco).

=== ROIC, spread e lucro econômico

O *ROIC* mede o retorno do capital investido, independentemente de como é financiado: $ "ROIC" = "NOPAT" / "Capital investido" $, com $ "NOPAT" = "EBIT" times (1 - t) $. Com EBIT de R\$ 400 e alíquota de 34%, o NOPAT é R\$ 264; com capital investido de R\$ 2.000, o ROIC é *13,2%*. Se o WACC é 10,5%, o *spread* é 2,7 pontos percentuais e o *lucro econômico* (EVA) é $264 - 0,105 times 2.000 = 54$. Só há criação de valor quando o ROIC supera o WACC; crescer com ROIC abaixo do custo de capital destrói valor, mesmo que o lucro contábil suba.

=== Crescimento sustentável e reinvestimento

O crescimento do lucro operacional depende de quanto se reinveste e a que retorno: $ g = "ROIC" times "taxa de reinvestimento" $. Com ROIC de 13,2% e reinvestimento de 50% do NOPAT, o crescimento sustentável é 6,6%. Inversamente, para crescer 5% com ROIC de 13,2% basta reinvestir cerca de 38% do NOPAT, o que libera 62% para distribuição. Esse vínculo evita premissas incoerentes no valor terminal, como crescer na perpetuidade sem reinvestir.

=== Qualidade dos lucros

Lucro contábil não é caixa. Sinais de qualidade: *fluxo de caixa operacional próximo ou acima do lucro líquido* no médio prazo; *accruals* baixos; margens estáveis; receita reconhecida sem alongamento de recebíveis. Um indicador simples é o *accrual ratio* $ ("LL" - "FCO") / "Ativo médio" $: com LL de R\$ 180, FCO de R\$ 120 e ativo de R\$ 2.400, ele vale 2,5% e a conversão de caixa é de 67% do lucro. Persistência de accruals altos, crescimento de contas a receber acima da receita, estoques inflando e capitalização agressiva de despesas são alertas clássicos. Itens não recorrentes (venda de ativos, créditos tributários) devem ser separados do lucro recorrente antes de qualquer múltiplo.

=== Do ROIC ao múltiplo

Combinando os elementos, o EV/NOPAT justificado de uma empresa em crescimento estável é $ ( 1 - g / "ROIC" ) / ("WACC" - g) $. Com ROIC de 13,2%, WACC de 10,5% e g de 4%, o múltiplo é $ (1 - 0,04/0,132) / (0,105 - 0,04) = 0,697/0,065 = 10,7 $ vezes o NOPAT. Se g subir para 6% sem mudar o ROIC, o múltiplo vai a $(1 - 0,4545)/0,045 = 12,1$; se o ROIC cair para 10,5% (igual ao WACC), o crescimento deixa de agregar valor e o múltiplo é $1/"WACC" = 9,5$ para qualquer g.

== Valuation Probabilístico: Simulação de Monte Carlo

=== Por que simular

Um valuation de ponto único (um número) esconde a incerteza das premissas, em especial o *custo de capital* e o *crescimento na perpetuidade*, que movem o valor terminal de forma desproporcional. A *simulação de Monte Carlo* sorteia as premissas de distribuições plausíveis, calcula o valor em cada sorteio e descreve o *conjunto* de resultados. Considere uma empresa com fluxo de caixa livre de R\$ 100 milhões e valor, em perpetuidade, $ V = "FCF"_0 (1 + g) / ("WACC" - g) $ No caso-base, com $g = 3%$ e WACC de 12%, $V = 100 times 1,03 / 0,09 = "R\$" 1.144$ milhões.

=== Um experimento

Sorteando 100.000 pares de premissas, com $g$ normal de média 3% e desvio de 0,5 ponto percentual, e WACC normal de média 12% e desvio de 1 ponto percentual (sementes fixas, resultados ilustrativos e reproduzíveis com um gerador de números pseudoaleatórios), o valor médio é de cerca de *R\$ 1.163 milhões* (acima do caso-base, porque a função é *convexa* no WACC), a mediana de *R\$ 1.144 milhões*, e os percentis de 5% e 95% são de cerca de *R\$ 946 milhões* e *R\$ 1.443 milhões*. Se a empresa vale hoje R\$ 1.100 milhões, a probabilidade de o valor intrínseco simulado ser *menor* que o preço é de cerca de *38%*, e a de ser maior que R\$ 1.500 milhões, de cerca de *3%*. Isso mostra que a *margem de segurança* pode ser lida como probabilidade, e não só como desconto sobre um ponto.

=== Cuidados

A simulação é tão boa quanto as distribuições escolhidas: premissas correlacionadas (crescimento alto costuma vir com WACC alto) devem ser sorteadas *em conjunto*, com correlação; a cauda importa mais que a média, e a simulação sozinha não corrige premissas enviesadas. O resultado deve ser acompanhado de *análise de sensibilidade* (tabelas de WACC por crescimento) e de *cenários* qualitativos (vistos neste capítulo). Todos os números deste exemplo são ilustrativos.

== O que Olhar em Cada Setor: Indicadores Específicos

Os mesmos múltiplos (P/L, EV/EBITDA) dizem coisas diferentes conforme o negócio. A análise setorial acrescenta indicadores próprios e *cuidados de comparação*. A tabela resume alguns.

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Setor], [Indicadores típicos], [Cuidado]),
  [Bancos], [ROE, margem financeira (NIM), índice de eficiência, inadimplência (NPL), cobertura, Basileia], [EBITDA e dívida líquida não se aplicam; olhe capital e qualidade da carteira],
  [Seguradoras], [Sinistralidade, índice combinado, resultado financeiro, solvência], [O lucro depende do retorno das reservas e do ciclo de sinistros],
  [Varejo], [Vendas mesmas lojas (SSS), margem bruta, giro de estoque, ciclo financeiro], [Expansão de lojas mascara perda de produtividade],
  [Energia e saneamento (regulados)], [Base de ativos regulatória, tarifa, WACC regulatório, EBITDA ajustado], [Revisões tarifárias e o regulador definem o retorno],
  [Commodities], [Custo caixa por unidade, preço realizado, reservas, alavancagem a ciclo], [Lucros de pico não são recorrentes; use médias de ciclo],
  [Tecnologia/crescimento], [Receita recorrente, retenção de clientes, CAC e LTV, margem de contribuição], [Valor terminal domina o preço; sensibilidade a juros é alta],
  [Imobiliário e construção], [VGV, VSO, margem bruta, cobertura de caixa], [Reconhecimento de receita pelo avanço da obra exige leitura cuidadosa],
)

=== Exemplo de leitura: um banco

Considere um banco (R\$ milhões) com margem financeira de 80, receitas de serviços de 40, despesas operacionais de 60, provisões para perdas de 20 e alíquota de 25%. A receita total é 120 e o *índice de eficiência* é $60/120 = 50%$ (despesas para cada real de receita; quanto menor, melhor). O lucro antes do imposto é $120 - 60 - 20 = 40$, e o lucro líquido é $40 times 0,75 = 30$. Com patrimônio líquido de 300, o $"ROE" = 30/300 = 10%$. Com ativos rentáveis de 1.000, a *margem financeira líquida (NIM)* é de $80/1.000 = 8%$. Se o custo de capital próprio for de 14%, o banco *destrói valor* (ROE abaixo do custo de capital), e um P/VP justificado abaixo de 1 seria coerente: $"P/VP justificado" = ("ROE" - g)/(k_e - g)$; com $g = 4%$, $(10 - 4)/(14 - 4) = 0,6$.

=== Exemplo de leitura: varejo

Se as vendas totais de um varejista subiram 6% em termos nominais e a inflação foi de 4%, o crescimento real foi de apenas $1,06/1,04 - 1 = 1,9%$. Se parte desse aumento veio de *lojas novas*, as *vendas mesmas lojas (SSS)* cresceram ainda menos em termos reais. A análise deve separar o crescimento *orgânico* (mesmas lojas) do crescimento por *expansão* e acompanhar o retorno das lojas novas sobre o capital investido.

== Exercícios Complementares: ROIC e Setores

1. Uma empresa tem EBIT de R\$ 300, alíquota de 34%, capital investido de R\$ 2.000 e WACC de 9%. Calcule o NOPAT, o ROIC e o lucro econômico. *Resposta:* NOPAT $= 300 times 0,66 = 198$; ROIC $= 9,9%$; lucro econômico $= 198 - 0,09 times 2.000 = 18$ (cria valor, pois o ROIC supera o WACC).
2. Um banco tem ROE de 10%, custo de capital próprio de 14% e crescimento de 4%. Qual o P/VP justificado? *Resposta:* $(10 - 4) / (14 - 4) = 0,6$.

== Valuation de Fundos Imobiliários: NOI, Cap Rate, P/VP e Rendimento

=== Do imóvel à cota

O valor de um FII de tijolo vem do que seus imóveis geram. O *resultado operacional líquido (NOI)* é a receita de aluguéis menos as despesas operacionais do imóvel. O *cap rate* é $ "NOI" / "Valor do imóvel" $, a taxa de retorno de mercado exigida para aquele tipo de imóvel. Se o mercado exige um cap rate de 8,5%, uma carteira com NOI de R\$ 120 milhões por ano vale $120 / 0,085 =$ R\$ 1.411,8 milhões (*valor dos imóveis*). Subtraindo a dívida de R\$ 200 milhões e somando o caixa de R\$ 30 milhões, o *valor patrimonial ajustado* é de R\$ 1.241,8 milhões, ou R\$ 124,18 por cota, com 10 milhões de cotas.

=== P/VP e rendimento

Se a cota é negociada a R\$ 118,00, o *P/VP* é de 118/124,18 = 0,95: a cota custa 5,0% menos do que o valor ajustado dos imóveis. O rendimento mensal de R\$ 0,85 por cota equivale a um *dividend yield* de 8,6% ao ano (0,85 × 12 ÷ 118). O *cap rate implícito no preço* de mercado (NOI dividido pelo valor da firma, isto é, preço das cotas mais dívida líquida) é de 8,89%, acima do cap rate de referência de 8,5%: o mercado desconta a carteira.

=== Sensibilidades

*Vacância e inadimplência* reduzem o NOI: com queda de 10% (NOI de R\$ 108 milhões), o valor ajustado cai para R\$ 1.100,6 milhões (R\$ 110,06 por cota, -11,4%). *Juros mais altos* elevam o cap rate: com mais 1 ponto percentual, o valor dos imóveis cai a R\$ 1.263,2 milhões e o valor ajustado a R\$ 1.093,2 milhões (R\$ 109,32 por cota, -12,0%). A *alavancagem* amplifica o efeito: a dívida é fixa, então variações do valor dos imóveis afetam proporcionalmente mais o patrimônio. Fundos de *papel* (que investem em títulos de crédito imobiliário) são avaliados pelo *rendimento*, pelo *risco de crédito* e pelo *indexador*, e não pelo cap rate.

=== Cuidados

Compare *P/VP* com a *qualidade e a liquidez dos imóveis* (um desconto pode refletir imóveis ruins), a *duração e o vencimento dos contratos*, a *concentração de inquilinos*, a *dívida* e as *taxas*. *Rendimentos distribuídos acima do resultado recorrente* (por exemplo, com ganhos de venda de imóveis) não são sustentáveis. Os números são ilustrativos.

== Tabela de Sensibilidade: o Valor por Ação em Função do WACC e do Crescimento

=== A construção

Uma empresa com fluxo de caixa livre de R\$ 100 milhões, que cresce 8% ao ano nos próximos 5 anos e depois cresce a uma taxa $g$ na perpetuidade, com dívida líquida de R\$ 300 milhões e 100 milhões de ações, tem o seguinte valor por ação, conforme o WACC e o $g$ de longo prazo:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([WACC], [$g$ = 2%], [$g$ = 3%], [$g$ = 4%]),
  [10%], [R\$ 13,37], [R\$ 15,16], [R\$ 17,55],
  [11%], [R\$ 11,49], [R\$ 12,84], [R\$ 14,56],
  [12%], [R\$ 9,99], [R\$ 11,03], [R\$ 12,33],
  [13%], [R\$ 8,77], [R\$ 9,59], [R\$ 10,59],
  [14%], [R\$ 7,75], [R\$ 8,41], [R\$ 9,20],
)

=== Leitura

O caso-base (WACC de 12% e $g$ de 3%) dá R\$ 11,03 por ação. A combinação *pessimista* (WACC de 14% e $g$ de 2%) leva o valor a R\$ 7,75, e a *otimista* (WACC de 10% e $g$ de 4%) a R\$ 17,55: a *amplitude* é de R\$ 9,80, ou 89% do caso-base. Duas premissas aparentemente próximas produzem valores muito diferentes, porque o *valor terminal* responde por grande parte do total e é muito sensível à diferença $("WACC" - g)$. Por isso o analista deve *apresentar uma faixa*, e não um ponto, e comparar o preço de mercado com o *intervalo*. O preço só é "barato" se estiver abaixo do valor mesmo com premissas conservadoras. Os números são ilustrativos.

== Estudo de Caso Resolvido: Cenários e Valor Esperado

*Situação.* Para a Alfa (dívida líquida de R\$ 300 milhões, 100 milhões de ações), três cenários de FCD: *pessimista* (fluxos de 90, 95 e 100; WACC de 13%; $g = 2\%$), *base* (100, 110 e 120; 12%; 3%) e *otimista* (110, 125 e 140; 11%; 4%).

*Passo 1 — Valor por ação.* Pessimista: *R\$ 5,66*; base: *R\$ 9,40*; otimista: *R\$ 15,24*.

*Passo 2 — Valor esperado.* Com probabilidades de 25%, 50% e 25%: $0,25 times 5,66 + 0,50 times 9,40 + 0,25 times 15,24 = "R\$" 9,92$. A assimetria positiva (o otimista afasta-se mais da base que o pessimista) eleva a média acima do caso base.

*Passo 3 — Margem de segurança.* Se o investidor exige 25% de margem sobre o valor esperado, só compra abaixo de $9,92 times 0,75 = "R\$" 7,44$. Se a ação custa R\$ 8,00, *não há margem* (ela está abaixo do valor esperado, mas acima do preço de compra desejado); se custar R\$ 5,50, o preço está abaixo do cenário pessimista: forte indício de oportunidade (ou de risco não modelado).

*Passo 4 — O que mais testar.* *Sensibilidade* a WACC e $g$ (ver a tabela do capítulo); *premissas operacionais* (margens, capex, capital de giro); *cross-check por múltiplos* (EV/EBITDA); e *eventos* (regulação, concorrência, financiamento). Os pesos das probabilidades são *julgamento*, não ciência.

*Conclusão.* O valuation é uma *distribuição*, não um número: apresente faixa, premissas e probabilidades, e decida com margem de segurança.

== Resumo e Leituras Recomendadas

#checklist[
  - Valor é diferente de preço; margem de segurança protege contra erros de projeção.
  - CAPM, beta alavancado e WACC dão a taxa de desconto; FCD, DDM, RI e múltiplos dão o valor.
  - O valor terminal domina o FCD; teste sensibilidade a WACC e $g$ e verifique o crescimento implícito.
  - Múltiplos servem para comparar, desde que os pares sejam comparáveis; P/L baixo pode ser armadilha.
  - Bancos usam P/VP justificado, DDM e lucro residual; holdings, soma das partes.
]

*Leituras recomendadas*
- GRAHAM, Benjamin; DODD, David. _Security Analysis_. McGraw-Hill.
- DAMODARAN, Aswath. _Avaliação de Investimentos_ e _Valuation_. Qualitymark; Wiley.
- KOLLER, Tim et al. _Valuation: Measuring and Managing the Value of Companies_. Wiley.
- MAUBOUSSIN, Michael. _More Than You Know_. Columbia.
- Portais: CVM (Formulário de Referência e demonstrações), B3 e sites de RI das empresas.
