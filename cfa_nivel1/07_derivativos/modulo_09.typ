#import "../estilo.typ": *
== Módulo 9 --- Paridade put-call e posições sintéticas

#objetivos[
- Demonstrar a paridade put-call comparando duas carteiras no vencimento.
- Calcular um dos quatro instrumentos a partir dos outros três.
- Montar posições sintéticas e a arbitragem que corrige um desvio.
- Estender a relação a contratos a termo.
- Interpretar ações e dívida de uma empresa como posições em opções.
]

=== 9.1 Duas carteiras, um só resultado

Considere um investidor que quer se beneficiar da alta de uma ação e ter um piso para a carteira. Há duas maneiras de fazer isso.

- *Put protetora* (#emph[protective put]): comprar a ação e uma put com exercício $X$.
- *Call fiduciária* (#emph[fiduciary call]): comprar uma call com exercício $X$ e um título sem cupom e sem risco que paga $X$ no vencimento.

Compare os valores em $T$:

#table(columns: (1.8fr, 1.2fr, 1.2fr),
  table.header([Valor no vencimento], [$S_T <= X$], [$S_T > X$]),
  [Ação], [$S_T$], [$S_T$],
  [Put], [$X - S_T$], [0],
  [*Put protetora*], [$X$], [$S_T$],
  [Call], [0], [$S_T - X$],
  [Título sem risco], [$X$], [$X$],
  [*Call fiduciária*], [$X$], [$S_T$],
)

As duas carteiras valem o maior entre $X$ e $S_T$, em qualquer cenário. Pela lei do preço único, custam o mesmo hoje.

#proposicao("paridade put-call")[Para opções europeias com o mesmo ativo sem renda, o mesmo exercício e o mesmo vencimento (#emph[put--call parity]):
$ S_0 + p_0 = c_0 + X (1+r)^(-T) $]

#fig("07_derivativos/figuras/paridade", [As duas carteiras com $X = 80$. A composição muda, mas o contorno superior, que é o valor total, é idêntico.], largura: 90%)

A paridade não usa hipótese sobre volatilidade, sobre a probabilidade de alta nem sobre o modelo que gera os preços. Ela diz como os preços se *relacionam*, e não qual é o nível correto de cada um. Suas exigências são outras: opções europeias, mesmos termos e ativo sem renda até o vencimento. Se houver dividendos, substitui-se $S_0$ por $S_0 - "PV"_0 (I)$.

#exemplo("preço de uma call a partir da put")[
A ação da Papelaria Jatobá vale \$75. Uma put europeia de nove meses com exercício de \$80 custa \$8,10, e a taxa é 4%.

*Valor presente do exercício*: $"80"\/"1,04"^"0,75" = "77,68"$.

$ c_0 = S_0 + p_0 - X (1+r)^(-T) = "75" + "8,10" - "77,68" = "5,42" $

*Conferência no vencimento.* Se a ação vale 70: put protetora $"70" + "10" = "80"$; call fiduciária $0 + "80" = "80"$. Se vale 95: put protetora $"95" + 0 = "95"$; call fiduciária $"15" + "80" = "95"$.
]

=== 9.2 Posições sintéticas

A paridade é uma equação com quatro instrumentos. Isolar cada um deles revela como fabricá-lo com os outros três. Sinal positivo é compra; negativo é venda ou, no caso do título, empréstimo tomado.

#table(columns: (1.2fr, 1.7fr, 2.1fr),
  table.header([Instrumento], [Equação], [Leitura]),
  [Call sintética], [$c_0 = S_0 + p_0 - "PV"(X)$], [Ação, put e empréstimo tomado],
  [Put sintética], [$p_0 = c_0 - S_0 + "PV"(X)$], [Call, venda da ação a descoberto e aplicação],
  [Ação sintética], [$S_0 = c_0 - p_0 + "PV"(X)$], [Call comprada, put vendida e aplicação],
  [Título sintético], [$"PV"(X) = S_0 + p_0 - c_0$], [Ação, put comprada e call vendida],
  [Call coberta], [$S_0 - c_0 = "PV"(X) - p_0$], [Ação com call vendida equivale a título com put vendida],
)

