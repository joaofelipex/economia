#import "../estilo.typ": *
== Módulo 1 --- Características dos instrumentos de renda fixa
#objetivos[
- Identificar, na ficha de uma emissão, os elementos que determinam os fluxos de caixa: emissor, vencimento, principal, cupom, senioridade e cláusulas contingentes.
- Calcular o valor de cada cupom de um título de taxa fixa e de um título de taxa flutuante.
- Distinguir cupom, yield e curva de juros, e dizer quando um título negocia ao par, com prêmio ou com desconto.
- Explicar para que serve a escritura da emissão, quem é o agente fiduciário e de onde vem o dinheiro que paga cada tipo de título.
- Separar covenants afirmativos de negativos e reconhecer a diferença entre um teste de manutenção e um teste de incorrência.
]

=== 1.1 O que é um instrumento de renda fixa
Um instrumento de renda fixa (#emph[fixed-income instrument]) é uma dívida: alguém recebe dinheiro hoje e promete devolvê-lo, com remuneração, segundo um calendário escrito em contrato. A dívida pode ter a forma de empréstimo (#emph[loan]), negociado em particular entre um tomador e um banco ou grupo de bancos, ou de título (#emph[bond]), padronizado e dividido em unidades iguais que muitos investidores compram e revendem. Em ambos os casos, quem deve é o emissor ou tomador e quem empresta é o credor ou titular do título (#emph[bondholder]).

O nome "renda fixa" engana um pouco. O que está fixado é a #strong[regra] que determina os pagamentos, não necessariamente o valor deles. Um título que paga uma taxa de referência mais 1,5% ao ano é renda fixa, embora ninguém saiba hoje quanto ele pagará daqui a três anos. O que distingue a renda fixa das ações é a natureza da obrigação. O acionista recebe o que sobra depois de todos os outros; o credor tem um direito contratual, com data e valor definidos, e o descumprimento é um inadimplemento (#emph[default]) que abre caminho para medidas judiciais. Em troca dessa prioridade, o credor abre mão do ganho ilimitado: se a empresa multiplicar o lucro por dez, o cupom continua o mesmo.

Dessa assimetria nasce o modo de pensar do analista de renda fixa. O melhor resultado possível é, em geral, receber tudo o que foi prometido, e por isso a análise se concentra no que pode dar errado: a taxa de juros de mercado subir, o emissor deixar de pagar, a liquidez secar ou o emissor usar uma opção do contrato no momento menos conveniente para o investidor.

=== 1.2 Os elementos que definem um título
Diante de qualquer emissão, seis perguntas resumem o contrato. A tabela as organiza e indica o risco que cada resposta revela.

#table(columns: (1.1fr, 2.2fr, 1.7fr),
  table.header([Característica], [O que especifica], [Risco associado]),
  [Emissor (#emph[issuer])], [Quem deve e é responsável pelo pagamento], [Risco de crédito],
  [Vencimento (#emph[maturity])], [Data do último pagamento de principal], [Risco de taxa de juros e de crédito ao longo do prazo],
  [Principal (#emph[principal, par value, face value])], [Valor sobre o qual se calculam os juros e que será devolvido], [Perda de principal],
  [Cupom (#emph[coupon rate]) e frequência], [Taxa de juros contratual e quantas vezes por ano ela é paga], [Risco de reinvestimento],
  [Senioridade (#emph[seniority])], [Ordem de recebimento em caso de insolvência], [Perda dado o inadimplemento],
  [Cláusulas contingentes (#emph[contingency provisions])], [Opções do emissor ou do investidor], [Fluxos que mudam de data ou valor],
)

==== Emissor
Os emissores se dividem em governos nacionais (#emph[sovereign]), governos subnacionais e entidades públicas, organismos supranacionais, instituições financeiras e empresas não financeiras. Existem ainda as entidades de propósito específico (#emph[special purpose entities]), criadas para comprar ativos e emitir títulos lastreados neles, tema da securitização. Saber quem é juridicamente o devedor é mais importante do que parece. Uma holding pode emitir títulos sem possuir nada além de ações das subsidiárias; nesse caso, seus credores só recebem depois que os credores de cada subsidiária forem pagos.

==== Vencimento e prazo remanescente
A data de vencimento é fixada na emissão. O tempo que falta até ela é o prazo remanescente (#emph[tenor]), que encolhe todos os dias. Um título emitido com 15 anos e negociado há quatro tem prazo de 11 anos, e é esse número que governa sua sensibilidade a juros. A prática de mercado chama de instrumentos do mercado monetário (#emph[money market securities]) os que são emitidos com vencimento de até um ano, e de instrumentos do mercado de capitais (#emph[capital market securities]) os que são emitidos com mais de um ano. Títulos sem data de vencimento são perpétuos (#emph[perpetual bonds]).

==== Principal, cupom e frequência
O principal, também chamado de valor de face ou valor nominal, é a base de cálculo dos juros e o montante a devolver. Preços são cotados em porcentagem dele: uma cotação de 97,25 em um título de \$1.000 significa \$972,50. A taxa de cupom é sempre anual; se os pagamentos forem semestrais, cada um corresponde a metade dela.

$ "cupom por período" = ("taxa de cupom anual" times "principal") / "número de pagamentos por ano" $

Um título convencional, de taxa e principal fixos, é o título comum (#emph[plain vanilla] ou #emph[conventional bond]). Um título de cupom zero (#emph[zero-coupon bond] ou #emph[pure discount bond]) não paga juros periódicos: é vendido abaixo do principal e a remuneração vem da diferença. Já o título de taxa flutuante (#emph[floating-rate note], FRN) tem cupom igual a uma taxa de referência de mercado (#emph[market reference rate], MRR) mais uma margem cotada (#emph[quoted margin] ou #emph[spread]), expressa em pontos-base. Um ponto-base (#emph[basis point], bp) é um centésimo de ponto percentual, ou 0,01%. A referência é observada no início de cada período e o pagamento ocorre no fim.

==== Senioridade e contingências
A dívida sênior (#emph[senior]) recebe antes da subordinada (#emph[subordinated] ou #emph[junior]). A garantia real acrescenta outra dimensão: a dívida garantida (#emph[secured]) tem preferência sobre um ativo determinado, e a não garantida (#emph[unsecured]) conta apenas com o patrimônio geral do devedor. As cláusulas contingentes, por fim, dão a uma das partes o direito de alterar os fluxos quando certo evento ocorre ou quando lhe convém. Resgate antecipado, venda antecipada ao emissor e conversão em ações são os casos clássicos, estudados no próximo módulo.

#exemplo("Lendo a ficha de uma emissão")[
A fictícia Aurora Energia emite \$500 milhões em títulos sêniores de 10 anos, com valor de face de \$1.000, cupom de 6,4% ao ano pago semestralmente, vendidos a 97,25.

+ Número de títulos: $"500.000.000"\/"1.000" = "500.000"$.
+ Cupom semestral por título: $"1.000" times "0,064"\/2 = "32,00"$.
+ Captação bruta: $"500 milhões" times "0,9725" = "486,25 milhões"$.
+ Desembolso semestral de juros da empresa: $"500.000" times 32 = "16 milhões"$.
+ Total que cada título pagará até o fim: $20 times 32 + "1.000" = "1.640"$.

Observe que o cupom e a devolução se calculam sobre os \$1.000 de face, não sobre os \$972,50 que o investidor desembolsou. O desconto de \$27,50 é uma remuneração adicional, recebida no vencimento.

Se, em vez disso, a emissão fosse flutuante, trimestral, com margem de 150 pontos-base sobre uma referência hoje em 3,80%, o próximo cupom seria $"1.000" times ("0,0380" + "0,0150")\/4 = "13,25"$. O seguinte só seria conhecido na próxima data de fixação.
]

=== 1.3 Cupom, yield e curva de juros
A confusão mais custosa de quem começa é tratar cupom e yield como sinônimos. O cupom é fixado no contrato e não muda. O yield é a taxa que o mercado exige #strong[hoje] para carregar aquele título, e se manifesta por meio do preço. Quando a taxa exigida sobe, o único ajuste possível em um título de cupom fixo é a queda do preço.

#definicao("yield até o vencimento")[
O yield até o vencimento (#emph[yield to maturity], YTM) é a taxa de desconto única que iguala o valor presente de todos os fluxos prometidos ao preço de mercado. Ele é a taxa interna de retorno do título. Só coincide com o retorno realizado se o investidor carregar o papel até o fim, receber todos os pagamentos e reinvestir os cupons à mesma taxa.
]

A comparação entre as duas taxas diz como o título é negociado:

#table(columns: (1.4fr, 1fr, 2fr),
  table.header([Relação], [Preço], [Interpretação]),
  [Cupom maior que o yield], [Com prêmio (#emph[premium])], [O título paga mais do que o mercado exige; o comprador paga por isso],
  [Cupom igual ao yield], [Ao par (#emph[par])], [O cupom é exatamente a remuneração exigida],
  [Cupom menor que o yield], [Com desconto (#emph[discount])], [O ganho até o par completa a remuneração],
)

Uma medida mais simples é o yield corrente (#emph[current yield]), que divide o cupom anual pelo preço. No título da Aurora, $"64"\/"972,50" = "6,58%"$. Ele é maior que o cupom, porque o preço está abaixo do par, mas ainda omite o ganho de \$27,50 no vencimento.

Quando se colocam em um gráfico os yields de títulos do #strong[mesmo emissor], ou de emissores de crédito equivalente, com a mesma moeda e estrutura, contra os seus prazos, obtém-se a curva de juros (#emph[yield curve]). A exigência de homogeneidade é essencial: se cada ponto viesse de um emissor diferente, a inclinação misturaria prazo e risco de crédito. A curva dos títulos do governo serve de referência para todas as outras, e a distância entre o yield de um título e o da referência é o spread, que o Módulo 7 mede de várias maneiras.

#atencao[
O cupom é uma informação do passado: reflete as taxas e o risco de crédito na data da emissão. Um título com cupom de 9% não é "melhor" do que outro com cupom de 3%. Se os dois têm o mesmo emissor e prazo, o mercado ajusta os preços até que ofereçam yields próximos.
]

=== 1.4 A escritura da emissão e o agente fiduciário
#definicao("escritura da emissão")[
A escritura (#emph[bond indenture] ou #emph[trust deed]) é o contrato que regula a relação entre o emissor e os titulares. Nela estão a forma do título, o principal, os cupons, o calendário, as garantias, os covenants, os eventos de inadimplemento e os procedimentos para alterar as condições.
]

Seria impraticável que cada um dos milhares de titulares fiscalizasse o emissor. Por isso, a escritura nomeia um agente fiduciário (#emph[trustee]), normalmente uma instituição financeira, que atua em nome dos investidores. Em tempos normais, o trabalho é administrativo: guardar documentos, controlar os recursos e os pagamentos, receber os relatórios do emissor. Se houver descumprimento, o agente pode declarar o inadimplemento, convocar assembleias e executar garantias, sempre representando os titulares. Um ponto que costuma ser cobrado é que o agente fiduciário é remunerado pelo emissor, mas seu dever é para com os investidores.

Os investidores devem procurar na escritura quatro blocos de informação.

==== Entidade legal e fonte de pagamento
De onde sai o dinheiro? A resposta varia com o emissor, e é a primeira questão de crédito.

#table(columns: (1.25fr, 2.6fr),
  table.header([Tipo de título], [Fonte principal de pagamento]),
  [Soberano (#emph[sovereign])], [Poder de tributar e, em moeda própria, capacidade de emissão monetária],
  [Obrigação geral de governo local (#emph[general obligation bond])], [Arrecadação geral e outras receitas do ente público],
  [Título de receita (#emph[revenue bond])], [Tarifas ou pedágios do projeto financiado],
  [Supranacional], [Pagamento dos empréstimos concedidos e capital aportado ou prometido pelos países-membros],
  [Corporativo sem garantia], [Fluxo de caixa operacional da empresa],
  [Corporativo com garantia], [Fluxo de caixa operacional e, em segundo lugar, a venda do ativo dado em garantia],
  [Securitizado (#emph[asset-backed security])], [Fluxos gerados pela carteira de ativos transferida ao veículo],
)

==== Garantias e reforços
Na dívida garantida, bens ou direitos ficam vinculados ao pagamento. Há ainda mecanismos de reforço de crédito (#emph[credit enhancements]), que reduzem a perda esperada do investidor. Os internos nascem da própria estrutura, como a subordinação de uma parte dos títulos, o excesso de garantias (#emph[overcollateralization]) e a diferença entre os juros recebidos dos ativos e os pagos aos títulos (#emph[excess spread]). Os externos dependem de terceiros, como a fiança bancária, a carta de crédito e o seguro. O reforço externo carrega um risco evidente: vale tanto quanto a saúde financeira de quem garante.

==== Finalidade dos recursos
A escritura pode restringir o uso do dinheiro, obrigação comum em títulos verdes (#emph[green bonds]), cujos recursos devem financiar projetos ambientais. Em títulos ligados a metas de sustentabilidade (#emph[sustainability-linked bonds]) o uso é livre, mas o cupom se altera caso a empresa não cumpra a meta combinada.

==== Covenants
São as promessas adicionais que o emissor faz para preservar sua capacidade de pagar. Merecem uma seção própria.

=== 1.5 Covenants afirmativos e negativos
Depois de receber o dinheiro, os acionistas têm incentivos para agir contra os credores: distribuir o caixa em dividendos, tomar mais dívida com prioridade igual ou superior, vender os melhores ativos ou investir em projetos muito arriscados, cujos ganhos são seus e cujas perdas são divididas. Os covenants (#emph[covenants]) existem para conter esse conflito.

#definicao("covenants afirmativos e negativos")[
Um covenant afirmativo (#emph[affirmative covenant]) obriga o emissor a #strong[fazer] algo. É em geral administrativo e quase não restringe a gestão. Um covenant negativo (#emph[negative covenant]) #strong[proíbe ou limita] uma conduta. É mais custoso para o emissor e protege o credor de forma mais direta.
]

#table(columns: (1fr, 1fr),
  table.header([Afirmativos: o emissor se compromete a], [Negativos: o emissor se compromete a não]),
  [Pagar juros e principal nas datas], [Contrair dívida acima de um limite],
  [Entregar demonstrações financeiras no prazo], [Oferecer ativos em garantia a outros credores (#emph[negative pledge])],
  [Usar os recursos na finalidade declarada], [Distribuir dividendos ou recomprar ações além do permitido],
  [Cumprir a lei e pagar tributos], [Vender ativos relevantes sem reinvestir ou quitar dívida],
  [Manter seguros e conservar os bens], [Fundir-se ou mudar de negócio sem proteção aos credores],
)

Duas cláusulas afirmativas têm nome próprio. A de inadimplemento cruzado (#emph[cross-default]) determina que o não pagamento de outra dívida do emissor também configura inadimplemento desta. A de igualdade de tratamento (#emph[pari passu]) garante que o título terá, no mínimo, a mesma prioridade das demais obrigações da mesma classe. A primeira impede que o emissor escolha a quem dar calote; a segunda impede que credores de mesma classe sejam preteridos.

==== Testes de manutenção e de incorrência
Os covenants financeiros costumam exigir que um índice permaneça dentro de um limite. Importa saber #strong[quando] o índice é verificado. No teste de manutenção (#emph[maintenance test]), a verificação é periódica, e o simples enfraquecimento do negócio pode configurar descumprimento. No teste de incorrência (#emph[incurrence test]), a verificação só ocorre quando o emissor pretende realizar certa ação, como tomar nova dívida ou pagar dividendos. O primeiro é típico de empréstimos bancários tradicionais; o segundo, de títulos. Para o credor, a manutenção protege mais, porque o traz à mesa de negociação antes que o caixa acabe.

#exemplo("O mesmo limite, dois testes diferentes")[
A fictícia Porto Azul Logística tem dívida líquida de \$1.350 milhões e EBITDA de \$420 milhões. A escritura fixa em 3,5 vezes o limite de dívida líquida sobre EBITDA.

*Situação inicial.* O índice é $"1.350"\/420 = "3,21"$ vezes, dentro do limite. A dívida máxima compatível é $"3,5" times 420 = "1.470"$, e a empresa ainda pode tomar $"1.470" - "1.350" = 120$ milhões, supondo que o EBITDA não mude.

*Um ano depois.* O EBITDA cai para \$380 milhões e a dívida não se altera. O índice passa a $"1.350"\/380 = "3,55"$ vezes.

- Se o covenant for de #strong[manutenção], houve descumprimento, embora a empresa não tenha tomado nenhuma decisão nova. O credor pode cobrar uma tarifa para perdoar a violação, exigir garantias ou, no limite, pedir vencimento antecipado.
- Se o covenant for de #strong[incorrência], não há violação. A empresa apenas fica impedida de contrair nova dívida enquanto o índice estiver acima de 3,5.

A redação de uma única frase da escritura muda, portanto, o momento em que os credores ganham poder de negociação.
]

Covenants demais também prejudicam. Se a empresa não pode vender uma unidade deficitária nem financiar um bom projeto, sua capacidade de pagar diminui. A boa escritura protege o credor deixando espaço para a operação. Emissores de grau de investimento costumam aceitar poucos covenants; os de alto rendimento, muitos mais, porque a distância entre eles e o inadimplemento é menor.

#prova[
- Diante de uma lista de cláusulas, pergunte se a frase começa com "fará" ou "não fará". Manter seguro, entregar relatórios, #emph[cross-default] e #emph[pari passu] são afirmativas; #emph[negative pledge], limite de dívida e restrição a dividendos são negativas.
- Verifique a frequência dos cupons antes de fazer qualquer conta. Taxa anual de 5% com pagamento semestral são 2,5% por período.
- #emph[Tenor] é o prazo que falta, não o prazo original.
- O #emph[trustee] representa os investidores, ainda que seja nomeado e pago pelo emissor.
- A curva de juros compara prazos diferentes mantendo constantes o emissor e as demais características.
]

#mercado[
O equivalente local da #emph[indenture] é a escritura de emissão de debêntures, e o do #emph[trustee] é o agente fiduciário previsto na Lei das Sociedades por Ações (Lei 6.404/1976). Índices como dívida líquida sobre EBITDA aparecem com frequência entre as hipóteses de vencimento antecipado. Isso não cai na prova.
]

=== 1.6 Riscos do investidor em renda fixa
Os módulos seguintes tratam cada risco em detalhe, mas convém ter o mapa desde já, porque as características acima só fazem sentido à luz deles.

- Risco de taxa de juros (#emph[interest rate risk]): se o yield exigido sobe, o preço cai. Cresce com o prazo e diminui com o cupom.
- Risco de reinvestimento (#emph[reinvestment risk]): se as taxas caem, os cupons são reaplicados a taxas menores. Age em sentido oposto ao anterior.
- Risco de crédito (#emph[credit risk]): o emissor pode não pagar ou ter a percepção de risco piorada, o que derruba o preço mesmo sem inadimplemento.
- Risco de liquidez (#emph[liquidity risk]): vender depressa pode exigir um desconto relevante.
- Risco de resgate antecipado (#emph[call risk]): o emissor recompra o título quando as taxas caem, exatamente quando o investidor preferiria mantê-lo.
- Risco de inflação (#emph[inflation risk]): pagamentos nominais fixos perdem poder de compra.

Títulos do governo em moeda própria eliminam boa parte do risco de crédito, mas não os demais. Um título soberano de 30 anos é seguro quanto ao recebimento e, ao mesmo tempo, muito volátil no preço.

#resumo[
- Renda fixa é dívida: a regra dos pagamentos é contratual, ainda que o valor varie.
- Emissor, vencimento, principal, cupom, senioridade e contingências resumem um título.
- Até um ano na emissão: mercado monetário. Acima disso: mercado de capitais.
- O cupom de um flutuante é a taxa de referência mais a margem; a taxa é fixada no início do período e paga no fim.
- Cupom acima do yield significa prêmio; abaixo, desconto; igual, par.
- A escritura contém os direitos e deveres; o agente fiduciário age em nome dos titulares.
- A fonte de pagamento depende do emissor: tributos, tarifas, caixa operacional ou carteira de ativos.
- Covenants afirmativos mandam fazer; negativos proíbem ou limitam.
- O teste de manutenção é periódico; o de incorrência só ocorre quando o emissor quer agir.
]

#questoes((
  (q: [Um título foi emitido há quatro anos com vencimento original de 15 anos e valor de face de \$1.000. O prazo remanescente (#emph[tenor]) do título é:],
    a: [4 anos.], b: [11 anos.], c: [15 anos.], r: "B",
    e: [O #emph[tenor] é o tempo que falta: 15 − 4 = 11 anos. A alternativa A usa o tempo já decorrido, e a C, o prazo original de emissão.]),
  (q: [Um título flutuante de valor de face \$1.000 paga cupom semestral igual à taxa de referência mais 90 pontos-base. A taxa de referência fixada no início do período era de 4,25% ao ano. O cupom do período é mais próximo de:],
    a: [\$21,25.], b: [\$25,75.], c: [\$51,50.], r: "B",
    e: [A taxa anual é 4,25% + 0,90% = 5,15%, e o cupom semestral é 1.000 × 5,15% / 2 = 25,75. A alternativa A esqueceu a margem de 90 pontos-base; a C usou a taxa anual inteira, sem dividir por dois.]),
  (q: [Qual das cláusulas a seguir é mais provavelmente um covenant afirmativo?],
    a: [Entregar demonstrações financeiras auditadas em até 90 dias do fim do exercício.], b: [Não oferecer ativos em garantia a outros credores.], c: [Manter dividendos abaixo de 40% do lucro líquido.], r: "A",
    e: [Entregar relatórios é uma obrigação de fazer, administrativa. B é a cláusula de #emph[negative pledge] e C limita distribuições; ambas restringem a conduta do emissor e são negativas. A palavra "manter" em C não muda isso: o efeito é proibir pagamentos acima do teto.]),
  (q: [A escritura de uma empresa limita a dívida líquida a 4,0 vezes o EBITDA por meio de um teste de incorrência. O EBITDA cai e o índice sobe de 3,6 para 4,3 vezes, sem nova dívida. A consequência mais provável é que a empresa:],
    a: [esteja em inadimplemento e deva pagar o principal imediatamente.], b: [precise vender ativos até que o índice volte a 4,0 vezes.], c: [fique impedida de contrair nova dívida, sem ter violado a escritura.], r: "C",
    e: [O teste de incorrência só é aplicado quando o emissor toma a iniciativa de uma ação restrita. A queda do EBITDA não o aciona. As alternativas A e B descreveriam possíveis desdobramentos de um teste de manutenção, que é verificado periodicamente.]),
  (q: [Um título de cupom fixo de 5% negocia a 103,2% do par. É mais provável que o yield até o vencimento seja:],
    a: [inferior a 5%.], b: [igual a 5%.], c: [superior a 5%.], r: "A",
    e: [Preço acima do par indica que o cupom supera a taxa exigida; logo, o yield é menor que 5%. O yield seria igual ao cupom apenas com preço ao par (B) e superior apenas com preço abaixo do par (C).]),
  (q: [A cláusula que faz do não pagamento de outra dívida do mesmo emissor também um evento de inadimplemento do título é:],
    a: [#emph[pari passu].], b: [#emph[cross-default].], c: [#emph[negative pledge].], r: "B",
    e: [O #emph[cross-default] estende o inadimplemento de uma obrigação às outras. A cláusula #emph[pari passu] trata da igualdade de prioridade entre obrigações da mesma classe, e o #emph[negative pledge] proíbe dar ativos em garantia a terceiros.]),
  (q: [Para construir uma curva de juros que isole o efeito do prazo, um analista deve reunir títulos:],
    a: [de prazo semelhante e emissores de qualidade de crédito variada.], b: [de prazos diferentes, com o maior número possível de emissores.], c: [de prazos diferentes, com o mesmo emissor e características semelhantes.], r: "C",
    e: [A curva relaciona yield e prazo, mantendo constantes crédito, moeda e estrutura. A alternativa A mediria o prêmio de crédito, não o efeito do prazo; a B misturaria os dois efeitos.]),
  (q: [A fonte de pagamento mais característica de um #emph[revenue bond] emitido para financiar uma ponte é:],
    a: [o pedágio cobrado dos usuários da ponte.], b: [a arrecadação geral do governo emissor.], c: [o capital prometido por países-membros.], r: "A",
    e: [Títulos de receita dependem do caixa do próprio projeto. A arrecadação geral (B) sustenta as obrigações gerais, e o capital de países-membros (C) apoia os títulos de organismos supranacionais.]),
  (q: [Em relação ao agente fiduciário (#emph[trustee]) de uma emissão, a afirmação mais correta é que ele:],
    a: [negocia o preço da emissão em nome da empresa.], b: [garante com recursos próprios o pagamento dos cupons.], c: [atua em nome dos titulares, embora seja nomeado pelo emissor.], r: "C",
    e: [O agente fiduciário fiscaliza o cumprimento da escritura e representa os titulares. A formação de preço (A) cabe aos bancos coordenadores, e a garantia de pagamento (B) seria um reforço de crédito externo, dado por um garantidor, não pelo agente.]),
))
