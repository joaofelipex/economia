#import "../estilo.typ": *
== Módulo 11 --- Introdução à ciência de dados financeiros

#objetivos[
- Situar fintech, ciência de dados, inteligência artificial e aprendizado de máquina uns em relação aos outros.
- Caracterizar o big data por suas dimensões e fontes, e apontar os problemas de qualidade mais comuns.
- Diferenciar aprendizado supervisionado, não supervisionado, profundo e por reforço, com exemplos em finanças.
- Explicar sobreajuste e subajuste e como a separação dos dados ajuda a detectá-los.
- Descrever o processamento de linguagem natural e os modelos de linguagem.
- Avaliar aplicações, limites e cuidados de governança na gestão de investimentos.
]

O programa trata este tema de forma descritiva: espera-se que o candidato reconheça conceitos, compare técnicas e julgue se um uso é adequado. Não há programação nem fórmulas complexas. O ponto central é que os métodos deste módulo ampliam a estatística dos módulos anteriores, e seus erros mais graves são os mesmos: amostra ruim, excesso de testes e confusão entre associação e causa.

=== 11.1 Fintech e ciência de dados

*Fintech* designa a inovação tecnológica no desenho e na entrega de serviços e produtos financeiros; o termo também é usado para as empresas do setor. Na gestão de investimentos, três frentes se destacam: a análise de grandes volumes de dados, as ferramentas analíticas de inteligência artificial e a automação de processos, da negociação ao aconselhamento.

