= Derivativos

#objetivos(
  [Definir derivativos e descrever termo, futuro, opções, swaps e produtos estruturados.],
  [Calcular o PU do DI futuro, o preço justo de um futuro e o prêmio de uma opção (binomial e Black-Scholes).],
  [Interpretar as gregas e montar estratégias de hedge, renda e especulação com payoff conhecido.],
  [Identificar riscos de margem, alavancagem, contraparte e liquidez, e aprender com casos de perdas.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Especificações de contratos, normas e casos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Tamanhos de contrato, margens e regras mudam; consulte as especificações vigentes da B3.
]

== Contexto e Conceitos

=== O que são e para que servem

*Derivativos* são contratos cujo valor *deriva* de outro ativo ou variável (o *ativo-objeto*): ações, índices, juros, câmbio, commodities ou mesmo clima. Têm três usos: *hedge* (proteção contra variações adversas), *especulação* (apostar na direção do preço, geralmente com alavancagem) e *arbitragem* (explorar diferenças de preço entre mercados). Na economia real, são essenciais: o produtor de soja trava o preço de venda, a empresa com dívida em dólar se protege da alta da moeda, o gestor protege uma carteira de ações em um momento de incerteza.

=== Como surgiram

Contratos a termo existem há séculos: o arroz em Osaka (século XVII) e o trigo em Chicago (século XIX) deram origem às primeiras bolsas de futuros (a *Chicago Board of Trade*, de 1848). Opções negociadas em bolsa surgiram em 1973, com a *Chicago Board Options Exchange* e a publicação do modelo de *Black, Scholes e Merton* no mesmo ano (Nobel de 1997). No Brasil, a *BM&F* (1985) negociava futuros e, depois da fusão com a Bovespa (2008) e da criação da B3 (2017), concentra a negociação de derivativos de ações, índices, juros, câmbio e commodities.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Ativo-objeto (subjacente)], [Ativo ou variável de que o derivativo depende],
  [Posição comprada e vendida], [Quem lucra com a alta; quem lucra com a queda],
  [Termo], [Contrato a prazo, personalizado, sem ajuste diário],
  [Futuro], [Contrato padronizado em bolsa, com ajuste diário],
  [Opção (Call e Put)], [Direito de comprar ou vender a um preço fixo],
  [Titular e lançador], [Comprador e vendedor da opção],
  [Strike e prêmio], [Preço de exercício; preço pago pela opção],
  [Exercício], [Uso do direito pelo titular],
  [Valor intrínseco e de tempo], [Ganho se exercida hoje; valor da possibilidade futura],
  [ITM, ATM e OTM], [No dinheiro, no preço e fora do dinheiro],
  [Swap], [Troca de fluxos entre duas partes],
  [Nocional], [Valor de referência para calcular os fluxos],
  [Margem de garantia], [Depósito exigido para cobrir perdas potenciais],
  [Ajuste diário], [Liquidação diária de ganhos e perdas dos futuros],
  [Chamada de margem], [Exigência de reforço das garantias],
  [Hedge e razão de hedge], [Proteção e proporção entre o derivativo e a posição protegida],
  [Basis], [Diferença entre o preço à vista e o futuro],
  [Volatilidade implícita e histórica], [Volatilidade que justifica o prêmio de mercado; calculada a partir do passado],
  [Gregas], [Sensibilidades do prêmio a preço, tempo, volatilidade e juros],
  [COE], [Certificado de Operações Estruturadas, emitido por bancos],
  [Contraparte central], [Entidade que garante as operações (câmara da B3)],
)

== Mecânica Detalhada

=== Comparativo dos quatro contratos básicos

#tabela(
  columns: (auto, 1fr, 1fr, 1fr, 1fr),
  header: ([Característica], [Termo], [Futuro], [Opção], [Swap]),
  [Local], [Balcão], [Bolsa], [Bolsa ou balcão], [Balcão registrado],
  [Padronização], [Não], [Sim], [Sim (bolsa)], [Não],
  [Obrigação], [Das duas partes], [Das duas partes], [Do lançador; direito do titular], [Das duas partes],
  [Ajuste], [No vencimento], [Diário], [Prêmio na compra; margem do lançador], [Em datas definidas],
  [Risco de contraparte], [Sim], [Praticamente nulo (câmara)], [Nulo na bolsa], [Sim, sem câmara],
  [Custo inicial], [Zero], [Margem], [Prêmio (comprador)], [Zero],
)

=== Mercado futuro: margem e ajuste diário

Um *futuro* tem ativo-objeto, tamanho, vencimento e cotação padronizados. A *câmara da B3* assume o papel de contraparte para comprador e vendedor, o que elimina o risco de que uma das partes não pague. Para operar, o participante deposita *margem de garantia* (dinheiro, títulos públicos e outros ativos aceitos). A cada dia, o contrato é *marcado a mercado*: o lucro é creditado e o prejuízo, debitado em dinheiro (*ajuste diário*). Se a margem cai abaixo do exigido, ocorre a *chamada de margem*; sem reforço, a posição é encerrada.

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Contrato], [Ativo-objeto e tamanho (referência)], [Uso típico]),
  [DI1], [Taxa do CDI acumulada até o vencimento; contrato de R\$ 100.000 no vencimento], [Hedge e aposta em juros; base da curva de juros],
  [DOL e WDO], [Dólar comercial; US\$ 50.000 (cheio) e US\$ 10.000 (mini)], [Hedge cambial],
  [IND e WIN], [Índice Bovespa; R\$ 1,00 por ponto (cheio) e R\$ 0,20 (mini)], [Hedge de carteira de ações],
  [Boi, milho, soja, café], [Commodities agrícolas], [Hedge de produtores e consumidores],
)

