= Microestrutura, Eficiência de Mercado e Fatores

#objetivos(
  [Descrever o funcionamento do livro de ofertas, dos leilões, dos formadores de mercado e da liquidação.],
  [Estimar custos de transação: spread, impacto de mercado e slippage.],
  [Discutir eficiência de mercado, anomalias e fatores de retorno, e a aritmética da gestão ativa versus passiva.],
  [Compreender índices, ETFs, eventos corporativos e venda a descoberto com aluguel de ativos.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Regras de negociação, limites e estudos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Regras da B3 mudam; consulte os regulamentos vigentes.
]

== Contexto e Conceitos

=== O que é e para que existe

A *microestrutura de mercado* estuda *como as ordens se transformam em preços*: quem negocia, com quais regras, com que custos e em que sequência. Conhecê-la é essencial para quem negocia: o preço que se vê não é o que se paga, e a diferença (spread, impacto, taxas) pode consumir o retorno. Já a *eficiência de mercado* e os *fatores de retorno* estudam o que os preços refletem e de onde vêm os retornos médios.

=== Como surgiu

Das bolsas de pregão viva-voz (Amsterdã, 1602; Nova York, 1792; no Brasil, a Bovespa no século XIX) passou-se aos *sistemas eletrônicos* nos anos 1990 e 2000 (o Brasil abandonou o pregão viva-voz em ações em 2005). A *teoria dos mercados eficientes* de *Eugene Fama* (1970) estruturou o debate; *Fama e French* (1993) propuseram os fatores de tamanho e valor; *Carhart* (1997) adicionou o momentum. A *negociação de alta frequência (HFT)* e a *fragmentação* (várias plataformas) transformaram o mercado desde os anos 2000.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Livro de ofertas (order book)], [Lista de ordens de compra (bid) e de venda (ask) por preço],
  [Spread bid-ask], [Diferença entre o melhor preço de venda e o de compra],
  [Prioridade preço-tempo], [Melhor preço primeiro; em empate, quem chegou antes],
  [Leilão], [Mecanismo que forma um preço de equilíbrio em abertura, fechamento ou volatilidade],
  [Formador de mercado], [Participante que mantém ofertas dos dois lados para dar liquidez],
  [Slippage e impacto de mercado], [Diferença entre o preço esperado e o executado; efeito da própria ordem],
  [VWAP], [Preço médio ponderado por volume],
  [Ordem a mercado, limitada, stop, iceberg], [Tipos de ordem],
  [HFT], [Negociação algorítmica de altíssima velocidade],
  [Circuit breaker], [Interrupção automática após forte oscilação],
  [Contraparte central e D+2], [Câmara que garante as operações; prazo de liquidação de ações],
  [Aluguel de ativos (BTC) e short], [Empréstimo de ações; venda de ativo emprestado],
  [Índice e ETF], [Carteira teórica de referência; fundo que a replica],
  [Mercados eficientes (fraca, semiforte, forte)], [Preços refletem históricos, informação pública ou toda a informação],
  [Anomalias e fatores], [Padrões de retorno médio inexplicados pela eficiência; fontes sistemáticas de retorno],
  [Tracking error e tracking difference], [Dispersão e diferença de retorno de um ETF em relação ao índice],
)

== Mecânica Detalhada

=== O livro de ofertas e a formação do preço

Cada ordem limitada fica no livro com preço e quantidade; uma ordem a mercado "varre" o livro, consumindo as ofertas do outro lado até completar a quantidade. O *preço médio* de uma compra grande é pior que o melhor preço: esse é o *impacto de mercado*. O *spread* é o custo imediato de entrar e sair (compra no ask e venda no bid).

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Lado], [Preço (R\$)], [Quantidade], [Observação]),
  [Venda (ask)], [20,05], [5.000], [3º nível],
  [Venda (ask)], [20,03], [3.000], [2º nível],
  [Venda (ask)], [20,02], [2.000], [Melhor venda],
  [Compra (bid)], [19,98], [2.500], [Melhor compra],
  [Compra (bid)], [19,97], [4.000], [2º nível],
)

=== Tipos de ordem e leilões

- *A mercado:* execução imediata ao melhor preço; garante execução, não o preço.
- *Limitada:* só executa ao preço (ou melhor); garante o preço, não a execução.
- *Stop e start:* ativadas por um preço-gatilho.
- *Iceberg e ordens ocultas:* exibem só parte da quantidade para reduzir o impacto.
- *Validade:* dia, até cancelar, tudo ou nada (_FOK_), executa-e-cancela (_IOC_).
- *Leilão:* na abertura, no fechamento e em situações de volatilidade, concentra ordens para definir um preço único.

=== Participantes

