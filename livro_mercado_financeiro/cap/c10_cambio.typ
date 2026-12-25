= Mercado de Câmbio

#objetivos(
  [Explicar como o câmbio é formado, quais regimes existem e como o Banco Central atua.],
  [Operar cotações: taxas cruzadas, arbitragem triangular, forward pela paridade coberta e PTAX.],
  [Calcular retorno em reais de ativos no exterior, custo de dívida em moeda estrangeira e efeito de hedge.],
  [Identificar riscos cambiais de empresas e investidores e as ferramentas para mitigá-los.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Normas, alíquotas (em especial o IOF câmbio) e episódios citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*; alíquotas e regras mudam com frequência.
]

== Contexto e Conceitos

=== O que é e para que existe

O *câmbio* é o preço de uma moeda em termos de outra. O *mercado de câmbio* permite que importadores paguem fornecedores, exportadores recebam, turistas viajem, investidores comprem ativos no exterior e empresas se financiem em moeda estrangeira. Ele é o *maior mercado financeiro do mundo* em volume diário e a ponte entre a economia doméstica e o resto do mundo. O câmbio afeta a *inflação* (preço de importados), a *competitividade* (exportações), a *dívida externa* e os *resultados de empresas*.

=== Como evoluiu

No *padrão-ouro* (séc. XIX a 1914 e entreguerras), as moedas eram conversíveis em ouro a preços fixos. O acordo de *Bretton Woods* (1944) fixou as moedas ao dólar, conversível em ouro; em *1971*, os EUA suspenderam a conversibilidade e, nos anos 1970, a maioria das moedas passou a *flutuar*. No Brasil houve câmbio fixo, *minidesvalorizações* (anos 1960–1990), a *banda cambial* do Plano Real e, em janeiro de 1999, a adoção do *câmbio flutuante*. O *novo marco cambial* (Lei 14.286/2021) modernizou e simplificou as regras.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Taxa de câmbio (cotação)], [Preço de uma moeda em outra (ex.: R\$ 5,00 por US\$ 1)],
  [Cotação direta e indireta], [Unidades da moeda local por moeda estrangeira, e o inverso],
  [Spot (à vista) e forward (a termo)], [Liquidação imediata (em geral D+2) e em data futura],
  [Spread cambial], [Diferença entre as cotações de compra e de venda],
  [PTAX], [Média aritmética das cotações obtidas pelo Banco Central em quatro janelas de consulta ao mercado ao longo do dia],
  [Taxa cruzada], [Cotação entre duas moedas obtida via uma terceira],
  [Câmbio nominal e real], [Cotação de mercado; cotação ajustada por inflação relativa],
  [Câmbio fixo, flutuante e administrado], [Regimes cambiais],
  [Paridade do poder de compra (PPC)], [Teoria de que o câmbio iguala preços entre países no longo prazo],
  [Paridade coberta de juros (CIP)], [Relação entre juros, spot e forward sem arbitragem],
  [Carry trade], [Tomar emprestado em moeda de juros baixos e aplicar em moeda de juros altos],
  [NDF], [Forward sem entrega de moeda; liquida a diferença em dinheiro],
  [Exposição transacional, translacional e econômica], [Fluxos a pagar ou receber; consolidação de balanços; competitividade futura],
  [Hedge cambial], [Proteção contra variações do câmbio],
  [Intervenção cambial], [Venda ou compra de moeda ou derivativos pelo banco central],
  [DXY], [Índice do dólar contra uma cesta de moedas],
)

== Mecânica Detalhada

=== Quem opera e como funciona o mercado

No Brasil, operam *bancos autorizados a operar câmbio*, corretoras e distribuidoras de câmbio e outras instituições autorizadas pelo Banco Central. O mercado tem um *segmento interbancário* (atacado), em que bancos negociam entre si, e um *segmento de varejo*, em que o cliente compra e vende moeda com spread. O *spread* cobrado do cliente cobre custo, risco e margem.

=== Regimes cambiais

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Regime], [Como funciona], [Vantagem e risco]),
  [Fixo (âncora)], [O banco central mantém uma paridade fixa], [Estabilidade de preços; exige reservas e credibilidade, risco de ataque especulativo],
  [Banda cambial], [A cotação flutua dentro de limites], [Flexibilidade limitada; risco de rompimento],
  [Flutuante (limpo)], [O mercado determina o preço], [Absorve choques; maior volatilidade],
  [Flutuante sujo (administrado)], [O banco central intervém ocasionalmente], [Suaviza movimentos; risco de perder credibilidade],
  [Dolarização/moeda única], [A moeda estrangeira é adotada], [Elimina o risco cambial interno; perde política monetária própria],
)

