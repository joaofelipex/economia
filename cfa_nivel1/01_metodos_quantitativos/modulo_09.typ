#import "../estilo.typ": *
== Módulo 9 --- Simulação de preços e retornos de ativos

#objetivos[
- Explicar por que se simula e em que situações uma fórmula fechada não basta.
- Descrever a simulação histórica e obter dela uma medida de perda.
- Reamostrar dados com o bootstrap e usar o resultado para estimar a precisão de uma estatística.
- Montar uma simulação de Monte Carlo passo a passo, da distribuição ao resultado.
- Comparar os três métodos e reconhecer os limites de cada um.
]

Muitas perguntas de investimento não têm resposta em uma fórmula. Qual a chance de um plano de aposentadoria durar 30 anos com saques ajustados pela inflação? Quanto vale uma opção que depende do preço médio do ano? Como fica a perda de uma carteira com opções e títulos num mês ruim? A *simulação* (#emph[simulation]) responde de outra maneira: cria muitos cenários possíveis, calcula o resultado em cada um e estuda a distribuição obtida.

=== 9.1 Três maneiras de gerar cenários

Os três métodos do programa diferem na origem dos cenários.

- A *simulação histórica* (#emph[historical simulation]) usa os retornos que de fato ocorreram, na ordem ou como um conjunto de cenários.
- A *reamostragem por bootstrap* (#emph[bootstrap resampling]) sorteia, com reposição, observações desse mesmo histórico e forma muitas amostras novas.
- A *simulação de Monte Carlo* (#emph[Monte Carlo simulation]) sorteia valores de distribuições de probabilidade *escolhidas pelo analista*.

Os dois primeiros são guiados pelos dados e não exigem supor o formato da distribuição. O terceiro é guiado por um modelo e, por isso, pode criar situações que nunca ocorreram.

=== 9.2 Simulação histórica

A ideia é simples: supor que o futuro próximo se pareça com o passado observado e reaplicar os retornos passados à *carteira de hoje*. As etapas são:

+ escolher a janela histórica e a frequência (por exemplo, 500 dias);
+ para cada data, reunir os retornos dos fatores de risco: ações, juros, câmbio;
+ aplicar esses retornos às *posições atuais* e calcular o ganho ou a perda;
+ ordenar os resultados do pior ao melhor;
+ ler na lista ordenada a medida desejada.

Como os retornos de uma mesma data são usados em bloco, as correlações e as caudas pesadas do período ficam preservadas sem que seja preciso estimá-las. Essa é a maior virtude do método.

#definicao("valor em risco (value at risk, VaR)")[
Perda que é igualada ou superada em determinada porcentagem dos casos, em um dado horizonte. Um VaR diário de 5% igual a \$ 2 milhões significa que, em 5% dos dias, espera-se perda de *ao menos* \$ 2 milhões. O VaR não informa a pior perda possível.
]

#exemplo("dez dias aplicados à carteira de hoje")[
Uma carteira de \$ 1.000.000 tem hoje 60% no ativo A e 40% no ativo B. Os últimos dez retornos diários dos ativos, em %, foram:

#table(columns: (1.2fr, ..(1fr,) * 10), align: center, inset: (x: 3pt, y: 5pt),
  table.header([Dia], [1], [2], [3], [4], [5], [6], [7], [8], [9], [10]),
  [A], [1,2], [−2,5], [0,8], [−1,0], [2,0], [−3,1], [0,4], [−0,6], [1,5], [−1,8],
  [B], [0,3], [0,4], [−0,6], [−0,7], [0,1], [−0,5], [0,6], [0,2], [−0,2], [0,9],
  [Carteira], [0,84], [−1,34], [0,24], [−0,88], [1,24], [−2,06], [0,48], [−0,28], [0,82], [−0,72],
)

No dia 2, por exemplo: $"0,6" (-"2,5") + "0,4" ("0,4") = -"1,34%"$. Do pior para o melhor: −2,06; −1,34; −0,88; −0,72; −0,28; 0,24; 0,48; 0,82; 0,84; 1,24.

O VaR diário de 20% é a segunda pior perda, pois 2 dos 10 cenários (20%) perdem isso ou mais: $"1,34%" times 1.000.000 = 13.400$ dólares. Com 500 dias, o VaR de 5% seria a 25ª pior perda.
]

O mesmo princípio serve para *testar estratégias no passado* (#emph[backtesting]): aplicam-se as regras aos dados históricos e observa-se o desempenho que teriam tido. É preciso evitar os vieses do Módulo 7, em especial o de sobrevivência e o de antecipação, e descontar custos de transação.

As limitações são o espelho da simplicidade:

- só ocorre na simulação o que ocorreu na janela; uma crise ausente do histórico tem probabilidade zero;
- todas as observações recebem em geral o mesmo peso, ainda que a volatilidade tenha mudado;
- o número de cenários é limitado pelo tamanho do histórico, e ativos novos têm poucos dados;
- não há resposta fácil para perguntas do tipo "e se a volatilidade dobrar?".

=== 9.3 Bootstrap

O bootstrap trata a amostra como se fosse a população. Se ela representa bem a população, sortear dela imita o ato de coletar novas amostras. O procedimento é:

+ partir da amostra original, com $n$ observações;
+ sortear $n$ observações *com reposição* (#emph[with replacement]), de modo que uma mesma observação pode aparecer várias vezes e outras não aparecer;
+ calcular a estatística de interesse nessa reamostra: média, mediana, índice de Sharpe, maior queda;
+ repetir os passos 2 e 3 um grande número $B$ de vezes;
+ usar a distribuição das $B$ estatísticas para obter erro-padrão, intervalo de confiança ou probabilidades.

O erro-padrão estimado é o desvio-padrão das estatísticas reamostradas. Com $hat(theta)_b$ para a estatística da reamostra $b$ e $overline(theta)$ para a média delas:

$ s_("boot") = sqrt(1 / (B - 1) sum_(b=1)^B (hat(theta)_b - overline(theta))^2) $

O sorteio com reposição é indispensável. Sem ela, uma reamostra de tamanho $n$ conteria sempre as mesmas $n$ observações, e a média nunca mudaria.

#exemplo("erro-padrão da média com cinco reamostras")[
Amostra original de retornos mensais, em %: 2, $-1$, 4, 0, 5. A média é 2,0% e o desvio-padrão, 2,55%. Cinco reamostras com reposição deram:

#block(breakable: false)[#table(columns: (1fr, 2.4fr, 1fr), align: center, inset: (x: 6pt, y: 3.5pt),
  table.header([Reamostra], [Observações sorteadas], [Média]),
  [1], [4; 4; 0; 2; 5], [3,0],
  [2], [−1; 0; 2; −1; 5], [1,0],
  [3], [5; 2; 2; 4; −1], [2,4],
  [4], [0; −1; −1; 4; 2], [0,8],
  [5], [4; 5; 2; 5; 0], [3,2],
)]

A média das médias é 2,08 e a soma dos quadrados dos desvios, 5,008. O erro-padrão é $sqrt("5,008"\/4) = "1,12%"$. A fórmula tradicional dá $"2,55"\/sqrt(5) = "1,14%"$. Para a média, o bootstrap não traz novidade; ele é útil para estatísticas como a mediana ou o índice de Sharpe, em que a fórmula é complicada ou não existe. Na prática, usam-se milhares de reamostras, não cinco.
]

