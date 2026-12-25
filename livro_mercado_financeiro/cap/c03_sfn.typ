= O Sistema Financeiro Nacional

#objetivos(
  [Descrever a estrutura do SFN em três níveis (normativo, supervisor e operadores) e a função de cada instituição.],
  [Distinguir quem edita normas, quem fiscaliza e quem opera, e a quem recorrer em cada situação.],
  [Explicar como funcionam a supervisão prudencial, a resolução de crises bancárias e o FGC.],
  [Entender a infraestrutura de mercado: pagamentos, registro, custódia, compensação e liquidação.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Leis, resoluções e composições de órgãos citadas vêm do meu conhecimento e *não foram conferidas em fontes oficiais nesta sessão*. Estruturas e regras mudam; confirme em bcb.gov.br, cvm.gov.br, susep.gov.br e previc.gov.br.
]

== Contexto e Conceitos

=== O que é e por que existe

O *Sistema Financeiro Nacional (SFN)* é o conjunto de *instituições, normas e infraestruturas* que viabiliza a captação, a aplicação e a circulação de recursos financeiros no país. Ele existe porque o dinheiro de terceiros é um bem delicado: depositantes precisam confiar que poderão resgatar seus recursos, investidores precisam de informação confiável, e a falha de uma instituição relevante pode contaminar toda a economia (*risco sistêmico*). Por isso, o Estado cria regras, fiscaliza e, quando necessário, intervém.

=== Como surgiu

A história do SFN brasileiro acompanha a história econômica do país: o *Banco do Brasil* (1808, recriado em 1853), a *SUMOC* (1945), que atuava como embrião do banco central, e a *reforma de 1964–1965*, com a *Lei 4.595/1964*, que criou o *Conselho Monetário Nacional (CMN)* e o *Banco Central do Brasil (BCB)*. A *Lei 6.385/1976* criou a *CVM* e disciplinou o mercado de valores mobiliários; a *Lei 6.404/1976* modernizou as sociedades anônimas. A *Constituição de 1988* previu a regulação do sistema por lei complementar. A estabilização de 1994 abriu espaço para a consolidação bancária (com o *Proer*, em 1995, para reestruturar bancos em dificuldade), o *Sistema de Pagamentos Brasileiro (SPB)* (2002), a criação do *FGC* (1995), a *Lei Complementar 179/2021* (autonomia do Banco Central), o *Pix* (2020) e o *Open Finance* (2021).

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Órgão normativo], [Define regras gerais e diretrizes (CMN, CNSP, CNPC)],
  [Entidade supervisora], [Fiscaliza e aplica as regras (BCB, CVM, SUSEP, PREVIC)],
  [Operador], [Instituição que atua no mercado (bancos, corretoras, seguradoras)],
  [Instituição financeira], [Quem capta, intermedeia ou aplica recursos de terceiros de forma habitual],
  [Instituição monetária], [Que cria moeda escritural (capta depósitos à vista): bancos comerciais, múltiplos, cooperativas],
  [Supervisão prudencial e de conduta], [Fiscalização da solidez financeira; fiscalização do tratamento ao cliente],
  [Risco sistêmico], [Risco de a falha de uma instituição ou mercado contaminar o conjunto],
  [Autorização de funcionamento], [Permissão prévia para operar como instituição regulada],
  [Intervenção, RAET e liquidação extrajudicial], [Regimes de crise de instituições financeiras],
  [Autorregulação], [Regras e fiscalização criadas pelos próprios participantes (ANBIMA, B3)],
  [Infraestrutura do mercado financeiro], [Sistemas de pagamento, câmaras, depositárias e registradoras],
  [Compensação e liquidação], [Apuração das obrigações e sua quitação financeira e de ativos],
  [Custódia], [Guarda e registro de ativos],
  [Conglomerado financeiro], [Grupo de instituições sob o mesmo controle],
  [Prudencial], [Relativo à solidez: capital, liquidez e gestão de riscos],
)

== Mecânica Detalhada

=== Os três níveis do SFN

