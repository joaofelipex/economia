#import "../estilo.typ": *
#set table.cell(breakable: false)
== Módulo 10 --- Qualidade do relato financeiro
#objetivos[
- Separar a qualidade do relato da qualidade dos resultados e situar uma empresa no espectro que combina as duas.
- Reconhecer contabilidade conservadora, neutra e agressiva e suas consequências ao longo do tempo.
- Identificar motivações, condições e mecanismos de disciplina ligados a relatos de baixa qualidade.
- Avaliar medidas não GAAP e outras escolhas de apresentação.
- Apontar escolhas contábeis usadas para gerenciar lucro, caixa e balanço.
- Aplicar sinais de alerta e índices de #emph[accruals] para detectar manipulação.
]

Os módulos anteriores mostraram quantas estimativas cabem dentro das normas. Este pergunta o que acontece quando a administração usa essa margem para conduzir a opinião do leitor. O analista não precisa provar fraude. Precisa saber quanta confiança depositar em cada número e onde procurar.

=== 10.1 Duas qualidades diferentes

#definicao("qualidade do relato financeiro")[
Grau em que as demonstrações são relevantes, completas, neutras e fiéis à atividade econômica do período (#emph[financial reporting quality]). Diz respeito à *informação*.
]

#definicao("qualidade dos resultados")[
Grau em que o lucro, o caixa e o balanço vêm de atividades sustentáveis e com retorno adequado (#emph[quality of reported results], #emph[earnings quality]). Diz respeito ao *desempenho*.
]

As duas dimensões se cruzam, mas não são simétricas. Uma empresa pode informar com clareza um lucro ruim, por exemplo um ganho isolado na venda de um terreno. O contrário não vale: sem relato confiável, não há como saber se o resultado é bom, e um lucro alto mal informado ajuda pouco.

#table(columns: (1.1fr, 1.5fr, 1.5fr), table.header([], [Relato de alta qualidade], [Relato de baixa qualidade]),
  [*Resultado de alta qualidade*], [Informação útil sobre lucro sustentável e retorno acima do custo de capital], [O desempenho pode ser bom, mas o leitor não consegue avaliá-lo],
  [*Resultado de baixa qualidade*], [Informação útil sobre lucro fraco ou passageiro], [Lucro ruim ou inflado e informação que o esconde],
)

A mesma ideia se aplica às outras demonstrações:

- *Fluxo de caixa de alta qualidade*: positivo, gerado pela operação, suficiente para investimentos, dívidas e dividendos. O relato é bom quando a classificação reflete a natureza dos fluxos. Uma empresa nova com fluxo operacional negativo pode ter relato excelente.
- *Balanço de alta qualidade*: completo, com mensuração sem viés e apresentação clara. Obrigações fora do balanço, goodwill acima do valor recuperável e estoques sem ajuste reduzem a qualidade.

=== 10.2 O espectro da qualidade

É útil imaginar uma escala que combina as duas dimensões, do melhor caso à falsificação.

#fig("04_analise_demonstracoes/figuras/p2_espectro", [Do relato útil à fraude. O limite das normas está entre o quarto e o quinto degraus, mas a utilidade para o analista já se perde antes.])

+ *Dentro das normas, útil e com lucro sustentável.* É a referência.
+ *Dentro das normas, útil, com lucro não sustentável.* A informação é boa; o resultado é passageiro ou insuficiente.
+ *Dentro das normas, com escolhas enviesadas.* O viés pode ser agressivo, conservador, de suavização ou de apresentação.
+ *Dentro das normas, com gerenciamento de resultados.* A empresa toma decisões para alterar o número. Pode ser *real*, quando muda a operação, como cortar propaganda no fim do ano, ou *contábil*, quando muda estimativas.
+ *Fora das normas.* Tratamentos incorretos aplicados a transações existentes.
+ *Fictício.* Transações inventadas.

A diferença entre o terceiro e o quarto degraus está na intenção, que não se observa de fora. Na prática, o analista mede o efeito e deixa a intenção em segundo plano. O quarto degrau ensina que "cumpre as normas" não encerra a análise.

