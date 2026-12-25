= Macroeconomia e Política Econômica

#objetivos(
  [Interpretar PIB, inflação, emprego, contas públicas e setor externo e saber onde obter cada dado.],
  [Explicar como a política monetária e a fiscal afetam juros, câmbio e preços de ativos.],
  [Aplicar modelos simples: regra de Taylor, multiplicadores e dinâmica da dívida pública.],
  [Relacionar cenários macroeconômicos às classes de ativos e ler notícias com método.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Leis, metas e dados citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Metas de inflação, parâmetros fiscais e séries estatísticas mudam; confirme no Banco Central, IBGE e Tesouro Nacional.
]

== Contexto e Conceitos

=== O que a macroeconomia estuda e por que importa ao investidor

A *macroeconomia* analisa a economia como um todo: produção, emprego, preços, juros, câmbio, contas públicas e relações com o exterior. Para o investidor, ela é o *pano de fundo* de todos os preços: a taxa de juros define o desconto de todos os fluxos futuros; a inflação corrói o retorno real; o câmbio afeta empresas exportadoras e importadoras; e as contas públicas determinam o risco da dívida do governo e, por tabela, o custo de capital de todo o país.

Os objetivos clássicos da política econômica são *crescimento sustentável*, *estabilidade de preços*, *pleno emprego* e *equilíbrio externo*. Eles nem sempre são compatíveis no curto prazo: estimular a demanda pode acelerar o crescimento e também a inflação.

=== Escolas de pensamento

#tabela(
  columns: (auto, 1.5fr, 1.3fr),
  header: ([Escola], [Ideia central], [Implicação para política]),
  [Clássica e neoclássica], [Mercados se ajustam sozinhos; moeda é neutra no longo prazo], [Estado mínimo; foco na oferta],
  [Keynesiana], [A demanda agregada determina o produto no curto prazo; mercados podem ficar em desequilíbrio], [Política fiscal e monetária contracíclica],
  [Monetarista], [A inflação é um fenômeno monetário], [Regras para a expansão da moeda],
  [Novo-keynesiana], [Rigidez de preços e expectativas racionais; credibilidade importa], [Metas de inflação e juros como instrumento],
  [Estruturalista e heterodoxa (América Latina)], [Inflação inercial e restrições estruturais], [Planos de estabilização, políticas industriais],
)

=== Como surgiu e como evoluiu

A macroeconomia moderna nasceu com *Keynes* (1936), em resposta à Grande Depressão. As *contas nacionais* foram sistematizadas por Simon Kuznets e outros nos anos 1930 e 1940. Nos anos 1970, a estagflação (inflação alta com baixo crescimento) desacreditou parte do consenso keynesiano e fortaleceu o monetarismo e as expectativas racionais. A partir dos anos 1990, difundiu-se o *regime de metas de inflação* (Nova Zelândia, 1990), adotado no Brasil em 1999, após a mudança do regime cambial.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [PIB nominal e real], [Valor da produção a preços correntes e a preços constantes],
  [Deflator do PIB], [Índice que converte PIB nominal em real],
  [PIB per capita], [PIB dividido pela população],
  [PIB potencial e hiato do produto], [Nível sustentável de produção; diferença entre o PIB efetivo e o potencial],
  [Taxa de desocupação], [Pessoas desocupadas na força de trabalho],
  [Inflação, deflação e desinflação], [Alta, queda e desaceleração do nível de preços],
  [Núcleo de inflação], [Medida que exclui itens voláteis],
  [Expectativas de inflação], [Projeções de agentes (Boletim Focus)],
  [Meta de inflação e banda], [Alvo e intervalo de tolerância],
  [Taxa de juros neutra], [Juro real que não estimula nem esfria a economia],
  [Resultado primário e nominal], [Receitas menos despesas, sem e com juros da dívida],
  [Dívida bruta e líquida], [Passivos do governo; sem e com desconto dos ativos],
  [Balanço de pagamentos], [Registro das transações com o exterior],
  [Conta corrente], [Balança comercial, serviços e rendas],
  [Reservas internacionais], [Ativos em moeda estrangeira do banco central],
  [Câmbio nominal e real], [Cotação da moeda; cotação ajustada pela inflação relativa],
  [Termos de troca], [Relação entre preços de exportação e de importação],
  [Multiplicador], [Efeito total de uma variação inicial de gasto ou de moeda],
  [Estagflação], [Inflação alta com estagnação e desemprego],
  [Risco-país], [Prêmio exigido para financiar o país (CDS, EMBI)],
)

== Mecânica Detalhada

=== PIB e contas nacionais

O PIB pode ser calculado por três óticas equivalentes:
- *Ótica da produção (valor adicionado):* soma o valor adicionado de agropecuária, indústria e serviços, mais impostos sobre produtos.
- *Ótica da despesa:* $"PIB" = C + I + G + (X - M)$ (consumo das famílias, investimento, gastos do governo e exportações líquidas).
- *Ótica da renda:* soma salários, lucros, aluguéis e impostos.

O *IBGE* divulga o PIB trimestralmente (taxa em relação ao trimestre anterior, ajustada sazonalmente, e em relação ao mesmo trimestre do ano anterior). O *PIB real* usa preços constantes; a diferença entre a variação nominal e a real é o *deflator*. O *hiato do produto* indica aquecimento (positivo) ou ociosidade (negativo).

=== Mercado de trabalho

A *PNAD Contínua* (IBGE) mede a taxa de desocupação; o *Novo Caged* (Ministério do Trabalho) registra admissões e desligamentos formais. Emprego forte e salários crescendo acima da produtividade podem pressionar a inflação de serviços. A *taxa de participação* e a *informalidade* ajudam a interpretar a taxa de desocupação.

