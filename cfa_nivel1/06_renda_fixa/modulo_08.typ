#import "../estilo.typ": *
== Módulo 8 --- Medidas de rendimento e de spread para instrumentos de taxa flutuante

#objetivos[
- Explicar como se forma o cupom de um título de taxa flutuante e por que seu preço oscila pouco quando os juros mudam.
- Distinguir a margem cotada da margem descontada e prever, só pela comparação entre elas, se o título negocia acima ou abaixo do par.
- Calcular o preço de um título flutuante a partir da margem descontada e extrair a margem descontada a partir do preço.
- Precificar instrumentos do mercado monetário cotados por taxa de desconto e por taxa de acréscimo, nas bases de 360 e de 365 dias.
- Converter cotações diferentes para o rendimento equivalente de título e escolher corretamente entre aplicações de curto prazo.
]

=== 8.1 O título de taxa flutuante

Em um título prefixado, o cupom é conhecido na emissão e o preço absorve toda mudança nas taxas de mercado. O *título de taxa flutuante* (#emph[floating-rate note], FRN, ou #emph[floater]) inverte essa lógica: o cupom acompanha o mercado, e por isso o preço pode ficar quase parado. O cupom de cada período é a soma de duas parcelas:

- a *taxa de referência de mercado* (#emph[market reference rate], MRR), que é observada periodicamente e reflete o nível geral dos juros de curto prazo;
- a *margem cotada* (#emph[quoted margin], QM), um acréscimo fixado na emissão, que remunera o investidor pelo risco de crédito e de liquidez do emissor em relação à referência.

A margem costuma ser positiva, mas emissores de crédito muito forte podem captar com margem zero ou negativa. A taxa de referência é, na forma tradicional, conhecida no início do período de juros, e o pagamento ocorre no fim dele; diz-se que o juro é fixado de início e pago ao fim (#emph[set in advance, paid in arrears]). Com a migração do mercado para taxas de um dia baseadas em transações, tornaram-se comuns as emissões cujo cupom resulta da capitalização das taxas diárias ao longo do próprio período. Para os cálculos do Nível I, adota-se a convenção tradicional.

#definicao("taxa de cupom de um flutuante")[
Para um título que paga $m$ cupons por ano, o pagamento de juros de cada período é
$ "PMT" = (("MRR" + "QM") times "FV") / m $
em que MRR e QM são taxas anuais. Uma MRR de 3,60% com margem cotada de 80 pontos-base (#emph[basis points], bps) produz taxa anual de 4,40% e, em pagamento trimestral, 1,10 por 100 de valor de face.
]

Alguns flutuantes trazem limites contratuais: o teto (#emph[cap]) impede que o cupom ultrapasse certo nível e protege o emissor; o piso (#emph[floor]) impede que ele caia abaixo de certo nível e protege o investidor. Quando um limite passa a vigorar, o título deixa de acompanhar a referência e seu preço volta a se comportar como o de um prefixado.

==== Por que o preço fica perto do par

Imagine um flutuante cuja margem contratual seja exatamente a que o mercado exige daquele emissor. Na data de redefinição do cupom (#emph[reset date]), o título promete pagar a taxa de mercado mais o prêmio justo. O numerador dos fluxos e o denominador do desconto sobem e descem juntos, e o valor é o par, qualquer que seja o nível da MRR. Entre duas redefinições, o cupom já fixado fica velho por algumas semanas, e o preço se move um pouco, como o de um título de prazo igual ao tempo que falta até a próxima redefinição. Essa é a razão pela qual flutuantes carregam pouco risco de taxa de juros, resultado que será quantificado no Módulo 11.

O que pode mover o preço de forma duradoura é o *risco de crédito*, ou de liquidez, do emissor. A margem cotada foi congelada na emissão, mas a remuneração que o mercado exige não foi. Surge então a segunda margem.

=== 8.2 Margem cotada e margem descontada

#definicao("margem descontada")[
A *margem descontada* (#emph[discount margin], DM), também chamada de *margem exigida* (#emph[required margin]), é o acréscimo à taxa de referência que iguala o valor presente dos fluxos projetados do flutuante ao seu preço de mercado. É a medida de spread própria dos títulos flutuantes, do mesmo modo que o G-spread e o Z-spread são medidas próprias dos prefixados.
]

A margem cotada está no numerador, dentro dos fluxos. A margem descontada está no denominador, dentro da taxa de desconto. Comparar as duas é comparar o que o título paga com o que o mercado quer receber.

#table(columns: (1.1fr, 1.2fr, 1.6fr), table.header([Relação], [Preço na data de redefinição], [Leitura]),
[QM = DM], [Ao par], [O título paga exatamente o prêmio que o mercado exige],
[QM < DM], [Com desconto (#emph[discount])], [O crédito ou a liquidez piorou desde a emissão; o pagamento é insuficiente],
[QM > DM], [Com ágio (#emph[premium])], [O crédito ou a liquidez melhorou; o pagamento é mais do que suficiente],
)

A analogia com o prefixado é direta: lá se compara a taxa de cupom com o rendimento até o vencimento (#emph[yield to maturity], YTM)\; aqui, a margem cotada com a margem descontada. A diferença é que a parcela comum, a MRR, aparece nos dois lados e se cancela em grande parte.

#prova[
Muitas questões se resolvem sem conta. Se o enunciado fala em rebaixamento de rating do emissor, a margem exigida sobe, a margem cotada não muda e o flutuante passa a negociar com desconto. Se fala apenas em alta dos juros básicos, com crédito inalterado, o preço na próxima redefinição volta ao par. A alternativa errada mais comum diz que a margem *cotada* se ajustou.
]

=== 8.3 Um modelo simples de apreçamento

Os cupons futuros de um flutuante dependem de taxas que ninguém conhece. O modelo simplificado usado na prova contorna a dificuldade supondo que a MRR atual se repita em todos os períodos. Com isso o flutuante vira uma anuidade mais um principal:

#proposicao("preço de um flutuante pela margem descontada")[
Em uma data de cupom, com $N$ períodos restantes e $m$ períodos por ano,
$ "PV" = sum_(t=1)^N (("MRR" + "QM") times "FV" \/ m) / (1 + ("MRR" + "DM") / m)^t + "FV" / (1 + ("MRR" + "DM") / m)^N $
O preço iguala o valor de face se, e somente se, $"QM" = "DM"$.
]

Subtraindo o par dos dois lados, a mesma fórmula mostra algo intuitivo: a distância até o par é o valor presente da diferença entre as margens,
$ "PV" - "FV" = (("QM" - "DM") times "FV") / m times sum_(t=1)^N 1 / (1 + ("MRR" + "DM") / m)^t $
Quanto maior o prazo, maior o somatório e, portanto, maior o efeito de cada ponto-base de diferença.

#exemplo("preço de um flutuante trimestral")[
Um banco fictício, o Banco Serra Azul, emitiu um flutuante que vence em 2 anos, paga cupons trimestrais e tem margem cotada de 80 bps. A MRR está em 3,60%. Depois da divulgação de resultados fracos, o mercado passou a exigir 120 bps. Qual é o preço por 100 de face?

*Passo 1: fluxo.* $"PMT" = ("3,60%" + "0,80%") times 100 \/ 4 = "1,10"$.

*Passo 2: taxa de desconto por período.* $("3,60%" + "1,20%") \/ 4 = "1,20%"$.

*Passo 3: valor presente.* São $N = 8$ períodos:
$ "PV" = sum_(t=1)^8 "1,10" / "1,012"^t + 100 / "1,012"^8 = "8,3432" + "90,8983" = "99,24" $

*Conferência pela diferença de margens.* O déficit é de 0,40% ao ano, ou 0,10 por trimestre. A soma dos fatores de desconto é 7,5847, e $"0,10" times "7,5847" = "0,76"$. O preço é $100 - "0,76" = "99,24"$, com desconto, como previsto por QM < DM.
]

#exemplo("margem descontada a partir do preço")[
Outro flutuante, de 3 anos e cupons semestrais, tem margem cotada de 150 bps e negocia a 101,20. A MRR é de 4,00%. O cupom semestral é $("4,00%" + "1,50%") times 100 \/ 2 = "2,75"$. Procuramos a taxa por período $r$ que resolve
$ "101,20" = sum_(t=1)^6 "2,75" / (1 + r)^t + 100 / (1 + r)^6 $
A solução é $r = "2,5319%"$ por semestre, ou 5,0638% ao ano na convenção semestral. Logo,
$ "DM" = "5,0638%" - "4,00%" = "1,0638%" approx 106 "bps" $
O mercado exige cerca de 106 bps e o título paga 150 bps; o preço acima do par é coerente.
]

#calculadora[
Para a margem descontada do exemplo: 6 [N], 101.20 [+/−] [PV], 2.75 [PMT], 100 [FV], [CPT] [I/Y]. O visor mostra 2,5319. Multiplique por 2 e subtraia a MRR. O erro mais frequente é informar o retorno anualizado como se já fosse a margem. Note que a calculadora trabalha com ponto decimal na configuração usual.
]

A @fig-p2-frn resume a mecânica. Todas as linhas passam pelo par no ponto em que a margem descontada é igual à cotada; à esquerda há ágio, à direita há desconto. O prazo determina a inclinação.

#fig("06_renda_fixa/figuras/p2_frn", [Preço de um flutuante com margem cotada de 80 bps e MRR de 3,60%, em função da margem descontada. O prazo aumenta a sensibilidade ao spread, embora a sensibilidade ao nível da MRR continue pequena.]) <fig-p2-frn>

==== Limites do modelo

O modelo supõe MRR constante, período de juros completo e ausência de opções. Um modelo mais cuidadoso projetaria cada cupom com a taxa a termo correspondente (Módulo 9) e contaria os dias exatos. Entre datas de cupom, o preço cheio inclui juros corridos (#emph[accrued interest]). Além disso, flutuantes com teto, piso ou resgate antecipado exigem modelos de opção. Ainda assim, a leitura qualitativa entre QM e DM permanece válida.

#mercado[
No Brasil, a Letra Financeira do Tesouro (LFT, ou Tesouro Selic) é o flutuante soberano: rende a taxa Selic diária acumulada, com um ágio ou deságio em taxa que faz o papel da margem descontada. Debêntures remuneradas a CDI mais um spread anual têm no spread de emissão a margem cotada, e no spread negociado no mercado secundário a margem exigida. A contagem local usa 252 dias úteis e capitalização composta, convenção que não é cobrada na prova.
]

=== 8.4 Instrumentos do mercado monetário: duas formas de cotar

O *mercado monetário* (#emph[money market]) reúne instrumentos de dívida com prazo original de até um ano: letras do tesouro, notas comerciais (#emph[commercial paper]), certificados de depósito bancário, aceites e operações compromissadas. Suas taxas diferem das de títulos em três aspectos:

+ O rendimento é anualizado por juros simples: a taxa do período é multiplicada pelo número de períodos do ano, sem capitalização. O rendimento até o vencimento de um título usa juros compostos.
+ A cotação pode ser feita sobre o valor de face, com desconto, em vez de sobre o valor investido.
+ A periodicidade implícita varia com o prazo. Uma taxa de 30 dias e outra de 180 dias não estão na mesma base de capitalização, ao passo que rendimentos de títulos costumam ser levados a uma periodicidade comum, em geral semestral.

==== Taxa de desconto

#definicao("taxa de desconto")[
A *taxa de desconto* (#emph[discount rate], DR) anualiza o desconto como fração do *valor de face*. O preço é
$ "PV" = "FV" times (1 - "Dias" / "Ano" times "DR") $
e, isolando a taxa,
$ "DR" = "Ano" / "Dias" times ("FV" - "PV") / "FV" $
em que Dias é o prazo entre a liquidação e o vencimento e Ano é 360 ou 365, conforme a convenção do mercado.
]

==== Taxa de acréscimo

#definicao("taxa de acréscimo")[
A *taxa de acréscimo* (#emph[add-on rate], AOR) anualiza o juro como fração do *valor investido*. O preço é
$ "PV" = "FV" / (1 + "Dias" / "Ano" times "AOR") $
e, isolando a taxa,
$ "AOR" = "Ano" / "Dias" times ("FV" - "PV") / "PV" $
Aqui FV é o valor recebido no vencimento, principal mais juros.
]

As duas fórmulas têm o mesmo numerador, o ganho em dinheiro. Muda o denominador. Quem investe PV e ganha FV − PV tem retorno sobre PV; dividir pelo valor de face, que é maior, produz um número menor. Por isso *a taxa de desconto subestima o retorno do investidor*, e também o custo de captação do emissor. A distorção cresce com a taxa e com o prazo, porque ambos afastam o preço da face.

Nos Estados Unidos, letras do tesouro e notas comerciais são habitualmente cotadas por desconto em base de 360 dias, enquanto certificados de depósito, operações compromissadas e taxas de referência são cotados por acréscimo. Em outros mercados, a base de 365 dias é comum. Você não precisa decorar a convenção de cada país: o enunciado informará a forma de cotação e a base.

#exemplo("letra do tesouro cotada por desconto")[
Uma letra com 91 dias até o vencimento e valor de face de \$1.000.000 está cotada a uma taxa de desconto de 4,20%, base 360.

*Preço.* $ "PV" = "1.000.000" times (1 - 91 / 360 times "0,0420") = "989.383,33" $

*Taxa de acréscimo em base 360.* O ganho é de \$10.616,67:
$ "AOR"_360 = 360 / 91 times "10.616,67" / "989.383,33" = "4,245%" $

*Taxa de acréscimo em base 365.* $ "AOR"_365 = 365 / 91 times "10.616,67" / "989.383,33" = "4,304%" $

A cotação de 4,20% escondia um retorno anualizado de 4,30%. Parte da diferença vem do denominador e parte vem do ano de 360 dias.
]

=== 8.5 Rendimento equivalente de título e comparação entre instrumentos

#definicao("rendimento equivalente de título")[
O *rendimento equivalente de título* (#emph[bond equivalent yield], BEY), no contexto do mercado monetário, é a taxa de acréscimo em base de 365 dias:
$ "BEY" = 365 / "Dias" times ("FV" - "PV") / "PV" $
Serve como denominador comum para instrumentos com cotações diferentes.
]

Para converter, há um caminho que sempre funciona: *vá da cotação ao preço, e do preço ao BEY*. Também existem atalhos algébricos. De acréscimo em base 360 para base 365 basta multiplicar por $365 \/ 360$. De desconto para acréscimo, na mesma base,
$ "AOR" = "DR" / (1 - "Dias" / "Ano" times "DR") $

#atencao[
Multiplicar uma taxa de *desconto* por $365 \/ 360$ não produz o BEY. Isso corrige apenas a contagem de dias e deixa o denominador errado (valor de face em vez de preço). A conversão completa exige as duas correções.
]

#exemplo("nota comercial: três taxas para um único preço")[
Uma nota comercial de face \$10.000.000 e prazo de 180 dias é vendida por \$9.770.000. O desconto é de \$230.000.
$ "DR"_360 = 360 / 180 times "230.000" / "10.000.000" = "4,600%" $
$ "AOR"_360 = 360 / 180 times "230.000" / "9.770.000" = "4,708%" $
$ "BEY" = 365 / 180 times "230.000" / "9.770.000" = "4,774%" $
O investidor paga o mesmo preço e recebe o mesmo dinheiro nos três casos. Apenas a régua mudou, e uma diferença de 17 bps entre réguas é maior do que muitos spreads de crédito de curto prazo.
]

#exemplo("qual aplicação de 90 dias rende mais?")[
Quatro instrumentos de mesmo risco e prazo de 90 dias estão disponíveis:

#table(columns: (auto, 1fr, auto, auto, auto), table.header([Título], [Cotação], [Base], [Taxa], [BEY]),
[P], [Desconto], [360], [4,80%], [4,926%],
[Q], [Acréscimo], [360], [4,86%], [4,928%],
[R], [Desconto], [365], [4,85%], [4,909%],
[S], [Acréscimo], [365], [4,90%], [4,900%],
)

*P.* Preço por 100: $100 times (1 - 90 / 360 times "0,048") = "98,80"$; BEY $= 365 / 90 times "1,20" / "98,80" = "4,926%"$.

*Q.* $"4,86%" times 365 / 360 = "4,928%"$.

*R.* Preço por 100: $100 times (1 - 90 / 365 times "0,0485") = "98,8041"$; BEY $= 365 / 90 times "1,1959" / "98,8041" = "4,909%"$.

*S.* Já está em acréscimo de 365 dias: 4,900%.

O título S tem a maior taxa cotada e o menor retorno. O melhor é Q, por margem pequena sobre P. Comparar cotações sem converter levaria à escolha inversa.
]

=== 8.6 Do mercado monetário à periodicidade dos títulos

O BEY ainda é uma taxa de juros simples. Para compará-lo com o rendimento de um título semestral, é preciso considerar quantas vezes por ano o investimento poderia ser renovado. Um instrumento de 90 dias tem periodicidade de $365 \/ 90 approx "4,06"$.

#exemplo("do BEY ao rendimento semestral")[
O título S do exemplo anterior tem BEY de 4,90% e prazo de 90 dias. A taxa do período é $"0,0490" times 90 \/ 365 = "1,2082%"$. A taxa efetiva anual (#emph[effective annual rate]) é
$ (1 + "0,012082")^(365 \/ 90) - 1 = "4,991%" $
Na convenção semestral, a taxa nominal anual equivalente é
$ 2 times ("1,04991"^("0,5") - 1) = "4,930%" $
Portanto, em um mundo em que a renovação à mesma taxa fosse garantida, a aplicação de curto prazo equivaleria a um título semestral com rendimento de 4,930%, e não de 4,90%.
]

#atencao[
A expressão #emph[bond equivalent yield] tem dois usos. No mercado monetário, significa taxa de acréscimo em 365 dias. Em títulos, algumas fontes a usam para rendimento em convenção semestral (#emph[semiannual bond basis]). Leia o contexto: se a questão trata de letras, certificados ou notas comerciais, use a primeira acepção.
]

