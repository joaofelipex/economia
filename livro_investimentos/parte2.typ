#import "estilo.typ": *

= Parte II --- Valor no Tempo e Renda Fixa

== Capítulo 4 --- Valor do dinheiro no tempo e taxas de juros

=== 4.1 Capitalização e desconto

Um real hoje vale mais que um real amanhã por três razões: preferência temporal, risco e inflação. Com capitalização composta a uma taxa efetiva $i$ por período,
o valor futuro (VF) e o valor presente (VP) de um fluxo único são
$ "VF" = "VP" (1 + i)^n, quad "VP" = "VF" / (1 + i)^n. $
Para um conjunto de fluxos $C_1, dots, C_n$, o valor presente é a soma dos fluxos descontados,
$ "VP" = sum_(t=1)^n C_t / (1 + i)^t. $

#definicao("taxa interna de retorno (TIR)")[
  A TIR de um fluxo $(C_0, C_1, dots, C_n)$ é a taxa $y$ que anula o valor presente líquido:
  $ sum_(t=0)^n C_t / (1 + y)^t = 0. $
  Em geral não há solução fechada e usa-se método numérico. Fluxos com mais de uma troca de sinal podem ter múltiplas TIRs, o que limita seu uso como critério único.
]

=== 4.2 Equivalência de taxas

Taxas efetivas em períodos distintos são equivalentes quando geram o mesmo fator de capitalização. Se $i_a$ é a taxa anual e $i_m$ a mensal,
$ (1 + i_a) = (1 + i_m)^12 quad arrow.r.double quad i_m = (1 + i_a)^(1/12) - 1. $
Taxas #emph[nominais] (por exemplo, "12% ao ano capitalizado mensalmente") devem ser convertidas para efetivas antes de qualquer comparação.

#mercado[
  O mercado brasileiro de renda fixa usa a convenção de #strong[dias úteis] com base de 252 dias por ano: o fator de capitalização de uma taxa anual $i$ por $d$ dias úteis é
  $(1 + i)^(d/252)$. Taxas de CDI e do DI futuro seguem essa convenção. Já a caderneta de poupança e muitos contratos bancários usam dias corridos.
]

=== 4.3 Perpetuidades e anuidades

Uma perpetuidade que paga $C$ por período, a partir do próximo, a uma taxa $i$, vale $C/i$. Uma anuidade de $n$ pagamentos iguais vale
$ "VP" = C (1 - (1 + i)^(-n)) / i. $
Essas fórmulas sustentam a precificação de financiamentos e de títulos com cupons constantes, e a ideia de perpetuidade com crescimento reaparece em
avaliação de ações (Capítulo 12).

=== 4.4 Taxas contínuas

A capitalização contínua à taxa $r$ gera $"VF" = "VP" e^(r n)$. A taxa contínua equivalente a uma taxa efetiva $i$ é $r = ln(1 + i)$. A vantagem analítica é a aditividade:
retornos contínuos (logarítmicos) de períodos sucessivos somam-se, o que simplifica modelos de tempo contínuo como o de Black e Scholes (Capítulo 14).

#exemplo("equivalência e fator em dias úteis")[
  Uma taxa de 13% a.a. equivale a $("1,13")^(1/12) - 1 approx "1,02%"$ ao mês composto. Um título prefixado que vence em 126 dias úteis, a 13% a.a., tem fator de capitalização
  $("1,13")^(126/252) approx "1,0630"$. Seu preço unitário de R\$ 1.000 no vencimento vale hoje $1000/"1,0630" approx$ R\$ 940,7.
]

#resumo[
  Valor presente e TIR são os instrumentos básicos. Taxas devem ser sempre convertidas a efetivas e à mesma base antes de comparadas; no Brasil, a base de 252 dias úteis rege a renda fixa.
]

#exercicios[
  + Converta 18% a.a. em taxa mensal equivalente e em taxa contínua.
  + Um título paga R\$ 1.000 em 2 anos e custa R\$ 800 hoje. Calcule a TIR anual.
  + Calcule o valor presente de uma anuidade de R\$ 500 por mês, durante 24 meses, a 1% ao mês.
]

== Capítulo 5 --- Precificação de títulos, duration e convexidade

=== 5.1 Preço, #emph[yield] e as propriedades de Malkiel