=== Inflação

O *IPCA* (IBGE) é o índice oficial e referência da meta; o *IPCA-15* é uma prévia; o *INPC* acompanha famílias de menor renda; o *IGP-M* (FGV) tem forte peso de preços no atacado e do câmbio; há *núcleos* (por exemplo, exclusão de alimentos e energia, médias aparadas) e a separação entre *preços livres* e *administrados* (energia, combustíveis, planos de saúde). A inflação pode vir de *demanda* (economia aquecida), *custos* (câmbio, commodities, energia) ou *inércia* (indexação). As *expectativas*, medidas pelo Boletim *Focus* (Banco Central), moldam a inflação futura.

=== Política monetária e o regime de metas

O *Conselho Monetário Nacional* define a *meta de inflação* (3,0% ao ano, com intervalo de tolerância de 1,5 ponto percentual para cima e para baixo, isto é, de 1,5% a 4,5%, fixada pela Resolução CMN 5.141/2024; desde janeiro de 2025 a meta é *contínua*, medida pelo IPCA acumulado em 12 meses, e só é considerada descumprida se a inflação ficar fora do intervalo por *seis meses consecutivos*; _conferido em fontes do Banco Central e do governo federal nesta sessão_). O *Copom* (Comitê de Política Monetária) do Banco Central se reúne *oito vezes por ano* e define a *meta para a Selic*. Os principais canais de transmissão são:
- *Canal de juros e crédito:* juros altos encarecem o crédito e desestimulam consumo e investimento.
- *Canal do câmbio:* juros mais altos tendem a valorizar a moeda, reduzindo a inflação de importados.
- *Canal das expectativas:* a credibilidade do banco central ancora as projeções.
- *Canal da riqueza:* juros altos reduzem o preço de ativos e o consumo.
Os efeitos levam *de seis a dezoito meses* para se completar. Instrumentos incluem a meta Selic, as *operações compromissadas* (mercado aberto), o *compulsório* e a *comunicação* (atas, comunicados, projeções).

=== Política fiscal e dívida pública

A *política fiscal* usa receitas (impostos e contribuições), despesas (obrigatórias e discricionárias) e investimentos para estabilizar a economia e prover serviços. Medidas importantes: *resultado primário* (sem juros), *resultado nominal* (com juros) e *dívida bruta e líquida do governo geral* em % do PIB. As regras fiscais brasileiras evoluíram da *Lei de Responsabilidade Fiscal (2000)* para o *teto de gastos (Emenda Constitucional 95/2016)* e o *Novo Arcabouço Fiscal (Lei Complementar 200/2023)*, que combina metas de resultado primário com limites de crescimento da despesa.

=== Setor externo e câmbio

O *balanço de pagamentos* registra a *conta corrente* (balança comercial de bens, serviços e rendas) e a *conta capital e financeira* (investimento direto, investimento em carteira, empréstimos). Um déficit em conta corrente precisa ser financiado com entrada de capital. O Brasil adota *câmbio flutuante*, com *reservas internacionais* e intervenções pontuais. O câmbio responde a diferencial de juros, apetite global por risco, preços de commodities, fluxos de capital e percepção fiscal. O *câmbio real* é o nominal ajustado pelos preços relativos e mede a competitividade.

=== Moeda e crédito

Os agregados monetários (*M1*, *M2*, *M3*, *M4*) classificam a moeda por liquidez. O *multiplicador monetário* explica como os bancos criam moeda ao emprestar parte dos depósitos. O *compulsório* (parcela dos depósitos que os bancos devem manter no BC) limita essa expansão.

=== Ciclos e indicadores

*Antecedentes* (confiança de empresários e consumidores, PMI, concessões de crédito, curva de juros) sinalizam o futuro; *coincidentes* (produção industrial, vendas no varejo, emprego) acompanham o ciclo; *defasados* (desemprego, inflação de serviços) confirmam. A *recessão técnica* ocorre com dois trimestres consecutivos de queda do PIB, e o *Comitê de Datação de Ciclos Econômicos (Codace)*, da FGV, define oficialmente os ciclos brasileiros.

=== Calendário e fontes

#tabela(
  columns: (auto, auto, 1.2fr),
  header: ([Indicador], [Fonte], [Frequência]),
  [PIB], [IBGE], [Trimestral],
  [IPCA e IPCA-15], [IBGE], [Mensal],
  [PNAD Contínua (desemprego)], [IBGE], [Mensal (trimestre móvel)],
  [Novo Caged], [Ministério do Trabalho], [Mensal],
  [Selic e decisões do Copom], [Banco Central], [Oito reuniões por ano],
  [Focus], [Banco Central], [Semanal],
  [Resultado fiscal e dívida], [Tesouro Nacional e Banco Central], [Mensal],
  [Balança comercial], [Ministério do Desenvolvimento, Indústria, Comércio e Serviços], [Mensal],
  [Confiança], [FGV], [Mensal],
)

== Matemática da Macroeconomia

=== Crescimento real, nominal e per capita

O PIB nominal cresce $(1 + g_("nom")) = (1 + g_("real"))(1 + pi_("def"))$, em que $pi_("def")$ é a variação do deflator. Logo $g_("real") = (1 + g_("nom")) / (1 + pi_("def")) - 1$. O crescimento *per capita* é $(1 + g_("real")) / (1 + g_("pop")) - 1$. Com $g_("nom") = 10\%$ e deflator de $6\%$: $g_("real") = 3,77\%$. Com PIB de $2\%$ e população de $0,5\%$: per capita de $1,49\%$.

=== Multiplicador keynesiano

