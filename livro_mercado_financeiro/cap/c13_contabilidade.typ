= Contabilidade e Demonstrações Financeiras

#objetivos(
  [Ler e relacionar Balanço, DRE, DFC, DMPL e demais demonstrações, entendendo competência versus caixa.],
  [Reconstruir a DFC a partir de variações do balanço e da DRE (método indireto) e verificar a coerência entre os demonstrativos.],
  [Calcular e interpretar indicadores de liquidez, endividamento, rentabilidade (Dupont, ROIC), prazos e fluxo de caixa livre.],
  [Identificar sinais de má qualidade dos lucros, ler notas explicativas e o parecer do auditor.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Pronunciamentos, normas e casos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*; confirme as normas do CPC e da CVM vigentes.
]

== Contexto e Conceitos

=== O que é e para que existe

A *contabilidade* registra, classifica e resume os fatos econômicos de uma entidade, gerando *demonstrações financeiras* que informam investidores, credores, administradores, reguladores e o fisco. Para quem investe, ela é a linguagem para avaliar *quanto a empresa ganha*, *quanto de caixa gera*, *quanto deve* e *quanto vale seu patrimônio*. Sem entender as demonstrações, qualquer análise de ações ou de crédito é cega.

=== Como surgiu e evoluiu

As partidas dobradas aparecem sistematizadas no tratado de *Luca Pacioli* (1494), em Veneza. A revolução industrial e as sociedades por ações criaram a necessidade de demonstrações padronizadas e auditadas. No Brasil, a *Lei 6.404/1976* disciplinou as demonstrações das S.A.; as *Leis 11.638/2007 e 11.941/2009* aproximaram a contabilidade brasileira das *IFRS* (normas internacionais), e o *CPC (Comitê de Pronunciamentos Contábeis)* edita os pronunciamentos que a CVM e o CFC adotam.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Ativo, passivo e patrimônio líquido], [Bens e direitos; obrigações com terceiros; capital dos sócios],
  [Circulante e não circulante], [Até 12 meses; além de 12 meses],
  [Receita, custo e despesa], [Entrada de benefício econômico; gasto ligado à venda; gasto do período],
  [Regime de competência], [Reconhece receitas e despesas quando o fato gerador ocorre],
  [Regime de caixa], [Reconhece quando o dinheiro entra ou sai],
  [Depreciação, amortização e exaustão], [Redução do valor de ativos físicos, intangíveis e recursos naturais],
  [Provisão e contingência], [Obrigação de valor ou prazo incerto],
  [Impairment], [Perda por redução ao valor recuperável de um ativo],
  [Goodwill], [Ágio pago em aquisições acima do valor justo dos ativos líquidos],
  [EBITDA, EBIT, LAIR], [Lucro antes de juros, impostos, depreciação e amortização; antes de juros e impostos; antes do IR],
  [NOPAT], [Lucro operacional após impostos],
  [NCG], [Necessidade de capital de giro],
  [FCO, FCI, FCF], [Fluxos de caixa operacional, de investimento e de financiamento],
  [FCL], [Fluxo de caixa livre],
  [DRA, DMPL, DVA], [Resultado abrangente; mutações do PL; valor adicionado],
  [Notas explicativas], [Informações complementares às demonstrações],
  [Parecer do auditor], [Opinião independente sobre as demonstrações],
  [IFRS e CPC], [Padrões internacionais e sua versão brasileira],
  [DFP, ITR, Formulário de Referência], [Demonstrações anuais e trimestrais e documento descritivo enviados à CVM],
  [Partes relacionadas], [Transações com controladores, coligadas e administradores],
)

== Mecânica Detalhada

=== O conjunto de demonstrações

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Demonstração], [O que mostra], [Natureza]),
  [Balanço Patrimonial], [Ativos, passivos e PL em uma data], [Fotografia],
  [DRE], [Receitas, custos, despesas e lucro em um período], [Filme (competência)],
  [DRA], [Ganhos e perdas fora da DRE (por exemplo, variações de valor justo)], [Filme],
  [DMPL], [Variações do patrimônio líquido (lucros, dividendos, aumentos de capital)], [Filme],
  [DFC], [Caixa gerado e usado por atividade], [Filme (caixa)],
  [DVA], [Riqueza criada e sua distribuição (pessoal, governo, financiadores, acionistas)], [Filme],
  [Notas explicativas], [Políticas contábeis, contingências, partes relacionadas, eventos subsequentes], [Texto e tabelas],
)

A *equação fundamental* é $"Ativo" = "Passivo" + "Patrimônio líquido"$. O lucro do período aumenta o PL (via lucros acumulados); os dividendos o reduzem.

=== O Balanço Patrimonial

