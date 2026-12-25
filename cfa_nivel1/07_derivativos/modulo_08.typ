#import "../estilo.typ": *
== Módulo 8 --- Opções: valor de exercício, valor no tempo e fatores

#objetivos[
- Decompor o prêmio de uma opção em valor de exercício e valor no tempo.
- Classificar opções quanto à moneyness.
- Obter limites mínimo e máximo para o preço de opções europeias.
- Comparar a replicação de compromissos a termo com a de direitos contingentes.
- Prever o efeito de cada fator sobre calls e puts e explicar o motivo.
]

=== 8.1 Valor de exercício

No vencimento, tudo é simples: a opção vale $max(0, S_T - X)$ ou $max(0, X - S_T)$. Antes dele, é preciso separar o que a opção valeria se a decisão fosse tomada agora do que ela vale por ainda haver tempo.

#definicao("valor de exercício")[Valor (#emph[exercise value], também chamado #emph[intrinsic value]) que a opção teria se fosse imediatamente aproveitada nas condições de mercado atuais. Nunca é negativo, porque o titular pode simplesmente não exercer.]

Há duas formas de medi-lo, conforme o tipo de opção.

- *Exercício possível já* (opção americana): $max(0, S_t - X)$ para a call e $max(0, X - S_t)$ para a put.
- *Exercício só em $T$* (opção europeia): o preço de exercício será pago no futuro, logo vale menos hoje. Compara-se o ativo com o valor *presente* do exercício:

$ "Call:" quad max(0, S_t - X (1+r)^(-(T-t))) quad quad quad "Put:" quad max(0, X (1+r)^(-(T-t)) - S_t) $

A segunda expressão deve soar familiar. É o valor de um contrato a termo com preço $X$, com a perda cortada em zero. Uma call europeia pode ser vista como um termo comprado do qual se retirou o lado ruim.

#prova[
As duas medidas aparecem em livros e questões, e o enunciado decide qual usar. Se ele tratar de opção europeia e der taxa de juros e prazo, desconte $X$. Se der apenas $S_t$ e $X$, ou falar em opção americana, use a diferença simples. Em uma put europeia muito dentro do dinheiro, a diferença simples pode até superar o prêmio e gerar valor no tempo negativo, algo que não ocorre quando $X$ é trazido a valor presente.
]

=== 8.2 Moneyness

A *moneyness* descreve a relação entre o preço do ativo e o de exercício.

#table(columns: (1.5fr, 1fr, 1fr, 1.7fr),
  table.header([Situação], [Call], [Put], [Interpretação]),
  [#emph[In the money] (ITM), dentro do dinheiro], [$S_t > X$], [$S_t < X$], [Exercer agora renderia algo],
  [#emph[At the money] (ATM), no dinheiro], [$S_t = X$], [$S_t = X$], [No limite entre exercer e não exercer],
  [#emph[Out of the money] (OTM), fora do dinheiro], [$S_t < X$], [$S_t > X$], [Exercer não faria sentido],
)

Opções muito dentro do dinheiro se comportam quase como o próprio ativo ou como um termo. Opções muito fora custam pouco e quase não reagem a variações pequenas do preço. A moneyness não considera o prêmio: uma call pode estar dentro do dinheiro e, ainda assim, dar prejuízo ao comprador.

=== 8.3 Valor no tempo

#definicao("valor no tempo")[Diferença (#emph[time value]) entre o preço da opção e seu valor de exercício. Reflete a possibilidade de que o ativo se mova a favor do titular até o vencimento.]

$ "Prêmio" = "valor de exercício" + "valor no tempo" $

O valor no tempo existe por causa da assimetria. Enquanto há prazo, uma alta favorece o titular da call e uma queda custa no máximo o prêmio já pago. Ele é maior quando o ativo está perto do preço de exercício, onde a incerteza sobre exercer é máxima, e se aproxima de zero quando a opção está muito dentro ou muito fora do dinheiro. No vencimento, é zero. A erosão ao longo do prazo, tudo o mais constante, é o #emph[time value decay].

#exemplo("decomposição de um prêmio")[
A ação da Avelar Metais vale \$48 e não paga dividendos. Uma call europeia de seis meses com exercício de \$45 é negociada a \$5,60, e a taxa é 5%.

*Exercício a valor presente*: $"45"\/"1,05"^"0,5" = "43,92"$.

*Valor de exercício*: $"48" - "43,92" = "4,08"$.

*Valor no tempo*: $"5,60" - "4,08" = "1,52"$. Pela diferença simples, a divisão do mesmo prêmio seria 3,00 de exercício e 2,60 de tempo.

*Moneyness*: como $"48" > "45"$, a call está dentro do dinheiro. A put de mesmo exercício está fora do dinheiro, tem valor de exercício zero, e seu preço será só valor no tempo.
]

#fig("07_derivativos/figuras/valor_opcao", [Valor de opções europeias de um ano com $X = 50$ e taxa de 5%, em função do preço do ativo. Curvas obtidas com um modelo de apreçamento padrão, apenas para ilustrar a forma. Na put muito dentro do dinheiro, o valor da opção encosta no valor de exercício.])

=== 8.4 Limites de preço

Mesmo sem um modelo, a ausência de arbitragem restringe os preços das opções europeias sobre ativos sem renda.

#table(columns: (1fr, 1.8fr, 1.3fr),
  table.header([Opção], [Limite inferior], [Limite superior]),
  [Call $c_0$], [$max(0, S_0 - X (1+r)^(-T))$], [$S_0$],
  [Put $p_0$], [$max(0, X (1+r)^(-T) - S_0)$], [$X$],
)