*Pessoas físicas*, *investidores institucionais* (fundos, fundos de pensão, seguradoras), *investidores estrangeiros*, *formadores de mercado*, *operadores proprietários* e *algoritmos de alta frequência*. Cada grupo tem objetivos e horizontes diferentes; os de alta frequência fornecem liquidez, mas podem retirá-la em estresse.

=== Liquidação, custódia e empréstimo de ativos

A B3 funciona como *contraparte central*: após a negociação, a câmara compensa e liquida em *D+2* (dois dias úteis); ações ficam em custódia na depositária central. O *aluguel de ativos (BTC)* permite que um titular empreste ações e receba uma taxa; quem toma emprestado pode *vender a descoberto*, apostando na queda, e precisa devolver as ações depois, com risco de prejuízo potencialmente ilimitado e de *recall* do empréstimo.

=== Índices, ETFs e eventos corporativos

- *Ibovespa:* carteira teórica reavaliada a cada quatro meses, com ações escolhidas por liquidez e ponderadas por valor de mercado das ações em circulação; *IBrX 100*, *SMLL*, *IDIV* e *IFIX* cobrem outros segmentos.
- *ETFs:* participantes autorizados criam e resgatam cotas entregando ou recebendo a cesta do índice, o que mantém o preço de negociação próximo do valor da carteira (*arbitragem*).
- *Eventos corporativos:* na data ex de um provento, o preço tende a cair o valor do provento; desdobramentos e bonificações ajustam preço e quantidade; subscrições dão direito de compra; fusões e incorporações geram relações de troca.

=== Circuit breakers e proteções

Ao atingir quedas pré-definidas (por exemplo, 10% e 15% no Ibovespa), a B3 interrompe a negociação por períodos determinados, para permitir a assimilação de informações. Há ainda *limites de oscilação* por ativo e *leilões de volatilidade*.

=== Eficiência de mercado

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Forma], [Preços refletem], [Implicação]),
  [Fraca], [Todo o histórico de preços e volumes], [A análise técnica não gera retornos extras],
  [Semiforte], [Toda a informação pública], [A análise fundamentalista não gera retornos extras],
  [Forte], [Inclusive informação privada], [Nem insiders obtêm ganhos extras (rejeitada na prática)],
)

A evidência é mista: há *anomalias* (momentum, valor, tamanho, efeitos de calendário) que persistem em muitos mercados, mas custos e riscos limitam sua exploração. A *eficiência é relativa* e varia: mercados menores e menos líquidos têm mais ineficiências, mas também custos de negociação maiores.

=== Fatores de retorno

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Fator], [Ideia], [Risco]),
  [Mercado], [Prêmio de risco de ações sobre a taxa livre de risco], [Quedas fortes],
  [Tamanho (SMB)], [Empresas pequenas rendem mais, em média], [Liquidez e risco de crédito],
  [Valor (HML)], [Empresas baratas (P/VP baixo) rendem mais], [Armadilhas de valor],
  [Momentum (WML)], [Vencedores recentes continuam vencendo no curto prazo], [Reversões bruscas],
  [Qualidade e baixa volatilidade], [Empresas rentáveis e estáveis rendem bem ajustadas ao risco], [Sobrepreço em ciclos],
)

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou fonte (a conferir)]),
  [Regras de negociação, ordens e circuit breakers], [Regulamentos e manuais da B3, aprovados pela CVM],
  [Aluguel de ativos e vendas a descoberto], [Normas da CVM e regras da B3],
  [Abuso de mercado (manipulação)], [Lei 6.385/1976 e normas da CVM],
  [ETFs e índices], [Resolução CVM 175 e regulamentos da B3],
  [Melhor execução (corretoras)], [Normas da CVM e da ANBIMA],
)

== Matemática da Microestrutura

=== Spread e custo de transação

$ "Spread relativo" = ("Ask" - "Bid") / "Meio" #h(2em) "Custo de ida e volta" approx "Spread" + "taxas" + "impacto" $
Com bid de R\$ 19,98 e ask de R\$ 20,02 (meio de R\$ 20,00): spread de R\$ 0,04, ou $0,20\%$; um round trip custa $0,20\%$ em spread, mais corretagem e emolumentos.

=== Impacto de mercado e slippage

Compra a mercado de 10.000 ações no livro acima: 2.000 a R\$ 20,02, 3.000 a R\$ 20,03 e 5.000 a R\$ 20,05. O preço médio é $(2.000 times 20,02 + 3.000 times 20,03 + 5.000 times 20,05) / 10.000 = 20,038$. O *slippage* em relação ao meio é de $(20,038 - 20,00) / 20,00 = 0,19\%$: grandes ordens pagam pelo tamanho. Executar em fatias por VWAP ou usar ordens limitadas reduz o impacto.