=== 10.3 Conservador, neutro e agressivo

Uma escolha é *agressiva* (#emph[aggressive]) quando melhora o desempenho ou a posição financeira do período atual, e *conservadora* (#emph[conservative]) quando os piora agora. Como receitas e despesas de um mesmo ativo se compensam no tempo, a escolha agressiva de hoje cria pressão sobre o lucro de amanhã, e a conservadora cria uma reserva para depois.

#table(columns: (1.3fr, 1.4fr, 1.4fr), table.header([Decisão], [Agressiva], [Conservadora]),
  [Gasto com projeto], [Ativar], [Lançar como despesa],
  [Vida útil e valor residual], [Longa, alto], [Curta, baixo],
  [Perda de crédito esperada], [Baixa], [Alta],
  [Provisão de realização do DTA], [Pequena], [Grande],
  [Perda por recuperabilidade], [Adiada], [Reconhecida cedo],
  [Receita], [Reconhecida cedo], [Reconhecida tarde],
  [Método de depreciação], [Linear], [Acelerado],
)

As estruturas conceituais do IFRS e do US GAAP pedem *neutralidade*: informação sem viés. Mesmo assim, o conservadorismo sobrevive em algumas regras que exigem prova mais forte para reconhecer ganhos do que perdas, como a que veda no US GAAP reverter perda em ativos mantidos para uso. Seus defensores citam menor risco de litígio e proteção a credores. Para o analista, viés conservador continua a ser viés.

#exemplo("suavizar com uma provisão")[
O lucro antes de provisões da Embaúba é 140, 100 e 60 em três anos. No primeiro, a empresa constitui provisão excessiva de 40. No terceiro, "descobre" que ela não é necessária e a reverte.

#table(columns: (2fr, 1fr, 1fr, 1fr, 1fr), align: (left, right, right, right, right), table.header([], [Ano 1], [Ano 2], [Ano 3], [Soma]),
  [Lucro antes da provisão], [140], [100], [60], [300],
  [Provisão], [−40], [0], [+40], [0],
  [Lucro divulgado], [100], [100], [100], [300],
)

A escolha do ano 1 parece conservadora. O efeito é esconder uma queda de 57% entre o ano 1 e o ano 3. Essa prática é chamada de #emph[cookie jar reserve]. Uma variante concentra perdas em um ano já ruim, muitas vezes na troca de presidente, para facilitar os seguintes: é a #emph[big bath].
]

#atencao[Suavização (#emph[earnings smoothing]) pode usar passos conservadores e agressivos. Não classifique a empresa por uma única escolha: olhe a direção do efeito em vários anos.]

=== 10.4 Por que e quando o relato piora

==== Motivações
- Atingir uma referência: consenso dos analistas, lucro do ano anterior, projeção da própria administração.
- Remuneração e carreira: bônus e ações ligados ao resultado, reputação do executivo.
- Mercado de capitais: preço da ação antes de emissão, aquisição paga com ações ou venda por executivos.
- Credores: evitar a violação de cláusulas restritivas (#emph[debt covenants]), especialmente em empresas pequenas ou endividadas.
- Motivos para *reduzir* o lucro: negociar com sindicatos, evitar atenção de reguladores, baixar o preço em uma compra pela própria administração ou guardar resultado para o futuro.

==== Condições
Três condições costumam estar juntas: *oportunidade* (controles internos fracos, conselho pouco atuante, normas que deixam muita margem), *motivação* e *racionalização*, a justificativa com que a pessoa se convence de que o ato é aceitável, como "é só até o próximo trimestre".

=== 10.5 Mecanismos que disciplinam, e seus limites

#table(columns: (1fr, 1.6fr, 1.6fr), table.header([Mecanismo], [Como atua], [Limites]),
  [Mercado], [Relato ruim eleva o prêmio de risco e o custo de capital], [Conflito entre gestor e investidor persiste, e o mercado demora a perceber],
  [Regulador], [Registro, divulgação obrigatória, auditoria, comentários da administração, responsabilidade dos dirigentes, revisão e punição], [Recursos limitados; a punição vem depois do dano; varia entre países],
  [Auditoria], [Opinião independente sobre as demonstrações e, em alguns casos, sobre controles internos], [Segurança razoável, não absoluta; trabalha por amostragem e com informação do cliente; não visa a detectar toda fraude; é paga pela empresa],
  [Contratos privados], [Credores exigem índices e relatórios, e investidores monitoram], [Criam também o incentivo a manipular para cumprir o contrato],
)

