#import "../estilo.typ": *
#set table.cell(breakable: false)
== Módulo 8 --- Tópicos em passivos de longo prazo e patrimônio líquido
#objetivos[
- Montar a tabela de amortização de um arrendamento e mostrar seus efeitos nas demonstrações do arrendatário, no IFRS e no US GAAP.
- Classificar arrendamentos do ponto de vista do arrendador e apurar o seu resultado em cada classe.
- Explicar por que um plano de contribuição definida gera só despesa, enquanto um plano de benefício definido gera ativo ou passivo.
- Calcular a despesa de remuneração em ações liquidada com instrumentos de patrimônio ou em caixa.
- Localizar nas notas os dados que permitem refazer índices de endividamento.
]

Empréstimos e títulos são os passivos de longo prazo mais visíveis. Há, porém, outros compromissos que funcionam como dívida e exigem mais leitura: o contrato de arrendamento, a promessa de aposentadoria e o pagamento de empregados com ações. Nos três casos a contabilidade precisa medir hoje uma obrigação que se estende por muitos anos.

=== 8.1 Arrendamentos: o que são e por que existem

#definicao("arrendamento")[
Contrato (#emph[lease]) que transfere o direito de controlar o uso de um ativo identificado por um período, em troca de pagamento. O #emph[lessee] é o arrendatário, que usa o ativo; o #emph[lessor] é o arrendador, que o cede.
]

Há arrendamento quando o ativo é identificado, o cliente fica com substancialmente todos os benefícios do uso e decide como e para que o ativo é usado. Um contrato de transporte em que o fornecedor escolhe qualquer caminhão da frota é serviço, não arrendamento.

Para o arrendatário, as vantagens são exigir pouco desembolso inicial, ter taxa muitas vezes menor que a de um empréstimo sem garantia, porque o arrendador pode retomar o ativo, e transferir ao arrendador o risco de obsolescência. O arrendamento financia quase todo o valor do bem e, por isso, é economicamente uma dívida com garantia.

=== 8.2 O arrendatário no IFRS

No IFRS existe um modelo único. No início do contrato, o arrendatário reconhece um *passivo de arrendamento* (#emph[lease liability]), igual ao valor presente dos pagamentos, e um *ativo de direito de uso* (#emph[right-of-use asset], ROU), igual ao passivo mais pagamentos antecipados e custos diretos iniciais, menos incentivos recebidos do arrendador. A taxa é a implícita no contrato (#emph[rate implicit in the lease]) ou, se não puder ser determinada, a taxa incremental de captação do arrendatário (#emph[incremental borrowing rate]).

Depois, o ativo é amortizado, em geral em linha reta, e o passivo segue o método dos juros efetivos. Cada pagamento se divide em juros e principal:

$ "Juros"_t = "passivo inicial"_t times r , quad "principal"_t = "pagamento"_t - "juros"_t $

Ficam dispensados desse registro, por opção, os contratos de até 12 meses e, só no IFRS, os de ativos de baixo valor quando novos, como computadores e móveis pequenos. Nesses casos, o pagamento é despesa em linha reta.

#exemplo("tabela de um arrendamento de quatro anos")[
A Manacá arrenda um equipamento por quatro pagamentos anuais de \$10.000, ao fim de cada ano, com taxa de 8%. O valor presente é 10.000 × 3,31213 = 33.121,27, que é o valor inicial do passivo e do direito de uso. A amortização do direito de uso é 33.121,27/4 = 8.280,32 por ano.

#table(columns: (0.6fr, 1.2fr, 1fr, 1fr, 1.2fr, 1.3fr), align: (center, right, right, right, right, right), table.header([Ano], [Passivo inicial], [Juros 8%], [Principal], [Passivo final], [Despesa total]),
  [1], [33.121,27], [2.649,70], [7.350,30], [25.770,97], [10.930,02],
  [2], [25.770,97], [2.061,68], [7.938,32], [17.832,65], [10.341,99],
  [3], [17.832,65], [1.426,61], [8.573,39], [9.259,26], [9.706,93],
  [4], [9.259,26], [740,74], [9.259,26], [0,00], [9.021,06],
)