=== O que move o câmbio

- *Diferencial de juros* (carry): atrai capital de curto prazo para juros altos.
- *Fluxo comercial* (exportações e importações) e *termos de troca* (preços de commodities).
- *Fluxo financeiro:* investimento direto e em carteira; remessa de lucros.
- *Risco-país e percepção fiscal.*
- *Ambiente global:* aversão ao risco (_risk-off_), força do dólar (DXY) e política monetária dos EUA.
- *Expectativas e posicionamento* de investidores.

=== Atuação do Banco Central

O Banco Central brasileiro atua em um regime flutuante, com *intervenções* para prover liquidez ou conter disfuncionalidades: *leilões de swap cambial* (que equivalem a vender dólar futuro), *venda de dólares à vista* e *linhas de liquidez* em moeda estrangeira. As *reservas internacionais* funcionam como colchão. O BC também edita as normas do mercado e regula a movimentação de capitais.

=== Operações típicas

- *Exportação:* o exportador recebe moeda estrangeira e a converte em reais; pode contratar *ACC/ACE* (adiantamento) para financiar a produção.
- *Importação:* o importador compra moeda para pagar o fornecedor; pode financiar a operação.
- *Câmbio financeiro:* investimentos e remessas, empréstimos e financiamentos.
- *Turismo e cartão internacional:* compra de moeda em espécie ou uso do cartão, com IOF e spread.
- *IOF câmbio:* alíquotas variam por tipo de operação e foram alteradas várias vezes; conferir a regra vigente.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Marco cambial], [Lei 14.286/2021 e regulamentação do CMN e do BCB],
  [IOF câmbio], [Decretos do Poder Executivo],
  [PTAX], [Metodologia do Banco Central],
  [Capitais brasileiros no exterior (DCBE)], [Normas do Banco Central],
  [Operações com derivativos cambiais], [Normas do CMN e do BCB; regulamentos da B3],
)

== Matemática do Câmbio

=== Cotações, spread e taxas cruzadas

Se USD/BRL $= 5,00$ (R\$ por dólar), então BRL/USD $= 1 / 5,00 = 0,20$. Uma *taxa cruzada* sai da composição: EUR/BRL $=$ EUR/USD $times$ USD/BRL. Com EUR/USD $= 1,10$ e USD/BRL $= 5,00$, EUR/BRL $= 5,50$.

=== Arbitragem triangular

Se o mercado cota EUR/BRL a R\$ 5,60, mas a taxa implícita é de R\$ 5,50, há arbitragem: compra-se dólar com reais, euros com dólares e vendem-se euros por reais. Com R\$ 100.000: $100.000 / 5,00 = 20.000$ dólares; $20.000 / 1,10 = 18.181,82$ euros; $18.181,82 times 5,60 = 101.818,18$ reais: lucro de *R\$ 1.818,18*, sem risco. Essas oportunidades desaparecem em segundos.

=== Paridade coberta de juros (CIP)

Duas formas de ter reais em $T$: aplicar em reais à taxa $r_("BRL")$; ou converter em dólar, aplicar à taxa $r_("USD")$ e vender o dólar a termo. Sem arbitragem:
$ F = S times ((1 + r_("BRL")) / (1 + r_("USD")))^T $
Com $S = 5,00$, $r_("BRL") = 13,7\%$, $r_("USD") = 4,5\%$ e $T = 0,25$ (90 dias): $F = 5,00 times (1,137 / 1,045)^(0,25) approx 5,11$. O *prêmio a termo* é de cerca de 2,1% em 90 dias. Essa diferença reflete o *diferencial de juros*, não uma previsão do dólar futuro.

=== Paridade do poder de compra e câmbio real

$ e_("real") = e times P^* / P $
Se $e$ fica constante em R\$ 5,00 e a inflação é 5% no Brasil e 3% nos EUA, $e_("real") = 5,00 times 1,03 / 1,05 = 4,90$: houve *valorização real* do real. Desvios persistentes de PPC são comuns; o câmbio pode ficar "caro" ou "barato" por longos períodos.

=== Retorno de um ativo no exterior em reais

$ 1 + R_("BRL") = (1 + R_("ativo")) times (1 + Delta e) $
com $Delta e$ a variação do câmbio (R\$ por US\$). Ativo que sobe $10\%$ em dólares e dólar que cai $8\%$: $1,10 times 0,92 - 1 = 1,2\%$. Se o dólar subisse $8\%$: $1,10 times 1,08 - 1 = 18,8\%$.

