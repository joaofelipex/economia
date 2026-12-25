= Economia, Juros e Matemática Financeira

#objetivos(
  [Explicar por que o mercado financeiro existe e como ele conecta poupadores e tomadores.],
  [Distinguir regimes de capitalização, tipos de taxa e convenções de contagem de tempo.],
  [Deduzir e aplicar as fórmulas de valor futuro, valor presente, séries, perpetuidades e amortização.],
  [Avaliar financiamentos e projetos com VPL, TIR, payback e CET.],
  [Ler os principais indexadores brasileiros (Selic, CDI, IPCA, IGP-M, TR) e usá-los corretamente.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Leis, normas e dados de mercado citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Confirme valores e redações vigentes antes de usá-los em decisões ou provas.
]

== Contexto e Conceitos

=== A economia como pano de fundo

A economia estuda como sociedades administram recursos *escassos* para atender necessidades ilimitadas. Dois conceitos ancoram todo o estudo de finanças: a *escassez*, que obriga a escolher, e o *custo de oportunidade*, que é o valor da melhor alternativa abandonada a cada escolha. Aplicar R\$ 1.000 em um título significa abrir mão do consumo imediato e de qualquer outro uso do dinheiro; o juro é, entre outras coisas, a compensação por essa renúncia.

Os agentes econômicos são quatro: *famílias* (consomem e poupam), *empresas* (produzem e investem), *governo* (arrecada, gasta e regula) e *setor externo* (exporta, importa e envia capital). O fluxo circular da renda liga todos eles: famílias oferecem trabalho e recebem salários; empresas vendem bens e recebem pagamentos; o governo cobra tributos e devolve serviços; o exterior compra e vende. O *poupador líquido* (superavitário) tem renda maior que o gasto; o *tomador líquido* (deficitário) gasta mais do que ganha. O mercado financeiro faz a ponte entre os dois.

=== Para que existe o mercado financeiro

#tabela(
  columns: (auto, 1.7fr),
  header: ([Função], [O que resolve]),
  [Transferência de recursos no tempo e no espaço], [Quem tem sobra empresta a quem tem falta; capital flui para os melhores usos],
  [Formação de preços], [Juros, câmbio e preços de ativos resumem informação e expectativas],
  [Transferência e divisão de risco], [Seguros, derivativos e diversificação distribuem riscos a quem melhor os suporta],
  [Liquidez], [Permite converter ativos em dinheiro sem grande perda],
  [Eficiência nos pagamentos], [Sistemas de pagamento reduzem o custo de transacionar],
  [Informação e monitoramento], [Bancos, agências de rating e reguladores reduzem assimetria de informação],
)

*Intermediação direta* ocorre quando o tomador vende títulos ao investidor no mercado de capitais (ações, debêntures), com apoio de corretoras e bancos de investimento. *Intermediação indireta* ocorre quando um banco capta recursos de poupadores (depósitos, CDBs) e empresta a tomadores; o poupador não sabe quem recebeu seu dinheiro, e o banco assume o risco do crédito.

=== De onde vêm os juros

Os juros remuneram três coisas: a *preferência pelo consumo presente* (a pessoa prefere dispor hoje do que amanhã), o *risco* (de calote e de perda de valor) e a *perda de poder de compra* causada pela inflação. A história do tema é antiga: Aristóteles e a Igreja medieval condenavam a usura; economistas clássicos viram os juros como o preço do capital; Irving Fisher formalizou a ligação entre taxa nominal, real e inflação (1930); Keynes enfatizou a *preferência pela liquidez*, segundo a qual os juros remuneram quem abre mão da liquidez. No Brasil, juros e inflação são parte central da história econômica do século XX (ver o capítulo sobre História e Crises).

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Capital (principal, valor presente)], [Valor aplicado ou emprestado na data inicial],
  [Montante (valor futuro)], [Capital mais juros ao fim do prazo],
  [Juros], [Remuneração do capital pelo tempo; $J = M - C$],
  [Taxa de juros], [Juros por unidade de capital em um período; ex.: 1% ao mês],
  [Período e prazo], [Unidade de tempo da taxa e duração total da operação],
  [Capitalização], [Incorporação dos juros ao capital para o próximo período],
  [Taxa nominal, efetiva, real e aparente], [Contratada; efetivamente obtida; descontada da inflação; sem descontar a inflação],
  [Taxa proporcional e equivalente], [Proporcional: dividida linearmente; equivalente: leva ao mesmo montante],
  [Taxa over], [Taxa ao mês expressa para dias úteis, usada em mercado monetário (hoje menos usada)],
  [Indexador], [Variável que corrige o valor (CDI, Selic, IPCA, IGP-M, TR, dólar)],
  [Spread], [Taxa adicional acima do indexador ou do custo de captação],
  [Desconto], [Abatimento do valor de um título antecipado até a data de pagamento],
  [Valor presente e valor futuro], [Equivalentes de um fluxo em datas diferentes à luz de uma taxa],
  [Fluxo de caixa], [Sequência de pagamentos e recebimentos no tempo],
  [Série (anuidade)], [Fluxo de pagamentos regulares],
  [Perpetuidade], [Série sem fim],
  [Amortização], [Redução do saldo devedor],
  [VPL, TIR, payback], [Medidas de avaliação de projetos],
  [CET], [Custo Efetivo Total do crédito, com todos os encargos],
  [Taxa mínima de atratividade], [Retorno mínimo exigido para aceitar um projeto],
)

