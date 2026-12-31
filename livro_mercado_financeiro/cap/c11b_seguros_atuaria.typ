= Seguros, Previdência e Matemática Atuarial

#objetivos(
  [Explicar o princípio do mutualismo, a lei dos grandes números e a precificação de seguros (prêmio puro e comercial).],
  [Calcular valores atuariais simples: probabilidades de morte, anuidades, seguros de vida e prêmios nivelados com uma tábua de mortalidade.],
  [Interpretar indicadores de seguradoras (sinistralidade, índice combinado), provisões técnicas, solvência e resseguro.],
  [Relacionar seguros e previdência ao planejamento financeiro e à regulação (SUSEP, CNSP, PREVIC).],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Normas, tábuas e casos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. A tábua de mortalidade dos exemplos é *fictícia e simplificada*, usada só para ilustrar o método.
]

== Contexto e Conceitos

=== O que é e para que existe

O *seguro* é um contrato pelo qual o segurador, mediante um *prêmio*, assume o risco de um evento incerto e indeniza o segurado se ele ocorrer. Funciona porque, juntando *muitos riscos independentes*, a frequência de sinistros torna-se previsível (lei dos grandes números): cada um paga um valor pequeno e certo para evitar uma perda grande e incerta. Seguros protegem o patrimônio e a renda; a *previdência* e as *rendas vitalícias* tratam do *risco de longevidade* (viver mais do que o patrimônio).

=== Como surgiu

Os seguros marítimos aparecem em cidades-estado italianas e em Londres (_Lloyd's_, 1688); o cálculo atuarial nasce com *Halley* (tábua de mortalidade, 1693), *De Moivre* e *Gompertz* (lei de mortalidade, 1825). No Brasil, a *SUSEP* foi criada em 1966 (Decreto-Lei 73), junto ao *CNSP*; a previdência complementar foi regulada pelas *Leis Complementares 108 e 109 de 2001*.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Segurado, segurador e beneficiário], [Quem transfere o risco; quem o assume; quem recebe a indenização],
  [Apólice, prêmio e importância segurada], [Contrato; preço do seguro; valor máximo coberto],
  [Sinistro e franquia], [Evento coberto; parcela do prejuízo a cargo do segurado],
  [Risco, perigo e dano], [Possibilidade de perda; causa; prejuízo efetivo],
  [Mutualismo], [Os prêmios de muitos pagam os sinistros de poucos],
  [Prêmio puro e comercial], [Valor esperado das indenizações; puro mais despesas e margem],
  [Carregamento], [Acréscimo ao prêmio puro para despesas, comissões, tributos e lucro],
  [Sinistralidade e índice combinado], [Sinistros ÷ prêmios; sinistros mais despesas ÷ prêmios],
  [Provisões técnicas (PPNG, PSL, IBNR)], [Reservas para riscos não expirados, sinistros a liquidar e ocorridos e não avisados],
  [Resseguro, cosseguro e retrocessão], [Seguro do segurador; divisão de um risco entre seguradoras; resseguro do ressegurador],
  [Tábua de mortalidade], [Tabela de sobreviventes e mortos por idade],
  [Anuidade (renda atuarial)], [Série de pagamentos condicionada à sobrevivência],
  [Reserva matemática], [Valor presente das obrigações menos o das contribuições futuras],
  [Capital mínimo requerido e solvência], [Capital que a seguradora deve manter para suportar riscos],
  [Capitalização], [Produto de poupança com sorteios e resgate limitado],
  [Previdência aberta e fechada], [Planos de seguradoras e bancos; fundos de pensão],
)

== Mecânica Detalhada

=== Como funciona uma seguradora

1. *Subscrição:* avalia o risco do cliente e aceita, recusa ou precifica.
2. *Precificação:* estima a frequência e a severidade dos sinistros e acrescenta o carregamento.
3. *Emissão da apólice* e cobrança do prêmio.
4. *Provisionamento:* reserva parte do prêmio para sinistros futuros.
5. *Investimento das reservas:* o resultado financeiro complementa o resultado técnico.
6. *Regulação de sinistros:* apura e paga indenizações.
7. *Resseguro:* transfere riscos grandes ou correlacionados.

=== Ramos de seguro

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Ramo], [O que cobre], [Característica]),
  [Vida e acidentes pessoais], [Morte e invalidez], [Longo prazo; cálculo atuarial],
  [Patrimonial e residencial], [Incêndio, roubo, danos], [Curto prazo; catástrofes],
  [Automóvel], [Colisão, roubo, responsabilidade civil], [Alta frequência; classificação de risco],
  [Saúde], [Despesas médicas (planos regulados pela ANS)], [Inflação médica elevada],
  [Garantia e crédito], [Descumprimento de obrigações], [Risco de crédito],
  [Rural], [Perdas de safra], [Correlação climática],
  [Responsabilidade civil e D&O], [Danos a terceiros; administradores], [Severidade alta],
  [Resseguro], [Riscos de seguradoras], [Mercado global],
)

