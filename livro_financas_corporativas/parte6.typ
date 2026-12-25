#import "estilo.typ": *

= Parte VI --- Integração

== Capítulo 15 --- Estudos de caso integrados
#objetivos[
  - Combinar, em problemas únicos, ferramentas de capítulos diferentes: análise de demonstrações, planejamento, orçamento de capital, custo de capital, estrutura de capital, aquisições e reestruturação.
  - Praticar a leitura de um caso em três passos: diagnosticar, decidir com números e discutir o que os números não mostram.
  - Reconhecer que a mesma decisão pode parecer boa ou ruim conforme o critério (valor, lucro por ação, alavancagem) e explicar por quê.
]

Os quatro casos deste capítulo usam empresas hipotéticas, com valores em R\$ milhões e alíquota de 34%. Cada caso traz a situação, as questões e uma solução comentada; recomenda-se tentar as questões antes de ler a solução. Todos os cálculos foram refeitos de forma independente para este texto.

=== 15.1 Caso 1 --- Beta Têxtil: o crescimento que consome o caixa

#strong[Situação.] A Beta Têxtil S.A. fatura R\$ 2.000 e planeja crescer 30% no próximo ano, com as mesmas margens e prazos. A diretoria acredita que, por ser lucrativa, financiará o crescimento "com a própria geração de caixa". O banco credor exige, em contrato, dívida líquida sobre EBITDA de no máximo 2,5.

#table(
  columns: (1fr, auto, 1fr, auto),
  table.header([DRE do ano 0], [R\$ mi], [Balanço do ano 0], [R\$ mi]),
  [Receita líquida], [2.000], [Caixa], [100],
  [CPV], [1.300], [Contas a receber], [330],
  [Despesas operacionais (incl. depreciação de 80)], [380], [Estoques], [280],
  [EBIT], [320], [Imobilizado e outros ativos], [1.090],
  [Despesas financeiras], [90], [Total do ativo], [1.800],
  [Lucro antes do IR], [230], [Fornecedores], [150],
  [Lucro líquido (34%)], [151,8], [Outros passivos operacionais], [150],
  [], [], [Dívida bruta (juros de 90)], [800],
  [], [], [Patrimônio líquido], [700],
)

#strong[Questões.]
+ Diagnostique a empresa: ciclo financeiro, DuPont, ROE, alavancagem e cobertura de juros.
+ Calcule as taxas de crescimento interno e sustentável, com retenção de 60%, e compare com o plano de 30%.
+ Calcule a necessidade de financiamento externo para crescer 30%, supondo que o ativo e os passivos operacionais (fornecedores e outros) cresçam na mesma proporção da receita e que o lucro líquido também cresça 30%.
+ Se toda a necessidade for financiada por dívida, o covenant seria respeitado se o EBITDA crescesse 30%, 10% ou 0%?
+ Proponha duas medidas que reduzam a necessidade de financiamento e quantifique o efeito.

#strong[Solução comentada.]

#strong[1. Diagnóstico.] PMR $= 330/2.000 times 365 = "60,2"$ dias; PME $= 280/1.300 times 365 = "78,6"$ dias; PMP $= 150/1.300 times 365 = "42,1"$ dias. O ciclo operacional é de 138,8 dias e o ciclo financeiro, de 96,7 dias: a empresa financia pouco mais de um trimestre de operação. O DuPont dá margem líquida de 7,59%, giro de 1,11 e multiplicador de 2,57, e o ROE é de 21,7% (ROA de 8,4%). A dívida líquida é de 700, ou 1,75 vez o EBITDA de 400; a cobertura de juros pelo EBIT é de 3,56. A empresa é rentável e moderadamente alavancada, mas com capital de giro pesado.

#strong[2. Crescimento.] Com retenção de 60%, o crescimento sustentável é $g^* = ("21,7%" times "0,6") \/ (1 - "21,7%" times "0,6") = "14,96%"$, e o interno, com o ROA de 8,43%, é de 5,33%. O plano de 30% é o dobro da taxa sustentável: para cumpri-lo, a empresa terá de emitir ações ou aumentar o endividamento sobre o patrimônio.

#strong[3. Necessidade de financiamento.] O ativo sobe $"0,30" times 1.800 = 540$; os passivos operacionais, que somam 300, sobem 90; o lucro líquido sobe para 197,3, dos quais se retêm 60%, ou 118,4. A necessidade de financiamento externo é $540 - 90 - "118,4" = "331,6"$. A frase "a própria geração de caixa financia o crescimento" é falsa: a lucratividade não basta, porque cada real de receita nova exige ativo (principalmente recebíveis e estoques) antes de gerar caixa.

#strong[4. Covenant.] A dívida bruta passaria de 800 para 1.131,6, e o caixa, que cresce com o ativo, de 100 para 130: a dívida líquida iria de 700 para 1.001,6. Com EBITDA de 520 (+30%), a razão é de 1,93; com 440 (+10%), de 2,28; e com 400 (sem crescimento), de 2,504, já acima do limite de 2,5. As duas últimas razões são otimistas, porque com EBITDA menor o lucro retido também cai e a dívida necessária é maior. O plano só respeita com folga o covenant se o EBITDA acompanhar o crescimento das vendas, o que é justamente a hipótese mais frágil num ano de expansão (custos de entrada, descontos para ganhar mercado).

#strong[5. Medidas.] (a) Reduzir o PMR em 15 dias: libera $2.600/365 times 15 = "106,8"$. (b) Reduzir o payout de 40% para 20%: retém-se 157,9 em vez de 118,4, e a necessidade cai 39,5. Juntas, as medidas baixam a necessidade de 331,6 para 185,3; a dívida líquida seria de 855,3, e a razão com EBITDA de 400 cairia para 2,14, abaixo do limite. A segunda medida tem custo para o acionista (menos dividendos) e a primeira, para as vendas (prazo menor pode reduzir a receita; Capítulo 11).

#atencao[
  O caso ilustra a regra do Capítulo 4: crescimento acima do sustentável exige ações novas ou mais endividamento sobre o patrimônio, e o limite costuma aparecer primeiro como covenant, não como falta de lucro. O diagnóstico por indicadores (Capítulo 3) mostra onde está o caixa preso; o planejamento (Capítulo 4) mostra quanto falta; o capital de giro (Capítulo 11) e a política de dividendos (Capítulo 9) são as alavancas.
]

