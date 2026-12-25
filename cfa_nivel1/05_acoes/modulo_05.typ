#import "../estilo.typ": *
== Módulo 5 --- Introdução à avaliação de ações

#objetivos[
- Distinguir preço de mercado e valor intrínseco e interpretar a diferença entre os dois.
- Comparar valor patrimonial, capitalização de mercado e valor da empresa como indicadores de valor.
- Calcular o valor da empresa e fazer a ponte até o valor por ação.
- Classificar os modelos de avaliação em famílias e apontar vantagens e limites de cada uma.
- Escolher o modelo compatível com as características da empresa analisada.
]

=== 5.1 Preço e valor

O *preço* é o que se paga: resulta do encontro de ordens de compra e venda naquele instante e está disponível a todos. O *valor intrínseco* (#emph[intrinsic value] ou #emph[fundamental value]) é o que a ação valeria para um investidor com compreensão completa das características da empresa. Ele não é observável. Cada analista só dispõe de uma *estimativa*.

#definicao("valor intrínseco")[
Valor de um ativo derivado de suas características econômicas, isto é, dos fluxos de caixa que deve gerar, do momento em que virão e do risco de cada um. Independe da cotação corrente e pode mudar quando mudam as informações ou as expectativas.
]

A decisão de investimento nasce da comparação. Se a estimativa supera o preço, a ação parece *subavaliada* (#emph[undervalued]) e é candidata à compra. Se fica abaixo, parece *superavaliada* (#emph[overvalued]). Se estão próximas, a ação parece bem avaliada (#emph[fairly valued]), e o comprador espera ganhar apenas o retorno exigido.

A dificuldade está em saber o que a diferença mede. Chame de $V$ o valor verdadeiro, de $V_E$ a estimativa e de $P$ o preço:

$ V_E - P = (V - P) + (V_E - V) $

O primeiro termo é o *erro do mercado*; o segundo, o *erro do analista*. Quem vê uma grande diferença observa a soma e precisa argumentar que ela vem do primeiro termo. Em um mercado eficiente em relação à informação pública, $V - P$ tende a zero, e a diferença encontrada seria quase toda erro de estimativa. A análise de ações supõe que existam desvios, ao menos temporários, que o trabalho cuidadoso identifica.

Três condições tornam a diferença aproveitável: ela deve ser grande em relação à incerteza da estimativa, o analista deve ter razões para confiar nas premissas e deve haver motivo para que o preço *convirja* ao valor em prazo razoável. Sem convergência, a ação barata continua barata.

#exemplo("a diferença é significativa?")[
Um analista estima valor de \$~50 para uma ação que custa \$~42. O potencial de alta é $50\/42 - 1 = "19,0%"$. Ao variar as premissas dentro de limites plausíveis, ele obtém valores 15% abaixo ou acima da estimativa central, isto é, de \$~42,50 a \$~57,50.

O preço está abaixo de toda a faixa, ainda que por pouco no cenário ruim. A conclusão de subavaliação é defensável. Se a incerteza fosse de 25%, a faixa iria de \$~37,50 a \$~62,50, incluiria o preço, e a mesma diferença de 19% deixaria de ser evidência suficiente.
]

