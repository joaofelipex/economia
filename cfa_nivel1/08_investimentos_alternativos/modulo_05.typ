#import "../estilo.typ": *
== Módulo 5 --- Recursos naturais: terra, florestas, lavouras e commodities

#objetivos[
- Comparar terra nua, florestas e terras agrícolas quanto a renda, risco e flexibilidade.
- Avaliar a decisão de colher agora ou esperar.
- Relacionar preço à vista e preço futuro por meio de juros, armazenagem e rendimento de conveniência.
- Decompor o retorno de uma posição em futuros e explicar o efeito da rolagem em contango e em #emph[backwardation].
- Discutir riscos, proteção contra inflação e diversificação com recursos naturais.
]

=== 5.1 Duas portas de entrada

O investidor em recursos naturais (#emph[natural resources]) pode comprar a *fonte*, isto é, a terra que produz, ou o *produto*, a #emph[commodity]. São investimentos muito diferentes. A terra gera renda, exige gestão, é ilíquida e se parece com um imóvel. A #emph[commodity] não gera renda alguma, é homogênea, tem mercado futuro profundo e não se parece nem com um imóvel nem com uma ação.

=== 5.2 Terra nua, florestas e terras agrícolas

*Terra nua* (#emph[raw land]) é a propriedade sem edificações nem produção. O retorno vem da valorização e, às vezes, de um arrendamento. Quem compra espera que o uso mude: a cidade cresce, uma estrada chega, uma licença é concedida. Sem renda para pagar impostos e juros, é a forma mais especulativa das três.

*Florestas plantadas* (#emph[timberland]) combinam solo, árvores e venda de madeira. O retorno tem três fontes: crescimento biológico, variação do preço da madeira e valorização da terra. O crescimento é a mais particular. A árvore engorda sem olhar a bolsa e ainda muda de categoria, da madeira fina para celulose à madeira grossa para serraria, que vale mais por metro cúbico. E a colheita pode esperar: se o preço está baixo, deixa-se a árvore em pé. Esse adiamento é uma opção valiosa e é a marca da classe.

*Terras agrícolas* (#emph[farmland]) produzem culturas anuais (#emph[row crops]), como milho, soja e trigo, ou permanentes (#emph[permanent crops]), como café, laranja e uva. O retorno vem da venda da colheita ou do arrendamento, e da valorização da terra. Aqui não há como esperar: o grão maduro precisa ser colhido. A flexibilidade está em outro lugar, na troca da cultura anual a cada safra. Na cultura permanente nem isso existe, porque o pomar leva anos para produzir.

#table(columns: (1fr, 1.1fr, 1.25fr, 1.25fr),
  table.header([Aspecto], [Terra nua], [Florestas], [Terras agrícolas]),
  [Renda corrente], [Nenhuma ou pequena], [Irregular, na colheita], [Anual, por safra ou arrendamento],
  [Fonte típica do ganho], [Mudança de uso], [Crescimento biológico e madeira], [Colheita e terra],
  [Pode adiar a colheita?], [Não se aplica], [Sim, por anos], [Não],
  [Flexibilidade], [Vender ou desenvolver], [Momento do corte], [Trocar a cultura anual],
  [Riscos próprios], [Licenças, falta de renda], [Fogo, pragas, vento], [Clima, preços, água, política agrícola],
)

O investimento pode ser direto, por fundos, por REITs especializados ou por organizações que administram florestas para investidores institucionais (#emph[timberland investment management organizations], TIMOs). O proprietário de terras agrícolas pode explorá-las, assumindo risco de preço e de colheita, ou arrendá-las por um valor fixo, transferindo esse risco ao agricultor.

Há ainda uma camada ambiental. Florestas capturam carbono, e a venda de créditos pode acrescentar receita. O desmatamento, o uso de água e as disputas por terra trazem risco regulatório e de reputação.

#exemplo("arrendar a fazenda")[
Um fundo compra terras a \$12.000 por hectare e as arrenda por \$480 por hectare ao ano, já líquidos de impostos e manutenção. A renda corrente é 480 / 12.000 = 4,0%. Se a terra se valoriza 3% ao ano, o retorno total é de 7,0%. Uma quebra de safra não reduz o arrendamento fixo deste ano, mas pode reduzir o valor do próximo contrato e, com ele, o preço da terra.
]

#exemplo("cortar agora ou esperar")[
Um talhão contém madeira que valeria \$5.000 hoje. Em um ano, o volume cresce 6%. A taxa de desconto é de 7% e, para simplificar, o custo de manter o talhão é zero.

- *Preço esperado +2%:* valor em um ano = 5.000 × 1,06 × 1,02 = \$5.406. Valor presente: 5.406 / 1,07 = \$5.052. Esperar vale mais que cortar.
- *Preço esperado −3%:* 5.000 × 1,06 × 0,97 = \$5.141. Valor presente: 5.141 / 1,07 = \$4.805. Melhor cortar.

A regra é comparar o crescimento total do valor (volume e preço) com a taxa de desconto. No primeiro caso, 1,06 × 1,02 − 1 = 8,1%, acima de 7%. Árvores jovens crescem depressa e quase sempre compensam a espera. Com a idade, o crescimento desacelera e chega a hora do corte.
]

=== 5.3 Commodities: características

#emph[Commodities] são bens padronizados e intercambiáveis: energia (petróleo, gás), metais industriais (cobre, alumínio), metais preciosos (ouro, prata), grãos e produtos agrícolas (trigo, café, açúcar) e pecuária. Uma tonelada de cobre de certo grau equivale a qualquer outra, e por isso existe um mercado mundial em contratos padronizados.

A principal diferença em relação a ações e títulos é que uma #emph[commodity] *não gera fluxo de caixa*. Não há lucro nem cupom para descontar. O valor depende da oferta e da demanda, e quem guarda o produto ainda paga armazenagem e seguro.

A oferta reage devagar: abrir uma mina leva anos, plantar leva uma safra. A demanda também é pouco sensível ao preço no curto prazo. Com as duas curvas rígidas, um choque pequeno em estoques baixos move muito o preço. O preço alto estimula investimento, a oferta nova chega atrasada, sobra produto e o preço cai. Desse atraso nascem ciclos longos. Clima, geopolítica, câmbio e a atividade mundial completam o quadro.

=== 5.4 Preço à vista e preço futuro

O preço à vista (#emph[spot price]) vale para entrega imediata. O preço futuro (#emph[futures price]) é combinado hoje para entrega em uma data. A ligação entre os dois sai de uma arbitragem: quem quer o produto daqui a um ano pode comprar hoje e guardar, ou comprar no futuro. As duas formas devem custar o mesmo.

Guardar custa juros sobre o dinheiro empatado e armazenagem. Mas ter o produto à mão tem utilidade: uma refinaria com estoque não para quando falta petróleo. Esse benefício não monetário é o rendimento de conveniência (#emph[convenience yield]). Com custos e benefícios medidos no vencimento:

$ F_0(T) = S_0 (1 + r)^T + "custos de armazenagem" - "rendimento de conveniência" $

Em capitalização contínua, com as taxas anuais $c$ de armazenagem e $i$ de conveniência:

$ F_0(T) = S_0 e^((r + c - i) T) $

#definicao("contango e backwardation")[
O mercado está em *contango* quando o preço futuro é *maior* que o preço à vista e a curva sobe com o prazo. Está em *backwardation* quando o futuro é *menor* e a curva desce. Contango predomina com estoques folgados e conveniência baixa. #emph[Backwardation] aparece com escassez e conveniência alta.
]

#exemplo("de contango a backwardation")[
O produto custa \$80, os juros são de 5% ao ano e a armazenagem, \$3 pagos no fim do ano.

- *Estoques folgados*, conveniência de \$2: F = 80 × 1,05 + 3 − 2 = \$85,00. Como 85 > 80, contango.
- *Estoques baixos*, conveniência de \$9: F = 84 + 3 − 9 = \$78,00. Como 78 < 80, #emph[backwardation].

Nada mudou nos juros nem no armazém. O que mudou foi o valor de ter o produto agora.
]

#fig("08_investimentos_alternativos/figuras/curvas_futuros", [Curvas de preços futuros para o mesmo preço à vista de \$70. O investidor que mantém posição comprada precisa trocar periodicamente o contrato que vence por um mais longo.])

=== 5.5 O retorno de uma posição em futuros

Poucos investidores financeiros guardam petróleo. A maioria compra futuros, deposita garantia e, perto do vencimento, troca o contrato por outro mais longo, operação chamada de rolagem (#emph[roll]). O retorno, supondo que o valor inteiro da posição esteja garantido por caixa aplicado, tem três partes:

$ "Retorno total" = "retorno à vista" + "retorno de rolagem" + "retorno da garantia" $

- *Retorno à vista* (#emph[spot return] ou #emph[price return]): variação do preço do produto.
- *Retorno de rolagem* (#emph[roll return] ou #emph[roll yield]): convergência do preço futuro ao preço à vista. É *positivo* em #emph[backwardation] e *negativo* em contango, para quem está comprado.
- *Retorno da garantia* (#emph[collateral return]): juros sobre o caixa depositado.

#exemplo("mesmo preço à vista, retornos opostos")[
O preço à vista sobe de \$50 para \$52 em um trimestre. O investidor compra um futuro de três meses e o leva até o vencimento, quando futuro e à vista coincidem. A garantia rende 1% no trimestre. As parcelas são medidas sobre o preço à vista inicial.

#table(columns: (1.5fr, 1.2fr, 1.2fr),
  table.header([Parcela], [Futuro a \$48,50], [Futuro a \$51,50]),
  [Situação], [#emph[Backwardation]], [Contango],
  [À vista: (52 − 50) / 50], [4,0%], [4,0%],
  [Rolagem: (50 − F) / 50], [3,0%], [−3,0%],
  [Garantia], [1,0%], [1,0%],
  [Total], [8,0%], [2,0%],
)

Confira no caixa: no primeiro caso, o contrato ganha 52 − 48,50 = \$3,50, isto é, 7% de 50, mais 1% de juros.
]

Na prática, o retorno de rolagem de um fundo é calculado na data da troca, pela diferença entre o preço do contrato que se vende (próximo) e o do que se compra (distante), dividida pelo preço do próximo.

#exemplo("um ano de contango")[
Um fundo comprado em petróleo vende o contrato próximo a \$50,50 e compra o seguinte a \$51,50. A rolagem custa (50,50 − 51,50) / 50,50 = −1,98%. Com o mesmo dinheiro, o fundo passa a ter exposição a 50,50 / 51,50 = 98,06% dos barris de antes, isto é, 1,94% a menos.

Se a curva mantiver o formato e o preço à vista não sair do lugar, doze rolagens mensais assim acumulam $("50,50" \/ "51,50")^12 - 1 = -"21,0%"$. Um fundo pode perder um quinto do valor com a #emph[commodity] parada.
]

#atencao[O retorno de rolagem não é um pagamento recebido no dia da troca. Vender a \$50,50 e comprar a \$51,50 não dá prejuízo naquele instante. A perda aparece ao longo do mês seguinte, quando o contrato comprado a \$51,50 converge para um preço à vista mais baixo.]

=== 5.6 Formas de investir em commodities

- *Produto físico.* Faz sentido para metais preciosos, que têm muito valor em pouco volume. Para grãos ou petróleo, a armazenagem inviabiliza.
- *Futuros, termos, opções e swaps.* Exposição direta ao preço, com pouco capital inicial e liquidez. Exigem rolagem e chamadas de margem.
- *Fundos de índice e notas negociadas em bolsa* (#emph[exchange-traded products], ETPs). Acessíveis. A nota (ETN) acrescenta o risco de crédito do emissor.
- *Futuros administrados* (#emph[managed futures]) e consultores de negociação (#emph[commodity trading advisors], CTAs). Gestão ativa, comprada e vendida, muitas vezes baseada em tendências.
- *Fundos especializados.* Private equity em petróleo, mineração ou infraestrutura de energia.
- *Ações de produtoras.* A exposição ao preço é indireta: há risco da empresa, da bolsa, e a própria produtora pode ter travado preços.

=== 5.7 Risco, retorno e diversificação

*Commodities.* A volatilidade é alta e varia por produto. A correlação com ações e títulos foi baixa no longo prazo, porque os fatores que as movem (clima, estoques, geopolítica) não são os mesmos dos lucros. Gorton e Rouwenhorst (2006), com dados de 1959 a 2004, chegaram a encontrar correlação negativa. O número não é estável: em recessões globais a demanda cai e a correlação com ações sobe, como ocorreu na crise financeira de 2008. O argumento mais citado é a proteção contra a inflação, sobretudo a *inesperada*: preços de energia e alimentos entram nos índices de preços e sobem antes que contratos e cupons se ajustem. Ouro e petróleo não protegem do mesmo modo, e a proteção falha quando a inflação vem de salários ou serviços.

*Terra, florestas e lavouras.* Os retornos se apoiam em biologia e em alimentação, menos ligados ao ciclo financeiro. A renda e o próprio produto tendem a acompanhar a inflação. Como o preço da terra vem de laudos, valem as ressalvas do Módulo 2: parte da estabilidade medida é aparente.

*Diversificação dentro da classe.* Uma geada no Brasil e uma greve em uma mina no Chile são eventos independentes. Regiões, culturas e produtos diferentes reduzem o risco específico. Um índice de #emph[commodities] concentrado em energia não entrega isso.

#table(columns: (1.1fr, 1.3fr, 1.4fr),
  table.header([Risco], [Terra e florestas], [Commodities]),
  [Preço], [Produto e terra], [Direto e volátil],
  [Clima e desastres], [Destroem o ativo], [Movem o preço, às vezes a favor do comprado],
  [Liquidez], [Baixa], [Alta nos contratos principais],
  [Estrutura], [Gestão, arrendatários, licenças], [Rolagem, margem, contraparte],
  [Político], [Restrições à posse estrangeira, água, meio ambiente], [Tarifas, cotas, sanções],
)

O clima merece leitura cuidadosa. Uma seca prejudica o dono da fazenda seca e beneficia quem está comprado em futuros do grão, bem como o fazendeiro da região que teve chuva.

#prova[
- Rolagem para o comprado: contango = negativa; #emph[backwardation] = positiva. Para o vendido, o contrário.
- Conveniência alta e estoques baixos levam a #emph[backwardation]. Juros e armazenagem altos empurram para contango.
- Se a questão perguntar por que não se usa fluxo de caixa descontado para uma #emph[commodity], a resposta é que ela não gera caixa.
- Madeira: flexibilidade para *adiar o corte*. Culturas anuais: flexibilidade para *trocar o plantio*.
- Uma ação de petroleira não é o mesmo que exposição a petróleo.
]

#mercado[
O Fiagro é o fundo voltado às cadeias agroindustriais, com terras ou créditos do setor. Contratos futuros de boi gordo, milho, café e soja são negociados na B3. A compra de terras rurais por estrangeiros tem restrições legais. Não cai na prova.
]

#resumo[
- Terra gera renda e exige gestão; #emph[commodity] não gera caixa e tem mercado futuro.
- Terra nua depende de valorização; florestas crescem e permitem adiar o corte; lavouras dão renda anual e não esperam.
- Preço futuro = preço à vista com juros + armazenagem − conveniência.
- Contango: futuro acima do à vista. #emph[Backwardation]: abaixo.
- Retorno de futuros = à vista + rolagem + garantia.
- Contango prolongado corrói a posição comprada mesmo com o preço à vista parado.
- Oferta e demanda rígidas no curto prazo explicam a volatilidade.
- #emph[Commodities] ajudam principalmente contra inflação inesperada, com correlação em geral baixa que sobe em recessões globais.
]

#questoes((
  (q: [Uma #emph[commodity] custa \$40 à vista. Os juros são de 6% ao ano, a armazenagem custa \$1,50 e o rendimento de conveniência vale \$3,00, ambos no fim do ano. O preço futuro de um ano é:],
   a: [\$38,50.], b: [\$40,90.], c: [\$43,90.], r: "B",
   e: [40 × 1,06 + 1,50 − 3,00 = \$40,90. A esquece os juros (40 + 1,50 − 3,00). C esquece a conveniência (42,40 + 1,50).]),
  (q: [Um fundo mantém posição comprada em futuros de gás, e a curva está em contango. Se o preço à vista não mudar, a rolagem mais provavelmente:],
   a: [aumentará o retorno.], b: [não afetará o retorno.], c: [reduzirá o retorno.], r: "C",
   e: [Cada contrato é comprado acima do preço à vista e converge para baixo. A descreve #emph[backwardation]. B só valeria com a curva plana.]),
  (q: [O preço à vista passa de \$100 para \$103 em um semestre. O futuro de seis meses, comprado no início, custava \$98, e a garantia integral rendeu 1,5%. O retorno total da posição, sobre o preço à vista inicial, é:],
   a: [2,5%.], b: [4,5%.], c: [6,5%.], r: "C",
   e: [À vista 3% + rolagem (100 − 98) / 100 = 2% + garantia 1,5% = 6,5%. A usa a rolagem com sinal trocado. B omite a rolagem.]),
  (q: [Os estoques de um metal caem a níveis muito baixos e fabricantes temem parar a produção. O efeito mais provável na curva de futuros é:],
   a: [aumento da conveniência e tendência a #emph[backwardation].], b: [redução da conveniência e tendência a contango.], c: [aumento da armazenagem e tendência a contango.], r: "A",
   e: [Ter o metal agora vale mais, o que eleva o preço à vista em relação ao futuro. B inverte a relação com estoques. C não procede: com menos estoque, a armazenagem não encarece.]),
  (q: [A característica das florestas plantadas que mais as distingue das culturas anuais é a possibilidade de:],
   a: [adiar a colheita quando o preço está baixo.], b: [trocar a cultura a cada ano.], c: [receber renda anual constante.], r: "A",
   e: [A árvore continua crescendo em pé. B é a flexibilidade das culturas anuais. C não descreve a madeira, cuja renda se concentra nos cortes.]),
  (q: [Um investidor quer renda agrícola previsível e pouca exposição ao preço da próxima safra. A alternativa mais adequada é:],
   a: [comprar terras e operar a lavoura.], b: [comprar terras e arrendá-las por valor fixo.], c: [comprar futuros do grão produzido na região.], r: "B",
   e: [O arrendamento fixo transfere preço e produtividade ao agricultor. A assume os dois riscos. C é exposição pura ao preço, sem renda.]),
  (q: [Em comparação com terras agrícolas arrendadas, a terra nua mais provavelmente depende:],
   a: [mais de renda corrente.], b: [mais da valorização e da mudança de uso.], c: [mais do rendimento de conveniência.], r: "B",
   e: [Sem produção, o ganho vem da valorização. A descreve a terra arrendada. C é um conceito ligado a estoques de #emph[commodities], não à terra.]),
  (q: [Um analista afirma que avaliará cobre por fluxo de caixa descontado, como faria com uma ação. A crítica mais adequada é que:],
   a: [a volatilidade do cobre é baixa demais.], b: [a taxa de desconto do cobre é a taxa livre de risco.], c: [o cobre não gera fluxos de caixa a descontar.], r: "C",
   e: [O preço resulta de oferta, demanda e custos de carregamento. A está errada quanto ao fato, pois a volatilidade é alta. B discute a taxa sem resolver a falta de fluxos.]),
  (q: [A inclusão de #emph[commodities] em uma carteira de ações e títulos nominais é mais fácil de justificar como proteção contra:],
   a: [inflação inesperada.], b: [recessão global.], c: [curva de futuros em contango.], r: "A",
   e: [Choques de energia e alimentos elevam a inflação e os preços das #emph[commodities] ao mesmo tempo. Em recessões globais a demanda cai e elas tendem a cair com as ações. O contango é um custo da posição, não um risco da carteira a ser coberto.]),
))
