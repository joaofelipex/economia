#import "../estilo.typ": *
== Módulo 2 --- Tipos de retorno financeiro

#objetivos[
- Encadear retornos de vários períodos e escolher entre média aritmética, geométrica e harmônica.
- Colocar retornos de prazos diferentes em base anual e converter entre frequências de capitalização.
- Calcular retornos logarítmicos e explicar por que eles se somam no tempo.
- Passar do retorno bruto ao líquido, depois de taxas, impostos e inflação.
- Medir o efeito da dívida e do câmbio sobre o retorno do investidor.
- Interpretar variações de índices, taxas e outros indicadores sem confundir percentual com ponto percentual.
]

=== 2.1 Encadear períodos

Um investimento de vários anos é uma sequência de retornos, cada um aplicado sobre o resultado do anterior. Por isso retornos simples não se somam: multiplicam-se os *fatores* $(1 + R)$.
$ R_("0,T") = (1 + R_1)(1 + R_2) dots.h.c (1 + R_T) - 1 $

Se um fundo ganha 50% e depois perde 50%, a soma é zero, mas o investidor terminou com $"1,5" times "0,5" = "0,75"$ do capital, uma perda de 25%. A assimetria é geral: para recuperar uma queda de 20% é preciso subir 25%, e para recuperar uma queda de 50% é preciso subir 100%.

=== 2.2 Três médias, três perguntas

==== Média aritmética

