#import "../estilo.typ": *

== Módulo 17 --- Securitização

#objetivos[
- Explicar como um conjunto de créditos ilíquidos se transforma em títulos negociáveis.
- Identificar cada participante da operação, o que ele faz e de onde vem sua remuneração.
- Entender por que a venda efetiva dos créditos a uma entidade separada muda o risco e o custo da captação.
- Enumerar os ganhos para emissores, investidores e economia, e também os riscos que a estrutura cria.
- Distribuir caixa e perdas entre as classes de títulos de uma cascata de pagamentos.
]

=== 17.1 A ideia

Um banco concede milhares de financiamentos de automóveis. Cada contrato é pequeno, difícil de vender e fica anos no balanço, consumindo capital. O banco pode reunir esses contratos, vendê-los a uma entidade criada só para isso e deixar que ela emita títulos pagos com as parcelas dos motoristas. O banco recebe caixa hoje e volta a emprestar. O investidor passa a deter um título negociável, com risco diluído entre milhares de devedores.

#definicao("securitização")[
Processo (#emph[securitization]) em que ativos que geram fluxo de caixa são transferidos do originador para uma entidade legal separada, a qual emite títulos cujo pagamento depende desses ativos. Os títulos recebem o nome geral de *títulos lastreados em ativos* (#emph[asset-backed securities], ABS). Quando o lastro é imobiliário, recebem o nome de *títulos lastreados em hipotecas* (#emph[mortgage-backed securities], MBS).
]