A última linha surpreende muita gente. A *call coberta* (#emph[covered call]), vista como estratégia conservadora de renda, tem o mesmo perfil de vender uma put com dinheiro em caixa: ganho limitado e exposição à queda.

Um truque para lembrar os sinais: comece por $S + p = c + "PV"(X)$ e mova os termos como em qualquer equação. Não decore cinco fórmulas.

=== 9.3 Arbitragem quando a paridade falha

Se um lado da equação está mais caro que o outro, vende-se o lado caro e compra-se o barato. Em $T$, as posições se anulam, e a diferença embolsada hoje é o lucro.

#exemplo("call cara")[
Nas condições do exemplo anterior, a call é negociada a \$6,10, e não a \$5,42.

*Lados da paridade*: put protetora $"75" + "8,10" = "83,10"$; call fiduciária $"6,10" + "77,68" = "83,78"$. A call fiduciária está cara.

*Hoje*: comprar a ação (−75), comprar a put (−8,10), vender a call (+6,10) e tomar emprestado o valor presente de 80 (+77,68). Entrada líquida: \$0,68.

*No vencimento*, com a ação abaixo de 80, a put permite vendê-la por 80, e a dívida é quitada. Com a ação acima de 80, a call é exercida contra o arbitrador, que entrega a ação por 80 e quita a dívida. O fluxo é zero nos dois casos, e os 68 centavos ficam.
]

#atencao[
A paridade vale para opções *europeias*. O exercício antecipado quebra a igualdade para opções americanas, que passam a obedecer apenas a desigualdades. Verifique também se o prazo e o exercício das opções são os mesmos: enunciados às vezes misturam contratos para testar isso.
]

=== 9.4 Paridade put-call-forward

Pelo módulo 4, uma ação sem renda pode ser trocada por um termo comprado e um título que paga $F_0 (T)$ em $T$, pois $S_0 = F_0 (T) (1+r)^(-T)$. Substituindo:

#proposicao("paridade put-call-forward")[Para opções europeias e um termo com o mesmo ativo e vencimento (#emph[put--call forward parity]):
$ F_0 (T) (1+r)^(-T) + p_0 = c_0 + X (1+r)^(-T) $]

O lado esquerdo é a *put protetora sintética*: termo comprado, título sem risco com valor de face $F_0 (T)$ e put. Rearranjar produz uma forma compacta:

$ p_0 - c_0 = (X - F_0 (T)) (1+r)^(-T) $

Daí sai um resultado útil. Se o exercício é igual ao preço a termo, call e put custam o mesmo. Se o exercício está abaixo do preço a termo, a call é mais cara; se está acima, a put é mais cara. Outra leitura: comprar uma call e vender uma put com $X = F_0 (T)$ cria um termo comprado sem custo inicial.

Essa versão tem uma vantagem prática. O preço a termo já embute dividendos, armazenagem e rendimento de conveniência, de modo que a relação vale também para ativos com renda, sem ajuste adicional.

#exemplo("put a partir do termo")[
O preço a termo de seis meses de um índice é 102. Uma call europeia de mesmo prazo com exercício de 100 custa 6,30, e a taxa é 5%.

$ p_0 = c_0 + (X - F_0 (T)) / (1+r)^T = "6,30" + ("100" - "102") / "1,05"^"0,5" = "6,30" - "1,95" = "4,35" $

A call está dentro do dinheiro em relação ao termo, e por isso é a mais cara das duas.
]

=== 9.5 A empresa vista como opção

A paridade também ilumina a estrutura de capital. Imagine uma empresa com ativos que valem $V_t$ e uma única dívida sem cupom de valor de face $D$, com vencimento em $T$. No vencimento há dois casos.

