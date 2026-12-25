#import "../estilo.typ": *
== Módulo 4 --- Mercados de renda fixa para emissores corporativos
#objetivos[
- Comparar linhas de crédito, empréstimos garantidos, cessão de recebíveis e notas promissórias como fontes de curto prazo de empresas.
- Descrever as fontes de curto prazo próprias dos bancos, dos depósitos ao mercado interbancário.
- Calcular juros, haircut, margem inicial e margem de variação em uma operação compromissada.
- Explicar quem usa repos, com que finalidade e quais riscos permanecem apesar da garantia.
- Contrastar o financiamento de longo prazo de emissores de grau de investimento e de alto rendimento.
]

=== 4.1 Por que as empresas se financiam no curto prazo
O caixa de uma empresa não entra e sai nas mesmas datas. O varejista compra estoque em setembro para vender em dezembro; a construtora paga fornecedores antes de receber do cliente. Financiar esse descompasso com dívida de dez anos deixaria dinheiro parado na maior parte do tempo. Dívida de curto prazo serve para necessidades temporárias; dívida longa, para ativos longos.

O curto prazo costuma ser mais barato, mas carrega o risco de rolagem (#emph[rollover risk]): ao vencer, a dívida pode não ser renovada, ou só ser renovada a custo muito maior. O risco é traiçoeiro porque aparece de repente. Uma empresa solvente, com bons ativos de longo prazo, pode quebrar em semanas se os credores de curto prazo desistirem ao mesmo tempo. Quase todos os arranjos deste módulo podem ser lidos como tentativas de combinar custo baixo com proteção contra esse evento.

=== 4.2 Fontes de curto prazo de empresas não financeiras
==== Linhas bancárias
#table(columns: (1.35fr, 1.8fr, 1.8fr),
  table.header([Linha], [Compromisso do banco], [Custo e confiabilidade]),
  [Não comprometida (#emph[uncommitted line])], [O banco indica um limite, mas pode recusar o saque a qualquer momento], [Paga-se só pelo que se usa; é a menos confiável],
  [Comprometida (#emph[committed line])], [Obrigação formal de emprestar até o limite, em geral por até um ano], [Juros sobre o uso e taxa de compromisso; mais confiável, com risco na renovação],
  [Rotativa (#emph[revolving credit agreement], revolver)], [Obrigação por vários anos, com saques, pagamentos e novos saques], [A mais confiável; traz covenants e exige mais negociação],
)

A taxa de compromisso (#emph[commitment fee]) merece explicação. Ao se comprometer, o banco vende uma opção: a empresa sacará justamente quando outras fontes estiverem caras. O banco precisa manter capital para isso, e cobra um percentual, geralmente sobre a parte não utilizada.

#exemplo("O custo efetivo de uma linha comprometida")[
Uma linha de \$40 milhões cobra a taxa de referência, hoje em 4,8%, mais 1,2 ponto sobre o valor sacado, e 0,25% ao ano sobre o valor não sacado. A empresa manteve \$15 milhões sacados durante o ano todo.

+ Juros: $"15.000.000" times "6,0%" = "900.000"$.
+ Taxa de compromisso: $"25.000.000" times "0,25%" = "62.500"$.
+ Custo efetivo sobre o valor usado: $"962.500"\/"15.000.000" = "6,42%"$.

Os 42 pontos-base adicionais são o preço da segurança de poder sacar os outros \$25 milhões. Comparar a linha com uma alternativa sem compromisso olhando só para os 6,0% seria um erro.
]

==== Empréstimos com garantia e cessão de recebíveis
Empresas sem acesso a crédito sem garantia oferecem estoques ou contas a receber como lastro (#emph[asset-based loans]). No empréstimo com garantia de recebíveis, a empresa conserva os créditos e continua a cobrá-los. Na cessão de recebíveis (#emph[factoring]), ela #strong[vende] as contas, com desconto, a uma empresa especializada, que passa a cuidar da cobrança. O desconto depende da qualidade dos clientes, e não apenas da qualidade do vendedor, de modo que uma empresa frágil com clientes fortes pode conseguir boas condições.

==== Notas promissórias comerciais
#definicao("commercial paper")[
#emph[Commercial paper] (CP) é uma nota promissória de curto prazo, sem garantia, emitida no mercado por empresas e instituições financeiras de bom crédito. É vendida em geral com desconto, sem cupom, e rolada no vencimento com a emissão de nova nota.
]

Para o emissor sólido, o CP costuma ser mais barato que o crédito bancário e dá acesso a um grupo diferente de investidores, sobretudo fundos de curto prazo. Também é usado como financiamento-ponte (#emph[bridge financing]) até que uma emissão longa seja concluída. No mercado americano, os vencimentos costumam ir até 270 dias, porque a dispensa de registro mais tradicional exige prazo de no máximo nove meses, e a maior parte vence bem antes; no euromercado (#emph[Eurocommercial paper], ECP), chegam a 364 dias.

A fragilidade está na rolagem. As agências de rating e os investidores exigem, por isso, linhas de reserva (#emph[backup lines of credit]), suficientes para pagar as notas se o mercado fechar. O custo da linha faz parte do custo do programa. A linha protege contra um problema do mercado, mas não necessariamente contra um problema da empresa: o banco pode incluir cláusulas que o liberem em caso de deterioração relevante.

=== 4.3 Fontes de curto prazo das instituições financeiras
Bancos vivem de emprestar no longo prazo o que captam no curto. Sua estrutura de financiamento é mais complexa que a de outras empresas.

- #strong[Depósitos à vista] (#emph[demand deposits, checking accounts]): disponíveis a qualquer momento, pagam pouco ou nenhum juro. São fonte barata e, em geral, estável, porque o cliente os mantém por conveniência.
- #strong[Depósitos operacionais] (#emph[operational deposits]): mantidos por grandes clientes que usam serviços de pagamento, custódia e gestão de caixa. São relativamente estáveis enquanto durar o serviço.
- #strong[Poupança e depósitos a prazo] (#emph[savings deposits]): pagam juros e podem ter prazo definido.
- #strong[Certificados de depósito] (#emph[certificates of deposit], CDs): depósitos com valor, prazo e taxa determinados. O #strong[não negociável] só pode ser resgatado antes com penalidade. O #strong[negociável], de valor alto, pode ser vendido no mercado antes do vencimento e é a principal ligação entre bancos e investidores institucionais.
- #strong[Mercado interbancário] (#emph[interbank market]): empréstimos entre bancos, com ou sem garantia, de um dia até um ano.
- #strong[Fundos de reserva no banco central] (#emph[central bank funds]): bancos com excesso de reservas emprestam aos que têm falta. A taxa dessas operações de um dia é a principal referência da política monetária. Como último recurso, o próprio banco central empresta, contra garantia, na janela de redesconto (#emph[discount window]).
- #strong[Commercial paper], inclusive o lastreado em ativos.

A fonte importa para a análise. Depósitos de varejo pulverizados, muitas vezes cobertos por seguro, são estáveis; captações de atacado, como CDs negociáveis, CP e repos, rendem mais ao investidor e fogem primeiro em momentos de estresse.

==== CP lastreado em ativos
No #emph[asset-backed commercial paper] (ABCP), um banco transfere empréstimos ou recebíveis para uma entidade de propósito específico, que os financia emitindo notas curtas. O banco patrocinador, ou outro, concede uma linha de liquidez à entidade. O arranjo pode reduzir o capital exigido e dá ao investidor exposição a uma carteira diversificada. O perigo é o descasamento: ativos de anos financiados por notas de semanas. Quando os investidores param de rolar, a linha é acionada, e o risco volta ao banco.

=== 4.4 Operações compromissadas
#definicao("repo")[
Uma operação compromissada (#emph[repurchase agreement], repo) é a venda de um título acompanhada do compromisso de recomprá-lo em data futura a preço maior. Economicamente, é um empréstimo em dinheiro garantido pelo título. O vendedor do título toma dinheiro; o comprador empresta. Vista pelo lado de quem compra o título e fornece o dinheiro, a mesma operação é chamada de repo reverso (#emph[reverse repo]).
]

#fig("06_renda_fixa/figuras/p1_repo", [As duas pontas de um repo. Na data inicial, o título garante o dinheiro; na recompra, os fluxos se invertem e os juros ficam com quem forneceu o caixa.], largura: 82%)

O repo de um dia é #emph[overnight]\; o de prazo maior é um #emph[term repo]. A diferença entre o preço de recompra (#emph[repurchase price]) e o de compra (#emph[purchase price]) é o juro, calculado pela taxa repo (#emph[repo rate]) em base monetária, geralmente ano de 360 dias:

$ "preço de recompra" = "preço de compra" times ( 1 + "taxa repo" times "dias" / 360 ) $

==== Margem inicial, haircut e margem de variação
Quem empresta não quer depender do valor exato do título. Por isso entrega menos dinheiro do que ele vale.

$ "margem inicial" = "preço do título"_0 / "preço de compra"_0 $

$ "haircut" = ( "preço do título"_0 - "preço de compra"_0 ) / "preço do título"_0 $

As duas medidas descrevem o mesmo colchão com denominadores diferentes: a margem inicial (#emph[initial margin]) usa o dinheiro emprestado; o #emph[haircut], o valor do título. Uma margem de 105% equivale a #emph[haircut] de $1 - 1\/"1,05" = "4,76%"$, não de 5%.

Durante a operação, o título é reavaliado. Se cair de preço, o tomador entrega mais garantia; se subir, recebe parte de volta. O ajuste é a margem de variação (#emph[variation margin]):

$ "margem de variação" = "margem inicial" times "preço de compra"_t - "preço do título"_t $

Resultado positivo indica reforço devido pelo vendedor do título (tomador do dinheiro); negativo, garantia excedente que ele pode pedir de volta. O preço de compra na data $t$ pode incluir os juros acumulados, conforme o contrato.

#exemplo("Um repo do começo ao fim")[
A corretora fictícia Cais Capital vende títulos com valor de mercado de \$10.500.000 e recebe \$10.000.000 por 30 dias, com taxa repo de 5,10% e ano de 360 dias.

+ *Margem inicial:* $"10.500.000"\/"10.000.000" = "105%"$.
+ *Haircut:* $"500.000"\/"10.500.000" = "4,76%"$.
+ *Juros:* $"10.000.000" times "0,0510" times 30\/360 = "42.500"$; o preço de recompra é \$10.042.500.
+ *Reavaliação no décimo dia:* o título cai para \$10.200.000. Supondo que o contrato não considere os juros acumulados, a margem de variação é $"1,05" times "10.000.000" - "10.200.000" = "300.000"$. A Cais entrega mais \$300.000 em títulos ou dinheiro.
+ *Se o título tivesse subido* para \$10.700.000, a conta daria −\$200.000, e a Cais poderia pedir de volta essa garantia.

*Por que a corretora faz isso.* Ela controla \$10,5 milhões em títulos com apenas \$500.000 próprios, uma alavancagem de 21 vezes. Se os títulos rendem 5,90% ao ano, o carregamento de 30 dias é de \$51.625, contra \$42.500 de juros. O ganho de \$9.125 corresponde a 1,83% do capital próprio em um mês. Basta, porém, uma queda de 1% no preço para gerar perda de \$105.000 e transformar o resultado em −19,2% do capital.
]

==== O que determina a taxa repo
#table(columns: (1.5fr, 2.6fr),
  table.header([Fator], [Efeito sobre a taxa]),
  [Nível das taxas de mercado monetário], [Sobem e descem juntas],
  [Qualidade da garantia], [Quanto melhor o título, menor a taxa],
  [Prazo], [Prazos maiores em geral pagam mais, se a curva for crescente],
  [Escassez da garantia], [Título muito procurado reduz a taxa, porque quem empresta dinheiro quer o papel],
  [Entrega da garantia], [Se o título não é entregue ao credor ou a um custodiante, a taxa sobe],
)

No repo de garantia geral (#emph[general collateral repo]), qualquer título de uma classe serve; quem fornece dinheiro só quer segurança. No repo especial (#emph[special]), a contraparte quer um título determinado, em geral para entregá-lo em uma venda a descoberto, e aceita receber menos juros para consegui-lo.

==== Usos
- Financiar estoques e posições de #emph[dealers] e de investidores alavancados.
- Aplicar caixa por prazo curto com garantia, alternativa de fundos e tesourarias ao depósito bancário sem garantia.
- Obter um título específico, por repo reverso, para cobrir uma venda a descoberto.
- Executar política monetária: o banco central injeta reservas comprando títulos em repo e as retira vendendo.

==== Riscos
A garantia diminui o risco, sem eliminá-lo. Permanecem:

- Risco de contraparte (#emph[default risk]): o tomador não recompra, ou o credor não devolve o título.
- Risco de garantia (#emph[collateral risk]): o valor do título cai e a venda não cobre a dívida, em especial quando emissor do título e tomador estão correlacionados.
- Risco de margem (#emph[margining risk]): as chamadas são atrasadas ou disputadas.
- Risco jurídico (#emph[legal risk]): não ser possível executar a garantia em uma jurisdição.
- Risco de compensação e liquidação (#emph[netting and settlement risk]): falhas ao compensar obrigações ou entregar títulos e dinheiro.

Há também um risco sistêmico. Quando os preços caem, os #emph[haircuts] costumam subir. Os tomadores precisam vender títulos para reduzir a alavancagem, e as vendas derrubam os preços outra vez.

No repo bilateral, as partes cuidam elas mesmas da custódia e da avaliação. No repo tripartite (#emph[tri-party repo]), um agente independente, em geral um banco custodiante, guarda os títulos, avalia-os e processa a margem. O tripartite ganha escala e reduz custos operacionais, mas o agente não garante a dívida: o risco de crédito continua entre as duas partes.

#atencao[
"Repo" e "repo reverso" são a mesma operação vista de lados opostos. Pergunte quem fica com o dinheiro. Quem entrega o título e recebe dinheiro faz um repo (toma emprestado); quem entrega dinheiro e recebe o título faz um repo reverso (empresta).
]

=== 4.5 Financiamento de longo prazo: grau de investimento e alto rendimento
A empresa com boa classificação tem poder de escolha. Emite sem garantia, em vários prazos, com poucos covenants, e distribui os vencimentos ao longo dos anos para não ter de rolar muito de uma só vez. Seu yield é composto sobretudo pela taxa de governo, somada a um #emph[spread] pequeno; por isso o preço reage principalmente às taxas de juros.

A empresa de alto rendimento negocia em outra posição. A probabilidade de inadimplemento é relevante, e o contrato é desenhado para limitá-la e para repartir as perdas. O prazo é menor, porque os credores não querem prever o distante; os covenants são mais restritivos; a garantia é comum. A dívida costuma incluir empréstimos alavancados (#emph[leveraged loans]), de taxa flutuante, sêniores e garantidos, pagáveis antecipadamente ao par, combinados com títulos de taxa fixa.

#table(columns: (1.1fr, 1.8fr, 1.8fr),
  table.header([Aspecto], [Grau de investimento], [Alto rendimento]),
  [Prazos], [De curtos a muito longos, em escada], [Em geral até cerca de dez anos],
  [Garantia], [Predomina dívida sem garantia], [Garantia frequente, sobretudo nos empréstimos],
  [Covenants], [Poucos e pouco restritivos], [Mais numerosos: endividamento, dividendos, venda de ativos],
  [Resgate antecipado], [#emph[Make-whole] é comum], [Opção a preço fixo após período de proteção],
  [Componente dominante do yield], [Taxa de referência], [#emph[Spread] de crédito],
  [Análise], [Capacidade de pagamento, tendências de rating], [Recuperação, ordem de prioridade, caixa de curto prazo],
  [Comportamento], [Parecido com títulos do governo], [Parcialmente parecido com ações],
)

O resgate antecipado explica bem a diferença. A empresa de grau especulativo que melhora quer refinanciar com #emph[spread] menor, e paga por esse direito com cupom mais alto na emissão.

#exemplo("O valor de refinanciar depois da melhora de crédito")[
A fictícia Vértice Papéis, de alto rendimento, emitiu \$400 milhões a 8,00%, com prazo de sete anos e resgate permitido a partir do terceiro ano a 104% do par. Três anos depois, seu rating melhora e ela consegue se financiar a 6,25% por quatro anos.

+ Economia anual de juros: $400 times ( "8,00%" - "6,25%" ) = "7,0 milhões"$.
+ Prêmio de resgate: $400 times "4%" = "16,0 milhões"$.
+ Prazo de recuperação simples: $16\/7 = "2,3 anos"$, inferior aos quatro anos restantes.

A empresa tende a refinanciar. Para o investidor, o resultado é menos atraente: o crédito que ele acertou em escolher melhorou, e sua recompensa foi limitada ao prêmio de 4 pontos. A assimetria é própria do alto rendimento. A conta simples ignora o valor do dinheiro no tempo e os custos da nova emissão, que uma análise completa incluiria.
]

#prova[
- #emph[Haircut] divide pelo valor do título; margem inicial divide pelo dinheiro emprestado.
- Garantia especial (escassa) significa taxa repo #strong[menor].
- Linha não comprometida: mais barata e menos confiável. Revolver: mais confiável.
- CP exige linha de reserva por causa do risco de rolagem.
- Repo tripartite reduz custo operacional, não o risco de crédito.
- Em alto rendimento, o #emph[spread] pesa mais do que a taxa de referência no yield e no retorno.
]

#mercado[
A operação compromissada também é central no Brasil, tanto na gestão de liquidez pelo Banco Central quanto na aplicação de caixa por fundos. O paralelo do CP são as notas comerciais, e o da cessão de recebíveis inclui os fundos de investimento em direitos creditórios (FIDC). Os nomes locais não são cobrados na prova.
]

#resumo[
- O risco de rolagem é o preço da dívida curta e explica linhas comprometidas e de reserva.
- Linhas: não comprometida, comprometida e rotativa, em ordem crescente de confiabilidade.
- #emph[Factoring] é venda de recebíveis; o empréstimo garantido apenas os vincula.
- CP é curto, sem garantia, para emissores de bom crédito.
- Bancos combinam depósitos, interbancário, CDs, CP e repos; as fontes de atacado são as mais instáveis.
- Repo é empréstimo garantido: juros em base 360, #emph[haircut] sobre o valor do título, margem ajustada ao preço.
- Contraparte, garantia, margem, jurídico e liquidação são os riscos que permanecem.
- Grau de investimento: prazos longos, poucos covenants, sensível a juros. Alto rendimento: garantias, covenants, opções de resgate, sensível a crédito.
]

#questoes((
  (q: [Em um repo, o título entregue vale \$8.200.000 e o dinheiro emprestado é de \$7.872.000. O #emph[haircut] é mais próximo de:],
    a: [4,00%.], b: [4,17%.], c: [96,00%.], r: "A",
    e: [(8.200.000 − 7.872.000) / 8.200.000 = 328.000 / 8.200.000 = 4,00%. A alternativa B divide pelo dinheiro emprestado e, por isso, corresponde ao excesso da margem inicial sobre 100%. A C é a parcela do valor do título que foi financiada, o complemento do #emph[haircut].]),
  (q: [Um fundo empresta \$25.000.000 em um repo de 14 dias com taxa de 4,86% ao ano, base 360. Os juros recebidos são mais próximos de:],
    a: [\$46.603.], b: [\$47.250.], c: [\$50.625.], r: "B",
    e: [25.000.000 × 0,0486 × 14 / 360 = 47.250. A alternativa A usa ano de 365 dias; a C conta 15 dias em vez de 14.]),
  (q: [Um repo tem margem inicial de 102% e preço de compra de \$20,0 milhões. O título dado em garantia vale agora \$20,1 milhões. Desconsiderando os juros acumulados, a margem de variação é de:],
    a: [\$300.000, a entregar pelo tomador do dinheiro.], b: [\$300.000, a entregar pelo fornecedor do dinheiro.], c: [zero, porque o título ainda vale mais do que o empréstimo.], r: "A",
    e: [1,02 × 20,0 − 20,1 = 0,3 milhão, positivo, devido por quem tomou o dinheiro e entregou o título. A alternativa B inverte as partes. Em C, o valor ainda cobre o empréstimo, mas o contrato exige 102%, não 100%.]),
  (q: [Em relação a uma linha de crédito não comprometida, uma linha comprometida oferece à empresa:],
    a: [custo menor, porque o banco conhece melhor o cliente.], b: [dispensa de juros sobre a parcela sacada.], c: [maior segurança de acesso, em troca de uma taxa de compromisso.], r: "C",
    e: [O compromisso formal do banco reduz o risco de ficar sem recursos, e a taxa de compromisso remunera essa obrigação. O custo total é maior, não menor (A), e os juros sobre o saque continuam devidos (B).]),
  (q: [Investidores em #emph[commercial paper] costumam exigir que o emissor mantenha linhas bancárias de reserva principalmente por causa do risco de:],
    a: [variação cambial.], b: [rolagem.], c: [resgate antecipado.], r: "B",
    e: [O CP costuma ser pago com nova emissão; se o mercado se fechar, a linha fornece o dinheiro. O CP doméstico não envolve câmbio (A) e, por ser muito curto, não costuma ter opção de resgate relevante (C).]),
  (q: [Mantidos os demais fatores, a taxa de um repo tende a ser menor quando:],
    a: [o título dado em garantia está escasso e é muito procurado.], b: [a garantia tem qualidade de crédito inferior.], c: [o título não é entregue ao fornecedor do dinheiro.], r: "A",
    e: [Quem precisa daquele título aceita receber menos juros para obtê-lo; é o repo especial. Garantia pior (B) e ausência de entrega (C) aumentam o risco do fornecedor do dinheiro e elevam a taxa.]),
  (q: [Em comparação com emissores de grau de investimento, é mais provável que emissores de alto rendimento:],
    a: [emitam títulos de prazo mais longo.], b: [tenham yields explicados sobretudo pela taxa de referência.], c: [aceitem covenants mais restritivos e ofereçam garantias.], r: "C",
    e: [A maior probabilidade de inadimplemento leva os credores a exigir proteção contratual. Os prazos tendem a ser menores (A), e o #emph[spread] de crédito tem peso maior no yield (B, que descreve o grau de investimento).]),
  (q: [Uma empresa vende suas contas a receber, com desconto, a uma instituição que passa a cobrar os clientes. A operação é:],
    a: [um empréstimo com garantia de recebíveis.], b: [#emph[factoring].], c: [um acordo de crédito rotativo.], r: "B",
    e: [A venda dos créditos e a transferência da cobrança caracterizam o #emph[factoring]. No empréstimo garantido (A) a empresa mantém a propriedade e a cobrança. O rotativo (C) é uma linha bancária de vários anos.]),
  (q: [Um investidor quer vender a descoberto um título soberano específico e precisa obtê-lo por alguns dias. A operação mais adequada é:],
    a: [tomar dinheiro em um repo de garantia geral.], b: [emitir #emph[commercial paper] lastreado no título.], c: [fornecer dinheiro em um repo reverso que tenha o título como garantia.], r: "C",
    e: [No repo reverso, o investidor entrega dinheiro e recebe o título, que pode então vender. Em A ele receberia dinheiro e teria de entregar um título. Em B haveria captação de recursos, sem acesso ao papel.]),
  (q: [Uma linha comprometida de \$50 milhões cobra 6,0% ao ano sobre o valor sacado e 0,30% ao ano sobre o não sacado. Com \$20 milhões sacados durante o ano todo, o custo efetivo sobre o valor sacado é mais próximo de:],
    a: [6,00%.], b: [6,45%.], c: [6,75%.], r: "B",
    e: [Juros de 1.200.000 mais taxa de 30.000.000 × 0,30% = 90.000 somam 1.290.000, ou 6,45% de 20 milhões. A alternativa A ignora a taxa de compromisso; a C a aplica sobre o limite total de 50 milhões.]),
))
