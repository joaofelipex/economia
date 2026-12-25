#import "estilo.typ": *

= Parte V --- Eventos Corporativos

== Capítulo 13 --- Fusões e aquisições
#objetivos[
  - Classificar operações de fusão, aquisição e reorganização societária e discutir motivações econômicas.
  - Avaliar uma aquisição pelo valor das sinergias e pelo prêmio pago, e dividir o ganho entre adquirente e alvo.
  - Comparar pagamento em caixa e em ações, calcular o impacto sobre o lucro por ação e explicar por que não mede valor.
  - Explicar a aquisição alavancada (LBO), as defesas e o arcabouço regulatório brasileiro (tag along, OPA, defesa da concorrência).
]

=== 13.1 Tipos e motivações

Uma #strong[aquisição] ocorre quando uma empresa compra o controle de outra, por compra de ações ou de ativos; uma #strong[fusão] combina duas empresas em uma só. No direito societário brasileiro, a #strong[incorporação] absorve uma sociedade em outra, que a sucede; a #strong[fusão] cria uma sociedade nova a partir de duas ou mais; a #strong[cisão] transfere parte do patrimônio a outra sociedade (arts. 227 a 229 da Lei 6.404/1976). Em termos econômicos, as aquisições podem ser #emph[horizontais] (concorrentes), #emph[verticais] (cliente ou fornecedor) ou #emph[conglomeradas] (setores distintos).

As motivações legítimas são #strong[sinergias] (o valor da empresa combinada excede a soma das partes): #emph[operacionais] (economias de escala e de escopo, eliminação de custos duplicados, crescimento da receita por complementaridade), #emph[financeiras] (maior capacidade de endividamento, aproveitamento de prejuízos fiscais) e #emph[gerenciais] (melhor gestão do alvo). Outras razões são o #emph[mercado de controle] (um gestor melhor compra uma empresa mal administrada e a valoriza, disciplinando gestores) e a #emph[diversificação], que por si só não cria valor para acionistas, que podem diversificar sozinhos. Também existem motivações #emph[de agência]: gestores que buscam crescimento e poder (#emph[empire building]) e a #emph[hubris] de Roll (1986), a tendência de os adquirentes superestimarem sua capacidade de criar valor e pagarem em excesso.

A evidência, em muitos estudos (Jensen e Ruback, 1983; Andrade, Mitchell e Stafford, 2001), é que os acionistas do #emph[alvo] ganham de modo substancial (prêmios típicos de 20% a 40%), enquanto os do #emph[adquirente] ganham, em média, pouco ou perdem; o efeito combinado é positivo, mas pequeno. A moral é que a #emph[maior parte do valor das sinergias é transferida ao alvo] pelo prêmio, e que só se cria valor para o adquirente se as sinergias superarem o prêmio.

=== 13.2 Valor da aquisição: sinergias e prêmio

#proposicao("ganho do adquirente em caixa")[
  Seja $V_A$ o valor do adquirente, $V_B$ o do alvo (de mercado, sem a operação), $S$ o valor presente das sinergias e $P$ o preço pago pelo alvo (em caixa). O valor para os acionistas do adquirente é $V_A + V_B + S - P$, e o VPL da aquisição é
  $ "VPL"_A = S - (P - V_B) = S - "prêmio". $
  O prêmio $P - V_B$ é o ganho dos acionistas do alvo. A aquisição só cria valor para o adquirente se $S > "prêmio"$.
]

#exemplo("sinergias e prêmio em caixa (R$ milhões)")[
  Adquirente com valor de 1.000 (100 milhões de ações, R\$ 10) e alvo com valor de mercado de 400. Uma redução de custos que gera 21 por ano após impostos, perpétua, a 14%, vale $21/"0,14" = 150$ de sinergias. A adquirente paga 480 em caixa (prêmio de 80, ou 20%). Então $"VPL"_A = 150 - 80 = 70$; o valor do adquirente passa a $1.000 + 400 + 150 - 480 = 1.070$, ou R\$ 10,70 por ação. O alvo ganha 80; o ganho total é 150. Se pagasse 600 (prêmio de 200, ou 50%), o VPL seria $150 - 200 = -50$: a aquisição destruiria valor mesmo com sinergias reais.
]

