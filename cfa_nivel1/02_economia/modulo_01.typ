#import "../estilo.typ": *
#show math.equation.where(block: false): set math.frac(style: "horizontal")
== Módulo 1 --- A firma e as estruturas de mercado
#objetivos[
- Localizar os pontos de equilíbrio e de paralisação da produção e decidir entre operar, parar e sair do setor.
- Relacionar escala de produção e custo médio de longo prazo.
- Distinguir concorrência perfeita, concorrência monopolística, oligopólio e monopólio pelos traços observáveis de cada um.
- Encontrar preço e quantidade ótimos de uma empresa com poder de mercado, inclusive com discriminação de preços.
- Comparar os modelos de oligopólio: demanda quebrada, Cournot, Nash, Stackelberg e conluio.
- Calcular e criticar a razão de concentração e o índice de Herfindahl-Hirschman.
]

=== 1.1 Lucro, receita e custo

A teoria da firma parte de uma hipótese simples: a empresa escolhe a quantidade que torna máximo o seu lucro. O cuidado está na palavra lucro. O *lucro contábil* (#emph[accounting profit]) desconta da receita apenas os custos explícitos, os que passam pela contabilidade. O *lucro econômico* (#emph[economic profit]) desconta também os custos implícitos, isto é, o custo de oportunidade (#emph[opportunity cost]) do capital e do tempo do proprietário.

#definicao("lucro normal")[
Lucro normal (#emph[normal profit]) é o lucro contábil que apenas remunera os custos implícitos. Quando a empresa obtém lucro normal, seu lucro econômico é zero: os donos ganham exatamente o que ganhariam na melhor alternativa de risco semelhante.
]

Suponha uma empresa com lucro contábil de \$ 900 mil e custo de oportunidade do capital próprio de \$ 1.000 mil. A contabilidade mostra ganho, mas o lucro econômico é de $-$\$ 100 mil. Se essa situação persistir, o capital tende a migrar para outro uso. É por isso que "lucro econômico zero" descreve um equilíbrio estável, e não uma empresa em crise.

A receita total (#emph[total revenue], TR) é preço vezes quantidade. A receita média (#emph[average revenue], AR) é a receita total dividida pela quantidade, ou seja, o próprio preço. A *receita marginal* (#emph[marginal revenue], MR) é a variação da receita total quando se vende uma unidade a mais. Do lado dos custos:

#table(columns: (1.25fr, 0.9fr, 1.9fr), table.header([Medida], [Sigla], [O que mede]),
[Custo fixo total], [TFC], [Gasto que não varia com a produção no curto prazo (aluguel, seguro)],
[Custo variável total], [TVC], [Gasto que cresce com a produção (matéria-prima, energia)],
[Custo total], [TC], [TFC mais TVC],
[Custo variável médio], [AVC], [TVC dividido pela quantidade],
[Custo total médio], [ATC], [TC dividido pela quantidade],
[Custo marginal], [MC], [Acréscimo de TC ao produzir uma unidade a mais])

No *curto prazo* (#emph[short run]) ao menos um fator de produção é fixo, em geral a planta. No *longo prazo* (#emph[long run]) todos os fatores variam, de modo que não há custo fixo e as empresas podem entrar no setor ou sair dele.

#proposicao("regra da maximização do lucro")[
A empresa maximiza o lucro na quantidade em que
$ "MR" = "MC", quad "com" "MC" "em alta." $
Se a receita marginal supera o custo marginal, a próxima unidade acrescenta lucro e convém produzi-la. Se é menor, a última unidade reduziu o lucro. A regra vale em qualquer estrutura de mercado; o que muda entre elas é a forma da receita marginal.
]

=== 1.2 Equilíbrio e paralisação

A regra $"MR" = "MC"$ indica a melhor quantidade, mas não garante que valha a pena produzir. Para isso comparam-se a receita com o custo total e com o custo variável.

- *Ponto de equilíbrio* (#emph[breakeven point]): a receita total iguala o custo total, ou $"AR" = "ATC"$. O lucro econômico é zero. Em concorrência perfeita, o preço que apenas empata corresponde ao mínimo do ATC.
- *Ponto de paralisação* (#emph[shutdown point]): a receita total iguala o custo variável total, ou $"AR" = "AVC"$. Em concorrência perfeita, corresponde ao mínimo do AVC.

A diferença entre as duas decisões vem do custo fixo. No curto prazo ele será pago com a fábrica aberta ou fechada, portanto não pode influenciar a decisão de operar. Se a receita cobre o custo variável e ainda sobra algo, essa sobra paga parte do custo fixo e o prejuízo fica menor do que com a fábrica parada. No longo prazo o custo fixo deixa de ser inevitável (o contrato de aluguel vence, a máquina não é reposta), e a empresa que não cobre o custo total sai do setor.

#table(columns: (1.35fr, 1.35fr, 1.35fr), table.header([Situação], [Curto prazo], [Longo prazo]),
[$"TR" >= "TC"$], [Opera], [Permanece no setor],
[$"TVC" <= "TR" < "TC"$], [Opera com prejuízo menor que o custo fixo], [Sai do setor],
[$"TR" < "TVC"$], [Paralisa a produção; perde o custo fixo], [Sai do setor])

#exemplo("a fábrica de vasos Aroeira")[
A Cerâmica Aroeira vende em mercado competitivo e tem custo fixo diário de \$ 120. A tabela resume seus custos por lote.

#table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr), table.header([Lotes], [TVC], [TC], [MC], [AVC], [ATC]),
[1], [50], [170], [50], [50,0], [170,0],
[2], [90], [210], [40], [45,0], [105,0],
[3], [120], [240], [30], [40,0], [80,0],
[4], [160], [280], [40], [40,0], [70,0],
[5], [215], [335], [55], [43,0], [67,0],
[6], [288], [408], [73], [48,0], [68,0],
[7], [385], [505], [97], [55,0], [72,1])

O menor ATC é \$ 67 (cinco lotes) e o menor AVC é \$ 40. Logo, \$ 67 é o preço de equilíbrio e \$ 40, o de paralisação.

*Preço de \$ 75.* O sexto lote custa \$ 73 e rende \$ 75; o sétimo custaria \$ 97. Produzem-se seis lotes: receita de $6 times 75 = 450$, custo de 408 e lucro econômico de \$ 42.

*Preço de \$ 55.* Produzem-se cinco lotes: receita de 275, custo de 335 e prejuízo de \$ 60. Fechada, a fábrica perderia os \$ 120 fixos. Ela opera no curto prazo e, se o preço não reagir, sai do setor no longo prazo.

*Preço de \$ 38.* A melhor produção seria de três lotes, com receita de 114 e custo de 240, isto é, prejuízo de \$ 126. Parar custa \$ 120. A empresa paralisa.
]

