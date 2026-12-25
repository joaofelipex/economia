= Análise Técnica e Operações em Bolsa

#objetivos(
  [Ler candles, tendências, suportes e resistências e calcular médias móveis, IFR, MACD e bandas de Bollinger.],
  [Executar operações com tipos de ordem adequados e dimensionar posições pelo risco (stop, alvo e relação risco/retorno).],
  [Avaliar uma estratégia por expectativa matemática, Kelly, drawdown e risco de ruína, e reconhecer vieses de backtest.],
  [Entender custos, tributação e riscos de day trade, swing trade e operações alavancadas.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Conceitos, normas e dados citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Este capítulo é educacional, *não é recomendação de compra ou venda*; a análise técnica não garante resultados e a evidência sobre sua eficácia é mista.
]

== Contexto e Conceitos

=== O que é e para que existe

A *análise técnica (ou gráfica)* estuda o comportamento histórico de *preços e volumes* para identificar tendências, padrões e pontos de entrada e saída. Parte de três ideias: o preço *incorpora todas as informações*, os preços se movem em *tendências*, e a *história tende a se repetir* por causa do comportamento humano. É muito usada em operações de curto prazo (swing e day trade) e na gestão de risco de entradas e saídas, mesmo por investidores fundamentalistas.

=== Como surgiu

Os primeiros registros são os *gráficos de velas* usados por comerciantes de arroz no Japão (séc. XVIII, atribuídos a Munehisa Homma). *Charles Dow* (fim do séc. XIX) formulou a *Teoria de Dow*, base da análise de tendências; *Ralph Elliott* (1930s) propôs as ondas; *Welles Wilder* (1978) criou o IFR (RSI) e o ATR; *John Bollinger* e *Gerald Appel* (MACD) popularizaram as bandas e o oscilador. O avanço computacional levou ao *trading sistemático* e ao *backtesting*.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Candle (vela)], [Abertura, máxima, mínima e fechamento de um período],
  [Corpo e sombra (pavio)], [Distância entre abertura e fechamento; extremos do período],
  [Tendência de alta, baixa e lateral], [Topos e fundos ascendentes, descendentes ou estáveis],
  [Suporte e resistência], [Níveis onde a queda ou a alta tende a parar],
  [Rompimento (breakout) e falso rompimento], [Superar um nível; reverter após o rompimento],
  [Média móvel simples e exponencial], [Média dos últimos $n$ preços; média com peso maior aos recentes],
  [IFR (RSI)], [Oscilador de 0 a 100 de força relativa],
  [MACD], [Diferença entre médias exponenciais de 12 e 26 períodos e sua linha de sinal],
  [Bandas de Bollinger], [Média móvel mais e menos 2 desvios-padrão],
  [ATR], [Amplitude média verdadeira; mede a volatilidade],
  [Volume e OBV], [Quantidade negociada e volume acumulado direcional],
  [Stop loss e stop gain], [Ordens para limitar perda e realizar ganho],
  [Alvo e relação risco/retorno], [Preço de saída esperado; razão ganho potencial ÷ perda],
  [Day trade, swing trade, position], [Mesmo dia; dias a semanas; meses a anos],
  [Alavancagem e margem], [Operar acima do capital; garantia exigida],
  [Expectativa matemática], [Resultado médio esperado por operação],
  [Drawdown e risco de ruína], [Queda máxima do capital; chance de perder o capital],
  [Backtest e overfitting], [Teste histórico; ajuste excessivo aos dados passados],
)

== Mecânica Detalhada

=== Gráficos de candlestick

#let candle-diagram() = {
  let verde = rgb("#2F855A")
  let verm = rgb("#C53030")
  let desenha(x, cor, nome, topo, base) = {
    place(top + left, dx: x, dy: 0.3cm, line(start: (0pt, 0pt), end: (0pt, 3.7cm), stroke: 1.3pt + cor))
    place(top + left, dx: x - 0.6cm, dy: 1.0cm, rect(width: 1.2cm, height: 2.0cm, fill: cor, stroke: none))
    for it in ((0.3cm, "Máxima"), (1.0cm, topo), (3.0cm, base), (4.0cm, "Mínima")) {
      place(top + left, dx: x + 0.9cm, dy: it.at(0) - 0.17cm, text(size: 8.5pt, it.at(1)))
    }
    place(top + left, dx: x - 1.6cm, dy: 4.35cm, box(width: 3.2cm, align(center, text(size: 9pt, weight: "bold", fill: cor, nome))))
  }
  align(center, box(width: 12cm, height: 5cm, {
    desenha(2.6cm, verde, "Candle de alta", "Fechamento", "Abertura")
    desenha(8.6cm, verm, "Candle de baixa", "Abertura", "Fechamento")
  }))
}

