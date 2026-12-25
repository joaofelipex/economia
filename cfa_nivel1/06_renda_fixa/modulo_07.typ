#import "../estilo.typ": *
== Módulo 7 --- Yields e spreads de títulos de taxa fixa
#objetivos[
- Converter um yield anual de uma periodicidade para outra e comparar títulos em base comum.
- Distinguir street convention, true yield e government equivalent yield.
- Calcular yield corrente, yield simples, yield-to-call e yield-to-worst, e explicar as limitações de cada um.
- Decompor o yield em taxa de referência e spread, separando fatores macroeconômicos de fatores próprios do emissor.
- Calcular G-spread e I-spread e reconhecer o que o Z-spread e o OAS acrescentam.
]

=== 7.1 Periodicidade: a unidade escondida do yield
Dois títulos com yield anunciado de "5,2% ao ano" podem ter rendimentos diferentes. Falta dizer quantas vezes por ano a taxa se capitaliza. A periodicidade (#emph[periodicity]) é esse número, em geral igual ao de cupons por ano. A taxa anual cotada (#emph[annual percentage rate], APR) é a taxa do período multiplicada pelo número de períodos. O rendimento anual efetivo (#emph[effective annual rate], EAR) é o de periodicidade igual a 1.

Duas taxas são equivalentes se produzem o mesmo montante em um ano. Daí a fórmula de conversão entre periodicidades $m$ e $n$:

$ ( 1 + "APR"_m / m )^m = ( 1 + "APR"_n / n )^n $

$ "APR"_n = n times [ ( 1 + "APR"_m / m )^(m\/n) - 1 ] $

#exemplo("Uma taxa em quatro bases")[
Um título de cupom semestral tem yield de 5,20% ao ano, em base semestral. Quanto isso representa em outras bases?

+ Taxa do semestre: $"5,20%"\/2 = "2,60%"$. Fator anual: $"1,026"^2 = "1,052676"$.
+ Base anual: $"1,052676" - 1 = "5,268%"$.
+ Base trimestral: $4 times ("1,052676"^(1\/4) - 1) = "5,167%"$.
+ Base mensal: $12 times ("1,052676"^(1\/12) - 1) = "5,145%"$.

As quatro taxas descrevem o mesmo rendimento. Quanto maior a frequência de capitalização, #strong[menor] a taxa cotada necessária para chegar ao mesmo resultado, porque os juros sobre juros fazem o restante do trabalho.
]

A comparação correta entre dois títulos exige a mesma base. Considere X, com 5,90% em base semestral, e Y, com 5,95% em base anual. Y parece melhor, mas o efetivo de X é $(1 + "0,0295")^2 - 1 = "5,99%"$, que supera 5,95%. No mercado americano, a base usual é a semestral, e o yield expresso assim é chamado de #emph[semiannual bond basis yield] ou #emph[bond equivalent yield].

#calculadora[
Na conversão de 5,20% semestral para trimestral: 1.026 y#super[x] 0.5 = 1.012917; subtraia 1 e multiplique por 4 para obter 5,167%. A planilha ICONV (2ND ICONV) também converte: com NOM = 5.2 e C/Y = 2, calcula EFF = 5,268; em seguida, com C/Y = 4, calcule NOM.
]

=== 7.2 Convenções de cálculo do yield
Além da periodicidade, há convenções sobre o calendário. As diferenças são de poucos pontos-base, mas o nome de cada uma é cobrado.

