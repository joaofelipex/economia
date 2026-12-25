#import "../estilo.typ": *
== Módulo 10 --- Modelo binomial de um período

#objetivos[
- Representar a evolução de um ativo em uma árvore de dois resultados.
- Calcular a razão de hedge e montar uma carteira sem risco com a opção e o ativo.
- Obter o preço de calls e puts por replicação e por probabilidade neutra ao risco.
- Explicar por que a probabilidade real de alta não entra no preço.
- Relacionar volatilidade, taxa de juros e preço da opção dentro do modelo.
]

=== 10.1 Uma árvore com dois galhos

O módulo 8 disse que o preço de uma opção depende da incerteza sobre o ativo. O modelo binomial é a forma mais simples de representar essa incerteza: em um período, o preço só pode ir para dois valores.

- Na alta, $S_1^u = R^u S_0$, com $R^u > 1$ como fator de alta (#emph[up factor], retorno bruto).
- Na baixa, $S_1^d = R^d S_0$, com $R^d < 1$ como fator de baixa (#emph[down factor]).

O modelo pede que os dois valores sejam conhecidos, mas não pede a probabilidade de cada um. Para que não haja arbitragem, a aplicação sem risco não pode dominar o ativo nem ser dominada por ele: $R^d < 1 + r < R^u$. Se a alta e a baixa rendessem mais que a taxa livre de risco, todos tomariam dinheiro emprestado para comprar o ativo.

Conhecidos os preços finais, o valor da opção em cada galho é imediato: $c_1^u = max(0, S_1^u - X)$ e $c_1^d = max(0, S_1^d - X)$.

#fig("07_derivativos/figuras/arvore", [Árvore de um período do exemplo da seção 10.2: ativo a 80, fatores 1,20 e 0,85, exercício de 82 e taxa de 5%.], largura: 80%)

=== 10.2 A carteira sem risco

A opção é arriscada e o ativo também. Mas os dois são movidos pela mesma fonte de incerteza, e isso permite combiná-los de modo que ela desapareça. Compre $h$ unidades do ativo e venda uma call. No fim do período, a carteira vale:

$ V_1^u = h S_1^u - c_1^u quad quad quad V_1^d = h S_1^d - c_1^d $

Escolha $h$ para que os dois resultados sejam iguais:

#proposicao("razão de hedge")[A quantidade do ativo por opção que elimina o risco (#emph[hedge ratio]) é
$ h^* = (c_1^u - c_1^d) / (S_1^u - S_1^d) $
isto é, a variação da opção dividida pela variação do ativo.]

Com $h^*$, a carteira tem um único valor final e só pode render a taxa livre de risco. Seu custo hoje é $h^* S_0 - c_0$, de modo que

$ h^* S_0 - c_0 = V_1 / (1 + r) quad => quad c_0 = h^* S_0 - V_1 / (1+r) $

#exemplo("preço de uma call por hedge")[
A ação da Cerâmica Pequi vale \$80 e, em um ano, valerá \$96 ou \$68, ou seja, $R^u = "1,20"$ e $R^d = "0,85"$. A call europeia tem exercício de \$82, e a taxa é 5%.

*Payoffs*: $c_1^u = "96" - "82" = "14"$ e $c_1^d = 0$.

*Razão de hedge*:
$ h^* = ("14" - 0) / ("96" - "68") = "0,50" $

*Carteira* (meia ação comprada e uma call vendida): na alta, $"0,5" times "96" - "14" = "34"$; na baixa, $"0,5" times "68" - 0 = "34"$. Sem risco.

*Valor presente*: $"34"\/"1,05" = "32,38"$.

*Preço da call*: $c_0 = "0,5" times "80" - "32,38" = "7,62"$.
]

A mesma igualdade revela mais quando a call fica sozinha em um dos lados: $c_0 = "0,5" times "80" - "32,38"$. Lida assim, a call equivale a *comprar meia ação com \$32,38 emprestados*. Essa é a réplica anunciada no módulo 8. Com ela, o investidor terá, em um ano, $"48" - "34" = "14"$ na alta e $"34" - "34" = 0$ na baixa, exatamente o que a call paga.

==== Quando o preço de mercado é outro

