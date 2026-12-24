#import "estilo.typ": *

= Parte II --- Valor no Tempo e Renda Fixa

== Capítulo 4 --- Valor do dinheiro no tempo e taxas de juros
#objetivos[
  - Converter taxas entre bases (efetiva, nominal, contínua, 252 dias úteis).
  - Calcular anuidades, perpetuidades e planos de amortização (Price e SAC).
  - Avaliar projetos por VPL e TIR, reconhecendo as armadilhas da TIR.
]


=== 4.1 Por que o dinheiro tem valor no tempo

Um real hoje vale mais que um real amanhã por três razões: (i) #strong[preferência temporal] (os agentes preferem consumir cedo), (ii) #strong[risco] (o fluxo futuro é incerto) e (iii) #strong[inflação] (o poder de compra se erode). O juro é o preço desse tempo. O princípio central de toda a matemática financeira é que só se somam, comparam e subtraem valores #emph[na mesma data]: para comparar fluxos em datas distintas, leva-se cada um à mesma data por capitalização (para a frente) ou desconto (para trás), a uma taxa que reflita o risco do fluxo.

=== 4.2 Capitalização simples e composta

Na capitalização #strong[simples], os juros incidem sempre sobre o capital inicial: $"VF" = "VP" (1 + i n)$. Na #strong[composta], incidem sobre o saldo acumulado: $"VF" = "VP" (1 + i)^n$. Para $n < 1$ período, os juros simples superam os compostos; para $n > 1$, ocorre o inverso, e a diferença cresce rapidamente. A capitalização composta é o padrão do mercado financeiro (renda fixa, fundos, derivativos), e a simples aparece em convenções específicas (como contas de curto prazo e alguns descontos).

#strong[Desconto.] Há dois conceitos de desconto de um título de valor nominal $N$ com $n$ períodos para vencer:

- *Desconto racional (por dentro)*: o valor presente, $V = N / (1 + i)^n$ (composto) ou $V = N / (1 + i n)$ (simples).
- *Desconto comercial ou bancário (por fora)*: aplica a taxa de desconto $d$ sobre o valor nominal, $D = N d n$, e $V = N (1 - d n)$.

#exemplo("desconto de uma duplicata")[
  Duplicata de R\$ 10.000 vencendo em 3 meses, descontada à taxa de desconto comercial de 2% ao mês. $D = 10.000 times "0,02" times 3 = $ R\$ 600; o banco paga $V = $ R\$ 9.400. A taxa #emph[efetiva] de juros dessa operação é $(10.000 / 9.400)^(1/3) - 1 = "2,08%"$ ao mês, maior que os 2% anunciados, porque o desconto incide sobre o valor de face e não sobre o valor efetivamente recebido. Esse é o motivo pelo qual operações de desconto devem ser sempre comparadas por sua taxa efetiva.
]

=== 4.3 Equivalência de taxas

Taxas efetivas em períodos distintos são #strong[equivalentes] quando geram o mesmo fator de capitalização. Se $i_a$ é a taxa anual e $i_m$ a mensal,
$ (1 + i_a) = (1 + i_m)^12 quad arrow.r.double quad i_m = (1 + i_a)^(1/12) - 1. $
Taxas #emph[proporcionais] (como 12% ao ano = 1% ao mês) não são equivalentes em regime composto. Taxas #strong[nominais] (por exemplo, "12% ao ano capitalizados mensalmente") são taxas anunciadas em um período e capitalizadas em outro; a taxa efetiva correspondente é $(1 + "0,12" / 12)^12 - 1 = "12,68%"$. A comparação entre produtos exige sempre converter para a #emph[taxa efetiva] na mesma base.

#strong[Taxa contínua.] A capitalização contínua à taxa $r$ gera $"VF" = "VP" e^(r n)$. A taxa contínua equivalente a uma efetiva $i$ é $r = ln(1 + i)$. Retornos contínuos somam-se no tempo, e isso simplifica modelos de tempo contínuo (Capítulo 14).

#strong[Base de contagem.] No mercado brasileiro de renda fixa, a convenção é de #strong[dias úteis], com base de 252 dias por ano: o fator de capitalização de uma taxa anual $i$ por $d$ dias úteis é $(1 + i)^(d slash 252)$. As taxas de CDI e do DI futuro seguem essa convenção, e a de crédito ao consumidor e muitos contratos bancários usam dias corridos (base de 360 ou 365). Planilhas, por padrão, usam 365 dias corridos nas funções de TIR para fluxos com datas (XIRR); aplicar essa função a fluxos em base de dias úteis gera diferenças pequenas, mas sistemáticas.

#exemplo("CDI em fatores diários e mensais")[
  Com CDI de 14,65% ao ano: o fator diário é $"1,1465"^(1/252) - 1 = "0,0543%"$ ao dia útil; em um mês com 21 dias úteis, o rendimento é $"1,1465"^(21/252) - 1 = "1,146%"$. Um mês com 22 dias úteis rende mais que um com 20. Já a taxa mensal "mensalizada" pela raiz 12, $"1,1465"^(1/12) - 1 = "1,146%"$, só é igual quando o mês tem 21 dias úteis.
]

#strong[Taxa real, nominal e aparente.] A taxa #emph[aparente] (nominal) incorpora a inflação; a taxa #emph[real] a exclui, pela relação de Fisher (Capítulo 3). Um erro frequente é comparar uma taxa real com uma aparente, ou descontar fluxos reais a uma taxa nominal.

#strong[Custo efetivo total.] O custo de um empréstimo inclui, além dos juros, tarifas, seguros e impostos (como o IOF). O #strong[Custo Efetivo Total] (CET) é a taxa que iguala o valor líquido recebido ao valor presente das prestações, e é a medida adequada para comparar ofertas de crédito.

=== 4.4 Valor presente de séries: anuidades e perpetuidades