=== Valor de uma ação na data ex

Ação a R\$ 20,00 que paga R\$ 0,50 de dividendo: o preço teórico na data ex é R\$ 19,50. Quem compra na data ex não recebe o provento e paga menos pela ação; não há ganho por "comprar na véspera" além do que o ajuste de preço compensa (e a tributação do provento pode tornar a estratégia desvantajosa).

=== Arbitragem de ETF

Se o ETF negocia a R\$ 100,50 e a cesta que ele representa vale R\$ 100,00, um participante autorizado vende o ETF e compra a cesta, e depois entrega a cesta ao fundo para *criar* (integralizar) cotas novas, com as quais cobre a venda, capturando R\$ 0,50 (menos custos): a arbitragem puxa o preço para o valor da cesta.

=== Modelo de fatores

$ R_i - R_f = alpha_i + beta_i (R_m - R_f) + s_i "SMB" + h_i "HML" + m_i "WML" + epsilon_i $
Com $beta = 1,1$, $s = 0,3$, $h = -0,2$, prêmios esperados de 6% (mercado), 2% (tamanho) e 3% (valor), $m = 0$: retorno esperado em excesso $= 1,1 times 6 + 0,3 times 2 - 0,2 times 3 = 6,6\%$. Se o retorno realizado em excesso foi de 8%, o alfa é de $1,4\%$.

=== A aritmética da gestão ativa

Antes de custos, o *investidor ativo médio* obtém o retorno do mercado (a soma dos ativos de todos os investidores é o mercado). Após custos, ele rende menos: se o mercado rende 10%, a gestão passiva cobra 0,2% e a ativa 1,5%: líquidos de $9,8\%$ e $8,5\%$. Em 20 anos, R\$ 100.000 viram $100.000 times 1,098^(20) = 648.704$ (passivo) e $100.000 times 1,085^(20) = 511.205$ (ativo): uma diferença de *R\$ 137.500*. Para compensar a taxa, o gestor precisa de alfa bruto acima de 1,3 ponto ao ano.

=== Liquidez: medidas simples

$ "Amihud" = (1 / n) sum |R_t| / "Volume financeiro"_t $
Quanto maior o valor, maior o impacto de preço por real negociado (menor liquidez). Outras medidas: spread, volume médio diário e profundidade do livro.

== Exemplos Graduados

=== Nível 1 — Spread e custo de ida e volta

Ação com bid R\$ 19,98 e ask R\$ 20,02: spread de $0,20\%$. Comprar e vender a mercado no mesmo instante perde $0,20\%$. Em um papel ilíquido com bid de R\$ 9,50 e ask de R\$ 10,00 (meio de R\$ 9,75), o spread é de $5,1\%$, que pode consumir meses de rendimento.

=== Nível 2 — Impacto de uma ordem grande

Uma gestora compra R\$ 2 milhões em ações de uma empresa cuja média diária negociada é de R\$ 10 milhões: 20% do volume diário. Se executada de uma vez, o preço sobe e o slippage pode ser de 1% a 2% (R\$ 20.000 a R\$ 40.000). Fatiando por três dias, o impacto cai, mas aparece o risco de preço (o mercado pode subir). *Liquidez e tamanho de posição são parte da estratégia.*

=== Nível 3 — Fatores e atribuição

Um fundo de ações tem $beta = 1,1$ (mercado), $s = 0,3$ (tende a pequenas) e $h = -0,2$ (tende a crescimento). Com prêmios esperados de 6%, 2% e 3%, o retorno esperado em excesso é 6,6%; o retorno realizado de 8% implica um alfa de 1,4%. Se o alfa não for estatisticamente significativo ($t < 2$), a explicação é *exposição a fatores e sorte*, não habilidade.

=== Nível 4 — Gestão passiva versus ativa

