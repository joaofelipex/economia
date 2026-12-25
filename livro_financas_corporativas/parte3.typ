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

O #strong[custo de capital] é o retorno que os provedores de capital (credores e acionistas) exigem pelo risco que assumem, e portanto o retorno mínimo que a empresa precisa obter sobre seus investimentos para não destruir valor. É um #emph[custo de oportunidade]: o que os investidores obteriam, em outras aplicações de risco equivalente. Não é uma despesa contábil: o lucro registrado desconta apenas os juros da dívida, e não a remuneração do capital próprio, razão pela qual uma empresa pode ter lucro contábil e, ainda assim, ganhar menos que seu custo de capital (como no Capítulo 3, em que, com um WACC hipotético de 16%, o EVA da Alfa resulta negativo; a Seção 7.5 estima o WACC da Alfa e o resultado muda).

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
Com $r_f^"USD" = "4,5%"$, $"ERP" = "5%"$, $beta = "0,9247"$ (o da Alfa, estimado na Seção 7.3), $"CRP" = "3%"$, inflação brasileira de 4,5% e americana de 2,2%, obtém-se $r_E^"USD" = "12,12%"$ e $r_E^"BRL" = "14,65%"$; sem o CRP, seria 11,58%. A diferença de 3,1 pontos mostra quanto a decisão pesa. O CAPM em reais da Seção 7.3 dará 15,59% para a mesma empresa: a distância de quase um ponto entre dois métodos defensáveis é uma boa medida da imprecisão da estimativa. Deve-se aplicar a mesma lógica aos fluxos: se o fluxo é em reais e a taxa foi obtida em dólares, é preciso converter, nunca usar a taxa em dólares.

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

O custo da dívida é o rendimento exigido hoje por credores para emprestar à empresa, e não a taxa dos contratos antigos. Estima-se por: (i) o rendimento até o vencimento (#emph[yield]) das debêntures da empresa, se negociadas; (ii) a soma da taxa livre de risco e do #emph[spread] correspondente ao #emph[rating] de crédito (Livro de Investimentos, Capítulo 7); ou (iii) a taxa de novos financiamentos de prazo comparável. As três medem a taxa #emph[prometida], que supera o retorno #emph[esperado] pelo credor no valor da perda esperada com inadimplência. Para empresas de baixo risco a diferença é pequena e se ignora; para dívida de alto risco, usar a taxa prometida superestima o custo de capital. Para a Alfa, taxa livre de risco de 10,5% mais spread de 1,5% dá $r_D = "12%"$.

#strong[Escudo fiscal.] Os juros são dedutíveis no lucro tributável, de modo que o custo após impostos é $r_D (1 - t)$; com $t = "34%"$, $"12%" times "0,66" = "7,92%"$. O escudo só existe se a empresa tem lucro tributável para abater: com prejuízos fiscais recorrentes, o custo efetivo é $r_D$, e o beneficiário do escudo pode ser deslocado no tempo. Além disso, o benefício de dívida adicional diminui com o nível de endividamento, à medida que a probabilidade de não aproveitar a dedução aumenta (assunto do Capítulo 8).

#strong[Custos de emissão.] Taxas de estruturação e comissões elevam o custo efetivo. Uma debênture de 1.000, de cinco anos, com cupom anual de 12% e custos de emissão de 2%, recebe 980 hoje e paga 120 por ano mais o principal; a taxa interna dos fluxos é de 12,56%, e não 12%.

#strong[Dívida subsidiada.] Financiamentos com juros abaixo do mercado (como linhas do BNDES com taxa subsidiada) têm custo contábil menor, mas isso não reduz o custo de capital marginal da empresa. O correto é separar o subsídio: o valor do financiamento é o que se recebe menos o valor presente dos pagamentos, descontados à taxa de mercado. Um empréstimo de 100 por cinco anos, com juros de 8% ao ano e principal ao final, quando o mercado cobra 12%, tem valor presente de pagamentos de $8 times "3,6048" + 100 / "1,12"^5 = "85,58"$; o subsídio vale $100 - "85,58" = "14,42"$, que se soma ao VPL do projeto financiado (o método do valor presente ajustado, ou #emph[APV]).

#strong[Ações preferenciais.] O custo é a razão entre o dividendo preferencial e o preço líquido: com dividendo de 9 e preço líquido de emissão de 76, $r_P = 9/76 = "11,84%"$. Não gera escudo fiscal, pois dividendos não são dedutíveis.

#mercado[
  No Brasil, a empresa pode distribuir resultado como juros sobre capital próprio (JCP), dedutíveis do lucro tributável dentro de limites (a TJLP, aplicada ao patrimônio líquido, e proporções do lucro e das reservas; art. 9º da Lei 9.249/1995) e sujeitos à retenção na fonte do beneficiário, cuja alíquota passou de 15% para 17,5% com a Lei Complementar 224/2025 (art. 9º, §2º, da Lei 9.249/1995). Com TJLP hipotética de 8% e patrimônio líquido de 1.300, o limite é de 104 e a economia fiscal de $"0,34" times 104 = "35,36"$ por ano, cerca de 1% do valor de mercado do capital próprio da Alfa. Esse benefício é real, mas depende do tratamento tributário do acionista, que também mudou nos últimos anos (Livro de Investimentos, Capítulo 20): a prática mais segura é modelá-lo como fluxo separado, em vez de reduzir o custo de capital próprio. Confira sempre a legislação vigente.
]

=== 7.5 O WACC

Com os componentes, o WACC pondera os custos. A decisão é sobre os #strong[pesos]. Devem ser os de #emph[mercado] (ou de uma estrutura-alvo), porque o custo marginal de cada fonte é medido sobre o valor atual, e não sobre o contábil: o valor de mercado do capital próprio costuma superar o contábil, de modo que os pesos contábeis dão importância excessiva à dívida, a fonte mais barata, e subestimam o WACC.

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

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Usar pesos contábeis em vez de pesos de mercado ou de estrutura-alvo.
  - Usar o custo da dívida passada em vez do custo marginal atual.
  - Aplicar o WACC da empresa a projetos de risco diferente, ou misturar moedas e bases entre fluxo e taxa.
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

== Capítulo 8 --- Estrutura de capital
#objetivos[
  - Formular a pergunta da estrutura de capital e enunciar as proposições de Modigliani e Miller, com e sem impostos.
  - Analisar o efeito da alavancagem sobre o lucro por ação e o ponto de indiferença entre financiamentos.
  - Combinar benefício fiscal, custos de dificuldades financeiras e custos de agência na teoria do trade-off.
  - Explicar a hierarquia de financiamento (pecking order) e a sinalização por informação assimétrica.
  - Aplicar o método do valor presente ajustado (APV) e as regras práticas de decisão.
]

=== 8.1 A pergunta

