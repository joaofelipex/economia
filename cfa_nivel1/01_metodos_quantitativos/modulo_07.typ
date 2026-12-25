#import "../estilo.typ": *
== Módulo 7 --- Estimação e testes de hipóteses

#objetivos[
- Escolher um método de amostragem e reconhecer os vieses que cada um pode introduzir.
- Usar o teorema central do limite para calcular o erro-padrão da média e construir intervalos de confiança.
- Montar um teste de hipóteses do início ao fim: hipóteses, estatística, valor crítico, decisão e leitura econômica.
- Distinguir erro tipo I, erro tipo II, poder do teste e valor-p.
- Selecionar e aplicar os testes de médias, variâncias, correlação e independência.
- Decidir quando um teste não paramétrico é preferível e calcular os mais usados.
]

Quase tudo o que se afirma sobre retornos vem de uma amostra. O gestor observa cinco anos de resultados e quer saber se a estratégia gera valor; o analista mede a correlação entre dois ativos em 30 meses e quer saber se ela existe de fato. Este módulo trata da passagem do que foi observado para o que se pode afirmar, com uma medida explícita do risco de errar.

=== 7.1 População, amostra e métodos de amostragem

A *população* é o conjunto completo que interessa ao estudo; um *parâmetro* (#emph[parameter]) é uma medida dela, como a média $mu$. A *amostra* é a parte observada; uma *estatística amostral* (#emph[sample statistic]), como $overline(X)$, é calculada com ela. A diferença entre a estatística e o parâmetro que ela procura estimar é o *erro amostral* (#emph[sampling error]). Ele existe mesmo quando a coleta é perfeita, porque outra amostra teria dado outro número.

Os métodos dividem-se em dois grupos. Na *amostragem probabilística* (#emph[probability sampling]), todo elemento tem chance conhecida e positiva de ser escolhido, o que permite medir o erro. Na *não probabilística* (#emph[non-probability sampling]), a escolha depende da conveniência ou do julgamento de alguém, e a amostra pode não representar a população.

#table(columns: (1.25fr, 2fr, 1.9fr),
  table.header([Método], [Como funciona], [Quando ajuda e onde falha]),
  [Aleatória simples (#emph[simple random])], [Cada elemento tem a mesma probabilidade de entrar.], [Referência teórica; pode deixar de fora subgrupos pequenos.],
  [Sistemática (#emph[systematic])], [Escolhe-se um elemento a cada $k$ de uma lista.], [Prática em listas longas; falha se a lista tiver um ciclo de período $k$.],
  [Estratificada (#emph[stratified random])], [Divide-se a população em estratos homogêneos e sorteia-se dentro de *todos* eles, na proporção do tamanho.], [Erro amostral menor; é a técnica usada para replicar índices de títulos por células de prazo e crédito.],
  [Por conglomerados (#emph[cluster])], [Divide-se em grupos que são miniaturas da população e sorteiam-se *alguns* grupos.], [Mais barata; costuma ser menos precisa para o mesmo número de observações.],
  [Por conveniência (#emph[convenience])], [Usa-se o que está à mão.], [Rápida, útil em estudo piloto; precisão desconhecida.],
  [Por julgamento (#emph[judgmental])], [Um especialista escolhe os elementos.], [Útil em auditoria com pouco tempo; sujeita ao viés de quem escolhe.],
)

#atencao[Estratificada e por conglomerados começam com a mesma ação, dividir a população em grupos, e por isso são confundidas. Na estratificada, todos os grupos contribuem e a variação relevante fica *entre* os estratos. Na de conglomerados, só alguns grupos são sorteados e a variação relevante deve estar *dentro* de cada um.]

Em finanças, além do erro amostral, há vieses criados pelos próprios dados. O *viés de sobrevivência* (#emph[survivorship bias]) surge quando a base só contém fundos ou empresas que ainda existem, o que infla o retorno médio. O *viés de antecipação* (#emph[look-ahead bias]) usa informação que não estava disponível na data simulada, como um lucro anual divulgado meses depois. O *viés de período* (#emph[time-period bias]) aparece quando a conclusão só vale na janela escolhida. O *garimpo de dados* (#emph[data snooping]) consiste em testar tantas regras na mesma base que alguma parecerá boa por acaso.

=== 7.2 Teorema central do limite e erro-padrão

Se retirássemos muitas amostras de tamanho $n$ da mesma população e calculássemos a média de cada uma, essas médias formariam uma distribuição própria, a *distribuição amostral da média* (#emph[sampling distribution of the mean]). O resultado que descreve essa distribuição sustenta quase toda a inferência deste módulo.

#proposicao("teorema central do limite (central limit theorem)")[
Considere amostras aleatórias de tamanho $n$ de uma população com média $mu$ e variância finita $sigma^2$, *qualquer que seja o formato da distribuição*. Quando $n$ é grande, a média amostral $overline(X)$ tem distribuição aproximadamente normal, com média $mu$ e variância $sigma^2\/n$.
]

Três partes merecem atenção: o centro da distribuição das médias é a média da população; a dispersão cai com $n$; e a normalidade é da *média amostral*, não dos dados. Uma população assimétrica continua assimétrica por maior que seja a amostra. A regra prática é considerar $n gt.eq 30$ suficiente, embora populações muito assimétricas ou com caudas pesadas exijam mais.

#fig("01_metodos_quantitativos/figuras/07_tlc", [Teorema central do limite. À esquerda, uma população exponencial, muito assimétrica, com média 1. À direita, a distribuição das médias de amostras de 5 e de 30 observações: o centro permanece em 1, a dispersão cai e a forma se aproxima da normal.])

#definicao("erro-padrão da média (standard error of the sample mean)")[
Desvio-padrão da distribuição amostral da média. Com $sigma$ conhecido ou, no caso usual, estimado por $s$:
$ sigma_overline(X) = sigma / sqrt(n) quad quad s_overline(X) = s / sqrt(n) $
]

O desvio-padrão $s$ descreve quanto um retorno individual se afasta da média; o erro-padrão descreve quanto a *média estimada* se afasta da verdadeira. Aumentar a amostra não reduz o primeiro de forma sistemática, mas reduz o segundo. Como $n$ está dentro da raiz, é preciso quadruplicar a amostra para cortar o erro-padrão pela metade.

#exemplo("a média pode enganar em três anos de dados")[
Um fundo tem retorno mensal com média verdadeira de 0,80% e desvio-padrão de 4,80%. Qual a probabilidade de a média de 36 meses sair negativa?

Erro-padrão: $"4,80%"\/sqrt(36) = "0,80%"$. Pelo teorema, a média amostral é aproximadamente normal:
$ P(overline(X) < 0) = P(Z < (0 - "0,80") / "0,80") = P(Z < -"1,00") = "15,87%" $
Quase um em cada seis investidores de um fundo com média positiva veria média negativa em três anos completos. Por isso históricos curtos dizem pouco sobre habilidade.
]

Quando não há fórmula simples para o erro-padrão, como no caso da mediana, recorre-se à *reamostragem* (#emph[resampling]). O *bootstrap* sorteia, com reposição, muitas amostras do mesmo tamanho a partir da amostra original e usa o desvio-padrão das estatísticas obtidas como erro-padrão. O *jackknife* recalcula a estatística deixando uma observação de fora por vez, o que dá exatamente $n$ repetições e o mesmo resultado sempre. O Módulo 9 detalha o bootstrap.

=== 7.3 Estimadores e intervalos de confiança

Um *estimador pontual* (#emph[point estimator]) dá um único número para o parâmetro. Três propriedades definem um bom estimador:

- *não viesado* (#emph[unbiased]): em média, acerta o parâmetro; é por isso que a variância amostral divide por $n - 1$;
- *eficiente* (#emph[efficient]): entre os não viesados, é o de menor variância;
- *consistente* (#emph[consistent]): a probabilidade de ficar perto do parâmetro cresce quando $n$ cresce.

O *intervalo de confiança* (#emph[confidence interval]) acrescenta uma medida de precisão. Sua forma geral é

$ "estimativa pontual" plus.minus "fator de confiabilidade" times "erro-padrão" $

O *fator de confiabilidade* (#emph[reliability factor]) depende do *grau de confiança* $1 - alpha$ (#emph[degree of confidence]) e da distribuição. Com variância populacional desconhecida, a incerteza adicional de estimar $s$ é captada pela distribuição *t de Student*, simétrica, com caudas mais pesadas que a normal e definida pelos *graus de liberdade* (#emph[degrees of freedom]), aqui $n - 1$. Quando os graus de liberdade aumentam, a t converge para a normal.

$ overline(X) plus.minus z_(alpha\/2) sigma / sqrt(n) quad "(variância conhecida)" quad quad overline(X) plus.minus t_(alpha\/2, thin n-1) s / sqrt(n) quad "(variância desconhecida)" $

#table(columns: (1.6fr, 1fr, 1.3fr),
  table.header([Situação], [Amostra pequena ($n < 30$)], [Amostra grande ($n gt.eq 30$)]),
  [População normal, $sigma$ conhecido], [$z$], [$z$],
  [População normal, $sigma$ desconhecido], [$t$], [$t$ (o $z$ é aceito como aproximação)],
  [População não normal, $sigma$ conhecido], [não disponível], [$z$],
  [População não normal, $sigma$ desconhecido], [não disponível], [$t$ (o $z$ é aceito como aproximação)],
)

#exemplo("intervalo de 95% para o retorno médio")[
Uma amostra de 25 anos de um índice setorial tem retorno médio de 8,4% e desvio-padrão de 6,0%. Os retornos são aproximadamente normais e a variância da população é desconhecida.

+ Erro-padrão: $"6,0%"\/sqrt(25) = "1,2%"$.
+ Graus de liberdade: $25 - 1 = 24$. Para 95%, sobram 2,5% em cada cauda: $t = "2,064"$.
+ Margem: $"2,064" times "1,2%" = "2,48%"$.
+ Intervalo: $"8,4%" plus.minus "2,48%"$, ou seja, de 5,92% a 10,88%.

Com o fator normal 1,960 o intervalo seria de 6,05% a 10,75%, estreito demais para 25 observações.
]

#atencao[A interpretação formal é sobre o método: se repetíssemos a amostragem muitas vezes, 95% dos intervalos assim construídos conteriam o parâmetro. O parâmetro é fixo; um intervalo já calculado o contém ou não, e por isso a "probabilidade de 95%" pertence ao procedimento, e não àquele par de números. Tampouco significa que 95% dos *retornos* caem no intervalo; para isso usa-se o desvio-padrão, não o erro-padrão.]

O intervalo fica mais estreito quando a amostra aumenta, quando o desvio-padrão é menor ou quando se aceita um grau de confiança menor. Invertendo a fórmula, obtém-se o tamanho de amostra necessário para uma margem $E$:

$ n = ((z_(alpha\/2) times sigma) / E)^2 $

Com $sigma = "15%"$, margem de 3 pontos percentuais e 95% de confiança, $n = ("1,96" times 15\/3)^2 = "96,04"$. Arredonda-se sempre para cima: 97 observações. Ampliar a amostra tem um limite prático em finanças: voltar muito no tempo pode misturar regimes econômicos diferentes, isto é, populações diferentes.

=== 7.4 A lógica do teste de hipóteses

Uma *hipótese* é uma afirmação sobre um parâmetro. A *hipótese nula* $H_0$ (#emph[null hypothesis]) é mantida até que haja evidência suficiente contra ela, e sempre contém a igualdade ($=$, $lt.eq$ ou $gt.eq$). A *hipótese alternativa* $H_a$ (#emph[alternative hypothesis]) é a conclusão adotada quando a nula é rejeitada; em geral, é o que o pesquisador suspeita ser verdade.

O formato da alternativa define o tipo de teste:

- *bilateral* (#emph[two-tailed]): $H_0: mu = mu_0$ contra $H_a: mu eq.not mu_0$; a região de rejeição é repartida entre as caudas;
- *unilateral à direita* (#emph[right-tailed]): $H_0: mu lt.eq mu_0$ contra $H_a: mu > mu_0$;
- *unilateral à esquerda* (#emph[left-tailed]): $H_0: mu gt.eq mu_0$ contra $H_a: mu < mu_0$.

O roteiro tem seis passos: (1) enunciar as hipóteses; (2) escolher a estatística de teste e sua distribuição; (3) fixar o *nível de significância* $alpha$ (#emph[level of significance]); (4) definir a regra de decisão com o *valor crítico* (#emph[critical value]); (5) coletar os dados e calcular a estatística; (6) decidir e avaliar a relevância econômica. A estatística tem quase sempre a mesma forma:

$ "estatística de teste" = ("estimativa" - "valor sob " H_0) / "erro-padrão da estimativa" $

==== Erros e poder

Como a decisão se apoia em uma amostra, ela pode errar de duas maneiras.

#table(columns: (1.5fr, 1.5fr, 1.5fr),
  table.header([Decisão], [$H_0$ é verdadeira], [$H_0$ é falsa]),
  [Não rejeitar $H_0$], [Acerto, com probabilidade $1 - alpha$], [*Erro tipo II* (#emph[Type II error]), com probabilidade $beta$],
  [Rejeitar $H_0$], [*Erro tipo I* (#emph[Type I error]), com probabilidade $alpha$], [Acerto: *poder do teste* (#emph[power of a test]), $1 - beta$],
)

O erro tipo I é um alarme falso, como contratar um gestor sem habilidade. O erro tipo II é uma omissão: deixar de contratar um gestor que a tem. Com a amostra fixa, reduzir $alpha$ desloca o valor crítico para longe e aumenta $beta$. Só uma amostra maior reduz os dois ao mesmo tempo. O poder também cresce com o tamanho do efeito real e cai com a variabilidade dos dados.

#fig("01_metodos_quantitativos/figuras/07_poder", [Erros e poder no teste do exemplo a seguir. A curva da esquerda vale se a média verdadeira for zero; a da direita, se for 0,60%. O valor crítico de 0,41% separa as decisões.])

#exemplo("quanto poder tem um teste de três anos?")[
Testa-se $H_0: mu lt.eq 0$ para o retorno excedente mensal de um gestor, com $n = 36$, desvio-padrão de 1,5% suposto conhecido e $alpha = "5%"$. O erro-padrão é $"1,5%"\/6 = "0,25%"$.

A nula é rejeitada se a média passar de $"1,645" times "0,25%" = "0,411%"$. Suponha que a habilidade verdadeira seja de 0,60% ao mês. Então
$ 1 - beta = P(Z > ("0,411" - "0,60") / "0,25") = P(Z > -"0,755") = "77,5%" $
A chance de o teste não perceber essa habilidade é $beta = "22,5%"$. Com $alpha = "1%"$, o valor crítico sobe para 0,582% e o poder cai para 53%.
]

==== Valor-p

#definicao("valor-p (p-value)")[
Probabilidade, calculada sob a suposição de que $H_0$ é verdadeira, de obter uma estatística de teste ao menos tão extrema quanto a observada. É também o menor nível de significância em que a nula seria rejeitada.
]

A regra é direta: rejeita-se $H_0$ quando o valor-p é menor ou igual a $alpha$. No teste bilateral, o valor-p soma as duas caudas, portanto é o dobro do unilateral quando a distribuição é simétrica. O valor-p *não* é a probabilidade de a nula ser verdadeira, nem mede o tamanho do efeito.

Há também uma ligação com a seção anterior: em um teste bilateral ao nível $alpha$, rejeita-se $H_0: mu = mu_0$ exatamente quando $mu_0$ fica fora do intervalo de confiança de $1 - alpha$.

==== Significância estatística, relevância econômica e testes múltiplos

Um resultado pode ser estatisticamente significante e não valer nada em dinheiro. Com amostra enorme, um ganho médio de 0,02% por operação pode ter valor-p minúsculo e desaparecer depois de custos de transação, impostos e risco. A decisão de investimento exige as duas perguntas.

O outro cuidado é o *problema dos testes múltiplos* (#emph[multiple testing problem]). Se vinte estratégias inúteis e independentes forem testadas a 5%, a probabilidade de ao menos uma parecer significante é $1 - "0,95"^20 = "64,2%"$. Uma correção usual controla a *taxa de falsas descobertas* (#emph[false discovery rate]): ordenam-se os $m$ valores-p do menor para o maior e compara-se o de posição $i$ com $alpha times i\/m$, um corte bem mais exigente para os primeiros da lista.

=== 7.5 Testes sobre médias

==== Uma média

$ t_(n-1) = (overline(X) - mu_0) / (s\/sqrt(n)) quad quad quad z = (overline(X) - mu_0) / (sigma\/sqrt(n)) $

Usa-se $z$ quando a variância da população é conhecida e $t$ quando é estimada.

#exemplo("o Fundo Ipê gera retorno excedente?")[
Em 36 meses, o Fundo Ipê teve retorno excedente médio de 0,42% ao mês, com desvio-padrão de 1,50%.

*Teste bilateral a 5%.* $H_0: mu = 0$, $H_a: mu eq.not 0$. Com 35 graus de liberdade, os valores críticos são $plus.minus "2,030"$.
$ t = ("0,42%" - 0) / ("1,50%"\/sqrt(36)) = "0,42" / "0,25" = "1,68" $
Como 1,68 está entre $-"2,030"$ e 2,030, não se rejeita $H_0$. O valor-p é de 10,2%.

*Teste unilateral à direita.* O valor crítico passa a 1,690 e, por pouco, a nula ainda não é rejeitada (valor-p de 5,1%). A 10%, seria rejeitada. O fundo pode ter habilidade; a amostra não basta para afirmá-lo a 5%. Por isso se diz "não rejeitar $H_0$", e não "aceitar $H_0$".
]

==== Diferença entre duas médias, amostras independentes

Para comparar médias de duas populações normais, com amostras *independentes* e variâncias desconhecidas mas supostas iguais, combinam-se as variâncias em uma *variância agregada* (#emph[pooled variance]):

$ s_p^2 = ((n_1 - 1) s_1^2 + (n_2 - 1) s_2^2) / (n_1 + n_2 - 2) quad quad t = ((overline(X)_1 - overline(X)_2) - (mu_1 - mu_2)_0) / sqrt(s_p^2 / n_1 + s_p^2 / n_2) $

com $n_1 + n_2 - 2$ graus de liberdade. Se não for razoável supor variâncias iguais, há uma versão aproximada que usa $s_1^2$ e $s_2^2$ separadamente e um número ajustado de graus de liberdade.

#exemplo("retornos em dois regimes de juros")[
Retorno mensal médio de um índice em 20 meses de queda de juros: 1,10%, com $s_1 = "2,0%"$. Em 22 meses de alta: 0,30%, com $s_2 = "2,4%"$. As médias diferem a 5%?

$ s_p^2 = (19 times "4,00" + 21 times "5,76") / 40 = "196,96" / 40 = "4,924" $
$ t = ("1,10" - "0,30") / sqrt("4,924"\/20 + "4,924"\/22) = "0,80" / "0,686" = "1,17" $

O valor crítico bilateral com 40 graus de liberdade é 2,021. Não se rejeita a igualdade das médias, embora a diferença observada pareça grande: a variabilidade mensal domina.
]

==== Comparação pareada

Quando as duas séries são *dependentes*, por exemplo dois fundos observados nos mesmos meses, o teste anterior é inadequado. Calcula-se a diferença $d_i$ em cada par e testa-se a média das diferenças. É a *comparação pareada* (#emph[paired comparisons test]):

$ t_(n-1) = (overline(d) - mu_(d 0)) / (s_d\/sqrt(n)) $

Parear remove a oscilação comum às duas séries, como o movimento do mercado, e costuma dar um teste mais poderoso.

#exemplo("duas versões de uma estratégia")[
Um gestor roda duas versões da mesma estratégia nos mesmos 10 meses. As diferenças de retorno (nova menos antiga, em pontos percentuais) foram: 0,8; 0,3; −0,2; 1,1; 0,5; 0,9; −0,4; 0,6; 0,7; 4,5.

A média é $overline(d) = "0,88"$ e o desvio-padrão, $s_d = "1,356"$. Logo
$ t = "0,88" / ("1,356"\/sqrt(10)) = "0,88" / "0,4289" = "2,05" $
Com 9 graus de liberdade, o crítico bilateral a 5% é 2,262: não se rejeita $H_0$. Repare no último mês, muito diferente dos demais: ele eleva a média, mas eleva ainda mais o desvio-padrão. Voltaremos a esses dados na seção 7.8.
]

=== 7.6 Testes sobre variâncias

==== Uma variância: qui-quadrado

Para testar se a variância de uma população normal é igual a um valor $sigma_0^2$, usa-se a estatística *qui-quadrado* (#emph[chi-square]):

$ chi^2_(n-1) = ((n - 1) s^2) / sigma_0^2 $

A distribuição qui-quadrado só assume valores não negativos e é assimétrica à direita. Os valores críticos das duas caudas são, portanto, diferentes e precisam ser lidos separadamente.

#exemplo("o fundo respeita o limite de volatilidade?")[
A política exige desvio-padrão mensal de no máximo 4,0%. Em 25 meses, o desvio-padrão amostral foi de 5,2%. Testa-se $H_0: sigma^2 lt.eq 16$ contra $H_a: sigma^2 > 16$ (em pontos percentuais ao quadrado).
$ chi^2 = (24 times "5,2"^2) / "4,0"^2 = (24 times "27,04") / 16 = "40,56" $
O valor crítico à direita, com 24 graus de liberdade e 5%, é 36,415. Rejeita-se $H_0$: há evidência de que o limite foi ultrapassado. A hipótese é sobre a *variância*, mesmo quando a política fala em desvio-padrão.
]

==== Duas variâncias: teste F

Para comparar as variâncias de duas populações normais com amostras independentes, usa-se a razão

$ F = s_1^2 / s_2^2, quad "com " n_1 - 1 " e " n_2 - 1 " graus de liberdade" $

Por convenção, a maior variância vai no numerador, de modo que basta comparar com o valor crítico da cauda direita. Em um teste bilateral a 5%, esse valor é o que deixa 2,5% à direita.

Suponha desvios-padrão mensais de 6,0% e 4,5% em dois subperíodos com 31 observações cada. Então $F = 36\/"20,25" = "1,78"$. O valor crítico bilateral a 5% com 30 e 30 graus de liberdade é 2,074: a diferença de volatilidade não é significante. Os testes qui-quadrado e F são muito sensíveis à falta de normalidade, mais do que o teste t.

=== 7.7 Correlação e independência

==== Correlação linear

Para dados aproximadamente normais, testa-se se a correlação populacional é nula, $H_0: rho = 0$, com

$ t_(n-2) = (r sqrt(n - 2)) / sqrt(1 - r^2) $

Com $r = "0,35"$ e $n = 30$,
$ t = ("0,35" times sqrt(28)) / sqrt(1 - "0,1225") = "1,98", $
abaixo do crítico de 2,048 (28 graus de liberdade): não se rejeita. A mesma correlação com $n = 40$ daria $t = "2,30"$, acima de 2,024. O tamanho da amostra decide se uma dada correlação é distinguível de zero.

==== Correlação de postos de Spearman

Quando a relação não é linear, há valores extremos ou os dados são apenas ordenados, calcula-se a correlação entre as *posições* (postos, #emph[ranks]). É a *correlação de postos de Spearman* (#emph[Spearman rank correlation]):

$ r_s = 1 - (6 sum d_i^2) / (n (n^2 - 1)) $

em que $d_i$ é a diferença entre os postos da observação $i$ nas duas variáveis. O valor vai de $-1$ a $+1$. Para amostras maiores, usa-se a mesma estatística t da correlação linear; para amostras muito pequenas, há tabela própria.

#exemplo("taxas altas compram desempenho?")[
Dez fundos foram ordenados pela taxa de administração (1 = menor) e pelo retorno líquido (1 = menor):

#table(columns: (1.4fr, ..(1fr,) * 10), align: center,
  table.header([Posto], [1], [2], [3], [4], [5], [6], [7], [8], [9], [10]),
  [Taxa], [1], [2], [3], [4], [5], [6], [7], [8], [9], [10],
  [Retorno], [9], [10], [7], [5], [8], [6], [2], [4], [1], [3],
  [$d^2$], [64], [64], [16], [1], [9], [0], [25], [16], [64], [49],
)

A soma dos $d^2$ é 308. Logo $r_s = 1 - (6 times 308)\/(10 times 99) = 1 - "1,867" = -"0,867"$. A estatística aproximada é
$ t = (-"0,867" times sqrt(8)) / sqrt(1 - "0,751") = -"4,91", $
além de $-"2,306"$ (8 graus de liberdade, bilateral a 5%). Rejeita-se a ausência de associação: nesta amostra, fundos mais caros ficaram nas piores posições.
]

==== Independência em tabelas de contingência

Quando as duas variáveis são categorias, como estilo e faixa de risco, os dados vêm em uma *tabela de contingência* (#emph[contingency table]). A pergunta é se a classificação em uma variável depende da outra. Sob independência, a frequência esperada em cada célula é

$ E_(i j) = ("total da linha " i times "total da coluna " j) / "total geral" $

e a estatística soma os desvios padronizados ao quadrado:

$ chi^2 = sum_i sum_j (O_(i j) - E_(i j))^2 / E_(i j), quad "com " (r - 1)(c - 1) " graus de liberdade" $

#exemplo("estilo e volatilidade são independentes?")[
Duzentos fundos foram classificados por estilo e por faixa de volatilidade. Entre parênteses, a frequência esperada.

#table(columns: (1.4fr, 1fr, 1fr, 1fr, 0.8fr),
  table.header([Estilo], [Baixa], [Média], [Alta], [Total]),
  [Valor], [50 (40,8)], [44 (42,0)], [26 (37,2)], [120],
  [Crescimento], [18 (27,2)], [26 (28,0)], [36 (24,8)], [80],
  [Total], [68], [70], [62], [200],
)

A primeira esperada é $120 times 68\/200 = "40,8"$. A estatística é
$ chi^2 = "2,07" + "0,10" + "3,37" + "3,11" + "0,14" + "5,06" = "13,85" $
Os graus de liberdade são $(2 - 1)(3 - 1) = 2$ e o valor crítico a 5% é 5,991. Rejeita-se a independência: fundos de crescimento aparecem na faixa alta mais do que o esperado. O teste é sempre unilateral à direita, porque só desvios grandes, em qualquer direção, elevam a estatística.
]

=== 7.8 Testes paramétricos e não paramétricos

Um *teste paramétrico* (#emph[parametric test]) trata de um parâmetro e depende de suposições sobre a distribuição, em geral a normalidade. Um *teste não paramétrico* (#emph[non-parametric test]) exige suposições mínimas, ou não se refere a um parâmetro. Ele é mais adequado quando:

- os dados violam as suposições do teste paramétrico, sobretudo em amostras pequenas;
- há valores extremos que distorcem a média;
- os dados são postos ou estão em escala ordinal, como classificações de crédito;
- a pergunta não envolve um parâmetro, por exemplo se uma sequência é aleatória.

O preço dessa robustez é o poder. Se as suposições do teste paramétrico valem, ele usa mais informação e detecta melhor o efeito, porque o não paramétrico troca valores por postos.

#table(columns: (1.5fr, 1.35fr, 1.75fr),
  table.header([Pergunta], [Paramétrico], [Não paramétrico]),
  [Uma média ou mediana], [$t$ ou $z$ de uma amostra], [Postos sinalizados de Wilcoxon (#emph[signed-rank test])],
  [Duas amostras independentes], [$t$ de diferença de médias], [Soma de postos de Mann-Whitney (#emph[rank-sum test])],
  [Pares dependentes], [$t$ pareado], [Postos sinalizados ou teste do sinal (#emph[sign test])],
  [Associação entre duas variáveis], [$t$ da correlação de Pearson], [Spearman; qui-quadrado de independência para categorias],
)

O *teste de postos sinalizados* funciona assim: ordenam-se as diferenças pelo valor *absoluto*, atribuem-se postos de 1 a $n$ (descartando zeros e usando o posto médio nos empates), devolve-se o sinal original a cada posto e somam-se os positivos e os negativos. Se não houver efeito, as duas somas devem ser parecidas.

#exemplo("os mesmos dez meses, agora com postos")[
Nas diferenças da seção 7.5, apenas duas são negativas: −0,2 (menor valor absoluto, posto 1) e −0,4 (posto 3). A soma dos postos negativos é $1 + 3 = 4$ e a dos positivos, $55 - 4 = 51$. Para $n = 10$, a nula é rejeitada a 5%, bilateralmente, se a menor soma for 8 ou menos. Como $4 lt.eq 8$, rejeita-se.

O valor exato do teste é $p = "1,4%"$, contra 7,0% do teste t. O mês de 4,5 pontos, que inflou o desvio-padrão, aqui conta apenas como "a maior diferença". Em amostra pequena e com valor extremo, os postos dão uma leitura mais confiável.
]

=== 7.9 Valores críticos usados neste módulo

Na prova, os valores críticos costumam vir no enunciado, mas os da normal devem ser memorizados.

#table(columns: (1.7fr, 1fr, 1fr, 1fr),
  table.header([Normal padrão], [90%], [95%], [99%]),
  [Bilateral (intervalo de confiança)], [1,645], [1,960], [2,576],
  [Unilateral], [1,282], [1,645], [2,326],
)
#table(columns: (1.7fr, 1fr, 1fr, 1fr),
  table.header([t de Student (graus de liberdade)], [5% em uma cauda], [2,5% em cada cauda], [0,5% em cada cauda]),
  [8], [1,860], [2,306], [3,355],
  [9], [1,833], [2,262], [3,250],
  [15], [1,753], [2,131], [2,947],
  [24], [1,711], [2,064], [2,797],
  [35], [1,690], [2,030], [2,724],
  [40], [1,684], [2,021], [2,704],
)
#table(columns: (2.4fr, 1.6fr, 1fr),
  table.header([Outras distribuições], [Área à direita], [Valor]),
  [Qui-quadrado, 2 graus de liberdade], [5%], [5,991],
  [Qui-quadrado, 20 graus de liberdade], [5%], [31,410],
  [Qui-quadrado, 24 graus de liberdade], [5%], [36,415],
  [F, 30 e 30 graus de liberdade], [5%], [1,841],
  [F, 30 e 30 graus de liberdade], [2,5%], [2,074],
)

#prova[
- Muitas questões não pedem conta, só a escolha do teste. Pergunte nesta ordem: média, variância ou associação? Uma ou duas amostras? Independentes ou pareadas? As suposições de normalidade valem?
- O enunciado que diz "testar se é *maior*" pede teste unilateral. Usar o valor crítico bilateral é o erro mais comum.
- A alternativa "aceitar a hipótese nula" é redação incorreta; o certo é "não rejeitar" (#emph[fail to reject]).
- Memorize os graus de liberdade: $n - 1$ (uma média, pares, uma variância), $n_1 + n_2 - 2$ (duas médias), $n - 2$ (correlação), $(r-1)(c-1)$ (independência).
- Reduzir $alpha$ sem mudar $n$ aumenta o erro tipo II e reduz o poder.
]

#resumo[
- O teorema central do limite garante que a média amostral é aproximadamente normal em amostras grandes, com erro-padrão $s\/sqrt(n)$, qualquer que seja a população com variância finita.
- Amostragem estratificada sorteia em todos os grupos; a de conglomerados, em alguns.
- Intervalo de confiança: estimativa, mais ou menos fator de confiabilidade vezes erro-padrão; usa-se t quando a variância é desconhecida.
- Erro tipo I é rejeitar uma nula verdadeira ($alpha$); tipo II é não rejeitar uma nula falsa ($beta$); poder é $1 - beta$.
- O valor-p é o menor nível de significância que levaria à rejeição, não a probabilidade de a nula ser verdadeira.
- Médias usam t ou z; uma variância, qui-quadrado; duas variâncias, F; categorias, qui-quadrado de independência.
- Amostras dependentes pedem o teste pareado.
- Testes não paramétricos são preferíveis com amostras pequenas não normais, valores extremos ou dados ordinais, ao custo de algum poder.
- Significância estatística não garante relevância econômica, e testar muitas ideias produz descobertas falsas.
]

#questoes((
  (q: [Uma amostra de 144 retornos semanais tem desvio-padrão de 6%. O erro-padrão da média amostral é mais próximo de:],
   a: [0,04%.], b: [0,50%.], c: [6,00%.], r: "B",
   e: [$"6%"\/sqrt(144) = "0,50%"$. A alternativa A divide por $n$ em vez de $sqrt(n)$; a C confunde o erro-padrão com o próprio desvio-padrão da amostra.]),
  (q: [Segundo o teorema central do limite, quando o tamanho da amostra aumenta, é mais provável que:],
   a: [a distribuição da média amostral se aproxime da normal, mesmo que a população não seja normal.], b: [a distribuição da população se aproxime da normal.], c: [a variância da média amostral se aproxime da variância da população.], r: "A",
   e: [O teorema trata da distribuição da média amostral. A população tem forma própria e não muda com o tamanho da amostra (B). A variância da média é $sigma^2\/n$ e se aproxima de zero, não de $sigma^2$ (C).]),
  (q: [Uma amostra de 16 retornos anuais de uma população normal, com variância desconhecida, tem média de 5,0% e desvio-padrão de 4,0%. Os valores de t com 15 graus de liberdade são 1,753 (5% em uma cauda) e 2,131 (2,5% em uma cauda). O intervalo de confiança de 95% para a média é mais próximo de:],
   a: [3,25% a 6,75%.], b: [3,04% a 6,96%.], c: [2,87% a 7,13%.], r: "C",
   e: [O erro-padrão é $"4%"\/sqrt(16) = "1%"$ e a margem é $"2,131" times "1%" = "2,13%"$. A alternativa A usa 1,753, que daria 90% de confiança; a B usa 1,960 da normal, inadequado com variância desconhecida e amostra pequena.]),
  (q: [Para montar uma carteira que acompanhe um índice de títulos, um gestor divide o índice em células por prazo e classificação de crédito e sorteia títulos dentro de cada célula, na proporção do peso dela. O método é mais bem descrito como amostragem:],
   a: [sistemática.], b: [aleatória estratificada.], c: [por conglomerados.], r: "B",
   e: [Todas as células contribuem com títulos sorteados, o que caracteriza a estratificada. Na sistemática (A), escolhe-se um elemento a cada $k$ de uma lista. Na de conglomerados (C), só alguns grupos seriam sorteados.]),
  (q: [Uma analista reduz o nível de significância de 5% para 1%, mantendo o tamanho da amostra. O efeito mais provável é:],
   a: [reduzir a probabilidade de erro tipo II.], b: [aumentar a probabilidade de erro tipo I.], c: [reduzir o poder do teste.], r: "C",
   e: [Um nível menor torna a rejeição mais difícil: cai o erro tipo I, sobe o tipo II e cai o poder, que é $1 - beta$. A e B invertem o sentido dos dois erros.]),
  (q: [Um teste bilateral da hipótese de que o retorno excedente médio é zero tem valor-p de 0,032. A conclusão mais adequada é que a hipótese nula:],
   a: [é rejeitada a 5%, mas não a 1%.], b: [é rejeitada a 5% e a 1%.], c: [tem 3,2% de probabilidade de ser verdadeira.], r: "A",
   e: [Rejeita-se quando o valor-p não passa de $alpha$: 0,032 é menor que 0,05 e maior que 0,01, o que elimina B. O valor-p é calculado supondo a nula verdadeira, logo não mede a probabilidade de ela o ser (C).]),
  (q: [O custo de execução de 12 carteiras foi medido antes e depois da troca do sistema de ordens. Para testar se o custo médio mudou, supondo diferenças normais, o teste mais adequado é o:],
   a: [t pareado, com 11 graus de liberdade.], b: [t de duas amostras independentes, com 22 graus de liberdade.], c: [F de igualdade de variâncias, com 11 e 11 graus de liberdade.], r: "A",
   e: [As mesmas carteiras aparecem nas duas medições, portanto as amostras são dependentes: testa-se a média das 12 diferenças, com $12 - 1 = 11$ graus de liberdade. O teste B supõe independência; o C compara variâncias, não médias.]),
  (q: [Uma amostra de 21 meses de uma estratégia tem variância de 0,0030. Testa-se, a 5%, $H_0: sigma^2 lt.eq "0,0018"$ contra $H_a: sigma^2 > "0,0018"$. O valor crítico do qui-quadrado com 20 graus de liberdade é 31,410. A estatística de teste e a decisão são mais próximas de:],
   a: [1,67; não rejeitar $H_0$.], b: [33,33; não rejeitar $H_0$.], c: [33,33; rejeitar $H_0$.], r: "C",
   e: [$chi^2 = 20 times "0,0030"\/"0,0018" = "33,33"$, acima de 31,410, logo rejeita-se. A alternativa A é só a razão das variâncias, sem multiplicar por $n - 1$; a B calcula certo e inverte a regra de decisão na cauda direita.]),
  (q: [Um pesquisador quer medir a associação entre a classificação de crédito de 15 emissores (dados ordinais) e a posição deles em um ranking de governança. O teste mais adequado é baseado:],
   a: [na correlação de Pearson.], b: [na correlação de postos de Spearman.], c: [na estatística F de duas variâncias.], r: "B",
   e: [Dados ordinais pedem postos, e Spearman é a medida de associação entre postos. Pearson (A) exige variáveis em escala numérica e, para o teste, normalidade. O teste F (C) compara dispersões e nada diz sobre associação.]),
  (q: [A correlação amostral entre os retornos de dois ativos, com 27 observações, é de 0,40. O valor crítico bilateral de t a 5%, com 25 graus de liberdade, é 2,060. A estatística de teste e a decisão sobre $H_0: rho = 0$ são mais próximas de:],
   a: [2,00; não rejeitar $H_0$.], b: [2,18; rejeitar $H_0$.], c: [2,38; rejeitar $H_0$.], r: "B",
   e: [$t = "0,40" times sqrt(25)\/sqrt(1 - "0,16") = 2\/"0,9165" = "2,18"$, acima de 2,060. A alternativa A esquece o denominador; a C divide por $1 - r^2$ sem tirar a raiz.]),
))
