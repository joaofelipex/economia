#import "estilo.typ": *

= Parte IV --- Gestão Financeira de Curto Prazo

== Capítulo 11 --- Capital de giro
#objetivos[
  - Distinguir capital circulante líquido, necessidade de capital de giro e saldo de tesouraria (modelo Fleuriet), e interpretar a situação financeira da empresa.
  - Escolher entre políticas conservadora e agressiva de financiamento do giro.
  - Determinar o saldo de caixa pelo modelo de Baumol e o de Miller e Orr.
  - Avaliar políticas de crédito a clientes, descontos por pagamento antecipado e crédito de fornecedores.
  - Determinar o lote econômico de estoques e calcular o custo de financiamentos de curto prazo.
]

=== 11.1 Capital de giro e liquidez

A gestão do capital de giro trata dos ativos e passivos de curto prazo: caixa, contas a receber, estoques, fornecedores e dívidas de curto prazo. Seu objetivo é equilibrar duas forças opostas: a #emph[liquidez] (ter caixa e crédito para honrar os pagamentos) e a #emph[rentabilidade] (não imobilizar capital caro em ativos que rendem pouco). Excesso de estoques e de crédito concedido consome capital; escassez de caixa pode levar à inadimplência, embora a empresa seja rentável.

O Capítulo 3 definiu o capital circulante líquido (ativo circulante menos passivo circulante) e a NCG (ativos operacionais circulantes menos passivos operacionais circulantes). O #strong[modelo Fleuriet] amplia a análise, reclassificando as contas pelo seu caráter: #emph[cíclicas] (ligadas à operação: clientes, estoques, fornecedores, obrigações operacionais) e #emph[erráticas] (financeiras: caixa, aplicações e empréstimos de curto prazo). Define três medidas:

- #strong[Capital de giro (CDG)]: fontes de longo prazo (patrimônio líquido e passivo não circulante) menos o ativo permanente (não circulante), o que sobra de recursos de longo prazo para financiar a operação (numericamente, é igual ao capital circulante líquido do Capítulo 3, visto pelo lado das fontes);
- #strong[Necessidade de capital de giro (NCG)]: ativos cíclicos menos passivos cíclicos, a necessidade de financiamento da operação;
- #strong[Saldo de tesouraria (T)]: $T = "CDG" - "NCG"$, igual a ativos erráticos menos passivos erráticos (caixa e aplicações menos empréstimos de curto prazo).

#exemplo("situação financeira da Alfa no ano 1")[
  Capital de giro: $(1.300 + 800) - 1.800 = 300$ (PL e empréstimos de longo prazo menos o imobilizado). NCG: $300 + 250 - 150 - 50 = 350$. Saldo de tesouraria: $300 - 350 = -50$, que confere com $150 - 200 = -50$ (caixa menos empréstimos de curto prazo). A operação precisa de 350 e os recursos de longo prazo só cobrem 300: a diferença de 50 é financiada por dívida de curto prazo líquida do caixa, o que sinaliza dependência de renovação de crédito. Se a Alfa crescer, a NCG sobe (17,5 centavos por real de receita, Capítulo 3) e o saldo de tesouraria piora, a menos que haja mais capital de longo prazo.
]

O saldo de tesouraria persistentemente negativo e crescente é o sinal clássico do #strong[efeito tesoura]: a NCG cresce mais rápido que o CDG, e a empresa financia crescimento com dívida de curto prazo e entra numa espiral de renovações. Empresas rentáveis podem quebrar por falta de caixa: é a insolvência por crescimento rápido demais (Capítulo 4, taxa de crescimento sustentável).

=== 11.2 Políticas de financiamento do giro

A parcela permanente da NCG existe todo o tempo, e a parcela sazonal flutua. A política #strong[conservadora] financia ambas com recursos de longo prazo, e mantém caixa excedente em períodos de baixa: reduz o risco de refinanciamento, mas aumenta o custo (a dívida de longo prazo é, em geral, mais cara, e o caixa excedente rende menos que seu custo). A política #strong[agressiva] financia até parte da NCG permanente com dívida de curto prazo: é mais barata em condições normais, e expõe a empresa à alta de juros e a restrições de crédito. A política #strong[de casamento de prazos] (#emph[matching]) usa recursos de longo prazo para ativos permanentes (incluindo a NCG permanente) e de curto prazo para a sazonalidade. Não há uma resposta universal; depende da volatilidade do negócio, do acesso a crédito e da tolerância ao risco.

