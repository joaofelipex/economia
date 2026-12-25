#import "../estilo.typ": *
#set table.cell(breakable: false)
== Módulo 12 --- Introdução à modelagem de demonstrações financeiras
#objetivos[
- Construir um modelo projetado a partir das vendas, com resultado, balanço e fluxo de caixa que se conferem.
- Reconhecer cinco vieses que distorcem previsões de analistas e indicar o remédio de cada um.
- Traduzir a posição competitiva, pelas cinco forças de Porter, em hipóteses de preço e custo.
- Projetar receita e custos sob inflação ou deflação, com repasse total ou parcial.
- Justificar o horizonte explícito de previsão e as hipóteses para depois dele.
]

Modelar uma empresa é escrever, em números que se conferem, o que se acredita sobre o seu futuro. A utilidade do modelo não está em acertar o lucro até a casa decimal. Está em mostrar de que hipóteses o lucro depende e quanto ele muda quando elas falham. Continuaremos com a Ventos do Sul, do Módulo 11, agora para projetar o ano 3.

=== 12.1 A ordem do modelo

Um modelo baseado em vendas (#emph[sales-based pro forma model]) começa pela receita, porque quase todas as outras linhas variam com ela. A sequência usual é:

+ projetar a receita;
+ projetar o custo dos produtos vendidos e as despesas de vendas e administrativas;
+ estimar depreciação e amortização, a partir do plano de investimentos;
+ estimar juros, a partir da dívida, e tributos, a partir da alíquota efetiva esperada;
+ projetar o capital de giro, o imobilizado, a dívida e o patrimônio;
+ montar o fluxo de caixa e verificar se o caixa resultante fecha o balanço;
+ testar as hipóteses com sensibilidade e cenários.

==== Receita
Há três caminhos:

- *De cima para baixo* (#emph[top-down]): parte da economia ou do setor. Pode ser "crescimento relativo ao PIB", em que a receita cresce tantos pontos acima ou abaixo do PIB nominal, ou "tamanho de mercado vezes participação" (#emph[market growth and market share]).
- *De baixo para cima* (#emph[bottom-up]): parte da empresa, com volumes e preços por produto, lojas novas e maduras, capacidade ou retorno sobre o capital.
- *Híbrido* (#emph[hybrid]): combina os dois e revela contradições. É o mais usado, já que um caminho testa o outro.

Além do método, é preciso separar a receita recorrente do que não se repete e os efeitos de câmbio e de aquisições do crescimento orgânico.

==== Custos e despesas
O custo dos produtos vendidos costuma ser projetado como percentual da receita, ajustado por mudanças em insumos, mix e escala; margens de concorrentes maiores indicam até onde a da empresa pode chegar. As despesas de vendas e administrativas têm parte fixa e parte variável. Tratar tudo como percentual da receita esconde a alavancagem operacional: com custos fixos relevantes, a margem sobe quando a receita cresce.

#definicao("economias de escala")[
Queda do custo médio com o aumento do volume (#emph[economies of scale]). Um indício é a relação positiva entre receita e margem operacional, na mesma empresa ao longo do tempo ou entre empresas do setor. Se o custo vendido em relação à receita não cai com o tamanho, mas o administrativo cai, a escala está nas despesas de estrutura.
]

==== Itens não operacionais e balanço
Juros dependem do nível de dívida e da taxa. Os tributos usam a alíquota efetiva sem itens isolados (Módulo 9). O capital de giro é projetado pelos prazos em dias, e o imobilizado, pelo investimento menos a depreciação. O investimento se divide em manutenção (#emph[maintenance capex]), próximo da depreciação ajustada pela inflação, e crescimento (#emph[growth capex]).

=== 12.2 O modelo completo da Ventos do Sul

#exemplo("hipóteses do ano 3")[
- *Mercado*: 12.000 no ano 2, crescimento de 6%, para 12.720. A participação passa de 15,0% para 15,5%.
- *Custo vendido*: 59,5% da receita, ante 60,0%, por ganho de escala.
- *Despesas de vendas e administrativas*: no ano 2, 108 fixos e 15% da receita (108 + 270 = 378). A parte fixa sobe 3%.
- *Depreciação*: 5% da receita. *Investimento*: 9% da receita.
- *Juros*: 6,5% da dívida de abertura (560). *Alíquota*: 25%. *Dividendos*: 32% do lucro.
- *Prazos sobre saldos finais*: recebíveis em 50 dias da receita, estoques em 66 dias do custo e fornecedores em 50 dias do custo. *Outras contas a pagar*: 3,9% da receita.
- *Dívida*: pagamento de 80 e captação de 60, com 80 no curto e 460 no longo prazo ao fim do ano.
]

#block(breakable: false)[#table(columns: (1.8fr, 1fr, 1fr, 2.3fr), align: (left, right, right, left), table.header([Resultado], [Ano 2], [Ano 3], [Conta do ano 3]),
  [Receita], [1.800,0], [1.971,6], [12.720 × 15,5%; alta de 9,5%],
  [Custo vendido], [(1.080,0)], [(1.173,1)], [59,5% da receita],
  [Vendas e administrativas], [(378,0)], [(407,0)], [108 × 1,03 + 15% × 1.971,6],
  [Depreciação], [(90,0)], [(98,6)], [5% da receita],
  [*EBIT*], [*252,0*], [*292,9*], [Margem de 14,0% para 14,9%],
  [Juros], [(36,0)], [(36,4)], [6,5% × 560],
  [Tributos], [(54,0)], [(64,1)], [25% × 256,5],
  [*Lucro líquido*], [*162,0*], [*192,4*], [Alta de 18,8%],
)]

#block(breakable: false)[#table(columns: (1.8fr, 1fr, 1fr, 2.3fr), align: (left, right, right, left), table.header([Balanço], [Ano 2], [Ano 3], [Conta do ano 3]),
  [Caixa], [120,0], [137,4], [Vem do fluxo de caixa],
  [Contas a receber], [250,0], [270,1], [1.971,6 × 50/365],
  [Estoques], [200,0], [212,1], [1.173,1 × 66/365],
  [Imobilizado líquido], [930,0], [1.008,9], [930 + 177,4 − 98,6],
  [*Ativo total*], [*1.500,0*], [*1.628,4*], [Diferença de 0,1 por arredondamento],
  [Fornecedores], [150,0], [160,7], [1.173,1 × 50/365],
  [Outras contas a pagar], [70,0], [76,9], [3,9% × 1.971,6],
  [Dívida], [560,0], [540,0], [560 − 80 + 60],
  [Patrimônio líquido], [720,0], [850,8], [720 + 192,4 − 61,6],
  [*Passivo e patrimônio*], [*1.500,0*], [*1.628,4*], [],
)]

