#import "estilo.typ": *

= Parte I --- Fundamentos Econômicos e Institucionais

== Capítulo 1 --- O sistema financeiro e sua função econômica

=== 1.1 Por que existem mercados financeiros

Uma economia sem sistema financeiro obrigaria cada agente a financiar seus projetos exclusivamente com a própria poupança. Famílias com renda
corrente superior ao consumo (unidades superavitárias) coexistiriam com empresas e governos cujas oportunidades de investimento excedem a
poupança disponível (unidades deficitárias), sem meio de transferir recursos entre si. O sistema financeiro existe para realizar essa
transferência e, ao fazê-lo, desempenha cinco funções clássicas:

+ *Alocação intertemporal de recursos*: permite deslocar poder de compra do presente para o futuro (poupar) ou do futuro para o presente (tomar crédito).
+ *Transferência e diversificação de risco*: seguros, derivativos e a própria diversificação de carteiras redistribuem riscos para quem tem maior capacidade ou disposição de suportá-los.
+ *Transformação de prazos, valores e liquidez*: bancos captam depósitos de curto prazo e concedem empréstimos de longo prazo; fundos agregam pequenos aportes em grandes posições.
+ *Sistema de pagamentos*: liquidação eficiente de transações, o que reduz custos de transação.
+ *Produção e agregação de informação*: preços de mercado sintetizam informação dispersa sobre o valor de ativos e projetos.

A literatura de crescimento associa a profundidade financeira a maior acumulação de capital e a melhor alocação entre projetos (King e Levine, 1993; Levine, 2005), embora a direção de causalidade seja objeto de debate empírico.

=== 1.2 Financiamento direto e indireto

No #strong[financiamento direto], poupadores adquirem diretamente valores mobiliários emitidos por tomadores (ações, debêntures), em mercados de capitais.
No #strong[financiamento indireto], um #strong[intermediário] (banco, seguradora, fundo) interpõe-se: capta de poupadores e empresta a tomadores,
assumindo a análise de crédito, o monitoramento e o risco de transformação de prazos. A escolha entre as formas depende de custos de transação,
de custos de informação e de regulação. Intermediários tendem a prevalecer onde a informação sobre tomadores é difícil de verificar por terceiros.

=== 1.3 Informação assimétrica

A hipótese de mercados perfeitos supõe que todos os agentes dispõem da mesma informação. Quando uma parte conhece algo que a outra desconhece, surgem
dois problemas centrais.

#definicao("seleção adversa")[
  Situação em que, antes da transação, a parte menos informada não consegue distinguir qualidades diferentes e, por isso, oferece um preço médio que afasta
  precisamente as contrapartes de melhor qualidade. O exemplo seminal é o mercado de carros usados (Akerlof, 1970). No crédito, juros altos atraem
  desproporcionalmente tomadores mais arriscados (Stiglitz e Weiss, 1981).
]

#definicao("risco moral (moral hazard)")[
  Situação em que, depois da transação, a ação de uma parte não é observável pela outra, e o contrato altera o incentivo daquela ação. Um tomador que
  recebe financiamento pode assumir projetos mais arriscados do que os acordados, pois os ganhos são seus e parte das perdas recai sobre o credor.
]

Garantias, cláusulas contratuais (#emph[covenants]), reputação, rating, auditoria e regulação de divulgação (#emph[disclosure]) são respostas institucionais a esses problemas. Eles explicam,
por exemplo, por que o crédito é frequentemente #strong[racionado] em vez de ser vendido a um preço que equilibre oferta e demanda, e por que a regulação de
valores mobiliários concentra-se em exigir informação.

=== 1.4 Mercado primário, secundário e liquidez

No #strong[mercado primário], o emissor vende pela primeira vez o valor mobiliário e recebe os recursos. No #strong[mercado secundário], investidores
negociam entre si; o emissor não recebe recursos, mas a existência de um secundário líquido reduz o prêmio de liquidez exigido no primário. Liquidez é a
capacidade de converter o ativo em caixa rapidamente e sem perda relevante de preço. Mede-se, entre outras formas, pelo #emph[spread] entre
compra e venda (#emph[bid-ask]), pela profundidade do livro de ofertas e pelo volume negociado.

#resumo[
  O sistema financeiro aloca poupança no tempo, redistribui risco, transforma prazos, liquida pagamentos e produz informação. Assimetrias de informação (seleção adversa
  e risco moral) justificam intermediários, garantias, contratos e regulação de transparência.
]

#exercicios[
  + Explique por que o aumento da taxa de juros de empréstimos pode reduzir, e não aumentar, o retorno esperado do banco (Stiglitz e Weiss).
  + Dê um exemplo, no seu cotidiano, de risco moral em um contrato de seguro e uma cláusula que o atenue.
  + Por que a existência de um mercado secundário líquido reduz o custo de captação no mercado primário?
]