=== 15.2 Caso 2 --- Gama Mineração: investir agora ou esperar?

#strong[Situação.] A Gama Mineração avalia abrir uma nova frente de lavra. O investimento é de R\$ 1.200 em equipamentos (depreciados linearmente em seis anos, sem valor residual) mais R\$ 60 de capital de giro, recuperado no fim do sexto ano. A receita esperada é de R\$ 1.000 por ano durante seis anos, com custos de caixa de R\$ 520 por ano. A Gama não tem ações negociadas; o custo de capital será estimado por três comparáveis listadas, com estrutura-alvo de 35% de dívida:

#table(
  columns: (auto, auto, auto),
  table.header([Comparável], [Beta], [$D \/ E$]),
  [A], [0,95], [0,40],
  [B], [1,15], [0,90],
  [C], [1,05], [0,60],
)

A taxa livre de risco é de 10%, o prêmio de risco de mercado, de 5,5%, e a Gama captaria dívida a 12,5% antes do imposto.

#strong[Questões.]
+ Estime o custo de capital do projeto (desalavanque os betas, tire a média e realavance para a estrutura-alvo).
+ Calcule o fluxo de caixa livre anual, o VPL e a TIR.
+ Faça análise de sensibilidade (receita $-10%$ e $-20%$; custos $+10%$) e o ponto de equilíbrio da receita.
+ O preço do minério é incerto: receita de 1.200, 1.000 ou 800, com probabilidades de 30%, 40% e 30%. Calcule o VPL esperado, o desvio-padrão e a probabilidade de VPL negativo. Se a empresa puder esperar um ano para conhecer o preço, investindo só se o VPL for positivo, vale esperar?

#strong[Solução comentada.]

#strong[1. Custo de capital.] Betas desalavancados, $beta_U = beta \/ (1 + "0,66" times D \/ E)$: A, 0,752; B, 0,721; C, 0,752; média, 0,742. Com $D \/ V = 35%$, o $D \/ E$ é de 0,538, e o beta realavancado é $"0,742" times (1 + "0,66" times "0,538") = "1,005"$. O custo do capital próprio é $10% + "1,005" times "5,5%" = "15,53%"$; o da dívida após impostos, $"12,5%" times "0,66" = "8,25%"$. O WACC é $"0,65" times "15,53%" + "0,35" times "8,25%" = "12,98%"$.

#strong[2. Fluxo e VPL.] A depreciação é de 200 por ano e o EBIT de $1.000 - 520 - 200 = 280$. O fluxo livre é $280 times "0,66" + 200 = "384,8"$ por ano, e no ano 6 soma-se a recuperação de 60. Com investimento inicial de 1.260, o VPL a 12,98% é de #strong[307,9] e a TIR, de #strong[21,2%].

#strong[3. Sensibilidade.] Receita $-10%$: fluxo de 318,8 e VPL de 43,9. Receita $-20%$: fluxo de 252,8 e VPL de $-"220,1"$. Custos $+10%$: fluxo de 350,5 e VPL de 170,6. O VPL zera com receita de 883,4, uma queda de 11,7%: a margem de segurança é pequena em relação à incerteza do preço, e o projeto é muito mais sensível à receita que aos custos.

#strong[4. Cenários e opção de esperar.] Os VPLs são 835,8 (receita de 1.200), 307,9 (1.000) e $-"220,1"$ (800). O VPL esperado é de 307,9 (o mesmo do caso base, porque o VPL é linear na receita), o desvio-padrão é de 408,9 e a probabilidade de VPL negativo é de 30%. Se a empresa puder esperar um ano e investir só nos cenários favoráveis, o valor esperado, trazido a valor presente, é $("0,3" times "835,8" + "0,4" times "307,9" + "0,3" times 0) \/ "1,1298" = "330,9"$, que supera 307,9 em #strong[23,1]. Esse é o ganho de esperar em relação a investir já (Capítulo 6). A conta usa as probabilidades dos cenários e o WACC como taxa, uma árvore de decisão; a avaliação neutra ao risco exigiria um valor de mercado para o projeto. Esperar só compensa se o atraso não custar mais que isso (perda de fluxos por concessão que expira, avanço de concorrentes, preço do equipamento). Como o ganho de esperar é de apenas 7,5% do VPL, uma janela de oportunidade que se perca com a espera reverte a decisão a favor de investir já.

#atencao[
  O caso mostra três pontos. Primeiro, o custo de capital é do #emph[projeto], estimado pelo risco do negócio (comparáveis) e pela estrutura-alvo, e não o da empresa que o executa (Capítulo 7). Segundo, o VPL positivo de 307,9 convive com 30% de probabilidade de VPL negativo e com ponto de equilíbrio 11,7% abaixo do cenário base: a decisão depende da tolerância a risco e da possibilidade de proteção ou de espera (Capítulo 6). Terceiro, a opção de esperar vale menos do que a intuição sugere quando a espera custa fluxos, e a conta é a que deve decidir.
]

=== 15.3 Caso 3 --- Ômega Logística adquire a Delta Serviços

#strong[Situação.] A Ômega Logística (300 milhões de ações a R\$ 20, valor de mercado de R\$ 6.000, lucro líquido de 480, EBITDA de 1.100 e dívida líquida de 1.500) quer adquirir a Delta Serviços (valor de mercado de 1.200, lucro líquido de 100, EBITDA de 220 e dívida líquida de 300). Estima sinergias de custos com valor presente de 350. O contrato de dívida da Ômega limita a dívida líquida sobre EBITDA a 3,0. A Delta pede um prêmio de 25% sobre seu valor de mercado.

#strong[Questões.]
+ Qual o preço máximo que a Ômega pode pagar e o prêmio máximo? Qual o VPL da aquisição com prêmio de 25% e com prêmio de 40%?
+ Pagando 1.500 em ações da Ômega ao preço de R\$ 20, calcule o número de ações emitidas, o LPA antes e depois, o preço da empresa combinada e a divisão do ganho entre os dois grupos de acionistas.
+ Pagando 1.500 em caixa, financiado com dívida a 13%, calcule o LPA após a operação e a dívida líquida sobre EBITDA pró-forma, com e sem sinergias de EBITDA de 60.
+ Qual forma de pagamento a Ômega deve preferir? Que informações adicionais seriam necessárias para decidir?