#table(columns: (1.35fr, 2.6fr),
  table.header([Convenção], [O que supõe]),
  [#emph[Street convention]], [Os pagamentos ocorrem nas datas previstas, ainda que caiam em fim de semana ou feriado. É a mais usada nas cotações],
  [#emph[True yield]], [Usa as datas em que os pagamentos ocorrem de verdade, no dia útil seguinte],
  [#emph[Government equivalent yield]], [Reexpressa em actual/actual um yield de título corporativo calculado em 30/360],
)

Como o adiamento de um pagamento sem juros adicionais só pode prejudicar o investidor, o #emph[true yield] #strong[nunca é maior] que o da #emph[street convention]. Na maioria dos casos a diferença é de um ou dois pontos-base.

O #emph[government equivalent yield] serve para subtrair do yield de um corporativo o de um título de governo sem misturar contagens de dias. Uma aproximação simples é multiplicar por 365/360: um yield corporativo de 5,40% em 30/360 vira $"5,40%" times 365\/360 = "5,475%"$. O #emph[spread] calculado sem a correção ficaria subestimado em 7,5 pontos-base.

=== 7.3 Medidas simplificadas
==== Yield corrente
O yield corrente (#emph[current yield], também chamado de #emph[income yield] ou #emph[running yield]) é a soma dos cupons de um ano dividida pelo preço limpo.

$ "yield corrente" = "cupom anual" / "preço limpo" $

É medida de renda, não de retorno. Ignora a frequência dos cupons, os juros sobre juros e, principalmente, o ganho ou a perda até o par.

==== Yield simples
O yield simples (#emph[simple yield]) corrige a última omissão de forma linear: soma ao cupom a amortização em linha reta do desconto, ou subtrai a do prêmio. É usado sobretudo nas cotações de títulos do governo japonês.

$ "yield simples" = ( "cupom anual" + ( 100 - "preço limpo" )\/"anos" ) / "preço limpo" $

#exemplo("Três medidas para o mesmo título")[
Título de cinco anos, cupom anual de 4%, preço limpo de 95,671 (YTM de 5%, como visto no Módulo 6).

+ Yield corrente: $4\/"95,671" = "4,18%"$.
+ Yield simples: a amortização anual do desconto é $(100 - "95,671")\/5 = "0,866"$; o yield é $"4,866"\/"95,671" = "5,09%"$.
+ YTM: 5,00%.

O yield corrente fica abaixo do YTM porque ignora o ganho de 4,329 até o vencimento. O simples fica um pouco acima, porque distribui o ganho em partes iguais, sem considerar que ele só chega no fim.
]

Para qualquer título de taxa fixa vale uma ordem fácil de guardar. Com desconto: cupom < yield corrente < YTM. Com prêmio: cupom > yield corrente > YTM. Ao par, os três coincidem.

=== 7.4 Títulos com opção de resgate: yield-to-call e yield-to-worst
Em um título que o emissor pode resgatar, o YTM supõe algo que talvez não aconteça: que o papel viva até o vencimento. O yield até o resgate (#emph[yield to call], YTC) repete o cálculo do YTM com duas substituições. O número de períodos vai só até a data de resgate, e o principal é trocado pelo preço de resgate. O #emph[yield to first call] usa a primeira data; há também o da segunda, e assim por diante. O #emph[yield to worst] (YTW) é o #strong[menor] entre todos os YTC e o YTM.

#exemplo("Calculando o pior yield")[
Um título de oito anos paga cupom de 7% semestral e negocia a 106. O emissor pode resgatá-lo ao fim do terceiro ano a 103,5, do quarto a 102 e do quinto a 101. Em cada caso, resolve-se
$ 106 = "3,5" times (1 - (1 + r)^(-N)) / r + "preço de resgate" / (1 + r)^N $
e multiplica-se $r$ por 2.

#table(columns: (1.4fr, 1fr, 1fr, 1fr),
  table.header([Hipótese], [N], [Valor final], [Yield anual]),
  [Resgate no ano 3], [6], [103,5], [5,87%],
  [Resgate no ano 4], [8], [102,0], [5,75%],
  [Resgate no ano 5], [10], [101,0], [5,78%],
  [Vencimento], [16], [100,0], [6,04%],
)

O YTW é 5,75%, no #strong[segundo] resgate, e não no primeiro. O preço de resgate cai de um ano para outro, e o prazo aumenta; o mínimo depende do balanço entre os dois, e por isso é preciso calcular todos.
]

O YTW é uma referência conservadora e muito usada, mas não diz qual resgate ocorrerá. Ele supõe que o emissor decidirá, desde já, pelo pior caso, quando na realidade decidirá conforme as taxas da época. Uma alternativa mais fundamentada é o yield ajustado por opção (#emph[option-adjusted yield]): soma-se ao preço limpo do título o valor da opção de resgate, obtido por modelo, e calcula-se o YTM desse preço ajustado (#emph[option-adjusted price]). Como o preço ajustado é maior, o yield ajustado de um título com opção de resgate é #strong[menor] que o YTM. A diferença é o que o investidor recebe por ter vendido a opção.

#atencao[
Não existe a regra "o YTW é sempre o do primeiro resgate". Para um título com desconto, resgatável ao par ou com prêmio, o resgate antecipa um ganho e o YTC é maior que o YTM; o YTW é, então, o próprio YTM.
]

=== 7.5 Decompondo o yield: referência e spread
O yield de um título corporativo tem duas camadas. A inferior é a taxa de referência (#emph[benchmark]), normalmente a de um título público de prazo semelhante, e contém a taxa real esperada e a inflação esperada, além de eventual prêmio de prazo. A superior é o #emph[spread], que remunera risco de crédito, falta de liquidez, diferenças de tributação e opções.

$ "YTM" = "taxa de referência" + "spread" $

A decomposição responde a uma pergunta prática: #strong[por que] o yield mudou? Se subiu porque a taxa de referência subiu, a causa é macroeconômica e afeta todos os títulos. Se subiu porque o #emph[spread] aumentou, a causa está no emissor, no setor ou no apetite do mercado por crédito.

#exemplo("O que mudou, a economia ou a empresa?")[
O yield de um título corporativo de seis anos passa de 5,32% para 5,80%. No mesmo período, o yield público interpolado para seis anos passa de 3,92% para 4,30%.

- Alta total: 48 pontos-base.
- Alta da referência: 38 pontos-base.
- Alta do #emph[spread]: de 140 para 150, ou 10 pontos-base.

Cerca de 80% da alta ($38\/48 = "79%"$) veio do nível geral de taxas. A conclusão "a empresa piorou muito" não teria apoio nos dados. O movimento do #emph[spread] é modesto e poderia refletir também uma mudança geral no preço do crédito, hipótese que se testa comparando com empresas de mesmo rating.
]

=== 7.6 G-spread, I-spread e Z-spread
==== G-spread
O #emph[G-spread] é a diferença entre o YTM do título e o yield público de mesmo prazo. Se não houver título público com aquele prazo, faz-se interpolação linear entre os dois vizinhos.

==== I-spread
O #emph[I-spread], ou #emph[interpolated spread], usa como referência a taxa fixa de um swap padrão na mesma moeda e prazo (#emph[swap rate]). É popular na Europa e entre emissores que comparam o custo da dívida fixa com o da flutuante, porque a curva de swap é líquida em muitos prazos.

#exemplo("Calculando os dois spreads")[
Um título corporativo de seis anos com cupom anual de 5% é negociado a 98,40. Seu YTM é 5,32%. Os yields públicos são de 3,80% em cinco anos e 4,04% em sete anos; as taxas de swap são de 4,05% e 4,23%.

+ Referência pública para seis anos: $"3,80%" + (6 - 5)\/(7 - 5) times "0,24%" = "3,92%"$.
+ #emph[G-spread]: $"5,32%" - "3,92%" = "1,40%"$, ou 140 pontos-base.
+ Taxa de swap para seis anos: $"4,05%" + 1\/2 times "0,18%" = "4,14%"$.
+ #emph[I-spread]: $"5,32%" - "4,14%" = "1,18%"$, ou 118 pontos-base.

O título é o mesmo; mudou a régua. Um #emph[spread] sem a indicação da referência é uma informação incompleta.
]

#fig("06_renda_fixa/figuras/p1_spreads", [G-spread e I-spread do título de seis anos. Cada medida é a distância vertical até uma curva diferente, com interpolação entre cinco e sete anos.], largura: 82%)

==== Z-spread
Os dois anteriores comparam yields, isto é, médias. Descontam todos os fluxos a uma só taxa, embora a curva não seja plana. O #emph[Z-spread] (#emph[zero-volatility spread], ou #emph[static spread]) é a quantia constante que, somada a #strong[cada taxa à vista] (#emph[spot rate]) da curva de referência, iguala o valor presente dos fluxos ao preço:

$ "PV" = "PMT" / (1 + z_1 + Z)^1 + "PMT" / (1 + z_2 + Z)^2 + dots.c + ("PMT" + "FV") / (1 + z_N + Z)^N $

em que $z_t$ é a taxa à vista para o prazo $t$. O valor de $Z$ é encontrado por tentativas ou por planilha; na prova, o mais comum é verificar se um $Z$ dado reproduz o preço.

#exemplo("Verificando um Z-spread")[
Um título de três anos, cupom anual de 5%, é negociado a 99,24. As taxas públicas à vista são 3,20%, 3,55% e 3,80%. O #emph[Z-spread] seria de 150 pontos-base?

$ 5 / "1,0470" + 5 / "1,0505"^2 + 105 / "1,0530"^3 = "4,776" + "4,531" + "89,930" = "99,24" $

A soma iguala o preço, logo $Z = "1,50%"$. Descontados às taxas públicas puras, os mesmos fluxos valeriam 103,39. A diferença de 4,15 é o valor que o mercado subtrai por crédito e liquidez.
]

