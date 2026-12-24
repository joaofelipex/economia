#import "estilo.typ": *

= Parte I --- Fundamentos Econômicos e Institucionais

#atencao[
  #strong[Sobre os dados numéricos.] Os níveis de juros, inflação e demais indicadores usados nos capítulos e exemplos são ilustrativos ou datados, e servem para mostrar o funcionamento dos mecanismos; não pretendem refletir a situação corrente, que muda a cada reunião e divulgação. Para valores e normas vigentes, consulte as páginas oficiais do Banco Central, do Conselho Monetário Nacional e da CVM.
]

== Capítulo 1 --- O sistema financeiro e sua função econômica
#objetivos[
  - Descrever as seis funções do sistema financeiro e explicar por que existem intermediários.
  - Analisar uma corrida bancária e calcular seu limiar.
  - Aplicar seleção adversa e risco moral a mercados de crédito e de seguro.
]


=== 1.1 Funções do sistema financeiro

Uma economia sem sistema financeiro obrigaria cada agente a financiar seus projetos apenas com a própria poupança. Famílias com renda corrente superior ao consumo (unidades superavitárias) coexistiriam com empresas e governos cujas oportunidades de investimento excedem sua poupança (unidades deficitárias), sem meio de transferir recursos entre si. A perspectiva #emph[funcional] de Merton e Bodie organiza as atividades do sistema em seis funções, mais estáveis no tempo que as instituições que as desempenham:

#table(
  columns: (1.2fr, 1.6fr, 1.2fr),
  table.header([Função], [Descrição], [Exemplos]),
  [Sistema de pagamentos], [Compensar e liquidar transações de bens, serviços e ativos.], [Transferências eletrônicas, cartões, câmaras de liquidação.],
  [Agregação de recursos], [Reunir pequenos montantes para financiar projetos grandes e indivisíveis.], [Bancos, fundos, ofertas de ações e debêntures.],
  [Transferência de recursos no tempo, no espaço e entre setores], [Permitir poupar, tomar crédito, investir em outra região ou setor.], [Crédito, poupança, investimento no exterior.],
  [Gestão de risco], [Transferir, dividir e diversificar riscos.], [Seguros, derivativos, diversificação de carteiras.],
  [Informação de preços], [Produzir preços que coordenam decisões descentralizadas.], [Preços de ações, taxas de juros, câmbio.],
  [Tratamento de incentivos], [Reduzir problemas de informação assimétrica entre as partes.], [Garantias, #emph[covenants], rating, auditoria.],
)

#strong[Finanças e crescimento.] A literatura associa a profundidade financeira a maior acumulação de capital e a melhor alocação entre projetos: King e Levine (1993) encontram que o nível inicial de desenvolvimento financeiro prevê o crescimento subsequente em amostras de países, e Rajan e Zingales (1998) mostram que indústrias mais dependentes de financiamento externo crescem mais em países de sistema financeiro mais desenvolvido. A direção de causalidade é debatida, e há evidência de #emph[rendimentos decrescentes] e até de efeito negativo quando o setor financeiro se torna muito grande em relação ao produto (Arcand, Berkes e Panizza, 2015).

=== 1.2 Financiamento direto e indireto

No #strong[financiamento direto], poupadores adquirem valores mobiliários emitidos por tomadores (ações, debêntures) em mercados de capitais. No #strong[financiamento indireto], um intermediário (banco, seguradora, fundo) capta de poupadores e empresta a tomadores, assumindo análise de crédito, monitoramento e transformação de prazos. Sistemas financeiros diferem na importância relativa de cada via: sistemas #emph[baseados em bancos] (Alemanha, Japão) e sistemas #emph[baseados em mercado] (Estados Unidos, Reino Unido). O Brasil tem sistema misto, com forte presença de bancos e de crédito direcionado (por exemplo, por bancos públicos e de desenvolvimento) e mercado de capitais em expansão.

#strong[Por que existem intermediários.] A teoria oferece três explicações complementares:

- *Custos de transação e de escala*: um banco aplica a análise de crédito a muitos clientes, diluindo o custo.
- *Monitoramento delegado* (Diamond, 1984): em vez de cada poupador monitorar o tomador, a tarefa é delegada a um intermediário, que a executa uma vez. A confiabilidade do intermediário vem da diversificação do seu portfólio de empréstimos.
- *Transformação de liquidez* (Diamond e Dybvig, 1983): depositantes querem liquidez e projetos exigem prazo; o banco oferece depósitos à vista e financia ativos ilíquidos.

=== 1.3 Corridas bancárias e fragilidade

A transformação de liquidez gera fragilidade. No modelo de Diamond e Dybvig há dois equilíbrios: um em que só quem precisa de liquidez saca, e outro em que todos sacam por medo de que os outros saquem, #emph[profecia autorrealizável].

#exemplo("limiar de uma corrida")[
  Um banco aplica R\$ 1 por depositante em um projeto que rende 1,20 no segundo período, mas que, se liquidado antes, rende só 0,70 por real. O contrato promete 1,00 a quem sacar no primeiro período, atendido por ordem de chegada. Se uma fração $f$ dos depositantes saca, o banco deve liquidar $f / "0,70"$ do projeto, restando $1 - f / "0,70"$ para render 1,20 e pagar $1 - f$ aos demais: o banco é solvente se $(1 - f / "0,70") times "1,20" >= 1 - f$, isto é, $f <= "0,20" / ("1,20" / "0,70" - 1) = "28%"$. Se mais de 28% sacarem, o banco não consegue pagar todos, e então é racional para cada depositante sacar também: o saque de uma minoria desencadeia a corrida.
]