#figure(
  candle-diagram(),
  caption: [Anatomia de um candle. Em um candle de alta, o preço fecha acima da abertura; no de baixa, abaixo.],
  supplement: [Figura],
)

*Padrões de candles frequentes:* *doji* (abertura e fechamento quase iguais: indecisão), *martelo* (corpo pequeno com longa sombra inferior: possível reversão de alta), *engolfo* (corpo que "engole" o anterior: reversão), *estrela cadente* e *marubozu* (corpo grande sem sombras: força). São *probabilidades*, não previsões.

=== Tendência, suporte e resistência

A *tendência de alta* tem topos e fundos cada vez mais altos; a de baixa, o contrário; a *lateral* oscila em um intervalo. *Suportes* e *resistências* são níveis onde o preço reagiu várias vezes; quando rompidos, tendem a trocar de papel (um suporte rompido vira resistência). *Linhas de tendência* e *canais* ajudam a visualizar. *Padrões gráficos:* triângulos, bandeiras, retângulos, ombro-cabeça-ombro e topos e fundos duplos.

=== Indicadores

- *Médias móveis:* a simples (MMS) pesa igualmente; a exponencial (MME) usa $alpha = 2 / (n + 1)$ e reage mais rápido. *Cruzamentos* de médias (curta acima da longa) são usados como sinal de tendência.
- *IFR:* acima de 70, sobrecompra; abaixo de 30, sobrevenda.
- *MACD:* $"MACD" = "MME"_(12) - "MME"_(26)$, com sinal de 9 períodos; cruzamentos indicam mudanças de momento.
- *Bandas de Bollinger:* média de 20 períodos mais e menos dois desvios-padrão; bandas estreitas sugerem baixa volatilidade.
- *ATR:* média da amplitude real; serve para definir stops proporcionais à volatilidade.
- *Volume e OBV:* confirmam movimentos; rompimentos com volume alto são mais confiáveis.

=== Tipos de ordem e execução

- *A mercado e limitada:* ver o capítulo de Microestrutura.
- *Stop loss (venda se o preço cair a X) e stop gain:* automatizam a disciplina; *stop móvel (trailing)* acompanha o preço.
- *Ordem casada (OCO):* uma execução cancela a outra (stop e alvo).
- *Day trade versus swing trade:* o day trade encerra a posição no mesmo dia; swing, em dias ou semanas.
- *Alavancagem:* em futuros e opções, a margem exigida é uma fração da exposição.

=== Tributação de operações (visão geral)

Swing trade em ações: 15% sobre o lucro, com isenção para vendas mensais até R\$ 20 mil; day trade: 20%, sem isenção; IRRF de 0,005% sobre as vendas (swing) e 1% sobre o lucro (day trade), como antecipação. Prejuízos podem ser compensados dentro do mesmo grupo de operação (ver o capítulo de Tributação).

=== Evidências sobre a análise técnica

Estudos acadêmicos encontram *momentum* e *reversão* em alguns horizontes, mas muitos padrões gráficos perdem o efeito após custos; a *maioria dos day traders perde dinheiro* em estudos com dados de corretoras (inclusive no Brasil, em levantamentos sobre day trade em futuros). O valor prático da análise técnica está mais em *gestão de risco e execução* do que em previsão.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou fonte (a conferir)]),
  [Regras de negociação e ordens], [Regulamentos da B3, aprovados pela CVM],
  [Tributação de renda variável], [Lei 11.033/2004, IN RFB 1.585/2015],
  [Manipulação de mercado], [Lei 6.385/1976 e normas da CVM],
  [Adequação do investidor], [Resolução CVM 30],
)

== Matemática da Análise Técnica

=== Médias móveis

$ "MMS"_n = (1 / n) sum_(i=0)^(n-1) P_(t-i) #h(2em) "MME"_t = alpha P_t + (1 - alpha) "MME"_(t-1) #h(2em) alpha = 2 / (n + 1) $
Fechamentos: 10, 12, 11, 13, 14: $"MMS"_3 = (11 + 13 + 14) / 3 = 12,67$. Para $n = 5$, $alpha = 1 / 3$: a MME dá peso de um terço ao preço do dia.

