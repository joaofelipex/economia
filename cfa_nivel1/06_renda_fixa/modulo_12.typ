#import "../estilo.typ": *
== Módulo 12 --- Convexidade e propriedades de carteira

#objetivos[
- Explicar geometricamente o erro da duração e o papel da convexidade na correção.
- Calcular a convexidade exata, a partir dos fluxos, e a aproximada, a partir de três preços.
- Estimar a variação percentual e monetária do preço com duração e convexidade, inclusive em mudanças grandes de rendimento.
- Relacionar convexidade a prazo, cupom, rendimento e dispersão dos fluxos, e discutir quanto ela vale.
- Calcular duração e convexidade de uma carteira e dizer quando essas medidas deixam de ser confiáveis.
]

=== 12.1 A reta e a curva

A duração modificada descreve a relação entre preço e rendimento como se fosse uma reta. A relação verdadeira, para um título prefixado sem opções, é uma curva com a concavidade voltada para cima. A reta é a tangente à curva no ponto atual. Perto desse ponto, as duas quase coincidem; longe, separam-se, e a curva fica *sempre acima* da reta.

#fig("06_renda_fixa/figuras/p2_convexidade", [Preço do título de 30 anos, com cupom de 4% e rendimento de 5%, e a estimativa linear da duração. A distância vertical é o efeito convexidade.]) <fig-p2-convexidade>

Daí vêm as duas assimetrias observadas no Módulo 11. Quando o rendimento sobe, a duração prevê uma queda maior do que a real. Quando o rendimento cai, prevê uma alta menor do que a real. Nos dois casos, o preço verdadeiro é *maior* do que o estimado. O investidor em títulos convexos é surpreendido para melhor.

#definicao("convexidade")[
A *convexidade* (#emph[convexity]) mede a curvatura da relação entre preço e rendimento. É o efeito de segunda ordem, que completa a estimativa da duração:
$ % Delta "PV"^"cheio" approx underbrace(- "AnnModDur" times Delta r, "efeito duração") + underbrace(1 / 2 times "AnnConvexity" times (Delta r)^2, "ajuste de convexidade") $
O segundo termo é o *ajuste de convexidade* (#emph[convexity adjustment]). Como $Delta r$ está ao quadrado, o ajuste é positivo tanto na alta quanto na queda, sempre que a convexidade for positiva.
]

O fator $1 \/ 2$ é o do segundo termo da expansão de Taylor. O quadrado explica por que a correção é desprezível em mudanças de poucos pontos-base e relevante em mudanças grandes: dobrar $Delta r$ multiplica o ajuste por quatro.

=== 12.2 Calculando a convexidade

==== Fórmula exata

Cada fluxo contribui com o produto $t (t + 1)$, ponderado pelo seu peso no preço:
$ "Convexidade" = 1 / (1 + r)^2 times sum_(t=1)^N t (t + 1) times w_t, quad w_t = ("CF"_t \/ (1 + r)^t) / "PV"^"cheio" $

O resultado está em períodos ao quadrado. Para anualizar, divida pelo *quadrado* do número de períodos por ano: por 4 em um título semestral, por 16 em um trimestral.

#exemplo("convexidade do título de 7 anos")[
Usamos os mesmos pesos da tabela de duração do Módulo 10 (cupom anual de 5%, rendimento de 6%).

#table(columns: (auto, 1fr, 1fr, 1.2fr), table.header([$t$], [Peso $w_t$], [$t (t + 1)$], [Produto]),
[1], [0,04996], [2], [0,0999],
[2], [0,04713], [6], [0,2828],
[3], [0,04446], [12], [0,5336],
[4], [0,04195], [20], [0,8389],
[5], [0,03957], [30], [1,1872],
[6], [0,03733], [42], [1,5679],
[7], [0,73960], [56], [41,4174],
[Soma], [1,00000], [], [45,9277],
)
$ "Convexidade" = "45,9277" / "1,06"^2 = "40,876" $
O fluxo final responde por 90% da soma. O produto $t (t + 1)$ cresce quase com o quadrado do prazo, e por isso a convexidade é dominada pelos fluxos distantes, ainda mais do que a duração.
]

#exemplo("anualização em um título semestral")[
O título semestral do Módulo 10 tinha quatro fluxos a 0,75, 1,75, 2,75 e 3,75 semestres, com pesos de 0,02873, 0,02803, 0,02734 e 0,91590, e rendimento de 2,5% por semestre. Os produtos $t (t + 1)$ são 1,3125, 4,8125, 10,3125 e 17,8125.