#table(columns: (1.25fr, 1.3fr, 1.3fr), table.header([Aspecto], [Mercado monetário], [Mercado de títulos]),
[Anualização], [Juros simples], [Juros compostos],
[Base da taxa], [Face (desconto) ou preço (acréscimo)], [Preço],
[Contagem de dias], [Dias corridos sobre 360 ou 365], [30/360 ou efetivo/efetivo, conforme o título],
[Periodicidade], [Diferente para cada prazo], [Uniforme, em geral semestral],
[Medida comum], [BEY (acréscimo, 365 dias)], [Rendimento até o vencimento],
)

#prova[
Três cuidados resolvem quase toda questão de mercado monetário. Primeiro, identifique se a taxa é de desconto ou de acréscimo, pois isso decide se ela multiplica a face ou divide o valor futuro. Segundo, use a base informada para achar o preço e troque para 365 só ao calcular o BEY. Terceiro, verifique se o valor dado é o valor futuro ou o valor investido: em um certificado de depósito, o valor de face pode ser o depósito, e o valor no vencimento é maior do que ele.
]

#resumo[
- O cupom do flutuante é MRR mais margem cotada. A MRR acompanha o mercado; a margem cotada é fixa.
- A margem descontada é o acréscimo que o mercado exige hoje e que iguala os fluxos projetados ao preço.
- Na data de redefinição: QM = DM dá preço ao par; QM < DM dá desconto; QM > DM dá ágio.
- O modelo simples mantém a MRR constante, põe MRR + QM nos fluxos e MRR + DM no desconto, ambos divididos por $m$.
- Mudanças na MRR afetam pouco o preço; mudanças no crédito do emissor afetam mais, e tanto mais quanto maior o prazo.
- A taxa de desconto divide o ganho pela face; a taxa de acréscimo divide pelo preço. A primeira subestima o retorno.
- BEY é a taxa de acréscimo em 365 dias e permite comparar instrumentos de mesmo prazo.
- Taxas do mercado monetário são simples; rendimentos de títulos são compostos.
]