O bootstrap também gera trajetórias: sorteando com reposição 360 meses do histórico, obtém-se um caminho possível de 30 anos; repetindo o processo, tem-se a distribuição da riqueza final. Se cada mês for sorteado para *todos os ativos ao mesmo tempo*, a correlação entre eles é preservada.

#atencao[O bootstrap simples trata as observações como independentes e destrói a ordem no tempo. Se houver agrupamento de volatilidade ou autocorrelação, a simulação fica calma demais. O *bootstrap em blocos* (#emph[block bootstrap]), que sorteia trechos de meses consecutivos, atenua o problema.]

O *jackknife* é um parente próximo, mas sem sorteio: retira uma observação por vez, produz exatamente $n$ resultados e é reproduzível. O bootstrap é aleatório, permite quantas repetições se queira e costuma ser mais flexível. Nenhum dos dois corrige uma amostra original ruim: se o histórico não contém crises, as reamostras também não conterão.

=== 9.4 Simulação de Monte Carlo

Aqui o analista especifica o processo que gera os dados. As etapas são:

+ *definir o que se quer medir*, como o valor de uma opção ou a riqueza final;
+ *identificar os fatores de risco* e a relação deles com o resultado;
+ *especificar as distribuições*, os parâmetros e as correlações dos fatores, e a divisão do horizonte em $K$ passos de tamanho $Delta t$;
+ *sortear* os números aleatórios e transformá-los em valores dos fatores;
+ *calcular o resultado* da tentativa (#emph[trial]);
+ *repetir* um grande número $M$ de vezes e resumir: média, dispersão, percentis, probabilidades.

==== Do número aleatório ao retorno

O computador gera números entre 0 e 1, todos igualmente prováveis. Para obter outra distribuição, usa-se a *transformação inversa* (#emph[inverse transformation]): interpreta-se o número como probabilidade acumulada e busca-se o valor correspondente. O número 0,8413, por exemplo, corresponde a $z = "1,00"$ na normal padrão. Com $z$ em mãos, um retorno normal é $mu + sigma z$.

Quando há dois fatores correlacionados, sorteiam-se dois números normais independentes, $z_1$ e $epsilon$, e constrói-se

$ z_2 = rho z_1 + sqrt(1 - rho^2) thin epsilon $

Com $rho = "0,6"$, $z_1 = "1,0"$ e $epsilon = -"0,5"$, obtém-se $z_2 = "0,6" + "0,8" (-"0,5") = "0,2"$. Ignorar a correlação faria a carteira simulada parecer mais diversificada do que é.

==== Simular um preço

O modelo mais usado para ações supõe retornos compostos continuamente normais, o que torna os preços lognormais e sempre positivos (Módulo 6). Para um passo de tamanho $Delta t$, em anos:

$ S_(t + Delta t) = S_t times exp[(mu - sigma^2 / 2) Delta t + sigma sqrt(Delta t) thin z] $

O termo $mu Delta t$ é a tendência; $sigma sqrt(Delta t) z$ é o choque aleatório. A subtração de $sigma^2\/2$ garante que o preço *esperado* cresça à taxa $mu$, pois a exponencial, sendo convexa, eleva a média. Cuidado com o símbolo: aqui $mu$ é a taxa de crescimento do preço esperado; no Módulo 6, $mu$ era a média do próprio retorno contínuo, que aqui corresponde a $mu - sigma^2\/2$.

#exemplo("uma trajetória de quatro trimestres")[
Preço inicial de \$ 100, $mu = "10%"$ e $sigma = "20%"$ ao ano, com passos trimestrais ($Delta t = "0,25"$). A parte fixa de cada passo é $("0,10" - "0,02") times "0,25" = "0,02"$, e o choque é $"0,20" times "0,5" times z = "0,10" z$.

#table(columns: (1fr, 1fr, 1.6fr, 1.3fr), align: center,
  table.header([Trimestre], [$z$], [Retorno contínuo], [Preço final]),
  [1], [0,5], [$"0,02" + "0,05" = "0,07"$], [107,25],
  [2], [−1,2], [$"0,02" - "0,12" = -"0,10"$], [97,04],
  [3], [0,3], [$"0,02" + "0,03" = "0,05"$], [102,02],
  [4], [0,9], [$"0,02" + "0,09" = "0,11"$], [113,88],
)

O retorno contínuo do ano é $"0,07" - "0,10" + "0,05" + "0,11" = "0,13"$ e $100 e^("0,13") = "113,88"$, o que confirma a conta. Essa é *uma* tentativa; a simulação repete o processo milhares de vezes.
]

