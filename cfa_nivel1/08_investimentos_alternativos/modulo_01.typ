#import "../estilo.typ": *
== Módulo 1 --- Características, métodos e estruturas dos investimentos alternativos

#objetivos[
- Reconhecer as famílias de investimentos alternativos e os traços que as separam de ações, títulos e caixa.
- Escolher entre fundo, coinvestimento e investimento direto conforme recursos, competência e governança do investidor.
- Explicar a divisão de papéis entre sócios limitados e sócio gestor e os contratos que regem essa relação.
- Calcular taxa de administração e taxa de performance com #emph[hurdle] rígido, flexível, #emph[catch-up] e marca d'água.
- Distribuir o dinheiro de um fundo em uma cascata de quatro etapas e comparar o modelo americano com o europeu, com e sem devolução.
]

=== 1.1 O que torna um investimento "alternativo"

A expressão investimentos alternativos (#emph[alternative investments]) define um grupo pelo que ele não é. Ficam nele os ativos e as estratégias que não se resumem à compra de ações, títulos de renda fixa e instrumentos de caixa negociados em mercados públicos. A definição por exclusão gera um conjunto heterogêneo, em que uma fazenda, um empréstimo privado e um fundo que vende ações a descoberto dividem a mesma prateleira. Duas perguntas ajudam a organizá-lo: o ativo é diferente (um pedágio, uma floresta, uma criptomoeda) ou é a forma de investir que é diferente (o fundo #emph[hedge] que opera ações comuns com alavancagem e venda a descoberto)?

#table(columns: (0.95fr, 1.5fr, 1.55fr),
  table.header([Família], [O que contém], [De onde vem o retorno]),
  [Capital privado (#emph[private capital])], [Participações em empresas fechadas (#emph[private equity]) e crédito negociado fora do mercado público (#emph[private debt])], [Crescimento e melhoria das empresas, alavancagem, venda da participação; juros e prêmios no crédito],
  [Imóveis (#emph[real estate])], [Propriedades residenciais e comerciais, dívida imobiliária, REITs], [Aluguéis e valorização],
  [Infraestrutura (#emph[infrastructure])], [Estradas, energia, saneamento, telecomunicações, hospitais e escolas], [Tarifas, contratos de longo prazo e valorização da concessão],
  [Recursos naturais (#emph[natural resources])], [Terra, florestas plantadas, lavouras e #emph[commodities]], [Arrendamento, colheita, crescimento biológico, variação de preços],
  [Fundos #emph[hedge] (#emph[hedge funds])], [Estratégias com derivativos, venda a descoberto e alavancagem], [Habilidade do gestor e prêmios de risco específicos],
  [Ativos digitais (#emph[digital assets])], [Criptomoedas, #emph[stablecoins] e #emph[tokens]], [Variação de preço e, em alguns casos, renda de validação ou direitos do ativo],
)

Imóveis, infraestrutura e recursos naturais são frequentemente reunidos sob o nome de ativos reais (#emph[real assets]), porque há um bem tangível na origem do fluxo de caixa.

Apesar da variedade, alguns traços se repetem, e a prova cobra a ligação entre o traço e a sua consequência:

- *Baixa liquidez.* Vender uma participação em empresa fechada ou um edifício leva meses e exige descontos. O investidor espera ser remunerado por isso com um prêmio de iliquidez (#emph[illiquidity premium]).
- *Horizonte longo.* O capital fica comprometido por anos, às vezes por mais de uma década, e o investidor não controla quando ele volta.
- *Especialização do gestor.* Cada nicho pede conhecimento próprio. A distância entre bons e maus gestores tende a ser maior do que em fundos de ações listadas, de modo que escolher o gestor pesa tanto quanto escolher a classe.
- *Informação escassa.* Há menos divulgação obrigatória, os preços resultam de avaliações e não de negócios contínuos, e os históricos são curtos e sujeitos a vieses.
- *Estrutura e custos próprios.* Predominam sociedades com regras contratuais, tratamento tributário específico, taxa de performance e valores mínimos altos.
- *Correlação baixa ou moderada com ativos tradicionais.* É o argumento de diversificação. Parte da correlação medida, porém, é baixa apenas porque as avaliações demoram a refletir o mercado, assunto do Módulo 2.

#atencao[Correlação baixa não significa risco baixo. O ativo pode ser muito volátil e ainda assim diversificar. Em crises, além disso, as correlações costumam subir justamente quando a proteção seria mais útil.]

Essas características dizem também quem pode investir. Fundos de pensão, seguradoras, fundações, fundos soberanos e famílias com grande patrimônio suportam prazos longos porque suas necessidades de caixa são previsíveis em relação ao tamanho da carteira. Para um investidor que pode precisar do dinheiro no ano seguinte, o prêmio de iliquidez não compensa.

=== 1.2 Três métodos: fundo, coinvestimento e investimento direto

Decidido o "o quê", falta o "como". O investidor pode entregar a decisão a um gestor, participar de negócios selecionados ao lado dele ou fazer tudo sozinho.

#definicao("fundo, coinvestimento e investimento direto")[
No *investimento por fundo* (#emph[fund investing]), o investidor aporta em um veículo coletivo e o gestor escolhe, administra e vende os ativos. No *coinvestimento* (#emph[co-investing]), quem já é cotista do fundo recebe o direito de aplicar uma quantia adicional diretamente em um ativo específico, junto com o fundo e, em geral, com taxas reduzidas ou nulas nessa parcela. No *investimento direto* (#emph[direct investing]), o investidor compra e administra o ativo sem intermediário.
]

#table(columns: (0.9fr, 1.2fr, 1.2fr, 1.2fr),
  table.header([Critério], [Fundo], [Coinvestimento], [Direto]),
  [Quem decide], [O gestor], [O gestor origina; o investidor aceita ou recusa], [O investidor],
  [Custo explícito], [Mais alto: administração e performance], [Intermediário: a parcela extra paga pouco ou nada], [Sem taxas a terceiros, mas com equipe própria],
  [Diversificação], [Maior com um único aporte], [Aumenta a concentração no negócio escolhido], [Menor, salvo para carteiras muito grandes],
  [Competência exigida], [Selecionar e acompanhar o gestor], [Avaliar negócios em prazo curto], [Originar, negociar, gerir e vender],
  [Controle], [Muito baixo], [Baixo a moderado], [Máximo],
)

O caminho habitual de um investidor institucional começa pelos fundos, onde aprende e forma relacionamento, passa pelos coinvestimentos, em que reduz o custo médio e treina a equipe, e em alguns casos chega ao investimento direto. A transição não é obrigatória. O investimento direto só é mais barato quando o volume aplicado dilui o custo de uma equipe permanente.

O coinvestimento guarda uma armadilha: o gestor decide quais negócios oferecer. Se ele oferece apenas os que ficaram grandes demais para o fundo, ou os de que está menos seguro, o coinvestidor sofre seleção adversa (#emph[adverse selection]). Há ainda o prazo: o convite chega com a negociação em andamento e a análise precisa caber em poucas semanas.

#exemplo("o custo médio cai com o coinvestimento")[
A Fundação Ipê compromete \$60 milhões em um fundo com taxa de administração de 2% ao ano e aplica \$20 milhões em um coinvestimento com taxa de 0,5%.

- Taxa no fundo: 2% × 60 = \$1,20 milhão.
- Taxa no coinvestimento: 0,5% × 20 = \$0,10 milhão.
- Custo médio: 1,30 / 80 = 1,625% ao ano.

Aplicar os mesmos \$80 milhões só no fundo custaria \$1,60 milhão. A economia é de \$0,30 milhão por ano. Em troca, um quarto do capital passa a depender de uma única empresa.
]

Antes de aplicar, o investidor faz a diligência prévia (#emph[due diligence]), cujo foco muda com o método. No fundo, avalia-se o gestor: processo, equipe, histórico, conflitos de interesse, controles, prestadores de serviço, liquidez e custos. No coinvestimento e no investimento direto, avalia-se também o próprio ativo.

=== 1.3 Como a propriedade é organizada

O formato mais comum é a sociedade limitada de investimento (#emph[limited partnership]), que separa quem fornece o dinheiro de quem decide.

- *Sócios limitados* (#emph[limited partners], LPs) são os investidores. A responsabilidade deles se restringe ao capital que se comprometeram a aportar. Em contrapartida, não participam da gestão: quem interfere nas decisões pode perder a proteção.
- *Sócio gestor* (#emph[general partner], GP) administra o fundo e responde ilimitadamente pelas obrigações da sociedade. Na prática, o GP costuma ser ele próprio uma empresa de responsabilidade limitada, o que contém o risco pessoal dos seus donos.

A relação é regida pelo contrato social (#emph[limited partnership agreement], LPA), que fixa prazo, política de investimento, taxas, ordem das distribuições e direitos de voto. Cartas paralelas (#emph[side letters]) concedem condições especiais a um investidor, como relatórios adicionais, desconto em taxas ou direito de não participar de determinado setor. Uma cláusula de nação mais favorecida (#emph[most-favored-nation clause]) permite a um LP exigir as vantagens dadas a outro.

O número e o tipo de investidores são restritos pela regulação, que presume que eles entendem o risco: investidores qualificados ou credenciados (#emph[accredited investors]). Isso explica a divulgação menor e o aporte mínimo alto.

#table(columns: (1.1fr, 2.2fr),
  table.header([Área], [Estrutura habitual]),
  [Capital privado], [Sociedade de LPs e GP, com prazo determinado (dez anos, por exemplo, com possíveis extensões), capital comprometido e chamado aos poucos],
  [Fundos #emph[hedge]], [Sociedade limitada ou companhia no exterior, que recebe novas aplicações e paga resgates periódicos, muitas vezes no formato mestre e alimentadores (Módulo 6)],
  [Imóveis], [Propriedade direta, sociedades fechadas ou REITs negociados em bolsa],
  [Infraestrutura], [Sociedade de propósito específico (#emph[special purpose vehicle], SPV), com consórcio e contrato com o poder público],
)

#definicao("capital comprometido, chamado e investido")[
O *capital comprometido* (#emph[committed capital]) é o total que o LP promete aportar. O GP faz *chamadas de capital* (#emph[capital calls] ou #emph[drawdowns]) à medida que surgem negócios. O *capital investido* (#emph[invested capital]) é o que foi efetivamente aplicado e ainda não retornou. A diferença entre o comprometido e o chamado é o *capital a investir* (#emph[dry powder]).
]

=== 1.4 Taxa de administração

A taxa de administração (#emph[management fee]) paga a operação do gestor, independentemente do resultado. O ponto que decide o cálculo é a *base*:

- em fundos #emph[hedge], a base é o patrimônio sob gestão (#emph[assets under management], AUM), medido no começo ou no fim do período;
- em capital privado, a base costuma ser o capital *comprometido* durante o período de investimento e, depois dele, o capital *investido* remanescente.

A cobrança sobre o comprometido tem lógica: o gestor mantém uma equipe procurando negócios antes de chamar o dinheiro. Se cobrasse sobre o investido, teria incentivo para aplicar depressa, mesmo em negócios ruins.

#exemplo("base comprometida e base investida")[
O fundo Araucária tem \$200 milhões comprometidos, taxa de 2% e vida de dez anos. Nos cinco primeiros, a base é o capital comprometido. Nos cinco seguintes, é o investido, que vale 120, 100, 80, 50 e 20 milhões.

+ Anos 1 a 5: 5 × 2% × 200 = \$20,0 milhões.
+ Anos 6 a 10: 2% × (120 + 100 + 80 + 50 + 20) = 2% × 370 = \$7,4 milhões.
+ Total: \$27,4 milhões, isto é, 13,7% do capital comprometido.

Se no ano 3 apenas \$90 milhões estivessem aplicados, a taxa de \$4 milhões representaria 4 / 90 = 4,4% do dinheiro em uso, mais que o dobro da taxa anunciada.
]

=== 1.5 Taxa de performance, hurdle, catch-up e marca d'água

A taxa de performance (#emph[performance fee], #emph[incentive fee] ou, em capital privado, #emph[carried interest]) dá ao gestor uma fração $p$ do lucro. A combinação "2 e 20" significa 2% de administração e 20% de performance. Quatro cláusulas regulam a segunda parte.

*Retorno mínimo* (#emph[hurdle rate] ou #emph[preferred return]). É a taxa $r_h$ que o LP recebe antes de o gestor participar do lucro.

#definicao("hurdle rígido e hurdle flexível")[
Com *hurdle rígido* (#emph[hard hurdle]), o gestor recebe a fração $p$ apenas do retorno que *excede* o mínimo. Com *hurdle flexível* (#emph[soft hurdle]), uma vez superado o mínimo, a performance passa a incidir sobre o retorno *inteiro*. A cláusula que permite ao gestor recuperar a parte dos primeiros pontos é o *catch-up*.
]

Seja $r$ o retorno do período antes da performance. Com hurdle rígido, a remuneração do GP, em porcentagem do capital, é

$ r_"GP" = max[0, p (r - r_h)] $

Com hurdle flexível e catch-up integral, há uma faixa logo acima de $r_h$ em que 100% do lucro vai para o gestor, até que ele tenha $p$ do lucro total. O tamanho $r_"cu"$ dessa faixa resolve $r_"cu" = p (r_h + r_"cu")$:

$ r_"cu" = (p times r_h) / (1 - p) , quad quad r_"GP" = max[0, r_"cu" + p (r - r_h - r_"cu")] quad "para" r >= r_h + r_"cu" $

Substituindo a primeira expressão na segunda, chega-se a $r_"GP" = p times r$: completado o catch-up, o hurdle deixa de fazer diferença. Para retornos entre $r_h$ e $r_h + r_"cu"$, o GP recebe simplesmente $r - r_h$.

#exemplo("o mesmo retorno com três cláusulas")[
Um fundo de \$50 milhões rende 14% no ano. Performance de 20%, hurdle de 6%.

*Hurdle rígido:* 20% × (14% − 6%) = 1,6% → \$0,80 milhão.

*Hurdle flexível com catch-up integral:*
+ LPs recebem os primeiros 6%.
+ Catch-up: 0,20 × 6% / 0,80 = 1,5%, todo do GP. O lucro distribuído chega a 7,5%, e 1,5 / 7,5 = 20%.
+ Sobram 14% − 7,5% = 6,5%, dos quais 20% são do GP: 1,3%.
+ Total do GP: 1,5% + 1,3% = 2,8% → \$1,40 milhão, exatamente 20% × 14%.

*Catch-up parcial de 50%:* acima de 6%, metade do lucro vai para o GP até ele alcançar 20% do total. A faixa $x$ resolve $"0,5" x = "0,2" (6 + x)$, logo $x = 4$. Entre 6% e 10% o GP recebe 2%. O restante, 14% − 10% = 4%, rende mais 0,8%. Total: 2,8%, igual ao integral, porque o retorno já passou do ponto em que o catch-up se completa.
]

A @fig-gp mostra as três regras para diversos retornos. A distância entre a rígida e as flexíveis cresce durante o catch-up e, depois dele, fica constante em 20% × 6% = 1,2 ponto.

#fig("08_investimentos_alternativos/figuras/performance_gp", [Parcela do gestor conforme o retorno do fundo, com performance de 20% e hurdle de 6%. O hurdle rígido corre sempre abaixo; os flexíveis alcançam a reta de 20% do lucro total.]) <fig-gp>

*Marca d'água* (#emph[high-water mark], HWM). É o maior valor, líquido de taxas, que a cota já atingiu em uma data de cobrança. O gestor só recebe performance sobre o que passar dessa marca. A cláusula impede que o investidor pague duas vezes pelo mesmo ganho: uma na subida, outra na recuperação de uma queda.

#exemplo("marca d'água em três anos")[
Cota inicial de \$100, performance de 20%, sem taxa de administração. Os retornos brutos são +20%, −10% e +20%.

#table(columns: (auto, 1fr, 1fr, 1.6fr, 1fr),
  table.header([Ano], [Valor bruto], [Marca vigente], [Performance], [Cota líquida]),
  [1], [120,00], [100,00], [20% × 20,00 = 4,00], [116,00],
  [2], [104,40], [116,00], [zero], [104,40],
  [3], [125,28], [116,00], [20% × 9,28 = 1,86], [123,42],
)

Sem a marca d'água, a performance do ano 3 incidiria sobre todo o ganho do ano: 20% × (125,28 − 104,40) = 4,18. A cláusula poupou \$2,32 por cota.
]

A marca d'água é típica de fundos #emph[hedge], que cobram performance periodicamente sobre valores ainda não realizados. Ela traz um efeito colateral: depois de uma queda profunda, o gestor pode passar anos sem perspectiva de receber, o que o incentiva a arriscar mais ou a encerrar o fundo e abrir outro.

=== 1.6 A cascata de distribuição

Em capital privado, o dinheiro volta quando as empresas são vendidas. A cascata (#emph[distribution waterfall]) é a ordem em que ele é repartido. A versão clássica tem quatro etapas:

+ devolução do capital aportado aos LPs (#emph[return of capital]);
+ retorno preferencial aos LPs, em geral composto ao ano;
+ catch-up do GP;
+ divisão do saldo, por exemplo 80% para LPs e 20% para o GP.

#exemplo("cascata completa em dólares")[
Os LPs aportam \$100 milhões. Três anos depois, o investimento é vendido por \$160 milhões. Retorno preferencial de 8% composto, catch-up integral, performance de 20%.

+ *Capital:* 100,00 para os LPs. Restam 60,00.
+ *Preferencial:* $100 times ("1,08"^3 - 1) = "25,97"$ para os LPs. Restam 34,03.
+ *Catch-up:* 25,97 × 0,20 / 0,80 = 6,49 para o GP. Restam 27,54.
+ *Divisão 80/20:* 22,03 para os LPs e 5,51 para o GP.

Total do GP: 6,49 + 5,51 = \$12,00 milhões = 20% × 60. Total dos LPs: \$148,00 milhões. A TIR bruta é $(160 \/ 100)^(1\/3) - 1 = "16,96%"$ e a dos LPs, $(148 \/ 100)^(1\/3) - 1 = "13,96%"$. A performance custou 3 pontos percentuais ao ano.
]

==== Modelo americano e modelo europeu

Quando o fundo tem vários negócios, é preciso saber se a cascata roda por negócio ou para o fundo inteiro.

- *Americano* (#emph[American waterfall], ou #emph[deal-by-deal]): cada venda lucrativa gera performance imediatamente. Favorece o GP, que recebe mais cedo e pode receber mais se os bons negócios vierem antes dos ruins.
- *Europeu* (#emph[European waterfall], ou #emph[whole-of-fund]): o GP só participa depois que os LPs receberam de volta todo o capital aportado no fundo e o retorno preferencial. Favorece os LPs.

A cláusula de devolução (#emph[clawback]) obriga o GP a restituir performance já recebida se, no fim, ela exceder o que lhe caberia sobre o resultado total. É a correção natural do modelo americano.

#exemplo("dois negócios, três contratos")[
Um fundo aporta \$40 milhões no negócio A, vendido no ano 2 por \$90 milhões, e \$60 milhões no negócio B, vendido no ano 5 por \$35 milhões. Performance de 20%, sem hurdle.

O lucro do fundo é (90 − 40) + (35 − 60) = 50 − 25 = \$25 milhões.

#table(columns: (1.6fr, 1fr, 1fr, 1fr),
  table.header([Contrato], [Ano 2], [Ano 5], [Total do GP]),
  [Americano sem clawback], [20% × 50 = 10], [0], [10],
  [Americano com clawback], [10], [devolve 5], [5],
  [Europeu], [0], [20% × 25 = 5], [5],
)

No europeu, os 90 do ano 2 vão todos para os LPs, porque 90 é menor que os 100 aportados. No ano 5, os primeiros 10 completam o capital e os 25 restantes são lucro. O total do GP iguala o do americano com clawback, mas chega três anos depois. Sem clawback, o GP fica com 10 / 25 = 40% do lucro.
]

#prova[
- "Americano" protege o gestor; "europeu" protege o investidor. A pergunta clássica pede o contrato preferido por um LP: europeu, com clawback e hurdle rígido.
- Hurdle *flexível* rende mais ao GP do que o *rígido*. Marca d'água e clawback protegem o LP.
- Verifique a base da taxa de administração. Comprometido é típico de #emph[private equity]\; patrimônio sob gestão, de #emph[hedge funds].
- Se o enunciado fala em hurdle flexível e o retorno passou do ponto de catch-up, basta calcular $p times r$. Se não passou, faça as etapas.
]

=== 1.7 Alinhamento de interesses e formatos de taxa

As cláusulas existem porque o GP decide e o LP suporta quase toda a perda. A taxa de performance se parece com uma opção de compra dada ao gestor: ele ganha com a alta e, na baixa, perde apenas a remuneração futura. O aporte do próprio gestor no fundo, o hurdle, a marca d'água e a devolução corrigem parte desse desequilíbrio. O investidor deve ler o conjunto, e não cada taxa isolada. Um fundo com 1,5% de administração e hurdle flexível pode sair mais caro que outro com 2% e hurdle rígido.

Três formatos adicionais aparecem no mercado. Na estrutura "ou um ou outro" (#emph[either-or fee]), o gestor recebe o maior valor entre uma administração reduzida e uma performance mais alta. Cotas de fundador (#emph[founders shares]) dão taxas menores aos primeiros investidores de um fundo novo. E descontos por volume ou por prazo premiam quem aceita ficar preso por mais tempo.

#mercado[
O veículo local para #emph[private equity] é o Fundo de Investimento em Participações (FIP), e o fundo multimercado é o parente do #emph[hedge fund]. O mecanismo de marca d'água é conhecido como "linha d'água", e a performance dos multimercados costuma ser cobrada sobre o que excede o CDI, um hurdle rígido na linguagem deste módulo. Nada disso é cobrado na prova.
]

#resumo[
- Alternativos se definem por exclusão: capital privado, imóveis, infraestrutura, recursos naturais, fundos #emph[hedge] e ativos digitais.
- Traços comuns: iliquidez, prazo longo, gestor especializado, pouca informação, custos altos e correlação de baixa a moderada com ativos tradicionais.
- Fundo delega tudo e custa mais; coinvestimento reduz o custo e concentra; direto dá controle e exige equipe.
- LPs fornecem capital com responsabilidade limitada; o GP decide e responde ilimitadamente. O LPA vale para todos e a #emph[side letter] para um.
- A taxa de administração incide sobre capital comprometido, investido ou patrimônio: identifique a base.
- Hurdle rígido: performance só sobre o excedente. Flexível: sobre tudo, via catch-up de $p times r_h \/ (1 - p)$.
- Marca d'água impede cobrar duas vezes o mesmo ganho; clawback devolve performance excessiva.
- Cascata americana paga por negócio e favorece o GP; a europeia paga pelo fundo inteiro e favorece os LPs.
]

#questoes((
  (q: [Uma pequena fundação, sem equipe própria de investimentos, quer sua primeira exposição a empresas fechadas. O método mais adequado é:],
   a: [investimento direto.], b: [coinvestimento.], c: [investimento por fundo.], r: "C",
   e: [O fundo entrega originação, gestão e diversificação a um especialista. O investimento direto exige competência que a fundação não tem. O coinvestimento pressupõe, em regra, já ser cotista do fundo e capacidade de avaliar um negócio em prazo curto.]),
  (q: [Em comparação com o investimento somente por fundo, incluir coinvestimentos na carteira tende a:],
   a: [reduzir a taxa média e aumentar a concentração.], b: [reduzir a taxa média e aumentar a diversificação.], c: [aumentar a taxa média e dar ao investidor o controle da empresa.], r: "A",
   e: [A parcela coinvestida paga pouca ou nenhuma taxa, mas coloca mais dinheiro em um único negócio. B erra porque a diversificação cai. C inverte o efeito sobre as taxas, e o controle da operação segue com o gestor.]),
  (q: [Em uma #emph[limited partnership], a afirmação mais correta é que o sócio limitado:],
   a: [responde pelas dívidas do fundo com o patrimônio pessoal.], b: [arrisca no máximo o capital que se comprometeu a investir e não gere o fundo.], c: [define os investimentos e contrata o gestor para executá-los.], r: "B",
   e: [A responsabilidade do LP se limita ao valor comprometido, e a gestão cabe ao GP. A descreve o GP. C descreve algo próximo do investimento direto; o LP que passa a gerir pode perder a proteção da responsabilidade limitada.]),
  (q: [Um fundo de #emph[private equity] tem \$300 milhões comprometidos, dos quais \$180 milhões investidos. A taxa de administração é de 1,5% sobre o capital comprometido. A taxa do ano é:],
   a: [\$1,8 milhão.], b: [\$2,7 milhões.], c: [\$4,5 milhões.], r: "C",
   e: [1,5% × 300 = \$4,5 milhões. B usa a base investida (1,5% × 180). A aplica a taxa ao capital ainda não chamado (1,5% × 120).]),
  (q: [Um fundo de \$80 milhões rendeu 12%. A performance é de 20% com hurdle rígido de 7%. Ignorando a taxa de administração, a performance é:],
   a: [\$0,80 milhão.], b: [\$1,12 milhão.], c: [\$1,92 milhão.], r: "A",
   e: [20% × (12% − 7%) × 80 = \$0,80 milhão. C ignora o hurdle ou o trata como flexível (20% × 12% × 80). B aplica 20% ao próprio hurdle (20% × 7% × 80), parcela que pertence aos LPs.]),
  (q: [Um fundo tem hurdle flexível de 8%, catch-up integral e performance de 20%. No ano, o retorno antes da performance foi de 9%. A parcela do gestor, em porcentagem do capital, é mais próxima de:],
   a: [0,2%.], b: [1,0%.], c: [1,8%.], r: "B",
   e: [O catch-up completo iria de 8% a 10% (0,20 × 8% / 0,80 = 2%). Com 9%, o fundo está no meio da faixa e o gestor recebe tudo acima de 8%, ou seja, 1,0%. A usa hurdle rígido (20% × 1%). C aplica 20% × 9%, o que só vale depois de completado o catch-up.]),
  (q: [Um fundo #emph[hedge] começou com cota de \$100, subiu para \$130 (líquido) no fim do ano 1, caiu para \$115 no ano 2 e chegou a \$140 antes da performance no ano 3. A performance é de 20% com marca d'água e sem administração. A performance por cota no ano 3 é:],
   a: [\$2,00.], b: [\$5,00.], c: [\$8,00.], r: "A",
   e: [A marca é \$130, o maior valor líquido anterior: 20% × (140 − 130) = \$2,00. B usa o valor inicial do ano como base (140 − 115), o que cobraria a recuperação. C usa a cota inicial de \$100.]),
  (q: [Um investidor quer adiar ao máximo a remuneração variável do gestor e evitar que ele receba por negócios bons antes de os ruins aparecerem. O contrato mais adequado prevê:],
   a: [cascata americana sem clawback.], b: [cascata americana com hurdle flexível.], c: [cascata europeia.], r: "C",
   e: [No modelo europeu, o GP só participa depois que os LPs recuperam todo o capital do fundo e o retorno preferencial. A é o arranjo mais favorável ao GP. B ainda paga por negócio, e o hurdle flexível aumenta a parcela do gestor.]),
  (q: [Sob cascata por negócio, um GP recebeu \$14 milhões de performance nas primeiras vendas. Encerrado o fundo, o lucro total foi de \$45 milhões e a performance contratual é de 20%, sem hurdle. Com cláusula de clawback, o GP deve devolver:],
   a: [\$0.], b: [\$5 milhões.], c: [\$9 milhões.], r: "B",
   e: [O GP tem direito a 20% × 45 = \$9 milhões e recebeu 14, logo devolve \$5 milhões. C é o valor a que ele tem direito, não o que devolve. A valeria sem a cláusula.]),
))
