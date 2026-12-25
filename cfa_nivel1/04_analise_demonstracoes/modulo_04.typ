#import "../estilo.typ": *
== Módulo 4 --- Fluxo de caixa I: elaboração e conversão

#objetivos[
  - Classificar entradas e saídas em operacionais, de investimento e de financiamento.
  - Ligar cada linha do fluxo de caixa ao resultado e às variações do balanço.
  - Elaborar o fluxo operacional pelos métodos direto e indireto, com dados de resultado e balanço.
  - Converter um fluxo indireto em direto.
  - Comparar as regras das IFRS e dos US GAAP, inclusive a mudança trazida pelo IFRS 18.
]

=== 4.1 Por que uma demonstração só para o caixa

O lucro mede desempenho por competência; as contas são pagas em dinheiro. Uma empresa lucrativa pode quebrar se cresce vendendo a prazo e pagando à vista. A *demonstração dos fluxos de caixa* explica a variação do *caixa e equivalentes* (#emph[cash and cash equivalents]), aplicações de curtíssimo prazo, muito líquidas e com risco irrelevante de mudança de valor.

#table(columns: (1.2fr, 1.7fr, 1.7fr),
  table.header([Atividade], [Entradas], [Saídas]),
  [Operacional (#emph[operating], CFO)], [Recebimento de clientes; venda de títulos mantidos para negociação], [Fornecedores, salários, impostos; compra de títulos para negociação],
  [Investimento (#emph[investing], CFI)], [Venda de imobilizado, de participações e de títulos; recebimento de principal emprestado], [Compra de imobilizado, intangíveis e participações; empréstimos concedidos],
  [Financiamento (#emph[financing], CFF)], [Emissão de ações e de dívida], [Recompra de ações, amortização de principal, dividendos],
)

Juros e dividendos dependem da norma e são discutidos na seção 4.6.

*Transações sem caixa* (#emph[non-cash investing and financing activities]), como trocar dívida por ações ou adquirir um prédio com financiamento direto do vendedor, *não* entram na demonstração e são divulgadas em nota. O analista deve considerá-las: a empresa investiu e se endividou, embora nenhum dinheiro tenha passado por sua conta.

=== 4.2 As ligações entre as três demonstrações

Todo saldo de balanço obedece à mesma relação: saldo final é igual a saldo inicial mais o que entrou, menos o que saiu. Conhecidos três termos, obtém-se o quarto. É assim que se chega ao caixa sem ter o extrato bancário.

$ "Recebido de clientes" = "Receita" - Delta "Contas a receber" + Delta "Receita diferida" $
$ "Pago a fornecedores" = "Custo das vendas" + Delta "Estoques" - Delta "Fornecedores" $
$ "Pago em outra despesa" = "Despesa" + Delta "Despesas antecipadas" - Delta "Contas a pagar" $

O sinal decorre da lógica: se as contas a receber sobem, parte da receita não virou dinheiro; se a conta de fornecedores sobe, parte da compra ainda não foi paga. Regra única: *aumento de ativo consome caixa; aumento de passivo fornece caixa*.

#table(columns: (1.4fr, 1.6fr, 1.6fr),
  table.header([Conta do balanço], [O que a aumenta], [O que a reduz]),
  [Contas a receber], [Receita a prazo], [Recebimentos, baixas],
  [Imobilizado bruto], [Compras], [Custo dos bens vendidos],
  [Depreciação acumulada], [Depreciação do ano], [Depreciação dos bens vendidos],
  [Dívida], [Captação], [Amortização],
  [Lucros acumulados], [Lucro líquido], [Dividendos declarados],
)

=== 4.3 O caso Aurora

A Aurora Equipamentos é fictícia e acompanhará este módulo e o próximo. Valores em \$ milhões.

#table(columns: (1.6fr, 0.7fr, 1.8fr, 0.7fr, 0.7fr),
  table.header([Resultado do ano 2], [], [Balanço], [Ano 1], [Ano 2]),
  [Receita], [1.200], [Caixa], [80], [118],
  [Custo das vendas], [(720)], [Contas a receber], [150], [180],
  [Salários], [(150)], [Estoques], [120], [140],
  [Outras despesas], [(80)], [Despesas antecipadas], [15], [10],
  [Depreciação], [(60)], [Imobilizado bruto], [800], [890],
  [Ganho na venda de máquina], [10], [Depreciação acumulada], [(300)], [(330)],
  [Lucro operacional], [200], [*Ativo total*], [*865*], [*1.008*],
  [Juros], [(40)], [Fornecedores], [90], [105],
  [Lucro antes do imposto], [160], [Salários a pagar], [25], [20],
  [Imposto (25%)], [(40)], [Juros a pagar], [10], [10],
  [*Lucro líquido*], [*120*], [Imposto a pagar], [12], [15],
  [], [], [Dívida de longo prazo], [380], [430],
  [], [], [Capital social], [200], [210],
  [], [], [Lucros acumulados], [148], [218],
  [], [], [*Passivo e patrimônio*], [*865*], [*1.008*],
)

Informações adicionais: a máquina vendida custara 50, tinha depreciação acumulada de 30 e foi vendida por 30; a empresa captou 90 de dívida nova. O custo das vendas não inclui depreciação, e as despesas antecipadas se referem a "outras despesas".

Convém fechar o balanço antes de começar. Lucros acumulados: $148 + 120 - "dividendos" = 218$, logo dividendos de 50. Imobilizado bruto: $800 + "compras" - 50 = 890$, logo compras de 140. Depreciação acumulada: $300 + 60 - 30 = 330$, confere. Dívida: $380 + 90 - "amortização" = 430$, logo amortização de 40.

=== 4.4 Os dois métodos

O *método direto* (#emph[direct method]) lista recebimentos e pagamentos. O *método indireto* (#emph[indirect method]) parte do lucro e o ajusta até chegar ao mesmo total. A diferença existe *somente* no fluxo operacional; investimento e financiamento são iguais.

==== Método direto

#table(columns: (1.4fr, 2fr, 0.8fr),
  table.header([Linha], [Cálculo], [\$ milhões]),
  [Recebido de clientes], [$"1.200" - (180 - 150)$], [1.170],
  [Pago a fornecedores], [$720 + (140 - 120) - (105 - 90)$], [(725)],
  [Pago a empregados], [$150 - (20 - 25)$], [(155)],
  [Outras despesas pagas], [$80 + (10 - 15)$], [(75)],
  [Juros pagos], [$40 - (10 - 10)$], [(40)],
  [Imposto pago], [$40 - (15 - 12)$], [(37)],
  [*Fluxo operacional*], [], [*138*],
)

A depreciação não aparece, porque não é caixa. O ganho de 10 também não: todo o dinheiro da venda da máquina está no fluxo de investimento.

==== Método indireto

#table(columns: (2.6fr, 0.8fr),
  table.header([Linha], [\$ milhões]),
  [Lucro líquido], [120],
  [Mais: depreciação], [60],
  [Menos: ganho na venda de máquina], [(10)],
  [Aumento de contas a receber], [(30)],
  [Aumento de estoques], [(20)],
  [Redução de despesas antecipadas], [5],
  [Aumento de fornecedores], [15],
  [Redução de salários a pagar], [(5)],
  [Aumento de imposto a pagar], [3],
  [*Fluxo operacional*], [*138*],
)

Os ajustes são de três tipos:
+ *itens sem caixa*: somam-se depreciação, amortização, perdas por desvalorização, amortização de desconto de dívida, aumento de imposto diferido passivo e remuneração em ações; subtrai-se a amortização de prêmio e o lucro de coligadas ainda não recebido;
+ *resultados de investimento ou financiamento*: subtraem-se ganhos e somam-se perdas;
+ *variações do capital de giro operacional*: aumento de ativo subtrai, aumento de passivo soma. Dívida de curto prazo com bancos e dividendos a pagar ficam de fora, pois pertencem ao financiamento.

#atencao[
  A depreciação não gera caixa. Ela é somada porque foi subtraída no cálculo do lucro sem que houvesse desembolso. Dobrar a depreciação contábil reduz o lucro e aumenta o ajuste na mesma medida; o caixa só muda se o imposto mudar.
]

==== Investimento, financiamento e fechamento

#table(columns: (2.2fr, 1.8fr, 0.8fr),
  table.header([Linha], [Cálculo], [\$ milhões]),
  [Compra de imobilizado], [$890 - 800 + 50$], [(140)],
  [Venda da máquina], [valor contábil 20 + ganho 10], [30],
  [*Fluxo de investimento*], [], [*(110)*],
  [Dívida captada], [dado], [90],
  [Dívida amortizada], [$380 + 90 - 430$], [(40)],
  [Emissão de ações], [$210 - 200$], [10],
  [Dividendos pagos], [$148 + 120 - 218$], [(50)],
  [*Fluxo de financiamento*], [], [*10*],
  [*Variação do caixa*], [$138 - 110 + 10$], [*38*],
)

O caixa passa de 80 para 118, e a variação confere com o balanço.

#fig("04_analise_demonstracoes/figuras/ponte_caixa", [Fluxo de caixa da Aurora pelo método direto, em \$ milhões. "Salários e outros" reúne 155 de salários e 75 de outras despesas; "juros e imposto", 40 e 37.])

#prova[
  O caixa recebido na venda de um ativo é a conta mais cobrada: $"valor contábil" + "ganho"$ ou $"valor contábil" - "perda"$. Quando a questão fornece só saldos, ache primeiro o custo do bem vendido (imobilizado bruto) e a depreciação acumulada dele (conta redutora). Dividendos *pagos* são os declarados menos o aumento de dividendos a pagar.
]

=== 4.5 Do indireto ao direto

Quase todas as empresas publicam o método indireto, mas o direto mostra melhor de onde vem o dinheiro. A conversão tem três passos:

+ *Agregar*: separar o lucro líquido em receitas totais e despesas totais.
+ *Limpar*: retirar o que não é caixa e o que pertence a investimento ou financiamento (depreciação, ganhos, perdas).
+ *Ajustar*: converter cada linha restante de competência para caixa, com as variações do capital de giro.

#exemplo("conversão da Aurora")[
  *Passo 1.* Receitas e ganhos: $"1.200" + 10 = "1.210"$. Despesas: $720 + 150 + 80 + 60 + 40 + 40 = "1.090"$. Diferença: 120, o lucro líquido.

  *Passo 2.* Retirando o ganho de 10 e a depreciação de 60, restam receitas de 1.200 e despesas de 1.030.

  *Passo 3.* Cada linha passa de competência para caixa:
  #table(columns: (1.3fr, 0.8fr, 1.7fr, 0.8fr),
    table.header([Linha], [Competência], [Ajuste], [Caixa]),
    [Clientes], [1.200], [−30 de contas a receber], [1.170],
    [Fornecedores], [720], [+20 de estoques, −15 de fornecedores], [725],
    [Salários], [150], [+5 de salários a pagar], [155],
    [Outras despesas], [80], [−5 de despesas antecipadas], [75],
    [Juros], [40], [sem ajuste], [40],
    [Imposto], [40], [−3 de imposto a pagar], [37],
  )
  Total: $"1.170" - "1.032" = 138$, o mesmo valor do método indireto.
]

