#import "estilo.typ": *

= Parte VI --- Infraestrutura, Regulação e Tributação

#atencao[
  #strong[Data de referência.] Os capítulos 19 e 20 descrevem normas e alíquotas segundo informações consultadas em dezembro de 2026, em parte nos textos legais consolidados (Câmara dos Deputados e CVM), citados por artigo, e em parte em fontes secundárias (notícias, informativos de escritórios e de instituições de mercado). A regulação e a tributação mudaram várias vezes entre 2023 e 2026, e há projetos em tramitação. Use os capítulos para entender #emph[mecanismos e lógica], e confirme a regra vigente nas fontes oficiais antes de qualquer decisão.
]

== Capítulo 18 --- Operações de investimento: custódia, liquidação e conciliação
#objetivos[
  - Descrever o ciclo de uma operação, a entrega contra pagamento e a compensação multilateral.
  - Tratar eventos corporativos, cotas de fundos e conciliação.
  - Identificar controles e riscos operacionais.
]


=== 18.1 O ciclo de vida de uma operação

Uma operação com valores mobiliários atravessa etapas encadeadas, e cada uma tem riscos distintos.

#table(
  columns: (1fr, 1.6fr, 1.4fr),
  table.header([Etapa], [O que acontece], [Risco principal]),
  [Pré-negociação], [Cadastro do cliente, limites, verificação de adequação e de saldo, roteamento de ordens.], [Operacional e regulatório (cadastro incompleto, ordem sem limite).],
  [Negociação], [A ordem é executada e casada com a contraparte no livro de ofertas.], [Mercado (preço de execução), erro de digitação (#emph[fat finger]).],
  [Confirmação e alocação], [Conferência das condições com a contraparte; rateio entre contas ou fundos.], [Operacional (alocação indevida, rateio injusto).],
  [Compensação], [Apuração das obrigações líquidas de cada participante.], [Crédito e liquidez.],
  [Liquidação], [Entrega do ativo contra pagamento do valor financeiro.], [Principal e liquidez (falha de entrega ou de pagamento).],
  [Custódia e serviços de ativos], [Guarda, registro de titularidade, processamento de eventos corporativos.], [Operacional e legal (titularidade).],
)

#strong[Liquidação.] No mercado de ações brasileiro, o ciclo padrão de liquidação é de dois dias úteis após o negócio (D+2). A B3 anunciou, em 2025, um projeto para reduzir o ciclo para D+1, com previsão de entrada em vigor em fevereiro de 2028, segundo o comunicado da B3 de 5 de setembro de 2025 (verifique o cronograma). Títulos públicos federais liquidam, em geral, no mesmo dia (D+0) ou no dia seguinte, no sistema de custódia do Banco Central (Selic), e a liquidação do lado financeiro ocorre em moeda de banco central, em sistemas de transferência de reservas. Quanto menor o ciclo, menor o #emph[risco de exposição] ao longo do intervalo, mas maior a pressão operacional sobre os participantes (por exemplo, para mercados em fusos horários diferentes ou para operações de câmbio associadas).

#strong[Entrega contra pagamento (DvP).] O princípio de DvP garante que a entrega do ativo só ocorra se o pagamento ocorrer, e vice-versa, eliminando o #emph[risco de principal] (entregar sem receber). Classificam-se três modelos: (1) liquidação bruta dos dois lados, operação por operação; (2) ativos liquidados brutos e dinheiro líquido; e (3) ativos e dinheiro líquidos. O risco de principal em câmbio (o caso do Banco Herstatt, em 1974, que recebeu os marcos das contrapartes e foi fechado no mesmo dia, antes de lhes entregar os dólares em Nova York) motivou os sistemas de liquidação simultânea.

#strong[Contraparte central e compensação multilateral.] Na compensação com contraparte central (CCP), cada negócio é #emph[novado]: a CCP torna-se vendedora para o comprador e compradora para o vendedor, de modo que cada participante tem uma única contraparte, solvente e regulada. A CCP gerencia o risco de inadimplência de um participante por camadas: margens de cada participante, contribuições a um fundo mutualizado e capital próprio da CCP. A regulação internacional das infraestruturas do mercado financeiro baseia-se nos Princípios do CPMI-IOSCO (2012).

#exemplo("ganho de liquidez com compensação multilateral")[
  Três participantes têm obrigações brutas: A deve 100 a B; B deve 80 a C; C deve 60 a A; B deve 20 a A. O total bruto a liquidar é $100 + 80 + 60 + 20 = 260$. Líquido por participante: A paga $100 - 60 - 20 = 20$; B, nada ($+100 - 80 - 20 = 0$); C recebe $80 - 60 = 20$. A liquidação líquida exige apenas 20 de caixa para liquidar obrigações de 260, uma redução de 92%. A compensação é a razão pela qual os sistemas de pagamentos operam com muito menos liquidez do que o volume bruto negociado.
]

#strong[Margens.] A CCP exige margem inicial, calculada como o quantil de perdas durante o #emph[período de liquidação] da posição de um participante inadimplente, e margem de variação, paga diariamente conforme o preço da posição se move (marcação a mercado diária). Para uma posição de R\$ 1.000.000, com volatilidade diária de 1,2% e liquidação em 2 dias, uma margem de 99% (normal) é $"2,326" times "1,2%" times sqrt(2) times "1.000.000" approx$ R\$ 39.479. Na prática, modelos de margem incluem testes de estresse e correlações entre ativos (a B3 usa um modelo próprio de risco para calcular as garantias; consulte a documentação vigente).

#fig("fig27_ciclo", [Etapas do ciclo de uma operação com valores mobiliários.])

#fig("fig28_netting", [Compensação multilateral: obrigações brutas de 260 reduzem-se a uma posição líquida de 20 (exemplo do texto).])

=== 18.2 Posições, movimentações e eventos corporativos

A relação contábil básica é $"Posição"_t = "Posição"_(t-1) + sum "Movimentações"_t$, em que movimentações incluem negócios, aportes, resgates, amortizações e eventos. Os #strong[eventos corporativos] alteram a quantidade ou o valor dos ativos e exigem processamento correto: dividendos e juros sobre capital próprio, bonificações, desdobramentos (#emph[splits]), grupamentos, subscrições, fusões e incorporações. Cada evento tem três datas relevantes: a #emph[data com] (último dia em que a ação é negociada com direito ao provento), a #emph[data ex] (primeiro dia sem o direito) e a #emph[data de pagamento].

#exemplo("desdobramento e provento")[
  Uma carteira tem 100 ações compradas a R\$ 20 e 100 a R\$ 24: preço médio de R\$ 22 e custo total de R\$ 4.400. Um desdobramento de 1 para 2 gera 400 ações e leva o preço médio a R\$ 11; o custo total e o valor da posição não mudam. Se uma ação cotada a R\$ 20 paga R\$ 1 de dividendo, espera-se que na data ex o preço caia para cerca de R\$ 19, pois o valor foi transferido ao acionista; um retorno medido apenas pela variação de preço, sem o provento, subestima o retorno total.
]

Erros de eventos corporativos são fonte frequente de quebras: um desdobramento não processado faz a posição aparecer pela metade, e um dividendo não registrado distorce o caixa e a rentabilidade.

=== 18.3 Custódia

A #strong[custódia] compreende a guarda (hoje escritural), o registro de titularidade, a liquidação das operações e o processamento de eventos. A titularidade pode ser mantida em conta individualizada do investidor, no depositário central, ou em conta global (#emph[omnibus]) do custodiante, que a mantém em nome de vários clientes, com controles internos de segregação. A segregação patrimonial (os ativos do cliente não se confundem com os da instituição) é a proteção essencial em caso de insolvência do custodiante. Cada ativo é identificado por códigos como o #emph[ISIN] e, para fundos, o CNPJ, que são a base da conciliação.

