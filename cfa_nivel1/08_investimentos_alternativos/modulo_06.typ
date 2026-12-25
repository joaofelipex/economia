#import "../estilo.typ": *
== Módulo 6 --- Fundos hedge

#objetivos[
- Explicar o que distingue um fundo #emph[hedge] de um fundo tradicional e de um fundo de capital privado.
- Reconhecer as estratégias de ações, eventos, valor relativo e oportunísticas a partir de uma descrição curta.
- Descrever o fundo mestre com alimentadores, a conta separada e o fundo de fundos, com suas taxas em camadas.
- Calcular o efeito de restrições de resgate sobre um cotista.
- Separar o retorno em beta de mercado, beta de estratégia e alfa e discutir riscos e diversificação.
]

=== 6.1 O que é um fundo hedge

O nome vem de proteção, mas a proteção é só uma das ferramentas. Um fundo #emph[hedge] (#emph[hedge fund]) é um veículo privado de investimento que dá ao gestor ampla liberdade: comprar e vender a descoberto, usar derivativos, alavancar e concentrar posições, em vários mercados. Não é uma classe de ativos no sentido em que terra ou ações o são. É uma forma de administrar, em geral com ativos líquidos e conhecidos.

O objetivo costuma ser o retorno absoluto (#emph[absolute return]): ganhar em qualquer mercado, e não superar um índice. A liberdade vem acompanhada de menos regulação e menos transparência, e por isso o acesso é restrito a investidores qualificados.

#table(columns: (0.95fr, 1.2fr, 1.2fr, 1.2fr),
  table.header([Aspecto], [Fundo tradicional], [Fundo hedge], [Private equity]),
  [Posições], [Compradas, com limites], [Compradas e vendidas, derivativos], [Participações em empresas fechadas],
  [Alavancagem], [Restrita], [Comum e às vezes alta], [Na empresa investida],
  [Liquidez da carteira], [Alta], [Alta a média], [Muito baixa],
  [Resgate], [Diário], [Periódico, com carência e aviso], [Não há; espera-se a distribuição],
  [Horizonte do ativo], [Variado], [Curto a médio], [Longo],
  [Taxa de performance], [Rara], [Usual, com marca d'água], [Usual, com hurdle e cascata],
  [Transparência], [Alta], [Baixa], [Baixa; relatórios periódicos],
)

=== 6.2 As estratégias

São quatro famílias. A prova descreve uma operação e pede a família.

==== Estratégias de ações (equity hedge)

Partem da análise de empresas e combinam posições compradas e vendidas.

- *Fundamentalista comprada e vendida* (#emph[fundamental long/short]): compra ações subavaliadas e vende sobreavaliadas, com exposição líquida em geral positiva. Pode ter viés de crescimento (#emph[growth]) ou de valor (#emph[value]).
- *Neutra ao mercado* (#emph[market neutral]): equilibra os dois lados para que o beta fique perto de zero. O retorno vem da escolha das ações e costuma ser pequeno, daí o uso de alavancagem.
- *Viés vendedor* (#emph[short-biased]): concentra-se em ações caras, com mais vendas que compras.

Duas medidas descrevem o risco. A exposição *bruta* (#emph[gross exposure]) soma compras e vendas; a *líquida* (#emph[net exposure]) subtrai as vendas das compras.

#exemplo("exposição bruta e líquida")[
O fundo Tucano tem \$100 milhões de capital, \$130 milhões comprados e \$70 milhões vendidos a descoberto.

- Bruta: (130 + 70) / 100 = 200%. Líquida: (130 − 70) / 100 = 60%.
- *Mês de alta:* as compradas sobem 8% e as vendidas, 3%. Resultado: 130 × 8% − 70 × 3% = 10,4 − 2,1 = \$8,3 milhões, 8,3%.
- *Mês de queda:* as compradas caem 12% e as vendidas, 15%. Resultado: −15,6 + 10,5 = −\$5,1 milhões, −5,1%.

Nos dois meses a escolha das ações acertou. No segundo, a exposição líquida de 60% falou mais alto.
]

==== Estratégias de eventos (event-driven)

Buscam ganhar com mudanças societárias.

- *Arbitragem de fusões* (#emph[merger arbitrage] ou #emph[risk arbitrage]): compra a empresa-alvo após o anúncio e, se o pagamento for em ações, vende a compradora. O risco é o negócio não se concluir.
- *Em dificuldades e reestruturação* (#emph[distressed/restructuring]): compra dívida ou ações de empresas perto da falência.
- *Situações especiais* (#emph[special situations]): cisões, recompras, emissões, vendas de ativos.
- *Ativista* (#emph[activist]): compra fatia relevante de uma empresa listada e pressiona por mudanças na estratégia ou no conselho.

#exemplo("a conta da arbitragem de fusões")[
Uma oferta de \$40,00 em dinheiro foi anunciada. A ação, que valia \$30,00 antes, negocia a \$37,60. O fundo compra e espera seis meses.

- Se a fusão se conclui: 2,40 / 37,60 = +6,4%.
- Se fracassa e a ação volta a \$30,00: −7,60 / 37,60 = −20,2%.
- Com 90% de chance de sucesso: 0,90 × 6,38% − 0,10 × 20,21% = 3,7% em seis meses.
- Probabilidade que zera o ganho esperado: 7,60 / (2,40 + 7,60) = 76%.

O perfil é o de quem vende seguro: ganhos pequenos e frequentes, perda grande e rara. Quando o crédito seca, várias fusões fracassam juntas e o fundo descobre que tinha exposição ao mercado.
]

==== Estratégias de valor relativo (relative value)

Exploram diferenças de preço entre instrumentos ligados.

- *Arbitragem de conversíveis* (#emph[convertible arbitrage]): compra o título conversível e vende a ação da mesma empresa, isolando a opção embutida, que se considera barata.
- *Renda fixa* (#emph[fixed-income arbitrage]): compra e vende títulos com diferenças de prazo, crédito ou liquidez. Há variações com títulos lastreados em ativos.
- *Multiestratégia de valor relativo* (#emph[multistrategy]): distribui capital entre várias dessas operações.

As diferenças são pequenas, e a alavancagem necessária para torná-las relevantes é a principal fonte de perigo. Em 1998, o Long-Term Capital Management, com operações desse tipo e alavancagem extrema, teve de ser recapitalizado com \$3,6 bilhões por 14 bancos e corretoras, em acordo intermediado pelo Fed de Nova York, que não pôs dinheiro próprio.

==== Estratégias oportunísticas

- *Macro global* (#emph[global macro]): apostas em juros, câmbio, índices e #emph[commodities] a partir de uma leitura de cima para baixo (#emph[top-down]) da economia.
- *Futuros administrados* (#emph[managed futures] ou CTAs): operam futuros com modelos sistemáticos, frequentemente de tendência, ou de forma discricionária.

As duas podem ganhar em crises, quando as tendências são fortes, e por isso costumam ser vistas como boas diversificadoras.

Existem também *gestores múltiplos* (#emph[multi-manager]), que reúnem muitas equipes sob uma gestão central de risco e realocam capital depressa. Alguns repassam as despesas aos cotistas em vez de cobrar administração fixa, e o custo total pode ser alto.

=== 6.3 Veículos: como se entra no fundo

==== Fundo mestre e fundos alimentadores

O arranjo #emph[master-feeder] atende investidores com situações fiscais diferentes sem multiplicar carteiras. Cada grupo entra por um fundo alimentador (#emph[feeder fund]), um local e um no exterior. Todos aplicam no fundo mestre (#emph[master fund]), onde as operações acontecem. Ganha-se escala, uma só carteira e eficiência tributária.

#fig("08_investimentos_alternativos/figuras/master_feeder", [Estrutura com fundo mestre e fundos alimentadores. A decisão de investimento é tomada uma vez, no fundo mestre.], largura: 82%)

==== Conta separada

Na conta separada (#emph[separately managed account], SMA), ou fundo de um só cotista (#emph[fund of one]), um grande investidor tem carteira própria, com restrições e taxas negociadas, transparência total e a posse dos ativos. As desvantagens: aporte mínimo alto, operação mais trabalhosa, e o gestor pode reservar as melhores ideias ou as posições menos líquidas ao fundo principal, onde está o seu próprio dinheiro.

==== Fundo de fundos

O fundo de fundos (#emph[fund of funds]) aplica em vários fundos #emph[hedge]. Oferece seleção e diligência profissionais, diversificação de gestores, aportes menores, acesso a fundos fechados para captação e, por vezes, resgates mais fáceis. O preço é a segunda camada de taxas.

#exemplo("taxas em duas camadas")[
Os fundos investidos rendem 15% brutos e cobram 2% sobre o valor inicial e 20% do ganho líquido da administração. O fundo de fundos cobra 1% e 10% do mesmo modo.

+ Nos fundos: 15% − 2% = 13%. Performance: 2,6%. Líquido: 10,4%.
+ No fundo de fundos: 10,4% − 1% = 9,4%. Performance: 0,94%. Líquido: 8,46%.

O cotista fica com 8,46 dos 15 pontos. As taxas levaram 6,54, ou 43,6% do retorno bruto.
]

#exemplo("performance sem lucro equivalente")[
Um fundo de fundos divide o capital igualmente entre dois gestores que cobram 20% de performance. Um ganha 20% e recebe 4%. O outro perde 10% e não recebe nada. A média bruta é 5% e a taxa média, 2%. O cotista pagou 2 / 5 = 40% do lucro conjunto, o dobro da taxa contratada, porque a perda de um não abate a performance do outro. Esse é o risco de compensação (#emph[netting risk]).
]

Fundos registrados de varejo com estratégias parecidas, os #emph[liquid alternatives], oferecem liquidez diária e mais transparência. Em troca, as regras limitam alavancagem, ativos ilíquidos e, com frequência, performance, o que tende a reduzir também o retorno possível.

=== 6.4 Entrada e saída: carência, aviso e limite

A carteira pode ser líquida, mas a venda forçada e simultânea custa caro. Os contratos disciplinam a saída.

- *Carência* (#emph[lockup period]): prazo inicial sem resgate. É *rígida* (#emph[hard lockup]) quando não há saída, e *flexível* (#emph[soft lockup]) quando se sai pagando uma taxa.
- *Aviso prévio* (#emph[notice period]): antecedência do pedido, de 30 a 90 dias, por exemplo.
- *Taxa de resgate* (#emph[redemption fee]): cobre custos de venda e fica, em geral, com os cotistas que permanecem.
- *Limite de resgates* (#emph[gate]): teto por período, em porcentagem do patrimônio.
- *Suspensão* e *segregação* (#emph[side pocket]): medidas de exceção para ativos sem preço ou sem comprador.

#exemplo("esperando no portão")[
Um fundo de \$400 milhões recebe pedidos de resgate de \$120 milhões e limita as saídas a 10% do patrimônio por trimestre. O investidor Ângelo pediu \$12 milhões, 10% do total solicitado. Suponha valor de carteira constante e rateio proporcional.

#table(columns: (auto, 1fr, 1fr, 1.2fr, 1fr),
  table.header([Trim.], [Patrimônio], [Limite], [Pago ao total], [Pago a Ângelo]),
  [1], [400,0], [40,0], [40,0], [4,00],
  [2], [360,0], [36,0], [36,0], [3,60],
  [3], [324,0], [32,4], [32,4], [3,24],
  [4], [291,6], [29,2], [11,6 (saldo)], [1,16],
)

São quatro trimestres para receber os \$12 milhões. Se o fundo cair 5% por trimestre nesse intervalo, Ângelo perde sobre a parcela que ficou.
]

As restrições protegem os cotistas remanescentes e permitem posições menos líquidas. Transferem, porém, risco de liquidez a quem precisa sair.

=== 6.5 Fontes de retorno

O retorno de um fundo #emph[hedge] pode ser dividido em três partes.

+ *Beta de mercado*: exposição ampla a ações ou juros. Um fundo de índice entrega o mesmo por muito menos.
+ *Beta de estratégia*: prêmios de risco próprios do estilo, como o risco de fusões fracassadas ou o de iliquidez. Pode ser replicado em parte.
+ *Alfa*: o que resta, atribuível à habilidade do gestor.

#exemplo("quanto é habilidade?")[
Um fundo rendeu 11% com taxa livre de risco de 4%. Seu beta de ações é 0,4 e o prêmio das ações foi de 5%. Tem ainda exposição de 0,5 a um fator de crédito que rendeu 3% acima da taxa livre de risco.

- Taxa livre de risco: 4,0%. Mercado: 0,4 × 5% = 2,0%. Estratégia: 0,5 × 3% = 1,5%.
- Alfa: 11% − 4% − 2% − 1,5% = 3,5%.

O alfa parece alto se comparado só à taxa livre de risco (7%), mas metade desse excesso é risco que se compra mais barato.
]

A performance sobre 11% não distingue essas partes: o cotista paga preço de alfa também pelo beta.

=== 6.6 Riscos e diversificação

- *Alavancagem e financiamento.* Um corte de crédito ou uma chamada de margem obriga a vender.
- *Assimetria.* Várias estratégias têm perdas raras e grandes, que o desvio-padrão não mostra.
- *Aglomeração* (#emph[crowding]). Muitos fundos com a mesma posição tentam sair pela mesma porta.
- *Venda a descoberto.* A perda é teoricamente ilimitada, e o empréstimo da ação pode ser retomado.
- *Risco operacional e de fraude.* Pouca transparência torna a diligência sobre administrador, custodiante e auditor tão importante quanto a análise da estratégia.
- *Gestor.* Dependência de poucas pessoas e fechamento frequente de fundos.

Os índices de fundos #emph[hedge] historicamente mostram volatilidade menor que a das ações, mas correlação positiva com elas, que aumenta nas quedas. Parte do bom comportamento vem dos vieses do Módulo 2. A diversificação depende da estratégia: fundos neutros, de futuros administrados e macro tendem a diversificar mais; fundos comprados e vendidos com exposição líquida alta e os de dívida em dificuldades, menos. A dispersão entre gestores é grande, de modo que o resultado do índice informa pouco sobre um fundo específico.

#prova[
- Palavras-chave: *anúncio de fusão* → eventos; *conversível e venda da ação* → valor relativo; *beta zero* → neutra; *visão macroeconômica* → macro; *tendência em futuros* → futuros administrados.
- #emph[Distressed] é estratégia de *eventos* quando se fala em fundo #emph[hedge], e também existe como dívida privada.
- Carência é do *começo* do investimento; aviso é a *antecedência*; #emph[gate] é o *teto* de saída.
- Fundo de fundos: aplique as taxas de dentro para fora, nunca some os percentuais.
- Conta separada dá controle e transparência, mas pode enfraquecer o alinhamento.
]

#resumo[
- Fundo #emph[hedge] é uma forma de gestão livre, com vendas, derivativos e alavancagem, e não uma classe de ativos homogênea.
- Quatro famílias: ações, eventos, valor relativo e oportunísticas.
- Exposição bruta soma compras e vendas; líquida subtrai.
- #emph[Master-feeder] junta investidores com tributação diferente em uma só carteira.
- Fundo de fundos diversifica e seleciona, com taxas em camadas e risco de compensação.
- Carência, aviso, taxa e #emph[gate] limitam a saída.
- Retorno = livre de risco + beta de mercado + beta de estratégia + alfa.
- Perdas raras e grandes, alavancagem e vieses dos índices pedem cautela com volatilidade e Sharpe.
]

#questoes((
  (q: [Um fundo compra ações de uma empresa logo depois do anúncio de que ela será adquirida e lucra com a diferença até o preço da oferta. A estratégia pertence à família:],
   a: [oportunística.], b: [de eventos.], c: [de valor relativo.], r: "B",
   e: [É arbitragem de fusões, que depende da conclusão de um evento societário. As oportunísticas partem de visão macroeconômica ou de tendências. O valor relativo explora diferenças entre instrumentos ligados, sem depender de um evento.]),
  (q: [Os fundos de uma carteira rendem 18% brutos e cobram 2% sobre o valor inicial e 20% do ganho líquido da administração. O fundo de fundos cobra 1% e 10%, com a mesma regra. O retorno do cotista é mais próximo de:],
   a: [9,4%.], b: [10,6%.], c: [12,8%.], r: "B",
   e: [Nos fundos: (18 − 2) × 0,80 = 12,8%. No fundo de fundos: (12,8 − 1) × 0,90 = 10,62%. A usa 20% de performance na segunda camada. C para na primeira.]),
  (q: [Uma ação-alvo negocia a \$47 diante de uma oferta de \$50 em dinheiro. Se a operação fracassar, o preço deve ser \$38. A chance de conclusão é de 85%. O retorno esperado da posição é mais próximo de:],
   a: [2,6%.], b: [5,4%.], c: [6,4%.], r: "A",
   e: [0,85 × 3 − 0,15 × 9 = 1,20; 1,20 / 47 = 2,55%. B considera só o cenário de sucesso ponderado (2,55 / 47). C supõe conclusão certa (3 / 47).]),
  (q: [Um gestor equilibra posições compradas e vendidas para que o beta da carteira seja próximo de zero. O retorno do fundo depende principalmente:],
   a: [da direção da bolsa.], b: [da taxa de crescimento da economia.], c: [da seleção relativa das ações.], r: "C",
   e: [Com o beta neutralizado, sobra a diferença entre as escolhidas dos dois lados. A e B descrevem exposições que a estratégia neutra procura eliminar.]),
  (q: [Um investidor pede resgate total dentro do prazo e recebe apenas parte do valor, porque os pedidos do trimestre passaram do teto fixado em contrato. A cláusula aplicada é:],
   a: [a carência.], b: [o aviso prévio.], c: [o #emph[gate].], r: "C",
   e: [O #emph[gate] limita o total de saídas por período. A carência impediria qualquer resgate no início do investimento. O aviso define a antecedência, que foi respeitada.]),
  (q: [O principal motivo para adotar uma estrutura com fundo mestre e alimentadores é:],
   a: [reunir em uma carteira investidores com regimes tributários diferentes.], b: [dar a cada investidor uma carteira personalizada.], c: [distribuir o capital entre vários gestores independentes.], r: "A",
   e: [Os alimentadores resolvem a questão fiscal e o mestre concentra a operação. B descreve a conta separada. C descreve o fundo de fundos.]),
  (q: [Em comparação com um fundo coletivo do mesmo gestor, uma conta separada mais provavelmente oferece:],
   a: [aporte mínimo menor e menos transparência.], b: [mais transparência e risco de o gestor priorizar o fundo principal.], c: [maior alinhamento, porque o gestor investe o próprio dinheiro na conta.], r: "B",
   e: [O cliente vê e possui os ativos, mas o gestor costuma ter seu capital no fundo coletivo. A inverte as duas características. C descreve o que se observa no fundo principal.]),
  (q: [Um fundo com \$100 milhões de capital mantém \$120 milhões em posições compradas e \$80 milhões em vendidas. A exposição líquida é:],
   a: [40%.], b: [120%.], c: [200%.], r: "A",
   e: [(120 − 80) / 100 = 40%. C é a exposição bruta, que soma as duas. B considera só as compradas.]),
  (q: [Um gestor acredita que a opção embutida em um título conversível está barata. Para isolar esse ganho, ele mais provavelmente:],
   a: [compra o título e compra a ação.], b: [vende o título e compra a ação.], c: [compra o título e vende a ação a descoberto.], r: "C",
   e: [A venda da ação reduz a exposição ao preço dela e deixa o valor da opção. A dobra a aposta na ação. B seria a operação para um conversível caro.]),
))
