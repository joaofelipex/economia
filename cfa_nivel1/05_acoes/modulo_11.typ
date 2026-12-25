#import "../estilo.typ": *
== Módulo 11 --- Relatórios de análise de ações

#objetivos[
- Listar as partes de um relatório completo e explicar a função de cada uma.
- Ligar tese, estimativa de valor, preço-alvo e recomendação de forma coerente.
- Comparar os relatórios de corretoras e bancos com os de gestoras, em público, incentivos e conclusões.
- Explicar por que dois analistas com o mesmo modelo chegam a valores diferentes, separando receita, lucratividade, investimento e financiamento.
- Ler um relatório de terceiros de forma crítica.
]

=== 11.1 O que é um relatório de análise

Os quatro módulos anteriores produziram ingredientes: múltiplos, modelo, leitura do setor e da empresa. O relatório de análise (#emph[equity research report]) reúne esses ingredientes em um argumento que outra pessoa possa verificar e usar para decidir. Um bom relatório responde a três perguntas: quanto vale a ação, por que o mercado pensa diferente e o que faria o analista mudar de ideia.

O formato varia conforme a ocasião:

#table(columns: (1fr, 1.7fr, auto),
  table.header([Tipo], [Conteúdo], [Extensão]),
  [Início de cobertura (#emph[initiation])], [Descrição completa da empresa e do setor, tese, projeções, avaliação e riscos], [Longa],
  [Atualização (#emph[update])], [Resultado trimestral ou fato novo, o que mudou nas estimativas e na recomendação], [Curta a média],
  [Nota rápida (#emph[flash note])], [Reação imediata a uma notícia], [Uma ou duas páginas],
  [Setorial ou temático (#emph[industry or thematic report])], [Comparação de várias empresas ou efeito de uma tendência], [Longa],
)

=== 11.2 Elementos de um relatório completo

#table(columns: (1fr, 1.7fr, 1.2fr),
  table.header([Parte], [O que deve trazer], [Falha frequente]),
  [Resumo de capa], [Recomendação, preço atual, preço-alvo, horizonte, dados de mercado, tese em poucas frases, principais números], [A tese só aparece na página dez],
  [Tese de investimento (#emph[investment thesis])], [Os dois ou três motivos pelos quais valor e preço diferem], [Descrever qualidades da empresa sem ligá-las ao preço],
  [Descrição do negócio], [Produtos, clientes, segmentos, geografia, estratégia, administração], [Copiar o texto institucional],
  [Setor e concorrência], [Tamanho, crescimento, estrutura, posição da empresa], [Lista de forças sem conclusão],
  [Análise financeira], [História, qualidade do lucro, retorno, giro, dívida], [Tabelas sem interpretação],
  [Projeções], [Premissas explícitas, três demonstrações, comparação com o consenso], [Não dizer de onde veio cada premissa],
  [Avaliação], [Método, insumos, sensibilidade, múltiplos implícitos], [Um único número, sem faixa],
  [Governança e sustentabilidade], [Direitos dos acionistas, conselho, remuneração, fatores ambientais e sociais relevantes para o valor], [Tratar como anexo sem efeito na avaliação],
  [Riscos], [Fatores específicos que podem invalidar a tese, com probabilidade e impacto estimados], [Riscos genéricos, válidos para qualquer empresa],
  [Divulgações (#emph[disclosures])], [Conflitos de interesse, posições detidas, significado das recomendações], [Texto ilegível ou incompleto],
)

O relatório deve distinguir *fato* de *opinião*. "A receita cresceu 12% no último ano" é fato; "a receita crescerá 12% no próximo" é opinião e pede justificativa. A distinção é também exigência dos padrões profissionais do CFA Institute, assunto da apostila de Ética. Fontes devem ser citadas, e as limitações do modelo, declaradas.

=== 11.3 Recomendação e preço-alvo

#definicao("preço-alvo (price target) e recomendação (recommendation)")[
O *preço-alvo* é a estimativa do preço da ação em uma data futura, em geral daqui a doze meses. A *recomendação* resume a decisão sugerida: comprar, manter ou vender, em termos absolutos ou em relação a um índice ou setor.
]

O preço-alvo não é o mesmo que o valor intrínseco de hoje. Se o valor de hoje está certo e o preço converge para ele, daqui a um ano a ação deve valer mais, porque o capital rende, e menos, porque pagou dividendos:
$ "Preço-alvo"_1 = V_0 times (1 + r_e) - D_1 $
em que $r_e$ é o retorno exigido pelo acionista e $D_1$, o dividendo pago no fim do período.

O retorno total esperado, com o preço atual $P_0$, é
$ "retorno esperado" = ("Preço-alvo"_1 + D_1) / P_0 - 1 $
e deve ser comparado com o retorno exigido, e não com zero.

#exemplo("do valor intrínseco à recomendação")[
Um analista estima valor intrínseco de \$ 14,00, retorno exigido de 11% e dividendo de \$ 0,54 daqui a um ano. A ação custa \$ 12,00.

*Preço-alvo:* $14 times "1,11" - "0,54" = "15,00"$.

*Verificação por múltiplo:* o EPS que será projetado naquela data é \$ 1,25. O preço-alvo implica $15 / "1,25" = 12$ vezes o lucro projetado, em linha com os pares.

*Retorno total esperado:* $(15 + "0,54") / 12 - 1 = "29,5%"$. Supera com folga os 11% exigidos e sustenta uma recomendação de compra.

*Assimetria:* nos cenários extremos, a ação valeria \$ 18,00 ou \$ 9,00. O ganho potencial de \$ 6 é o dobro da perda potencial de \$ 3.

Se a ação subisse para \$ 14,50 sem mudança nos fundamentos, o retorno esperado cairia para 7,2%, menos que o exigido. A empresa continuaria boa, e a ação deixaria de ser compra. Recomendação trata de preço, não de admiração.
]

==== Escalas absolutas e relativas

Em uma escala *absoluta*, "comprar" significa retorno esperado acima de um limite, por exemplo 15%. Em uma escala *relativa*, "acima da média" (#emph[outperform] ou #emph[overweight]) significa superar um índice ou o setor. Uma ação pode ter recomendação relativa favorável e retorno esperado negativo, se o índice de referência deve cair mais. Por isso o leitor deve consultar a definição na página de divulgações.

==== Catalisadores

Identificar um preço errado não basta; é útil saber o que levará o mercado a corrigi-lo. Os *catalisadores* (#emph[catalysts]) são eventos com data razoavelmente previsível: lançamento de produto, decisão regulatória, vencimento de dívida, venda de um ativo, troca de administração. Uma ação barata sem catalisador pode continuar barata por anos, situação apelidada de armadilha de valor (#emph[value trap]).

=== 11.4 Sell-side e buy-side

A análise *sell-side* é produzida por corretoras e bancos de investimento e distribuída a clientes. A análise *buy-side* é produzida dentro de gestoras, fundos de pensão e seguradoras, para decidir sobre as próprias carteiras.

#table(columns: (auto, 1.3fr, 1.3fr),
  table.header([Aspecto], [Sell-side], [Buy-side]),
  [Público], [Muitos clientes institucionais e individuais], [Gestor e comitê de investimentos da própria casa],
  [Divulgação], [Pública ou para clientes; segue normas específicas], [Interna e confidencial],
  [Cobertura], [Poucas empresas de um setor, em profundidade e de forma contínua], [Mais empresas, conforme a necessidade da carteira],
  [Produto], [Relatório formal, modelo, preço-alvo, atualizações frequentes], [Nota curta, tamanho sugerido da posição, preço de entrada e de saída],
  [Remuneração do serviço], [Corretagem, pagamento por pesquisa, relacionamento com clientes], [Desempenho dos investimentos],
  [Referência], [Consenso, índice ou setor], [Objetivo, restrições e risco da carteira],
  [Conflitos típicos], [Negócios do banco com a empresa analisada; acesso à administração], [Ancoragem em posições já detidas; pressão por resultado de curto prazo],
)

As conclusões diferem mesmo quando a análise é igualmente boa. O sell-side diz se a ação é atraente em geral; o buy-side pergunta se ela melhora *esta* carteira. Uma ação com bom retorno esperado pode ser recusada por aumentar a concentração em um setor, por falta de liquidez para o tamanho do fundo ou por restrição do mandato. Além disso, o gestor pode manter uma ação que o sell-side rebaixou, se seu horizonte é de cinco anos e não de doze meses.

No sell-side, recomendações de venda são muito menos frequentes que as de compra: nas ações do S&P 500, elas têm sido cerca de 5% do total, segundo levantamentos da FactSet. As explicações incluem o interesse em manter relações com as empresas cobertas, o fato de muitos clientes não venderem a descoberto e a tendência de abandonar a cobertura de ações de que não se gosta. As normas tentam conter os conflitos: separação entre pesquisa e banco de investimento, remuneração não vinculada a operações, períodos de silêncio e, nos Estados Unidos, certificação de que o relatório reflete a opinião pessoal do analista. Na União Europeia, regras em vigor desde 2018 separaram o pagamento de pesquisa e de corretagem; reformas posteriores voltaram a permitir, sob condições, o pagamento conjunto.

O sell-side presta serviços que vão além da recomendação: conhecimento setorial, modelos prontos, acesso a empresas e o *consenso* de estimativas, que mostra o que está embutido no preço. O investidor experiente usa o relatório como fonte de dados e de argumentos e forma o próprio juízo.

#mercado[No Brasil, a atividade de analista de valores mobiliários é regulada pela Resolução CVM 20, que exige credenciamento e trata de conflitos de interesse. As recomendações costumam aparecer como "compra", "neutro" e "venda". Esses detalhes não caem na prova.]

=== 11.5 Por que o mesmo modelo dá valores diferentes

Dois analistas podem usar o mesmo método, a mesma planilha e os mesmos dados históricos e chegar a recomendações opostas. A divergência está nas premissas, que cabem em quatro grupos:

#table(columns: (auto, 1.5fr, 1.5fr),
  table.header([Grupo], [Premissas em disputa], [Efeito sobre o valor, mantido o resto]),
  [Receita], [Crescimento, participação, preço, duração da expansão], [Maior crescimento eleva o valor se o ROIC supera o custo de capital],
  [Lucratividade], [Margem, alavancagem operacional, repasse de custos, imposto], [Cada ponto de margem age sobre toda a receita futura],
  [Investimento], [Capital de giro, capex, vida útil, aquisições], [Mais capital por unidade de receita reduz o caixa livre],
  [Financiamento], [Estrutura de capital, custo da dívida, beta, prêmio de risco, emissões e recompras], [Afeta o WACC, os juros, a dívida líquida e o número de ações],
)

#exemplo("decompondo a divergência entre dois analistas")[
A Rota Norte Logística (fictícia) tem receita de \$ 500 milhões, alíquota de 25%, dívida líquida de \$ 100 milhões e 50 milhões de ações, cotadas a \$ 8,50. Os dois analistas usam o mesmo modelo de crescimento constante, em que $m$ é a margem EBIT e $k$ é o capital adicional por unidade de receita adicional:

$ "EV" = (500 times (1 + g) times m times (1 - t) - 500 times g times k) / ("WACC" - g) $

#table(columns: (1.6fr, auto, auto),
  align: (left + horizon, right + horizon, right + horizon),
  table.header([Premissa], [Analista A], [Analista B]),
  [Crescimento $g$], [4%], [3%],
  [Margem EBIT $m$], [12%], [11%],
  [Capital por receita $k$], [0,8], [1,0],
  [WACC], [9,0%], [9,5%],
)

*Analista A:*
$ "FCFF"_1 = 500 times ("1,04" times "0,12" times "0,75" - "0,04" times "0,8") = 500 times "0,0616" = "30,80" $
$"EV" = "30,80" / "0,05" = "616,0"$. Por ação: $(616 - 100) / 50 = "10,32"$.

*Analista B:*
$ "FCFF"_1 = 500 times ("1,03" times "0,11" times "0,75" - "0,03" times "1,0") = 500 times "0,054975" = "27,49" $
$"EV" = "27,49" / "0,065" = "422,9"$. Por ação: $("422,9" - 100) / 50 = "6,46"$.

Com a ação a \$ 8,50, A recomenda compra (valor 21% acima do preço) e B recomenda venda (24% abaixo). Nenhuma premissa isolada parece exagerada.
]

A *ponte de valor* troca uma premissa por vez, partindo de A até chegar a B. Ela transforma a discussão "10,32 ou 6,46?" em quatro discussões menores e verificáveis.

#fig("05_acoes/figuras/ponte_analistas", [Decomposição da diferença entre os dois analistas da Rota Norte, em \$ por ação. Cada barra laranja mostra o efeito de trocar uma premissa de A pela de B, mantidas as trocas anteriores.])

A margem é o item mais importante, com \$ 1,29, e vem seguida da intensidade de capital, com \$ 1,00. É nesses dois pontos que a pesquisa adicional rende mais. A ordem das trocas altera um pouco o tamanho de cada barra, porque as premissas interagem, mas não altera o total.

#atencao[Premissas dentro de um mesmo modelo precisam ser compatíveis entre si. Supor crescimento alto com investimento baixo, ou margem crescente em um setor de forte rivalidade, gera valores altos sem uma história econômica que os sustente. O leitor deve procurar essas combinações antes de discutir casas decimais.]

=== 11.6 Consenso, revisões e surpresas

O *consenso* (#emph[consensus estimate]) é a média ou a mediana das estimativas dos analistas. Sua *dispersão* mede a incerteza. Como o preço já reflete as expectativas, o que move a ação é a diferença entre o fato e o esperado, a surpresa:
$ "surpresa" = ("EPS divulgado" - "EPS do consenso") / "EPS do consenso" $
Um EPS de \$ 0,66 contra consenso de \$ 0,60 é surpresa positiva de 10%, ainda que o lucro tenha caído em relação ao ano anterior. Isso explica por que ações sobem com notícias ruins e caem com notícias boas.

Ter projeções diferentes do consenso só cria oportunidade se o analista souber *por que* difere e tiver melhor argumento. Um relatório útil mostra lado a lado suas estimativas e as do consenso e aponta a premissa responsável pela diferença. Sem ela, o analista pode estar apenas usando um dado mais antigo.

=== 11.7 Leitura crítica de um relatório

Antes de usar um relatório de terceiros, vale percorrer estas perguntas:

- *Quem escreveu e quem paga?* Verifique conflitos declarados e o significado das categorias de recomendação.
- *A tese cabe em duas frases?* Se não cabe, provavelmente não está clara.
- *O que mudou?* Um preço-alvo elevado sem mudança de estimativas pode apenas ter seguido a alta da ação.
- *As premissas são compatíveis?* Compare crescimento, margem e investimento com a história e com os pares.
- *Quanto vem do valor terminal?* E que múltiplo ele implica?
- *Os riscos são específicos?* Eles têm efeito estimado no valor?
- *O que está ausente?* Diluição, aluguéis, litígios, partes relacionadas.

#exemplo("um parágrafo de relatório, antes e depois")[
*Versão fraca:* "A Rota Norte é líder regional, tem excelente administração e cresce rapidamente. Recomendamos compra, com preço-alvo de \$ 10,50. Riscos: economia, câmbio e concorrência."

*Versão melhor:* "Estimamos valor de \$ 10,32 por ação, 21% acima do preço. O mercado parece projetar margem EBIT de 11%; projetamos 12%, porque o novo centro de distribuição reduz em 6% o custo por entrega a partir do segundo semestre. Se a economia não se confirmar e a margem ficar em 11%, o valor cai para \$ 8,76, próximo do preço atual. O principal catalisador é o resultado do terceiro trimestre."

A segunda versão tem uma premissa identificada, uma causa, um valor alternativo se a premissa falhar e uma data para conferir. Pode estar errada, mas será possível saber que errou.
]

#prova[O assunto cai em questões conceituais: que parte do relatório está faltando, a quem se destina cada tipo de análise, por que a estimativa de um analista é maior do que a de outro. Neste último caso, procure a premissa que difere e aplique a direção: mais investimento reduz o valor, WACC maior reduz o valor, margem maior eleva o valor.]

#resumo[
- O relatório transforma análise em argumento verificável: tese, valor, riscos e divulgações.
- Fato e opinião devem ser distinguidos, e premissas devem ter origem explícita.
- Preço-alvo é valor em data futura: $V_0 (1 + r_e) - D_1$.
- O retorno esperado inclui dividendos e se compara com o retorno exigido.
- Recomendação relativa favorável pode coexistir com retorno esperado negativo.
- Sell-side escreve para muitos clientes; buy-side decide sobre a própria carteira.
- Divergências nascem de receita, lucratividade, investimento e financiamento.
- A ponte de valor isola a contribuição de cada premissa.
- O preço reage à surpresa em relação ao consenso, e não ao nível do lucro.
]

#questoes((
(q: [Um relatório de análise buy-side é mais provavelmente destinado:], a: [ao público em geral, como divulgação obrigatória.], b: [aos clientes da corretora que deseja gerar negócios.], c: [ao gestor de carteira da própria instituição.], r: "C", e: [O buy-side apoia decisões internas de investimento, e o documento costuma ser confidencial. A alternativa B descreve o sell-side. A alternativa A não corresponde a nenhum dos dois; divulgação obrigatória é dever das companhias abertas.]),
(q: [Uma ação custa \$ 40,00, o preço-alvo para doze meses é \$ 46,00 e o dividendo esperado no período é \$ 1,20. O retorno total esperado é mais próximo de:], a: [12,0%.], b: [15,0%.], c: [18,0%.], r: "C", e: [$(46 + "1,20") / 40 - 1 = "18,0%"$. A alternativa A subtrai o dividendo em vez de somá-lo. A alternativa B considera somente a variação do preço.]),
(q: [O valor intrínseco estimado hoje é \$ 25,00, o retorno exigido é 10% e o dividendo de \$ 1,00 será pago em um ano. O preço-alvo de doze meses coerente com essas estimativas é mais próximo de:], a: [\$ 24,00.], b: [\$ 26,50.], c: [\$ 27,50.], r: "B", e: [$25 times "1,10" - 1 = "26,50"$. A alternativa A retira o dividendo e esquece a capitalização. A alternativa C capitaliza, mas esquece que o dividendo pago reduz o valor da ação.]),
(q: [Na seção de riscos de um relatório completo, o conteúdo mais adequado é:], a: [fatores específicos que podem invalidar a tese e seu efeito estimado no valor.], b: [uma lista padronizada de riscos comuns a todas as ações.], c: [a volatilidade histórica da ação, que resume os riscos.], r: "A", e: [O leitor precisa saber o que faria a tese falhar e quanto isso custaria. Uma lista padronizada não ajuda a decidir sobre esta empresa. A volatilidade passada é um dado, mas não identifica causas nem trata do futuro.]),
(q: [Dois analistas usam o mesmo modelo de FCFF, com receitas, margens e WACC iguais. O primeiro obtém valor maior. A explicação mais provável é que ele projete:], a: [menor necessidade de capital de giro.], b: [vida útil menor dos equipamentos, com reposição mais frequente.], c: [maior dívida líquida na data da avaliação.], r: "A", e: [Com lucros iguais, o caixa livre é maior para quem projeta menos reinvestimento. A reposição mais frequente da alternativa B aumenta os investimentos e reduz o valor. A dívida líquida maior da alternativa C reduz o valor da ação.]),
(q: [O predomínio de recomendações favoráveis em relatórios sell-side é mais bem explicado:], a: [pela proibição legal de recomendações de venda.], b: [pelo interesse em preservar relações com as empresas cobertas e com clientes que só compram.], c: [pelo uso exclusivo de múltiplos, que superestimam o valor.], r: "B", e: [Os incentivos comerciais e o tipo de cliente ajudam a explicar o viés. Não existe proibição de recomendar venda. Múltiplos podem errar nos dois sentidos, e o sell-side também usa DCF.]),
(q: [Um analista espera que uma ação renda 4% e que o índice do setor caia 2%. Em um sistema relativo de recomendações, a classificação mais coerente é:], a: [acima da média do setor.], b: [neutra, porque o retorno é baixo.], c: [abaixo da média, porque o retorno é inferior ao custo de capital.], r: "A", e: [No sistema relativo compara-se a ação com a referência: 4% contra −2%. As alternativas B e C aplicam critérios absolutos, que pertencem a outro tipo de escala.]),
(q: [Dois analistas projetam FCFF de \$ 30 milhões para o próximo ano, crescimento perpétuo de 3%, dívida líquida de \$ 100 milhões e 20 milhões de ações. Um usa WACC de 8% e o outro, de 9%. A diferença entre os valores por ação é mais próxima de:], a: [\$ 2,08.], b: [\$ 5,00.], c: [\$ 20,00.], r: "B", e: [EV de $30 / "0,05" = 600$ e $30 / "0,06" = 500$; por ação, 25 e 20; diferença de \$ 5,00. A alternativa A ignora o crescimento ($30 / "0,08"$ contra $30 / "0,09"$). A alternativa C é o valor do segundo analista, e não a diferença.]),
(q: [Em comparação com uma nota de atualização trimestral, um relatório de início de cobertura mais provavelmente contém:], a: [apenas a comparação do lucro divulgado com o consenso.], b: [uma recomendação sem preço-alvo.], c: [uma descrição extensa do negócio e do setor.], r: "C", e: [O início de cobertura apresenta a empresa a quem não a conhece e fundamenta toda a tese. A comparação com o consenso é típica das atualizações. Não há motivo para o relatório mais completo omitir o preço-alvo.]),
))