== Mecânica Detalhada

=== Regimes de capitalização

- *Juros simples:* Os juros de cada período incidem apenas sobre o capital inicial. O crescimento é *linear*. É usado em operações curtas e em convenções específicas (por exemplo, juros de mora e algumas conversões de taxa).
- *Juros compostos:* Os juros de cada período incidem sobre o capital mais os juros acumulados (juros sobre juros). O crescimento é *exponencial*; é o regime-padrão do mercado financeiro.
- *Capitalização contínua:* Caso-limite em que os juros são incorporados a cada instante; o montante é $C e^(r t)$. É muito usada em precificação de derivativos e em teoria financeira.

=== Convenções de contagem de tempo

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Convenção], [Regra], [Onde aparece]),
  [Dias úteis (base 252)], [O ano tem 252 dias úteis; fator = $(1 + i)^("du" / 252)$], [CDI, DI futuro, títulos públicos prefixados e pós-fixados],
  [Dias corridos (base 365)], [Contagem de dias do calendário], [IR sobre renda fixa (faixas de prazo), juros de mora],
  [Ano comercial (base 360) e mês de 30 dias], [Simplificação usada em alguns contratos e no desconto comercial], [Desconto de duplicatas, cálculo de alguns juros],
  [Mês de aniversário], [Rendimento creditado na data de aniversário da aplicação], [Poupança],
)

A escolha da convenção altera o resultado. Um CDB de 252 dias úteis não rende o mesmo que um de 365 dias corridos se as duas bases forem confundidas; leia sempre o contrato.

=== Os tipos de taxa

*Nominal* é a taxa contratada, quando o período de capitalização difere do da taxa (12% ao ano capitalizados mensalmente). *Efetiva* é a taxa que realmente rende no período, já considerando a capitalização. *Real* desconta a inflação. *Aparente* é o mesmo que nominal quando contrastada com a real. Uma taxa *proporcional* só é equivalente em juros simples; em juros compostos, a equivalência exige potência.

=== Indexadores e referências brasileiras

#tabela(
  columns: (auto, 1.4fr, auto, 1.3fr),
  header: ([Indexador], [O que mede], [Quem divulga], [Uso]),
  [Selic meta], [Taxa básica definida pelo Copom], [BCB], [Política monetária; referência para o mercado],
  [Selic over], [Taxa média diária das operações com títulos públicos], [BCB], [Remuneração do Tesouro Selic],
  [CDI], [Taxa média dos empréstimos interbancários de 1 dia], [B3], [CDB, fundos, LCI, LCA],
  [IPCA], [Inflação ao consumidor (famílias de 1 a 40 salários mínimos)], [IBGE], [Meta de inflação; títulos IPCA+],
  [INPC], [Inflação para famílias de menor renda], [IBGE], [Reajustes salariais],
  [IGP-M], [Índice geral com forte peso de preços no atacado], [FGV], [Aluguéis e contratos de longo prazo],
  [TR], [Taxa referencial calculada pelo BCB], [BCB], [FGTS, poupança, financiamentos imobiliários],
  [TLP / TJLP], [Taxa de longo prazo e taxa de juros de longo prazo], [BCB/CMN], [Empréstimos de longo prazo (BNDES); base do limite do JCP],
  [PTAX], [Cotação média do dólar no dia], [BCB], [Liquidação de contratos de câmbio e derivativos],
)

*Selic e CDI:* a Selic over e o CDI caminham quase juntos (o CDI costuma ficar 0,10 ponto percentual abaixo da Selic meta). *IPCA e IGP-M:* medem coisas diferentes e podem divergir muito em períodos de câmbio instável.

=== Taxa mensal, diária e acumulada

Para converter taxas, usa-se a *equivalência composta*. A taxa diária do CDI (em dias úteis) se obtém de $(1 + "CDI")^(1 / 252) - 1$. Com CDI de 13,65% ao ano, a taxa diária é cerca de *0,0508%* e a mensal (21 dias úteis) de *1,0720%*.

=== Arredondamento e truncamento

Mercados regulados usam *regras de arredondamento* específicas (por exemplo, truncamento de casas decimais no preço de títulos públicos). Em cálculos de estudo, mantenha casas decimais suficientes e arredonde apenas no resultado final: o erro acumulado pode ser relevante em operações grandes.

== Matemática Financeira

=== Valor futuro e valor presente

*Juros simples.* O juro de um período é $J_1 = C i$; em $n$ períodos, $J = C i n$ e $M = C(1 + i n)$.

*Juros compostos.* Ao fim do período 1, o montante é $C(1 + i)$. Ele é o capital do período 2, que rende $C(1 + i) i$, resultando em $C(1 + i)^2$. Por indução, após $n$ períodos:
$ M = C (1 + i)^n #h(2em) C = M / (1 + i)^n $
A segunda equação é o *valor presente*: o capital que, aplicado à taxa $i$ por $n$ períodos, gera $M$.

*Capitalização contínua.* Divida o ano em $m$ períodos e aplique a taxa nominal $r$: $M = C (1 + r / m)^(m t)$. Quando $m arrow.r infinity$, $(1 + r / m)^m arrow.r e^r$ e
$ M = C e^(r t) $