A opinião sem ressalvas (#emph[unqualified opinion]) indica que, no juízo do auditor, as demonstrações estão apresentadas adequadamente em todos os aspectos relevantes segundo as normas. Ela não diz que o lucro é sustentável, que a empresa é bem administrada ou que as escolhas são neutras.

=== 10.6 Apresentação e medidas não GAAP

A empresa pode influenciar sem alterar um único número contábil: escolhe o que destacar, o que comparar e o que chamar de "não recorrente". A ferramenta mais comum é a medida não GAAP (#emph[non-GAAP measure]) ou não IFRS, como EBITDA ajustado, lucro ajustado, crescimento orgânico e receita de mesmas lojas.

Essas medidas podem ajudar, pois retiram ruídos e aproximam o leitor da visão da gestão. Também podem atrapalhar, porque a definição é da empresa, muda no tempo e difere entre concorrentes. As regras tentam conter o abuso:

- *Estados Unidos*: a SEC exige que a companhia que usa medida não GAAP em seus documentos apresente a medida GAAP mais comparável com destaque igual ou maior, faça a conciliação entre as duas e explique por que a medida é útil. Também não aceita que um ajuste seja descrito como não recorrente se houve item semelhante nos dois anos anteriores ou se é razoavelmente provável que ele se repita em até dois anos. A restrição recai sobre o rótulo: o ajuste pode ser feito, desde que não receba esse nome nem induza a erro.
- *IFRS*: a partir dos exercícios iniciados em 1º de janeiro de 2027, o IFRS 18 obriga a divulgar em uma única nota auditada as *medidas de desempenho definidas pela administração* (#emph[management-defined performance measures], MPMs) usadas em comunicações públicas, com cálculo, conciliação e justificativa. A exigência alcança subtotais de receitas e despesas, como o lucro ajustado, e não indicadores como vendas em mesmas lojas. A norma também cria subtotais obrigatórios, entre eles o lucro operacional.

#exemplo("o que cabe em um EBITDA ajustado")[
A Quaresmeira divulga EBITDA ajustado de 230. A conciliação, em milhões, mostra:

#table(columns: (2.4fr, 1fr, 2.2fr), align: (left, right, left), table.header([Item], [Valor], [Avaliação do analista]),
  [Lucro líquido], [48], [],
  [Tributos, juros, depreciação e amortização], [16 + 26 + 70], [],
  [*EBITDA*], [*160*], [Ponto de partida],
  [Reestruturação], [22], [Ocorreu nos últimos cinco anos: recorrente, não ajustar],
  [Remuneração em ações], [30], [Custo de pessoal: não ajustar],
  [Gastos com aquisição], [8], [Primeira aquisição em dez anos: aceitar],
  [Acordo judicial], [10], [Isolado: aceitar],
  [*EBITDA ajustado pela empresa*], [*230*], [160 + 70],
  [*EBITDA ajustado pelo analista*], [*178*], [160 + 8 + 10],
)

Com dívida de 690, a alavancagem é 3,0 vezes pela empresa, 3,9 pelo analista e 4,3 sem ajuste algum. Se uma cláusula limita a razão a 3,5, a definição de EBITDA decide se há violação.
]

#mercado[A Resolução CVM 237, de dezembro de 2025, tornou obrigatório para as companhias abertas o CPC 51, equivalente ao IFRS 18, em exercícios iniciados a partir de 1º de janeiro de 2027, e revoga, a partir da mesma data, a Resolução CVM 156, que tratava da divulgação do LAJIDA (EBITDA) e do LAJIR (EBIT). Relatórios de exercícios anteriores ainda seguem a regra antiga. Não cai na prova.]

=== 10.7 Escolhas contábeis que mudam os números

==== Lucro
- *Receita*: o momento da transferência do controle decide o período. Termos de frete, vendas com retenção do produto (#emph[bill-and-hold]), entregas antecipadas ao distribuidor (#emph[channel stuffing]), direito de devolução, repartição do preço em contratos com várias entregas e estimativa de andamento de obras são os pontos sensíveis.
- *Estoques*: método de custo, ajuste ao valor realizável líquido e absorção de custos fixos por produção acima da venda.
- *Ativos longos*: ativação de gastos, vida útil, valor residual, método, época da perda por recuperabilidade, preço alocado ao goodwill em aquisições.
- *Estimativas de passivos e créditos*: perdas de crédito, garantias, devoluções, pensões, provisão de realização do DTA.

==== Fluxo de caixa
O caixa final é difícil de falsificar, mas a sua composição e o seu calendário são administráveis. A empresa pode atrasar fornecedores no fim do ano, vender recebíveis, ativar gastos operacionais para levá-los a investimento e usar programas em que um banco paga o fornecedor antes do vencimento (#emph[supplier finance]). O ganho com prazo de fornecedores acontece uma vez e se desfaz quando o prazo volta. As escolhas de classificação de juros e dividendos do IFRS, reduzidas pelo IFRS 18, também afetavam o CFO.

==== Balanço
As escolhas do balanço são o espelho das do lucro: recebíveis sem perda adequada, estoques inflados, goodwill mantido, DTA sem provisão e passivos fora do balanço ou descritos de forma vaga.

#mercado[Em janeiro de 2023, a Americanas comunicou ao mercado inconsistências em lançamentos redutores da conta de fornecedores, com estimativa preliminar de R\$ 20 bilhões, e pediu recuperação judicial no mesmo mês. Comunicados posteriores da companhia trataram também das operações de financiamento de compras, conhecidas como risco sacado. O episódio mostra por que o prazo de fornecedores e a nota sobre esses programas merecem leitura. Não cai na prova.]

=== 10.8 Sinais de alerta e detecção

Um sinal isolado raramente prova algo. A força vem de vários sinais na mesma direção, sem explicação econômica.

#table(columns: (1fr, 2.5fr), table.header([Área], [Sinais de alerta (#emph[warning signs])]),
  [Receita], [Cresce muito mais que a dos concorrentes; recebíveis crescem mais que a receita; trocas de mercadorias entre empresas; mudança na política de reconhecimento],
  [Estoque], [Cresce mais que a receita e o giro cai; LIFO com consumo de camadas antigas (US GAAP)],
  [Ativação], [Gastos ativados que os concorrentes lançam como despesa; ativos incomuns, como "custos diferidos"],
  [Lucro e caixa], [CFO sobre lucro líquido abaixo de 1 por muito tempo ou em queda],
  [Depreciação], [Vida útil longa em relação ao setor; aumento da vida sem motivo operacional],
  [Calendário], [Quarto trimestre concentra resultados sem razão sazonal],
  [Governança], [Transações com partes relacionadas, trocas frequentes de auditor ou de diretor financeiro, itens "não recorrentes" todo ano, foco excessivo em metas de curto prazo],
)

Os índices do Módulo 11 ganham aqui uma segunda função. Compare a evolução do prazo de recebimento, do prazo de estoque e da relação entre caixa e lucro.

#exemplo("três anos da Sibipiruna")[
#table(columns: (2fr, 1fr, 1fr, 1fr), align: (left, right, right, right), table.header([Item], [Ano 1], [Ano 2], [Ano 3]),
  [Receita], [500], [560], [640],
  [Contas a receber no fim do ano], [62], [84], [122],
  [Lucro líquido], [50], [60], [72],
  [CFO], [55], [48], [30],
  [Prazo de recebimento, em dias, sobre o saldo final], [45,3], [54,8], [69,6],
  [CFO sobre lucro líquido], [1,10], [0,80], [0,42],
)

No ano 3, a receita cresceu 14,3% e os recebíveis, 45,2%. O lucro sobe 20% enquanto o caixa operacional cai 37,5%. As hipóteses são venda antecipada a distribuidores, prazo maior para clientes fracos ou perda de crédito subestimada. O próximo passo é ler a política de receita, a nota de recebíveis por idade e as devoluções do trimestre seguinte.
]

