#import "../estilo.typ": *
== Módulo 8 --- Projeção das demonstrações financeiras na avaliação de ações

#objetivos[
- Justificar por que a avaliação de uma ação começa por uma projeção integrada das demonstrações financeiras.
- Descrever a construção do modelo, das premissas de receita ao balanço que fecha.
- Transformar as projeções em fluxo de caixa livre, valor da empresa e valor por ação.
- Interpretar o resultado com sensibilidade, cenários, múltiplos implícitos e premissas embutidas no preço.
- Julgar se a estrutura do modelo combina com o tipo de empresa: madura, em crescimento, cíclica, financeira ou deficitária.
]

=== 8.1 Por que projetar as demonstrações

O valor de uma ação depende de caixa futuro, mas ninguém observa caixa futuro. O que se observa são receitas, custos, estoques, máquinas e dívidas do passado. O modelo de projeção é a ponte entre os dois: ele converte uma opinião sobre o negócio ("as vendas devem crescer 10% porque a empresa ganhou uma linha de produtos") em números de lucro, capital empregado e caixa.

#definicao("modelo de projeção das demonstrações (financial statement forecast model)")[
Conjunto de equações que liga premissas operacionais e financeiras às três demonstrações futuras (resultado, balanço e fluxo de caixa), de modo que toda variação em uma delas tenha contrapartida nas outras.
]

Projetar as três demonstrações em conjunto, e não apenas o lucro, traz três ganhos:

- *Coerência.* Vender mais exige estoques, crédito a clientes e, em algum momento, mais capacidade. Uma projeção só de lucro permite crescer sem investir, o que superestima o valor.
- *Diagnóstico de financiamento.* O caixa projetado mostra se a empresa se sustenta ou se precisará de dívida ou de novas ações.
- *Alimentação de qualquer método.* O mesmo modelo fornece dividendos, FCFE, FCFF, lucro residual, e também os denominadores dos múltiplos projetados (EPS, EBITDA, BVPS).

Além de avaliar ações, o modelo serve para testar cláusulas de dívida, comparar projeções da administração com a realidade, medir o efeito de uma aquisição e descobrir que premissas o preço atual embute.

=== 8.2 Arquitetura do modelo

A construção segue uma ordem quase fixa.

+ *Passado.* Organizar de três a dez anos de demonstrações, limpar itens não recorrentes e calcular razões: crescimento, margens, prazos médios, imobilizado sobre vendas, alíquota efetiva.
+ *Receita.* É a premissa mais importante, porque quase todas as outras linhas dependem dela.
+ *Custos e despesas.* Separar o que varia com a receita do que é fixo.
+ *Investimento.* Projetar capital de giro e imobilizado compatíveis com a receita.
+ *Financiamento.* Definir dívida, dividendos, recompras e emissões; o caixa ou uma linha de crédito rotativo absorve o saldo.
+ *Fechamento.* Verificar se o ativo iguala passivo mais patrimônio em todos os anos.
+ *Avaliação e testes.* Calcular o valor, conferir a coerência e variar as premissas.

#fig("05_acoes/figuras/arquitetura_modelo", [Do entendimento do negócio ao valor por ação. A seta tracejada mostra uma realimentação: a dívida do balanço determina os juros do resultado.])

==== Três formas de projetar a receita