=== 11.3 Caixa

As empresas mantêm caixa por três motivos: #emph[transação] (pagamentos do dia a dia), #emph[precaução] (reserva contra imprevistos) e #emph[especulação] (aproveitar oportunidades). Manter caixa tem custo de oportunidade (o retorno que se obteria aplicando) e evita custos de transação (converter títulos em caixa).

#strong[Modelo de Baumol.] Se os pagamentos de caixa são constantes e a empresa converte aplicações em caixa em lotes de valor $C$ a um custo fixo $b$ por operação, com taxa de juros $i$ e necessidade total de caixa $T$ no período, o custo total é $(T/C) b + (C/2) i$, mínimo em
$ C^* = sqrt(2 b T / i). $
Com necessidade anual de 3.600, custo fixo de 20 por operação e taxa de 10% ao ano, $C^* = sqrt(2 times 20 times 3.600 / "0,10") = 1.200$: três resgates por ano, com custo total de $60 + 60 = 120$ (custo de oportunidade de $1.200/2 times "0,10"$ e três operações de 20).

#strong[Modelo de Miller e Orr.] Quando os fluxos de caixa são aleatórios, define-se um limite inferior $L$ (saldo mínimo), um ponto de retorno $L + z$ e um limite superior $L + 3z$, com
$ z = ((3 b sigma^2) / (4 i))^(1/3), $
em que $sigma^2$ é a variância dos fluxos diários e $i$ a taxa diária. Quando o saldo atinge o limite superior, aplica-se o excedente para voltar ao ponto de retorno; ao atingir o inferior, resgata-se. Com custo de 25 por operação, variância diária de $1.000^2$ e taxa diária de 0,03%, $z = ((3 times 25 times "1.000.000")/(4 times "0,0003"))^(1/3) = "3.968,5"$. Com $L = 500$, o ponto de retorno é $"4.468,5"$ e o limite superior, $"12.405,5"$. Quanto maior a volatilidade, mais amplos os limites; quanto maior o custo de transação, também; quanto maior a taxa de juros, mais estreitos. Os modelos são estilizados, mas dão a lógica da gestão de caixa; na prática, o saldo mínimo também depende de linhas de crédito disponíveis, que substituem caixa.

=== 11.4 Contas a receber e política de crédito

Vender a prazo aumenta as vendas e cria um investimento em recebíveis, com risco de inadimplência. A decisão de crédito é uma decisão de investimento incremental: comparam-se a contribuição das vendas adicionais com o custo de financiar os recebíveis e as perdas esperadas.

#exemplo("afrouxar o prazo de crédito")[
  Vendas anuais de 1.000, margem de contribuição de 30%, prazo médio de 30 dias e custo de capital de 12%. A empresa avalia estender o prazo para 45 dias, com vendas 10% maiores e perdas de 5% sobre as vendas adicionais. Os recebíveis passam de $1.000 times 30/365 = "82,19"$ para $1.100 times 45/365 = "135,62"$: aumento de 53,42, cujo custo financeiro é $"53,42" times "0,12" = "6,41"$. A contribuição adicional é $100 times "0,30" = 30$ e as perdas, 5. O ganho incremental (antes de impostos) é $30 - 5 - "6,41" = "18,59" > 0$: a mudança compensa. O ponto de equilíbrio é um aumento de vendas de cerca de 2,1%: abaixo disso, a mudança destrói valor. A análise deve incluir o fato de que o novo prazo vale para todos os clientes, não só para os novos, e o risco de que os concorrentes respondam.
]

#strong[Descontos por pagamento antecipado.] Condições como "2/10, net 30" oferecem 2% de desconto para pagamento em 10 dias, com vencimento em 30. Quem abre mão do desconto paga 100 em vez de 98, isto é, 2,04% a mais, para ganhar 20 dias de prazo, o que corresponde a uma taxa efetiva de $(1/"0,98")^(365/20) - 1 = "44,6%"$ ao ano. Para quem tem acesso a crédito mais barato, é vantajoso pagar no prazo do desconto e financiar-se com o banco; para quem não tem, é um custo alto de financiamento que sinaliza aperto de caixa.