#figure(
  {
    let caixa(cor, titulo, sub: none) = block(width: 100%, fill: cor, inset: 7pt, radius: 3pt,
      align(center, text(fill: white)[
        #text(weight: "bold", size: 10.5pt)[#titulo]
        #if sub != none [ \ #text(size: 8pt)[#sub]]
      ]))
    let rotulo(txt) = text(size: 8.5pt, weight: "bold", tracking: 1pt, fill: rgb("#4A5568"), txt)
    let seta = align(center, text(size: 14pt, fill: rgb("#718096"), sym.arrow.b))
    set text(size: 9.5pt, hyphenate: false)
    set par(justify: false)
    grid(
      columns: (1fr, 1fr, 1fr, 1fr),
      column-gutter: 6pt,
      row-gutter: 4pt,
      grid.cell(colspan: 4, align(center, rotulo[ÓRGÃOS NORMATIVOS])),
      grid.cell(colspan: 2, caixa(rgb("#1B365D"), [CMN], sub: [Conselho Monetário Nacional])),
      caixa(rgb("#1B365D"), [CNSP], sub: [Seguros privados]),
      caixa(rgb("#1B365D"), [CNPC], sub: [Previdência fechada]),
      grid.cell(colspan: 2, seta), seta, seta,
      grid.cell(colspan: 4, align(center, rotulo[ENTIDADES SUPERVISORAS])),
      caixa(rgb("#2B6CB0"), [BCB], sub: [Banco Central]),
      caixa(rgb("#2B6CB0"), [CVM], sub: [Valores mobiliários]),
      caixa(rgb("#2B6CB0"), [SUSEP], sub: [Seguros e previdência aberta]),
      caixa(rgb("#2B6CB0"), [PREVIC], sub: [Fundos de pensão]),
      seta, seta, seta, seta,
      grid.cell(colspan: 4, align(center, rotulo[OPERADORES])),
      caixa(rgb("#2F855A"), [Bancos e cooperativas], sub: [Comerciais, múltiplos, de investimento, cooperativas, instituições de pagamento]),
      caixa(rgb("#2F855A"), [Mercado de capitais], sub: [Corretoras, distribuidoras, companhias abertas, fundos]),
      caixa(rgb("#2F855A"), [Seguradoras], sub: [Capitalização e previdência aberta]),
      caixa(rgb("#2F855A"), [Fundos de pensão], sub: [Entidades fechadas]),
      grid.cell(colspan: 4, block(width: 100%, fill: rgb("#EDF2F7"), stroke: (dash: "dashed", paint: luma(150)), inset: 7pt, radius: 3pt,
        align(center, text(size: 9pt)[*Infraestrutura e autorregulação:* B3, Selic, câmaras de compensação, depositárias e registradoras; ANBIMA]))),
    )
  },
  caption: [Estrutura simplificada do SFN: quem normatiza, quem supervisiona e quem opera.],
  supplement: [Figura],
)

=== Órgãos normativos

- *CMN (Conselho Monetário Nacional):* Órgão normativo máximo do sistema financeiro. É composto pelo *Ministro da Fazenda* (presidente), pelo *Ministro do Planejamento e Orçamento* e pelo *presidente do Banco Central*. Define a *meta de inflação*, as diretrizes da política monetária, cambial e de crédito, as regras de capital e de funcionamento das instituições financeiras e os limites do crédito rural, entre outros. Edita *resoluções*.
- *CNSP (Conselho Nacional de Seguros Privados):* Define diretrizes para seguros, resseguros, capitalização e previdência aberta.
- *CNPC (Conselho Nacional de Previdência Complementar):* Regula a previdência complementar fechada.

=== Entidades supervisoras

- *BCB (Banco Central do Brasil):* Autarquia com *autonomia* formal desde a LC 179/2021 (mandatos fixos de quatro anos para o presidente e os diretores, não coincidentes com o do Presidente da República). Funções: executar a política monetária (Selic, operações de mercado aberto), emitir moeda, gerir as reservas internacionais, regular e supervisionar instituições financeiras e de pagamento, regular o câmbio, operar infraestruturas (STR, Pix, Selic, Registrato, Sistema de Informações de Crédito) e atuar na resolução de crises bancárias.
  *Conferência (texto original da LC 179/2021, publicado pela Câmara dos Deputados, nesta sessão):* o art. 1º fixa como objetivo fundamental a *estabilidade de preços* e, sem prejuízo dele, o de zelar pela estabilidade e eficiência do sistema financeiro, suavizar as flutuações da atividade e fomentar o pleno emprego; as *metas* são do CMN e a condução da política monetária é privativa do BCB (art. 2º); a Diretoria Colegiada tem *9 membros*, indicados pelo Presidente da República e aprovados pelo Senado (arts. 3º e 4º); os mandatos são de *4 anos*, o do presidente começando em 1º de janeiro do *terceiro ano* do mandato presidencial, com recondução *uma vez*; e a exoneração só ocorre nas hipóteses do art. 5º (a pedido, enfermidade, condenação, ou desempenho insuficiente comprovado, este com aprovação do Senado).
- *CVM (Comissão de Valores Mobiliários):* Autarquia vinculada ao Ministério da Fazenda, com uma diretoria de cinco membros. Registra emissores e ofertas, regula e fiscaliza fundos de investimento e participantes do mercado de capitais, edita normas (resoluções), instaura processos administrativos sancionadores e promove a educação financeira.
- *SUSEP:* Autoriza e fiscaliza seguradoras, resseguradoras, corretores, sociedades de capitalização e entidades abertas de previdência.
- *PREVIC:* Fiscaliza as entidades fechadas de previdência complementar (fundos de pensão).