Uma série de $n$ pagamentos iguais $C$ ao fim de cada período (#emph[postecipada]) tem valor presente
$ "VP" = C sum_(t=1)^n 1 / (1 + i)^t = C (1 - (1 + i)^(-n)) / i. $
Se os pagamentos ocorrem no início de cada período (#emph[antecipada]), o valor presente é multiplicado por $(1 + i)$. Para $n arrow.r infinity$ obtém-se a #strong[perpetuidade] $"VP" = C / i$, e, se os fluxos crescem à taxa $g < i$,
$ "VP" = C_1 / (i - g) quad "(perpetuidade crescente)", quad "VP" = C_1 / (i - g) [1 - ((1 + g) / (1 + i))^n] quad "(anuidade crescente)". $
Para um fluxo de $n$ pagamentos, o valor futuro é $"VF" = C ((1 + i)^n - 1) / i$. Essas fórmulas sustentam a avaliação de financiamentos, de títulos com cupons e, no caso crescente, da avaliação de ações pelo modelo de Gordon (Capítulo 12).

#exemplo("prestação de um financiamento")[
  Valor presente de uma anuidade de R\$ 500 por mês, durante 24 meses, a 1% ao mês: $500 times (1 - "1,01"^(-24)) / "0,01" = $ R\$ 10.621,69. Inversamente, uma dívida de R\$ 20.000 em 24 prestações mensais a 1,5% ao mês exige prestação de $20.000 times "0,015" / (1 - "1,015"^(-24)) = $ R\$ 998,48.
]

=== 4.5 Sistemas de amortização

Em um empréstimo, cada prestação é a soma de #strong[juros] sobre o saldo devedor e #strong[amortização] do principal. Os dois sistemas mais usados são:

- *Sistema Price (ou francês)*: prestações #emph[iguais]\; os juros são decrescentes e a amortização, crescente. A prestação é $"PMT" = P i / (1 - (1 + i)^(-n))$.
- *Sistema de Amortização Constante (SAC)*: amortização constante, $P / n$; prestações #emph[decrescentes], pois os juros diminuem com o saldo.

#exemplo("Price versus SAC")[
  Empréstimo de R\$ 100.000 em 3 prestações anuais a 10% ao ano. #strong[Price]: $"PMT" = 100.000 times "0,10" / (1 - "1,10"^(-3)) = $ R\$ 40.211,48; juros de R\$ 10.000,00; 6.978,85 e 3.655,59; amortizações de R\$ 30.211,48; 33.232,63 e 36.555,89; juros totais R\$ 20.634,44. #strong[SAC]: amortização de R\$ 33.333,33; prestações de R\$ 43.333,33; 40.000,00 e 36.666,67; juros totais de R\$ 20.000,00.

  O SAC tem prestação inicial maior, mas paga menos juros no total, porque amortiza o saldo mais rápido. O Price tem prestação inicial menor, e por isso exige menor renda para a contratação, mas o saldo devedor cai mais devagar nos primeiros períodos.
]

O #strong[saldo devedor] após $k$ prestações, no Price, é o valor presente das prestações restantes: $S_k = "PMT" times (1 - (1 + i)^(-(n - k))) / i$. Em financiamentos imobiliários no Brasil, SAC e Price são ambos usados, e o contratante deve avaliar a capacidade de pagamento inicial e o custo total.

#fig("fig04_price_sac", [Prestações e composição em juros e amortização nos sistemas Price e SAC (empréstimo de R\$ 100.000, 3 anos, 10% a.a.).])

=== 4.6 Avaliação de investimentos: VPL, TIR e suas armadilhas

#strong[Valor presente líquido (VPL).] Para um projeto com fluxos $C_0, C_1, dots, C_n$ e taxa de desconto $r$ (o custo de oportunidade do capital, ajustado ao risco; Capítulo 12), $"VPL" = sum_(t=0)^n C_t / (1 + r)^t$. A regra de decisão é aceitar projetos de VPL positivo: o VPL mede, em unidades monetárias de hoje, a riqueza criada. É aditivo (o VPL de um conjunto de projetos independentes é a soma dos VPLs) e usa todos os fluxos, o que não vale para métodos alternativos.

#strong[Taxa interna de retorno (TIR).] É a taxa $y$ que anula o VPL. Aceita-se o projeto se $y$ supera o custo de capital. Problemas bem conhecidos:

- *Múltiplas TIRs*: fluxos com mais de uma troca de sinal podem ter várias raízes. O fluxo $(-100, +230, -132)$ tem VPL nulo em 10% e em 20%.
- *Premissa de reinvestimento*: a TIR supõe que os fluxos intermediários são reinvestidos à própria TIR, o que é irrealista para TIRs altas.
- *Projetos mutuamente exclusivos*: a TIR pode ordenar mal, por ignorar a escala e o tempo.
- *Fluxos não convencionais*: financiamentos (entrada primeiro) invertem a regra.

#exemplo("conflito entre VPL e TIR")[
  Projeto A: fluxos $(-100, 20, 50, 80)$; projeto B: $(-100, 70, 40, 30)$. TIR de A: 18,8%; de B: 22,6%. B é melhor por TIR, mas com taxa de desconto de 8%, $"VPL"_A = "24,89"$ e $"VPL"_B = "22,92"$: A é melhor. As curvas de VPL se cruzam em 10,5% (a taxa de Fisher): abaixo dela, A é preferível; acima, B (a 15%, $"VPL"_A = "7,80"$ e $"VPL"_B = "10,84"$). B devolve o dinheiro mais cedo, o que é mais valioso quando a taxa de desconto é alta. Para projetos exclusivos, vale o VPL.
]

#strong[TIR modificada (MTIR).] Corrige o problema de reinvestimento: leva os fluxos positivos ao final à taxa de reinvestimento e desconta os negativos à taxa de financiamento. A MTIR é única e mais realista. #strong[#emph[Payback]] (prazo de recuperação do investimento) é simples, mas ignora fluxos após o prazo e, na versão simples, o valor do tempo; deve ser usado só como medida de risco ou de liquidez. O #strong[índice de lucratividade] ($"VP dos fluxos futuros" / "investimento"$) é útil quando há racionamento de capital.

