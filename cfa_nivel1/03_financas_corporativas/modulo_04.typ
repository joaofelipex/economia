#import "../estilo.typ": *
== Módulo 4 --- Capital de giro e liquidez

#objetivos[
  - Medir o ciclo de conversão de caixa e interpretar o que faz esse prazo aumentar ou diminuir.
  - Comparar empresas pelos prazos de estoque, recebimento e pagamento.
  - Calcular o custo implícito de abrir mão do desconto de um fornecedor e decidir quando usá-lo.
  - Separar fontes primárias de fontes secundárias de liquidez e reconhecer o que estas últimas sinalizam.
  - Calcular índices de liquidez e perceber quando números iguais escondem situações diferentes.
  - Contrastar políticas conservadora, moderada e agressiva de investimento e financiamento do giro.
]

=== 4.1 O dinheiro preso na operação

Uma fábrica compra insumos hoje, vende o produto daqui a dois meses e recebe do cliente um mês depois. O negócio pode ser muito lucrativo, e ainda assim faltar dinheiro para a folha de pagamento na sexta-feira. A diferença entre o momento em que o caixa sai e o momento em que volta precisa ser financiada. Administrar o *capital de giro* (#emph[working capital]) é administrar essa diferença.

#definicao("capital de giro")[
  *Capital de giro total* é a diferença entre ativo circulante e passivo circulante. *Capital de giro líquido* (#emph[net working capital]), no uso dos analistas, exclui do ativo o caixa e os títulos de curto prazo e exclui do passivo a dívida financeira de curto prazo, para isolar o que decorre da operação:
  $ "NWC" = "Ativos circulantes operacionais" - "Passivos circulantes operacionais" $
  Os primeiros são contas a receber, estoques e despesas antecipadas; os segundos, fornecedores, salários e impostos a pagar.
]

A exclusão tem motivo: caixa e dívida bancária são decisões de financiamento, e não consequências da operação. Para comparar empresas de tamanhos diferentes, divide-se o capital de giro líquido pela receita. Uma empresa que precisa de \$~0,20 de giro para cada \$~1 vendido consome muito mais caixa ao crescer do que outra que precisa de \$~0,05.

=== 4.2 O ciclo de conversão de caixa

O caminho do dinheiro pode ser medido em dias, com três prazos médios:

$ "DOH" = "Estoque médio" / ("CMV"\/365) wide "DSO" = "Contas a receber médias" / ("Receita"\/365) wide "DPO" = "Fornecedores médios" / ("Compras"\/365) $

- *Dias de estoque* (#emph[days of inventory on hand], DOH): tempo entre a chegada do insumo e a venda.
- *Dias de vendas a receber* (#emph[days sales outstanding], DSO): tempo entre a venda e o recebimento.
- *Dias de contas a pagar* (#emph[days payable outstanding], DPO): tempo entre a compra e o pagamento ao fornecedor.

Estoque e fornecedores são registrados a custo, e por isso são comparados com o *custo da mercadoria vendida* (CMV) ou com compras. As contas a receber são registradas a preço de venda e comparam-se com a receita. Quando o enunciado não informa as compras, usa-se o CMV também no DPO. Se informar as duas contas, lembre que compras = CMV + estoque final − estoque inicial.

#definicao("ciclo de conversão de caixa")[
  O *ciclo de conversão de caixa* (#emph[cash conversion cycle], CCC) é o número de dias entre o pagamento aos fornecedores e o recebimento dos clientes:
  $ "CCC" = "DOH" + "DSO" - "DPO" $
  A soma DOH + DSO, sem descontar o prazo do fornecedor, é o *ciclo operacional* (#emph[operating cycle]).
]

#exemplo("dois varejistas, dois ciclos")[
  A Casa Ipê tem, no ano, receita de \$~7.300, CMV de \$~5.110 e compras de \$~5.475 (em milhares). Os saldos médios são: estoques, 700; contas a receber, 900; fornecedores, 600.

  Por dia, a empresa tem custo de $"5.110"\/365 = 14$, vende $"7.300"\/365 = 20$ e compra $"5.475"\/365 = 15$. Então
  $ "DOH" = 700 / 14 = 50 wide "DSO" = 900 / 20 = 45 wide "DPO" = 600 / 15 = 40 $
  $ "CCC" = 50 + 45 - 40 = 55 " dias" $

  A concorrente Rede Sabiá, que vende à vista e gira o estoque depressa, tem DOH de 22, DSO de 6 e DPO de 48 dias. Seu ciclo é $22 + 6 - 48 = -20$ dias. Ela recebe do consumidor, em média, 20 dias antes de pagar o fornecedor. Crescer, para a Sabiá, gera caixa; para a Ipê, consome.

  Quanto a Ipê liberaria reduzindo o DSO em 5 dias? Cada dia de vendas vale \$~20, logo $5 times 20 = 100$ mil, uma única vez. O ganho é de nível: libera o caixa quando o prazo cai, e não todo ano.
]

#fig("03_financas_corporativas/figuras/m04_ciclo", [Linha do tempo da Casa Ipê. O fornecedor financia os primeiros 40 dias\; os 55 restantes precisam de outra fonte.])

==== O que muda o ciclo

O ciclo encurta quando o estoque gira mais depressa, quando os clientes pagam mais cedo ou quando os fornecedores concedem mais prazo. Encurtar em geral é bom, mas há limites. Cortar estoque demais causa falta de produto. Cobrar com rigor excessivo afasta clientes que compram por causa do prazo. Esticar o pagamento além do combinado estraga a relação com o fornecedor, encarece o insumo e pode ser sinal de falta de caixa. Compare sempre com empresas do mesmo setor e modelo de negócio: um supermercado e um estaleiro não têm como apresentar o mesmo ciclo.

#table(
  columns: (1.7fr, 1fr, 1fr, 1.1fr),
  table.header([Evento], [Componente], [CCC], [Caixa]),
  [Clientes demoram mais a pagar], [DSO sobe], [Aumenta], [Consome],
  [Produto encalhado], [DOH sobe], [Aumenta], [Consome],
  [Desconto para clientes que antecipam], [DSO cai], [Diminui], [Libera, com custo de margem],
  [Fornecedor reduz o prazo], [DPO cai], [Aumenta], [Consome],
  [Empresa atrasa pagamentos], [DPO sobe], [Diminui], [Libera, com risco comercial],
)

#atencao[
  O sinal do DPO é negativo no ciclo. Um DPO #emph[maior] reduz o CCC. A armadilha mais comum é somar os três prazos. Repare também que um ciclo em queda não é sempre boa notícia: se caiu porque a empresa parou de pagar os fornecedores no prazo, o analista deve ficar preocupado.
]

=== 4.3 O crédito do fornecedor não é de graça

Condições como "2/10, net 40" significam desconto de 2% para pagamento em até 10 dias, ou valor cheio em até 40. Quem recusa o desconto paga 2% a mais para usar o dinheiro por outros 30 dias. É um empréstimo com taxa implícita alta, que se calcula como taxa efetiva anual:

$ "EAR" = (1 + d / (1 - d))^(365\/n) - 1 $

em que $d$ é o desconto percentual e $n$ é o número de dias entre o fim do prazo do desconto e o vencimento. O denominador $1 - d$ existe porque o valor efetivamente "emprestado" é o preço com desconto.

#exemplo("aproveitar ou não o desconto")[
  A Casa Ipê compra \$~100.000 em condições 2/10, net 40. Pagando no dia 10, desembolsa \$~98.000. Pagando no dia 40, \$~100.000. Usar \$~98.000 por 30 dias custa \$~2.000:
  $ "EAR" = (1 + "0,02" / "0,98")^(365\/30) - 1 = ("1,020408")^("12,1667") - 1 = "27,9%" $
  Se a linha bancária custa 12% ao ano, vale a pena tomar o empréstimo e pagar no dia 10. Se ainda assim a empresa resolver não aproveitar o desconto, deve pagar no dia 40, e não antes: entre os dias 11 e 40, antecipar não traz benefício algum.

  O custo cai quando o prazo adicional aumenta. Com vencimento em 60 dias, seriam 50 dias de uso, e $"EAR" = ("1,020408")^("7,3") - 1 = "15,9%"$.
]

#calculadora[
  Com a tecla de potência: `2 ÷ 98 + 1 =`, depois `y^x`, `( 365 ÷ 30 )`, `=`, `− 1 =`. Resultado: 0,2786. Alternativa com as teclas financeiras: N = 30/365, PV = 98, PMT = 0, FV = −100, CPT I/Y = 27,86. Aqui a taxa já sai anual e efetiva, desde que P/Y = 1.
]

