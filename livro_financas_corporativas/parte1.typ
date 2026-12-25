#import "estilo.typ": *

= Parte I --- A Empresa, suas Demonstrações e sua Análise

#atencao[
  #strong[Sobre os dados numéricos.] As empresas dos exemplos (como a Alfa Indústria S.A.) e todos os valores são hipotéticos, construídos para ilustrar mecanismos; não representam companhias reais. Alíquotas, limites e normas refletem consultas feitas em dezembro de 2026, em grande parte a textos consolidados da legislação, e mudam com frequência; para uso formal, consulte o texto vigente.
]

== Capítulo 1 --- A empresa, seu objetivo e os conflitos de agência
#objetivos[
  - Delimitar as decisões de finanças corporativas e relacioná-las ao balanço da empresa.
  - Justificar a maximização do valor como objetivo da firma e distinguir valor de lucro contábil.
  - Analisar os conflitos de agência entre acionistas, gestores, credores e acionistas controladores e minoritários.
  - Descrever os mecanismos de governança do Brasil: Lei das S.A., tipos de ação e segmentos da B3.
]

=== 1.1 O que estudam as finanças corporativas

As #strong[finanças corporativas] estudam como as empresas obtêm e aplicam recursos para criar valor. O livro de #emph[Investimentos, Economia e Mercado Financeiro] trata do ponto de vista de quem compra ativos financeiros: como avaliar títulos, ações e derivativos e como montar carteiras. Aqui o ponto de vista é o da empresa, que #emph[emite] esses títulos e #emph[decide] sobre ativos reais, como fábricas, estoques, marcas e contratos. As duas perspectivas se encontram no custo de capital: o retorno que o investidor exige é o custo que a empresa paga.

O balanço patrimonial organiza as três grandes decisões:

#table(
  columns: (1.1fr, 1.6fr, 1.3fr),
  table.header([Decisão], [Pergunta central], [Lado do balanço]),
  [Investimento (orçamento de capital)], [Em que ativos de longo prazo aplicar? Quais projetos aceitar?], [Ativo não circulante],
  [Financiamento (estrutura de capital)], [Como financiar: capital próprio, dívida ou lucros retidos? Em que prazos?], [Passivo e patrimônio líquido],
  [Distribuição (dividendos e recompras)], [Quanto do lucro devolver aos acionistas e quanto reter?], [Patrimônio líquido e caixa],
  [Gestão de curto prazo (capital de giro)], [Quanto manter em caixa, estoques e crédito a clientes? Como financiar o giro?], [Ativo e passivo circulantes],
)

As decisões se influenciam. Um projeto só é bom em relação ao custo de capital, que depende da estrutura de capital; a distribuição de lucros reduz os recursos disponíveis para investir; e o crescimento exige capital de giro. O Capítulo 4 mostra como essas peças se encaixam em um plano financeiro.

=== 1.2 Formas jurídicas e o problema da separação entre propriedade e controle

No Brasil, a forma jurídica da empresa determina a responsabilidade dos sócios, o acesso a capital e as obrigações de divulgação. Em linhas gerais:

- *Sociedade limitada (Ltda.)*: a responsabilidade de cada sócio é limitada ao valor de suas quotas, até a integralização do capital social da sociedade; é a forma mais comum entre empresas fechadas, com regras flexíveis definidas pelo contrato social.
- *Sociedade anônima (S.A.)*: capital dividido em ações, regido pela Lei 6.404/1976. Pode ser #emph[fechada] (ações não negociadas em mercado) ou #emph[aberta] (valores mobiliários admitidos à negociação em bolsa ou balcão organizado, com registro na CVM e divulgação periódica de informações).
- *Microempresas, empresas de pequeno porte e empresários individuais*: regimes simplificados de tributação e de obrigações, tema que fica fora do escopo deste livro.

A forma de S.A. aberta separa quem #emph[possui] a empresa (acionistas) de quem a #emph[dirige] (administradores). Berle e Means (1932) chamaram a atenção para esse fenômeno nas grandes empresas americanas: a dispersão de acionistas dá poder a gestores que respondem a proprietários dispersos e pouco informados. A separação traz ganhos, como especialização, acesso a capital de muitos investidores e diversificação do risco, mas também cria o problema de agência.

=== 1.3 O objetivo da empresa: criar valor

A teoria financeira adota como objetivo a #strong[maximização do valor da empresa para seus acionistas], isto é, do valor presente dos fluxos de caixa residuais, descontados a uma taxa que reflete o risco. Três razões sustentam essa escolha em relação ao lucro contábil:

+ *Tempo.* O lucro contábil não distingue um real recebido hoje de um real recebido daqui a dez anos. O valor desconta os fluxos pelo custo de oportunidade do capital.
+ *Risco.* Dois projetos com o mesmo lucro esperado podem valer coisas diferentes se um deles é mais arriscado; o valor desconta por uma taxa que incorpora o risco.
+ *Caixa e capital investido.* O lucro contábil depende de convenções (depreciação, estoques, provisões) e não desconta o custo do capital próprio. Uma empresa pode ter lucro contábil positivo e destruir valor.

#exemplo("lucro por ação sobe, valor cai")[
  Um projeto custa R\$ 1.000 e gera R\$ 130 por ano, em perpetuidade (ignore impostos). A empresa o financiaria com dívida a 10% ao ano, o que custa R\$ 100 de juros por ano: o lucro #emph[adicional] é R\$ 30 por ano, e o lucro por ação aumenta. Mas o custo de capital ajustado ao risco do projeto é de 15% ao ano. O valor presente dos fluxos é $130 / "0,15" = "866,67"$, e o valor presente líquido é $"866,67" - 1.000 = -"133,33"$: o projeto destrói R\$ 133,33 de valor. A dívida barata não torna o projeto bom: ao aumentar o endividamento, ela eleva o risco do capital próprio, e a taxa exigida pelos acionistas sobe na mesma medida.
]

A frase "maximizar o valor para os acionistas" não significa ignorar os demais participantes. Jensen (2001) defende a #emph[maximização esclarecida do valor]: a empresa cria valor ao longo do tempo cuidando de clientes, empregados e fornecedores, e o valor de longo prazo é o critério que permite escolher entre interesses que entram em conflito. Friedman (1970) defende, em posição mais estrita, que a responsabilidade da empresa é aumentar seus lucros dentro das regras do jogo. Em ambas as posições, o critério de decisão operacional é o mesmo: o valor presente líquido dos fluxos de caixa. A diferença está em como tratar custos e benefícios para os demais participantes, e a legislação (ambiental, trabalhista, concorrencial) delimita as regras do jogo.

=== 1.4 O problema de agência

Uma #strong[relação de agência] existe quando uma parte (o #emph[principal]) contrata outra (o #emph[agente]) para decidir em seu nome. Jensen e Meckling (1976) mostram que o conflito de interesses entre as partes, somado à assimetria de informação, gera três custos: de #emph[monitoramento] pelo principal, de #emph[garantia] (bonding) pelo agente, e uma #emph[perda residual], a diferença entre as decisões do agente e as que maximizariam o valor para o principal. Em empresas, há três relações de agência relevantes.

