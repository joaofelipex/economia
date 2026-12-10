#import "estilo.typ": *

= Parte III --- Financiamento

== Capítulo 7 --- Custo de capital
#objetivos[
  - Explicar o custo de capital como custo de oportunidade e a razão de a taxa de desconto refletir o risco do projeto, não a fonte do dinheiro.
  - Estimar o custo do capital próprio pelo CAPM e por métodos alternativos, tratando beta, prêmio de risco, risco-país e moeda.
  - Desalavancar e realavancar betas, e estimar o custo da dívida e o escudo fiscal.
  - Calcular o custo médio ponderado de capital (WACC) com pesos de mercado ou de estrutura-alvo e reconhecer seus erros típicos.
  - Escolher a taxa de corte de projetos e divisões com riscos diferentes da empresa.
]

=== 7.1 O que é custo de capital

O #strong[custo de capital] é o retorno que os provedores de capital (credores e acionistas) exigem pelo risco que assumem, e portanto o retorno mínimo que a empresa precisa obter sobre seus investimentos para não destruir valor. É um #emph[custo de oportunidade]: o que os investidores obteriam, em outras aplicações de risco equivalente. Não é uma despesa contábil: o lucro registrado desconta apenas os juros da dívida, e não a remuneração do capital próprio, razão pela qual uma empresa pode ter lucro contábil e, ainda assim, ganhar menos que seu custo de capital (como o EVA negativo da Alfa no Capítulo 3, com WACC de 16%).

Três princípios organizam o capítulo. Primeiro, a #strong[taxa depende do risco dos fluxos], não de quem os financia: um projeto arriscado, financiado com dívida barata, continua arriscado e deve ser descontado à taxa do seu risco. Segundo, a taxa deve ser #strong[coerente com os fluxos]: nominal para fluxos nominais, na mesma moeda, após impostos, e do mesmo capital (a firma, para o FCFF; o acionista, para o FCFE). Terceiro, é #strong[prospectiva e marginal]: é o custo de levantar novo capital hoje, e não o juro que a empresa pagou no passado.

#definicao("custo médio ponderado de capital (WACC)")[
  $ "WACC" = E/(E + D) r_E + D/(E + D) r_D (1 - t), $
  em que $E$ e $D$ são os valores de mercado do capital próprio e da dívida, $r_E$ e $r_D$ seus custos, e $t$ a alíquota que torna os juros dedutíveis. É a taxa que se aplica ao FCFF de projetos com o risco e o endividamento médios da empresa.
]

O WACC já foi apresentado, de passagem, no Livro de Investimentos (Capítulo 12), como taxa para o desconto de fluxos da firma. Aqui ele é o objeto: como cada componente é estimado, como se escolhem os pesos e quando a taxa da empresa serve ou não para um projeto específico.

=== 7.2 Custo do capital próprio