O preço máximo que o adquirente pode pagar é $V_B + S$ (ele fica indiferente), e o mínimo aceitável para o alvo é $V_B$, seu valor sem a operação (na prática, com algum prêmio, porque os acionistas raramente cedem o controle pelo preço de tela). A faixa entre os dois é o #emph[excedente de negociação]: o prêmio determina quem fica com a sinergia. Duas cautelas: as sinergias devem ser avaliadas com a taxa do seu risco sistemático (cortes de custo têm risco próximo ao do negócio do alvo; sinergias de receita, em geral, maior), com a chance de não se realizarem refletida nos fluxos esperados e não em um adicional arbitrário na taxa (Capítulo 6), e com custos de integração e de #emph[dis-sinergias] (perda de clientes e funcionários), e o valor de mercado do alvo já pode incorporar a expectativa de uma aquisição.

=== 13.3 Caixa ou ações

O pagamento pode ser em #strong[caixa] (financiado por recursos internos ou dívida), em #strong[ações] do adquirente ou misto. A forma altera quem suporta o risco. Em caixa, o adquirente fica com todo o risco e o ganho das sinergias; em ações, os acionistas do alvo tornam-se acionistas da empresa combinada e compartilham o risco de as sinergias não se concretizarem.

#exemplo("a mesma aquisição pagando em ações")[
  Pagando 480 em ações (valor aos preços de mercado antes do anúncio: R\$ 10 por ação), o adquirente emite 48 milhões de ações. A empresa combinada vale $1.000 + 400 + 150 = 1.550$, com 148 milhões de ações: R\$ 10,47 cada. Os acionistas do alvo recebem ações no valor de $48 times "10,473" = "502,7"$ (ganho de 102,7, mais que os 80 do prêmio nominal, porque participam das sinergias), e os do adquirente, $100 times "10,473" = "1.047,3"$ (ganho de 47,3, contra 70 em caixa). O ganho total, 150, é o mesmo; muda a divisão: os acionistas do alvo ficam com 32,4% da empresa combinada. Se as sinergias não vierem, parte da perda cai sobre eles.
]

#strong[Impacto sobre o lucro por ação.] Os adquirentes costumam acompanhar o efeito da operação sobre o LPA (#emph[accretion] ou #emph[dilution]). O resultado depende da comparação entre o P/L do adquirente e o P/L implícito no preço pago.

#exemplo("acréscimo ou diluição do LPA")[
  Adquirente com lucro líquido de 80 e 100 milhões de ações (LPA de R\$ 0,80, P/L de 12,5); alvo com lucro líquido de 40, comprado por 480 (P/L pago de 12,0). Em ações: lucro combinado de 120 e 148 milhões de ações, LPA de R\$ 0,811: acréscimo de 1,4%, porque o P/L pago (12,0) é menor que o do adquirente (12,5). Em caixa, financiado por dívida a 11%, o lucro cai pelos juros após impostos ($480 times "0,11" times "0,66" = "34,85"$): LPA de $(120 - "34,85")/100 = "R$ 0,852"$, acréscimo de 6,4%. Se pagasse 600 em ações (P/L pago de 15,0), emitiria 60 milhões e o LPA seria $120/160 = "R$ 0,75"$, diluição de 6,3%, e o VPL, negativo (−50).
]

O LPA #strong[não é medida de valor]: operações de VPL negativo podem ser aditivas, se o adquirente tem P/L alto, e operações de VPL positivo podem diluir. Importa o valor presente das sinergias frente ao prêmio, e o risco assumido.

=== 13.4 Aquisição alavancada

Em uma #strong[aquisição alavancada] (#emph[leveraged buyout], LBO), um investidor financeiro (fundo de #emph[private equity]) compra uma empresa financiando a maior parte com dívida garantida pelos ativos e fluxos da própria empresa-alvo. O retorno vem de: pagamento da dívida com os fluxos da empresa (que aumenta a parcela do capital próprio), crescimento do EBITDA e variação do múltiplo na saída. Também se explora a disciplina da dívida (Capítulo 8) e a redução de custos de agência.

#exemplo("retorno de uma LBO simplificada")[
  Compra de uma empresa com EBITDA de 125 por 8 vezes, ou seja, EV de 1.000, com dívida de 600 (60%) e capital próprio de 400. Em cinco anos, o EBITDA cresce para 160, a dívida é reduzida a 350, e a empresa é vendida pelo mesmo múltiplo (8 vezes): $"EV" = 1.280$ e capital próprio de $1.280 - 350 = 930$. O múltiplo do capital investido é $930/400 = "2,33"$ e a TIR é de $("2,325")^(1/5) - 1 = "18,4%"$. Se o múltiplo de saída fosse de 7 vezes, o EV seria de 1.120, o capital próprio de 770, o múltiplo de 1,93 e a TIR de 14,0%: a alavancagem amplia o efeito do múltiplo de saída.
]