A soma ponderada é 16,7691. A convexidade em semestres é $"16,7691" \/ "1,025"^2 = "15,961"$, e a anualizada é $"15,961" \/ 4 = "3,990"$. Dividir por 2, como se faz com a duração, seria um erro.
]

==== Fórmula aproximada

Como na duração, bastam três preços:
$ "ApproxCon" = ("PV"_- + "PV"_+ - 2 times "PV"_0) / ((Delta "rendimento")^2 times "PV"_0) $

O numerador compara a média dos preços extremos com o preço central. Se a relação fosse uma reta, a média seria igual ao centro e a convexidade seria zero.

#exemplo("convexidade aproximada")[
Com os preços do título da Vale Claro a 5,50%, 6,00% e 6,50%, isto é, 97,158516, 94,417619 e 91,773220:
$ "ApproxCon" = ("97,158516" + "91,773220" - 2 times "94,417619") / ("0,0050"^2 times "94,417619") = "0,096498" / "0,00236044" = "40,88" $
A diferença em relação ao valor exato (40,876) está na segunda casa decimal.
]

#atencao[
Na convexidade aproximada, o denominador *não* tem o fator 2, ao contrário da duração aproximada. E o ajuste, ao ser aplicado, *tem* o fator $1 \/ 2$. Trocar esses fatores é o erro mais frequente do tema. Além disso, alguns provedores de dados divulgam a convexidade dividida por 100; se um título de 10 anos aparece com convexidade de 0,75, o número a usar na fórmula é 75.
]

=== 12.3 Usando duração e convexidade

#exemplo("o título de 7 anos sob choques de 200 pontos-base")[
Dados: duração modificada de 5,7023 e convexidade de 40,876.

*Alta de 200 bps.*
$ -"5,7023" times "0,02" + 1 / 2 times "40,876" times "0,02"^2 = -"11,405%" + "0,818%" = -"10,587%" $

*Queda de 200 bps.*
$ +"5,7023" times "0,02" + 1 / 2 times "40,876" times "0,02"^2 = +"11,405%" + "0,818%" = +"12,222%" $

#table(columns: (1fr, 1fr, 1.2fr, 1.4fr, 1fr), table.header([Choque], [Só duração], [Ajuste], [Duração e convexidade], [Exato]),
[+100 bps], [−5,702%], [+0,204%], [−5,498%], [−5,503%],
[−100 bps], [+5,702%], [+0,204%], [+5,907%], [+5,912%],
[+200 bps], [−11,405%], [+0,818%], [−10,587%], [−10,630%],
[−200 bps], [+11,405%], [+0,818%], [+12,222%], [+12,269%],
)
O erro residual, de poucos centésimos de ponto, vem dos termos de ordem superior.
]

Em títulos longos, ignorar a convexidade é mais grave. Um título de 30 anos com cupom anual de 4% e rendimento de 5% tem duração modificada de 16,09 e convexidade de 377,4. Para uma queda de 200 bps, a duração prevê alta de 32,2%; com a convexidade, a previsão sobe para 39,7%; o valor exato é 41,3%.

==== Em dinheiro

Assim como há duração monetária, há *convexidade monetária* (#emph[money convexity]), que é a convexidade anualizada multiplicada pelo valor cheio da posição:
$ Delta "PV"^"cheio" approx - "MoneyDur" times Delta r + 1 / 2 times "MoneyCon" times (Delta r)^2 $

#exemplo("resultado em dinheiro")[
Uma posição de valor de mercado de \$18.883.524 no título da Vale Claro sofre alta de 100 bps. A duração monetária é \$107.679.310, e a convexidade monetária é $"18.883.524" times "40,8755" = "771.873.485"$, aproximadamente. Portanto,
$ Delta "PV" approx - "107.679.310" times "0,01" + 1 / 2 times "771.873.485" times "0,01"^2 = - "1.076.793" + "38.594" = - "1.038.199" $
]

=== 12.4 O que determina a convexidade e quanto ela vale

Os fatores que aumentam a duração também aumentam a convexidade, e com mais intensidade: *prazo mais longo, cupom menor e rendimento menor*. Há um fator adicional, que a duração não revela: a *dispersão* dos fluxos em torno da duração. Entre dois títulos ou carteiras de mesma duração, tem mais convexidade o que distribui os fluxos por datas mais afastadas entre si.