O capital próprio não tem preço contratual; seu custo precisa ser #emph[estimado] a partir do retorno exigido pelos acionistas. O método dominante é o CAPM (Livro de Investimentos, Capítulo 10):
$ r_E = r_f + beta (E[r_M] - r_f), $
com taxa livre de risco $r_f$, beta $beta$ e prêmio de risco do mercado $E[r_M] - r_f$ (o #emph[ERP], #emph[equity risk premium]). Cada insumo exige decisões.

#strong[Taxa livre de risco.] Deve ser a de um título sem risco de crédito, de prazo longo (comparável ao dos fluxos) e na mesma moeda e base (nominal ou real) dos fluxos. No Brasil, usa-se em geral o rendimento de longo prazo dos títulos públicos prefixados ou o de títulos indexados à inflação (NTN-B) somado à inflação esperada. Como o governo brasileiro tem risco de crédito soberano não nulo, parte dos avaliadores trata essa taxa como já contendo um prêmio de risco-país; é preciso documentar a escolha e evitar contá-lo duas vezes.

#strong[Prêmio de risco de mercado.] É o retorno esperado do mercado acima da taxa livre de risco, e não é observável. Estima-se pelo retorno histórico médio (sujeito a grande erro: com desvio-padrão anual de 20% e 30 anos de dados, o erro-padrão da média é de aproximadamente 3,7 pontos percentuais), por modelos prospectivos (dividendos e crescimento esperados) ou por pesquisas com investidores. Valores de 4% a 6% ao ano são usuais; a incerteza é irredutível e deve ser reconhecida em análises de sensibilidade.

#strong[Beta.] É o objeto da próxima seção.

#strong[Risco-país e moeda.] Para empresas em mercados emergentes, uma prática comum é partir do custo em dólares, acrescentar um prêmio de risco-país $"CRP"$ (derivado do #emph[spread] soberano, ajustado pela volatilidade relativa das ações), e converter em reais pela paridade de inflações:
$ r_E^"USD" = r_f^"USD" + beta times "ERP"^"USD" + "CRP", quad 1 + r_E^"BRL" = (1 + r_E^"USD") (1 + pi_"BR") / (1 + pi_"EUA"). $
Com $r_f^"USD" = "4,5%"$, $"ERP" = "5%"$, $beta = "0,92"$, $"CRP" = "3%"$, inflação brasileira de 4,5% e americana de 2,2%, obtém-se $r_E^"USD" = "12,12%"$ e $r_E^"BRL" = "14,65%"$; sem o CRP, seria 11,58%. A diferença de 3,1 pontos mostra quanto a decisão pesa. Deve-se aplicar a mesma lógica aos fluxos: se o fluxo é em reais e a taxa foi obtida em dólares, é preciso converter, nunca usar a taxa em dólares.

#strong[Métodos alternativos.] O #emph[modelo de crescimento de dividendos] (Gordon) dá $r_E = D_1 / P_0 + g$, bom para empresas maduras com dividendos estáveis, mas sensível à estimativa de $g$: com preço 40, dividendo esperado de 2,40 e crescimento de 7%, $r_E = 6% + 7% = 13%$. O método do #emph[prêmio sobre a dívida] soma 3 a 5 pontos ao custo da dívida da própria empresa, e é uma aproximação grosseira. Modelos de fatores (Livro de Investimentos, Capítulo 10) acrescentam tamanho, valor e outros prêmios, e Fama e French (1997) mostram que o custo do capital próprio por setor é estimado com erro grande, de vários pontos percentuais.

=== 7.3 O beta da empresa e do negócio

O beta estimado por regressão (Livro de Investimentos, Capítulo 10) tem erro-padrão elevado e reflete a alavancagem financeira da empresa, além do risco do seu negócio. Por isso, usam-se betas de empresas comparáveis. O procedimento é:

+ reunir o beta e o endividamento (dívida/patrimônio, a valores de mercado) de empresas comparáveis;
+ #strong[desalavancar] cada beta, isolando o risco do negócio (beta dos ativos): $beta_U = beta_L / (1 + (1 - t) D/E)$;
+ tomar a média ou a mediana dos $beta_U$;
+ #strong[realavancar] com a estrutura-alvo da empresa em análise: $beta_L = beta_U (1 + (1 - t) D/E)$.

A fórmula é a de Hamada (1972) e supõe dívida sem risco (beta da dívida nulo); com dívida de risco, subestima ligeiramente o beta dos ativos.

#exemplo("betas de comparáveis e da Alfa")[
  Três comparáveis do setor, alíquota de 34%: (i) beta de 1,15 e $D/E = "0,60"$: $beta_U = "1,15" / (1 + "0,66" times "0,60") = "0,824"$; (ii) beta de 0,90 e $D/E = "0,25"$: $beta_U = "0,773"$; (iii) beta de 1,00 e $D/E = "0,40"$: $beta_U = "0,791"$. A média é 0,796, e adotamos $beta_U = "0,80"$. Para a Alfa, com dívida líquida de 850 e valor de mercado do capital próprio de 3.600, $D/E = "0,2361"$ e $beta_L = "0,80" times (1 + "0,66" times "0,2361") = "0,9247"$. Com $r_f = "10,5%"$ e prêmio de risco de 5,5%, $r_E = "10,5%" + "0,9247" times "5,5%" = "15,59%"$.
]

