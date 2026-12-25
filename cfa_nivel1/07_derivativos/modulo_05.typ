#import "../estilo.typ": *
== Módulo 5 --- Contratos a termo e taxas a termo

#objetivos[
- Separar o preço do valor de um contrato a termo.
- Calcular o valor da posição na assinatura, durante a vida do contrato e no vencimento.
- Ajustar o valor quando o ativo paga renda, tem custos ou é uma moeda.
- Extrair taxas a termo da curva de taxas à vista e interpretar a notação.
- Determinar a taxa fixa de um FRA, sua liquidação e seus usos.
]

=== 5.1 Preço e valor

O *preço* do termo, $F_0 (T)$, é um número escrito no contrato e não muda mais. O *valor*, $V_t (T)$, é quanto a posição vale para quem a detém na data $t$ e muda a cada instante. Na assinatura, o preço é escolhido de modo que o valor seja zero para as duas partes. A partir daí, qualquer variação do subjacente cria um ganho para uma e uma perda igual para a outra.

Uma analogia ajuda. O preço é a taxa de um financiamento imobiliário assinado há dois anos; o valor é a vantagem ou desvantagem que essa taxa representa diante do que se cobra hoje.

==== Na assinatura

$ V_0 (T) = S_0 - (F_0 (T)) / (1+r)^T = 0 $

A expressão diz que o comprado recebe um ativo que vale $S_0$ e assume uma dívida cujo valor presente também é $S_0$.

==== Durante a vida do contrato

Em $t$, com $0 < t < T$, o ativo vale $S_t$ e a obrigação de pagar $F_0 (T)$ está a $T - t$ anos:

$ V_t (T) = S_t - (F_0 (T)) / (1+r)^(T-t) $

Há uma segunda leitura, útil para conferir. Se o mercado oferece hoje um novo termo para a mesma data a $F_t (T)$, o contrato antigo permite comprar por $F_0 (T)$ algo que se venderia a termo por $F_t (T)$. O ganho travado é a diferença, recebida em $T$:

$ V_t (T) = (F_t (T) - F_0 (T)) / (1+r)^(T-t) $

==== No vencimento

Quando $t = T$, o desconto desaparece e $V_T (T) = S_T - F_0 (T)$. Para o vendido, o valor é sempre o oposto do valor do comprado.

#exemplo("vida de um contrato a termo de um ano")[
Uma ação sem dividendos vale \$60 e a taxa é 5%. O preço a termo de um ano é $"60" times "1,05" = "63,00"$.

*Assinatura.* $V_0 = "60" - "63"\/"1,05" = 0$.

*Após três meses, a ação vale 58.* $V = "58" - "63"\/"1,05"^"0,75" = "58" - "60,74" = -"2,74"$.

*Após seis meses, a ação vale 66.* $V = "66" - "63"\/"1,05"^"0,5" = "66" - "61,48" = "4,52"$.

*Conferência.* O novo preço a termo seria $"66" times "1,05"^"0,5" = "67,63"$. Assim, $("67,63" - "63,00")\/"1,05"^"0,5" = "4,52"$.

*Vencimento, a ação vale 61.* $V = "61" - "63" = -"2,00"$. A ação subiu 1 em relação ao início, e mesmo assim o comprado perdeu, porque ela subiu menos que os juros.
]

#fig("07_derivativos/figuras/valor_termo", [Valor do termo comprado do exemplo. No quadro superior, a distância vertical entre o preço à vista e o valor presente do preço a termo é o valor da posição, mostrado no quadro inferior.], largura: 80%)

O gráfico mostra que o contrato não precisa que o preço *caia* para dar prejuízo. O valor presente de $F_0 (T)$ sobe com o tempo, e o ativo tem de acompanhar esse ritmo para que o comprado fique no zero.

#table(columns: (1fr, 1.5fr, 1.7fr),
  table.header([Momento], [Valor para o comprado], [Quando é positivo]),
  [$t = 0$], [Zero], [Nunca, se o preço é justo],
  [$0 < t < T$], [$S_t - F_0 (T) (1+r)^(-(T-t))$], [Ativo acima do valor presente do preço a termo],
  [$t = T$], [$S_T - F_0 (T)$], [Ativo acima do preço a termo],
)

=== 5.2 Valor com renda, custos e moedas

Se o ativo ainda pagará benefícios ou exigirá custos entre $t$ e $T$, o comprado a termo não participa deles. Retira-se do preço à vista o valor presente do que falta receber e soma-se o do que falta gastar:

$ V_t (T) = [S_t - "PV"_t (I) + "PV"_t (C)] - (F_0 (T)) / (1+r)^(T-t) $