- *Ativo circulante:* caixa e equivalentes, aplicações, contas a receber, estoques, impostos a recuperar.
- *Ativo não circulante:* realizável a longo prazo, investimentos, imobilizado (terrenos, máquinas), intangível (marcas, softwares, goodwill).
- *Passivo circulante:* fornecedores, obrigações trabalhistas e fiscais, empréstimos de curto prazo, parcela circulante da dívida de longo prazo.
- *Passivo não circulante:* financiamentos e debêntures de longo prazo, provisões.
- *Patrimônio líquido:* capital social, reservas de capital e de lucros, ajustes de avaliação patrimonial, lucros acumulados.

=== A DRE em 13 linhas

#tabela(
  columns: (auto, 1.7fr),
  header: ([Linha], [Conteúdo]),
  [1. Receita bruta], [Faturamento total],
  [2. (−) Deduções], [Impostos sobre vendas, devoluções e abatimentos],
  [3. (=) Receita líquida], [Base para as margens],
  [4. (−) CMV/CPV/CSP], [Custo da mercadoria, do produto ou do serviço],
  [5. (=) Lucro bruto], [Receita líquida menos custos],
  [6. (−) Despesas operacionais], [Vendas, gerais e administrativas],
  [7. (=) EBITDA], [Antes de depreciação e amortização, juros e impostos],
  [8. (−) Depreciação e amortização], [Desgaste dos ativos],
  [9. (=) EBIT], [Resultado operacional],
  [10. (±) Resultado financeiro], [Receitas menos despesas financeiras],
  [11. (=) LAIR], [Lucro antes do IR e da CSLL],
  [12. (−) IR e CSLL], [Tributos sobre o lucro (correntes e diferidos)],
  [13. (=) Lucro líquido], [Resultado final aos acionistas],
)

=== Métodos de avaliação de estoques e de depreciação

- *Estoques:* *PEPS* (primeiro a entrar, primeiro a sair) e *custo médio ponderado*; o UEPS não é permitido nas normas do CPC/IFRS. Em períodos de preços crescentes, o PEPS gera maior lucro e maior estoque.
- *Depreciação:* *linear* (custo menos valor residual dividido pela vida útil), *saldo decrescente* e *unidades produzidas*. A depreciação é *não caixa*, mas reduz o lucro tributável.
- *Impairment:* Se o valor contábil excede o valor recuperável, reconhece-se a perda.
- *Impostos diferidos:* Diferenças temporárias entre a base contábil e a fiscal geram ativos ou passivos diferidos.
- *Arrendamentos (CPC 06/IFRS 16):* O arrendatário reconhece o direito de uso e a dívida de arrendamento no balanço.

=== A DFC: método direto e indireto

A DFC explica a variação do caixa em três atividades: *operacional* (FCO), de *investimento* (FCI) e de *financiamento* (FCF). O *método indireto* parte do lucro líquido e ajusta:
$ "FCO" = "Lucro líquido" + "Depreciação" plus.minus Delta "NCG" plus.minus "outros ajustes não caixa" $
em que $Delta "NCG"$ é a variação de contas a receber, estoques e fornecedores (aumento de ativo operacional consome caixa; aumento de passivo operacional gera caixa). O *método direto* mostra recebimentos de clientes e pagamentos a fornecedores.

=== Uma empresa-exemplo: os três demonstrativos se conectam

Considere a *Alfa S.A.* (R\$ milhões). *Balanço no início do ano:* caixa 100; contas a receber 200; estoques 150; imobilizado 550 (ativo total 1.000); fornecedores 150; empréstimos 400 (100 de curto prazo e 300 de longo prazo); outras obrigações de longo prazo 50; PL 400. *DRE do ano:* receita líquida 1.000; CMV 600; despesas operacionais 200 (EBITDA 200); depreciação 50 (EBIT 150); resultado financeiro −30; LAIR 120; IR/CSLL 40; lucro líquido 80. *Eventos:* contas a receber +20, estoques +10, fornecedores +10, investimento (capex) 80, dividendos 20, amortização de empréstimos 30.

#tabela(
  columns: (1.7fr, auto),
  header: ([DFC (método indireto)], [R\$ milhões]),
  [Lucro líquido], [80],
  [(+) Depreciação], [50],
  [(−) Aumento de contas a receber], [−20],
  [(−) Aumento de estoques], [−10],
  [(+) Aumento de fornecedores], [10],
  [(=) Caixa das operações (FCO)], [110],
  [(−) Capex (compra de imobilizado)], [−80],
  [(=) Fluxo de investimento (FCI)], [−80],
  [(−) Dividendos], [−20],
  [(−) Amortização de empréstimos], [−30],
  [(=) Fluxo de financiamento (FCF)], [−50],
  [(=) Variação do caixa], [−20],
)