Quando a curva é plana, #emph[Z-spread] e #emph[G-spread] se igualam. Quando é inclinada, eles divergem, e a divergência cresce com a inclinação, com o prazo e com a parcela do principal devolvida antes do fim. Por isso o #emph[Z-spread] é preferível em títulos que amortizam, como os lastreados em hipotecas.

=== 7.7 Spread ajustado por opção
O #emph[Z-spread] de um título com opção de resgate mistura duas remunerações: a do risco de crédito e de liquidez e a da opção que o investidor vendeu. Para comparar esse título com outro sem opção, retira-se a segunda. O resultado é o #emph[spread] ajustado por opção (#emph[option-adjusted spread], OAS):

$ "OAS" = "Z-spread" - "valor da opção de resgate (em pontos-base por ano)" $

No título com opção de venda pelo investidor, a opção é um ativo de quem compra o título, e o sinal se inverte: o OAS é #strong[maior] que o #emph[Z-spread], porque este foi reduzido pelo benefício da opção. A estimativa do valor da opção vem de um modelo de taxas de juros; por isso o OAS depende do modelo e da volatilidade adotada.

#exemplo("Qual dos dois está mais barato?")[
Dois títulos têm prazo e rating iguais. O título D, sem opções, tem #emph[Z-spread] de 150 pontos-base. O título C, com opção de resgate, tem #emph[Z-spread] de 205 pontos-base, e um modelo estima o valor da opção em 60 pontos-base por ano.

