#import "../estilo.typ": *
== Módulo 7 --- Padrão V: análise, recomendações e decisões de investimento

#objetivos[
- Decidir se uma recomendação tem base razoável e adequada, considerando o papel do profissional e a informação disponível na data.
- Avaliar o uso de pesquisa de terceiros, modelos quantitativos, gestores externos e relatórios de equipe.
- Enumerar o que precisa ser informado a clientes e potenciais clientes, inclusive a natureza e o custo dos serviços.
- Separar fatos de opiniões e identificar limitações e riscos que devem constar de uma comunicação.
- Determinar que registros guardar, por quanto tempo e a quem eles pertencem.
- Propor procedimentos que sustentem a qualidade da pesquisa e da comunicação de uma firma.
]

=== 7.1 As três perguntas do Padrão V

O Padrão V acompanha a vida de uma ideia de investimento. Primeiro ela é estudada: V(A) _Diligence and Reasonable Basis_ (diligência e base razoável). Depois é comunicada: V(B) _Communication with Clients and Prospective Clients_ (comunicação com clientes e potenciais clientes). Por fim, precisa poder ser reconstituída: V(C) _Record Retention_ (guarda de registros). Cada parte responde a uma pergunta.

#table(columns: (auto, 1.2fr, 1.6fr),
  table.header([Padrão], [Pergunta], [Falha típica]),
  [V(A)], [O trabalho que sustenta a conclusão foi bem feito?], [Recomendar com base em boato, em modelo não testado ou em relatório alheio não verificado.],
  [V(B)], [O cliente recebeu o que precisa para entender e decidir?], [Omitir custos, riscos ou mudança de processo; apresentar previsão como fato.],
  [V(C)], [É possível demonstrar depois como se chegou à conclusão?], [Não guardar anotações, mensagens e dados de entrada do modelo.],
)

As três perguntas são independentes. Uma análise impecável pode ser mal comunicada, e uma comunicação perfeita pode apoiar-se em análise superficial. Em ambos os casos há violação, embora de partes diferentes do padrão. Também é irrelevante se o investimento deu lucro: o Padrão V avalia o *processo*, com o que se sabia no momento, e não o resultado.

=== 7.2 Padrão V(A): diligência e base razoável

#definicao("base razoável e adequada (reasonable and adequate basis)")[
Sustentação de uma análise, recomendação ou decisão em pesquisa e investigação apropriadas às circunstâncias, conduzidas com diligência, independência e profundidade.
]

*O que o padrão exige.* O nível de trabalho necessário varia com a filosofia de investimento, com o papel da pessoa no processo decisório e com os recursos e o apoio que a firma oferece. Quem recomenda um título público de curto prazo não precisa do mesmo esforço de quem recomenda um certificado estruturado com barreira. O que examinar também depende do produto. Em uma ação, pesam as demonstrações financeiras, a concorrência e o momento da economia; em um fundo, a equipe e as taxas; em uma securitização, os créditos que a lastreiam; em um valor calculado por modelo ou por múltiplos, as premissas e a escolha das empresas comparadas.

*Como se viola.* Recomendar porque "todos estão comprando"; precificar uma emissão às pressas, sem estudar quem a emite; manter em um relatório entregue ao cliente informação que se sabe superada; ou usar ferramenta cujas premissas não se conhecem.

==== Fontes e pesquisa de outros

