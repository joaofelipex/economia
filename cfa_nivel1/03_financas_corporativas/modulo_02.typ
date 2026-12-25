#import "../estilo.typ": *
== Módulo 2 --- Investidores e outras partes interessadas

#objetivos[
  - Comparar o que credores e acionistas têm direito a receber e representar esses direitos em função do valor dos ativos.
  - Deduzir, a partir da forma desses pagamentos, por que os dois grupos discordam sobre risco, endividamento e distribuição de caixa.
  - Diferenciar bancos e detentores de títulos públicos quanto a informação e capacidade de negociar.
  - Mapear os grupos afetados pela empresa e o que cada um espera dela.
  - Avaliar quando um fator ambiental, social ou de governança é relevante para credores e para acionistas e estimar seu efeito no resultado.
]

=== 2.1 Dois contratos sobre os mesmos ativos

Uma empresa precisa de caixa e pode obtê-lo de duas maneiras. Na *dívida* (#emph[debt]), promete pagar juros e principal em datas marcadas, aconteça o que acontecer. No *capital próprio* (#emph[equity]), não promete nada: oferece o que sobrar depois de pagos fornecedores, empregados, governo e credores, junto com o direito de votar. Os dois contratos incidem sobre os mesmos ativos, mas dividem de maneira muito diferente o que esses ativos produzem.

#definicao("direito contratual e direito residual")[
  O credor tem um *direito contratual e prioritário* (#emph[contractual, senior claim]): valor fixo, data certa, precedência sobre os acionistas e remédios legais em caso de não pagamento. O acionista tem um *direito residual* (#emph[residual claim]): recebe o que resta depois de satisfeitos todos os demais, sem limite superior e sem garantia de receber algo.
]

A consequência jurídica é importante. Deixar de pagar juros é *inadimplência* (#emph[default]) e pode levar à recuperação judicial ou à liquidação da empresa. Deixar de pagar dividendos ordinários não é quebra de contrato. Por isso se diz que a dívida aumenta o risco da empresa, embora seja o investimento mais seguro do ponto de vista de quem a compra. Também há uma diferença tributária: na maioria das jurisdições, os juros são dedutíveis do lucro tributável, e os dividendos, não.

#table(
  columns: (1.1fr, 1.5fr, 1.5fr),
  table.header([Dimensão], [Credor], [Acionista]),
  [Fluxo de caixa], [Juros e principal definidos em contrato], [Dividendos e recompras decididos pela companhia],
  [Prioridade na liquidação], [Recebe antes, conforme a senioridade], [Recebe por último],
  [Prazo], [Em geral, finito], [Indefinido],
  [Direito de voto], [Não, em condições normais], [Sim, em geral proporcional às ações ordinárias],
  [Ganho máximo], [Juros contratados e devolução do principal], [Ilimitado em tese],
  [Perda máxima], [Valor emprestado], [Valor investido],
  [Efeito fiscal na empresa], [Juros dedutíveis, em geral], [Dividendos não dedutíveis, em geral],
  [Custo para a empresa], [Menor], [Maior, porque o risco é maior],
)

=== 2.2 A assimetria dos pagamentos

Suponha uma empresa que deve pagar \$~100 milhões daqui a um ano, e chame de $V$ o valor dos ativos nessa data. Se $V$ superar 100, os credores recebem 100 e os acionistas ficam com $V - 100$. Se $V$ for menor, os credores ficam com tudo o que existe, e os acionistas, protegidos pela responsabilidade limitada, entregam a empresa e perdem apenas o investimento. Em símbolos, com $D$ para o valor devido:

$ "Credores" = min(V, D) wide "Acionistas" = max(V - D, 0) $

#fig("03_financas_corporativas/figuras/m02_payoff", [Pagamento de credores e acionistas no vencimento, para uma dívida de \$~100 milhões. A soma das duas linhas é sempre o valor dos ativos.])

As linhas têm formas opostas. A do credor tem *teto e nenhum ganho acima dele*: quando os ativos passam de 100 para 200, ele não recebe um centavo a mais. A do acionista tem *piso e nenhum teto*: abaixo de 100, já não perde nada adicional. A posição do acionista equivale a uma opção de compra sobre os ativos com preço de exercício igual à dívida. A do credor equivale a possuir os ativos e ter vendido essa mesma opção. Essa leitura volta na apostila de Derivativos.

#table(
  columns: (1.3fr, 1fr, 1fr, 1fr, 1fr),
  table.header([Valor dos ativos (\$ milhões)], [60], [100], [140], [200]),
  [Credores], [60], [100], [100], [100],
  [Acionistas], [0], [0], [40], [100],
  [Recuperação do credor], [60%], [100%], [100%], [100%],
)