=== Provisões técnicas e solvência

- *PPNG (provisão de prêmios não ganhos):* parte do prêmio relativa ao período ainda não decorrido.
- *PSL (sinistros a liquidar):* sinistros avisados e ainda não pagos.
- *IBNR (ocorridos e não avisados):* estimativa de sinistros já ocorridos, mas ainda não comunicados.
- *Provisões matemáticas:* obrigações de longo prazo (vida e previdência).
- *Solvência:* a seguradora deve manter *patrimônio líquido ajustado* acima do *capital mínimo requerido*, que cobre riscos de subscrição, crédito, mercado e operacional.

=== Resseguro

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Tipo], [Como funciona], [Uso]),
  [Quota share (proporcional)], [O ressegurador assume uma fração fixa de cada risco e dos prêmios], [Capital e capacidade; carteiras novas],
  [Excedente de responsabilidade], [Assume o que excede um limite por risco], [Riscos grandes e heterogêneos],
  [Excesso de danos (_excess of loss_) e excesso de sinistralidade (_stop loss_)], [O primeiro paga o que passa de um valor por sinistro ou evento; o segundo, o que passa de um total ou índice de sinistralidade no ano], [Proteção contra catástrofes e picos],
)

=== Previdência e rendas

A *previdência aberta* (PGBL e VGBL) e a *fechada* (fundos de pensão) acumulam recursos na fase de contribuição e pagam benefícios na de concessão, que pode ser *renda vitalícia* (risco de longevidade com a seguradora) ou *prazo determinado*. A *tábua de mortalidade* e a *taxa de juros técnica* determinam o valor da renda: quanto maior a longevidade, menor a renda por real acumulado.

=== Regulação e supervisão

*CNSP* edita normas; *SUSEP* autoriza e fiscaliza seguradoras, resseguradoras, corretores e entidades abertas; *ANS* regula planos de saúde; *PREVIC* e o *CNPC* tratam da previdência fechada. Há exigências de *capital*, *governança*, *provisões*, *investimento das reservas* e *transparência* ao consumidor.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Sistema Nacional de Seguros Privados], [Decreto-Lei 73/1966],
  [Contrato de seguro], [Lei 15.040/2024 (marco legal dos seguros, em vigor desde 11/12/2025), que substituiu os arts. 757 a 802 do Código Civil],
  [Previdência complementar], [Leis Complementares 108 e 109/2001],
  [Tributação de previdência], [Lei 11.053/2004],
  [Planos de saúde], [Lei 9.656/1998 e normas da ANS],
  [Resseguro], [Lei Complementar 126/2007],
  [Capital e provisões], [Resoluções do CNSP e circulares da SUSEP],
)

== Matemática Atuarial

=== Prêmio puro e lei dos grandes números

O *prêmio puro* de um seguro é o valor esperado da indenização: $"PP" = p times L$. Com probabilidade de sinistro de 1% e perda de R\$ 100.000: $"PP" = 1.000$. O *prêmio comercial* acrescenta o carregamento $c$ (fração do prêmio comercial): $"PC" = "PP" / (1 - c)$; com $c = 25\%$: $1.000 / 0,75 = 1.333,33$.

A *incerteza relativa* da frequência de sinistros em uma carteira de $n$ apólices independentes cai com $sqrt(n)$: o desvio-padrão relativo é $sqrt((1 - p) / (n p))$. Com $p = 1\%$: $n = 100$ dá cerca de 99,5% (grande incerteza); $n = 10.000$ dá cerca de 9,95%; $n = 1.000.000$, cerca de 1%. *Escala reduz risco por apólice.*

=== Tábua de mortalidade

Seja $l_x$ o número de sobreviventes na idade $x$ e $d_x = l_x - l_(x+1)$ as mortes. A probabilidade de sobreviver de $x$ a $x + t$ é $l_(x+t) / l_x$. Tábua fictícia: $l_(60) = 1.000$, $l_(61) = 990$, $l_(62) = 975$, $l_(63) = 950$, $l_(64) = 910$ (mortes: 10, 15, 25 e 40).

=== Anuidade vitalícia temporária

O valor presente atuarial de R\$ 1 pago ao fim de cada ano de 1 a 4, enquanto o indivíduo (60 anos) estiver vivo, à taxa $i = 6\%$ ($v = 1 / 1,06$) é
$ a_(60:4) = sum_(t=1)^4 (l_(60+t) / l_60) v^t = 0,990 v + 0,975 v^2 + 0,950 v^3 + 0,910 v^4 = 3,3202 $
Para pagamentos no *início* de cada ano (anuidade antecipada, $t = 0$ a $3$): $dot.double(a)_(60:4) = 1 + 0,990 v + 0,975 v^2 + 0,950 v^3 = 3,5993$.

=== Seguro de vida temporário e prêmio nivelado

