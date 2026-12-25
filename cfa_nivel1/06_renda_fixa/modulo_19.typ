#import "../estilo.typ": *

== Módulo 19 --- Títulos lastreados em hipotecas

#objetivos[
- Definir risco de pré-pagamento e suas duas faces, contração e extensão, e medi-lo com SMM e CPR.
- Descrever as características das hipotecas residenciais que afetam default e pré-pagamento.
- Calcular o fluxo mensal de um título de repasse, com taxa, prazo médio e principal antecipado.
- Explicar como CMOs redistribuem o pré-pagamento por meio de classes sequenciais, PAC, suporte, Z, PO, IO e flutuantes.
- Analisar CMBS com DSCR e LTV e entender a proteção contra pré-pagamento e o risco de parcela final.
]

=== 19.1 O risco de o dinheiro voltar na hora errada

Quem toma uma hipoteca costuma ter o direito de quitar a dívida antes do prazo, total ou parcialmente. Para o credor, é como se tivesse vendido uma opção de compra ao devedor. Essa opção vale mais quando os juros caem, e é exatamente nessas horas que ela é exercida: o devedor refinancia a uma taxa menor, e o investidor recebe o principal de volta quando só consegue reaplicar a taxas baixas.

#definicao("risco de pré-pagamento")[
Incerteza sobre o momento em que o principal será devolvido (#emph[prepayment risk]). Manifesta-se de duas formas.

*Risco de contração* (#emph[contraction risk]): juros caem, os pré-pagamentos aceleram e o título dura menos do que o esperado. O investidor reinveste a taxas menores, e a alta de preço fica limitada.

*Risco de extensão* (#emph[extension risk]): juros sobem, os pré-pagamentos desaceleram e o título dura mais. O investidor fica preso a um cupom abaixo do mercado, com duração maior no pior momento.
]

As duas faces explicam a *convexidade negativa* de muitos MBS. Quando os juros caem, a duração encurta e o preço sobe pouco. Quando sobem, a duração aumenta e o preço cai mais. Por isso duração e convexidade efetivas, estudadas no módulo 13, são as medidas adequadas.

==== O que faz o devedor antecipar

O refinanciamento, puxado pela diferença entre a taxa do contrato e a do mercado, é o principal fator. Somam-se a venda do imóvel, por mudança de cidade, de família ou de renda, e a execução da garantia, que também devolve principal antes do prazo. O histórico pesa: devedores que não aproveitaram várias janelas de juros baixos tendem a reagir menos às próximas.

==== SMM e CPR

A *taxa mensal única de mortalidade* (#emph[single monthly mortality], SMM) é a fração do saldo, já deduzido o principal programado do mês, que foi paga antecipadamente:

$ "SMM" = "Pré-pagamento do mês" / ("Saldo inicial" - "Principal programado") $

A *taxa condicional de pré-pagamento* (#emph[conditional prepayment rate], CPR) é a versão anual. Se a cada mês uma fração SMM desaparece, a fração que sobrevive a doze meses é $(1 - "SMM")^12$. Logo:

$ "CPR" = 1 - (1 - "SMM")^12 quad quad "SMM" = 1 - (1 - "CPR")^(1 / 12) $

Como a composição atua, a CPR é menor do que doze vezes a SMM. Uma CPR de 6% equivale a uma SMM de 0,514%, e não de 0,500%.

#fig("06_renda_fixa/figuras/p3_prepagamento", [Principal mensal de um conjunto de \$~200 milhões, com taxa de 6% e 357 meses restantes, em três velocidades. Quanto maior a CPR, mais cedo o principal volta.])

==== Tranching de tempo

O investidor de curto prazo teme a extensão; o de longo prazo teme a contração. A divisão por tempo (#emph[time tranching]) cria classes com prazos esperados diferentes, para que cada grupo assuma o tipo de incerteza que tolera. A estrutura não reduz o pré-pagamento total do conjunto. Ela decide quem o recebe e quando. As classes curtas ficam com menos extensão, e as longas ficam mais protegidas da contração.

=== 19.2 As hipotecas residenciais

A *hipoteca residencial* (#emph[residential mortgage]) é um empréstimo garantido pelo imóvel. O formato mais comum em securitizações tem parcela mensal constante com amortização completa. No começo, a maior parte da parcela é juro; no fim, quase toda ela é principal.

Diversas características afetam o risco.

- *Prazo* (#emph[maturity]). Nos Estados Unidos, o mais comum é de 30 anos, com alternativas mais curtas, como 15. Quanto maior o prazo, mais tempo o credor fica exposto a default e a pré-pagamento.
- *Taxa.* Fixa, ajustável ou híbrida. A taxa fixa concentra o incentivo ao refinanciamento nas quedas de juros.
- *Amortização.* Total (#emph[fully amortizing]), parcial com parcela final (#emph[partially amortizing], #emph[balloon]), ou só de juros por um período (#emph[interest-only]).
- *Penalidade por pré-pagamento* (#emph[prepayment penalty]). Reduz o ganho de refinanciar e compensa em parte o credor.
- *Direito de regresso.* Na hipoteca *com regresso* (#emph[recourse]), o credor pode cobrar do devedor a diferença se o imóvel não cobrir o saldo. Na hipoteca *sem regresso* (#emph[non-recourse]), só pode tomar o imóvel. Sem regresso, o devedor com imóvel que vale menos do que a dívida pode preferir parar de pagar, o chamado default estratégico.

==== LTV e DTI

O índice *empréstimo sobre valor* (#emph[loan-to-value], LTV) divide o saldo da hipoteca pelo valor do imóvel. Um LTV baixo indica capital próprio maior do devedor, menor incentivo ao default e recuperação maior. O índice *dívida sobre renda* (#emph[debt-to-income], DTI) divide o total de pagamentos mensais de dívida pela renda bruta mensal. Um DTI baixo indica folga para pagar.

$ "LTV" = "Valor do empréstimo" / "Valor do imóvel" quad quad "DTI" = "Pagamentos mensais de dívida" / "Renda bruta mensal" $

#exemplo("um financiamento residencial")[
Um casal compra um imóvel de \$~400 mil e toma \$~320 mil por 30 anos, com taxa de 6% ao ano e capitalização mensal. A renda bruta é de \$~7.500 por mês. Há outra dívida, de \$~400 mensais.

+ LTV: $320\/400 = "80%"$.
+ Taxa mensal: $"6%"\/12 = "0,5%"$. Prazo: 360 meses.
+ Parcela: $"320.000" times "0,005"\/(1 - "1,005"^(-360)) = "1.918,56"$.
+ Primeiro mês: juros de $"320.000" times "0,005" = "1.600,00"$ e principal de $"1.918,56" - "1.600,00" = "318,56"$.
+ DTI: $("1.918,56" + 400)\/"7.500" = "30,9%"$.

Se o imóvel cair para \$~300 mil logo depois, o LTV vai a cerca de 107%. A garantia deixa de cobrir a dívida, e a perda em caso de default cresce.
]

#calculadora[
N = 360; I/Y = 0,5; PV = 320.000; FV = 0; CPT PMT devolve −1.918,56. Em seguida, 2ND AMORT com P1 = 1 e P2 = 1 mostra saldo, principal e juros do primeiro mês. Mantenha P/Y = 1 e informe a taxa mensal.
]

==== Prime, subprime e tipos de emissor

Empréstimos *prime* são concedidos a devedores com bom histórico, renda comprovada e capital próprio adequado. Empréstimos *subprime* são concedidos a devedores mais arriscados, com LTV ou DTI altos ou histórico ruim, e costumam cobrar taxas maiores.

Nos Estados Unidos, os MBS residenciais (#emph[residential mortgage-backed securities], RMBS) dividem-se em dois grupos.

#table(columns: (auto, 1.3fr, 1.3fr),
  table.header([Aspecto], [#emph[Agency RMBS]], [#emph[Non-agency RMBS]]),
  [Quem emite ou garante], [Ginnie Mae, com respaldo integral do governo federal; Fannie Mae e Freddie Mac, com garantia da própria instituição], [Entidades privadas, sem garantia pública],
  [Critérios dos créditos], [Devem cumprir limites de valor, LTV e documentação (#emph[conforming])], [Podem não cumprir esses limites (#emph[non-conforming])],
  [Risco de crédito], [Pequeno para o investidor], [Relevante; exige reforços, como subordinação],
  [Risco principal], [Pré-pagamento e juros], [Crédito, pré-pagamento e juros],
)

=== 19.3 Títulos de repasse

No *título de repasse hipotecário* (#emph[mortgage pass-through security]), o investidor recebe uma fração proporcional de tudo o que o conjunto paga: juros, principal programado e pré-pagamentos, depois das taxas. A *taxa de repasse* (#emph[pass-through rate]) é a taxa média das hipotecas menos as taxas de cobrança e de garantia. É, portanto, menor do que a taxa paga pelos devedores.

#definicao("WAC e WAM")[
*Taxa média ponderada* (#emph[weighted average coupon], WAC): média das taxas das hipotecas, ponderada pelos saldos.

*Prazo médio ponderado* (#emph[weighted average maturity], WAM): média dos meses restantes até o vencimento, ponderada pelos saldos.
]

Um conjunto de \$~500 milhões tem três blocos: 100 milhões a 5,0% com 300 meses; 150 milhões a 6,0% com 340 meses; 250 milhões a 6,5% com 355 meses. A WAC é $"0,2" times "5,0" + "0,3" times "6,0" + "0,5" times "6,5" = "6,05%"$. A WAM é $"0,2" times 300 + "0,3" times 340 + "0,5" times 355 = "339,5"$ meses.

A WAM não diz quanto tempo o título vai durar, pois ignora pré-pagamentos. Para isso, usa-se a *vida média* (#emph[weighted average life], WAL), que pondera pelo principal a data em que cada pagamento é recebido, sob uma hipótese de velocidade.

#exemplo("primeiro mês de um título de repasse")[
O conjunto tem \$~200 milhões, WAC de 6,0%, WAM de 357 meses e taxa de repasse de 5,5%. A hipótese é CPR de 6%.

+ Parcela total das hipotecas: $200 times "0,005"\/(1 - "1,005"^(-357)) = "1,2027"$ milhão.
+ Juros pagos pelos devedores: $200 times "0,005" = "1,0000"$ milhão.
+ Principal programado: $"1,2027" - "1,0000" = "0,2027"$ milhão.
+ SMM: $1 - (1 - "0,06")^(1\/12) = "0,5143%"$.
+ Pré-pagamento: $"0,005143" times (200 - "0,2027") = "1,0276"$ milhão.
+ Juros repassados ao investidor: $200 times "0,055"\/12 = "0,9167"$ milhão. A diferença de 0,0833 milhão paga cobrança e garantia.
+ Fluxo total do investidor: $"0,9167" + "0,2027" + "1,0276" = "2,1469"$ milhões. Saldo novo: 198,7697 milhões.

Se os juros de mercado caem e a CPR passa a 15%, a SMM vai a 1,3452%, o pré-pagamento do mês sobe para 2,6877 milhões e o fluxo total, para 3,8070 milhões. O dinheiro chega antes, justamente quando rende menos.
]

#prova[
Aplique a SMM ao saldo *depois* do principal programado, e não ao saldo inicial. Os juros do investidor usam a taxa de repasse, e a parcela do devedor usa a WAC. Trocar as duas é o erro clássico. Lembre-se também do sentido: juros em queda trazem contração; juros em alta trazem extensão.
]

=== 19.4 Obrigações hipotecárias colateralizadas

A *obrigação hipotecária colateralizada* (#emph[collateralized mortgage obligation], CMO) parte de títulos de repasse ou de hipotecas e divide o fluxo em classes com regras próprias. O risco de pré-pagamento do conjunto não some. Ele é redistribuído.

==== Classes sequenciais

Na estrutura *sequencial* (#emph[sequential-pay]), todas as classes recebem juros sobre seu saldo, e todo o principal vai para a primeira até quitá-la, depois para a segunda, e assim por diante.

#fig("06_renda_fixa/figuras/p3_cmo", [Principal mensal de um conjunto de \$~200 milhões. À esquerda, classes sequenciais A (100), B (60) e C (40), com CPR de 9%. À direita, classe PAC e classe de suporte, com CPR de 10%.])

A tabela mostra a vida média, em anos, para o conjunto da figura em três velocidades.

#table(columns: (1.4fr, 1fr, 1fr, 1fr),
  table.header([Classe], [CPR de 3%], [CPR de 9%], [CPR de 20%]),
  [Repasse simples], [13,9], [8,3], [4,2], [A (primeira a receber)], [6,4], [2,9], [1,3],
  [B], [18,1], [9,6], [4,6], [C (última)], [26,4], [19,6], [10,7],
)

A classe A continua curta mesmo com pré-pagamento lento, e por isso tem menos risco de extensão. A classe C continua relativamente longa mesmo com pré-pagamento rápido, e por isso tem menos risco de contração. Nenhuma está imune: em anos, a variação de C ainda é grande.

==== PAC e suporte

A classe de *amortização planejada* (#emph[planned amortization class], PAC) recebe um cronograma fixo de principal enquanto a velocidade do conjunto ficar dentro de uma faixa contratada (#emph[PAC band] ou #emph[collar]). A estabilidade vem da classe de *suporte* (#emph[support tranche] ou #emph[companion]), que recebe o excesso quando o pré-pagamento acelera e cede sua parte quando desacelera.

#exemplo("um mês de PAC e suporte")[
A PAC tem \$~2,0 milhões programados para o mês.

+ O conjunto devolve \$~3,1 milhões. A PAC recebe 2,0, e a classe de suporte recebe 1,1.
+ Em um mês lento, o conjunto devolve \$~1,4 milhão. A PAC recebe 1,4, e a classe de suporte não recebe principal. A falta de 0,6 é compensada com prioridade nos meses seguintes.

A classe de suporte assume os dois riscos: contrai nas acelerações e se estende nas desacelerações. Em troca, paga rendimento maior. Se ela for quitada por completo após um período longo de pré-pagamento rápido, a PAC perde a proteção e passa a se comportar como uma classe sequencial comum, situação conhecida como #emph[broken PAC].
]

==== Outras classes

#table(columns: (1fr, 1.4fr, 1.4fr),
  table.header([Classe], [Como funciona], [Comportamento]),
  [Z ou de acumulação (#emph[Z-tranche], #emph[accrual tranche])], [Não recebe caixa no início; seus juros se somam ao principal, e o caixa correspondente amortiza as outras classes], [Vida longa; encurta e estabiliza as demais classes],
  [Só principal (#emph[principal-only], PO)], [Recebe apenas principal; comprada com desconto], [Ganha quando o pré-pagamento acelera, em geral com juros em queda],
  [Só juros (#emph[interest-only], IO)], [Recebe apenas juros sobre o saldo que resta], [Perde quando o pré-pagamento acelera; o preço pode cair com a queda dos juros],
  [Flutuante (#emph[floater])], [Cupom igual a uma taxa de referência mais margem, com teto], [Pouca sensibilidade a juros enquanto o teto não é atingido],
  [Flutuante inversa (#emph[inverse floater])], [Cupom sobe quando a referência cai], [Muito sensível aos juros],
  [Residual], [Recebe o que sobra depois das outras], [Fluxo muito incerto; em CMOs sem garantia de agência, é a primeira a absorver perdas],
)

A IO contraria a regra usual de renda fixa. Se os juros caem, o saldo sobre o qual ela recebe encolhe mais rápido, e o total de juros futuros diminui. Seu preço tende a cair com a queda dos juros, o que corresponde a duração negativa. A PO faz o contrário e se beneficia duas vezes: recebe antes o principal comprado com desconto e tem o valor presente calculado a uma taxa menor.

A combinação de flutuante e flutuante inversa precisa caber no cupom fixo do conjunto. Se \$~100 milhões a 6% são divididos em 60 milhões de flutuante a MRR + 0,5% e 40 milhões de inversa, o cupom da inversa é

$ (100 times "6%" - 60 times ("MRR" + "0,5%")) / 40 = "14,25%" - "1,5" times "MRR" $

Com MRR de 4%, a flutuante paga 4,5% e a inversa paga 8,25%. Conferência: $"0,6" times "4,5%" + "0,4" times "8,25%" = "6%"$. A inversa se anula com MRR de 9,5%, o que define o teto da flutuante em 10%.

Nos CMOs sem garantia de agência, a divisão por tempo convive com a divisão por crédito. As classes sênior recebem principal primeiro, e as subordinadas absorvem as primeiras perdas.

#atencao[
Classe PAC não significa classe sem risco. A proteção existe dentro da faixa e enquanto houver saldo de suporte. Também não protege contra a queda de preço causada pela alta dos juros de mercado.
]

=== 19.5 CMBS: imóveis que geram renda

Os *títulos lastreados em hipotecas comerciais* (#emph[commercial mortgage-backed securities], CMBS) têm lastro em empréstimos sobre imóveis que geram renda: escritórios, galpões, lojas, hotéis, edifícios de apartamentos para aluguel. O pagamento depende do *imóvel*, e não do salário de uma família. Além disso, os empréstimos são normalmente *sem regresso*. A análise se concentra, portanto, na renda e no valor do imóvel.

O índice principal é a cobertura do serviço da dívida.

$ "DSCR" = "Renda operacional líquida (NOI)" / "Serviço da dívida" $

A *renda operacional líquida* (#emph[net operating income], NOI) é o aluguel menos as despesas operacionais de caixa e menos uma reserva para reposição de equipamentos e instalações. Ela é calculada antes de juros e de imposto de renda. O segundo índice é o LTV, com valor de avaliação ou de mercado.

O conjunto de um CMBS tem poucos empréstimos, de valor alto. Isso cria *risco de concentração* (#emph[concentration risk]): o problema de um único imóvel ou inquilino afeta o conjunto inteiro, ao contrário do que ocorre em um RMBS com milhares de famílias.

==== Proteção contra pré-pagamento

Os CMBS se comportam mais como títulos corporativos, porque o pré-pagamento é limitado em dois níveis. No nível da *estrutura*, as classes sequenciais definem quem recebe principal antes. No nível do *empréstimo*, há quatro mecanismos (#emph[call protection]).

- *Vedação* (#emph[prepayment lockout]): proíbe a quitação antecipada por um período.
- *#emph[Defeasance]*: o devedor entrega títulos públicos cujo fluxo reproduz os pagamentos restantes, e o imóvel é liberado. O investidor recebe o fluxo original com lastro melhor.
- *Penalidade em pontos* (#emph[prepayment penalty points]): percentual do saldo pago pelo devedor que antecipa.
- *Manutenção de rendimento* (#emph[yield maintenance], ou #emph[make-whole]): o devedor compensa o credor pela diferença de juros, o que elimina a vantagem de refinanciar.

==== Risco de parcela final

Muitos empréstimos comerciais amortizam em ritmo de 25 ou 30 anos, mas vencem em 5 ou 10. O saldo restante é devido de uma vez, na *parcela final* (#emph[balloon payment]). O devedor precisa refinanciar ou vender o imóvel. Se não conseguir, há *risco de parcela final* (#emph[balloon risk]), que em geral se materializa como extensão: o credor concede um período de negociação (#emph[workout period]). Por isso é um tipo de risco de extensão, com origem no crédito.

#exemplo("um empréstimo sobre um centro logístico")[
O imóvel vale \$~230 milhões. O aluguel anual é de \$~32 milhões, as despesas operacionais de caixa somam \$~12 milhões, e a reserva de reposição é de \$~1,5 milhão. O empréstimo é de \$~150 milhões a 6%, com parcelas anuais calculadas em 30 anos e vencimento em 10 anos.

+ NOI: $32 - 12 - "1,5" = "18,5"$ milhões.
+ Serviço da dívida: $150 times "0,06"\/(1 - "1,06"^(-30)) = "10,90"$ milhões.
+ DSCR: $"18,5"\/"10,90" = "1,70"$. LTV: $150\/230 = "65,2%"$.
+ Saldo após 10 anos: valor presente de 20 parcelas restantes, ou $"10,897" times (1 - "1,06"^(-20))\/"0,06" = "125,0"$ milhões.

O índice de 1,70 indica pagamento confortável das parcelas. O problema pode aparecer no vencimento. Se o imóvel valer \$~170 milhões daqui a 10 anos, e os bancos emprestarem no máximo 65% do valor, o refinanciamento será de $"0,65" times 170 = "110,5"$ milhões. Faltarão 14,5 milhões. Um empréstimo que nunca atrasou pode falhar na última parcela.
]

#table(columns: (auto, 1.2fr, 1.2fr),
  table.header([Aspecto], [RMBS], [CMBS]),
  [Fonte de pagamento], [Renda das famílias], [Renda do imóvel],
  [Diversificação], [Milhares de empréstimos pequenos], [Poucos empréstimos grandes],
  [Índices de crédito], [LTV e DTI], [LTV e DSCR],
  [Pré-pagamento], [Livre em muitos mercados], [Restrito por vedação, penalidades ou substituição],
  [Risco característico], [Contração e extensão], [Concentração e parcela final],
)

#mercado[
No Brasil, o financiamento imobiliário usa alienação fiduciária, regulada pela Lei 9.514/1997, que facilita a retomada do imóvel. O CRI é o título mais próximo de um MBS, mas muitos têm como lastro um só devedor ou um só contrato de aluguel, o que lembra mais um CMBS de um único ativo. A portabilidade de crédito cumpre papel semelhante ao do refinanciamento. Esses pontos não são cobrados.
]

#resumo[
- Pré-pagamento gera contração quando os juros caem e extensão quando sobem.
- SMM é mensal e incide sobre o saldo menos o principal programado; $"CPR" = 1 - (1 - "SMM")^12$.
- LTV mede a proteção do imóvel, e DTI mede a folga na renda do devedor.
- Título de repasse distribui tudo proporcionalmente; a taxa de repasse é a WAC menos as taxas.
- CMOs redistribuem o pré-pagamento. A primeira classe sequencial tem menos extensão, e a última, menos contração.
- A PAC tem cronograma estável dentro da faixa, graças à classe de suporte, que absorve a variabilidade.
- PO ganha com pré-pagamento rápido; IO perde. A classe Z acumula juros e acelera a amortização das outras.
- CMBS dependem da renda do imóvel (DSCR e LTV), têm proteção contra pré-pagamento e carregam concentração e risco de parcela final.
]

#questoes((
  (q: [Os juros de mercado sobem de forma acentuada. O investidor em um título de repasse hipotecário mais provavelmente enfrenta:],
   a: [risco de contração, porque os devedores refinanciam.], b: [risco de extensão, porque os pré-pagamentos diminuem.], c: [aumento do cupom, porque a taxa das hipotecas fixas é revista.], r: "B",
   e: [Com juros altos, quase ninguém troca uma hipoteca barata por outra cara, e o principal volta mais devagar. A descreve a queda de juros. C é falsa, pois hipotecas de taxa fixa não têm a taxa revista.]),
  (q: [No início do mês, o saldo de um conjunto é de \$~50 milhões. O principal programado é de \$~0,08 milhão, e o pré-pagamento, de \$~0,40 milhão. A SMM é mais próxima de:],
   a: [0,64%.], b: [0,80%.], c: [0,96%.], r: "B",
   e: [$"0,40"\/(50 - "0,08") = "0,80%"$. A alternativa A subtrai o principal programado do pré-pagamento ($"0,32"\/50$). A alternativa C soma o principal programado ao numerador ($"0,48"\/50$).]),
  (q: [A SMM constante de um conjunto é de 1,0%. A CPR correspondente é mais próxima de:],
   a: [11,4%.], b: [12,0%.], c: [12,7%.], r: "A",
   e: [$1 - "0,99"^12 = "11,4%"$. A alternativa B multiplica por 12 e ignora que o saldo diminui a cada mês. A alternativa C capitaliza $"1,01"^12 - 1$, como se o saldo crescesse.]),
  (q: [Em uma CMO sequencial com classes A, B e C, nessa ordem de recebimento de principal, a classe com menor risco de extensão é:],
   a: [a classe A.], b: [a classe B.], c: [a classe C.], r: "A",
   e: [Todo o principal vai primeiro para A, que é quitada cedo mesmo quando os pré-pagamentos desaceleram. C é a mais protegida contra contração, porém pode durar muitos anos. B fica no meio.]),
  (q: [O pré-pagamento de um conjunto acelera, mas continua dentro da faixa contratada da PAC. A consequência mais provável é que a classe de suporte:],
   a: [seja amortizada mais devagar, e a PAC, mais depressa.], b: [receba o mesmo principal que receberia em velocidade menor.], c: [seja amortizada mais depressa, e a PAC siga o cronograma.], r: "C",
   e: [O suporte absorve o excesso para manter a PAC estável. A inverte os papéis. B ignora que a variação do principal precisa ir para alguma classe, e o cronograma da PAC é fixo.]),
  (q: [Os juros caem e os pré-pagamentos aceleram. O efeito mais provável sobre os títulos só de juros (IO) e só de principal (PO) do mesmo conjunto é:],
   a: [queda do IO e queda do PO.], b: [alta do IO e queda do PO.], c: [queda do IO e alta do PO.], r: "C",
   e: [O saldo que gera juros encolhe, o que prejudica o IO. O PO recebe antes o principal comprado com desconto. A e B erram o sentido do PO, e B erra também o do IO.]),
  (q: [Um imóvel comercial tem aluguel anual de \$~20 milhões, despesas operacionais de caixa de \$~7 milhões e reserva de reposição de \$~1 milhão. O serviço anual da dívida é de \$~8 milhões, dos quais \$~6 milhões são juros. O DSCR é mais próximo de:],
   a: [1,50.], b: [1,63.], c: [2,00.], r: "A",
   e: [NOI de $20 - 7 - 1 = 12$, e $12\/8 = "1,50"$. A alternativa B esquece a reserva (13/8). A alternativa C divide apenas pelos juros (12/6).]),
  (q: [Em um CMBS, o risco de parcela final é mais bem descrito como:],
   a: [a possibilidade de o devedor quitar o empréstimo durante o período de vedação.], b: [a possibilidade de o devedor não conseguir refinanciar o saldo devido no vencimento.], c: [a perda de juros causada pela entrega de títulos públicos em substituição ao imóvel.], r: "B",
   e: [O saldo elevado no vencimento depende de refinanciamento ou venda, e a falha costuma estender o prazo. A é impedida pela própria vedação. C descreve mal a #emph[defeasance], que preserva o fluxo do investidor.]),
  (q: [Uma hipoteca sem regresso tem saldo de \$~260 mil, e o imóvel vale \$~210 mil. Em comparação com uma hipoteca idêntica com regresso, o credor mais provavelmente enfrenta:],
   a: [menor risco de default, porque o devedor prefere conservar o imóvel.], b: [o mesmo risco, porque a garantia é igual nos dois casos.], c: [maior risco de default, porque o devedor pode entregar o imóvel sem responder pela diferença.], r: "C",
   e: [O LTV acima de 100% e a ausência de regresso criam incentivo ao default estratégico. A ignora esse incentivo. B considera só o imóvel e esquece o direito contra os demais bens do devedor.]),
))