O analista externo raramente sabe quanto dos passivos se refere a cada despesa, e a conversão vira uma aproximação. Se a depreciação está embutida no custo das vendas, é preciso retirá-la antes de estimar o pagamento a fornecedores.

=== 4.6 IFRS e US GAAP

Até a adoção do IFRS 18, a regra das IFRS (IAS 7) dava escolha, enquanto a americana é fixa. É esta a comparação que a prova tradicionalmente cobra:

#table(columns: (1.3fr, 1.7fr, 1.4fr),
  table.header([Item], [IFRS, regra tradicional (IAS 7)], [US GAAP]),
  [Juros recebidos], [Operacional ou investimento], [Operacional],
  [Juros pagos], [Operacional ou financiamento], [Operacional],
  [Dividendos recebidos], [Operacional ou investimento], [Operacional],
  [Dividendos pagos], [Operacional ou financiamento], [Financiamento],
  [Imposto pago], [Operacional; parte pode ir a investimento ou financiamento, se identificável com eles], [Operacional],
  [Saldo negativo em conta (#emph[bank overdraft])], [Pode integrar os equivalentes de caixa, se for parte da gestão de caixa], [Financiamento],
  [Método do fluxo operacional], [Os dois; direto encorajado], [Os dois; direto encorajado, e quem o usa apresenta também a conciliação com o lucro],
)

As duas normas pedem informação sobre juros e impostos pagos, no corpo ou em nota, qualquer que seja o método.

#proposicao("a mudança do IFRS 18")[
  Para exercícios iniciados a partir de 1º de janeiro de 2027, com reapresentação do comparativo, o IFRS 18 altera o IAS 7. O método indireto passa a partir do *lucro operacional*, e não do lucro líquido. A escolha acaba para a maioria das empresas: juros e dividendos *pagos* vão para financiamento; juros e dividendos *recebidos*, para investimento. Empresas cuja atividade principal é financiar clientes ou investir em ativos, como bancos e seguradoras, seguem regras próprias, ligadas à classificação dos juros e dividendos no resultado; os dividendos pagos são financiamento também nelas.
]