#mercado[
  #strong[Duas corridas reais.] No Brasil, em 1995, o Banco Econômico sofreu intervenção do Banco Central (11 de agosto) e, em novembro, o Banco Nacional entrou em regime de administração especial temporária. O governo respondeu com o PROER (Medida Provisória 1.179 e Resolução CMN 2.208, de 3 de novembro de 1995, depois convertida na Lei 9.710/1998), que financiava a reorganização de bancos e a transferência de depósitos a instituições mais sólidas, com o objetivo declarado de evitar o pânico entre depositantes. Em 2023, nos Estados Unidos, o Silicon Valley Bank perdeu mais de US\$ 40 bilhões de depósitos em um só dia (9 de março), segundo a revisão do Federal Reserve, e foi fechado no dia seguinte. Parte relevante dos depósitos não era segurada, e as retiradas eram feitas por meios eletrônicos: a corrida do modelo de Diamond e Dybvig, em velocidade digital.
]

As respostas institucionais são o #strong[seguro de depósitos] (no Brasil, o Fundo Garantidor de Créditos, Capítulo 7) e o #strong[emprestador de última instância] (o banco central), que removem o incentivo à corrida. Ambos criam #emph[risco moral]: bancos e depositantes assumem mais risco por saberem do amparo, razão pela qual vêm acompanhados de regulação prudencial (exigências de capital e de liquidez, Capítulo 2).

#fig("fig01_corrida", [Limiar de uma corrida bancária (exemplo da seção 1.3). Se mais de 28% dos depositantes sacarem no primeiro período, o valor disponível cai abaixo do devido aos demais.])

=== 1.4 Informação assimétrica

A hipótese de mercados perfeitos supõe que todos têm a mesma informação. Quando uma parte sabe algo que a outra não sabe, surgem dois problemas.

#definicao("seleção adversa")[
  Situação em que, antes da transação, a parte menos informada não distingue qualidades diferentes e oferece um preço médio, que afasta as contrapartes de melhor qualidade. Akerlof (1970) ilustra com o mercado de carros usados.
]

#exemplo("o mercado de limões (Akerlof)")[
  A qualidade $q$ de um carro é uniforme em $[0, 1]$. O vendedor avalia o carro em $q$; o comprador, em $"1,5" q$, mas só observa $q$ após a compra. Ao preço $p$, vendem apenas os carros com $q <= p$; a qualidade média dos ofertados é $p / 2$, e o comprador paga no máximo $"1,5" times p / 2 = "0,75" p < p$. Nenhum preço positivo sustenta uma transação: o mercado desaparece, embora toda venda fosse benéfica sob informação completa.
]

Stiglitz e Weiss (1981) aplicam a lógica ao crédito: um aumento da taxa de juros afasta os tomadores seguros e deixa os mais arriscados, de modo que o retorno esperado do banco pode #emph[cair] com a taxa. O resultado é o #strong[racionamento de crédito]: a oferta não equilibra a demanda por meio do preço.

#definicao("risco moral")[
  Situação em que, depois da transação, a ação de uma parte não é observável pela outra, e o contrato muda seus incentivos. Um tomador que recebe financiamento pode assumir projetos mais arriscados, pois os ganhos são seus e parte das perdas recai sobre o credor (Jensen e Meckling, 1976; Capítulo 14).
]

Respostas institucionais: garantias e retenção de risco (#emph[skin in the game]), cláusulas contratuais (#emph[covenants]), reputação e relacionamento, classificação de risco, auditoria e exigências de divulgação. Elas explicam, por exemplo, a existência de crédito garantido, de #emph[covenants] em debêntures e de regulação de transparência.

=== 1.5 Preços, informação e liquidez

#strong[Preços como sinais.] Hayek (1945) observa que o sistema de preços agrega informação dispersa que nenhum indivíduo possui. Em mercados financeiros, preços de ações e de títulos incorporam expectativas sobre fluxos futuros e riscos (Capítulo 11). Grossman e Stiglitz (1980) mostram que preços não podem refletir toda a informação, pois ninguém teria incentivo a produzi-la.

#strong[Mercado primário e secundário.] No #emph[primário], o emissor vende pela primeira vez o valor mobiliário e recebe os recursos. No #emph[secundário], investidores negociam entre si, e o emissor não recebe recursos; mas um secundário líquido reduz o prêmio de liquidez exigido no primário.

#strong[Liquidez.] A liquidez de um mercado tem três dimensões (Kyle, 1985): #emph[estreiteza] (diferença entre preços de compra e de venda, o #emph[spread]), #emph[profundidade] (volume que pode ser negociado sem mover o preço) e #emph[resiliência] (rapidez com que o preço retorna ao valor após um choque). O custo de liquidez reduz o valor dos ativos: Amihud e Mendelson (1986) mostram que o retorno exigido aumenta com o #emph[spread] e diminui com o prazo de manutenção. Com spread relativo de 1%, um investidor que mantém o ativo por 1 ano paga um custo anualizado de 1%; se mantém por 5 anos, 0,2% ao ano. Ativos mais líquidos atraem investidores de horizonte curto, e ativos ilíquidos devem oferecer prêmio.

=== 1.6 Instabilidade financeira e regulação

Crises financeiras são recorrentes (Kindleberger, 1978; Reinhart e Rogoff, 2009). O ciclo estilizado de Minsky: períodos de estabilidade estimulam a tomada de risco e a alavancagem, e tornam o sistema frágil a choques. Mecanismos de amplificação incluem #emph[fire sales] (vendas forçadas que derrubam preços e reduzem garantias), contágio entre instituições, ciclos de crédito e retirada de liquidez. A regulação prudencial (Capítulo 2) e a de conduta (Capítulo 19) respondem a essas falhas. A crise financeira global de 2007--2009 reforçou a regulação de capital e de liquidez, a supervisão de instituições sistêmicas e a infraestrutura de mercado, como as contrapartes centrais (Capítulo 18).

=== 1.7 Tecnologia e inovação financeira

A inovação reduz custos e amplia o acesso, mas também cria riscos novos. No Brasil, o #emph[Pix], sistema de pagamentos instantâneos do Banco Central lançado em 2020, mudou a infraestrutura de pagamentos, e o #emph[open finance] permite o compartilhamento de dados, com consentimento do cliente, entre instituições. Do ponto de vista econômico, a tecnologia reduz custos de transação e de informação; do ponto de vista regulatório, exige proteção de dados, segurança cibernética e regras de neutralidade.

#resumo[
  O sistema financeiro realiza seis funções: pagamentos, agregação, transferência no tempo e no espaço, gestão de risco, produção de preços e tratamento de incentivos. Intermediários existem por escala, monitoramento delegado e transformação de liquidez; esta última gera fragilidade (corridas, com limiar de 28% no exemplo), que o seguro de depósitos e o emprestador de última instância mitigam ao custo de risco moral. Seleção adversa (Akerlof) e risco moral explicam garantias, contratos, racionamento de crédito e regulação de transparência. A liquidez tem três dimensões e tem preço. Crises financeiras motivam a regulação.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Tratar o intermediário como mera ponte de recursos: ele cria informação (monitoramento) e transforma prazos e liquidez, e é daí que vêm tanto o valor quanto a fragilidade.
  - Achar que o seguro de depósitos elimina o risco do sistema: ele evita a corrida, mas cria risco moral, e por isso vem com regulação prudencial.
  - Confundir falta de liquidez com insolvência numa corrida bancária: um banco solvente pode quebrar se todos sacarem ao mesmo tempo.
]

