#import "estilo.typ": *

= Apêndices

== Apêndice A --- Notação

#table(
  columns: (auto, 1fr),
  table.header([Símbolo], [Significado]),
  [$bb(E)[dot]$, $"Var"$, $"Cov"$], [Esperança, variância e covariância],
  [$mu$, $sigma$, $rho$], [Retorno esperado, volatilidade (desvio-padrão), correlação],
  [$bold(w)$, $Sigma$], [Vetor de pesos, matriz de covariância],
  [$R$, $r$], [Retorno simples; retorno logarítmico (ou taxa, conforme o capítulo)],
  [$r_f$, $R_M$, $beta$, $alpha$], [Taxa livre de risco, retorno de mercado, beta, alfa],
  [$i$, $pi$, $r$], [Taxa nominal, inflação, taxa real (Capítulos 3 e 4)],
  [$y$, $D$, $D_"mod"$, $C_x$], [#emph[Yield], duration de Macaulay, duration modificada, convexidade],
  [$s_n$, $f_(n-1,n)$, $d_n$], [Taxa à vista, taxa a termo, fator de desconto],
  [$N(dot)$, $phi(dot)$], [Distribuição normal padrão acumulada e densidade],
  [$A$, $R(W)$, $gamma$], [Aversão absoluta ao risco, aversão relativa, coeficiente de aversão relativa (CRRA)],
  [$S$, $K$, $T$, $sigma$], [Preço do ativo, preço de exercício, prazo, volatilidade (Capítulos 13 e 14)],
  [$Delta$, $Gamma$, $nu$, $Theta$, $rho$], [Delta, gama, vega, teta e rô (gregas)],
  [$F$], [Preço a termo ou futuro],
  [$"PD"$, $"LGD"$, $"EAD"$], [Probabilidade de inadimplência, perda dado o inadimplemento, exposição no inadimplemento],
  [$"VaR"$, $"ES"$], [Value at Risk e Expected Shortfall],
  [$"WACC"$, $E$, $D$, $tau$], [Custo médio ponderado de capital, valor do capital próprio, da dívida, alíquota de imposto],
  [VP, VF, VPL, TIR], [Valor presente, valor futuro, valor presente líquido, taxa interna de retorno],
  [$square$], [Fim de demonstração],
)

== Apêndice B --- Glossário

/ Alavancagem: Uso de capital de terceiros ou de derivativos para ampliar a exposição além do capital próprio.
/ Alfa: Retorno acima do previsto por um modelo de risco.
/ Arbitragem: Operação sem risco e sem investimento líquido que gera lucro; sua ausência fundamenta a precificação.
/ Assimetria de informação: Situação em que uma parte conhece algo que a outra desconhece.
/ Backtesting: Teste de um modelo de risco contra os resultados realizados.
/ Base de 252 dias: Convenção de dias úteis da renda fixa brasileira.
/ Basileia (Acordo de): Conjunto de padrões prudenciais do Comitê de Basileia para bancos: exigências de capital, de liquidez e de alavancagem.
/ Benchmark: Referência de comparação do desempenho de uma carteira.
/ Beta: Sensibilidade do retorno de um ativo ao retorno do mercado.
/ Black-Litterman (modelo de): Método que combina os retornos implícitos no equilíbrio de mercado com as visões do investidor, e produz estimativas mais estáveis para a otimização de carteiras.
/ Bootstrapping: Procedimento recursivo que extrai a curva de taxas à vista a partir de preços ou taxas de títulos com cupom.
/ Capital regulatório: Capital que as instituições devem manter em proporção aos ativos ponderados pelo risco.
/ CAR (retorno anormal acumulado): Soma dos retornos acima do esperado por um modelo, em uma janela em torno de um evento.
/ Carry: Retorno de manter uma posição sem variação de preços: renda do ativo menos o custo de financiamento.
/ CDI: Taxa dos depósitos interbancários de um dia, referência da renda fixa privada.
/ CET: Custo Efetivo Total de um empréstimo, que inclui juros, tarifas e impostos.
/ Come-cotas: Antecipação semestral do Imposto de Renda em certos fundos, por redução do número de cotas.
/ Compensação: Apuração das obrigações líquidas de cada participante antes da liquidação.
/ Contango: Situação em que o preço futuro excede o preço à vista.
/ Contraparte central: Entidade que se interpõe entre comprador e vendedor, assumindo o risco de contraparte.
/ Convexidade: Curvatura da relação preço-#emph[yield] de um título.
/ Cota: Fração do patrimônio de um fundo de investimento.
/ Covenant: Cláusula contratual que limita ações do devedor ou exige indicadores mínimos.
/ Critério de Kelly: Regra que escolhe a fração do capital a apostar para maximizar a taxa de crescimento geométrico esperada, equivalente à utilidade logarítmica.
/ Custódia: Guarda e controle da titularidade de ativos, com processamento de eventos.
/ Delta: Sensibilidade do preço de uma opção ao preço do ativo-objeto.
/ Diversificação: Redução do risco específico pela combinação de ativos de correlação imperfeita.
/ Drawdown: Queda percentual desde o último máximo de uma série.
/ Duration: Prazo médio ponderado dos fluxos; medida de sensibilidade a juros.
/ DV01: Variação monetária do valor de uma posição para um ponto-base de variação da taxa.
/ Efeito disposição: Tendência de vender cedo os ganhos e de carregar por muito tempo as perdas.
/ Equivalente certo: Valor certo que gera a mesma utilidade que uma loteria.
/ Estudo de evento: Método que mede o efeito de um anúncio sobre o preço de um ativo pelos retornos anormais em torno da data do evento.
/ Expected Shortfall: Perda média nos piores casos além do VaR.
/ Fator de desconto: Valor hoje de uma unidade monetária a receber em uma data futura.
/ FGC: Fundo Garantidor de Créditos, que cobre certos produtos bancários dentro de limites.
/ Fronteira eficiente: Conjunto de carteiras de maior retorno esperado para cada nível de risco.
/ Futuro: Contrato padronizado, negociado em bolsa, com ajuste diário e contraparte central.
/ Gregas: Sensibilidades do preço de uma opção a seus determinantes: delta (preço do ativo), gama (variação do delta), vega (volatilidade), teta (tempo) e rô (juros).
/ Hedge: Operação para reduzir uma exposição a risco.
/ Hiato do produto: Diferença entre o produto efetivo e o potencial, em proporção deste.
/ Inflação implícita: Inflação que torna indiferente aplicar em um título prefixado ou em um indexado ao IPCA; inclui prêmios de risco e de liquidez.
/ Information ratio: Razão entre o retorno ativo e o tracking error.
/ Insider trading: Uso de informação relevante ainda não divulgada, a que se tem acesso privilegiado, para negociar valores mobiliários; é crime no Brasil.
/ IPCA: Índice Nacional de Preços ao Consumidor Amplo, medida oficial da inflação no Brasil.
/ IPS: Declaração de política de investimento, com objetivos, restrições e regras.
/ LGD: Perda dado o inadimplemento, igual a um menos a taxa de recuperação.
/ Liquidação: Troca efetiva de ativo e dinheiro que conclui uma operação.
/ Liquidez: Facilidade de converter um ativo em caixa sem perda relevante de preço.
/ Marcação a mercado: Avaliação de uma posição pelo preço corrente de mercado.
/ Margem: Garantia exigida para manter uma posição em derivativos.
/ Martingale: Processo cujo valor esperado futuro, dada a informação atual, é o valor atual.
/ Momentum: Tendência de ativos vencedores continuarem superando os perdedores no curto e médio prazos.
/ Neutralidade ao risco: Medida de probabilidade sob a qual os ativos rendem a taxa livre de risco em média.
/ Nocional: Valor de referência sobre o qual se calculam os fluxos de um derivativo.
/ Opção: Direito de comprar (call) ou vender (put) um ativo a um preço de exercício.
/ Paradoxo de São Petersburgo: Jogo de valor esperado infinito que ninguém pagaria muito para disputar; motivou a utilidade côncava.
/ Paridade coberta de juros: Relação de arbitragem entre câmbio à vista, câmbio a termo e os juros de duas moedas.
/ PD: Probabilidade de inadimplência em um horizonte.
/ Perda esperada: Média das perdas de crédito, igual a PD vezes LGD vezes EAD.
/ Perpetuidade: Série de fluxos que se estende indefinidamente.
/ PLD/FTP: Prevenção à lavagem de dinheiro e ao financiamento do terrorismo e da proliferação de armas.
/ Prêmio de risco: Retorno esperado acima da taxa livre de risco, em compensação pelo risco.
/ PROER: Programa de reestruturação do sistema financeiro nacional de 1995, que apoiou a transferência de bancos em dificuldade.
/ Rating: Classificação de risco de crédito atribuída por uma agência.
/ Rebalanceamento: Restauração dos pesos-alvo de uma carteira.
/ Regra de Taylor: Regra de política monetária que relaciona a taxa básica ao desvio da inflação em relação à meta e ao hiato do produto.
/ Risco de base: Risco de a diferença entre o preço à vista e o futuro variar.
/ Risco moral: Mudança de comportamento de uma parte após a transação, quando não observável pela outra.
/ Risco sistemático: Parcela do risco que não se elimina por diversificação.
/ Risk parity: Alocação em que cada ativo contribui com a mesma parcela do risco da carteira.
/ Roll-down: Valorização de um título que, com a passagem do tempo, desce a curva de juros inclinada.
/ Seleção adversa: Problema em que preços médios afastam as contrapartes de melhor qualidade.
/ Selic: Taxa básica de juros da economia, referência da política monetária.
/ Sharpe (índice de): Excesso de retorno por unidade de volatilidade.
/ Smile de volatilidade: Padrão em que a volatilidade implícita varia com o preço de exercício, contra a hipótese de volatilidade constante de Black-Scholes.
/ Spread: Diferença entre duas taxas ou entre preços de compra e venda.
/ Suitability: Dever de adequar produtos e serviços ao perfil do cliente.
/ Swap: Contrato de troca de fluxos de caixa entre duas partes sobre um nocional.
/ Taxa a termo: Taxa contratada hoje para um período futuro, implícita nas taxas à vista.
/ Taxa de título ao par: Cupom que faz um título valer sua face; resume a curva em um único número por prazo.
/ Tracking error: Desvio-padrão do retorno ativo em relação ao #emph[benchmark].
/ Trilema: Impossibilidade de ter ao mesmo tempo câmbio fixo, livre mobilidade de capitais e política monetária independente.
/ Valor terminal: Valor de um ativo após o período explícito de projeção.
/ VaR: Perda que, em um horizonte, só é excedida com probabilidade igual a um menos o nível de confiança; não é a perda máxima.
/ Volatilidade: Desvio-padrão dos retornos, medida de risco total.
/ Volatilidade implícita: Volatilidade que, inserida no modelo de Black-Scholes, reproduz o preço de mercado de uma opção.
/ WACC: Custo médio ponderado de capital de uma empresa.
/ Yield: Taxa de retorno exigida ou implícita no preço de um título.

