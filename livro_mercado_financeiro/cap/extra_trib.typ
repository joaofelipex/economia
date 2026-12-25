
== Estudo de Caso Resolvido: Apuração de Renda Variável ao Longo de Três Meses

*Situação.* Um investidor opera apenas *ações em swing trade*. *Janeiro:* vende R\$ 18.000 com lucro de R\$ 3.000. *Fevereiro:* vende R\$ 30.000 com *prejuízo* de R\$ 2.000. *Março:* vende R\$ 40.000 com lucro de R\$ 5.000.

#tabela(
  columns: (auto, auto, auto, auto, auto),
  header: ([Mês], [Vendas (R\$)], [Resultado (R\$)], [Isenção?], [IR devido]),
  [Janeiro], [18.000], [+3.000], [Sim (vendas ≤ 20.000)], [0],
  [Fevereiro], [30.000], [−2.000], [Não se aplica], [0 (prejuízo a compensar)],
  [Março], [40.000], [+5.000], [Não (vendas > 20.000)], [Ver cálculo],
)

*Passo 1 — Janeiro.* Vendas abaixo de R\$ 20.000: lucro de R\$ 3.000 *isento*; sem DARF; o ganho isento é informado na declaração anual.

*Passo 2 — Fevereiro.* Prejuízo de R\$ 2.000: sem imposto; *registra-se o prejuízo* para compensação futura (sem prazo, com ganhos do mesmo grupo de operações).

*Passo 3 — Março.* Lucro de R\$ 5.000, mas vendas de R\$ 40.000 > R\$ 20.000: *sem isenção*. Compensa-se o prejuízo de fevereiro: base $5.000 - 2.000 = 3.000$; IR $= 15\% times 3.000 = 450$; IR retido ("dedo-duro") de $0,005\% times 40.000 = 2$ (abatido); *DARF de R\$ 448*, a pagar até o último dia útil de abril.

*Conferência em fontes oficiais (nesta sessão, via Receita Federal e guia da B3):* confirmadas as alíquotas de *15% (operações comuns) e 20% (day trade)*, a *isenção para vendas de até R\$ 20 mil no mês* (operações comuns com ações no mercado à vista), a *retenção de 0,005% sobre as vendas* nas operações comuns e de *1% sobre o resultado* no day trade, e a *compensação de prejuízos separada por modalidade*. O *código de DARF 6015* (pessoa física, ganhos líquidos em bolsa; pessoa jurídica usa 3317) aparece em manuais de corretoras e na imprensa especializada, mas não localizei a tabela oficial da Receita; confira no Sicalcweb antes de pagar.

*Passo 4 — Efeito do planejamento.* O lucro de janeiro foi isento porque as vendas ficaram abaixo do limite; o de março pagou imposto porque as vendas passaram do limite, *mesmo com lucro menor do que em janeiro em proporção*. Se o investidor tivesse vendido R\$ 20.000 em março e os outros R\$ 20.000 em abril, sem outras vendas de ações nesses meses e aos mesmos preços, os dois ganhos seriam isentos: *R\$ 450 de economia*. (Vender R\$ 19.000 em março não bastaria: sobrariam R\$ 21.000 para abril, acima do limite.) O prejuízo de fevereiro teria sido preservado para ganhos futuros. *Atenção:* esse tipo de planejamento só é razoável se a decisão de investimento permitir o adiamento.

*Passo 5 — Declaração.* Informar em *Bens e Direitos* o custo das posições em 31/12; em *Rendimentos isentos* o ganho de janeiro; em *Renda variável*, a apuração mensal, os prejuízos acumulados e os DARFs pagos. Guardar *notas de corretagem* e *relatório da B3*.

*Conclusão.* A apuração mensal, a regra dos R\$ 20.000, a compensação de prejuízos e o DARF até o último dia útil do mês seguinte são as peças do quebra-cabeça: erros comuns custam multa de 0,33% ao dia (limitada a 20%) mais juros.

== Reforma Tributária do Consumo: IBS, CBS e o Cronograma de Transição

Além do imposto de renda, o investidor precisa conhecer a *reforma do consumo*, porque ela altera a carga tributária das empresas em que investe (e, portanto, margens, fluxo de caixa e valuation). A reforma, baseada em emenda constitucional e regulamentada pela *Lei Complementar 214/2025* (e normas posteriores), substitui tributos sobre bens e serviços por um *IVA dual*: a *CBS* (federal, no lugar de PIS e Cofins) e o *IBS* (estados e municípios, no lugar de ICMS e ISS), além de um *Imposto Seletivo* sobre bens nocivos à saúde e ao meio ambiente.

*Cronograma, conforme as páginas do Ministério da Fazenda e da Secom consultadas nesta sessão:*