Um investidor com R\$ 100.000 por 20 anos compara um ETF do Ibovespa (taxa de 0,2%) e um fundo ativo (taxa de 1,5%) com retorno bruto de mercado de 10%: o ETF chega a R\$ 648.704 e o fundo ativo, a R\$ 511.205. Para o ativo compensar, precisa superar o mercado em 1,3 ponto ao ano *consistentemente*, algo que a maioria dos gestores não consegue em horizontes longos, segundo estudos internacionais.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, 1987 — Segunda-feira Negra], [Queda de mais de 20% em um dia, com vendas automáticas em cascata], [Estratégias automáticas e falta de liquidez amplificam quedas],
  [EUA, 2010 — "Flash Crash"], [Em minutos, o Dow Jones caiu quase 1.000 pontos e recuperou em seguida], [Liquidez algorítmica pode desaparecer em segundos],
  [EUA, 2012 — Knight Capital], [Falha de software executou ordens indevidas e causou perda de cerca de US\$ 440 milhões em 45 minutos], [Risco tecnológico e controles pré-negociação],
  [EUA, 2021 — GameStop], [Compras coordenadas de varejo contra posições vendidas geraram um _short squeeze_ extremo], [Risco ilimitado de venda a descoberto e liquidez em eventos extremos],
  [Brasil, 2017 e 2020 — Circuit breakers], [Quedas fortes em um dia (notícias políticas e pandemia) acionaram interrupções na B3], [Mecanismos de proteção existem, mas não evitam perdas],
  [Brasil, 2005 — Fim do pregão viva-voz em ações], [A Bovespa migrou para a negociação totalmente eletrônica], [A tecnologia reduziu custos e aumentou a velocidade],
  [Mundo, 1970–2020 — Estudos de eficiência e fatores], [Fama, French, Carhart e outros documentaram prêmios de tamanho, valor e momentum], [Prêmios existem, mas variam e exigem paciência],
  [EUA, SPIVA e estudos semelhantes], [A maioria dos fundos ativos de ações fica abaixo do índice em horizontes longos], [Custos e dificuldade de gerar alfa favorecem a gestão passiva],
)

Os resumos acima são fatos amplamente noticiados ou resultados de estudos; confirme em fontes primárias.

== Comparativos e Quando Usar Cada Abordagem

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Tipo de ordem], [Vantagem], [Risco], [Quando usar]),
  [A mercado], [Execução certa e imediata], [Preço incerto; slippage], [Ativos líquidos; urgência],
  [Limitada], [Controle do preço], [Pode não executar], [Ativos menos líquidos; paciência],
  [Stop], [Limita perdas automaticamente], [Pode disparar em picos e executar a preço ruim], [Gestão de risco com disciplina],
  [Iceberg/fatiada], [Reduz impacto], [Execução lenta], [Grandes ordens],
  [Leilão], [Preço de equilíbrio], [Pouca flexibilidade], [Abertura e fechamento],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Estilo], [Hipótese], [Prós], [Contras]),
  [Passivo (indexado)], [Mercado é difícil de superar], [Custo baixo; diversificação], [Segue o índice inclusive nas quedas],
  [Ativo fundamentalista], [Há ineficiências corrigíveis pela análise], [Potencial de alfa], [Custo; risco de erro],
  [Fatores sistemáticos], [Prêmios persistem], [Transparência; custo moderado], [Prêmios variam; ciclos longos de baixo desempenho],
  [Negociação ativa (curto prazo)], [Preços reagem a informação com atraso], [Possível ganho tático], [Custos altos; muitos perdem],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Ignorar spread, impacto e taxas ao avaliar o resultado de uma operação.
2. Usar ordem a mercado em ativos ilíquidos.
3. Achar que "comprar na véspera do dividendo" gera ganho.
4. Confiar em stops em horários de baixa liquidez sem entender o risco de gap.
5. Operar venda a descoberto sem entender o risco ilimitado e o recall.
6. Concluir que um fundo tem habilidade com base em poucos anos.
7. Desconsiderar custos na comparação entre ativo e passivo.
8. Acreditar que o preço de um ETF sempre é igual ao do índice (há tracking error e prêmio ou desconto).

*Casos-limite*
- *Leilões e fechamento:* o preço de fechamento pode ser definido por poucas ordens.
- *Gap de abertura:* o preço pode abrir distante do fechamento anterior, e o stop executa pior.
- *Ativos pouco líquidos:* o mesmo volume pode mover o preço por vários níveis.
- *Recall de aluguel:* o titular pode pedir as ações de volta, forçando o encerramento da venda a descoberto.
- *Mudanças de composição de índices:* geram fluxos de compra e venda de fundos indexados.
- *Fusão e incorporação:* podem alterar a negociação e a liquidez.

== Exercícios

*Nível 1 — Básico*
1. Bid de R\$ 19,98 e ask de R\$ 20,02: qual o spread relativo?
2. O que é prioridade preço-tempo?
3. Diferencie ordem a mercado e limitada.
4. Em quantos dias úteis as ações liquidam na B3?
5. O que é circuit breaker?
6. O que significa vender a descoberto?
7. Cite as três formas de eficiência de mercado.
8. Dê dois exemplos de fatores de retorno.