#figure(
  {
    let pr = (20.0, 20.3, 20.1, 20.5, 20.8, 20.6, 21.0, 21.3, 21.1, 21.6, 21.4, 21.0, 20.7, 20.9, 20.4, 20.2, 20.5, 20.1, 19.8, 20.0)
    let n = pr.len()
    graf-linhas(
      series: (
        ([Preço de fechamento], rgb("#2B6CB0"), range(0, n).map(i => (i + 1, pr.at(i)))),
        ([Média móvel simples de 5 dias], rgb("#C53030"), range(4, n).map(i => (i + 1, pr.slice(i - 4, i + 1).sum() / 5))),
      ),
      xmin: 1, xmax: 20, ymin: 19.5, ymax: 21.5,
      xticks: range(1, 21, step: 3).map(v => (v, str(v))),
      yticks: ((19.5, "19,5"), (20.0, "20,0"), (20.5, "20,5"), (21.0, "21,0"), (21.5, "21,5")),
      xlabel: [Dia],
      ylabel: [Preço (R\$)],
    )
  },
  caption: [Preço e média móvel de 5 dias. A média *suaviza* o preço e *atrasa* os sinais; quando o preço cruza a média para baixo, sinaliza perda de força.],
  supplement: [Figura],
)

=== IFR (RSI)

$ "IFR" = 100 - 100 / (1 + "RS") #h(2em) "RS" = "Ganho médio" / "Perda média" $
Com ganho médio de 1,2 e perda média de 0,8 em 14 períodos: $"RS" = 1,5$ e $"IFR" = 100 - 100 / 2,5 = 60$.

=== Bandas de Bollinger e ATR

Com média de 20 dias de R\$ 20,00 e desvio-padrão de R\$ 0,50: bandas em $20,00 plus.minus 2 times 0,50 = [19,00; 21,00]$. Com ATR de R\$ 0,60, um stop a $2 times "ATR" = 1,20$ abaixo da entrada se adapta à volatilidade.

=== Dimensionamento de posição pelo risco

$ "Quantidade" = ("Capital" times "Risco por operação") / ("Preço de entrada" - "Preço do stop") $
Capital de R\$ 50.000, risco de 1% (R\$ 500), entrada a R\$ 20,00, stop a R\$ 19,00: quantidade $= 500 / 1,00 = 500$ ações; alvo de R\$ 22,00 dá ganho potencial de R\$ 1.000: relação *risco/retorno de 1:2*.

=== Expectativa, Kelly e ruína

A *expectativa matemática* por operação, em unidades de risco $R$, é $E = p times G - (1 - p) times P$, com $p$ a taxa de acerto, $G$ o ganho médio e $P$ a perda média. Com acerto de 40%, ganho médio de $3 R$ e perda média de $1 R$: $E = 0,4 times 3 - 0,6 times 1 = +0,6 R$ por operação: positiva, mesmo errando 60% das vezes. O *critério de Kelly* sugere apostar a fração $f^* = p - (1 - p) / b$, com $b = G / P$: $f^* = 0,4 - 0,6 / 3 = 20\%$ do capital; na prática, usa-se uma fração (por exemplo, metade) para reduzir a volatilidade. O *risco de ruína* cresce quando o tamanho da posição é grande: 10 perdas seguidas de 1% reduzem o capital em $1 - 0,99^(10) = 9,6\%$; de 10%, em $65\%$.

=== Custos e break-even

Para uma operação de ida e volta com custos de 0,10% (corretagem e emolumentos) e spread de 0,20%, o preço precisa mover 0,30% para empatar. Com 250 operações por ano, o custo acumulado chega a $250 times 0,30\% = 75\%$ do capital: o custo é um adversário constante no day trade.

=== Backtest e overfitting

Se uma estratégia é testada com $k$ variações de parâmetros e seleciona-se a melhor, a chance de uma estratégia sem valor parecer boa por acaso cresce com $k$. Com 100 parâmetros testados e nível de significância de 5%, espera-se 5 "falsos positivos". É preciso *validar fora da amostra*, ajustar por múltiplos testes e incluir custos realistas.

== Exemplos Graduados

=== Nível 1 — Média móvel e sinal

Preços de fechamento: 20,0; 20,3; 20,1; 20,5; 20,8. A média móvel simples de 5 dias é $(20,0 + 20,3 + 20,1 + 20,5 + 20,8) / 5 = 20,34$. O preço (20,8) está acima da média, o que indica tendência de curto prazo de alta. Se amanhã cair abaixo da média, o sinal é de enfraquecimento.

=== Nível 2 — Plano de operação

Capital de R\$ 50.000; risco de 1% por operação. Compra a R\$ 20,00 com stop em R\$ 19,00 e alvo em R\$ 22,00: tamanho de 500 ações; risco de R\$ 500; ganho de R\$ 1.000 (1:2). Custos de R\$ 20; o ganho líquido, se o alvo for atingido, é de R\$ 980; a perda líquida no stop, de R\$ 520. Se o acerto histórico é de 40%, a expectativa é de $0,4 times 980 - 0,6 times 520 = +80$ por operação.

=== Nível 3 — Avaliação de uma estratégia