O padrão distingue duas origens. A pesquisa *secundária* (#emph[secondary research]) foi feita por outra pessoa da mesma firma. A pesquisa *de terceiros* (#emph[third-party research]) foi feita fora dela, por corretora, banco ou casa de análise. Ambas podem ser usadas, desde que se façam esforços razoáveis para verificar se são sólidas. Quatro critérios ajudam: as premissas, o rigor da análise, a data e a objetividade de quem recomenda. Informação colhida em blogs, agregadores e redes sociais pede verificação maior.

Muitas vezes não é o analista quem escolhe o fornecedor. Se a firma avaliou o prestador de forma adequada, o profissional pode confiar nele de boa-fé, *a menos que tenha motivo para duvidar*. Havendo suspeita de viés ou de falha, a informação não pode ser usada, ainda que o contrato continue em vigor.

==== Modelos quantitativos

O Padrão V(A) vale para triagens, testes com dados históricos (#emph[backtesting]), precificação de derivativos, algoritmos e construção quantitativa de carteiras. A exigência é graduada pelo papel:

#table(columns: (1fr, 1fr),
  table.header([Quem *usa* o modelo], [Quem *cria ou supervisiona* o modelo]),
  [Conhece as premissas, os parâmetros e as limitações], [Domina os aspectos técnicos do produto],
  [Entende como os resultados entram na decisão], [Aplica um grau mais alto de diligência na revisão],
  [Faz esforços razoáveis para testar as saídas antes de adotá-las], [Conclui testes completos antes de distribuir o produto],
)

Usuários não precisam ser especialistas em cada detalhe matemático, mas não podem tratar o modelo como caixa-preta. As análises devem abranger um conjunto amplo de premissas, inclusive eventos negativos de mercado. A origem e o período dos dados merecem atenção: uma base que só cobre anos de alta não informa como a estratégia se comporta em uma crise, e pode ser necessário simular cenários que nunca ocorreram na amostra.

==== Gestores externos

Selecionar um gestor externo (#emph[external adviser] ou #emph[subadviser]) exige a mesma diligência dedicada a um investimento. Convém usar critérios objetivos e constantes: código de ética, controles internos e conformidade, qualidade das informações de desempenho e aderência à estratégia declarada. A adoção de padrões reconhecidos, como o GIPS, é um critério útil, mas não substitui os demais.

==== Trabalho em equipe

Relatórios coletivos representam o consenso do grupo. Quem discorda da conclusão *não precisa* retirar seu nome se acreditar que ela tem base razoável e adequada e é independente e objetiva. Se considerar que falta base, aí sim deve dissociar-se. A discordância, portanto, não é o critério; a qualidade do fundamento é.

#proposicao("resultado ruim não prova falta de diligência")[
Toda decisão se apoia nos fatos conhecidos na data em que foi tomada. Uma recomendação bem fundamentada que perde dinheiro não viola o V(A), e uma recomendação sem fundamento que dá lucro viola.
]

*Procedimentos recomendados para o V(A).* A firma deve exigir por política que relatórios e recomendações tenham base demonstrável; manter orientação escrita sobre a diligência necessária; medir a qualidade da pesquisa ao longo do tempo; fixar testes mínimos de cenários para modelos; e avaliar periodicamente, por critérios objetivos, os prestadores externos e os gestores contratados.

#exemplo("Caso 1. O modelo que só conhecia dias bons")[
*Situação.* Tomás Brandt desenvolveu, para a Cadência Investimentos, um algoritmo que escolhe ações pequenas. Os dados vão de 2012 a 2019, período de alta no mercado estudado. Os colegas perguntam o que ocorreria em uma crise de liquidez. Tomás responde que "a base não tem esse tipo de evento" e libera o produto, planejando testes de estresse (#emph[stress testing]) para o trimestre seguinte.

*Análise.* Como criador, Tomás está sujeito ao grau mais alto de diligência e deveria ter concluído os testes antes da distribuição. Saber que a base não contém eventos negativos é justamente o motivo para simulá-los, e não uma desculpa. Há violação do V(A). Se os vendedores não avisaram os clientes dessa limitação, há também violação do V(B).
]

#exemplo("Caso 2. O fornecedor sob suspeita")[
*Situação.* Lívia Rocha gere uma carteira de crédito e usa os relatórios da Prisma Ratings, escolhida pelo comitê de contratação de sua firma após avaliação documentada. Por dois anos, a confiança é plena. Em março, Lívia descobre que a Prisma passou a receber das próprias emissoras que avalia, sem informar isso nos relatórios. Ela avisa o comitê, deixa de usar os relatórios e refaz a análise das posições apoiadas neles.

*Análise.* Até março, Lívia podia confiar no processo de seleção da firma. A partir da descoberta, havia razão concreta para questionar a objetividade da fonte. Ao suspender o uso e refazer o trabalho, ela cumpre o V(A). Continuar usando os relatórios "porque o contrato vai até dezembro" seria violação.
]