Duas observações. Empresas de capital fechado não têm beta: usa-se o do setor, com ajuste pelo risco de falta de diversificação do proprietário (o #emph[beta total], que usa a volatilidade total e não só a sistemática, é uma aproximação defensável quando o investidor não diversifica). E o beta contábil (regressão de lucros e vendas) é usado, com cautela, quando faltam preços de mercado.

=== 7.4 Custo da dívida

O custo da dívida é o rendimento exigido hoje por credores para emprestar à empresa, e não a taxa dos contratos antigos. Estima-se por: (i) o rendimento até o vencimento (#emph[yield]) das debêntures da empresa, se negociadas; (ii) a soma da taxa livre de risco e do #emph[spread] correspondente ao #emph[rating] de crédito (Livro de Investimentos, Capítulo 7); ou (iii) a taxa de novos financiamentos de prazo comparável. Para a Alfa, taxa livre de risco de 10,5% mais spread de 1,5% dá $r_D = "12%"$.

#strong[Escudo fiscal.] Os juros são dedutíveis no lucro tributável, de modo que o custo após impostos é $r_D (1 - t)$; com $t = "34%"$, $"12%" times "0,66" = "7,92%"$. O escudo só existe se a empresa tem lucro tributável para abater: com prejuízos fiscais recorrentes, o custo efetivo é $r_D$, e o beneficiário do escudo pode ser deslocado no tempo. Além disso, o benefício de dívida adicional diminui com o nível de endividamento, à medida que a probabilidade de não aproveitar a dedução aumenta (assunto do Capítulo 8).

#strong[Custos de emissão.] Taxas de estruturação e comissões elevam o custo efetivo. Uma debênture de 1.000, de cinco anos, com cupom anual de 12% e custos de emissão de 2%, recebe 980 hoje e paga 120 por ano mais o principal; a taxa interna dos fluxos é de 12,56%, e não 12%.

#strong[Dívida subsidiada.] Financiamentos com juros abaixo do mercado (como linhas do BNDES com taxa subsidiada) têm custo contábil menor, mas isso não reduz o custo de capital marginal da empresa. O correto é separar o subsídio: o valor do financiamento é o que se recebe menos o valor presente dos pagamentos, descontados à taxa de mercado. Um empréstimo de 100 por cinco anos, com juros de 8% ao ano e principal ao final, quando o mercado cobra 12%, tem valor presente de pagamentos de $8 times "3,6048" + 100 / "1,12"^5 = "85,58"$; o subsídio vale $100 - "85,58" = "14,42"$, que se soma ao VPL do projeto financiado (o método do valor presente ajustado, ou #emph[APV]).

#strong[Ações preferenciais.] O custo é a razão entre o dividendo preferencial e o preço líquido: com dividendo de 9 e preço líquido de emissão de 76, $r_P = 9/76 = "11,84%"$. Não gera escudo fiscal, pois dividendos não são dedutíveis.

#mercado[
  No Brasil, a empresa pode distribuir resultado como juros sobre capital próprio (JCP), dedutíveis do lucro tributável dentro de limites (a TJLP, aplicada ao patrimônio líquido, e proporções do lucro e das reservas; art. 9º da Lei 9.249/1995) e sujeitos à retenção na fonte do beneficiário, cuja alíquota foi alterada pela Lei Complementar 224/2025. Com TJLP hipotética de 8% e patrimônio líquido de 1.300, o limite é de 104 e a economia fiscal de $"0,34" times 104 = "35,36"$ por ano, cerca de 1% do valor de mercado do capital próprio da Alfa. Esse benefício é real, mas depende do tratamento tributário do acionista, que também mudou nos últimos anos (Livro de Investimentos, Capítulo 20): a prática mais segura é modelá-lo como fluxo separado, em vez de reduzir o custo de capital próprio. Confira sempre a legislação vigente.
]

=== 7.5 O WACC

Com os componentes, o WACC pondera os custos. A decisão é sobre os #strong[pesos]. Devem ser os de #emph[mercado] (ou de uma estrutura-alvo), porque o custo marginal de cada fonte é medido sobre o valor atual, e não sobre o contábil: pesos contábeis dão importância excessiva à dívida histórica, em geral mais barata em termos de valor de mercado que o capital próprio.

#exemplo("WACC da Alfa")[
  Capital próprio de mercado de 3.600 e dívida líquida de 850 (valor de 4.450): $E/V = "80,9%"$ e $D/V = "19,1%"$. Com $r_E = "15,59%"$ e custo da dívida após impostos de 7,92%,
  $ "WACC" = "0,809" times "15,59%" + "0,191" times "7,92%" = "14,12%". $
  O ROIC da Alfa (15,35%, Capítulo 3) supera o WACC em 1,2 ponto: o EVA é de $330 - "0,1412" times 2.150 = "26,4"$ milhões, positivo. Com pesos #emph[contábeis] (PL de 1.300 e dívida de 850), o WACC seria de 12,56%, e o EVA, de 60, superestimando a criação de valor em mais de 1,5 ponto de taxa.
]