=== Custo de dívida em moeda estrangeira

$ 1 + c_("BRL") = (1 + c_("USD")) times (1 + Delta e) $
Dívida de US\$ 1 milhão com juros de 6% ao ano: se o dólar sobe 15% no ano, o custo em reais é $1,06 times 1,15 - 1 = 21,9\%$; se o dólar fica estável, 6%. Com *hedge* por swap que converte a dívida em CDI, o custo vira o CDI mais o spread contratado, independentemente do câmbio.

=== Exposição cambial líquida

A *posição líquida* de uma empresa é $"Ativos em moeda estrangeira" - "Passivos em moeda estrangeira" + "Receitas futuras" - "Despesas futuras"$ nessa moeda. Uma posição comprada em dólar perde se o dólar cai; uma vendida perde se o dólar sobe. O hedge ajusta a posição líquida ao nível desejado.

== Exemplos Graduados

=== Nível 1 — Cotação e conversão

Dólar a R\$ 5,00 e spread de 1% para o cliente: compra a R\$ 5,05 e vende a R\$ 4,95. Com R\$ 10.000, o cliente compra $10.000 / 5,05 = 1.980,20$ dólares; se vende de volta no mesmo dia, recebe $1.980,20 times 4,95 = 9.801,98$: o *custo de ida e volta* é de 2%.

=== Nível 2 — Câmbio real e competitividade

O câmbio nominal está em R\$ 5,00 e, em um ano, a inflação é de 5% no Brasil e 3% nos EUA. O câmbio real passa a R\$ 4,90 (valorização do real de 1,9%): um exportador que vende por US\$ 100 recebe R\$ 500 de receita, mas seus custos em reais subiram 5%; a margem diminui. Para manter a competitividade real, o dólar teria de ir a $5,00 times 1,05 / 1,03 = 5,10$.

=== Nível 3 — Hedge de exportador e importador

Exportador a receber US\$ 1.000.000 em 6 meses vende 20 contratos de dólar (US\$ 50.000 cada). Se o dólar sobe, ganha na receita e perde no futuro; se cai, o contrário. O resultado fica próximo do preço do futuro. Importador com pagamento de US\$ 500.000 em 90 dias compra 10 contratos; se o dólar sobe, o ganho no futuro compensa o custo maior. O *forward* de 90 dias pela CIP é de R\$ 5,11: o importador, que compra dólar a termo, paga o prêmio do diferencial de juros; o exportador, que vende, recebe esse prêmio.

=== Nível 4 — Investimento no exterior e dívida em dólar

Uma carteira de ações americanas rende 10% em dólares em um ano, enquanto o dólar passa de R\$ 5,00 para R\$ 4,60 (queda de 8%): o retorno em reais é de 1,2%. Uma empresa com dívida de US\$ 10 milhões a 6% e receita só em reais tem custo de 21,9% ao ano se o dólar subir 15%: uma alta cambial pode transformar uma dívida barata em um problema de caixa, daí o *hedge por swap* para CDI.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Reino Unido, 1992 — "Quarta-feira Negra"], [A libra deixou o mecanismo cambial europeu após ataque especulativo; o Banco da Inglaterra não conseguiu defender a paridade], [Câmbio fixo sem fundamentos é vulnerável],
  [Brasil, 1999], [O real deixou a banda cambial e passou a flutuar, com forte desvalorização no início], [Âncoras cambiais podem romper; regime de metas depois dá estabilidade],
  [Brasil, 2002], [Incerteza eleitoral levou o dólar a cerca de R\$ 4, com alta do risco-país], [Risco percebido move o câmbio],
  [Brasil, 2008], [Crise global: o dólar disparou de cerca de R\$ 1,60 para perto de R\$ 2,50; empresas com derivativos cambiais perderam bilhões], [Hedge mal calibrado vira especulação],
  [Suíça, 2015], [O banco central retirou o piso do franco e a moeda valorizou-se de forma abrupta], [Intervenções podem ser retiradas sem aviso],
  [Reino Unido, 2016], [A libra caiu de forma acentuada após o resultado do plebiscito do Brexit], [Choques políticos geram saltos cambiais],
  [Brasil, 2020], [Pandemia: o dólar chegou a perto de R\$ 6 em meados do ano], [Choques globais levam a fuga para ativos seguros],
  [Brasil, 2024], [O dólar passou de R\$ 6 diante de preocupações fiscais e do cenário externo], [A percepção fiscal pesa no câmbio],
)

Os resumos acima são fatos amplamente noticiados; confira valores e datas em fontes primárias.