+ OAS de D: 150 pontos-base, igual ao #emph[Z-spread], pois não há opção.
+ OAS de C: $205 - 60 = 145$ pontos-base.

A vantagem aparente de C, de 55 pontos-base, desaparece. Descontada a opção, C remunera o mesmo risco com 5 pontos-base a menos. Quem comparasse apenas os #emph[Z-spreads] compraria o título relativamente mais caro.
]

#table(columns: (0.9fr, 1.7fr, 1.3fr, 1.7fr),
  table.header([Medida], [Referência], [Usa a curva inteira?], [Quando preferir]),
  [#emph[G-spread]], [Yield público interpolado], [Não], [Comparação rápida de títulos #emph[bullet]],
  [#emph[I-spread]], [Taxa de swap], [Não], [Comparar custo fixo e flutuante],
  [#emph[Z-spread]], [Taxas à vista de governo ou de swap], [Sim], [Curva inclinada, títulos amortizáveis],
  [OAS], [Taxas à vista, com ajuste da opção], [Sim], [Títulos com opções embutidas],
)

#prova[
- Mais períodos por ano: a APR equivalente é menor. Se a conversão para base anual resultou em taxa menor, o expoente foi trocado.
- #emph[True yield] ≤ #emph[street convention], sempre.
- O yield corrente usa preço limpo e ignora a convergência ao par.
- YTW é o mínimo entre todos os YTC #strong[e] o YTM.
- G de governo, I de swap interpolado, Z de curva de cupom zero.
- Opção de resgate: OAS menor que #emph[Z-spread]. Opção de venda: OAS maior.
- Yield subiu com #emph[spread] constante: causa macroeconômica, não do emissor.
]

#mercado[
Emissões privadas brasileiras indexadas ao IPCA costumam ser cotadas como NTN-B de prazo próximo mais um #emph[spread], raciocínio igual ao do #emph[G-spread]. Emissões atreladas ao CDI aparecem como "CDI + 1,5%", que se aproxima da margem dos flutuantes do próximo módulo. Fora do conteúdo da prova.
]

#resumo[
- Yields só se comparam na mesma periodicidade; converta igualando o montante de um ano.
- #emph[Street convention] ignora fins de semana; #emph[true yield] os considera; #emph[government equivalent] troca a contagem 30/360 por actual/actual.
- Yield corrente = cupom / preço limpo; o simples acrescenta a amortização linear do desconto ou prêmio.
- YTC troca o prazo e o valor final; YTW é o menor de todos.
- Yield = referência (macro) + #emph[spread] (crédito, liquidez, tributos, opções).
- #emph[G-spread] e #emph[I-spread] subtraem yields interpolados; #emph[Z-spread] soma uma constante às taxas à vista.
- OAS = #emph[Z-spread] − valor da opção de resgate; no título com opção de venda, soma-se.
]