Se o consumo é $C = c Y$ (propensão marginal a consumir $c$) e há gasto autônomo $A$, então $Y = c Y + A$ e $Y = A / (1 - c)$. O *multiplicador* é $k = 1 / (1 - c)$: com $c = 0,8$, $k = 5$; um aumento de R\$ 10 em gasto autônomo eleva a renda em R\$ 50. Com imposto proporcional $t$, $k = 1 / (1 - c(1 - t))$: com $t = 20\%$, $k = 2,78$.

=== Multiplicador monetário

Se os bancos mantêm uma fração $r$ de cada depósito como reserva, um depósito $D$ gera empréstimos que retornam como novos depósitos, formando uma P.G. de razão $(1 - r)$. O total de depósitos é $D / r$. Com $r = 20\%$, o multiplicador é 5; com $r = 25\%$, é 4.

=== Regra de Taylor

A *regra de Taylor* resume como o banco central ajusta o juro nominal $i$:
$ i = r^* + pi + alpha (pi - pi^*) + beta y $
em que $r^*$ é o juro real neutro, $pi$ a inflação, $pi^*$ a meta, $y$ o hiato do produto, e $alpha, beta$ pesos (tipicamente 0,5). Com $r^* = 4,5\%$, $pi = 5,5\%$, meta de 3%, hiato zero: $i = 4,5 + 5,5 + 0,5 (5,5 - 3) = 11,25\%$. Com hiato de $-2\%$: $i = 10,25\%$. Não é uma regra mecânica, mas ajuda a ler o *tom* do banco central.

=== Dinâmica da dívida pública

Seja $b$ a dívida em proporção do PIB, $i$ o juro nominal implícito, $g$ o crescimento do PIB nominal e $p$ o resultado primário (superávit positivo, em % do PIB). Então
$ b_t = b_(t - 1) times (1 + i) / (1 + g) - p_t $
A dívida *explode* se $i > g$ e o primário não compensa. O *primário que estabiliza* a dívida é $p^* = b (i - g) / (1 + g)$. Com $b = 76\%$, $i = 11\%$ e $g = 7\%$ (PIB nominal), $p^* approx 2,84\%$ do PIB. Sem primário, $b$ sobe de 76% para 78,8%, 81,8%, 84,8%, 88,0% e 91,3% em cinco anos.

=== Câmbio real e paridade do poder de compra

O câmbio real é $e_("real") = e times P^* / P$ ($e$ em R\$ por US\$). Se o câmbio nominal fica em R\$ 5,00 e a inflação é de 5% no Brasil e 3% nos EUA, o real passa a $5,00 times 1,03 / 1,05 = 4,90$: houve *valorização real*, que reduz a competitividade dos exportadores. A *paridade do poder de compra* diz que, no longo prazo, o câmbio compensa a diferença de inflação.

== Exemplos Graduados

=== Nível 1 — Lendo PIB e inflação

O PIB nominal cresceu 10% e o deflator 6%: o PIB real cresceu 3,77%. Se a população cresceu 0,5% e o PIB real 2%, a renda per capita cresceu 1,49%. Uma inflação de 5,5% com meta de 3% e banda de 1,5 ponto está *acima do teto* (4,5%): a política monetária tende a ser restritiva.

=== Nível 2 — Multiplicadores e Taylor

Um aumento de R\$ 10 bilhões em investimento público, com $c = 0,8$ e sem imposto, elevaria a renda em R\$ 50 bilhões; com imposto proporcional de 20%, em R\$ 27,8 bilhões. A regra de Taylor, com $r^* = 4,5\%$, inflação de 5,5%, meta de 3% e hiato zero, sugere Selic de 11,25%; com hiato de $-2\%$, 10,25%: a diferença de 1 ponto mostra o peso da ociosidade da economia.

=== Nível 3 — Dívida pública e primário

Um país tem dívida de 76% do PIB, juro nominal de 11% e crescimento nominal de 7%. Sem superávit primário, a dívida chega a 91,3% do PIB em cinco anos; para estabilizá-la seria preciso um superávit primário de 2,84% do PIB. Se o crescimento nominal fosse de 9% (maior crescimento real ou inflação), $p^* = 0,76 times 0,02 / 1,09 = 1,39\%$: o crescimento *ajuda* a dívida, e juros altos *pioram*. Daí a relação direta entre percepção fiscal, juros longos e câmbio.

=== Nível 4 — Do cenário ao ativo

Cenário: o governo anuncia um pacote que *amplia gastos sem fonte de receita*. Efeitos esperados: o mercado eleva o prêmio de risco; os *juros futuros sobem*; o *dólar sobe*; a bolsa cai nos setores sensíveis a juros; títulos *prefixados longos* perdem valor na marcação a mercado; o Banco Central tende a manter a Selic alta por mais tempo. Quem tem *Tesouro Selic* é pouco afetado; quem tem *IPCA+ longo* sofre perda temporária de preço, mas mantém o ganho real contratado se segurar até o vencimento; exportadores se beneficiam do dólar mais alto, importadores sofrem.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [1973 e 1979], [Choques do petróleo geraram estagflação nos países avançados], [Choques de oferta desafiam a política monetária],
  [Brasil, 1994–1999], [Plano Real e âncora cambial; crise cambial de 1999 e adoção do câmbio flutuante e do regime de metas], [Âncora rígida pode ser insustentável sem credibilidade fiscal],
  [Brasil, 2002], [Incerteza eleitoral elevou o risco-país, o dólar chegou perto de R\$ 4 e os juros subiram], [Percepção de risco move câmbio e juros],
  [Mundo, 2008–2009], [Crise financeira global: bancos centrais cortaram juros e injetaram liquidez], [Política monetária não convencional, como compra de ativos],
  [Brasil, 2014–2016], [Recessão profunda, com queda do PIB em 2015 e 2016, perda do grau de investimento e inflação elevada], [Desequilíbrio fiscal e perda de credibilidade custam crescimento],
  [Brasil, 2016], [O teto de gastos (EC 95) mudou a regra fiscal; foi substituído pelo arcabouço fiscal de 2023], [Regras fiscais evoluem; credibilidade vem do cumprimento],
  [Mundo, 2020], [Pandemia: queda forte do PIB, estímulos fiscais e monetários inéditos], [Choques exógenos exigem resposta rápida e deixam herança de dívida],
  [Brasil e mundo, 2021–2022], [Inflação global elevou juros; o IPCA brasileiro passou de 10% em 2021 e a Selic chegou a 13,75% em 2022], [Inflação persistente exige juros altos por tempo prolongado],
  [Brasil, 2024–2025], [Selic subiu novamente até 15% ao ano diante de inflação e expectativas desancoradas], [A comunicação do banco central influencia as expectativas],
)