O valor presente atuarial de R\$ 1 de capital segurado pago ao fim do ano da morte, nos próximos 4 anos:
$ A_(60:4) = sum_(t=0)^3 (d_(60+t) / l_60) v^(t+1) = 0,01 v + 0,015 v^2 + 0,025 v^3 + 0,040 v^4 = 0,07546 $
Para R\$ 500.000 de capital, o *prêmio único* é $500.000 times 0,07546 = 37.729$. O *prêmio anual nivelado*, pago no início de cada ano em que o segurado estiver vivo, é $P = A_(60:4) / dot.double(a)_(60:4) = 0,07546 / 3,5993 = 0,020964$ por real de capital, isto é, *R\$ 10.482 por ano* para R\$ 500.000 de capital.

=== Renda a partir de um capital

Um capital de R\$ 100.000 financia uma renda temporária anual (início de ano, 4 anos, 6%, tábua acima) de $100.000 / 3,5993 = "R\$" 27.784$ por ano. Se não houvesse risco de morte (certeza), a renda seria de $100.000 / (1 + 1 / 1,06 + 1 / 1,06^2 + 1 / 1,06^3) = 100.000 / 3,6730 = 27.226$: a possibilidade de morte (e devolução do saldo ao seguro) permite renda *maior* para os sobreviventes (*mutualização da longevidade*).

=== Indicadores de seguradoras

$ "Sinistralidade" = "Sinistros" / "Prêmios ganhos" #h(2em) "Índice combinado" = "Sinistralidade" + "Despesas" / "Prêmios" $
Com sinistralidade de 60% e despesas de 30%, o índice combinado é de 90% e o resultado técnico é de 10% dos prêmios, mais o resultado financeiro. Acima de 100%, há prejuízo técnico, que só o resultado financeiro pode compensar.

=== Resseguro quota share

Com cessão de 30%: sinistros brutos de R\$ 18 milhões geram recuperação de $0,30 times 18 = 5,4$ milhões e retenção de $12,6$ milhões; os prêmios cedidos também são de 30%. O ressegurador paga uma *comissão de resseguro* pelas despesas de aquisição.

=== Valor da proteção: prêmio e utilidade

Para um agente avesso ao risco com $U = sqrt(W)$, patrimônio de R\$ 900.000 e risco de perder R\$ 800.000 com probabilidade de 1%: valor esperado $= 892.000$; utilidade esperada $= 0,99 times sqrt(900.000) + 0,01 times sqrt(100.000) = 939,20 + 3,16 = 942,36$; equivalente de certeza $= 942,36^2 = 888.040$. O agente aceitaria pagar até $900.000 - 888.040 = 11.960$ de prêmio: acima do prêmio puro de R\$ 8.000, o que explica por que o seguro é atraente mesmo com carregamento.

== Exemplos Graduados

=== Nível 1 — Prêmio puro e comercial

Seguro residencial com probabilidade anual de sinistro de 0,5% e perda média de R\$ 200.000: $"PP" = 1.000$; com carregamento de 25%, $"PC" = 1.333,33$. Se a seguradora tem 10.000 apólices, a receita é de R\$ 13,3 milhões e os sinistros esperados, R\$ 10 milhões.

=== Nível 2 — Índice combinado

Seguradora com prêmios de R\$ 100 milhões, sinistros de R\$ 65 milhões e despesas de R\$ 33 milhões: sinistralidade de 65%, índice combinado de 98%; resultado técnico de R\$ 2 milhões; com resultado financeiro de R\$ 8 milhões (reservas de R\$ 80 milhões a 10%), o resultado total é de R\$ 10 milhões antes de impostos. O *resultado financeiro* sustenta muitos ramos de longa cauda.

=== Nível 3 — Seguro de vida temporário

Segurado de 60 anos, capital de R\$ 500.000, 4 anos, tábua do capítulo, 6%: prêmio único de R\$ 37.729; prêmio nivelado de R\$ 10.482 por ano. Se a mortalidade real for 30% maior que a da tábua, o prêmio *puro* ficaria $30\%$ maior (R\$ 13.627) e a seguradora teria prejuízo técnico se mantiver o prêmio original: daí a importância de *tábuas atualizadas* e de margens de segurança.

=== Nível 4 — Previdência e longevidade

