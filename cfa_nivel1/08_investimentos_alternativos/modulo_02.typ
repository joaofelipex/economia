#import "../estilo.typ": *
== Módulo 2 --- Desempenho e retornos dos investimentos alternativos

#objetivos[
- Explicar por que medidas usadas para ações e títulos descrevem mal o desempenho de alternativos.
- Interpretar a curva J e usar em conjunto a TIR e o múltiplo do capital investido.
- Calcular o retorno de uma posição alavancada e o efeito do custo do crédito.
- Passar do retorno bruto ao líquido, com administração, performance, hurdle e marca d'água, em um ou vários períodos.
- Reconhecer os vieses de sobrevivência, de preenchimento retroativo e de seleção, além do efeito das avaliações defasadas.
]

=== 2.1 Por que a avaliação é diferente

Para uma ação listada, desempenho é preço final mais dividendos sobre o preço inicial, dia após dia. Nos alternativos, cinco fatores atrapalham essa conta simples.

+ *Momento dos fluxos de caixa.* O investidor promete capital, aporta aos poucos e recebe aos poucos. O gestor controla o calendário.
+ *Uso de dinheiro emprestado.* A alavancagem amplia ganhos e perdas e pode criar liquidações forçadas.
+ *Avaliação.* Sem mercado ativo, o valor vem de modelos e laudos, com atraso e julgamento.
+ *Taxas complexas.* Retorno bruto e líquido se afastam muito, e a diferença varia conforme a data de entrada de cada investidor.
+ *Tributação e contabilidade.* Os veículos têm regimes próprios, que tornam a comparação entre fundos menos direta.

O que se quer comparar também importa. A avaliação de um único fundo de capital privado olha para a vida inteira do investimento. A de um fundo #emph[hedge], que aceita aplicações e resgates, se aproxima da de um fundo tradicional, com retornos mensais, mas herda os problemas de alavancagem, assimetria e taxas.

=== 2.2 O ciclo do investimento e a curva J

Um fundo de capital privado ou de ativos reais atravessa três fases, que se sobrepõem em parte.