#strong[Solução comentada.]

#strong[1. Preço e VPL.] O preço máximo é o valor de mercado do alvo mais as sinergias, $1.200 + 350 = 1.550$ (prêmio de 29,2%). Com prêmio de 25% (preço de 1.500), o VPL do adquirente é $350 - 300 = +50$; com 40% (preço de 1.680), $350 - 480 = -130$. Nos dois casos, o ganho do alvo é o prêmio (300 ou 480). Pagar além de 1.550 transfere ao alvo mais do que as sinergias que a Ômega pode criar.

#strong[2. Pagamento em ações.] Emitem-se $1.500/20 = 75$ milhões de ações, que passam a ser 20% do capital combinado (de 375 milhões). O LPA cai de $480/300 = "R$ 1,600"$ para $(480 + 100)/375 = "R$ 1,547"$, uma diluição de 3,3%: a Ômega paga 15 vezes o lucro da Delta (1.500/100), mais que seu próprio P/L de 12,5. O valor combinado é $6.000 + 1.200 + 350 = 7.550$, e o preço por ação, $7.550/375 = "R$ 20,13"$. Os acionistas da Delta ganham $75 times "20,13" - 1.200 = +310$ e os da Ômega, $300 times "20,13" - 6.000 = +40$ (soma de 350). Com ações, os acionistas da Delta dividem o risco das sinergias, e o ganho da Ômega (40) é menor que o do pagamento em caixa (50).

#strong[3. Pagamento em caixa.] O lucro após os juros adicionais é $580 - 1.500 times "0,13" times "0,66" = "451,3"$, e o LPA, $"451,3"/300 = "R$ 1,504"$: diluição de 6,0%, maior que na troca de ações, porque o custo da dívida após impostos (8,6%) supera o rendimento do lucro da Delta sobre o preço (100/1.500 = 6,7%). A dívida líquida pró-forma é $1.500 + 300 + 1.500 = 3.300$, e o EBITDA, $1.100 + 220 = 1.320$: razão de 2,50. Com sinergias de EBITDA de 60, 2,39; com a troca de ações, 1,36 (sem nova dívida). O pagamento em caixa deixa folga de 0,5 vez em relação ao covenant de 3,0, que se esgota se o EBITDA combinado cair cerca de 17% (3.300/3,0 = 1.100).

#strong[4. Decisão.] Em valor, o caixa é ligeiramente melhor para a Ômega (VPL de 50 contra 40) e deixa com a Ômega todo o risco de integração; em LPA, é pior (diluição de 6,0% contra 3,3%) e consome a folga do covenant, o que limita a flexibilidade para outros investimentos e agrava o risco em recessão (Capítulos 8 e 14). A escolha depende da confiança nas sinergias (o pagamento em ações reparte o risco), do custo e da disponibilidade da dívida, do preço das ações da Ômega (emitir ações quando estão baratas é caro) e da capacidade de integração. Seria preciso conhecer, ainda, a origem e o prazo das sinergias, os custos de integração (ausentes do cálculo), o efeito da transação sobre a classificação de risco, as exigências regulatórias (como a notificação de concentração; Capítulo 13) e a reação de clientes e fornecedores.

#atencao[
  O LPA não mede valor: a mesma aquisição, com o mesmo VPL, produz diluições diferentes conforme a forma de pagamento (Capítulo 13). O limite do covenant, e não o LPA, costuma ser a restrição que decide uma aquisição paga em caixa.
]

=== 15.4 Caso 4 --- Épsilon Embalagens: liquidar ou reorganizar?

#strong[Situação.] A Épsilon Embalagens S.A. tem receita de R\$ 1.020, EBITDA de 130 (depreciação de 60 e EBIT de 70) e ativo total de 1.200. Sua dívida financeira é de 850 (banco A, com garantia real, 400; banco B, 250; debêntures, 200), com despesas financeiras de 140, e o caixa é de 50. Deve ainda 40 a empregados, 60 em tributos e 150 a fornecedores (120 a vinte fornecedores de médio porte e 30 a dez microempresas e empresas de pequeno porte). O passivo soma, portanto, 1.100: 40 trabalhistas, 400 com garantia real, 60 tributários e 600 quirografários. Os tributos não se submetem à recuperação judicial, de modo que os créditos com direito a voto são de 1.040.

O valor da empresa em continuidade é estimado em 900; liquidada, rende 480, dos quais 300 correspondem ao bem dado em garantia ao banco A (vendido em condições de liquidação, embora avaliado em 400 para fins de votação). Um projeto de modernização exigiria 100 de capital novo e elevaria o valor da continuidade para 1.050 (valor presente de 150 para um desembolso de 100). Os acionistas não têm recursos para aportar.

#strong[Questões.]
+ Faça o diagnóstico: cobertura de juros, dívida líquida sobre EBITDA e Z de Altman (com $X_1 = "0,03"$, $X_2 = "0,02"$, $X_3 = "EBIT" \/ "ativo"$, $X_4 = "0,20"$ e $X_5 = "receita" \/ "ativo"$). A empresa tem problema de liquidez ou de insolvência estrutural?
+ Calcule o pagamento a cada credor na liquidação (art. 83 da Lei 11.101/2005), supondo que os tributos sejam pagos antes dos quirografários.
+ Calcule o pagamento aos quirografários numa reorganização que paga integralmente as classes I e II, os tributos e a classe IV, primeiro sem o projeto e depois com ele, financiado por um credor novo com prioridade de pagamento (financiamento durante a recuperação, art. 69-A). Refaça o cálculo se o financiador cobrar 20 de juros e prêmio. Por que os acionistas não fazem o aporte?
+ O plano paga integralmente as classes I, II e IV, mas em prazos mais longos que os contratados. Na assembleia, votaram a favor: 36 dos 40 de créditos trabalhistas (maioria dos credores); o banco A (400); na classe III (570, com 22 credores), as debêntures (200) e 14 dos 20 fornecedores médios (84 em valor), contra o banco B (250) e 6 fornecedores; na classe IV, 24 dos 30 (7 dos 10 credores). O plano é aprovado nos termos do art. 45? Se não, pode ser concedido por aprovação forçada? E um plano de recuperação extrajudicial, assinado pelos mesmos credores da classe III, seria homologável?
+ Que cláusula do plano, se existisse, impediria a aprovação forçada? Qual o papel do banco B e que alternativas ele teria?