#strong[Acionistas e gestores.] O gestor tem metas próprias (salário, prestígio, tranquilidade, poder) e obtém só uma parte do valor que cria. Os custos incluem consumo de benefícios privados, aversão excessiva a riscos que podem custar o emprego e a tendência a aumentar a empresa além do ótimo (#emph[empire building]).

#exemplo("benefícios privados e custo de agência")[
  O dono-gestor de uma empresa vale R\$ 1.000 sem benefícios privados e detém 100% do capital. Ele vende 40% a investidores externos (fica com $alpha = "60%"$). Um gasto de R\$ 50 em benefícios privados (um escritório de luxo, por exemplo) lhe dá satisfação de R\$ 40 (0,8 por real gasto) e reduz o valor da empresa em R\$ 50. Com 100% do capital, ele arcaria com R\$ 50 para obter R\$ 40, e não gastaria. Com 60%, arca com $"0,6" times 50 = 30$ e obtém 40: o gasto passa a compensar para ele, e os acionistas externos perdem 20. Os investidores antecipam o comportamento e pagam apenas $"0,4" times 950 = 380$ pelos 40% (e não 400). O dono recebe 380 pela venda, mais 570 pelos seus 60% de uma empresa que agora vale 950, mais 40 de satisfação: no total, 990, contra 1.000 se pudesse se comprometer a não gastar. A diferença de 10 (o gasto de 50 menos a satisfação de 40) é o #emph[custo de agência], um desperdício líquido que o próprio dono paga, e que justifica seus esforços para criar contratos e mecanismos que o limitem.
]

#emph[Um caso particular: o fluxo de caixa livre.] Jensen (1986) argumenta que, em empresas com muito caixa e poucas oportunidades boas, os gestores tendem a reinvestir em projetos de valor negativo em vez de devolver o caixa. Se uma empresa gera R\$ 300 por ano de fluxo de caixa livre, tem custo de capital de 12% e reinveste tudo em projetos que rendem 9% em perpetuidade, cada ano de investimento gera $300 times "0,09" / "0,12" = 225$ de valor para um custo de 300: uma perda de R\$ 75 por ano. A dívida disciplina o gestor ao comprometer o caixa com juros e principal, e é uma das explicações para as aquisições alavancadas.

#strong[Acionistas e credores.] Os acionistas têm retorno ilimitado e perda limitada, e podem ser tentados a transferir valor dos credores a si, por meio de projetos mais arriscados, de dividendos excessivos ou de novas dívidas com a mesma prioridade. É o problema da #emph[substituição de ativos], ligado ao modelo de Merton, em que o capital próprio é uma opção de compra sobre os ativos da empresa (Capítulo 14 do livro de Investimentos).

#exemplo("substituição de ativos")[
  Uma empresa deve R\$ 90 aos credores em um ano. Pode escolher o projeto seguro, que vale 100 em qualquer cenário, ou o arriscado, que vale 160 ou 40 com probabilidade de 50% cada. Os dois têm valor esperado de 100. Com o seguro, os credores recebem 90 e os acionistas, 10. Com o arriscado, no cenário bom os credores recebem 90 e os acionistas, 70; no ruim, os credores recebem 40 (tudo o que sobra) e os acionistas, zero. Os acionistas esperam $"0,5" times 70 = 35$, contra 10 antes (um ganho de 25), e os credores esperam $"0,5" times 90 + "0,5" times 40 = 65$, contra 90 (uma perda de 25). Não há criação de valor, apenas transferência. Os credores antecipam o problema e o cobram em juros mais altos ou em cláusulas contratuais (#emph[covenants]) que restringem esses atos (Capítulo 7 do livro de Investimentos).
]

#strong[Controladores e minoritários.] Na maior parte do mundo, inclusive no Brasil, as empresas abertas têm acionista controlador, e não capital disperso (La Porta, Lopez-de-Silanes e Shleifer, 1999). O conflito relevante passa a ser entre quem controla e os minoritários: o controlador pode obter #emph[benefícios privados do controle], como transações com partes relacionadas em condições desfavoráveis à companhia, remuneração excessiva ou venda do controle com prêmio não repartido. O desvio entre direito de voto e direito aos fluxos de caixa (que as ações preferenciais, a estrutura piramidal e as classes de voto plural permitem) agrava o problema.

=== 1.5 Mecanismos de governança

#strong[Governança corporativa] é o conjunto de mecanismos que levam os gestores e controladores a tomar decisões compatíveis com os interesses dos investidores (Shleifer e Vishny, 1997). Os mecanismos se dividem entre internos e externos:

- *Conselho de administração*: elege e destitui a diretoria, fixa a orientação geral dos negócios e fiscaliza a gestão (Lei 6.404/1976, art. 142). A eficácia depende da independência de seus membros.
- *Remuneração*: vincular parte da remuneração a resultados (bônus, opções, ações restritas). Funciona se a métrica se aproxima do valor e não pode ser manipulada; remuneração por lucro ou por preço de curto prazo estimula decisões que sacrificam o longo prazo.
- *Estrutura de capital*: a dívida limita o caixa livre, mas aumenta o risco de dificuldades financeiras (Capítulo 8).
- *Mercado de controle*: uma empresa mal administrada tem preço baixo e atrai aquisições que trocam os gestores. No Brasil, o controle concentrado reduz esse canal.
- *Auditoria, divulgação e fiscalização*: auditores independentes, conselho fiscal, CVM e imprensa reduzem a assimetria de informação.
- *Mercados de produto e de trabalho*: a concorrência elimina empresas ineficientes e a reputação disciplina os gestores.
- *Proteção legal aos minoritários*: direitos de informação, voto, saída e indenização.

#mercado[
  #strong[Direitos dos acionistas na Lei das S.A.] O número de ações preferenciais sem direito a voto, ou com voto restrito, não pode ultrapassar 50% do total de ações emitidas (art. 15, § 2º, na redação da Lei 10.303/2001); em companhia aberta, a alienação do controle exige oferta pública de aquisição das ações com direito a voto dos demais acionistas, por preço de pelo menos 80% do valor pago por ação do bloco de controle (art. 254-A, o #emph[tag along] legal). A Lei 14.195/2021 admitiu o voto plural, de até 10 votos por ação ordinária (art. 110-A), na companhia fechada e na aberta, esta desde que a classe seja criada antes da negociação das ações em mercados organizados. Em companhia aberta, a Lei veda mais de uma classe de ações ordinárias, salvo o voto plural (art. 16-A).

  #strong[Novo Mercado.] Segmento de listagem da B3, criado em 2000, que impõe regras além das da lei: só ações ordinárias, tag along de 100%, conselho de administração com ao menos dois conselheiros independentes ou 20% do total, o que for maior (art. 15), e arbitragem para solucionar conflitos societários (art. 39). As ações em circulação devem corresponder a no mínimo 20% do capital, ou a 15% se o volume médio diário de negociação for de pelo menos R\$ 20 milhões (art. 10 da versão de 2023, reafirmado no Guia das Companhias da B3 de fevereiro de 2026); no regulamento anterior, o mínimo geral era de 25%. A B3 discutiu mudanças adicionais em consultas públicas; consulte a versão vigente.
]

