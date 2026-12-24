#import "estilo.typ": *

= Parte IV --- Renda Variável, Valuation e Derivativos

== Capítulo 12 --- Valuation de ações
#objetivos[
  - Avaliar ações por dividendos, fluxo de caixa livre, múltiplos e lucro residual.
  - Calcular WACC e valor terminal e analisar a sensibilidade do resultado.
  - Aplicar os teoremas de Modigliani-Miller.
]


=== 12.1 Princípios e consistência

O valor de um ativo é o valor presente dos fluxos de caixa que ele gera, descontados a uma taxa que reflita o risco desses fluxos. Há duas perguntas distintas: o valor da #emph[empresa] (o que pertence a todos os que financiam a operação) e o valor do #emph[capital próprio] (o que sobra para os acionistas). A tabela resume as combinações consistentes entre fluxo e taxa de desconto.

#table(
  columns: (1fr, 1.3fr, 1.2fr, 1.8fr),
  table.header([Método], [Fluxo], [Taxa], [Resultado]),
  [Dividendos (DDM)], [Dividendos], [Custo do capital próprio $r_E$], [Valor do capital próprio],
  [FCFE], [Fluxo de caixa livre para o acionista], [$r_E$], [Valor do capital próprio],
  [FCFF], [Fluxo de caixa livre para a firma], [WACC], [Valor da firma (#emph[enterprise value]); subtrai-se a dívida líquida para chegar ao capital próprio],
  [Lucro residual / EVA], [Lucro acima do custo do capital], [$r_E$ (ou WACC)], [Valor patrimonial mais valor presente do lucro econômico],
)

Três regras de consistência valem para qualquer método: (i) fluxos #emph[nominais] descontam-se a taxas nominais, e fluxos reais a taxas reais; (ii) a moeda dos fluxos é a da taxa de desconto; (iii) a taxa de desconto reflete o risco #emph[do fluxo descontado]: o fluxo ao acionista (alavancado) usa $r_E$; o fluxo à firma, o WACC.

=== 12.2 Modelo de desconto de dividendos

O preço de uma ação é o valor presente dos dividendos esperados,
$ P_0 = sum_(t=1)^infinity D_t / (1 + r)^t. $
Se $D_t = D_1 (1 + g)^(t-1)$ com $g < r$, a soma é uma série geométrica:
$ P_0 = sum_(t=1)^infinity (D_1 (1 + g)^(t-1)) / (1 + r)^t = D_1 / (1 + r) dot 1 / (1 - (1 + g) / (1 + r)) = D_1 / (r - g). $
Este é o #strong[modelo de Gordon]. Ele exige $g < r$ (do contrário o valor é infinito) e é #emph[muito] sensível à diferença $r - g$.

#strong[Crescimento sustentável.] Se a empresa retém a fração $b$ do lucro (a razão de retenção) e reinveste com retorno sobre o patrimônio $"ROE"$, o crescimento dos lucros e dividendos, a razão de pagamento constante, é
$ g = b times "ROE". $
Isso conecta crescimento a política de dividendos e rentabilidade: sem reter lucros nem captar recursos, o patrimônio não cresce, e o lucro só aumentaria se o ROE subisse, o que não se sustenta indefinidamente.

#strong[Valor presente das oportunidades de crescimento.] O preço decompõe-se em
$ P_0 = E_1 / r + "PVGO", $
em que $E_1 slash r$ é o valor da empresa sem crescimento (distribui todo o lucro) e PVGO (#emph[present value of growth opportunities]) é o valor presente dos investimentos com retorno acima de $r$. Se a empresa reinveste a um retorno igual ao custo do capital, o crescimento #emph[não cria valor].

#exemplo("Gordon e PVGO")[
  $E_1 = "3,00"$, razão de pagamento de 50%, $"ROE" = "16%"$, $r = "12%"$. Então $D_1 = "1,50"$, $g = "0,5" times "16%" = "8%"$ e $P_0 = "1,50" / ("0,12" - "0,08") = "37,50"$. Sem crescimento, o valor seria $"3,00" / "0,12" = "25,00"$; logo, PVGO $= "12,50"$ (33% do preço). O P/L justo (preço sobre lucro esperado) é $"37,50" / "3,00" = "12,5"$. Se o ROE fosse igual a 12% (o custo do capital), $g = "6%"$ e $P_0 = "1,50" / "0,06" = "25,00"$: o crescimento não adicionaria nada.
]

#strong[Dois estágios.] Empresas jovens crescem rápido por um tempo e depois convergem. Com $n$ anos de crescimento $g_1$ e perpetuidade a $g_2$,
$ P_0 = sum_(t=1)^n (D_0 (1 + g_1)^t) / (1 + r)^t + (D_n (1 + g_2)) / ((r - g_2)(1 + r)^n). $

#exemplo("dois estágios")[
  $D_0 = "2,00"$; crescimento de 15% por 3 anos e depois de 5%; $r = "12%"$. Dividendos: 2,300, 2,645 e 3,042. Preço ao fim do ano 3: $P_3 = "3,042" times "1,05" / "0,07" = "45,63"$. $P_0 = "2,300" / "1,12" + "2,645" / "1,12"^2 + "3,042" / "1,12"^3 + "45,63" / "1,12"^3 = "38,80"$. O valor terminal responde por 83,7% do preço.
]

O #strong[modelo H] aproxima um declínio linear do crescimento de $g_s$ a $g_l$ em $2H$ anos: $P_0 = D_0 [(1 + g_l) + H (g_s - g_l)] / (r - g_l)$. Com $D_0 = 2$, $g_s = "12%"$, $g_l = "5%"$, $H = 5$ e $r = "12%"$, $P_0 = "40,00"$.

=== 12.3 Fluxo de caixa livre para a firma

O DDM tem limitações práticas: empresas que não pagam dividendos, dividendos que não refletem a capacidade de pagamento, e política de dividendos arbitrária. O FCFF é o fluxo disponível a todos os provedores de capital após o investimento necessário:
$ "FCFF" = "EBIT" (1 - tau) + "D&A" - "CAPEX" - Delta "NWC". $
$"EBIT"(1 - tau)$ é o #strong[NOPAT] (lucro operacional depois de impostos, calculado como se a empresa não tivesse dívida). Os termos $"CAPEX" + Delta "NWC" - "D&A"$ formam o #strong[reinvestimento líquido]. O FCFE parte do FCFF e ajusta pelos credores: $"FCFE" = "FCFF" - "juros"(1 - tau) + Delta "dívida líquida"$.

#strong[Crescimento e retorno do capital.] A taxa de crescimento do NOPAT é
$ g = "taxa de reinvestimento" times "ROIC", quad "taxa de reinvestimento" = ("reinvestimento líquido") / "NOPAT". $
Assim, $"FCFF" = "NOPAT" (1 - g slash "ROIC")$. Essa identidade impede a incoerência comum de projetar crescimento alto sem investimento correspondente, e dá ao valor terminal sua forma consistente. Por simplicidade, supõe-se que o reinvestimento de cada ano financia o crescimento do próprio ano; se houver defasagem entre investir e crescer, o reinvestimento de um ano deve usar o crescimento do ano seguinte.

=== 12.4 O custo médio ponderado de capital

$ "WACC" = E / (E + D) r_E + D / (E + D) r_D (1 - tau). $
$E$ e $D$ são valores de #emph[mercado] (ou de uma estrutura-alvo), $r_E$ vem do CAPM (Capítulo 10) ou de um modelo de fatores, $r_D$ é o custo de dívida #emph[de longo prazo] da empresa (o #emph[yield] de seus títulos ou a taxa de novos financiamentos), e $tau$ é a alíquota marginal que torna os juros dedutíveis.

#exemplo("WACC")[
  $E = 600$, $D = 400$, $r_E = "16%"$, $r_D = "12%"$ e $tau = "34%"$. O custo da dívida após imposto é $"12%" times "0,66" = "7,92%"$. $"WACC" = "0,6" times "16%" + "0,4" times "7,92%" = "12,77%"$.
]

Pontos de atenção: (i) o WACC depende da estrutura de capital, que por sua vez depende do valor (circularidade, resolvida por iteração ou por estrutura-alvo); (ii) o beta do capital próprio deve ser coerente com o endividamento (Capítulo 10, fórmula de Hamada); (iii) usar o custo contábil da dívida (despesa financeira sobre dívida histórica) em vez do custo de mercado é erro frequente.

#mercado[
  Em avaliações de empresas brasileiras, é preciso decidir se os fluxos são em reais nominais ou em dólares. Para converter uma taxa em dólares em reais, usa-se a paridade de inflações: $(1 + r_"BRL") = (1 + r_"USD") (1 + pi_"BR") / (1 + pi_"EUA")$. Com $r_"USD" = "11%"$, inflação brasileira de 4,5% e americana de 2%, $r_"BRL" = "13,72%"$. Muitos avaliadores acrescentam, ao custo do capital próprio em dólares, um prêmio de risco-país; essa prática é debatida, pois o risco-país afeta alguns fluxos mais que outros. Documente a escolha e aplique-a de forma consistente.
]

=== 12.5 Um fluxo de caixa descontado completo

