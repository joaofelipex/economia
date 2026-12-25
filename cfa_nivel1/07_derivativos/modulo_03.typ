#import "../estilo.typ": *
== Módulo 3 --- Benefícios, riscos e usos por emissores e investidores

#objetivos[
- Explicar como derivativos realocam risco, revelam informação e reduzem custos de operação.
- Identificar os riscos próprios desses contratos: alavancagem, base, liquidez, contraparte, opacidade e risco sistêmico.
- Medir o resultado de um hedge e o efeito da mudança da base.
- Associar cada tipo de exposição de uma empresa à relação de hedge contábil adequada.
- Comparar os objetivos e os instrumentos usados por emissores e por investidores.
]

=== 3.1 Para que servem os derivativos

==== Alocar e transferir risco

Uma exportadora não precisa gostar de risco cambial para ser boa no que produz. O derivativo permite que ela mantenha o risco que sabe administrar, o do negócio, e transfira o que não controla a quem aceita carregá-lo. A transferência é feita sem vender o ativo nem desfazer a operação que gerou o risco. Opções vão além e permitem moldar a distribuição de resultados: é possível eliminar perdas abaixo de um nível e conservar os ganhos acima dele, algo que não se consegue apenas comprando e vendendo o ativo à vista.

==== Revelar informação

