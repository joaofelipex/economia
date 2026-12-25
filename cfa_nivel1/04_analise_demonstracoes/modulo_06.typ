#import "../estilo.typ": *
== Módulo 6 --- Análise de estoques

#objetivos[
  - Separar os custos que compõem o estoque dos que vão direto ao resultado.
  - Calcular custo das vendas e estoque final por FIFO, custo médio e LIFO, com preços em alta e em queda.
  - Converter demonstrações de LIFO para FIFO com a reserva LIFO e reconhecer uma liquidação LIFO.
  - Aplicar a regra do menor entre custo e valor realizável líquido, com reversão quando permitida.
  - Prever a direção dos índices conforme o método e interpretar notas e sinais sobre estoques.
]

=== 6.1 O que é custo do estoque

O *estoque* (#emph[inventory]) reúne bens para venda, em produção ou a consumir na produção. Seu custo inclui tudo o que foi necessário para colocá-lo no local e na condição atuais: preço de compra líquido de descontos comerciais e abatimentos, impostos não recuperáveis, frete de entrada, manuseio e *custos de transformação* (#emph[conversion costs]), isto é, mão de obra direta e custos indiretos de fabricação, rateados pela *capacidade normal*.

Vão para o resultado do período: perdas *anormais* de material e mão de obra, armazenagem de produto acabado (salvo se fizer parte do processo produtivo), despesas administrativas e despesas de venda.

Errar essa fronteira tem o mesmo efeito de capitalizar um gasto: enquanto os bens não são vendidos, o custo fica no balanço, e o lucro parece maior. Uma consequência menos óbvia: produzir muito acima das vendas dilui custos fixos no estoque e pode elevar o lucro sem que uma unidade a mais tenha sido vendida.

A equação básica governa todo o módulo:

$ "Estoque inicial" + "Compras" = "Custo das vendas" + "Estoque final" $

O lado esquerdo é o *custo dos bens disponíveis para venda* (#emph[cost of goods available for sale]). O método de custeio decide apenas como dividi-lo entre as duas parcelas da direita.

=== 6.2 Os métodos

#table(columns: (1.3fr, 1.9fr, 1.5fr),
  table.header([Método], [Hipótese sobre o custo], [Aceitação]),
  [Identificação específica (#emph[specific identification])], [Custo real de cada item; para itens não intercambiáveis, como joias e imóveis], [IFRS e US GAAP],
  [FIFO (#emph[first-in, first-out])], [Os primeiros custos vão para o custo das vendas; o estoque fica com os mais recentes], [IFRS e US GAAP],
  [Custo médio ponderado (#emph[weighted average cost])], [Custo médio dos bens disponíveis], [IFRS e US GAAP],
  [LIFO (#emph[last-in, first-out])], [Os últimos custos vão para o custo das vendas; o estoque fica com os antigos], [Só US GAAP],
)

Os métodos são hipóteses sobre o fluxo de *custos*, não sobre o movimento físico. Uma padaria americana pode usar LIFO e vender primeiro o pão mais velho. *Custo-padrão* e *método do varejo* (#emph[retail method]) são técnicas de medição aceitas quando aproximam o custo.

#exemplo("um ano com custos em alta")[
  A Pampa começa o ano com 100 unidades a \$~10. Compra 200 a \$~11, 200 a \$~12 e 150 a \$~13. Vende 500 unidades a \$~20.

  Bens disponíveis: 650 unidades, $"1.000" + "2.200" + "2.400" + "1.950" = "7.550"$. Restam 150 unidades.

  - *FIFO*: as 150 finais são da última compra, $150 times 13 = "1.950"$. Custo das vendas: 5.600.
  - *Custo médio*: $"7.550" \/ 650 = "11,615"$. Estoque final: 1.742. Custo das vendas: 5.808.
  - *LIFO periódico*: as 150 finais são 100 a \$~10 e 50 a \$~11, total de 1.550. Custo das vendas: 6.000.

  Com despesas de \$~1.500 e imposto de 25%:

  #table(columns: (1.6fr, 1fr, 1fr, 1fr),
    table.header([\$], [FIFO], [Custo médio], [LIFO]),
    [Receita], [10.000], [10.000], [10.000],
    [Custo das vendas], [5.600], [5.808], [6.000],
    [Lucro bruto], [4.400], [4.192], [4.000],
    [Lucro antes do imposto], [2.900], [2.692], [2.500],
    [Imposto], [725], [673], [625],
    [Lucro líquido], [2.175], [2.019], [1.875],
    [Estoque final], [1.950], [1.742], [1.550],
  )

  O LIFO mostra lucro \$~300 menor que o FIFO e paga \$~100 a menos de imposto. As compras em dinheiro são as mesmas; portanto, o caixa operacional do LIFO é \$~100 *maior*.
]

==== Sistema periódico e permanente

No sistema *periódico* (#emph[periodic]), o custo das vendas é apurado no fim do período; no *permanente* (#emph[perpetual]), a cada venda. Com FIFO e identificação específica, o resultado é igual. Com LIFO e custo médio, pode diferir, porque "o último custo" no momento da venda não é o último do ano.

#exemplo("LIFO nos dois sistemas")[
  Estoque inicial: 100 a \$~10. Venda de 60. Compra de 100 a \$~12. Venda de 50.
  - Periódico: das 110 vendidas, 100 saem a \$~12 e 10 a \$~10, total de \$~1.300.
  - Permanente: 60 a \$~10 e, depois, 50 a \$~12, total de \$~1.200.
  - FIFO, em qualquer sistema: 100 a \$~10 e 10 a \$~12, total de \$~1.120.
]

=== 6.3 Inflação, deflação e índices

Com custos em alta e estoques estáveis ou crescentes, o FIFO combina receitas atuais com custos antigos, o que aumenta a margem, e deixa no balanço valores recentes. O LIFO faz o oposto: resultado mais próximo do custo de reposição e balanço desatualizado. O custo médio fica no meio.

#fig("04_analise_demonstracoes/figuras/estoque_criterios", [Divisão do mesmo custo disponível entre custo das vendas e estoque final, para 500 unidades vendidas de 650. À esquerda, os dados da Pampa; à direita, os mesmos volumes com custos em queda.])

Na versão em queda, começa-se com 100 unidades a \$~13 e compram-se 200 a \$~12, 200 a \$~11 e 150 a \$~10, total de \$~7.400. O custo das vendas pelo FIFO é \$~5.900 e pelo LIFO, \$~5.500. A ordem se inverte.

#table(columns: (1.8fr, 1.2fr, 1.2fr),
  table.header([LIFO em comparação com FIFO], [Custos em alta], [Custos em queda]),
  [Custo das vendas], [Maior], [Menor],
  [Lucro bruto e líquido, margens], [Menores], [Maiores],
  [Estoque final], [Menor], [Maior],
  [Imposto pago (se o método fiscal for o mesmo)], [Menor], [Maior],
  [Caixa operacional], [Maior], [Menor],
  [Liquidez corrente], [Menor], [Maior],
  [Giro do estoque (#emph[inventory turnover])], [Maior], [Menor],
  [Dívida sobre patrimônio], [Maior], [Menor],
  [Patrimônio líquido], [Menor], [Maior],
)

O *giro do estoque* é o custo das vendas dividido pelo estoque médio, e os *dias de estoque* (#emph[days of inventory on hand], DOH) são 365 dividido pelo giro. Em alta de preços, o giro LIFO parece melhor por razão puramente contábil: numerador maior, denominador menor.

Para o analista, o ideal seria usar custo das vendas pelo LIFO, que reflete a reposição, e estoque pelo FIFO, que reflete o valor corrente. Nenhuma empresa publica essa combinação, mas a reserva LIFO permite montá-la.

=== 6.4 Reserva LIFO e conversão

Nos Estados Unidos, quem usa LIFO no imposto precisa usá-lo também nos relatórios financeiros (#emph[LIFO conformity rule]). Em compensação, divulga a *reserva LIFO*.

#definicao("reserva LIFO")[
  Diferença entre o estoque pelo FIFO (ou custo corrente) e o estoque pelo LIFO (#emph[LIFO reserve]). Representa o acréscimo acumulado que o LIFO deixou de mostrar no balanço.
]

$ "Estoque FIFO" = "Estoque LIFO" + "Reserva LIFO final" $
$ "Custo das vendas FIFO" = "Custo das vendas LIFO" - ("Reserva final" - "Reserva inicial") $

O estoque usa o *saldo* da reserva; o resultado usa a *variação*. Essa é a confusão mais explorada. A justificativa: o balanço carrega todas as diferenças acumuladas, e o resultado do ano só a diferença daquele ano.

Os demais ajustes: lucro líquido aumenta $Delta "reserva" times (1 - t)$; lucros acumulados aumentam $"reserva final" times (1 - t)$; e o imposto que teria sido pago ou diferido, $"reserva final" times t$, reduz o caixa ou aumenta o passivo.

#exemplo("de LIFO para FIFO")[
  A americana Dakota, fictícia, tem reserva LIFO de \$~200 no início e \$~250 no fim do ano; imposto de 25%. O efeito fiscal acumulado, $250 times "0,25" = "62,5"$, é tratado como passivo diferido.

  #table(columns: (1.9fr, 1fr, 1fr, 1fr),
    table.header([\$], [LIFO], [Ajuste], [FIFO]),
    [Receita], [4.500], [], [4.500],
    [Custo das vendas], [3.000], [−50], [2.950],
    [Outras despesas e juros], [1.060], [], [1.060],
    [Imposto], [110], [+12,5], [122,5],
    [*Lucro líquido*], [*330*], [*+37,5*], [*367,5*],
    [Estoque], [800], [+250], [1.050],
    [Outros ativos circulantes], [600], [], [600],
    [Imobilizado], [1.600], [], [1.600],
    [*Ativo total*], [*3.000*], [*+250*], [*3.250*],
    [Passivo circulante], [700], [], [700],
    [Dívida de longo prazo], [1.000], [], [1.000],
    [Imposto diferido], [0], [+62,5], [62,5],
    [Patrimônio líquido], [1.300], [+187,5], [1.487,5],
  )

  Os índices, com saldos finais:

  #table(columns: (2fr, 1fr, 1fr),
    table.header([Índice], [LIFO], [FIFO]),
    [Margem bruta], [33,3%], [34,4%],
    [Margem líquida], [7,3%], [8,2%],
    [Liquidez corrente], [2,00], [2,36],
    [Giro do estoque], [3,75], [2,81],
    [Dívida sobre patrimônio], [0,77], [0,67],
    [ROE], [25,4%], [24,7%],
  )

  Convertida, a Dakota parece mais lucrativa por venda, mais líquida e menos endividada, e, ao mesmo tempo, mais lenta no giro. O ROE *cai*, porque o patrimônio cresce proporcionalmente mais que o lucro. A empresa é a mesma.
]

==== Liquidação LIFO

Quando a empresa vende mais unidades do que compra, o custo das vendas alcança camadas antigas e baratas. É a *liquidação LIFO* (#emph[LIFO liquidation]). Com custos em alta, a margem sobe sem melhora do negócio, e o imposto sobe junto. O sinal típico é a *queda da reserva LIFO*, embora a reserva também possa cair porque os preços caíram; a nota esclarece.

#exemplo("lucro que sai do porão")[
  Estoque inicial LIFO de 300 unidades: 100 a \$~6 e 200 a \$~8. No ano, compra 400 a \$~12 e vende 600.

  Custo das vendas: $400 times 12 + 200 times 8 = "6.400"$. Se tivesse comprado as 600 a \$~12, o custo seria $"7.200"$. A liquidação elevou o lucro antes do imposto em \$~800 e, com imposto de 25%, o lucro líquido em \$~600. Na projeção do ano seguinte, esse ganho deve ser excluído, pois a camada de \$~8 não existe mais.
]

=== 6.5 Menor entre custo e valor realizável líquido

O estoque não pode ficar no balanço acima do que se espera recuperar.

#definicao("valor realizável líquido")[
  Preço de venda estimado no curso normal dos negócios, menos os custos estimados para concluir e para vender (#emph[net realisable value], NRV).
]

*IFRS*: menor entre custo e NRV. Se o NRV se recupera, a perda é *revertida*, até o limite da perda original; a reversão reduz o custo das vendas. O novo valor contábil nunca supera o custo original.

*US GAAP*: menor entre custo e NRV para FIFO, custo médio e demais métodos. Para LIFO e método do varejo, vale o *menor entre custo e mercado* (#emph[lower of cost or market]): "mercado" é o custo de reposição, com *teto* no NRV e *piso* no NRV menos a margem normal de lucro. *Reversões são proibidas*: o valor reduzido vira o novo custo.

#exemplo("perda, recuperação e as duas normas")[
  1.000 unidades com custo de \$~50. No fim do ano 1, o preço esperado é \$~52 e o custo de venda, \$~5: NRV de \$~47. A perda é de \$~3.000, e o estoque vai a \$~47.000 nas duas normas.

  No fim do ano 2, as unidades continuam em estoque e o NRV sobe para \$~53. Nas IFRS, revertem-se \$~3.000, e o estoque volta a \$~50.000, não a \$~53.000. Nos US GAAP, permanece em \$~47.000, e o ganho só aparece na venda.

  *Variante LIFO em US GAAP.* Custo de \$~50, reposição de \$~44, NRV de \$~47, margem normal de \$~5. Teto de 47, piso de 42; a reposição, 44, está entre os dois e é o "mercado". A perda é de \$~6 por unidade.
]

A redução pode ser lançada diretamente no estoque ou em conta retificadora (#emph[valuation allowance]), e em geral compõe o custo das vendas.

*Efeito nos índices no ano da perda:* lucro bruto, margens, ROA, liquidez corrente e patrimônio caem; a dívida sobre patrimônio sobe; o giro *sobe*, porque o estoque encolheu, o que não indica eficiência. A liquidez seca não muda, pois exclui estoques. No período seguinte, o custo menor eleva a margem das unidades vendidas. Uma empresa pode, por isso, exagerar a perda em um ano já ruim para colher lucro no próximo.

Perdas são menos frequentes em quem usa LIFO com preços em alta, pois o custo registrado já é antigo e baixo. Certos estoques fogem à regra geral: produtos agrícolas, minerais e os de negociantes de commodities podem ser mensurados a NRV ou a valor justo menos custos de venda, com variações no lucro.

=== 6.6 Mudança de método

Trocar de método é mudança de política: aplicação *retrospectiva*, com reapresentação dos anos comparativos. As IFRS exigem que o novo método traga informação mais relevante e confiável; os US GAAP, que seja preferível. A exceção é a mudança *para* LIFO nos US GAAP, em geral prospectiva, porque reconstruir camadas antigas costuma ser impraticável: o saldo existente vira a primeira camada. Empresas idênticas devem ser comparadas no mesmo método, e a mudança voluntária merece a pergunta de sempre: por que agora?

=== 6.7 Divulgações e sinais de alerta

As notas informam a política de custeio, o valor por classe, o total reconhecido como despesa, perdas e (nas IFRS) reversões, com suas causas, estoques dados em garantia e, nos US GAAP, a reserva e o efeito relevante de liquidação LIFO.

#table(columns: (1.6fr, 2.2fr),
  table.header([O que se observa], [O que pode significar]),
  [Matéria-prima e produtos em processo crescem], [Expectativa de aumento da demanda, ou compra antecipada antes de alta de preços],
  [Produtos acabados crescem mais que as vendas], [Demanda fraca, obsolescência e perdas futuras],
  [Dias de estoque em alta], [Produção excessiva, mix mais lento ou proteção contra falta de insumos],
  [Giro alto com vendas crescendo menos que o setor], [Estoque insuficiente e vendas perdidas],
  [Giro alto com vendas crescendo como o setor ou mais], [Gestão eficiente],
  [Reserva LIFO em queda], [Liquidação de camadas ou queda dos custos],
)

#exemplo("a nota contra o discurso")[
  A Trama diz no relatório que os estoques "acompanham o crescimento esperado". A nota mostra, em \$ milhões, matéria-prima de 40 para 31, produtos em processo de 25 para 22 e produtos acabados de 60 para 97. O total subiu de 125 para 150, ou 20%, com vendas em alta de 3%.

  Uma empresa que espera crescer compra insumos. A Trama fez o contrário: reduziu matéria-prima em 23% e acumulou acabados em 62%. A leitura mais coerente é de vendas abaixo do plano. O analista reduziria a projeção de margem, prevendo descontos ou perdas, e buscaria confirmação em dados do setor e em relatórios de concorrentes.
]

#prova[
  As questões de direção de índices supõem custos em alta e estoque estável ou crescente, salvo aviso. Leia a palavra #emph[declining], que inverte tudo. LIFO não é aceito nas IFRS. Reversão de perda: só nas IFRS e até o custo original. Conversão: balanço com o saldo da reserva, resultado com a variação.
]

#mercado[
  Não cai na prova. No Brasil, o CPC 16 segue o IAS 2, e o LIFO (conhecido como UEPS) não é aceito na contabilidade societária. No imposto de renda, o estoque final é avaliado pelo custo médio ou pelo custo dos bens adquiridos mais recentemente (RIR/2018, art. 307). O segundo critério corresponde ao FIFO, chamado aqui de PEPS, e o UEPS fica de fora.
]

#resumo[
  - O custo do estoque inclui compra, transformação e o necessário para deixá-lo pronto; exclui perdas anormais, vendas e administração.
  - O método divide o mesmo custo disponível entre custo das vendas e estoque final.
  - Custos em alta: LIFO tem maior custo das vendas, menor lucro, menor estoque e maior caixa operacional. Em queda, inverte.
  - FIFO dá o mesmo resultado nos sistemas periódico e permanente; LIFO e custo médio podem diferir.
  - Reserva LIFO: saldo no balanço, variação no resultado.
  - Liquidação LIFO infla o lucro uma única vez.
  - Estoque pelo menor entre custo e NRV; reversão só nas IFRS, até o custo original.
  - A perda reduz margem e liquidez corrente, e aumenta o giro.
  - Acabados crescendo acima das vendas é alerta de demanda fraca.
]

#questoes((
  (q: [Estoque inicial: 80 unidades a \$~5. Compras: 120 a \$~6 e depois 100 a \$~7. Vendas: 210 unidades. Pelo FIFO, o estoque final é mais próximo de:],
   a: [\$~460.], b: [\$~546.], c: [\$~630.], r: "C",
   e: [Restam 90 unidades, todas da última compra: 90 × 7 = 630. A alternativa A é o LIFO periódico (80 × 5 + 10 × 6). A alternativa B é o custo médio (1.820/300 × 90).]),
  (q: [O custo das vendas pelo LIFO é \$~2.400. A reserva LIFO passou de \$~180 para \$~240. Pelo FIFO, o custo das vendas é mais próximo de:],
   a: [\$~2.160.], b: [\$~2.340.], c: [\$~2.460.], r: "B",
   e: [2.400 − (240 − 180) = 2.340. A alternativa A subtrai o saldo final da reserva. A alternativa C soma a variação.]),
  (q: [Um item custa \$~84, tem preço de venda estimado de \$~90 e custos estimados para vender de \$~11. Pelas IFRS, o valor no balanço é mais próximo de:],
   a: [\$~79.], b: [\$~84.], c: [\$~90.], r: "A",
   e: [NRV: 90 − 11 = 79, menor que o custo. A alternativa B mantém o custo. A alternativa C usa o preço sem descontar os custos de venda.]),
  (q: [Um lote de custo \$~100 mil foi reduzido a \$~85 mil. No ano seguinte, ainda em estoque, seu NRV é \$~108 mil. Os valores contábeis em IFRS e em US GAAP, em milhares, serão, respectivamente:],
   a: [\$~85 e \$~85.], b: [\$~100 e \$~85.], c: [\$~108 e \$~85.], r: "B",
   e: [As IFRS revertem a perda até o custo original, 100; os US GAAP proíbem reversão. A alternativa A aplica a proibição às duas. A alternativa C ultrapassa o custo original.]),
  (q: [Com custos em alta e volumes estáveis, uma empresa que usa LIFO nos relatórios e no imposto, comparada à que usa FIFO, terá mais provavelmente:],
   a: [maior liquidez corrente e menor caixa operacional.],
   b: [menor liquidez corrente e menor caixa operacional.],
   c: [menor liquidez corrente e maior caixa operacional.], r: "C",
   e: [O estoque fica com custos antigos, o que reduz o ativo circulante, e o imposto menor aumenta o caixa. A alternativa A inverte os dois efeitos. A alternativa B erra o caixa: o custo maior não é desembolso extra, e o imposto cai.]),
  (q: [Uma empresa que usa LIFO reduziu fortemente a quantidade em estoque em um período longo de custos crescentes. O efeito mais provável no ano é:],
   a: [aumento da margem bruta que não deve se repetir.],
   b: [queda da margem bruta e do imposto.],
   c: [aumento da reserva LIFO.], r: "A",
   e: [Camadas antigas e baratas entram no custo das vendas e aumentam a margem uma vez. A alternativa B inverte o efeito. A alternativa C erra porque a venda das camadas antigas reduz a reserva.]),
  (q: [A reserva LIFO final é \$~300 milhões e a alíquota, 30%. Ao converter para FIFO, o patrimônio líquido aumenta, em milhões, cerca de:],
   a: [\$~90.], b: [\$~210.], c: [\$~300.], r: "B",
   e: [300 × (1 − 0,30) = 210. A alternativa A é o efeito fiscal. A alternativa C ignora o imposto.]),
  (q: [As vendas de uma indústria estão estáveis. Os produtos acabados subiram 40%, e a matéria-prima caiu 15%. A interpretação mais provável é:],
   a: [enfraquecimento da demanda.],
   b: [preparação para aumento da produção.],
   c: [efeito de liquidação LIFO.], r: "A",
   e: [Acabados acumulados com vendas paradas e menos insumos comprados sugerem procura abaixo do plano. A preparação para produzir mais (B) elevaria a matéria-prima. A liquidação (C) reduz quantidades, e aqui os acabados aumentaram.]),
  (q: [Em período de custos em queda, a empresa que usa FIFO, comparada à que usa LIFO, apresentará mais provavelmente:],
   a: [maior estoque final e maior margem bruta.],
   b: [menor custo das vendas e menor estoque final.],
   c: [maior custo das vendas e menor estoque final.], r: "C",
   e: [O FIFO leva ao resultado os custos antigos, agora os mais altos, e deixa no estoque os recentes, mais baixos. A alternativa A descreve o caso de alta. A alternativa B é impossível: o custo disponível é o mesmo, e as duas parcelas não podem cair juntas.]),
  (q: [Uma perda por redução do estoque ao NRV, lançada no custo das vendas, terá no mesmo ano o seguinte efeito mais provável:],
   a: [giro do estoque maior e margem bruta menor.],
   b: [giro do estoque menor e margem bruta menor.],
   c: [liquidez corrente maior e margem bruta maior.], r: "A",
   e: [O custo das vendas sobe e o estoque cai, o que aumenta o giro; a margem diminui. A alternativa B erra o giro. A alternativa C erra os dois, pois o ativo circulante e o lucro bruto diminuem.]),
))