#exemplo("avaliação por FCFF (valores hipotéticos)")[
  Receita atual de 1.000, com crescimento de 10%, 10%, 8%, 6% e 5% nos próximos cinco anos; margem EBIT de 20%; alíquota de 34%; ROIC de 15% sobre o capital reinvestido; WACC de 12%; crescimento perpétuo de 4%; dívida líquida de 400; 100 ações.

  #table(
    columns: (auto, auto, auto, auto, auto, auto),
    table.header([Ano], [1], [2], [3], [4], [5]),
    [Receita], [1.100,0], [1.210,0], [1.306,8], [1.385,2], [1.454,5],
    [NOPAT], [145,2], [159,7], [172,5], [182,8], [192,0],
    [Reinvestimento ($g slash "ROIC"$)], [66,7%], [66,7%], [53,3%], [40,0%], [33,3%],
    [FCFF], [48,4], [53,2], [80,5], [109,7], [128,0],
  )

  Valor presente dos fluxos explícitos: 285,3. Valor terminal no ano 5: $"NOPAT"_6 (1 - g slash "ROIC") / ("WACC" - g) = "199,7" times (1 - "0,04" / "0,15") / "0,08" = 1."830,3"$, cujo valor presente é 1.038,6. Valor da firma: $"285,3" + 1."038,6" = 1."323,9"$. Valor do capital próprio: $1."323,9" - 400 = "923,9"$, ou R\$ 9,24 por ação. O valor terminal é 78,4% do valor da firma.
]

#strong[O efeito do retorno terminal.] Se, no longo prazo, a empresa só ganha o custo do capital ($"ROIC" = "WACC" = "12%"$), a vantagem competitiva desaparece e o crescimento não cria valor: $"TV" = "NOPAT"_6 / "WACC" = 1."663,9"$ (e não 1.830,3), e o valor da firma cai para 1.229,5, uma redução de 7,1%. A hipótese sobre #emph[retorno incremental] na perpetuidade é tão relevante quanto a de crescimento.

#strong[Sensibilidade.] O valor por ação varia muito com o WACC e com $g$:

#table(
  columns: (auto, auto, auto, auto),
  table.header([WACC $backslash$ $g$], [3%], [4%], [5%]),
  [10%], [13,06], [14,18], [15,72],
  [12%], [8,83], [9,24], [9,75],
  [14%], [6,16], [6,30], [6,45],
)

Uma variação de 2 pontos percentuais no WACC altera o valor por ação entre cerca de 30% e 50% (de 9,24 para 14,18, ou +53%, com WACC de 10%; para 6,30, ou −32%, com 14%), e a variação de $g$ de 3% para 5% move-o em cerca de 5% a 20%, conforme o WACC. Por isso, a estimativa do custo de capital é a variável mais crítica. Resultados devem ser apresentados como #emph[faixas] e cenários, e não como um número único.

#fig("fig17_ponte_ev", [Do valor da firma ao valor do capital próprio no exemplo de DCF (R\$ milhões, valores hipotéticos): 78% do valor da firma vem do valor terminal.])

#fig("fig16_dcf", [Valor por ação em função do WACC, para três taxas de crescimento perpétuo (exemplo do DCF; valores hipotéticos).])

=== 12.6 Da firma ao acionista

Para passar do valor da firma ao valor por ação: subtrai-se a dívida líquida (dívida bruta menos caixa e equivalentes), as participações de acionistas minoritários e passivos semelhantes à dívida (obrigações de previdência, contingências relevantes); somam-se ativos não operacionais (participações em coligadas avaliadas à parte, imóveis ociosos); e divide-se pelas ações #emph[diluídas] (com opções e instrumentos conversíveis). Um desconto por falta de liquidez ou por falta de controle pode ser aplicado em empresas fechadas e em participações minoritárias; deve ser justificado, e não presumido.

=== 12.7 Valuation relativo: o que os múltiplos significam

Os múltiplos mais usados são P/L, EV/EBITDA, EV/NOPAT, P/VPA e dividend yield. Cada um é um valor do modelo de desconto, #emph[reescrito]. No modelo de Gordon:

$ P / E_1 = ("payout") / (r - g) quad "e" quad P / "VPA" = ("ROE" - g) / (r - g). $

A segunda decorre de $D_1 = E_1 (1 - g slash "ROE")$ e $E_1 = "ROE" times "VPA"_0$. Daí, P/VPA acima de 1 exige ROE acima de $r$; se $"ROE" = r$, o múltiplo é 1 para qualquer $g$.

#exemplo("P/VPA justo")[
  $"ROE" = "16%"$, $g = "6%"$ e $r = "12%"$: $"P/VPA" = ("0,16" - "0,06") / ("0,12" - "0,06") = "1,67"$. Uma empresa que negocie a 3,0 vezes o valor patrimonial está precificando um ROE maior, um crescimento maior, um custo de capital menor, ou está sobreavaliada. O múltiplo é uma "conclusão" do modelo, não uma premissa.
]

Para comparar empresas, os múltiplos devem ser ajustados por crescimento, risco e rentabilidade. O #emph[PEG] (P/L dividido pela taxa de crescimento em pontos percentuais) é uma tentativa, mas ignora risco e retorno sobre o capital. Armadilhas habituais: comparar P/L entre empresas de diferente alavancagem (use múltiplos de firma, como EV/EBITDA, para neutralizá-la); usar lucros não recorrentes; selecionar comparáveis de forma enviesada; usar média de múltiplos dominada por #emph[outliers] (prefira a mediana). Um múltiplo de mercado só compara o preço com o preço de outros ativos, e herda o erro de precificação do setor.

#fig("fig31_multiplos", [Múltiplos justos no modelo de Gordon (r = 12%). Esquerda: P/VPA justo em função do crescimento, para diferentes ROE; com ROE igual ao custo do capital, o múltiplo é 1 para qualquer g. Direita: P/L justo, que é constante (8,3) quando ROE = r.])

=== 12.8 O modelo de lucro residual

O valor do capital próprio pode ser escrito como valor patrimonial mais o valor presente do lucro que excede o custo do capital (o #strong[lucro residual] ou lucro econômico):
$ P_0 = "VPA"_0 + sum_(t=1)^infinity ("ROE"_t - r) "VPA"_(t-1) / (1 + r)^t. $
Se o ROE é constante e o crescimento é $g$, $P_0 = "VPA"_0 + ("ROE" - r) "VPA"_0 / (r - g)$. O modelo é equivalente ao DDM sob a hipótese de que a contabilidade respeita a #emph[relação de superávit limpo] ($"VPA"_t = "VPA"_(t-1) + L_t - D_t$), mas concentra grande parte do valor no balanço atual e menos no valor terminal, o que é uma vantagem prática.

#exemplo("equivalência com o DDM")[
  $"VPA"_0 = 100$, $"ROE" = "15%"$, $r = "12%"$, sem crescimento (distribui todo o lucro). Lucro residual de $("0,15" - "0,12") times 100 = 3$ por ano. $P_0 = 100 + 3 / "0,12" = 125$. Pelo DDM: dividendo de 15 por ano a $r = "12%"$ vale $15 / "0,12" = 125$. Com crescimento de 8% (ROE de 16%, payout de 50%, $"VPA"_0 = 100$): lucro residual $= 4$, $P_0 = 100 + 4 / "0,04" = 200$; DDM: $8 / "0,04" = 200$.
]

O EVA (#emph[economic value added]) é a versão operacional: $"EVA" = "NOPAT" - "WACC" times "capital investido" = ("ROIC" - "WACC") times "capital"$. O valor da firma é o capital investido mais o valor presente dos EVAs futuros.

=== 12.9 Estrutura de capital: Modigliani e Miller

#proposicao("Proposição I de Modigliani-Miller (sem impostos)")[
  Em mercados perfeitos, $V_L = V_U$: o valor de uma firma alavancada é igual ao de uma firma idêntica sem dívida.
]

#strong[Demonstração por arbitragem.] Suponha $V_L > V_U$. Um investidor que detenha uma fração $alpha$ do capital próprio da firma alavancada, $alpha E_L$, vende-a e toma emprestado $alpha D$ à taxa $r_D$ (uma alavancagem caseira), comprando uma fração $alpha$ do capital próprio da firma sem dívida. Os fluxos são iguais aos que ele recebia antes, mas o custo é $alpha V_U < alpha V_L$: obtém lucro sem risco. Se $V_L < V_U$, faz-se o inverso: vende-se a fração $alpha$ da firma sem dívida e compram-se $alpha E_L$ em ações e $alpha D$ em dívida da firma alavancada, o que reproduz os mesmos fluxos por $alpha V_L < alpha V_U$. Só $V_L = V_U$ elimina as duas arbitragens. $square$

#proposicao("Proposição II (sem impostos)")[
  O custo do capital próprio cresce linearmente com o endividamento: $r_E = r_0 + (r_0 - r_D) D / E$. O WACC é constante e igual a $r_0$.
]

O custo de capital próprio sobe porque o risco do acionista aumenta: a dívida é fixa, e o acionista absorve toda a variação. Com impostos corporativos, a dedutibilidade dos juros cria um benefício: para dívida perpétua, $V_L = V_U + tau D$, e $r_E = r_0 + (r_0 - r_D)(1 - tau) D / E$.