#exemplo("Caso 3. O nome no relatório")[
*Situação.* A equipe de saneamento da Cadência recomenda a compra de ações da Águas do Planalto. Regina Sales, integrante do grupo, preferia manter posição neutra, mas reconhece que as projeções foram bem construídas, que os riscos foram discutidos e que ninguém pressionou a equipe. Seu nome aparece no relatório.

*Análise.* Não há violação. Regina avaliou a base, e não apenas a conclusão. Se as projeções tivessem sido infladas para agradar ao banco de investimento do grupo, a resposta mudaria: ela deveria pedir a retirada do nome.
]

=== 7.3 Padrão V(B): comunicação com clientes e potenciais clientes

*O que o padrão exige.* Clientes só decidem bem quando entendem o que está sendo feito por eles. O padrão se aplica a qualquer meio e extensão: um relatório completo, uma frase em um aplicativo de mensagens, uma postagem, uma conversa ou uma entrevista. São cinco deveres.

#table(columns: (auto, 1.25fr, 2fr),
  table.header([], [Dever], [Conteúdo]),
  [1], [Natureza e custo dos serviços], [O que será e o que *não* será feito, e quanto o cliente pagará.],
  [2], [Processo de investimento], [Princípios gerais de análise, seleção e montagem da carteira, e aviso pronto de mudanças relevantes.],
  [3], [Limitações e riscos significativos], [Alavancagem, liquidez, capacidade, derivativos, contraparte, país, setor, crédito.],
  [4], [Fatores importantes], [Os elementos que sustentam a conclusão, escolhidos com bom julgamento.],
  [5], [Fato e opinião], [Separação clara entre o que se verificou e o que se estima.],
)

==== Natureza e custo dos serviços: a mudança de 2024

A 12ª edição do _Standards of Practice Handbook_, em vigor desde 1º de janeiro de 2024, incluiu no V(B) o dever de informar a natureza dos serviços e os custos para o cliente. Como materiais antigos não trazem esse ponto, vale conhecer seus contornos:

- "Custo" é o que o *cliente* paga, e não o que a firma gasta para prestar o serviço.
- Não se exige um valor monetário exato. Uma taxa sobre o patrimônio pode ser descrita por seu percentual e sua base de cálculo.
- A informação abrange *todos* os custos ligados ao serviço, inclusive os cobrados por empresas ligadas, gestores contratados e outros terceiros.
- O dever é contínuo: se o serviço ou o custo mudar, os clientes afetados são avisados em tempo hábil, *mesmo que a mudança os beneficie*.
- A sofisticação do cliente não dispensa a informação, embora permita adaptar a linguagem.
- A boa prática é fazer tudo por escrito no início da relação. A assinatura de ciência do cliente não é exigida.

==== Processo de investimento, limitações e riscos

O cliente precisa entender os princípios do processo para julgar se uma mudança afeta seus objetivos. Não se exige revelar a fórmula proprietária. O uso de gestores externos faz parte do processo e deve ser informado. O aviso de mudanças relevantes é imediato, porque um relatório anual pode chegar tarde demais.

