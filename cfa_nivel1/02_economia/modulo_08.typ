#import "../estilo.typ": *
#show math.equation.where(block: false): set math.frac(style: "horizontal")
== Módulo 8 --- Cálculos de taxas de câmbio
#objetivos[
- Obter uma taxa cruzada a partir de duas cotações, multiplicando ou dividindo conforme as moedas.
- Reconhecer e executar uma arbitragem triangular.
- Deduzir a taxa a termo a partir da paridade coberta de juros.
- Converter pontos a termo e percentuais em taxas, e o caminho inverso.
- Interpretar prêmio e desconto a termo sem confundi-los com previsões.
]

=== 8.1 A regra das unidades

Todos os cálculos do módulo dependem da convenção do Módulo 7: $S_"A/B"$ é a quantidade de A por *uma* unidade de B. Tratar "A/B" como fração resolve quase tudo, porque as moedas se cancelam como unidades de medida.

$ S_"A/B" = 1 / S_"B/A", quad quad S_"A/C" = S_"A/B" times S_"B/C". $

Para converter um valor em B para A, multiplica-se por $S_"A/B"$. Para o caminho oposto, divide-se. Assim, 200.000 EUR a 1,15 USD/EUR equivalem a 230.000 USD, e 230.000 USD voltam a ser 200.000 EUR.

=== 8.2 Taxas cruzadas

#definicao("taxa cruzada")[
Taxa de câmbio entre duas moedas obtida a partir das cotações de cada uma contra uma terceira (#emph[cross-rate]). O dólar costuma ser a moeda comum, porque participa da maior parte das operações.
]

Há dois casos.

*A moeda comum está em lados opostos.* Multiplique; ela se cancela.

*A moeda comum está no mesmo lado.* Inverta uma das cotações antes, o que equivale a dividir.

#exemplo("os dois casos")[
As cotações são 5,4000 BRL/USD, 1,1500 USD/EUR, 150,00 JPY/USD e 0,8000 CHF/USD.

*Reais por euro.* O dólar aparece embaixo na primeira e em cima na segunda:
$ "BRL"/"EUR" = "BRL"/"USD" times "USD"/"EUR" = "5,4000" times "1,1500" = "6,2100". $

*Ienes por franco.* O dólar está embaixo nas duas, então invertemos a do franco:
$ "JPY"/"CHF" = "JPY"/"USD" times "USD"/"CHF" = "150,00" times 1/"0,8000" = "187,50". $

O teste de bom senso ajuda: um euro vale mais que um dólar, logo deve custar mais reais que ele (6,21 contra 5,40). Um franco também vale mais que um dólar (1,25 dólar), logo custa mais ienes (187,50 contra 150).
]

=== 8.3 Arbitragem triangular

Se um banco cota uma taxa cruzada diferente da implícita, é possível ganhar sem risco dando a volta em três moedas. É a *arbitragem triangular* (#emph[triangular arbitrage]). Compra-se a moeda onde ela está barata e vende-se onde está cara.

#exemplo("um euro caro demais")[
Com as cotações anteriores, a taxa implícita é 6,2100 BRL/EUR. Um banco, porém, compra e vende euros a 6,3000. O euro está caro nesse banco, e é ali que se deve vendê-lo.

+ Com 1.000.000 BRL, compra-se $"1.000.000" / "5,4000" = "185.185,19"$ USD.
+ Com os dólares, compra-se $"185.185,19" / "1,1500" = "161.030,60"$ EUR.
+ Vendem-se os euros ao banco: $"161.030,60" times "6,3000" = "1.014.492,75"$ BRL.

O ganho é de 14.492,75 BRL, ou 1,45%, igual a $"6,30"/"6,21" - 1$. As próprias operações eliminam a diferença: a venda de euros ao banco derruba o preço dele.
]