*Nível 2 — Intermediário*
9. No livro do capítulo, qual o preço médio de uma compra a mercado de 10.000 ações e o slippage em relação ao meio?
10. Dividendo de R\$ 0,50 sobre ação a R\$ 20: preço teórico na data ex.
11. ETF a R\$ 100,50 com cesta de R\$ 100,00: como funciona a arbitragem?
12. Retorno esperado em excesso com $beta = 1,1$, $s = 0,3$, $h = -0,2$ e prêmios de 6%, 2% e 3%.
13. Taxa de 0,2% (passivo) versus 1,5% (ativo): valor final de R\$ 100.000 em 20 anos com retorno de 10%.
14. Spread de um ativo com bid de R\$ 9,50 e ask de R\$ 10,00.
15. Ordem de R\$ 2 milhões em ativo com volume diário de R\$ 10 milhões: que fração do volume?
16. Qual o alfa bruto necessário para um gestor compensar uma taxa de 1,5% em relação a uma taxa passiva de 0,2%?

*Nível 3 — Avançado*
17. Explique por que o investidor ativo médio, antes de custos, obtém o retorno do mercado.
18. Discuta os prós e contras de ordens stop em dias de gap.
19. Como a HFT pode melhorar e piorar a liquidez?
20. Como o fim do pregão viva-voz mudou o mercado?
21. O que é tracking difference e como interpretar?
22. Por que fatores como valor e momentum podem desaparecer por longos períodos?

== Gabarito Comentado

*Nível 1*
1. $0,04 / 20,00 = 0,20\%$.
2. A ordem com melhor preço é executada primeiro; em preços iguais, quem chegou antes.
3. *A mercado:* executa já, ao preço disponível; *limitada:* só no preço definido ou melhor.
4. D+2.
5. Interrupção automática das negociações após queda muito forte (na B3, do Ibovespa).
6. Vender um ativo emprestado, apostando na queda, e recomprá-lo depois para devolvê-lo.
7. Fraca, semiforte e forte.
8. Tamanho (SMB), valor (HML), momentum, qualidade.

*Nível 2*
9. Preço médio $= 20,038$; slippage $= 0,19\%$.
10. $20,00 - 0,50 = "R\$" 19,50$.
11. Vende-se o ETF (caro) e compra-se a cesta; o participante autorizado entrega a cesta para criar cotas novas, cobre a venda e captura R\$ 0,50 por cota, menos custos; isso reduz o prêmio.
12. $1,1 times 6 + 0,3 times 2 - 0,2 times 3 = 6,6\%$.
13. Passivo: R\$ 648.704; ativo: R\$ 511.205; diferença de R\$ 137.499.
14. $0,50 / 9,75 = 5,1\%$.
15. $2 / 10 = 20\%$ do volume diário.
16. $1,5\% - 0,2\% = 1,3$ ponto percentual ao ano.

*Nível 3*
17. Cada compra tem uma venda; a carteira agregada de todos os investidores é o mercado; logo, o retorno médio ponderado dos ativos é o do mercado; os custos, porém, reduzem o retorno líquido dos ativos.
18. *Prós:* limita perdas e impõe disciplina. *Contras:* pode disparar em picos e executar a preço pior (gap); a execução vira ordem a mercado.
19. Ao fornecerem ofertas, aumentam a liquidez e reduzem spreads em tempos normais; mas podem retirar ofertas em estresse, amplificando quedas.
20. A tecnologia reduziu custos, aumentou a velocidade e a transparência, e permitiu a negociação algorítmica.
21. É a diferença de retorno entre o ETF e o índice (inclui custos); espera-se algo próximo da taxa de administração; valores muito maiores indicam problemas.
22. Prêmios dependem de risco e de comportamento; quando muitos investidores os exploram ou o ambiente muda, o prêmio pode desaparecer por anos, e a estratégia sofre longos períodos de baixo desempenho.


== Bolsa, Balcão e a Infraestrutura Pós-Negociação

=== Onde os ativos são negociados

*Mercado de bolsa* é o ambiente centralizado, com regras de negociação, formação pública de preços e supervisão; no Brasil, a B3. O *mercado de balcão* abrange operações negociadas diretamente entre as partes (por exemplo, a maioria dos títulos privados de renda fixa e muitos derivativos), que podem ser *organizadas* (com sistema, regras e supervisão de uma entidade autorregulada) ou *não organizadas*. Em ambos os casos, as operações precisam ser *registradas* em infraestruturas autorizadas: no balcão, o registro serve para dar publicidade, evitar duplicidade e permitir a verificação do lastro. A distinção importa para o investidor porque *liquidez, transparência de preços e garantias* variam muito entre os ambientes.

=== Compensação, contraparte central e liquidação

