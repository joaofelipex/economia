#import "estilo.typ": *

= Apêndices

== Apêndice A --- Notação

#table(
  columns: (auto, 1fr),
  table.header([Símbolo], [Significado]),
  [$bb(E)[dot]$, $"Var"$, $"Cov"$], [Esperança, variância e covariância],
  [$mu$, $sigma$, $rho$], [Retorno esperado, volatilidade, correlação],
  [$bold(w)$, $Sigma$], [Vetor de pesos, matriz de covariância],
  [$r_f$, $R_M$, $beta$, $alpha$], [Taxa livre de risco, retorno de mercado, beta, alfa],
  [$y$, $D$, $D_"mod"$, $C_x$], [#emph[Yield], duration de Macaulay, duration modificada, convexidade],
  [$s_n$, $f_(n-1,n)$], [Taxa à vista e taxa a termo],
  [$N(dot)$], [Distribuição normal padrão acumulada],
  [VP, VF, TIR], [Valor presente, valor futuro, taxa interna de retorno],
)

== Apêndice B --- Glossário

/ Alfa: Retorno acima do previsto por um modelo de risco.
/ Beta: Sensibilidade do retorno de um ativo ao retorno do mercado.
/ CDI: Taxa dos depósitos interbancários de um dia, referência da renda fixa privada.
/ Convexidade: Curvatura da relação preço-#emph[yield] de um título.
/ Duration: Prazo médio ponderado dos fluxos; medida de sensibilidade a juros.
/ Custódia: Guarda e controle da titularidade de ativos, com processamento de eventos.
/ FGC: Fundo Garantidor de Créditos, que cobre certos produtos bancários dentro de limites.
/ Hedge: Operação para reduzir uma exposição a risco.
/ Liquidez: Facilidade de converter um ativo em caixa sem perda relevante de preço.
/ Selic: Taxa básica de juros da economia, referência da política monetária.
/ Spread: Diferença entre duas taxas ou entre preços de compra e venda.
/ Suitability: Dever de adequar produtos e serviços ao perfil do cliente.
/ VaR: Perda máxima esperada em um horizonte, a um nível de confiança.
/ Yield: Taxa de retorno exigida ou implícita no preço de um título.

== Apêndice C --- Respostas dos exercícios numéricos