- *Teto da call*: ninguém paga pelo direito de comprar mais do que custa o próprio ativo.
- *Teto da put*: o melhor caso é vender por $X$ algo que nada vale. Na put europeia, o recebimento é em $T$, e o teto pode ser refinado para $X (1+r)^(-T)$.
- *Pisos*: a opção vale ao menos o termo correspondente, porque oferece o mesmo ganho sem a obrigação.

#exemplo("violação do limite inferior")[
No exemplo anterior, o piso da call é 4,08. Suponha que ela fosse negociada a \$3,70.

*Hoje*: vende-se a ação a descoberto (+48), compra-se a call (−3,70) e aplica-se $"45"\/"1,05"^"0,5" = "43,92"$. Sobram \$0,38.

*No vencimento*, a aplicação resgata 45. Se $S_T > "45"$, exerce-se a call, paga-se 45 e devolve-se a ação. Se $S_T < "45"$, compra-se a ação por menos de 45, e ainda sobra dinheiro. Em nenhum cenário há desembolso.
]

=== 8.5 Arbitragem e replicação: termos e opções

O termo e a opção são apreçados pelo mesmo princípio, mas a réplica tem natureza diferente.

#table(columns: (1.1fr, 1.6fr, 1.8fr),
  table.header([], [Compromissos a termo], [Direitos contingentes]),
  [Perfil], [Simétrico, linear], [Assimétrico, não linear],
  [Valor inicial], [Zero para as duas partes], [Positivo para o comprador, que paga prêmio],
  [Réplica], [Uma unidade do ativo e um empréstimo], [Uma *fração* do ativo e um empréstimo ou aplicação],
  [Ajuste da réplica], [Montada uma vez e mantida até $T$], [Refeita conforme o preço do ativo muda],
  [O que é preciso saber], [Preço à vista, juros, custos e benefícios], [Tudo isso e mais a *volatilidade*],
)

Um termo comprado será executado com certeza, e por isso sua réplica contém uma unidade inteira do ativo. Uma call só será exercida se o ativo terminar acima de $X$. Sua réplica compra apenas uma fração do ativo, com dinheiro emprestado, e essa fração cresce quando o ativo sobe e a chance de exercício aumenta. A réplica da put vende uma fração do ativo a descoberto e aplica os recursos. O módulo 10 calcula essa fração em um caso simples.

Daí decorre um contraste importante. A volatilidade não aparece no preço a termo, porque ganhos e perdas se compensam. Na opção, ela é decisiva.

=== 8.6 Os fatores que determinam o valor

==== Preço do ativo e preço de exercício

A call ganha com a alta do ativo e perde com um preço de exercício maior. A put faz o oposto. Se há várias calls com o mesmo vencimento, a de menor exercício é a mais cara.

==== Prazo

Mais tempo significa mais oportunidade de movimento favorável e, para a call, um pagamento do exercício mais distante. A call sobre ativo sem renda vale mais quanto maior o prazo. Na put há dois efeitos contrários: mais incerteza, que ajuda, e recebimento de $X$ mais distante, que prejudica. *Em geral* a put também vale mais com prazo maior, mas a put *europeia* muito dentro do dinheiro pode ser exceção.