#exemplo("arbitragem no modelo binomial")[
*Call a \$8,50 (cara).* Vende-se a call e compra-se a réplica: meia ação por 40, financiada com 32,38 emprestados e com o prêmio de 8,50. Sobram $"8,50" - "7,62" = "0,88"$ hoje, e as posições se anulam no vencimento.

Outra forma de ver: quem compra meia ação e vende a call investe $"40" - "8,50" = "31,50"$ e recebe 34 com certeza, um retorno de $"34"\/"31,50" - 1 = "7,9%"$ sem risco, quando a taxa livre de risco é 5%.

*Call a \$7,00 (barata).* Compra-se a call, vende-se meia ação a descoberto e aplicam-se 32,38. Sobram \$0,62 hoje.
]

=== 10.3 Probabilidade neutra ao risco

Substituindo $h^*$ na expressão de $c_0$ e reorganizando, chega-se a um resultado elegante:

#proposicao("apreçamento neutro ao risco")[
$ pi = (1 + r - R^d) / (R^u - R^d) quad quad quad c_0 = (pi c_1^u + (1 - pi) c_1^d) / (1 + r) $
O número $pi$ é a *probabilidade neutra ao risco* (#emph[risk-neutral probability]) de alta.]

O preço da opção é a média dos payoffs, com pesos $pi$ e $1 - pi$, descontada à taxa livre de risco. A condição de ausência de arbitragem garante que $pi$ está entre 0 e 1. Ele se comporta como probabilidade, mas não é a chance que alguém atribui à alta.

#exemplo("a mesma call, por outro caminho")[
$ pi = ("1,05" - "0,85") / ("1,20" - "0,85") = "0,20" / "0,35" = "0,5714" $

$ c_0 = ("0,5714" times "14" + "0,4286" times 0) / "1,05" = "8,00" / "1,05" = "7,62" $

*Teste do nome.* Com essas probabilidades, o valor esperado da ação é $"0,5714" times "96" + "0,4286" times "68" = "84"$, igual a $"80" times "1,05"$. Sob $pi$, a ação rende em média a taxa livre de risco, como se ninguém exigisse prêmio pelo risco.
]

==== Por que a probabilidade real não aparece

Suponha que um analista esteja convencido de que a chance de alta é de 65%. Para ele, o payoff esperado da call é $"0,65" times "14" = "9,10"$. Isso muda o preço de 7,62? Não. A réplica custa 7,62 e entrega 14 na alta e 0 na baixa *qualquer que seja* a probabilidade. Quem pagasse mais pela call estaria desperdiçando dinheiro, pois poderia montar a réplica.

A opinião do analista já está em outro lugar: no preço da ação. Se todos passassem a acreditar em uma alta mais provável, $S_0$ subiria, e a call subiria junto por essa via. Dado $S_0$, a opinião não acrescenta nada.

A probabilidade de 65% implica retornos esperados altos para os dois papéis: $"86,20"\/"80" - 1 = "7,75%"$ na ação e $"9,10"\/"7,62" - 1 = "19,4%"$ na call. A call promete mais porque é mais arriscada, já que contém meia ação comprada em grande parte com dívida. Apreçar pela via tradicional exigiria descobrir essa taxa de 19,4%. O método neutro ao risco dispensa o problema: ajusta as probabilidades e desconta tudo a 5%.

#atencao[
*Neutralidade ao risco* não significa supor que os investidores ignoram o risco. O prêmio de risco está embutido em $S_0$. O método é uma forma de calcular que chega ao preço certo porque a carteira com hedge não tem risco a remunerar.
]

=== 10.4 Puts

O caminho é o mesmo. Com probabilidade neutra ao risco, basta trocar os payoffs, e $pi$ *não muda*, pois depende só do ativo e dos juros. No hedge, a put tem variação de sentido contrário à do ativo; por isso a carteira sem risco combina ativo *comprado* e put *comprada*:

$ h^* = (p_1^d - p_1^u) / (S_1^u - S_1^d) quad quad quad p_0 = V_1 / (1 + r) - h^* S_0 $

#exemplo("put de mesmo exercício")[
Com $X = "82"$: $p_1^u = 0$ e $p_1^d = "82" - "68" = "14"$.