#strong[Análise e controle do crédito.] A concessão considera os "cinco Cs" tradicionais (caráter, capacidade, capital, colateral e condições) e modelos de pontuação; o controle usa o prazo médio de recebimento, a análise por faixa de atraso (#emph[aging]) e a provisão para perdas (Capítulo 12). Soluções de liquidez são o #emph[desconto de duplicatas] (a empresa antecipa o recebimento, vendendo o título a um banco com desconto), o #emph[factoring] e a cessão a fundos de recebíveis (Capítulo 10).

=== 11.5 Estoques

Estoques servem para desacoplar compras, produção e vendas, e têm custos: capital imobilizado, armazenagem, obsolescência, perdas e seguros. O #strong[lote econômico de compra] (EOQ) equilibra o custo de pedir (fixo por pedido, $S$) e o custo de manter (proporcional ao estoque médio, $h$ por unidade por ano). Para demanda anual $D$,
$ Q^* = sqrt(2 D S / h), quad "custo total" = (D/Q) S + (Q/2) h. $
Com $D = 10.000$ unidades, $S = 50$ por pedido e $h = 4$ por unidade ao ano, $Q^* = sqrt(2 times 10.000 times 50 / 4) = 500$; são 20 pedidos por ano, e o custo total é de $20 times 50 + 250 times 4 = 2.000$. O custo é pouco sensível a erros em $Q$: com $Q = 400$ ou $Q = 625$, o custo é de 2.050 nos dois casos, só 2,5% acima do mínimo, o que torna a regra robusta. Na prática, acrescenta-se o #emph[estoque de segurança], que protege contra a variação da demanda e do prazo de entrega, e o ponto de reposição.

O #emph[just-in-time] reduz estoques ao mínimo por meio de entregas frequentes e sincronizadas, o que exige fornecedores confiáveis e reduz a flexibilidade a choques de oferta; a pandemia de 2020 e as crises logísticas mostraram o custo de estoques excessivamente enxutos, e muitas empresas passaram a manter estoques estratégicos. O efeito financeiro da redução de estoques é direto: reduzir o prazo médio de estoque da Alfa em 10 dias libera $1.200/365 times 10 = "32,9"$.

=== 11.6 Fornecedores e financiamento de curto prazo

O prazo concedido pelos fornecedores é uma fonte de financiamento espontânea: aumenta com as compras e não exige contrato formal. Mas o custo implícito, quando há desconto por antecipação, pode ser alto (item 11.4). Além do crédito comercial, o curto prazo é financiado por: #strong[empréstimos de capital de giro] (prazo fixo, juros pré ou pós-fixados), #strong[conta garantida] (limite rotativo), #strong[desconto de duplicatas e cessão de recebíveis], #strong[adiantamento sobre contratos de câmbio] (para exportadores) e #strong[notas comerciais e papéis de curto prazo] (para empresas maiores).

#exemplo("custo efetivo do desconto de duplicatas")[
  Uma empresa antecipa duplicatas com vencimento em 45 dias recebendo 97% do valor de face (desconto de 3%). A taxa do período é $1/"0,97" - 1 = "3,09%"$ em 45 dias, ou, em base mensal, $(1/"0,97")^(30/45) - 1 = "2,05%"$ ao mês, e, em base anual de 360 dias, $(1/"0,97")^(360/45) - 1 = "27,6%"$. A comparação correta é entre taxas efetivas na mesma base. Impostos e tarifas (como o IOF) aumentam o custo e devem ser incluídos.
]

=== 11.7 Gestão integrada

A gestão de giro é integrada: o #strong[ciclo financeiro] (Capítulo 3) resume a soma das políticas de estoque, crédito e fornecedores. Reduzir o prazo de recebimento da Alfa em 10 dias libera $2.000/365 times 10 = "54,8"$ de caixa, o equivalente a cerca de 16% da NCG de 350, e poupa os juros do crédito que financiava esse valor. Mas cada política afeta as demais: apertar o crédito reduz o prazo de recebimento e pode reduzir as vendas; alongar o prazo com fornecedores reduz a necessidade de capital e eleva o preço; reduzir estoques pode causar rupturas. Daí a importância de indicadores de acompanhamento (ciclo, NCG como porcentagem da receita, saldo de tesouraria) e de metas coordenadas entre áreas comercial, de operações e financeira.

