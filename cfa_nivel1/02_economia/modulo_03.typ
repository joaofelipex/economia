#import "../estilo.typ": *
#show math.equation.where(block: false): set math.frac(style: "horizontal")
== Módulo 3 --- Política fiscal
#objetivos[
- Separar o que cabe à política fiscal e à política monetária, e os objetivos de cada uma.
- Avaliar os argumentos sobre o tamanho da dívida pública em relação ao PIB.
- Comparar os instrumentos de gasto e de tributação quanto a rapidez, alcance e efeitos.
- Calcular o multiplicador fiscal com impostos e o multiplicador do orçamento equilibrado.
- Reconhecer se uma política é expansionista ou contracionista, separando o ciclo da decisão do governo.
- Explicar as defasagens e os demais obstáculos à política fiscal.
]

=== 3.1 Política fiscal e política monetária

#definicao("política fiscal")[
Uso do gasto público e da tributação pelo governo para influenciar a atividade econômica (#emph[fiscal policy]). A *política monetária* (#emph[monetary policy]), por sua vez, reúne as ações do banco central sobre a quantidade de moeda e de crédito e sobre a taxa básica de juros.
]

As duas atuam sobre a demanda agregada, mas por caminhos diferentes. A fiscal pode alterá-la de modo direto, porque o gasto público é um dos componentes do PIB, e também decide *quem* recebe e *quem* paga. A monetária atua por meio de preços: juros, câmbio, ativos. A fiscal é decidida por governo e parlamento, com objetivos variados; a monetária, em geral, por um banco central com autonomia e mandato centrado na inflação.

#table(columns: (1.1fr, 1.5fr, 1.5fr), table.header([Aspecto], [Fiscal], [Monetária]),
[Quem decide], [Governo e parlamento], [Banco central],
[Instrumentos], [Gasto, transferências e impostos], [Juros, compra de títulos, compulsório],
[Objetivos], [Atividade, distribuição de renda, alocação de recursos], [Estabilidade de preços, atividade, estabilidade financeira],
[Decisão], [Demorada], [Rápida],
[Efeito depois de adotada], [Direto, no caso do gasto], [Indireto, com defasagem longa e variável])