#questoes((
(q: [Na data de redefinição do cupom, um flutuante sem opções tem margem cotada de 90 bps. Desde a emissão, a agência de rating rebaixou o emissor e a margem exigida pelo mercado subiu para 140 bps. A taxa de referência não se alterou. O título negocia mais provavelmente:],
 a: [com desconto.], b: [ao par.], c: [com ágio.], r: "A",
 e: [A margem cotada (90) é inferior à margem descontada (140): os fluxos são insuficientes e o preço fica abaixo do par. B valeria se as duas margens fossem iguais. C exigiria margem cotada maior do que a exigida, o que ocorre quando o crédito melhora.]),
(q: [Um flutuante com 2 anos até o vencimento paga cupons semestrais. A taxa de referência é de 3,00%, a margem cotada é de 100 bps e a margem descontada é de 60 bps. O preço por 100 de face é mais próximo de:],
 a: [99,24.], b: [100,77.], c: [101,53.], r: "B",
 e: [Cupom semestral de 2,00; taxa de desconto de $("3,00%" + "0,60%") \/ 2 = "1,80%"$; 4 períodos. O valor presente é 100,77. A troca as margens de lugar (cupom de 1,80 e desconto de 2,00%). C trata a diferença anual de 0,40 entre as margens como se fosse recebida a cada semestre, sem dividi-la por 2.]),