#tabela(
  columns: (1fr, auto, auto, auto, 1fr, auto, auto),
  header: ([Ativo], [Início], [Fim], [Δ], [Passivo e PL], [Início], [Fim]),
  [Caixa], [100], [80], [−20], [Fornecedores], [150], [160],
  [Contas a receber], [200], [220], [+20], [Empréstimos CP], [100], [100],
  [Estoques], [150], [160], [+10], [Empréstimos LP], [300], [270],
  [Imobilizado líquido], [550], [580], [+30], [Outras obrigações LP], [50], [50],
  [], [], [], [], [Patrimônio líquido], [400], [460],
  [*Total*], [*1.000*], [*1.040*], [], [*Total*], [*1.000*], [*1.040*],
)

*Verificação:* o imobilizado sobe $550 + 80 - 50 = 580$; o PL sobe $400 + 80 - 20 = 460$; o caixa final é $100 - 20 = 80$; os dois lados do balanço fecham em R\$ 1.040. *Esta é a lógica de integração dos três demonstrativos.*

=== Auditoria, parecer e divulgação

O *auditor independente* emite um *parecer*: *sem ressalva* (demonstrações adequadas), *com ressalva* (desvio relevante), *adverso* (demonstrações não representam a realidade) ou *abstenção* (não foi possível opinar). Parágrafos de *ênfase* e de *incerteza relevante sobre a continuidade operacional* são sinais de atenção. As companhias abertas enviam *ITR* (trimestral), *DFP* (anual) e o *Formulário de Referência* à CVM.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Demonstrações das S.A.], [Lei 6.404/1976 e alterações (Leis 11.638/2007 e 11.941/2009)],
  [Pronunciamentos contábeis], [CPC, em convergência com as IFRS; adotados pela CVM e pelo CFC],
  [Demonstração dos fluxos de caixa], [CPC 03 (R2)],
  [Estoques, ativo imobilizado, impairment], [CPC 16, CPC 27 e CPC 01],
  [Arrendamentos], [CPC 06 (R2), equivalente à IFRS 16],
  [Instrumentos financeiros], [CPC 48 (IFRS 9)],
  [Auditoria independente], [Normas do CFC e da CVM],
  [Divulgação de companhias abertas], [Resoluções da CVM],
)

== Matemática da Análise de Demonstrações

=== Margens e análise vertical e horizontal

$ "Margem bruta" = "Lucro bruto" / "Receita líquida" #h(2em) "Margem EBITDA" = "EBITDA" / "Receita líquida" #h(2em) "Margem líquida" = "LL" / "Receita líquida" $
A *análise vertical* expressa cada linha como percentual de uma base (receita ou ativo total); a *horizontal* compara períodos. Na Alfa: contas a receber são $220 / 1.040 = 21,2\%$ do ativo; cresceram $220 / 200 - 1 = 10\%$, mais que o ativo ($4\%$) e que os estoques ($6,7\%$).

=== Indicadores de liquidez e endividamento

#tabela(
  columns: (auto, 1.4fr, auto),
  header: ([Indicador], [Fórmula], [Alfa (fim do ano)]),
  [Liquidez corrente], [Ativo circulante ÷ Passivo circulante], [460 ÷ 260 = 1,77],
  [Liquidez seca], [(Ativo circulante − estoques) ÷ Passivo circulante], [300 ÷ 260 = 1,15],
  [Liquidez imediata], [Caixa ÷ Passivo circulante], [80 ÷ 260 = 0,31],
  [Dívida líquida], [Dívida bruta − caixa], [370 − 80 = 290],
  [Dívida líquida/EBITDA], [Dívida líquida ÷ EBITDA], [290 ÷ 200 = 1,45x],
  [Cobertura de juros], [EBIT ÷ despesa financeira], [150 ÷ 30 = 5,0x],
)

=== Rentabilidade: ROE, ROA, Dupont e ROIC

$ "ROE" = "LL" / "PL" #h(2em) "ROA" = "LL" / "Ativo" #h(2em) "ROIC" = "NOPAT" / ("PL" + "Dívida líquida") $
$ "ROE" = underbrace("LL" / "Receita", "margem") times underbrace("Receita" / "Ativo", "giro") times underbrace("Ativo" / "PL", "alavancagem") $
Na Alfa, com PL final de 460: ROE $= 80 / 460 = 17,4\%$ (18,6% sobre o PL médio de 430); ROA $= 80 / 1.040 = 7,7\%$. Dupont (PL final): $8\% times (1.000 / 1.040) times (1.040 / 460) = 8\% times 0,96 times 2,26 = 17,4\%$. *NOPAT* $= 150 times (1 - 0,34) = 99$; capital investido $= 460 + 290 = 750$; $"ROIC" = 13,2\%$. Se o WACC for de 13,5%, a empresa está *marginalmente abaixo* do custo de capital.