=== Equivalência de taxas

Duas taxas $i_a$ (por período maior, com $k$ subperíodos) e $i_s$ (por subperíodo) são equivalentes se $(1 + i_a) = (1 + i_s)^k$. Logo
$ i_s = (1 + i_a)^(1 / k) - 1 #h(2em) i_a = (1 + i_s)^k - 1 $
Uma *taxa nominal* $j$ com $m$ capitalizações por ano tem *efetiva anual* $(1 + j / m)^m - 1$. Exemplo: 12% ao ano capitalizados mensalmente: $(1 + 0,12 / 12)^(12) - 1 = 12,68\%$.

=== Taxa real e de Fisher

Se o capital cresce à taxa nominal $n$ e os preços crescem $pi$, o poder de compra cresce $(1 + n) / (1 + pi)$. A *taxa real* é
$ r = (1 + n) / (1 + pi) - 1 #h(2em) "e, equivalentemente," #h(2em) (1 + n) = (1 + r)(1 + pi) $
Quando $r$ e $pi$ são pequenos, $n approx r + pi$, mas essa aproximação superestima o ganho real.

=== O tempo para dobrar o capital

Resolva $C (1 + i)^n = 2 C$: $n = ln 2 / ln(1 + i)$. Como $ln(1 + i) approx i$ para $i$ pequeno e $ln 2 approx 0,693$, tem-se $n approx 69,3 / i$ (com $i$ em %); o valor 72 é usado por ter mais divisores e melhor ajuste em taxas de 5% a 12%. Para 12%: $72 / 12 = 6$ anos (exato: 6,12).

=== Desconto

O *desconto racional (composto)* usa $V = N / (1 + i)^n$; o *desconto comercial (simples, "por fora")* usa $D = N d n$ e $V = N(1 - d n)$. O comercial resulta em desconto maior e equivale a uma taxa efetiva maior que $d$.

=== Séries uniformes (anuidades)

Considere $n$ pagamentos iguais $P$ ao fim de cada período, taxa $i$ (*série postecipada*). O valor presente é a soma dos valores presentes de cada parcela:
$ "VP" = P / (1 + i) + P / (1 + i)^2 + dots.c + P / (1 + i)^n $
Trata-se de uma progressão geométrica de razão $1 / (1 + i)$; sua soma é
$ "VP" = P times (1 - (1 + i)^(-n)) / i $
Isolando $P$, tem-se a *parcela* de um financiamento: $P = "VP" times i / (1 - (1 + i)^(-n))$. Para o valor futuro, multiplique o VP por $(1 + i)^n$:
$ "VF" = P times ((1 + i)^n - 1) / i $
Se os pagamentos ocorrem no início de cada período (*série antecipada*), multiplique o resultado por $(1 + i)$.

=== Perpetuidades

Se $n arrow.r infinity$ e $i > 0$, $(1 + i)^(-n) arrow.r 0$ e $"VP" = P / i$. Se o pagamento cresce à taxa $g < i$, o valor presente é $P_1 / (i - g)$, em que $P_1$ é o primeiro pagamento (base do modelo de Gordon).

=== Sistemas de amortização

- *Price (francês):* parcelas constantes $P$. Juros do período $k$: $J_k = i times S_(k-1)$; amortização $A_k = P - J_k$; saldo $S_k = S_(k-1) - A_k$. O saldo após $k$ pagamentos é $S_k = "VP"(1 + i)^k - P ((1 + i)^k - 1) / i$.
- *SAC:* amortização constante $A = "VP" / n$; juros $J_k = i (n - k + 1) A$; parcela $P_k = A + J_k$, decrescente em progressão aritmética.
- *Americano:* paga-se só juros e devolve o principal no fim; usado em debêntures e títulos com cupom.
- *SAM (misto):* média entre Price e SAC.

=== Avaliação de fluxos: VPL, TIR e payback

O *VPL* de um projeto com fluxos $F_0, F_1, dots, F_n$ (em que $F_0 < 0$ é o investimento) à taxa $k$ é
$ "VPL" = sum_(t=0)^n F_t / (1 + k)^t $
A *TIR* é a taxa $r$ tal que $"VPL"(r) = 0$. Regra: se $"VPL" > 0$ (ou TIR $> k$), o projeto cria valor. O *payback* é o tempo para recuperar o investimento (simples ou descontado). *Armadilhas:* fluxos que trocam de sinal mais de uma vez podem ter *várias TIRs*; ao comparar projetos mutuamente exclusivos, o VPL é mais confiável.

=== CET e taxa efetiva de um empréstimo

O CET é a taxa $i$ que iguala o valor líquido efetivamente recebido ao valor presente das parcelas: $"VP"_("líq") = sum P_t / (1 + i)^t$, em que $"VP"_("líq")$ desconta tarifas, IOF e seguros financiados.

== Exemplos Graduados

=== Nível 1 — Simples versus composto

*R\$ 10.000 a 10% ao ano por 5 anos.* Juros simples: $10.000 times (1 + 0,10 times 5) = 15.000$. Juros compostos: $10.000 times 1,10^5 = 16.105,10$. A diferença de R\$ 1.105,10 é *juros sobre juros*. Em capitalização contínua com 10% a.a., $100 times e^(0,10) = 110,52$ (contra 110,00 em juros compostos anuais, a diferença surge pela capitalização instantânea).