A #strong[estrutura de capital] é a combinação de dívida e capital próprio com que a empresa financia seus ativos. A pergunta é se essa escolha afeta o valor da empresa; se sim, qual é a combinação que o maximiza. Como o valor é a soma dos fluxos operacionais descontados ao WACC (Capítulo 7), a pergunta equivale a saber se existe uma estrutura que reduza o WACC sem alterar os fluxos. Em um mundo de mercados perfeitos, a resposta é não; as fricções (impostos, custos de dificuldades financeiras, agência, informação) é que tornam a escolha relevante. A teoria organiza-se justamente em torno dessas fricções.

=== 8.2 Modigliani e Miller sem impostos

#proposicao("Modigliani e Miller (1958)")[
  Em mercados perfeitos (sem impostos, custos de transação ou de falência, com os mesmos preços e informação para todos), (I) o valor da empresa independe da estrutura de capital, $V_L = V_U$; e (II) o custo do capital próprio cresce linearmente com o endividamento, $r_E = r_0 + (r_0 - r_D) D slash E$, de modo que o WACC é constante e igual ao custo $r_0$ do capital dos ativos.
]

A demonstração por arbitragem e a interpretação (o acionista da empresa alavancada assume risco financeiro, e por isso exige mais) estão no Livro de Investimentos (Capítulo 12). A consequência para este livro é conceitual: o #emph[argumento "dívida é mais barata"] é falacioso. A dívida tem custo nominal menor porque é menos arriscada, mas ao ser acrescentada torna o capital próprio mais arriscado e mais caro, de modo que o custo médio não cai. Reduzir o custo de capital exige uma #emph[razão real] (um benefício fiscal, por exemplo), e não apenas uma troca de rótulos.

#strong[Alavancagem e lucro por ação.] O que a dívida faz, mesmo quando não altera o valor, é ampliar a variabilidade do lucro por ação (LPA). Considere uma empresa de capital de 1.000, que pode financiar-se só com ações (100 ações a R\$ 10) ou metade com dívida de 500 a 12% (juros de 60) e 50 ações. Com alíquota de 34%, o LPA é $"EBIT" times "0,66" / 100$ no primeiro caso e $("EBIT" - 60) times "0,66" / 50$ no segundo. Igualando, o #strong[ponto de indiferença] é $"EBIT" = 120$: acima dele, a dívida eleva o LPA; abaixo, o reduz. Com EBIT de 200, os LPAs são R\$ 1,32 e R\$ 1,85; com EBIT de 60, R\$ 0,40 e zero; com EBIT de 300, R\$ 1,98 e R\$ 3,17. A Figura 9 mostra as duas retas. Esse resultado é a alavancagem financeira do Capítulo 4 vista pelo acionista, e ensina que o #emph[LPA mais alto não implica valor mais alto]: o risco aumentou na mesma medida.

#fig("fig_lpa", [Lucro por ação sob dois financiamentos. Acima do EBIT de 120, a dívida eleva o LPA; abaixo, o reduz e pode levá-lo a zero. O risco do acionista aumenta com a dívida, e o valor, na ausência de outras fricções, não muda por isso.])

=== 8.3 Impostos: o benefício fiscal da dívida

Com imposto sobre o lucro das empresas e juros dedutíveis, a dívida reduz a base tributável. Para dívida perpétua $D$ a custo $r_D$, o fisco "paga" $t r_D D$ por ano, que descontados a $r_D$ valem $t D$. Daí a #strong[Proposição I com impostos]:
$ V_L = V_U + t D, $
e a #strong[Proposição II com impostos]: $r_E = r_0 + (r_0 - r_D)(1 - t) D slash E$, com $"WACC" = r_0 (1 - t D slash V_L)$. O resultado $t D$ supõe dívida fixa em reais, cuja economia fiscal é tão segura quanto os juros; é também a hipótese do beta de Hamada (Capítulo 7). Se a empresa ajusta a dívida para manter constante a razão $D slash V$, a economia fiscal oscila com o valor dos ativos, tem o risco do negócio, e deve ser descontada a uma taxa próxima de $r_0$, o que reduz seu valor. O valor da empresa cresce linearmente com a dívida, o que levaria à conclusão absurda de que a empresa deveria ser financiada quase só com dívida.

#exemplo("Alfa e dívida perpétua (R$ milhões)")[
  Fluxo livre da empresa sem dívida de 300 por ano, perpétuo, a $r_0 = "14%"$: $V_U = 300 / "0,14" = "2.142,86"$. Emitindo dívida perpétua de 600 a $r_D = "11%"$, com $t = "34%"$: $V_L = "2.142,86" + "0,34" times 600 = "2.346,86"$, $E = "1.746,86"$ e $D/E = "0,3435"$. O custo do capital próprio é $r_E = "14%" + (14% - 11%) times "0,66" times "0,3435" = "14,68%"$ e o WACC, $"14%" times (1 - "0,34" times 600 / "2.346,86") = "12,78%"$, que confere: $"0,7444" times "14,68%" + "0,2556" times "11%" times "0,66" = "12,78%"$. O benefício fiscal soma 204 ao valor (9,5%).
]

Os impostos pessoais atenuam o benefício: Miller (1977) mostrou que, se os juros são tributados na pessoa física mais que os ganhos de capital e dividendos, a vantagem fiscal da dívida na empresa é parcialmente neutralizada no nível do investidor. No Brasil, o tratamento fiscal do investidor mudou nos últimos anos (Livro de Investimentos, Capítulo 20), o que torna a vantagem líquida incerta e dependente do tipo de investidor. Há ainda um limite prático: o benefício só existe se houver lucro tributável para abater, e a dedutibilidade de juros pode ter limites legais; o #emph[benefício marginal] cai à medida que o endividamento sobe e a probabilidade de não aproveitar a dedução aumenta.

=== 8.4 Custos de dificuldades financeiras e o trade-off

Dívida demais aumenta a probabilidade de a empresa não honrar seus compromissos. Isso tem custos, mesmo antes da falência.

- #strong[Custos diretos:] honorários de advogados, consultores, administradores judiciais e as despesas do processo (Capítulo 14).
- #strong[Custos indiretos:] clientes que deixam de comprar produtos com garantia de longo prazo, fornecedores que exigem pagamento à vista, perda de funcionários-chave, venda de ativos por preços baixos para levantar caixa, e investimentos de valor positivo que deixam de ser feitos. Em geral superam os diretos, e são maiores para empresas de ativos intangíveis.

A #strong[teoria do trade-off] (equilíbrio estático) escreve
$ V_L = V_U + t D - "VP"("custos esperados de dificuldades financeiras"), $
em que o último termo é o produto da probabilidade de dificuldades, crescente com a dívida, pelo custo em caso de ocorrência. O ótimo é o nível em que o benefício fiscal marginal iguala o custo esperado marginal.