#exemplo("MM com impostos")[
  Fluxo livre perpétuo da firma sem dívida de 100 e $r_0 = "12%"$: $V_U = 100 / "0,12" = "833,3"$. A firma emite dívida perpétua $D = 300$ a $r_D = "8%"$, com $tau = "34%"$. Então $V_L = "833,3" + "0,34" times 300 = "935,3"$; $E = "635,3"$; $D / E = "0,472"$; $r_E = "12%" + ("12%" - "8%") times "0,66" times "0,472" = "13,25%"$. O WACC cai para $"12%" times (1 - "0,34" times 300 / "935,3") = "10,69%"$, e o valor da firma sobe 102 (12%). Sem impostos, $r_E = "12%" + "4%" times 300 / "533,3" = "14,25%"$ e o WACC seria 12%.
]

Dívida infinita não é ótima: ela aumenta os custos esperados de dificuldades financeiras (diretos, como honorários, e indiretos, como perda de clientes e de oportunidades), os custos de agência (risco moral: acionistas ganham com projetos arriscados, credores perdem, Capítulo 14) e reduz a flexibilidade. A #strong[teoria do trade-off] equilibra o benefício fiscal $tau D$ e esses custos, e prevê uma estrutura ótima interior. A teoria da #strong[hierarquia de financiamento] (Myers e Majluf, 1984) prediz que a empresa prefere lucros retidos, depois dívida, e por último ações, porque a emissão de ações sinaliza que os gestores acham o papel sobrevalorizado. Ambas têm apoio empírico parcial.

#mercado[
  A distribuição de resultados a acionistas no Brasil assume as formas de dividendos e de juros sobre capital próprio (JCP), com efeitos fiscais distintos para a empresa e o acionista, e sujeitos a alterações legislativas. O valor presente dos benefícios fiscais do JCP afeta o custo de capital efetivo; confirme a legislação vigente.
]

=== 12.10 Limites e boas práticas

- *Incerteza dos insumos*: o valor é função de projeções distantes; use cenários (base, otimista, pessimista) e simulação para exibir a faixa, e não um número único.
- *Consistência interna*: verifique que o crescimento terminal não excede o crescimento nominal da economia, que o ROIC terminal é plausível, e que a taxa de reinvestimento é coerente com o crescimento.
- *Viés do avaliador*: o valor calculado tende a confirmar o preço de mercado se as hipóteses são ajustadas retroativamente. Parta de premissas defensáveis antes de comparar com o preço.
- *Mercado versus valor*: preços de mercado podem se afastar do valor intrínseco por períodos longos (Capítulo 11); a avaliação não é uma previsão do preço no curto prazo.
- *Valor terminal*: confira se o múltiplo implícito no valor terminal (valor terminal sobre EBITDA ou NOPAT) é compatível com os de empresas maduras do setor.

#resumo[
  O valor de uma ação é o valor presente de dividendos, FCFE ou FCFF, com taxa e moeda consistentes. O modelo de Gordon liga valor a $(r - g)$, e $g = b times "ROE"$ mostra que crescimento só cria valor se o retorno superar o custo do capital (PVGO). O FCFF e o WACC permitem avaliar a firma, mas o valor terminal, sensível ao WACC e ao retorno incremental na perpetuidade, domina o resultado. Múltiplos são o modelo de desconto reescrito e devem ser ajustados por crescimento e retorno. O lucro residual é equivalente ao DDM com outra distribuição temporal. Modigliani-Miller mostra que, sem fricções, a estrutura de capital é irrelevante; impostos criam benefício fiscal e custos de dificuldades financeiras o limitam.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Misturar bases: fluxo da firma com taxa do acionista, fluxo real com taxa nominal.
  - Deixar o valor terminal dominar o resultado sem testar a taxa de crescimento perpétuo, que não pode superar o crescimento da economia.
  - Comparar múltiplos sem ajustar a crescimento, risco e estrutura de capital, ou contar o caixa duas vezes.
]

#exercicios[
  + Calcule o preço pelo modelo de Gordon com $D_1 = "3,00"$, $r = "12%"$ e $g = "5%"$.
  + Uma empresa tem ROE de 20% e distribui 40% do lucro. Qual a taxa de crescimento sustentável? Se $r = "14%"$ e $E_1 = "5,00"$, qual o preço e qual a parcela do preço que é PVGO?
  + Uma ação com lucro esperado de 5,00 e $r = "10%"$ negocia a 70,00. Calcule o PVGO e a fração do preço que ele representa.
  + Calcule o FCFF de uma empresa com EBIT de 300, alíquota de 34%, depreciação de 40, CAPEX de 90 e aumento de capital de giro de 20.
  + Calcule o WACC com $E = 700$, $D = 300$, $r_E = "15%"$, $r_D = "10%"$ e $tau = "34%"$.
  + Com NOPAT no ano $N + 1$ de 120, $g = "3%"$, ROIC terminal de 10% e WACC de 9%, calcule o valor terminal. Compare com o valor se o ROIC terminal for igual ao WACC.
  + Qual o P/VPA justo para ROE de 18%, $g = "7%"$ e $r = "13%"$? O que acontece se ROE = $r$?
  + Converta um custo do capital de 11% em dólares para reais, com inflação de 4,5% no Brasil e de 2% nos Estados Unidos.
  + Uma firma sem dívida vale 1.000 e tem alíquota de 34%. Emite dívida perpétua de 400. Qual o novo valor da firma, segundo Modigliani-Miller com impostos?
  + $"VPA"_0 = 80$, $"ROE" = "15%"$ perpétuo, $r = "10%"$, sem crescimento. Calcule o valor pelo lucro residual e confirme pelo DDM.
  + Por que a hipótese de que o ROIC terminal é igual ao WACC é, em geral, mais prudente do que a de que o ROIC alto persiste?
]

== Capítulo 13 --- Contratos a termo, futuros e swaps
#objetivos[
  - Precificar contratos a termo e futuros pelo custo de carregamento.
  - Dimensionar hedges (variância mínima, DV01) e entender o risco de base.
  - Avaliar swaps e reconhecer riscos de alavancagem e de liquidez.
]


=== 13.1 Derivativos: funções e instrumentos lineares

Um derivativo é um contrato cujo valor deriva de outro ativo ou variável (o #emph[ativo subjacente]): ação, índice, taxa de juros, câmbio, mercadoria, evento de crédito. Os derivativos servem a três funções: #strong[proteção] (#emph[hedge]), #strong[especulação] e #strong[arbitragem]. Dividem-se em #emph[lineares] (a termo, futuros e swaps), cujo payoff é linear no subjacente, e #emph[não lineares] (opções, Capítulo 14).

#definicao("contrato a termo")[
  Acordo entre duas partes para comprar ou vender um ativo, em data futura $T$, a um preço $F$ fixado hoje (o #emph[preço a termo]). Não há desembolso inicial. No vencimento, o comprador (posição #emph[longa]) recebe $S_T - F$ por unidade, e o vendedor (#emph[curta]), $F - S_T$.
]

#strong[Termo versus futuro.] O contrato futuro é a versão #emph[padronizada] e negociada em bolsa do contrato a termo, com três diferenças relevantes:

#table(
  columns: (auto, 1fr, 1fr),
  table.header([], [Termo], [Futuro]),
  [Negociação], [Balcão; sob medida.], [Bolsa; contratos padronizados em tamanho, qualidade e vencimento.],
  [Risco de contraparte], [Bilateral; depende do crédito da contraparte.], [Contraparte central; garantias e ajuste diário (Capítulo 18).],
  [Liquidação financeira], [Uma vez, no vencimento.], [Todos os dias (#emph[marcação a mercado], ajuste diário).],
  [Liquidez e saída], [Difícil sair antes do vencimento.], [Fácil: basta fazer a operação inversa.],
)

#strong[Ajuste diário.] Ao fim de cada dia, a posição é marcada ao preço de ajuste, e a variação do dia é paga em dinheiro: quem ganhou recebe, quem perdeu paga. O contrato futuro funciona, assim, como uma série de contratos de um dia. Há #strong[margem inicial] (garantia para abrir a posição) e, em muitos sistemas, #strong[margem de manutenção]\; se a garantia cai abaixo do mínimo, a chamada de margem exige novo depósito.

#mercado[
  Na B3, o contrato futuro de dólar comercial (DOL) tem tamanho de US\$ 50.000, cotação em reais por US\$ 1.000 e vencimento no primeiro dia útil do mês do contrato; o mini-contrato de dólar (WDO) tem 20% do tamanho (US\$ 10.000). O ajuste diário é a variação do preço multiplicada pelo número de unidades de US\$ 1.000: se o preço de ajuste vai de R\$ 5.000,00 para R\$ 5.040,00 (por US\$ 1.000), uma posição comprada em um DOL ganha $40 times 50 = $ R\$ 2.000, e em um WDO, $40 times 10 = $ R\$ 400. O contrato futuro de DI de um dia (DI1) negocia a taxa do CDI até o vencimento (Capítulo 6), e há futuros de índice de ações, de câmbio e de mercadorias agrícolas. Regras de último dia de negociação e de vencimento são ajustadas por comunicados da B3: consulte as especificações vigentes.
]

=== 13.2 Preço a termo e custo de carregamento

#proposicao("preço a termo de um ativo sem rendimento")[
  Para um ativo que pode ser comprado e guardado sem custo nem rendimento, a taxa livre de risco contínua $r$ e o prazo $T$ (em anos),
  $ F_0 = S_0 e^(r T). $
  Em capitalização discreta, $F_0 = S_0 (1 + r)^T$.
]