#fig("01_metodos_quantitativos/figuras/09_monte_carlo", [Simulação do preço do exemplo com 252 passos diários e 10.000 trajetórias. A distribuição final é assimétrica à direita, como se espera de preços lognormais.], largura: 80%)

Na simulação da figura, a mediana do preço final foi 107,73 e 6,3% das trajetórias terminaram abaixo de 80. Neste caso há resposta exata: mediana de $100 e^("0,08") = "108,33"$ e probabilidade de 6,5%. O método aproxima bem a resposta, mas *não é exato*.

==== Aplicações

- *Derivativos dependentes da trajetória*: opções sobre a média aritmética do período (asiáticas) ou com barreira verificada apenas em certas datas, que não têm fórmula fechada simples.
- *Gestão de risco*: VaR de carteiras com opções e outros ativos cujo valor não varia linearmente.
- *Planejamento de aposentadoria e fundos de pensão*: probabilidade de esgotar o patrimônio, com aportes e saques.
- *Títulos com opções embutidas* (fluxo que depende dos juros) e *orçamento de capital* (valor presente incerto).
- *Análise de sensibilidade*: troca-se uma suposição por vez e refaz-se a simulação.

Para *precificar* um derivativo, simula-se o ativo com tendência igual à taxa livre de risco, calcula-se o pagamento em cada trajetória, tira-se a média e traz-se a valor presente pela taxa livre de risco. Para *prever riqueza ou medir risco*, usa-se a tendência esperada de fato. Confundir as duas é um erro conceitual.

