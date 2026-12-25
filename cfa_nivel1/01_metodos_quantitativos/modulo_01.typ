#import "../estilo.typ": *
== Módulo 1 --- Retornos de ativos e instrumentos financeiros

#objetivos[
- Separar o retorno de um investimento em variação de preço e renda, e calcular o retorno total do período de posse.
- Distinguir retorno realizado, esperado e exigido, e usar a comparação entre os dois últimos para decidir.
- Ler uma taxa de juros de três maneiras: remuneração exigida, taxa de desconto e custo de oportunidade.
- Decompor uma taxa nominal em taxa real livre de risco, inflação esperada e prêmios de risco.
- Isolar cada prêmio comparando instrumentos que diferem em um só aspecto.
- Escolher a taxa livre de risco adequada à moeda, ao prazo e à natureza (real ou nominal) dos fluxos.
]

=== 1.1 O que é um retorno

Quem investe entrega dinheiro hoje para receber dinheiro no futuro. O *retorno* (#emph[return]) mede quanto se ganhou ou perdeu em relação ao que foi aplicado. Expressar o resultado como fração do capital inicial, e não em unidades monetárias, permite comparar aplicações de tamanhos diferentes: um ganho de \$500 é excelente sobre \$2.000 e quase nada sobre \$1 milhão.

O ganho de quase todo ativo vem de duas fontes. A primeira é a *variação de preço* (#emph[capital gain or loss]): o ativo vale mais ou menos no fim do que valia no começo. A segunda é a *renda* (#emph[income]) recebida no caminho: dividendos nas ações, cupons nos títulos de dívida, aluguéis nos imóveis. Um título sem cupom só tem a primeira fonte. Um depósito bancário só tem a segunda. Uma ação de empresa madura costuma ter as duas.

#definicao("retorno do período de posse")[
O retorno do período de posse (#emph[holding period return], HPR) é o retorno total obtido entre a compra e a venda, qualquer que seja a duração desse intervalo:
$ R = (P_1 - P_0 + I_1) / P_0 = underbrace((P_1 - P_0) / P_0, "retorno de preço") + underbrace(I_1 / P_0, "retorno de renda") $
em que $P_0$ é o preço inicial, $P_1$ o preço final e $I_1$ a renda recebida, suposta paga no fim do período.
]

A primeira parcela se chama *retorno de preço* (#emph[price return]); a soma das duas é o *retorno total* (#emph[total return]). Ignorar a renda leva a comparações injustas. Uma ação que distribui muito caixa tende a ter alta de preço menor do que outra que retém os lucros, mesmo que o acionista de ambas fique igualmente rico.

#exemplo("retorno total de uma ação")[
Uma investidora compra uma ação da Companhia Jatobá por \$80,00. Ao longo do ano recebe \$2,40 de dividendos, pagos no último dia, e vende a ação por \$86,00.

O retorno de preço é $("86,00" - "80,00")\/"80,00" = "7,5%"$. O retorno de renda é $"2,40"\/"80,00" = "3,0%"$. O retorno total é $"7,5%" + "3,0%" = "10,5%"$.

O mesmo número sai de uma vez só: $("86,00" + "2,40")\/"80,00" - 1 = "10,5%"$. Essa segunda forma, valor final dividido por valor inicial menos um, será a mais útil quando for preciso encadear vários períodos.
]

O denominador é sempre o valor *inicial*. Parece óbvio, mas dividir pelo preço final ou pela média dos preços é um dos erros usados para construir alternativas falsas. Note também que o HPR não diz nada sobre o tempo: 10,5% em três meses e 10,5% em cinco anos são o mesmo HPR e investimentos muito diferentes. O Módulo 2 trata da anualização, que resolve esse problema.

==== A forma do retorno em cada tipo de instrumento

A definição é geral, mas o caminho pelo qual o ganho chega ao investidor muda com o contrato.

#table(columns: (1.1fr, 1.5fr, 1.7fr),
  table.header([Instrumento], [De onde vem o retorno], [O que o torna incerto]),
  [Título de curto prazo sem cupom], [Diferença entre preço pago e valor de face], [Quase nada, se o emissor é solvente e o título é levado ao vencimento],
  [Título com cupom], [Cupons, reinvestimento dos cupons e variação de preço], [Juros de mercado, calote, taxa de reinvestimento],
  [Ação], [Dividendos e variação de preço], [Lucros futuros e taxa exigida pelo mercado],
  [Imóvel], [Aluguel líquido e valorização], [Vacância, custos, baixa liquidez],
  [Mercadoria física], [Só variação de preço, menos o custo de guardar], [Oferta, demanda e estoques],
  [Moeda estrangeira], [Variação cambial e juros do depósito naquela moeda], [Taxa de câmbio futura],
  [Derivativo], [Variação do ativo-objeto sobre um desembolso pequeno ou nulo], [Preço do ativo-objeto; o retorno percentual pode nem fazer sentido],
)

A última linha merece um comentário. Um contrato a termo não exige pagamento no início. Sem valor inicial, a divisão por $P_0$ perde o sentido, e o resultado costuma ser expresso em moeda ou como percentual do valor nocional ou da margem depositada. Sempre que um retorno percentual parecer extraordinário, vale perguntar qual foi a base de cálculo.

=== 1.2 Retorno realizado, esperado e exigido

A palavra retorno aparece com três sentidos, e boa parte das questões conceituais explora a confusão entre eles.

O *retorno realizado* (#emph[realized] ou #emph[historical return]) olha para trás. É um fato: o preço final é conhecido e basta fazer a conta. O *retorno esperado* (#emph[expected return]) olha para a frente. É uma previsão, normalmente a média dos resultados possíveis ponderada por suas probabilidades. O *retorno exigido* (#emph[required rate of return]) não é fato nem previsão: é o mínimo que o investidor pede para aceitar aquele risco durante aquele tempo.

#proposicao("regra de decisão")[
Se o retorno esperado de um ativo supera o retorno exigido, o ativo está barato: seu preço de mercado é menor que o valor presente dos fluxos descontados à taxa exigida. Se o esperado fica abaixo do exigido, o ativo está caro. Em equilíbrio, os dois se igualam.
]

#exemplo("comparar esperado e exigido")[
A ação da Metalúrgica Araucária custa \$52,00. Um analista projeta preço de \$57,00 e dividendo de \$2,00 em um ano. Para o risco dessa empresa, ele exige 11% ao ano.

Retorno esperado: $("57,00" + "2,00")\/"52,00" - 1 = "13,46%"$. Como 13,46% supera 11%, a compra se justifica.

Pelo preço, a conclusão é a mesma. O valor da ação para esse analista é $"59,00"\/"1,11" = "53,15"$, maior que os \$52,00 cobrados pelo mercado. As duas contas sempre concordam, porque são a mesma comparação escrita de formas diferentes.
]