#strong[Demonstração por arbitragem.] Suponha $F_0 > S_0 e^(r T)$. Hoje: tomar emprestado $S_0$ à taxa $r$, comprar o ativo e vender o contrato a termo a $F_0$. No vencimento: entregar o ativo e receber $F_0$, pagar a dívida $S_0 e^(r T)$: lucro sem risco de $F_0 - S_0 e^(r T) > 0$, sem desembolso inicial (#emph[cash-and-carry]). Se $F_0 < S_0 e^(r T)$: vender o ativo a descoberto, aplicar o produto a $r$ e comprar o termo (#emph[reverse cash-and-carry]), com lucro de $S_0 e^(r T) - F_0$. A ausência de arbitragem impõe a igualdade. $square$

#strong[Rendimentos e custos.] Se o ativo paga rendimento contínuo $q$ (dividendos, #emph[carry]) e tem custo de armazenagem $u$,
$ F_0 = S_0 e^((r - q + u) T). $
Para mercadorias há ainda o #emph[rendimento de conveniência] $y$ (o benefício de ter o bem físico à mão): $F_0 = S_0 e^((r + u - y) T)$.

#exemplo("futuro de índice de ações (valores hipotéticos)")[
  Índice a 130.000 pontos, juro de 13,75% ao ano, rendimento de dividendos de 5% ao ano e prazo de 3 meses: $F_0 = 130.000 times ("1,1375" / "1,05")^("0,25") = 132.628$ pontos. A diferença para o à vista (2.628 pontos, ou 2,0%) é o custo de carregamento líquido: o juro que se deixa de ganhar menos os dividendos que se recebem.

  O desconto dos dividendos vale para índices #emph[de preço], como o S&P 500 em sua versão usual. O Ibovespa é um índice de #emph[retorno total]: sua carteira teórica reinveste os proventos. Para um índice assim, $q = 0$ na fórmula, e o futuro justo seria $130.000 times "1,1375"^("0,25") = 134.255$ pontos. Usar a fórmula com dividendos em um futuro de Ibovespa subestima o preço justo.
]

#exemplo("mercadoria com armazenagem e rendimento de conveniência")[
  $S_0 = 100$, $r = "10%"$, armazenagem $u = "2%"$ e rendimento de conveniência $y = "5%"$, prazo de 1 ano (taxas contínuas): $F_0 = 100 e^("0,10" + "0,02" - "0,05") = "107,25"$.
]

#strong[Contango e backwardation.] A curva de preços futuros é #emph[normal] (em #strong[contango]) quando $F > S$, o que ocorre se o custo de carregamento supera o rendimento de conveniência; é #emph[invertida] (em #strong[backwardation]) quando $F < S$, em geral por escassez imediata do bem. Pela teoria da armazenagem (Kaldor, Working), o rendimento de conveniência é maior quando os estoques são baixos. Pela teoria de Keynes (#emph[normal backwardation]), os especuladores recebem um prêmio por carregar o risco de preços de que os produtores querem se livrar, de modo que o preço futuro seria menor que o preço à vista esperado.

#strong[Termos de juros e de câmbio.] O preço a termo de uma taxa de juros é a taxa forward do Capítulo 6, $f_(n-1,n) = d_(n-1) / d_n - 1$. O câmbio a termo é determinado pela paridade coberta: $F = S (1 + i) / (1 + i^*)$ (Capítulo 3). Essas relações, embora aplicáveis a ativos financeiros, valem sob ausência de arbitragem e podem ser violadas na prática por custos e restrições (por exemplo, limites de balanço de bancos, restrições à venda a descoberto).

#strong[Futuros versus termo.] Com taxas de juros constantes ou determinísticas, os preços futuros e a termo coincidem. Com taxas estocásticas, o ajuste diário introduz um efeito de convexidade (Cox, Ingersoll e Ross, 1981): se o preço do ativo e as taxas de juros são positivamente correlacionados, o ganho diário é reinvestido a taxas maiores, e o futuro vale um pouco mais que o termo. No Brasil, o ajuste diário dos contratos de DI é corrigido pela própria taxa do dia, o que preserva a equivalência do contrato com um termo de taxa (consulte a especificação).

=== 13.3 Hedge

#strong[Hedge de venda e de compra.] Quem tem a receber um ativo ou uma moeda no futuro (um exportador) protege-se #emph[vendendo] futuros (hedge curto); quem tem a pagar (um importador, um devedor em dólar) protege-se #emph[comprando] (hedge longo). Um hedge perfeito elimina o risco, mas também o ganho favorável. A #strong[base] é a diferença entre o preço à vista do que se protege e o preço futuro usado, e o #strong[risco de base] é o de essa diferença variar de forma imprevista: ocorre quando o ativo, a data ou o local do hedge não coincidem com os do contrato.

#proposicao("razão de hedge de variância mínima")[
  Ao proteger a variação $Delta S$ do preço à vista com $h$ unidades de futuros, cuja variação é $Delta F$, a variância do resultado $Delta S - h Delta F$ é mínima para
  $ h^* = (rho sigma_S) / sigma_F = "Cov"(Delta S, Delta F) / "Var"(Delta F), $
  em que $rho$ é a correlação entre $Delta S$ e $Delta F$. A fração da variância eliminada é $rho^2$ (a efetividade do hedge).
]

#strong[Demonstração.] $"Var"(Delta S - h Delta F) = sigma_S^2 + h^2 sigma_F^2 - 2 h rho sigma_S sigma_F$. Derivando em $h$ e igualando a zero: $2 h sigma_F^2 - 2 rho sigma_S sigma_F = 0$. A variância mínima é $sigma_S^2 (1 - rho^2)$. $square$

#exemplo("hedge de um exportador com DOL")[
  Um exportador receberá US\$ 2.000.000 em 3 meses. A volatilidade da variação do câmbio à vista é de 4,0% e a do futuro, 4,1%, com correlação de 0,95. $h^* = "0,95" times "4,0" / "4,1" = "0,927"$. O número de contratos DOL é $"2.000.000" times "0,927" / 50.000 approx 37$ posições vendidas. A fração da variância eliminada é $"0,95"^2 = "90,3%"$, e o risco residual é $"4,0%" times sqrt(1 - "0,9025") = "1,25%"$ da exposição. O hedge reduz o risco, mas não o zera.
]

#strong[Hedge de carteira de ações com futuro de índice.] O número de contratos é $N = beta V_p / V_F$, em que $V_p$ é o valor da carteira, $beta$ o seu beta em relação ao índice e $V_F$ o valor de um contrato. Para uma carteira de R\$ 10 milhões com $beta = "1,2"$ e contrato de R\$ 130.000 (valor hipotético), $N = "1,2" times "10.000.000" / 130.000 approx 92$ contratos vendidos.

#strong[Hedge de juros com DI1.] O risco de um título ou carteira é medido pelo DV01 (Capítulo 5). Para um DI1 com PU $= 100.000 / (1 + i)^n$, $n$ em anos, o DV01 do contrato é $n times "PU" / (1 + i) times "0,0001"$. Para $i = "13%"$ e $n = 2$: $"PU" = 78."314,67"$ e $"DV01" = "13,86"$ reais por contrato. Uma carteira com DV01 de R\$ 5.000 é protegida com $5.000 / "13,86" approx 361$ contratos, em posição comprada em taxa (que ganha quando a taxa sobe e o PU cai), se a carteira for aplicada em prefixados. O hedge protege contra deslocamentos paralelos; exposições a inclinação e curvatura exigem contratos de vértices diferentes (key rate durations, Capítulo 6).

#fig("fig18_hedge", [Risco do resultado em função da razão de hedge (σS = 4,0%; σF = 4,1%; ρ = 0,95). O mínimo ocorre em h\* = 0,927.])

=== 13.4 Swaps

Um #strong[swap] é um acordo para trocar fluxos de caixa, em datas futuras, calculados sobre um valor #emph[nocional] (que, em geral, não é trocado). Um #strong[swap de juros] plain vanilla troca uma taxa fixa por uma flutuante. Um swap pode ser visto como uma carteira de contratos a termo, uma por data de troca, ou como a diferença entre dois títulos: o pagador da taxa fixa está #emph[vendido] em um título de taxa fixa e #emph[comprado] em um título de taxa flutuante.

#strong[Valor e taxa do swap.] O título de taxa flutuante vale o valor de face nas datas de reajuste. Assim, no início, o valor do swap é zero se a taxa fixa $s$ é tal que o título de taxa fixa vale a face: $s$ é a #emph[taxa de título ao par] do Capítulo 6,
$ s = (1 - d_N) / (sum_(i=1)^N d_i), $
em que $d_i$ são os fatores de desconto da curva. Com a curva hipotética do Capítulo 6, a taxa do swap de 3 anos é 11,41% e a de 5 anos, 11,85%.

