#import "../estilo.typ": *
= Métodos Quantitativos

Finanças é uma disciplina de comparações: um ativo contra outro, dinheiro hoje contra dinheiro amanhã, ganho provável contra perda possível. Os métodos quantitativos dão a linguagem dessas comparações. Esta apostila começa pela pergunta mais simples, "quanto rendeu?", e chega a modelos que estimam relações entre variáveis e simulam futuros possíveis.

O assunto tem dois papéis no programa. O primeiro é o peso próprio: de 11% a 14% da prova de 2027, o que corresponde a algo entre 20 e 25 das 180 questões. O segundo é o de base para quase todo o resto. Sem valor presente não há renda fixa nem avaliação de ações; sem covariância não há teoria de carteiras; sem ausência de arbitragem não há derivativos. Por isso vale estudar este volume no começo e voltar a ele na revisão final.

=== Mapa dos módulos

#table(columns: (auto, 1.5fr, 2fr),
  table.header([Módulo], [Tema], [Pergunta central]),
  [1], [Retornos de ativos e instrumentos], [O que é um retorno e de que é feita uma taxa exigida?],
  [2], [Tipos de retorno], [Qual média, qual base de tempo, antes ou depois de quê?],
  [3], [Comparação de desempenho e índices], [O gestor foi bem, e bem em relação a quê?],
  [4], [Valor do dinheiro no tempo], [Quanto valem hoje fluxos futuros?],
  [5], [Características estatísticas dos retornos], [Como resumir o passado de um ativo?],
  [6], [Distribuições de preços e retornos], [Como descrever o futuro incerto e atualizar crenças?],
  [7], [Estimação e testes de hipóteses], [O que uma amostra permite concluir?],
  [8], [Retorno e risco de uma carteira], [Como os ativos se combinam?],
  [9], [Simulação], [E se o futuro pudesse ser sorteado milhares de vezes?],
  [10], [Regressão linear simples], [Quanto uma variável explica da outra?],
  [11], [Introdução à ciência de dados financeiros], [O que dados massivos e aprendizado de máquina mudam?],
)

Os módulos 1 a 4 tratam de retornos e valor: são os mais mecânicos e os que mais rendem pontos com treino de calculadora. Os módulos 5 a 7 formam a base estatística, cada um apoiado no anterior. Os módulos 8 a 11 aplicam essa base a carteiras, simulações, regressões e dados.

=== Ligações com as outras apostilas

- *Economia*: o câmbio a termo do Módulo 4 reaparece como paridade de juros.
- *Ações*: os modelos de dividendos do Módulo 4 e a construção de índices do Módulo 3 são aprofundados.
- *Renda Fixa*: preço, rendimento e taxas a termo são retomados com convenções de mercado.
- *Derivativos*: a replicação do Módulo 4 é a origem de toda a precificação.
- *Construção de Carteiras*: os módulos 5, 6 e 8 fornecem o ferramental de risco e retorno.

=== Como estudar

*Leia o conceito antes da fórmula.* As questões raramente pedem só uma conta. Pedem a conta certa para a situação descrita, e as alternativas erradas são os resultados das contas trocadas.

*Refaça os exemplos com a calculadora na mão.* As aceitas na prova são a Texas Instruments BA II Plus (inclusive a versão Professional) e a Hewlett-Packard 12C (inclusive a Platinum e as edições comemorativas). Escolha uma e use só ela. Os quadros deste livro seguem a BA II Plus.

*Resolva as questões sem consultar o gabarito e leia as explicações mesmo quando acertar.* Elas dizem de qual erro nasce cada alternativa falsa, e reconhecer o erro economiza tempo na prova. A meta é cerca de um minuto e meio por questão.

*Guarde o vocabulário em inglês.* Os termos aparecem em itálico na primeira ocorrência e estão reunidos no glossário. O simulado final, escrito em inglês, serve para treinar a leitura.

*Atenção à notação decimal.* O texto usa vírgula decimal, como no Brasil. O simulado usa ponto, como na prova.