#strong[Solução comentada.]

#strong[1. Diagnóstico.] A cobertura de juros é de $70 \/ 140 = "0,5"$ pelo EBIT e de $130 \/ 140 = "0,93"$ pelo EBITDA: a operação não paga os juros. A dívida líquida é de $850 - 50 = 800$, ou 6,15 vezes o EBITDA. O Z de Altman é $"1,2" times "0,03" + "1,4" times "0,02" + "3,3" times "0,0583" + "0,6" times "0,20" + "1,0" times "0,85" = "1,23"$, na zona de perigo (abaixo de 1,81). Quanto à natureza da crise: o valor de continuidade (900) é menor que as dívidas (1.100), e a empresa é insolvente por estoque; mas é viável, pois vale 900 em continuidade contra 480 em liquidação. Não basta renegociar prazos, porque o fluxo do negócio não sustenta a dívida atual: é preciso reduzir dívidas.

#strong[2. Liquidação.] Dos 480, pagam-se: trabalhistas, 40 (100%); garantia real, 300 (o que se arrecada com o bem; os 100 restantes do banco A viram quirografários); tributos, 60. Restam $480 - 40 - 300 - 60 = 80$ para quirografários, que somam $600 + 100 = 700$: pagam-se 11,43% de cada crédito. O banco B recebe 28,6; as debêntures, 22,9; os fornecedores médios, 13,7; as microempresas, 3,4; e o banco A recebe, no total, $300 + 100 times "0,1143" = "311,4"$. Os quirografários perdem quase 89%.

#strong[3. Reorganização e financiamento.] Sem o projeto, o valor de 900 paga 40 aos trabalhistas, 400 ao banco A, 60 de tributos (tratados fora do plano, pela legislação própria) e 30 à classe IV, restando 370 para os 570 da classe III: 64,9%. Com o projeto e um financiamento de 100 pago com prioridade (extraconcursal, art. 84, I-B), o valor sobe a 1.050, e, descontados os 100, sobram 450 para as classes III e IV, ou 420 para a III: #strong[73,7%] do crédito (75% dos quirografários, contando a IV). Se o financiador cobrar 20, a sobra cai a 400 (70,2%): o projeto ainda compensa, pois a recuperação da classe III seria de 64,9% sem ele. Os acionistas não aportam porque o capital próprio vale zero: o valor da empresa (900 sem o projeto, ou 950, descontado o financiamento, com ele) é menor que a dívida de 1.100, e todo o ganho do projeto iria para os credores (o conflito de subinvestimento, Capítulo 14). Só um terceiro, com prioridade, financia o projeto. Em qualquer dos casos, o ganho da reorganização sobre a liquidação é grande (420 sem o projeto, 470 com ele), e a questão é só como dividi-lo.

#strong[4. Votação.] Todas as classes votam, porque o plano altera as condições de pagamento de todas; se mantivesse intactos os créditos de uma delas, seus credores não votariam (art. 45, §3º). Pelo art. 45: a classe I aprova (maioria dos credores presentes); a classe II, com o banco A pago integralmente, aprova; a classe IV aprova (7 de 10 credores, 80% do valor); a classe III #emph[não] aprova, porque, embora tenha a maioria dos credores (15 de 22, ou 68,2%), os votos favoráveis representam $(200 + 84) \/ 570 = "49,8%"$ do valor, que não é #emph[mais] da metade. Como todas as classes devem aprovar, o plano não passa no art. 45. No #emph[cram down] (art. 58, §1º): (I) o valor favorável é $36 + 400 + 284 + 24 = 744$ de um total de 1.040 presentes (71,5%, mais da metade); (II) três das quatro classes aprovaram; (III) na classe que rejeitou, mais de um terço dos credores é favorável, tanto por valor (49,8%) como por número (68,2%). Se o plano não discriminar credores da classe III (§2º), o juiz pode conceder a recuperação. A recuperação extrajudicial não seria homologável só com a adesão desses credores: é preciso mais da metade dos créditos da espécie abrangida (art. 163), e os 49,8% não bastam. Mas, como superam um terço, permitiriam apresentar o pedido e buscar em 90 dias a adesão que falta, de pouco mais de 1 em valor (art. 163, §7º), por exemplo de um dos seis fornecedores contrários.

#strong[5. O papel do banco B.] O que impediria a aprovação forçada seria o tratamento diferenciado na classe III (art. 58, §2º): se o plano pagasse ao banco B 80% do crédito e aos demais credores da classe, 73,7%, a recuperação não poderia ser concedida por esse caminho. Fora disso, o banco B tem poder de bloqueio apenas na classe III, e sua posição é fraca: receberia 11,4% na liquidação e 73,7% no plano. Sua alternativa formal seria propor um plano alternativo dos credores (art. 56), mas este só vai a votação com apoio escrito de mais de 25% dos créditos totais sujeitos à recuperação (1.040, já que os tributos ficam de fora; os 250 do banco B são 24,0%) ou de mais de 35% dos créditos dos presentes à assembleia, e não pode impor à devedora sacrifício maior que o da liquidação. Sozinho, ele não chega ao limite. A negociação antecipada, antes do voto, é o caminho de menor custo para todos.

#atencao[
  O caso reúne as ideias do Capítulo 14: o valor de continuidade supera o de liquidação, e a lei fornece o mecanismo (voto por classes e aprovação forçada) para que a decisão da maioria vincule a minoria. O dissidente de uma classe só bloqueia o plano se a aprovação forçada falhar, e a falha vem, em regra, de uma cláusula de tratamento diferenciado ou de falta de apoio nas outras classes. Os números mostram, ainda, por que o financiamento com prioridade é valioso: ele resolve o subinvestimento sem exigir dos acionistas, que estão fora do dinheiro, um aporte que não fariam.
]

=== 15.5 O que os casos têm em comum

