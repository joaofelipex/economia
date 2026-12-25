#import "../estilo.typ": *
== Módulo 2 --- Fluxos de caixa e tipos de títulos
#objetivos[
- Montar o cronograma de pagamentos de títulos com principal no vencimento, com amortização parcial e com amortização total.
- Calcular cupons flutuantes sujeitos a teto e piso, cupons crescentes, pagamentos em espécie e cupons indexados à inflação.
- Dizer a quem beneficia cada opção embutida e o que isso faz com o yield exigido.
- Obter razão, valor e prêmio de conversão de um título conversível.
- Explicar como o local de emissão, a forma de registro e a tributação influenciam a emissão e a negociação dos títulos.
]

=== 2.1 Como o principal é devolvido
O cupom é só metade da história. O calendário de devolução do principal determina quanto crédito continua em aberto a cada data e, portanto, quanto o investidor tem a perder se o emissor falhar. Há três formatos básicos.

#definicao("bullet, amortização parcial e amortização total")[
Em um título #emph[bullet], os pagamentos periódicos contêm só juros e todo o principal é pago no vencimento. Em um título totalmente amortizado (#emph[fully amortizing]), cada pagamento contém juros e principal, e o saldo chega a zero na última prestação. Em um título parcialmente amortizado (#emph[partially amortizing]), as prestações devolvem parte do principal, e o restante é pago de uma vez no fim, em uma parcela chamada de balão (#emph[balloon payment]).
]

Com pagamentos iguais, a prestação de um empréstimo totalmente amortizado é a anuidade cujo valor presente é igual ao principal:

$ "PMT" = "PV" times r / (1 - (1 + r)^(-N)) $

Se houver um balão $B$ no fim, basta retirar do principal o valor presente do balão e amortizar o que resta:

$ "PMT" = ("PV" - B / (1 + r)^N ) times r / (1 - (1 + r)^(-N)) $

#exemplo("Três maneiras de pagar a mesma dívida")[
Uma dívida de \$1.000, com cinco anos, juros de 8% ao ano e pagamentos anuais.

*Bullet.* Quatro pagamentos de \$80 e um quinto de \$1.080. Juros totais: \$400.

*Amortização total.* O fator de anuidade é $(1 - "1,08"^(-5))\/"0,08" = "3,9927"$, e a prestação é $"1.000"\/"3,9927" = "250,46"$. No primeiro ano, os juros são $"1.000" times "0,08" = 80$ e a amortização é $"250,46" - 80 = "170,46"$; o saldo cai para \$829,54, e os juros do ano 2 incidem sobre ele.

#table(columns: (auto, 1fr, 1fr, 1fr, 1fr),
  table.header([Ano], [Prestação], [Juros], [Principal], [Saldo final]),
  [1], [250,46], [80,00], [170,46], [829,54],
  [2], [250,46], [66,36], [184,09], [645,45],
  [3], [250,46], [51,64], [198,82], [446,63],
  [4], [250,46], [35,73], [214,73], [231,90],
  [5], [250,46], [18,55], [231,90], [0,00],
)

*Amortização parcial com balão de \$400.* O valor presente do balão é $400\/"1,08"^5 = "272,23"$; a prestação é $("1.000" - "272,23" )\/"3,9927" = "182,27"$. No quinto ano o investidor recebe a prestação e o balão, $"182,27" + 400 = "582,27"$.

Os juros totais são de \$252,28 na amortização total, de \$311,37 na parcial e de \$400,00 no #emph[bullet]. A taxa é a mesma nos três casos. O que muda é o saldo sobre o qual ela incide.
]

#fig("06_renda_fixa/figuras/p1_amortizacao", [Pagamentos anuais de uma dívida de \$1.000 a 8% em cinco anos, conforme o perfil de amortização. Na amortização total, a prestação é constante, mas a parcela de juros cai e a de principal sobe.])