#resumo[
  O capital de giro equilibra liquidez e rentabilidade. O modelo Fleuriet separa o capital de giro (recursos de longo prazo disponíveis para a operação), a NCG (necessidade) e o saldo de tesouraria (a diferença), e o saldo negativo persistente indica dependência de crédito de curto prazo e risco. O financiamento do giro varia entre conservador, agressivo e de casamento de prazos. O caixa se dimensiona por Baumol (fluxo constante) e Miller e Orr (fluxo aleatório). A política de crédito é um investimento incremental avaliado por contribuição, custo financeiro e perdas; descontos por antecipação têm taxas efetivas altas. O lote econômico minimiza o custo de pedir e de manter estoques. O custo de financiamentos de curto prazo deve ser comparado em taxas efetivas na mesma base.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Tratar a NCG como estática: ela cresce com as vendas, e o saldo de tesouraria pode piorar mesmo com lucro.
  - Aceitar descontos por pagamento antecipado, ou recusá-los, sem calcular a taxa efetiva anual.
  - Afrouxar o prazo de crédito avaliando só os clientes novos: a mudança vale para todos os clientes.
]

#exercicios[
  + Patrimônio líquido de 900, exigível de longo prazo de 500, ativo permanente de 1.200, ativos cíclicos de 800, passivos cíclicos de 350. Calcule o capital de giro (CDG), a NCG e o saldo de tesouraria, e interprete.
  + Necessidade anual de caixa de 7.200, custo de 40 por operação e taxa de 8% ao ano. Calcule o lote ótimo de resgate de Baumol, o número de operações por ano e o custo total.
  + Miller e Orr: custo de 30 por operação, desvio-padrão diário dos fluxos de 800, taxa diária de 0,04% e saldo mínimo de 1.000. Calcule $z$, o ponto de retorno e o limite superior.
  + Vendas de 2.400, margem de contribuição de 25%, prazo de 30 dias, custo de capital de 15%. A empresa avalia reduzir o prazo para 15 dias, com perda de 8% nas vendas e redução de 1,5 ponto de perdas sobre as vendas restantes (de 3% para 1,5%). A mudança compensa?
  + Calcule a taxa efetiva anual (365 dias) de abrir mão do desconto em "3/15, net 45".
  + Demanda de 6.400 unidades por ano, custo por pedido de 80 e custo de manutenção de 5 por unidade ao ano. Calcule o lote econômico, o número de pedidos e o custo total.
  + Desconto de duplicata de 60 dias com taxa de desconto comercial de 5% do valor de face. Calcule a taxa efetiva mensal e anual composta.
  + Uma empresa com receita de 3.650, CPV de 2.190, recebíveis de 300 e estoques de 360. Em quantos dias a empresa libera 100 de caixa reduzindo só o prazo de recebimento?
  + Explique por que uma empresa lucrativa pode ficar sem caixa durante o crescimento e dê quatro medidas para evitá-lo.
  + Compare as políticas conservadora e agressiva de financiamento do giro para uma empresa de demanda sazonal (varejo) e uma de demanda estável (serviços públicos).
]

== Capítulo 12 --- Tesouraria, crédito e hedge corporativo
#objetivos[
  - Descrever o papel da tesouraria e as práticas de centralização e de gestão de liquidez.
  - Medir o risco de crédito de clientes (perda esperada) e entender a provisão para perdas esperadas.
  - Explicar por que, apesar da irrelevância de Modigliani e Miller, as empresas fazem hedge.
  - Identificar exposições cambial, de juros e de preços de mercadorias e comparar instrumentos de hedge.
  - Calcular o hedge a termo, a razão de hedge de variância mínima e discutir políticas e contabilidade de hedge.
]

=== 12.1 A função de tesouraria

A #strong[tesouraria] administra o caixa, as aplicações financeiras, as linhas de crédito e os riscos de mercado (câmbio, juros, preços) da empresa. Suas tarefas incluem: projetar o fluxo de caixa de curto prazo (Capítulo 4); manter liquidez com linhas de crédito disponíveis; centralizar o caixa de várias unidades (#emph[cash pooling]) para reduzir saldos ociosos e custos de captação; aplicar excedentes em instrumentos de baixo risco e liquidez adequada; e negociar com bancos. A #emph[política de investimento do caixa] fixa limites de prazo, risco de crédito do emissor e de concentração; a #emph[política de endividamento] define estruturas e prazos aceitáveis; a #emph[política de hedge] define o que se protege e como.