#exemplo("reavaliação de um swap")[
  Um swap de 3 anos, nocional de R\$ 1.000.000, em que se paga 11,41% fixo e se recebe a taxa flutuante. Após 1 ano, restam 2 anos, e a taxa de swap de 2 anos passa a ser 12,50% (hipotético). O valor do swap para o pagador de taxa fixa é a diferença entre a nova taxa e a contratada, vezes o fator de anuidade: $("12,50%" - "11,41%") times (1 / "1,125" + 1 / "1,125"^2) times "1.000.000" = "0,0109" times "1,679" times "1.000.000" approx$ R\$ 18.300. Quem paga fixo ganha com a alta dos juros, como quem vendeu um título.
]

#strong[Swaps no Brasil.] O #strong[swap DI × pré] troca o CDI acumulado por uma taxa prefixada: quem recebe pré e paga CDI ganha com a queda dos juros. O #strong[swap DI × dólar] (ou cambial) troca a variação cambial mais um cupom por uma taxa em CDI, e é o instrumento clássico de empresas com dívida em dólar. O Banco Central usa swaps cambiais, que replicam a variação cambial sem entrega de moeda, como instrumento de atuação no mercado de câmbio (Capítulo 3). O #strong[swap DI × IPCA] troca inflação por CDI. Os swaps são registrados em câmaras de compensação, e a margem e o ajuste dependem do tipo de contrato.

#exemplo("transformando dívida em dólar em dívida em reais")[
  Uma empresa tem dívida de US\$ 10 milhões, a US\$ 1 = R\$ 5,00 (R\$ 50 milhões), com juros de 6% ao ano em dólares. Contrata um swap em que #emph[recebe] a variação cambial mais 6% e #emph[paga] 105% do CDI sobre R\$ 50 milhões. Após um ano, o dólar subiu 8% e o CDI é de 14%. O custo da dívida em reais é $("1,08" times "1,06" - 1) = "14,48%"$ de R\$ 50 milhões, ou R\$ 7,24 milhões; o swap compensa esse custo ao receber R\$ 7,24 milhões e paga $"1,05" times "14%" = "14,70%"$, ou R\$ 7,35 milhões. O custo líquido da empresa, nesse ano, é de 105% do CDI, independentemente do câmbio. A empresa trocou risco cambial por risco de juros em reais.
]

#strong[Outros swaps.] Swaps de moedas (#emph[cross-currency]) trocam principal e juros em moedas distintas; swaps de mercadorias fixam o preço de insumos; #emph[total return swaps] transferem o retorno total de um ativo contra uma taxa; e o #emph[credit default swap] (Capítulo 7) transfere risco de crédito. #strong[Risco de contraparte] em swaps bilaterais: o valor de mercado do swap pode se tornar positivo para uma parte, que passa a ter exposição ao crédito da outra. Mitiga-se com garantias, acordos de compensação (#emph[netting]) e câmaras de compensação.

=== 13.5 Alavancagem e margem

Futuros exigem apenas uma fração do valor nocional como garantia, e por isso são #strong[alavancados]. Considere um DOL de nocional de US\$ 50.000 a R\$ 5,00, isto é, R\$ 250.000, e suponha margem inicial de R\$ 15.000 (valor hipotético, 6%). A alavancagem é $250.000 / 15.000 approx "16,7"$ vezes. Uma variação cambial de 3% altera o valor da posição em R\$ 7.500, ou 50% da margem. Uma queda de 6% do câmbio, contra a posição comprada, consome toda a margem inicial. Por isso, as chamadas de margem são frequentes em mercados voláteis, e a #emph[liquidez de financiamento] (capacidade de repor garantias) é parte central do risco.

#strong[Rolagem e retorno de futuros.] Posições longas em futuros de mercadorias precisam ser #emph[roladas] (vende-se o contrato próximo e compra-se o seguinte). Em contango, a rolagem tem custo (compra-se mais caro do que se vende); em backwardation, tem ganho. O retorno de uma posição em futuros decompõe-se em retorno do preço à vista, #emph[roll yield] e o retorno do colateral aplicado.

=== 13.6 Riscos e lições de episódios

Os derivativos permitem transferir e dimensionar risco, mas expõem a riscos próprios: de #emph[alavancagem] (perdas proporcionais ao nocional), de #emph[liquidez de financiamento] (chamadas de margem), de #emph[base] e de #emph[modelo], de #emph[contraparte] e operacional.

- *Metallgesellschaft (1993)*: a subsidiária americana vendia contratos de longo prazo de petróleo a preço fixo e se protegia com futuros de curto prazo, rolando-os. Quando o petróleo caiu e a curva entrou em contango, os ajustes diários drenaram caixa antes de as receitas dos contratos de longo prazo chegarem, e a posição foi liquidada com perdas estimadas em cerca de 1,3 bilhão de dólares (as estimativas variam de 1,2 a 1,5 bilhão, conforme a fonte). O hedge estava economicamente justificado, mas o #emph[descasamento de liquidez] o destruiu.
- *Orange County (1994)*: um fundo municipal alavancou uma carteira em títulos estruturados, apostando na estabilidade dos juros; a alta dos juros levou a perdas de 1,6 a 1,7 bilhão de dólares, conforme a fonte, e o condado pediu proteção do capítulo 9 da lei de falências americana em dezembro de 1994.
- *Sadia e Aracruz (2008)*: empresas exportadoras brasileiras tiveram perdas de bilhões de reais com derivativos cambiais exóticos, como contratos de dólar a termo com alavancagem assimétrica, nos quais vendiam proteção cambial em troca de ganhos pequenos enquanto o real se valorizava. A Sadia registrou prejuízo líquido de R\$ 2,48 bilhões em 2008; a Aracruz, de R\$ 4,1 bilhões, com perdas de cerca de US\$ 2,1 bilhões em derivativos, segundo a imprensa econômica (Apêndice E). Com a desvalorização abrupta do real no fim de 2008, as perdas foram desproporcionais. A lição: um derivativo de proteção que embute venda de opções vira especulação.
- *Barings (1995)*, discutido no Capítulo 18, ilustra a falha de segregação de funções.

#atencao[
  Derivativos alavancam: o ganho ou a perda é proporcional ao nocional, e não ao capital investido em garantia. O risco principal não está no instrumento, mas na posição sem controle de limites, de liquidez e de objetivo. Distinga, sempre, a posição que reduz uma exposição existente da que cria uma nova.
]

#resumo[
  Termo e futuro fixam hoje o preço de uma transação futura; o futuro é padronizado, tem ajuste diário e contraparte central. O preço a termo decorre do custo de carregamento por arbitragem (cash-and-carry), com rendimentos, armazenagem e rendimento de conveniência. O hedge de variância mínima usa $h^* = rho sigma_S / sigma_F$, e o risco de base permanece; o DV01 dimensiona o hedge de juros com DI1. O swap de juros tem taxa fixa igual à taxa de título ao par da curva, e vale a diferença entre taxas, vezes a anuidade; swaps no Brasil (DI × pré, DI × dólar, DI × IPCA) transformam exposições. Alavancagem e chamadas de margem tornam a liquidez de financiamento um risco central, como mostram Metallgesellschaft e Sadia e Aracruz.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Ler o preço a termo como expectativa do preço futuro: ele é fixado por arbitragem de carregamento.
  - Ignorar o ajuste diário e a margem: um hedge correto pode gerar risco de liquidez.
  - Supor hedge perfeito sem medir o risco de base e a correlação entre o ativo e o contrato.
]

#exercicios[
  + Calcule o preço futuro de um ativo à vista de R\$ 50, $r = "12%"$ a.a. (composta), por 1 ano e sem rendimento. Se o futuro negociar a R\$ 58, descreva a arbitragem e o lucro.
  + Um índice a 120.000 pontos, juro de 14% ao ano, dividendos de 4% ao ano e prazo de 6 meses (composição discreta): calcule o preço a termo.
  + Calcule o ajuste diário de uma posição comprada em 3 contratos DOL, se o preço de ajuste vai de 5.100,00 para 5.060,00 (por US\$ 1.000).
  + Se $rho = "0,9"$, $sigma_S = "20%"$ e $sigma_F = "18%"$, calcule a razão de hedge de variância mínima, a efetividade e o risco residual.
  + Um importador deve pagar US\$ 1.500.000 em 60 dias, com razão de hedge 0,96. Quantos contratos DOL e qual a posição?
  + Calcule o número de contratos para proteger uma carteira de R\$ 20 milhões, com $beta = "0,9"$, com contratos de R\$ 125.000.
  + Para um DI1 de 252 dias úteis a 14%, calcule o PU e o DV01 por contrato. Quantos contratos protegem um DV01 de R\$ 3.000?
  + Com a taxa de swap de 3 anos de 11,41% e uma alta imediata de 1 ponto na curva (a taxa passa a 12,41%), com fator de anuidade de 2,4, calcule o ganho do pagador fixo sobre nocional de R\$ 5.000.000.
  + No exemplo da dívida em dólar, recalcule o resultado líquido se o dólar tivesse subido 20% e o CDI fosse de 14%.
  + Explique por que a Metallgesellschaft teve problemas de liquidez, embora o hedge fosse economicamente defensável.
]

== Capítulo 14 --- Opções
#objetivos[
  - Aplicar limites de arbitragem, paridade put-call e o modelo binomial.
  - Usar o modelo de Black-Scholes-Merton e as gregas.
  - Interpretar a volatilidade implícita e aplicar opções a finanças corporativas.
]