#exemplo("controle com pouco capital")[
  Uma companhia aberta tem 50% do capital em ações ordinárias (ON) e 50% em preferenciais sem voto (PN), o limite legal. Para controlar a assembleia, basta a maioria das ON, isto é, pouco mais de 25% do capital total. O controlador tem 100% do poder de decisão com cerca de 25% dos fluxos de caixa, e cada real que desvia em seu benefício custa-lhe, em valor da empresa, apenas cerca de 25 centavos. Quanto maior a distância entre controle e direito a fluxos, maior o incentivo a extrair benefícios privados. Se o controlador vender o bloco por R\$ 10 por ação ON, o tag along legal garante aos demais titulares de ON ao menos R\$ 8,00 por ação.
]

#atencao[
  #strong[Governança não é só forma.] A existência de conselho, comitês e código de conduta não garante a independência de quem decide. Os casos do Apêndice E do livro de Investimentos (Americanas e Banco Master) mostram falhas de governança, auditoria e supervisão que as estruturas formais não evitaram.
]

#resumo[
  As finanças corporativas tratam de investimento, financiamento, distribuição e capital de giro, quatro decisões ligadas ao balanço. O critério é o valor presente líquido dos fluxos de caixa, que corrige tempo e risco, ao contrário do lucro contábil. A separação entre propriedade e controle gera custos de agência: entre acionistas e gestores (benefícios privados, fluxo de caixa livre), entre acionistas e credores (substituição de ativos) e entre controladores e minoritários. Os mecanismos de governança, como conselho, remuneração, dívida, mercado de controle, auditoria e proteção legal, reduzem esses custos. No Brasil, a Lei das S.A. e os segmentos da B3 tratam de tipos de ação, tag along e conselhos independentes.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Dizer que o objetivo é maximizar o lucro: o critério é o valor da empresa, que considera o risco e o tempo dos fluxos.
  - Confundir os conflitos de agência: acionistas e gestores, acionistas e credores, e controlador e minoritários têm incentivos e remédios diferentes.
  - Acreditar que a existência formal de conselho e comitês garante governança: o que importa é a independência de quem decide.
]

#exercicios[
  + Um projeto custa R\$ 2.000 e gera R\$ 240 por ano em perpetuidade. A empresa o financiaria com dívida a 9% ao ano; o custo de capital do projeto, ajustado ao risco, é de 14%. Calcule o acréscimo anual de lucro antes de impostos e o VPL. O projeto deve ser aceito?
  + O dono de uma empresa que vale R\$ 2.000 sem benefícios privados vende 30% a investidores externos. Um gasto de R\$ 100 em benefícios privados dá a ele satisfação de R\$ 75 e reduz o valor da empresa em R\$ 100. Ele gastará? Calcule o custo de agência e a riqueza do dono com e sem o compromisso de não gastar.
  + Uma empresa deve R\$ 90 em um ano. O projeto seguro vale 100 com certeza; o arriscado vale 150 ou 50, com 50% de probabilidade cada. Calcule o valor esperado de acionistas e credores em cada projeto e a transferência de riqueza.
  + Uma empresa gera R\$ 400 por ano de fluxo de caixa livre, com custo de capital de 10%, e o gestor o reinveste em projetos que rendem 8% em perpetuidade. Calcule a perda de valor por ano de investimento, em reais e em proporção do capital investido.
  + Cite três razões para que o lucro contábil seja um objetivo inadequado em comparação com o valor, e um exemplo de decisão em que os dois critérios divergem.
  + Uma companhia tem 50% das ações em ON e 50% em PN. Qual a participação mínima no capital total que dá controle? Se o controlador vender o bloco por R\$ 10 por ação ON, qual o preço mínimo por ação ON pago aos minoritários pelo tag along legal?
  + Uma classe de ações com 10 votos por ação responde por 10% das ações; as demais têm um voto por ação e respondem por 90%. Calcule o poder de voto da classe de voto plural e compare com a participação nos fluxos de caixa.
  + Classifique, como conflito de agência entre acionistas e gestores, entre acionistas e credores ou entre controladores e minoritários: (a) pagamento de dividendos extraordinários que esvazia o caixa da empresa endividada; (b) compra de uma empresa do grupo do controlador por preço acima do de mercado; (c) investimento em projeto de valor negativo para aumentar o tamanho da empresa.
  + Por que a dívida pode reduzir o custo de agência do fluxo de caixa livre? Aponte um custo associado.
  + Explique dois mecanismos de governança pelos quais o mercado de capitais disciplina as empresas e um motivo para eles serem menos eficazes no Brasil do que em países de capital disperso.
]

== Capítulo 2 --- As demonstrações financeiras
#objetivos[
  - Descrever as demonstrações exigidas das companhias brasileiras e como se relacionam entre si.
  - Ler um balanço, uma demonstração do resultado e uma demonstração dos fluxos de caixa (método indireto).
  - Explicar por que o lucro contábil difere do caixa gerado e como tratar medidas ajustadas como o EBITDA.
  - Reconhecer o efeito de arrendamentos e do reconhecimento de receita nas demonstrações.
]

=== 2.1 O conjunto das demonstrações

As demonstrações financeiras são o principal meio pelo qual a empresa presta contas a investidores, credores e reguladores. A Lei 6.404/1976 (art. 176, na redação da Lei 11.638/2007) manda a diretoria elaborar, ao fim de cada exercício social, o balanço patrimonial, a demonstração dos lucros ou prejuízos acumulados, a demonstração do resultado do exercício, a demonstração dos fluxos de caixa e, se a companhia é aberta, a demonstração do valor adicionado, todas acompanhadas de notas explicativas. As normas contábeis ainda exigem a demonstração das mutações do patrimônio líquido para as companhias abertas.

#table(
  columns: (1.2fr, 2fr, 1.2fr),
  table.header([Demonstração], [O que informa], [Natureza]),
  [Balanço patrimonial (BP)], [Ativos, passivos e patrimônio líquido em uma data.], [Posição (estoque)],
  [Demonstração do resultado do exercício (DRE)], [Receitas, custos e despesas, e o lucro do período, em regime de competência.], [Desempenho (fluxo)],
  [Demonstração dos fluxos de caixa (DFC)], [Entradas e saídas de caixa em atividades operacionais, de investimento e de financiamento.], [Caixa (fluxo)],
  [Demonstração das mutações do patrimônio líquido (DMPL)], [Como o patrimônio líquido evoluiu: lucro, dividendos, aumentos de capital, recompras.], [Elo entre DRE e BP],
  [Demonstração do valor adicionado (DVA)], [Valor gerado pela empresa e sua distribuição a empregados, governo, credores e acionistas.], [Riqueza gerada],
  [Notas explicativas], [Políticas contábeis, composição das contas, dívidas, contingências, partes relacionadas.], [Complemento essencial],
)