(q: [Um flutuante trimestral com 2 anos até o vencimento negocia a 98,60. A taxa de referência é de 2,80% e a margem cotada é de 70 bps. A margem descontada é mais próxima de:],
 a: [0,73%.], b: [1,43%.], c: [4,23%.], r: "B",
 e: [Cupom trimestral de 0,875 e 8 períodos. A taxa por período que iguala o valor presente a 98,60 é 1,0584%, ou 4,234% ao ano. Subtraindo a MRR de 2,80%, resta 1,43%. A é apenas a diferença entre a margem descontada e a cotada. C é a taxa total de desconto, sem subtrair a referência.]),
(q: [Uma letra do tesouro com valor de face de \$5.000.000 e 120 dias até o vencimento está cotada a uma taxa de desconto de 3,90% em base de 360 dias. O preço é mais próximo de:],
 a: [\$4.805.000.], b: [\$4.935.000.], c: [\$4.935.834.], r: "B",
 e: [$"5.000.000" times (1 - 120 / 360 times "0,039") = "4.935.000"$. A aplica o desconto de um ano inteiro, sem ajustar o prazo. C trata a cotação como taxa de acréscimo e divide a face por $1 + "0,013"$.]),
(q: [Um instrumento de 180 dias está cotado a uma taxa de desconto de 5,00% em base de 360 dias. Seu rendimento equivalente de título é mais próximo de:],
 a: [5,07%.], b: [5,13%.], c: [5,20%.], r: "C",
 e: [Preço por 100: 97,50. BEY $= 365 / 180 times "2,50" / "97,50" = "5,20%"$. A apenas multiplica a taxa de desconto por $365 \/ 360$, sem trocar o denominador. B calcula a taxa de acréscimo, mas mantém a base de 360 dias.]),