#tabela(
  columns: (auto, 1.8fr),
  header: ([Ano], [O que acontece]),
  [2026], [Ano de teste e calibragem: *CBS de 0,9% e IBS de 0,1%*, sem obrigação de recolher para quem informar corretamente os tributos nos documentos fiscais],
  [2027], [Cobrança da *CBS*, extinção de *PIS e Cofins* e início do *Imposto Seletivo*; o *IPI* passa a ter alíquota zero, com exceções ligadas à Zona Franca de Manaus; o IBS permanece em alíquotas simbólicas],
  [2029 a 2032], [Redução gradual de *ICMS e ISS* e aumento progressivo do *IBS* (10%, 20%, 30% e 40% da transição, respectivamente)],
  [2033], [*ICMS e ISS* extintos; novo modelo vigente por inteiro],
)

As fontes divergem sobre os detalhes das alíquotas de 2027 e 2028; confira os textos oficiais antes de usar qualquer percentual. Efeitos práticos para o investidor: *margens* de setores que hoje têm tributação cumulativa ou benefícios podem mudar; *créditos tributários* mais amplos tendem a reduzir o custo em cadeia; *FIIs, fundos e operações financeiras* têm regimes específicos e tratamentos que dependem da regulamentação em curso. Esta seção não detalha alíquotas finais, que ainda dependem de definições e de regulamentação posterior.



== Planejamento Tributário Legal: PGBL, Ordem de Resgates e Prejuízos

*Nota:* esta seção ilustra *mecanismos*; as alíquotas e regras citadas (inclusive a dedução de até 12% do rendimento tributável no PGBL, conferida na FAQ da Receita) mudam e dependem da situação de cada contribuinte. Consulte um contador antes de decidir.

=== O benefício do PGBL em números

A dedução de aportes ao PGBL reduz o imposto devido na declaração (no modelo completo) e adia a tributação para o resgate. Considere um contribuinte com alíquota marginal de 27,5% que aporta R\$ 24.000 por ano por 20 anos, com retorno de 8% ao ano. A dedução devolve (como redução do imposto) R\$ 6.600 por ano, de modo que o *custo líquido* anual do aporte é de R\$ 17.400. O saldo ao fim de 20 anos é de cerca de *R\$ 1.098.287*. Pela tabela regressiva (alíquota de 10% para recursos com mais de 10 anos de acumulação; as contribuições mais recentes pagam mais), o imposto no resgate é de cerca de R\$ 166.431 (alíquota efetiva de 15,2%, pois cada aporte paga pelo seu próprio prazo) e o valor líquido, de cerca de *R\$ 931.856*. Aplicando os mesmos *R\$ 17.400* por ano em um investimento comum (renda fixa) com o mesmo retorno bruto e imposto de 15% sobre os ganhos no fim, o valor líquido é de cerca de *R\$ 729.019*: o PGBL termina *28% acima* (ou o investimento comum, 22% abaixo). O ganho vem de dois efeitos: a *dedução* (aporta-se R\$ 24.000 com custo de R\$ 17.400) e o *diferimento* do imposto. Se, na retirada, a alíquota fosse de 27,5% (tabela progressiva), o líquido do PGBL cairia a cerca de R\$ 796.258, ainda acima do investimento comum, mas com uma vantagem muito menor. O benefício *diminui* com alíquota marginal baixa e para quem não declara no modelo completo.

=== Ordem de resgates e escolha de produtos

Como a renda fixa e os fundos de longo prazo têm *alíquotas regressivas* com o tempo, resgatar primeiro o que *já alcançou a menor alíquota* ou o que *não tem benefício a perder* (e preservar o que ainda está em faixa mais alta) reduz o imposto. Produtos *isentos* (LCI e LCA emitidas até 2026, poupança, FIIs nas condições da lei) pesam diferentemente no *rendimento líquido* e devem ser comparados com a *taxa equivalente* (veja o capítulo 5). Fundos com *come-cotas* têm o imposto antecipado e *perdem o efeito de composição* em relação a títulos sem come-cotas.

=== Compensação de prejuízos

Nas operações em bolsa, os prejuízos são compensados *dentro da mesma modalidade* (operações comuns com operações comuns, day trade com day trade) e sem prazo para uso, desde que *registrados* nas apurações; o prejuízo não registrado se perde para fins de compensação. Por isso o *controle de notas de corretagem e apurações mensais* tem valor financeiro, e o uso de planilhas ou de plataformas que apuram o imposto reduz o risco de erro.



== Day Trade em Três Meses: Apuração, Compensação de Prejuízos e DARF

*Nota:* o exemplo usa regras gerais conferidas anteriormente nesta sessão (alíquota de 20% no day trade e retenção de 1% sobre o ganho, compensação separada por modalidade); o *cálculo exato* do IRRF e da apuração segue normas da Receita, e este exemplo é *simplificado* (retenção de 1% sobre cada resultado positivo). Confira sempre o cálculo na declaração e nas notas de corretagem.