#mercado[
  #strong[Normas contábeis.] Desde a Lei 11.638/2007, a contabilidade brasileira converge às normas internacionais (IFRS). O Comitê de Pronunciamentos Contábeis (CPC) emite os pronunciamentos, que a CVM e o Conselho Federal de Contabilidade tornam obrigatórios para seus regulados. Os pronunciamentos mais relevantes aqui são o CPC 26 (apresentação das demonstrações, correspondente ao IAS 1; substituído pelo CPC 51, correspondente ao IFRS 18, nos exercícios iniciados a partir de 1º de janeiro de 2027, conforme a Resolução CVM 237/2025), o CPC 03 (fluxos de caixa, IAS 7), o CPC 09 (valor adicionado), o CPC 06 (arrendamentos, IFRS 16), o CPC 47 (receita de contratos com clientes, IFRS 15) e o CPC 48 (instrumentos financeiros, IFRS 9). A numeração e as revisões mudam com o tempo; confira a versão vigente no CPC.
]

=== 2.2 O balanço patrimonial

O balanço expressa a identidade contábil
$ "Ativo" = "Passivo" + "Patrimônio líquido". $
O ativo é o conjunto de recursos controlados pela empresa dos quais se esperam benefícios econômicos futuros; o passivo, as obrigações presentes decorrentes de eventos passados; e o patrimônio líquido (PL), o resíduo, isto é, o que sobra para os acionistas depois de pagos os credores. A lei manda classificar o ativo em circulante e não circulante (realizável a longo prazo, investimentos, imobilizado e intangível) em ordem decrescente de liquidez, e o passivo em circulante, não circulante e patrimônio líquido (art. 178). O circulante é o que se realiza ou se vence no ciclo operacional ou em até doze meses.

#strong[Valor contábil e valor de mercado.] A maioria dos ativos é registrada pelo #emph[custo histórico], menos depreciação; alguns instrumentos financeiros e ativos biológicos, entre outros, são mensurados a valor justo. Ativos intangíveis gerados internamente, como marcas, carteira de clientes e capital humano, em geral não são reconhecidos, ao contrário dos adquiridos em combinações de negócios. Por isso, o PL contábil raramente coincide com o valor de mercado do capital próprio, e a razão entre os dois (preço sobre valor patrimonial, P/VPA) é o sinal de quanto o mercado vê além do que a contabilidade registra.

#exemplo("a Alfa Indústria S.A.")[
  Usaremos, dos Capítulos 2 a 11, a Alfa, uma empresa industrial hipotética. Os valores estão em R\$ milhões.

  #table(
    columns: (2.6fr, 1fr, 1fr, 2.6fr, 1fr, 1fr),
    table.header([Ativo], [Ano 0], [Ano 1], [Passivo e patrimônio líquido], [Ano 0], [Ano 1]),
    [Caixa e equivalentes], [100], [150], [Fornecedores], [130], [150],
    [Contas a receber], [260], [300], [Empréstimos (curto prazo)], [150], [200],
    [Estoques], [220], [250], [Obrigações fiscais e trabalhistas], [40], [50],
    [#strong[Ativo circulante]], [#strong[580]], [#strong[700]], [#strong[Passivo circulante]], [#strong[320]], [#strong[400]],
    [Imobilizado líquido], [1.700], [1.800], [Empréstimos (longo prazo)], [792], [800],
    [], [], [], [Capital social], [900], [900],
    [], [], [], [Reservas de lucros], [268], [400],
    [#strong[Ativo total]], [#strong[2.280]], [#strong[2.500]], [#strong[Passivo mais PL]], [#strong[2.280]], [#strong[2.500]],
  )

  O PL passou de 1.168 para 1.300: o lucro retido do ano foi de 132 (lucro de 264 menos dividendos de 132, como adiante). A dívida bruta (empréstimos de curto e longo prazos) é de 1.000 no ano 1, e a dívida líquida (dívida bruta menos caixa), de 850.
]

=== 2.3 A demonstração do resultado

A DRE segue o #strong[regime de competência]: receitas são reconhecidas quando ganhas, e custos e despesas, quando incorridos, independentemente do pagamento (art. 187, § 1º). Estrutura-se em cascata, da receita líquida ao lucro líquido:

#exemplo("DRE da Alfa, ano 1 (R$ milhões)")[
  #table(
    columns: (3fr, 1fr),
    table.header([Linha], [Valor]),
    [Receita líquida de vendas], [2.000],
    [(−) Custo dos produtos vendidos (CPV)], [(1.200)],
    [#strong[Lucro bruto]], [#strong[800]],
    [(−) Despesas de vendas, gerais e administrativas], [(300)],
    [#strong[Resultado operacional antes do resultado financeiro (EBIT)]], [#strong[500]],
    [(−) Despesas financeiras], [(120)],
    [(+) Receitas financeiras], [20],
    [#strong[Lucro antes do imposto (LAIR)]], [#strong[400]],
    [(−) Imposto de renda e contribuição social (34%)], [(136)],
    [#strong[Lucro líquido]], [#strong[264]],
  )

  A depreciação do ano foi de 120 (80 no CPV e 40 nas despesas operacionais), o que dá um EBITDA de $500 + 120 = 620$. Os dividendos foram de 132 (50% do lucro).
]

O #strong[EBIT] (lucro antes de juros e impostos) mede o resultado operacional; o #strong[EBITDA] soma a depreciação e a amortização e aproxima o caixa operacional antes de impostos, de investimentos e da variação do capital de giro. O EBITDA #emph[não] é definido pelas normas internacionais: fora de regra local, cada empresa o calcula à sua maneira, e há quem o tome como medida de caixa, o que ignora investimentos e capital de giro. No Brasil, a Resolução CVM 156/2022 fixou, para as companhias abertas que o divulgam, a fórmula do LAJIDA (EBITDA): resultado líquido mais tributos sobre o lucro, despesas financeiras líquidas, depreciação, amortização e exaustão, #emph[sem] exclusão de itens não recorrentes; a versão com outros ajustes deve ser chamada de "ajustada", acompanhar a versão padrão e trazer a conciliação com as demonstrações. Essa resolução deixa de vigorar em 1º de janeiro de 2027, revogada pela Resolução CVM 237/2025. A partir daí, valem as exigências do CPC 51 para as #emph[medidas de desempenho definidas pela administração], isto é, os subtotais de receitas e despesas usados em comunicações públicas e não previstos nas normas: devem constar de uma única nota explicativa, com a forma de cálculo e a conciliação com o subtotal contábil mais próximo. O próprio CPC 51 lista o lucro operacional antes de depreciação, amortização e reduções ao valor recuperável entre os subtotais que não se enquadram nessa categoria (item 118).

=== 2.4 A demonstração dos fluxos de caixa

A DFC classifica o movimento de caixa em três atividades:

- *Operacionais*: caixa gerado pela atividade principal (vendas, pagamentos a fornecedores e empregados, impostos).
- *De investimento*: aquisição e venda de ativos de longo prazo (imobilizado, intangível, participações).
- *De financiamento*: captação e pagamento de dívida, aumentos de capital, recompras e dividendos.

O #strong[método indireto] parte do lucro líquido e o ajusta por itens que não afetam o caixa (depreciação) e pelas variações das contas operacionais do balanço: um aumento de contas a receber ou de estoques consome caixa, e um aumento de fornecedores o libera.

#exemplo("DFC da Alfa, ano 1 (método indireto, R$ milhões)")[
  #table(
    columns: (3fr, 1fr),
    table.header([Linha], [Valor]),
    [Lucro líquido], [264],
    [(+) Depreciação (não afeta o caixa)], [120],
    [(−) Aumento de contas a receber (300 − 260)], [(40)],
    [(−) Aumento de estoques (250 − 220)], [(30)],
    [(+) Aumento de fornecedores (150 − 130)], [20],
    [(+) Aumento de obrigações fiscais e trabalhistas (50 − 40)], [10],
    [#strong[Caixa das atividades operacionais]], [#strong[344]],
    [Aquisição de imobilizado (variação do imobilizado 100 mais depreciação 120)], [(220)],
    [#strong[Caixa das atividades de investimento]], [#strong[(220)]],
    [Captação líquida de empréstimos (1.000 − 942)], [58],
    [Dividendos pagos], [(132)],
    [#strong[Caixa das atividades de financiamento]], [#strong[(74)]],
    [#strong[Variação do caixa] (344 − 220 − 74)], [#strong[50]],
  )

  O saldo de caixa passa de 100 para 150, o que concilia com o balanço. Neste exemplo, os juros pagos estão dentro do lucro líquido e, portanto, no caixa operacional; até os exercícios de 2026, as normas permitem classificá-los também como atividade de financiamento, desde que a política seja consistente. Com o CPC 51 (IFRS 18), a partir de 2027, a opção deixa de existir para as empresas não financeiras: os juros pagos passam às atividades de financiamento. Na Alfa, isso elevaria o caixa operacional sem que nada mudasse no negócio, o que mostra o cuidado necessário ao comparar períodos e empresas.
]

A DFC mostra o que a DRE esconde: a Alfa lucrou 264 e gerou 344 de caixa operacional (acima do lucro, porque a depreciação de 120 não é saída de caixa, menos 40 de aumento do capital de giro); desse caixa, 220 foram investidos e 132 distribuídos. Uma empresa pode ter lucro e quebrar por falta de caixa (se os recebíveis e os estoques crescem mais que a capacidade de financiá-los) ou ter prejuízo e gerar caixa (se a depreciação é alta e o giro é eficiente).

#exemplo("lucro sem caixa")[
  Uma empresa vende, em dezembro, mercadorias por R\$ 500 a prazo, com custo de R\$ 300 pago à vista. A DRE registra receita de 500, custo de 300 e lucro bruto de 200, mas o caixa do mês é de −300: o cliente só paga em janeiro. Se o lucro é distribuído como dividendo, a empresa precisa tomar crédito para pagá-lo. O lucro contábil é, portanto, medida de desempenho, e não de liquidez.
]

=== 2.5 As demonstrações se conectam

As demonstrações não são independentes. O lucro líquido da DRE, deduzidos os dividendos, aumenta as reservas de lucros do PL (DMPL). Os saldos iniciais e finais de caixa na DFC coincidem com o caixa do balanço. As variações de contas a receber, estoques, fornecedores e do imobilizado do balanço explicam as linhas da DFC. Essa amarração permite detectar erros e manipulações: se a DFC não concilia com o balanço, há algo errado.

#fig("fig_conexao", [Como as demonstrações se conectam: a DRE alimenta o PL, a DFC explica a variação do caixa no BP e as variações das contas do balanço são as ligações entre as duas.])

#atencao[
  #strong[Três pontos de atenção.] (i) O lucro retido no ano não é caixa guardado: ele foi aplicado em ativos (imobilizado, estoques e recebíveis). (ii) Dividendos pagos são decisão da empresa, enquanto o lucro depende de convenções contábeis. (iii) A dívida líquida depende da data do balanço: o caixa pode estar inflado por captação momentânea.
]

=== 2.6 Arrendamentos e reconhecimento de receita

Duas normas alteraram significativamente a leitura das demonstrações.

#strong[Arrendamentos (CPC 06, IFRS 16).] Quase todos os contratos de arrendamento, inclusive os que antes eram "aluguéis operacionais", passam a gerar, na data de início, um ativo de direito de uso e um passivo de arrendamento, pelo valor presente dos pagamentos futuros. O aluguel deixa de ser despesa operacional; resultam depreciação do ativo e juros do passivo. Com isso, o EBITDA #emph[sobe], a dívida #emph[sobe] e o resultado dos primeiros anos fica pior (as despesas ficam concentradas no início).

#exemplo("arrendamento reconhecido no balanço")[
  Uma empresa arrenda um imóvel por 5 anos, com pagamentos de R\$ 100 ao fim de cada ano, a uma taxa de 10% ao ano. O passivo e o ativo reconhecidos valem $100 times (1 - "1,10"^(-5)) / "0,10" = "379,08"$. No primeiro ano, a depreciação linear é de $"379,08" / 5 = "75,82"$ e os juros, de $"0,10" times "379,08" = "37,91"$: a despesa total é de 113,73, contra o aluguel de 100 pelo tratamento antigo. O EBITDA sobe 100 (o aluguel deixa de ser despesa operacional) e a dívida passa a incluir 379,08. Ao comparar empresas ou calcular endividamento, é preciso saber se os arrendamentos estão incluídos.
]

#strong[Reconhecimento de receita (CPC 47, IFRS 15).] A receita é reconhecida quando a empresa cumpre as obrigações de desempenho do contrato, e não necessariamente quando recebe. O modelo tem cinco etapas: identificar o contrato, identificar as obrigações de desempenho, determinar o preço da transação, alocar o preço às obrigações e reconhecer a receita quando (ou à medida que) cada obrigação é cumprida.

#exemplo("alocação do preço")[
  Uma empresa vende um equipamento e dois anos de manutenção por um preço total de R\$ 1.000. Vendidos separadamente, o equipamento custaria 900 e a manutenção, 300 (total de 1.200). O preço é alocado proporcionalmente aos preços de venda isolados: equipamento, $1.000 times 900 / 1.200 = 750$; manutenção, $1.000 times 300 / 1.200 = 250$. A receita de 750 é reconhecida na entrega, e a de 250, em 125 por ano ao longo da manutenção. Os fluxos de caixa não precisam seguir o mesmo calendário.
]

=== 2.7 Qualidade da informação contábil

O gestor tem discricionariedade sobre estimativas (vida útil dos ativos, provisões, momento de reconhecer receitas), e isso permite o #emph[gerenciamento de resultados]: suavizar lucros, antecipar receitas, adiar despesas. Alguns sinais de alerta: lucro persistentemente maior que o caixa operacional, crescimento de recebíveis e estoques bem acima do crescimento das vendas, mudanças frequentes de políticas contábeis, uso intenso de itens "não recorrentes" e opinião de auditoria com ressalva ou abstenção. O Capítulo 3 trata dessas medidas com mais detalhe; o Apêndice E do livro de Investimentos descreve o caso Americanas, em que falhas contábeis e de controle se tornaram risco de crédito.