#exercicios[
  + Associe cada instrumento à função (de Merton e Bodie) que desempenha: seguro de vida, depósito à vista, ação listada em bolsa, contrato futuro de dólar.
  + No exemplo da corrida bancária, recalcule o limiar $f$ se o projeto liquidado antes rendesse 0,80 em vez de 0,70. O que acontece com a fragilidade?
  + Se o comprador avalia o carro em $"1,2" q$ (em vez de $"1,5" q$), há alguma faixa de preço com transação? E se avaliar em $2 q$?
  + Explique, usando seleção adversa, por que uma taxa de juros elevada pode reduzir o retorno esperado do banco.
  + Dê um exemplo de risco moral em um contrato de seguro e uma cláusula que o atenue.
  + Um ativo tem spread relativo de 2%. Calcule o custo anualizado de liquidez para horizontes de 1, 4 e 10 anos.
  + Descreva dois mecanismos de amplificação de uma crise financeira.
  + Por que o seguro de depósitos, ao reduzir a corrida, pode aumentar a assunção de risco pelos bancos?
  + Um banco tem depósitos de 100, ativos líquidos de 15 e ativos ilíquidos de 85, que, se vendidos antes do vencimento, valem 75% do valor de face. Que fração dos depósitos pode ser sacada sem que o banco precise vender ativos com perda? O que acontece com os demais depositantes se o saque for maior?
]

== Capítulo 2 --- Estrutura institucional do mercado financeiro brasileiro
#objetivos[
  - Mapear o SFN em órgãos normativos, supervisores e operadores, com as competências do CMN, do BCB e da CVM.
  - Explicar o capital bancário, a autonomia do Banco Central e o papel do FGC.
  - Descrever a infraestrutura de mercado: B3, Tesouro, sistema de pagamentos.
]


=== 2.1 O Sistema Financeiro Nacional

O Sistema Financeiro Nacional (SFN) é o conjunto de instituições, normas e infraestruturas que canalizam poupança para investimento e regulam o crédito, os pagamentos e os mercados. Organiza-se em três níveis: #strong[órgãos normativos], que editam as regras gerais; #strong[entidades supervisoras], que fiscalizam e fazem cumprir as normas; e #strong[operadores], que atuam no mercado. A lógica é a separação entre quem edita a regra, quem a fiscaliza e quem a pratica.

#table(
  columns: (auto, 1.1fr, 2fr),
  table.header([Nível], [Entidade], [Papel resumido]),
  [Normativo], [Conselho Monetário Nacional (CMN)], [Formula a política da moeda e do crédito, define diretrizes do sistema financeiro e a meta de inflação. Tem três membros: o Ministro da Fazenda (que o preside), o Ministro do Planejamento e Orçamento e o presidente do Banco Central (Lei 9.069/1995).],
  [Normativo], [CNSP; CNPC], [Normas de seguros privados e de previdência complementar fechada, respectivamente.],
  [Supervisor], [Banco Central do Brasil (BCB)], [Política monetária, supervisão prudencial de bancos, sistema de pagamentos, câmbio, estabilidade financeira.],
  [Supervisor], [Comissão de Valores Mobiliários (CVM)], [Mercado de valores mobiliários: companhias abertas, fundos, intermediários, ofertas, divulgação.],
  [Supervisor], [Susep; Previc], [Seguros e previdência aberta (Susep); previdência fechada (Previc).],
  [Operadores], [Bancos, corretoras, distribuidoras, gestoras, seguradoras, entidades de previdência], [Intermediação, distribuição e gestão de recursos.],
  [Infraestrutura], [B3; câmaras de compensação; depositária central; sistema de pagamentos], [Negociação, registro, depósito central, compensação e liquidação (Capítulo 18).],
)