Depois da negociação, vêm as etapas de *confirmação, compensação e liquidação*. A *câmara de compensação* atua como *contraparte central* (CCP): torna-se compradora de todo vendedor e vendedora de todo comprador, o que elimina o risco bilateral e permite a *compensação multilateral* (netting). Exemplo: A deve R\$ 100 a B, B deve R\$ 80 a C e C deve R\$ 60 a A: o fluxo bruto é de R\$ 240; após a compensação, A paga *R\$ 40* líquidos, B e C recebem *R\$ 20* cada, e o valor efetivamente movimentado cai a *R\$ 40*, apenas *16,7%* do bruto. Para cobrir o risco de inadimplência, a CCP exige *margens de garantia*, *fundos de liquidação* e, em último caso, usa seu patrimônio e mecanismos de mutualização. A *liquidação* das ações no Brasil ocorre em *D+2*, e a *custódia* é mantida em depositária central. A *entrega contra pagamento* (DvP) assegura que o ativo e o dinheiro sejam trocados ao mesmo tempo.

=== Por que isso importa

Falhas de *liquidação* ou de *registro* geram risco operacional e de crédito e foram uma das lições das crises. A estrutura de CCP concentra risco, e por isso é supervisionada (no Brasil, pelo Banco Central e pela CVM). Para o investidor, três perguntas práticas: *o ativo é registrado e custodiado em infraestrutura autorizada? Há contraparte central ou o risco é bilateral? Qual a margem e o prazo de liquidação?*

=== Tokenização

A *tokenização* representa direitos sobre ativos (recebíveis, imóveis, títulos) como registros digitais em redes compartilhadas, com a promessa de liquidação mais rápida, menor custo de conciliação e fracionamento. Os ganhos dependem de *regulação, interoperabilidade e segurança jurídica do registro*; o risco é confundir a *tecnologia* com a *qualidade do ativo*: um token é tão bom quanto o direito e o devedor que ele representa. Os projetos e regras brasileiros evoluem rapidamente; confira os normativos vigentes do Banco Central e da CVM.

== Por que Existe o Spread: Seleção Adversa e Spread Efetivo

=== O modelo de Glosten e Milgrom

Por que o formador de mercado cobra um spread, mesmo sem custos? Porque parte de quem negocia é *informada* (sabe mais que ele) e o formador perde ao negociar com ela. No modelo de Glosten e Milgrom, o valor do ativo é $V_H = 102$ ou $V_L = 98$, com igual probabilidade, e uma fração $mu$ dos negociadores é informada (compra se $V_H$ e vende se $V_L$); o restante compra ou vende ao acaso. Para o formador, o *ask* é o valor esperado condicionado a uma compra, e o *bid*, a uma venda. Com $mu = 20%$, a probabilidade de compra é de 0,6 se $V = V_H$ e 0,4 se $V = V_L$; logo, depois de uma compra, a probabilidade de $V_H$ é 0,6 e o *ask* é $0,6 times 102 + 0,4 times 98 = 100,4$; simetricamente, o *bid* é *99,6* e o spread é de *0,8*, igual a $mu (V_H - V_L) = 0,2 times 4$. Com $mu = 0$, o spread é zero; com 10%, *0,4*; com 40%, *1,6*. O spread cresce com a *fração de informados* e com a *incerteza sobre o valor*, e é por isso que *spreads se alargam em notícias, antes de resultados e em crises*.

=== Spread efetivo e spread realizado

O *spread efetivo* mede o custo pago por quem executa: $2 times |"preço" - "ponto médio"|$. O *spread realizado* desconta o movimento do preço depois do negócio: $2 times (P - M_(t+Delta))$ para uma compra. Se o ponto médio era 100, a compra ocorreu a 100,4 e, cinco minutos depois, o ponto médio é 100,1, o spread efetivo é de $2 times 0,4 = 0,8$ e o realizado é de $2 times 0,3 = 0,6$; a diferença de *0,2* é o *impacto no preço* (a informação que o negociador trouxe). Para o formador, o que sobra é o spread realizado, que remunera a atividade de oferecer liquidez; para o investidor, o spread efetivo é o custo real e deve ser somado a corretagem e impacto.

=== Implicações

Ordens grandes e informadas pagam mais; ordens pequenas e *desinformadas* são mais lucrativas para os formadores, e por isso corretoras de varejo às vezes direcionam ordens a locais que pagam por elas (prática regulada em vários países). Aprender a *quando negociar* (evitar o leilão de abertura em dias de notícias), *como negociar* (ordens limitadas) e *quanto negociar* (fatiar ordens) reduz o custo. Os números aqui são ilustrativos.

== Testando a Eficiência: Autocorrelação, Razão de Variância e Limites à Arbitragem

=== Preços seguem um passeio aleatório?