#exemplo("valor de uma opção asiática e o tamanho do erro")[
Cinco trajetórias de uma opção de compra sobre o preço médio, com vencimento em um ano, geraram pagamentos de 0; 8,40; 3,10; 0; 12,50. A taxa livre de risco contínua é de 5%.

A média é 4,80 e o valor estimado, $"4,80" e^(-"0,05") = "4,57"$. O desvio-padrão dos pagamentos é 5,50 e o erro-padrão da média, $"5,50"\/sqrt(5) = "2,46"$, mais da metade da estimativa. Com 10.000 trajetórias e a mesma dispersão, cairia para 0,055.
]

=== 9.5 Quantas simulações são necessárias?

O resultado de uma simulação é uma média amostral, sujeita ao teorema central do limite. Seu erro-padrão é

$ "erro-padrão da simulação" = s / sqrt(M) $

em que $s$ é o desvio-padrão dos resultados e $M$, o número de tentativas. Reduzir o erro pela metade exige quadruplicar $M$. Se 10.000 tentativas dão média de 8,20 com desvio-padrão de 12,00, o erro-padrão é 0,12 e o intervalo de 95%, $"8,20" plus.minus "0,24"$. Para um erro-padrão de 0,06, seriam 40.000 tentativas.

#atencao[Mais tentativas reduzem o erro *de simulação*, nunca o erro *de modelo*. Um milhão de trajetórias com volatilidade subestimada dá uma resposta muito precisa para a pergunta errada.]

=== 9.6 Comparação e limites

#table(columns: (1.1fr, 1.25fr, 1.4fr, 1.4fr), inset: (x: 6pt, y: 4pt),
  table.header([Aspecto], [Histórica], [Bootstrap], [Monte Carlo]),
  [Origem dos cenários], [Retornos ocorridos], [Sorteio com reposição dos retornos ocorridos], [Sorteio de distribuições especificadas],
  [Suposição sobre a distribuição], [Nenhuma forma; o passado representa o futuro], [Nenhuma forma; a amostra representa a população], [Explícita, escolhida pelo analista],
  [Número de cenários], [Limitado pela janela], [Ilimitado, com os mesmos valores], [Ilimitado, com valores novos],
  [Correlações], [Preservadas], [Preservadas se a data for sorteada em bloco], [Precisam ser modeladas],
  [Perguntas "e se"], [Difíceis], [Difíceis], [Fáceis: basta mudar os parâmetros],
  [Risco principal], [Janela não representativa], [Amostra ruim; perda da ordem temporal], [Modelo ou parâmetros errados],
)