Os *meses de vencimento* usam letras: F (jan), G (fev), H (mar), J (abr), K (mai), M (jun), N (jul), Q (ago), U (set), V (out), X (nov), Z (dez). *DI1F28* é o contrato de DI com vencimento em janeiro de 2028.

=== Opções em detalhe

- *Estilos:* Americana (exercício até o vencimento; comum em opções de ações) e europeia (só no vencimento; comum em opções de índice).
- *Vencimento:* Opções de ações vencem na *terceira sexta-feira* do mês.
- *Situação:* A Call está ITM se $S > K$; a Put, se $S < K$.
- *Valor intrínseco e de tempo:* $"Prêmio" = "Intrínseco" + "Tempo"$. O valor de tempo vai a zero no vencimento (o *theta*).
- *Exercício e liquidação:* Na maioria das opções de ações, o exercício implica entrega física (compra ou venda do ativo); as de índice liquidam em dinheiro.
- *Lançamento coberto, a descoberto:* O lançador de Call coberto possui a ação; o descoberto não possui e assume risco potencialmente ilimitado.

=== Fatores do prêmio

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Fator], [Call], [Put]),
  [Preço do ativo sobe], [Prêmio sobe], [Prêmio cai],
  [Strike mais alto], [Prêmio cai], [Prêmio sobe],
  [Mais tempo], [Prêmio sobe], [Prêmio sobe (em geral)],
  [Volatilidade maior], [Prêmio sobe], [Prêmio sobe],
  [Juros mais altos], [Prêmio sobe], [Prêmio cai],
  [Dividendos esperados], [Prêmio cai], [Prêmio sobe],
)

=== Swaps, termo e produtos estruturados

- *Swaps:* Trocam fluxos como *CDI × prefixado* ou *CDI × variação cambial + cupom*. São registrados na B3 e usados por empresas e bancos para converter dívidas e gerir risco. Sem câmara, há *risco de contraparte*.
- *Termo:* Contrato bilateral com liquidação no vencimento.
- *COE:* Combina renda fixa e derivativos; pode ter capital protegido ou não; *não conta com o FGC*.
- *Opções flexíveis e derivativos de balcão:* Permitem personalizar strike, prazo e ativo, com maior risco de crédito e menor liquidez.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou fonte (a conferir)]),
  [Registro obrigatório de derivativos de balcão], [Normas do CMN e do Banco Central; registro na B3 ou em entidade autorizada],
  [Contratos futuros e de opções], [Regulamentos e especificações da B3, aprovados pela CVM],
  [Derivativos em fundos de investimento], [Resolução CVM 175 e anexos],
  [Hedge accounting], [Pronunciamentos do CPC (alinhados às IFRS)],
  [Câmara e margem], [Regulamentos da câmara de compensação da B3],
  [COE], [Resoluções do CMN e do BCB; regras da CVM],
)

== Matemática dos Derivativos

=== DI futuro: PU e sensibilidade

O PU de um DI é o valor presente de R\$ 100.000 à taxa negociada:
$ "PU" = 100.000 / (1 + i)^("du" / 252) $
Com $i = 13,70\%$ e 300 dias úteis, $"PU" = 85.825,93$; a $13,71\%$, $85.816,94$. A variação de um centésimo de ponto percentual na taxa altera o PU em cerca de *R\$ 8,99 por contrato* (*DV01*). O DI é negociado em *taxa*: quem *compra* DI fica comprado em taxa e lucra quando a taxa sobe (o PU cai); quem *vende* lucra quando a taxa cai. Em termos de PU, as pontas se invertem: comprar taxa equivale a vender PU.

=== Preço justo de um futuro

Para um ativo que não paga renda e custa $r$ ao ano para ser carregado, o futuro com prazo $T$ vale $F = S (1 + r)^T$. Para o dólar, vale a *paridade coberta de juros*:
$ F = S times ((1 + r_("BRL")) / (1 + r_("USD")))^T $
Se $F$ estiver acima do valor teórico, vende-se o futuro e compra-se o ativo (arbitragem de cash and carry), até a diferença desaparecer.

=== Opções: payoff no vencimento

Para uma Call comprada, o resultado por unidade é $max(S_T - K, 0) - C$; para uma Put comprada, $max(K - S_T, 0) - P$. Para o lançador, o sinal se inverte. O *ponto de equilíbrio* da Call é $K + C$; o da Put, $K - P$.

=== Paridade put-call

Para opções europeias sobre um ativo sem dividendos, uma carteira com Call comprada e Put vendida (mesmo strike $K$ e prazo $T$) tem o payoff de uma posição comprada no ativo financiada ao valor $K$: $C - P = S - K e^(-r T)$. Se a relação for violada, há arbitragem.

=== Modelo binomial de um período