#strong[A autonomia do Banco Central.] A Lei Complementar 179/2021 estabelece a autonomia do Banco Central: o presidente e os diretores têm mandatos fixos, o do presidente de quatro anos, que começa em 1º de janeiro do terceiro ano do mandato do Presidente da República, e os dos diretores escalonados, com dois diretores iniciando mandato a cada ano (a diretoria tem nove membros, e é admitida uma recondução); a exoneração só ocorre nas hipóteses previstas em lei. O objetivo fundamental é assegurar a estabilidade de preços, e, sem prejuízo dele, zelar pela estabilidade e a eficiência do sistema financeiro, suavizar as flutuações do nível de atividade e fomentar o pleno emprego. A razão econômica é a #emph[inconsistência temporal]: governos têm incentivo a inflar a economia no curto prazo, e uma autoridade monetária com horizonte e mandato independentes ancora as expectativas de inflação (Kydland e Prescott, 1977; Rogoff, 1985). A lei foi questionada no Supremo Tribunal Federal (ADI 6.696); confira o estado da ação.

#fig("fig02_sfn", [Estrutura do Sistema Financeiro Nacional: órgãos normativos, entidades supervisoras, operadores e infraestrutura de mercado.])

#strong[Marcos institucionais.] O desenho atual é resultado de reformas sucessivas: a Lei 4.595/1964 criou o Conselho Monetário Nacional e o Banco Central; a Lei 4.728/1965 disciplinou o mercado de capitais; as Leis 6.385 e 6.404, de 1976, criaram a CVM e reformaram a lei das sociedades por ações; o PROER (1995) reestruturou bancos em crise; o Decreto 3.088/1999 instituiu o regime de metas para a inflação; a Resolução CMN 4.958/2021 e normas anteriores incorporaram Basileia III; o Pix foi lançado em 2020; e a Lei Complementar 179/2021 deu autonomia ao Banco Central.

#fig("fig34_linha_tempo", [Linha do tempo de marcos institucionais do sistema financeiro brasileiro (1964 a 2021).])

=== 2.2 Instituições financeiras e o capital bancário

#strong[Bancos.] Instituições que captam depósitos à vista e a prazo e concedem crédito. Abrangem bancos comerciais, múltiplos, de investimento, de desenvolvimento e cooperativas de crédito. Estão sujeitos à regulação prudencial baseada nos acordos de Basileia, cujos elementos centrais são:

- *Capital regulatório sobre ativos ponderados pelo risco* (RWA): o banco deve manter capital (principal, nível 1 e total) mínimo em proporção do RWA, mais #emph[colchões] adicionais. Em Basileia III, o mínimo de capital total é de 8% do RWA (no Brasil, o fator de 8% do Patrimônio de Referência consta da Resolução CMN 4.958/2021), e o colchão de conservação é de 2,5%, de modo que a exigência efetiva é de 10,5%; para o capital principal, o mínimo é de 4,5%, ou 7,0% com o adicional de conservação. Há ainda adicionais para instituições sistêmicas e o adicional contracíclico: confira os percentuais vigentes.
- *Liquidez*: o índice de cobertura de liquidez (LCR) exige que o banco tenha ativos líquidos de alta qualidade para cobrir saídas de caixa por trinta dias de estresse, e o índice de financiamento estável (NSFR), que o financiamento de longo prazo seja compatível com os prazos dos ativos.
- *Alavancagem*: limite não ponderado pelo risco, complementar ao capital.

#exemplo("capital e alavancagem")[
  Um banco com RWA de R\$ 1.000 deve manter capital total de pelo menos R\$ 80 (8%), e, com o colchão de conservação, R\$ 105 (10,5%). O capital de R\$ 105 equivale a uma alavancagem aproximada, sobre o RWA, de $1 / "0,105" = "9,5"$ vezes: cada real de capital sustenta cerca de R\$ 9,5 de ativos ponderados. A razão para exigir capital é absorver perdas: quanto mais capital, menor a probabilidade de o banco falhar, e menor o custo de uma falha para depositantes e para o sistema. Exigir mais capital reduz o #emph[risco moral], mas aumenta o custo de intermediação, o que justifica calibrar o nível.
]

#strong[Corretoras e distribuidoras.] Executam ordens de clientes e, em geral, distribuem produtos. #strong[Gestoras] administram carteiras e fundos, com dever fiduciário (Capítulo 19). #strong[Administradores fiduciários] respondem por obrigações regulatórias dos fundos. #strong[Custodiantes] guardam e controlam os ativos. A separação entre quem decide (gestor), quem guarda (custodiante) e quem controla (administrador) é um desenho institucional contra fraude e erro. #strong[Seguradoras e entidades de previdência] captam prêmios e contribuições e investem para pagar obrigações futuras, e são grandes investidores institucionais (Capítulo 17).

#strong[Garantias.] O #strong[Fundo Garantidor de Créditos (FGC)] é uma entidade privada, mantida pelas instituições, que protege depósitos e alguns títulos bancários até limites por titular e por instituição (R\$ 250 mil por CPF ou CNPJ e por instituição, com teto global de R\$ 1 milhão, renovável a cada quatro anos, segundo o portal do investidor do governo federal). Não cobre ações, debêntures, fundos, CRI nem CRA.