A LBO tem sentido quando a empresa tem fluxos estáveis para suportar o serviço da dívida e potencial de melhoria operacional. Seu risco é o de #emph[dificuldades financeiras] (Capítulos 8 e 14): a dívida alta transforma a queda do EBITDA em crise.

=== 13.5 Ofertas hostis e defesas

Quando a administração do alvo se opõe, o adquirente pode apelar diretamente aos acionistas, com uma oferta pública de aquisição (OPA) #emph[hostil]. As defesas incluem: #strong[cláusulas estatutárias] que dificultam a tomada de controle (limites ao exercício do voto, quóruns qualificados), a #strong[pílula de veneno] (#emph[poison pill]\; na versão brasileira, cláusula que obriga quem ultrapassar certa participação, tipicamente de 15% a 30%, a lançar OPA por todas as ações, a preço mínimo, o que encarece a tomada), a busca de um #emph[cavaleiro branco] (outro adquirente preferível), a recompra de ações e a reestruturação da empresa. As defesas podem proteger acionistas, ao forçar maior preço, ou gestores, ao entrincheirá-los em detrimento dos acionistas (Capítulo 1): o resultado depende de quem decide.

=== 13.6 Arcabouço regulatório brasileiro

#mercado[
  Quatro elementos têm peso especial no Brasil, e as normas devem ser conferidas na versão vigente. (i) #strong[Alienação de controle:] a Lei 6.404/1976 (art. 254-A) exige que o adquirente de controle de companhia aberta faça OPA aos acionistas minoritários titulares de ações com direito de voto, por, no mínimo, 80% do valor pago ao controlador; o Novo Mercado exige 100% (Capítulo 1). (ii) #strong[OPA para saída do mercado ou do segmento:] a Resolução CVM 215/2024 (em vigor desde outubro de 2025, e que revogou a Resolução CVM 85/2022) trata das ofertas públicas de aquisição de ações de companhia aberta, incluindo as de cancelamento de registro, as por aumento de participação e as por alienação de controle. (iii) #strong[Direito de recesso:] nas operações de incorporação, fusão ou cisão, o acionista dissidente pode ter direito de retirar-se mediante reembolso (art. 137 da Lei 6.404/1976, que remete ao art. 136), a reclamar em 30 dias da publicação da ata; no caso de fusão, incorporação e participação em grupo de sociedades, não há direito de retirada para a espécie ou classe de ações com liquidez e dispersão (negociadas em índice e com menos da metade em poder do controlador), e na cisão só há direito de retirada se ela mudar o objeto social, reduzir o dividendo obrigatório ou levar a participar de grupo de sociedades. (iv) #strong[Defesa da concorrência:] a Lei 12.529/2011 (art. 88) exige a notificação ao CADE de atos de concentração em que um dos grupos tenha faturamento bruto anual no Brasil de pelo menos R\$ 750 milhões e o outro, de pelo menos R\$ 75 milhões (a lei fixou R\$ 400 milhões e R\$ 30 milhões e permitiu ajuste por portaria; os valores atuais são os da Portaria Interministerial 994/2012 e, até onde a consulta indicou, não alterados desde então; há proposta de elevação em estudo, da ordem de R\$ 2 bilhões e R\$ 200 milhões, que não estava em vigor na data da consulta); a operação não pode ser consumada antes da decisão, sob pena de nulidade e multa, e a análise leva até 240 dias, prorrogáveis por mais 60 ou 90 (art. 88, §§ 2º, 3º e 9º).
]

Além disso, a operação demanda #strong[due diligence] (financeira, fiscal, trabalhista, ambiental e jurídica), contratos de compra e venda com declarações e garantias, mecanismos de ajuste de preço (#emph[earn-out], pagamento condicionado a resultados futuros) e a integração, em que, na prática, muitas operações perdem seu valor.

#resumo[
  Aquisições criam valor quando as sinergias superam o prêmio; os acionistas do alvo costumam ficar com a maior parte do ganho, e os do adquirente ganham pouco ou perdem, em linha com a evidência. O VPL em caixa é sinergia menos prêmio; pagando em ações, divide-se também o risco das sinergias. O LPA pode subir ou cair conforme os P/Ls, mas não mede valor. A LBO combina dívida e disciplina para retorno do capital próprio, e depende do múltiplo de saída e do serviço da dívida. Defesas contra ofertas hostis podem proteger ou entrincheirar. No Brasil, os pontos centrais são o tag along (art. 254-A), as OPAs (Resolução CVM 215/2024), o direito de recesso e a notificação ao CADE.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Aprovar uma aquisição porque o LPA sobe: o critério é sinergia contra prêmio.
  - Pagar ao alvo, pelo prêmio, as sinergias que ainda não existem, sem custos de integração.
  - Esquecer a regulação: tag along, OPA, direito de recesso e notificação ao CADE.
]