== Comparativos e Quando Usar Cada Instrumento

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Instrumento], [Vantagem], [Cuidado], [Quando usar]),
  [Dólar futuro (DOL, WDO)], [Líquido; poucos custos; ajuste diário], [Margem; descasamento de vencimento], [Hedge de curto prazo e especulação],
  [Termo (NDF)], [Personalizável], [Risco de contraparte; sem ajuste diário], [Fluxos com data definida],
  [Opções de dólar], [Proteção com ganho preservado; custo de prêmio], [Prêmio], [Incerteza sobre o fluxo ou o cenário],
  [Swap cambial], [Converte dívida em CDI], [Risco de crédito; marcação a mercado], [Passivos em dólar de longo prazo],
  [Natural hedge], [Casar receitas e custos na mesma moeda], [Nem sempre é possível], [Empresas exportadoras com insumos importados],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Perfil], [Dólar sobe], [Dólar cai]),
  [Exportador], [Ganha receita em reais], [Perde margem],
  [Importador], [Perde (insumos mais caros)], [Ganha],
  [Empresa com dívida em dólar sem hedge], [Dívida cresce em reais], [Dívida diminui],
  [Investidor com ativos no exterior], [Ganha em reais], [Perde em reais],
  [Turista brasileiro], [Viagem mais cara], [Viagem mais barata],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Confundir câmbio *nominal* e *real*.
2. Ver o forward como previsão do dólar futuro (ele reflete juros).
3. Deixar dívida em dólar sem hedge porque "o dólar não sobe".
4. Hedgear um volume maior que a exposição real.
5. Ignorar spread, IOF e tarifas em operações de varejo.
6. Esquecer o efeito do câmbio ao avaliar um investimento externo.
7. Considerar o PTAX como cotação de compra e venda do cliente.
8. Pensar que o câmbio flutuante elimina o risco de política cambial.

*Casos-limite*
- *Hedge imperfeito:* vencimentos e valores raramente coincidem; há risco de base.
- *Dias não úteis nos dois países:* a liquidação do spot é em D+2, considerando feriados em ambos.
- *Dividendos e remessas:* a data de conversão altera o resultado.
- *Moeda de apresentação:* empresas com subsidiárias no exterior têm efeito de conversão (translacional).
- *NDF e PTAX:* a liquidação costuma ser pela PTAX de uma data de referência.
- *Cartão internacional:* a cotação do dia da fatura pode diferir da data da compra.

== Exercícios

*Nível 1 — Básico*
1. USD/BRL = 5,00. Qual o BRL/USD?
2. Com EUR/USD = 1,10 e USD/BRL = 5,00, qual o EUR/BRL?
3. Com dólar a R\$ 5,00 e spread de 1% (5,05 na compra e 4,95 na venda), qual o custo de ida e volta?
4. Diferencie câmbio fixo e flutuante.
5. Qual o papel da PTAX?
6. Quem ganha com a alta do dólar: exportador ou importador?
7. O que é carry trade?
8. Em geral, qual o prazo de liquidação de uma operação spot?

*Nível 2 — Intermediário*
9. Calcule o forward de 90 dias com $S = 5,00$, $r_("BRL") = 13,7\%$, $r_("USD") = 4,5\%$ (base 360 dias).
10. Uma ação sobe 10% em dólares e o dólar cai 8%. Retorno em reais?
11. Dívida de US\$ 1 milhão a 6% ao ano; dólar sobe 15%. Custo em reais?
12. Câmbio nominal de R\$ 5,00, inflação de 5% (Brasil) e 3% (EUA). Câmbio real?
13. Hedge: quantos contratos de dólar (US\$ 50.000) para US\$ 1.000.000?
14. Importador com US\$ 500.000 a pagar em 90 dias: quantos contratos para hedge?
15. Arbitragem triangular com USD/BRL = 5,00, EUR/USD = 1,10 e EUR/BRL a 5,60: lucro por R\$ 100.000.
16. Câmbio de R\$ 5,00 com inflação de 5% (BR) e 3% (EUA): que câmbio manteria a competitividade real?

*Nível 3 — Avançado*
17. Deduza a CIP por arbitragem (não arbitragem entre duas formas de obter reais em $T$).
18. Por que o forward não é previsão do dólar futuro?
19. Uma empresa tem ativos de US\$ 5 milhões e passivos de US\$ 12 milhões; receitas esperadas em dólar de US\$ 2 milhões. Qual a posição líquida e o efeito de uma alta do dólar?
20. Uma carteira americana rende 10% em dólar e o real se valoriza 8%. Qual o retorno em reais? E se o real se desvalorizar 8%?
21. Compare hedge com futuros e com opções para um exportador com receita incerta.
22. Explique o efeito de uma alta de 2 pontos nos juros dos EUA sobre o câmbio via diferencial de juros.