#strong[Projetos com vidas diferentes.] O VPL só é comparável quando os horizontes coincidem. Usa-se o custo anual equivalente (CAE), que transforma o valor presente dos custos em uma anuidade.

#exemplo("custo anual equivalente")[
  Máquina A: custo de 100, vida de 2 anos, custo operacional de 20 ao ano; máquina B: custo de 150, vida de 4 anos, custo operacional de 10 ao ano. Taxa de 10%. Valor presente dos custos: A $= 100 + 20 times "1,7355" = "134,71"$; B $= 150 + 10 times "3,1699" = "181,70"$. CAE de A $= "134,71" / "1,7355" = "77,62"$; de B $= "181,70" / "3,1699" = "57,32"$. A máquina B é mais barata por ano, embora seu custo total seja maior.
]

#strong[Consistência com inflação e imposto.] Fluxos nominais descontam-se a taxas nominais; fluxos reais, a taxas reais. O imposto sobre a renda reduz os fluxos, e a depreciação gera escudo fiscal; o VPL deve ser calculado depois do imposto, e o custo de capital também (Capítulo 12).

#fig("fig05_vpl", [Perfis de VPL dos projetos A e B. As curvas se cruzam na taxa de Fisher, de 10,5%: abaixo dela, a TIR ordena os projetos de forma oposta ao VPL.])

=== 4.7 Desconto e comportamento

O desconto exponencial, em que o fator por período é constante, implica #emph[consistência temporal]: quem prefere R\$ 110 em 31 dias a R\$ 100 em 30 dias também prefere R\$ 110 amanhã a R\$ 100 hoje. A evidência comportamental mostra #strong[desconto hiperbólico]: as pessoas descontam muito o futuro imediato e pouco o futuro distante (Laibson, 1997, com o modelo $beta$-$delta$), de modo que preferem R\$ 110 em 31 dias a R\$ 100 em 30, mas preferem R\$ 100 hoje a R\$ 110 amanhã. Isso explica a procrastinação da poupança, o uso excessivo de crédito caro de curto prazo e a utilidade de mecanismos de compromisso (como a poupança automática e a previdência), que se alinham com o interesse de longo prazo do poupador (Capítulos 11 e 17).

#resumo[
  O dinheiro tem valor no tempo por preferência temporal, risco e inflação, e só se comparam valores na mesma data. Em regime composto, taxas equivalentes (e não proporcionais) é que se comparam; o desconto por fora oculta uma taxa efetiva maior. A base de 252 dias úteis rege a renda fixa brasileira. Anuidades e perpetuidades sustentam financiamentos e avaliações; Price e SAC distribuem juros e amortização de formas distintas, com custo total menor no SAC. O VPL é a regra de decisão consistente; a TIR pode ter múltiplas raízes, supõe reinvestimento à própria taxa e pode ordenar mal projetos exclusivos. O desconto hiperbólico explica comportamentos inconsistentes.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Comparar taxas em bases diferentes (nominal e efetiva; 252 e 365 dias; mensal e anual) sem convertê-las antes.
  - Multiplicar a taxa mensal por 12 em vez de compor.
  - Usar a TIR sem verificar fluxos não convencionais e a hipótese implícita de reinvestimento à própria TIR.
]

#exercicios[
  + Converta 18% a.a. em taxa mensal equivalente e em taxa contínua.
  + Calcule a taxa efetiva anual de uma taxa nominal de 24% ao ano capitalizada mensalmente.
  + Uma duplicata de R\$ 20.000 vence em 90 dias e é descontada por fora à taxa de 3% ao mês. Calcule o valor recebido e a taxa efetiva mensal.
  + Um título paga R\$ 1.000 em 2 anos e custa R\$ 800 hoje. Calcule a TIR anual.
  + Calcule o valor presente de uma anuidade de R\$ 300 por mês durante 36 meses a 0,8% ao mês e a prestação de um empréstimo de R\$ 50.000 em 48 meses a 1,2% ao mês.
  + Um empréstimo de R\$ 60.000 é pago em 3 prestações anuais a 12% ao ano pelo Price e pelo SAC. Calcule a primeira prestação em cada sistema e os juros totais.
  + Calcule o valor presente de uma perpetuidade de R\$ 2.000 anuais a 8% e de uma perpetuidade crescente com primeiro fluxo de R\$ 2.000, $g = "3%"$ e $i = "8%"$.
  + Projeto com fluxos $(-1.000, 400, 400, 400)$ e taxa de 10%: calcule o VPL e a TIR aproximada. O projeto deve ser aceito?
  + Mostre que o fluxo $(-100, 230, -132)$ tem VPL nulo em 10% e em 20% e explique por que a TIR não é um critério confiável nesse caso.
  + Explique por que um desconto comercial de 3% ao mês equivale a uma taxa efetiva superior a 3% ao mês.
]

== Capítulo 5 --- Precificação de títulos, duration e convexidade
#objetivos[
  - Precificar títulos e interpretar duration, DV01 e convexidade.
  - Aplicar a imunização de Redington e conhecer suas limitações.
  - Precificar os títulos públicos federais brasileiros (LTN, NTN-F, NTN-B, LFT).
]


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

#strong[Duration efetiva.] Quando os fluxos dependem das taxas (títulos com opção de resgate antecipado, pré-pagamento de recebíveis), a fórmula acima não vale. Usa-se a #emph[duration efetiva], estimada por reavaliar o título após pequenos choques para cima e para baixo: $D_"ef" = (P_- - P_+) / (2 P_0 Delta y)$. Para títulos que o emissor pode resgatar antecipadamente (#emph[callable]), a convexidade pode ficar #emph[negativa] à medida que os juros caem: o resgate provável limita a alta do preço. Já a opção de venda de volta ao emissor (#emph[putable]) pertence ao investidor, limita a queda e aumenta a convexidade.

