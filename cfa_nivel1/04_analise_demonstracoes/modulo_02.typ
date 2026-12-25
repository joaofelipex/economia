#import "../estilo.typ": *
== Módulo 2 --- Análise da demonstração do resultado

#objetivos[
  - Aplicar o modelo de reconhecimento de receita em cinco etapas a contratos com várias entregas, a contratos de longo prazo e a intermediários.
  - Reconhecer despesas pelo princípio da confrontação e medir o efeito de capitalizar um gasto em vez de lançá-lo como despesa.
  - Tratar operações descontinuadas, itens incomuns, mudanças de política, mudanças de estimativa e correção de erros.
  - Calcular o lucro por ação básico e diluído, inclusive com vários títulos conversíveis e efeitos antidilutivos.
  - Avaliar o desempenho com demonstração em base comum e margens.
]

=== 2.1 A estrutura do resultado

A demonstração do resultado (#emph[income statement]) mostra quanto a empresa ganhou em um período pelo *regime de competência* (#emph[accrual basis]): receitas quando os bens ou serviços são transferidos, despesas quando os recursos são consumidos, independentemente do momento do caixa. A sequência usual é receita, menos custo das mercadorias vendidas (#emph[cost of goods sold], COGS), igual a lucro bruto (#emph[gross profit]); menos despesas operacionais, igual a lucro operacional (#emph[operating income], próximo do EBIT); menos juros e tributos, igual a lucro líquido (#emph[net income]).

Despesas podem ser apresentadas *por natureza* (#emph[by nature]: salários, depreciação, matéria-prima) ou *por função* (#emph[by function]: custo das vendas, despesas administrativas, comerciais). Na apresentação por função, a depreciação fica distribuída entre várias linhas, e o analista precisa ir às notas ou ao fluxo de caixa para encontrá-la.

A *receita líquida* (#emph[net revenue]) já desconta devoluções, abatimentos e descontos esperados. *Ganhos e perdas* (#emph[gains and losses]) nascem de transações fora da atividade principal, como a venda de um caminhão da frota por valor diferente do contábil.

=== 2.2 Reconhecimento de receita em cinco etapas

IFRS 15 e ASC 606 usam o mesmo princípio: a receita é reconhecida quando o *controle* do bem ou serviço passa ao cliente, no valor que a empresa espera receber em troca. O caminho tem cinco etapas:

+ identificar o contrato com o cliente (partes comprometidas, direitos e termos definidos, substância comercial, recebimento provável);
+ identificar as *obrigações de desempenho* (#emph[performance obligations]), isto é, cada promessa de bem ou serviço *distinto*;
+ determinar o *preço da transação* (#emph[transaction price]), incluindo a parte variável;
+ alocar o preço às obrigações, na proporção dos *preços de venda individuais* (#emph[stand-alone selling prices]);
+ reconhecer a receita quando, ou à medida que, cada obrigação é cumprida.

Um bem ou serviço é distinto quando o cliente pode se beneficiar dele isoladamente, ou com outros recursos prontamente disponíveis, *e* quando a promessa é separável das demais no contrato. Tijolos e mão de obra em uma casa sob encomenda não são distintos: o cliente comprou a casa.

*Contraprestação variável* (#emph[variable consideration]), como bônus, multas e descontos por volume, é estimada pelo valor esperado ou pelo valor mais provável. Só entra no preço a parcela para a qual uma reversão significativa seja altamente improvável. Essa trava existe para impedir receitas otimistas que depois precisem ser desfeitas.

#exemplo("pacote com três entregas")[
  Em 1º de julho, a fictícia Voltare vende por \$~900 um pacote com equipamento, instalação e dois anos de suporte. Vendidos separadamente, custariam \$~700, \$~100 e \$~200, total de \$~1.000. Equipamento e instalação são concluídos no próprio dia, e os três itens são distintos.

  O desconto de 10% é repartido na proporção dos preços individuais:
  - equipamento: $900 times "0,70" = 630$;
  - instalação: $900 times "0,10" = 90$;
  - suporte: $900 times "0,20" = 180$, ou \$~7,50 por mês durante 24 meses.

  No primeiro ano (seis meses de suporte), a receita é $630 + 90 + 6 times "7,50" = 765$. Os \$~135 restantes ficam no passivo, como *passivo de contrato* ou receita diferida (#emph[contract liability], #emph[deferred revenue]), se o cliente pagou à vista.
]

O recebimento antecipado gera passivo; a entrega antes da cobrança gera ativo. Este é um *ativo de contrato* (#emph[contract asset]) enquanto o direito depender de outra condição além da passagem do tempo, e vira contas a receber quando se torna incondicional.

==== Ao longo do tempo ou em um momento

A receita é reconhecida *ao longo do tempo* (#emph[over time]) se ocorrer ao menos uma destas condições: o cliente consome o benefício enquanto a empresa trabalha; o trabalho cria ou melhora um ativo que o cliente já controla; ou o ativo não tem uso alternativo para a empresa e ela tem direito a pagamento pelo que já executou. Caso contrário, o reconhecimento é em um *momento específico* (#emph[point in time]), identificado por sinais como posse, título legal, riscos e aceite.

Em contratos de longo prazo, o progresso pode ser medido por insumos, em geral custos incorridos sobre custos totais estimados. É o método do *percentual concluído* (#emph[percentage-of-completion]):

$ "Receita acumulada" = "Preço do contrato" times "Custo incorrido acumulado" / "Custo total estimado" $

#exemplo("obra em três anos com revisão de custos")[
  A construtora Pilar assina contrato de \$~60 milhões, com custo estimado de \$~48 milhões. No ano 1, gasta \$~12 milhões. No ano 2, o custo acumulado chega a \$~36 milhões e a estimativa total sobe para \$~50 milhões. No ano 3, conclui a obra com custo total de \$~50 milhões.

  #table(columns: (1.6fr, 1fr, 1fr, 1fr),
    table.header([\$ milhões], [Ano 1], [Ano 2], [Ano 3]),
    [Progresso acumulado], [12/48 = 25%], [36/50 = 72%], [100%],
    [Receita acumulada], [15,0], [43,2], [60,0],
    [Receita do ano], [15,0], [28,2], [16,8],
    [Custo do ano], [12,0], [24,0], [14,0],
    [Lucro do ano], [3,0], [4,2], [2,8],
  )

  O lucro total é \$~10 milhões. A revisão de estimativa não reabre o ano 1: o ajuste entra no ano 2. Se o contrato passasse a indicar prejuízo, *toda* a perda esperada seria reconhecida de imediato.
]

==== Principal ou agente

Quem controla o bem antes de transferi-lo ao cliente é *principal* e registra a receita *bruta*. Quem apenas aproxima as partes é *agente* e registra só a comissão, *líquida*. Indícios de controle: responsabilidade pela entrega, risco de estoque e liberdade para fixar o preço.

#exemplo("mesmo lucro, margens distantes")[
  Uma plataforma intermedeia \$~10.000 em vendas, retém 12% e gasta \$~700 em operação. O lucro operacional é $"1.200" - 700 = 500$ nos dois casos. Como agente, a receita é \$~1.200 e a margem operacional, 41,7%. Como principal, a receita é \$~10.000, o custo é \$~8.800 e a margem, 5,0%. Comparar múltiplos de receita entre plataformas sem ler essa nota leva a conclusões erradas.
]

==== Outras aplicações

- *Licenças*: se o cliente recebe direito de *acesso* à propriedade intelectual, que o licenciador continua modificando (uma marca apoiada por campanhas), a receita é reconhecida ao longo do tempo. Se recebe direito de *uso* do que existe na data (um software pronto), em um momento.
- *Royalties* baseados em vendas são reconhecidos quando as vendas ocorrem.
- *Franquias* combinam taxa inicial, equipamentos e uso da marca; cada parte segue seu padrão.
- *Assinaturas* são reconhecidas ao longo do prazo, mesmo que cobradas no início. É o caso do *software como serviço* (#emph[software as a service]), em que o cliente acessa um programa hospedado pelo fornecedor e não recebe uma cópia dele.
- *Venda faturada com entrega adiada* (#emph[bill-and-hold]): a empresa fatura e guarda o produto. A receita só pode ser reconhecida antes da remessa se houver motivo real para o adiamento, como um pedido do cliente, se o produto estiver identificado como do cliente e pronto para envio, e se o vendedor não puder usá-lo nem entregá-lo a outro.
- *Custos para obter o contrato*, como a comissão que só é paga se a venda ocorre, são ativados quando recuperáveis e amortizados conforme a transferência dos bens ou serviços.
- *Direito de devolução*: a receita exclui o que se espera ser devolvido.

*Implicações para a análise.* Reconhecer cedo eleva receita, lucro, contas a receber ou ativo de contrato, e não eleva o caixa. Por isso, recebíveis crescendo bem mais que as vendas são um alerta. Queda da receita diferida em negócio de assinatura pode antecipar desaceleração antes de ela aparecer na receita. As notas mostram políticas, saldos de contrato, julgamentos e, em muitos casos, a receita contratada ainda por reconhecer.

=== 2.3 Reconhecimento de despesas

Três formas de associar gasto e período:

- *confrontação* (#emph[matching principle]): o custo é reconhecido no mesmo período da receita que ajudou a gerar; é o caso do COGS;
- *despesa do período* (#emph[period costs]): gastos sem ligação direta com uma venda, como salários administrativos;
- *alocação sistemática*: ativos duradouros, por depreciação e amortização.

A confrontação obriga a estimar. Vendas a prazo pedem provisão para perdas de crédito; produtos com garantia pedem despesa estimada no ano da venda, não no do conserto. Se a empresa vende \$~2.000 mil e estima garantia de 1,5%, lança \$~30 mil de despesa no ano e um passivo do mesmo valor. Quando gasta \$~22 mil em reparos, reduz caixa e passivo, sem nova despesa.

==== Capitalizar ou lançar como despesa

*Capitalizar* (#emph[capitalize]) é registrar o gasto como ativo e distribuí-lo no tempo. *Lançar como despesa* (#emph[expense]) é reduzir o lucro agora. A regra: capitaliza-se o que gera benefício futuro provável e mensurável. No imobilizado, isso inclui preço, frete, instalação e testes, tudo o que é necessário para o ativo ficar pronto para uso; treinamento de pessoal, manutenção rotineira e despesas administrativas vão para o resultado.

#exemplo("o mesmo gasto, duas contabilidades")[
  Capix e Despex são idênticas: começam com \$~1.000 em caixa e capital, geram \$~500 por ano de receita menos despesas pagas em caixa e gastam \$~300 no início do ano 1. Capix capitaliza e amortiza em três anos; Despex lança como despesa. Alíquota de 30%, imposto pago no ano e calculado sobre o lucro contábil; sem dividendos.

  #table(columns: (1.7fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    table.header([\$], [Capix 1], [Capix 2], [Capix 3], [Despex 1], [Despex 2], [Despex 3]),
    [Lucro antes do imposto], [400], [400], [400], [200], [500], [500],
    [Lucro líquido], [280], [280], [280], [140], [350], [350],
    [Caixa operacional], [380], [380], [380], [140], [350], [350],
    [Caixa de investimento], [−300], [0], [0], [0], [0], [0],
    [Ativo e patrimônio finais], [1.280], [1.560], [1.840], [1.140], [1.490], [1.840],
    [ROE sobre patrimônio médio], [24,6%], [19,7%], [16,5%], [13,1%], [26,6%], [21,0%],
  )

  O lucro somado é \$~840 nas duas, e o patrimônio final é o mesmo. Capix parece melhor no primeiro ano e pior depois, sem diferença econômica no negócio. No ano 1, seu caixa operacional é maior porque o gasto foi classificado como investimento. A variação total do caixa (80 contra 140 no ano 1, 380 contra 350 depois) difere só pelo imposto, que o exemplo calcula sobre o lucro contábil de cada uma; se a regra fiscal fosse a mesma para as duas, a variação total seria igual em todos os anos.
]

#table(columns: (1.5fr, 1.3fr, 1.3fr),
  table.header([Efeito em relação à alternativa], [Capitalizar], [Lançar como despesa]),
  [Lucro no primeiro ano], [Maior], [Menor],
  [Lucro nos anos seguintes], [Menor], [Maior],
  [Volatilidade do lucro], [Menor], [Maior],
  [Ativo total e patrimônio], [Maiores], [Menores],
  [Caixa operacional], [Maior], [Menor],
  [Caixa de investimento], [Menor], [Maior],
  [Dívida sobre patrimônio], [Menor], [Maior],
  [ROA e ROE no primeiro ano], [Em geral maiores], [Em geral menores],
  [ROA e ROE depois], [Menores], [Maiores],
)

Uma empresa que cresce sempre pode manter o lucro superior por muito tempo, pois a cada ano novos gastos são capitalizados em volume maior que a amortização dos antigos.

==== Juros capitalizados

Juros incorridos durante a construção de um ativo que demora a ficar pronto entram no custo do ativo (#emph[capitalized interest]) e viram depreciação. No fluxo de caixa, tradicionalmente acompanham o investimento. O índice de cobertura fica, então, otimista. O ajuste usual soma os juros capitalizados no período ao denominador e devolve ao EBIT a depreciação dos juros capitalizados no passado.

#exemplo("cobertura de juros ajustada")[
  EBIT de \$~500, despesa de juros de \$~120, juros capitalizados no ano de \$~30 e depreciação de \$~10 referente a juros capitalizados antes.
  $ "Cobertura reportada" = 500 / 120 = "4,17" quad quad "Cobertura ajustada" = (500 + 10) / (120 + 30) = "3,40" $
  Um credor que usa apenas o número publicado enxerga uma folga que não existe.
]

==== Pesquisa e desenvolvimento

Nas IFRS, *pesquisa* é despesa e *desenvolvimento* é capitalizado quando a empresa demonstra viabilidade técnica, intenção e capacidade de concluir e usar ou vender, benefício provável, recursos suficientes e mensuração confiável. Nos US GAAP, ambos são, em regra, despesa, com exceções para software: no destinado à venda, capitaliza-se após a viabilidade tecnológica; no de uso interno, a partir do momento em que o projeto está autorizado, financiado e com conclusão provável.

=== 2.4 Itens não recorrentes e mudanças contábeis

O objetivo da análise é projetar. Por isso, separa-se o que tende a se repetir do que não tende.

*Operações descontinuadas* (#emph[discontinued operations]) são componentes vendidos, ou classificados como mantidos para venda, que representam uma linha de negócio ou área geográfica separada (nos US GAAP, uma mudança estratégica com grande efeito). O resultado aparece *em linha única, líquido de imposto, depois do lucro das operações continuadas*, e os anos anteriores são reclassificados. Para projetar, parte-se do lucro das operações continuadas.

*Itens incomuns ou infrequentes* (#emph[unusual or infrequent items]), como reestruturação, venda de uma fábrica ou perda por enchente, ficam *dentro* das operações continuadas, antes do imposto, em linha separada quando relevantes. A categoria "extraordinário" não existe mais em nenhuma das normas. O analista decide caso a caso: uma empresa que anuncia "reestruturação" em quatro anos seguidos tem uma despesa recorrente.

#table(columns: (1.35fr, 1.4fr, 1.9fr),
  table.header([Mudança], [Tratamento], [Exemplo]),
  [Política contábil (#emph[change in accounting policy])], [*Retrospectivo*: reapresenta os períodos comparativos, salvo regra de transição ou impraticabilidade], [Trocar custo médio por FIFO],
  [Estimativa contábil (#emph[change in accounting estimate])], [*Prospectivo*: afeta o período atual e os futuros], [Rever vida útil, valor residual ou perda de crédito],
  [Erro de período anterior (#emph[prior-period error])], [*Retificação* das demonstrações anteriores (#emph[restatement]), com ajuste no saldo inicial de lucros acumulados], [Receita registrada em duplicidade no ano anterior],
)

#exemplo("mudança de vida útil")[
  Uma máquina de \$~500 mil, sem valor residual, vinha sendo depreciada em dez anos. No início do ano 5, a vida restante é revista de seis para três anos. O valor contábil é $500 - 4 times 50 = 300$ mil, e a nova depreciação é $300 \/ 3 = 100$ mil por ano. Os quatro anos passados não mudam. O lucro antes do imposto cai \$~50 mil por ano em relação ao plano anterior.
]

A correção de erro merece atenção especial porque pode revelar fraqueza de controles. A mudança de estimativa também merece: é legal, discreta e capaz de produzir exatamente o lucro de que a empresa precisava.

#prova[
  A pergunta típica descreve um fato e pede o tratamento. Vida útil e método de depreciação são estimativas (efeito prospectivo). Descontinuada vem líquida de imposto e fora das continuadas; item incomum vem antes do imposto e dentro delas. Método de estoque é política (efeito retrospectivo), com a exceção americana da passagem *para* LIFO, normalmente prospectiva.
]

=== 2.5 Lucro por ação básico

O *lucro por ação* (#emph[earnings per share], EPS) divide o lucro que cabe aos acionistas ordinários pela quantidade média de ações:

$ "EPS básico" = ("Lucro líquido" - "Dividendos preferenciais") / "Média ponderada das ações ordinárias em circulação" $

A *média ponderada* (#emph[weighted average number of shares outstanding], WASO) pondera cada emissão ou recompra pela fração do ano. *Desdobramentos* e *dividendos em ações* (#emph[stock splits], #emph[stock dividends]) são exceção: aplicam-se retroativamente, como se sempre tivessem existido, porque mudam o número de pedaços sem trazer recursos.

#exemplo("média ponderada com desdobramento")[
  Lucro líquido de \$~4.800 mil e dividendos preferenciais de \$~300 mil. Ações, em milhares: 1.000 em 1º de janeiro; emissão de 200 em 1º de abril; desdobramento de 2 por 1 em 1º de julho; recompra de 120 em 1º de outubro.

  Tudo é medido em ações pós-desdobramento:
  - janeiro a março: $"1.000" times 2 = "2.000"$, por 3/12, contribui com 500;
  - abril a setembro: $"1.200" times 2 = "2.400"$, por 6/12, contribui com 1.200;
  - outubro a dezembro: $"2.400" - 120 = "2.280"$, por 3/12, contribui com 570.

  A média é 2.270 mil ações, e o EPS básico é $"4.500" \/ "2.270" = "1,98"$.
]

=== 2.6 Lucro por ação diluído

Uma empresa tem *estrutura de capital complexa* (#emph[complex capital structure]) quando emitiu títulos que podem virar ações ordinárias: preferenciais conversíveis, dívida conversível, opções e bônus de subscrição. O *EPS diluído* (#emph[diluted EPS]) simula a conversão de todos os que *reduziriam* o EPS. Empresas de *estrutura simples* não têm esses títulos, e o diluído é igual ao básico. A fórmula geral é:

$ "EPS diluído" = ("Lucro líquido" - "Div. pref." + "Div. pref. conv." + "Juros conv."(1 - t)) / ("WASO" + "Ações da conversão" + "Ações das opções") $

*Método "se convertido"* (#emph[if-converted method]). Para a preferencial conversível, o dividendo deixa de ser pago e volta ao numerador, sem ajuste fiscal. Para a dívida conversível, volta o juro *líquido de imposto*, pois a despesa era dedutível. O denominador recebe as ações da conversão, ponderadas se o título foi emitido durante o ano.

*Método das ações em tesouraria* (#emph[treasury stock method]). Nas opções, supõe-se o exercício e a recompra de ações ao preço *médio* do período com o dinheiro recebido. As ações adicionais são:

$ "Ações adicionais" = "Opções" times (1 - "Preço de exercício" / "Preço médio de mercado") $

Opções com preço de exercício acima do preço médio não entram. As IFRS descrevem a conta de outro modo, como ações emitidas sem contraprestação, e chegam ao mesmo número.

#definicao("título antidilutivo")[
  Título cuja conversão *aumentaria* o EPS (#emph[antidilutive security]). Não entra no cálculo. O teste compara o efeito incremental do título (acréscimo do numerador dividido pelas novas ações) com o EPS calculado até aquele ponto: se o efeito for maior ou igual, o título fica de fora. Se as operações continuadas dão prejuízo, qualquer ação adicional reduziria o prejuízo por ação; todos os títulos são, então, antidilutivos.
]

O EPS diluído nunca pode ser maior que o básico. Havendo vários títulos, eles entram *do mais dilutivo ao menos dilutivo*, isto é, em ordem crescente de efeito incremental, e a inclusão para no primeiro que não reduzir o resultado.

#exemplo("cálculo completo com três títulos")[
  A Vértice (valores e quantidades em milhares) teve lucro líquido de \$~2.400, com 1.000 ações ordinárias o ano todo. Tem ainda:
  - preferenciais conversíveis com dividendo de \$~400, conversíveis em 250 ações;
  - dívida conversível de \$~2.000, cupom de 6%, conversível em 100 ações; imposto de 25%;
  - 120 opções com preço de exercício de \$~20; preço médio da ação de \$~30.

  *Básico:* $("2.400" - 400) \/ "1.000" = "2,00"$.

  *Efeitos incrementais:*
  - opções: $120 times (1 - 20 \/ 30) = 40$ ações, numerador zero, efeito 0;
  - dívida: $"2.000" times "6%" times (1 - "0,25") = 90$, dividido por 100, efeito 0,90;
  - preferenciais: $400 \/ 250 = "1,60"$.

  #table(columns: (1.6fr, 1fr, 1fr, 1fr, 1.2fr),
    table.header([Passo], [Numerador], [Ações], [EPS], [Decisão]),
    [Básico], [2.000], [1.000], [2,000], [],
    [Com opções], [2.000], [1.040], [1,923], [Dilui],
    [Com dívida], [2.090], [1.140], [1,833], [Dilui],
    [Com preferenciais], [2.490], [1.390], [1,791], [Dilui],
  )

  O EPS diluído é \$~1,79.
]

#exemplo("quando a ordem decide")[
  Mude um dado: as preferenciais da Vértice passam a ser conversíveis em 210 ações, e não 250. O efeito incremental é $400 \/ 210 = "1,90"$. Comparado ao básico de 2,00, pareceria dilutivo. Mas, depois das opções e da dívida, o EPS já é 1,833, menor que 1,90. Incluir as preferenciais daria $"2.490" \/ "1.350" = "1,844"$, acima de 1,833. Elas são antidilutivas na sequência, e o diluído é \$~1,83.
]

#fig("04_analise_demonstracoes/figuras/eps_sequencia", [EPS da Vértice a cada título incluído, do mais ao menos dilutivo. Com 210 ações na conversão, as preferenciais elevariam o EPS e ficam de fora.])

#calculadora[
  Na BA II Plus, guarde numerador e denominador em memórias: `2000 STO 1`, `1000 STO 2`. A cada título, some com `90 STO + 1` e `100 STO + 2`, e veja o EPS com `RCL 1 ÷ RCL 2 =`. Isso evita redigitar e permite desfazer a inclusão de um título antidilutivo com `STO −`.
]

#atencao[
  Erros comuns no EPS diluído: esquecer o imposto nos juros da dívida conversível; aplicar imposto ao dividendo preferencial; usar o preço de fechamento, e não o médio, nas opções; somar todas as opções ao denominador; e deixar de subtrair do lucro os dividendos das preferenciais *não* conversíveis.
]

=== 2.7 Análise com base comum e margens

A *demonstração em base comum* (#emph[common-size income statement], análise vertical) divide cada linha pela receita. Elimina o tamanho e revela a estrutura de custos. Vale também comparar o imposto de outra forma: em proporção ao lucro antes do imposto, o que dá a *alíquota efetiva* (#emph[effective tax rate]).

#table(columns: (1.7fr, 1fr, 1fr, 1fr, 1fr),
  table.header([Lume S.A.], [Ano 1 (\$)], [Ano 2 (\$)], [Ano 1 (%)], [Ano 2 (%)]),
  [Receita], [800], [1.000], [100,0], [100,0],
  [Custo das vendas], [480], [620], [60,0], [62,0],
  [Lucro bruto], [320], [380], [40,0], [38,0],
  [Vendas e administração], [160], [180], [20,0], [18,0],
  [Pesquisa e desenvolvimento], [40], [50], [5,0], [5,0],
  [Lucro operacional], [120], [150], [15,0], [15,0],
  [Juros], [20], [30], [2,5], [3,0],
  [Lucro antes do imposto], [100], [120], [12,5], [12,0],
  [Imposto (25% do lucro)], [25], [30], [3,1], [3,0],
  [Lucro líquido], [75], [90], [9,4], [9,0],
)

As margens principais são:

$ "Margem bruta" = "Lucro bruto" / "Receita" quad quad "Margem operacional" = "Lucro operacional" / "Receita" $
$ "Margem líquida" = "Lucro líquido" / "Receita" $

O lucro da Lume cresceu 20%, menos que a receita, que cresceu 25%. A margem operacional parada em 15% esconde duas forças opostas: o custo das vendas subiu dois pontos, e as despesas comerciais e administrativas caíram dois. A primeira pode indicar pressão de preço ou insumo mais caro; a segunda, diluição de custos fixos, que tem limite. A queda da margem líquida vem do financiamento, não da operação. Essa decomposição orienta as perguntas à administração.

A comparação entre empresas exige mesma classificação de custos. Uma empresa que põe frete no custo das vendas terá margem bruta menor que outra que o põe em despesa comercial, com a mesma margem operacional.

#resumo[
  - Receita segue a transferência de controle: contrato, obrigações, preço, alocação e reconhecimento.
  - O percentual concluído aplica o progresso acumulado ao preço e desconta o já reconhecido; perda esperada é registrada por inteiro.
  - Principal mostra receita bruta; agente, a comissão. O lucro é igual, a margem não.
  - Capitalizar eleva lucro, ativo, patrimônio e caixa operacional no início; a soma dos lucros é a mesma.
  - Operação descontinuada vem líquida de imposto, fora das continuadas; item incomum fica dentro.
  - Política muda retrospectivamente; estimativa, prospectivamente; erro exige reapresentação.
  - No EPS básico, pondere ações pelo tempo e aplique desdobramentos retroativamente.
  - No EPS diluído, inclua os títulos em ordem crescente de efeito incremental e pare quando deixarem de diluir.
  - Base comum separa mudança de estrutura de mudança de tamanho.
]

#questoes((
  (q: [Contrato de construção de \$~90 milhões, com custo estimado de \$~72 milhões. No ano 1, o custo foi de \$~18 milhões. Ao fim do ano 2, o custo acumulado é de \$~48 milhões e a estimativa total foi revista para \$~80 milhões. A receita do ano 2, em milhões, é mais próxima de:],
   a: [\$~31,5.], b: [\$~37,5.], c: [\$~54,0.], r: "A",
   e: [Ano 1: 18/72 = 25%, receita de 22,5. Fim do ano 2: 48/80 = 60%, receita acumulada de 54,0. Receita do ano: 54,0 − 22,5 = 31,5. A alternativa B usa a estimativa antiga (48/72). A alternativa C é a receita acumulada.]),
  (q: [Um site vende passagens de terceiros, não assume risco de estoque, não fixa preços e recebe comissão. A apresentação mais adequada da receita, comparada à de um principal, resulta em:],
   a: [mesma receita e mesma margem operacional.],
   b: [menor receita e maior margem operacional.],
   c: [menor receita e menor margem operacional.], r: "B",
   e: [O site é agente e registra só a comissão. O lucro não muda, e o denominador menor aumenta a margem. A alternativa A ignora a diferença entre bruto e líquido. A alternativa C erra o sentido: com o mesmo lucro sobre receita menor, a margem sobe.]),
  (q: [Comparada a uma empresa idêntica que lança o gasto como despesa, a que o capitaliza terá, no ano do gasto, mais provavelmente:],
   a: [caixa operacional menor e lucro maior.],
   b: [caixa operacional maior e lucro menor.],
   c: [caixa operacional maior e lucro maior.], r: "C",
   e: [O gasto capitalizado sai pelo caixa de investimento e só uma parte vira amortização no ano. Caixa operacional e lucro ficam maiores. A alternativa A erra o caixa, e a B erra o lucro.]),
  (q: [Uma máquina de \$~240 mil, sem valor residual, tinha vida útil de oito anos. Após três anos, a empresa conclui que restam apenas três. Com depreciação linear, a despesa do quarto ano é mais próxima de:],
   a: [\$~30 mil.], b: [\$~40 mil.], c: [\$~50 mil.], r: "C",
   e: [Valor contábil: 240 − 3 × 30 = 150. Nova despesa: 150/3 = 50. A alternativa A mantém a estimativa antiga. A alternativa B divide o custo original pela nova vida total de seis anos, como se a mudança fosse retroativa.]),
  (q: [Uma empresa passa do custo médio para o FIFO, e a troca é considerada mudança de política contábil. O tratamento mais adequado é:],
   a: [ajustar só o período atual e os futuros.],
   b: [lançar o efeito acumulado como item extraordinário.],
   c: [reapresentar os períodos anteriores divulgados.], r: "C",
   e: [Mudança de política exige aplicação retrospectiva. A alternativa A descreve mudança de estimativa. A alternativa B usa uma categoria que não existe mais nas normas.]),
  (q: [Lucro líquido de \$~15.620 e dividendos preferenciais de \$~1.420. Havia 6.000 ações ordinárias em 1º de janeiro; foram emitidas 1.800 em 1º de maio e recompradas 600 em 1º de novembro. O EPS básico é mais próximo de:],
   a: [\$~1,97.], b: [\$~2,00.], c: [\$~2,20.], r: "B",
   e: [Média: 6.000 + 1.800 × 8/12 − 600 × 2/12 = 7.100. EPS: 14.200/7.100 = 2,00. A alternativa A usa as 7.200 ações do fim do ano, sem ponderar. A alternativa C esquece os dividendos preferenciais.]),
  (q: [Existem 900 opções com preço de exercício de \$~40. O preço médio da ação no ano foi de \$~50. As ações acrescentadas ao denominador do EPS diluído são:],
   a: [180.], b: [225.], c: [720.], r: "A",
   e: [O exercício arrecada 36.000, que recompram 720 ações a \$~50. Restam 900 − 720 = 180. A alternativa B divide o ganho total de 9.000 pelo preço de exercício. A alternativa C informa as ações recompradas.]),
  (q: [Lucro líquido de \$~5.000, 2.000 ações ordinárias e nenhuma preferencial. Há dívida conversível de \$~10.000 com cupom de 5%, conversível em 500 ações. Alíquota de 30%. O EPS diluído é mais próximo de:],
   a: [\$~2,00.], b: [\$~2,14.], c: [\$~2,20.], r: "B",
   e: [Juros após imposto: 500 × 0,70 = 350. EPS: 5.350/2.500 = 2,14, abaixo do básico de 2,50. A alternativa A não devolve os juros ao numerador. A alternativa C devolve os juros sem descontar o imposto.]),
  (q: [Lucro líquido de \$~1.200, 600 ações ordinárias e preferenciais conversíveis com dividendo de \$~300, conversíveis em 120 ações. O EPS diluído a divulgar é mais próximo de:],
   a: [\$~1,50.], b: [\$~1,67.], c: [\$~2,00.], r: "A",
   e: [Básico: (1.200 − 300)/600 = 1,50. O efeito incremental é 300/120 = 2,50, maior que 1,50, portanto antidilutivo: o diluído é igual ao básico. A alternativa B é o resultado de converter mesmo assim (1.200/720). A alternativa C ignora os dividendos preferenciais.]),
  (q: [Em dois anos, a margem bruta de uma empresa subiu de 35% para 38% e a margem operacional caiu de 14% para 12%. A causa mais provável é:],
   a: [aumento das despesas operacionais em proporção à receita.],
   b: [aumento da despesa de juros em proporção à receita.],
   c: [aumento do custo das vendas em proporção à receita.], r: "A",
   e: [Entre lucro bruto e lucro operacional estão as despesas operacionais, que passaram de 21% para 26% da receita. Os juros (B) vêm depois do lucro operacional. Um custo maior (C) teria reduzido a margem bruta.]),
))