Desse raciocínio sai uma relação que atravessa todo o programa: *com fluxos de caixa inalterados, preço e retorno exigido andam em sentidos opostos*. Se os investidores passam a exigir mais, só aceitam comprar por menos. O preço cai hoje, o que piora o retorno realizado de quem já tinha o ativo, e o retorno esperado de quem compra ao novo preço sobe até o novo patamar exigido. Uma queda de preço pode, portanto, conviver com um retorno esperado maior dali em diante.

=== 1.3 Três leituras da taxa de juros

Se \$100 hoje e \$106 daqui a um ano são equivalentes para alguém, a taxa de juros de 6% é o que liga as duas quantias. O mesmo número admite três interpretações.

Como *taxa exigida*, 6% é o retorno mínimo para adiar o consumo e correr o risco da operação. Como *taxa de desconto* (#emph[discount rate]), 6% é o que se usa para trazer \$106 a valor presente: $106\/"1,06" = 100$. Como *custo de oportunidade* (#emph[opportunity cost]), 6% é aquilo de que se abre mão ao gastar os \$100 hoje em vez de aplicá-los na melhor alternativa de mesmo risco.

As três leituras são coerentes entre si. A taxa usada para descontar os fluxos de um projeto deve ser o retorno que o mercado oferece em aplicações com risco parecido, e esse retorno é justamente o que o investidor exige. Descontar um fluxo arriscado à taxa de um título do governo é um erro, porque o custo de oportunidade daquele fluxo não é um título do governo.

=== 1.4 Do que é feita uma taxa exigida

Por que alguém exige retorno? Primeiro, porque prefere consumir hoje a consumir amanhã. Segundo, porque a inflação corrói o poder de compra. Terceiro, porque o futuro pode dar errado de várias maneiras. A taxa nominal remunera cada uma dessas razões.

#definicao("composição da taxa exigida")[
De forma aproximada,
$ r approx r_("real") + pi^e + "prêmio de prazo" + "prêmio de crédito" + "prêmio de liquidez" + dots.h.c $
De forma exata, os componentes se multiplicam:
$ 1 + r = (1 + r_("real")) (1 + pi^e) (1 + "PR") $
em que $r_("real")$ é a taxa real livre de risco, $pi^e$ a inflação esperada e PR o prêmio de risco total.
]