A simulação de Monte Carlo é um complemento dos *métodos analíticos*, não um substituto superior. Uma fórmula fechada, quando existe, é exata, rápida e mostra as relações de causa e efeito. A simulação dá estimativas estatísticas e não revela, por si só, por que o resultado saiu assim. É usual validar o código simulando um caso de resposta conhecida.

#exemplo("caso aplicado: qual método para cada comitê?")[
A Gestora Mandacaru recebeu três pedidos.

+ *O risco quer o VaR diário de uma carteira de ações e títulos líquidos, com cinco anos de dados.* A simulação histórica atende: há muitos dados, posições quase lineares e interesse em manter as correlações observadas.
+ *A pesquisa quer saber se o índice de Sharpe de 0,9 de uma estratégia é estável, com 84 meses de dados.* O bootstrap fornece a distribuição do Sharpe sem supor normalidade.
+ *A mesa quer avaliar uma estrutura com barreira e testar a volatilidade dobrada.* Só Monte Carlo permite gerar trajetórias novas e mudar o parâmetro. O relatório deve registrar as suposições e o erro-padrão.
]

#prova[
- As questões são quase todas conceituais: identificar o método pela descrição, apontar a limitação ou ordenar as etapas.
- "Com reposição" indica bootstrap. "Distribuição especificada pelo analista" indica Monte Carlo. "Posições atuais com retornos passados" indica simulação histórica.
- Simulação histórica *não* permite análise de cenários inéditos com facilidade; Monte Carlo, sim.
- Monte Carlo gera estimativas e não estabelece causas. O bootstrap usa a distribuição *empírica*, sem exigir normalidade.
]

#resumo[
- Simular é gerar muitos cenários, calcular o resultado em cada um e analisar a distribuição.
- A simulação histórica reaplica retornos passados às posições atuais; preserva correlações e caudas, mas fica presa à janela.
- O bootstrap sorteia com reposição $n$ observações da amostra e repete $B$ vezes; o desvio-padrão das estatísticas é o erro-padrão.
- Monte Carlo exige especificar distribuições, parâmetros e correlações; permite trajetórias novas e perguntas do tipo "e se".
- No modelo lognormal, o passo do retorno contínuo tem média $(mu - sigma^2\/2) Delta t$ e desvio-padrão $sigma sqrt(Delta t)$.
- O erro da simulação cai com a raiz do número de tentativas; o erro de modelo não cai.
- Métodos analíticos, quando existem, são preferíveis para a resposta e úteis para validar a simulação.
]