#resumo[
  As companhias abertas apresentam balanço, DRE, DFC, DMPL, DVA e notas, sob normas convergentes às internacionais (CPC/IFRS). O balanço é a posição em uma data, e o ativo iguala passivo mais PL; custo histórico e intangíveis não reconhecidos fazem o valor contábil se afastar do de mercado. A DRE segue o regime de competência; EBIT e EBITDA são medidas intermediárias, e o EBITDA, não definido em norma, deve ser reconciliado. A DFC, pelo método indireto, ajusta o lucro por itens que não são caixa e pelas variações do capital de giro, e mostra o que a DRE não mostra: se a empresa gera caixa. As demonstrações se conectam pelo PL e pelo caixa. Arrendamentos aumentam EBITDA e dívida, e a receita reconhece-se por obrigação de desempenho cumprida.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Confundir lucro com caixa: a competência reconhece receitas e despesas em momento diferente do caixa.
  - Tratar o EBITDA como fluxo de caixa: ele ignora investimentos, capital de giro, impostos e juros.
  - Não ler as notas explicativas, onde estão as políticas contábeis, as contingências e os arrendamentos.
]

#exercicios[
  + Uma empresa tem ativo total de R\$ 3.000 e passivo circulante de 600. O passivo não circulante é de 1.200. Calcule o patrimônio líquido. Se o valor de mercado do capital próprio é de R\$ 2.700, calcule o P/VPA e comente.
  + Receita líquida de 5.000, CPV de 3.100, despesas operacionais (incluindo depreciação de 200) de 1.000, despesas financeiras líquidas de 150 e alíquota de 34%. Calcule lucro bruto, EBIT, EBITDA, LAIR e lucro líquido.
  + Lucro líquido de 180, depreciação de 60, aumento de contas a receber de 30, aumento de estoques de 20 e aumento de fornecedores de 15. Aquisição de imobilizado de 90, dividendos de 70 e captação líquida de dívida de 40. Calcule os três fluxos e a variação do caixa.
  + Uma empresa arrenda um equipamento por 4 anos, com pagamentos de R\$ 200 ao fim de cada ano, a 12% ao ano. Calcule o passivo inicial, a depreciação e os juros do primeiro ano, e o efeito do tratamento do CPC 06 sobre o EBITDA do primeiro ano.
  + Um contrato vende um software por R\$ 1.200, incluindo licença (preço isolado de 1.000) e suporte por dois anos (preço isolado de 500). Aloque o preço, e calcule a receita do primeiro ano.
  + Uma empresa vende R\$ 800 a prazo (recebimento no ano seguinte), com custo de R\$ 500 pago à vista, e não tem outras operações. Calcule lucro bruto e caixa do ano, e a necessidade de financiamento se distribuir 100% do lucro bruto como dividendo.
  + O patrimônio líquido inicial é de 800. No ano, o lucro líquido é de 150, são pagos dividendos de 60 e feito um aumento de capital de 100. Calcule o PL final e a taxa de retenção.
  + Uma empresa reporta lucro líquido de 300 e caixa operacional de 40. Liste três hipóteses que expliquem a diferença e um indicador de alerta que você acompanharia.
  + Por que o EBITDA não deve ser interpretado como fluxo de caixa operacional? Dê dois itens que ele ignora.
  + Uma empresa tem receita de 1.000, compras de insumos e serviços de 400 e depreciação de 50. Calcule o valor adicionado líquido produzido, e explique o que a DVA mostra que a DRE não mostra.
]

== Capítulo 3 --- Análise das demonstrações financeiras
#objetivos[
  - Calcular e interpretar indicadores de liquidez, atividade, endividamento, cobertura e rentabilidade.
  - Decompor o ROE (DuPont) e relacioná-lo ao ROIC e à alavancagem financeira.
  - Calcular o ciclo operacional, o ciclo financeiro e a necessidade de capital de giro.
  - Reconhecer os limites dos indicadores e usar o Z-score de Altman como sinal de alerta.
]

=== 3.1 Método e cuidados

A análise de demonstrações transforma valores absolutos em razões comparáveis no tempo, entre empresas e em relação a referências. Três técnicas se combinam: a #strong[análise horizontal] (variação de cada conta entre períodos), a #strong[análise vertical] (cada conta como percentual da receita ou do ativo) e a #strong[análise por indicadores]. Um indicador isolado informa pouco; a interpretação exige tendência, comparação com concorrentes do mesmo setor e conhecimento do modelo de negócio.

Cuidados gerais: (i) saldos (balanço) e fluxos (DRE) têm bases temporais diferentes, e o ideal é usar saldos médios quando há sazonalidade ou crescimento rápido; neste capítulo, usa-se o saldo final para simplificar. (ii) Políticas contábeis diferentes (método de custeio, vida útil, tratamento de arrendamentos) distorcem a comparação. (iii) A inflação afeta valores históricos. (iv) Indicadores têm sentido dentro de um setor: uma margem baixa não é ruim em varejo, nem uma margem alta é boa em si.

Os indicadores a seguir usam a Alfa Indústria S.A. (Capítulo 2). Convenções: ano de 365 dias; EBIT de 500, EBITDA de 620, lucro líquido de 264, receita de 2.000 e CPV de 1.200.

=== 3.2 Liquidez

Os indicadores de liquidez medem a capacidade de pagar obrigações de curto prazo.

#table(
  columns: (1.3fr, 1.4fr, 1.3fr, 1fr),
  table.header([Indicador], [Fórmula], [Alfa, ano 1], [Leitura]),
  [Liquidez corrente], [Ativo circulante / passivo circulante], [$700 / 400 = "1,75"$], [Cada real devido em 12 meses tem R\$ 1,75 de ativo circulante],
  [Liquidez seca], [(Ativo circulante − estoques) / passivo circulante], [$450 / 400 = "1,13"$], [Exclui o estoque, de realização incerta],
  [Liquidez imediata], [Caixa / passivo circulante], [$150 / 400 = "0,38"$], [Cobertura apenas com caixa],
  [Capital circulante líquido], [Ativo circulante − passivo circulante], [$700 - 400 = 300$], [Folga do giro financiada com fontes de longo prazo],
)

Liquidez corrente acima de 1 não garante pagamento em dia: depende do prazo de realização dos ativos e do vencimento das dívidas. Uma empresa com estoques de giro lento e dívidas vencendo pode estar sem caixa com liquidez corrente alta. Por outro lado, empresas com giro rápido e fornecedores que financiam a operação (varejo) operam com liquidez corrente baixa sem risco elevado.

=== 3.3 Atividade, ciclo financeiro e necessidade de capital de giro

Os #strong[prazos médios] medem a velocidade com que a empresa converte contas operacionais em caixa:

- *Prazo médio de recebimento* (PMR, ou #emph[DSO]): $"contas a receber" / "receita" times 365$.
- *Prazo médio de estocagem* (PME, ou #emph[DIO]): $"estoques" / "CPV" times 365$.
- *Prazo médio de pagamento* (PMP, ou #emph[DPO]): $"fornecedores" / "CPV" times 365$ (usa-se o CPV como aproximação das compras).

O #strong[ciclo operacional] é $"PMR" + "PME"$: tempo entre a compra do insumo e o recebimento da venda. O #strong[ciclo financeiro] (ou ciclo de caixa) é o ciclo operacional menos o PMP: o tempo que a empresa financia com recursos próprios ou de terceiros.

#exemplo("ciclo da Alfa")[
  $"PMR" = 300 / 2.000 times 365 = "54,8"$ dias; $"PME" = 250 / 1.200 times 365 = "76,0"$ dias; $"PMP" = 150 / 1.200 times 365 = "45,6"$ dias. O ciclo operacional é de $"54,8" + "76,0" = "130,8"$ dias e o ciclo financeiro, de $"130,8" - "45,6" = "85,2"$ dias. A #strong[necessidade de capital de giro] (NCG) é $"contas a receber" + "estoques" - "fornecedores" - "obrigações fiscais e trabalhistas" = 300 + 250 - 150 - 50 = 350$, ou $350 / 2.000 times 365 = "63,9"$ dias de receita. Cada real de crescimento da receita exige, em média, 17,5 centavos de capital de giro adicional ($350 / 2.000$).
]

#fig("fig_ciclo", [Ciclo operacional e ciclo financeiro da Alfa (ano 1): a empresa financia com capital próprio ou de terceiros os cerca de 85 dias entre o pagamento ao fornecedor e o recebimento do cliente.])

Prazos crescentes de recebimento ou de estocagem, com vendas que crescem menos, são sinais clássicos de deterioração: clientes com dificuldade de pagar, estoque obsoleto ou vendas antecipadas para cumprir metas. O Capítulo 11 trata da gestão desses prazos.

=== 3.4 Endividamento e cobertura

#table(
  columns: (1.4fr, 1.4fr, 1.2fr, 1fr),
  table.header([Indicador], [Fórmula], [Alfa, ano 1], [Leitura]),
  [Endividamento sobre o PL], [Dívida bruta / PL], [$1.000 / 1.300 = "0,77"$], [Quanto de dívida para cada real de capital próprio],
  [Dívida líquida sobre o EBITDA], [(Dívida bruta − caixa) / EBITDA], [$850 / 620 = "1,37"$ vez], [Anos de geração operacional para quitar a dívida líquida],
  [Dívida líquida sobre o capital investido], [Dívida líquida / (dívida líquida + PL)], [$850 / 2.150 = "39,5%"$], [Peso da dívida no financiamento],
  [Cobertura de juros (EBIT)], [EBIT / despesas financeiras], [$500 / 120 = "4,17"$ vezes], [Quantas vezes o resultado operacional cobre os juros],
  [Cobertura (EBITDA)], [EBITDA / despesas financeiras], [$620 / 120 = "5,17"$ vezes], [Versão com o caixa operacional aproximado],
)

Contratos de dívida costumam incluir #emph[covenants] financeiros (limites de dívida líquida sobre EBITDA ou de cobertura de juros, por exemplo); descumpri-los pode acelerar o vencimento da dívida (Capítulo 7 do livro de Investimentos). Esses indicadores devem considerar o perfil de vencimento: dívida de curto prazo elevada com caixa curto pressiona mais do que o mesmo total alongado. Na Alfa, 200 de 1.000 vencem em 12 meses, contra 150 de caixa.

=== 3.5 Rentabilidade e a decomposição DuPont

As margens medem a rentabilidade das vendas: a margem bruta da Alfa é $800 / 2.000 = 40%$; a margem EBIT, $500 / 2.000 = 25%$; a margem EBITDA, $620 / 2.000 = 31%$; e a margem líquida, $264 / 2.000 = "13,2%"$. Os retornos relacionam o lucro ao capital: o #strong[ROA] (retorno sobre o ativo) é $264 / 2.500 = "10,6%"$ e o #strong[ROE] (retorno sobre o patrimônio líquido), $264 / 1.300 = "20,3%"$ (com o PL final; com o PL médio de 1.234, seria 21,4%).

A decomposição de #strong[DuPont] separa o ROE em três fontes:
$ "ROE" = underbrace("LL" / "Receita", "margem líquida") times underbrace("Receita" / "Ativo", "giro do ativo") times underbrace("Ativo" / "PL", "multiplicador de alavancagem"). $
Para a Alfa: $"13,2%" times "0,80" times "1,92" = "20,3%"$. O ROE alto pode vir de margem, de eficiência no uso do ativo ou de endividamento, e as três têm riscos diferentes. A versão de cinco fatores separa também a carga tributária e a carga de juros:
$ "ROE" = underbrace("LL" / "LAIR", "carga tributária") times underbrace("LAIR" / "EBIT", "carga de juros") times underbrace("EBIT" / "Receita", "margem EBIT") times "giro" times "alavancagem". $
Na Alfa: $"0,66" times "0,80" times "0,25" times "0,80" times "1,92" = "20,3%"$.

#fig("fig_dupont", [Decomposição de DuPont do ROE da Alfa em cinco fatores: 0,66 × 0,80 × 0,25 × 0,80 × 1,92 = 20,3%.])

#exemplo("mesmo ROE, estratégias diferentes")[
  A Beta, uma rede varejista hipotética, tem margem líquida de 6%, giro do ativo de 1,6 e multiplicador de 2,1: ROE de $"0,06" times "1,6" times "2,1" = "20,2%"$, quase igual ao da Alfa (20,3%). A Alfa ganha em margem e a Beta, em giro; a Alfa depende do preço e do custo, e a Beta, da eficiência em vender rápido e da operação de varejo. O mesmo ROE esconde riscos diferentes: a Beta usa um pouco mais de alavancagem (2,1 contra 1,92) e depende de um giro alto, que exige capital de giro bem gerido. O ROE sozinho não distingue as duas.
]

=== 3.6 ROIC, valor econômico agregado e alavancagem

O ROE mistura o desempenho operacional com a estrutura de capital. Para isolar o primeiro, usa-se o #strong[retorno sobre o capital investido] (ROIC):
$ "ROIC" = "NOPAT" / "Capital investido", quad "NOPAT" = "EBIT" times (1 - t), $
em que o capital investido é a soma do patrimônio líquido e da dívida líquida (ou, pelo lado operacional, a NCG mais o imobilizado e demais ativos de longo prazo). Para a Alfa, NOPAT $= 500 times "0,66" = 330$, capital investido $= 1.300 + 850 = 2.150$ (que é igual à NCG de 350 mais o imobilizado de 1.800) e ROIC $= 330 / 2.150 = "15,3%"$.

O ROIC só tem sentido em comparação com o custo de capital (WACC, Capítulo 7). O #strong[valor econômico agregado] (EVA) é
$ "EVA" = "NOPAT" - "WACC" times "Capital investido" = ("ROIC" - "WACC") times "Capital investido". $
Com um WACC hipotético de 12%, o EVA da Alfa é $330 - "0,12" times 2.150 = 72$: a empresa gera 72 acima do retorno exigido por quem financia 2.150 de capital. Com um WACC de 16%, o EVA seria $330 - 344 = -14$: a empresa teria lucro contábil e destruiria valor. O ROIC é a medida de desempenho coerente com o objetivo de criar valor (Capítulo 1).