=== Nível 2 — Equivalência, nominal e real

- *Taxa efetiva de um nominal:* 12% a.a. capitalizados mensalmente rendem $12,68\%$; capitalizados diariamente (365), $12,75\%$; contínua, $e^(0,12) - 1 = 12,75\%$.
- *Mensal de 18% a.a.:* $(1,18)^(1 / 12) - 1 = 1,3888\%$ (não 1,5%).
- *Real:* 14,75% de retorno nominal e IPCA de 4,5%: $1,1475 / 1,045 - 1 = 9,81\%$ (subtração simples daria 10,25%).
- *Selic de 15% com IPCA de 5%:* juro real de $1,15 / 1,05 - 1 = 9,52\%$.
- *Desconto:* duplicata de R\$ 10.000 com vencimento em 90 dias. Desconto comercial de 3% a.m.: $D = 10.000 times 0,03 times 3 = 900$ e valor liberado de R\$ 9.100. Desconto racional composto de 3% a.m.: $V = 10.000 / 1,03^3 = 9.151,42$ (desconto de R\$ 848,58). O "por fora" cobra mais.

=== Nível 3 — Financiamento: Price versus SAC

Financiamento de *R\$ 100.000* em *36 meses* a *1,5% ao mês*.
- *Price:* $P = 100.000 times 0,015 / (1 - 1,015^(-36)) = "R\$" 3.615,24$; total pago R\$ 130.148,62, com juros de R\$ 30.148,62. Saldo devedor após 12 parcelas: R\$ 72.414,71 (amortizou-se apenas R\$ 27.585,29 em um ano).
- *SAC:* amortização de R\$ 2.777,78; primeira parcela $2.777,78 + 1.500 = 4.277,78$; última $2.777,78 + 41,67 = 2.819,44$; total pago R\$ 127.750,00, juros de R\$ 27.750,00.
O SAC custa R\$ 2.398,62 a menos, mas exige renda maior no início; a Price libera o orçamento no começo e cobra mais juros no total.

=== Nível 4 — Decisões de projeto, aposentadoria e crédito

- *VPL e TIR:* projeto de R\$ 10.000 com retornos de R\$ 4.000, R\$ 4.500 e R\$ 5.000 nos anos 1 a 3, à taxa de 10%: VPL $= 1.111,95$ e TIR $= 15,98\%$ ao ano; payback simples de 2,3 anos.
- *Duas TIRs:* fluxos $-1.000$, $+2.500$, $-1.550$ têm TIR de $13,82\%$ e de $36,18\%$ (raízes de $-1.550 x^2 + 2.500 x - 1.000 = 0$ com $x = 1 / (1 + r)$): a TIR é ambígua, e o VPL é o critério seguro.
- *Aposentadoria:* para acumular R\$ 1.800.000 em 30 anos com retorno real de 4% ao ano (0,3274% ao mês), o aporte mensal em valores de hoje é de $1.800.000 times 0,003274 / (1,003274^(360) - 1) approx "R\$" 2.626,70$.
- *Perpetuidade:* um aluguel líquido de R\$ 5.000 por mês, com taxa de 0,8% ao mês, vale $5.000 / 0,008 = "R\$" 625.000$; se o aluguel cresce 0,2% ao mês, vale $5.000 / (0,008 - 0,002) approx "R\$" 833.333$.
- *CET:* empréstimo de R\$ 10.000 em 12 parcelas de R\$ 950: taxa de 2,08% ao mês (27,96% ao ano). Se R\$ 300 de IOF e tarifas forem descontados na liberação (recebe R\$ 9.700), o CET sobe para 2,58% ao mês (*35,70% ao ano*).

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Alemanha, 1923], [Hiperinflação: preços dobravam em dias; poupanças em marcos foram destruídas], [Taxa nominal alta pode ser real negativa; inflação destrói poupança],
  [EUA, 1979–1981], [O Fed elevou os juros a cerca de 20% para combater a inflação (era Volcker), causando recessão], [Política monetária restritiva custa crescimento, mas pode ancorar expectativas],
  [Brasil, 1990], [Plano Collor: bloqueio de ativos financeiros por 18 meses], [Risco institucional existe; rentabilidade nominal não garante acesso ao capital],
  [Brasil, 1994], [Plano Real encerra a hiperinflação com URV e âncora cambial], [Estabilidade de preços muda o cálculo de investimento e crédito],
  [Europa e Japão, 2014–2022], [Taxas de juros negativas em alguns títulos soberanos], [A taxa pode ser menor que zero; a matemática continua valendo],
  [Brasil, 2021–2025], [A Selic subiu de 2% para 15% ao ano ao longo do ciclo, com juros reais elevados], [Juros altos mudam preços de todos os ativos e a atratividade da renda fixa],
  [Brasil, rotativo do cartão], [Taxas médias do rotativo acima de 400% ao ano em anos recentes; a Lei 14.690/2023 limitou os encargos totais a 100% do valor original da dívida], [Taxas mensais "pequenas" geram valores anuais enormes],
)

Os fatos acima são resumos de episódios amplamente noticiados; confira dados e datas em fontes primárias antes de citar.