A despesa total é a amortização mais os juros. Ela é maior no começo e menor no fim, e soma 40.000, exatamente os pagamentos. No fim do ano 1, o direito de uso vale 33.121,27 − 8.280,32 = 24.840,95, abaixo do passivo de 25.770,97.
]

#calculadora[
Valor presente: `4 [N]  8 [I/Y]  10000 [+/-] [PMT]  0 [FV]  [CPT] [PV]` devolve 33.121,27. Para a tabela, `[2nd] [AMORT]` com P1 = 1 e P2 = 1 mostra saldo, principal e juros do primeiro ano. Pagamentos no início do período pedem o modo BGN.
]

=== 8.3 O arrendatário no US GAAP

O US GAAP também leva os dois elementos ao balanço, mas separa os contratos em *financeiros* (#emph[finance leases]) e *operacionais* (#emph[operating leases]). O contrato é financeiro se atende a pelo menos um de cinco critérios:

+ a propriedade passa ao arrendatário ao final;
+ há opção de compra cujo exercício é razoavelmente certo;
+ o prazo cobre a maior parte da vida econômica restante do ativo (75% é uma referência aceita);
+ o valor presente dos pagamentos, com o valor residual garantido pelo arrendatário, equivale a substancialmente todo o valor justo (90% é a referência usual);
+ o ativo é tão especializado que não teria uso alternativo para o arrendador.

O financeiro é contabilizado como no IFRS. No operacional, o passivo segue a mesma tabela, mas a demonstração do resultado mostra uma *despesa única e linear*, dentro das despesas operacionais. Para que juros e amortização somem um valor constante, a redução do direito de uso é calculada por diferença: despesa linear menos juros. No exemplo da Manacá, ela é 10.000 − 2.649,70 = 7.350,30 no ano 1, igual ao principal, e o direito de uso acompanha o passivo.

#fig("04_analise_demonstracoes/figuras/p2_arrendamento", [Arrendamento da Manacá. À esquerda, a despesa total por ano nos dois modelos; à direita, o direito de uso no modelo financeiro cai em linha reta e fica abaixo do passivo.])

#table(columns: (1.5fr, 1.35fr, 1.35fr), table.header([Ano 1 da Manacá], [IFRS e financeiro no US GAAP], [Operacional no US GAAP]),
  [Despesa operacional de arrendamento], [Nenhuma], [10.000,00],
  [Amortização do direito de uso], [8.280,32], [Embutida na despesa única],
  [Juros], [2.649,70], [Embutidos na despesa única],
  [Efeito no EBITDA], [0], [−10.000,00],
  [Efeito no EBIT], [−8.280,32], [−10.000,00],
  [Efeito no lucro antes dos tributos], [−10.930,02], [−10.000,00],
  [Principal no fluxo de caixa], [Financiamento: −7.350,30], [Operacional],
  [Juros no fluxo de caixa], [US GAAP: operacional. IFRS: ver a nota abaixo], [Operacional],
)

*Juros pagos no IFRS.* O IAS 7 permitia classificá-los como operacionais ou de financiamento. Com a adoção do IFRS 18, obrigatória para exercícios iniciados a partir de 1º de janeiro de 2027, a escolha acaba para as empresas em geral, e os juros pagos passam ao financiamento. Entidades cuja atividade principal é financiar clientes ou investir têm regras próprias.

#prova[Comparado ao operacional do US GAAP, o tratamento financeiro dá, no início do contrato: EBITDA maior, EBIT maior, lucro líquido menor, CFO maior e CFF menor. O passivo é o mesmo nos dois. Como o direito de uso cai mais depressa no financeiro, o patrimônio fica um pouco menor. No total do contrato, despesa e caixa se igualam.]