Investidores disciplinados exigem uma *margem de segurança* (#emph[margin of safety]): compram apenas quando o preço está bem abaixo do valor estimado, de modo que haja espaço para o próprio erro. Também comparam a visão embutida no preço com a sua. Se o preço só se justifica com crescimento perpétuo de 7%, o analista não precisa saber o valor exato para concluir que a expectativa é exagerada.

=== 5.2 Três medidas de tamanho e valor

==== Valor patrimonial

O *valor patrimonial* (#emph[book value of equity]) é a diferença entre ativos e passivos no balanço, descontada a parte dos preferencialistas quando se busca o valor das ordinárias. Representa o que os sócios colocaram mais os lucros retidos, medidos por regras contábeis.

É um número objetivo e estável, mas olha para trás. Grande parte do ativo é registrada pelo custo histórico menos depreciação; marcas, tecnologia e relacionamento criados dentro da empresa quase nunca aparecem. O valor patrimonial se aproxima do valor econômico em bancos e seguradoras, cujos ativos financeiros são em boa parte marcados a valor justo, e se afasta em empresas de software ou consumo. Uma versão mais conservadora é o *patrimônio tangível* (#emph[tangible book value]), que exclui ágio e outros intangíveis.

==== Capitalização de mercado

A *capitalização de mercado* (#emph[market capitalization]) é o preço multiplicado pelas ações em circulação. Reflete expectativas sobre o futuro e é atualizada a cada negócio. É o preço de *todo o capital próprio*, e não uma estimativa independente de valor: usá-la como prova de que a ação está bem avaliada é raciocínio circular.

A razão entre as duas medidas, o *preço sobre valor patrimonial* (P/B), tem leitura econômica. Se a empresa deve ganhar, sobre o patrimônio, mais do que o acionista exige, vale mais que o contábil, e P/B supera 1. Se ganha menos, vale menos.

==== Valor da empresa

O *valor da empresa* (#emph[enterprise value], EV) mede o preço das operações para todos os financiadores. Pergunta quanto custaria comprar a empresa inteira, assumir suas dívidas e ficar com o caixa:

$ "EV" = "capitalização" + "dívida" + "preferenciais" + "participação de minoritários" - "caixa e aplicações" $

Soma-se a *participação de não controladores* (#emph[noncontrolling interest]) porque o EBITDA consolidado inclui 100% das controladas, mesmo quando a empresa não tem 100% delas. Subtraem-se caixa e aplicações de curto prazo porque o comprador os recebe e porque não geram o resultado operacional. A dívida deve entrar pelo valor de mercado; na falta dele, usa-se o contábil como aproximação.

#exemplo("as três medidas lado a lado")[
A Boreal tem 80 milhões de ações a \$~25. Em milhões: dívida a valor de mercado de 650, preferenciais de 120, participação de não controladores de 80 e caixa de 350. O patrimônio dos ordinaristas no balanço é de 1.250, dos quais 450 são ágio e intangíveis.

- Capitalização: $80 times 25 = "2.000"$.
- EV: $"2.000" + 650 + 120 + 80 - 350 = "2.500"$.
- Patrimônio por ação: $"1.250"\/80$ = \$~15,63; tangível, $("1.250" - 450)\/80$ = \$~10,00.
- P/B: $25\/"15,625" = "1,6"$.

O mercado atribui 2.500 às operações, e os ordinaristas ficam com 2.000.
]

Na avaliação, a conta costuma ser feita ao contrário, a *ponte* do EV para o capital próprio. Se o analista estima que as operações da Boreal valem 2.900, o capital próprio vale $"2.900" - 650 - 120 - 80 + 350 = "2.400"$, e a ação, $"2.400"\/80$ = \$~30,00.

#table(columns: (1fr, 1.25fr, 1.25fr, 1.35fr),
  table.header([Critério], [Valor patrimonial], [Capitalização], [Valor da empresa]),
  [Origem], [Balanço], [Preço da ação], [Preço da ação e balanço],
  [Olhar], [Passado], [Futuro, na visão do mercado], [Futuro, na visão do mercado],
  [A quem pertence], [Acionistas], [Acionistas], [Todos os financiadores],
  [Efeito da estrutura de capital], [Muda com recompras e emissões], [Muda], [Quase neutro],
  [Uso mais adequado], [Bancos, seguradoras, empresas com muitos ativos líquidos], [Tamanho e comparação com lucro dos acionistas], [Comparar empresas com dívida diferente; aquisições],
  [Limite principal], [Custo histórico e intangíveis ausentes], [Carrega o erro que se quer detectar], [Valores de mercado da dívida podem não existir])

O EV é quase neutro à estrutura de capital porque dívida e ações se compensam. Se a Boreal toma \$~300 milhões e recompra ações com o dinheiro, a capitalização cai para cerca de 1.700, a dívida sobe para 950, e o EV continua em 2.500. A capitalização, sozinha, sugeriria que a empresa encolheu.

#prova[
Os erros plantados nas alternativas de EV são três: somar o caixa em vez de subtrair, esquecer as preferenciais ou os não controladores e usar patrimônio contábil no lugar da capitalização. Se o enunciado fornecer valor de mercado e valor contábil da dívida, use o de mercado. Aplicações de *curto prazo* saem do EV; participações estratégicas de longo prazo não são tratadas como caixa.
]

=== 5.3 Famílias de modelos

==== Modelos de valor presente

Os *modelos de valor presente* (#emph[present value models] ou #emph[discounted cash flow models]) definem o valor como a soma dos benefícios futuros descontados ao retorno exigido. Os benefícios podem ser dividendos, fluxos de caixa livres ou lucros residuais. São os mais coerentes com a teoria, pois obrigam o analista a explicitar crescimento, margens, investimento e risco. O custo é a sensibilidade: pequenas mudanças na taxa ou no crescimento de longo prazo movem muito o resultado, e as premissas são difíceis de verificar. O módulo 6 os desenvolve.

==== Modelos de múltiplos

Os *modelos de múltiplos* (#emph[multiplier] ou #emph[market multiple models]) relacionam o preço ou o EV a uma medida de desempenho: lucro, vendas, patrimônio, EBITDA. A versão mais comum compara o múltiplo da empresa com o de concorrentes ou com seu histórico. São rápidos, usam dados disponíveis e comunicam bem. Mas o resultado é *relativo*: se todo o setor está caro, uma ação barata em relação aos pares pode estar cara em termos absolutos. Diferenças de contabilidade, risco e crescimento também distorcem a comparação. O módulo 7 cuida deles.

==== Modelos baseados em ativos

Os *modelos baseados em ativos* (#emph[asset-based models]) estimam o valor de mercado de cada ativo e subtraem os passivos. Funcionam quando os ativos são tangíveis, têm mercado próprio e explicam a maior parte do valor: recursos naturais, imóveis, fundos fechados, bancos em parte e empresas em liquidação. Falham quando o valor está nas pessoas, na marca ou no crescimento, ou quando a inflação e a falta de mercado tornam as estimativas pouco confiáveis. Em geral, servem de *piso*, porque ignoram o valor de manter a empresa em funcionamento (#emph[going concern]).

#exemplo("ativos ajustados")[
A Metal Norte está em dificuldade e tem 12 milhões de ações. Em milhões:

#table(columns: (1.5fr, 1fr, 1.6fr, 1fr),
  table.header([Item], [Contábil], [Critério de ajuste], [Ajustado]),
  [Caixa], [20], [Integral], [20],
  [Contas a receber], [40], [95% recuperável], [38],
  [Estoques], [60], [80% em venda rápida], [48],
  [Imóveis e máquinas], [150], [Avaliação de mercado], [210],
  [Ágio], [50], [Sem valor de venda], [0],
  [Passivos], [130], [Integral], [130])

Valor contábil: $320 - 130 = 190$, ou $190\/12$ = \$~15,83 por ação. Valor ajustado: $316 - 130 = 186$, ou $186\/12$ = \$~15,50 por ação. Os totais quase coincidem, mas por acaso: o ganho nos imóveis compensou a perda do ágio e dos estoques.
]

#table(columns: (0.85fr, 1.35fr, 1.35fr, 1.35fr),
  table.header([Família], [Vantagens], [Desvantagens], [Mais adequada quando]),
  [Valor presente], [Base teórica sólida; explicita premissas; independe do humor do mercado], [Muito sensível a taxa e crescimento; valor terminal domina], [Fluxos previsíveis e positivos, risco estimável],
  [Múltiplos], [Simplicidade; dados disponíveis; reflete condições correntes], [Relativo; depende de pares realmente comparáveis; defasagem dos dados], [Há empresas comparáveis e resultado positivo na métrica escolhida],
  [Ativos], [Verificável; útil como piso], [Ignora intangíveis e a operação em conjunto; exige avaliação de cada item], [Ativos tangíveis, líquidos ou empresa em liquidação])

Outra divisão útil é a de modelos *absolutos* e *relativos*. Os absolutos, como o de valor presente e o de ativos, chegam a um valor a partir das características da própria empresa. Os relativos dizem se ela está cara ou barata em comparação com outras.

=== 5.4 Como escolher o modelo

A escolha segue três perguntas. O modelo combina com as características da empresa? Os dados necessários existem e têm qualidade? O modelo serve ao objetivo, como comprar uma participação minoritária ou o controle?

#table(columns: (1.8fr, 1.9fr),
  table.header([Situação da empresa], [Modelo de partida]),
  [Madura, com dividendo estável e ligado ao lucro], [Dividendos descontados],
  [Lucrativa, mas com dividendo muito diferente da capacidade de pagar], [Fluxo de caixa livre ao acionista],
  [Endividamento alto ou em mudança], [Fluxo de caixa livre da empresa],
  [Fluxo de caixa livre negativo por vários anos e patrimônio contábil confiável], [Lucro residual],
  [Investidor que busca o controle], [Fluxo de caixa livre],
  [Setor com muitas empresas listadas e semelhantes], [Múltiplos, como complemento ou verificação],
  [Lucro negativo, mas receita relevante], [Múltiplo de vendas ou fluxos em estágios],
  [Em liquidação ou rica em ativos negociáveis], [Baseado em ativos])

No caso do controle, a razão da escolha é que o comprador poderá mudar a política de dividendos, e o fluxo de caixa mede o que ele teria à disposição.

=== 5.5 Usar vários modelos em conjunto

Como todo modelo erra de um jeito próprio, o analista cuidadoso usa mais de um e procura entender as diferenças. O resultado costuma ser apresentado como um *campo de valores* (#emph[football field]), com a faixa de cada método.

#fig("05_acoes/figuras/campo_valor", [Faixas de valor por ação obtidas por cinco métodos e preço de mercado de uma empresa fictícia de tecnologia.])

#exemplo("lendo o campo de valores")[
Na figura, os dois métodos de fluxo de caixa e o de EV/EBITDA ficam inteiros acima do preço de \$~42. O múltiplo de lucro o inclui perto do limite inferior. O valor dos ativos fica muito abaixo.

A leitura correta não é tirar a média dos cinco. A empresa é de tecnologia, seus ativos físicos explicam pouco do valor, e o método de ativos serve apenas de piso. Descartado esse método, a evidência aponta subavaliação moderada. A próxima tarefa é entender por que o múltiplo de lucro é menos otimista: o lucro corrente pode estar deprimido, ou os pares podem ter crescimento menor.
]

A conta final deve vir com julgamento: qual método merece mais peso, que premissa move mais o resultado e o que faria o analista mudar de ideia. Uma estimativa sem essas três respostas transmite precisão falsa.

#atencao[
Um modelo mais detalhado não é necessariamente mais exato. Cada premissa acrescentada traz novo erro de estimativa. A complexidade só compensa quando a informação sustenta as premissas extras. Outro engano frequente é ajustar as premissas até o modelo devolver o preço de mercado, o que elimina a utilidade da avaliação.
]

#mercado[
No Brasil, muitas companhias têm ordinárias e preferenciais com preços diferentes, e o cálculo da capitalização soma cada classe ao seu próprio preço. Multiplicar o total de ações pelo preço de uma só classe é erro comum em relatórios amadores. Na prova, em regra, há uma classe de ordinárias, e as preferenciais são somadas à parte no EV.
]