Seja $S$ o preço atual; no próximo período, vale $S u$ (alta) ou $S d$ (queda); a taxa livre de risco por período é $r$. Uma carteira que replica a opção elimina o risco; o preço da opção é o *valor esperado descontado sob a probabilidade neutra ao risco* $q$:
$ q = (1 + r - d) / (u - d) #h(2em) C = (q times C_u + (1 - q) times C_d) / (1 + r) $
Com $S = 30$, $K = 30$, $u = 1,10$, $d = 0,90$ e $r = 2,5\%$: $q = 0,625$; $C_u = 3$, $C_d = 0$; $C = 0,625 times 3 / 1,025 = 1,83$. Com muitos períodos, o modelo converge para Black-Scholes.

=== Black-Scholes

Para uma Call europeia sobre ativo sem dividendos:
$ C = S N(d_1) - K e^(-r T) N(d_2) #h(2em) d_1 = (ln(S / K) + (r + sigma^2 / 2) T) / (sigma sqrt(T)) #h(2em) d_2 = d_1 - sigma sqrt(T) $
em que $r$ é a taxa contínua, $sigma$ a volatilidade, $T$ o prazo em anos e $N(dot)$ a distribuição normal acumulada. A Put segue da paridade.

#exemplo(title: "Exemplo Prático — Prêmio e Gregas")[
  Ação a *R\$ 30*, strike *R\$ 30*, $r = 10\%$, $sigma = 30\%$, $T = 0,25$: $d_1 = 0,2417$, $d_2 = 0,0917$; *Call* $= 2,17$ e *Put* $= 1,43$ (paridade: $2,17 - 1,43 = 0,74 = 30 - 29,26$).
  - *Delta* da Call $= N(d_1) = 0,5955$; da Put, $-0,4045$.
  - *Gama* $= n(d_1) / (S sigma sqrt(T)) = 0,0861$.
  - *Vega* $= S n(d_1) sqrt(T) / 100 = 0,0581$ por ponto de volatilidade.
  - *Teta* $approx -0,0139$ por dia; *Rô* $approx 0,0392$ por ponto de juros.
]

=== Volatilidade implícita

Dado o prêmio de mercado, a volatilidade que reproduz o preço no modelo é a *volatilidade implícita*. Para uma Call de R\$ 2,60 com os mesmos parâmetros, $sigma approx 37,4\%$: o mercado precifica mais risco que os 30% do modelo original. Ela é a "linguagem" em que se cotam opções.

=== Hedge com futuros: razão de hedge

Para proteger uma carteira de valor $V$ e beta $beta$ em relação ao índice, vende-se $N = beta V / (F times m)$ contratos, em que $F$ é o nível do índice e $m$ o multiplicador por ponto. Com carteira de R\$ 1.000.000, $beta = 1,2$, Ibovespa futuro a 130.000 pontos e multiplicador de R\$ 1,00: $N = 1,2 times 1.000.000 / 130.000 approx 9$ contratos. Para o dólar, exportador com US\$ 1.000.000 a receber vende $1.000.000 / 50.000 = 20$ contratos DOL.

=== Swap CDI × prefixado

Em um swap de nocional $N$, a parte que *paga prefixado* $p$ e *recebe CDI* acumulado $c$ tem resultado $N (c - p)$. Com nocional de R\$ 10 milhões, prefixado de 13,00% e CDI acumulado de 13,65% em um ano, quem paga pré e recebe CDI ganha $10.000.000 times 0,0065 = "R\$" 65.000$.

== Exemplos Graduados

=== Nível 1 — Payoff de Call e Put

Call comprada de strike R\$ 30 e prêmio de R\$ 2: ação a R\$ 36 dá lucro de R\$ 4; a R\$ 32, resultado zero; a R\$ 28, perda máxima de R\$ 2. Put comprada de strike R\$ 30 e prêmio de R\$ 1,50: ação a R\$ 25 dá lucro de R\$ 3,50; acima de R\$ 30, perda de R\$ 1,50.

=== Nível 2 — Hedge e DI

Uma empresa tem *dívida de R\$ 10 milhões a CDI + 1%* e teme alta de juros. Ela *compra taxa no DI futuro* (ou contrata swap em que paga prefixado e recebe CDI): se o CDI subir, perde na dívida e ganha no derivativo. O *exportador* com receita de US\$ 1.000.000 em seis meses vende 20 contratos de dólar; se o dólar cair, perde na receita e ganha nos futuros; se subir, o contrário: o resultado fica em torno do preço travado.

=== Nível 3 — Estratégias com opções

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Estratégia], [Montagem e números (ação a R\$ 30)], [Resultado]),
  [Venda coberta], [Possui a ação e vende Call de strike 33 por R\$ 1,20], [Ganho máximo R\$ 4,20 (3 de valorização + prêmio); equilíbrio a R\$ 28,80; perda se cair abaixo],
  [Compra protegida], [Possui a ação e compra Put de strike 30 por R\$ 1,43], [Perda máxima R\$ 1,43; equilíbrio a R\$ 31,43],
  [Collar], [Ação + compra de Put (30) + venda de Call (33)], [Perda e ganho limitados; custo próximo de zero],
  [Trava de alta], [Compra Call 28 por 3,00; vende Call 32 por 1,20], [Custo 1,80; ganho máximo 2,20; equilíbrio 29,80],
  [Straddle], [Compra Call e Put de strike 30 (prêmios 2,17 e 1,43)], [Custo 3,59; lucra abaixo de 26,41 e acima de 33,59],
)