A #emph[cadeia de custódia] de uma carteira internacional é mais longa (custodiante global, subcustodiante local, depositário central), e cada elo é uma fonte potencial de atraso e de divergência de informação.

=== 18.4 Fundos: patrimônio, cota e prazos

O patrimônio líquido de um fundo é $"PL" = "ativos" - "passivos"$, com os ativos marcados a mercado e os passivos incluindo provisões de taxas. O valor da cota é $"cota"_t = "PL"_t / N_t$, com $N_t$ o número de cotas. Um investidor que aplica $A$ recebe $A / "cota"_t$ cotas, e o retorno da cota no período é a variação percentual do valor da cota (líquida de taxa de administração e, quando houver, de performance).

#exemplo("cota, aplicação e taxa")[
  PL de R\$ 10.000.000 e 8.000.000 de cotas: cota de R\$ 1,25. Uma aplicação de R\$ 50.000 compra 40.000 cotas. Com taxa de administração de 1% ao ano, a provisão diária (base de 252 dias úteis) é $"1,01"^(1/252) - 1 approx "0,00395%"$ do PL ao dia útil. Se um título da carteira cai 2% e representa 40% do PL, a cota cai 0,8% no dia (efeito da marcação a mercado).
]

#strong[Cotização e liquidação.] O regulamento define o prazo de #emph[conversão] (a data cuja cota se usa para converter aplicação ou resgate em cotas: D+0, D+1 ou posterior) e o de #emph[liquidação financeira]. Resgate com conversão em D+30 e pagamento em D+32 significa que o investidor fica exposto ao fundo por trinta dias sem saber o valor que receberá. Esses prazos são um instrumento de #emph[gestão de liquidez]: fundos com ativos pouco líquidos têm prazos longos, para evitar o descasamento entre prazo de resgate e liquidez dos ativos (Capítulo 15). Desconhecer os prazos é fonte comum de erro em projeções de caixa.

=== 18.5 Conciliação e controles

A #strong[conciliação] compara duas ou mais fontes independentes da mesma informação: base interna, extrato do custodiante, relatório do administrador e extrato bancário. Estruturam-se #strong[conciliações triplas] em fundos (gestor, administrador e custodiante). Um processo robusto:

+ Extrair as bases com a mesma data de corte.
+ Padronizar identificadores (ISIN, CNPJ, código de negociação).
+ Comparar quantidade e valor, com tolerância definida.
+ Classificar as quebras: de #emph[timing] (operação em liquidação), de preço, de quantidade, de evento não registrado, de cadastro.
+ Corrigir na #emph[origem], registrar a causa e o prazo de resolução, e acompanhar o envelhecimento (#emph[aging]) das pendências.

Indicadores de qualidade: taxa de quebras (quebras sobre posições conciliadas), tempo médio de resolução, percentual de operações processadas sem intervenção manual (#emph[straight-through processing]) e idade da quebra mais antiga. Por exemplo, o sistema interno registra 500 ações de VALE3 e o custodiante, 480: a diferença de 20 ações é uma quebra, cuja causa pode ser um evento corporativo não processado, uma operação em liquidação ou um erro de cadastro.

#strong[Controles-chave.] #emph[Segregação de funções] (quem executa não aprova nem concilia); #emph[dupla conferência] (#emph[maker-checker], ou "quatro olhos"); controle de acesso e de mudanças em sistemas e planilhas (planilhas críticas operadas por usuários, o risco de #emph[end-user computing], merecem versionamento e revisão); trilha de auditoria; reconciliação automática; e documentação de processos. Relatórios de controles internos auditados por terceiros (por exemplo, no padrão ISAE 3402) são usados por clientes e administradores para avaliar prestadores de serviço.

=== 18.6 Risco operacional

O risco operacional é a perda decorrente de falha ou inadequação de processos, pessoas e sistemas, ou de eventos externos. O Comitê de Basileia o classifica em sete categorias: fraude interna, fraude externa, práticas trabalhistas e segurança, clientes, produtos e práticas de negócio, danos a ativos físicos, interrupção de negócios e falhas de sistemas, e execução, entrega e gestão de processos.

Casos históricos ilustram a importância dos controles:

- *Barings (1995)*: um operador responsável por registrar e liquidar suas próprias operações ocultou perdas em uma conta de erros; a falta de segregação de funções levou à falência do banco centenário, com perdas de cerca de 827 milhões de libras.
- *Société Générale (2008)*: um operador de arbitragem burlou controles com operações fictícias, gerando perdas de cerca de 4,9 bilhões de euros.
- *Knight Capital (2012)*: um erro de implantação de software enviou ordens indevidas ao mercado por cerca de 45 minutos, com perda realizada de cerca de 440 milhões de dólares segundo a empresa (a SEC fala em mais de 460 milhões), o que quase levou a firma à falência.

Em comum, estão falhas de segregação, de monitoramento e de controle de mudanças, e não de modelagem de preços.

#strong[Continuidade e segurança da informação.] Planos de continuidade de negócios e de recuperação de desastres definem o tempo máximo tolerável de indisponibilidade (#emph[RTO]) e a perda máxima aceitável de dados (#emph[RPO]). A proteção de dados pessoais de clientes é disciplinada pela Lei Geral de Proteção de Dados (Lei 13.709/2018), e instituições reguladas estão sujeitas a políticas de segurança cibernética definidas por seus reguladores.

#atencao[
  Automatizar um processo com erro apenas acelera o erro. Antes de automatizar, mapeie o processo, defina controles e testes e mantenha a revisão humana sobre exceções. Ferramentas de inteligência artificial devem ser tratadas como modelos: validação, controle de versão, limites de uso e responsabilidade clara por decisão.
]

=== 18.7 Falhas de liquidação e empréstimo de ativos

Uma #strong[falha de liquidação] ocorre quando uma das partes não entrega o ativo ou o pagamento na data. Os efeitos incluem multas, custo de recompra (#emph[buy-in]) e reposição de posições. O #strong[empréstimo de ativos] (por exemplo, o aluguel de ações em câmara de compensação) permite a venda a descoberto e ameniza falhas, remunerando o doador por uma taxa e exigindo garantias; também é fonte de risco de contraparte e de risco de liquidez das garantias.

#resumo[
  Uma operação percorre negociação, compensação, liquidação e custódia, com riscos próprios. A entrega contra pagamento elimina o risco de principal, a contraparte central reduz o risco de contraparte e a compensação multilateral economiza liquidez (92% no exemplo). Eventos corporativos, cotização de fundos e conciliação independente são as principais fontes de erro operacional, e controles de segregação, dupla conferência e trilha de auditoria as principais defesas. Os grandes episódios de perda operacional decorreram mais de falhas de controle do que de risco de mercado.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Confundir negociação com liquidação: o negócio está fechado, mas a entrega e o pagamento ocorrem depois, com risco de contraparte.
  - Tratar a conciliação como formalidade: é o controle que detecta erros e fraudes antes que virem perdas.
  - Confundir custódia com propriedade: o custodiante guarda os ativos, que seguem pertencendo ao investidor.
]

