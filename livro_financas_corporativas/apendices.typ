#import "estilo.typ": *

= Apêndices

== Apêndice A --- Notação

#table(
  columns: (auto, 1fr),
  table.header([Símbolo], [Significado]),
  [$t$], [Alíquota de imposto sobre o lucro (34% nos exemplos: IRPJ e CSLL)],
  [$"EBIT"$, $"EBITDA"$], [Resultado antes de juros e impostos; mesmo, antes de depreciação e amortização],
  [$"NOPAT"$], [Lucro operacional após impostos, $"EBIT" (1 - t)$],
  [$"NCG"$], [Necessidade de capital de giro: ativos operacionais circulantes menos passivos operacionais circulantes],
  [$"FCFF"$, $"FCFE"$], [Fluxo de caixa livre da firma e do acionista],
  [$"ROE"$, $"ROA"$, $"ROIC"$], [Retornos sobre o patrimônio líquido, o ativo e o capital investido],
  [$"EVA"$], [Valor econômico agregado, $"NOPAT" - "WACC" times "Capital investido"$],
  [$"PMR"$, $"PME"$, $"PMP"$], [Prazos médios de recebimento, de estocagem e de pagamento (em dias)],
  [$"GAO"$, $"GAF"$, $"GAT"$], [Graus de alavancagem operacional, financeira e total],
  [$b$], [Taxa de retenção de lucros (1 menos o payout)],
  [$g_"int"$, $g^*$], [Taxas de crescimento interno e sustentável],
  [$"NFE"$], [Necessidade de financiamento externo],
  [$D$, $E$], [Dívida (líquida, quando indicado) e patrimônio líquido],
)

== Apêndice B --- Glossário

/ Alavancagem financeira: Uso de dívida para financiar ativos; amplia o retorno e o risco do acionista.
/ Alavancagem operacional: Efeito dos custos fixos: a variação percentual do EBIT é maior que a das vendas.
/ Balanço patrimonial: Demonstração da posição financeira em uma data: ativo igual a passivo mais patrimônio líquido.
/ Benefícios privados do controle: Vantagens que o controlador obtém e que não são repartidas com os demais acionistas.
/ Capital circulante líquido: Ativo circulante menos passivo circulante.
/ Capital investido: Patrimônio líquido mais dívida líquida; equivale ao capital aplicado nas operações.
/ Ciclo financeiro: Prazo entre o pagamento ao fornecedor e o recebimento do cliente: PMR mais PME menos PMP.
/ Ciclo operacional: Prazo entre a compra do insumo e o recebimento da venda: PMR mais PME.
/ Competência (regime de): Reconhecimento de receitas e despesas quando ocorrem, independentemente do pagamento.
/ Conflito de agência: Divergência de interesses entre quem decide (agente) e quem arca com as consequências (principal).
/ Custo de agência: Soma dos custos de monitoramento, de garantia e da perda residual decorrentes do conflito de agência.
/ DuPont (decomposição de): Separação do ROE em margem, giro e alavancagem (e, em cinco fatores, cargas tributária e de juros).
/ EBITDA: Lucro antes de juros, impostos, depreciação e amortização; não é medida contábil definida em norma.
/ EVA: Valor econômico agregado: lucro operacional após impostos menos o custo do capital investido.
/ FCFE: Fluxo de caixa livre do acionista: o que pode ser distribuído sem alterar o caixa.
/ FCFF: Fluxo de caixa livre da firma: o caixa operacional após impostos e investimentos, disponível a credores e acionistas.
/ Governança corporativa: Mecanismos que alinham as decisões de gestores e controladores aos interesses dos investidores.
/ Método indireto: Forma de apresentar o fluxo de caixa operacional a partir do lucro líquido, com ajustes.
/ NCG: Necessidade de capital de giro: recursos permanentemente aplicados no ciclo operacional.
/ Necessidade de financiamento externo: Recursos que faltam para sustentar o crescimento planejado, depois do lucro retido.
/ NOPAT: Lucro operacional após impostos, sem efeito da estrutura de capital.
/ Novo Mercado: Segmento de listagem da B3 com regras de governança além das da lei.
/ Ponto de equilíbrio: Nível de receita em que o resultado, no critério adotado, é nulo.
/ ROIC: Retorno sobre o capital investido: NOPAT dividido pelo capital investido.
/ Substituição de ativos: Troca, pelos acionistas, de projetos seguros por arriscados, em prejuízo dos credores.
/ Tag along: Direito de os minoritários venderem suas ações em condições mínimas semelhantes às do controlador, na venda do controle.
/ Z-score de Altman: Índice composto de indicadores contábeis usado como sinal de dificuldades financeiras.