#figure(
  graf-linhas(
    series: (
      ([Straddle (compra Call e Put, strike 30)], rgb("#2B6CB0"), ((20, 6.41), (30, -3.59), (40, 6.41))),
      ([Venda coberta (ação + venda de Call 33)], rgb("#C53030"), ((20, -8.8), (28.8, 0), (33, 4.2), (40, 4.2))),
    ),
    xmin: 20, xmax: 40, ymin: -10, ymax: 8,
    xticks: range(20, 41, step: 5).map(v => (v, str(v))),
    yticks: ((-10, "−10"), (-6, "−6"), (-2, "−2"), (0, "0"), (2, "2"), (4, "4"), (8, "8")),
    xlabel: [Preço da ação no vencimento (R\$)],
    ylabel: [Resultado por ação (R\$)],
  ),
  caption: [O straddle aposta em movimento forte; a venda coberta gera renda, mas limita o ganho e mantém o risco de queda.],
  supplement: [Figura],
)

=== Nível 4 — Um caso de risco: margem e alavancagem

Um investidor deposita *R\$ 20.000* de margem e compra 2 contratos de dólar cheio (US\$ 100.000 de exposição, ou R\$ 500.000 com dólar a R\$ 5,00). Se o dólar cair 3% (R\$ 0,15), o prejuízo diário é de $100.000 times 0,15 = "R\$" 15.000$: *75% da margem em um dia*. Uma nova queda de 1% o obriga a depositar mais ou ter a posição encerrada. A alavancagem de 25 vezes ($500.000 / 20.000$) transforma pequenas oscilações em perdas grandes; a mesma lógica vale para os ganhos.

== Tópico Avançado: Derivativos Exóticos e Estruturados

Além das opções "de baunilha" (_vanilla_), existem derivativos com payoffs mais complexos, em geral negociados no balcão, com *preços dados por modelos* e *liquidez menor*.

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Tipo], [Payoff], [Observação]),
  [Digital (binária) cash-or-nothing], [Paga um valor fixo se $S_T > K$], [Preço: $e^(-r T) N(d_2)$ por unidade],
  [Digital asset-or-nothing], [Entrega o ativo se $S_T > K$], [Preço: $S N(d_1)$],
  [Barreira (knock-in e knock-out)], [A opção passa a existir (ou deixa de existir) se o preço tocar uma barreira], [Mais barata que a vanilla; risco de _gap_ na barreira],
  [Asiática], [Payoff sobre a *média* do preço no período], [Menor volatilidade efetiva; mais barata],
  [Lookback], [Usa o máximo ou o mínimo do período], [Mais cara; "arrependimento zero"],
  [Composta e _forward start_], [Opção sobre opção; opção que começa no futuro], [Estruturas de tesouraria],
  [Swaption, cap, floor e collar de juros], [Opções sobre swaps e taxas de juros], [Hedge de dívida pós-fixada],
  [CDS (credit default swap)], [O comprador paga um spread; recebe $(1 - R) times N$ no evento de crédito], [Proteção contra calote; negociado no balcão],
  [Total return swap], [Troca o retorno total de um ativo por uma taxa], [Alavancagem; caso Archegos (2021)],
  [Swap de variância], [Paga a diferença entre variância realizada e contratada], [Aposta em volatilidade],
  [Autocall e notas estruturadas], [Resgate antecipado se o ativo atingir um nível; cupom condicional], [Embutidas em COEs; risco de perda do capital],
)

*Exemplo numérico (parâmetros do capítulo: $S = K = 30$, $r = 10\%$, $sigma = 30\%$, $T = 0,25$).* Uma *opção digital de caixa* que paga R\$ 1 se $S_T > 30$ vale $e^(-0,025) N(d_2) = 0,9753 times 0,5365 = "R\$" 0,52$: a probabilidade neutra ao risco de exercício, descontada. A *asset-or-nothing* vale $30 times 0,5955 = "R\$" 17,86$. Pela decomposição, uma Call vanilla é a asset-or-nothing menos $K$ vezes a cash-or-nothing: $17,86 - 30 times 0,5233 = 2,17$ (confere com o preço da Call). Para uma *asiática* de média aritmética, uma aproximação usa volatilidade efetiva menor, cerca de $sigma / sqrt(3) = 17,3\%$, o que reduz o prêmio. Para uma *barreira*, a *paridade entrada-saída* (_in-out parity_): $"Call vanilla" = "Knock-in" + "Knock-out"$ (com a mesma barreira).

*CDS:* comprador de proteção de R\$ 10 milhões a um spread de 200 pontos-base paga $0,02 times 10.000.000 = 200.000$ ao ano; se ocorrer um evento de crédito e a *recuperação* for de 40%, recebe $(1 - 0,40) times 10.000.000 = "R\$" 6.000.000$. O spread aproxima a *perda esperada anual*: $"PD" times "LGD" approx 2\%$, com $"LGD" = 60\%$, implica $"PD" approx 3,3\%$ ao ano.