Na prática, os custos de transação e a diferença entre preço de compra e de venda (#emph[bid–offer spread]) tornam essas oportunidades raras e muito breves. É justamente a possibilidade de arbitragem que mantém as taxas alinhadas.

=== 8.4 A taxa a termo e a paridade coberta de juros

A *taxa a termo* (#emph[forward exchange rate]), $F_"A/B"$, é acertada hoje para uma troca futura. Ela não é um palpite sobre o câmbio: resulta de arbitragem entre as taxas de juros das duas moedas.

Considere um investidor com uma unidade da moeda B e horizonte $tau$, em anos. Ele tem dois caminhos sem risco para terminar em A:

+ aplicar em B e vender o resultado a termo: obtém $(1 + i_"B" tau) F_"A/B"$;
+ converter hoje para A e aplicar em A: obtém $S_"A/B" (1 + i_"A" tau)$.

Sem risco e com a mesma origem, os dois precisam valer o mesmo.

#proposicao("paridade coberta de juros")[
Com juros simples no período,
$ F_"A/B" = S_"A/B" times (1 + i_"A" tau) / (1 + i_"B" tau). $
A taxa de juros da moeda de *preço* (A) fica no numerador, e a da moeda *base* (B), no denominador, na mesma posição das moedas em A/B. A relação é a #emph[covered interest rate parity]. "Coberta" indica que o contrato a termo elimina o risco cambial.
]

#fig("02_economia/figuras/paridade", [Os dois caminhos de um milhão de euros. Partindo do mesmo valor, a aplicação direta em euros e a aplicação em dólares coberta a termo chegam ao mesmo resultado.])

#exemplo("um ano, dólar e euro")[
A taxa à vista é 1,2000 USD/EUR. Os juros de um ano são 5% em dólar e 2% em euro.
$ F_"USD/EUR" = "1,2000" times "1,05" / "1,02" = "1,2353". $

Conferindo com 1.000.000 EUR: aplicados em euro, tornam-se 1.020.000 EUR. Convertidos, são 1.200.000 USD, que rendem 1.260.000 USD. A razão $"1.260.000" / "1.020.000" = "1,2353"$ é a taxa a termo que iguala os caminhos.
]

#exemplo("noventa dias, iene e dólar")[
A taxa à vista é 150,00 JPY/USD. Os juros anuais são 1,00% em iene e 4,50% em dólar, com base de 360 dias. Para 90 dias, $tau = "0,25"$:
$ F_"JPY/USD" = "150,00" times (1 + "0,0100" times "0,25") / (1 + "0,0450" times "0,25") = "150,00" times "1,00250" / "1,01125" = "148,70". $
O dólar, moeda base, tem juros maiores e vale menos ienes a termo.
]

Com capitalização contínua (#emph[continuous compounding]) e taxas $r$ contínuas, a expressão fica
$ F_"A/B" = S_"A/B" times e^((r_"A" - r_"B") T). $
Com 5% e 2% contínuos por um ano, $"1,2000" times e^"0,03" = "1,2365"$. O valor difere do anterior porque 5% contínuos não são 5% simples. Leia no enunciado como as taxas são capitalizadas.

Também se pode extrair a taxa de juros de uma moeda a partir das demais variáveis.

#exemplo("juros implícitos em um termo")[
A libra vale 1,2500 USD/GBP à vista e 1,2400 a termo de 180 dias. Os juros em dólar são 4% ao ano, base 360. Como a libra é a base, seus juros estão no denominador:
$ 1 + i_"GBP" times "0,5" = "1,2500" / "1,2400" times (1 + "0,04" times "0,5") = "1,02823" $
e $i_"GBP" = "0,02823" / "0,5" = "5,65%"$ ao ano. O desconto da libra a termo já indicava juros maiores em libra.
]

#calculadora[
Para o termo de 90 dias: `1 [+] 0.01 [×] 0.25` não funciona no modo Chn, pois a máquina somaria antes de multiplicar. Faça `0.045 [×] 0.25 [+] 1 [=] [STO] 1`, depois `0.01 [×] 0.25 [+] 1 [=] [÷] [RCL] 1 [×] 150 [=]`. O visor mostra 148,70.
]