=== O exemplo

Um investidor realiza operações de day trade com os resultados diários abaixo (R\$): janeiro 1.500, -400, 800; fevereiro -2.000, 500; março 1.200, 900, -300, 1.000. A cada mês, apura-se o resultado líquido, compensa-se o prejuízo acumulado de meses anteriores, aplica-se 20% e abate-se o IRRF retido.

#tabela(
  columns: (auto, auto, auto, auto, auto, auto, auto, auto),
  header: ([Mês], [Resultado], [IRRF retido], [Base após compensação], [Imposto (20%)], [DARF a pagar], [Prejuízo a compensar], [Crédito de IRRF a usar]),
  [Janeiro], [R\$ 1.900], [R\$ 23,00], [R\$ 1.900], [R\$ 380,00], [R\$ 357,00], [R\$ 0], [R\$ 0,00],
  [Fevereiro], [R\$ -1.500], [R\$ 5,00], [R\$ 0], [R\$ 0,00], [R\$ 0,00], [R\$ 1.500], [R\$ 5,00],
  [Março], [R\$ 2.800], [R\$ 31,00], [R\$ 1.300], [R\$ 260,00], [R\$ 224,00], [R\$ 0], [R\$ 0,00],
)

=== O que o exemplo mostra

Em fevereiro, o *prejuízo líquido* fica registrado (R\$ 1.500) e é *usado em março* para reduzir a base de cálculo. O IRRF retido nos dias de lucro funciona como *antecipação* do imposto devido, e *se for maior que o imposto do mês*, a diferença vira *crédito* para meses seguintes: o IRRF de R\$ 5,00 retido em fevereiro, sem imposto a abater, foi usado em março (DARF de R\$ 224,00, e não R\$ 229,00). O *prejuízo* de day trade só compensa lucros de day trade, não de operações comuns. O imposto *não é pago* nos meses de prejuízo, mas o *registro do prejuízo* é indispensável: sem ele, o benefício se perde. Por isso o controle mensal e a conferência com os informes de rendimentos são parte da rotina de quem opera. Os números são ilustrativos.



== CDB, Fundo DI, Tesouro Selic e LCI Lado a Lado: Quem Rende Mais em Três Anos

=== A comparação

Aplicação de R\$ 100.000 por 3 anos com CDI de 13,65% ao ano constante. Todos os cálculos usam a *tabela regressiva* de IR da renda fixa (15% acima de 720 dias) aplicada ao ganho no final, e *ignoram o come-cotas e as particularidades de cada produto* (simplificação). O fundo DI desconta *taxa de administração de 1,0% ao ano*; o Tesouro Selic, *taxa de custódia de 0,20% ao ano*; a LCI paga 90% do CDI e aparece em duas versões: isenta (emitida até 2026) e com a retenção de 5% das emissões a partir de 2027. Os percentuais do CDI incidem sobre a taxa *diária*:

#tabela(
  columns: (1.8fr, auto, auto),
  header: ([Produto], [Valor final líquido], [Retorno acumulado]),
  [CDB a 100% do CDI], [R\$ 139.775], [39,8%],
  [Fundo DI com taxa de 1,0% ao ano], [R\$ 136.510], [36,5%],
  [Tesouro Selic (custódia de 0,20% ao ano)], [R\$ 139.117], [39,1%],
  [LCI a 90% do CDI, isenta (emitida até 2026)], [R\$ 141.267], [41,3%],
  [LCI a 90% do CDI, com retenção de 5% (a partir de 2027)], [R\$ 139.204], [39,2%],
)

=== Leitura

O *custo* (taxa de administração e de custódia) e o *imposto* explicam as diferenças. O fundo DI de taxa 1,0% fica *abaixo* do CDB de 100% do CDI em R\$ 3.265 e do Tesouro Selic em R\$ 2.607 em três anos; a *LCI isenta* a 90% do CDI rende R\$ 1.492 a mais que o CDB a 100% do CDI, mas a *LCI com retenção de 5%* rende R\$ 571 a *menos*. O *equivalente bruto* exato da LCI isenta é um CDB de 103,1% do CDI, e o da tributada, de 98,8%. A regra curta ($0,90 / 0,85 = 105,9\%$) exagera a vantagem da letra, porque ignora que o imposto do CDB só é pago no fim. Antes de escolher, compare sempre *rendimento líquido, liquidez, risco de crédito e cobertura do FGC*: o Tesouro Selic tem risco soberano e liquidez diária; o CDB e a LCI têm risco do banco e cobertura do FGC até o limite; o fundo DI tem liquidez conforme o regulamento e custos próprios. Os números são ilustrativos.