*Riscos:* *risco de modelo* (a precificação depende de hipóteses sobre volatilidade e comportamento do preço), *risco de gap na barreira*, *iliquidez*, *marcação a modelo* (preços de balcão) e *risco de contraparte*. Casos como a quebra de produtos de volatilidade (2018) e o _Archegos_ (2021) mostram que a *complexidade amplia o risco* quando não compreendida.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [1994 — Orange County (EUA)], [O condado perdeu cerca de US\$ 1,7 bilhão com derivativos de juros e alavancagem em títulos], [Alavancagem com juros em alta destrói patrimônio público],
  [1995 — Barings], [Um operador em Cingapura escondeu perdas em futuros do índice Nikkei, e o banco centenário quebrou], [Controles internos e segregação de funções são vitais],
  [1998 — LTCM], [Fundo muito alavancado em arbitragens quase quebrou após a crise da Rússia e foi socorrido por bancos], [Modelos falham em crises; correlações mudam],
  [2008 — Sadia e Aracruz (Brasil)], [Empresas perderam bilhões de reais com derivativos cambiais quando o dólar disparou], [Hedge mal calibrado vira especulação; entenda os cenários extremos],
  [2008 — Société Générale], [Um operador acumulou posições fraudulentas e causou prejuízo de cerca de 4,9 bilhões de euros], [Risco operacional e fraude em derivativos],
  [2012 — Knight Capital], [Falha de software executou ordens indevidas e gerou prejuízo de cerca de US\$ 440 milhões em 45 minutos], [Risco tecnológico e de modelo],
  [2018 — Produtos de volatilidade], [Um produto inverso atrelado ao VIX perdeu quase todo o valor em um dia], [Produtos complexos podem ter perda total em eventos extremos],
)

Os resumos acima são fatos amplamente noticiados; confira valores e datas em fontes primárias.

== Comparativos e Quando Usar Cada Instrumento

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Objetivo], [Instrumento comum], [Vantagem], [Cuidado]),
  [Proteger carteira de ações], [Put, collar ou venda de futuro de índice], [Limita perda; flexibilidade], [Custo do prêmio; hedge imperfeito (beta)],
  [Travar câmbio de uma receita ou dívida], [Dólar futuro, termo ou swap], [Previsibilidade do caixa], [Abre mão do ganho em cenário favorável; margem],
  [Travar custo de juros], [DI futuro ou swap], [Converte pós em pré (ou o inverso)], [Marcação a mercado e margem],
  [Gerar renda em carteira], [Venda coberta], [Prêmio recebido], [Limita ganhos; não protege quedas fortes],
  [Apostar em volatilidade], [Straddle], [Lucra com movimento em qualquer direção], [Custo alto; perda se o mercado ficar parado],
  [Exposição alavancada], [Futuros e opções], [Pouco capital], [Perda pode superar o capital],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Aspecto], [Hedge], [Especulação]),
  [Objetivo], [Reduzir risco existente], [Assumir risco para lucrar],
  [Resultado esperado], [Estabilizar o fluxo de caixa], [Retorno maior, com risco maior],
  [Quem usa], [Empresas, produtores, gestores], [Operadores e investidores com apetite],
  [Risco principal], [Descasamento entre hedge e posição], [Alavancagem e perda total do capital],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Operar derivativos sem entender a *alavancagem*: o prejuízo pode superar o capital depositado.
2. Comprar opções muito OTM por serem "baratas": a maioria vira pó.
3. Vender opções *descobertas*, sobretudo Calls, sem limite de perda.
4. Esquecer da *chamada de margem* em dias de forte volatilidade.
5. Tratar o hedge como especulação disfarçada (volume maior que a exposição real).
6. Achar que Black-Scholes prevê preços; é um modelo com premissas.
7. Comparar prêmios sem considerar a volatilidade implícita e o prazo.
8. Ignorar o risco de contraparte em operações de balcão.

*Casos-limite*
- *Exercício antecipado e dividendos:* a data de ex-dividendo pode antecipar o exercício de Calls americanas.
- *Liquidez:* opções e vencimentos pouco negociados têm spreads grandes; encerrar a posição pode custar caro.
- *Ajuste por eventos corporativos:* desdobramentos e bonificações alteram strike e quantidade.
- *Vencimento em feriado:* o vencimento é antecipado ou postergado conforme o calendário.
- *Hedge imperfeito:* o beta da carteira muda e o hedge precisa ser reajustado.
- *Basis:* o futuro e o ativo podem divergir antes do vencimento.
- *Marcação a mercado de swaps:* o valor pode ser muito diferente do nocional.

== Exercícios

*Nível 1 — Básico*
1. Qual a diferença entre contrato a termo e contrato futuro?
2. Qual o resultado de uma Call de strike R\$ 30 e prêmio de R\$ 2 se a ação for a R\$ 36? E a R\$ 28?
3. O que significa *DI1F28*?
4. Qual o equilíbrio de uma Put comprada de strike R\$ 30 e prêmio de R\$ 1,50?
5. Qual o papel da câmara de compensação em um futuro?
6. Diferencie opção americana e europeia.
7. O que é ajuste diário?
8. Quem corre risco ilimitado: o titular ou o lançador descoberto de uma Call?