Os quatro casos ligam o diagnóstico ao valor. No primeiro, uma empresa lucrativa chega ao limite de endividamento porque o crescimento consome caixa; no segundo, um projeto de VPL positivo exige que se meça o risco e se avalie o que se ganha ao esperar; no terceiro, o preço e a forma de pagamento definem quem fica com as sinergias e quanto de folga financeira sobra; no quarto, a lei de insolvência transforma a comparação entre continuidade e liquidação em um processo de votação, em que o valor criado pela reorganização é dividido entre credores com direitos distintos. Em todos, o critério correto é o valor, mas as restrições práticas (covenants, caixa, prazos, risco) são o que torna a decisão difícil. Uma boa análise de caso combina números verificáveis com a discussão do que eles deixam de fora.

=== 15.6 Exercícios de revisão

Os exercícios a seguir combinam capítulos diferentes; os números estão em R\$ milhões, com alíquota de 34%, e as respostas estão no Apêndice C.

#exercicios[
  + (Capítulos 3 e 4.) Uma empresa tem receita de 800, ativo de 640, passivos espontâneos de 120 (ativo e passivos espontâneos proporcionais às vendas), patrimônio líquido de 300, margem líquida de 9% e payout de 40%. Calcule a necessidade de financiamento externo para crescer 15%, o ROE e a taxa de crescimento sustentável. O crescimento de 15% está acima ou abaixo da sustentável? O que isso diz sobre o endividamento?
  + (Capítulos 5 a 7.) Um projeto exige investimento de 500 e gera fluxo livre de 160 por ano durante cinco anos. Uma empresa comparável tem beta de 1,2 com $D \/ E = "0,5"$; a empresa-alvo usará $D \/ E = "0,25"$. A taxa livre de risco é de 9%, o prêmio de risco de mercado, de 6%, e o custo da dívida, de 11%. Calcule o WACC, o VPL e a TIR, o fluxo anual de equilíbrio e a margem de segurança.
  + (Capítulo 8.) Uma empresa sem dívida vale 4.000, com $r_0 = "14%"$. Emite dívida perpétua de 1.500 a 10%. Calcule o valor da empresa com dívida, o valor do capital próprio, $r_E$ e o WACC. Se os custos esperados de dificuldades têm valor presente de 150, qual o valor pelo APV?
  + (Capítulo 10.) Uma empresa com 100 milhões de ações a R\$ 20 faz oferta com direitos de uma ação nova para cada quatro antigas, a R\$ 16. Calcule o capital levantado, o preço teórico ex-direitos e o valor de cada direito.
  + (Capítulo 11.) A empresa vende 3.650 por ano, e o custo de capital é de 16%. Avalia (a) conceder desconto de "2/10, net 30" e (b) reduzir o prazo médio de recebimento em 12 dias por cobrança mais rigorosa. Calcule o custo efetivo anual de (a) e o caixa liberado e a economia financeira anual de (b). Qual alternativa é mais barata?
  + (Capítulo 12.) Uma exportadora espera receber US\$ 8 milhões em seis meses; o câmbio à vista é de R\$ 5,10, os juros são de 12% ao ano no Brasil e 4% nos Estados Unidos. Calcule o termo de seis meses e o resultado do hedge, em R\$ milhões, se o câmbio no vencimento for de 4,70, 5,10 ou 5,60.
  + (Capítulo 13.) A adquirente tem lucro líquido de 700 e 350 milhões de ações a R\$ 28. A alvo tem lucro líquido de 120 e valor de mercado de 1.100, e é comprada por 1.500, paga em ações da adquirente. As sinergias valem 150. Calcule o LPA antes e depois, o VPL da operação e o preço máximo. Refaça o LPA com pagamento em caixa financiado a 12%. O que a comparação ensina?
  + (Capítulo 14.) Uma empresa liquidada rende 300. Deve 20 em créditos trabalhistas, 180 a um banco com garantia real sobre bem que rende 150, 30 em tributos e 250 a quirografários. Calcule o pagamento a cada classe e o percentual recebido pelos quirografários.
  + (Capítulos 3 e 14.) Calcule o Z de Altman (coeficientes do Capítulo 14) com $X_1 = "0,10"$, $X_2 = "0,05"$, $X_3 = "0,06"$, $X_4 = "0,80"$ e $X_5 = "0,70"$, classifique e explique por que o resultado não basta para decidir uma reestruturação.
  + (Capítulos 8 e 10.) Dívida líquida de 1.500, EBITDA de 600 e covenant de dívida líquida sobre EBITDA no máximo de 3,0. Calcule a razão atual, a queda tolerável do EBITDA e a dívida adicional possível com EBITDA constante.
  + (Capítulos 3 e 7.) NOPAT de 240, capital investido de 2.000 e WACC de 14%. Calcule ROIC e EVA. Se a empresa crescer 20% em capital investido com o mesmo ROIC, qual o efeito sobre o EVA? O crescimento cria valor?
  + (Capítulos 9 e 13.) A diretoria propõe, em um mesmo ano, recomprar ações com dívida e comprar uma concorrente paga em ações da empresa. Para cada proposta, indique o efeito esperado sobre o LPA, o valor e o risco, e diga quando LPA e valor divergem.
  + (Todos os capítulos.) Mostre, com um exemplo numérico à sua escolha, como um erro em uma etapa (usar o WACC da empresa em vez do custo do projeto, ou ignorar o capital de giro nos fluxos) contamina a decisão final, e como o erro seria detectado.
]

== Capítulo 16 --- Casos internacionais
#objetivos[
  - Ler casos reais de empresas de outros países com as ferramentas dos Capítulos 1 a 14, separando fatos documentados de interpretação.
  - Relacionar a oferta pública da Saudi Aramco à subprecificação, à fixação do preço e ao tamanho do lote suplementar.
  - Avaliar uma aquisição grande (Daimler e Chrysler) pelo critério de sinergias contra prêmio e pelas evidências de agência e de #emph[hubris].
  - Analisar o fracasso de uma aquisição alavancada (Toys "R" Us) e as regras regulatórias de endividamento da China (as "três linhas vermelhas" e a Evergrande).
  - Ligar a política de distribuição da Apple em 2012 aos modelos do Capítulo 9.
]

