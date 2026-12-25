#import "../estilo.typ": *

== Módulo 16 --- Análise de crédito de emissores corporativos

#objetivos[
- Reunir os fatores qualitativos que determinam a qualidade de crédito de uma empresa: modelo de negócio, setor, governança.
- Calcular margens, coberturas, alavancagem e fluxo de caixa retido sobre dívida líquida a partir das demonstrações.
- Comparar emissores e avaliar o efeito de uma recompra financiada por dívida ou de uma queda de lucros.
- Ordenar as dívidas por senioridade e garantia e distribuir o valor de uma empresa em default entre os credores.
- Explicar subordinação estrutural, desvios da ordem de prioridade e o ajuste de notas entre emissor e emissão.
]

=== 16.1 O ponto de vista do credor

O acionista ganha com o sucesso extraordinário. O credor recebe, no melhor caso, cupom e principal. Seu ganho é limitado e sua perda pode ser quase total. Por isso a análise de crédito (#emph[corporate credit analysis]) concentra-se no lado ruim da distribuição de resultados: o que acontece com o caixa se a receita cair, se a margem encolher ou se o mercado fechar as portas no ano em que vence uma dívida grande.

O trabalho combina uma leitura qualitativa, voltada para a estabilidade do negócio, com uma leitura quantitativa, voltada para os números projetados. As duas alimentam estimativas de PD. A estrutura da dívida, com senioridade e garantias, alimenta a estimativa de LGD.

=== 16.2 Fatores qualitativos

==== Modelo de negócio

Um bom modelo de negócio, do ponto de vista do credor, tem demanda *estável*, receita *previsível* e margens que resistem a choques. Contratos longos, assinaturas, bens essenciais e base de clientes diversificada ajudam. Dependência de poucos clientes, de um único produto ou de tecnologia que envelhece rápido prejudica. Uma empresa de saneamento suporta mais dívida do que uma fabricante de semicondutores de mesmo EBITDA, porque o caixa da primeira varia menos.

==== Setor e concorrência

A análise do setor observa tamanho, crescimento, ciclicidade, barreiras à entrada e intensidade da rivalidade. Setores em que o preço é a única arma competitiva têm margens estreitas e queimam caixa nas recessões. A posição relativa da empresa também importa: líder de baixo custo tem mais folga do que o concorrente marginal.

==== Risco do negócio

O *risco de negócio* (#emph[business risk]) é a chance de receita e lucro operacional ficarem abaixo do esperado, por fatores da empresa, do setor ou externos, como mudanças de regulação, geopolítica, demografia ou tecnologia. Ele se combina com o risco financeiro: quanto maior o risco de negócio, menor a dívida que a empresa consegue carregar com segurança.

==== Governança corporativa

A *governança* (#emph[corporate governance]) mostra como a administração trata quem empresta. Quatro sinais merecem atenção.

- *Uso da dívida.* Emitir para financiar dividendos, recompras ou aquisições caras transfere risco ao credor sem aumentar o caixa que o paga.
- *Histórico com credores.* Defaults anteriores, trocas forçadas de dívida e disputas sobre cláusulas pesam contra a empresa.
- *Contabilidade.* Capitalização agressiva de gastos, receita reconhecida cedo demais, dívidas fora do balanço, trocas frequentes de auditor e lucro sempre superior ao caixa são alertas.
- *Posição tributária.* Estratégias fiscais agressivas podem gerar passivos altos e súbitos.

As *cláusulas contratuais* (#emph[covenants]) completam a proteção. As *afirmativas* (#emph[affirmative covenants]) obrigam a fazer algo, como entregar demonstrações no prazo e manter seguros. As *restritivas* (#emph[negative covenants]) proíbem ou limitam algo, como elevar a dívida além de um índice, vender ativos relevantes ou distribuir dividendos em excesso.

=== 16.3 Fatores quantitativos

A projeção financeira pode ser feita de cima para baixo (#emph[top-down]), do crescimento da economia ao mercado do setor e à fatia da empresa, ou de baixo para cima (#emph[bottom-up]), a partir de unidades, preços e custos. A abordagem *híbrida* combina as duas. O objetivo do credor é projetar caixa e índices em um cenário central e em cenários adversos.

==== As métricas

#definicao("medidas de lucro e de caixa")[
*EBITDA*: lucro operacional antes de depreciação e amortização. Aproxima o caixa operacional, mas ignora capital de giro, investimento e impostos.

*EBIT*: lucro operacional depois de depreciação e amortização. É mais conservador, porque reconhece o desgaste dos ativos.

*Fluxo de caixa retido* (#emph[retained cash flow], RCF): caixa das operações antes da variação do capital de giro, menos os dividendos.

*Fluxo de caixa livre após dividendos* (#emph[free cash flow after dividends]): caixa das operações, depois do capital de giro, menos investimento e dividendos. Se positivo, permite pagar dívida sem captar.

*Dívida líquida* (#emph[net debt]): dívida total menos caixa e títulos de alta liquidez.
]

#table(columns: (auto, 1.2fr, 1.5fr, auto),
  table.header([Dimensão], [Índice], [O que mostra], [Crédito mais forte]),
  [Lucratividade], [EBIT / Receita], [Folga entre preço e custo operacional], [Maior],
  [Cobertura], [EBIT / Despesa de juros], [Quantas vezes o lucro operacional paga os juros], [Maior],
  [Alavancagem], [Dívida / EBITDA], [Anos de EBITDA para quitar a dívida bruta], [Menor],
  [Alavancagem], [RCF / Dívida líquida], [Parcela da dívida líquida pagável com o caixa retido de um ano], [Maior],
  [Alavancagem], [Dívida / Capital total], [Peso da dívida no financiamento, a valor contábil], [Menor],
  [Liquidez], [(Caixa + Linhas) / Vencimentos em 12 meses], [Capacidade de atravessar um ano sem captar], [Maior],
)

O índice de RCF sobre dívida líquida merece cuidado. Embora seja classificado como medida de alavancagem, é um quociente de caixa sobre dívida. Logo, *subir é bom*, ao contrário de dívida sobre EBITDA. O dividendo é deduzido do numerador porque a administração reluta em cortá-lo, e o resultado mostra o que de fato sobra para o credor.

#exemplo("Andorinha e Boreal, duas fabricantes de embalagens")[
Dados anuais em \$~milhões. A alíquota de imposto é de 30% nas duas empresas.

#table(columns: (1.8fr, 1fr, 1fr),
  table.header([Item], [Andorinha], [Boreal]),
  [Receita], [2.400], [1.800], [EBITDA], [480], [270], [Depreciação e amortização], [120], [90],
  [EBIT], [360], [180], [Despesa de juros], [90], [75], [Lucro líquido], [189,0], [73,5],
  [Dividendos], [80], [45], [Aumento do capital de giro], [40], [20], [Investimento], [150], [100],
  [Dívida total], [1.500], [1.250], [Caixa e títulos líquidos], [300], [100],
)

*Andorinha.*
+ Lucro líquido: $(360 - 90) times "0,70" = 189$.
+ Caixa das operações antes do capital de giro: $189 + 120 = 309$.
+ RCF: $309 - 80 = 229$. Dívida líquida: $"1.500" - 300 = "1.200"$.
+ RCF sobre dívida líquida: $229\/"1.200" = "19,1%"$.
+ Fluxo de caixa livre após dividendos: $309 - 40 - 150 - 80 = 39$.

*Boreal.*
+ Lucro líquido: $(180 - 75) times "0,70" = "73,5"$. Caixa antes do capital de giro: $"73,5" + 90 = "163,5"$.
+ RCF: $"163,5" - 45 = "118,5"$. Dívida líquida: $"1.250" - 100 = "1.150"$.
+ RCF sobre dívida líquida: $"118,5"\/"1.150" = "10,3%"$.
+ Fluxo de caixa livre após dividendos: $"163,5" - 20 - 100 - 45 = - "1,5"$.

#table(columns: (1.8fr, 1fr, 1fr),
  table.header([Índice], [Andorinha], [Boreal]),
  [EBIT / Receita], [15,0%], [10,0%], [EBIT / Juros], [4,0 vezes], [2,4 vezes],
  [Dívida / EBITDA], [3,1 vezes], [4,6 vezes], [RCF / Dívida líquida], [19,1%], [10,3%],
)

Andorinha é mais forte em todos os critérios. Boreal ainda precisa de financiamento externo para manter investimento e dividendos, o que a deixa dependente do mercado de crédito.
]

==== Teste de estresse e eventos

Índices históricos descrevem o passado. O analista os refaz com hipóteses adversas e com as decisões já anunciadas pela administração.

#exemplo("recompra de ações financiada por dívida")[
Andorinha toma \$~600 milhões a 8% para recomprar ações. Tudo o mais fica igual, inclusive os dividendos.

+ Juros: $90 + 600 times "0,08" = 138$. Cobertura: $360\/138 = "2,6"$ vezes, antes 4,0.
+ Dívida total: $"1.500" + 600 = "2.100"$. Dívida/EBITDA: $"2.100"\/480 = "4,4"$ vezes, antes 3,1.
+ Lucro líquido: $(360 - 138) times "0,70" = "155,4"$. RCF: $"155,4" + 120 - 80 = "195,4"$.
+ Dívida líquida: $"2.100" - 300 = "1.800"$. RCF/dívida líquida: $"195,4"\/"1.800" = "10,9%"$, antes 19,1%.

O negócio não mudou, mas o risco financeiro passou para um nível próximo ao de Boreal. O acionista pode ganhar com a operação; o credor antigo perde, porque o spread tende a se alargar.
]

#prova[
Confira o numerador e o denominador que o enunciado pede. Cobertura pode usar EBIT ou EBITDA. RCF desconta dividendos e *não* desconta investimento. Neste livro, o caixa das operações entra antes da variação do capital de giro; algumas fontes partem do caixa das operações já depois dela. Use a definição que o enunciado fornecer. Dívida líquida desconta caixa. Alternativas erradas costumam vir da troca de uma dessas peças. Lembre-se também de que EBIT/juros e RCF/dívida líquida melhoram quando sobem, e dívida/EBITDA melhora quando cai.
]

=== 16.4 Senioridade, garantia e perda

Dois títulos da mesma empresa compartilham a PD, porque as cláusulas de default cruzado puxam todas as dívidas para o default ao mesmo tempo. O que os diferencia é a LGD, determinada pela posição na fila.

A *dívida com garantia* (#emph[secured debt]) tem direito preferencial sobre ativos específicos. Com *primeira hipoteca ou primeiro penhor* (#emph[first lien]), recebe antes dos demais o produto da venda desses ativos; com *segundo grau* (#emph[second lien]), recebe depois do primeiro. A *dívida sem garantia* (#emph[unsecured debt]) tem direito apenas geral sobre os ativos restantes. Dentro dela, há camadas definidas em contrato.

#table(columns: (auto, 1.4fr, 1fr),
  table.header([Ordem], [Classe], [Recuperação típica]),
  [1], [Garantida de primeiro grau (#emph[first lien])], [Mais alta],
  [2], [Garantida de segundo grau (#emph[second lien])], [Alta a intermediária],
  [3], [Sênior sem garantia (#emph[senior unsecured])], [Intermediária],
  [4], [Subordinada (#emph[subordinated]); se houver camada sênior subordinada (#emph[senior subordinated]), ela vem antes], [Baixa],
  [5], [Subordinada júnior (#emph[junior subordinated])], [Muito baixa, muitas vezes zero],
  [6], [Ações preferenciais e ordinárias], [Residual],
)

Credores de uma mesma classe são tratados em igualdade (#emph[pari passu]), ainda que os títulos tenham vencimentos ou cupons diferentes. O valor devido na falência é o principal mais os juros acumulados, e não o preço de mercado anterior.

As taxas de recuperação variam muito em torno dessa ordem. Dependem do setor, já que ativos tangíveis valem mais em liquidação do que marcas e pessoas. Dependem também do momento, porque muitas empresas quebram juntas nas recessões e os compradores de ativos somem.

==== Prioridade na falência

A *ordem absoluta de prioridade* (#emph[absolute priority]) estabelece que uma classe só recebe depois que a anterior foi paga integralmente. Os credores com garantia são pagos com o valor do colateral. Se ele não bastar, o saldo vira crédito sem garantia e concorre com os demais credores dessa classe.

#exemplo("distribuição do valor em uma falência")[
A Metalúrgica Serra Alta entra em falência. Depois dos custos do processo, seus ativos valem \$~700 milhões, dos quais \$~320 milhões são o colateral da dívida garantida. Os créditos são: garantidos de primeiro grau, 400; sênior sem garantia, 500; subordinados, 200.

+ O credor garantido recebe os 320 do colateral. Faltam $400 - 320 = 80$, que passam à classe sem garantia.
+ Restam $700 - 320 = 380$ para créditos sem garantia de $80 + 500 = 580$. O pagamento é de $380\/580 = "65,5%"$.
+ O garantido recebe mais $80 times "0,6552" = "52,4"$. O total é 372,4, ou 93,1% do crédito.
+ O sênior sem garantia recebe $500 times "0,6552" = "327,6"$, ou 65,5%.
+ O subordinado e o acionista não recebem nada, porque a classe acima não foi paga por inteiro.

Conferência: $"372,4" + "327,6" = 700$. Note que a garantia insuficiente não expulsa o credor do processo; ele continua com direito sobre o saldo.
]

==== Quando a ordem não é seguida

Na prática, sobretudo em *reorganizações* (#emph[reorganization]), em que a empresa continua a operar, credores subordinados e até acionistas podem receber algo sem que os seniores tenham sido totalmente pagos. Há três razões principais.

+ *Tempo e custo.* O processo é longo, consome honorários e corrói o valor da empresa. Os seniores aceitam ceder um pouco para encerrar a disputa.
+ *Votação.* O plano precisa da aprovação das classes afetadas. Uma classe inferior com poder de atrasar o acordo negocia um pagamento em troca do voto.
+ *Incerteza de valor.* Sem consenso sobre quanto a empresa vale, a classe inferior alega que tem direito a uma parte.

Em *liquidações* (#emph[liquidation]), com venda dos ativos, a ordem costuma ser respeitada com mais rigor. A garantia real também é mais respeitada do que a subordinação puramente contratual.

=== 16.5 Subordinação estrutural

Grupos empresariais costumam ter uma holding, que possui participações, e subsidiárias operacionais, que possuem os ativos e geram o caixa. Quando as duas emitem dívida, surge a *subordinação estrutural* (#emph[structural subordination]): os credores da holding só alcançam o caixa das subsidiárias na condição de donas do capital delas, ou seja, depois que os credores das próprias subsidiárias foram pagos. O contrato pode chamar a dívida da holding de sênior. Ainda assim, ela é, de fato, inferior.

#fig("06_renda_fixa/figuras/p3_subordinacao_estrutural", [Subordinação estrutural. A dívida da holding recebe apenas o capital residual da operacional. Valores em \$~milhões, do exemplo no texto.])

#exemplo("quanto custa estar na holding")[
A operacional tem ativos de \$~900 milhões e dívida de \$~600 milhões. A holding tem dívida de \$~400 milhões e outros ativos de \$~50 milhões, além das ações da operacional.

+ Credores da operacional: recebem 600, ou 100%.
+ Sobra para a holding: $900 - 600 = 300$. Somando os outros ativos, 350.
+ Credores da holding: $350\/400 = "87,5%"$.

Se os ativos da operacional valerem só \$~700 milhões, a holding fica com $100 + 50 = 150$ e recupera $150\/400 = "37,5%"$, enquanto a operacional ainda paga 100%. Se a operacional tivesse garantido a dívida da holding, em igualdade com a sua própria, os seus \$~700 milhões seriam repartidos entre \$~1.000 milhões de créditos, e cada credor receberia dela 70%. Os credores da holding teriam ainda os outros ativos de \$~50 milhões e recuperariam $(280 + 50)\/400 = "82,5%"$. A garantia melhora a posição deles à custa dos credores da operacional.
]

=== 16.6 Rating do emissor e rating da emissão

As agências atribuem duas notas. O *rating do emissor* (#emph[issuer rating], também chamado de #emph[corporate family rating]) reflete a qualidade geral da empresa e em geral corresponde à dívida sênior sem garantia. O *rating da emissão* (#emph[issue rating]) reflete um título específico e considera sua posição na fila.

O ajuste entre as duas notas é o #emph[notching], medido em degraus (#emph[notches]). Títulos com garantia forte podem ficar acima da nota do emissor; títulos subordinados, contratual ou estruturalmente, ficam abaixo.

#table(columns: (1.4fr, 1fr, 1.6fr),
  table.header([Emissão da mesma empresa], [Nota fictícia], [Motivo]),
  [Empréstimo garantido de primeiro grau], [BBB−], [Colateral folgado, recuperação alta: um degrau acima],
  [Sênior sem garantia (igual ao emissor)], [BB+], [Referência],
  [Sênior da holding], [BB], [Subordinação estrutural: um degrau abaixo],
  [Subordinada], [BB−], [Recuperação baixa: dois degraus abaixo],
)

O tamanho do ajuste depende da qualidade do emissor. Para uma empresa AA, o default é tão remoto que a diferença de recuperação altera pouco a perda esperada, e o ajuste é pequeno. Para uma empresa B, a recuperação importa muito, e o ajuste aumenta. Essa é a lógica do módulo 14 em ação: a nota da emissão combina PD, comum a todos os títulos, com LGD, própria de cada um.

#atencao[
A palavra “sênior” sozinha não garante boa recuperação. Verifique três coisas: se há colateral e quanto ele vale, qual entidade do grupo é a devedora e quanta dívida garantida ou de subsidiárias está à frente.
]

#mercado[
No Brasil, a recuperação judicial e a falência seguem a Lei 11.101/2005, que estabelece classes de credores e uma ordem própria de pagamento na falência, na qual créditos trabalhistas, dentro de um limite, vêm antes dos créditos com garantia real. A alienação fiduciária, em que o credor é o proprietário fiduciário do bem, costuma ficar fora da recuperação. A prova não cobra essa legislação.
]

=== 16.7 Montagem da opinião de crédito

Um parecer de crédito útil termina em decisão. Um caso resume o caminho. A gestora avalia três títulos de cinco anos da Andorinha: garantido com spread de 130 pontos-base, sênior sem garantia com 200 e subordinado com 270. A PD anual estimada é de 2,5% para todos, por causa do default cruzado. As recuperações estimadas são 80%, 45% e 10%.

#table(columns: (1.2fr, 0.8fr, 1fr, 1fr, 1fr),
  table.header([Título], [LGD], [Perda esperada], [Spread], [Excesso]),
  [Garantido], [20%], [50 pb], [130 pb], [80 pb],
  [Sênior sem garantia], [55%], [137,5 pb], [200 pb], [62,5 pb],
  [Subordinado], [90%], [225 pb], [270 pb], [45 pb],
)

O subordinado oferece o maior spread e o menor excesso sobre a perda esperada. O garantido tem o menor spread e a melhor compensação relativa. A decisão ainda depende da liquidez de cada papel, da confiança na estimativa de recuperação e do evento de recompra discutido antes, que elevaria a PD de todos.

#resumo[
- O credor tem ganho limitado e perda potencial grande; por isso, foca o cenário adverso.
- Os fatores qualitativos são modelo de negócio, setor e concorrência, risco de negócio e governança.
- Os quatro índices centrais são EBIT/receita, EBIT/juros, dívida/EBITDA e RCF/dívida líquida.
- RCF é o caixa das operações (aqui, antes da variação do capital de giro) menos dividendos.
- Títulos da mesma empresa tendem a ter a mesma PD, por causa do default cruzado, e LGD diferentes.
- O credor garantido com colateral insuficiente concorre pelo saldo como credor sem garantia.
- Desvios da ordem absoluta aparecem sobretudo em reorganizações, por custo, votação e incerteza de valor.
- A dívida da holding é estruturalmente subordinada à das subsidiárias operacionais.
- #emph[Notching] ajusta a nota da emissão em relação à do emissor; o ajuste é maior em emissores fracos.
]

#questoes((
  (q: [Uma empresa tem EBITDA de \$~260 milhões, depreciação e amortização de \$~60 milhões e despesa de juros de \$~40 milhões. A cobertura medida por EBIT sobre juros é mais próxima de:],
   a: [4,0 vezes.], b: [5,0 vezes.], c: [6,5 vezes.], r: "B",
   e: [$(260 - 60)\/40 = "5,0"$. A alternativa A deduz os juros do EBIT antes de dividir (160/40). A alternativa C usa o EBITDA (260/40).]),
  (q: [O caixa das operações antes da variação do capital de giro é de \$~180 milhões, o investimento é de \$~70 milhões e os dividendos são de \$~30 milhões. A dívida total é de \$~900 milhões, e o caixa, de \$~150 milhões. O RCF sobre dívida líquida é mais próximo de:],
   a: [10,7%.], b: [16,7%.], c: [20,0%.], r: "C",
   e: [$(180 - 30)\/(900 - 150) = 150\/750 = "20,0%"$. A alternativa A desconta também o investimento (80/750). A alternativa B usa a dívida bruta (150/900).]),
  (q: [Qual mudança mais provavelmente indica melhora do crédito de uma empresa?],
   a: [Dívida/EBITDA passa de 3,8 para 2,9 vezes.], b: [EBIT/juros passa de 5,0 para 3,6 vezes.], c: [RCF/dívida líquida passa de 24% para 17%.], r: "A",
   e: [Menos dívida por unidade de EBITDA é sinal de melhora. Em B, a folga para pagar juros diminuiu. Em C, o caixa retido cobre parcela menor da dívida, o que é piora, embora o número menor possa parecer bom.]),
  (q: [Uma empresa em falência tem \$~500 milhões a distribuir, dos quais \$~180 milhões são colateral de uma dívida garantida de \$~220 milhões. Há ainda \$~600 milhões de dívida sênior sem garantia. A taxa de recuperação da dívida sênior sem garantia é mais próxima de:],
   a: [46,7%.], b: [50,0%.], c: [53,3%.], r: "B",
   e: [O saldo garantido de 40 concorre com os 600: $(500 - 180)\/(40 + 600) = 320\/640 = "50,0%"$. A alternativa A paga o garantido por inteiro antes (280/600). A alternativa C esquece o saldo de 40 (320/600).]),
  (q: [Uma holding e sua subsidiária operacional emitiram títulos descritos como sênior sem garantia. Não há garantias cruzadas. Em relação ao título da subsidiária, o título da holding mais provavelmente tem:],
   a: [recuperação esperada menor, por subordinação estrutural.], b: [recuperação esperada igual, porque ambos são sênior sem garantia.], c: [recuperação esperada maior, porque a holding controla a subsidiária.], r: "A",
   e: [O credor da holding recebe apenas o que sobra depois dos credores da subsidiária. B confunde o nome da classe com a posição efetiva. C confunde controle societário com prioridade de pagamento.]),
  (q: [Em geral, a diferença em degraus entre a nota do emissor e a nota de sua dívida subordinada é maior quando o emissor:],
   a: [tem nota muito alta, porque há mais degraus abaixo dela.], b: [emite apenas dívida sem garantia.], c: [tem grau especulativo, porque a recuperação pesa mais na perda esperada.], r: "C",
   e: [Com PD alta, diferenças de LGD alteram bastante a perda esperada. Em emissores de nota muito alta (A), o default é remoto e o ajuste é menor. B não determina o tamanho do ajuste.]),
  (q: [Em uma reorganização, credores subordinados receberam ações da nova empresa, embora os credores sênior sem garantia não tenham sido integralmente pagos. A explicação mais provável é que:],
   a: [a dívida subordinada tinha garantia real de primeiro grau.], b: [os seniores aceitaram uma concessão para obter aprovação do plano e evitar atrasos.], c: [a ordem absoluta de prioridade coloca os subordinados à frente em reorganizações.], r: "B",
   e: [Custos e demora incentivam o acordo entre classes. A contradiz a descrição da dívida. C inverte a regra: a ordem absoluta favorece os seniores, e o acordo é um desvio dela.]),
  (q: [Os títulos garantido e subordinado do mesmo emissor contêm cláusulas de default cruzado. A diferença entre as notas desses títulos reflete principalmente:],
   a: [probabilidades de default diferentes.], b: [perdas dado o default diferentes.], c: [moedas de emissão diferentes.], r: "B",
   e: [O default em uma dívida aciona o das outras, e por isso a PD é praticamente comum. A garantia muda a recuperação. A ignora o default cruzado, e C traz uma informação ausente do enunciado.]),
  (q: [Dos eventos a seguir, qual é o alerta de governança mais relevante para o credor?],
   a: [A empresa emite dívida nova para pagar um dividendo extraordinário.], b: [A empresa alonga vencimentos e mantém a dívida total constante.], c: [A empresa entrega demonstrações auditadas dentro do prazo contratual.], r: "A",
   e: [A dívida aumenta e o dinheiro sai para o acionista, sem novo caixa para pagar o credor. B reduz o risco de rolagem. C é o cumprimento normal de uma cláusula afirmativa.]),
))
