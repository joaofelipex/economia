#import "../estilo.typ": *

== Módulo 14 --- Risco de crédito

#objetivos[
- Explicar o que é risco de crédito, de onde vem o dinheiro que paga a dívida e por que essas fontes falham.
- Decompor a perda esperada em probabilidade de default, exposição e perda dado o default, e usar a conta para julgar se um spread remunera o risco.
- Ler as escalas das agências de rating, reconhecer a fronteira do grau de investimento e apontar o que os ratings não conseguem fazer.
- Relacionar o nível e a volatilidade dos spreads ao ciclo econômico, às condições de mercado e à situação do emissor.
- Calcular o efeito de uma variação de spread sobre o preço com duração e convexidade.
]

=== 14.1 O que é risco de crédito

Quem compra um título público de curto prazo de um governo sólido, na própria moeda, preocupa-se com juros. Quem compra uma debênture preocupa-se também com outra pergunta: o emissor vai pagar? O *risco de crédito* (#emph[credit risk]) é a possibilidade de perda porque o devedor deixa de pagar juros ou principal no valor e na data combinados.

#definicao("risco de crédito")[
Risco de perda econômica causada pela falha do devedor em honrar integralmente e em dia as obrigações do contrato de dívida. Seus dois componentes são a chance de a falha ocorrer e o tamanho da perda caso ela ocorra.
]

A falha pode vir de duas origens distintas. A primeira é a falta de *capacidade* (#emph[ability to pay]): o devedor quer pagar, mas não tem caixa. A segunda é a falta de *disposição* (#emph[willingness to pay]): há recursos, mas o devedor escolhe não usá-los para esse fim. Em empresas, a capacidade domina a análise, porque a lei permite que os credores executem o devedor. Em governos soberanos a disposição pesa muito mais, como veremos no módulo 15.

==== De onde sai o pagamento

A análise começa pela identificação das fontes de pagamento, em ordem de preferência.

#table(columns: (auto, 1fr, 1fr),
  table.header([Dívida], [Fonte primária], [Fontes secundárias]),
  [Corporativa sem garantia], [Geração de caixa das operações], [Venda de ativos, venda de participações, novas captações],
  [Corporativa com garantia], [Geração de caixa das operações ou do projeto], [Execução e venda do bem dado em garantia],
  [Soberana], [Arrecadação de tributos], [Outras receitas públicas, privatizações, rolagem da dívida, emissão de moeda (com custo inflacionário)],
  [Securitização], [Pagamentos dos devedores do conjunto de créditos], [Reforços de crédito e execução das garantias dos créditos],
)