A tesouraria é, portanto, um centro de custos que protege a operação, e não um centro de lucros; operações especulativas (sem exposição subjacente) são fonte frequente de perdas e de crises (item 12.5).

=== 12.2 Risco de crédito de clientes

A inadimplência dos clientes reduz o caixa e o lucro. Em termos esperados, a perda de uma carteira é o produto de três fatores:
$ "Perda esperada" = "PD" times "LGD" times "EAD", $
a #strong[probabilidade de inadimplência] (PD), a #strong[perda dada a inadimplência] (LGD, a fração não recuperada) e a #strong[exposição na inadimplência] (EAD). Para uma carteira de 500, com PD de 3% ao ano e LGD de 60%, a perda esperada é $500 times "0,03" times "0,60" = 9$. O preço do crédito, ou o prazo, deve cobrir a perda esperada e o custo de capital sobre o risco.

As normas contábeis (CPC 48, equivalente ao IFRS 9) exigem que as empresas reconheçam #strong[perdas esperadas] em recebíveis, e não apenas as incorridas: uma matriz de provisão por faixa de atraso, ajustada por expectativas, é a abordagem simplificada para recebíveis comerciais. Instrumentos de mitigação são o #emph[seguro de crédito], a cessão sem coobrigação, as garantias, os limites por cliente e a diversificação.

=== 12.3 Por que fazer hedge?

Em mercados perfeitos, a proposição de Modigliani e Miller diria que o hedge é irrelevante: os acionistas podem fazer hedge por conta própria, e o valor da empresa independe de a receita ser volátil. Mesmo assim, as empresas fazem hedge, por razões que decorrem das fricções do Capítulo 8.

+ #strong[Custos de dificuldades financeiras.] Reduzir a volatilidade reduz a probabilidade de insolvência, e portanto os custos esperados (Smith e Stulz, 1985).
+ #strong[Convexidade tributária.] Se o imposto é convexo (progressivo, ou com limite de compensação de prejuízos), a empresa de lucros voláteis paga mais imposto, em média, que a de lucros estáveis. No Brasil, a compensação de prejuízos fiscais de anos anteriores é limitada a 30% do lucro líquido ajustado do período (art. 15 da Lei 9.065/1995), sem prazo para usar o saldo, de modo que estabilizar lucros reduz impostos.
+ #strong[Subinvestimento.] O hedge garante caixa para financiar projetos de VPL positivo mesmo em maus cenários, evitando recorrer a capital externo caro (Froot, Scharfstein e Stein, 1993).
+ #strong[Agência e informação.] O hedge reduz a exposição dos gestores, não diversificados, a fatores que não controlam; facilita a avaliação do desempenho, separando o resultado da gestão do resultado do mercado.

#exemplo("convexidade tributária com limite de compensação")[
  Dois cenários com o mesmo lucro acumulado de 200 em três anos, alíquota de 34% e compensação de prejuízos limitada a 30% do lucro. Lucros estáveis, de 66,67 por ano: imposto total de $"0,34" times 200 = 68$. Lucros voláteis, de 200, $-200$ e 200: no ano 1, imposto de 68; no ano 2, prejuízo de 200, sem restituição; no ano 3, compensa-se só 30% de 200 (60), e o imposto é $"0,34" times 140 = "47,6"$. Imposto total de 115,6, contra 68 com lucros estáveis, e ainda restam 140 de prejuízo a compensar. A volatilidade custou 47,6 de imposto adiantado.
]

Os custos do hedge (prêmios, margens, taxa de carregamento, custo de oportunidade do caixa) e o risco de má execução contrapõem-se a esses benefícios. Hedge não é uma aposta: deve reduzir risco sem criar nova exposição.

=== 12.4 Exposições e instrumentos

As exposições relevantes são: a #strong[transacional] (fluxos já contratados em moeda estrangeira: recebíveis de exportação, dívida em dólar), a #strong[econômica] (efeito de longo prazo do câmbio sobre a competitividade e os fluxos futuros, mais difícil de medir e proteger) e a #strong[de conversão] (consolidação de subsidiárias). Outras exposições são as de #emph[juros] (dívida pós-fixada, ou dívida prefixada que financia ativos de rendimento pós-fixado) e as de #emph[preços de mercadorias] (insumos como energia, grãos e metais).