Os resumos acima descrevem fatos amplamente noticiados; confira séries e datas nas fontes primárias.

== Comparativos e Quando Usar Cada Indicador

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Indicador], [Mede], [Vantagem], [Cuidado]),
  [PIB], [Produção total], [Visão geral da economia], [Defasado; revisado],
  [Produção industrial e vendas no varejo], [Atividade mensal], [Mais frequente que o PIB], [Setorial, volátil],
  [IPCA], [Inflação ao consumidor], [Referência da meta e dos títulos IPCA+], [Cesta média; cada família tem a sua],
  [Núcleos], [Tendência da inflação], [Filtram choques], [Não são oficiais da meta],
  [Focus], [Expectativas do mercado], [Antecipa a política monetária], [Mudam rápido],
  [Resultado primário], [Esforço fiscal], [Mede a gestão corrente], [Exclui juros e fluxos extraordinários],
  [Dívida/PIB], [Solvência], [Trajetória de longo prazo], [Depende do PIB e dos juros],
  [Conta corrente], [Dependência externa], [Financiamento do déficit], [Pode ser financiada por investimento direto],
)

#tabela(
  columns: (1fr, 1.2fr, 1.4fr),
  header: ([Cenário], [Tende a favorecer], [Tende a prejudicar]),
  [Juros subindo], [Pós-fixados, bancos], [Prefixados e IPCA+ longos, ações de crescimento, FIIs],
  [Juros caindo], [Prefixados e IPCA+ longos, ações, FIIs], [Retorno dos pós-fixados],
  [Inflação em alta], [IPCA+, ativos reais], [Prefixados, pós com juro real baixo],
  [Dólar em alta], [Exportadoras, ativos no exterior], [Importadoras, dívidas em dólar sem hedge],
  [Risco fiscal em alta], [Dólar, ativos externos, curtos], [Prefixados longos, bolsa local],
  [Crescimento forte], [Ações cíclicas, crédito], [Renda fixa longa pelo risco de juros],
  [Recessão], [Renda fixa de qualidade, setores defensivos], [Cíclicos, crédito de pior qualidade],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Concluir que "juros altos são sempre ruins": prejudicam crédito e ações, mas favorecem pós-fixados.
2. Prever câmbio ou bolsa de curto prazo com um único indicador.
3. Confundir resultado primário com nominal, ou dívida bruta com líquida.
4. Tratar projeções do Focus como certezas.
5. Ignorar a defasagem da política monetária e esperar efeitos imediatos.
6. Olhar a inflação acumulada de 12 meses sem ver a tendência mensal (inflação em ritmo anualizado).
7. Comparar PIB nominal de países sem corrigir câmbio e preços.

*Casos-limite*
- *Hiato do produto:* é não observável e depende de estimativas; economistas divergem.
- *Meta contínua:* a inflação pode estar fora da banda por poucos meses sem descumprimento formal; o descumprimento é apurado em janelas definidas.
- *Dívida e crescimento:* se $g > i$, a dívida pode cair mesmo com déficit primário. Isso foi frequente em economias avançadas nas últimas décadas, mas é menos comum em países de juro alto, como o Brasil, e pode se reverter depressa.
- *Choques de oferta:* a política monetária tem pouco poder sobre preços de commodities.
- *Câmbio e fluxos de curto prazo:* o dólar pode subir mesmo com juros altos se o risco fiscal ou global pesa mais.
- *Revisões de dados:* o PIB e outras séries são revisados; decisões baseadas em números preliminares podem mudar.

== Exercícios

*Nível 1 — Básico*
1. Escreva o PIB pela ótica da despesa e identifique cada componente.
2. O PIB nominal cresceu 10% e o deflator 6%. Qual o crescimento real?
3. PIB real de 2% e população de 0,5%: qual o crescimento per capita?
4. Qual a diferença entre resultado primário e nominal?
5. O que é recessão técnica?
6. Qual a periodicidade das reuniões do Copom e quem define a meta de inflação?
7. A Selic sobe. O que tende a acontecer com o crédito e com o preço de um prefixado longo?
8. Cite duas fontes oficiais de dados de inflação e de política monetária.