#table(columns: (auto, 1fr, 1fr, 1fr), table.header([Prazo], [Sem cupom], [Cupom de 5%], [Cupom de 9%]),
[5 anos], [4,76 / 27,2], [4,33 / 23,9], [4,10 / 22,2],
[10 anos], [9,52 / 99,8], [7,72 / 75,0], [7,05 / 65,7],
[30 anos], [28,57 / 843,5], [15,37 / 350,5], [13,86 / 294,0],
)
#align(center)[#text(size: 9pt)[Duração modificada / convexidade, com cupom anual e rendimento de 5%.]]

Triplicar o prazo de um título sem cupom triplica a duração e multiplica a convexidade por mais de oito. O título sem cupom tem a maior convexidade para um dado prazo. Para uma dada *duração*, no entanto, ele tem a menor, pois seu fluxo único não tem dispersão.

==== Mais convexidade é sempre melhor?

Suponha dois títulos com mesmo preço, mesmo rendimento e mesma duração, mas convexidades diferentes. O mais convexo perde menos na alta e ganha mais na queda. Se tudo o mais fosse igual, todos o prefeririam. Por isso, em mercados eficientes, tudo o mais não é igual: a convexidade tem preço, em geral na forma de rendimento menor. O valor dela é maior quando se espera grande volatilidade de juros. Se os juros ficarem parados, quem pagou pela convexidade terá recebido menos rendimento em troca de nada.

=== 12.5 Duração e convexidade de carteira

Há dois caminhos para medir o risco de uma carteira de títulos:

+ *Fluxos agregados.* Somar todos os fluxos da carteira, calcular a taxa interna de retorno do conjunto, chamada *rendimento do fluxo de caixa* (#emph[cash flow yield]), e aplicar as fórmulas de duração e convexidade a esse fluxo. É o método teoricamente correto, mas incomum: exige conhecer os fluxos futuros, não funciona com opções embutidas e mede sensibilidade a um rendimento que ninguém negocia.
+ *Média ponderada das medidas individuais.* Ponderar a duração e a convexidade de cada título pelo seu *valor de mercado* (preço cheio). É o método usado na prática. Coincide com o primeiro quando a curva é plana e se aproxima dele quando os rendimentos dos títulos são parecidos.
$ "ModDur"_"carteira" = sum_i w_i times "ModDur"_i, quad quad "Convexidade"_"carteira" = sum_i w_i times "Convexidade"_i $

#exemplo("carteira de três títulos")[
Uma carteira fictícia tem \$100 milhões de valor de mercado:

#table(columns: (1.5fr, 0.8fr, 1fr, 1fr, 1fr), table.header([Título], [Peso], [Rendimento], [ModDur], [Convexidade]),
[A: 3 anos, cupom de 4%], [30%], [4,50%], [2,761], [10,43],
[B: 10 anos, cupom de 5%], [50%], [5,00%], [7,722], [75,00],
[C: 20 anos, cupom de 4%], [20%], [5,50%], [12,748], [218,69],
[Carteira], [100%], [], [7,239], [84,37],
)
$ "ModDur" = "0,30" times "2,761" + "0,50" times "7,722" + "0,20" times "12,748" = "7,239" $
$ "Convexidade" = "0,30" times "10,43" + "0,50" times "75,00" + "0,20" times "218,69" = "84,37" $

Se todos os rendimentos subirem 50 bps,
$ % Delta "PV" approx - "7,239" times "0,005" + 1 / 2 times "84,37" times "0,005"^2 = -"3,619%" + "0,105%" = -"3,514%" $
O recálculo exato, título a título, dá −3,52%. A carteira perde cerca de \$3,5 milhões.
]

==== O limite: deslocamentos paralelos

A frase "se todos os rendimentos subirem 50 bps" não é detalhe. A média ponderada pressupõe *deslocamento paralelo* (#emph[parallel shift]) da curva: todos os títulos sofrem a mesma mudança de rendimento, no mesmo instante. Na realidade, a curva se inclina, achata e muda de curvatura, e os spreads de crédito de cada emissor se movem separadamente.

#exemplo("a mesma carteira quando a curva se inclina")[
Suponha que o rendimento de A caia 20 bps, o de B suba 20 bps e o de C suba 60 bps. O efeito de cada título, com duração e convexidade próprias, somado pelos pesos, é −2,05%, igual ao recálculo exato.

Quem usasse a duração da carteira precisaria escolher uma única mudança de rendimento. Com a mudança do título de 10 anos (+20 bps), estimaria $-"7,239" times "0,002" = -"1,45%"$. Com a média ponderada das mudanças (+16 bps), estimaria −1,16%. Ambas erram por muito, porque a maior alta atingiu justamente o título mais sensível. No movimento oposto, de achatamento (A sobe 60, B sobe 20 e C cai 20 bps), a perda seria de apenas 0,74%.
]

