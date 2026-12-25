#import "../estilo.typ": *
== Módulo 10 --- Análise da empresa: passado, presente e futuro

#objetivos[
- Identificar a estratégia competitiva de uma empresa e verificar, nos números, se ela é executada.
- Decompor a receita em seus direcionadores e separar preço, volume e composição de vendas.
- Avaliar lucratividade operacional, alavancagem operacional e poder de preço.
- Julgar capital de giro, investimentos e estrutura de capital quanto à eficiência e ao risco.
- Transformar a análise em premissas de projeção.
]

=== 10.1 Três tempos de uma mesma pergunta

A análise da empresa responde por que ela ganha o que ganha e se isso pode continuar. O *passado* mostra como o negócio reagiu a ciclos, concorrentes e decisões da administração. O *presente* mostra a posição competitiva e a saúde financeira de hoje. O *futuro* é o que determina o valor, mas só pode ser estimado com o que se aprendeu nos outros dois.

O módulo anterior tratou do que as empresas de um setor têm em comum. Este trata do que as distingue. O roteiro acompanha a ordem do modelo de projeção: estratégia, receita, margem, capital de giro, investimento e financiamento. As fontes são os relatórios anuais, as notas explicativas, as teleconferências, os dados de associações setoriais e as conversas com clientes, fornecedores e concorrentes, sempre dentro das regras sobre informação relevante não pública.

=== 10.2 Estratégia e posição competitiva

#definicao("estratégia competitiva (competitive strategy)")[
Plano pelo qual a empresa pretende obter retorno superior ao custo de capital diante da concorrência. Michael Porter distingue três estratégias genéricas: *liderança em custo*, *diferenciação* e *foco*.
]