*Nível 2 — Intermediário*
9. Com $c = 0,8$, qual o multiplicador keynesiano? E com imposto proporcional de 20%?
10. Reserva de 25% sobre os depósitos: qual o multiplicador monetário?
11. Regra de Taylor com $r^* = 4,5\%$, inflação de 5,5%, meta de 3%, hiato de $-2\%$ e pesos de 0,5. Qual a Selic sugerida?
12. Câmbio nominal de R\$ 5,00; inflação de 5% no Brasil e 3% nos EUA. Qual o câmbio real e o que ocorreu com a competitividade?
13. Dívida de 76% do PIB, $i = 11\%$ e $g = 7\%$. Qual o primário que estabiliza a dívida?
14. Cenário de queda dos juros: quais ativos tendem a ganhar?
15. Exportações de R\$ 340 e importações de R\$ 260 bilhões. Qual o saldo comercial?
16. Selic de 15% e IPCA esperado de 5%: qual o juro real ex-ante?

*Nível 3 — Avançado*
17. Deduza o multiplicador keynesiano $k = 1 / (1 - c)$.
18. Deduza o primário estabilizador $p^* = b (i - g) / (1 + g)$.
19. Simule a dívida por 3 anos, sem primário, com $b_0 = 76\%$, $i = 11\%$ e $g = 7\%$.
20. Explique por que a diferença $i - g$ é central para a sustentabilidade da dívida.
21. Analise o impacto de uma alta do risco fiscal sobre juros futuros, câmbio e bolsa.
22. Se a inflação em 12 meses é de 5,5% mas o ritmo anualizado dos últimos 3 meses é de 3,5%, o que isso sugere para a política monetária?

== Gabarito Comentado

*Nível 1*
1. $"PIB" = C + I + G + (X - M)$: consumo, investimento, gastos do governo, exportações e importações.
2. $1,10 / 1,06 - 1 = 3,77\%$.
3. $1,02 / 1,005 - 1 = 1,49\%$.
4. O *primário* exclui os juros da dívida; o *nominal* os inclui.
5. Queda do PIB por dois trimestres consecutivos.
6. *Oito vezes por ano*; a meta é definida pelo *Conselho Monetário Nacional*.
7. O crédito fica mais caro e a demanda desacelera; o preço do prefixado longo *cai* (marcação a mercado).
8. IBGE (IPCA) e Banco Central (Selic, Focus, Copom).

*Nível 2*
9. $k = 1 / (1 - 0,8) = 5$; com $t = 20\%$: $1 / (1 - 0,8 times 0,8) = 2,78$.
10. $1 / 0,25 = 4$.
11. $i = 4,5 + 5,5 + 0,5 times 2,5 + 0,5 times (-2) = 10,25\%$.
12. $5,00 times 1,03 / 1,05 = 4,90$; houve *valorização real* do real e perda de competitividade dos exportadores.
13. $p^* = 0,76 times 0,04 / 1,07 approx 2,84\%$ do PIB.
14. Prefixados e IPCA+ longos, ações de crescimento e FIIs tendem a se valorizar; pós-fixados passam a render menos.
15. $340 - 260 = "R\$" 80$ bilhões de superávit.
16. $1,15 / 1,05 - 1 = 9,52\%$.

*Nível 3*
17. $Y = C + A = c Y + A$, logo $Y (1 - c) = A$ e $Y = A / (1 - c)$; a derivada em relação a $A$ é $k = 1 / (1 - c)$.
18. Para estabilizar, $b_t = b_(t-1) = b$. De $b = b (1 + i) / (1 + g) - p$, vem $p = b ((1 + i) / (1 + g) - 1) = b (i - g) / (1 + g)$.
19. $b_1 = 76 times 1,11 / 1,07 = 78,84\%$; $b_2 = 81,79\%$; $b_3 = 84,85\%$.
20. Se $i > g$, a dívida cresce por conta dos juros mesmo sem novo déficit primário e exige superávit para estabilizar; se $i < g$, o crescimento a "dissolve". Por isso o prêmio de risco que eleva $i$ e o baixo crescimento deterioram a dinâmica.
21. Alta do risco fiscal eleva o prêmio exigido: juros futuros sobem (curva mais inclinada), o câmbio se desvaloriza (dólar sobe) e a bolsa cai nos setores mais sensíveis a juros; títulos longos perdem valor na marcação a mercado.
22. O ritmo recente é menor que o acumulado: sinaliza *desaceleração*, o que reduz a pressão para novas altas de juros e pode abrir espaço para cortes, se as expectativas também cederem.


== Como o Banco Central Faz a Selic Valer: Compromissadas, Selic Over e CDI

=== Meta, Selic over e CDI

O *Copom* fixa a *meta da taxa Selic* (oito reuniões por ano). A taxa que de fato se forma no mercado é a *Selic over*: a taxa média ponderada, de um dia, das operações com *títulos públicos federais* (compromissadas) registradas no sistema Selic. O Banco Central conduz a Selic over para a meta com operações no mercado aberto. O *CDI* (taxa média dos depósitos interfinanceiros de um dia) fica muito próximo da Selic over, em geral poucos centésimos de ponto abaixo, e é a referência da maior parte da renda fixa privada.

=== Operações compromissadas: o instrumento principal

Na *operação compromissada*, uma parte vende um título com o *compromisso de recomprá-lo* em data e preço combinados (e a outra o inverso). Quando o BC *vende títulos com compromisso de recompra*, retira liquidez do sistema e eleva a taxa; quando *compra com compromisso de revenda*, injeta liquidez e a reduz. O resultado, para os bancos, é um mercado de curtíssimo prazo com taxa próxima à meta. A existência de um estoque grande de compromissadas do BC tem efeito contábil: elas entram na *dívida bruta do governo geral* (um dos indicadores usados em comparações internacionais). Confira a metodologia vigente do Banco Central.

=== Outros instrumentos

O *depósito compulsório* obriga os bancos a manter parte dos depósitos no BC e altera a capacidade de crédito do sistema. A *assistência financeira de liquidez* (redesconto) empresta aos bancos em situações específicas, mediante garantias. A *comunicação* (ata do Copom, relatórios) também importa: o mercado reprecifica os juros futuros a partir das expectativas, antes de a meta mudar.