Para a Aurora, que paga 40 de juros:

#table(columns: (1.5fr, 1fr, 1fr),
  table.header([\$ milhões], [US GAAP], [IFRS, juros no financiamento]),
  [Fluxo operacional], [138], [178],
  [Fluxo de investimento], [(110)], [(110)],
  [Fluxo de financiamento], [10], [(30)],
  [Variação do caixa], [38], [38],
)

O caixa operacional 29% maior não representa qualquer vantagem econômica. Antes de comparar índices, é preciso levar as duas empresas à mesma classificação. E a mudança do IFRS 18 pode elevar o fluxo operacional de quem antes punha os juros pagos nas operações, sem que nada tenha melhorado.

#prova[
  Se a questão disser "US GAAP", só dividendos pagos são financiamento; os outros três itens são operacionais. Se disser "IFRS" e pedir o que é *permitido*, aplique a escolha tradicional, salvo menção ao IFRS 18 ou a exercícios de 2027 em diante. O total do caixa nunca muda com a classificação.
]

#mercado[
  Não cai na prova. No Brasil, o CPC 03 segue o IAS 7. Na redação válida até os exercícios de 2026, encoraja fortemente classificar juros pagos, juros recebidos e dividendos recebidos como operacionais, e dividendos pagos como financiamento; quem escolhe outra alternativa deve informá-la em nota. O CPC 51, correspondente ao IFRS 18, foi tornado obrigatório pela CVM (Resolução 237) para as companhias abertas em exercícios iniciados a partir de 1º de janeiro de 2027. A revisão do CPC 03 que o acompanha (Resolução 238) retira essa recomendação e fixa a mesma classificação do novo IAS 7. Ao comparar relatórios de 2026 e 2027, use a coluna comparativa reapresentada.
]