Um título de renda fixa com cupom $C$ por período, valor de face $F$ e $n$ períodos até o vencimento tem preço igual ao valor presente de seus fluxos, descontados à taxa de retorno exigida $y$ (o #emph[yield to maturity]):
$ P(y) = sum_(t=1)^n C / (1 + y)^t + F / (1 + y)^n. $
O #emph[yield to maturity] é a TIR do título: a taxa única que iguala o valor presente dos fluxos ao preço pago. Três regimes decorrem da fórmula: se $y = C slash F$, o título vale a face (#emph[par]); se $y > C slash F$, vale menos (#emph[desconto]); se $y < C slash F$, vale mais (#emph[prêmio]). Na data de um cupom, o preço negociado (#emph[clean price]) coincide com o preço total pago; entre cupons, o comprador paga também os juros acumulados, e o #emph[dirty price] é o preço limpo mais o juro acumulado.

Malkiel (1962) enunciou cinco propriedades do preço em relação ao #emph[yield], todas demonstráveis a partir da fórmula:

+ Preço e #emph[yield] movem-se em sentidos opostos.
+ Para um mesmo cupom e #emph[yield], prazos mais longos têm maior sensibilidade de preço a variações do #emph[yield].
+ A sensibilidade cresce com o prazo, mas a taxas decrescentes.
+ Para um mesmo prazo, cupons menores implicam maior sensibilidade percentual.
+ Para um mesmo prazo e uma mesma variação absoluta do #emph[yield], a queda de juros eleva o preço mais do que a alta equivalente o reduz (convexidade).

#exemplo("propriedades 2 e 3")[
  Zeros cupom com #emph[yield] de 10% que sobe para 11%: o de 5 anos perde $("1,10" / "1,11")^5 - 1 = -"4,42%"$; o de 10 anos, $("1,10" / "1,11")^(10) - 1 = -"8,65%"$. A sensibilidade do prazo mais longo é maior, mas menos que o dobro (8,65% contra 8,85%).
]

=== 5.2 O que o #emph[yield to maturity] pressupõe

O #emph[yield] só é o retorno realizado se (i) o título for mantido até o vencimento, (ii) não houver inadimplência e (iii) todos os cupons forem reinvestidos à própria taxa $y$. Na prática, o retorno realizado difere do #emph[yield] contratado por dois efeitos de sinais opostos quando os juros mudam:

- *Risco de preço*: se a venda ocorre antes do vencimento, o preço depende dos juros do momento. Juros mais altos reduzem o preço.
- *Risco de reinvestimento*: os cupons são reinvestidos a taxas diferentes de $y$. Juros mais altos aumentam o retorno do reinvestimento.

A duration (próxima seção) mostra que existe um horizonte em que os dois efeitos se compensam. Títulos zero cupom eliminam o risco de reinvestimento, e por isso a taxa de um zero cupom é a medida mais limpa de retorno exigido.

=== 5.3 Duration de Macaulay e duration modificada

Diferenciando o preço em relação a $y$,
$ (d P) / (d y) = - 1 / (1 + y) sum_(t=1)^n (t dot "VP"(C_t)) quad arrow.r.double quad - 1 / P (d P) / (d y) = 1 / (1 + y) dot (sum_(t=1)^n t dot "VP"(C_t)) / P. $
O fator $(sum t dot "VP"(C_t)) / P$ é a #strong[duration de Macaulay] (1938), $D$: o prazo médio dos fluxos ponderado pelo valor presente de cada um. O fator multiplicador, $D_"mod" = D / (1 + y)$, é a #strong[duration modificada], e dá a semielasticidade do preço ao #emph[yield]:
$ (Delta P) / P approx - D_"mod" Delta y. $

#proposicao("propriedades da duration")[
  (i) Para um zero cupom, $D = n$. (ii) Para uma perpetuidade, $D = (1 + y) / y$. (iii) Para um título #emph[ao par] com cupom anual, $D = (1 + y) / y [1 - (1 + y)^(-n)]$. (iv) A duration diminui quando o cupom aumenta (mais fluxos chegam cedo) e quando o #emph[yield] aumenta (fluxos distantes pesam menos). (v) A duration é sempre menor ou igual ao prazo, com igualdade apenas para o zero cupom. (vi) A duration de uma carteira é a média das durations dos títulos, ponderada pelos valores de mercado.
]

#exemplo("título de 3 anos, cupom de 10% e yield de 12%")[
  Fluxos 100, 100 e 1.100. Preço $P = "951,96"$. A duration de Macaulay é $D = "2,729"$ anos; a modificada, $D_"mod" = "2,436"$. Se o #emph[yield] sobe 1 ponto percentual, a estimativa de variação do preço é de $-"2,436%"$. A duration de um título #emph[ao par] de mesmo prazo e #emph[yield] de 12% (cupom de 12%) é menor, 2,690 anos, o que ilustra a propriedade (iv): cupom maior reduz a duration.
]

