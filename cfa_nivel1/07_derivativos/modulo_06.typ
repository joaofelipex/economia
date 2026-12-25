#import "../estilo.typ": *
== Módulo 6 --- Contratos futuros

#objetivos[
- Descrever como o ajuste diário altera o valor de um futuro, mas não a economia da posição.
- Comparar preço e valor de termos e futuros ao longo da vida dos contratos.
- Explicar em que condições os dois preços coincidem e em que condições divergem.
- Ler a cotação de um futuro de juros e calcular o valor de um ponto-base.
- Explicar a origem do viés de convexidade entre futuros de juros e FRAs.
]

=== 6.1 O mesmo ponto de partida

Um futuro e um termo sobre o mesmo ativo, com o mesmo vencimento, prometem a mesma coisa: comprar o ativo em $T$ a um preço combinado agora. O argumento de replicação do módulo 4 vale para ambos. Com taxa de juros constante, o preço futuro na contratação é

$ f_0 (T) = S_0 (1+r)^T $

com os mesmos ajustes por renda e custos: $f_0 (T) = [S_0 - "PV"_0 (I) + "PV"_0 (C)] (1+r)^T$. Usa-se $f$ minúsculo para o futuro e $F$ maiúsculo para o termo.

As diferenças vêm depois da assinatura, na forma de liquidar o resultado.

=== 6.2 Preço e valor com ajuste diário

No termo, o ganho acumula-se até o vencimento. O preço contratado fica parado, e o valor anda. No futuro, o ganho do dia é pago no próprio dia, e o contrato é reescrito ao novo preço de ajuste. O preço anda, e o valor volta a zero após cada ajuste.

#proposicao("valor de um contrato futuro")[Entre dois ajustes, o valor do futuro comprado é a variação do preço desde o último ajuste, $f_t (T) - f_(t-1) (T)$, multiplicada pelo tamanho do contrato. Logo após o ajuste, o valor é zero.]

#table(columns: (1.2fr, 1.5fr, 1.5fr),
  table.header([Aspecto], [Termo], [Futuro]),
  [Preço contratado], [Fixo em $F_0 (T)$], [Atualizado a cada ajuste],
  [Valor na contratação], [Zero], [Zero],
  [Valor ao longo da vida], [Acumula ganhos e perdas], [Volta a zero a cada ajuste],
  [Fluxos de caixa], [Um, em $T$], [Diários],
  [Ganho total], [$S_T - F_0 (T)$], [$S_T - f_0 (T)$, em parcelas],
  [Garantias], [Conforme negociação], [Margem inicial e de manutenção],
  [Risco de contraparte], [Acumula-se com o valor], [Limitado, em geral, a um dia de variação],
)

#exemplo("ouro: termo e futuro lado a lado")[
O ouro vale \$1.900 por onça e a taxa é 4%. Um termo e um futuro de 100 onças vencem em três meses:

$ F_0 = f_0 = "1.900" times "1,04"^"0,25" = "1.918,72" $

*Um mês depois, o ouro vale \$1.930* e faltam dois meses.

O futuro é negociado a $"1.930" times "1,04"^(2\/12) = "1.942,66"$. O comprado já recebeu, em ajustes diários, $("1.942,66" - "1.918,72") times "100" = "2.394"$. O valor do contrato, após o último ajuste, é zero.

O termo não pagou nada, mas tem valor:

$ V = ("1.930" - "1.918,72" / "1,04"^(2\/12)) times "100" = "2.378" $

Os números quase coincidem. O valor do termo é menor porque representa um ganho a ser recebido em dois meses; o do futuro já está na conta. Trazendo 2.394 a valor presente por dois meses, chega-se a 2.378.
]

O valor de mercado de um termo após um dia é quase igual ao ajuste diário do futuro. O que muda é o *momento* em que o dinheiro chega, e é daí que sai a possível diferença de preços.

=== 6.3 Quando os preços divergem

Se os juros forem constantes, ou se variarem sem relação com o preço futuro, receber antes ou depois não faz diferença sistemática, e $f_0 (T) = F_0 (T)$. O caso interessante é o da *correlação*.