*Nível 2 — Intermediário*
9. Calcule o PU do DI com taxa de 12,50% e 126 dias úteis.
10. Qual o valor teórico do dólar futuro de 1 ano com dólar a R\$ 5,00, juros de 13,7% em reais e 4,5% em dólares?
11. Trava de alta: compra de Call 28 (R\$ 3,00) e venda de Call 32 (R\$ 1,20). Custo, ganho máximo, perda máxima e equilíbrio.
12. Venda coberta de Call 33 por R\$ 1,20 sobre ação comprada a R\$ 30. Ganho máximo e equilíbrio.
13. Com $C = 2,17$, $S = 30$, $K = 30$, $r = 10\%$, $T = 0,25$, calcule a Put pela paridade.
14. Binomial: $S = 30$, $K = 30$, $u = 1,10$, $d = 0,90$, $r = 2,5\%$. Calcule $q$ e a Call.
15. Hedge: carteira de R\$ 1.000.000 com beta de 1,2; Ibovespa futuro a 130.000 pontos (R\$ 1,00 por ponto). Quantos contratos vender?
16. Swap: nocional de R\$ 10 milhões; paga 13,00% prefixado e recebe CDI de 13,65% em um ano. Resultado?

*Nível 3 — Avançado*
17. Deduza o preço da opção no modelo binomial por replicação (carteira com $Delta$ ações e dívida).
18. Interprete as gregas de uma Call ATM com delta de 0,60, gama de 0,086, teta de −0,014 e vega de 0,058.
19. Straddle com strike 30 e prêmios totais de R\$ 3,59. Calcule os pontos de equilíbrio.
20. Um investidor deposita R\$ 20.000 e compra 2 contratos de dólar cheio com dólar a R\$ 5,00. Qual a alavancagem e o prejuízo se o dólar cair R\$ 0,15?
21. Explique como uma empresa converte uma dívida pós-fixada em prefixada com derivativos.
22. Por que a volatilidade implícita é chamada de "preço" das opções?

== Gabarito Comentado

*Nível 1*
1. O *termo* é bilateral, personalizado, sem ajuste diário e com risco de contraparte; o *futuro* é padronizado, negociado em bolsa, com ajuste diário e câmara como contraparte.
2. A R\$ 36: $36 - 30 - 2 = "R\$" 4$; a R\$ 28: não exerce e perde o *prêmio de R\$ 2*.
3. Contrato de *DI com vencimento em janeiro de 2028* (F = janeiro).
4. $K - P = 30 - 1,50 = "R\$" 28,50$.
5. É *contraparte central*: assume o risco entre comprador e vendedor e exige margem.
6. Americana: exercício até o vencimento; europeia: só no vencimento.
7. Apuração e liquidação diária dos ganhos e perdas dos futuros.
8. O *lançador descoberto* de Call (perda potencial ilimitada); o titular perde no máximo o prêmio.

*Nível 2*
9. $100.000 / 1,125^(0,5) = "R\$" 94.280,90$.
10. $5,00 times 1,137 / 1,045 = "R\$" 5,44$.
11. Custo *R\$ 1,80*; perda máxima *R\$ 1,80*; ganho máximo $(32 - 28) - 1,80 = "R\$" 2,20$; equilíbrio *R\$ 29,80*.
12. Ganho máximo $(33 - 30) + 1,20 = "R\$" 4,20$; equilíbrio $30 - 1,20 = "R\$" 28,80$.
13. $P = C - S + K e^(-r T) = 2,17 - 30 + 29,26 = "R\$" 1,43$.
14. $q = (1,025 - 0,90) / 0,20 = 0,625$; $C = 0,625 times 3 / 1,025 = "R\$" 1,83$.
15. $N = 1,2 times 1.000.000 / 130.000 = 9,2$, isto é, cerca de *9 contratos vendidos*.
16. $10.000.000 times (0,1365 - 0,13) = "R\$" 65.000$ a favor de quem recebe CDI.

*Nível 3*
17. Monte uma carteira com $Delta$ ações e dívida $B$ que replica o payoff da Call: $Delta S u + B (1 + r) = C_u$ e $Delta S d + B (1 + r) = C_d$. Subtraindo, $Delta = (C_u - C_d) / (S (u - d))$. O valor da Call é $Delta S + B$ (aqui $B < 0$: é o dinheiro tomado emprestado), o que leva à fórmula com probabilidade neutra ao risco.
18. *Delta 0,60:* o prêmio sobe cerca de R\$ 0,60 por R\$ 1 na ação; *gama 0,086:* o delta sobe 0,086 por R\$ 1; *teta:* perde cerca de R\$ 0,014 por dia pelo tempo; *vega 0,058:* ganha R\$ 0,058 por ponto de volatilidade.
19. Equilíbrios: $30 - 3,59 = 26,41$ e $30 + 3,59 = 33,59$.
20. Exposição de R\$ 500.000 sobre R\$ 20.000: *alavancagem de 25 vezes*; prejuízo $100.000 times 0,15 = "R\$" 15.000$ (75% da margem).
21. Dívida a CDI + spread: compra-se taxa no DI futuro (posição que ganha com a alta dos juros) ou contrata-se swap em que paga prefixado e recebe CDI; o CDI recebido compensa o pago na dívida, e resta o custo prefixado.
22. Porque, dado o modelo, o prêmio de mercado corresponde a uma única volatilidade; cotar a volatilidade é cotar o preço, e compara-se entre opções de strikes e prazos diferentes.


