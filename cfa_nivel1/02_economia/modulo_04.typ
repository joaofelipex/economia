#import "../estilo.typ": *
#show math.equation.where(block: false): set math.frac(style: "horizontal")
== Módulo 4 --- Política monetária
#objetivos[
- Descrever as funções dos bancos centrais e o porquê do foco em inflação baixa e estável.
- Explicar como os bancos criam moeda e calcular o multiplicador monetário.
- Descrever os instrumentos de política monetária e seguir o seu efeito até a inflação, o produto e o câmbio.
- Comparar metas de inflação, de juros e de câmbio, e reconhecer um banco central eficaz.
- Avaliar se a política é expansionista ou contracionista com a taxa neutra.
- Analisar as limitações da política monetária e a sua combinação com a fiscal.
]

=== 4.1 Moeda e criação de moeda

A moeda serve como meio de troca, reserva de valor e unidade de conta. Boa parte dela não é impressa pelo banco central: é criada pelos bancos comerciais quando concedem empréstimos. Em um sistema de *reservas fracionárias* (#emph[fractional reserve banking]), o banco guarda apenas uma parte dos depósitos e empresta o resto; o valor emprestado volta ao sistema como novo depósito, e o processo se repete.

#definicao("multiplicador monetário")[
Se a razão de reservas (#emph[reserve requirement]) é RR, um depósito novo sustenta uma expansão máxima de depósitos de
$ "multiplicador monetário" = 1 / "RR". $
O resultado (#emph[money multiplier]) é um teto: vale quando os bancos emprestam tudo o que podem e o público não retém dinheiro em espécie.
]

#exemplo("de um depósito a doze e meio")[
A razão de reservas é 8% e entram \$ 5.000 de dinheiro novo nos bancos. O primeiro banco guarda $8% times "5.000" = 400$ e empresta 4.600. O valor é depositado em um segundo banco, que guarda 368 e empresta 4.232, e assim por diante.

O multiplicador é $1 / "0,08" = "12,5"$. Os depósitos totais podem chegar a $"5.000" times "12,5" = "62.500"$, dos quais 57.500 correspondem a depósitos criados por empréstimos.
]

Na prática, os empréstimos dependem de capital, da demanda por crédito e da taxa básica, mais do que da quantidade de reservas. Os Estados Unidos, por exemplo, reduziram a zero as exigências de reservas em março de 2020 e a moeda não se tornou infinita. A fórmula é um instrumento didático que a prova ainda cobra.

A *teoria quantitativa da moeda* (#emph[quantity theory of money]) liga moeda e preços por meio de
$ M times V = P times Y, $
em que V é a velocidade de circulação e Y, o produto real. Se V é estável e Y depende de fatores reais, moeda crescendo 7% ao ano com produto crescendo 2,5% leva a uma inflação próxima de 4,5%. Se vale a *neutralidade da moeda* (#emph[money neutrality]), no longo prazo mais moeda muda preços, e não a produção ou os juros reais.

=== 4.2 Funções e objetivos do banco central

O banco central (#emph[central bank]) emite a moeda, é banco do governo e dos bancos, zela pelo sistema de pagamentos, administra as reservas internacionais e conduz a política monetária. Em muitos países supervisiona os bancos. Atua ainda como *emprestador de última instância* (#emph[lender of last resort]): fornece liquidez a bancos solventes que enfrentam uma corrida, para que um problema isolado não contamine o sistema.

Entre os objetivos, a *estabilidade de preços* é o mais comum. O banco central dos Estados Unidos tem mandato com dois objetivos principais, emprego máximo e preços estáveis; o Banco Central Europeu dá prioridade aos preços. Outros objetivos são estabilidade financeira, crescimento sustentável e câmbio estável.

Por que tanta atenção à inflação? A resposta depende de ela ser prevista ou não.

- *Inflação esperada* gera custos de cardápio (#emph[menu costs]), o gasto de remarcar preços, e custos de sola de sapato (#emph[shoe leather costs]), o esforço para manter pouco dinheiro parado.
- *Inflação inesperada* é mais danosa: redistribui riqueza de credores para devedores, eleva o prêmio de risco embutido nos juros e reduz o conteúdo informativo dos preços relativos.

#proposicao("efeito Fisher")[
A taxa nominal de juros reflete a taxa real exigida e a inflação esperada (#emph[Fisher effect]):
$ R_"nom" = R_"real" + pi^e. $
Com incerteza, acrescenta-se um prêmio de risco. Se a moeda é neutra no longo prazo, mudanças na política monetária alteram $pi^e$ e a taxa nominal, mas não a taxa real.
]

=== 4.3 Instrumentos

#table(columns: (1.35fr, 1.6fr, 1.3fr), table.header([Instrumento], [Para estimular], [Para conter]),
[Operações de mercado aberto (#emph[open market operations])], [Compra títulos e injeta reservas], [Vende títulos e retira reservas],
[Taxa básica (#emph[policy rate])], [Reduz], [Aumenta],
[Razão de reservas obrigatórias (#emph[reserve requirements])], [Reduz, liberando recursos para empréstimos], [Aumenta])

As operações de mercado aberto são o instrumento de uso diário, porque são flexíveis e reversíveis. A taxa básica costuma ser aquela em que o banco central empresta aos bancos no curto prazo, com frequência por operações compromissadas (#emph[repurchase agreements], repo): ele compra títulos com o compromisso de revendê-los pouco depois, e a diferença de preço equivale aos juros. A alteração do compulsório é usada raramente, pois desorganiza o planejamento dos bancos. Muitos bancos centrais também remuneram as reservas, o que cria um piso para os juros de mercado.

Quando a taxa básica chega perto de zero, recorre-se ao *afrouxamento quantitativo* (#emph[quantitative easing], QE): compras em larga escala de títulos longos, públicos e às vezes privados, para reduzir os juros de prazo maior. O Banco Central Europeu manteve negativa a taxa de sua linha de depósito entre junho de 2014 e julho de 2022, e o Banco do Japão encerrou a taxa negativa em março de 2024, o que mostra que zero não é um piso absoluto.

#atencao[
O sentido das operações confunde. *Comprar* títulos coloca dinheiro na economia (expansão). *Vender* títulos retira dinheiro (contração). Raciocine pelo lado do caixa: quem paga pelos títulos entrega moeda.
]

=== 4.4 O mecanismo de transmissão

A decisão sobre a taxa de um dia precisa chegar às decisões de famílias e empresas. O percurso é o *mecanismo de transmissão monetária* (#emph[monetary transmission mechanism]). Quando a taxa básica sobe, quatro canais atuam ao mesmo tempo:

+ *taxas de mercado*: os bancos repassam o aumento a empréstimos e depósitos; consumir e investir a crédito fica mais caro;
+ *preços de ativos*: o valor presente dos fluxos cai, imóveis e ações perdem valor e as famílias se sentem menos ricas;
+ *expectativas e confiança*: se a alta é crível, a inflação esperada diminui e a perspectiva de crescimento se modera;
+ *câmbio*: juros maiores atraem capital e a moeda se aprecia, o que encarece exportações e barateia importações.

#fig("02_economia/figuras/transmissao", [Transmissão de um aumento da taxa básica. Os três primeiros canais atuam sobre a demanda interna; o cambial reduz a demanda externa e, além disso, barateia diretamente os importados.])

Os efeitos chegam primeiro ao mercado, depois à atividade e por último à inflação, com defasagem longa e variável. Por isso o banco central precisa agir pela inflação *prevista*, e não pela já divulgada.

Para um corte de juros, basta inverter os sinais: crédito mais barato, ativos mais valorizados, moeda depreciada, atividade maior e, com o tempo, inflação maior.

=== 4.5 Taxa neutra: a política está apertada?

O nível dos juros, isolado, diz pouco. Uma taxa de 6% é alta em um país com inflação de 2% e baixa em outro com inflação de 9%. A referência é a taxa neutra.

#definicao("taxa neutra")[
Taxa básica que não estimula nem freia a economia (#emph[neutral rate of interest]). Aproxima-se por
$ "taxa neutra" = "crescimento real de tendência" + "meta de inflação". $
Acima dela a política é *contracionista*; abaixo, *expansionista*.
]

#exemplo("a decisão do banco central de Itaúna")[
A economia cresce 2,2% ao ano na tendência e a meta de inflação é 3%. A taxa neutra é $"2,2%" + "3,0%" = "5,2%"$.

Com taxa básica de 6,75%, a política é contracionista em 1,55 ponto percentual. Se o banco central a reduzir para 5,75%, terá *afrouxado*, mas a política ainda será contracionista, porque a taxa continua acima da neutra.
]

A origem do choque também importa. Se a inflação sobe por excesso de demanda, a alta de juros corrige os dois problemas. Se sobe por *choque de oferta* (#emph[supply shock]), como uma quebra de safra ou alta do petróleo, a renda real já está caindo, e o aperto pode agravar a queda da atividade. O banco central costuma tolerar o efeito direto e reagir apenas à contaminação das expectativas.

A dificuldade prática é que a taxa neutra não é observada. Sua estimativa muda com a produtividade e com a demografia.

=== 4.6 O que torna um banco central eficaz

#table(columns: (1fr, 2.2fr), table.header([Qualidade], [Significado]),
[Independência (#emph[independence])], [Liberdade diante de pressões políticas de curto prazo. A independência *operacional* permite escolher a taxa de juros; a de *metas* (#emph[target independence]) permite também definir o objetivo e o prazo],
[Credibilidade (#emph[credibility])], [O público acredita que a meta será perseguida; as expectativas ficam ancoradas e o custo de reduzir a inflação diminui],
[Transparência (#emph[transparency])], [Relatórios, projeções e justificativas ajudam o mercado a antecipar decisões e permitem a cobrança de resultados])

As três se reforçam. Um governo muito endividado gosta de inflação maior do que a prevista, pois ela reduz o valor real da dívida; daí a desconfiança em relação a bancos centrais sem autonomia. Com credibilidade, uma simples comunicação sobre a trajetória futura dos juros (#emph[forward guidance]) já altera as taxas longas.

=== 4.7 Três estratégias de meta

==== Meta de inflação

Na *meta de inflação* (#emph[inflation targeting]), o banco central anuncia um número ou uma faixa e ajusta os juros para que a inflação convirja no horizonte escolhido, em geral cerca de dois anos. A Nova Zelândia foi a primeira a adotá-la formalmente, em 1990. O valor de 2% é comum entre os países ricos. A meta não é zero para manter distância da *deflação* (#emph[deflation]), que aumenta o peso real das dívidas, estimula o adiamento de compras e reduz o espaço para cortar juros.

O sistema exige que o banco central seja independente, crível e transparente. Economias emergentes têm dificuldades adicionais: mercados de títulos pouco líquidos, mudança estrutural rápida, histórico de inflação e dívida em moeda estrangeira.

==== Meta de juros

Na *meta de taxa de juros* (#emph[interest rate targeting]), a autoridade fixa a taxa e deixa a quantidade de moeda se ajustar. O risco está em fixá-la no lugar errado por muito tempo: abaixo da neutra, alimenta uma inflação crescente; acima, uma recessão. No uso atual, os juros são o *instrumento* operacional, e a inflação, o *objetivo*.

==== Meta de câmbio

Na *meta de taxa de câmbio* (#emph[exchange rate targeting]), o país atrela sua moeda à de um parceiro com inflação baixa e busca "importar" a credibilidade dele. Se a inflação interna for maior, a moeda tende a se depreciar; para defender a paridade, o banco central vende reservas e compra a própria moeda, a oferta de moeda encolhe e os juros sobem. O mecanismo funciona, mas tem um preço: os juros passam a servir ao câmbio, e não à economia interna. Produto e juros oscilam mais, e a paridade pode sofrer ataque especulativo se as reservas forem poucas.

#exemplo("três respostas ao mesmo aquecimento")[
A economia de Paraúna acelera e a inflação vai de 3% para 5%.

- *Com meta de inflação de 3%*: o banco central eleva a taxa básica. A moeda pode se apreciar, o que ajuda a conter preços.
- *Com meta de juros mantida em 4%*: a taxa real, descontada a inflação corrente, passa de $+1%$ para $-1%$. A política fica mais frouxa justamente quando deveria apertar.
- *Com câmbio atrelado*: a inflação maior enfraquece a moeda. Para sustentá-la, o banco central compra a própria moeda com reservas, e os juros sobem mesmo sem decisão explícita sobre inflação. Se o país da moeda-âncora estivesse cortando juros, Paraúna sofreria pressão para acompanhá-lo, no momento errado.
]

#prova[
Associe cada meta ao que fica *livre*. Com meta de câmbio, os juros e a moeda deixam de ser escolhidos conforme a economia interna. Com meta de inflação, o câmbio flutua. Com meta de juros, a quantidade de moeda se ajusta. Outra armadilha: "o banco central cortou os juros, logo a política é expansionista". O corte é um afrouxamento, mas a postura depende da taxa neutra.
]

=== 4.8 Limitações da política monetária

A taxa de curto prazo é controlada; o resto da curva, não. Se o mercado acredita que um aperto vencerá a inflação, a expectativa de inflação cai e os juros *longos* podem recuar, estimulando a economia na direção contrária da pretendida. Se considera exagerado o estímulo, vende títulos longos e os juros longos sobem. Investidores que disciplinam o governo dessa forma são chamados de #emph[bond market vigilantes].

Outras limitações:

- *Armadilha da liquidez* (#emph[liquidity trap]): com juros perto de zero, o público retém qualquer moeda adicional e a injeção não aumenta a demanda.
- *Deflação*: com preços em queda, mesmo juros nominais nulos implicam juros reais positivos.
- *Bancos relutantes*: depois de perdas, preferem recompor capital a emprestar. A injeção de reservas não obriga ninguém a conceder crédito.
- *Efeitos colaterais*: juros muito baixos por longo tempo podem inflar preços de ativos e o endividamento.

A política monetária é, portanto, assimétrica: consegue frear uma economia aquecida com mais segurança do que reanimar uma economia deprimida. A imagem usual é a de uma corda, que serve para puxar, mas não para empurrar.

=== 4.9 Combinação das políticas monetária e fiscal

As duas políticas atuam ao mesmo tempo, e a combinação define não só o nível da demanda, mas a sua *composição*.

#table(columns: (1fr, 1.45fr, 1.45fr), table.header([], [Monetária expansionista], [Monetária contracionista]),
[Fiscal expansionista], [Demanda cresce muito; juros menores ou mistos; ganham os setores público e privado], [Demanda depende da dosagem; juros altos; aumenta o peso do setor público],
[Fiscal contracionista], [Demanda depende da dosagem; juros baixos; aumenta o peso do setor privado], [Demanda cai; juros altos no início; encolhem os dois setores])

O raciocínio é direto. Aperto fiscal reduz a necessidade de financiamento do governo; com juros baixos, o investimento privado ocupa o espaço. Na combinação oposta, gasto público alto com aperto monetário, os juros sobem e deslocam o setor privado.

Se o governo se endivida além do que o mercado aceita e o banco central compra a dívida, emitindo moeda, há *monetização* (#emph[money financing of a deficit]). O estímulo é maior e o risco de inflação também. Quando as decisões monetárias passam a ser ditadas pela necessidade de financiar o Tesouro, perde-se a âncora dos preços, situação chamada de dominância fiscal.

#mercado[
O Copom, do Banco Central do Brasil, faz oito reuniões por ano para decidir a meta da taxa Selic. A autonomia do Banco Central vem da Lei Complementar 179/2021, com mandatos de quatro anos para os dirigentes. Desde 2025 a meta de inflação é contínua, de 3%, com tolerância de 1,5 ponto percentual para mais ou para menos; considera-se descumprida quando o IPCA em doze meses fica fora da faixa por seis meses seguidos. O caso ilustra bem os conceitos, mas não cai na prova.
]

#resumo[
- Multiplicador monetário: $1 / "RR"$, um teto teórico.
- Juros nominais somam taxa real e inflação esperada (efeito Fisher).
- Inflação inesperada redistribui renda e distorce decisões; é mais custosa que a esperada.
- Comprar títulos, cortar a taxa básica ou reduzir o compulsório são medidas expansionistas.
- Quatro canais: taxas de mercado, preços de ativos, expectativas e câmbio.
- Taxa neutra é crescimento de tendência mais meta de inflação.
- Banco central eficaz: independente, crível e transparente.
- Meta de câmbio importa credibilidade, mas retira a autonomia dos juros.
- Armadilha da liquidez, deflação e reação dos juros longos limitam a política.
- Fiscal frouxa com monetária apertada aumenta o peso do setor público; o inverso favorece o setor privado.
]

#questoes((
(q: [Com razão de reservas de 12,5%, um depósito novo de \$ 2.000 permite, no máximo, depósitos totais de:],
 a: [\$ 14.000.], b: [\$ 16.000.], c: [\$ 25.000.],
 r: "B", e: [$"2.000" / "0,125" = "16.000"$. O valor 14.000 exclui o depósito inicial (é o que foi criado por empréstimos). O valor 25.000 multiplica por 12,5 em vez de dividir por 0,125.]),
(q: [O crescimento real de tendência é 1,8%, a meta de inflação é 2,5% e a taxa básica é 3,5%. A política monetária é:],
 a: [expansionista.], b: [neutra.], c: [contracionista.],
 r: "A", e: [A taxa neutra é $"1,8%" + "2,5%" = "4,3%"$, acima dos 3,5% vigentes. A alternativa C compara a taxa só com a meta de inflação. A B exigiria taxa básica de 4,3%.]),
(q: [Se um banco central vende títulos públicos no mercado aberto, mais provavelmente:],
 a: [as reservas dos bancos aumentam e os juros de curto prazo caem.],
 b: [as reservas dos bancos diminuem e os juros de curto prazo sobem.],
 c: [as reservas dos bancos diminuem e a moeda nacional se deprecia.],
 r: "B", e: [Quem compra os títulos paga ao banco central, e o dinheiro sai do sistema. A alternativa A descreve a compra de títulos. Em C, a primeira parte está certa, mas juros maiores tendem a apreciar a moeda.]),
(q: [Um país com câmbio atrelado à moeda de um parceiro passa a ter inflação maior que a dele. Para defender a paridade, o banco central deve:],
 a: [comprar a moeda nacional com reservas, o que eleva os juros internos.],
 b: [vender a moeda nacional, o que aumenta as reservas.],
 c: [manter os juros internos e deixar a moeda se depreciar.],
 r: "A", e: [A moeda sofre pressão de baixa; comprá-la reduz a oferta de moeda e aumenta os juros. A alternativa B aprofundaria a depreciação. A C equivale a abandonar a meta de câmbio.]),
(q: [Depois de um aumento da taxa básica, os juros longos caem. A explicação mais provável é que o mercado:],
 a: [espera inflação maior no futuro.],
 b: [espera inflação e crescimento menores no futuro.],
 c: [considera a política pouco crível.],
 r: "B", e: [Pelo efeito Fisher, inflação esperada menor reduz as taxas longas, o que ocorre quando o aperto é crível. Nas alternativas A e C, os juros longos tenderiam a subir.]),
(q: [A combinação de política fiscal contracionista e política monetária expansionista mais provavelmente leva a:],
 a: [juros mais altos e maior participação do setor público.],
 b: [juros mais altos e maior participação do setor privado.],
 c: [juros mais baixos e maior participação do setor privado.],
 r: "C", e: [O governo toma menos recursos e a moeda está mais folgada: os juros caem e o investimento privado ganha espaço. A alternativa A descreve a combinação oposta. A B acerta a composição, mas erra os juros.]),
(q: [Um banco central que pode escolher a taxa de juros, mas recebe do governo a meta de inflação, tem:],
 a: [independência operacional, mas não de metas.],
 b: [independência de metas, mas não operacional.],
 c: [independência operacional e de metas.],
 r: "A", e: [Escolher o instrumento é autonomia operacional; definir o objetivo seria independência de metas. As alternativas B e C atribuem ao banco central a definição da meta, que aqui é do governo.]),
(q: [Em uma armadilha da liquidez, o aumento da oferta de moeda:],
 a: [eleva a inflação esperada e os juros nominais.],
 b: [reduz os juros reais e estimula o investimento.],
 c: [é retido pelo público e tem pouco efeito sobre a demanda.],
 r: "C", e: [Com juros perto de zero, reter moeda não tem custo, e a expansão fica parada. As alternativas A e B descrevem o funcionamento usual da política, que deixa de operar nessa situação.]),
(q: [Em relação à inflação esperada, a inflação inesperada mais provavelmente:],
 a: [beneficia credores com contratos de taxa fixa.],
 b: [gera apenas custos de cardápio.],
 c: [transfere riqueza de credores para devedores.],
 r: "C", e: [O devedor paga com moeda que vale menos do que o contrato previa. A alternativa A inverte o sentido. Custos de cardápio (B) são típicos da inflação esperada e são os menores.]),
))