Um roteiro clássico de análise reúne os fatores em uma lista de palavras iniciadas por C em inglês. A *capacidade* (#emph[capacity]) mede a folga de caixa para pagar. O *capital* (#emph[capital]) mede os recursos próprios que absorvem perdas antes do credor. A *garantia* (#emph[collateral]) mede o valor dos ativos que respaldam a dívida. As *cláusulas contratuais* (#emph[covenants]) limitam o que o devedor pode fazer. O *caráter* (#emph[character]) reúne a reputação e a qualidade da administração. As *condições* (#emph[conditions]) descrevem o ambiente econômico e setorial em que o devedor opera. Em emissores internacionais, acrescentam-se o *país* (#emph[country]), com suas leis e sua situação política, e a *moeda* (#emph[currency]), pelo efeito do câmbio sobre a capacidade de pagar.

==== Eventos de crédito e suas vizinhanças

O *default* (#emph[default]) não se limita ao calote de um cupom. O contrato costuma listar outros eventos: pedido de falência ou de recuperação, descumprimento de cláusulas e reestruturação forçada. A *cláusula de default cruzado* (#emph[cross-default]) determina que o default em uma dívida seja tratado como default nas outras, de modo que os credores entram juntos na negociação.

O investidor pode perder dinheiro sem que haja default algum. O *risco de rebaixamento* (#emph[downgrade risk]) ou de migração de crédito (#emph[credit migration risk]) é o de a qualidade do emissor piorar. O *risco de spread* (#emph[spread risk]) é o de o mercado passar a exigir um prêmio maior. O *risco de liquidez de mercado* (#emph[market liquidity risk]) é o de só conseguir vender com desconto em relação ao preço de tela. Em grau de investimento, esses três riscos respondem pela maior parte da oscilação de preço ligada ao crédito, porque o default direto é raro.

#atencao[
Insolvência e iliquidez são problemas diferentes. Uma empresa *insolvente* deve mais do que seus ativos valem. Uma empresa *ilíquida* tem ativos suficientes, mas não consegue transformá-los em caixa a tempo. As duas podem entrar em default. A perda do credor costuma ser menor no segundo caso.
]

=== 14.2 Probabilidade, exposição e perda

A decomposição do risco de crédito em três peças organiza todo o assunto.

#definicao("componentes da perda esperada")[
*Probabilidade de default* (#emph[probability of default], PD): chance de o devedor falhar em certo horizonte, em geral um ano.

*Exposição no default* (#emph[exposure at default], EAD), também chamada de exposição esperada (#emph[expected exposure]): valor em risco no momento da falha, isto é, principal mais juros devidos, já descontado o valor do colateral quando a convenção adotada assim determina.

*Taxa de recuperação* (#emph[recovery rate], RR): fração da exposição que o credor recebe depois do default.

*Perda dado o default* (#emph[loss given default], LGD): parcela perdida. Em percentual, $"LGD" = 1 - "RR"$. Em dinheiro, $"LGD" = "EAD" times (1 - "RR")$.
]

A *perda esperada* (#emph[expected loss], EL) multiplica as peças:

$ "EL" = "PD" times "LGD em dinheiro" = "PD" times "EAD" times (1 - "RR") $

Em proporção da exposição, a conta fica $"EL%" = "PD" times "LGD%"$. O resultado é uma média sobre muitos empréstimos parecidos. Em um título isolado, a perda efetiva será zero ou a LGD inteira, e quase nunca a média.

#exemplo("perda esperada de uma posição")[
Um fundo tem \$~25 milhões em títulos sem garantia da Rio Pardo Logística. O analista estima PD anual de 3% e recuperação de 35%.

+ LGD percentual: $1 - "0,35" = "0,65"$, ou 65%.
+ LGD em dinheiro: $25 times "0,65" = "16,25"$ milhões.
+ Perda esperada: $"0,03" times "16,25" = "0,4875"$ milhão, ou \$~487.500 em um ano.
+ Em proporção da exposição: $"0,03" times "0,65" = "1,95%"$, ou 195 pontos-base.

Se o título paga 240 pontos-base acima do título público de mesmo prazo, sobram 45 pontos-base para remunerar a incerteza em torno da estimativa, a baixa liquidez e eventuais diferenças tributárias.
]

==== Por que o spread se aproxima de PD vezes LGD

A relação entre spread e perda esperada pode ser derivada. Considere um título de um ano que promete a taxa $y$, e um título sem risco que paga $r$. O investidor neutro ao risco (aquele que olha só para a média) aceita os dois quando o retorno esperado é igual. Se a recuperação incide sobre o pagamento prometido:

$ (1 + y)(1 - "PD" times "LGD") = 1 + r $

Reorganizando, $y - r = "PD" times "LGD" times (1 + y)$. Como $1 + y$ é próximo de 1, vale a aproximação de uso corrente.

#proposicao("spread de crédito justo, em aproximação")[
$ "Spread de crédito" approx "PD" times "LGD" $
com PD em base anual e LGD em percentual. Se o spread observado é maior do que o produto, o título paga mais do que a perda esperada estimada. Se é menor, o investidor não está sendo compensado nem pela média das perdas.
]

#exemplo("a qualidade da aproximação")[
Com $r = "4%"$, PD de 2% e LGD de 60%, o produto é $"0,02" times "0,60" = "1,20%"$. A conta completa dá

$ y = "1,04" / (1 - "0,012") - 1 = "5,263%" $

e um spread de 1,263%. O erro da regra simples é de cerca de 6 pontos-base, pequeno diante da incerteza sobre PD e LGD.
]

A mesma perda esperada pode nascer de perfis muito diferentes. O título X tem PD de 0,8% e recuperação de 40%, com perda esperada de $"0,8%" times "0,60" = "0,48%"$. O título Y tem PD de 1,5% e recuperação de 70%, com perda esperada de $"1,5%" times "0,30" = "0,45%"$. O emissor de Y quebra com frequência quase duas vezes maior e, mesmo assim, custa um pouco menos em média, porque a garantia protege o credor. É por isso que o analista estuda o emissor (PD) e também a emissão (LGD).

#table(columns: (auto, 1fr, 1fr),
  table.header([Componente], [O que empurra para cima], [O que empurra para baixo]),
  [PD], [Alavancagem alta, cobertura de juros baixa, receita cíclica, vencimentos concentrados], [Margens estáveis, caixa em excesso, acesso a linhas de crédito],
  [LGD], [Dívida subordinada, ausência de garantia, ativos intangíveis ou muito especializados], [Garantia real de fácil venda, senioridade, setor com ativos tangíveis],
)

#prova[
Leia se o enunciado fornece a taxa de recuperação ou a LGD: usar uma no lugar da outra é o erro mais explorado. Confira também se a PD é anual. Quando a questão dá o spread e a recuperação e pede a PD implícita, inverta a regra: $"PD" approx "spread"\/(1 - "RR")$.
]

=== 14.3 Ratings: usos e limites

As *agências de classificação de risco* (#emph[credit rating agencies]) publicam opiniões sobre a qualidade relativa de crédito de emissores e de emissões. As três maiores são Moody's, S&P Global Ratings e Fitch Ratings.

#table(columns: (1.2fr, 1fr, 1fr, 2fr),
  table.header([Faixa], [Moody's], [S&P e Fitch], [Leitura]),
  [Grau de investimento], [Aaa], [AAA], [Risco mínimo],
  [Grau de investimento], [Aa], [AA], [Risco muito baixo],
  [Grau de investimento], [A], [A], [Risco baixo],
  [Grau de investimento], [Baa1 a Baa3], [BBB+ a BBB−], [Risco moderado; Baa3 e BBB− são o último degrau da faixa],
  [Grau especulativo], [Ba1 a Ba3], [BB+ a BB−], [Risco substancial; Ba1 e BB+ são o primeiro degrau da faixa],
  [Grau especulativo], [B e Caa a C], [B e CCC a C], [Risco alto a extremo],
  [Default], [C], [D (a S&P usa também SD, e a Fitch, RD)], [Falha de pagamento já ocorrida ou praticamente certa],
)

Dentro das categorias, a Moody's usa os algarismos 1, 2 e 3, e as outras duas usam os sinais + e −. A linha que separa o *grau de investimento* (#emph[investment grade], IG) do *grau especulativo* (#emph[high yield], HY, #emph[speculative grade] ou #emph[junk]) passa entre BBB− e BB+. Um emissor que cai para baixo dela é chamado de *anjo caído* (#emph[fallen angel]). Como muitos fundos só podem ter grau de investimento, o cruzamento provoca vendas forçadas e um salto de spread maior do que o de um rebaixamento comum.

==== Para que servem

Os ratings permitem comparar emissores de setores e países diferentes em uma única escala, reduzem o custo de informação de investidores menores, servem de referência em mandatos de fundos e em regras de capital e aparecem em contratos, por exemplo em cupons que sobem quando a nota cai. Para o emissor, a nota amplia a base de compradores e reduz a remuneração exigida. A *perspectiva* (#emph[outlook]) e a colocação em observação (#emph[credit watch]) indicam a direção provável da próxima revisão.

==== O que eles não fazem

+ *Chegam depois do mercado.* A agência busca estabilidade da nota ao longo do ciclo, enquanto preços e spreads mudam a cada negócio. Quando o rebaixamento sai, boa parte da perda já aconteceu.
+ *Não capturam bem riscos difíceis de modelar.* Processos judiciais, acidentes ambientais, desastres naturais, fraudes e aquisições financiadas com dívida podem alterar o risco de um dia para o outro.
+ *Erram.* Notas altas de emissores fraudulentos e de estruturas hipotecárias complexas emitidas antes da crise de 2008 mostram que a opinião depende dos dados e dos modelos usados.
+ *Divergem entre si.* A *nota dividida* (#emph[split rating]) ocorre quando duas agências atribuem níveis diferentes à mesma emissão, por darem pesos distintos aos fatores.
+ *Não dizem se o preço é bom.* A nota ordena o risco e nada informa sobre a remuneração. Dois títulos BBB podem ter spreads bem diferentes.

Há ainda uma questão de incentivos. No modelo predominante, o emissor paga pela nota, o que cria um conflito potencial. A conclusão prática é que o rating serve como ponto de partida, e a análise própria continua necessária.

#atencao[
Os limites acima não tornam o rating inútil. Em amostras longas, as notas ordenam bem as taxas de default: categorias mais baixas quebram com mais frequência. A crítica é ao uso isolado e ao atraso, e não à ordenação.
]

=== 14.4 O que move os spreads

O *spread de rendimento* (#emph[yield spread]) é a diferença entre o rendimento do título e o do benchmark de mesmo prazo. Ele remunera principalmente o risco de crédito e a falta de liquidez, com alguma influência de impostos e de opções embutidas. Os fatores que o fazem variar atuam em três camadas.

==== Fatores macroeconômicos

O *ciclo de crédito* (#emph[credit cycle]) acompanha, com alguma antecipação, o ciclo econômico. Na expansão, lucros e caixa sobem, os defaults diminuem e os spreads se estreitam (#emph[tightening] ou #emph[narrowing]). Nas fases de excesso de confiança, a alavancagem aumenta e as cláusulas ficam mais frouxas. Na contração, lucros caem, defaults sobem e os spreads se alargam (#emph[widening]). Os preços tendem a se mover antes dos dados de default.

#fig("06_renda_fixa/figuras/p3_spreads_ciclo", [Curvas de spread em duas fases do ciclo. Valores ilustrativos, em escalas diferentes nos dois painéis. Na recessão a alta é muito maior no grau especulativo, cuja curva pode se inverter.])

A curva de spreads por prazo (#emph[credit spread curve]) dos emissores de boa qualidade costuma ser ascendente, porque há mais tempo para a situação piorar. Para emissores muito frágeis em uma recessão, a curva pode ficar *invertida*: o perigo está concentrado nos próximos meses, e quem atravessar esse período terá risco menor depois. Os preços desses papéis também convergem para um valor de recuperação parecido em todos os prazos, o que eleva mais o rendimento dos curtos.

A fuga para a qualidade (#emph[flight to quality]) acentua o movimento. Em crises, investidores vendem crédito e compram títulos públicos. O rendimento do benchmark cai enquanto o do título privado sobe, e o spread aumenta pelos dois lados.

==== Fatores de mercado

A oferta e a procura por títulos afetam o spread sem que o risco de default mude. Muitas emissões novas em pouco tempo pressionam os spreads. A entrada de recursos em fundos de crédito faz o contrário. A capacidade dos #emph[dealers] de carregar estoque também importa: quando capital e financiamento ficam escassos para os intermediários, a diferença entre compra e venda aumenta. O *risco de liquidez de mercado* costuma ser maior em emissores pequenos, com emissões de baixo volume, com pouca dívida negociada e com qualidade de crédito inferior.

Uma forma prática de estimar o componente de liquidez usa as duas pontas da cotação. Como quem vende recebe o preço de compra do #emph[dealer] (#emph[bid]), menor do que o preço de venda (#emph[offer] ou #emph[ask]), o rendimento calculado no #emph[bid] é maior. A diferença entre os dois rendimentos mede, de modo aproximado, o custo de liquidez.

#exemplo("separar liquidez e crédito em um spread")[
Um título de cinco anos com cupom anual de 5% tem cotação de 98,00 na ponta de compra e 98,60 na ponta de venda. O título público de mesmo prazo rende 3,60%.

+ Rendimento no #emph[bid] (N = 5, PV = −98,00, PMT = 5, FV = 100): 5,468%.
+ Rendimento no #emph[offer] (PV = −98,60): 5,326%.
+ Spread total de quem vende agora: $"5,468%" - "3,60%" = "1,868%"$, ou cerca de 187 pontos-base.
+ Parcela de liquidez: $"5,468%" - "5,326%" = "0,142%"$, ou cerca de 14 pontos-base.
+ Parcela atribuída ao crédito: $187 - 14 = 173$ pontos-base, aproximadamente.

A separação é uma estimativa. Em mercados tensos, a parte de liquidez cresce mais depressa do que a mudança na chance de default justificaria.
]

==== Fatores do emissor

O desempenho operacional, a alavancagem, a política de dividendos, aquisições e mudanças de controle afetam um nome sem mexer nos demais. Se a cobertura de juros de um emissor está caindo e a de seus pares não está, o spread dele se alarga em relação ao de emissores do mesmo setor e da mesma nota.

A sensibilidade é desigual. Títulos de grau especulativo têm spreads mais altos e *mais voláteis*, e seu comportamento se aproxima do das ações da empresa. Títulos de grau de investimento reagem mais aos juros do que ao crédito.

#mercado[
No Brasil, o spread de debêntures costuma ser cotado sobre a taxa DI ou sobre o título público indexado ao IPCA de duração parecida. As agências publicam também notas em escala nacional, identificadas por “br” ou “bra” junto à nota, que ordenam emissores dentro do país. Uma nota AAA em escala nacional não equivale a AAA em escala global. Esse detalhe local não é cobrado na prova.
]

=== 14.5 Variação de spread e preço

A sensibilidade a spread usa a mesma ferramenta dos módulos anteriores. O preço reage ao rendimento total, e uma mudança de spread com benchmark parado é uma mudança de rendimento:

$ % Delta "PV" approx - "AnnModDur" times Delta "Spread" + 1/2 times "AnnConvexity" times (Delta "Spread")^2 $

Aqui AnnModDur é a duração modificada anualizada, AnnConvexity é a convexidade anualizada e a variação de spread entra em decimal. Para títulos com opções embutidas, usam-se duração e convexidade efetivas.

#exemplo("efeito de um alargamento de spread")[
Um título negociado a 98,50 tem duração modificada de 6,8 e convexidade de 62. O spread aumenta 120 pontos-base, sem mudança nos juros de referência.

+ Efeito da duração: $- "6,8" times "0,0120" = - "8,16%"$.
+ Efeito da convexidade: $1\/2 times 62 times "0,0120"^2 = + "0,4464%"$.
+ Variação estimada: $- "8,16%" + "0,4464%" = - "7,7136%"$.
+ Preço estimado: $"98,50" times (1 - "0,077136") = "90,90"$.

Se o spread caísse 120 pontos-base, a estimativa seria $+ "8,16%" + "0,4464%" = + "8,6064%"$. A convexidade ajuda nos dois sentidos: reduz a perda e aumenta o ganho.
]

A conta mostra por que prazo e qualidade se combinam. Um título de grau de investimento com duração 8 perde cerca de 3,2% se o spread se alarga 40 pontos-base. Um título especulativo com duração 4 perde cerca de 14% se o spread se alarga 350 pontos-base, antes da convexidade. A menor duração não compensa a volatilidade maior do spread.

Um investidor pode ainda comparar o spread recebido com o risco de alargamento. Se o título paga spread de 2% ao ano e a duração esperada ao fim de um ano é 5, um alargamento de 40 pontos-base ($"2%" div 5$) consome todo o spread do ano. Esse ponto de equilíbrio simples ajuda a decidir se a margem de segurança é suficiente.

#prova[
Os sinais e as unidades decidem a questão. Alargamento de spread reduz o preço; estreitamento aumenta. Converta pontos-base em decimal antes de elevar ao quadrado: 120 pontos-base são 0,0120, e o quadrado é 0,000144. O termo de convexidade de um título sem opções é sempre somado, em qualquer direção.
]

#resumo[
- Risco de crédito é a perda por falha de pagamento, causada por falta de capacidade ou de disposição.
- $"EL" = "PD" times "EAD" times (1 - "RR")$; em percentual, $"EL" = "PD" times "LGD"$.
- O spread de crédito justo se aproxima de PD vezes LGD. O excesso remunera incerteza, liquidez e outros fatores.
- O grau de investimento termina em Baa3 ou BBB−. O grau especulativo começa em Ba1 ou BB+.
- Ratings ordenam o risco relativo, mas atrasam em relação ao mercado, erram, divergem e não avaliam o preço.
- Spreads se estreitam na expansão e se alargam na contração. O movimento é mais forte no grau especulativo, cuja curva pode se inverter.
- Oferta de títulos, capital dos intermediários e tamanho da emissão mudam o componente de liquidez.
- O impacto no preço é menos duração vezes variação do spread, mais metade da convexidade vezes o quadrado da variação.
]

#questoes((
  (q: [Um empréstimo tem saldo de \$~40 milhões, PD anual de 2,5% e taxa de recuperação de 45%. A perda esperada em um ano é mais próxima de:],
   a: [\$~450.000.], b: [\$~550.000.], c: [\$~1.000.000.], r: "B",
   e: [LGD de $40 times "0,55" = 22$ milhões, e $"0,025" times 22 = "0,55"$ milhão. A alternativa A usa a recuperação (45%) no lugar da LGD. A alternativa C ignora a recuperação e supõe perda total.]),
  (q: [Um título paga spread de 240 pontos-base e o analista estima recuperação de 40%. Supondo que todo o spread remunere a perda esperada, a PD anual implícita é mais próxima de:],
   a: [1,4%.], b: [2,4%.], c: [4,0%.], r: "C",
   e: [$"PD" approx "2,40%"\/(1 - "0,40") = "4,0%"$. A alternativa A multiplica o spread por 0,60 em vez de dividir. A alternativa B supõe perda total em caso de default.]),
  (q: [O spread de um título com duração modificada de 4,0 e convexidade de 30 aumenta 150 pontos-base. A variação percentual estimada do preço é mais próxima de:],
   a: [−6,34%.], b: [−6,00%.], c: [−5,66%.], r: "C",
   e: [$- "4,0" times "0,015" + "0,5" times 30 times "0,015"^2 = - "6,00%" + "0,34%" = - "5,66%"$. A alternativa A subtrai a convexidade, que deve ser somada. A alternativa B usa apenas a duração.]),
  (q: [Qual limitação dos ratings é mais bem ilustrada por um título cujo preço caiu 15% nas semanas anteriores ao rebaixamento?],
   a: [As mudanças de rating tendem a vir depois dos movimentos de preço.], b: [As notas de agências diferentes não podem ser comparadas entre si.], c: [As agências avaliam o risco de juros e deixam de lado o risco de crédito.], r: "A",
   e: [O mercado incorporou a piora antes da agência. B é falsa: existe correspondência aceita entre as escalas, ainda que as opiniões possam divergir. C é falsa: ratings tratam de risco de crédito, e não de juros.]),
  (q: [Um emissor teve sua nota reduzida de BBB− para BB+. A consequência mais provável é que:],
   a: [o emissor seja declarado em default pelas agências.], b: [alguns investidores sejam obrigados a vender os títulos por restrição de mandato.], c: [o spread permaneça igual, já que a mudança foi de um único degrau.], r: "B",
   e: [O degrau cruza a fronteira do grau de investimento e cria um anjo caído, com vendas forçadas. A confunde grau especulativo com default. C ignora que esse cruzamento costuma ter efeito maior do que outros rebaixamentos de um degrau.]),
  (q: [Em uma recessão severa, o comportamento mais provável dos spreads é:],
   a: [alargamento maior no grau especulativo do que no grau de investimento.], b: [estreitamento no grau especulativo, porque os títulos passam a pagar cupons maiores.], c: [alargamento igual em todas as categorias, porque o benchmark é o mesmo.], r: "A",
   e: [A qualidade inferior sofre mais com a queda de lucros e a alta de defaults. B confunde cupom, que é fixo em contrato, com rendimento exigido. C ignora que o componente de crédito difere entre categorias.]),
  (q: [O título M tem PD de 1,2% e LGD de 65%. O título N tem PD de 2,0% e LGD de 35%. A afirmação mais correta é que:],
   a: [N tem maior perda esperada, porque sua PD é maior.], b: [os dois têm a mesma perda esperada, porque a soma de PD e LGD é parecida.], c: [M tem maior perda esperada, porque sua severidade mais que compensa a PD menor.], r: "C",
   e: [M: $"1,2%" times "0,65" = "0,78%"$. N: $"2,0%" times "0,35" = "0,70%"$. A alternativa A olha só para a PD. A alternativa B soma grandezas que devem ser multiplicadas.]),
  (q: [Mantido o risco de default, o componente de liquidez do spread será mais provavelmente maior para:],
   a: [um emissor frequente, com várias emissões de grande volume.], b: [um emissor pequeno, com uma única emissão de baixo volume.], c: [um título recém-emitido de um governo que serve de referência no mercado.], r: "B",
   e: [Emissões pequenas têm poucos negócios e maior diferença entre compra e venda. A e C descrevem papéis com muitos compradores e vendedores, de liquidez alta.]),
  (q: [Um investidor com um horizonte de um ano recebe spread de 1,8% ao ano em um título cuja duração ao fim do período será 6. O alargamento de spread que anularia o ganho de spread do ano é mais próximo de:],
   a: [30 pontos-base.], b: [108 pontos-base.], c: [180 pontos-base.], r: "A",
   e: [$"1,8%" div 6 = "0,30%"$, pois a perda de preço é aproximadamente duração vezes variação do spread. A alternativa B multiplica 1,8 por 6 e lê o número (10,8) em unidade errada. A alternativa C supõe duração igual a 1.]),
))
