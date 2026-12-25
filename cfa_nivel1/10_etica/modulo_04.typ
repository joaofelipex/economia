#import "../estilo.typ": *
== Módulo 4 --- Padrão II: integridade dos mercados de capitais

#objetivos[
- Aplicar os testes de relevância e de publicidade a uma informação.
- Explicar por que a teoria do mosaico permite conclusões que a empresa não divulgou.
- Dizer o que fazer ao receber uma informação que não pode ser usada.
- Descrever os elementos de uma barreira de informação dentro da firma.
- Diferenciar manipulação por informação e manipulação por transação.
- Separar uma estratégia de negociação legítima de uma prática que engana o mercado.
]

O Padrão I olha para o profissional; o Padrão II olha para o lugar onde ele trabalha. Um mercado só cumpre seu papel, o de formar preços e dirigir a poupança a bons projetos, quando quem compra e quem vende acredita que o jogo é limpo. Duas condutas destroem essa crença: negociar sabendo o que os outros não podem saber e fabricar preços ou volumes que não refletem interesse verdadeiro. O padrão tem um subpadrão para cada uma.

=== 4.1 Padrão II(A): o que é proibido

#definicao("informação relevante não pública (material nonpublic information, MNPI)")[
Informação que, ao mesmo tempo, #strong[mexeria no preço] do ativo ou interessaria a um investidor razoável antes de decidir e #strong[ainda não foi disseminada] ao mercado em geral. As duas condições precisam estar presentes.
]

Quem possui uma informação desse tipo não pode #strong[agir] com base nela nem #strong[levar outros a agir]. A proibição é mais larga do que parece:

- Vale para compra e para venda, e também para derivativos, cotas de fundos e outros instrumentos ligados ao ativo.
- Vale para a recomendação e para a dica a um amigo, ainda que o informante não ganhe nada.
- Vale seja qual for a origem: conversa ouvida por acaso, documento recebido por engano, contato comercial ou parente.
- Vale mesmo que a operação dê prejuízo. A violação está em agir, e não em lucrar.
- Vale, por prudência, para quem já pensava em negociar: depois de receber a informação, não há como demonstrar que ela não pesou na decisão.

=== 4.2 Os dois testes

==== Relevância

Uma informação é #strong[relevante] (#emph[material]) quando sua divulgação provavelmente afetaria o preço ou quando um investidor razoável gostaria de conhecê-la antes de decidir. Entre os exemplos comuns estão resultados, fusões e aquisições, troca de administradores, perda de um grande cliente, aprovação ou rejeição de um produto por autoridade, emissão ou recompra de títulos, falência, litígio importante, mudança de auditor, revisão de nota de crédito, dados econômicos oficiais e grandes ordens ainda não executadas.

Quatro aspectos ajudam a decidir os casos menos óbvios:

#table(columns: (1.1fr, 1.8fr, 1.8fr),
  table.header([Aspecto], [Tende a ser relevante], [Tende a não ser relevante]),
  [Especificidade], [“O contrato foi perdido hoje, 40% da receita”], [“O clima com os clientes piorou”],
  [Diferença do que já se sabe], [Contraria o consenso do mercado], [Confirma o que os jornais publicaram],
  [Confiabilidade da fonte], [Diretor financeiro da empresa], [Palpite em rede social],
  [Clareza do efeito no preço], [Direção previsível], [Efeito ambíguo ou insignificante],
)

A fonte faz parte da resposta. O comentário do tesoureiro sobre o empréstimo que a empresa dele está negociando pesa mais do que a aposta de um investidor sobre o mesmo assunto. O tempo também conta: uma notícia relevante no mês passado pode ter perdido a importância.

==== Publicidade

Uma informação é #strong[não pública] (#emph[nonpublic]) até ser disseminada ao mercado em geral. Um comunicado à imprensa ou um registro no regulador, acessível a todos, a torna pública. O profissional precisa de uma expectativa razoável de que o público a recebeu, mas não tem de esperar pelo meio de entrega mais lento.

O caso mais cobrado é a #strong[divulgação seletiva] (#emph[selective disclosure]). Uma empresa que conta algo a uma sala com sessenta analistas não o tornou público. Todos os presentes continuam impedidos de negociar até que a notícia chegue ao mercado em geral. O mesmo raciocínio vale para grupos fechados de mensagens: se é preciso ser aceito para ler, a informação pode não ser pública, e cabe ao profissional verificar se ela também está em fonte aberta.