=== Operadores

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Instituição], [O que faz], [Observação]),
  [Banco comercial], [Capta depósitos à vista e a prazo e concede crédito de curto e médio prazos], [Cria moeda escritural; FGC protege depósitos],
  [Banco múltiplo], [Reúne duas ou mais carteiras (comercial, investimento, crédito imobiliário etc.)], [A maioria dos grandes bancos],
  [Banco de investimento], [Estrutura ofertas, assessora fusões e aquisições, financia o mercado de capitais], [Não capta depósitos à vista],
  [Banco de desenvolvimento e de fomento], [Financia projetos de longo prazo (por exemplo, BNDES)], [Funding público e fundos setoriais],
  [Caixa Econômica Federal], [Crédito habitacional, FGTS e programas sociais], [Banco público federal],
  [Cooperativas de crédito], [Instituições dos próprios associados, que são donos e usuários], [Regulação específica; fundo garantidor próprio (FGCoop)],
  [CTVM e DTVM], [Corretoras e distribuidoras de títulos e valores mobiliários], [Intermediam ordens e distribuem produtos],
  [SCD e SEP], [Sociedades de crédito direto e de empréstimo entre pessoas, as fintechs de crédito], [Não captam depósitos],
  [Instituições de pagamento], [Contas de pagamento, cartões e adquirência], [Supervisionadas pelo BCB],
  [Administradoras de consórcio], [Formam grupos de poupança para a compra de bens], [Regulação do BCB],
  [Seguradoras e entidades de previdência], [Transferem riscos e administram planos de previdência], [SUSEP e PREVIC],
)

=== Infraestrutura do mercado

- *Selic (Sistema Especial de Liquidação e de Custódia):* Registra e liquida títulos públicos federais.
- *STR e SPB:* O *Sistema de Transferência de Reservas* liquida em tempo real as transferências de grandes valores entre instituições; o SPB agrega esses sistemas e outras câmaras.
- *Pix:* Sistema de pagamentos instantâneos do BCB (24 horas, todos os dias), lançado em novembro de 2020.
- *B3:* Bolsa e balcão organizado; opera câmaras de compensação e liquidação, depositária central e serviços de registro de ativos privados.
- *Câmaras e contraparte central:* Assumem as obrigações entre as partes, reduzindo o risco de contraparte.
- *ANBIMA:* Associação que atua na *autorregulação*, com códigos de conduta, certificação e classificação de fundos.

=== Supervisão prudencial e de conduta

A *supervisão prudencial* verifica capital, liquidez, qualidade dos ativos, governança e gestão de riscos, com base nos padrões de Basileia. A *supervisão de conduta* verifica o tratamento ao cliente: transparência, adequação de produtos (suitability), publicidade e atendimento. O BCB utiliza inspeções, relatórios periódicos, testes de estresse e planos de recuperação e resolução para as instituições sistemicamente relevantes.

=== Resolução de crises bancárias

Quando uma instituição financeira está em dificuldade, a *Lei 6.024/1974* e normas posteriores preveem três regimes, aplicados pelo Banco Central:

#tabela(
  columns: (auto, 1.5fr, 1.3fr),
  header: ([Regime], [Como funciona], [Efeito para o cliente]),
  [Intervenção], [Afasta a administração e nomeia um interventor para tentar recuperar a instituição, por prazo limitado], [Pode haver suspensão temporária de operações],
  [Regime de Administração Especial Temporária (RAET)], [Mantém a instituição em funcionamento sob a direção de um conselho diretor nomeado pelo BC], [Normalmente protege as operações, com regras próprias],
  [Liquidação extrajudicial], [Encerra a atividade; um liquidante vende os ativos e paga os credores segundo a ordem legal], [O FGC paga os créditos garantidos, até o limite],
)

O *FGC* (entidade privada sem fins lucrativos, mantida pelas instituições) garante, até *R\$ 250 mil por CPF ou CNPJ por conglomerado* e *R\$ 1 milhão a cada quatro anos*, depósitos e alguns títulos bancários (ver o capítulo de Renda Fixa). A atuação de crises passadas deixou lições: o *Proer* (1995) e o *Proes* (para bancos estaduais) tentaram evitar corridas bancárias e geraram debates sobre custo fiscal.

*Conferência em fonte oficial (site do FGC, consultado nesta sessão):* confirmados o limite de *R\$ 250.000 por CPF ou CNPJ por instituição ou conglomerado*, o *teto de R\$ 1 milhão em quatro anos* e a lista de produtos garantidos (conta corrente, poupança, CDB, RDB, LCI, LCA, LCD, LH e letras de câmbio) e *não* garantidos (Tesouro Direto, LIG, LF, fundos de renda fixa, debêntures, CRI, CRA, entre outros).

=== Sistema de pagamentos e meios de pagamento

