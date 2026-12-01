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

=== 5.1 Preço de um título

Um título de renda fixa com cupons $C$ e valor de face $F$, com $n$ períodos até o vencimento, tem preço igual ao valor presente de seus fluxos à taxa de retorno exigida (ou #emph[yield]) $y$:
$ P(y) = sum_(t=1)^n C / (1 + y)^t + F / (1 + y)^n. $
O preço é função #strong[decrescente e convexa] de $y$: quando o #emph[yield] sobe, o preço cai, mas a queda é menor do que o aumento de preço causado por uma queda de igual magnitude no #emph[yield].

=== 5.2 Duration de Macaulay e duration modificada

#definicao("duration de Macaulay")[
  É a média dos prazos de cada fluxo ponderada pela participação de cada fluxo no valor presente do título:
  $ D = (sum_(t=1)^n t dot "VP"(C_t)) / P = 1/P sum_(t=1)^n (t C_t) / (1 + y)^t. $
  Mede-se em unidades de tempo. Para um título zero cupom, $D$ é igual ao prazo até o vencimento.
]

#definicao("duration modificada e sensibilidade a juros")[
  $D_"mod" = D / (1 + y)$. Para pequenas variações de $y$,
  $ (Delta P) / P approx - D_"mod" dot Delta y. $
]

=== 5.3 Convexidade

A aproximação linear subestima o preço quando os juros caem e superestima a perda quando sobem, pois a relação preço-#emph[yield] é convexa. Uma aproximação de segunda ordem é
$ (Delta P) / P approx - D_"mod" Delta y + 1/2 C_x (Delta y)^2, quad C_x = 1/P sum_(t=1)^n (t(t+1) C_t) / (1 + y)^(t+2). $

#exemplo("título de 3 anos com cupom de 10% a.a.")[
  Face R\$ 1.000, cupom anual de R\$ 100, #emph[yield] de 12% a.a. Fluxos: 100, 100 e 1.100.
]

```python
import numpy as np
cf = np.array([100, 100, 1100.]); t = np.array([1, 2, 3.])
P = lambda y: (cf / (1 + y) ** t).sum()
y = 0.12; p = P(y)
dmac = (t * cf / (1 + y) ** t).sum() / p
dmod = dmac / (1 + y)
conv = (cf * t * (t + 1) / (1 + y) ** (t + 2)).sum() / p
print(f"P={p:.2f}  Dmac={dmac:.3f}  Dmod={dmod:.3f}  Conv={conv:.2f}")
dy = 0.01
print(f"Exato: {(P(y+dy)/p-1)*100:.3f}%  | 1a ordem: {-dmod*dy*100:.3f}%  | 2a ordem: {(-dmod*dy+.5*conv*dy**2)*100:.3f}%")
```

```
P=951.96  Dmac=2.729  Dmod=2.436  Conv=8.42
Exato: -2.395%  | 1a ordem: -2.436%  | 2a ordem: -2.394%
```

#exemplo("leitura")[
  O preço é R\$ 951,96, abaixo da face porque o cupom (10%) é menor que o #emph[yield] (12%). Uma alta de 1 ponto percentual nos juros reduz o preço em cerca de 2,4%. A aproximação
  de primeira ordem erra por 0,04 ponto percentual, e a de segunda ordem, que usa a convexidade, reproduz o resultado exato até a terceira casa.
]

=== 5.4 Imunização

Uma instituição com passivo de valor presente $L$ e duração $D_L$ pode #strong[imunizar] o patrimônio contra pequenas variações paralelas de juros se (i) o valor presente dos ativos
for igual a $L$ e (ii) a duração dos ativos for igual a $D_L$. Como a duration muda com o tempo e com os juros, a imunização exige #emph[rebalanceamento]; e como assume deslocamentos paralelos,
é vulnerável a mudanças de inclinação da curva. Fundos de pensão e seguradoras usam a abordagem de #emph[liability-driven investing].

=== 5.5 Títulos públicos federais brasileiros

#table(
  columns: (auto, auto, 1fr),
  table.header([Título], [Remuneração], [Observação]),
  [LTN (Tesouro Prefixado)], [Taxa prefixada], [Zero cupom; preço $= F/(1+i)^(d/252)$ com $F = $ R\$ 1.000.],
  [NTN-F (Prefixado com juros semestrais)], [Prefixada com cupons], [Cupons semestrais de 10% a.a. sobre o face.],
  [NTN-B (Tesouro IPCA+)], [IPCA mais taxa real], [Valor nominal atualizado pelo IPCA; há versão com cupons semestrais e versão principal.],
  [LFT (Tesouro Selic)], [Selic], [Pós-fixado; risco de preço baixo; usado como referência de liquidez.],
)

Títulos prefixados têm duration elevada e, portanto, grande risco de marcação a mercado; pós-fixados indexados à Selic têm duration próxima de zero. Já a NTN-B
protege o poder de compra, mas é sensível a variações da taxa real de longo prazo.