#fig("fig06_preco_yield", [Preço do título de 3 anos com cupom de 10% em função do yield. A reta tangente em 12% é a aproximação por duration; a curva tracejada inclui a convexidade.])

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

#fig("fig07_imunizacao", [Excedente (ativo menos passivo) da carteira imunizada do exemplo após um choque paralelo do yield: nulo no yield inicial e positivo nos demais.])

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

#strong[Sensibilidade a fatores.] A LTN e a NTN-F são sensíveis à taxa prefixada; a NTN-B, à taxa real; o #emph[spread] entre ambas (a #emph[inflação implícita]) mede a inflação que torna indiferente aplicar em um ou no outro:
$ (1 + "taxa prefixada") = (1 + "taxa real")(1 + "inflação implícita"). $
Com prefixado de 13% e taxa real de 6,5%, a inflação implícita é $"1,13" / "1,065" - 1 = "6,10%"$ ao ano. Já a LFT tem duration próxima de zero na prática, pois o VNA se ajusta diariamente à taxa curta.

#atencao[
  O investidor que carrega o título até o vencimento recebe a taxa contratada, mas o valor de mercado no meio do caminho oscila com a taxa; quem vende antes realiza a marcação a mercado. A duration mede essa exposição, e a comparação de títulos de prazos diferentes deve ser feita sobre risco ajustado, não só sobre a taxa.
]

#resumo[
  O preço de um título é o valor presente de seus fluxos. As propriedades de Malkiel descrevem a relação preço-#emph[yield]. A duration de Macaulay é o prazo médio ponderado e, ajustada por $(1 + y)$, é a semielasticidade do preço; o DV01 a converte em unidades monetárias. A convexidade corrige a aproximação linear e é desejável. Redington demonstra que a imunização exige valor igual, duration igual e convexidade maior no ativo, mas só vale para choques paralelos. Os títulos públicos brasileiros (LTN, NTN-F, NTN-B, LFT) diferem no risco de taxa prefixada, taxa real e Selic.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Usar a duration como medida exata para grandes choques: ela é uma aproximação linear, e a convexidade corrige o erro de segunda ordem.
  - Interpretar o yield to maturity como retorno garantido: ele supõe reinvestimento à mesma taxa e manutenção até o vencimento.
  - Confundir o valor na curva com o valor de mercado: a marcação a mercado muda o resultado antes do vencimento.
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
#objetivos[
  - Relacionar taxas à vista, a termo e de título ao par, e extrair a curva por bootstrapping.
  - Descrever as teorias da estrutura a termo e o modelo de Nelson-Siegel.
  - Usar o DI futuro, a inflação implícita, o carry e o roll-down.
]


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
- $beta_1$: a #strong[inclinação]\; $y(0) = beta_0 + beta_1$ é a taxa de curto prazo. Com $beta_1 < 0$, a curva é crescente.
- $beta_2$: a #strong[curvatura], que gera uma corcova ou um vale em prazos intermediários.
- $lambda$: determina o prazo em que a curvatura é máxima.

#exemplo("curva de Nelson-Siegel")[
  $beta_0 = "12%"$, $beta_1 = -"3%"$, $beta_2 = "2%"$ e $lambda = 2$ anos produzem:

  #table(
    columns: (auto, auto, auto, auto, auto, auto, auto),
    table.header([Prazo $tau$ (anos)], [0,25], [1], [2], [5], [10], [30]),
    [Taxa $y(tau)$], [9,29%], [10,00%], [10,63%], [11,47%], [11,79%], [11,93%],
  )

  A taxa parte de 9% (curto prazo, $beta_0 + beta_1$) e converge a 12% (longo prazo, $beta_0$). O modelo de Svensson (1994) acrescenta um quarto termo de curvatura para ajustar duas corcovas, e é usado por vários bancos centrais.
]

#fig("fig08_curvas", [Esquerda: taxas à vista, a termo e de título ao par da curva hipotética do exemplo. Direita: curva de Nelson-Siegel (β₀ = 12%, β₁ = −3%, β₂ = 2%, λ = 2) e seus componentes.])

=== 6.4 O que determina a forma da curva

Seja $r_t$ a taxa de curto prazo. Uma decomposição geral da taxa à vista de prazo $n$ é
$ s_n = 1 / n sum_(k=0)^(n-1) bb(E)[r_k] + theta_n, $
isto é, a média das taxas curtas esperadas mais um #strong[prêmio de prazo] $theta_n$. As teorias diferem no tratamento de $theta_n$.

#table(
  columns: (1fr, 2fr, 1.6fr),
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

#strong[Curva de juros real e inflação implícita.] A curva dos títulos IPCA+ (taxa real por prazo) e a curva prefixada determinam, via equação de Fisher, a inflação implícita para cada prazo (Capítulo 5). A inflação implícita inclui também um prêmio de risco de inflação e de liquidez, e por isso não é uma previsão pura. A Anbima divulga curvas diárias prefixada, IPCA e de #emph[breakeven]\; consulte a metodologia vigente.

#atencao[
  Uma taxa a termo não é uma previsão do que a taxa será. É uma taxa #emph[implícita] em preços de hoje e inclui o prêmio de prazo. Tratar a taxa a termo como previsão puramente de política monetária ignora a evidência de que $theta_n$ varia no tempo.
]