== Gabarito Comentado

*Nível 1*
1. $1 / 5,00 = 0,20$.
2. $1,10 times 5,00 = 5,50$.
3. $10.000 / 5,05 times 4,95 = 9.801,98$: custo de cerca de *2%*.
4. No fixo, o banco central mantém a paridade; no flutuante, o mercado determina o preço.
5. É a cotação média calculada pelo BC, usada como referência para liquidar contratos.
6. O *exportador* (receita em dólar, custos em reais).
7. Tomar emprestado em moeda de juro baixo para aplicar em moeda de juro alto, ganhando o diferencial enquanto o câmbio não se move contra.
8. D+2 (dois dias úteis).

*Nível 2*
9. $5,00 times (1,137 / 1,045)^(0,25) = "R\$" 5,11$.
10. $1,10 times 0,92 - 1 = 1,2\%$.
11. $1,06 times 1,15 - 1 = 21,9\%$.
12. $5,00 times 1,03 / 1,05 = "R\$" 4,90$.
13. $1.000.000 / 50.000 = 20$ contratos vendidos.
14. $500.000 / 50.000 = 10$ contratos comprados.
15. $100.000 / 5,00 / 1,10 times 5,60 - 100.000 = "R\$" 1.818,18$.
16. $5,00 times 1,05 / 1,03 = 5,10$.

*Nível 3*
17. Opção A: R\$ 1 aplicado em reais rende $(1 + r_("BRL"))^T$. Opção B: converte em $1 / S$ dólares, aplica a $(1 + r_("USD"))^T$ e vende o dólar a termo $F$: $(1 / S)(1 + r_("USD"))^T F$. Igualando, $F = S ((1 + r_("BRL")) / (1 + r_("USD")))^T$.
18. O forward é a taxa que *elimina arbitragem* dado o diferencial de juros; o dólar futuro pode ser maior ou menor, conforme os eventos.
19. Posição líquida em dólar: $5 - 12 + 2 = -5$ milhões (vendida). Uma alta do dólar *aumenta o passivo líquido em reais* e causa prejuízo.
20. Real valoriza 8%: $1,10 times 0,92 - 1 = 1,2\%$; real desvaloriza 8%: $1,10 times 1,08 - 1 = 18,8\%$.
21. *Futuros:* travam o preço e eliminam ganho e perda, com ajuste diário; *opções:* protegem contra a queda do dólar mantendo o ganho em caso de alta, ao custo do prêmio; úteis quando a receita é incerta.
22. Juros maiores nos EUA reduzem o diferencial a favor do Brasil, diminuindo o apelo do carry; o capital tende a sair e o dólar a subir, tudo mais constante.


== Balanço de Pagamentos, Repasse Cambial e Paridade Descoberta

=== Balanço de pagamentos

O *balanço de pagamentos* registra as transações do país com o resto do mundo. Em linhas gerais: *conta corrente* (balança comercial de bens, serviços, rendas primárias como juros e lucros remetidos, e rendas secundárias como transferências) e *conta financeira* (investimento direto, investimento em carteira, outros investimentos e variação de reservas internacionais), com erros e omissões. A identidade contábil é que o *saldo em conta corrente é financiado* por entradas líquidas de capital ou por queda de reservas. Exemplo ilustrativo (em unidades monetárias): exportações de bens de 300, importações de 250, serviços de −40, rendas primárias de −60 e secundárias de +5 resultam em conta corrente de $300 - 250 - 40 - 60 + 5 = -45$, ou *−2,25% do PIB* se este for de 2.000. Esse déficit precisa ser financiado: por exemplo, com investimento direto líquido de 55 e carteira de −10 (saída), total de 45. Déficits financiados por *investimento direto* (capital de longo prazo) são mais sólidos que os financiados por capital de carteira volátil, que pode reverter rapidamente em crises.

=== Repasse cambial (pass-through)

A desvalorização da moeda encarece importados e commodities cotadas em dólar e pressiona a inflação. O *coeficiente de repasse* mede quanto da depreciação chega aos preços. Com repasse de 0,2 (hipótese ilustrativa), uma depreciação de 20% eleva a inflação em cerca de $0,2 times 20% = 4$ pontos percentuais ao longo do tempo. O repasse varia com o regime, a credibilidade do Banco Central, o grau de abertura e o estágio do ciclo; é por isso que o câmbio entra nas decisões do Copom (capítulo 2).

=== Paridade descoberta de juros e o carry trade