A *média aritmética* (#emph[arithmetic mean return]) soma os retornos e divide pelo número de períodos:
$ macron(R)_A = 1 / T sum_(t=1)^T R_t $
Ela responde à pergunta "qual foi o retorno de um período típico?". É a estimativa natural do retorno esperado para *um* período à frente, porque dá o mesmo peso a cada observação.

==== Média geométrica

A *média geométrica* (#emph[geometric mean return]) é a taxa constante que levaria o capital inicial ao mesmo valor final:
$ macron(R)_G = [(1 + R_1)(1 + R_2) dots.h.c (1 + R_T)]^(1 \/ T) - 1 $
Ela responde a "a que ritmo o dinheiro cresceu de fato?". É a medida adequada para descrever o desempenho passado de quem comprou e manteve.

#exemplo("aritmética e geométrica")[
O Fundo Sabiá teve retornos anuais de 20%, −15%, 10% e 5%.

Aritmética: $("20%" - "15%" + "10%" + "5%")\/4 = "5,00%"$.

Geométrica: o produto dos fatores é $"1,20" times "0,85" times "1,10" times "1,05" = "1,1781"$. A raiz quarta dá $"1,1781"^(1\/4) - 1 = "4,18%"$.

Quem aplicou \$10.000 terminou com \$11.781. Crescer 5% ao ano por quatro anos teria dado \$12.155, valor que ninguém recebeu. O número que reproduz a riqueza é 4,18%.
]

A geométrica nunca supera a aritmética, e as duas só coincidem quando todos os retornos são iguais. A distância entre elas cresce com a volatilidade. Uma aproximação útil é
$ macron(R)_G approx macron(R)_A - sigma^2 / 2 $
No exemplo, a variância dos quatro retornos (dividindo por quatro) é 0,01625, e $"5,00%" - "0,81%" = "4,19%"$, muito perto do valor exato. O termo $sigma^2\/2$ é o custo da oscilação sobre a riqueza acumulada, chamado de #emph[volatility drag].

==== Média harmônica

A *média harmônica* (#emph[harmonic mean]) é o inverso da média dos inversos:
$ macron(X)_H = n / (sum_(i=1)^n 1 / X_i) $
Ela é a média correta para *razões*, como preço por ação ou preço/lucro, quando o que se mantém constante é o numerador. O caso clássico é aplicar a mesma quantia todo mês (#emph[cost averaging]): quando o preço cai, a quantia fixa compra mais ações, e o custo médio pende para os preços baixos.

#exemplo("custo médio de aportes iguais")[
Um investidor aplica \$1.000 por mês em uma ação cujo preço é \$20, depois \$25 e depois \$16. Ele compra 50, 40 e 62,5 ações, ao todo 152,5 ações por \$3.000. O custo médio é $"3.000"\/"152,5" = "19,67"$.

A média harmônica chega ao mesmo lugar sem contar ações:
$ 3 / (1 / 20 + 1 / 25 + 1 / 16) = 3 / "0,1525" = "19,67" $
A geométrica seria 20,00 e a aritmética 20,33. Nenhuma das duas é o preço médio pago.
]

#proposicao("ordem das médias")[
Para valores positivos que não são todos iguais, harmônica < geométrica < aritmética. Com exatamente duas observações vale ainda $macron(X)_A times macron(X)_H = macron(X)_G^2$.
]

==== Médias resistentes a extremos

Quando há observações extremas (#emph[outliers]), duas variantes reduzem sua influência. A *média aparada* (#emph[trimmed mean]) descarta uma porcentagem das menores e das maiores observações. A *média winsorizada* (#emph[winsorized mean]) não descarta: substitui os extremos pelo valor do percentil de corte. Um extremo só deve ser tratado depois de investigado. Se for erro de digitação, corrige-se; se for uma crise real, retirá-lo esconde justamente o risco que interessa. O Módulo 5 traz o cálculo.

#table(columns: (auto, 1.3fr, 1.5fr),
  table.header([Média], [Quando usar], [Cuidado]),
  [Aritmética], [Previsão para um período; dados de corte transversal], [Superestima o crescimento acumulado],
  [Geométrica], [Desempenho composto ao longo de vários períodos], [Exige fatores $1 + R$ positivos],
  [Harmônica], [Média de razões com numerador fixo; aportes iguais], [Muito sensível a valores próximos de zero],
  [Aparada, winsorizada], [Amostras com extremos suspeitos], [Pode apagar informação verdadeira],
)

=== 2.3 Anualização e capitalização

Para comparar um ganho de 3% em cem dias com outro de 14% em dezoito meses, os dois precisam estar na mesma unidade de tempo. A *anualização* (#emph[annualization]) supõe que o retorno se repita, com reinvestimento, durante um ano:
$ R_("anual") = (1 + R_("período"))^c - 1 $
em que $c$ é o número de períodos que cabem em um ano. Se o período é menor que um ano, $c > 1$; se é maior, $c < 1$.

#exemplo("três investimentos na mesma base")[
- 3,0% em 100 dias: $"1,03"^(365\/100) - 1 = "11,39%"$ ao ano.
- 0,20% em uma semana: $"1,002"^52 - 1 = "10,95%"$ ao ano.
- 14,0% em 18 meses: $"1,14"^(12\/18) - 1 = "9,13%"$ ao ano.

O investimento com maior retorno absoluto, 14%, é o pior em base anual.
]

#atencao[
Anualizar retornos de poucos dias supõe que um resultado raro se repita dezenas de vezes. O número serve para comparar, não para prever. As normas GIPS (#emph[Global Investment Performance Standards]), de apresentação de desempenho, vedam anualizar retornos de períodos menores que um ano.
]

Contratos de juros costumam informar uma *taxa nominal anual* (#emph[stated annual rate]) com $m$ capitalizações por ano. A *taxa efetiva anual* (#emph[effective annual rate], EAR) incorpora os juros sobre juros:
$ "EAR" = (1 + r_s / m)^m - 1 quad "e, com capitalização contínua," quad "EAR" = e^(r_s) - 1 $

#table(columns: (1.4fr, auto, 1fr),
  table.header([Taxa nominal de 9% com capitalização], [$m$], [Taxa efetiva]),
  [Anual], [1], [9,000%],
  [Semestral], [2], [9,203%],
  [Trimestral], [4], [9,308%],
  [Mensal], [12], [9,381%],
  [Diária], [365], [9,416%],
  [Contínua], [$infinity$], [9,417%],
)

Quanto maior a frequência, maior a taxa efetiva, mas os ganhos diminuem rapidamente. A capitalização contínua é o limite, e quase coincide com a diária.

=== 2.4 Retornos logarítmicos

O *retorno logarítmico*, ou retorno com capitalização contínua (#emph[continuously compounded return]), é o logaritmo natural do fator de crescimento:
$ r_("0,T") = ln(P_T / P_0) = ln(1 + R_("0,T")) quad arrow.l.r.double quad R_("0,T") = e^(r_("0,T")) - 1 $

Sua grande vantagem é ser aditivo no tempo. Como o logaritmo transforma produto em soma, o retorno de vários períodos é a soma dos retornos de cada um:
$ r_("0,T") = r_1 + r_2 + dots.h.c + r_T $

Essa propriedade simplifica a estatística: a média e a variância de somas são fáceis de trabalhar, e a soma de muitos retornos pequenos tende a ter distribuição próxima da normal. O Módulo 6 depende disso.

#exemplo("ida e volta em logaritmos")[
Uma ação sai de \$40,00, vai a \$46,00 e recua para \$41,40.

Retornos simples: 15,0% e −10,0%. A soma, 5,0%, está errada; o retorno acumulado é $"41,40"\/"40,00" - 1 = "3,50%"$.

Retornos logarítmicos: $ln("46,00"\/"40,00") = "13,98%"$ e $ln("41,40"\/"46,00") = "−10,54%"$. A soma é 3,44%, igual a $ln("41,40"\/"40,00")$. Convertendo de volta, $e^"0,0344" - 1 = "3,50%"$.
]

O retorno logarítmico é sempre menor ou igual ao simples, com igualdade só em zero. Para variações pequenas, os dois quase coincidem. Há uma troca: retornos logarítmicos somam-se *no tempo*, mas não entre ativos. O retorno de uma carteira é a média ponderada dos retornos *simples* dos ativos, não dos logarítmicos.

=== 2.5 Do bruto ao que sobra para o investidor

O mesmo investimento gera números diferentes conforme o que se desconta.

- *Retorno bruto* (#emph[gross return]): depois dos custos de negociação, como corretagem, mas antes da taxa de administração, de custódia e de outras despesas não ligadas à geração do retorno. É a melhor medida da *habilidade* do gestor, pois as despesas administrativas não dependem dela.
- *Retorno líquido* (#emph[net return]): depois de todas as taxas cobradas do fundo. É o que o investidor recebe.
- *Retorno antes e depois de impostos* (#emph[pre-tax] e #emph[after-tax]): a tributação varia entre juros, dividendos e ganhos de capital, e também entre investidores. Um ganho realizado cedo pode pagar mais imposto que um ganho adiado.
- *Retorno real* (#emph[real return]): o aumento do poder de compra, depois de descontada a inflação.

$ 1 + R_("real") = (1 + R_("nominal")) / (1 + pi) $

#exemplo("da carteira ao poder de compra")[
Um fundo teve retorno bruto de 9,0% no ano. A taxa de administração equivale a 1,2 ponto percentual, o investidor paga 20% de imposto sobre o ganho líquido, e a inflação foi de 3,5%.

+ Líquido de taxas: $"9,0%" - "1,2%" = "7,8%"$.
+ Depois de impostos: $"7,8%" times (1 - "0,20") = "6,24%"$.
+ Real depois de impostos: $"1,0624"\/"1,035" - 1 = "2,65%"$.

Dos 9,0% anunciados, sobram 2,65% de aumento efetivo no poder de compra. Note a ordem: o imposto incide sobre o ganho *nominal*, e só depois se desconta a inflação. Fazer o contrário, tributando apenas o ganho real, produz um número maior e errado.
]

O retorno real também permite comparar países e épocas. A taxa nominal de um país com inflação alta tende a ser alta, sem que o investidor esteja ganhando mais. Se além da inflação for descontada a taxa real livre de risco, sobra o prêmio pago pelo risco: $(1 + "PR") = (1 + R_("nominal"))\/[(1 + r_("real"))(1 + pi)]$.

=== 2.6 Retorno alavancado

*Alavancar* (#emph[leverage]) é investir mais do que o próprio capital. Isso ocorre com dinheiro emprestado ou com derivativos, que dão exposição ampla com desembolso pequeno.

Com capital próprio $V_E$, dívida $V_D$, retorno dos ativos $R_P$ e custo da dívida $r_D$, o ganho total é $R_P (V_E + V_D)$ e o credor leva $r_D V_D$. Dividindo o que sobra pelo capital próprio:
$ R_L = (R_P (V_E + V_D) - r_D V_D) / V_E = R_P + V_D / V_E (R_P - r_D) $

A última forma mostra o mecanismo: *a dívida acrescenta a margem entre o que o ativo rende e o que o crédito custa, multiplicada pela razão dívida/capital próprio*. Se o ativo rende mais que a dívida, a alavancagem ajuda; se rende menos, a mesma razão multiplica o prejuízo.

#exemplo("a mesma dívida em dois cenários")[
Um fundo tem \$10 milhões de cotistas e toma \$6 milhões a 4%. A razão dívida/capital próprio é 0,6.

- Ativo rende 7%: $R_L = "7%" + "0,6" times ("7%" - "4%") = "8,8%"$.
- Ativo rende 1%: $R_L = "1%" + "0,6" times ("1%" - "4%") = "−0,8%"$.

No segundo cenário os ativos deram lucro, e mesmo assim os cotistas perderam. O retorno sobre os ativos variou 6 pontos entre os cenários; o retorno dos cotistas variou 9,6 pontos, isto é, a variação dos ativos multiplicada por $1 + "0,6" = "1,6"$.
]

#fig("01_metodos_quantitativos/figuras/m02_alavancagem", [Retorno do capital próprio conforme o retorno dos ativos, para três razões dívida/capital próprio e dívida a 4%. As retas se cruzam onde o ativo rende exatamente o custo da dívida.])

=== 2.7 Ativos em moeda estrangeira

Quem compra um ativo no exterior tem dois investimentos: o ativo e a moeda. Se $R_("FC")$ é o retorno do ativo na moeda estrangeira e $R_("FX")$ é a variação do valor da moeda estrangeira medida na moeda do investidor, então
$ R_("DC") = (1 + R_("FC"))(1 + R_("FX")) - 1 $

Um título que rende 8% em euros, em um ano em que o euro perde 3% frente à moeda do investidor, entrega $"1,08" times "0,97" - 1 = "4,76%"$. A soma, 5%, ignora que o câmbio também incide sobre o ganho. O sinal exige atenção: uma moeda estrangeira que se *valoriza* aumenta o retorno do investidor. O modo de cotar o câmbio, visto na apostila de Economia, determina se isso aparece como alta ou queda da cotação.

=== 2.8 Retornos de indicadores e de instrumentos sem preço usual

Índices de bolsa, índices de preços ao consumidor, PIB, taxas de juros e índices de volatilidade também são descritos por variações, com algumas convenções.

*Percentual e ponto percentual.* Quando uma taxa de juros vai de 5,0% para 5,5%, ela subiu 0,5 *ponto percentual*, ou 50 *pontos-base* (#emph[basis points]). Em termos relativos, subiu 10%. Para taxas, a linguagem correta é a dos pontos-base; para preços e índices, a do percentual.

*Período da comparação.* Uma inflação de 0,4% no mês, repetida por doze meses, equivale a $"1,004"^12 - 1 = "4,91%"$ ao ano. Comparar um mês com o mesmo mês do ano anterior (#emph[year over year]) elimina a sazonalidade; comparar com o trimestre anterior e anualizar reage mais rápido, com mais ruído.

*Índice não é ativo.* A variação de um índice de volatilidade ou de preços ao consumidor não é o retorno de um investimento, porque não se compra o índice à vista. Os contratos ligados a ele têm preço próprio e custo de carregamento.

*Retorno em excesso* (#emph[excess return]). É a diferença entre o retorno do ativo e uma referência, que pode ser a taxa livre de risco ou o índice de comparação. O texto precisa dizer qual, pois as duas leituras têm usos distintos: a primeira mede o prêmio por risco, a segunda o valor acrescentado pela gestão.

#table(columns: (1fr, 1.6fr, 1.5fr),
  table.header([Tipo de retorno], [Conta], [Pergunta que responde]),
  [Período de posse], [$(P_1 + I_1)\/P_0 - 1$], [Quanto rendeu no intervalo?],
  [Geométrico], [Raiz do produto dos fatores], [A que ritmo a riqueza cresceu?],
  [Logarítmico], [$ln(P_1\/P_0)$], [Quanto cresceu, em escala que se soma?],
  [Líquido], [Bruto menos taxas], [Quanto o investidor recebeu?],
  [Real], [$(1 + R)\/(1 + pi) - 1$], [Quanto mais se pode comprar?],
  [Alavancado], [$R_P + (V_D\/V_E)(R_P - r_D)$], [Quanto rendeu o capital próprio?],
  [Em moeda doméstica], [$(1 + R_"FC")(1 + R_"FX") - 1$], [Quanto rendeu na moeda do investidor?],
)

#prova[
- "Compound annual return", "annualized" e "growth of wealth" pedem média geométrica. "Expected return next period" pede aritmética.
- Aportes de quantia fixa pedem média harmônica do preço. Número fixo de *ações* por mês pede aritmética.
- Retorno bruto já desconta custos de negociação; o que falta descontar é a taxa de administração e afins.
- Em questões de alavancagem, confira se a razão dada é dívida/capital próprio ou dívida/ativos. Com dívida/ativos de 40%, a razão dívida/capital próprio é $40\/60 = "0,667"$.
- Em imposto e inflação, primeiro o imposto, depois a inflação.
- O expoente da anualização é 365 dividido pelos dias, nunca o contrário.
]

#calculadora[
Média geométrica do exemplo: `1.1781 [yˣ] .25 [−] 1 [=]`. Logaritmo: `46 [÷] 40 [=] [LN]`. Exponencial: `.09 [2nd] [eˣ] [−] 1 [=]`. Taxa efetiva pela planilha de juros: `[2nd] [ICONV]`, NOM = 9 `[ENTER]`, seta até C/Y = 12 `[ENTER]`, seta até EFF, `[CPT]`, que mostra 9,3807.
]

#resumo[
- Retornos simples se multiplicam no tempo, na forma de fatores; retornos logarítmicos se somam.
- Aritmética para prever um período, geométrica para descrever crescimento composto, harmônica para custo médio de aportes iguais.
- Harmônica ≤ geométrica ≤ aritmética, com distância crescente conforme a volatilidade.
- Anualizar é elevar o fator ao número de períodos por ano; a hipótese é que o retorno se repita.
- Capitalização mais frequente aumenta a taxa efetiva até o limite contínuo, $e^r - 1$.
- O bruto avalia o gestor; o líquido, depois de impostos e inflação, avalia o resultado do investidor.
- A alavancagem soma ao retorno do ativo a razão dívida/capital próprio vezes a margem sobre o custo da dívida, para cima ou para baixo.
- Retorno em moeda doméstica combina, por multiplicação, o retorno local e a variação cambial.
]

#questoes((
(q: [Um fundo teve retornos anuais de 30%, −20% e 5%. A taxa anual composta de crescimento foi mais próxima de:],
 a: [2,98%], b: [5,00%], c: [9,20%], r: "A",
 e: [$("1,30" times "0,80" times "1,05")^(1\/3) - 1 = "1,092"^(1\/3) - 1 = "2,98%"$. B é a média aritmética, que não representa crescimento composto. C é o retorno acumulado dos três anos, sem anualizar.]),
(q: [Uma investidora aplica \$3.000 por mês em um fundo cujas cotas custam \$50, \$40 e \$60 em três meses seguidos. O custo médio por cota é mais próximo de:],
 a: [\$48,65], b: [\$49,32], c: [\$50,00], r: "A",
 e: [Quantia fixa pede média harmônica: $3\/(1\/50 + 1\/40 + 1\/60) = "48,65"$. B é a média geométrica. C é a aritmética, que seria correta se ela comprasse o mesmo número de cotas todo mês.]),
(q: [Um investimento rendeu 1,1% em 45 dias. Com ano de 365 dias e reinvestimento, o retorno anualizado é mais próximo de:],
 a: [8,80%], b: [8,92%], c: [9,28%], r: "C",
 e: [$"1,011"^(365\/45) - 1 = "9,28%"$. B multiplica o retorno por $365\/45$, sem juros compostos. A faz o mesmo com oito períodos inteiros. As duas ignoram o reinvestimento pedido.]),
(q: [Uma ação caiu de \$25,00 para \$22,00 sem pagar dividendos. O retorno com capitalização contínua foi mais próximo de:],
 a: [−13,64%], b: [−12,78%], c: [−12,00%], r: "B",
 e: [$ln(22\/25) = "−12,78%"$. C é o retorno simples. A divide a perda de \$3 pelo preço final, base errada. O retorno logarítmico de uma queda é sempre mais negativo que o simples.]),
(q: [Um investimento rendeu 10% nominais antes de impostos. A alíquota é de 25% e a inflação foi de 4%. O retorno real depois de impostos, em cálculo exato, é mais próximo de:],
 a: [3,37%], b: [3,50%], c: [4,33%], r: "A",
 e: [Depois do imposto, 7,5%; em termos reais, $"1,075"\/"1,04" - 1 = "3,37%"$. B é a subtração $"7,5%" - "4%"$, aproximada. C tributa só o ganho real, mas o imposto incide sobre o ganho nominal.]),
(q: [Um fundo possui \$40 milhões de capital próprio e \$20 milhões de dívida a 5% ao ano. Se seus ativos renderem 9%, o retorno do capital próprio será mais próximo de:],
 a: [7,33%], b: [11,00%], c: [13,50%], r: "B",
 e: [$"9%" + 20\/40 times ("9%" - "5%") = "11%"$. Conferindo: ganho de 5,4 milhões menos 1,0 milhão de juros dá 4,4 milhões sobre 40. A divide esses 4,4 milhões pelo ativo total. C esquece os juros da dívida.]),
(q: [Para avaliar a habilidade de seleção de ativos de um gestor, a medida mais adequada é o retorno:],
 a: [antes dos custos de negociação e da taxa de administração.], b: [depois da taxa de administração e dos impostos do cotista.], c: [depois dos custos de negociação e antes da taxa de administração.], r: "C",
 e: [Custos de negociação decorrem das decisões do gestor e devem entrar; a taxa de administração é uma decisão comercial. A ignora o custo de girar a carteira. B mistura preço do serviço e situação fiscal do cliente, que nada dizem sobre a seleção.]),
(q: [Duas carteiras têm a mesma média aritmética de retornos anuais, mas a primeira é bem mais volátil. Em relação à segunda, a média geométrica da primeira é mais provavelmente:],
 a: [igual.], b: [menor.], c: [maior.], r: "B",
 e: [A geométrica é aproximadamente a aritmética menos metade da variância, logo cai quando a volatilidade aumenta. A só valeria com volatilidades iguais (de forma aproximada). C inverte o sinal do efeito.]),
(q: [Um título estrangeiro rendeu 6% em sua moeda local. No mesmo período, essa moeda perdeu 4% de seu valor frente à moeda do investidor. O retorno em moeda do investidor foi mais próximo de:],
 a: [1,76%], b: [2,00%], c: [10,24%], r: "A",
 e: [$"1,06" times "0,96" - 1 = "1,76%"$. B soma 6% e −4% e ignora que a perda cambial atinge também o rendimento. C trata a queda da moeda estrangeira como ganho.]),
(q: [Um depósito paga taxa nominal de 12% ao ano com capitalização contínua. A taxa efetiva anual é mais próxima de:],
 a: [12,00%], b: [12,68%], c: [12,75%], r: "C",
 e: [$e^"0,12" - 1 = "12,75%"$. A é a taxa nominal, sem capitalização dentro do ano. B é o resultado da capitalização mensal, $"1,01"^12 - 1$.]),
))