==== Concentrar ou espalhar vencimentos

Uma carteira *concentrada* (#emph[bullet]) reúne vencimentos em torno de um prazo. Uma carteira em *halteres* (#emph[barbell]) combina prazos curtos e longos. Com a mesma duração, a segunda tem fluxos mais dispersos e, portanto, mais convexidade.

#exemplo("dois modos de ter duração de 9,52")[
Com curva plana em 5%, a carteira concentrada tem só um título sem cupom de 10 anos: duração modificada de 9,52 e convexidade de 99,8. A carteira em halteres tem 55,56% em um título sem cupom de 2 anos e 44,44% em um de 20 anos: mesma duração de 9,52 e convexidade de 172,3.

#table(columns: (1.7fr, 1fr, 1fr), table.header([Movimento da curva], [Concentrada], [Em halteres]),
[Paralelo de +100 bps], [−9,04%], [−8,72%],
[Paralelo de −100 bps], [+10,04%], [+10,45%],
[2 anos cai 50, 20 anos sobe 50, 10 anos fica igual], [0,00%], [−3,50%],
[2 anos sobe 50, 20 anos cai 50, 10 anos fica igual], [0,00%], [+3,93%],
)
Em choques paralelos, vence a mais convexa. Quando a curva se inclina, ela perde, apesar da mesma duração e da convexidade maior. Nenhuma das duas medidas avisou. O instrumento adequado, a duração por taxa-chave, está no Módulo 13.
]

#prova[
O cálculo mais cobrado é o da variação percentual com os dois termos. Faça sempre nesta ordem: converta pontos-base em decimal, calcule o efeito duração com sinal, calcule o ajuste com $1 \/ 2$ e some. Se o rendimento sobe, a resposta fica entre zero e a estimativa da duração; se cai, fica acima dela. Em questões de carteira, os pesos são de *valor de mercado*: se o enunciado der valores de face e preços, calcule os valores de mercado primeiro. A limitação esperada como resposta é a hipótese de deslocamento paralelo.
]

#calculadora[
Para o ajuste, evite erros de casas decimais digitando a mudança em decimal: 0.02 [$x^2$] [×] 40.876 [÷] 2 [=] mostra 0.0082, isto é, 0,82%. Como alternativa mental, com a mudança em pontos percentuais: ajuste em % = convexidade × $(Delta "em pp")^2 \/ 200$. Com 2 pontos percentuais: $"40,876" times 4 \/ 200 = "0,82%"$.
]

#resumo[
- A duração é a tangente; a convexidade mede quanto a curva de preços se afasta dela.
- Em títulos sem opções, a convexidade é positiva: o preço real fica acima do estimado pela duração, na alta e na queda.
- Convexidade exata: soma de $t (t + 1) w_t$ dividida por $(1 + r)^2$; anualize dividindo por $m^2$.
- Convexidade aproximada: $("PV"_- + "PV"_+ - 2 "PV"_0) \/ (Delta^2 times "PV"_0)$, sem fator 2 no denominador.
- Variação percentual: $-"ModDur" times Delta r + 1/2 times "convexidade" times (Delta r)^2$.
- Aumentam a convexidade: prazo longo, cupom baixo, rendimento baixo e fluxos dispersos.
- A convexidade é desejável e, por isso, costuma ser paga com rendimento menor; vale mais quando a volatilidade é alta.
- Duração e convexidade de carteira são médias ponderadas por valor de mercado e supõem deslocamento paralelo da curva.
]

#questoes((
(q: [Um título tem duração modificada de 8,2 e convexidade de 95. Se seu rendimento subir 150 bps, a variação percentual estimada do preço é mais próxima de:],
 a: [−13,37%.], b: [−12,30%.], c: [−11,23%.], r: "C",
 e: [$-"8,2" times "0,015" + 1/2 times 95 times "0,015"^2 = -"12,30%" + "1,07%" = -"11,23%"$. A subtrai o ajuste em vez de somar. B usa apenas a duração.]),
