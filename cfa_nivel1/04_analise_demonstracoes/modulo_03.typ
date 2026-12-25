#import "../estilo.typ": *
== Módulo 3 --- Análise do balanço patrimonial

#objetivos[
  - Explicar quando um intangível entra no balanço e como é mensurado depois.
  - Calcular o ágio de uma aquisição, com e sem participação de não controladores, e medir sua perda por desvalorização.
  - Classificar ativos e passivos financeiros e prever o efeito de cada classificação no lucro e no patrimônio.
  - Acompanhar o valor contábil de uma dívida emitida com desconto e reconhecer outros passivos não circulantes.
  - Montar balanços em base comum e calcular índices de liquidez e solvência, com atenção aos seus limites.
]

=== 3.1 O que o balanço mostra e o que não mostra

O balanço obedece à identidade $"Ativo" = "Passivo" + "Patrimônio líquido"$. *Ativo* é um recurso econômico controlado pela empresa em razão de eventos passados; *passivo* é uma obrigação presente, também nascida de eventos passados; *patrimônio líquido* é o interesse residual.

O patrimônio contábil não é o valor da empresa. Itens convivem no balanço com bases distintas: caixa a valor corrente, imobilizado a custo depreciado, certos títulos a valor justo. E recursos decisivos podem estar ausentes, como uma marca criada internamente, a equipe ou a base de usuários.

Itens *circulantes* (#emph[current]) devem ser realizados ou liquidados em até um ano ou dentro do ciclo operacional, o que for maior. A diferença entre ativo e passivo circulantes é o *capital de giro* (#emph[working capital]). As IFRS permitem apresentação *por ordem de liquidez* (#emph[liquidity-based presentation]) quando ela for mais útil, caso típico dos bancos.

=== 3.2 Ativos intangíveis

#definicao("ativo intangível identificável")[
  Ativo não monetário sem substância física que pode ser separado da empresa (vendido, licenciado) ou que nasce de direitos contratuais ou legais (#emph[identifiable intangible asset]). Patentes, licenças, marcas compradas e listas de clientes adquiridas são exemplos. O ágio *não* é identificável: só existe junto com o negócio.
]

O tratamento depende da origem:

#table(columns: (1.25fr, 1.6fr, 1.7fr),
  table.header([Origem], [Reconhecimento inicial], [Consequência para a análise]),
  [Comprado isoladamente], [Ativo, pelo custo (valor justo pago)], [Balanço reflete o gasto],
  [Desenvolvido internamente], [Em geral, despesa. IFRS: fase de desenvolvimento é ativo se cumpridos os critérios. US GAAP: despesa, salvo regras de software], [Ativo valioso pode não aparecer; ROA parece maior],
  [Adquirido em combinação de negócios], [Ativo, pelo valor justo, separado do ágio, mesmo que o vendedor não o registrasse], [Empresa que cresce por aquisição exibe mais intangíveis que a que cresce sozinha],
)

Marcas, títulos de publicações e listas de clientes *gerados internamente* são despesa também nas IFRS, assim como gastos de abertura, treinamento e propaganda.