#exercicios[
  + Explique por que a entrega contra pagamento elimina o risco de principal, e por que isso não elimina o risco de liquidez.
  + Quatro participantes têm as obrigações: A deve 50 a B; B deve 30 a C; C deve 40 a A; D deve 20 a A; C deve 10 a D. Calcule o total bruto, o líquido por participante e a economia de liquidez.
  + Calcule a margem inicial de 99% de uma posição de R\$ 2.000.000, com volatilidade diária de 1,5% e liquidação em 3 dias.
  + Uma carteira compra 200 ações a R\$ 30 e 100 a R\$ 36. Calcule o preço médio. Após um grupamento de 5 para 1, qual o novo preço médio e a nova quantidade?
  + Um fundo tem PL de R\$ 36.000.000 e 24.000.000 de cotas. Calcule o valor da cota e o número de cotas recebidas em uma aplicação de R\$ 90.000.
  + Qual a diferença entre prazo de conversão e prazo de liquidação financeira? Por que o resgate com conversão em D+30 expõe o cotista a risco?
  + Descreva, em cinco passos, um processo de conciliação entre sistema interno e custodiante, e três causas de quebra.
  + Por que o caso Barings é, em essência, uma falha de segregação de funções?
  + Dê dois indicadores de qualidade da conciliação e explique o que cada um mede.
  + Por que a redução do ciclo de liquidação de D+2 para D+1 diminui o risco de contraparte, mas aumenta a pressão operacional?
]

== Capítulo 19 --- Regulação, suitability e prevenção à lavagem de dinheiro
#objetivos[
  - Explicar a lógica da regulação e os deveres dos agentes do mercado.
  - Aplicar suitability e os pilares de PLD/FTP, incluindo a taxa-base dos alertas.
  - Reconhecer informação privilegiada, manipulação e a governança de compliance.
]


=== 19.1 Por que regular o mercado financeiro

A regulação de mercado de capitais justifica-se por falhas de mercado (Capítulo 1):

- *Assimetria de informação*: o emissor e o intermediário sabem mais que o investidor. A resposta é a exigência de divulgação (#emph[disclosure]) e de conduta.
- *Externalidades e risco sistêmico*: a falência de uma instituição pode contagiar outras (Capítulo 18). A resposta é a regulação prudencial (capital, liquidez) e a das infraestruturas de mercado.
- *Conflitos de interesse*: o intermediário remunerado por produto não é neutro. A resposta são deveres fiduciários, de adequação e de melhor execução.
- *Investidores com capacidade limitada de avaliação*: a proteção ao investidor de varejo, com regimes diferentes para investidores profissionais.
- *Poder de mercado e integridade*: combate a manipulação, uso de informação privilegiada e abuso.

Há custos: a regulação aumenta custos de conformidade, pode reduzir a inovação e criar #emph[risco moral] (a garantia de depósitos incentiva a tomada de risco). A regulação ótima equilibra benefícios e custos, e as respostas institucionais variam entre #emph[regras] (precisas, fáceis de verificar, mas fáceis de contornar) e #emph[princípios] (flexíveis, mas dependentes de julgamento), entre #emph[regulação estatal] e #emph[autorregulação] (no Brasil, entidades como a Anbima e a B3, por meio de sua supervisão de mercados, complementam a ação da CVM), e entre #emph[regulação por instituição] e #emph[por atividade].

=== 19.2 O arcabouço brasileiro

A estrutura do Sistema Financeiro Nacional (Capítulo 2) distribui competências: o Conselho Monetário Nacional e o Banco Central fixam e supervisionam regras prudenciais e monetárias; a Comissão de Valores Mobiliários (CVM) regula e fiscaliza o mercado de valores mobiliários, as companhias abertas, os fundos e os intermediários, nos termos da Lei 6.385/1976; a Lei 6.404/1976 disciplina as sociedades por ações. Entre as normas da CVM mais relevantes para quem atua com investimentos, estão (verifique a versão vigente de cada uma):

#table(
  columns: (auto, 1fr),
  table.header([Norma], [Assunto]),
  [Resolução CVM 21], [Administração de carteiras de valores mobiliários (gestores e administradores fiduciários).],
  [Resolução CVM 19], [Consultoria de valores mobiliários.],
  [Resolução CVM 30], [Adequação de produtos, serviços e operações ao perfil do cliente (suitability) e classificação de investidores.],
  [Resolução CVM 35], [Intermediação de operações com valores mobiliários em mercados regulamentados (normas e procedimentos de conduta).],
  [Resolução CVM 50], [Prevenção à lavagem de dinheiro, ao financiamento do terrorismo e à proliferação de armas de destruição em massa (PLD/FTP).],
  [Resolução CVM 160], [Ofertas públicas de distribuição de valores mobiliários.],
  [Resolução CVM 175], [Fundos de investimento (estrutura de classes e subclasses, prestadores de serviços essenciais, regras gerais e anexos por tipo de fundo).],
)

Em julho de 2026, a CVM alterou pontualmente a Resolução 50 (Resolução CVM 245), para reforçar a diligência sobre investidores não residentes ligados a jurisdições de alto risco. A CVM também tem na agenda regulatória projetos de revisão mais ampla da norma. O exemplo ilustra que as normas são vivas.

Outras fontes: Lei 9.613/1998 (crime de lavagem de dinheiro e deveres dos setores obrigados); Lei 13.260/2016 (terrorismo); Lei 13.810/2019 (cumprimento de sanções do Conselho de Segurança da ONU e indisponibilidade de ativos); Lei 13.709/2018 (proteção de dados); e códigos de autorregulação e melhores práticas da Anbima.

=== 19.3 Quem é quem: papéis e deveres

Papéis com deveres distintos:

#table(
  columns: (auto, 1fr, 1fr),
  table.header([Papel], [Atividade], [Natureza do dever]),
  [Gestor de recursos], [Decide a composição da carteira de fundos e mandatos.], [Dever fiduciário: lealdade e diligência perante os cotistas; política de investimento e de risco.],
  [Administrador fiduciário], [Responde pela constituição, funcionamento e conformidade do fundo; fiscaliza prestadores.], [Fiduciário e de controle (marcação, enquadramento, divulgação).],
  [Custodiante], [Guarda e processa eventos (Capítulo 18).], [Segregação e conciliação.],
  [Distribuidor], [Oferece produtos e recebe pela distribuição.], [Adequação (suitability) e informação; sujeito a conflitos de remuneração.],
  [Consultor], [Recomenda sem intermediar a negociação; remunerado pelo cliente.], [Dever fiduciário e independência; vedações à remuneração por terceiros.],
  [Assessor de investimento], [Atua em nome de uma corretora, vinculado a ela.], [Conduta e adequação; sujeito às regras de seu intermediário.],
)

A distinção mais relevante para o cliente é entre a #strong[recomendação fiduciária] (deve colocar o interesse do cliente em primeiro lugar) e a #strong[venda de produto] (deve apenas ser adequada ao perfil).

=== 19.4 Suitability: adequação ao perfil

O dever de #strong[adequação] (suitability) obriga o intermediário a verificar se produto, serviço ou operação é compatível com os objetivos de investimento, a situação financeira e o conhecimento do cliente. O processo, segundo a lógica da Resolução CVM 30, tem quatro componentes:

+ *Perfil do investidor*: questionário sobre objetivos (horizonte, tolerância a risco, finalidade), situação financeira (patrimônio, renda, necessidade de liquidez) e conhecimento e experiência com produtos. O perfil deve ser mantido atualizado segundo a periodicidade do cadastro prevista na norma de PLD, com intervalo máximo de 5 anos (art. 9º, I), e as categorias de valores mobiliários devem ser reanalisadas e reclassificadas em intervalos não superiores a 24 meses (art. 9º, II); além disso, o perfil deve ser revisto quando houver mudança relevante.
+ *Classificação dos produtos*: por risco de mercado, de crédito e de liquidez, complexidade, custos e existência de garantias.
+ *Verificação de adequação*: a recomendação ou a execução só prossegue se produto e perfil forem compatíveis.
+ *Alerta e registro*: se o cliente insistir em operação incompatível, a instituição deve alertar formalmente, documentar a ciência e a decisão, e manter registros por período mínimo.