=== Prazos médios e ciclo financeiro

$ "PMR" = "Contas a receber" / "Receita" times 360 #h(2em) "PME" = "Estoques" / "CMV" times 360 #h(2em) "PMP" = "Fornecedores" / "Compras" times 360 $
$ "Ciclo operacional" = "PMR" + "PME" #h(2em) "Ciclo financeiro" = "PMR" + "PME" - "PMP" $
Alfa: $"PMR" = 220 / 1.000 times 360 = 79$ dias; $"PME" = 160 / 600 times 360 = 96$ dias; $"PMP" approx 160 / 600 times 360 = 96$ dias (aproximando compras por CMV): ciclo financeiro de cerca de 79 dias. Aumentar prazos de recebimento e estoques consome caixa.

=== Fluxo de caixa livre e qualidade dos lucros

$ "FCL" = "FCO" - "Capex" #h(2em) "Accruals" = ("LL" - "FCO") / "Ativo médio" $
Alfa: FCL $= 110 - 80 = 30$; accruals $= (80 - 110) / 1.020 = -2,9\%$ (negativo: o caixa excede o lucro, sinal saudável). Lucros muito acima do caixa por vários períodos (accruals positivos e crescentes) sugerem má qualidade.

=== Estoques: PEPS versus custo médio

Estoque inicial de 100 unidades a R\$ 10; compra de 100 unidades a R\$ 12; venda de 150 unidades. *PEPS:* CMV $= 100 times 10 + 50 times 12 = 1.600$; estoque final $= 50 times 12 = 600$. *Custo médio:* custo unitário $= (1.000 + 1.200) / 200 = 11$; CMV $= 150 times 11 = 1.650$; estoque final $= 550$. Com preços em alta, o PEPS dá CMV menor e lucro maior.

=== Depreciação e impairment

Depreciação linear de ativo de R\$ 1.000 com valor residual de R\$ 100 e vida útil de 10 anos: $(1.000 - 100) / 10 = 90$ por ano. Se o valor contábil é de R\$ 500 e o recuperável, R\$ 420, reconhece-se *perda de R\$ 80* na DRE.

== Exemplos Graduados

=== Nível 1 — Competência versus caixa

Uma distribuidora vende R\$ 500 mil a prazo (recebimento em 90 dias), com custo de R\$ 300 mil pago à vista: *lucro na DRE de R\$ 200 mil*, mas *caixa operacional de −R\$ 300 mil* no mês. Lucro não é caixa.

=== Nível 2 — Construindo a DFC da Alfa

Com os dados da Alfa, FCO $= 80 + 50 - 20 - 10 + 10 = 110$; FCI $= -80$; FCF $= -20 - 30 = -50$; variação do caixa $= -20$, que reconcilia com o balanço (de 100 para 80). Observe que o *lucro de R\$ 80 virou caixa de R\$ 110*, porque a depreciação (R\$ 50) é não caixa e o capital de giro consumiu R\$ 20.

=== Nível 3 — Lendo os indicadores

Alfa: liquidez corrente de 1,77 e dívida líquida/EBITDA de 1,45x indicam *folga*; cobertura de juros de 5x é confortável; ROE de 17,4% parece bom, mas o ROIC de 13,2% ficou próximo do WACC; as contas a receber crescem mais que o ativo e que os estoques, o que pede atenção. FCL de R\$ 30 milhões cobre os dividendos (R\$ 20 milhões) com sobra pequena.

=== Nível 4 — Sinais de alerta e qualidade

Uma empresa reporta lucro crescente por quatro anos, mas o FCO é negativo em três e as contas a receber crescem 40% ao ano contra receita de 10%. O parecer traz ressalva sobre transações com partes relacionadas. Cada item sozinho já merece análise; juntos, indicam *alto risco de qualidade dos lucros* (possível reconhecimento antecipado de receitas ou dificuldade de cobrança). A conclusão exige ler as notas explicativas e comparar com pares.

== Tópico Avançado: IFRS e Pronunciamentos do CPC

Os principais pronunciamentos brasileiros têm equivalentes nas normas internacionais (IFRS e IAS):

#tabela(
  columns: (auto, 1fr, 1.5fr),
  header: ([CPC], [Norma internacional], [Tema]),
  [CPC 00], [Estrutura conceitual], [Princípios e qualidades da informação contábil],
  [CPC 01], [IAS 36], [Redução ao valor recuperável de ativos (_impairment_)],
  [CPC 04], [IAS 38], [Ativo intangível],
  [CPC 06], [IFRS 16], [Arrendamentos],
  [CPC 15], [IFRS 3], [Combinação de negócios],
  [CPC 16], [IAS 2], [Estoques],
  [CPC 32], [IAS 12], [Tributos sobre o lucro (impostos diferidos)],
  [CPC 36], [IFRS 10], [Demonstrações consolidadas],
  [CPC 46], [IFRS 13], [Mensuração do valor justo],
  [CPC 47], [IFRS 15], [Receita de contrato com cliente],
  [CPC 48], [IFRS 9], [Instrumentos financeiros],
)