#strong[DV01 (ou PVBP).] Em mesas de operação, usa-se o valor monetário da variação de um ponto-base (0,01%): $"DV01" = D_"mod" times P times "0,0001"$. Para o título acima, por R\$ 1.000 de face, $"DV01" = "2,436" times "951,96" times "0,0001" approx$ R\$ 0,2319; a variação exata do preço por um ponto-base é R\$ 0,2319. O DV01 permite somar riscos de títulos diferentes em unidades monetárias e dimensionar #emph[hedges].

=== 5.4 Convexidade

A duration é a primeira derivada; a aproximação linear subestima o preço quando os juros caem e superestima a perda quando sobem. Incluindo o termo de segunda ordem,
$ (Delta P) / P approx - D_"mod" Delta y + 1/2 C_x (Delta y)^2, quad C_x = 1 / P (d^2 P) / (d y^2) = 1 / P sum_(t=1)^n (t (t + 1) C_t) / (1 + y)^(t + 2). $
A convexidade é sempre positiva para títulos sem opções embutidas, aumenta com o prazo e diminui com o cupom, e para um mesmo prazo e duration, #emph[mais] convexidade é #emph[preferível]: o título ganha mais quando os juros caem e perde menos quando sobem. Por isso, o mercado a precifica, e títulos de convexidade maior costumam oferecer #emph[yield] menor.

#exemplo("duration versus convexidade")[
  No título anterior, $C_x = "8,42"$. Para uma alta de 1 ponto percentual do #emph[yield]: variação exata de $-"2,395%"$; aproximação por duration de $-"2,436%"$; aproximação com convexidade de $-"2,394%"$. Para uma variação de 3 pontos, o erro da aproximação linear é bem maior e a convexidade passa a ser essencial.
]

#strong[Duration efetiva.] Quando os fluxos dependem das taxas (títulos com opção de resgate antecipado, pré-pagamento de recebíveis), a fórmula acima não vale. Usa-se a #emph[duration efetiva], estimada por reavaliar o título após pequenos choques para cima e para baixo: $D_"ef" = (P_- - P_+) / (2 P_0 Delta y)$. Para títulos com opção de venda de volta ao emissor, a convexidade pode ficar #emph[negativa] à medida que os juros caem.

=== 5.5 Imunização

Uma instituição com passivos futuros (fundo de pensão, seguradora) precisa que o valor dos ativos acompanhe o do passivo quando os juros mudam. Redington (1952) mostrou que isso pode ser garantido, localmente, por três condições.

#proposicao("imunização de Redington")[
  Seja $A(y)$ o valor presente dos ativos e $L(y)$ o do passivo. O excedente $S(y) = A(y) - L(y)$ é não negativo para pequenas variações paralelas de $y$ se, no #emph[yield] inicial $y_0$:
  (i) $A(y_0) = L(y_0)$;
  (ii) $D_A = D_L$ (durations iguais);
  (iii) $C_A > C_L$ (a convexidade dos ativos é maior que a do passivo).
]

#strong[Demonstração.] As condições (i) e (ii) dizem que $S(y_0) = 0$ e $S'(y_0) = 0$, pois $S' = -(P_A D_A - P_L D_L) slash (1 + y)$. A condição (iii) dá $S''(y_0) = A C_A - L C_L > 0$, já que $A = L$. Logo $y_0$ é um mínimo local de $S$ com valor zero, e $S(y) >= 0$ em uma vizinhança. $square$

#exemplo("imunizando um passivo de 1.000 em 5 anos")[
  Taxa de 10% a.a. O passivo vale $1000 / "1,10"^5 = $ R\$ 620,92 e tem duration 5. Monta-se uma carteira de dois zeros cupom, de 3 e 8 anos, com pesos $w$ e $1 - w$ tais que $3 w + 8 (1 - w) = 5$, isto é, $w = "0,6"$: R\$ 372,55 no zero de 3 anos e R\$ 248,37 no de 8 anos. As convexidades são $C_L = 5 times 6 / "1,10"^2 = "24,79"$ e $C_A = ("0,6" times 12 + "0,4" times 72) / "1,10"^2 = "29,75"$, com $C_A > C_L$. Após um choque paralelo imediato, o excedente $S = A - L$ é:

  #table(
    columns: (auto, auto, auto, auto, auto, auto, auto),
    table.header([Novo #emph[yield]], [6%], [8%], [9%], [11%], [12%], [14%]),
    [Excedente (R\$)], [3,12], [0,69], [0,16], [0,15], [0,55], [1,97],
  )

  O excedente é positivo em todos os casos, nos dois sentidos, como a teoria prevê. Ele é maior para choques maiores, por efeito da convexidade.
]