Arranjos de pagamento envolvem *bandeira*, *emissor*, *credenciadora* e *lojista*. As tarifas incluem a *taxa de desconto (MDR)* paga pelo lojista, que remunera credenciador e emissor (*tarifa de intercâmbio*). O BCB regula e supervisiona os arranjos e as instituições de pagamento. O *Open Finance* permite que clientes compartilhem dados e iniciem pagamentos entre instituições com consentimento.

=== Mercado de capitais: quem faz o quê

- *CVM:* Registra emissores e ofertas públicas; edita normas sobre fundos, intermediários, divulgação de informações e governança.
- *B3:* Admite companhias à negociação, define segmentos de listagem (Novo Mercado e outros) e supervisiona a negociação por meio da BSM Supervisão de Mercados.
- *ANBIMA:* Códigos e certificações para instituições e profissionais, classificação de fundos e dados de mercado.
- *Câmara de Arbitragem do Mercado (CAM):* Resolve disputas societárias de companhias do Novo Mercado.

=== Quem autoriza e quem fiscaliza cada atividade

#tabela(
  columns: (1.2fr, 1fr, 1fr),
  header: ([Atividade], [Autorização ou registro], [Fiscalização principal]),
  [Banco, cooperativa, instituição de pagamento], [Banco Central], [Banco Central],
  [Companhia aberta e oferta pública de valores mobiliários], [CVM], [CVM, B3 e BSM],
  [Fundo de investimento], [CVM], [CVM e ANBIMA (autorregulação)],
  [Corretora (CTVM) e distribuidora (DTVM)], [Banco Central e CVM], [Banco Central, CVM e B3],
  [Seguradora e previdência aberta], [SUSEP], [SUSEP],
  [Fundo de pensão], [PREVIC], [PREVIC],
  [Gestor de recursos e analista], [CVM (credenciamento)], [CVM e ANBIMA],
)

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Estrutura do SFN, CMN e BCB], [Lei 4.595/1964],
  [Mercado de valores mobiliários e CVM], [Lei 6.385/1976],
  [Sociedades por ações], [Lei 6.404/1976],
  [Autonomia do Banco Central], [Lei Complementar 179/2021],
  [Intervenção e liquidação extrajudicial], [Lei 6.024/1974 e Decreto-Lei 2.321/1987 (RAET)],
  [Arranjos e instituições de pagamento], [Lei 12.865/2013],
  [Estatuto do FGC], [Resoluções do CMN],
  [Recuperação judicial e falência], [Lei 11.101/2005],
  [Cooperativas de crédito], [Lei Complementar 130/2009],
)

== Matemática do SFN

=== Alavancagem bancária

A alavancagem é $L = "Ativo" / "Patrimônio líquido"$. Um banco com ativo de R\$ 1.000 e PL de R\$ 80 tem $L = 12,5$. Uma perda de $1 / L = 8\%$ do ativo *elimina todo o PL*. Por isso, o capital regulatório é fundamental: quanto maior a alavancagem, menor a margem para absorver perdas.

=== Índice de Basileia

$ "Basileia" = "PR" / "RWA" $
com PR (Patrimônio de Referência, formado por capital principal, capital complementar e nível II) e RWA (ativos ponderados por risco). Um banco com PR de R\$ 12.000 milhões e RWA de R\$ 90.000 milhões tem índice de $13,33\%$, acima do mínimo regulatório de 8% mais adicionais.

=== Multiplicador bancário e spread

Se o banco mantém uma fração $r$ de reservas (voluntárias e compulsórias), cada R\$ 1 depositado gera até $1 / r$ de depósitos totais no sistema. O *spread bancário* é a diferença entre a taxa de empréstimo $i_e$ e a de captação $i_c$: $s = i_e - i_c$. Um exemplo *ilustrativo*: captação a 10% e empréstimo a 20% dão spread de 10 pontos, que remunera *inadimplência* (3,5), *impostos e encargos* (2,0), *custos administrativos* (2,0), *compulsório e outros custos de funding* (1,0) e *margem do banco* (1,5).

=== Concentração bancária (HHI)

O *índice de Herfindahl-Hirschman* mede a concentração de mercado: $"HHI" = sum s_i^2$, com $s_i$ as participações em pontos percentuais. Com cinco bancos de participações 30%, 25%, 20%, 15% e 10%: $"HHI" = 900 + 625 + 400 + 225 + 100 = 2.250$. Pelo critério usual do Cade, 2.250 indica concentração moderada (de 1.500 a 2.500); há critérios mais rígidos, como o das diretrizes dos EUA de 2023, que chamam de altamente concentrado o mercado acima de 1.800.

=== Cobertura do FGC

