#import "../estilo.typ": *
== Módulo 4 --- Arbitragem, replicação e custo de carregamento

#objetivos[
- Enunciar o princípio da ausência de arbitragem e usá-lo para identificar preços incoerentes.
- Construir carteiras que replicam um contrato a termo e as posições derivadas dessa igualdade.
- Obter o preço a termo de ativos sem renda, com renda, com custo de armazenagem e de moedas.
- Montar a operação que explora um preço a termo alto ou baixo demais.
- Explicar por que o preço a termo não é, em geral, uma previsão do preço à vista futuro.
]

=== 4.1 A lei do preço único

Suponha que a mesma barra de metal seja vendida por \$100 em uma sala e por \$103 na sala ao lado. Alguém comprará na primeira e venderá na segunda até que os preços se igualem. Esse lucro, sem risco e sem capital próprio, é a *arbitragem* (#emph[arbitrage]), e a concorrência por ele é o que o faz desaparecer.

#proposicao("ausência de arbitragem")[Em equilíbrio, dois conjuntos de fluxos de caixa idênticos em todos os cenários têm o mesmo preço hoje. Em consequência, uma carteira sem risco rende a taxa livre de risco $r$.]

Uma oportunidade de arbitragem aparece de duas formas:

+ dois ativos com os mesmos fluxos futuros são negociados a preços diferentes;
+ um ativo com preço futuro *conhecido* não custa hoje o valor presente desse preço à taxa livre de risco.

O segundo caso é o que mais interessa aqui. Um derivativo tem resultado incerto quando visto sozinho, mas pode formar com o subjacente uma combinação de resultado *certo*. Dessa combinação sai o preço.

O argumento supõe que os participantes tomam e emprestam à taxa livre de risco, vendem a descoberto com uso dos recursos e pagam custos desprezíveis. Quando isso não vale, o preço único dá lugar a uma *faixa* de preços dentro da qual ninguém consegue lucrar.

=== 4.2 Replicação

#definicao("replicação")[Construção (#emph[replication]) de uma carteira que reproduz os fluxos de caixa de um instrumento em todos os cenários. Se os fluxos coincidem, os custos também devem coincidir.]

Considere quem quer ter o ativo em $T$. Há dois caminhos. O primeiro é comprar a termo: nada se paga hoje e paga-se $F_0 (T)$ em $T$. O segundo é tomar $S_0$ emprestado, comprar o ativo agora e pagar a dívida em $T$, no valor de $S_0 (1+r)^T$. Nos dois casos, o investidor não gasta nada hoje e termina com o ativo em $T$. O resultado final é $S_T - F_0 (T)$ no primeiro e $S_T - S_0 (1+r)^T$ no segundo. Como o custo inicial é igual, os resultados precisam ser iguais:

$ F_0 (T) = S_0 (1+r)^T $

Escrita em palavras, a relação é *ativo comprado = termo comprado + aplicação livre de risco*. Rearranjá-la fornece três receitas.

#table(columns: (1.4fr, 2fr, 1.7fr),
  table.header([Posição desejada], [Combinação que a replica], [Uso típico]),
  [Termo comprado], [Ativo comprado + empréstimo tomado], [#emph[Dealer] que protege um termo vendido],
  [Ativo comprado], [Termo comprado + aplicação sem risco], [Exposição ao ativo sem comprá-lo],
  [Aplicação sem risco], [Ativo comprado + termo vendido], [Hedge perfeito: rende $r$],
)

A terceira linha é a mais instrutiva. Quem possui o ativo e o vende a termo já não corre risco de preço. Logo, não pode receber mais que a taxa livre de risco.

=== 4.3 Explorando um preço errado

==== Preço a termo alto demais: #emph[cash and carry]

Se $F_0 (T) > S_0 (1+r)^T$, o termo está caro em relação à réplica. Vende-se o caro e compra-se o barato: vender a termo, tomar dinheiro emprestado e comprar o ativo.

==== Preço a termo baixo demais: #emph[reverse cash and carry]

Se $F_0 (T) < S_0 (1+r)^T$, faz-se o oposto: comprar a termo, vender o ativo a descoberto e aplicar os recursos.

#exemplo("arbitragem com um metal sem renda nem custo")[
O preço à vista é $S_0 = "240"$, a taxa livre de risco é 5% ao ano e o prazo é de nove meses.

*Preço sem arbitragem*: $F_0 = "240" times "1,05"^"0,75" = "248,94"$.

*Caso 1: o mercado cota 252.* Hoje, o arbitrador toma 240 emprestados, compra o metal e o vende a termo por 252. Fluxo líquido: zero. Em nove meses, entrega o metal, recebe 252 e paga $"240" times "1,05"^"0,75" = "248,94"$. Lucro certo: \$3,06 por unidade, qualquer que seja o preço à vista.

*Caso 2: o mercado cota 246.* Hoje, vende o metal a descoberto por 240, aplica o dinheiro e compra a termo por 246. Em nove meses, resgata 248,94, paga 246 pelo metal e o devolve. Lucro certo: \$2,94 por unidade.
]