Um participante acumula R\$ 1.000.000 e quer renda vitalícia. Com anuidade vitalícia antecipada de fator $dot.double(a) = 14,5$ (valor ilustrativo para sua idade e taxa técnica), a renda anual é de $1.000.000 / 14,5 = 68.966$ (R\$ 5.747 por mês). Se a expectativa de vida aumenta e o fator sobe para 16, a renda cai para R\$ 62.500 por ano (−9,4%). *Quanto maior a longevidade e menores os juros, menor a renda por real acumulado.*

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Londres, 1688 — Lloyd's], [Café de Edward Lloyd tornou-se ponto de encontro de seguradores marítimos], [Mutualização e especialização],
  [EUA, 2005 — Furacão Katrina], [Perdas seguradas de dezenas de bilhões de dólares], [Catástrofes exigem resseguro e capital],
  [EUA, 2008 — AIG], [A seguradora vendeu proteção de crédito (CDS) em grande escala e foi resgatada pelo governo], [Derivativos de crédito dentro de seguradoras criaram risco sistêmico],
  [Mundo, 2020 — Pandemia], [Sinistros em seguros de viagem, eventos e vida; discussões sobre cobertura de interrupção de negócios], [Cláusulas e exclusões importam],
  [Brasil, 2001 — LCs 108 e 109], [Reestruturação da previdência complementar], [Governança e regras de solvência],
  [Brasil, 2024 — Marco legal dos seguros], [Lei 15.040/2024 modernizou o contrato de seguro], [Regras de contrato mudam; leia a apólice],
  [Mundo, década de 2010 — Juros baixos], [Seguradoras de vida e previdência enfrentaram rendimentos baixos para cumprir garantias], [Descasamento de ativos e passivos de longo prazo],
  [Brasil, 2024 — Enchentes no Rio Grande do Sul], [Perdas seguradas e não seguradas elevadas], [Lacuna de proteção (_protection gap_)],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Usar Cada Produto

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Produto], [Protege contra], [Vantagem], [Limite]),
  [Seguro de vida], [Perda de renda familiar por morte ou invalidez], [Capital imediato aos beneficiários], [Prêmio cresce com a idade; exclusões],
  [Seguro patrimonial], [Perda de imóveis e bens], [Transfere riscos catastróficos], [Franquia e exclusões],
  [Seguro saúde], [Despesas médicas], [Acesso e proteção], [Reajustes elevados],
  [Previdência (PGBL e VGBL)], [Falta de renda na aposentadoria], [Benefício fiscal e sucessão], [Taxas e tributação],
  [Renda vitalícia], [Risco de longevidade], [Renda enquanto viver], [Perda de capital se morrer cedo],
  [Capitalização], [Nenhum risco; é poupança com sorteio], [Disciplina de poupança], [Rentabilidade baixa],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Aspecto], [Seguro de vida temporário], [Seguro de vida inteiro]),
  [Prazo], [Definido (por exemplo, 20 anos)], [Toda a vida],
  [Prêmio], [Mais baixo], [Mais alto, com componente de poupança],
  [Uso típico], [Proteger dependentes por um período], [Sucessão e proteção vitalícia],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Contratar seguro sem ler exclusões, carências e franquias.
2. Subsegurar para economizar: a indenização pode ser proporcional ao valor segurado.
3. Contratar seguro de vida com capital muito abaixo da necessidade da família.
4. Achar que previdência é só investimento e esquecer taxas e tributação.
5. Confundir capitalização com investimento de bom retorno.
6. Não informar corretamente o risco (declaração inexata pode perder cobertura).
7. Comparar apenas o prêmio e ignorar a solidez da seguradora.
8. Deixar de revisar coberturas após mudanças de vida.

*Casos-limite*
- *Má-fé e fraude:* geram perda de direito à indenização.
- *Sinistros de longa cauda (IBNR):* só são conhecidos anos depois.
- *Risco correlacionado:* catástrofes quebram a premissa de independência dos riscos.
- *Reajuste por faixa etária e por sinistralidade:* no seguro saúde, regulado pela ANS.
- *Rentabilidade de planos de renda:* depende da taxa técnica e da tábua.
- *Seguros de crédito e garantia:* têm risco de contraparte e correlação com ciclos.

== Exercícios

*Nível 1 — Básico*
1. Calcule o prêmio puro com probabilidade de 1% e perda de R\$ 100.000, e o prêmio comercial com carregamento de 25%.
2. O que é franquia?
3. O que é IBNR?
4. Defina índice combinado.
5. Diferencie resseguro e cosseguro.
6. O que é uma tábua de mortalidade?
7. Qual a diferença entre previdência aberta e fechada?
8. Cite dois órgãos reguladores de seguros e previdência.

*Nível 2 — Intermediário*
9. Sinistralidade de 60% e despesas de 30%: índice combinado e resultado técnico.
10. Com a tábua do capítulo (60, 61, 62, 63, 64: 1.000; 990; 975; 950; 910) e 6%, calcule $a_(60:4)$ (postecipada).
11. Calcule $A_(60:4)$.
12. Prêmio único e prêmio anual nivelado para R\$ 500.000 de capital.
13. Quota share de 30% com sinistros de R\$ 18 milhões: recuperação e retenção.
14. Desvio-padrão relativo da frequência para $n = 10.000$ e $p = 1\%$.
15. Renda anual de um capital de R\$ 100.000 com $dot.double(a)_(60:4) = 3,5993$.
16. Renda anual de R\$ 1.000.000 com fator vitalício antecipado de 14,5 e de 16.