A *paridade descoberta* afirma que, sem arbitragem de risco, o diferencial de juros iguala a depreciação esperada: $ (1 + i) / (1 + i^*) = E[S_(t+1)] / S_t $. Com $i = 14,75%$ e $i^* = 4,50%$, a depreciação esperada seria de *9,8%*. Na prática, a paridade descoberta falha com frequência: moedas de juros altos tendem a não se depreciar tanto quanto o diferencial, o que sustenta o *carry trade* (captar em moeda barata e aplicar em moeda de juros altos). Se a moeda se deprecia apenas 5%, a operação rende $1,1475 / (1,045 times 1,05) - 1 = 4,6%$ em reais sobre o custo de captação; se a depreciação for de 20%, o resultado é de $1,1475 / (1,045 times 1,20) - 1 = -8,5%$. O carry rende prêmios modestos na maior parte do tempo e *perdas bruscas* em crises, quando o capital volta para moedas seguras.

=== Elasticidades e a curva J

Depois de uma desvalorização, o saldo comercial pode piorar antes de melhorar (*curva J*): os preços sobem de imediato, mas as quantidades demoram a se ajustar. A *condição de Marshall-Lerner* diz que a desvalorização melhora o saldo comercial no longo prazo se a soma das elasticidades-preço das exportações e das importações, em módulo, for maior que 1. Por isso o câmbio sozinho nem sempre corrige déficits externos.

== Exercícios Complementares: Repasse e Carry

1. Com repasse cambial de 0,3 e depreciação de 15%, qual o efeito sobre a inflação? *Resposta:* cerca de $0,3 times 15% = 4,5$ pontos percentuais.
2. Com juros de 14,75% no Brasil e 4,5% nos Estados Unidos, qual o retorno do carry em reais se a moeda se desvalorizar 3%? *Resposta:* $1,1475 / (1,045 times 1,03) - 1 approx 6,6%$.

== O Marco Legal do Câmbio e o Custo Efetivo de Comprar Moeda

=== O que diz a lei

A *Lei 14.286/2021* (o marco legal do câmbio) dispõe sobre o mercado de câmbio brasileiro, o capital brasileiro no exterior, o capital estrangeiro no País e a prestação de informações ao Banco Central. Conferido no texto publicado pela Câmara dos Deputados nesta sessão: as operações de câmbio podem ser realizadas *livremente, sem limitação de valor*, observados a legislação, as diretrizes do CMN e o regulamento do Banco Central (art. 2º); a taxa de câmbio é *livremente pactuada* entre as instituições autorizadas e entre elas e seus clientes; as operações só podem ser feitas por *instituições autorizadas* pelo BCB (art. 3º); a instituição é responsável pela *identificação dos clientes* e pela prevenção de *lavagem de dinheiro* e *financiamento do terrorismo* (art. 4º), e o cliente é responsável pela *classificação da finalidade* da operação; e cabe ao Banco Central regulamentar o mercado, incluindo *swaps*, e supervisionar as instituições (art. 5º). Li apenas os artigos iniciais; as regras operacionais estão em regulamentos do CMN e do BCB, que mudam.

=== O custo efetivo total (VET)

O *valor efetivo total (VET)* é o que o cliente realmente paga por unidade de moeda: *cotação, spread, tarifas e impostos*. Exemplo ilustrativo: compra de US\$ 1.000 com cotação comercial de R\$ 5,00, spread da instituição de 1,2%, tarifa fixa de R\$ 30 e IOF de 3,5% (alíquota *ilustrativa*; confira a vigente). O valor-base é $1.000 times 5,00 times 1,012 = 5.060$; com IOF, $5.060 times 1,035 = 5.237,10$; somando a tarifa, o total é *R\$ 5.267,10*, e o VET é de *R\$ 5,267 por dólar*, *5,3%* acima da cotação comercial. Comprar *dinheiro em espécie* ("dólar turismo") costuma ter spread maior: com spread de 5% e o mesmo IOF, o VET sobe a *R\$ 5,434* (8,7% acima da cotação). Por isso a comparação de custo deve ser feita pelo *VET*, e não pela cotação anunciada, e vale comparar cartões, contas internacionais e corretoras de câmbio.

=== Boas práticas

*Comparar o VET* em mais de uma instituição; *evitar* a conversão feita pela maquininha no exterior: ao pagar com cartão, prefira a cobrança na moeda do país onde está, e não em reais, para que a conversão seja feita pelo banco emissor pela taxa dele (compare as duas opções, pois o custo varia); *conferir* a finalidade e a documentação (o cliente classifica a finalidade da operação); e *declarar* bens e recursos no exterior quando exigido pela legislação tributária e cambial (capítulo 14).