#atencao[Comparar o EBITDA de uma empresa sob IFRS com o de outra sob US GAAP, ambas com muitas lojas arrendadas e a segunda com contratos classificados como operacionais, favorece a primeira por construção. Para igualar, some a despesa de arrendamento operacional ao EBITDA da segunda e inclua o passivo de arrendamento na dívida das duas.]

=== 8.4 O arrendador

No arrendador, os dois padrões mantêm classes distintas, conforme quem fica com os riscos e benefícios da propriedade.

#table(columns: (1.1fr, 1.5fr, 1.5fr), table.header([Classe], [Quando se aplica], [Contabilização]),
  [Financeiro (IFRS)], [Transfere substancialmente todos os riscos e benefícios], [Baixa o ativo, reconhece o investimento líquido no arrendamento e receita de juros],
  [#emph[Sales-type] (US GAAP)], [Atende a qualquer um dos cinco critérios vistos], [Igual ao financeiro; lucro de venda reconhecido no início],
  [#emph[Direct financing] (US GAAP)], [Não atende aos cinco critérios, mas pagamentos e garantia residual de terceiro cobrem substancialmente todo o valor justo, e o recebimento é provável], [Baixa o ativo; eventual lucro inicial é diferido e entra como juros],
  [Operacional (ambos)], [Demais casos], [Mantém o ativo e o deprecia; receita de aluguel, em geral linear],
)

O investimento líquido (#emph[net investment in the lease]) é o valor presente dos pagamentos a receber mais o do valor residual. No arrendador, portanto, a classificação ainda muda o balanço: no operacional, o bem continua registrado como imobilizado.

No fluxo de caixa, o US GAAP classifica como operacionais os recebimentos do arrendador nas três classes. A exceção é o principal recebido por instituições financeiras, que vai para investimento. O IFRS não traz regra específica para o arrendador, e o usual, quando arrendar é o negócio da empresa, é também o fluxo operacional.

#exemplo("o mesmo contrato visto pelo fabricante")[
O fabricante do equipamento da Manacá o tem em estoque por 30.000. O valor justo é 33.121,27, a vida útil é de quatro anos e o valor residual é nulo.

*Como arrendamento financeiro.* No início há lucro de venda de 33.121,27 − 30.000 = 3.121,27. Os juros são os da tabela: 2.649,70 no ano 1 e 6.878,73 no total. Resultado de quatro anos: 3.121,27 + 6.878,73 = 10.000.

*Se fosse operacional.* A receita seria 10.000 por ano e a depreciação 30.000/4 = 7.500, com lucro de 2.500 por ano e 10.000 no total.

O lucro acumulado é o mesmo. A classificação financeira antecipa resultado, e por isso merece atenção em empresas que vendem por meio de arrendamento.
]

=== 8.5 Benefícios pós-emprego

==== Contribuição definida
No plano de contribuição definida (#emph[defined contribution plan], DC), a empresa deposita um valor combinado em conta do empregado e nada mais deve. A despesa é a contribuição do período. Só há passivo se a contribuição devida ainda não foi paga. O risco de investimento é do empregado.

==== Benefício definido
No plano de benefício definido (#emph[defined benefit plan], DB), a empresa promete um pagamento futuro, em geral ligado a salário e tempo de serviço. O risco de investimento, de longevidade e de juros fica com ela. A obrigação é o valor presente dos benefícios já ganhos pelos empregados, estimado com hipóteses atuariais: taxa de desconto, crescimento salarial, rotatividade e mortalidade. O IFRS a chama de #emph[defined benefit obligation]\; o US GAAP, de #emph[projected benefit obligation], PBO.

$ "Situação do plano" = "valor justo dos ativos do plano" - "obrigação de benefício definido" $

O balanço mostra só o saldo (#emph[funded status]): passivo líquido se a obrigação supera os ativos, ativo líquido no caso contrário, este sujeito a um teto no IFRS. A variação anual do saldo, exceto a causada por contribuições, é o custo econômico do plano, dividido entre resultado e OCI.

#table(columns: (1.25fr, 1.5fr, 1.6fr), table.header([Componente], [IFRS], [US GAAP]),
  [Custo do serviço corrente (#emph[current service cost])], [Resultado], [Resultado, na linha de pessoal, dentro do lucro operacional],
  [Custo do serviço passado, por mudança no plano], [Resultado, de imediato], [OCI, com amortização posterior no resultado],
  [Juros], [Resultado: taxa de desconto × saldo líquido], [Resultado: juros sobre a obrigação, fora do lucro operacional],
  [Retorno dos ativos], [Embutido nos juros líquidos, à taxa de desconto], [Retorno *esperado* no resultado, reduzindo a despesa],
  [Ganhos e perdas atuariais; diferença entre retorno efetivo e o usado no resultado], [OCI, na remensuração (#emph[remeasurement]); nunca volta ao resultado], [OCI, com amortização posterior no resultado, ou resultado imediato],
)

#exemplo("um ano do plano da Umburana")[
Em milhões: obrigação inicial 500, ativos iniciais 420, taxa de desconto 6%. No ano: custo do serviço 32, contribuições 40, benefícios pagos 25, perda atuarial 18 e retorno efetivo dos ativos 33. As contribuições e os benefícios ocorrem no fim do ano.

- Obrigação final: 500 + 32 + 30 (juros) + 18 − 25 = 555.
- Ativos finais: 420 + 33 + 40 − 25 = 468.
- Passivo líquido: 80 no início e 555 − 468 = 87 no fim.

*IFRS.* No resultado: 32 + 6% × 80 = 36,8. Em OCI: perda atuarial de 18, menos o retorno acima da taxa de desconto, 33 − 25,2 = 7,8; remensuração negativa de 10,2.

*US GAAP*, com retorno esperado de 7,5% (31,5) e sem amortizações: no resultado, 32 + 30 − 31,5 = 30,5. Em OCI, 18 − (33 − 31,5) = 16,5 de perda.

Conferência: nos dois casos o custo total é 47,0 (36,8 + 10,2 = 30,5 + 16,5) e o saldo fecha: 80 + 47 − 40 = 87.
]

O exemplo mostra a escolha que mais preocupa: no US GAAP, elevar o retorno esperado reduz a despesa sem que nada mude no plano. Nos dois padrões, uma taxa de desconto maior reduz a obrigação. Hipóteses otimistas são, portanto, retorno esperado e taxa de desconto altos e crescimento salarial baixo.

=== 8.6 Remuneração em ações

Pagar com ações (#emph[share-based compensation] ou #emph[stock-based compensation]) alinha empregados e acionistas, retém pessoas e poupa caixa. O custo recai sobre os acionistas, pela diluição. O alinhamento é imperfeito: opções limitam a perda do gestor e podem estimular risco excessivo, enquanto ações entregues a quem tem pouca influência no preço podem não motivar.

#definicao("remuneração liquidada com ações")[
Pagamento em instrumentos de patrimônio (#emph[equity-settled]), como opções (#emph[stock options]), ações restritas (#emph[restricted stock]) e unidades de ações restritas (#emph[restricted stock units], RSUs). Mede-se pelo valor justo na *data de concessão* (#emph[grant date]), apropriado como despesa ao longo do período de aquisição do direito (#emph[vesting period]), com crédito no patrimônio.
]

O valor justo de ações é baseado no preço de mercado. O de opções vem de um modelo, cujas entradas são preço da ação, preço de exercício, prazo esperado, volatilidade, dividendos e taxa livre de risco. Volatilidade ou prazo subestimados reduzem a despesa. Depois da concessão, mudanças no preço da ação *não* alteram a despesa. O que se revisa é a quantidade que deve ser adquirida, por saídas de empregados ou metas de desempenho não ligadas ao mercado.

Quando a liquidação é em *dinheiro* (#emph[cash-settled]), como nos direitos sobre valorização de ações (#emph[stock appreciation rights], SARs, pagos em caixa) e nas ações fantasma (#emph[phantom stock]), surge um passivo, remensurado a valor justo em cada balanço até o pagamento.

#exemplo("opções com revisão de saídas")[
A Umburana concede 600.000 opções de valor justo unitário \$5,00, com aquisição em três anos. Espera perder 10% delas por saída de empregados. A despesa prevista é 600.000 × 0,90 × 5 = 2.700.000, ou 900.000 por ano.

No fim do ano 2, a previsão de perda sobe para 15%. A despesa acumulada deve ser 600.000 × 0,85 × 5 × 2/3 = 1.700.000. Como 900.000 já foram lançados, o ano 2 recebe 800.000. Se a previsão se confirma, o ano 3 recebe 2.550.000 − 1.700.000 = 850.000.

O lançamento de cada ano aumenta a despesa e o capital adicional integralizado no mesmo valor. O patrimônio total só se altera pelo efeito tributário, e não há saída de caixa: no fluxo operacional indireto, a despesa é somada de volta ao lucro.
]

No US GAAP, a empresa pode estimar as perdas, como acima, ou reconhecê-las quando ocorrem. O IFRS exige a estimativa.

#atencao[O fluxo operacional de quem paga muito em ações parece forte porque um salário foi trocado por diluição. Se a empresa recompra ações para compensar a emissão, o dinheiro sai, mas aparece em financiamento. Trate a remuneração em ações como custo recorrente e desconfie de lucros ajustados que a excluem.]

#mercado[O arrendamento segue o CPC 06 (R2), equivalente ao IFRS 16; benefícios a empregados seguem o CPC 33 (R1); pagamentos em ações, o CPC 10 (R1). Fundos de pensão de estatais e de empresas privatizadas deram ao investidor brasileiro casos relevantes de déficit atuarial.]

=== 8.7 Apresentação, divulgação e ajustes do analista

#table(columns: (1.1fr, 2.7fr), table.header([Item], [O que procurar nas notas]),
  [Dívida], [Taxas nominais e efetivas, cronograma de vencimentos, garantias, cláusulas restritivas (#emph[covenants]), valor justo; a parte que vence em 12 meses fica no circulante],
  [Arrendamento], [Direitos de uso por classe, amortização, juros, pagamentos de curto prazo, baixo valor e variáveis, saída total de caixa, análise de vencimentos sem desconto; no US GAAP, também prazo e taxa médios, e passivos operacionais separados dos financeiros],
  [Arrendador], [Receita por tipo, recebimentos futuros por ano, gestão do risco residual],
  [Pensões], [Conciliação da obrigação e dos ativos, composição da carteira, hipóteses atuariais, sensibilidade (no IFRS), contribuições e pagamentos previstos],
  [Pagamento em ações], [Condições dos planos, quantidade e preço das opções em circulação, exercidas e perdidas, modelo e hipóteses de valor justo, despesa total],
)

#exemplo("alavancagem com todos os compromissos")[
Uma rede de hospitais tem dívida financeira de 900, passivo de arrendamento de 260, déficit de pensão de 120, patrimônio de 1.000 e EBITDA de 400, este já sem a despesa de arrendamento. A alíquota é 25%, e as contribuições para cobrir o déficit são dedutíveis.

- Dívida sobre EBITDA simples: 900/400 = 2,25.
- Déficit de pensão após tributos: 120 × 0,75 = 90.
- Dívida ajustada: 900 + 260 + 90 = 1.250, ou 3,125 vezes o EBITDA. A razão dívida sobre patrimônio vai de 0,90 para 1,25.

O EBITDA do denominador precisa ser coerente com o numerador: se o passivo de arrendamento entra na dívida, a despesa correspondente tem de estar fora do EBITDA.
]

#prova[Os enunciados pedem com frequência: a parte do pagamento que é juros no segundo ano; o que muda no EBITDA e no CFO entre financeiro e operacional; onde ficam os ganhos atuariais; e o efeito de subir a taxa de desconto. Em remuneração por ações, a armadilha é recalcular a despesa quando o preço da ação muda depois da concessão.]

#resumo[
- IFRS: modelo único para o arrendatário, com passivo, direito de uso, amortização e juros. US GAAP: financeiro igual ao IFRS e operacional com despesa linear única.
- Financeiro: despesa maior no início, EBITDA e CFO maiores, principal em financiamento.
- Arrendador: financeiro (IFRS) ou #emph[sales-type] e #emph[direct financing] (US GAAP) trocam o bem por um recebível; operacional mantém e deprecia o bem. No US GAAP, os recebimentos são, em regra, fluxo operacional.
- Contribuição definida: despesa igual à contribuição. Benefício definido: saldo entre ativos do plano e obrigação no balanço.
- Remensuração no IFRS fica em OCI para sempre; no US GAAP é amortizada depois no resultado, e o retorno esperado reduz a despesa.
- Ações: valor justo na concessão, distribuído pelo período de aquisição, com crédito no patrimônio. Liquidação em caixa: passivo remensurado.
- O analista soma arrendamentos e déficits de pensão à dívida e mantém o EBITDA coerente.
]

#questoes((
  (q: [Um arrendatário sob IFRS assina contrato de cinco pagamentos anuais de \$20.000, ao fim de cada ano, com taxa de 7%. O passivo inicial é \$82.004. Os juros do segundo ano são mais próximos de:],
   a: [\$4.340.], b: [\$4.742.], c: [\$5.740.], r: "B",
   e: [Juros do ano 1: 82.004 × 7% = 5.740; principal: 14.260; passivo ao fim do ano 1: 67.744. Juros do ano 2: 67.744 × 7% = 4.742. A alternativa C é o juro do primeiro ano. A alternativa A deduz do passivo inteiro o pagamento de 20.000, sem somar os juros: 62.004 × 7%.]),
  (q: [Comparado a um arrendamento operacional idêntico no US GAAP, um arrendamento classificado como financeiro mais provavelmente leva, no primeiro ano, a:],
   a: [passivo de arrendamento maior.], b: [lucro líquido maior.], c: [fluxo de caixa operacional maior.], r: "C",
   e: [No financeiro, o principal sai do fluxo operacional e vai para financiamento, o que aumenta o CFO. O passivo é o mesmo nos dois, o que elimina a A. O lucro é menor no início, porque juros e amortização somados superam a despesa linear, o que elimina a B.]),
  (q: [Uma empresa sob US GAAP arrenda uma máquina por seis anos. A vida econômica restante é de dez anos, o valor presente dos pagamentos é 93% do valor justo e não há transferência de propriedade nem opção de compra. Segundo as referências usuais, o contrato é:],
   a: [financeiro, pelo critério do valor presente.], b: [financeiro, pelo critério do prazo.], c: [operacional, porque a propriedade não é transferida.], r: "A",
   e: [O valor presente de 93% supera a referência de 90% e um critério basta. O prazo cobre 60% da vida, abaixo de 75%, o que elimina a B. A transferência de propriedade é apenas um dos critérios e a sua falta não torna o contrato operacional, o que elimina a C.]),
  (q: [Um arrendador classifica um contrato como operacional. Durante o contrato, ele mais provavelmente reporta:],
   a: [receita de juros sobre o investimento líquido.], b: [receita de aluguel e despesa de depreciação do bem.], c: [lucro de venda no início do contrato.], r: "B",
   e: [No operacional o bem permanece no balanço do arrendador, que o deprecia e reconhece aluguel. Receita de juros e lucro de venda no início pertencem às classes que baixam o ativo: financeiro no IFRS e #emph[sales-type] no US GAAP.]),
  (q: [No início do ano, um plano sob IFRS tem obrigação de \$800 milhões e ativos de \$650 milhões, com taxa de desconto de 5%. O custo do serviço corrente é \$44 milhões e o retorno efetivo dos ativos, \$52 milhões. O custo reconhecido no resultado, em milhões, é mais próximo de:],
   a: [\$32,0.], b: [\$51,5.], c: [\$84,0.], r: "B",
   e: [Juros líquidos: 5% × (800 − 650) = 7,5. Resultado: 44 + 7,5 = 51,5. A alternativa A usa o retorno efetivo: 44 + 40 − 52 = 32; no IFRS a diferença entre o retorno efetivo e a taxa de desconto vai para OCI. A alternativa C aplica juros à obrigação inteira e esquece os ativos: 44 + 40.]),
  (q: [Uma empresa sob US GAAP eleva a hipótese de retorno esperado dos ativos do plano de pensão. O efeito imediato mais provável é:],
   a: [redução da obrigação de benefício definido.], b: [aumento do valor justo dos ativos do plano.], c: [redução da despesa de pensão no resultado.], r: "C",
   e: [O retorno esperado entra como redutor da despesa. Ele não muda a obrigação, que depende da taxa de desconto e das hipóteses atuariais, nem o valor justo dos ativos, que é o de mercado.]),
  (q: [Uma empresa concede 200.000 opções com valor justo de \$6,00 na data da concessão e aquisição em quatro anos. Não se esperam perdas. No segundo ano, o preço da ação sobe e o valor justo de cada opção passa a \$9,00. A despesa do segundo ano é:],
   a: [\$300.000.], b: [\$450.000.], c: [\$600.000.], r: "A",
   e: [A despesa usa o valor justo na concessão: 200.000 × 6/4 = 300.000 por ano, sem revisão pelo preço da ação. A alternativa B usa o valor novo: 200.000 × 9/4. A alternativa C ajusta o acumulado ao valor novo, 900.000 − 300.000, o que só valeria para um pagamento em caixa.]),
  (q: [Direitos sobre valorização de ações liquidados em dinheiro são reconhecidos como:],
   a: [patrimônio, medidos uma única vez na concessão.], b: [passivo, remensurado a valor justo até a liquidação.], c: [passivo, medido uma única vez na concessão.], r: "B",
   e: [Como a empresa entregará caixa, há um passivo, cujo valor acompanha o preço da ação até o pagamento. A alternativa A descreve os planos liquidados com ações. A alternativa C acerta a natureza e erra a mensuração.]),
  (q: [Um analista quer incluir na alavancagem de uma companhia sob IFRS todos os compromissos semelhantes a dívida. O ajuste menos adequado é:],
   a: [somar o déficit de pensão, líquido do benefício tributário.], b: [somar o passivo de arrendamento e usar o EBITDA divulgado.], c: [somar o passivo de arrendamento e subtrair do EBITDA a amortização do direito de uso e os juros do arrendamento.], r: "C",
   e: [Somar o passivo ao numerador e, ao mesmo tempo, descontar do EBITDA o custo do arrendamento pune duas vezes a empresa e quebra a coerência do índice. A e B são ajustes coerentes: o déficit de pensão é compromisso com credores e, no IFRS, o EBITDA divulgado já exclui o custo dos arrendamentos reconhecidos.]),
  (q: [Uma empresa tem um plano de contribuição definida e outro de benefício definido. Uma queda forte nas bolsas, que reduz o valor dos ativos dos dois planos, mais provavelmente aumenta o passivo da empresa referente:],
   a: [apenas ao plano de benefício definido.], b: [apenas ao plano de contribuição definida.], c: [aos dois planos.], r: "A",
   e: [No benefício definido, a empresa responde pela diferença entre ativos e obrigação. Na contribuição definida, a perda de valor recai sobre o empregado e a obrigação da empresa termina com o depósito, o que elimina B e C.]),
))