Para um investidor com saldos $x_k$ em instituições de um mesmo conglomerado, a cobertura é $min(sum x_k, 250.000)$, limitada ainda a R\$ 1.000.000 por pessoa nos últimos quatro anos. Para dois conglomerados distintos, cada um tem seu limite de R\$ 250.000.

== Exemplos Graduados

=== Nível 1 — Quem faz o quê

Você quer saber a quem recorrer em quatro situações: (a) um banco cobra tarifa indevida: *Banco Central* (e Procon); (b) uma gestora de fundos descumpre o regulamento: *CVM*; (c) uma seguradora nega um sinistro devido: *SUSEP* e Justiça; (d) um fundo de pensão está com déficit: *PREVIC*. A meta de inflação é do *CMN*; a Selic é do *Copom* (BCB).

=== Nível 2 — Alavancagem e capital

Banco com ativo de R\$ 1.000, PL de R\$ 80, alavancagem de 12,5 vezes. Uma perda de crédito de 5% do ativo (R\$ 50) reduz o PL a R\$ 30 (queda de 62,5%). O índice de Basileia, com PR de R\$ 12.000 milhões e RWA de R\$ 90.000 milhões, é de 13,33%, mas, se um prejuízo reduzisse o PR em R\$ 4.000 milhões, passaria a 8.000 / 90.000 = 8,89%, bem perto do mínimo.

=== Nível 3 — Cobertura do FGC

Um investidor tem R\$ 150.000 em CDB de um banco do conglomerado X, R\$ 150.000 em LCA de outro banco do mesmo conglomerado X e R\$ 200.000 em CDB do conglomerado Y. Cobertura: conglomerado X: $min(300.000, 250.000) = 250.000$; conglomerado Y: $min(200.000, 250.000) = 200.000$; total de R\$ 450.000 (dentro do teto de R\$ 1 milhão em quatro anos). R\$ 50.000 do conglomerado X ficam sem cobertura.

=== Nível 4 — Comparando regimes de crise

Em uma liquidação extrajudicial, um banco com ativos recuperáveis de R\$ 60 para cada R\$ 100 de depósitos paga primeiro os créditos trabalhistas e garantidos e distribui o saldo; o FGC paga o investidor (até R\$ 250 mil) e *se sub-roga* nos direitos contra a massa liquidanda. Em um RAET, a instituição continua operando sob nova administração: clientes costumam manter a conta, mas há restrições a certas operações. Isso mostra que o FGC *complementa* a supervisão, mas não substitui a análise da solidez da instituição.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Brasil, 1995 — Proer], [Programa de reestruturação do sistema bancário, que envolveu grandes bancos privados em dificuldade], [Estabilidade financeira exige tratar bancos problemáticos; há custo fiscal e risco moral],
  [Brasil, 2004 — Banco Santos], [Intervenção do Banco Central em novembro de 2004, seguida de liquidação extrajudicial e falência em 2005; investidores em CDBs e debêntures subordinadas foram afetados], [Rentabilidade muito acima do mercado deve despertar desconfiança],
  [Brasil, 2010 — Banco PanAmericano], [Fraude contábil revelou rombo bilionário; o FGC emprestou recursos para o controlador, e o banco foi vendido], [Governança, auditoria e fraude contábil podem derrubar um banco],
  [Mundo, 2008 — Lehman Brothers], [A quebra de um grande banco de investimento paralisou o mercado interbancário], [Risco sistêmico exige regras de capital e liquidez mais severas (Basileia III)],
  [Brasil, 2020 e 2021 — Pix e Open Finance], [Novas infraestruturas elevaram a concorrência e reduziram custos de pagamento e de acesso a crédito], [Regulação pode induzir inovação],
  [EUA e Suíça, 2023], [Quebra do Silicon Valley Bank e aquisição do Credit Suisse mostraram riscos de liquidez e de confiança em bancos de médio e grande porte], [Corridas bancárias podem ocorrer em horas na era digital],
  [Brasil, 2021 — Autonomia do BC], [A LC 179/2021 estabeleceu mandatos fixos e objetivos para o Banco Central], [Credibilidade institucional ancora expectativas],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes e datas em fontes primárias antes de citar formalmente.