#atencao[
  O investidor que carrega o título até o vencimento recebe a taxa contratada, mas o #emph[valor de mercado] no meio do caminho oscila com os juros. Quem precisa resgatar antes do vencimento
  realiza ganho ou perda de marcação a mercado. Duration mede essa exposição.
]

#resumo[
  O preço do título é o valor presente dos fluxos. A duration modificada mede a sensibilidade percentual do preço a variações de #emph[yield], e a convexidade corrige o erro da aproximação linear.
  A imunização casa duration de ativo e passivo. No Brasil, LTN, NTN-F, NTN-B e LFT diferem fundamentalmente no risco de taxa e de inflação.
]

#exercicios[
  + Calcule o preço de uma LTN de 252 dias úteis a 13% a.a. (face R\$ 1.000). Resposta: R\$ 884,96.
  + Um zero cupom de 5 anos tem duration de Macaulay igual a quanto? Por que a duration de um título com cupom é sempre menor que seu prazo?
  + Estime a variação percentual de preço do título do exemplo se o #emph[yield] cair 2 p.p., usando duration e convexidade.
]

== Capítulo 6 --- Estrutura a termo das taxas de juros

=== 6.1 Taxas à vista, forward e fator de desconto

A #strong[taxa à vista] (#emph[spot]) $s_n$ é a taxa de um zero cupom com vencimento em $n$ períodos. Sob ausência de arbitragem, o preço de um fluxo $C_n$ é $C_n / (1 + s_n)^n$.
A #strong[taxa a termo] (#emph[forward]) $f_(n-1, n)$, contratada hoje para o período entre $n-1$ e $n$, satisfaz
$ (1 + s_n)^n = (1 + s_(n-1))^(n-1) (1 + f_(n-1, n)). $
Por construção, a taxa a termo é a taxa que torna indiferente aplicar por $n$ períodos ou aplicar por $n-1$ períodos e reinvestir à taxa forward.

#exemplo("taxa forward")[
  Se $s_1 = "10%"$ e $s_2 = "11%"$, então $("1,11")^2 = ("1,10")(1 + f_("1,2"))$, logo $f_("1,2") = "1,2321" / "1,10" - 1 = "12,01%"$.
  A curva ascendente implica forward acima das taxas à vista.
]

=== 6.2 Extração da curva (bootstrapping)

A partir de títulos com cupom, resolve-se recursivamente: o preço de um título de 1 período fornece $s_1$; usando $s_1$ e o preço do título de 2 períodos, isola-se $s_2$, e assim por diante.
Na prática, curvas são ajustadas por métodos paramétricos (Nelson-Siegel, Svensson), que suavizam e extrapolam.

=== 6.3 Teorias sobre a forma da curva

#table(
  columns: (auto, 1fr),
  table.header([Teoria], [Ideia central]),
  [Expectativas puras], [As taxas forward são previsões não viesadas das taxas à vista futuras; a inclinação da curva reflete só expectativas de política.],
  [Preferência por liquidez], [Investidores exigem prêmio de prazo por carregar títulos longos, que têm mais risco de preço; a forward é a expectativa mais um prêmio.],
  [Habitat preferido / segmentação], [Investidores com horizontes específicos (fundos de pensão, bancos) demandam prazos específicos; oferta e demanda por segmento determinam as taxas.],
)

A evidência empírica favorece, em geral, a existência de prêmios de prazo variáveis no tempo (Cochrane e Piazzesi, 2005): a hipótese pura das expectativas é rejeitada em dados de vários países.

=== 6.4 A curva de juros no Brasil: DI futuro

O contrato futuro de #strong[DI de um dia] (DI1) negocia a taxa média do CDI entre a data de negociação e o vencimento. O PU de vencimento é R\$ 100.000 e o PU na negociação é
$100000 / (1 + i)^(d/252)$, com $d$ dias úteis. O DI futuro é a referência para a construção da curva prefixada brasileira, para a marcação a mercado de
títulos prefixados e para o hedge de taxa.

=== 6.5 Inclinação, nível e curvatura

A variação da curva é bem descrita por três fatores: #emph[nível] (movimento paralelo), #emph[inclinação] (diferença longo-curto) e #emph[curvatura] (meio contra pontas), que juntos explicam
a maior parte da variância (Litterman e Scheinkman, 1991). Esse resultado fundamenta a gestão de risco por #emph[key rate durations] e o limite da imunização por duration simples.

#resumo[
  Taxas forward decorrem da ausência de arbitragem entre taxas à vista. A forma da curva combina expectativas e prêmio de prazo. No Brasil, o DI futuro ancora a curva prefixada;
  três fatores (nível, inclinação, curvatura) resumem seus movimentos.
]

#exercicios[
  + Dadas $s_1 = "12%"$ e $s_2 = "13%"$, calcule a taxa forward 1×2.
  + Explique por que, sob a teoria das expectativas, uma curva invertida prevê queda de juros.
  + Calcule o PU de um DI1 com 252 dias úteis a 14% a.a.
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
