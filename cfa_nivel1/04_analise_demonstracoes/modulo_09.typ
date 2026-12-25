#import "../estilo.typ": *
#set table.cell(breakable: false)
== Módulo 9 --- Análise dos tributos sobre o lucro
#objetivos[
- Separar lucro contábil de lucro tributável, e despesa de tributos de tributos a pagar.
- Classificar diferenças em temporárias e permanentes e calcular ativos e passivos fiscais diferidos.
- Medir o efeito de uma mudança de alíquota e de uma provisão de realização sobre o resultado.
- Decidir como tratar um passivo fiscal diferido em índices de endividamento.
- Calcular e interpretar as alíquotas estatutária, efetiva e de caixa.
- Ler a reconciliação da alíquota e usá-la para projetar tributos.
]

A empresa mantém duas contas de lucro. Uma obedece às normas contábeis e serve ao investidor; a outra obedece à lei tributária e serve ao fisco. As duas partem das mesmas transações, mas reconhecem receitas e despesas em momentos diferentes e, em alguns itens, por valores que nunca se encontram. Os tributos diferidos existem para que a demonstração do resultado registre o tributo que corresponde ao lucro contábil, e não apenas o que foi pago no ano.

=== 9.1 Dois lucros e dois tributos

#table(columns: (1.25fr, 2.6fr), table.header([Termo], [Significado]),
  [Lucro contábil (#emph[accounting profit], #emph[pretax income])], [Lucro antes dos tributos na demonstração do resultado],
  [Lucro tributável (#emph[taxable income])], [Base sobre a qual a lei calcula o tributo do período],
  [Tributos a pagar (#emph[taxes payable])], [Obrigação corrente no balanço, resultado do lucro tributável vezes a alíquota, menos o que já foi pago],
  [Despesa de tributos (#emph[income tax expense])], [Linha do resultado: tributo corrente mais a variação líquida dos diferidos],
  [Base fiscal (#emph[tax base])], [Valor atribuído a um ativo ou passivo pela lei tributária],
)

$ "Despesa de tributos" = "tributo corrente" + Delta "DTL" - Delta "DTA" $

DTL é o passivo fiscal diferido (#emph[deferred tax liability]) e DTA é o ativo fiscal diferido (#emph[deferred tax asset]). A expressão vale para os diferidos que passam pelo resultado: os ligados a itens de OCI, como a reavaliação de imobilizado no IFRS, vão para OCI, e os criados em uma combinação de negócios ajustam o goodwill.

=== 9.2 Diferenças temporárias e permanentes

#definicao("diferença temporária")[
Diferença entre o valor contábil de um ativo ou passivo e a sua base fiscal, que se reverte no futuro (#emph[temporary difference]). É tributável quando aumentará o lucro tributável futuro, e gera DTL; é dedutível quando o reduzirá, e gera DTA.
]

#definicao("diferença permanente")[
Item que entra em um dos lucros e nunca no outro (#emph[permanent difference]), como multas não dedutíveis, juros isentos ou créditos tributários. Não se reverte, não gera tributo diferido e faz a alíquota efetiva se afastar da estatutária.
]

Para descobrir o sinal, compare o valor contábil com a base fiscal. A base fiscal de um ativo é o que ainda poderá ser deduzido quando ele for recuperado. A de um passivo é o valor contábil menos o que será dedutível no pagamento; no caso de receita recebida antecipadamente, é o valor contábil menos a parte que não será mais tributada.

#table(columns: (1.2fr, 1fr, 1fr), table.header([Relação], [Ativo], [Passivo]),
  [Valor contábil maior que a base fiscal], [DTL], [DTA],
  [Valor contábil menor que a base fiscal], [DTA], [DTL],
)

Casos frequentes:
- *Depreciação fiscal mais rápida*: o ativo vale mais na contabilidade que no fisco, e surge DTL.
- *Desenvolvimento ativado e deduzido de imediato*: base fiscal nula, e surge DTL.
- *Provisão para garantia dedutível só no pagamento*: passivo contábil com base fiscal nula, e surge DTA.
- *Receita antecipada tributada no recebimento*: a receita contábil virá depois, sem novo tributo, e surge DTA.
- *Perda por recuperabilidade ainda não dedutível*: ativo contábil abaixo da base fiscal, e surge DTA ou reduz-se um DTL existente.
- *Prejuízos fiscais a compensar* (#emph[tax loss carryforwards]): não há ativo contábil correspondente, mas há dedução futura, e surge DTA.

$ "DTL ou DTA" = "diferença temporária" times "alíquota esperada na reversão" $

#exemplo("nascimento e morte de um passivo fiscal diferido")[
A Sucupira compra por 1.200 um equipamento com vida contábil de quatro anos, depreciado em 300 por ano. O fisco permite deduzir 600 em cada um dos dois primeiros anos. O lucro antes da depreciação é 1.000 por ano e a alíquota é 25%.

#table(columns: (2fr, 1fr, 1fr, 1fr, 1fr), align: (left, right, right, right, right), table.header([], [Ano 1], [Ano 2], [Ano 3], [Ano 4]),
  [Lucro contábil], [700], [700], [700], [700],
  [Lucro tributável], [400], [400], [1.000], [1.000],
  [Tributo corrente (25%)], [100], [100], [250], [250],
  [Valor contábil final], [900], [600], [300], [0],
  [Base fiscal final], [600], [0], [0], [0],
  [Diferença temporária], [300], [600], [300], [0],
  [DTL final (25%)], [75], [150], [75], [0],
  [Variação do DTL], [+75], [+75], [−75], [−75],
  [*Despesa de tributos*], [*175*], [*175*], [*175*], [*175*],
)

A despesa é estável em 25% do lucro contábil. O caixa pago é menor no começo e maior no fim. Nos quatro anos, corrente e despesa somam os mesmos 700: a depreciação fiscal rápida adia o tributo, sem reduzi-lo. O ganho é o valor do dinheiro no tempo.
]

#fig("04_analise_demonstracoes/figuras/p2_diferido", [O passivo fiscal diferido da Sucupira cresce enquanto a dedução fiscal supera a depreciação contábil e desaparece quando a relação se inverte.])

A figura trata de um único ativo. Uma empresa que investe todo ano mais do que no anterior cria diferenças novas em volume maior que as revertidas, e o saldo do DTL cresce sem parar. Esse fato é a base da análise da seção 9.5.

=== 9.3 Mudança de alíquota

Diferidos são medidos pela alíquota esperada no período de reversão. No IFRS, usam-se alíquotas aprovadas ou substancialmente aprovadas (#emph[enacted or substantively enacted]) na data do balanço; no US GAAP, só as aprovadas em lei (#emph[enacted]). Quando a alíquota muda, os saldos são remensurados e o efeito vai à despesa do período. Os diferidos não são descontados a valor presente.

$ "Efeito na despesa" = ("DTL" - "DTA") times (t_"nova" - t_"antiga") / t_"antiga" $

A regra prática: alta de alíquota aumenta DTL e DTA; se a empresa tem DTL líquido, a despesa sobe e o lucro cai; se tem DTA líquido, ganha. A queda de alíquota faz o contrário.

#exemplo("alta de 25% para 30%")[
Uma empresa tem DTL de 150 e DTA de 60, ambos a 25%. As diferenças temporárias são 600 e 240. Com 30%, o DTL vai a 180 e o DTA a 72. O DTL líquido passa de 90 para 108, e a despesa aumenta 18. Pela fórmula, 90 × 5/25 = 18.

Se a nova alíquota já valesse no ano, com lucro tributável de 400 e sem outras variações, o corrente seria 120 e a despesa total 120 + 18 = 138.
]

#atencao[A alíquota da remensuração é a futura, da época da reversão, e não a do tributo corrente. Se a lei muda hoje para vigorar no próximo ano, o corrente deste ano usa a antiga e os diferidos já usam a nova.]

=== 9.4 Provisão de realização dos ativos fiscais diferidos

Um DTA só vale se houver lucro tributável futuro para absorver a dedução. No US GAAP, o DTA é registrado pelo valor bruto e reduzido por uma conta redutora, a provisão de realização (#emph[valuation allowance]), quando é mais provável que não, isto é, com probabilidade acima de 50%, que parte dele não será realizada. No IFRS, só se reconhece o DTA na medida em que seja provável haver lucro tributável suficiente, e o ajuste é feito direto no saldo.

Aumentar a provisão eleva a despesa de tributos e reduz lucro, ativo e patrimônio, *sem efeito no caixa*. Reduzi-la faz o inverso. Como a decisão depende de projeções da própria administração, é um instrumento possível de gestão de resultados.

#exemplo("a provisão e o que ela sinaliza")[
A Guabiroba tem prejuízos fiscais de 480 e alíquota de 25%, com DTA bruto de 120. A administração conclui que 30% não será aproveitado e constitui provisão de 36. O DTA líquido é 84. Se a provisão anterior era 10, a despesa do ano aumenta 26 e o lucro cai no mesmo valor.

No ano seguinte, com lucro antes dos tributos de 80 e tributo corrente nulo por compensação de prejuízos (uso de 80 × 25% = 20 do DTA), a empresa reverte 28 da provisão. A despesa é 0 + 20 − 28 = −8, um benefício. O lucro líquido, 88, supera o lucro antes dos tributos. A melhora de 28 não se repete.
]

A constituição de uma provisão grande é um aviso da própria administração de que espera pouco lucro. A sua ausência, em empresa com prejuízos seguidos, é um sinal de otimismo a investigar.

=== 9.5 Passivo fiscal diferido: dívida, patrimônio ou nada

O balanço chama o DTL de passivo, mas a sua natureza econômica depende da reversão.

- *Espera-se a reversão*, com pagamento futuro de tributo: trate como *passivo*. A rigor caberia descontá-lo, pois o pagamento é distante.
- *Não se espera a reversão no horizonte previsível*, como em uma empresa em crescimento que repõe ativos sempre: trate como *patrimônio*. O tributo não será pago tão cedo, e o lucro acumulado seria maior sem o diferido.
- *Valor ou época incertos demais*: exclua da dívida e do patrimônio.

#exemplo("três visões do mesmo balanço")[
A Copaíba tem dívidas de 800, DTL de 200 e patrimônio de 1.000.

#table(columns: (1.9fr, 1.7fr, 0.8fr), table.header([Tratamento do DTL], [Conta], [Passivo sobre patrimônio]),
  [Passivo], [(800 + 200)/1.000], [1,00],
  [Patrimônio], [800/(1.000 + 200)], [0,67],
  [Excluído dos dois], [800/1.000], [0,80],
)

A companhia expande a frota todo ano e o DTL cresce há uma década. O segundo tratamento é defensável, e a alavancagem parece menor que a divulgada.
]

O DTA pede cuidado parecido. Um saldo formado por provisões operacionais comuns é um benefício provável. Um saldo formado por prejuízos antigos de uma unidade deficitária pode não valer nada, e excluí-lo do patrimônio é prudente.

*Apresentação.* Diferidos são classificados como não circulantes nos dois padrões. DTA e DTL são compensados quando se referem à mesma autoridade tributária e há direito legal de compensar. O reconhecimento inicial do goodwill não gera DTL.

=== 9.6 Três alíquotas

$ "Alíquota efetiva" = "despesa de tributos" / "lucro antes dos tributos" $
$ "Alíquota de caixa" = "tributos pagos em caixa" / "lucro antes dos tributos" $

- A *alíquota estatutária* (#emph[statutory tax rate]) é a da lei no país-sede.
- A *alíquota efetiva* (#emph[effective tax rate], ETR) resume o que o resultado registra. Afasta-se da estatutária por diferenças permanentes, créditos, alíquotas de outros países, provisão de realização e mudança de lei.
- A *alíquota de caixa* (#emph[cash tax rate]) mostra o desembolso. Afasta-se da efetiva por diferenças temporárias e pelo calendário dos pagamentos.

A efetiva serve para projetar lucro líquido; a de caixa, para projetar fluxo de caixa. Se a alíquota de caixa fica abaixo da efetiva por muitos anos, a empresa está adiando tributos, e o DTL deve estar crescendo. É preciso perguntar por quanto tempo isso se sustenta.

#exemplo("da despesa ao pagamento")[
A Andiroba tem lucro antes dos tributos de 800, despesa de tributos de 176, da qual 26 é diferida, e tributos a pagar de 20 no início e 22 no fim do ano. A alíquota estatutária é 25%.

- Tributo corrente: 176 − 26 = 150.
- Tributo pago: 20 + 150 − 22 = 148.
- Alíquota efetiva: 176/800 = 22,0%.
- Alíquota de caixa: 148/800 = 18,5%.

Os 3,0 pontos entre estatutária e efetiva vêm de itens permanentes e afins, detalhados na próxima seção. Os 3,5 pontos entre efetiva e caixa vêm do diferimento (26) e do aumento do saldo a pagar (2).
]

#prova[Diferença temporária afasta a alíquota de caixa da efetiva. Diferença permanente afasta a efetiva da estatutária. Se a questão diz que a empresa usou depreciação acelerada só para fins fiscais, a efetiva não muda.]

=== 9.7 A reconciliação e as demais notas

As notas trazem três peças: a composição da despesa entre corrente e diferida; a composição dos DTA e DTL por origem, com a provisão de realização; e a reconciliação entre alíquota estatutária e efetiva (#emph[effective tax rate reconciliation]). No US GAAP, companhias abertas passaram a apresentar a reconciliação em valores e percentuais, por categorias definidas, em exercícios iniciados após 15 de dezembro de 2024, além de abrir os tributos pagos por jurisdição.

#exemplo("reconciliação da Andiroba")[
#table(columns: (2.6fr, 1fr, 1fr, 1.2fr), align: (left, right, right, left), table.header([Item], [Valor], [% do lucro], [Repete-se?]),
  [Tributo à alíquota estatutária: 800 × 25%], [200], [25,00%], [Sim],
  [Despesas não dedutíveis], [+10], [+1,25%], [Provável],
  [Lucros no exterior com alíquota menor], [−32], [−4,00%], [Depende da composição],
  [Crédito por pesquisa], [−14], [−1,75%], [Enquanto a lei durar],
  [Aumento da provisão de realização], [+12], [+1,50%], [Não],
  [*Despesa de tributos*], [*176*], [*22,00%*], [],
)

*Uso na projeção.* Sem o item que não se repete, a despesa seria 176 − 12 = 164, ou 20,5% do lucro. Se o lucro antes dos tributos previsto é 900, a despesa projetada é 184,5, e o lucro líquido 715,5. Com a alíquota divulgada, seria 702. Com a estatutária, 675.
]

Ao ler as peças em conjunto, pergunte:
+ O crescimento do lucro líquido veio do lucro antes dos tributos ou de uma alíquota menor? A queda da alíquota por evento isolado não merece ser projetada.
+ A composição geográfica do lucro está mudando? A alíquota efetiva é a média das alíquotas locais ponderada pelo lucro de cada país.
+ O DTL cresce por depreciação de ativos em expansão, o que é comum, ou por reconhecimento agressivo de receita ainda não tributada, o que é um alerta?
+ A provisão de realização acompanha as perspectivas descritas no relatório da administração?

O efeito sobre índices é direto. Uma alíquota efetiva menor aumenta a margem líquida e o ROE pelo fator tributário da análise DuPont (Módulo 11). Uma provisão de realização maior reduz lucro, patrimônio e ativo ao mesmo tempo, e eleva a alavancagem.

#mercado[No lucro real, a alíquota nominal usual no Brasil, fora do setor financeiro, é 34%: 25% de IRPJ, somado o adicional, e 9% de CSLL. Os juros sobre capital próprio são dedutíveis dentro de limites legais e aparecem com frequência na reconciliação como diferença permanente. Prejuízos fiscais não prescrevem, mas a compensação em cada período se limita, em regra, a 30% do lucro ajustado pelas adições e exclusões fiscais, o que alonga a realização do DTA. A norma é o CPC 32, equivalente ao IAS 12. Esses números não caem na prova.]

#resumo[
- Tributo corrente vem do lucro tributável; a despesa soma a ele a variação do DTL e subtrai a do DTA.
- Diferenças temporárias geram diferidos; permanentes geram alíquota efetiva diferente da estatutária.
- Ativo com contábil acima da base fiscal: DTL. Passivo com contábil acima da base: DTA.
- Alta de alíquota prejudica quem tem DTL líquido e favorece quem tem DTA líquido.
- Provisão de realização: menos lucro e ativo, sem efeito no caixa, e espaço para gestão de resultados.
- DTL que se reverte é passivo; que não se reverte, patrimônio; incerto, nenhum dos dois.
- Efetiva: despesa sobre lucro contábil. De caixa: tributo pago sobre lucro contábil.
- A reconciliação separa itens recorrentes dos isolados e sustenta a alíquota projetada.
]

#questoes((
  (q: [Uma empresa comprou por \$900 um ativo com vida contábil de três anos, depreciado em linha reta. Para fins fiscais, deduz \$600 no primeiro ano e \$300 no segundo. A alíquota é 20%. O passivo fiscal diferido ao fim do segundo ano é:],
   a: [\$0.], b: [\$60.], c: [\$120.], r: "B",
   e: [Valor contábil ao fim do ano 2: 300; base fiscal: 0; diferença de 300 × 20% = 60. Zero só ocorre no fim do ano 3, o que elimina a A. A alternativa C aplica 20% aos 600 deduzidos no primeiro ano, sem comparar com o valor contábil.]),
  (q: [Uma empresa provisiona \$50 milhões para garantias, dedutíveis só quando pagas. Supondo que haja lucro tributável futuro, essa provisão gera:],
   a: [uma diferença permanente, sem diferido.], b: [um passivo fiscal diferido.], c: [um ativo fiscal diferido.], r: "C",
   e: [O passivo contábil é 50 e a base fiscal é nula: a dedução virá no pagamento, e o benefício futuro é um DTA. Não é permanente, pois a dedução ocorrerá, o que elimina a A. A B teria a direção contrária, própria de ativos com valor contábil acima da base fiscal.]),
  (q: [Uma empresa tem passivo fiscal diferido de \$90 milhões e ativo fiscal diferido de \$30 milhões, calculados a 30%. A alíquota futura aprovada em lei cai para 25%. O efeito sobre a despesa de tributos do período, em milhões, é:],
   a: [redução de \$15.], b: [redução de \$10.], c: [aumento de \$10.], r: "B",
   e: [DTL líquido: 60. Efeito: 60 × (25 − 30)/30 = −10, redução da despesa. A alternativa A considera só o DTL: 90 × 5/30 = 15. A alternativa C troca o sinal, o que seria correto para um DTA líquido.]),
  (q: [Uma empresa sob US GAAP reduz a provisão de realização de seus ativos fiscais diferidos. O efeito mais provável no período é:],
   a: [aumento do lucro líquido, sem efeito no caixa.], b: [aumento do caixa operacional.], c: [redução do patrimônio líquido.], r: "A",
   e: [A redução da provisão diminui a despesa de tributos e aumenta lucro, ativo e patrimônio. O tributo pago ao fisco não se altera, o que elimina a B. O patrimônio sobe, o que elimina a C.]),
  (q: [Uma companhia em expansão contínua tem passivo fiscal diferido, originado de depreciação fiscal acelerada, que cresce todos os anos e não deve se reverter no horizonte previsível. Para calcular a alavancagem, o tratamento mais adequado é:],
   a: [somá-lo à dívida pelo valor contábil.], b: [excluí-lo da dívida e do patrimônio.], c: [somá-lo ao patrimônio líquido.], r: "C",
   e: [Se a reversão não é esperada, não haverá pagamento e o valor se assemelha a capital dos acionistas. A alternativa A serve quando a reversão é esperada. A alternativa B serve quando o valor ou a época da reversão são muito incertos, o que não é o caso descrito.]),
  (q: [Uma empresa apresenta lucro antes dos tributos de \$500 milhões, tributo corrente de \$95 milhões, tributos pagos de \$90 milhões, aumento do DTL de \$20 milhões e aumento do DTA de \$5 milhões. A alíquota efetiva é mais próxima de:],
   a: [18,0%.], b: [19,0%.], c: [22,0%.], r: "C",
   e: [Despesa: 95 + 20 − 5 = 110; 110/500 = 22,0%. A alternativa A é a alíquota de caixa, 90/500. A alternativa B usa só o tributo corrente, 95/500.]),
  (q: [Entre os fatores a seguir, o que mais provavelmente explica uma alíquota efetiva abaixo da estatutária é:],
   a: [depreciação acelerada usada apenas para fins fiscais.], b: [multas ambientais não dedutíveis.], c: [juros de títulos públicos isentos.], r: "C",
   e: [A receita isenta aumenta o lucro contábil e nunca é tributada: é diferença permanente que reduz a efetiva. A depreciação acelerada é temporária e afeta a alíquota de caixa, pois o diferido compensa o corrente na despesa. Multas não dedutíveis elevam a efetiva.]),
  (q: [Uma companhia prevê que 60% do lucro antes dos tributos virá de um país com alíquota de 30% e 40% de outro com alíquota de 15%. Sem outras diferenças, a alíquota efetiva prevista é:],
   a: [22,5%.], b: [24,0%.], c: [30,0%.], r: "B",
   e: [Média ponderada: 0,6 × 30% + 0,4 × 15% = 24,0%. A alternativa A é a média simples. A alternativa C ignora os lucros no segundo país.]),
  (q: [A reconciliação de uma empresa mostra alíquota estatutária de 25%, efeito de lucros no exterior de −3%, reversão isolada de provisão de realização de −6% e alíquota efetiva de 16%. A melhor estimativa para a alíquota efetiva do próximo ano é:],
   a: [16%.], b: [22%.], c: [25%.], r: "B",
   e: [Retira-se o item que não se repete: 16% + 6% = 22%, equivalente a 25% − 3%. A alternativa A projeta a reversão como permanente. A alternativa C despreza o efeito recorrente dos lucros no exterior.]),
  (q: [Um ativo intangível de desenvolvimento, ativado no IFRS e deduzido de imediato no fisco, tem valor contábil de \$80 milhões. A alíquota é 25%. O efeito no balanço é:],
   a: [passivo fiscal diferido de \$20 milhões.], b: [ativo fiscal diferido de \$20 milhões.], c: [nenhum diferido, por se tratar de diferença permanente.], r: "A",
   e: [Base fiscal nula e valor contábil de 80: diferença tributável de 80 × 25% = 20 de DTL. A amortização futura não será dedutível, então o tributo futuro será maior, e não menor, o que elimina a B. A diferença se reverte com a amortização, o que elimina a C.]),
))