#resumo[
- Preço é observado; valor é estimado. A diferença combina erro do mercado e erro do analista.
- Subavaliação só interessa se for grande frente à incerteza e se houver motivo para convergência.
- Valor patrimonial olha para trás; capitalização e EV embutem expectativas do mercado.
- EV soma dívida, preferenciais e não controladores à capitalização e subtrai caixa e aplicações de curto prazo.
- EV é pouco afetado pela estrutura de capital e por isso serve para comparar empresas com dívida diferente.
- Valor presente é teoricamente sólido e sensível; múltiplos são simples e relativos; ativos servem de piso.
- A escolha depende da empresa, dos dados e do objetivo da avaliação.
- Vários modelos ajudam a entender a incerteza, e não a produzir uma média mecânica.
]

#questoes((
  (q: [Uma empresa tem 50 milhões de ações a \$~36. Em milhões: dívida com valor de mercado de 700 e contábil de 740, preferenciais de 100, caixa e aplicações de curto prazo de 250. O valor da empresa é mais próximo de:],
   a: [\$~2.250 milhões.], b: [\$~2.350 milhões.], c: [\$~2.390 milhões.], r: "B",
   e: [$"1.800" + 700 + 100 - 250 = "2.350"$. A esquece as preferenciais. C usa o valor contábil da dívida, embora o de mercado esteja disponível.]),
  (q: [Um analista estima que uma ação de \$~30 vale \$~36. Se o mercado for eficiente quanto à informação pública usada por ele, a explicação mais provável para a diferença é:],
   a: [erro na estimativa do analista.], b: [subavaliação que será corrigida em breve.], c: [cálculo do preço de mercado com base no valor contábil.], r: "A",
   e: [Em mercado eficiente, o preço já reflete a informação pública, e a diferença tende a vir das premissas do modelo. B supõe justamente a ineficiência que o enunciado afastou. C descreve mal a formação do preço, que resulta de ordens de compra e venda.]),
  (q: [O valor patrimonial tende a ser indicador mais próximo do valor intrínseco para:],
   a: [uma empresa de software com marca criada internamente.], b: [uma consultoria com poucos ativos físicos.], c: [um banco com ativos financeiros em boa parte a valor justo.], r: "C",
   e: [Os ativos do banco têm registro próximo do valor corrente. Em A e B, os recursos que geram valor, como código, marca e pessoas, quase não aparecem no balanço.]),
  (q: [Uma empresa emite dívida e usa todo o dinheiro para recomprar ações a preço justo. Ignorando impostos e custos, o efeito imediato mais provável é:],
   a: [capitalização menor e EV aproximadamente igual.], b: [capitalização igual e EV maior.], c: [capitalização menor e EV menor.], r: "A",
   e: [A capitalização cai pelo valor recomprado, a dívida sobe pelo mesmo valor, e as operações não mudam. B esquece a redução das ações. C esquece que a dívida nova entra no EV.]),
  (q: [As operações de uma empresa são avaliadas em \$~1.600 milhões. Ela tem dívida de 420, participação de não controladores de 60, caixa de 130 e 25 milhões de ações, com valores em milhões. O valor por ação é mais próximo de:],
   a: [\$~39,60.], b: [\$~50,00.], c: [\$~52,40.], r: "B",
   e: [$("1.600" - 420 - 60 + 130)\/25 = "1.250"\/25 = 50$. A subtrai o caixa em vez de somar: $990\/25$. C esquece os não controladores: $"1.310"\/25$.]),
  (q: [Para avaliar uma empresa de extração mineral em processo de liquidação, a família de modelos mais adequada é a de:],
   a: [múltiplos de lucro projetado.], b: [dividendos descontados com crescimento perpétuo.], c: [ativos.], r: "C",
   e: [A empresa deixará de operar, e o valor virá da venda de ativos com mercado próprio. A e B supõem continuidade da operação e lucros futuros.]),
  (q: [A principal desvantagem do método de empresas comparáveis é que ele:],
   a: [exige projeções detalhadas de fluxo de caixa para muitos anos.], b: [pode indicar valor razoável para uma ação de um setor inteiro superavaliado.], c: [não pode ser aplicado a empresas listadas.], r: "B",
   e: [O método mede valor em relação aos pares e herda o erro do grupo. A é característica dos modelos de valor presente. C é falsa: empresas listadas são a principal fonte de múltiplos.]),
  (q: [Um fundo pretende adquirir o controle de uma empresa lucrativa que retém quase todo o lucro sem ter bons projetos. O modelo mais adequado se baseia em:],
   a: [fluxo de caixa livre, porque o controlador pode alterar a distribuição.], b: [dividendos correntes, porque são os pagamentos observados.], c: [valor patrimonial, porque os lucros retidos já estão contabilizados.], r: "A",
   e: [O comprador do controle se interessa pela capacidade de gerar caixa, e não pela política atual. B serviria melhor a um minoritário sem influência em empresa com dividendo estável. C mede capital acumulado, não capacidade de geração futura.]),
  (q: [Em comparação com os modelos de múltiplos, os de valor presente têm como vantagem:],
   a: [menor sensibilidade às premissas de longo prazo.], b: [maior rapidez de aplicação a grandes conjuntos de empresas.], c: [explicitar as hipóteses sobre crescimento, investimento e risco.], r: "C",
   e: [O analista precisa declarar cada premissa, o que permite discuti-la e testá-la. A é o contrário do que ocorre. B é vantagem dos múltiplos.]),
))
