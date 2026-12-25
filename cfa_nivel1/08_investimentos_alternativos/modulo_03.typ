#import "../estilo.typ": *
== Módulo 3 --- Capital privado: participações e dívida

#objetivos[
- Diferenciar aquisição alavancada, capital de crescimento e #emph[venture capital] e situar cada estágio de uma empresa.
- Medir a criação de valor em uma aquisição alavancada e separar suas fontes.
- Comparar as formas de saída quanto a preço, prazo, custo e controle.
- Descrever as modalidades de dívida privada e ordená-las por risco e retorno.
- Avaliar o que o capital privado acrescenta a uma carteira e por que a safra importa.
]

=== 3.1 O que é capital privado

Capital privado (#emph[private capital]) é o financiamento obtido fora dos mercados públicos de ações e títulos e dos canais bancários tradicionais. Pode entrar na empresa como participação (#emph[private equity]) ou como dívida (#emph[private debt]). A empresa que recebe os recursos é a investida (#emph[portfolio company]).

Por que uma empresa aceitaria capital mais caro que o da bolsa ou do banco? Porque é jovem demais para ter lucro e garantias, porque passa por uma reestruturação que o mercado trimestral puniria, porque quer sigilo, ou porque precisa de rapidez e de termos sob medida. O investidor cobra por atender a essa necessidade e por aceitar ficar anos sem liquidez.

=== 3.2 Private equity: as três estratégias

==== Aquisição alavancada

Na aquisição alavancada (#emph[leveraged buyout], LBO), o fundo compra o controle de uma empresa madura e financia grande parte do preço com dívida, garantida pelos ativos e pelo caixa da própria empresa comprada. Se a empresa era listada, sai da bolsa. Quando a equipe atual participa da compra, fala-se em #emph[management buyout] (MBO); quando uma equipe de fora assume, em #emph[management buy-in] (MBI).

O alvo típico tem fluxo de caixa estável, pouca dívida, ativos que servem de garantia, posição sólida no mercado e espaço para ganhar eficiência. Os termos da dívida trazem cláusulas restritivas (#emph[covenants]) que limitam novas dívidas, dividendos e vendas de ativos.

O retorno do capital próprio vem de três fontes: crescimento do resultado operacional, aumento do múltiplo de venda e redução da dívida com o caixa gerado.

#exemplo("de onde veio o ganho de uma LBO")[
Um fundo compra a Metalúrgica Quati por 8 vezes o EBITDA de \$60 milhões, ou seja, \$480 milhões, com \$288 milhões de dívida (60%) e \$192 milhões de capital próprio. Cinco anos depois, o EBITDA é de \$80 milhões, a empresa é vendida por 8,5 vezes, \$680 milhões, e a dívida caiu para \$168 milhões.

+ Capital próprio na saída: 680 − 168 = \$512 milhões.
+ MOIC: 512 / 192 = 2,67. TIR: $"2,667"^(1\/5) - 1 = "21,7%"$.
+ Decomposição do ganho de \$320 milhões:
  - crescimento do EBITDA, ao múltiplo de entrada: (80 − 60) × 8 = 160;
  - múltiplo maior: (8,5 − 8) × 80 = 40;
  - redução da dívida: 288 − 168 = 120.

O valor da empresa cresceu apenas 7,2% ao ano, de 480 para 680. A alavancagem transformou isso em 21,7%. Com queda do EBITDA, o mesmo mecanismo destruiria o capital próprio primeiro.
]

#fig("08_investimentos_alternativos/figuras/lbo_valor", [Criação de valor na aquisição da Metalúrgica Quati: do capital próprio investido ao recebido na venda.])

==== Venture capital

O #emph[venture capital] (VC) financia empresas jovens com alto potencial de crescimento, em geral com participação minoritária e forte envolvimento do investidor. A dívida quase não aparece, porque a empresa ainda não tem caixa para pagá-la. O instrumento comum é a ação preferencial conversível, que tem prioridade em caso de liquidação e vira ação ordinária se o negócio der certo.

#table(columns: (1.15fr, 1.6fr, 1.35fr),
  table.header([Estágio], [Situação da empresa], [Uso do dinheiro]),
  [Pré-semente (#emph[pre-seed]) ou anjo (#emph[angel])], [Uma ideia; financiada por fundadores, amigos e investidores-anjo], [Plano de negócios e estudo do mercado],
  [Semente (#emph[seed])], [Produto em desenvolvimento; primeira rodada em que fundos de VC costumam entrar], [Desenvolver o produto e pesquisar clientes],
  [Inicial (#emph[early stage] ou #emph[start-up])], [Produto pronto ou quase, antes da operação comercial plena], [Iniciar produção e vendas],
  [Avançado (#emph[later stage] ou #emph[expansion])], [Já vende e cresce, com ou sem lucro], [Ampliar capacidade, entrar em novos mercados, melhorar o produto],
  [Pré-abertura de capital (#emph[mezzanine-stage financing])], [Prepara a oferta pública], [Ponte até a listagem],
)

Quanto mais cedo o investimento, maiores a incerteza, o prazo e o retorno exigido.

#atencao[#emph[Mezzanine] tem dois sentidos. Em VC, é o *estágio* anterior à abertura de capital. Em dívida privada, é uma *camada* da estrutura de capital, subordinada à dívida sênior.]

#exemplo("rodada, diluição e retorno")[
Um fundo investe \$6 milhões em uma empresa avaliada em \$18 milhões antes do aporte (#emph[pre-money valuation]).

+ Valor depois do aporte (#emph[post-money]): 18 + 6 = \$24 milhões. Participação: 6 / 24 = 25%.
+ Uma rodada posterior vende 20% da empresa a novos investidores. A participação cai para 25% × (1 − 0,20) = 20%.
+ Seis anos depois do primeiro aporte, a empresa é vendida por \$150 milhões. O fundo recebe \$30 milhões.
+ MOIC: 30 / 6 = 5,0. TIR: $5^(1\/6) - 1 = "30,8%"$.

O número impressiona, mas pertence a uma vencedora. Se um fundo faz dez aportes iguais e cinco viram pó, três devolvem o capital, um rende 4 vezes e um rende 12, o múltiplo do conjunto é (0 + 3 + 4 + 12) / 10 = 1,9. Uma única empresa responde por 12 dos 19.
]

==== Capital de crescimento

No capital de crescimento (#emph[growth equity] ou #emph[minority equity investing]), o fundo compra participação minoritária em uma empresa que já funciona e precisa de recursos para expandir, comprar concorrentes ou reestruturar o balanço. O controle permanece com os donos. O risco costuma ser menor que o de VC, porque a empresa já tem receita e clientes, e o uso de dívida é menor do que em uma aquisição alavancada. Uma variante é o aporte privado em empresa listada (#emph[private investment in public equity], PIPE).

=== 3.3 Formas de saída

O retorno só se confirma na saída (#emph[exit]). O fundo tem prazo e o gestor escolhe a rota conforme o mercado, o tamanho da empresa e a pressa.

#table(columns: (1.2fr, 1.4fr, 1.5fr),
  table.header([Rota], [Vantagens], [Limitações]),
  [Venda estratégica (#emph[trade sale])], [Comprador do setor pode pagar por sinergias; liquidação imediata e integral; sigilo; custo menor], [Poucos compradores; administração pode resistir; funcionários temem cortes],
  [Oferta pública inicial (#emph[initial public offering], IPO)], [Potencial de preço alto; visibilidade; o fundo pode manter parte e ganhar na alta], [Cara e lenta; exige divulgação; depende da janela de mercado; prazo de bloqueio das ações],
  [Listagem direta (#emph[direct listing])], [Custa menos: sem subscritores que comprem a emissão], [Sem estabilização de preço; serve a empresas conhecidas],
  [Fusão com SPAC (#emph[special purpose acquisition company])], [Prazo mais curto; preço negociado com uma companhia já listada e com caixa], [Diluição pelos direitos do patrocinador; acionistas podem resgatar; escrutínio regulatório],
  [Venda secundária (#emph[secondary sale])], [Outro fundo compra e continua o trabalho; rápida], [Sem sinergias, o preço tende a ser menor que o da venda estratégica],
  [Recapitalização (#emph[recapitalization])], [Empresa toma dívida e paga dividendo; o fundo recebe caixa e mantém o controle], [Não é saída completa; aumenta a alavancagem],
  [Baixa ou liquidação (#emph[write-off])], [Encerra o esforço e libera a equipe], [Perda reconhecida; afeta a reputação],
)

=== 3.4 Risco e retorno do private equity

O investidor espera ganhar mais do que na bolsa por três razões: iliquidez, alavancagem e trabalho ativo sobre a empresa. A evidência depende da seleção do gestor, do período e da forma de medir. Os índices têm os vieses do Módulo 2, e as avaliações de nível 3 fazem a volatilidade parecer menor do que é. Uma comparação honesta usa a bolsa com alavancagem e setor parecidos, e não o índice amplo puro.

Os riscos específicos são: prazo indefinido até a saída, dependência de poucas empresas, dívida alta nas aquisições, falhas frequentes em VC, conflitos sobre taxas e avaliação, e o risco de chamadas de capital em momentos em que o LP está sem liquidez.

=== 3.5 Dívida privada

Dívida privada (#emph[private debt]) reúne empréstimos e títulos negociados diretamente entre fundo e tomador. O setor cresceu, em parte, porque os bancos passaram a enfrentar exigências de capital maiores para emprestar a empresas médias. No empréstimo direto, os juros costumam ser flutuantes, o que reduz a duração e deixa o credor mais exposto ao risco de crédito do que ao de taxa de juros.

- *Empréstimo direto* (#emph[direct lending]). Um ou poucos fundos emprestam sem intermediação bancária. A dívida costuma ser sênior, garantida e com #emph[covenants]. Se o tomador já é muito endividado, trata-se de um empréstimo alavancado (#emph[leveraged loan]). O fundo também pode tomar emprestado para ampliar o seu próprio retorno.
- *Mezanino* (#emph[mezzanine debt]). Subordinado à dívida sênior e com prioridade sobre as ações. Para compensar, paga juros maiores e costuma trazer participação no ganho (#emph[equity kicker]), por bônus de subscrição ou conversão. Parte dos juros pode ser incorporada ao principal (#emph[payment in kind], PIK).
- *Unitranche.* Combina dívida sênior e subordinada em um único contrato com taxa intermediária. O tomador negocia com um só credor. A posição na ordem de pagamento fica no meio.
- *Dívida em dificuldades* (#emph[distressed debt]). Compra com desconto de títulos de empresas em recuperação ou perto dela. O ganho depende da reestruturação, e o fundo muitas vezes participa ativamente, trocando dívida por ações. Exige competência jurídica e de recuperação de empresas.
- *Dívida de venture* (#emph[venture debt]). Empréstimo a empresas jovens já financiadas por VC, que querem prolongar o caixa sem diluir os sócios. Como faltam garantias, inclui bônus de subscrição.

Fundos de dívida imobiliária e de infraestrutura fazem o mesmo com garantia nos ativos.

#exemplo("taxa de uma unitranche e retorno do mezanino")[
*Unitranche.* Uma empresa poderia tomar 70% do valor como dívida sênior a 8% e 30% como subordinada a 13%. O custo combinado é 0,70 × 8% + 0,30 × 13% = 9,5%. Uma unitranche próxima dessa taxa seria equivalente em custo, com um contrato em vez de dois.

*Mezanino.* Um fundo empresta \$50 milhões por quatro anos, com 10% em dinheiro e 3% incorporados ao saldo, e recebe bônus que valerão \$8 milhões no vencimento. O saldo cresce para $50 times "1,03"^4 = "56,28"$. Os juros em dinheiro são 10% do saldo inicial de cada ano: 5,00, 5,15, 5,30 e 5,46. No ano 4 entram ainda 56,28 e 8,00. A TIR é de 16,0%. Sem os bônus seria 13%, a soma das duas taxas: o bônus de subscrição acrescentou 3 pontos.

*Dívida em dificuldades.* Títulos comprados a 45% do valor de face e recuperados a 70% em dois anos rendem $(70\/45)^(1\/2) - 1 = "24,7%"$. Se a recuperação fosse de 40%, o fundo teria prejuízo mesmo tendo comprado a menos da metade do valor de face.
]

A ordem de risco e retorno acompanha a prioridade no recebimento e a previsibilidade do caixa. Do menor para o maior retorno esperado, de forma esquemática: dívida sênior de infraestrutura e imobiliária, empréstimo direto sênior, unitranche, mezanino, #emph[distressed] e, por fim, #emph[private equity]. As fronteiras são aproximadas. Um #emph[venture debt] arriscado pode render mais do que um mezanino bem garantido.

#table(columns: (1.1fr, 1.3fr, 1.3fr),
  table.header([Aspecto], [Private equity], [Private debt]),
  [Direito], [Propriedade residual], [Contrato com juros e prioridade],
  [Fonte do ganho], [Valor de venda da empresa], [Juros, taxas e, às vezes, participação],
  [Perfil do caixa], [Concentrado na saída], [Distribuído ao longo do contrato],
  [Curva J], [Acentuada], [Mais suave],
  [Ganho máximo], [Aberto], [Limitado, salvo bônus ou conversão],
  [Risco principal], [Valor da empresa e da saída], [Calote e recuperação],
)

=== 3.6 Diversificação e safras

A correlação entre #emph[private equity] e ações listadas é positiva e relevante: ambos dependem de lucros e do apetite por risco, e a saída muitas vezes acontece pela bolsa. O benefício de diversificação existe, mas é menor do que as séries publicadas sugerem. A dívida privada se relaciona com o ciclo de crédito e com ações em crises.

#exemplo("diversificação aparente e real")[
Uma carteira tem 80% em ações listadas, com volatilidade de 16%, e 20% em #emph[private equity].

*Com dados publicados* (volatilidade de 14%, correlação de 0,40):
$ sigma = sqrt("12,8"^2 + "2,8"^2 + 2 times "0,40" times "12,8" times "2,8") = sqrt("200,35") = "14,2%" $

*Com dados ajustados pela suavização* (volatilidade de 25%, correlação de 0,75):
$ sigma = sqrt("12,8"^2 + "5,0"^2 + 2 times "0,75" times "12,8" times "5,0") = sqrt("284,84") = "16,9%" $

No primeiro caso o capital privado parece reduzir o risco da carteira, de 16% para 14,2%. No segundo ele o aumenta, ainda que a carteira fique abaixo da média ponderada das volatilidades, 17,8%. O argumento para investir passa a ser o retorno esperado, e não a queda do risco.
]

*Safra.* O ano em que o fundo faz o primeiro investimento, o #emph[vintage year], condiciona preços de entrada, oferta de crédito e janela de saída. Fundos iniciados em expansões pagam caro e podem ter de vender em recessões. Os iniciados em recessões compram barato e colhem na recuperação. Como ninguém acerta o ciclo com regularidade, o investidor distribui compromissos por vários anos. O programa anual traz um segundo benefício: a partir de certo ponto, as distribuições das safras antigas financiam as chamadas das novas.

Diversifica-se também por estratégia (aquisição, crescimento, VC, dívida), por setor, por região e por gestor. O fundo de fundos entrega isso em um só contrato, com uma camada adicional de taxas.

#prova[
- LBO: empresa *madura*, muita *dívida*, *controle*. VC: empresa *jovem*, pouca dívida, *minoria*. Crescimento: empresa em operação, minoria.
- Recapitalização devolve caixa mas *não* é saída completa.
- Uma venda estratégica costuma alcançar preço maior que uma venda secundária, por causa de sinergias.
- Conversão de participação: *pre-money* + aporte = *post-money*; participação = aporte / *post-money*.
- Diversificar por safra significa investir todos os anos, e não tentar acertar a melhor.
]

#mercado[
Fundos de participações (FIP) concentram o #emph[private equity] local. Na dívida privada, o Fundo de Investimento em Direitos Creditórios (FIDC) compra recebíveis e divide as cotas em subordinadas e seniores, uma forma local de estrutura em camadas. Esse conteúdo não cai na prova.
]

#resumo[
- Capital privado divide-se em participações e dívida, fora dos mercados públicos.
- LBO compra controle de empresas maduras com dívida; o ganho vem de resultado, múltiplo e redução da dívida.
- VC vai da pré-semente à pré-abertura de capital: quanto mais cedo, maior o risco e o retorno exigido.
- Crescimento compra minoria em empresas que já operam.
- As saídas diferem em preço, prazo, custo e sigilo; a recapitalização é parcial.
- Dívida privada inclui empréstimo direto, unitranche, mezanino, dívida em dificuldades e #emph[venture debt].
- O retorno esperado cresce conforme cai a prioridade no recebimento.
- A diversificação é real, mas superestimada pelas avaliações suavizadas.
- Espalhar compromissos por safras reduz o risco de concentrar-se em um mau ano.
]

#questoes((
  (q: [Um fundo compra uma empresa por \$300 milhões, com \$180 milhões de dívida. Quatro anos depois, vende-a por \$360 milhões, com dívida de \$120 milhões. Sem dividendos no caminho, a TIR do capital próprio é mais próxima de:],
   a: [4,7%.], b: [18,9%.], c: [25,0%.], r: "B",
   e: [O capital próprio vai de 120 para 240 e dobra em quatro anos: $2^(1\/4) - 1 = "18,9%"$. A é o crescimento anual do valor da empresa inteira. C divide 100% por quatro anos sem compor.]),
  (q: [Uma empresa concluiu o desenvolvimento do produto e precisa de recursos para iniciar a produção e as vendas. O financiamento é mais provavelmente de estágio:],
   a: [pré-semente.], b: [inicial.], c: [avançado.], r: "B",
   e: [O estágio inicial cobre a passagem do produto pronto para a operação comercial. A pré-semente financia a ideia. O estágio avançado supõe que a empresa já vende e quer expandir.]),
  (q: [Um fundo de #emph[venture capital] paga \$8 milhões por 20% de uma empresa em uma emissão primária. A avaliação #emph[pre-money] é:],
   a: [\$32 milhões.], b: [\$40 milhões.], c: [\$48 milhões.], r: "A",
   e: [#emph[Post-money]: 8 / 0,20 = 40. #emph[Pre-money]: 40 − 8 = \$32 milhões. B é o valor depois do aporte. C soma o aporte duas vezes.]),
  (q: [Um fundo precisa encerrar por completo uma posição, em pouco tempo e com pouca divulgação, e há concorrentes interessados na empresa. A rota mais adequada é:],
   a: [oferta pública inicial.], b: [recapitalização.], c: [venda estratégica.], r: "C",
   e: [A venda a um comprador do setor liquida tudo de uma vez, com sigilo e possível prêmio por sinergias. O IPO é lento, público e deixa ações bloqueadas. A recapitalização mantém o fundo como dono.]),
  (q: [Em uma recapitalização para pagamento de dividendos, o efeito mais provável é que:],
   a: [a empresa fique mais endividada e o fundo continue no controle.], b: [a empresa fique menos endividada e o fundo receba caixa.], c: [o fundo transfira o controle a outro fundo e receba caixa.], r: "A",
   e: [A empresa toma dívida para pagar os sócios, e o fundo mantém as ações. B inverte o efeito sobre a dívida. C descreve a venda secundária.]),
  (q: [Em relação à dívida sênior da mesma empresa, a dívida mezanino mais provavelmente apresenta:],
   a: [prioridade maior e juros menores.], b: [prioridade menor e possível participação no capital.], c: [prioridade menor e juros menores.], r: "B",
   e: [O mezanino é subordinado e compensa o risco com juros maiores e bônus ou conversão. A inverte as duas coisas. C acerta a prioridade, mas ninguém aceitaria mais risco por juros menores.]),
  (q: [Uma empresa pode tomar 60% de seu financiamento a 7,5%, com dívida sênior, e 40% a 12%, com subordinada. A taxa de uma unitranche de custo equivalente é:],
   a: [9,30%.], b: [9,75%.], c: [12,00%.], r: "A",
   e: [0,60 × 7,5% + 0,40 × 12% = 9,30%. B é a média simples, sem pesos. C cobra a taxa subordinada sobre toda a dívida.]),
  (q: [Para reduzir a dependência do resultado em relação ao ciclo econômico, um fundo de pensão que inicia um programa de #emph[private equity] deve preferencialmente:],
   a: [aplicar tudo na safra seguinte ao fim de uma expansão.], b: [aplicar tudo em um único gestor de primeira linha.], c: [distribuir compromissos por várias safras.], r: "C",
   e: [Espalhar por anos dilui a exposição a um momento de compra e venda. A exige acertar o ciclo. B deixa a carteira concentrada em uma safra e em um gestor.]),
  (q: [O argumento de que o #emph[private equity] reduz bastante o risco de uma carteira de ações é menos convincente quando:],
   a: [o investidor tem horizonte longo.], b: [as empresas investidas atuam em setores ausentes da bolsa.], c: [os retornos usados na análise se baseiam em avaliações por laudo.], r: "C",
   e: [Laudos suavizam os retornos e subestimam volatilidade e correlação, de modo que o benefício medido é exagerado. A trata da capacidade de suportar a iliquidez, não da correlação. B reforça o argumento da diversificação.]),
))
