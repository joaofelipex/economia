#import "../estilo.typ": *
#set table.cell(breakable: false)
== Módulo 7 --- Análise de ativos de longo prazo
#objetivos[
- Distinguir o tratamento contábil de intangíveis comprados, desenvolvidos pela própria empresa e recebidos em uma combinação de negócios.
- Medir como a escolha entre ativar e lançar como despesa altera lucro, fluxo de caixa e índices ao longo do tempo.
- Aplicar os testes de redução ao valor recuperável do IFRS e do US GAAP, inclusive a regra de reversão, e apurar a perda.
- Calcular o resultado na baixa de um ativo e reconstruir vendas a partir das notas explicativas.
- Usar as divulgações de imobilizado e intangíveis para estimar idade média, vida útil total e vida remanescente.
]

Ativos de longo prazo são gastos que beneficiam muitos exercícios. O contador precisa decidir três coisas: se o gasto vira ativo, em que ritmo esse ativo se transforma em despesa e quando reconhecer que ele vale menos do que está registrado. As três decisões envolvem estimativas da administração. O analista, por sua vez, quer saber quanto do lucro depende dessas estimativas e se a empresa está repondo a capacidade que consome.

=== 7.1 Imobilizado e intangíveis: a base comum

#definicao("ativo intangível")[
Ativo não monetário, identificável e sem substância física (#emph[intangible asset]). É *identificável* quando pode ser separado da entidade e vendido ou licenciado, ou quando nasce de um direito contratual ou legal. O ágio por expectativa de rentabilidade futura (#emph[goodwill]) não é identificável e por isso recebe regra própria.
]

