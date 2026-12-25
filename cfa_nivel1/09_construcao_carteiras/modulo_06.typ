#import "../estilo.typ": *

== Módulo 6 --- Introdução à gestão de risco

#objetivos[
- Explicar o que a gestão de risco procura alcançar e o que ela não procura.
- Descrever as partes de uma estrutura de gestão de risco e o papel da governança.
- Relacionar tolerância a risco, orçamento de risco e decisões de investimento.
- Classificar riscos financeiros e não financeiros e reconhecer interações entre eles.
- Interpretar medidas de risco, com cálculo de VaR e CVaR em casos simples.
- Escolher entre evitar, aceitar, transferir e deslocar um risco.
]

=== 6.1 O que é gestão de risco

Risco (#emph[risk]) é a possibilidade de o resultado diferir do esperado. Exposição a risco (#emph[risk exposure]) é o quanto uma pessoa ou organização é afetada se isso acontecer. A distinção é útil: a oscilação do dólar é um risco para todos, mas só tem exposição quem possui receitas, dívidas ou ativos afetados por ela.

#definicao("gestão de risco")[
Gestão de risco (#emph[risk management]) é o conjunto de decisões e controles com que se escolhe quanto risco correr, se verifica quanto se está correndo de fato e se corrige a diferença entre os dois. O critério da escolha é o valor: da empresa, da carteira ou, no caso de uma pessoa, do seu bem-estar.
]

Repare no que a definição não diz. O objetivo não é eliminar riscos, nem reduzi-los ao mínimo, nem prever o futuro. Sem risco não há retorno acima da taxa livre de risco. Uma empresa que recusa todo projeto incerto encolhe. O gestor de risco procura garantir que os riscos assumidos sejam os escolhidos, na quantidade escolhida e bem remunerados. Um resultado ruim pode ocorrer apesar de uma boa gestão, e um resultado bom pode esconder uma gestão péssima.

Riscos também são interdependentes entre si e com as decisões do dia a dia. Por isso a gestão de risco faz parte de cada escolha relevante e não é tarefa de um departamento que age no fim do processo.

=== 6.2 A estrutura de gestão de risco

Uma estrutura de gestão de risco (#emph[risk management framework]) é o conjunto de pessoas, processos e sistemas que tornam isso possível. Tem sete componentes.

#table(columns: (1.35fr, 2.4fr),
  table.header([Componente], [Função]),
  [Governança de risco (#emph[risk governance])], [Direção de cima para baixo: o conselho define metas, tolerância e responsabilidades],
  [Identificação e mensuração (#emph[risk identification and measurement])], [Levantar fontes de risco e quantificá-las, de forma contínua],
  [Infraestrutura (#emph[risk infrastructure])], [Pessoas, sistemas, bases de dados e modelos para calcular e acompanhar exposições],
  [Políticas e processos (#emph[policies and processes])], [Traduzir a governança em limites, autorizações e rotinas],
  [Monitoramento, mitigação e gestão (#emph[monitoring, mitigation, and management])], [Comparar exposição e tolerância e corrigir desvios],
  [Comunicação (#emph[communications])], [Informar todos os níveis, com retorno para o conselho],
  [Análise estratégica ou integração (#emph[strategic analysis or integration])], [Usar medidas de risco para decidir onde criar valor],
)

Os componentes formam um ciclo. A governança estabelece quanto risco é aceitável. A identificação e a mensuração mostram quanto há. O monitoramento compara os dois. Se a exposição excede a tolerância, age-se para reduzi-la. As informações voltam ao topo, onde metas e limites são reavaliados. A forma muda com o tamanho: um banco grande tem comitês e modelos; uma família pode ter uma planilha e uma conversa anual. As funções, porém, são as mesmas.

=== 6.3 Governança de risco

A governança de risco (#emph[risk governance]) é o sistema pelo qual o órgão máximo de uma organização, geralmente o conselho de administração (#emph[board of directors]), orienta e supervisiona a gestão de risco. Suas decisões são: quais objetivos perseguir, que riscos são aceitáveis, quais devem ser limitados ou evitados, e quem responde por quê.

Uma governança eficaz tem alguns elementos reconhecíveis.

- *Visão da organização inteira* (#emph[enterprise risk management], ERM). O risco é visto em conjunto, e não por departamento. Uma área pode reduzir seu risco com uma operação que aumenta o risco total.
- *Ligação com a estratégia.* A tolerância é definida com base nos objetivos e nos recursos da organização.
- *Conselho responsável pela orientação, executivos responsáveis pela execução.* O conselho não aprova operação por operação.
- *Um executivo com autoridade e independência*, geralmente o diretor de risco (#emph[chief risk officer], CRO), que participa das decisões estratégicas e tem acesso ao conselho.
- *Um comitê de risco* (#emph[risk management committee]), em que áreas de negócio e de controle discutem políticas e exposições.

O oposto é o sistema em que cada área cuida de si, a remuneração premia apenas o volume e as más notícias não sobem. Nesses casos, a organização costuma descobrir suas exposições depois da perda.

=== 6.4 Tolerância a risco

A tolerância a risco (#emph[risk tolerance]) define quanto a organização está disposta e apta a perder na busca de seus objetivos, e quais riscos aceita. Ela parte de duas análises. Olhando para dentro: que perdas impediriam a empresa de cumprir suas metas? Olhando para fora: a que forças incertas ela está exposta? O ponto em que as duas se encontram define os limites.

O que deve influenciar a tolerância: a estratégia, a posição competitiva, a capacidade de responder a choques, a solidez financeira, as exigências regulatórias. O que *não* deveria influenciar: a personalidade dos executivos, pressões por resultado de curto prazo, a remuneração dos gestores ou o fato de o mercado estar tranquilo.

A tolerância precisa ser definida *antes* da crise, formalizada pelo conselho e comunicada. Decidir quanto se aceita perder no meio de uma queda leva a decisões ruins. Com a tolerância definida, a gestão de risco deixa de ser um debate de opiniões: uma exposição está dentro ou fora do limite.

#exemplo("duas empresas, tolerâncias diferentes")[
A Rota Aérea tem dívida alta e margem estreita. Uma alta de 25% no combustível a levaria ao descumprimento de contratos de dívida. A Rota Longa atua no mesmo setor, com caixa abundante e pouca dívida.

A primeira declara tolerância baixa a preço de combustível e fixa preços para 80% do consumo do ano seguinte. A segunda protege apenas 20%, pois consegue absorver a alta e prefere não pagar o custo da proteção.

A exposição física é igual. O que muda é a capacidade de suportar a perda e, com ela, a decisão correta. Nenhuma das duas está errada.
]

=== 6.5 Orçamento de risco

O orçamento de risco (#emph[risk budgeting]) transforma a tolerância, que é geral, em números para cada decisão. Ele define como o risco total aceitável será distribuído entre atividades, carteiras ou gestores. A pergunta “quanto capital vai para cada área?” é completada por outra: “quanto risco cada área pode consumir?”.

O orçamento pode usar uma medida única, como beta, duração, desvio-padrão ou VaR, ou combinar classes de risco. O importante é a disciplina. Se um gestor quer assumir uma posição nova, precisa mostrar que ela vale o risco que consome. Os riscos são comparados pela sua contribuição ao total e pelo retorno que oferecem, e o risco passa a ser tratado como recurso escasso.

#exemplo("dinheiro e risco têm divisões diferentes")[
Uma carteira tem 60% em ações, com desvio-padrão de 18%, e 40% em títulos, com 6%. A correlação é 0,2.

Variância total: $"0,6"^2 times "0,18"^2 + "0,4"^2 times "0,06"^2 + 2 times "0,6" times "0,4" times "0,2" times "0,18" times "0,06" = "0,011664" + "0,000576" + "0,001037" = "0,013277"$. O desvio-padrão é 11,5%.

A contribuição das ações é sua variância mais metade do termo conjunto: $"0,011664" + "0,000518" = "0,012182"$, ou 91,8% do total. Os títulos contribuem com 8,2%.

O capital está dividido em 60 e 40, mas o risco está em 92 e 8. Um conselho que acredita ter uma carteira equilibrada descobre, pelo orçamento de risco, que quase tudo depende das ações.
]

=== 6.6 Fontes de risco

==== Riscos financeiros

Os riscos financeiros (#emph[financial risks]) nascem nos mercados financeiros. São três.

- *Risco de mercado* (#emph[market risk]): variações de preços de ações, taxas de juros, câmbio e commodities.
- *Risco de crédito* (#emph[credit risk]): perda porque uma contraparte não paga o que deve. Inclui emissores de títulos, tomadores de empréstimos e contrapartes de derivativos.
- *Risco de liquidez* (#emph[liquidity risk]): perda por ter de vender com grande desconto, em razão de volume pequeno ou de mercado sob tensão. Também é chamado de risco de custo de transação. Não se confunde com falta de caixa para pagar contas, tratada adiante como risco de solvência.

==== Riscos não financeiros

Os riscos não financeiros (#emph[non-financial risks]) vêm de dentro da organização ou do ambiente externo.

#table(columns: (1.35fr, 2.4fr),
  table.header([Risco], [Descrição e exemplo]),
  [Liquidação (#emph[settlement risk])], [A outra parte quebra depois de você ter pago e antes de ela entregar. Comum em câmbio, por diferença de fuso],
  [Legal (#emph[legal risk])], [Ser processado, ou ter um contrato considerado inválido],
  [Conformidade (#emph[compliance risk])], [Regras regulatórias, contábeis ou tributárias descumpridas ou alteradas],
  [Modelo (#emph[model risk])], [Usar o modelo errado, ou o certo com premissas inadequadas],
  [Cauda (#emph[tail risk])], [Eventos extremos mais frequentes que o modelo supõe. É, em parte, consequência do risco de modelo],
  [Operacional (#emph[operational risk])], [Falhas de pessoas, processos e sistemas, ou eventos externos: fraude, erro de digitação, ataque cibernético, incêndio],
  [Solvência (#emph[solvency risk])], [A organização não sobrevive por ficar sem caixa, ainda que tenha patrimônio positivo],
)

Há ainda riscos políticos, regulatórios, ambientais e de reputação. Para indivíduos, dois riscos são centrais e opostos: o de mortalidade (#emph[mortality risk]), morrer cedo e deixar dependentes sem renda, e o de longevidade (#emph[longevity risk]), viver mais do que o patrimônio suporta. Riscos de saúde e de perda de emprego completam a lista.

==== Interações

Riscos raramente ocorrem sozinhos, e a combinação costuma ser pior que a soma. Um banco tem derivativos com ganho contra uma contraparte. O mesmo movimento de mercado que gera o ganho pode enfraquecer a contraparte, e o crédito se deteriora justamente quando o valor a receber cresce. É o risco de direção errada (#emph[wrong-way risk]).

#exemplo("uma sequência de eventos")[
Um fundo de crédito usa empréstimos para comprar títulos de empresas. Os juros sobem e os títulos caem (*mercado*). O credor exige mais garantias. Para levantar caixa, o fundo vende títulos em um mercado vazio e aceita descontos (*liquidez*). As vendas reduzem ainda mais os preços. Os modelos, calibrados com anos tranquilos, indicavam que tal queda era quase impossível (*modelo* e *cauda*). Com a notícia, cotistas pedem resgate e o fundo fica sem recursos para pagar a tempo (*solvência*). Um cotista processa o administrador (*legal*).

Cada risco, isolado, parecia controlado. O que faltou foi analisar o conjunto e a dependência entre eles, em especial o papel da alavancagem.
]

#prova[Em questões de classificação, memorize os três financeiros: mercado, crédito e liquidez. Todos os demais são não financeiros, inclusive o risco de liquidação, que lembra o de crédito, e o de solvência, que lembra o de liquidez. Uma perda causada por queda de preços é risco de mercado, mesmo que tenha levado a empresa à falência.]

=== 6.7 Como medir o risco

A probabilidade é a base de tudo: risco existe porque os resultados têm distribuição. Convém separar duas ideias. Os fatores que originam o risco (#emph[risk drivers]) são variáveis como juros, câmbio, inflação e a situação de uma contraparte. As medidas (#emph[metrics]) resumem em um número a exposição a esses fatores, e a escolha depende do que se deseja captar.

#table(columns: (1.15fr, 2.2fr, 1.4fr),
  table.header([Medida], [O que mostra], [Limite principal]),
  [Desvio-padrão], [Dispersão dos retornos], [Subestima caudas; inclui risco diversificável],
  [Beta], [Sensibilidade ao mercado], [Só vale como medida em carteiras diversificadas],
  [Duração (#emph[duration])], [Sensibilidade de um título à taxa de juros], [Só é precisa para variações pequenas],
  [Delta], [Variação do derivativo para uma pequena variação do ativo], [Muda com o preço do ativo],
  [Gama (#emph[gamma])], [Variação do delta; risco de segunda ordem], [Aproximação local],
  [Vega], [Sensibilidade à volatilidade], [Aproximação local],
  [Rô (#emph[rho])], [Sensibilidade à taxa de juros], [Em geral o menor dos efeitos],
)

O risco de crédito tem outras medidas: notas de agências (#emph[credit ratings]), índices de endividamento e cobertura, e o preço de #emph[credit default swaps], que sobe quando o mercado percebe mais chance de inadimplência. Riscos operacionais e legais são difíceis de quantificar por serem raros e muito diferentes entre si. Nesses casos usam-se estimativas subjetivas e cenários.

==== Valor em risco

O valor em risco (#emph[value at risk], VaR) tem três elementos: um valor, um horizonte e uma probabilidade. “O VaR de 5% em um dia é de \$1 milhão” significa que, em 5% dos dias, espera-se perder *pelo menos* \$1 milhão. De forma equivalente, em 95% dos dias a perda não deve passar desse valor.

O VaR *não* é a perda máxima. Ele marca o início da cauda e nada informa sobre o que há depois. A medida que completa a informação é o VaR condicional (#emph[conditional VaR], CVaR, ou #emph[expected shortfall]): a perda média nos casos em que o VaR é ultrapassado. O CVaR é sempre igual ou superior ao VaR do mesmo nível.

O cálculo pode ser feito de três formas: *paramétrica*, supondo uma distribuição como a normal; *histórica*, ordenando perdas passadas; e por *simulação de Monte Carlo*, gerando milhares de cenários. Pela forma paramétrica normal, em proporção do valor da carteira:

$ "VaR" = z_alpha sigma - mu $

em que $z$ vale 1,645 para 5% e 2,326 para 1%.

#fig("09_construcao_carteiras/figuras/var_cvar", [Distribuição normal dos retornos diários do exemplo, com média de 0,05% e desvio-padrão de 1,2%. A área destacada corresponde a 5% dos dias.])

#exemplo("VaR e CVaR por dois métodos")[
*Paramétrico.* Uma carteira de \$50 milhões tem retorno diário médio de 0,05% e desvio-padrão de 1,2%. O VaR de 5% em um dia é $"1,645" times "1,2%" - "0,05%" = "1,924%"$, ou \$962 mil. Se os retornos seguem a normal, a perda média além desse ponto é de cerca de 2,43%, ou \$1,21 milhão.

*Histórico.* Nos últimos 100 dias, as cinco maiores perdas de outra carteira foram 6,2%, 4,8%, 3,9%, 3,1% e 2,6%. O VaR histórico de 5% é 2,6%, a quinta maior perda (há convenções um pouco diferentes para o ponto de corte). O CVaR é a média das cinco: $("6,2" + "4,8" + "3,9" + "3,1" + "2,6")\/5 = "20,6"\/5 = "4,12%"$.

O VaR diz que os 5% piores dias começam em 2,6%. O CVaR avisa que, nesses dias, a perda média é bem maior.
]

Os limites do VaR devem ser lembrados. O resultado depende do horizonte, do nível e do método. Dados de períodos calmos geram números tranquilizadores. A suposição de normalidade subestima as caudas. E o número único dá falsa sensação de precisão. O VaR é útil para comparar exposições e fixar limites, desde que acompanhado de outras medidas.

==== Cenários e testes de estresse

A análise de cenários (#emph[scenario analysis]) calcula o efeito de um conjunto coerente de mudanças, como recessão com queda de juros e alta de inadimplência. O teste de estresse (#emph[stress test]) aplica choques extremos a poucas variáveis, como queda de 30% nas ações em um mês. Ambos respondem à pergunta que o VaR deixa em aberto: e se acontecer algo que não está nos dados? A fraqueza é que não informam a probabilidade do cenário, cuja escolha é subjetiva.

=== 6.8 Como modificar o risco

Depois de medir, comparar com a tolerância. Se houver diferença, há quatro caminhos. A diferença pode ser para menos: se a exposição está muito abaixo do tolerado, pode ser o caso de assumir mais risco.

==== Prevenir e evitar

Evitar (#emph[risk avoidance]) é não realizar a atividade: não operar em um país, não lançar um produto. Prevenir (#emph[risk prevention]) é reduzir a chance da perda, com alarmes, senhas, treinamento, dupla conferência. Vale quando o benefício da atividade não compensa o risco. O custo é abrir mão do ganho que a atividade traria.

==== Aceitar

Aceitar (#emph[risk acceptance]) é manter o risco, preferencialmente gerindo-o de modo eficiente. No autosseguro (#emph[self-insurance]), a organização suporta a perda, às vezes com uma reserva. É adequado quando as perdas são pequenas e frequentes, ou quando o seguro custa muito mais que a perda esperada. A diversificação também pertence a este grupo: o risco é mantido, mas de forma mais eficiente.

==== Transferir

Transferir (#emph[risk transfer]) é passar o risco para outra parte, tipicamente uma seguradora, em troca de um prêmio. A seguradora reúne muitos riscos pouco correlacionados e dilui o total. Franquias (#emph[deductibles]) mantêm parte da perda com o segurado, o que reduz o prêmio e desestimula o descuido. Formas aparentadas são a fiança (#emph[surety bond]), em que alguém indeniza se um terceiro não cumprir um contrato, e o seguro de fidelidade (#emph[fidelity bond]), contra desonestidade de empregados. Cláusulas contratuais que limitam responsabilidade também transferem risco.

==== Deslocar

Deslocar (#emph[risk shifting]) é alterar a distribuição dos resultados, na maioria das vezes com derivativos (#emph[derivatives]). Não se transfere a perda de um evento: muda-se o perfil de ganhos e perdas. Contratos a termo, futuros e swaps (#emph[forward commitments]) fixam um preço, eliminando perdas e ganhos, em geral sem desembolso inicial. Opções (#emph[contingent claims]) limitam a perda e preservam o ganho, mediante pagamento de um prêmio.

#table(columns: (0.9fr, 1.6fr, 1.7fr),
  table.header([Método], [Instrumentos], [Quando é mais adequado]),
  [Prevenir, evitar], [Controles, treinamento, desistência da atividade], [Benefício da atividade menor que o custo do risco],
  [Aceitar], [Reserva, autosseguro, diversificação], [Perdas pequenas ou proteção cara demais],
  [Transferir], [Seguro, fiança, cláusulas contratuais], [Perdas raras e grandes, com causa identificável],
  [Deslocar], [Termo, futuros, swaps, opções], [Riscos de mercado com instrumentos líquidos],
)

#exemplo("três riscos, três respostas")[
A Café Serrano exporta grãos e avalia três riscos.

*Incêndio no armazém.* Probabilidade anual de 0,5% e perda de \$8 milhões. Perda esperada: \$40 mil. O seguro custa \$55 mil. Do ponto de vista da média, o seguro é caro em \$15 mil. Mas a perda de \$8 milhões quebraria a empresa. Decisão: *transferir*.

*Pequenos danos em sacas.* Cerca de 200 ocorrências por ano, com custo médio de \$150, total de \$30 mil e pouca variação. Um seguro custaria \$48 mil. Decisão: *aceitar* e reservar o valor no orçamento.

*Câmbio.* Receberá \$2 milhões em moeda estrangeira em seis meses. Um contrato a termo fixa a taxa, sem custo inicial, e abre mão de uma eventual alta. Uma opção de venda custa 2,5% do valor, \$50 mil, e mantém o ganho se a moeda subir. Com margem apertada e tolerância baixa, a empresa escolhe *deslocar* com o termo.
]

==== Como escolher

Os métodos se combinam. Um motorista previne ao dirigir devagar, aceita a franquia e transfere o restante à seguradora. A escolha compara benefícios e custos de cada método à luz da tolerância. Uma organização com grande capacidade financeira e muitos riscos independentes pode aceitar mais por conta própria. Uma organização frágil precisa transferir. O critério final é o mesmo da definição que abriu o módulo: manter os riscos que criam valor e nos quais a organização tem vantagem, e livrar-se dos demais quando o custo for razoável.

#mercado[
No Brasil, as regras de gestão de risco dos bancos são fixadas pelo Conselho Monetário Nacional e supervisionadas pelo Banco Central, com inspiração nos acordos de Basileia. Elas preveem diretor responsável por riscos, testes de estresse e declaração de apetite por riscos, com exigências menores para instituições pequenas. Exportadores usam contratos a termo de moeda e futuros de dólar na B3 para deslocar risco cambial. Esses detalhes não são cobrados na prova.
]

#resumo[
- Gerir risco é alinhar o risco assumido ao desejado para maximizar valor. Não é minimizar risco nem prever o futuro.
- A estrutura tem governança, identificação e mensuração, infraestrutura, políticas, monitoramento, comunicação e integração estratégica.
- A governança parte do conselho, abrange a organização inteira e define a tolerância antes das crises.
- O orçamento de risco distribui o risco aceitável entre atividades, conforme a contribuição e o retorno de cada uma.
- Riscos financeiros: mercado, crédito e liquidez. Os demais são não financeiros. Eles interagem, sobretudo em crises.
- VaR é a perda *mínima* esperada na cauda de determinada probabilidade. CVaR é a perda média nessa cauda. Cenários e testes de estresse os completam.
- As respostas são prevenir ou evitar, aceitar, transferir (seguro) e deslocar (derivativos), escolhidas pela comparação entre custo, benefício e tolerância.
]

#questoes((
  (q: [O objetivo da gestão de risco de uma empresa é mais bem descrito como:],
   a: [reduzir ao mínimo todos os riscos da empresa.],
   b: [alinhar os riscos assumidos aos desejados, de modo a maximizar valor.],
   c: [prever com exatidão os eventos que causam perdas.], r: "B",
   e: [A gestão de risco escolhe e controla riscos, sem buscar eliminá-los, pois isso eliminaria também os retornos. A opção C descreve algo impossível: o que se faz é medir possibilidades e se preparar para elas.]),
  (q: [Em uma estrutura eficaz de governança de risco, a definição da tolerância a risco cabe mais provavelmente:],
   a: [ao conselho de administração.], b: [aos gestores de cada área de negócio.], c: [à auditoria externa.], r: "A",
   e: [A orientação vem do topo e considera a organização inteira. Se cada área definisse sua tolerância, a soma poderia ser incompatível com os objetivos da empresa. A auditoria externa examina demonstrações e não determina a estratégia.]),
  (q: [O momento mais adequado para uma organização definir sua tolerância a risco é:],
   a: [logo após uma perda relevante, quando os riscos ficam visíveis.],
   b: [durante uma crise, com informações atualizadas de mercado.],
   c: [antes de uma crise, como parte do planejamento.], r: "C",
   e: [A tolerância deve decorrer da estratégia e da capacidade financeira, em análise feita sem pressão. Definida durante ou logo depois de uma perda, ela tende a refletir o medo do momento e a gerar vendas no pior instante.]),
  (q: [Uma gestora determina que a carteira total pode ter VaR de 5% de até 2% do patrimônio e reparte esse limite entre quatro equipes. Essa prática é mais bem descrita como:],
   a: [transferência de risco.], b: [orçamento de risco.], c: [autosseguro.], r: "B",
   e: [O orçamento de risco distribui o risco total aceitável entre decisões ou áreas. Não há transferência, porque nenhum terceiro assumiu perdas. Autosseguro é aceitar a perda por conta própria, sem relação com a repartição de limites.]),
  (q: [Um fundo perdeu dinheiro porque suas estimativas de risco supunham retornos normais, e ocorreram várias quedas que o cálculo considerava quase impossíveis. A perda está mais diretamente ligada ao risco:],
   a: [de crédito.], b: [de liquidação.], c: [de modelo.], r: "C",
   e: [O modelo adotou premissa inadequada e subestimou as caudas. Não houve falta de pagamento de uma contraparte, o que afasta crédito, nem falha entre pagamento e entrega, o que afasta liquidação.]),
  (q: [O VaR de 5% em um mês de uma carteira é de \$3 milhões. A interpretação mais adequada é que:],
   a: [em 5% dos meses, espera-se uma perda de pelo menos \$3 milhões.],
   b: [a perda máxima em um mês é de \$3 milhões.],
   c: [em 95% dos meses, a perda será de exatamente \$3 milhões.], r: "A",
   e: [O VaR indica o limite a partir do qual está a cauda de 5%. As perdas nessa cauda podem ser muito maiores, o que invalida a opção B. Em 95% dos meses, a perda será menor que o valor ou haverá ganho.]),
  (q: [Uma carteira de \$20 milhões tem retorno diário esperado de zero e desvio-padrão diário de 1,5%. Supondo normalidade ($z_"1%" = "2,326"$), o VaR de 1% em um dia é mais próximo de:],
   a: [\$300 mil.], b: [\$494 mil.], c: [\$698 mil.], r: "C",
   e: [$"2,326" times "1,5%" = "3,489%"$, e $"3,489%" times 20$ milhões resulta em \$698 mil. O valor \$300 mil é um desvio-padrão. O valor \$494 mil usa 1,645, que corresponde a 5%.]),
  (q: [As cinco maiores perdas de uma carteira em 100 dias foram 8%, 6%, 5%, 4% e 2%. O CVaR histórico de 5% é mais próximo de:],
   a: [2,0%.], b: [5,0%.], c: [8,0%.], r: "B",
   e: [O CVaR é a média das perdas na cauda: $(8 + 6 + 5 + 4 + 2) \/ 5 = "5,0%"$. O valor 2,0% é o VaR de 5%, a quinta maior perda. O valor 8,0% é a pior perda observada.]),
  (q: [Uma empresa contrata seguro contra incêndio e compra opções de venda sobre a moeda em que receberá uma exportação. Essas ações são mais bem classificadas, respectivamente, como:],
   a: [transferência e deslocamento de risco.],
   b: [deslocamento e transferência de risco.],
   c: [prevenção e aceitação de risco.], r: "A",
   e: [O seguro transfere a perda de um evento a uma seguradora. A opção altera a distribuição dos resultados cambiais, o que caracteriza deslocamento. Prevenção seria instalar equipamentos contra incêndio, e aceitação seria não fazer nada em relação ao câmbio.]),
  (q: [O autosseguro é mais adequado quando as perdas de um risco são:],
   a: [raras e capazes de levar a empresa à falência.],
   b: [pequenas, frequentes e previsíveis no conjunto.],
   c: [impossíveis de estimar e concentradas em um único evento.], r: "B",
   e: [Perdas pequenas e previsíveis podem ser tratadas como despesa corrente, sem pagar a margem da seguradora. Perdas raras e muito grandes pedem transferência. Perdas impossíveis de estimar e concentradas também não devem ser mantidas sem proteção.]),
  (q: [Um banco tem ganhos em derivativos contra uma produtora de petróleo. O valor a receber cresce quando o preço do petróleo cai. A situação ilustra mais provavelmente:],
   a: [risco operacional isolado.],
   b: [redução do risco total por diversificação.],
   c: [interação entre risco de mercado e risco de crédito.], r: "C",
   e: [A queda do petróleo aumenta o valor devido ao banco e, ao mesmo tempo, enfraquece a contraparte. Os dois riscos crescem juntos, o contrário de diversificação. Não há falha de pessoas, processos ou sistemas no enunciado.]),
  (q: [Para avaliar quanto o delta de uma posição em opções muda quando o preço do ativo varia, a medida mais adequada é:],
   a: [gama.], b: [vega.], c: [duração.], r: "A",
   e: [Gama é o risco de segunda ordem em relação ao preço do ativo. Vega mede a sensibilidade à volatilidade. Duração mede a sensibilidade de títulos à taxa de juros.]),
))