Uma estratégia de cruzamento de médias teve 100 operações: 38 vencedoras (ganho médio de R\$ 900) e 62 perdedoras (perda média de R\$ 450). Expectativa $= 0,38 times 900 - 0,62 times 450 = 342 - 279 = +63$ por operação antes de custos; descontados os custos de R\$ 40, $+23$. O *drawdown máximo* foi de 18%. Com 100 operações, o intervalo de confiança da expectativa é amplo; um teste fora da amostra e a análise de sensibilidade a custos são necessários antes de usar capital real.

=== Nível 4 — Day trade alavancado: um cenário de risco

Um operador com R\$ 20.000 de capital opera mini contratos de índice com alavancagem de 10 vezes (exposição de R\$ 200.000). Uma queda de 2% do índice causa perda de R\$ 4.000 (20% do capital). Duas quedas seguidas de 2% reduzem o capital a R\$ 12.000 (−40%) e exigem recuperação de 67%. Se o IR de 20% sobre lucros do day trade é cobrado sem compensação de prejuízos entre tipos, o resultado líquido é ainda pior. *Alavancagem aumenta o risco de ruína.*

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Japão, séc. XVIII], [Os candles nasceram no mercado de arroz de Osaka], [A leitura de preços tem origem prática e antiga],
  [EUA, 1987 e 2010], [Quedas abruptas ("Black Monday" e "Flash Crash") revelaram os limites de stops e de liquidez], [Stops podem executar longe do preço esperado],
  [EUA, 2021 — GameStop], [Movimentos coordenados em redes sociais geraram volatilidade extrema], [Padrões técnicos não valem em eventos extremos],
  [Brasil, 2017 — JBS e circuit breakers], [Queda forte em 18 de maio, com interrupção do pregão na B3], [Gaps e circuit breakers],
  [Brasil, Estudos sobre day trade em futuros], [Levantamentos indicaram que a grande maioria dos operadores perde dinheiro, especialmente os que persistem por longos períodos], [Estatisticamente, o day trade é difícil],
  [Mundo, 1998 — LTCM], [A confiança em modelos e a alavancagem causaram a quase falência], [Risco de ruína e alavancagem],
  [Mundo, 1990–2020 — Estudos de momentum], [Séries de pesquisa documentaram momentum em ações e em outras classes], [Tendências existem, mas com reversões abruptas],
  [Brasil, 2020 — Pandemia], [Tendência de queda muito forte seguida de recuperação em formato de V], [Mudanças de regime invalidam sinais anteriores],
)

Os resumos acima são fatos amplamente noticiados ou resultados de estudos; confirme em fontes primárias.

== Comparativos e Quando Usar Cada Ferramenta

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Indicador], [O que mostra], [Limite], [Uso típico]),
  [Média móvel], [Tendência e suavização], [Atraso nos sinais], [Direção e suporte dinâmico],
  [IFR], [Sobrecompra e sobrevenda], [Pode ficar sobrecomprado por muito tempo], [Mercados laterais],
  [MACD], [Momento e cruzamentos], [Atraso; falsos sinais em lateralidade], [Mercados em tendência],
  [Bollinger], [Volatilidade e extremos], [Não indica direção], [Stops e rompimentos],
  [Volume e OBV], [Confirmação de movimentos], [Dados imperfeitos em alguns mercados], [Validação de rompimentos],
  [ATR], [Volatilidade], [Não indica direção], [Tamanho de stop e posição],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Estilo], [Horizonte], [Custos e risco], [Perfil]),
  [Buy and hold], [Anos], [Baixo giro, risco de mercado], [Investidor de longo prazo],
  [Position], [Meses], [Moderado], [Seguidor de tendências],
  [Swing trade], [Dias a semanas], [Custos moderados; risco de gaps], [Operador com tempo para acompanhar],
  [Day trade], [Mesmo dia], [Custos altos, alavancagem, IR de 20%], [Operador profissional ou muito experiente],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Tratar padrões gráficos como previsões certas.
2. Operar sem stop e sem tamanho de posição definido.
3. Alavancar demais, expondo-se à ruína.
4. Usar muitos indicadores correlacionados e "confirmar" qualquer visão.
5. Overfitting e backtests sem custos e sem validação fora da amostra.
6. Ignorar custos, spread e tributação.
7. Mudar de estratégia a cada sequência de perdas.
8. Misturar investimento de longo prazo com operações de curto prazo sem separar capital e regras.

*Casos-limite*
- *Gaps:* o preço abre longe do fechamento anterior; o stop executa a um preço pior.
- *Falsos rompimentos:* o preço supera o nível e reverte.
- *Ativos pouco líquidos:* o spread e o impacto tornam a análise técnica pouco útil.
- *Ajuste de gráficos por proventos:* gráficos sem ajuste mostram quedas falsas.
- *Mudanças de regime:* sinais que funcionaram em uma tendência falham em lateralização.
- *Horário de pregão e leilões:* movimentos na abertura e no fechamento podem distorcer indicadores.