=== Um exemplo numérico

Suponha, apenas como ilustração, uma Selic over de 14,65% ao ano. O fator diário em 252 dias úteis é $1,1465^(1/252) - 1 = 0,05427%$. Em 21 dias úteis, o rendimento é de cerca de *1,146%*; em 63 dias úteis (um trimestre), de cerca de *3,477%*. Uma operação compromissada de R\$ 1 bilhão por um dia a essa taxa paga cerca de *R\$ 542.662* de juros. Quando a meta muda, a Selic over e o CDI mudam quase de imediato, e os juros futuros (DI) já embutiam a expectativa. Os números não representam nenhum valor vigente; consulte a série oficial do Banco Central.

== Juro Real, Curva de Phillips, Juro Neutro e Risco-País

=== Juro real ex-ante: a equação de Fisher

O que importa para decisões é o *juro real*, não o nominal. A relação exata é $ (1 + i) = (1 + r)(1 + pi^e) $, em que $i$ é o juro nominal, $r$ o real e $pi^e$ a inflação *esperada*. Com um juro nominal ilustrativo de 14,75% ao ano e inflação esperada de 4,5%, $r = 1,1475/1,045 - 1 = 9,81%$ ao ano; se a expectativa for de 4,0%, o juro real *ex-ante* sobe para $1,1475/1,04 - 1 = 10,34%$. Juros reais altos desestimulam consumo e investimento e atraem capital para a renda fixa; ele é *ex-ante* (calculado com a expectativa) e se diferencia do *ex-post* (calculado com a inflação realizada). Os números são ilustrativos e não correspondem a valores vigentes.

=== Curva de Phillips e expectativas

A *curva de Phillips* relaciona inflação e atividade: quando a economia opera acima do potencial (*hiato do produto positivo*), a inflação tende a subir. Em sua versão com expectativas, $ pi = pi^e + alpha dot "hiato" + "choques" $. Com expectativa de 4,0%, coeficiente $alpha = 0,3$ e hiato de 2%, a inflação seria de $0,04 + 0,3 times 0,02 = 4,6%$. A mensagem prática é que *expectativas ancoradas* na meta reduzem o custo de combater a inflação; por isso o Banco Central acompanha o *boletim Focus* e comunica suas intenções.

=== Juro neutro e a regra de Taylor

O *juro real neutro* ($r^*$) é o que não estimula nem desacelera a economia. Ele não é observável e é estimado por modelos. A *regra de Taylor* dá um parâmetro: $ i = r^* + pi + 0,5(pi - pi^*) + 0,5 dot "hiato" $. Com $r^* = 5%$, inflação de 5,5%, meta de 3,0% e hiato de 1%, a regra sugere $i = 5 + 5,5 + 1,25 + 0,5 = 12,25%$. A regra é uma *referência*, não uma obrigação: dependendo de $r^*$ e da expectativa, a prescrição muda bastante, e os bancos centrais olham muitos outros indicadores.

=== Risco-país

O *risco-país* mede o prêmio exigido para financiar um país em moeda forte, em geral como o *spread* (em pontos-base) entre o rendimento de títulos soberanos em dólar e o do Tesouro americano de prazo equivalente, ou pelo *CDS* soberano. Com um título soberano brasileiro em dólar a 6,9% e o Treasury a 4,4%, o spread é de *250 pontos-base*. Esse prêmio alimenta o *custo de capital* das empresas locais: no CAPM adaptado a países emergentes, soma-se o risco-país ao custo do capital próprio. Subidas do risco-país costumam coincidir com depreciação cambial e juros mais altos. Os valores do exemplo são ilustrativos.

== Formatos da Curva de Juros: Normal, Plana e Invertida

A *curva de juros* mostra a taxa por prazo. Em geral é *ascendente* (taxas longas maiores que as curtas, pelo prêmio de prazo e por expectativas de juros mais altos). Ela fica *plana* quando taxas curtas e longas se igualam e *invertida* quando as curtas superam as longas, o que sinaliza expectativa de queda dos juros (por exemplo, o Banco Central mantém a Selic alta para combater a inflação, mas o mercado espera cortes). A inversão costuma anteceder desacelerações e por isso é acompanhada como indicador, sem ser um prognóstico infalível. Exemplo ilustrativo: com taxa de 2 anos de 14,2% e de 10 anos de 13,1%, o *spread* 10 anos menos 2 anos é de *−110 pontos-base* (curva invertida) e a taxa a termo implícita entre os anos 2 e 10 é de $((1,131^(10)) / (1,142^2))^(1/8) - 1 = 12,83%$ ao ano, abaixo das taxas atuais. Numa curva normal (2 anos a 10,5% e 10 anos a 12,8%), o spread é de *+230 pontos-base* e a taxa a termo para os anos 2 a 10 é de *13,38%*. A taxa a termo é a taxa futura implícita nas taxas de hoje; ela não é uma previsão, mas a taxa que torna indiferente investir no prazo longo ou no curto e reinvestir. Em renda fixa, uma curva invertida favorece prefixados longos se os juros efetivamente caírem; quem prevê juros altos por mais tempo prefere pós-fixados.

== Dinâmica da Dívida Pública, Lei de Okun e Política Monetária Não Convencional

=== A equação da dívida: r menos g