Suponha que o preço futuro suba justamente quando os juros sobem. O comprado recebe os ganhos em dias de juros altos e os reaplica bem. Quando perde, os juros estão baixos, e financiar a perda sai barato. O ajuste diário favorece o comprado, que aceita pagar um pouco mais pelo futuro que pelo termo. Se a correlação for negativa, o raciocínio se inverte.

#table(columns: (1.6fr, 1.7fr, 1fr),
  table.header([Correlação entre juros e preço futuro], [Efeito do ajuste diário para o comprado], [Relação]),
  [Positiva], [Ganhos aplicados a juros altos, perdas financiadas a juros baixos], [$f_0 > F_0$],
  [Zero, ou juros constantes], [Neutro], [$f_0 = F_0$],
  [Negativa], [Ganhos aplicados a juros baixos, perdas financiadas a juros altos], [$f_0 < F_0$],
)

Na maior parte dos contratos de prazo curto, o efeito é pequeno demais para importar. Outros fatores que podem separar os preços são o risco de crédito do termo, impostos, custos e liquidez. A tendência recente é de convergência: com a compensação central, os #emph[dealers] de balcão também recebem e pagam margem com frequência diária, e a diferença prática entre os dois mercados diminuiu.

=== 6.4 Futuros de taxa de juros

Os futuros de juros de curto prazo são cotados por um índice de preço:

$ f = 100 - (100 times "MRR"_(A, B-A)) $

Uma cotação de 95,30 corresponde a uma taxa de 4,70%. A convenção faz o preço *cair quando a taxa sobe*, como em um título de renda fixa. Por isso, comprar o futuro é uma aposta na *queda* dos juros, o contrário do que faz o comprador de um FRA.

#atencao[
Comprador de FRA: paga taxa fixa, ganha com a *alta* dos juros. Comprador de futuro de juros: ganha com a *queda* dos juros. Uma empresa que tomará recursos e teme a alta deve *comprar* FRA ou *vender* futuros. A troca dessas posições é a pegadinha preferida neste tema.
]

==== Valor de um ponto-base

O *valor do ponto-base* do contrato (#emph[basis point value], BPV, também chamado DV01) é a variação de seu valor quando a taxa muda 0,01%:

$ "BPV" = "nocional" times "0,0001" times "fração do ano" $

Em um futuro linear, esse número é constante: não importa se a taxa está em 2% ou em 8%, nem se ela sobe ou desce.

#exemplo("proteção de um empréstimo com futuros de juros")[
A Construtora Aroeira tomará \$20 milhões por três meses, daqui a três meses. O futuro tem nocional de \$1 milhão, período de três meses e está cotado a 95,30.

*BPV por contrato*: $"1.000.000" times "0,0001" times "0,25" = "25"$ dólares.

*BPV do empréstimo*: $"20.000.000" times "0,0001" times "0,25" = "500"$ dólares por ponto-base.

*Contratos*: $"500"\/"25" = "20"$, na ponta *vendida*, porque a alta dos juros prejudica o devedor.

*A cotação cai para 95,05.* A taxa implícita passou de 4,70% para 4,95%, uma alta de 25 pontos-base. Ganho: $"20" times "25" times "25" = "12.500"$. O empréstimo ficará \$12.500 mais caro no trimestre. A proteção compensou, salvo pela diferença de datas: os futuros pagam antes.
]

=== 6.5 Viés de convexidade

O FRA costuma ser liquidado no início do período, com a diferença trazida a valor presente pela própria MRR realizada. O futuro paga um valor fixo por ponto-base, sem desconto. Compare um nocional de \$100 milhões, período de três meses e taxa contratada de 4,70%, para movimentos de 100 pontos-base:

#table(columns: (1.7fr, 1fr, 1fr), align: (left, right, right),
  table.header([Resultado de quem ganha com a queda dos juros], [Taxa cai para 3,70%], [Taxa sobe para 5,70%]),
  [Futuro comprado], [+250.000], [−250.000],
  [FRA vendido (recebe fixa)], [+247.709], [−246.488],
)