#exercicios[
  + Adquirente de valor 2.000 e alvo de valor 600. O alvo é comprado por 750 em caixa, e as sinergias valem 200. Calcule o prêmio, o VPL do adquirente, o ganho do alvo e o valor da empresa combinada após pagar o preço.
  + Qual o preço máximo que o adquirente do exercício anterior pode pagar? E o prêmio máximo em porcentagem do valor de mercado do alvo?
  + Adquirente com 200 milhões de ações a R\$ 15 (valor de 3.000), alvo com valor de 900, sinergias de 300. Pagamento em ações no valor de 1.050. Calcule o número de ações emitidas, o preço por ação da empresa combinada, o ganho dos acionistas do alvo e o dos acionistas do adquirente.
  + Adquirente com 200 milhões de ações a R\$ 15 e lucro líquido de 300 (P/L de 10); lucro líquido do alvo de 90. O preço pago é de 1.080 em ações do adquirente. Calcule o LPA antes e depois e indique acréscimo ou diluição. O que mudaria se o preço fosse de 1.500?
  + Com os dados do exercício anterior (preço de 1.080), considere pagamento em caixa financiado por dívida a 12%, alíquota de 34%. Calcule o LPA após a operação.
  + Uma LBO compra empresa por 6 vezes o EBITDA de 200, com 70% de dívida. Após quatro anos, o EBITDA é de 240, a dívida caiu para 600 e a venda é por 6 vezes. Calcule o múltiplo do capital e a TIR.
  + Calcule também a TIR do exercício anterior se o múltiplo de saída for 5 vezes, e discuta o papel da alavancagem.
  + Uma operação envolve um grupo com faturamento de R\$ 1,2 bilhão no Brasil e outro com R\$ 60 milhões. É necessário notificar o CADE? E se o segundo tiver R\$ 90 milhões?
  + Um controlador vende 55% das ações com voto de uma companhia aberta por R\$ 20 por ação, fora do Novo Mercado. Qual o preço mínimo da OPA aos minoritários com voto, segundo o art. 254-A? E no Novo Mercado?
  + Dê três razões por que muitas aquisições não criam valor para o adquirente e duas salvaguardas de governança.
]

== Capítulo 14 --- Reestruturação e insolvência
#objetivos[
  - Distinguir dificuldades financeiras, inadimplência, insolvência e falência, e reconhecer seus sinais e custos.
  - Comparar reorganização e liquidação pelo valor de continuidade e o de liquidação.
  - Descrever a reestruturação extrajudicial e o processo de recuperação judicial, extrajudicial e de falência pela Lei 11.101/2005, com as mudanças da Lei 14.112/2020.
  - Aplicar a ordem de pagamento aos credores e analisar conflitos como o de subinvestimento nas dificuldades.
]

=== 14.1 Dificuldades financeiras e insolvência

Uma empresa está em #strong[dificuldade financeira] quando seus fluxos não cobrem as obrigações. Há dois sentidos de insolvência: o de #emph[fluxo] (não consegue pagar as dívidas que vencem) e o de #emph[estoque] (o valor dos ativos é menor que o das dívidas). Uma empresa pode ser insolvente por fluxo e solvente por estoque (a crise de liquidez, em que o saldo de tesouraria é negativo, Capítulo 11, mas o negócio vale mais que a dívida), e a tarefa é distinguir uma crise de #emph[liquidez] de uma de #emph[insolvência estrutural]: na primeira, a renegociação de prazos costuma bastar; na segunda, é preciso reduzir dívidas ou mudar o negócio.

Os sinais de alerta incluem: queda da cobertura de juros e geração de caixa; deterioração da NCG e do saldo de tesouraria; descumprimento de covenants; dependência de renovações de crédito de curto prazo; atrasos a fornecedores e a obrigações tributárias; e quedas do #emph[rating] e do preço da dívida. Modelos como o Z-score de Altman (Capítulo 3) e os modelos de probabilidade de inadimplência condensam esses sinais. Os custos de dificuldades (diretos e indiretos, Capítulo 8) crescem à medida que a crise se aprofunda, e por isso a ação antecipada é, em regra, melhor.

=== 14.2 Reestruturação operacional e financeira