#table(columns: (auto, 1.3fr, 1.3fr),
  table.header([Abordagem], [Como funciona], [Quando é mais adequada]),
  [De cima para baixo (#emph[top-down])], [PIB ou tamanho do mercado, depois participação da empresa], [Mercado bem medido, produto homogêneo, empresa ligada ao ciclo],
  [De baixo para cima (#emph[bottom-up])], [Volume vezes preço, lojas vezes venda por loja, contratos, segmentos], [Varejo, mineração, assinaturas, empresas com dados operacionais],
  [Híbrida (#emph[hybrid])], [Uma abordagem constrói, a outra confere], [Quase sempre; é a mais comum na prática],
)

#exemplo("duas rotas para a mesma receita")[
A Vale Claro Utensílios (fictícia) faturou \$ 1.000 milhões em um mercado de \$ 8.000 milhões, ou seja, tem 12,5% de participação.

*De cima para baixo:* o mercado cresce 5%, para \$ 8.400 milhões, e a participação sobe para 13%. Receita: $"0,13" times "8.400" = "1.092"$.

*De baixo para cima:* foram 50 milhões de unidades a \$ 20,00. O volume sobe 6% e o preço, 3,8%. Receita: $"1.000" times "1,06" times "1,038" = "1.100"$.

*Conciliação:* a segunda rota implica participação de $"1.100" / "8.400" = "13,1%"$. As duas são compatíveis. Se a rota de baixo para cima implicasse 20% do mercado, seria preciso explicar de quem viria essa fatia.
]

==== O que move cada linha

#table(columns: (1fr, 1.7fr),
  table.header([Linha projetada], [Direcionador usual]),
  [Custo dos produtos vendidos], [Percentual da receita (margem bruta) ou custo por unidade vezes volume],
  [Vendas, gerais e administrativas], [Parte variável como percentual da receita; parte fixa corrigida pela inflação],
  [Depreciação], [Percentual do imobilizado ou da receita, conforme a política da empresa],
  [Contas a receber, estoques, fornecedores], [Prazos médios em dias ou percentual da receita e do custo],
  [Investimentos (#emph[capex])], [Reposição (próxima da depreciação) mais expansão],
  [Juros], [Taxa vezes a dívida inicial, ou média do período],
  [Imposto], [Alíquota efetiva convergindo para a estatutária, salvo benefício permanente],
  [Caixa ou crédito rotativo], [Conta de fechamento (#emph[plug])],
)

#atencao[Calcular juros sobre a dívida *média* cria circularidade: os juros afetam o lucro, que afeta o caixa, que afeta a dívida, que afeta os juros. Usar a dívida do início do período evita o problema com perda pequena de precisão. O exemplo deste módulo adota essa solução.]

==== Quanto tempo projetar

O período explícito deve durar até a empresa chegar a uma situação que possa ser extrapolada: crescimento próximo ao da economia, margens e retornos sustentáveis, investimento compatível com o crescimento. Para uma empresa madura, três a cinco anos bastam. Para uma empresa em forte expansão, dez anos podem ser poucos. Encurtar demais o horizonte transfere para o valor terminal o crescimento que deveria ter sido modelado.

=== 8.3 Caso completo: premissas

O restante do módulo acompanha a Vale Claro, com valores em \$ milhões e 100 milhões de ações. A empresa está no fim do ano 0.

#table(columns: (1.6fr, auto, auto, auto, auto, auto, auto),
  align: (left + horizon, right + horizon, right + horizon, right + horizon, right + horizon, right + horizon, right + horizon),
  table.header([Premissa], [Ano −2], [Ano −1], [Ano 0], [Ano 1], [Ano 2], [Ano 3]),
  [Crescimento da receita], [7%], [9%], [11%], [10%], [8%], [5%],
  [Custo / receita], [61%], [60%], [60%], [60%], [60%], [60%],
  [Despesas / receita], [21%], [20%], [20%], [20%], [20%], [20%],
  [Depreciação / receita], [4%], [4%], [4%], [4%], [4%], [4%],
)

As demais premissas valem para todos os anos projetados: contas a receber de 12% da receita, estoques de 10%, fornecedores de 7% (capital de giro líquido de 15%); imobilizado líquido de 40% da receita; dívida constante de \$ 200 milhões com juros de 6% sobre o saldo inicial; imposto de 25%; dividendos de 50% do lucro; caixa sem remuneração, como conta de fechamento. O custo médio ponderado de capital é 10% e o crescimento perpétuo após o ano 3 é 4%.

Observe que as premissas contam uma história: a nova linha de produtos sustenta o crescimento por dois anos, a taxa cai em direção à da economia e as margens ficam estáveis, porque o analista não vê motivo para ganhos permanentes de eficiência.

=== 8.4 Caso completo: as três demonstrações

==== Demonstração do resultado

#table(columns: (1.7fr, auto, auto, auto),
  align: (left + horizon, right + horizon, right + horizon, right + horizon),
  table.header([\$ milhões], [Ano 1], [Ano 2], [Ano 3]),
  [Receita], [1.100,0], [1.188,0], [1.247,4],
  [Custo dos produtos vendidos], [(660,0)], [(712,8)], [(748,4)],
  [Vendas, gerais e administrativas], [(220,0)], [(237,6)], [(249,5)],
  [*EBITDA*], [*220,0*], [*237,6*], [*249,5*],
  [Depreciação], [(44,0)], [(47,5)], [(49,9)],
  [*EBIT*], [*176,0*], [*190,1*], [*199,6*],
  [Juros (6% de 200)], [(12,0)], [(12,0)], [(12,0)],
  [Lucro antes do imposto], [164,0], [178,1], [187,6],
  [Imposto (25%)], [(41,0)], [(44,5)], [(46,9)],
  [*Lucro líquido*], [*123,0*], [*133,6*], [*140,7*],
  [Lucro por ação (\$)], [1,23], [1,34], [1,41],
)

==== Fluxo de caixa

O imobilizado precisa chegar a 40% da receita e ainda repor a depreciação. No ano 1, $440 - 400 + 44 = 84$. O capital de giro passa de 150 para 165 e consome 15.

#table(columns: (1.7fr, auto, auto, auto),
  align: (left + horizon, right + horizon, right + horizon, right + horizon),
  table.header([\$ milhões], [Ano 1], [Ano 2], [Ano 3]),
  [Lucro líquido], [123,0], [133,6], [140,7],
  [Depreciação], [44,0], [47,5], [49,9],
  [Aumento do capital de giro], [(15,0)], [(13,2)], [(8,9)],
  [*Caixa das operações*], [*152,0*], [*167,9*], [*181,7*],
  [Investimentos], [(84,0)], [(82,7)], [(73,7)],
  [Dividendos], [(61,5)], [(66,8)], [(70,3)],
  [Variação da dívida], [0,0], [0,0], [0,0],
  [*Variação do caixa*], [*6,5*], [*18,4*], [*37,7*],
)

==== Balanço patrimonial

#table(columns: (1.7fr, auto, auto, auto, auto),
  align: (left + horizon, right + horizon, right + horizon, right + horizon, right + horizon),
  table.header([\$ milhões], [Ano 0], [Ano 1], [Ano 2], [Ano 3]),
  [Caixa], [50,0], [56,5], [74,9], [112,6],
  [Contas a receber], [120,0], [132,0], [142,6], [149,7],
  [Estoques], [100,0], [110,0], [118,8], [124,7],
  [Imobilizado líquido], [400,0], [440,0], [475,2], [499,0],
  [*Ativo total*], [*670,0*], [*738,5*], [*811,4*], [*885,9*],
  [Fornecedores], [70,0], [77,0], [83,2], [87,3],
  [Dívida], [200,0], [200,0], [200,0], [200,0],
  [Patrimônio líquido], [400,0], [461,5], [528,3], [598,6],
  [*Passivo e patrimônio*], [*670,0*], [*738,5*], [*811,4*], [*885,9*],
)

O caixa de cada balanço veio do fluxo de caixa, não de uma conta feita para igualar os lados. O patrimônio cresceu pelo lucro menos os dividendos: $400 + 123 - "61,5" = "461,5"$. Quando os dois lados coincidem sem ajuste forçado, as três demonstrações estão ligadas corretamente. O fechamento, porém, prova apenas a aritmética: um modelo com premissas absurdas também fecha.

=== 8.5 Caso completo: do fluxo ao valor por ação

O fluxo de caixa livre para a empresa parte do lucro operacional depois de impostos (NOPAT), como se não houvesse dívida, porque o benefício fiscal dos juros já está no custo de capital:

$ "FCFF" = "EBIT" times (1 - t) + "depreciação" - "investimentos" - "aumento do capital de giro" $

#table(columns: (1.7fr, auto, auto, auto),
  align: (left + horizon, right + horizon, right + horizon, right + horizon),
  table.header([\$ milhões], [Ano 1], [Ano 2], [Ano 3]),
  [EBIT $times (1 - "0,25")$], [132,0], [142,6], [149,7],
  [Depreciação], [44,0], [47,5], [49,9],
  [Investimentos], [(84,0)], [(82,7)], [(73,7)],
  [Aumento do capital de giro], [(15,0)], [(13,2)], [(8,9)],
  [*FCFF*], [*77,0*], [*94,2*], [*117,0*],
  [Fator de desconto a 10%], [0,9091], [0,8264], [0,7513],
  [*Valor presente*], [*70,0*], [*77,8*], [*87,9*],
)

*Conferência pelo caixa das operações*, ano 1: soma-se ao caixa operacional o juro líquido de imposto e subtrai-se o investimento: $152 + 12 times "0,75" - 84 = 77$. O número bate.

#exemplo("valor terminal e valor por ação da Vale Claro")[
*Fluxo do primeiro ano da perpetuidade.* Com crescimento de 4%, a receita do ano 4 é $"1.247,4" times "1,04" = "1.297,3"$. O NOPAT, com margem EBIT de 16%, é $"1.297,3" times "0,16" times "0,75" = "155,7"$. O reinvestimento líquido é 55% do aumento da receita (40% em imobilizado e 15% em giro): $"0,55" times "49,9" = "27,4"$. Logo, $"FCFF"_4 = "128,23"$.

*Valor terminal, no fim do ano 3:*
$ "TV"_3 = "128,23" / ("0,10" - "0,04") = "2.137,2" $
*Valor presente do terminal:* $"2.137,2" / "1,10"^3 = "1.605,7"$.

*Valor da empresa:* $"70,0" + "77,8" + "87,9" + "1.605,7" = "1.841,5"$ (soma sem arredondar as parcelas).

*Patrimônio:* $"1.841,5" - 200 + 50 = "1.691,5"$. *Por ação:* $"1.691,5" / 100 = "16,91"$.

Se a ação custa \$ 15,00, o valor estimado está 12,8% acima do preço. A conclusão depende de saber quanta confiança merecem as premissas.
]

#atencao[Multiplicar o último fluxo por $1 + g$ só é correto se o ano final já reinveste no ritmo da perpetuidade. No caso, $"117,0" times "1,04" = "121,7"$, menor do que os 128,2 corretos, porque o ano 3 ainda investe para crescer 5%. O erro reduziria o valor terminal em cerca de 5%. No sentido oposto, supor perpetuidade com investimento igual à depreciação e crescimento positivo superestima o valor.]

A dívida líquida usada é a de *hoje*, a mesma data do valor presente. O caixa acumulado nos anos 1 a 3 não é somado de novo: ele já está contido nos fluxos livres descontados.

=== 8.6 Interpretar o resultado

==== Quanto do valor está no futuro distante

O valor terminal responde por $"1.605,7" / "1.841,5" = "87%"$ do valor da empresa. Proporções altas são normais em horizontes curtos e não invalidam o modelo, mas mostram onde concentrar o esforço: na margem sustentável, no reinvestimento, no custo de capital e no crescimento perpétuo.

==== Múltiplos implícitos

Com o valor estimado, o EV/EBITDA projetado é $"1.841,5" / 220 = "8,4"$ e o P/E projetado, $"16,91" / "1,23" = "13,8"$. Se os pares negociam entre 8 e 9 vezes o EBITDA, o modelo está em território razoável. O valor terminal, por sua vez, equivale a $"2.137,2" / "249,5" = "8,6"$ vezes o EBITDA do ano 3. Alguns analistas fazem o caminho inverso e calculam o terminal por um múltiplo de saída (#emph[exit multiple]); convém então verificar que crescimento perpétuo esse múltiplo embute.

==== Análise de sensibilidade

#table(columns: (1.4fr, 1fr, 1fr, 1fr),
  align: (left + horizon, right + horizon, right + horizon, right + horizon),
  table.header([Valor por ação (\$)], [$g = "3%"$], [$g = "4%"$], [$g = "5%"$]),
  [WACC de 9%], [18,10], [20,71], [24,62],
  [WACC de 10%], [15,20], [*16,91*], [19,32],
  [WACC de 11%], [13,02], [14,21], [15,79],
)

O efeito não é simétrico: subir $g$ de 4% para 5% adiciona \$ 2,41 e reduzir para 3% retira \$ 1,71, porque $g$ e o WACC estão no denominador e a distância entre eles encolhe. Na análise de sensibilidade muda-se uma ou duas variáveis; na *análise de cenários* (#emph[scenario analysis]) mudam-se várias ao mesmo tempo, de forma coerente.

#exemplo("cenários e premissa embutida no preço")[
*Cenário pessimista:* crescimento de 5%, 4% e 4% e custo de 62% da receita. Valor: \$ 13,12. *Otimista:* crescimento de 12%, 10% e 7% e custo de 59%. Valor: \$ 19,15. *Base:* \$ 16,91. Com probabilidades de 25%, 25% e 50%:
$ "0,25" times "13,12" + "0,25" times "19,15" + "0,50" times "16,91" = "16,52" $

*Leitura inversa do preço* (#emph[reverse DCF]): cada ponto percentual a mais de custo sobre a receita reduz o valor em \$ 1,44. A \$ 15,00, o mercado está \$ 1,91 abaixo do caso-base, o que equivale a $"1,91" / "1,44" = "1,3"$ ponto de margem. Em outras palavras, o preço atual é compatível com margem EBIT permanente de cerca de 14,7%, e não 16%. O debate com o mercado fica bem definido: a empresa consegue ou não manter a margem?
]

=== 8.7 O modelo certo para cada empresa

A estrutura deve refletir como a empresa ganha dinheiro. Avaliar um modelo de terceiros é, antes de tudo, perguntar se a forma combina com o negócio.

#table(columns: (auto, 1.3fr, 1.4fr),
  table.header([Tipo de empresa], [Dificuldade], [Adaptação do modelo]),
  [Madura e estável], [Poucas; o risco é extrapolar margem de pico], [Horizonte curto, DDM ou FCFF, foco em reinvestimento e distribuição],
  [Em crescimento acelerado], [Margens atuais não representam o futuro], [Horizonte longo, convergência explícita de margem e crescimento, tamanho máximo de mercado],
  [Cíclica], [O ano-base pode ser pico ou vale], [Modelar um ciclo completo e usar valores de meio de ciclo no ano terminal],
  [Commodities], [Preço definido fora da empresa], [Volume, preço e custo por unidade separados; cenários de preço; vida útil das reservas],
  [Banco ou seguradora], [Dívida é matéria-prima; capital regulatório limita o crescimento], [Começar pelo balanço; usar FCFE, dividendos ou lucro residual, não FCFF],
  [Com vários segmentos], [Margens, riscos e crescimentos diferentes], [Projetar por segmento e somar as partes],
  [Com prejuízo], [Lucro negativo não pode ser extrapolado], [Projetar o caminho até a margem normal, o consumo de caixa e a diluição],
  [Muito alavancada], [WACC e juros mudam com a dívida], [Cronograma da dívida por contrato, teste de cláusulas e cenários de estresse],
)

Também importa a materialidade. Um item que representa 1% das vendas não merece dez linhas de premissas. Mais detalhe não significa mais precisão: cada linha adicional é uma nova oportunidade de erro e dificulta a revisão. O detalhamento deve se concentrar nos poucos fatores que explicam a maior parte do valor.

=== 8.8 Como julgar a qualidade de uma projeção

- *Comparar com o passado.* Se a margem projetada está acima de qualquer valor histórico, é preciso um motivo identificável.
- *Comparar com taxas de base* (#emph[base rates]). Poucas empresas grandes sustentam crescimento muito acima da economia por décadas. O crescimento perpétuo não deve superar o crescimento nominal de longo prazo da economia.
- *Verificar o retorno implícito.* Se o ROIC projetado sobe sem parar, o modelo provavelmente esqueceu investimentos ou a concorrência.
- *Conferir a dependência das premissas.* Ganho de participação e aumento de margem ao mesmo tempo pedem explicação, porque ganhar mercado costuma custar preço ou propaganda.
- *Testar o que o modelo não mostra.* Mudança tecnológica, inflação, regulação e entrada de concorrentes raramente aparecem na média histórica.

Vieses pessoais também entram na planilha. O excesso de confiança estreita os cenários; a ancoragem prende a projeção ao último resultado ou à meta da administração; a confirmação leva a buscar somente as premissas que sustentam a recomendação já escolhida. Registrar as premissas por escrito e comparar as previsões com o realizado é a defesa mais simples.

#prova[As questões costumam dar um pequeno conjunto de premissas e pedir FCFF, valor terminal ou valor por ação. Siga a ordem: receita, EBIT, NOPAT, reinvestimento, desconto, dívida líquida, número de ações. Observe se o valor terminal foi calculado no fim do ano $N$: ele é descontado por $N$ períodos, e não por $N + 1$.]

#resumo[
- O modelo integrado transforma opiniões sobre o negócio em caixa e impede crescimento sem investimento.
- A receita é a premissa central; construa por uma rota e confira pela outra.
- Custos têm parte fixa e variável; giro e imobilizado acompanham a receita.
- Caixa ou crédito rotativo fecha o balanço; o fechamento prova a aritmética, não a premissa.
- FCFF descontado pelo WACC dá o valor da empresa; retira-se a dívida líquida de hoje e divide-se pelas ações.
- O fluxo terminal deve reinvestir o necessário para crescer a $g$.
- Sensibilidade, cenários, múltiplos implícitos e leitura inversa do preço interpretam o número.
- A forma do modelo depende da empresa: bancos pedem FCFE ou dividendos; cíclicas pedem meio de ciclo.
]

#questoes((
(q: [Uma empresa faturou \$ 500 milhões e deve crescer 8%. A margem EBIT projetada é 15%, a alíquota é 30%, a depreciação é \$ 20 milhões, os investimentos, \$ 35 milhões, e o capital de giro aumenta \$ 6 milhões. O FCFF projetado, em \$ milhões, é mais próximo de:], a: [31,5.], b: [35,7.], c: [60,0.], r: "B", e: [Receita de 540, EBIT de 81, NOPAT de $81 times "0,70" = "56,7"$; FCFF de $"56,7" + 20 - 35 - 6 = "35,7"$. A alternativa A aplica a margem à receita antiga ($"52,5" - 21$). A alternativa C esquece o imposto ($81 - 21$).]),
(q: [O FCFF do ano 5, último do período explícito, é \$ 60 milhões e já reflete reinvestimento de longo prazo. Com crescimento perpétuo de 3% e WACC de 9%, o valor presente do valor terminal, em \$ milhões, é mais próximo de:], a: [614.], b: [650.], c: [669.], r: "C", e: [$"TV"_5 = 60 times "1,03" / "0,06" = "1.030"$ e $"1.030" / "1,09"^5 = 669$. A alternativa A desconta por seis anos, embora o valor terminal esteja no fim do ano 5. A alternativa B usa o fluxo do ano 5 sem fazê-lo crescer ($"1.000" / "1,09"^5$).]),
(q: [Em um modelo de três demonstrações, a conta que mais provavelmente absorve a diferença entre fontes e usos de recursos é:], a: [o lucro líquido.], b: [o custo dos produtos vendidos.], c: [o caixa ou a linha de crédito rotativo.], r: "C", e: [Depois de projetadas operações, investimentos e distribuições, a sobra vai para o caixa ou reduz o rotativo, e a falta é coberta por ele. O lucro líquido e o custo resultam de premissas operacionais e fiscais; usá-los como ajuste esconderia erros do modelo.]),
(q: [Um modelo adota crescimento perpétuo de 7% em uma economia cujo PIB nominal de longo prazo cresce 5%. A crítica mais adequada é que a premissa:], a: [implica que a empresa acabaria maior do que a própria economia.], b: [subestima o valor terminal da empresa.], c: [só seria válida se a empresa não tivesse dívida.], r: "A", e: [Uma parte que cresce para sempre mais rápido do que o todo acabaria por ultrapassá-lo. A alternativa B está invertida: o excesso de crescimento eleva o valor terminal. A alternativa C mistura estrutura de capital com crescimento; a impossibilidade não depende da dívida.]),
(q: [Um analista projeta a receita de uma rede de academias pelo número de unidades, alunos por unidade e mensalidade média. Essa abordagem é mais bem descrita como:], a: [de cima para baixo.], b: [estatística.], c: [de baixo para cima.], r: "C", e: [A construção parte de unidades operacionais da empresa. A abordagem de cima para baixo começaria pelo gasto total com condicionamento físico e pela participação da rede. A abordagem estatística ajustaria uma tendência à série histórica, sem recorrer aos direcionadores.]),
(q: [Um modelo resulta em valor da empresa de \$ 900 milhões. Há dívida de \$ 250 milhões, caixa de \$ 70 milhões, participação de não controladores de \$ 20 milhões e 40 milhões de ações. O valor por ação é mais próximo de:], a: [\$ 15,75.], b: [\$ 17,50.], c: [\$ 18,00.], r: "B", e: [$(900 - 250 + 70 - 20) / 40 = "17,50"$. A alternativa A não soma o caixa. A alternativa C não retira a participação de não controladores, que não pertence aos acionistas da controladora.]),
(q: [Uma empresa cujo retorno sobre o capital investido é igual ao WACC decide crescer mais rápido, reinvestindo na proporção necessária. O efeito sobre o valor por ação é mais provavelmente:], a: [negativo.], b: [próximo de zero.], c: [positivo.], r: "B", e: [Cada unidade investida rende exatamente o que os investidores exigem, e o valor presente líquido do crescimento é nulo. O efeito seria positivo com ROIC acima do WACC e negativo com ROIC abaixo dele. Um modelo que mostre ganho nesse caso provavelmente esqueceu o reinvestimento.]),
(q: [Ao avaliar uma fabricante de caminhões no auge do ciclo, o tratamento mais adequado do ano terminal é usar:], a: [margens e volumes de meio de ciclo.], b: [as margens do último ano, por serem as mais recentes.], c: [a menor margem do ciclo, por prudência.], r: "A", e: [O ano terminal representa todos os anos futuros, bons e ruins, portanto pede valores médios do ciclo. Extrapolar o pico superestima o valor. Extrapolar o vale o subestima, e prudência não justifica viés.]),
(q: [A receita anual projetada é \$ 1.095 milhões, com prazo médio de recebimento de 40 dias em um ano de 365 dias. O saldo atual de contas a receber é \$ 100 milhões. O efeito dessa linha no caixa das operações projetado, em \$ milhões, é mais próximo de:], a: [−20.], b: [+20.], c: [+120.], r: "A", e: [Contas a receber projetadas: $"1.095" times 40 / 365 = 120$. O aumento de 20 é receita ainda não recebida e reduz o caixa. A alternativa B troca o sinal. A alternativa C trata o saldo inteiro como entrada, e não a variação.]),
))