Entre os riscos, o uso de alavancagem é, em geral, significativo. Duas limitações aparecem com frequência em enunciados: *liquidez* (#emph[liquidity]), a facilidade de sair da posição no prazo e a custo razoáveis, e *capacidade* (#emph[capacity]), o volume a partir do qual novos aportes prejudicam o retorno. Devem ser divulgados os riscos significativos *conhecidos* no momento. O desconhecimento de um risco que depois causa perda pode revelar falta de diligência, matéria do V(A), sem constituir por si violação do V(B).

==== Fatores importantes e recomendações resumidas

Escolher o que entra em um relatório é questão de julgamento. O autor pode enfatizar um ponto e omitir outros que considera irrelevantes, desde que deixe claro o alcance do trabalho. Recomendações abreviadas, como listas de ações, são permitidas se o cliente for informado de que há análise adicional disponível. Mudanças importantes no que foi recomendado exigem comunicação de acompanhamento.

==== Fato e opinião

Lucro do ano passado é fato. Lucro projetado, preço-alvo e expectativa de dividendos são opiniões sujeitas a eventos futuros. Em análises quantitativas, a fronteira passa entre o dado e a conjectura estatística: a saída de um modelo é estimativa, nunca certeza, e as limitações conhecidas devem acompanhá-la.

#table(columns: (1fr, 1fr),
  table.header([Redação problemática], [Redação adequada]),
  ["A receita crescerá 9% em 2028."], ["Estimamos crescimento de 9% da receita em 2028, supondo a entrega da nova fábrica no prazo."],
  ["O algoritmo prevê com precisão as quedas."], ["Nos testes com dados de 2010 a 2024, o modelo sinalizou parte das quedas; o resultado futuro pode ser diferente."],
  ["O fundo é seguro, com baixa oscilação."], ["A oscilação passada foi baixa. O fundo aplica em títulos pouco negociados, e o resgate pode levar até 90 dias."],
)

==== Quem está obrigado e como informar

O V(B) recai, em geral, sobre quem se relaciona com clientes. Um programador de modelos não tem o dever de fiscalizar a comunicação dos colegas. Quem atende clientes pode usar as divulgações padronizadas da firma, mas precisa verificar se elas são suficientes. Se não forem, deve alertar a firma e complementá-las quando possível. Se a firma impedir a correção, deve documentar a objeção e dissociar-se.

*Procedimentos recomendados para o V(B).* Revisar relatórios com método antes da publicação; manter registro da pesquisa para responder a pedidos de informação adicional; entregar no contrato a descrição dos serviços, dos custos e do processo; e definir quem avisa os clientes quando algo muda.

#exemplo("Caso 4. A conta incompleta")[
*Situação.* A Consultoria Farol informa por escrito aos novos clientes: "Nossa taxa é de 0,8% ao ano sobre o patrimônio". A assessora Clara Nunes sabe que os fundos recomendados cobram taxa própria e que a custódia, feita por empresa do mesmo grupo, tem tarifa mensal. Um cliente, executivo do setor financeiro, assina o contrato. Clara não menciona os demais custos porque "ele conhece o mercado".

*Análise.* A divulgação cobre apenas parte do que o cliente pagará. Os custos dos fundos e da empresa ligada integram o serviço, e a experiência do cliente não dispensa a informação. Clara violou o V(B). Bastaria acrescentar a existência, a base de cálculo e a ordem de grandeza desses encargos.
]

#exemplo("Caso 5. A estratégia que mudou de nome só no escritório")[
*Situação.* O fundo Horizonte Dividendos descreve seu processo como seleção de empresas maduras que pagam dividendos. Em abril, o gestor Rui Bessa passa a vender opções para aumentar a renda e a aplicar 20% em empresas de crescimento. O retorno melhora. Rui pretende explicar a novidade na carta anual, em janeiro.

*Análise.* Opções vendidas e empresas de crescimento alteram o perfil de risco e o processo descrito. O aviso deveria ser imediato. O bom desempenho e a futura carta não corrigem a falha. Rui violou o V(B) e, por se afastar do mandato declarado, provavelmente também o III(C) _Suitability_.
]

#prova[
- "Exatidão" não é o critério do quinto dever. Uma previsão que se confirma continua mal apresentada se foi escrita como fato.
- Omitir o detalhe de um modelo proprietário não é violação; omitir que o processo mudou é.
- Se a pergunta trata de alguém que não avaliou os riscos, pense no V(A). Se avaliou e não contou, pense no V(B).
]