=== 2.3 Mercados, bolsa e infraestrutura

A #strong[B3] (formada em 2017 pela fusão da BM&FBOVESPA e da Cetip) administra mercados de bolsa (ações, fundos listados, derivativos) e de balcão organizado, e concentra funções de infraestrutura: negociação, registro de ativos, depositária central, contraparte central e liquidação (Capítulo 18). A integração vertical dessas funções (negociação, #emph[clearing] e custódia sob um mesmo grupo) traz eficiência, pelas economias de escala e de escopo de redes, mas concentra poder de mercado e exige regulação e supervisão, o que é um problema clássico de #emph[monopólio natural] em infraestrutura de redes.

#strong[Primário e secundário.] No mercado primário, as #emph[ofertas públicas] (IPOs, #emph[follow-ons]) e a emissão de debêntures e de valores securitizados (CRI, CRA, cotas de FIDC) captam recursos, regidas pela CVM. No secundário, a bolsa funciona por um livro de ofertas contínuo, com leilões de abertura e de fechamento e mecanismos de proteção (#emph[circuit breakers]). #strong[Formadores de mercado] contratados pelos emissores fornecem liquidez, e a negociação algorítmica e de alta frequência é parte relevante do volume.

#strong[Dívida pública e Tesouro.] O Tesouro Nacional emite os títulos públicos federais (LTN, NTN-F, NTN-B, LFT; Capítulo 5), que são distribuídos a investidores institucionais em leilões e ao varejo no Tesouro Direto. O Banco Central conduz operações de mercado aberto com títulos públicos para implementar a política monetária (Capítulo 3).

#strong[Sistema de pagamentos.] O Sistema de Pagamentos Brasileiro compreende o sistema de transferência de reservas (liquidação bruta em tempo real entre instituições, em moeda do banco central), as câmaras de compensação e, para o varejo, as transferências instantâneas do Pix, disponíveis em tempo integral. A estabilidade e a eficiência do sistema de pagamentos são um objetivo do Banco Central.

#exemplo("custos de negociação (valores hipotéticos)")[
  Cada operação de ação tem custo de 0,3% (corretagem, taxas da bolsa e metade do #emph[spread]). Uma carteira que gira 200% ao ano faz, em termos de valor, dois ciclos completos de compra e venda, ou 4 operações de 100% cada, e paga $4 times "0,3%" = "1,2%"$ ao ano em custos de transação. Esse custo deve ser compensado pelo retorno esperado adicional da estratégia: uma estratégia com giro alto precisa de #emph[alfa] bruto acima dos custos (Capítulo 16).
]

=== 2.4 Segmentos do mercado e produtos

Pelo lado dos produtos, o mercado se divide em:

- *Mercado monetário*: títulos de curto prazo e operações compromissadas, em que bancos e o Tesouro administram a liquidez.
- *Mercado de crédito*: empréstimos bancários, crédito direcionado, crédito privado em mercado de capitais.
- *Mercado de capitais*: ações, debêntures, securitização.
- *Mercado de câmbio*: compra e venda de moeda estrangeira; regime flutuante.
- *Mercado de derivativos*: contratos futuros, opções, swaps (Capítulos 13 e 14).
- *Mercado de seguros e previdência.*

=== 2.5 Cooperação internacional

A integração financeira exige coordenação. O Comitê de Basileia estabelece padrões prudenciais para bancos; a IOSCO, para valores mobiliários; o Conselho de Estabilidade Financeira (FSB) acompanha o risco sistêmico global; e o GAFI (FATF) define padrões contra a lavagem de dinheiro (Capítulo 19). O Brasil participa desses organismos e incorpora seus padrões na regulação local.

#resumo[
  O SFN separa normatização (CMN), supervisão (BCB, CVM, Susep, Previc) e operação (bancos, gestoras, corretoras, seguradoras). O BCB tem autonomia legal, com mandato fixo e objetivo primário de estabilidade de preços, ancorado na inconsistência temporal. Bancos sujeitam-se a capital (10,5% do RWA no exemplo de Basileia III) e liquidez; o FGC protege depósitos até limites. A B3 concentra infraestrutura de mercado; o Tesouro emite a dívida pública; o sistema de pagamentos inclui o Pix. A coordenação internacional define padrões que a regulação local incorpora.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Confundir os papéis: o Conselho Monetário Nacional normatiza, o Banco Central supervisiona instituições bancárias e a CVM regula o mercado de valores mobiliários.
  - Supor que a autorregulação (ANBIMA, B3) tem força de lei: ela vincula os associados e complementa, mas não substitui, a regulação estatal.
  - Acreditar que a cobertura do Fundo Garantidor de Créditos vale para qualquer produto e qualquer valor: há tipos de ativos cobertos e limites por titular.
]

#exercicios[
  + Por que é desejável que o gestor, o custodiante e o administrador de um fundo sejam funções separadas?
  + Um banco tem RWA de R\$ 5.000. Qual o capital mínimo total (8%) e com colchão de conservação (10,5%)? Qual a alavancagem implícita sobre o RWA para o capital com colchão?
  + Qual a razão econômica para a autonomia do Banco Central e a inconsistência temporal que ela mitiga?
  + Um fundo gira sua carteira em 150% ao ano (giro como no exemplo: 100% equivale a uma compra e uma venda integrais da carteira) e o custo por operação é de 0,25%. Estime o custo anual de negociação (usando a mesma lógica do exemplo do texto).
  + Descreva a diferença entre mercado primário e secundário e dê dois exemplos de instrumento em cada um no mercado brasileiro.
  + Por que a integração vertical da infraestrutura de mercado traz eficiência e risco, ao mesmo tempo?
  + Quais ativos o FGC cobre e quais não cobre? Por que a cobertura por limite é um instrumento contra o risco moral?
  + Descreva, em linhas gerais, os três níveis do SFN e dê um exemplo de entidade em cada.
  + Um banco com RWA de R\$ 2.000 tem capital total de R\$ 190. Ele cumpre o mínimo de 8% e o requerimento com colchão de conservação de 10,5%? Qual o déficit ou a folga em reais em cada caso?
]