== Comparativos e Quando Usar Cada Ferramenta

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Regime ou sistema], [Característica], [Vantagem], [Cuidado]),
  [Juros simples], [Crescimento linear], [Cálculo fácil para prazos curtos], [Subestima o crescimento em prazos longos],
  [Juros compostos], [Crescimento exponencial], [Padrão de mercado e correto para o longo prazo], [Exige potências e cuidado com bases],
  [Contínuo], [Limite com capitalização instantânea], [Elegante em teoria e derivativos], [Raro em contratos],
  [Price], [Parcela fixa], [Previsibilidade do fluxo], [Amortiza lentamente no início],
  [SAC], [Amortização fixa], [Menos juros totais], [Parcela inicial maior],
  [Americano], [Só juros e principal no fim], [Fluxo leve no período], [Exige poupar o principal],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Critério de decisão], [Quando usar], [Limite]),
  [VPL], [Padrão para decidir projetos], [Depende da taxa de desconto escolhida],
  [TIR], [Comunicação intuitiva (um percentual)], [Múltiplas TIRs; pode enganar ao comparar projetos],
  [Payback], [Risco de liquidez e caixa], [Ignora fluxos após a recuperação],
  [Índice de lucratividade], [Ranking com capital limitado], [Ignora escala],
)

#tabela(
  columns: (auto, 1.7fr),
  header: ([Dado em %], [Como ler]),
  [Taxa "a.a."], [Efetiva anual, salvo menção a "nominal"],
  [Taxa "a.m."], [Efetiva mensal; converta antes de comparar],
  ["% do CDI"], [Percentual aplicado à taxa diária do CDI],
  ["IPCA + x%"], [Inflação mais taxa real fixa, em composição],
  [CET], [Custo total, incluindo encargos, usado para comparar propostas],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Dividir ou multiplicar taxas compostas linearmente (12% ao ano ÷ 12 ≠ taxa mensal equivalente).
2. Comparar taxas de períodos diferentes sem converter.
3. Subtrair inflação da taxa nominal em vez de usar $(1 + n) / (1 + pi) - 1$.
4. Esquecer a base de contagem (252 dias úteis versus 365 dias corridos).
5. Escolher financiamento pela parcela, sem olhar o CET e o total pago.
6. Usar a TIR sem verificar múltiplas raízes e escala do projeto.
7. Ignorar que a série antecipada vale $(1 + i)$ a mais que a postecipada.
8. Arredondar cedo demais em contas encadeadas.

*Casos-limite*
- *Taxa zero ou negativa:* as fórmulas de séries têm divisão por $i$; para $i = 0$, $"VP" = n P$.
- *Perpetuidade com $g >= i$:* a fórmula não converge; o valor teórico é infinito e o modelo é inaplicável.
- *Taxa de juros muito alta e prazo longo:* os valores crescem de modo explosivo, com sensibilidade extrema a pequenas mudanças da taxa.
- *Fim de semana e feriado:* o vencimento corre para o dia útil seguinte, e o número de dias úteis muda.
- *Capitalização em frações de período:* para prazos não inteiros, use potência fracionária, não juros simples.
- *Tarifas financiadas:* se o cliente financia o IOF e as tarifas, o capital inicial da operação já os inclui, mas a taxa contratada pode ser menor que o CET.

== Exercícios

*Nível 1 — Básico*
1. Qual o montante de R\$ 5.000 a 14% ao ano em 3 anos, a juros compostos?
2. Qual o valor presente de R\$ 20.000 a receber em 3 anos, descontado a 8% ao ano?
3. Converta 18% ao ano em taxa mensal equivalente.
4. Um título rende 9% ao ano e a inflação é de 4%. Qual a taxa real?
5. Quanto rende R\$ 10.000 a 10% ao ano em 5 anos em juros simples e em compostos?
6. Aplique a regra dos 72 para 12% e 6% ao ano.
7. Qual a taxa efetiva anual de 12% a.a. capitalizados mensalmente?
8. Por que $12\% div 12 = 1\%$ ao mês não é a taxa equivalente composta?

*Nível 2 — Intermediário*
9. Aportes mensais de R\$ 300 a 1% ao mês por 60 meses: qual o valor futuro?
10. Parcela de um financiamento de R\$ 100.000 em 36 meses a 1,5% ao mês (Price).
11. Primeira e última parcelas do mesmo financiamento no SAC.
12. Duplicata de R\$ 10.000, 90 dias, desconto comercial de 3% ao mês. Valor líquido? Compare com o desconto racional composto.
13. VPL de um projeto de R\$ 10.000 com fluxos de R\$ 4.000, R\$ 4.500 e R\$ 5.000, a 10% ao ano.
14. Qual o valor de uma perpetuidade de R\$ 5.000 por mês a 0,8% ao mês? E se crescer 0,2% ao mês?
15. Calcule a taxa diária do CDI para uma taxa de 13,65% ao ano (252 dias).
16. Selic de 15% e IPCA de 5%: juro real.