#exemplo("estrutura ótima (ilustração)")[
  A empresa tem $V_U = 1.000$ e $t = "34%"$. Suponha que o custo de dificuldades, se ocorrerem, seja de 50% do valor, e que sua probabilidade seja $"0,5" (D/1.000)^3$ (cresce rápido com a dívida). Para $D = 0$; 200; 400; 600; 800; 1.000, o benefício fiscal é 0; 68; 136; 204; 272; 340, e o custo esperado é 0; 2; 16; 54; 128; 250. O valor é então 1.000; 1.066; 1.120; 1.150; 1.144; 1.090. O máximo está perto de $D = 670$, com $V approx 1.153$ e $D slash V approx 58%$. A Figura 10 ilustra. Os números são arbitrários; o que importa é a forma: o valor sobe, atinge um máximo e cai.
]

#fig("fig_tradeoff", [Teoria do trade-off. O benefício fiscal ($t D$) sobe linearmente com a dívida; o custo esperado de dificuldades sobe cada vez mais rápido; o valor da empresa tem máximo interior.])

A teoria explica por que setores com ativos tangíveis e fluxos estáveis (energia elétrica, infraestrutura) são mais endividados que setores com ativos intangíveis e fluxos voláteis (tecnologia). Explica menos bem por que muitas empresas lucrativas e de baixa alavancagem não aproveitam mais o benefício fiscal (o "enigma da baixa alavancagem").

=== 8.5 Custos de agência e a estrutura de capital

O Capítulo 1 mostrou os conflitos entre acionistas e credores. Eles afetam a estrutura de capital em ambos os sentidos.

#strong[Custos de agência da dívida.] Com muita dívida, os acionistas têm incentivos a (i) #emph[substituir ativos] por projetos mais arriscados (Capítulo 1) e (ii) #emph[deixar de investir] em projetos de VPL positivo cujo benefício iria sobretudo aos credores, o problema do #strong[subinvestimento] (ou #emph[debt overhang]\; Myers, 1977).

#exemplo("subinvestimento")[
  Uma empresa tem ativos que valem 800 e dívida de 900, que vence em breve: o capital próprio, que é uma opção, vale (quase) zero. Surge um projeto que exige 100 de capital novo, financiado pelos acionistas, e gera valor presente de 150 (VPL de 50). Com o projeto, o valor da empresa passa a 950; os credores recebem 900 e o capital próprio fica com 50. Os acionistas gastam 100 para obter 50 e, racionalmente, recusam, embora o projeto crie valor. O benefício de 150 vai, em sua maior parte, para os credores: 100 de redução da perda esperada deles, e 50 para os acionistas.
]

#strong[Benefícios de agência da dívida.] Por outro lado, a dívida disciplina os gestores. Jensen (1986) argumenta que, em empresas com muito fluxo de caixa livre e poucas oportunidades, os gestores tendem a investir em projetos ruins ou a desperdiçar caixa; a dívida, com seus pagamentos obrigatórios, reduz o caixa discricionário e força a eficiência (Capítulo 1: o exemplo dos 75 por ano). Esse efeito explica, em parte, a lógica de operações de aquisição alavancada (Capítulo 13).

Em suma, a #strong[estrutura ótima] equilibra o benefício fiscal, o benefício disciplinador, os custos de dificuldades e os custos de agência da dívida. A teoria prevê dívida mais alta em empresas lucrativas, de ativos tangíveis e fluxos estáveis, e mais baixa nas de alto crescimento, ativos intangíveis e fluxos voláteis; a previsão sobre a lucratividade é justamente a que os dados menos confirmam (Seção 8.4).

=== 8.6 Informação assimétrica e a hierarquia de financiamento

Os gestores sabem mais sobre o valor da empresa que os investidores externos. Myers e Majluf (1984) mostram que isso gera um problema na emissão de ações: o mercado interpreta a emissão como sinal de que o título está sobrevalorizado.

#exemplo("emissão de ações e sinalização")[
  A empresa tem ativos atuais que valem 150 (se "bons") ou 50 (se "ruins"), com igual probabilidade, e só os gestores sabem qual é o caso. Surge um projeto que exige 50 e vale 55 (VPL de 5). Se a empresa emitir ações, os investidores, sem saber o tipo, pagam pelo valor esperado: $(150 + 50)/2 + 55 = 155$ para a empresa combinada, e por isso exigem $50/155 = "32,3%"$ do capital. A empresa boa, se investir, deixa seus acionistas atuais com $(1 - "0,323") times (150 + 55) = "138,9"$, menos que os 150 que teriam sem investir: ela #emph[recusa o projeto], embora ele tenha VPL positivo. A empresa ruim, ao contrário, ganha: $(1 - "0,323") times (50 + 55) = "71,1" > 50$. Só a empresa ruim quer emitir, e os investidores percebem isso: no equilíbrio, tratam quem emite como ruim e exigem $50/105 = "47,6%"$ do capital. A empresa ruim ainda emite (seus acionistas ficam com $"52,4%" times 105 = 55$, contra 50), a boa desiste do projeto, e perde-se o VPL de 5. Por isso o anúncio de uma emissão derruba o preço da ação: ele revela o tipo da empresa.
]

A consequência é a #strong[hierarquia de financiamento] (#emph[pecking order]): as empresas preferem recursos internos (lucros retidos), depois dívida (menos sensível à informação), e só por último emitem ações. Segundo essa teoria, não há estrutura-alvo; a dívida reflete a acumulação de déficits de financiamento. A teoria do trade-off e a da hierarquia são rivais parciais, e ambas encontram apoio empírico: Graham e Harvey (2001) encontram que a maioria dos diretores financeiros cita a flexibilidade financeira como o principal fator para a decisão de dívida, o que é compatível com a hierarquia (embora os autores encontrem pouca evidência de que o motivo declarado seja a informação assimétrica), e muitos reconhecem uma meta flexível de endividamento, em linha com o trade-off.

=== 8.7 O valor presente ajustado (APV)

O método do #strong[valor presente ajustado] avalia o projeto em duas partes: o valor como se fosse financiado só com capital próprio (descontado ao custo dos ativos $r_0$) mais o valor presente dos efeitos do financiamento (benefício fiscal, custos de emissão, subsídios):
$ "APV" = "VPL"_"base" + "VP"("escudo fiscal") + "VP"("subsídio") - "VP"("custos de emissão"). $
É preferível ao WACC quando o financiamento é peculiar ao projeto (dívida subsidiada, estrutura que muda ao longo do tempo, como em aquisições alavancadas), pois cada efeito é avaliado separadamente e à taxa apropriada. O Capítulo 7 apresentou um caso: o subsídio de 14,42 num empréstimo do BNDES é um item do APV.

=== 8.8 Evidência e prática no Brasil

