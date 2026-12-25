#import "../estilo.typ": *
== Módulo 5 --- Fluxo de caixa II: análise e fluxo de caixa livre

#objetivos[
  - Interpretar a combinação dos três fluxos conforme o estágio da empresa.
  - Julgar a qualidade do fluxo operacional e reconhecer fontes que não se repetem.
  - Construir demonstrações em base comum pela receita e pelo total de entradas e saídas.
  - Calcular FCFF e FCFE partindo do caixa operacional, do lucro líquido, do EBIT e do EBITDA.
  - Calcular e interpretar índices de desempenho e de cobertura baseados em caixa.
]

=== 5.1 Um roteiro de leitura

Uma demonstração de fluxo de caixa responde a três perguntas, nesta ordem. De onde veio o dinheiro? Para onde foi? O padrão se sustenta?

Primeiro, observam-se os totais. No longo prazo, a operação precisa ser a principal fonte, porque dívida tem limite e ativos para vender acabam. Segundo, abre-se o *fluxo operacional*: ele vem do lucro ou do capital de giro? Terceiro, compara-se o investimento com a depreciação e com o caixa operacional. Por fim, vê-se se o financiamento complementa a operação ou a substitui.

#table(columns: (1.1fr, 0.8fr, 0.9fr, 0.9fr, 2.2fr),
  table.header([Perfil], [CFO], [CFI], [CFF], [Interpretação usual]),
  [Início], [−], [−], [+], [Consome caixa e depende de sócios e credores],
  [Crescimento], [+], [−], [+], [Já gera caixa, mas investe mais que gera],
  [Maturidade], [+], [−], [−], [Investe com recursos próprios e devolve o excedente],
  [Aperto], [−], [+], [\+ ou −], [Vende ativos para cobrir a operação],
)

Os sinais são pontos de partida, não veredictos. Um fluxo operacional negativo pode ser saudável em uma empresa jovem que forma estoque e alarmante em uma rede centenária. Um investimento positivo pode ser venda planejada de uma divisão ou liquidação por necessidade.

=== 5.2 A qualidade do fluxo operacional

O caixa é menos sujeito a estimativas que o lucro, mas não é imune a ajustes. Fluxo operacional *de boa qualidade* é positivo, supera ou acompanha o lucro ao longo do tempo, vem da atividade principal e cobre investimento e dívida.

*Compare o fluxo operacional com o lucro.* Em empresas maduras com depreciação relevante, espera-se CFO maior que o lucro líquido. Quando o lucro cresce e o caixa não acompanha, a diferença se acumula em algum ativo, com frequência em recebíveis ou estoques. Pode ser crescimento, pode ser receita reconhecida cedo demais.

*Abra o capital de giro.* Atrasar pagamentos, antecipar recebíveis ou reduzir estoques aumenta o caixa uma vez. Repetir o efeito exige atrasar ainda mais. Há também operações que deslocam caixa entre categorias:

- a venda ou antecipação de recebíveis pode entrar como operacional, embora se pareça com empréstimo garantido;
- em programas de financiamento a fornecedores (#emph[supplier finance]), um banco paga o fornecedor e a empresa paga o banco mais tarde; a dívida continua rotulada como fornecedores;
- gasto capitalizado sai do operacional e vai para o investimento;
- em arrendamentos, a parte do principal vai para o financiamento nas IFRS, enquanto nos arrendamentos operacionais dos US GAAP todo o pagamento é operacional.

#exemplo("lucro que não vira caixa")[
  A Marola teve lucro de 40, 50 e 60 em três anos, e fluxo operacional de 45, 30 e 5. A receita cresceu 10% ao ano; as contas a receber, 35%. A razão caixa sobre lucro caiu de 1,13 para 0,60 e depois 0,08.

  Interpretação: a Marola está vendendo a prazos mais longos ou a clientes que pagam mal. O lucro ainda não mostra perda de crédito, e a etapa seguinte é ler a nota de recebíveis, em busca de vencidos e da provisão. Um analista que olhasse só o lucro veria crescimento de 50% em dois anos.
]

=== 5.3 Base comum no fluxo de caixa

Há duas formas:

- dividir cada linha pela *receita líquida*, útil para comparar empresas e projetar;
- dividir cada entrada pelo *total de entradas* e cada saída pelo *total de saídas*, útil para ver a composição.