#strong[Categorias de investidores.] A norma distingue investidores de #emph[varejo], #emph[qualificados] e #emph[profissionais], com base em patrimônio financeiro (nos arts. 11 e 12, com limites de R\$ 10 milhões para profissional e de R\$ 1 milhão para qualificado, ambos em investimentos financeiros e atestados por escrito pelo investidor, além de outras hipóteses, como certificações), e prevê que produtos mais complexos, ofertas com dispensa de registro e alguns fundos sejam reservados a categorias mais sofisticadas. Para investidores profissionais, o dever de adequação é afastado ou reduzido. A lógica econômica é a de que quem tem mais capacidade de avaliar e de absorver perdas precisa de menos proteção, ao custo de menor acesso para os de varejo.

#strong[Limites do suitability.] (i) Questionários captam mal a #emph[disposição] ao risco, pois a resposta muda com o ciclo de mercado e com o enquadramento das perguntas (Capítulo 11); (ii) a classificação de produtos é mecânica e pode confundir risco de volatilidade com risco de perda permanente; (iii) um cumprimento formal pode gerar proteção jurídica ao intermediário, sem proteger o cliente; (iv) o perfil não equivale a um plano financeiro. Por isso, o dever de adequação é uma condição mínima, e não a substituição de um processo de planejamento (Capítulo 17).

#strong[Conflitos de interesse e melhor execução.] O intermediário deve identificar, divulgar e gerir conflitos: remuneração por produto, #emph[rebates] de gestores a distribuidores, recomendação de produtos próprios, e alocação de oportunidades entre contas. A #emph[melhor execução] exige que a ordem do cliente seja executada nas melhores condições disponíveis, e o #emph[rateio] de operações entre contas deve ser feito por critérios predefinidos e equitativos, para evitar que o gestor favoreça contas preferidas ao alocar ganhos e perdas após a operação. A prática de #emph[front running] (negociar à frente das ordens de clientes com base na informação delas) é vedada.

=== 19.5 Prevenção à lavagem de dinheiro e ao financiamento do terrorismo

#definicao("lavagem de dinheiro")[
  Processo de dissimular a origem de recursos ilícitos para que pareçam legítimos. O modelo de três fases é: #strong[colocação] (introdução dos recursos no sistema financeiro), #strong[ocultação] ou #emph[layering] (camadas de operações que dificultam o rastreio) e #strong[integração] (retorno à economia com aparência legal). No #strong[financiamento do terrorismo], a origem pode ser lícita; o ilícito é o destino.
]

O programa de PLD/FTP, que a Resolução CVM 50 exige das instituições reguladas, apoia-se em pilares que se reforçam:

- *Governança*: política aprovada pela alta administração, diretor responsável e estrutura independente.
- *Abordagem baseada em risco*: avaliação interna de risco da instituição (clientes, produtos e serviços, canais, países) e diligência proporcional ao risco.
- *Conheça seu cliente (KYC)*: identificação e qualificação, inclusive a do #emph[beneficiário final] (a pessoa natural que, em última instância, possui, controla ou influencia significativamente o cliente; pela Resolução CVM 50, há influência significativa, entre outros casos, quando a pessoa é titular de mais de 25% do capital da pessoa jurídica ou do patrimônio líquido do fundo), a origem dos recursos e a condição de pessoa exposta politicamente (PEP), que exige diligência reforçada. A conformidade se estende a funcionários, parceiros e fornecedores.
- *Monitoramento*: análise de operações atípicas, a partir de regras e cenários.
- *Comunicação*: operações suspeitas devem ser comunicadas à unidade de inteligência financeira (COAF) no prazo de 24 horas contadas da conclusão da análise que caracterizou a suspeição (art. 22, § 3º), sem dar ciência ao cliente (vedação do #emph[tipping off]). Boa-fé não elimina o dever de comunicação, e a comunicação de boa-fé não gera responsabilidade para o comunicante.
- *Sanções*: verificação de listas de sanções e cumprimento imediato de ordens de indisponibilidade de ativos.
- *Guarda de registros*: manutenção de cadastros e registros pelo prazo regulamentar (a Resolução CVM 50, art. 26, exige guarda à disposição da CVM por no mínimo cinco anos; o cadastro dos clientes ativos deve ser atualizado em intervalo máximo de cinco anos).

#exemplo("classificação de risco do cliente (ilustrativa)")[
  Um modelo simples atribui pontos a fatores: PEP (3), residência em jurisdição de alto risco (3), atividade intensiva em dinheiro (2), estrutura societária complexa com intermediários (2), origem de recursos não documentada (3), canal sem contato presencial (1). Somando: até 3, risco baixo (diligência simplificada); de 4 a 6, médio; 7 ou mais, alto (diligência reforçada, aprovação da alta administração, monitoramento intensificado). Um cliente com PEP (3) e estrutura complexa (2) e canal remoto (1) soma 6, risco médio, mas o acréscimo de uma origem de recursos não documentada o levaria a 9, risco alto. Modelos reais são calibrados e testados, mas a lógica é a mesma.
]

#strong[Sinais de alerta típicos.] Movimentação incompatível com a capacidade financeira do cliente; fracionamento de depósitos ou de operações para evitar limites (#emph[structuring] ou #emph[smurfing]); transferências sucessivas entre contas sem justificativa econômica; resistência em fornecer informações; uso de terceiros ou de empresas de fachada; operações com preços muito diferentes do mercado (por exemplo, compra e venda do mesmo ativo entre partes ligadas, em condições que transferem valor); aplicações seguidas de resgate rápido sem motivo, e mudança súbita de perfil de comportamento.

#strong[A matemática dos alertas: taxa-base e falsos positivos.] Suponha que 0,1% dos clientes realizem operações suspeitas, e que um sistema de monitoramento detecte 90% delas (sensibilidade) e gere alerta falso para 5% dos clientes regulares. A probabilidade de que um alerta corresponda a uma operação de fato suspeita é, pelo teorema de Bayes,
$ P("suspeita" | "alerta") = ("0,90" times "0,001") / ("0,90" times "0,001" + "0,05" times "0,999") approx "1,77%". $
Mais de 98% dos alertas são falsos, o que exige recursos de análise elevados. Isso mostra, de um lado, a necessidade de #emph[calibrar] regras para melhorar a precisão e, de outro, que um baixo percentual de acerto não indica falha do sistema, mas a consequência de eventos raros. Reduzir falsos positivos sem perder sensibilidade é o principal desafio, e o uso de modelos estatísticos e de aprendizado de máquina deve ser acompanhado por validação.

#atencao[
  Comunicar ao COAF não é acusar: é cumprir o dever legal de reportar indícios, sem avisar o cliente. Do outro lado, a #emph[abordagem excessivamente defensiva] (#emph[de-risking]: encerrar relações com categorias inteiras de clientes) tem custo de exclusão financeira, e a proporcionalidade ao risco é parte do desenho.
]

#fig("fig29_alertas", [Alertas de PLD no exemplo de 100.000 clientes (0,1% suspeitos, sensibilidade de 90% e 5% de falsos positivos): precisão de 1,77%.])

=== 19.6 Informação privilegiada, manipulação e a microestrutura