== Comparativos e Quando Recorrer a Cada Instituição

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Instituição], [Capta], [Concede crédito], [Protegido pelo FGC]),
  [Banco comercial ou múltiplo], [Depósitos, CDB, LCI, LCA], [Sim], [Sim, nos produtos elegíveis],
  [Banco de investimento], [Recursos próprios e de terceiros no mercado], [Sim, para empresas e mercado de capitais], [Conforme o produto],
  [Cooperativa de crédito], [Depósitos dos associados], [Sim, aos associados], [Fundo garantidor próprio (FGCoop)],
  [SCD e SEP], [Capital próprio e de investidores], [Sim, sem captar depósitos], [Não],
  [Instituição de pagamento], [Saldos em conta de pagamento], [Não (em regra)], [Não; saldos são segregados],
  [Corretora], [Não capta], [Intermedia], [Não; custódia protege os ativos],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Situação], [Procure primeiro], [Se não resolver], [Observação]),
  [Reclamação sobre conta ou tarifa bancária], [SAC e ouvidoria do banco], [Banco Central e Procon], [Guarde protocolos],
  [Problema com corretora ou fundo], [Ouvidoria da corretora], [CVM e B3 (MRP em casos previstos)], [Verifique o registro da instituição],
  [Fraude e golpe], [Instituição e polícia], [Banco Central e CVM], [Registre boletim de ocorrência],
  [Plano de previdência], [Ouvidoria da seguradora], [SUSEP ou PREVIC], [Depende de ser aberta ou fechada],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Confundir *órgão normativo* (CMN) com *supervisor* (BCB): o CMN edita regras; o BCB as executa e fiscaliza.
2. Achar que a CVM fiscaliza bancos ou que o BCB fiscaliza ações na bolsa.
3. Pensar que o FGC é um órgão público ou garante qualquer produto.
4. Tratar a ANBIMA como autarquia estatal; é uma associação privada de autorregulação.
5. Assumir que "banco" e "corretora" têm as mesmas proteções.
6. Ignorar o conglomerado e o limite compartilhado do FGC.
7. Confundir a *Selic meta* (Copom) com a *meta de inflação* (CMN).
8. Pensar que os saldos em instituições de pagamento são cobertos pelo FGC.

*Casos-limite*
- *Instituições com mais de uma atividade:* um banco múltiplo pode ser supervisionado pelo BCB (atividade bancária) e pela CVM (distribuição e fundos).
- *Fundo gerido por banco:* é supervisionado como fundo pela CVM, mas o administrador também está sujeito ao BCB.
- *Produtos híbridos:* previdência em fundos e seguros de vida têm regras da SUSEP e da CVM.
- *Fintechs:* uma "conta digital" pode ser uma conta de pagamento (sem FGC) ou uma conta de depósito de um banco (com FGC); verifique o tipo.
- *Criptoativos:* a regulação foi atribuída ao Banco Central para prestadoras de serviços de ativos virtuais; a CVM atua quando o ativo for valor mobiliário.
- *Mudança de regras:* normas do CMN e da CVM são alteradas com frequência.

== Exercícios

*Nível 1 — Básico*
1. Quais são os três órgãos normativos do SFN e o que regula cada um?
2. Qual entidade supervisiona os fundos de investimento?
3. Quem define a meta de inflação e quem define a meta da Selic?
4. A ANBIMA é um órgão público? Justifique.
5. Qual instituição fiscaliza as seguradoras e quem fiscaliza os fundos de pensão?
6. Cite três funções do Banco Central.
7. Qual a cobertura do FGC por CPF e por conglomerado?
8. Qual a diferença entre banco comercial e banco de investimento?

*Nível 2 — Intermediário*
9. Um banco tem ativo de R\$ 1.000 e PL de R\$ 80. Calcule a alavancagem e a perda que zera o PL.
10. PR de R\$ 12.000 milhões e RWA de R\$ 90.000 milhões: qual o índice de Basileia?
11. Calcule o HHI de um mercado com cinco bancos de participações 30%, 25%, 20%, 15% e 10%.
12. Um investidor tem R\$ 150.000 em um banco do conglomerado X, R\$ 150.000 em outro banco do mesmo conglomerado e R\$ 200.000 em outro conglomerado. Qual a cobertura do FGC?
13. Spread: captação a 10% e empréstimo a 20%; liste componentes típicos do spread.
14. Em que situações o BCB aplica intervenção, RAET e liquidação extrajudicial?
15. Quem autoriza o funcionamento de uma corretora (CTVM)?
16. Diferencie supervisão prudencial e de conduta.

*Nível 3 — Avançado*
17. Explique por que o capital regulatório é mais importante em bancos do que em empresas industriais.
18. Mostre que, com reserva $r$, o multiplicador bancário é $1 / r$ somando uma P.G.
19. Discuta os prós e contras de um sistema de garantia de depósitos (risco moral).
20. Uma fintech oferece "conta digital" com rendimento de 105% do CDI. Que perguntas você faria antes de depositar R\$ 200.000?
21. Por que a autonomia do Banco Central pode reduzir o prêmio de risco do país?
22. Compare uma instituição de pagamento e um banco quanto à proteção dos recursos do cliente.

== Gabarito Comentado