#questoes((
  (q: [Um título com pagamentos trimestrais tem yield de 4,80% ao ano, em base trimestral. O yield equivalente em base semestral é mais próximo de:],
    a: [4,77%.], b: [4,83%.], c: [4,89%.], r: "B",
    e: [2 × (1,012² − 1) = 4,829%. A alternativa A converte no sentido contrário, como se 4,80% fosse semestral. A C é a taxa em base anual, 1,012⁴ − 1.]),
  (q: [O título X tem yield de 5,90% em base semestral, e o título Y, de 5,95% em base anual. Com risco e prazo iguais, um investidor deve concluir que:],
    a: [Y rende mais, porque 5,95% supera 5,90%.], b: [os dois rendem o mesmo, porque ambos são taxas anuais.], c: [X rende mais, porque seu rendimento efetivo é de cerca de 5,99%.], r: "C",
    e: [(1 + 0,0295)² − 1 = 5,987%, maior que 5,95%. As alternativas A e B comparam taxas de periodicidades diferentes sem convertê-las.]),
  (q: [Em relação ao yield calculado pela #emph[street convention], o #emph[true yield] do mesmo título é:],
    a: [igual ou menor.], b: [sempre igual.], c: [igual ou maior.], r: "A",
    e: [O #emph[true yield] reconhece que pagamentos em dias não úteis são adiados sem acréscimo de juros, o que nunca aumenta o rendimento. Só seriam sempre iguais (B) se nenhuma data caísse em dia não útil; adiar não pode elevar o yield (C).]),
  (q: [Um título com cupom anual de 5,5% tem preço limpo de 104,20. Seu yield corrente é mais próximo de:],
    a: [5,28%.], b: [5,50%.], c: [5,73%.], r: "A",
    e: [5,5 / 104,20 = 5,28%. A alternativa B repete o cupom, o que só seria correto com preço ao par. A C multiplica o cupom por 1,042 em vez de dividir.]),
  (q: [Um título de seis anos, cupom anual de 6%, negocia a 97. O emissor pode resgatá-lo ao fim do segundo ano a 102, do terceiro a 101 ou do quarto a 100. O #emph[yield to worst] é o yield até:],
    a: [o primeiro resgate, no segundo ano.], b: [o último resgate, no quarto ano.], c: [o vencimento, no sexto ano.], r: "C",
    e: [O título tem desconto, e o resgate antecipa um ganho. Os yields são 8,66% (ano 2), 7,46% (ano 3), 6,88% (ano 4) e 6,62% (vencimento), o menor. As alternativas A e B aplicariam a um título com desconto um raciocínio típico de título com prêmio.]),
  (q: [Um título corporativo de quatro anos tem YTM de 5,05%. Os yields públicos são de 3,50% em três anos e 3,74% em cinco anos. O #emph[G-spread] é mais próximo de:],
    a: [131 pontos-base.], b: [143 pontos-base.], c: [155 pontos-base.], r: "B",
    e: [Referência interpolada: (3,50% + 3,74%) / 2 = 3,62%; 5,05% − 3,62% = 1,43%. A alternativa A subtrai o yield de cinco anos, e a C, o de três, sem interpolar.]),
  (q: [Em comparação com o #emph[G-spread], o #emph[I-spread] de um título se caracteriza por:],
    a: [somar uma constante a cada taxa à vista da curva pública.], b: [descontar o valor da opção embutida.], c: [ter como referência a taxa de swap de mesma moeda e prazo.], r: "C",
    e: [O #emph[I-spread] subtrai do YTM a taxa de swap interpolada. A alternativa A define o #emph[Z-spread], e a B, o OAS.]),
  (q: [O #emph[Z-spread] é mais bem descrito como:],
    a: [a diferença entre o YTM do título e o do título público mais recente.], b: [a quantia constante que, somada às taxas à vista, iguala o valor presente dos fluxos ao preço.], c: [o yield do título depois de retirado o valor da opção de resgate.], r: "B",
    e: [O #emph[Z-spread] usa toda a curva à vista. A alternativa A é um #emph[spread] simples sobre uma única referência. A C mistura as ideias de yield ajustado por opção e OAS.]),
  (q: [Um título com opção de resgate tem #emph[Z-spread] de 180 pontos-base. O valor da opção é estimado em 45 pontos-base por ano. O OAS é de:],
    a: [135 pontos-base.], b: [180 pontos-base.], c: [225 pontos-base.], r: "A",
    e: [180 − 45 = 135. O investidor vendeu a opção, e parte do #emph[Z-spread] é o pagamento por ela. A alternativa B ignora a opção. A C soma, procedimento próprio do título com opção de venda pelo investidor.]),
  (q: [Em um mês, o yield de um título corporativo sobe 60 pontos-base, e o seu #emph[spread] sobre a referência pública não se altera. A causa mais provável é:],
    a: [piora do risco de crédito do emissor.], b: [queda da liquidez do título.], c: [aumento da inflação esperada.], r: "C",
    e: [Com #emph[spread] constante, toda a alta veio da taxa de referência, que responde a fatores macroeconômicos. Piora de crédito (A) e perda de liquidez (B) apareceriam no #emph[spread].]),
))
