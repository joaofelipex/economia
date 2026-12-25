#import "../estilo.typ": *
== Módulo 1 --- Características dos instrumentos de ações

#objetivos[
- Explicar o que significa ser dono de um direito residual e quais direitos econômicos e políticos o acompanham.
- Distinguir ações ordinárias e preferenciais e prever quem recebe quanto em cada tipo de preferencial.
- Avaliar o efeito de cláusulas de resgate, recompra pelo emissor e conversão sobre risco e preço.
- Descrever as formas de investir em empresas estrangeiras, sobretudo por recibos de depósito.
- Comparar ações negociadas em bolsa com participações em empresas de capital fechado.
]

=== 1.1 O que a ação concede

Uma empresa se financia com capital de dois tipos. O credor empresta e recebe, em contrato, juros e principal em datas certas. O acionista entrega dinheiro sem prazo e sem promessa de pagamento, e por isso adquire um *direito residual* (#emph[residual claim]): fica com tudo o que sobra depois de fornecedores, empregados, governo e credores. Se sobra muito, o ganho é dele; se não sobra nada, ele não tem o que cobrar.

#definicao("ação")[
Título que representa uma fração do capital próprio (#emph[equity]) de uma sociedade. Não vence, não obriga a empresa a distribuir dinheiro e dá ao titular uma parcela dos resultados e do patrimônio remanescente, além dos direitos políticos previstos no estatuto.
]

Três características jurídicas tornam o contrato viável para quem aplica pouco dinheiro em muitas empresas. A primeira é a *responsabilidade limitada* (#emph[limited liability]): a perda máxima é o valor investido, porque os credores da sociedade não alcançam os bens pessoais do sócio. A segunda é a transferibilidade, que permite sair do investimento vendendo a ação a outra pessoa, sem dissolver a empresa. A terceira é o prazo indeterminado, que dá à companhia capital permanente. Uma consequência importante para a avaliação é que o acionista só recupera seu dinheiro por dois caminhos: distribuições feitas pela empresa ou venda no mercado.

Os direitos do acionista costumam ser separados em dois grupos. Os *direitos econômicos* (#emph[cash flow rights]) incluem o recebimento de dividendos quando declarados e a parcela do patrimônio na liquidação. Os *direitos de voto* (#emph[voting rights]) incluem eleger conselheiros e aprovar mudanças relevantes, como fusões e alterações do estatuto. Algumas jurisdições acrescentam o *direito de preferência* (#emph[preemptive right]), pelo qual o acionista atual pode subscrever novas ações na proporção que já possui e assim evitar a diluição.

Convém fixar também quatro contagens de ações, porque elas aparecem em todos os cálculos por ação:

#table(columns: (1.1fr, 2.2fr),
  table.header([Contagem], [Significado]),
  [Autorizadas (#emph[authorized])], [Número máximo que o estatuto permite emitir sem nova aprovação],
  [Emitidas (#emph[issued])], [Já vendidas ou entregues a investidores em algum momento],
  [Em tesouraria (#emph[treasury])], [Emitidas e recompradas pela empresa; não votam nem recebem dividendos],
  [Em circulação (#emph[outstanding])], [Emitidas menos as que estão em tesouraria; é a base do lucro por ação])

=== 1.2 Ações ordinárias

A *ação ordinária* (#emph[common share]) reúne o direito residual e o voto. Ela participa sem limite do crescimento da empresa, recebe dividendos apenas quando o conselho os declara e fica no último lugar da fila na liquidação. A ausência de dividendo não é inadimplência: o conselho pode suspender a distribuição por anos sem que isso dê ao acionista o direito de pedir falência.

As ordinárias podem trazer cláusulas adicionais. A ação ordinária *resgatável pelo emissor* (#emph[callable common share]) dá à empresa o direito de recomprá-la a preço fixado. A empresa tende a exercer o direito quando o mercado está acima desse preço, de modo que o investidor perde parte da alta; em troca, exige preço de compra menor. A ordinária *com opção de venda* (#emph[putable common share]) faz o contrário: o investidor pode devolvê-la por um preço mínimo combinado, o que limita a perda e aumenta o preço que ele aceita pagar.

#proposicao("quem tem a opção")[
Toda cláusula de opção beneficia quem pode exercê-la. Opção da empresa (#emph[call]) reduz o valor do título para o investidor e aumenta o retorno exigido. Opção do investidor (#emph[put] ou conversão) aumenta o valor do título e reduz o retorno exigido. A regra vale para ações ordinárias, preferenciais e títulos de dívida.
]

=== 1.3 Ações preferenciais

A *ação preferencial* (#emph[preferred share], ou #emph[preference share]) é um híbrido. Como a dívida, costuma pagar valor fixo, calculado sobre o valor de face (#emph[par value]), e não participa do crescimento. Como a ação, não obriga a empresa a pagar, geralmente não vence e recebe depois dos credores. A preferência é de ordem: nenhum dividendo vai para as ordinárias enquanto o dividendo preferencial do período não for pago, e na liquidação o valor de face das preferenciais vem antes das ordinárias. Em regra, a preferencial não vota, embora muitos estatutos devolvam o voto quando os dividendos ficam atrasados por certo número de períodos.

==== Cumulativas e não cumulativas

Na *preferencial cumulativa* (#emph[cumulative preferred]), os dividendos não pagos se acumulam como *dividendos em atraso* (#emph[dividends in arrears]) e precisam ser quitados por inteiro antes de qualquer pagamento às ordinárias. Na não cumulativa, o que não foi declarado em um ano se perde. O atraso acumulado não rende juros, salvo previsão expressa, e não aparece como passivo no balanço enquanto não é declarado; é divulgado em nota.

#exemplo("dividendos em atraso")[
A fictícia Serra Azul tem 500.000 preferenciais com face de \$~50 e dividendo de 6% ao ano, além de 2.000.000 de ordinárias. Ela não pagou dividendos nos dois últimos anos e agora vai distribuir \$~7,2 milhões.

- Dividendo preferencial por ação: $"50" times "0,06" = "3,00"$. Total por ano: $"500.000" times "3,00"$ = \$~1,5 milhão.
- *Se cumulativa*: a empresa deve dois anos atrasados e o ano corrente, $3 times "1,5" = "4,5"$ milhões. Restam 2,7 milhões, ou \$~1,35 por ordinária.
- *Se não cumulativa*: paga só o ano corrente, 1,5 milhão. Restam 5,7 milhões, ou \$~2,85 por ordinária.

A cláusula transferiu \$~3 milhões dos ordinaristas para os preferencialistas. Por isso, com tudo o mais igual, a cumulativa vale mais e tem rendimento exigido menor que a não cumulativa.
]

==== Participativas e não participativas

A *preferencial participativa* (#emph[participating preferred]) recebe o dividendo fixo e ainda uma parcela adicional quando o lucro supera um patamar definido, ou uma parte do excedente na liquidação. A não participativa se limita ao dividendo fixo e ao valor de face. A cláusula participativa é mais frequente em empresas jovens e arriscadas, pois compensa o investidor pelo risco com uma parte da alta; é comum em rodadas de capital de risco.

#exemplo("partilha na venda da empresa")[
Uma empresa fechada é vendida e sobram \$~100 milhões depois das dívidas. Há 500.000 preferenciais com face de \$~50 e 2.000.000 de ordinárias. No contrato participativo, a preferencial recebe a face e depois divide o restante em igualdade com as ordinárias, ação por ação.

#table(columns: (1.6fr, 1fr, 1fr),
  table.header([], [Não participativa], [Participativa]),
  [Valor de face às preferenciais], [\$~25 milhões], [\$~25 milhões],
  [Parte no excedente de \$~75 milhões], [zero], [$20%$, ou \$~15 milhões],
  [Total por preferencial], [\$~50], [\$~80],
  [Total por ordinária], [\$~37,50], [\$~30])

A fração de 20% vem de $"500.000"\/"2.500.000"$. A participação aumentou o recebimento da preferencial em 60% e reduziu o da ordinária em 20%.
]

==== Conversíveis, resgatáveis e com opção de venda

A *preferencial conversível* (#emph[convertible preferred]) pode ser trocada por um número fixo de ordinárias, a *razão de conversão* (#emph[conversion ratio]). O investidor recebe dividendo maior que o da ordinária, tem prioridade e guarda a chance de participar da valorização. O *valor de conversão* é a razão multiplicada pelo preço corrente da ordinária. Com face de \$~50 e razão de 1,6, o preço de conversão implícito é $"50"\/"1,6"$ = \$~31,25; se a ordinária está a \$~35, a conversão vale $"1,6" times "35"$ = \$~56. O preço de mercado da conversível tende a ficar no mínimo próximo do maior entre dois valores: o de uma preferencial comum e o de conversão.

A *preferencial resgatável* (#emph[callable] ou #emph[redeemable preferred]) pode ser recomprada pela empresa a preço definido. O resgate é atraente quando os juros caem, pois a empresa refinancia mais barato, justamente quando o investidor gostaria de manter o papel. A preferencial *com opção de venda* (#emph[putable] ou #emph[retractable]) dá ao investidor o direito de devolvê-la. Há ainda a preferencial de *taxa ajustável*, cujo dividendo acompanha uma referência de mercado e por isso tem preço menos sensível aos juros.

#atencao[
O nome "preferencial" se refere à ordem de recebimento, não à qualidade do investimento nem à superioridade do retorno esperado. Em uma empresa que cresce muito, a ordinária ganha mais, porque a preferencial comum tem teto. Também não confunda atraso com inadimplência: deixar de declarar o dividendo preferencial faz o valor se acumular, se a ação for cumulativa, ou se perder, se não for; em nenhum dos casos o investidor pode executar a empresa.
]

=== 1.4 Risco e retorno entre as classes

A figura mostra a divisão do valor em uma liquidação com dívida de \$~60 milhões e preferenciais não participativas de \$~40 milhões. O credor tem ganho limitado e prioridade; o preferencialista ocupa a faixa do meio, também com teto; o ordinarista começa a receber só acima de \$~100 milhões e fica com cada unidade adicional.

#fig("05_acoes/figuras/prioridade", [Recebimento de cada classe conforme o valor da empresa na liquidação. A dívida é de \$~60 milhões e o valor de face das preferenciais, de \$~40 milhões.])

O formato do ganho determina o risco. A ordinária tem o retorno mais variável, porque absorve primeiro as perdas e sozinha a alta. Exige, portanto, o maior retorno esperado. A preferencial tem retorno menos variável, parte maior dele vem do dividendo, e o preço reage às taxas de juros como o de um título longo. Dentro de cada classe, a opção do investidor reduz o risco e a opção da empresa o aumenta:

#table(columns: (1.35fr, 1fr, 1fr, 1.2fr),
  table.header([Característica], [Dívida], [Preferencial], [Ordinária]),
  [Pagamento periódico], [Juros contratuais], [Dividendo fixo, discricionário], [Dividendo variável, discricionário],
  [Dedução tributária para a empresa], [Em geral, sim], [Em geral, não], [Não],
  [Prazo], [Definido], [Em geral, perpétuo], [Perpétuo],
  [Ordem na liquidação], [Primeira], [Intermediária], [Última],
  [Voto], [Não], [Em geral, não], [Em geral, sim],
  [Participação na alta], [Não], [Só se participativa ou conversível], [Ilimitada],
  [Retorno esperado], [Menor], [Intermediário], [Maior])

#prova[
Uma cobrança típica pede para ordenar classes por risco ou retorno exigido. Raciocine em duas etapas: ordinária é mais arriscada que preferencial; depois, resgatável pelo emissor é mais arriscada que a versão simples, e a versão com opção de venda é a menos arriscada. Assim, na comparação entre preferenciais de um mesmo emissor, a de menor risco é a cumulativa com opção de venda, e a de maior risco, a não cumulativa e resgatável pelo emissor.
]

=== 1.5 Investimento em ações estrangeiras e recibos de depósito

Comprar ações diretamente em outro país envolve conta em corretora local, moeda estrangeira, regras tributárias, custódia e, às vezes, limites à participação de não residentes. O instrumento criado para contornar parte dessas dificuldades é o *recibo de depósito* (#emph[depositary receipt], DR): um banco depositário compra e guarda as ações no país de origem e emite, em outro mercado, recibos que representam essas ações. O recibo é negociado e liquidado como um papel local, na moeda local, e o banco converte e repassa os dividendos, descontando tarifa.

#table(columns: (1.1fr, 2.4fr),
  table.header([Forma], [Características]),
  [DR patrocinado (#emph[sponsored])], [A empresa participa do programa, presta informações e o detentor costuma ter voto, exercido por instrução ao depositário],
  [DR não patrocinado (#emph[unsponsored])], [Criado sem participação da empresa; o banco depositário geralmente retém o voto],
  [ADR (#emph[American depositary receipt])], [Denominado em dólar e negociado nos Estados Unidos; os níveis II e III têm listagem em bolsa e exigências maiores de divulgação, e o nível III permite captar dinheiro novo por oferta pública],
  [GDR (#emph[global depositary receipt])], [Emitido fora do país da empresa e fora dos Estados Unidos, com frequência em Londres ou Luxemburgo; em geral denominado em dólar],
  [Ação registrada global (#emph[global registered share])], [A mesma ação ordinária negociada em várias bolsas e moedas, sem recibo intermediário],
  [Cesta de DRs listados (#emph[basket of listed depositary receipts])], [Fundo negociado em bolsa que reúne vários recibos])

O preço de um recibo é ancorado por arbitragem ao preço da ação de origem. A *paridade* é o preço local convertido, multiplicado pelo número de ações por recibo.

#exemplo("paridade de um recibo")[
Cada recibo da fictícia Minera Andina representa quatro ações. A ação custa 62 pesos no mercado de origem e a taxa é de 20 pesos por dólar.

$ "paridade" = (4 times "62") / "20" = "12,40" "dólares" $

Se o recibo é negociado a \$~12,90, o prêmio é $"12,90"\/"12,40" - 1 = "4,03%"$. Havendo livre conversão, o arbitrador compraria quatro ações, entregaria ao depositário, receberia um recibo e o venderia com lucro de \$~0,50 antes de custos. Prêmios persistentes indicam barreiras à conversão, custos ou fuso horário entre os mercados.
]

#atencao[
O recibo elimina a inconveniência de negociar em outra moeda, mas não o risco cambial. Se o peso se desvaloriza 10% e a ação não muda no mercado de origem, a paridade em dólar cai na mesma proporção. O risco econômico continua sendo o da empresa e o da sua moeda.
]

=== 1.6 Ações negociadas em bolsa e participações em empresas fechadas

A *ação pública* (#emph[public equity]) está listada, pode ser comprada por qualquer investidor e tem preço observado a cada instante. A participação em *empresa fechada* (#emph[private equity], em sentido amplo) é colocada de forma privada junto a fundos, instituições e pessoas qualificadas, sem oferta ao público. Isso muda quase todas as propriedades do investimento.

#table(columns: (1.1fr, 1.5fr, 1.5fr),
  table.header([Aspecto], [Pública], [Fechada]),
  [Liquidez], [Alta para ações grandes; venda em dias], [Baixa; venda negociada, sujeita a restrições],
  [Preço], [Contínuo e observável], [Estimado por avaliação; última rodada ou modelo],
  [Informação], [Divulgação periódica obrigatória], [Limitada e contratual],
  [Custos de conformidade], [Altos], [Menores],
  [Foco da gestão], [Pressão de resultado trimestral], [Permite horizonte mais longo],
  [Governança], [Conselho, regras da bolsa e regulador], [Sócios concentrados com influência direta; muitas vezes acordo de acionistas],
  [Direitos do investidor], [Padronizados], [Negociados caso a caso],
  [Prazo típico], [Livre], [Vários anos, até um evento de saída])

As estratégias mais comuns com empresas fechadas são o *capital de risco* (#emph[venture capital]), que financia empresas nascentes; o *capital de expansão* (#emph[growth equity]), para empresas já com receita que querem crescer; e a *compra alavancada* (#emph[leveraged buyout], LBO), em que um grupo adquire a empresa usando muita dívida. Quando o comprador é a própria administração, fala-se em #emph[management buyout] (MBO). Uma companhia listada também pode vender um bloco de ações em negociação privada, normalmente com desconto, em uma operação chamada #emph[private investment in public equity] (PIPE).

A fronteira é atravessada nos dois sentidos. A empresa fechada vira pública por oferta inicial, listagem direta ou fusão com uma companhia veículo já listada. A companhia aberta volta a ser fechada (#emph[going private]) quando um grupo compra todas as ações em circulação e cancela o registro. Quem compra uma participação fechada exige retorno esperado maior ou, de modo equivalente, paga menos por ela, por causa da iliquidez e da informação escassa.

#mercado[
No Brasil, as ordinárias são identificadas pela sigla ON e as preferenciais pela sigla PN. O modelo local nem sempre lembra a preferencial do texto: muitas PN brasileiras têm dividendo variável e vantagem de prioridade ou de valor mínimo, e são negociadas como substitutas sem voto das ON. A Lei das S.A. limita as preferenciais sem voto ou com voto restrito a 50% do total de ações. Os recibos de empresas estrangeiras negociados na B3 são os BDRs. Nada disso é cobrado na prova.
]

#prova[
Fique atento a três pares de afirmações trocadas. Primeiro, dividendo preferencial é obrigação contratual (errado) versus prioridade sobre o ordinário (certo). Segundo, DR não patrocinado dá voto ao investidor (errado) versus voto retido pelo depositário (certo). Terceiro, empresa fechada tem custos de divulgação maiores (errado) versus governança concentrada e menor transparência (certo).
]

#resumo[
- A ação dá direito ao que sobra, com responsabilidade limitada e sem vencimento.
- Direitos econômicos e direitos de voto podem ser combinados de maneiras diferentes entre classes.
- Preferenciais recebem antes das ordinárias, em geral um valor fixo, e raramente votam.
- Cumulativas acumulam atrasos; participativas dividem a alta; conversíveis podem virar ordinárias.
- Opção da empresa diminui o preço do título; opção do investidor aumenta.
- A ordinária é a classe mais arriscada e com maior retorno esperado; a resgatável é mais arriscada que a com opção de venda.
- Recibos de depósito facilitam o acesso a ações estrangeiras, mas mantêm o risco da empresa e o cambial.
- Empresas fechadas têm menos liquidez e transparência, governança concentrada e horizonte mais longo.
]

#questoes((
  (q: [Uma empresa tem 200.000 preferenciais cumulativas com face de \$~100 e dividendo anual de 7%, e 1.000.000 de ordinárias. Ela não distribuiu nada no ano passado e agora pagará \$~5 milhões no total. O dividendo por ordinária será mais próximo de:],
   a: [\$~2,20.], b: [\$~3,60.], c: [\$~5,00.], r: "A",
   e: [O dividendo preferencial é de $"200.000" times 7$ = \$~1,4 milhão ao ano. Com um ano em atraso mais o corrente, são \$~2,8 milhões; restam \$~2,2 milhões para 1.000.000 de ordinárias. B ignora o atraso, como se a ação fosse não cumulativa. C esquece as preferenciais.]),
  (q: [Entre preferenciais do mesmo emissor, com o mesmo dividendo e a mesma face, o investidor aceitará o menor rendimento na que for:],
   a: [não cumulativa e resgatável pelo emissor.], b: [cumulativa e resgatável pelo emissor.], c: [cumulativa e com opção de venda para o investidor.], r: "C",
   e: [Rendimento menor corresponde a preço maior, ou seja, às cláusulas mais favoráveis ao investidor: acumulação dos atrasos e direito de devolver a ação. Em B a opção pertence à empresa e reduz o valor. A reúne as duas condições desfavoráveis e exige o maior rendimento.]),
  (q: [O detentor de um recibo de depósito não patrocinado, em comparação com o de um patrocinado, tem maior probabilidade de:],
   a: [ficar protegido da variação cambial.], b: [não exercer o voto das ações subjacentes.], c: [receber informações diretamente da empresa.], r: "B",
   e: [No programa não patrocinado a empresa não participa e o banco depositário costuma reter o voto. A está errada porque nenhum recibo elimina o risco cambial. C descreve o programa patrocinado.]),
  (q: [Um recibo representa cinco ações, negociadas no país de origem a 36 coroas. A taxa é de 9 coroas por dólar e o recibo custa \$~19,00. Desconsiderando custos, o recibo está:],
   a: [com desconto de 5,0% sobre a paridade.], b: [na paridade.], c: [com prêmio de 5,3% sobre a paridade.], r: "A",
   e: [A paridade é $5 times 36\/9$ = \$~20,00, e $"19"\/"20" - 1 = -"5,0%"$. B aceitaria o preço como correto sem fazer a conversão. C inverte a divisão, $"20"\/"19" - 1 = "5,3%"$, e troca o sinal: o recibo está mais barato que as ações, não mais caro.]),
  (q: [A responsabilidade limitada do acionista significa que:],
   a: [a perda máxima é o valor aplicado na ação.], b: [os dividendos preferenciais são garantidos.], c: [os credores recebem no máximo o valor de face da dívida.], r: "A",
   e: [O patrimônio pessoal do acionista não responde pelas dívidas da empresa. B é falsa: dividendo depende de declaração. C trata do limite de ganho do credor, que decorre do contrato de dívida e não da responsabilidade do acionista.]),
  (q: [Uma preferencial conversível tem face de \$~80 e razão de conversão de 2,5. A ordinária está a \$~30 e uma preferencial idêntica, sem conversão, vale \$~78. O menor preço razoável para a conversível é mais próximo de:],
   a: [\$~75.], b: [\$~78.], c: [\$~80.], r: "B",
   e: [O valor de conversão é $"2,5" times 30$ = \$~75, menor que o valor como preferencial comum, \$~78. O investidor nunca é obrigado a converter, logo o piso é o maior dos dois. A usa o valor de conversão mesmo sendo o menor. C usa a face, que não determina o preço de mercado.]),
  (q: [Em relação a uma companhia listada, a empresa de capital fechado apresenta, mais provavelmente:],
   a: [maior facilidade de saída para o investidor minoritário.], b: [preços atualizados continuamente.], c: [administradores com maior liberdade para decisões de longo prazo.], r: "C",
   e: [Sem cobrança trimestral do mercado e com poucos sócios, a gestão pode aceitar investimentos de retorno demorado. A e B descrevem vantagens da ação listada: liquidez e preço observável.]),
  (q: [A cláusula participativa em uma preferencial é mais comum em empresas:],
   a: [maduras, com dividendo estável, porque reduz o custo de capital.], b: [jovens e arriscadas, porque oferece ao investidor parte da alta.], c: [em liquidação, porque substitui a prioridade sobre as ordinárias.], r: "B",
   e: [A participação compensa o investidor que assume risco elevado e não se contenta com pagamento fixo. Empresas maduras (A) conseguem vender preferenciais simples. Em C há erro de conceito: a participação se soma à prioridade, não a substitui.]),
  (q: [Se um investidor quer a classe com maior retorno esperado e aceita o maior risco dentro de um mesmo emissor, a escolha mais adequada é a:],
   a: [preferencial participativa.], b: [ordinária com opção de venda.], c: [ordinária resgatável pelo emissor.], r: "C",
   e: [Ordinárias são mais arriscadas que preferenciais, e a opção de recompra pela empresa aumenta o risco para o investidor, que por isso exige mais retorno. B limita a perda e reduz o retorno exigido. A tem prioridade e parte da remuneração fixa.]),
))