*Nível 3 — Avançado*
17. Deduza o prêmio nivelado de um seguro temporário.
18. Explique a lei dos grandes números aplicada a seguros e seus limites (risco correlacionado).
19. Seguradora com prêmios de R\$ 100 milhões, sinistros de R\$ 65 milhões e despesas de R\$ 33 milhões, reservas de R\$ 80 milhões a 10%: resultado total.
20. Calcule o efeito de uma mortalidade 30% maior sobre o prêmio puro de R\$ 10.482.
21. Compare seguro de vida temporário e seguro de vida inteiro.
22. Quanto um agente com $U = sqrt(W)$, patrimônio de R\$ 900.000 e risco de perda de R\$ 800.000 (1%) aceitaria pagar? Compare com o prêmio puro.

== Gabarito Comentado

*Nível 1*
1. $"PP" = 0,01 times 100.000 = 1.000$; $"PC" = 1.000 / 0,75 = 1.333,33$.
2. Parcela do prejuízo que fica a cargo do segurado.
3. Sinistros já ocorridos, mas ainda não avisados à seguradora.
4. Sinistralidade somada à razão despesas/prêmios; abaixo de 100%, há lucro técnico.
5. *Resseguro:* a seguradora transfere parte do risco a um ressegurador; *cosseguro:* várias seguradoras dividem o mesmo risco diretamente com o segurado.
6. Tabela que mostra sobreviventes e mortos por idade, base dos cálculos atuariais.
7. *Aberta:* oferecida por seguradoras e bancos a qualquer pessoa; *fechada:* fundos de pensão, para grupos específicos.
8. SUSEP e CNSP (seguros e previdência aberta); PREVIC e CNPC (previdência fechada); ANS (saúde).

*Nível 2*
9. Índice combinado de $90\%$; resultado técnico de 10% dos prêmios.
10. $a_(60:4) = 3,3202$.
11. $A_(60:4) = 0,07546$.
12. Prêmio único de $500.000 times 0,07546 = "R\$" 37.729$; nivelado de $500.000 times 0,020964 = "R\$" 10.482$ por ano.
13. Recuperação de R\$ 5,4 milhões; retenção de R\$ 12,6 milhões.
14. $sqrt(0,99 / (10.000 times 0,01)) = 9,95\%$.
15. $100.000 / 3,5993 = "R\$" 27.784$ por ano.
16. $1.000.000 / 14,5 = 68.966$ por ano (R\$ 5.747 por mês); com 16: R\$ 62.500 por ano (−9,4%).

*Nível 3*
17. O valor presente dos prêmios (anuidade antecipada $P dot.double(a)$) deve igualar o valor presente dos benefícios $A$: $P dot.double(a) = A$, logo $P = A / dot.double(a)$.
18. Com riscos independentes, a frequência relativa converge para $p$ à medida que $n$ cresce; mas se os riscos são correlacionados (catástrofe, pandemia), o desvio relativo não cai com $sqrt(n)$, e o seguro precisa de capital e resseguro.
19. Resultado técnico $= 100 - 65 - 33 = 2$; resultado financeiro $= 8$; total de R\$ 10 milhões.
20. $10.482 times 1,30 = "R\$" 13.627$.
21. O temporário cobre um período, com prêmio menor e sem valor de resgate; o de vida inteira cobre toda a vida, com prêmio maior e componente de poupança, usado em sucessão.
22. Equivalente de certeza de R\$ 888.040; prêmio máximo de R\$ 11.960 (maior que o puro de R\$ 8.000): o agente aceitaria o seguro com carregamento.


== Franquia, Coparticipação e Credibilidade: Preço Justo e Incentivos

=== O efeito da franquia sobre o prêmio puro

A *franquia* (ou dedutível) é o valor do sinistro que fica por conta do segurado; a seguradora paga só o que excede a franquia. Isso reduz o prêmio e atenua o *risco moral* (menos descuido e menos pequenas reclamações). Se a severidade $X$ tem distribuição exponencial de média $m$, o valor esperado pago acima da franquia $d$ é $ E[(X - d)^+] = m dot e^(-d / m) $. Com $m$ = R\$ 10.000, frequência de 0,1 sinistro por ano e franquia de R\$ 2.000, o pagamento esperado por sinistro é $10.000 times e^(-0,2) = "R\$" 8.187$, e o prêmio puro é de $0,1 times 8.187 = "R\$" 818,7$, contra R\$ 1.000 sem franquia: *queda de 18,1%*. Se, além da franquia, houver *coparticipação* de 20% (o segurado paga 20% do que excede a franquia), o prêmio puro cai para $0,8 times 818,7 = "R\$" 654,9$. A escolha ideal para o segurado compara a economia no prêmio com o risco que assume.

=== Credibilidade e bônus por não sinistralidade

