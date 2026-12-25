#import "../estilo.typ": *
== Módulo 10 --- Regressão linear simples em finanças

#objetivos[
- Estimar o intercepto e a inclinação pelo critério de mínimos quadrados e interpretar cada um.
- Enunciar as quatro suposições do modelo e reconhecer violações nos gráficos de resíduos.
- Ler uma tabela ANOVA e obter dela o R², a estatística F e o erro-padrão da estimativa.
- Testar hipóteses sobre os coeficientes, inclusive com variável indicadora.
- Calcular previsões com seus intervalos e escolher a forma funcional adequada.
- Estimar e interpretar o alfa e o beta do CAPM.
]

A correlação diz que duas variáveis se movem juntas; a regressão diz *quanto* uma muda, em média, quando a outra muda de uma unidade. É a ferramenta por trás do beta de uma ação, das previsões de receita e de boa parte da pesquisa empírica em finanças.

=== 10.1 O modelo e o critério de mínimos quadrados

A *regressão linear simples* (#emph[simple linear regression]) explica uma variável por meio de *uma* outra:

$ Y_i = b_0 + b_1 X_i + epsilon_i, quad i = 1, ..., n $

$Y$ é a *variável dependente* (#emph[dependent variable]), aquela que se quer explicar. $X$ é a *variável independente* (#emph[independent variable]) ou explicativa. $b_0$ é o *intercepto* (#emph[intercept]), $b_1$ é o *coeficiente de inclinação* (#emph[slope coefficient]) e $epsilon$ é o *termo de erro* (#emph[error term]), que reúne tudo o que afeta $Y$ e não está em $X$.

Os coeficientes verdadeiros são desconhecidos. Com uma amostra, estima-se a reta $hat(Y)_i = hat(b)_0 + hat(b)_1 X_i$. A distância vertical entre o valor observado e a reta é o *resíduo* (#emph[residual]), $e_i = Y_i - hat(Y)_i$. O *critério de mínimos quadrados* (#emph[least squares criterion]) escolhe os coeficientes que tornam mínima a soma dos quadrados dos resíduos. Elevar ao quadrado impede que resíduos positivos e negativos se cancelem e penaliza mais os grandes erros.

#proposicao("estimadores de mínimos quadrados")[
$ hat(b)_1 = "Cov"(X, Y) / "Var"(X) = (sum (X_i - overline(X)) (Y_i - overline(Y))) / (sum (X_i - overline(X))^2), quad quad hat(b)_0 = overline(Y) - hat(b)_1 overline(X) $
A reta estimada sempre passa pelo ponto das médias $(overline(X), overline(Y))$, e os resíduos somam zero.
]

A inclinação tem o mesmo sinal da correlação, pois $hat(b)_1 = r times s_Y\/s_X$. A inclinação depende das unidades de medida; a correlação, não.

#exemplo("crescimento da receita e retorno da ação")[
Um analista reuniu oito empresas fictícias do setor de logística, com o crescimento da receita ($X$, em %) e o retorno anual da ação ($Y$, em %):

#block(breakable: false)[#table(columns: (1.5fr, ..(1fr,) * 8, 1.1fr), align: center, inset: (x: 4pt, y: 5pt),
  table.header([Empresa], [1], [2], [3], [4], [5], [6], [7], [8], [Média]),
  [$X$], [2], [4], [6], [8], [8], [10], [12], [14], [8],
  [$Y$], [6], [9], [12], [9], [9], [8], [13], [14], [10],
  [$X - overline(X)$], [−6], [−4], [−2], [0], [0], [2], [4], [6], [],
  [$Y - overline(Y)$], [−4], [−1], [2], [−1], [−1], [−2], [3], [4], [],
  [Previsto $hat(Y)$], [7], [8], [9], [10], [10], [11], [12], [13], [],
  [Resíduo $e$], [−1], [1], [3], [−1], [−1], [−3], [1], [1], [],
)]

