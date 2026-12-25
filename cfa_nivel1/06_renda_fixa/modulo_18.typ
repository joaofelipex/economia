#import "../estilo.typ": *

== Módulo 18 --- Títulos lastreados em ativos: instrumentos e mercado

#objetivos[
- Descrever os #emph[covered bonds], sua dupla garantia e o que acontece quando o emissor falha.
- Diferenciar reforços de crédito internos e externos e calcular quanto cada camada absorve.
- Explicar o fluxo de ABS de cartão de crédito, com período de carência de principal, e de ABS de energia solar.
- Entender CDOs e CLOs: gestão ativa, classes, ganho da classe residual e testes que desviam o caixa.
- Comparar os instrumentos quanto à fonte de pagamento, à amortização e aos riscos.
]

=== 18.1 Covered bonds

O #emph[covered bond] é um meio-termo entre a dívida garantida e a securitização. Uma instituição financeira emite o título, mantém os ativos no próprio balanço e os separa em um *conjunto de cobertura* (#emph[cover pool]), geralmente formado por hipotecas residenciais, hipotecas comerciais ou créditos ao setor público.

#definicao("covered bond")[
Obrigação sênior de uma instituição financeira que dá ao investidor *dupla garantia* (#emph[dual recourse]): direito contra o emissor e, se ele falhar, direito preferencial sobre os ativos separados no conjunto de cobertura.
]

Em alguns países, lei específica disciplina o instrumento e protege o conjunto na falência do emissor. Em outros, usa-se uma entidade separada que garante os títulos. O modelo é antigo e predominante na Europa, e sua regulação costuma impor quatro proteções.

+ *Sobrecolateralização.* O valor dos ativos do conjunto supera o dos títulos.
+ *Limite de LTV.* Só conta como cobertura a parcela da hipoteca até um percentual do valor do imóvel. O excesso não entra na conta.
+ *Substituição de ativos.* O emissor precisa retirar do conjunto créditos em atraso ou já pagos antecipadamente e repor outros. O conjunto é dinâmico.
+ *Fiscalização independente.* Um monitor externo verifica se a cobertura cumpre as regras.

A substituição traz uma consequência importante. Como o emissor repõe os créditos pagos antecipadamente, o investidor não recebe pré-pagamentos. O risco fica no emissor, e o título costuma ter fluxo parecido com o de um #emph[bullet] comum.

#table(columns: (auto, 1fr, 1fr),
  table.header([Aspecto], [#emph[Covered bond]], [ABS]),
  [Ativos], [Permanecem no balanço do emissor], [Transferidos à SPE],
  [Direito do investidor], [Emissor e conjunto de cobertura], [Somente ativos da SPE e reforços],
  [Conjunto], [Dinâmico, com reposição obrigatória], [Estático em muitos casos],
  [Classes], [Em geral, uma por conjunto], [Uma ou várias],
  [Pré-pagamento], [Suportado pelo emissor], [Suportado pelo investidor],
  [Alívio de capital para o banco], [Pouco ou nenhum], [Possível, se há transferência de risco],
  [Rendimento, para lastro semelhante], [Em geral, menor], [Em geral, maior],
)

==== O que acontece no vencimento

A falha do emissor não provoca, por si só, a perda do investidor. Os títulos seguem pagos com o conjunto. A dúvida é o prazo. Se o conjunto tem hipotecas de vinte anos e o título vence em três meses, vender os ativos às pressas destrói valor. Os contratos tratam o problema de três formas.

#fig("06_renda_fixa/figuras/p3_covered_bonds", [Três regras para o caso de o pagamento não ocorrer no vencimento previsto. Exemplo com prazo original de cinco anos.])

- *#emph[Hard bullet]*: se o principal não é pago na data, há default imediato, e os pagamentos são acelerados.
- *#emph[Soft bullet]*: o contrato permite adiar o vencimento por um período definido, em geral até um ano. O default só ocorre se a nova data também falhar.
- *#emph[Conditional pass-through]*: depois do vencimento original não pago, o título se converte em repasse e devolve principal conforme os ativos pagam.

A extensão protege o valor dos ativos, mas sujeita o investidor ao *risco de extensão*. Entre os três, o #emph[hard bullet] oferece a data mais certa, e o #emph[conditional pass-through], a maior proteção contra a venda forçada.

#exemplo("a dupla garantia em números")[
Um banco emitiu \$~500 milhões em #emph[covered bonds] apoiados em \$~575 milhões de hipotecas elegíveis. A sobrecolateralização é de $575\/500 - 1 = "15%"$.

*Caso 1.* O banco falha, e o conjunto rende 90% do valor de face: $575 times "0,90" = "517,5"$ milhões. Os títulos são pagos por inteiro.

*Caso 2.* O conjunto rende apenas 80%: $575 times "0,80" = 460$ milhões. Faltam 40 milhões. O investidor concorre por esse saldo com os credores sem garantia do banco, que recuperam 45%: $40 times "0,45" = 18$ milhões. A recuperação total é de $(460 + 18)\/500 = "95,6%"$.

Em uma securitização sem reforços e com o mesmo lastro, não haveria a segunda parcela, porque o investidor não tem direito contra o banco.

*Elegibilidade.* Uma das hipotecas tem saldo de \$~270 mil sobre um imóvel de \$~300 mil. Com limite de LTV de 80%, só $300 times "0,80" = 240$ mil contam para a cobertura. Os outros 30 mil não ajudam a cumprir o mínimo.
]