== Hedge Cambial com Opções: o Collar do Exportador

=== A estrutura

Um exportador que vai receber US\$ 1.000.000 em alguns meses teme a queda do dólar. Vender dólar a termo (ou futuro) *trava* o preço, mas elimina também o ganho se o dólar subir. Um *collar* limita o risco com custo baixo: o exportador *compra uma opção de venda (put)* com preço de exercício de R\$ 4,90 (piso) e *vende uma opção de compra (call)* com preço de exercício de R\$ 5,50 (teto). Com prêmio pago de R\$ 0,12 pela put e recebido de R\$ 0,10 pela call (valores ilustrativos), o custo líquido é de R\$ 0,02 por dólar, e o dólar de referência é de R\$ 5,00.

=== Resultado em cada cenário

O valor efetivo recebido por dólar é $S + max(K_"put" - S, 0) - max(S - K_"call", 0) - "custo líquido"$:

#tabela(
  columns: (auto, auto, auto),
  header: ([Dólar no vencimento], [Valor efetivo por US\$], [Receita total]),
  [R\$ 4,20], [R\$ 4,880], [R\$ 4.880.000],
  [R\$ 4,90], [R\$ 4,880], [R\$ 4.880.000],
  [R\$ 5,20], [R\$ 5,180], [R\$ 5.180.000],
  [R\$ 5,50], [R\$ 5,480], [R\$ 5.480.000],
  [R\$ 6,00], [R\$ 5,480], [R\$ 5.480.000],
)

O exportador fica *protegido abaixo do piso* (recebe R\$ 4,88 por dólar, mesmo que a moeda caia a R\$ 4,20) e *abre mão dos ganhos acima do teto* (limitado a R\$ 5,48 por dólar). Entre os dois, participa do movimento do dólar. O collar sem custo (prêmios iguais) é comum; aqui o custo é pequeno.

=== Cuidados

A call vendida cria *risco de perda de oportunidade* (se o dólar disparar, o exportador não se beneficia acima do teto) e, se o exportador *não tiver* a receita em dólares prevista, a posição vira especulação. Há também *risco de contraparte e de margem*, o *efeito contábil e fiscal* do hedge e a *coerência entre prazo da opção e prazo da receita*. A decisão de hedge deve seguir a *política de risco* da empresa; os números são ilustrativos.

== Swap Cambial: Como o Banco Central Atua sem Vender Reservas

=== Mecânica

No *swap cambial tradicional*, o Banco Central assume a posição de quem *paga a variação do dólar mais um cupom em dólar* e *recebe a taxa de juros (CDI ou Selic)*, sobre um valor de referência em reais. Para simplificar, o exemplo abaixo ignora o cupom, que aumentaria um pouco o valor pago pelo Banco Central. É, economicamente, uma *venda de dólar a termo* sem uso das reservas: oferece aos investidores proteção contra a alta do dólar. Considere um valor de referência de US\$ 1.000 milhões, dólar inicial de R\$ 5,00, CDI de 14% ao ano e prazo de 63 dias úteis. O valor em reais é de R\$ 5.000 milhões, e o CDI do período é de 3,33%. Se o dólar no vencimento for R\$ 5,40, a variação cambial é de 8,0%.

=== Resultado para o Banco Central

O Banco Central recebe $5.000 times (1 + "CDI") =$ R\$ 5.166 milhões e paga $5.000 times (1 + "variação cambial") =$ R\$ 5.400 milhões. O *resultado* é uma *perda de R\$ 234 milhões* para o Banco Central: quando o dólar *sobe mais* que o CDI do período, o BC *paga a diferença* em reais; quando sobe menos (ou cai), *recebe*. O investidor que comprou o swap (posição inversa) fica *protegido* contra a alta do dólar. O efeito prático é o de uma *venda de dólar a termo* sem reduzir as reservas internacionais; a liquidação é *em reais*, e o BC assume *risco* se o dólar subir muito.

=== Por que importa

O swap e a *linha de reservas* são ferramentas distintas: o primeiro oferece *hedge* e acalma o mercado sem consumir reservas, mas gera *custo fiscal potencial*; a segunda usa as reservas, que são limitadas. O BCB divulga o *estoque* dessas operações; confira dados vigentes. Os números são ilustrativos.

== Paridade do Poder de Compra Relativa: o Câmbio de Equilíbrio de Longo Prazo

=== A fórmula