A reestruturação busca restabelecer a viabilidade. Pode ser #strong[operacional] (cortar custos, vender ativos não essenciais, descontinuar unidades, renegociar contratos e melhorar o capital de giro) ou #strong[financeira] (alterar o passivo): #emph[alongar prazos], #emph[reduzir juros], #emph[trocar dívida por ações] (conversão de dívida em capital), #emph[perdão parcial], #emph[nova captação] com garantias e #emph[aumento de capital] pelos acionistas. A solução ótima depende da causa da crise.

A negociação #strong[extrajudicial] (#emph[workout]) evita os custos do processo judicial, mas enfrenta dois obstáculos: o #strong[problema do carona] (#emph[holdout]), em que cada credor prefere que os outros aceitem perdas e ele receba em valor integral, e o #strong[problema de coordenação], pois credores diversos têm interesses diferentes. A lei oferece mecanismos que superam esses obstáculos impondo a decisão da maioria à minoria dissidente (item 14.4).

=== 14.3 Continuidade ou liquidação

A decisão econômica central é se a empresa vale mais em continuidade (#emph[going concern]) ou liquidada. Se o valor de continuidade $V_c$ supera o de liquidação $V_l$, a empresa deve ser reorganizada, e a divisão do valor entre os credores é um problema de negociação; se $V_l > V_c$, a liquidação é a melhor solução, e o processo deve ser rápido para preservar o valor dos ativos. Em ambos os casos, o ponto de partida é a #strong[ordem de prioridade] dos credores.

#strong[A ordem de pagamento na falência (art. 83 da Lei 11.101/2005).] Depois de pagos os créditos extraconcursais (art. 84, que inclui despesas do processo e financiamentos autorizados durante a recuperação), a classificação é: (I) créditos trabalhistas, limitados a 150 salários mínimos por credor, e os de acidentes de trabalho; (II) créditos com garantia real, até o valor do bem gravado; (III) créditos tributários, exceto as multas tributárias; (VI) créditos quirografários, que incluem os não previstos nos demais incisos, os saldos dos créditos não cobertos pelo produto da venda dos bens que os garantem e o excedente trabalhista acima do limite de 150 salários mínimos; (VII) multas contratuais e penas pecuniárias, incluídas as multas tributárias; (VIII) créditos subordinados, entre eles os previstos em lei ou em contrato e os dos sócios e administradores sem vínculo empregatício cuja contratação não tenha observado condições comutativas e práticas de mercado; e (IX) juros vencidos após a decretação da falência. Os incisos IV e V (privilégios especial e geral) foram revogados pela Lei 14.112/2020, e os créditos que tenham esses privilégios em outras normas integram hoje a classe dos quirografários (§6º). O valor do bem dado em garantia real, para o inciso II, é o que se arrecada efetivamente com sua venda (§1º). O direito de sócio de receber sua parcela do capital na liquidação não é oponível à massa (§2º): os sócios, nessa qualidade, ficam atrás dos credores.

#exemplo("liquidação e reorganização (R$ milhões)")[
  Uma empresa deve 50 de créditos trabalhistas, 400 a um banco com garantia real sobre ativos que valem 350, e 450 a credores quirografários (fornecedores e debenturistas): 900 de dívidas. Na #strong[liquidação], os ativos rendem 450. Paga-se: trabalhistas, 50 (100%); garantia real, 350 (o valor do bem) e o saldo de 50 do banco vira crédito quirografário; restam 50 a repartir entre 500 de créditos quirografários (450 mais 50 do saldo bancário): 10% cada. O banco recebe $350 + 5 = 355$, e os quirografários, 45. Na #strong[reorganização], se o negócio em continuidade vale 800, os mesmos credores podem receber, em valor presente, trabalhistas 50, banco 400 e quirografários 350 (77,8% do crédito), conforme um plano. Nenhum credor fica pior que na liquidação (os trabalhistas recebem o mesmo) e o banco e os quirografários ficam melhor (a Figura 12); o que está em disputa é como repartir entre os credores a perda de 100, a diferença entre os 900 devidos e os 800 de valor de continuidade.
]

#fig("fig_cascata", [Pagamentos por classe em dois cenários. Na liquidação (450), a garantia real é paga pelo valor do bem e os quirografários ficam com 10%; na reorganização (800), os quirografários recebem 77,8%. A diferença entre os valores de continuidade e de liquidação é o ganho da reorganização.])

=== 14.4 O processo no Brasil: Lei 11.101/2005