=== 8.5 Arbitragem com o termo

Se a taxa a termo do mercado se afasta da teórica, toma-se emprestado em uma moeda, aplica-se na outra e fecha-se o câmbio futuro.

#exemplo("termo barato demais")[
Nas condições do exemplo do euro, a taxa teórica é 1,2353, mas um banco vende euros a termo por 1,2200 USD/EUR. O euro a termo está barato, portanto deve ser *comprado a termo* e *vendido à vista*.

+ Toma-se emprestado 1.000.000 EUR a 2%; a dívida em um ano será de 1.020.000 EUR.
+ Vendem-se os euros à vista: 1.200.000 USD.
+ Aplicam-se os dólares a 5%: 1.260.000 USD em um ano.
+ Compram-se hoje, a termo, os 1.020.000 EUR devidos por $"1.020.000" times "1,2200" = "1.244.400"$ USD.

No vencimento sobram $"1.260.000" - "1.244.400" = "15.600"$ USD, sem capital próprio e sem risco cambial. Se o termo estivesse *acima* de 1,2353, a operação seria a inversa: tomar dólares, comprar euros à vista, aplicá-los e vendê-los a termo.
]

Para decidir o lado, pergunte qual moeda está barata a termo. Compre-a a termo e, para isso, *deva* essa moeda hoje.

=== 8.6 Pontos a termo, prêmio e desconto

O mercado cota o termo pela diferença em relação à taxa à vista, em *pontos* (#emph[forward points]).

#definicao("pontos a termo")[
$ "pontos" = (F_"A/B" - S_"A/B") times "fator de escala". $
O fator é 10.000 para taxas cotadas com quatro casas decimais e 100 para as cotadas com duas, como o iene. Um ponto equivale à última casa usual da cotação (#emph[pip]). Os pontos são cotados para o prazo inteiro, e não ao ano.
]

Quando $F_"A/B" > S_"A/B"$, a moeda base B é negociada com *prêmio a termo* (#emph[forward premium]) e a moeda de preço A, com *desconto a termo* (#emph[forward discount]). Pela paridade coberta:

#table(columns: (1.2fr, 1.2fr, 1.3fr, 1.3fr), table.header([Juros], [Termo], [Moeda base B], [Moeda de preço A]),
[$i_"A" > i_"B"$], [$F > S$], [Prêmio], [Desconto],
[$i_"A" = i_"B"$], [$F = S$], [Sem diferença], [Sem diferença],
[$i_"A" < i_"B"$], [$F < S$], [Desconto], [Prêmio])

Em uma frase: *a moeda de juros maiores é negociada com desconto a termo*. Se não fosse assim, haveria ganho certo em tomar dinheiro na moeda barata e aplicar na cara.

Para taxas próximas, uma aproximação útil é
$ (F_"A/B" - S_"A/B") / S_"A/B" approx (i_"A" - i_"B") tau. $

#exemplo("de pontos a taxa e a percentual")[
*Quatro casas.* À vista, 5,4000 BRL/USD; pontos de seis meses, $+"1.350"$. O termo é $"5,4000" + "1.350"/"10.000" = "5,5350"$. O prêmio do dólar é $"0,1350" / "5,4000" = "2,50%"$ no semestre.

*Duas casas.* No caso do iene, $"148,70" - "150,00" = -"1,30"$, que corresponde a cerca de $-130$ pontos (fator 100). O dólar tem desconto de 0,87% em 90 dias. A aproximação pelos juros dá $(1% - "4,5%") times "0,25" = -"0,875%"$.

*Percentual para taxa.* Se a libra a 1,2500 USD/GBP tem desconto de 0,8% a termo, então $F = "1,2500" times (1 - "0,008") = "1,2400"$.
]

