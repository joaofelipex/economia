#import "../estilo.typ": *
== Módulo 9 --- Análise setorial e competitiva

#objetivos[
- Organizar uma análise setorial em etapas, da definição do mercado às implicações para a projeção.
- Comparar as formas de agrupar empresas: por produto, por sensibilidade ao ciclo e por métodos estatísticos.
- Medir tamanho, crescimento, rentabilidade, concentração e participação de mercado.
- Avaliar a estrutura do setor com as cinco forças de Porter.
- Mapear influências externas com o quadro PESTLE e traduzi-las em premissas.
]

=== 9.1 Para que serve e como se faz

Nenhuma empresa cresce ou lucra no vácuo. Parte do desempenho vem de escolhas próprias; outra parte vem do setor, que define quanto a demanda cresce, com que facilidade entram concorrentes e quem fica com o valor criado. Separar essas partes evita dois erros comuns: atribuir à administração o mérito de um bom momento do setor e projetar para uma empresa margens que o setor inteiro nunca sustentou.

A análise setorial (#emph[industry analysis]) estuda as características comuns às empresas de um setor. A análise competitiva (#emph[competitive analysis]) estuda como elas disputam clientes e lucros. O trabalho segue uma sequência:

+ *Definir o setor.* Que produtos, clientes e regiões entram? Uma definição estreita demais esconde concorrentes; uma ampla demais mistura negócios sem relação.
+ *Medir.* Tamanho, crescimento, rentabilidade, participações e concentração, com alguns anos de história.
+ *Explicar a estrutura.* Por que a rentabilidade é a que se observa? Aqui entram as cinco forças.
+ *Mapear influências externas.* O que, fora do setor, pode mudar o quadro? Aqui entra o PESTLE.
+ *Concluir.* Que crescimento, margem, investimento e risco são plausíveis para o setor, e quem está mais bem posicionado?

A análise só tem utilidade se chegar à última etapa. Uma lista de forças sem consequência para as premissas do modelo é descrição, não análise. Ela serve também para formar grupos de pares, comparar oportunidades entre setores, decidir sobrepesos setoriais em uma carteira e avaliar risco de crédito.

=== 9.2 Como classificar empresas

==== Três critérios de agrupamento

#table(columns: (auto, 1.3fr, 1fr, 1.2fr),
  table.header([Critério], [Como agrupa], [Vantagem], [Limitação]),
  [Produto ou serviço], [Atividade principal, em geral pela receita], [Intuitivo e estável; base dos sistemas comerciais], [Empresas diversificadas; tamanhos e estratégias diferentes no mesmo grupo],
  [Sensibilidade ao ciclo], [Resposta das vendas e do lucro ao PIB], [Útil para alocação ao longo do ciclo], [A sensibilidade é uma escala contínua, e o corte é arbitrário],
  [Similaridade estatística], [Correlação histórica dos retornos], [Não depende de opinião sobre a atividade], [Grupos sem lógica econômica; relações passadas podem não persistir],
)