(q: [Um título vale 100,0000. Com o rendimento 50 bps menor, valeria 103,6825; com 50 bps a mais, 96,4825. A convexidade aproximada é mais próxima de:],
 a: [33.], b: [66.], c: [132.], r: "B",
 e: [$("103,6825" + "96,4825" - 200) \/ ("0,005"^2 times 100) = "0,165" \/ "0,0025" = 66$. A inclui um fator 2 indevido no denominador. C multiplica por 2 em vez de aplicar a fórmula direta.]),
(q: [Dois títulos sem opções têm o mesmo preço, o mesmo rendimento e a mesma duração modificada. O título M tem convexidade maior que o título N. Após uma mudança grande e igual nos dois rendimentos, o título M mais provavelmente terá:],
 a: [desempenho melhor, na alta ou na queda dos juros.], b: [desempenho melhor apenas se os juros caírem.], c: [desempenho melhor apenas se os juros subirem.], r: "A",
 e: [O ajuste de convexidade depende do quadrado da mudança e é positivo nos dois sentidos: M ganha mais na queda e perde menos na alta. B e C tratam a convexidade como se tivesse sinal ligado à direção dos juros.]),
(q: [Uma carteira tem dois títulos. X: valor de face de \$10 milhões, preço de 80 e duração modificada de 12. Y: valor de face de \$10 milhões, preço de 120 e duração modificada de 4. A duração modificada da carteira é mais próxima de:],
 a: [7,2.], b: [8,0.], c: [8,8.], r: "A",
 e: [Valores de mercado: 8 e 12 milhões; pesos de 40% e 60%. Duração: $"0,4" times 12 + "0,6" times 4 = "7,2"$. B usa pesos iguais, de valor de face. C troca os pesos entre os títulos.]),
(q: [A duração de carteira, calculada como média ponderada das durações dos títulos, estima bem a perda da carteira mais provavelmente quando:],
 a: [os spreads de crédito se movem de forma independente.], b: [os rendimentos de todos os prazos mudam na mesma magnitude.], c: [as taxas longas sobem mais do que as curtas.], r: "B",
 e: [A média ponderada pressupõe mudança única para todos os títulos, isto é, deslocamento paralelo. Em A e em C os rendimentos mudam em magnitudes distintas e a medida pode errar muito.]),
(q: [Três carteiras de títulos sem opções têm a mesma duração modificada e o mesmo rendimento. A de maior convexidade é, mais provavelmente, a que concentra os fluxos:],
 a: [em uma única data intermediária.], b: [em datas próximas da duração da carteira.], c: [em datas muito curtas e muito longas.], r: "C",
 e: [Com a mesma duração, a convexidade cresce com a dispersão dos fluxos, o que descreve a carteira em halteres. A corresponde à menor convexidade possível para essa duração, e B, a um caso próximo dela.]),
(q: [Uma posição de \$50 milhões em valor de mercado tem duração modificada de 9 e convexidade de 120. Se os rendimentos caírem 100 bps, o ganho estimado é mais próximo de:],
 a: [\$4,5 milhões.], b: [\$4,8 milhões.], c: [\$5,1 milhões.], r: "B",
 e: [Efeito duração: $50 times 9 times "0,01" = "4,5"$. Ajuste: $1/2 times 50 times 120 times "0,01"^2 = "0,3"$. Total: 4,8. A omite a convexidade. C omite o fator $1/2$ e soma 0,6.]),
(q: [Mantidas as demais características, a convexidade de um título prefixado sem opções é maior quando:],
 a: [a taxa de cupom é menor.], b: [o rendimento até o vencimento é maior.], c: [o prazo até o vencimento é menor.], r: "A",
 e: [Cupom menor desloca peso para o fluxo final, o mais distante, onde $t(t + 1)$ é grande. B e C reduzem a convexidade: rendimento maior encolhe o peso dos fluxos distantes, e prazo menor os elimina.]),
(q: [Usando apenas a duração modificada para estimar o preço de um título sem opções após uma grande mudança de rendimento, um analista mais provavelmente obterá um preço:],
 a: [maior do que o real se os juros caírem.], b: [maior do que o real se os juros subirem.], c: [menor do que o real em ambos os casos.], r: "C",
 e: [A reta tangente fica abaixo da curva convexa em toda parte, e a estimativa linear subestima o preço na alta e na queda. A e B supõem que a reta passe acima da curva de um dos lados, o que só poderia ocorrer com convexidade negativa.]),
))
