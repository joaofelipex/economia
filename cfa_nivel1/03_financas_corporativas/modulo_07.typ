#import "../estilo.typ": *
== Módulo 7 --- Modelos de negócio

#objetivos[
  - Descrever um modelo de negócio por seus elementos: cliente, oferta, canal, preço e organização que entrega o valor.
  - Examinar a economia de uma unidade vendida ou de um cliente conquistado e ligá-la ao lucro.
  - Reconhecer estratégias de preço, como discriminação, pacote, lâmina e barbeador, assinatura, freemium e preço dinâmico.
  - Distinguir modelos convencionais de variações como franquia, licenciamento, marca própria, mercado eletrônico e plataforma.
  - Avaliar quando efeitos de rede criam vantagem e quando não.
  - Relacionar o modelo de negócio às necessidades de capital e ao risco.
]

=== 7.1 O que é um modelo de negócio

Duas empresas podem vender café e ter economias inteiramente diferentes. Uma torra grãos e vende a supermercados, em grande volume e com margem pequena. A outra vende máquinas a baixo preço e lucra com cápsulas. O produto é parecido, e o que muda é o modelo.

#definicao("modelo de negócio")[
  O *modelo de negócio* (#emph[business model]) descreve como a empresa cria valor para o cliente, entrega esse valor e captura parte dele como lucro. Responde a quem são os clientes, o que se oferece, por que canal, a que preço, com que recursos e parceiros e com que resultado por unidade vendida.
]

Convém separar três noções. O #emph[modelo] explica a lógica econômica do negócio. A *estratégia* (#emph[strategy]) explica como a empresa pretende vencer os concorrentes, que podem ter o mesmo modelo. O *plano* e as projeções financeiras traduzem os dois em números. Um bom modelo não garante lucro se vários concorrentes o copiam, e uma projeção sem modelo claro é um exercício de planilha.

Para o analista, o modelo é o ponto de partida: indica quais números importam. Em uma empresa de assinatura, a taxa de cancelamento diz mais do que o lucro do trimestre. Em um varejista de desconto, o que decide é o giro do estoque.

=== 7.2 Os elementos

==== Clientes, oferta e canais