=== 2.3 Por que os grupos discordam

==== Apetite por risco

#exemplo("um projeto que piora a empresa e agrada aos acionistas")[
  A Cinza Têxtil deve \$~100 milhões no fim do ano e precisa escolher entre duas estratégias. A estratégia segura leva os ativos a \$~110 milhões com certeza. A arriscada leva a \$~180 milhões ou a \$~20 milhões, com probabilidade de 50% cada.

  *Estratégia segura.* Credores: 100. Acionistas: 10. Total: 110.

  *Estratégia arriscada.* Valor esperado dos ativos: $"0,5" times 180 + "0,5" times 20 = 100$. Credores: $"0,5" times 100 + "0,5" times 20 = 60$. Acionistas: $"0,5" times 80 + "0,5" times 0 = 40$.

  A segunda estratégia destrói \$~10 milhões de valor total. Mesmo assim, os acionistas ganham 30 em valor esperado e os credores perdem 40. Quem decide é a administração, escolhida pelo conselho que os acionistas elegem. O credor racional antecipa essa possibilidade e cobra juros maiores ou impõe restrições contratuais.
]

Essa transferência de risco para o credor é chamada de *substituição de ativos* (#emph[asset substitution] ou #emph[risk shifting]). Note a condição que a torna atraente: a empresa está perto do ponto em que a dívida não é paga. Em uma empresa com ativos muito superiores à dívida, os acionistas arcam com quase toda a perda e perdem o incentivo.

==== Preferências sobre financiamento e distribuição

O raciocínio do gráfico permite prever a posição de cada grupo em outras decisões. O acionista tende a aceitar mais dívida, porque ela amplia o retorno do capital próprio e pode reduzir impostos. O credor prefere menos dívida, já que cada novo credor disputa os mesmos ativos. O acionista aprecia dividendos e recompras; o credor os vê como saída de garantia. O credor gosta de fluxos estáveis, ativos fáceis de vender e investimentos moderados. O acionista diversificado aceita projetos incertos, desde que o retorno esperado compense.

O interesse comum também existe: ambos perdem com má administração, fraude e destruição de reputação. E o credor não é indiferente ao crescimento, pois uma empresa que não se renova acaba sem caixa para pagar a dívida.

==== O retorno que o credor de fato espera

O juro contratado é o máximo que o credor recebe, e não o que ele espera receber.

#exemplo("juro prometido e retorno esperado")[
  Um fundo empresta \$~1.000 por um ano a 8%. A probabilidade de inadimplência é de 5%, e, nesse caso, o fundo recupera 40% do valor devido de \$~1.080.

  Valor esperado: $"0,95" times "1.080" + "0,05" times ("0,40" times "1.080") = "1.026,00" + "21,60" = "1.047,60"$. Retorno esperado: $"4,76%"$. Os $8% - "4,76%" = "3,24"$ pontos percentuais correspondem à perda esperada, aproximadamente $"5%" times "60%"$ do valor devido. Se um ativo sem risco render mais de 4,76%, o empréstimo não compensa.
]

=== 2.4 Credores privados e credores públicos