==== Índice de accruals
#emph[Accruals] são a parte do lucro que ainda não virou caixa. Lucros com muitos accruals tendem a persistir menos, porque dependem de estimativas que se revertem. Duas medidas equivalentes em espírito usam os ativos operacionais líquidos (#emph[net operating assets], NOA), isto é, ativos operacionais, sem caixa e aplicações, menos passivos operacionais, sem dívida:

$ "Índice pelo balanço" = ("NOA"_"final" - "NOA"_"inicial") / "NOA"_"médio" $
$ "Índice pelo fluxo de caixa" = ("lucro líquido" - "CFO" - "CFI") / "NOA"_"médio" $

#exemplo("accruals de duas formas")[
Uma empresa tem NOA de 900 no início e 1.080 no fim do ano. O lucro líquido é 110, o CFO 40 e o CFI −105. O NOA médio é 990.

- Pelo balanço: 180/990 = 18,2%.
- Pelo fluxo: (110 − 40 + 105)/990 = 175/990 = 17,7%.

As medidas diferem por itens sem caixa e efeitos cambiais. Se os concorrentes ficam perto de 5%, o lucro desta empresa pede exame. Uma empresa em rápida expansão também terá índice alto, e por isso a comparação é com o setor e com o próprio histórico.
]

#prova[As questões descrevem uma situação e pedem o sinal, a motivação ou a classificação. Memorize a assimetria do quadro da seção 10.1, a ordem do espectro e a regra da SEC sobre destaque igual ou maior da medida GAAP. Em gerenciamento de resultados, distinga o real, que muda a operação, do contábil, que muda a estimativa.]