#questoes((
  (q: [Um analista de risco aplica os retornos dos últimos 750 dias às posições atuais da carteira, ordena os resultados e lê a perda desejada. O método é mais bem descrito como:],
   a: [bootstrap.], b: [Monte Carlo.], c: [simulação histórica.], r: "C",
   e: [Os retornos ocorridos são usados uma vez cada, sem sorteio, com as posições de hoje. O bootstrap (A) sortearia observações com reposição. O Monte Carlo (B) sortearia valores de uma distribuição especificada.]),
  (q: [A característica que melhor distingue o bootstrap de uma simulação de Monte Carlo paramétrica é que o bootstrap:],
   a: [sorteia observações da amostra, sem especificar uma distribuição teórica.], b: [exige que os retornos sejam normalmente distribuídos.], c: [não envolve sorteio aleatório.], r: "A",
   e: [O bootstrap usa a distribuição empírica dos dados. Não supõe normalidade (B), e o sorteio com reposição é justamente sua etapa central (C); o método sem sorteio é o jackknife.]),
  (q: [Em uma simulação histórica com 200 cenários diários, as seis piores perdas, em milhares de dólares, são 95, 88, 80, 71, 66 e 60. Definido o VaR como a perda igualada ou superada na porcentagem indicada dos cenários, o VaR diário de 2% é mais próximo de:],
   a: [66.], b: [71.], c: [88.], r: "B",
   e: [2% de 200 são 4 cenários; a quarta pior perda é 71. A alternativa A toma a quinta perda, que corresponde a 2,5%. A C toma a segunda pior, lendo 2% como "posição 2", o que seria 1%.]),
  (q: [No bootstrap de uma amostra de 60 retornos mensais, cada reamostra deve mais adequadamente conter:],
   a: [60 observações sorteadas com reposição.], b: [60 observações sorteadas sem reposição.], c: [59 observações, com exclusão de uma por vez.], r: "A",
   e: [A reamostra tem o tamanho original e é sorteada com reposição. Sem reposição (B), todas as reamostras seriam iguais à amostra. Excluir uma observação por vez (C) descreve o jackknife.]),
  (q: [Uma simulação com 2.500 tentativas teve resultado médio com erro-padrão de 0,40. Para reduzir o erro-padrão a 0,10, mantida a dispersão dos resultados, o número de tentativas deve ser mais próximo de:],
   a: [5.000.], b: [10.000.], c: [40.000.], r: "C",
   e: [O erro cai com a raiz de $M$. Dividi-lo por 4 exige $4^2 = 16$ vezes mais tentativas: $16 times 2.500 = 40.000$. A alternativa B supõe que o erro caia na proporção direta de $M$; a A apenas dobra o número, o que reduziria o erro para 0,28.]),
  (q: [Uma ação vale \$ 50, e seu preço esperado cresce à taxa contínua $mu = "12%"$ ao ano, com $sigma = "30%"$. Em um passo de um ano com $z = -"0,5"$, o preço simulado pelo modelo lognormal é mais próximo de:],
   a: [\$ 43,04.], b: [\$ 46,39.], c: [\$ 48,52.], r: "B",
   e: [Retorno contínuo: $("0,12" - "0,045") + "0,30" (-"0,5") = "0,075" - "0,15" = -"0,075"$; preço: $50 e^(-"0,075") = "46,39"$. A alternativa C esquece de subtrair $sigma^2\/2$ ($50 e^(-"0,03")$); a A considera só o choque ($50 e^(-"0,15")$).]),
  (q: [Uma equipe quer medir o efeito de uma volatilidade muito acima de qualquer uma já registrada. O método mais adequado é:],
   a: [a simulação de Monte Carlo.], b: [a simulação histórica.], c: [o bootstrap do histórico disponível.], r: "A",
   e: [Só no Monte Carlo a volatilidade é um parâmetro que se pode alterar livremente. Os métodos B e C ficam presos aos valores que ocorreram na amostra.]),
  (q: [Aumentar o número de tentativas de uma simulação de Monte Carlo de 10.000 para 1.000.000 mais provavelmente:],
   a: [corrige parâmetros mal estimados.], b: [torna o resultado exato.], c: [reduz o erro amostral da estimativa.], r: "C",
   e: [O erro-padrão cai para um décimo, mas não chega a zero (B), e os erros nas suposições permanecem intactos (A).]),
  (q: [Em comparação com métodos analíticos, a simulação de Monte Carlo é mais adequadamente descrita como:],
   a: [preferível sempre que há fórmula fechada.], b: [útil para problemas sem solução fechada, com resultado que é uma estimativa estatística.], c: [melhor para revelar relações de causa e efeito entre as variáveis.], r: "B",
   e: [O papel da simulação é complementar. Quando há fórmula fechada (A), ela é exata e mais rápida. As relações de causa e efeito (C) aparecem melhor na solução analítica.]),
))