#atencao[
Três deslizes frequentes: somar os pontos sem dividi-los pelo fator (5,4000 mais 1.350); usar 10.000 para o iene; e anualizar um prêmio que já se refere ao prazo do contrato. Confira também a que moeda o prêmio se refere: por padrão, à moeda base.
]

=== 8.7 O termo prevê o câmbio futuro?

A taxa a termo é um preço de arbitragem. Ela só seria igual ao câmbio esperado se os investidores fossem neutros ao risco, hipótese da *paridade descoberta de juros* (#emph[uncovered interest rate parity]). Segundo essa hipótese, a moeda de juros maiores deveria se depreciar no ritmo do diferencial.

Os dados mostram que a taxa a termo é um previsor ruim: em muitos períodos, a moeda de juros altos não se deprecia como previsto e às vezes se aprecia. Isso sustenta a operação de *carry trade*, que toma emprestado na moeda de juros baixos e aplica na de juros altos *sem* cobertura. O ganho médio vem acompanhado de perdas bruscas em crises, ou seja, é prêmio de risco, e não arbitragem.

#table(columns: (1.1fr, 1.5fr, 1.5fr), table.header([], [Paridade coberta], [Paridade descoberta]),
[Usa contrato a termo], [Sim], [Não],
[Risco cambial], [Eliminado], [Presente],
[Força que a sustenta], [Arbitragem], [Expectativas de investidores neutros ao risco],
[Evidência], [Vale de perto em mercados líquidos, com desvios em períodos de tensão], [Falha com frequência no curto prazo])

#prova[
Roteiro para qualquer questão de termo: (1) escreva a cotação como "A por um B"; (2) coloque os juros nas mesmas posições das moedas; (3) ajuste os juros ao prazo; (4) preveja o sinal antes da conta: moeda de juros maiores, desconto a termo. Se o resultado contrariar o passo 4, há uma inversão. As alternativas erradas quase sempre trazem as taxas trocadas ou o prazo ignorado.
]

#mercado[
Como os juros no Brasil costumam ser maiores que nos Estados Unidos, o dólar futuro em reais por dólar em geral fica acima do dólar à vista: o real tem desconto a termo. A diferença não significa que o mercado preveja aquela depreciação. No mercado local, usam-se base de 252 dias úteis para o real e taxas em dólar formadas no país (cupom cambial), detalhes que a prova não cobra.
]

#resumo[
- A/B funciona como fração: moedas iguais em lados opostos se cancelam.
- Taxa cruzada: multiplique se a moeda comum está em lados opostos; divida se está no mesmo lado.
- Cotação diferente da implícita permite arbitragem triangular; vende-se a moeda onde está cara.
- Paridade coberta: $F_"A/B" = S_"A/B" (1 + i_"A" tau) / (1 + i_"B" tau)$.
- Pontos a termo: diferença multiplicada por 10.000 (quatro casas) ou 100 (duas casas).
- $F > S$: a moeda base tem prêmio; a de preço, desconto.
- A moeda de juros maiores tem desconto a termo.
- Termo não é previsão; o carry trade corre o risco que a paridade coberta elimina.
]

#questoes((
(q: [As cotações são 1,3000 CAD/USD e 0,6500 USD/AUD. A taxa CAD/AUD é:],
 a: [0,5000.], b: [0,8450.], c: [2,0000.],
 r: "B", e: [O dólar americano se cancela no produto: $"1,3000" times "0,6500" = "0,8450"$. O valor 2,0000 divide em vez de multiplicar, e 0,5000 é o inverso desse erro.]),
(q: [As cotações são 9,00 NOK/USD e 10,80 SEK/USD. A taxa SEK/NOK é:],
 a: [0,8333.], b: [1,2000.], c: [97,2000.],
 r: "B", e: [Com o dólar no mesmo lado, divide-se: $"10,80"/"9,00" = "1,2000"$ coroas suecas por coroa norueguesa. O valor 0,8333 é NOK/SEK. O valor 97,2 multiplica as duas cotações.]),