Os instrumentos (Livro de Investimentos, Capítulos 13 e 14) são: #strong[contratos a termo e futuros] (fixam hoje o preço de uma transação futura; no Brasil, o NDF de câmbio e o futuro de dólar da B3); #strong[swaps] (trocam fluxos, por exemplo, de taxa pré para CDI, ou de dólar para reais); #strong[opções] (garantem um piso ou teto, com prêmio) e #strong[estruturas com opções] (collars, que combinam compra e venda para reduzir o prêmio). A escolha depende de se o objetivo é eliminar o risco (termo, swap) ou manter o ganho em cenário favorável (opção), e de seu custo.

#exemplo("hedge a termo de recebível em dólar")[
  Uma exportadora receberá US\$ 10 milhões em seis meses. Câmbio à vista de R\$ 5,40; taxa de juros de 14% ao ano no Brasil e 4,5% nos Estados Unidos. Pela paridade coberta, o termo de seis meses é $"5,40" times ("1,14"/"1,045")^("0,5") = "R$ 5,6401"$ (com a base de 0,5 ano). Vendendo dólar a termo, a empresa fixa receita de R\$ 56,40 milhões. Sem hedge, a receita é de 48,0 (câmbio de R\$ 4,80), 54,0 (R\$ 5,40) ou 62,0 milhões (R\$ 6,20). O hedge protege em quedas do dólar (ganho de 8,40 contra o caso de R\$ 4,80), e custa a renúncia ao ganho em altas (perda de 5,60 contra o caso de R\$ 6,20). Note que o termo é superior ao câmbio à vista porque os juros brasileiros são maiores que os americanos: o #emph[carregamento] não é lucro do hedge, é o preço do prazo. Se o termo for igual ao câmbio esperado, o hedge não altera a receita esperada, só a dispersão; se houver prêmio de risco cambial, a diferença entre os dois é o que a empresa paga ou recebe por transferir o risco. A Figura 11 mostra o resultado.
]

#fig("fig_hedge", [Receita em reais de um recebível de US\$ 10 milhões, com e sem contrato a termo. O hedge fixa a receita; sem hedge, ela varia linearmente com o câmbio no vencimento.])

#strong[Razão de hedge de variância mínima.] Quando o instrumento não replica exatamente a exposição (por exemplo, hedge de um insumo com o futuro de outra mercadoria), a quantidade ótima de contratos, por unidade da exposição, é
$ h^* = rho (sigma_S) / (sigma_F), $
com $rho$ a correlação entre variações do preço à vista e do preço do contrato, e $sigma_S$ e $sigma_F$ seus desvios-padrão. Com $rho = "0,85"$, $sigma_S = "22%"$ e $sigma_F = "20%"$, $h^* = "0,935"$; a eficácia (redução da variância) é $rho^2 = "72,3%"$. Hedge imperfeito, ou #emph[risco de base], deixa uma parcela residual de risco.

=== 12.5 Políticas, governança e contabilidade de hedge

Uma política de hedge responsável define: o objetivo (proteger fluxos contratados e orçamento, e não obter ganho); os instrumentos permitidos e os proibidos; limites por exposição, por contraparte e de perda; a proporção coberta (por exemplo, 100% dos fluxos contratados e uma porcentagem decrescente dos futuros); a mensuração (valor justo e testes de efetividade); a segregação de funções (quem negocia não registra nem aprova); e o relato periódico ao conselho. A experiência da Sadia e da Aracruz em 2008 (Livro de Investimentos, Apêndice E) ilustra a falha de governança: derivativos que iam muito além da proteção das exportações deixaram as empresas expostas a uma #emph[alta] do dólar, o contrário do risco de um exportador, e geraram perdas de bilhões de reais quando o real se desvalorizou.

#strong[Contabilidade de hedge.] Pelo CPC 48 (IFRS 9), a empresa pode designar relações de hedge: de #emph[valor justo] (protege valor de ativo ou passivo reconhecido), de #emph[fluxo de caixa] (protege fluxos futuros altamente prováveis; a parte efetiva do ganho ou perda fica no patrimônio líquido, em outros resultados abrangentes, e é levada ao resultado quando o item protegido o afeta) e de #emph[investimento líquido] em operação no exterior. A designação exige documentação formal e demonstração de efetividade; sem ela, os derivativos são marcados a mercado no resultado, e o lucro oscila mesmo quando o hedge funciona economicamente.