A *PPC relativa* afirma que, no longo prazo, a taxa de câmbio nominal varia pela diferença entre as inflações: $ e_t = e_0 ((1 + pi) / (1 + pi^*))^t $, em que $e_0$ é o câmbio de um ano-base considerado de equilíbrio. Com câmbio-base de R\$ 5,00 por dólar, inflação brasileira de 4,5% e americana de 2,5%, o câmbio de equilíbrio evolui assim:

#tabela(
  columns: (auto, auto, auto),
  header: ([Anos], [Câmbio de equilíbrio pela PPC], [Desvalorização acumulada]),
  [1], [R\$ 5,10], [2,0%],
  [3], [R\$ 5,30], [6,0%],
  [5], [R\$ 5,51], [10,1%],
  [10], [R\$ 6,07], [21,3%],
)

=== Desvios e uso

Se, em 3 anos, o câmbio de mercado estiver em R\$ 6,20, ele estará 17,0% *acima* do câmbio de equilíbrio pela PPC (R\$ 5,30): o real está *desvalorizado* (subvalorizado) em termos reais, e seus bens são relativamente baratos. A PPC *funciona razoavelmente em horizontes muito longos*, mas os *desvios são grandes e persistentes* em horizontes curtos: o câmbio é afetado por *fluxos de capital*, *juros*, *termos de troca* e *humor de risco*. Por isso a PPC serve como *âncora de longo prazo* e *medida de competitividade* (câmbio real), e não para prever o câmbio do próximo trimestre. O resultado depende da *escolha do ano-base*, difícil de definir. Os números são ilustrativos.

== Estudo de Caso Resolvido: Hedge de um Exportador de Café

*Situação.* Um exportador receberá *US\$ 2 milhões em 6 meses*. O dólar está a *R\$ 5,00*; juros de 13,7% (reais) e 4,5% (dólares) ao ano.

*Passo 1 — Dólar futuro teórico.* $F = 5,00 times (1,137 / 1,045)^(0,5) = "R\$" 5,2155$. Vender dólar a termo ou futuro trava *R\$ 5,2155*, acima do spot, porque o diferencial de juros é favorável a quem vende dólar a termo (o prêmio é o carrego).

*Passo 2 — Cenários em 6 meses.*

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Dólar em 6 meses], [Receita sem hedge (R\$)], [Receita com hedge (R\$)], [Diferença]),
  [4,60], [9.200.000], [10.430.907], [+1.230.907],
  [5,00], [10.000.000], [10.430.907], [+430.907],
  [5,60], [11.200.000], [10.430.907], [−769.093],
)

*Passo 3 — Interpretação.* Com hedge, a receita é *certa* em R\$ 10,43 milhões (ignorando base, margens e custos): o exportador abre mão de ganhar com a alta do dólar e se protege da queda. O hedge custa o *ganho extra potencial* (no cenário de R\$ 5,60, perde R\$ 769 mil frente à posição aberta). Uma *opção de venda (put) de dólar* protegeria a queda mantendo o ganho com a alta, ao custo do prêmio.

*Passo 4 — Operação.* Para US\$ 2 milhões vendem-se 40 contratos de dólar cheio (US\$ 50.000) ou 200 minis. Há *ajuste diário* e *margem*: se o dólar sobe, o futuro gera perdas diárias que exigem caixa, compensadas pela receita física só no fim. A empresa deve ter *liquidez* para as chamadas de margem.

*Conclusão.* O hedge troca *incerteza* por *previsibilidade*; deve cobrir só a *exposição real* (aqui, a receita esperada), com *política formal* aprovada pelo conselho.

== Resumo e Leituras Recomendadas

#checklist[
  - Câmbio é o preço de uma moeda em outra; no Brasil, flutua, com intervenções ocasionais do BC; o PTAX é a referência de liquidação.
  - Taxas cruzadas e arbitragem triangular garantem consistência; a CIP liga o forward ao diferencial de juros.
  - O retorno em reais de um ativo externo combina retorno do ativo e variação cambial; dívidas em dólar sem hedge são perigosas.
  - Exportadores ganham com a alta do dólar; importadores e endividados em dólar perdem; hedge com futuros, termo, opções e swaps.
  - Câmbio nominal e real são diferentes; o forward não prevê o dólar.
]

*Leituras recomendadas*
- KRUGMAN, Paul; OBSTFELD, Maurice. _Economia Internacional_. Pearson.
- EITEMAN, David et al. _Administração Financeira Multinacional_. Bookman.
- HULL, John. _Opções, Futuros e Outros Derivativos_. Bookman.
- Portais: Banco Central do Brasil (cotações, PTAX e regulação cambial) e B3 (contratos de câmbio).