#proposicao("ROE, ROIC e alavancagem")[
  Seja $D$ a dívida líquida, $E$ o patrimônio líquido, $i$ o custo médio da dívida antes do imposto e $t$ a alíquota. Então
  $ "ROE" = "ROIC" + ("ROIC" - i (1 - t)) times D / E. $
  O endividamento amplifica o ROE quando o ROIC supera o custo da dívida após impostos, e o reduz quando não supera.
]

#exemplo("alavancagem na Alfa")[
  O custo líquido da dívida é $100 / 850 = "11,8%"$ antes do imposto e $"7,8%"$ depois dele, e $D / E = 850 / 1.300 = "0,65"$. O ROE é $"15,3%" + ("15,3%" - "7,8%") times "0,65" = "20,3%"$: 5 pontos percentuais vêm da alavancagem. Se a Alfa tivesse ROIC de 5% (com o mesmo custo da dívida), o ROE seria $5% + (5% - "7,8%") times "0,65" = "3,2%"$: a dívida amplifica a queda. A alavancagem multiplica o risco do acionista, e por isso o ROE não pode ser comparado entre empresas com estruturas de capital distintas sem considerar o ROIC.
]

=== 3.7 Probabilidade de dificuldades financeiras: o Z-score de Altman

Altman (1968) estimou, por análise discriminante, uma combinação de cinco indicadores que separava empresas industriais americanas que faliram das que sobreviveram:
$ Z = "1,2" X_1 + "1,4" X_2 + "3,3" X_3 + "0,6" X_4 + "1,0" X_5, $
com $X_1$ capital circulante líquido sobre ativo total; $X_2$ lucros retidos sobre ativo total; $X_3$ EBIT sobre ativo total; $X_4$ valor de mercado do patrimônio líquido sobre passivo total; e $X_5$ receita sobre ativo total. Pontuações abaixo de 1,81 indicam alto risco ("zona de perigo"), e acima de 2,99, risco baixo; entre as duas, a "zona cinzenta".

Para a Alfa, com um valor de mercado hipotético de 3.600 para o capital próprio: $X_1 = 300 / 2.500 = "0,12"$, $X_2 = 400 / 2.500 = "0,16"$, $X_3 = 500 / 2.500 = "0,20"$, $X_4 = 3.600 / 1.200 = "3,0"$ e $X_5 = "0,80"$, logo $Z = "0,144" + "0,224" + "0,66" + "1,8" + "0,8" = "3,63"$: zona segura. O resultado depende do valor de mercado: com o valor contábil do patrimônio líquido (1.300), $X_4 = 1.300 / 1.200 = "1,08"$ e $Z = "2,48"$, na zona cinzenta.

#atencao[
  #strong[O Z-score é um sinal de alerta, não uma sentença.] O modelo foi estimado com dados americanos de empresas industriais de capital aberto da década de 1960, e há versões posteriores para empresas não industriais e de capital fechado. O ponto de corte não vale para qualquer setor ou país; instituições financeiras exigem outros modelos. Use-o como triagem, junto com o fluxo de caixa, o perfil da dívida e a análise qualitativa.
]

=== 3.8 Roteiro de uma análise

Um roteiro mínimo de análise combina as ferramentas deste capítulo:

+ #strong[Qualidade e contexto]: opinião do auditor, notas explicativas, políticas contábeis, arrendamentos, partes relacionadas e contingências.
+ #strong[Crescimento e margens]: receita, margem bruta e margem EBIT em série histórica; comparação com concorrentes.
+ #strong[Retorno]: ROIC, spread sobre o WACC e DuPont; avaliar se o ROE vem de operação ou de alavancagem.
+ #strong[Capital de giro]: prazos e NCG; comparar crescimento de recebíveis e estoques com o da receita.
+ #strong[Caixa]: conversão de lucro em caixa (caixa operacional / lucro líquido), investimentos e fluxo de caixa livre (Capítulo 4).
+ #strong[Solvência e liquidez]: dívida líquida sobre EBITDA, cobertura de juros, perfil de vencimentos, covenants.
+ #strong[Síntese]: o que está criando ou destruindo valor, e que risco precisa de cenário alternativo.

#resumo[
  A análise de demonstrações combina análise horizontal, vertical e por indicadores, sempre com tendência, referência setorial e cuidado com as políticas contábeis. A liquidez mede a capacidade de pagar o curto prazo; os prazos médios e a NCG medem o ciclo financeiro e a necessidade de capital de giro; o endividamento e a cobertura medem solvência. A decomposição de DuPont separa o ROE em margem, giro e alavancagem (e, em cinco fatores, carga tributária e de juros). O ROIC isola o desempenho operacional, e o EVA o confronta com o custo de capital; o ROE é igual ao ROIC mais o efeito da alavancagem, positivo apenas se o ROIC supera o custo da dívida após impostos. O Z-score de Altman é um sinal de alerta de dificuldades financeiras, com limites.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Comparar índices entre setores com estruturas diferentes sem cuidado.
  - Calcular índices de prazo com saldo final em empresas sazonais ou em forte crescimento.
  - Ler o ROE sem decompô-lo: um ROE alto pode vir de alavancagem, e não de operação; e usar o Z de Altman como veredito, quando é um indicador.
]

#exercicios[
  + Uma empresa tem ativo circulante de R\$ 900, passivo circulante de 600 e estoques de 300. Calcule liquidez corrente, liquidez seca e capital circulante líquido, e comente.
  + Receita anual de 3.600, CPV de 2.160, contas a receber de 400, estoques de 270 e fornecedores de 180 (ano de 365 dias). Calcule PMR, PME, PMP, ciclo operacional e ciclo financeiro.
  + Dívida bruta de 1.200, caixa de 300, EBITDA de 600, EBIT de 450, despesas financeiras de 150 e PL de 900. Calcule dívida líquida sobre EBITDA, dívida bruta sobre PL e coberturas de juros por EBIT e por EBITDA.
  + Lucro líquido de 120, receita de 1.500, ativo total de 1.250 e PL de 500. Calcule margem líquida, giro do ativo, multiplicador de alavancagem e ROE (DuPont de três fatores). Calcule também o ROA.
  + EBIT de 400, despesas financeiras de 100, alíquota de 34%, receita de 2.000, ativo de 2.500 e PL de 1.250. Calcule os cinco fatores do DuPont e o ROE.
  + NOPAT de 330 e capital investido de 2.150. Calcule o ROIC e o EVA com WACC de 12% e com WACC de 16%.
  + Com ROIC de 15%, custo da dívida após impostos de 7% e dívida líquida sobre PL de 0,8, calcule o ROE. Repita com ROIC de 5%.
  + Calcule o Z-score de Altman com $X_1 = "0,05"$, $X_2 = "0,08"$, $X_3 = "0,10"$, $X_4 = "1,2"$ e $X_5 = "1,1"$, e classifique.
  + A Alfa e a Beta têm ROE parecido, mas a primeira com margem alta e giro baixo, e a segunda com margem baixa e giro alto. Que informações adicionais você pediria para decidir qual tem mais risco?
  + A receita sobe de 1.000 para 1.200, e as contas a receber, de 150 para 217,50. Calcule o PMR antes e depois, e dê duas hipóteses para a mudança.
]