*Pela probabilidade neutra ao risco*:
$ p_0 = ("0,5714" times 0 + "0,4286" times "14") / "1,05" = "6,00" / "1,05" = "5,71" $

*Pelo hedge*: $h^* = "14"\/"28" = "0,50"$. Na alta, $"0,5" times "96" + 0 = "48"$; na baixa, $"0,5" times "68" + "14" = "48"$. Então $p_0 = "48"\/"1,05" - "40" = "5,71"$.

*Pela paridade*: $S_0 + p_0 = "80" + "5,71" = "85,71"$ e $c_0 + X\/(1+r) = "7,62" + "78,10" = "85,71"$, a menos de arredondamento.
]

=== 10.5 O que muda o preço

==== Volatilidade

No modelo, a volatilidade é a distância entre $R^u$ e $R^d$. Se a ação da Cerâmica Pequi puder ir a 104 ou 60 ($R^u = "1,30"$, $R^d = "0,75"$), a call pagará 22 ou 0.

$ pi = ("1,05" - "0,75") / ("1,30" - "0,75") = "0,5455" quad quad quad c_0 = ("0,5455" times "22") / "1,05" = "11,43" $

O preço subiu de 7,62 para 11,43, mesmo com $pi$ menor. O galho ruim piorou para a ação, mas não para a call, que já valia zero ali.

==== Juros

Uma taxa maior aumenta $pi$, porque a ação precisa render mais na média neutra ao risco, e reduz o fator de desconto. Para a call, o primeiro efeito domina, e o preço sobe. Para a put, os dois efeitos jogam contra. Com $r = "7%"$ no exemplo original, $pi = "0,6286"$, a call vale 8,22 e a put, 4,86.

#table(columns: (2fr, 1fr, 1fr, 1fr), align: (left, right, right, right),
  table.header([Cenário ($S_0 = 80$, $X = 82$)], [$pi$], [Call], [Put]),
  [Base: fatores 1,20 e 0,85, taxa de 5%], [0,571], [7,62], [5,71],
  [Mais volatilidade: fatores 1,30 e 0,75], [0,545], [11,43], [9,52],
  [Mais juros: taxa de 7%], [0,629], [8,22], [4,86],
)

A tabela confirma os sinais do módulo 8: a volatilidade eleva as duas opções, e os juros elevam a call e reduzem a put.

=== 10.6 Alcance do modelo

Um único período com dois resultados é uma caricatura, mas a ideia se generaliza. Dividindo o prazo em muitos períodos curtos e refazendo o hedge em cada nó, a distribuição final fica rica, e o resultado converge para os modelos contínuos usados na prática. O raciocínio vale para qualquer derivativo cujo payoff seja conhecido em cada nó, inclusive um termo. O programa do Nível I limita-se ao período único, mas os conceitos de razão de hedge, réplica e probabilidade neutra ao risco são os mesmos nos níveis seguintes.

#prova[
Tipos de pergunta: calcular $h^*$, calcular $pi$, calcular $c_0$ e apontar o que *não* é necessário para apreçar a opção. A resposta do último tipo é a *probabilidade real* de alta, ou o retorno esperado do ativo. Se o enunciado fornecer uma probabilidade subjetiva, trate-a como distração. Atenção também à diferença entre $R^u$ (fator, 1,20) e o retorno percentual (20%): na fórmula de $pi$, use os fatores com $1 + r$, ou use só os retornos com $r$, sem misturar.
]

#resumo[
- Em um período, o ativo assume dois valores, com $R^d < 1 + r < R^u$.
- A razão de hedge é a variação da opção dividida pela variação do ativo.
- Ativo comprado na proporção $h^*$ e call vendida formam carteira sem risco, que rende $r$.
- A call equivale a uma fração do ativo comprada com empréstimo.
- $pi = (1 + r - R^d)\/(R^u - R^d)$; o preço é a média neutra ao risco descontada a $r$.
- A probabilidade real de alta não entra na conta; ela já está refletida em $S_0$.
- Fatores mais afastados significam mais volatilidade e opções mais caras.
- Para a put, a carteira sem risco combina ativo comprado e put comprada.
]

