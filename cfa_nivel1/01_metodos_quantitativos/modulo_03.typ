#import "../estilo.typ": *
== Módulo 3 --- Comparação de desempenho e índices

#objetivos[
- Calcular o retorno ponderado pelo dinheiro e o ponderado pelo tempo de uma mesma conta e explicar por que divergem.
- Escolher a medida certa conforme quem controla os aportes e resgates.
- Calcular o valor e o retorno de um índice, só com preços e com dividendos.
- Construir índices ponderados por preço, em partes iguais, por capitalização e por fundamentos.
- Antecipar os vieses, o giro e os ajustes que cada ponderação provoca.
]

=== 3.1 Para que serve uma referência

Saber que uma carteira rendeu 8% não permite julgar o gestor. Se ativos parecidos renderam 12%, o trabalho foi fraco; se renderam 3%, foi ótimo. O julgamento exige uma *referência* (#emph[benchmark]): um retorno de comparação que represente o que o investidor obteria com uma alternativa de estilo e risco semelhantes.

Uma boa referência é definida antes do período, pode ser comprada na prática, tem regras transparentes e reflete o universo em que o gestor de fato investe. Comparar um gestor de pequenas empresas com um índice de grandes empresas mede a diferença entre os dois mercados, não a qualidade da escolha.

Duas questões técnicas precisam ser resolvidas antes da comparação. Primeira: como medir o retorno da carteira quando o cliente coloca e retira dinheiro ao longo do caminho? Segunda: como se calcula o retorno do próprio índice? O módulo segue essa ordem.

=== 3.2 Retorno ponderado pelo dinheiro

O *retorno ponderado pelo dinheiro* (#emph[money-weighted rate of return], MWR) é a taxa interna de retorno da conta do investidor. É a taxa única que faz o valor presente de todos os fluxos, entradas e saídas, ser zero:
$ sum_(t=0)^T "CF"_t / (1 + "MWR")^t = 0 $
Adota-se o ponto de vista do investidor: aportes são negativos (dinheiro que sai do bolso), resgates e valor final são positivos.

A medida pesa mais os períodos em que havia mais dinheiro aplicado. Responde, portanto, à pergunta "a que taxa rendeu o meu dinheiro, nas datas em que o apliquei?". Se o próprio investidor decide quando entrar e sair, essa é a informação de que ele precisa. O mesmo vale para gestores de fundos fechados, como os de participações em empresas, que controlam as datas das chamadas e devoluções de capital.

=== 3.3 Retorno ponderado pelo tempo

O *retorno ponderado pelo tempo* (#emph[time-weighted rate of return], TWR) mede quanto cresceu cada unidade de moeda mantida na carteira do começo ao fim, sem importar quanto dinheiro entrou ou saiu. O cálculo tem três passos:

+ Avalie a carteira imediatamente antes de cada entrada ou saída relevante e divida o período total em subperíodos nessas datas.
+ Calcule o retorno do período de posse de cada subperíodo, usando como valor inicial o montante *depois* do fluxo.
+ Multiplique os fatores. Se o total passar de um ano, anualize pela média geométrica.
$ "TWR" = [(1 + R_1)(1 + R_2) dots.h.c (1 + R_n)]^(1 \/ Y) - 1 $
em que $n$ é o número de subperíodos e $Y$ o número de anos cobertos.

Como os fluxos só mudam o *tamanho* da carteira, e não o retorno percentual de cada subperíodo, a medida não é afetada pelas decisões do cliente. Por isso é o padrão para avaliar gestores de carteiras líquidas e para comparar com índices.

#exemplo("uma conta, dois retornos")[
Uma cliente aplica \$100 mil. No fim do primeiro ano a conta vale \$125 mil e ela aporta mais \$75 mil. No fim do segundo ano a conta vale \$180 mil e ela resgata \$30 mil. No fim do terceiro ano a conta vale \$162 mil.

*Ponderado pelo tempo.*
#table(columns: (auto, 1fr, 1fr, auto),
  table.header([Ano], [Valor inicial, após o fluxo], [Valor final, antes do fluxo], [Retorno]),
  [1], [100], [125], [25%],
  [2], [125 + 75 = 200], [180], [−10%],
  [3], [180 − 30 = 150], [162], [8%],
)
$ "TWR" = ("1,25" times "0,90" times "1,08")^(1 / 3) - 1 = "1,215"^(1 / 3) - 1 = "6,71%" $

*Ponderado pelo dinheiro.* Os fluxos são −100, −75, +30 e +162:
$ -100 - 75 / (1 + r) + 30 / (1 + r)^2 + 162 / (1 + r)^3 = 0 quad arrow.r.double quad r = "3,91%" $

O MWR ficou bem abaixo porque a cliente pôs mais dinheiro logo antes do ano ruim. O gestor entregou 6,71% ao ano; a cliente ganhou 3,91% ao ano por causa das datas que escolheu.
]

#proposicao("quando as medidas divergem")[
Sem fluxos intermediários, MWR e TWR são iguais. Aportar antes de um período bom, ou resgatar antes de um período ruim, eleva o MWR acima do TWR. Aportar antes de um período ruim, ou resgatar antes de um bom, faz o contrário.
]

