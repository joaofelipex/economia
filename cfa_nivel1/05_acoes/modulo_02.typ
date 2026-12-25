#import "../estilo.typ": *
== Módulo 2 --- Jurisdições, classes de ações e processo de votação

#objetivos[
- Comparar como diferentes países protegem o acionista e organizam o conselho.
- Medir a separação entre controle e participação econômica em estruturas com mais de uma classe.
- Calcular quantas ações são necessárias para eleger conselheiros no voto estatutário e no cumulativo.
- Seguir o caminho de uma votação, da data de registro ao resultado, e reconhecer o tipo de maioria exigida.
- Situar o papel de administração, conselho, consultores de voto, gestores de recursos e donos dos ativos.
]

=== 2.1 Por que a jurisdição importa

A mesma palavra "ação" descreve pacotes de direitos diferentes conforme o lugar em que a empresa foi constituída, o lugar em que está listada e o que diz o seu estatuto. São três camadas de regras. A *lei societária* do país ou do estado de constituição define direitos básicos: quem convoca assembleia, que matérias exigem voto, quais remédios existem contra abuso. A *regulação de valores mobiliários* do mercado em que a ação é negociada define a divulgação, os prazos e as regras de solicitação de votos. O *regulamento da bolsa* acrescenta condições de listagem, como independência do conselho e tratamento de classes com votos diferentes. O estatuto (#emph[articles of incorporation] e #emph[bylaws]) completa o quadro dentro do espaço permitido.

Uma empresa pode ter as três camadas em lugares diferentes: constituída em um centro financeiro, com operações em um segundo país e ações listadas em um terceiro. O investidor precisa saber qual lei protege cada direito antes de comprar.

Os sistemas jurídicos costumam ser agrupados em duas tradições. Nos países de *direito consuetudinário* (#emph[common law]), como Estados Unidos e Reino Unido, os tribunais criam precedentes e os deveres fiduciários dos administradores são desenvolvidos por decisões judiciais. Nos de *direito civil* (#emph[civil law]), como Alemanha, França, Japão e Brasil, a lei escrita é a fonte principal e o juiz tem menos espaço para criar regra. Costuma-se associar a primeira tradição a maior proteção de minoritários e propriedade mais dispersa, mas isso é uma tendência, não uma regra: a qualidade da aplicação da lei em cada país pesa tanto quanto a origem do sistema.

#definicao("direitos do acionista")[
Conjunto formado por direitos *econômicos* (dividendos, patrimônio na liquidação, preferência na subscrição) e *políticos* (votar, propor matérias, convocar assembleia, eleger e destituir conselheiros, obter informação e agir em juízo). O pacote concreto depende da lei de constituição, das regras do mercado de listagem e do estatuto.
]

=== 2.2 Diferenças entre países

A tabela resume características marcantes. O objetivo não é decorar leis, e sim reconhecer padrões que mudam o poder do acionista externo.

#table(columns: (0.85fr, 1.45fr, 1.9fr),
  table.header([Jurisdição], [Conselho], [Traços relevantes para o acionista]),
  [Estados Unidos], [Um nível, com maioria de independentes nas empresas listadas], [Propriedade dispersa; lei estadual de constituição somada à lei federal de valores mobiliários; classes com votos diferentes são aceitas],
  [Reino Unido], [Um nível, com presidência do conselho em geral separada da executiva], [Direito de preferência na emissão previsto em lei; código de governança baseado em cumprir ou explicar (#emph[comply or explain])],
  [Alemanha], [Dois níveis: diretoria executiva e conselho de supervisão], [Empregados elegem parte do conselho de supervisão nas empresas maiores (#emph[codetermination]); o voto plural voltou a ser aceito, com limites, a partir de lei de 2023],
  [França], [Um ou dois níveis, à escolha da empresa], [Nas empresas listadas, ações nominativas mantidas por dois anos ganham voto dobrado, salvo se o estatuto o afastar; presença do Estado em algumas empresas],
  [Japão], [Um nível, com modelos alternativos de fiscalização], [Participações cruzadas entre empresas (#emph[cross-shareholdings]) historicamente altas e em redução; negociação em lotes],
  [China], [Conselho de administração fiscalizado por comitê de auditoria ou, no modelo tradicional, por conselho de supervisores], [Forte presença do Estado; classes de ação separadas por mercado e tipo de investidor])

O *conselho de um nível* (#emph[one-tier board]) reúne executivos e não executivos no mesmo órgão. O *conselho de dois níveis* (#emph[two-tier board]) separa a diretoria, que administra, do conselho de supervisão, que nomeia e fiscaliza; ninguém pode participar dos dois ao mesmo tempo. A estrutura em dois níveis reforça a separação entre gerir e fiscalizar, mas pode tornar a informação mais lenta.

A China oferece o exemplo mais claro de ações economicamente parecidas com mercados separados. As *ações A* são denominadas em renminbi e negociadas em Xangai, Shenzhen ou Pequim, voltadas sobretudo a residentes e a estrangeiros autorizados ou conectados por canais específicos. As *ações B* são listadas no continente, mas negociadas em moeda estrangeira. As *ações H* são de empresas constituídas na China continental e listadas em Hong Kong. A mesma empresa pode ter A e H com preços persistentemente diferentes, porque a arbitragem entre os dois mercados é limitada. Muitas empresas chinesas de tecnologia usam ainda uma *entidade de participação variável* (#emph[variable interest entity], VIE): o investidor externo compra ações de uma sociedade no exterior que tem contratos com a empresa operacional, e não a propriedade dela. O risco adicional é que os contratos podem não ser reconhecidos.

Outros arranjos que afetam o investidor externo merecem atenção:

- *Limites à propriedade estrangeira* em setores sensíveis, como defesa, telecomunicações, bancos e aviação. Quando o limite está quase cheio, o estrangeiro pode pagar prêmio pelo papel disponível.
- *Controle estatal*, que pode colocar objetivos de política pública à frente do lucro.
- *Controle familiar ou por blocos*, que reduz o conflito entre acionista e gestor, mas cria outro, entre controlador e minoritário.
- *Participações cruzadas*, que blindam a administração contra ofertas hostis e votos dissidentes.
- *Ação de ouro* (#emph[golden share]), em geral mantida pelo governo após uma privatização, com poder de veto sobre decisões definidas.

=== 2.3 Classes de ações e poder de voto

A regra de *uma ação, um voto* (#emph[one share, one vote]) alinha poder e risco econômico: quem tem 10% do capital tem 10% dos votos. Muitas empresas se afastam dela com *duas ou mais classes* (#emph[dual-class] ou #emph[multi-class structure]). O caso típico dá à classe vendida ao público um voto por ação e à classe dos fundadores dez votos. Os direitos a dividendo costumam ser iguais; o que muda é o comando.

#exemplo("distância entre controle e capital")[
A Rede Lume tem 88 milhões de ações classe A, com um voto, e 12 milhões de classe B, com dez votos, todas com o fundador. Os dividendos por ação são iguais.

- Participação econômica do fundador: $"12"\/"100" = "12%"$.
- Votos do fundador: $"12" times "10" = "120"$ milhões, em um total de $"120" + "88" = "208"$ milhões.
- Poder de voto: $"120"\/"208" = "57,7%"$.

Com 12% do risco, o fundador decide sozinho qualquer matéria que exija maioria simples. A diferença entre voto e capital, de 45,7 pontos percentuais, é a *cunha de controle* (#emph[control wedge]).
]

Quanto capital basta para controlar? Se a classe especial tem $k$ votos por ação e representa a fração $x$ do capital, o controle exige $k x > 1 - x$, o que dá:

$ x > 1 / (1 + k) $

Com dez votos por ação, basta mais de $1\/11$, ou 9,1% do capital. Com vinte votos, 4,8%. A fórmula vale para maioria simples, com todas as ações votando.

Os defensores da estrutura afirmam que ela protege a visão de longo prazo do fundador e incentiva empresas inovadoras a abrir o capital. Os críticos observam que ela enfraquece a disciplina: um administrador que arca com pequena parte das perdas e não pode ser destituído tem incentivo para extrair *benefícios privados do controle*. O mercado pode refletir o problema em um desconto na ação com menos votos, sobretudo quando a proteção legal é fraca.

Há mecanismos que limitam o desequilíbrio:

- *Cláusula de caducidade* (#emph[sunset provision]): os votos extras terminam após certo prazo, com a saída do fundador ou quando a participação cai abaixo de um mínimo. Se a classe B da Rede Lume passasse a um voto por ação, o poder do fundador cairia de 57,7% para 12%.
- *Conversão na transferência*: a ação com voto plural vira comum quando é vendida a terceiros.
- *Direito de acompanhar a venda do controle* (#emph[tag-along] ou #emph[coattail provision]): o minoritário pode vender em condições iguais ou próximas às do controlador.
- *Votação por classe* em matérias que prejudiquem uma classe específica.

Outros formatos aparecem com menos frequência. As *ações sem voto* (#emph[non-voting shares]) têm apenas direitos econômicos. As *ações de lealdade* (#emph[loyalty shares]) ganham votos adicionais conforme o tempo de permanência. As *ações rastreadoras* (#emph[tracking shares]) acompanham o resultado de uma divisão, sem dar propriedade separada sobre ela.

#prova[
Se a questão fornecer classes com votos diferentes, calcule sempre duas frações: a do capital, com base no número de ações, e a dos votos, com base em ações multiplicadas por votos. A pegadinha é usar a primeira para responder quem controla. Outra confusão frequente é supor que a classe com mais votos recebe mais dividendos; os direitos econômicos só diferem se o texto disser.
]

=== 2.4 Voto estatutário e voto cumulativo

Na eleição do conselho, cada ação dá, em regra, um voto por vaga. O que muda é a liberdade de distribuir esses votos.

No *voto estatutário* (#emph[statutory] ou #emph[straight voting]), o acionista vota separadamente em cada vaga e não pode transferir votos de uma para outra. Quem tem a maioria vence todas as vagas. No *voto cumulativo* (#emph[cumulative voting]), o acionista soma seus votos, ações multiplicadas pelo número de vagas, e os concentra como quiser. O minoritário organizado consegue colocar um representante no conselho.

#proposicao("ações para eleger n conselheiros no voto cumulativo")[
Com $S$ ações votantes e $D$ vagas em disputa na mesma eleição, garantir $n$ conselheiros exige mais de

$ (n times S) / (D + 1) $

ações. Na prática, some uma ação à parte inteira do resultado. A lógica é a do pior caso: a maioria distribui os votos entre os próprios candidatos, e o minoritário precisa superar o último deles.
]

#exemplo("um minoritário com 22%")[
A empresa tem 1.000.000 de ações e elegerá cinco conselheiros. O investidor tem 220.000 ações.

*Voto estatutário.* Em cada vaga ele tem 220.000 votos contra 780.000. Não elege ninguém.

*Voto cumulativo.* O mínimo para uma vaga é $"1.000.000"\/"6" = "166.666,7"$, logo 166.667 ações. Ele tem 220.000 e garante uma vaga. Para duas, precisaria de $2 times "1.000.000"\/"6"$, ou 333.334 ações.

Conferência: ele concentra $"220.000" times 5 = "1.100.000"$ votos em um candidato. A maioria tem $"780.000" times 5 = "3.900.000"$ votos. Para fechar as cinco vagas, precisaria de cinco nomes com mais de 1.100.000 votos cada, ou seja, mais de 5.500.000. Não consegue.
]

O número de vagas em disputa é decisivo. No *conselho escalonado* (#emph[staggered] ou #emph[classified board]), só parte das vagas é renovada a cada ano. Se apenas duas das cinco vagas do exemplo fossem votadas, uma vaga exigiria mais de $"1.000.000"\/3$, ou 333.334 ações, e o investidor com 22% não elegeria ninguém. O escalonamento enfraquece o voto cumulativo e também atrasa uma tomada de controle hostil, porque são necessárias duas ou mais assembleias para trocar a maioria do conselho.

A eleição também varia quanto ao critério de vitória. No critério de *maioria relativa* (#emph[plurality voting]), vencem os mais votados, mesmo com poucos votos a favor; em eleição sem concorrente, um único voto elege. No de *maioria dos votos* (#emph[majority voting]), o candidato precisa de mais votos a favor do que contra, o que dá efeito real à insatisfação dos acionistas.

=== 2.5 Como uma votação acontece

A *assembleia geral ordinária* (#emph[annual general meeting], AGM) ocorre todo ano e trata das matérias regulares: contas, eleição de conselheiros, auditor, remuneração, destinação do lucro. A *assembleia extraordinária* (#emph[extraordinary general meeting], EGM) é convocada para temas que não podem esperar ou que mudam a empresa: fusão, alteração do estatuto, emissão relevante de ações.

O caminho típico tem cinco etapas:

+ *Convocação e data de registro.* O conselho fixa a pauta e a *data de registro* (#emph[record date]). Vota quem é acionista nessa data, mesmo que venda a ação antes da assembleia.
+ *Material de votação.* A empresa envia o *documento de procuração* (#emph[proxy statement]), com a pauta, a recomendação do conselho, a remuneração dos executivos e o perfil dos candidatos.
+ *Análise e engajamento.* Investidores estudam a pauta, conversam com a empresa e recebem relatórios de consultores de voto.
+ *Voto.* Quem não comparece vota por *procuração* (#emph[proxy]), com instruções de voto ou poderes ao representante. As ações em corretoras passam por uma cadeia de custodiantes, que transmite as instruções.
+ *Apuração.* Verificam-se o *quórum* (#emph[quorum]), presença mínima para a assembleia ser válida, e a maioria exigida em cada matéria. O resultado é divulgado.

As matérias têm origens e forças diferentes. A *proposta da administração* vem do conselho; a *proposta de acionista* (#emph[shareholder proposal]) é incluída por investidores que atendem a requisitos mínimos. O resultado pode ser *vinculante* (#emph[binding]) ou *consultivo* (#emph[advisory]), caso frequente do voto sobre remuneração (#emph[say on pay]) e de muitas propostas de acionistas. O voto consultivo não obriga, mas ignorá-lo costuma custar votos contrários aos conselheiros no ano seguinte. A *resolução ordinária* exige maioria simples; a *resolução especial* exige maioria qualificada, por exemplo dois terços ou três quartos, em matérias como fusões e mudanças de estatuto.

#exemplo("a base da maioria muda o resultado")[
Uma empresa tem 200 milhões de ações com voto. Comparecem, em pessoa ou por procuração, 130 milhões. Em uma proposta, 70 milhões votam a favor, 52 milhões contra e 8 milhões se abstêm. O quórum é de 50%.

- Quórum: $130\/200 = "65%"$. A assembleia é válida.
- Maioria dos *votos dados*: $70\/(70 + 52) = "57,4%"$. Aprovada.
- Maioria dos *presentes*: $70\/130 = "53,8%"$. Aprovada, mas a abstenção já pesou como voto contra.
- Maioria das ações *em circulação*: $70\/200 = "35,0%"$. Rejeitada.
- Dois terços dos votos dados: 57,4% é menor que 66,7%. Rejeitada.

A mesma votação é aprovada ou rejeitada conforme a base e a fração exigidas. A leitura do estatuto vem antes da conta.
]

Quando há divergência séria, um acionista pode lançar uma *disputa por procurações* (#emph[proxy contest] ou #emph[proxy fight]): apresenta candidatos próprios ao conselho e pede aos demais que lhe deem procuração. É o instrumento central do *ativismo* e também uma via para tomar o controle sem comprar a maioria das ações.

=== 2.6 Quem participa e com que incentivos

#table(columns: (0.95fr, 1.65fr, 1.75fr),
  table.header([Participante], [Papel na votação], [Conflito ou limite]),
  [Administração (#emph[management])], [Prepara propostas e material, conduz o relacionamento com investidores e implementa o resultado], [Interesse próprio em remuneração, permanência e tamanho da empresa],
  [Conselho (#emph[board])], [Convoca, define a pauta, recomenda o voto e supervisiona a administração em nome dos acionistas], [Pode estar próximo demais dos executivos ou do controlador],
  [Consultor de voto (#emph[proxy advisor])], [Pesquisa as pautas, recomenda o voto e oferece plataforma para votar em grande escala], [Mercado concentrado em poucas firmas; critérios padronizados; pode também prestar serviços às empresas avaliadas],
  [Gestor de recursos (#emph[asset manager])], [Vota em nome dos clientes conforme política própria ou instrução recebida; engaja com empresas], [Relações comerciais com as empresas; custo de analisar milhares de pautas; alguns pagam o custo, todos recebem o benefício],
  [Dono dos ativos (#emph[asset owner])], [Fundos de pensão, seguradoras, fundos soberanos e pessoas; titulares do interesse econômico; delegam ou retêm o voto], [Distância das empresas e falta de estrutura para votar diretamente])

O dono dos ativos é o beneficiário final. Quando contrata um gestor, o contrato define quem vota. Três arranjos são comuns: o gestor vota conforme a própria política; o cliente impõe sua política em um mandato separado; ou, em fundos coletivos, o gestor oferece ao cotista a escolha entre políticas (#emph[pass-through voting]). O gestor tem *dever fiduciário* de votar no interesse do cliente, e não no seu.

Os consultores de voto resolvem um problema de escala: um fundo de índice global recebe dezenas de milhares de itens de pauta por ano. Os dois nomes dominantes são Institutional Shareholder Services (ISS) e Glass Lewis. A recomendação é um insumo, e a responsabilidade pelo voto continua com o investidor. A atividade tem sido objeto de debate regulatório, por causa da concentração e da influência sobre resultados apertados.

Chama-se *zeladoria* (#emph[stewardship]) o conjunto de votar, dialogar e acompanhar as empresas da carteira. Os fundos de índice têm motivo especial para praticá-la: não podem vender a ação que desagrada enquanto ela estiver no índice, de modo que a voz substitui a saída.

O empréstimo de ações traz um cuidado. Quando a ação é emprestada, o voto passa a quem a detém na data de registro. O dono que quiser votar precisa pedi-la de volta antes dessa data, abrindo mão da taxa de empréstimo. O oposto é o *voto vazio* (#emph[empty voting]): alguém vota com ações tomadas emprestadas ou protegidas por derivativos, sem exposição econômica ao resultado.

#exemplo("caso: a fusão da Porto Claro")[
A Porto Claro propõe comprar uma empresa controlada por seu próprio presidente. O conselho recomenda aprovar. O consultor de voto recomenda rejeitar, porque o preço implica múltiplo muito acima do pago em operações comparáveis e o comitê independente foi formado depois do acordo.

Um gestor com 6% das ações administra também o fundo de pensão dos empregados da Porto Claro. O caminho adequado é registrar o conflito comercial, analisar o preço por conta própria, usar a recomendação do consultor como informação e votar pelo interesse dos cotistas. Se o contrato com um cliente reservou a ele o voto, o gestor pede instrução. Se parte das ações está emprestada, avalia chamá-las antes da data de registro, porque a votação é relevante e apertada. Votar com a administração para preservar o contrato do fundo de pensão violaria o dever fiduciário.
]

#mercado[
No Brasil, a Lei das S.A. chama de voto múltiplo o que a prova chama de voto cumulativo. Desde a Lei 14.195, de 2021, a companhia pode criar classe de ordinárias com voto plural de até dez votos por ação, com prazo inicial de até sete anos; em companhia aberta, a classe precisa existir antes da listagem. O segmento Novo Mercado da B3 exige apenas ações ordinárias, com tratamento igual na venda do controle. O boletim de voto a distância cumpre a função do cartão de procuração. Estes detalhes não caem na prova.
]

#atencao[
Cuidado com dois termos vizinhos. A data de registro do *voto* define quem vota na assembleia; a data de registro do *dividendo* define quem recebe a distribuição. São eventos separados, ainda que usem a mesma expressão em inglês.
]

#resumo[
- Lei societária, regulação do mercado e estatuto definem, juntos, o pacote de direitos.
- Conselhos podem ter um nível ou dois; controle pode ser disperso, familiar, estatal ou por participações cruzadas.
- Classes com votos diferentes separam poder e risco; a cunha de controle mede a distância.
- Com $k$ votos por ação, mais de $1\/(1 + k)$ do capital controla a empresa.
- O voto cumulativo permite ao minoritário concentrar votos; o conselho escalonado enfraquece esse direito.
- O resultado depende da base da maioria: votos dados, presentes ou ações em circulação.
- O consultor de voto recomenda, o gestor vota em nome do cliente e o dono dos ativos é o beneficiário final.
- Empréstimo de ações transfere o voto; é preciso chamá-las antes da data de registro.
]

#questoes((
  (q: [Uma empresa tem 60 milhões de ações com um voto e 6 milhões com quinze votos, todas estas com a família fundadora. O poder de voto da família é mais próximo de:],
   a: [9,1%.], b: [20,0%.], c: [60,0%.], r: "C",
   e: [Votos da família: $6 times 15 = 90$ milhões. Total: $90 + 60 = 150$ milhões. A fração é 60%. A é a participação econômica, $6\/66$. B divide os 15 votos pela soma de 60 e 15, sem usar a quantidade de ações.]),
  (q: [Uma empresa com 900.000 ações votantes elegerá oito conselheiros por voto cumulativo. O número mínimo de ações que garante a eleição de um conselheiro é:],
   a: [100.001.], b: [112.501.], c: [450.001.], r: "A",
   e: [$"900.000"\/(8 + 1) = "100.000"$; é preciso mais do que isso, logo 100.001. B divide por 8 e esquece a unidade adicional do denominador. C é a maioria simples, necessária no voto estatutário.]),
  (q: [O efeito mais provável da adoção de um conselho escalonado é:],
   a: [facilitar a troca de controle em uma única assembleia.], b: [reduzir a utilidade do voto cumulativo para os minoritários.], c: [separar a diretoria executiva do conselho de supervisão.], r: "B",
   e: [Com menos vagas por eleição, o mínimo de ações para eleger um conselheiro sobe. A é o contrário do efeito real: são necessárias várias assembleias. C descreve o conselho em dois níveis, que é outro conceito.]),
  (q: [Em uma votação há 40 milhões de votos a favor, 30 milhões contra e 20 milhões de abstenções; a empresa tem 120 milhões de ações. O estatuto exige maioria das ações presentes. A proposta foi:],
   a: [rejeitada, com 33,3%.], b: [rejeitada, com 44,4%.], c: [aprovada, com 57,1%.], r: "B",
   e: [Presentes: $40 + 30 + 20 = 90$ milhões, e $40\/90 = "44,4%"$, abaixo da metade. A usa todas as ações em circulação. C usa só os votos dados, $40\/70$, e ignora que as abstenções contam na base definida pelo estatuto.]),
  (q: [Um fundo de pensão contrata um gestor externo por mandato separado, e o contrato reserva o voto ao fundo. Em uma assembleia relevante, o gestor deve:],
   a: [seguir a recomendação do principal consultor de voto.], b: [votar conforme a própria política, pois administra os recursos.], c: [votar conforme a instrução do fundo.], r: "C",
   e: [O dono dos ativos reteve a decisão, e o gestor executa. A recomendação de consultores (A) é informação e não obriga ninguém. B valeria se o contrato tivesse delegado o voto ao gestor.]),
  (q: [Uma cláusula de caducidade em uma estrutura de duas classes tem o efeito de:],
   a: [extinguir os votos adicionais após prazo ou evento definido.], b: [aumentar o dividendo da classe com menos votos.], c: [permitir à empresa resgatar a classe com mais votos a preço fixo.], r: "A",
   e: [A caducidade restabelece a igualdade de votos em data ou evento combinado. B trata de direito econômico, que não é o objeto da cláusula. C descreve uma opção de recompra.]),
  (q: [Um investidor institucional emprestou parte de suas ações e quer votar todas na próxima assembleia. A providência mais adequada é:],
   a: [chamar as ações de volta antes da data de registro.], b: [chamar as ações de volta entre a data de registro e a assembleia.], c: [pedir ao tomador que lhe repasse o valor dos dividendos.], r: "A",
   e: [O direito de voto pertence a quem tem a ação na data de registro. Em B a devolução chega tarde. O repasse de dividendos em C preserva o direito econômico, mas não o voto.]),
  (q: [Em comparação com o conselho de um nível, o conselho de dois níveis se caracteriza por:],
   a: [renovar as vagas em anos alternados.], b: [separar formalmente quem administra de quem supervisiona.], c: [exigir maioria de executivos no órgão de supervisão.], r: "B",
   e: [A diretoria administra e o conselho de supervisão nomeia e fiscaliza, sem membros em comum. A descreve o conselho escalonado. C contraria a finalidade da estrutura, pois executivos não integram o órgão que os supervisiona.]),
  (q: [Em empresas com controlador familiar que detém classe de voto plural, o conflito de agência mais relevante tende a ocorrer entre:],
   a: [credores e empregados.], b: [acionistas dispersos e administradores sem supervisão.], c: [controlador e acionistas minoritários.], r: "C",
   e: [O controlador tem poder para obter benefícios privados à custa dos minoritários. B é típico de propriedade dispersa; com um controlador atento, a supervisão sobre os administradores aumenta. A não decorre da estrutura de votos.]),
))