#table(columns: (0.95fr, 1.2fr, 1.3fr, 1.1fr),
  table.header([Estratégia], [Ideia], [Sinais nos números], [Riscos]),
  [Liderança em custo (#emph[cost leadership])], [Produzir ao menor custo e vender a preço de mercado ou abaixo], [Margem bruta modesta, despesas baixas, giro do ativo alto, escala], [Imitação da tecnologia; concorrente com insumo mais barato],
  [Diferenciação (#emph[differentiation])], [Oferecer algo pelo qual o cliente paga mais do que custa], [Margem bruta alta, pesquisa e propaganda relevantes, giro menor], [Cliente deixar de valorizar a diferença; cópia],
  [Foco (#emph[focus])], [Atender um nicho com custo menor ou produto melhor para ele], [Escala pequena, retorno alto, clientes concentrados], [O nicho atrair gigantes ou desaparecer],
)

Tentar ser tudo ao mesmo tempo costuma deixar a empresa no meio do caminho (#emph[stuck in the middle]): custo mais alto que o do líder e produto menos valorizado que o do diferenciado. O teste do analista é a *coerência*. Uma empresa que se diz de baixo custo, mas gasta 8% da receita em propaganda e mantém lojas em endereços caros, tem um discurso e outra estratégia.

A decomposição do ROIC ajuda a verificar. Duas varejistas podem ter o mesmo retorno antes de impostos de 20%: uma com margem operacional de 5% e giro de 4, típica de custo baixo; outra com margem de 20% e giro de 1, típica de diferenciação. O retorno é igual, mas os riscos e as alavancas de melhoria são outros.

Uma estratégia só gera valor duradouro se houver uma *vantagem competitiva* difícil de copiar, que o mercado apelidou de fosso (#emph[economic moat]). As fontes mais comuns são escala de produção ou de distribuição, efeitos de rede (o serviço vale mais quanto mais gente usa), custos de troca (#emph[switching costs]), marcas, patentes, licenças e acesso exclusivo a recursos. A pergunta decisiva é por quanto tempo a vantagem resiste, pois dela depende a velocidade com que o ROIC projetado converge para o custo de capital.

=== 10.3 Direcionadores de receita

Todo número de receita tem uma equação por trás. Encontrá-la é o primeiro passo da análise.

#table(columns: (1fr, 1.7fr),
  table.header([Negócio], [Equação da receita]),
  [Indústria], [Unidades vendidas × preço médio],
  [Varejo], [Número de lojas × área × venda por metro quadrado],
  [Assinatura], [Assinantes médios × mensalidade; assinantes = início + novos − cancelamentos (#emph[churn])],
  [Hotelaria], [Quartos × taxa de ocupação × diária média],
  [Companhia aérea], [Assentos-quilômetro ofertados × ocupação × receita por passageiro-quilômetro],
  [Banco], [Ativos rentáveis × margem de juros + tarifas],
)

O crescimento *orgânico* (#emph[organic growth]) vem da operação existente; o crescimento por aquisição foi comprado, e seu custo aparece no capital investido. O analista separa os dois e retira o efeito do câmbio e de mudanças no perímetro de consolidação. No varejo, a medida usual é a venda nas mesmas lojas (#emph[same-store sales]).

#exemplo("preço, volume e composição de vendas")[
A Trilho Bicicletas (fictícia) vende dois modelos.

#table(columns: (1fr, auto, auto, auto, auto),
  align: (left + horizon, right + horizon, right + horizon, right + horizon, right + horizon),
  table.header([Modelo], [Mil un., ano 0], [Preço, ano 0], [Mil un., ano 1], [Preço, ano 1]),
  [Urbana], [100], [\$ 300], [104], [\$ 309],
  [Montanha], [20], [\$ 1.000], [26], [\$ 1.030],
)

Receita do ano 0: $30 + 20 = 50$ milhões. Receita do ano 1: $"32,136" + "26,780" = "58,916"$ milhões, alta de 17,8%. De onde vieram os \$ 8,916 milhões?

*Volume:* 10 mil unidades a mais, ao preço médio antigo de $50 / "0,120" = "416,67"$: $"0,010" times "416,67" = "4,167"$.

*Composição (#emph[mix]):* as unidades do ano 1 aos preços antigos valem $"0,104" times 300 + "0,026" times "1.000" = "57,200"$; com a composição antiga valeriam $"0,130" times "416,67" = "54,167"$. Diferença: 3,033.

*Preço:* $"0,104" times 9 + "0,026" times 30 = "1,716"$.

*Soma:* $"4,167" + "3,033" + "1,716" = "8,916"$.

O preço médio subiu 8,8%, mas a tabela subiu só 3%. Quem lê "preço médio em alta de 8,8%" e conclui que há poder de preço se engana: o ganho veio da venda de mais bicicletas caras.
]

Além do crescimento, importa a *qualidade* da receita: parcela recorrente ou contratada, concentração em poucos clientes, sensibilidade ao ciclo, dependência de um produto, moeda de faturamento e coerência entre receita e caixa recebido.

=== 10.4 Lucratividade operacional

A análise caminha de cima para baixo na demonstração: margem bruta (preço contra custo de produção), margem EBITDA e margem EBIT (inclusão de despesas e depreciação). Cada nível responde a uma pergunta. Margem bruta estável e margem EBIT em queda, por exemplo, apontam para despesas administrativas ou de vendas, e não para o produto.

==== Custos fixos, variáveis e alavancagem operacional

Os custos *variáveis* (#emph[variable costs]) acompanham o volume; os *fixos* (#emph[fixed costs]) não mudam dentro de certa faixa de produção. A presença de custos fixos faz o lucro operacional oscilar mais do que a receita.

#definicao("grau de alavancagem operacional (degree of operating leverage, DOL)")[
Variação percentual do lucro operacional para cada 1% de variação das vendas. Depende do nível de vendas em que é medido.
$ "DOL" = (Delta "EBIT" \/ "EBIT") / (Delta "vendas" \/ "vendas") = "margem de contribuição total" / "EBIT" = (Q (P - V)) / (Q (P - V) - F) $
$Q$ é a quantidade, $P$ o preço, $V$ o custo variável unitário e $F$ o custo fixo operacional.
]

#exemplo("mesmo lucro, riscos diferentes")[
Duas empresas têm receita de 100 e EBIT de 15. A Leve tem custos variáveis de 75 e fixos de 10. A Pesada tem variáveis de 40 e fixos de 45.

#table(columns: (1.5fr, auto, auto),
  align: (left + horizon, right + horizon, right + horizon),
  table.header([Item], [Leve], [Pesada]),
  [Margem de contribuição], [25], [60],
  [DOL], [$25 / 15 = "1,67"$], [$60 / 15 = "4,00"$],
  [Receita de equilíbrio], [$10 / "0,25" = 40$], [$45 / "0,60" = 75$],
  [EBIT se a receita cair 10%], [$"22,5" - 10 = "12,5"$], [$54 - 45 = "9,0"$],
  [Variação do EBIT], [−16,7%], [−40,0%],
)

O DOL prevê o resultado: $"4,00" times (-"10%") = -"40%"$. A mesma estrutura que machuca na queda acelera o lucro na alta. Por isso a margem de uma empresa com custo fixo alto, em ano de fábrica cheia, não deve ser projetada para sempre.
]

Convém distinguir alavancagem operacional de *economias de escala* (#emph[economies of scale]). Na primeira, o custo médio cai porque se usa melhor a capacidade existente, e o ganho se desfaz quando o volume recua. Na segunda, o custo médio cai porque a empresa maior é estruturalmente mais eficiente. As *economias de escopo* (#emph[economies of scope]) surgem quando produzir dois produtos em conjunto custa menos do que produzi-los separados.

A empresa raramente divulga custos fixos e variáveis. O analista os estima pela natureza das despesas nas notas explicativas ou comparando a variação do EBIT com a da receita ao longo de vários anos, com cuidado para não atribuir ao volume o que foi efeito de preço.

#fig("05_acoes/figuras/alavancagem_operacional", [Lucro operacional em função da receita para as duas empresas do exemplo. A inclinação é a margem de contribuição percentual, e o cruzamento com o eixo horizontal é a receita de equilíbrio.], largura: 78%)

=== 10.5 Poder de preço

#definicao("poder de preço (pricing power)")[
Capacidade de elevar preços, ou de repassar custos, sem perder volume a ponto de reduzir o lucro.
]

O poder de preço nasce da estrutura do setor (poucos concorrentes, produto diferenciado, custo de troca) e da importância do produto para o cliente em relação ao que ele gasta com o item. A melhor evidência é o comportamento da margem bruta em períodos de alta de insumos.

#exemplo("repasse de custo e aumento de preço")[
Um produto custa \$ 30 e é vendido a \$ 50: margem unitária de \$ 20, ou 40%. O custo sobe 10%, para \$ 33.

- *Repasse em valor:* preço de \$ 53. A margem unitária volta a \$ 20, mas a percentual cai para $20 / 53 = "37,7%"$.
- *Repasse integral da margem:* preço de $33 / "0,60" = 55$. Margem unitária de \$ 22 e percentual de 40%.
- *Repasse parcial:* preço de \$ 51. Margem de \$ 18 e de 35,3%.

*E se o volume reagir?* Com custo de \$ 30, a empresa sobe o preço em 5%, para \$ 52,50, e o volume cai de 100 para 92. A receita recua de \$ 5.000 para \$ 4.830, porém o lucro bruto sobe de \$ 2.000 para $"22,50" times 92 = "2.070"$. Perder receita e ganhar lucro é possível, porque as unidades perdidas também deixaram de gerar custo.
]

Sinais de fraqueza: preços definidos em bolsa, descontos crescentes, promoções frequentes, clientes muito maiores que a empresa e margem que cai a cada alta de insumo. Cuidado com o caso inverso: margem subindo quando o insumo cai pode ser só atraso no repasse, e tende a desaparecer.

=== 10.6 Capital de giro

O capital de giro operacional (#emph[working capital]) é o dinheiro parado entre pagar fornecedores e receber de clientes. O ciclo de conversão de caixa (#emph[cash conversion cycle], CCC) mede esse intervalo em dias:

$ "CCC" = "DSO" + "DIO" - "DPO" $

em que DSO é o prazo médio de recebimento, DIO o de estocagem e DPO o de pagamento:
$ "DSO" = "contas a receber" / "receita" times 365, quad "DIO" = "estoques" / "CPV" times 365, quad "DPO" = "fornecedores" / "CPV" times 365 $

#exemplo("um sinal de alerta escondido no crescimento")[
#table(columns: (1.5fr, auto, auto),
  align: (left + horizon, right + horizon, right + horizon),
  table.header([\$ milhões], [Ano 0], [Ano 1]),
  [Receita], [730,0], [803,0],
  [Custo dos produtos vendidos], [438,0], [481,8],
  [Contas a receber], [90,0], [120,0],
  [Estoques], [84,0], [112,2],
  [Fornecedores], [60,0], [66,0],
  [DSO], [45,0], [54,5],
  [DIO], [70,0], [85,0],
  [DPO], [50,0], [50,0],
  [*CCC (dias)*], [*65,0*], [*89,5*],
)

A receita cresceu 10%, mas recebíveis e estoques cresceram pouco mais de 33%. Se os prazos tivessem ficado iguais, os recebíveis seriam 99,0 e os estoques, 92,4. O excesso, $21 + "19,8" = "40,8"$ milhões, é caixa que não entrou.

*Hipóteses a investigar:* prazo mais longo para forçar vendas, clientes com dificuldade, receita reconhecida cedo demais, produtos encalhados sujeitos a baixa. Também pode haver causa legítima, como estoque para um lançamento. O número indica onde perguntar, não qual é a resposta.
]

Um CCC negativo, comum em grandes varejistas e plataformas, significa que fornecedores financiam o negócio e que o crescimento gera caixa. A fragilidade aparece se as vendas encolherem, porque o financiamento se desfaz. Comparações de prazo valem entre empresas do mesmo setor, e saldos de fim de ano podem ser atípicos em negócios sazonais.

=== 10.7 Investimentos de capital

O investimento em imobilizado e intangíveis (#emph[capital expenditures], capex) divide-se em *manutenção* (#emph[maintenance]), que preserva a capacidade, e *expansão* (#emph[growth]). Poucas empresas informam a divisão; a depreciação serve de aproximação inicial para a manutenção, mas a subestima quando há inflação nos preços de equipamentos.

- *Capex sobre depreciação* acima de 1 sugere expansão; muito abaixo de 1 por vários anos sugere ativos envelhecendo e um gasto futuro ainda não modelado.
- *Capex sobre receita* mede a intensidade de capital.
- *Giro do imobilizado* mostra se a capacidade instalada é usada.

O teste definitivo é o retorno. O *ROIC incremental* (#emph[return on incremental invested capital]) compara o aumento do NOPAT com o do capital investido.

#exemplo("retorno do capital novo")[
Em três anos, o capital investido de uma empresa passou de 500 para 620 e o NOPAT, de 75 para 84. O custo de capital é 9%.

ROIC inicial: $75 / 500 = "15,0%"$. ROIC final: $84 / 620 = "13,5%"$.

ROIC incremental: $(84 - 75) / (620 - 500) = 9 / 120 = "7,5%"$.

A média de 13,5% ainda parece ótima, mas o dinheiro novo rende menos do que custa. Como o valor futuro depende dos investimentos futuros, projetar 13,5% para o capital novo seria otimista, a menos que os projetos ainda estejam em maturação.
]

A análise de alocação de capital (#emph[capital allocation]) pergunta também se aquisições passadas entregaram o prometido, se as recompras foram feitas a preços razoáveis e se a remuneração da administração premia retorno ou apenas tamanho.

=== 10.8 Estrutura de capital

A dívida não muda o risco do negócio, mas concentra esse risco nos acionistas. As medidas usuais são dívida sobre patrimônio, dívida líquida sobre EBITDA (#emph[net debt to EBITDA]) e cobertura de juros (#emph[interest coverage]), EBIT dividido pela despesa de juros.

O grau de alavancagem financeira (#emph[degree of financial leverage], DFL) mede a sensibilidade do lucro líquido ao EBIT, e o produto dos dois graus dá a alavancagem total (#emph[degree of total leverage], DTL):
$ "DFL" = "EBIT" / ("EBIT" - "juros"), quad quad "DTL" = "DOL" times "DFL" $

#exemplo("somando as duas alavancagens")[
A empresa Pesada, com EBIT de 15 e DOL de 4,00, paga juros de 5. Seu DFL é $15 / (15 - 5) = "1,50"$ e o DTL, $4 times "1,50" = "6,0"$. Uma queda de 10% na receita reduziria o lucro em 60%. *Conferência:* o EBIT cai para 9, e o lucro antes do imposto passa de 10 para 4, isto é, −60%.

*Teste de estresse da dívida.* Outra empresa tem dívida líquida de 300, EBITDA de 120, depreciação de 30 e juros de 24. Indicadores: $300 / 120 = "2,5"$ vezes o EBITDA e cobertura de $90 / 24 = "3,75"$. Com EBITDA 30% menor (84), a razão sobe para $300 / 84 = "3,6"$ e a cobertura cai para $54 / 24 = "2,25"$. Se um contrato exige no máximo 3,5 vezes, a empresa quebraria a cláusula (#emph[covenant]) em uma recessão moderada.
]

A avaliação examina ainda prazo e moeda da dívida, parcela a taxa flutuante, garantias, arrendamentos, obrigações de pensão e acesso a crédito não utilizado. A estrutura adequada depende do negócio: fluxo estável e ativos que servem de garantia suportam mais dívida; receita volátil, custo fixo alto e ativos intangíveis pedem menos. Excesso de caixa também tem custo, porque pode financiar projetos ruins.

#atencao[ROE em alta não prova melhora do negócio. Pela decomposição DuPont, ele sobe também quando a empresa se endivida ou recompra ações. Se o ROIC está parado e o ROE sobe, o motor foi a alavancagem, e o risco subiu junto.]

=== 10.9 Da análise às premissas

#exemplo("ficha da Trilho Bicicletas")[
#table(columns: (auto, 1.4fr, 1.5fr),
  table.header([Tema], [O que se observou], [Premissa resultante]),
  [Estratégia], [Diferenciação no modelo Montanha; Urbana disputa preço], [Projetar os dois modelos separadamente],
  [Receita], [Metade do crescimento veio de volume, um terço de composição, o resto de preço], [Volume converge para o do setor; composição melhora por mais dois anos e para],
  [Poder de preço], [Tabela subiu 3%, igual à inflação de custos], [Margem unitária estável, sem expansão],
  [Custos], [Fábrica nova com ocupação de 70%], [Alavancagem operacional até 90% de ocupação; depois, nova expansão],
  [Capital de giro], [Prazo de recebimento de 5 dias acima dos pares], [Manter o prazo atual, sem supor melhora],
  [Investimento], [Capex igual a 1,2 vez a depreciação], [Reduzir para perto da depreciação mais crescimento de longo prazo],
  [Capital], [Dívida líquida de 1,0 vez o EBITDA], [Espaço para dívida; risco financeiro baixo no custo de capital],
)
Cada premissa tem uma observação que a sustenta. Quando a coluna do meio fica vazia, a premissa é um palpite.
]

#prova[Questões de estratégia dão indícios numéricos (margem bruta, giro, propaganda) e pedem a estratégia. Questões de alavancagem pedem o DOL ou a variação do lucro. Questões de capital de giro pedem a leitura do prazo: DSO maior significa receber mais devagar, e DPO maior significa pagar mais devagar, o que reduz o CCC.]

#resumo[
- Passado e presente fundamentam a projeção; o valor está no futuro.
- Custo, diferenciação e foco deixam marcas diferentes em margem e giro.
- Só vantagem difícil de copiar sustenta ROIC acima do custo de capital.
- Receita deve ser separada em volume, preço e composição, e em orgânica e adquirida.
- DOL é a margem de contribuição sobre o EBIT; custo fixo amplia altas e quedas.
- Poder de preço aparece na margem bruta quando os insumos encarecem.
- Prazos de recebimento e de estoque crescendo acima da receita pedem investigação.
- O ROIC incremental mostra se o capital novo cria valor.
- Dívida amplia o risco do acionista; o limite depende da estabilidade do negócio.
]

#questoes((
(q: [Uma fabricante atende somente hospitais veterinários de grande porte, com equipamentos exclusivos vendidos a preço muito acima do praticado por concorrentes generalistas. A estratégia é mais bem descrita como:], a: [liderança em custo.], b: [diferenciação ampla.], c: [foco com diferenciação.], r: "C", e: [O mercado é um nicho, e a vantagem está no produto, não no custo. A alternativa A é incompatível com preço alto e equipamento exclusivo. A alternativa B exigiria atender o mercado inteiro, e não um segmento estreito.]),
(q: [Uma empresa tem receita de \$ 200 milhões, custos variáveis de \$ 120 milhões e custos fixos operacionais de \$ 50 milhões. O grau de alavancagem operacional é mais próximo de:], a: [1,60.], b: [2,67.], c: [6,67.], r: "B", e: [Margem de contribuição de 80, EBIT de 30 e DOL de $80 / 30 = "2,67"$. A alternativa A divide a margem de contribuição pelos custos fixos. A alternativa C divide a receita pelo EBIT.]),
(q: [Com DOL de 2,5 e DFL de 1,6, uma queda de 10% nas vendas reduz o lucro por ação em aproximadamente:], a: [16%.], b: [25%.], c: [40%.], r: "C", e: [$"DTL" = "2,5" times "1,6" = "4,0"$ e $"4,0" times "10%" = "40%"$. A alternativa A considera somente a alavancagem financeira. A alternativa B considera somente a operacional e, por isso, descreve a queda do EBIT.]),
(q: [Uma empresa leva 40 dias para receber, mantém estoques por 60 dias e paga fornecedores em 45 dias. O ciclo de conversão de caixa, em dias, é mais próximo de:], a: [55.], b: [65.], c: [145.], r: "A", e: [$40 + 60 - 45 = 55$. A alternativa B troca os papéis de recebimento e pagamento ($60 + 45 - 40$). A alternativa C soma os três prazos, embora o prazo dos fornecedores financie a empresa.]),
(q: [O NOPAT de uma empresa subiu de \$ 60 milhões para \$ 69 milhões, enquanto o capital investido foi de \$ 400 milhões para \$ 500 milhões. O retorno sobre o capital incremental é mais próximo de:], a: [9,0%.], b: [13,8%.], c: [15,0%.], r: "A", e: [$(69 - 60) / (500 - 400) = "9,0%"$. A alternativa B é o ROIC final médio ($69 / 500$), que mistura capital antigo e novo. A alternativa C é a taxa de crescimento do NOPAT, igual, por coincidência, ao ROIC inicial.]),
(q: [A melhor evidência de que uma empresa tem poder de preço é que:], a: [sua receita cresceu porque abriu novas lojas.], b: [sua margem bruta ficou estável durante forte alta dos insumos, sem perda de volume.], c: [seu preço médio subiu porque vendeu mais itens da linha cara.], r: "B", e: [Manter a margem e o volume com custos em alta exige repassar preços que os clientes aceitam. A alternativa A mostra expansão física. A alternativa C mostra mudança de composição, que eleva o preço médio sem reajuste algum.]),
(q: [Os preços de tabela de uma empresa subiram 2%, mas a receita média por unidade subiu 8%. A explicação mais provável é:], a: [aumento do volume total vendido.], b: [ganho de participação no mercado de produtos baratos.], c: [migração das vendas para produtos mais caros.], r: "C", e: [A diferença entre preço médio e preço de tabela é efeito de composição. Volume total maior, com a mesma composição, não altera a receita por unidade. Vender mais produtos baratos reduziria o preço médio.]),
(q: [Um analista nota que o prazo médio de recebimento subiu de 45 para 70 dias, enquanto o dos concorrentes ficou estável. A preocupação mais adequada é que a empresa esteja:], a: [pagando seus fornecedores cedo demais.], b: [afrouxando o crédito ou antecipando o reconhecimento de receita.], c: [produzindo menos do que a demanda exige.], r: "B", e: [Recebíveis crescendo mais que as vendas sugerem crédito fácil, clientes em dificuldade ou receita registrada antes da hora. A alternativa A diz respeito ao prazo de pagamento. A alternativa C reduziria estoques, sem efeito direto sobre o prazo de recebimento.]),
(q: [Entre as empresas a seguir, a que mais provavelmente suporta uma proporção maior de dívida é:], a: [uma transmissora de energia com receita contratada e ativos tangíveis.], b: [uma desenvolvedora de jogos com receita dependente de lançamentos.], c: [uma siderúrgica com custos fixos altos em setor cíclico.], r: "A", e: [Fluxo previsível e ativos que servem de garantia elevam a capacidade de endividamento. A alternativa B tem receita incerta e ativos intangíveis. A alternativa C já tem alavancagem operacional alta, e somar a financeira ampliaria a volatilidade do lucro.]),
))