#strong[Uso de informação privilegiada.] Negociar com base em informação relevante, ainda não divulgada, obtida em razão de função ou relação com o emissor (#emph[insider trading]) é infração administrativa e crime no Brasil (Lei 6.385/1976, art. 27-D: reclusão de 1 a 5 anos e multa de até três vezes a vantagem ilícita obtida), assim como a manipulação de mercado (art. 27-C: reclusão de 1 a 8 anos e multa de até três vezes a vantagem), que cria condições artificiais de demanda, oferta ou preço. As formas de manipulação incluem #emph[spoofing] (ordens enviadas e canceladas para induzir movimento de preços), #emph[painting the tape] e esquemas de inflar preço e vender (#emph[pump and dump]). A lei societária impõe aos administradores dever de lealdade e de sigilo.

#strong[Por que a informação privilegiada é custosa para o mercado.] O modelo de #strong[Glosten e Milgrom (1985)] mostra que um formador de mercado, que não sabe se a contraparte é informada, protege-se com o #emph[spread]. Suponha um ativo que vale 90 ou 110, com igual probabilidade; uma fração $mu$ dos negociadores é informada (compra se o valor é 110 e vende se é 90) e os demais negociam aleatoriamente, comprando ou vendendo com igual chance.

#exemplo("spread como compensação por seleção adversa")[
  Com $mu = "20%"$: $P("compra" | V = 110) = "0,2" + "0,8" times "0,5" = "0,6"$ e $P("compra" | V = 90) = "0,4"$. Logo $P(V = 110 | "compra") = "0,6"$, e o preço de venda do formador é $E[V | "compra"] = "0,6" times 110 + "0,4" times 90 = 102$; por simetria, o preço de compra é 98. O #emph[spread] é de 4 (cerca de 4% do valor). Com $mu = "40%"$, o preço de venda sobe a 104 e o spread dobra para 8: o spread é proporcional à fração de informados, $"spread" = mu times 20$. Sem informados, o spread é zero.
]

#mercado[
  #strong[O caso Sadia e Perdigão.] Em 2006, a Sadia lançou uma oferta pública hostil para adquirir a Perdigão. Segundo a CVM e o Ministério Público Federal, dois executivos da Sadia, um ex-diretor de Finanças e Relações com Investidores e um ex-membro do conselho de administração, lucraram negociando ações da Perdigão na Bolsa de Nova York depois de participarem das tratativas da oferta. Em fevereiro de 2011, a 6ª Vara Federal Criminal de São Paulo os condenou por uso indevido de informação privilegiada (Lei 6.385/1976, art. 27-D), em ação penal que a CVM e o MPF descrevem como a primeira sentença condenatória por #emph[insider trading] no Brasil: penas de 1 ano e 9 meses e de 1 ano, 5 meses e 15 dias de prisão, e multas de R\$ 349 mil e R\$ 374 mil. Em 2013, a 5ª Turma do Tribunal Regional Federal da 3ª Região aumentou as penas de prisão para 2 anos, 6 meses e 10 dias e para 2 anos e 1 mês, manteve as multas e fixou dano moral coletivo de R\$ 254 mil e de R\$ 303 mil. A CVM atuou como assistente de acusação. O caso mostra que a barreira de informação (#emph[Chinese wall]) deve alcançar não só a área que negocia, mas todos os que participam da operação, inclusive administradores.
]

A conclusão: o uso de informação privilegiada #emph[reduz a liquidez] e eleva o custo de capital de todos os investidores desinformados, razão pela qual a regulação o proíbe, apesar de haver argumentos de que ele acelera a incorporação da informação nos preços (Manne, 1966). Kyle (1985) mostra, em outro modelo, como um negociador informado distribui suas ordens ao longo do tempo para ocultar sua informação.

#strong[Barreiras e controles.] Barreiras de informação (#emph[Chinese walls]) entre áreas que lidam com informação privilegiada (por exemplo, banco de investimento e mesa de negociação), listas de restrição e de observação, políticas de negociação pessoal, registro de comunicações e canal de denúncias.

=== 19.7 Supervisão, sanções e a função de #emph[compliance]

As sanções para infrações têm natureza administrativa (advertência, multa, suspensão e inabilitação, aplicadas pela CVM e pelo Banco Central), civil (responsabilidade por danos) e penal. O modelo de #strong[três linhas] organiza a responsabilidade: a primeira linha (áreas de negócio e operações) é dona do risco e dos controles; a segunda (risco, #emph[compliance] e jurídico) define políticas e monitora; a terceira (auditoria interna) fornece avaliação independente. Programas eficazes de #emph[compliance] contam com a alta administração (#emph[tone at the top]), treinamento, canal de denúncias e testes periódicos.

#resumo[
  A regulação responde a falhas de mercado com transparência, conduta, prudência e integridade. A CVM e o Banco Central dividem competências, e a autorregulação complementa. Papéis distintos (gestor, administrador, distribuidor, consultor) têm deveres distintos. O suitability exige perfil, classificação de produtos, verificação e alerta, com limites práticos; conflitos de interesse exigem gestão ativa. A PLD/FTP se organiza em torno do risco, do KYC, do monitoramento e da comunicação ao COAF, e a taxa-base explica por que a maioria dos alertas é falsa. Informação privilegiada encarece a liquidez, como mostra o spread de Glosten-Milgrom, e a governança em três linhas dá efetividade ao conjunto.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Tratar o suitability como formulário a preencher: o objetivo é adequar o produto ao perfil, à situação e ao conhecimento do cliente.
  - Fazer a prevenção à lavagem de dinheiro só no cadastro: o monitoramento é contínuo.
  - Equiparar perfil de risco à tolerância declarada: a capacidade de suportar perdas e o horizonte também contam.
]

#exercicios[
  + Diferencie a recomendação feita por consultor da venda de produto por distribuidor, em termos de dever e de conflito de interesse.
  + Um investidor de R\$ 800 mil em ativos financeiros pode ser classificado como qualificado ou profissional, nos limites citados? E um com R\$ 2 milhões?
  + Com sensibilidade de 95%, taxa de falsos positivos de 3% e taxa-base de 0,2%, calcule a probabilidade de que um alerta seja de fato suspeito.
  + No modelo de Glosten-Milgrom do texto, calcule o spread para $mu = "10%"$ e para $mu = "50%"$.
  + Calcule a pontuação de risco de um cliente com PEP (3), origem de recursos não documentada (3) e canal remoto (1), e classifique-o pelas faixas do texto.
  + Quais são as três fases da lavagem de dinheiro? Dê um exemplo de operação em cada uma, no mercado de capitais.
  + Por que o dever de não avisar o cliente (#emph[tipping off]) é central para a eficácia da comunicação ao COAF?
  + Distinga #emph[spoofing] de #emph[front running] e dê o dano de cada um.
  + Explique o modelo de três linhas e dê um exemplo de atribuição para cada uma, em uma gestora.
  + Por que o questionário de perfil tem limitações como medida da disposição ao risco?
  + Um administrador compra 50.000 ações a R\$ 20 antes de um anúncio que eleva o preço a R\$ 26 e vende todas. Calcule a vantagem obtida e o teto da multa do art. 27-D da Lei 6.385/1976. Por que a multa é calculada sobre a vantagem e não sobre o valor negociado?
]

== Capítulo 20 --- Tributação de investimentos e previdência
#objetivos[
  - Calcular retornos líquidos de imposto e o valor do diferimento.
  - Comparar a tributação de renda fixa, fundos, renda variável e previdência.
  - Reconhecer a instabilidade das normas tributárias.
]


=== 20.1 Princípios e a matemática do imposto

A tributação reduz o retorno que o investidor de fato recebe e muda a escolha entre produtos. As regras variam por instrumento, prazo, tipo de investidor e #emph[momento] do pagamento (na fonte, no resgate, antecipado, ou diferido). A comparação entre ativos deve ser feita #strong[após os impostos] e, idealmente, em termos reais.

