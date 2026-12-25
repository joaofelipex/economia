#import "../estilo.typ": *
#set table.cell(breakable: false)
== Módulo 11 --- Técnicas de análise financeira
#objetivos[
- Escolher entre índices, demonstrações percentuais, gráficos e regressão conforme a pergunta, conhecendo os limites de cada técnica.
- Calcular e interpretar índices de atividade, liquidez, solvência e rentabilidade a partir de demonstrações completas.
- Relacionar os índices entre si para formar um diagnóstico coerente.
- Decompor o ROE em três e em cinco fatores e localizar a causa de uma mudança.
- Reconhecer índices próprios de setores como varejo, aviação, hotelaria, bancos e seguros.
- Usar índices como base de projeções, sensibilidade e cenários.
]

Um índice isolado diz pouco. Ele ganha sentido quando comparado com o passado da empresa, com concorrentes, com metas da administração ou com a economia. Todo este módulo usa uma única empresa fictícia, a Ventos do Sul, fabricante de equipamentos, para que os índices possam ser lidos em conjunto.

=== 11.1 Ferramentas e limites

- *Índices* (#emph[ratios]) relacionam grandezas e permitem comparar empresas de tamanhos diferentes. São indicadores, não respostas.
- *Análise vertical* (#emph[vertical common-size analysis]) expressa cada linha em percentual da receita ou do ativo total e revela a estrutura.
- *Análise horizontal* (#emph[horizontal common-size analysis]) expressa cada linha em relação a um ano-base e revela a tendência.
- *Comparação entre empresas* (#emph[cross-sectional analysis]) e *no tempo* (#emph[trend] ou #emph[time-series analysis]) são as duas direções da comparação.
- *Gráficos* mostram mudanças de composição e de direção com rapidez.
- *Regressão* estima relações, como a das vendas com o PIB, e apoia projeções.

Entre os limites estão as diferenças de método contábil, a empresa com vários negócios, para a qual não há grupo comparável único, a data do balanço, que pode não representar o ano, e a falta de definição padronizada de muitos índices. Antes de comparar, verifique a fórmula. Outra cautela é que não existe valor "certo": um índice de liquidez de 0,9 é normal em um supermercado e preocupante em uma indústria pesada.

#prova[A convenção mais usada, e adotada aqui, é: quando o índice mistura um item do resultado (fluxo) com um do balanço (saldo), usa-se a média do saldo. Quando os dois itens são do balanço, usam-se saldos finais. Se o enunciado só dá o saldo final, use-o.]

=== 11.2 As demonstrações da Ventos do Sul

Valores em milhões de \$.

#block(breakable: false)[#table(columns: (2.2fr, 1fr, 1fr, 1fr), align: (left, right, right, right), table.header([Resultado], [Ano 1], [Ano 2], [Ano 2, % da receita]),
  [Receita], [1.600], [1.800], [100,0%],
  [Custo dos produtos vendidos], [(960)], [(1.080)], [60,0%],
  [*Lucro bruto*], [*640*], [*720*], [*40,0%*],
  [Despesas de vendas e administrativas], [(344)], [(378)], [21,0%],
  [Depreciação e amortização], [(80)], [(90)], [5,0%],
  [*Lucro operacional (EBIT)*], [*216*], [*252*], [*14,0%*],
  [Juros], [(32)], [(36)], [2,0%],
  [Lucro antes dos tributos], [184], [216], [12,0%],
  [Tributos (25%)], [(46)], [(54)], [3,0%],
  [*Lucro líquido*], [*138*], [*162*], [*9,0%*],
)]

#block(breakable: false)[#table(columns: (2.2fr, 1fr, 1fr, 1fr), align: (left, right, right, right), table.header([Balanço em 31 de dezembro], [Ano 1], [Ano 2], [Ano 2, % do ativo]),
  [Caixa e aplicações], [100], [120], [8,0%],
  [Contas a receber], [200], [250], [16,7%],
  [Estoques], [160], [200], [13,3%],
  [*Ativo circulante*], [*460*], [*570*], [*38,0%*],
  [Imobilizado líquido], [840], [930], [62,0%],
  [*Ativo total*], [*1.300*], [*1.500*], [*100,0%*],
  [Fornecedores], [130], [150], [10,0%],
  [Outras contas a pagar], [60], [70], [4,7%],
  [Dívida de curto prazo], [70], [80], [5,3%],
  [*Passivo circulante*], [*260*], [*300*], [*20,0%*],
  [Dívida de longo prazo], [430], [480], [32,0%],
  [Patrimônio líquido], [610], [720], [48,0%],
  [*Passivo e patrimônio*], [*1.300*], [*1.500*], [*100,0%*],
)]