Como saber quanto pesa o histórico individual na tarifa? A *credibilidade de Bühlmann* combina a experiência do segurado com a média do grupo: $ P = Z overline(x) + (1 - Z) mu $, com $Z = n / (n + k)$, em que $n$ é o número de anos de observação, $overline(x)$ a média do segurado, $mu$ a média do grupo e $k$ a razão entre a variabilidade dentro e entre os segurados. Com prêmio médio do grupo de R\$ 1.000, sinistros médios do segurado de R\$ 600 por ano, $n = 3$ e $k = 4$, $Z = 0,429$ e o prêmio individual é de $0,429 times 600 + 0,571 times 1.000 = "R\$" 828,6$. Com $n = 6$ anos, $Z = 0,6$ e o prêmio cai para R\$ 760. O mecanismo de *bônus por ausência de sinistros* (e de *malus* após sinistros) aplica a mesma lógica: premia o bom histórico, reduz a seleção adversa e incentiva o cuidado. Os esquemas reais de bônus são definidos pelas regras de cada mercado e seguradora.

=== Reservas e a promessa de longo prazo

Em seguros de vida e previdência, as *provisões matemáticas* representam o valor presente das obrigações futuras menos o valor presente dos prêmios futuros; elas garantem que o dinheiro estará lá quando for devido. Seguros de curta duração têm provisões para *sinistros ocorridos e não avisados (IBNR)* e *prêmios não ganhos*. A regulação exige *capital mínimo* e testes de adequação das provisões (veja o capítulo 25 sobre regulação) para proteger os segurados.

== Previdência: Benefício Definido versus Contribuição Definida

=== Duas promessas diferentes

Em um plano de *benefício definido (BD)*, a entidade promete uma renda futura (por exemplo, 70% do último salário) e carrega o risco de investimento e de longevidade; em um plano de *contribuição definida (CD)*, promete-se apenas o aporte e a renda depende do saldo acumulado, de modo que o participante carrega esses riscos. A transição dos fundos de pensão de BD para CD ao longo das últimas décadas reflete a dificuldade de sustentar promessas fixas diante de juros menores e vida mais longa. O sistema público (RGPS) funciona, em essência, em *repartição*: contribuições de quem trabalha pagam os benefícios de quem se aposentou, o que torna o equilíbrio dependente da *demografia* e do *mercado de trabalho*.

=== Exemplo de benefício definido

Um plano promete renda de R\$ 7.000 por mês (70% de um salário de R\$ 10.000), por 20 anos de aposentadoria. Com retorno real de 4% ao ano, a *reserva necessária* na aposentadoria é de $7.000 times (1 - (1 + i)^(-240)) / i approx "R\$" 1.162.368$ (em que $i$ é a taxa mensal equivalente). Para formá-la em 25 anos, a contribuição mensal necessária é de cerca de *R\$ 2.284* (22,8% do salário). Se os investimentos renderem *3%* reais (e não os 4% supostos), o saldo acumulado chega a R\$ 1.013.081, apenas *87%* do necessário, e o passivo do plano a 3% sobe a *R\$ 1.266.800* (cerca de 9% mais): surge um *déficit atuarial*, que o plano precisa equacionar com aportes adicionais, redução de benefícios ou ambos. Por isso a *taxa de juros atuarial (meta atuarial)* é uma premissa decisiva e regulada.

=== Exemplo de contribuição definida

No plano CD, o participante contribui com R\$ 1.000 por mês por 25 anos. Com retorno real de 4%, o saldo é de cerca de *R\$ 508.848* e a renda de 20 anos é de cerca de *R\$ 3.064 por mês*; com 3%, *R\$ 443.495* e *R\$ 2.451*; com 2%, *R\$ 387.874* e *R\$ 1.959*. A renda cai cerca de 36% entre o retorno de 4% e o de 2%: um ponto percentual de retorno real tem efeito grande ao longo de décadas, e o participante assume esse risco. A educação financeira, a escolha do perfil de investimento e os custos (taxa de administração e de carregamento) são decisivos.

=== Pontos de atenção

Para o participante, as perguntas são: *quem assume o risco*? *Qual a taxa de juros atuarial*? *Qual o custo total*? *Há portabilidade*? Para o sistema, a pressão é demográfica (mais idosos por trabalhador) e de juros. As regras do RGPS e da previdência complementar foram alteradas por reformas recentes; confira as regras vigentes junto aos órgãos competentes (INSS e PREVIC).

== Títulos de Capitalização: Quanto Custa a Chance de Ganhar

=== Como funciona

O *título de capitalização* combina *poupança* e *sorteios*: o cliente paga contribuições (únicas ou mensais) e, ao final do prazo, recebe de volta *uma parcela* do que pagou, atualizada por um índice de remuneração; o restante cobre *sorteios* e *despesas* da empresa. É regulamentado e supervisionado pela *SUSEP*. Exemplo ilustrativo: 12 parcelas mensais de R\$ 100 (total R\$ 1.200) e *resgate de R\$ 900* no final (75% do valor pago), mais a participação em sorteios mensais.