*Nível 3 — Avançado*
17. Deduza a fórmula do valor presente de uma série postecipada.
18. Mostre que $n = ln 2 / ln(1 + i)$ para dobrar o capital e verifique a regra dos 72 em 20%.
19. Fluxos $-1.000$, $+2.500$, $-1.550$: calcule as TIRs.
20. Empréstimo de R\$ 10.000 em 12 parcelas de R\$ 950: calcule a taxa mensal e a anual; depois, com R\$ 300 de encargos descontados na liberação, o CET.
21. Saldo devedor após 12 parcelas no financiamento da questão 10.
22. Para acumular R\$ 1.800.000 em 360 meses com retorno real de 4% ao ano, qual o aporte mensal?

== Gabarito Comentado

*Nível 1*
1. $5.000 times 1,14^3 = "R\$" 7.407,72$.
2. $20.000 / 1,08^3 = "R\$" 15.876,64$.
3. $1,18^(1 / 12) - 1 = 1,3888\%$ ao mês.
4. $1,09 / 1,04 - 1 = 4,81\%$.
5. Simples: R\$ 15.000; compostos: R\$ 16.105,10.
6. 12%: 6 anos (exato 6,12); 6%: 12 anos (exato 11,90).
7. $(1 + 0,12 / 12)^(12) - 1 = 12,68\%$.
8. Porque os juros se acumulam sobre os juros; a equivalência composta exige $(1,12)^(1 / 12) - 1 = 0,9489\%$ ao mês (para 12% efetivos) ou $12,68\%$ (se 1% for a taxa mensal).

*Nível 2*
9. $300 times (1,01^(60) - 1) / 0,01 = "R\$" 24.500,90$ (aportado R\$ 18.000).
10. *R\$ 3.615,24.*
11. Primeira: R\$ 4.277,78; última: R\$ 2.819,44.
12. Comercial: $10.000 times (1 - 0,03 times 3) = 9.100$. Racional: $10.000 / 1,03^3 = 9.151,42$; a diferença de R\$ 51,42 é a vantagem do desconto composto para o cliente.
13. *R\$ 1.111,95* (positivo: aceita).
14. $5.000 / 0,008 = 625.000$; com crescimento: $5.000 / 0,006 approx 833.333$.
15. $1,1365^(1 / 252) - 1 approx 0,0508\%$ ao dia útil.
16. $1,15 / 1,05 - 1 = 9,52\%$.

*Nível 3*
17. VP é a soma da P.G. de primeiro termo $P / (1 + i)$ e razão $q = 1 / (1 + i)$: $S = a_1 (1 - q^n) / (1 - q)$. Como $1 - q = i / (1 + i)$, $S = P / (1 + i) times (1 - (1 + i)^(-n)) times (1 + i) / i = P (1 - (1 + i)^(-n)) / i$.
18. De $(1 + i)^n = 2$, vem $n = ln 2 / ln(1 + i)$. Em 20%: $0,6931 / 0,1823 = 3,80$ anos; a regra dá $72 / 20 = 3,6$ (erro de 5%; a regra funciona melhor entre 5% e 12%).
19. Com $x = 1 / (1 + r)$: $-1.550 x^2 + 2.500 x - 1.000 = 0$, $x = (2.500 plus.minus sqrt(2.500^2 - 4 times 1.550 times 1.000)) / 3.100$, resultando em $r = 13,82\%$ e $r = 36,18\%$.
20. Taxa: *2,08% ao mês* (27,96% ao ano); CET com R\$ 9.700 líquidos: *2,58% ao mês* (35,70% ao ano).
21. $S_(12) = 100.000 times 1,015^(12) - 3.615,24 times (1,015^(12) - 1) / 0,015 approx "R\$" 72.414,71$.
22. $i = 1,04^(1 / 12) - 1 = 0,3274\%$; $P = 1.800.000 times i / ((1 + i)^(360) - 1) approx "R\$" 2.626,70$.


== Resolvendo na Planilha: PGTO, TAXA, NPER e XTIR

Quase todo problema de matemática financeira se resolve com as funções de planilha, que correspondem às fórmulas do capítulo: *VP* (valor presente), *VF* (valor futuro), *PGTO* (prestação), *TAXA* (taxa de juros que fecha a conta), *NPER* (número de períodos) e *TIR* ou *XTIR* (taxa interna de retorno para fluxos regulares ou com datas irregulares). A lógica é sempre a mesma: quatro das cinco grandezas (valor presente, valor futuro, prestação, taxa e prazo) determinam a quinta, e o *sinal* distingue entrada e saída de caixa (o que você paga é negativo, o que recebe é positivo).

=== Descobrindo a taxa de um financiamento

Um financiamento de R\$ 80.000 em 36 prestações de R\$ 3.000: qual a taxa? A equação $80.000 = 3.000 times (1 - (1 + i)^(-36)) / i$ não tem solução algébrica simples, mas a função *TAXA* (ou uma busca numérica) dá $i approx 1,72%$ ao mês, ou $(1,0172)^(12) - 1 approx 22,7%$ ao ano (e não 20,7% ao ano, que seria a taxa nominal $12 times 1,72%$). *A taxa efetiva anual é maior que a nominal*, e o contrato deve informar o CET.

=== Quanto tempo para atingir uma meta

Poupando R\$ 1.500 por mês a 0,7% ao mês, em quanto tempo se chega a R\$ 300.000? $ n = ln(1 + "VF" dot i / "PMT") / ln(1 + i) $. Aqui $n approx 125,5$ meses, ou *10,5 anos*. A função *NPER* dá o mesmo resultado, e uma planilha permite testar o efeito de aumentar o aporte ou de obter um retorno maior.