#fig("07_derivativos/figuras/cash_and_carry", [Operação de #emph[cash and carry] do caso 1. O preço à vista no vencimento não aparece em nenhum quadro: ele não afeta o resultado.], largura: 88%)

Ao vender a termo e comprar à vista, os arbitradores derrubam o primeiro preço e elevam o segundo, até que a igualdade volte a valer. A arbitragem não é um ganho extra que o modelo supõe existir: é a força que justifica a fórmula.

=== 4.4 Custo de carregamento

O exemplo anterior tinha um único custo: o dinheiro parado no ativo. Na prática, quem carrega o ativo até $T$ pode receber benefícios e incorrer em outros gastos.

#definicao("custo de carregamento")[Saldo (#emph[cost of carry]) entre os custos de manter o ativo, incluídos o custo de oportunidade do capital e a armazenagem, e os benefícios de possuí-lo, monetários ou não.]

O comprador a termo não recebe dividendos nem paga o armazém. O preço a termo deve compensá-lo pelo benefício que perde e cobrar dele o custo que evita. Com $"PV"_0 (I)$ para o valor presente dos benefícios (#emph[income]) e $"PV"_0 (C)$ para o dos custos (#emph[costs]):

$ F_0 (T) = [S_0 - "PV"_0 (I) + "PV"_0 (C)] (1+r)^T $

Quando custos e benefícios são proporcionais ao preço e pagos continuamente, a taxas $c$ e $i$, a forma contínua é mais simples:

$ F_0 (T) = S_0 e^((r + c - i) T) $

A regra de sinal dispensa memorização: *custos elevam o preço a termo; benefícios o reduzem*. Se os benefícios superam custos e juros, o preço a termo fica abaixo do preço à vista.

#table(columns: (1.15fr, 1.9fr, 1.6fr),
  table.header([Subjacente], [Benefícios], [Custos além dos juros]),
  [Ações e índices], [Dividendos], [Desprezíveis],
  [Títulos de renda fixa], [Cupons], [Desprezíveis],
  [Moedas], [Juros da moeda detida], [Desprezíveis],
  [Commodities], [Rendimento de conveniência], [Armazenagem, seguro, deterioração],
)

#exemplo("ação que paga dividendos")[
A ação da Celulose Imbuia vale \$85 e pagará \$1,20 em três meses e \$1,20 em nove meses. A taxa é de 6% e o termo vence em um ano.

$ "PV"_0 (I) = "1,20" / "1,06"^"0,25" + "1,20" / "1,06"^"0,75" = "1,1826" + "1,1487" = "2,3313" $

$ F_0 (1) = ("85" - "2,3313") times "1,06" = "87,63" $

Sem os dividendos, o preço seria $"85" times "1,06" = "90,10"$. A diferença de 2,47 é o valor futuro dos dividendos que o comprador a termo não receberá.
]

#exemplo("índice com rendimento contínuo")[
Um índice está em 3.200 pontos, a taxa contínua é 4,5% e o rendimento de dividendos contínuo é 1,8%. Para seis meses:

$ F_0 = "3.200" times e^(("0,045" - "0,018") times "0,5") = "3.200" times e^"0,0135" = "3.243,49" $
]

==== Commodities e rendimento de conveniência

Ter o produto em estoque pode valer mais que ter um contrato que o entregará depois. Uma refinaria que ficar sem petróleo para. Esse benefício não monetário é o *rendimento de conveniência* (#emph[convenience yield]), alto quando os estoques estão baixos e quase nulo quando sobram. Como não é observável, costuma ser *inferido* da distância entre o preço a termo e o que ele seria só com juros e armazenagem.

#exemplo("rendimento de conveniência implícito")[
Uma commodity vale \$520, a taxa é 4%, e armazená-la por seis meses custa \$8, pagos no início.

*Preço com juros e armazenagem*: $("520" + "8") times "1,04"^"0,5" = "538,46"$.

*Preço observado*: \$525.

O valor presente do benefício implícito é o que iguala os dois lados:

$ "PV"_0 (I) = "528" - "525" / "1,04"^"0,5" = "528" - "514,80" = "13,20" $

Quem tem a commodity aceita carregá-la, mesmo com o preço a termo aparentemente baixo, porque a posse vale \$13,20 no período. Por isso o preço de 525 *não* é uma oportunidade de arbitragem: para explorá-la seria preciso tomar emprestado um produto que ninguém quer ceder.
]

