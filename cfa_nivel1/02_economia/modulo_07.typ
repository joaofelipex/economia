#import "../estilo.typ": *
#show math.equation.where(block: false): set math.frac(style: "horizontal")
== Módulo 7 --- Fluxos de capital e mercado de câmbio
#objetivos[
- Ler uma cotação de câmbio e identificar a moeda base e a moeda de preço.
- Calcular a variação percentual de cada moeda de um par e explicar por que as duas diferem.
- Obter a taxa de câmbio real e interpretar sua mudança.
- Descrever funções, instrumentos e participantes do mercado de câmbio.
- Comparar os regimes cambiais, da dolarização à flutuação livre.
- Avaliar o efeito do câmbio sobre a balança comercial pelas elasticidades e pela absorção, e o papel das restrições a capitais.
]

=== 7.1 Como se lê uma cotação

#definicao("taxa de câmbio e convenção A/B")[
Taxa de câmbio (#emph[exchange rate]) é o preço de uma moeda em unidades de outra. Nesta apostila, como na prova, $S_"A/B"$ é a quantidade da moeda A necessária para comprar *uma unidade* da moeda B. A moeda A é a *moeda de preço* (#emph[price currency]) e B é a *moeda base* (#emph[base currency]).
]

Assim, 1,15 USD/EUR significa que um euro custa 1,15 dólar. A moeda cuja unidade está sendo comprada é a do *denominador*. A leitura "USD por EUR" evita erros.

#atencao[
Telas de negociação escrevem o mesmo preço como EUR/USD 1,15 ou EUR:USD, com a moeda base *primeiro*. É a ordem oposta à da notação de razão usada na prova. Diante de um enunciado, traduza para a frase "tantos A por um B" antes de calcular.
]

Quando o número de A/B aumenta, é preciso mais A para comprar um B: a moeda base B se *apreciou* (#emph[appreciation]) e a moeda de preço A se *depreciou* (#emph[depreciation]). Em regimes de câmbio fixo, a mudança oficial de paridade recebe outros nomes: valorização (#emph[revaluation]) e desvalorização (#emph[devaluation]).

Do ponto de vista de um residente, a *cotação direta* (#emph[direct quote]) usa a moeda doméstica como moeda de preço (reais por dólar, para um brasileiro) e a *indireta* (#emph[indirect quote]) é o seu inverso.

=== 7.2 Variação percentual de uma moeda

A variação da taxa A/B mede a variação da moeda *base*. Para a variação da moeda de preço é preciso inverter a taxa.

#proposicao("variação das duas moedas do par")[
Se $S_"A/B"$ passa de $S_0$ para $S_1$,
$ Delta% "de B contra A" = S_1 / S_0 - 1, quad quad Delta% "de A contra B" = S_0 / S_1 - 1. $
Os dois números têm sinais opostos e valores absolutos diferentes.
]

#exemplo("euro sobe 10%, dólar não cai 10%")[
A taxa USD/EUR passa de 1,1000 para 1,2100.

- Euro contra dólar: $"1,2100" / "1,1000" - 1 = +"10,00%"$.
- Dólar contra euro: $"1,1000" / "1,2100" - 1 = -"9,09%"$.

A diferença vem da base de comparação, como em um preço que sobe 10% e precisa cair 9,09% para voltar ao ponto inicial. Usar $-10%$ para o dólar é o erro que as alternativas da prova costumam trazer.
]

=== 7.3 Câmbio nominal e câmbio real

A *taxa nominal* (#emph[nominal exchange rate]) é a cotada no mercado. Ela não informa se um país ficou mais caro ou mais barato, porque os preços dos bens também mudam. Para isso existe a *taxa real* (#emph[real exchange rate]).

#definicao("taxa de câmbio real")[
Com a taxa nominal cotada em moeda doméstica por moeda estrangeira ($d\/f$),
$ "real"_(d\/f) = S_(d\/f) times "CPI"_f / "CPI"_d, $
em que CPI é o índice de preços ao consumidor. Um aumento da taxa real significa que os bens estrangeiros ficaram relativamente mais caros para o residente e que os bens domésticos ficaram mais competitivos.
]

A variação da taxa real combina as três variações:
$ Delta% "real" = ((1 + Delta% S_(d\/f)) (1 + Delta% "CPI"_f)) / (1 + Delta% "CPI"_d) - 1 approx Delta% S_(d\/f) + Delta% "CPI"_f - Delta% "CPI"_d. $