- *Taxa real livre de risco* (#emph[real risk-free rate]). É a recompensa pura por esperar, em um mundo sem inflação e sem risco. Reflete a preferência por consumo presente e a produtividade do capital.
- *Prêmio de inflação* (#emph[inflation premium]). Compensa a perda esperada de poder de compra até o vencimento. Alguns autores separam uma parcela adicional pela *incerteza* da inflação.
- *Prêmio de prazo* (#emph[maturity premium]). Títulos longos oscilam mais quando os juros mudam. Quem os carrega costuma pedir compensação por essa sensibilidade.
- *Prêmio de crédito* (#emph[default risk premium]). Compensa a possibilidade de o devedor não pagar tudo, ou não pagar em dia.
- *Prêmio de liquidez* (#emph[liquidity premium]). Compensa a perda provável de quem precisa vender rápido um ativo pouco negociado.
- *Prêmio de risco de ações* (#emph[equity risk premium]). Compensa a posição residual do acionista, que só recebe depois de todos os credores e sem valor prometido.

Outros prêmios aparecem conforme o caso: risco-país, risco cambial, benefícios ou desvantagens fiscais, opções embutidas no contrato. A lógica é sempre a mesma: *cada característica de que o investidor não gosta exige uma taxa maior; cada característica de que ele gosta permite uma taxa menor.* Um título que o investidor pode devolver ao emissor paga menos do que outro sem esse direito.

#fig("01_metodos_quantitativos/figuras/m01_componentes", [Taxa exigida como pilha de componentes, da taxa real ao retorno de uma ação. Dados hipotéticos do exemplo da seção 1.7, com soma aproximada das parcelas.])

==== Somar ou multiplicar

A soma é uma aproximação boa quando as taxas são pequenas, porque os produtos cruzados ficam desprezíveis. Quando a questão pede composição (#emph[geometric] ou #emph[compounded]), use os fatores.

#exemplo("soma versus composição")[
Taxa real livre de risco de 1,2%, inflação esperada de 3,0% e prêmio de risco de ações de 5,0%.

Pela soma, a taxa exigida é $"1,2%" + "3,0%" + "5,0%" = "9,20%"$.

Pela composição, $"1,012" times "1,030" times "1,050" - 1 = "9,45%"$.

A diferença de 0,25 ponto percentual vem dos juros sobre a inflação e sobre o prêmio. Em um país com inflação de 40%, a soma produziria um erro grande.
]

=== 1.5 A taxa livre de risco na prática

*Livre de risco* (#emph[risk-free]) quer dizer que o retorno realizado será igual ao prometido. Nenhum ativo cumpre isso com perfeição, mas títulos de governos solventes, emitidos na própria moeda e com prazo igual ao horizonte do investidor chegam perto. A referência habitual de curto prazo é o título do Tesouro sem cupom com vencimento de até um ano, como a #emph[Treasury bill] americana. Taxas de operações de um dia lastreadas em títulos públicos cumprem papel semelhante no mercado monetário.

Três cuidados definem a escolha:

+ *Moeda.* A taxa livre de risco precisa estar na mesma moeda dos fluxos avaliados. Descontar fluxos em ienes com um título em dólares mistura diferenças de inflação esperada.
+ *Prazo.* Para um projeto de dez anos, um título de dez anos descreve melhor o custo de oportunidade do que uma letra de três meses, que teria de ser renovada a taxas ainda desconhecidas.
+ *Natureza.* Fluxos nominais pedem taxa nominal; fluxos em poder de compra constante pedem taxa real.

O prazo importa também para decidir o que é "sem risco". Uma letra de três meses é segura para quem precisa do dinheiro em três meses. Para quem quer garantir uma soma daqui a dez anos, ela carrega risco de reinvestimento: a taxa das próximas renovações é incerta.

#atencao[
A taxa nominal livre de risco *já inclui* a inflação esperada. Somar a inflação a ela é contar a mesma coisa duas vezes. Só se acrescenta inflação quando o ponto de partida é a taxa real.
]

=== 1.6 Inflação: esperada, inesperada e taxa real

A relação entre taxas nominais e reais leva o nome de Irving Fisher:
$ 1 + r_("nominal") = (1 + r_("real")) (1 + pi) quad arrow.r.double quad r_("real") = (1 + r_("nominal")) / (1 + pi) - 1 $

Usada com a inflação *esperada*, a expressão descreve o que foi contratado: o juro real que as partes imaginavam ao fechar o negócio. Usada com a inflação *ocorrida*, descreve o resultado: o juro real de fato obtido. A diferença entre as duas é a surpresa inflacionária.

#proposicao("quem ganha com a surpresa")[
Em um contrato de taxa nominal fixa, inflação acima da esperada transfere riqueza do credor para o devedor, porque a dívida é paga com moeda que compra menos. Inflação abaixo da esperada faz o contrário.
]

Suponha um empréstimo a 7%, fechado quando se esperava inflação de 3%. O credor contava com juro real de $"1,07"\/"1,03" - 1 = "3,88%"$. Se a inflação vier a 5%, receberá apenas $"1,07"\/"1,05" - 1 = "1,90%"$ em termos reais. O contrato foi cumprido, ninguém deixou de pagar, e ainda assim o credor perdeu.

Títulos *indexados à inflação* (#emph[inflation-linked bonds]) existem para retirar esse risco: o principal ou os cupons são corrigidos por um índice de preços, e a taxa negociada é real. Comparar um título indexado com outro nominal, do mesmo emissor e mesmo prazo, dá a *inflação implícita* (#emph[breakeven inflation]), isto é, a inflação que igualaria os retornos dos dois. Ela é uma medida de mercado da inflação esperada, com ruído: contém também o prêmio pela incerteza inflacionária e diferenças de liquidez entre os papéis.

#mercado[
O Tesouro Direto oferece os três tipos de referência. O Tesouro Prefixado paga taxa nominal; o Tesouro IPCA+ paga taxa real mais a variação do IPCA; o Tesouro Selic acompanha a taxa básica diária. Comparar o prefixado e o IPCA+ de vencimentos próximos fornece a inflação implícita em reais. Os nomes brasileiros não são cobrados, mas o raciocínio é o mesmo da prova.
]

=== 1.7 Como isolar cada prêmio

Prêmios não são observados diretamente. O analista os extrai comparando instrumentos quase idênticos. Se dois títulos diferem em *uma só* característica, a diferença entre suas taxas é o preço dessa característica. Se diferem em duas, a diferença mistura os dois prêmios e nada pode ser atribuído a cada um sozinho.

#exemplo("extrair prêmios de cinco instrumentos")[
Todos os instrumentos são na mesma moeda. O governo é considerado sem risco de crédito.

#table(columns: (auto, 1fr, auto),
  table.header([Papel], [Descrição], [Taxa anual]),
  [I], [Governo, 1 ano, indexado à inflação, muito líquido], [1,5%],
  [II], [Governo, 1 ano, nominal, muito líquido], [4,1%],
  [III], [Governo, 10 anos, nominal, muito líquido], [5,0%],
  [IV], [Empresa Ipê, 10 anos, nominal, muito líquido], [6,1%],
  [V], [Empresa Ipê, 10 anos, nominal, colocação privada, pouco líquido], [6,8%],
)

- *Inflação* (II menos I): $"4,1%" - "1,5%" = "2,6%"$. Pela forma exata, $"1,041"\/"1,015" - 1 = "2,56%"$.
- *Prazo* (III menos II): $"5,0%" - "4,1%" = "0,9%"$.
- *Crédito* (IV menos III): $"6,1%" - "5,0%" = "1,1%"$.
- *Liquidez* (V menos IV): $"6,8%" - "6,1%" = "0,7%"$.

Se as ações da Ipê exigem 10,0%, o prêmio delas sobre o título de dez anos do governo é $"10,0%" - "5,0%" = "5,0%"$, e sobre a própria dívida líquida da empresa é $"10,0%" - "6,1%" = "3,9%"$. Comparar V com III daria 1,8%, soma de crédito e liquidez, sem separar os dois.
]

A diferença entre os papéis III e II foi chamada de prêmio de prazo, mas há uma ressalva. Se o mercado espera inflação ou juros de curto prazo crescentes, parte dessa diferença reflete expectativa, não prêmio. Na prova, o enunciado informa que as demais condições são iguais; na vida profissional, essa igualdade precisa ser verificada.

==== Prêmio histórico e prêmio esperado

O *prêmio de risco de ações* pode ser medido no passado, como a diferença média entre o retorno das ações e o de títulos do governo, ou estimado para a frente, a partir de preços e projeções atuais. O número histórico depende do período escolhido, do título usado como referência (curto ou longo) e do tipo de média (aritmética ou geométrica). Também sofre de *viés de sobrevivência* (#emph[survivorship bias]) quando a amostra exclui mercados e empresas que desapareceram. Por isso, um prêmio realizado alto não garante um prêmio esperado alto: se as ações subiram muito porque os investidores passaram a exigir menos, o retorno esperado daqui em diante ficou menor.

=== 1.8 Interpretar um retorno: perguntas de controle

Um número isolado diz pouco. Antes de comparar dois retornos, confirme se eles respondem às mesmas perguntas:

#table(columns: (1.2fr, 2fr),
  table.header([Pergunta], [Por que importa]),
  [Em quanto tempo?], [Retornos de períodos diferentes só se comparam depois de colocados na mesma base],
  [Total ou só preço?], [Omitir a renda penaliza ativos que distribuem caixa],
  [Nominal ou real?], [Dez por cento com inflação de 9% enriquece pouco],
  [Antes ou depois de taxas e impostos?], [O investidor consome o retorno líquido],
  [Em que moeda?], [O câmbio pode dominar o resultado de um ativo estrangeiro],
  [Com quanto risco?], [Retorno maior pode ser apenas pagamento por risco maior],
  [Com ou sem dívida?], [A alavancagem amplia ganhos e perdas],
)

O Módulo 2 transforma cada uma dessas perguntas em fórmula.

#prova[
- As questões costumam trazer uma tabela de títulos e pedir um prêmio. Procure o par que difere em *uma* característica só; as alternativas erradas vêm de pares que diferem em duas.
- "Nominal risk-free rate" já contém a inflação esperada. "Real risk-free rate" não contém.
- Retorno exigido maior significa preço menor hoje e retorno esperado maior a partir de hoje.
- Leia se o enunciado pede soma (#emph[approximately, additive]) ou composição (#emph[geometric, compounded]). Com alternativas próximas, essa palavra decide.
- Custo de oportunidade, taxa de desconto e retorno exigido são o mesmo número visto por ângulos diferentes.
]

#calculadora[
Retorno total do primeiro exemplo: `86 [+] 2.4 [=] [÷] 80 [−] 1 [=]`, que mostra 0,1050. Composição dos fatores: `1.012 [×] 1.03 [×] 1.05 [−] 1 [=]`, que mostra 0,0945. Ajuste as casas decimais com `[2nd] [FORMAT] 6 [ENTER]` para não perder precisão.
]

#resumo[
- Retorno total é a soma do retorno de preço e do retorno de renda, sempre sobre o valor inicial.
- O retorno do período de posse não informa a duração; por isso precisa ser anualizado antes de comparar.
- Realizado é passado, esperado é previsão, exigido é o mínimo aceitável.
- Esperado acima do exigido indica ativo barato; preço e retorno exigido andam em sentidos opostos.
- A taxa de juros é, ao mesmo tempo, retorno exigido, taxa de desconto e custo de oportunidade.
- Taxa nominal livre de risco reúne taxa real e inflação esperada; os prêmios de prazo, crédito, liquidez e ações vêm depois.
- A soma dos componentes é aproximação; a forma exata multiplica os fatores.
- Um prêmio se mede comparando dois instrumentos que diferem em uma única característica.
- Inflação acima da esperada prejudica quem emprestou a taxa nominal fixa.
]

#questoes((
(q: [Um investidor compra uma ação por \$64,00, recebe dividendo de \$1,60 no fim do ano e, logo depois, vende a ação por \$60,80. O retorno total do período foi mais próximo de:],
 a: [−7,5%], b: [−5,0%], c: [−2,5%], r: "C",
 e: [$("60,80" + "1,60")\/"64,00" - 1 = "−2,5%"$. A alternativa A subtrai o dividendo em vez de somar. A alternativa B é só o retorno de preço e ignora a renda.]),
(q: [Em um país cujo governo não tem risco de crédito, a taxa de uma letra do Tesouro de prazo muito curto reflete mais provavelmente:],
 a: [apenas a taxa real livre de risco.], b: [a taxa real livre de risco e a inflação esperada.], c: [a taxa real livre de risco, a inflação esperada e um prêmio de prazo.], r: "B",
 e: [A letra é um título nominal, portanto embute a inflação esperada além do juro real. A erra porque descreve um título indexado. C erra porque o prêmio de prazo compensa a oscilação de preço de títulos longos, desprezível em uma letra de vencimento muito próximo.]),
(q: [A taxa real livre de risco é 1,8%, a inflação esperada é 2,5% e o prêmio de risco de um projeto é 4,0%. Compondo os três fatores, a taxa nominal exigida é mais próxima de:],
 a: [6,50%], b: [8,30%], c: [8,52%], r: "C",
 e: [$"1,018" times "1,025" times "1,040" - 1 = "8,52%"$. A alternativa B soma as parcelas, o que ignora os produtos cruzados que o enunciado mandou considerar. A alternativa A soma só inflação e prêmio de risco, sem a taxa real.]),
(q: [Um banco emprestou a 7,00% ao ano, taxa fixa, quando se esperava inflação de 3,00%. A inflação do ano foi de 5,00%. Calculado de forma exata, o retorno real obtido pelo banco foi mais próximo de:],
 a: [1,90%], b: [2,00%], c: [3,88%], r: "A",
 e: [$"1,07"\/"1,05" - 1 = "1,90%"$. B é a aproximação $"7%" - "5%"$, que não é o cálculo exato pedido. C usa a inflação esperada e mostra o retorno real que o banco imaginava obter, não o que obteve.]),
(q: [Dois títulos foram emitidos pela mesma empresa, na mesma moeda, com mesmo prazo, cupom e senioridade. Um é negociado diariamente em bolsa; o outro foi vendido a poucos investidores e quase não tem negócios. A diferença entre as taxas dos dois é mais provavelmente um prêmio de:],
 a: [crédito.], b: [liquidez.], c: [prazo.], r: "B",
 e: [A única característica que muda é a facilidade de vender. O risco de crédito é o mesmo, porque o emissor e a senioridade são os mesmos. O prazo também é igual, logo não há prêmio de prazo na diferença.]),
(q: [Uma ação custa \$40,00. Um analista espera dividendo de \$1,00 e preço de \$43,00 em um ano, e exige 12% ao ano para esse risco. Para esse analista, a ação está:],
 a: [cara, porque o retorno esperado é menor que o exigido.], b: [barata, porque o retorno esperado é positivo.], c: [barata, porque o preço projetado supera o preço atual.], r: "A",
 e: [Retorno esperado: $44\/40 - 1 = "10%"$, menor que 12%. O valor justo seria $44\/"1,12" = "39,29"$, abaixo do preço. B e C usam critérios insuficientes: retorno positivo e alta projetada não bastam, pois o ganho precisa remunerar o risco e o tempo.]),
(q: [Uma analista avalia um projeto que gera fluxos nominais em euros por dez anos. Como ponto de partida para a taxa de desconto, a taxa livre de risco mais adequada é o rendimento de:],
 a: [letras de três meses de um governo da zona do euro com alta qualidade de crédito.], b: [títulos nominais de dez anos, em euros, de um governo com alta qualidade de crédito.], c: [títulos corporativos de dez anos, em euros, com a melhor classificação de risco.], r: "B",
 e: [A referência deve casar moeda, prazo e natureza nominal dos fluxos, sem risco de crédito. A tem o prazo errado e deixaria de fora o custo de oportunidade de longo prazo. C contém prêmio de crédito e de liquidez, mesmo com classificação máxima, e portanto não é livre de risco.]),
(q: [Os investidores passam a exigir retorno maior para manter ações de um setor, sem mudança nas projeções de fluxo de caixa. O efeito mais provável é que o preço das ações:],
 a: [caia, e o retorno esperado de quem compra ao novo preço aumente.], b: [caia, e o retorno esperado de quem compra ao novo preço diminua.], c: [suba, porque retorno exigido maior significa investimento mais atraente.], r: "A",
 e: [Com os mesmos fluxos e taxa de desconto maior, o valor presente cai; quem compra mais barato os mesmos fluxos espera ganhar mais. B confunde o prejuízo de quem já possuía a ação com o retorno futuro de quem compra. C troca o retorno exigido, que é uma cobrança, por um retorno oferecido.]),
(q: [Uma empresa tem ações com retorno exigido de 10,2% e títulos de dez anos que rendem 6,0%. O título do governo de dez anos rende 4,4%. O prêmio de risco das ações da empresa em relação ao título público é mais próximo de:],
 a: [1,6%], b: [4,2%], c: [5,8%], r: "C",
 e: [$"10,2%" - "4,4%" = "5,8%"$. A é o prêmio da dívida corporativa sobre o título público ($"6,0%" - "4,4%"$). B é o prêmio das ações sobre a dívida da própria empresa ($"10,2%" - "6,0%"$), que usa outra referência.]),
))