=== 18.2 Reforços de crédito

*Reforço de crédito* (#emph[credit enhancement]) é todo mecanismo que absorve perdas ou cobre faltas de caixa antes que atinjam certa classe. Ele permite que uma classe tenha nota melhor do que a do conjunto.

==== Reforços internos

Nascem do próprio conjunto e da estrutura (#emph[internal credit enhancement]).

- *Subordinação* (#emph[subordination] ou #emph[credit tranching]): as classes inferiores absorvem perdas antes das superiores. É o mecanismo mais usado.
- *Sobrecolateralização* (#emph[overcollateralization], OC): o valor dos ativos supera o dos títulos emitidos. A diferença absorve perdas antes de qualquer classe. Verifique a base do percentual: em #emph[covered bonds], é comum medir o excesso sobre os títulos; em ABS, sobre o conjunto.
- *Excesso de spread* (#emph[excess spread]): diferença entre os juros recebidos do conjunto e a soma de cupons, taxas e outros custos. Pode ser usado para cobrir perdas correntes, para formar reserva ou para amortizar títulos mais depressa.

==== Reforços externos

Dependem de um terceiro (#emph[external credit enhancement]).

- *Garantia bancária* e *seguro-garantia* (#emph[surety bond]): banco ou seguradora reembolsa perdas até um limite.
- *Carta de crédito* (#emph[letter of credit]): um banco se compromete a cobrir faltas de caixa até um valor máximo.
- *Conta de colateral em dinheiro* (#emph[cash collateral account]): o emissor deposita recursos emprestados por um terceiro. Como o dinheiro já está lá, não há dependência da nota de quem o emprestou.

A fraqueza dos dois primeiros grupos é clara: a nota do título fica exposta à nota do garantidor. Se a seguradora é rebaixada, o título pode ser rebaixado também, mesmo com o conjunto em perfeita ordem.

#exemplo("quatro camadas de proteção")[
Um conjunto de \$~320 milhões lastreia \$~300 milhões em títulos: classe A de 240, classe B de 40 e classe C de 20. Os créditos rendem 9,0%, as taxas somam 1,0% sobre o conjunto, e o cupom médio dos títulos é de 5,5%.

+ Sobrecolateralização: $320 - 300 = 20$ milhões, ou $20\/320 = "6,25%"$ do conjunto.
+ Excesso de spread do ano: $320 times "9,0%" - 320 times "1,0%" - 300 times "5,5%" = "28,8" - "3,2" - "16,5" = "9,1"$ milhões, ou 2,8% do conjunto.
+ Se as perdas de um ano forem de \$~50 milhões, a ordem de absorção é: excesso de spread, 9,1; sobrecolateralização, 20; classe C, 20; classe B, o restante: $50 - "9,1" - 20 - 20 = "0,9"$ milhão.
+ A classe A só perderia principal com perdas acima de $"9,1" + 20 + 20 + 40 = "89,1"$ milhões nesse ano.

O excesso de spread é gerado aos poucos e pode sumir se os melhores devedores pagarem antes ou se os atrasos aumentarem. Não equivale a dinheiro já guardado.
]

#prova[
Classifique o reforço pela origem. Se depende só dos ativos e das classes, é interno. Se depende da promessa ou do dinheiro de terceiros, é externo. A alternativa enganosa costuma chamar seguro-garantia de interno ou excesso de spread de externo.
]

=== 18.3 ABS sem lastro em hipotecas

Os ativos se dividem em dois grupos, conforme a forma de pagamento. Os *amortizáveis* (#emph[amortizing]), como financiamentos de veículos e de painéis solares, têm cronograma que devolve principal em cada parcela. Os *não amortizáveis* ou rotativos (#emph[non-amortizing], #emph[revolving]), como saldos de cartão, não têm cronograma: o cliente paga o quanto quer acima do mínimo e volta a gastar.

Nos conjuntos amortizáveis, o principal recebido costuma ser repassado aos títulos, e a composição do conjunto fica estática. Nos rotativos, há um período em que o principal recebido compra novos créditos.

==== Recebíveis de cartão de crédito

O fluxo do conjunto tem três partes: *encargos financeiros* sobre saldos em atraso ou rotativos (#emph[finance charges]), *tarifas* (#emph[fees]) e *principal*. As duas primeiras pagam cupons e custos. O destino da terceira depende da fase.

#definicao("período de carência de principal")[
Fase inicial (#emph[lockout period] ou #emph[revolving period]) em que o principal pago pelos portadores dos cartões é reinvestido em novos recebíveis. O investidor recebe só juros. Ao fim dela, começa a amortização, na qual o principal é repassado.
]

Durante a carência, o investidor não sofre com o ritmo de pagamento dos clientes, o que dá ao título um perfil previsível. A proteção tem um limite: os gatilhos de *amortização antecipada* (#emph[early amortization triggers]). Se a qualidade piorar além do contratado, a carência termina, e todo o principal passa a ser devolvido.

#exemplo("um conjunto de cartões e seu gatilho")[
Um conjunto rende 18% ao ano entre encargos e tarifas. A taxa de perdas (#emph[charge-off rate]) é de 5%, o custo de cobrança é de 2%, e o cupom médio dos títulos é de 5%.

+ Excesso de spread: $18 - 5 - 2 - 5 = 6$ pontos percentuais.
+ Em uma recessão, o rendimento cai para 16,5%, e as perdas sobem para 10%: $"16,5" - 10 - 2 - 5 = - "0,5"$ ponto percentual.

O contrato prevê amortização antecipada se a média de três meses do excesso de spread ficar abaixo de zero. Mantido o novo quadro, o gatilho é acionado. O investidor sênior passa a receber principal antes do previsto, o que reduz sua exposição a um conjunto em deterioração. O custo é o reinvestimento antecipado.
]

==== Empréstimos para energia solar

Os *ABS solares* (#emph[solar ABS]) têm lastro em empréstimos concedidos a proprietários para instalar painéis fotovoltaicos em residências. O proprietário economiza na conta de luz, e parte dessa economia ajuda a pagar as parcelas. O painel serve de garantia e, em alguns contratos, há também garantia de grau inferior sobre o imóvel.

O instrumento atrai investidores interessados em critérios ambientais. Costuma ter reforços internos, como sobrecolateralização, subordinação e excesso de spread. Algumas estruturas têm um *período de pré-financiamento* (#emph[pre-funding period]): parte dos recursos captados fica reservada e compra novos empréstimos nos meses seguintes ao fechamento, até completar o conjunto. Os riscos específicos são o histórico curto de dados, o valor incerto do equipamento usado, a dependência de incentivos fiscais e tarifas de energia, e a venda do imóvel antes da quitação.

Outros lastros frequentes são financiamentos de veículos, empréstimos estudantis e recebíveis de equipamentos. A pergunta é sempre a mesma: como o principal volta, o que o devedor perde se não pagar e quanto vale a garantia.

=== 18.4 CDOs e CLOs

*Obrigação de dívida colateralizada* (#emph[collateralized debt obligation], CDO) é o nome genérico de uma estrutura que emite classes de títulos lastreadas em um conjunto de *dívidas*. Se o lastro são títulos, chama-se #emph[collateralized bond obligation] (CBO). Se são empréstimos corporativos, em geral alavancados e com garantia de primeiro grau, chama-se #emph[collateralized loan obligation] (CLO), hoje a forma mais relevante.

O que distingue a maioria dos CLOs das outras securitizações é o *gestor do colateral* (#emph[collateral manager]), que compra e vende empréstimos dentro de limites definidos em contrato. O caixa dos títulos vem de juros, amortizações e vendas do conjunto.

#table(columns: (auto, 1.7fr),
  table.header([Classificação], [Diferença]),
  [Fluxo de caixa (#emph[cash flow CLO])], [Pagamentos vêm dos juros e do principal dos ativos; a forma dominante],
  [Valor de mercado (#emph[market value CLO])], [Pagamentos dependem também do ganho com a negociação do conjunto],
  [Sintética (#emph[synthetic CLO])], [O risco de crédito é assumido por derivativos, sem posse dos ativos],
  [De arbitragem], [Criada para captar a diferença entre o rendimento do conjunto e o custo das classes],
  [De balanço], [Criada por uma instituição para retirar risco de crédito do balanço],
)

A vida de um CLO tem fases: montagem do conjunto (#emph[ramp-up]), período de reinvestimento, em que o gestor aplica o principal recebido em novos empréstimos, e amortização, em que o principal quita as classes em ordem de prioridade.

==== De onde vem o retorno da classe residual

A classe residual (#emph[equity]) recebe o que sobra depois de taxas e cupons. É uma posição alavancada na carteira de empréstimos. Pequenas mudanças nas perdas geram grandes mudanças em seu retorno.

#exemplo("a alavancagem da classe residual")[
Um CLO tem \$~500 milhões em empréstimos com rendimento de 8,5%. As taxas somam 0,8% do conjunto. As classes são: A, 325 a 5,5%; B, 75 a 7,0%; C, 50 a 9,5%; residual, 50.

+ Receita: $500 times "8,5%" = "42,5"$ milhões. Taxas: $500 times "0,8%" = "4,0"$ milhões.
+ Juros: $325 times "5,5%" + 75 times "7,0%" + 50 times "9,5%" = "17,875" + "5,25" + "4,75" = "27,875"$ milhões.
+ Sobra: $"42,5" - "4,0" - "27,875" = "10,625"$ milhões. Retorno da residual: $"10,625"\/50 = "21,25%"$.

Agora 3% dos empréstimos entram em default, com perda de 40% do valor: $500 times "3%" times "40%" = 6$ milhões. Ignorando os juros não recebidos, o resultado da residual cai para $"10,625" - 6 = "4,625"$ milhões, ou 9,25%. Uma perda de 1,2% nos ativos reduziu o retorno em 12 pontos percentuais.
]

==== Testes de proteção

O contrato impõe limites de *qualidade do colateral*, como nota média mínima, diversificação e concentração por devedor ou setor. Impõe também *testes de cobertura* (#emph[coverage tests]), medidos em cada data de pagamento.

$ "Teste de OC" = "Valor de face do colateral" / "Principal da classe testada e das superiores" $

$ "Teste de cobertura de juros" = ("Juros do colateral" - "Taxas") / "Juros da classe testada e das superiores" $

Quando um teste falha, o caixa que iria para as classes inferiores é *desviado* para amortizar as superiores, até que a proporção volte ao mínimo. O mecanismo diminui a alavancagem em momentos ruins e protege quem está no topo. O custo recai sobre a residual, que deixa de receber.

#exemplo("um teste de sobrecolateralização falha")[
No CLO anterior, o mínimo do teste para as classes A e B é de 118%.

+ No início: $500\/(325 + 75) = "125%"$. O teste é cumprido.
+ Depois, empréstimos de \$~70 milhões entram em default e, pela regra do contrato, contam por 50% do valor. Colateral ajustado: $430 + 35 = 465$ milhões.
+ Novo índice: $465\/400 = "116,25%"$. O teste falha.
+ Amortização necessária, paga com juros que iriam para as classes C e residual: o saldo de A e B precisa cair para $465\/"1,18" = "394,1"$ milhões. São $400 - "394,1" = "5,9"$ milhões desviados.
]

#atencao[
O CDO não é intrinsecamente mais seguro nem mais perigoso do que outros ABS. O risco depende do lastro e da correlação. CDOs lastreados em classes mezanino de hipotecas de baixa qualidade tiveram perdas enormes na crise de 2008, porque os ativos eram muito parecidos entre si e caíram juntos. A subordinação protege contra perdas dispersas e protege pouco contra um choque comum a todos os ativos.
]

#mercado[
A Letra Imobiliária Garantida (LIG) é o equivalente local do #emph[covered bond]: dívida do banco com dupla garantia, criada pela Lei 13.097/2015. A LCI, embora ligada ao crédito imobiliário, não tem conjunto segregado com a mesma proteção. Entre os FIDCs, os de cartão e de consignado são exemplos próximos de ABS. O tema não cai na prova.
]

=== 18.5 Quadro comparativo

#table(columns: (auto, 1.1fr, 1.1fr, 1.2fr),
  table.header([Instrumento], [Lastro e fonte de caixa], [Retorno do principal], [Risco em destaque]),
  [#emph[Covered bond]], [Emissor; em seguida, conjunto de cobertura], [Em geral, no vencimento], [Crédito do banco; extensão, se #emph[soft bullet] ou #emph[pass-through]],
  [ABS de cartão], [Encargos, tarifas e principal dos saldos], [Após a carência], [Perdas no rotativo e amortização antecipada],
  [ABS solar], [Parcelas de empréstimos residenciais], [Ao longo do tempo], [Valor da garantia, histórico curto, incentivos],
  [CLO], [Juros, principal e vendas de empréstimos], [Após o reinvestimento, por prioridade], [Default corporativo, correlação, gestor],
)

#resumo[
- O #emph[covered bond] fica no balanço do emissor, tem conjunto separado e dá dupla garantia.
- A reposição de ativos faz o emissor, e não o investidor, suportar os pré-pagamentos.
- #emph[Hard bullet] gera default imediato; #emph[soft bullet] adia a data; #emph[conditional pass-through] converte o título em repasse.
- Reforços internos: subordinação, sobrecolateralização, excesso de spread. Externos: garantias, seguro, carta de crédito, conta em dinheiro.
- ABS de cartão tem período de carência em que o principal compra novos recebíveis e gatilhos que encerram essa fase.
- ABS solar tem lastro em empréstimos residenciais amortizáveis, com a garantia do equipamento.
- CLO é uma estrutura gerida, com lastro em empréstimos corporativos; a residual é uma posição alavancada.
- Testes de cobertura desviam caixa das classes inferiores para amortizar as superiores.
]

#questoes((
  (q: [Em relação a um ABS com lastro semelhante, um #emph[covered bond] mais provavelmente apresenta:],
   a: [rendimento menor, pois há direito contra o emissor e contra o conjunto.], b: [rendimento maior, pois os ativos ficam no balanço do emissor.], c: [maior risco de pré-pagamento, pois o conjunto é estático.], r: "A",
   e: [A dupla garantia e a reposição dos ativos reduzem o risco. B ignora que a permanência no balanço vem com direito adicional contra o emissor. C erra duas vezes: o conjunto é dinâmico, e o emissor suporta o pré-pagamento.]),
  (q: [Um #emph[covered bond] prevê que, se o principal não for pago na data prevista, o investidor passe a receber principal à medida que os ativos do conjunto pagarem. O título é mais bem descrito como:],
   a: [#emph[hard bullet].], b: [#emph[soft bullet].], c: [#emph[conditional pass-through].], r: "C",
   e: [A conversão em repasse é a marca do #emph[conditional pass-through]. O #emph[hard bullet] (A) entra em default de imediato. O #emph[soft bullet] (B) apenas adia a data de vencimento por prazo definido.]),
  (q: [Qual dos reforços de crédito a seguir é externo?],
   a: [Excesso de spread.], b: [Seguro-garantia de uma seguradora.], c: [Subordinação de uma classe residual.], r: "B",
   e: [O seguro-garantia depende de um terceiro. O excesso de spread (A) vem dos juros do conjunto, e a subordinação (C) vem da divisão em classes; ambos são internos.]),
  (q: [Um conjunto de \$~420 milhões lastreia \$~400 milhões em títulos. A classe mais subordinada é de \$~30 milhões. Sem outros reforços, a maior perda do conjunto que ainda não atinge as demais classes é de:],
   a: [\$~20 milhões.], b: [\$~30 milhões.], c: [\$~50 milhões.], r: "C",
   e: [Sobrecolateralização de 20 mais subordinação de 30 somam 50. A alternativa A conta só a sobrecolateralização, e a B, só a subordinação.]),
  (q: [Durante o período de carência de um ABS de cartão de crédito, o principal pago pelos portadores dos cartões é:],
   a: [repassado imediatamente aos investidores.], b: [usado para comprar novos recebíveis.], c: [mantido em caixa até o vencimento do título.], r: "B",
   e: [O reinvestimento mantém o tamanho do conjunto, e o investidor recebe só juros. A descreve a fase de amortização. C não ocorre na carência típica, em que os recursos são reaplicados em recebíveis.]),
  (q: [Um conjunto de cartões rende 17%, tem perdas de 6% e custo de cobrança de 2%. Os títulos pagam cupom médio de 4,5%. O excesso de spread é mais próximo de:],
   a: [4,5%.], b: [6,5%.], c: [10,5%.], r: "A",
   e: [$17 - 6 - 2 - "4,5" = "4,5"$. A alternativa B esquece o custo de cobrança. A alternativa C esquece as perdas ($17 - 2 - "4,5"$).]),
  (q: [Um CLO tem colateral de \$~360 milhões, classe A de \$~220 milhões, classe B de \$~60 milhões e classe C de \$~40 milhões. O índice de sobrecolateralização da classe B é mais próximo de:],
   a: [112,5%.], b: [128,6%.], c: [163,6%.], r: "B",
   e: [$360\/(220 + 60) = "128,6%"$. A alternativa A inclui a classe C no denominador, que é o teste da classe C. A alternativa C usa só a classe A.]),
  (q: [Um teste de cobertura de um CLO deixa de ser cumprido. A consequência mais provável é que:],
   a: [o gestor seja obrigado a emitir novas classes sênior.], b: [os cupons das classes sênior sejam suspensos.], c: [o caixa das classes inferiores seja desviado para amortizar as superiores.], r: "C",
   e: [O desvio reduz o saldo sênior até recompor o índice. A aumentaria a alavancagem. B inverte a lógica, pois o teste existe para proteger as classes sênior.]),
  (q: [Em um ABS de energia solar residencial, o período de pré-financiamento permite:],
   a: [usar parte dos recursos captados para comprar novos empréstimos depois do fechamento.], b: [que os proprietários deixem de pagar juros no primeiro ano.], c: [que os investidores resgatem o título antes do vencimento pelo valor de face.], r: "A",
   e: [A estrutura completa o conjunto nos meses seguintes à emissão. B descreve uma carência para o devedor, e C, uma opção de venda do investidor. Nenhuma das duas corresponde ao mecanismo.]),
))