=== 7.4 Padrão V(C): guarda de registros

*O que o padrão exige.* Desenvolver e manter registros que sustentem análises, recomendações, decisões e comunicações ligadas a investimentos. A exigência alcança também as revisões que *não* resultaram em mudança de posição, porque decidir manter é uma decisão.

*O que guardar.* Tudo o que permita refazer o caminho até a conclusão: o que se ouviu de empresas e clientes, os documentos e relatórios consultados, o que entrou no modelo e o que saiu dele, a avaliação de risco e as razões para escolher um gestor externo. O formato é irrelevante: correio eletrônico, mensagens de texto, postagens em blogs e em redes sociais também são registros.

*Por quanto tempo.* Vale, primeiro, o prazo do regulador ou da política da firma; cumpri-lo satisfaz o padrão. Na ausência de ambos, o CFA Institute *recomenda* ao menos *sete anos*.

#atencao[O prazo de sete anos é uma recomendação supletiva. Se o regulador local exige cinco e o profissional guarda por cinco, não há violação do V(C). Se não há regra nenhuma, sete anos é a referência a escolher na prova.]

*A quem pertencem.* Os registros criados no exercício da função são propriedade da firma. Ao mudar de emprego, o profissional não os leva sem consentimento expresso e, em consequência, não pode reutilizar recomendações antigas cuja documentação já não tem. Para usá-las na nova casa, precisa refazer os registros a partir de fontes públicas ou obtidas diretamente das empresas, e não de memória nem de cópias.

*Procedimentos recomendados.* A responsabilidade pela guarda geralmente é da firma, mas o profissional deve arquivar as notas e os documentos que apoiam suas comunicações atuais, mesmo que ninguém exija. Políticas internas costumam demorar a acompanhar novos meios de comunicação; quando isso acontece, cresce a responsabilidade individual.

#exemplo("Caso 6. As recomendações por aplicativo")[
*Situação.* Jorge Pinho atende investidores por um aplicativo que apaga mensagens após 24 horas. A política da firma, antiga, só menciona cartas e correio eletrônico. Um cliente reclama de uma recomendação de compra, e Jorge não tem como mostrar o que disse nem por quê.

*Análise.* O silêncio da política não exime Jorge: o dever cobre qualquer meio, e a defasagem das regras internas aumenta sua responsabilidade. Há violação do V(C). Jorge deveria usar um canal que permita arquivamento ou registrar em separado o conteúdo e o fundamento de cada recomendação.
]

#exemplo("Caso 7. A tese reconstruída")[
*Situação.* Na antiga firma, Nádia Fontes recomendava as ações da Metalúrgica Serrana. Na nova, quer publicar a mesma recomendação. Ela não trouxe nenhum arquivo. Baixa as demonstrações do site da companhia, entrevista novamente a diretoria, reconstrói as projeções e arquiva tudo antes de publicar.

*Análise.* Não há violação do V(C), porque a recomendação está apoiada em registros novos, nem do IV(A), porque nada da antiga firma foi usado. A habilidade de analisar a empresa pertence a Nádia. Se ela publicasse o texto de memória, com a observação "análise original disponível na firma anterior", violaria o V(C).
]

=== 7.5 Distinguindo padrões vizinhos