== Exercícios

*Nível 1 — Básico*
1. O que é um candle de alta e um de baixo?
2. Calcule a média móvel simples de 3 dias para 10, 12, 11, 13, 14.
3. O que indicam IFR acima de 70 e abaixo de 30?
4. O que é suporte e o que é resistência?
5. Diferencie stop loss e stop gain.
6. Qual o IR sobre o lucro de day trade e de swing trade?
7. O que é overfitting?
8. O que significa relação risco/retorno de 1:2?

*Nível 2 — Intermediário*
9. Capital de R\$ 50.000, risco de 1%, entrada a R\$ 20,00 e stop a R\$ 19,00: tamanho da posição e ganho no alvo de R\$ 22,00.
10. Calcule o IFR com ganho médio de 1,2 e perda média de 0,8.
11. Bandas de Bollinger com média de R\$ 20,00 e desvio-padrão de R\$ 0,50.
12. Expectativa com acerto de 40%, ganho de 3R e perda de 1R.
13. Kelly para $p = 0,4$ e $b = 3$.
14. 10 perdas seguidas de 1% e de 10%: perda do capital.
15. Custo acumulado de 250 operações com custo de 0,30% por ida e volta.
16. $alpha$ da MME de 9 períodos.

*Nível 3 — Avançado*
17. Uma estratégia tem 38 vencedoras (ganho médio R\$ 900) e 62 perdedoras (perda média R\$ 450). Expectativa por operação e após custos de R\$ 40.
18. Discuta os riscos da alavancagem de 10 vezes no day trade.
19. Calcule o tamanho de posição com ATR de R\$ 0,60 e stop a 2 ATR, capital de R\$ 50.000 e risco de 1%.
20. Mostre por que testar 100 parâmetros gera falsos positivos.
21. Em um gap de abertura de −3% passando por um stop, que ordem é executada e a que preço?
22. Compare análise técnica e fundamentalista como complementares.

== Gabarito Comentado

*Nível 1*
1. *Alta:* fechamento acima da abertura; *baixa:* abaixo.
2. $(11 + 13 + 14) / 3 = 12,67$.
3. Acima de 70, sobrecompra; abaixo de 30, sobrevenda.
4. *Suporte:* nível em que a queda tende a parar; *resistência:* nível em que a alta tende a encontrar dificuldade.
5. *Stop loss:* limita perdas; *stop gain:* realiza ganhos em um alvo.
6. *Swing:* 15% (com isenção de vendas até R\$ 20 mil em ações); *day trade:* 20%.
7. Ajustar demais um modelo aos dados passados, de modo que não funcione fora da amostra.
8. O ganho potencial é o dobro da perda potencial.

*Nível 2*
9. $500 / 1,00 = 500$ ações; ganho de $500 times 2 = "R\$" 1.000$.
10. $"RS" = 1,5$; $"IFR" = 60$.
11. $[19,00; 21,00]$.
12. $0,4 times 3 - 0,6 times 1 = +0,6 R$.
13. $0,4 - 0,6 / 3 = 20\%$.
14. 1%: $9,6\%$; 10%: $65\%$.
15. $250 times 0,30\% = 75\%$.
16. $2 / (9 + 1) = 0,2$.

*Nível 3*
17. $0,38 times 900 - 0,62 times 450 = 63$; após custos: $23$.
18. Perdas aceleradas; chamada de margem; necessidade de recuperação elevada; maior probabilidade de ruína; efeito psicológico.
19. Stop de R\$ 1,20; quantidade $= 500 / 1,20 approx 416$ ações.
20. Se cada teste tem 5% de chance de falso positivo, esperam-se $0,05 times 100 = 5$ falsos positivos entre 100 testes; a melhor estratégia escolhida pode ser apenas sorte.
21. A ordem de stop vira ordem a mercado e executa na abertura, a um preço pior que o stop (perda maior que a planejada).
22. A fundamentalista indica *o que* comprar e a que preço; a técnica ajuda no *quando* e no controle de risco; muitos investidores combinam as duas, sem esperar previsões perfeitas.


== Múltiplos Testes: Por que Quase Toda Estratégia Parece Boa no Passado

=== O problema da escolha entre muitas hipóteses

Quem testa dezenas de combinações de indicadores, parâmetros e ativos quase sempre encontra algo que "funciona" nos dados passados, mesmo que os preços fossem puro ruído. Com um nível de significância de 5% por teste, a probabilidade de ao menos um falso positivo em $N$ testes independentes é $ 1 - 0,95^N $. Com 100 testes, ela é de *99,4%*, e espera-se cerca de *5 falsos positivos* mesmo que nenhuma estratégia tenha vantagem real.