*Quem*: segmentos atendidos, que podem ser empresas (#emph[business-to-business], B2B) ou consumidores (#emph[business-to-consumer], B2C), com necessidades, disposição a pagar e custo de conquista diferentes.

*O quê*: o produto ou serviço, inclusive assistência, garantia e conveniência. A descrição deve partir da necessidade do cliente, e não da ficha técnica.

*Onde*: o *canal* (#emph[channel]) liga a empresa ao comprador. Na venda direta, a empresa controla preço, dados e relacionamento, e arca com o custo da força de vendas ou da loja. Com intermediários, como atacadistas, varejistas e agentes, alcança mais pontos e cede parte da margem. Na estratégia *omnichannel*, loja física e digital funcionam como uma só: compra-se em uma, retira-se ou troca-se na outra. No *drop shipping*, o vendedor recebe o pedido e o fornecedor entrega direto ao cliente; dispensa-se o estoque, mas também o controle da entrega.

==== Proposta de valor e cadeia de valor

A *proposta de valor* (#emph[value proposition]) é a combinação de atributos que faz um cliente preferir a empresa às alternativas, dado o preço. A *cadeia de valor* (#emph[value chain]) é o conjunto de atividades internas que produz essa proposta, do recebimento de insumos ao pós-venda, com apoio de tecnologia e pessoal. Não a confunda com a *cadeia de suprimentos* (#emph[supply chain]), que é a sequência de empresas, da matéria-prima ao consumidor final, pela qual o produto passa.

O teste de coerência é simples: as atividades sustentam a promessa? Quem promete entrega em um dia precisa de estoque próximo do cliente. Quem promete o menor preço não pode ter a cadeia mais complexa.

=== 7.3 A economia da unidade

A *lucratividade* depende de quanto cada venda contribui para cobrir os custos fixos. A análise por unidade, chamada *unit economics*, usa a *margem de contribuição* (#emph[contribution margin]), isto é, o preço menos o custo variável.

$ "Ponto de equilíbrio" = "Custos fixos" / ("Preço" - "Custo variável unitário") $

#exemplo("a venda que paga a loja")[
  A Doce Caju vende cestas a \$~40, com custo variável de \$~26. A contribuição é de \$~14, ou 35% do preço. Os custos fixos mensais são de \$~84.000. O ponto de equilíbrio é $"84.000"\/14 = "6.000"$ cestas por mês.

  Com 7.000 cestas, o lucro operacional é $"1.000" times 14 = "14.000"$. Se as vendas aumentarem 10%, para 7.700, o lucro sobe para \$~23.800, aumento de 70%. Essa ampliação é a *alavancagem operacional* (#emph[operating leverage]): custos fixos altos aumentam o ganho na expansão e a perda na retração. Uma redução de preço de 10%, para \$~36, derruba a contribuição para \$~10 e eleva o equilíbrio para 8.400 cestas.
]

Em modelos recorrentes, a unidade relevante é o cliente. Compara-se o *custo de aquisição do cliente* (#emph[customer acquisition cost], CAC) com o *valor do cliente ao longo do tempo* (#emph[customer lifetime value], LTV). Quando uma fração constante $c$ dos clientes cancela a cada mês, o que se chama *churn*, a permanência média é de $1\/c$ meses. Sem descontar os fluxos:

$ "LTV" = ("Receita mensal" times "Margem bruta") / c $

#exemplo("assinatura")[
  A Nuvem Clara cobra \$~30 por mês, com margem bruta de 80%, e perde 4% dos assinantes por mês. Gasta \$~150 para conquistar cada um.

  Contribuição mensal: $30 times "0,80" = 24$. Permanência média: $1\/"0,04" = 25$ meses. LTV: $24\/"0,04" = 600$. Razão entre LTV e CAC: $600\/150 = "4,0"$. Tempo para recuperar o CAC: $150\/24 = "6,25"$ meses.

  Se o cancelamento subir para 8%, o LTV cai pela metade, para \$~300, e a razão, para 2,0, sem que nada tenha mudado no preço. O exemplo também explica por que empresas de assinatura em expansão mostram prejuízo: o custo de conquista é pago hoje, e a receita chega ao longo de anos.
]

=== 7.4 Estratégias de preço

A posição de mercado define a liberdade para escolher o preço. Um produtor de mercadoria padronizada é *tomador de preço* (#emph[price taker]) e compete por custo. Quem oferece algo diferenciado tem *poder de preço* (#emph[pricing power]). Há dois pontos de partida: o *preço baseado em custo* (#emph[cost-based pricing]), que acrescenta uma margem ao custo, e o *preço baseado em valor* (#emph[value-based pricing]), que parte do benefício percebido pelo cliente.

==== Cobrar preços diferentes

Quando clientes têm disposições a pagar diferentes, um preço único deixa dinheiro na mesa. A *discriminação de preços* (#emph[price discrimination]) busca capturá-lo:

- *Preço escalonado* (#emph[tiered pricing]): versões ou faixas de volume com preços diferentes.
- *Preço dinâmico* (#emph[dynamic pricing]): varia com a demanda e o horário, como em passagens aéreas e transporte por aplicativo.
- *Leilão* (#emph[auction]): os compradores revelam o quanto pagam. No *leilão reverso* (#emph[reverse auction]), os fornecedores competem oferecendo preços menores.

==== Vários produtos

- *Pacote* (#emph[bundling]): produtos complementares vendidos juntos por preço menor do que a soma.
- *Lâmina e barbeador* (#emph[razors-and-blades]): o equipamento é barato, e o lucro vem do consumível de recompra frequente. Depende de o consumível ser exclusivo.
- *Opcionais* (#emph[optional product pricing]): produto básico com preço atraente e adicionais com margem alta.

#exemplo("por que o pacote aumenta a receita")[
  Um fornecedor tem dois programas, um de contabilidade e um de folha, com custo adicional zero. O cliente 1 pagaria até 80 pela contabilidade e 30 pela folha. O cliente 2, até 40 e 70.

  *Venda separada.* Na contabilidade, cobrar 80 rende 80 (um cliente), e cobrar 40 rende 80 (dois). Na folha, cobrar 70 rende 70, e cobrar 30 rende 60. O máximo é $80 + 70 = 150$.

  *Pacote.* Cada cliente atribui ao conjunto $80 + 30 = 110$ e $40 + 70 = 110$. Cobrando 110, a receita é de 220. O ganho existe porque as preferências são inversas: quem valoriza muito um programa valoriza pouco o outro. Se ambos valorizassem mais o mesmo produto, o pacote acrescentaria pouco.
]

==== Conquistar o mercado depressa

- *Preço de penetração* (#emph[penetration pricing]): preço baixo no início, com margem sacrificada, para ganhar escala e base de clientes.
- *Freemium*: versão básica gratuita e recursos avançados pagos. Funciona se o usuário gratuito custa pouco e se parte suficiente se converte.
- *Receita oculta* (#emph[hidden revenue]): o usuário não paga, e a receita vem de terceiros, como anunciantes.

#exemplo("quantos precisam pagar no freemium")[
  Um aplicativo tem 1 milhão de usuários, e servir cada um custa \$~0,10 por mês. O plano pago custa \$~12, com \$~2 de custos adicionais. Com 3% de assinantes, a contribuição mensal é $"30.000" times (12 - 2) - "1.000.000" times "0,10" = "300.000" - "100.000" = "200.000"$. O equilíbrio, antes dos custos fixos, exige converter $"0,10"\/10 = "1%"$ dos usuários. Se o custo de servir dobrar, a exigência dobra para 2%.
]

==== Alternativas à venda

Em vez de transferir a propriedade, a empresa pode cobrar pelo uso. A *assinatura* (#emph[subscription] ou #emph[recurring revenue]) traz receita previsível e, em geral, relação mais longa. O *arrendamento* (#emph[leasing]) atende quem prefere não imobilizar capital. A *propriedade fracionada* (#emph[fractionalization]) vende partes ou períodos de um ativo, como aviões e imóveis de férias. O *licenciamento* (#emph[licensing]) cede o uso de marca ou tecnologia em troca de *royalties*. Na *franquia* (#emph[franchising]), o franqueado aporta capital e opera segundo o padrão da marca, mediante taxa inicial e percentual das vendas.

=== 7.5 Tipos de modelo

O modelo convencional é o da indústria, do atacado, do varejo e do prestador de serviços: compra ou produz, agrega margem e vende. Muitas empresas conhecidas são variações dele.

#table(
  columns: (1.25fr, 2fr, 1.7fr),
  table.header([Modelo], [Como ganha dinheiro], [Ponto a examinar]),
  [Marca própria (#emph[private label])], [Fabrica produtos vendidos sob a marca do varejista], [Escala, dependência de poucos clientes],
  [Licenciamento], [Recebe #emph[royalties] sem produzir], [Qualidade da marca e do licenciado],
  [Revenda com valor agregado (#emph[value-added reseller])], [Instala, adapta e dá suporte a produtos de terceiros], [Relação com o fabricante],
  [Franquia], [Taxas e percentual das vendas do franqueado], [Saúde financeira dos franqueados],
  [Afiliados (#emph[affiliate marketing])], [Comissão por venda gerada para outro site], [Tráfego e regras do anunciante],
  [Mercado eletrônico (#emph[marketplace])], [Aproxima compradores e vendedores e cobra percentual, sem possuir o estoque], [Volume transacionado e taxa cobrada],
  [Agregador (#emph[aggregator])], [Reúne ofertas de terceiros e as vende sob a própria marca e condições], [Controle de qualidade e de oferta],
  [Colaboração coletiva (#emph[crowdsourcing])], [Usuários contribuem com conteúdo, dados ou ideias], [Engajamento e moderação],
)

==== Negócio linear e plataforma

#definicao("plataforma")[
  No *negócio linear* (#emph[linear business]), o valor é criado pela empresa e segue em uma direção, do insumo ao cliente. Na *plataforma* (#emph[platform business]), o valor nasce das interações entre grupos de usuários externos, e a empresa oferece a infraestrutura e as regras e cobra pelo acesso, pela transação ou pela atenção.
]

#fig("03_financas_corporativas/figuras/m07_plataforma", [No negócio linear, a empresa compra e revende. Na plataforma, ela intermedeia o encontro entre dois grupos e cobra uma taxa.])

Uma empresa pode ser tecnológica sem ser plataforma: uma loja virtual que compra e revende é linear. E pode ser *híbrida* (#emph[hybrid]), quando vende estoque próprio e abre espaço para terceiros. A diferença aparece nas demonstrações. Considere \$~50 milhões em produtos vendidos. O revendedor registra receita de \$~50 milhões e o custo correspondente. A plataforma que cobra 12% registra receita de \$~6 milhões. Margens e giros não são comparáveis sem ajuste, e o indicador a acompanhar na plataforma é o *volume bruto de mercadorias* (#emph[gross merchandise volume], GMV) multiplicado pela *taxa de captura* (#emph[take rate]).

=== 7.6 Efeitos de rede

#definicao("efeito de rede")[
  Há *efeito de rede* (#emph[network effect]) quando o valor do serviço para cada usuário aumenta com o número de usuários. O efeito é *direto* ou de *um lado* (#emph[one-sided network]) quando os usuários são do mesmo tipo, como em um aplicativo de mensagens. É *indireto* ou de *vários lados* (#emph[two-sided] ou #emph[multi-sided network]) quando mais participantes de um grupo atraem os do outro, como lojistas e portadores de cartão.
]

Uma ilustração do efeito direto: entre $n$ usuários há $n (n - 1)\/2$ pares possíveis. Com 10 usuários, são 45 ligações; com 20, são 190. A base dobra, e as ligações mais do que quadruplicam. Daí a pressa em crescer: quem chega primeiro ao tamanho crítico pode tornar-se a escolha natural, com *custos de troca* (#emph[switching costs]) elevados para quem quiser sair.

O efeito não é garantia de lucro. Três perguntas ajudam a testá-lo. Os usuários podem usar várias redes ao mesmo tempo, o que se chama #emph[multi-homing]? O efeito é local, como no transporte por aplicativo, em que motoristas de uma cidade não ajudam passageiros de outra? Cada usuário adicional melhora o serviço ou o congestiona? E não confunda efeito de rede, que está no lado da demanda, com *economia de escala* (#emph[economies of scale]), que é a queda do custo médio com o volume.

Em mercados de dois lados é comum subsidiar o grupo mais sensível a preço e cobrar do outro. Esse é o fundamento de muitos serviços gratuitos.

=== 7.7 Modelo, capital e risco

O modelo define quanto capital a empresa consome e que riscos assume, o que liga este módulo aos anteriores.

- *Intensidade de capital*: franqueadoras, licenciadoras e plataformas são *leves em ativos* (#emph[asset-light]), pois terceiros financiam lojas, estoques e veículos. Podem ter ROIC alto, mas dependem da qualidade desses terceiros.
- *Capital de giro*: assinaturas pagas antecipadamente geram caixa antes da prestação do serviço. Fabricantes sob encomenda ficam com dinheiro preso.
- *Capacidade de endividamento*: receita recorrente e ativos tangíveis sustentam mais dívida.
- *Riscos*: o *risco macroeconômico* atinge todos; o *risco do negócio* combina risco do setor, como concorrência e mudança tecnológica, e risco da própria empresa, como execução e concentração de clientes; o *risco financeiro* vem da alavancagem.

#exemplo("franqueadora ou lojas próprias")[
  Uma rede de lanchonetes compara dois caminhos para 100 lojas, cada uma com vendas anuais de \$~1 milhão, lucro operacional de \$~150 mil antes de taxas e investimento de \$~800 mil.

  *Lojas próprias.* Investimento de \$~80 milhões e lucro operacional de \$~15 milhões: retorno de 18,75% antes de impostos.

  *Franquia.* A rede cobra 6% das vendas, ou \$~6 milhões, gasta \$~2 milhões com suporte e investe \$~5 milhões. O lucro é de \$~4 milhões, com retorno de 80%. O franqueado fica com $150 - 60 = 90$ mil por loja, ou 11,25% sobre seu investimento.

  A franquia tem retorno percentual muito maior e lucro absoluto menor. Permite crescer depressa com capital alheio. O ponto frágil é o retorno do franqueado: se 11,25% não remunerar o risco dele, faltarão candidatos.
]

#atencao[
  Não classifique pelo setor nem pela tecnologia, e sim pela origem da receita. Um aplicativo que vende o próprio estoque é varejo. Uma feira física que cobra aluguel dos expositores e atrai compradores é uma plataforma de dois lados. Freemium e receita oculta também se distinguem: no primeiro, parte dos próprios usuários paga; no segundo, quem paga é um terceiro.
]

#prova[
  O enunciado descreve um negócio e pede o nome. Procure o mecanismo: "consumível com margem alta" (#emph[razors-and-blades]); "básico grátis, avançado pago" (#emph[freemium]); "preço muda conforme a demanda" (#emph[dynamic pricing]); "conjunto com desconto" (#emph[bundling]); "preço baixo no lançamento para ganhar participação" (#emph[penetration]); "valor cresce com o número de usuários" (#emph[network effect]). Também se cobra a diferença entre #emph[value chain], interna, e #emph[supply chain], entre empresas.
]

#mercado[
  Exemplos brasileiros ajudam a fixar as categorias: redes de franquia em alimentação e cosméticos, mercados eletrônicos que combinam estoque próprio com lojistas parceiros, maquininhas que unem dois lados de uma rede de pagamentos e contas digitais sem tarifa que obtêm receita de crédito e intercâmbio.
]

#resumo[
  - O modelo de negócio explica quem compra, o quê, por que canal, a que preço, com que recursos e com que lucro por unidade.
  - Proposta de valor é a razão da escolha do cliente; cadeia de valor é interna; cadeia de suprimentos liga empresas.
  - Margem de contribuição e ponto de equilíbrio resumem a economia da unidade; LTV e CAC, a do cliente.
  - Discriminação de preços aparece como preço escalonado, dinâmico ou leilão.
  - Pacote, lâmina e barbeador e opcionais exploram a relação entre produtos.
  - Freemium converte usuários gratuitos; receita oculta cobra de terceiros; penetração sacrifica margem por escala.
  - Plataformas criam valor pela interação de usuários e registram taxas, não o valor total transacionado.
  - Efeito de rede é do lado da demanda; economia de escala é do lado do custo.
  - O modelo condiciona capital de giro, intensidade de capital, dívida e risco.
]

#questoes((
  (q: [Uma fabricante vende impressoras com margem próxima de zero e obtém quase todo o lucro com cartuchos exclusivos. A estratégia é mais bem descrita como:],
   a: [preço de pacote.], b: [lâmina e barbeador.], c: [preço de penetração.],
   r: "B", e: [O equipamento barato cria demanda recorrente por um consumível lucrativo. A vende itens juntos por um preço único. C reduz o preço no início para ganhar mercado, sem depender de um produto complementar.]),
  (q: [Um serviço de assinatura cobra \$~25 por mês, tem margem bruta de 60%, cancelamento mensal de 5% e custo de aquisição de \$~100 por cliente. Sem desconto temporal, a razão entre valor do cliente e custo de aquisição é mais próxima de:],
   a: [3,0.], b: [5,0.], c: [6,7.],
   r: "A", e: [Contribuição de 25 × 0,60 = 15 por mês\; LTV = 15/0,05 = 300\; 300/100 = 3,0. B ignora a margem bruta (500/100). C é o tempo de recuperação do CAC em meses (100/15).]),
  (q: [Um aplicativo de transporte aumenta as tarifas nas noites de chuva e as reduz nas manhãs de domingo. Essa prática é um exemplo de:],
   a: [preço baseado em custo.], b: [preço de penetração.], c: [preço dinâmico.],
   r: "C", e: [O preço acompanha a relação entre oferta e demanda em cada momento. A fixaria uma margem sobre o custo. B seria um preço baixo e temporário na entrada em um mercado.]),
  (q: [Uma empresa administra um site em que artesãos vendem diretamente a consumidores. Ela nunca possui as mercadorias e retém 10% de cada venda. O modelo é mais bem classificado como:],
   a: [mercado eletrônico.], b: [revenda com valor agregado.], c: [marca própria.],
   r: "A", e: [A intermediação sem estoque, remunerada por percentual, define o #emph[marketplace]. B envolve comprar, adaptar e revender produtos. C é a fabricação de itens vendidos com a marca do varejista.]),
  (q: [Em uma rede de pagamentos, o aumento do número de lojistas credenciados torna o cartão mais útil para os consumidores, e vice-versa. O fenômeno é mais bem descrito como:],
   a: [economia de escala.], b: [efeito de rede direto, de um lado.], c: [efeito de rede de dois lados.],
   r: "C", e: [Dois grupos distintos se atraem mutuamente. A refere-se à queda do custo médio, e o enunciado trata de utilidade para o usuário. B ocorre entre usuários do mesmo tipo.]),
  (q: [Um aplicativo freemium gasta \$~0,15 por mês para atender cada usuário, pagante ou não. O plano pago custa \$~8 e tem custos variáveis adicionais de \$~3. A menor taxa de conversão que cobre o custo de atendimento é mais próxima de:],
   a: [1,9%.], b: [3,0%.], c: [5,0%.],
   r: "B", e: [Cada assinante contribui com 8 − 3 = 5\; 0,15/5 = 3,0%. A usa o preço cheio (0,15/8), sem os custos adicionais. C divide pelo custo adicional (0,15/3), e não pela contribuição.]),
  (q: [O pacote de dois produtos digitais, com custo adicional zero, tende a aumentar mais a receita quando os clientes:],
   a: [têm preferências opostas quanto aos dois produtos.],
   b: [são idênticos entre si no valor que atribuem a cada produto.],
   c: [desejam apenas um dos produtos, que é o mesmo para todos.],
   r: "A", e: [Preferências opostas aproximam o valor total do conjunto entre os clientes, e um só preço captura mais. Em B, basta cobrar por produto o valor comum a todos: preços separados já capturam tudo. Em C, o segundo produto nada acrescenta ao que cada cliente paga.]),
  (q: [As atividades internas de projeto, produção, marketing e assistência pelas quais uma empresa cria o que entrega ao cliente formam a sua:],
   a: [proposta de valor.], b: [cadeia de valor.], c: [cadeia de suprimentos.],
   r: "B", e: [A cadeia de valor reúne atividades internas. A é o benefício oferecido, isto é, o resultado dessas atividades na visão do cliente. C abrange as diversas empresas entre a matéria-prima e o consumidor.]),
  (q: [Em comparação com uma rede de lojas próprias, uma franqueadora tende a apresentar:],
   a: [maior investimento em ativos por loja.],
   b: [maior controle direto da operação diária.],
   c: [menor necessidade de capital para crescer.],
   r: "C", e: [O franqueado financia as lojas, e a rede cresce com capital de terceiros. A e B descrevem lojas próprias, em que a empresa investe e administra diretamente.]),
))