*Nível 1*
1. *CMN* (moeda, crédito, instituições financeiras), *CNSP* (seguros privados, capitalização e previdência aberta) e *CNPC* (previdência complementar fechada).
2. A *CVM*.
3. A *meta de inflação* é do CMN; a *meta da Selic*, do Copom (BCB).
4. *Não*: a ANBIMA é uma associação *privada* de autorregulação.
5. Seguradoras: *SUSEP*; fundos de pensão: *PREVIC*.
6. Por exemplo: executar a política monetária, supervisionar bancos, gerir as reservas internacionais, operar o STR e o Pix, emitir moeda.
7. Até *R\$ 250 mil* por CPF/CNPJ e por conglomerado, com teto global de *R\$ 1 milhão* a cada 4 anos.
8. O comercial *capta depósitos à vista* e empresta; o de investimento *estrutura operações do mercado de capitais* e não capta depósitos à vista.

*Nível 2*
9. $L = 1.000 / 80 = 12,5$; perda de $1 / 12,5 = 8\%$ do ativo (R\$ 80) zera o PL.
10. $12.000 / 90.000 = 13,33\%$.
11. $900 + 625 + 400 + 225 + 100 = 2.250$.
12. Conglomerado X: $min(300.000, 250.000) = 250.000$; conglomerado Y: R\$ 200.000; total *R\$ 450.000*.
13. Inadimplência, impostos e encargos, custos administrativos, compulsório e custo de funding, e margem do banco.
14. *Intervenção* e *RAET* afastam os administradores e tentam recuperar a instituição (a intervenção suspende os pagamentos; no RAET, a instituição segue operando); a *liquidação extrajudicial* encerra a atividade e paga os credores segundo a ordem legal.
15. O *Banco Central* e a *CVM* (autorização e registro), com a B3 como entidade administradora de mercados e supervisão.
16. *Prudencial:* solidez financeira (capital, liquidez, riscos). *Conduta:* tratamento ao cliente (transparência, adequação, publicidade).

*Nível 3*
17. Bancos são muito mais alavancados (10 a 15 vezes) e financiados por depósitos à vista, que podem ser sacados de uma vez; pequenas perdas consomem o PL, e falhas contaminam o sistema.
18. Cada R\$ 1 gera R\$ $(1 - r)$ de empréstimo, que volta como depósito, e assim por diante: $1 + (1 - r) + (1 - r)^2 + dots.c = 1 / (1 - (1 - r)) = 1 / r$.
19. *Prós:* evita corridas bancárias e protege pequenos poupadores. *Contras:* risco moral (depositantes e bancos assumem mais risco); por isso há limites, supervisão e contribuições proporcionais ao risco.
20. Pergunte: é *banco* ou *instituição de pagamento*? Os recursos são *cobertos pelo FGC*? Qual a *autorização* do BCB? Quem é o emissor do produto e qual o risco de crédito? Qual o *histórico* e a solidez (índice de Basileia)? O valor excede o limite do FGC?
21. Mandatos fixos e independência reduzem a interferência política, tornando a meta de inflação mais crível e ancorando as expectativas; isso tende a reduzir o prêmio de risco e o custo de capital.
22. No banco, os depósitos são passivos do banco e, nos produtos elegíveis, protegidos pelo FGC até o limite. Na instituição de pagamento, os saldos devem ser mantidos em contas segregadas (por exemplo, em títulos públicos ou no Banco Central), mas *não há FGC*; o risco recai sobre a segregação correta dos recursos.


== Concentração Bancária e Fusões: Calculando o HHI

=== O índice

O *índice de Herfindahl-Hirschman (HHI)* soma o quadrado das participações de mercado (em %): $ "HHI" = sum s_i^2 $, de 0 (concorrência perfeita) a 10.000 (monopólio). Considere um mercado regional de crédito com cinco bancos de participações 30%, 25%, 20%, 15%, 10%. O HHI é de $30^2 + 25^2 + 20^2 + 15^2 + 10^2 = 2.250$. Se os dois menores bancos (15% e 10%) se *fundem*, a nova participação é de 25%, e o HHI passa a $2.550$: um aumento de *300 pontos*, igual a $2 times 15 times 10 = 300$ (o dobro do produto das participações dos que se fundem).

=== Como as autoridades usam

As autoridades de defesa da concorrência (no Brasil, o CADE, com participação do Banco Central na análise de fusões bancárias) usam o *nível* do HHI e o *aumento* causado pela fusão como *triagem*: fusões que elevam muito um índice já alto *merecem análise detalhada*, com atenção a barreiras à entrada, *poder de preço* (spreads, tarifas), *eficiências* e *potencial de entrada* de fintechs e cooperativas. O mercado relevante (produto e geografia) é decisivo: um banco pequeno no país pode ser dominante em uma cidade ou em um produto (crédito consignado, por exemplo). Os limites de referência usados pelas autoridades e os critérios de notificação devem ser conferidos na regulamentação vigente. Os números são ilustrativos.

== Compulsório e Spread: o Efeito de Segurar Parte do Depósito

=== A conta de um depósito de R\$ 1.000