==== Subperíodos dentro do ano

Os subperíodos não precisam durar um ano. Suponha uma carteira de \$100 mil que chega a \$112 mil em maio, recebe \$20 mil no mesmo dia e termina dezembro em \$125,4 mil. Os fatores são $112\/100 = "1,12"$ e $"125,4"\/132 = "0,95"$. O TWR do ano é $"1,12" times "0,95" - 1 = "6,4%"$, sem raiz, porque o período total é de exatamente um ano.

O expoente usa o número de *anos*, não o de subperíodos. Quatro trimestres se multiplicam sem raiz; oito trimestres exigem raiz quadrada.

#table(columns: (1fr, 1.4fr, 1.4fr),
  table.header([Aspecto], [Ponderado pelo dinheiro], [Ponderado pelo tempo]),
  [Conceito], [Taxa interna de retorno da conta], [Crescimento composto de uma unidade aplicada],
  [Depende dos fluxos?], [Sim, do valor e da data], [Não],
  [Dados necessários], [Fluxos e valor final], [Valor da carteira na data de cada fluxo],
  [Uso indicado], [Quem decide os fluxos; ativos ilíquidos], [Gestores que não controlam os fluxos; comparação com índices],
  [Limitação], [Não se compara entre clientes; pode ter mais de uma solução], [Não mostra o ganho em dinheiro do cliente],
)

#atencao[
O valor inicial de cada subperíodo é o valor *depois* da entrada ou da saída. Usar 125 em vez de 200 no segundo ano daria retorno de $180\/125 - 1 = "44%"$, que trata o aporte da cliente como lucro do gestor.
]

=== 3.4 Valor e retorno de um índice