#exemplo("depreciação nominal e depreciação real")[
A moeda de Tupã (TPA) vai de 5,00 para 5,50 TPA/USD em um ano. A inflação foi de 6% em Tupã e de 2% nos Estados Unidos.

- Variação nominal: $"5,50"/"5,00" - 1 = 10%$.
- Variação real: $("1,10" times "1,02") / "1,06" - 1 = "5,85%"$ (a aproximação dá $10 + 2 - 6 = 6%$).

Para um morador de Tupã, os bens americanos encareceram 5,85% em termos reais. A depreciação nominal foi em parte consumida pela inflação interna. Se a inflação de Tupã fosse de 12,2%, a taxa real não teria mudado e não haveria ganho de competitividade.
]

A referência teórica é a *paridade do poder de compra* (#emph[purchasing power parity], PPP): se ela valesse em todos os momentos, a taxa real seria constante. Na prática há desvios grandes e persistentes, porque nem todos os bens são comercializáveis e o câmbio de curto prazo responde a fluxos financeiros.

#prova[
Preste atenção a quem é o residente. Se a taxa real $d\/f$ *aumenta*, o poder de compra do residente doméstico sobre bens estrangeiros *diminui*. Um enunciado típico dá variação nominal e duas inflações e pede "a mudança do poder de compra" ou "a mudança da taxa real". Some a inflação estrangeira e subtraia a doméstica quando a cotação for $d\/f$.
]

=== 7.4 Funções, instrumentos e participantes