#atencao[
  Os derivativos mal usados são uma causa recorrente de crises corporativas. Sinais de alerta: instrumentos complexos que o diretor financeiro não consegue explicar em uma frase; alavancagem (o instrumento paga mais, em módulo, do que a exposição protegida); ganhos limitados e perdas ilimitadas; ausência de limites e de relatórios independentes; e remuneração de gestores ligada ao lucro dos derivativos.
]

=== 12.6 Crédito e hedge na gestão financeira

A tesouraria e a gestão de crédito são partes do mesmo processo de proteção do caixa. Uma empresa que vende a prazo em moeda estrangeira, por exemplo, assume risco de crédito do cliente e risco cambial, e as respostas se somam (seguro de crédito e hedge cambial). A integração, no planejamento do Capítulo 4, ajuda a perceber os riscos relevantes: um orçamento de caixa com cenários de câmbio, de juros e de inadimplência identifica onde estão as maiores sensibilidades e quais merecem proteção.

#resumo[
  A tesouraria administra caixa, liquidez, crédito e riscos de mercado, como centro de proteção e não de lucro. O risco de crédito de clientes mede-se pela perda esperada (PD, LGD e EAD) e entra na provisão pelo CPC 48. Apesar da irrelevância de Modigliani e Miller, as empresas fazem hedge para reduzir custos de dificuldades financeiras, a convexidade tributária (com o limite brasileiro de compensação de prejuízos), o subinvestimento e problemas de agência. As exposições (transacional, econômica e de conversão) são protegidas com termos, futuros, swaps e opções; o termo cambial fixa a receita e o preço do prazo vem do diferencial de juros. A razão de hedge de variância mínima mede o hedge imperfeito. Boa governança de hedge exige objetivos claros, limites, segregação de funções e contabilidade de hedge.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Fazer hedge com objetivo de ganho: ele deve reduzir risco, não criar nova exposição.
  - Ler o carregamento do termo cambial como lucro do hedge: é o preço do prazo.
  - Supor hedge perfeito sem calcular a correlação e o risco de base, ou ignorar a contabilidade de hedge, que muda a volatilidade do resultado.
]

#exercicios[
  + Carteira de recebíveis de 800, PD de 4%, LGD de 50%. Calcule a perda esperada e a taxa de juros adicional que a empresa deve cobrar, em um prazo de um ano, para cobri-la (aproximadamente).
  + Receita esperada de US\$ 5 milhões em 9 meses, câmbio à vista de R\$ 5,00, juros de 13% ao ano no Brasil e 4% nos Estados Unidos. Calcule o termo de 9 meses (base de 0,75 ano) e a receita fixada.
  + Com o termo do exercício anterior, calcule a diferença entre a receita com hedge e sem hedge para câmbios de R\$ 4,50, R\$ 5,00 e R\$ 5,80 no vencimento.
  + A correlação entre as variações do preço de um insumo e as do contrato futuro disponível é de 0,9; os desvios-padrão são de 30% e de 25%. Calcule a razão de hedge ótima e a eficácia. Quantos contratos de 100 unidades protegem uma exposição de 5.000 unidades?
  + Lucros de $-300$, 300 e 100 em três anos (total de 100), alíquota de 34% e compensação de prejuízo limitada a 30% do lucro de cada ano. Calcule o imposto total e o imposto se o lucro fosse de 33,33 por ano. Quanto prejuízo resta a compensar?
  + Descreva três situações em que o hedge reduz valor (não só risco) e como evitá-las.
  + Dívida de US\$ 30 milhões e receita em reais. Compare as alternativas de hedge: termo, swap e opção de compra de dólares.
  + Uma exportadora faz hedge de 100% da receita esperada de 12 meses, mas as vendas efetivas ficam 30% abaixo. Qual o resultado do hedge em uma desvalorização forte do real? Que lição se tira para a proporção coberta?
  + Matriz de provisão: faixa a vencer, saldo 600, perda esperada de 1%; 1 a 30 dias de atraso, saldo 200, 5%; 31 a 90, saldo 100, 20%; mais de 90, saldo 50, 60%. Calcule a provisão e sua proporção do saldo total.
  + Por que a tesouraria não deve ser um centro de lucros? Dê duas salvaguardas de governança.
]