Contam apenas os fluxos *futuros*. Um dividendo pago ontem já saiu do preço da ação e não entra na conta.

#exemplo("termo sobre ação com dividendo")[
A ação do exemplo anterior agora pagará \$1,50 daqui a nove meses. Preço a termo de um ano:

$ F_0 = ("60" - "1,50" / "1,05"^"0,75") times "1,05" = ("60" - "1,4461") times "1,05" = "61,48" $

Seis meses depois, a ação vale \$62 e faltam três meses para o dividendo:

$ V = "62" - "1,50" / "1,05"^"0,25" - "61,48" / "1,05"^"0,5" = "62" - "1,48" - "60,00" = "0,52" $
]

Para moedas, com $S$ em moeda de preço por moeda base e taxas contínuas $r_p$ e $r_b$, o comprado receberá uma unidade da moeda base em $T$ e pagará $F_0$ em moeda de preço:

$ V_t = S_t e^(-r_b (T-t)) - F_0 e^(-r_p (T-t)) $

O primeiro termo é o valor de hoje de uma unidade de moeda base entregue só em $T$; o segundo, o valor presente do pagamento. Alguns formulários apresentam a versão $S_t - F_0 e^(-(r_p - r_b)(T-t))$, que é a mesma expressão multiplicada por $e^(r_b (T-t))$. O sinal é sempre igual, e o valor zera nas mesmas condições, mas o número difere um pouco. Se o enunciado trouxer uma das duas formas, siga a que ele traz.

#exemplo("termo de câmbio na metade da vida")[
O Fundo Ipê comprou €5 milhões a termo de um ano por 1,2753 dólar (1,2500 à vista, 5% em dólares, 3% em euros). Seis meses depois, o euro vale 1,2800 e as taxas não mudaram.

$ V = "1,2800" times e^(-"0,015") - "1,2753" times e^(-"0,025") = "1,2609" - "1,2438" = "0,0172" $

Para €5 milhões, a posição vale perto de \$86 mil. O euro valorizou-se 2,4% em seis meses, mais que o prêmio a termo de 1% por semestre, e essa diferença é o ganho. Pela segunda forma, o valor unitário seria $"1,2800" - "1,2753" times e^(-"0,010") = "0,0174"$.
]

=== 5.3 Taxas a termo implícitas

O subjacente de um contrato pode ser uma taxa de juros. Nesse caso não existe um único preço à vista, e sim uma *curva*: cada prazo tem sua taxa. É por isso que o programa fala em subjacente com prazos variados.

A curva à vista (#emph[spot curve]) contém taxas $z_A$, $z_B$ e assim por diante, obtidas de títulos sem cupom. Dela se extrai a *taxa a termo implícita* (#emph[implied forward rate]): a taxa para um período futuro, de $A$ até $B$, que torna indiferente aplicar direto até $B$ ou aplicar até $A$ e reaplicar.

$ (1 + z_A)^A times (1 + "IFR"_(A, B-A))^(B-A) = (1 + z_B)^B $

O primeiro índice indica quando a aplicação começa e o segundo quanto ela dura. No mercado, a taxa de um ano que começa em dois anos é escrita *2y1y*.

#exemplo("taxas a termo de uma curva de três anos")[
As taxas à vista são 4,0%, 4,6% e 5,0% para um, dois e três anos.

$ "1y1y": quad "1,046"^2 / "1,04" - 1 = "5,20%" $

$ "2y1y": quad "1,05"^3 / "1,046"^2 - 1 = "5,80%" $

$ "1y2y": quad ("1,05"^3 / "1,04")^(1\/2) - 1 = "5,50%" $

*Conferência aproximada.* A taxa de dois anos é quase a média de 4,0% e 5,2%, isto é, 4,6%. A taxa à vista funciona como média das taxas a termo, e por isso as taxas a termo ficam acima da curva quando ela sobe e abaixo quando ela desce.
]

#proposicao("por que a taxa a termo é um preço sem arbitragem")[Se um banco oferecesse a taxa 1y1y a 6% em vez de 5,20%, um investidor tomaria recursos por dois anos a 4,6%, aplicaria por um ano a 4,0% e travaria a reaplicação a 6%. Obteria $"1,04" times "1,06" = "1,1024"$ e pagaria $"1,046"^2 = "1,0941"$, com lucro certo.]

=== 5.4 O contrato a termo de juros (FRA)

