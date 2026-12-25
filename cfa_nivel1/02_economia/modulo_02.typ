#import "../estilo.typ": *
#show math.equation.where(block: false): set math.frac(style: "horizontal")
== Módulo 2 --- Ciclos econômicos
#objetivos[
- Descrever as quatro fases do ciclo econômico pelo comportamento do nível, do crescimento e do hiato do produto.
- Explicar o ciclo de crédito e por que ele amplia as oscilações da atividade.
- Associar cada fase ao que ocorre com emprego, estoques, investimento, consumo, imóveis e comércio exterior.
- Classificar indicadores em antecedentes, coincidentes e defasados, e interpretar leituras em conjunto.
]

=== 2.1 O que é um ciclo econômico

Ao longo das décadas, o produto de uma economia cresce porque aumentam a força de trabalho, o capital e a produtividade. Em torno dessa trajetória, a atividade oscila. O *ciclo econômico* (#emph[business cycle]) é essa sequência de altas e baixas que atinge muitos setores ao mesmo tempo, se repete e não tem duração fixa. Três palavras da definição merecem cuidado: é *generalizado*, pois uma queda restrita a um setor não é recessão; é *recorrente*; e não é *periódico*, pois um ciclo pode durar dois ou dez anos.

A comparação básica se faz entre o produto efetivo e o *produto potencial* (#emph[potential output]), aquele compatível com o uso normal dos recursos e com inflação estável. A diferença entre os dois é o *hiato do produto* (#emph[output gap]).

#definicao("hiato do produto")[
$ "Hiato" = ("PIB efetivo" - "PIB potencial") / "PIB potencial". $
Hiato positivo indica economia acima do uso normal da capacidade, com pressão inflacionária. Hiato negativo indica capacidade ociosa. O PIB potencial não é observado: é uma estimativa, sujeita a revisões importantes.
]

Há três formas de definir o ciclo, e elas datam os pontos de virada de maneira diferente.

#table(columns: (1.1fr, 1.6fr, 1.7fr), table.header([Conceito], [O que se observa], [Consequência]),
[Ciclo clássico (#emph[classical cycle])], [Nível da atividade], [Contração só quando o PIB cai; em economias que crescem muito, as contrações são raras e curtas],
[Ciclo de crescimento (#emph[growth cycle])], [Desvio em relação à tendência], [Fases de duração mais parecida; depende da estimativa da tendência],
[Ciclo da taxa de crescimento (#emph[growth rate cycle])], [Taxa de variação da atividade], [Viradas aparecem mais cedo; não exige estimar a tendência])

Quando a taxa de crescimento começa a diminuir, a atividade ainda sobe. Por isso o pico do ciclo da taxa de crescimento vem antes do pico do ciclo clássico.

=== 2.2 As quatro fases

#fig("02_economia/figuras/ciclo", [Fases do ciclo de crescimento. A linha inferior mostra o hiato: ele é negativo e diminui na recuperação, é positivo e aumenta na expansão, é positivo e diminui na desaceleração, e é negativo e aumenta na contração.])

*Recuperação* (#emph[recovery]). Parte do ponto mais baixo, o vale (#emph[trough]). A atividade volta a crescer, mas continua abaixo do potencial. As empresas usam a capacidade ociosa e horas extras antes de contratar, e o desemprego ainda pode estar alto. Consumidores retomam a compra de bens duráveis e de imóveis. A inflação permanece moderada.

*Expansão* (#emph[expansion]). O hiato se torna positivo. As empresas contratam, investem em capacidade nova e obtêm crédito com facilidade. O desemprego cai, os lucros crescem e a inflação sobe aos poucos. No fim da fase, a economia pode mostrar sinais de superaquecimento.

*Desaceleração* (#emph[slowdown]). O crescimento perde força depois do ponto em que o hiato é máximo. As empresas ainda contratam, porém em ritmo menor, e o desemprego cai mais devagar. A inflação costuma continuar subindo, porque salários e preços respondem com atraso. A política monetária tende a estar restritiva.

*Contração* (#emph[contraction]). A atividade cai abaixo do potencial. Horas trabalhadas são cortadas primeiro, depois vagas temporárias e, por fim, empregos permanentes. Projetos de investimento são cancelados, a confiança piora e a inflação cede com defasagem.

#table(columns: (1.15fr, 1fr, 1fr, 1.1fr, 1.1fr), table.header([Variável], [Recuperação], [Expansão], [Desaceleração], [Contração]),
[Hiato do produto], [Negativo, fechando], [Positivo, abrindo], [Positivo, fechando], [Negativo, abrindo],
[Emprego], [Demissões cessam; horas extras], [Contratações], [Contratações mais lentas], [Cortes de horas e de vagas],
[Consumo], [Duráveis e imóveis reagem], [Forte e amplo], [Perde ritmo], [Cai, sobretudo duráveis],
[Investimento], [Equipamentos leves], [Capacidade nova], [Encomendas diminuem], [Cancelamentos],
[Inflação], [Moderada], [Começa a subir], [Alta, ainda subindo], [Recua com atraso])

Na linguagem corrente, *recessão* (#emph[recession]) é a contração do ciclo clássico: o período entre um pico (#emph[peak]) e um vale. A regra dos dois trimestres seguidos de queda do PIB é uma simplificação. O comitê que data os ciclos dos Estados Unidos, no NBER, examina a profundidade, a difusão e a duração da queda em vários indicadores mensais. Uma contração especialmente longa e severa é chamada de depressão (#emph[depression]).

#prova[
Muitas questões descrevem um quadro e pedem a fase. Procure dois sinais: o *nível* do hiato (positivo ou negativo) e a sua *direção*. "Inflação acelerando e crescimento perdendo ritmo" descreve desaceleração, e não expansão. "Crescimento positivo com desemprego ainda alto" descreve recuperação.
]

=== 2.3 Ciclos de crédito

#definicao("ciclo de crédito")[
Oscilação na disponibilidade e no preço do crédito ao setor privado (#emph[credit cycle]). Na fase de alta, os bancos afrouxam as exigências, os prazos se alongam e os spreads diminuem. Na fase de baixa, o crédito é racionado e encarece.
]

O crédito e o valor dos ativos se alimentam mutuamente. Quando os imóveis sobem, a garantia vale mais, o banco empresta mais, a compra financiada eleva de novo o preço dos imóveis. Na reversão, a garantia encolhe, o crédito seca e as vendas forçadas derrubam os preços. Essa engrenagem produz algumas regularidades:

- ciclos de crédito tendem a ser mais longos, mais amplos e mais abruptos que os ciclos econômicos;
- eles não estão sempre sincronizados com o ciclo da atividade, mas, quando a contração coincide com uma crise de crédito, a recessão costuma ser mais funda e a retomada mais lenta;
- a bolha imobiliária e a expansão excessiva do endividamento costumam anteceder crises bancárias.

Para o investidor, o ciclo de crédito ajuda a prever tanto a atividade quanto a inadimplência. Para o governo, justifica a *política macroprudencial* (#emph[macroprudential policy]): exigências de capital e limites de endividamento que endurecem no auge e aliviam na baixa.

=== 2.4 Estoques, investimento e uso dos recursos

Algumas variáveis oscilam muito mais do que o PIB porque dependem da *variação* esperada das vendas. Estoques e investimento são os melhores exemplos.

==== Estoques

A razão entre estoques e vendas (#emph[inventory-sales ratio]) dá informação sobre a fase:

- no fim da expansão as vendas perdem força antes que a produção seja reduzida, os estoques se acumulam sem intenção e a razão *sobe*;
- na contração, as empresas produzem menos do que vendem para eliminar o excesso, e a produção cai mais do que as vendas;
- no início da recuperação as vendas crescem antes da produção, os estoques ficam baixos e a razão *cai*. A recomposição impulsiona a retomada.

#exemplo("por que a produção oscila mais do que a venda")[
Uma fabricante de geladeiras vende 100 unidades por mês e mantém 150 em estoque, razão de 1,5. As vendas caem para 90, e o estoque sobe para 156 antes que a empresa perceba. A razão passa a $156 / 90 = "1,73"$.

Para voltar a 1,5 com vendas de 90, o estoque desejado é $"1,5" times 90 = 135$, ou seja, 21 unidades a menos. Se o ajuste for feito em um mês, a produção será $90 - 21 = 69$.

A venda caiu 10%, e a produção, de 100 para 69, caiu 31%. Quando os estoques se normalizarem, a produção voltará a 90 mesmo que as vendas não melhorem. É assim que o fim do ajuste de estoques, sozinho, ajuda a encerrar uma recessão.
]

==== Investimento

O gasto de capital (#emph[capital spending]) segue etapas. Na contração, as encomendas caem rapidamente, em especial de itens com entrega curta e cancelamento fácil, como equipamentos de informática. No começo da recuperação, a capacidade ainda está ociosa, e as empresas compram o que aumenta a eficiência, sem ampliar a planta. No fim da expansão, com a capacidade próxima do limite, vêm os projetos grandes: fábricas, armazéns, infraestrutura. Por isso as *encomendas* antecipam o ciclo, enquanto a *construção* de plantas aparece tarde.

==== Trabalho

As empresas relutam em contratar e em demitir, porque os dois movimentos custam caro. O primeiro ajuste se dá nas horas trabalhadas; o segundo, no número de empregados. Durante a contração, muitas mantêm mais funcionários do que precisam (#emph[labor hoarding]), e a produtividade medida cai. Na recuperação, a produção cresce com o mesmo quadro, e a produtividade sobe.

A taxa de desemprego (#emph[unemployment rate]) é a razão entre desempregados e força de trabalho. Só conta como desempregado quem está sem trabalho e o procura. Quem desistiu de procurar, o trabalhador desalentado (#emph[discouraged worker]), sai da força de trabalho.

#exemplo("quando o desemprego cai pelo motivo errado")[
Um país tem força de trabalho de 62,00 milhões e 4,65 milhões de desempregados: taxa de $"4,65" / "62,00" = "7,5%"$. Depois de meses de procura, 1,20 milhão de pessoas desiste. Restam 3,45 milhões de desempregados em uma força de trabalho de 60,80 milhões, e a taxa cai para $"3,45" / "60,80" = "5,7%"$ sem que uma vaga tenha sido criada.

No sentido inverso, quando a economia melhora, os desalentados voltam a procurar emprego e a taxa pode subir no início da recuperação. As duas distorções, somadas à demora em contratar, fazem do desemprego um indicador defasado.
]

=== 2.5 Consumo, imóveis e comércio exterior

*Consumo.* É o maior componente do PIB na maior parte das economias. Bens duráveis (carros, eletrodomésticos) são adiáveis e oscilam bastante; serviços e não duráveis, bem menos. Importa a renda disponível, mas também a expectativa sobre a renda: quem teme perder o emprego poupa mais. O aumento da taxa de poupança pode sinalizar pessimismo e, ao mesmo tempo, formar a reserva que sustentará a recuperação.

*Imóveis.* O setor é pequeno em proporção do PIB, mas é tão volátil que pesa nos movimentos da atividade. As vendas dependem da taxa do financiamento, da relação entre preço e renda e da formação de novas famílias. Juros baixos na recessão ajudam o setor a sair na frente. No fim da expansão, preços altos em relação à renda e juros maiores fazem dele um dos primeiros a cair. Licenças de construção, por essa razão, são um indicador antecedente.

*Comércio exterior.* As importações acompanham o ciclo *interno*: renda maior, mais compras de fora. As exportações acompanham o ciclo dos *parceiros*. Na expansão doméstica, portanto, o saldo comercial tende a piorar, e na contração, a melhorar. A taxa de câmbio também importa: a apreciação da moeda nacional encarece as exportações e barateia as importações, embora o efeito leve mais tempo do que o da renda.

#atencao[
O saldo comercial que melhora em uma recessão não é, por si só, sinal de força. Em geral resulta da queda das importações.
]

=== 2.6 Indicadores do ciclo

#definicao("indicadores antecedentes, coincidentes e defasados")[
*Antecedentes* (#emph[leading indicators]) mudam de direção antes da economia e servem para prever. *Coincidentes* (#emph[coincident indicators]) mudam junto e servem para identificar a fase atual. *Defasados* (#emph[lagging indicators]) mudam depois e servem para confirmar.
]

#table(columns: (1.45fr, 0.85fr, 2.1fr), table.header([Indicador], [Tipo], [Por que se comporta assim]),
[Horas semanais médias na indústria], [Antecedente], [Horas são ajustadas antes de contratar ou demitir],
[Pedidos iniciais de seguro-desemprego], [Antecedente (inverso)], [Capta as demissões no começo; sobem antes da queda],
[Novas encomendas de bens de consumo e de capital], [Antecedente], [Vêm antes da produção],
[Licenças de construção de moradias], [Antecedente], [Vêm antes da obra],
[Índice de ações], [Antecedente], [Desconta lucros futuros],
[Inclinação da curva de juros (longa menos básica)], [Antecedente], [Expressa a expectativa de juros; inversão costuma anteceder recessão],
[Expectativas do consumidor], [Antecedente], [Guiam as compras adiáveis],
[Emprego não agrícola], [Coincidente], [Acompanha a produção corrente],
[Produção industrial], [Coincidente], [É parte da própria atividade],
[Renda pessoal sem transferências], [Coincidente], [Reflete salários do momento],
[Vendas da indústria e do comércio], [Coincidente], [Medem a atividade corrente],
[Duração média do desemprego], [Defasado (inverso)], [Empresas esperam certeza para contratar],
[Razão entre estoques e vendas], [Defasado], [Estoques se acumulam quando a venda já caiu],
[Custo unitário do trabalho], [Defasado], [Salários demoram a ajustar-se],
[Taxa básica cobrada pelos bancos (#emph[prime rate])], [Defasado], [Segue a política monetária],
[Crédito ao consumidor sobre a renda], [Defasado], [Famílias evitam dívida até a renda se firmar],
[Crédito comercial e industrial em aberto], [Defasado], [Empresas em dificuldade ainda recorrem a empréstimos no início da queda],
[Inflação de serviços], [Defasado], [Preços de serviços são rígidos])

A classificação da tabela segue a prática norte-americana, na qual a prova se baseia. Repare que emprego e desemprego têm papéis diferentes: a *folha de pagamento* é coincidente, a *duração do desemprego* é defasada e os *pedidos de seguro-desemprego* são antecedentes.

Um índice composto (#emph[composite indicator]) reúne vários componentes para reduzir os sinais falsos. O *índice de difusão* (#emph[diffusion index]) conta quantos componentes estão subindo, com peso de meio para os estáveis.

#exemplo("lendo um índice de difusão")[
De dez componentes de um índice antecedente, sete subiram, um ficou estável e dois caíram. O índice de difusão é $(7 + "0,5" times 1)/10 = 75%$. No mês anterior tinha sido 45%.

A alta está espalhada, o que dá mais confiança do que o mesmo ganho médio concentrado em um único componente. Se o índice composto subisse e o de difusão caísse, a melhora estaria apoiada em poucas séries.
]

Além das estatísticas oficiais, analistas usam pesquisas com empresas e consumidores, índices de gerentes de compras (#emph[purchasing managers' index], PMI, em que leituras acima de 50 indicam expansão) e a estimativa em tempo real (#emph[nowcasting]), que combina dados frequentes para prever o PIB do trimestre corrente antes da divulgação. A grande vantagem é a rapidez; a desvantagem é o ruído.

#prova[
Classifique o indicador pela *lógica*, não pela memória pura. Pergunte: esta variável é decidida antes da produção, durante ou depois? Outra cobrança comum apresenta sinais mistos: se só os antecedentes viraram para baixo, a conclusão prudente é desaceleração à frente, e não recessão em curso. Para afirmar que ela começou, é preciso que os coincidentes também caiam.
]

=== 2.7 Teorias e uso pelo investidor

As escolas de pensamento divergem sobre a causa das oscilações e, por consequência, sobre o que o governo deve fazer. Para os neoclássicos, choques são corrigidos por preços e salários flexíveis. Para os keynesianos, salários resistem à queda, a demanda pode ficar deprimida por muito tempo e cabe estímulo. Para os monetaristas, a origem está no crescimento instável da moeda, e a melhor política é a previsível. Na teoria dos ciclos reais, a oscilação é a resposta eficiente a choques de tecnologia, e a intervenção atrapalha. As teorias de inspiração austríaca culpam juros artificialmente baixos, que geram investimento errado. Para a prova, basta reconhecer a ideia central de cada uma.

Quanto aos mercados, ações cíclicas, crédito de baixa qualidade e commodities costumam ir melhor na recuperação e no início da expansão; títulos públicos longos e setores defensivos, na desaceleração e na contração. É uma tendência média, já que os preços se movem conforme as expectativas mudam.

#mercado[
No Brasil, o CODACE, comitê ligado ao IBRE/FGV, data os ciclos. Sua cronologia aponta uma recessão iniciada no segundo trimestre de 2014 e encerrada no quarto trimestre de 2016. O IBC-Br, do Banco Central, e as sondagens da FGV são usados para acompanhar o trimestre corrente. Nada disso é cobrado na prova.
]

#resumo[
- O ciclo econômico é generalizado e recorrente, mas não tem duração fixa.
- As fases se identificam pelo sinal e pela direção do hiato: recuperação, expansão, desaceleração, contração.
- A inflação responde com atraso: sobe ainda na desaceleração e cede depois do início da contração.
- Ciclos de crédito são mais longos e intensos; crises de crédito agravam a recessão.
- Estoques e investimento oscilam mais que o PIB. A razão entre estoques e vendas sobe perto do pico e cai no início da retomada.
- Empresas ajustam horas antes de vagas; o desemprego é defasado e sofre com a saída dos desalentados.
- Importações seguem a renda interna; exportações, a renda externa.
- Antecedentes preveem, coincidentes situam, defasados confirmam.
]

#questoes((
(q: [O PIB cresce, o hiato do produto é positivo e vem diminuindo, a inflação ainda sobe e as contratações perdem ritmo. A economia está mais provavelmente em:],
 a: [recuperação.], b: [expansão.], c: [desaceleração.],
 r: "C", e: [Hiato positivo em queda, com inflação subindo, caracteriza a desaceleração. Na recuperação o hiato seria negativo. Na expansão, ele seria positivo e crescente, com contratações em alta.]),
(q: [Qual dos indicadores a seguir é classificado como coincidente?],
 a: [Produção industrial.], b: [Licenças de construção residencial.], c: [Duração média do desemprego.],
 r: "A", e: [A produção industrial faz parte da atividade corrente. As licenças antecedem a obra (antecedente), e a duração do desemprego só melhora depois que as empresas têm segurança para contratar (defasado).]),
(q: [No fim da expansão, logo antes da contração, a razão entre estoques e vendas mais provavelmente:],
 a: [cai, porque as empresas liquidam estoques.],
 b: [sobe, porque as vendas enfraquecem antes do corte de produção.],
 c: [fica estável, porque produção e vendas caem juntas.],
 r: "B", e: [A produção reage com atraso, e o excesso vira estoque involuntário. A liquidação da alternativa A ocorre depois, na contração. A C ignora a defasagem entre a venda e a decisão de produzir.]),
(q: [Em comparação com os ciclos econômicos, os ciclos de crédito tendem a ser:],
 a: [mais longos e mais intensos.],
 b: [mais curtos e mais intensos.],
 c: [mais longos e mais suaves.],
 r: "A", e: [O reforço mútuo entre crédito e preço das garantias alonga a alta e torna a reversão abrupta. As outras alternativas erram a duração (B) ou a intensidade (C).]),
(q: [A força de trabalho é de 50 milhões, com 4 milhões de desempregados. Se 1 milhão de desempregados deixar de procurar emprego, a taxa de desemprego passará a ser mais próxima de:],
 a: [6,0%.], b: [6,1%.], c: [8,0%.],
 r: "B", e: [Restam 3 milhões em 49 milhões: $3/49 = "6,1%"$. O valor 6,0% mantém o denominador em 50. O valor 8,0% é a taxa inicial, como se os desalentados continuassem contando.]),
(q: [Em uma economia em forte expansão enquanto seus parceiros comerciais estão estagnados, o saldo comercial mais provavelmente:],
 a: [melhora, pois a produção interna aumenta.],
 b: [não muda, pois o câmbio neutraliza a diferença de renda.],
 c: [piora, pois as importações crescem mais do que as exportações.],
 r: "C", e: [As importações dependem da renda interna, em alta, e as exportações da renda externa, parada. A alternativa A confunde produção com exportação. A B supõe um ajuste cambial imediato e completo, que não se observa.]),
(q: [Um analista vê queda nas novas encomendas e no índice de ações, mas emprego e produção industrial seguem em alta. A conclusão mais adequada é que:],
 a: [a economia já está em recessão.],
 b: [a economia cresce agora, com risco de desaceleração à frente.],
 c: [a recessão terminou e a recuperação começou.],
 r: "B", e: [Os antecedentes viraram para baixo e os coincidentes ainda sobem. Afirmar recessão (A) exigiria queda dos coincidentes. A alternativa C exigiria o quadro oposto: antecedentes em alta e coincidentes fracos.]),
(q: [Qual ajuste uma empresa mais provavelmente faz primeiro quando a demanda começa a cair?],
 a: [Reduz as horas trabalhadas.],
 b: [Demite empregados permanentes.],
 c: [Fecha parte da capacidade instalada.],
 r: "A", e: [Horas são o ajuste mais barato e reversível, razão pela qual são indicador antecedente. Demissões têm custo de rescisão e de recontratação, e fechar capacidade só se justifica quando a queda parece duradoura.]),
(q: [Em relação ao pico do ciclo clássico, o pico do ciclo da taxa de crescimento ocorre em geral:],
 a: [no mesmo momento.], b: [depois.], c: [antes.],
 r: "C", e: [A taxa de crescimento começa a diminuir enquanto o nível ainda sobe; o pico do nível só ocorre quando a taxa chega a zero. As alternativas A e B confundem taxa com nível.]),
))