Para a Aurora (módulo 4), com receita de 1.200:

#table(columns: (2fr, 0.9fr, 0.9fr),
  table.header([Linha], [\$ milhões], [% da receita]),
  [Lucro líquido], [120], [10,0],
  [Depreciação], [60], [5,0],
  [Ganho na venda de máquina], [(10)], [(0,8)],
  [Variações do capital de giro], [(32)], [(2,7)],
  [*Fluxo operacional*], [*138*], [*11,5*],
  [Compra de imobilizado], [(140)], [(11,7)],
  [Venda de imobilizado], [30], [2,5],
  [Dívida captada, líquida], [50], [4,2],
  [Dividendos], [(50)], [(4,2)],
  [Emissão de ações], [10], [0,8],
  [*Variação do caixa*], [*38*], [*3,2*],
)

Pela segunda forma, usando o método direto, as entradas somam 1.300: clientes respondem por 90,0%, dívida nova por 6,9%, venda da máquina por 2,3% e ações por 0,8%. As saídas somam 1.262: fornecedores são 57,4%, salários 12,3%, investimento 11,1% e dividendos 4,0%.

O caixa gerado pela operação (138) praticamente iguala a compra de imobilizado (140). Os dividendos de 50 equivalem à dívida líquida captada de 50. A Aurora não está em dificuldade, mas uma parte de seu crescimento e de seus dividendos dependeu de credores. É esse tipo de frase, e não a tabela, que constitui a análise.

=== 5.4 Fluxo de caixa livre

#definicao("FCFF e FCFE")[
  O *fluxo de caixa livre para a empresa* (#emph[free cash flow to the firm], FCFF) é o caixa disponível a todos os fornecedores de capital, credores e acionistas, depois de despesas operacionais, impostos e investimentos em capital fixo e de giro. O *fluxo de caixa livre para o acionista* (#emph[free cash flow to equity], FCFE) é o que sobra depois também de pagar juros e principal e de receber novas dívidas.
]

A distinção explica todos os ajustes. O FCFF ignora o financiamento: os juros são devolvidos, porém *líquidos de imposto*, porque o benefício fiscal que geraram não pertence ao fluxo operacional do negócio. O FCFE pertence ao acionista: os juros já saíram, e a dívida líquida captada entra.

Partindo do caixa operacional em US GAAP:

$ "FCFF" = "CFO" + "Juros" times (1 - t) - "FCInv" $
$ "FCFE" = "CFO" - "FCInv" + "Dívida líquida captada" $
$ "FCFE" = "FCFF" - "Juros" times (1 - t) + "Dívida líquida captada" $