== Mercado a Termo, Volatilidade Implícita e o Sorriso de Volatilidade

=== Mercado a termo de ações

No *mercado a termo*, comprador e vendedor combinam hoje a compra e a venda de um ativo em data futura por um *preço a termo*, que embute os juros do período. Para uma ação à vista de R\$ 20,00, com 63 dias úteis até a data de vencimento e taxa de 14,65% ao ano (ilustrativa), o preço a termo teórico é $20 times 1,1465^(63/252) = "R\$" 20,70$, isto é, um prêmio de cerca de *3,48%* sobre o preço à vista no período. Para o comprador a termo, a operação funciona como uma *compra financiada*: ele paga só no vencimento e assume o risco de preço e de crédito da contraparte, mitigado por garantias. As regras de operação, liquidação e tributação do termo estão no regulamento da B3 e na legislação tributária; confira-as.

=== Volatilidade implícita

A *volatilidade implícita* é a volatilidade $sigma$ que, inserida no modelo de Black-Scholes, reproduz o *preço de mercado* da opção; não é observável diretamente, é inferida (resolvendo $"BS"(sigma) = "preço"$ por busca numérica). Exemplo: uma opção de compra no dinheiro (preço do ativo e de exercício de R\$ 100, 3 meses, juros de 10% ao ano) vale R\$ 5,30 com volatilidade de 20% e R\$ 7,22 com 30%. Se o mercado negocia essa opção a *R\$ 5,60*, a volatilidade implícita é de cerca de *21,6%*. Assim, o preço da opção é, em essência, uma *cotação de volatilidade*: comprar uma opção é comprar volatilidade, e a implícita resume as expectativas do mercado sobre o risco futuro (o índice VIX, nos Estados Unidos, é uma medida desse tipo).

=== O sorriso (ou *skew*) de volatilidade

Se Black-Scholes fosse exato, a volatilidade implícita seria a mesma para todos os preços de exercício. Na prática ela varia: em mercados de ações, opções de venda fora do dinheiro têm volatilidade implícita *maior* (demanda por proteção contra quedas), o que produz um *skew* (inclinação) ou *sorriso*. Exemplo ilustrativo, com o ativo a R\$ 100 e prazo de 3 meses: a put de exercício R\$ 90 com volatilidade de 30% custa *R\$ 1,49*; a opção de exercício R\$ 100 a 25% custa *R\$ 6,25* (call); a call de exercício R\$ 110 a 23% custa *R\$ 1,97*. O padrão mostra que o mercado precifica caudas gordas e assimetria, que o modelo de volatilidade constante não captura, e por isso se usam *superfícies de volatilidade* (por exercício e por prazo) e modelos com volatilidade estocástica ou saltos. Os valores são ilustrativos, não correspondem a nenhum ativo real.

=== O que o operador deve saber

A *volatilidade implícita* tende a ser comparada à *realizada*: comprar opções quando a implícita está baixa em relação à histórica ou à esperada, e vender quando está alta, é uma lógica comum, mas tem risco (venda de volatilidade perde muito em eventos extremos). Outro cuidado é o *vega*: a posição ganha ou perde valor conforme a volatilidade muda, independentemente do preço do ativo.

== Hedge Dinâmico: Delta-Hedging, Gama e Theta na Prática

=== O que é delta-hedge

Quem *vende* opções e quer eliminar o risco direcional compra (ou vende) o ativo-objeto na quantidade dada pelo *delta*: $Delta$ mede quanto o preço da opção varia por unidade de variação do ativo. Considere uma call de exercício R\$ 100, ativo a R\$ 100, prazo de 3 meses, juros de 10% e volatilidade de 25%. Pelo modelo de Black-Scholes, o prêmio é *R\$ 6,25*, o delta é *0,604* e o *gama* (variação do delta por real de variação do ativo) é *0,0308*. Um operador vendeu 1.000 calls e compra $0,604 times 1.000 = 604$ ações para ficar *delta-neutro*.

=== O erro do hedge: o gama

O delta muda quando o preço muda, e o hedge deixa de ser perfeito. Se o ativo sobe R\$ 2 (para R\$ 102), a posição vendida em opções perde cerca de *R\$ 1.267* e as 604 ações ganham *R\$ 1.207*: saldo de *−R\$ 60*, próximo da aproximação $-1/2 times Gamma times q times (Delta S)^2 = -1/2 times 0,0308 times 1.000 times 4 = -"R\$" 61,7$. Se o ativo cai R\$ 2, o saldo é de cerca de −R\$ 63. Para movimentos de R\$ 5, o saldo vai a cerca de *−R\$ 362* (alta) e *−R\$ 401* (queda). O vendedor de opções é *vendido em gama*: perde nos movimentos grandes, em qualquer direção, e ganha se o ativo ficar parado. Para se proteger, o operador *reajusta o hedge* com frequência (o que gera custos de transação) ou compra outras opções para neutralizar o gama.

=== O pagamento do tempo: theta