*IFRS 9 (perdas de crédito esperadas).* Os ativos financeiros são classificados em *estágios*: *estágio 1* (sem aumento relevante de risco): provisão para perdas esperadas em *12 meses*; *estágio 2* (aumento relevante): perdas esperadas *até o vencimento*; *estágio 3* (inadimplente): perdas esperadas até o vencimento, com juros sobre o valor líquido. Para uma exposição de R\$ 1.000 com LGD de 50%: com PD de 12 meses de 2%, a provisão é de $0,02 times 0,50 times 1.000 = "R\$" 10$; com PD até o vencimento de 8% (estágio 2), $0,08 times 0,50 times 1.000 = "R\$" 40$.

*IFRS 15 (receita).* Cinco etapas: (1) identificar o contrato; (2) identificar as obrigações de desempenho; (3) determinar o preço; (4) alocar o preço às obrigações; (5) reconhecer a receita quando as obrigações são cumpridas. Contrato de R\$ 1.200 com duas obrigações, com preços de venda isolados de R\$ 900 e R\$ 600: alocação de $1.200 times 900 / 1.500 = 720$ e $1.200 times 600 / 1.500 = 480$.

*IFRS 16 (arrendamentos).* O arrendatário reconhece o *passivo* (valor presente dos pagamentos) e o *direito de uso*. Arrendamento de 5 anos com pagamentos anuais de R\$ 100 a 10% ao ano: passivo de $100 times (1 - 1,10^(-5)) / 0,10 = 379,08$; depreciação de $379,08 / 5 = 75,82$ ao ano e despesa de juros no ano 1 de $0,10 times 379,08 = 37,91$. *Efeito:* o EBITDA aumenta (o aluguel deixa de ser despesa operacional) e a dívida também.

*IFRS 3 (combinação de negócios).* O *goodwill* é a diferença entre o preço pago e o valor justo dos ativos líquidos identificáveis: preço de R\$ 1.500 e valor justo de R\$ 1.200 geram *goodwill de R\$ 300*, testado por _impairment_ anualmente (sem amortização).

*IFRS 13 (valor justo).* Hierarquia: *nível 1* (preços cotados em mercados ativos), *nível 2* (dados observáveis) e *nível 3* (modelos com dados não observáveis, mais subjetivos).

*IFRS 10 (consolidação).* A controladora consolida as controladas, eliminando operações entre elas e reconhecendo *participação de não controladores*.

*Impacto na análise:* indicadores mudam com as normas (por exemplo, EBITDA e dívida com IFRS 16); comparar empresas exige verificar as políticas e usar as notas explicativas.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, 2001 — Enron], [Uso de entidades de propósito específico para esconder dívidas e inflar lucros levou à quebra e à extinção da Arthur Andersen], [Complexidade, partes relacionadas e conflito de interesse na auditoria],
  [Itália, 2003 — Parmalat], [Fraude bilionária com ativos e caixa inexistentes], [Confirme caixa e ativos em fontes independentes],
  [Brasil, 2010 — PanAmericano], [Fraude contábil em carteiras de crédito cedidas abriu um rombo bilionário, coberto com empréstimo do FGC ao controlador; o banco foi vendido em seguida], [Auditoria e governança em instituições financeiras],
  [Brasil, 2023 — Americanas], [Inconsistências contábeis de cerca de R\$ 20 bilhões relacionadas a operações de risco sacado e fornecedores levaram à recuperação judicial], [Dívida fora do balanço e passivos operacionais exigem análise cuidadosa],
  [Alemanha, 2020 — Wirecard], [A empresa de pagamentos relatou caixa de bilhões de euros que não existia e faliu], [Verifique caixa e a qualidade da auditoria],
  [Mundo, 2007–2008], [Instrumentos financeiros complexos e avaliações a valor justo ilíquido geraram perdas bilionárias], [Mensuração a valor justo e risco de modelo],
)

Os resumos acima são fatos amplamente noticiados; confira valores e datas em fontes primárias.