A *eficiência na forma fraca* diz que os retornos passados não ajudam a prever os futuros: os preços seguem, aproximadamente, um *passeio aleatório*. O teste mais simples é a *autocorrelação de primeira ordem* $rho_1$ dos retornos. Sob a hipótese nula, $rho_1$ tem desvio padrão de cerca de $1/sqrt(N)$ para $N$ observações. Com $N = 1.000$ dias e $rho_1 = 0,05$, o erro padrão é de $3,2%$ e a estatística $t$ é de *1,6*: não rejeita a hipótese. Com $N = 2.500$ e $rho_1 = -0,10$, o erro padrão é de $2%$ e $t = -5$: *rejeita* (há reversão estatisticamente significativa). A *razão de variância* de dois períodos é $"VR"(2) = 1 + rho_1$: $1,05$ no primeiro caso e $0,90$ no segundo; valores abaixo de 1 indicam reversão e acima de 1, continuidade (momentum). Significância estatística, porém, *não é sinônimo de lucro*: o efeito pode ser pequeno demais para superar *custos de transação*.

=== Limites à arbitragem

Mesmo quando existe uma distorção de preço, explorá-la é arriscado e caro: é o que se chama de *limites à arbitragem*. Considere uma distorção de 2% que deve se fechar em 60 dias, explorada com compra de um ativo e venda a descoberto de outro. O ganho bruto de 2% equivale a cerca de *12,8% ao ano*. Descontando custos de execução de 0,5% e aluguel do ativo vendido a 3% ao ano (0,49% em 60 dias), o ganho líquido é de cerca de *1,0%* em 60 dias, ou *6,3% ao ano*. Pior, se a distorção *aumentar* 3 pontos percentuais antes de fechar, a operação perde cerca de *4,0%* (3% da marcação, 0,5% de custos e 0,49% de aluguel) e pode exigir *margem adicional* ou ser encerrada à força. Quem tem *capital limitado* e *horizonte curto* (fundos que sofrem resgates) pode ser obrigado a sair no pior momento: por isso distorções podem *persistir*.

=== Consequências para o investidor

A evidência favorece uma versão *moderada* da eficiência: preços incorporam informação rapidamente, e anomalias exploráveis são *difíceis*, *arriscadas* e *custosas* de capturar, o que explica por que a gestão ativa média, líquida de custos, tende a ficar abaixo do índice (como visto neste capítulo). A *disciplina de custos*, a *diversificação* e a *paciência* superam, para a maioria dos investidores, a tentativa de explorar distorções temporárias. Os números aqui são ilustrativos.

== Giro da Carteira e Custos: Quando o Alfa Bruto Não Sobrevive

=== A conta do giro

O *giro (turnover)* mede quanto da carteira é negociado por ano. Cada negociação ida e volta custa *spread*, *corretagem*, *impacto de mercado* e, se for o caso, *imposto*. Se uma estratégia gera *alfa bruto de 3,0% ao ano* e cada ciclo de compra e venda custa 0,4% do valor negociado, o alfa *líquido* é $"alfa bruto" - "giro" times "custo por ciclo"$:

#tabela(
  columns: (auto, auto, auto),
  header: ([Giro anual], [Custo anual], [Alfa líquido]),
  [50%], [0,20%], [2,80%],
  [100%], [0,40%], [2,60%],
  [200%], [0,80%], [2,20%],
  [400%], [1,60%], [1,40%],
  [800%], [3,20%], [-0,20%],
)

Com giro de 400% ao ano, o custo é de 1,6% e o alfa líquido ainda é de 1,4%, *positivo*, mas quase metade do alfa bruto já foi consumida. Com giro de 800% ao ano, o custo de 3,2% leva o alfa líquido a −0,2%, *negativo*. O *ponto de equilíbrio* é um giro de $750%$ ao ano; acima disso, a estratégia destrói valor para o investidor.

=== Implicações

Estratégias de *alta rotatividade* precisam de *alfa bruto muito alto* ou de *custos muito baixos* (por isso, só instituições com acesso direto, grandes volumes e tecnologia as executam com lucro). Investidores *individuais* tendem a ter giro alto e custo alto, o que ajuda a explicar por que *negociar muito reduz o retorno*. Fundos *passivos* (giro baixo) e estratégias de *fatores* de giro moderado (valor, qualidade) mantêm custos baixos. Antes de aderir a uma estratégia, estime *giro* e *custo por ciclo* e confira se o alfa esperado cobre ambos. Os números são ilustrativos.

== Risco de Horizonte: Perder Dinheiro em Ações Depende do Prazo

=== A conta