=== Fluxos com datas irregulares: XTIR

Quando os fluxos não são mensais (aportes e resgates em datas variadas, como em um fundo ou em um investimento imobiliário), a *TIR* simples não serve, pois assume períodos iguais; usa-se a *XTIR*, que desconta cada fluxo pelo número de *dias* ($ "VPL" = sum C_t / (1 + r)^(d_t / 365) $). Exemplo: aportes de R\$ 10.000 em 10/01/2024 e R\$ 5.000 em 05/07/2024, e resgates de R\$ 4.000 em 20/03/2025 e R\$ 14.000 em 15/01/2026: a taxa efetiva que zera o valor presente é de cerca de *11,6% ao ano*. A XTIR é a medida correta do *retorno do investidor* quando ele escolhe quando entrar e sair.

=== Prestação e sensibilidade

A função *PGTO* calcula a prestação: um financiamento de R\$ 200.000 em 240 meses a 0,9% ao mês tem prestação de cerca de *R\$ 2.037* (sistema Price). Variar a taxa ou o prazo e observar a prestação e o *total pago* é a melhor maneira de entender o custo do crédito; as funções valem para o sistema Price, e SAC e outros sistemas exigem montar a tabela de amortização.

== Retorno Real Líquido: Inflação e Imposto Corroem o Resultado

=== A conta em duas etapas

O retorno que importa é o *real líquido*: depois do imposto e da inflação. O imposto incide sobre o ganho *nominal* e a inflação corrói o poder de compra do total. Para um investimento que rende 12% ao ano com imposto de 15% sobre o ganho, o retorno nominal líquido é $12% times (1 - 15%) = 10,2%$. O retorno real líquido é $ r_"real" = (1 + r_"líq") / (1 + pi) - 1 $. A tabela mostra o efeito de diferentes taxas de inflação:

#tabela(
  columns: (auto, auto, auto),
  header: ([Inflação], [Retorno nominal líquido], [Retorno real líquido]),
  [3,0%], [10,20%], [6,99%],
  [4,5%], [10,20%], [5,45%],
  [6,0%], [10,20%], [3,96%],
  [8,0%], [10,20%], [2,04%],
)

=== O que a tabela ensina

*O imposto incide sobre o ganho nominal, que inclui a inflação*: com inflação de 8%, o investidor paga imposto sobre 12% de ganho quando parte dele só repõe a inflação, e o retorno real líquido cai para 2,04%. Por isso aplicações *isentas* (LCI e LCA emitidas até 2026, poupança) ou com *imposto deferido* (previdência PGBL) têm vantagem maior quando a inflação sobe, e *alíquotas regressivas* com prazo premiam quem fica. Para decisões de longo prazo, converta sempre as taxas para *real líquido* antes de comparar. Os números são ilustrativos.

== "Sem Juros" não é de Graça: a Taxa Embutida no Parcelamento

=== O desconto à vista revela a taxa

Um produto de R\$ 1.000 é vendido em *n parcelas sem juros* ou *à vista com desconto*. Se o desconto à vista é de, por exemplo, 4% no caso de 3 parcelas, o consumidor que parcela está pagando uma *taxa implícita*: compra "financiada" de R\$ 960 (o preço à vista) em 3 prestações de R\$ 333,33. A taxa mensal $i$ que iguala o valor presente das parcelas (a primeira em 30 dias) ao preço à vista é a *taxa embutida*:

#tabela(
  columns: (auto, auto, auto, auto, auto),
  header: ([Parcelamento], [Desconto à vista], [Preço à vista], [Taxa mensal embutida], [Taxa anual equivalente]),
  [3x de R\$ 333,33], [4%], [R\$ 960], [2,07%], [27,9%],
  [6x de R\$ 166,67], [7%], [R\$ 930], [2,11%], [28,5%],
  [10x de R\$ 100,00], [10%], [R\$ 900], [1,96%], [26,3%],
  [12x de R\$ 83,33], [12%], [R\$ 880], [2,02%], [27,2%],
)

=== Como usar

Compare a *taxa embutida* com o que o dinheiro *renderia* (aplicando o valor à vista e pagando as parcelas) e com o custo do seu crédito: se o desconto à vista é maior que o retorno que você obteria aplicando o dinheiro, *pagar à vista compensa*; se não, o parcelamento é vantajoso. Com a *inflação* e o rendimento de uma aplicação de baixo risco, parcelar sem juros pode ser vantajoso, desde que o lojista ofereça *preço igual* à vista e a prazo (o desconto de 0% implica taxa embutida zero). Os números são ilustrativos.

== Anuidades e Perpetuidades Crescentes: Quanto Custa uma Renda que Acompanha a Inflação

=== A fórmula

Uma renda que *cresce* à taxa $g$ ao ano (por exemplo, reajustada pela inflação) tem valor presente $ "VP" = C / (r - g) [1 - ((1 + g) / (1 + r))^n] $, em que $C$ é o primeiro pagamento, $r$ a taxa de desconto e $n$ o número de pagamentos. Na *perpetuidade crescente* ($n arrow infinity$), $"VP" = C / (r - g)$, desde que $r > g$.