Nem todo credor se comporta da mesma forma. *Credores privados* (#emph[private lenders]), como bancos, empresas de arrendamento e fundos de crédito, emprestam diretamente, costumam manter o crédito até o fim, têm acesso a informações não públicas e podem renegociar em uma reunião. *Credores públicos* (#emph[public lenders]), ou *detentores de títulos* (#emph[bondholders]), compram títulos padronizados, dependem de informações públicas e das notas das agências de classificação e estão dispersos: mudar um contrato exige consulta formal a centenas de investidores. Se estão insatisfeitos, vendem o título.

O banco pode ter outras relações com o cliente, como depósitos e câmbio, e com frequência recebe garantias reais. Isso o torna mais paciente em dificuldades passageiras. Já o fundo que compra títulos com desconto depois da crise pode preferir a liquidação ou a conversão da dívida em ações. Investidores que sustentam posições em ações e em dívida ao mesmo tempo têm interesses mistos, e a questão da prova pode exigir que se identifique qual deles domina.

=== 2.5 As demais partes interessadas

#definicao("parte interessada")[
  *Parte interessada* (#emph[stakeholder]) é todo indivíduo ou grupo com interesse nas decisões e nos resultados da empresa, seja porque forneceu recursos, seja porque é afetado por ela. Acionistas são #emph[stakeholders], mas a recíproca não vale.
]

Duas visões organizam o debate. Na *teoria da primazia do acionista* (#emph[shareholder theory]), a administração deve buscar o maior valor para os donos, respeitados a lei e os contratos. Na *teoria das partes interessadas* (#emph[stakeholder theory]), deve equilibrar os interesses de todos os grupos relevantes. A segunda torna mais difícil medir desempenho, porque há vários objetivos, e pode deixar a empresa em desvantagem perante concorrentes que ignoram esses custos. A primeira, aplicada com horizonte curto, pode destruir as relações que sustentam o negócio. No longo prazo as recomendações convergem bastante, pois poucas empresas prosperam com clientes, trabalhadores e fornecedores hostis.

#table(
  columns: (1fr, 1.55fr, 1.75fr),
  table.header([Grupo], [O que fornece à empresa], [O que deseja]),
  [Acionistas], [Capital de risco], [Crescimento do valor, dividendos, tratamento igual, voto],
  [Credores], [Capital com retorno contratado], [Pagamento em dia, risco contido, garantias],
  [Conselho de administração], [Direção e supervisão], [Remuneração, reputação, continuidade no cargo, cumprimento do dever],
  [Gestores], [Trabalho executivo], [Remuneração, estabilidade, prestígio, porte da empresa],
  [Empregados], [Trabalho e conhecimento], [Salário, segurança, desenvolvimento, estabilidade],
  [Clientes], [Receita], [Produto seguro e com bom preço, assistência, privacidade],
  [Fornecedores], [Insumos e crédito comercial], [Pagamento pontual, relação duradoura],
  [Governo e comunidade], [Infraestrutura e licença para operar], [Impostos, empregos, cumprimento da lei, proteção ambiental],
)

Alguns grupos merecem comentário. Os *gestores* têm seu capital humano e boa parte de sua remuneração concentrados em uma só empresa, e por isso podem ser mais avessos ao risco do que os acionistas diversificados. Os *fornecedores* que vendem a prazo são credores de curto prazo, preocupados com a solvência do cliente. Os *empregados*, sobretudo quando possuem ações ou planos de previdência ligados à empresa, também são credores e, às vezes, acionistas. O *governo* não é dono, mas participa do lucro por meio do imposto.

#exemplo("uma decisão vista por cinco grupos")[
  A Porto Azul, fabricante de embalagens, anuncia que fechará uma fábrica antiga, recomprará ações com dívida nova e transferirá a produção para uma região de menor custo.

  *Acionistas*: favoráveis, se a economia superar o custo do fechamento. *Credores atuais*: desfavoráveis à recompra com dívida, que eleva a alavancagem e reduz a proteção, ainda que aprovem o corte de custos. *Empregados e comunidade local*: prejudicados, com perda de renda e arrecadação. *Clientes*: neutros ou preocupados com interrupções. *Fornecedores próximos à fábrica*: prejudicados. O analista não escolhe o lado correto, e sim estima as reações: greve, ação judicial, rebaixamento da nota de crédito ou perda de contratos podem consumir parte do ganho projetado.
]

=== 2.6 Fatores ambientais, sociais e de governança