Empresas brasileiras apresentam, em geral, endividamento líquido moderado e fortemente influenciado por fatores locais: o crédito subsidiado de bancos de fomento, o mercado de debêntures (Capítulo 10), o câmbio (muitas empresas têm dívida em dólares) e os juros elevados. Estes aumentam a economia fiscal por real de dívida em cada ano, mas também comprometem uma parte maior do caixa com o serviço da dívida e elevam a chance de não haver lucro tributável para aproveitar a dedução. As métricas usuais de endividamento são a dívida líquida sobre o EBITDA (para a Alfa, $850/620 = "1,37"$ vez) e a cobertura de juros. Em contratos de dívida, as #emph[cláusulas restritivas] (#emph[covenants]) fixam limites a esses indicadores (por exemplo, dívida líquida sobre EBITDA abaixo de 3 vezes), e seu descumprimento pode antecipar o vencimento da dívida (Capítulo 10).

#atencao[
  A regra de bolso mais perigosa é "usar mais dívida porque é mais barata". Ela ignora o aumento do custo do capital próprio, o risco de dificuldades e a perda de flexibilidade. A pergunta correta é a de quanto de dívida a empresa consegue sustentar em um cenário ruim sem abrir mão de bons projetos, e a que custo.
]

=== 8.9 Roteiro de decisão

Uma decisão de estrutura de capital pode seguir seis passos: (1) estimar a capacidade de gerar caixa em cenários bons e ruins (Capítulo 4) e a cobertura de juros e amortizações; (2) comparar com a estrutura de empresas similares; (3) estimar o benefício fiscal, considerando a capacidade de aproveitá-lo; (4) avaliar os custos de dificuldades e o valor da flexibilidade (acesso a crédito, oportunidades futuras); (5) considerar o descasamento de prazos, moedas e indexadores entre ativos e passivos; (6) definir uma faixa-alvo (e não um ponto) para a dívida líquida sobre o EBITDA, com política para os desvios.

#resumo[
  Em mercados perfeitos, a estrutura de capital não afeta o valor (Modigliani e Miller), e a dívida aumenta o custo do capital próprio na proporção do risco adicional. A dívida amplia o lucro por ação acima do ponto de indiferença, sem criar valor por isso. Com impostos, os juros dedutíveis geram um benefício de $t D$ para dívida perpétua, atenuado pelos impostos pessoais; os custos de dificuldades financeiras (diretos e indiretos) e os de agência da dívida (substituição de ativos, subinvestimento) limitam o benefício, e a teoria do trade-off prevê um máximo interior. A dívida também disciplina gestores. Com informação assimétrica, emitir ações sinaliza sobrevalorização, o que sustenta a hierarquia de financiamento. O APV avalia financiamento e projeto separadamente. Na prática, define-se uma faixa de endividamento líquido sobre o EBITDA, com atenção a covenants, prazos e moedas.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Argumentar que a dívida é mais barata sem considerar que ela eleva o custo do capital próprio.
  - Tomar um LPA mais alto como sinal de mais valor: o risco aumentou na mesma medida.
  - Supor que o benefício fiscal existe sempre: ele exige lucro tributável e desaparece com custos de dificuldades.
]

#exercicios[
  + Capital de 2.000, financiado só por ações (200 ações) ou com 800 de dívida a 10% (120 ações). Alíquota de 34%. Calcule o ponto de indiferença do EBIT e os LPAs de cada plano com EBIT de 400.
  + Uma empresa sem dívida gera fluxo livre de 500 por ano, perpétuo, a $r_0 = "15%"$. Emite dívida perpétua de 1.000 a 12%, com $t = "34%"$. Calcule $V_U$, $V_L$, $E$, $r_E$ e o WACC.
  + Na Proposição II sem impostos, $r_0 = "12%"$, $r_D = "8%"$ e $D/E = "0,5"$. Calcule $r_E$. Por que o WACC não muda?
  + Dívida perpétua de 400 a 10% e alíquota de 34%. Calcule o valor presente do benefício fiscal pelo fluxo descontado a 10% e confira com $t D$.
  + Com $V_U = 2.000$, $t = "34%"$, probabilidade de dificuldades $"0,8" (D/2.000)^2$ e custo de 40% do valor (sem dívida), calcule o valor para $D = 0$; 500; 1.000; 1.500 e indique o melhor entre eles.
  + Uma empresa tem ativos de 600 e dívida de 700. Um projeto exige 80 de capital novo e rende valor presente de 130. Os acionistas investem? Mostre o resultado para os acionistas e para os credores.
  + Ativos atuais de 120 (bons) ou 40 (ruins), igual probabilidade. Um projeto custa 60 e vale 66. Descreva o resultado da emissão de ações: quem emite, qual a participação exigida pelos investidores e o valor para os acionistas atuais em cada caso.
  + Calcule o APV de um projeto de VPL base de 200 (sem dívida), financiado com dívida que gera valor presente de benefício fiscal de 45 e custos de emissão de 12.
  + Dívida líquida de 1.200, EBITDA de 800 e juros de 150 (EBIT de 600). Calcule dívida líquida sobre EBITDA e cobertura de juros pelo EBIT. Com queda de 30% do EBITDA, o covenant de dívida líquida sobre EBITDA no máximo de 2,0 seria respeitado?
  + Compare as teorias do trade-off e da hierarquia de financiamento: previsões sobre a relação entre rentabilidade e endividamento. Qual delas é consistente com empresas lucrativas pouco endividadas?
]

== Capítulo 9 --- Dividendos e recompras
#objetivos[
  - Descrever as formas de distribuição de resultados, suas datas e a regulação brasileira.
  - Enunciar a irrelevância da política de dividendos e os fatores que a quebram: impostos, sinalização, agência e clientelas.
  - Comparar dividendos e recompras de ações, com efeitos sobre o preço e o lucro por ação.
  - Aplicar o modelo de Lintner e a política de dividendos residual, e tratar bonificações e desdobramentos.
]

=== 9.1 Formas de distribuição

Os acionistas recebem resultado de três formas: #strong[dividendos] (distribuição em dinheiro dos lucros), #strong[juros sobre capital próprio] (JCP, distribuição com tratamento fiscal próprio no Brasil) e #strong[recompras de ações] (a empresa compra suas ações no mercado, e quem vende recebe caixa). Há também operações que não distribuem caixa: #strong[bonificações] (novas ações distribuídas sem custo) e #strong[desdobramentos] (divisão de cada ação em mais ações).

Uma distribuição de dividendos segue datas: a #strong[declaração] (o conselho ou a assembleia aprova), a #strong[data de registro] ou data com (quem for acionista nesse dia tem direito), a #strong[data ex] (a partir dela, a ação é negociada sem o dividendo e seu preço cai, em média, pelo valor distribuído) e o #strong[pagamento].