Os casos deste capítulo são de empresas reais. Cada um traz uma seção de #strong[fatos documentados], limitada ao que foi confirmado em fontes públicas consultadas em dezembro de 2026 (listadas ao final do capítulo), e uma de #strong[análise], em que as ferramentas dos capítulos anteriores são aplicadas aos fatos. Quando uma conta exige números que as fontes não trazem, o texto diz que são #emph[hipotéticos]. As fontes são, em sua maioria, imprensa econômica e comunicados das empresas; os valores, convertidos de várias moedas e divulgados em momentos diferentes, podem divergir levemente entre fontes, e, nesses casos, o texto indica a divergência. Os casos ilustram decisões; não são juízo sobre as pessoas ou as empresas.

=== 16.1 Saudi Aramco: a maior oferta pública de ações da história (Capítulo 10)

#strong[Fatos documentados.] Em dezembro de 2019, a petroleira estatal saudita Saudi Aramco precificou sua oferta pública inicial a 32 riais por ação (cerca de US\$ 8,53), com 3 bilhões de ações no lote base, o que levantou US\$ 25,6 bilhões e atribuiu à empresa um valor de cerca de US\$ 1,7 trilhão. As ofertas de compra somaram US\$ 119 bilhões, 465% do lote base, segundo o comunicado de preço final da empresa. A opção de lote suplementar (#emph[greenshoe]) de 450 milhões de ações, ao mesmo preço, elevou o total a US\$ 29,4 bilhões. Na estreia na bolsa saudita, as ações abriram com alta de 10%, o limite diário de variação, a 35,2 riais. Não foi possível confirmar nas fontes consultadas o preço de fechamento do primeiro dia.

#strong[Questões.]
+ Qual a demanda em múltiplos da oferta base, e o que ela sugere sobre o preço?
+ Estime a riqueza deixada na mesa (subprecificação) usando a abertura a 35,2 riais.
+ Que fração aproximada do capital foi ofertada?
+ Que fatores (Capítulo 10) tornam o custo de uma oferta como essa diferente do de um #emph[follow-on] de uma empresa média?

#strong[Análise.] (1) A demanda de 119 sobre 25,6 é de 4,65 vezes a oferta base: o livro de ofertas estava muito acima do lote, o que sugere que o preço poderia ter sido fixado mais alto. (2) Se o lote base fosse negociado a 35,2 riais, o ganho dos compradores sobre os 32 riais seria de $3.000 times ("35,2" - 32) = 9.600$ milhões de riais, ou cerca de US\$ 2,56 bilhões, isto é, 10% do valor captado; esse é o valor, em ordem de grandeza, da #emph[subprecificação] aparente do primeiro dia (o preço de fechamento não foi confirmado). Para uma emissão de 25,6 bilhões, são 2,6 bilhões que o vendedor deixa para os investidores, bem acima das comissões, que em ofertas desse tamanho costumam ser uma fração de um ponto percentual a poucos pontos. (3) Pelo valor de US\$ 1,7 trilhão e preço de US\$ 8,53, o capital implícito é de cerca de 200 bilhões de ações, e os 3 bilhões ofertados correspondem a cerca de 1,5%. Foi uma oferta #emph[secundária]: quem vendeu foi o Estado saudita (o comunicado da empresa informa que a oferta seria composta só de ações já existentes), que manteve o controle, e os recursos foram para ele (segundo a imprensa, para o fundo soberano), não para a empresa. Não houve, portanto, diluição nem captação para investimentos da Aramco. (4) Os fatores do Capítulo 10 a considerar são: o objetivo do vendedor (que, como controlador, também decide a divulgação e o calendário; Capítulo 1), a #emph[greenshoe], que dá ao coordenador um instrumento para sustentar o preço, e a relação entre o tamanho da demanda e a escolha do preço. Os fatos documentados não bastam para dizer qual desses fatores pesou mais na fixação dos 32 riais. A lição é a do Capítulo 10: o custo de uma oferta não é só a comissão, mas também a diferença entre o valor que o mercado atribui e o preço recebido, custo que aqui recaiu sobre o acionista vendedor.

=== 16.2 Daimler e Chrysler: sinergias que não vieram (Capítulo 13)

#strong[Fatos documentados.] Em 1998, a alemã Daimler-Benz e a americana Chrysler anunciaram a fusão que criou a DaimlerChrysler; as fontes divulgam valores de US\$ 36 bilhões (a maioria) e de US\$ 33 bilhões. Em maio de 2007, a DaimlerChrysler concordou em transferir 80,1% da Chrysler ao fundo Cerberus por US\$ 7,4 bilhões, mantendo 19,9% da nova empresa; a transação foi descrita pela imprensa como uma operação em que a Daimler, na prática, pagava para se desfazer do negócio. O fechamento ocorreu em agosto de 2007.

#strong[Questões.]
+ Aplique o critério $"VPL"_A = S - "prêmio"$ (Capítulo 13). Que valor de $S$ justificaria o prêmio que a operação de 1998 implicava, e por que isso é difícil de estimar com os fatos acima?
+ O que os dois números (US\$ 36 e 7,4 bilhões) dizem e não dizem sobre a criação de valor?
+ Que mecanismos de agência (Capítulo 1 e 13) a literatura associa a fusões desse tipo?

#strong[Análise.] (1) A operação só cria valor para o adquirente se o valor presente das sinergias superar o prêmio pago sobre o valor de mercado do alvo (Capítulo 13). O valor de US\$ 36 bilhões é o preço total da combinação, mas não se separa, nos fatos documentados, o prêmio sobre o valor de mercado da Chrysler antes do anúncio; sem esse número, não se pode dizer qual $S$ era necessário. O que se pode estimar é a ordem de grandeza: com um prêmio #emph[hipotético] de 25%, a Chrysler valeria 28,8 bilhões antes do anúncio ($36 / "1,25"$) e o prêmio seria de 7,2 bilhões de dólares, que as sinergias teriam de superar em valor presente. É muito para montadoras de mercados e plataformas diferentes. (2) Comparar US\$ 36 bilhões com US\$ 7,4 bilhões não é comparação de iguais: o primeiro é o valor da combinação em 1998; o segundo é o valor da transferência de 80,1% em 2007, em uma estrutura em que, segundo a imprensa, a Daimler pagava para sair, em outro ciclo do setor. O que os números mostram é que, em nove anos, a Daimler abandonou a operação por muito menos do que o valor atribuído à combinação, o que é compatível com a evidência de que as sinergias esperadas não se materializaram em valor suficiente. (3) A literatura citada no Capítulo 13 (Roll, 1986; Jensen e Ruback, 1983; Andrade, Mitchell e Stafford, 2001) aponta a #emph[hubris], o crescimento pelo crescimento e a tendência a pagar prêmios altos; o caso é frequentemente citado como exemplo, mas os fatos documentados aqui não bastam para atribuir a perda a uma causa única.