== Capítulo 3 --- Moeda, juros e política monetária
#objetivos[
  - Distinguir juro nominal, real e ex ante (equação de Fisher) e aplicar a paridade coberta.
  - Explicar o regime de metas contínuas e a transmissão da política monetária.
  - Usar o modelo IS-Phillips-regra de Taylor e relacionar juros, câmbio e política fiscal.
]


=== 3.1 Moeda, base monetária e a taxa de juros como instrumento

A moeda cumpre três funções: meio de troca, unidade de conta e reserva de valor. Os #strong[agregados monetários] (M1, M2 e seguintes) medem o estoque de moeda e de ativos próximos conforme a liquidez. A #strong[base monetária] é o passivo do banco central (papel-moeda emitido e reservas dos bancos). O sistema bancário multiplica a base por meio do crédito: se o público mantém em espécie o equivalente à fração $c$ dos depósitos e os bancos mantêm a fração $r$ dos depósitos em reservas, o #strong[multiplicador monetário] é
$ m = (1 + c) / (c + r). $
Com $c = "20%"$ e $r = "15%"$, $m = "1,20" / "0,35" = "3,43"$: cada real de base gera cerca de R\$ 3,43 de meios de pagamento.

Na prática, os bancos centrais modernos não controlam a quantidade de moeda; controlam a #strong[taxa de juros de curto prazo]. No Brasil, o Comitê de Política Monetária (Copom) fixa a #strong[meta para a taxa Selic], e o Banco Central conduz operações de mercado aberto (em geral, operações compromissadas com títulos públicos) para que a taxa Selic efetiva, média das operações de um dia lastreadas em títulos públicos, fique próxima à meta (em geral, cerca de 0,10 ponto percentual abaixo dela). O #strong[CDI], taxa dos empréstimos interbancários de um dia, é muito próximo da Selic e é a referência da renda fixa privada.

=== 3.2 Taxa nominal, taxa real e a equação de Fisher

#definicao("equação de Fisher")[
  A relação exata entre a taxa nominal $i$, a inflação $pi$ e a taxa real $r$ é
  $ (1 + i) = (1 + r)(1 + pi) quad arrow.r.double quad r = (1 + i) / (1 + pi) - 1. $
  A aproximação $r approx i - pi$ vale para taxas pequenas e erra de modo crescente quando $i$ e $pi$ sobem.
]

A taxa real relevante para decisões é a #strong[ex ante], $r_t = i_t - bb(E)_t [pi_(t+1)]$, que depende de expectativas e não é observável; a #strong[ex post] usa a inflação realizada. A hipótese de Fisher diz que, no longo prazo, a taxa nominal acompanha a inflação esperada, e a taxa real é determinada por fundamentos (produtividade do capital, preferências intertemporais). A #strong[taxa de juros neutra] $r^*$ é a taxa real que não estimula nem desacelera a economia: inobservável, estimada por modelos, e a ideia da taxa "natural" de Wicksell.

#exemplo("juro real ex ante (hipotético)")[
  Com Selic de 13,75% e inflação esperada para os próximos 12 meses de 4,0%, o juro real ex ante é $"1,1375" / "1,04" - 1 = "9,4%"$ ao ano; a aproximação $"13,75" - "4,0" = "9,75"$ superestima em 0,4 ponto. Um juro real ex ante muito acima da taxa neutra estimada indica política monetária contracionista.
]

#strong[Juros e câmbio.] Duas relações conectam taxas de juros entre países. A #strong[paridade coberta de juros] (CIP) é uma relação de arbitragem: $F = S (1 + i) / (1 + i^*)$, em que $S$ é o câmbio à vista, $F$ o a termo, $i$ e $i^*$ as taxas doméstica e externa. A #strong[paridade descoberta de juros] (UIP) afirma que o diferencial de juros iguala a depreciação esperada, mas a evidência empírica a rejeita: moedas de juros altos tendem a #emph[não] se depreciar tanto quanto o diferencial prevê (o "quebra-cabeça do prêmio a termo", Fama, 1984), o que gera retornos de #emph[carry trade].

#exemplo("paridade coberta")[
  Câmbio à vista de R\$ 5,00 por dólar, juro doméstico de 13,75% e externo de 4,5% ao ano (valores hipotéticos). O câmbio a termo de um ano é $F = "5,00" times "1,1375" / "1,045" = $ R\$ 5,44, um prêmio a termo de 8,85%. O prêmio a termo é o diferencial de juros em termos relativos (o "cupom cambial" do mercado é a taxa de juros em dólar implícita nas operações de câmbio a termo).
]

=== 3.3 O regime de metas para a inflação

O Brasil adota, desde 1999, o regime de #strong[metas para a inflação], no qual a meta é um compromisso público e a política monetária ajusta o juro para trazer a inflação projetada à meta. Desde 2025, a meta é #strong[contínua]: o CMN fixou meta de 3,0% para a variação do IPCA em 12 meses, com intervalo de tolerância de 1,5 ponto percentual para mais ou para menos (faixa de 1,5% a 4,5%), apurada todo mês. A meta é considerada descumprida se a inflação ficar fora da faixa por seis meses consecutivos, e mudanças da meta exigem antecedência de 36 meses, segundo as fontes consultadas.