#strong[Limitações.] (a) Vale para deslocamentos #emph[paralelos] da curva; mudanças de inclinação e curvatura (Capítulo 6) quebram a imunização, e por isso se usam #emph[key rate durations]. (b) A duration muda com o tempo e com os juros, exigindo #emph[rebalanceamento]. (c) Custos de transação e restrições de oferta de títulos limitam a perfeição do casamento. (d) Um casamento de fluxos (#emph[cash flow matching]) elimina o risco de taxa, mas é mais custoso.

=== 5.6 Títulos públicos federais brasileiros

No Brasil, preços e taxas de títulos públicos seguem a convenção de dias úteis, com a base de 252 dias por ano; $d$ é o número de dias úteis entre a data de liquidação e o fluxo.

#table(
  columns: (auto, 1fr),
  table.header([Título], [Formação do preço]),
  [LTN (prefixado, zero cupom)], [$"PU" = 1000 / (1 + i)^(d slash 252)$, com $i$ a taxa prefixada anual.],
  [NTN-F (prefixado com cupons)], [Cupons semestrais de $1000 times [("1,10")^(1/2) - 1] = $ R\$ 48,81; $"PU" = sum_k "fluxo"_k / (1 + i)^(d_k slash 252)$.],
  [NTN-B (IPCA+)], [$"PU" = "VNA" times "cotação"$; o VNA é o valor nominal atualizado pelo IPCA; a cotação é o valor presente dos fluxos em fração do VNA, a uma taxa real $y$. O cupom semestral é de $("1,06")^(1/2) - 1 = "2,9563%"$ do VNA.],
  [LFT (pós-fixado na Selic)], [$"PU" = "VNA" times "cotação"$; o VNA é atualizado pela Selic, e a cotação, próxima de 1, reflete o ágio ou deságio sobre a Selic.],
)

#exemplo("NTN-F de 2 anos a 13% a.a.")[
  Fluxos (R\$): 48,81 aos 126 e 252 e 378 dias úteis, e 1.048,81 aos 504. Descontando a 13% com base em 252: $"PU" = "951,11"$. A taxa de cupom efetiva (10% a.a.) é inferior à taxa de mercado (13%), e por isso o preço está abaixo da face.
]

#exemplo("NTN-B com 1 ano restante e VNA de R$ 4.000 (hipotético)")[
  Fluxos em fração do VNA: cupom de 2,9563% aos 126 du e 102,9563% aos 252 du. Com taxa real de 7% a.a.: cotação $= "0,029563" / "1,07"^("0,5") + "1,029563" / "1,07" = "0,99079"$, e $"PU" = 4.000 times "0,99079" = $ R\$ 3.963,15. Como a taxa real de 7% supera o cupom de 6%, o título negocia com deságio.
]

#strong[Sensibilidade a fatores.] O LTN e o NTN-F são sensíveis à taxa prefixada; o NTN-B, à taxa real; o #emph[spread] entre ambas (a #emph[inflação implícita]) mede a inflação que torna indiferente aplicar em um ou no outro:
$ (1 + "taxa prefixada") = (1 + "taxa real")(1 + "inflação implícita"). $
Com prefixado de 13% e taxa real de 6,5%, a inflação implícita é $"1,13" / "1,065" - 1 = "6,10%"$ ao ano. Já a LFT tem duration próxima de zero na prática, pois o VNA se ajusta diariamente à taxa curta.

#atencao[
  O investidor que carrega o título até o vencimento recebe a taxa contratada, mas o valor de mercado no meio do caminho oscila com a taxa; quem vende antes realiza a marcação a mercado. A duration mede essa exposição, e a comparação de títulos de prazos diferentes deve ser feita sobre risco ajustado, não só sobre a taxa.
]

#resumo[
  O preço de um título é o valor presente de seus fluxos. As propriedades de Malkiel descrevem a relação preço-#emph[yield]. A duration de Macaulay é o prazo médio ponderado e, ajustada por $(1 + y)$, é a semielasticidade do preço; o DV01 a converte em unidades monetárias. A convexidade corrige a aproximação linear e é desejável. Redington demonstra que a imunização exige valor igual, duration igual e convexidade maior no ativo, mas só vale para choques paralelos. Os títulos públicos brasileiros (LTN, NTN-F, NTN-B, LFT) diferem no risco de taxa prefixada, taxa real e Selic.
]