(q: [Três aplicações de 180 dias têm o mesmo risco: X, taxa de desconto de 4,70%, base 360; Y, taxa de acréscimo de 4,80%, base 360; Z, taxa de acréscimo de 4,86%, base 365. A de maior retorno é:],
 a: [X.], b: [Y.], c: [Z.], r: "A",
 e: [Convertendo para BEY: X tem preço 97,65 e BEY $= 365 / 180 times "2,35" / "97,65" = "4,88%"$; Y rende $"4,80%" times 365 / 360 = "4,87%"$; Z rende 4,86%. Escolher Z equivale a comparar cotações sem converter. Escolher Y corrige a base de dias, mas ignora que a taxa de desconto de X subestima o retorno.]),
(q: [A principal razão pela qual uma taxa de desconto subestima o retorno do investidor em um instrumento do mercado monetário é que ela:],
 a: [capitaliza os juros mais de uma vez por ano.], b: [divide o ganho pelo valor investido.], c: [divide o ganho pelo valor de face.], r: "C",
 e: [O ganho é dividido pela face, maior do que o preço pago, o que reduz a taxa. A está errada porque taxas do mercado monetário são simples. B descreve a taxa de acréscimo, que mede corretamente o retorno sobre o capital aplicado.]),
(q: [Um flutuante sem opções tem margem cotada igual à margem exigida. A taxa de referência sobe 100 bps e as margens não mudam. Na próxima data de redefinição, o preço do título será mais provavelmente:],
 a: [aproximadamente igual ao par.], b: [inferior ao par, porque a taxa de desconto subiu.], c: [superior ao par, porque o cupom subiu.], r: "A",
 e: [Na redefinição, cupom e taxa de desconto sobem juntos e o preço volta ao par. B considera somente o denominador; C considera somente o numerador. Entre as datas de redefinição haveria uma pequena queda temporária, mas a pergunta se refere à data de redefinição.]),
(q: [Em comparação com o rendimento até o vencimento de um título, a taxa anualizada de um instrumento do mercado monetário mais provavelmente:],
 a: [não incorpora capitalização de juros.], b: [é expressa em uma periodicidade comum a todos os prazos.], c: [é sempre calculada sobre o preço pago.], r: "A",
 e: [Taxas do mercado monetário são anualizadas por juros simples. B descreve melhor os títulos, usualmente convertidos para base semestral; no mercado monetário, a periodicidade depende do prazo. C falha porque a taxa de desconto é calculada sobre a face.]),
))