=== Correção de Bonferroni

A correção mais simples exige, em cada teste, o nível $alpha / N$. Para manter 5% de erro global em 100 testes, cada teste precisa ser significativo a *0,05%*. A correção é conservadora (reduz também os acertos verdadeiros), mas dá a ordem de grandeza do rigor necessário quando se testa muito: o que parece significativo isoladamente deixa de ser quando se contam todos os testes feitos, inclusive os descartados em silêncio.

=== O melhor Sharpe do acaso

Se $N$ estratégias sem vantagem são testadas em $T$ anos, o índice de Sharpe anualizado estimado de cada uma tem desvio de cerca de $1/sqrt(T)$ em torno de zero, e o *máximo* esperado entre elas cresce com $N$ e fica abaixo do limite $ sqrt(2 ln N) / sqrt(T) $. Com $T = 5$ anos: entre 10 estratégias, independentes, o melhor Sharpe esperado por puro acaso é cerca de *0,69*; entre 100, cerca de *1,12*; entre 1.000, cerca de *1,45*. Portanto um Sharpe de 1,12 em 5 anos, obtido depois de testar 100 variações, é o que o acaso entrega; mesmo 1,36 ainda teria cerca de 11% de chance de surgir por sorte. Já um Sharpe de 0,5 de uma regra única, definida antes dos dados, tem estatística t de $0,5 times sqrt(5) = 1,12$, também insuficiente para concluir algo; e um Sharpe de 0,8 tem t de $0,8 times sqrt(5) = 1,79$, ainda abaixo de 2.

=== Boas práticas de validação

Registrar *todas* as hipóteses testadas; separar dados de *desenvolvimento* e de *validação fora da amostra* e usar este último uma única vez; exigir *lógica econômica* prévia para a regra; incluir *custos, impostos, slippage e liquidez*; testar em *outros ativos e períodos* (robustez); e desconfiar de curvas de capital suaves demais. Uma estratégia que só funciona com um conjunto estreito de parâmetros provavelmente está ajustada ao passado, não capturando um efeito persistente.

== Indicadores Complementares: Estocástico, OBV, VWAP e Retrações de Fibonacci

=== Oscilador estocástico

O *estocástico* compara o fechamento com a faixa de preços de um período (em geral 14 sessões): $ %K = (C - L_n) / (H_n - L_n) times 100 $, em que $C$ é o último fechamento, $L_n$ a mínima e $H_n$ a máxima do período. Com fechamento de R\$ 48, mínima de R\$ 40 e máxima de R\$ 60, $%K = (48 - 40)/(60 - 40) times 100 = 40$. A linha $%D$ é a média móvel de $%K$ (em geral 3 períodos); com $%K$ de 40, 55 e 70, $%D = 55$. Leituras acima de 80 sugerem *sobrecompra* e abaixo de 20, *sobrevenda*, mas, em tendência forte, o indicador pode permanecer nesses extremos por muito tempo; por isso é usado com outros sinais e com cuidado.

=== Volume: OBV e VWAP

O *OBV (on-balance volume)* acumula o volume: soma-o nos dias de alta do fechamento e o subtrai nos dias de queda. Com fechamentos de 10; 10,2; 10,1; 10,4; 10,3 e volumes de 100; 150; 120; 200; 90, o OBV evolui por $0; +150; -120; +200; -90$, com acumulado de $0; 150; 30; 230; 140$. Uma *divergência* entre o preço (novas máximas) e o OBV (sem novas máximas) sinaliza fraqueza da alta, embora não seja uma regra infalível. O *VWAP* (preço médio ponderado pelo volume) é $ "VWAP" = sum p_i v_i / sum v_i $: com negócios de 1.000 a R\$ 20,00, 3.000 a R\$ 20,10 e 2.000 a R\$ 19,90, o VWAP é de *R\$ 20,0167*. Investidores institucionais usam o VWAP como *referência de execução*: comprar abaixo do VWAP do dia indica execução melhor que a média, o que se relaciona com custos de transação (veja o capítulo 20 sobre microestrutura).

=== Retrações de Fibonacci

Os praticantes aplicam *razões de Fibonacci* para marcar possíveis níveis de suporte e resistência após um movimento. Em uma alta de R\$ 20 a R\$ 30, as retrações de 23,6%, 38,2%, 50%, 61,8% e 78,6% correspondem a *R\$ 27,64; R\$ 26,18; R\$ 25,00; R\$ 23,82* e *R\$ 22,14*. A *evidência empírica* de que esses níveis têm poder preditivo é fraca; muitos analistas os usam como referência psicológica ou de gestão de risco (onde posicionar um stop), e não como previsão. Como em todo indicador, a validação com dados fora da amostra e a atenção ao viés de seleção são essenciais (veja a seção sobre múltiplos testes).