Um *índice de mercado* (#emph[security market index]) é uma carteira hipotética que acompanha um mercado, setor ou estilo. Seus componentes se chamam *constituintes* (#emph[constituent securities]). Para um índice que reflete só preços,
$ V_"IP" = (sum_(i=1)^N n_i P_i) / D $
em que $n_i$ é a quantidade do ativo $i$ na carteira do índice, $P_i$ o preço e $D$ o *divisor*. O divisor é um número escolhido no lançamento para que o índice comece em um valor redondo, como 100 ou 1.000. Depois, ele é ajustado sempre que muda algo que não é variação de preço: desdobramentos, trocas de constituintes, emissões.

A partir do valor saem os dois retornos:

- *Índice de preço* (#emph[price return index]): só variação de preços, $V_1\/V_0 - 1$.
- *Índice de retorno total* (#emph[total return index]): supõe que dividendos e juros recebidos sejam reinvestidos. $"TR" = (V_1 - V_0 + "Inc")\/V_0$.

No primeiro dia, os dois têm o mesmo valor. Com o tempo, o de retorno total se afasta, porque acumula a renda e os ganhos sobre ela. Comparar um fundo que reinveste dividendos com um índice de preço favorece indevidamente o fundo.

Para vários períodos, o valor do índice é encadeado: $V_T = V_0 (1 + R_1)(1 + R_2) dots.h.c (1 + R_T)$. Um índice em 1.000 com retornos de preço de 4% e −2% vai a $"1.000" times "1,04" times "0,98" = "1.019,2"$. Se os retornos totais foram 4,6% e −1,3%, a versão de retorno total vai a $"1.000" times "1,046" times "0,987" = "1.032,4"$.

O retorno do índice também é a média ponderada dos retornos dos constituintes, com pesos do *início* do período: $R_I = sum w_i R_i$. Toda a diferença entre os métodos está em como se definem os pesos $w_i$.

=== 3.5 Quatro maneiras de ponderar

Os mesmos três papéis servirão para todos os métodos.

#table(columns: (auto, auto, auto, auto, auto, auto, auto, auto),
  table.header([Ação], [Preço inicial], [Preço final], [Retorno], [Ações (mi)], [Em circulação livre], [Dividendo por ação], [Lucro (mi)]),
  [Angico], [90,00], [99,00], [10%], [10], [100%], [1,80], [60],
  [Buriti], [30,00], [27,00], [−10%], [200], [60%], [0,90], [300],
  [Cedro], [60,00], [75,00], [25%], [50], [80%], [0,00], [140],
)

==== Ponderação por preço

No índice ponderado por preço (#emph[price-weighted index]), a carteira tem *uma* ação de cada empresa. O peso de cada uma é seu preço dividido pela soma dos preços:
$ w_i = P_i / (sum_j P_j) $

Angico, a menor das três empresas, tem peso de $90\/180 = "50%"$ só porque sua ação custa mais. O método é simples, mas o preço unitário é arbitrário: a empresa pode mudá-lo com um desdobramento sem que nada mude no negócio. O Dow Jones Industrial Average e o Nikkei 225 são os exemplos mais conhecidos dessa família.

==== Ponderação igual

No índice de pesos iguais (#emph[equal-weighted index]), cada constituinte recebe $w_i = 1\/N$. O retorno do período é a média aritmética simples dos retornos. O mesmo valor em dinheiro vai para cada ação, logo o índice pende para empresas pequenas em comparação com o mercado. E a igualdade não dura: assim que os preços se movem, os pesos saem do lugar, e é preciso vender o que subiu e comprar o que caiu.

==== Ponderação por capitalização de mercado

No índice ponderado por capitalização (#emph[market-capitalization-weighted index]), o peso é o valor de mercado da empresa dividido pelo valor de mercado total:
$ w_i = (Q_i P_i) / (sum_j Q_j P_j) $
É a carteira que reproduz o mercado em conjunto, e por isso o método mais usado.

A variante *ajustada pelo capital em circulação* (#emph[float-adjusted]) multiplica $Q_i$ pela fração $f_i$ das ações disponível ao público, sem as que estão com controladores, governos e outras posições estratégicas. O ajuste aproxima o índice do que um investidor consegue de fato comprar.

==== Ponderação por fundamentos

No índice ponderado por fundamentos (#emph[fundamental-weighted index]), o peso vem de uma medida do tamanho econômico da empresa, como lucro, receita, dividendos, fluxo de caixa ou patrimônio: $w_i = F_i\/sum_j F_j$. O objetivo é quebrar o vínculo entre peso e preço. Uma empresa cujo preço sobe muito além dos fundamentos não ganha peso no rebalanceamento seguinte; ao contrário, parte da posição é vendida.

#exemplo("o mesmo mercado em cinco índices")[
*Preço.* Soma inicial $90 + 30 + 60 = 180$; soma final $99 + 27 + 75 = 201$. Retorno: $201\/180 - 1 = "11,67%"$.

*Pesos iguais.* $("10%" - "10%" + "25%")\/3 = "8,33%"$.

*Capitalização.* Inicial: $900 + "6.000" + "3.000" = "9.900"$ milhões. Final: $990 + "5.400" + "3.750" = "10.140"$. Retorno: $"10.140"\/"9.900" - 1 = "2,42%"$.

*Capitalização ajustada.* Inicial: $900 + "3.600" + "2.400" = "6.900"$. Final: $990 + "3.240" + "3.000" = "7.230"$. Retorno: $"7.230"\/"6.900" - 1 = "4,78%"$.

*Fundamentos (lucro).* Pesos $60\/500 = "12%"$, $300\/500 = "60%"$ e $140\/500 = "28%"$. Retorno: $"0,12" times "10%" + "0,60" times ("−10%") + "0,28" times "25%" = "2,20%"$.

*Retorno total por capitalização.* Dividendos: $10 times "1,80" + 200 times "0,90" = 198$ milhões. Retorno: $("10.140" + 198)\/"9.900" - 1 = "4,42%"$.

O mesmo mercado subiu 2,20% ou 11,67%, conforme a regra. Nenhum número está errado: cada um descreve uma carteira diferente.
]

#fig("01_metodos_quantitativos/figuras/m03_pesos", [Pesos iniciais das três ações em cada método e retorno de preço resultante. O peso de Buriti, a única que caiu, explica quase toda a diferença.])

=== 3.6 Divisor, desdobramentos e troca de constituintes

Mudanças que não criam nem destroem riqueza não podem mover o índice. O instrumento para isso é o divisor.

#exemplo("desdobramento em índice de preço")[
O índice de preço dos três papéis começou em 100, com divisor $180\/100 = "1,80"$. No fim do período vale $201\/"1,80" = "111,67"$. Nesse momento, Angico desdobra cada ação em três, e seu preço passa de \$99 para \$33.

A soma dos preços cai para $33 + 27 + 75 = 135$. Para o índice continuar em 111,67, o novo divisor deve ser
$ D = 135 / "111,67" = "1,209" $
O valor do índice não muda, mas o peso de Angico cai de $99\/201 = "49,3%"$ para $33\/135 = "24,4%"$. Daí em diante, ela influencia menos o resultado.
]

Em um índice por capitalização, o desdobramento não exige ajuste: o preço cai e a quantidade sobe na mesma proporção, e o valor de mercado fica igual. Nos índices de pesos iguais e de fundamentos, o peso também não se altera. *Só a ponderação por preço é afetada pelos desdobramentos.*

=== 3.7 Manutenção: rebalancear e reconstituir

*Rebalancear* (#emph[rebalancing]) é devolver os pesos dos constituintes atuais às metas da regra. *Reconstituir* (#emph[reconstitution]) é rever a lista: sai quem deixou de atender aos critérios, entra quem passou a atender.

O índice por capitalização se ajusta quase sozinho, já que o peso acompanha o preço. O de preço também não precisa de rebalanceamento. O de pesos iguais é o que mais exige: no exemplo, depois do período, os pesos seriam 33,8%, 27,7% e 38,5%, e seria preciso vender Cedro e um pouco de Angico para comprar Buriti. O de fundamentos precisa voltar às metas de tempos em tempos.

Rebalancear custa dinheiro a quem replica o índice, por causa da corretagem, do diferencial entre compra e venda e de impostos. A frequência é um compromisso entre fidelidade à regra e custo. A reconstituição tem outro efeito: quando o anúncio de entrada de uma ação é público, muitos fundos precisam comprá-la na mesma data, o que tende a pressionar o preço para cima perto da mudança, e para baixo no caso da ação excluída.

=== 3.8 Consequências de cada escolha

#table(columns: (0.9fr, 1.3fr, 1.5fr, 1.5fr),
  table.header([Método], [Vantagem], [Viés embutido], [Rebalanceamento]),
  [Preço], [Muito simples], [Ações de preço unitário alto; pesos arbitrários], [Desnecessário; divisor ajustado em desdobramentos],
  [Pesos iguais], [Simples; mais diversificado por nome], [Empresas pequenas; vende altas e compra quedas], [Frequente, com giro alto],
  [Capitalização], [Reflete a riqueza do mercado; giro baixo], [Empresas grandes e que já subiram; efeito de #emph[momentum]\; concentração], [Quase automático],
  [Capitalização ajustada], [Mais fácil de replicar], [O mesmo da anterior, sem as ações presas], [Quase automático],
  [Fundamentos], [Peso ligado ao tamanho econômico], [Ações de valor (#emph[value]); comportamento contrário ao preço], [Periódico],
)

A crítica ao índice por capitalização é que ele dá mais peso a ações que ficaram caras. Se o preço de uma empresa se afasta para cima do valor intrínseco, o índice carrega mais dela justamente antes de uma correção. O índice de fundamentos e o de pesos iguais agem de modo *contrário* (#emph[contrarian]): reduzem posições que subiram em relação às demais. Isso ajuda quando os preços voltam à média e atrapalha quando as tendências persistem.

A defesa da capitalização é igualmente forte. É a única ponderação que todos os investidores podem deter ao mesmo tempo, tem o menor custo de manutenção e corresponde à carteira de mercado da teoria financeira, tratada no Módulo 8 e na apostila de Construção de Carteiras.

A escolha da referência também define o que o gestor ativo será cobrado a fazer. Com um índice concentrado em poucas gigantes, não tê-las em carteira já é uma aposta grande. Além de comparar gestores, índices servem de base para fundos passivos, de medida do sentimento do mercado e de representação de classes de ativos em modelos de alocação.

#prova[
- "Manager has no control over external cash flows" aponta para TWR. "Investor's own experience" ou "manager controls the timing of cash flows" apontam para MWR.
- Nos cálculos de MWR, teste as alternativas na equação dos fluxos se o tempo apertar: só uma zera o valor presente.
- Pesos são sempre os do início do período. Usar pesos finais é um erro clássico das alternativas.
- Desdobramento: índice de preço muda o divisor e reduz o peso; índice por capitalização não muda nada.
- Se a tabela traz "float", o enunciado quer saber se você vai usá-lo. Leia qual índice foi pedido.
- Retorno total exige somar dividendos multiplicados pelo *número de ações* na carteira do índice.
]

#calculadora[
MWR do exemplo: `[CF] [2nd] [CLR WORK] 100 [+/−] [ENTER] [↓] 75 [+/−] [ENTER] [↓] [↓] 30 [ENTER] [↓] [↓] 162 [ENTER] [IRR] [CPT]`, que mostra 3,91. A seta dupla pula a frequência F, que fica em 1. TWR: `1.215 [yˣ] [(] 1 [÷] 3 [)] [−] 1 [=]`.
]

#resumo[
- MWR é a taxa interna de retorno da conta; TWR é o crescimento composto de uma unidade mantida até o fim.
- MWR depende da data e do valor dos fluxos; TWR não. Sem fluxos, são iguais.
- Avalia-se o gestor pelo TWR, salvo quando ele controla os fluxos.
- O valor de um índice é a soma de quantidades vezes preços, dividida por um divisor ajustável.
- Índice de retorno total reinveste a renda e supera o índice de preço ao longo do tempo quando há renda positiva.
- Preço: peso pela cotação. Igual: peso $1\/N$. Capitalização: peso pelo valor de mercado. Fundamental: peso por medida contábil ou econômica.
- Desdobramentos só alteram pesos no índice de preço.
- Capitalização carrega vencedores; pesos iguais e fundamentos vendem altas relativas e exigem rebalanceamento.
]

#questoes((
(q: [Uma conta começa com \$200 mil e vale \$220 mil após um ano, quando recebe aporte de \$80 mil. No fim do segundo ano vale \$285 mil. O retorno anual ponderado pelo tempo é mais próximo de:],
 a: [1,04%], b: [2,23%], c: [2,50%], r: "B",
 e: [Fatores: $220\/200 = "1,10"$ e $285\/300 = "0,95"$. $("1,10" times "0,95")^(1\/2) - 1 = "2,23%"$. A é o retorno ponderado pelo dinheiro, menor porque o aporte antecedeu o ano ruim. C é a média aritmética de 10% e −5%.]),
(q: [Um investidor aplica \$50 mil hoje e mais \$50 mil daqui a um ano. No fim do segundo ano a conta vale \$108 mil. O retorno anual ponderado pelo dinheiro é mais próximo de:],
 a: [3,92%], b: [5,24%], c: [8,00%], r: "B",
 e: [A taxa que resolve $50(1 + r)^2 + 50(1 + r) = 108$ é 5,24%. A trata os \$100 mil como aplicados desde o início, embora metade tenha ficado só um ano. C é o ganho total sobre o que foi aportado, sem considerar o tempo.]),
(q: [Um gestor de ações líquidas recebe aportes e resgates decididos pelos clientes. Para comparar seu desempenho com o de um índice, a medida mais adequada é o retorno:],
 a: [ponderado pelo tempo.], b: [ponderado pelo dinheiro.], c: [interno da conta do maior cliente.], r: "A",
 e: [O TWR elimina o efeito de fluxos que o gestor não controla, e é assim que se calcula o retorno de um índice. B e C são a mesma medida, a taxa interna de retorno, que mistura a habilidade do gestor com as datas escolhidas pelos clientes.]),
(q: [Um investidor faz um grande aporte em seu fundo pouco antes de um ano de retorno muito alto, depois de um ano de retorno baixo. Em relação ao retorno ponderado pelo tempo, o ponderado pelo dinheiro será mais provavelmente:],
 a: [menor.], b: [igual.], c: [maior.], r: "C",
 e: [O MWR dá mais peso ao período em que havia mais dinheiro, que foi o melhor. A descreveria um aporte antes de um ano ruim. B só ocorreria sem fluxos intermediários, ou com retornos iguais nos dois anos.]),
(q: [Um índice ponderado por preço tem três ações, cujos preços passaram de \$20, \$50 e \$80 para \$22, \$45 e \$92. As empresas têm 100, 20 e 10 milhões de ações, respectivamente. O retorno de preço do índice é mais próximo de:],
 a: [5,00%], b: [5,79%], c: [6,00%], r: "C",
 e: [$(22 + 45 + 92)\/(20 + 50 + 80) - 1 = 159\/150 - 1 = "6,00%"$. A é a média simples dos retornos 10%, −10% e 15%, que é a ponderação igual. B usa a quantidade de ações, isto é, a ponderação por capitalização: $"4.020"\/"3.800" - 1$.]),
(q: [Um índice tem duas ações. Mogno: 100 milhões de ações, 50% em circulação livre, preço de \$40 para \$44. Nogueira: 300 milhões de ações, 100% em circulação livre, preço de \$25 para \$24. O retorno de preço do índice por capitalização ajustada pela circulação é mais próximo de:],
 a: [−1,05%], b: [0,87%], c: [3,00%], r: "A",
 e: [Inicial: $50 times 40 + 300 times 25 = "9.500"$. Final: $50 times 44 + 300 times 24 = "9.400"$. Retorno: −1,05%. B usa todas as ações de Mogno, sem o ajuste ($"11.600"\/"11.500" - 1$). C é a média simples de 10% e −4%.]),
(q: [Uma empresa que integra um índice ponderado por preço desdobra suas ações na razão de duas para uma. Imediatamente depois do evento, é mais provável que:],
 a: [o divisor diminua e o peso da empresa caia.], b: [o divisor aumente e o peso da empresa fique igual.], c: [o divisor e o peso fiquem iguais e o índice caia.], r: "A",
 e: [A soma dos preços cai, então o divisor precisa cair para manter o índice; com preço unitário menor, o peso da empresa também diminui. B erra a direção do divisor e ignora a perda de peso. C descreve um índice sem ajuste, que registraria uma queda inexistente.]),
(q: [Em comparação com um índice por capitalização formado pelas mesmas ações, um índice de pesos iguais mais provavelmente apresenta:],
 a: [menor giro e maior exposição a empresas grandes.], b: [maior giro e maior exposição a empresas pequenas.], c: [maior giro e maior exposição a ações que subiram recentemente.], r: "B",
 e: [Todas as empresas recebem o mesmo peso, o que favorece as pequenas, e o retorno aos pesos-meta exige negociar com frequência. A descreve o índice por capitalização. C erra a segunda parte: o rebalanceamento vende o que subiu.]),
(q: [Em um índice ponderado por fundamentos, uma ação cujo preço subiu muito, sem mudança no lucro usado como critério, terá no rebalanceamento:],
 a: [aumento da posição, porque seu valor de mercado cresceu.], b: [posição mantida, porque o peso acompanha o preço.], c: [redução da posição, porque o peso excedeu o que o fundamento justifica.], r: "C",
 e: [Com o fundamento igual, a meta de peso não muda; a alta empurrou o peso efetivo para cima, e o excesso é vendido. A seria uma regra de reforçar vencedores. B descreve o índice por capitalização, em que não há necessidade de ajuste.]),
(q: [Um índice de preço passou de 1.000 para 1.045 no ano. Os dividendos dos constituintes, convertidos em pontos do índice, somaram 18. O retorno total do índice foi mais próximo de:],
 a: [2,7%], b: [4,5%], c: [6,3%], r: "C",
 e: [$("1.045" - "1.000" + 18)\/"1.000" = "6,3%"$. B é o retorno de preço, sem a renda. A subtrai os dividendos em vez de somá-los.]),
))