#block(breakable: false)[#table(columns: (2.8fr, 1fr, 2.3fr), align: (left, right, left), table.header([Fluxo de caixa do ano 3], [Valor], [Conta]),
  [Lucro líquido e depreciação], [291,0], [192,4 + 98,6],
  [Variação do capital de giro], [(14,6)], [−20,1 − 12,1 + 10,7 + 6,9],
  [*Fluxo operacional*], [*276,4*], [],
  [Investimento], [(177,4)], [9% da receita],
  [Dívida e dividendos], [(81,6)], [−20,0 − 61,6],
  [*Variação do caixa*], [*17,4*], [120,0 + 17,4 = 137,4],
)]

O caixa fecha o balanço sem ajuste manual: esse é o teste de integridade. Se a projeção resultasse em caixa negativo, a empresa precisaria de financiamento, e a dívida ou o capital passaria a ser a variável de fechamento.

*O que o modelo ensina.* A receita cresce 9,5%, o EBIT 16,2% e o lucro líquido 18,8%. A diferença vem de três fontes: o custo vendido cai 0,5 ponto da receita, a parte fixa das despesas se dilui e os juros quase não crescem. Sem o ganho de 0,5 ponto no custo, o EBIT seria 283,1. A participação de mercado pesa mais: mantida em 15%, a receita seria 1.908 e o EBIT, pelas mesmas regras, 279,9. São essas hipóteses, e não o percentual de depreciação, que merecem pesquisa.