=== O custo implícito

Sem considerar prêmios de sorteios, o investidor paga R\$ 100 por mês durante 12 meses e recebe R\$ 900 no fim. A *taxa de retorno implícita* é negativa, de cerca de *−4,5% ao mês* (aproximadamente −42,6% ao ano, considerando as parcelas pagas no início de cada mês). Para comparar, aplicar os mesmos R\$ 100 por mês em uma aplicação que renda 0,6% ao mês levaria a cerca de *R\$ 1.248* ao final; a diferença para o resgate de R\$ 900 é de *R\$ 348*, o *custo* da chance de ganhar prêmios e das despesas. Para que o título compense, o *valor esperado dos prêmios* deveria ser de cerca de R\$ 348 por título, o que raramente ocorre: a esperança de prêmios é, por construção, menor, já que a empresa também cobre custos e margem. O título é, portanto, um *produto de consumo de sorteio com disciplina de poupança*, e não um investimento.

=== Quando faz sentido e cuidados

Pode servir como *poupança forçada* para quem não tem disciplina, ou em *modalidades com finalidades específicas* (garantia de aluguel, por exemplo), mas comparado com aplicações de baixo risco o custo é alto. Antes de contratar: leia *prazo de carência de resgate*, *percentual de resgate*, *índice de atualização*, *quantidade de sorteios* e *taxas*; verifique o *registro na SUSEP*; e compare o *valor total pago* com o *valor de resgate garantido*. Os números do exemplo são ilustrativos e não representam um produto real.

== Resseguro de Excesso de Danos: Retenção, Limite e Custo

=== A estrutura

No *resseguro de excesso de danos (excess of loss)*, a seguradora *retém* os sinistros até um valor (a *retenção*) e o ressegurador paga o que excede, até um *limite*. Considere uma cobertura de R\$ 4 milhões *em excesso de* R\$ 1 milhão (diz-se "R\$ 4 milhões xs R\$ 1 milhão"), com prêmio de R\$ 0,35 milhão por ano (valor ilustrativo). Para cada sinistro individual:

#tabela(
  columns: (auto, auto, auto),
  header: ([Sinistro], [Pago pelo ressegurador], [Retido pela seguradora]),
  [R\$ 0,6], [R\$ 0,0], [R\$ 0,6],
  [R\$ 1,8], [R\$ 0,8], [R\$ 1,0],
  [R\$ 3,2], [R\$ 2,2], [R\$ 1,0],
  [R\$ 7,5], [R\$ 4,0], [R\$ 3,5],
)

O sinistro de R\$ 7,5 milhões ultrapassa a cobertura total (R\$ 5 milhões): a seguradora fica com R\$ 3,5 milhões, isto é, a retenção de R\$ 1 milhão mais o excedente de R\$ 2,5 milhões acima do limite. A cobertura *limita a variância* dos resultados, mas não elimina o risco acima do limite.

=== Custo e benefício

O prêmio de R\$ 0,35 milhão é o *custo da estabilidade*: a seguradora abre mão de parte do lucro esperado para proteger o capital contra um sinistro raro e grande. Se a perda esperada coberta pelo ressegurador for menor que o prêmio (como é de esperar, já que o ressegurador cobra margem), a seguradora *paga para reduzir risco*. A escolha de retenção e limite equilibra *custo*, *capital exigido* (menos risco, menos capital) e *capacidade de absorver perdas*. Em catástrofes (furacões, enchentes), usam-se estruturas adicionais; o *risco de crédito do ressegurador* e a *concentração em poucos resseguradores* também devem ser monitorados. Os números são ilustrativos.

== Longevidade em Números: a Lei de Gompertz, a Expectativa de Vida e o Preço de uma Renda Vitalícia

*Nota:* esta seção usa uma *tábua teórica* (lei de Gompertz) com parâmetros hipotéticos, para ilustrar a matemática; ela *não* substitui as tábuas oficiais de mortalidade (do IBGE ou de mercado), usadas na precificação real.

=== A lei de Gompertz

Um modelo clássico da mortalidade adulta supõe que a *taxa instantânea de morte* cresce exponencialmente com a idade: $mu(x) = B c^x$. A probabilidade de sobreviver $t$ anos a partir da idade $x_0$ é $ S(x_0, t) = exp(-B c^(x_0) (c^t - 1) / ln c) $. Com $B = 2,5 times 10^(-5)$ e $c = 1,095$, uma pessoa de 65 anos tem as seguintes probabilidades de sobreviver até:

#tabela(
  columns: (auto, auto),
  header: ([Idade], [Probabilidade de sobreviver]),
  [75 anos], [86,2%],
  [85 anos], [59,7%],
  [95 anos], [24,0%],
)

A *expectativa de vida adicional* aos 65 anos nesse modelo é de cerca de 22,2 anos. Para um casal de 65 anos, a probabilidade de *ao menos um* dos dois estar vivo aos 90 é de 66,2%, bem maior que a de cada um isolado (41,9%): é o *risco de longevidade do casal*, que o planejamento deve considerar.

