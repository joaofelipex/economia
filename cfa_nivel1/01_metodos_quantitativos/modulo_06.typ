#import "../estilo.typ": *
== Módulo 6 --- Distribuições de preços e retornos

#objetivos[
- Calcular esperança, variância e covariância a partir de cenários e de probabilidades conjuntas.
- Usar informação condicional: árvores, probabilidade total e decomposição da variância.
- Atualizar probabilidades com a fórmula de Bayes, inclusive em etapas sucessivas.
- Reconhecer as distribuições mais usadas em finanças e seus momentos.
- Calcular probabilidades com a normal e aplicar o critério de segurança em primeiro lugar.
- Explicar por que preços são modelados como lognormais e obter a média e o desvio dessa distribuição.
]

=== 6.1 De dados a modelos

O módulo anterior resumiu o que *aconteceu*. Este trata do que *pode acontecer*. Uma *variável aleatória* (#emph[random variable]) é uma quantidade cujo valor futuro é incerto, como o retorno de uma ação no próximo ano. Uma *distribuição de probabilidade* (#emph[probability distribution]) lista os resultados possíveis e suas probabilidades.

Se os resultados podem ser contados, a variável é *discreta*, e uma função de probabilidade $p(x)$ atribui um número a cada um. Se podem assumir qualquer valor em um intervalo, a variável é *contínua*, e uma *função densidade* (#emph[probability density function], pdf) distribui a probabilidade como área. Nesse caso, a probabilidade de um valor exato é zero, e só intervalos têm probabilidade positiva. A *função de distribuição acumulada* (#emph[cumulative distribution function], cdf), $F(x) = P(X <= x)$, serve para os dois tipos.

Probabilidades vêm de três fontes: frequência em dados passados (#emph[empirical]), julgamento de quem analisa (#emph[subjective]) e dedução lógica (#emph[a priori]), como em dados e moedas. Venham de onde vierem, ficam entre 0 e 1, e as de todos os resultados possíveis somam 1.

=== 6.2 Esperança, variância e covariância incondicionais

O *valor esperado* (#emph[expected value]) é a média dos resultados ponderada pelas probabilidades. A variância é a média ponderada dos quadrados dos desvios:
$ E(X) = sum_i P(x_i) x_i quad quad sigma^2(X) = sum_i P(x_i) [x_i - E(X)]^2 = E(X^2) - [E(X)]^2 $

Não há divisão por $n$ nem por $n - 1$: as probabilidades já fazem o papel de pesos. O $n - 1$ pertence a amostras; aqui a distribuição é conhecida por hipótese.

A covariância usa as *probabilidades conjuntas* (#emph[joint probabilities]), isto é, a chance de cada par de resultados ocorrer ao mesmo tempo:
$ "Cov"(X, Y) = sum_i sum_j P(x_i, y_j) [x_i - E(X)] [y_j - E(Y)] = E(X Y) - E(X) E(Y) $

#exemplo("dois ativos em três cenários")[
#table(columns: (1fr, auto, auto, auto),
  table.header([Cenário], [Probabilidade], [Ativo A], [Ativo B]),
  [Recessão], [0,25], [−10%], [4%],
  [Normal], [0,50], [8%], [5%],
  [Expansão], [0,25], [22%], [2%],
)
*Esperanças.* $E(A) = "0,25" times (−10) + "0,50" times 8 + "0,25" times 22 = "7,0%"$ e $E(B) = 1 + "2,5" + "0,5" = "4,0%"$.

*Variâncias.* Desvios de A: −17, 1 e 15. $sigma_A^2 = "0,25" times 289 + "0,50" times 1 + "0,25" times 225 = "129,0"$, logo $sigma_A = "11,36%"$. Desvios de B: 0, 1 e −2. $sigma_B^2 = 0 + "0,50" + "1,00" = "1,5"$, logo $sigma_B = "1,22%"$.

*Covariância.* $"0,25" times (−17)(0) + "0,50" times (1)(1) + "0,25" times (15)(−2) = "−7,0"$.

*Correlação.* $"−7,0"\/("11,36" times "1,22") = "−0,50"$. O Ativo B amortece as oscilações de A.
]

Regras que poupam tempo, com $a$ e $b$ constantes:
$ E(a X + b Y) = a E(X) + b E(Y) $
$ sigma^2(a X + b Y) = a^2 sigma^2(X) + b^2 sigma^2(Y) + 2 a b "Cov"(X, Y) $
A segunda é a base da teoria de carteiras do Módulo 8. Se $X$ e $Y$ são *independentes*, então $E(X Y) = E(X) E(Y)$ e a covariância é zero. O inverso não vale: covariância zero não garante independência.

=== 6.3 Esperanças e variâncias condicionais

Uma *probabilidade condicional* (#emph[conditional probability]) incorpora uma informação: $P(A | B)$ é a chance de A *dado que* B ocorreu, igual a $P(A B)\/P(B)$. O valor esperado de uma variável calculado com essas probabilidades é o *valor esperado condicional* (#emph[conditional expected value]), $E(X | S)$, e a *variância condicional* (#emph[conditional variance]), $sigma^2(X | S)$, mede a incerteza que resta depois de conhecido o cenário.

#proposicao("esperança e variância totais")[
Se os cenários $S_1, dots, S_n$ são mutuamente exclusivos e cobrem todas as possibilidades,
$ E(X) = sum_i P(S_i) E(X | S_i) $
$ sigma^2(X) = underbrace(sum_i P(S_i) sigma^2(X | S_i), "média das variâncias condicionais") + underbrace(sum_i P(S_i) [E(X | S_i) - E(X)]^2, "variância das médias condicionais") $
]

A primeira igualdade é a *regra da probabilidade total para esperanças* (#emph[total probability rule for expected value]). A segunda separa a incerteza em duas partes: a que existe *dentro* de cada cenário e a que existe *entre* cenários. Um bom indicador econômico elimina a segunda, mas não a primeira.

#exemplo("árvore de probabilidade")[
A mineradora Serra Azul gera fluxo de caixa por ação que depende do preço do minério. O preço sobe com probabilidade 0,6 e cai com 0,4. Se sobe, o fluxo é \$5,00 (probabilidade 0,7) ou \$4,00 (0,3). Se cai, é \$3,50 (0,5) ou \$2,50 (0,5).

*Esperanças condicionais.* $E(X | "sobe") = "0,7" times 5 + "0,3" times 4 = "4,70"$ e $E(X | "cai") = "0,5" times "3,50" + "0,5" times "2,50" = "3,00"$.

*Esperança total.* $"0,6" times "4,70" + "0,4" times "3,00" = "4,02"$.

*Variâncias condicionais.* No primeiro ramo, $"0,7" times ("0,30")^2 + "0,3" times ("0,70")^2 = "0,21"$; no segundo, $"0,5" times ("0,50")^2 + "0,5" times ("0,50")^2 = "0,25"$.

*Variância total.* Dentro dos cenários: $"0,6" times "0,21" + "0,4" times "0,25" = "0,226"$. Entre cenários: $"0,6" times ("4,70" - "4,02")^2 + "0,4" times ("3,00" - "4,02")^2 = "0,694"$. Total: 0,920, com desvio-padrão de \$0,96.

Cerca de três quartos da incerteza vêm do preço do minério. É essa a variável que merece mais pesquisa.
]

#fig("01_metodos_quantitativos/figuras/m06_arvore", [Árvore do fluxo de caixa por ação da Serra Azul. A probabilidade de cada ponta é o produto das probabilidades do caminho.])

A covariância admite a mesma decomposição:
$ "Cov"(X, Y) = sum_i P(S_i) "Cov"(X, Y | S_i) + "Cov"[E(X | S), E(Y | S)] $
A consequência prática é relevante. Suponha dois ativos com covariância de 0,0010 em regime calmo (probabilidade 0,7) e de 0,0120 em crise (0,3). As médias são 10% e 6% no regime calmo, −8% e 1% na crise.

A média das covariâncias condicionais é $"0,7" times "0,0010" + "0,3" times "0,0120" = "0,0043"$. As médias totais são 4,6% e 4,5%, e a covariância entre as médias condicionais é $"0,7" times ("0,054")("0,015") + "0,3" times (−"0,126")(−"0,035") = "0,0019"$. A covariância total é 0,0062. Um investidor que só observou o período calmo usaria 0,0010 e acharia que diversifica muito mais do que de fato diversifica.

=== 6.4 Atualização bayesiana

Um analista começa com uma opinião e recebe uma informação. Quanto deve mudar de ideia? A *fórmula de Bayes* (#emph[Bayes' formula]) responde:
$ P(H | I) = (P(I | H) times P(H)) / P(I) $
em que $P(H)$ é a *probabilidade a priori* (#emph[prior]) da hipótese; $P(I | H)$, a *verossimilhança* (#emph[likelihood]), é a chance de observar a informação se a hipótese for verdadeira; $P(H | I)$ é a *probabilidade a posteriori* (#emph[posterior]). O denominador soma todas as maneiras de a informação ocorrer: $P(I) = sum_j P(I | H_j) P(H_j)$.

#exemplo("sinal de alerta de crédito")[
De cada cem empresas de um setor, cinco ficam inadimplentes no ano. Um modelo emite alerta para 80% das que ficarão inadimplentes e, por engano, para 10% das que não ficarão. A empresa Cambuí recebeu alerta. Qual a probabilidade de inadimplência?

Probabilidade de alerta: $"0,80" times "0,05" + "0,10" times "0,95" = "0,040" + "0,095" = "0,135"$.
$ P("inadimplência" | "alerta") = "0,040" / "0,135" = "29,6%" $

O alerta multiplicou a probabilidade por quase seis, de 5% para 29,6%, mas a empresa ainda é mais provavelmente saudável. Quem responde 80% confunde $P(I | H)$ com $P(H | I)$ e ignora que inadimplências são raras.
]

Com mais de duas hipóteses, uma tabela organiza a conta. Uma varejista pode encontrar demanda forte, normal ou fraca. Ela anuncia aumento da projeção de vendas, e o analista atualiza suas probabilidades:

#table(columns: (1fr, auto, auto, auto, auto),
  table.header([Demanda], [A priori], [$P("anúncio" | "demanda")$], [Produto], [A posteriori]),
  [Forte], [0,30], [0,60], [0,18], [0,18 ÷ 0,29 = 62,1%],
  [Normal], [0,50], [0,20], [0,10], [0,10 ÷ 0,29 = 34,5%],
  [Fraca], [0,20], [0,05], [0,01], [0,01 ÷ 0,29 = 3,4%],
  [Soma], [1,00], [], [0,29], [100%],
)

#exemplo("o gestor é bom ou teve sorte?")[
Você acredita que 20% dos gestores têm habilidade. Um gestor habilidoso supera o índice em 70% dos anos; um sem habilidade, em 50%. Um gestor supera o índice por cinco anos seguidos.

Após o primeiro ano: $("0,70" times "0,20")\/("0,70" times "0,20" + "0,50" times "0,80") = "0,14"\/"0,54" = "25,9%"$. Esse valor vira a probabilidade a priori do segundo ano, e assim por diante:

#table(columns: (1.4fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  table.header([Anos seguidos], [0], [1], [2], [3], [4], [5]),
  [Probabilidade de habilidade], [20,0%], [25,9%], [32,9%], [40,7%], [49,0%], [57,3%],
)
Depois de cinco anos vencendo, a chance de haver habilidade é pouco maior que a de uma moeda. A conclusão depende da probabilidade inicial, e deve depender: com dados tão ruidosos, o ponto de partida pesa.
]

Montar um problema bayesiano é, em resumo, seguir quatro passos: listar hipóteses exclusivas e exaustivas; atribuir a cada uma a probabilidade a priori; perguntar quão provável seria a informação sob cada hipótese; multiplicar e dividir pela soma. *Se a informação é igualmente provável sob todas as hipóteses, ela não muda nada.*

=== 6.5 Momentos e principais distribuições

*Momentos* (#emph[moments]) são números que resumem a forma de uma distribuição. O primeiro é a média; o segundo, em torno da média, é a variância; o terceiro e o quarto, padronizados, são a assimetria e a curtose.

==== Discretas

*Uniforme discreta* (#emph[discrete uniform]): $n$ resultados igualmente prováveis, como um dado.

*Bernoulli*: um único experimento com sucesso (1) de probabilidade $p$ ou fracasso (0).

*Binomial*: número de sucessos em $n$ experimentos independentes com a mesma probabilidade $p$:
$ P(X = x) = n! / (x! (n - x)!) p^x (1 - p)^(n - x) $
Se uma ação sobe em um dia com probabilidade 0,6, independentemente dos outros dias, a chance de exatamente quatro altas em cinco dias é $5 times "0,6"^4 times "0,4" = "0,259"$. O número esperado de altas é $5 times "0,6" = 3$. A binomial é a base das árvores de preços usadas para avaliar opções.

==== Contínuas

*Uniforme contínua* (#emph[continuous uniform]): densidade constante entre $a$ e $b$. Se o crescimento do lucro é uniforme entre 2% e 10%, a chance de ficar abaixo de 5% é $(5 - 2)\/(10 - 2) = "37,5%"$.

*Normal* e *lognormal*: tratadas a seguir, por serem o modelo-padrão de retornos e de preços.

*t de Student*, *qui-quadrado* (#emph[chi-square]) e *F*: surgem de amostras de uma normal e servem aos testes do Módulo 7. A t é simétrica como a normal, com caudas mais pesadas, e se aproxima dela quando os graus de liberdade aumentam. A qui-quadrado e a F só assumem valores não negativos e têm assimetria positiva.

#table(columns: (1.15fr, 1fr, 1.3fr, 1.5fr),
  table.header([Distribuição], [Média], [Variância], [Forma]),
  [Bernoulli], [$p$], [$p(1 - p)$], [Simétrica só se $p = "0,5"$],
  [Binomial], [$n p$], [$n p (1 - p)$], [Simétrica só se $p = "0,5"$],
  [Uniforme contínua], [$(a + b)\/2$], [$(b - a)^2\/12$], [Simétrica; excesso de curtose negativo (−1,2)],
  [Normal], [$mu$], [$sigma^2$], [Assimetria 0; curtose 3],
  [Lognormal], [$e^(mu + sigma^2\/2)$], [$e^(2 mu + sigma^2)(e^(sigma^2) - 1)$], [Assimetria positiva; valores só positivos],
  [t, com $nu$ graus de liberdade], [0 (se $nu > 1$)], [$nu\/(nu - 2)$ (se $nu > 2$)], [Simétrica; caudas pesadas],
  [Qui-quadrado, $nu$ graus], [$nu$], [$2 nu$], [Assimetria positiva, que diminui com $nu$],
)

=== 6.6 A distribuição normal

A *normal* (#emph[normal distribution]) é descrita por apenas dois parâmetros, $mu$ e $sigma^2$. É simétrica, vai de menos a mais infinito, e somas de variáveis normais conjuntas também são normais, propriedade que permite passar de ativos para carteiras. Os intervalos centrais a decorar são:

#table(columns: (1.4fr, 1fr, 1fr, 1fr, 1fr),
  table.header([Probabilidade no intervalo], [68%], [90%], [95%], [99%]),
  [Desvios-padrão em torno da média], [±1,00], [±1,645], [±1,96], [±2,58],
)

Para qualquer outra probabilidade, *padroniza-se* (#emph[standardizing]): converte-se o valor em número de desvios-padrão até a média,
$ Z = (X - mu) / sigma $
e consulta-se a normal padrão (#emph[standard normal distribution]), de média 0 e variância 1. Sua acumulada é $N(z)$, e a simetria dá $N(−z) = 1 - N(z)$.

#exemplo("probabilidades de um retorno anual")[
O retorno de uma carteira é normal, com média 9% e desvio-padrão 15%.

- *Prejuízo*: $z = (0 - 9)\/15 = "−0,60"$ e $N("−0,60") = "27,4%"$.
- *Retorno acima de 24%*: $z = (24 - 9)\/15 = 1$ e $1 - N(1) = "15,9%"$.
- *Entre 0% e 24%*: $"84,1%" - "27,4%" = "56,7%"$.
- *Limite que só é ultrapassado para baixo em 5% dos anos*: $9 - "1,645" times 15 = "−15,7%"$.
]

A *normal multivariada* (#emph[multivariate normal]) descreve vários retornos ao mesmo tempo. Com $n$ ativos, exige $n$ médias, $n$ variâncias e $n (n - 1)\/2$ correlações distintas. Com 30 ativos são 435 correlações, o que explica o interesse por modelos que reduzam esse número.

==== Segurança em primeiro lugar

O risco de ficar abaixo de um retorno mínimo $R_L$ é o *risco de insuficiência* (#emph[shortfall risk]). O critério de *segurança em primeiro lugar* de Roy (#emph[safety-first criterion]) escolhe a carteira que minimiza essa probabilidade. Com retornos normais, isso equivale a *maximizar*
$ "SFRatio" = (E(R_P) - R_L) / sigma_P $
pois $P(R_P < R_L) = N(−"SFRatio")$. Com meta de 3%, uma carteira de média 10% e desvio 14% tem razão 0,50 e risco de insuficiência de 30,9%; outra, de média 8% e desvio 9%, tem razão 0,56 e risco de 28,9%. A segunda é preferida, mesmo com retorno esperado menor. Se $R_L$ for a taxa livre de risco, a razão é o índice de Sharpe.

==== Limites do modelo normal

Retornos diários de ações têm caudas mais pesadas e, em índices, assimetria negativa. A normal funciona razoavelmente para horizontes longos e carteiras diversificadas, e mal para extremos de curto prazo e para posições com opções. Além disso, a normal admite qualquer valor, e um ativo de responsabilidade limitada não perde mais de 100%. Para preços, usa-se outra distribuição.

=== 6.7 A distribuição lognormal e os preços

Uma variável é *lognormal* (#emph[lognormal distribution]) se seu logaritmo natural é normal. Duas características a tornam adequada para preços: é limitada inferiormente por zero e tem cauda longa à direita. Um preço não fica negativo, mas pode se multiplicar várias vezes.

A ligação com o Módulo 2 é direta. O retorno contínuo de um período longo é a soma dos retornos contínuos de períodos curtos. Se estes são *independentes e identicamente distribuídos* (#emph[i.i.d.]) com variância finita, a soma tende à normal, pelo teorema central do limite, mesmo que cada um não seja normal. Então $ln(S_T\/S_0)$ é aproximadamente normal, e o preço $S_T = S_0 e^(r_("0,T"))$ é aproximadamente lognormal.

#proposicao("volatilidade e horizonte")[
Com retornos contínuos i.i.d. de média $mu$ e desvio-padrão $sigma$ por período, o retorno acumulado em $T$ períodos tem média $mu T$, variância $sigma^2 T$ e desvio-padrão $sigma sqrt(T)$.
]

Assim, a *volatilidade* (#emph[volatility]) anual é a diária vezes a raiz do número de dias de negociação. Um desvio diário de 1,2%, com 250 dias, dá $"1,2%" times sqrt(250) = "19,0%"$ ao ano. Média cresce com $T$; desvio-padrão, com $sqrt(T)$. Se os retornos têm autocorrelação, a regra da raiz deixa de valer.

Se $ln(S_T\/S_0)$ é normal com média $mu$ e variância $sigma^2$, então:
$ E(S_T \/ S_0) = e^(mu + sigma^2 \/ 2) quad quad "mediana" = e^mu quad quad "Var"(S_T \/ S_0) = e^(2 mu + sigma^2) (e^(sigma^2) - 1) $

A média supera a mediana porque a cauda direita a puxa. O termo $sigma^2\/2$ é o mesmo que separava as médias aritmética e geométrica.

#exemplo("distribuição do preço em um ano")[
Uma ação custa \$100, e seu retorno contínuo anual é normal com média 8% e desvio-padrão 20%.

- *Preço mediano*: $100 e^"0,08" = "108,33"$.
- *Preço esperado*: $100 e^("0,08" + "0,04"\/2) = 100 e^"0,10" = "110,52"$.
- *Desvio-padrão do preço*: $"110,52" times sqrt(e^"0,04" - 1) = "22,33"$.
- *Chance de o preço cair abaixo de \$100*: $z = (ln 1 - "0,08")\/"0,20" = "−0,40"$ e $N("−0,40") = "34,5%"$.

Para perguntas sobre probabilidade de preços, transforme o preço em retorno contínuo e volte à normal.
]

#fig("01_metodos_quantitativos/figuras/m06_lognormal", [Retorno contínuo normal (esquerda) e o preço lognormal que ele gera (direita), com os números do exemplo. A curva da direita só existe para preços positivos e tem a média acima da mediana.], largura: 100%)

#prova[
- Com probabilidades dadas, não divida por $n - 1$; pondere pelos cenários.
- "Given that" sinaliza probabilidade condicional. Em Bayes, monte a tabela e divida pela soma; $P(I | H)$ sozinho quase sempre está entre as alternativas erradas.
- Variância total é a média das variâncias condicionais *mais* a variância das médias condicionais. Esquecer a segunda parcela é o erro típico.
- Lognormal para preços; normal para retornos contínuos. Os parâmetros $mu$ e $sigma$ são do logaritmo, não do preço.
- No SFRatio, quanto maior, melhor. O critério usa o retorno mínimo, não a taxa livre de risco, a menos que coincidam.
- Tabelas da normal costumam dar $P(Z <= z)$ para $z$ positivo; use a simetria.
]

#calculadora[
Lognormal: `.08 [+] .04 [÷] 2 [=] [2nd] [eˣ] [×] 100 [=]` mostra 110,52 se a calculadora estiver no modo algébrico AOS; no modo Chn, calcule antes `.04 [÷] 2`. Binomial: o coeficiente de 5 dias e 4 altas é `5 [2nd] [nCr] 4 [=]`, que mostra 5. A BA II Plus não calcula a acumulada da normal; quando ela é necessária, o enunciado traz o valor.
]

#resumo[
- Esperança e variância de uma distribuição são médias ponderadas por probabilidades, sem divisor amostral.
- A covariância usa probabilidades conjuntas; independência implica covariância zero, mas não o contrário.
- A esperança total é a média das esperanças condicionais; a variância total soma a parte dentro e a parte entre cenários.
- Bayes: posterior = verossimilhança × prior ÷ probabilidade da informação. Hipóteses raras continuam pouco prováveis mesmo após um bom sinal.
- Binomial tem média $n p$ e variância $n p (1 - p)$; uniforme contínua, $(a + b)\/2$ e $(b - a)^2\/12$.
- Na normal, padronize com $Z = (X - mu)\/sigma$; 68%, 95% e 99% estão a cerca de 1, 1,96 e 2,58 desvios.
- O critério de segurança em primeiro lugar maximiza $(E(R_P) - R_L)\/sigma_P$.
- Preço lognormal: nunca negativo, assimetria positiva, média $e^(mu + sigma^2\/2)$ e mediana $e^mu$.
- Retornos contínuos i.i.d.: a média escala com $T$ e o desvio-padrão com $sqrt(T)$.
]

#questoes((
(q: [O retorno de um ativo será de 20% com probabilidade 0,30, de 8% com probabilidade 0,50 e de −10% com probabilidade 0,20. O desvio-padrão do retorno é mais próximo de:],
 a: [10,39%], b: [12,33%], c: [15,10%], r: "A",
 e: [Esperança: $6 + 4 - 2 = "8%"$. Variância: $"0,30" times (12)^2 + "0,50" times (0)^2 + "0,20" times (−18)^2 = 108$. Raiz: 10,39%. B dá peso igual aos três cenários e divide por 3. C faz o mesmo e divide por 2, como se fossem uma amostra.]),
(q: [Um analista estima que o lucro de uma empresa crescerá 12% se os juros caírem e 2% se não caírem. A probabilidade de queda dos juros é de 35%. O crescimento esperado do lucro é mais próximo de:],
 a: [4,20%], b: [5,50%], c: [7,00%], r: "B",
 e: [$"0,35" times "12%" + "0,65" times "2%" = "5,50%"$. A esquece o cenário sem queda. C é a média simples dos dois resultados, sem as probabilidades.]),
(q: [A probabilidade de recessão no próximo ano é estimada em 30%. Um indicador emite sinal negativo em 80% das vezes que antecedem recessões e em 20% das demais. Se o indicador emitir sinal negativo, a probabilidade de recessão passa a ser mais próxima de:],
 a: [24%], b: [38%], c: [63%], r: "C",
 e: [$("0,80" times "0,30")\/("0,80" times "0,30" + "0,20" times "0,70") = "0,24"\/"0,38" = "63%"$. A é a probabilidade conjunta de sinal e recessão. B é a probabilidade total de o sinal ocorrer.]),
(q: [O retorno anual de um fundo é normal, com média de 10% e desvio-padrão de 16%. A probabilidade de retorno inferior a −6% é mais próxima de:],
 a: [2,5%], b: [16%], c: [32%], r: "B",
 e: [$z = (−6 - 10)\/16 = −1$. Cerca de 68% dos resultados ficam a um desvio da média, e os 32% restantes se dividem em duas caudas de 16%. C soma as duas caudas. A corresponde a dois desvios.]),
(q: [Uma ação custa \$50. Seu retorno contínuo no próximo ano é normal, com média de 5% e desvio-padrão de 30%. O preço esperado da ação em um ano é mais próximo de:],
 a: [\$52,56], b: [\$54,98], c: [\$57,51], r: "B",
 e: [$50 e^("0,05" + "0,09"\/2) = 50 e^"0,095" = "54,98"$. A é a mediana, $50 e^"0,05"$, menor que a média em uma distribuição com assimetria positiva. C soma a variância inteira, sem dividir por 2.]),
(q: [Uma investidora não aceita retorno abaixo de 2%. Três carteiras com retornos normais têm média e desvio-padrão de: Carteira 1, 7% e 8%; Carteira 2, 9% e 12%; Carteira 3, 12% e 18%. Pelo critério de segurança em primeiro lugar, ela deve escolher a:],
 a: [Carteira 1.], b: [Carteira 2.], c: [Carteira 3.], r: "A",
 e: [Razões: $5\/8 = "0,625"$; $7\/12 = "0,583"$; $10\/18 = "0,556"$. A maior razão tem o menor risco de insuficiência. C atrai quem maximiza só o retorno esperado. B ficaria em segundo lugar: o retorno extra não compensa o desvio maior.]),
(q: [A razão mais importante para modelar o preço de uma ação como lognormal, e não como normal, é que a lognormal:],
 a: [é simétrica em torno da média.], b: [tem variância igual a zero no longo prazo.], c: [não atribui probabilidade a valores negativos.], r: "C",
 e: [O preço de uma ação não pode ser negativo, e a normal admitiria essa possibilidade. A é falsa: a lognormal tem assimetria positiva. B é falsa: a variância do preço aumenta com o horizonte.]),
(q: [Um gestor supera seu índice em um mês com probabilidade de 0,50, de forma independente entre os meses. A probabilidade de superá-lo em exatamente quatro de seis meses é mais próxima de:],
 a: [0,016], b: [0,234], c: [0,344], r: "B",
 e: [$15 times "0,5"^6 = 15\/64 = "0,234"$. A é a chance de uma sequência específica, sem multiplicar pelas 15 combinações. C é a chance de quatro *ou mais* meses, $22\/64$.]),
(q: [Para descrever por uma normal multivariada os retornos de 20 ações, o número de correlações distintas a estimar é:],
 a: [190], b: [210], c: [400], r: "A",
 e: [$20 times 19\/2 = 190$. B inclui os 20 termos da diagonal, que são variâncias. C é o total de células da matriz, em que cada par aparece duas vezes.]),
(q: [Um analista conhece, para cada cenário econômico, a probabilidade, a média e a variância condicional do lucro. A variância incondicional do lucro é igual:],
 a: [à média das variâncias condicionais, ponderada pelas probabilidades.], b: [à variância das médias condicionais.], c: [à média ponderada das variâncias condicionais mais a variância das médias condicionais.], r: "C",
 e: [A incerteza total tem uma parte dentro dos cenários e outra entre eles. A omite a diferença entre as médias dos cenários. B omite a incerteza que resta depois de conhecido o cenário.]),
))