Suponha que as ações tenham retorno esperado de 10% ao ano e volatilidade de 20% (retornos log-normais, hipótese simplificadora). A tabela mostra, para vários horizontes, a *probabilidade de o retorno acumulado ser negativo*, o *5º percentil* (um mau resultado) e a *mediana*:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Anos], [Probabilidade de perda], [Retorno acumulado no 5º percentil], [Retorno acumulado mediano]),
  [1], [34,5%], [-22%], [8%],
  [3], [24,4%], [-28%], [27%],
  [5], [18,6%], [-29%], [49%],
  [10], [10,3%], [-21%], [123%],
  [20], [3,7%], [14%], [395%],
  [30], [1,4%], [82%], [1.002%],
)

=== O que mostram os números

A *probabilidade de perda* cai com o prazo (de 34,5% em 1 ano para 1,4% em 30 anos), mas o *intervalo de resultados se alarga*: em termos absolutos, o *pior caso* em valor (5º percentil) continua negativo por bastante tempo, e a dispersão entre o melhor e o pior desfecho em reais *cresce* com o horizonte. O retorno *anualizado* converge, mas a *riqueza final* não. Por isso, "ações são seguras no longo prazo" é uma afirmação sobre a *probabilidade* de perda e não sobre a *magnitude* do risco; um investidor que precisa do dinheiro em uma data específica ainda enfrenta *risco de sequência* e de *timing*. A alocação deve acompanhar o *prazo da meta*: dinheiro necessário em até 3 a 5 anos fica em ativos de baixo risco. Os números são ilustrativos e dependem de hipóteses.

== Estudo de Caso Resolvido: Executando uma Ordem Grande

*Situação.* Um gestor precisa comprar *R\$ 5 milhões* de uma ação cujo volume diário médio (ADV) é de *R\$ 25 milhões* (20% do volume diário) e com volatilidade diária de 2%.

*Passo 1 — Modelo de impacto.* Um modelo comum estima o custo de impacto como $"Custo" approx k times sigma times sqrt(Q / "ADV")$ com $k approx 0,1$ (calibração ilustrativa). Executar tudo em *um dia*: $0,1 times 2\% times sqrt(0,2) = 0,089\%$, ou *R\$ 4.472* sobre R\$ 5 milhões, além do spread e das taxas.

*Passo 2 — Fatiando em 3 dias.* Com $Q / "ADV"$ de $0,2 / 3 = 6,7\%$ por dia: $0,1 times 2\% times sqrt(0,067) = 0,052\%$, ou *R\$ 2.582*: *redução de 42%* no custo de impacto. Em troca, o gestor assume *risco de preço* por três dias: o desvio-padrão do preço em 3 dias é de $2\% times sqrt(3) = 3,5\%$, bem maior que a economia de 0,04 ponto. Se a ação sobe 3% durante a execução, o custo pode chegar a R\$ 150.000: *o risco de preço supera o ganho de reduzir o impacto*.

*Passo 3 — Escolha da estratégia.* Para ordens *informadas* (o gestor tem uma tese de curto prazo), executar rápido (_arrival price_) pode compensar. Para ordens *não informadas* (rebalanceamento), usar *VWAP* ou *TWAP*, *ordens limitadas*, *iceberg*, ou *leilão de fechamento*. A meta é minimizar *custo total = impacto + risco de preço + custo de oportunidade*.

*Passo 4 — Medindo.* Compare o *preço médio executado* ao preço de chegada (_implementation shortfall_) e ao VWAP do dia. Se o preço médio é R\$ 20,038 e o preço de chegada era R\$ 20,00, o *shortfall* é de $0,19\%$; custos de corretagem e emolumentos somam-se.

*Conclusão.* Negociar é uma decisão de *custo*: reduzir impacto exige tempo, e tempo gera risco; a melhor estratégia depende do *motivo da ordem*.

== Resumo e Leituras Recomendadas

#checklist[
  - O livro de ofertas e a prioridade preço-tempo determinam o preço; spread e impacto são custos reais.
  - Ordem a mercado garante execução, não preço; limitada garante preço, não execução; stops têm risco de gap.
  - Ações liquidam em D+2 com contraparte central; aluguel de ativos viabiliza a venda a descoberto, com risco ilimitado.
  - Eficiência é relativa; fatores (mercado, tamanho, valor, momentum, qualidade) explicam retornos médios, mas variam.
  - Gestão ativa precisa superar custos; a maioria não supera o índice no longo prazo.
]

*Leituras recomendadas*
- HARRIS, Larry. _Trading and Exchanges_. Oxford University Press.
- FAMA, Eugene. "Efficient Capital Markets" (1970).
- FAMA, Eugene; FRENCH, Kenneth. "Common Risk Factors in the Returns on Stocks and Bonds" (1993).
- SHARPE, William. "The Arithmetic of Active Management" (1991).
- Portais: B3 (regulamentos e manuais de negociação), CVM e ANBIMA.