- *Empresa solvente* ($V_T > D$): os credores recebem $D$ e os acionistas ficam com $V_T - D$.
- *Empresa insolvente* ($V_T <= D$): os credores ficam com $V_T$ e os acionistas, protegidos pela responsabilidade limitada, com zero.

O acionista recebe $max(0, V_T - D)$, que é o payoff de uma *call* sobre os ativos com exercício $D$. O credor recebe $min(V_T, D)$, igual a $D - max(0, D - V_T)$: um título sem risco *menos uma put* sobre os ativos.

$ "Ações" = c_0 quad quad quad "Dívida" = D (1+r)^(-T) - p_0 quad quad quad V_0 = c_0 + D (1+r)^(-T) - p_0 $

#fig("07_derivativos/figuras/firma_opcao", [Quanto acionistas e credores recebem no vencimento da dívida de 420, conforme o valor dos ativos.], largura: 74%)

#exemplo("a dívida da Metalúrgica Angico")[
Os ativos valem \$500 milhões, há uma dívida sem cupom de \$420 milhões que vence em um ano, a taxa livre de risco é 4% e as ações valem \$118 milhões.

*Dívida a mercado*: $"500" - "118" = "382"$ milhões.

*Dívida se não houvesse risco*: $"420"\/"1,04" = "403,85"$ milhões.

*Put vendida pelos credores*: $"403,85" - "382" = "21,85"$ milhões. É o valor da possibilidade de calote, suportada pelo credor.

*Taxa exigida pelo credor*: $"420"\/"382" - 1 = "9,95%"$, com spread de crédito de 5,95 pontos percentuais. O spread é a forma como o credor cobra pela put que vendeu.
]

A leitura explica conflitos entre acionistas e credores. Como o acionista tem uma opção, mais volatilidade nos ativos aumenta o valor das ações e, para um mesmo valor total, reduz o da dívida. Projetos arriscados podem, assim, transferir valor de um grupo para o outro, e cláusulas restritivas (#emph[covenants]) existem para limitar isso.

#prova[
Decore a frase: *acionista tem call comprada sobre a empresa; credor tem título sem risco e put vendida*. As questões trocam "comprada" por "vendida" ou atribuem a put ao acionista. Em contas de paridade, o erro mais comum é esquecer de descontar $X$.
]

#calculadora[
Para $"80" times "1,04"^(-"0,75")$, use a tela de valor do dinheiro no tempo: N = 0,75; I/Y = 4; PMT = 0; FV = 80; CPT PV. O visor mostra −77,68. Guarde o resultado na memória antes de somar os demais termos.
]

#resumo[
- Put protetora e call fiduciária valem $max(X, S_T)$ no vencimento e, por isso, custam o mesmo.
- Paridade: $S_0 + p_0 = c_0 + X (1+r)^(-T)$.
- Ela exige opções europeias com mesmo ativo, exercício e vencimento, mas não exige modelo nem volatilidade.
- Qualquer dos quatro instrumentos pode ser montado com os outros três.
- Quando a igualdade falha, compra-se o lado barato e vende-se o caro.
- Com termo: $p_0 - c_0 = (X - F_0 (T)) (1+r)^(-T)$; se $X = F_0 (T)$, os prêmios são iguais.
- Ações equivalem a uma call sobre os ativos; dívida arriscada, a um título sem risco menos uma put.
]

