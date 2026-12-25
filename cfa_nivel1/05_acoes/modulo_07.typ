#import "../estilo.typ": *
== Módulo 7 --- Avaliação relativa: múltiplos de preço e de valor da empresa

#objetivos[
- Explicar por que um múltiplo é uma avaliação completa em forma comprimida, com premissas implícitas de crescimento, retorno e risco.
- Calcular e interpretar P/E, P/B, P/S, P/CF, EV/EBITDA e EV/Sales, e escolher o mais adequado para cada tipo de empresa.
- Aplicar os dois caminhos da avaliação relativa: comparar com pares ou derivar o múltiplo justificado a partir de fundamentos projetados.
- Montar um grupo de pares, partindo da classificação setorial e refinando pelos fatores que determinam o retorno esperado.
- Decidir entre denominadores passados, correntes, projetados e normalizados.
]

=== 7.1 O que um múltiplo diz

Um múltiplo divide o preço de algo pelo tamanho desse algo. Um apartamento de \$ 600.000 e outro de \$ 450.000 só podem ser comparados depois que se sabe a área de cada um: a \$ 10.000 e \$ 9.000 por metro quadrado, a pergunta deixa de ser "qual custa mais" e passa a ser "por que o metro quadrado de um vale mais". Com ações ocorre o mesmo. O preço de \$ 24 não informa nada sozinho; o preço de 12,5 vezes o lucro por ação já permite comparar empresas de tamanhos diferentes.

#definicao("múltiplo de avaliação (valuation multiple)")[
Razão entre uma medida de valor de mercado e uma medida contábil ou operacional que gera esse valor. Se o numerador é o preço da ação ou o valor de mercado do patrimônio, trata-se de um *múltiplo de preço* (#emph[price multiple]). Se o numerador é o valor da empresa inteira, para credores e acionistas, trata-se de um *múltiplo de valor da empresa* (#emph[enterprise value multiple]).
]