=== Preço de uma renda vitalícia

O valor presente de uma renda anual de R\$ 12.000 (R\$ 1.000 por mês), paga no início de cada ano enquanto a pessoa viver, com taxa real de 4%, é de $sum 12.000 times S(65, t) / (1 + r)^t approx$ R\$ 173.273. Uma renda *certa de 20 anos* tem valor presente de R\$ 169.607: a vitalícia custa 2,2% mais nesse modelo, porque paga por mais tempo para quem sobrevive, mas deixa de pagar para quem morre cedo. A vitalícia *transfere o risco de longevidade* à seguradora (*mutualização*: quem morre cedo financia, em parte, quem vive muito), enquanto a renda certa por prazo fixo pode *acabar antes da pessoa*. Por isso rendas vitalícias complementam planos de previdência; as regras de produtos e a tributação devem ser conferidas.

== Estudo de Caso Resolvido: Catástrofe e Resseguro

*Situação.* Uma seguradora de patrimonial tem *10.000 apólices* com prêmio comercial de *R\$ 1.333,33* (prêmios de R\$ 13,33 milhões; sinistros esperados de R\$ 10 milhões; despesas próprias de 25% dos prêmios). Um evento climático extremo causa *R\$ 18 milhões de sinistros*. Ela tem *quota share de 30%* (com comissão de resseguro de 25% sobre o prêmio cedido) e *stop loss* que cobre a parcela dos sinistros retidos acima de R\$ 12 milhões.

*Passo 1 — Sem resseguro.* Resultado: $13,33 - 18 - 0,25 times 13,33 = -8,0$ milhões (prejuízo de R\$ 8 milhões; *índice combinado de 160%*).

*Passo 2 — Com resseguro.* *Quota share:* o ressegurador paga 30% dos sinistros ($5,4$ milhões), a seguradora retém $12,6$ milhões; cede 30% do prêmio ($4,0$ milhões) e recebe comissão de $0,25 times 4,0 = 1,0$ milhão. *Stop loss:* paga o que exceder R\$ 12 milhões dos sinistros retidos: $12,6 - 12 = 0,6$ milhão; sinistros líquidos finais de R\$ 12,0 milhões. *Resultado:* $13,33 - 4,0 + 1,0 - 12,0 - 3,33 = -5,0$ milhões.

*Passo 3 — Interpretação.* O resseguro *reduz o prejuízo de R\$ 8,0 para R\$ 5,0 milhões*, mas é preciso olhar também o ano normal: se os sinistros fossem os esperados de R\$ 10 milhões, o resultado sem resseguro seria de $13,33 - 10 - 3,33 = 0$, e com quota share, $13,33 - 4,0 + 1,0 - 7,0 - 3,33 = 0$ (não há custo aqui porque a margem é zero e a comissão cobre as despesas; havendo margem, 30% dela iria para o ressegurador). O exemplo omite o prêmio do *stop loss*, que é pago todo ano. A *proteção* vale em eventos extremos, e o *ressegurador* cobra pelo risco assumido no prêmio cedido.

*Passo 4 — Solvência.* Se o patrimônio líquido ajustado é de R\$ 10 milhões, o prejuízo de R\$ 8 milhões sem resseguro consome 80% do capital (risco de insolvência); com resseguro, 50%. A *SUSEP* exige capital mínimo proporcional aos riscos; carteiras concentradas em uma região exigem mais capital ou resseguro. *Diversificar geograficamente* e por ramo reduz a correlação dos sinistros.

*Conclusão.* Seguradoras sobrevivem à *cauda* (eventos raros e graves), não à média; resseguro, capital e diversificação são o tripé da solvência.

== Resumo e Leituras Recomendadas

#checklist[
  - Seguro é mutualismo: prêmio puro = p × L; prêmio comercial = prêmio puro ÷ (1 − carregamento).
  - A lei dos grandes números reduz o risco por apólice com $sqrt(n)$, mas não vale para riscos correlacionados.
  - Tábuas de mortalidade geram anuidades, seguros de vida e prêmios nivelados: $P = A / dot.double(a)$.
  - Índice combinado e resultado financeiro explicam o lucro da seguradora; provisões, capital e resseguro garantem a solvência.
  - Longevidade maior e juros menores reduzem a renda por real acumulado.
]

*Leituras recomendadas*
- BOWERS, Newton et al. _Actuarial Mathematics_. Society of Actuaries.
- GERBER, Hans. _Life Insurance Mathematics_. Springer.
- RODRIGUES, José Angelo. _Gestão de Risco Atuarial_. Saraiva.
- PEREIRA, José; Castro, Maurício. _Matemática Atuarial_.
- Portais: SUSEP, ANS, PREVIC, CNSeg e Instituto Brasileiro de Atuária.