== Comparativos e Quando Usar Cada Medida

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Medida], [O que mostra], [Limite], [Quando usar]),
  [Lucro líquido], [Resultado final por competência], [Inclui itens não caixa e não recorrentes], [Comparar rentabilidade],
  [EBITDA], [Geração operacional antes de investimentos], [Ignora capex, capital de giro e impostos], [Comparar operações e alavancagem],
  [FCO], [Caixa operacional], [Pode ser inflado por capital de giro], [Verificar conversão de lucro em caixa],
  [FCL], [Caixa após investimentos], [Sensível a ciclos de capex], [Dividendos, dívida e valuation],
  [ROE], [Retorno aos acionistas], [Inflado por alavancagem], [Qualidade da rentabilidade (com Dupont)],
  [ROIC], [Retorno sobre capital total], [Depende da definição de capital], [Comparar com o WACC],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Aspecto], [PEPS], [Custo médio]),
  [Lucro com preços em alta], [Maior], [Intermediário],
  [Estoque no balanço], [Mais próximo do preço atual], [Médio],
  [Complexidade], [Maior], [Menor],
  [IFRS/CPC], [Permitido], [Permitido (UEPS não é permitido)],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Confundir lucro (competência) com caixa.
2. Comparar empresas sem ajustar por setor, alavancagem e política contábil.
3. Olhar só o EBITDA e ignorar capex, capital de giro e impostos.
4. Ignorar as notas explicativas, o parecer e as partes relacionadas.
5. Usar o ROE sem separar margem, giro e alavancagem.
6. Aceitar "lucro ajustado" sem entender o que foi excluído.
7. Analisar um único período, sem tendência.
8. Esquecer ativos e passivos fora do balanço (arrendamentos, garantias, contingências).

*Casos-limite*
- *Reconhecimento de receita:* contratos de longo prazo (CPC 47/IFRS 15) usam estimativas de avanço.
- *Valor justo:* a mensuração de ativos ilíquidos depende de modelos.
- *Provisão para devedores duvidosos:* estimativa que influencia o lucro.
- *Impostos diferidos:* ativos fiscais só são reconhecidos se houver lucro tributável esperado.
- *Moedas e conversão:* subsidiárias no exterior geram efeito de conversão no PL (DRA).
- *Lucro negativo com FCO positivo:* pode ser saudável em crescimento ou fase de investimento.
- *Recuperação judicial:* a continuidade operacional passa a ser incerta e afeta a mensuração.

== Exercícios

*Nível 1 — Básico*
1. Qual a equação fundamental do balanço?
2. Diferencie regime de competência e de caixa.
3. Receita líquida de R\$ 1.000, CMV de R\$ 600 e despesas operacionais de R\$ 200: calcule lucro bruto, EBITDA e margens.
4. Com depreciação de R\$ 50, EBIT? Com resultado financeiro de −R\$ 30, LAIR? Com IR/CSLL de R\$ 40, lucro líquido?
5. Qual a liquidez corrente com ativo circulante de R\$ 460 e passivo circulante de R\$ 260?
6. O que significa um parecer com ressalva?
7. Dívida bruta de R\$ 370 e caixa de R\$ 80: dívida líquida?
8. Para que serve a DMPL?

*Nível 2 — Intermediário*
9. Monte o FCO pelo método indireto: LL 80, depreciação 50, contas a receber +20, estoques +10, fornecedores +10.
10. Para a Alfa, calcule FCL e a variação de caixa (capex 80, dividendos 20, amortização 30).
11. Calcule ROE (PL final 460), ROA (ativo 1.040) e a decomposição de Dupont.
12. Calcule NOPAT e ROIC (EBIT 150, alíquota de 34%, PL 460 e dívida líquida 290).
13. PMR de contas a receber de R\$ 220 sobre receita de R\$ 1.000 (360 dias).
14. Estoque inicial de 100 un. a R\$ 10; compra de 100 a R\$ 12; venda de 150. Calcule CMV pelo PEPS e pelo custo médio.
15. Depreciação linear: custo de R\$ 1.000, residual de R\$ 100, 10 anos.
16. Dívida líquida/EBITDA e cobertura de juros da Alfa.

*Nível 3 — Avançado*
17. Explique por que a depreciação aparece na DFC indireta.
18. Mostre que aumento de contas a receber reduz o FCO.
19. Calcule os accruals da Alfa com ativo médio de R\$ 1.020.
20. Discuta três sinais de má qualidade dos lucros.
21. Se o WACC é de 13,5% e o ROIC de 13,2%, a empresa cria valor?
22. Compare PEPS e custo médio em um cenário de deflação.

== Gabarito Comentado

*Nível 1*
1. $"Ativo" = "Passivo" + "Patrimônio líquido"$.
2. *Competência:* reconhece quando o fato gerador ocorre; *caixa:* quando o dinheiro entra ou sai.
3. Lucro bruto $= 400$ (margem 40%); EBITDA $= 200$ (20%).
4. EBIT $= 150$; LAIR $= 120$; lucro líquido $= 80$ (margem de 8%).
5. $460 / 260 = 1,77$.
6. Há desvio relevante, mas não a ponto de tornar as demonstrações inadequadas como um todo; é sinal de atenção.
7. $370 - 80 = 290$.
8. Mostra como o PL variou (lucros, dividendos, aumentos de capital e reservas).