O imobilizado (#emph[property, plant, and equipment], PP&E) entra no balanço pelo custo de aquisição somado aos gastos necessários para colocá-lo em condição de uso: frete, instalação, testes e, para ativos que levam tempo substancial para ficar prontos, juros da construção. Depois do reconhecimento inicial, há dois modelos de mensuração.

#table(columns: (1.1fr, 1.5fr, 1.7fr), table.header([Aspecto], [Modelo de custo (#emph[cost model])], [Modelo de reavaliação (#emph[revaluation model])]),
  [Quem permite], [IFRS e US GAAP], [Somente IFRS],
  [Valor no balanço], [Custo menos depreciação acumulada e perdas por recuperabilidade], [Valor justo na data da reavaliação, menos depreciação e perdas posteriores],
  [Aumento de valor], [Não reconhecido], [Outros resultados abrangentes (#emph[other comprehensive income], OCI), no excedente de reavaliação; vai ao resultado até o limite de uma perda anterior do mesmo ativo],
  [Redução de valor], [Perda no resultado], [Consome primeiro o excedente em OCI; o que sobrar vai ao resultado],
  [Intangíveis], [Uso geral], [Exige mercado ativo, condição rara para intangíveis],
)

Ativos com vida útil definida são depreciados (imobilizado) ou amortizados (intangíveis). Intangíveis com vida útil indefinida (#emph[indefinite-lived intangible assets]) e o goodwill não são amortizados pelas companhias que seguem o IFRS nem pelas companhias abertas que seguem o US GAAP; em troca, passam por teste de recuperabilidade ao menos uma vez por ano. "Indefinida" não quer dizer infinita: significa que não há um fim previsível para o período de geração de caixa, como em uma marca renovável a custo baixo.

=== 7.2 Três origens, três tratamentos

A mesma patente pode aparecer no balanço por 25 milhões ou por quase nada, conforme a origem. Esse é o ponto central do módulo.

==== Intangível comprado isoladamente
Registra-se o preço pago mais os custos diretamente ligados à aquisição, como registro e honorários jurídicos. A probabilidade de benefício já está embutida no preço. Quando vários ativos são comprados em conjunto fora de uma combinação de negócios, o custo total é repartido na proporção dos valores justos relativos.

==== Intangível desenvolvido internamente
Aqui os padrões divergem. No IFRS, o projeto é dividido em *pesquisa* (#emph[research]), sempre despesa, e *desenvolvimento* (#emph[development]), que deve ser ativado quando a empresa demonstra viabilidade técnica, intenção e capacidade de concluir e usar ou vender, existência de mercado ou utilidade, recursos suficientes e mensuração confiável do gasto. No US GAAP, a regra geral é lançar toda a pesquisa e todo o desenvolvimento (#emph[research and development], R&D) como despesa. As exceções mais conhecidas são softwares: custos de software destinado à venda são ativados depois de comprovada a viabilidade tecnológica, e parte dos custos de software de uso interno também é ativada.

Nos dois padrões, marcas, listas de clientes, títulos de publicações e goodwill criados internamente não são reconhecidos, porque o gasto não se separa do custo de desenvolver o negócio como um todo. Publicidade, treinamento e abertura de unidades são despesa.

==== Intangível adquirido em combinação de negócios
Pelo método de aquisição (#emph[acquisition method]), a compradora registra *pelo valor justo* todos os ativos identificáveis da adquirida, mesmo os que esta nunca havia reconhecido, como marcas, contratos e relacionamento com clientes. A pesquisa e desenvolvimento em andamento (#emph[in-process R&D]) também entra como ativo nos dois padrões, ainda que no US GAAP o mesmo gasto, feito internamente, fosse despesa. O que sobra do preço, depois dos ativos líquidos identificáveis, é goodwill.

#exemplo("a mesma marca por três caminhos")[
Valores em milhões de \$.

*Compra em conjunto.* A Aroeira paga 60 por um pacote de ativos cujos valores justos são patente 40, software 20 e marca 15, soma de 75. Cada um recebe 60/75 = 80% do seu valor justo: patente 32, software 16 e marca 12.

*Desenvolvimento interno.* A Aroeira gasta 15 em campanhas para firmar uma marca própria. Nos dois padrões, os 15 são despesa do período e o balanço nada mostra.

*Combinação de negócios.* A Aroeira compra a Jatobá por 500. Valores justos: ativos tangíveis 260, marcas 90, relacionamento com clientes 60, pesquisa em andamento 30 e passivos assumidos 80. Os ativos líquidos identificáveis somam 260 + 90 + 60 + 30 − 80 = 360. O goodwill é 500 − 360 = 140. Nenhuma das marcas aparecia no balanço da Jatobá.
]

#table(columns: (1.2fr, 1.4fr, 1.4fr), table.header([Origem], [IFRS], [US GAAP]),
  [Compra isolada], [Ativa pelo custo], [Ativa pelo custo],
  [Pesquisa interna], [Despesa], [Despesa],
  [Desenvolvimento interno], [Ativa a partir do cumprimento dos critérios], [Despesa, com exceções para software],
  [Marca ou goodwill gerado internamente], [Despesa], [Despesa],
  [Pesquisa em andamento adquirida em combinação de negócios], [Ativa pelo valor justo], [Ativa pelo valor justo; vida indefinida até concluir ou abandonar],
  [Goodwill adquirido], [Ativo, sem amortização, teste anual], [Ativo, sem amortização nas companhias abertas, teste anual],
)

#atencao[Uma empresa que cresce por aquisições mostra intangíveis e goodwill altos. Outra, idêntica, que cresceu com marcas próprias, mostra quase nada. O retorno sobre ativos da segunda parece maior por razão contábil. Compare as duas também sem intangíveis adquiridos e sem a amortização correspondente.]

=== 7.3 Ativar ou lançar como despesa: efeito nos índices

Ativar (#emph[capitalize]) não muda o caixa total, mas muda o momento da despesa e a seção da demonstração dos fluxos de caixa. O gasto ativado aparece nas atividades de investimento; o gasto lançado como despesa reduz o fluxo operacional.

#exemplo("dois laboratórios com a mesma economia")[
Norte e Sul têm receita de 200, custos em dinheiro de 140 e gastam 24 por ano em pesquisa e desenvolvimento, dos quais 15 atendem aos critérios de ativação. Norte lança tudo como despesa. Sul ativa 15 por ano e amortiza cada safra em cinco anos, a partir do ano seguinte. Ignore tributos.

#table(columns: (1.6fr, 1fr, 1fr, 1fr), table.header([Medida], [Norte, todo ano], [Sul, ano 1], [Sul, ano 2]),
  [Lucro operacional], [200 − 140 − 24 = 36], [200 − 140 − 9 = 51], [51 − 3 = 48],
  [Margem operacional], [18,0%], [25,5%], [24,0%],
  [Caixa operacional], [36], [51], [51],
  [Caixa de investimento], [0], [−15], [−15],
  [Soma dos dois fluxos], [36], [36], [36],
)

A partir do ano 6, Sul amortiza cinco safras: 5 × 3 = 15, exatamente o que ativa. O lucro volta a 36, igual ao de Norte, mas o balanço de Sul carrega 15 × (1 + 0,8 + 0,6 + 0,4 + 0,2) = 45 de intangível. Se os demais ativos somam 300, o retorno operacional é 36/300 = 12,0% em Norte e 36/345 = 10,4% em Sul.
]

A leitura é geral: quem ativa mostra lucro maior enquanto os gastos crescem, fluxo operacional sempre maior e, na maturidade, retorno sobre ativos menor. O fluxo de caixa livre não se altera pela classificação, e por isso serve de âncora na comparação.

#prova[Diante de "capitaliza em vez de lançar como despesa", siga esta ordem: no primeiro ano, lucro maior, ativo e patrimônio maiores, dívida sobre patrimônio menor, CFO maior e CFI menor. Nos anos seguintes, sem novos gastos, lucro menor por causa da amortização. A soma dos lucros ao longo da vida do ativo é a mesma.]

=== 7.4 Redução ao valor recuperável

Um ativo não deve ficar registrado por mais do que pode devolver, seja pelo uso, seja pela venda. A redução ao valor recuperável (#emph[impairment]) corrige o excesso. Ela difere da depreciação, que é uma alocação planejada do custo: a perda por recuperabilidade é um ajuste não planejado.

#definicao("valor recuperável no IFRS")[
O valor recuperável (#emph[recoverable amount]) é o *maior* entre o valor justo líquido das despesas de venda (#emph[fair value less costs of disposal]) e o valor em uso (#emph[value in use]), que é o valor presente dos fluxos de caixa esperados do ativo. Usa-se o maior porque um gestor racional escolheria a melhor das duas saídas.
]

$ "Perda (IFRS)" = "valor contábil" - max("valor justo líquido de venda"; " valor em uso") $

No US GAAP, para ativos de vida definida mantidos para uso, há duas etapas. A primeira é o teste de recuperabilidade (#emph[recoverability test]): compara-se o valor contábil com os fluxos de caixa futuros *sem desconto*. Só se o valor contábil for maior passa-se à segunda etapa, em que a perda é a diferença entre valor contábil e *valor justo* (sem deduzir despesas de venda e sem usar os fluxos não descontados).

#fig("04_analise_demonstracoes/figuras/p2_recuperabilidade", [Os dois caminhos para um ativo de vida definida mantido para uso. O US GAAP tem uma porta de entrada, o teste com fluxos sem desconto, que retarda o reconhecimento da perda.])

#exemplo("a mesma máquina nos dois padrões")[
Uma máquina custou 1.000 e tem depreciação acumulada de 400; o valor contábil é 600. O valor justo é 470 e a venda custaria 20. Restam cinco anos de uso e a taxa de desconto é 8%, com fator de anuidade 3,9927.

*Cenário 1: fluxos de 125 por ano.*
- Soma sem desconto: 5 × 125 = 625. Valor em uso: 125 × 3,9927 = 499,1. Valor justo líquido: 470 − 20 = 450.
- IFRS: o valor recuperável é 499,1 e a perda é 600 − 499,1 = 100,9.
- US GAAP: 625 supera 600, o ativo passa no teste e não há perda.

*Cenário 2: fluxos de 115 por ano.*
- Soma sem desconto: 575. Valor em uso: 115 × 3,9927 = 459,2.
- IFRS: o valor recuperável é o maior entre 450 e 459,2. A perda é 600 − 459,2 = 140,8.
- US GAAP: 575 é menor que 600, há perda. Ela é medida contra o valor justo: 600 − 470 = 130.
]

==== Reversão
No IFRS, se o valor recuperável sobe por mudança nas estimativas, a perda é revertida no resultado (#emph[reversal]), até o valor contábil que o ativo teria sem a perda. No US GAAP, a perda em ativos mantidos para uso é definitiva. Nos dois padrões, a perda no *goodwill* nunca é revertida.

#exemplo("limite da reversão")[
Retome o cenário 2 no IFRS. O valor contábil após a perda é 459,2, com cinco anos de vida restante e depreciação linear sem valor residual. Dois anos depois, o valor contábil é 459,2 × 3/5 = 275,5. Sem a perda, seria 600 × 3/5 = 360. O novo valor recuperável é 390. A reversão para em 360, e o ganho é 360 − 275,5 = 84,5. No US GAAP, o ativo continuaria em 470 × 3/5 = 282, sem reversão.
]

==== Quando e em que nível testar
No imobilizado e nos intangíveis de vida definida, o teste depende de indícios: queda de preço de mercado, obsolescência, mudança legal, uso muito abaixo da capacidade, prejuízos recorrentes. O IFRS exige que os indícios sejam avaliados a cada fechamento; o US GAAP exige o teste quando eventos sugerem que o valor pode não ser recuperado. Intangíveis de vida indefinida e goodwill são testados ao menos uma vez por ano. Para os intangíveis de vida indefinida, o US GAAP dispensa a etapa dos fluxos sem desconto, que não teriam fim: compara-se o valor contábil diretamente com o valor justo.

Se o ativo não gera caixa sozinho, o IFRS usa a unidade geradora de caixa (#emph[cash-generating unit], CGU), e o US GAAP usa o grupo de ativos ou, para o goodwill, a unidade de reporte (#emph[reporting unit]). No IFRS, a perda da unidade reduz primeiro o goodwill e depois os demais ativos, em proporção aos seus valores contábeis. No US GAAP, a perda no goodwill é o excesso do valor contábil da unidade sobre o seu valor justo, limitada ao goodwill registrado nela.

==== Ativos mantidos para venda
O ativo reclassificado como mantido para venda (#emph[held for sale]) deixa de ser depreciado e passa a ser medido pelo *menor* entre o valor contábil e o valor justo menos as despesas de venda. Nessa categoria, os dois padrões permitem reconhecer recuperação posterior até o limite das perdas já registradas.

#prova[Três trocas costumam aparecer nas alternativas: usar o menor em vez do maior no valor recuperável do IFRS; medir a perda do US GAAP pelos fluxos sem desconto; e permitir reversão no US GAAP para ativo mantido para uso. Leia também se o enunciado trata de ativo mantido para uso ou para venda.]

=== 7.5 A perda e os índices, antes e depois

A perda reduz o lucro e o ativo no ano em que ocorre, sem saída de caixa. Nos anos seguintes, a base depreciável menor reduz a despesa e melhora artificialmente os índices de rentabilidade e de giro.

#exemplo("o ano da perda e o ano seguinte")[
Uma empresa tem ativos de 2.000, financiados por outros passivos e dívida de 700, passivo fiscal diferido de 100 e patrimônio de 1.200, já com o lucro do ano. A receita é 1.200 e o lucro líquido seria 150. Ela reconhece uma perda de 300, ainda não dedutível, com alíquota de 25%. O efeito fiscal diferido é 75 e a perda líquida é 225.

O lucro do ano passa de 150 para −75. O ativo cai para 1.700, o passivo fiscal diferido para 25 e o patrimônio para 975: 700 + 25 + 975 = 1.700, e o balanço fecha. O índice 700/patrimônio sobe de 58,3% para 71,8%.

No ano seguinte, a depreciação é 30 menor (300 em dez anos), e o lucro, com a mesma operação, vai a 150 + 30 × (1 − 0,25) = 172,5. Sobre os saldos de abertura, o ROE sobe de 150/1.200 = 12,5% para 172,5/975 = 17,7%, e o giro do ativo de 0,60 para 1.200/1.700 = 0,71. Nada melhorou no negócio.
]

Para projetar, a perda costuma ser tratada como não recorrente, mas ela tem conteúdo informativo: sinaliza que a depreciação passada foi insuficiente, isto é, que lucros anteriores estavam inflados, ou que uma aquisição foi cara. Perdas repetidas são parte do custo do negócio.

#mercado[O CPC 01 segue o IAS 36, com valor recuperável e reversão nos mesmos termos, e o CPC 04 segue o IAS 38 para intangíveis. A reavaliação de imobilizado, porém, está vedada no Brasil desde 2008 pela Lei 11.638/2007, embora o IFRS a permita. Essa particularidade brasileira não é cobrada na prova.]

=== 7.6 Baixa de ativos

A baixa (#emph[derecognition]) ocorre na venda, na troca, no abandono ou na distribuição aos acionistas.

$ "Ganho ou perda" = "valor recebido na venda" - "valor contábil na data da baixa" $

- *Venda*: ganho ou perda no resultado, em geral fora da receita. No método indireto, o ganho é retirado do fluxo operacional e o valor *inteiro* recebido entra no fluxo de investimento.
- *Abandono ou sucateamento* (#emph[retirement or abandonment]): sem recebimento, a perda é o valor contábil restante.
- *Troca* (#emph[exchange]): em transação com substância comercial, o ativo recebido entra pelo valor justo, e o resultado é a diferença em relação ao valor contábil do ativo cedido.
- *Cisão com entrega aos acionistas* (#emph[spin-off]): os ativos e passivos saem do balanço e a distribuição reduz o patrimônio, sem entrada de caixa. No US GAAP, a saída é pelo valor contábil, sem ganho nem perda. No IFRS, a regra geral mede a distribuição pelo valor justo e leva a diferença ao resultado.

#exemplo("reconstruindo uma venda a partir das notas")[
A nota de imobilizado traz, em milhões: custo inicial 2.400, aquisições 300, custo final 2.550; depreciação acumulada inicial 1.050, despesa de depreciação 190, depreciação acumulada final 1.130. A demonstração do resultado mostra ganho de 12 na venda de ativos.

+ Custo dos ativos baixados: 2.400 + 300 − 2.550 = 150.
+ Depreciação acumulada baixada: 1.050 + 190 − 1.130 = 110.
+ Valor contábil baixado: 150 − 110 = 40.
+ Valor recebido: 40 + 12 = 52, que aparece no fluxo de investimento. No fluxo operacional pelo método indireto, subtraem-se os 12.
]

=== 7.7 O que as notas revelam

Nos dois padrões, as notas trazem métodos de depreciação, vidas úteis ou faixas, custo bruto e depreciação acumulada. O IFRS exige ainda, por classe de ativo, a conciliação entre saldos inicial e final, com adições, baixas, depreciação, perdas e reversões. O US GAAP exige a estimativa da amortização de intangíveis para os cinco anos seguintes, informação útil na projeção. Perdas por recuperabilidade são acompanhadas dos eventos que as causaram, do valor e da forma de medir o valor justo; no goodwill, as premissas de crescimento e desconto permitem ao analista julgar se há risco de nova perda.

Com três números extraídos dessas notas, estima-se a posição da empresa no ciclo de investimento, sob a hipótese de depreciação linear e valor residual desprezível:

$ "Vida útil total" = "imobilizado bruto" / "despesa de depreciação" $
$ "Idade média" = "depreciação acumulada" / "despesa de depreciação" $
$ "Vida remanescente" = "imobilizado líquido" / "despesa de depreciação" $

A soma das duas últimas é igual à primeira. Terrenos devem ser excluídos, pois não se depreciam. Complementam a análise o giro do imobilizado (#emph[fixed asset turnover]), receita sobre imobilizado líquido médio, e a razão entre investimento e depreciação (#emph[capex to depreciation]).

#exemplo("duas frotas, dois ciclos de reposição")[
Valores em milhões, já sem terrenos.

#table(columns: (1.8fr, 1fr, 1fr), table.header([Item], [Angico], [Cedro]),
  [Imobilizado bruto], [2.280], [1.800],
  [Depreciação acumulada], [1.130], [1.260],
  [Imobilizado líquido], [1.150], [540],
  [Despesa de depreciação], [190], [120],
  [Investimento no ano], [300], [90],
  [*Vida útil total*], [2.280/190 = 12,0], [1.800/120 = 15,0],
  [*Idade média*], [1.130/190 = 5,9], [1.260/120 = 10,5],
  [*Vida remanescente*], [1.150/190 = 6,1], [540/120 = 4,5],
  [*Investimento sobre depreciação*], [1,58], [0,75],
)

Cedro usa vida útil mais longa, tem 70% dos ativos já depreciados e investe menos do que deprecia. O seu giro do imobilizado parece alto porque o denominador encolheu. O analista deve prever um salto de investimento ou perda de competitividade, e perguntar se a vida de 15 anos é realista.
]

#atencao[A comparação falha se os métodos diferem. Depreciação acelerada infla a depreciação acumulada e distorce a idade média; inflação antiga deixa o custo histórico defasado; ativos arrendados podem estar em linha separada. Trate os números como indício e confira com a descrição das operações.]

#resumo[
- Compra isolada é ativada pelo custo; marca e goodwill internos são despesa; combinação de negócios traz ao balanço, pelo valor justo, intangíveis antes invisíveis.
- IFRS ativa desenvolvimento que cumpre critérios; US GAAP lança pesquisa e desenvolvimento como despesa, salvo software.
- Ativar aumenta lucro inicial e CFO, reduz CFI e deixa o fluxo livre igual.
- IFRS: perda é o contábil menos o maior entre valor justo líquido de venda e valor em uso. US GAAP: primeiro o teste com fluxos sem desconto, depois contábil menos valor justo.
- Reversão: permitida no IFRS até o contábil sem perda, vedada no US GAAP para ativos mantidos para uso e vedada para goodwill em ambos.
- A perda não consome caixa, derruba o lucro do ano e melhora ROE, ROA e giro depois.
- Na baixa, o resultado é o valor recebido menos o contábil; o recebimento inteiro fica em investimento.
- Idade média e vida remanescente saem das notas, com depreciação linear e sem terrenos.
]

#questoes((
  (q: [Uma empresa que segue o US GAAP gastou \$8 milhões no desenvolvimento de um novo medicamento que já demonstrou viabilidade técnica e comercial. Uma concorrente, sob IFRS, gastou o mesmo em condições idênticas. No ano do gasto, em comparação com a empresa do US GAAP, a concorrente mais provavelmente reporta:],
   a: [fluxo de caixa operacional maior.], b: [ativo total menor.], c: [lucro líquido menor.], r: "A",
   e: [No IFRS, o desenvolvimento que cumpre os critérios é ativado, e a saída de caixa vai para investimento; por isso o fluxo operacional é maior. B e C estão invertidas: a ativação aumenta o ativo e, no ano do gasto, o lucro.]),
  (q: [A Bracatinga compra a Peroba por \$900 milhões. Os valores justos são: ativos tangíveis 620, marcas geradas internamente pela Peroba 150, pesquisa e desenvolvimento em andamento 50 e passivos 210. O goodwill, em milhões de dólares, é mais próximo de:],
   a: [80.], b: [290.], c: [490.], r: "B",
   e: [Ativos líquidos identificáveis: 620 + 150 + 50 − 210 = 610; goodwill de 900 − 610 = 290. A alternativa A (80) esquece os passivos: 900 − 820. A alternativa C (490) ignora as marcas e a pesquisa em andamento: 900 − (620 − 210), como se só o que já estava no balanço da adquirida pudesse ser reconhecido.]),
  (q: [Um equipamento mantido para uso tem valor contábil de \$840, valor justo de \$760, despesas de venda de \$30, valor em uso de \$745 e fluxos de caixa futuros sem desconto de \$820. A perda por recuperabilidade no IFRS é mais próxima de:],
   a: [\$20.], b: [\$80.], c: [\$95.], r: "C",
   e: [O valor justo líquido é 760 − 30 = 730 e o valor em uso é 745; o recuperável é o maior, 745. Perda: 840 − 745 = 95. A alternativa A subtrai os fluxos sem desconto (840 − 820), que só servem ao teste do US GAAP. A alternativa B (840 − 760) é a perda pelo US GAAP, medida contra o valor justo.]),
  (q: [Considere o mesmo equipamento da questão anterior, agora no US GAAP, mas com fluxos de caixa futuros sem desconto de \$850. A perda a reconhecer é:],
   a: [\$0.], b: [\$80.], c: [\$110.], r: "A",
   e: [Os fluxos sem desconto (850) superam o valor contábil (840), então o ativo passa no teste de recuperabilidade e não há perda, mesmo com valor justo menor. A alternativa B mede a perda sem fazer o teste. A alternativa C, além disso, deduz as despesas de venda (840 − 730).]),
  (q: [Uma companhia sob IFRS reconheceu perda por recuperabilidade em uma máquina. Dois anos depois, o valor contábil é \$300, o valor recuperável é \$420 e o valor contábil que existiria sem a perda é \$380. O ganho por reversão a reconhecer é:],
   a: [\$0.], b: [\$80.], c: [\$120.], r: "B",
   e: [A reversão eleva o ativo até o menor entre o recuperável (420) e o contábil sem a perda (380): 380 − 300 = 80. A alternativa A descreve o US GAAP para ativos mantidos para uso. A alternativa C ignora o teto e eleva o ativo até 420.]),
  (q: [No ano seguinte a uma grande perda por recuperabilidade em ativos depreciáveis, mantidas iguais as operações, é mais provável que a empresa apresente:],
   a: [menor giro do ativo total.], b: [menor fluxo de caixa operacional antes de tributos.], c: [maior retorno sobre o ativo.], r: "C",
   e: [A depreciação menor eleva o lucro e o ativo menor reduz o denominador, o que aumenta o ROA. O giro sobe em vez de cair, pois a receita é a mesma sobre ativo menor. O fluxo operacional antes de tributos não muda, já que perda e depreciação não envolvem caixa.]),
  (q: [Uma empresa tem imobilizado bruto de \$960 milhões, do qual \$60 milhões são terrenos, depreciação acumulada de \$540 milhões e despesa anual de depreciação de \$60 milhões, pelo método linear. A vida útil remanescente média, em anos, é mais próxima de:],
   a: [6,0.], b: [7,0.], c: [9,0.], r: "A",
   e: [Líquido depreciável: 960 − 60 − 540 = 360; 360/60 = 6,0 anos. A alternativa B não exclui os terrenos: (960 − 540)/60 = 7,0. A alternativa C é a idade média: 540/60 = 9,0.]),
  (q: [Uma empresa vende por \$45 um equipamento que custou \$200 e tem depreciação acumulada de \$170. Na demonstração dos fluxos de caixa pelo método indireto, o tratamento correto é:],
   a: [subtrair \$15 do lucro no fluxo operacional e registrar entrada de \$45 em investimento.], b: [somar \$15 ao lucro no fluxo operacional e registrar entrada de \$30 em investimento.], c: [manter o ganho de \$15 no fluxo operacional e registrar entrada de \$30 em investimento.], r: "A",
   e: [Valor contábil: 200 − 170 = 30; ganho de 15. O ganho já está no lucro e deve ser subtraído, e os 45 recebidos ficam em investimento. Na B, o sinal do ajuste está trocado e a entrada é o valor contábil. Na C, a divisão soma 45, mas deixa parte do recebimento de uma venda de ativo no fluxo operacional.]),
  (q: [Um analista compara duas varejistas. A Alfa cresceu por aquisições e a Beta por marcas próprias. As operações são idênticas. O ajuste mais adequado para comparar o retorno sobre o ativo é:],
   a: [somar à Beta o goodwill da Alfa, sem alterar o lucro.], b: [excluir da Alfa os intangíveis adquiridos e a respectiva amortização.], c: [manter os números, pois os dois balanços já seguem as mesmas normas.], r: "B",
   e: [Retirar os intangíveis adquiridos do ativo e a amortização do lucro põe as duas em base comparável. A alternativa A acrescenta à Beta um valor que não corresponde ao que ela gastou. A alternativa C confunde norma igual com resultado comparável: a norma trata de modo diferente a marca comprada e a desenvolvida.]),
))