- *Compromisso de capital* (#emph[capital commitment]). O gestor procura negócios e chama os recursos. As taxas correm desde o início, sobre o capital comprometido, e ainda não há receita. O retorno é negativo.
- *Aplicação do capital* (#emph[capital deployment]). O dinheiro é usado para comprar, construir ou reestruturar. A geração de caixa é baixa e os gastos de melhoria são altos.
- *Distribuição do capital* (#emph[capital distribution]). Os ativos melhorados geram renda e são vendidos. O retorno acumulado sobe depressa.

#definicao("curva J")[
O *efeito da curva J* (#emph[J-curve effect]) é o formato do retorno ou do caixa acumulado de um fundo ao longo do tempo: negativo e decrescente nos primeiros anos, por causa de taxas e aportes, e crescente depois, quando as saídas ocorrem.
]

#fig("08_investimentos_alternativos/figuras/curva_j", [Fluxos anuais (barras) e caixa líquido acumulado (linha) de um fundo hipotético com \$85 milhões aportados e \$140 milhões distribuídos.]) <fig-j>

No fundo da @fig-j, o ponto mais fundo ocorre no ano 4, com \$85 milhões negativos, e o dinheiro só é recuperado durante o ano 8. Duas consequências decorrem daí. A TIR medida nos primeiros anos não diz quase nada sobre a qualidade do gestor. E quem precisa vender a participação na metade do caminho realiza a parte ruim da curva.

=== 2.3 TIR e múltiplo do capital

Como o gestor de capital privado controla quando chama e quando devolve o dinheiro, a medida habitual é a taxa interna de retorno (#emph[internal rate of return], IRR), que pondera pelo dinheiro e pelo tempo. Ela é a taxa que zera o valor presente dos fluxos:

$ sum_(t=0)^N "CF"_t / (1 + "IRR")^t = 0 $

O segundo número é o múltiplo do capital investido (#emph[multiple on invested capital], MOIC, ou #emph[money multiple]):

$ "MOIC" = ("valor realizado" + "valor remanescente não realizado") / "capital total investido" $

O múltiplo é fácil de calcular e difícil de manipular pelo calendário, mas ignora o tempo: 2,0 vezes em três anos e 2,0 vezes em doze anos são negócios muito diferentes. A TIR considera o tempo, mas supõe que cada distribuição possa ser reaplicada à própria TIR e pode ser inflada por saídas rápidas e pequenas. Por isso as duas se leem juntas.

#exemplo("rápido ou grande")[
O fundo Sabiá aporta \$40, \$35 e \$10 milhões nos anos 0, 1 e 2, e distribui \$20, \$45 e \$60 milhões nos anos 3, 4 e 5. O fundo Colibri aporta \$85 milhões no ano 0 e distribui \$110 milhões no ano 1.

*Sabiá.* MOIC: 125 / 85 = 1,47. A TIR resolve

$ -40 - 35/(1+r) - 10/(1+r)^2 + 20/(1+r)^3 + 45/(1+r)^4 + 60/(1+r)^5 = 0 quad => quad r = "11,1%" $

*Colibri.* MOIC: 110 / 85 = 1,29. TIR: 1,2941 − 1 = 29,4%.

O Colibri tem a TIR maior e gerou menos riqueza: \$25 milhões contra \$40 milhões. Só seria superior se o investidor conseguisse reaplicar os \$110 milhões a taxas altas pelos quatro anos seguintes.
]

#calculadora[
Para o Sabiá: `CF`, `2nd` `CLR WORK`; `40 +/- ENTER ↓`; `35 +/- ENTER ↓ ↓`; `10 +/- ENTER ↓ ↓`; `20 ENTER ↓ ↓`; `45 ENTER ↓ ↓`; `60 ENTER`; depois `IRR CPT` → 11,09.
]

O valor remanescente pode ser separado do que já virou caixa. Dividindo ambos pelo capital aportado (#emph[paid-in capital]), obtêm-se três razões muito usadas nos relatórios: DPI (#emph[distributions to paid-in]), RVPI (#emph[residual value to paid-in]) e TVPI (#emph[total value to paid-in]), com $"TVPI" = "DPI" + "RVPI"$. Um fundo com 80 aportados, 52 distribuídos e 48 de valor contábil tem DPI de 0,65, RVPI de 0,60 e TVPI de 1,25. O DPI é dinheiro no bolso; o RVPI é opinião de avaliador.

#exemplo("a linha de crédito que melhora a TIR e piora o resultado")[
Um negócio custa \$100 milhões hoje e será vendido por \$140 milhões no ano 3. Se os LPs aportam no ano 0, o MOIC é 1,40 e a TIR é $"1,4"^(1\/3) - 1 = "11,9%"$.

O gestor prefere tomar o dinheiro em uma linha de crédito do fundo (#emph[subscription line]) por dois anos, com juros simples de 5% ao ano, e chamar os LPs só no ano 2: \$110 milhões. Agora os LPs aportam 110 e recebem 140 um ano depois. MOIC de 1,27 e TIR de 27,3%. A TIR mais que dobrou, embora os LPs tenham ganhado \$10 milhões a menos. Se a performance depende de um hurdle medido em TIR, o gestor pode receber mais por isso.
]

=== 2.4 Alavancagem

Fundos #emph[hedge] tomam emprestado de corretoras principais (#emph[prime brokers]) ou usam derivativos; fundos imobiliários e de aquisição usam dívida garantida pelos ativos. Seja $V_c$ o capital próprio, $V_b$ o valor emprestado, $r$ o retorno da carteira e $r_b$ o custo do crédito. O ganho total é $r (V_c + V_b) - r_b V_b$. Dividindo por $V_c$:

$ r_L = r + V_b / V_c (r - r_b) $

A segunda parcela é a chave. Ela só ajuda quando o ativo rende mais do que custa o crédito, e o que decide o sinal é a comparação de $r$ com $r_b$, não com zero.

#exemplo("alavancagem nos dois sentidos")[
Capital próprio de \$80 milhões, dívida de \$40 milhões a 5%. A razão $V_b \/ V_c$ é 0,5.

#table(columns: (1fr, 1.7fr, 1fr),
  table.header([Retorno do ativo], [Conta], [Retorno alavancado]),
  [9%], [9% + 0,5 × (9% − 5%)], [11,0%],
  [2%], [2% + 0,5 × (2% − 5%)], [0,5%],
  [−6%], [−6% + 0,5 × (−6% − 5%)], [−11,5%],
)

Na segunda linha o ativo rendeu mais que zero e a alavancagem ainda assim atrapalhou.
]

O risco não está só na média. O credor pode exigir mais garantia (#emph[margin call]) ou reduzir a linha depois de perdas, e o fundo vende ativos no pior momento, derrubando ainda mais os preços. Resgates de cotistas agravam o mecanismo: o gestor vende primeiro o que é líquido e quem fica passa a deter uma carteira mais concentrada e menos líquida. É por isso que os contratos limitam saídas (Módulo 6).

#atencao[A razão da fórmula é *dívida sobre capital próprio*. Uma questão que informa "50% da carteira financiada com dívida" dá $V_b \/ V_c = 1$, e não 0,5.]

=== 2.5 Avaliação, valor justo e retornos suavizados

As normas contábeis classificam o valor justo (#emph[fair value]) em três níveis conforme os insumos.

#table(columns: (0.6fr, 1.8fr, 1.6fr),
  table.header([Nível], [Insumo], [Exemplo em alternativos]),
  [1], [Preço cotado em mercado ativo para o ativo idêntico], [Ações listadas de um fundo #emph[long/short]],
  [2], [Dados observáveis que não são a cotação direta], [Derivativos de balcão avaliados por curvas de mercado],
  [3], [Dados não observáveis: projeções e modelos], [Empresa fechada, imóvel, fazenda],
)

Capital privado, imóveis e recursos naturais estão em geral no nível 3. O avaliador se apoia em transações passadas e ajusta aos poucos, de modo que a série de valores fica *suavizada* (#emph[smoothed]) e *defasada* (#emph[stale]). Três distorções aparecem juntas: a volatilidade é subestimada, a correlação com mercados líquidos também, e o índice de Sharpe é superestimado.

#exemplo("quanto a suavização esconde")[
Suponha que o laudo de cada ano incorpore só metade da variação verdadeira e repita metade da variação publicada no ano anterior: $R_t = "0,5" r_t + "0,5" R_(t-1)$. Se os retornos verdadeiros são independentes no tempo, a volatilidade publicada é

$ sigma_R = sigma sqrt("0,5" / (2 - "0,5")) = "0,577" sigma $

Com volatilidade verdadeira de 18%, a publicada é de 10,4%. Se o retorno médio excede a taxa livre de risco em 6%, o índice de Sharpe passa de 6 / 18 = 0,33 para 6 / 10,4 = 0,58, sem que nada tenha melhorado no ativo.
]

Mesmo sem suavização, o índice de Sharpe supõe que o desvio-padrão resume o risco. Várias estratégias alternativas têm assimetria negativa e caudas pesadas: ganham pouco muitas vezes e perdem muito de vez em quando. Medidas voltadas para a queda ajudam, como o índice de Sortino, que troca o desvio-padrão pelo desvio dos retornos abaixo de um alvo, e a perda máxima do pico ao vale (#emph[maximum drawdown]), usada no índice de Calmar.

=== 2.6 Do retorno bruto ao líquido

A conta tem sempre a mesma ordem. O erro vem de não ler o contrato.

+ Calcule o valor no fim do período antes de taxas.
+ Calcule a administração sobre a base indicada: valor inicial, valor final ou capital comprometido.
+ Verifique se a performance é calculada *líquida da administração* (#emph[net of management fees]) ou de forma *independente*.
+ Subtraia do ganho o hurdle rígido, se houver, e compare com a marca d'água.
+ Se a base de performance for negativa, a performance é zero.
+ Retorno líquido = (valor final − taxas) / valor inicial − 1.

Com administração $m$ sobre o valor final $V_1$, performance $p$ e hurdle rígido $r_h$ sobre o valor inicial $V_0$, no caso líquido da administração:

$ "Performance" = max[0, p (V_1 - V_0 (1 + r_h) - m V_1)] $

#exemplo("um fundo hedge em três anos")[
O fundo Carcará começa com \$150 milhões. Cobra 2% sobre o valor de fim de ano e 20% sobre o ganho líquido da administração, com marca d'água. Retornos brutos: +18%, −8% e +22%. Valores em \$ milhões.

*Ano 1.* Valor bruto: 150 × 1,18 = 177,00. Administração: 3,54. Performance: 20% × (177,00 − 150,00 − 3,54) = 4,69. Valor final: 168,77. Retorno líquido: 12,51%. A marca passa a ser 168,77.

*Ano 2.* Valor bruto: 168,77 × 0,92 = 155,27. Administração: 3,11. Performance: zero. Valor final: 152,16. Retorno líquido: −9,84%.

*Ano 3.* Valor bruto: 152,16 × 1,22 = 185,64. Administração: 3,71. Performance: 20% × (185,64 − 168,77 − 3,71) = 2,63. Valor final: 179,29. Retorno líquido: 17,83%.

O retorno médio geométrico bruto é $("1,18" times "0,92" times "1,22")^(1\/3) - 1 = "9,82%"$ e o líquido, $("179,29" \/ 150)^(1\/3) - 1 = "6,13%"$. As taxas levaram 3,7 pontos percentuais por ano.
]

#exemplo("líquida ou independente da administração")[
Volte ao ano 1 do Carcará. Se a performance fosse independente da administração, seria 20% × 27,00 = 5,40. As taxas somariam 8,94, o valor final seria 168,06 e o retorno líquido, 12,04%, contra 12,51%. A diferença é 20% × 3,54 = \$0,71 milhão: no segundo formato, o cotista paga performance sobre dinheiro que já foi entregue ao gestor.
]

==== O retorno depende de quem pergunta

Em um fundo que recebe aplicações ao longo do tempo, cada cotista tem sua marca d'água e, portanto, seu retorno líquido.

#exemplo("dois cotistas no mesmo fundo")[
A cota valia \$100 quando Marina entrou e \$80 quando Tomás entrou, meses depois. No fim do ano a cota vale \$105 antes da performance de 20%. Não há outras taxas.

- Marina: ganho de 5, performance de 1, valor líquido de 104. Retorno: 4,0%.
- Tomás: ganho de 25, performance de 5, valor líquido de 100. Retorno: 25,0%.

A taxa sobre o valor da cota foi de 1% para uma e quase 5% para outro. O retorno publicado pelo fundo não é o de nenhum dos dois.
]

=== 2.7 Vieses nos índices

Os índices de fundos #emph[hedge] e de capital privado dependem de gestores que informam seus resultados por vontade própria. O investidor que compara um fundo com o índice, ou o índice com a bolsa, precisa saber para que lado o erro vai.

- *Viés de sobrevivência* (#emph[survivorship bias]). Fundos que fecham saem da base e levam seus resultados ruins. A média dos sobreviventes superestima o retorno e subestima o risco.
- *Viés de preenchimento retroativo* (#emph[backfill bias]). Quando um fundo entra na base, seu histórico anterior é incluído. Como só entra quem tem bom passado, o histórico adicionado é melhor que o típico.
- *Viés de seleção* (#emph[selection bias]). A participação voluntária faz com que a base não represente o universo. Gestores excelentes já fechados para captação podem não informar nada, o que age no sentido contrário, mas o efeito dominante atribuído ao conjunto dos vieses é de superestimação.

#exemplo("o tamanho do viés de sobrevivência")[
De dez fundos lançados no mesmo ano, oito continuam ativos com retorno médio de 9% e dois fecharam com média de −14%. O índice publica 9%. A média de todos é (8 × 9% + 2 × −14%) / 10 = 4,4%. O índice exagera o retorno em 4,6 pontos percentuais.
]

Para comparar fundos de capital privado, convém ainda respeitar o ano de início, a safra (#emph[vintage year]). Um fundo iniciado antes de uma recessão, com preços altos, enfrenta condições diferentes das de um fundo iniciado logo depois dela. A comparação justa é com fundos da mesma safra e da mesma estratégia.

#prova[
- Enunciados numéricos dizem "calculated net of management fees" ou "calculated independently". Sublinhe essa frase antes de calcular.
- TIR e MOIC podem ordenar dois fundos de formas opostas. A resposta explica o porquê: velocidade contra tamanho do ganho.
- Avaliação por laudo: volatilidade e correlação *para baixo*, Sharpe e diversificação aparente *para cima*.
- Sobrevivência e preenchimento retroativo: retorno dos índices *para cima*.
- Curva J negativa nos primeiros anos é normal e não indica, por si só, gestor ruim.
]

#resumo[
- Tempo dos fluxos, alavancagem, avaliação, taxas e tributação separam a avaliação dos alternativos da dos ativos tradicionais.
- A curva J reflete taxas e aportes antes das saídas.
- A TIR pondera pelo tempo e pode ser inflada por prazos curtos e linhas de crédito; o MOIC ignora o tempo. Use ambos.
- $r_L = r + (V_b \/ V_c)(r - r_b)$: a dívida só ajuda quando o ativo rende mais do que ela custa.
- Ativos de nível 3 têm preços suavizados, que escondem volatilidade e correlação.
- Para o retorno líquido: base da administração, performance líquida ou independente, hurdle, marca d'água.
- Cada cotista tem seu próprio retorno líquido, conforme a data de entrada.
- Vieses de sobrevivência e de preenchimento retroativo inflam os índices.
- Fundos de capital privado se comparam com os da mesma safra.
]

#questoes((
  (q: [Nos três primeiros anos, um fundo de #emph[private equity] apresenta retorno negativo. A explicação mais provável é:],
   a: [taxas e gastos ocorreram antes que os investimentos amadurecessem.], b: [as distribuições foram feitas antes das chamadas de capital.], c: [o viés de sobrevivência reduziu os retornos informados.], r: "A",
   e: [É o efeito da curva J. B inverte a ordem natural dos fluxos. C trata de índices, não de um fundo isolado, e o viés eleva os retornos informados.]),
  (q: [O fundo X tem TIR de 32% e MOIC de 1,2. O fundo Y, com o mesmo capital investido, tem TIR de 15% e MOIC de 2,1. A interpretação mais adequada é que:],
   a: [X gerou mais lucro em dólares do que Y.], b: [Y tem erro de cálculo, pois MOIC maior exige TIR maior.], c: [X devolveu o capital mais depressa, e Y gerou mais lucro por dólar investido.], r: "C",
   e: [O MOIC mede o tamanho do ganho e a TIR é sensível ao tempo. Com o mesmo capital, o lucro de Y (1,1 por dólar) supera o de X (0,2), o que elimina A. B ignora que o prazo pode inverter a ordem.]),
  (q: [Um fundo tem \$100 milhões de capital próprio e toma \$50 milhões emprestados a 4% ao ano. A carteira rende 7%. O retorno sobre o capital próprio é:],
   a: [5,5%.], b: [8,5%.], c: [10,5%.], r: "B",
   e: [7% + 0,5 × (7% − 4%) = 8,5%. A subtrai o efeito em vez de somar. C multiplica 7% por 1,5 e esquece o custo da dívida.]),
  (q: [Um fundo de \$100 milhões rende 16% antes de taxas. A administração é de 1,5% sobre o valor de fim de ano e a performance, de 20% sobre o ganho líquido da administração. O retorno líquido é mais próximo de:],
   a: [11,1%.], b: [11,4%.], c: [12,8%.], r: "B",
   e: [Administração: 1,5% × 116 = 1,74. Performance: 20% × (16 − 1,74) = 2,85. Líquido: 16 − 1,74 − 2,85 = 11,41%. A calcula a performance de forma independente (3,20). C esquece a administração.]),
  (q: [Um fundo começa o ano com \$200 milhões e termina com \$230 milhões antes de taxas. A administração é de 2% sobre o valor inicial. A performance é de 20% sobre o ganho líquido da administração que exceda um hurdle rígido de 5%. O retorno líquido é:],
   a: [10,4%.], b: [11,0%.], c: [11,4%.], r: "C",
   e: [Administração: 4. Performance: 20% × (30 − 4 − 10) = 3,2. Líquido: (30 − 7,2) / 200 = 11,4%. A ignora o hurdle: 20% × 26 = 5,2. B não deduz a administração da base: 20% × 20 = 4,0.]),
  (q: [De 20 fundos lançados, 15 permanecem na base com retorno médio de 10% e 5 fecharam com média de −6%. O retorno médio de todos os fundos lançados é:],
   a: [2,0%.], b: [6,0%.], c: [10,0%.], r: "B",
   e: [(15 × 10% + 5 × −6%) / 20 = 6,0%. A faz a média simples dos dois grupos sem ponderar. C é o número com viés de sobrevivência, que ignora os encerrados.]),
  (q: [Um provedor inclui em seu índice um fundo recém-cadastrado e acrescenta os quatro anos de resultados que o gestor forneceu. Essa prática introduz:],
   a: [viés de preenchimento retroativo.], b: [viés de sobrevivência.], c: [suavização dos retornos.], r: "A",
   e: [Acrescentar histórico anterior ao cadastro é o #emph[backfill bias]. A sobrevivência trata da retirada dos que fecharam. A suavização vem de avaliações defasadas, não da entrada de fundos.]),
  (q: [Em um fundo cujos ativos são avaliados por laudos anuais, o uso dos retornos publicados mais provavelmente leva a:],
   a: [superestimar a volatilidade e o índice de Sharpe.], b: [subestimar a volatilidade e o índice de Sharpe.], c: [subestimar a volatilidade e superestimar o índice de Sharpe.], r: "C",
   e: [O laudo suaviza a série e reduz o desvio-padrão medido. Como ele está no denominador, o Sharpe sobe. A e B não respeitam essa relação inversa.]),
  (q: [A participação de um fundo em uma empresa fechada, avaliada por fluxo de caixa projetado pela administração, é mais provavelmente classificada como valor justo de:],
   a: [nível 3.], b: [nível 2.], c: [nível 1.], r: "A",
   e: [As projeções internas são insumos não observáveis. O nível 2 exige dados observáveis de mercado e o nível 1, cotação do próprio ativo em mercado ativo.]),
))