== Apêndice C --- Respostas dos exercícios numéricos

#table(
  columns: (auto, auto, 1fr),
  table.header([Cap.], [Ex.], [Resposta]),
  [1], [1], [Lucro adicional de $240 - 180 = 60$ por ano (antes de impostos); $"VPL" = 240 / "0,14" - 2.000 = -"285,71"$: rejeitar.],
  [1], [2], [Gasta (arca com $"0,7" times 100 = 70 < 75$). Custo de agência $= 100 - 75 = 25$. Riqueza do dono: 2.000 com o compromisso; $"0,3" times 1.900 + "0,7" times 1.900 + 75 = 1.975$ sem ele.],
  [1], [3], [Seguro: acionistas 10, credores 90. Arriscado: acionistas $"0,5" times 60 = 30$ e credores $"0,5" times 90 + "0,5" times 50 = 70$. Transferência de 20 dos credores para os acionistas.],
  [1], [4], [Valor do projeto $= 400 times "0,08" / "0,10" = 320$ para um custo de 400: perda de 80 por ano de investimento, ou 20% do capital investido.],
  [1], [6], [Pouco mais de 25% do capital total; tag along de 80% $times$ R\$ 10 $=$ R\$ 8,00 por ação.],
  [1], [7], [Poder de voto $= 100 / (100 + 90) = "52,6%"$, contra 10% dos fluxos de caixa.],
  [2], [1], [$"PL" = 3.000 - 600 - 1.200 = 1.200$; P/VPA $= 2.700 / 1.200 = "2,25"$.],
  [2], [2], [Lucro bruto 1.900; EBIT 900; EBITDA 1.100; LAIR 750; lucro líquido $750 times "0,66" = 495$.],
  [2], [3], [Operacional: $180 + 60 - 30 - 20 + 15 = 205$; investimento: $-90$; financiamento: $-70 + 40 = -30$; variação do caixa $= +85$.],
  [2], [4], [Passivo $= 200 times (1 - "1,12"^(-4)) / "0,12" = "607,47"$; depreciação $"151,87"$; juros $"72,90"$ (despesa de 224,76 contra aluguel de 200); EBITDA sobe 200.],
  [2], [5], [Licença: $1.200 times 1.000 / 1.500 = 800$; suporte: 400. Receita do ano 1: $800 + 200 = 1.000$.],
  [2], [6], [Lucro bruto de 300; caixa de $-500$; financiamento necessário de $500 + 300 = 800$ para pagar o custo e o dividendo.],
  [2], [7], [$"PL" = 800 + 150 - 60 + 100 = 990$; retenção $= 90 / 150 = "60%"$.],
  [2], [10], [Valor adicionado líquido $= 1.000 - 400 - 50 = 550$.],
  [3], [1], [Corrente $"1,5"$; seca $"1,0"$; capital circulante líquido de 300.],
  [3], [2], [PMR $"40,6"$; PME $"45,6"$; PMP $"30,4"$ dias; ciclo operacional $"86,2"$ e ciclo financeiro $"55,8"$ dias.],
  [3], [3], [Dívida líquida/EBITDA $= 900 / 600 = "1,5"$; dívida/PL $= "1,33"$; cobertura por EBIT $= 3,0$ e por EBITDA $= 4,0$.],
  [3], [4], [Margem $"8%"$; giro $"1,2"$; multiplicador $"2,5"$; ROE $"24%"$; ROA $"9,6%"$.],
  [3], [5], [$"0,66" times "0,75" times "0,20" times "0,80" times "2,0" = "15,84%"$ (LL de 198).],
  [3], [6], [ROIC $"15,3%"$; EVA $= 330 - "0,12" times 2.150 = 72$; com WACC de 16%, $-14$.],
  [3], [7], [$15% + (15% - 7%) times "0,8" = "21,4%"$; com ROIC de 5%: $5% + (5% - 7%) times "0,8" = "3,4%"$.],
  [3], [8], [$Z = "0,06" + "0,112" + "0,33" + "0,72" + "1,1" = "2,32"$: zona cinzenta (entre 1,81 e 2,99).],
  [3], [10], [PMR de $"54,8"$ para $"66,2"$ dias (recebíveis +45% contra vendas +20%).],
  [4], [1], [NOPAT 264; FCFF $= 264 + 50 - 110 - 30 = 174$.],
  [4], [2], [FCFE $= 174 - 60 times "0,66" + 25 = "159,4"$.],
  [4], [3], [FCFF $= 280 + 50 times "0,66" - 120 = 193$.],
  [4], [4], [$Delta "Ativo" = 200$; passivos espontâneos $+ "37,5"$; lucro líquido $= "0,08" times 1.250 = 100$ e retido 60; NFE $= 200 - "37,5" - 60 = "102,5"$.],
  [4], [5], [$g_"int" = "4,8%" / "95,2%" = "5,04%"$; $g^* = "9,6%" / "90,4%" = "10,62%"$.],
  [4], [6], [EBIT $= 600$; GAO $= 1.200 / 600 = 2,0$; GAF $= 600 / 400 = "1,5"$; GAT $= 3,0$. Com +10%: EBIT $+20%$ e lucro antes do imposto $+30%$.],
  [4], [7], [Contábil $= 600 / "0,4" = 1.500$; financeiro $= 680 / "0,4" = 1.700$; de caixa $= 500 / "0,4" = 1.250$.],
  [4], [8], [Saldo antes do financiamento $= 50 + 200 - 260 = -10$; financiamento de $40 + 10 = 50$.],
)