#mercado[
  A Lei 6.404/1976 (art. 202) determina que o estatuto estabeleça o dividendo obrigatório; se for omisso, é de metade do lucro líquido do exercício, diminuído da reserva legal e da reserva para contingências (e acrescido da reversão desta), e, se o estatuto for omisso e a assembleia o alterar para introduzir a regra, o dividendo não pode ser inferior a 25% do lucro líquido ajustado (§2º). Muitas companhias abertas fixam 25% no estatuto. O dividendo deixa de ser obrigatório no exercício em que os administradores informarem à assembleia que ele é incompatível com a situação financeira (§4º); os lucros retidos por esse motivo ficam em reserva especial e devem ser pagos assim que a situação permitir (§5º). O JCP é dedutível do lucro tributável, dentro dos limites do art. 9º da Lei 9.249/1995, e imputável ao dividendo obrigatório. A companhia só pode adquirir as próprias ações para mantê-las em tesouraria ou cancelá-las, até o valor do saldo de lucros ou reservas (exceto a legal) e sem reduzir o capital, e as ações em tesouraria não têm direito a dividendo nem a voto (art. 30, §§1º, alínea b, e 4º). Na companhia aberta, a operação segue a Resolução CVM 77/2022: em regra, aprovação pelo conselho de administração (a assembleia é exigida em hipóteses como operações fora de mercado organizado acima de certos limites); as ações mantidas em tesouraria não podem passar de 10% de cada espécie ou classe em circulação; e a negociação deve ser liquidada em até 18 meses da aprovação. Há proposta de revisão dessa resolução em consulta pública (que, segundo a CVM, sugeriu elevar o teto e proteger o percentual de ações em circulação), de modo que a versão vigente deve ser conferida. A tributação de dividendos e de JCP para o beneficiário mudou nos últimos anos: a Lei 15.270/2025 criou, a partir de janeiro de 2026, retenção de 10% sobre lucros e dividendos pagos por uma mesma pessoa jurídica a uma mesma pessoa física residente em valor superior a R\$ 50.000 por mês, e de 10% sobre os remetidos ao exterior (com exceções, e com regime de transição para lucros de 2025 aprovados até 31 de dezembro de 2025); a Lei Complementar 224/2025 elevou a retenção sobre o JCP a 17,5% (Livro de Investimentos, Capítulo 20). O limite de dedução do JCP (art. 9º da Lei 9.249/1995) é a variação da TJLP aplicada às contas do patrimônio líquido indicadas no §8º, e o pagamento depende de haver lucros do período, antes da dedução dos juros, ou lucros acumulados e reservas de lucros em montante de pelo menos duas vezes os juros (§1º).
]

=== 9.2 A irrelevância da política de dividendos

Modigliani e Miller (1961) mostraram que, em mercados perfeitos e dada a política de investimento da empresa, #emph[o valor da empresa independe da política de dividendos]. O valor vem do fluxo de caixa dos ativos, não da forma como é dividido entre dividendos e retenção. Se a empresa paga mais dividendos sem mudar os investimentos, precisa captar a diferença, e o que os acionistas atuais recebem em caixa perdem no valor de suas ações, que cai pelo dividendo. O acionista que quer mais caixa pode vender ações (a #strong[política de dividendos caseira]), e o que quer menos pode reinvestir o dividendo.

#exemplo("o preço cai pelo dividendo")[
  Uma empresa com 360 milhões de ações a R\$ 10 (valor de mercado de 3.600) paga dividendo de R\$ 0,50 por ação, totalizando 180. O preço ex-dividendo é de R\$ 9,50: o acionista tem R\$ 9,50 em ação e R\$ 0,50 em caixa, o mesmo R\$ 10,00 de antes. Se preferia receber nada, reinveste o dividendo; se quisesse mais, venderia ações.
]

=== 9.3 Quando a política importa

Quatro fricções quebram a irrelevância.

+ #strong[Impostos.] Se dividendos são tributados mais que ganhos de capital (ou se o ganho é diferido), os acionistas preferem retenção ou recompras. Quando o inverso ocorre (como com isenções de dividendos), preferem dividendos. A mudança de regime tributário no Brasil é um exemplo recente de como a política responde à legislação.
+ #strong[Sinalização.] Os dividendos transmitem informação: como as empresas relutam em cortá-los, um aumento sinaliza confiança na estabilidade dos lucros futuros (Miller e Rock, 1985), e um corte, o contrário. A reação do preço ao anúncio, então, reflete a informação e não o dividendo em si.
+ #strong[Agência.] A distribuição reduz o caixa sob controle dos gestores (Jensen, 1986; Easterbrook, 1984), e portanto o risco de investimentos ruins; para empresas com muito caixa e poucas oportunidades, distribuir é uma disciplina. O conflito entre controladores e minoritários também importa: a regra de dividendo mínimo protege os minoritários.
+ #strong[Clientelas.] Investidores com necessidades de renda ou com tratamento fiscal diferente preferem certas políticas, e as empresas atraem acionistas compatíveis com a que adotam. A política tende a ser mantida (efeito clientela).

A teoria do #strong[pássaro na mão] (Gordon, Lintner), segundo a qual dividendos presentes valem mais que ganhos de capital incertos, não tem base lógica em mercados perfeitos (o risco do fluxo da empresa não depende de quando é distribuído), mas é uma forma intuitiva de falar da sinalização e das preferências por renda.

=== 9.4 Recompras de ações

Em uma recompra, a empresa usa caixa para comprar suas ações. Em mercados perfeitos, é equivalente ao dividendo: o valor total do capital próprio cai pelo caixa distribuído, mas o preço por ação não muda e o número de ações cai.

#exemplo("recompra e dividendo equivalentes")[
  A mesma empresa, com 360 milhões de ações a R\$ 10, lucro líquido de 264 e distribuição de 180. Dividendo: preço ex de R\$ 9,50, LPA de $264/360 = "R$ 0,733"$ e P/L de $"9,50"/"0,733" = "13,0"$. Recompra: compra 18 milhões de ações a R\$ 10 e deixa 342 milhões; o valor do capital próprio é $3.600 - 180 = 3.420$, o preço continua $3.420/342 = "R$ 10,00"$; o LPA sobe para $264/342 = "R$ 0,772"$, e o P/L é $10/"0,772" = "13,0"$, o mesmo do caso do dividendo (antes da distribuição, era de $10/"0,733" = "13,6"$). O exemplo supõe que o caixa distribuído não rendia nada; se rendia, o lucro cai nos dois casos. O LPA é 5,3% maior que no caso do dividendo, mas o preço por ação também (R\$ 10,00 contra R\$ 9,50): não há criação de valor, é um efeito aritmético da redução do número de ações. O acionista que vende recebe R\$ 10; o que fica tem as mesmas R\$ 10 de valor por ação.
]

As diferenças reais entre os métodos são: #strong[flexibilidade] (recompras podem ser suspensas sem sinalizar problema, enquanto cortar dividendos assusta o mercado); #strong[tributação] (depende do regime; no ganho de capital, o imposto incide só para quem vende); #strong[sinalização] (recomprar quando as ações estão baratas sinaliza confiança, mas há risco de a recompra ser feita quando estão caras); #strong[efeito sobre a estrutura de capital e os incentivos] (recompras financiadas por dívida aumentam a alavancagem; remuneração de gestores atrelada ao LPA incentiva recompras); e #strong[regulação] (limites de tesouraria, prazos, vedação durante períodos de informação privilegiada).