#strong[Imposto sobre ganho realizado e o valor do diferimento.] Se o ganho é tributado apenas na realização (venda ou resgate), em vez de a cada ano, o imposto é #emph[diferido]. Com retorno $r$ ao ano, alíquota $tau$ e $n$ anos, o capital final por unidade investida é
$ W_"anual" = (1 + r (1 - tau))^n quad "(imposto pago todo ano)", quad W_"diferido" = 1 + ((1 + r)^n - 1)(1 - tau) quad "(imposto no fim)". $
Para $r = "10%"$, $tau = "15%"$ e $n = 20$: $W_"anual" = "5,11"$ e $W_"diferido" = "5,87"$, ou seja, o diferimento rende 14,8% a mais. O diferimento equivale a um empréstimo sem juros do Estado ao investidor, e é a razão do interesse em produtos sem come-cotas e em previdência.

#strong[O imposto sobre ganhos nominais e a inflação.] Como o imposto incide sobre o rendimento #emph[nominal], ele corrói mais o retorno real do que sugere a alíquota. Um investimento rende 10% nominais com inflação de 5%; o retorno real antes do imposto é $"1,10" / "1,05" - 1 = "4,76%"$. Com alíquota de 15% sobre o nominal, o rendimento líquido é de 8,5% e o retorno real após imposto é $"1,085" / "1,05" - 1 = "3,33%"$. A #emph[alíquota efetiva real] é $1 - "3,33" / "4,76" = "30%"$, o dobro da alíquota nominal. Em ambientes de inflação elevada, a tributação nominal pode absorver a maior parte do ganho real.

#fig("fig30_diferimento", [Valor do diferimento tributário: R\$ 1 investido a 10% a.a., com imposto de 15% sobre o ganho.])

=== 20.2 Renda fixa

#strong[Tabela regressiva.] A renda fixa tradicional tem Imposto de Renda retido na fonte, sobre o rendimento, na tabela regressiva pelo prazo da aplicação:

#table(
  columns: (auto, auto),
  table.header([Prazo da aplicação], [Alíquota]),
  [Até 180 dias], [22,5%],
  [De 181 a 360 dias], [20,0%],
  [De 361 a 720 dias], [17,5%],
  [Acima de 720 dias], [15,0%],
)

Em resgates com menos de 30 dias, incide ainda o #strong[IOF], de forma regressiva, que cobra 96% do rendimento no primeiro dia e cai a zero no trigésimo. A tributação segue a lógica de que o investidor de longo prazo paga menos, o que incentiva a poupança de longo prazo.

#strong[Títulos isentos ou de tributação reduzida para pessoa física.] No regime vigente até 31 de dezembro de 2026, LCI, LCA, CRI, CRA e as debêntures incentivadas da Lei 12.431/2011 são isentas de Imposto de Renda para a pessoa física: LCI e CRI, pelo art. 3º, II, da Lei 11.033/2004; LCA, CRA e outros títulos do agronegócio, pelo art. 3º, IV, da mesma lei; e as debêntures incentivadas da Lei 12.431/2011, com alíquota de 0% para pessoa física (art. 2º, I), para ativos emitidos até 31 de dezembro de 2030. Não se confundem com elas as debêntures de infraestrutura da Lei 14.801/2024, emitidas até 2030, cujos rendimentos seguem as alíquotas da tabela regressiva da renda fixa, sem isenção. A isenção foi instituída para direcionar poupança a crédito imobiliário, agrícola e de infraestrutura. 

#strong[A mudança de 2027.] A Lei 15.588, de 15 de dezembro de 2026, sujeita a retenção na fonte de #strong[5%] os rendimentos auferidos por pessoas físicas em LCI, LCA, CRI, CRA e letras imobiliárias garantidas (LIG) (art. 36), com efeitos a partir de 1º de janeiro de 2027 (art. 40). A regra não alcança os títulos emitidos #emph[e] integralizados até 31 de dezembro de 2026, que seguem isentos, mesmo se negociados depois no mercado secundário (art. 38). A lei não menciona as debêntures incentivadas, que mantêm a alíquota de 0%. Também os rendimentos que fundos imobiliários e Fiagro obtêm nesses títulos passam a sofrer retenção definitiva de 5%, o que reduz o resultado do fundo; a isenção dos rendimentos distribuídos ao cotista pessoa física (art. 3º, III, da Lei 11.033/2004) foi ressalvada. O texto não diz se, para a pessoa física, a retenção é definitiva (hipótese adotada nas contas abaixo), nem trata da renovação automática de uma LCI ou da reabertura de uma série antiga, pontos que dependem de regulamentação ou de orientação da Receita Federal. Um ano antes, a Medida Provisória 1.303/2025, que previa unificar em 18% a tributação das aplicações financeiras a partir de 2026 (e, em versões anteriores, tributar novas emissões desses títulos), fora retirada de pauta pela Câmara dos Deputados e perdera a vigência: o episódio mostra que a proposta rejeitada pode voltar em outra forma, e que a regra de transição (a preservação dos títulos já emitidos) é decisiva para quem os tem em carteira.

#strong[Equivalência bruta.] Em prazos curtos, a taxa bruta que equivale a uma isenta é, com boa aproximação, $i_"isenta" / (1 - tau)$. Com $tau = "17,5%"$, uma LCI a 90% do CDI equivale a um CDB a cerca de $"0,90" / "0,825" = "109,1%"$ do CDI. Se a letra também é tributada, à alíquota $tau_L$, a equivalente passa a $i_L (1 - tau_L) / (1 - tau)$: com $tau_L = "5%"$, a cerca de 103,6% do CDI. Nos prazos longos, a regra #strong[superestima] a letra, porque o imposto do CDB só é cobrado no resgate e não reduz a capitalização: a conta exata compara os fatores líquidos $1 + [(1 + p d)^n - 1](1 - tau)$, em que $p$ é o percentual do CDI, $d$, o CDI diário e $n$, os dias úteis. Com CDI de 14,65% e resgate em três anos, a LCI isenta a 90% equivale a um CDB de 102,9% do CDI (a regra curta daria 105,9%), e a LCI com retenção de 5%, a 98,7% (a regra daria 100,6%): #strong[perde] do CDB de 100%. O percentual com que a letra tributada empata com esse CDB sobe com o prazo: 88,3% do CDI em 720 dias, 91,2% em três anos e 92,2% em cinco. A decisão deve incorporar o #emph[risco de crédito] e a #emph[liquidez] (as isentas têm, em geral, prazos mínimos e menor liquidez), além do FGC (Capítulo 7).

#exemplo("comparação líquida (valores hipotéticos)")[
  Com CDI constante de 14,65% ao ano, e taxas líquidas anualizadas pelo fator acumulado: um CDB de 100% do CDI rende 11,27% (resgate em 180 dias), 11,72% (360), 12,22% (720) e 12,69% (três anos). Uma LCI isenta (emitida até 2026) a 90% do CDI rende 13,09%, e a 92%, 13,40%: ambas superam o CDB nesses quatro prazos. Emitidas a partir de 2027, com retenção de 5%, as mesmas letras rendem, em três anos, 12,51% e 12,81%: a de 90% #strong[perde] do CDB por 0,18 ponto percentual, e a de 92% ganha por apenas 0,12. Em 720 dias, com o CDB ainda a 17,5%, a letra de 90% rende 12,47% e vence. A comparação supõe que a liquidez, o crédito do emissor e o prazo mínimo sejam aceitáveis.
]

