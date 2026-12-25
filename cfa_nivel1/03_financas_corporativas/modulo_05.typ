#import "../estilo.typ": *
== Módulo 5 --- Investimentos de capital e alocação de capital

#objetivos[
  - Classificar os investimentos conforme mantenham, regularizem, ampliem ou diversifiquem o negócio.
  - Montar os fluxos de caixa incrementais de um projeto, sem custos irrecuperáveis e com os efeitos indiretos.
  - Calcular valor presente líquido, taxa interna de retorno e retorno sobre o capital investido e dizer o que cada medida responde.
  - Resolver conflitos de ordenação e reconhecer projetos com mais de uma taxa interna de retorno.
  - Identificar erros de análise e vieses que desviam a alocação de capital.
  - Avaliar como opções reais modificam o valor de um projeto.
]

=== 5.1 Quatro tipos de investimento

Um *investimento de capital* (#emph[capital investment] ou #emph[capital expenditure], capex) é um gasto cujos benefícios se estendem por mais de um ano. O conjunto dessas escolhas determina o retorno futuro da empresa mais do que qualquer outra decisão da administração. Separar os projetos por finalidade ajuda a saber quanto escrutínio cada um requer.

#table(
  columns: (1.35fr, 2fr, 1.6fr),
  table.header([Tipo], [Finalidade], [O que o analista observa]),
  [Continuidade (#emph[going concern])], [Repor e modernizar ativos para manter a operação e a eficiência], [Compare com a depreciação: gasto muito menor por anos sugere ativos envelhecidos],
  [Regulatórios e de conformidade (#emph[regulatory, compliance])], [Cumprir exigências legais, ambientais e de segurança], [Pode não gerar receita\; a alternativa é parar ou pagar multa],
  [Expansão do negócio existente (#emph[expansion])], [Aumentar capacidade, produtos ou mercados conhecidos], [Incerteza maior\; exige estudo de demanda e caixa incremental],
  [Novas linhas e outros (#emph[new lines of business])], [Entrar em atividades diferentes, adquirir empresas, pesquisar], [Risco mais alto\; pode exigir taxa de desconto própria],
)

Projetos dos dois primeiros tipos preservam o que existe. Os dois últimos buscam crescimento. Uma empresa cujo capex se limita à continuidade pode estar em um setor maduro, sem oportunidades, e nesse caso devolver caixa aos acionistas é a alocação correta.

=== 5.2 O processo de alocação

A *alocação de capital* (#emph[capital allocation]) é o processo pelo qual a administração decide onde aplicar recursos. Tem quatro etapas:

+ *Geração de ideias*: propostas surgem de todos os níveis e também de fora, de clientes e fornecedores.
+ *Análise do investimento*: previsão de fluxos de caixa, com valor, data e risco, e cálculo de rentabilidade.
+ *Planejamento e priorização*: escolha do conjunto de projetos compatível com a estratégia e com os recursos. Um projeto bom isoladamente pode perder a vez se concorrer pelo mesmo pessoal ou pelo mesmo caixa.
+ *Acompanhamento e revisão posterior* (#emph[post-investment review]): comparação entre o realizado e o previsto. Ela revela otimismo sistemático, corrige projetos em andamento e melhora as previsões seguintes.

Quando existem mais projetos bons do que dinheiro, há *racionamento de capital* (#emph[capital rationing]). O critério passa a ser escolher a combinação de maior valor presente líquido total dentro do orçamento.

=== 5.3 Que fluxos entram na conta

Antes das fórmulas, os princípios. A maior parte dos erros está nos números que entram, e não no método de desconto.

- *Use caixa, não lucro contábil*. O que interessa é o momento em que o dinheiro entra e sai. A depreciação não é saída de caixa, mas reduz o imposto.
- *Use fluxos incrementais* (#emph[incremental cash flows]): a diferença entre a empresa com o projeto e sem ele.
- *Ignore custos irrecuperáveis* (#emph[sunk costs]): o que já foi gasto não muda com a decisão.
- *Inclua custos de oportunidade* (#emph[opportunity costs]): o que se deixa de ganhar ao usar no projeto um recurso que já se possui.
- *Inclua externalidades* (#emph[externalities]): efeitos sobre outras partes da empresa. O caso negativo mais comum é a *canibalização* (#emph[cannibalization]), quando o novo produto rouba vendas do antigo.
- *Considere os impostos*: todos os fluxos são medidos depois deles.
- *Não desconte duas vezes o financiamento*: juros e dividendos ficam fora dos fluxos, porque já estão na taxa de desconto.
- *Trate a inflação com coerência*: fluxos nominais com taxa nominal, fluxos reais com taxa real.

#exemplo("os fluxos de uma nova linha")[
  A Jatobá Bebidas avalia uma linha de sucos. Já gastou \$~90 mil em pesquisa de mercado. O equipamento custa \$~800 mil, com depreciação linear até zero em quatro anos. O projeto ocupará um terreno que hoje poderia ser vendido por \$~120 mil líquidos de imposto e que valerá o mesmo no fim. O capital de giro adicional é de \$~50 mil, recuperado no fim. A receita anual será de \$~900 mil, os custos em dinheiro, de \$~500 mil, e a linha antiga perderá \$~40 mil por ano de margem. O imposto é de 25%, e a taxa de desconto, de 10%.

  *Data 0.* $-800 - 120 - 50 = -970$. A pesquisa não entra, pois é custo irrecuperável. O terreno entra, como custo de oportunidade.

  *Anos 1 a 4.* Depreciação: $800\/4 = 200$. Lucro operacional incremental: $900 - 500 - 40 - 200 = 160$. Depois do imposto: $160 times "0,75" = 120$. Somada de volta a depreciação: $120 + 200 = 320$.

  *Fim do ano 4.* Além dos 320, voltam o giro (50) e o terreno (120): total de 490.

  $ "NPV" = -970 + 320 / "1,10" + 320 / "1,10"^2 + 320 / "1,10"^3 + 490 / "1,10"^4 = "160,5" $
  O projeto cria cerca de \$~160,5 mil. Quem incluísse a pesquisa acharia \$~70,5 mil, um número errado que ainda leva à decisão certa. Em outro projeto, o mesmo erro poderia inverter a decisão.
]

=== 5.4 Valor presente líquido

#definicao("valor presente líquido")[
  O *valor presente líquido* (#emph[net present value], NPV) é a soma dos valores presentes de todos os fluxos de caixa do projeto, inclusive o investimento, descontados pela taxa de retorno exigida para aquele risco:
  $ "NPV" = sum_(t=0)^N "CF"_t / (1 + r)^t $
  Regra: aceitar se $"NPV" > 0$. Entre projetos mutuamente excludentes, escolher o de maior NPV.
]

O NPV mede, em dinheiro de hoje, o que o projeto acrescenta ao valor da empresa depois de remunerar todos os que forneceram capital. Um NPV igual a zero não é um projeto sem lucro, mas um projeto que rende exatamente o que o capital exige. Se o mercado já esperava bons projetos, contudo, o anúncio de um deles pode não alterar o preço da ação, que reflete expectativas.

#exemplo("NPV e IRR do mesmo projeto")[
  Investimento de \$~500 mil e entradas de 150, 180, 200 e 160 nos quatro anos seguintes. A taxa exigida é de 10%.

  $ "NPV" = -500 + 150 / "1,10" + 180 / "1,10"^2 + 200 / "1,10"^3 + 160 / "1,10"^4 $
  $ = -500 + "136,36" + "148,76" + "150,26" + "109,28" = "44,67" $

  A taxa que zera essa soma é 13,98%. Como supera 10%, a decisão é a mesma: aceitar.
]

#calculadora[
  `CF`, `2nd CLR WORK`. CF0 = −500 `ENTER ↓`\; C01 = 150 `ENTER ↓ ↓`\; C02 = 180 `ENTER ↓ ↓`\; C03 = 200 `ENTER ↓ ↓`\; C04 = 160 `ENTER`. Depois `NPV`, I = 10 `ENTER ↓ CPT` mostra 44,67. `IRR CPT` mostra 13,98. O campo F01, pulado com a segunda seta, é a frequência: use-o para fluxos iguais consecutivos.
]

=== 5.5 Taxa interna de retorno

#definicao("taxa interna de retorno")[
  A *taxa interna de retorno* (#emph[internal rate of return], IRR) é a taxa de desconto que torna o NPV igual a zero:
  $ sum_(t=0)^N "CF"_t / (1 + "IRR")^t = 0 $
  Regra: aceitar se a IRR superar a *taxa mínima* (#emph[hurdle rate]), que em geral é o custo de capital ajustado ao risco do projeto.
]

Para um projeto convencional, isto é, com uma saída inicial seguida apenas de entradas, e avaliado isoladamente, NPV e IRR levam à mesma decisão. A IRR é popular porque resume o projeto em uma taxa, fácil de comparar com o custo de capital. Suas limitações aparecem em duas situações.

==== Conflito de ordenação

Projetos mutuamente excludentes podem ser ordenados de modo diferente pelos dois critérios, por diferença de escala ou de distribuição dos fluxos no tempo.

#exemplo("fluxo cedo ou fluxo tarde")[
  Os projetos C (caixa cedo) e T (caixa tarde) custam \$~200 cada. C paga 150 e 100; T paga 20 e 250. O custo de capital é de 8%.

  #table(
    columns: (1.4fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    table.header([Projeto], [Ano 0], [Ano 1], [Ano 2], [NPV a 8%], [IRR]),
    [C], [−200], [150], [100], [24,6], [17,5%],
    [T], [−200], [20], [250], [32,9], [16,9%],
    [T − C], [0], [−130], [150], [8,2], [15,4%],
  )
  A IRR prefere C, e o NPV prefere T. A linha T − C resolve a dúvida: trocar C por T é abrir mão de 130 no ano 1 para receber 150 no ano 2, um rendimento de 15,4%, maior do que os 8% exigidos. Logo, T. Se o custo de capital fosse superior a 15,4%, a *taxa de cruzamento* (#emph[crossover rate]), C teria NPV maior, e o conflito desapareceria.
]

#fig("03_financas_corporativas/figuras/m05_perfil", [À esquerda, perfis de NPV de dois projetos que se cruzam em 15,4%. À direita, um projeto com duas taxas internas de retorno.])

O conflito de escala é mais fácil de ver. Um projeto que transforma \$~100 em \$~130 em um ano tem IRR de 30%; outro, que transforma \$~1.000 em \$~1.180, tem 18%. A 10%, os NPVs são de \$~18,2 e \$~72,7. Se só um pode ser feito, o segundo enriquece mais os acionistas.

#proposicao("em caso de conflito, vale o NPV")[
  O NPV mede diretamente o acréscimo de riqueza e supõe reinvestimento dos fluxos à taxa de custo de oportunidade. A IRR ordena taxas, sem ver o tamanho do projeto, e a sua comparação entre projetos equivale a supor reinvestimento à própria IRR, hipótese pouco realista quando ela é alta.
]

==== IRR múltipla ou inexistente

Se os fluxos mudam de sinal mais de uma vez, a equação pode ter mais de uma solução, ou nenhuma. Isso ocorre em minas que exigem recuperação ambiental no fim ou em projetos com grande reforma no meio.

Considere −100, +250 e −154. Fazendo $x = 1 + "IRR"$, temos $100 x^2 - 250 x + 154 = 0$, com raízes 1,10 e 1,40. As duas IRRs, 10% e 40%, são corretas e nenhuma serve para decidir. O NPV a 20% é $-100 + "208,33" - "106,94" = "1,39"$, positivo, e o projeto é aceitável. Já a 5% o NPV é −1,59, e deve ser recusado, embora 5% seja inferior às duas taxas. O número de mudanças de sinal é o limite máximo de soluções positivas para $x$.

=== 5.6 Retorno sobre o capital investido

O investidor externo raramente conhece os fluxos de cada projeto. Para julgar o conjunto, usa o *retorno sobre o capital investido* (#emph[return on invested capital], ROIC):

$ "ROIC" = ("EBIT" times (1 - t)) / "Capital investido médio" $

O numerador é o lucro operacional depois de impostos, antes de juros, porque remunera credores e acionistas em conjunto. O *capital investido* (#emph[invested capital]) é a soma de dívida e patrimônio líquido, ou, pelo outro lado do balanço, os ativos operacionais menos os passivos operacionais. Usa-se a média entre início e fim do período, porque o lucro foi gerado ao longo dele. Se o ROIC supera o custo de capital, a empresa cria valor sobre o que já investiu.

#exemplo("ROIC e criação de valor")[
  A Peroba Papéis tem EBIT de \$~240 milhões, imposto de 25% e receita de \$~2.000 milhões. O capital investido era de \$~1.400 milhões no início do ano e de \$~1.600 milhões no fim. O custo de capital é de 9%.

  $ "ROIC" = (240 times "0,75") / (("1.400" + "1.600")\/2) = 180 / "1.500" = "12,0%" $
  O excedente é $"12,0%" - "9,0%" = "3,0%"$ sobre 1.500, ou \$~45 milhões no ano. O índice se decompõe em margem e giro: $180\/"2.000" = "9,0%"$ de margem operacional líquida vezes $"2.000"\/"1.500" = "1,33"$ de giro do capital. Uma empresa pode chegar aos mesmos 12% com margem pequena e giro alto, ou o contrário.
]

#table(
  columns: (1fr, 1.4fr, 1.4fr, 1.5fr),
  table.header([], [NPV], [IRR], [ROIC]),
  [Responde a], [Quanto valor o projeto cria?], [Que taxa o projeto rende?], [Quanto rende o capital já aplicado?],
  [Unidade], [Dinheiro], [Percentual], [Percentual],
  [Base], [Caixa previsto], [Caixa previsto], [Lucro contábil realizado],
  [Alcance], [Projeto], [Projeto], [Empresa ou divisão],
  [Limitação], [Depende da taxa e das previsões], [Ignora escala\; pode ser múltipla], [Sensível à contabilidade e à idade dos ativos\; mistura projetos],
)

O ROIC olha para trás e agrega todos os projetos. Uma empresa pode exibir ROIC alto e estar aprovando projetos ruins, que ainda aparecem pouco na média. Também sobe artificialmente quando os ativos estão muito depreciados. O que indica a qualidade do capital novo é o retorno incremental: variação do lucro operacional líquido dividida pela variação do capital investido.

=== 5.7 Armadilhas da alocação

Os desvios dividem-se em erros de cálculo ou raciocínio, os *erros cognitivos* (#emph[cognitive errors]), e *vieses de comportamento* (#emph[behavioral biases]).

#table(
  columns: (1.4fr, 2.6fr),
  table.header([Erro cognitivo], [Em que consiste]),
  [Previsões internas defeituosas], [Custos subestimados, vendas otimistas, despesas gerais mal alocadas, reação dos concorrentes esquecida],
  [Tratar o caixa interno como gratuito], [Capital retido tem o custo de oportunidade do acionista, igual ao de ações novas salvo pelas despesas de emissão\; projetos financiados com lucro retido precisam render o mesmo],
  [Inflação inconsistente], [Descontar fluxos reais com taxa nominal subestima o NPV\; fluxos nominais com taxa real o superestimam],
)

#table(
  columns: (1.4fr, 2.6fr),
  table.header([Viés de comportamento], [Em que consiste]),
  [Inércia (#emph[inertia])], [O orçamento do ano é o do ano anterior com pequeno ajuste, qualquer que seja o retorno das divisões],
  [Projeto de estimação (#emph[pet project])], [Proposta de um executivo influente recebe exame mais brando],
  [Foco em lucro por ação ou ROE], [Recusam-se bons projetos porque reduzem o indicador no curto prazo, ou aceitam-se maus porque o elevam],
  [Não considerar alternativas], [Avalia-se uma única opção, em um único cenário, sem perguntar o que mais poderia ser feito],
)

#exemplo("a inflação no lugar errado")[
  Um projeto custa \$~185 e gera \$~100 por ano, em poder de compra de hoje, durante dois anos. A taxa nominal exigida é de 10,24%, e a inflação, de 6%.

  Taxa real: $"1,1024"\/"1,06" - 1 = "4%"$. NPV correto: $-185 + 100\/"1,04" + 100\/"1,04"^2 = "3,61"$. Com a taxa nominal aplicada aos fluxos reais: $-185 + 100\/"1,1024" + 100\/"1,1024"^2 = -"12,00"$. O erro leva a rejeitar um projeto que cria valor. Corrigir os fluxos pela inflação (106,00 e 112,36) e descontar a 10,24% devolve os mesmos 3,61.
]

#atencao[
  Três confusões recorrentes. (1) O NPV já remunera o capital: não subtraia juros dos fluxos. (2) A taxa de desconto é a do risco #emph[do projeto], e não a média da empresa, quando os riscos são diferentes. (3) IRR maior não significa projeto melhor se ele exclui outro de maior NPV.
]

=== 5.8 Opções reais

O NPV tradicional supõe que a administração decide hoje e assiste ao resultado. Na prática, ela aprende e ajusta. Uma *opção real* (#emph[real option]) é o direito, sem a obrigação, de tomar uma decisão futura sobre um ativo real. Como toda opção, só será exercida se for vantajosa, e por isso não pode ter valor negativo.

- *Opção de momento* (#emph[timing option]): adiar o investimento até que haja mais informação.
- *Opções de tamanho* (#emph[sizing options]): a de *abandono* (#emph[abandonment option]) permite encerrar o projeto e recuperar parte do valor, e a de *expansão* ou crescimento (#emph[growth option]) permite ampliá-lo se der certo.
- *Opções de flexibilidade* (#emph[flexibility options]): alterar preços conforme a demanda ou a produção, com horas extras, outros insumos ou outros produtos.
- *Opções fundamentais* (#emph[fundamental options]): o projeto inteiro depende de um preço subjacente. Um campo de petróleo só será perfurado se a cotação compensar.

$ "NPV do projeto com opções" = "NPV sem opções" - "Custo das opções" + "Valor das opções" $

#exemplo("o valor de poder desistir")[
  Um laboratório avalia um projeto de \$~100 milhões. Após um ano saberá se a demanda é alta (50%), com caixa de 60 no ano 1 e 90 no ano 2, ou baixa (50%), com caixa de 20 e 30. A taxa é de 10%.

  *Sem flexibilidade.* Alta: $60\/"1,10" + 90\/"1,10"^2 = "128,93"$. Baixa: $20\/"1,10" + 30\/"1,10"^2 = "42,98"$. NPV: $"0,5" times "128,93" + "0,5" times "42,98" - 100 = -"14,05"$.

  *Com a opção de vender o ativo por 60 no fim do ano 1.* No cenário baixo, receber 60 supera esperar um caixa de 30 que valeria $30\/"1,10" = "27,27"$ naquela data. O valor passa a $(20 + 60)\/"1,10" = "72,73"$. NPV: $"0,5" times "128,93" + "0,5" times "72,73" - 100 = "0,83"$.

  A opção vale $"0,83" - (-"14,05") = "14,88"$ milhões e transforma um projeto recusado em aceitável. No cenário alto ela não é usada, e nada se perde.
]

Se o NPV sem opções já é positivo, a existência de flexibilidade só reforça a aceitação, e pode ser desnecessário calculá-la. O cálculo se torna decisivo quando o NPV é levemente negativo. Outra técnica é a árvore de decisão, que o exemplo usou em versão mínima.

#prova[
  Nos cálculos, leia "mutuamente excludentes" como sinal de conflito possível entre NPV e IRR: responda com o NPV. Nos fluxos, procure a despesa já feita (exclua) e o ativo que já se possui (inclua pelo valor de venda líquido). No ROIC, use lucro #emph[operacional] depois do imposto e capital #emph[médio]. Nas opções reais, a pista está no verbo: esperar, encerrar, ampliar, trocar ou depender de um preço.
]

#mercado[
  Em países com inflação e juros mais altos, como o Brasil, a coerência entre fluxos e taxas pesa mais. É comum projetar em termos reais e descontar por uma taxa real construída a partir de títulos indexados à inflação, ou projetar em reais correntes com taxa nominal. As duas rotas dão o mesmo NPV quando a inflação usada é a mesma e os impostos são tratados corretamente.
]

#resumo[
  - Os investimentos servem à continuidade, à conformidade, à expansão ou a novos negócios, em geral com risco crescente.
  - O processo vai da ideia à análise, à priorização e à revisão posterior.
  - Fluxos relevantes são incrementais, de caixa, depois de impostos, com custos de oportunidade e externalidades, sem custos irrecuperáveis nem juros.
  - NPV mede o valor criado; IRR é a taxa que o zera; em conflito, prevalece o NPV.
  - Conflitos vêm de escala ou de tempo; mudanças de sinal podem gerar várias IRRs.
  - ROIC é lucro operacional depois de impostos dividido pelo capital investido médio, e resume o passado da empresa toda.
  - Armadilhas: previsão ruim, caixa interno "gratuito", inflação trocada, inércia, projeto de estimação, foco em lucro por ação e falta de alternativas.
  - Opções reais de momento, tamanho, flexibilidade e fundamentais acrescentam valor não negativo, descontado o custo de obtê-las.
]

#questoes((
  (q: [Um projeto exige \$~600 hoje e gera \$~180, \$~220, \$~240 e \$~200 ao fim de cada um dos quatro anos seguintes. Com taxa exigida de 12%, o NPV é mais próximo de:],
   a: [\$~30,4.], b: [\$~34,0.], c: [\$~240,0.],
   r: "B", e: [−600 + 160,71 + 175,38 + 170,83 + 127,10 = 34,0. A (30,4 = 34,0/1,12) trata o investimento como fluxo do ano 1 e atrasa todos os demais em um ano, erro comum em planilhas. C soma os fluxos sem descontar.]),
  (q: [Uma empresa tem EBIT de \$~96 milhões, alíquota de 25% e capital investido de \$~540 milhões no início e \$~660 milhões no fim do ano. O ROIC é mais próximo de:],
   a: [12,0%.], b: [13,3%.], c: [16,0%.],
   r: "A", e: [96 × 0,75 = 72\; capital médio de 600\; 72/600 = 12,0%. B usa o capital inicial (72/540). C esquece o imposto (96/600).]),
  (q: [Os projetos X e Y são mutuamente excludentes. X tem NPV de \$~14 milhões e IRR de 22%\; Y tem NPV de \$~19 milhões e IRR de 16%. O custo de capital de ambos é de 9%. A empresa deve escolher:],
   a: [X, porque rende mais por unidade investida.],
   b: [ambos, porque as duas IRRs superam o custo de capital.],
   c: [Y, porque acrescenta mais valor.],
   r: "C", e: [Em conflito de ordenação entre projetos excludentes, decide o NPV. A segue a IRR, que ignora a escala. B é impossível, já que a escolha de um elimina o outro.]),
  (q: [Para uma nova fábrica, a empresa pagará \$~2.000 por máquinas, usará um terreno próprio que poderia vender por \$~300 líquidos de impostos e aumentará o capital de giro em \$~120. Já gastou \$~150 em estudos. O desembolso relevante na data zero é:],
   a: [\$~2.120.], b: [\$~2.420.], c: [\$~2.570.],
   r: "B", e: [2.000 + 300 + 120 = 2.420. A esquece o custo de oportunidade do terreno. C inclui os estudos, que são custo irrecuperável.]),
  (q: [Um projeto tem fluxos de −\$~80, +\$~210 e −\$~135. É mais provável que esse projeto:],
   a: [tenha mais de uma IRR ou nenhuma.],
   b: [tenha NPV positivo para qualquer taxa de desconto.],
   c: [não possa ser avaliado pelo NPV.],
   r: "A", e: [Há duas mudanças de sinal, o que permite até duas soluções. De fato, as IRRs são 12,5% e 50%. B é falsa: a 0% o NPV é −5. C é falsa: o NPV é calculável em qualquer taxa e é o critério adequado neste caso.]),
  (q: [Uma divisão recebe todos os anos o mesmo orçamento de capital do ano anterior, com acréscimo de 3%, embora seu retorno seja inferior ao custo de capital. A armadilha é mais bem descrita como:],
   a: [tratamento inconsistente da inflação.], b: [inércia.], c: [projeto de estimação.],
   r: "B", e: [O orçamento é ancorado no passado, sem relação com o retorno. A seria misturar fluxos e taxas em bases diferentes\; o reajuste de 3% não envolve desconto. C exigiria a influência de um executivo sobre um projeto específico.]),
  (q: [Uma mineradora obtém licença que lhe permite iniciar a extração em qualquer momento dos próximos cinco anos e decide aguardar a definição da regulação ambiental. O valor dessa espera decorre de uma opção:],
   a: [de abandono.], b: [de flexibilidade de produção.], c: [de momento.],
   r: "C", e: [Adiar o investimento para obter informação é a opção de momento (#emph[timing option]). A permite encerrar algo já iniciado. B altera insumos ou volume durante a operação.]),
  (q: [Sem considerar opções reais, um projeto tem NPV de −\$~6 milhões. Por \$~4 milhões adicionais, a empresa pode construir a fábrica de modo a permitir uma expansão, opção avaliada em \$~13 milhões. O NPV total é mais próximo de:],
   a: [−\$~10 milhões.], b: [\$~3 milhões.], c: [\$~7 milhões.],
   r: "B", e: [−6 − 4 + 13 = 3. A subtrai o custo e esquece o valor da opção. C soma o valor e esquece o custo.]),
  (q: [Um analista projeta fluxos de caixa em moeda de poder de compra constante e os desconta por uma taxa que inclui a inflação esperada, que é positiva. O NPV de um projeto convencional estará:],
   a: [subestimado.], b: [correto.], c: [superestimado.],
   r: "A", e: [A taxa nominal é maior do que a real, e aplicá-la a fluxos reais desconta demais. B exigiria bases iguais. C ocorreria com fluxos nominais e taxa real.]),
))