Para o investidor, a amortização antecipada reduz o risco de crédito, porque o saldo exposto diminui, e aumenta o risco de reinvestimento, porque mais dinheiro volta antes do fim. Hipotecas residenciais e empréstimos de veículos são exemplos usuais de amortização total; títulos corporativos e soberanos costumam ser #emph[bullet].

==== Fundo de amortização
Um fundo de amortização (#emph[sinking fund]) obriga o emissor a retirar de circulação uma parte da emissão a cada ano, por meio do agente fiduciário, com sorteio dos títulos resgatados ou compra em mercado. Para o conjunto dos investidores, o risco de crédito cai. Para cada titular aparece um risco de reinvestimento, porque seu título pode ser sorteado e pago ao par quando as taxas de mercado estão mais baixas e o preço está acima do par.

==== Estruturas em cascata
Em títulos lastreados em ativos, a emissão costuma ser dividida em classes, e uma regra de prioridade, a cascata de pagamentos (#emph[waterfall]), determina quem recebe principal primeiro. Classes sêniores são amortizadas antes, e as subordinadas absorvem as primeiras perdas. O tema volta nos módulos de securitização.

=== 2.2 Cupons que variam
==== Taxa flutuante, com teto e piso
O cupom do flutuante acompanha a taxa de referência, e por isso o preço oscila pouco: quando as taxas de mercado sobem, o cupom seguinte também sobe. O que continua fixo é a margem. Se a percepção de crédito piorar e o mercado passar a exigir margem maior do que a contratada, o preço cairá mesmo em um flutuante.

O contrato pode impor limites ao cupom. O teto (#emph[cap]) é o máximo que o emissor paga e, portanto, beneficia o #strong[emissor]. O piso (#emph[floor]) é o mínimo que o investidor recebe e beneficia o #strong[investidor]. Quando os dois existem, o título é chamado de #emph[collared floater].

$ "cupom" = min("teto", max("piso", "MRR" + "margem" ) ) $

#exemplo("Flutuante com teto e piso")[
Um título paga a taxa de referência mais 120 pontos-base, com piso de 3,5% e teto de 7,0%, em bases anuais.

#table(columns: (auto, 1fr, 1fr, 1fr, 1.6fr),
  table.header([Período], [MRR], [MRR + margem], [Cupom], [Limite acionado]),
  [1], [2,0%], [3,2%], [3,5%], [Piso: o investidor ganha 0,3 ponto],
  [2], [4,5%], [5,7%], [5,7%], [Nenhum],
  [3], [6,3%], [7,5%], [7,0%], [Teto: o emissor economiza 0,5 ponto],
)

Repare que a comparação com os limites se faz #strong[depois] de somar a margem. No período 3, com o cupom travado em 7%, o flutuante passa a se comportar como título de taxa fixa, e seu preço volta a ser sensível a novas altas de juros.
]

==== Cupom crescente e cupom ligado a crédito
Em um título de cupom crescente (#emph[step-up bond]), o cupom aumenta em datas ou eventos predefinidos. A alta pode ser ligada a tempo, a um rebaixamento de rating ou ao descumprimento de uma meta ambiental. O aumento após rebaixamento compensa em parte o investidor pela piora do crédito, embora também onere o emissor quando ele está mais frágil. Quando o cupom varia com o rating do próprio emissor, sobe se a nota cai e recua se ela melhora, usa-se também o nome cupom ligado a crédito (#emph[credit-linked coupon]). No mercado de derivativos, a nota ligada a crédito (#emph[credit-linked note]) costuma designar outra família: um título cujo cupom ou principal depende de um evento de crédito em uma entidade de referência, que pode ser diferente do emissor.

==== Pagamento em espécie
O título com pagamento em espécie (#emph[payment-in-kind], PIK) permite ao emissor pagar juros com mais dívida em vez de dinheiro. A saída de caixa é adiada, mas o principal cresce como juros compostos. A estrutura é usada por empresas muito alavancadas, e seu uso costuma ser sinal de caixa apertado; os investidores exigem yield maior por isso.

==== Indexados
Em um título indexado (#emph[index-linked bond]), os fluxos seguem um índice, na maioria das vezes de preços ao consumidor. Há duas mecânicas principais:

- Principal indexado (#emph[capital-indexed bond]): o principal é corrigido pela inflação e o cupom, de taxa real fixa, incide sobre o principal corrigido. É o desenho dos TIPS (#emph[Treasury Inflation-Protected Securities]) do Tesouro americano, que ainda garantem no vencimento, no mínimo, o principal original.
- Cupom indexado (#emph[interest-indexed bond]): só o cupom é corrigido; o principal devolvido é o nominal da emissão, sem proteção.

==== Cupom zero e cupom diferido
O título de cupom zero elimina o risco de reinvestimento, porque não há cupons, e tem a maior sensibilidade a juros entre títulos de mesmo prazo. O título de cupom diferido (#emph[deferred coupon bond]) não paga juros nos primeiros anos e paga cupons maiores depois. É conveniente para projetos em construção, que demoram a gerar caixa.

#exemplo("PIK e principal indexado")[
*PIK.* Uma dívida de \$1.000 com juros de 10% ao ano, pagos em espécie por três anos. O saldo passa a $"1.000" times "1,10"^3 = "1.331"$. Se fosse paga em dinheiro, a dívida continuaria em \$1.000, com desembolsos anuais de \$100.

*Principal indexado.* Um título de \$1.000 paga cupom real de 2% ao ano, em parcelas semestrais. O índice de preços sobe 1,5% no primeiro semestre e 1,2% no segundo.

+ Principal ao fim do semestre 1: $"1.000" times "1,015" = "1.015,00"$; cupom: $"1.015" times "0,01" = "10,15"$.
+ Principal ao fim do semestre 2: $"1.015" times "1,012" = "1.027,18"$; cupom: $"1.027,18" times "0,01" = "10,27"$.

A taxa do cupom permanece em 2%. O que cresce é a base. Quem soma a inflação ao cupom, como se fosse 2% + 2,7%, confunde o principal indexado com um flutuante.
]

#atencao[
Título indexado à inflação não é título sem risco de preço. Ele protege contra inflação, não contra altas da taxa real de juros. Se o mercado passar a exigir taxa real de 4% em vez de 2%, o preço cai como o de qualquer outro.
]

=== 2.3 Opções embutidas
Uma opção embutida (#emph[embedded option]) é um direito incorporado ao contrato, que não pode ser negociado em separado. A regra que resolve a maior parte das questões tem uma linha: #strong[quem fica com o direito paga por ele, e a outra parte é compensada]. Se a opção é do emissor, o yield exigido aumenta; se é do investidor, diminui.

#table(columns: (1.15fr, 1.6fr, 0.9fr, 1.6fr),
  table.header([Cláusula], [Direito], [Beneficia], [Efeito em relação ao título simples]),
  [Resgate antecipado (#emph[callable])], [Emissor recompra a preço fixado], [Emissor], [Preço menor, yield maior],
  [Venda antecipada (#emph[putable])], [Investidor devolve a preço fixado], [Investidor], [Preço maior, yield menor],
  [Conversível (#emph[convertible])], [Investidor troca o título por ações], [Investidor], [Preço maior, yield menor],
  [Teto do cupom (#emph[cap])], [Cupom não ultrapassa o limite], [Emissor], [Margem exigida maior],
  [Piso do cupom (#emph[floor])], [Cupom não fica abaixo do limite], [Investidor], [Margem exigida menor],
)

==== Títulos com opção de compra pelo emissor
O emissor de um #emph[callable bond] pode resgatá-lo antes do vencimento. Fará isso, em geral, quando as taxas caem ou seu crédito melhora, para refinanciar mais barato. O investidor fica na posição incômoda de receber o dinheiro de volta justamente quando as alternativas rendem menos. Por isso exige yield maior, e o preço do título, em um cenário de queda de juros, tende a ficar contido nas proximidades do preço de resgate.

Os termos que aparecem no contrato são o preço de resgate (#emph[call price]), o prêmio sobre o par (#emph[call premium]), que costuma diminuir com o tempo, e o período de proteção (#emph[call protection period]), durante o qual o resgate é proibido. O calendário pode ser de estilo americano, com exercício a qualquer momento depois da proteção, europeu, em uma única data, ou bermudense (#emph[Bermuda style]), em datas determinadas. No resgate do tipo #emph[make-whole], o emissor paga o valor presente dos fluxos restantes, descontados a uma taxa de governo mais uma pequena margem; como o investidor é compensado, essa cláusula raramente é exercida e pouco reduz o preço.

==== Títulos com opção de venda pelo investidor
Em um #emph[putable bond], o investidor devolve o papel ao emissor a um preço fixado, em geral o par. O direito tem valor quando as taxas sobem ou o crédito se deteriora, porque impede que o preço caia muito abaixo do preço de exercício. Em troca, o investidor aceita um yield menor.

==== Conversíveis
Um título conversível (#emph[convertible bond]) pode ser trocado por um número fixo de ações ordinárias do emissor. Funciona como um título convencional somado a uma opção de compra de ações. O emissor consegue cupom mais baixo e, se houver conversão, a dívida desaparece; o investidor fica com o piso da renda fixa e com parte da alta das ações.

#definicao("termos da conversão")[
O preço de conversão (#emph[conversion price]) é o preço por ação ao qual o principal é convertido. A razão de conversão (#emph[conversion ratio]) é o número de ações recebidas por título. O valor de conversão (#emph[conversion value]), ou paridade, é quanto valem hoje essas ações. O prêmio de conversão (#emph[conversion premium]) é a diferença entre o preço do título e o valor de conversão.
]

$ "razão" = "principal" / "preço de conversão" quad quad "valor de conversão" = "razão" times "preço da ação" $

$ "prêmio de conversão" = "preço do conversível" - "valor de conversão" $

#exemplo("Um conversível da fictícia Litoral Biotec")[
Principal de \$1.000, preço de conversão de \$40, ação cotada a \$36, título cotado a \$1.080.

+ Razão de conversão: $"1.000"\/40 = 25$ ações.
+ Valor de conversão: $25 times 36 = 900$.
+ Prêmio de conversão: $"1.080" - 900 = 180$, ou $180\/900 = "20%"$ do valor de conversão.
+ Preço implícito por ação para quem compra o título hoje e converte: $"1.080"\/25 = "43,20"$, também 20% acima da cotação.

Converter agora destruiria \$180 de valor. O investidor paga esse prêmio pela chance de alta e pela proteção: se a ação despencar, o título ainda vale, no mínimo, o que valeria um título simples do mesmo emissor. Se a ação subir para \$50, o valor de conversão chega a \$1.250, e o título não poderá valer menos do que isso, sob pena de arbitragem.
]

#emph[Warrants] cumprem função parecida, com uma diferença: podem ser destacados e negociados em separado do título. São um atrativo (#emph[sweetener]) que reduz o cupom. O conversível contingente (#emph[contingent convertible bond], CoCo) tem lógica oposta à do conversível comum. A conversão é #strong[automática], imposta ao investidor quando o capital regulatório de um banco cai abaixo de um gatilho. Ela recompõe o capital do banco no pior momento para o credor, e por isso o CoCo paga yield #strong[maior], não menor.

#prova[
- Compare sempre com um título idêntico sem a opção: #emph[callable] rende mais; #emph[putable] e conversível rendem menos.
- Teto favorece o emissor, piso favorece o investidor. A troca desses papéis é a alternativa errada mais comum.
- Na conversão, não confunda preço de conversão (contratual) com preço da ação (de mercado). O valor de conversão usa o preço de mercado.
- No CoCo a conversão não é escolha do investidor.
- #emph[Sinking fund] reduz risco de crédito e aumenta risco de reinvestimento.
]

=== 2.4 Onde o título é emitido e sob que leis
Um título está sujeito às regras do lugar em que é emitido e negociado, e não apenas às do país do emissor. A classificação combina três elementos: domicílio do emissor, mercado e moeda.

#table(columns: (1.1fr, 2.4fr, 1.9fr),
  table.header([Categoria], [Critério], [Exemplo fictício]),
  [Doméstico (#emph[domestic bond])], [Emissor local, no próprio mercado e na moeda local], [Empresa japonesa que emite ienes no Japão],
  [Estrangeiro (#emph[foreign bond])], [Emissor de fora, no mercado e na moeda locais, sob regras locais], [Empresa coreana que emite dólares nos Estados Unidos],
  [Eurobônus (#emph[Eurobond])], [Emitido fora da jurisdição da moeda em que é denominado], [Empresa brasileira que emite dólares em Londres],
  [Global (#emph[global bond])], [Emitido ao mesmo tempo no euromercado e em ao menos um mercado doméstico], [Banco que emite dólares em Londres e em Nova York],
)

"Eurobônus" nada tem a ver com euro nem, necessariamente, com Europa. O nome segue a moeda: títulos em dólar emitidos fora dos Estados Unidos são #emph[Eurodollar bonds], e títulos em iene emitidos fora do Japão, #emph[Euroyen bonds]. Tradicionalmente, o euromercado tem menos exigências de registro e divulgação, o que torna a emissão mais rápida e transfere ao investidor mais trabalho de análise.

Quanto à titularidade, o título ao portador (#emph[bearer bond]) pertence a quem o detém, e o título nominativo ou registrado (#emph[registered bond]) tem o dono identificado em um registro mantido pelo emissor, pelo agente fiduciário ou por uma central depositária. O portador já foi comum no euromercado; hoje predomina o registro, que facilita a fiscalização tributária e o combate à lavagem de dinheiro.

A regulação também cria formatos. Investidores que seguem a lei islâmica não podem receber juros, e para eles existem os #emph[sukuk], certificados que dão participação nos resultados de um ativo ou projeto. Regras de capital de bancos e de solvência de seguradoras, por sua vez, aumentam a demanda por títulos de alta qualidade e de prazo longo.

=== 2.5 Tributação
O investidor vive do retorno depois dos impostos, e por isso o tratamento tributário altera o yield exigido. As regras são de cada país; a prova cobra os princípios gerais.

- Juros recebidos são, em regra, tributados como renda ordinária (#emph[ordinary income]), frequentemente à alíquota de outros rendimentos.
- A venda com lucro antes do vencimento gera ganho de capital (#emph[capital gain]), cuja alíquota pode ser menor, sobretudo em prazos longos.
- Alguns emissores recebem tratamento favorecido. Nos Estados Unidos, os juros da maioria dos títulos municipais são isentos do imposto de renda federal, e por isso eles pagam yields menores do que títulos tributáveis de risco semelhante.
- Pagamentos a não residentes podem sofrer retenção na fonte (#emph[withholding tax]).

==== Desconto na emissão original
Um título emitido com desconto relevante, como o de cupom zero, traz um problema: o investidor não recebe nada até o fim, mas ganha a cada ano. Muitas jurisdições exigem que o desconto na emissão original (#emph[original issue discount], OID) seja reconhecido #strong[ano a ano] como renda de juros, ainda que não haja recebimento em dinheiro. Cria-se a renda sem caixa (#emph[phantom income]). Em compensação, a base de custo do título aumenta no mesmo valor, evitando dupla tributação na venda.

#exemplo("OID e base de custo")[
Um investidor compra na emissão um título de cupom zero, com cinco anos e principal de \$1.000, com yield de 5% ao ano. O preço é $"1.000"\/"1,05"^5 = "783,53"$, e o OID é de \$216,47.

+ Renda de juros do ano 1: $"783,53" times "0,05" = "39,18"$; base ajustada: \$822,70.
+ Renda de juros do ano 2: $"822,70" times "0,05" = "41,14"$; base ajustada: \$863,84.
+ No fim do ano 2 o título é vendido por \$870,00. O ganho de capital é $"870,00" - "863,84" = "6,16"$.

O ganho total de \$86,47 foi dividido em \$80,31 de juros e \$6,16 de ganho de capital. Quem calcula o ganho de capital a partir do custo original tributa duas vezes a mesma parcela.
]

Situação simétrica ocorre com títulos comprados com prêmio: algumas jurisdições permitem amortizar o prêmio, reduzindo a renda de juros tributável a cada ano. Por fim, o desconto que surge no mercado secundário, depois da emissão, pode ter tratamento diferente do OID, conforme a lei local.

#mercado[
Títulos públicos brasileiros ilustram três estruturas deste módulo. A LTN (Tesouro Prefixado) é de cupom zero; a NTN-B (Tesouro IPCA+ com juros semestrais) tem principal indexado ao IPCA e cupom real; a LFT (Tesouro Selic) acompanha a taxa Selic diária. Debêntures incentivadas, criadas pela Lei 12.431/2011, têm alíquota zero de imposto de renda para pessoas físicas, efeito análogo ao dos municipais americanos. A Lei 15.588/2026, que passou a tributar em 5% os rendimentos de LCI, LCA, CRI e CRA emitidos a partir de 2027, não as incluiu. Nada disso cai na prova.
]

#resumo[
- No #emph[bullet] o principal volta no fim; na amortização total, ao longo do prazo; na parcial, sobra um balão.
- Quanto mais cedo o principal volta, menor o risco de crédito e maior o de reinvestimento.
- No flutuante, some a margem à referência e só depois aplique piso e teto.
- PIK capitaliza os juros; o principal indexado corrige a base sobre a qual incide a taxa real.
- #emph[Call] e teto beneficiam o emissor; #emph[put], piso e conversão beneficiam o investidor.
- Razão = principal / preço de conversão; prêmio = preço do título − razão × preço da ação.
- Eurobônus é o título emitido fora da jurisdição da moeda de denominação.
- OID é tributado ano a ano em muitas jurisdições, e a base de custo sobe junto.
]

#questoes((
  (q: [Uma dívida de \$1.000, com juros de 6% ao ano, é paga em quatro prestações anuais iguais que a amortizam por completo. A parcela de juros da segunda prestação é mais próxima de:],
    a: [\$45,00.], b: [\$46,28.], c: [\$60,00.], r: "B",
    e: [A prestação é 1.000 × 0,06 / (1 − 1,06#super[−4]) = 288,59. No ano 1 amortizam-se 288,59 − 60 = 228,59, e o saldo é 771,41; os juros do ano 2 são 771,41 × 6% = 46,28. A alternativa A supõe amortização de 250 por ano; a C esquece que parte do principal já foi devolvida.]),
  (q: [Um título flutuante de \$1.000 paga, a cada semestre, a taxa de referência mais 150 pontos-base, com teto de 7,0% ao ano. A referência foi fixada em 6,20%. O cupom do semestre é:],
    a: [\$31,00.], b: [\$35,00.], c: [\$38,50.], r: "B",
    e: [6,20% + 1,50% = 7,70%, acima do teto; aplica-se 7,0%, e o cupom é 1.000 × 7% / 2 = 35,00. A alternativa A ignora a margem; a C ignora o teto.]),
  (q: [Em comparação com um título idêntico sem opção, um título que pode ser resgatado antecipadamente pelo emissor deve ter:],
    a: [yield maior, porque o investidor assume risco de reinvestimento.], b: [yield menor, porque o emissor tem mais flexibilidade.], c: [preço maior, porque a opção tem valor positivo.], r: "A",
    e: [A opção pertence ao emissor; o investidor a vende e é compensado com yield maior. B inverte a compensação. Em C, a opção de fato tem valor positivo, mas para o emissor, e esse valor é subtraído do preço que o investidor aceita pagar.]),
  (q: [Um título conversível com principal de \$1.000 e preço de conversão de \$50 negocia a \$1.140. A ação vale \$52. O prêmio de conversão, em valor, é:],
    a: [\$100.], b: [\$140.], c: [\$1.040.], r: "A",
    e: [Razão: 1.000 / 50 = 20 ações. Valor de conversão: 20 × 52 = 1.040. Prêmio: 1.140 − 1.040 = 100. A alternativa B compara o preço com o principal; a C é o próprio valor de conversão.]),
  (q: [Um título com principal de \$1.000 indexado à inflação paga cupom real de 3% ao ano, semestralmente. No primeiro semestre, o índice de preços subiu 2,0%. O primeiro cupom é mais próximo de:],
    a: [\$15,00.], b: [\$15,15.], c: [\$15,30.], r: "C",
    e: [O principal corrigido é 1.000 × 1,02 = 1.020, e o cupom é 1.020 × 1,5% = 15,30. A alternativa A não corrige o principal; a B aplica só metade da variação do índice, embora os 2,0% já se refiram ao semestre.]),
  (q: [O fundo de amortização (#emph[sinking fund]) tem como efeito mais provável para o titular:],
    a: [reduzir o risco de reinvestimento e aumentar o de crédito.], b: [eliminar o risco de taxa de juros do título.], c: [reduzir o risco de crédito e aumentar o de reinvestimento.], r: "C",
    e: [A retirada gradual da emissão diminui o saldo a pagar no vencimento, o que reduz o risco de crédito, mas devolve dinheiro antes do previsto. A alternativa A inverte os efeitos. O risco de taxa de juros (B) diminui, mas não desaparece.]),
  (q: [Uma empresa mexicana emite, em Londres, títulos denominados em dólares dos Estados Unidos. O instrumento é mais bem classificado como:],
    a: [eurobônus.], b: [título estrangeiro.], c: [título doméstico.], r: "A",
    e: [O título é emitido fora da jurisdição da moeda de denominação, o que define o eurobônus. Seria título estrangeiro (B) se fosse vendido nos Estados Unidos, em dólares e sob as regras locais, e doméstico (C) se emitido no México, em pesos.]),
  (q: [Um investidor comprou na emissão um título de cupom zero, com três anos e principal de \$1.000, a um yield de 6% ao ano. Depois de um ano, vende-o por \$897,00. A jurisdição tributa o OID anualmente. O ganho de capital tributável é mais próximo de:],
    a: [\$7,00.], b: [\$50,38.], c: [\$57,38.], r: "A",
    e: [Preço de compra: 1.000 / 1,06³ = 839,62. O OID do ano 1 é 839,62 × 6% = 50,38, que eleva a base para 890,00. Ganho: 897,00 − 890,00 = 7,00. A alternativa B é a renda de juros, não o ganho de capital; a C mede o ganho sobre o custo original, tributando duas vezes os 50,38.]),
  (q: [Um banco emite um título que se converte automaticamente em ações se seu capital regulatório cair abaixo de um limite. Em relação a um título conversível tradicional do mesmo banco, é mais provável que esse instrumento ofereça:],
    a: [yield menor, porque a conversão também está prevista.], b: [yield maior, porque a conversão ocorre contra o interesse do credor.], c: [yield igual, porque os dois terminam em ações.], r: "B",
    e: [No CoCo a conversão é obrigatória e acontece quando o banco está em dificuldade; o investidor exige compensação. No conversível tradicional a opção é do investidor, que aceita yield menor. A e C ignoram quem tem o direito de decidir.]),
  (q: [Uma empresa em fase de construção de uma usina quer evitar pagamentos de juros em dinheiro nos três primeiros anos e pagar cupons maiores depois. A estrutura mais adequada é um título:],
    a: [com teto de cupom.], b: [de amortização total.], c: [de cupom diferido.], r: "C",
    e: [O cupom diferido alinha os pagamentos à geração de caixa do projeto. O teto (A) limita o cupom, mas não o adia. A amortização total (B) exigiria juros e principal desde o primeiro período, o contrário do desejado.]),
))