A avaliação relativa (#emph[relative valuation]) apoia-se na lei do preço único: ativos com fluxos de caixa, crescimento e risco semelhantes deveriam ter preços semelhantes. Ela não dispensa a teoria do valor presente. Quando se diz que duas empresas merecem o mesmo P/E, afirma-se, sem escrever, que ambas têm perspectivas semelhantes de crescimento, distribuição de lucros e risco. A diferença em relação ao modelo de fluxo de caixa descontado (#emph[discounted cash flow], DCF) está em quais premissas ficam explícitas.

O analista chega ao múltiplo de referência por dois caminhos:

+ *Método dos comparáveis* (#emph[method of comparables]): o múltiplo de referência vem do mercado, isto é, dos pares, do setor, de um índice ou da própria história da empresa.
+ *Método dos fundamentos projetados* (#emph[method based on forecasted fundamentals]): o múltiplo de referência vem de um modelo de valor presente, que relaciona o preço ao crescimento, à rentabilidade e ao retorno exigido. O resultado chama-se *múltiplo justificado* (#emph[justified multiple]).

#table(columns: (1fr, 1.3fr, 1.3fr),
  table.header([Aspecto], [Comparáveis], [Fundamentos projetados]),
  [Pergunta respondida], [A ação está cara ou barata em relação às semelhantes?], [Que múltiplo os fundamentos da empresa sustentam?],
  [Origem da referência], [Preços observados no mercado], [Modelo de valor presente],
  [Principal vantagem], [Rápido, fácil de comunicar e atualizado pelo mercado], [Mostra o que faz o múltiplo subir ou cair],
  [Principal fragilidade], [Se o grupo todo estiver caro, a conclusão herda o erro], [Muito sensível a $r$ e $g$],
  [Tipo de conclusão], [Valor relativo], [Valor intrínseco, expresso como múltiplo],
)

#atencao[Dizer que uma ação está barata em relação aos pares não é dizer que ela vale mais do que custa. Em um setor supervalorizado, a "mais barata" ainda pode cair.]

=== 7.2 Múltiplos de preço

O numerador é o preço por ação ordinária. Por coerência, o denominador deve pertencer somente ao acionista ordinário: lucro depois de juros, impostos e dividendos preferenciais, ou patrimônio líquido sem a parcela dos preferencialistas.

==== Preço sobre lucro (P/E)

$ "P/E" = "Preço por ação" / "Lucro por ação (EPS)" $

O P/E (#emph[price-to-earnings ratio]) é o múltiplo mais usado porque o lucro é o principal determinante do valor da ação. Seu inverso, o rendimento do lucro (#emph[earnings yield], E/P), é útil quando há empresas com prejuízo: um P/E negativo não tem interpretação e desorganiza a ordenação, enquanto o E/P negativo coloca a empresa, corretamente, no fim da lista. As fragilidades do P/E vêm do denominador. O lucro contábil depende de escolhas de depreciação, estoques e provisões, contém itens não recorrentes e oscila com o ciclo e com a alavancagem.

==== Preço sobre valor patrimonial (P/B)

$ "P/B" = "Preço por ação" / "Valor patrimonial por ação ordinária (BVPS)" $

O P/B (#emph[price-to-book ratio]) tem denominador mais estável do que o lucro e quase sempre positivo, por isso serve em anos de prejuízo. É especialmente adequado a bancos e seguradoras, cujos ativos são financeiros e estão próximos do valor de mercado, e a empresas em liquidação. Funciona mal quando o valor está em ativos que a contabilidade não registra, como marcas criadas internamente, dados e capital humano, ou quando recompras de ações reduziram muito o patrimônio.

==== Preço sobre vendas (P/S)

$ "P/S" = "Preço por ação" / "Receita por ação" $

A receita é positiva mesmo quando há prejuízo e é menos sujeita a escolhas contábeis do que o lucro, embora o reconhecimento de receita possa ser agressivo. O P/S (#emph[price-to-sales ratio]) ajuda em empresas jovens, cíclicas no fundo do ciclo ou em recuperação. Seu defeito é ignorar a margem: duas empresas com a mesma receita e lucros muito diferentes não merecem o mesmo P/S. Há também uma incoerência técnica: a receita remunera credores e acionistas, mas o numerador contém somente o valor dos acionistas.

==== Preço sobre fluxo de caixa (P/CF)

$ "P/CF" = "Preço por ação" / "Fluxo de caixa por ação" $

O fluxo de caixa é mais difícil de manipular do que o lucro e contorna diferenças de depreciação. O cuidado é saber qual fluxo está no denominador. Alguns usam o caixa das operações (CFO); outros, o fluxo de caixa livre para o acionista (FCFE); outros, a aproximação "lucro mais depreciação", que esquece o capital de giro. O FCFE é o mais coerente com a teoria, mas também o mais volátil, pois cai quando a empresa investe muito.

#prova[A banca costuma descrever a empresa e pedir o múltiplo mais adequado. Prejuízo com perspectiva de recuperação aponta para P/S ou EV/Sales. Instituição financeira aponta para P/B. Diferença de depreciação entre pares aponta para P/CF ou EV/EBITDA. Diferença de estrutura de capital aponta para múltiplos de EV.]

=== 7.3 Múltiplos de valor da empresa

#definicao("valor da empresa (enterprise value, EV)")[
Valor das operações para todos os provedores de capital. Aproxima o custo de comprar a empresa inteira: paga-se o patrimônio, assumem-se as dívidas e recebe-se o caixa.
]

$ "EV" = "valor de mercado das ordinárias" + "preferenciais" + "dívida" + "minoritários" - "caixa e aplicações" $

A participação de não controladores (#emph[noncontrolling interest]) entra porque o EBITDA e a receita consolidados incluem 100% das controladas, inclusive a parte que não pertence à controladora. O caixa é subtraído porque não faz parte das operações e reduz o custo líquido da aquisição. A dívida deveria entrar a valor de mercado; quando ele não está disponível, usa-se o valor contábil.

O denominador precisa ser uma grandeza *anterior aos juros*, que pertença a credores e acionistas:

- *EV/EBITDA*: compara empresas com alavancagens diferentes e com políticas de depreciação diferentes; costuma ser positivo mesmo quando o lucro líquido é negativo. É comum em setores intensivos em capital.
- *EV/Sales*: versão coerente do P/S, porque numerador e denominador pertencem a todos os provedores de capital. Útil quando o EBITDA é negativo ou muito deprimido.
- *EV/EBIT*: menos usado, mas melhor que o EV/EBITDA quando a necessidade de reinvestimento difere muito entre os pares.

#atencao[O EBITDA não é fluxo de caixa. Ele ignora capital de giro, impostos e, sobretudo, os investimentos necessários para manter a operação. Entre duas empresas com o mesmo EBITDA, a que precisa gastar mais em reposição de máquinas vale menos e *deve* ter EV/EBITDA menor.]

#exemplo("os seis múltiplos de uma mesma empresa")[
A Aurora Embalagens (fictícia) tem 50 milhões de ações ordinárias cotadas a \$ 24,00. Dados em \$ milhões: dívida 400; ações preferenciais 50; participação de não controladores 30; caixa 180; receita 1.250; EBITDA 250; caixa das operações 150; lucro disponível para as ordinárias 96; patrimônio das ordinárias 800.

*Valor de mercado:* $50 times 24 = "1.200"$.

*Valor da empresa:* $"1.200" + 50 + 400 + 30 - 180 = "1.500"$.

#table(columns: (auto, 1fr, auto),
  table.header([Múltiplo], [Conta], [Resultado]),
  [P/E], [EPS de $96 / 50 = "1,92"$ e $24 / "1,92"$], [12,5],
  [P/B], [BVPS de $800 / 50 = 16$ e $24 / 16$], [1,50],
  [P/S], [receita por ação de $"1.250" / 50 = 25$ e $24 / 25$], [0,96],
  [P/CF], [caixa por ação de $150 / 50 = 3$ e $24 / 3$], [8,0],
  [EV/EBITDA], [$"1.500" / 250$], [6,0],
  [EV/Sales], [$"1.500" / "1.250"$], [1,20],
)

*Leitura:* o EV/Sales supera o P/S porque há mais dívida, preferenciais e minoritários do que caixa. Em uma empresa com caixa líquido ocorreria o contrário.
]

=== 7.4 O método dos comparáveis

O processo tem uma sequência que ajuda a evitar erros:

+ Escolher o múltiplo coerente com o negócio e com a informação disponível.
+ Montar o grupo de pares (#emph[peer group]).
+ Calcular o múltiplo de cada par com a mesma definição, o mesmo período e os mesmos ajustes contábeis.
+ Resumir o grupo em um valor de referência (#emph[benchmark multiple]).
+ Aplicar a referência ao denominador da empresa-alvo.
+ Ajustar por diferenças de crescimento, risco e rentabilidade, e só então concluir.

==== Média, mediana ou média harmônica

Múltiplos têm piso em zero e não têm teto. Quando o denominador de um par se aproxima de zero, seu múltiplo dispara e contamina a média aritmética. A *mediana* resiste a valores extremos. A *média harmônica* (#emph[harmonic mean]) dá menos peso aos múltiplos altos e corresponde a calcular a média dos rendimentos do lucro (E/P) e inverter o resultado.

#exemplo("um par fora da curva")[
Quatro pares têm P/E de 14, 16, 18 e 40.

Média aritmética: $(14 + 16 + 18 + 40) / 4 = 22$. Mediana: $(16 + 18) / 2 = 17$.

Média harmônica:
$ 4 / (1/14 + 1/16 + 1/18 + 1/40) = 4 / "0,21448" = "18,65" $

Se o EPS da empresa-alvo é \$ 2,00, a média aritmética indicaria \$ 44,00 e a mediana, \$ 34,00. A diferença de \$ 10,00 vem inteira de uma empresa com lucro provavelmente deprimido.
]

#exemplo("do múltiplo dos pares ao preço da ação")[
Quatro pares da Aurora negociam a EV/EBITDA projetado de 6,5, 7,0, 7,5 e 9,0. O EBITDA projetado da Aurora para os próximos doze meses é \$ 260 milhões, e o EPS projetado, \$ 2,10. A mediana do P/E projetado dos pares é 13,0.

*Pelo EV/EBITDA.* Mediana: $(7 + "7,5") / 2 = "7,25"$. Valor da empresa: $"7,25" times 260 = "1.885"$. Até aqui o valor é de todos os provedores de capital. Retiram-se dívida, preferenciais e minoritários e soma-se o caixa:
$ "1.885" - 400 - 50 - 30 + 180 = "1.585" $
Por ação: $"1.585" / 50 = "31,70"$.

*Pelo P/E.* $13 times "2,10" = "27,30"$.

*Leitura:* as duas referências superam os \$ 24,00 de mercado, mas divergem em \$ 4,40. Antes de tirar a média, o analista investiga: a Aurora pode ter depreciação, juros ou alíquota de imposto maiores do que os pares, o que reduz o lucro para o mesmo EBITDA. Se a causa for depreciação ou imposto, parte do desconto em EV/EBITDA é merecida, porque sobra menos caixa de cada unidade de EBITDA. Se for apenas mais dívida, não: o EV já inclui a dívida, e quem merece um múltiplo menor é o P/E.
]

#atencao[Ao sair de um múltiplo de EV, o resultado é o valor da empresa, não o da ação. Esquecer de subtrair a dívida líquida, as preferenciais e os minoritários é um erro clássico, e as alternativas erradas costumam explorá-lo.]

=== 7.5 O método dos fundamentos projetados

O modelo de crescimento constante, apresentado no Módulo 6, diz que $V_0 = D_1 / (r - g)$. Basta dividir os dois lados por uma medida contábil para obter o múltiplo que os fundamentos justificam.

#proposicao("múltiplos justificados com crescimento constante")[
Seja $p$ a taxa de distribuição de dividendos (#emph[payout]), $r$ o retorno exigido e $g$ o crescimento sustentável, com $r > g$.

P/E projetado (#emph[leading]), com lucro do próximo ano:
$ P_0 / E_1 = p / (r - g) $
P/E corrente (#emph[trailing]), com lucro do último ano:
$ P_0 / E_0 = (p times (1 + g)) / (r - g) $
P/B, quando o crescimento vem do lucro retido, $g = (1 - p) times "ROE"$, em que $1 - p$ é a retenção $b$ do Módulo 6:
$ P_0 / B_0 = ("ROE" - g) / (r - g) $
P/S corrente, com margem líquida $m = E_0 / S_0$:
$ P_0 / S_0 = (m times p times (1 + g)) / (r - g) $
EV/EBITDA projetado, com base no fluxo de caixa livre da empresa:
$ "EV"_0 / "EBITDA"_1 = "FCFF"_1 / "EBITDA"_1 times 1 / ("WACC" - g) $
]

A intuição por trás do P/B merece atenção. Se o ROE é igual ao retorno exigido, o numerador e o denominador coincidem e o P/B é 1, *qualquer que seja o crescimento*. Reter lucro para investir à taxa exigida pelo mercado não cria nem destrói valor. O patrimônio só vale mais do que seu registro contábil se a empresa ganhar acima do que o investidor exige, e o crescimento amplia esse prêmio. Quando o ROE fica abaixo de $r$, crescer piora o P/B, como mostra a figura.

#fig("05_acoes/figuras/multiplos_justificados", [Múltiplos justificados pelo modelo de crescimento constante. À esquerda, P/B em função do ROE, com retorno exigido de 11%: todas as retas passam por P/B igual a 1 quando o ROE iguala o retorno exigido. À direita, P/E projetado em função do crescimento, com distribuição de 50% mantida fixa.])

#exemplo("múltiplo justificado contra múltiplo observado")[
A Lumen Papéis (fictícia) distribui 50% do lucro, tem ROE de 12%, margem líquida de 8% e retorno exigido de 11%.

*Crescimento:* $g = (1 - "0,50") times "12%" = "6%"$.

*P/E projetado:* $"0,50" / ("0,11" - "0,06") = 10$. *P/E corrente:* $10 times "1,06" = "10,6"$.

*P/B:* $("0,12" - "0,06") / ("0,11" - "0,06") = "1,20"$. Conferência: o P/B também é o P/E projetado vezes o ROE, $10 times "0,12" = "1,20"$.

*P/S corrente:* $"0,08" times "0,50" times "1,06" / "0,05" = "0,848"$.

Se a ação negocia a 13 vezes o lucro projetado, o mercado embute premissas mais favoráveis. Mantida a distribuição de 50%, o crescimento implícito resolve $13 = "0,50" / ("0,11" - g)$, ou seja, $g = "0,11" - "0,50" / 13 = "7,15%"$. A pergunta útil deixa de ser "10 ou 13?" e passa a ser "é razoável crescer 7,15% ao ano para sempre?".
]

==== O que aumenta e o que reduz cada múltiplo

#table(columns: (auto, 1fr, 1fr),
  table.header([Múltiplo], [Sobe com], [Cai com]),
  [P/E], [crescimento e distribuição, mantido o resto], [retorno exigido],
  [P/B], [ROE; crescimento, se o ROE supera $r$], [retorno exigido],
  [P/S], [margem líquida, crescimento, distribuição], [retorno exigido],
  [EV/EBITDA], [crescimento e conversão de EBITDA em caixa livre], [WACC, impostos e reinvestimento exigido],
)

#atencao[Crescimento e distribuição não são independentes. Pela relação $g = (1 - p) times "ROE"$, distribuir mais reduz o crescimento. A frase "aumentar o dividendo sempre eleva o P/E" só vale mantido $g$. Se o ROE supera $r$, distribuir mais reduz o valor.]

=== 7.6 Passado, corrente, projetado e normalizado

O preço de hoje olha para a frente; o denominador pode olhar para vários lados.

#definicao("denominadores no tempo")[
*Corrente ou #emph[trailing]*: últimos doze meses (#emph[last twelve months], LTM, ou #emph[trailing twelve months], TTM). *Projetado ou #emph[leading/forward]*: próximos doze meses ou próximo exercício. *Normalizado* (#emph[normalized]): lucro que a empresa teria em condições médias do ciclo.
]

==== Lucro dos últimos doze meses

Quando já saiu um trimestre do novo exercício, soma-se o trimestre novo ao último ano e retira-se o trimestre equivalente do ano anterior.

#exemplo("montagem do LTM")[
Uma ação custa \$ 51,00. O EPS do último exercício foi \$ 3,20, dos quais \$ 0,70 no primeiro trimestre. O primeiro trimestre do novo exercício trouxe \$ 0,90. A projeção para os próximos doze meses é \$ 3,75.

EPS LTM: $"3,20" + "0,90" - "0,70" = "3,40"$. P/E corrente: $51 / "3,40" = "15,0"$. P/E projetado: $51 / "3,75" = "13,6"$.

O projetado é menor porque o lucro deve crescer. Se fosse maior que o corrente, o mercado estaria esperando queda de lucro.
]

O múltiplo corrente usa dado auditável e não depende de opinião, mas pode refletir um passado que não se repetirá: itens não recorrentes, aquisições, mudança de negócio. O projetado é coerente com a formação do preço, porém depende da qualidade das previsões, que tendem a ser otimistas em horizontes longos. Comparar o P/E projetado de uma empresa com o P/E corrente de outra é um erro grave, embora frequente. Convém também usar lucro *diluído* e limpar efeitos não recorrentes nos dois lados.

==== Empresas cíclicas e lucro normalizado

Em setores cíclicos, o P/E corrente costuma sinalizar o contrário do que parece. No pico, o lucro está alto e o P/E parece baixo, justamente quando o lucro está prestes a cair. No fundo, o lucro está perto de zero e o P/E dispara. Essa distorção é conhecida como #emph[Molodovsky effect]. A saída é normalizar por um de dois métodos:

- *Média histórica do EPS* (#emph[historical average EPS]): média dos lucros por ação ao longo de um ciclo completo. Simples, mas ignora que a empresa mudou de tamanho.
- *ROE médio* (#emph[average return on equity]): ROE médio do ciclo multiplicado pelo BVPS atual. Leva em conta o tamanho atual do patrimônio e costuma ser preferível.

#exemplo("P/E normalizado de uma siderúrgica")[
O EPS dos últimos cinco anos, um ciclo completo, foi 1,00, 2,40, 4,20, 3,00 e 0,40. O ROE médio foi 12,5%, o BVPS atual é \$ 20,00 e a ação custa \$ 30,00.

P/E corrente: $30 / "0,40" = 75$. Parece caríssima.

Média histórica: $(1 + "2,40" + "4,20" + 3 + "0,40") / 5 = "2,20"$ e $30 / "2,20" = "13,6"$.

ROE médio: $"12,5%" times 20 = "2,50"$ e $30 / "2,50" = "12,0"$.

O segundo método dá lucro maior porque o patrimônio cresceu ao longo do período. A ação que parecia absurda a 75 vezes negocia a um múltiplo comum sobre o lucro de meio de ciclo.
]

A própria história da empresa também serve de referência: compara-se o múltiplo atual com sua média de cinco ou dez anos. O cuidado é verificar se o negócio, a alavancagem e a taxa de juros ainda são comparáveis aos do passado.

=== 7.7 Como escolher os pares

==== Ponto de partida: classificação setorial

A forma usual de começar é filtrar empresas do mesmo grupo em um sistema de classificação, assunto do Módulo 9. A empresa pertence ao mesmo setor, vende produtos parecidos e responde aos mesmos choques. O filtro, porém, é grosseiro. Um mesmo grupo pode reunir uma líder global diversificada e uma pequena empresa regional, ou uma loja de luxo e uma rede de descontos.

==== Refinamento: fatores do retorno esperado

O múltiplo justificado mostra o que precisa ser semelhante: crescimento, rentabilidade, distribuição ou reinvestimento e risco. O risco envolve ciclicidade, alavancagem operacional e financeira, tamanho, país e moeda. Assim, um grupo de pares pode atravessar fronteiras setoriais. Uma empresa de software com receita recorrente, alta margem e pouco capital pode ter como melhor par uma empresa de serviços de dados, e não uma fabricante de equipamentos do mesmo setor.

Quando a amostra é grande, o analista estima uma *regressão transversal* (#emph[cross-sectional regression]) do múltiplo contra os fatores e obtém o múltiplo previsto para a empresa-alvo.

#exemplo("múltiplo previsto por regressão")[
Com 40 empresas do setor, a regressão estimada é $"P/E" = 4 + "0,8" times g + "0,3" times "ROE"$, com $g$ e ROE em pontos percentuais. A empresa-alvo cresce 7,5% ao ano e tem ROE de 16%.

P/E previsto: $4 + "0,8" times "7,5" + "0,3" times 16 = "14,8"$.

A ação negocia a 12,5 vezes, abaixo do previsto. Isso indica subavaliação *relativa*, desde que não falte na regressão um fator que explique o desconto, como risco de litígio. O resultado também depende da estabilidade dos coeficientes, que mudam com o tempo.
]

Um atalho para o crescimento é a razão PEG, o P/E dividido pela taxa de crescimento esperada do lucro em pontos percentuais. A ação com P/E 18 e crescimento de 12% tem PEG de 1,5. O índice supõe relação linear entre P/E e crescimento, que não existe, e ignora risco e duração do crescimento. Serve para triagem, não para conclusão.

==== Ajustes de comparabilidade

- Uniformizar moeda, data de fechamento do exercício e definição do lucro.
- Ajustar diferenças contábeis: critério de estoques, arrendamentos, capitalização de desenvolvimento.
- Retirar ganhos e perdas não recorrentes.
- Em conglomerados, avaliar cada segmento por seus próprios pares e somar as partes (#emph[sum-of-the-parts valuation]).

=== 7.8 Virtudes e limites da avaliação relativa

A avaliação relativa exige menos premissas explícitas, usa informação de mercado e fala a língua dos investidores. Serve bem como verificação de um DCF: se o modelo implica 25 vezes o EBITDA em um setor que negocia a 8, alguma premissa merece revisão. Em contrapartida, esconde hipóteses, depende da existência de pares realmente comparáveis, sofre com diferenças contábeis e pode importar o humor do mercado. Por isso os relatórios costumam combinar um modelo de valor presente e dois ou três múltiplos.

#mercado[Na B3, muitos setores têm poucas companhias listadas, e o grupo de pares costuma incluir empresas de outros países. A comparação então exige atenção a três diferenças: a taxa de juros local, que eleva o retorno exigido e reduz o múltiplo justificado; a inflação; e o JCP, que altera a alíquota efetiva de imposto e, portanto, o lucro. Esses ajustes não caem na prova.]

#prova[Fixe a coerência entre numerador e denominador: preço combina com grandezas do acionista (EPS, BVPS, FCFE); EV combina com grandezas de todos os provedores de capital (receita, EBITDA, EBIT). Confira também se a questão dá $D_0$, $E_0$ ou $E_1$: o P/E corrente justificado traz o fator $(1 + g)$ e o projetado, não.]

#resumo[
- Um múltiplo resume um modelo de valor presente; comparar múltiplos é comparar premissas.
- Comparáveis dão valor relativo; fundamentos projetados dão o múltiplo justificado.
- Múltiplos de preço usam denominadores do acionista ordinário; múltiplos de EV usam denominadores anteriores aos juros.
- EV soma ordinárias, preferenciais, dívida e minoritários, e subtrai o caixa.
- P/E projetado é $p \/ (r - g)$; P/B é $("ROE" - g) \/ (r - g)$ e vale 1 quando o ROE iguala $r$.
- Mediana e média harmônica reduzem a influência de múltiplos extremos.
- Em empresas cíclicas, use lucro normalizado: P/E baixo pode ser sinal de pico.
- Pares vêm da classificação setorial e são refinados por crescimento, rentabilidade e risco.
- Do EV à ação: subtraia dívida, preferenciais e minoritários, some o caixa e divida pelas ações.
]

#questoes((
(q: [Uma empresa tem 80 milhões de ações a \$ 15,00, dívida de \$ 500 milhões, participação de não controladores de \$ 40 milhões e caixa de \$ 140 milhões. O EBITDA é \$ 200 milhões. O EV/EBITDA é mais próximo de:], a: [6,0.], b: [7,8.], c: [8,0.], r: "C", e: [Valor de mercado de $80 times 15 = "1.200"$. EV de $"1.200" + 500 + 40 - 140 = "1.600"$, e $"1.600" / 200 = "8,0"$. A alternativa A usa somente o valor de mercado no numerador. A alternativa B esquece a participação de não controladores ($"1.560" / 200$), embora o EBITDA consolidado inclua a parte deles.]),
(q: [Uma ação tem distribuição de 40%, crescimento sustentável de 5% e retorno exigido de 10%. O P/E justificado com base no lucro dos últimos doze meses é mais próximo de:], a: [8,0.], b: [8,4.], c: [12,6.], r: "B", e: [O múltiplo corrente usa $E_0$, logo inclui o crescimento de um ano: $"0,40" times "1,05" / ("0,10" - "0,05") = "8,4"$. A alternativa A é o múltiplo projetado, sem o fator $1 + g$. A alternativa C usa a taxa de retenção de 60% no lugar da distribuição.]),
(q: [Ao comparar fabricantes de cimento com políticas de depreciação e estruturas de capital muito diferentes, o múltiplo mais adequado é:], a: [EV/EBITDA.], b: [P/E corrente.], c: [P/B.], r: "A", e: [O EBITDA é anterior à depreciação e aos juros, e o EV inclui dívida e patrimônio; as duas diferenças são neutralizadas. O P/E é afetado pela depreciação e pelos juros. O P/B é afetado pela depreciação acumulada, que reduz o patrimônio, e pela proporção de dívida.]),
(q: [Uma produtora de celulose cíclica exibe seu menor P/E corrente dos últimos dez anos. A interpretação mais adequada é que:], a: [a ação está necessariamente subavaliada em relação à própria história.], b: [os lucros podem estar perto do pico do ciclo.], c: [o mercado espera forte aceleração do lucro.], r: "B", e: [No pico, o lucro corrente é alto e o preço já embute a queda esperada, o que comprime o P/E. A alternativa A ignora que o denominador está inflado, motivo pelo qual se usa lucro normalizado. A alternativa C está invertida: a expectativa de aceleração eleva o P/E corrente.]),
(q: [Uma empresa tem ROE de 9%, crescimento de 4% e retorno exigido de 12%. Seu P/B justificado é mais próximo de:], a: [0,63.], b: [0,75.], c: [1,60.], r: "A", e: [$("0,09" - "0,04") / ("0,12" - "0,04") = "0,625"$. O resultado abaixo de 1 é coerente com ROE inferior ao retorno exigido. A alternativa B divide o ROE por $r$ e esquece o crescimento. A alternativa C inverte numerador e denominador.]),
(q: [O EPS do exercício encerrado em dezembro foi \$ 4,00, sendo \$ 1,30 no primeiro trimestre. No primeiro trimestre seguinte, o EPS foi \$ 0,80. Com preço de \$ 42,00, o P/E dos últimos doze meses é mais próximo de:], a: [8,8.], b: [10,5.], c: [12,0.], r: "C", e: [EPS LTM de $"4,00" + "0,80" - "1,30" = "3,50"$ e $42 / "3,50" = "12,0"$. A alternativa A apenas soma o trimestre novo ($42 / "4,80"$), contando cinco trimestres. A alternativa B usa o exercício encerrado e ignora a piora recente.]),
(q: [Um analista quer refinar um grupo de pares que hoje reúne todas as empresas do mesmo grupo setorial. O critério que mais provavelmente melhora a comparação de P/E é selecionar empresas com:], a: [preço por ação semelhante.], b: [crescimento esperado e risco semelhantes.], c: [o mesmo número de empregados.], r: "B", e: [O P/E justificado depende de crescimento, distribuição e retorno exigido, que reflete o risco. O preço por ação da alternativa A é arbitrário, pois muda com um desdobramento. O número de empregados mede porte de modo imperfeito e não determina o múltiplo.]),
(q: [Os pares de uma empresa negociam a 9,0 vezes o EBITDA. A empresa tem EBITDA de \$ 50 milhões, dívida de \$ 120 milhões, caixa de \$ 20 milhões e 10 milhões de ações. O valor por ação pelo método dos comparáveis é mais próximo de:], a: [\$ 33,00.], b: [\$ 35,00.], c: [\$ 45,00.], r: "B", e: [EV de $9 times 50 = 450$; patrimônio de $450 - 120 + 20 = 350$; por ação, $350 / 10 = 35$. A alternativa A subtrai a dívida bruta e esquece de somar o caixa. A alternativa C divide o EV pelas ações, como se não houvesse credores.]),
(q: [Em relação ao método dos comparáveis, o método dos fundamentos projetados é mais adequado para:], a: [identificar que premissas de crescimento e risco sustentam um múltiplo.], b: [refletir o humor corrente do mercado em relação ao setor.], c: [avaliar sem estimar o retorno exigido.], r: "A", e: [O múltiplo justificado é escrito em função de $r$, $g$ e rentabilidade e deixa as premissas à vista. A alternativa B descreve os comparáveis, que partem de preços observados. A alternativa C é falsa porque o retorno exigido é um dos insumos centrais do método.]),
))
