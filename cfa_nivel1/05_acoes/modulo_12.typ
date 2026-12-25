#import "../estilo.typ": *
== Módulo 12 --- CAPM, modelo de mercado e modelos de fatores

#objetivos[
- Calcular o retorno exigido de uma ação com o CAPM e discutir a escolha de cada insumo.
- Estimar e interpretar beta, alfa e risco específico com o modelo de mercado.
- Ajustar o beta histórico e transferir o beta de empresas comparáveis.
- Explicar a lógica da teoria de precificação por arbitragem (APT) e em que ela difere do CAPM.
- Distinguir modelos macroeconômicos, fundamentalistas e estatísticos e aplicar o modelo de Fama e French.
]

=== 12.1 O retorno exigido e o risco que importa

Todos os modelos de valor desta apostila usam um retorno exigido: o DDM e o FCFE descontam por ele, o WACC o contém, os múltiplos justificados dependem dele. Falta explicar de onde vem o número. A resposta parte de uma ideia da teoria de carteiras: o investidor pode eliminar parte do risco sem custo, apenas diversificando, e por isso o mercado não paga prêmio por essa parte.

#definicao("risco sistemático e risco específico")[
*Risco sistemático* (#emph[systematic risk]) é o que atinge a economia inteira, como recessão, juros e inflação, e não desaparece com a diversificação. *Risco específico* (#emph[nonsystematic, idiosyncratic ou firm-specific risk]) é o que atinge uma empresa ou setor, como um incêndio ou a perda de uma patente, e se dilui em uma carteira ampla.
]

Os modelos deste módulo concordam que apenas o risco sistemático é remunerado. Eles divergem sobre quantas fontes de risco sistemático existem e quais são.

=== 12.2 O CAPM

