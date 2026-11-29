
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

*Conferência em fontes oficiais (nesta sessão, via Receita Federal e guia da B3):* confirmadas as alíquotas de *15% (operações comuns) e 20% (day trade)*, a *isenção para vendas de até R\$ 20 mil no mês* (operações comuns), a *retenção de 0,005% sobre as vendas* nas operações comuns e de *1% sobre o resultado* no day trade, e a *compensação de prejuízos separada por modalidade*. O *código de DARF 6015* (pessoa física, ganhos líquidos em bolsa; pessoa jurídica usa 3317) aparece em manuais de corretoras e na imprensa especializada, mas não localizei a tabela oficial da Receita; confira no Sicalcweb antes de pagar.

*Passo 4 — Efeito do planejamento.* O lucro de janeiro foi isento porque as vendas ficaram abaixo do limite; o de março pagou imposto porque as vendas passaram do limite, *mesmo com lucro menor do que em janeiro em proporção*. Se, em março, o investidor tivesse vendido R\$ 19.000 e deixado o restante para abril, o lucro proporcional seria isento: *R\$ 450 de economia*. O prejuízo de fevereiro teria sido preservado para ganhos futuros. *Atenção:* esse tipo de planejamento só é razoável se a decisão de investimento permitir o adiamento.

*Passo 5 — Declaração.* Informar em *Bens e Direitos* o custo das posições em 31/12; em *Rendimentos isentos* o ganho de janeiro; em *Renda variável*, a apuração mensal, os prejuízos acumulados e os DARFs pagos. Guardar *notas de corretagem* e *relatório da B3*.

*Conclusão.* A apuração mensal, a regra dos R\$ 20.000, a compensação de prejuízos e o DARF até o último dia útil do mês seguinte são as peças do quebra-cabeça: erros comuns custam multa de 0,33% ao dia (limitada a 20%) mais juros.

== Reforma Tributária do Consumo: IBS, CBS e o Cronograma de Transição

Além do imposto de renda, o investidor precisa conhecer a *reforma do consumo*, porque ela altera a carga tributária das empresas em que investe (e, portanto, margens, fluxo de caixa e valuation). A reforma, baseada em emenda constitucional e regulamentada pela *Lei Complementar 214/2025* (e normas posteriores), substitui tributos sobre bens e serviços por um *IVA dual*: a *CBS* (federal, no lugar de PIS e Cofins) e o *IBS* (estados e municípios, no lugar de ICMS e ISS), além de um *Imposto Seletivo* sobre bens nocivos à saúde e ao meio ambiente.

*Cronograma, conforme as páginas do Ministério da Fazenda e da Secom consultadas nesta sessão:*

#tabela(
  columns: (auto, 1.8fr),
  header: ([Ano], [O que acontece]),
  [2026], [Ano de teste e calibragem: *CBS de 0,9% e IBS de 0,1%*, sem obrigação de recolher para quem informar corretamente os tributos nos documentos fiscais],
  [2027], [Cobrança da *CBS*, extinção de *PIS e Cofins* e início do *Imposto Seletivo*; o IBS permanece em alíquotas simbólicas],
  [2029 a 2032], [Redução gradual de *ICMS e ISS* e aumento progressivo do *IBS* (10%, 20%, 30% e 40% da transição, respectivamente)],
  [2033], [*ICMS, IPI e ISS* extintos; novo modelo vigente por inteiro],
)

As fontes divergem sobre os detalhes das alíquotas de 2027 e 2028; confira os textos oficiais antes de usar qualquer percentual. Efeitos práticos para o investidor: *margens* de setores que hoje têm tributação cumulativa ou benefícios podem mudar; *créditos tributários* mais amplos tendem a reduzir o custo em cadeia; *FIIs, fundos e operações financeiras* têm regimes específicos e tratamentos que dependem da regulamentação em curso. Esta seção não detalha alíquotas finais, que ainda dependem de definições e de regulamentação posterior.