#resumo[
  Fatores de desconto, taxas à vista e taxas a termo descrevem a mesma curva e se relacionam por não arbitragem; a taxa à vista é a média geométrica das taxas a termo. O bootstrapping recupera a curva à vista a partir de títulos com cupom, e modelos paramétricos (Nelson-Siegel, Svensson) a suavizam. A forma da curva combina expectativas e prêmio de prazo, que varia no tempo, o que rejeita a hipótese pura das expectativas. Três fatores (nível, inclinação, curvatura) resumem seus movimentos, e as key rate durations estendem a duration. No Brasil, o DI futuro ancora a curva prefixada, e o par prefixado e IPCA+ dá a inflação implícita.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Ler a taxa a termo como previsão da taxa futura: ela contém também prêmio de prazo.
  - Descontar fluxos de um título com o yield de outro de cupom diferente: o preço correto vem da curva à vista.
  - Interpolar ou extrapolar a curva sem verificar a ausência de arbitragem entre os vértices.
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
#objetivos[
  - Decompor perdas de crédito em esperada e inesperada e aplicar o modelo de Vasicek.
  - Estimar probabilidades de inadimplência (migração, intensidade, Altman, Merton) e relacioná-las a spreads.
  - Analisar instrumentos de crédito privado, garantias, subordinação e FGC.
]


#atencao[
  #strong[Data de referência.] Os fatos sobre o mercado de crédito privado brasileiro (volumes, spreads, regras do FGC) refletem fontes secundárias consultadas em dezembro de 2026 e mudam com rapidez. Os modelos e a lógica do capítulo são o conteúdo durável; confirme os dados e as normas nas fontes oficiais.
]

=== 7.1 Componentes do risco de crédito

O risco de crédito é o risco de perda por inadimplência da contraparte ou por deterioração de sua qualidade de crédito. Em um instrumento de dívida, a perda #emph[esperada] decompõe-se em
$ "PE" = "PD" times "LGD" times "EAD", $
em que:

- $"PD"$ é a #strong[probabilidade de inadimplência] no horizonte (em geral, um ano);
- $"LGD"$ é a #strong[perda dado o inadimplemento] ($1 - R$, em que $R$ é a taxa de recuperação);
- $"EAD"$ é a #strong[exposição no momento do inadimplemento] (para derivativos e linhas de crédito, é incerta e depende de uso e de valor de mercado).

Há ainda o #strong[prazo] (maturidade), pois a probabilidade acumulada cresce com ele. A inadimplência é definida por um critério objetivo: em bancos, atraso superior a 90 dias; em títulos, falha no pagamento de principal ou juros (ou, ainda, reestruturação, recuperação judicial ou falência).

#exemplo("perda esperada")[
  Debênture de R\$ 1.000.000, PD de 2% ao ano e recuperação de 40% (LGD de 60%): $"PE" = "0,02" times "0,60" times "1.000.000" = $ R\$ 12.000 por ano, ou 1,2% da exposição.
]

#strong[Perda esperada e inesperada.] A perda esperada é um custo previsível e deve ser coberta por #emph[provisões] e #emph[preços] (spreads). A #strong[perda inesperada] (UL) é a variabilidade em torno da esperada, e o #strong[capital econômico] é o colchão para cobrir perdas extremas, a um nível de confiança elevado. Em carteiras de crédito, a distribuição de perdas é #emph[assimétrica] e de #emph[cauda longa]: muitos anos de perdas pequenas, e poucos de perdas severas, quando os defaults se concentram porque dependem de um fator comum (o ciclo econômico).

=== 7.2 Correlação, concentração e a carteira de crédito

#strong[Correlação de inadimplência.] Sob independência, a probabilidade de que dois devedores quebrem juntos é $"PD"_1 "PD"_2$. Com correlação de inadimplência $rho_D$, a probabilidade conjunta é
$ P(D_1 inter D_2) = "PD"_1 "PD"_2 + rho_D sqrt("PD"_1 (1 - "PD"_1) "PD"_2 (1 - "PD"_2)). $
Para dois devedores com PD de 2% e $rho_D = "0,1"$, a probabilidade conjunta é $"0,0004" + "0,1" times "0,02" times "0,98" = "0,00236"$: 5,9 vezes a probabilidade sob independência. Pequenas correlações são suficientes para multiplicar a probabilidade de perdas simultâneas.

#strong[O modelo de fator único (Vasicek).] Cada devedor tem um valor de ativos $A_i = sqrt(rho) Z + sqrt(1 - rho) epsilon_i$, em que $Z$ é um fator sistêmico comum e $epsilon_i$, o risco específico. O devedor quebra se $A_i$ cai abaixo do limiar $N^(-1)("PD")$. Condicional a $Z$, a probabilidade de inadimplência é
$ "PD"(Z) = N((N^(-1)("PD") - sqrt(rho) Z) / sqrt(1 - rho)). $
Em uma carteira muito granular, a taxa de inadimplência da carteira converge para $"PD"(Z)$, e a taxa no cenário em que $Z$ está no seu percentil $q$ mais adverso é
$ "WCDR" = N((N^(-1)("PD") + sqrt(rho) N^(-1)(q)) / sqrt(1 - rho)). $
Esta é a base do requisito de capital do #emph[Internal Ratings-Based] de Basileia: o capital é $K = "LGD" times ("WCDR" - "PD")$ (a perda inesperada, descontada a esperada, em um cenário de 99,9%).

#exemplo("perda inesperada versus esperada")[
  $"PD" = "2%"$, $rho = "0,15"$ e $"LGD" = "60%"$. Para $q = "99,9%"$, $N^(-1)(q) = "3,09"$ e $N^(-1)("PD") = -"2,05"$: $"WCDR" = N((-"2,05" + "0,387" times "3,09") / "0,922") = N(-"0,929") = "17,6%"$. A perda esperada é $"2%" times "60%" = "1,2%"$ da carteira; no cenário de 99,9%, a taxa de inadimplência salta de 2% para 17,6%, e o capital exigido é $"0,60" times ("17,6%" - "2%") = "9,4%"$: cerca de oito vezes a perda esperada. A causa é a correlação: sem ela, a taxa de inadimplência da carteira ficaria próxima de 2%.
]