#strong[Comunicação e transparência.] O Copom reúne-se oito vezes por ano, divulga a decisão e a ata, e o Banco Central publica trimestralmente o Relatório de Política Monetária, com projeções. A pesquisa #emph[Focus], que reúne expectativas de analistas, é um termômetro das expectativas do mercado. A comunicação (#emph[forward guidance]) é um instrumento: ao influenciar expectativas de juros futuros, afeta a curva inteira sem alterar a taxa de curto prazo.

#strong[Por que metas.] (i) Ancoram expectativas de inflação, o que reduz o custo de desinflação; (ii) disciplinam a política e permitem avaliação objetiva; (iii) resolvem em parte a inconsistência temporal. Há críticas: a inflação alvo é afetada por choques de oferta que o juro afeta pouco; a política tem defasagens longas; e metas podem ignorar estabilidade financeira.

#mercado[
  #emph[Episódio ilustrativo, sem pretensão de atualidade.] Em 2025 a meta da Selic chegou a 15% ao ano, e em 2026 o Copom iniciou um ciclo de cortes de 0,25 ponto, com a meta em 13,75% ao ano ao fim de novembro de 2026. O episódio exemplifica uma política de juros reais elevados em um regime de metas, com a inflação acima da faixa de tolerância em parte do período. Os valores mudam a cada reunião do Copom; para o histórico, consulte a série oficial do Banco Central.
]

=== 3.4 Um modelo mínimo: IS, Phillips e regra de política

O modelo novo-keynesiano canônico resume a economia em três relações:

$ y_t = bb(E)_t [y_(t+1)] - sigma (i_t - bb(E)_t [pi_(t+1)] - r^*) + u_t quad "(curva IS)" $
$ pi_t = beta bb(E)_t [pi_(t+1)] + kappa y_t + epsilon_t quad "(curva de Phillips)" $
$ i_t = r^* + pi^* + phi_pi (pi_t - pi^*) + phi_y y_t quad "(regra de política)". $
Aqui $y_t$ é o hiato do produto, $pi^*$ a meta, $sigma$ a sensibilidade da demanda ao juro real, $kappa$ a inclinação da curva de Phillips e $u_t$, $epsilon_t$ choques de demanda e de oferta. Um aumento do juro real reduz o hiato do produto (IS) e, por meio dele, a inflação (Phillips), e a expectativa de inflação entra diretamente na Phillips: se está ancorada na meta, a inflação reage menos ao hiato.

#proposicao("princípio de Taylor")[
  Para que a regra de política produza um equilíbrio determinado e estável da inflação, a reação à inflação deve ser maior que um: $phi_pi > 1$. Com $phi_pi < 1$, um aumento da inflação eleva o juro nominal menos que um para um, o juro #emph[real] cai, a demanda sobe e a inflação sobe ainda mais.
]

A regra de Taylor (1993), na forma $i_t = r^* + pi_t + alpha (pi_t - pi^*) + gamma y_t$ (com $phi_pi = 1 + alpha$ e $phi_y = gamma$), com $alpha = gamma = "0,5"$, resume bem a conduta de vários bancos centrais.

#exemplo("regra de Taylor com valores hipotéticos")[
  $r^* = "5%"$, $pi^* = "3%"$, inflação de 4,5%, hiato do produto nulo, $alpha = "0,5"$: $i = 5 + "4,5" + "0,5" times ("4,5" - 3) = "10,25%"$. Se a Selic efetiva fosse 13,75%, o desvio seria de 3,5 pontos acima da prescrição da regra, sinal de política mais restritiva do que a regra simples sugere, ou de $r^*$ mais alto que o suposto. A regra é uma referência de calibragem: o Copom também considera expectativas, hiato, cenário externo e o balanço de riscos, e $r^*$ é incerto (o resultado é sensível a ele).
]

#strong[Curva de Phillips e custo de desinflação.] A relação de curto prazo entre inflação e desemprego é instável e depende das expectativas (Friedman, 1968; Phelps, 1967): se as expectativas são ancoradas, desinflacionar custa menos produto; se não, mais. A razão de sacrifício (pontos de produto perdidos por ponto de inflação reduzido) é menor sob credibilidade alta.

#fig("fig03_taylor", [Princípio de Taylor. Com reação à inflação maior que 1 (φπ = 1,5), o juro real sobe quando a inflação sobe; com φπ = 0,5, cai. Valores hipotéticos: r\* = 5% e meta de 3%.])

=== 3.5 Transmissão e defasagens

A decisão sobre o juro de curto prazo afeta a economia por canais que operam com defasagens longas e variáveis (tipicamente de um a dois anos para o efeito pleno sobre a inflação):

- *Taxa de juros e custo do crédito*: juros mais altos encarecem o crédito e elevam o retorno de poupar.
- *Canal do crédito*: restrições de oferta, deterioração de balanços e do valor de garantias.
- *Câmbio*: diferenciais de juros atraem capital, apreciam a moeda e reduzem a inflação de bens comercializáveis (o repasse cambial é parcial e variável).
- *Expectativas*: a credibilidade da meta ancora as expectativas de inflação.
- *Preços de ativos e riqueza*: juros afetam o valor presente de ativos (Capítulo 12) e, assim, a riqueza e o consumo.