Os ativos que servem de lastro são chamados de *colateral* ou conjunto securitizado (#emph[securitized collateral], #emph[collateral pool]). Podem ser hipotecas, financiamentos de veículos, recebíveis de cartão, empréstimos a empresas, contratos de energia solar e outros direitos com fluxo razoavelmente previsível. Bens físicos parados não servem diretamente; o que se securitiza é o direito de receber.

A estrutura mais simples é a de *repasse* (#emph[pass-through]): há uma única classe, e cada investidor recebe uma fração proporcional do que o conjunto paga, depois das taxas. Estruturas mais elaboradas dividem os direitos em classes com prioridades diferentes, as *tranches* (#emph[tranches]).

=== 17.2 Os participantes

#fig("06_renda_fixa/figuras/p3_securitizacao_partes", [Participantes e fluxos de uma securitização típica. O dinheiro dos devedores chega aos investidores por meio da entidade emissora.])

#table(columns: (1fr, 1.7fr),
  table.header([Participante], [Função]),
  [Devedor (#emph[borrower])], [Tomou o empréstimo original e paga parcelas. Em geral, continua a tratar com a mesma instituição],
  [Originador (#emph[originator])], [Concedeu o crédito. Define os critérios de aprovação],
  [Vendedor (#emph[seller], #emph[depositor])], [Transfere os créditos à entidade emissora. Muitas vezes é o próprio originador],
  [Entidade de propósito específico (#emph[special purpose entity], SPE, ou #emph[special purpose vehicle], SPV)], [Compra os créditos e emite os títulos. Não tem outros negócios nem outras dívidas. Assume com frequência a forma de #emph[trust]],
  [#emph[Servicer]], [Cobra as parcelas, trata atrasos, recupera garantias e repassa o caixa, em troca de uma taxa sobre o saldo],
  [Agente fiduciário (#emph[trustee])], [Guarda os ativos, distribui os pagamentos conforme o contrato e defende os investidores],
  [Estruturador e distribuidor (#emph[underwriter])], [Desenha as classes e coloca os títulos no mercado],
  [Provedores de reforço e agências de rating], [Dão garantias externas e avaliam o risco de cada classe],
)

O #emph[servicer] merece atenção especial. O caixa depende da qualidade da cobrança, e a saída de um #emph[servicer] em dificuldade pode atrasar pagamentos, mesmo com devedores saudáveis. Por isso os contratos preveem um substituto (#emph[backup servicer]).

==== Venda efetiva e separação da falência

A peça jurídica que sustenta a operação é a *venda efetiva* (#emph[true sale]). Os créditos deixam de pertencer ao originador. Se ele quebrar, seus credores não alcançam os ativos da SPE, que por isso é descrita como *isolada da falência* (#emph[bankruptcy-remote]). A separação permite que o investidor avalie os créditos pelo que são, sem depender da saúde do originador.

Compare com uma dívida garantida comum. Nela, a empresa continua dona do ativo, o credor tem uma garantia sobre ele, e a falência da empresa pode suspender ou atrasar a execução. O rendimento exigido reflete, em primeiro lugar, o crédito da empresa.

#proposicao("por que uma SPE pode captar mais barato do que o originador")[
Se a transferência é uma venda efetiva, o risco dos títulos depende da qualidade do conjunto, dos reforços e da estrutura, e deixa de depender da nota do originador. Um originador de grau especulativo com bons créditos pode, assim, dar origem a títulos de nota mais alta do que a sua.
]

#exemplo("custo de captação com e sem a estrutura")[
A Finansol, financeira de nota BB, tem \$~400 milhões em financiamentos de equipamentos. Se emitir dívida própria, paga 8,5%. Como alternativa, vende os créditos a uma SPE, que emite três classes.

#table(columns: (1.2fr, 1fr, 1fr, 1fr),
  table.header([Classe], [Parcela], [Valor (\$~mi)], [Cupom]),
  [A (sênior)], [85%], [340], [5,0%], [B (mezanino)], [10%], [40], [7,0%], [C (residual, retida)], [5%], [20], [sem cupom fixo],
)

+ Juros anuais das classes vendidas: $340 times "5,0%" + 40 times "7,0%" = 17 + "2,8" = "19,8"$ milhões.
+ Custo médio: $"19,8"\/380 = "5,21%"$.
+ Captar os mesmos 380 com dívida própria custaria $380 times "8,5%" = "32,3"$ milhões.
+ Economia bruta: $"32,3" - "19,8" = "12,5"$ milhões por ano. Com custos de estrutura de 0,4% ao ano sobre 400, ou 1,6 milhão, a economia líquida é de 10,9 milhões.

O risco não desapareceu. Parte dele ficou concentrada na classe C, que a Finansol reteve e que absorve as primeiras perdas.
]

=== 17.3 Quem ganha com isso

==== Emissores

O originador vende créditos e *recicla o capital*. Pode originar mais com a mesma base de depósitos e capital, cobrar taxas de originação e de cobrança e reduzir o descasamento entre ativos longos e captações curtas. Para bancos, a transferência de risco significativa pode *reduzir a exigência de capital regulatório*. Em um exemplo simples, uma carteira de \$~400 milhões com ponderação de risco de 75% e exigência de 8% consome $400 times "0,75" times "0,08" = 24$ milhões de capital, parte dos quais é liberada com a venda. O originador obtém ainda uma fonte de recursos adicional, que pode custar menos do que a dívida própria.

==== Investidores

O investidor passa a ter acesso a créditos que não conseguiria originar nem avaliar um a um, com diversificação ampla. Pode escolher a classe com prazo e risco adequados ao seu mandato: uma seguradora compra a sênior longa, um fundo especializado compra a residual. A negociação em mercado secundário dá liquidez, embora desigual entre classes.

==== Economia e mercados

A securitização aproxima poupadores e tomadores com menos intermediação de balanço, o que tende a reduzir o custo do crédito e aumentar sua oferta. Transforma ativos ilíquidos em títulos com preço observável, o que melhora a informação disponível. Distribui o risco entre muitos participantes, em vez de concentrá-lo nos bancos.

#table(columns: (auto, 1fr, 1fr),
  table.header([Quem], [Benefício], [Contrapartida]),
  [Emissor], [Capital reciclado, receita de taxas, captação diversificada], [Custos de estrutura, retenção de parte do risco],
  [Investidor], [Acesso, diversificação, escolha de prazo e risco], [Pré-pagamento, crédito, complexidade e menor liquidez em crises],
  [Economia], [Mais crédito, preço observável, risco disperso], [Incentivos fracos na originação e interligação entre instituições],
)

==== Os riscos da própria estrutura

Os investidores assumem dois riscos principais. O *risco de momento* (#emph[timing risk]) nasce da incerteza sobre quando o principal volta, tema do módulo 19. O *risco de crédito* nasce dos defaults no conjunto. A eles se somam a complexidade e a dependência de modelos.

Há também um problema de incentivos. Quem origina para vender pode afrouxar os critérios de aprovação, porque a perda ficará com outro. Esse *risco moral* (#emph[moral hazard]) contribuiu para a deterioração das hipotecas antes da crise de 2008. A resposta regulatória em várias jurisdições foi a *retenção de risco* (#emph[risk retention]): nos Estados Unidos e na União Europeia, a regra geral exige que o securitizador mantenha interesse econômico de pelo menos 5%, com exceções definidas em norma.

#atencao[
Securitizar não elimina o risco de crédito do conjunto; redistribui esse risco. A soma das perdas das classes é igual à perda dos créditos, descontados os reforços. O que muda é quem perde primeiro e por quanto tempo cada classe fica exposta.
]

=== 17.4 A cascata de pagamentos

O contrato define a *cascata* (#emph[waterfall]), a ordem em que o caixa recebido é distribuído. Em geral, há uma ordem para os juros, outra para o principal, e as perdas seguem o caminho inverso.

+ Taxas do agente fiduciário e do #emph[servicer].
+ Juros da classe sênior; depois, juros das classes intermediárias.
+ Principal, conforme a regra do contrato. Na regra *sequencial* (#emph[sequential pay]), a classe sênior é amortizada antes das outras. Na *proporcional* (#emph[pro rata]), todas recebem ao mesmo tempo.
+ O que sobra vai para a classe residual, também chamada de capital (#emph[equity tranche] ou #emph[first-loss tranche]).

As perdas são atribuídas de baixo para cima: primeiro a residual, depois a mezanino e por fim a sênior. Essa divisão por prioridade chama-se *tranching de crédito* (#emph[credit tranching]) e é a base da subordinação. A divisão por prazo, o *tranching de tempo* (#emph[time tranching]), redistribui o risco de pré-pagamento.

#exemplo("um ano na vida de uma cascata")[
Um conjunto de \$~500 milhões rende 7,0% ao ano. A SPE emitiu a classe A de \$~400 milhões a 4,5%, a classe B de \$~60 milhões a 6,5% e a classe C, residual, de \$~40 milhões. O #emph[servicer] recebe 0,5% e o agente fiduciário recebe 0,1% do saldo. No ano, os devedores pagam \$~50 milhões de principal, e há perdas de \$~8 milhões. Para simplificar, os juros são recebidos sobre o saldo inicial.

*Juros.*
+ Receita: $500 times "7,0%" = "35,0"$ milhões.
+ Taxas: $500 times "0,6%" = "3,0"$ milhões. Sobram 32,0.
+ Classe A: $400 times "4,5%" = "18,0"$. Classe B: $60 times "6,5%" = "3,9"$.
+ Excesso: $"32,0" - "18,0" - "3,9" = "10,1"$ milhões.

*Principal e perdas.* O saldo do conjunto cai para $500 - 50 - 8 = 442$. Há dois desenhos possíveis.

#table(columns: (1.6fr, 1fr, 1fr),
  table.header([Saldo ao fim do ano], [Excesso pago à classe C], [Excesso cobre as perdas]),
  [Classe A], [350], [342], [Classe B], [60], [60], [Classe C], [32], [40], [Total], [442], [442],
  [Caixa recebido pela classe C], [10,1], [2,1],
)

No primeiro desenho, a classe C recebe os 10,1 e tem o saldo reduzido em 8 pela perda. No segundo, 8 dos 10,1 são usados para amortizar mais a classe A, e a proteção abaixo dela é recomposta. Nos dois casos, a soma dos saldos das classes é igual ao saldo do conjunto.
]

#exemplo("perdas acumuladas e recuperação de cada classe")[
Na mesma estrutura, suponha que as perdas acumuladas do conjunto cheguem a \$~55 milhões e que o excesso de juros não esteja disponível para cobri-las.

+ A classe C absorve os primeiros \$~40 milhões e é zerada.
+ A classe B absorve os \$~15 milhões seguintes: perde $15\/60 = "25%"$ e recupera 75% do principal.
+ A classe A não perde nada. Ela só seria atingida depois de $40 + 60 = 100$ milhões, ou 20% do conjunto inicial.

O percentual de 20% é a *subordinação* da classe A. Para a classe B, a proteção é de $40\/500 = "8%"$.
]

#prova[
Em contas de cascata, desenhe a pilha com a classe residual embaixo e consuma a perda de baixo para cima. O erro mais comum é ratear a perda proporcionalmente entre as classes. Outro é esquecer as taxas antes de pagar juros. Se o enunciado disser que a classe C é a mais subordinada, ela recebe por último e perde primeiro.
]

=== 17.5 Securitização, dívida garantida e covered bonds

Três caminhos permitem captar recursos com uma carteira de créditos. A tabela ajuda a separar o que muda.

#table(columns: (auto, 1fr, 1fr, 1fr),
  table.header([Aspecto], [Dívida garantida comum], [#emph[Covered bond]], [Securitização]),
  [Onde ficam os ativos], [No balanço do emissor], [No balanço do emissor, separados], [Na SPE, fora do alcance dos credores do originador],
  [Direito do investidor], [Empresa e colateral], [Emissor e conjunto de cobertura], [Somente ativos da SPE e reforços],
  [Classes], [Em geral, uma], [Em geral, uma], [Uma ou várias],
  [Risco de pré-pagamento], [Do emissor], [Do emissor], [Do investidor, conforme a classe],
)

Os #emph[covered bonds] são o tema de abertura do próximo módulo. A diferença essencial já aparece aqui: na securitização, o investidor trocou o direito contra o originador pelo isolamento em relação a ele.

#mercado[
As estruturas brasileiras seguem a mesma lógica com nomes próprios. O fundo de investimento em direitos creditórios (FIDC) emite cotas sênior, mezanino e subordinada. As companhias securitizadoras emitem certificados de recebíveis imobiliários (CRI) e do agronegócio (CRA), com separação patrimonial por regime fiduciário. A Lei 14.430/2022 criou uma disciplina geral para os certificados de recebíveis. Nada disso é cobrado na prova.
]

=== 17.6 Como avaliar uma emissão

Um roteiro de análise segue a ordem do dinheiro. Comece pelo *conjunto*: tipo de crédito, qualidade dos devedores, concentração, idade dos contratos e histórico de perdas. Passe à *originação e cobrança*: critérios, incentivos, parcela retida, capacidade do #emph[servicer]. Depois examine a *estrutura*: ordem de pagamento, reforços, gatilhos que redirecionam o caixa. Verifique a *base jurídica*: venda efetiva e isolamento. Por fim, compare o *preço* com alternativas de prazo e risco parecidos.

A ordem importa porque uma estrutura engenhosa não conserta créditos ruins e correlacionados. A diversificação elimina o risco próprio de cada devedor, mas não o risco comum. Se todos os devedores dependem do preço dos imóveis de uma mesma região, os defaults virão juntos, e as perdas podem subir pela pilha até classes que pareciam seguras.

#resumo[
- Securitização transforma créditos ilíquidos em títulos pagos pelo fluxo desses créditos.
- O vendedor transfere os ativos à SPE, que emite os títulos; o #emph[servicer] cobra e o agente fiduciário protege os investidores.
- A venda efetiva isola os ativos da falência do originador e permite notas superiores à dele.
- Emissores ganham capital, taxas e captação; investidores ganham acesso, diversificação e escolha; a economia ganha oferta de crédito e preço observável.
- Os riscos incluem pré-pagamento, crédito, complexidade e incentivos fracos, estes atenuados pela retenção de risco.
- Na cascata, taxas e juros da sênior vêm primeiro; o residual vem por último.
- As perdas sobem de baixo para cima: residual, mezanino, sênior.
- #emph[Credit tranching] redistribui o risco de crédito; #emph[time tranching] redistribui o risco de pré-pagamento.
]

#questoes((
  (q: [Em uma securitização, a venda efetiva dos créditos à SPE serve principalmente para:],
   a: [garantir que os devedores do conjunto não entrem em default.], b: [transferir ao agente fiduciário a cobrança das parcelas.], c: [isolar os ativos dos credores do vendedor em caso de falência deste.], r: "C",
   e: [A transferência de propriedade torna a SPE isolada da falência do vendedor. A é falsa, pois a estrutura não muda o comportamento dos devedores. B confunde funções: quem cobra é o #emph[servicer].]),
  (q: [A responsabilidade por cobrar parcelas, tratar atrasos e recuperar garantias cabe:],
   a: [ao #emph[servicer].], b: [ao #emph[underwriter].], c: [ao agente fiduciário.], r: "A",
   e: [O #emph[servicer] administra os créditos em troca de uma taxa. O #emph[underwriter] (B) estrutura e distribui os títulos. O agente fiduciário (C) guarda ativos e fiscaliza os pagamentos em nome dos investidores.]),
  (q: [Uma securitização tem classe A de \$~240 milhões, classe B de \$~40 milhões e classe C, mais subordinada, de \$~20 milhões. As perdas acumuladas são de \$~32 milhões, sem outros reforços. A perda da classe B, em percentual do seu principal, é mais próxima de:],
   a: [10,7%.], b: [30,0%.], c: [80,0%.], r: "B",
   e: [A classe C absorve 20, e a classe B absorve 12: $12\/40 = "30%"$. A alternativa A rateia a perda por todas as classes (32/300). A alternativa C ignora a proteção da classe C (32/40).]),
  (q: [Um conjunto de \$~200 milhões rende 8% ao ano. As taxas somam 1% do saldo. A classe sênior é de \$~150 milhões a 5%, e a mezanino é de \$~30 milhões a 7%. Sem perdas, o caixa de juros que resta para a classe residual no ano é mais próximo de:],
   a: [\$~4,4 milhões.], b: [\$~6,4 milhões.], c: [\$~8,5 milhões.], r: "A",
   e: [$16 - 2 - "7,5" - "2,1" = "4,4"$. A alternativa B esquece as taxas ($"16,0" - "9,6" = "6,4"$). A alternativa C esquece as taxas e os juros da mezanino ($"16,0" - "7,5" = "8,5"$).]),
  (q: [Para um banco originador, um benefício da securitização é:],
   a: [a eliminação de qualquer exposição às perdas do conjunto.], b: [a liberação de capital para conceder novos empréstimos.], c: [o aumento da nota de crédito da sua própria dívida.], r: "B",
   e: [A venda dos créditos retira ativos do balanço e recicla capital. A exagera: o banco costuma reter a classe residual ou uma parcela mínima exigida por regra. C confunde a nota dos títulos da SPE com a do banco.]),
  (q: [Uma financeira de grau especulativo vende créditos de boa qualidade a uma SPE, que emite títulos de grau de investimento. Isso é possível porque:],
   a: [a financeira garante os títulos com todo o seu patrimônio.], b: [o agente fiduciário assume as perdas do conjunto.], c: [o risco dos títulos depende do conjunto e da estrutura, e não da nota da financeira.], r: "C",
   e: [A separação legal desvincula os títulos do vendedor. A geraria dependência de uma garantia fraca. B está errada, pois o agente fiduciário protege interesses e não absorve perdas.]),
  (q: [A exigência de que o securitizador mantenha parcela do risco de crédito busca mais diretamente reduzir:],
   a: [o risco moral na concessão dos créditos.], b: [o risco de pré-pagamento dos devedores.], c: [o risco de juros dos investidores.], r: "A",
   e: [Quem fica com parte da perda tem motivo para aprovar bons créditos. O pré-pagamento (B) depende dos devedores e dos juros. O risco de juros (C) depende da duração dos títulos.]),
  (q: [Em comparação com um título garantido emitido diretamente por uma empresa, um título emitido por uma SPE mais provavelmente dá ao investidor:],
   a: [direito contra o originador e contra os ativos.], b: [direito restrito aos ativos da SPE e aos reforços da estrutura.], c: [direito aos lucros futuros do originador.], r: "B",
   e: [Na securitização, o pagamento vem do conjunto e dos reforços. A descreve a dupla garantia dos #emph[covered bonds]. C descreve o direito de um acionista.]),
  (q: [Em uma estrutura sequencial sem perdas, a classe sênior tem saldo de \$~90 milhões, e a mezanino, de \$~30 milhões. O conjunto recebe \$~12 milhões de principal no período. O principal pago à mezanino é mais próximo de:],
   a: [zero.], b: [\$~3 milhões.], c: [\$~6 milhões.], r: "A",
   e: [Na regra sequencial, a mezanino só recebe principal depois de quitada a sênior. A alternativa B usa a regra proporcional ($12 times 30\/120$). A alternativa C divide o valor em partes iguais.]),
))