#strong[Concentração.] Mesmo com muitos devedores, a concentração em um setor, emissor ou região eleva a probabilidade de perdas simultâneas. Para uma carteira de 20 emissores, cada um com PD de 2% e independentes, a probabilidade de três ou mais defaults é 0,7%; com correlação positiva, ela é maior. Limites por emissor, setor e garantidor, e testes de estresse com defaults simultâneos, são ferramentas essenciais.

#fig("fig09_vasicek", [Distribuição da taxa de inadimplência de uma carteira granular (modelo de Vasicek, PD = 2%, ρ = 0,15). A taxa no percentil de 99,9% (17,6%) supera muito a perda esperada (2%).])

=== 7.3 Medição da probabilidade de inadimplência

#strong[Históricos e ratings.] Agências de classificação de risco atribuem notas que sintetizam a capacidade de pagamento; elas se dividem em #emph[grau de investimento] e #emph[grau especulativo]. Tabelas de #emph[migração] fornecem a probabilidade de passagem entre classes em um ano, e, como cadeia de Markov, permitem calcular PDs acumuladas.

#exemplo("matriz de migração")[
  Três estados: A (bom), B (frágil) e D (inadimplente, absorvente). Em um ano: de A, 95% ficam em A, 4% vão a B e 1% a D; de B, 5% vão a A, 85% ficam em B e 10% vão a D. A PD de dois anos para A é $"0,95" times "0,01" + "0,04" times "0,10" + "0,01" times 1 = "2,35%"$; para B, $"0,05" times "0,01" + "0,85" times "0,10" + "0,10" = "18,55%"$. Em cinco anos, as PDs acumuladas são 7,8% (A) e 37,7% (B). A PD acumulada cresce com o prazo, e o risco de uma empresa frágil acumula-se rapidamente.
]

#strong[Intensidade de inadimplência.] No modelo de #strong[forma reduzida], o default é o primeiro salto de um processo de Poisson de intensidade $lambda$ (taxa instantânea de default): a probabilidade de sobreviver até $t$ é $e^(-lambda t)$, e a PD acumulada, $1 - e^(-lambda t)$. Para PD anual de 2%, $lambda = -ln("0,98") = "2,02%"$ e a PD em 5 anos é $1 - "0,98"^5 = "9,6%"$.

#strong[Modelos de escore.] O #strong[Z-score de Altman] (1968) combina razões contábeis: $Z = "1,2" X_1 + "1,4" X_2 + "3,3" X_3 + "0,6" X_4 + "1,0" X_5$, com $X_1$ = capital de giro/ativo, $X_2$ = lucros retidos/ativo, $X_3$ = EBIT/ativo, $X_4$ = valor de mercado do patrimônio/passivo e $X_5$ = vendas/ativo. Para empresas industriais abertas, $Z > "2,99"$ indica zona segura e $Z < "1,81"$, zona de risco. Com $X = ("0,15"; "0,20"; "0,10"; "0,80"; "1,10")$, $Z = "0,18" + "0,28" + "0,33" + "0,48" + "1,10" = "2,37"$: zona cinzenta. Os coeficientes foram estimados para um conjunto de empresas americanas e devem ser usados com cautela em outros contextos.

#strong[O modelo de Merton.] O capital próprio é uma call sobre os ativos da firma (Capítulo 14). A #strong[distância ao default] é
$ "DD" = (ln(V / D) + (mu - sigma_V^2 / 2) T) / (sigma_V sqrt(T)), $
e a PD no mundo real é $N(-"DD")$. Com $V = 100$, $D = 80$, $sigma_V = "25%"$, $mu = "10%"$ e $T = 1$: $"DD" = "1,17"$ e a $"PD" = N(-"1,17") = "12,1%"$. Sob a medida neutra ao risco, com taxa livre de risco de 5% no lugar de $mu$, a probabilidade é $N(-d_2) = "16,7%"$ (Capítulo 14), maior que a real: ela embute o prêmio de risco.

=== 7.4 Precificação de dívida arriscada e spreads

#strong[Precificação com PD e recuperação.] Considere um título zero cupom de 1 ano e face 100, com juro livre de risco de 10%, PD de 4% e recuperação de 50% da face. O fluxo esperado (sob neutralidade ao risco) é $"0,96" times 100 + "0,04" times 50 = 98$, e o preço é $98 / "1,10" = "89,09"$. O #emph[yield] é $100 / "89,09" - 1 = "12,24%"$, e o spread de crédito, 2,24 pontos percentuais, próximo de $"PD" times "LGD" = "2%"$. A pequena diferença decorre de a perda ser descontada, e não do prêmio.

#strong[O triângulo do crédito.] Em intervalos curtos, o spread de crédito aproxima-se de
$ s approx lambda (1 - R) quad arrow.r.double quad lambda approx s / (1 - R). $
Um spread de 300 pontos-base com recuperação de 40% implica $lambda = "3%" / "0,60" = "5%"$ ao ano, ou PD anual de $1 - e^(-"0,05") = "4,9%"$.

#strong[Spread observado versus perda esperada.] Na prática, os spreads de mercado excedem a perda esperada medida por dados históricos (o "quebra-cabeça do spread de crédito", Elton et al., 2001), pois compensam também: o prêmio pela correlação das perdas com crises (risco sistemático), o prêmio de liquidez, efeitos tributários e a incerteza sobre PD e LGD. Parte do spread é, assim, remuneração por risco que o investidor não pode diversificar.