*Nível 2*
9. FCO $= 80 + 50 - 20 - 10 + 10 = 110$.
10. FCL $= 110 - 80 = 30$; variação do caixa $= 110 - 80 - 20 - 30 = -20$.
11. ROE $= 80 / 460 = 17,4\%$; ROA $= 80 / 1.040 = 7,7\%$; Dupont: $8\% times 0,96 times 2,26$.
12. NOPAT $= 150 times 0,66 = 99$; capital $= 750$; ROIC $= 13,2\%$.
13. $220 / 1.000 times 360 = 79$ dias.
14. PEPS: $1.600$; custo médio: $1.650$.
15. $(1.000 - 100) / 10 = 90$ por ano.
16. $290 / 200 = 1,45$x; $150 / 30 = 5,0$x.

*Nível 3*
17. A depreciação reduz o lucro mas não consome caixa; por isso é somada de volta ao partir do lucro.
18. Um aumento de contas a receber significa vendas reconhecidas na DRE (no lucro) cujo caixa ainda não entrou; subtrai-se na DFC, reduzindo o FCO.
19. $(80 - 110) / 1.020 = -2,9\%$.
20. Contas a receber crescendo muito acima da receita; FCO persistentemente abaixo do lucro; itens não recorrentes frequentes; mudanças de política contábil; parecer com ressalva; transações relevantes com partes relacionadas.
21. Marginalmente *não*: ROIC < WACC indica retorno abaixo do custo de capital (destruição leve de valor), embora a diferença seja pequena e dependa das estimativas.
22. Com preços caindo, o PEPS dá CMV maior (custos antigos mais altos) e lucro menor que o custo médio; o efeito se inverte em relação ao cenário de alta.


== Modelos de Diagnóstico: Z-Score de Altman, Piotroski e Alavancagem Operacional

=== Z-Score de Altman

O *Z-Score* de Altman (1968) combina cinco razões contábeis em um índice para estimar o risco de dificuldades financeiras de empresas industriais de capital aberto: $ Z = 1,2 X_1 + 1,4 X_2 + 3,3 X_3 + 0,6 X_4 + 1,0 X_5 $, em que $X_1$ é capital de giro ÷ ativo total, $X_2$ lucros retidos ÷ ativo total, $X_3$ EBIT ÷ ativo total, $X_4$ valor de mercado do patrimônio ÷ passivo total e $X_5$ receita ÷ ativo total. Na versão original, $Z > 2,99$ indica zona *segura*, entre $1,81$ e $2,99$ *zona cinzenta* e abaixo de $1,81$ zona de *risco*. Considere uma empresa com ativo de R\$ 1.200, capital de giro de R\$ 150, lucros retidos de R\$ 300, EBIT de R\$ 200, valor de mercado do patrimônio de R\$ 900, passivo de R\$ 700 e receita de R\$ 1.500: $X_1 = 0,125$, $X_2 = 0,25$, $X_3 = 0,167$, $X_4 = 1,286$, $X_5 = 1,25$, e $Z = 3,07$, na zona segura. Uma empresa pressionada (ativo de R\$ 1.000, capital de giro de −R\$ 50, prejuízos acumulados de R\$ 100, EBIT de R\$ 20, patrimônio a mercado de R\$ 150, passivo de R\$ 900 e receita de R\$ 800) tem $Z = 0,77$, em zona de risco. Há variantes para empresas não industriais e mercados emergentes, com coeficientes e faixas diferentes; o modelo é uma *triagem*, não uma previsão, e funciona melhor em empresas de perfil semelhante às da amostra original.

=== F-Score de Piotroski

O *F-Score* de Piotroski (2000) soma nove critérios binários (1 ponto cada) para medir a qualidade financeira, em geral aplicado a empresas de baixo P/VP. *Rentabilidade:* ROA positivo, fluxo de caixa operacional positivo, ROA crescente, fluxo de caixa operacional maior que o lucro líquido (qualidade dos lucros). *Alavancagem e liquidez:* queda da dívida de longo prazo em relação ao ativo, liquidez corrente crescente, sem emissão de novas ações. *Eficiência:* margem bruta crescente e giro do ativo crescente. Pontuações de 8 ou 9 indicam fundamentos fortes; de 0 a 2, fracos. A ideia é separar, entre as empresas "baratas", as que melhoram das que se deterioram. Como qualquer filtro, ele precisa ser validado antes de ser usado e não captura o preço pago.

=== Alavancagem operacional e ponto de equilíbrio