== Diário de Operações: R-Múltiplos, Fator de Lucro e a Incerteza da Amostra

=== Medir cada operação em unidades de risco

Cada operação tem um *risco inicial* (a distância da entrada ao stop, vezes a quantidade), chamado *1R*. O resultado em *R-múltiplos* é o lucro ou prejuízo dividido por esse risco, o que permite comparar operações de tamanhos diferentes. Considere dez operações com resultados de $+2,5R; -1R; -1R; +3R; -1R; -1R; +1,5R; -1R; +4R; -1R$. A *taxa de acerto* é de 40% (4 ganhos em 10); o ganho médio é de $11/4 = 2,75R$ e a perda média, $-1R$; a *expectativa* por operação é $5/10 = 0,5R$; e o *fator de lucro* (soma dos ganhos dividida pela soma das perdas) é $11/6 = 1,83$. Com risco de 1% do capital por operação, o capital termina em cerca de *1,049* (+4,9%) e o *maior recuo* ao longo da sequência é de cerca de *2%*.

=== A amostra é pequena demais

Dez operações *não dizem quase nada*. O desvio padrão dos resultados é de cerca de $2,0R$, o erro padrão da expectativa é de $2,0 / sqrt(10) approx 0,64R$, e a estatística $t$ é de cerca de $0,5 / 0,64 = 0,78$, longe do 2 que seria necessário para confiar. Uma expectativa de $+0,5R$ medida em dez operações é *indistinguível de zero*; são necessárias *dezenas a centenas de operações* para estimar a expectativa com alguma segurança, e mesmo assim o mercado muda. Por isso o diário deve registrar *todas* as operações (inclusive as ruins), com *motivo de entrada*, *saída*, *R-múltiplo* e *erros de execução*, e a avaliação deve ser periódica e honesta.

=== Boas práticas do diário

Separar *erros de processo* (não seguiu o plano) de *erros de resultado* (seguiu o plano e perdeu: faz parte). Revisar *por tipo de setup*, *horário*, *custo* e *emoção* (excesso de confiança depois de ganhos, vingança depois de perdas). Comparar o resultado com o de uma *estratégia passiva* e com os custos e impostos. O objetivo é *sobreviver para ter uma amostra grande*, e os números aqui são ilustrativos.

== Médias Móveis em Detalhe: Defasagem, Suavização e Sinais Falsos

=== Defasagem de uma média móvel simples

A média móvel simples (MMS) de $n$ períodos *atrasa* o preço, em média, $(n - 1)/2$ períodos: ela só "enxerga" a mudança de tendência depois que ela já ocorreu. A média móvel exponencial (MME) dá mais peso ao presente, com fator $alpha = 2 / (n + 1)$, e o peso do dado de $k$ períodos atrás é $alpha (1 - alpha)^k$. A tabela resume, para vários prazos:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Períodos $n$], [Defasagem da MMS (períodos)], [$alpha$ da MME], [Peso das 5 últimas observações na MME]),
  [5], [2,0], [0,333], [87%],
  [10], [4,5], [0,182], [63%],
  [20], [9,5], [0,095], [39%],
  [50], [24,5], [0,039], [18%],
  [200], [99,5], [0,010], [5%],
)

=== O dilema da escolha do prazo

*Médias curtas* reagem rápido, mas geram *muitos sinais falsos* (cruzamentos em mercado lateral, o *whipsaw*), com custos de transação; *médias longas* filtram o ruído, mas *chegam tarde*, e uma parte do movimento já foi perdida na hora do sinal. Em um mercado que *tende* (sobe ou desce de forma persistente), cruzamentos de médias podem capturar parte do movimento; em um mercado *lateral*, geram perdas sucessivas pequenas. Por isso as regras com médias móveis têm *baixa taxa de acerto* e dependem de *poucos ganhos grandes* para compensar (veja o diário de operações e o teste de múltiplas hipóteses neste capítulo).

=== Cuidados

Testar o prazo ótimo em dados passados quase sempre produz uma *combinação sobreajustada*; o desempenho futuro tende a ser pior. Compare com a estratégia de *comprar e manter*, desconte *custos e impostos* e valide *fora da amostra*. Os números da tabela são resultados de fórmulas e não indicam desempenho de qualquer estratégia.

== Pontos de Pivô: Suportes e Resistências Calculados

=== A fórmula clássica