#table(columns: (1.6fr, auto, 1.5fr),
  table.header([Situação], [Padrão principal], [Por que não outro]),
  [Recomenda ação após ler um único comentário em rede social], [V(A)], [O problema é a falta de base, antes de qualquer comunicação.],
  [Analisa bem, mas não conta ao cliente que o fundo é alavancado], [V(B)], [O trabalho existe; faltou revelar o risco.],
  [Copia trechos de relatório de outra casa sem citar a fonte], [I(C)], [Trata-se de plágio, forma de declaração enganosa (#emph[misrepresentation]).],
  [Diz que o retorno do modelo é "garantido"], [I(C) e V(B)], [Há afirmação falsa e confusão entre estimativa e certeza.],
  [Indica produto bom, porém arriscado demais para aquele cliente], [III(C)], [A base pode ser sólida; falta adequação ao perfil.],
)

#mercado[No Brasil, a Resolução CVM 20 exige que o relatório de análise declare, com destaque, a independência das opiniões e os conflitos de interesses do analista (art. 21) e que seja arquivado por cinco anos (art. 23). A Resolução CVM 19 exige do consultor contrato escrito, com descrição detalhada da remuneração (art. 16), e guarda dos documentos por no mínimo cinco anos (art. 23). Essas normas não caem no exame, mas ilustram o V(C): quem cumpre o prazo do regulador cumpre o padrão, ainda que ele seja menor do que sete anos.]

#resumo[
- O V(A) avalia o processo: pesquisa apropriada, independente e profunda, conforme o papel de cada um.
- Pesquisa secundária e de terceiros pode ser usada após verificação razoável; diante de suspeita, não pode.
- Usuários de modelos entendem premissas e limites; criadores dominam a técnica e testam antes de distribuir.
- Em trabalho de equipe, a discordância é tolerável quando há base razoável.
- O V(B) tem cinco deveres: serviços e custos, processo, limitações e riscos, fatores importantes, fato e opinião.
- Desde 2024, natureza e custo dos serviços para o cliente devem ser informados e atualizados, inclusive custos de terceiros.
- Riscos conhecidos e significativos são divulgados; mudanças relevantes são avisadas prontamente.
- Registros incluem mensagens e redes sociais, além de decisões de não agir.
- Sem regra local ou interna, recomenda-se guardar por pelo menos sete anos.
- Registros são da firma; na nova casa, a base deve ser reconstruída.
]