A relação dívida/PIB evolui como $ d_(t+1) = d_t (1 + r) / (1 + g) - "pb" $, em que $r$ é o juro *real* médio da dívida, $g$ o crescimento real do PIB e $"pb"$ o resultado primário (receitas menos despesas, sem juros) em % do PIB (positivo = superávit). Quando $r > g$, a dívida cresce por conta própria, e o governo precisa de superávit primário para estabilizá-la: o superávit que mantém $d$ constante é $"pb"^* = d (r - g) / (1 + g)$. Com $d$ = 75% do PIB, $r$ = 6% e $g$ = 2%, $"pb"^* = 75 times 0,04 / 1,02 = 2,94%$ do PIB. Em 10 anos: sem superávit primário, a dívida sobe a cerca de *110%* do PIB; com superávit de 1%, a *98%*; com 3%, a *74%*. Se o crescimento fosse de 4% (com juro real de 6% e superávit de 1%), a dívida subiria bem menos, dos 75% iniciais para cerca de *80%*. Esse é o motivo de a *taxa de juros*, o *crescimento* e o *esforço fiscal* serem analisados juntos: um juro real alto torna difícil estabilizar a dívida.

=== A lei de Okun

A *lei de Okun* relaciona atividade e desemprego: quando o PIB cresce acima do potencial, a taxa de desemprego tende a cair. Numa versão simples, $ Delta u = -beta (g - g^*) $. Com $beta = 0,5$, crescimento de 4% e potencial de 2%, o desemprego cai $0,5 times 2 = 1$ ponto percentual. O coeficiente varia entre países e épocas; a relação serve como regra empírica, e não como lei exata, e dá o elo entre o ciclo (visto neste capítulo) e a *curva de Phillips* vista acima.

=== Política monetária não convencional

Quando o juro de curto prazo chega perto de zero, os bancos centrais usam instrumentos adicionais: a *flexibilização quantitativa* (compra de títulos em larga escala para reduzir juros longos e injetar liquidez), a *comunicação sobre o juro futuro* (*forward guidance*) e, em casos extremos, juros negativos. Esses instrumentos foram usados após a crise de 2008 e na pandemia. Efeitos colaterais incluem *alta dos preços de ativos*, *desigualdade* e dificuldade de *normalizar* o balanço do banco central. Em economias emergentes com juros reais altos, como o Brasil, o debate é outro: a transmissão do juro ao crédito e o prêmio de risco fiscal.

== Exercícios Complementares: Dívida Pública

1. Com dívida de 60% do PIB, juro real de 5% e crescimento de 2%, qual o superávit primário que estabiliza a dívida? E qual a dívida em 5 anos sem superávit? *Resposta:* $"pb"^* = 60 times 0,03 / 1,02 approx 1,76%$ do PIB; sem superávit, a dívida chega a cerca de *69,4%* do PIB em 5 anos.

== Painel de Indicadores Brasileiros: o que Cada Um Mede

Para acompanhar a economia, é útil saber *quem produz* e *o que mede* cada indicador. A tabela resume os principais; as séries e a metodologia vigente estão nos sites das instituições.

#tabela(
  columns: (auto, auto, 1.6fr),
  header: ([Indicador], [Fonte], [O que mede]),
  [IPCA], [IBGE], [Inflação oficial ao consumidor; base da meta de inflação e de títulos como o Tesouro IPCA+],
  [INPC], [IBGE], [Inflação para famílias de menor renda; usada em reajustes],
  [IGP-M], [FGV], [Índice geral de preços (atacado, consumidor e construção); usado em contratos como aluguéis],
  [INCC], [FGV], [Custo da construção civil],
  [PIM, PMC, PMS], [IBGE], [Produção industrial, vendas do comércio e volume de serviços (atividade mensal)],
  [IBC-Br], [Banco Central], [Prévia mensal de atividade (referência para o PIB)],
  [PNAD Contínua], [IBGE], [Desemprego, renda e informalidade],
  [Caged], [Ministério do Trabalho], [Empregos formais criados e perdidos],
  [Focus], [Banco Central], [Expectativas de mercado para inflação, Selic, PIB e câmbio],
)

=== Preços livres e administrados

O IPCA separa *preços livres* (formados no mercado) e *preços administrados* (energia, combustíveis, planos de saúde, transporte público, definidos ou influenciados por contratos e reguladores). A separação importa para a política monetária: os administrados respondem menos ao juro. Com peso de 75% para livres (alta de 4,0%) e 25% para administrados (alta de 6,0%), o IPCA do período é $0,75 times 4,0 + 0,25 times 6,0 = 4,5%$. Os *núcleos de inflação* excluem itens voláteis para captar a tendência.

=== Como se compõe o IGP-M

O IGP-M é uma média ponderada de três índices: preços ao produtor (*IPA*, peso de cerca de 60%), ao consumidor (*IPC*, cerca de 30%) e da construção (*INCC*, cerca de 10%); confira a metodologia vigente da FGV. Com IPA de 2%, IPC de 4% e INCC de 5%, o IGP-M é $0,6 times 2 + 0,3 times 4 + 0,1 times 5 = 2,9%$. Como o IPA responde a commodities e câmbio, o IGP-M é mais volátil que o IPCA e pode divergir bastante dele, razão pela qual muitos contratos de aluguel passaram a usar o IPCA como indexador.

== Moeda e Crédito: Base Monetária, Multiplicador e Teoria Quantitativa

=== De onde vem a moeda