*FCInv* é o investimento em capital fixo (#emph[fixed capital investment]): compras de imobilizado menos o caixa recebido na venda de ativos fixos. *Dívida líquida captada* (#emph[net borrowing]) é captação menos amortização.

Partindo do resultado:

$ "FCFF" = "Lucro líquido" + "NCC" + "Juros" times (1 - t) - "FCInv" - "WCInv" $
$ "FCFF" = "EBIT" times (1 - t) + "Dep." - "FCInv" - "WCInv" $
$ "FCFF" = "EBITDA" times (1 - t) + t times "Dep." - "FCInv" - "WCInv" $

*NCC* são os encargos sem caixa líquidos (#emph[net non-cash charges]), inclusive ganhos (negativos) e perdas (positivas) na venda de ativos. *WCInv* é o investimento em capital de giro, sem caixa nem dívida de curto prazo. As duas últimas fórmulas supõem que a depreciação é o único item sem caixa; os demais precisam ser somados.

#exemplo("o FCFF da Aurora por quatro caminhos")[
  Dados: CFO 138, juros 40, alíquota de 25%, depreciação 60, ganho de 10 na venda da máquina.

  $"FCInv" = 140 - 30 = 110$. O investimento em capital de giro é $30 + 20 - 5 - 15 + 5 - 3 = 32$.

  - Pelo CFO: $138 + 40 times "0,75" - 110 = 58$.
  - Pelo lucro: $120 + (60 - 10) + 30 - 110 - 32 = 58$.
  - Pelo EBIT: $200 times "0,75" + (60 - 10) - 110 - 32 = 58$.
  - Pelo EBITDA de 260: $260 times "0,75" + "0,25" times 60 - 10 - 110 - 32 = 58$.

  O FCFE é $138 - 110 + 50 = 78$, ou $58 - 30 + 50 = 78$. Prova real: $78 - 50 + 10 = 38$, isto é, FCFE menos dividendos mais emissão de ações é a variação do caixa.
]

#fig("04_analise_demonstracoes/figuras/fcff_caminhos", [Quatro pontos de partida levam ao mesmo FCFF da Aurora, e um único ajuste leva dele ao FCFE. Valores em \$ milhões.])

O FCFE (78) superou o FCFF (58) porque a empresa captou mais dívida do que pagou de juros líquidos. Não é sinal de saúde por si: endividar-se aumenta o FCFE de hoje e reduz o dos próximos anos.

==== Ajustes sob IFRS

Se a empresa em IFRS classificou os juros pagos como *financiamento*, eles não foram descontados do CFO. Devolver $"Juros" times (1-t)$ seria contar duas vezes. Resta retirar o benefício fiscal:

$ "FCFF" = "CFO (sem juros)" - t times "Juros" - "FCInv" $

Na Aurora: $178 - "0,25" times 40 - 110 = 58$.

Materiais de estudo costumam parar um passo antes: dizem apenas que, com os juros no financiamento, o CFO dispensa o ajuste de $"Juros" times (1-t)$, e usam $"FCFF" = "CFO" - "FCInv"$. A forma curta deixa o benefício fiscal dos juros dentro do fluxo; na Aurora, daria 68, e não 58. Se a questão não fornecer a alíquota, ou se só o resultado curto aparecer entre as alternativas, é ela que se espera.

Para o FCFE, é preciso subtrair os juros que estão no financiamento: $178 - 40 - 110 + 50 = 78$. Do mesmo modo, dividendos pagos lançados na operação devem ser devolvidos ao CFO, porque são distribuição aos sócios e não custo. Juros e dividendos recebidos em investimento devem ser incluídos se fizerem parte do fluxo que se quer medir, com o mesmo critério nas empresas comparadas.

#atencao[
  Quando os juros pagos diferem da despesa de juros, use os *pagos* com o CFO, pois foi esse valor que o reduziu. Nos caminhos que partem do lucro, use a despesa, e trate a variação de juros a pagar como parte do capital de giro ou a exclua de modo coerente. Na prova, os dois valores costumam ser iguais ou só um é fornecido.
]

#calculadora[
  Monte o FCFF em uma única sequência: `138 + 40 × ( 1 − 0.25 ) − 110 =`. No modo #emph[Chain] (padrão), a BA II Plus calcula na ordem digitada, sem dar prioridade à multiplicação, e o resultado sairia errado. Use o modo #emph[AOS] (`2ND FORMAT` e depois `2ND SET` na tela `Chn`) ou calcule antes o termo dos juros.
]

=== 5.5 Índices de caixa