#figure(image("figuras/informacao_relevante.svg", width: 96%), caption: [Os dois testes do Padrão II(A). Só a combinação de “relevante” e “não pública” impede o uso.]) <fig-mnpi>

=== 4.3 A teoria do mosaico

O padrão não pune quem trabalha melhor. O analista passa o dia reunindo peças: balanços, visitas, conversas com fornecedores, contagem de lojas. Nenhuma peça, sozinha, move o preço, mas o conjunto pode revelar algo que ninguém percebeu.

#definicao("teoria do mosaico (mosaic theory)")[
O analista pode usar uma conclusão relevante que ele mesmo montou com informações #strong[públicas] e com informações #strong[não públicas sem relevância]. A mesma conclusão, se viesse pronta da empresa antes da divulgação ao mercado, não poderia ser usada.
]

O limite está nas peças, e não no tamanho da conclusão. Se uma delas for relevante e não pública, o mosaico inteiro fica contaminado. Por isso o analista deve guardar as notas e fontes de sua pesquisa: elas provam que a conclusão veio do trabalho.

Três dúvidas costumam aparecer:

#strong[O relatório de um analista famoso é informação privilegiada?] A mudança de recomendação dele pode mexer no preço, mas foi construída com informação pública e análise própria. Ele não é um #emph[insider], e não é obrigado a dar o relatório ao público antes de entregá-lo aos clientes que pagam por ele. Isso não autoriza um funcionário a negociar antes da divulgação do relatório, conduta que fere a prioridade das operações dos clientes, no Padrão VI(B), e pode envolver informação relevante não pública.

#strong[Posso pagar especialistas?] Sim. Redes de especialistas (#emph[expert networks]) são um meio legítimo de entender um setor. O que não se pode é pedir ou usar informação confidencial. O termo de compromisso assinado pelo especialista não livra o analista: a responsabilidade de avaliar o que ouviu é dele.

#strong[Posso usar o que recebi em um contrato de diligência?] Sim, para a finalidade contratada. Quem assessora uma fusão, avalia um empréstimo ou atribui uma nota de crédito recebe informação relevante não pública de forma legítima. O uso para outro fim, sobretudo para negociar, é violação.

#exemplo("II(A), dois casos")[
#strong[Caso 1: os caminhões na madrugada.] Iara Moura acompanha a fabricante de papel Ipê Branco. Ela lê os balanços, consulta dados públicos de exportação, conversa com o dono de uma transportadora, que comenta ter contratado mais motoristas, e observa da calçada o movimento de caminhões em duas noites. Conclui que as vendas do trimestre serão muito maiores do que o mercado espera e recomenda a compra.

#emph[Análise.] Não há violação. A conclusão é relevante, mas nasceu da soma de dados públicos, de observação que qualquer um poderia fazer e de um comentário genérico sem relevância própria. É o mosaico em estado puro. Iara deve arquivar suas anotações. Se o transportador tivesse mostrado o contrato sigiloso com o volume exato do trimestre, a peça seria relevante e não pública, e ela não poderia agir.

#strong[Caso 2: o elevador.] Fábio Nery, gestor de um fundo de ações, ouve no elevador dois diretores da rede de farmácias Boa Hora comentarem que o acordo de venda da empresa será assinado na sexta-feira. Fábio já planejava comprar o papel na semana seguinte. Ele antecipa a ordem e, por precaução, compra opções em vez de ações.

#emph[Análise.] Violação do II(A). A informação vem de fonte confiável, é específica e não é pública. Ter ouvido por acaso não a torna livre para uso. O plano anterior não justifica a ordem, e trocar ações por opções não muda nada, porque a proibição alcança derivativos.
]

=== 4.4 O que fazer ao receber informação que não se pode usar

A sequência recomendada cabe em quatro passos:

+ #strong[Parar.] Não negociar, não alterar recomendação, não comentar com colegas ou clientes.
+ #strong[Incentivar a divulgação.] Pedir à empresa que torne o fato público. É o melhor desfecho, porque devolve a igualdade ao mercado.
+ #strong[Comunicar a quem cabe.] Se a divulgação não ocorrer, informar somente o supervisor designado e a área de conformidade.
+ #strong[Esperar.] Retomar a atividade no ativo só depois da disseminação ou da liberação pela conformidade.

O profissional também não deve provocar o vazamento. Induzir um executivo a revelar o que não poderia é conduta vedada, mesmo que a informação acabe não sendo usada.

==== Barreira de informação

Grandes instituições têm, ao mesmo tempo, áreas que recebem informação sigilosa (crédito, fusões) e áreas que negociam ou recomendam. A convivência só é possível com uma separação efetiva.