#exercicios[
  + Calcule o preço de uma LTN de 252 dias úteis a 13% a.a. (face R\$ 1.000) e de uma de 126 dias úteis a 12% a.a.
  + Mostre que a duration de um zero cupom de $n$ anos é $n$ e a de uma perpetuidade é $(1 + y) / y$. Qual a duration de uma perpetuidade com $y = "8%"$?
  + Para o título do exemplo (cupom 10%, 3 anos, #emph[yield] de 12%), estime com duration e convexidade a variação de preço se o #emph[yield] cair 2 pontos percentuais.
  + Explique por que, para a mesma duration, um investidor prefere o título de maior convexidade, e o que o mercado faz com seu preço.
  + Uma seguradora tem passivo de R\$ 2.000 em 4 anos e taxa de 8%. Monte uma carteira de zeros de 2 e 6 anos que satisfaça as duas primeiras condições de Redington.
  + Um zero cupom tem duration de 7 anos e #emph[yield] de 10%. Estime a variação de preço para uma alta de 0,5 ponto percentual.
  + Por que a LFT tem duration próxima de zero, e o que isso implica para seu risco de marcação a mercado?
  + Calcule a inflação implícita entre um prefixado a 12,5% e uma NTN-B a 6,0% de taxa real.
]

== Capítulo 6 --- Estrutura a termo das taxas de juros

=== 6.1 Fatores de desconto, taxas à vista e taxas a termo

A #strong[estrutura a termo das taxas de juros] (ETTJ) é a relação entre a taxa de juros e o prazo para títulos de mesma qualidade de crédito. Três descrições equivalentes da mesma informação:

- *Fatores de desconto* $d_n$: o valor hoje de R\$ 1 a receber em $n$ períodos, $d_n = 1 / (1 + s_n)^n$.
- *Taxas à vista (#emph[spot])* $s_n$: a taxa de um zero cupom de $n$ períodos.
- *Taxas a termo (#emph[forward])* $f_(n-1, n)$: a taxa contratada hoje para o período entre $n-1$ e $n$.

A relação entre elas decorre da ausência de arbitragem. Aplicar por $n$ períodos à taxa $s_n$ deve render o mesmo que aplicar por $n-1$ períodos e reaplicar à taxa a termo:
$ (1 + s_n)^n = (1 + s_(n-1))^(n-1) (1 + f_(n-1, n)) quad arrow.r.double quad f_(n-1, n) = d_(n-1) / d_n - 1. $
Iterando, $(1 + s_n)^n = (1 + f_("0,1"))(1 + f_("1,2")) dots.c (1 + f_(n-1,n))$: a taxa à vista de prazo $n$ é a #emph[média geométrica] das taxas a termo. Em tempo contínuo, com $y(tau)$ a taxa à vista contínua de prazo $tau$, a taxa a termo instantânea é $f(tau) = y(tau) + tau y'(tau)$: se a curva é crescente, a taxa a termo está acima da taxa à vista, e se é decrescente, está abaixo.

#exemplo("uma curva e suas taxas a termo (valores hipotéticos)")[
  Taxas à vista anuais: 10,0%, 11,0%, 11,5%, 11,8% e 12,0% para 1 a 5 anos.

  #table(
    columns: (auto, auto, auto, auto, auto, auto),
    table.header([Prazo (anos)], [1], [2], [3], [4], [5]),
    [Taxa à vista], [10,0%], [11,0%], [11,5%], [11,8%], [12,0%],
    [Fator de desconto], [0,9091], [0,8116], [0,7214], [0,6401], [0,5674],
    [Taxa a termo $f_(n-1,n)$], [10,0%], [12,01%], [12,51%], [12,70%], [12,80%],
    [Taxa de título ao par], [10,00%], [10,95%], [11,41%], [11,68%], [11,85%],
  )

  A taxa a termo 1×2 é $("1,11")^2 / "1,10" - 1 = "12,01%"$. A curva à vista é crescente e, portanto, as taxas a termo ficam #emph[acima] dela. O título de 3 anos com cupom de 10% vale, usando os fatores de desconto, $100 times "0,9091" + 100 times "0,8116" + 1100 times "0,7214" = "965,61"$: diferente do preço de R\$ 951,96 que resulta de descontar todos os fluxos a uma única taxa de 12%. O preço correto desconta cada fluxo pela taxa de seu prazo.
]

=== 6.2 Taxa de título ao par e bootstrapping

A #strong[taxa de título ao par] (#emph[par yield]) de prazo $n$ é o cupom $c_n$ que faz o título valer a face:
$ c_n = (1 - d_n) / (sum_(k=1)^n d_k). $
Em geral, observam-se preços de títulos com cupom, e não de zeros para todos os prazos. O #strong[bootstrapping] obtém as taxas à vista recursivamente. Para um título ao par com cupom $c_n$, $1 = c_n sum_(k=1)^n d_k + d_n$, de onde
$ d_n = (1 - c_n sum_(k=1)^(n-1) d_k) / (1 + c_n). $