#fig("02_economia/figuras/custos", [Custos da Cerâmica Aroeira. Acima do mínimo do ATC há lucro econômico; entre os dois mínimos a empresa opera com prejuízo no curto prazo; abaixo do mínimo do AVC ela paralisa.])

#atencao[
"Prejuízo" e "paralisar" não são sinônimos. No curto prazo a comparação relevante é entre preço e custo *variável* médio, e não entre preço e custo total médio. Quem paralisa também não zera as perdas: continua arcando com o custo fixo.
]

Para uma empresa com poder de mercado, a comparação pelo mínimo das curvas não serve, porque o preço depende da quantidade. Usa-se a comparação direta entre TR, TC e TVC na quantidade em que $"MR" = "MC"$.

#exemplo("operar ou parar com poder de mercado")[
Uma editora enfrenta a demanda $P = 50 - Q$, tem custo marginal constante de 10 e custo fixo de 500. De $50 - 2 Q = 10$ vem $Q = 20$ e $P = 30$. Então $"TR" = 600$, $"TVC" = 200$ e $"TC" = 700$.

Como $"TR" > "TVC"$, ela opera no curto prazo e perde 100, em vez dos 500 da paralisação. Como $"TR" < "TC"$, sai no longo prazo se nada mudar. Só empataria com custo fixo de 400, quando $"TR" = "TC"$.
]