Os *pontos de pivô* usam a máxima ($H$), a mínima ($L$) e o fechamento ($C$) do período anterior para projetar *níveis de referência* para o período seguinte: $ P = (H + L + C) / 3 $, $ R_1 = 2P - L $, $ S_1 = 2P - H $, $ R_2 = P + (H - L) $ e $ S_2 = P - (H - L) $. Com $H$ = R\$ 52,00, $L$ = R\$ 48,00 e $C$ = R\$ 50,00, o pivô é $P$ = R\$ 50,00; os suportes são $S_1$ = R\$ 48,00 e $S_2$ = R\$ 46,00, e as resistências, $R_1$ = R\$ 52,00 e $R_2$ = R\$ 54,00.

=== Como são usados

Operadores de curto prazo observam se o preço *fica acima ou abaixo do pivô* (viés de alta ou de baixa) e usam *suportes e resistências* como *referências de saída e de stop*, por exemplo posicionando o stop pouco abaixo de $S_1$ para uma compra no pivô, com alvo em $R_1$. A razão entre o *ganho potencial* ($R_1 - P$ = R\$ 2,00) e o *risco* ($P - S_1$ = R\$ 2,00) é de 1,0 para 1 neste exemplo, o que ilustra como esses níveis servem para *dimensionar a relação risco-retorno*. Como outros indicadores, os pivôs não têm *poder preditivo comprovado*: são *convenções* que muitos operadores observam, o que pode criar reações de curto prazo, mas não garantem resultado. Valide qualquer regra *fora da amostra* e inclua *custos* (veja as seções de múltiplos testes e do diário de operações). Os números são ilustrativos.

== Estudo de Caso Resolvido: Avaliando uma Estratégia por Expectativa

*Situação.* Um operador testa uma estratégia de rompimentos com *risco de 1% do capital por operação* (1R). Em 100 operações de backtest: *taxa de acerto de 40%*, ganho médio de *3R* e perda média de *1R* (já incluindo custos).

*Passo 1 — Expectativa.* $E = 0,4 times 3 - 0,6 times 1 = +0,6 R$ por operação. Em 100 operações, $+60 R$, ou, com 1R = 1% do capital, aproximadamente $+60\%$ sem composição; com composição de 0,6% por operação: $1,006^(100) - 1 = 81,9\%$.

*Passo 2 — Risco de sequência.* Com acerto de 40%, a chance de ter *5 perdas seguidas* é $0,6^5 = 7,8\%$ em cada janela de 5 operações; cinco perdas de 1% reduzem o capital em $1 - 0,99^5 = 4,9\%$. Sequências de 10 perdas ($0,6^(10) = 0,6\%$ por janela, mas ocorre com frequência em muitas operações) reduzem 9,6%. O *drawdown máximo* esperado deve ser calculado por simulação.

*Passo 3 — Robustez.* A estratégia só é crível se *(i)* a expectativa se mantiver *fora da amostra*; *(ii)* resistir a *custos maiores* (por exemplo, adicionar 0,1R de custo por operação reduz a expectativa a +0,5R); *(iii)* funcionar em *vários ativos e períodos*; *(iv)* o resultado não depender de *poucas operações* gigantes; *(v)* os parâmetros forem *estáveis* (pequenas mudanças não destroem o resultado).

*Passo 4 — Dimensionamento.* O critério de Kelly sugere arriscar $f^* = 0,4 - 0,6 / 3 = 20\%$ por operação, *muito acima* do que qualquer operador deve arriscar: por isso se usa uma *fração* (por exemplo, 1% a 2%), que reduz o drawdown e o risco de ruína.

*Conclusão.* Expectativa positiva não basta: exigem-se *amostra grande, validação, custos realistas e dimensionamento conservador*.

== Resumo e Leituras Recomendadas

#checklist[
  - Candles, tendência, suporte e resistência, médias móveis, IFR, MACD, Bollinger e ATR são as ferramentas básicas.
  - Dimensione a posição pelo risco: quantidade = capital × risco ÷ (entrada − stop).
  - Expectativa matemática e Kelly mostram se a estratégia vale a pena; alavancagem multiplica o risco de ruína.
  - Backtests exigem custos, validação fora da amostra e cuidado com overfitting.
  - A maioria dos day traders perde dinheiro; custos e tributação pesam.
]

*Leituras recomendadas*
- MURPHY, John. _Análise Técnica dos Mercados Financeiros_. Novatec/Editora.
- NISON, Steve. _Japanese Candlestick Charting Techniques_. Prentice Hall.
- WILDER, J. Welles. _New Concepts in Technical Trading Systems_ (1978).
- ELDER, Alexander. _Come Into My Trading Room_. Wiley.
- Portais: B3 (educação e regras de negociação) e CVM.