#atencao[Existe uma circularidade possível: juros dependem da dívida e do caixa médios, que dependem do lucro, que depende dos juros. Calcular os juros sobre o saldo de abertura, como aqui, elimina o ciclo. Se o enunciado disser "dívida média", use a média.]

=== 12.3 Vieses do analista

Previsões erram por falta de informação e também pelo modo como a mente a processa. Cinco vieses aparecem com frequência.

#table(columns: (1.15fr, 1.8fr, 1.9fr), table.header([Viés], [Como se manifesta], [Remédio]),
  [Excesso de confiança (#emph[overconfidence])], [Intervalos de previsão estreitos demais; tese sem hipótese contrária], [Registrar previsões e conferir erros passados; alargar a faixa; escrever o cenário oposto],
  [Ilusão de controle (#emph[illusion of control])], [Crer que mais variáveis e mais linhas tornam o modelo mais preciso], [Manter só variáveis com poder explicativo; aceitar o que não se prevê; ouvir quem tem conhecimento único],
  [Conservadorismo (#emph[conservatism])], [Rever pouco e tarde a previsão diante de dado novo; ajuste a partir da previsão antiga], [Rever em datas fixas; perguntar qual seria a previsão feita do zero; modelo simples de atualizar],
  [Representatividade (#emph[representativeness])], [Classificar pelo parecido e ignorar a frequência-base (#emph[base-rate neglect])], [Partir da taxa histórica do grupo de comparação e só então ajustar pelo caso],
  [Confirmação (#emph[confirmation])], [Buscar dados e pessoas que apoiam a tese], [Conversar com quem tem opinião contrária; pedir a colega que ataque a tese; diversificar fontes além da administração],
)

#exemplo("um relatório e seus vieses")[
Uma analista cobre uma empresa de aplicativos. Ela prevê crescimento de 40% ao ano por oito anos, porque "a empresa lembra uma líder global no início". O modelo tem 1.400 linhas, inclusive o consumo de café por escritório. A faixa de lucro publicada tem largura de 2%. Quando a empresa perde seu maior cliente, a analista corta a previsão de 40% para 38%. Suas entrevistas foram com o diretor financeiro e com dois acionistas.

- A comparação com a líder é *representatividade*. O remédio é perguntar que fração das empresas daquele porte cresceu 40% por oito anos.
- As 1.400 linhas são *ilusão de controle*.
- A faixa de 2% é *excesso de confiança*.
- O corte tímido é *conservadorismo*, preso à previsão antiga.
- As entrevistas com quem já é favorável são *confirmação*.
]

#prova[Conservadorismo aqui não é contabilidade conservadora nem pessimismo. É a revisão insuficiente, para cima ou para baixo. E mais complexidade não reduz ilusão de controle: é o seu sintoma.]

=== 12.4 Posição competitiva, preços e custos

As cinco forças de Porter (#emph[Porter's five forces]) ajudam a justificar as margens projetadas. O interesse para o modelo é o efeito sobre preço e custo.

#table(columns: (1.4fr, 1.7fr, 1.7fr), table.header([Força], [Quando é intensa], [Efeito no modelo]),
  [Ameaça de novos entrantes], [Barreiras baixas: pouco capital, sem patentes, marca fraca], [Limita preços; margens altas não duram],
  [Ameaça de substitutos], [Alternativas boas e troca barata], [Demanda sensível a preço; teto para reajustes],
  [Poder dos clientes], [Poucos compradores grandes, produto padronizado], [Descontos, prazos maiores, recebíveis maiores],
  [Poder dos fornecedores], [Insumo sem substituto, poucos vendedores], [Custo vendido sobe e o repasse não acompanha],
  [Rivalidade], [Setor fragmentado, custos fixos altos, baixa diferenciação, crescimento lento, saída difícil], [Guerra de preços e propaganda; margens menores],
)

A análise precisa olhar adiante. Uma margem de 30% em setor com barreiras em queda não deve ser projetada estável por dez anos. Do mesmo modo, uma empresa com poder de preço pode manter margem mesmo com insumo mais caro, o que leva à próxima seção.

=== 12.5 Inflação e deflação

==== Do lado das vendas
O efeito de um aumento de custos depende de quanto do reajuste é aceito pelo cliente. Aproximadamente:

$ "crescimento da receita" = (1 + "variação do preço") times (1 + "variação do volume") - 1 $

A variação do volume depende da elasticidade-preço da demanda. Setores com demanda pouco sensível repassam mais. A estrutura do setor também conta: se todos os concorrentes sofrem o mesmo aumento, o repasse é mais fácil do que se só uma empresa importa o insumo. O momento do repasse importa: quem reajusta cedo demais perde volume, quem demora perde margem.

==== Do lado dos custos
É preciso decompor o custo por insumo. Se um insumo representa 40% do custo vendido e sobe 15%, o custo vendido sobe 6%, e não 15%. Proteções com derivativos, contratos longos, integração vertical e substituição de insumos retardam ou reduzem o choque. O analista deve verificar também se a receita e os custos estão em moedas ou países diferentes.

#exemplo("repasse parcial de custos")[
Uma empresa vende 1 milhão de unidades a \$100, com custo de \$60 por unidade e despesas fixas de \$25 milhões. O EBIT é 100 − 60 − 25 = 15 milhões. Os insumos sobem 8%, e o custo unitário vai a \$64,80. A empresa aumenta o preço em 5% e a elasticidade é −0,6, o que reduz o volume em 3%.

- Receita: 105 × 0,97 = 101,85 milhões.
- Custo: 64,80 × 0,97 = 62,86 milhões.
- Lucro bruto: 38,99 milhões, margem de 38,3%, ante 40,0%.
- EBIT: 13,99 milhões, margem de 13,7%, ante 15,0%. O EBIT cai 6,7%, embora a receita cresça 1,85%.

*E se ela repassar exatamente os \$4,80, sem perda de volume?* O lucro bruto por unidade continua em \$40 e o lucro em dinheiro não muda. A margem, porém, cai para 40/104,80 = 38,2%. Para manter a margem de 40%, o preço teria de subir os mesmos 8% do custo.
]

*Deflação.* Em setores com queda de preço, como eletrônicos, a receita só cresce se o volume sobe mais do que o preço cai: com preço −10% e volume +15%, a receita sobe 0,90 × 1,15 − 1 = 3,5%. Se o custo por unidade não cai no mesmo ritmo, a margem encolhe mesmo com mais vendas. Deflação de insumos pode ampliar a margem por um tempo, até que a concorrência force o repasse ao preço.

=== 12.6 Horizonte explícito e o que vem depois

==== Como escolher o horizonte
O horizonte de previsão explícita (#emph[explicit forecast horizon]) depende de quatro fatores:

- *Prazo do investimento*: uma carteira com giro anual de 25% mantém cada ação, em média, por 1/0,25 = 4 anos.
- *Ciclicidade do setor*: o período deve alcançar o meio do ciclo, para não projetar o pico ou o fundo para sempre.
- *Fatos da empresa*: uma aquisição ou fábrica nova pede horizonte até que os efeitos apareçam e se estabilizem.
- *Exigências do empregador ou do cliente*.

Além disso, quanto mais distante o ano, menor a qualidade da previsão detalhada. Curiosamente, alguns anos adiante podem ser mais fáceis de estimar do que o próximo trimestre, porque ruídos se compensam e a tendência aparece.

==== Depois do horizonte
Para os anos seguintes usa-se um valor terminal, por múltiplo ou por crescimento perpétuo. Três cuidados decidem a qualidade do número:

+ *Normalizar o último ano.* A base precisa ser de meio de ciclo, sem itens isolados.
+ *Questionar a extrapolação.* Crescimento e margens altos tendem a convergir para o padrão do setor e da economia, a menos que a vantagem competitiva seja durável. Também existem pontos de inflexão (#emph[inflection points]), quando mudanças de tecnologia, regulação ou economia fazem o futuro diferir do passado.
+ *Respeitar os limites.* Crescimento perpétuo acima do crescimento nominal da economia faria a empresa superar a própria economia.

$ "Valor terminal"_N = "FCF"_(N+1) / (r - g) $

#exemplo("normalizar e medir a sensibilidade")[
*Normalização.* Um fabricante de cimento teve margens EBIT de 8%, 14%, 17%, 12% e 9% em cinco anos que cobrem um ciclo, com média de 12%. No ano-base, um pico, a receita é 2.000 e a margem 17%, com EBIT de 340. O EBIT normalizado é 2.000 × 12% = 240. Usar 340 na perpetuidade inflaria o valor em cerca de 42%.

*Sensibilidade.* Com fluxo de 100 no ano seguinte, taxa de 9% e crescimento de 3%, o valor terminal é 100/0,06 = 1.667. Com crescimento de 4%, é 100/0,05 = 2.000. Um ponto a mais de crescimento eleva o valor em 20%.
]

#fig("04_analise_demonstracoes/figuras/p2_horizonte", [Crescimento da receita projetado para a Ventos do Sul: dois anos detalhados, convergência gradual e fase estável. A linha tracejada mostra a extrapolação simples do ano 3.])

#mercado[No Brasil, a inflação faz diferença entre projeções nominais e reais maior que em economias estáveis. Mantenha coerência: fluxo nominal com taxa nominal, fluxo real com taxa real. Contratos de energia, concessões e aluguéis costumam ter reajuste por índice de preços, o que torna o repasse uma cláusula, e não uma hipótese. Isso não é cobrado na prova.]

#resumo[
- A ordem é receita, custos, juros e tributos, balanço, fluxo de caixa e teste de fechamento.
- Receita: de cima para baixo, de baixo para cima ou híbrida, que confronta as duas.
- Separe custos fixos e variáveis para captar a alavancagem operacional.
- Vieses: excesso de confiança, ilusão de controle, conservadorismo, representatividade e confirmação, cada um com seu remédio.
- As cinco forças traduzem competição em preço, custo e duração da margem.
- Repasse integral em dinheiro preserva o lucro e reduz a margem percentual.
- Na deflação, a receita só cresce se o volume compensar a queda do preço.
- Horizonte: prazo do investimento, ciclo, fatos da empresa e exigências do empregador.
- Valor terminal pede base normalizada, crescimento plausível e atenção a pontos de inflexão.
]

#questoes((
  (q: [Um analista projeta a receita estimando o tamanho do mercado nacional e a parcela da empresa nele. Esse método é:],
   a: [de baixo para cima.], b: [de cima para baixo.], c: [híbrido.], r: "B",
   e: [Partir do mercado e chegar à empresa é o método #emph[top-down]. O de baixo para cima começa por produtos, lojas ou capacidade da própria empresa. O híbrido exigiria combinar os dois.]),
  (q: [Uma empresa tem receita de \$500 milhões, custo vendido de 60% da receita e despesas operacionais de \$120 milhões, das quais \$70 milhões são fixos. A receita deve crescer 10% e os percentuais variáveis se mantêm. O EBIT projetado, em milhões, é mais próximo de:],
   a: [\$88.], b: [\$95.], c: [\$100.], r: "B",
   e: [Variáveis: 50/500 = 10% da receita. Projeção: 550 × (1 − 0,60 − 0,10) − 70 = 95. A alternativa A trata todas as despesas como variáveis: 80 × 1,10. A alternativa C trata todas como fixas: 220 − 120.]),
  (q: [Uma empresa projeta receita de \$1.460 milhões e prazo de recebimento de 45 dias sobre o saldo final. O saldo atual de recebíveis é \$160 milhões. O efeito no fluxo de caixa operacional projetado, em milhões, é:],
   a: [redução de \$20.], b: [aumento de \$20.], c: [redução de \$180.], r: "A",
   e: [Recebíveis finais: 1.460 × 45/365 = 180. O aumento de 20 consome caixa. A alternativa B troca o sinal. A alternativa C desconta o saldo inteiro, e não a variação.]),
  (q: [Depois que um novo concorrente reduz os preços em 20%, um analista corta em apenas 1% a sua previsão de lucro, porque a anterior "foi bem estudada". O viés e o remédio mais adequados são:],
   a: [representatividade; comparar com empresas parecidas.], b: [ilusão de controle; acrescentar variáveis ao modelo.], c: [conservadorismo; refazer a previsão sem partir da antiga.], r: "C",
   e: [A revisão insuficiente diante de informação nova é conservadorismo, e o remédio é perguntar qual seria a previsão feita hoje do zero. Não há classificação por semelhança, o que elimina a A. Na B, além do viés errado, o remédio agravaria a ilusão de controle.]),
  (q: [Uma analista afirma que uma companhia jovem repetirá a trajetória de uma líder mundial porque ambas têm fundadores carismáticos. A pergunta que melhor corrige o viés é:],
   a: [quantas empresas com esse perfil alcançaram crescimento semelhante?], b: [que outras variáveis podem ser incluídas no modelo?], c: [quais executivos da empresa concordam com a tese?], r: "A",
   e: [O viés é a representatividade com desprezo da frequência-base, e a pergunta A a traz de volta. A pergunta B alimenta a ilusão de controle, e a C, o viés de confirmação.]),
  (q: [Um setor tem insumo fornecido por apenas duas empresas, sem substitutos, e muitos compradores finais dispersos. Um choque no preço do insumo mais provavelmente:],
   a: [eleva o custo das empresas do setor.], b: [é absorvido pelos fornecedores.], c: [reduz o poder dos fornecedores.], r: "A",
   e: [Com poucos fornecedores e sem substitutos, o poder deles é alto e o aumento chega ao custo do setor. Fornecedores fortes não precisam absorver o choque, o que elimina a B, e um choque de preço não altera a concentração, o que elimina a C.]),
  (q: [Uma empresa tem preço de \$50 e custo variável de \$30 por unidade. O custo sobe \$3 e a empresa eleva o preço em \$3, sem perda de volume. A margem bruta:],
   a: [cai de 40,0% para 37,7%.], b: [permanece em 40,0%.], c: [sobe de 40,0% para 46,0%.], r: "A",
   e: [O lucro por unidade segue em 20, mas o preço passa a 53: 20/53 = 37,7%. A alternativa B confunde lucro em dinheiro com margem. A alternativa C considera o aumento do preço sem o do custo, e ainda divide pelo preço antigo: 23/50.]),
  (q: [Um insumo que representa 25% do custo vendido sobe 12%. O custo vendido era 64% da receita. Sem repasse e com volume constante, a margem bruta cai de 36,0% para:],
   a: [28,3%.], b: [33,0%.], c: [34,1%.], r: "C",
   e: [O custo sobe 25% × 12% = 3%: 64% × 1,03 = 65,92%, e a margem é 34,1%. A alternativa A aplica 12% a todo o custo: 64% × 1,12 = 71,7%. A alternativa B subtrai os 3% diretamente da margem, sem lembrar que incidem sobre o custo.]),
  (q: [Um fundo com giro anual de carteira de 20% analisa uma mineradora no pico do ciclo de preços. O horizonte de previsão mais adequado é:],
   a: [um ano, pois previsões curtas são mais precisas.], b: [ao menos cinco anos, até alcançar o meio do ciclo.], c: [um ano detalhado, com perpetuidade a partir do lucro do pico.], r: "B",
   e: [O giro de 20% indica permanência média de 1/0,20 = 5 anos, e a ciclicidade pede chegar a um ano normalizado. A alternativa A ignora o prazo do investimento e o ciclo. A alternativa C levaria o pico para sempre ao valor terminal.]),
))