=== 9.5 Políticas de dividendos na prática

#strong[Modelo de Lintner (1956).] Empresas ajustam os dividendos lentamente em direção a um payout-alvo $tau$: $D_t = D_(t-1) + s (tau E_t - D_(t-1))$, em que $E_t$ é o lucro por ação e $s$ a velocidade de ajuste. Com dividendo anterior de R\$ 0,80, lucro por ação de R\$ 2,00, payout-alvo de 50% e $s = "0,3"$, o novo dividendo é $"0,80" + "0,3" times ("1,00" - "0,80") = "R$ 0,86"$. O resultado é um dividendo mais estável que o lucro, em coerência com a evidência de que cortes são evitados.

#strong[Política residual.] Os dividendos são o que sobra do lucro depois de financiar os projetos de VPL positivo, mantendo a estrutura-alvo. Se a Alfa precisa investir 300 e quer financiar 30% com dívida, a parte própria é $300 times "0,70" = 210$; com lucro de 264, o dividendo seria de $264 - 210 = 54$. Em um ano de menor investimento, o dividendo seria maior. É coerente com a hierarquia de financiamento (Capítulo 8), pois evita emitir ações para pagar dividendos, mas gera dividendos voláteis, o que o mercado não aprecia; por isso, as empresas adotam #strong[dividendo estável] (valor ou payout-alvo) com ajuste ocasional por #strong[dividendos extraordinários] ou recompras.

#strong[Bonificação, desdobramento e grupamento.] A bonificação distribui novas ações aos acionistas na proporção de suas posições; o desdobramento (#emph[split]) divide cada ação em várias; o grupamento faz o inverso. Nenhuma operação altera o valor da empresa nem a participação de cada acionista: o preço por ação se ajusta ao novo número de ações (um desdobramento 2 por 1 reduz o preço à metade). Efeitos reais são secundários: preços mais acessíveis, liquidez e sinalização. No Brasil, a bonificação com capitalização de reservas pode ter efeitos fiscais sobre o custo da ação, conforme a legislação.

=== 9.6 Evidência e orientação

As pesquisas com diretores financeiros (Brav, Graham, Harvey e Michaely, 2005) mostram que as empresas tratam o dividendo como compromisso de longo prazo e relutam em cortá-lo, mesmo em anos de queda do lucro, enquanto as recompras funcionam como o componente flexível, ajustado ao caixa que sobra. A orientação para a política da empresa é: (1) financiar primeiro os projetos de VPL positivo; (2) definir uma estrutura-alvo; (3) distribuir o excesso de caixa, por dividendos estáveis e, para o variável, por recompras ou dividendos extraordinários; (4) comunicar a política; (5) respeitar a regra legal de dividendo mínimo e os covenants.

#resumo[
  Os acionistas recebem dividendos, JCP e recompras. Em mercados perfeitos, a política de dividendos é irrelevante (Modigliani e Miller 1961): o preço cai pelo dividendo, e o acionista cria seu próprio fluxo. Impostos, sinalização, agência e clientelas fazem a política importar. Recompra e dividendo são equivalentes em valor total, e a recompra eleva o LPA por efeito aritmético, sem criar valor; as diferenças práticas são flexibilidade, tributação e incentivos. Dividendos seguem o padrão de Lintner (ajuste lento a um payout-alvo); a política residual maximiza o uso do capital, mas gera volatilidade. Bonificações e desdobramentos não alteram o valor. No Brasil, vigoram o dividendo obrigatório, o JCP e as regras da CVM para recompras.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Tratar a recompra como criação de valor: ela eleva o LPA por efeito aritmético, sem criar valor por si.
  - Dizer que o dividendo é "mais seguro" que o ganho de capital sem um argumento de sinalização, impostos ou agência.
  - Ignorar as regras legais de dividendo mínimo e de aquisição das próprias ações.
]

#exercicios[
  + Uma empresa tem 200 milhões de ações a R\$ 25 e anuncia dividendo de R\$ 1,50 por ação. Calcule o valor total distribuído e o preço ex-dividendo, e explique por que o acionista não ganha riqueza.
  + A mesma empresa, com lucro líquido de 400, em vez de dividendo recompra ações pelo mesmo valor total, a R\$ 25. Calcule o número de ações após a recompra, o LPA antes e depois, e o P/L.
  + Dividendo anterior de R\$ 1,00, lucro por ação de R\$ 3,00, payout-alvo de 60% e $s = "0,25"$. Calcule o dividendo pelo modelo de Lintner. Quanto seria com $s = 1$?
  + Lucro líquido de 500, investimento de 600, estrutura-alvo de 40% de dívida. Calcule o dividendo pela política residual. E com investimento de 200?
  + Um investidor tem 1.000 ações de R\$ 20 e quer renda de R\$ 2.000 em um ano em que a empresa não paga dividendos. Como obtê-la? E se a empresa pagar R\$ 3 por ação e ele não quiser a renda?
  + Desdobramento de 4 por 1 de uma ação a R\$ 120, com 50 milhões de ações. Calcule o novo preço e o novo número de ações, e o valor da participação de um acionista com 1.000 ações antes e depois.
  + Explique por que um aumento de dividendos pode elevar o preço da ação sem que isso contradiga a irrelevância.
  + Dê dois argumentos a favor e dois contra uma recompra financiada por dívida, para uma empresa com $D/E$ de 0,3.
  + Uma empresa tem dividendo obrigatório de 25% do lucro líquido ajustado e JCP de 40 imputado a ele. Com lucro líquido ajustado de 400, qual o dividendo adicional necessário para cumprir o mínimo?
  + Compare os efeitos fiscais, para uma empresa, de distribuir R\$ 100 por dividendos ou por JCP com alíquota de 34%, ignorando a tributação do beneficiário. Por que é arriscado concluir que o JCP é sempre melhor?
]

== Capítulo 10 --- Fontes de financiamento
#objetivos[
  - Mapear as fontes de recursos de uma empresa: internas, dívida bancária, mercado de capitais, bancos de fomento, ações, capital de risco e instrumentos estruturados.
  - Comparar custos efetivos, prazos, garantias e cláusulas restritivas.
  - Analisar a emissão de ações: processo, custos, subprecificação, ofertas com direito de preferência e diluição.
  - Avaliar rodadas de capital de risco (pre-money e post-money) e escolher instrumentos compatíveis com os ativos financiados.
]

=== 10.1 Panorama

