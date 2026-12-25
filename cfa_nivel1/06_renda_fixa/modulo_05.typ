#import "../estilo.typ": *
== Módulo 5 --- Mercados de renda fixa para emissores governamentais
#objetivos[
- Explicar o que sustenta a dívida soberana e por que a moeda da dívida e a do poder de tributar precisam ser comparadas.
- Descrever as escolhas de prazo, indexador e mercado feitas pelo gestor da dívida pública.
- Apurar o resultado de um leilão de preço único e de preço múltiplo, com lances competitivos e não competitivos.
- Diferenciar títulos recém-emitidos de títulos antigos do mesmo prazo quanto a liquidez e yield.
- Comparar agências, governos subnacionais e supranacionais quanto à fonte de pagamento.
- Contrastar emissão e negociação de títulos públicos e corporativos.
]

=== 5.1 A dívida soberana
Governos nacionais emitem dívida para financiar déficits, refinanciar o que vence e, em menor grau, investir. O credor não tem garantia real nem um juiz capaz de liquidar o país. O que sustenta a dívida soberana (#emph[sovereign debt]) é o poder de tributar a economia, a disposição de usá-lo para pagar e, quando a dívida está na própria moeda, a capacidade de emitir dinheiro em última instância.

A última condição divide o mundo. Um governo que se endivida na própria moeda, com banco central próprio, dificilmente é forçado ao não pagamento nominal; o risco para o credor migra para a inflação e a desvalorização. Se a dívida estiver em moeda estrangeira, será preciso obter essa moeda por meio de exportações, reservas ou novos empréstimos, e o inadimplemento se torna possível mesmo com as contas internas em ordem. Membros de uma união monetária ficam em posição intermediária: a dívida é denominada na moeda que usam, mas cuja emissão não controlam sozinhos.

#table(columns: (1.2fr, 1.85fr, 1.85fr),
  table.header([Aspecto], [Mercados desenvolvidos], [Mercados emergentes]),
  [Economia], [Diversificada, com receita tributária estável], [Maior dependência de poucos setores ou de commodities],
  [Moeda da dívida], [Predominância da própria; algumas são moedas de reserva], [Própria e estrangeira, com frequência dólar ou euro],
  [Investidores], [Domésticos e estrangeiros, inclusive bancos centrais], [Base doméstica menor e capital externo volátil],
  [Risco característico], [Inflação e trajetória da dívida], [Câmbio, refinanciamento externo e instabilidade política],
)