#definicao("forward rate agreement")[Contrato de balcão (#emph[forward rate agreement], FRA) que fixa hoje a taxa de juros aplicável a um nocional por um período futuro. O comprador *paga a taxa fixa* e recebe a taxa de referência de mercado (MRR) observada no início do período; o vendedor faz o contrário.]

A taxa fixa do FRA é a taxa a termo implícita, porque é a única que dá valor zero ao contrato na assinatura. O nocional não é trocado. Como a MRR do período é conhecida em $A$, mas os juros só venceriam em $B$, é comum liquidar já em $A$ e trazer a diferença a valor presente pela própria MRR:

$ "Diferença no fim" = ("MRR" - "IFR") times "nocional" times "fração do ano" $
$ "Pagamento no início" = "Diferença no fim" / (1 + "MRR" times "fração do ano") $

O comprador ganha quando os juros *sobem*. Ele está na posição de quem tomará um empréstimo e quer travar o custo. Uma questão pode descrever o mesmo com outras palavras: comprar um FRA equivale a tomar emprestado pelo prazo longo e aplicar pelo prazo curto.

#exemplo("FRA de três meses que começa em três meses")[
As taxas simples anuais (ano de 360 dias) são 4,20% para 90 dias e 4,60% para 180 dias. A Construtora Aroeira tomará \$20 milhões por 90 dias, a partir do dia 90.

*Taxa do FRA.* Os fatores são $1 + "0,046" times "0,5" = "1,0230"$ e $1 + "0,042" times "0,25" = "1,0105"$.

$ "IFR" = ("1,0230" / "1,0105" - 1) times 4 = "4,948%" $

*Dia 90: a MRR de 90 dias é 5,60%.* A construtora, que comprou o FRA, tem direito a

$ ("0,0560" - "0,04948") times "0,25" times "20.000.000" approx "32.598" $

no dia 180, ou, liquidado no dia 90, $"32.598"\/"1,014" approx "32.148"$.

*Resultado.* O empréstimo custará mais porque a taxa subiu, mas o FRA compensa a diferença, e o custo efetivo fica em 4,948%.
]

#atencao[
Quando os juros são simples e a base é 360 dias, os fatores são $1 + r times "dias"\/"360"$. Quando a curva é dada em taxas efetivas anuais, usam-se potências. O erro clássico é misturar os dois ou esquecer de anualizar o resultado, respondendo 1,237% em vez de 4,948%.
]

=== 5.5 Para que servem as taxas a termo

- *Travar custos ou receitas*: o tesoureiro que sabe quando tomará ou aplicará recursos fixa hoje a taxa.
- *Administrar descasamentos*: bancos que captam em prazo curto e emprestam em prazo diferente usam FRAs para cobrir o intervalo. Por isso são os principais usuários do instrumento, enquanto empresas preferem swaps, que cobrem muitos períodos em um só contrato.
- *Apreçar outros instrumentos*: a taxa fixa de um swap é uma média ponderada de taxas a termo (módulo 7).
- *Comparar expectativas*: se um gestor acredita que a taxa de um ano, daqui a um ano, será menor que 5,20%, ele prefere aplicar já por dois anos.

A última aplicação não diz que a taxa a termo *prevê* a taxa futura. Ela é o ponto de equilíbrio entre duas estratégias e pode conter um prêmio de prazo, pelo mesmo motivo que o preço a termo de uma ação difere do preço esperado.

#prova[
Três perguntas concentram quase tudo: o valor do termo em $t$, uma taxa a termo a partir de duas taxas à vista, e quem ganha em um FRA. Para a primeira, desconte o preço *original* $F_0 (T)$ pelo prazo *que falta*. Para a terceira, associe comprador de FRA a pagador de taxa fixa, a devedor protegido e a ganho com alta de juros.
]

#resumo[
- O preço do termo é fixo; o valor varia e começa em zero.
- Durante a vida: $V_t = S_t - F_0 (T) (1+r)^(-(T-t))$, com ajustes por renda e custos futuros.
- No vencimento: $V_T = S_T - F_0 (T)$.
- O valor também é a diferença entre o preço a termo novo e o antigo, trazida a valor presente.
- No câmbio, cada moeda é descontada pela própria taxa.
- Taxas a termo implícitas igualam a aplicação longa a uma sequência de aplicações curtas.
- A taxa do FRA é a taxa a termo implícita; o comprador paga fixa e ganha quando os juros sobem.
- Se liquidado no início do período, o FRA paga a diferença descontada pela MRR.
]

