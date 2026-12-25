#import "../estilo.typ": *
== Módulo 3 --- Emissão e negociação de renda fixa
#objetivos[
- Classificar títulos por emissor, qualidade de crédito, prazo, moeda e critério ambiental ou social.
- Associar cada segmento aos investidores que o procuram e explicar a razão da preferência.
- Descrever como se constroem os índices de renda fixa e por que são mais difíceis de replicar do que os de ações.
- Distinguir as formas de colocação no mercado primário e calcular os recursos líquidos do emissor.
- Comparar o mercado secundário de títulos com o de ações quanto a estrutura, liquidez, custos e liquidação.
]

=== 3.1 Por que segmentar o mercado
Uma grande empresa tem, na maioria das vezes, um único tipo de ação ordinária negociada em bolsa. A mesma empresa pode ter dezenas de títulos de dívida, com prazos, moedas, cupons e garantias distintos. Multiplique isso por governos, bancos e veículos de securitização, e o resultado é um mercado com um número de instrumentos muito maior do que o de ações, no qual a maioria deles quase não é negociada depois da emissão. A segmentação é a ferramenta que permite a emissores, investidores e analistas se orientarem.

==== Por tipo de emissor
O corte mais amplo separa títulos de governos, de empresas e estruturados, isto é, lastreados em carteiras de ativos. O grupo dos governos inclui o soberano e os quase soberanos, como agências, entes locais e supranacionais. Empresas dividem-se em financeiras e não financeiras; a distinção é relevante porque bancos têm balanços alavancados por natureza e um regulador que pode impor perdas aos credores.