== Capítulo 2 --- Estrutura institucional do mercado financeiro brasileiro

=== 2.1 O Sistema Financeiro Nacional

O Sistema Financeiro Nacional (SFN) organiza-se em três níveis: #strong[órgãos normativos], #strong[entidades supervisoras] e #strong[operadores]. A lógica é separar quem
edita as regras de quem fiscaliza e de quem opera.

#table(
  columns: (auto, auto, 1fr),
  table.header([Nível], [Entidade], [Papel resumido]),
  [Normativo], [CMN (Conselho Monetário Nacional)], [Diretrizes da moeda, do crédito e do sistema financeiro; define a meta de inflação.],
  [Normativo], [CNSP, CNPC], [Normas de seguros privados e de previdência complementar fechada, respectivamente.],
  [Supervisor], [Banco Central do Brasil (BCB)], [Política monetária, supervisão bancária, sistema de pagamentos, câmbio.],
  [Supervisor], [CVM], [Mercado de valores mobiliários: companhias abertas, fundos, intermediários, divulgação.],
  [Supervisor], [Susep; Previc], [Seguros e previdência aberta (Susep); previdência fechada (Previc).],
  [Operadores], [Bancos, corretoras, distribuidoras, gestoras, seguradoras], [Intermediação, distribuição e gestão de recursos.],
  [Infraestrutura], [B3; câmaras de compensação], [Negociação, registro, depósito central, compensação e liquidação.],
)

=== 2.2 Intermediários e seus papéis

#strong[Bancos] captam depósitos e concedem crédito, sujeitos a regras de capital e liquidez inspiradas nos acordos de Basileia.
#strong[Corretoras e distribuidoras] executam ordens em nome de clientes e, em geral, distribuem produtos. #strong[Gestoras] administram carteiras e
fundos sob mandato, com dever fiduciário perante os cotistas. #strong[Custodiantes] guardam e controlam os ativos. #strong[Administradores fiduciários]
respondem por obrigações regulatórias dos fundos. A separação entre quem #emph[decide] (gestor), quem #emph[guarda] (custodiante) e quem #emph[controla]
(administrador) é um desenho institucional contra fraude e erro operacional.

=== 2.3 Infraestrutura de mercado

A negociação em bolsa envolve etapas encadeadas: #emph[ordem] → #emph[execução] (casamento no livro de ofertas) → #emph[confirmação] →
#emph[compensação] (apuração das obrigações líquidas) → #emph[liquidação] (troca efetiva de ativo e dinheiro) → #emph[custódia] (registro de titularidade).
A existência de uma contraparte central (#emph[CCP]), que se interpõe entre comprador e vendedor, reduz o risco de que a falha de um participante contamine os demais.
O Capítulo 18 retoma esse ciclo em detalhe.

#mercado[
  Os principais ativos negociados em ambiente organizado no Brasil são ações, fundos listados (ETFs e fundos imobiliários), contratos futuros e de opções, e
  títulos privados registrados em depositário central. Títulos públicos federais são negociados no mercado secundário e distribuídos ao varejo por meio do
  Tesouro Direto. Confira, na página oficial, o escopo vigente de cada segmento.
]

#resumo[
  O SFN separa normatização (CMN), supervisão (BCB, CVM, Susep, Previc) e operação (bancos, gestoras, corretoras). A infraestrutura de mercado (bolsa, contraparte central,
  depositário) viabiliza negociação, compensação, liquidação e custódia com risco de contraparte controlado.
]

#exercicios[
  + Por que é desejável que o gestor, o custodiante e o administrador de um fundo sejam funções separadas?
  + Descreva, em um parágrafo, o que a contraparte central muda no risco de uma operação entre dois desconhecidos.
]

== Capítulo 3 --- Moeda, juros e política monetária

=== 3.1 Taxa nominal, taxa real e a equação de Fisher

#definicao("equação de Fisher")[
  A relação exata entre a taxa de juros nominal $i$, a taxa de inflação $pi$ e a taxa real $r$ é
  $ (1 + i) = (1 + r)(1 + pi) quad arrow.r.double quad r = (1 + i)/(1 + pi) - 1. $
  A aproximação $r approx i - pi$ vale para taxas pequenas e erra de modo crescente quando $i$ e $pi$ aumentam.
]