#resumo[
  - O fluxo de caixa explica a variação de caixa e equivalentes em três atividades.
  - Aumento de ativo consome caixa; aumento de passivo fornece caixa.
  - Os métodos direto e indireto dão o mesmo fluxo operacional; os demais fluxos não dependem do método.
  - No indireto, some despesas sem caixa e perdas; subtraia ganhos.
  - Venda de ativo: valor contábil mais ganho, ou menos perda, tudo em investimento.
  - A conversão para o direto agrega, limpa e ajusta.
  - US GAAP: juros pagos, juros recebidos e dividendos recebidos são operacionais; dividendos pagos, financiamento.
  - IFRS tradicional permite escolha; o IFRS 18 a elimina para a maioria das empresas e muda o ponto de partida do indireto.
  - Transações sem caixa ficam nas notas.
]

#questoes((
  (q: [Receita de \$~640 mil. Contas a receber passaram de \$~70 mil para \$~95 mil, e a receita diferida, de \$~20 mil para \$~26 mil. O caixa recebido de clientes, em milhares, é mais próximo de:],
   a: [\$~609.], b: [\$~621.], c: [\$~671.], r: "B",
   e: [640 − 25 + 6 = 621. A alternativa A subtrai o aumento da receita diferida, que é dinheiro já recebido. A alternativa C soma o aumento de contas a receber.]),
  (q: [Custo das vendas de \$~410 mil. Os estoques caíram \$~35 mil e a conta de fornecedores aumentou \$~20 mil. O caixa pago a fornecedores, em milhares, é mais próximo de:],
   a: [\$~355.], b: [\$~395.], c: [\$~425.], r: "A",
   e: [Compras: 410 − 35 = 375. Pagamentos: 375 − 20 = 355. A alternativa B soma o aumento de fornecedores. A alternativa C soma a queda dos estoques.]),
  (q: [Lucro líquido de \$~90, depreciação de \$~35, perda na venda de equipamento de \$~8, aumento de contas a receber de \$~14, queda de estoques de \$~6 e queda de fornecedores de \$~9. O fluxo operacional é mais próximo de:],
   a: [\$~100.], b: [\$~116.], c: [\$~134.], r: "B",
   e: [90 + 35 + 8 − 14 + 6 − 9 = 116. A alternativa A subtrai a perda, em vez de somá-la. A alternativa C soma a queda de fornecedores.]),
  (q: [Imobilizado bruto: 500 no início e 560 no fim, com compras de 130. Depreciação acumulada: 200 no início e 220 no fim, com depreciação do ano de 60. A venda de equipamento gerou ganho de 12. O caixa recebido na venda é mais próximo de:],
   a: [\$~18.], b: [\$~30.], c: [\$~42.], r: "C",
   e: [Custo do bem vendido: 500 + 130 − 560 = 70. Depreciação do bem: 200 + 60 − 220 = 40. Valor contábil: 30. Caixa: 30 + 12 = 42. A alternativa A trata o ganho como perda. A alternativa B é só o valor contábil.]),
  (q: [Lucros acumulados foram de \$~300 mil para \$~350 mil, com lucro líquido de \$~110 mil. Dividendos a pagar subiram de \$~10 mil para \$~16 mil. Os dividendos pagos, em milhares, são mais próximos de:],
   a: [\$~54.], b: [\$~60.], c: [\$~66.], r: "A",
   e: [Declarados: 300 + 110 − 350 = 60. Pagos: 60 − 6 = 54. A alternativa B informa os declarados. A alternativa C soma o aumento do passivo.]),
  (q: [Em US GAAP, o fluxo operacional de uma empresa é \$~180 milhões, já descontados \$~24 milhões de juros pagos. Uma concorrente em IFRS classifica os juros pagos como financiamento. Para comparar as duas nessa base, o fluxo operacional da primeira, em milhões, deve ser ajustado para:],
   a: [\$~156.], b: [\$~180.], c: [\$~204.], r: "C",
   e: [Tirar os juros das operações eleva o fluxo: 180 + 24 = 204. A alternativa A desconta os juros duas vezes. A alternativa B não faz ajuste.]),
  (q: [Uma empresa adquire um terreno entregando ações recém-emitidas ao vendedor, sem pagamento em dinheiro. No fluxo de caixa, a operação aparece:],
   a: [como saída de investimento e entrada de financiamento.],
   b: [apenas como entrada de financiamento.],
   c: [fora do corpo da demonstração, com divulgação em nota.], r: "C",
   e: [Sem movimentação de caixa, a transação é apenas divulgada. A alternativa A simula dois fluxos que não ocorreram. A alternativa B registra uma captação em dinheiro inexistente.]),
  (q: [Uma indústria aplica o IFRS 18 e as alterações correspondentes do IAS 7. No método indireto, o ponto de partida e a classificação dos juros pagos são, respectivamente:],
   a: [lucro operacional e financiamento.],
   b: [lucro líquido e operacional.],
   c: [lucro operacional e operacional.], r: "A",
   e: [A alteração fixa o lucro operacional como início e leva os juros pagos ao financiamento, para empresas sem atividade principal financeira. A alternativa B descreve a prática comum em US GAAP. A alternativa C acerta só o ponto de partida.]),
  (q: [Pelo tratamento tradicional das normas, um saldo bancário negativo usado na gestão diária do caixa é:],
   a: [financiamento nas IFRS e equivalente de caixa nos US GAAP.],
   b: [possível componente do caixa nas IFRS e financiamento nos US GAAP.],
   c: [financiamento nas duas normas.], r: "B",
   e: [O IAS 7 aceita incluir o saldo negativo pagável à vista em caixa e equivalentes quando faz parte da gestão de caixa; os US GAAP o tratam como empréstimo. A alternativa A inverte as normas. A alternativa C ignora a diferença.]),
  (q: [A despesa de juros foi de \$~52 mil e inclui \$~5 mil de amortização de desconto de títulos emitidos. Juros a pagar caíram \$~4 mil. O caixa pago em juros, em milhares, é mais próximo de:],
   a: [\$~43.], b: [\$~51.], c: [\$~61.], r: "B",
   e: [52 − 5 + 4 = 51: o desconto amortizado não é caixa, e a queda do passivo é pagamento adicional. A alternativa A subtrai a queda do passivo. A alternativa C soma o desconto amortizado.]),
))