#emph[Roteiro de leitura.] O capítulo é o mais longo do livro. Numa primeira leitura, basta o essencial: as seções 14.1 a 14.4 (payoffs, limites de arbitragem, estratégias e o modelo binomial), a fórmula e a interpretação de Black-Scholes-Merton (14.5, sem a derivação), as gregas (14.6) e as limitações (14.9). Marcadas como #emph[avançadas] e dispensáveis na primeira leitura: a derivação por replicação e as opções binárias (14.5), a volatilidade implícita e as extensões (14.7) e a visão de opções em finanças corporativas (14.8), esta última retomada no valuation e no crédito (Capítulos 7 e 12).


=== 14.1 Contratos, terminologia e payoffs

Uma #strong[opção de compra] (#emph[call]) dá ao titular o direito, mas não a obrigação, de comprar o ativo-objeto por um preço de exercício $K$; uma #strong[opção de venda] (#emph[put]) dá o direito de vender. O comprador (titular) paga um prêmio ao lançador, que assume a obrigação se o titular exercer. As opções #strong[europeias] só podem ser exercidas no vencimento $T$; as #strong[americanas], a qualquer momento até $T$. Mercados organizados negociam ambos os estilos.

No vencimento, com preço $S_T$ do ativo,
$ c_T = max(S_T - K, 0), quad p_T = max(K - S_T, 0). $
A posição do titular tem perda limitada ao prêmio e ganho potencialmente grande; a do lançador é simétrica e, no caso da call descoberta, tem perda teoricamente ilimitada. Opções são um jogo de soma zero entre comprador e lançador, antes de custos.

#definicao("valor intrínseco, valor extrínseco e moneyness")[
  O #strong[valor intrínseco] é o payoff caso fosse exercida agora: $max(S - K, 0)$ para a call. O #strong[valor extrínseco] (ou de tempo) é o prêmio menos o intrínseco; reflete a possibilidade de o payoff aumentar e é não negativo para opções americanas e para calls europeias sobre ativos sem dividendos. Uma put europeia muito dentro do dinheiro pode valer menos que o intrínseco, porque o titular só recebe $K$ no vencimento. Uma opção está #emph[dentro do dinheiro] (ITM) se tem valor intrínseco positivo, #emph[no dinheiro] (ATM) se $S approx K$, e #emph[fora do dinheiro] (OTM) caso contrário.
]

#mercado[
  Na B3, opções sobre ações são negociadas por séries identificadas por letras: calls de A (janeiro) a L (dezembro) e puts de M (janeiro) a X (dezembro), com vencimento, em geral, na terceira sexta-feira do mês (regra em vigor desde 2021; antes, o vencimento era na terceira segunda-feira). As calls podem ser de estilo americano ou europeu, e as puts são de estilo europeu; as opções dentro do dinheiro no vencimento são, em regra, exercidas automaticamente, salvo instrução contrária do titular. O lote padrão e as regras de ajuste por proventos constam do regulamento do produto; confira a versão vigente.
]

=== 14.2 Limites de arbitragem sem modelo

Antes de qualquer modelo de preço, a ausência de arbitragem impõe restrições. Seja $c$ e $p$ opções europeias sobre um ativo sem dividendos, $r$ a taxa contínua livre de risco e $T$ o prazo.

+ $max(S_0 - K e^(-r T), 0) <= c <= S_0$: a call não vale mais que o ativo, e vale ao menos o #emph[forward] com o preço de exercício descontado.
+ $max(K e^(-r T) - S_0, 0) <= p <= K e^(-r T)$.
+ O preço da call é #emph[decrescente e convexo] em $K$; o da put, crescente e convexo. A convexidade impede que uma #emph[borboleta] (ver 14.4) tenha custo negativo.
+ Opções com prazo maior valem ao menos o mesmo que as de prazo menor, se americanas.

#proposicao("paridade put-call")[
  Para opções europeias de mesmos $K$ e $T$ sobre um ativo sem dividendos,
  $ c - p = S_0 - K e^(-r T). $
]

#strong[Demonstração.] Considere duas carteiras: A, com uma call e um título que paga $K$ em $T$ (valor hoje $K e^(-r T)$); e B, com uma put e uma unidade do ativo. Em $T$: se $S_T > K$, A vale $(S_T - K) + K = S_T$ e B vale $0 + S_T = S_T$; se $S_T <= K$, A vale $0 + K = K$ e B vale $(K - S_T) + S_T = K$. Os payoffs coincidem em todos os estados, logo os valores hoje também: $c + K e^(-r T) = p + S_0$. $square$

Com dividendos de rendimento contínuo $q$, a relação passa a ser $c - p = S_0 e^(-q T) - K e^(-r T)$.

#proposicao("exercício antecipado de uma call (Merton, 1973)")[
  Uma call americana sobre ativo que não paga dividendos #emph[nunca] deve ser exercida antes do vencimento; logo seu valor é o da call europeia.
]

#strong[Demonstração.] O valor da call europeia satisfaz $c >= S_0 - K e^(-r T) > S_0 - K$ para $r > 0$, ou seja, vale mais viva do que o valor de exercício imediato $S_0 - K$. Como o direito americano vale ao menos o europeu, nunca há ganho em exercer antes. A intuição: exercer antecipadamente abre mão do valor temporal da opção e antecipa o pagamento de $K$, perdendo os juros sobre ele. $square$

Para a put americana, o argumento falha: o exercício antecipado pode ser ótimo, pois recebe-se $K$ cedo e rende-se juros sobre ele. Por isso a put americana vale mais que a europeia, e não há fórmula fechada simples para ela.

=== 14.3 Estratégias com opções

Combinações de opções, do ativo e de renda fixa permitem construir perfis de resultado sob medida. Todos os valores abaixo são por unidade e hipotéticos, com o ativo a 100 e uma única tabela de prêmios, sem arbitragem entre eles: calls de 90, 100 e 110 a 17, 10 e 5; puts de 95 e 100 a 4 e 6.

#table(
  columns: (1.1fr, 1.8fr, 1.5fr, 0.8fr),
  table.header([Estratégia], [Composição], [Resultado máximo / mínimo], [Ponto de equilíbrio]),
  [Compra de call], [Call $K = 100$, prêmio 10], [Ganho ilimitado / perda de 10], [110],
  [Lançamento coberto], [Ativo + venda de call $K = 110$, prêmio 5], [Ganho de 15 / perda de até 95], [95],
  [Put de proteção], [Ativo + compra de put $K = 95$, prêmio 4], [Ganho ilimitado / perda de 9], [104],
  [Trava de alta com calls], [Compra de call 100 (10), venda de call 110 (5)], [Ganho de 5 / perda de 5], [105],
  [#emph[Straddle] comprado], [Call 100 (10) e put 100 (6)], [Ganho ilimitado / perda de 16], [84 e 116],
  [Borboleta com calls], [Compra de call 90 (17), venda de 2 calls 100 (10), compra de call 110 (5)], [Ganho de 8 em 100 / perda de 2], [92 e 108],
  [#emph[Collar]], [Ativo + put 95 (4) comprada + call 110 (5) vendida], [Ganho de 11 / perda de 4], [99],
)

A lógica econômica de cada uma: o lançamento coberto vende parte do potencial de alta em troca de renda; a put de proteção é um seguro (o prêmio é o custo); a trava limita risco e retorno e reduz o custo de uma aposta direcional; o #emph[straddle] aposta em movimento grande, independentemente do sentido (compra de #emph[volatilidade]); a borboleta aposta em estabilidade próxima de $K$; o #emph[collar] financia a proteção abrindo mão de ganhos acima de um teto.

#atencao[
  O lançador de opções descobertas assume perdas muito maiores que o prêmio recebido. Estratégias de venda de volatilidade têm retornos regulares e perdas raras e grandes, o que as faz parecer seguras (índice de Sharpe alto) até a ocorrência de um evento de cauda.
]

#fig("fig19_payoffs", [Resultado no vencimento de quatro estratégias com opções (valores hipotéticos da seção 14.3).])

=== 14.4 O modelo binomial