As fontes de financiamento de uma empresa dividem-se em #strong[internas] (lucros retidos e depreciação, o autofinanciamento do Capítulo 4) e #strong[externas]. As externas se dividem em dívida e capital próprio, e em #emph[intermediadas] (bancos) e de #emph[mercado] (emissão de títulos para investidores). A escolha é ditada pelo tamanho e perfil da empresa, pelo prazo e pelo propósito, pelo custo e pela flexibilidade (Capítulo 8). O Livro de Investimentos descreve o sistema financeiro (Capítulos 1 e 2) e o crédito privado (Capítulo 7); aqui o olhar é o de quem capta.

#table(
  columns: (1fr, 1.2fr, 1.8fr),
  table.header([Fonte], [Uso típico], [Características principais]),
  [Crédito bancário (capital de giro, conta garantida, financiamento de máquinas)], [Giro e investimentos pequenos e médios], [Rápido; relacionamento; garantias; custo indexado ao CDI ou prefixado; prazos curtos a médios.],
  [Bancos de fomento (BNDES e outros) e fundos setoriais], [Investimento de longo prazo, infraestrutura, exportação], [Prazos longos, taxas muitas vezes subsidiadas; exigências de projeto e garantia; repasses por bancos.],
  [Debêntures e notas comerciais], [Médias e grandes empresas, prazos de 3 a 10 anos], [Oferta pública (rito ordinário ou automático) ou colocação privada; escritura com covenants; rating; custo em CDI + spread ou IPCA + taxa.],
  [CRI, CRA, FIDC e outros recebíveis], [Financiamento lastreado em ativos (imóveis, agro, recebíveis)], [Securitização: separa o risco do ativo do risco da empresa; custos de estruturação.],
  [Arrendamento mercantil], [Equipamentos e veículos], [Financia o uso do bem; reconhecido no balanço (CPC 06); ver Capítulo 2.],
  [Ações (IPO, #emph[follow-on])], [Crescimento, redução de dívida, saída de sócios], [Sem obrigação de pagamento; diluição; custos e exigências de governança.],
  [Capital de risco (#emph[venture capital], #emph[private equity])], [Empresas jovens ou fechadas em crescimento], [Aporte com participação e direitos de controle; saída em prazo definido.],
)

=== 10.2 Dívida: características e custo efetivo

Uma dívida define: #strong[prazo] e perfil de amortização (pagamento único ou parcelas); #strong[remuneração] (prefixada, pós-fixada em CDI ou indexada à inflação, e em moeda estrangeira); #strong[garantias] (reais, como alienação fiduciária, ou fidejussórias, como aval); #strong[cláusulas restritivas] (#emph[covenants]), que limitam endividamento, distribuição de dividendos e venda de ativos e obrigam a manter indicadores, como dívida líquida sobre EBITDA abaixo de um teto e cobertura de juros acima de um piso; e #strong[opções embutidas] (resgate antecipado, conversão). O #emph[custo efetivo] (a taxa interna dos fluxos, líquida de comissões e despesas) é a medida comparável, e a decisão deve considerar também o risco de refinanciamento: dívida de curto prazo é, em geral, mais barata, mas obriga a renegociar em condições incertas.

#exemplo("covenant e folga")[
  A Alfa tem dívida líquida de 850 e EBITDA de 620, ou seja, 1,37 vez. Um covenant de dívida líquida sobre EBITDA abaixo de 3,0 permite, com a dívida atual, queda do EBITDA até $850/3 = "283,3"$ (queda de 54%). Se a empresa pretende captar mais 600 para uma aquisição, a dívida passa a 1.450 e a razão a 2,34 (com o EBITDA atual); a folga cai para 22%: se o EBITDA recuar mais de 22% (para menos de 483), há descumprimento. O covenant limita a capacidade de endividamento mais que o custo do dinheiro.
]

#mercado[
  As ofertas públicas de debêntures e notas comerciais seguem a Resolução CVM 160/2022, em vigor desde janeiro de 2023, que substituiu as Instruções CVM 400 e 476 e prevê dois ritos de registro: o ordinário e o automático (neste, o registro não passa por análise prévia da CVM, nas hipóteses do art. 26, o que preserva a agilidade do antigo regime de esforços restritos). As debêntures podem ter incentivos fiscais para o investidor quando financiam projetos de infraestrutura (Lei 12.431/2011, que prevê alíquota zero para pessoas físicas em certas debêntures de infraestrutura; a Lei 14.801/2024 criou as #emph[debêntures de infraestrutura], com regime próprio e tributação pelas alíquotas da renda fixa, sem a alíquota zero), o que reduz o custo para a emissora; certificados de recebíveis imobiliários e do agronegócio são isentos para pessoas físicas se emitidos e integralizados até 2026, e sofrem retenção de 5% se emitidos a partir de 2027 (Lei 15.588/2026, arts. 36 e 38). As condições mudam, e devem ser conferidas em cada operação. O spread de emissão depende do #emph[rating], da liquidez e do prazo (Livro de Investimentos, Capítulo 7).
]

=== 10.3 Emissão de ações

Uma empresa pode abrir o capital em #strong[oferta pública inicial] (IPO) ou, já aberta, emitir novas ações em #strong[oferta subsequente] (#emph[follow-on]). O processo envolve: escolha dos coordenadores (bancos), avaliação da empresa, preparação do prospecto, registro na CVM, #emph[roadshow] e #strong[bookbuilding] (coleta de intenções de compra para definir o preço), e a alocação, com eventual opção de lote suplementar (#emph[greenshoe]) para estabilizar o preço. A oferta pode ser #emph[primária] (a empresa recebe os recursos, diluindo os sócios) ou #emph[secundária] (os sócios vendem, e a empresa nada recebe).

Os custos incluem comissões dos bancos (em geral alguns por cento do valor), despesas de registro, advogados e auditores. Há também um custo implícito, a #strong[subprecificação] (#emph[underpricing]): em média, o preço do primeiro dia de negociação supera o da oferta, e a diferença é riqueza que os sócios antigos deixam para os novos investidores. Por exemplo, um IPO de 100 milhões de ações a R\$ 20 levanta 2.000 brutos; com comissão de 6% (120), a empresa recebe 1.880 líquidos; se a ação fecha o primeiro dia a R\$ 23 (alta de 15%), a "riqueza deixada na mesa" é de $(23 - 20) times 100 = 300$, o que somado às comissões leva o custo efetivo da captação a 21% do valor levantado. A teoria atribui a subprecificação à assimetria de informação entre emissores e investidores.

#strong[Oferta com direito de preferência.] A lei dá aos acionistas preferência para subscrever o aumento de capital, na proporção das ações que possuem (art. 171 da Lei 6.404/1976), com prazo de exercício fixado pelo estatuto ou pela assembleia, não inferior a 30 dias (§4º), o que protege contra a diluição. Há uma exceção importante na prática: o estatuto da companhia aberta com capital autorizado pode prever a emissão sem preferência, ou com prazo menor, quando a colocação se faz por venda em bolsa ou subscrição pública (art. 172). Quando a preferência existe, seu valor pode ser calculado.

#exemplo("direito de subscrição (rights)")[
  A empresa tem 1.000 ações a R\$ 10 e emite uma ação nova a R\$ 8 para cada quatro antigas: 250 ações novas e captação de 2.000. O valor da empresa após a oferta é $10.000 + 2.000 = 12.000$, e o preço teórico ex-direitos é $12.000/1.250 = "R$ 9,60"$. Cada ação antiga perde R\$ 0,40 de preço, e o direito de subscrever compensa exatamente isso: o acionista que exerce paga R\$ 8 por uma ação que vale R\$ 9,60 (ganho de R\$ 1,60 por ação nova, ou R\$ 0,40 por ação antiga). O acionista que não participa, mas vende seu direito, recebe o mesmo valor. Quem não exerce nem vende é diluído.
]

=== 10.4 Capital de risco

Empresas jovens, sem histórico ou garantias, dificilmente obtêm dívida; recorrem a fundos de #emph[venture capital] e #emph[private equity], que compram participações em troca de capital e de direitos (assento no conselho, preferência na liquidação, antidiluição). As rodadas são avaliadas pelo #strong[valor pré-dinheiro] (#emph[pre-money]) e pelo #strong[pós-dinheiro] ($"pós" = "pré" + "aporte"$); a participação do investidor é $"aporte" slash "pós"$.

#exemplo("rodadas e diluição")[
  Uma #emph[startup] com valor pré-dinheiro de 40 recebe aporte de 10: o valor pós-dinheiro é 50, e o investidor fica com 20%. Os fundadores, com 100% antes, ficam com 80%. Numa segunda rodada, com valor pré-dinheiro de apenas 30 (rodada de queda, #emph[down round]) e aporte de 15, o novo investidor fica com $15/45 = "33,3%"$ e os fundadores caem a $80% times (1 - "33,3%") = "53,3%"$. A estrutura de preferências e de antidiluição determina quem absorve a queda.
]

