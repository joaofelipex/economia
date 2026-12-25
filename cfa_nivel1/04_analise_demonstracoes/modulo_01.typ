#import "../estilo.typ": *
== Módulo 1 --- Introdução à análise das demonstrações financeiras

#objetivos[
  - Conduzir uma análise em seis etapas, sabendo o que entra e o que sai de cada uma.
  - Relacionar o papel da análise com a decisão que ela apoia: crédito, investimento, aquisição ou acompanhamento.
  - Localizar informações em arquivamentos regulatórios, notas explicativas, relatório da administração e parecer do auditor.
  - Distinguir os tipos de opinião de auditoria e interpretar os principais assuntos de auditoria.
  - Avaliar como normas contábeis diferentes, e em mudança, afetam a comparação entre empresas.
  - Escolher fontes complementares e reconhecer os limites de cada uma.
]

=== 1.1 Para que serve a análise

A contabilidade produz informação; a análise a transforma em decisão. A *análise das demonstrações financeiras* (#emph[financial statement analysis]) usa os relatórios de uma empresa, combinados com dados do setor e da economia, para avaliar desempenho passado, situação atual e capacidade futura de gerar lucro e caixa.

#definicao("relatório financeiro e análise financeira")[
  *Relatório financeiro* (#emph[financial reporting]) é a comunicação feita pela empresa a investidores e credores sobre desempenho, posição financeira e mudanças nessa posição. *Análise financeira* é o trabalho de quem recebe o relatório: avaliar, comparar, ajustar e projetar para apoiar uma decisão econômica.
]

O foco varia conforme o usuário:

#table(columns: (1.1fr, 1.6fr, 1.6fr),
  table.header([Usuário], [Decisão], [Onde concentra a atenção]),
  [Credor], [Emprestar, a que taxa, com que garantias e cláusulas], [Caixa operacional, cobertura de juros, alavancagem, liquidez],
  [Investidor em ações], [Comprar, manter ou vender], [Crescimento, margens, retorno sobre o capital, fluxo de caixa livre],
  [Adquirente], [Quanto pagar pela empresa], [Ativos e passivos a valor justo, sinergias, passivos ocultos],
  [Agência de rating], [Atribuir ou rever nota], [Estabilidade do caixa ao longo do ciclo, estrutura da dívida],
  [Analista de mercado], [Recomendar e projetar], [Qualidade do lucro, projeções, comparação com pares],
)

O credor tem ganho limitado aos juros e perda que pode chegar ao principal; por isso olha o lado ruim da distribuição de resultados. O acionista participa de todo o ganho residual e valoriza o potencial. A mesma empresa pode ser um bom crédito e uma ação cara, ou o contrário. Daí a primeira regra da análise: definir a pergunta antes de abrir a planilha.

=== 1.2 As seis etapas do trabalho

O roteiro (#emph[financial statement analysis framework]) tem seis etapas. A ordem faz sentido prático: cada etapa produz o insumo da seguinte.

#table(columns: (auto, 1.5fr, 1.7fr, 1.5fr),
  table.header([Etapa], [O que se faz], [De onde vem o insumo], [O que resulta]),
  [1], [Definir propósito e contexto], [Pedido do cliente ou do chefe, função do analista, normas internas], [Pergunta, formato, prazo e orçamento],
  [2], [Coletar dados], [Demonstrações, notas, dados do setor, conversas com a administração], [Base organizada de dados],
  [3], [Processar os dados], [Base da etapa 2], [Demonstrações ajustadas e em base comum, índices, gráficos, projeções],
  [4], [Analisar e interpretar], [Dados processados], [Resposta analítica à pergunta],
  [5], [Concluir e comunicar], [Resultados e requisitos do destinatário], [Relatório com recomendação e riscos],
  [6], [Acompanhar], [Novas informações], [Recomendação mantida ou revista],
)

A distinção mais cobrada é entre as etapas 3 e 4. *Processar* é transformar o dado: calcular um índice, ajustar o balanço para tornar duas empresas comparáveis, montar um gráfico, rodar uma regressão. *Interpretar* é dizer o que o resultado significa para a pergunta. Afirmar que a margem caiu de 12% para 9% ainda é processamento; concluir que a queda decorre de perda de poder de preço, e não de um evento passageiro, é análise.