#exemplo("impacto de uma alta de juros no valor de uma ação")[
  Pelo modelo de Gordon, $P = D_1 / (r - g)$. Com $g = "6%"$, uma alta de 1 ponto no custo do capital, de 12% para 13%, reduz o preço de $D_1 / "0,06"$ a $D_1 / "0,07"$, uma queda de 14,3%, porque o desconto de fluxos distantes é sensível à taxa (a duration de ações é alta).
]

=== 3.6 Câmbio, regime cambial e o trilema

O Brasil adota regime de câmbio flutuante, com intervenções ocasionais do Banco Central, em geral por meio de leilões de swaps cambiais (contratos que replicam a variação cambial sem entrega de moeda) e de operações com reservas internacionais. O #strong[trilema da política macroeconômica] afirma que um país não pode ter simultaneamente câmbio fixo, livre mobilidade de capitais e política monetária independente; o Brasil, com câmbio flutuante e mobilidade de capitais, preserva a independência da política monetária. O câmbio é um canal importante de transmissão e uma fonte de choques de inflação, e as reservas internacionais funcionam como seguro contra paradas súbitas de capital.

=== 3.7 Política monetária e política fiscal

A política monetária não opera isolada. Sargent e Wallace (1981) mostram, na "aritmética monetarista desagradável", que, se a política fiscal domina (o déficit é financiado por dívida e depois por moeda), o banco central pode perder o controle da inflação. A trajetória da dívida pública depende do juro real, do crescimento e do resultado primário. Com dívida em proporção $d$ do PIB, juro real $r$ e crescimento real $g$, o superávit primário que estabiliza a razão dívida/PIB é aproximadamente
$ s^* = d (r - g) / (1 + g). $
Para $d = "80%"$, $r = "7%"$ e $g = "2%"$ (valores hipotéticos), $s^* = "0,80" times "0,05" / "1,02" = "3,9%"$ do PIB. Quando $r > g$, só um superávit primário positivo e elevado estabiliza a dívida; quanto maior a dívida e a diferença $r - g$, maior o esforço fiscal exigido. A percepção de insustentabilidade eleva o prêmio de risco, o câmbio e os juros longos, o que reduz a eficácia do juro curto: a política fiscal é, assim, um determinante do nível de juros de equilíbrio.

=== 3.8 A curva de juros como resumo das expectativas

A estrutura a termo (Capítulo 6) sintetiza expectativas de política monetária, prêmios de risco e a demanda por títulos de diferentes prazos. As taxas dos contratos de DI futuro, em particular, são lidas como expectativas da Selic média até o vencimento; uma inclinação positiva sinaliza expectativa de juros maiores ou prêmio de prazo positivo; a inversão da curva é historicamente associada a expectativas de queda de juros ou de desaceleração. O Banco Central olha a curva ao calibrar a comunicação, pois movimentos da curva longa podem reforçar ou neutralizar a ação sobre o juro curto.

#atencao[
  Não confunda a #emph[meta da Selic] (decidida pelo Copom), a #emph[taxa Selic efetiva] (observada) e o #emph[CDI]. Os três andam juntos, mas não são idênticos. Em contratos, leia sempre qual taxa é a referência, e se o juro é nominal ou real.
]

#resumo[
  O banco central controla a taxa de juros de curto prazo, e não a quantidade de moeda. A equação de Fisher relaciona juros nominal, real e inflação; a CIP liga juros e câmbio a termo, e a UIP não se confirma empiricamente. O regime de metas contínuas do Brasil fixa 3% com tolerância de 1,5 ponto e se apoia na credibilidade e na autonomia do BCB. O modelo IS-Phillips-regra de Taylor resume a transmissão, com o princípio de Taylor ($phi_pi > 1$) como condição de estabilidade. A transmissão tem defasagens longas, e o câmbio e a política fiscal condicionam o resultado. A curva de juros incorpora as expectativas.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Confundir a meta da Selic com a taxa efetivamente negociada, ou com o CDI: são taxas próximas, mas distintas.
  - Tratar juro real como observável: o ex-ante depende da inflação esperada, e o ex-post só se conhece depois.
  - Esperar efeito imediato de uma mudança da taxa básica: a transmissão da política monetária opera com defasagens longas e variáveis.
]

#exercicios[
  + Calcule a taxa real exata de um título que paga 14,5% a.a. com inflação de 4,5% a.a. e compare com a aproximação.
  + Com $c = "25%"$ e $r = "10%"$, calcule o multiplicador monetário.
  + Câmbio à vista de R\$ 5,20, juro doméstico de 13% e externo de 4% ao ano. Calcule o câmbio a termo de um ano pela paridade coberta e o prêmio a termo.
  + Com $r^* = "4,5%"$, meta de 3%, inflação de 5%, hiato de +1% e $alpha = beta = "0,5"$, calcule a Selic prescrita pela regra de Taylor.
  + Explique o princípio de Taylor e por que $phi_pi < 1$ pode desestabilizar a inflação.
  + Calcule o superávit primário que estabiliza a dívida para $d = "90%"$, $r = "6%"$ e $g = "1,5%"$. O que acontece se $r$ subir para 8%?
  + Uma ação tem $D_1 = 3$, $g = "5%"$ e $r = "11%"$. Qual o efeito sobre o preço de um aumento de $r$ para 12%?
  + Por que expectativas ancoradas aumentam a eficácia da política monetária e reduzem o custo de desinflação?
  + Descreva três canais de transmissão da política monetária e uma razão pela qual a transmissão é defasada.
  + Por que o regime de câmbio flutuante preserva a independência da política monetária (trilema)?
]