== Apêndice D --- Referências

As referências de periódicos abaixo foram conferidas por título, autores, volume e páginas na base Crossref, com duas exceções: Jensen (1986) e os livros e documentos não indexados, cujos dados vêm do conhecimento do autor e devem ser verificados. As normas citadas no texto estão listadas ao final.

#strong[Artigos e livros]

- Altman, E. I. (1968). Financial ratios, discriminant analysis and the prediction of corporate bankruptcy. #emph[The Journal of Finance], 23(4), 589--609.
- Berle, A. A.; Means, G. C. (1932). #emph[The Modern Corporation and Private Property]. New York: Macmillan.
- Friedman, M. (1970). The social responsibility of business is to increase its profits. #emph[The New York Times Magazine], 13 set.
- Jensen, M. C. (1986). Agency costs of free cash flow, corporate finance, and takeovers. #emph[American Economic Review], 76(2), 323--329.
- Jensen, M. C. (2001). Value maximization, stakeholder theory, and the corporate objective function. #emph[Journal of Applied Corporate Finance], 14(3), 8--21.
- Jensen, M. C.; Meckling, W. H. (1976). Theory of the firm: managerial behavior, agency costs and ownership structure. #emph[Journal of Financial Economics], 3(4), 305--360.
- La Porta, R.; Lopez-de-Silanes, F.; Shleifer, A. (1999). Corporate ownership around the world. #emph[The Journal of Finance], 54(2), 471--517.
- Shleifer, A.; Vishny, R. W. (1997). A survey of corporate governance. #emph[The Journal of Finance], 52(2), 737--783.

#strong[Normas citadas]

- Lei 6.404, de 15 de dezembro de 1976 (Lei das Sociedades por Ações), com as alterações das Leis 10.303/2001, 11.638/2007, 11.941/2009 e 14.195/2021; arts. 15, 16-A, 110-A, 142, 176, 178, 187, 202 e 254-A conferidos no texto consolidado da Câmara dos Deputados.
- Comitê de Pronunciamentos Contábeis: CPC 03, CPC 06, CPC 09, CPC 26, CPC 47 e CPC 48 (numeração e correspondência com as normas internacionais conforme o conhecimento do autor; conferir a versão vigente).
- Comissão de Valores Mobiliários: Resolução CVM 156/2022 (medidas não contábeis: LAJIDA e LAJIR).
- B3: Regulamento do Novo Mercado (versão vigente).