#questoes((
  (q: [Um termo de um ano sobre ativo sem renda foi assinado a \$104. Faltam três meses para o vencimento, o ativo vale \$101 e a taxa livre de risco é 4%. O valor para o comprado está mais próximo de:],
   a: [−\$3,00.], b: [−\$1,99.], c: [\$1,99.], r: "B",
   e: [$"101" - "104"\/"1,04"^"0,25" = "101" - "102,99" = -"1,99"$. A não desconta o preço a termo. C é o valor para o vendido.]),
  (q: [Na assinatura de um contrato a termo com preço justo:],
   a: [o preço é zero e o valor é igual ao preço à vista.], b: [preço e valor são iguais ao preço à vista capitalizado.], c: [o valor é zero para as duas partes, embora o preço seja positivo.], r: "C",
   e: [O preço é escolhido para que o contrato nada valha no início. A troca os conceitos. B atribui ao valor o que é o preço.]),
  (q: [As taxas à vista anuais de um e dois anos são 3,0% e 3,8%. A taxa 1y1y está mais próxima de:],
   a: [3,40%.], b: [4,61%.], c: [7,74%.], r: "B",
   e: [$"1,038"^2\/"1,03" - 1 = "4,61%"$. A é a média das duas taxas. C é $"1,038"^2 - 1$, o retorno acumulado de dois anos, sem dividir pelo primeiro.]),
  (q: [Uma empresa comprou um FRA e, no início do período de referência, a MRR ficou abaixo da taxa contratada. A empresa:],
   a: [paga a diferença, e seu empréstimo de taxa flutuante fica mais barato.], b: [recebe a diferença, porque pagará juros menores.], c: [não tem fluxo, porque deixa o contrato expirar.], r: "A",
   e: [O comprador paga fixa e recebe MRR; com MRR menor, paga a diferença, compensada pelo empréstimo mais barato. B inverte a posição. C trata o FRA como opção, mas ele é um compromisso.]),
  (q: [Um FRA de três meses tem nocional de \$8 milhões e taxa fixa de 3,60%. A MRR observada é 4,40%, e a liquidação ocorre no início do período. O comprador recebe um valor mais próximo de:],
   a: [\$15.826.], b: [\$16.000.], c: [\$63.304.], r: "A",
   e: [$("4,40%" - "3,60%") times "0,25" times "8.000.000" = "16.000"$, trazido a valor presente por $"1,011"$: 15.826. B não desconta, o que valeria para pagamento no fim do período. C esquece a fração do ano na diferença.]),
  (q: [Um investidor está comprado em um termo sobre uma ação, assinado a \$50, que vence em seis meses. A ação vale \$52 e pagará dividendo de \$1 em três meses. A taxa é 6%. O valor da posição está mais próximo de:],
   a: [\$1,01.], b: [\$2,45.], c: [\$3,44.], r: "B",
   e: [$"52" - "1"\/"1,06"^"0,25" - "50"\/"1,06"^"0,5" = "52" - "0,986" - "48,564" = "2,45"$. A subtrai o preço a termo sem descontá-lo ($"52" - "0,986" - "50"$). C ignora o dividendo.]),
  (q: [Um termo comprado sobre ativo sem renda tem valor zero em $t = 0$. Um mês depois, o preço à vista permanece igual e a taxa de juros, positiva, também. O valor da posição comprada é:],
   a: [positivo.], b: [zero.], c: [negativo.], r: "C",
   e: [O valor presente de $F_0 (T)$ aumenta com a passagem do tempo, e o ativo não acompanhou. B confunde preço à vista constante com ausência de resultado. A seria o caso do vendido.]),
  (q: [Quando a curva de taxas à vista é crescente, as taxas a termo de um período são mais provavelmente:],
   a: [maiores que a taxa à vista do prazo em que terminam.], b: [iguais à taxa à vista do prazo em que terminam.], c: [menores que a taxa à vista do prazo em que terminam.], r: "A",
   e: [Para que a média suba, cada nova taxa precisa superar a média anterior e a nova média. B só ocorre com curva plana, e C com curva decrescente.]),
  (q: [Um termo de câmbio foi comprado a 1,3000 (moeda de preço por moeda base). Seis meses antes do vencimento, a cotação à vista é 1,3000 e as taxas contínuas são 2% na moeda de preço e 5% na moeda base. O valor para o comprado é:],
   a: [negativo.], b: [zero.], c: [positivo.], r: "A",
   e: [$"1,30" e^(-"0,025") - "1,30" e^(-"0,010") = "1,2679" - "1,2871" = -"0,0192"$. A moeda base, de juro mais alto, tem desconto a termo: um novo termo seria negociado abaixo de 1,30. B olha só para a cotação à vista. C inverte as taxas.]),
))