#strong[Um período.] O ativo vale $S_0$ e, ao fim do período, $u S_0$ (alta) ou $d S_0$ (queda), com $d < 1 + r < u$ (condição de ausência de arbitragem, em que $r$ é a taxa do período). Uma opção paga $c_u$ ou $c_d$. Replica-se a opção com $Delta$ unidades do ativo e um empréstimo ou investimento $B$ em renda fixa:
$ Delta u S_0 + B (1 + r) = c_u, quad Delta d S_0 + B (1 + r) = c_d. $
Subtraindo, $Delta = (c_u - c_d) / ((u - d) S_0)$, a razão de hedge (o #emph[delta]). O custo da réplica, e portanto o preço da opção, é $c_0 = Delta S_0 + B$, que se simplifica a
$ c_0 = (q c_u + (1 - q) c_d) / (1 + r), quad q = (1 + r - d) / (u - d). $
O número $q in (0, 1)$ é a #strong[probabilidade neutra ao risco]: aquela sob a qual o retorno esperado do ativo é a taxa livre de risco, $q u S_0 + (1 - q) d S_0 = (1 + r) S_0$. Ela #emph[não] é a probabilidade real de alta. O preço da opção não depende da probabilidade real nem da aversão ao risco, porque a réplica elimina o risco; a opção é #strong[precificada por arbitragem] em relação ao ativo.

#strong[Vários períodos.] Em cada nó resolve-se o problema de um período, de trás para frente (#emph[backward induction]). Para opções americanas, em cada nó toma-se o máximo entre o valor de exercício imediato e o valor de continuação.

#exemplo("call e put com dois períodos")[
  $S_0 = 100$, $u = "1,2"$, $d = "0,8"$, $r = "5%"$ por período, $K = 100$. A probabilidade neutra ao risco é $q = "0,625"$. Preços finais: $S_(u u) = 144$, $S_(u d) = 96$, $S_(d d) = 64$.

  #table(
    columns: (auto, auto, auto),
    table.header([], [Call europeia], [Put europeia]),
    [Payoffs finais ($u u$, $u d$, $d d$)], [44, 0, 0], [0, 4, 36],
    [Valor no nó de alta], [26,19], [1,43],
    [Valor no nó de baixa], [0], [15,24],
    [Valor hoje], [15,59], [6,29],
  )

  Verificação da paridade: $c - p = "15,59" - "6,29" = "9,30"$ e $S_0 - K / "1,05"^2 = 100 - "90,70" = "9,30"$. O delta inicial da call é $"26,19" / 40 = "0,655"$; no nó de alta, $44 / 48 = "0,917"$. O delta #emph[muda] com o preço do ativo, e a réplica exige rebalanceamento ao longo do tempo.

  #strong[Put americana.] No nó de baixa ($S = 80$), exercer vale $100 - 80 = 20$, mais que o valor de continuação (15,24). Logo, exerce-se, e o valor da put hoje sobe para $("0,625" times "1,43" + "0,375" times 20) / "1,05" = "7,99"$, acima do valor europeu de 6,29. A diferença de 1,70 é o #emph[prêmio de exercício antecipado].
]

#strong[Convergência.] Parametrizando $u = e^(sigma sqrt(Delta t))$, $d = 1 / u$ e $q = (e^(r Delta t) - d) / (u - d)$, com $Delta t = T / n$, o modelo binomial (Cox, Ross e Rubinstein, 1979) converge ao de Black e Scholes quando $n arrow.r infinity$. Para a call ATM com $S = K = 100$, $T = 1$, $r = "5%"$ e $sigma = "20%"$, os valores por número de passos são: 12,16 (1), 9,54 (2), 10,81 (5), 10,25 (10), 10,41 (50), 10,44 (200), contra 10,45 do modelo de Black e Scholes. A convergência é oscilatória, e a árvore é o método natural para opções americanas.

#fig("fig21_binomial", [Preço da call no modelo binomial (CRR) conforme o número de passos, comparado ao de Black-Scholes (S = K = 100; T = 1; r = 5%; σ = 20%).])

=== 14.5 O modelo de Black-Scholes-Merton

#strong[Hipóteses.] O ativo segue um movimento geométrico browniano, $d S = mu S d t + sigma S d W$, com $sigma$ e a taxa livre de risco $r$ constantes; negociação contínua e sem custos; sem arbitragem; ativo sem dividendos (relaxável).

#strong[Derivação por replicação (avançado).] Seja $V(S, t)$ o preço de um derivativo. Pelo lema de Itô,
$ d V = (V_t + mu S V_S + 1/2 sigma^2 S^2 V_(S S)) d t + sigma S V_S d W. $
Forme a carteira $Pi = V - V_S S$ (vendida em $V_S$ unidades do ativo). Como o termo estocástico se cancela, $d Pi = (V_t + 1/2 sigma^2 S^2 V_(S S)) d t$ é determinístico. Na ausência de arbitragem, deve render a taxa livre de risco: $d Pi = r Pi d t$. Daí, a #strong[equação diferencial parcial de Black-Scholes]:
$ (partial V) / (partial t) + 1/2 sigma^2 S^2 (partial^2 V) / (partial S^2) + r S (partial V) / (partial S) - r V = 0. $
Note que $mu$ desaparece: a taxa de retorno esperada do ativo não afeta o preço, pelo mesmo motivo que, no modelo binomial, a probabilidade real não afeta. A condição terminal é o payoff, por exemplo $V(S, T) = max(S - K, 0)$.

#proposicao("fórmulas de Black-Scholes-Merton")[
  Para uma call e uma put europeias sobre ativo com rendimento contínuo $q$ (com $q = 0$ no caso sem dividendos),
  $ c = S e^(-q T) N(d_1) - K e^(-r T) N(d_2), quad p = K e^(-r T) N(-d_2) - S e^(-q T) N(-d_1), $
  $ d_1 = (ln(S slash K) + (r - q + sigma^2 slash 2) T) / (sigma sqrt(T)), quad d_2 = d_1 - sigma sqrt(T), $
  em que $N$ é a função de distribuição normal padrão.
]

#strong[Avaliação neutra ao risco.] A solução da EDP é equivalente a $c = e^(-r T) bb(E)^Q [max(S_T - K, 0)]$, em que, sob a medida $Q$, $S_T$ tem distribuição lognormal com crescimento esperado $r$ (e não $mu$). Daí duas interpretações: $N(d_2) = Q(S_T > K)$ é a probabilidade, sob $Q$, de exercício; e, nos estados de exercício, $S e^(-q T) N(d_1)$ é o valor presente do ativo recebido e $K e^(-r T) N(d_2)$ o do pagamento de $K$, de modo que $c$ é a diferença entre os dois.

#exemplo("avaliação numérica")[
  $S = 100$, $K = 100$, $T = 1$ ano, $r = "5%"$, $sigma = "20%"$. Então $d_1 = "0,35"$ e $d_2 = "0,15"$; $N(d_1) = "0,6368"$, $N(d_2) = "0,5596"$, $N(-d_1) = "0,3632"$ e $N(-d_2) = "0,4404"$.
  Call: $100 times "0,6368" - "95,12" times "0,5596" = "10,45"$. Put: $"95,12" times "0,4404" - 100 times "0,3632" = "5,57"$. Paridade: $"10,45" - "5,57" = "4,88" = 100 - "95,12"$. A probabilidade, sob $Q$, de a call terminar dentro do dinheiro é de 56%. Com rendimento de dividendos de 3% ao ano, os preços caem para 8,65 (call) e sobem para 6,73 (put): o dividendo reduz o crescimento esperado do ativo.
]

#strong[Opções binárias (avançado).] Uma opção digital que paga uma unidade monetária se $S_T > K$ vale $e^(-r T) N(d_2)$; no exemplo, $"0,9512" times "0,5596" = "0,532"$. Um portfólio de opções digitais aproxima payoffs arbitrários, e a derivada do preço da call em relação a $K$ é o valor (negativo) da digital: $partial c slash partial K = - e^(-r T) N(d_2)$.

#fig("fig20_black_scholes", [Esquerda: preço da call europeia (K = 100; T = 1; r = 5%; σ = 20%), limite inferior e valor intrínseco. Direita: delta.])

=== 14.6 As gregas

#table(
  columns: (0.8fr, 1.8fr, 1.8fr),
  table.header([Grega], [Call europeia (com $q = 0$)], [Interpretação]),
  [Delta $Delta$], [$N(d_1)$; put: $N(d_1) - 1$], [Variação do preço da opção por variação de 1 no ativo; quantidade de ativo na réplica.],
  [Gama $Gamma$], [$phi(d_1) / (S sigma sqrt(T))$ (igual para put)], [Variação do delta; é a convexidade da opção em $S$.],
  [Vega $nu$], [$S phi(d_1) sqrt(T)$ (igual para put)], [Variação do preço por variação de 1 em $sigma$ (por pontos de volatilidade, dividir por 100).],
  [Teta $Theta$], [$- S phi(d_1) sigma / (2 sqrt(T)) - r K e^(-r T) N(d_2)$], [Variação do preço por passagem do tempo (a opção "derrete").],
  [Rô $rho$], [$K T e^(-r T) N(d_2)$], [Variação do preço por variação de 1 em $r$.],
)

Aqui $phi$ é a densidade normal padrão. Para a put, o teta é $- S phi(d_1) sigma / (2 sqrt(T)) + r K e^(-r T) N(-d_2)$, que pode ser positivo quando ela está muito dentro do dinheiro, e o rô é $-K T e^(-r T) N(-d_2)$: juros maiores reduzem o valor presente do que se recebe no exercício. Para a call do exemplo, $phi("0,35") = "0,3752"$, o que dá:

#table(
  columns: (auto, auto, auto, auto, auto),
  table.header([$Delta$], [$Gamma$], [$nu$], [$Theta$ (por ano / por dia)], [$rho$]),
  [0,637], [0,01876], [37,52], [-6,41 / -0,0176], [53,23],
)

#strong[Relação entre as gregas.] Substituindo $V = c$ na EDP,
$ Theta + 1/2 sigma^2 S^2 Gamma + r S Delta = r c. $
No exemplo: $-"6,414" + "0,5" times "0,04" times 10.000 times "0,01876" + "0,05" times 100 times "0,6368" = "0,5225" = "0,05" times "10,45"$. Para um portfólio com delta zero e juro pequeno, $Theta approx -1/2 sigma^2 S^2 Gamma$: o ganho do gama (convexidade) é pago pelo teta. Quem compra opção, compra gama e paga teta; quem lança, recebe teta e assume gama negativa.