Quando o preço a termo fica acima do preço à vista, diz-se que o mercado está em #emph[contango]\; quando fica abaixo, em #emph[backwardation]. O segundo caso indica benefício de posse elevado, em geral por escassez no curto prazo.

==== Câmbio a termo

Uma moeda também rende: quem a detém pode aplicá-la à taxa de seu país. Seja $S$ a cotação em *moeda de preço por moeda base*, por exemplo dólares por euro. Então a taxa da moeda base funciona como benefício e a taxa da moeda de preço, como custo do capital. Chamando-as de $r_b$ e $r_p$:

$ F_0 = S_0 (1 + r_p)^T / (1 + r_b)^T quad quad "ou, com capitalização contínua," quad quad F_0 = S_0 e^((r_p - r_b) T) $

#exemplo("câmbio a termo")[
O euro vale 1,2500 dólar à vista. As taxas contínuas são 5% em dólares e 3% em euros. Para um ano:

$ F_0 = "1,2500" times e^("0,05" - "0,03") = "1,2753" $

O euro, moeda de juro menor, é negociado com *prêmio* (#emph[premium]) a termo. Se não fosse assim, bastaria converter euros em dólares, aplicar a 5% e travar a volta.

Com taxas efetivas em vez de contínuas, $"1,2500" times "1,05"\/"1,03" = "1,2743"$. A diferença vem apenas da convenção de capitalização, portanto leia o enunciado antes de escolher a fórmula.
]

#prova[
Erro mais frequente em câmbio: inverter as taxas. Confira pelo sinal. A moeda com juro *mais alto* tem *desconto* a termo; se sua conta deu prêmio para ela, troque numerador e denominador. A lógica é a mesma da paridade coberta de juros vista em Economia.
]

#calculadora[
Para $"240" times "1,05"^"0,75"$: digite 1,05 #box[`[y^x]`], 0,75 #box[`[=]`], #box[`[×]`] 240 #box[`[=]`]. Para $"1,25" times e^"0,02"$: digite 0,02, #box[`[2nd]`] #box[`[e^x]`], #box[`[×]`] 1,25 #box[`[=]`].
]

=== 4.5 Preço a termo e preço esperado

É natural pensar que o preço a termo seja a aposta do mercado sobre o preço futuro. A replicação mostra que não: em nenhum ponto da dedução entrou uma opinião sobre $S_T$. O preço a termo depende apenas do preço à vista e do custo de carregamento.

O preço à vista de hoje, por sua vez, é o valor esperado de $S_T$ descontado a uma taxa que inclui o prêmio de risco $lambda$ do ativo:

$ S_0 = E(S_T) / (1 + r + lambda)^T quad "enquanto" quad S_0 = (F_0 (T)) / (1 + r)^T $

Se $lambda > 0$, então $E(S_T) > F_0 (T)$. O comprador a termo espera ganhar a diferença, mas ela é a remuneração do risco que ele assumiu, e não um erro de preço. Quando $lambda = 0$, os dois números coincidem. Note que o investidor que carrega o ativo com proteção a termo troca $E(S_T)$ incerto por $F_0 (T)$ certo e, por abrir mão do risco, recebe só $r$.

#exemplo("dois números, dois significados")[
Um ativo sem renda vale \$240, a taxa livre de risco é 5% e o retorno exigido é 9%.

Preço a termo de um ano: $"240" times "1,05" = "252,00"$.

Preço à vista esperado: $"240" times "1,09" = "261,60"$.

Um analista que espera 261,60 *não* encontrou arbitragem no termo a 252. Encontrou o prêmio de risco de \$9,60. Se o preço em um ano for 230, a posição comprada a termo perderá 22.
]

#atencao[
Uma opinião sobre o preço futuro nunca justifica, sozinha, a palavra arbitragem. Arbitragem exige lucro em *todos* os cenários e nenhum investimento líquido. Se existe um cenário de perda, trata-se de especulação.
]

#resumo[
- Fluxos idênticos têm preços idênticos; carteira sem risco rende a taxa livre de risco.
- Termo comprado equivale a comprar o ativo com dinheiro emprestado.
- Sem custos nem benefícios, $F_0 (T) = S_0 (1+r)^T$.
- Benefícios reduzem o preço a termo; custos o elevam.
- Termo caro: vender a termo e carregar o ativo. Termo barato: comprar a termo e vender o ativo a descoberto.
- O rendimento de conveniência é o benefício não monetário de ter a commodity e cresce com a escassez.
- No câmbio, a moeda de juro mais alto tem desconto a termo.
- O preço a termo não é previsão: com prêmio de risco positivo, fica abaixo do preço à vista esperado.
]