Os *fatores ESG* (#emph[environmental, social, and governance factors]) são características do emissor que nem sempre aparecem nas demonstrações financeiras, mas podem afetar fluxos de caixa, custo de capital e reputação. O seu uso crescente em análise tem três explicações: há mais dados e exigência de divulgação; episódios de acidentes e fraudes causaram perdas grandes a investidores; e custos antes suportados pela sociedade, as *externalidades negativas* (#emph[negative externalities]), vêm sendo internalizados por regulação, impostos e preferências dos consumidores.

==== Ambiental

O fator mais discutido é a mudança climática, com dois canais. O *risco físico* (#emph[physical risk]) é a perda causada por eventos agudos, como enchentes, ou crônicos, como a elevação do nível do mar. O *risco de transição* (#emph[transition risk]) vem da passagem para uma economia de baixo carbono: taxação de emissões, mudança tecnológica e queda de demanda. Este último pode produzir *ativos encalhados* (#emph[stranded assets]), como reservas de carvão cuja extração deixa de ser viável antes do fim previsto. Também entram poluição, uso da água, resíduos, contaminação do solo e perda de biodiversidade.

==== Social

Os fatores sociais tratam de pessoas: condições de trabalho e segurança, relação com sindicatos, retenção de talentos, segurança do produto, privacidade de dados, práticas da cadeia de fornecimento e relação com a comunidade. O custo de um problema social costuma aparecer como greve, multa, indenização, rotatividade ou perda de clientes.

==== Governança

A governança trata de como a empresa é dirigida e controlada: composição do conselho, direitos de voto, remuneração, qualidade contábil e transações entre partes relacionadas. É o componente há mais tempo incorporado à análise, porque falhas nele afetam a confiança em todas as outras informações. O Módulo 3 é dedicado ao tema.

==== Materialidade e efeito por tipo de investidor

Nem todo fator importa para toda empresa. *Materialidade* (#emph[materiality]) é a capacidade de um fator de alterar a decisão de um investidor. O consumo de água é material para uma cervejaria e quase irrelevante para uma consultoria; a segurança de dados tem importância inversa. O analista identifica os fatores materiais do setor, avalia a exposição da empresa e estima a mudança em receita, custos, investimentos, passivos ou taxa de desconto.

O efeito também depende da posição do investidor. Como o ganho do credor tem teto, ele se concentra no lado negativo: um fator ESG importa quando aumenta a probabilidade de não pagamento até o vencimento do título. O acionista absorve toda a variação, inclusive a positiva, como a expansão de um produto mais limpo, e por isso o mesmo evento em geral afeta mais as ações do que a dívida. O prazo também conta: um risco que se materializa em vinte anos pouco preocupa quem tem um título de três anos, mas preocupa quem tem um de trinta.

#exemplo("quanto custa um preço de carbono maior")[
  A Rocha Cimentos emite 400.000 toneladas de carbono por ano e tem EBITDA de \$~90 milhões. O preço do carbono passa de \$~20 para \$~65 por tonelada, e a empresa consegue repassar 40% do aumento aos clientes.

  Aumento bruto: $"400.000" times (65 - 20) = "18"$ milhões. Parcela absorvida: $18 times (1 - "0,40") = "10,8"$ milhões. Redução do EBITDA: $"10,8"\/90 = "12%"$. Se a dívida for de \$~270 milhões, a relação dívida sobre EBITDA sobe de $270\/90 = "3,00"$ para $270\/"79,2" = "3,41"$ vezes. O acionista vê o lucro cair, e o credor, a folga diminuir. Se um contrato limitar o índice a 3,5 vezes, a empresa fica a um passo de violá-lo.
]

#prova[
  Três distinções aparecem com frequência. (1) #emph[Risco físico] é dano causado pelo clima, e #emph[risco de transição] é dano causado por leis, tecnologia e preferências. (2) O interesse do credor em ESG é assimétrico, voltado para a perda. (3) Fator ESG relevante para investidores é o financeiramente material, e não qualquer tema meritório. Em questões sobre payoff, confira sempre se a soma dos dois grupos é igual ao valor dos ativos.
]

#atencao[
  "Menor risco" depende do ponto de vista. Para o investidor, a dívida é menos arriscada do que a ação da mesma empresa. Para a empresa, emitir dívida é mais arriscado do que emitir ações, porque cria uma obrigação cujo descumprimento pode levá-la à insolvência. Leia no enunciado de quem é o risco.
]

#mercado[
  Os bancos têm papel grande no crédito a empresas brasileiras, ao lado das debêntures, títulos de dívida corporativa cuja coletividade é representada por um agente fiduciário. A Lei das S.A. prevê dividendo obrigatório, definido no estatuto. É uma particularidade em relação à regra geral adotada na prova, segundo a qual o dividendo ordinário é discricionário.
]

#resumo[
  - Credores têm direito contratual, prioritário e limitado; acionistas têm direito residual, com voto e sem teto.
  - No vencimento, credores recebem $min(V, D)$ e acionistas, $max(V - D, 0)$.
  - A assimetria faz o acionista tolerar mais risco, mais dívida e mais distribuição do que o credor, sobretudo perto da inadimplência.
  - O retorno esperado do credor é menor do que o juro prometido, por causa da perda esperada.
  - Bancos têm informação privada e flexibilidade para renegociar; detentores de títulos públicos são dispersos e dependem de divulgação.
  - Partes interessadas incluem conselho, gestores, empregados, clientes, fornecedores e governo, cada um com objetivos próprios.
  - Fatores ESG importam quando são materiais; riscos climáticos dividem-se em físicos e de transição.
  - Um mesmo choque ESG afeta em geral mais o acionista do que o credor, e afeta mais os títulos longos do que os curtos.
]