#exemplo("bootstrapping")[
  Taxas de títulos ao par (hipotéticas): 10,0% (1 ano), 10,9% (2 anos) e 11,3% (3 anos). Então $d_1 = 1 / "1,10" = "0,9091"$; $d_2 = (1 - "0,109" times "0,9091") / "1,109" = "0,8124"$; $d_3 = (1 - "0,113" times ("0,9091" + "0,8124")) / "1,113" = "0,7237"$. As taxas à vista são $s_1 = "10,00%"$, $s_2 = d_2^(-1/2) - 1 = "10,95%"$ e $s_3 = d_3^(-1/3) - 1 = "11,38%"$. Note que a taxa à vista de 3 anos (11,38%) supera a taxa do título ao par (11,3%) em curva crescente, porque o título com cupom recebe fluxos intermediários descontados a taxas mais baixas.
]

=== 6.3 Curvas paramétricas: Nelson-Siegel e Svensson

Há poucos zeros cupom líquidos, e as taxas observadas são ruidosas. Ajusta-se uma forma funcional suave. O modelo de Nelson e Siegel (1987) escreve a taxa à vista contínua de prazo $tau$ como
$ y(tau) = beta_0 + beta_1 (1 - e^(-tau slash lambda)) / (tau slash lambda) + beta_2 [(1 - e^(-tau slash lambda)) / (tau slash lambda) - e^(-tau slash lambda)]. $
Cada termo tem interpretação econômica (Diebold e Li, 2006):

- $beta_0$: o #strong[nível] de longo prazo, pois $y(infinity) = beta_0$.
- $beta_1$: a #strong[inclinação]; $y(0) = beta_0 + beta_1$ é a taxa de curto prazo. Com $beta_1 < 0$, a curva é crescente.
- $beta_2$: a #strong[curvatura], que gera uma corcova ou um vale em prazos intermediários.
- $lambda$: determina o prazo em que a curvatura é máxima.

#exemplo("curva de Nelson-Siegel")[
  $beta_0 = "12%"$, $beta_1 = -"3%"$, $beta_2 = "2%"$ e $lambda = 2$ anos produzem:

  #table(
    columns: (auto, auto, auto, auto, auto, auto, auto),
    table.header([Prazo $tau$ (anos)], [0,25], [1], [2], [5], [10], [30]),
    [Taxa $y(tau)$], [9,30%], [10,00%], [10,63%], [11,47%], [11,79%], [11,93%],
  )

  A taxa parte de 9% (curto prazo, $beta_0 + beta_1$) e converge a 12% (longo prazo, $beta_0$). O modelo de Svensson (1994) acrescenta um quarto termo de curvatura para ajustar duas corcovas, e é usado por vários bancos centrais.
]

=== 6.4 O que determina a forma da curva

Seja $r_t$ a taxa de curto prazo. Uma decomposição geral da taxa à vista de prazo $n$ é
$ s_n = 1 / n sum_(k=0)^(n-1) bb(E)[r_k] + theta_n, $
isto é, a média das taxas curtas esperadas mais um #strong[prêmio de prazo] $theta_n$. As teorias diferem no tratamento de $theta_n$.

#table(
  columns: (auto, 1fr, 1fr),
  table.header([Teoria], [Implicação], [Crítica]),
  [Expectativas puras (Fisher, Lutz)], [$theta_n = 0$. A taxa a termo é a taxa curta esperada; a curva é crescente se se esperam juros maiores; invertida, se se esperam menores.], [Prevê que retornos esperados de títulos de qualquer prazo são iguais no curto prazo; a evidência rejeita.],
  [Preferência por liquidez (Hicks)], [$theta_n > 0$ e crescente com o prazo: investidores exigem prêmio por carregar títulos mais arriscados. Mesmo com juros esperados constantes, a curva é crescente.], [O prêmio varia no tempo e muda de sinal; não é só função do prazo.],
  [Habitat preferido e segmentação (Modigliani e Sutch, 1966)], [Investidores têm prazos preferidos e só saem deles por compensação. A oferta e a demanda por segmento afetam $theta_n$.], [Dificuldade de testar; consistente com efeitos de grandes compras de títulos por bancos centrais.],
)

#strong[Evidência.] Fama e Bliss (1987) e Campbell e Shiller (1991) mostram que o diferencial entre a taxa a termo e a taxa à vista prevê os #emph[retornos em excesso] dos títulos longos, o que contradiz a hipótese pura das expectativas. Cochrane e Piazzesi (2005) mostram que uma combinação linear de taxas a termo prevê esses retornos com um $R^2$ elevado. A conclusão é que $theta_n$ existe e varia no tempo, e que a inclinação da curva informa sobre #emph[prêmios de risco] além de expectativas de política.