#questoes((
  (q: [Um ativo sem renda nem custos vale \$150. A taxa livre de risco é 4% ao ano. O preço a termo sem arbitragem para seis meses está mais próximo de:],
   a: [\$147,09.], b: [\$152,97.], c: [\$156,00.], r: "B",
   e: [$"150" times "1,04"^"0,5" = "152,97"$. A desconta em vez de capitalizar. C usa um ano inteiro.]),
  (q: [Nas condições da questão anterior, o preço a termo de mercado é \$155. O arbitrador deve:],
   a: [comprar a termo, vender o ativo a descoberto e aplicar os recursos.], b: [comprar a termo e tomar recursos emprestados para comprar o ativo.], c: [vender a termo e tomar recursos emprestados para comprar o ativo.], r: "C",
   e: [O termo está caro (155 contra 152,97): vende-se o termo e carrega-se o ativo. A é a operação para termo barato. B fica comprada nas duas pontas, o que dobra a exposição em vez de eliminá-la.]),
  (q: [Mantidos os demais fatores, o preço a termo de uma commodity diminui quando aumenta:],
   a: [o rendimento de conveniência.], b: [o custo de armazenagem.], c: [a taxa livre de risco.], r: "A",
   e: [O rendimento de conveniência é um benefício de posse, e benefícios reduzem o preço a termo. Armazenagem e juros são custos de carregamento e o elevam.]),
  (q: [Uma ação vale \$64 e pagará dividendo de \$2,00 em seis meses. A taxa livre de risco é 5%. O preço a termo de um ano está mais próximo de:],
   a: [\$62,05.], b: [\$65,15.], c: [\$67,20.], r: "B",
   e: [$"PV"(I) = "2"\/"1,05"^"0,5" = "1,9518"$ e $("64" - "1,9518") times "1,05" = "65,15"$. A subtrai o valor presente do dividendo, mas esquece de capitalizar o resultado até o vencimento. C ignora o dividendo.]),
  (q: [A cotação à vista é de 0,8000 libra por dólar. As taxas anuais contínuas são 4% em libras e 6% em dólares. O câmbio a termo de um ano, em libras por dólar, está mais próximo de:],
   a: [0,7842.], b: [0,8000.], c: [0,8162.], r: "A",
   e: [A moeda base é o dólar, com juro maior e, portanto, com desconto: $"0,8000" times e^("0,04" - "0,06") = "0,7842"$. C inverte as taxas. B ignora o diferencial de juros.]),
  (q: [Um investidor possui um ativo sem renda e o vende a termo ao preço sem arbitragem. O retorno da posição combinada até o vencimento é:],
   a: [igual ao retorno esperado do ativo.], b: [zero, porque os riscos se anulam.], c: [igual à taxa livre de risco.], r: "C",
   e: [O investidor paga $S_0$ e recebe com certeza $S_0 (1+r)^T$. A valeria para a posição sem proteção. B confunde ausência de risco com ausência de retorno.]),
  (q: [Se investidores exigem prêmio de risco positivo para deter um ativo sem renda, o preço a termo é mais provavelmente:],
   a: [menor que o preço à vista esperado no vencimento.], b: [igual ao preço à vista esperado no vencimento.], c: [maior que o preço à vista esperado no vencimento.], r: "A",
   e: [O termo cresce à taxa $r$, e o preço esperado, a $r + lambda$. Com $lambda > 0$, o termo fica abaixo. B exigiria prêmio de risco nulo; C, prêmio negativo.]),
  (q: [Um arbitrador compra um ativo sem renda por \$80 com dinheiro emprestado a 5% ao ano e o vende a termo de um ano por \$85,50. No vencimento, o ativo vale \$70. O resultado do arbitrador é:],
   a: [−\$10,00.], b: [\$1,50.], c: [\$5,50.], r: "B",
   e: [Recebe 85,50 pela entrega e paga $"80" times "1,05" = "84,00"$, com lucro de 1,50 em qualquer cenário. A considera a queda do ativo e esquece que o preço de venda está travado. C ignora os juros.]),
  (q: [O preço a termo de uma commodity armazenável está abaixo do preço à vista. A explicação mais adequada é que:],
   a: [existe necessariamente uma arbitragem.], b: [os benefícios de possuir o produto superam os custos de financiá-lo e armazená-lo.], c: [os custos de armazenagem são altos.], r: "B",
   e: [Benefícios maiores que custos produzem $F_0 < S_0$, situação de #emph[backwardation]. A ignora o rendimento de conveniência. C teria o efeito contrário, pois armazenagem eleva o preço a termo.]),
))