O modelo de precificação de ativos financeiros (#emph[capital asset pricing model], CAPM), associado a Sharpe e Lintner na década de 1960, diz que existe uma única fonte de risco remunerada, a carteira de mercado:

$ E(R_i) = r_f + beta_i times [E(R_m) - r_f] $

$E(R_m) - r_f$ é o *prêmio de risco de ações* (#emph[equity risk premium], ERP), e $beta_i$ mede quanto o retorno da ação responde ao do mercado. O mercado tem beta 1; o ativo livre de risco, beta 0. A representação gráfica, com beta no eixo horizontal, é a linha do mercado de títulos (#emph[security market line], SML).

As hipóteses são fortes: investidores avessos ao risco que se importam somente com média e variância, um mesmo período de investimento, expectativas iguais, ausência de impostos e de custos de transação, ativos divisíveis, possibilidade de emprestar e tomar emprestado à taxa livre de risco e investidores que não afetam preços. Nenhuma é literalmente verdadeira. O modelo sobrevive porque é simples, usa dados disponíveis e oferece uma referência comum.

#exemplo("retorno exigido, sinal de compra e valor")[
A Horizonte Turismo (fictícia) tem beta de 1,30. A taxa livre de risco é 4% e o retorno esperado do mercado é 9%.

*Retorno exigido:* $"4%" + "1,30" times ("9%" - "4%") = "10,5%"$.

*Comparação com a projeção:* um analista projeta retorno de 12,0% para a ação. O retorno projetado supera o exigido em 1,5 ponto; a ação está *acima* da SML e, portanto, subavaliada segundo o modelo.

*Efeito no valor:* com dividendo de \$ 1,26 no próximo ano e crescimento de 4,5%, o valor é $"1,26" / ("0,105" - "0,045") = "21,00"$. Se o beta correto fosse 1,10, o retorno exigido seria 9,5% e o valor, $"1,26" / "0,05" = "25,20"$, isto é, 20% maior. Um erro modesto de beta não é detalhe.
]

#atencao[Não confunda $E(R_m)$ com o prêmio de risco. Se a questão informa "retorno esperado do mercado de 9%", subtraia $r_f$; se informa "prêmio de risco de mercado de 5%", multiplique o beta diretamente por ele.]

==== De onde vêm os insumos

*Taxa livre de risco.* Usa-se o rendimento de um título público sem risco de calote na mesma moeda dos fluxos. Para avaliar ações, que são ativos de prazo longo, a prática comum é usar um título de prazo longo. Fluxos nominais pedem taxa nominal; fluxos reais, taxa real.

*Prêmio de risco.* Não é observável, e há três caminhos:

#table(columns: (auto, 1.4fr, 1.3fr),
  table.header([Método], [Como se obtém], [Problema principal]),
  [Histórico (#emph[historical])], [Média da diferença entre retornos de ações e de títulos públicos em décadas], [Depende do período, da média usada e de sobrevivência dos mercados],
  [Prospectivo (#emph[forward-looking])], [Retorno implícito nos preços atuais], [Depende da projeção de crescimento],
  [Pesquisa (#emph[survey])], [Opinião de especialistas], [Influenciado pelos retornos recentes],
)

Um exemplo de cálculo prospectivo com o modelo de Gordon: se o índice tem rendimento de dividendos esperado de 2,5% e crescimento de longo prazo de 6,5%, e o título longo rende 4%, então $"ERP" = "2,5%" + "6,5%" - "4,0%" = "5,0%"$.

*Beta.* Estima-se com dados históricos, assunto da próxima seção.

=== 12.3 O modelo de mercado

O CAPM trata de retornos *esperados* e de uma carteira de mercado que ninguém observa por completo. O modelo de mercado (#emph[market model]) é uma ferramenta estatística que usa retornos *realizados* e um índice no lugar da carteira de mercado:

$ R_("i,t") = alpha_i + beta_i R_("m,t") + epsilon_("i,t") $

Estima-se por regressão linear. O coeficiente angular é o beta; o intercepto $alpha_i$ é o retorno médio da ação quando o índice rende zero; o erro $epsilon$ é a parte específica da empresa, com média zero e sem correlação com o índice. O beta estimado é

$ beta_i = "Cov"(R_i, R_m) / sigma_m^2 = rho_("i,m") times sigma_i / sigma_m $

A segunda forma mostra que uma ação muito volátil pode ter beta baixo, se tiver pouca correlação com o mercado.

#fig("05_acoes/figuras/sml_modelo_mercado", [À esquerda, a SML com taxa livre de risco de 4% e prêmio de 5%: pontos acima da reta oferecem mais do que o exigido. À direita, sessenta retornos mensais simulados de uma ação contra o índice, com a reta de regressão, cuja inclinação é o beta.])

#exemplo("beta e decomposição do risco")[
A Horizonte tem desvio-padrão de 30% ao ano, o índice tem 15% e a correlação é 0,65.

*Beta:* $"0,65" times "0,30" / "0,15" = "1,30"$.

*Variância total:* $"0,30"^2 = "0,0900"$. *Parte sistemática:* $beta^2 sigma_m^2 = "1,69" times "0,0225" = "0,0380"$. *Parte específica:* $"0,0900" - "0,0380" = "0,0520"$, equivalente a desvio-padrão de 22,8%.

*Coeficiente de determinação:* $R^2 = "0,65"^2 = "0,42"$. O mercado explica 42% da variância da ação. Os 58% restantes desaparecem em grande parte em uma carteira diversificada e, pela teoria, não rendem prêmio.
]

==== Modelo de mercado e CAPM não são a mesma coisa

O modelo de mercado é uma descrição estatística; o CAPM é uma teoria de equilíbrio. Reescrevendo o CAPM como $E(R_i) = r_f (1 - beta_i) + beta_i E(R_m)$, vê-se que o intercepto do modelo de mercado *deveria* ser $r_f (1 - beta_i)$ se o CAPM valesse. Para a Horizonte, $"4%" times (1 - "1,30") = -"1,2%"$ ao ano. Se a regressão mostrar alfa de 0,8%, a ação rendeu $"0,8%" - (-"1,2%") = "2,0"$ pontos acima do previsto pelo CAPM. Quando a regressão usa retornos em excesso à taxa livre de risco, o intercepto já é essa diferença, conhecida como *alfa de Jensen*.

O modelo de mercado também fornece o *retorno anormal* (#emph[abnormal return]), usado para medir a reação a notícias. Com alfa mensal de 0,2% e beta de 1,30, em um mês em que o índice subiu 2,0% esperava-se $"0,2%" + "1,30" times "2,0%" = "2,8%"$. Se a ação rendeu 5,0%, o retorno anormal foi 2,2%.

==== Escolhas que mudam o beta

- *Índice:* deve representar o mercado do investidor; índices concentrados distorcem o resultado.
- *Período:* janelas longas dão mais observações, mas misturam épocas em que a empresa era diferente.
- *Frequência:* retornos diários oferecem muitos dados, porém reduzem artificialmente o beta de ações pouco negociadas; retornos mensais ou semanais atenuam o problema.

É comum usar cinco anos de retornos mensais ou dois anos de semanais. Como o resultado é uma estimativa, vem acompanhado de erro-padrão. Um beta de 1,30 com erro-padrão de 0,20 é compatível com valores verdadeiros entre 0,9 e 1,7, aproximadamente.

=== 12.4 Beta ajustado e beta de comparáveis

==== Ajuste em direção a 1

Betas extremos tendem a se aproximar de 1 nas estimativas seguintes. Parte da explicação é erro de medida: um beta estimado muito alto tem mais chance de ter erro positivo. Parte é econômica: empresas amadurecem e se diversificam. O ajuste mais difundido, inspirado em trabalho de Blume, usa pesos fixos:

$ beta_"ajustado" = 2/3 times beta_"histórico" + 1/3 times "1,0" $

Para a Horizonte, $2/3 times "1,30" + 1/3 = "1,20"$, e o retorno exigido cai de 10,5% para $"4%" + "1,20" times "5%" = "10,0%"$. Uma ação com beta histórico de 0,70 passaria a 0,80. O ajuste aproxima de 1 pelos dois lados.

==== Empresa sem histórico confiável

Quando a empresa é fechada, abriu o capital há pouco ou mudou de estrutura, usa-se o beta de empresas comparáveis (#emph[pure-play method]). O beta observado de uma comparável mistura risco do negócio e risco da dívida; é preciso tirar o segundo e recolocá-lo com a estrutura da empresa avaliada:

$ beta_"ativo" = beta_"ação" / (1 + (1 - t) D/E), quad quad beta_"ação, alvo" = beta_"ativo" times [1 + (1 - t) (D/E)_"alvo"] $

#exemplo("beta de uma empresa fechada")[
A comparável tem beta de 1,17 e D/E de 0,40. A empresa-alvo tem D/E de 1,00. Alíquota de 25%.

*Sem dívida:* $"1,17" / (1 + "0,75" times "0,40") = "1,17" / "1,30" = "0,90"$.

*Com a dívida da empresa-alvo:* $"0,90" times (1 + "0,75" times "1,00") = "1,575"$.

*Retorno exigido:* $"4%" + "1,575" times "5%" = "11,9%"$. A empresa-alvo é mais arriscada para o acionista porque é mais endividada, embora o negócio seja o mesmo. A fórmula supõe dívida com beta próximo de zero.
]

=== 12.5 Limites do CAPM

A crítica teórica mais conhecida, de Richard Roll, é que a verdadeira carteira de mercado inclui todos os ativos, até imóveis e capital humano, e não pode ser observada; testar o CAPM com um índice de ações é testar o índice. A crítica empírica é que o beta sozinho explica mal as diferenças de retorno entre ações. Ações de empresas pequenas e ações baratas em relação ao patrimônio renderam, em longas amostras históricas, mais do que o CAPM previa. Essas *anomalias* podem indicar fontes de risco adicionais, erros sistemáticos dos investidores ou acaso da amostra. A resposta foi buscar modelos com mais de um fator.

=== 12.6 A teoria de precificação por arbitragem

A teoria de precificação por arbitragem (#emph[arbitrage pricing theory], APT), de Stephen Ross, chega a uma relação entre risco e retorno por outro caminho. Em vez de supor como os investidores escolhem carteiras, ela parte de três hipóteses mais fracas:

+ um modelo de fatores descreve os retornos;
+ há ativos suficientes para formar carteiras bem diversificadas, sem risco específico;
+ não existem oportunidades de arbitragem entre carteiras bem diversificadas.

O resultado é uma relação linear, exata para carteiras bem diversificadas e aproximada para ações individuais:

$ E(R_i) = r_f + b_(i 1) lambda_1 + b_(i 2) lambda_2 + dots + b_(i K) lambda_K $

$b_(i k)$ é a sensibilidade (#emph[factor sensitivity], #emph[factor loading] ou beta de fator) ao fator $k$, e $lambda_k$ é o prêmio de risco (#emph[factor risk premium]): o retorno esperado, acima de $r_f$, de uma carteira com sensibilidade 1 ao fator $k$ e zero aos demais.

#exemplo("prêmios de fator e arbitragem")[
A taxa livre de risco é 4%. Três carteiras bem diversificadas têm:

#table(columns: (1fr, auto, auto, auto),
  align: (left + horizon, right + horizon, right + horizon, right + horizon),
  table.header([Carteira], [$b_1$], [$b_2$], [Retorno esperado]),
  [A], [1,0], [0,0], [8,0%],
  [B], [0,0], [1,0], [6,0%],
  [C], [1,2], [0,5], [11,0%],
)

*Prêmios:* $lambda_1 = "8%" - "4%" = "4%"$ e $lambda_2 = "6%" - "4%" = "2%"$.

*Retorno justo de C:* $"4%" + "1,2" times "4%" + "0,5" times "2%" = "9,8%"$. C oferece 11,0%: está barata.

*Réplica:* 1,2 em A, 0,5 em B e −0,7 no ativo livre de risco (tomar emprestado). Os pesos somam 1, as sensibilidades são as de C, e o retorno é $"1,2" times "8%" + "0,5" times "6%" - "0,7" times "4%" = "9,8%"$.

*Arbitragem:* comprar \$ 100 de C e vender \$ 100 da réplica. Investimento líquido zero, risco de fator zero, risco específico desprezível e ganho esperado de \$ 1,20. Muitos investidores farão isso, o preço de C subirá e seu retorno esperado cairá até 9,8%.
]

#table(columns: (auto, 1.2fr, 1.3fr),
  table.header([Aspecto], [CAPM], [APT]),
  [Origem], [Equilíbrio entre investidores de média e variância], [Ausência de arbitragem],
  [Número de fatores], [Um, a carteira de mercado], [Vários; a teoria não diz quantos nem quais],
  [Carteira de mercado], [Necessária], [Dispensável],
  [Alcance], [Vale para todo ativo], [Exata para carteiras bem diversificadas; aproximada para ações],
  [Relação entre eles], [Caso especial da APT, com o mercado como único fator], [Mais geral, porém menos específica],
)

A força da APT é também sua fraqueza: ela justifica o uso de vários fatores, mas transfere ao analista a tarefa de identificá-los.

=== 12.7 Três famílias de modelos multifatoriais

#table(columns: (auto, 1.3fr, 1.3fr, 1.1fr),
  table.header([Família], [O que são os fatores], [Como se obtém a sensibilidade], [Ponto fraco]),
  [Macroeconômicos (#emph[macroeconomic])], [Surpresas em PIB, inflação, juros, prêmio de crédito], [Regressão no tempo dos retornos contra as surpresas], [Dados pouco frequentes e revisados],
  [Fundamentais (#emph[fundamental])], [Retornos ligados a atributos: valor, tamanho, crescimento, alavancagem, setor], [O próprio atributo, em geral padronizado], [Escolha dos atributos pelo analista],
  [Estatísticos (#emph[statistical])], [Combinações dos próprios retornos que mais explicam a variância], [Análise fatorial ou de componentes principais], [Fatores sem interpretação econômica; instáveis],
)

==== Modelos macroeconômicos

O fator é a *surpresa*, isto é, o valor realizado menos o esperado. O que já era esperado está no preço:
$ R_i = E(R_i) + b_(i 1) F_1 + b_(i 2) F_2 + epsilon_i $

#exemplo("o que importa é a surpresa")[
Uma ação tem retorno esperado de 9,0% e sensibilidades de 1,5 ao PIB e −0,8 à inflação. Esperava-se PIB de 2,0% e inflação de 3,0%; saíram 2,6% e 4,0%. A notícia específica da empresa somou 0,5%.

Surpresas: $+"0,6"$ no PIB e $+"1,0"$ na inflação, em pontos.
$ "9,0%" + "1,5" times "0,6%" - "0,8" times "1,0%" + "0,5%" = "9,6%" $
O crescimento acima do esperado ajudou, a inflação atrapalhou. Usar os níveis (2,6% e 4,0%) no lugar das surpresas seria o erro clássico.
]

==== Modelos fundamentais

A sensibilidade costuma ser um atributo *padronizado*: o valor da empresa menos a média das empresas, dividido pelo desvio-padrão. Se o ROE da empresa é 18%, a média é 12% e o desvio-padrão, 4%, sua exposição ao fator rentabilidade é $(18 - 12) / 4 = "1,5"$. Uma exposição zero significa empresa média, e não ausência de rentabilidade. Conhecidas as exposições, os retornos dos fatores são estimados por regressão entre empresas em cada período, ordem inversa à dos modelos macroeconômicos.

=== 12.8 O modelo de Fama e French e suas extensões

Eugene Fama e Kenneth French propuseram, em 1993, acrescentar ao mercado dois fatores construídos com carteiras de ações:

$ E(R_i) = r_f + beta_("mkt") times "ERP" + beta_("SMB") times "SMB" + beta_("HML") times "HML" $

- *SMB* (#emph[small minus big]): retorno das ações de empresas pequenas menos o das grandes.
- *HML* (#emph[high minus low]): retorno das ações com alta razão entre valor contábil e de mercado (ações de valor, #emph[value]) menos o das ações com baixa razão (ações de crescimento, #emph[growth]).

Cada fator é uma carteira comprada em um grupo e vendida em outro. O modelo é classificado como fundamentalista porque os fatores nascem de atributos das empresas, mas as sensibilidades são estimadas por regressão no tempo dos retornos da ação contra os das carteiras, e não lidas diretamente do atributo. A sensibilidade positiva a HML indica que a ação se comporta como as de valor; a negativa, como as de crescimento. Note que a razão #emph[book-to-market] é o inverso do P/B: alta razão significa P/B baixo.

#table(columns: (auto, 1fr),
  table.header([Modelo], [Fatores]),
  [CAPM], [Mercado],
  [Fama-French, três fatores], [Mercado, SMB, HML],
  [Carhart, quatro fatores], [Os três anteriores e *momento* (WML ou UMD: ganhadoras recentes menos perdedoras recentes)],
  [Fama-French, cinco fatores], [Mercado, SMB, HML, *RMW* (rentabilidade operacional robusta menos fraca) e *CMA* (investimento conservador menos agressivo)],
)

#exemplo("retorno exigido com três e quatro fatores")[
Uma ação tem betas de 1,10 (mercado), 0,40 (SMB), −0,20 (HML) e 0,25 (momento). A taxa livre de risco é 4% e os prêmios são 5%, 2%, 3% e 4%.

*Três fatores:* $"4%" + "1,10" times "5%" + "0,40" times "2%" - "0,20" times "3%" = "9,7%"$.

*Quatro fatores:* $"9,7%" + "0,25" times "4%" = "10,7%"$.

*CAPM, com o mesmo beta de mercado:* 9,5%.

A empresa é pequena, o que soma 0,8 ponto, e tem perfil de crescimento, o que retira 0,6. O beta de mercado costuma mudar um pouco quando se acrescentam fatores; aqui foi mantido para isolar o efeito.
]

Por que esses fatores teriam prêmio é uma questão aberta. Uma interpretação vê remuneração por risco: empresas pequenas e em dificuldade sofrem mais nas recessões. Outra vê erro dos investidores, que pagam caro demais por crescimento. Uma terceira alerta para a mineração de dados: entre centenas de atributos testados, alguns parecerão funcionar por acaso. Os prêmios variam muito e podem ser negativos por muitos anos seguidos.

=== 12.9 Para que servem os fatores no investimento em ações

- *Retorno exigido.* Um modelo multifatorial pode captar riscos que o beta único ignora.
- *Controle de risco.* A carteira que parece diversificada pode ter uma aposta concentrada em um fator, como juros ou tamanho.
- *Atribuição de desempenho* (#emph[performance attribution]). Separa o retorno obtido por exposição a fatores do obtido por seleção de ações.
- *Construção de carteiras.* Permite inclinar a carteira a fatores desejados (#emph[factor tilts], #emph[smart beta]) ou neutralizar os indesejados.

#exemplo("habilidade ou exposição a fatores?")[
Um fundo superou o índice em 2,4 pontos. As diferenças de sensibilidade em relação ao índice e os retornos dos fatores no ano foram: mercado, +0,05 e 10%; SMB, +0,50 e 2,0%; HML, +0,20 e 1,5%.

$ "0,05" times "10%" + "0,50" times "2,0%" + "0,20" times "1,5%" = "0,5%" + "1,0%" + "0,3%" = "1,8%" $

Três quartos do resultado vieram de exposições que poderiam ser compradas a baixo custo em um fundo de fatores. A seleção de ações explica 0,6 ponto. Esse é o número que deve ser comparado com a taxa de administração, e um único ano não basta para concluir que há habilidade.
]

#prova[Três padrões são frequentes: calcular $E(R)$ com CAPM ou com vários fatores; classificar um modelo como macroeconômico, fundamentalista ou estatístico pela descrição; e identificar o que distingue a APT (não exige carteira de mercado, não nomeia os fatores, apoia-se na ausência de arbitragem).]

#resumo[
- O retorno exigido remunera somente risco sistemático.
- CAPM: $E(R_i) = r_f + beta_i ("ERP")$; ação acima da SML está subavaliada.
- O modelo de mercado é a regressão que estima alfa, beta e risco específico.
- Beta é $rho sigma_i \/ sigma_m$; volatilidade alta não implica beta alto.
- Beta ajustado usa dois terços do histórico e um terço de 1.
- Beta de comparáveis: retire a dívida, recoloque a da empresa-alvo.
- A APT deriva vários prêmios da ausência de arbitragem, sem dizer quais fatores usar.
- Modelos macroeconômicos usam surpresas; fundamentalistas, atributos; estatísticos, os próprios retornos.
- Fama e French acrescentam tamanho e valor; extensões incluem momento, rentabilidade e investimento.
]

#questoes((
(q: [A taxa livre de risco é 3%, o retorno esperado do mercado é 9% e o beta de uma ação é 1,2. O retorno exigido pelo CAPM é mais próximo de:], a: [10,2%.], b: [10,8%.], c: [13,8%.], r: "A", e: [$"3%" + "1,2" times ("9%" - "3%") = "10,2%"$. A alternativa B multiplica o beta pelo retorno do mercado e ignora a taxa livre de risco. A alternativa C trata os 9% como se fossem o prêmio de risco.]),
(q: [O desvio-padrão de uma ação é 40%, o do mercado é 16% e a correlação entre eles é 0,50. O beta é mais próximo de:], a: [0,20.], b: [1,25.], c: [2,50.], r: "B", e: [$"0,50" times 40 / 16 = "1,25"$. A alternativa A inverte a razão dos desvios. A alternativa C esquece a correlação e trata toda a volatilidade da ação como risco de mercado.]),
(q: [O beta histórico de uma ação é 0,70. Com o ajuste usual de dois terços e um terço em direção a 1, o beta ajustado é mais próximo de:], a: [0,47.], b: [0,80.], c: [0,90.], r: "B", e: [$2/3 times "0,70" + 1/3 = "0,80"$. A alternativa A esquece de somar um terço. A alternativa C inverte os pesos, dando dois terços ao valor 1.]),
(q: [O modelo de mercado de uma ação tem alfa mensal de 0,2% e beta de 1,4. Em um mês, o índice caiu 3,0% e a ação caiu 1,0%. O retorno anormal foi mais próximo de:], a: [−5,0%.], b: [+2,0%.], c: [+3,0%.], r: "C", e: [Esperado: $"0,2%" + "1,4" times (-"3,0%") = -"4,0%"$. Anormal: $-"1,0%" - (-"4,0%") = +"3,0%"$. A alternativa A soma os dois números em vez de subtrair. A alternativa B compara com o índice, como se o beta fosse 1.]),
(q: [Em relação ao CAPM, a teoria de precificação por arbitragem mais provavelmente:], a: [exige a identificação da verdadeira carteira de mercado.], b: [especifica que os fatores são tamanho e valor.], c: [não informa quais nem quantos são os fatores de risco.], r: "C", e: [A APT mostra que os prêmios são lineares nas sensibilidades, mas deixa a escolha dos fatores para a pesquisa empírica. A alternativa A é exigência do CAPM. A alternativa B descreve o modelo de Fama e French, que é uma aplicação empírica.]),
(q: [Um modelo atribui a cada ação uma exposição igual ao seu P/B padronizado, ao logaritmo padronizado do valor de mercado e ao setor. Esse modelo é mais bem classificado como:], a: [macroeconômico.], b: [fundamentalista.], c: [estatístico.], r: "B", e: [As exposições são atributos observáveis das empresas. Um modelo macroeconômico usaria surpresas em variáveis como PIB e inflação. Um modelo estatístico extrairia os fatores dos retornos, sem usar atributos escolhidos pelo analista.]),
(q: [Em um modelo macroeconômico, uma ação tem sensibilidade de 2,0 ao crescimento do PIB. Esperava-se crescimento de 3,0% e o realizado foi 2,5%. A contribuição desse fator para o retorno foi mais próxima de:], a: [−1,0%.], b: [+1,0%.], c: [+5,0%.], r: "A", e: [A surpresa é $"2,5%" - "3,0%" = -"0,5%"$, e a contribuição, $"2,0" times (-"0,5%") = -"1,0%"$. A alternativa B inverte a ordem da subtração. A alternativa C usa o nível do PIB, e não a surpresa.]),
(q: [Uma ação apresenta sensibilidade negativa e relevante ao fator HML. Isso mais provavelmente indica que ela se comporta como uma ação:], a: [de empresa pequena.], b: [de empresa com alta razão entre valor contábil e valor de mercado.], c: [de crescimento, com P/B alto.], r: "C", e: [HML compra ações de alta razão #emph[book-to-market] e vende as de baixa razão; sensibilidade negativa aproxima a ação do segundo grupo, de P/B alto. O tamanho é medido por SMB. A alternativa B corresponderia a sensibilidade positiva.]),
(q: [Um analista projeta retorno de 11% para uma ação cujo retorno exigido pelo CAPM é 9%. Em relação à linha do mercado de títulos, a ação está mais provavelmente:], a: [acima da linha e subavaliada.], b: [acima da linha e superavaliada.], c: [abaixo da linha e subavaliada.], r: "A", e: [O retorno projetado é maior que o exigido para o mesmo beta, o que coloca o ponto acima da SML; o preço atual é baixo em relação ao valor. A alternativa B erra a conclusão, e a alternativa C erra a posição: abaixo da linha ficam as ações caras.]),
))