#questoes((
  (q: [Um ativo vale \$40 e, em um período, valerá \$46 ou \$36. Uma call tem exercício de \$42. A razão de hedge é:],
   a: [0,40.], b: [0,60.], c: [2,50.], r: "A",
   e: [$("4" - 0)\/("46" - "36") = "0,40"$. B usa o ganho do ativo na alta, 6, em vez do payoff da opção. C inverte a fração.]),
  (q: [Os fatores de alta e de baixa são 1,15 e 0,90, e a taxa do período é 3%. A probabilidade neutra ao risco de alta é:],
   a: [0,48.], b: [0,50.], c: [0,52.], r: "C",
   e: [$("1,03" - "0,90")\/("1,15" - "0,90") = "0,13"\/"0,25" = "0,52"$. A é a probabilidade de baixa. B supõe chances iguais, sem base no modelo.]),
  (q: [A informação que *não* é necessária para apreçar uma opção no modelo binomial é:],
   a: [a probabilidade real de alta do ativo.], b: [a taxa livre de risco.], c: [a diferença entre os preços possíveis do ativo.], r: "A",
   e: [A réplica funciona com qualquer probabilidade, já refletida no preço à vista. B entra no desconto e em $pi$. C mede a volatilidade e entra na razão de hedge.]),
  (q: [Uma ação de \$50 irá a \$60 ou \$45 em um ano, e a taxa é 4%. Uma put com exercício de \$51 vale mais aproximadamente:],
   a: [\$2,69.], b: [\$3,08.], c: [\$3,20.], r: "B",
   e: [$pi = ("1,04" - "0,90")\/("1,20" - "0,90") = "0,4667"$; $p_0 = "0,5333" times "6"\/"1,04" = "3,08"$. A pondera o payoff da baixa pela probabilidade de alta. C não desconta.]),
  (q: [Uma carteira contém $h^*$ unidades do ativo compradas e uma call vendida. No modelo binomial, seu retorno no período é:],
   a: [o retorno esperado do ativo.], b: [zero.], c: [a taxa livre de risco.], r: "C",
   e: [O valor final é o mesmo nos dois galhos, e ativo sem risco rende $r$. A exigiria exposição ao ativo. B confunde ausência de risco com ausência de retorno.]),
  (q: [Se os fatores de alta e de baixa se afastam um do outro, com os demais dados constantes, uma call no dinheiro:],
   a: [perde valor, porque a baixa fica mais severa.], b: [mantém o valor, porque a média dos preços é parecida.], c: [ganha valor, porque o payoff na alta aumenta e na baixa continua zero.], r: "C",
   e: [A assimetria faz a volatilidade beneficiar o titular. A aplica à opção o raciocínio do ativo. B ignora que o payoff não é linear.]),
  (q: [No modelo, uma call com razão de hedge 0,30 equivale a:],
   a: [comprar 0,30 unidade do ativo com parte dos recursos emprestada.], b: [vender 0,30 unidade do ativo e aplicar os recursos.], c: [comprar 0,30 unidade do ativo e aplicar o restante à taxa livre de risco.], r: "A",
   e: [A réplica da call é ativo comprado com empréstimo. B é a réplica de uma put. C teria valor positivo na baixa, quando a call vale menos.]),
  (q: [Uma ação de \$100 irá a \$125 ou \$90 em um ano, e a taxa é 6%. A call com exercício de \$104 é negociada a \$11,00. O arbitrador deve:],
   a: [comprar a call e vender 0,60 ação a descoberto.], b: [vender a call e comprar 0,60 ação.], c: [não agir, porque o preço está correto.], r: "B",
   e: [$pi = ("1,06" - "0,90")\/"0,35" = "0,4571"$ e $c_0 = "0,4571" times "21"\/"1,06" = "9,06"$. A call está cara, e $h^* = "21"\/"35" = "0,60"$. A seria a operação para uma call barata. C ignora a diferença de quase \$2.]),
  (q: [A expressão "apreçamento neutro ao risco" significa que:],
   a: [os investidores são indiferentes ao risco.], b: [as probabilidades são ajustadas para que o desconto possa ser feito à taxa livre de risco.], c: [a opção tem o mesmo risco que um título público.], r: "B",
   e: [O ajuste do risco é feito nas probabilidades, e não na taxa de desconto. A confunde técnica de cálculo com comportamento. C erra porque a opção isolada é mais arriscada que o próprio ativo.]),
))