O vendedor de opção recebe o *decaimento temporal* (theta): se o ativo não se mexe, a opção perde valor com o passar dos dias. No exemplo, um dia a menos faz as 1.000 calls vendidas valerem cerca de *R\$ 41* a menos, ganho para o vendedor. O *equilíbrio* é o coração do negócio: o ganho de theta compensa o custo do gama se a volatilidade *realizada* for igual à *implícita*; se o ativo se mexer mais que o implícito, o vendedor perde; se menos, ganha. Por isso vender opções é, em essência, *vender volatilidade*.

=== Futuros e a convergência da base

A *base* é a diferença entre o preço à vista e o futuro. No vencimento, a base converge a zero (futuro igual ao à vista). Para hedge com futuros, o risco residual é o *risco de base*: a base pode variar antes do vencimento, e o hedge protege contra o nível do preço, não contra a variação da base. Hedgers com ativo distinto do contrato (por exemplo, boi de uma região contra o contrato de referência) têm risco de base maior.

== Exercícios Complementares: Delta-Hedge

1. Um operador vendeu 500 calls de delta 0,55. Quantas ações deve comprar para ficar delta-neutro? *Resposta:* $500 times 0,55 = 275$ ações. Se o gama for positivo para quem comprou a opção, o vendedor é *vendido em gama* e perde em movimentos grandes.

== Estudo de Caso Resolvido: Collar para Proteger uma Posição

*Situação.* Um investidor tem *10.000 ações* a *R\$ 30,00* (R\$ 300.000) e teme uma queda nos próximos 3 meses, mas não quer vender (por razões fiscais e de longo prazo). Ele monta um *collar*: *compra uma Put de strike R\$ 28,00 por R\$ 0,90* e *vende uma Call de strike R\$ 34,00 por R\$ 0,80*. O custo líquido é de $0,90 - 0,80 = 0,10$ por ação (R\$ 1.000 no total).

*Passo 1 — Payoff por ação no vencimento.* O valor da posição (ação mais put menos call, líquido do custo) é $V = S + max(28 - S, 0) - max(S - 34, 0) - 0,10$.

#tabela(
  columns: (auto, auto, auto, auto, auto),
  header: ([Preço no vencimento (R\$)], [Valor com collar (R\$)], [Variação com collar], [Variação sem hedge], [Resultado total com collar (R\$)]),
  [20], [27,90], [−7,0%], [−33,3%], [−21.000],
  [25], [27,90], [−7,0%], [−16,7%], [−21.000],
  [28], [27,90], [−7,0%], [−6,7%], [−21.000],
  [30], [29,90], [−0,3%], [0,0%], [−1.000],
  [34], [33,90], [+13,0%], [+13,3%], [+39.000],
  [40], [33,90], [+13,0%], [+33,3%], [+39.000],
)

*Passo 2 — Interpretação.* A perda máxima fica em *7%* (R\$ 21.000), qualquer que seja a queda; o ganho máximo fica em *13%* (R\$ 39.000), qualquer que seja a alta. O investidor *troca o ganho acima de R\$ 34 pela proteção abaixo de R\$ 28*, com custo quase zero. O ponto de equilíbrio é R\$ 30,10 (preço inicial mais o custo líquido).

*Passo 3 — Riscos e custos.* *Custo de oportunidade:* em uma alta forte (a R\$ 40), abre-se mão de R\$ 6,10 por ação em ganho (R\$ 61.000). *Exercício antecipado:* a Call vendida pode ser exercida antes do vencimento, perto de dividendos. *Tributação:* o prêmio da Call vendida e o resultado da Put são operações de renda variável, com IR próprio. *Liquidez e spread:* opções pouco líquidas têm spreads grandes, o que encarece a montagem.

*Passo 4 — Ajustes.* Um *collar de custo zero* escolhe o strike da Call para que o prêmio pague a Put. Strikes mais próximos do preço atual dão mais proteção, mas limitam mais a alta. Deve-se *rolar* a estrutura a cada vencimento se a proteção for desejada por mais tempo.

*Conclusão.* O collar é um *seguro financiado pela renúncia à alta*; vale para quem prioriza limitar perdas, e não para quem quer participar de toda a valorização.

== Resumo e Leituras Recomendadas

#checklist[
  - Termo é bilateral; futuro é padronizado, com ajuste diário e margem; opção dá direito; swap troca fluxos.
  - O PU do DI é $100.000 / (1 + i)^("du" / 252)$; a taxa sobe, o PU cai.
  - Opções: prêmio = intrínseco + tempo; Black-Scholes e binomial dão o preço teórico; as gregas medem as sensibilidades.
  - Estratégias moldam o payoff: venda coberta, compra protegida, collar, trava e straddle.
  - Alavancagem, margem, risco de contraparte e risco operacional explicam as grandes perdas históricas.
]

*Leituras recomendadas*
- HULL, John. _Opções, Futuros e Outros Derivativos_. Bookman.
- BLACK, Fischer; SCHOLES, Myron. "The Pricing of Options and Corporate Liabilities" (1973).
- McMILLAN, Lawrence. _Opções como Investimento Estratégico_.
- JORION, Philippe. _Value at Risk_. McGraw-Hill.
- Portais: B3 (especificações de contratos) e CVM (regulamentação).