#definicao("barreira de informação (firewall)")[
Conjunto de controles que impede a passagem de informação relevante não pública entre áreas da mesma firma e a restringe a quem precisa dela para trabalhar.
]

#table(columns: (1.4fr, 2.4fr),
  table.header([Elemento mínimo], [Como funciona]),
  [Controle da comunicação entre áreas], [A troca passa pela conformidade ou pelo jurídico, que decide o que é necessário compartilhar],
  [Revisão de operações dos funcionários], [Uso de listas de observação (#emph[watch list]), restritas (#emph[restricted list]) e de rumores],
  [Documentação], [Registro dos procedimentos e das medidas tomadas para aplicá-los],
  [Restrição à carteira própria da firma], [Exame reforçado ou restrição enquanto a firma detém a informação],
  [Separação de pessoal], [Cada funcionário fica de um só lado da barreira por vez],
)

Quando um analista atravessa a barreira para ajudar o banco de investimento, passa a ser tratado como integrante daquele lado e só volta depois que a informação se torna pública. A lista de observação costuma ser sigilosa e serve para vigiar; a lista restrita é conhecida e limita a negociação ou a emissão de opinião.

Outras medidas recomendadas: incentivar as empresas acompanhadas a publicar comunicado #strong[antes] de reuniões com analistas; exigir relatórios periódicos das operações pessoais dos funcionários; cumprir os limites da firma para negócios próprios.

#mercado[
No Brasil, o uso indevido de informação privilegiada e a manipulação de mercado são crimes previstos na Lei n.º 6.385/1976 (artigos 27-D e 27-C) e infrações administrativas sujeitas à CVM. A Resolução CVM 44 trata da divulgação de ato ou fato relevante, e a Resolução CVM 62 proíbe a manipulação de preços e outras práticas não equitativas. A prova não cobra essas normas.
]

=== 4.5 Padrão II(B): manipulação de mercado

==== O que exige

O II(B) proíbe práticas que #strong[distorcem preços] ou #strong[inflam artificialmente o volume] com a #strong[intenção] de enganar quem participa do mercado ou confia nas informações dele. A intenção é o elemento decisivo, e é ela que separa um investidor agressivo de um manipulador.

A manipulação se apresenta em duas formas.