#exemplo("precificando uma debênture com spread")[
  Uma debênture prefixada de 3 anos, face de R\$ 1.000, paga cupom anual de 12%. A curva livre de risco é plana em 10% ao ano, e o mercado exige spread de 250 pontos-base, de modo que o desconto é de 12,5%. O preço é $120 / "1,125" + 120 / "1,125"^2 + 1.120 / "1,125"^3 = "R$ 988,09"$. Sem risco de crédito (desconto a 10%), valeria R\$ 1.049,74: o risco de crédito custa R\$ 61,64, ou 5,9% do valor livre de risco. A duration modificada é de 2,39 anos, de modo que uma abertura do spread de 100 pontos-base (para 13,5%) reduz o preço em cerca de 2,4% (exato: de R\$ 988,09 para R\$ 964,88, queda de 2,35%). Com recuperação de 40%, o spread de 250 pontos-base implica intensidade de default $lambda = "2,5%" / "0,60" approx "4,2%"$ ao ano, isto é, PD anual de 4,1%. Se o histórico do setor indica PD de 1,5% e LGD de 60%, a perda esperada é de 0,9% ao ano, e os 1,6 ponto percentual restantes do spread remuneram risco sistemático, liquidez e incerteza sobre PD e LGD. O investidor de crédito privado deve comparar o spread com a perda esperada e perguntar se a diferença compensa o risco que não pode diversificar.
]

#strong[Derivativos de crédito.] No #strong[#emph[credit default swap]] (CDS), o comprador de proteção paga um prêmio periódico (o spread) e, em caso de default, recebe $(1 - R)$ vezes o nocional. Para um nocional de R\$ 10 milhões e spread de 250 pontos-base, o prêmio é R\$ 250.000 por ano; em caso de default com recuperação de 40%, a proteção paga R\$ 6.000.000. O CDS transfere o risco sem vender o título, e o CDS soberano é referência de risco-país. O mercado de CDS corporativo no Brasil é pequeno em comparação com o de títulos.

=== 7.5 Instrumentos de crédito privado no Brasil

#table(
  columns: (auto, 1fr, 1fr),
  table.header([Instrumento], [Características], [Pontos de atenção]),
  [CDB, LC, RDB], [Dívida de bancos; liquidez e prazos variados; cobertos pelo FGC dentro do limite.], [Risco do emissor; cobertura limitada; concentração por instituição.],
  [LCI, LCA], [Lastreados em créditos imobiliários e do agronegócio; emissão por bancos.], [Risco do banco emissor; prazos mínimos; cobertura do FGC.],
  [Debêntures], [Dívida de companhias abertas e fechadas; garantias e #emph[covenants] variados; incentivadas de infraestrutura.], [Risco de crédito direto; não coberta pelo FGC; liquidez secundária limitada.],
  [CRI, CRA], [Títulos lastreados em recebíveis imobiliários e do agronegócio, emitidos por securitizadoras, com patrimônio separado.], [Risco do devedor final e da estrutura; análise de lastro e de garantias.],
  [FIDC], [Fundo que compra direitos creditórios, com cotas sênior e subordinadas.], [Qualidade e diversificação dos recebíveis; subordinação; liquidez de cotas.],
  [Notas comerciais, CPR], [Instrumentos de crédito empresarial e agrícola.], [Risco de crédito direto; garantias.],
)

#strong[Estrutura de capital e subordinação.] Em securitizações e FIDC, as perdas são absorvidas em #emph[ordem]: primeiro pela cota subordinada, depois pela sênior. É o mecanismo de #emph[reforço de crédito]. Considere uma carteira de 100 financiada por cotas sênior de 80 e subordinada de 20. Se as perdas somam 12, a subordinada absorve todas (60% de sua cota) e a sênior nada perde. Se somam 30, a subordinada perde tudo (20) e a sênior perde 10 (12,5% de sua cota). A cota sênior é, portanto, uma posição de baixa probabilidade de perda e perda severa, porque se a subordinação é consumida, as perdas atingem integralmente a sênior; sua qualidade depende de subordinação adequada e de baixa correlação entre os recebíveis.

#strong[Garantias e cláusulas.] #emph[Garantias reais] (alienação fiduciária de imóveis e de ações, cessão fiduciária de recebíveis) e #emph[fidejussórias] (aval, fiança) aumentam a recuperação. #emph[Covenants] são obrigações contratuais, financeiras (por exemplo, dívida líquida sobre EBITDA abaixo de um limite, ou índice de cobertura do serviço da dívida acima de um mínimo) ou de conduta (restrições a dividendos, à venda de ativos ou a novo endividamento). Seu descumprimento pode causar #emph[vencimento antecipado]. O #emph[agente fiduciário] representa os debenturistas, e a #emph[assembleia de debenturistas] delibera sobre waivers e reestruturações.

#strong[Recuperação em caso de inadimplência.] A recuperação judicial (Lei 11.101/2005, com alterações da Lei 14.112/2020) é o processo pelo qual uma empresa em crise negocia um plano com seus credores sob supervisão judicial, com suspensão das execuções por prazo limitado. Na falência, a ordem de pagamento prioriza, nessa sequência, créditos trabalhistas (limitados a 150 salários mínimos por credor) e de acidentes de trabalho, créditos com garantia real (até o valor do bem), créditos tributários e, depois deles, os quirografários (sem garantia), classe que desde a Lei 14.112/2020 absorve também os antigos créditos com privilégio especial e geral (art. 83, § 6º); multas e créditos subordinados vêm em seguida, conforme o art. 83 da Lei 11.101/2005, na redação da Lei 14.112/2020. A posição do credor, portanto, depende #emph[da garantia e da classe] em que se enquadra, e a recuperação de credores sem garantia é historicamente baixa e lenta.

#strong[Fundo Garantidor de Créditos.] O FGC cobre, até R\$ 250 mil por CPF ou CNPJ e por instituição, com limite global de R\$ 1 milhão a cada quatro anos (limites vigentes na data de redação), depósitos e alguns títulos bancários (como CDB, LC, LCI, LCA e poupança). #strong[Não] cobre debêntures, CRI, CRA, ações, cotas de fundos nem títulos públicos. Em 2026, o CMN endureceu as regras de captação de bancos com a garantia do FGC, segundo as fontes consultadas. O FGC reduz a necessidade de o depositante avaliar o risco do banco até o limite, e, por isso, pode gerar #emph[risco moral]: o banco paga a taxa e capta recursos, e o investidor busca a taxa maior sem avaliar a solidez, razão pela qual a regra de captação é objeto de supervisão.