Os fundos avaliam as empresas com taxas-alvo muito superiores às do capital aberto (nos estágios iniciais, de dois dígitos altos ao ano; ordem de grandeza ilustrativa) e realizam o ganho na saída, por IPO ou venda estratégica. A taxa-alvo não é o retorno esperado: aplica-se ao cenário de sucesso, e parte dela apenas compensa as muitas empresas da carteira que fracassam. Para a empresa, o custo não é só a diluição, mas a perda de controle e a exigência de governança; o benefício é o acesso a recursos, rede e disciplina.

=== 10.5 Financiamento estruturado e projetos

Em #strong[securitização], a empresa vende recebíveis a um veículo (como um FIDC), que emite cotas ou títulos a investidores. Se a venda for sem coobrigação, o risco do recebível sai do balanço, e o custo reflete o risco dos devedores e não o da empresa. Em #strong[project finance], um projeto de infraestrutura é financiado por uma sociedade de propósito específico, com dívida de longo prazo paga pelos fluxos do projeto e garantias contratuais (o risco é alocado por contratos); é caro de estruturar, mas permite alavancagem alta e isola o risco. Ambos exigem contratos cuidadosos e, no balanço, tratamento contábil consistente (consolidação ou não, conforme o controle).

=== 10.6 Como escolher

Cinco critérios resumem a escolha. #strong[Casamento de prazos:] financiar ativos de longo prazo com recursos de longo prazo e giro com recursos de curto, para evitar o risco de refinanciamento. #strong[Casamento de moedas e indexadores:] receita em reais com dívida em dólares cria risco cambial (Capítulo 12). #strong[Custo total:] taxa efetiva, incluindo comissões, tributos e garantias exigidas. #strong[Flexibilidade e covenants:] possibilidade de amortizar antes, de distribuir dividendos e de captar mais. #strong[Disponibilidade e velocidade:] o crédito bancário é rápido; um IPO, lento e dependente de janela de mercado.

#resumo[
  As fontes de financiamento incluem lucros retidos, crédito bancário, bancos de fomento, debêntures e notas comerciais, securitização, arrendamento, ações e capital de risco. A dívida se define por prazo, remuneração, garantias, covenants e opções embutidas; o custo efetivo é a taxa interna dos fluxos líquidos, e os covenants limitam a capacidade de endividamento tanto quanto o custo. A emissão de ações envolve bookbuilding, comissões e subprecificação, e as ofertas com preferência protegem da diluição, cujo valor se calcula pelo preço ex-direitos. O capital de risco se avalia pelo valor pré e pós-dinheiro, com diluição nas rodadas. A escolha equilibra prazo, moeda, custo, flexibilidade e disponibilidade.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Comparar custos nominais de fontes diferentes sem calcular o custo efetivo, com comissões e tributos.
  - Escolher uma fonte sem olhar covenants e garantias, que podem limitar mais que o custo.
  - Descasar prazo, moeda e indexador entre ativo e passivo; e esquecer o custo implícito da subprecificação em ofertas de ações.
]

#exercicios[
  + Uma debênture de 1.000, de cinco anos, paga cupom anual de 13% e custa 2,5% em despesas de emissão. Calcule o custo efetivo (taxa interna dos fluxos, em tentativa) e compare com 13%.
  + Dívida líquida de 1.800 e EBITDA de 1.000. O covenant exige dívida líquida sobre EBITDA abaixo de 2,5. Qual a folga de queda do EBITDA? Quanto de dívida adicional é possível com EBITDA constante?
  + Um empréstimo de 500 a quatro anos com juros de 8% ao ano e principal ao final, para uma empresa cujo custo de mercado é de 12%. Calcule o valor presente do subsídio.
  + IPO de 50 milhões de ações a R\$ 40, comissão de 5%, despesas de 10 e fechamento do primeiro dia a R\$ 44. Calcule o valor líquido recebido, a subprecificação em reais e o custo total como porcentagem do levantado.
  + Uma empresa com 2.000 ações a R\$ 15 faz oferta com direito de preferência de 1 ação nova para cada 5 antigas, a R\$ 12. Calcule o preço teórico ex-direitos, o valor de cada direito e o resultado de um acionista com 500 ações que exerce integralmente e de outro que vende os direitos.
  + Startup com valor pré-dinheiro de 24 e aporte de 6. Calcule o valor pós-dinheiro e a participação do investidor. Na rodada seguinte, aporte de 12 com valor pré-dinheiro de 48: calcule a participação do novo investidor e a do primeiro, depois da diluição.
  + Receita em reais e dívida de US\$ 20 milhões. Por que há risco cambial? Descreva duas formas de mitigá-lo.
  + Compare crédito bancário e debêntures para uma empresa média quanto a custo, prazo, flexibilidade e exigência de informação.
  + Uma empresa de recebíveis considera cedê-los a um FIDC com desconto de 8% sem coobrigação, com prazo médio de 60 dias. Calcule a taxa efetiva mensal e anual composta.
  + Dê três razões por que uma empresa pode preferir emitir debêntures a ações e três razões para o contrário.
]