A soma dos produtos dos desvios é $24 + 4 - 4 + 0 + 0 - 4 + 12 + 24 = 56$; a soma dos quadrados dos desvios de $X$ é $36 + 16 + 4 + 0 + 0 + 4 + 16 + 36 = 112$. Então
$ hat(b)_1 = 56 / 112 = "0,50" quad quad hat(b)_0 = 10 - "0,50" times 8 = "6,0" $

*Interpretação.* A cada ponto percentual a mais de crescimento da receita, o retorno da ação é, em média, 0,50 ponto percentual maior. O intercepto, 6%, é o retorno previsto para crescimento zero.
]

#fig("01_metodos_quantitativos/figuras/10_reta", [Observações, reta estimada e resíduos do exemplo.], largura: 82%)

#atencao[O intercepto só tem significado econômico se $X = 0$ for um valor plausível e próximo dos dados. A regressão também não prova causalidade: pode haver uma terceira variável por trás das duas, ou a causa pode correr no sentido contrário.]

Os dados podem ser de *corte transversal* (#emph[cross-sectional]), com muitas unidades em uma mesma data, como acima, ou de *série temporal* (#emph[time series]), com uma unidade em muitas datas, como na estimação do beta.

=== 10.2 As suposições do modelo

Para que os testes e intervalos sejam válidos, quatro suposições devem ser razoáveis. O diagnóstico usa os resíduos, que são a versão observável do termo de erro.

#table(columns: (1.15fr, 1.6fr, 1.9fr),
  table.header([Suposição], [O que significa], [Sinal de violação e consequência]),
  [Linearidade (#emph[linearity])], [A relação verdadeira entre $X$ e $Y$ é linear nos parâmetros, e $X$ não é aleatório.], [Resíduos em curva quando postos contra $X$. As estimativas ficam viesadas; pode-se transformar as variáveis.],
  [Homoscedasticidade (#emph[homoskedasticity])], [A variância do erro é a mesma para todas as observações.], [Resíduos em forma de funil ou em grupos de dispersão diferente (#emph[heteroskedasticity]). Os erros-padrão ficam incorretos.],
  [Independência (#emph[independence])], [Os pares $(X, Y)$ e os erros não são correlacionados entre si.], [Padrão no tempo: sequências de mesmo sinal ou sazonalidade (#emph[autocorrelation]). Os erros-padrão ficam incorretos.],
  [Normalidade (#emph[normality])], [Os erros têm distribuição normal.], [Histograma assimétrico ou caudas pesadas nos resíduos. Pesa sobretudo em amostras pequenas; nas grandes, o teorema central do limite ajuda.],
)

#fig("01_metodos_quantitativos/figuras/10_residuos", [Padrões típicos de resíduos. O primeiro não sugere problema; os demais violam, nesta ordem, variância constante, linearidade e independência.], largura: 100%)

A normalidade é exigida do *erro*, não de $X$ nem de $Y$. *Valores extremos* (#emph[outliers]) também merecem exame, porque o critério dos quadrados lhes dá muito peso, e uma única observação pode girar a reta.

=== 10.3 Qualidade do ajuste e tabela ANOVA

A variação total de $Y$ divide-se em duas partes, uma explicada pela reta e outra não:

$ underbrace(sum (Y_i - overline(Y))^2, "SST: total") = underbrace(sum (hat(Y)_i - overline(Y))^2, "SSR: explicada") + underbrace(sum (Y_i - hat(Y)_i)^2, "SSE: não explicada") $

SST é a soma total dos quadrados (#emph[sum of squares total]), SSR, a da regressão (#emph[sum of squares regression]) e SSE, a dos erros (#emph[sum of squares error]). Outros livros trocam as siglas; leia sempre a descrição.

#definicao("coeficiente de determinação (coefficient of determination, R²)")[
Fração da variação de $Y$ explicada pela regressão:
$ R^2 = "SSR" / "SST" = 1 - "SSE" / "SST" $
Fica entre 0 e 1. Na regressão *simples*, é igual ao quadrado da correlação entre $X$ e $Y$.
]

O R² descreve o ajuste, mas não é um teste. Para testar se a regressão explica algo, a *análise de variância* (#emph[analysis of variance], ANOVA) compara a variação explicada e a não explicada, cada uma dividida por seus graus de liberdade. A tabela a seguir usa os dados do exemplo.

#block(breakable: false)[#table(columns: (1.4fr, 1.1fr, 1.1fr, 1.7fr, 0.8fr),
  table.header([Fonte], [Graus de liberdade], [Soma dos quadrados], [Quadrado médio], [F]),
  [Regressão], [1], [28], [MSR $= 28\/1 = 28$], [7,00],
  [Erro], [$n - 2 = 6$], [24], [MSE $= 24\/6 = 4$], [],
  [Total], [$n - 1 = 7$], [52], [], [],
)]

O R² é $28\/52 = "53,8%"$. A estatística F testa $H_0: b_1 = 0$:

$ F = "MSR" / "MSE" = ("SSR"\/1) / ("SSE"\/(n - 2)) $

O teste é unilateral à direita. O valor crítico a 5% com 1 e 6 graus de liberdade é 5,987; como 7,00 é maior, rejeita-se que a inclinação seja zero.

O *erro-padrão da estimativa* (#emph[standard error of the estimate], SEE) é a raiz do quadrado médio dos erros e mede a distância típica entre as observações e a reta, na unidade de $Y$:

$ s_e = sqrt("MSE") = sqrt("SSE" / (n - 2)) $

No exemplo, $s_e = sqrt(4) = 2$ pontos percentuais. Quanto menor, melhor o ajuste. O R² é relativo e sem unidade; o SEE é absoluto.

=== 10.4 Testes sobre os coeficientes

==== Inclinação

A estatística segue a forma do Módulo 7, com $n - 2$ graus de liberdade, porque dois coeficientes foram estimados. $B_1$ é o valor sob a hipótese nula:

$ t = (hat(b)_1 - B_1) / s_(hat(b)_1), quad quad s_(hat(b)_1) = s_e / sqrt(sum (X_i - overline(X))^2) $

O erro-padrão da inclinação é menor quando o ajuste é bom ($s_e$ baixo) e quando $X$ varia bastante na amostra.

#exemplo("a inclinação é diferente de zero?")[
$ s_(hat(b)_1) = 2 / sqrt(112) = "0,189" quad quad t = ("0,50" - 0) / "0,189" = "2,65" $
O valor crítico bilateral a 5% com 6 graus de liberdade é 2,447. Rejeita-se $H_0: b_1 = 0$. A 1%, o crítico é 3,707 e a nula não seria rejeitada.

O intervalo de 95% para a inclinação é $"0,50" plus.minus "2,447" times "0,189"$, de 0,04 a 0,96. O zero está fora, o que concorda com o teste, mas o intervalo é largo: oito empresas dizem pouco.
]

Na regressão simples, três testes são o mesmo teste: o t da inclinação igual a zero, o t da correlação igual a zero e o F da ANOVA. A ligação é $F = t^2$: no exemplo, $"2,646"^2 = "7,00"$. O valor hipotético também pode ser diferente de zero; para um beta, costuma interessar $H_0: b_1 = 1$.

==== Intercepto

$ t = (hat(b)_0 - B_0) / s_(hat(b)_0), quad quad s_(hat(b)_0) = s_e sqrt(1 / n + overline(X)^2 / (sum (X_i - overline(X))^2)) $

No exemplo, $s_(hat(b)_0) = 2 sqrt(1\/8 + 64\/112) = "1,669"$ e $t = 6\/"1,669" = "3,59"$: o intercepto é diferente de zero a 5%.

==== Variável indicadora

$X$ pode ser uma *variável indicadora* (#emph[indicator variable] ou #emph[dummy variable]), que vale 1 se uma condição ocorre e 0 se não ocorre. Nesse caso:

- o intercepto é a *média de $Y$ quando a condição não ocorre*;
- a inclinação é a *diferença entre as médias* dos dois grupos;
- a soma $hat(b)_0 + hat(b)_1$ é a média quando a condição ocorre.

O teste t da inclinação equivale ao teste de diferença de médias com variância agregada, visto no Módulo 7.

#exemplo("meses com divulgação de resultados")[
Em 36 meses, estimou-se o retorno de uma ação como $hat(R) = "0,50%" + "0,90%" times D$, com $D = 1$ nos meses de divulgação de resultados. O erro-padrão da inclinação é 0,36%.

O retorno médio é 0,50% nos meses comuns e $"0,50%" + "0,90%" = "1,40%"$ nos meses de divulgação. A estatística da diferença é $t = "0,90"\/"0,36" = "2,50"$, acima do crítico bilateral de 2,032 (34 graus de liberdade). A diferença é significante a 5%.
]

=== 10.5 Previsão e intervalo de previsão

O valor previsto para um $X_f$ dado é $hat(Y)_f = hat(b)_0 + hat(b)_1 X_f$. A incerteza dessa previsão tem duas fontes: o termo de erro da nova observação e o erro de estimação dos coeficientes. O *erro-padrão da previsão* (#emph[standard error of the forecast]) reúne as duas:

$ s_f = s_e sqrt(1 + 1/n + (X_f - overline(X))^2 / (sum (X_i - overline(X))^2)) $

e o *intervalo de previsão* (#emph[prediction interval]) é $hat(Y)_f plus.minus t_(alpha\/2, thin n-2) times s_f$. Ele fica mais estreito quando o SEE é menor, quando a amostra é maior, quando $X$ varia mais e quando $X_f$ está perto da média. Note que $s_f$ é *sempre maior* que $s_e$, por causa do 1 e dos termos positivos dentro da raiz.

#exemplo("previsão para uma empresa que cresce 12%")[
+ Valor previsto: $6 + "0,50" times 12 = "12%"$.
+ Erro-padrão da previsão: $s_f = 2 sqrt(1 + 1\/8 + (12 - 8)^2\/112) = 2 sqrt("1,2679") = "2,252"$.
+ Intervalo de 95%: $12 plus.minus "2,447" times "2,252" = 12 plus.minus "5,51"$, ou seja, de 6,5% a 17,5%.

Para uma empresa com crescimento de 8%, igual à média, $s_f$ cairia para 2,121. Prever fora do intervalo observado de $X$ (abaixo de 2% ou acima de 14%) é extrapolar, e nada garante que a relação continue linear.
]

=== 10.6 Formas funcionais

Muitas relações econômicas não são retas, mas se tornam lineares após uma transformação. O modelo continua linear nos parâmetros.

#table(columns: (0.9fr, 1.5fr, 2.4fr),
  table.header([Forma], [Equação], [Leitura da inclinação]),
  [Lin-lin], [$Y = b_0 + b_1 X$], [Variação de $Y$, em unidades, para uma unidade a mais de $X$.],
  [Log-lin], [$ln Y = b_0 + b_1 X$], [Variação *relativa* de $Y$ para uma unidade a mais de $X$. Boa para crescimento a taxa constante.],
  [Lin-log], [$Y = b_0 + b_1 ln X$], [Variação de $Y$, em unidades, para uma variação *relativa* de $X$: 1% a mais em $X$ muda $Y$ em cerca de $b_1\/100$. Boa para efeitos que se esgotam.],
  [Log-log], [$ln Y = b_0 + b_1 ln X$], [*Elasticidade*: variação percentual de $Y$ para 1% a mais em $X$.],
)

O nome segue a ordem dos lados da equação: primeiro a variável dependente, depois a independente. Assim, "log-lin" tem logaritmo em $Y$.

#exemplo("três leituras")[
*Log-lin.* $ln("Receita") = "4,20" + "0,08" t$. A receita cresce cerca de 8% ao ano; a taxa exata é $e^("0,08") - 1 = "8,33%"$. Em $t = 5$, a previsão é $e^("4,60") = "99,5"$, e não 4,60: é preciso desfazer o logaritmo.

*Lin-log.* $"Margem" = 2 + 3 ln("Receita")$, com a margem em pontos percentuais. Uma receita 10% maior eleva a margem em $3 times ln("1,10") = "0,29"$ ponto percentual.

*Log-log.* $ln("Quantidade") = 5 - "1,4" ln("Preço")$. Um preço 1% maior reduz a quantidade em cerca de 1,4%: demanda elástica.
]

A escolha apoia-se na teoria econômica e nos resíduos, que devem parecer aleatórios. R² maior, F maior e SEE menor também ajudam, desde que a variável dependente seja a mesma. Comparar o SEE de um modelo em $Y$ com o de um modelo em $ln Y$ não faz sentido, porque as unidades são diferentes.

=== 10.7 Estimação do CAPM

O *modelo de precificação de ativos financeiros* (#emph[capital asset pricing model], CAPM) afirma que o retorno esperado de um ativo é a taxa livre de risco mais um prêmio proporcional ao seu risco sistemático:

$ E(R_i) = r_f + beta_i [E(R_M) - r_f] $

Para estimar o beta com dados históricos, regride-se o *retorno excedente* (#emph[excess return]) do ativo contra o retorno excedente do mercado:

$ R_("i,t") - r_("f,t") = alpha_i + beta_i (R_("M,t") - r_("f,t")) + epsilon_("i,t") $

#table(columns: (1fr, 2.6fr),
  table.header([Resultado], [Interpretação]),
  [Inclinação, $hat(beta)$], [Sensibilidade ao mercado: $"Cov"(R_i, R_M)\/"Var"(R_M) = rho_("i,M") sigma_i\/sigma_M$. Acima de 1, o ativo amplia os movimentos do mercado; abaixo de 1, atenua; negativo, move-se no sentido contrário.],
  [Intercepto, $hat(alpha)$], [*Alfa de Jensen* (#emph[Jensen's alpha]): retorno médio além do que o beta justificaria. O CAPM prevê zero.],
  [R²], [Fração da variância do ativo explicada pelo mercado, isto é, a parcela de risco sistemático.],
  [$1 - R^2$], [Parcela de risco específico, que a diversificação pode eliminar.],
  [SEE], [Desvio-padrão do risco específico, em retorno por período.],
)

#exemplo("alfa e beta da Companhia Jequitibá")[
Em 60 meses, os retornos excedentes médios foram de 1,10% para a ação e 0,75% para o mercado. A covariância é 0,00288, a variância do mercado, 0,00240 e a da ação, 0,00640.

+ *Beta.* $hat(beta) = "0,00288"\/"0,00240" = "1,20"$.
+ *Alfa.* $hat(alpha) = "1,10%" - "1,20" times "0,75%" = "0,20%"$ ao mês.
+ *R².* $"0,00288"^2\/("0,00240" times "0,00640") = "0,54"$. O mercado explica 54% da variância da ação; 46% é risco específico.
+ *Testes.* O programa estatístico informa erros-padrão de 0,145 para o beta e 0,715% para o alfa. O crítico bilateral a 5% com 58 graus de liberdade é 2,002.

#block(breakable: false)[#table(columns: (1.4fr, 1.6fr, 1fr, 1.5fr),
  table.header([Hipótese nula], [Estatística], [t], [Decisão a 5%]),
  [$beta = 0$], [$"1,20"\/"0,145"$], [8,28], [Rejeitar],
  [$beta = 1$], [$("1,20" - 1)\/"0,145"$], [1,38], [Não rejeitar],
  [$alpha = 0$], [$"0,20"\/"0,715"$], [0,28], [Não rejeitar],
)]

A ação tem exposição clara ao mercado. Não se pode afirmar que seja mais arriscada que ele nem que tenha rendido acima do previsto pelo CAPM.

*Uso na previsão.* Com $r_f = "4%"$ e prêmio de mercado de 5,5% ao ano, o retorno exigido é $"4%" + "1,20" times "5,5%" = "10,6%"$.
]

O beta estimado depende do índice escolhido, da frequência e da janela, e pode mudar no tempo. Uma estimativa sempre deve vir acompanhada de seu erro-padrão. No exemplo, o intervalo de 95% vai de cerca de 0,91 a 1,49.

#atencao[Se a regressão usar retornos totais em vez de excedentes, o intercepto deixa de ser o alfa. Com taxa livre de risco constante, ele passa a ser $alpha + r_f (1 - beta)$, que pode ser diferente de zero mesmo quando o CAPM vale.]

#prova[
- Saiba completar uma ANOVA a partir de poucos números: SST $=$ SSR $+$ SSE, graus de liberdade 1, $n-2$ e $n-1$.
- O SEE divide a soma dos quadrados dos erros por $n - 2$ e exige raiz. As alternativas exploram $n$, $n - 1$ e a raiz esquecida.
- Na regressão simples, $F = t^2$ e $R^2 = r^2$. Para obter $r$ a partir do R², use o sinal da inclinação.
- Teste de beta igual a 1: subtraia 1 do numerador. Os programas estatísticos costumam informar só o t contra zero.
- Heteroscedasticidade e autocorrelação afetam sobretudo os *erros-padrão*, e com eles as estatísticas t e F; a relação não linear afeta a própria estimativa.
]

#calculadora[
Com `2nd` `DATA`, digite os pares $X$ e $Y$. Em `2nd` `STAT`, escolha `LIN` e percorra com a seta: `a` é o intercepto, `b` é a inclinação e `r` é a correlação. Para prever, informe $X'$ e, em $Y'$, tecle `CPT`. O modo `LN` ajusta $Y$ contra $ln X$.
]

#resumo[
- Mínimos quadrados minimizam a soma dos quadrados dos resíduos: $hat(b)_1 = "Cov"\/"Var"(X)$ e $hat(b)_0 = overline(Y) - hat(b)_1 overline(X)$.
- As suposições são linearidade, homoscedasticidade, independência e normalidade dos erros; os resíduos revelam as violações.
- SST $=$ SSR $+$ SSE; R² é a fração explicada; SEE é a raiz de SSE dividido por $n - 2$.
- O F da regressão simples testa se a inclinação é zero e equivale ao quadrado do t.
- Com variável indicadora, a inclinação é a diferença entre as médias dos dois grupos.
- O intervalo de previsão se alarga à medida que $X_f$ se afasta da média.
- Log-lin lê-se como taxa de crescimento; log-log, como elasticidade.
- No CAPM em retornos excedentes, a inclinação é o beta, o intercepto é o alfa e o R² é a parcela de risco sistemático.
]

#questoes((
  (q: [Em uma amostra, a covariância entre $X$ e $Y$ é 0,0036, a variância de $X$ é 0,0024, a média de $X$ é 4% e a de $Y$ é 9%. O intercepto da regressão de $Y$ contra $X$ é mais próximo de:],
   a: [3,0%.], b: [6,3%.], c: [15,0%.], r: "A",
   e: [Inclinação: $"0,0036"\/"0,0024" = "1,5"$. Intercepto: $"9%" - "1,5" times "4%" = "3%"$. A alternativa B inverte a razão da inclinação ($"9%" - "0,667" times "4%"$); a C soma em vez de subtrair.]),
  (q: [O critério de mínimos quadrados escolhe os coeficientes que tornam mínima a soma:],
   a: [dos resíduos.], b: [dos valores absolutos dos resíduos.], c: [dos quadrados dos resíduos.], r: "C",
   e: [O método minimiza a soma dos quadrados. A soma simples dos resíduos (A) é zero na reta estimada e também em infinitas outras retas que passam pelas médias, logo não serve de critério. Valores absolutos (B) definem outro método de estimação.]),
  (q: [Uma regressão simples com 32 observações tem soma dos quadrados da regressão de 180 e soma dos quadrados dos erros de 240. O erro-padrão da estimativa é mais próximo de:],
   a: [2,74.], b: [2,83.], c: [8,00.], r: "B",
   e: [$s_e = sqrt(240\/(32 - 2)) = sqrt(8) = "2,83"$. A alternativa A divide por $n = 32$; a C é o quadrado médio dos erros, sem a raiz.]),
  (q: [Em um gráfico dos resíduos contra a variável independente, a dispersão em torno de zero cresce de forma contínua à medida que $X$ aumenta. A violação mais provável é de:],
   a: [normalidade dos erros.], b: [independência dos erros.], c: [homoscedasticidade.], r: "C",
   e: [O padrão de funil indica variância do erro que muda com $X$, isto é, heteroscedasticidade. A falta de normalidade (A) apareceria no histograma dos resíduos; a de independência (B), em sequências de mesmo sinal ao longo do tempo.]),
  (q: [A regressão dos retornos excedentes de um fundo, com 42 observações, estimou beta de 0,85 com erro-padrão de 0,10. O valor crítico bilateral de t a 5% com 40 graus de liberdade é 2,021. A estatística de teste e a decisão sobre $H_0: beta = 1$ são mais próximas de:],
   a: [−1,50; não rejeitar $H_0$.], b: [−1,50; rejeitar $H_0$.], c: [8,50; rejeitar $H_0$.], r: "A",
   e: [$t = ("0,85" - 1)\/"0,10" = -"1,50"$, cujo valor absoluto é menor que 2,021. A alternativa B aplica mal a regra de decisão; a C testa $beta = 0$.]),
  (q: [Mantido o resto, o intervalo de previsão da variável dependente é mais estreito quando:],
   a: [o erro-padrão da estimativa é maior.], b: [o valor de $X$ usado na previsão está longe da média amostral.], c: [o valor de $X$ usado na previsão está perto da média amostral.], r: "C",
   e: [O termo $(X_f - overline(X))^2$ cresce com a distância até a média, portanto a proximidade estreita o intervalo e o afastamento (B) o alarga. Um SEE maior (A) também o alarga.]),
  (q: [Um modelo estima $ln(Y_t) = "2,5" + "0,06" t$, com $t$ em anos. A interpretação mais adequada é que $Y$:],
   a: [cresce 0,06 unidade por ano.], b: [cresce cerca de 6% por ano.], c: [cresce 0,06% para cada 1% a mais em $t$.], r: "B",
   e: [No modelo log-lin, a inclinação é a variação relativa por unidade de $X$; a taxa exata é $e^("0,06") - 1 = "6,2%"$. A alternativa A lê o modelo como lin-lin; a C, como log-log.]),
  (q: [O retorno mensal de uma ação foi regredido contra uma variável que vale 1 em janeiro e 0 nos demais meses: $hat(R) = "0,4%" + "1,1%" D$. O retorno médio nos meses que não são janeiro é mais próximo de:],
   a: [0,4%.], b: [1,1%.], c: [1,5%.], r: "A",
   e: [Com $D = 0$, sobra o intercepto, 0,4%. A alternativa B é a diferença entre janeiro e os outros meses; a C é a média de janeiro ($"0,4%" + "1,1%"$).]),
  (q: [Uma ação tem desvio-padrão de 30% e correlação de 0,60 com o mercado, cujo desvio-padrão é de 18%. O beta é mais próximo de:],
   a: [0,36.], b: [0,60.], c: [1,00.], r: "C",
   e: [$beta = rho sigma_i\/sigma_M = "0,60" times "30%"\/"18%" = "1,00"$. A alternativa A inverte a razão dos desvios-padrão; a B confunde beta com correlação.]),
  (q: [Em uma regressão simples com 12 observações, a estatística t da inclinação, contra zero, é 3,20. A estatística F da mesma regressão é mais próxima de:],
   a: [3,20.], b: [10,24.], c: [32,00.], r: "B",
   e: [Na regressão simples, $F = t^2 = "3,20"^2 = "10,24"$. A alternativa A iguala as duas estatísticas; a C multiplica t pelos 10 graus de liberdade.]),
))