#questoes((
  (q: [Um gestor compra debêntures com base em estudo detalhado de fluxo de caixa. Seis meses depois, uma fraude contábil impossível de detectar nas informações disponíveis leva a emissora à falência. Quanto ao Padrão V(A), o gestor *mais provavelmente*:],
   a: [violou o padrão, pois a perda demonstra base inadequada.],
   b: [não violou o padrão.],
   c: [violou o padrão, pois deveria ter divulgado o risco de fraude.],
   r: "B", e: [A decisão é julgada pelo que se podia saber na data. A confunde resultado com processo. C descreve um dever de comunicação, do V(B), que alcança os riscos significativos conhecidos.]),
  (q: [A firma de Pedro avaliou e contratou uma casa de análise independente. Pedro usa os relatórios sem verificar cada um. Sua conduta é *mais adequadamente* descrita como:],
   a: [aceitável, enquanto não tiver motivo para duvidar da qualidade da fonte.],
   b: [violação, porque toda pesquisa de terceiros deve ser refeita pelo usuário.],
   c: [aceitável, mesmo que ele tenha indícios de viés, pois a escolha foi da firma.],
   r: "A", e: [O profissional pode confiar de boa-fé na avaliação da firma, salvo razão para questionar. B exige mais que o padrão. C ignora que o indício de viés impede o uso, seja quem for que contratou.]),
  (q: [Em comparação com os usuários finais de um modelo de seleção de ações, quem o desenvolveu:],
   a: [tem o mesmo dever de diligência, limitado a conhecer as premissas.],
   b: [tem dever menor, porque não fala com clientes.],
   c: [tem dever maior, que inclui dominar os aspectos técnicos e testar antes da distribuição.],
   r: "C", e: [A orientação atribui ao criador e ao supervisor do modelo um grau mais alto de diligência. A descreve o dever do usuário. B confunde a ausência de contato com clientes, relevante para o V(B), com o V(A).]),
  (q: [Marta discorda da recomendação de sua equipe, mas considera que ela foi bem fundamentada e que ninguém sofreu pressão. Em relação ao relatório, Marta:],
   a: [deve exigir a retirada de seu nome.],
   b: [pode manter seu nome.],
   c: [deve publicar em separado sua opinião divergente.],
   r: "B", e: [Havendo base razoável e independência, a dissociação não é exigida. A seria o caminho se faltasse base. C cria um dever que não existe e poderia ferir políticas da firma.]),
  (q: [Uma assessora informa ao cliente, por escrito, que a taxa será de 10% do ganho que exceder o índice de referência, apurada em dezembro, e avisa que não pode antecipar o montante em dinheiro. Quanto ao custo dos serviços, a divulgação:],
   a: [viola o Padrão V(B), que exige valores monetários.],
   b: [viola o Padrão V(B), pois deveria incluir o custo da firma para prestar o serviço.],
   c: [é compatível com o Padrão V(B), se os demais custos do cliente também forem informados.],
   r: "C", e: [Exige-se detalhe razoável, não cifras exatas, e a informação deve abranger todos os custos suportados pelo cliente. A cria exigência que o padrão afasta. B troca o custo do cliente pelo custo da firma.]),
  (q: [Uma gestora troca a empresa que faz a custódia das carteiras, e a tarifa paga pelos clientes cai um pouco. Os clientes não são avisados. O membro do CFA Institute responsável pelo atendimento:],
   a: [violou o Padrão V(B).],
   b: [não violou o padrão, pois os clientes foram beneficiados.],
   c: [não violou o padrão, desde que a nova tarifa conste dos registros internos.],
   r: "A", e: [Mudanças no custo dos serviços devem ser informadas aos afetados, favoráveis ou não. B usa o resultado como desculpa. C confunde registro interno, matéria do V(C), com comunicação ao cliente.]),
  (q: [Qual frase, em um relatório, está *mais adequadamente* redigida segundo o Padrão V(B)?],
   a: ["O dividendo de 2027 será de \$ 2 por ação."],
   b: ["Projetamos dividendo de \$ 2 por ação em 2027, supondo distribuição de 40% do lucro estimado."],
   c: ["O dividendo de \$ 2 por ação em 2027 está assegurado pelo histórico da empresa."],
   r: "B", e: [B identifica a afirmação como projeção e revela a premissa. A apresenta o futuro como fato. C faz o mesmo e ainda sugere uma garantia que o histórico não oferece.]),
  (q: [Uma estratégia de arbitragem atingiu um tamanho em que novos aportes tendem a reduzir o retorno. Os vendedores conhecem o problema e não o mencionam a potenciais clientes. A omissão se refere:],
   a: [à capacidade da estratégia, e viola o Padrão V(B).],
   b: [à liquidez da cota, e viola apenas o Padrão V(A).],
   c: [a uma decisão comercial, fora do alcance do Padrão V.],
   r: "A", e: [Capacidade é o volume além do qual novos recursos afetam negativamente o retorno, limitação significativa que deve ser divulgada. B troca o conceito por liquidez e o padrão pelo V(A), embora a análise exista e tenha sido omitida. C ignora que potenciais clientes são protegidos.]),
  (q: [Em um país sem norma sobre guarda de documentos, uma pequena gestora também não tem política interna. Segundo a orientação do CFA Institute, os registros que sustentam as recomendações devem ser guardados por, no mínimo:],
   a: [três anos.],
   b: [cinco anos.],
   c: [sete anos.],
   r: "C", e: [Sete anos é o prazo mínimo recomendado na falta de regra local ou interna. A e B são prazos plausíveis em algumas jurisdições, mas não a recomendação supletiva.]),
  (q: [Após rever uma posição, Ana decide mantê-la e não registra a análise, já que nenhuma ordem foi emitida. A conduta:],
   a: [é adequada, pois só decisões de compra e venda exigem registro.],
   b: [viola o Padrão V(C).],
   c: [é adequada, se o cliente não tiver pedido explicações.],
   r: "B", e: [O dever alcança revisões que não levam a mudança de posição. A limita indevidamente o alcance do padrão. C torna o registro dependente de reclamação, quando sua função é existir antes dela.]),
))