O futuro é simétrico. No FRA, o ganho é dividido por $1 + "0,0370" times "0,25" = "1,00925"$ e a perda, por $1 + "0,0570" times "0,25" = "1,01425"$. O ganho é descontado por uma taxa menor e a perda por uma taxa maior, de modo que o ganho supera a perda. É a mesma *convexidade* (#emph[convexity]) de um título de renda fixa: o preço sobe mais quando a taxa cai do que cai quando ela sobe.

#fig("07_derivativos/figuras/convexidade", [Resultado de quem ganha com a queda dos juros, por \$1 milhão de nocional e três meses, com taxa de 4,70%. O futuro foi trazido a valor presente à taxa inicial para que os dois resultados fossem comparáveis perto de zero.])

A diferença se chama *viés de convexidade* (#emph[convexity bias]). Para prazos curtos ela é de poucos pontos, como mostra a escala do quadro direito. Para contratos que começam daqui a muitos anos, ela pesa e precisa ser corrigida quando se usam cotações de futuros para estimar taxas a termo.

O viés pode ser lido também pela correlação. O preço do futuro de juros tem correlação negativa com a taxa. Pela tabela da seção anterior, isso torna o futuro menos atraente para o comprado e empurra seu preço para *baixo* do equivalente a termo. Como preço baixo significa taxa alta, a *taxa* implícita no futuro tende a ficar *acima* da taxa do FRA de mesmo prazo.

#mercado[
O futuro de juros mais negociado no Brasil, o DI1 da B3, não segue a cotação 100 menos taxa. Ele é cotado em taxa, e seu preço unitário é o valor presente de 100.000 pontos descontados por dias úteis. Quem compra taxa ganha com a alta. O conteúdo não cai na prova, mas a comparação ajuda a não confundir as convenções.
]

=== 6.6 Escolher entre termo e futuro

Com preços quase iguais, a escolha depende de características operacionais. Um gestor de fundos com caixa e controles diários tende a preferir o futuro, pela liquidez e pela garantia da câmara. Uma empresa com um pagamento em data exata tende a preferir o termo, que não exige caixa pelo caminho e coincide com a exposição. O #emph[dealer] que vende termos a clientes usa futuros para se proteger, assume o risco de base entre os dois e precisa administrar a convexidade.

#prova[
Perguntas sobre "por que os preços diferem" têm três respostas corretas possíveis, conforme o enunciado: correlação entre juros e preço futuro, convexidade nos contratos de juros e diferenças de margem. Se o enunciado disser que os juros são *constantes*, a resposta é que os preços são iguais, por mais que uma alternativa fale em ajuste diário.
]

#resumo[
- Com juros constantes, preço futuro e preço a termo são iguais e seguem o custo de carregamento.
- No termo, o preço é fixo e o valor varia; no futuro, o preço varia e o valor volta a zero após o ajuste.
- O ganho total é o mesmo; muda o calendário dos fluxos.
- Correlação positiva entre juros e preço futuro torna $f_0 > F_0$; correlação negativa, $f_0 < F_0$.
- O futuro de juros é cotado como 100 menos a taxa; o comprado ganha com a queda dos juros.
- O BPV do futuro é constante: nocional × 0,0001 × fração do ano.
- O FRA liquidado com desconto é convexo; o futuro é linear. A diferença cresce com o prazo.
- Compensação central e margens aproximaram os mercados de termo e de futuros.
]