#exemplo("uma put europeia que vale menos com mais prazo")[
Uma ação praticamente sem valor é negociada a \$1. A put tem exercício de \$50, e os juros são de 8%. Se vencesse hoje, a put pagaria \$49. Se vencer daqui a um ano, não pode valer mais que o valor presente do maior pagamento possível: $"50"\/"1,08" = "46,30"$. Esperar custa juros e quase não oferece benefício, porque a ação não tem muito mais para cair.
]

==== Taxa livre de risco

Juros mais altos reduzem o valor presente de $X$. Isso é bom para quem vai *pagar* $X$, o titular da call, e ruim para quem vai *receber* $X$, o titular da put.

==== Volatilidade

A volatilidade aumenta o valor das *duas* opções. O titular aproveita os movimentos a favor e não sofre com os contrários além do prêmio. Dispersão maior amplia o ganho médio nos cenários bons e deixa em zero os cenários ruins.

==== Renda e custos do ativo

Dividendos e cupons pagos durante a vida da opção reduzem o preço do ativo, e o titular não os recebe. A call perde valor e a put ganha. Custos de carregamento, como armazenagem, têm o efeito oposto.

#table(columns: (1.8fr, 1fr, 1.1fr, 1.6fr),
  table.header([Aumento em], [Call europeia], [Put europeia], [Razão]),
  [Preço do ativo $S$], [+], [−], [Muda o que se compra ou vende],
  [Preço de exercício $X$], [−], [+], [Muda o que se paga ou recebe],
  [Prazo $T$], [+], [\+ ou −], [Mais incerteza; exercício mais distante],
  [Taxa livre de risco $r$], [+], [−], [Reduz o valor presente de $X$],
  [Volatilidade $sigma$], [+], [+], [Assimetria do payoff],
  [Renda do ativo], [−], [+], [Reduz o preço do ativo],
  [Custo de carregamento], [+], [−], [Efeito contrário ao da renda],
)

Para dar dimensão aos sinais, a tabela seguinte parte de um caso-base e muda um fator por vez. Os valores vêm de um modelo de apreçamento contínuo que *não* é cobrado no Nível I; interessa apenas o sentido e a ordem de grandeza.

#table(columns: (2.6fr, 1fr, 1fr), align: (left, right, right),
  table.header([Cenário], [Call], [Put]),
  [Base: $S = 50$, $X = 50$, $r = "5%"$, um ano, $sigma = "25%"$, sem renda], [6,17], [3,73],
  [Ativo sobe para 55], [9,65], [2,21],
  [Exercício passa a 55], [4,01], [6,33],
  [Prazo de dois anos], [9,32], [4,57],
  [Taxa de 8%], [6,95], [3,10],
  [Volatilidade de 35%], [8,06], [5,63],
  [Rendimento de dividendos de 3%], [5,27], [4,31],
)

A sensibilidade do prêmio a cada fator recebe o nome de uma letra grega: *delta* para o preço do ativo, *vega* para a volatilidade, *theta* para a passagem do tempo e *rho* para os juros. O *gamma* mede quanto o próprio delta muda. No Nível I basta a intuição: o delta da call fica entre 0 e 1, o da put entre −1 e 0, e ambos coincidem com a fração do ativo usada na réplica.

#atencao[
Não aplique à opção a intuição do ativo. Mais risco costuma *reduzir* o preço de uma ação, porque o investidor exige retorno maior. Na opção, mais volatilidade, com o preço do ativo mantido, *aumenta* o prêmio.
]

=== 8.7 Opções americanas

O direito de exercer antes nunca prejudica o titular, logo a opção americana vale no mínimo o mesmo que a europeia equivalente. Para uma call sobre ativo *sem renda*, a antecipação não compensa: exercer renderia $S_t - X$, menos que o piso $S_t - X (1+r)^(-(T-t))$, e vender a opção é melhor. As duas valem o mesmo. A antecipação pode fazer sentido em dois casos: call sobre ativo prestes a pagar um dividendo grande e put muito dentro do dinheiro, em que receber $X$ logo rende juros.

#resumo[
- Prêmio é valor de exercício mais valor no tempo.
- Em opções europeias, o valor de exercício compara $S_t$ com o valor presente de $X$.
- A moneyness compara $S_t$ com $X$ e não considera o prêmio.
- O valor no tempo é maior perto do dinheiro e zero no vencimento.
- Limites: a call fica entre $max(0, S_0 - "PV"(X))$ e $S_0$; a put, entre $max(0, "PV"(X) - S_0)$ e $X$.
- Termos são replicados com posição inteira e estática; opções, com posição parcial e ajustada.
- Volatilidade aumenta calls e puts; juros aumentam calls e reduzem puts; renda reduz calls e aumenta puts.
- Mais prazo aumenta a call; em geral aumenta a put, com exceção possível para a put europeia muito dentro do dinheiro.
]