=== 16.3 Toys "R" Us: o peso da dívida de uma aquisição alavancada (Capítulos 8, 13 e 14)

#strong[Fatos documentados.] Em 2005, um consórcio de Bain Capital, KKR e Vornado Realty Trust comprou a Toys "R" Us por US\$ 26,75 por ação, o que representava uma transação de cerca de US\$ 6,6 bilhões, mais a dívida assumida; a imprensa especializada descreve o pacote como uma aquisição alavancada de US\$ 7,5 bilhões. Os documentos da operação indicavam compromissos de financiamento de dívida de cerca de US\$ 6,2 bilhões (incluindo uma linha-ponte de US\$ 2 bilhões), uma contribuição de capital próprio dos patrocinadores de cerca de US\$ 1,2 bilhão e dívida total de cerca de US\$ 6 bilhões após o fechamento. Em 18 de setembro de 2017, a empresa pediu recuperação judicial nos Estados Unidos (Chapter 11), com cerca de US\$ 5 bilhões de dívida de longo prazo; as fontes registraram que os três investidores perderiam todo o capital aplicado. A imprensa cita despesas de juros da ordem de US\$ 400 milhões por ano.

#strong[Questões.]
+ Estime a participação do capital próprio no financiamento e o múltiplo da operação sobre os recursos próprios.
+ Se os juros anuais são de 400 e o covenant típico exige cobertura de juros pelo EBITDA de pelo menos 2, qual o EBITDA mínimo? Compare com uma margem EBITDA hipotética de 7% sobre uma receita de 11.000.
+ O que explica, em termos de teoria, que a dívida seja um fator relevante, mas não a única causa?

#strong[Análise.] (1) Com US\$ 1,2 bilhão de capital próprio em um financiamento total de cerca de US\$ 7,5 bilhões, a participação do capital próprio era de cerca de 16%, e a dívida, de 84%, ou 6,25 dólares de ativos para cada dólar próprio: uma alavancagem muito acima da que a teoria do trade-off (Capítulo 8) considera sustentável para um varejista de ativos tangíveis, mas expostos a ciclos de consumo e a concorrência. Cada 1% de queda do valor da empresa elimina 6% do capital próprio, o que torna o investimento muito sensível a erros. (2) Com juros de 400 e cobertura mínima de 2, o EBITDA mínimo é de 800 por ano. Com receita hipotética de 11.000 e margem EBITDA hipotética de 7%, o EBITDA seria de 770, abaixo do mínimo: pequenas variações de margem decidem se o covenant é cumprido. O exemplo é #emph[hipotético]: as fontes consultadas não trazem o EBITDA da empresa, e o objetivo é mostrar a mecânica. (3) A dívida elevada reduz a folga de caixa para reinvestir (lojas, comércio eletrônico) em um setor que passava por mudanças estruturais; é o problema de subinvestimento do Capítulo 8, agravado pelos juros, e as fontes divergem sobre o peso relativo de dívida e concorrência (varejo online e grandes redes). O caso ilustra o risco central do Capítulo 13: a LBO funciona se o fluxo de caixa suporta o serviço da dívida em cenários adversos e o setor não muda; quando essas condições falham, a dívida converte uma queda de receita em crise, e o capital próprio dos patrocinadores, que tem prioridade mais baixa, é o primeiro a ser eliminado (Capítulo 14).

=== 16.4 Apple (2012): a volta dos dividendos em uma empresa com muito caixa (Capítulo 9)

#strong[Fatos documentados.] Em 19 de março de 2012, a Apple, que não pagava dividendos desde 1995, anunciou que passaria a pagar dividendo trimestral de US\$ 2,65 por ação, a partir do quarto trimestre fiscal de 2012 (início em julho de 2012), e que seu conselho autorizou um programa de recompra de ações de US\$ 10 bilhões, a começar no ano fiscal de 2013. A empresa disse que esperava usar cerca de US\$ 45 bilhões ao longo de três anos em dividendos, recompras e pagamentos de impostos relacionados a ações de empregados, e apresentou a recompra como destinada, principalmente, a compensar a diluição causada por planos de ações para empregados. O comunicado original da empresa não pôde ser lido diretamente neste trabalho (o servidor da Apple não era acessível); os números acima vêm de resumos do comunicado em resultados de busca.

#strong[Questões.]
+ Por que uma empresa com muito caixa e boas oportunidades de investimento pode, ainda assim, iniciar uma distribuição? Relacione com os Capítulos 1 e 9.
+ Dividendos de US\$ 2,65 por trimestre e US\$ 10 bilhões de recompra são equivalentes em valor, em mercados perfeitos? O que os distingue na prática?
+ O que a frase "compensar a diluição" significa para a recompra, em termos de LPA?

#strong[Análise.] (1) Pelo argumento do fluxo de caixa livre (Jensen, 1986; Capítulo 1), uma empresa que acumula caixa acima do que precisa para projetos de VPL positivo cria o risco de que a diretoria o use mal; a distribuição, em especial a recorrente, é um compromisso crível (Capítulo 9), e a decisão também sinaliza confiança na geração futura de caixa (Miller e Rock, 1985). (2) Em mercados perfeitos, a política de distribuição não altera o valor (Modigliani e Miller, 1961); na prática, diferem na flexibilidade (a recompra pode ser suspensa sem o custo de sinal de um corte de dividendo), no tratamento tributário (cada país tributa o dividendo e o ganho de capital de maneira própria) e nos incentivos (remuneração atrelada ao LPA favorece recompras). A escolha da Apple de combinar uma distribuição recorrente com uma recompra de montante menor é compatível com essa divisão: um dividendo estável e uma recompra flexível. (3) Quando a empresa emite ações a empregados, o número de ações cresce, e o LPA cai, ceteris paribus; a recompra reduz o número de ações e neutraliza o efeito. Pelo exemplo do Capítulo 9, o LPA sobe sem que haja criação de valor: a recompra aqui devolve o LPA ao nível anterior à diluição. O caso é útil para discutir o ponto do Capítulo 9: a política de distribuição é uma escolha sobre o que fazer com o caixa que sobra, depois de esgotados os projetos de VPL positivo.