A *base monetária* é o passivo monetário do banco central: papel-moeda em poder do público e reservas dos bancos no banco central. A maior parte da moeda que circula, porém, é *moeda escritural* (depósitos), criada quando bancos concedem crédito: um empréstimo gera um depósito na conta do tomador. O banco só precisa manter uma fração dos depósitos como reserva, de modo que a oferta de moeda é um *múltiplo* da base: $ M = B times (1 + c) / (c + r) $, em que $c$ é a razão papel-moeda/depósitos (preferência do público por dinheiro vivo) e $r$ a razão de reservas/depósitos (compulsório mais excesso). Com base de R\$ 400 bilhões, $c$ = 10% e $r$ = 25%, o multiplicador é de 1,10/0,35 = *3,14* e os meios de pagamento somam R\$ 1.257 bilhões: depósitos de R\$ 1.143 bilhões, papel-moeda de R\$ 114 bilhões e reservas de R\$ 286 bilhões.

=== A cadeia de depósitos

No caso simples sem vazamento para dinheiro vivo, um depósito de R\$ 100 com reserva de 25% permite emprestar R\$ 75, que viram novo depósito em outro banco, e assim sucessivamente: o total de depósitos gerados tende a $100 / 0,25 = $ R\$ 400. O multiplicador é *menor* na prática, porque parte da moeda vaza para papel-moeda ou fica como excesso de reservas; e é *instável*, porque depende do apetite dos bancos por emprestar e da demanda por crédito. Por isso os bancos centrais modernos controlam a *taxa de juros* (Selic) e deixam a quantidade de moeda se ajustar, em vez de controlar a base diretamente.

=== Agregados monetários e teoria quantitativa

Os *agregados monetários* (M1 a M4, na classificação do Banco Central) agrupam ativos por liquidez, dos mais líquidos (papel-moeda e depósitos à vista) aos menos (títulos e depósitos de prazo); confira as definições vigentes. A *teoria quantitativa da moeda* afirma que $ M V = P Y $, em que $V$ é a velocidade de circulação, $P$ o nível de preços e $Y$ o produto real. Com PIB nominal de R\$ 12.000 bilhões e meios de pagamento de R\$ 1.257 bilhões, a velocidade é de 9,55. Se a moeda crescer 8% e o produto real 2%, com velocidade constante, os preços sobem cerca de 5,9%; se a velocidade cair 3%, a inflação resultante é de 2,7%. A relação é *útil no longo prazo*, mas a velocidade varia (inovações como o Pix e cartões alteram o uso da moeda), de modo que a ligação de curto prazo entre moeda e inflação é *instável*. Os números são ilustrativos.

== Estudo de Caso Resolvido: Lendo uma Decisão do Copom

*Situação.* O IPCA acumulado em 12 meses é de 5,5%, a meta é de 3% (teto da banda de 4,5%), as expectativas do Focus para os próximos 12 meses estão em 4,8% e a Selic está em 15%. O hiato do produto é próximo de zero.

*Passo 1 — Juro real.* O juro real *ex-ante* (usando a expectativa de inflação) é $1,15 / 1,048 - 1 = 9,73\%$ ao ano; o *ex-post* (com a inflação realizada) é $1,15 / 1,055 - 1 = 9,00\%$. Ambos são muito acima de uma taxa neutra estimada em torno de 4,5% a 5%.

*Passo 2 — Regra de Taylor.* Com $r^* = 4,5\%$, $pi = 5,5\%$, meta de 3% e hiato zero: $i = 4,5 + 5,5 + 0,5 times 2,5 = 11,25\%$. A Selic de 15% está *3,75 pontos acima* da regra: a política é *fortemente restritiva*, justificada se as expectativas estiverem desancoradas ou se o mercado de trabalho estiver aquecido; seria excessiva se a inflação estiver convergindo.

*Passo 3 — Leitura do comunicado.* Sinais a procurar: *(i)* menção a expectativas desancoradas ou a "prêmios de risco"; *(ii)* avaliação da atividade e do mercado de trabalho; *(iii)* *guidance* sobre "manutenção por período prolongado" ou "interrupção" do ciclo. Uma decisão de *manter* com tom *duro* tende a elevar os juros longos; um tom *brando*, a reduzi-los.

*Passo 4 — Efeito nos ativos.* Com juro real de ~9,7%, o *pós-fixado* é atrativo; *prefixados e IPCA+ longos* têm retorno alto se mantidos, mas perda de marcação se os juros subirem; ações de crescimento e FIIs sofrem com o desconto alto; bancos tendem a se beneficiar. Se a expectativa for de cortes, a *duração* longa passa a ser favorecida.

*Conclusão.* Ler o Copom é cruzar três coisas: *nível* dos juros (real e em relação à regra), *tendência* da inflação e das expectativas e *comunicação*. Nenhuma delas isolada decide.

== Resumo e Leituras Recomendadas

#checklist[
  - PIB = C + I + G + (X − M); o PIB real desconta a inflação; o hiato do produto mostra aquecimento ou ociosidade.
  - Meta de inflação (3% ± 1,5 p.p.), Copom (8 reuniões) e canais de transmissão explicam a ação do Banco Central, com defasagem de 6 a 18 meses.
  - Dívida/PIB depende de $i - g$ e do primário; $p^* = b (i - g) / (1 + g)$ estabiliza a dívida.
  - Câmbio responde a juros, risco global, commodities e percepção fiscal; o câmbio real mede a competitividade.
  - Cada cenário favorece e prejudica classes de ativos; leia notícias como cadeias de causa e efeito.
]

*Leituras recomendadas*
- MANKIW, N. Gregory. _Macroeconomia_. LTC.
- BLANCHARD, Olivier. _Macroeconomia_. Pearson.
- LOPES, Francisco; VASCONCELLOS, Marco A. _Manual de Macroeconomia_. Atlas.
- GIAMBIAGI, Fabio et al. _Economia Brasileira Contemporânea_. Elsevier.
- Portais: Banco Central (Relatório de Inflação, Focus, atas do Copom), IBGE, Tesouro Nacional, FGV/IBRE.
