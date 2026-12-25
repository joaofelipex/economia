#import "../estilo.typ": *
== Módulo 3 --- Emissão e negociação de ações

#objetivos[
- Separar as funções do mercado primário das do mercado secundário e descrever as formas de emissão.
- Comparar negociação em bolsa, fora de bolsa e em balcão quanto a preço, transparência e liquidez.
- Prever a execução de ordens em um livro de ofertas e medir o custo implícito da transação.
- Calcular retornos e preços de chamada de margem em compras alavancadas e vendas a descoberto.
- Calcular free float, volume médio diário e medidas derivadas de liquidez.
- Reconhecer os tipos de índices de ações e o viés de cada método de ponderação.
]

=== 3.1 Mercado primário

No *mercado primário* (#emph[primary market]) a empresa vende ações novas e recebe o dinheiro. É ali que a poupança vira investimento produtivo. No *mercado secundário* (#emph[secondary market]) os investidores negociam entre si ações que já existem, e o caixa da empresa não muda. Os dois dependem um do outro: ninguém compraria uma ação sem prazo na emissão se não esperasse poder vendê-la depois.

==== Formas de emissão

#table(columns: (1.25fr, 2.6fr),
  table.header([Forma], [Como funciona]),
  [Oferta inicial (#emph[initial public offering], IPO)], [Primeira venda ao público. Pode ter parte primária, com ações novas, e parte secundária, com ações dos sócios antigos],
  [Oferta subsequente (#emph[seasoned] ou #emph[follow-on offering])], [Empresa já listada vende mais ações, ao preço de referência do mercado],
  [Oferta de direitos (#emph[rights offering])], [Acionistas atuais recebem o direito de comprar ações novas, em geral com desconto, na proporção de sua participação],
  [Colocação privada (#emph[private placement])], [Venda direta a poucos investidores qualificados, com divulgação menor; quando a empresa é listada, chama-se PIPE],
  [Registro de prateleira (#emph[shelf registration])], [A empresa registra um volume e o vende aos poucos, conforme a oportunidade],
  [Listagem direta (#emph[direct listing])], [As ações existentes passam a ser negociadas sem garantia de colocação por bancos],
  [Companhia veículo (#emph[special purpose acquisition company], SPAC)], [Empresa sem operação capta em bolsa e depois se funde com uma empresa fechada, que se torna listada])

Na oferta tradicional, bancos de investimento coordenam a preparação do prospecto, apresentam a empresa a investidores e colhem intenções de compra em um processo chamado *formação do livro* (#emph[book building]). Na *garantia firme* (#emph[underwritten offering]), o banco compra a emissão pelo preço combinado e assume o risco de não vender tudo. Nos *melhores esforços* (#emph[best efforts]), atua como agente, e o risco de colocação fica com a empresa. A remuneração é o *spread de colocação*, diferença entre o preço ao público e o que a empresa recebe.

Há dois mecanismos frequentes de estabilidade. A *opção de lote suplementar* (#emph[greenshoe]) permite aos bancos vender mais ações que o previsto e, conforme o preço, comprá-las da empresa ou recomprá-las no mercado. A *restrição de venda* (#emph[lock-up]) impede que fundadores e executivos vendam durante alguns meses.

#exemplo("quanto entra na empresa em um IPO")[
A Casa Horizonte oferta 14 milhões de ações a \$~20: 10 milhões novas e 4 milhões do fundador. O spread de colocação é de 6%. Antes da oferta havia 40 milhões de ações. No primeiro dia, a ação fecha a \$~23.

- Caixa para a empresa: $10 times 20 times (1 - "0,06")$ = \$~188 milhões.
- Caixa para o fundador: $4 times 20 times "0,94"$ = \$~75,2 milhões. Esse valor não financia a empresa.
- Ações após a oferta: $40 + 10 = 50$ milhões. Quem tinha 10% e não vendeu passa a ter 8%.
- Valor de mercado no fechamento: $50 times 23$ = \$~1,15 bilhão.
- *Dinheiro deixado na mesa* (#emph[money left on the table]): $14 times (23 - 20)$ = \$~42 milhões, custo implícito da *subprecificação* (#emph[underpricing]) para quem vendeu.
]

==== Oferta de direitos e preço teórico

Quando a emissão é feita com desconto aos próprios acionistas, o preço cai no dia em que a ação passa a ser negociada sem o direito. O novo preço de equilíbrio é o *preço teórico ex-direitos* (#emph[theoretical ex-rights price], TERP), média ponderada do valor antigo e do dinheiro novo.

#exemplo("uma ação nova para cada quatro")[
A ação vale \$~20. A empresa oferece uma ação nova a \$~15 para cada quatro existentes.

$ "TERP" = (4 times 20 + 1 times 15) / 5 = 95 / 5 = "19,00" $

O direito de comprar uma ação nova vale $19 - 15$ = \$~4,00, ou \$~1,00 por ação antiga. O acionista que subscreve tem cinco ações de \$~19, isto é, \$~95, exatamente os \$~80 de antes mais os \$~15 que pagou. Quem vende o direito recebe \$~1,00 por ação e compensa a queda do preço. Só perde quem deixa o direito vencer sem usar nem vender.
]

=== 3.2 Mercado secundário

O secundário cumpre quatro funções. Dá *liquidez* ao investidor, o que reduz o retorno que ele exige e, portanto, o custo de capital da empresa. Produz *descoberta de preço* (#emph[price discovery]), reunindo a informação dispersa em um número observável. Permite *transferir risco* e ajustar carteiras. E fornece referência para decisões da empresa, como o preço de uma nova emissão, a remuneração em ações, a recompra e o uso de ações como moeda em aquisições.

Os mercados se organizam de formas distintas:

- *Dirigido por ordens* (#emph[order-driven]): compradores e vendedores enviam ordens a um livro, e regras definem o casamento. A prioridade é, em geral, do melhor preço e, entre ordens de mesmo preço, da que chegou primeiro.
- *Dirigido por cotações* (#emph[quote-driven] ou #emph[dealer market]): um intermediário, o *dealer*, cota preços de compra e venda e negocia com o próprio estoque. Sua remuneração é o spread.
- *Intermediado* (#emph[brokered market]): o corretor busca a contraparte para itens raros ou blocos grandes.

O casamento de ordens pode ser *contínuo*, durante o pregão, ou por *leilão* (#emph[call auction]), quando as ordens são acumuladas e executadas em um único momento e a um único preço. Os leilões de abertura e de fechamento concentram liquidez e reduzem a influência de ordens isoladas.

=== 3.3 Bolsa, fora de bolsa e balcão

#table(columns: (1fr, 1.4fr, 1.4fr, 1.4fr),
  table.header([Aspecto], [Bolsa (#emph[exchange])], [Fora de bolsa (#emph[off-exchange])], [Balcão (#emph[over-the-counter])]),
  [O que negocia], [Ações listadas, que cumprem requisitos], [As mesmas ações listadas, em outro local de execução], [Principalmente ações sem listagem em bolsa],
  [Como o preço se forma], [Livro central, ordens públicas], [Internalização por corretoras, plataformas alternativas, blocos negociados; costuma tomar como referência a cotação da bolsa], [Cotações de dealers e negociação bilateral],
  [Transparência antes do negócio], [Alta], [Baixa ou nula nas plataformas opacas (#emph[dark pools])], [Limitada],
  [Transparência depois do negócio], [Imediata], [Em geral há comunicação obrigatória], [Variável],
  [Liquidez típica], [Alta], [Alta para blocos, sem revelar a intenção], [Baixa, com spreads largos],
  [Exigências ao emissor], [Tamanho, dispersão, governança e divulgação], [As da listagem de origem], [Reduzidas])

O investidor institucional usa *plataformas opacas* para não revelar uma ordem grande: se o mercado souber que alguém quer comprar 2 milhões de ações, o preço sobe antes da execução. O custo coletivo é a fragmentação. Quando muito volume sai do livro público, a cotação visível passa a refletir menos ordens, e a descoberta de preço pode piorar.

No balcão, a ausência de listagem indica divulgação menos rigorosa e mais risco de manipulação, mas o mercado serve a empresas pequenas, a companhias que perderam a listagem e a recibos de depósito não patrocinados.

Após o negócio vêm a *compensação* (#emph[clearing]), que apura as obrigações de cada parte com a garantia de uma contraparte central, e a *liquidação* (#emph[settlement]), troca efetiva de ações por dinheiro. O prazo é indicado por T mais o número de dias úteis: os Estados Unidos adotam T+1 desde maio de 2024, e outros mercados ainda usam T+2. O prazo afeta a data ex-dividendo, estudada no módulo 4.

=== 3.4 Ordens e livro de ofertas

Uma ordem combina três tipos de instrução: como executar, por quanto tempo vale e como liquidar.

#table(columns: (1.15fr, 1.6fr, 1.5fr),
  table.header([Ordem], [Instrução], [Risco principal]),
  [A mercado (#emph[market order])], [Executar já, ao melhor preço disponível], [Preço incerto, sobretudo com pouca liquidez],
  [Limitada (#emph[limit order])], [Executar somente ao preço limite ou melhor], [Pode não ser executada],
  [Com gatilho (#emph[stop order])], [Fica inativa até o preço atingir o gatilho; depois vira ordem a mercado], [Execução pior que o gatilho em queda abrupta],
  [Gatilho com limite (#emph[stop-limit])], [Ao atingir o gatilho, vira ordem limitada], [Pode ficar sem execução quando mais se precisa],
  [Oculta ou iceberg (#emph[hidden], #emph[iceberg])], [Esconde toda ou parte da quantidade], [A parte oculta costuma perder a prioridade para as ordens visíveis de mesmo preço])

A validade pode ser do dia (#emph[day order]), até o cancelamento (#emph[good-till-cancelled]), imediata com cancelamento do saldo (#emph[immediate-or-cancel]) ou ligada ao fechamento. Uma ordem de venda com gatilho abaixo do preço atual protege uma posição comprada (#emph[stop-loss]); uma de compra com gatilho acima protege uma posição vendida.

#fig("05_acoes/figuras/livro_ofertas", [Livro de ofertas de uma ação fictícia. A melhor compra é 50,10 e a melhor venda, 50,20.])

#exemplo("executando 700 ações")[
Com o livro da figura, um investidor envia ordem *a mercado* para comprar 700 ações. Executa 300 a 50,20 e 400 a 50,25:

$ "preço médio" = (300 times "50,20" + 400 times "50,25") / 700 = "35.160" / 700 = "50,2286" $

O *spread cotado* (#emph[quoted spread]) é $"50,20" - "50,10" = "0,10"$, e o ponto médio é 50,15. O *spread efetivo* (#emph[effective spread]) é o dobro da distância entre o preço obtido e o ponto médio:

$ 2 times ("50,2286" - "50,15") = "0,157" $

Ele supera o spread cotado porque a ordem consumiu mais de um nível do livro. A diferença é o *impacto no preço* (#emph[price impact]).

Se a ordem fosse *limitada* a 50,22, executaria as 300 a 50,20, e as 400 restantes ficariam no livro como nova melhor compra. O investidor economiza no preço e aceita o risco de o mercado subir sem ele.
]

#prova[
Ordem a mercado garante execução, não preço; ordem limitada garante preço, não execução. Verifique também o lado: a ordem de compra a mercado encontra a melhor *venda* (#emph[ask]), e a de venda a mercado encontra a melhor *compra* (#emph[bid]). Uma ordem limitada que não pode ser executada de imediato fornece liquidez; uma ordem a mercado consome.
]

=== 3.5 Compra na margem e venda a descoberto

==== Compra na margem

Na *compra na margem* (#emph[margin purchase]) o investidor paga parte do preço e toma o resto emprestado da corretora, com as ações em garantia. A *margem inicial* (#emph[initial margin]) é a fração mínima de recursos próprios. A *alavancagem* (#emph[leverage ratio]) é o valor da posição dividido pelos recursos próprios: com margem inicial de 50%, é $1\/"0,50" = 2$.

#exemplo("retorno alavancado")[
Um investidor compra 500 ações a \$~40 com margem inicial de 50% e empréstimo a 6% ao ano. Um ano depois recebe dividendo de \$~0,80 por ação e vende a \$~46.

- Posição: \$~20.000; recursos próprios: \$~10.000; empréstimo: \$~10.000.
- Venda: $500 times 46$ = \$~23.000. Dividendos: \$~400. Juros: \$~600.
- Valor final: $"23.000" + 400 - "10.000" - 600$ = \$~12.800.

$ "retorno" = "12.800" / "10.000" - 1 = "28,0%" $

Sem alavancagem o retorno seria $("6,00" + "0,80")\/40 = "17,0%"$. A conferência é direta: $2 times "17%" - 1 times "6%" = "28%"$. Se a ação tivesse caído a \$~34, o retorno sem dívida seria $(-"6,00" + "0,80")\/40 = -"13,0%"$, e o alavancado, $2 times (-"13%") - "6%" = -"32,0%"$.
]

A *margem de manutenção* (#emph[maintenance margin]) é a fração mínima de recursos próprios depois da compra. Se o preço cai e a fração fica abaixo dela, a corretora faz uma *chamada de margem* (#emph[margin call]): o investidor deposita recursos ou tem ações vendidas. Com preço inicial $P_0$, margem inicial $"IM"$ e margem de manutenção $"MM"$, a fração própria ao preço $P$ é $(P - P_0 (1 - "IM"))\/P$. Igualando a $"MM"$:

$ P_"chamada" = P_0 times (1 - "IM") / (1 - "MM") $

Com $P_0$ de \$~40, margem inicial de 50% e de manutenção de 30%, a chamada ocorre abaixo de $40 times "0,50"\/"0,70"$ = \$~28,57. Verifique: a esse preço, a dívida de \$~20 por ação deixa \$~8,57 de recursos próprios, exatamente 30% de 28,57.

==== Venda a descoberto

Na *venda a descoberto* (#emph[short sale]) o investidor vende uma ação que tomou emprestada e espera recomprá-la mais barata. Ele deposita margem, paga ao dono da ação todos os dividendos do período (#emph[payments in lieu]) e a taxa de empréstimo. O ganho máximo é de 100% do preço de venda; a perda não tem teto, porque o preço pode subir indefinidamente. O emprestador pode pedir a ação de volta, e uma corrida simultânea de vendidos para recomprar gera o #emph[short squeeze].

A chamada de margem agora ocorre na alta. A garantia por ação é o valor da venda mais a margem, $P_0 (1 + "IM")$, e a dívida é o preço corrente:

$ P_"chamada" = P_0 times (1 + "IM") / (1 + "MM") $

#exemplo("vendendo 200 ações a descoberto")[
O investidor vende 200 ações a \$~60, com margem inicial de 50% e de manutenção de 30%. Recompra a \$~51 depois de a ação pagar dividendo de \$~1,00.

- Resultado: $200 times (60 - 51 - 1)$ = \$~1.600.
- Margem depositada: $"50%" times "12.000"$ = \$~6.000. Retorno: $"1.600"\/"6.000" = "26,7%"$, antes de taxas de empréstimo e juros.
- Preço de chamada: $60 times "1,50"\/"1,30"$ = \$~69,23. Acima dele, a margem fica insuficiente.
]

#atencao[
As duas fórmulas de chamada se parecem, mas os sinais mudam. Na compra, o preço de chamada é menor que o inicial e usa $1 - "IM"$ sobre $1 - "MM"$. Na venda a descoberto, é maior e usa $1 + "IM"$ sobre $1 + "MM"$. Se a resposta estiver do lado errado do preço inicial, a fórmula foi trocada. A versão da compra ignora juros acumulados e dividendos.
]

#calculadora[
Retorno alavancado em uma linha: `500 × 46 + 400 − 10000 − 600 =` resulta em 12.800; em seguida `÷ 10000 − 1 =` resulta em 0,28. Nessa ordem o resultado é o mesmo nos dois modos da calculadora. Quando a conta tiver soma antes de produto, use o modo algébrico (`2nd` `FORMAT`, opção `AOS`), que respeita a precedência; no modo `Chn`, faça cada produto em separado.
]

=== 3.6 Medidas de liquidez

*Liquidez* é a capacidade de negociar rapidamente quantidades relevantes a preço próximo do valor corrente. Como tem várias dimensões, é medida por vários números.

#definicao("free float")[
Quantidade de ações em circulação disponível para negociação pelo público. Obtém-se subtraindo das ações em circulação as que pertencem a controladores, administradores, governos, participações estratégicas e as sujeitas a restrição de venda. A versão percentual divide o resultado pelas ações em circulação.
]

As ações em tesouraria já estão fora das ações em circulação e não devem ser subtraídas de novo. O *volume médio diário* (#emph[average daily volume], ADV) é a soma das ações negociadas em um período dividida pelo número de pregões. Multiplicado pelo preço, dá o volume financeiro médio, melhor para comparar empresas de preços diferentes.

#exemplo("float, volume e tempo para montar a posição")[
A Nova Trilha tem 250 milhões de ações em circulação: 90 milhões com fundadores, 35 milhões com o governo e 15 milhões em restrição de venda. Nos últimos cinco pregões, negociou 1,2; 0,9; 1,5; 1,1 e 0,8 milhões de ações, ao preço médio de \$~18. Há 5,5 milhões de ações vendidas a descoberto.

- *Float*: $250 - 90 - 35 - 15 = 110$ milhões, ou $110\/250 = "44%"$.
- *ADV*: $"5,5"\/5 = "1,1"$ milhão de ações, cerca de \$~19,8 milhões por dia.
- *Giro* (#emph[turnover]) diário sobre o float: $"1,1"\/110 = "1,0%"$.
- *Dias para comprar* 3,3 milhões de ações, sem passar de 15% do volume: $"3,3"\/("0,15" times "1,1") = 20$ pregões.
- *Dias para cobrir* (#emph[days to cover]) a posição vendida: $"5,5"\/"1,1" = 5$ pregões; ela equivale a 5% do float.
]

Outras medidas completam o quadro: o spread em percentual do ponto médio, que é $"0,10"\/"50,15" = "0,20%"$ no livro da seção anterior; a *profundidade* (#emph[depth]), quantidade disponível nos melhores preços; e o impacto de ordens grandes. Float pequeno costuma significar maior volatilidade e menor peso em índices ajustados por float. Em geral, empresas grandes, com muitos acionistas e cobertura de analistas, têm maior liquidez.

=== 3.7 Índices de ações

Um *índice de ações* (#emph[equity index]) mede o desempenho de um conjunto definido de papéis. Serve de termômetro do mercado, de referência para avaliar gestores (#emph[benchmark]), de base para fundos e derivativos e de aproximação para a carteira de mercado em modelos de risco.

Quanto ao universo, há índices de *mercado amplo* (#emph[broad market]), que cobrem a maior parte do valor de um país; de *vários mercados* (#emph[multi-market]), por região ou grau de desenvolvimento; de *setor* (#emph[sector]); e de *estilo* (#emph[style]), por tamanho da empresa e perfil de valor ou crescimento. Quanto ao retorno, o índice de *preço* (#emph[price return]) considera apenas cotações, e o de *retorno total* (#emph[total return]) supõe reinvestimento dos dividendos. Se um índice de preço vai de 2.000 a 2.100 e os dividendos somam 40 pontos, o retorno é de 5% em preço e de 7% no total.

Quanto à ponderação, o método define o que o índice realmente mede:

#table(columns: (1.1fr, 1.45fr, 1.75fr),
  table.header([Ponderação], [Peso de cada ação], [Vantagem e viés]),
  [Preço (#emph[price-weighted])], [Preço dividido pela soma dos preços], [Simples; ações caras dominam sem razão econômica; desdobramento altera pesos e exige ajuste do divisor],
  [Igual (#emph[equal-weighted])], [Um sobre o número de ações], [Diversifica; favorece empresas pequenas; exige rebalanceamento constante],
  [Valor de mercado (#emph[market-cap-weighted])], [Valor da empresa sobre a soma dos valores], [Reflete o investidor médio e se ajusta sozinho; ações que subiram ganham peso],
  [Valor ajustado por float (#emph[float-adjusted])], [Valor das ações disponíveis sobre o total disponível], [Igual ao anterior, mas replicável na prática; é o padrão dos grandes índices],
  [Fundamentos (#emph[fundamental-weighted])], [Tamanho contábil: vendas, lucro, dividendos, patrimônio], [Independe do preço; tende ao estilo valor e tem efeito contrário à tendência])

#exemplo("uma cesta, quatro retornos")[
#table(columns: (0.6fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  table.header([Ação], [Preço inicial], [Preço final], [Retorno], [Ações (milhões)], [Float]),
  [A], [10], [12], [$"20%"$], [100], [90%],
  [B], [50], [45], [$-"10%"$], [40], [50%],
  [C], [100], [104], [$"4%"$], [30], [60%])

- *Preço*: soma de 160 para 161, ou $"0,63%"$. A ação C pesa 62,5% só porque custa mais.
- *Igual*: $("20%" - "10%" + "4%")\/3 = "4,67%"$.
- *Valor de mercado*: de $"1.000" + "2.000" + "3.000" = "6.000"$ para $"1.200" + "1.800" + "3.120" = "6.120"$, ou $"2,00%"$.
- *Ajustado por float*: de $900 + "1.000" + "1.800" = "3.700"$ para $"1.080" + 900 + "1.872" = "3.852"$, ou $"4,11%"$.

A mesma cesta rendeu de 0,63% a 4,67%, conforme o método. Antes de comparar um fundo com um índice, veja como o índice é ponderado.
]

A manutenção envolve dois processos. O *rebalanceamento* (#emph[rebalancing]) devolve os pesos à regra e é essencial no índice de pesos iguais. A *reconstituição* (#emph[reconstitution]) troca os componentes. Ações incluídas tendem a sofrer pressão de compra dos fundos que replicam o índice, e as excluídas, pressão de venda.

#mercado[
O Ibovespa é um índice de retorno total, ponderado pelo valor de mercado do free float, com limite de peso por empresa e revisão a cada quatro meses. Comparar um fundo com o Ibovespa, portanto, já inclui os dividendos, ao contrário do que ocorre com a versão mais citada de vários índices estrangeiros, que é de preço. Isso não é cobrado na prova.
]

#resumo[
- Primário: ação nova e caixa para a empresa. Secundário: troca entre investidores, liquidez e preço.
- Na garantia firme o banco assume o risco de colocação; nos melhores esforços, a empresa.
- Fora de bolsa se negociam ações listadas com menos transparência; no balcão, sobretudo as sem listagem.
- Ordem a mercado garante execução; ordem limitada garante preço.
- A alavancagem multiplica o retorno, para cima e para baixo, descontados os juros.
- Chamada de margem na compra: $P_0 (1 - "IM")\/(1 - "MM")$; na venda a descoberto: $P_0 (1 + "IM")\/(1 + "MM")$.
- Free float exclui controladores, governo e ações com restrição; ADV é a média de ações negociadas por dia.
- O método de ponderação determina o viés: preço favorece ações caras, pesos iguais favorecem empresas pequenas, valor de mercado favorece as que subiram.
]

#questoes((
  (q: [Em uma oferta inicial de 12 milhões de ações a \$~25, 9 milhões são novas e 3 milhões pertencem a um fundo. O spread de colocação é de 5%. A empresa recebe um valor mais próximo de:],
   a: [\$~213,8 milhões.], b: [\$~225,0 milhões.], c: [\$~285,0 milhões.], r: "A",
   e: [Só as ações novas geram caixa: $9 times 25 times "0,95" = "213,75"$. B esquece o spread. C inclui a parte vendida pelo fundo, $12 times 25 times "0,95"$.]),
  (q: [Uma ação cotada a \$~30 tem oferta de direitos de uma ação nova a \$~21 para cada cinco existentes. O preço teórico ex-direitos é mais próximo de:],
   a: [\$~25,50.], b: [\$~28,20.], c: [\$~28,50.], r: "C",
   e: [$(5 times 30 + 21)\/6 = 171\/6 = "28,50"$. A é a média simples entre 30 e 21, sem ponderar pela proporção. B resulta de dividir o desconto de \$~9 por 5 e não por 6, $30 - "1,80"$.]),
  (q: [Um gestor precisa vender um bloco grande de uma ação listada e quer evitar que o mercado perceba sua intenção. O local mais adequado é:],
   a: [o livro público da bolsa, com ordem a mercado.], b: [uma plataforma opaca fora de bolsa.], c: [uma oferta subsequente no mercado primário.], r: "B",
   e: [A plataforma opaca não exibe ordens antes da execução. A revela a quantidade ao consumir vários níveis do livro e aumenta o impacto. C é venda de ações pela empresa ou oferta registrada, com divulgação ampla.]),
  (q: [Um investidor compra a \$~80 com margem inicial de 45% e margem de manutenção de 25%. Ignorando juros e dividendos, a chamada de margem ocorre quando o preço fica abaixo de:],
   a: [\$~48,00.], b: [\$~58,67.], c: [\$~60,00.], r: "B",
   e: [$80 times (1 - "0,45")\/(1 - "0,25") = 44\/"0,75" = "58,67"$. A usa a margem inicial no lugar da fração emprestada: $80 times "0,45"\/"0,75"$. C aplica a queda de 25% diretamente ao preço.]),
  (q: [Um livro tem vendas de 200 ações a 15,00, 300 a 15,05 e 1.000 a 15,20. Uma ordem limitada de compra de 800 ações a 15,10 resultará em:],
   a: [nenhuma execução imediata, pois faltam ações até o limite.], b: [execução de 800 ações, 300 delas a 15,20.], c: [execução de 500 ações, com saldo de 300 no livro.], r: "C",
   e: [Executam as ofertas até o limite: 200 e 300. O saldo de 300 vira ordem de compra a 15,10. A só ocorreria com instrução de executar tudo ou nada. B descreve a ordem a mercado.]),
  (q: [Uma empresa tem 400 milhões de ações emitidas, 20 milhões em tesouraria, 150 milhões com a família controladora e 40 milhões com um fundo soberano estratégico. O free float é mais próximo de:],
   a: [50,0% das ações em circulação.], b: [52,5% das ações em circulação.], c: [55,3% das ações em circulação.], r: "A",
   e: [Em circulação: $400 - 20 = 380$. Float: $380 - 150 - 40 = 190$, ou 50,0%. B não desconta a tesouraria: $210\/400$. C usa 210 sobre 380, sem retirar a tesouraria do numerador.]),
  (q: [Um investidor vende a descoberto 100 ações a \$~45, com margem inicial de 50%, e recompra a \$~49 após a ação pagar \$~0,50 de dividendo. O retorno sobre a margem é mais próximo de:],
   a: [$-"20,0%"$.], b: [$-"17,8%"$.], c: [$-"15,6%"$.], r: "A",
   e: [Resultado por ação: $45 - 49 - "0,50" = -"4,50"$. Margem por ação: \$~22,50. Retorno: $-"20,0%"$. B esquece o dividendo, que o vendido paga ao dono. C soma o dividendo como se o vendido o recebesse.]),
  (q: [Uma ação de preço alto em um índice ponderado por preço passa por desdobramento de 4 para 1. Mantido o divisor correto, o efeito é que:],
   a: [o nível do índice cai na data do desdobramento.], b: [o peso dessa ação no índice diminui.], c: [o peso de todas as ações permanece igual.], r: "B",
   e: [O divisor é ajustado para que o nível não mude, mas o preço menor reduz o peso da ação. A ignora o ajuste do divisor. C valeria para um índice ponderado por valor de mercado, que não é afetado por desdobramento.]),
  (q: [Em comparação com um índice ponderado por valor de mercado, um índice de pesos iguais com as mesmas ações:],
   a: [exige menos negociação para ser replicado.], b: [dá mais peso às ações que mais subiram.], c: [tem maior exposição a empresas pequenas.], r: "C",
   e: [Todas recebem o mesmo peso, o que eleva a parcela das menores. A é falsa: os pesos se afastam da igualdade a cada variação de preço e pedem rebalanceamento. B descreve a ponderação por valor de mercado.]),
))