#table(
  columns: (auto, auto, 1fr),
  table.header([Cap.], [Exercício], [Resposta]),
  [1], [2], [$f^* = "0,20" / ("1,20" / "0,80" - 1) = "40%"$: com liquidação menos custosa, o banco suporta uma fração maior de saques; a fragilidade diminui.],
  [1], [3], [Com $"1,2" q$, o comprador paga até $"0,6" p < p$: não há transação. Com $2 q$, paga até $p$: indiferente (excedente nulo), e a transação ocorre no preço máximo.],
  [1], [6], [Custo anualizado: 2% (1 ano), 0,5% (4 anos) e 0,2% (10 anos).],
  [2], [2], [Capital mínimo R\$ 400 (8%) e R\$ 525 (10,5%); alavancagem $1 / "0,105" approx "9,5"$.],
  [2], [4], [$3$ operações de $"100%"$ cada, com $"0,25%"$: $"0,75%"$ ao ano.],
  [3], [1], [Real exata: $"1,145" / "1,045" - 1 approx "9,57%"$; aproximação $"10,0%"$.],
  [3], [2], [$m = "1,25" / "0,35" approx "3,57"$.],
  [3], [3], [$F = "5,20" times "1,13" / "1,04" approx$ R\$ 5,65; prêmio a termo $approx "8,65%"$.],
  [3], [4], [$i = "4,5" + 5 + "0,5" times 2 + "0,5" times 1 = "11,0%"$.],
  [3], [6], [$s^* = "0,90" times "0,045" / "1,015" approx "3,99%"$ do PIB; com $r = "8%"$, $"0,90" times "0,065" / "1,015" approx "5,76%"$.],
  [3], [7], [$3 / "0,06" = 50$ e $3 / "0,07" = "42,86"$: queda de 14,3%.],
  [4], [1], [Mensal: $"1,18"^(1/12) - 1 approx "1,39%"$; contínua: $ln "1,18" approx "16,55%"$.],
  [4], [2], [$(1 + "0,24" / 12)^12 - 1 approx "26,82%"$ a.a.],
  [4], [3], [Desconto $= 20.000 times "0,03" times 3 = 1.800$; recebe R\$ 18.200; taxa efetiva $(20.000 / 18.200)^(1/3) - 1 approx "3,19%"$ ao mês.],
  [4], [4], [$sqrt(1000 / 800) - 1 approx "11,80%"$ a.a.],
  [4], [5], [VP $approx$ R\$ 9.351,70; prestação $approx$ R\$ 1.376,38.],
  [4], [6], [Price: prestação R\$ 24.980,94 e juros totais R\$ 14.942,82. SAC: 1ª prestação R\$ 27.200,00 e juros totais R\$ 14.400,00.],
  [4], [7], [$2.000 / "0,08" = $ R\$ 25.000; crescente: $2.000 / ("0,08" - "0,03") = $ R\$ 40.000.],
  [4], [8], [VPL $approx -"5,26"$; TIR $approx "9,70%"$ (abaixo de 10%): rejeitar.],
  [5], [1], [R\$ 884,96 e R\$ 944,91.],
  [5], [2], [Perpetuidade a 8%: $D = "1,08" / "0,08" = "13,5"$ anos.],
  [5], [3], [$+ "4,87%" + "0,17%" approx + "5,04%"$ (exato: $+ "5,05%"$).],
  [5], [5], [Passivo $2.000 / "1,08"^4 = $ R\$ 1.470,06; R\$ 735,03 em cada zero (pesos 50% e 50%).],
  [5], [6], [$D_"mod" = 7 / "1,10" = "6,36"$; variação $approx -"3,18%"$.],
  [5], [8], [$"1,125" / "1,06" - 1 approx "6,13%"$.],
  [6], [1], [$f_("1,2") = "14,01%"$; $f_("2,3") = "14,51%"$; preço $= 1.000 / "1,135"^3 = $ R\$ 683,93.],
  [6], [3], [$d_1 = "0,9259"$, $d_2 = "0,8410"$; $s_1 = "8%"$, $s_2 = "9,05%"$.],
  [6], [4], [$y(0) = "8%"$, $y(infinity) = "10%"$; curva crescente.],
  [6], [6], [PU $approx$ R\$ 91.120,31; taxa a termo $approx "13,80%"$ a.a.],
  [6], [8], [Retorno de $"12,51%"$, igual a $f_("2,3")$.],
  [7], [1], [$"0,03" times "0,5" = "1,5%"$ ao ano.],
  [7], [2], [$"0,015" times "0,65" times 2.000.000 = $ R\$ 19.500.],
  [7], [3], [Fluxo esperado $97$; preço $97 / "1,08" = "89,81"$; #emph[yield] $approx "11,34%"$; spread $approx "3,34"$ p.p.],
  [7], [4], [$lambda = "4,5%" / "0,70" approx "6,43%"$; PD de 1 ano $= 1 - e^(-"0,0643") approx "6,23%"$.],
  [7], [5], [Conjunta: $"0,0009" + "0,2" times "0,03" times "0,97" = "0,00672"$; $approx "7,5"$ vezes a de independência.],
  [7], [6], [PD de 3 anos para A $approx "3,97%"$.],
  [7], [7], [$Z = "0,06" + "0,14" + "0,165" + "0,24" + "0,90" = "1,505"$: zona de risco ($< "1,81"$).],
  [7], [8], [Perda 30: subordinada perde 30 (60%), sênior 0. Perda 80: subordinada perde 50 (100%) e sênior 30 (20%).],
  [8], [1], [Acumulado $"0%"$; logarítmico total $0$; geométrico $"0%"$ por período.],
  [8], [2], [Retorno total $(90 + 4) / 80 - 1 = "17,5%"$; só preço $"12,5%"$.],
  [8], [3], [$"1,08" times "0,94" - 1 approx "1,52%"$ em reais.],
  [8], [4], [$"1,2%" times sqrt(252) approx "19,05%"$.],
  [8], [5], [$"JB" = 500 / 6 times ("0,09" + "0,36") = "37,5"$: rejeita a normalidade (crítico 5,99).],
  [8], [6], [$e^("0,09" + "0,03125") = "1,1289"$: retorno simples esperado de $"12,89%"$.],
  [8], [7], [$"EC" = sqrt(80 times 120) = "97,98"$; prêmio $approx "2,02"$.],
  [8], [8], [$U'' = -1 / W^2$ e $U' = 1 / W$; $R(W) = -W U'' / U' = 1$.],
  [8], [9], [$"EC" = 100 - 1/2 times "0,04" times 15^2 = "95,5"$.],
  [9], [1], [$approx "17,3%"$.],
  [9], [2], [Pesos $"75%" slash "25%"$ (variância zero).],
  [9], [3], [$w_1 = "0,8"$, $w_2 = "0,2"$; volatilidade $approx "17,9%"$.],
  [9], [4], [$sigma_p approx "12,2%"$; limite $sqrt("0,0125") approx "11,2%"$.],
  [9], [5], [Pesos $2/3$ e $1/3$; $mu_T approx "9,33%"$, $sigma_T approx "9,43%"$, Sharpe $approx "0,566"$.],
  [9], [6], [$y^* = "0,04" / (4 times "0,0225") approx "44,4%"$.],
  [10], [1], [$beta = "0,6" times "0,30" / "0,20" = "0,9"$.],
  [10], [2], [$"6%" + "1,4" times "5%" = "13%"$.],
  [10], [3], [$beta_L = "0,9" times [1 + "0,66" times "0,8"] approx "1,375"$.],
  [10], [4], [$2/3 times "0,6" + 1/3 approx "0,733"$.],
  [10], [5], [$"6%" + "4,5%" + "1,0%" - "0,8%" = "10,7%"$.],
  [10], [6], [$R^2 = "0,64" times "0,04" / "0,0625" = "40,96%"$; volatilidade idiossincrática $approx "19,2%"$.],
  [10], [7], [Alfa $= 11 - [6 + "0,9" times 4] = "1,4"$ ponto percentual.],
  [11], [2], [$"VR"(10) = "0,045"^2 / (10 times "0,012"^2) approx "1,41"$: autocorrelação positiva.],
  [11], [3], [$"CAR" = "4,0%"$; $t = "4,0" / ("1,2" sqrt(5)) approx "1,49"$ (não significativo a 5%).],
  [11], [4], [$v(150) approx "82,2"$; $v(-150) approx -"185,0"$; aposta: $"0,5" times "82,2" + "0,5" times (-"129,5") approx -"23,6" < 0$, rejeitada.],
  [11], [5], [Posição de $1.600$; perda de $"0,015" times 1.600 = 24$, ou 12% do capital.],
  [12], [1], [R\$ 42,86.],
  [12], [2], [$g = "0,6" times "20%" = "12%"$; $D_1 = "2,00"$; $P = 2 / "0,02" = 100$; sem crescimento, $5 / "0,14" = "35,71"$; PVGO de 64,29 (64,3% do preço).],
  [12], [3], [$5 / "0,10" = 50$; PVGO $= 20$ (28,6% do preço).],
  [12], [4], [NOPAT $= 198$; FCFF $= 198 + 40 - 90 - 20 = 128$.],
  [12], [5], [$"0,7" times "15%" + "0,3" times "10%" times "0,66" = "12,48%"$.],
  [12], [6], [FCFF $= 120 times (1 - "0,3") = 84$ e TV $= 84 / "0,06" = 1.400$; com ROIC igual ao WACC, FCFF $= 80$ e TV $= 1."333,3"$.],
  [12], [7], [$("0,18" - "0,07") / ("0,13" - "0,07") = "1,83"$; se ROE $= r$, P/VPA $= 1$.],
  [12], [8], [$"1,11" times "1,045" / "1,02" - 1 = "13,72%"$.],
  [12], [9], [$1.000 + "0,34" times 400 = 1.136$.],
  [12], [10], [Lucro residual $= "0,05" times 80 = 4$; $P = 80 + 4 / "0,10" = 120$; DDM: $12 / "0,10" = 120$.],
  [15], [1], [VaR 1 dia $approx$ R\$ 104.670 (com $z = "2,326"$); VaR 10 dias $approx$ R\$ 331.000.],
  [15], [2], [$sigma^2 = "0,94" times "0,015"^2 + "0,06" times "0,02"^2 = "0,0002355"$; $sigma approx "1,53%"$.],
  [15], [3], [Cada título: VaR de 95% $= 0$; carteira: VaR $= 100 > 0 + 0$. ES de 95%: 80 cada; 103,2 na carteira (menor que 160): o ES é subaditivo.],
  [15], [4], [Retorno acumulado $-"5,5%"$; #emph[drawdown] máximo de $-"30%"$ (de 1,20 para 0,84).],
  [15], [5], [$sigma_p approx "26,15%"$ a.a. ($"1,65%"$ ao dia); VaR de 95% $approx$ R\$ 54.198; isolados R\$ 24.868 e R\$ 37.302; benefício de R\$ 7.971.],
  [15], [6], [Zona amarela (5 a 9). $P(X >= 7) approx "1,4%"$ se o modelo estiver correto.],
  [15], [8], [$8 / ("0,25" times 4) = 8$ dias; custo $= 1/2 times 40.000.000 times "0,6%" = $ R\$ 120.000.],
  [13], [1], [$F = 50 times "1,12" = $ R\$ 56,00. Com $F = 58$: vende o futuro, compra o ativo financiado a 12%; lucro sem risco de R\$ 2,00 por unidade.],
  [13], [2], [$F = 120.000 times ("1,14" / "1,04")^("0,5") approx 125.637$ pontos.],
  [13], [3], [$(5.060 - 5.100) times 50 times 3 = -$ R\$ 6.000 (perda).],
  [13], [4], [$h^* = "0,9" times 20 / 18 = "1,0"$; efetividade $"0,81"$; risco residual $"20%" times sqrt("0,19") approx "8,7%"$.],
  [13], [5], [$1.500.000 times "0,96" / 50.000 = "28,8" approx 29$ contratos comprados.],
  [13], [6], [$N = "0,9" times 20.000.000 / 125.000 = 144$ contratos vendidos.],
  [13], [7], [PU $= 87."719,30"$; DV01 $approx$ R\$ 7,69; $3.000 / "7,69" approx 390$ contratos.],
  [13], [8], [$"1%" times "2,4" times 5.000.000 = $ R\$ 120.000.],
  [13], [9], [Custo líquido continua de 105% do CDI: com dólar $+"20%"$, a dívida custa $"1,20" times "1,06" - 1 = "27,2%"$, recebido no swap; a empresa paga $"14,7%"$ sobre R\$ 50 milhões.],
  [14], [1], [Equilíbrio em 84 e 116; perda máxima de 16 em $S = 100$.],
  [14], [3], [$p = c - S + K e^(-r T) = 4 - 50 + 50 e^(-"0,03") approx "2,52"$.],
  [14], [4], [$q = "0,4667"$; call $approx "4,49"$; delta $approx "0,667"$.],
  [14], [5], [Igual à europeia: 15,59 (call sem dividendos não se exerce antes).],
  [14], [7], [$"0,6368" times (-4) + "0,5" times "0,01876" times 16 approx -"2,40"$.],
  [14], [8], [1.040 ações. Com a alta do ativo o delta das calls aumenta (gama positivo); o lançador precisa comprar mais ativo.],
  [16], [1], [Acumulado $+"4%"$; aritmética $"5%"$; geométrica $approx "1,98%"$ por período.],
  [16], [2], [Lucro $20$; capital médio $210$; $R_"MD" approx "9,52%"$.],
  [16], [3], [Sharpe $"0,667"$; Treynor $"8,89%"$; Jensen $15 - [7 + "0,9" times 6] = "2,6%"$; $M^2 = "7%" + "0,667" times "18%" = "19,0%"$.],
  [16], [4], [$"ep" = sqrt((1 + "0,32") / 4) approx "0,57"$; $t approx "1,39"$: não se rejeita Sharpe zero.],
  [16], [5], [$"IR" = "0,04" times sqrt(225) = "0,6"$.],
  [16], [6], [$t approx "1,67"$: sugestivo, mas não significativo a 5% (bilateral).],
  [16], [7], [$R_B = "11,5%"$, $R_P = "12,6%"$; alocação $"0,30"$; seleção $"0,50"$; interação $"0,30"$; total $"1,10"$ p.p.],
  [16], [8], [$"1,09"^30 = "13,27"$ contra $"1,075"^30 = "8,75"$: o patrimônio final é $approx "34%"$ menor.],
  [17], [1], [$y^* = "6%" / (4 times "0,04") = "37,5%"$.],
  [17], [2], [Risco total desejado $= 1.000 times "0,05" / (5 times "0,0324") approx "308,6"$; $"308,6" / 400 approx "77,2%"$ do patrimônio financeiro.],
  [17], [3], [$Pi_1 = "2,5" times "0,0625" times "0,5" = "7,81%"$; $Pi_2 = "2,5" times "0,01" times "0,5" = "1,25%"$.],
  [17], [4], [Pesos $prop 1 / sigma$: $"14,3%"$, $"28,6%"$ e $"57,1%"$.],
  [17], [5], [Individual: $"8%" - "3,125%" = "4,875%"$; carteira: $"8%" - "1,5625%" = "6,44%"$; bônus de $approx "1,56"$ p.p.],
  [17], [6], [$E_0 = 3 times 40 = 120$. Após $-"20%"$: risco $= 96$, $V = 176$, folga $16$, alvo $48$: vender $48$.],
  [17], [8], [Realizando todo ano: $"1,068"^15 = "2,68"$; pagando no fim: $1 + ("1,08"^15 - 1) times "0,85" = "2,85"$, cerca de 6,1% a mais.],
  [18], [2], [Bruto $= 150$. Líquido: A recebe 10; B recebe 20; C paga 20; D paga 10. Liquidez necessária $= 30$, economia de 80%.],
  [18], [3], [$"2,326" times "1,5%" times sqrt(3) times 2.000.000 approx$ R\$ 120.864.],
  [18], [4], [Preço médio $= 32$. Grupamento 5 para 1: 60 ações a R\$ 160.],
  [18], [5], [Cota $= "1,50"$; $90.000 / "1,50" = 60.000$ cotas.],
  [19], [2], [R\$ 800 mil: varejo (abaixo de R\$ 1 milhão); R\$ 2 milhões: qualificado (abaixo de R\$ 10 milhões).],
  [19], [3], [$("0,95" times "0,002") / ("0,95" times "0,002" + "0,03" times "0,998") approx "5,97%"$.],
  [19], [4], [Spread $= mu times 20$: 2 (para $mu = "10%"$) e 10 (para $mu = "50%"$).],
  [19], [5], [$3 + 3 + 1 = 7$: risco alto.],
  [20], [1], [CDB: $"14,65%" times "0,80" = "11,72%"$; LCI: $"0,92" times "14,65%" = "13,48%"$. Equivalente: $"0,92" / "0,80" = "115%"$ do CDI.],
  [20], [2], [Anual: $"1,068"^15 = "2,68"$; diferido: $1 + ("1,08"^15 - 1) times "0,85" = "2,85"$.],
  [20], [3], [Real antes: $"1,12" / "1,06" - 1 = "5,66%"$; depois: $"1,102" / "1,06" - 1 = "3,96%"$; alíquota efetiva real de 30%.],
  [20], [4], [Vendas de R\$ 25.000: imposto de $"15%" times 2.500 = $ R\$ 375. Vendas de R\$ 15.000: isento.],
  [20], [5], [Base $= 8.000 - 3.000 = 5.000$; imposto $= $ R\$ 750.],
  [20], [6], [R\$ 8.250 contra R\$ 8.500.],
  [20], [7], [$30.000 times "27,5%" = $ R\$ 8.250 (se dentro do limite de 12%).],
)

== Apêndice D --- Referências

- Akerlof, G. (1970). The market for lemons. #emph[Quarterly Journal of Economics], 84(3).
- Artzner, P.; Delbaen, F.; Eber, J.-M.; Heath, D. (1999). Coherent measures of risk. #emph[Mathematical Finance], 9(3).
- Black, F.; Litterman, R. (1992). Global portfolio optimization. #emph[Financial Analysts Journal], 48(5).
- Black, F.; Scholes, M. (1973). The pricing of options and corporate liabilities. #emph[Journal of Political Economy], 81(3).
- Bodie, Z.; Kane, A.; Marcus, A. #emph[Investimentos]. Editora McGraw-Hill (edição em português).
- Brealey, R.; Myers, S.; Allen, F. #emph[Principles of Corporate Finance]. McGraw-Hill.
- Brinson, G.; Hood, L.; Beebower, G. (1986). Determinants of portfolio performance. #emph[Financial Analysts Journal], 42(4).
- Cochrane, J.; Piazzesi, M. (2005). Bond risk premia. #emph[American Economic Review], 95(1).
- Cox, J.; Ross, S.; Rubinstein, M. (1979). Option pricing: a simplified approach. #emph[Journal of Financial Economics], 7(3).
- Damodaran, A. #emph[Investment Valuation]. Wiley.
- Fama, E. (1970). Efficient capital markets: a review of theory and empirical work. #emph[Journal of Finance], 25(2).
- Fama, E.; French, K. (1993). Common risk factors in the returns on stocks and bonds. #emph[Journal of Financial Economics], 33(1).
- Fisher, I. (1930). #emph[The Theory of Interest]. Macmillan.
- Grossman, S.; Stiglitz, J. (1980). On the impossibility of informationally efficient markets. #emph[American Economic Review], 70(3).
- Hull, J. #emph[Options, Futures, and Other Derivatives]. Pearson.
- Jegadeesh, N.; Titman, S. (1993). Returns to buying winners and selling losers. #emph[Journal of Finance], 48(1).
- Kahneman, D.; Tversky, A. (1979). Prospect theory: an analysis of decision under risk. #emph[Econometrica], 47(2).
- Litterman, R.; Scheinkman, J. (1991). Common factors affecting bond returns. #emph[Journal of Fixed Income], 1(1).
- Markowitz, H. (1952). Portfolio selection. #emph[Journal of Finance], 7(1).
- Merton, R. (1973). Theory of rational option pricing. #emph[Bell Journal of Economics], 4(1).
- Merton, R. (1974). On the pricing of corporate debt. #emph[Journal of Finance], 29(2).
- Modigliani, F.; Miller, M. (1958). The cost of capital, corporation finance and the theory of investment. #emph[American Economic Review], 48(3).
- Ross, S. (1976). The arbitrage theory of capital asset pricing. #emph[Journal of Economic Theory], 13(3).
- Sharpe, W. (1964). Capital asset prices: a theory of market equilibrium under conditions of risk. #emph[Journal of Finance], 19(3).
- Shleifer, A.; Vishny, R. (1997). The limits of arbitrage. #emph[Journal of Finance], 52(1).
- Stiglitz, J.; Weiss, A. (1981). Credit rationing in markets with imperfect information. #emph[American Economic Review], 71(3).
- Taylor, J. (1993). Discretion versus policy rules in practice. #emph[Carnegie-Rochester Conference Series on Public Policy], 39.
- Tobin, J. (1958). Liquidity preference as behavior toward risk. #emph[Review of Economic Studies], 25(2).