A etapa 1 decide quanto trabalho as demais exigem. Se o comitê de crédito precisa de um parecer sobre uma linha de 90 dias, não faz sentido construir um modelo de dez anos. A etapa 6 costuma ser esquecida: uma recomendação tem prazo de validade, e um novo relatório trimestral pode obrigar a voltar à etapa 2.

#exemplo("uma análise de crédito do pedido ao acompanhamento")[
  O banco fictício Farol recebe da indústria Tecelar um pedido de empréstimo de \$~40 milhões, por cinco anos.

  + *Propósito.* A pergunta é se a Tecelar consegue pagar juros e principal mesmo em um ano ruim. O produto é um parecer de cinco páginas, em duas semanas.
  + *Coleta.* Demonstrações auditadas de cinco anos, notas sobre dívida e contingências, preços do algodão, visita à fábrica.
  + *Processamento.* Índices de cobertura e alavancagem, ajuste para uma indenização recebida uma única vez, projeção com queda de 15% nas vendas.
  + *Interpretação.* Sem a indenização, o lucro operacional recorrente cobre os juros 2,8 vezes, e não 4,1. No cenário adverso, a cobertura cai para 1,3. O risco está na dependência de um único cliente.
  + *Conclusão.* Aprovar \$~25 milhões, com garantia de recebíveis e cláusula de alavancagem máxima.
  + *Acompanhamento.* Rever a cláusula a cada trimestre e reabrir a análise se o cliente principal reduzir pedidos.

  O ajuste da indenização pertence à etapa 3; a conclusão sobre a dependência do cliente pertence à etapa 4.
]

#prova[
  As questões descrevem uma tarefa e perguntam em que etapa ela se encaixa. Referência rápida: demonstrações em base comum (#emph[common-size]), índices, ajustes e gráficos são saídas de #emph[process data]\; perguntas dirigidas à administração são parte da coleta; a recomendação aparece em #emph[develop and communicate conclusions]. O propósito é sempre a primeira etapa, antes de qualquer coleta.
]

=== 1.3 As demonstrações e o que as completa

O conjunto completo de demonstrações reúne:

- *balanço patrimonial* (#emph[balance sheet] ou #emph[statement of financial position]): recursos, obrigações e capital próprio em uma data;
- *demonstração do resultado abrangente* (#emph[statement of comprehensive income]): receitas, despesas e lucro do período, seguidos dos *outros resultados abrangentes* (#emph[other comprehensive income], OCI), que são ganhos e perdas levados direto ao patrimônio;
- *demonstração das mutações do patrimônio líquido* (#emph[statement of changes in equity]);
- *demonstração dos fluxos de caixa* (#emph[statement of cash flows]);
- *notas explicativas* (#emph[financial statement notes]).

As notas são parte integrante das demonstrações e, por isso, *são auditadas*. Nelas estão as políticas contábeis, as estimativas críticas e a abertura de saldos que o corpo das demonstrações mostra em uma linha: vencimento da dívida, composição do estoque, premissas de pensão, compromissos, contingências, transações com partes relacionadas e eventos subsequentes (#emph[subsequent events]), ocorridos depois do fechamento e antes da emissão.

#definicao("segmento operacional")[
  Componente da empresa que gera receitas e despesas, tem informação financeira separada e cujos resultados são revistos regularmente pelo principal tomador de decisões operacionais (#emph[chief operating decision maker]). Deve ser divulgado o segmento que represente ao menos 10% da receita, do resultado ou dos ativos do conjunto dos segmentos. A receita externa dos segmentos divulgados deve somar ao menos 75% da receita consolidada; se não somar, divulgam-se outros.
]

A nota por segmentos responde a uma pergunta que o consolidado oculta: de onde vem o lucro. Uma empresa com margem consolidada estável pode ter um negócio em ascensão compensando outro em queda.

*Informação suplementar* (#emph[supplementary information]) acompanha as demonstrações sem fazer parte delas. Reservas de petróleo e gás, dados operacionais e tabelas históricas são exemplos. Em geral, *não é auditada* no mesmo grau, e o próprio documento deve deixar isso claro.

O *relatório da administração* (#emph[management commentary] ou #emph[management's discussion and analysis], MD&A) explica, na voz dos gestores, a natureza do negócio, objetivos, riscos, resultados e indicadores usados na gestão. É valioso porque discute causas e perspectivas, incluindo tendências e incertezas conhecidas, liquidez e recursos de capital. Também é o texto mais sujeito a otimismo. O analista compara o que foi dito no ano anterior com o que aconteceu neste, e confronta a explicação com a aritmética das demonstrações.

=== 1.4 Reguladores, normatizadores e arquivamentos

Duas funções costumam ser confundidas. *Normatizadores* (#emph[standard setters]) redigem as normas contábeis: o IASB emite as IFRS e o FASB emite os US GAAP. São entidades privadas. *Reguladores* (#emph[regulatory authorities]) são órgãos de governo que reconhecem e fazem cumprir as normas: a SEC nos Estados Unidos, por exemplo. A IOSCO reúne reguladores de valores mobiliários de muitos países, busca padrões e cooperação entre eles, mas não é ela mesma um regulador com poder de punir empresas.

Nos Estados Unidos, os documentos ficam no sistema público EDGAR. Os mais citados são:

#table(columns: (auto, 1.6fr, 1.7fr),
  table.header([Formulário], [Conteúdo], [Detalhe útil]),
  [10‑K], [Relatório anual de empresa americana], [Demonstrações *auditadas*, MD&A, fatores de risco; prazo de 60, 75 ou 90 dias conforme o porte],
  [10‑Q], [Relatório trimestral], [Demonstrações *não auditadas*, revisadas pelo auditor; prazo de 40 ou 45 dias; não há 10‑Q do quarto trimestre],
  [8‑K], [Eventos relevantes correntes], [Aquisição, troca de auditor, saída de executivo, divulgação de resultados],
  [20‑F], [Relatório anual de emissor estrangeiro], [Aceita IFRS emitidas pelo IASB sem reconciliação para US GAAP],
  [6‑K], [Informações correntes do emissor estrangeiro], [Faz o papel do 8‑K e, na prática, traz os resultados intermediários],
  [DEF 14A], [Informativo da assembleia (#emph[proxy statement])], [Remuneração de executivos, conselho, conflitos de interesse, votações],
  [S-1 e F-1], [Registro de oferta de valores mobiliários], [Prospecto, uso dos recursos, riscos],
  [Forms 3, 4, 5], [Negociação por pessoas ligadas à empresa], [Compras e vendas de administradores e grandes acionistas],
)

O anual (10‑K) e o relatório ilustrado enviado aos acionistas não são o mesmo documento: o primeiro segue formato padronizado e costuma ser mais completo. Relatórios intermediários (#emph[interim reports]) atualizam o anual e, por não serem auditados, merecem um grau a mais de cautela.

#atencao[
  A frequência de divulgação não é igual no mundo. Muitos países exigem relatórios semestrais. Em maio de 2026, a SEC propôs permitir que companhias americanas optem por um relatório semestral (formulário 10‑S) em lugar dos trimestrais. No mesmo mês, propôs rever as categorias de porte que definem os prazos da tabela. São propostas, e cabe conferir se já houve decisão final. Para a prova, considere o 10‑Q como trimestral, salvo indicação do enunciado.
]

#mercado[
  Não cai na prova, mas ajuda a fixar. A CVM faz o papel de regulador, e o CPC elabora pronunciamentos alinhados às IFRS. O formulário de demonstrações financeiras padronizadas (DFP) corresponde ao 10‑K na parte contábil; as informações trimestrais (ITR), ao 10‑Q; o fato relevante, ao 8‑K; o formulário de referência reúne riscos, remuneração e governança, conteúdo que nos Estados Unidos se divide entre o 10‑K e o #emph[proxy statement].
]

=== 1.5 O relatório do auditor

O auditor independente examina as demonstrações e emite opinião sobre elas estarem apresentadas *adequadamente, em todos os aspectos relevantes* (#emph[fairly presented, in all material respects]), conforme a norma aplicável. A responsabilidade pelas demonstrações é da administração; a do auditor é a opinião. O trabalho usa amostragem e julgamento e oferece *segurança razoável* (#emph[reasonable assurance]), não garantia. Fraude com conluio pode passar.

#table(columns: (1.25fr, 1.7fr, 1.6fr),
  table.header([Opinião], [Quando é emitida], [Como ler]),
  [Sem ressalva (#emph[unqualified], #emph[unmodified] ou #emph[clean])], [Demonstrações adequadas nos aspectos relevantes], [Situação normal; não atesta que a empresa é boa],
  [Com ressalva (#emph[qualified])], [Problema relevante, mas restrito a um ponto; o texto usa "exceto por"], [Quantificar o efeito do ponto ressalvado],
  [Adversa (#emph[adverse])], [Distorção relevante *e generalizada*], [As demonstrações não servem como base],
  [Abstenção (#emph[disclaimer])], [O auditor não obteve evidência para opinar, com efeito possivelmente generalizado], [Ausência de opinião, geralmente por limitação de escopo],
)

O raciocínio tem duas perguntas. O problema é uma *distorção* conhecida ou uma *falta de evidência*? O efeito é restrito ou generalizado? Distorção restrita ou falta de evidência restrita levam à ressalva; distorção generalizada leva à opinião adversa; falta de evidência generalizada leva à abstenção.

O relatório também pode conter:

- *parágrafo de ênfase* (#emph[emphasis of matter]), que chama a atenção para algo já divulgado, sem modificar a opinião;
- *incerteza relevante sobre continuidade operacional* (#emph[going concern]), quando há dúvida sobre a capacidade de a empresa seguir operando; a opinião pode continuar sem ressalva se a divulgação for adequada;
- *principais assuntos de auditoria* (#emph[key audit matters], KAM), nas normas internacionais, ou *assuntos críticos de auditoria* (#emph[critical audit matters], CAM), nas normas americanas.

#definicao("KAM e CAM")[
  Os KAM são os assuntos que, no julgamento do auditor, foram os mais importantes na auditoria do período. Os CAM são assuntos comunicados ao comitê de auditoria, ligados a contas ou divulgações relevantes, que exigiram julgamento especialmente difícil, subjetivo ou complexo. Nenhum dos dois é ressalva: ambos mostram onde o risco de erro e o peso das estimativas são maiores.
]

Para o analista, um KAM é um mapa. Se ele trata do teste de recuperabilidade do ágio, a leitura seguinte é a nota do ágio, em busca das taxas de crescimento e de desconto usadas.

*Controles internos.* Nas companhias abertas americanas, a administração deve avaliar a eficácia dos controles internos sobre relatórios financeiros. Nas empresas de maior porte, o auditor também opina sobre esses controles. Uma *fraqueza material* (#emph[material weakness]) indica possibilidade razoável de que uma distorção relevante não seja evitada ou detectada a tempo, mesmo que a opinião sobre as demonstrações seja limpa.

#prova[
  Três pegadinhas recorrentes: opinião sem ressalva não é recomendação de investimento; KAM não é ressalva; e a abstenção não é "opinião negativa", e sim falta de opinião. Se o enunciado fala em erro relevante e generalizado, a resposta é #emph[adverse]\; se fala em impossibilidade de obter evidência, é #emph[disclaimer].
]

=== 1.6 Normas diferentes e normas que mudam

Empresas do mesmo setor podem reportar sob normas distintas. IFRS e US GAAP convergiram em receita (IFRS 15 e ASC 606) e em boa parte das combinações de negócios, mas restam diferenças que alteram índices:

#table(columns: (1.2fr, 1.7fr, 1.7fr),
  table.header([Tema], [IFRS], [US GAAP]),
  [Estoques], [LIFO proibido; reversão de perda permitida], [LIFO permitido; reversão proibida],
  [Imobilizado], [Custo ou reavaliação], [Somente custo],
  [Gastos com desenvolvimento], [Ativo, se atendidos os critérios], [Despesa, com regras próprias para software],
  [Perda por desvalorização de ativos de longa duração], [Reversível, exceto no ágio], [Não reversível para ativos em uso],
  [Juros e dividendos no fluxo de caixa], [Escolha de classificação (até a adoção do IFRS 18)], [Classificação fixa],
  [Arrendatário], [Um modelo], [Dois modelos: financeiro e operacional],
)

Diante dessas diferenças, o analista procura três coisas nas notas: a política adotada, os dados que permitem converter um critério em outro (a reserva LIFO é o melhor exemplo, no módulo 6) e o efeito nos índices que sustentam a conclusão. Quando não há dados para o ajuste, a conclusão deve ser enfraquecida, e não a dificuldade omitida.

As normas também mudam no tempo, e a mudança pode criar quebra em uma série histórica sem que nada tenha ocorrido no negócio. Quem acompanha uma empresa deve monitorar os sites do IASB e do FASB e ler, nas próprias demonstrações, a divulgação sobre normas emitidas e ainda não vigentes.

O caso atual é o *IFRS 18*, que substitui o IAS 1 para exercícios iniciados a partir de 1º de janeiro de 2027. A demonstração do resultado passa a ter cinco categorias (operacional, de investimento, de financiamento, tributos sobre o lucro e operações descontinuadas) e subtotais obrigatórios, entre eles o lucro operacional. A norma também exige nota auditada sobre *medidas de desempenho definidas pela administração* (#emph[management-defined performance measures], MPM), com reconciliação para o subtotal mais próximo previsto nas normas. Como o ano anterior é reapresentado, a comparação de 2027 com 2026 se mantém; já a comparação com séries mais antigas pede cuidado. O lucro líquido, em si, não muda.

=== 1.7 Fontes além dos relatórios periódicos

#table(columns: (1.2fr, 1.8fr, 1.7fr),
  table.header([Origem], [Exemplos], [Cuidado]),
  [Emissor], [Teleconferências, apresentações, comunicados à imprensa, visitas, conversas com a área de relações com investidores], [Viés favorável; medidas ajustadas; informação pode não ser auditada],
  [Pública de terceiros], [Estatísticas oficiais, associações setoriais, imprensa, documentos de concorrentes e fornecedores], [Data, metodologia e cobertura],
  [Privada de terceiros], [Relatórios de corretoras, bases pagas, agências de rating], [Conflitos de interesse, custo, premissas não explicitadas],
  [Pesquisa própria], [Entrevistas com clientes, visitas a lojas, testes de produto, contratação de pesquisas], [Custo, tamanho da amostra, risco de receber informação privilegiada],
)

Documentos de empresas vizinhas são subestimados. O relatório de um fornecedor pode revelar a queda de pedidos do cliente antes do próprio cliente. A pesquisa própria oferece a informação mais específica, mas é a mais cara, e pode levar o analista a tocar em *informação relevante não pública* (#emph[material nonpublic information]), cujo uso é vedado, como mostra a apostila de Ética.

#resumo[
  - A análise parte de uma decisão; a pergunta define o trabalho.
  - As etapas são propósito, coleta, processamento, interpretação, conclusão com comunicação e acompanhamento.
  - Índices, ajustes e base comum pertencem ao processamento; o significado deles pertence à interpretação.
  - Notas explicativas são auditadas; informação suplementar e MD&A em geral não recebem a mesma opinião.
  - O 10‑K é anual e auditado; o 10‑Q é trimestral e apenas revisado; o 20‑F é o anual do emissor estrangeiro.
  - IASB e FASB escrevem normas; reguladores as fazem cumprir; a IOSCO coordena reguladores.
  - Ressalva é problema restrito; opinião adversa é distorção generalizada; abstenção é falta de evidência generalizada.
  - KAM e CAM indicam áreas de maior julgamento e não modificam a opinião.
  - Diferenças e mudanças de norma exigem ajuste ou, na falta de dados, cautela na conclusão.
]

#questoes((
  (q: [Uma analista reclassifica arrendamentos e calcula índices para tornar duas empresas comparáveis. Essa atividade pertence, mais provavelmente, à etapa de:],
   a: [coleta de dados.], b: [processamento de dados.], c: [conclusão e comunicação.], r: "B",
   e: [Ajustes e índices transformam dados já coletados, o que caracteriza o processamento. A alternativa A trata da obtenção dos dados brutos. A alternativa C vem depois da interpretação, quando se redige a recomendação.]),
  (q: [Um gestor precisa saber qual será o formato, o prazo e o público do relatório antes de pedir dados. Ele está na etapa de:],
   a: [definição de propósito e contexto.], b: [acompanhamento.], c: [análise e interpretação.], r: "A",
   e: [Formato, prazo, recursos e público são definidos na primeira etapa. O acompanhamento (B) ocorre após a conclusão. A interpretação (C) depende de dados que ainda não foram coletados.]),
  (q: [O auditor conclui que as demonstrações contêm distorções relevantes e generalizadas. A opinião mais adequada é:],
   a: [com ressalva.], b: [abstenção.], c: [adversa.], r: "C",
   e: [Distorção relevante e generalizada leva à opinião adversa. A ressalva (A) cabe quando o efeito é relevante, mas restrito. A abstenção (B) decorre de falta de evidência, e não de distorção identificada.]),
  (q: [O relatório do auditor traz um principal assunto de auditoria sobre a mensuração do ágio. A leitura mais adequada é que:],
   a: [a opinião sobre as demonstrações foi modificada.],
   b: [o ágio está superavaliado e deve ser baixado.],
   c: [o tema exigiu atenção significativa do auditor.], r: "C",
   e: [KAM aponta os assuntos de maior importância na auditoria. Ele não modifica a opinião, o que elimina A, nem afirma que há erro na conta, o que elimina B.]),
  (q: [Em relação às notas explicativas e à informação suplementar, é mais provável que:],
   a: [as notas sejam auditadas e a informação suplementar não.],
   b: [as duas sejam auditadas.],
   c: [a informação suplementar seja auditada e as notas não.], r: "A",
   e: [As notas integram as demonstrações e estão cobertas pela opinião do auditor. A informação suplementar acompanha o conjunto e em geral não tem a mesma cobertura. As alternativas B e C erram ao estender ou inverter essa cobertura.]),
  (q: [Um emissor brasileiro com ações negociadas em Nova York e demonstrações em IFRS emitidas pelo IASB arquiva seu relatório anual na SEC. O documento mais provável e a exigência de reconciliação são:],
   a: [10‑K, com reconciliação para US GAAP.],
   b: [20‑F, sem reconciliação para US GAAP.],
   c: [20‑F, com reconciliação para US GAAP.], r: "B",
   e: [O emissor estrangeiro usa o 20‑F, e a SEC aceita IFRS emitidas pelo IASB sem reconciliação. O 10‑K (A) é o formulário das empresas americanas. A alternativa C acerta o formulário, mas exige uma reconciliação que só se aplica a quem usa outra norma local.]),
  (q: [Qual órgão tem como função principal emitir normas contábeis, e não fiscalizar seu cumprimento?],
   a: [FASB.], b: [SEC.], c: [IOSCO.], r: "A",
   e: [O FASB é o normatizador dos US GAAP. A SEC (B) é reguladora e fiscaliza companhias abertas. A IOSCO (C) reúne reguladores e estabelece princípios de cooperação, sem emitir normas contábeis.]),
  (q: [Uma empresa mostra, no MD&A, um lucro ajustado bem superior ao lucro contábil. A primeira providência mais adequada do analista é:],
   a: [descartar o MD&A por não ser auditado.],
   b: [usar a medida ajustada, por excluir eventos passageiros.],
   c: [examinar a reconciliação e julgar se os itens excluídos se repetem.], r: "C",
   e: [A reconciliação mostra o que foi retirado, e a repetição dos itens ao longo dos anos indica se a exclusão se justifica. Descartar o texto (A) desperdiça informação sobre causas e riscos. Aceitar a medida (B) transfere o julgamento à administração.]),
  (q: [Um segmento representa 6% da receita, 7% do resultado e 12% dos ativos do conjunto dos segmentos. A empresa:],
   a: [não precisa divulgá-lo, pois a receita está abaixo de 10%.],
   b: [deve divulgá-lo, pois basta atingir um dos testes de 10%.],
   c: [não precisa divulgá-lo, pois a média dos três testes está abaixo de 10%.], r: "B",
   e: [Os testes são alternativos: 12% dos ativos já bastam. A alternativa A considera apenas a receita. A alternativa C usa uma média que a norma não prevê.]),
))
