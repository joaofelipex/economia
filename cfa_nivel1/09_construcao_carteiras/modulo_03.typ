#import "../estilo.typ": *

== Módulo 3 --- Gestão de carteiras: visão geral

#objetivos[
- Defender a abordagem de carteira e medir o ganho de diversificação com uma razão simples.
- Ordenar as etapas do processo de gestão e dizer o que se produz em cada uma.
- Associar cada tipo de investidor ao seu horizonte, à sua tolerância a risco e às suas necessidades de liquidez e renda.
- Distinguir planos de previdência de benefício definido e de contribuição definida.
- Descrever como a indústria de gestão de recursos se organiza e para onde caminha.
- Comparar fundos abertos, fundos fechados, ETFs, contas separadas e outros veículos de investimento.
]

=== 3.1 A abordagem de carteira

Avaliar cada título isoladamente e depois juntar os aprovados parece um método prudente. O problema é que a lista final pode estar cheia de ativos bons que dependem da mesma coisa. A abordagem de carteira (#emph[portfolio approach]) avalia cada investimento pela sua contribuição para o risco e o retorno do conjunto.

Ela traz três benefícios. O primeiro é a redução de risco sem perda proporcional de retorno, demonstrada no Módulo 1. O segundo é evitar desastres: um investidor concentrado em uma única empresa pode perder tudo, enquanto o diversificado perde apenas aquela parcela. O terceiro é disciplina, porque o gestor passa a prestar contas do resultado total, e não de acertos isolados.

==== Razão de diversificação

Uma medida simples do benefício compara o risco de uma carteira de pesos iguais com o risco de escolher um dos ativos ao acaso. É a razão de diversificação (#emph[diversification ratio]):

$ "Razão de diversificação" = sigma_"carteira de pesos iguais" / ("média dos desvios-padrão dos ativos") $

Quanto menor a razão, maior o ganho. Se todos os ativos fossem perfeitamente correlacionados, ela seria igual a 1.

#exemplo("quanto a diversificação ajudou")[
Quatro ações têm desvios-padrão anuais de 28%, 34%, 25% e 41%. A média é $(28 + 34 + 25 + 41)\/4 = "32%"$. A carteira com 25% em cada uma teve desvio-padrão de 20,8%.

Razão de diversificação: $"20,8" \/ 32 = "0,65"$. A carteira tem 65% do risco de uma ação média. O investidor que escolhesse uma única ação ao acaso teria, na média, risco 54% maior ($32 \/ "20,8" - 1$).
]

A razão tem dois limites. Ela compara apenas carteiras de pesos iguais, que podem não ser as melhores: pesos diferentes conseguem, em geral, risco menor para o mesmo retorno. E usa volatilidades e correlações de um período passado. Como as correlações sobem em crises, *diversificar reduz oscilações, mas não garante proteção contra quedas* generalizadas do mercado. Para limitar perdas em cenários assim são necessários outros instrumentos, como reduzir a exposição a ativos arriscados ou comprar opções de venda.

#prova[Uma alternativa errada muito usada afirma que uma carteira diversificada oferece proteção contra perdas em qualquer cenário. A diversificação atua sobre o risco específico. Em uma crise em que tudo cai junto, a carteira diversificada também cai.]

=== 3.2 O processo de gestão de carteiras

O processo (#emph[portfolio management process]) tem três fases, percorridas de forma contínua.

#table(columns: (0.8fr, 1.5fr, 1.7fr),
  table.header([Fase], [O que se faz], [O que se produz]),
  [Planejamento (#emph[planning])], [Conhecer o cliente: objetivos, restrições, tolerância a risco. Registrar por escrito.], [Declaração de política de investimento (#emph[investment policy statement], IPS) com objetivos, restrições e índice de referência],
  [Execução (#emph[execution])], [Definir a alocação entre classes, analisar títulos e montar a carteira.], [Alocação de ativos, seleção de títulos, ordens executadas],
  [Retroalimentação (#emph[feedback])], [Monitorar cliente e mercado, rebalancear, medir desempenho.], [Carteira ajustada, relatórios, eventual revisão da IPS],
)

==== Planejamento

A primeira fase determina todas as outras. Uma carteira tecnicamente perfeita é inadequada se não corresponder ao cliente. O resultado é a IPS, tema do Módulo 4, que especifica o que se quer alcançar, os limites a respeitar e o índice de referência (#emph[benchmark]) contra o qual o resultado será medido.

==== Execução

A execução segue do geral para o particular. A alocação de ativos (#emph[asset allocation]) distribui o capital entre ações, renda fixa, caixa e alternativos, considerando retornos esperados, riscos e correlações. Ela explica a maior parte da variação do retorno de uma carteira diversificada ao longo do tempo. Vem depois a análise de títulos (#emph[security analysis]). Na abordagem de cima para baixo (#emph[top-down]), parte-se da economia, passa-se aos setores e termina-se nas empresas. Na abordagem de baixo para cima (#emph[bottom-up]), parte-se das empresas, sem uma visão macroeconômica explícita. Muitos gestores combinam as duas. Por fim vem a construção da carteira (#emph[portfolio construction]), quando se decide o peso de cada título e se negocia. Os custos importam: uma ordem grande executada com pressa move o preço contra o próprio comprador.

==== Retroalimentação

A carteira muda sozinha, porque os preços mudam. Se as ações sobem mais que os títulos, seu peso aumenta e o risco sai do planejado. O rebalanceamento (#emph[rebalancing]) corrige o desvio. O cliente também muda: casamento, herança, aposentadoria ou uma nova dívida podem exigir revisão da IPS. A mensuração de desempenho (#emph[performance measurement]) compara o resultado com o índice de referência e procura separar o que veio da alocação, da seleção e da sorte.

#exemplo("um caso percorrendo as três fases")[
Dona Celeste, 58 anos, vendeu sua papelaria por \$900 mil e procura uma assessora.

*Planejamento.* A conversa revela que ela precisará de cerca de \$27 mil por ano, 3% do patrimônio, a partir dos 63 anos, não tem dívidas, declara desconforto com perdas acima de 15% e quer comprar um apartamento de \$150 mil em dois anos. A assessora escreve a IPS: \$150 mil reservados em títulos curtos e \$750 mil em carteira de longo prazo.

*Execução.* Para os \$750 mil, a assessora define 45% em ações por meio de fundos de índice, 45% em títulos e 10% em imóveis, e distribui as compras ao longo de alguns meses.

*Retroalimentação.* Um ano depois, as ações subiram e representam 52% da carteira. A assessora vende o excesso e volta a 45%. No mesmo encontro, descobre que Celeste passou a sustentar uma neta. Essa mudança afeta renda e horizonte, e por isso a IPS é revista antes de qualquer nova compra.
]

=== 3.3 Tipos de investidores

==== Investidores individuais

Pessoas físicas (#emph[individual investors]) têm objetivos tão variados que é impossível descrever um perfil único. Um casal jovem com renda estável pode poupar para a aposentadoria e aceitar oscilações. Uma pessoa aposentada pode depender dos rendimentos para viver. O ciclo de vida, a riqueza, a saúde e a segurança do emprego alteram tolerância, horizonte e liquidez. Impostos costumam ser mais relevantes para pessoas do que para instituições isentas.

==== Investidores institucionais

Os institucionais (#emph[institutional investors]) administram recursos para cumprir uma finalidade definida.

*Planos de benefício definido* (#emph[defined benefit plans]) investem para pagar aposentadorias futuras. Se os participantes são jovens, o horizonte é longo e a necessidade de liquidez é baixa. À medida que o plano amadurece e o número de aposentados cresce, os pagamentos aumentam e a carteira precisa de mais liquidez.

*Fundos patrimoniais e fundações* (#emph[endowments and foundations]) mantêm universidades, hospitais e programas sociais. O patrimônio costuma ser perpétuo, e o objetivo é gastar uma fração anual sem reduzir o valor real do principal. O horizonte muito longo permite aceitar risco e baixa liquidez. Em algumas jurisdições, as fundações têm percentual mínimo de gasto anual fixado em lei.

*Bancos* (#emph[banks]) recebem depósitos, que podem ser sacados em pouco tempo, e os emprestam. O excedente é investido em títulos de curto prazo e alta liquidez. A meta é render um pouco mais que o custo da captação, com risco baixo.

*Seguradoras* (#emph[insurance companies]) investem prêmios para pagar sinistros. As de vida (#emph[life insurers]) têm obrigações longas e previsíveis em média, e por isso compram títulos longos. As de bens e responsabilidade (#emph[property and casualty], P&C) têm obrigações mais curtas e incertas, já que um furacão ou uma enchente exige caixa imediato. Ambas são reguladas e conservadoras.

*Fundos soberanos* (#emph[sovereign wealth funds]) são veículos de investimento de governos, geralmente alimentados por receitas de recursos naturais ou por reservas internacionais. Os objetivos variam: poupança para gerações futuras, estabilização do orçamento, diversificação da economia. O perfil acompanha a finalidade: um fundo de estabilização precisa de liquidez; um fundo de poupança, não.

*Empresas de investimento* (#emph[investment companies]) administram fundos coletivos. As características de cada fundo seguem o mandato divulgado aos cotistas.

#table(columns: (1.15fr, 1fr, 1.05fr, 1.1fr, 1.4fr),
  table.header([Investidor], [Horizonte], [Tolerância a risco], [Liquidez necessária], [Necessidade de renda]),
  [Individual], [Varia], [Varia], [Varia], [Varia],
  [Plano BD], [Longo, conforme a idade dos participantes], [Alta, se o prazo é longo], [Baixa; alta em planos maduros], [Alta em planos maduros],
  [Fundo patrimonial, fundação], [Muito longo], [Alta], [Baixa], [Para cumprir a regra de gasto],
  [Banco], [Curto], [Baixa], [Alta], [Para pagar juros dos depósitos e despesas],
  [Seguradora de vida], [Longo], [Baixa], [Relativamente alta, para sinistros e resgates], [Baixa],
  [Seguradora P&C], [Curto], [Baixa], [Alta], [Baixa],
  [Fundo soberano], [Varia com a finalidade], [Varia], [Varia], [Varia],
  [Empresa de investimento], [Conforme o fundo], [Conforme o fundo], [Alta, para atender resgates], [Conforme o fundo],
)

#prova[A cobrança típica descreve uma situação e pede o investidor que combina com ela, ou o contrário. Memorize os extremos: bancos e seguradoras de bens têm horizonte curto e exigem liquidez; fundos patrimoniais têm o maior horizonte e aceitam mais risco. Entre as seguradoras, a de vida investe em prazos mais longos.]

=== 3.4 Planos de benefício definido e de contribuição definida

Os dois formatos de previdência patrocinados por empregadores respondem de modo oposto a uma pergunta: quem fica com o risco de os investimentos renderem pouco?

No plano de *benefício definido* (BD; #emph[defined benefit], DB), o empregador promete uma renda calculada por fórmula, em geral ligada ao tempo de serviço e ao salário. A promessa é uma obrigação do empregador. Se os ativos forem insuficientes, ele aporta mais.

No plano de *contribuição definida* (CD; #emph[defined contribution], DC), o que se define é a contribuição, feita pelo empregado, pelo empregador ou por ambos, em uma conta individual. O benefício é o que a conta acumular. O empregado costuma escolher entre opções de investimento oferecidas pelo plano.

#table(columns: (1.1fr, 1.4fr, 1.4fr),
  table.header([Aspecto], [Benefício definido], [Contribuição definida]),
  [O que é prometido], [Uma renda futura], [Uma contribuição presente],
  [Risco de investimento], [Empregador], [Empregado],
  [Risco de longevidade (viver mais que o previsto)], [Empregador ou plano, se a renda for vitalícia], [Empregado],
  [Quem decide os investimentos], [Patrocinador e gestores], [Empregado, dentro do cardápio],
  [Carteira], [Única, coletiva], [Uma por participante],
  [Portabilidade], [Em geral limitada], [Em geral maior],
  [Passivo para a empresa], [Sim, se houver insuficiência], [Só a contribuição do período],
)

#exemplo("mesma funcionária, dois planos")[
Marina ganhará \$90 mil no último ano de trabalho e terá 30 anos de serviço.

*Plano BD.* A regra concede 1,5% do salário final por ano de serviço. O benefício anual é $"0,015" times 30 times "90.000" = "40.500"$, ou seja, \$40.500, qualquer que tenha sido o retorno dos investimentos.

*Situação do plano.* O valor presente de todas as obrigações é de \$250 milhões e os ativos valem \$215 milhões. O índice de cobertura (#emph[funded ratio]) é $215 \/ 250 = "86%"$. O déficit de \$35 milhões é problema do empregador.

*Plano CD.* São depositados \$6 mil ao fim de cada ano, por 30 anos. A 6% ao ano, Marina acumula \$474 mil. A 4%, apenas \$337 mil. A diferença de quase 30% recai inteiramente sobre ela.
]

Nas últimas décadas, muitos empregadores substituíram planos BD por planos CD, para retirar de seus balanços um risco difícil de controlar. A transferência coloca decisões de investimento nas mãos de pessoas sem treinamento, o que ajuda a explicar o interesse em fundos com data-alvo (#emph[target-date funds]), que reduzem o risco automaticamente à medida que a aposentadoria se aproxima.

#mercado[
A sigla brasileira BD equivale a #emph[DB], e CD a #emph[DC]. Há também o plano de contribuição variável, que combina características dos dois. PGBL e VGBL são produtos de previdência aberta com lógica próxima à de contribuição definida: o participante assume o risco de investimento. Nada disso é cobrado na prova.
]

=== 3.5 A indústria de gestão de recursos

Empresas de gestão de recursos (#emph[asset management firms], também chamadas de #emph[buy-side firms]) administram dinheiro de terceiros. Corretoras e bancos de investimento que vendem títulos e pesquisa formam o lado vendedor (#emph[sell-side]). Há gestoras independentes, gestoras que fazem parte de bancos e seguradoras, e casas que combinam várias especialistas sob um mesmo controle.

==== Gestão ativa e gestão passiva

A gestão ativa (#emph[active management]) procura superar um índice de referência por meio de seleção de títulos ou de mudanças de alocação. A gestão passiva (#emph[passive management]) procura replicar o índice. A estratégia passiva cobra taxas muito menores, e sua fatia dos recursos administrados cresceu bastante nas últimas décadas. Como as taxas são menores, porém, a gestão ativa responde por uma parcela da receita do setor superior à sua parcela no patrimônio.

Entre as duas está o chamado #emph[smart beta]: regras simples e transparentes que ponderam os títulos por atributos como valor, tamanho, volatilidade baixa ou dividendos, e não pelo valor de mercado. O giro e a taxa ficam, em geral, acima dos de um índice amplo e abaixo dos de um fundo ativo.

==== Gestão tradicional e gestão alternativa

Gestoras tradicionais (#emph[traditional managers]) atuam em ações, renda fixa e fundos multiativos, em geral só com posições compradas, e cobram uma taxa sobre o patrimônio. Gestoras alternativas (#emph[alternative managers]) operam fundos de hedge, private equity, capital de risco, crédito privado e imóveis, com taxa de administração e taxa de performance. As margens das alternativas são maiores, e a fronteira entre os dois grupos está menos nítida, porque casas tradicionais passaram a oferecer produtos alternativos.

==== Tendências

- *Crescimento da gestão passiva*, impulsionado pelo custo baixo e pela dificuldade de superar índices de forma consistente.
- *Uso de grandes volumes de dados* (#emph[big data]), com fontes alternativas como imagens de satélite, textos e registros de consumo, analisadas por técnicas estatísticas e de aprendizado de máquina.
- *Assessoria automatizada* (#emph[robo-advisers]). Plataformas digitais aplicam questionários, sugerem alocações com fundos de baixo custo e rebalanceiam de modo automático. Tornaram o serviço viável para patrimônios pequenos e atraíram instituições de fora do setor.

A taxa de administração parece pequena quando vista em um ano. Em um prazo longo, não é. Aplicados por 20 anos com retorno bruto de 7%, \$10 mil viram \$37.276 com taxa de 0,2% e \$29.178 com taxa de 1,5% (considerando retornos líquidos de 6,8% e 5,5%). A diferença, de cerca de \$8,1 mil, corresponde a 81% do valor investido no início.

=== 3.6 Fundos mútuos

Produtos coletivos (#emph[pooled investments]) reúnem o dinheiro de vários investidores em uma única carteira. O mais difundido é o fundo mútuo (#emph[mutual fund]). Cada cotista possui uma fração do patrimônio e participa proporcionalmente dos resultados. As vantagens são diversificação com pouco dinheiro, gestão profissional e facilidade de entrada e saída.

O valor da cota é o valor patrimonial líquido por cota (#emph[net asset value per share], NAV):

$ "NAV por cota" = ("valor de mercado dos ativos" - "passivos") / "número de cotas" $

==== Fundos abertos e fundos fechados

Um *fundo aberto* (#emph[open-end fund]) emite cotas para quem entra e resgata cotas de quem sai, sempre pelo NAV calculado no fechamento do dia. O número de cotas varia. O gestor precisa manter algum caixa para resgates, o que reduz um pouco o retorno em mercados em alta.

Um *fundo fechado* (#emph[closed-end fund]) emite uma quantidade fixa de cotas no lançamento. Depois disso, o investidor compra e vende as cotas de outros investidores em bolsa, ao preço que o mercado aceitar. Esse preço pode ficar acima (prêmio, #emph[premium]) ou abaixo (desconto, #emph[discount]) do NAV. Sem resgates, o gestor pode investir em ativos pouco líquidos. Em compensação, o fundo não cresce facilmente.

#exemplo("NAV, entrada de recursos e desconto")[
O fundo Horizonte tem ativos de \$480 milhões, passivos de \$12 milhões e 36 milhões de cotas. O NAV é $(480 - 12) \/ 36 = "13,00"$, isto é, \$13,00 por cota.

*Se for aberto* e um investidor aplicar \$26 milhões, o fundo emite $26\/13 = 2$ milhões de cotas. O novo NAV é $(468 + 26) \/ 38 = "13,00"$. A entrada não altera o valor da cota dos demais.

*Se for fechado* e a cota for negociada em bolsa a \$11,96, o desconto é $("13,00" - "11,96") \/ "13,00" = "8%"$. Um novo comprador paga ao vendedor; o fundo não recebe nada.

*Se cobrar taxa de entrada* de 5% (#emph[front-end load]), quem entrega \$10.000 investe apenas \$9.500 e recebe $"9.500" \/ 13 = "730,8"$ cotas. Para voltar aos \$10.000, o fundo precisa render 5,26%.
]

Fundos sem taxa de entrada ou saída são chamados de #emph[no-load funds] e cobram apenas a taxa de administração anual. Os que cobram na entrada ou no resgate são #emph[load funds], com percentual fixo sobre o valor movimentado, além da taxa anual.

==== Tipos de fundos por carteira

- *Fundos de curto prazo* (#emph[money market funds]) compram títulos de curtíssimo prazo e procuram preservar o principal. Funcionam como alternativa a depósitos, mas em geral não têm seguro de depósito e podem perder valor.
- *Fundos de renda fixa* (#emph[bond mutual funds]) detêm títulos de prazos maiores e oscilam com juros e crédito.
- *Fundos de ações* (#emph[stock mutual funds]) podem ser ativos ou de índice. Os ativos giram mais a carteira e tendem a gerar mais impostos e custos.
- *Fundos mistos ou balanceados* (#emph[hybrid or balanced funds]) combinam ações e títulos.

=== 3.7 Outros veículos de investimento

==== Fundos negociados em bolsa

Um ETF (#emph[exchange-traded fund]) reúne traços dos dois formatos anteriores: é negociado em bolsa durante o dia, como uma ação, e pode emitir e cancelar cotas, como um fundo aberto. A emissão ocorre em grandes blocos, entre o fundo e instituições chamadas participantes autorizados (#emph[authorized participants]), geralmente com a entrega dos próprios títulos em vez de dinheiro (#emph[in-kind]).

Esse mecanismo mantém o preço próximo do NAV. Se a cota está cara em relação à carteira, o participante autorizado compra os títulos, entrega-os ao fundo, recebe cotas novas e as vende em bolsa. A venda pressiona o preço para baixo. Se a cota está barata, faz o caminho inverso. A troca em títulos também reduz a realização de ganhos tributáveis dentro do fundo em jurisdições como os Estados Unidos.

#table(columns: (1.1fr, 1.2fr, 1.2fr, 1.3fr),
  table.header([Aspecto], [Fundo aberto], [Fundo fechado], [ETF]),
  [Negociação], [Com o fundo, uma vez ao dia], [Em bolsa, ao longo do dia], [Em bolsa, ao longo do dia],
  [Preço], [NAV do fechamento], [Mercado; prêmio ou desconto possíveis e persistentes], [Mercado; próximo do NAV por arbitragem],
  [Número de cotas], [Varia], [Fixo após a emissão], [Varia em blocos],
  [Venda a descoberto e margem], [Não], [Possível], [Possível],
  [Custos para o investidor], [Taxa anual e, às vezes, taxa de entrada], [Taxa anual, corretagem e diferença entre compra e venda], [Taxa anual em geral baixa, corretagem e diferença entre compra e venda],
  [Dividendos], [Reinvestimento automático é comum], [Conforme o fundo], [Em geral pagos em dinheiro],
)

==== Contas administradas separadamente

Na conta administrada separadamente (#emph[separately managed account], SMA), o gestor cuida da carteira de um único cliente, que é dono direto de cada título. Isso permite personalizar restrições, por exemplo excluir ações do empregador, e escolher o momento de realizar ganhos e perdas para fins de imposto. O valor mínimo exigido é bem maior que o de um fundo.

==== Fundos de hedge, private equity e capital de risco

Fundos de hedge (#emph[hedge funds]) usam alavancagem, vendas a descoberto e derivativos, com menos restrições regulatórias. São oferecidos a investidores qualificados, exigem valores mínimos altos, cobram taxa de performance e limitam resgates. Fundos de private equity e de capital de risco (#emph[venture capital]) compram participações em empresas fechadas, mantidas por vários anos, com participação ativa na gestão das investidas e saída por venda ou abertura de capital. Esses veículos são tratados em detalhe na Apostila 08.

#atencao[Dois detalhes separam quem estudou de quem leu rápido. O preço de um fundo fechado pode se afastar do NAV porque não há resgate nem emissão que force a convergência. E o investidor comum de um ETF não negocia com o fundo: só os participantes autorizados criam e cancelam cotas.]

#resumo[
- A abordagem de carteira julga cada ativo pela contribuição ao conjunto. Ela reduz risco, mas não elimina perdas em quedas generalizadas.
- Razão de diversificação menor indica benefício maior.
- O processo tem planejamento (IPS), execução (alocação, análise, construção) e retroalimentação (monitoramento, rebalanceamento, desempenho).
- Horizonte, liquidez e tolerância diferem por investidor: fundos patrimoniais têm prazo muito longo, bancos e seguradoras de bens têm prazo curto.
- No plano BD o risco de investimento é do empregador; no plano CD, do empregado.
- Gestão passiva e assessoria automatizada ganham espaço; a gestão ativa ainda gera uma parcela desproporcional da receita.
- Fundo aberto negocia ao NAV; fundo fechado, a preço de mercado com possível desconto; ETF, a preço de mercado próximo do NAV pela arbitragem dos participantes autorizados.
- A conta separada oferece propriedade direta e personalização, com valor mínimo maior.
]

#questoes((
  (q: [Uma carteira com pesos iguais em seis ações tem desvio-padrão de 15%. A média dos desvios-padrão das ações é 24%. A razão de diversificação é mais próxima de:],
   a: [0,375.], b: [0,625.], c: [1,600.], r: "B",
   e: [A razão divide o risco da carteira de pesos iguais pela média dos desvios individuais: $15\/24 = "0,625"$. O valor 0,375 é a redução percentual do risco, $1 - "0,625"$. O valor 1,600 inverte a fração.]),
  (q: [A definição do índice de referência que será usado para avaliar a carteira faz parte mais provavelmente da etapa de:],
   a: [planejamento.], b: [execução.], c: [retroalimentação.], r: "A",
   e: [O índice de referência é fixado na IPS, produto do planejamento. Na retroalimentação ele é usado, mas não escolhido. Escolhê-lo depois de conhecido o resultado tornaria a avaliação sem sentido.]),
  (q: [O investidor com maior horizonte e maior capacidade de aceitar risco e baixa liquidez é mais provavelmente:],
   a: [um banco comercial.], b: [uma seguradora de bens e responsabilidade.], c: [um fundo patrimonial de universidade.], r: "C",
   e: [O fundo patrimonial costuma ser perpétuo e gasta apenas uma fração anual. O banco precisa honrar saques de depósitos em prazo curto. A seguradora de bens enfrenta sinistros incertos e de curto prazo, o que exige liquidez.]),
  (q: [Em um plano de contribuição definida, o risco de os investimentos renderem menos que o esperado é assumido principalmente:],
   a: [pelo empregado.], b: [pelo empregador.], c: [pelo gestor do plano.], r: "A",
   e: [A conta pertence ao participante e o benefício é o que ela acumular. No plano de benefício definido o risco seria do empregador, como na opção B. O gestor recebe uma taxa e não garante o resultado.]),
  (q: [Comparada a uma seguradora de vida, uma seguradora de bens e responsabilidade tem mais provavelmente:],
   a: [horizonte mais longo e menor necessidade de liquidez.],
   b: [horizonte mais curto e maior necessidade de liquidez.],
   c: [horizonte semelhante e maior tolerância a risco.], r: "B",
   e: [Sinistros de bens surgem logo e são difíceis de prever, o que exige títulos curtos e líquidos. Os compromissos de seguros de vida são longos e mais previsíveis no agregado. A opção A inverte os perfis. Ambas têm baixa tolerância a risco, o que descarta a C.]),
  (q: [Um fundo aberto tem ativos de \$252 milhões, passivos de \$12 milhões e 15 milhões de cotas. O NAV por cota é mais próximo de:],
   a: [\$16,00.], b: [\$16,80.], c: [\$17,60.], r: "A",
   e: [$(252 - 12) \/ 15 = "16,00"$. O valor \$16,80 divide os ativos brutos, sem descontar passivos. O valor \$17,60 soma os passivos em vez de subtraí-los.]),
  (q: [Um investidor observa que as cotas de um fundo são negociadas em bolsa, há meses, com desconto de 10% em relação ao NAV. O fundo é mais provavelmente:],
   a: [um fundo aberto.], b: [um ETF de ações líquidas.], c: [um fundo fechado.], r: "C",
   e: [Fundos fechados não emitem nem resgatam cotas após o lançamento, de modo que descontos podem persistir. No fundo aberto a negociação ocorre pelo NAV. No ETF a arbitragem dos participantes autorizados eliminaria um desconto tão grande em ativos líquidos.]),
  (q: [O mecanismo que mantém o preço de um ETF próximo do valor de sua carteira é mais bem descrito como:],
   a: [o resgate diário de cotas em dinheiro por qualquer cotista.],
   b: [a criação e o cancelamento de blocos de cotas por participantes autorizados.],
   c: [a fixação do preço de fechamento pela bolsa com base no NAV.], r: "B",
   e: [Participantes autorizados trocam cestas de títulos por cotas quando há diferença de preço e lucram com a convergência. A opção A descreve o fundo aberto. A opção C não existe: o preço do ETF resulta da negociação.]),
  (q: [Em relação a um fundo mútuo, a principal vantagem de uma conta administrada separadamente é mais provavelmente:],
   a: [o valor mínimo de aplicação mais baixo.],
   b: [a negociação de cotas em bolsa durante o dia.],
   c: [a propriedade direta dos títulos, que facilita o planejamento tributário.], r: "C",
   e: [Na conta separada o cliente é dono de cada título e pode decidir quando realizar ganhos e perdas. O valor mínimo é maior, e não menor, que o de um fundo. Não há cotas, logo não há negociação delas em bolsa.]),
  (q: [Uma diferença entre a gestão ativa e a gestão passiva é que, em geral, a gestão ativa:],
   a: [representa parcela da receita do setor menor que sua parcela no patrimônio.],
   b: [cobra taxas maiores e procura superar um índice de referência.],
   c: [apresenta menor giro da carteira.], r: "B",
   e: [A gestão ativa busca superar o índice e cobra mais por isso. Por essa razão sua parcela da receita é maior, e não menor, que sua parcela do patrimônio. O giro também tende a ser maior, o que contraria a opção C.]),
  (q: [Um país exportador de petróleo cria um fundo para cobrir o orçamento público quando o preço do petróleo cair. Comparado a um fundo soberano destinado a poupar para gerações futuras, esse fundo deveria ter mais provavelmente:],
   a: [mais ativos ilíquidos.], b: [horizonte mais longo.], c: [mais ativos líquidos e de baixo risco.], r: "C",
   e: [Um fundo de estabilização pode ser acionado a qualquer momento, por isso precisa de liquidez e de baixo risco. Ativos ilíquidos e horizonte longo combinam com a poupança para gerações futuras. O exemplo mostra que fundos soberanos não têm um perfil único.]),
))