Depois do reconhecimento, o que importa é a vida útil. *Vida definida* (#emph[finite life]): amortização sistemática e teste de recuperabilidade quando houver indício de perda. *Vida indefinida* (#emph[indefinite life]): sem amortização, com teste ao menos anual. "Indefinida" significa sem limite previsível, não infinita.

As IFRS admitem o *modelo de custo* e o *modelo de reavaliação*; este último só para intangíveis com mercado ativo, o que é raro. Os US GAAP usam apenas custo.

As notas informam, por classe, valores brutos, amortização acumulada, vidas úteis, amortização do período e perdas; os US GAAP também pedem a amortização estimada para os próximos cinco anos, insumo pronto para projeções.

#atencao[
  Alguns analistas excluem todos os intangíveis para obter o patrimônio tangível (#emph[tangible book value]). O procedimento padroniza a comparação, mas trata uma patente que gera royalties como se valesse zero. Melhor decidir item a item se há benefício econômico identificável.
]

=== 3.3 Ágio

O *ágio* (#emph[goodwill]) surge quando se paga por um negócio mais que o valor justo de seus ativos identificáveis líquidos. Pode refletir sinergias, equipe, crescimento esperado ou simplesmente preço excessivo.

$ "Ágio" = "Preço pago" - "Valor justo dos ativos identificáveis líquidos adquiridos" $

#exemplo("cálculo do ágio")[
  A Orla compra 100% da Restinga por \$~900 milhões. O patrimônio contábil da Restinga é \$~500 milhões. Na avaliação a valor justo, o imobilizado vale \$~80 milhões a mais que o registrado, há uma carteira de clientes não registrada de \$~120 milhões e um passivo contingente de \$~20 milhões. (Ignora-se o imposto diferido sobre os ajustes, que na prática também entra na conta.)

  Ativos líquidos a valor justo: $500 + 80 + 120 - 20 = 680$. Ágio: $900 - 680 = 220$ milhões.

  Quem subtraísse só o patrimônio contábil chegaria a \$~400 milhões e chamaria de ágio um imobilizado e uma carteira de clientes que têm vida própria, serão depreciados e amortizados e reduzirão lucros futuros.
]

Se o preço for *menor* que o valor justo líquido, há *compra vantajosa* (#emph[bargain purchase]): após rever as medições, o comprador reconhece um ganho imediato no resultado.

Quando a compra é de menos de 100%, há duas medidas:

- *ágio total* (#emph[full goodwill]): soma o valor justo da participação de não controladores (#emph[noncontrolling interest], NCI) ao preço pago e subtrai 100% dos ativos líquidos;
- *ágio parcial* (#emph[partial goodwill]): preço pago menos a fração adquirida dos ativos líquidos.

As IFRS permitem as duas, a cada transação. Os US GAAP exigem o ágio total.

#exemplo("aquisição de 80%")[
  Preço de \$~720 por 80%; valor justo da participação de 20% dos não controladores, \$~170; ativos líquidos a valor justo, \$~680.
  - Total: $720 + 170 - 680 = 210$.
  - Parcial: $720 - "0,80" times 680 = 176$.
  A diferença, \$~34, é o ágio dos não controladores, $170 - "0,20" times 680$. Com ágio total, ativo e patrimônio são maiores e o ROA é menor.
]

==== Perda por desvalorização do ágio

O ágio não é amortizado em nenhuma das duas normas (companhias fechadas americanas podem optar por amortizá-lo). É testado ao menos uma vez por ano, e a perda (#emph[impairment loss]) nunca é revertida.

- *IFRS*: compara o valor contábil da *unidade geradora de caixa* (#emph[cash-generating unit], CGU), com ágio, ao *valor recuperável* (#emph[recoverable amount]), que é o maior entre valor justo menos custos de alienação e valor em uso. A perda reduz primeiro o ágio e depois os demais ativos.
- *US GAAP*: compara o valor contábil da *unidade de reporte* (#emph[reporting unit]) ao seu *valor justo*. A perda é a diferença, limitada ao ágio.

#exemplo("a mesma unidade em duas normas")[
  Valor contábil de \$~950, dos quais \$~210 de ágio. Valor justo de \$~880, custos de alienação de \$~20 e valor em uso de \$~890.
  - US GAAP: $950 - 880 = 70$, inferior ao ágio; perda de \$~70.
  - IFRS: valor recuperável é o maior entre $880 - 20 = 860$ e 890, logo 890; perda de \$~60.
  A perda reduz lucro, ativo e patrimônio, *sem* efeito no caixa. No ano seguinte, com ativo menor, os índices de retorno e giro melhoram sozinhos.
]

O ágio é um terreno fértil para otimismo, porque o valor em uso depende de projeções da própria empresa. A nota deve revelar taxas de crescimento, de desconto e, nas IFRS, a sensibilidade do resultado. Uma perda não informa quanto valem hoje os ativos; confirma, com atraso, que o preço pago foi alto. Para comparar empresas, é comum calcular índices com e sem ágio e retirar a perda do lucro recorrente.

=== 3.4 Instrumentos financeiros

*Instrumento financeiro* (#emph[financial instrument]) é o contrato que cria um ativo financeiro para uma parte e um passivo ou patrimônio para outra: ações, títulos de dívida, recebíveis, derivativos.

Nas IFRS (IFRS 9), a classificação dos ativos de dívida depende de duas perguntas. Os fluxos contratuais são somente principal e juros? O *modelo de negócio* é manter para receber os fluxos, manter e também vender, ou negociar?

#table(columns: (1.2fr, 1.35fr, 1.35fr, 1.4fr),
  table.header([], [Custo amortizado], [Valor justo por OCI], [Valor justo pelo resultado]),
  [Sigla], [AC], [FVOCI], [FVTPL ou FVPL],
  [IFRS: dívida], [Receber os fluxos contratuais], [Receber fluxos *e* vender], [Demais casos; também por opção],
  [US GAAP: dívida], [#emph[Held-to-maturity] (HTM)], [#emph[Available-for-sale] (AFS)], [#emph[Trading]],
  [Ações], [Não se aplica], [Só IFRS, por escolha irrevogável], [Regra geral nas duas normas],
  [No balanço], [Custo amortizado], [Valor justo], [Valor justo],
  [Variação não realizada], [Não reconhecida], [OCI], [Lucro],
  [Juros], [Lucro], [Lucro], [Lucro],
)

*Derivativos* são mensurados a valor justo pelo resultado, salvo quando usados em contabilidade de hedge.

#exemplo("um título, três retratos")[
  A empresa paga \$~10.000 por um título ao par, cupom anual de 4%. Ao fim do ano recebe \$~400, e os juros de mercado subiram: o valor justo caiu para \$~9.700.

  #table(columns: (1.6fr, 1fr, 1fr, 1fr),
    table.header([\$], [AC], [FVOCI], [FVTPL]),
    [Título no balanço], [10.000], [9.700], [9.700],
    [Lucro antes do imposto], [400], [400], [100],
    [OCI], [0], [−300], [0],
    [Efeito no patrimônio], [400], [100], [100],
  )

  O investimento é o mesmo. A opção por valor justo pelo resultado leva a volatilidade para o lucro; por OCI, só para o patrimônio; a custo amortizado, para lugar nenhum além das notas.
]

*Quando o título é vendido.* Na dívida em FVOCI ou AFS, o ganho acumulado em OCI é transferido ao lucro, movimento chamado de *reciclagem* (#emph[recycling] ou #emph[reclassification]). Nas ações que uma empresa IFRS escolheu manter em FVOCI, o ganho *nunca* passa pelo lucro; apenas dividendos passam.

*Perdas de crédito.* As duas normas usam perdas *esperadas*. Nas IFRS há três estágios: perda esperada em 12 meses no início; perda para toda a vida se o risco aumentar de forma significativa; e, no terceiro, perda para toda a vida com juros sobre o valor líquido. Nos US GAAP, os ativos a custo amortizado recebem provisão para toda a vida desde o primeiro dia (modelo CECL), o que tende a antecipar perdas.

*Passivos financeiros* ficam em geral a custo amortizado. Derivativos e passivos de negociação vão a valor justo pelo resultado. Se a empresa opta por valor justo para a própria dívida, a parte da variação causada pela mudança no seu próprio risco de crédito vai para OCI. Sem essa regra, uma empresa em dificuldade mostraria lucro porque seus títulos perderam valor.

#prova[
  Decore pelos extremos: #emph[trading] afeta o lucro; #emph[held-to-maturity] ignora o mercado; #emph[available-for-sale] afeta OCI. Juros e dividendos vão ao lucro em todas. Se os juros de mercado caem, os títulos sobem, e o lucro maior aparece em FVTPL. As ações em US GAAP vão a valor justo pelo resultado; não há opção por OCI.
]

=== 3.5 Passivos não circulantes

*Dívida de longo prazo.* Na emissão, a dívida é registrada pelo valor recebido, líquido de custos de emissão. Depois, segue o *método da taxa efetiva* (#emph[effective interest method]): a despesa é a taxa de mercado *da emissão* aplicada ao valor contábil inicial, e a diferença para o cupom altera o valor contábil.

#exemplo("título emitido com desconto")[
  Título de \$~1.000, cupom anual de 6%, três anos, emitido quando o mercado exigia 8%.
  $ "Preço" = 60 / "1,08" + 60 / "1,08"^2 + "1.060" / "1,08"^3 = "948,46" $

  #table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr),
    table.header([Ano], [Valor inicial], [Despesa (8%)], [Cupom pago], [Desconto amortizado], [Valor final]),
    [1], [948,46], [75,88], [60,00], [15,88], [964,33],
    [2], [964,33], [77,15], [60,00], [17,15], [981,48],
    [3], [981,48], [78,52], [60,00], [18,52], [1.000,00],
  )

  A despesa cresce porque a dívida contábil cresce. Em um título com *prêmio* (#emph[premium]), cupom acima do mercado, ocorre o oposto: despesa menor que o cupom e valor contábil em queda até o valor de face.
]

Mudanças posteriores na taxa de mercado não alteram a dívida a custo amortizado; o valor justo fica nas notas. Se a empresa *recompra* o título antes do vencimento, há ganho ou perda igual ao valor contábil menos o preço pago. Recomprar o título do exemplo por \$~950 no fim do ano 1 gera ganho de $"964,33" - 950 = "14,33"$. A parcela que vence em doze meses passa ao circulante.

As notas sobre dívida estão entre as mais úteis do relatório: vencimentos por ano, taxas, garantias, cláusulas restritivas (#emph[covenants]), valor justo e linhas não usadas.

*Outros passivos não circulantes:*

- *Provisões* (#emph[provisions] nas IFRS; #emph[contingencies] e obrigações acumuladas nos US GAAP): obrigação presente, saída provável e valor estimável. "Provável" nas IFRS é mais que 50%; nos US GAAP, um grau mais alto. Se a saída for apenas possível, divulga-se em nota.
- *Obrigação de desmonte* (#emph[asset retirement obligation]): valor presente do gasto futuro, somado ao custo do ativo. Com desembolso de \$~500 em dez anos e taxa de 6%, o passivo inicial é $500 \/ "1,06"^10 = "279,20"$, e cresce \$~16,75 no primeiro ano por atualização, despesa que não consome caixa.
- *Arrendamentos* e *obrigações de pensão*: tratados no módulo 8.
- *Imposto diferido passivo* (#emph[deferred tax liability]): tratado no módulo 9. O analista avalia se é passivo de fato ou se, por não haver reversão à vista, se parece mais com patrimônio.
- *Receita diferida de longo prazo*: será quitada com serviço, não com caixa.

=== 3.6 Balanço em base comum e índices

No *balanço em base comum* (#emph[common-size balance sheet]), cada linha é dividida pelo ativo total. O retrato evidencia o modelo de negócio.

#fig("04_analise_demonstracoes/figuras/balanco_base_comum", [Balanço em base comum de duas empresas fictícias, em % do ativo total. O varejo vive de estoque e fornecedores; o software, de caixa, intangíveis e clientes que pagam adiantado. Faixas sem rótulo têm menos de 5%.])

#table(columns: (1.5fr, 1fr, 1fr, 1.5fr, 1fr, 1fr),
  table.header([Ativo (%)], [Ipê], [Nuvem], [Passivo e PL (%)], [Ipê], [Nuvem]),
  [Caixa e aplicações], [8], [35], [Fornecedores], [26], [5],
  [Contas a receber], [5], [14], [Receita diferida], [0], [20],
  [Estoques], [32], [0], [Dívida de curto prazo], [8], [2],
  [Outros circulantes], [3], [3], [Outros circulantes], [8], [3],
  [*Ativo circulante*], [*48*], [*52*], [*Passivo circulante*], [*42*], [*30*],
  [Imobilizado], [44], [6], [Dívida de longo prazo], [25], [10],
  [Ágio], [4], [28], [Outros não circulantes], [8], [2],
  [Outros intangíveis], [4], [12], [*Passivo total*], [*75*], [*42*],
  [Outros], [0], [2], [Patrimônio líquido], [25], [58],
  [*Total*], [*100*], [*100*], [*Total*], [*100*], [*100*],
)

Os índices de *liquidez* medem a capacidade de cumprir obrigações próximas; os de *solvência*, o peso do endividamento.

#table(columns: (1.35fr, 2.1fr, 0.8fr, 0.8fr),
  table.header([Índice], [Fórmula], [Ipê], [Nuvem]),
  [Liquidez corrente (#emph[current ratio])], [Ativo circulante / passivo circulante], [1,14], [1,73],
  [Liquidez seca (#emph[quick ratio])], [(Caixa + aplicações de curto prazo + recebíveis) / passivo circulante], [0,31], [1,63],
  [Liquidez imediata (#emph[cash ratio])], [(Caixa + aplicações de curto prazo) / passivo circulante], [0,19], [1,17],
  [Dívida total sobre patrimônio (#emph[debt-to-equity])], [Dívida total / patrimônio], [1,32], [0,21],
  [Dívida sobre ativo (#emph[debt-to-assets])], [Dívida total / ativo], [0,33], [0,12],
  [Alavancagem (#emph[financial leverage])], [Ativo / patrimônio], [4,00], [1,72],
)

*Dívida total* inclui a de curto e a de longo prazo que rende juros, sem fornecedores. Há ainda a dívida de longo prazo sobre patrimônio (#emph[long-term debt-to-equity]), que na Ipê é 1,00.

#exemplo("lendo as duas empresas")[
  A liquidez seca de 0,31 da Ipê assustaria em uma indústria. No varejo alimentar, porém, a venda é à vista, o estoque gira em semanas e o fornecedor espera: a operação é financiada por terceiros sem juros. O risco aparece se o giro cair.

  Na Nuvem, dois terços do passivo circulante são receita diferida, que se paga entregando software. Sem ela, a liquidez corrente seria $52 \/ 10 = "5,20"$. Já o patrimônio de 58% encolhe para 18% quando se retiram 40 pontos de ágio e intangíveis; na Ipê, de 25% para 17%. Em termos de base tangível, as duas empresas são parecidas. A solidez da Nuvem depende de as aquisições valerem o que foi pago.
]

*Limites.* O balanço é a foto de um dia, e a empresa pode arrumar a sala antes da foto, pagando fornecedores com caixa no fim do ano. Quando a liquidez corrente é maior que 1, pagar passivo circulante com caixa *aumenta* o índice: de $200 \/ 100 = "2,0"$ para $150 \/ 50 = "3,0"$. Métodos contábeis, setor, sazonalidade e estágio do negócio também explicam diferenças. Por isso, comparam-se empresas do mesmo setor e vários anos.

#prova[
  O cálculo costuma incluir uma distração: estoques e despesas antecipadas não entram na liquidez seca. Verifique também se o enunciado pede dívida *total* ou apenas de longo prazo, e se passivos sem juros devem entrar. Em base comum do balanço, o divisor é o ativo total; na do resultado, a receita.
]

#resumo[
  - Balanço combina bases de mensuração; patrimônio contábil não é valor de mercado.
  - Intangível comprado é ativo; gerado internamente é, em regra, despesa; adquirido com o negócio é ativo separado do ágio.
  - Ágio é o preço menos o valor justo dos ativos identificáveis líquidos, não menos o patrimônio contábil.
  - Ágio não é amortizado, é testado todo ano, e sua perda não se reverte.
  - FVTPL leva a variação ao lucro; FVOCI, ao patrimônio; custo amortizado não a registra.
  - Ações em FVOCI, só nas IFRS, sem reciclagem.
  - Na dívida com desconto, despesa maior que cupom e valor contábil crescente.
  - Base comum revela o modelo de negócio; liquidez e solvência só fazem sentido no contexto do setor.
]

#questoes((
  (q: [Uma empresa paga \$~640 milhões por 100% de outra, cujo patrimônio contábil é \$~400 milhões. O imobilizado vale \$~60 milhões acima do contábil, há tecnologia não registrada de \$~90 milhões e passivo contingente de \$~10 milhões. Sem efeitos fiscais, o ágio, em milhões, é mais próximo de:],
   a: [\$~100.], b: [\$~180.], c: [\$~240.], r: "A",
   e: [Ativos líquidos: 400 + 60 + 90 − 10 = 540. Ágio: 640 − 540 = 100. A alternativa B considera só o ajuste do imobilizado. A alternativa C subtrai apenas o patrimônio contábil.]),
  (q: [Uma farmacêutica gasta \$~50 milhões na fase de desenvolvimento, com todos os critérios de capitalização das IFRS atendidos. Em comparação com os US GAAP, seu balanço em IFRS terá, no ano:],
   a: [mesmo ativo, pois os dois padrões exigem despesa.],
   b: [ativo e patrimônio maiores.],
   c: [ativo maior e patrimônio menor.], r: "B",
   e: [Nas IFRS, o gasto vira ativo e o lucro do ano é maior, o que eleva o patrimônio. A alternativa A vale para a fase de pesquisa. A alternativa C é incoerente: um ativo reconhecido em lugar de despesa aumenta o patrimônio.]),
  (q: [Em US GAAP, uma unidade de reporte tem valor contábil de \$~700 milhões, incluindo ágio de \$~45 milhões, e valor justo de \$~640 milhões. A perda de ágio, em milhões, é mais próxima de:],
   a: [\$~15.], b: [\$~45.], c: [\$~60.], r: "B",
   e: [O excesso é 700 − 640 = 60, mas a perda se limita ao ágio, 45. A alternativa A é a diferença entre os dois números. A alternativa C esquece o limite.]),
  (q: [Uma empresa compra por \$~5.000 um título de dívida com cupom de 4% ao ano e o classifica em FVOCI. Ao fim do ano, o valor justo é \$~4.880. O efeito no lucro antes do imposto, sem considerar perdas de crédito, é mais próximo de:],
   a: [\$~80.], b: [\$~200.], c: [\$~320.], r: "B",
   e: [Só os juros, 200, vão ao lucro; a queda de 120 vai para OCI. A alternativa A seria o resultado em FVTPL. A alternativa C soma a queda como se fosse ganho.]),
  (q: [Uma empresa emite por \$~4.827 um título de \$~5.000 com cupom anual de 5%, quando a taxa de mercado é 6%. O valor contábil ao fim do primeiro ano é mais próximo de:],
   a: [\$~4.787.], b: [\$~4.827.], c: [\$~4.867.], r: "C",
   e: [Despesa: 4.827 × 6% = 289,6. Cupom: 250. O desconto amortizado, 39,6, soma-se ao valor contábil: 4.867. A alternativa A subtrai, como em título com prêmio. A alternativa B ignora a amortização.]),
  (q: [Uma empresa que reporta em IFRS escolheu manter ações de outra companhia em FVOCI e as vende com ganho. O ganho acumulado:],
   a: [não passa pelo lucro líquido.],
   b: [é reclassificado de OCI para o lucro líquido.],
   c: [é diferido e amortizado.], r: "A",
   e: [Para ações em FVOCI não há reciclagem; o ganho permanece no patrimônio. A alternativa B vale para títulos de dívida em FVOCI. A alternativa C não corresponde a nenhum tratamento previsto.]),
  (q: [Dados: caixa 40, aplicações de curto prazo 30, contas a receber 80, estoques 110, despesas antecipadas 10 e passivo circulante 120. A liquidez seca é mais próxima de:],
   a: [0,58.], b: [1,25.], c: [2,25.], r: "B",
   e: [(40 + 30 + 80)/120 = 1,25. A alternativa A exclui os recebíveis e é a liquidez imediata. A alternativa C inclui estoques e despesas antecipadas e é a liquidez corrente.]),
  (q: [Uma empresa de assinaturas tem liquidez corrente de 0,9, e metade do passivo circulante é receita diferida. A interpretação mais adequada é que:],
   a: [a empresa terá de captar dívida para honrar o passivo circulante.],
   b: [a receita diferida deveria ser somada ao ativo circulante.],
   c: [a pressão sobre o caixa é menor do que o índice sugere.], r: "C",
   e: [Receita diferida é liquidada com a prestação do serviço, a um custo em geral menor que o saldo. A alternativa A trata todo o passivo como pagamento em dinheiro. A alternativa B muda a natureza da conta, que é obrigação.]),
  (q: [Uma dívida com valor contábil de \$~970 mil é recomprada por \$~985 mil antes do vencimento. A empresa reconhece:],
   a: [ganho de \$~15 mil.], b: [nenhum efeito no resultado.], c: [perda de \$~15 mil.], r: "C",
   e: [Pagou mais que o valor contábil da obrigação extinta: perda de 15. A alternativa A inverte o sinal. A alternativa B valeria se o preço fosse igual ao valor contábil.]),
  (q: [Duas empresas do mesmo setor têm ativos físicos semelhantes, mas o ágio responde por 3% do ativo de uma e 38% do ativo da outra. A explicação mais provável é que a segunda:],
   a: [tenha crescido por meio de aquisições.],
   b: [tenha investido mais em marcas próprias.],
   c: [amortize o ágio mais lentamente.], r: "A",
   e: [Ágio só nasce em combinações de negócios. Marcas criadas internamente (B) não são ativadas nem geram ágio. O ágio não é amortizado (C) por companhias abertas em nenhuma das duas normas.]),
))