O mercado de câmbio (#emph[foreign exchange market], FX) serve para pagar comércio de bens e serviços, comprar e vender ativos no exterior, proteger posições (#emph[hedging]) e assumir posições especulativas. É um mercado de balcão, mundial, que funciona durante as 24 horas dos dias úteis. A pesquisa do BIS estimou o giro em cerca de US\$ 9,5 trilhões por dia em abril de 2025, com o dólar em um dos lados de aproximadamente 89% das operações.

#table(columns: (1.2fr, 2.2fr), table.header([Instrumento], [Descrição]),
[À vista (#emph[spot])], [Troca imediata, com liquidação em geral em dois dias úteis (T+2)],
[A termo (#emph[forward])], [Preço combinado hoje para troca em data futura, de balcão e sob medida],
[Futuro (#emph[futures])], [Contrato padronizado, negociado em bolsa, com margem e ajuste diário],
[Swap cambial (#emph[FX swap])], [Uma operação à vista combinada com outra a termo em sentido oposto; serve para renovar posições e captar recursos. É o instrumento de maior giro],
[Opção (#emph[option])], [Direito, sem obrigação, de comprar ou vender moeda a um preço dado])

O fato de o giro não se concentrar no mercado à vista mostra que a maior parte das operações não paga importação ou exportação: elas administram liquidez, protegem ou financiam carteiras.

Os participantes se dividem em dois lados. O *lado vendedor* (#emph[sell side]) é formado pelos grandes bancos que cotam preços, seguidos por bancos menores que compram deles. O *lado comprador* (#emph[buy side]) inclui:

- empresas, em razão de comércio e investimento;
- *real money accounts*: fundos de pensão, seguradoras e fundos sem alavancagem;
- *leveraged accounts*: fundos multimercado, mesas proprietárias e outros investidores alavancados;
- governos, bancos centrais e fundos soberanos;
- pessoas físicas, em viagens e aplicações.

Bancos centrais intervêm para influenciar a taxa ou administrar reservas. Como o mercado é muito maior que as reservas da maioria dos países, a intervenção isolada raramente muda uma tendência.

=== 7.5 Fluxos de capital e balança comercial

O balanço de pagamentos liga os dois lados. Um país com déficit em transações correntes precisa financiá-lo no mesmo valor, com a venda de ativos, com dívida externa ou com o uso de reservas; um país com superávit acumula ativos externos. Fluxos de capital potenciais, muito maiores e mais rápidos que os comerciais, são a principal força a mover o câmbio no curto prazo.

A identidade macroeconômica resume a relação:
$ X - M = (S - I) + (T - G). $
O saldo comercial ($X - M$) é igual ao excesso de poupança privada sobre investimento mais o resultado do governo. Um país com déficit comercial gasta mais do que produz, e a diferença é financiada por estrangeiros.

A depreciação da moeda melhora o saldo? Duas abordagens respondem, e elas se completam.

==== Abordagem das elasticidades

Com moeda mais fraca, as exportações ficam mais baratas para os estrangeiros e as importações mais caras para os residentes. A quantidade importada cai, mas cada unidade custa mais. O resultado depende da sensibilidade das quantidades ao preço.

#proposicao("condição de Marshall-Lerner generalizada")[
Sejam $omega_X$ e $omega_M$ as participações de exportações e importações no comércio total e $epsilon_X$ e $epsilon_M$ as elasticidades-preço, em valor absoluto. A depreciação reduz o déficit se
$ omega_X epsilon_X + omega_M (epsilon_M - 1) > 0. $
Com comércio inicialmente equilibrado, a condição (#emph[Marshall–Lerner condition]) se reduz a $epsilon_X + epsilon_M > 1$.
]

#exemplo("a depreciação funciona?")[
Exportações são 40% do comércio de Tupã, e importações, 60%. As elasticidades são $epsilon_X = "0,60"$ e $epsilon_M = "0,70"$.

$ "0,40" times "0,60" + "0,60" times ("0,70" - 1) = "0,24" - "0,18" = +"0,06" > 0. $

A depreciação melhora o saldo, mas pouco: uma queda de 10% da moeda o melhora em cerca de $10% times "0,06" = "0,6%"$ do comércio total. Se a elasticidade das importações fosse 0,50, a soma seria $"0,24" - "0,30" = -"0,06"$, e a depreciação *pioraria* o saldo.
]

A depreciação é mais eficaz quando os bens comercializados têm bons substitutos, há muita concorrência, os produtos são supérfluos ou duráveis e pesam no orçamento do comprador.

O tempo também conta. Logo após a depreciação, os contratos já firmados fixam quantidades, e a conta das importações sobe. Só depois os volumes se ajustam. O saldo piora antes de melhorar, movimento conhecido como *curva em J* (#emph[J-curve]).

#fig("02_economia/figuras/curva_j", [Curva em J: a balança comercial piora logo após a depreciação e melhora quando as quantidades se ajustam.], largura: 72%)

==== Abordagem da absorção

A *absorção* (#emph[absorption]) é o gasto total de residentes em consumo, investimento e governo. O saldo comercial é a renda menos a absorção. A depreciação só melhora o saldo se aumentar a renda mais do que o gasto, ou se reduzir o gasto em relação à renda.

- Com *capacidade ociosa*, a demanda deslocada para bens nacionais aumenta a produção e a renda; como parte da renda é poupada, o saldo melhora.
- Com *pleno emprego*, a produção não cresce. A melhora exige que o gasto diminua. Isso pode ocorrer pelo *efeito riqueza*: a depreciação reduz o poder de compra dos ativos em moeda nacional, e as famílias poupam para recompô-los. Se não ocorrer, a depreciação se dissolve em inflação.

A abordagem das elasticidades olha para o comércio, a microeconomia dos preços; a da absorção, para o equilíbrio geral entre renda e gasto. As duas precisam ser satisfeitas para um ajuste duradouro.

=== 7.6 Regimes cambiais

Um regime ideal teria câmbio fixo e crível, moeda plenamente conversível e política monetária independente. Os três objetivos não cabem juntos. É a *trindade impossível* ou trilema (#emph[impossible trinity]): escolhem-se dois.

- Câmbio fixo e capital livre: os juros têm de acompanhar os da moeda-âncora.
- Capital livre e política monetária própria: o câmbio precisa flutuar.
- Câmbio fixo e política monetária própria: é necessário controlar capitais.

#table(columns: (1.35fr, 2.1fr, 1.15fr), table.header([Regime], [Funcionamento], [Autonomia monetária]),
[Sem moeda própria (#emph[no separate legal tender])], [*Dolarização* (#emph[dollarization]), com uso de moeda alheia, ou *união monetária*, com moeda e banco central comuns], [Nenhuma],
[Conselho da moeda (#emph[currency board])], [Compromisso legal de trocar a moeda por outra a taxa fixa, com base monetária coberta por reservas], [Quase nenhuma],
[Paridade fixa (#emph[fixed parity, conventional peg])], [Taxa fixada com margem estreita (em torno de 1%), defendida por intervenção; a paridade pode mudar], [Pequena],
[Zona-alvo (#emph[target zone])], [Paridade com bandas mais largas (por exemplo, 2% ou mais)], [Um pouco maior],
[Paridade deslizante (#emph[crawling peg])], [Ajustes frequentes e pequenos, conforme a inflação passada (passiva) ou um cronograma anunciado (ativa)], [Limitada],
[Bandas deslizantes (#emph[crawling bands])], [Banda em torno da paridade que se alarga com o tempo; usada como transição para a flutuação], [Crescente],
[Flutuação administrada (#emph[managed float])], [O mercado forma a taxa, com intervenções sem meta anunciada], [Alta],
[Flutuação livre (#emph[independently floating])], [O mercado forma a taxa; intervenção é excepcional], [Plena])

Panamá, Equador e El Salvador usam o dólar. Hong Kong mantém um conselho da moeda, com faixa de 7,75 a 7,85 dólares de Hong Kong por dólar americano. A Dinamarca conserva a coroa próxima de 7,46 por euro, com banda oficial de 2,25% para cada lado.

Em um conselho da moeda, a autoridade obtém receita ao pagar pouco ou nada sobre a moeda emitida e receber juros das reservas, a *senhoriagem* (#emph[seigniorage]). Na dolarização, essa receita vai para quem emite a moeda adotada. Em compensação, a dolarização elimina o risco de desvalorização de modo mais crível, já que não há moeda a desvalorizar. Nos dois casos, o país perde a capacidade plena de socorrer bancos com emissão.

A defesa de uma paridade é assimétrica. Para conter a *depreciação*, o banco central gasta reservas, que acabam. Para conter a *apreciação*, compra moeda estrangeira com moeda própria, que pode emitir sem limite físico, mas acumula riscos no balanço. Em janeiro de 2015, o banco central suíço abandonou o piso de 1,20 franco por euro que mantinha desde 2011, e a moeda se apreciou de forma brusca no mesmo dia.

=== 7.7 Restrições a fluxos de capital

#definicao("controle de capitais")[
Medida que limita ou encarece a entrada ou a saída de recursos financeiros (#emph[capital restrictions, capital controls]): proibições, autorizações prévias, impostos, prazos mínimos de permanência, limites à compra de ativos por estrangeiros ou de ativos externos por residentes.
]

Os objetivos mais comuns são:

- reduzir a volatilidade dos preços internos de ativos, sobretudo em crises de confiança com fuga de capital;
- manter o câmbio fixo sem perder o controle dos juros;
- manter juros internos baixos, o que reduz o custo da dívida do governo;
- proteger setores estratégicos, como defesa e telecomunicações, do controle estrangeiro.

Os custos também são conhecidos: menos capital e concorrência, preços distorcidos, gasto administrativo e reputação pior, que encarece a volta aos mercados. Os controles costumam funcionar melhor por pouco tempo e em países com câmbio administrado; com o tempo, os agentes encontram formas de contorná-los. Controles sobre *entradas* tentam evitar bolhas e apreciação; sobre *saídas*, ganhar tempo em uma crise. A Islândia impôs restrições depois da crise bancária de 2008 e só retirou a maior parte delas em março de 2017.

A livre circulação, por sua vez, direciona a poupança mundial para onde rende mais e permite diversificação. O FMI reconhece, em sua posição institucional de 2012, que a liberalização plena pode não ser adequada a todos os países em todos os momentos.

#mercado[
O real flutua desde 1999, com intervenções ocasionais do Banco Central, o que o aproxima da flutuação administrada ou livre conforme a classificação. O imposto sobre operações financeiras (IOF) já foi usado para desestimular a entrada de capital de curto prazo. A cotação usual, em reais por dólar, é BRL/USD na convenção da prova, embora as telas mostrem USD/BRL.
]

#resumo[
- A/B é o preço, em A, de uma unidade de B (moeda base).
- Taxa A/B maior: B se aprecia, A se deprecia, com percentuais diferentes.
- Taxa real $d\/f$: nominal vezes CPI estrangeiro sobre CPI doméstico; aumento indica bens estrangeiros mais caros.
- O câmbio é mercado de balcão, com swaps em maior volume que o à vista.
- Saldo comercial: $(S - I) + (T - G)$; déficit comercial exige entrada de capital.
- Marshall-Lerner: $omega_X epsilon_X + omega_M (epsilon_M - 1) > 0$; a curva em J descreve a piora inicial.
- Absorção: a depreciação só ajuda se a renda crescer mais que o gasto.
- Trilema: câmbio fixo, capital livre e juros próprios não coexistem.
- Controles de capital compram tempo e autonomia, com custo de eficiência e reputação.
]

#questoes((
(q: [A taxa CHF/GBP passa de 1,1500 para 1,0925. A variação do franco suíço em relação à libra é mais próxima de:],
 a: [$-"5,00%"$.], b: [$+"5,00%"$.], c: [$+"5,26%"$.],
 r: "C", e: [A moeda base é a libra, que caiu 5,00%. Para o franco, $"1,1500"/"1,0925" - 1 = +"5,26%"$. A alternativa A é a variação da libra. A B apenas troca o sinal dessa variação.]),
(q: [Uma moeda doméstica se depreciou 4% em termos nominais (taxa $d\/f$ subiu 4%), com inflação doméstica de 7% e estrangeira de 2%. A taxa real $d\/f$ mais provavelmente:],
 a: [caiu cerca de 1%.], b: [subiu cerca de 4%.], c: [subiu cerca de 9%.],
 r: "A", e: [$"1,04" times "1,02" / "1,07" - 1 = -"0,9%"$. Houve apreciação real, apesar da depreciação nominal. A alternativa B ignora a inflação. A C soma a doméstica e subtrai a estrangeira.]),
(q: [Exportações e importações são iguais. As elasticidades-preço, em valor absoluto, são 0,30 para exportações e 0,50 para importações. A depreciação da moeda mais provavelmente:],
 a: [melhora o saldo comercial.], b: [piora o saldo comercial.], c: [não altera o saldo comercial.],
 r: "B", e: [A soma, 0,80, é menor que 1, e a condição de Marshall-Lerner não se cumpre. O encarecimento das importações supera o ajuste das quantidades. O efeito seria nulo (C) apenas se a soma fosse 1.]),
(q: [Um país quer câmbio fixo e livre circulação de capitais. Pelo trilema, ele precisa abrir mão de:],
 a: [política monetária independente.], b: [reservas internacionais.], c: [política fiscal independente.],
 r: "A", e: [Com capital livre, qualquer diferença de juros geraria fluxos que derrubariam a paridade. Reservas (B) são necessárias para defender o regime. A política fiscal (C) não faz parte do trilema.]),
(q: [A lei de um país obriga a autoridade monetária a trocar a moeda local por dólares a uma taxa fixa e a manter reservas que cubram a base monetária. O regime é:],
 a: [dolarização.], b: [zona-alvo.], c: [conselho da moeda.],
 r: "C", e: [Cobertura por reservas e compromisso legal são os traços do conselho da moeda. Na dolarização (A) não há moeda local. Na zona-alvo (B) há bandas e nenhuma exigência de cobertura total.]),
(q: [Pela abordagem da absorção, em uma economia no pleno emprego, a depreciação melhora a balança comercial apenas se:],
 a: [a produção interna aumentar.], b: [a despesa interna diminuir em relação à renda.], c: [o governo reduzir impostos.],
 r: "B", e: [Sem capacidade ociosa, a renda real não cresce, e o ajuste precisa vir do gasto. A alternativa A é o canal da economia com ociosidade. A redução de impostos (C) aumenta o gasto e piora o saldo.]),
(q: [Um governo proíbe temporariamente a remessa de recursos ao exterior durante uma crise bancária. O objetivo mais provável é:],
 a: [conter a fuga de capital e a queda dos preços dos ativos.],
 b: [evitar a apreciação da moeda nacional.],
 c: [atrair investidores estrangeiros para setores estratégicos.],
 r: "A", e: [Controles sobre saídas ganham tempo em uma crise de confiança. Para evitar apreciação (B), os controles seriam sobre entradas. A medida afasta investidores estrangeiros, ao contrário do que diz C.]),
(q: [Um fundo de pensão que compra moeda para investir em ações estrangeiras, sem alavancagem, é classificado como:],
 a: [participante do lado vendedor.], b: [#emph[real money account].], c: [#emph[leveraged account].],
 r: "B", e: [Fundos de pensão, seguradoras e fundos sem alavancagem formam esse grupo, do lado comprador. O lado vendedor (A) são os bancos que cotam preços. A alternativa C se aplica a investidores que usam dívida ou derivativos para ampliar posições.]),
(q: [Na semana seguinte a uma forte depreciação, a balança comercial de um país piora. A explicação mais adequada é que:],
 a: [as quantidades exportadas já se ajustaram por completo.],
 b: [os contratos existentes mantêm as quantidades e encarecem as importações.],
 c: [a taxa de câmbio real não se alterou.],
 r: "B", e: [É o trecho inicial da curva em J. Se as quantidades já tivessem reagido (A), o saldo tenderia a melhorar. No curtíssimo prazo os preços internos mal mudam, logo a taxa real também se depreciou, o que descarta C.]),
))