#fig("fig32_tabela_ir", [Tabela regressiva de IR da renda fixa e retorno líquido anualizado de um CDB de 100% do CDI (CDI hipotético de 14,65%) por prazo de resgate, comparado a uma LCI isenta (emitida até 2026) a 90% e 92% do CDI. Para letras emitidas a partir de 2027, com retenção de 5%, os rendimentos em três anos caem a 12,51% e 12,81%.])

=== 20.3 Fundos de investimento

#strong[Come-cotas.] Nos fundos sujeitos a este regime, o imposto é antecipado semestralmente (nos últimos dias úteis de maio e novembro), mediante redução do número de cotas, à alíquota de 15% (fundos de longo prazo, com prazo médio da carteira acima de 365 dias) ou 20% (fundos de curto prazo), com ajuste no resgate pela tabela regressiva (de 22,5% a 15%). O efeito não altera a alíquota final, mas antecipa o pagamento: o capital que sai do fundo deixa de render juros sobre juros.

#exemplo("come-cotas e diferimento")[
  Um investimento de R\$ 100.000 rende 6,5% por semestre durante três anos. Com imposto de 15% pago somente no resgate (como em um CDB), o valor líquido é de R\$ 139.027,10. Com come-cotas semestral de 15%, o valor é R\$ 138.080,44. A diferença de R\$ 946,65 (0,69%) é o custo da antecipação, que cresce com o prazo e com a taxa de retorno.
]

#strong[Fundos de ações.] Têm tributação própria, sem come-cotas, com alíquota de 15% sobre o ganho no resgate. #strong[Fundos imobiliários] (FII): em geral, os rendimentos distribuídos são isentos para pessoa física, desde que o fundo tenha ao menos 100 cotistas, as cotas sejam negociadas em bolsa ou balcão organizado e o cotista pessoa física não detenha 10% ou mais das cotas (Lei 11.033/2004, art. 3º, III e § 1º, com a redação da Lei 14.754/2023), e o ganho de capital na venda das cotas é tributado a 20%. #strong[Fundos fechados e exclusivos e investimentos no exterior] passaram por mudança relevante na Lei 14.754/2023, que, entre outros pontos, sujeitou os fundos à tributação periódica no último dia útil de maio e de novembro (15% para fundos de longo prazo e 20% para fundos de curto prazo), instituiu a tributação anual (15%) dos rendimentos de aplicações financeiras no exterior pelas pessoas físicas e a dos lucros de entidades controladas no exterior apurados até 31 de dezembro de cada ano, e previu exceções por tipo de veículo (por exemplo, certos FIP, FIDC e ETF, segundo a Receita Federal). Confira o regime de cada tipo.

=== 20.4 Renda variável

#strong[Ações à vista.] O ganho de capital é tributado a 15% em operações comuns (#emph[swing trade]) e a 20% em #emph[day trade] (compra e venda no mesmo dia). Há #strong[isenção] para o ganho de operações comuns de ações no mercado à vista se o total de vendas no mês não ultrapassar R\$ 20 mil; ultrapassado o limite, #emph[todo] o ganho do mês é tributado, e não apenas o excesso. A isenção não existe para day trade, e a lei a restringe aos ganhos em operações no mercado à vista de ações nas bolsas (Lei 11.033/2004, art. 3º, I), de modo que não alcança ETFs, cotas de fundos imobiliários nem BDRs. O recolhimento é mensal, por meio de DARF, e há retenção na fonte de pequena alíquota como antecipação.

#exemplo("apuração mensal")[
  Vendas de R\$ 30.000 no mês, com ganho de R\$ 3.000: como as vendas superam R\$ 20.000, todo o ganho é tributável, e o imposto é de $"15%" times 3.000 = $ R\$ 450. Se houvesse prejuízo acumulado de R\$ 2.000 em operações comuns, a base seria R\$ 1.000 e o imposto, R\$ 150. Com vendas de R\$ 18.000 e ganho de R\$ 4.000, o ganho é isento.
]

Prejuízos podem ser compensados com ganhos futuros da #emph[mesma natureza] (operações comuns com comuns, day trade com day trade), o que exige controle rigoroso de prejuízos acumulados.

#strong[Dividendos.] Historicamente isentos para a pessoa física, os dividendos passaram por reforma com a Lei 15.270/2025, que altera as Leis 9.250 e 9.249. Segundo o texto da lei: (i) a partir de janeiro de 2026, o pagamento de lucros e dividendos por uma mesma pessoa jurídica a uma mesma pessoa física residente, em montante superior a R\$ 50.000 no mês, sofre retenção de 10% sobre o #emph[total] pago (e não apenas sobre o excedente), sem deduções da base, com recálculo da retenção quando houver mais de um pagamento no mês (art. 6º-A da Lei 9.250); (ii) ficam fora dessa retenção os lucros relativos a resultados apurados até 2025 cuja distribuição tenha sido aprovada até 31 de dezembro de 2025, desde que pagos nos termos originalmente previstos; (iii) a partir do exercício de 2027 (ano-calendário 2026), a pessoa física com rendimentos totais acima de R\$ 600 mil no ano fica sujeita a uma tributação mínima, de alíquota crescente linearmente de zero a 10% entre R\$ 600 mil e R\$ 1,2 milhão, e de 10% a partir daí (art. 16-A da Lei 9.250); e (iv) o imposto mensal sobre rendimentos do trabalho passa a ter redução que o zera até R\$ 5.000 e decresce linearmente até R\$ 7.350 (art. 3º-A da Lei 9.250). Pontos de interpretação, como o tratamento de empresas do Simples Nacional, ainda eram debatidos nas fontes consultadas.

#strong[Juros sobre capital próprio (JCP).] São dedutíveis para a empresa (limitados à variação pro rata dia da TJLP, nos termos do art. 9º da Lei 9.249/1995) e tributados na fonte do beneficiário; para pessoa física, a retenção é tributação definitiva (art. 9º, § 3º, II). O § 2º do mesmo artigo, na redação dada pela Lei Complementar 224/2025, fixa a alíquota de 17,5% (antes 15%) na data do pagamento ou do crédito, com efeitos a partir de 1º de janeiro de 2026: a regra depende da data de pagamento ou crédito, e não da data de apuração. Para cada R\$ 100 de JCP bruto, o líquido é R\$ 82,50 (contra R\$ 85,00 antes). Dividendos e JCP têm tratamentos diferentes, e a escolha entre eles depende da carga tributária da empresa e do acionista; confirme a legislação vigente.

#strong[Derivativos, BDRs e exterior.] Operações com opções e contratos futuros costumam ser tributadas a 15% (comuns) ou 20% (day trade), sem isenção de R\$ 20 mil. Ganhos em BDRs seguem 15%, sem a isenção de ações. Investimentos diretos no exterior seguem regras próprias (Lei 14.754/2023).

=== 20.5 Previdência complementar aberta: PGBL e VGBL

#table(
  columns: (auto, 1fr, 1fr),
  table.header([], [PGBL], [VGBL]),
  [Dedução na declaração], [Aportes dedutíveis até 12% do total dos rendimentos tributáveis na base de cálculo do imposto (declaração completa), desde que haja contribuição também ao regime geral ou próprio de previdência (Lei 9.250/1995, art. 8º, II, e; Lei 9.532/1997, art. 11)], [Sem dedução],
  [Base do IR no resgate], [Todo o valor resgatado (principal e rendimentos)], [Somente os rendimentos],
  [Perfil indicado], [Quem faz declaração completa e tem imposto a deduzir], [Declaração simplificada, aportes acima do limite ou sem imposto a recolher],
)

Em ambos os planos, não há come-cotas durante a acumulação, e o contribuinte escolhe entre duas tabelas de resgate:

- *Tabela regressiva definitiva*, que depende do prazo de cada aporte: 35% (até 2 anos), 30% (2 a 4), 25% (4 a 6), 20% (6 a 8), 15% (8 a 10) e 10% (acima de 10 anos).
- *Tabela progressiva*, com retenção de 15% como antecipação e acerto na declaração anual, conforme a renda total do ano.

A escolha é, em geral, feita até o momento do primeiro resgate ou da conversão em renda e é irreversível em muitos planos; confira as regras do produto. O Decreto 12.499/2025, que alterou o regulamento do IOF, fixou alíquota de 5% sobre aportes de pessoa física em planos de seguro de vida com cobertura por sobrevivência (VGBL): até 31 de dezembro de 2025, sobre o que excedesse R\$ 300 mil (somados os aportes em uma mesma seguradora desde a entrada em vigor do decreto), e, desde 1º de janeiro de 2026, sobre o que exceder R\$ 600 mil por ano, somados todos os planos do segurado, ainda que de seguradoras distintas; prêmios pagos por empregador pessoa jurídica ficam fora. Pode ter havido alteração posterior ao decreto: confirme a regra vigente antes de decidir sobre aportes grandes.

#exemplo("valor do PGBL (hipotético)")[
  Renda bruta anual tributável de R\$ 200.000 e aporte no limite de 12% (R\$ 24.000), com alíquota marginal de 27,5%, que gera economia de $24.000 times "27,5%" = $ R\$ 6.600 na declaração. Horizonte de 20 anos, retorno bruto de 8% ao ano, resgate pela tabela regressiva (10%). Em um fundo comum, sem PGBL, os mesmos R\$ 24.000 renderiam, após IR de 15% sobre o ganho, $24.000 times [1 + ("1,08"^20 - 1) times "0,85"] =$ R\$ 98.684.

  Com PGBL: o valor acumulado é $24.000 times "1,08"^20 = $ R\$ 111.863, e o líquido após 10% de IR sobre o total é R\$ 100.677. A economia de R\$ 6.600, se reinvestida em fundo comum no mesmo prazo, vale R\$ 27.138 líquidos de imposto. O total da estratégia é $100.677 + 27.138 =$ R\$ 127.815, ou 29,5% a mais que os R\$ 98.684 do investimento fora do PGBL.
]

O benefício do PGBL depende do #emph[diferencial entre a alíquota marginal na contribuição e a alíquota no resgate]. Se a renda na aposentadoria for tão alta que a alíquota marginal se aproxime da atual, o ganho encolhe a (apenas) o diferimento. A mudança nas faixas de isenção do imposto sobre salários (Lei 15.270/2025) altera as alíquotas marginais efetivas de contribuintes de renda mais baixa; faça a simulação com as regras vigentes.

=== 20.6 Planejamento sucessório e patrimonial

A transmissão de patrimônio por morte ou doação é tributada no Brasil pelo ITCMD, de competência estadual, com alíquotas máximas fixadas pelo Senado Federal e que variam por unidade da federação; a reforma tributária determina progressividade. As ferramentas usuais de planejamento incluem a doação em vida com reserva de usufruto, a holding patrimonial, o testamento e a previdência (em geral, os valores de previdência não entram no inventário, o que acelera a transmissão aos beneficiários, mas as regras tributárias variam e devem ser confirmadas). O planejamento deve respeitar a legislação sobre a legítima dos herdeiros necessários e a substância econômica das estruturas; estratégias artificiais podem ser desconsideradas pelo fisco.

=== 20.7 Um quadro cronológico de mudanças recentes

A tributação de investimentos no Brasil foi alterada de forma intensa recentemente, e esse histórico é por si uma lição: regras de investimento não devem ser tratadas como permanentes.

#table(
  columns: (auto, 1fr),
  table.header([Ano], [Mudança (segundo as fontes consultadas)]),
  [2023], [Lei 14.754: fundos fechados e exclusivos passam a ter come-cotas; tributação anual de aplicações no exterior e de entidades controladas.],
  [2025], [Lei 15.270: tributação de dividendos acima de R\$ 50 mil por mês, imposto mínimo para altas rendas, isenção ampliada até R\$ 5 mil por mês, vigência a partir de 2026. Lei Complementar 224: JCP passa a 17,5% a partir de 2026. MP 1.303 (tributação ampla de aplicações financeiras), em sua versão original, não prosperou. Decreto sobre IOF em aportes de VGBL acima de limites.],
  [2026], [Lei 15.588, de dezembro: retenção de 5% sobre rendimentos de pessoas físicas em LCI, LCA, CRI, CRA e LIG emitidos a partir de 2027; títulos emitidos e integralizados até 31/12/2026 seguem isentos; debêntures incentivadas não foram alteradas.],
)

#resumo[
  O imposto reduz o retorno, e o diferimento e a inflação importam: com inflação de 5%, a alíquota nominal de 15% equivale a 30% de alíquota real. A renda fixa segue a tabela regressiva; as letras e os certificados imobiliários e do agronegócio, isentos se emitidos até 2026 e sujeitos a 5% se emitidos depois, exigem comparação pela taxa bruta equivalente e atenção ao risco de mudança. O come-cotas antecipa o imposto, e fundos fechados e exclusivos passaram a tê-lo. Ações têm isenção mensal para vendas até R\$ 20 mil, 15% e 20% (day trade); dividendos passaram a ter retenção acima de R\$ 50 mil por mês; JCP, 17,5%. O PGBL oferece diferimento e dedução, e o benefício depende do diferencial de alíquotas. Dada a instabilidade das normas, a verificação em fontes oficiais é parte do processo de decisão.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Comparar a rentabilidade bruta de produtos com tributações diferentes: a comparação correta é pelo retorno líquido.
  - Ignorar efeitos como o come-cotas e o prazo de resgate na rentabilidade final.
  - Tratar as regras tributárias como estáveis: mudam com frequência, e o capítulo é datado.
]

#exercicios[
  + Compare o líquido de um CDB de 100% do CDI (CDI = 14,65% a.a.) resgatado em 200 dias com o de uma LCI isenta a 92% do CDI. Qual o percentual do CDI de um CDB (resgate em 200 dias) que equivale a essa LCI? E se a LCI for emitida em 2027, com retenção de 5%?
  + Um ativo rende 8% ao ano por 15 anos. Com tributação de 15% sobre o ganho, compare o capital final (por unidade) se o ganho é tributado todo ano ou apenas no fim.
  + Com retorno nominal de 12%, inflação de 6% e alíquota de 15% sobre o ganho nominal, calcule o retorno real antes e depois do imposto e a alíquota efetiva real.
  + Um investidor vende R\$ 25.000 em ações no mês, com ganho de R\$ 2.500, e não tem prejuízos acumulados. Qual o imposto devido? E se as vendas forem de R\$ 15.000 com o mesmo ganho?
  + Um investidor tem prejuízo acumulado de R\$ 3.000 em operações comuns. No mês seguinte, vende R\$ 40.000 com ganho de R\$ 8.000. Calcule o imposto.
  + Calcule o JCP líquido de R\$ 10.000 brutos com alíquota de 17,5% e compare com a de 15%.
  + Um aporte de R\$ 30.000 em PGBL gera dedução com alíquota marginal de 27,5%. Qual a economia imediata? Em que situação o benefício líquido do PGBL desaparece?
  + Qual a diferença de base de tributação no resgate entre PGBL e VGBL? Dê um exemplo de contribuinte para o qual o VGBL é mais indicado.
  + Descreva em um parágrafo o efeito do come-cotas e por que ele não altera a alíquota nominal mas reduz o patrimônio final.
  + Por que é arriscado construir uma estratégia de investimento cuja vantagem principal seja uma isenção tributária específica?
]