Um banco capta R\$ 1.000 em depósitos a um custo de 10% ao ano e empresta a 22% ao ano. Se parte do depósito precisa ser mantida como *compulsório* (reserva obrigatória no Banco Central, aqui sem remuneração para simplificar), apenas o restante pode ser emprestado. O resultado financeiro por R\$ 1.000 de depósito é:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Compulsório], [Valor emprestado], [Resultado financeiro anual], [Margem sobre o depósito]),
  [0%], [R\$ 1.000], [R\$ 120], [12,0%],
  [10%], [R\$ 900], [R\$ 98], [9,8%],
  [20%], [R\$ 800], [R\$ 76], [7,6%],
  [30%], [R\$ 700], [R\$ 54], [5,4%],
)

=== O que a tabela mostra

Quanto *maior* o compulsório, *menor* a parcela do depósito que rende juros, e a margem cai: com compulsório de 20%, o resultado é de R\$ 76, contra R\$ 120 sem compulsório. Para manter o resultado do caso sem compulsório, o banco teria de cobrar 27,50% nos empréstimos (em vez de 22%) com compulsório de 20%, ou 31,43% com 30%. Esse *efeito cunha* é uma das razões pelas quais o compulsório *encarece o crédito*, e por isso a sua *remuneração* (parcial ou total) e as *alíquotas* variam como instrumento de política monetária e prudencial. Os números são ilustrativos; as regras de compulsório devem ser conferidas na regulamentação do Banco Central.

== Estudo de Caso Resolvido: Organizando Aplicações em Torno do FGC

*Situação.* Uma investidora tem R\$ 500.000 em produtos bancários: R\$ 180.000 em CDB e R\$ 120.000 em LCI no *Banco A* (conglomerado X), e R\$ 200.000 em CDB no *Banco B* (conglomerado Y).

*Passo 1 — Cobertura atual.* Conglomerado X: $min(300.000, 250.000) = 250.000$; conglomerado Y: $min(200.000, 250.000) = 200.000$; total coberto de R\$ 450.000 (dentro do teto de R\$ 1 milhão em 4 anos). *Descoberto:* R\$ 50.000 no conglomerado X.

*Passo 2 — Reorganização.* Resgatar R\$ 50.000 do Banco A e aplicar em um *terceiro conglomerado* (Z) deixa X com R\$ 250.000, Y com R\$ 200.000 e Z com R\$ 50.000: todo o patrimônio (R\$ 500.000) fica coberto. Cuidados: o *resgate do CDB antes do vencimento* pode trazer perda ou não ser permitido (verifique carência), e *LCI* tem prazo mínimo.

*Passo 3 — Risco além do FGC.* A cobertura protege contra a *liquidação do banco*, não contra a *oscilação de preço* nem contra produtos *não elegíveis* (debêntures, fundos, COE, LF). Também há o *tempo de pagamento* (o FGC leva alguns dias ou semanas) e o limite de R\$ 1 milhão por pessoa em 4 anos, somando todas as instituições.

*Passo 4 — Análise de solidez.* Avalie *índice de Basileia*, *inadimplência*, *liquidez* e *concentração do funding*; evite taxas muito acima do mercado (por exemplo, CDB de 140% do CDI de banco pequeno), que podem refletir risco elevado. O FGC é um *seguro*, não um sinal de qualidade.

*Conclusão.* Diversificar por *conglomerado* (não por banco) e manter o total por conglomerado ≤ R\$ 250.000 maximiza a cobertura; o resto exige análise de crédito.

== Resumo e Leituras Recomendadas

#checklist[
  - O SFN tem três níveis: órgãos normativos (CMN, CNSP, CNPC), supervisores (BCB, CVM, SUSEP, PREVIC) e operadores; ANBIMA e B3 completam com a autorregulação e a infraestrutura.
  - Quem edita norma não é quem fiscaliza: o CMN define a meta de inflação; o BCB executa a política monetária e supervisiona bancos; a CVM cuida do mercado de capitais.
  - Basileia (PR ÷ RWA) e alavancagem mostram a solidez de um banco; HHI mede concentração.
  - Intervenção, RAET e liquidação extrajudicial são os regimes de crise; o FGC cobre produtos bancários elegíveis até R\$ 250 mil por conglomerado.
  - Verifique sempre o *tipo* de instituição e a *autorização* antes de investir ou depositar.
]

*Leituras recomendadas*
- ASSAF NETO, Alexandre. _Mercado Financeiro_. Atlas.
- FORTUNA, Eduardo. _Mercado Financeiro: Produtos e Serviços_. Qualitymark.
- MISHKIN, Frederic. _Moedas, Bancos e Mercados Financeiros_. LTC.
- Banco Central do Brasil: _Relatório de Estabilidade Financeira_ e _Relatório de Economia Bancária_.
- Portais: BCB, CVM, SUSEP, PREVIC, B3, ANBIMA e FGC.