O *resultado orçamentário* (#emph[budget balance]) é a receita menos a despesa do governo. Quando a despesa é maior, há *déficit* (#emph[deficit]), um fluxo, financiado com aumento da *dívida pública* (#emph[national debt]), um estoque. Um governo pode reduzir o déficit e ainda ver a dívida crescer, pois só um superávit a diminui em valor absoluto.

=== 3.2 Papéis da política fiscal

A política fiscal cumpre três funções: estabiliza a demanda agregada ao longo do ciclo; altera a distribuição da renda e da riqueza, com tributos progressivos e transferências; e muda a alocação de recursos entre setores, ao prover bens públicos (#emph[public goods]) e tributar atividades com custos sociais.

Quanto à estabilização, há divergência. Para os keynesianos, com recursos ociosos o gasto público eleva o produto e o emprego de forma relevante. Para os monetaristas, o efeito é temporário e a política monetária é mais indicada. Se a economia já opera no pleno emprego, o consenso é maior: o estímulo se converte sobretudo em inflação.

==== Estabilizadores automáticos e política discricionária

#definicao("estabilizadores automáticos")[
Mecanismos que atenuam o ciclo sem nova decisão do governo (#emph[automatic stabilizers]). Na recessão, a arrecadação de tributos sobre a renda diminui e o seguro-desemprego aumenta, o que sustenta a renda disponível. Na expansão ocorre o contrário.
]

A *política fiscal discricionária* (#emph[discretionary fiscal policy]) é o conjunto de medidas deliberadas, como uma nova lei que reduz alíquotas ou cria obras. A distinção tem uma consequência direta: o déficit *observado* mistura os dois efeitos. Ele aumenta na recessão mesmo que nada tenha sido decidido.

=== 3.3 A política está expansionista ou contracionista?

À primeira vista, bastaria olhar a mudança do resultado orçamentário: déficit maior, política expansionista. O problema é que a recessão também o aumenta. A solução é estimar o *resultado estrutural* ou ajustado pelo ciclo (#emph[structural or cyclically adjusted budget balance]), isto é, o que se obteria com a economia no pleno emprego e a mesma legislação.

- Déficit estrutural *aumentando*: política expansionista (#emph[expansionary]).
- Déficit estrutural *diminuindo*: política contracionista (#emph[contractionary]).

#exemplo("separando ciclo e decisão")[
O déficit da República de Marajoara passou de 2,0% para 4,5% do PIB. O ministério estima que a recessão responde por 3,1 pontos percentuais do novo déficit e que, no ano anterior, a parcela cíclica era zero.

O déficit estrutural foi de 2,0% para $"4,5" - "3,1" = "1,4%"$. Apesar do aumento do déficit observado, o governo apertou a política em 0,6 ponto percentual do PIB: a política discricionária foi *contracionista* em plena recessão.
]

O resultado estrutural também tem fragilidades. Ele depende do PIB potencial, que é estimado e revisto. Além disso, convém separar o resultado *primário* (#emph[primary balance]), que exclui os juros da dívida e mostra melhor a decisão corrente.

=== 3.4 Instrumentos e suas vantagens

O gasto público se divide em *transferências* (#emph[transfer payments]), como aposentadorias e auxílios; *gasto corrente* (#emph[current government spending]), como salários e saúde; e *gasto de capital* (#emph[capital expenditure]), como estradas e escolas. As transferências não entram diretamente no PIB, pois não remuneram produção; influenciam-no quando a renda recebida é gasta.

Do lado da receita, os *impostos diretos* (#emph[direct taxes]) incidem sobre renda, lucros e patrimônio; os *indiretos* (#emph[indirect taxes]), sobre bens e serviços.

#table(columns: (1.05fr, 1.6fr, 1.6fr), table.header([Instrumento], [Vantagens], [Desvantagens]),
[Impostos indiretos], [Mudam quase de imediato, com baixo custo; servem para desestimular consumo nocivo], [Tendem a ser regressivos; o anúncio antecipado desloca compras no tempo],
[Impostos diretos], [Permitem progressividade; arrecadação grande], [Levam meses para ser implantados; podem reduzir incentivo a trabalhar e investir],
[Transferências], [Chegam a quem gasta mais; atuam como estabilizador automático], [Difíceis de reduzir depois; exigem cadastro e ajuste administrativo],
[Gasto corrente], [Efeito direto sobre a demanda], [Contratações e salários são difíceis de reverter],
[Gasto de capital], [Amplia a capacidade produtiva de longo prazo], [Demora a ser planejado e executado; pode chegar tarde])

Um bom sistema tributário busca *simplicidade*, *eficiência* (interferir o mínimo nas decisões privadas), *justiça* (#emph[fairness]) e *suficiência* de arrecadação. A justiça tem duas dimensões: tratar de forma igual os iguais (equidade horizontal) e cobrar mais de quem pode mais (equidade vertical). As metas entram em conflito, já que alíquotas progressivas ajudam na equidade vertical e podem custar em eficiência.

=== 3.5 O multiplicador fiscal

Um gasto adicional do governo vira renda de alguém, que consome uma parte e gera nova renda. A soma dessa sequência é maior que o gasto inicial. Os impostos reduzem o que chega a cada rodada.

#proposicao("multiplicador fiscal")[
Seja $c$ a propensão marginal a consumir (#emph[marginal propensity to consume], MPC) a renda disponível e $t$ a alíquota de imposto sobre a renda. Então
$ "multiplicador" = 1 / (1 - c (1 - t)). $
De cada unidade de renda, a parcela $1 - t$ sobra após o imposto, e dela se consome a parcela $c$. A soma das rodadas, $1 + c(1-t) + [c(1-t)]^2 + dots$, dá a expressão acima.
]

O multiplicador (#emph[fiscal multiplier]) aumenta com a propensão a consumir e diminui com a alíquota. Na versão simples ele ignora importações, reação dos juros e limites de capacidade. Todos esses fatores reduzem o valor observado.

#exemplo("gasto maior ou imposto menor")[
Em um país, $c = "0,75"$ e $t = 20%$. O governo estuda gastar mais \$ 40 bilhões.

+ Parcela consumida de cada unidade de renda: $"0,75" times (1 - "0,20") = "0,60"$.
+ Multiplicador: $1 / (1 - "0,60") = "2,5"$.
+ Efeito total: $40 times "2,5" = 100$ bilhões.

*Corte de impostos de mesmo valor.* Se em vez disso as famílias pagarem \$ 40 bilhões a menos, a primeira rodada será só o que elas consomem: $"0,75" times 40 = 30$. O efeito total é $30 times "2,5" = 75$ bilhões. O gasto estimula mais porque ele inteiro vira demanda, enquanto parte do corte de impostos é poupada.

*Orçamento equilibrado.* Se os \$ 40 bilhões de gasto forem pagos com impostos de mesmo valor, a demanda inicial sobe 40 e cai 30. O saldo de 10, multiplicado por 2,5, eleva o produto em 25 bilhões.
]

O último resultado é o *multiplicador do orçamento equilibrado* (#emph[balanced budget multiplier]): gasto e imposto aumentados no mesmo valor ainda expandem a demanda, porque o contribuinte reduziria o consumo em menos do que o imposto pago.

#calculadora[
A conta $1 / (1 - "0,60")$ sai com `1 [-] 0.60 [=] [1/x]`. No cálculo em cadeia da BA II Plus (modo Chn), multiplique antes $"0,75" times "0,80"$ e guarde o resultado com `[STO] 1`, porque a máquina não respeita a precedência entre subtração e multiplicação.
]

#atencao[
A alíquota reduz o multiplicador *por dentro* da expressão: $c(1-t)$. Usar $1/(1-c)$ dá 4,0 no exemplo e superestima o efeito. Outro deslize é aplicar o multiplicador ao corte de imposto inteiro, sem descontar a parte poupada na primeira rodada.
]

=== 3.6 A dívida pública importa?

A razão dívida/PIB (#emph[debt-to-GDP ratio]) compara o estoque da dívida com a renda que a sustenta. A sua evolução depende de três forças: juros, crescimento e resultado primário. Se a taxa de juros real supera o crescimento real, a razão sobe mesmo com resultado primário zero. Se o crescimento é maior, o país pode ter pequenos déficits primários sem que a razão aumente.

#exemplo("a trajetória da razão dívida/PIB")[
A dívida é de 80% do PIB, a taxa real de juros é 4% ao ano e a economia cresce 1,5% em termos reais. Com resultado primário zero, em um ano a dívida cresce por 1,04 e o PIB por 1,015:
$ 80% times "1,04" / "1,015" = "81,97%". $
Para manter a razão em 80%, o governo precisaria de um superávit primário próximo de 2% do PIB.

Com juros de 1,5% e crescimento de 4%, a razão cairia sozinha para $80% times "1,015" / "1,04" = "78,08%"$.
]

#table(columns: (1fr, 1fr), table.header([Razões para não se preocupar tanto], [Razões para se preocupar]),
[Se a dívida está nas mãos de residentes, trata-se de uma transferência dentro do país], [Impostos futuros mais altos podem desestimular trabalho e investimento],
[Parte dela financiou investimento, que aumenta a capacidade de pagar], [Se o mercado perde a confiança, o banco central pode ser levado a financiar o governo, com inflação],
[Um déficit pode permitir reforma tributária que melhore a eficiência], [A dívida com estrangeiros exige transferir recursos reais para o exterior],
[Se vale a equivalência ricardiana, o setor privado poupa para compensar], [Em pleno emprego, o governo disputa poupança com as empresas, o efeito deslocamento],
[Com desemprego, o déficit usa recursos que estariam parados], [Resta menos espaço para reagir à próxima crise])

Dois conceitos dessa lista são cobrados com frequência.

- *Efeito deslocamento* (#emph[crowding-out]): o governo toma emprestado, os juros sobem e o investimento privado cai. O efeito é forte com a economia no pleno emprego e fraco com muita ociosidade.
- *Equivalência ricardiana* (#emph[Ricardian equivalence]): se as famílias percebem que o corte de impostos de hoje será pago com impostos maiores amanhã, poupam o valor recebido e a demanda não muda. A hipótese exige famílias previdentes, sem restrição de crédito e preocupadas com as gerações seguintes. Na prática, a compensação é parcial.

=== 3.7 Dificuldades de execução

Mesmo com o diagnóstico correto, a política fiscal pode falhar no tempo. São três defasagens:

+ *de reconhecimento* (#emph[recognition lag]): os dados chegam com atraso e são revistos;
+ *de decisão* (#emph[action lag]): projeto, votação e regulamentação;
+ *de efeito* (#emph[impact lag]): entre a medida em vigor e a resposta de famílias e empresas.

Somadas, elas podem fazer com que o estímulo desenhado na recessão só produza efeito na expansão seguinte, o que amplia o ciclo em lugar de suavizá-lo. A defasagem de decisão é, em geral, maior na política fiscal do que na monetária.

Há outros obstáculos:

- a reação do setor privado (poupar o corte de impostos) é difícil de prever;
- em uma economia aberta, parte do estímulo vaza para importações;
- com inflação e desemprego altos ao mesmo tempo, um só instrumento não resolve os dois;
- se a oferta de trabalho é o gargalo, o estímulo à demanda gera inflação;
- o endividamento pode elevar juros e provocar o efeito deslocamento;
- o governo pode ter dificuldade de reverter gastos criados como temporários.

#prova[
Os enunciados costumam pedir para classificar a política em três passos: separe o que é automático; veja se o resultado *estrutural* aumentou ou diminuiu; só então responda. Outra pegadinha é comparar o efeito de um gasto e o de um corte de impostos de mesmo valor: o do gasto é maior. Se o enunciado citar equivalência ricardiana completa, o efeito do corte de impostos é zero, mas o do gasto não é necessariamente nulo.
]

#mercado[
O regime fiscal da União, criado pela Lei Complementar 200/2023, limita o crescimento real da despesa primária a 70% do crescimento real da receita, dentro de um intervalo de 0,6% a 2,5% ao ano. Se a meta de resultado primário não é cumprida, a fração cai para 50%. Pela Lei Complementar 239/2026, a partir de 2027 o crescimento real não passa de 2% nos exercícios em que o governo tiver de limitar empenhos para cumprir a meta. É um exemplo de regra que tenta conciliar controle da dívida e estabilidade do gasto ao longo do ciclo. Não é assunto da prova.
]

#resumo[
- Política fiscal usa gasto e impostos; monetária usa juros, moeda e crédito.
- Déficit é fluxo, dívida é estoque.
- Estabilizadores automáticos agem sem nova lei; o resultado estrutural revela a decisão.
- Déficit estrutural maior significa política expansionista.
- Impostos indiretos mudam rapidamente; gasto de capital demora, mas amplia a capacidade.
- Multiplicador: $1 / (1 - c(1-t))$; gasto estimula mais que corte de impostos de mesmo valor.
- Orçamento equilibrado ainda expande a demanda.
- Juros reais acima do crescimento aumentam a razão dívida/PIB.
- Efeito deslocamento, equivalência ricardiana e defasagens reduzem a eficácia.
]

#questoes((
(q: [A propensão marginal a consumir é 0,80 e a alíquota do imposto sobre a renda é 25%. O multiplicador fiscal é mais próximo de:],
 a: [1,3.], b: [2,5.], c: [5,0.],
 r: "B", e: [$1/(1 - "0,80" times "0,75") = 1/"0,40" = "2,5"$. O valor 1,3 vem de usar $c times t = "0,20"$ no lugar de $c(1-t)$. O valor 5,0 ignora o imposto.]),
(q: [Em uma recessão, a arrecadação cai e o gasto com seguro-desemprego aumenta sem mudança na legislação. Esse movimento é um exemplo de:],
 a: [estabilizador automático.], b: [política fiscal discricionária.], c: [efeito deslocamento.],
 r: "A", e: [Não houve decisão nova: as regras existentes sustentaram a renda. Política discricionária (B) exige medida deliberada. Efeito deslocamento (C) é a queda do investimento privado causada por juros maiores.]),
(q: [O déficit observado passou de 3% para 5% do PIB, enquanto o déficit estrutural caiu de 3% para 2%. A política fiscal discricionária foi:],
 a: [expansionista, pois o déficit observado aumentou.],
 b: [neutra, pois os dois efeitos se compensam.],
 c: [contracionista, pois o déficit estrutural diminuiu.],
 r: "C", e: [O resultado estrutural remove o ciclo, e sua redução mostra aperto. A alternativa A toma como decisão o que foi efeito da recessão. A B não tem apoio: a mudança estrutural foi de um ponto percentual.]),
(q: [O governo aumenta o gasto em \$ 50 bilhões e os impostos em \$ 50 bilhões. Com propensão marginal a consumir de 0,60, a demanda agregada mais provavelmente:],
 a: [diminui.], b: [não muda.], c: [aumenta.],
 r: "C", e: [O gasto acrescenta 50 e o imposto retira apenas $"0,60" times 50 = 30$ do consumo; o saldo inicial é de $+20$. A alternativa B supõe que todo o imposto seria consumido. A alternativa A exigiria que o imposto reduzisse a demanda em mais do que ele próprio.]),
(q: [Se a equivalência ricardiana se verifica por completo, um corte de impostos financiado por dívida mais provavelmente:],
 a: [aumenta o consumo no valor do corte.],
 b: [eleva a poupança privada no valor do corte.],
 c: [eleva os juros reais e reduz o investimento.],
 r: "B", e: [As famílias antecipam os impostos futuros e guardam o que receberam. A alternativa A é o caso de famílias que ignoram a dívida. Em C, os juros não sobem, porque a poupança privada adicional financia o déficit.]),
(q: [Qual instrumento pode, em geral, ser alterado mais rapidamente?],
 a: [Gasto de capital.], b: [Impostos indiretos.], c: [Impostos sobre a renda.],
 r: "B", e: [Alíquotas sobre bens mudam quase de imediato. Obras exigem projeto e licitação (A). Mudanças no imposto de renda dependem de aviso prévio e de ajustes administrativos (C).]),
(q: [Uma dívida de 60% do PIB rende juros reais de 5%, e o PIB real cresce 2%. Com resultado primário zero, a razão dívida/PIB após um ano será mais próxima de:],
 a: [58,3%.], b: [61,8%.], c: [63,0%.],
 r: "B", e: [$60% times "1,05"/"1,02" = "61,8%"$. O valor 58,3% inverte a fração. O valor 63,0% esquece o crescimento do PIB no denominador.]),
(q: [O efeito deslocamento tende a ser mais forte quando a economia:],
 a: [está perto do pleno emprego.],
 b: [tem grande capacidade ociosa.],
 c: [está em recessão com juros no limite inferior.],
 r: "A", e: [Sem poupança e recursos ociosos, o governo disputa com as empresas e os juros sobem. Nas situações B e C, há recursos parados e os juros reagem pouco.]),
(q: [Um pacote de obras é aprovado um ano depois de a recessão ser identificada. Essa demora corresponde à defasagem de:],
 a: [decisão.], b: [reconhecimento.], c: [efeito.],
 r: "A", e: [O problema já era conhecido; faltava aprovar a medida. A defasagem de reconhecimento (B) vem antes, na leitura dos dados. A de efeito (C) começa depois que a medida entra em vigor.]),
))