Os preços de derivativos carregam informação (#emph[information discovery]). O preço futuro resume custo de carregamento e condições de oferta; a curva de futuros de juros sinaliza expectativas de política monetária, ainda que misturadas a um prêmio de risco; e o prêmio das opções permite extrair a *volatilidade implícita* (#emph[implied volatility]), a volatilidade que o mercado está cobrando. Muitas vezes a notícia aparece primeiro no futuro, que negocia mais horas e com menor custo, e só depois no mercado à vista.

==== Vantagens operacionais

- *Custos de transação menores*: comprar um futuro de índice sai mais barato que comprar todas as ações da carteira.
- *Menor desembolso inicial*: o contrato exige margem, não o valor integral.
- *Facilidade para vender a descoberto* (#emph[short]): vender um futuro não exige alugar o ativo.
- *Liquidez*: em muitos mercados o derivativo negocia mais que o subjacente.

==== Eficiência de mercado

Como há várias maneiras de montar a mesma exposição, um preço fora do lugar abre uma arbitragem barata de executar. A existência de derivativos aproxima os preços à vista do valor justo e melhora a *eficiência do mercado* (#emph[market efficiency]).

=== 3.2 Os riscos

#table(columns: (1.15fr, 2fr, 1.6fr),
  table.header([Risco], [Como aparece], [O que atenua]),
  [Alavancagem implícita (#emph[implicit leverage])], [Pequeno desembolso controla grande exposição; perdas podem superar o valor depositado], [Limites por exposição nocional, testes de estresse],
  [Falta de transparência], [Contratos complexos ou embutidos escondem a exposição real], [Divulgação, simplificação, controles internos],
  [Base (#emph[basis risk])], [Derivativo e exposição não variam na mesma medida, por ativo, prazo ou local diferentes], [Contrato mais próximo da exposição, balcão sob medida],
  [Liquidez (#emph[liquidity risk])], [Ajustes diários exigem caixa antes de o ganho do item protegido ser recebido], [Linhas de crédito, reserva de caixa, termo com CSA flexível],
  [Contraparte (#emph[counterparty credit risk])], [A parte devedora não paga], [Margem, garantias, compensação central],
  [Sistêmico (#emph[systemic risk])], [Posições grandes e interligadas espalham perdas], [Regulação, CCP, reporte de posições],
)

==== Alavancagem

Um investidor com \$100.000 compra futuros com nocional de \$1.000.000. Se o preço cair 7%, a perda é de \$70.000, ou 70% do capital, embora o ativo tenha tido apenas uma semana ruim. O problema raramente é o derivativo em si. É medir o risco pelo dinheiro depositado, quando ele deve ser medido pela exposição nocional.

==== Risco de base

A *base* (#emph[basis]) é a diferença entre o preço à vista do item protegido e o preço do futuro usado na proteção: $"base" = S - F$. Quando o hedge é encerrado antes do vencimento, ou quando o futuro é de um produto parecido, mas não idêntico, a base muda e sobra um resíduo.

#exemplo("companhia aérea que protege querosene com óleo de aquecimento")[
A Aérea Jacarandá comprará 420.000 galões de querosene daqui a três meses. Não há futuro líquido de querosene, então ela compra 10 contratos futuros de óleo de aquecimento de 42.000 galões cada.

#table(columns: (1.6fr, 1fr, 1fr, 1fr), align: (left, right, right, right),
  table.header([], [Hoje], [Em 3 meses], [Variação]),
  [Querosene à vista (\$/galão)], [2,60], [2,95], [+0,35],
  [Futuro de óleo de aquecimento], [2,40], [2,68], [+0,28],
  [Base], [0,20], [0,27], [+0,07],
)

Custo adicional do combustível: $"0,35" times "420.000" = "147.000"$.

Ganho no futuro: $"0,28" times "420.000" = "117.600"$.

Resíduo: $"147.000" - "117.600" = "29.400"$, que é a variação da base, $"0,07" times "420.000"$.

O hedge cobriu 80% do aumento. Trocou-se o risco de preço, grande, pelo risco de base, menor. Um termo de balcão sobre querosene eliminaria o resíduo, a um custo maior e com risco de contraparte.
]

==== Liquidez: quando o hedge certo quebra a empresa

Uma produtora vende futuros de 300.000 barris a \$75 para proteger a produção dos próximos meses. O petróleo sobe para \$88. Economicamente nada se perdeu, pois os barris no subsolo valem mais. Mas os futuros exigem $"13" times "300.000" = "3.900.000"$ em margem de variação *agora*, enquanto a receita maior só virá quando o óleo for vendido. Se a empresa não tiver caixa, pode ser obrigada a desfazer o hedge no pior momento. Um contrato a termo sem ajuste diário evitaria a chamada, mas transferiria a tensão para o risco de crédito.

=== 3.3 Como emissores usam derivativos

O termo #emph[issuer] designa aqui a empresa não financeira que emite dívida e ações. O uso predominante é a *gestão de risco*: estabilizar fluxos de caixa, proteger o valor de ativos e passivos ou ajustar o perfil da dívida.

#exemplo("vinícola com receita em euros")[
A Vinícola Serra Azul mantém contas em dólares e receberá €2 milhões em seis meses. O preço a termo é de 1,1240 \$/€. Uma put sobre o euro com exercício em 1,1200 custa \$0,0180 por euro.

#table(columns: (1.3fr, 1fr, 1fr, 1fr), align: (left, right, right, right),
  table.header([Receita em \$ milhões], [Câmbio 1,02], [Câmbio 1,12], [Câmbio 1,22]),
  [Sem proteção], [2,040], [2,240], [2,440],
  [Venda a termo], [2,248], [2,248], [2,248],
  [Put, já descontado o prêmio], [2,204], [2,204], [2,404],
)

Na linha da put, o prêmio total é de $"2.000.000" times "0,0180" = "36.000"$. Com câmbio em 1,02, a receita é $"2" times "1,12" - "0,036" = "2,204"$; com 1,22, a put expira e a receita é $"2" times "1,22" - "0,036" = "2,404"$.

O termo troca toda a incerteza por certeza. A put funciona como um seguro: garante um piso e preserva a alta, em troca do prêmio. Se a exportação ainda não está confirmada, a put tem outra vantagem, porque a empresa não fica obrigada a entregar euros que talvez não receba.
]

#fig("07_derivativos/figuras/hedge_cambial", [Receita em dólares da vinícola conforme o câmbio no vencimento. O termo fixa o resultado; a put cria um piso e mantém a participação na alta.], largura: 82%)

==== Contabilidade de hedge

Derivativos são registrados pelo valor justo, com variações no resultado do período. Isso cria um problema de calendário: o derivativo é marcado a mercado todo trimestre, enquanto o item protegido pode ser uma venda que ainda não ocorreu ou uma dívida ao custo amortizado. O lucro oscilaria por causa de um contrato que existe para reduzir risco. A *contabilidade de hedge* (#emph[hedge accounting]) corrige esse descasamento quando a relação é designada, documentada e eficaz. IFRS e US GAAP reconhecem três tipos, com diferenças em critérios de elegibilidade e de teste de eficácia que não são cobradas aqui.

#table(columns: (1.15fr, 1.55fr, 1.55fr, 1.4fr),
  table.header([Tipo], [O que protege], [Tratamento, em linhas gerais], [Exemplo]),
  [Fluxo de caixa (#emph[cash flow hedge])], [Variabilidade de fluxos futuros], [Parcela eficaz vai a outros resultados abrangentes (OCI) e passa ao resultado junto com o item protegido], [Swap em que o devedor de taxa flutuante passa a pagar fixa; termo de câmbio para venda prevista],
  [Valor justo (#emph[fair value hedge])], [Variação do valor de um ativo ou passivo reconhecido], [Derivativo e item protegido são ajustados no resultado e se compensam], [Swap em que o emissor de dívida fixa passa a receber fixa e pagar flutuante; futuro sobre estoque],
  [Investimento líquido (#emph[net investment hedge])], [Patrimônio de subsidiária no exterior], [Vai a OCI, no mesmo lugar do ajuste de conversão], [Termo de moeda ou dívida em moeda estrangeira],
)

#prova[
A associação entre exposição e tipo de hedge é o ponto mais cobrado. Pergunte o que está variando. Se é o *fluxo* (dívida flutuante, compra prevista), é #emph[cash flow hedge]. Se é o *valor* de algo com fluxo fixo já no balanço (dívida prefixada, estoque), é #emph[fair value hedge]. Se é o *patrimônio de uma operação estrangeira*, é #emph[net investment hedge].
]

=== 3.4 Como investidores usam derivativos

O investidor também faz hedge, mas seu cardápio é mais amplo, porque para ele assumir risco é parte do negócio.

- *Replicar uma exposição*: comprar futuros de índice enquanto o caixa novo não é investido (#emph[cash equitization]).
- *Reduzir ou ampliar exposição*: vender futuros para baixar o beta da carteira por algumas semanas ou pagar taxa fixa em um swap para reduzir a duração, sem vender os títulos.
- *Proteger ganhos*: comprar puts sobre posições existentes.
- *Gerar renda*: vender calls sobre ações da carteira, abrindo mão da alta acima do exercício.
- *Buscar retorno*: expressar uma visão sobre direção, volatilidade ou crédito que seria cara ou impossível à vista.

#exemplo("caixa à espera de investimento")[
Um fundo de pensão recebe \$80 milhões e levará dois meses para escolher as ações. Para não ficar fora do mercado, compra futuros de um índice cotado a 4.000 pontos, com multiplicador de \$50.

Nocional por contrato: $"4.000" times "50" = "200.000"$.

$ "Número de contratos" = "80.000.000" / "200.000" = "400" $

Se o índice subir 2,5%, o ganho é de $"400" times "50" times "100" = "2.000.000"$, igual a 2,5% de \$80 milhões. À medida que as ações são compradas, os futuros são encerrados.
]

=== 3.5 Emissores e investidores comparados

#table(columns: (1.1fr, 1.6fr, 1.7fr),
  table.header([Aspecto], [Emissores], [Investidores]),
  [Motivo dominante], [Reduzir risco de fluxos, ativos e passivos do negócio], [Gerir exposição e buscar retorno, além de proteger],
  [Risco típico], [Câmbio, juros da dívida, insumos e produtos], [Mercado, duração, crédito, moeda da carteira],
  [Instrumentos preferidos], [Balcão, sob medida, para coincidir com a exposição e facilitar a contabilidade de hedge], [Futuros e opções de bolsa, pela liquidez, e também swaps],
  [Efeito contábil], [Contabilidade de hedge é relevante para suavizar o lucro], [Carteira já é marcada a mercado, e o descasamento é menor],
  [Horizonte], [Data do fluxo comercial ou da dívida], [Definido pela estratégia, com ajustes frequentes],
)

A preferência dos emissores pelo balcão tem lógica dupla. O contrato pode espelhar valor, data e indexador da dívida, o que elimina o risco de base e torna a relação de hedge fácil de demonstrar. O investidor, em geral, precisa entrar e sair com rapidez, e valoriza mais a liquidez da bolsa.

#atencao[
Fazer hedge não é ganhar dinheiro com o derivativo. No exemplo da vinícola, se o euro sobe para 1,22, o termo "perde" \$0,096 por euro em relação à venda à vista. Isso não torna o hedge um erro: a decisão deve ser avaliada pelo resultado conjunto e pela informação disponível na data em que foi tomada.
]

#mercado[
Em 2008, algumas empresas brasileiras com receita em dólar tiveram perdas bilionárias com derivativos cambiais de balcão que iam muito além de sua exposição comercial. O episódio reúne quase toda a lista de riscos da seção 3.2: alavancagem, opacidade, assimetria mal compreendida e falta de liquidez para honrar garantias. O caso não cai na prova, mas ilustra a fronteira entre hedge e especulação.
]

#resumo[
- Derivativos realocam risco sem transferir o ativo, revelam informação e reduzem custos operacionais.
- Os principais riscos são alavancagem implícita, opacidade, base, liquidez, contraparte e risco sistêmico.
- A base é $S - F$; o resultado residual de um hedge de volume igual é a variação da base.
- O ajuste diário pode exigir caixa antes que o ganho do item protegido se realize.
- Emissores usam derivativos sobretudo para estabilizar fluxos e valores do negócio.
- Hedge de fluxo de caixa protege variabilidade de fluxos; hedge de valor justo protege o valor de item reconhecido; hedge de investimento líquido protege operações no exterior.
- Investidores usam derivativos para replicar, ajustar, proteger e buscar retorno.
- O hedge deve ser julgado pelo resultado conjunto, e não pelo ganho isolado do derivativo.
]

#questoes((
  (q: [Uma empresa com dívida de taxa flutuante contrata um swap em que paga taxa fixa e recebe flutuante. Se designada como hedge, a relação é mais bem classificada como:],
   a: [hedge de valor justo.], b: [hedge de fluxo de caixa.], c: [hedge de investimento líquido.], r: "B",
   e: [O que varia são os pagamentos de juros, isto é, fluxos futuros. A seria o caso de uma dívida *fixa* convertida em flutuante. C se aplica a participação em operação estrangeira.]),
  (q: [Um produtor vende futuros para proteger um estoque. A base, definida como preço à vista menos futuro, passa de −\$0,30 para −\$0,50 por unidade, e o volume protegido é igual ao dos contratos. O resultado conjunto por unidade é:],
   a: [perda de \$0,20.], b: [perda de \$0,80.], c: [ganho de \$0,20.], r: "A",
   e: [Comprado no ativo e vendido no futuro, o produtor ganha com a variação da base: $-"0,50" - (-"0,30") = -"0,20"$. B soma as bases em vez de subtraí-las. C seria o resultado de quem está vendido no ativo e comprado no futuro.]),
  (q: [Uma produtora de gás vendeu futuros para proteger vendas dos próximos doze meses. Os preços sobem com força. O risco que mais provavelmente se materializa no curto prazo é o de:],
   a: [crédito da câmara de compensação.], b: [perda econômica total da posição combinada.], c: [liquidez, por causa das margens de variação.], r: "C",
   e: [As perdas nos futuros são pagas dia a dia, e o ganho na venda do gás só vem depois. A é improvável, dado o conjunto de garantias da câmara. B ignora que o gás a ser vendido se valorizou.]),
  (q: [Em relação a um termo de câmbio, a compra de uma put sobre a moeda a receber é mais adequada quando a empresa:],
   a: [não tem certeza de que a venda ao exterior será concretizada.], b: [quer eliminar qualquer desembolso inicial.], c: [deseja travar exatamente uma única taxa de câmbio.], r: "A",
   e: [A put dá direito sem obrigação; se a venda não ocorrer, a empresa não precisa entregar moeda. B favorece o termo, que não cobra prêmio. C também descreve o termo; com a put, a taxa efetiva varia acima do piso.]),
  (q: [Um gestor tem \$45 milhões em caixa e quer exposição imediata a um índice cotado a 3.000 pontos, com futuro de multiplicador \$100. O número de contratos a comprar é:],
   a: [150.], b: [450.], c: [15.000.], r: "A",
   e: [Nocional por contrato: $"3.000" times "100" = "300.000"$; $"45.000.000"\/"300.000" = "150"$. B divide o caixa por 100.000, tratando o índice como 1.000 pontos. C divide só pelo nível do índice e ignora o multiplicador.]),
  (q: [A alavancagem implícita em derivativos decorre do fato de que:],
   a: [o investidor toma um empréstimo bancário para depositar a margem.], b: [os preços de derivativos são sempre mais voláteis que os do subjacente.], c: [a exposição ao subjacente é grande em relação ao capital inicialmente desembolsado.], r: "C",
   e: [Pequeno desembolso e exposição integral definem a alavancagem. A margem não é empréstimo, e nada exige que seja financiada. B é incorreta: o preço de um futuro costuma variar em proporção parecida à do ativo; o que amplifica o retorno é o capital menor.]),
  (q: [Em comparação com emissores, investidores mais provavelmente:],
   a: [preferem contratos sob medida para facilitar a contabilidade de hedge.], b: [usam derivativos também para aumentar exposições a risco.], c: [restringem o uso de derivativos a riscos de juros da própria dívida.], r: "B",
   e: [Investidores usam derivativos para proteger, replicar e ampliar exposições. A e C descrevem motivações típicas de emissores.]),
  (q: [O prêmio das opções sobre um índice sobe muito, sem mudança no nível do índice, nos juros ou no prazo. A informação mais diretamente revelada é que:],
   a: [o mercado espera queda do índice.], b: [a volatilidade implícita aumentou.], c: [o custo de carregamento do índice diminuiu.], r: "B",
   e: [Mantidos os demais fatores, prêmio maior significa volatilidade implícita maior. A é tentadora, mas a alta conjunta de calls e puts não indica direção. C afetaria calls e puts em sentidos opostos.]),
  (q: [Uma empresa emitiu dívida de taxa fixa e entra em um swap para receber fixa e pagar flutuante, designado como hedge. O tratamento contábil é, em linhas gerais:],
   a: [ganhos e perdas do swap em outros resultados abrangentes até o vencimento da dívida.], b: [nenhum registro, porque o swap tem valor inicial zero.], c: [variações do swap e do valor da dívida atribuíveis ao risco protegido reconhecidas no resultado.], r: "C",
   e: [Trata-se de hedge de valor justo: os dois lados passam pelo resultado e se compensam. A descreve a parcela eficaz do hedge de fluxo de caixa. B confunde valor inicial com valor ao longo da vida do contrato.]),
))