=== 7.6 O mercado de crédito privado: ciclos e riscos

Segundo as fontes consultadas, as emissões de debêntures atingiram valor recorde em 2025 (da ordem de R\$ 490 bilhões), com spreads comprimidos; no primeiro semestre de 2026 houve abertura de spreads, resgates em fundos de crédito e maior seletividade, seguida de nova compressão no segundo semestre. A inadimplência no sistema financeiro, que havia subido no fim de 2025 e começo de 2026, e um número elevado de recuperações judiciais foram apontados por gestoras como sinais de deterioração dos fundamentos, em contraste com spreads apertados. Esses dados ilustram princípios duradouros:

- *Ciclo de crédito*: em períodos de otimismo, os spreads comprimem, e as emissões crescem, inclusive com qualidade menor; a deterioração vem depois, quando a inadimplência sobe e a liquidez some.
- *Assimetria do retorno*: o investidor em crédito recebe um ganho limitado (cupom) em quase todos os cenários e perde muito em poucos: a distribuição tem #emph[assimetria negativa]. Um spread alto não é "retorno grátis".
- *Descasamento de liquidez em fundos*: fundos de crédito com cotização rápida e ativos pouco líquidos sofrem quando há resgates; o gestor vende o que é líquido primeiro, e os cotistas remanescentes herdam os ativos piores.
- *Marcação a mercado e preços de referência*: a baixa liquidez dificulta a marcação; preços "teóricos" de curvas de referência (como as da Anbima) podem diferir de preços executáveis.
- *Efeito de mudanças tributárias*: títulos isentos (Capítulo 20) têm spread muito sensível a mudanças legislativas.

#atencao[
  Spreads altos não são retorno extra sem custo: refletem risco de crédito, baixa liquidez, estruturas complexas e risco de concentração. A diversificação é especialmente importante, porque a distribuição de perdas tem cauda longa, e a análise de crédito (fluxo de caixa, alavancagem, garantias, #emph[covenants]) não pode ser substituída pela nota de uma agência.
]

=== 7.7 Provisionamento e informação

Bancos reconhecem perdas esperadas em suas demonstrações: o modelo de #strong[perda esperada de crédito] (IFRS 9) classifica ativos em estágios (1: sem aumento relevante de risco, com provisão de 12 meses; 2: aumento significativo, com provisão pela vida do ativo; 3: ativo em inadimplência) e antecipa o reconhecimento de perdas, em comparação com o modelo anterior de perda incorrida. No Brasil, a regulamentação do Conselho Monetário Nacional adaptou o modelo para as instituições financeiras (a Resolução CMN 4.966/2021, em vigor desde 1º de janeiro de 2025).

#strong[Agências de rating e suas limitações.] As notas são insumos úteis, mas têm limitações: conflito de interesses (o emissor paga pela nota), defasagem em relação ao mercado, e erros em produtos estruturados (como na crise de 2007--2009, quando títulos lastreados em hipotecas com nota máxima sofreram perdas severas). Mitigam-se com análise própria, uso de múltiplas fontes e leitura crítica dos pressupostos.

#resumo[
  A perda esperada é $"PD" times "LGD" times "EAD"$; a perda inesperada, que depende da correlação, determina o capital. O modelo de Vasicek mostra como pequenas correlações multiplicam as perdas no cenário adverso (a perda inesperada pode ser várias vezes a esperada). A PD estima-se por históricos e migração, intensidades, escores e modelos estruturais (Merton). Spreads compensam perda esperada e prêmios de risco e de liquidez; o CDS transfere o risco. No Brasil, o crédito privado inclui CDB, LCI e LCA, debêntures, CRI, CRA e FIDC, com garantias, covenants, subordinação e ordem de credores; o FGC protege só produtos bancários dentro de limites. O mercado é cíclico, a distribuição de retorno é assimétrica e a análise de crédito não se delega a ratings.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Confundir spread de crédito com perda esperada: o spread paga também risco de liquidez e prêmio de risco, além de PD vezes LGD.
  - Tratar o rating como garantia: é uma opinião sobre a probabilidade de inadimplência, e muda.
  - Ignorar subordinação e garantias: duas dívidas da mesma emissora podem ter recuperações muito diferentes.
]

#exercicios[
  + Um título tem PD de 3% ao ano e recuperação de 50%. Qual a perda esperada anual por real investido?
  + Uma debênture de R\$ 2.000.000 tem PD de 1,5%, recuperação de 35% e EAD igual ao principal. Calcule a perda esperada.
  + Para um zero cupom de 1 ano com face 100, juro livre de risco de 8%, PD de 5% e recuperação de 40%, calcule o preço, o #emph[yield] e o spread.
  + Um spread de 450 pontos-base e recuperação de 30%: calcule a intensidade de default e a PD de 1 ano implícitas (triângulo do crédito).
  + Dois devedores com PD de 3% cada e correlação de inadimplência de 0,2: calcule a probabilidade conjunta e compare com a sob independência.
  + Com a matriz de migração do texto, calcule a PD de 3 anos para A.
  + Calcule o Z-score de Altman para $X = ("0,05"; "0,10"; "0,05"; "0,40"; "0,90")$ e classifique a firma.
  + Um FIDC tem carteira de 200, cota sênior de 150 e subordinada de 50. Calcule a perda de cada cota se as perdas da carteira forem de 30 e de 80.
  + Quais produtos o FGC cobre e quais não cobre? Por que o limite por instituição existe?
  + Por que o spread de crédito observado tende a exceder a perda esperada medida por dados históricos?
  + Uma debênture prefixada de 2 anos, face de R\$ 1.000, cupom anual de 11%, é descontada à curva livre de risco de 9% mais spread de 300 pontos-base. Calcule o preço e a variação percentual do preço se o spread subir para 400 pontos-base.
]