== Apêndice C --- Respostas dos exercícios

Todos os exercícios têm resposta. As numéricas trazem o cálculo; as conceituais são respostas #emph[sugeridas], em poucas linhas, e admitem outras formulações corretas. Tente resolver antes de consultar.

#table(
  columns: (auto, auto, 1fr),
  table.header([Cap.], [Exercício], [Resposta]),
  [1], [1], [Seguro de vida: gestão de risco. Depósito à vista: sistema de pagamentos (e agregação de recursos). Ação listada: agregação e transferência de recursos, além de informação de preços. Futuro de dólar: gestão de risco e informação de preços.],
  [1], [2], [$f^* = "0,20" / ("1,20" / "0,80" - 1) = "40%"$: com liquidação menos custosa, o banco suporta uma fração maior de saques; a fragilidade diminui.],
  [1], [3], [Com $"1,2" q$, o comprador paga até $"0,6" p < p$: não há transação. Com $2 q$, paga até $p$: indiferente (excedente nulo), e a transação ocorre no preço máximo.],
  [1], [4], [A taxa maior afasta os tomadores seguros, cujos projetos rendem pouco, e retém os arriscados, que pouco se importam com a taxa porque só pagam se o projeto der certo. A inadimplência média sobe e, a partir de certo ponto, supera o ganho de juros. Por isso o banco prefere racionar o crédito.],
  [1], [5], [Quem tem seguro integral de automóvel cuida menos do carro. A franquia (ou o bônus por ausência de sinistro) deixa parte da perda com o segurado e devolve o incentivo ao cuidado.],
  [1], [6], [Custo anualizado: 2% (1 ano), 0,5% (4 anos) e 0,2% (10 anos).],
  [1], [7], [Vendas forçadas: a queda de preços reduz garantias, obriga a vender e derruba mais os preços. Contágio: a perda de uma instituição atinge seus credores e leva outros a retirar recursos de instituições parecidas.],
  [1], [8], [O depositante segurado deixa de vigiar o banco e não exige taxa maior de um banco arriscado. O banco capta barato, fica com o ganho e transfere parte da perda ao fundo garantidor. Limites de cobertura, contribuições ajustadas ao risco e exigência de capital reduzem o problema.],
  [1], [9], [$15%$: com ativos líquidos de 15, o banco paga até 15% sem perda. Acima disso, cada 1 de saque exige vender $1 / "0,75"$ de ativos ilíquidos, e o restante (85 menos o vendido) fica abaixo do devido aos demais: o banco perde $"0,25"$ por unidade vendida e torna-se insolvente para os que ficam.],
  [2], [1], [Quem decide não deve controlar nem guardar os ativos. Com funções separadas, um erro ou uma fraude do gestor aparece na conciliação com o custodiante e na marcação feita pelo administrador; ocultá-los exigiria conluio.],
  [2], [2], [Capital mínimo R\$ 400 (8%) e R\$ 525 (10,5%); alavancagem $1 / "0,105" approx "9,5"$.],
  [2], [3], [O governo tem incentivo a surpreender com inflação para elevar o produto no curto prazo. Os agentes antecipam isso, e o resultado é inflação maior sem ganho de produto. Mandatos fixos e objetivo legal de estabilidade de preços tornam crível o compromisso com a meta.],
  [2], [4], [$3$ operações de $"100%"$ cada, com $"0,25%"$: $"0,75%"$ ao ano.],
  [2], [5], [No primário, o emissor vende o título e recebe os recursos (IPO; emissão de debêntures; leilão de títulos do Tesouro). No secundário, investidores negociam entre si e o emissor nada recebe (ações no pregão da B3; debêntures já emitidas no balcão). Um secundário líquido barateia a captação no primário.],
  [2], [6], [Eficiência: economias de escala e de escopo, menos interfaces e menos garantias duplicadas. Risco: concentração de um ponto único de falha e de poder de mercado, o que justifica supervisão mais intensa.],
  [2], [7], [Cobre depósitos à vista e a prazo, poupança, CDB, LCI e LCA, até o limite por titular e instituição. Não cobre ações, debêntures, fundos, CRI, CRA nem títulos públicos. Com o limite, os grandes depositantes continuam expostos e têm motivo para avaliar o banco.],
  [2], [8], [Normativo: edita as regras gerais (CMN). Supervisor: fiscaliza e aplica as normas (Banco Central, CVM). Operador: atua no mercado (bancos, corretoras, gestoras).],
  [2], [9], [Mínimo de 8%: R\$ 160, folga de R\$ 30. Com colchão de 10,5%: R\$ 210, déficit de R\$ 20 ($"190" / "2.000" = "9,5%"$).],
  [3], [1], [Real exata: $"1,145" / "1,045" - 1 approx "9,57%"$; aproximação $"10,0%"$.],
  [3], [2], [$m = "1,25" / "0,35" approx "3,57"$.],
  [3], [3], [$F = "5,20" times "1,13" / "1,04" approx$ R\$ 5,65; prêmio a termo $approx "8,65%"$.],
  [3], [4], [$i = "4,5" + 5 + "0,5" times 2 + "0,5" times 1 = "11,0%"$.],
  [3], [5], [O juro nominal deve subir mais que a inflação, para que o juro real suba e contenha a demanda. Com $phi_pi < 1$, o juro real cai quando a inflação sobe, a demanda aumenta e a inflação se realimenta.],
  [3], [6], [$s^* = "0,90" times "0,045" / "1,015" approx "3,99%"$ do PIB; com $r = "8%"$, $"0,90" times "0,065" / "1,015" approx "5,76%"$.],
  [3], [7], [$3 / "0,06" = 50$ e $3 / "0,07" = "42,86"$: queda de 14,3%.],
  [3], [8], [Se os agentes esperam inflação na meta, um choque não se propaga a salários e preços, e a curva de Phillips não se desloca. A mesma redução da inflação exige então menos hiato negativo, isto é, uma razão de sacrifício menor.],
  [3], [9], [Crédito (juros maiores encarecem empréstimos), câmbio (o real se aprecia e barateia importados) e expectativas (reajustes futuros menores). A defasagem vem de contratos já firmados, de decisões de investimento lentas e do repasse gradual de custos a preços.],
  [3], [10], [Com capital móvel, quem fixa o câmbio precisa seguir o juro externo, ou perde reservas. Se o câmbio flutua, ele absorve a diferença entre os juros, e o juro doméstico pode responder à inflação interna.],
  [4], [1], [Mensal: $"1,18"^(1/12) - 1 approx "1,39%"$; contínua: $ln "1,18" approx "16,55%"$.],
  [4], [2], [$(1 + "0,24" / 12)^12 - 1 approx "26,82%"$ a.a.],
  [4], [3], [Desconto $= 20.000 times "0,03" times 3 = 1.800$; recebe R\$ 18.200; taxa efetiva $(20.000 / 18.200)^(1/3) - 1 approx "3,19%"$ ao mês.],
  [4], [4], [$sqrt(1000 / 800) - 1 approx "11,80%"$ a.a.],
  [4], [5], [VP $approx$ R\$ 9.351,70; prestação $approx$ R\$ 1.376,38.],
  [4], [6], [Price: prestação R\$ 24.980,94 e juros totais R\$ 14.942,82. SAC: 1ª prestação R\$ 27.200,00 e juros totais R\$ 14.400,00.],
  [4], [7], [$2.000 / "0,08" = $ R\$ 25.000; crescente: $2.000 / ("0,08" - "0,03") = $ R\$ 40.000.],
  [4], [8], [VPL $approx -"5,26"$; TIR $approx "9,70%"$ (abaixo de 10%): rejeitar.],
  [4], [9], [A 10%: $-100 + 230 \/ "1,1" - 132 \/ "1,21" = -100 + "209,09" - "109,09" = 0$. A 20%: $-100 + "191,67" - "91,67" = 0$. Há duas trocas de sinal e duas TIRs. O VPL só é positivo entre 10% e 20%, de modo que a regra "aceite se a TIR supera o custo do capital" não tem significado; use o VPL.],
  [4], [10], [O desconto incide sobre o valor de face, mas o cliente recebe menos que a face. Os mesmos juros divididos por um capital menor dão taxa maior: em um mês, $"0,03" \/ "0,97" = "3,09%"$.],
  [5], [1], [R\$ 884,96 e R\$ 944,91.],
  [5], [2], [Perpetuidade a 8%: $D = "1,08" / "0,08" = "13,5"$ anos.],
  [5], [3], [$+ "4,87%" + "0,17%" approx + "5,04%"$ (exato: $+ "5,05%"$).],
  [5], [4], [Com a mesma duration, o título mais convexo ganha mais quando o juro cai e perde menos quando sobe. O mercado cobra por isso: seu preço é maior e seu #emph[yield], menor. A vantagem só compensa se a volatilidade dos juros for maior que a embutida no preço.],
  [5], [5], [Passivo $2.000 / "1,08"^4 = $ R\$ 1.470,06; R\$ 735,03 em cada zero (pesos 50% e 50%).],
  [5], [6], [$D_"mod" = 7 / "1,10" = "6,36"$; variação $approx -"3,18%"$.],
  [5], [7], [O valor da LFT acompanha a Selic diária: uma alta do juro aumenta a remuneração na mesma medida em que aumenta o desconto. O risco de juros é quase nulo. Resta o risco de variação do ágio ou deságio, que pode gerar perdas pequenas na marcação a mercado.],
  [5], [8], [$"1,125" / "1,06" - 1 approx "6,13%"$.],
  [6], [1], [$f_("1,2") = "14,01%"$; $f_("2,3") = "14,51%"$; preço $= 1.000 / "1,135"^3 = $ R\$ 683,93.],
  [6], [2], [$1 + f_(n-1,n) = (1 + s_n) [(1 + s_n) \/ (1 + s_(n-1))]^(n-1)$. Se $s_n > s_(n-1)$, o termo entre colchetes supera 1, e $f_(n-1,n) > s_n$. A taxa à vista é uma média das taxas a termo: para a média subir, o novo termo deve estar acima dela.],
  [6], [3], [$d_1 = "0,9259"$, $d_2 = "0,8410"$; $s_1 = "8%"$, $s_2 = "9,05%"$.],
  [6], [4], [$y(0) = "8%"$, $y(infinity) = "10%"$; curva crescente.],
  [6], [5], [Sem prêmio de prazo, a taxa longa é a média das curtas esperadas. Se ela está abaixo da taxa curta de hoje, a média só pode ser menor porque se espera queda. Na prática, há um prêmio que varia no tempo: parte da inclinação reflete risco, e não expectativa.],
  [6], [6], [PU $approx$ R\$ 91.120,31; taxa a termo $approx "13,80%"$ a.a.],
  [6], [7], [São as sensibilidades a um choque em cada vértice da curva, com os demais parados. Uma carteira de títulos de 2 e 10 anos pode ter duration igual à de um título de 5 anos e reagir de modo oposto se só a ponta longa subir. A duration simples supõe deslocamento paralelo e não vê a diferença.],
  [6], [8], [Retorno de $"12,51%"$, igual a $f_("2,3")$.],
  [7], [1], [$"0,03" times "0,5" = "1,5%"$ ao ano.],
  [7], [2], [$"0,015" times "0,65" times "2.000.000" = $ R\$ 19.500.],
  [7], [3], [Fluxo esperado $97$; preço $97 / "1,08" = "89,81"$; #emph[yield] $approx "11,34%"$; spread $approx "3,34"$ p.p.],
  [7], [4], [$lambda = "4,5%" / "0,70" approx "6,43%"$; PD de 1 ano $= 1 - e^(-"0,0643") approx "6,23%"$.],
  [7], [5], [Conjunta: $"0,0009" + "0,2" times "0,03" times "0,97" = "0,00672"$; $approx "7,5"$ vezes a de independência.],
  [7], [6], [PD de 3 anos para A $approx "3,97%"$.],
  [7], [7], [$Z = "0,06" + "0,14" + "0,165" + "0,24" + "0,90" = "1,505"$: zona de risco ($< "1,81"$).],
  [7], [8], [Perda 30: subordinada perde 30 (60%), sênior 0. Perda 80: subordinada perde 50 (100%) e sênior 30 (20%).],
  [7], [9], [Cobre CDB, LCI, LCA, LC, poupança e depósitos; não cobre debêntures, CRI, CRA, fundos, ações nem títulos públicos. O limite por instituição contém o custo do fundo e mantém o incentivo dos grandes aplicadores a avaliar o banco.],
  [7], [10], [A inadimplência se concentra em recessões, quando as perdas mais doem, e isso exige prêmio de risco. Somam-se prêmio de liquidez, tributação e incerteza sobre PD e LGD.],
  [7], [11], [Desconto a 12%: $110 / "1,12" + 1.110 / "1,12"^2 = "R$ 983,10"$. A 13%: R\$ 966,64. Variação de $-"1,67%"$.],
  [8], [1], [Acumulado $"0%"$; logarítmico total $0$; geométrico $"0%"$ por período.],
  [8], [2], [Retorno total $(90 + 4) / 80 - 1 = "17,5%"$; só preço $"12,5%"$.],
  [8], [3], [$"1,08" times "0,94" - 1 approx "1,52%"$ em reais.],
  [8], [4], [$"1,2%" times sqrt(252) approx "19,05%"$.],
  [8], [5], [$"JB" = 500 / 6 times ("0,09" + "0,36") = "37,5"$: rejeita a normalidade (crítico 5,99).],
  [8], [6], [$e^("0,09" + "0,03125") = "1,1289"$: retorno simples esperado de $"12,89%"$.],
  [8], [7], [$"EC" = sqrt(80 times 120) = "97,98"$; prêmio $approx "2,02"$.],
  [8], [8], [$U'' = -1 / W^2$ e $U' = 1 / W$; $R(W) = -W U'' / U' = 1$.],
  [8], [9], [$"EC" = 100 - 1/2 times "0,04" times 15^2 = "95,5"$.],
  [8], [10], [$"EC" = 200^("0,9") times 100^("0,1") = "186,61"$; prêmio justo $= 10$; prêmio máximo $= 200 - "186,61" = "13,39"$.],
  [8], [11], [A e B diferem de C e D pela troca de uma parcela comum: 89% de chance de R\$ 1 milhão nas duas primeiras, 89% de chance de zero nas duas últimas. Pela independência, a parcela comum não deveria mudar a ordem: quem prefere A a B deve preferir C a D. A escolha típica (A e D) viola o axioma.],
  [9], [1], [$approx "17,3%"$.],
  [9], [2], [Pesos $"75%" slash "25%"$ (variância zero).],
  [9], [3], [$w_1 = "0,8"$, $w_2 = "0,2"$; volatilidade $approx "17,9%"$.],
  [9], [4], [$sigma_p approx "12,2%"$; limite $sqrt("0,0125") approx "11,2%"$.],
  [9], [5], [Pesos $2/3$ e $1/3$; $mu_T approx "9,33%"$, $sigma_T approx "9,43%"$, Sharpe $approx "0,566"$.],
  [9], [6], [$y^* = "0,04" / (4 times "0,0225") approx "44,4%"$.],
  [9], [7], [A melhor combinação de ativos de risco depende só de retornos, riscos e correlações, e é a mesma para todos. A aversão ao risco decide apenas quanto colocar nela e quanto deixar no ativo livre de risco. O gestor monta a carteira de risco; o cliente, ou seu assessor, escolhe a dose.],
  [9], [8], [Toda carteira sem venda a descoberto também está disponível para quem pode vender a descoberto. Um conjunto menor de escolhas não pode conter uma carteira melhor que a melhor do conjunto maior.],
  [10], [1], [$beta = "0,6" times "0,30" / "0,20" = "0,9"$.],
  [10], [2], [$"6%" + "1,4" times "5%" = "13%"$.],
  [10], [3], [$beta_L = "0,9" times [1 + "0,66" times "0,8"] approx "1,375"$.],
  [10], [4], [$2/3 times "0,6" + 1/3 approx "0,733"$.],
  [10], [5], [$"6%" + "4,5%" + "1,0%" - "0,8%" = "10,7%"$.],
  [10], [6], [$R^2 = "0,64" times "0,04" / "0,0625" = "40,96%"$; volatilidade idiossincrática $approx "19,2%"$.],
  [10], [7], [Alfa $= 11 - [6 + "0,9" times 4] = "1,4"$ ponto percentual.],
  [10], [8], [A SML usa o beta, que mede a contribuição de qualquer ativo ao risco do mercado. A CML usa a volatilidade total, e só nas carteiras eficientes todo o risco é sistemático. Um ativo isolado tem risco diversificável, não remunerado, e fica abaixo da CML mesmo quando está corretamente precificado.],
  [10], [9], [O modelo prevê que a carteira de #emph[todos] os ativos é eficiente, e ela não é observável. Um teste com um índice de ações verifica apenas se esse índice é eficiente: a rejeição pode ser culpa do índice, e a aceitação nada prova sobre a carteira verdadeira.],
  [10], [10], [O credor recebe um valor fixo, e toda a variação do resultado operacional recai sobre uma base menor de capital próprio. O mesmo choque nos ativos gera uma variação percentual maior para o acionista: $beta_E = beta_A (1 + D \/ E)$, sem impostos e com dívida sem risco.],
  [11], [1], [A eficiência exige que o retorno #emph[acima do esperado] seja imprevisível. Se o prêmio de risco varia no tempo (maior em recessões, por exemplo), os retornos são em parte previsíveis sem que haja ganho anormal.],
  [11], [2], [$"VR"(10) = "0,045"^2 / (10 times "0,012"^2) approx "1,41"$: autocorrelação positiva.],
  [11], [3], [$"CAR" = "4,0%"$; $t = "4,0" / ("1,2" sqrt(5)) approx "1,49"$ (não significativo a 5%).],
  [11], [4], [$v(150) approx "82,2"$; $v(-150) approx -"185,0"$; aposta: $"0,5" times "82,2" + "0,5" times (-"129,5") approx -"23,6" < 0$, rejeitada.],
  [11], [5], [Posição de $1.600$; perda de $"0,015" times 1.600 = 24$, ou 12% do capital.],
  [11], [6], [É a tendência de vender ganhos cedo e carregar perdas, porque o preço de compra serve de referência. Mitiga-se registrando, na compra, a tese e os critérios de saída, e perguntando a cada revisão: "eu compraria este ativo hoje, a este preço?".],
  [11], [7], [O retorno anormal é medido contra um modelo de risco. Se o modelo omite um fator, um prêmio legítimo aparece como anomalia. O teste rejeita o par (eficiência, modelo), sem dizer qual dos dois falhou.],
  [11], [8], [Implica que a eficiência #emph[perfeita] é impossível, não que os mercados sejam muito ineficientes. Em equilíbrio, os desvios são grandes o bastante apenas para pagar o custo de quem busca informação; para os demais, o mercado é praticamente eficiente.],
  [11], [9], [Risco: empresas de valor sofrem mais em recessões, e o prêmio compensa isso, de modo que deve persistir. Comportamental: investidores extrapolam o crescimento passado e pagam demais por ações de crescimento; o prêmio pode encolher à medida que é explorado.],
  [11], [10], [Adesão automática a um plano de previdência, com direito de saída e aumento gradual da contribuição a cada reajuste salarial. Funciona porque a inércia passa a favorecer a poupança e porque o aumento não reduz o salário já recebido (aversão à perda).],
  [11], [11], [$"0,2" times "0,7"^2 / ("0,2" times "0,7"^2 + "0,8" times "0,5"^2) = "0,098" / "0,298" approx "32,9%"$.],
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
  [12], [11], [Retornos altos atraem concorrentes e tendem a cair. Supor $"ROIC" = "WACC"$ elimina o valor do crescimento perpétuo e evita que uma vantagem incerta, estendida ao infinito, domine o resultado. A hipótese oposta exige uma vantagem competitiva durável e explicitada.],
  [13], [1], [$F = 50 times "1,12" = $ R\$ 56,00. Com $F = 58$: vende o futuro, compra o ativo financiado a 12%; lucro sem risco de R\$ 2,00 por unidade.],
  [13], [2], [$F = 120.000 times ("1,14" / "1,04")^("0,5") approx 125.637$ pontos.],
  [13], [3], [$(5.060 - 5.100) times 50 times 3 = -$ R\$ 6.000 (perda).],
  [13], [4], [$h^* = "0,9" times 20 / 18 = "1,0"$; efetividade $"0,81"$; risco residual $"20%" times sqrt("0,19") approx "8,7%"$.],
  [13], [5], [$"1.500.000" times "0,96" / 50.000 = "28,8" approx 29$ contratos comprados.],
  [13], [6], [$N = "0,9" times "20.000.000" / 125.000 = 144$ contratos vendidos.],
  [13], [7], [PU $= 87."719,30"$; DV01 $approx$ R\$ 7,69; $3.000 / "7,69" approx 390$ contratos.],
  [13], [8], [$"1%" times "2,4" times "5.000.000" = $ R\$ 120.000.],
  [13], [9], [Custo líquido continua de 105% do CDI: com dólar $+"20%"$, a dívida custa $"1,20" times "1,06" - 1 = "27,2%"$, recebido no swap; a empresa paga $"14,7%"$ sobre R\$ 50 milhões.],
  [13], [10], [Os futuros curtos geravam ajustes em dinheiro todos os dias, enquanto o ganho correspondente nos contratos de longo prazo só viria com as entregas, ao longo de anos. Com a queda do petróleo, o caixa saiu antes de entrar; o contango encareceu a rolagem, e a posição foi encerrada no pior momento.],
  [14], [1], [Equilíbrio em 84 e 116; perda máxima de 16 em $S = 100$.],
  [14], [2], [Compare (A) uma call mais $K e^(-r T)$ aplicados à taxa livre de risco com (B) o ativo. No vencimento, A vale $max(S_T, K) >= S_T$. Logo, hoje, $c + K e^(-r T) >= S$, isto é, $c >= S - K e^(-r T)$.],
  [14], [3], [$p = c - S + K e^(-r T) = 4 - 50 + 50 e^(-"0,03") approx "2,52"$.],
  [14], [4], [$q = "0,4667"$; call $approx "4,49"$; delta $approx "0,667"$.],
  [14], [5], [Igual à europeia: 15,59 (call sem dividendos não se exerce antes).],
  [14], [6], [A réplica com ativo e renda fixa reproduz o payoff nos dois estados, seja qual for a chance de cada um, e a opção tem de custar o mesmo que a réplica. A probabilidade real já está refletida no preço $S$. Ela determina, porém, com que frequência cada payoff ocorre e, assim, o ganho médio de quem carrega a posição.],
  [14], [7], [$"0,6368" times (-4) + "0,5" times "0,01876" times 16 approx -"2,40"$.],
  [14], [8], [1.040 ações. Com a alta do ativo o delta das calls aumenta (gama positivo); o lançador precisa comprar mais ativo.],
  [14], [9], [O mercado atribui à cauda esquerda mais probabilidade (ou mais peso, por aversão a quedas) do que a lognormal: é o #emph[skew]. A distribuição neutra ao risco é assimétrica à esquerda. Ela combina probabilidade e prêmio de risco, e não é uma previsão direta da frequência de quedas.],
  [14], [10], [O capital próprio sobe, por ser uma call com vega positivo, e a dívida cai, pois o valor dos ativos não muda. Os acionistas ganham ao trocar projetos seguros por arriscados, à custa dos credores: é a substituição de ativos, que justifica #emph[covenants] e garantias.],
  [15], [1], [VaR 1 dia $approx$ R\$ 104.670 (com $z = "2,326"$); VaR 10 dias $approx$ R\$ 331.000.],
  [15], [2], [$sigma^2 = "0,94" times "0,015"^2 + "0,06" times "0,02"^2 = "0,0002355"$; $sigma approx "1,53%"$.],
  [15], [3], [Cada título: VaR de 95% $= 0$; carteira: VaR $= 100 > 0 + 0$. ES de 95%: 80 cada; 103,2 na carteira (menor que 160): o ES é subaditivo.],
  [15], [4], [Retorno acumulado $-"5,5%"$; #emph[drawdown] máximo de $-"30%"$ (de 1,20 para 0,84).],
  [15], [5], [$sigma_p approx "26,15%"$ a.a. ($"1,65%"$ ao dia); VaR de 95% $approx$ R\$ 54.198; isolados R\$ 24.868 e R\$ 37.302; benefício de R\$ 7.971.],
  [15], [6], [Zona amarela (5 a 9). $P(X >= 7) approx "1,4%"$ se o modelo estiver correto.],
  [15], [7], [O VaR diz a partir de que perda começa a cauda, e nada sobre sua forma. Duas carteiras com o mesmo VaR podem ter perdas médias muito diferentes além dele. O ES mede essa média e é subaditivo; em troca, sua estimativa depende de poucas observações extremas.],
  [15], [8], [$8 / ("0,25" times 4) = 8$ dias; custo $= 1/2 times "40.000.000" times "0,6%" = $ R\$ 120.000.],
  [15], [9], [O componente mede quanto cada posição acrescenta ao risco #emph[da carteira], já com as correlações, e a homogeneidade de grau 1 garante a soma exata (teorema de Euler). O VaR isolado ignora as correlações; a soma só coincide com o total quando todas são iguais a 1.],
  [15], [10], [(i) Alta paralela de 300 pontos-base nos juros nominais e reais, com resgates de 20% do patrimônio. (ii) Choque fiscal: a ponta longa sobe 250 pontos-base, a inflação implícita sobe 150 e o #emph[spread] de negociação das NTN-B longas dobra. Em cada caso, calcule a perda por DV01 e convexidade e o prazo para vender.],
  [16], [1], [Acumulado $+"4%"$; aritmética $"5%"$; geométrica $approx "1,98%"$ por período.],
  [16], [2], [Lucro $20$; capital médio $210$; $R_"MD" approx "9,52%"$.],
  [16], [3], [Sharpe $8 \/ 17 = "0,471"$; Treynor $"8,89%"$; Jensen $15 - [7 + "0,9" times 6] = "2,6%"$; $M^2 = "7%" + "0,471" times "18%" = "15,5%"$. Coerência: $"0,9" times 18% = "16,2%" <= 17%$.],
  [16], [4], [$"ep" = sqrt((1 + "0,32") / 4) approx "0,57"$; $t approx "1,39"$: não se rejeita Sharpe zero.],
  [16], [5], [$"IR" = "0,04" times sqrt(225) = "0,6"$.],
  [16], [6], [$t approx "1,67"$: sugestivo, mas não significativo a 5% (bilateral).],
  [16], [7], [$R_B = "11,5%"$, $R_P = "12,6%"$; alocação $"0,30"$; seleção $"0,50"$; interação $"0,30"$; total $"1,10"$ p.p.],
  [16], [8], [$"1,09"^30 = "13,27"$ contra $"1,075"^30 = "8,75"$: o patrimônio final é $approx "34%"$ menor.],
  [16], [9], [Fundos ruins tendem a fechar e sair da base. A média dos sobreviventes exclui justamente os piores resultados, e superestima o que teria obtido quem escolhesse um fundo ao acaso no início do período.],
  [16], [10], [Sharpe: quando o fundo é todo o patrimônio, ou quase, e o investidor suporta o risco total. Treynor: quando o fundo é uma parcela de uma carteira diversificada, e só o risco sistemático permanece. Um fundo concentrado pode ter bom Treynor e Sharpe ruim.],
  [17], [1], [$y^* = "6%" / (4 times "0,04") = "37,5%"$.],
  [17], [2], [Risco total desejado $= 1.000 times "0,05" / (5 times "0,0324") approx "308,6"$; $"308,6" / 400 approx "77,2%"$ do patrimônio financeiro.],
  [17], [3], [$Pi_1 = "2,5" times "0,0625" times "0,5" = "7,81%"$; $Pi_2 = "2,5" times "0,01" times "0,5" = "1,25%"$.],
  [17], [4], [Pesos $prop 1 / sigma$: $"14,3%"$, $"28,6%"$ e $"57,1%"$.],
  [17], [5], [Individual: $"8%" - "3,125%" = "4,875%"$; carteira: $"8%" - "1,5625%" = "6,44%"$; bônus de $approx "1,56"$ p.p.],
  [17], [6], [$E_0 = 3 times 40 = 120$. Após $-"20%"$: risco $= 96$, $V = 176$, folga $16$, alvo $48$: vender $48$.],
  [17], [7], [Se a meta exige menos que o retorno esperado da carteira conservadora, o que pode dar errado é a dispersão, e a menor volatilidade reduz a chance de ficar abaixo. Para metas ambiciosas ocorre o contrário: só a dispersão torna o alvo alcançável.],
  [17], [8], [Realizando todo ano: $"1,068"^15 = "2,68"$; pagando no fim: $1 + ("1,08"^15 - 1) times "0,85" = "2,85"$, cerca de 6,1% a mais.],
  [17], [9], [Capacidade é o quanto se pode perder sem comprometer os objetivos; disposição é o quanto se tolera perder sem abandonar o plano. Exemplo: um herdeiro jovem, com grande patrimônio e poucas despesas, que se desfaz de tudo a cada queda. Vale o menor dos dois.],
  [17], [10], [Vende-se o que subiu e compra-se o que caiu, o que rende quando os preços relativos voltam. Tende a perder quando uma classe supera a outra por anos seguidos, pois se reduz repetidamente a posição vencedora.],
  [17], [11], [$f^* = "0,6" - "0,4" = "20%"$, com $g = "0,6" ln "1,2" + "0,4" ln "0,8" approx "2,01%"$; segundo caso, $f^* = (2 times "0,4" - "0,6") / 2 = "10%"$.],
  [17], [12], [$f^* = "0,08" / "0,04" = 2$; crescimento em excesso $= 2 times "0,08" - 4 times "0,04" / 2 = "8%"$; meia Kelly ($f = 1$): $"0,08" - "0,02" = "6%"$, isto é, 75% do máximo.],
  [18], [1], [Ativo e dinheiro só trocam de mãos juntos: ninguém entrega sem receber. Mas, se a contraparte falhar, a operação não se completa, e a parte inocente fica sem o dinheiro ou o ativo com que contava naquele dia e precisa repor a posição a outro preço.],
  [18], [2], [Bruto $= 150$. Líquido: A recebe 10; B recebe 20; C paga 20; D paga 10. Liquidez necessária $= 30$, economia de 80%.],
  [18], [3], [$"2,326" times "1,5%" times sqrt(3) times "2.000.000" approx$ R\$ 120.864.],
  [18], [4], [Preço médio $= 32$. Grupamento 5 para 1: 60 ações a R\$ 160.],
  [18], [5], [Cota $= "1,50"$; $90.000 / "1,50" = 60.000$ cotas.],
  [18], [6], [A conversão define a data da cota usada; a liquidação, o dia em que o dinheiro chega. Com conversão em D+30, o cotista já decidiu sair, mas segue exposto à variação da cota por trinta dias, sem poder desistir em muitos regulamentos.],
  [18], [7], [Passos: extrair as bases na mesma data; padronizar identificadores; comparar quantidade e valor com tolerância; classificar as quebras; corrigir na origem e acompanhar o prazo. Causas: operação em liquidação, evento corporativo não processado, erro de cadastro ou de preço.],
  [18], [8], [O mesmo operador negociava e controlava o registro e a liquidação das próprias operações. Pôde, assim, esconder perdas em uma conta de erros. Com áreas independentes, a primeira conciliação ou a primeira chamada de margem sem explicação teria exposto o problema.],
  [18], [9], [Taxa de quebras (quebras sobre posições conciliadas): mede a qualidade dos processos na origem. Idade das pendências: mede a capacidade de resolver. Uma taxa baixa com pendências antigas indica problemas conhecidos e não tratados.],
  [18], [10], [Com um dia a menos entre o negócio e a troca, há menos tempo para a contraparte falhar e para o preço se mover, e as margens caem. Em troca, confirmação, câmbio, empréstimo de ativos e correção de erros têm de caber em poucas horas.],
  [19], [1], [O consultor é pago pelo cliente e deve colocar o interesse dele em primeiro lugar. O distribuidor é pago pela venda e deve garantir que o produto seja adequado ao perfil, não que seja o melhor. O conflito é maior no segundo caso, porque a remuneração varia com o produto vendido.],
  [19], [2], [R\$ 800 mil: varejo (abaixo de R\$ 1 milhão); R\$ 2 milhões: qualificado (abaixo de R\$ 10 milhões).],
  [19], [3], [$("0,95" times "0,002") / ("0,95" times "0,002" + "0,03" times "0,998") approx "5,97%"$.],
  [19], [4], [Spread $= mu times 20$: 2 (para $mu = "10%"$) e 10 (para $mu = "50%"$).],
  [19], [5], [$3 + 3 + 1 = 7$: risco alto.],
  [19], [6], [Colocação: aporte em conta de corretora com dinheiro de origem ilícita, por meio de terceiros. Ocultação: compras e vendas sucessivas entre contas e fundos ligados, a preços fora do mercado. Integração: resgate dos recursos como "ganho em bolsa" e compra de bens em nome próprio.],
  [19], [7], [O cliente avisado pode retirar os recursos, destruir provas ou mudar de instituição antes de qualquer investigação. O aviso também expõe os funcionários e frustra eventuais ordens de bloqueio.],
  [19], [8], [#emph[Spoofing]: enviar ordens sem intenção de executá-las para simular oferta ou demanda; distorce o preço e prejudica quem negocia contra um livro falso. #emph[Front running]: negociar antes da ordem de um cliente que moverá o preço; prejudica o próprio cliente, que executa a um preço pior.],
  [19], [9], [Primeira linha: o gestor respeita os limites da carteira e registra as operações. Segunda: risco e #emph[compliance] definem os limites e monitoram os desenquadramentos. Terceira: a auditoria interna testa se as duas primeiras funcionam e reporta à alta administração.],
  [19], [10], [A resposta depende do momento do mercado, do enquadramento da pergunta e do que o cliente acha que se espera dele, e mede intenção, não comportamento. A conduta em quedas passadas é evidência melhor, quando existe.],
  [19], [11], [Vantagem $= 50.000 times (26 - 20) = "R$ 300.000"$; multa de até $3 times "R$ 300.000" = "R$ 900.000"$ (além da pena de reclusão de 1 a 5 anos). A multa proporcional à vantagem acompanha o ganho do infrator: tira o lucro e o desencoraja, em vez de variar com o volume negociado, que nada diz sobre o benefício obtido.],
  [20], [1], [Pela regra curta, em taxas anuais: CDB: $"14,65%" times "0,80" = "11,72%"$; LCI: $"0,92" times "14,65%" = "13,48%"$. Equivalente: $"0,92" / "0,80" = "115%"$ do CDI. Com retenção de 5%: $"0,95" times "13,48%" = "12,80%"$, e o equivalente cai a $"0,874" / "0,80" = "109,25%"$ do CDI. Pela conta exata, com 138 dias úteis e capitalização diária: 11,65%, 13,40% e 12,71% ao ano; equivalentes de 114,0% e 108,6%.],
  [20], [2], [Anual: $"1,068"^15 = "2,68"$; diferido: $1 + ("1,08"^15 - 1) times "0,85" = "2,85"$.],
  [20], [3], [Real antes: $"1,12" / "1,06" - 1 = "5,66%"$; depois: $"1,102" / "1,06" - 1 = "3,96%"$; alíquota efetiva real de 30%.],
  [20], [4], [Vendas de R\$ 25.000: imposto de $"15%" times 2.500 = $ R\$ 375. Vendas de R\$ 15.000: isento.],
  [20], [5], [Base $= 8.000 - 3.000 = 5.000$; imposto $= $ R\$ 750.],
  [20], [6], [R\$ 8.250 contra R\$ 8.500.],
  [20], [7], [$30.000 times "27,5%" = $ R\$ 8.250 (se dentro do limite de 12%).],
  [20], [8], [No PGBL o imposto incide sobre todo o resgate; no VGBL, só sobre os rendimentos. O VGBL é mais indicado a quem usa a declaração simplificada, não tem imposto a deduzir ou já atingiu os 12% da renda tributável.],
  [20], [9], [O come-cotas cobra, em maio e novembro, parte do imposto que só seria devido no resgate, e no fim descontam-se os valores já pagos: a alíquota sobre o ganho é a mesma. Mas o dinheiro recolhido antes deixa de render, e o patrimônio final é menor, tanto mais quanto maiores o prazo e o retorno.],
  [20], [10], [A isenção pode ser revogada (como a das LCI e LCA emitidas a partir de 2027), e parte dela já está no preço: títulos isentos pagam taxa bruta menor. Se a vantagem desaparecer, restam o risco de crédito, a baixa liquidez e a perda de valor na marcação. A estratégia deve fazer sentido também sem o benefício.],
)

== Apêndice D --- Referências

A lista reúne as obras citadas no texto e algumas leituras de apoio, em ordem alfabética. Dos 135 registros, 100 artigos foram conferidos contra a base Crossref (título, periódico, ano, volume e número); os demais (livros, relatórios e clássicos antigos) tiveram o título e o ano localizados no Crossref, em geral por reedição, e sua paginação original não foi conferida. Confira volume, ano e páginas antes de citar.

- Akerlof, G. (1970). The market for lemons: quality uncertainty and the market mechanism. #emph[Quarterly Journal of Economics], 84(3).
- Amihud, Y.; Mendelson, H. (1986). Asset pricing and the bid-ask spread. #emph[Journal of Financial Economics], 17(2).
- Arcand, J.-L.; Berkes, E.; Panizza, U. (2015). Too much finance? #emph[Journal of Economic Growth], 20(2).
- Arrow, K. (1965). #emph[Aspects of the Theory of Risk-Bearing]. Helsinki: Yrjö Jahnsson Foundation.
- Artzner, P.; Delbaen, F.; Eber, J.-M.; Heath, D. (1999). Coherent measures of risk. #emph[Mathematical Finance], 9(3).
- Baker, M.; Wurgler, J. (2006). Investor sentiment and the cross-section of stock returns. #emph[Journal of Finance], 61(4).
- Ball, R.; Brown, P. (1968). An empirical evaluation of accounting income numbers. #emph[Journal of Accounting Research], 6(2).
- Barber, B.; Odean, T. (2000). Trading is hazardous to your wealth: the common stock investment performance of individual investors. #emph[Journal of Finance], 55(2).
- Barberis, N.; Shleifer, A.; Vishny, R. (1998). A model of investor sentiment. #emph[Journal of Financial Economics], 49(3).
- Barras, L.; Scaillet, O.; Wermers, R. (2010). False discoveries in mutual fund performance: measuring luck in estimated alphas. #emph[Journal of Finance], 65(1).
- Benartzi, S.; Thaler, R. (1995). Myopic loss aversion and the equity premium puzzle. #emph[Quarterly Journal of Economics], 110(1).
- Bengen, W. (1994). Determining withdrawal rates using historical data. #emph[Journal of Financial Planning], 7(4).
- Bernard, V.; Thomas, J. (1989). Post-earnings-announcement drift: delayed price response or risk premium? #emph[Journal of Accounting Research], 27 (suplemento).
- Black, F. (1972). Capital market equilibrium with restricted borrowing. #emph[Journal of Business], 45(3).
- Black, F.; Jensen, M.; Scholes, M. (1972). The capital asset pricing model: some empirical tests. In: Jensen, M. (org.), #emph[Studies in the Theory of Capital Markets]. Nova York: Praeger.
- Black, F.; Litterman, R. (1992). Global portfolio optimization. #emph[Financial Analysts Journal], 48(5).
- Black, F.; Scholes, M. (1973). The pricing of options and corporate liabilities. #emph[Journal of Political Economy], 81(3).
- Blume, M. (1971). On the assessment of risk. #emph[Journal of Finance], 26(1).
- Bodie, Z.; Kane, A.; Marcus, A. #emph[Investimentos]. Edição em português.
- Bodie, Z.; Merton, R.; Samuelson, W. (1992). Labor supply flexibility and portfolio choice in a life cycle model. #emph[Journal of Economic Dynamics and Control], 16(3-4).
- Bollerslev, T. (1986). Generalized autoregressive conditional heteroskedasticity. #emph[Journal of Econometrics], 31(3).
- Brealey, R.; Myers, S.; Allen, F. #emph[Principles of Corporate Finance]. Nova York: McGraw-Hill.
- Brinson, G.; Hood, L.; Beebower, G. (1986). Determinants of portfolio performance. #emph[Financial Analysts Journal], 42(4).
- Campbell, J.; Shiller, R. (1988). The dividend-price ratio and expectations of future dividends and discount factors. #emph[Review of Financial Studies], 1(3).
- Campbell, J.; Shiller, R. (1991). Yield spreads and interest rate movements: a bird's eye view. #emph[Review of Economic Studies], 58(3).
- Carhart, M. (1997). On persistence in mutual fund performance. #emph[Journal of Finance], 52(1).
- Carr, P.; Wu, L. (2009). Variance risk premiums. #emph[Review of Financial Studies], 22(3).
- Chopra, V.; Ziemba, W. (1993). The effect of errors in means, variances, and covariances on optimal portfolio choice. #emph[Journal of Portfolio Management], 19(2).
- Christoffersen, P. (1998). Evaluating interval forecasts. #emph[International Economic Review], 39(4).
- Cochrane, J. (2008). The dog that did not bark: a defense of return predictability. #emph[Review of Financial Studies], 21(4).
- Cochrane, J.; Piazzesi, M. (2005). Bond risk premia. #emph[American Economic Review], 95(1).
- Comitê de Pagamentos e Infraestruturas de Mercado (CPMI) e IOSCO (2012). #emph[Principles for Financial Market Infrastructures]. Basileia: Banco de Compensações Internacionais.
- Cox, J.; Ingersoll, J.; Ross, S. (1981). The relation between forward prices and futures prices. #emph[Journal of Financial Economics], 9(4).
- Cox, J.; Ross, S.; Rubinstein, M. (1979). Option pricing: a simplified approach. #emph[Journal of Financial Economics], 7(3).
- Damodaran, A. #emph[Investment Valuation]. Hoboken: Wiley.
- Daniel, K.; Hirshleifer, D.; Subrahmanyam, A. (1998). Investor psychology and security market under- and overreactions. #emph[Journal of Finance], 53(6).
- Das, S.; Markowitz, H.; Scheid, J.; Statman, M. (2010). Portfolio optimization with mental accounts. #emph[Journal of Financial and Quantitative Analysis], 45(2).
- De Bondt, W.; Thaler, R. (1985). Does the stock market overreact? #emph[Journal of Finance], 40(3).
- De Long, J. B.; Shleifer, A.; Summers, L.; Waldmann, R. (1990). Noise trader risk in financial markets. #emph[Journal of Political Economy], 98(4).
- DeMiguel, V.; Garlappi, L.; Uppal, R. (2009). Optimal versus naive diversification: how inefficient is the 1/N portfolio strategy? #emph[Review of Financial Studies], 22(5).
- Diamond, D. (1984). Financial intermediation and delegated monitoring. #emph[Review of Economic Studies], 51(3).
- Diamond, D.; Dybvig, P. (1983). Bank runs, deposit insurance, and liquidity. #emph[Journal of Political Economy], 91(3).
- Diebold, F.; Li, C. (2006). Forecasting the term structure of government bond yields. #emph[Journal of Econometrics], 130(2).
- Dixit, A.; Pindyck, R. (1994). #emph[Investment under Uncertainty]. Princeton: Princeton University Press.
- Dupire, B. (1994). Pricing with a smile. #emph[Risk], 7(1).
- Elton, E.; Gruber, M. (1977). Risk reduction and portfolio size: an analytical solution. #emph[Journal of Business], 50(4).
- Elton, E.; Gruber, M.; Agrawal, D.; Mann, C. (2001). Explaining the rate spread on corporate bonds. #emph[Journal of Finance], 56(1).
- Engle, R. (1982). Autoregressive conditional heteroscedasticity with estimates of the variance of United Kingdom inflation. #emph[Econometrica], 50(4).
- Evans, J.; Archer, S. (1968). Diversification and the reduction of dispersion: an empirical analysis. #emph[Journal of Finance], 23(5).
- Fama, E. (1970). Efficient capital markets: a review of theory and empirical work. #emph[Journal of Finance], 25(2).
- Fama, E. (1984). Forward and spot exchange rates. #emph[Journal of Monetary Economics], 14(3).
- Fama, E.; Bliss, R. (1987). The information in long-maturity forward rates. #emph[American Economic Review], 77(4).
- Fama, E.; Fisher, L.; Jensen, M.; Roll, R. (1969). The adjustment of stock prices to new information. #emph[International Economic Review], 10(1).
- Fama, E.; French, K. (1992). The cross-section of expected stock returns. #emph[Journal of Finance], 47(2).
- Fama, E.; French, K. (1993). Common risk factors in the returns on stocks and bonds. #emph[Journal of Financial Economics], 33(1).
- Fama, E.; French, K. (2010). Luck versus skill in the cross-section of mutual fund returns. #emph[Journal of Finance], 65(5).
- Fama, E.; French, K. (2015). A five-factor asset pricing model. #emph[Journal of Financial Economics], 116(1).
- Fama, E.; MacBeth, J. (1973). Risk, return, and equilibrium: empirical tests. #emph[Journal of Political Economy], 81(3).
- Fisher, I. (1930). #emph[The Theory of Interest]. Nova York: Macmillan.
- Frazzini, A.; Pedersen, L. (2014). Betting against beta. #emph[Journal of Financial Economics], 111(1).
- French, K.; Poterba, J. (1991). Investor diversification and international equity markets. #emph[American Economic Review], 81(2).
- Friedman, M. (1968). The role of monetary policy. #emph[American Economic Review], 58(1).
- Gibbons, M.; Ross, S.; Shanken, J. (1989). A test of the efficiency of a given portfolio. #emph[Econometrica], 57(5).
- Glosten, L.; Milgrom, P. (1985). Bid, ask and transaction prices in a specialist market with heterogeneously informed traders. #emph[Journal of Financial Economics], 14(1).
- Grinold, R. (1989). The fundamental law of active management. #emph[Journal of Portfolio Management], 15(3).
- Grossman, S.; Stiglitz, J. (1980). On the impossibility of informationally efficient markets. #emph[American Economic Review], 70(3).
- Hamada, R. (1972). The effect of the firm's capital structure on the systematic risk of common stocks. #emph[Journal of Finance], 27(2).
- Harvey, C.; Liu, Y.; Zhu, H. (2016). ... and the cross-section of expected returns. #emph[Review of Financial Studies], 29(1).
- Hayek, F. (1945). The use of knowledge in society. #emph[American Economic Review], 35(4).
- Henriksson, R.; Merton, R. (1981). On market timing and investment performance II: statistical procedures for evaluating forecasting skills. #emph[Journal of Business], 54(4).
- Heston, S. (1993). A closed-form solution for options with stochastic volatility with applications to bond and currency options. #emph[Review of Financial Studies], 6(2).
- Hong, H.; Stein, J. (1999). A unified theory of underreaction, momentum trading, and overreaction in asset markets. #emph[Journal of Finance], 54(6).
- Hull, J. #emph[Options, Futures, and Other Derivatives]. Pearson.
- Ibbotson, R.; Kaplan, P. (2000). Does asset allocation policy explain 40, 90, or 100 percent of performance? #emph[Financial Analysts Journal], 56(1).
- Jegadeesh, N.; Titman, S. (1993). Returns to buying winners and selling losers: implications for stock market efficiency. #emph[Journal of Finance], 48(1).
- Jensen, M. (1968). The performance of mutual funds in the period 1945-1964. #emph[Journal of Finance], 23(2).
- Jensen, M.; Meckling, W. (1976). Theory of the firm: managerial behavior, agency costs and ownership structure. #emph[Journal of Financial Economics], 3(4).
- Kahneman, D.; Tversky, A. (1979). Prospect theory: an analysis of decision under risk. #emph[Econometrica], 47(2).
- Kelly, J. (1956). A new interpretation of information rate. #emph[Bell System Technical Journal], 35(4).
- Kindleberger, C. (1978). #emph[Manias, Panics, and Crashes]. Nova York: Basic Books.
- King, R.; Levine, R. (1993). Finance and growth: Schumpeter might be right. #emph[Quarterly Journal of Economics], 108(3).
- Kydland, F.; Prescott, E. (1977). Rules rather than discretion: the inconsistency of optimal plans. #emph[Journal of Political Economy], 85(3).
- Kyle, A. (1985). Continuous auctions and insider trading. #emph[Econometrica], 53(6).
- Laibson, D. (1997). Golden eggs and hyperbolic discounting. #emph[Quarterly Journal of Economics], 112(2).
- Lamont, O.; Thaler, R. (2003). Can the market add and subtract? Mispricing in tech stock carve-outs. #emph[Journal of Political Economy], 111(2).
- Ledoit, O.; Wolf, M. (2004). A well-conditioned estimator for large-dimensional covariance matrices. #emph[Journal of Multivariate Analysis], 88(2).
- Lintner, J. (1965). The valuation of risk assets and the selection of risky investments in stock portfolios and capital budgets. #emph[Review of Economics and Statistics], 47(1).
- Litterman, R.; Scheinkman, J. (1991). Common factors affecting bond returns. #emph[Journal of Fixed Income], 1(1).
- Lo, A. (2002). The statistics of Sharpe ratios. #emph[Financial Analysts Journal], 58(4).
- Lo, A. (2004). The adaptive markets hypothesis. #emph[Journal of Portfolio Management], 30(5).
- Lo, A.; MacKinlay, A. C. (1988). Stock market prices do not follow random walks: evidence from a simple specification test. #emph[Review of Financial Studies], 1(1).
- Madrian, B.; Shea, D. (2001). The power of suggestion: inertia in 401(k) participation and savings behavior. #emph[Quarterly Journal of Economics], 116(4).
- Malkiel, B. (1962). Expectations, bond prices, and the term structure of interest rates. #emph[Quarterly Journal of Economics], 76(2).
- Mandelbrot, B. (1963). The variation of certain speculative prices. #emph[Journal of Business], 36(4).
- Manne, H. (1966). #emph[Insider Trading and the Stock Market]. Nova York: Free Press.
- Markowitz, H. (1952). Portfolio selection. #emph[Journal of Finance], 7(1).
- Mehra, R.; Prescott, E. (1985). The equity premium: a puzzle. #emph[Journal of Monetary Economics], 15(2).
- Merton, R. (1971). Optimum consumption and portfolio rules in a continuous-time model. #emph[Journal of Economic Theory], 3(4).
- Merton, R. (1973). Theory of rational option pricing. #emph[Bell Journal of Economics and Management Science], 4(1).
- Merton, R. (1974). On the pricing of corporate debt: the risk structure of interest rates. #emph[Journal of Finance], 29(2).
- Merton, R. (1976). Option pricing when underlying stock returns are discontinuous. #emph[Journal of Financial Economics], 3(1-2).
- Michaud, R. (1989). The Markowitz optimization enigma: is "optimized" optimal? #emph[Financial Analysts Journal], 45(1).
- Modigliani, F.; Miller, M. (1958). The cost of capital, corporation finance and the theory of investment. #emph[American Economic Review], 48(3).
- Modigliani, F.; Sutch, R. (1966). Innovations in interest rate policy. #emph[American Economic Review], 56(1-2).
- Mossin, J. (1966). Equilibrium in a capital asset market. #emph[Econometrica], 34(4).
- Myers, S.; Majluf, N. (1984). Corporate financing and investment decisions when firms have information that investors do not have. #emph[Journal of Financial Economics], 13(2).
- Nelson, C.; Siegel, A. (1987). Parsimonious modeling of yield curves. #emph[Journal of Business], 60(4).
- von Neumann, J.; Morgenstern, O. (1944). #emph[Theory of Games and Economic Behavior]. Princeton: Princeton University Press.
- Odean, T. (1998). Are investors reluctant to realize their losses? #emph[Journal of Finance], 53(5).
- Pedersen, L. (2015). #emph[Efficiently Inefficient: How Smart Money Invests and Market Prices Are Determined]. Princeton: Princeton University Press.
- Phelps, E. (1967). Phillips curves, expectations of inflation and optimal unemployment over time. #emph[Economica], 34(135).
- Pratt, J. (1964). Risk aversion in the small and in the large. #emph[Econometrica], 32(1-2).
- Rajan, R.; Zingales, L. (1998). Financial dependence and growth. #emph[American Economic Review], 88(3).
- Redington, F. (1952). Review of the principles of life-office valuations. #emph[Journal of the Institute of Actuaries], 78(3).
- Reinhart, C.; Rogoff, K. (2009). #emph[This Time Is Different: Eight Centuries of Financial Folly]. Princeton: Princeton University Press.
- Rogoff, K. (1985). The optimal degree of commitment to an intermediate monetary target. #emph[Quarterly Journal of Economics], 100(4).
- Roll, R. (1977). A critique of the asset pricing theory's tests, parte I: on past and potential testability of the theory. #emph[Journal of Financial Economics], 4(2).
- Ross, S. (1976). The arbitrage theory of capital asset pricing. #emph[Journal of Economic Theory], 13(3).
- Rothschild, M.; Stiglitz, J. (1970). Increasing risk: I. A definition. #emph[Journal of Economic Theory], 2(3).
- Rubinstein, M. (1994). Implied binomial trees. #emph[Journal of Finance], 49(3).
- Samuelson, P. (1965). Proof that properly anticipated prices fluctuate randomly. #emph[Industrial Management Review], 6(2).
- Sargent, T.; Wallace, N. (1981). Some unpleasant monetarist arithmetic. #emph[Federal Reserve Bank of Minneapolis Quarterly Review], 5(3).
- Sharpe, W. (1964). Capital asset prices: a theory of market equilibrium under conditions of risk. #emph[Journal of Finance], 19(3).
- Sharpe, W. (1966). Mutual fund performance. #emph[Journal of Business], 39(1, parte 2, suplemento).
- Sharpe, W. (1992). Asset allocation: management style and performance measurement. #emph[Journal of Portfolio Management], 18(2).
- Shefrin, H.; Statman, M. (1985). The disposition to sell winners too early and ride losers too long: theory and evidence. #emph[Journal of Finance], 40(3).
- Shiller, R. (1981). Do stock prices move too much to be justified by subsequent changes in dividends? #emph[American Economic Review], 71(3).
- Shleifer, A.; Vishny, R. (1997). The limits of arbitrage. #emph[Journal of Finance], 52(1).
- Stiglitz, J.; Weiss, A. (1981). Credit rationing in markets with imperfect information. #emph[American Economic Review], 71(3).
- Svensson, L. (1994). Estimating and interpreting forward interest rates: Sweden 1992-1994. #emph[NBER Working Paper], 4871.
- Taylor, J. (1993). Discretion versus policy rules in practice. #emph[Carnegie-Rochester Conference Series on Public Policy], 39.
- Tobin, J. (1958). Liquidity preference as behavior toward risk. #emph[Review of Economic Studies], 25(2).
- Treynor, J. (1965). How to rate management of investment funds. #emph[Harvard Business Review], 43(1).
- Treynor, J.; Mazuy, K. (1966). Can mutual funds outguess the market? #emph[Harvard Business Review], 44(4).
- Tversky, A.; Kahneman, D. (1992). Advances in prospect theory: cumulative representation of uncertainty. #emph[Journal of Risk and Uncertainty], 5(4).

== Apêndice E --- Estudos de caso brasileiros

#atencao[
  Os fatos abaixo vêm de fontes secundárias (imprensa econômica, comunicados e documentos oficiais citados nas notícias) consultadas em dezembro de 2026, e alguns valores variam conforme a fonte e a data. Os casos ilustram os conceitos do livro; para qualquer uso formal, confira os documentos oficiais. Nenhuma afirmação sobre responsabilidade individual está feita: processos citados estão em andamento ou seguem as versões das partes.
]

=== E.1 O Plano Real, a âncora cambial e a adoção das metas (1994 a 1999)

#strong[O que aconteceu.] Antes do Plano Real, a inflação brasileira chegou a cerca de 2.500% em 1993 (IPCA de 2.477%, conforme a série do Banco Central) e a perto de 5.000% acumulados em 12 meses até junho de 1994. O plano usou uma fase de indexação universal por uma unidade de conta, a URV, e, em 1º de julho de 1994, converteu-a na nova moeda, o real, à paridade de 1 real por 1 URV. Em outubro de 1994, o governo passou a ancorar os preços no câmbio, com bandas assimétricas. Em janeiro de 1999, o Banco Central abandonou o regime de bandas, e o real passou a flutuar; em junho de 1999, adotou-se o regime de metas para a inflação (Decreto 3.088).

#strong[Mecanismo econômico.] Uma âncora cambial empresta à política anti-inflacionária a credibilidade do câmbio fixo, mas, com mobilidade de capitais, a política monetária deixa de ser independente (o #emph[trilema], Capítulo 3): para defender a banda, os juros tiveram de subir diante de choques externos, e as reservas foram consumidas. A transição ao regime de metas trocou a âncora cambial por uma âncora de expectativas, apoiada em um banco central com objetivo explícito.

#strong[Ligações.] Capítulo 3 (trilema, metas, inconsistência temporal), Capítulo 4 (taxas reais em alta inflação, tributação nominal), Capítulo 6 (curva de juros e prêmio de prazo).

#strong[Questões.] (1) Por que o regime de bandas cambiais é incompatível, a longo prazo, com juros determinados por objetivos internos? (2) Que papel desempenhou a credibilidade na redução do custo de desinflação? (3) Como a tributação sobre ganhos nominais corrói o retorno real em alta inflação (Capítulo 20)?

=== E.2 Sadia e Aracruz: derivativos cambiais na crise de 2008

#strong[O que aconteceu.] No segundo semestre de 2008, o real, que vinha se valorizando, desvalorizou-se de forma abrupta: o dólar de venda foi de R\$ 1,56 (1º de agosto) a R\$ 2,50 (5 de dezembro), alta de cerca de 60%, segundo a série do Banco Central. A Sadia registrou prejuízo líquido de R\$ 2,48 bilhões no ano, o primeiro em décadas, atribuído a perdas com derivativos e à desvalorização; a Aracruz registrou prejuízo líquido de R\$ 4,1 bilhões, com perdas em derivativos de cerca de US\$ 2,1 bilhões, segundo a imprensa econômica. Ambas tinham posições em derivativos cambiais exóticos com alavancagem assimétrica.

#strong[Mecanismo econômico.] Uma exportadora com receita em dólares está #emph[comprada] em dólar e se protege vendendo dólar a termo. Contratos que embutem a venda de opções e multiplicam o nocional quando o real se desvaloriza transformam proteção em especulação: ganhos pequenos e limitados enquanto o real se valoriza, e perdas grandes quando o câmbio sobe (a distribuição de resultados de quem vende opções, Capítulo 14). Ao mesmo tempo, as chamadas de margem e o encarecimento do crédito pressionaram a liquidez (Capítulo 13).

#strong[Ligações.] Capítulos 13 e 14 (hedge, opções, risco de base, liquidez de financiamento), Capítulo 15 (estresse), Capítulo 19 (governança e divulgação de derivativos).

#strong[Questões.] (1) Desenhe o resultado de uma empresa com receita em dólares que vende dólar a termo: é um #emph[hedge]? (2) Como o acréscimo de uma opção vendida muda o perfil de resultado? (3) Que limites e que relatórios de risco a diretoria deveria exigir?

=== E.3 O Joesley Day (18 de maio de 2017)

#strong[O que aconteceu.] Na noite de 17 de maio de 2017, divulgou-se uma gravação envolvendo o então Presidente da República. No dia seguinte, o Ibovespa caiu cerca de 8,8% (fechou em 61.597 pontos), a maior queda diária desde outubro de 2008, e o #emph[circuit breaker] foi acionado pela primeira vez desde 2008, suspendendo a negociação por 30 minutos; o dólar à vista subiu entre 8% e 9%, conforme a cotação (a de venda do Banco Central foi de R\$ 3,11 para R\$ 3,38).

#strong[Mecanismo econômico.] Notícia política com efeito sobre expectativas de reformas e de juros gerou revisão abrupta de preços. Com volatilidade diária de 1,2% (valor hipotético), uma queda de 8,8% equivale a 7,3 desvios-padrão: sob a normal, a probabilidade é de cerca de $"1,1" times 10^(-13)$, ou um dia em cada 35 bilhões de anos; sob uma $t$ de Student com 4 graus de liberdade e mesma variância, é de $"2,4" times 10^(-4)$, um dia em cerca de 16 anos. As caudas pesadas (Capítulos 8 e 15) tornam esses dias parte esperada do processo.

#strong[Ligações.] Capítulos 8 e 15 (caudas pesadas, VaR e ES, estresse), Capítulo 11 (reação de preços a informação), Capítulo 18 (mecanismos de proteção do mercado).

#strong[Questões.] (1) Por que o VaR paramétrico normal falha em dias como esse? (2) O que um teste de estresse histórico de maio de 2017 mostraria a um gestor de ações? (3) Qual o papel do #emph[circuit breaker] na liquidez e no risco de pânico?

=== E.4 Americanas (2023)

#strong[O que aconteceu.] Em janeiro de 2023, a Americanas comunicou inconsistências contábeis de cerca de R\$ 20 bilhões, associadas à contabilização de operações de risco sacado (com data-base de 30/9/2022), e poucos dias depois pediu recuperação judicial, com créditos estimados em R\$ 43 bilhões (conforme a CVM); os bancos eram os principais credores. Em 2024, um comitê independente da própria empresa concluiu que o resultado fora inflado em cerca de R\$ 25,3 bilhões, por lançamentos indevidos em fornecedores, contratos fictícios de verba de propaganda cooperada e operações de risco sacado, e a CVM abriu inquéritos e processos administrativos, inclusive sobre a atuação de auditores independentes; as partes contestam as acusações, e os processos seguem em andamento.

#strong[Mecanismo econômico.] A assimetria de informação (Capítulo 1) é o núcleo: o mercado de crédito precificava a Americanas por demonstrações que não refletiam a alavancagem real. Quando a informação mudou, o preço das ações e dos títulos caiu de forma abrupta, ocorreu o vencimento antecipado de dívidas e a recuperação judicial (Capítulo 7). Credores com garantia real e quirografários são tratados de forma distinta na falência (art. 83 da Lei 11.101, Capítulo 7), e o FGC não cobre debêntures (Capítulo 2).

#strong[Ligações.] Capítulo 1 (assimetria de informação), Capítulo 7 (crédito privado, covenants, recuperação judicial), Capítulo 12 (avaliação com dados contábeis), Capítulo 19 (deveres de informação, auditoria e supervisão).

#strong[Questões.] (1) Que sinais de alerta a análise de crédito poderia ter detectado em um balanço com risco sacado? (2) Como a classe do credor altera a recuperação esperada? (3) Que papel têm auditores e a CVM na redução da assimetria de informação?

=== E.5 O Banco Master e o Fundo Garantidor de Créditos (2025 e 2026)

#strong[O que aconteceu.] O Banco Central decretou a liquidação extrajudicial do Banco Master em 18 de novembro de 2025. O FGC estimou um desembolso de cerca de R\$ 40,6 bilhões (as notícias da época falavam em até R\$ 41 bilhões) para cobrir os depósitos garantidos (até R\$ 250 mil por CPF ou CNPJ), o maior da história do fundo; até 29 de janeiro de 2026, tinha pago R\$ 32,5 bilhões a cerca de 580 mil credores. Em 2026, o CMN endureceu as regras de captação de bancos com a garantia do FGC.

#strong[Mecanismo econômico.] A garantia limitada a R\$ 250 mil por instituição torna o depósito bancário quase livre de risco de crédito para o investidor, que, em consequência, procura a maior taxa sem avaliar a solidez do banco: o #emph[risco moral] do seguro de depósitos (Capítulo 1). Um banco de risco elevado pode captar a custo baixo porque o FGC, financiado por todos os bancos, assume a perda: por isso as regras de captação e de contribuição são ajustadas ao risco.

#strong[Ligações.] Capítulo 1 (corridas, risco moral), Capítulo 2 (FGC e supervisão), Capítulo 7 (crédito privado, FGC e limites), Capítulo 19 (distribuição e suitability: recomendar produtos bancários).

#strong[Questões.] (1) Por que a regra por CPF e por instituição incentiva a pulverização de depósitos? (2) Como a captação de bancos com garantia do FGC pode induzir assunção excessiva de risco? (3) Que dever tem o distribuidor ao oferecer um CDB de alta taxa a um cliente com perfil conservador?


=== E.6 O Plano Collor e o bloqueio dos ativos financeiros (1990)

#strong[O que aconteceu.] Em 16 de março de 1990, o governo editou o Plano Collor, que trocou a moeda (do cruzado novo ao cruzeiro) e bloqueou, por 18 meses, os saldos de contas correntes, depósitos de poupança e outras aplicações financeiras acima de NCz\$ 50 mil, com promessa de correção mais juros de 6% ao ano e devolução em 12 parcelas. Para outras aplicações, o saque imediato ficou limitado a 20% do saldo ou NCz\$ 25 mil, o que fosse maior. As fontes divergem sobre a fração dos ativos financeiros atingida (de 70% a 80%, conforme a fonte); a base legal inclui a Lei 8.024/1990. A devolução começou antes do prazo previsto e se estendeu por 12 parcelas mensais.

#strong[Mecanismo econômico.] O bloqueio reduziu de uma vez a liquidez da economia (a base ampliada de ativos financeiros) para conter a inflação, mas rompeu a confiança no direito de propriedade e no próprio sistema financeiro: é um caso extremo de #emph[risco soberano] e de risco regulatório, em que o emissor da moeda e do título altera unilateralmente as condições do contrato. Segue-se o efeito comportamental esperado (Capítulo 1): preferência por ativos reais e dólar, encurtamento de prazos e prêmios de risco elevados nos anos seguintes.

#strong[Ligações.] Capítulo 1 (função do sistema financeiro, confiança e corridas), Capítulo 3 (moeda e inflação), Capítulo 7 (risco soberano), Capítulo 20 (tributação e regras que mudam depois da aplicação).

#strong[Questões.] (1) Que premissa do cálculo de valor presente (Capítulo 4) é violada quando o prazo e a correção de uma aplicação são alterados por lei? (2) Como o investidor deveria considerar o #emph[risco regulatório] ao comparar um título soberano com um ativo no exterior? (3) Por que a corrida a um banco e o bloqueio de saldos são faces opostas do mesmo problema de liquidez?

=== E.7 A crise de confiança de 2002 e o prêmio de risco do Brasil

#strong[O que aconteceu.] No segundo semestre de 2002, a incerteza sobre o resultado da eleição presidencial e sobre a trajetória da dívida pública elevou o risco-país (EMBI+ Brasil) a um máximo de 2.443 pontos-base em 27 de setembro, enquanto o dólar de venda chegou a R\$ 3,96 em 22 de outubro. O Banco Central elevou a taxa básica, que subiu de 22% (dezembro de 2002) a 25% e, depois, a 26,5% a partir de 20 de fevereiro de 2003; o risco-país e o câmbio recuaram ao longo de 2003, e a Selic terminou o ano em 16,5%. Valores conferidos nas séries do Banco Central (Selic meta e dólar) e do Ipeadata (EMBI+).

#strong[Mecanismo econômico.] Um aumento do risco de crédito soberano eleva o #emph[spread] e a taxa exigida em toda a curva prefixada (Capítulo 6), pressiona o câmbio e encarece a dívida indexada ao dólar e à taxa básica. Com dívida elevada, a regra da sustentabilidade (Capítulo 3, seção 3.7) mostra o círculo: um juro real mais alto exige um superávit primário maior, o que alimenta a dúvida sobre a solvência. A reversão decorreu da recuperação de credibilidade (metas de inflação, superávit primário e compromisso com contratos), e não de uma mudança mecânica de juros.

#strong[Ligações.] Capítulo 3 (metas, regra de Taylor, dívida e juros), Capítulo 6 (prêmio de prazo, curva prefixada), Capítulo 7 (risco soberano e spreads), Capítulo 13 (câmbio e hedge).

#strong[Questões.] (1) Decomponha a elevação das taxas prefixadas em expectativa de juros curtos e prêmio de prazo (Capítulo 6). (2) Por que uma alta de juros pode, em alguns regimes, aumentar a percepção de risco soberano em vez de reduzi-la? (3) Que efeito um dólar a R\$ 4,00 teria sobre uma empresa com dívida em dólar e receita em reais?

=== E.8 OGX: otimismo, avaliação e inadimplência (2013)

#strong[O que aconteceu.] A OGX, empresa de petróleo do grupo de Eike Batista, abriu o capital em 2008 e captou bilhões em ações e em bônus no exterior, com base em projeções de reservas e de produção. Em 2012 e 2013, os poços entregaram produção muito abaixo da prevista. Em 30 de outubro de 2013, a OGX pediu recuperação judicial, com passivo declarado de cerca de R\$ 11 bilhões no pedido (estimativas posteriores chegam a R\$ 13 bilhões), o maior pedido do tipo na América Latina até então, segundo a imprensa da época; o processo terminou em 2017, após a conversão de dívida em ações.

#strong[Mecanismo econômico.] O valor de uma empresa de exploração depende de fluxos futuros altamente incertos: a avaliação por fluxo de caixa descontado (Capítulo 12) é muito sensível à produção esperada e ao horizonte, e pequenas mudanças nessas premissas reduzem o valor a quase nada, como em uma #emph[opção] (Capítulo 14) que não vale o exercício. O caso mostra ainda o excesso de confiança e o #emph[viés de confirmação] (Capítulo 11): as projeções otimistas foram aceitas por boa parte do mercado, e o preço refletia crenças, e não dados verificáveis. Para os credores de bônus, o risco de crédito (Capítulo 7) materializou-se em uma recuperação baixa por se tratar de dívida sem garantia real de uma empresa sem receita.

#strong[Ligações.] Capítulo 7 (inadimplência, recuperação), Capítulo 11 (excesso de confiança), Capítulo 12 (sensibilidade do valuation), Capítulo 19 (divulgação de projeções e dever de informar).

#strong[Questões.] (1) Mostre numericamente como uma queda de 50% na produção esperada altera o valor de um projeto cujo fluxo é muito inferior à dívida. (2) Por que o capital próprio de uma empresa muito endividada se comporta como uma opção de compra (Capítulo 14)? (3) Que cuidados um analista deveria tomar com projeções de reservas não auditadas?

=== E.9 A pandemia e os circuit breakers de março de 2020

#strong[O que aconteceu.] Em março de 2020, a pandemia de Covid-19 provocou uma queda abrupta nas bolsas mundiais. A bolsa brasileira acionou o #emph[circuit breaker] seis vezes em poucos pregões (entre 9 e 18 de março, com duas paralisações em 12 de março), e o dólar atingiu máximas históricas. O Banco Central reduziu a Selic em etapas, até 2,00% ao ano, em vigor a partir de 6 de agosto de 2020 (série do Banco Central), o menor nível da série até então. O Ibovespa recuperou as perdas ao longo do ano e fechou 2020 em alta. A contagem exata de acionamentos varia conforme a fonte.

#strong[Mecanismo econômico.] Um choque de incerteza e de liquidez aumenta as correlações, a volatilidade e as margens exigidas (Capítulo 13); investidores alavancados são forçados a vender, o que realimenta a queda. A volatilidade deixa de ser estável e as medidas de risco calibradas em períodos calmos subestimam as perdas (Capítulo 15). A reação da política monetária mostra o canal de transmissão (Capítulo 3), e a juros reais próximos de zero, o investidor de renda fixa passou a buscar renda em ativos de maior risco (Capítulo 17).

#strong[Ligações.] Capítulo 3 (política monetária), Capítulo 13 (margens e ajustes), Capítulo 15 (VaR e estresse), Capítulo 18 (circuit breaker, liquidação).

#strong[Questões.] (1) Por que a correlação entre ativos de risco aumenta em crises, e o que isso faz com a diversificação (Capítulo 9)? (2) Que mudança de composição de carteira você faria diante de uma Selic de 2%, e que riscos ela traz? (3) Como as chamadas de margem podem transformar um choque de preço em um problema de liquidez?