*Índices de desempenho* (#emph[performance ratios]) medem quanto caixa a operação produz por unidade de receita, ativo ou capital.

#table(columns: (1.5fr, 2fr, 1.1fr),
  table.header([Índice], [Fórmula], [Aurora]),
  [Caixa sobre receita (#emph[cash flow to revenue])], [CFO / receita], [138/1.200 = 11,5%],
  [Retorno em caixa do ativo (#emph[cash return on assets])], [CFO / ativo médio], [138/936,5 = 14,7%],
  [Retorno em caixa do patrimônio (#emph[cash return on equity])], [CFO / patrimônio médio], [138/388 = 35,6%],
  [Caixa sobre lucro (#emph[cash to income])], [CFO / lucro operacional], [138/200 = 0,69],
  [Caixa por ação (#emph[cash flow per share])], [(CFO − dividendos preferenciais) / média de ações], [138/100 = \$~1,38],
)

A Aurora tem 100 milhões de ações ordinárias em média. Os US GAAP proíbem divulgar caixa por ação nas demonstrações financeiras, para que não seja confundido com lucro por ação; o analista pode calculá-lo por conta própria.

*Índices de cobertura* (#emph[coverage ratios]) medem a folga para cumprir compromissos.

#table(columns: (1.5fr, 2.1fr, 1.1fr),
  table.header([Índice], [Fórmula], [Aurora]),
  [Cobertura da dívida (#emph[debt coverage])], [CFO / dívida total], [138/430 = 0,32],
  [Cobertura de juros (#emph[interest coverage])], [(CFO + juros pagos + imposto pago) / juros pagos], [215/40 = 5,4],
  [Reinvestimento (#emph[reinvestment])], [CFO / compra de ativos de longo prazo], [138/140 = 0,99],
  [Pagamento de dívida (#emph[debt payment])], [CFO / amortização de dívida de longo prazo], [138/40 = 3,45],
  [Pagamento de dividendos (#emph[dividend payment])], [CFO / dividendos pagos], [138/50 = 2,76],
  [Investimento e financiamento (#emph[investing and financing])], [CFO / saídas de investimento e financiamento], [138/230 = 0,60],
)

Na cobertura de juros, somam-se juros e impostos porque o CFO já foi reduzido por eles e porque juros são pagos antes do imposto. Se os juros estão no financiamento (IFRS), não devem ser somados.

Os índices contam uma história coerente. Isolada, cada obrigação da Aurora está coberta: 3,45 vezes a amortização, 2,76 vezes os dividendos. Em conjunto, não: a operação pagou 60% das saídas de investimento e financiamento, e o restante veio de dívida nova, da venda da máquina e de ações.

#prova[
  Confira o que o enunciado inclui no CFO antes de aplicar qualquer fórmula. As trocas mais comuns: somar os juros inteiros no FCFF, em vez dos juros líquidos de imposto; subtrair compras brutas quando houve venda de ativos; errar o sinal do capital de giro (aumento de capital de giro reduz o fluxo livre); e ignorar a dívida líquida captada no FCFE. Dividendos *não* são subtraídos no FCFE: ele é o que está disponível para pagá-los.
]

=== 5.6 O que o fluxo livre diz sobre a empresa

Fluxo livre negativo não é defeito quando financia projetos que rendem acima do custo de capital. O problema é o fluxo negativo com retorno baixo, ou positivo só porque a empresa deixou de investir. Compare compras de imobilizado com a depreciação: razão persistentemente abaixo de 1 pode indicar envelhecimento dos ativos.

Uma decomposição útil separa o investimento de *manutenção*, necessário para continuar no mesmo tamanho, do de *expansão*. As empresas raramente informam essa divisão nas demonstrações, e a depreciação é apenas uma aproximação do primeiro, pior ainda quando há inflação. Os dados de FCFF e FCFE voltam na apostila de Ações, como insumos da avaliação por fluxo descontado: FCFF com o custo médio ponderado de capital, FCFE com o custo do capital próprio.

#resumo[
  - No longo prazo, a operação deve ser a principal fonte de caixa.
  - A combinação de sinais sugere o estágio da empresa, mas o contexto decide.
  - Caixa vindo do capital de giro não se repete indefinidamente.
  - Base comum pela receita ajuda a projetar; por entradas e saídas, a ver composição.
  - FCFF é para credores e acionistas; FCFE, só para acionistas.
  - No FCFF, devolva juros líquidos de imposto; com juros no financiamento, apenas retire o benefício fiscal.
  - FCInv é líquido do caixa recebido na venda de ativos fixos.
  - FCFE menos dividendos e recompras mais emissões de ações é a variação do caixa.
  - A cobertura de juros em caixa soma juros e impostos ao numerador.
]

#questoes((
  (q: [CFO de \$~320 milhões (US GAAP), juros pagos de \$~50 milhões, alíquota de 30% e investimento líquido em capital fixo de \$~190 milhões. O FCFF, em milhões, é mais próximo de:],
   a: [\$~130.], b: [\$~165.], c: [\$~180.], r: "B",
   e: [320 + 50 × 0,70 − 190 = 165. A alternativa A não devolve os juros. A alternativa C devolve os juros sem descontar o imposto.]),
  (q: [CFO de \$~320 milhões, investimento líquido em capital fixo de \$~190 milhões, dívida captada de \$~60 milhões e amortizada de \$~85 milhões. O FCFE, em milhões, é mais próximo de:],
   a: [\$~105.], b: [\$~130.], c: [\$~155.], r: "A",
   e: [Dívida líquida: 60 − 85 = −25. FCFE: 320 − 190 − 25 = 105. A alternativa B ignora a dívida. A alternativa C soma a amortização líquida.]),
  (q: [Lucro líquido de \$~240, depreciação de \$~80, juros de \$~40, alíquota de 25%, investimento em capital fixo de \$~150 e aumento do capital de giro de \$~35. O FCFF é mais próximo de:],
   a: [\$~135.], b: [\$~165.], c: [\$~235.], r: "B",
   e: [240 + 80 + 30 − 150 − 35 = 165. A alternativa A esquece os juros líquidos de imposto. A alternativa C soma o investimento em capital de giro.]),
  (q: [EBIT de \$~500, alíquota de 20%, depreciação de \$~90, investimento em capital fixo de \$~140 e aumento do capital de giro de \$~25. O FCFF é mais próximo de:],
   a: [\$~325.], b: [\$~375.], c: [\$~425.], r: "A",
   e: [500 × 0,80 + 90 − 140 − 25 = 325. A alternativa B soma o aumento do capital de giro. A alternativa C não desconta o imposto.]),
  (q: [CFO de \$~240, juros pagos de \$~30 e impostos pagos de \$~60, todos já deduzidos do CFO. A cobertura de juros em caixa é mais próxima de:],
   a: [8,0.], b: [10,0.], c: [11,0.], r: "C",
   e: [(240 + 30 + 60)/30 = 11,0. A alternativa A usa só o CFO. A alternativa B soma apenas os impostos.]),
  (q: [Uma empresa apresenta, há cinco anos, fluxo operacional positivo e crescente, fluxo de investimento negativo e fluxo de financiamento negativo. O perfil mais provável é o de uma empresa:],
   a: [em início de atividade.], b: [em dificuldade financeira.], c: [madura e autofinanciada.], r: "C",
   e: [A operação paga o investimento e ainda devolve recursos a credores e sócios. Uma empresa nova (A) teria operação negativa e financiamento positivo. Em dificuldade (B), seria comum ver operação negativa e venda de ativos.]),
  (q: [O fluxo operacional subiu 30% em um ano de lucro estável. A maior parte da alta veio do aumento do prazo de pagamento a fornecedores. É mais provável que essa melhora:],
   a: [indique maior rentabilidade da operação.],
   b: [não se repita no mesmo ritmo.],
   c: [reduza o fluxo de caixa livre do ano.], r: "B",
   e: [O ganho exige alongar o prazo de novo a cada ano, e há limite. O lucro estável contradiz a alternativa A. O aumento de fornecedores eleva o CFO e, com ele, o fluxo livre, o que contradiz a C.]),
  (q: [O lucro líquido de uma empresa cresce há três anos, e a razão entre CFO e lucro líquido cai a cada ano. A investigação mais indicada começa por:],
   a: [política de dividendos.], b: [taxa de juros da dívida.], c: [recebíveis e reconhecimento de receita.], r: "C",
   e: [Lucro sem caixa costuma se acumular em contas de capital de giro, em especial recebíveis. Dividendos (A) não afetam nem o lucro nem o CFO em US GAAP. Uma taxa maior (B) reduziria o lucro e o CFO ao mesmo tempo, sem explicar a divergência.]),
  (q: [Uma empresa em IFRS classifica os juros pagos, de \$~50 milhões, como financiamento. CFO de \$~370 milhões, alíquota de 30% e investimento em capital fixo de \$~190 milhões. O FCFF, em milhões, sem o benefício fiscal dos juros, é mais próximo de:],
   a: [\$~165.], b: [\$~215.], c: [\$~230.], r: "A",
   e: [Os juros não estão no CFO; falta retirar o benefício fiscal: 370 − 0,30 × 50 − 190 = 165. A alternativa B soma os juros líquidos de imposto, contando-os duas vezes. A alternativa C soma os juros inteiros. A forma curta, sem retirar o benefício fiscal, daria 180.]),
  (q: [Receita de \$~800 milhões, compra de imobilizado de \$~96 milhões e total de saídas de caixa de \$~640 milhões. Na base comum pela receita, a compra de imobilizado representa, mais aproximadamente:],
   a: [8,3%.], b: [12,0%.], c: [15,0%.], r: "B",
   e: [96/800 = 12,0%. A alternativa A inverte a razão e a lê como percentual (800/96 = 8,3). A alternativa C usa o total de saídas, que é a outra forma de base comum.]),
))