A Lei 11.101/2005, alterada pela Lei 14.112/2020, regula a recuperação judicial, a recuperação extrajudicial e a falência do empresário e da sociedade empresária (fatos conferidos no texto consolidado da Câmara dos Deputados).

#strong[Recuperação judicial.] O devedor pede o processamento; deferido, suspendem-se as ações e execuções contra ele (#emph[stay period]) por 180 dias, prorrogáveis uma única vez por igual período, em caráter excepcional, desde que o devedor não tenha contribuído para o atraso (art. 6º, §4º). O devedor apresenta o plano de recuperação em 60 dias, prazo improrrogável, sob pena de falência (art. 53), com meios de recuperação, demonstração de viabilidade e laudo econômico-financeiro. Se o prazo da suspensão passa sem deliberação sobre o plano do devedor, faculta-se aos credores propor plano alternativo; se não o apresentarem em 30 dias, as suspensões deixam de valer, e, se o apresentarem, elas perduram por 180 dias contados do fim do prazo do §4º (art. 6º, §4º-A). O mesmo caminho abre-se quando a assembleia rejeita o plano do devedor e os credores, por mais da metade dos créditos presentes, concedem a si mesmos 30 dias para apresentar o seu (art. 56, §§4º e 5º); o plano dos credores só é votado se tiver apoio escrito de mais de 25% dos créditos totais (ou de mais de 35% dos créditos dos presentes), se não impuser ao devedor ou aos sócios sacrifício maior que o da liquidação, entre outras condições (art. 56, §6º). Os credores votam em #strong[classes] (art. 41): (I) trabalhistas e de acidentes de trabalho; (II) com garantia real; (III) quirografários, com privilégio especial ou geral e subordinados; (IV) microempresas e empresas de pequeno porte.

#strong[Aprovação do plano (art. 45).] Todas as classes devem aprovar. Nas classes II e III, é preciso mais da metade do valor dos créditos presentes #emph[e] a maioria simples dos credores presentes (por cabeça); nas classes I e IV, a maioria simples dos credores presentes, independentemente do valor (§§1º e 2º). Não vota, nem conta para o quórum, o credor cujo crédito o plano não altera em valor nem em condições de pagamento (§3º). O credor com garantia real vota na classe II até o valor do bem gravado e na classe III pelo restante do crédito (art. 41, §2º). O devedor pode ainda comprovar a aprovação por termo de adesão dos credores, com o mesmo quórum, e dispensar a assembleia (art. 56-A).

#strong[Aprovação forçada (#emph[cram down], art. 58, §1º).] Se o plano não obteve o quórum do art. 45, o juiz pode concedê-lo se, cumulativamente: (I) obteve o voto favorável de credores que representem mais da metade do valor de todos os créditos presentes, independentemente de classes; (II) foi aprovado por três classes (ou, se há só três classes votantes, por duas, ou, se só duas, por uma); (III) na classe que o rejeitou, teve o voto favorável de mais de um terço dos credores, computados na forma dos §§1º e 2º do art. 45; e o plano não pode dar tratamento diferenciado aos credores da classe dissidente (§2º). Rejeitado o plano sem preencher esses requisitos, a recuperação converte-se em falência (art. 58-A).

#exemplo("votação por classes (R$ milhões)")[
  Quatro classes. Classe I (trabalhistas): créditos de 50, dos quais 45 votam a favor; 14 dos 20 credores presentes votam a favor. Classe II (garantia real): um banco único, com 200 garantidos por bem de valor igual ou superior (por isso vota inteiro na classe II, art. 41, §2º), vota contra. Classe III (quirografários): 600, dos quais 390 (65%) a favor, e 60% dos credores presentes a favor. Classe IV (ME/EPP): 30, dos quais 20 a favor, com 3 dos 5 credores a favor. Pelo art. 45: a classe I aprova (70% dos credores); a III aprova (65% do valor e 60% dos credores, cumulativamente); a IV aprova (60%); a II rejeita. O plano não passa, porque todas as classes devem aprovar. No #emph[cram down] (art. 58, §1º): (I) o valor favorável é $45 + 390 + 20 = 455$ de um total de 880 presentes (51,7%), requisito satisfeito; (II) três classes aprovaram, satisfeito; (III) na classe II, que rejeitou, nenhum credor votou a favor (0% é menor que um terço), e o requisito não é satisfeito. A recuperação não pode ser concedida por esse caminho. Com um único credor com garantia real, esse credor tem, na prática, poder de veto, salvo se o juiz declarar nulo o voto por abusividade, o que a lei só admite quando ele é manifestamente exercido para obter vantagem ilícita (art. 39, §6º).
]