#questoes((
  (q: [Uma ação sem dividendos vale \$52, uma call europeia de um ano com exercício de \$50 custa \$6,40, e a taxa é 4%. O preço da put de mesmos termos está mais próximo de:],
   a: [\$2,48.], b: [\$4,40.], c: [\$10,32.], r: "A",
   e: [$p_0 = "6,40" + "50"\/"1,04" - "52" = "6,40" + "48,08" - "52" = "2,48"$. B não desconta o exercício. C troca o sinal de $S_0 - "PV"(X)$: $"6,40" + "52" - "48,08" = "10,32"$.]),
  (q: [Uma put protetora tem o mesmo payoff que:],
   a: [ação comprada e call vendida.], b: [call comprada e título sem risco com valor de face igual ao exercício.], c: [put vendida e título sem risco com valor de face igual ao exercício.], r: "B",
   e: [É a call fiduciária. A é a call coberta, e C é seu equivalente pela paridade: ambas têm ganho limitado.]),
  (q: [Para montar uma posição comprada sintética em ação, o investidor deve:],
   a: [comprar a call, vender a put e aplicar o valor presente do exercício.], b: [vender a call, comprar a put e aplicar o valor presente do exercício.], c: [comprar a call, comprar a put e tomar emprestado o valor presente do exercício.], r: "A",
   e: [$S_0 = c_0 - p_0 + "PV"(X)$. B inverte as opções e gera ação vendida combinada com título. C é uma aposta em volatilidade financiada, não uma réplica da ação.]),
  (q: [Se o preço de exercício de uma call e de uma put europeias é igual ao preço a termo do ativo para o mesmo vencimento, então:],
   a: [a call vale mais que a put.], b: [a put vale mais que a call.], c: [a call e a put têm o mesmo valor.], r: "C",
   e: [$p_0 - c_0 = (X - F_0 (T)) (1+r)^(-T) = 0$. A exigiria exercício abaixo do termo e B, acima. A intuição de que a call vale mais surge quando $X = S_0$, pois $F_0 (T) > S_0$ em ativo sem renda.]),
  (q: [Observa-se que $S_0 + p_0 > c_0 + X (1+r)^(-T)$ para opções europeias de mesmos termos. A arbitragem consiste em:],
   a: [comprar a ação e a put, vender a call e tomar emprestado.], b: [vender a ação e a call, comprar a put e aplicar.], c: [vender a ação e a put, comprar a call e aplicar.], r: "C",
   e: [O lado da put protetora está caro, logo vende-se ação e put e compra-se call e título. A compra o lado caro. B mistura os lados e deixa risco de preço.]),
  (q: [O credor de uma empresa com dívida sem cupom tem posição equivalente a:],
   a: [título sem risco e put comprada sobre os ativos.], b: [título sem risco e put vendida sobre os ativos.], c: [call comprada sobre os ativos.], r: "B",
   e: [Ele recebe a face menos a perda quando os ativos valem menos que a dívida, como quem vendeu uma put. A descreve um credor protegido contra o calote. C é a posição do acionista.]),
  (q: [O preço a termo de um ano de uma ação é \$66, a taxa é 10%, a put europeia de um ano com exercício de \$71,50 custa \$9,00. A call de mesmos termos está mais próxima de:],
   a: [\$3,50.], b: [\$4,00.], c: [\$14,00.], r: "B",
   e: [$c_0 = "9,00" - ("71,50" - "66")\/"1,10" = "9,00" - "5,00" = "4,00"$. A não desconta a diferença. C soma em vez de subtrair.]),
  (q: [Uma empresa endividada troca projetos seguros por projetos mais arriscados sem alterar o valor total dos ativos. O efeito mais provável é:],
   a: [aumento do valor das ações e redução do valor da dívida.], b: [redução do valor das ações e da dívida.], c: [nenhum efeito, porque o valor total dos ativos é o mesmo.], r: "A",
   e: [Volatilidade maior aumenta a call dos acionistas e a put vendida pelos credores. B é incompatível com valor total constante. C ignora a redistribuição entre os dois grupos.]),
  (q: [A paridade put-call para opções europeias sobre ação sem dividendos requer a hipótese de que:],
   a: [os preços da ação seguem uma distribuição conhecida.], b: [a volatilidade é constante até o vencimento.], c: [as opções têm o mesmo preço de exercício e o mesmo vencimento.], r: "C",
   e: [A igualdade vem da comparação de payoffs, sem modelo de preços. A e B são hipóteses de modelos de apreçamento, dispensáveis aqui.]),
))