#exemplo("taxa real exata")[
  Um título remunera 13% a.a. com inflação de 5% a.a. A aproximação dá $"13%" - "5%" = "8%"$. A taxa real exata é $"1,13"/"1,05" - 1 approx "7,62%"$. A diferença
  de 0,38 ponto percentual é relevante em decisões de longo prazo.
]

A hipótese de Fisher afirma que, no longo prazo, a taxa nominal acompanha a inflação esperada, com a taxa real determinada por fundamentos (produtividade do capital,
preferências intertemporais). No curto prazo, a taxa real ex ante é $r_t = i_t - bb(E)_t[pi_(t+1)]$ e não é diretamente observável, pois depende de expectativas.

=== 3.2 Taxa Selic, CDI e a meta para a inflação

A #strong[taxa Selic] é a taxa média dos financiamentos diários lastreados em títulos públicos federais, apurada no sistema de custódia. A #strong[meta para a Selic] é fixada pelo
Comitê de Política Monetária (Copom), que se reúne a cada seis semanas aproximadamente, em oito reuniões por ano. O #strong[CDI] (Certificado de Depósito Interbancário) é a taxa dos empréstimos interbancários
de um dia, historicamente muito próxima da Selic, e serve como referência para a renda fixa privada e para derivativos de juros.

O regime de metas para a inflação, adotado em 1999, define uma meta para a variação do IPCA e uma banda de tolerância. O Banco Central ajusta a meta da Selic para
conduzir a inflação projetada à meta no horizonte relevante. Consulte a regra atual da meta (por exemplo, se contínua ou calendarizada) no site do Banco Central.

=== 3.3 Canais de transmissão

A decisão sobre o juro de curto prazo afeta a economia por meio de canais:

- *Canal da taxa de juros*: juros mais altos encarecem o crédito e elevam o retorno de poupar, desestimulando consumo e investimento.
- *Canal do crédito*: restrições de oferta e deterioração de balanços reduzem a concessão de crédito.
- *Canal do câmbio*: diferenciais de juros atraem capital, apreciam a moeda e reduzem a inflação de bens comercializáveis.
- *Canal das expectativas*: a credibilidade da meta ancora as expectativas de inflação, e expectativas ancoradas tornam a política mais eficaz.
- *Canal de preços de ativos e riqueza*: juros afetam o valor presente de ativos e, assim, a riqueza e o consumo.

A transmissão opera com #strong[defasagens longas e variáveis], o que justifica uma política orientada por projeções e não pela inflação corrente.

=== 3.4 A regra de Taylor

Uma descrição estilizada da reação do banco central é a regra de Taylor (1993), que relaciona o juro de curto prazo ao desvio da inflação em relação à meta e ao hiato do produto:
$ i_t = r^* + pi_t + alpha (pi_t - pi^*) + beta y_t. $
Aqui $r^*$ é a taxa real neutra (inobservável), $pi^*$ a meta e $y_t$ o hiato do produto. O #strong[princípio de Taylor] exige que o coeficiente total
sobre a inflação, $1 + alpha$, seja maior que 1, de modo que o juro real suba quando a inflação sobe. Uma estimação com dados do Brasil é desenvolvida no
livro #emph[Python para Economia] deste repositório (Parte IV).

=== 3.5 Curva de juros como resumo das expectativas

A relação entre taxa de juros e prazo (a #strong[estrutura a termo]) sintetiza as expectativas de política monetária, os prêmios de risco e a demanda por títulos de diferentes prazos.
A curva é tratada com rigor no Capítulo 6. Para este capítulo, note que a inclinação positiva costuma sinalizar expectativa de juros futuros mais altos ou prêmio de prazo
positivo, e a inversão da curva é historicamente associada a expectativas de afrouxamento monetário ou de desaceleração.

#atencao[
  Não confunda a #emph[meta da Selic] (decidida pelo Copom) com a #emph[taxa Selic efetiva] (observada no mercado) nem com o #emph[CDI]. Os três andam juntos, mas não são idênticos.
  Em contratos, leia sempre qual taxa é a referência.
]

#resumo[
  A equação de Fisher separa juro nominal, inflação e juro real. O Copom fixa a meta da Selic para perseguir a meta de inflação; a política opera por canais de juros,
  crédito, câmbio, expectativas e riqueza, com defasagens. A regra de Taylor resume a reação sistemática do banco central, e a curva de juros incorpora as expectativas.
]

#exercicios[
  + Calcule a taxa real exata de um título que paga 14,5% a.a. com inflação de 4,5% a.a. e compare com a aproximação.
  + Explique por que um coeficiente de reação à inflação menor que 1 pode desestabilizar a inflação (princípio de Taylor).
  + Por que expectativas ancoradas aumentam a eficácia da política monetária?
]