#strong[Financiamento durante a recuperação.] A Lei 14.112/2020 criou, no art. 69-A, a possibilidade de o juiz, ouvido o Comitê de Credores, autorizar contratos de financiamento do devedor garantidos por bens do ativo não circulante (#emph[DIP financing], #emph[debtor in possession]), para custear as atividades e a reestruturação; e o art. 69-B impede que a modificação da decisão em grau de recurso altere a natureza extraconcursal do crédito e as garantias do financiador de boa-fé, quando os recursos já foram entregues. Na prática, atrai capital novo à empresa em crise, por dar prioridade na ordem de pagamento.

#strong[Recuperação extrajudicial e falência.] Na #strong[recuperação extrajudicial] o devedor negocia diretamente com credores e pede a homologação judicial do acordo, que obriga também os credores abrangidos que não aderiram, desde que o plano seja assinado por credores que representem mais da metade dos créditos de cada espécie abrangida pelo plano (art. 163). Estão fora desse regime os créditos tributários, e os trabalhistas só se sujeitam mediante negociação coletiva com o sindicato (art. 161, §1º); o pedido pode ser apresentado com a adesão de um terço dos créditos de cada espécie, com o compromisso de alcançar a maioria em 90 dias (art. 163, §7º). Desde a Lei 14.112/2020, o pedido com esse quórum inicial suspende as ações e execuções, mas só das espécies de crédito abrangidas pelo plano (art. 163, §8º); os demais credores não são afetados (art. 161, §4º). Na #strong[falência], o administrador judicial realiza o ativo e paga os credores na ordem do art. 83; os próprios credores podem, por deliberação qualificada, ficar com os bens ou adquiri-los por meio de sociedade ou fundo, inclusive convertendo dívida em capital (art. 145).

#mercado[
  Os acionistas, em recuperação judicial brasileira, geralmente mantêm o controle durante o processo e, ao contrário do que ocorre em regimes que impõem a regra da prioridade absoluta, a lei não exige que eles sejam eliminados antes que credores sejam pagos integralmente; os meios de recuperação do art. 50 incluem, entre outros, alteração do controle, aumento de capital e conversão de dívida em capital (a venda judicial de unidade produtiva isolada tem regime próprio, no art. 60: o comprador a recebe livre de ônus e não sucede o devedor em suas obrigações, inclusive tributárias e trabalhistas, ressalvadas as exceções do art. 141, § 1º); e, desde a Lei 14.112/2020, o plano alternativo dos credores pode prever a capitalização de créditos, com alteração do controle (art. 56, §7º). Esse desenho dá aos devedores poder de negociação e aos credores, o instrumento do plano alternativo e do voto por classes. Há debate crescente sobre a duração dos processos e o equilíbrio entre devedores e credores. Confira sempre a lei e a jurisprudência vigentes.
]

=== 14.5 Conflitos e incentivos nas dificuldades

Quando a empresa se aproxima da insolvência, os incentivos dos acionistas e credores divergem, em formas que o Capítulo 8 antecipou: os acionistas, com um capital próprio que vale pouco, preferem projetos arriscados (se der certo, ganham; se der errado, os credores arcam) e recusam projetos seguros e rentáveis que beneficiariam principalmente os credores (#emph[debt overhang]); os credores, por sua vez, tendem a exigir garantias, a acelerar vencimentos e a competir pelo patrimônio. Os gestores, preocupados com seus empregos e sua reputação, podem adiar o reconhecimento da crise, e a #strong[ação antecipada] é um dever de governança do conselho.

#exemplo("debt overhang e conversão de dívida (R$ milhões)")[
  Uma empresa tem ativos que valem 800 e dívida de 900. Um projeto exige 100 de capital novo e gera valor presente de 150 (VPL de 50); os acionistas o recusam, pois gastariam 100 para obter 50 de valor residual (Capítulo 8). Suponha uma conversão: os credores, em conjunto, trocam 300 de dívida por 90% do capital. A dívida cai a 600, e o capital próprio (800 menos 600) vale 200, dos quais 180 pertencem aos credores e 20 aos antigos acionistas. Agora o projeto acrescenta 150 de valor e eleva o capital próprio de 200 para 350, por um aporte de 100 feito por todos os acionistas na proporção: cada um ganha 50% sobre o que aporta, e a recusa deixa de ser racional.

  Resta saber se os dois lados aceitam a troca. Sem ela, os credores têm 800 (todo o valor da empresa) e os acionistas, zero. Com ela e o projeto, os credores ficam com $600 + "0,90" times 350 - 90 = 825$ e os antigos acionistas, com $"0,10" times 350 - 10 = 25$: os 50 de VPL se dividem ao meio. A fração do capital é o que se negocia. Se os credores recebessem só 70%, terminariam com $600 + "0,70" times 350 - 70 = 775$, menos que os 800 de partida, e recusariam; o mínimo que os deixa indiferentes é 80%. A reestruturação alinha os incentivos, mas só é aceita se ninguém ficar pior do que sem acordo.
]