#questoes((
  (q: [Uma call europeia com exercício de \$60 vence em um ano, a ação vale \$63 e a taxa é 5%. O prêmio é \$8,10. Medindo o valor de exercício com o preço de exercício a valor presente, o valor no tempo está mais próximo de:],
   a: [\$2,24.], b: [\$5,10.], c: [\$5,86.], r: "A",
   e: [Valor de exercício: $"63" - "60"\/"1,05" = "5,86"$. Valor no tempo: $"8,10" - "5,86" = "2,24"$. B usa a diferença simples de 3, sem descontar o exercício. C é o próprio valor de exercício.]),
  (q: [Uma put com preço de exercício de \$35 sobre uma ação que vale \$38 está:],
   a: [dentro do dinheiro.], b: [no dinheiro.], c: [fora do dinheiro.], r: "C",
   e: [Vender por 35 o que vale 38 não interessa. A seria a situação da call de mesmo exercício. B exigiria preços iguais.]),
  (q: [Mantidos os demais fatores, o aumento da taxa livre de risco:],
   a: [aumenta o valor de calls e de puts.], b: [aumenta o valor de calls e reduz o de puts.], c: [reduz o valor de calls e aumenta o de puts.], r: "B",
   e: [O valor presente do exercício cai, o que ajuda quem paga $X$ e prejudica quem o recebe. A descreve a volatilidade. C inverte os papéis.]),
  (q: [O preço mínimo sem arbitragem de uma put europeia de nove meses com exercício de \$90, sobre ação sem dividendos que vale \$80, com taxa de 6%, está mais próximo de:],
   a: [\$0,00.], b: [\$6,15.], c: [\$10,00.], r: "B",
   e: [$"90"\/"1,06"^"0,75" - "80" = "86,15" - "80" = "6,15"$. A aplicaria a regra da call, cujo piso seria zero. C não desconta o preço de exercício.]),
  (q: [A volatilidade esperada do ativo diminui e nada mais se altera. O efeito mais provável é:],
   a: [queda do preço da call e do preço da put.], b: [queda do preço da call e alta do preço da put.], c: [nenhum efeito sobre opções fora do dinheiro.], r: "A",
   e: [A assimetria faz as duas opções valerem menos com menos dispersão. B trata a volatilidade como se fosse direção do preço. C erra porque opções fora do dinheiro são só valor no tempo e dependem muito da volatilidade.]),
  (q: [Em comparação com a réplica de um contrato a termo, a réplica de uma opção de compra:],
   a: [usa uma fração do ativo e precisa ser ajustada quando o preço muda.], b: [usa mais de uma unidade do ativo por contrato.], c: [é montada uma vez e mantida até o vencimento.], r: "A",
   e: [A probabilidade de exercício varia, e a fração a acompanha. B é impossível em uma call simples, cuja sensibilidade não passa de 1. C descreve a réplica do termo.]),
  (q: [Uma ação passa a pagar dividendo maior durante a vida de opções europeias já emitidas. O efeito sobre os prêmios é mais provavelmente:],
   a: [queda da call e queda da put.], b: [alta da call e queda da put.], c: [queda da call e alta da put.], r: "C",
   e: [O dividendo reduz o preço futuro da ação, sem ser recebido pelo titular da opção. B inverte o efeito. A não é possível, pois um preço futuro menor favorece a put.]),
  (q: [O caso em que um prazo maior tem mais chance de *reduzir* o valor de uma opção europeia sobre ação sem dividendos é o de uma:],
   a: [call muito dentro do dinheiro.], b: [put no dinheiro.], c: [put muito dentro do dinheiro.], r: "C",
   e: [O recebimento de $X$ fica mais distante e quase não há ganho adicional possível. Em A, o prazo maior sempre ajuda, porque adia o pagamento de $X$. Em B, o ganho de incerteza normalmente domina.]),
  (q: [Uma call americana e uma call europeia têm o mesmo exercício e vencimento, sobre uma ação que não paga dividendos. O preço da americana é:],
   a: [menor que o da europeia.], b: [igual ao da europeia.], c: [maior que o da europeia, pelo valor do exercício antecipado.], r: "B",
   e: [Sem dividendos, nunca compensa antecipar o exercício, e o direito adicional não vale nada. A é impossível, porque a americana contém todos os direitos da europeia. C valeria com dividendo relevante ou para puts.]),
))