#resumo[
- Qualidade do relato trata da informação; qualidade dos resultados trata da sustentabilidade. Relato ruim impede avaliar o resultado.
- O espectro vai do relato útil com lucro sustentável até transações fictícias; gerenciamento de resultados pode ocorrer dentro das normas.
- Agressivo melhora o presente à custa do futuro; conservador faz o contrário; o ideal conceitual é a neutralidade.
- Oportunidade, motivação e racionalização são as condições da fraude.
- Mercado, regulador, auditor e contratos disciplinam, todos com limites. Auditoria dá segurança razoável.
- Medidas não GAAP exigem conciliação; item que se repete não pode ser chamado de não recorrente.
- Principais alertas: recebíveis e estoques crescendo mais que a receita, CFO abaixo do lucro, ativação atípica, quarto trimestre fora do padrão.
- Accruals altos indicam lucro menos persistente; compare com o setor e com a fase de crescimento.
]

#questoes((
  (q: [Uma empresa informa com clareza que 70% do lucro do ano veio da venda de sua sede. A melhor descrição é relato de:],
   a: [alta qualidade e resultado de baixa qualidade.], b: [baixa qualidade e resultado de alta qualidade.], c: [baixa qualidade e resultado de baixa qualidade.], r: "A",
   e: [A informação é completa e permite ao leitor avaliar o lucro, o que caracteriza bom relato. O lucro, porém, não se repete. As alternativas B e C erram ao confundir resultado passageiro com informação ruim.]),
  (q: [Para atingir a meta do trimestre, uma empresa adia a manutenção de máquinas e corta treinamento, tudo registrado conforme as normas. Isso é mais bem descrito como:],
   a: [contabilidade fora das normas.], b: [gerenciamento contábil de resultados.], c: [gerenciamento real de resultados.], r: "C",
   e: [A empresa mudou decisões operacionais para alterar o lucro, e não estimativas, o que elimina a B. Os registros estão corretos, o que elimina a A.]),
  (q: [Uma administração que acaba de assumir reconhece no primeiro ano perdas e provisões muito acima do necessário. A consequência mais provável nos anos seguintes é:],
   a: [lucro maior.], b: [lucro menor.], c: [fluxo de caixa operacional menor.], r: "A",
   e: [A #emph[big bath] reduz depreciação futura e permite reverter provisões, o que eleva os lucros seguintes. B inverte o efeito. C está errada porque perdas e provisões não mudam o caixa das operações futuras.]),
  (q: [O mecanismo cuja limitação principal é trabalhar por amostragem e com base em informações preparadas pela própria empresa é:],
   a: [a revisão pelo regulador.], b: [a auditoria independente.], c: [a cláusula restritiva de um contrato de dívida.], r: "B",
   e: [O auditor testa amostras, usa dados do cliente e oferece segurança razoável. O regulador é limitado por recursos e atua muitas vezes depois do fato. A cláusula contratual pode, ela mesma, criar incentivo à manipulação.]),
  (q: [Segundo as regras da SEC, uma companhia que divulga lucro ajustado em documento arquivado deve:],
   a: [obter aprovação prévia da SEC para a definição usada.], b: [limitar os ajustes a itens que não afetam o caixa.], c: [apresentar a medida GAAP comparável com destaque igual ou maior e a conciliação.], r: "C",
   e: [Destaque igual ou maior, conciliação e explicação da utilidade são as exigências centrais. Não há aprovação prévia da definição, e as regras não limitam os ajustes a itens sem caixa, embora vedem chamar de não recorrente o que se repete.]),
  (q: [Em um ano, a receita de uma empresa cresce 8%, os recebíveis 31% e o CFO cai, enquanto o lucro líquido sobe. A explicação mais provável é:],
   a: [antecipação de receita com vendas forçadas a distribuidores.], b: [venda de recebíveis a um banco no fim do ano.], c: [aumento conservador da estimativa de perdas de crédito.], r: "A",
   e: [Vender antes do necessário eleva receita e recebíveis sem trazer caixa. A venda de recebíveis reduziria o saldo e aumentaria o CFO. Uma estimativa maior de perdas reduziria tanto os recebíveis líquidos quanto o lucro.]),
  (q: [Uma empresa tem ativos operacionais líquidos de \$640 milhões no início e \$760 milhões no fim do ano, e lucro líquido de \$84 milhões. O índice de accruals pelo balanço é mais próximo de:],
   a: [12,0%.], b: [17,1%.], c: [18,8%.], r: "B",
   e: [Variação de 120 sobre a média de 700: 17,1%. A alternativa A divide o lucro líquido pela média. A alternativa C usa o saldo inicial como denominador.]),
  (q: [Entre as escolhas a seguir, a mais agressiva é:],
   a: [encurtar a vida útil de equipamentos.], b: [ampliar a provisão de realização de ativos fiscais diferidos.], c: [reduzir a estimativa de perdas de crédito enquanto a economia piora.], r: "C",
   e: [Reduzir a perda esperada eleva o lucro atual e contraria o cenário. Encurtar a vida útil e aumentar a provisão de realização reduzem o lucro do período, logo são conservadoras.]),
  (q: [Uma empresa melhora o CFO do ano ao ampliar de 45 para 75 dias o prazo de pagamento a fornecedores. Para projetar os anos seguintes, o analista deve considerar mais provável que esse efeito:],
   a: [cresça na mesma proporção todos os anos.], b: [não se repita, pois resulta de mudança única no prazo.], c: [seja transferido para o fluxo de investimento.], r: "B",
   e: [O CFO melhora na passagem de 45 para 75 dias. Mantido o prazo novo, só o crescimento das compras traz fonte adicional, muito menor. Repetir o ganho exigiria alongar o prazo sem parar. A variação de fornecedores permanece no fluxo operacional.]),
))