A estrutura de custos fixos e variáveis determina quanto o lucro responde a mudanças na receita. O *grau de alavancagem operacional* é $ "GAO" = "Margem de contribuição" / "EBIT" $. Com receita de R\$ 1.000, custos variáveis de R\$ 600 e custos fixos de R\$ 250, a margem de contribuição é de R\$ 400 (40%), o EBIT é de R\$ 150 e $"GAO" = 400/150 = 2,67$. Um aumento de 10% na receita eleva o EBIT em 26,7% (de R\$ 150 para R\$ 190), e uma queda de 10% o reduz na mesma proporção (para R\$ 110). O *ponto de equilíbrio contábil* é $ "Receita de equilíbrio" = "Custos fixos" / "Margem de contribuição (%)" = 250 / 0,40 = 625 $. Empresas com muitos custos fixos (aviação, siderurgia, infraestrutura) têm alavancagem operacional alta: lucram muito na alta e sofrem na queda. Somada à alavancagem *financeira* (dívida), a alavancagem total multiplica a volatilidade do lucro por ação.

== Exercícios Complementares: Alavancagem Operacional

1. Uma empresa tem receita de R\$ 800, custos variáveis de R\$ 480 e custos fixos de R\$ 200. Calcule a margem de contribuição, o EBIT, o GAO e a receita de equilíbrio. Qual o efeito de +10% na receita sobre o EBIT? *Resposta:* margem de contribuição $= 320$ (40%); EBIT $= 120$; GAO $= 320/120 = 2,67$; receita de equilíbrio $= 200 / 0,4 = 500$; com +10% na receita o EBIT sobe 26,7% (de 120 para 152).

== Estudo de Caso Resolvido: Sinais de Alerta na Beta S.A.

*Situação.* A Beta S.A. reportou no ano 1: receita de R\$ 1.000, lucro líquido de R\$ 80, contas a receber de R\$ 150 e fluxo de caixa operacional (FCO) de R\$ 90. No ano 2: receita de R\$ 1.100 (+10%), lucro líquido de R\$ 95 (+19%), contas a receber de R\$ 210 (+40%) e FCO de R\$ 20.

*Passo 1 — Prazo de recebimento.* $"PMR"_1 = 150 / 1.000 times 360 = 54$ dias; $"PMR"_2 = 210 / 1.100 times 360 = 69$ dias: aumento de 15 dias. As vendas crescem 10%, mas as contas a receber crescem 40%.

*Passo 2 — Lucro versus caixa.* A conversão de lucro em caixa cai de $90 / 80 = 112\%$ para $20 / 95 = 21\%$. Os *accruals* (lucro líquido menos FCO), $95 - 20 = 75$, ou 79% do lucro, são *altos e positivos*: o lucro não vira dinheiro.

*Passo 3 — Hipóteses.* *(i)* Concessão de *prazos maiores* para impulsionar vendas; *(ii)* *reconhecimento antecipado* de receita; *(iii)* *aumento da inadimplência* ainda não provisionado; *(iv)* mudança no mix de clientes. Cada uma tem implicações distintas para o valuation e o risco de crédito.

*Passo 4 — Verificações.* Ler as *notas explicativas* (políticas de reconhecimento de receita, provisão para devedores duvidosos, vendas a prazo, partes relacionadas, antecipação de recebíveis), o *parecer do auditor*, a *concentração de clientes* e a *dívida líquida/EBITDA*. Comparar com *pares do setor*.

*Conclusão.* Lucro crescente com FCO em queda e contas a receber disparando é um *sinal de alerta clássico*; não prova fraude, mas exige explicação documentada antes de confiar nos números.

== Resumo e Leituras Recomendadas

#checklist[
  - O balanço fecha (Ativo = Passivo + PL); a DRE segue a competência; a DFC mostra o caixa; os três se conectam.
  - FCO = lucro + depreciação ± variação de capital de giro; FCL = FCO − capex.
  - Dupont decompõe o ROE; ROIC acima do WACC cria valor; dívida líquida/EBITDA e cobertura de juros medem o risco financeiro.
  - Qualidade dos lucros: compare lucro e caixa, olhe contas a receber, estoques, partes relacionadas, notas e parecer.
  - PEPS e custo médio (e depreciação) alteram o lucro, não o caixa (exceto pelo efeito fiscal).
]

*Leituras recomendadas*
- IUDÍCIBUS, Sérgio de et al. _Manual de Contabilidade Societária_. Atlas.
- MARION, José Carlos. _Análise das Demonstrações Contábeis_. Atlas.
- ASSAF NETO, Alexandre. _Estrutura e Análise de Balanços_. Atlas.
- PENMAN, Stephen. _Financial Statement Analysis and Security Valuation_. McGraw-Hill.
- Portais: CVM, CPC (cpc.org.br) e B3.