#questoes((
  (q: [Imediatamente após o ajuste diário, o valor de uma posição comprada em futuros é:],
   a: [zero.], b: [igual ao ganho acumulado desde a contratação.], c: [igual ao saldo da conta de margem.], r: "A",
   e: [O ajuste paga o resultado do dia e reescreve o contrato ao preço de mercado. B descreve, de forma aproximada, o valor de um termo. C confunde o contrato com a garantia depositada, que pertence ao investidor.]),
  (q: [Se as taxas de juros são constantes até o vencimento, o preço futuro, comparado ao preço a termo de um contrato equivalente, é:],
   a: [menor.], b: [igual.], c: [maior.], r: "B",
   e: [Sem variação de juros, o calendário dos fluxos não cria vantagem para nenhuma parte. A exigiria correlação negativa entre juros e preço futuro, e C, positiva.]),
  (q: [O preço futuro de uma commodity tem forte correlação positiva com as taxas de juros. Em relação ao termo equivalente, o futuro mais provavelmente:],
   a: [tem preço maior, porque o comprado reaplica ganhos a taxas altas.], b: [tem preço maior, porque o comprado paga margem inicial.], c: [tem preço menor, porque o ajuste diário aumenta o risco do comprado.], r: "A",
   e: [Ganhos chegam quando os juros estão altos e perdas são financiadas a juros baixos, o que torna o futuro mais atraente para o comprado. B acerta a direção por um motivo errado, já que as duas pontas depositam margem. C descreve uma correlação negativa.]),
  (q: [Um futuro de juros de três meses tem nocional de \$2 milhões e é vendido a 96,10. A cotação passa a 95,82. O resultado do vendedor de um contrato é:],
   a: [perda de \$1.400.], b: [ganho de \$1.400.], c: [ganho de \$5.600.], r: "B",
   e: [A queda de 0,28 equivale a 28 pontos-base, com BPV de $"2.000.000" times "0,0001" times "0,25" = "50"$: $"28" times "50" = "1.400"$ a favor do vendido. A é o resultado do comprado. C esquece a fração do ano.]),
  (q: [Uma empresa receberá recursos em dois meses e os aplicará por três meses à taxa flutuante. Para se proteger da queda dos juros, deve:],
   a: [comprar um FRA.], b: [vender futuros de juros.], c: [comprar futuros de juros.], r: "C",
   e: [O futuro comprado ganha quando a taxa cai, o que compensa o rendimento menor. A e B ganham com a alta dos juros e aumentariam a exposição da empresa.]),
  (q: [O viés de convexidade entre futuros de juros e FRAs decorre de que:],
   a: [o futuro paga um valor fixo por ponto-base, e o FRA desconta o pagamento pela taxa realizada.], b: [o futuro tem nocional maior que o do FRA.], c: [o FRA é cotado como 100 menos a taxa.], r: "A",
   e: [O desconto pela taxa realizada torna o resultado do FRA não linear. B é irrelevante, pois a comparação é feita com nocionais iguais. C descreve a cotação do futuro, não a do FRA.]),
  (q: [Um ativo sem renda vale \$420, a taxa é 6% e o futuro vence em quatro meses. O preço futuro sem arbitragem está mais próximo de:],
   a: [\$411,92.], b: [\$428,24.], c: [\$445,20.], r: "B",
   e: [$"420" times "1,06"^(4\/12) = "428,24"$. A divide em vez de multiplicar. C capitaliza por um ano inteiro.]),
  (q: [Em comparação com um futuro, um contrato a termo sem garantias, com valor positivo acumulado para o comprado, apresenta mais provavelmente:],
   a: [menor necessidade de caixa ao longo da vida e maior risco de contraparte.], b: [maior necessidade de caixa ao longo da vida e maior risco de contraparte.], c: [menor necessidade de caixa ao longo da vida e menor risco de contraparte.], r: "A",
   e: [Sem ajustes, não há fluxos intermediários, mas o ganho acumulado depende da solvência do vendedor. B descreve erroneamente os fluxos, que são do futuro. C ignora o crédito acumulado.]),
  (q: [Para uma variação de mesma magnitude na taxa, quem *recebe* taxa fixa em um FRA liquidado com desconto tem:],
   a: [ganho com a queda da taxa menor que a perda com a alta.], b: [ganho com a queda da taxa igual à perda com a alta.], c: [ganho com a queda da taxa maior que a perda com a alta.], r: "C",
   e: [O ganho é descontado pela taxa menor e a perda pela maior, o que caracteriza a convexidade. B descreve o futuro. A inverte o efeito do desconto.]),
))