#table(columns: (1fr, 1.6fr, 2fr),
  table.header([Forma], [Mecanismo], [Exemplos]),
  [Por informação (#emph[information-based])], [Difundir notícia falsa ou enganosa para induzir outros a negociar], [Espalhar boato de aquisição; inflar projeções para vender depois da alta (#emph[pump and dump]); espalhar notícia ruim para comprar barato],
  [Por transação (#emph[transaction-based])], [Negociar de modo a criar preço ou volume que não reflete interesse genuíno], [Operações sem troca real de dono (#emph[wash trades]); ordens colocadas e canceladas para simular demanda (#emph[spoofing]); compra no fim do pregão para melhorar o preço de fechamento; dominar um ativo para mover o derivativo ligado a ele],
)

Alguns sinais despertam a suspeita dos controles: ordens que ficam no livro por tempo muito curto, ordens canceladas antes da execução depois de mover o preço de compra ou de venda, ordens nos dois lados em plataformas diferentes, negócios sem mudança do beneficiário final e ação coordenada em mercado com poucos participantes. Nenhum sinal prova sozinho a manipulação, porque todos podem ter explicação legítima.

==== O que não é proibido

- Estratégias que exploram ineficiências percebidas, como arbitragem.
- Venda a descoberto baseada em análise verdadeira, ainda que o preço caia.
- Ordens grandes que movem o preço de um ativo pouco líquido, quando o objetivo é comprar ou vender de fato.
- Publicar opinião negativa sincera e fundamentada.

==== Como é violado

- Divulgar em rede social que uma empresa “vai ser comprada”, sem base, tendo ações dela na carteira.
- Comprar e vender o mesmo ativo entre contas controladas pela mesma pessoa para simular interesse.
- Elevar o preço de fechamento no último dia do trimestre para melhorar a cota do fundo.
- Acumular quase toda a oferta de um título para forçar quem está vendido a pagar caro (#emph[corner]).

==== Procedimentos recomendados

As firmas devem monitorar ordens em tempo real e em mais de uma plataforma, usar filtros automáticos antes do envio, controlar algoritmos de negociação, gerar relatórios de exceção e ter regras claras contra colocar e cancelar ordens com o fim de iludir. O profissional segue essas políticas e não publica nada que não possa sustentar.

#exemplo("II(B), dois casos")[
#strong[Caso 1: o último minuto do trimestre.] Um fundo de Gustavo Rezende detém uma parcela grande das ações da pequena Tecelagem Aurora, que negocia pouco. No último pregão de março, faltando dois minutos, ele compra um lote pequeno a um preço 6% acima do último negócio. A cota do fundo sobe, e a taxa de desempenho também. No dia seguinte, ele revende o lote.

#emph[Análise.] Violação do II(B), por transação. O negócio não buscava investir, e sim marcar um preço que favorecesse a cota e a remuneração. O engano atinge os cotistas, que pagam uma taxa indevida, e o público que lê o preço de fechamento. Há também quebra da lealdade ao cliente, tratada no III(A).

#strong[Caso 2: o relatório pessimista.] Cecília Horta estuda por dois meses a rede de academias Vertical e conclui que a dívida é insustentável. Abre posição vendida no fundo que administra, divulga a tese em uma conferência com os dados de apoio e informa que está vendida. A ação cai 15%.

#emph[Análise.] Não há violação. A informação é verdadeira e fundamentada, o conflito foi divulgado e a venda a descoberto é uma estratégia legítima. A queda resulta da reação do mercado a uma análise real. Se Cecília tivesse inventado ou exagerado números para apressar a queda, seria manipulação por informação.
]

#prova[
Para o II(A), aplique os dois testes na ordem e desconfie dos atalhos: “sessenta analistas ouviram” não torna público; “perdi dinheiro” não absolve; “usei opções” não escapa; “foi por acaso” não autoriza. Para o II(B), procure a #strong[intenção] de enganar. A expressão #emph[most likely violated] costuma acompanhar volume artificial, boato ou preço de fechamento fabricado. Quando o enunciado descreve análise própria com fontes comuns, a resposta tende a ser que não houve violação, pela teoria do mosaico.
]

=== 4.6 Comparação dos dois subpadrões

#table(columns: (1.1fr, 1.8fr, 1.8fr),
  table.header([], [II(A) Informação], [II(B) Manipulação]),
  [Bem protegido], [Igualdade de acesso à informação], [Honestidade do preço e do volume],
  [Conteúdo da informação], [Verdadeira, mas ainda sigilosa], [Falsa, exagerada ou ausente],
  [Elemento decisivo], [Relevância e falta de publicidade], [Intenção de enganar],
  [Efeito típico no preço], [O preço caminha para o valor correto, à custa de quem não sabia], [O preço se afasta do valor correto],
  [Defesa mais comum e válida], [Mosaico documentado], [Finalidade econômica legítima],
)

A tabela mostra por que as duas condutas ficam sob o mesmo título. Nas duas, alguém negocia contra uma contraparte que não tem como se defender. O resultado é a mesma perda de confiança discutida no Módulo 1, com prêmio de risco maior e menos participação.

#resumo[
- O II(A) proíbe agir ou levar outros a agir com informação que seja, ao mesmo tempo, relevante e não pública.
- Relevante é o que mexeria no preço ou interessaria ao investidor razoável; especificidade, fonte e clareza do efeito ajudam a decidir.
- Divulgação a um grupo de analistas não torna a informação pública.
- A teoria do mosaico permite usar conclusões relevantes feitas de peças públicas e de peças não públicas sem relevância.
- Quem recebe informação vedada não negocia, incentiva a divulgação e avisa apenas a supervisão e a conformidade.
- A barreira de informação combina controle de comunicação, listas, documentação e separação de pessoal.
- O II(B) proíbe distorcer preço ou volume com intenção de enganar, por informação ou por transação.
- Arbitragem, venda a descoberto fundamentada e ordens grandes com propósito real não são manipulação.
]