=== Exemplo: renda de R\$ 36.000 por ano durante 25 anos

Com taxa de desconto de 10% ao ano, a renda de R\$ 36.000 por ano, *sem reajuste*, vale R\$ 326.773 no início. Reajustada em 4% ao ano, vale R\$ 452.372: 38% a mais, o *custo de manter o poder de compra*. A tabela mostra o valor para diferentes taxas de reajuste:

#tabela(
  columns: (auto, auto),
  header: ([Reajuste anual $g$], [Valor presente da renda]),
  [0%], [R\$ 326.773],
  [2%], [R\$ 381.860],
  [4%], [R\$ 452.372],
  [6%], [R\$ 543.490],
)

Em perpetuidade, a renda crescente a 4% vale R\$ 600.000 (contra R\$ 360.000 sem reajuste). Isso mostra por que o *indexador* importa em previdência e aposentadoria: uma renda nominal fixa perde poder de compra, e o capital necessário para *protegê-la* é maior. Quando $g$ se aproxima de $r$, o valor *dispara* (3.600.000 com $g$ de 9%), e quando $g >= r$, a fórmula da perpetuidade *deixa de valer*. Os números são ilustrativos.

== Estudo de Caso Resolvido: Financiar ou Juntar Dinheiro?

*Situação.* Uma pessoa quer comprar um carro de *R\$ 60.000*. Opção A: dar *R\$ 12.000 de entrada* e financiar *R\$ 48.000 em 48 parcelas* a *1,3% ao mês*. Opção B: não financiar e *poupar* a mesma parcela mensal em um CDB com retorno líquido de *0,85% ao mês*, comprando à vista quando o saldo chegar a R\$ 60.000.

*Passo 1 — A parcela do financiamento (Price).* $P = 48.000 times 0,013 / (1 - 1,013^(-48)) = "R\$" 1.350,52$. *Total pago:* $12.000 + 48 times 1.350,52 = "R\$" 76.824,97$; os *juros* somam R\$ 16.824,97 (35% do valor financiado).

*Passo 2 — Quanto tempo leva poupar a mesma parcela.* Com aportes de R\$ 1.350,52 a 0,85% ao mês, o saldo atinge R\$ 60.000 quando $n = ln(1 + 60.000 times 0,0085 / 1.350,52) / ln(1,0085) approx 37,9$ meses. Isto é, em *cerca de 38 meses* (3 anos e 2 meses) o comprador teria o carro à vista, sem entrada e sem pagar R\$ 16.825 de juros, pagando $38 times 1.350,52 = 51.320$ do próprio bolso (os rendimentos completam o resto). Se ela também aplicasse os R\$ 12.000 que daria de entrada, o prazo cairia para cerca de 30 meses. A conta supõe que o preço do carro não suba no período.

*Passo 3 — Comparação.* Financiando, o carro vem *hoje*, e a pessoa paga R\$ 76.825 ao todo em 48 meses; poupando, ele vem *em 38 meses*, com R\$ 51.320 desembolsados. A diferença de custo é de *R\$ 25.505*, que é o preço de ter o carro 3 anos antes. Se o aporte fosse menor, por exemplo R\$ 1.017,52 (o aporte que junta R\$ 60.000 em 48 meses), o prazo se igualaria ao do financiamento, com custo total de $48 times 1.017,52 = 48.841$.

*Conclusão e sensibilidade.* O financiamento só vale quando o *benefício de ter o bem agora* (por exemplo, uso para trabalho) supera o custo financeiro; o CET deve ser comparado com o retorno líquido da poupança. Se a taxa do financiamento fosse de 0,6% ao mês (abaixo do retorno de 0,85%), financiar e investir a diferença seria vantajoso (*arbitragem de custo de capital*, comum em promoções de montadoras com taxa zero). Sempre calcule o *valor presente* das parcelas com a sua taxa de oportunidade.

== Resumo e Leituras Recomendadas

#checklist[
  - Juros remuneram preferência temporal, risco e inflação; o mercado financeiro transfere recursos, forma preços, divide riscos e dá liquidez.
  - Juros compostos: $M = C (1 + i)^n$; taxas equivalentes exigem potência; taxa real é $(1 + n) / (1 + pi) - 1$.
  - Série postecipada: $"VP" = P (1 - (1 + i)^(-n)) / i$; perpetuidade: $P / i$ (ou $P_1 / (i - g)$ se crescente).
  - Price tem parcela fixa; SAC tem amortização fixa e custa menos juros; compare pelo CET.
  - VPL positivo cria valor; TIR pode ter várias raízes; payback ignora o que vem depois.
  - Dias úteis (252) e corridos (365) coexistem no mercado; confira sempre a convenção.
]

*Leituras recomendadas*
- PUCCINI, Abelardo. _Matemática Financeira: Objetiva e Aplicada_. Saraiva.
- ASSAF NETO, Alexandre. _Matemática Financeira e suas Aplicações_. Atlas.
- BREALEY, Richard; MYERS, Stewart; ALLEN, Franklin. _Principles of Corporate Finance_. McGraw-Hill.
- FISHER, Irving. _The Theory of Interest_ (1930).
- Portais: Banco Central do Brasil (taxas e calculadora do cidadão), IBGE, FGV, B3 e ANBIMA.