=== 6.5 Inclinação, nível e curvatura

Litterman e Scheinkman (1991) aplicam análise de componentes principais às variações das taxas e encontram que três fatores explicam mais de 95% da variância: o primeiro é um deslocamento #emph[paralelo] (nível), o segundo muda a #emph[inclinação] (curto contra longo), e o terceiro muda a #emph[curvatura] (meio contra pontas). A consequência prática é dupla. O risco de uma carteira de renda fixa pode ser resumido em exposições a três fatores. E a duration, que supõe deslocamento paralelo, captura só o primeiro. Daí as #strong[key rate durations]: a sensibilidade do valor da carteira a um choque em um vértice da curva, mantidos os demais. A soma delas é a duration efetiva.

=== 6.6 Carry e roll-down

O retorno esperado de manter um título tem dois componentes além do preço: o #emph[carry] (a renda de cupons ou do acréscimo de juros, menos o custo de financiamento) e o #emph[roll-down] (a valorização decorrente de o título "descer" a curva à medida que seu prazo encurta, se a curva está inclinada e não muda).

#exemplo("roll-down")[
  Com taxas à vista de 10% para 1 ano e 11% para 2 anos, compra-se um zero de 2 anos por $1 / "1,11"^2$. Se após um ano a curva é a mesma, o título é agora um zero de 1 ano a 10% e vale $1 / "1,10"$. O retorno de um ano é $(1 / "1,10") / (1 / "1,11"^2) - 1 = "12,01%"$, igual à taxa a termo 1×2, e maior que a taxa de 11% da compra: o ganho de 1,01 ponto percentual é o #emph[roll-down]. O resultado ilustra um fato geral: se a curva #emph[não mudar], o retorno de um período é a taxa a termo; e as taxas a termo só são previsões não viesadas se a hipótese das expectativas valer.
]

=== 6.7 A estrutura a termo no Brasil

#strong[DI futuro.] O contrato de #strong[DI de um dia] negocia a taxa média do CDI entre a data de negociação e o vencimento. O preço unitário no vencimento é de R\$ 100.000, e na negociação,
$ "PU" = 100.000 / (1 + i)^(d slash 252), $
com $i$ a taxa do contrato e $d$ os dias úteis até o vencimento. Para $d = 252$ e $i = "14%"$, o PU é R\$ 87.719,30; para $d = 126$, R\$ 93.658,58. Como os contratos têm vencimentos mensais, as taxas dos contratos formam a curva prefixada de referência.

#strong[Taxa a termo entre vértices.] De dois contratos com $d_1 < d_2$ dias úteis e taxas $i_1$ e $i_2$, a taxa a termo entre eles é
$ f = [(1 + i_2)^(d_2 slash 252) / (1 + i_1)^(d_1 slash 252)]^(252 slash (d_2 - d_1)) - 1. $
Por exemplo, com 14,0% para 126 du e 13,5% para 252 du, $f = "13,00%"$ ao ano para o segundo semestre. A curva está #emph[invertida] (13,5% abaixo de 14,0%), e o mercado precifica queda dos juros: a taxa para o segundo semestre é menor que a dos seis primeiros meses.

#strong[Curva de juros real e inflação implícita.] A curva dos títulos IPCA+ (taxa real por prazo) e a curva prefixada determinam, via equação de Fisher, a inflação implícita para cada prazo (Capítulo 5). A inflação implícita inclui também um prêmio de risco de inflação e de liquidez, e por isso não é uma previsão pura. A Anbima divulga curvas diárias prefixada, IPCA e de #emph[breakeven]; consulte a metodologia vigente.

#atencao[
  Uma taxa a termo não é uma previsão do que a taxa será. É uma taxa #emph[implícita] em preços de hoje e inclui o prêmio de prazo. Tratar a taxa a termo como previsão puramente de política monetária ignora a evidência de que $theta_n$ varia no tempo.
]

#resumo[
  Fatores de desconto, taxas à vista e taxas a termo descrevem a mesma curva e se relacionam por não arbitragem; a taxa à vista é a média geométrica das taxas a termo. O bootstrapping recupera a curva à vista a partir de títulos com cupom, e modelos paramétricos (Nelson-Siegel, Svensson) a suavizam. A forma da curva combina expectativas e prêmio de prazo, que varia no tempo, o que rejeita a hipótese pura das expectativas. Três fatores (nível, inclinação, curvatura) resumem seus movimentos, e as key rate durations estendem a duration. No Brasil, o DI futuro ancora a curva prefixada, e o par prefixado e IPCA+ dá a inflação implícita.
]