#strong[Estrutura-alvo.] Quando a empresa muda de estrutura, os pesos atuais deixam de valer. Usa-se então uma estrutura-alvo (a de longo prazo, ou a média do setor): desalavanca-se o beta, realavanca-se à estrutura-alvo e estima-se o custo da dívida a ela compatível. Se a Alfa mirar $D/V = "30%"$ ($D/E = "0,4286"$), $beta_L = "1,026"$, $r_E = "16,14%"$, $r_D$ sobe a 13% e o WACC é $"0,70" times "16,14%" + "0,30" times "13%" times "0,66" = "13,88%"$, pouco abaixo dos 14,12% de hoje: a vantagem fiscal da dívida é parcialmente absorvida pelo maior custo do capital próprio e da própria dívida. A Figura 8 ilustra o comportamento geral, com um mínimo interior; o Capítulo 8 explica a lógica e os limites.

#fig("fig_wacc", [Custo do capital próprio (beta de Hamada), da dívida e WACC em função do endividamento, com os parâmetros da Alfa e um prêmio de crédito crescente com o endividamento. O WACC cai com a dívida, atinge um mínimo (13,8%, com D/V de cerca de 36%) e volta a subir.])

#strong[Circularidade.] O WACC depende dos pesos, que dependem do valor da empresa, que depende do WACC. Em avaliação, resolve-se por iteração ou, mais simples e mais robusto, fixando uma estrutura-alvo. Os erros típicos do WACC estão resumidos a seguir.

#atencao[
  (i) Usar pesos contábeis em vez de mercado ou alvo; (ii) usar a taxa de dívida passada em vez da atual; (iii) esquecer o escudo fiscal, ou usá-lo quando a empresa não paga imposto; (iv) misturar moedas ou bases (fluxo em reais, taxa em dólares; fluxo real, taxa nominal); (v) não realavancar o beta quando a estrutura muda; (vi) aplicar o WACC da empresa a todos os projetos; (vii) tratar o WACC como se fosse preciso: dois decimais transmitem uma precisão que a estimativa não tem.
]

Em termos reais, o WACC de 14,12% equivale, com inflação de 4,5%, a $(1 + "0,1412")/(1 + "0,045") - 1 = "9,21%"$.

=== 7.6 Taxa de corte de projetos e divisões

O WACC da empresa serve ao projeto que tem o #emph[risco e a estrutura de financiamento médios] da empresa. Usá-lo para todos os projetos leva a erros sistemáticos: aceitam-se projetos arriscados que rendem menos que o que o seu risco exige, e rejeitam-se projetos seguros e valiosos. A solução é o método do #strong[comparável puro] (#emph[pure play]): para um negócio diferente, estima-se o custo de capital a partir de empresas do setor do projeto.

#exemplo("taxa de corte de um negócio mais arriscado")[
  A Alfa avalia entrar em um negócio cujas empresas comparáveis têm $beta_U = "1,20"$. A estrutura-alvo do novo negócio é $D/E = "0,25"$ ($D/V = "20%"$), com custo da dívida de 13%. Então $beta_L = "1,20" times (1 + "0,66" times "0,25") = "1,398"$, $r_E = "10,5%" + "1,398" times "5,5%" = "18,19%"$ e $"WACC" = "0,80" times "18,19%" + "0,20" times "13%" times "0,66" = "16,27%"$. Um projeto nesse negócio com investimento de 1.000 e fluxo perpétuo de 150 teria VPL de $150 / "0,1412" - 1.000 = 62$ se descontado ao WACC da Alfa, e de $150 / "0,1627" - 1.000 = -78$ com a taxa do negócio: o erro de usar a taxa da empresa inverte a decisão.
]

