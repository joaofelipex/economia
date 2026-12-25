#import "../estilo.typ": *
== Módulo 5 --- Características estatísticas dos retornos de ativos

#objetivos[
- Resumir uma amostra de retornos por medidas de centro e de posição e escolher a adequada a cada caso.
- Calcular amplitude, desvio absoluto médio, variância e desvio-padrão amostrais.
- Medir só o risco de queda com o semidesvio e comparar ativos com o coeficiente de variação.
- Interpretar assimetria e curtose e reconhecer o que o desvio-padrão deixa escondido.
- Calcular covariância e correlação e apontar as situações em que a correlação engana.
]

=== 5.1 Uma amostra para acompanhar o módulo

Descrever retornos significa responder a quatro perguntas: onde está o centro, quanto os valores se espalham, se o espalhamento é simétrico e com que frequência aparecem extremos. Quase sempre se trabalha com uma *amostra* (#emph[sample]) de dados passados, usada para aprender sobre a *população* (#emph[population]), que inclui também o que poderia ter ocorrido.

Os exemplos usarão dez retornos mensais do Fundo Ipê, em ordem crescente e em percentual:

#align(center)[−6, −3, −1, 1, 2, 2, 3, 4, 6, 12]

=== 5.2 Medidas de centro

*Média aritmética* (#emph[mean]): $macron(X) = (sum X_i)\/n$. No exemplo, $20\/10 = "2,0%"$. É o ponto de equilíbrio dos dados: a soma dos desvios em relação a ela é sempre zero. Usa toda a informação e, por isso mesmo, é puxada por extremos.

*Mediana* (#emph[median]): o valor central dos dados ordenados. Com $n$ ímpar, é o da posição $(n + 1)\/2$; com $n$ par, a média dos dois centrais. Aqui, posições 5 e 6: $(2 + 2)\/2 = "2,0%"$. Se o maior retorno fosse 120% em vez de 12%, a mediana continuaria 2,0% e a média saltaria para 12,8%.

*Moda* (#emph[mode]): o valor mais frequente, aqui 2%. Uma distribuição pode ter uma moda (#emph[unimodal]), duas (#emph[bimodal]) ou nenhuma. Para retornos medidos com muitas casas decimais, usa-se o intervalo modal de um histograma. A moda é a única das três medidas que se aplica a dados sem ordem, como o setor de cada empresa.

*Média aparada* e *média winsorizada* tratam extremos. Aparar 20% da amostra do Ipê, 10% em cada ponta, elimina −6 e 12: $14\/8 = "1,75%"$. Winsorizar no mesmo nível troca −6 por −3 e 12 por 6: $17\/10 = "1,70%"$. A amostra aparada ficou com oito observações; a winsorizada continua com dez.

#atencao[
Diante de um extremo há três caminhos: manter os dados, removê-los ou substituí-los. A escolha depende da origem do extremo. Erro de registro se corrige. Um evento verdadeiro, como um dia de pânico, é informação sobre o risco, e retirá-lo produz um retrato enganoso.
]

=== 5.3 Medidas de posição

Um *quantil* (#emph[quantile]) é o valor abaixo do qual está uma dada fração dos dados. *Quartis* dividem os dados em quatro partes, *quintis* em cinco, *decis* em dez e *percentis* em cem. A posição do percentil $y$ em uma amostra ordenada é
$ L_y = (n + 1) y / 100 $
Se $L_y$ não for inteiro, interpola-se linearmente entre as duas observações vizinhas.

#exemplo("quartis com interpolação")[
*Primeiro quartil* do Fundo Ipê: $L_25 = 11 times "0,25" = "2,75"$. O valor está a 75% do caminho entre a segunda observação (−3) e a terceira (−1): $−3 + "0,75" times 2 = "−1,50%"$.

*Terceiro quartil*: $L_75 = 11 times "0,75" = "8,25"$. Está a 25% do caminho entre a oitava (4) e a nona (6): $4 + "0,25" times 2 = "4,50%"$.

*Intervalo interquartil* (#emph[interquartile range], IQR): $"4,50" - ("−1,50") = "6,00"$ pontos percentuais. A metade central dos meses ficou nessa faixa.

*Nonagésimo percentil*: $L_90 = "9,9"$, logo $6 + "0,9" times (12 - 6) = "11,40%"$.
]

O *diagrama de caixa* (#emph[box and whisker plot]) desenha essas medidas: a caixa vai do primeiro ao terceiro quartil, uma linha marca a mediana e as hastes mostram o alcance dos dados, às vezes limitado a uma distância como 1,5 vez o IQR a partir da caixa. Pontos além das hastes são candidatos a extremos.

Quantis têm uso direto na gestão. Desempenho de fundos se compara por quartil, carteiras de estudo se formam por decis de tamanho ou de valor, e medidas de perda extrema, como o valor em risco, são quantis da cauda esquerda.

=== 5.4 Medidas de dispersão

*Amplitude* (#emph[range]): máximo menos mínimo. No Ipê, $12 - (−6) = 18$ pontos. É simples, mas usa só duas observações.

*Desvio absoluto médio* (#emph[mean absolute deviation], MAD): a média das distâncias até a média.
$ "MAD" = 1 / n sum_(i=1)^n |X_i - macron(X)| $

*Variância amostral* (#emph[sample variance]): a média dos quadrados dos desvios, com divisor $n - 1$.
$ s^2 = 1 / (n - 1) sum_(i=1)^n (X_i - macron(X))^2 $

*Desvio-padrão amostral* (#emph[sample standard deviation]): $s = sqrt(s^2)$. Volta à unidade original, em percentual, o que facilita a leitura.

Por que $n - 1$? A média da amostra é calculada com os mesmos dados e fica, por construção, mais perto deles do que a média verdadeira. Dividir por $n$ subestimaria a variância. Dito de outro modo, conhecida a média, só $n - 1$ desvios são livres, porque o último é determinado pela soma zero: são os *graus de liberdade* (#emph[degrees of freedom]). Quando se tem a população inteira, o divisor é $n$ e o símbolo é $sigma$.

#exemplo("dispersão do Fundo Ipê")[
Com média 2, os desvios são −8, −5, −3, −1, 0, 0, 1, 2, 4 e 10.

MAD: $(8 + 5 + 3 + 1 + 0 + 0 + 1 + 2 + 4 + 10)\/10 = 34\/10 = "3,40%"$.

Variância: a soma dos quadrados é $64 + 25 + 9 + 1 + 0 + 0 + 1 + 4 + 16 + 100 = 220$, e $220\/9 = "24,44"$ (em percentual ao quadrado).

Desvio-padrão: $sqrt("24,44") = "4,94%"$. O desvio-padrão supera o MAD, porque o quadrado dá mais peso aos desvios grandes.
]

O desvio-padrão nunca é menor que o MAD calculado sobre os mesmos dados. Os dois são iguais a zero só quando não há variação alguma.

=== 5.5 Risco de queda e risco relativo

==== Semidesvio em relação a uma meta

O desvio-padrão trata um mês muito bom como se fosse tão ruim quanto um mês péssimo. Muitos investidores só se incomodam com resultados abaixo de um mínimo. O *semidesvio em relação à meta* (#emph[target semideviation] ou #emph[target downside deviation]) conta apenas os desvios abaixo do alvo $B$:
$ s_("alvo") = sqrt(sum_(X_i <= B) (X_i - B)^2 / (n - 1)) $

O divisor continua sendo $n - 1$, com $n$ igual ao *total* de observações, não só às que ficaram abaixo da meta. Dividir pela contagem parcial é o erro que as questões exploram.

#exemplo("duas metas para o Fundo Ipê")[
*Meta de 2%.* Abaixo dela: −6, −3, −1 e 1, com desvios −8, −5, −3 e −1. Soma dos quadrados: 99. Semidesvio: $sqrt(99\/9) = "3,32%"$.

*Meta de 0%.* Abaixo dela: −6, −3 e −1. Soma dos quadrados: $36 + 9 + 1 = 46$. Semidesvio: $sqrt(46\/9) = "2,26%"$.

Meta mais alta, semidesvio maior: mais observações entram na conta e cada uma fica mais longe do alvo.
]

Quando a distribuição é simétrica, o semidesvio em torno da média ordena os ativos da mesma forma que o desvio-padrão. A diferença aparece com distribuições assimétricas, como as de estratégias com opções.

==== Coeficiente de variação

Um desvio-padrão de 5% é muito para um ativo que rende 2% e pouco para outro que rende 20%. O *coeficiente de variação* (#emph[coefficient of variation], CV) expressa a dispersão por unidade de retorno médio:
$ "CV" = s / macron(X) $

Por ser um número sem unidade, permite comparar variáveis de escalas distintas. *Quanto menor, melhor*: menos risco para cada ponto de retorno. No Fundo Ipê, $"4,94"\/"2,00" = "2,47"$. Um fundo de ações com média de 9,0% e desvio de 14,4% tem CV de 1,60; um de renda fixa com média de 4,0% e desvio de 3,6% tem 0,90. O segundo carregou menos risco por ponto de retorno, embora tenha rendido menos.

O CV perde o sentido quando a média é próxima de zero ou negativa. E ele ignora a taxa livre de risco: o *índice de Sharpe* (#emph[Sharpe ratio]), que usa o retorno em excesso no numerador e o risco no denominador, resolve esse ponto e aparece no Módulo 8. Nele, ao contrário do CV, maior é melhor.

#table(columns: (1.1fr, 1.5fr, 1.6fr),
  table.header([Medida], [Ponto forte], [Limitação]),
  [Amplitude], [Imediata], [Só usa os dois extremos],
  [IQR], [Insensível a extremos], [Ignora as caudas],
  [MAD], [Fácil de interpretar], [Difícil de usar em álgebra],
  [Desvio-padrão], [Base da teoria de carteiras e da distribuição normal], [Sensível a extremos; não separa alta de queda],
  [Semidesvio], [Foca nas perdas], [Depende da meta; usa poucas observações],
  [CV], [Compara escalas diferentes], [Inútil com média próxima de zero],
)

=== 5.6 Assimetria

*Assimetria* (#emph[skewness]) mede se uma cauda é mais longa que a outra. Para uma amostra grande, a estimativa aproximada é
$ "Assimetria" approx 1 / n times (sum_(i=1)^n (X_i - macron(X))^3) / s^3 $
O cubo preserva o sinal dos desvios, e por isso um desvio grande para um lado não é compensado por vários pequenos do outro.

- *Assimetria positiva* (#emph[positively] ou #emph[right-skewed]): cauda longa à direita, com muitas perdas pequenas e alguns ganhos grandes. Lembra um bilhete de loteria ou a compra de uma opção. Em geral, moda < mediana < média.
- *Assimetria negativa* (#emph[negatively] ou #emph[left-skewed]): cauda longa à esquerda, com muitos ganhos pequenos e poucas perdas grandes. Lembra a venda de seguros ou de opções. Em geral, média < mediana < moda.
- *Assimetria zero*: distribuição simétrica, como a normal.

A média é a mais puxada pela cauda, e essa é a chave para lembrar a ordem. Com média e variância iguais, a maioria dos investidores prefere assimetria positiva: a chance de um ganho enorme é bem-vinda, a de uma perda enorme não é. Retornos de índices de ações costumam ter assimetria negativa em séries longas, porque quedas bruscas são mais frequentes que altas bruscas do mesmo tamanho.

=== 5.7 Curtose

*Curtose* (#emph[kurtosis]) mede o peso conjunto das duas caudas em relação ao restante da distribuição:
$ "Curtose" approx 1 / n times (sum_(i=1)^n (X_i - macron(X))^4) / s^4 quad quad "Curtose em excesso" = "Curtose" - 3 $
A normal tem curtose 3, e a *curtose em excesso* (#emph[excess kurtosis]) usa esse valor como régua.

#table(columns: (1fr, auto, 2fr),
  table.header([Tipo], [Excesso], [Leitura]),
  [Leptocúrtica (#emph[leptokurtic], #emph[fat-tailed])], [$> 0$], [Caudas mais pesadas que as da normal; extremos mais frequentes],
  [Mesocúrtica (#emph[mesokurtic])], [$= 0$], [Caudas como as da normal],
  [Platicúrtica (#emph[platykurtic], #emph[thin-tailed])], [$< 0$], [Caudas mais leves; extremos mais raros],
)

A maioria das séries de retornos de ações é leptocúrtica. Um modelo que suponha normalidade subestima a probabilidade de perdas muito grandes, erro que custou caro a mais de uma instituição. Vale desfazer um mito: curtose não é "altura do pico". É a proporção de observações muito distantes da média, medida em desvios-padrão.

#exemplo("terceiro e quarto momentos do Fundo Ipê")[
Soma dos cubos dos desvios: $−512 - 125 - 27 - 1 + 1 + 8 + 64 + "1.000" = 408$. Com $s^3 = "120,86"$, a assimetria é $(408\/10)\/"120,86" = "0,34"$, positiva por causa do mês de 12%.

Soma das quartas potências: 15.076. Com $s^4 = "597,53"$, a curtose é $("15.076"\/10)\/"597,53" = "2,52"$ e o excesso é $"2,52" - 3 = "−0,48"$.

Com só dez observações, essas estimativas são muito imprecisas. Servem para treinar a conta, não para concluir que o fundo tem caudas leves.
]

#fig("01_metodos_quantitativos/figuras/m05_formas", [Assimetria negativa, assimetria positiva e caudas pesadas. Nos dois primeiros quadros, a média fica do lado da cauda longa; no terceiro, as duas curvas têm o mesmo desvio-padrão.], largura: 100%)

=== 5.8 Covariância e correlação

A *covariância amostral* (#emph[sample covariance]) mede se duas variáveis se afastam de suas médias ao mesmo tempo e para o mesmo lado:
$ s_(X Y) = 1 / (n - 1) sum_(i=1)^n (X_i - macron(X))(Y_i - macron(Y)) $
O sinal é informativo: positivo se andam juntas, negativo se andam em sentidos opostos. O tamanho não é, porque depende das unidades. Medir em percentual ou em decimal muda a covariância por um fator de dez mil.

A *correlação* (#emph[sample correlation coefficient]) resolve isso dividindo pelos desvios-padrão:
$ r_(X Y) = s_(X Y) / (s_X s_Y), quad −1 <= r_(X Y) <= 1 $
Valor 1 é relação linear perfeita e crescente; −1, linear perfeita e decrescente; 0, ausência de relação *linear*.

#exemplo("dois fundos em cinco trimestres")[
#table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr),
  table.header([Trim.], [$X$ (%)], [$Y$ (%)], [Desvio de $X$], [Desvio de $Y$], [Produto]),
  [1], [4], [3], [3], [2], [6],
  [2], [−2], [0], [−3], [−1], [3],
  [3], [6], [5], [5], [4], [20],
  [4], [1], [−1], [0], [−2], [0],
  [5], [−4], [−2], [−5], [−3], [15],
)
As duas médias são 1%. Covariância: $44\/4 = "11,0"$. Variâncias: $68\/4 = "17,0"$ e $34\/4 = "8,5"$. Correlação: $"11,0"\/(sqrt("17,0") times sqrt("8,5")) = "11,0"\/"12,02" = "0,92"$.

Os fundos se movem quase juntos, e ter os dois diversifica pouco.
]

==== Quando a correlação engana

*Relação não linear.* Se $Y = X^2$ e $X$ é simétrico em torno de zero, a correlação é zero, embora $Y$ seja totalmente determinado por $X$. Correlação zero não é independência.

*Extremos.* Uma única observação distante pode criar correlação onde não há, ou esconder a que existe. O diagrama de dispersão (#emph[scatter plot]) revela isso antes de qualquer cálculo.

*Correlação espúria* (#emph[spurious correlation]). Pode surgir por acaso, quando se testam muitas séries; pela divisão de duas variáveis por uma terceira comum; ou porque ambas dependem de um fator oculto, como a renda ou a tendência de crescimento no tempo.

*Correlação não é causa.* Saber que duas ações andam juntas não diz qual influencia a outra, nem se alguma influencia.

*Instabilidade.* Correlações entre ativos de risco tendem a subir em crises. A diversificação medida em tempos calmos pode encolher quando mais se precisa dela.

#fig("01_metodos_quantitativos/figuras/m05_correlacao", [Quatro situações. Nos quadros 3 e 4, o número sozinho leva a conclusões erradas: uma relação exata aparece como zero e um único ponto gera correlação alta.], largura: 100%)

=== 5.9 O conjunto da análise

Nenhuma medida basta. Uma carteira que vende opções muito fora do dinheiro mostra, por anos, média boa, desvio-padrão baixo e CV atraente. A assimetria negativa e a curtose alta denunciam o que esses números não veem: a perda rara e grande que ainda não apareceu na amostra ou apareceu uma vez. Por isso a leitura deve seguir uma ordem: gráfico primeiro, centro e dispersão depois, forma em seguida e relação com os outros ativos por último.

#prova[
- O padrão é estatística *amostral*, com $n - 1$. Use $n$ só se o enunciado disser "population".
- No semidesvio, some só os desvios abaixo da meta, mas divida por $n - 1$ do total.
- "Positively skewed" e "right-skewed" são sinônimos. A média vai para o lado da cauda.
- Cuidado com "kurtosis of 3.5" (excesso 0,5, caudas pesadas) e "excess kurtosis of 3.5" (curtose 6,5).
- Menor CV é melhor. Maior Sharpe é melhor.
- A covariância não tem limite; a correlação fica entre −1 e 1.
- Percentis: ordene os dados e use $(n + 1) y\/100$.
]

#calculadora[
Dados: `[2nd] [DATA]`, limpe com `[2nd] [CLR WORK]`, digite cada valor em X e `[ENTER] [↓] [↓]`. Resultados: `[2nd] [STAT]`, escolha `1-V` com `[2nd] [SET]` e desça até x̄ = 2,00, Sx = 4,94 (amostral) e σx = 4,69 (populacional). Para correlação, preencha também Y e escolha `LIN`; o valor de r aparece no fim da lista. Não esqueça a tecla `[+/−]` nos retornos negativos.
]

#resumo[
- Média usa tudo e sofre com extremos; mediana resiste; moda serve até para categorias.
- Percentis: posição $(n + 1) y\/100$ com interpolação linear; IQR é o terceiro menos o primeiro quartil.
- Variância e desvio-padrão amostrais dividem por $n - 1$; o desvio-padrão nunca é menor que o MAD.
- O semidesvio olha só para baixo da meta e mantém o divisor $n - 1$ do total.
- CV é desvio-padrão sobre média: risco por unidade de retorno, quanto menor melhor.
- Assimetria positiva puxa a média para cima da mediana; a negativa, para baixo.
- Curtose em excesso positiva indica caudas pesadas; supor normalidade subestima perdas extremas.
- A correlação é a covariância padronizada e só capta relação linear.
- Correlação alta pode ser acaso, fator comum ou um único extremo, e nunca prova causa.
]

#questoes((
(q: [Uma amostra de quatro retornos anuais é 2%, 5%, −1% e 6%. O desvio-padrão amostral é mais próximo de:],
 a: [2,50%], b: [2,74%], c: [3,16%], r: "C",
 e: [Média 3%; desvios −1, 2, −4 e 3; soma dos quadrados 30; $sqrt(30\/3) = "3,16%"$. B divide por $n = 4$, fórmula de população. A é o desvio absoluto médio, $10\/4$.]),
(q: [Onze retornos mensais, em ordem crescente e em percentual, são: −8, −5, −2, 1, 3, 4, 6, 7, 9, 12 e 15. O quadragésimo percentil é mais próximo de:],
 a: [1,0%], b: [2,6%], c: [3,0%], r: "B",
 e: [Posição: $(11 + 1) times "0,40" = "4,8"$. Entre a quarta (1) e a quinta (3) observações: $1 + "0,8" times 2 = "2,6%"$. A e C param na quarta ou na quinta posição sem interpolar.]),
(q: [Uma distribuição unimodal de retornos tem assimetria positiva. A relação mais provável entre as medidas de centro é:],
 a: [a média é maior que a mediana, e a mediana é maior que a moda.], b: [a média é menor que a mediana, e a mediana é menor que a moda.], c: [a mediana é maior que a média e que a moda.], r: "A",
 e: [Os poucos ganhos muito altos puxam a média para a direita, a mediana menos e a moda nada. B descreve assimetria negativa. C não corresponde a nenhum dos dois casos típicos, em que a mediana fica entre as outras duas.]),
(q: [A curtose amostral dos retornos de um fundo é 4,2. Um analista que modele esses retornos com uma distribuição normal de mesma média e variância mais provavelmente:],
 a: [superestimará a frequência de retornos extremos, porque o excesso de curtose é positivo.], b: [estimará bem a frequência de extremos, porque média e variância coincidem.], c: [subestimará a frequência de retornos extremos, porque o excesso de curtose é positivo.], r: "C",
 e: [Excesso de $"4,2" - 3 = "1,2"$: caudas mais pesadas que as da normal, logo extremos mais frequentes do que o modelo prevê. A inverte a consequência. B ignora que duas distribuições com iguais média e variância podem ter caudas muito diferentes.]),
(q: [Três fundos têm as seguintes médias e desvios-padrão anuais: Fundo 1, 8% e 11%; Fundo 2, 5% e 7%; Fundo 3, 11% e 17,6%. O fundo com menor risco por unidade de retorno médio é o:],
 a: [Fundo 1.], b: [Fundo 2.], c: [Fundo 3.], r: "A",
 e: [CVs: $11\/8 = "1,375"$; $7\/5 = "1,40"$; $"17,6"\/11 = "1,60"$. O menor é o do Fundo 1. B atrai quem olha só o menor desvio-padrão. C atrai quem olha só o maior retorno.]),
(q: [A covariância entre os retornos de dois ativos é 0,0048. Os desvios-padrão são 12% e 10%. A correlação é mais próxima de:],
 a: [0,33], b: [0,40], c: [0,48], r: "B",
 e: [$"0,0048"\/("0,12" times "0,10") = "0,40"$. A divide pela variância do primeiro ativo, $"0,0144"$. C divide pela variância do segundo, $"0,0100"$. Esses quocientes são coeficientes angulares de regressão, não correlações.]),
(q: [Uma amostra de cinco retornos é 4%, −2%, 1%, −5% e 7%. O semidesvio amostral em relação a uma meta de 1% é mais próximo de:],
 a: [3,00%], b: [3,35%], c: [4,74%], r: "B",
 e: [Abaixo da meta: −2 e −5, com desvios −3 e −6; soma dos quadrados 45; $sqrt(45\/4) = "3,35%"$. A divide por $n = 5$. C divide por 2, o número de observações abaixo da meta, e coincide aqui com o desvio-padrão comum, que contaria também os desvios para cima.]),
(q: [Um analista encontra correlação próxima de zero entre duas variáveis. A conclusão mais adequada é que:],
 a: [as variáveis são independentes.], b: [nenhuma das variáveis ajuda a prever a outra.], c: [não há evidência de relação linear entre as variáveis.], r: "C",
 e: [A correlação só mede associação linear. A e B vão além do dado: uma relação em forma de U pode ter correlação zero e ainda permitir previsão perfeita. Um diagrama de dispersão ajudaria a distinguir os casos.]),
(q: [Um retorno mensal de 45% foi incluído em uma série de cem meses cujos demais valores estão entre −6% e 7%. A medida de dispersão menos afetada é:],
 a: [o intervalo interquartil.], b: [a amplitude.], c: [o desvio-padrão.], r: "A",
 e: [Os quartis dependem do centro da amostra ordenada, e um único extremo quase não os move. B passa a depender diretamente do novo máximo. C eleva ao quadrado um desvio enorme e aumenta bastante.]),
(q: [Para uma mesma amostra de retornos que não são todos iguais, o desvio absoluto médio em comparação com o desvio-padrão amostral é:],
 a: [maior, porque não usa raiz quadrada.], b: [igual, porque os dois medem distância até a média.], c: [menor, porque não dá peso extra aos desvios grandes.], r: "C",
 e: [Elevar ao quadrado aumenta o peso dos desvios grandes, e o divisor $n - 1$ aumenta ainda mais o resultado. A tira conclusão da forma da fórmula, sem fundamento. B confunde o conceito comum com igualdade numérica.]),
))