#exercicios[
  + Dadas $s_1 = "12%"$, $s_2 = "13%"$ e $s_3 = "13,5%"$, calcule as taxas a termo $f_("1,2")$ e $f_("2,3")$ e o preço de um zero cupom de 3 anos de face R\$ 1.000.
  + Mostre que, com curva à vista crescente, as taxas a termo estão acima das taxas à vista.
  + Com taxas de títulos ao par de 8% (1 ano) e 9% (2 anos), obtenha $d_1$, $d_2$ e as taxas à vista.
  + Para $beta_0 = "10%"$, $beta_1 = -"2%"$, $beta_2 = 0$ e $lambda = "1,5"$ ano, calcule $y(0)$ e $y(infinity)$ e interprete.
  + Explique por que, sob a hipótese pura das expectativas, uma curva invertida prevê queda dos juros, e por que a evidência empírica contraria o uso mecânico dessa regra.
  + Calcule o PU de um DI1 de 189 dias úteis a 13,2% a.a., e a taxa a termo entre um contrato de 63 du a 13,0% e outro de 252 du a 13,6%.
  + O que são key rate durations e por que a duration simples não basta para uma carteira de títulos com prazos de 2 e 10 anos?
  + Se a curva de juros não mudar, qual o retorno de um ano ao comprar um zero de 3 anos com $s_3 = "11,5%"$ e $s_2 = "11,0%"$? Compare com a taxa a termo $f_("2,3")$.
]

== Capítulo 7 --- Risco de crédito e crédito privado

=== 7.1 Componentes da perda esperada

O risco de crédito é o risco de que o emissor não honre o pagamento. A perda esperada decompõe-se em três parâmetros:
$ "PE" = "PD" times "LGD" times "EAD", $
em que PD é a probabilidade de inadimplência no horizonte, LGD a perda dado o inadimplemento (1 menos a taxa de recuperação) e EAD a exposição no momento do inadimplemento.

#exemplo("perda esperada")[
  Debênture de R\$ 1.000.000, PD de 2% ao ano e recuperação de 40% (LGD = 60%): $"PE" = "0,02" times "0,60" times 1.000.000 = $ R\$ 12.000 por ano, ou 1,2% da exposição.
]

=== 7.2 Spread de crédito

O #strong[spread de crédito] é a diferença entre a taxa de um título com risco de crédito e a de um título livre de risco de mesmo prazo. Em uma aproximação simples, com perda dada pela PD e LGD, o spread
pode ser lido como $s approx "PD" times "LGD" + "prêmio de risco e liquidez"$. A parcela de prêmio compensa a incerteza sobre a perda, a baixa liquidez e a correlação com ciclos de crise,
razão pela qual o spread observado costuma superar a perda esperada.

=== 7.3 Ratings e modelos

Agências de classificação de risco atribuem notas que sintetizam a capacidade de pagamento. O grau de investimento e o grau especulativo dividem as notas em dois blocos. Modelos
estruturais (Merton, 1974) tratam o capital próprio como uma opção de compra sobre os ativos da firma, o que conecta risco de crédito a opções; modelos de forma reduzida modelam o
inadimplemento como evento de intensidade estocástica.

=== 7.4 Crédito privado no Brasil

Entre os instrumentos mais usados estão CDB, LC, debêntures, CRI e CRA, além de LCI e LCA. A emissão de debêntures é regulada pela CVM e acompanhada pelo agente fiduciário.
O #strong[Fundo Garantidor de Créditos (FGC)] cobre depósitos e alguns títulos bancários dentro de limites por CPF e por instituição, e #strong[não] cobre debêntures, CRI, CRA, ações nem fundos.
Verifique o limite vigente na página do FGC.

#atencao[
  Spreads altos não são "retorno extra grátis": refletem risco de crédito, baixa liquidez, estruturas complexas e risco de concentração. A diversificação em crédito privado é especialmente importante porque a distribuição
  de perdas tem cauda longa: muitos ganhos pequenos e poucas perdas grandes.
]

#resumo[
  A perda esperada é PD × LGD × EAD. O spread compensa perda esperada e prêmios de risco e liquidez. O FGC protege somente determinados produtos bancários e não substitui análise de crédito.
]

#exercicios[
  + Um título tem PD de 3% ao ano e recuperação de 50%. Qual a perda esperada anual por real investido?
  + Explique, usando a analogia de Merton, por que o capital próprio é uma opção de compra.
  + Por que o spread de crédito observado tende a exceder a perda esperada?
]