=== 16.5 Evergrande e as "três linhas vermelhas" (Capítulos 8, 10 e 14)

#strong[Fatos documentados.] Em agosto de 2020, o governo chinês introduziu limites de endividamento para as incorporadoras imobiliárias, conhecidos como as #emph[três linhas vermelhas]: passivo sobre ativo abaixo de 70% (excluídos os adiantamentos de clientes), dívida líquida sobre patrimônio líquido de no máximo 100% e caixa pelo menos igual à dívida de curto prazo (razão mínima de 1). Segundo as fontes, a incorporadora Evergrande, uma das maiores do país, ultrapassava as três linhas, com passivos de cerca de 2 trilhões de renminbi (cerca de US\$ 300 bilhões). Em 23 de setembro de 2021, deixou de pagar no vencimento um cupom de US\$ 83,5 milhões a credores estrangeiros, que acabou pago em outubro, no fim da carência de 30 dias. Outros cupons, vencidos em 6 de novembro, não foram pagos nem no fim da carência, em 6 de dezembro, e em 9 de dezembro a agência Fitch rebaixou a empresa a #emph[restricted default].

#strong[Questões.] Uma incorporadora hipotética tem ativos de 1.000, passivos de 800 (dos quais 450 de dívida financeira, sendo 160 de curto prazo), caixa de 80 e patrimônio líquido de 200. (a) Quais das três linhas ela cumpre? (b) Se vender ativos pelo valor contábil e usar todo o produto para amortizar dívida, qual o valor mínimo de venda para cumprir cada linha e todas ao mesmo tempo? (c) Qual a relação com covenants (Capítulos 8 e 10) e com a distinção liquidez e insolvência (Capítulo 14)?

#strong[Análise.] (a) Passivo sobre ativo: $800 \/ 1.000 = 80%$ (acima de 70%); dívida líquida sobre PL: $(450 - 80) \/ 200 = 185%$ (acima de 100%); caixa sobre dívida de curto prazo: $80 \/ 160 = "0,5"$ (abaixo de 1). Descumpre as três. (b) Com venda de $X$ pelo valor contábil: o passivo sobre ativo passa a $(800 - X) \/ (1.000 - X) <= "0,7"$, ou $X >= "333,3"$; a dívida líquida sobre PL, $(450 - X - 80) \/ 200 <= 1$, exige $X >= 170$; e a razão de caixa, se o produto amortiza primeiro a dívida de curto prazo, $80 \/ (160 - X) >= 1$, exige $X >= 80$. A restrição mais forte é a primeira: é preciso vender pelo menos 333,3 de ativos (um terço dos ativos) e usar tudo para pagar passivos. Os números são #emph[hipotéticos]. (c) As linhas funcionam como covenants impostos por um regulador, com duas diferenças: não podem ser renegociadas com os credores, e a sanção não é antecipar o vencimento da dívida, mas limitar o quanto ela pode crescer, o que fecha a porta do refinanciamento justamente para quem mais depende dele. Elas mostram o ponto do Capítulo 14: uma empresa pode ser solvente em estoque (ativos acima dos passivos) e, ainda assim, não conseguir pagar o que vence, se os ativos (aqui, imóveis em construção) são difíceis de vender depressa e a venda forçada derruba os preços; o problema deixa de ser de liquidez e passa a ser de valor, porque a venda forçada reduz o valor dos ativos que restam.

=== 16.6 O que os casos têm em comum

Nos cinco casos, a decisão financeira é entendida pelos incentivos de quem decide: o vendedor que fixa o preço da oferta (Aramco), os gestores que pagam um prêmio por crescimento (Daimler e Chrysler), os patrocinadores que usam alavancagem de 84% (Toys "R" Us), a diretoria que devolve caixa em vez de reinvesti-lo (Apple) e o regulador que impõe limites quando o mercado não impõe (Evergrande). Também em todos, o resultado depende de números que só se conhecem depois (preço de fechamento, sinergias realizadas, EBITDA, valor de venda de ativos), e por isso a boa análise separa o que foi documentado do que é estimativa, como este capítulo procurou fazer.

#atencao[
  As fontes dos casos estão resumidas abaixo. Os números de operações de tamanho grande variam entre fontes (por exemplo, US\$ 33 ou 36 bilhões na fusão de 1998, e US\$ 6,6 ou 7,5 bilhões na aquisição da Toys "R" Us, conforme o que se inclui), e algumas informações, como o preço de fechamento da Aramco e o saldo de caixa da Apple em 2012, não foram confirmadas em fonte primária. Antes de usar os casos em um curso formal, confira os valores nos documentos originais (prospectos, formulários 8-K e 10-K, comunicados).
]

#strong[Fontes consultadas (dezembro de 2026).] Aramco: Bloomberg, "Saudi Aramco raises \$25.6 billion in world's biggest IPO" (5/12/2019); Fortune, "Saudi Aramco shares soar in debut" (11/12/2019); S&P Global (janeiro de 2020, sobre o lote suplementar); comunicados da Aramco de intenção de oferta e de preço final (novembro e dezembro de 2019), lidos no original, sobre o vendedor, o preço, a demanda e o lote suplementar; Carnegie Endowment (12/2019), sobre o destino dos recursos. Daimler e Chrysler: NPR, "DaimlerChrysler cuts deal to sell Chrysler Group" (14/5/2007); NBC News/Associated Press (maio e agosto de 2007). Toys "R" Us: documentos da empresa à SEC (Formulário 8-K de 2005); Euromoney, "Financing package of the year: Toys R Us \$7.5 billion LBO"; Bloomberg (19/9/2017); Fox Business e Fortune (2017 e 2018). Apple: comunicado de imprensa de 19/3/2012, conforme resumo em resultados de busca. Evergrande: CNBC (19/10/2021); Al Jazeera (22/10/2021) e Irish Times/Reuters (9/12/2021), sobre os cupons e o rebaixamento; Fortune (21/9/2021); Banco Central da Austrália (Statement on Monetary Policy, novembro de 2021); SCMP; Atlantic Council.
