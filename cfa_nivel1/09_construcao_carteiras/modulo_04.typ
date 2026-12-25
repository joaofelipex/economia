#import "../estilo.typ": *

== Módulo 4 --- Planejamento e construção de carteiras

#objetivos[
- Explicar para que serve uma política de investimento escrita e quais são seus componentes.
- Formular objetivos de risco e de retorno, absolutos e relativos, e calcular o retorno exigido por um cliente.
- Distinguir disposição e capacidade de assumir risco e resolver conflitos entre as duas.
- Traduzir restrições de liquidez, prazo, impostos, regulação e circunstâncias particulares em escolhas de ativos.
- Definir classes de ativos e montar alocações estratégicas e táticas, com orçamento de risco, núcleo e satélites e regra de rebalanceamento.
- Reconhecer as formas de incluir critérios ambientais, sociais e de governança e o que muda no mandato.
]

=== 4.1 Por que registrar a política por escrito

A declaração de política de investimento (#emph[investment policy statement], IPS) é o documento que descreve o cliente, o que ele pretende alcançar e as regras de administração do seu dinheiro. É o ponto de partida de toda carteira feita para alguém, e seu valor aparece em três situações.

Antes de investir, escrever obriga a decidir. Muitos clientes descobrem, ao tentar pôr no papel, que desejam ao mesmo tempo retorno alto, risco baixo e resgate imediato. A discussão torna os conflitos visíveis enquanto ainda podem ser resolvidos com calma.

Durante uma crise, o documento lembra o que foi combinado. Vender tudo depois de uma queda é uma decisão tentadora, e a IPS registra que quedas daquele tamanho já eram esperadas.

Na avaliação, a IPS fornece o critério. Um gestor só pode ser cobrado por objetivos acordados antes. Ela protege os dois lados: o cliente, contra estratégias inadequadas; o gestor, contra a cobrança por resultados que não prometeu. O documento também assegura continuidade quando há troca de gestor.

A IPS deve ser revisada em intervalos regulares, em geral uma vez por ano, e sempre que mudarem de forma relevante as circunstâncias do cliente. Uma mudança do mercado, sozinha, não é motivo para rever os *objetivos*, embora possa exigir ajuste de premissas.

=== 4.2 Componentes da IPS

Não existe formato obrigatório, mas documentos bem feitos contêm as mesmas partes.

#table(columns: (1.1fr, 2.4fr),
  table.header([Seção], [Conteúdo]),
  [Introdução (#emph[introduction])], [Quem é o cliente e qual é sua situação],
  [Finalidade (#emph[statement of purpose])], [Para que serve o documento],
  [Deveres e responsabilidades (#emph[duties and responsibilities])], [Obrigações do cliente, do gestor e do custodiante],
  [Procedimentos (#emph[procedures])], [Como manter a IPS atualizada e como tratar imprevistos],
  [Objetivos (#emph[investment objectives])], [Objetivos de retorno e de risco],
  [Restrições (#emph[investment constraints])], [Liquidez, prazo, impostos, regulação e circunstâncias particulares],
  [Diretrizes (#emph[investment guidelines])], [Como a política será executada: ativos permitidos e proibidos, uso de derivativos, limites de alavancagem],
  [Avaliação e revisão (#emph[evaluation and review])], [Índice de referência, frequência de relatórios e de revisões],
  [Anexos (#emph[appendices])], [Alocação estratégica, faixas permitidas e política de rebalanceamento],
)

A alocação e as regras de rebalanceamento costumam ficar nos anexos por um motivo prático: podem ser atualizadas sem reescrever o corpo do documento.

=== 4.3 Objetivos de risco e de retorno

==== Objetivos de risco

O objetivo de risco diz quanto pode dar errado. Ele pode ser *absoluto* (#emph[absolute risk objective]), formulado sem referência a um índice, ou *relativo* (#emph[relative risk objective]), formulado em comparação com um índice.

- Absoluto: “a probabilidade de perder mais de 10% em doze meses não deve passar de 5%”. Medidas usuais são desvio-padrão, variância e valor em risco (#emph[value at risk], VaR).
- Relativo: “o risco de acompanhamento em relação ao índice de ações não deve passar de 3% ao ano”. O risco de acompanhamento (#emph[tracking risk] ou #emph[tracking error]) é o desvio-padrão da diferença entre o retorno da carteira e o do índice.

Para instituições com obrigações definidas, o risco relevante é relativo aos passivos: um fundo de pensão pode ter carteira pouco volátil e ainda assim falhar se seus ativos não acompanharem o valor das aposentadorias prometidas.

#exemplo("testando um limite de perda")[
Uma cliente aceita no máximo 5% de probabilidade de perder mais de 10% em um ano. Suponha retornos aproximadamente normais. O retorno que deixa 5% da distribuição abaixo dele é $E(R) - "1,645" sigma$.

*Carteira A*, com retorno esperado de 7% e desvio-padrão de 11%: $7 - "1,645" times 11 = "−11,1%"$. Ultrapassa o limite de −10%.

*Carteira B*, com 6,2% e 9%: $"6,2" - "1,645" times 9 = "−8,6%"$. Está dentro do limite.

A carteira B é a mais adequada, embora renda menos na média. O objetivo de risco eliminou A antes de qualquer discussão sobre retorno.
]

==== Objetivos de retorno

O objetivo de retorno também pode ser absoluto (6% ao ano, ou inflação mais 3%) ou relativo (superar o índice em 1 ponto). Deve informar se é nominal ou real, antes ou depois de taxas e de impostos. Um cuidado é indispensável: distinguir o retorno *desejado* do retorno *exigido* (#emph[required return]). O exigido é o necessário para cumprir os compromissos do cliente.

Objetivos de risco e de retorno precisam ser compatíveis. Se o retorno exigido pede uma carteira mais arriscada do que o cliente tolera, a solução não é aumentar o risco em silêncio. É rever a meta: poupar mais, gastar menos ou adiar o objetivo.

#exemplo("retorno exigido por uma família")[
A família Prado tem \$2 milhões investidos e quer retirar \$70 mil por ano, já descontados os impostos, mantendo o poder de compra do patrimônio. A inflação esperada é de 3% e a alíquota sobre todos os rendimentos é de 20%.

+ Retorno real necessário depois de impostos: $"70.000" \/ "2.000.000" = "3,5%"$.
+ Retorno nominal depois de impostos: $"3,5" + 3 = "6,5%"$. A forma exata, $"1,035" times "1,03" - 1 = "6,6%"$, é quase igual.
+ Retorno nominal antes de impostos: $"6,5" \/ (1 - "0,20") = "8,1%"$.

Uma meta de 8,1% ao ano exige grande participação de ações. Se os Prado não suportam oscilações compatíveis com isso, reduzir a retirada para \$50 mil baixa o retorno exigido para $("2,5" + 3) \/ "0,8" = "6,9%"$.
]

=== 4.4 Tolerância a risco: capacidade e disposição

A tolerância a risco (#emph[risk tolerance]) tem dois lados que não devem ser confundidos.

*Capacidade* (#emph[ability] ou #emph[capacity to take risk]) é objetiva. Depende de fatos: patrimônio em relação às obrigações, horizonte, estabilidade da renda, possibilidade de adiar metas. Uma pessoa de 35 anos com emprego estável e boa poupança tem capacidade alta, porque teria tempo e renda para se recuperar de uma perda. Uma pessoa que precisará do dinheiro no ano que vem tem capacidade baixa.

*Disposição* (#emph[willingness to take risk]) é psicológica. Reflete personalidade, experiências e crenças. É avaliada com questionários, conversas e, sobretudo, pelo comportamento em perdas passadas.

#table(columns: (1fr, 1.6fr, 1.6fr),
  table.header([], [Capacidade baixa], [Capacidade alta]),
  [Disposição baixa], [Tolerância baixa], [Conflito: explicar ao cliente que ele pode assumir mais risco, mas *respeitar a tolerância menor*],
  [Disposição alta], [Conflito: prevalece a *capacidade*; o cliente não pode arcar com as perdas], [Tolerância alta],
)

A regra é a prudência: quando os dois lados divergem, vale o menor. Se a disposição excede a capacidade, assumir o risco poderia comprometer necessidades essenciais. Se a capacidade excede a disposição, uma carteira desconfortável tende a ser abandonada no pior momento. Nesse segundo caso cabe ao assessor educar, mas não empurrar.

#prova[Leia o caso procurando fatos e falas. Fatos (idade, patrimônio, dívidas, prazo) indicam capacidade. Falas e atitudes (“não durmo quando a bolsa cai”, “gosto de apostar em empresas novas”) indicam disposição. A resposta certa quase sempre é a menor das duas, e a alternativa que propõe a média é uma pegadinha.]

=== 4.5 Restrições de investimento

As restrições limitam as carteiras possíveis. São agrupadas em cinco categorias.

==== Liquidez

Liquidez (#emph[liquidity]) é a necessidade de transformar ativos em dinheiro para despesas previstas ou inesperadas. Quem comprará um imóvel em 18 meses deve separar esse valor em títulos curtos e de boa qualidade. A consequência é menos espaço para ativos ilíquidos e, muitas vezes, menos espaço para ativos voláteis: uma ação pode ser vendida em segundos, mas talvez a um preço muito ruim.

==== Horizonte de tempo

O horizonte (#emph[time horizon]) é o período até o uso do dinheiro. Pode ter várias etapas, por exemplo até a aposentadoria e durante ela. Prazos longos ampliam a capacidade de assumir risco e permitem ativos ilíquidos. Prazos curtos pedem títulos cujo vencimento coincida com a data da despesa.

==== Impostos

Situações tributárias (#emph[tax concerns]) mudam a carteira ideal. Quem paga imposto alto sobre juros e baixo sobre ganhos de capital pode preferir ações de crescimento a títulos. Instituições isentas não têm essa preferência e não devem pagar mais caro por títulos cuja vantagem é a isenção. Ativos com tributação elevada podem ser colocados em contas com imposto adiado.

==== Fatores legais e regulatórios

Fatores legais (#emph[legal and regulatory factors]) incluem limites a certas classes de ativos em fundos de pensão e seguradoras, bem como restrições de quem tem informação privilegiada, como diretores impedidos de negociar ações da própria empresa em determinados períodos.

==== Circunstâncias particulares

As circunstâncias particulares (#emph[unique circumstances]) abrangem o restante: convicções religiosas ou éticas, critérios ambientais e sociais, posição grande em ações do empregador, uma empresa familiar que já concentra risco em um setor. Um dono de fazendas, por exemplo, já está exposto a preços agrícolas e deveria evitar aumentar essa exposição na carteira financeira.

#exemplo("lendo um cliente de verdade")[
Otávio, 42 anos, é engenheiro em uma petroleira. Tem \$600 mil investidos, dos quais \$240 mil em ações da empregadora. Seu salário cobre as despesas com folga. Pretende se aposentar aos 62 anos e pagar a faculdade da filha em três anos, ao custo total de \$80 mil. Vendeu tudo na última queda da bolsa e se diz “traumatizado”.

*Capacidade:* alta, pelo prazo de 20 anos e pela renda com folga. *Disposição:* baixa, demonstrada pelo comportamento. *Tolerância:* prevalece a menor, de modo que a carteira deve ser moderada para conservadora, com educação gradual.

*Liquidez:* \$80 mil em títulos com vencimentos próximos das mensalidades. *Prazo:* dois horizontes, três anos para a faculdade e vinte para a aposentadoria. *Particularidade:* 40% do patrimônio em uma única ação do mesmo setor que paga o salário. Reduzir essa concentração é a recomendação mais urgente, respeitadas as regras internas de negociação da empresa. *Impostos:* vender as ações pode gerar ganho tributável, o que sugere redução em etapas.
]

#calculadora[
Metas com aportes são resolvidas com as teclas de valor do dinheiro no tempo. Quem tem \$200 mil, poupa \$20 mil no fim de cada ano e quer \$1 milhão em 18 anos usa: `18 [N]`, `200000 [+/-] [PV]`, `20000 [+/-] [PMT]`, `1000000 [FV]`, `[CPT] [I/Y]`. O resultado, 4,7% ao ano, é o retorno exigido. Valores que saem do bolso têm sinal contrário ao do valor recebido no fim.
]

=== 4.6 Classes de ativos e alocação estratégica

==== Como definir as classes

A alocação só funciona se as classes forem bem definidas. Uma boa divisão atende a três condições.

- *Homogeneidade interna.* Os ativos de uma classe têm características parecidas e correlação alta entre si.
- *Diferença entre classes.* As correlações entre classes são baixas. Se duas classes andam juntas, separá-las não acrescenta diversificação.
- *Exclusão mútua e abrangência.* Nenhum ativo pertence a duas classes, e o conjunto das classes cobre a maior parte do universo que o cliente pode comprar.

Subclasses mais finas, como ações de crescimento e de valor ou títulos públicos e de empresas, podem ser usadas quando trazem risco e retorno realmente distintos.

==== A alocação estratégica

A alocação estratégica de ativos (#emph[strategic asset allocation], SAA) é o conjunto de pesos de longo prazo que atende aos objetivos e às restrições da IPS. Ela combina dois tipos de informação: a IPS, que descreve o cliente, e as expectativas de mercado (#emph[capital market expectations]), que descrevem retornos esperados, volatilidades e correlações das classes.

A SAA assume riscos sistemáticos, que são remunerados no longo prazo. Por isso ela é a decisão mais importante de uma carteira diversificada: explica a maior parte da variação dos retornos ao longo do tempo.

#exemplo("escolhendo entre três alocações")[
As classes são ações (retorno esperado de 10%, desvio-padrão de 18%), títulos (5%; 6%) e caixa (3%; 0%). A correlação entre ações e títulos é 0,2. O cliente tem $A = 5$, exige ao menos 6,5% e precisa de 5% do patrimônio em caixa.

*Candidata 1:* 30% ações, 60% títulos, 10% caixa. Retorno: $3 + 3 + "0,3" = "6,3%"$. Não atinge a exigência.

*Candidata 2:* 45% ações, 50% títulos, 5% caixa. Retorno: $"4,5" + "2,5" + "0,15" = "7,15%"$. Variância: $"0,45"^2 times "0,0324" + "0,5"^2 times "0,0036" + 2 times "0,45" times "0,5" times "0,2" times "0,18" times "0,06" = "0,006561" + "0,0009" + "0,000972" = "0,008433"$. Desvio-padrão: 9,18%. Utilidade: $"0,0715" - "2,5" times "0,008433" = "5,04%"$.

*Candidata 3:* 65% ações, 30% títulos, 5% caixa. Retorno: 8,15%. Variância: $"0,013689" + "0,000324" + "0,000842" = "0,014855"$. Desvio-padrão: 12,19%. Utilidade: 4,44%.

A candidata 2 satisfaz as restrições e tem a maior utilidade entre as que restaram.
]

=== 4.7 Construção da carteira

==== Orçamento de risco

Definida a política, é preciso decidir quanto risco assumir e onde. O orçamento de risco (#emph[risk budgeting]) parte do risco total aceitável e o reparte entre as fontes: a exposição estratégica ao mercado, as apostas de alocação e a seleção de títulos. O objetivo é que cada unidade de risco seja gasta onde o retorno esperado por risco for melhor.

==== Alocação tática e seleção de títulos

A alocação tática (#emph[tactical asset allocation], TAA) é o desvio temporário e deliberado dos pesos estratégicos para aproveitar condições de curto prazo. A seleção de títulos (#emph[security selection]) é a escolha de títulos com pesos diferentes dos do índice de cada classe. As duas são apostas ativas. Só devem ser feitas se o gestor tiver habilidade suficiente para cobrir taxas e custos, pois, no conjunto do mercado, os ganhos de uns são as perdas de outros.

#exemplo("de onde veio o resultado")[
A política manda 60% em ações e 40% em títulos. No ano, o gestor manteve 65% e 35%. Os índices renderam 10% nas ações e 4% nos títulos. A parte de ações do gestor rendeu 11% e a de títulos, 3,5%.

Política: $"0,60" times 10 + "0,40" times 4 = "7,60%"$. Carteira: $"0,65" times 11 + "0,35" times "3,5" = "8,375%"$. Resultado ativo: 0,775 ponto.

*Contribuição tática:* $"0,05" times 10 - "0,05" times 4 = "0,30"$ ponto. O gestor colocou 5% a mais na classe que rendeu mais.

*Contribuição da seleção* (com os pesos efetivos): $"0,65" times (11 - 10) + "0,35" times ("3,5" - 4) = "0,65" - "0,175" = "0,475"$ ponto. A escolha de ações ajudou e a de títulos atrapalhou.

A soma, $"0,30" + "0,475" = "0,775"$, confere com o resultado ativo.
]

==== Núcleo e satélites

A abordagem de núcleo e satélites (#emph[core-satellite]) coloca a maior parte do capital em um núcleo passivo, de baixo custo, que entrega a exposição estratégica, e uma parcela menor em satélites ativos, em que se espera obter alfa. Com isso, a taxa ativa é paga apenas sobre a parte ativa. Se 80% do capital está em um núcleo que custa 0,10% ao ano e 20% em satélites que custam 1,20%, o custo total é de $"0,8" times "0,10" + "0,2" times "1,20" = "0,32%"$. A divisão também evita uma situação cara: contratar vários gestores ativos cujas apostas se anulam, de modo que o conjunto se parece com um índice e custa como gestão ativa.

==== Rebalanceamento

Preços em movimento desviam a carteira da política. A política de rebalanceamento (#emph[rebalancing policy]) define quando corrigir. As duas formas básicas são por calendário, em datas fixas, e por faixas, quando um peso ultrapassa um limite. Faixas mais estreitas mantêm o risco sob controle, mas aumentam custos e impostos. Classes voláteis e com baixa correlação com o restante se afastam mais depressa dos pesos desejados. Classes caras de negociar justificam faixas mais largas.

#exemplo("a faixa foi rompida?")[
Uma carteira de \$1 milhão tem política de 60% em ações e 40% em títulos, com faixa de 55% a 65% para ações.

*Ano 1:* ações +20% e títulos −2%. Valores: $600 times "1,20" = 720$ e $400 times "0,98" = 392$, em milhares, total de 1.112. O peso das ações é $720 \/ "1.112" = "64,7%"$. Está dentro da faixa e nada se faz.

*Cenário alternativo:* ações +30% e títulos −2%. Valores: 780 e 392, total de 1.172. O peso é 66,6%, fora da faixa. Para voltar a 60%, as ações devem valer $"0,60" times "1.172" = "703,2"$. Vende-se $780 - "703,2" = "76,8"$, ou seja, \$76.800 em ações, e compram-se títulos no mesmo valor.
]

#atencao[Rebalancear significa vender o que subiu e comprar o que caiu, o contrário do que a intuição pede. O motivo principal é manter o *risco* no nível combinado, e não prever reversão de preços.]

Uma dificuldade prática é que instituições grandes costumam contratar um gestor para cada classe. Cada um otimiza sua parte sem ver as demais, o que pode duplicar posições, gerar vendas cruzadas desnecessárias e prejudicar a eficiência tributária. A coordenação central do orçamento de risco reduz esse problema.

=== 4.8 Critérios ambientais, sociais e de governança

A sigla ESG (#emph[environmental, social, and governance]) reúne fatores como emissões de carbono, condições de trabalho e independência do conselho. Eles entram na carteira por dois motivos diferentes, que convém separar: porque afetam risco e retorno, ou porque o cliente quer que seu dinheiro reflita seus valores.

#table(columns: (1.2fr, 2fr, 1.2fr),
  table.header([Abordagem], [Como funciona], [Efeito típico na carteira]),
  [Exclusão (#emph[negative screening])], [Retira setores ou empresas que violam critérios, como armas ou tabaco], [Universo menor, desvio do índice amplo],
  [Seleção positiva (#emph[positive] ou #emph[best-in-class screening])], [Prefere as empresas com melhor avaliação ESG em cada setor], [Mantém exposição setorial],
  [Integração ESG (#emph[ESG integration])], [Inclui fatores ESG relevantes na análise financeira, junto com os demais], [Muda premissas e pesos, sem exclusão obrigatória],
  [Investimento temático (#emph[thematic investing])], [Concentra-se em um tema, como energia limpa ou acesso à água], [Concentração setorial],
  [Investimento de impacto (#emph[impact investing])], [Busca resultado social ou ambiental mensurável, com retorno financeiro], [Muitas vezes ativos privados],
  [Engajamento (#emph[engagement], #emph[active ownership])], [Usa voto e diálogo para mudar a conduta das empresas], [Mantém o investimento],
)

As escolhas têm consequências para o mandato. Se a política exclui setores, comparar a carteira com um índice amplo mistura o efeito da restrição com a habilidade do gestor. O mais justo é usar um índice que tenha as mesmas exclusões. A IPS deve dizer que critérios se aplicam, quem os avalia, quem exerce o direito de voto e se o cliente aceita eventual retorno menor. Em investimentos coletivos, pode ser difícil aplicar preferências individuais, o que torna a conta separada uma opção melhor. Do lado das expectativas de mercado, transição climática e regulação podem alterar as projeções de risco e retorno de setores inteiros.

A gestão passiva não impede o uso desses critérios: há índices com filtros ESG, e um gestor passivo também vota em assembleias.

#mercado[
No Brasil, a política de investimentos é obrigatória para entidades fechadas de previdência complementar, e a adequação do produto ao perfil do cliente, chamada de #emph[suitability], é exigida de quem distribui investimentos. O questionário de perfil é útil, mas é bem mais simples do que a IPS descrita aqui. As regras brasileiras não são cobradas na prova.
]

#resumo[
- A IPS registra objetivos, restrições e regras. Deve ser revista periodicamente e quando a situação do cliente muda.
- Objetivos podem ser absolutos ou relativos a um índice. O retorno exigido parte da despesa e incorpora inflação e impostos.
- Capacidade é objetiva; disposição é psicológica. Em conflito, prevalece a menor.
- As restrições são liquidez, horizonte, impostos, fatores legais e circunstâncias particulares.
- Classes bem definidas têm correlação alta dentro e baixa entre elas, não se sobrepõem e cobrem o universo.
- A alocação estratégica combina IPS e expectativas de mercado e responde pela maior parte da variação do retorno. A tática é um desvio temporário.
- Núcleo passivo com satélites ativos concentra a taxa onde há aposta. O rebalanceamento preserva o risco acordado.
- Critérios ESG entram por exclusão, seleção positiva, integração, tema, impacto ou engajamento, e o índice de referência deve ser coerente com eles.
]

#questoes((
  (q: [O principal motivo para formular uma declaração de política de investimento por escrito é mais provavelmente:],
   a: [registrar objetivos e restrições do cliente para orientar e avaliar a gestão.],
   b: [garantir que o retorno desejado pelo cliente seja alcançado.],
   c: [transferir ao cliente a responsabilidade pelas decisões de investimento.], r: "A",
   e: [A IPS estabelece o que se pretende, com que limites, e serve de critério de avaliação. Nenhum documento garante retorno, o que elimina a opção B. A opção C também erra: a IPS define os deveres de cada parte, sem retirar do gestor os seus.]),
  (q: [Um cliente de 67 anos depende da carteira para viver, tem patrimônio apenas suficiente e afirma gostar de ações de alto risco. A tolerância a risco usada na IPS deve ser mais provavelmente:],
   a: [média, pois equilibra capacidade e disposição.],
   b: [baixa, pois a capacidade é menor que a disposição.],
   c: [alta, pois reflete a preferência declarada pelo cliente.], r: "B",
   e: [A dependência da carteira e o patrimônio justo indicam capacidade baixa. A disposição alta não altera os fatos. Quando há conflito, prevalece o menor dos dois lados. Fazer a média, como na opção A, exporia o cliente a perdas que ele não pode suportar.]),
  (q: [Um casal tem \$1,5 milhão investido e quer retirar \$60 mil por ano depois de impostos, preservando o valor real do patrimônio. A inflação esperada é de 2,5% e a alíquota sobre todos os rendimentos é de 25%. O retorno nominal exigido antes de impostos é mais próximo de:],
   a: [5,3%.], b: [6,5%.], c: [8,7%.], r: "C",
   e: [Retorno real líquido: $60 \/ "1.500" = "4%"$. Nominal líquido: 6,5%. Antes de impostos: $"6,5" \/ "0,75" = "8,7%"$. O valor 5,3% ($4 \/ "0,75"$) esquece a inflação. O valor 6,5% esquece os impostos.]),
  (q: [“O desvio-padrão da diferença entre o retorno da carteira e o do índice não deve superar 3% ao ano.” Essa frase é mais bem classificada como um objetivo:],
   a: [de risco absoluto.], b: [de risco relativo.], c: [de retorno relativo.], r: "B",
   e: [A frase limita o risco de acompanhamento, que é medido em relação a um índice. Um objetivo absoluto não mencionaria índice, como um limite de perda em 12 meses. Não se trata de retorno, porque nenhuma meta de rendimento foi fixada.]),
  (q: [Uma cliente jovem e com renda alta comprará uma casa à vista em 18 meses. Para o valor da casa, a restrição mais relevante e sua consequência são mais provavelmente:],
   a: [liquidez, que recomenda títulos curtos de alta qualidade.],
   b: [impostos, que recomendam ações de crescimento.],
   c: [horizonte longo, que recomenda ativos ilíquidos.], r: "A",
   e: [A despesa é certa e próxima, o que pede títulos com vencimento compatível e baixo risco. A idade da cliente indica horizonte longo para o restante do patrimônio, mas não para esse valor, o que elimina a opção C. Ações de crescimento podem cair exatamente na data da compra.]),
  (q: [Em uma boa especificação de classes de ativos, é mais desejável que as correlações sejam:],
   a: [baixas dentro de cada classe e altas entre as classes.],
   b: [altas dentro de cada classe e entre as classes.],
   c: [altas dentro de cada classe e baixas entre as classes.], r: "C",
   e: [Correlação alta dentro da classe indica homogeneidade, e correlação baixa entre classes gera diversificação. A opção A inverte a lógica. Na opção B, as classes seriam redundantes.]),
  (q: [Um gestor reduz temporariamente a parcela de ações de 50% para 44%, por acreditar que os preços cairão nos próximos meses. A decisão é mais bem descrita como:],
   a: [rebalanceamento.], b: [alocação estratégica de ativos.], c: [alocação tática de ativos.], r: "C",
   e: [O desvio é deliberado, temporário e baseado em uma visão de curto prazo. A alocação estratégica define os pesos de longo prazo. O rebalanceamento faria o contrário: levaria a carteira de volta aos 50%.]),
  (q: [A política de uma carteira é 50% em ações e 50% em títulos. No ano, o gestor manteve 60% e 40%. Os índices renderam 12% e 2%. A contribuição da alocação tática para o retorno foi mais próxima de:],
   a: [0,5 ponto percentual.], b: [1,0 ponto percentual.], c: [1,2 ponto percentual.], r: "B",
   e: [$"0,10" times 12 - "0,10" times 2 = "1,0"$ ponto. O valor 1,2 considera só o ganho com as ações e esquece o custo de ter menos títulos. O valor 0,5 compara as ações com a média da política (7%) e conta apenas um lado do desvio.]),
  (q: [Uma carteira de \$500 mil tem política de 60% em ações e 40% em títulos. No período, as ações subiram 25% e os títulos não variaram. Para voltar à política, o gestor deve vender em ações um valor mais próximo de:],
   a: [\$30.000.], b: [\$45.000.], c: [\$75.000.], r: "A",
   e: [As ações passam a \$375 mil e a carteira a \$575 mil. O alvo é $"0,60" times 575 = 345$ mil, e a venda é de \$30 mil. O valor \$75 mil é todo o ganho das ações e ignora que a carteira cresceu. O valor \$45 mil aplica 60% a esse ganho.]),
  (q: [A política de um cliente exclui ações de empresas de combustíveis fósseis. Para avaliar a habilidade do gestor, o índice de referência mais adequado é mais provavelmente:],
   a: [um índice amplo do mercado de ações.],
   b: [a taxa livre de risco mais um prêmio fixo.],
   c: [um índice de ações que aplique a mesma exclusão.], r: "C",
   e: [Com um índice amplo, a diferença de retorno misturaria a decisão do cliente de excluir o setor com as escolhas do gestor. A taxa livre de risco mais um prêmio não reflete o risco de uma carteira de ações.]),
  (q: [Uma vantagem da abordagem de núcleo e satélites é mais provavelmente:],
   a: [eliminar o risco sistemático do núcleo.],
   b: [pagar taxas de gestão ativa só sobre a parcela ativa do capital.],
   c: [dispensar a definição de uma alocação estratégica.], r: "B",
   e: [O núcleo passivo entrega a exposição ao mercado com custo baixo e a taxa ativa incide só nos satélites. O núcleo carrega risco sistemático, justamente o que se quer obter. A alocação estratégica continua necessária, pois define o que o núcleo deve replicar.]),
  (q: [Uma executiva possui 55% do patrimônio em ações da empresa em que trabalha. Na IPS, essa informação deve ser registrada mais provavelmente como:],
   a: [circunstância particular que exige diversificação.], b: [evidência de alta capacidade de assumir risco.], c: [objetivo de retorno.], r: "A",
   e: [A concentração liga salário e patrimônio à mesma empresa e cria risco específico não remunerado. É uma circunstância particular, com possíveis implicações legais e tributárias. A concentração diminui, e não aumenta, a capacidade de suportar perdas.]),
))