No ano 2, a empresa pagou dividendos de 52 (610 + 162 − 52 = 720) e investiu 180 em imobilizado (840 + 180 − 90 = 930). O fluxo operacional foi 162 + 90 − 50 − 40 + 20 + 10 = 192; o de investimento, −180; o de financiamento, 60 de nova dívida menos 52 de dividendos, isto é, 8. A soma, 20, é a variação do caixa.

=== 11.3 Índices de atividade

Medem a eficiência no uso de ativos (#emph[activity ratios]). Todo giro pode ser convertido em dias ao dividir 365 por ele.

#table(columns: (1.5fr, 1.9fr, 1.5fr), table.header([Índice], [Fórmula], [Ventos do Sul, ano 2]),
  [Giro de recebíveis (#emph[receivables turnover])], [Receita / recebíveis médios], [1.800/225 = 8,0],
  [Prazo de recebimento (#emph[days of sales outstanding], DSO)], [365 / giro de recebíveis], [45,6 dias],
  [Giro de estoques (#emph[inventory turnover])], [Custo dos produtos vendidos / estoque médio], [1.080/180 = 6,0],
  [Prazo de estoque (#emph[days of inventory on hand], DOH)], [365 / giro de estoques], [60,8 dias],
  [Giro de fornecedores (#emph[payables turnover])], [Compras / fornecedores médios], [1.120/140 = 8,0],
  [Prazo de pagamento (#emph[number of days of payables])], [365 / giro de fornecedores], [45,6 dias],
  [Giro do capital de giro (#emph[working capital turnover])], [Receita / capital de giro médio], [1.800/235 = 7,66],
  [Giro do imobilizado (#emph[fixed asset turnover])], [Receita / imobilizado líquido médio], [1.800/885 = 2,03],
  [Giro do ativo (#emph[total asset turnover])], [Receita / ativo total médio], [1.800/1.400 = 1,29],
)

As compras são o custo vendido mais a variação do estoque: 1.080 + 40 = 1.120. Se não houver dado para calculá-las, usa-se o custo vendido.

*Leitura.* Giro de estoque alto pode ser eficiência ou falta de produto; compare com o crescimento da receita. Se a receita cresce tanto quanto a do setor, é eficiência. Um prazo de recebimento curto pode vir de cobrança boa ou de crédito restrito demais, que afasta clientes. Giro do imobilizado alto pode apenas indicar ativos velhos e muito depreciados, como visto no Módulo 7.

=== 11.4 Índices de liquidez

Medem a capacidade de honrar obrigações de curto prazo (#emph[liquidity ratios]).

#table(columns: (1.5fr, 2.1fr, 1.4fr), table.header([Índice], [Fórmula], [Ventos do Sul, ano 2]),
  [Liquidez corrente (#emph[current ratio])], [Ativo circulante / passivo circulante], [570/300 = 1,90],
  [Liquidez seca (#emph[quick ratio])], [(Caixa + aplicações de curto prazo + recebíveis) / passivo circulante], [370/300 = 1,23],
  [Liquidez imediata (#emph[cash ratio])], [(Caixa + aplicações de curto prazo) / passivo circulante], [120/300 = 0,40],
  [Intervalo defensivo (#emph[defensive interval ratio])], [(Caixa + aplicações + recebíveis) / gastos diários em caixa], [370/3,99 = 92,6 dias],
  [Ciclo de conversão de caixa (#emph[cash conversion cycle])], [Prazo de recebimento + prazo de estoque − prazo de pagamento], [45,6 + 60,8 − 45,6 = 60,8 dias],
)

Os gastos diários excluem despesas sem caixa: (1.080 + 378)/365 = 3,99. O intervalo defensivo informa por quantos dias a empresa pagaria suas despesas operacionais sem novas receitas. Ciclo de conversão curto significa menos dinheiro preso na operação; pode ser negativo no varejo, que vende à vista e paga a prazo.

#atencao[Pagar fornecedores com caixa *aumenta* a liquidez corrente quando ela está acima de 1 e a *reduz* quando está abaixo de 1, porque a mesma quantia sai do numerador e do denominador. É por isso que o índice de fim de ano é fácil de enfeitar.]

=== 11.5 Índices de solvência

Medem a capacidade de honrar obrigações de longo prazo (#emph[solvency ratios]). Dívida, aqui, é a que paga juros, de curto e longo prazos: 80 + 480 = 560.

#table(columns: (1.6fr, 1.9fr, 1.5fr), table.header([Índice], [Fórmula], [Ventos do Sul, ano 2]),
  [Dívida sobre ativo (#emph[debt-to-assets])], [Dívida / ativo total], [560/1.500 = 37,3%],
  [Dívida sobre capital (#emph[debt-to-capital])], [Dívida / (dívida + patrimônio)], [560/1.280 = 43,8%],
  [Dívida sobre patrimônio (#emph[debt-to-equity])], [Dívida / patrimônio], [560/720 = 0,78],
  [Alavancagem financeira (#emph[financial leverage])], [Ativo médio / patrimônio médio], [1.400/665 = 2,11],
  [Dívida sobre EBITDA (#emph[debt-to-EBITDA])], [Dívida / EBITDA], [560/342 = 1,64],
  [Cobertura de juros (#emph[interest coverage])], [EBIT / juros], [252/36 = 7,0],
  [Cobertura de encargos fixos (#emph[fixed charge coverage])], [(EBIT + arrendamentos) / (juros + arrendamentos)], [276/60 = 4,6],
)

Na última linha, supõe-se que as despesas administrativas incluam 24 de aluguéis que não geram passivo no balanço. Os quatro primeiros índices olham o estoque de dívida; os de cobertura olham o fluxo que a paga. Uma empresa pode estar bem em um grupo e mal no outro.

=== 11.6 Índices de rentabilidade

#table(columns: (1.6fr, 2fr, 1.5fr), table.header([Índice], [Fórmula], [Ventos do Sul, ano 2]),
  [Margem bruta (#emph[gross profit margin])], [Lucro bruto / receita], [720/1.800 = 40,0%],
  [Margem operacional (#emph[operating profit margin])], [EBIT / receita], [252/1.800 = 14,0%],
  [Margem antes dos tributos (#emph[pretax margin])], [Lucro antes dos tributos / receita], [216/1.800 = 12,0%],
  [Margem líquida (#emph[net profit margin])], [Lucro líquido / receita], [162/1.800 = 9,0%],
  [Retorno operacional sobre o ativo (#emph[operating ROA])], [EBIT / ativo médio], [252/1.400 = 18,0%],
  [Retorno sobre o ativo (#emph[return on assets], ROA)], [Lucro líquido / ativo médio], [162/1.400 = 11,6%],
  [Retorno sobre o capital investido (#emph[return on invested capital], ROIC)], [EBIT × (1 − alíquota) / (dívida + patrimônio) médios], [189/1.195 = 15,8%],
  [Retorno sobre o patrimônio (#emph[return on equity], ROE)], [Lucro líquido / patrimônio médio], [162/665 = 24,4%],
)

Alguns textos somam os juros líquidos de tributos ao lucro no numerador do ROA, porque o ativo é financiado também por credores: (162 + 36 × 0,75)/1.400 = 13,5%. O retorno sobre o patrimônio dos acionistas ordinários (#emph[return on common equity]) desconta os dividendos preferenciais do numerador e o capital preferencial do denominador.

=== 11.7 Decomposição DuPont

O ROE resume tudo e, por isso, esconde a causa. A decomposição DuPont (#emph[DuPont analysis]) o reescreve como produto de fatores. Multiplicando e dividindo por receita e por ativo:

$ "ROE" = underbrace("lucro líquido" / "receita", "margem líquida") times underbrace("receita" / "ativo médio", "giro do ativo") times underbrace("ativo médio" / "patrimônio médio", "alavancagem") $

Os dois primeiros fatores formam o ROA. A margem líquida, por sua vez, abre-se em três:

$ "ROE" = underbrace("LL" / "EBT", "ônus tributário") times underbrace("EBT" / "EBIT", "ônus dos juros") times underbrace("EBIT" / "receita", "margem EBIT") times underbrace("receita" / "ativo médio", "giro") times underbrace("ativo médio" / "PL médio", "alavancagem") $

LL é o lucro líquido, EBT o lucro antes dos tributos e PL o patrimônio líquido. O ônus tributário (#emph[tax burden]) é igual a 1 menos a alíquota efetiva, e o ônus dos juros (#emph[interest burden]) cai quando a empresa se endivida mais. Os dois nomes enganam: um valor *maior* é melhor para o acionista.

#fig("04_analise_demonstracoes/figuras/p2_dupont", [Árvore DuPont da Ventos do Sul no ano 2. Cada nível é o produto dos fatores abaixo dele.])

#exemplo("de onde vem o ROE")[
Compare a Ventos do Sul com a concorrente Serra Azul.

#table(columns: (1.8fr, 1.2fr, 1.2fr), align: (left, right, right), table.header([Fator], [Ventos do Sul], [Serra Azul]),
  [Ônus tributário], [162/216 = 0,750], [0,750],
  [Ônus dos juros], [216/252 = 0,857], [0,950],
  [Margem EBIT], [14,0%], [17,0%],
  [Giro do ativo], [1,286], [1,200],
  [Alavancagem], [2,105], [1,450],
  [*ROE*], [*24,4%*], [*21,1%*],
)

O ROE maior é da Ventos do Sul, mas o negócio mais lucrativo é o da Serra Azul: a sua margem é 3 pontos maior e o retorno operacional sobre o ativo é 17% × 1,2 = 20,4%, contra 18,0%. A diferença de ROE vem da alavancagem. Com a alavancagem de 1,450 e os demais fatores iguais, o ROE da Ventos do Sul seria 0,750 × 0,857 × 14% × 1,286 × 1,450 = 16,8%, cálculo que ainda subestima esse ROE, pois com menos dívida os juros também cairiam e o ônus dos juros ficaria mais perto de 1.
]

Ao analisar uma *mudança* no tempo, compare fator a fator. Melhora por margem ou giro tende a refletir a operação. Melhora só por alavancagem traz risco. Melhora pelo ônus tributário depende da duração da alíquota menor. Uma perda por recuperabilidade ou uma recompra de ações também eleva o ROE por reduzir o patrimônio, sem ganho operacional.

=== 11.8 Leitura conjunta e índices setoriais

#exemplo("diagnóstico em cinco frases")[
Uma empresa mostra em três anos: liquidez corrente de 1,5 para 1,9; liquidez seca de 1,0 para 0,7; prazo de estoque de 50 para 88 dias; prazo de recebimento estável; margem bruta estável.

A liquidez corrente melhorou só porque o estoque cresceu. A liquidez seca, que o exclui, piorou. O estoque gira mais devagar, o que sugere excesso de produção ou perda de demanda. A margem bruta estável indica que ainda não houve descontos nem ajuste ao valor realizável. O analista deve esperar um dos dois e reduzir a margem projetada.
]

Os índices gerais nem sempre captam o que move um setor. A tabela traz os mais citados.

#table(columns: (0.9fr, 1.7fr, 1.9fr), table.header([Setor], [Índice], [O que mede]),
  [Varejo], [Vendas em mesmas lojas (#emph[same-store sales]); vendas por metro quadrado], [Crescimento sem o efeito de lojas novas; produtividade do espaço],
  [Aviação], [Taxa de ocupação (#emph[load factor]): passageiros-quilômetro sobre assentos-quilômetro oferecidos], [Uso da capacidade],
  [Hotelaria], [Diária média (#emph[average daily rate], ADR); receita por quarto disponível (RevPAR) = ADR × ocupação], [Preço e ocupação em conjunto],
  [Serviços], [Receita por empregado], [Produtividade do trabalho],
  [Assinaturas], [Receita média por usuário (ARPU); taxa de cancelamento (#emph[churn])], [Valor e permanência do cliente],
  [Bancos], [Margem líquida de juros (#emph[net interest margin]); capital regulatório sobre ativos ponderados pelo risco; cobertura de liquidez], [Rentabilidade da intermediação e solidez],
  [Seguros], [Índice combinado (#emph[combined ratio]): sinistros mais despesas sobre prêmios], [Resultado da subscrição; abaixo de 100% há lucro técnico],
)

Exemplo rápido: um hotel com diária média de \$300 e ocupação de 70% tem RevPAR de \$210. Se elevar a diária a \$330 e a ocupação cair a 60%, o RevPAR cai a \$198: o preço maior não compensou.

Também se medem riscos com a dispersão relativa: o coeficiente de variação da receita, do lucro operacional e do lucro líquido, isto é, desvio-padrão sobre a média. Nas empresas com vários negócios, a nota de segmentos permite calcular margem, giro e retorno por segmento, já que o consolidado mistura atividades distintas.

=== 11.9 De índices a projeções

Índices históricos transformam uma previsão de receita em demonstrações projetadas: a margem bruta esperada gera o custo, o prazo de recebimento gera os recebíveis, e assim por diante. O Módulo 12 faz isso por inteiro. Como toda previsão é incerta, três técnicas mostram a faixa de resultados:

- *Análise de sensibilidade* (#emph[sensitivity analysis]): muda uma hipótese de cada vez.
- *Análise de cenários* (#emph[scenario analysis]): muda um conjunto coerente de hipóteses.
- *Simulação* (#emph[simulation]): atribui distribuições às hipóteses e gera milhares de resultados.

#exemplo("três cenários para o ano 3")[
Juros de 36 e alíquota de 25%, receita-base de 1.800.

#table(columns: (1.7fr, 1fr, 1fr, 1fr), align: (left, right, right, right), table.header([], [Fraco], [Central], [Forte]),
  [Crescimento da receita], [5%], [10%], [13%],
  [Receita], [1.890], [1.980], [2.034],
  [Margem EBIT], [12,5%], [14,0%], [15,0%],
  [EBIT], [236,3], [277,2], [305,1],
  [Lucro líquido], [150,2], [180,9], [201,8],
  [Probabilidade], [25%], [50%], [25%],
)

O lucro esperado é 0,25 × 150,2 + 0,50 × 180,9 + 0,25 × 201,8 = 178,5. No cenário fraco, a receita sobe 5% e o lucro cai 7,3%, o que mostra o peso da margem.
]

#resumo[
- Fluxo com saldo: use o saldo médio. Saldo com saldo: use o final.
- Atividade mede eficiência; liquidez, curto prazo; solvência, longo prazo; rentabilidade, retorno sobre vendas e capital.
- Ciclo de conversão de caixa: recebimento mais estoque menos pagamento.
- Dívida, nos índices de solvência, é a que paga juros.
- DuPont de três: margem líquida, giro e alavancagem. De cinco: ônus tributário, ônus dos juros, margem EBIT, giro e alavancagem.
- ROE maior por alavancagem não é negócio melhor.
- Índices setoriais captam o que move cada negócio: mesmas lojas, ocupação, RevPAR, margem de juros, índice combinado.
- Sensibilidade muda uma hipótese; cenário muda um conjunto; simulação usa distribuições.
]

#questoes((
  (q: [Uma empresa tem receita de \$2.920 milhões, recebíveis de \$300 milhões no início e \$340 milhões no fim do ano. O prazo médio de recebimento, em dias, é mais próximo de:],
   a: [37,5.], b: [40,0.], c: [42,5.], r: "B",
   e: [Recebíveis médios: 320; giro: 9,125; prazo: 365/9,125 = 40,0. As alternativas A e C usam só o saldo inicial (300) ou só o final (340), quando a receita, que é fluxo, pede a média.]),
  (q: [Uma empresa tem prazo de recebimento de 38 dias, prazo de estoque de 55 dias e prazo de pagamento de 42 dias. Se passar a pagar os fornecedores em 30 dias, o ciclo de conversão de caixa, em dias, será:],
   a: [39.], b: [51.], c: [63.], r: "C",
   e: [38 + 55 − 30 = 63. O ciclo atual é 51 (alternativa B). A alternativa A move na direção errada: pagar antes alonga o ciclo em 12 dias, não o reduz.]),
  (q: [Uma empresa com liquidez corrente de 0,80 usa caixa para pagar fornecedores. O efeito imediato na liquidez corrente é:],
   a: [redução.], b: [nenhum.], c: [aumento.], r: "A",
   e: [Com o índice abaixo de 1, retirar a mesma quantia do numerador e do denominador o reduz: 80/100 passa a 70/90 = 0,78. O aumento ocorreria se o índice estivesse acima de 1, e só com índice igual a 1 não haveria efeito.]),
  (q: [Uma empresa tem margem líquida de 6%, giro do ativo de 1,5 e dívida e outros passivos iguais a 60% do ativo, com saldos constantes. O ROE é mais próximo de:],
   a: [9,0%.], b: [15,0%.], c: [22,5%.], r: "C",
   e: [Patrimônio é 40% do ativo, e a alavancagem é 1/0,4 = 2,5. ROE: 6% × 1,5 × 2,5 = 22,5%. A alternativa A é o ROA. A alternativa B usa 1/0,6 = 1,67 como alavancagem.]),
  (q: [Em dois anos, o ROE de uma empresa subiu de 14% para 17%. No período, o ônus tributário e o giro ficaram estáveis, a margem EBIT caiu, o ônus dos juros caiu e a alavancagem subiu. A conclusão mais adequada é que o aumento do ROE se deve a:],
   a: [maior eficiência operacional.], b: [maior uso de dívida.], c: [menor custo da dívida.], r: "B",
   e: [Só a alavancagem subiu. A margem EBIT menor contraria a A. O ônus dos juros (EBT sobre EBIT) menor indica que os juros consomem parte maior do EBIT, o que contraria a C.]),
  (q: [Uma empresa tem EBIT de \$180 milhões, juros de \$30 milhões e despesas de arrendamento de \$20 milhões, já deduzidas do EBIT. A cobertura de encargos fixos é mais próxima de:],
   a: [3,6.], b: [4,0.], c: [6,0.], r: "B",
   e: [(180 + 20)/(30 + 20) = 4,0. A alternativa A não soma o arrendamento ao numerador: 180/50. A alternativa C é a cobertura de juros simples: 180/30.]),
  (q: [Para avaliar se o crescimento de uma rede varejista decorre de operações existentes ou de expansão física, o índice mais útil é:],
   a: [vendas em mesmas lojas.], b: [giro do ativo total.], c: [margem bruta.], r: "A",
   e: [Vendas em mesmas lojas excluem as unidades recém-abertas. O giro mistura as duas fontes e a margem bruta trata de preço e custo, não da origem do crescimento.]),
  (q: [Duas empresas têm o mesmo lucro operacional, os mesmos ativos e a mesma alíquota. A empresa X é mais endividada que a Y e a taxa de juros é positiva. Em relação à Y, a X apresenta com certeza:],
   a: [ônus dos juros (EBT/EBIT) menor.], b: [ROE maior.], c: [retorno operacional sobre o ativo menor.], r: "A",
   e: [Mais juros reduzem EBT em relação a EBIT. O ROE só será maior se o retorno operacional superar o custo da dívida, o que o enunciado não garante. O retorno operacional sobre o ativo é igual, pois EBIT e ativos são iguais.]),
  (q: [Um analista muda em conjunto o crescimento da receita, a margem e a necessidade de capital de giro para representar uma recessão. A técnica é:],
   a: [análise de sensibilidade.], b: [análise horizontal.], c: [análise de cenários.], r: "C",
   e: [Um conjunto coerente de hipóteses define um cenário. A sensibilidade altera uma hipótese por vez. A análise horizontal compara linhas com um ano-base e não projeta nada.]),
))