==== Por qualidade de crédito
As agências classificam emissores e emissões em escalas ordenadas. A fronteira mais importante separa o grau de investimento (#emph[investment grade]), de BBB− ou Baa3 para cima, do alto rendimento (#emph[high yield]), abaixo disso, também chamado de grau especulativo. Ela importa porque muitos mandatos e reguladores a adotam como limite. O emissor que cai de um lado para o outro é um "anjo caído" (#emph[fallen angel]), e a venda forçada por fundos que não podem manter seus títulos costuma pressionar os preços além do que a piora do crédito justificaria.

==== Por prazo
Mercado monetário até um ano; curto prazo, intermediário e longo, daí em diante. Os limites variam com a fonte, mas a faixa de 1 a 10 anos para o intermediário e acima de 10 para o longo é usual.

==== Por moeda, geografia e critério de sustentabilidade
A moeda de denominação define quais taxas de juros e de câmbio afetam o investidor. A geografia separa mercados desenvolvidos de emergentes, com os emergentes subdivididos em dívida em moeda local e em moeda forte. Os títulos temáticos (#emph[green], #emph[social], #emph[sustainability bonds]) formam um segmento definido pelo uso dos recursos.

=== 3.2 Quem investe em cada segmento
O investidor de renda fixa raramente procura "o maior retorno". Procura fluxos que se encaixem em uma obrigação, em um horizonte ou em uma restrição regulatória. Daí a segmentação natural da demanda.

#fig("06_renda_fixa/figuras/p1_mapa_investidores", [Mapa simplificado de quem costuma investir em cada região de prazo e crédito. As fronteiras são tendências, não regras.], largura: 88%)

#table(columns: (1.3fr, 1.9fr, 1.9fr),
  table.header([Investidor], [O que precisa], [O que compra]),
  [Tesourarias de empresas e fundos de curto prazo (#emph[money market funds])], [Liquidez e preservação de principal], [Títulos de curto prazo do Tesouro, #emph[commercial paper], repos],
  [Bancos], [Reserva de liquidez exigida por regulação], [Títulos soberanos e de agências, curtos e intermediários],
  [Bancos centrais], [Política monetária e reservas internacionais], [Títulos soberanos muito líquidos],
  [Fundos de pensão e seguradoras de vida], [Cobrir passivos de décadas], [Títulos longos, sobretudo de grau de investimento],
  [Seguradoras de danos], [Pagar sinistros de prazo mais curto e incerto], [Títulos curtos e intermediários de boa qualidade],
  [Fundos de títulos e ETFs], [Acompanhar ou superar um índice], [O universo definido pelo mandato],
  [#emph[Hedge funds] e fundos especializados], [Explorar risco de crédito e erros de preço], [Alto rendimento, dívida em dificuldade],
)

O caso das entidades com passivos longos merece atenção. Uma seguradora que promete aposentadorias por 30 anos não está "segura" ao aplicar em papéis de 90 dias. Se as taxas caírem, a receita dos ativos despencará, enquanto o valor presente do que deve aumentará. Para ela, o título longo é o investimento que reduz risco. Risco, em renda fixa, é sempre relativo ao que se precisa pagar.

=== 3.3 Índices de renda fixa
Um índice serve para medir o mercado, comparar gestores e dar base a fundos passivos. A técnica de cálculo é a mesma dos índices de ações: média dos retornos dos componentes, ponderada em geral pelo valor de mercado. O retorno total soma variação de preço, juros e reinvestimento. As diferenças surgem da natureza dos títulos.

+ #strong[Número de componentes.] Um emissor entra com muitos títulos; um índice amplo pode ter milhares ou dezenas de milhares deles.
+ #strong[Rotatividade alta.] Títulos vencem, são resgatados e são emitidos todos os dias. Quando o prazo remanescente cai abaixo do mínimo do índice, por exemplo um ano, o título sai. Por isso a recomposição costuma ser mensal, contra a revisão trimestral ou semestral comum em ações.
+ #strong[Peso dos mais endividados.] A ponderação por valor de mercado dá mais espaço a quem deve mais. Em ações, um peso maior reflete empresas mais valiosas; em títulos, reflete dívidas maiores. A distorção é conhecida em inglês como #emph[bums problem].
+ #strong[Características que mudam.] Se os governos alongam seus prazos, a sensibilidade do índice a juros aumenta sem que nenhum gestor tenha tomado decisão. Quem usa o índice como referência recebe esse risco de forma passiva.
+ #strong[Preços pouco observáveis.] Muitos componentes não são negociados todos os dias, e seus preços são estimados.

Como consequência, a replicação integral é inviável na maior parte dos índices amplos, e os fundos passivos usam amostragem: compram um subconjunto de títulos que reproduz prazo, setor, crédito e sensibilidade a juros do índice.

==== Tipos de índice
#table(columns: (1.2fr, 2.6fr),
  table.header([Tipo], [O que abrange]),
  [Agregado (#emph[aggregate])], [Vários setores e, conforme o caso, muitos países: governos, corporativos de grau de investimento, securitizados. O Bloomberg Global Aggregate é um exemplo conhecido],
  [Setorial], [Só um segmento: soberanos, corporativos, alto rendimento, títulos de mercados emergentes],
  [Por prazo ou moeda], [Recortes como 1 a 3 anos, ou títulos em euros],
  [Temático ou ESG], [Aplica filtros ambientais, sociais e de governança, por exclusão ou por peso],
)

#exemplo("O emissor mais endividado ganha peso")[
Um índice hipotético tem três emissores, com títulos em circulação de valor de mercado de \$60, \$25 e \$15 bilhões.

*Pesos iniciais:* 60%, 25% e 15%. O retorno do mês foi de 2,0%, −1,0% e 4,0%, respectivamente. O retorno do índice é
$ "0,60" times "2,0%" + "0,25" times (-"1,0%") + "0,15" times "4,0%" = "1,55%" $

*Recomposição.* Partindo dos valores iniciais, o primeiro emissor lança mais \$20 bilhões em dívida. Seu peso sobe para $80\/120 = "66,7%"$, e os dos demais caem para 20,8% e 12,5%.

O fundo passivo precisa comprar mais títulos do emissor que acabou de se endividar, e vender dos outros. Um investidor em ações só aumenta o peso relativo de uma empresa quando o mercado a valoriza mais; aqui, o gatilho foi o aumento da dívida. A média simples dos três retornos seria de 1,67%, o que mostra a influência da ponderação.
]

#atencao[
Retorno de índice de títulos não é o yield do índice. O yield é a taxa prometida se tudo for mantido até o vencimento; o retorno inclui a variação de preços do período e pode ser negativo mesmo com yield alto, como acontece quando as taxas sobem depressa.
]

=== 3.4 Mercado primário
No mercado primário (#emph[primary market]), o emissor vende títulos novos e recebe o dinheiro. O emissor frequente (#emph[repeat issuer]) já tem títulos em circulação, documentação pronta e uma curva de referência; o estreante (#emph[debut issuer]) precisa explicar-se aos investidores em apresentações (#emph[roadshow]) e, em geral, paga um prêmio.

==== Oferta pública
Na oferta pública (#emph[public offering]), qualquer investidor pode comprar. Há três mecanismos:

- Oferta com garantia firme (#emph[underwritten offering]): um banco ou sindicato compra a emissão inteira do emissor a um preço acertado e a revende. O risco de não vender é do banco, que cobra por isso.
- Melhores esforços (#emph[best efforts]): o banco atua como corretor, vende o que conseguir e recebe comissão. O risco de colocação continua com o emissor.
- Leilão (#emph[auction]): os investidores apresentam lances. É o método preferido dos governos, estudado no Módulo 5.

O registro de prateleira (#emph[shelf registration]) permite registrar um programa e, depois, vender títulos em várias parcelas ao longo do tempo, com documentação resumida. Ele favorece o emissor frequente, que consegue aproveitar uma janela de mercado em um dia. Outra prática comum é a reabertura (#emph[reopening] ou #emph[tap]): em vez de criar um título novo, vende-se mais do que já existe, com o mesmo cupom e vencimento, ao preço de mercado, o que aumenta a liquidez da série.

==== Colocação privada
A colocação privada (#emph[private placement]) é vendida a um grupo restrito de investidores qualificados, sem registro público. As condições são negociadas e podem incluir covenants sob medida. Em compensação, o investidor aceita um título com pouca ou nenhuma negociação e costuma exigir yield maior. O empréstimo sindicalizado fica a meio caminho entre o empréstimo bancário e o título.

#exemplo("Quanto o emissor recebe de verdade")[
A fictícia Serra Verde Alimentos emite \$300 milhões de principal, com garantia firme, a 99,50% do par. A comissão do sindicato é de 0,65% do principal.

+ Valor pago pelos investidores: $300 times "0,9950" = "298,50 milhões"$.
+ Comissão: $300 times "0,0065" = "1,95 milhão"$.
+ Recursos líquidos: $"298,50" - "1,95" = "296,55 milhões"$, ou 98,85% do principal.

A empresa pagará juros e principal sobre \$300 milhões, mas dispõe de \$296,55 milhões. Seu custo efetivo é, portanto, maior que o cupom e também maior que o yield visto pelo investidor. Se a oferta fosse de melhores esforços e só 80% dos títulos encontrassem comprador, os recursos cairiam na mesma proporção, sem que o banco tivesse de cobrir a falta.
]

=== 3.5 Mercado secundário
No mercado secundário (#emph[secondary market]), os investidores negociam entre si títulos já emitidos. O emissor não recebe nada, mas tem interesse em que o mercado funcione: o preço negociado hoje indica quanto custará a próxima emissão, e a possibilidade de revenda faz os investidores aceitarem yields menores.

A maior parte dos títulos é negociada em balcão (#emph[over-the-counter], OTC), com intermediários (#emph[dealers]) que compram e vendem de sua própria carteira. O #emph[dealer] cota um preço de compra (#emph[bid]) e um de venda (#emph[ask] ou #emph[offer]); a diferença entre os dois remunera o capital empatado e o risco de carregar o estoque. A diferença é pequena em títulos soberanos recentes e grandes, e larga em títulos corporativos pequenos, antigos ou de crédito frágil. Plataformas eletrônicas de cotação ganharam participação, mas a lógica continua sendo a de consultar intermediários, e não a de um livro central de ofertas.

Entre títulos do governo de prazo semelhante, os emitidos por último, chamados de #emph[on-the-run], são os mais líquidos. No crédito, os títulos recém-emitidos de grandes empresas são negociados com frequência nas primeiras semanas e depois "adormecem" em carteiras que os levam ao vencimento.

#exemplo("O custo de entrar e sair")[
Um #emph[dealer] cota um título corporativo a 99,20 na compra e 99,65 na venda, em porcentagem do par. Um fundo compra \$2 milhões de principal e, no mesmo dia, precisa vender tudo.

+ Desembolso: $"2.000.000" times "0,9965" = "1.993.000"$.
+ Recebimento: $"2.000.000" times "0,9920" = "1.984.000"$.
+ Custo de ida e volta: \$9.000, ou $"0,45"\/"99,425" = "0,453%"$ do preço médio, cerca de 45 pontos-base.

Se o título rende 100 pontos-base a mais por ano do que um do governo, quase metade do prêmio anual foi consumida em uma única rodada. O #emph[spread] de crédito, portanto, remunera também a falta de liquidez.
]

==== Liquidação
A liquidação (#emph[settlement]) é a troca efetiva do título pelo dinheiro. T+1 indica um dia útil depois da negociação, e T+0 ou #emph[cash settlement], o mesmo dia. Títulos de governo costumam liquidar em T+1 e instrumentos do mercado monetário, em T+0 ou T+1. Títulos corporativos seguem T+1 ou T+2 conforme o mercado, com tendência de encurtamento: os Estados Unidos adotaram T+1 em maio de 2024, e a União Europeia tem a mudança marcada para outubro de 2027.

==== Títulos em dificuldade
Quando o emissor está em inadimplemento ou próximo dele, seus títulos passam a negociar como dívida em dificuldade (#emph[distressed debt]). O preço fica muito abaixo do par e deixa de refletir a taxa de juros, passando a refletir o valor que se espera recuperar. Os compradores típicos são fundos especializados, que participam da reestruturação e, às vezes, recebem ações da empresa reorganizada.

=== 3.6 Renda fixa e ações lado a lado
#table(columns: (1.1fr, 1.9fr, 1.9fr),
  table.header([Aspecto], [Renda fixa], [Ações]),
  [Frequência de emissão], [Alta: dívidas vencem e são refinanciadas], [Baixa: abertura de capital e poucas ofertas subsequentes],
  [Instrumentos por emissor], [Muitos, todos diferentes entre si], [Um ou poucos],
  [Processo de emissão], [Rápido para emissores conhecidos; às vezes horas], [Mais longo e com maior divulgação],
  [Local de negociação], [Balcão, com #emph[dealers]], [Bolsas e plataformas com livro de ofertas],
  [Transparência], [Menor; divulgação pós-negociação em alguns mercados], [Maior, com cotações públicas contínuas],
  [Investidores], [Predominância de instituições], [Instituições e pessoas físicas],
  [Fim da vida], [Vencimento], [Sem data, salvo recompra, fusão ou falência],
)

A comparação explica várias diferenças práticas. Como cada emissão tem quantidade fixa e muitos compradores a guardam até o fim, a liquidez se fragmenta. Como a informação de preços é menor, o investidor precisa de modelos para avaliar o que não negociou, assunto do Módulo 6.

#prova[
- Garantia firme: risco de colocação do banco. Melhores esforços: risco do emissor.
- "Ponderado por valor de mercado" em títulos significa mais peso para quem #strong[deve] mais.
- Índices de títulos têm mais componentes e maior rotatividade do que os de ações; por isso, amostragem no lugar de réplica integral.
- Fundo de pensão combina com título longo; tesouraria de empresa, com curto. Pergunte qual é o passivo.
- No mercado secundário o emissor não recebe recursos.
]

#mercado[
No Brasil, a oferta pública de títulos de dívida privada é regulada pela Comissão de Valores Mobiliários, e os índices mais usados para títulos públicos são os da família IMA, calculados pela ANBIMA, com recortes por indexador e prazo. Esses nomes não caem na prova.
]

#resumo[
- Os segmentos se definem por emissor, crédito, prazo, moeda, geografia e tema.
- A fronteira entre BBB− e BB+ separa grau de investimento de alto rendimento e gera vendas forçadas.
- O investidor escolhe o segmento pelo seu passivo, horizonte e regulação.
- Índices de títulos têm muitos componentes, rotatividade alta e peso maior para os mais endividados.
- No primário: garantia firme, melhores esforços, leilão, registro de prateleira e colocação privada.
- O emissor recebe o preço menos a comissão e paga juros sobre o principal.
- O secundário é de balcão, e o custo aparece na diferença entre compra e venda.
- Títulos em dificuldade são avaliados pela recuperação esperada, não pelo cupom.
]

#questoes((
  (q: [Uma seguradora de vida com passivos concentrados entre 20 e 30 anos procura reduzir o descasamento entre ativos e passivos. O investimento mais adequado é:],
    a: [#emph[commercial paper] de emissores de primeira linha.], b: [títulos soberanos com vencimento de dois anos.], c: [títulos corporativos de grau de investimento de longo prazo.], r: "C",
    e: [Ativos longos têm fluxos e sensibilidade a juros próximos dos passivos. As alternativas A e B têm risco de preço baixo, mas expõem a seguradora ao reinvestimento por décadas, que é o risco relevante para ela.]),
  (q: [Em um índice de títulos ponderado pelo valor de mercado, um emissor que dobra o volume de dívida em circulação, com os demais constantes, tende a:],
    a: [ter o peso reduzido, porque o risco de crédito aumentou.], b: [ter o peso aumentado, embora esteja mais endividado.], c: [manter o peso, porque o número de emissores não mudou.], r: "B",
    e: [O peso acompanha o valor de mercado da dívida. O risco de crédito (A) só afetaria o peso pela queda de preço, normalmente bem menor que a duplicação do volume. O número de emissores (C) só seria relevante em um índice de pesos iguais por emissor.]),
  (q: [Em comparação com índices de ações, é mais provável que os índices amplos de títulos tenham:],
    a: [maior rotatividade e mais componentes.], b: [menor rotatividade e mais componentes.], c: [maior rotatividade e menos componentes.], r: "A",
    e: [Vencimentos e novas emissões frequentes elevam a rotatividade, e cada emissor contribui com vários títulos. As alternativas B e C acertam só metade da comparação.]),
  (q: [Em uma oferta de melhores esforços (#emph[best efforts]), o risco de que parte da emissão não seja vendida é assumido:],
    a: [pelo emissor.], b: [pelo banco coordenador.], c: [pelo agente fiduciário.], r: "A",
    e: [O banco atua como corretor e não compra o que sobra. Ele só assumiria o risco (B) na oferta com garantia firme. O agente fiduciário (C) fiscaliza a escritura e não participa da colocação.]),
  (q: [Uma empresa emite \$200 milhões de principal, com garantia firme, a 98,75% do par. A comissão dos bancos é de 0,60% do principal. Os recursos líquidos são mais próximos de:],
    a: [\$196,30 milhões.], b: [\$197,50 milhões.], c: [\$198,80 milhões.], r: "A",
    e: [200 × 0,9875 = 197,50; comissão de 200 × 0,006 = 1,20; líquido de 196,30. A alternativa B esquece a comissão; a C desconta a comissão do par e ignora o preço de emissão.]),
  (q: [Um título é cotado a 101,10 na compra e 101,40 na venda. Um investidor que compra \$5 milhões de principal e vende em seguida às mesmas cotações incorre em custo de:],
    a: [\$7.500.], b: [\$15.000.], c: [\$30.000.], r: "B",
    e: [Compra-se a 101,40 e vende-se a 101,10: 0,30% × 5.000.000 = 15.000. A alternativa A mede apenas meia diferença, que é o custo de uma ponta em relação ao preço médio; a C conta a diferença duas vezes.]),
  (q: [Um título corporativo que perde o grau de investimento frequentemente sofre queda de preço maior que a sugerida pela mudança na probabilidade de inadimplemento. A explicação mais provável é:],
    a: [o aumento automático do cupom de todos os títulos rebaixados.], b: [a retirada obrigatória do título de circulação pelo emissor.], c: [a venda por fundos cujo mandato proíbe alto rendimento.], r: "C",
    e: [Investidores com restrição de rating vendem ao mesmo tempo, para uma base de compradores menor. O aumento de cupom (A) só existe em títulos com cláusula #emph[step-up] e atenuaria a queda. Não há regra geral que obrigue o emissor a retirar o título (B).]),
  (q: [Em comparação com o mercado secundário de ações, o de títulos corporativos se caracteriza mais provavelmente por:],
    a: [negociação concentrada em livros centrais de ofertas.], b: [negociação em balcão por meio de #emph[dealers], com menor transparência.], c: [maior participação relativa de pessoas físicas.], r: "B",
    e: [A maior parte dos títulos é negociada em balcão, com intermediários que carregam estoque. O livro central de ofertas (A) é característico das bolsas de ações, e a participação de pessoas físicas (C) é maior em ações.]),
  (q: [Um emissor frequente quer registrar um programa único e vender títulos em parcelas ao longo de dois anos, conforme as condições de mercado. O instrumento mais adequado é:],
    a: [a oferta com garantia firme de toda a quantia hoje.], b: [a colocação privada com um só investidor.], c: [o registro de prateleira (#emph[shelf registration]).], r: "C",
    e: [O registro de prateleira foi feito para emissões sucessivas com documentação simplificada. A alternativa A capta tudo de uma vez, sem a flexibilidade desejada; a B restringe o público e não prevê parcelas ao mercado.]),
))