*Ciência de dados* (#emph[data science]) é o campo interdisciplinar que extrai informação de dados, combinando estatística, computação e conhecimento do negócio. Os outros termos se encaixam como conjuntos cada vez menores:

- *inteligência artificial* (#emph[artificial intelligence], AI): sistemas que executam tarefas associadas à capacidade cognitiva humana, como reconhecer padrões, decidir e lidar com linguagem;
- *aprendizado de máquina* (#emph[machine learning], ML): parte da inteligência artificial em que o sistema melhora com exemplos, em vez de seguir regras escritas uma a uma;
- *aprendizado profundo* (#emph[deep learning]): parte do aprendizado de máquina que usa redes neurais com muitas camadas.

Os *sistemas especialistas* (#emph[expert systems]), antigos, codificavam regras do tipo "se isto, então aquilo", definidas por humanos. No aprendizado de máquina, a regra é inferida dos dados.

=== 11.2 Big data

*Big data* descreve conjuntos de dados grandes, rápidos e variados demais para o tratamento tradicional. A caracterização usual emprega quatro dimensões, em inglês todas com a inicial V:

#block(breakable: false)[#table(columns: (1.2fr, 2fr, 2fr),
  table.header([Dimensão], [Ideia], [Exemplo em investimentos]),
  [Volume (#emph[volume])], [Quantidade de dados], [Todas as ofertas e negócios de uma bolsa em um ano],
  [Velocidade (#emph[velocity])], [Rapidez com que os dados chegam e precisam ser usados; no limite, em tempo real], [Cotações intradiárias e notícias],
  [Variedade (#emph[variety])], [Diversidade de formatos], [Tabelas, textos, imagens, áudio],
  [Veracidade (#emph[veracity])], [Credibilidade e confiabilidade das fontes], [Avaliações falsas de um produto em redes sociais],
)]

A veracidade ganha peso quando os dados embasam inferência ou previsão: volume não compensa falta de qualidade.

==== Formatos e fontes

Quanto ao formato, os dados podem ser *estruturados* (#emph[structured]), organizados em linhas e colunas, como preços e demonstrações financeiras; *não estruturados* (#emph[unstructured]), como textos livres, imagens, vídeos e áudio; ou *semiestruturados* (#emph[semi-structured]), que têm marcações mas não formam tabela, como páginas da internet.

Quanto à origem, além das fontes tradicionais (mercados, empresas, governos), há os *dados alternativos* (#emph[alternative data]), que costumam vir de três grupos:

- *indivíduos*: publicações, avaliações, buscas na internet, em geral não estruturados;
- *processos de negócio*: registros de caixa, cartões, cadeia de suprimentos, geralmente estruturados e capazes de antecipar resultados divulgados trimestralmente (#emph[corporate exhaust]);
- *sensores*: satélites, geolocalização, equipamentos conectados à *internet das coisas* (#emph[Internet of Things], IoT), em volume muito alto.

==== Do dado bruto ao uso

O tratamento passa por cinco etapas: *captura* (coleta e conversão para um formato utilizável, com baixa latência se o uso for imediato), *curadoria* (#emph[curation], que garante qualidade e trata dados ausentes ou errados), *armazenamento*, *busca* e *transferência* até a ferramenta de análise. Em seguida vem a *visualização*, essencial quando o conjunto tem muitas dimensões: mapas de calor, diagramas de rede e nuvens de palavras são recursos comuns.

#atencao[Dados alternativos trazem riscos próprios: histórico curto, cobertura enviesada (quem usa cartão ou rede social não representa todos), licenças de uso, dados pessoais protegidos por lei e a possibilidade de conter informação relevante não pública. A origem e a permissão de uso devem ser verificadas *antes* da análise.]

=== 11.3 Como uma máquina aprende

==== Aprendizado supervisionado

No *aprendizado supervisionado* (#emph[supervised learning]), cada exemplo vem com a resposta correta, o *rótulo* (#emph[label]) ou *alvo* (#emph[target]). O algoritmo procura a relação entre as entradas (#emph[features]) e o alvo e a aplica a casos novos. Há dois tipos de tarefa:

- *regressão*, quando o alvo é contínuo: prever o retorno do próximo mês ou o preço de um imóvel;
- *classificação*, quando o alvo é uma categoria: inadimplente ou adimplente, transação legítima ou fraudulenta.

São técnicas supervisionadas a regressão linear, a regressão logística, as árvores de decisão e a *floresta aleatória* (#emph[random forest]), que combina muitas árvores para obter uma previsão mais estável. A regressão do Módulo 10 é, portanto, o exemplo mais simples desta família.

==== Aprendizado não supervisionado

No *aprendizado não supervisionado* (#emph[unsupervised learning]), não há rótulos: o algoritmo descreve a estrutura dos dados. As duas tarefas principais são:

- *agrupamento* (#emph[clustering]): reunir observações parecidas, como empresas que se comportam de modo semelhante, sem partir da classificação setorial oficial;
- *redução de dimensão* (#emph[dimension reduction]): resumir muitas variáveis correlacionadas em poucos fatores, como faz a análise de componentes principais (#emph[principal components analysis]).

==== Aprendizado profundo e redes neurais

Uma *rede neural* (#emph[neural network]) é formada por unidades ligadas em camadas. Cada unidade combina os sinais que recebe, com pesos ajustados durante o treinamento, e aplica uma transformação não linear. No *aprendizado profundo*, há muitas camadas ocultas entre a entrada e a saída, o que permite captar relações complexas em imagens, sons e textos. O aprendizado profundo pode ser usado em tarefas supervisionadas ou não. Em troca da flexibilidade, exige muitos dados e capacidade de cálculo, e o resultado é difícil de explicar.

==== Aprendizado por reforço

No *aprendizado por reforço* (#emph[reinforcement learning]), um agente toma decisões em sequência, em um ambiente, e recebe recompensas ou penalidades. Ele aprende por tentativa e erro a política que maximiza a recompensa *acumulada*. Não há um rótulo que diga, a cada passo, qual era a ação certa. Um exemplo é a execução de uma ordem grande: a cada minuto, o sistema decide quanto negociar para reduzir o impacto total sobre o preço.

#table(columns: (1.15fr, 1.35fr, 1.35fr, 1.6fr),
  table.header([Tipo], [O que recebe], [O que produz], [Uso típico]),
  [Supervisionado], [Entradas e respostas conhecidas], [Previsão ou classificação], [Risco de crédito, fraude, previsão de lucros],
  [Não supervisionado], [Só entradas], [Grupos ou fatores], [Segmentação de clientes, grupos de ações],
  [Profundo], [Grande volume, muitas vezes não estruturado], [Representações em camadas, previsões, textos], [Leitura de imagens de satélite, linguagem],
  [Por reforço], [Estados e recompensas], [Uma regra de decisão sequencial], [Execução de ordens, rebalanceamento],
)

=== 11.4 Treino, validação, teste e sobreajuste

Um modelo só é útil se funcionar em dados que nunca viu. Por isso, a base é dividida em três partes:

+ *treinamento* (#emph[training sample]): onde o algoritmo ajusta seus parâmetros;
+ *validação* (#emph[validation sample]): onde se comparam versões e se escolhe a complexidade;
+ *teste* (#emph[test sample]): onde se mede, uma única vez, o desempenho em dados novos.

#definicao("sobreajuste (overfitting)")[
Ocorre quando o modelo aprende o ruído da amostra de treino como se fosse padrão. O erro no treino é muito baixo, mas o desempenho fora da amostra é ruim. O oposto é o *subajuste* (#emph[underfitting]): o modelo é simples demais, trata padrões verdadeiros como ruído e erra tanto no treino quanto no teste.
]

#fig("01_metodos_quantitativos/figuras/11_sobreajuste", [Desenho esquemático do erro conforme a complexidade do modelo. No treino, o erro sempre cai; na validação, cai e depois volta a subir.], largura: 60%)

O sobreajuste é um perigo particular em finanças. A relação entre sinal e ruído nos retornos é baixa, o histórico é curto, e as relações mudam no tempo à medida que outros participantes as exploram. Algumas defesas:

- limitar a complexidade, com menos variáveis ou com penalidade para modelos grandes;
- usar *validação cruzada* (#emph[cross-validation]), que reveza as partes usadas para treinar e para validar;
- respeitar a *ordem do tempo*: treinar com o passado e testar com o futuro, para não introduzir viés de antecipação;
- não voltar ao conjunto de teste depois de ver o resultado, pois ele passaria a funcionar como validação;
- exigir uma razão econômica para o padrão encontrado.

==== Avaliar uma classificação

Em classificações desequilibradas, a proporção de acertos engana. A *matriz de confusão* (#emph[confusion matrix]) separa os tipos de erro, que correspondem aos erros tipo I e tipo II do Módulo 7.

#exemplo("um modelo de inadimplência com 92% de acerto é bom?")[
Um modelo avaliou 1.000 empréstimos do conjunto de teste, dos quais 100 ficaram inadimplentes.

#table(columns: (1.6fr, 1.3fr, 1.3fr, 0.8fr), align: (left, center, center, center),
  table.header([], [Inadimplente de fato], [Adimplente de fato], [Total]),
  [Previsto inadimplente], [70], [50], [120],
  [Previsto adimplente], [30], [850], [880],
  [Total], [100], [900], [1.000],
)

- *Acurácia* (#emph[accuracy]): $(70 + 850)\/1.000 = "92,0%"$.
- *Precisão* (#emph[precision]): dos apontados como inadimplentes, quantos eram: $70\/120 = "58,3%"$.
- *Sensibilidade* (#emph[recall]): dos inadimplentes, quantos foram encontrados: $70\/100 = "70,0%"$.

Uma regra que aprovasse todos teria acurácia de 90% e não encontraria nenhum inadimplente. A escolha do modelo depende do custo de cada erro: conceder um empréstimo ruim costuma custar mais do que recusar um bom.
]

O programa não chega a pedir o cálculo dessas medidas; importa a ideia de que há mais de um tipo de erro.

=== 11.5 Linguagem natural e modelos de linguagem

==== Análise de texto e processamento de linguagem natural

*Análise de texto* (#emph[text analytics]) é o uso de programas para extrair informação de grandes conjuntos de textos, como relatórios, atas e notícias. O *processamento de linguagem natural* (#emph[natural language processing], NLP) combina computação, inteligência artificial e linguística para que máquinas interpretem e produzam linguagem humana. Aplicações: tradução, reconhecimento de voz, identificação de temas, resumo e *análise de sentimento* (#emph[sentiment analysis]).

O fluxo clássico limpa o texto, divide-o em unidades chamadas *tokens*, converte as unidades em números e treina um modelo sobre eles. O jargão financeiro exige cuidado: em uma lista genérica, "passivo", "custo" e "risco" soam negativos, mas em um balanço são termos neutros.

Em investimentos, serve para medir mudanças de tom entre teleconferências de resultados, comparar comunicados de bancos centrais, monitorar notícias sobre milhares de emissores e verificar comunicações internas para fins de conformidade.

==== Modelos de linguagem de grande porte

Um *modelo de linguagem de grande porte* (#emph[large language model], LLM) é uma rede neural profunda treinada com enorme volume de texto para prever a continuação de uma sequência de tokens. Dessa tarefa simples surgem capacidades amplas, como resumir, classificar, traduzir, responder a perguntas e escrever código; um ajuste posterior, com instruções e avaliações humanas, torna o modelo mais útil como assistente. Esses modelos fazem parte da *inteligência artificial generativa* (#emph[generative AI]), que cria conteúdo novo, em contraste com modelos que apenas classificam ou preveem.

Na análise de investimentos, ajudam a extrair cláusulas de contratos, comparar relatórios e preparar rascunhos. Os limites precisam estar claros:

- *alucinação* (#emph[hallucination]): o modelo pode gerar afirmações fluentes e falsas, inclusive números e referências, porque foi treinado para produzir texto provável, não para verificar fatos;
- *data de corte*: o conhecimento embutido termina na data do treinamento, a menos que o modelo receba documentos atuais;
- *contaminação de testes*: se o modelo já leu o que aconteceu depois, um teste histórico feito com ele sofre de viés de antecipação;
- *variabilidade*: a mesma pergunta pode receber respostas diferentes;
- *confidencialidade*: dados de clientes enviados a um serviço externo podem violar deveres legais e éticos.

Um meio de reduzir as alucinações é fornecer ao modelo os documentos pertinentes no momento da pergunta e exigir a indicação do trecho usado (#emph[retrieval-augmented generation]). Isso diminui o problema, mas não dispensa a conferência humana.

=== 11.6 Aplicações na gestão de investimentos

#table(columns: (1.3fr, 2.2fr, 1.9fr),
  table.header([Área], [Como é usada], [Principal cuidado]),
  [Seleção de ativos], [Combinação de muitos sinais; dados alternativos para antecipar receitas], [Sobreajuste e perda do sinal com o uso],
  [Construção de carteiras], [Agrupamento de ativos e estimação de covariâncias mais estáveis], [Mudança de regime],
  [Gestão de risco], [Avaliação em tempo real, cenários, detecção de anomalias], [Eventos raros têm poucos exemplos],
  [Negociação], [Execução algorítmica: dividir ordens, escolher o local e o momento], [Impacto no preço e comportamento de manada],
  [Crédito e fraude], [Classificação de clientes e transações], [Discriminação indireta contra grupos],
  [Atendimento], [Aconselhamento automatizado], [Adequação ao perfil do cliente],
  [Operações e conformidade], [Leitura de documentos, monitoramento de regras], [Responsabilidade continua sendo da empresa],
)

A *negociação algorítmica* (#emph[algorithmic trading]) é a execução por computador segundo regras predefinidas, para reduzir custo e impacto. A *negociação de alta frequência* (#emph[high-frequency trading], HFT) é o caso em que a vantagem depende de velocidade extrema e as posições duram muito pouco.

O *consultor automatizado* (#emph[robo-adviser]) coleta objetivos e tolerância ao risco por questionário e recomenda ou administra uma carteira, em geral com fundos de índice. Pode ser totalmente automático ou assistido por um profissional. As vantagens são custo e acesso; a limitação está em circunstâncias complexas, como sucessão ou empresas familiares, e em momentos de crise, quando o cliente precisa de orientação.

#mercado[No Brasil, a Lei Geral de Proteção de Dados (Lei 13.709, de 2018) disciplina o uso de dados pessoais. O artigo 20 permite ao titular pedir a revisão de decisões tomadas unicamente com base em tratamento automatizado que afetem seus interesses, como as que definem seu perfil de crédito. A consultoria por algoritmo está sujeita às mesmas regras da consultoria tradicional e não reduz a responsabilidade do consultor (Resolução CVM 19, artigo 17); a administração automatizada de carteiras tem regra equivalente (Resolução CVM 21, artigo 19). Esses detalhes não caem na prova.]

=== 11.7 Limites, riscos e governança

Quatro limitações aparecem repetidamente.

*Dados não estacionários.* Um algoritmo supõe que o futuro siga a mesma distribuição do treino. Mudanças de política monetária, regulação ou tecnologia rompem essa suposição, e o desempenho decai (#emph[model drift]).

*Falta de transparência.* Modelos complexos funcionam como *caixa-preta* (#emph[black box]): entregam a resposta sem mostrar o motivo. Isso dificulta explicar a decisão ao cliente, ao regulador ou ao comitê de risco. Há técnicas que atribuem a cada variável uma parcela da previsão, mas elas explicam o *modelo*, não a economia.

*Correlação sem causa.* A máquina encontra associações. Se a base tem milhares de variáveis, muitas associações serão acidentais, pelo problema dos testes múltiplos do Módulo 7.

*Vieses herdados.* Se decisões passadas foram discriminatórias ou se a amostra exclui certos grupos, o modelo reproduz a distorção.

A resposta é de *governança*: inventário de modelos, documentação de dados e suposições, validação por equipe independente, limites de uso, monitoramento contínuo, plano de desligamento e um responsável humano. A tecnologia pode mudar o modo de executar uma tarefa, mas não transfere os deveres de diligência, cuidado e lealdade para com o cliente, tratados na apostila de Ética.

#exemplo("caso aplicado: a estratégia dos estacionamentos")[
A Gestora Pau-Brasil comprou imagens de satélite de estacionamentos de redes de varejo para prever vendas. A equipe testou 300 combinações de variáveis em quatro anos de dados e apresentou a melhor, com índice de Sharpe de 2,4 no período usado para escolhê-la. O comitê pediu quatro verificações.

+ *Quantas ideias foram testadas?* Com 300 tentativas a 5%, espera-se que cerca de 15 pareçam significantes por acaso. O resultado da melhor está inflado pela seleção.
+ *Houve teste fora da amostra?* Não: a avaliação usou os mesmos dados da escolha. A equipe reservou então o último ano, ainda não examinado, e o Sharpe caiu para 0,6.
+ *Os dados são representativos e permitidos?* As imagens cobrem só lojas de rua, não o comércio eletrônico, que ganhou peso. O contrato de licença foi revisto pelo jurídico.
+ *Há razão econômica e lucro após custos?* Mais carros sugerem mais vendas, mas a informação já é vendida a concorrentes, e a estratégia gira a carteira toda semana.

O comitê aprovou o uso do sinal como *um* dos elementos da análise dos varejistas, com limite de risco e revisão semestral, e recusou a versão automática. O caso mostra que a pergunta decisiva raramente é qual algoritmo foi usado, e sim como a evidência foi produzida.
]

#prova[
- Identifique o tipo de aprendizado por uma pergunta: há resposta correta nos dados de treino? Se há, é supervisionado. Se não há e se procuram grupos, é não supervisionado. Se há recompensa por sequência de ações, é por reforço.
- "Erro baixo no treino e alto em dados novos" é sobreajuste; "erro alto nos dois" é subajuste.
- Associe cada V ao enunciado certo: formatos diferentes é variedade; confiabilidade é veracidade; tempo real é velocidade.
- Aprendizado de máquina exige *mais* dados e supervisão humana, não menos. Alternativas que dizem que ele elimina o julgamento ou os vieses costumam estar erradas.
- Robo-advisers em geral usam estratégias passivas e questionários de perfil.
]

#resumo[
- Inteligência artificial contém o aprendizado de máquina, que contém o aprendizado profundo.
- Big data é descrito por volume, velocidade, variedade e veracidade; dados alternativos vêm de indivíduos, processos de negócio e sensores.
- Supervisionado usa rótulos para prever ou classificar; não supervisionado busca estrutura; por reforço aprende uma política por recompensas.
- Treino ajusta, validação escolhe, teste mede o desempenho final.
- Sobreajuste é aprender ruído; em finanças é frequente porque o sinal é fraco e o histórico, curto.
- Processamento de linguagem natural transforma texto em informação; modelos de linguagem geram texto provável e podem afirmar coisas falsas.
- Aplicações: seleção de ativos, risco, execução, crédito, aconselhamento e conformidade.
- Caixa-preta, mudança de regime, vieses e confidencialidade exigem governança e responsável humano.
]

#questoes((
  (q: [Uma gestora passa a combinar preços em tabelas, áudios de teleconferências e fotos de satélite. A dimensão do big data mais bem ilustrada é:],
   a: [veracidade.], b: [variedade.], c: [velocidade.], r: "B",
   e: [A variedade trata da diversidade de formatos. A veracidade (A) trata da confiabilidade das fontes; a velocidade (C), da rapidez com que os dados chegam e são processados.]),
  (q: [Um banco treina um algoritmo com 50.000 empréstimos antigos, cada um marcado como pago ou não pago, para classificar novos pedidos. A técnica é mais bem descrita como aprendizado:],
   a: [supervisionado.], b: [não supervisionado.], c: [por reforço.], r: "A",
   e: [A marcação "pago ou não pago" é o rótulo que caracteriza o aprendizado supervisionado, em tarefa de classificação. O não supervisionado (B) não teria rótulos; o por reforço (C) aprenderia com recompensas de uma sequência de ações.]),
  (q: [Um pesquisador fornece a um algoritmo os retornos de 800 ações, sem indicar o setor, e pede que ele forme grupos de comportamento parecido. A tarefa é mais bem descrita como:],
   a: [classificação supervisionada.], b: [regressão.], c: [agrupamento não supervisionado.], r: "C",
   e: [Não há rótulo, e o objetivo é descobrir estrutura, portanto é agrupamento. A classificação (A) exigiria grupos conhecidos de antemão no treino; a regressão (B) preveria um alvo contínuo.]),
  (q: [Um modelo de previsão de retornos tem erro muito baixo na amostra de treino e erro alto na amostra de teste. O problema mais provável é:],
   a: [sobreajuste.], b: [subajuste.], c: [excesso de dados de treino.], r: "A",
   e: [O modelo incorporou o ruído do treino e não generaliza. No subajuste (B), o erro seria alto também no treino. Mais dados de treino (C) tendem a reduzir o sobreajuste, não a causá-lo.]),
  (q: [A finalidade principal da amostra de validação é:],
   a: [ajustar pela primeira vez os parâmetros do modelo.], b: [comparar versões e calibrar a complexidade do modelo.], c: [medir uma única vez o desempenho final em dados novos.], r: "B",
   e: [A validação orienta a escolha entre versões. O ajuste inicial dos parâmetros (A) ocorre no treino; a medida final (C), no teste.]),
  (q: [Um sistema decide, a cada minuto, quanto vender de um lote grande e recebe uma pontuação conforme o impacto total sobre o preço. Com o tempo, melhora sua regra de decisão. A técnica é mais bem descrita como:],
   a: [redução de dimensão.], b: [aprendizado supervisionado.], c: [aprendizado por reforço.], r: "C",
   e: [Decisões sequenciais guiadas por recompensa caracterizam o reforço. Não existe um rótulo com a ação correta em cada minuto, o que afasta B. A redução de dimensão (A) resume variáveis e não toma decisões.]),
  (q: [Um analista pede a um modelo de linguagem de grande porte o valor da dívida de uma empresa, e o texto recebido traz um número específico, sem fonte. A atitude mais adequada é:],
   a: [usar o número, porque o modelo foi treinado com grande volume de textos.], b: [conferir o número na demonstração financeira antes de usá-lo.], c: [repetir a pergunta e usar o número se a resposta for a mesma.], r: "B",
   e: [Esses modelos geram texto provável e podem produzir afirmações falsas. O volume de treino (A) não garante exatidão nem atualidade. Respostas repetidas iguais (C) mostram consistência, não verdade.]),
  (q: [Em comparação com um consultor tradicional, um consultor automatizado (#emph[robo-adviser]) mais provavelmente:],
   a: [cobra taxas maiores.], b: [atende melhor clientes com planejamento sucessório complexo.], c: [oferece carteiras padronizadas, compostas em grande parte por fundos de índice.], r: "C",
   e: [O modelo automatizado baseia-se em questionários e carteiras padronizadas de baixo custo, o que contraria A. Situações patrimoniais complexas (B) são justamente seu ponto fraco.]),
  (q: [Uma equipe testou 400 sinais no mesmo histórico e quer adotar o de melhor desempenho. A preocupação mais relevante é que o resultado reflita:],
   a: [garimpo de dados.], b: [subajuste.], c: [falta de velocidade dos dados.], r: "A",
   e: [Com muitas tentativas na mesma base, algum sinal parecerá bom por acaso; é preciso confirmá-lo em dados não usados na escolha. O subajuste (B) produziria desempenho ruim já na amostra. A velocidade (C) não tem relação com o problema.]),
))