=== 1.3 Escala e custo no longo prazo

A curva de custo médio de longo prazo (#emph[long-run average total cost], LRATC) mostra o menor custo unitário possível em cada escala, quando a empresa pode escolher o tamanho da planta. Ela é a envoltória das curvas de curto prazo.

#definicao("economias e deseconomias de escala")[
Há *economias de escala* (#emph[economies of scale]) no trecho em que o custo médio de longo prazo cai à medida que a produção cresce, e *deseconomias de escala* (#emph[diseconomies of scale]) no trecho em que ele sobe. O nível de produção em que o custo médio atinge o mínimo pela primeira vez é a *escala mínima eficiente* (#emph[minimum efficient scale]).
]

As economias vêm da divisão e da especialização do trabalho, do uso de equipamentos maiores e mais eficientes, da redução de desperdícios, do melhor aproveitamento de informação e de descontos na compra de insumos. As deseconomias aparecem quando a organização fica grande demais para ser bem coordenada: níveis hierárquicos em excesso, duplicação de funções, decisões lentas, insumos encarecidos pela própria demanda da empresa. Quando insumos e produção crescem na mesma proporção, o custo médio fica constante e há retornos constantes de escala.

Em concorrência perfeita, o longo prazo obriga cada empresa a operar no mínimo da LRATC, porque a entrada de rivais leva o preço até esse ponto. Uma empresa menor que a escala mínima eficiente ganha competitividade ao crescer ou ao se fundir; uma empresa acima dela pode reduzir custos com cisão ou venda de unidades. Em concorrência imperfeita, a pressão é menor, e a empresa pode permanecer fora do mínimo por muito tempo. Se a LRATC cai até um volume próximo da demanda total do mercado, uma só empresa produz mais barato do que duas, situação de *monopólio natural* (#emph[natural monopoly]).

#prova[
Duas trocas são frequentes. A primeira é confundir economias de escala (longo prazo, todos os fatores variam) com rendimentos marginais decrescentes (#emph[diminishing marginal returns]), fenômeno de curto prazo causado por um fator fixo. A segunda é achar que fusão sempre gera economia de escala: se as empresas já estão no trecho ascendente da LRATC, a fusão aumenta o custo unitário.
]

=== 1.4 As quatro estruturas de mercado

Cinco perguntas identificam a estrutura: quantas empresas há e qual o seu tamanho relativo; o produto é homogêneo ou diferenciado; quanto poder cada vendedor tem sobre o preço; quão difíceis são a entrada e a saída; como se compete além do preço.

#table(columns: (1.05fr, 1fr, 1.15fr, 1.15fr, 1.1fr), table.header([Traço], [Concorrência perfeita], [Concorrência monopolística], [Oligopólio], [Monopólio]),
[Nome em inglês], [#emph[perfect competition]], [#emph[monopolistic competition]], [#emph[oligopoly]], [#emph[pure monopoly]],
[Vendedores], [Muitos], [Muitos], [Poucos], [Um],
[Produto], [Homogêneo], [Diferenciado], [Homogêneo ou diferenciado], [Sem substituto próximo],
[Barreiras à entrada], [Muito baixas], [Baixas], [Altas], [Muito altas],
[Poder de preço], [Nenhum], [Algum], [Algum a considerável], [Considerável],
[Competição fora do preço], [Nenhuma], [Propaganda, marca, qualidade], [Propaganda, marca, qualidade], [Propaganda],
[Demanda da firma], [Horizontal], [Inclinada, bastante elástica], [Inclinada; depende dos rivais], [É a demanda do mercado],
[Lucro econômico no longo prazo], [Zero], [Zero], [Pode ser positivo], [Pode ser positivo])

==== Concorrência perfeita

A empresa é tomadora de preço (#emph[price taker]). Como pode vender qualquer quantidade ao preço de mercado, sua demanda é horizontal e $P = "MR" = "AR"$. A curva de oferta de curto prazo da firma é o trecho da curva de MC acima do mínimo do AVC. Lucro econômico positivo atrai entrantes, a oferta do setor aumenta e o preço cai; prejuízo faz o movimento oposto. O equilíbrio de longo prazo tem
$ P = "MR" = "MC" = min "ATC". $

==== Monopólio

O monopolista é formador de preço (#emph[price maker]) e enfrenta toda a demanda. As barreiras podem vir de patentes, licenças, controle de um insumo, custos de escala ou efeitos de rede. Com demanda linear $P = a - b Q$, a receita marginal tem o mesmo intercepto e o dobro da inclinação:
$ "MR" = a - 2 b Q. $

A razão é que, para vender uma unidade a mais, é preciso reduzir o preço de todas as unidades. A relação entre receita marginal e elasticidade-preço da demanda, $E$, resume o ponto:
$ "MR" = P (1 - 1 / (|E|)). $

Dela decorre que o monopolista nunca opera no trecho inelástico: ali $|E| < 1$, a receita marginal é negativa e produzir menos aumentaria a receita e reduziria o custo.

#exemplo("preço e quantidade de um monopolista")[
A Cabreúva Trilhos tem demanda $P = 200 - 2 Q$ e custo total $"TC" = 400 + 20 Q + Q^2$.

+ Receita marginal: $"MR" = 200 - 4 Q$. Custo marginal: $"MC" = 20 + 2 Q$.
+ Igualando, $200 - 4 Q = 20 + 2 Q$, logo $Q = 30$.
+ O preço sai da *demanda*: $P = 200 - 2 times 30 = 140$.
+ Receita: $30 times 140 = "4.200"$. Custo: $400 + 600 + 900 = "1.900"$. Lucro: 2.300.

Conferência pela elasticidade: $|E| = 1/2 times 140/30 = "2,33"$ e $"MR" = 140 times (1 - 1/"2,33") = 80$, igual ao custo marginal em $Q = 30$.

Se o setor igualasse preço e custo marginal, teríamos $200 - 2 Q = 20 + 2 Q$, com $Q = 45$ e $P = 110$. A diferença gera perda de peso morto (#emph[deadweight loss]) de $1/2 times (45 - 30) times (140 - 80) = 450$: trocas que valeriam mais do que custam e deixam de ocorrer.
]

#atencao[
Depois de resolver $"MR" = "MC"$, o erro mais comum é ler o preço na curva de receita marginal (80, no exemplo). O preço está sempre na curva de demanda (140).
]

=== 1.5 Concorrência monopolística

Restaurantes, roupas e cosméticos têm muitos vendedores, entrada fácil e produtos parecidos, mas não iguais. A diferenciação dá a cada marca uma pequena clientela fiel e, com ela, uma demanda negativamente inclinada. No *curto prazo*, a empresa age como um pequeno monopolista: escolhe Q em $"MR" = "MC"$, cobra o preço da curva de demanda e pode ter lucro econômico.

No *longo prazo*, esse lucro atrai imitadores. A demanda de cada empresa se desloca para a esquerda e fica mais elástica, até tangenciar a curva de custo total médio. Nesse ponto $P = "ATC"$ e o lucro econômico é zero, como na concorrência perfeita, com duas diferenças importantes:

- a tangência ocorre à esquerda do mínimo do ATC, de modo que há capacidade ociosa (#emph[excess capacity]);
- o preço continua acima do custo marginal, isto é, há uma margem (#emph[markup]) que paga a variedade, a marca e a propaganda.

Se isso é desperdício ou o preço da variedade é questão em aberto: o consumidor paga mais, mas pode escolher entre produtos que não existiriam em um mercado homogêneo. A estratégia da empresa consiste em renovar a diferenciação (inovação, serviço, comunicação), porque a vantagem se desfaz com a entrada.

Não existe curva de oferta bem definida para empresas com poder de mercado. A quantidade depende da demanda e do custo marginal em conjunto, e o mesmo Q pode estar associado a preços diferentes. O mesmo vale para o oligopólio e o monopólio.

=== 1.6 Oligopólio: preços que dependem do rival

Com poucos vendedores, a melhor decisão de cada um depende da reação esperada dos outros. Essa interdependência explica por que não há um modelo único.

==== Demanda quebrada

Na hipótese da *demanda quebrada* (#emph[kinked demand curve]), os rivais acompanham cortes de preço, para não perder clientes, mas ignoram aumentos, para ganhá-los. Acima do preço vigente a demanda é elástica; abaixo, menos elástica. A quebra abre uma lacuna vertical na receita marginal. Se o custo marginal oscilar dentro da lacuna, a quantidade e o preço ótimos não mudam, o que ajuda a explicar preços rígidos. A limitação é conhecida: o modelo não diz como o preço vigente se formou.

#fig("02_economia/figuras/demanda_quebrada", [Demanda quebrada: qualquer custo marginal entre 20 e 50 leva à mesma quantidade (30) e ao mesmo preço (80).], largura: 70%)

==== Cournot, Stackelberg e conluio

No modelo de *Cournot*, as empresas escolhem quantidades ao mesmo tempo, cada uma tomando a quantidade da outra como dada. No de *Stackelberg*, uma líder decide primeiro e a seguidora reage; a líder antecipa a reação e obtém uma vantagem de quem se move antes (#emph[first-mover advantage]). No *conluio* (#emph[collusion]), as empresas agem como um monopolista e dividem o resultado; quando o acordo é explícito, forma-se um cartel.

#exemplo("um duopólio, quatro resultados")[
Duas empresas produzem cimento idêntico. A demanda é $P = 120 - Q$ e o custo marginal é constante, 30, sem custo fixo.

*Cournot.* A empresa 1 maximiza $(120 - q_1 - q_2 - 30) q_1$, o que leva à função de reação $q_1 = (90 - q_2)/2$. Por simetria, $q_1 = q_2 = 30$. Então $Q = 60$, $P = 60$ e cada uma lucra $30 times 30 = 900$.

*Stackelberg.* A líder substitui a reação da seguidora em seu lucro: $(90 - q_1 - (90 - q_1)/2) q_1 = (45 - q_1/2) q_1$. O máximo está em $q_1 = 45$, e a seguidora escolhe $q_2 = "22,5"$. Assim, $Q = "67,5"$ e $P = "52,5"$, com lucros de 1.012,5 e 506,25.

*Conluio.* Como em um monopólio, $120 - 2 Q = 30$, $Q = 45$, $P = 75$ e lucro conjunto de 2.025.

*Concorrência perfeita.* $P = 30$, $Q = 90$ e lucro zero.
]

#table(columns: (1.4fr, 1fr, 1fr, 1.2fr), table.header([Resultado], [Preço], [Quantidade], [Lucro conjunto]),
[Conluio (monopólio)], [75,0], [45,0], [2.025,00],
[Cournot], [60,0], [60,0], [1.800,00],
[Stackelberg], [52,5], [67,5], [1.518,75],
[Concorrência perfeita], [30,0], [90,0], [0,00])

A ordem dos preços é o que a prova costuma explorar: conluio, Cournot, Stackelberg e concorrência perfeita, do maior para o menor.

==== Equilíbrio de Nash

#definicao("equilíbrio de Nash")[
Conjunto de estratégias em que nenhum participante melhora seu resultado mudando de decisão sozinho, dadas as decisões dos demais (#emph[Nash equilibrium]).
]

Considere os lucros de duas companhias aéreas, Norte e Sul, conforme a tarifa que escolhem. O primeiro número de cada par é o lucro da Norte.

#table(columns: (1.2fr, 1fr, 1fr), table.header([], [Sul: tarifa alta], [Sul: tarifa baixa]),
[Norte: tarifa alta], [60; 60], [20; 85],
[Norte: tarifa baixa], [85; 20], [35; 35])

Se a Sul cobra caro, a Norte prefere a tarifa baixa (85 contra 60). Se a Sul cobra barato, a Norte também prefere a baixa (35 contra 20). O raciocínio da Sul é igual. O equilíbrio de Nash é (baixa, baixa), com 35 para cada, embora ambas ganhassem 60 se cooperassem. A tentação de trair explica a fragilidade dos cartéis.

O conluio tende a durar mais quando há poucas empresas ou uma dominante, os produtos são homogêneos, as estruturas de custo são parecidas, os pedidos são pequenos e frequentes, a retaliação é rápida e severa e há pouca concorrência de fora do grupo.

==== Empresa dominante

Quando uma empresa tem fatia grande e custos menores, ela pode agir como líder de preço (#emph[price leader]): fixa o preço que maximiza seu lucro sobre a demanda residual, e as pequenas o tomam como dado. Não há resultado único para o lucro de longo prazo do oligopólio. Ele pode persistir, mas tende a se reduzir quando as barreiras cedem e os rivais imitam a tecnologia.

=== 1.7 Discriminação de preços

Uma empresa com poder de mercado ganha mais se cobrar preços diferentes pelo mesmo bem. É preciso que os clientes tenham elasticidades distintas, que seja possível separá-los e que a revenda entre eles seja difícil.

- *Primeiro grau* (#emph[first-degree price discrimination]): cada unidade é vendida pelo máximo que o comprador pagaria. Todo o excedente do consumidor vira receita, e a quantidade vendida é a mesma da concorrência perfeita.
- *Segundo grau* (#emph[second-degree]): o preço varia com a quantidade ou a versão escolhida, e o próprio cliente se classifica (desconto por volume, plano básico e plano completo).
- *Terceiro grau* (#emph[third-degree]): grupos identificáveis pagam preços distintos (estudantes, empresas, regiões). Cobra-se mais do grupo de demanda menos elástica.

#exemplo("terceiro grau com dois grupos")[
Um software tem custo marginal de 20. A demanda das empresas é $P = 100 - Q$; a dos estudantes, $P = 60 - Q$.

Separando os grupos: para empresas, $100 - 2 Q = 20$, $Q = 40$ e $P = 60$, com lucro de $40 times 40 = "1.600"$. Para estudantes, $60 - 2 Q = 20$, $Q = 20$ e $P = 40$, com lucro de $20 times 20 = 400$. Total: 2.000.

Com preço único, a demanda somada é $Q = 160 - 2 P$, ou $P = 80 - Q / 2$. De $80 - Q = 20$ vem $Q = 60$, $P = 50$ e lucro de $60 times 30 = "1.800"$. Separar os clientes rende 200 a mais.
]

=== 1.8 Identificação da estrutura e medidas de concentração

Estimar econometricamente a elasticidade da demanda seria a forma direta de medir poder de mercado, mas exige dados longos e sofre com a determinação simultânea de preço e quantidade. Por isso são comuns duas medidas mais simples.

#definicao("medidas de concentração")[
*Razão de concentração* (#emph[concentration ratio], $"CR"_N$): soma das participações das $N$ maiores empresas. *Índice de Herfindahl-Hirschman* (#emph[Herfindahl–Hirschman index], HHI): soma dos quadrados das participações,
$ "HHI" = sum_(i=1)^N s_i^2. $
Com participações em pontos percentuais, o índice vai de perto de zero a 10.000; em frações, até 1.
]

#exemplo("concentração antes e depois de uma fusão")[
Seis empresas têm 30%, 25%, 20%, 10%, 10% e 5% do mercado.

$"CR"_4 = 30 + 25 + 20 + 10 = 85%$.

$"HHI" = 900 + 625 + 400 + 100 + 100 + 25 = "2.150"$. O inverso do índice em fração, $1 / "0,215" = "4,65"$, diz que a concentração equivale à de um setor com cerca de 4,7 empresas de mesmo tamanho.

Se a terceira (20%) comprar uma de 10%, o índice sobe $2 times 20 times 10 = 400$ pontos, para 2.550, e $"CR"_4$ passa a $30 + 30 + 25 + 10 = 95%$.
]

A razão de concentração é fácil de calcular, porém quase não reage a fusões entre as líderes: se duas das quatro maiores se unem, o índice só ganha a participação da antiga quinta colocada. O HHI, por elevar ao quadrado, dá mais peso às grandes e capta melhor essas fusões. As autoridades antitruste dos Estados Unidos, em suas diretrizes de 2023, tratam mercados com HHI acima de 1.800 como altamente concentrados e presumem prejudicial à concorrência, salvo prova em contrário, a fusão que leve o índice a esse nível com aumento superior a 100 pontos.

As duas medidas têm limitações em comum. Nenhuma considera a *elasticidade da demanda* nem a *possibilidade de entrada*: um setor com uma única empresa e entrada fácil pode ter preço próximo do competitivo. Ambas dependem da definição do mercado relevante, que pode excluir importados e substitutos.

#prova[
Se a questão perguntar pela desvantagem *específica* da razão de concentração, a resposta é a insensibilidade a fusões entre as maiores. Se perguntar pela limitação comum às duas, é ignorar barreiras à entrada e elasticidade. Para classificar o setor, dê mais peso a "número de vendedores", "diferenciação" e "facilidade de entrada" do que ao lucro do período, que pode ser transitório.
]

#mercado[
O controle de fusões no Brasil é do CADE, que também usa o HHI em sua análise. Combustíveis no varejo mostram a dificuldade de definir mercado: há muitos postos no país, mas o consumidor escolhe entre os poucos do bairro. A legislação brasileira não é cobrada na prova.
]

#resumo[
- Lucro econômico desconta o custo de oportunidade; lucro normal equivale a lucro econômico zero.
- Produz-se onde $"MR" = "MC"$, com MC em alta, em qualquer estrutura.
- No curto prazo opera-se se $"TR" >= "TVC"$; no longo prazo, só se $"TR" >= "TC"$.
- Economias de escala são a queda do custo médio de longo prazo com o tamanho; o mínimo define a escala mínima eficiente.
- Em concorrência perfeita e monopolística, a entrada zera o lucro econômico; na segunda sobra capacidade ociosa e $P > "MC"$.
- O preço do monopolista é lido na demanda, e ele opera no trecho elástico.
- Do maior para o menor preço: conluio, Cournot, Stackelberg, concorrência perfeita.
- A demanda quebrada explica preços estáveis, mas não a origem do preço.
- $"CR"_N$ é insensível a fusões entre as líderes; HHI é mais sensível; ambos ignoram entrada e elasticidade.
]

#questoes((
(q: [Uma empresa em concorrência perfeita vende a \$ 30 a quantidade em que $"MR" = "MC"$. Nessa quantidade, o custo variável médio é \$ 26 e o custo total médio é \$ 34. A decisão mais adequada é:],
 a: [paralisar a produção já no curto prazo.],
 b: [operar no curto prazo e sair do setor no longo prazo se nada mudar.],
 c: [operar no curto e no longo prazo, pois a receita cobre o custo variável.],
 r: "B", e: [O preço (30) cobre o AVC (26) e ainda deixa \$ 4 por unidade para o custo fixo, então operar perde menos do que parar. No longo prazo todo custo é evitável e o preço fica abaixo do ATC (34), logo a empresa sai. A alternativa A usa o critério de longo prazo no curto; a C faz o inverso.]),
(q: [Uma empresa tem demanda $P = 90 - 3 Q$, custo marginal constante de 30 e custo fixo de 200. O preço que maximiza o lucro é:],
 a: [30.], b: [45.], c: [60.],
 r: "C", e: [$"MR" = 90 - 6 Q = 30$ dá $Q = 10$, e a demanda dá $P = 90 - 30 = 60$. O valor 30 é a receita marginal em $Q = 10$, lida no lugar do preço (ou o preço competitivo). O valor 45 é metade do intercepto, que maximizaria a receita, e não o lucro.]),
(q: [Em relação ao mínimo do custo total médio, uma empresa em concorrência monopolística no equilíbrio de longo prazo mais provavelmente produz:],
 a: [menos, com lucro econômico zero.],
 b: [exatamente nesse mínimo, com lucro econômico zero.],
 c: [menos, com lucro econômico positivo garantido pela marca.],
 r: "A", e: [A entrada desloca a demanda até tangenciar o ATC em sua parte descendente: lucro econômico zero e capacidade ociosa. A alternativa B descreve a concorrência perfeita. A C descreve o curto prazo; a marca não impede a entrada de rivais.]),
(q: [Duas empresas iguais enfrentam $P = 100 - Q$ com custo marginal de 10. No equilíbrio de Cournot, o preço é mais próximo de:],
 a: [32,5.], b: [40,0.], c: [55,0.],
 r: "B", e: [Cada empresa produz $(100 - 10)/3 = 30$, com $Q = 60$ e $P = 40$. O preço 32,5 é o de Stackelberg (45 mais 22,5 unidades). O preço 55 é o do conluio ($Q = 45$).]),
(q: [Na hipótese da demanda quebrada, um pequeno aumento do custo marginal mais provavelmente:],
 a: [mantém o preço e a quantidade.],
 b: [aumenta o preço e reduz a quantidade.],
 c: [mantém o preço e reduz a quantidade.],
 r: "A", e: [Enquanto o custo marginal ficar dentro da lacuna da receita marginal, o ótimo permanece na quebra. A alternativa B vale para uma demanda sem quebra. A C é incoerente: na mesma curva de demanda, preço igual implica quantidade igual.]),
(q: [As participações de mercado são 40%, 20%, 15%, 15% e 10%. O índice de Herfindahl-Hirschman, com participações em pontos percentuais, é:],
 a: [2.450.], b: [2.550.], c: [9.000.],
 r: "B", e: [$"1.600" + 400 + 225 + 225 + 100 = "2.550"$. O valor 2.450 omite a menor empresa. O valor 9.000 é a razão de concentração das quatro maiores (90%) multiplicada por cem.]),
(q: [Uma limitação da razão de concentração das quatro maiores que o HHI atenua é:],
 a: [desconsiderar a elasticidade da demanda.],
 b: [desconsiderar a possibilidade de entrada de novas empresas.],
 c: [reagir pouco a uma fusão entre as maiores empresas.],
 r: "C", e: [Ao elevar as participações ao quadrado, o HHI sobe de forma visível quando grandes empresas se unem, ao passo que a razão pode mal se mexer. As alternativas A e B são limitações das duas medidas, portanto o HHI não as atenua.]),
(q: [Uma empresa em mercado de concorrência imperfeita opera com custo médio de longo prazo crescente. Para reduzir o custo unitário, a medida mais adequada é:],
 a: [diminuir a escala de operação.],
 b: [fundir-se com um concorrente de mesmo porte.],
 c: [ampliar a planta para diluir o custo fixo.],
 r: "A", e: [Custo médio de longo prazo crescente significa deseconomias de escala, corrigidas com escala menor. As alternativas B e C aumentam o tamanho e o custo unitário; além disso, no longo prazo não há custo fixo a diluir.]),
(q: [Em um equilíbrio de Nash, é correto afirmar que:],
 a: [a soma dos lucros das empresas é a maior possível.],
 b: [as empresas necessariamente combinaram preços.],
 c: [nenhuma empresa ganha ao mudar sozinha a sua estratégia.],
 r: "C", e: [Essa é a própria definição. A alternativa A descreve o conluio, que costuma ser instável porque cada parte ganha ao trair. A B também está errada: o equilíbrio de Nash típico é não cooperativo.]),
))