Na prática, empresas de portfólio diversificado usam taxas de corte por divisão ou por classe de risco (por exemplo, WACC mais um adicional para projetos de expansão em novos mercados ou em outros países). Os adicionais devem refletir o risco #emph[sistemático] e não ser um colchão arbitrário (Capítulo 6). A pesquisa de Graham e Harvey (2001) mostra que muitas empresas usam, na prática, taxas únicas ou ajustes ad hoc, o que ilustra a distância entre a teoria e a prática, e a utilidade de explicitar as premissas.

=== 7.7 Custo de capital e valor

O custo de capital liga a finança corporativa à avaliação de ativos. Uma empresa cria valor quando seu ROIC excede o WACC, e destrói quando fica abaixo (Capítulo 3); o valor dos projetos é a soma dos fluxos descontados ao WACC apropriado (Capítulo 5); e os acionistas, ao exigirem $r_E$, determinam, em última análise, o custo para a empresa de qualquer investimento. As escolhas de financiamento (Capítulo 8) alteram o WACC apenas na medida em que afetam impostos, custos de dificuldades financeiras e conflitos de agência; em um mundo sem essas fricções, o WACC não dependeria da estrutura de capital (Modigliani e Miller, 1958; Livro de Investimentos, Capítulo 12).

#resumo[
  O custo de capital é o custo de oportunidade dos provedores de capital e depende do risco dos fluxos, não da fonte. O custo do capital próprio vem do CAPM, com taxa livre de risco e prêmio de risco coerentes em moeda e base com os fluxos; o beta de comparáveis é desalavancado, tem a média tomada e é realavancado à estrutura-alvo; o risco-país e a moeda exigem consistência. O custo da dívida é o rendimento exigido hoje, líquido do escudo fiscal quando há lucro tributável, e ajustado por custos de emissão e subsídios. O WACC pondera os custos por pesos de mercado ou de estrutura-alvo, e vale para projetos de risco médio; para negócios diferentes, usa-se o método do comparável puro. A taxa é uma estimativa, não uma medida precisa.
]

#exercicios[
  + Taxa livre de risco de 10%, prêmio de risco de mercado de 6% e beta de 1,2. Calcule o custo do capital próprio. Qual seria o custo com beta de 0,8?
  + Uma empresa tem beta de 1,30 com $D/E = "0,80"$ e alíquota de 34%. Desalavanque o beta e realavanque para $D/E = "0,30"$.
  + Comparáveis: (beta 1,10; $D/E$ 0,50), (beta 0,95; $D/E$ 0,20), (beta 1,25; $D/E$ 0,80), alíquota de 34%. Calcule o beta desalavancado médio. Para uma empresa com $D/E = "0,50"$, $r_f = "10%"$ e prêmio de 5,5%, calcule o custo do capital próprio.
  + A taxa livre de risco é 10% e o spread de crédito da empresa, de 2,5%. Calcule o custo da dívida antes e depois dos impostos (34%). Qual o custo efetivo se a empresa tem prejuízo fiscal e não aproveita o escudo?
  + $E = 2.000$, $D = 1.000$, $r_E = "16%"$, $r_D = "11%"$ e $t = "34%"$. Calcule o WACC. Recalcule com pesos contábeis ($E = 1.000$ e $D = 1.500$) e comente.
  + Um empréstimo de 200 a quatro anos, com juros anuais de 6% e principal ao final, quando a taxa de mercado é de 11%. Calcule o valor do subsídio.
  + O custo do capital próprio em dólares, incluindo o prêmio de risco-país, é de 12,5%; a inflação esperada é de 5% no Brasil e 2% nos Estados Unidos. Calcule o custo em reais.
  + O WACC da empresa é 12%. Um projeto no setor com $beta_U = "1,10"$, em estrutura-alvo de $D/E = "0,40"$, com $r_f = "10%"$, prêmio de 5,5%, custo da dívida de 12% e alíquota de 34%, tem investimento de 800 e fluxo perpétuo de 110. Calcule a taxa de corte do projeto e o VPL com ela e com o WACC da empresa.
  + Preço da ação de 50, dividendo esperado de 3 e crescimento perpétuo de 6%. Calcule o custo do capital próprio pelo modelo de Gordon e discuta a diferença com um CAPM de 15%.
  + Ações preferenciais com dividendo anual de 9, preço de 80 e custos de emissão de 5%. Calcule o custo e explique por que não há escudo fiscal.
]