*Sensibilidade ao ciclo.* Uma empresa *cíclica* (#emph[cyclical]) tem lucros que oscilam mais do que a economia, porque vende bens caros ou adiáveis ou porque tem custos fixos altos: automóveis, siderurgia, construção, turismo. Uma empresa *defensiva* (#emph[defensive] ou #emph[noncyclical]) vende itens cuja demanda pouco muda na recessão: alimentos básicos, remédios, água e energia reguladas. Fala-se ainda em empresas *de crescimento* (#emph[growth]), cuja demanda própria é forte o bastante para superar os efeitos do ciclo. Defensiva não significa imune: a palavra descreve sensibilidade menor.

*Similaridade estatística.* Técnicas de agrupamento reúnem empresas cujos retornos andaram juntos. O resultado pode juntar uma mineradora e um banco do mesmo país, porque ambos responderam à mesma moeda. Além disso, o método pode separar empresas parecidas por acaso da amostra.

==== Sistemas comerciais e governamentais

Os dois sistemas comerciais mais usados em ações são hierárquicos, com quatro níveis, e colocam cada empresa em um único grupo no nível mais fino, com base principalmente na origem da receita.

#table(columns: (auto, 1fr, 1fr),
  table.header([Característica], [GICS], [ICB]),
  [Mantido por], [MSCI e S&P Dow Jones Indices], [FTSE Russell],
  [Nível 1 (mais amplo)], [#emph[Sector] (11)], [#emph[Industry] (11)],
  [Nível 2], [#emph[Industry group] (25)], [#emph[Supersector] (20)],
  [Nível 3], [#emph[Industry] (74)], [#emph[Sector] (45)],
  [Nível 4 (mais fino)], [#emph[Sub-industry] (163)], [#emph[Subsector] (173)],
  [Critério principal], [Atividade principal, sobretudo pela receita; lucro e percepção do mercado também contam], [Atividade que gera a maior parte da receita],
)

As contagens são as publicadas pelos mantenedores e mudam de tempos em tempos: em novembro de 2026 foi anunciada uma revisão do GICS para 2028. O essencial é a lógica da hierarquia, não a memorização dos números.

#atencao[A palavra #emph[industry] é o nível mais *amplo* no ICB e o *terceiro* nível no GICS; com #emph[sector] ocorre o inverso. Em português, "setor" costuma traduzir os dois termos. Leia sempre de qual sistema se trata.]

Governos mantêm sistemas próprios para estatística econômica, como a ISIC das Nações Unidas, a NACE da União Europeia e o NAICS da América do Norte. Eles classificam estabelecimentos ou atividades, incluem empresas fechadas, órgãos públicos e entidades sem fins lucrativos e são atualizados com menor frequência. Para montar grupos de pares de empresas abertas, os sistemas comerciais são mais práticos; para medir o tamanho de um mercado que inclui firmas fechadas, os governamentais ajudam mais.

*Limites de qualquer classificação.* Empresas com vários segmentos recebem um único rótulo; novos modelos de negócio demoram a ganhar categoria própria; mudanças no sistema quebram séries históricas; e o mesmo rótulo não garante crescimento, risco ou modelo de receita semelhantes. A classificação é o começo do grupo de pares, e não o fim.

#mercado[A B3 publica sua própria classificação, em três níveis: setor econômico, subsetor e segmento. O IBGE adota a CNAE, derivada da ISIC. Ao comparar uma companhia brasileira com pares estrangeiros, confira em que sistema cada fonte está. Isso não cai na prova.]

=== 9.3 Tamanho e crescimento do setor

==== Medir o tamanho

O tamanho costuma ser medido pelas vendas anuais, em valor ou em volume. Três cuidados: definir se as vendas são ao fabricante ou ao consumidor final, para não contar a mesma mercadoria duas vezes; fixar a região; e distinguir o mercado atual do *mercado total endereçável* (#emph[total addressable market], TAM), que supõe que todos os clientes possíveis comprem. O TAM indica o teto, não a previsão.

==== Medir e decompor o crescimento

A taxa composta anual (#emph[compound annual growth rate], CAGR) resume a história:
$ "CAGR" = ("vendas finais" / "vendas iniciais")^(1/n) - 1 $
Para projetar, é preciso saber de onde veio o crescimento: volume ou preço. Volume vem de novos clientes ou de uso maior por cliente. Preço vem de inflação, melhoria de produto ou poder de mercado. Crescimento por inflação de custos repassada não tem o mesmo valor que crescimento por adoção de um produto novo.

#exemplo("crescimento de um setor e deslocamento de participações")[
O setor fictício de purificadores de água vendeu \$ 40,0 bilhões há cinco anos e \$ 58,8 bilhões no último ano. O volume cresceu 3% ao ano.

*CAGR:* $("58,8" / "40,0")^(1/5) - 1 = "8,0%"$. *Preço médio:* $"1,08" / "1,03" - 1 = "4,9%"$ ao ano. Mais da metade do crescimento é preço.

#table(columns: (1.2fr, auto, auto, auto, auto),
  align: (left + horizon, right + horizon, right + horizon, right + horizon, right + horizon),
  table.header([Empresa], [Vendas, início], [Vendas, fim], [Fatia, início], [Fatia, fim]),
  [Alfa], [16,0], [20,6], [40%], [35%],
  [Beta], [12,0], [17,6], [30%], [30%],
  [Gama], [8,0], [14,7], [20%], [25%],
  [Outras (5 iguais)], [4,0], [5,9], [10%], [10%],
)

A Alfa cresceu 5,2% ao ano e poderia comemorar, mas perdeu cinco pontos de participação porque o setor cresceu 8%. O ganho da Gama, de \$ 6,7 bilhões, separa-se em duas partes:

*Efeito do setor* (fatia inicial constante): $"20%" times ("58,8" - "40,0") = "3,76"$.

*Efeito da participação:* $("25%" - "20%") times "58,8" = "2,94"$.

Quase metade do avanço da Gama veio de tomar mercado. A projeção precisa perguntar por quanto tempo isso continua e como a Alfa vai reagir.
]

==== Ciclo de vida do setor

O modelo de ciclo de vida (#emph[industry life-cycle model]) descreve fases típicas e ajuda a julgar que crescimento e margem fazem sentido.

#fig("05_acoes/figuras/ciclo_vida", [Forma estilizada do ciclo de vida de um setor: vendas e lucro agregado ao longo das cinco fases. As escalas são ilustrativas.])

#table(columns: (auto, 1fr, 1.2fr, 1fr),
  table.header([Fase], [Demanda], [Concorrência e preços], [Lucro e caixa]),
  [Embrionária (#emph[embryonic])], [Pequena, crescimento lento], [Preços altos, pouca escala, produto incerto], [Prejuízo e consumo de caixa],
  [Crescimento (#emph[growth])], [Acelera com novos clientes], [Preços caem com a escala; rivalidade ainda baixa], [Lucro sobe; caixa ainda investido],
  [Consolidação (#emph[shakeout])], [Desacelera], [Excesso de capacidade, guerra de preços, falências], [Margens comprimidas],
  [Maturidade (#emph[mature])], [Acompanha a economia], [Poucos líderes, fidelidade, custos em foco], [Lucro estável; caixa distribuído],
  [Declínio (#emph[decline])], [Cai], [Saídas, fusões, preço sob pressão], [Depende da saída ordenada de capacidade],
)

O modelo é um guia, não uma lei. Mudança tecnológica pode encurtar fases, pular etapas ou rejuvenescer um setor maduro, e nem toda empresa segue a trajetória do seu setor.

=== 9.4 Rentabilidade do setor

Crescimento não garante lucro. A história tem muitos setores que cresceram muito e destruíram valor, porque a entrada de capital foi maior ainda. A rentabilidade é mais bem medida pelo retorno sobre o capital investido, comparado ao custo de capital:

$ "ROIC" = "NOPAT" / "capital investido" = underbrace("NOPAT" / "receita", "margem") times underbrace("receita" / "capital investido", "giro") $

A decomposição evita comparações injustas. Um supermercado com margem de 3% e giro de 5 tem ROIC de 15%, igual ao de uma empresa de infraestrutura com margem de 30% e giro de 0,5. Convém examinar o nível, a tendência, a estabilidade ao longo do ciclo e a *dispersão* entre empresas. Dispersão grande sugere que a posição competitiva importa mais do que pertencer ao setor.

#exemplo("quem fica com o lucro na cadeia")[
Uma cadeia de valor fictícia de cápsulas de café tem três elos, todos com custo de capital de 9%. O lucro econômico (#emph[economic profit]) é o capital investido vezes a diferença entre ROIC e custo de capital.

#table(columns: (1.3fr, auto, auto, 1.5fr),
  align: (left + horizon, right + horizon, right + horizon, right + horizon),
  table.header([Elo], [Capital (\$ mi)], [ROIC], [Lucro econômico (\$ mi)]),
  [Produtores de insumos], [2.000], [8%], [$"2.000" times ("8%" - "9%") = -20$],
  [Fabricantes de marca], [1.500], [16%], [$"1.500" times ("16%" - "9%") = 105$],
  [Varejistas], [1.000], [10%], [$"1.000" times ("10%" - "9%") = 10$],
)

Os produtores empregam mais capital e ficam com retorno abaixo do exigido. O valor é capturado pelo elo que tem marca e patentes. A pergunta seguinte é o que protege esse elo, e é dela que tratam as cinco forças.
]

=== 9.5 Participação e concentração

A participação de mercado (#emph[market share]) é a fatia da empresa nas vendas do setor. O nível indica escala; a tendência indica se a proposta da empresa está vencendo. Participações estáveis costumam acompanhar barreiras à entrada, custos de troca altos e produtos que mudam devagar. Participações voláteis aparecem onde há inovação frequente e clientes que trocam com facilidade.

Dois índices medem concentração. A razão de concentração $"CR"_k$ soma as fatias das $k$ maiores. O índice Herfindahl-Hirschman (HHI) soma os quadrados de todas:
$ "HHI" = sum_(i=1)^n s_i^2 $
com $s_i$ em pontos percentuais. Vai de quase zero a 10.000, valor do monopólio. Seu inverso, $"10.000" / "HHI"$, é o número de empresas de tamanho igual que produziria a mesma concentração.

#exemplo("concentração dos purificadores")[
Com as participações finais do exemplo anterior (35, 30, 25 e cinco empresas de 2 cada):

$"CR"_3 = 35 + 30 + 25 = "90%"$.
$ "HHI" = 35^2 + 30^2 + 25^2 + 5 times 2^2 = "1.225" + 900 + 625 + 20 = "2.770" $

No início, com 40, 30, 20 e cinco de 2, o HHI era $"1.600" + 900 + 400 + 20 = "2.920"$. O $"CR"_3$ não mudou, mas o HHI caiu, porque as líderes ficaram mais parecidas entre si. O número equivalente é $"10.000" / "2.770" = "3,6"$ empresas.
]

As autoridades antitruste usam o HHI como triagem: os guias de fusões dos Estados Unidos publicados em 2023 tratam mercados acima de 1.800 pontos como altamente concentrados. O corte já mudou mais de uma vez (era 2.500 na versão de 2010), de modo que convém memorizar a conta, e não o limite. Concentração alta costuma favorecer a disciplina de preços, mas não a garante. Duas empresas com produto idêntico, custo fixo alto e capacidade ociosa podem travar uma guerra de preços; e um setor fragmentado pode ser lucrativo se cada empresa atender a um nicho.

=== 9.6 As cinco forças de Porter

Michael Porter propôs que a rentabilidade de longo prazo de um setor depende de cinco forças. Quanto mais intensas, maior a parcela do valor que escapa das empresas estabelecidas para clientes, fornecedores ou concorrentes.

#fig("05_acoes/figuras/cinco_forcas", [As cinco forças que limitam a rentabilidade de um setor. Forças intensas reduzem a margem ou elevam o capital necessário.], largura: 78%)

#table(columns: (1fr, 1.6fr, 1.2fr),
  table.header([Força], [Fica mais intensa quando], [Onde aparece no modelo]),
  [Ameaça de novos entrantes (#emph[threat of new entrants])], [Há pouca escala mínima, pouco capital, produto sem marca, acesso fácil à distribuição e nenhuma licença exigida], [Queda gradual de margem e de participação],
  [Ameaça de substitutos (#emph[threat of substitutes])], [Outro tipo de produto resolve o mesmo problema com melhor relação entre preço e desempenho], [Teto para preço; volume em queda],
  [Poder dos clientes (#emph[bargaining power of customers])], [Compram muito, são poucos, trocam sem custo ou podem produzir o item], [Descontos, prazos maiores de recebimento],
  [Poder dos fornecedores (#emph[bargaining power of suppliers])], [São poucos, o insumo é essencial e não há alternativa], [Custo maior, prazos menores de pagamento],
  [Rivalidade (#emph[rivalry among existing competitors])], [Concorrentes numerosos ou equilibrados, crescimento lento, custo fixo alto, produto padronizado, barreiras à saída], [Preço, propaganda e investimento defensivo],
)

*Barreiras à entrada* (#emph[barriers to entry]) protegem as empresas instaladas; *barreiras à saída* (#emph[barriers to exit]) as aprisionam. Ativos especializados, contratos longos e custos de demissão mantêm em operação quem dá prejuízo, o que prolonga o excesso de capacidade. A melhor combinação para quem já está dentro é entrada difícil e saída fácil.

Convém não confundir barreira à entrada com alta participação de mercado. A liderança não impede a entrada de ninguém; o que impede é a causa da liderança, quando ela é difícil de copiar.

#atencao[Substituto não é concorrente direto. Uma companhia aérea rival é rivalidade; o trem de alta velocidade e a videoconferência são substitutos. Quem define o setor de forma muito estreita costuma descobrir os substitutos tarde demais.]

=== 9.7 Influências externas: PESTLE

O quadro PESTLE organiza fatores que estão fora do controle das empresas e podem mudar a demanda, os custos ou a própria estrutura competitiva.

#table(columns: (auto, 1.5fr, 1.5fr),
  table.header([Dimensão], [O que observar], [Exemplo de efeito]),
  [#strong[P]olítica (#emph[political])], [Tarifas, subsídios, sanções, estabilidade, prioridades de governo], [Tarifa de importação protege produtores locais e encarece insumos],
  [#strong[E]conômica (#emph[economic])], [PIB, juros, inflação, câmbio, crédito, emprego], [Juro alto adia a compra de imóveis e automóveis],
  [#strong[S]ocial (#emph[social])], [Demografia, hábitos, educação, valores], [Envelhecimento eleva a demanda por serviços de saúde],
  [#strong[T]ecnológica (#emph[technological])], [Inovação de produto, automação, canais digitais], [Transmissão pela internet substitui a locação de filmes],
  [#strong[L]egal (#emph[legal])], [Regulação, concorrência, trabalho, propriedade intelectual], [Fim de patente abre o mercado aos genéricos],
  [Ambiental (#emph[#strong[e]nvironmental])], [Clima, água, resíduos, precificação de carbono], [Custo de emissão muda a ordem de custos entre usinas],
)

As categorias se sobrepõem: uma lei de emissões é ambiental, legal e política ao mesmo tempo. A classificação importa menos do que três perguntas: quão provável é a mudança, quem ganha e quem perde com ela, e em que linha do modelo ela aparece. O PESTLE e as cinco forças também conversam. Uma nova licença obrigatória (legal) eleva a barreira à entrada; uma tecnologia nova pode criar um substituto.

=== 9.8 Do diagnóstico às premissas

#exemplo("academias de baixo custo")[
Um analista avalia o setor fictício de academias de baixo custo em um país de renda média.

#table(columns: (auto, 1.7fr, auto),
  table.header([Força], [Evidência], [Intensidade]),
  [Entrantes], [Equipamento pode ser alugado; não há licença especial; bons pontos comerciais são escassos], [Alta],
  [Substitutos], [Aplicativos de treino em casa, corrida ao ar livre], [Média],
  [Clientes], [Milhares de alunos sem poder individual, mas com cancelamento mensal sem multa], [Média],
  [Fornecedores], [Vários fabricantes de equipamento; proprietários de imóveis bem localizados têm poder], [Média],
  [Rivalidade], [Três redes em expansão, aluguel fixo, serviço parecido], [Alta],
)

*PESTLE:* renda em alta e preocupação com a saúde favorecem a demanda (econômica e social); juro elevado encarece a abertura de unidades (econômica).

*Conclusão para o modelo:* o número de alunos do setor pode crescer 9% ao ano por alguns anos, porque a penetração ainda é baixa. O preço, porém, deve ficar abaixo da inflação, já que a entrada é fácil e o serviço é parecido. O aluguel fixo torna o lucro sensível à ocupação. A premissa coerente é receita em expansão com margem estável ou cadente, e ROIC que converge para o custo de capital ao longo do período. Projetar crescimento de 9% *com* margem crescente exigiria uma vantagem específica da empresa, assunto do próximo módulo.
]

#prova[A banca descreve um setor em poucas linhas e pede a força mais relevante, a fase do ciclo de vida ou a consequência sobre margens. Identifique primeiro o fato econômico (capacidade ociosa, custo de troca, licença) e só depois o nome da força. Em contas de participação, compare o crescimento da empresa com o do setor.]

#resumo[
- A análise setorial define, mede, explica, examina o ambiente e conclui com premissas.
- Empresas podem ser agrupadas por produto, por sensibilidade ao ciclo ou por correlação estatística.
- GICS e ICB têm quatro níveis e usam principalmente a receita; os nomes dos níveis se invertem.
- Crescimento deve ser separado em volume e preço, e em efeito do setor e da participação.
- O ciclo de vida vai da fase embrionária ao declínio; a consolidação traz guerra de preços.
- Rentabilidade se mede pelo ROIC contra o custo de capital, e não pelo crescimento.
- HHI e $"CR"_k$ medem concentração; concentração não garante preço disciplinado.
- As cinco forças explicam por que setores têm rentabilidades diferentes.
- PESTLE organiza choques externos, que devem terminar em uma linha do modelo.
]

#questoes((
(q: [Um mercado tem quatro empresas, com participações de 40%, 30%, 20% e 10%. O HHI é mais próximo de:], a: [2.900.], b: [3.000.], c: [10.000.], r: "B", e: [$"1.600" + 900 + 400 + 100 = "3.000"$. A alternativa A ignora a empresa menor. A alternativa C eleva ao quadrado a soma das participações ($100^2$), que é o valor do monopólio, em vez de somar os quadrados.]),
(q: [As vendas de um setor passaram de \$ 1.000 milhões para \$ 1.400 milhões, enquanto as da empresa Ômega passaram de \$ 120 milhões para \$ 150 milhões. A variação das vendas da Ômega atribuível à mudança de participação, em \$ milhões, é mais próxima de:], a: [−18.], b: [+30.], c: [+48.], r: "A", e: [Com a fatia inicial de 12%, as vendas seriam $"0,12" times "1.400" = 168$. As vendas reais foram 150, logo o efeito da participação é $150 - 168 = -18$. A alternativa B é a variação total. A alternativa C é o efeito do crescimento do setor ($"0,12" times 400$).]),
(q: [Em relação aos sistemas comerciais de classificação, a afirmação mais correta é que o termo #emph[industry]:], a: [designa o nível mais fino nos dois sistemas.], b: [designa o nível mais amplo no GICS.], c: [designa o nível mais amplo no ICB.], r: "C", e: [No ICB a hierarquia começa em #emph[industry]\; no GICS ela começa em #emph[sector], e #emph[industry] é o terceiro nível. Os níveis mais finos se chamam #emph[sub-industry] e #emph[subsector], o que descarta a alternativa A.]),
(q: [A principal desvantagem de agrupar empresas pela correlação histórica dos retornos é que o método:], a: [pode formar grupos sem relação econômica entre as empresas.], b: [depende do julgamento sobre a atividade principal de cada empresa.], c: [exige que todas as empresas divulguem receita por segmento.], r: "A", e: [Correlações podem surgir por acaso ou por um fator comum, como a moeda, e não persistir. As alternativas B e C descrevem dificuldades da classificação por produto, que usa atividade e receita por segmento; o método estatístico só precisa dos retornos.]),
(q: [Um setor tem crescimento baixo, custos fixos altos, produto padronizado e fábricas sem uso alternativo. A consequência mais provável é:], a: [ameaça elevada de novos entrantes.], b: [forte poder de preço das empresas instaladas.], c: [rivalidade intensa entre os concorrentes.], r: "C", e: [Custo fixo alto incentiva a encher a fábrica com desconto, o produto padronizado concentra a disputa no preço e os ativos especializados impedem a saída. A alternativa A é improvável, pois o setor cresce pouco e exige capital. A alternativa B contradiz a padronização e a capacidade ociosa.]),
(q: [Para uma companhia aérea que opera voos curtos de negócios, a videoconferência representa mais adequadamente:], a: [um novo entrante.], b: [um substituto.], c: [um concorrente estabelecido.], r: "B", e: [A videoconferência atende à mesma necessidade, reunir pessoas, por outro tipo de produto. Um entrante ofereceria transporte aéreo sem ter operado antes, e um concorrente estabelecido já o oferece.]),
(q: [No quadro PESTLE, a queda da taxa de natalidade que reduz a demanda futura por fraldas é classificada mais adequadamente como influência:], a: [social.], b: [econômica.], c: [ambiental.], r: "A", e: [Demografia pertence à dimensão social. A dimensão econômica trata de renda, juros, inflação e câmbio; a ambiental, de clima, recursos naturais e resíduos.]),
(q: [Depois de anos de expansão, um setor vê a demanda desacelerar enquanto novas fábricas entram em operação; os preços caem e empresas menores fecham. A fase do ciclo de vida é mais provavelmente:], a: [crescimento.], b: [consolidação.], c: [declínio.], r: "B", e: [Desaceleração com excesso de capacidade e saída dos mais fracos caracteriza o #emph[shakeout]. No crescimento, a demanda acelera e a rivalidade é menor. No declínio, a demanda diminui de forma persistente, e não apenas cresce mais devagar.]),
(q: [Entre as empresas a seguir, a que mais provavelmente seria classificada como defensiva é:], a: [uma fabricante de máquinas agrícolas.], b: [uma rede de hotéis de lazer.], c: [uma distribuidora de água com tarifa regulada.], r: "C", e: [O consumo de água varia pouco com a renda, e a tarifa regulada estabiliza a receita. Máquinas agrícolas são bens de capital, com compra adiável. Viagens de lazer são gasto discricionário e recuam nas recessões.]),
))
