#import "../estilo.typ": *

== Módulo 2 --- Risco e retorno de carteiras: parte II

#objetivos[
- Mostrar o que muda quando um ativo livre de risco é combinado com carteiras arriscadas e distinguir a CAL da CML.
- Separar risco sistemático de risco específico e justificar por que só o primeiro é remunerado.
- Usar modelos geradores de retorno, em especial o modelo de mercado, e calcular betas.
- Enunciar as hipóteses do CAPM, calcular retornos exigidos e localizar ativos em relação à SML.
- Aplicar o CAPM à seleção de ativos e à avaliação de projetos.
- Calcular, interpretar e escolher entre índice de Sharpe, índice de Treynor, M² e alfa de Jensen.
]

=== 2.1 Da CAL à linha do mercado de capitais

O Módulo 1 mostrou que combinar o ativo livre de risco com uma carteira arriscada produz uma reta, a linha de alocação de capital (#emph[capital allocation line], CAL). Há tantas CALs quantas forem as carteiras arriscadas possíveis, e a melhor é a mais inclinada, tangente à fronteira eficiente. Com o ativo livre de risco disponível, a fronteira eficiente deixa de ser uma curva e passa a ser essa reta: para qualquer nível de risco, uma mistura de tangência e ativo livre de risco rende pelo menos tanto quanto as demais carteiras.

Investidores diferentes podem ter estimativas diferentes de retornos, riscos e correlações. Nesse caso cada um tem sua fronteira, sua carteira de tangência e sua CAL. Suponha agora que todos concordem sobre esses números, o que se chama de expectativas homogêneas (#emph[homogeneous expectations]). Todos chegam à mesma carteira de tangência. Como todo ativo arriscado existente precisa pertencer a alguém, essa carteira comum só pode ser a *carteira de mercado* (#emph[market portfolio]): todos os ativos arriscados, cada um com peso proporcional ao seu valor de mercado.

#definicao("linha do mercado de capitais")[
A *linha do mercado de capitais* (#emph[capital market line], CML) é a CAL cuja carteira arriscada é a carteira de mercado $M$:

$ E(R_p) = r_f + (E(R_M) - r_f) / sigma_M sigma_p $

A inclinação é o índice de Sharpe do mercado, também chamada de preço de mercado do risco (#emph[market price of risk]). Só carteiras eficientes estão sobre a CML.
]

Em teoria, a carteira de mercado inclui ações, títulos, imóveis, empresas fechadas e até capital humano. Na prática usa-se um índice amplo de ações ponderado por valor, como o S&P 500 ou, em estudos brasileiros, o Ibovespa. A substituição facilita as contas, mas é uma das críticas ao modelo, como veremos na seção 2.8.

==== Investidor passivo, investidor ativo

Quem acredita que os preços já refletem as informações disponíveis aceita as expectativas embutidas no mercado e aplica em $r_f$ mais um fundo de índice. É o investidor passivo (#emph[passive investor]), e a CML é a sua linha. Quem confia mais nas próprias estimativas compra ativos que considera baratos e vende os caros, afastando-se dos pesos de mercado. É o investidor ativo (#emph[active investor]), cuja carteira arriscada só compensa se a sua CAL for, de fato, mais inclinada que a CML depois dos custos.

=== 2.2 Emprestar, tomar emprestado e alavancar

O peso na carteira de mercado define a posição na CML. Com peso entre 0% e 100% o investidor empresta parte do dinheiro à taxa livre de risco. Com peso acima de 100% ele toma emprestado para comprar mais da carteira de mercado: a carteira é alavancada (#emph[leveraged portfolio]).

#exemplo("três pontos da CML e a quebra da reta")[
Taxa livre de risco de 4%, retorno esperado do mercado de 11% e desvio-padrão de 16%. A inclinação é $("11" - 4) \/ 16 = "0,4375"$.

*75% no mercado.* Retorno: $"0,25" times 4 + "0,75" times 11 = "9,25%"$. Risco: $"0,75" times 16 = "12%"$. Conferindo pela CML: $4 + "0,4375" times 12 = "9,25%"$.

*150% no mercado, com empréstimo a 4%.* Retorno: $"1,5" times 11 - "0,5" times 4 = "14,5%"$. Risco: 24%.

*150% no mercado, com empréstimo a 6%.* Na vida real, pessoas e empresas pagam mais que o governo para tomar crédito. Retorno: $"1,5" times 11 - "0,5" times 6 = "13,5%"$, com o mesmo risco de 24%. O trecho da direita passa a ter inclinação $(11 - 6) \/ 16 = "0,3125"$, menor que 0,4375.
]

Quando a taxa de captação supera a de aplicação, a CML fica quebrada (#emph[kinked]) no ponto $M$: mais inclinada à esquerda, menos inclinada à direita. O investidor alavancado continua recebendo retorno esperado maior, mas a remuneração por unidade adicional de risco diminui. Um investidor que escolheria uma pequena alavancagem com taxa única pode preferir ficar exatamente em $M$.

A alavancagem também amplia as perdas. No exemplo com empréstimo a 6%, se o mercado cair 20% a carteira perde $"1,5" times 20 + "0,5" times 6 = "33%"$.

=== 2.3 Risco sistemático e risco específico

O Módulo 1 mostrou que, ao acrescentar ativos a uma carteira, o risco cai até um piso e não passa dele. As duas parcelas recebem nomes próprios.

- *Risco sistemático* (#emph[systematic risk]), também chamado de não diversificável ou de mercado. Vem de fatores que atingem a economia inteira: juros, inflação, ciclo econômico, crises políticas. Está presente em maior ou menor grau em quase todos os ativos e não desaparece com a diversificação.
- *Risco específico* (#emph[nonsystematic risk], #emph[unsystematic risk] ou #emph[idiosyncratic risk]). É próprio de uma empresa ou de um setor: um recall, uma patente negada, a saída de um executivo. Como os choques de empresas diferentes são pouco relacionados, eles se compensam em uma carteira grande.

$ "Risco total" = "Risco sistemático" + "Risco específico" $

A soma vale para *variâncias*, não para desvios-padrão.

==== Por que o risco específico não é remunerado

Suponha que uma ação oferecesse retorno esperado maior apenas por ter muito risco específico. Investidores diversificados a comprariam: para eles, esse risco é quase nulo dentro da carteira, e o retorno extra viria de graça. A compra elevaria o preço e reduziria o retorno esperado até o prêmio sumir. Em equilíbrio, o mercado paga apenas pelo risco que não se consegue eliminar a baixo custo.

#fig("09_construcao_carteiras/figuras/diversificacao", [Risco de uma carteira de pesos iguais, com desvio-padrão individual de 30% e correlação de 0,3 entre os ativos. A área superior desaparece com a diversificação; a inferior permanece.])

A conclusão tem duas consequências que a prova explora. Uma ação com risco total alto pode ter retorno esperado baixo, se quase todo o seu risco for específico. E quem mantém uma carteira concentrada suporta um risco pelo qual não deve esperar compensação.

=== 2.4 Modelos geradores de retorno

Um modelo gerador de retornos (#emph[return-generating model]) estima o retorno esperado de um ativo a partir de variáveis chamadas fatores. A forma geral, em excesso à taxa livre de risco, é:

$ E(R_i) - r_f = sum_(k=1)^K beta_(i k) E(F_k) $

Cada $beta_(i k)$, chamado de carga ou sensibilidade ao fator (#emph[factor loading]), mede a reação do ativo ao fator $k$. Os modelos se diferenciam pela escolha dos fatores.

#table(columns: (1fr, 1.5fr, 1.7fr),
  table.header([Tipo de modelo], [De onde vêm os fatores], [Comentário]),
  [Macroeconômico (#emph[macroeconomic])], [Surpresas de crescimento, inflação, juros, confiança], [Liga o retorno a causas econômicas identificáveis],
  [Fundamentalista (#emph[fundamental])], [Atributos das empresas: tamanho, valor, crescimento de lucros, endividamento], [Base dos modelos de Fama e French],
  [Estatístico (#emph[statistical])], [Extraídos dos próprios retornos por técnicas estatísticas], [Os fatores podem não ter interpretação econômica clara],
)

Dois modelos fundamentalistas são citados com frequência. O de três fatores de Fama e French usa o excesso de retorno do mercado, o tamanho (#emph[size]) e a razão entre valor contábil e valor de mercado (#emph[book-to-market], fator valor). Carhart acrescentou o fator momento (#emph[momentum]). Neles, os prêmios de tamanho e valor captam diferenças de retorno que o beta de mercado sozinho não explica.

==== O modelo de índice único e o modelo de mercado

Quando o único fator é o mercado, o modelo é de índice único (#emph[single-index model]). Sua forma em excesso de retorno é $E(R_i) - r_f = beta_i [E(R_M) - r_f]$. Para estimação, usa-se em geral o modelo de mercado (#emph[market model]), uma regressão linear dos retornos do ativo sobre os do mercado:

$ R_i = alpha_i + beta_i R_M + e_i $

O termo $beta_i R_M$ é a parte do retorno explicada pelo mercado. O resíduo $e_i$ é a parte específica, com média zero e sem correlação com o mercado. A interseção é $alpha_i$. Se o CAPM valer, $alpha_i = r_f (1 - beta_i)$, e um valor acima disso sinaliza desempenho melhor que o previsto.

Como o resíduo e o mercado não se correlacionam, a variância se decompõe:

$ sigma_i^2 = beta_i^2 sigma_M^2 + sigma_(e,i)^2 $

A fração $beta_i^2 sigma_M^2 \/ sigma_i^2$ é a parcela sistemática do risco total. Ela coincide com o $R^2$ da regressão, que é o quadrado da correlação entre o ativo e o mercado.

#exemplo("decompondo o risco de uma ação")[
A Ventura Siderurgia tem beta de 1,2 e desvio-padrão de 26%. O desvio-padrão do mercado é 16%.

Variância sistemática: $"1,2"^2 times "0,16"^2 = "1,44" times "0,0256" = "0,036864"$. Desvio sistemático: $"1,2" times 16 = "19,2%"$.

Variância total: $"0,26"^2 = "0,0676"$. Variância específica: $"0,0676" - "0,036864" = "0,030736"$, cujo desvio-padrão é 17,5%.

A parcela sistemática é $"0,036864" \/ "0,0676" = "54,5%"$. Observe que $"19,2%" + "17,5%"$ dá 36,7%, e não 26%: desvios-padrão não se somam.
]

=== 2.5 Beta: definição, cálculo e leitura

O beta (#emph[beta]) mede a sensibilidade do retorno de um ativo ao retorno do mercado. É a medida de risco sistemático:

$ beta_i = "Cov"(R_i, R_M) / sigma_M^2 = (rho_(i,M) sigma_i) / sigma_M $

O mercado tem beta 1, pois sua covariância consigo mesmo é a própria variância. O ativo livre de risco tem beta 0. Um beta de 1,3 indica que, para cada ponto percentual de movimento do mercado, o ativo tende a se mover 1,3 ponto na mesma direção. Betas negativos são raros e aparecem em ativos que tendem a subir quando o mercado cai.

A segunda forma da equação mostra que o beta combina duas coisas: a correlação com o mercado e a volatilidade relativa. Um ativo muito volátil, mas pouco correlacionado, pode ter beta baixo. Por isso beta e desvio-padrão ordenam ativos de maneira diferente.

#exemplo("três caminhos para o mesmo conceito")[
*Pela covariância.* A covariância entre a Maré Energia e o mercado é 0,0288 e o desvio-padrão do mercado é 16%. $beta = "0,0288" \/ "0,0256" = "1,125"$.

*Pela correlação.* A Pitanga Alimentos tem correlação de 0,55 com o mercado e desvio-padrão de 32%. $beta = "0,55" times 32 \/ 16 = "1,10"$.

*Pela regressão.* Em cinco meses o mercado rendeu 10%, −6%, 14%, 2% e 5%, com média de 5%. A ação da Serra Têxtil rendeu 14%, −10%, 19%, 1% e 6%, com média de 6%. Os desvios são (5; −11; 9; −3; 0) e (8; −16; 13; −5; 0). A soma dos produtos é $40 + 176 + 117 + 15 = 348$, e a soma dos quadrados dos desvios do mercado é $25 + 121 + 81 + 9 = 236$.

$ beta = 348 / 236 = "1,47", quad alpha = 6 - "1,4746" times 5 = "−1,37%" $

O divisor $T-1$ aparece na covariância e na variância e se cancela.
]

O beta de uma carteira é a média ponderada dos betas dos ativos, $beta_p = sum w_i beta_i$. Aqui a regra linear funciona, ao contrário do desvio-padrão. Uma carteira com 40% em um ativo de beta 1,5, 35% em um de beta 0,8 e 25% no ativo livre de risco tem beta de $"0,60" + "0,28" + 0 = "0,88"$.

#calculadora[
Na planilha estatística da BA II Plus, entre com os retornos do mercado como X e os do ativo como Y. Em `[2nd][STAT]`, modo LIN, o valor de $b$ é o beta e o de $a$ é a interseção. Inverter X e Y é o erro mais comum e gera um número diferente.
]

A estimativa depende da janela, da frequência dos dados e do índice escolhido. Betas calculados com dados históricos também oscilam ao longo do tempo e tendem a se aproximar de 1, motivo pelo qual provedores divulgam betas ajustados.

=== 2.6 O CAPM e a linha do mercado de títulos

O modelo de precificação de ativos financeiros (#emph[capital asset pricing model], CAPM) foi desenvolvido nos anos 1960 em trabalhos de Sharpe, Lintner, Treynor e Mossin. Ele afirma que o retorno esperado de qualquer ativo depende linearmente do seu beta:

$ E(R_i) = r_f + beta_i [E(R_M) - r_f] $

O termo entre colchetes é o prêmio de risco de mercado (#emph[market risk premium]). O retorno esperado tem duas partes: o preço do tempo, igual para todos, e o preço do risco sistemático, proporcional ao beta.

==== Hipóteses

O modelo apoia-se em simplificações. Conhecer cada uma ajuda a prever em que situações ele falha.

+ *Investidores são racionais, avessos a risco e maximizam utilidade.* Preferem mais riqueza a menos e analisam as informações de modo completo.
+ *Os mercados não têm atritos.* Não há custos de transação, impostos ou restrições a vendas a descoberto, e todos tomam e concedem empréstimos à mesma taxa livre de risco.
+ *Há um único período de investimento*, comum a todos.
+ *As expectativas são homogêneas.* Todos têm as mesmas estimativas e, portanto, a mesma carteira arriscada ótima.
+ *Os ativos são infinitamente divisíveis.*
+ *Investidores são tomadores de preço.* Nenhum é grande o bastante para mover o mercado.

Várias podem ser relaxadas sem destruir a ideia central. Se não existe ativo livre de risco, por exemplo, a versão de Black usa uma carteira com beta zero em seu lugar.

==== SML e CML

A representação gráfica do CAPM é a linha do mercado de títulos (#emph[security market line], SML). O eixo horizontal é o beta, a interseção é $r_f$ e a inclinação é o prêmio de risco de mercado.

#fig("09_construcao_carteiras/figuras/cml_sml", [À esquerda, a CML relaciona retorno e risco total; uma ação individual fica abaixo dela, por carregar risco específico. À direita, a SML relaciona retorno e beta; ativos bem precificados ficam sobre ela, e a distância vertical é o alfa.], largura: 98%)

#table(columns: (0.9fr, 1.4fr, 1.4fr),
  table.header([], [CML], [SML]),
  [Medida de risco], [Desvio-padrão (risco total)], [Beta (risco sistemático)],
  [Inclinação], [Índice de Sharpe do mercado], [Prêmio de risco de mercado],
  [Quem está sobre a linha], [Só carteiras eficientes: misturas de $r_f$ e mercado], [Qualquer ativo ou carteira corretamente precificados],
  [Uso principal], [Alocação entre ativo livre de risco e carteira arriscada], [Retorno exigido e seleção de ativos],
)

#atencao[Uma ação bem precificada está sobre a SML e, em geral, *abaixo* da CML. Não há contradição: o risco específico entra no desvio-padrão, mas não no beta, e não recebe prêmio. Atenção também ao vocabulário do enunciado: “prêmio de risco de mercado” é a diferença $E(R_M) - r_f$. Se o texto der esse valor, não subtraia $r_f$ de novo.]

#exemplo("retorno exigido e comparação com a previsão")[
Taxa livre de risco de 4% e retorno esperado do mercado de 11%, ou seja, prêmio de 7%. Um analista tem previsões para três ações:

#table(columns: (1.1fr, 0.6fr, 1.5fr, 1fr, 0.8fr, 1.4fr),
  table.header([Ação], [Beta], [Retorno exigido (CAPM)], [Previsão], [Alfa], [Conclusão]),
  [Aroeira], [0,8], [$4 + "0,8" times 7 = "9,6%"$], [10,5%], [+0,9%], [Subavaliada: comprar],
  [Baru], [1,3], [$4 + "1,3" times 7 = "13,1%"$], [12,0%], [−1,1%], [Sobreavaliada: vender],
  [Cedro], [1,0], [$4 + "1,0" times 7 = "11,0%"$], [11,0%], [0], [Bem precificada],
)

Baru tem a maior previsão de retorno e, ainda assim, é a menos atraente. O retorno previsto não paga o risco sistemático que ela acrescenta.
]

=== 2.7 Aplicações do CAPM

==== Seleção de ativos

Um ativo cuja previsão de retorno está *acima* da SML oferece mais do que o exigido e está *subavaliado* (#emph[undervalued]); um ativo *abaixo* da SML está *sobreavaliado* (#emph[overvalued]). O raciocínio que evita confusão é o do preço: retorno previsto alto demais significa preço atual baixo demais. À medida que os investidores compram, o preço sobe, o retorno esperado cai e o ponto volta à linha.

Quando o enunciado traz preços, calcule primeiro o retorno previsto do período de investimento.

#exemplo("do preço ao alfa")[
A ação da Lume Seguros custa \$40. Espera-se preço de \$43 em um ano e dividendo de \$1,40. O beta é 1,2, com $r_f = "4%"$ e retorno esperado do mercado de 11%.

Retorno previsto: $(43 - 40 + "1,40") \/ 40 = "11,0%"$. Retorno exigido: $4 + "1,2" times 7 = "12,4%"$. O alfa é de −1,4 ponto. A ação está sobreavaliada.

Outra forma de ver: o preço que entregaria exatamente 12,4% é $"44,40" \/ "1,124" = "39,50"$, ou seja, \$39,50, inferior aos \$40 cobrados.
]

==== Avaliação de projetos

O CAPM fornece a taxa de desconto para projetos (#emph[hurdle rate]) e o custo do capital próprio. A taxa correta reflete o beta *do projeto*, não o da empresa. Uma empresa de risco baixo que usa seu próprio custo de capital para avaliar um projeto arriscado tende a aceitar investimentos que destroem valor.

Por exemplo, um projeto de beta 1,5 com $r_f = "4%"$ e prêmio de 7% exige 14,5%. Se custa \$10 milhões e promete um único fluxo de \$11,3 milhões em um ano, seu retorno é de 13% e o valor presente líquido, em milhões, é $"11,3" \/ "1,145" - 10 = "−0,13"$, uma perda de \$130 mil. Deve ser recusado, ainda que uma empresa de beta 0,8 e custo de 9,6% o considerasse atraente.

==== Construção de carteiras com alfas

Uma forma simples de sair da carteira de mercado é acrescentar ativos de alfa positivo e reduzir os de alfa negativo. Quanto comprar depende também do risco específico assumido: o peso ideal de um ativo cresce com $alpha_i$ e diminui com a variância do resíduo, de forma proporcional a $alpha_i \/ sigma_(e,i)^2$. A razão entre o alfa e o *desvio-padrão* do resíduo é o índice de informação (#emph[information ratio]). Dois ativos com o mesmo alfa de 1% merecem pesos muito diferentes se um tem risco específico de 10% e o outro de 40%.

=== 2.8 Medindo o desempenho ajustado ao risco

Comparar retornos brutos premia quem correu mais risco. Quatro medidas corrigem isso.

*Índice de Sharpe* (#emph[Sharpe ratio]): prêmio por unidade de risco total.

$ "Sharpe" = (overline(R)_p - overline(R)_f) / sigma_p $

*Índice de Treynor* (#emph[Treynor ratio]): prêmio por unidade de risco sistemático.

$ "Treynor" = (overline(R)_p - overline(R)_f) / beta_p $

*M²* (#emph[M-squared]), proposta por Franco e Leah Modigliani: o retorno que a carteira teria se fosse alavancada ou desalavancada até ficar com o desvio-padrão do mercado.

$ M^2 = overline(R)_f + "Sharpe"_p times sigma_M = overline(R)_f + (overline(R)_p - overline(R)_f) sigma_M / sigma_p $

A diferença $M^2 - overline(R)_M$ é o alfa de M² (#emph[M² alpha]). A ordenação de carteiras por M² é sempre igual à do índice de Sharpe, com a vantagem de o resultado estar em pontos percentuais.

*Alfa de Jensen* (#emph[Jensen's alpha]): diferença entre o retorno obtido e o exigido pelo CAPM, ou seja, a distância vertical até a SML.

$ alpha_p = overline(R)_p - [overline(R)_f + beta_p (overline(R)_M - overline(R)_f)] $

#exemplo("três fundos, duas ordenações")[
No período, a taxa livre de risco foi de 4% e o mercado rendeu 11% com desvio-padrão de 16%.

#table(columns: (0.9fr, 0.8fr, 0.8fr, 0.6fr, 0.8fr, 0.9fr, 0.8fr, 1fr),
  table.header([Carteira], [Retorno], [Desvio], [Beta], [Sharpe], [Treynor], [M²], [Alfa]),
  [Íris], [13,0%], [20%], [1,1], [0,450], [8,18%], [11,20%], [+1,30%],
  [Lótus], [10,5%], [12%], [0,8], [*0,542*], [8,13%], [*12,67%*], [+0,90%],
  [Cacto], [12,5%], [25%], [0,9], [0,340], [*9,44%*], [9,44%], [*+2,20%*],
  [Mercado], [11,0%], [16%], [1,0], [0,438], [7,00%], [11,00%], [0],
)

Contas do fundo Íris: Sharpe de $9\/20 = "0,45"$\; Treynor de $9 \/ "1,1" = "8,18"$\; M² de $4 + "0,45" times 16 = "11,2%"$, com alfa de M² de 0,2 ponto\; alfa de Jensen de $13 - (4 + "1,1" times 7) = "1,3%"$.

*Leitura.* Pelo Sharpe e pelo M², Lótus é o melhor e Cacto fica atrás até do mercado. Pelo Treynor e pelo alfa, Cacto lidera. A diferença está no risco específico de Cacto: seu beta é 0,9, mas o desvio-padrão é 25%. Para quem colocaria todo o patrimônio em um só fundo, Cacto é ruim. Para quem usaria Cacto como pequena parte de uma carteira diversificada, seu risco específico se dilui e o alfa é valioso.
]

#table(columns: (0.8fr, 1fr, 1.6fr, 1.5fr),
  table.header([Medida], [Risco usado], [Quando é adequada], [Limitação]),
  [Sharpe], [Total], [A carteira representa todo o patrimônio do investidor], [O número isolado diz pouco; é difícil de interpretar quando negativo],
  [M²], [Total], [Mesmo caso do Sharpe, com resposta em percentual], [Pressupõe captação e aplicação à taxa $r_f$],
  [Treynor], [Sistemático], [A carteira é uma parcela de um conjunto diversificado], [Ordena, mas não informa a diferença em retorno; exige beta positivo],
  [Alfa de Jensen], [Sistemático], [Medir valor adicionado em relação ao CAPM], [Pode ser ampliado por alavancagem; depende do índice de referência],
)

Se todas as carteiras comparadas são completamente diversificadas, o risco total é igual ao sistemático e as quatro medidas concordam sobre quem superou o mercado.

#prova[
Faça duas perguntas antes de escolher a medida: o risco pertinente é total ou sistemático, e o enunciado pede ordenação ou retorno em pontos percentuais? Sharpe e M² usam $sigma$. Treynor e Jensen usam $beta$. Verifique também se o beta e o desvio-padrão fornecidos são os da carteira e os do mercado nos lugares certos: em M², o desvio do mercado vai no numerador.
]

==== Limitações do CAPM e alternativas

As críticas teóricas apontam que o modelo tem um único fator e um único período. As críticas práticas são cinco: a verdadeira carteira de mercado não é observável, observação associada a Richard Roll; índices diferentes geram betas diferentes; o beta estimado depende da janela; os retornos observados se afastam dos previstos, com ações de beta baixo rendendo mais que o esperado em várias amostras; e investidores não têm expectativas iguais.

Entre as alternativas, a teoria de precificação por arbitragem (#emph[arbitrage pricing theory], APT), de Stephen Ross, admite vários fatores sem dizer quais são. Os modelos de Fama e French e de Carhart escolhem fatores pelo desempenho empírico. Mesmo assim, o CAPM continua muito usado, por ser simples, exigir poucos dados e oferecer uma referência comum para o custo do capital próprio.

#mercado[
Em trabalhos brasileiros é comum usar o CDI como taxa livre de risco e o Ibovespa como mercado. Em períodos nos quais o CDI superou o retorno do Ibovespa, o prêmio de risco realizado foi negativo, o que torna Sharpe e Treynor difíceis de interpretar. Para estimar retorno exigido, usa-se um prêmio esperado, e não o realizado em uma janela curta. Isso não é cobrado na prova.
]

#resumo[
- Com um ativo livre de risco, a fronteira eficiente vira uma reta. Se a carteira arriscada é a de mercado, a reta é a CML.
- Captar a uma taxa maior que a livre de risco reduz a inclinação da CML à direita da carteira de mercado.
- Variância total é a soma da sistemática com a específica. Só a sistemática é remunerada, porque a específica se elimina com diversificação.
- $beta_i = "Cov"(R_i, R_M) \/ sigma_M^2 = rho sigma_i \/ sigma_M$. O beta da carteira é a média ponderada dos betas.
- CAPM: $E(R_i) = r_f + beta_i [E(R_M) - r_f]$. Acima da SML o ativo está subavaliado; abaixo, sobreavaliado.
- A CML usa risco total e só contém carteiras eficientes. A SML usa beta e vale para qualquer ativo bem precificado.
- Sharpe e M² são indicados quando a carteira é todo o patrimônio; Treynor e alfa de Jensen, quando ela é parte de um conjunto diversificado.
]

#questoes((
  (q: [A taxa livre de risco é 3%, o retorno esperado do mercado é 10% e seu desvio-padrão é 18%. Um investidor que pode tomar emprestado à taxa livre de risco quer uma carteira na CML com desvio-padrão de 27%. O retorno esperado é mais próximo de:],
   a: [10,5%.], b: [13,5%.], c: [15,0%.], r: "B",
   e: [O peso no mercado é $27\/18 = "150%"$ e o retorno é $3 + "1,5" times 7 = "13,5%"$. O valor 10,5% usa só o prêmio, sem somar a taxa livre de risco. O valor 15,0% é $"1,5" times 10$ e esquece os juros do empréstimo.]),
  (q: [Em equilíbrio, investidores não devem esperar retorno adicional por assumir risco específico principalmente porque ele:],
   a: [pode ser eliminado a baixo custo por meio da diversificação.],
   b: [é pequeno em relação ao risco total de uma ação individual.],
   c: [não pode ser medido com base em dados históricos.], r: "A",
   e: [Se o risco específico pagasse prêmio, investidores diversificados comprariam esses ativos até o prêmio sumir. A opção B é falsa: em ações individuais o risco específico costuma ser grande. A opção C também: a variância do resíduo do modelo de mercado o mede.]),
  (q: [A correlação entre uma ação e o mercado é 0,60. Os desvios-padrão são 30% para a ação e 20% para o mercado. O beta da ação é mais próximo de:],
   a: [0,40.], b: [0,60.], c: [0,90.], r: "C",
   e: [$beta = "0,60" times 30 \/ 20 = "0,90"$. O valor 0,40 inverte os desvios-padrão. O valor 0,60 confunde correlação com beta, o que só estaria certo com volatilidades iguais.]),
  (q: [A taxa livre de risco é 3,5%, o retorno esperado do mercado é 9,5% e o beta de uma ação é 1,4. Pelo CAPM, o retorno exigido é mais próximo de:],
   a: [11,9%.], b: [13,3%.], c: [16,8%.], r: "A",
   e: [$"3,5" + "1,4" times ("9,5" - "3,5") = "11,9%"$. O valor 13,3% multiplica o beta pelo retorno do mercado e ignora $r_f$. O valor 16,8% soma $r_f$ a esse produto, tratando o retorno do mercado como se fosse o prêmio.]),
  (q: [Uma ação custa \$50. Um analista prevê preço de \$54 em um ano e dividendo de \$1,50. A taxa livre de risco é 4%, o prêmio de risco de mercado é 6% e o beta é 1,1. A ação está mais provavelmente:],
   a: [sobreavaliada, pois a previsão é inferior ao retorno exigido.],
   b: [subavaliada, pois a previsão supera o retorno exigido.],
   c: [corretamente precificada, pois está sobre a SML.], r: "B",
   e: [Retorno previsto: $(54 - 50 + "1,5") \/ 50 = "11,0%"$. Retorno exigido: $4 + "1,1" times 6 = "10,6%"$. O alfa é de +0,4 ponto. Quem esquece o dividendo encontra 8% e conclui o contrário, marcando a opção A.]),
  (q: [Em comparação com a CML, a SML é mais bem descrita como a linha que:],
   a: [usa o desvio-padrão como medida de risco e contém só carteiras eficientes.],
   b: [tem inclinação igual ao índice de Sharpe da carteira de mercado.],
   c: [usa o beta como medida de risco e se aplica a ativos individuais.], r: "C",
   e: [A SML relaciona retorno esperado e beta e vale para qualquer ativo corretamente precificado. As opções A e B descrevem a CML. A inclinação da SML é o prêmio de risco de mercado.]),
  (q: [Um investidor manterá todo o seu patrimônio em um único fundo, pouco diversificado. A medida mais adequada para comparar os fundos candidatos é:],
   a: [o índice de Sharpe.], b: [o índice de Treynor.], c: [o alfa de Jensen.], r: "A",
   e: [Se o fundo é todo o patrimônio, o risco específico não será diluído e o investidor suporta o risco total, medido pelo desvio-padrão. Treynor e Jensen usam beta e ignorariam justamente o risco que faz diferença nesse caso.]),
  (q: [Uma carteira rendeu 14% com desvio-padrão de 25%. No mesmo período, a taxa livre de risco foi de 4% e o desvio-padrão do mercado foi de 15%. O M² da carteira é mais próximo de:],
   a: [6,0%.], b: [10,0%.], c: [20,7%.], r: "B",
   e: [O índice de Sharpe é $10\/25 = "0,40"$ e $M^2 = 4 + "0,40" times 15 = "10,0%"$. O valor 6,0% esquece de somar a taxa livre de risco. O valor 20,7% inverte os desvios-padrão, usando $25\/15$.]),
  (q: [Uma carteira com beta de 1,2 rendeu 12% em um ano no qual o mercado rendeu 10% e a taxa livre de risco foi de 3%. O alfa de Jensen é mais próximo de:],
   a: [0,6%.], b: [2,0%.], c: [3,6%.], r: "A",
   e: [Retorno exigido: $3 + "1,2" times 7 = "11,4%"$. Alfa: $12 - "11,4" = "0,6%"$. O valor 2,0% apenas subtrai o retorno do mercado e ignora o beta. O valor 3,6% subtrai $"1,2" times 7 = "8,4%"$ e esquece a taxa livre de risco.]),
  (q: [Uma ação tem beta de 0,8 e variância residual de 0,0576. O desvio-padrão do mercado é 15%. A parcela do risco total que é específica é mais próxima de:],
   a: [20%.], b: [67%.], c: [80%.], r: "C",
   e: [Variância sistemática: $"0,64" times "0,0225" = "0,0144"$. Variância total: $"0,0144" + "0,0576" = "0,0720"$. Parcela específica: $"0,0576" \/ "0,0720" = "80%"$. O valor 20% é a parcela sistemática. O valor 67% soma desvios-padrão (12% e 24%) em vez de variâncias.]),
  (q: [Se a taxa de captação dos investidores é maior que a taxa livre de risco, a inclinação da linha de oportunidades eficientes à direita da carteira de mercado é mais provavelmente:],
   a: [maior que à esquerda.], b: [igual à da esquerda.], c: [menor que à esquerda.], r: "C",
   e: [À direita, o prêmio por unidade de risco passa a ser $[E(R_M) - r_b] \/ sigma_M$, em que $r_b$ é a taxa de captação. Como $r_b > r_f$, a inclinação diminui e a linha fica quebrada em $M$. A opção B exigiria taxas iguais.]),
  (q: [Um modelo explica retornos de ações pelo excesso de retorno do mercado, pelo tamanho da empresa e pela razão entre valor contábil e valor de mercado. Esse modelo é mais bem classificado como um modelo de fatores:],
   a: [macroeconômicos.], b: [fundamentalistas.], c: [estatísticos.], r: "B",
   e: [Tamanho e razão entre valor contábil e de mercado são atributos das empresas, como nos modelos de Fama e French. Fatores macroeconômicos seriam surpresas de inflação ou de crescimento. Fatores estatísticos são extraídos dos retornos, sem definição prévia.]),
))