A moeda de reserva (#emph[reserve currency]) dá um privilégio adicional. Bancos centrais do mundo mantêm reservas nela, o que cria demanda permanente pelos títulos do governo emissor e reduz o yield que ele paga.

==== Dívida interna e externa
A dívida interna é devida a credores do próprio mercado, em geral em moeda local. A dívida externa é devida a não residentes, sob leis estrangeiras muitas vezes. A distinção importa em uma reestruturação, porque o governo pode mudar a própria lei, mas não a dos outros. O investidor estrangeiro que compra títulos em moeda local acumula três exposições: juros locais, crédito e câmbio.

=== 5.2 As escolhas do gestor da dívida
O gestor da dívida (#emph[debt management office]) procura cobrir a necessidade de financiamento ao menor custo ao longo do tempo, com risco aceitável. As decisões principais são três.

==== Prazo
Instrumentos de até um ano, em geral de cupom zero e vendidos com desconto, são conhecidos como #emph[Treasury bills] (#emph[T-bills]). No Tesouro americano, os títulos de 2 a 10 anos são chamados de #emph[notes] e os de 20 e 30 anos, de #emph[bonds]. O gestor escolhe a composição.

Em teoria, sob hipóteses fortes, a escolha seria irrelevante. É a extensão da equivalência ricardiana (#emph[Ricardian equivalence]): cidadãos racionais, sem restrição de crédito, em um mundo sem impostos distorcivos, perceberiam que dívida hoje é imposto amanhã e poupariam para pagá-lo, tornando o prazo e a própria dívida neutros. Na prática, os mercados são imperfeitos, e a distribuição de prazos produz benefícios:

- Títulos de curto prazo são instrumentos de poupança segura e muito líquida, procurados como substitutos de moeda, por isso têm yields baixos. O excesso deles, porém, expõe o governo ao risco de rolagem.
- Prazos intermediários e longos espalham os vencimentos, reduzem a rolagem e fixam o custo.
- Emissões regulares em toda a curva criam uma referência livre de risco de crédito, usada para precificar empresas, derivativos e hipotecas, e para gerir risco e política monetária.

Uma emissão regular e previsível atrai investidores, e a previsibilidade reduz o custo. Governos evitam "acertar o melhor momento", porque o ganho ocasional não compensa a incerteza transmitida ao mercado.

==== Indexador e moeda
O gestor pode vender títulos nominais, indexados à inflação ou flutuantes, em moeda local ou estrangeira. Título indexado elimina do yield o prêmio pelo risco de inflação e sinaliza compromisso com preços estáveis; em compensação, o custo sobe justamente quando a inflação surpreende. A emissão em moeda estrangeira amplia a base de compradores e transfere o risco cambial ao emissor.

==== Canal de venda
Governos com mercado desenvolvido vendem por leilão. Os que emitem raramente, ou no exterior, podem usar um sindicato de bancos, do mesmo modo que uma empresa.

=== 5.3 Como funciona um leilão
O governo anuncia volume, prazo e data. Os participantes enviam lances. Em muitos países, um grupo de instituições credenciadas, os #emph[primary dealers], tem a obrigação de participar dos leilões e de manter cotações no mercado secundário, em troca de acesso direto ao Tesouro ou ao banco central.

#definicao("lances competitivos e não competitivos")[
No lance competitivo (#emph[competitive bid]), o participante informa a quantidade e o yield mínimo que aceita, ou, de modo equivalente, o preço máximo. Pode ficar sem títulos se pedir yield alto demais. No lance não competitivo (#emph[noncompetitive bid]), informa apenas a quantidade e aceita o yield que resultar do leilão. O atendimento é garantido até o limite permitido por participante.
]

O leilão se resolve em etapas:

+ Subtraem-se do volume ofertado os lances não competitivos, atendidos por inteiro.
+ Ordenam-se os competitivos do menor yield para o maior, ou seja, do maior preço para o menor. O emissor quer pagar pouco.
+ Aceitam-se os lances nessa ordem até completar o volume.
+ O yield do último lance aceito é o yield de corte (#emph[stop-out yield], ou #emph[high yield] do leilão). Se os lances nesse nível excederem o que falta, há rateio proporcional.

A regra de pagamento distingue os formatos. No leilão de preço único (#emph[single-price auction]), todos os vencedores pagam o preço correspondente ao yield de corte. No leilão de preço múltiplo (#emph[multiple-price auction]), cada vencedor paga o preço do seu próprio lance.

#exemplo("Apurando um leilão")[
Um governo oferta \$10,0 bilhões em títulos. Os lances não competitivos somam \$1,5 bilhão. Os competitivos são:

#table(columns: (1fr, 1fr, 1.2fr, 1.4fr),
  table.header([Yield], [Volume (bi)], [Acumulado (bi)], [Atendimento]),
  [4,10%], [2,0], [2,0], [Integral],
  [4,12%], [3,0], [5,0], [Integral],
  [4,15%], [2,5], [7,5], [Integral],
  [4,18%], [4,0], [11,5], [Rateio],
  [4,20%], [3,5], [15,0], [Nenhum],
)

+ Volume para os competitivos: $"10,0" - "1,5" = "8,5 bilhões"$.
+ Até 4,15% foram aceitos 7,5 bilhões. Falta 1,0 bilhão, encontrado em 4,18%, que é o yield de corte.
+ Rateio: $"1,0"\/"4,0" = "25%"$ de cada lance feito a 4,18%.
+ Demanda sobre oferta (#emph[bid-to-cover ratio]): $("15,0" + "1,5")\/"10,0" = "1,65"$ vez.

*Preço único.* Todos, inclusive quem pediu 4,10% e os não competitivos, recebem 4,18%.

*Preço múltiplo.* Quem pediu 4,10% recebe 4,10%, quem pediu 4,12% recebe 4,12%, e assim por diante. Com os mesmos lances, o yield médio dos competitivos aceitos seria $(2 times "4,10" + 3 times "4,12" + "2,5" times "4,15" + 1 times "4,18")\/"8,5" = "4,13%"$, menor que 4,18%.
]

#fig("06_renda_fixa/figuras/p1_leilao", [Demanda acumulada no leilão do exemplo. Os lances são aceitos da esquerda para a direita até atingir a oferta; em 4,18% há rateio, porque só um quarto do volume cabe.], largura: 85%)

À primeira vista, o preço múltiplo é melhor para o governo. A comparação com "os mesmos lances" é, contudo, enganosa, porque a regra altera o comportamento. No preço múltiplo, quem oferece um yield baixo demais paga caro sozinho, a chamada maldição do vencedor (#emph[winner's curse]), e por isso os participantes se protegem pedindo yields maiores. No preço único, o vencedor recebe o yield de corte mesmo que tenha pedido menos; isso encoraja lances próximos do valor real e maior número de participantes. O Tesouro dos Estados Unidos adota o preço único. O índice de cobertura (#emph[bid-to-cover]) é acompanhado como medida da força da demanda.

#atencao[
Yield e preço caminham em sentidos opostos. O lance mais #strong[agressivo] é o de yield mais baixo, isto é, o de preço mais alto, e é o primeiro a ser atendido. A alternativa que ordena os lances do maior para o menor yield está errada.
]

=== 5.4 Negociação: on-the-run e off-the-run
Títulos soberanos são negociados em balcão, com #emph[dealers], volumes grandes e diferença estreita entre compra e venda. A liquidez não se distribui por igual. A emissão mais recente de cada prazo, chamada #emph[on-the-run], é a mais negociada e serve de referência; as anteriores são #emph[off-the-run].

Como o investidor aceita pagar pela facilidade de negociar e pelo uso do título em repos, o #emph[on-the-run] costuma ter preço um pouco maior e yield um pouco menor do que o #emph[off-the-run] de prazo quase igual. A diferença é um prêmio de liquidez, não de crédito, já que o devedor é o mesmo. Ela tende a aumentar em crises, quando a liquidez vale mais. Para o analista, isso traz um cuidado: a curva referencial, construída com títulos #emph[on-the-run], incorpora essa vantagem.

=== 5.5 Emissores públicos não soberanos
==== Governos subnacionais
Estados, províncias e municípios se endividam para construir escolas, estradas e sistemas de água. Nos Estados Unidos, esses papéis são os #emph[municipal bonds], ou #emph[munis], de dois tipos:

- #strong[Obrigação geral] (#emph[general obligation bond], GO): sem garantia específica, apoiada na capacidade de tributar do ente emissor. A análise é a das contas públicas.
- #strong[Título de receita] (#emph[revenue bond]): pago com a receita de um projeto, como pedágio ou tarifa de água. A análise é a do projeto, e o risco costuma ser maior que o de uma obrigação geral do mesmo ente.

Diferentemente do soberano, o ente subnacional não emite moeda, tem base tributária menor e, com frequência, é obrigado por lei a equilibrar o orçamento corrente. Pode contar ou não com apoio do governo central, e essa dúvida é parte da análise.

#exemplo("Comparando um municipal isento com um título tributável")[
Um investidor americano com alíquota marginal de 32% compara um municipal isento com yield de 3,40% e um título corporativo de risco e prazo semelhantes com yield de 4,80%.

O yield equivalente tributável (#emph[taxable-equivalent yield]) responde quanto um título tributado precisaria render para empatar:
$ "yield isento" / (1 - "alíquota") = "3,40%" / (1 - "0,32") = "5,00%" $

Como 4,80% é menor que 5,00%, o municipal é melhor para esse investidor. Pelo outro caminho, o corporativo rende $"4,80%" times "0,68" = "3,26%"$ depois do imposto, abaixo de 3,40%. Para um fundo de pensão que não paga imposto, a escolha se inverte: 4,80% supera 3,40%. A isenção divide os investidores e explica por que os municipais ficam concentrados em carteiras de pessoas físicas de alta renda e de veículos que as atendem.
]

==== Agências e entidades quase governamentais
Agências (#emph[agency] ou #emph[quasi-government bonds]) são criadas ou patrocinadas pelo governo com finalidade pública: habitação, crédito agrícola, infraestrutura, exportação. O ponto a investigar é a força do vínculo. Algumas têm garantia #strong[explícita] do tesouro, e seu risco é praticamente soberano. Outras têm apoio #strong[implícito]: o mercado acredita que o governo não as deixaria falir, mas não há obrigação legal. O yield delas fica, em geral, pouco acima do soberano, e a diferença remunera a menor liquidez e a dúvida sobre o apoio.

==== Supranacionais
Organismos multilaterais, como o Banco Mundial e os bancos regionais de desenvolvimento, captam nos mercados para emprestar a países. Os títulos são apoiados pelos pagamentos dos empréstimos, pelo capital integralizado e pelo capital exigível (#emph[callable capital]), que os países-membros se comprometem a aportar se necessário. Em geral, têm rating muito alto e tratamento preferencial dos devedores, que evitam deixar de pagar a instituição que os socorre. Emitem em várias moedas e estão entre os emissores frequentes de títulos verdes e sociais.

#table(columns: (1.05fr, 1.6fr, 1.8fr),
  table.header([Emissor], [Fonte de pagamento], [Questão central da análise]),
  [Soberano], [Tributos e, em moeda própria, emissão], [Capacidade e vontade de pagar; moeda da dívida],
  [Agência], [Receita da atividade e apoio do governo], [O apoio é explícito ou implícito?],
  [Subnacional, obrigação geral], [Tributos locais e transferências], [Equilíbrio fiscal e base econômica],
  [Subnacional, título de receita], [Tarifas do projeto], [Demanda e margem do projeto],
  [Supranacional], [Empréstimos e capital dos membros], [Força e compromisso dos membros],
)

=== 5.6 Título público e título corporativo: os contrastes
#table(columns: (1.1fr, 1.85fr, 1.85fr),
  table.header([Aspecto], [Governo soberano], [Empresa]),
  [Forma de emissão], [Leilões regulares, com calendário], [Sindicato de bancos, quando há necessidade ou oportunidade],
  [Tamanho e padronização], [Séries grandes, reabertas, em prazos-padrão], [Emissões menores, com cláusulas próprias],
  [Cláusulas], [Poucas; quase sempre #emph[bullet] sem opções], [Covenants, garantias, opções],
  [Compradores], [Bancos centrais, bancos, fundos, estrangeiros], [Seguradoras, fundos de pensão, fundos de crédito],
  [Liquidez], [Alta, sobretudo #emph[on-the-run]], [Baixa depois das primeiras semanas],
  [Uso como garantia], [Aceito amplamente, com #emph[haircut] pequeno], [Aceito de forma restrita, com #emph[haircut] maior],
  [Papel no mercado], [Referência de preço], [Precificado por #emph[spread] sobre a referência],
)

A última linha amarra a tabela. O título público informa quanto custa o tempo; o corporativo informa quanto custa, além disso, o risco de crédito, a falta de liquidez e as opções. Os dois mercados são complementares: sem uma curva pública líquida, seria muito mais difícil dar preço à dívida das empresas.

#prova[
- Leilão de preço único: todos recebem o yield de corte, #strong[o maior yield aceito]. Preço múltiplo: cada um recebe o do seu lance.
- O lance não competitivo garante a quantidade, não o preço.
- Retire os não competitivos da oferta #strong[antes] de acumular os competitivos.
- #emph[On-the-run]: mais líquido, preço maior, yield menor.
- GO depende de tributos; #emph[revenue bond], do projeto.
- Dívida em moeda estrangeira é mais arriscada para o soberano, porque ele não a emite.
]

#mercado[
O Tesouro Nacional vende títulos em leilões com cronograma público, dos quais participam instituições financeiras, entre elas um grupo credenciado de #emph[dealers], e diretamente a pessoas físicas pelo Tesouro Direto. O comprador do Tesouro Direto lembra o autor do lance não competitivo: ele aceita o preço do sistema. A regra de cada leilão está no edital. Não é assunto da prova.
]

#resumo[
- A dívida soberana se apoia no poder de tributar e, em moeda própria, no de emitir.
- Em moeda estrangeira, o país depende de exportações, reservas e refinanciamento.
- A equivalência ricardiana sugere neutralidade; na prática, distribuir prazos e emitir com regularidade traz benefícios.
- No leilão: não competitivos primeiro, depois os menores yields, até o yield de corte, com rateio na margem.
- Preço único incentiva participação; preço múltiplo expõe à maldição do vencedor.
- #emph[On-the-run] paga menos yield por ser mais líquido.
- Agências dependem do vínculo com o governo; municipais, de tributos ou projetos; supranacionais, dos países-membros.
- Títulos públicos são referência; corporativos são precificados por #emph[spread].
]

#questoes((
  (q: [Um governo oferta \$5,0 bilhões. Os lances não competitivos somam \$0,8 bilhão. Os competitivos, em bilhões, são: 1,1 a 3,92%; 1,6 a 3,95%; 2,0 a 3,97%; 2,4 a 4,00%. O yield de corte é:],
    a: [3,95%.], b: [3,97%.], c: [4,00%.], r: "B",
    e: [Restam 4,2 bilhões para os competitivos. O acumulado é 1,1; 2,7; 4,7. A oferta se completa em 3,97%, com rateio de 1,5 / 2,0 = 75%. Em 3,95% (A) ainda faltariam 1,5 bilhão. Quem não desconta os lances não competitivos procura 5,0 bilhões entre os competitivos e avança até 4,00% (C).]),
  (q: [O yield de corte de um leilão de títulos públicos foi de 3,97%. Um participante que apresentou lance competitivo de 3,92% receberá:],
    a: [3,97% em um leilão de preço único e 3,92% em um de preço múltiplo.], b: [3,92% em um leilão de preço único e 3,97% em um de preço múltiplo.], c: [3,92% nos dois formatos, porque foi o lance dado.], r: "A",
    e: [No preço único, todos os vencedores recebem o yield de corte; no múltiplo, cada um recebe o próprio. A alternativa B troca os formatos, e a C descreve apenas o preço múltiplo.]),
  (q: [Um investidor pequeno quer ter certeza de receber determinada quantidade em um leilão do Tesouro. O mais adequado é apresentar um lance:],
    a: [competitivo com yield acima do esperado para o corte.], b: [competitivo com yield igual ao esperado para o corte.], c: [não competitivo, aceitando o yield apurado.], r: "C",
    e: [O lance não competitivo é atendido por inteiro, até o limite. Com yield alto (A), o risco de ficar de fora é o maior possível; no nível do corte (B), o lance pode ser rateado ou ficar de fora se a expectativa estiver errada.]),
  (q: [Mantidos os demais fatores, a dívida soberana com maior risco de inadimplemento nominal é a denominada:],
    a: [em moeda estrangeira, porque o governo não pode emiti-la.], b: [em moeda local, porque o banco central pode gerar inflação.], c: [em moeda local, porque os credores são residentes.], r: "A",
    e: [A dívida em moeda estrangeira exige divisas obtidas com exportações, reservas ou novos empréstimos. A inflação (B) reduz o valor real recebido, mas não configura falta de pagamento nominal. O domicílio dos credores (C) não aumenta, por si, a chance de inadimplemento.]),
  (q: [Um município emite um título para construir uma estação de tratamento de água, pago exclusivamente com as tarifas dos usuários. O investidor deve concentrar a análise:],
    a: [na capacidade de tributar do município.], b: [na demanda e nos custos operacionais da estação.], c: [no capital exigível dos países-membros.], r: "B",
    e: [É um #emph[revenue bond], cujo pagamento depende do projeto. A capacidade de tributar (A) é o foco na obrigação geral, e o capital exigível (C) é próprio dos supranacionais.]),
  (q: [Dois títulos do mesmo tesouro têm cupom e prazo quase idênticos. O emitido mais recentemente, em comparação com o mais antigo, terá mais provavelmente:],
    a: [yield menor, por ser mais líquido.], b: [yield maior, por vencer um pouco depois.], c: [o mesmo yield, por ter o mesmo devedor.], r: "A",
    e: [O #emph[on-the-run] é mais procurado, tem preço maior e yield menor. A diferença de prazo é desprezível (B), e a igualdade de crédito (C) não elimina o prêmio de liquidez.]),
  (q: [O apoio mais característico dos títulos emitidos por um banco multilateral de desenvolvimento é:],
    a: [a arrecadação de impostos do país-sede.], b: [o capital integralizado e exigível dos países-membros e os empréstimos concedidos.], c: [a garantia real sobre os projetos financiados.], r: "B",
    e: [Supranacionais não têm poder de tributar, nem o país-sede assume sozinho suas dívidas (A). Os títulos, em regra, não têm garantia real nos projetos (C); a força vem dos membros e do reembolso dos empréstimos.]),
  (q: [Um título de agência com apoio apenas implícito do governo paga yield um pouco acima do soberano de mesmo prazo. A explicação mais provável é:],
    a: [o prazo maior dos títulos de agências.], b: [a isenção de impostos concedida ao soberano.], c: [a menor liquidez e a ausência de obrigação legal de socorro.], r: "C",
    e: [Sem garantia explícita, o investidor exige compensação, e as séries são menos negociadas. O enunciado iguala os prazos, o que afasta A. Uma isenção (B) não foi mencionada nem é característica geral dos soberanos.]),
  (q: [Em comparação com a emissão de títulos corporativos, a emissão soberana em mercados desenvolvidos é mais provavelmente feita:],
    a: [por sindicatos de bancos, em momentos oportunos.], b: [por leilões regulares, com calendário anunciado.], c: [por colocação privada, com covenants negociados.], r: "B",
    e: [A regularidade reduz o custo e mantém a curva de referência. A alternativa A descreve o padrão corporativo, e a C, emissões restritas a poucos investidores.]),
  (q: [Um título municipal isento rende 3,15%. Para um investidor com alíquota marginal de 30%, o yield equivalente tributável é mais próximo de:],
    a: [2,21%.], b: [4,10%.], c: [4,50%.], r: "C",
    e: [3,15% / (1 − 0,30) = 4,50%. A alternativa A multiplica por 0,70, conta que serve para achar o rendimento líquido de um título tributado; a B multiplica por 1,30.]),
))