(q: [A taxa à vista é 1,0800 USD/EUR. Os juros de um ano são 4% em dólar e 2,5% em euro. A taxa a termo de um ano é mais próxima de:],
 a: [1,0644.], b: [1,0800.], c: [1,0958.],
 r: "C", e: [$"1,0800" times "1,04"/"1,025" = "1,0958"$. O valor 1,0644 inverte as taxas de juros. O valor 1,0800 supõe que o termo é igual à cotação à vista, o que só ocorre com juros iguais.]),
(q: [A taxa à vista é 0,8500 GBP/EUR, e os pontos a termo de três meses são $-42$. A taxa a termo é:],
 a: [0,8080.], b: [0,8458.], c: [0,8542.],
 r: "B", e: [$"0,8500" - 42/"10.000" = "0,8458"$. O valor 0,8542 ignora o sinal. O valor 0,8080 divide por 1.000.]),
(q: [Se a taxa a termo MXN/USD é maior que a taxa à vista, então:],
 a: [o peso mexicano tem prêmio a termo e juros menores.],
 b: [o dólar tem desconto a termo e juros maiores.],
 c: [o dólar tem prêmio a termo e juros menores.],
 r: "C", e: [Com $F > S$, a moeda base (dólar) tem prêmio, e a moeda com prêmio é a de juros menores. A alternativa A atribui o prêmio à moeda de preço. A B descreve o caso $F < S$.]),
(q: [A taxa à vista é 20,00 A/B. Os juros anuais são 8% em A e 3% em B, e um banco cota o termo de um ano a 20,50. Para ganhar com arbitragem, deve-se:],
 a: [tomar emprestado em B, aplicar em A e comprar B a termo.],
 b: [tomar emprestado em A, aplicar em B e vender B a termo.],
 c: [tomar emprestado em B, aplicar em A e vender B a termo.],
 r: "A", e: [O termo teórico é $20 times "1,08"/"1,03" = "20,97"$, acima de 20,50. B está barata a termo: compra-se a termo e deve-se B hoje. A alternativa B seria correta com termo acima de 20,97. Em C, a venda a termo aumentaria a exposição em lugar de cobrir a dívida.]),
(q: [Para 180 dias (base 360), com 1,5000 A/B à vista e juros anuais de 6% em A e 2% em B, os pontos a termo (fator 10.000) são mais próximos de:],
 a: [$-291$.], b: [$+297$.], c: [$+588$.],
 r: "B", e: [$F = "1,5000" times "1,03"/"1,01" = "1,5297"$, ou $+297$ pontos. O valor $+588$ usa as taxas anuais sem ajustar o prazo. O valor $-291$ inverte as posições dos juros.]),
(q: [Um investidor toma recursos na moeda de juros baixos e aplica na de juros altos sem usar contrato a termo. O retorno médio positivo dessa estratégia é mais bem explicado por:],
 a: [arbitragem sem risco.],
 b: [validade da paridade coberta de juros.],
 c: [remuneração pelo risco cambial assumido.],
 r: "C", e: [Sem cobertura, a posição perde se a moeda de juros altos se depreciar. Não é arbitragem (A). A paridade coberta (B) trata de operações com termo e, quando vale, elimina o ganho.]),
(q: [Um viajante lê na tela "EUR/USD 1,1200", na convenção de mercado que põe a moeda base primeiro. Na notação de razão, isso equivale a:],
 a: [1,1200 USD/EUR.], b: [1,1200 EUR por dólar.], c: [0,8929 USD/EUR.],
 r: "A", e: [Na tela, o euro é a base: um euro custa 1,12 dólar, ou 1,1200 USD/EUR na notação da prova. A alternativa B toma o dólar como base. A C dá o número correto de euros por dólar, mas com a unidade trocada.]),
))