#questoes((
  (q: [Em uma reunião fechada com quarenta analistas, o diretor financeiro da Vidros Cristalina revela que o lucro do trimestre ficará muito abaixo do esperado. Um dos presentes deve considerar a informação:],
   a: [pública, porque dezenas de profissionais a ouviram.],
   b: [relevante e não pública, até que seja divulgada ao mercado em geral.],
   c: [não relevante, porque o balanço ainda não foi auditado.],
   r: "B", e: [É divulgação seletiva: o lucro abaixo do esperado mexe no preço e só um grupo sabe. O número de ouvintes (A) não substitui a disseminação geral. A falta de auditoria (C) não retira a relevância de um dado vindo do diretor financeiro.]),
  (q: [Uma analista combina balanços publicados, estatísticas do setor e conversas de rotina com fornecedores, nenhuma delas relevante por si só, e conclui que uma empresa cortará o dividendo. Ela pode recomendar a venda?],
   a: [Sim, pela teoria do mosaico.],
   b: [Não, porque um corte de dividendo é informação relevante.],
   c: [Sim, mas somente depois que a empresa confirmar a conclusão a ela.],
   r: "A", e: [A conclusão pode ser relevante desde que as peças sejam públicas ou não relevantes. A opção B olha a conclusão em vez das fontes. Em C, a confirmação privada da empresa criaria justamente a informação relevante não pública que impede a recomendação.]),
  (q: [Rosa Teles recebe por engano um e-mail com o contrato de aquisição da empresa que ela acompanha. A primeira atitude #strong[mais adequada] é:],
   a: [avisar seus clientes, para que todos tenham acesso ao mesmo tempo.],
   b: [mudar a recomendação sem explicar o motivo.],
   c: [não agir com a informação e levar o caso à área de conformidade.],
   r: "C", e: [A informação é relevante e não pública. Ela não pode ser usada e só deve ser levada à supervisão e à conformidade, com incentivo à divulgação pela empresa. Avisar clientes (A) leva outros a agir. Mudar a recomendação (B) é agir com base nela.]),
  (q: [Qual fator #strong[mais provavelmente] reduz a relevância de uma informação?],
   a: [A fonte ser o presidente da empresa.],
   b: [O efeito sobre o preço ser ambíguo.],
   c: [O conteúdo contrariar as expectativas do mercado.],
   r: "B", e: [Quanto mais incerto o efeito, menor a relevância. Uma fonte interna confiável (A) e a surpresa em relação ao consenso (C) aumentam a relevância.]),
  (q: [Um analista de ações é chamado a ajudar o banco de investimento de sua firma em uma operação com a empresa que ele cobre. O tratamento #strong[mais adequado] é:],
   a: [mantê-lo na cobertura, com a promessa de não usar o que souber.],
   b: [permitir que ele alterne entre as duas funções, com aviso ao chefe.],
   c: [considerá-lo do lado do banco até que a informação obtida se torne pública.],
   r: "C", e: [Na barreira de informação, a pessoa fica de um só lado por vez. A promessa (A) e a alternância (B) não impedem a passagem da informação.]),
  (q: [Um operador envia grandes ordens de compra que pretende cancelar, com o fim de atrair compradores e vender a eles a preço maior. Essa conduta é #strong[mais bem] descrita como:],
   a: [manipulação por transação.],
   b: [arbitragem legítima.],
   c: [uso de informação relevante não pública.],
   r: "A", e: [As ordens simulam demanda para enganar o mercado. Arbitragem (B) explora diferenças de preço reais, com intenção de executar os negócios. Não há informação sigilosa sobre o ativo (C).]),
  (q: [Qual situação #strong[menos provavelmente] viola o II(B)?],
   a: [Negociar um ativo entre duas contas do mesmo dono para elevar o volume.],
   b: [Vender a descoberto após análise cuidadosa e publicar a tese com os dados.],
   c: [Divulgar projeções exageradas antes de vender a própria posição.],
   r: "B", e: [A venda a descoberto com tese verdadeira não busca enganar. A opção A cria volume artificial, e a C é o esquema de inflar para vender.]),
  (q: [Vítor Caldas conversa com um consultor de logística indicado por uma rede de especialistas. O consultor assinou um termo em que se compromete a não revelar dados sigilosos, mas conta que a transportadora para a qual trabalha perdeu ontem seu maior contrato, fato ainda não anunciado. As ações da transportadora são negociadas em bolsa. Vítor:],
   a: [não pode negociar, porque lhe cabe avaliar a informação recebida, apesar do termo.],
   b: [pode negociar, porque o termo transfere a responsabilidade ao consultor.],
   c: [pode negociar, porque pagou pela consulta.],
   r: "A", e: [A perda do contrato é relevante e não pública, e o dever de reconhecer isso é do profissional. Nem o termo (B) nem o pagamento (C) mudam a natureza da informação.]),
  (q: [Bianca Louzada comprou ações usando informação relevante não pública e perdeu dinheiro, porque o mercado caiu no mesmo dia. Em relação ao II(A), ela:],
   a: [não violou o padrão, porque não teve ganho.],
   b: [não violou o padrão, se devolver as ações ao vendedor.],
   c: [violou o padrão, porque a proibição é de agir com a informação.],
   r: "C", e: [A violação se completa com a operação. O resultado financeiro (A) e a tentativa posterior de desfazer o negócio (B) não a apagam.]),
))