=== 14.6 Prevenção

A melhor reestruturação é a que não precisa ser feita. As práticas de prevenção incluem: planejamento de caixa com cenários de estresse (Capítulos 4 e 11); estrutura de capital com folga e perfil de vencimentos escalonado (Capítulos 8 e 10); #emph[covenants] com gatilhos preventivos, que levam à renegociação antes da crise; transparência com credores e acionistas (a crise da Americanas, no Livro de Investimentos, ilustra o custo da perda de confiança); e governança que estimule decisões tempestivas.

#resumo[
  A insolvência pode ser de fluxo (liquidez) ou de estoque (valor); a primeira se resolve com renegociação, e a segunda exige reduzir dívidas ou mudar o negócio. A decisão fundamental é entre continuidade e liquidação, comparando seus valores, e a ordem de prioridade dos credores (art. 83 da Lei 11.101/2005) define quem recebe em cada cenário. A recuperação judicial suspende cobranças por 180 dias (prorrogáveis uma vez), exige plano em 60 dias, vota-se em classes (art. 45), admite aprovação forçada (art. 58, §1º) e, desde a Lei 14.112/2020, admite financiamento do devedor em recuperação (art. 69-A) e plano alternativo dos credores. Os conflitos entre acionistas e credores (substituição de ativos, subinvestimento) agravam-se nas dificuldades, e a conversão de dívida em capital realinha incentivos. Prevenir é mais barato que reestruturar.
]

#atencao[
  #strong[Erros comuns neste capítulo.]
  - Confundir crise de liquidez com insolvência estrutural: a primeira se resolve com prazo, a segunda exige reduzir dívidas ou mudar o negócio.
  - Decidir sem comparar valor de continuidade e valor de liquidação.
  - Ignorar a ordem de pagamento e as regras de votação por classes, que definem o poder de cada credor.
]

#exercicios[
  + Um Z de Altman usa $Z = "1,2" X_1 + "1,4" X_2 + "3,3" X_3 + "0,6" X_4 + "1,0" X_5$. Uma empresa tem $X_1 = "0,05"$, $X_2 = "0,10"$, $X_3 = "0,04"$, $X_4 = "0,50"$ e $X_5 = "0,90"$. Calcule o Z e classifique (zona de perigo abaixo de 1,81, cinzenta entre 1,81 e 2,99, segura acima).
  + Uma empresa tem ativos que valem 700 em continuidade e 400 em liquidação. Dívidas: trabalhistas 30; garantia real 300 (bem vale 280); quirografários 370. Calcule os pagamentos por classe na liquidação, e a perda dos quirografários.
  + Com os dados do exercício anterior, se a reorganização distribui o valor de continuidade (700) com pagamento integral das duas primeiras classes e o saldo aos quirografários, calcule o pagamento a esses e compare com a liquidação.
  + Uma empresa com ativos de 500 e dívida de 600 pode fazer um projeto que exige 50 e gera valor de 90. Os acionistas fazem o aporte? Qual o resultado para os credores? Proponha uma solução.
  + Classes votantes: I (aprovou), II (rejeitou), III (aprovou, valor 52% e cabeças 58%), IV (aprovou). O plano teve mais da metade do valor total de créditos presentes. Na classe II, 40% dos credores presentes votaram a favor. O plano pode ser concedido por aprovação forçada? Justifique.
  + Qual o prazo máximo de suspensão (stay) na recuperação judicial pela regra geral, e o que a lei faculta aos credores se o prazo passa sem deliberação sobre o plano?
  + Explique a diferença entre insolvência de fluxo e de estoque, com um exemplo de cada, e a relevância para a escolha entre renegociação e recuperação judicial.
  + Um credor com garantia real de 500 sobre bem que vale 400. Qual é o seu tratamento na votação (classes) e na ordem de pagamentos na falência?
  + Para uma empresa em crise, compare uma conversão de dívida em capital e uma redução de juros e alongamento: efeitos para credores, acionistas e incentivos.
  + Liste cinco sinais de alerta e uma medida de prevenção para cada um.
]