#questoes((
  (q: [Uma empresa tem uma única dívida de \$~80 milhões vencendo hoje e ativos de \$~65 milhões. Desconsiderando custos de insolvência, os acionistas recebem:],
   a: [−\$~15 milhões.], b: [zero.], c: [\$~65 milhões.],
   r: "B", e: [O pagamento do acionista é $max(65 - 80, 0) = 0$. A ignora a responsabilidade limitada, que impede a cobrança da diferença. C atribui aos acionistas o valor que cabe aos credores.]),
  (q: [Qual decisão da administração é mais provável de beneficiar acionistas à custa dos credores já existentes?],
   a: [Emitir dívida nova para recomprar ações.],
   b: [Vender uma divisão e usar o caixa para quitar dívida.],
   c: [Emitir ações novas para financiar um projeto estável.],
   r: "A", e: [A recompra com dívida entrega caixa aos acionistas e aumenta o número de credores que disputam os mesmos ativos. B e C reduzem a alavancagem e protegem os credores.]),
  (q: [Uma empresa deve \$~50 milhões. Uma estratégia leva o valor dos ativos a \$~90 milhões ou a \$~30 milhões, com probabilidades iguais. O valor esperado do que os credores recebem é mais próximo de:],
   a: [\$~40 milhões.], b: [\$~50 milhões.], c: [\$~60 milhões.],
   r: "A", e: [Credores recebem $min(90, 50) = 50$ ou $min(30, 50) = 30$, com média de 40. B é o valor prometido, que só se realiza no cenário bom. C é o valor esperado dos ativos inteiros, que inclui os 20 dos acionistas.]),
  (q: [Em comparação com os detentores de títulos negociados publicamente, um banco que concede empréstimo bilateral tem, com maior probabilidade:],
   a: [menor acesso a informações confidenciais do devedor.],
   b: [maior dependência das notas de agências de classificação.],
   c: [maior facilidade para renegociar os termos do contrato.],
   r: "C", e: [A relação direta com o devedor permite renegociar sem consultar uma multidão de investidores. A inverte a realidade, já que o banco obtém informação privada. B descreve os investidores de títulos públicos.]),
  (q: [Um fundo empresta por um ano a uma taxa contratada de 10%. A probabilidade de inadimplência é de 4% e a recuperação esperada é de 50% do valor devido, inclusive juros. O retorno esperado é mais próximo de:],
   a: [5,6%.], b: [7,8%.], c: [10,0%.],
   r: "B", e: [Por \$~100 emprestados: 0,96 × 110 + 0,04 × 55 = 105,60 + 2,20 = 107,80, retorno de 7,8%. A (5,6%) supõe recuperação zero. C é a taxa prometida, que só ocorre sem inadimplência.]),
  (q: [Uma nova lei obriga usinas térmicas a encerrar as operações dez anos antes do fim de sua vida útil. Para as empresas do setor, trata-se mais provavelmente de:],
   a: [risco físico agudo.], b: [risco físico crônico.], c: [risco de transição.],
   r: "C", e: [A perda decorre de mudança regulatória ligada à redução de emissões, e as usinas podem tornar-se ativos encalhados. A e B decorrem do próprio clima, como tempestades (agudo) e elevação gradual da temperatura (crônico).]),
  (q: [Um vazamento de dados reduz o valor dos ativos de uma empresa muito capitalizada, sem alterar de forma perceptível sua probabilidade de inadimplência. O efeito mais provável é:],
   a: [queda das ações e pequena variação do preço dos títulos de dívida.],
   b: [queda proporcional das ações e dos títulos de dívida.],
   c: [queda dos títulos de dívida e pequena variação das ações.],
   r: "A", e: [O acionista, detentor do valor residual, absorve a perda enquanto houver folga para pagar a dívida. B supõe que os dois direitos têm a mesma forma. C inverte a ordem de prioridade.]),
  (q: [Segundo a teoria das partes interessadas, a administração deve:],
   a: [maximizar o preço da ação no trimestre corrente.],
   b: [atribuir aos credores prioridade em todas as decisões.],
   c: [ponderar os interesses dos diversos grupos afetados pela empresa.],
   r: "C", e: [A teoria amplia os objetivos para além dos acionistas. A é uma versão de curto prazo da primazia do acionista. B privilegia um só grupo, e a precedência dos credores vale para pagamentos, não para a definição de objetivos.]),
  (q: [Em comparação com acionistas diversificados, os gestores cuja remuneração e carreira dependem de uma única empresa tendem a preferir projetos:],
   a: [mais arriscados, porque têm responsabilidade limitada.],
   b: [menos arriscados, porque seu patrimônio e sua carreira estão concentrados.],
   c: [com o mesmo nível de risco, porque são eleitos pelos acionistas.],
   r: "B", e: [O gestor não consegue diversificar o emprego, e o fracasso custa-lhe caro. A confunde a proteção do investidor com a situação do empregado. C ignora o conflito de interesses e atribui aos acionistas a eleição da diretoria, que cabe em geral ao conselho.]),
))