=== 4.4 Liquidez e suas fontes

#definicao("liquidez")[
  *Liquidez* (#emph[liquidity]) é a capacidade de cumprir obrigações de curto prazo com caixa e ativos conversíveis rapidamente em caixa, sem perda relevante de valor. *Solvência* (#emph[solvency]) é a capacidade de honrar o conjunto das obrigações no longo prazo. Uma empresa solvente pode quebrar por falta de liquidez.
]

As *fontes primárias* (#emph[primary sources of liquidity]) são as de uso cotidiano. Recorrer a elas não altera a operação:

+ caixa e *títulos negociáveis* (#emph[marketable securities]) já disponíveis;
+ empréstimos usuais, como linhas bancárias, notas comerciais e crédito de fornecedores;
+ o caixa gerado pelo próprio negócio, inclusive por melhor gestão do giro.

As *fontes secundárias* (#emph[secondary sources of liquidity]) são usadas quando as primárias não bastam. Afetam a estratégia, custam caro ou indicam dificuldade:

+ reduzir ou suspender dividendos;
+ adiar ou cortar investimentos;
+ emitir ações, sobretudo a preço deprimido;
+ renegociar contratos, prazos e cláusulas de dívida;
+ vender ativos;
+ pedir proteção judicial contra credores.

#exemplo("o custo de obter liquidez vendendo ativos")[
  A Granito Sul precisa de \$~80 milhões em um mês. Tem um depósito cujo valor justo é \$~100 milhões. Para vender rápido, aceita \$~86 milhões e paga \$~4 milhões em corretagem e tributos. Recebe \$~82 milhões.

  Custo de liquidez: $(100 - 82)\/100 = "18%"$ do valor do ativo. Uma linha de crédito contratada um ano antes teria custado uma fração disso. A liquidez é barata quando não se precisa dela, e cara no momento da necessidade.
]

==== O que drena a liquidez

Os eventos que pioram a liquidez dividem-se conforme atinjam a entrada ou a saída de dinheiro. *Entraves* (#emph[drags on liquidity]) atrasam ou reduzem as entradas: clientes inadimplentes, estoque obsoleto, crédito mais caro. *Puxões* (#emph[pulls on liquidity]) antecipam as saídas: pagar antes do vencimento, ter o limite de crédito reduzido pelo fornecedor ou pelo banco.

=== 4.5 Índices de liquidez

$ "Corrente" = "Ativo circulante" / "Passivo circulante" wide "Seco" = ("Caixa" + "Títulos" + "Contas a receber") / "Passivo circulante" $
$ "Imediato" = ("Caixa" + "Títulos negociáveis") / "Passivo circulante" $

Do primeiro ao terceiro, retiram-se os ativos mais difíceis de transformar em dinheiro. O *índice corrente* (#emph[current ratio]) inclui estoques e despesas antecipadas. O *seco* (#emph[quick ratio] ou #emph[acid-test ratio]) elimina-os. O *imediato* (#emph[cash ratio]) conta apenas com o que já é caixa ou quase.

#exemplo("o mesmo índice corrente, liquidez muito diferente")[
  #table(
    columns: (1.8fr, 1fr, 1fr),
    table.header([Em \$ milhões], [Aurora], [Boreal]),
    [Caixa], [120], [40],
    [Títulos negociáveis], [80], [10],
    [Contas a receber], [300], [180],
    [Estoques], [400], [640],
    [Despesas antecipadas], [20], [30],
    [*Ativo circulante*], [*920*], [*900*],
    [*Passivo circulante*], [*460*], [*450*],
    [Índice corrente], [2,00], [2,00],
    [Índice seco], [$500\/460 = "1,09"$], [$230\/450 = "0,51"$],
    [Índice imediato], [$200\/460 = "0,43"$], [$50\/450 = "0,11"$],
  )
  Quem olha apenas o índice corrente conclui que as empresas são equivalentes. A Boreal, contudo, depende de vender estoques para pagar as contas. Se o estoque dela gira em poucos dias, o quadro é aceitável; se demora meses, é preocupante. Os índices devem ser lidos ao lado do ciclo de conversão.
]

Alguns cuidados. Índice alto demais pode significar caixa ocioso ou estoque parado. Um índice corrente inferior a 1 é normal em negócios com ciclo negativo. E os números de fim de período podem ser arrumados: se o índice corrente é maior que 1, pagar \$~50 de fornecedores com caixa aumenta o índice; se é menor que 1, diminui. Na Aurora, por exemplo, pagar 60 de fornecedores leva o índice de 2,00 para $860\/400 = "2,15"$, sem que ela tenha ficado mais líquida.

=== 4.6 Como financiar o giro

As opções de curto prazo diferem em custo, compromisso e flexibilidade.

#table(
  columns: (1.25fr, 2.2fr, 1.3fr),
  table.header([Instrumento], [Como funciona], [Uso típico]),
  [Fornecedores (#emph[accounts payable])], [Prazo concedido na compra\; sem juro explícito, mas com custo se há desconto recusado], [Empresas de todos os portes],
  [Linha não comprometida (#emph[uncommitted line])], [O banco oferece limite, mas pode retirá-lo a qualquer momento\; não cobra comissão pela disponibilidade], [Empresas de bom crédito, para folgas],
  [Linha comprometida (#emph[committed line])], [O banco se obriga por prazo definido, em geral de até um ano, e cobra comissão sobre o valor não usado], [Reserva confiável],
  [Crédito rotativo (#emph[revolver])], [Linha comprometida por vários anos, com saques e pagamentos livres e cláusulas restritivas], [Fonte mais segura entre as linhas],
  [Empréstimo com garantia de ativos], [Recebíveis ou estoques servem de garantia], [Empresas com crédito mais fraco],
  [Cessão de recebíveis (#emph[factoring])], [Venda das faturas com deságio\; o comprador faz a cobrança e pode assumir o risco de crédito], [Empresas pequenas ou com clientes melhores do que elas],
  [Notas comerciais (#emph[commercial paper])], [Título de curto prazo, sem garantia, vendido ao mercado e apoiado por linha bancária de reserva], [Emissores grandes e de ótimo crédito],
)

#exemplo("custo efetivo de uma linha e de uma cessão de recebíveis")[
  *Linha comprometida.* Limite de \$~10 milhões, juro de 7% ao ano sobre o valor usado e comissão de 0,5% sobre o não usado. A empresa usa, em média, \$~6 milhões. Custo: $6 times "7%" + 4 times "0,5%" = "0,42" + "0,02" = "0,44"$ milhão. Sobre o que foi usado, $"0,44"\/6 = "7,33%"$.

  *Cessão.* A empresa vende por \$~975.000 faturas de \$~1.000.000 que venceriam em 60 dias. O custo é $25\/975 = "2,564%"$ em 60 dias, ou $("1,025641")^(365\/60) - 1 = "16,7%"$ ao ano. Parte dessa diferença em relação à linha remunera a cobrança e o risco de inadimplência assumidos pelo comprador.
]

=== 4.7 Políticas de capital de giro

São duas decisões distintas: quanto manter em ativos circulantes e com que prazos financiá-los. Do lado do financiamento, convém separar o *ativo circulante permanente*, o mínimo que a empresa mantém mesmo no mês mais fraco, do *ativo circulante variável*, que cresce na alta estação.

- *Política conservadora* (#emph[conservative approach]): estoques e caixa folgados e financiamento predominante com dívida longa e capital próprio, inclusive para parte do giro variável. Há menos risco de faltar dinheiro ou de renovar dívida a taxa ruim, e o retorno costuma ser menor.
- *Política agressiva* (#emph[aggressive approach]): ativos circulantes enxutos e uso intenso de dívida curta, até para ativos permanentes. O custo é menor quando a curva de juros é positivamente inclinada, mas a empresa fica exposta ao *risco de rolagem* (#emph[rollover risk]) e à falta de produto.
- *Política moderada* (#emph[moderate] ou #emph[matching approach]): ativos permanentes com fontes longas, ativos variáveis com fontes curtas.

#fig("03_financas_corporativas/figuras/m04_politicas", [Quanto do ativo é financiado com fontes de longo prazo em cada política. O que fica acima da linha depende de dívida curta.])

#exemplo("retorno maior, folga menor")[
  Duas gestões possíveis para a mesma empresa, com EBIT de \$~120, ativo fixo de \$~500 e imposto de 25%. A dívida curta, único passivo circulante no exemplo, custa 5%, e a longa, 8%.

  #table(
    columns: (1.7fr, 1fr, 1fr),
    table.header([Em \$ milhões], [Conservadora], [Agressiva]),
    [Ativo circulante], [300], [150],
    [Ativo total], [800], [650],
    [Dívida curta / longa / capital próprio], [100 / 300 / 400], [225 / 100 / 325],
    [Juros], [$5 + 24 = 29$], [$"11,25" + 8 = "19,25"$],
    [Lucro líquido], [68,25], [75,56],
    [ROE], [17,1%], [23,3%],
    [Índice corrente], [3,00], [0,67],
  )
  Agora imagine um ano ruim: a dívida curta passa a custar 12%, e a falta de estoque reduz o EBIT da gestão agressiva para 80. O seu lucro cai para $(80 - 27 - 8) times "0,75" = "33,75"$, e o ROE, para 10,4%. Na conservadora, com EBIT mantido, o lucro é $(120 - 12 - 24) times "0,75" = 63$, e o ROE, 15,8%. A política agressiva não é errada; ela troca segurança por retorno em condições normais.
]

O objetivo final é o equilíbrio: liquidez suficiente para operar, honrar compromissos e aproveitar oportunidades, sem acumular ativos que rendem menos do que custam. A escolha depende da previsibilidade das vendas, do acesso a crédito, do nível dos juros e do que os concorrentes fazem.

#prova[
  Cálculos prováveis: CCC com os três prazos (atenção ao denominador de cada um), EAR do desconto recusado (use dias #emph[adicionais], não o prazo total) e índices. Nos conceituais, reconheça as fontes secundárias, que são as que mudam a operação ou comunicam fragilidade, e associe "dívida curta financiando ativo permanente" à política agressiva. Se a questão perguntar pela fonte bancária mais confiável, a ordem crescente é: linha não comprometida, comprometida, rotativo.
]

#mercado[
  No Brasil, a antecipação de recebíveis e o #emph[risco sacado], em que o banco paga ao fornecedor antes e a empresa compradora paga ao banco no vencimento, são fontes comuns de giro. O analista deve verificar se a obrigação aparece como fornecedores ou como dívida, porque a classificação altera o DPO e a alavancagem. Desde os exercícios iniciados em 2024, as normas contábeis internacionais (IAS 7 e IFRS 7) exigem divulgação específica desses acordos, mas não dizem em que linha do balanço a obrigação deve aparecer.
]

#resumo[
  - Capital de giro líquido operacional exclui caixa e dívida financeira.
  - $"CCC" = "DOH" + "DSO" - "DPO"$; estoque e fornecedores usam custo ou compras, e recebíveis usam receita.
  - Ciclo negativo significa que fornecedores financiam a operação.
  - Recusar desconto custa $(1 + d\/(1 - d))^(365\/n) - 1$, com $n$ igual aos dias adicionais de prazo.
  - Fontes primárias são rotineiras; as secundárias alteram a operação ou sinalizam dificuldade.
  - Corrente, seco e imediato são progressivamente mais exigentes; índice igual não garante liquidez igual.
  - Rotativo é a linha mais confiável; a não comprometida, a menos confiável.
  - A política conservadora usa mais ativos circulantes e fontes longas; a agressiva, o inverso, com maior retorno esperado e maior risco.
]

#questoes((
  (q: [Uma empresa tem receita anual de \$~3.650, CMV e compras de \$~2.920, estoque médio de \$~480, contas a receber médias de \$~500 e fornecedores médios de \$~320. O ciclo de conversão de caixa é mais próximo de:],
   a: [50 dias.], b: [70 dias.], c: [150 dias.],
   r: "B", e: [DOH = 480/8 = 60\; DSO = 500/10 = 50\; DPO = 320/8 = 40. CCC = 60 + 50 − 40 = 70. A troca os sinais de DSO e DPO (60 + 40 − 50). C soma os três prazos.]),
  (q: [Um fornecedor oferece condições 1/10, net 30. O custo efetivo anual de não aproveitar o desconto e pagar no dia 30 é mais próximo de:],
   a: [13,0%.], b: [20,1%.], c: [44,3%.],
   r: "B", e: [O prazo adicional é de 20 dias: $(1 + 1\/99)^(365\/20) - 1 = "20,1%"$. A usa 30 dias no expoente. C usa 10 dias, que é o prazo do desconto e não o do financiamento.]),
  (q: [Uma empresa com queda de caixa anuncia medidas. Qual delas representa uma fonte secundária de liquidez?],
   a: [Sacar parte de uma linha de crédito rotativo já contratada.],
   b: [Vender títulos do governo de curto prazo mantidos em tesouraria.],
   c: [Suspender o dividendo e vender uma unidade industrial.],
   r: "C", e: [Suspender dividendos e vender ativos muda a política ou a operação e sinaliza dificuldade. A e B são recursos rotineiros: empréstimo usual e títulos negociáveis.]),
  (q: [Uma empresa tem caixa de \$~60, títulos negociáveis de \$~30, contas a receber de \$~150, estoques de \$~210 e passivo circulante de \$~200. O índice seco é mais próximo de:],
   a: [0,45.], b: [1,20.], c: [2,25.],
   r: "B", e: [(60 + 30 + 150)/200 = 1,20. A é o índice imediato, sem contas a receber. C é o índice corrente, que inclui os estoques.]),
  (q: [Em comparação com uma política moderada, uma política agressiva de financiamento do giro tende a apresentar:],
   a: [maior exposição ao risco de renovação da dívida.],
   b: [maior participação de fontes de longo prazo.],
   c: [maior índice corrente.],
   r: "A", e: [Financiar ativos permanentes com dívida curta obriga a renovar com frequência. B e C descrevem a política conservadora.]),
  (q: [Uma empresa com receita anual de \$~1.825 milhões reduz o DSO de 48 para 40 dias, com vendas constantes. O efeito mais provável sobre o caixa é uma liberação:],
   a: [única de \$~40 milhões.], b: [anual de \$~40 milhões.], c: [única de \$~200 milhões.],
   r: "A", e: [Vendas diárias de 5\; redução de 8 dias libera 8 × 5 = 40 milhões, uma só vez, quando o saldo de recebíveis cai. B repete todo ano um ganho que ocorre uma vez. C é o novo saldo de contas a receber (40 × 5), e não a variação.]),
  (q: [Uma rede de varejo apresenta ciclo de conversão de caixa de −12 dias. A interpretação mais adequada é que ela:],
   a: [tem prejuízo operacional, financiado por dívida.],
   b: [recebe dos clientes, em média, antes de pagar os fornecedores.],
   c: [paga os fornecedores 12 dias depois do vencimento.],
   r: "B", e: [Um ciclo negativo indica que DPO supera DOH + DSO, ou seja, os fornecedores financiam a operação. A confunde prazo com lucro. C não decorre do dado: um DPO longo pode ter sido negociado e cumprido.]),
  (q: [Entre as alternativas bancárias, a que oferece disponibilidade mais segura ao tomador, em geral por vários anos, é:],
   a: [a linha não comprometida.], b: [a linha comprometida de curto prazo.], c: [o crédito rotativo.],
   r: "C", e: [O rotativo é um compromisso formal de prazo maior. A pode ser cancelada pelo banco a qualquer momento. B é um compromisso, porém em geral de até um ano, o que obriga a renová-la.]),
  (q: [Uma empresa tem índice corrente de 0,80. Se usar caixa para pagar parte dos fornecedores, o índice corrente:],
   a: [diminuirá.], b: [ficará igual.], c: [aumentará.],
   r: "A", e: [Subtrair o mesmo valor do numerador e do denominador reduz uma razão menor que 1. Por exemplo, 80/100 passa a 60/80 = 0,75. C ocorreria com índice maior que 1, e B apenas com índice igual a 1.]),
))