#strong[Aproximação delta-gama.] Para uma variação $d S$ do ativo,
$ d V approx Delta dot d S + 1/2 Gamma dot (d S)^2 + Theta dot d t. $
Se o ativo sobe de 100 para 103 (sem passagem de tempo), a call varia $"0,6368" times 3 + "0,5" times "0,01876" times 9 = "1,995"$; o valor exato pelo modelo é $"12,443" - "10,451" = "1,993"$. Sem o termo de gama, a estimativa seria 1,910, subestimando o ganho.

#strong[Hedge delta.] Um lançador de 1.000 calls do exemplo compra $1.000 times "0,6368" approx 637$ ativos para zerar a exposição a variações pequenas. Como o delta muda com $S$ e com o tempo, o hedge exige #emph[rebalanceamento]. Quem está vendido em gama compra o ativo quando ele sobe e vende quando cai, realizando pequenas perdas a cada rebalanceamento. Em um modelo perfeito, o hedge dinâmico replica a opção e custa exatamente o prêmio; na prática, o resultado da posição depende da diferença entre a volatilidade #emph[realizada] e a #emph[implícita] embutida no prêmio, e custos de transação e saltos de preço quebram a replicação.

=== 14.7 Volatilidade implícita, #emph[smile] e extensões (avançado)

Dos parâmetros do modelo, apenas $sigma$ não é observável. A #strong[volatilidade implícita] $sigma_"imp"$ é o valor de $sigma$ que iguala o preço do modelo ao preço de mercado; resolve-se numericamente, pois o preço é crescente em $sigma$ (vega positivo). No exemplo, um prêmio de 12,00 para a call ATM corresponde a $sigma_"imp" approx "24,1%"$, e um prêmio de 8,00, a $approx "13,4%"$. A volatilidade implícita traduz preços de opções em uma unidade comparável entre contratos, prazos e preços de exercício.

Se o modelo fosse exato, $sigma_"imp"$ seria a mesma para todos os preços de exercício. Observa-se, ao contrário, um formato de #strong[sorriso] (#emph[smile]) ou de #strong[inclinação] (#emph[skew]): em ações e índices, opções fora do dinheiro de venda têm volatilidade implícita maior que as de compra. Exemplo ilustrativo: com $sigma_"imp" = "24%"$ em $K = 90$, 20% em $K = 100$ e 18% em $K = 110$, a call 90 vale 17,84 em vez de 16,70 (se fosse 20%), e a call 110 vale 5,25 em vez de 6,04. Explicações usuais:

- *Caudas gordas e assimetria*: retornos reais não são lognormais; quedas fortes são mais prováveis do que o modelo supõe.
- *Efeito alavancagem*: quando o preço cai, a alavancagem financeira da empresa e a volatilidade sobem.
- *Demanda por proteção*: investidores compram puts para proteger carteiras, elevando seus preços (Rubinstein, 1994, associa o #emph[skew] ao período posterior ao crash de 1987).

Extensões que acomodam esses fatos: #strong[volatilidade local] (Dupire, 1994), em que $sigma$ é função de $S$ e $t$ calibrada ao #emph[smile]\; #strong[volatilidade estocástica] (Heston, 1993), em que a própria variância segue um processo estocástico correlacionado com o ativo; e modelos com saltos (Merton, 1976). Um índice de volatilidade implícita de mercado (como o VIX nos Estados Unidos) sintetiza as volatilidades implícitas das opções do índice e é tratado como "índice de medo". Empiricamente, a volatilidade implícita tende a exceder a realizada, e essa diferença é o #emph[prêmio de risco de volatilidade], que remunera os vendedores de seguro contra choques (Carr e Wu, 2009).

=== 14.8 Opções e finanças corporativas (avançado)

#strong[O capital próprio como opção.] Merton (1974) vê as ações de uma firma alavancada como uma call europeia sobre o valor dos ativos $V$, com preço de exercício igual ao valor de face da dívida $D$ que vence em $T$: se $V_T > D$, os acionistas pagam a dívida e ficam com o resto; se $V_T < D$, exercem o direito de entregar a firma aos credores (responsabilidade limitada). Assim, $E = V N(d_1) - D e^(-r T) N(d_2)$, e a dívida vale $V - E$, equivalente a um título livre de risco menos uma put vendida aos acionistas.

#exemplo("capital próprio como call e probabilidade de inadimplência")[
  $V = 100$, $D = 80$ (a vencer em 1 ano), $r = "5%"$, $sigma_V = "25%"$. Pelo modelo, $E = "25,41"$ e a dívida vale $"74,59"$. Como $r$ é uma taxa contínua, o rendimento da dívida deve ser medido na mesma base: $ln(80 / "74,59") = "7,01%"$, com #emph[spread] de 2,01 pontos percentuais sobre o livre de risco. A probabilidade, sob a medida neutra ao risco, de inadimplência é $N(-d_2) = "16,7%"$ (maior que a probabilidade real, pois inclui o prêmio de risco). Aumentar $sigma_V$ eleva $E$ e reduz o valor da dívida: acionistas ganham com risco, credores perdem (o #emph[risco moral] do Capítulo 1).
]

#strong[Títulos com opções embutidas.] Um título resgatável pelo emissor (#emph[callable]) vale o título sem opção menos uma call vendida ao emissor; um título conversível vale o título comum mais uma call sobre as ações da empresa. Isso explica a duração efetiva e a convexidade negativa nas regiões em que o resgate é provável (Capítulo 5). Muitos contratos de crédito, de seguro e de investimento têm opções implícitas, e a #strong[teoria de opções reais] (Dixit e Pindyck, 1994) estende a lógica a decisões de investimento: a flexibilidade de esperar, expandir ou abandonar um projeto tem valor, o que torna a regra "invista se VPL > 0" incompleta quando há incerteza e irreversibilidade.

=== 14.9 Limitações e usos

- *Risco de modelo*: volatilidade constante, saltos e custos de transação tornam a réplica imperfeita.
- *Liquidez*: o #emph[bid-ask] de opções fora do dinheiro e de longo prazo é grande e afeta o resultado efetivo.
- *Exercício e atribuição*: lançadores de opções americanas podem ser designados a qualquer momento.
- *Usos legítimos*: proteção de carteiras e de fluxos de caixa (puts e #emph[collars]), geração de renda (lançamento coberto, com ciência da renúncia ao potencial de alta), expressão de visões sobre volatilidade e construção de retornos assimétricos.

#resumo[
  Sem modelo, a ausência de arbitragem fornece limites de preço, a paridade put-call e a prova de que a call americana sem dividendos não se exerce antes. O modelo binomial precifica por replicação e probabilidade neutra ao risco, sem depender da probabilidade real, e trata opções americanas. Black-Scholes-Merton obtém a EDP por hedge instantâneo e a fórmula como esperança descontada sob $Q$; as gregas medem sensibilidades e se relacionam por $Theta + 1/2 sigma^2 S^2 Gamma + r S Delta = r V$. O #emph[smile] da volatilidade implícita mostra as limitações da lognormalidade. A teoria de opções ilumina também o capital próprio alavancado, títulos com opções embutidas e decisões de investimento.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Confundir o prêmio da opção com uma probabilidade de ganho, ou o delta com a probabilidade exata de exercício.
  - Usar a volatilidade histórica no lugar da implícita (ou vice-versa) sem dizer qual hipótese está em jogo.
  - Subestimar o risco do vendedor de opções: a perda é limitada para o comprador e potencialmente ilimitada para o vendedor a descoberto.
]

#exercicios[
  + Desenhe o resultado, no vencimento, de uma compra de call de $K = 100$ com prêmio 10, e de uma put de $K = 100$ com prêmio 6, combinadas (#emph[straddle]). Determine os pontos de equilíbrio.
  + Prove, usando carteiras, que uma call europeia sobre ativo sem dividendos vale ao menos $S - K e^(-r T)$.
  + Com $S = 50$, $K = 50$, $r = "6%"$ (contínua), $T = "0,5"$ e call europeia a 4,00, use a paridade para obter o valor da put correspondente.
  + No modelo binomial de um período com $S = 50$, $u = "1,2"$, $d = "0,9"$, $r = "4%"$ e $K = 50$, calcule $q$, o preço da call e o delta.
  + No exemplo de dois períodos, calcule o valor da call americana (sobre ativo sem dividendos) e compare com o da europeia.
  + Explique por que a probabilidade real de alta não afeta o preço da opção no modelo binomial, mas afeta o valor esperado do resultado da posição.
  + Para $S = 100$, $K = 100$, $T = 1$, $r = "5%"$ e $sigma = "20%"$, o delta da call é 0,637 e o gama, 0,01876. Estime a variação do preço da call se o ativo cair 4.
  + Um gestor vendeu 2.000 calls com $Delta = "0,52"$. Quantas ações deve manter para ficar neutro em delta? O que acontece com seu delta se o ativo subir, e por quê?
  + Um prêmio de put OTM é maior do que o de Black-Scholes com $sigma$ ATM. O que isso sugere sobre a distribuição que o mercado atribui ao ativo?
  + No modelo de Merton, o que acontece com o valor do capital próprio e com o da dívida quando a volatilidade dos ativos da firma aumenta? Interprete em termos de incentivos.
]

