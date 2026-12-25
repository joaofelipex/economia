= Renda Fixa Avançada

#objetivos(
  [Precificar títulos com cupom, calcular yield, duration e convexidade e prever variações de preço.],
  [Construir e interpretar curvas de juros: taxas à vista (spot), a termo (forward), inflação implícita e roll-down.],
  [Montar estratégias (bullet, barbell, escada, imunização) e avaliar carrego e reinvestimento.],
  [Analisar crédito privado: rating, spread, covenants, estruturas (debêntures, CRI, CRA, FIDC) e recuperação em default.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Normas, regras de mercado e casos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*; confirme antes de usar.
]

== Contexto e Conceitos

=== O que é renda fixa avançada

O capítulo de Renda Fixa apresentou produtos, tributação e a matemática básica de zero cupom e pós-fixados. Aqui o foco é o *mercado de títulos como um todo*: como o preço de um título com vários fluxos reage a juros, o que a *curva de juros* revela sobre expectativas e prêmios, como carteiras são construídas para capturar *carrego* e proteger passivos, e como se analisa o *risco de crédito* de emissores privados. Esses temas são a base da gestão profissional de renda fixa, de fundos de crédito e de tesourarias de bancos e empresas.

=== Como surgiu e evoluiu

O estudo quantitativo de títulos nasceu com Frederick Macaulay (1938), que definiu a *duration*; Redington (1952) formalizou a *imunização* de passivos de seguradoras; Fisher e Weil (1971) e outros refinaram a teoria; nos anos 1970–1980, a volatilidade dos juros americanos popularizou *duration e convexidade* em Wall Street. No Brasil, a estabilização dos anos 1990 e a criação do *Tesouro Direto* (2002) levaram o investidor a olhar o preço e a curva; a *ANBIMA* publica curvas de referência (ETTJ) e preços indicativos de títulos públicos e privados.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Yield (YTM)], [Taxa interna de retorno de um título mantido até o vencimento],
  [Taxa à vista (spot, zero)], [Taxa de um zero cupom para determinado prazo],
  [Taxa a termo (forward)], [Taxa implícita entre duas datas futuras],
  [ETTJ (estrutura a termo)], [Curva de taxas por prazo],
  [Curva par], [Yields de títulos que pagam cupom igual ao yield (negociam ao par)],
  [Inclinação e curvatura], [Diferença entre taxas longas e curtas; formato intermediário],
  [Duration de Macaulay], [Prazo médio ponderado dos fluxos, em anos],
  [Duration modificada], [Sensibilidade percentual do preço ao yield],
  [DV01 (PV01)], [Variação do preço em reais para 1 ponto-base de yield],
  [Convexidade], [Curvatura da relação preço × yield],
  [Carrego (carry)], [Retorno por manter o título sem mudança na curva],
  [Roll-down], [Ganho por o título se aproximar do vencimento em uma curva inclinada],
  [Risco de reinvestimento], [Risco de reaplicar cupons a taxas menores],
  [Imunização], [Casamento de duration entre ativo e passivo],
  [Spread de crédito], [Prêmio sobre a taxa livre de risco],
  [Rating], [Nota de risco de crédito],
  [Grau de investimento e high yield], [Rating até BBB− versus abaixo disso],
  [Covenant], [Cláusula contratual de proteção ao credor],
  [Subordinação], [Posição de um credor na ordem de pagamento],
  [Recuperação (recovery) e LGD], [Parcela recuperada e perda dado o default],
  [Securitização], [Transformação de recebíveis em títulos negociáveis],
  [Duration de spread], [Sensibilidade do preço à variação do spread de crédito],
)

== Mecânica Detalhada

=== O mercado de títulos: primário, secundário e preços de referência

O *Tesouro Nacional* emite títulos em *leilões* regulares e oferece o *Tesouro Direto*; o mercado secundário de títulos públicos é negociado por bancos, corretoras e fundos, com preços de referência da *ANBIMA* (marcação a mercado). Títulos privados são emitidos em ofertas públicas ou restritas, registrados na B3, e negociam no balcão com liquidez variável. O *preço indicativo* da ANBIMA é a base da marcação a mercado de fundos.

=== Leitura da curva de juros

A curva de juros mostra as taxas para diferentes prazos. No Brasil, usa-se a curva *pré* (DI futuro e prefixados), a curva *real* (títulos IPCA+) e a *inflação implícita* (a diferença entre as duas).

#tabela(
  columns: (auto, 1.3fr, 1.4fr),
  header: ([Formato], [Característica], [Leitura usual]),
  [Normal (ascendente)], [Taxas longas acima das curtas], [Prêmio por prazo; economia em condições normais],
  [Invertida], [Taxas curtas acima das longas], [Juros altos hoje, com expectativa de queda; muitas vezes após aperto monetário],
  [Plana], [Taxas parecidas em todos os prazos], [Transição ou incerteza],
  [Com "barriga"], [Taxas médias acima das curtas e das longas], [Choques de curto e médio prazo, como risco eleitoral ou fiscal],
)

=== Estratégias de carteira

- *Bullet:* concentra vencimentos em um ponto; aposta em um prazo específico.
- *Barbell (halteres):* concentra em prazos curtos e longos; maior convexidade.
- *Ladder (escada):* distribui vencimentos; reduz risco de reinvestimento.
- *Carrego e roll-down:* mantém títulos para capturar juros e valorização por descida na curva.
- *Imunização:* iguala a duration dos ativos à do passivo, protegendo o valor líquido contra variações paralelas dos juros.
- *Hedge de duration:* usa futuros de DI para ajustar a sensibilidade.

=== Dívida corporativa e instrumentos

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Instrumento], [Estrutura], [Ponto de atenção]),
  [Debênture], [Dívida de companhias abertas ou fechadas, com escritura e agente fiduciário], [Covenants, garantias e subordinação],
  [Nota comercial], [Título de dívida que pode ser emitido por sociedades anônimas, limitadas e cooperativas (Lei 14.195/2021)], [Em geral, prazo e liquidez menores],
  [CRI e CRA], [Securitizadora emite títulos lastreados em recebíveis imobiliários ou do agro, com patrimônio separado], [Risco do lastro e do devedor; isentos para PF se emitidos até 2026, 5% a partir de 2027],
  [FIDC], [Fundo que compra direitos creditórios; cotas sênior, mezanino e subordinada], [Subordinação absorve perdas; qualidade da originação],
  [Letra Financeira], [Dívida bancária de longo prazo, com ou sem subordinação], [Sem FGC; ticket elevado],
  [Debêntures incentivadas], [Financiam infraestrutura; isentas de IR para PF], [Risco de projeto; liquidez],
)

=== Rating e avaliação de crédito

As agências (S&P, Moody's, Fitch) usam escalas de AAA a D. A análise do crédito considera os *5 Cs*: *caráter* (histórico e governança), *capacidade* (geração de caixa e cobertura de juros), *capital* (alavancagem), *colateral* (garantias) e *condições* (setor e ciclo). Indicadores usuais: *dívida líquida/EBITDA*, *EBITDA/despesa financeira* (cobertura de juros) e *fluxo de caixa operacional/dívida*.

=== Default e recuperação

Quando o emissor não paga, o credor passa por *negociações* (reestruturação, repactuação) ou por *recuperação judicial* ou *falência* (Lei 11.101/2005). Na falência, a ordem legal prioriza créditos trabalhistas (até um limite), créditos com garantia real, tributários e, em seguida, quirografários e subordinados. *Conferência (texto consolidado da Lei 11.101/2005 publicado pela Câmara dos Deputados, nesta sessão):* o art. 83, com a redação da Lei 14.112/2020, ordena (I) créditos trabalhistas limitados a *150 salários mínimos* por credor e os de acidentes de trabalho; (II) créditos com *garantia real*, até o valor do bem gravado; (III) créditos *tributários*, exceto multas e créditos extraconcursais; (VI) *quirografários*; seguidos de multas e de créditos subordinados. Os antigos incisos de privilégio especial e geral foram revogados. Na recuperação judicial, a suspensão das ações e execuções dura *180 dias* contados do deferimento do processamento, prorrogável uma única vez, em caráter excepcional (art. 6º, § 4º). A *taxa de recuperação* observada em títulos corporativos varia muito por setor e garantias.

=== Normas e infraestrutura

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou fonte (a conferir)]),
  [Debêntures], [Lei 6.404/1976 e regulamentação da CVM],
  [Debêntures incentivadas], [Lei 12.431/2011 e alterações],
  [CRI e CRA], [Lei 9.514/1997 e Lei 11.076/2004; normas da CVM],
  [FIDC], [Anexo da Resolução CVM 175],
  [Recuperação e falência], [Lei 11.101/2005],
  [Preços e curvas de referência], [Metodologias da ANBIMA],
)

== Matemática da Renda Fixa Avançada

=== Preço e yield

Para um título com fluxos $F_t$ e yield $y$: $P = sum F_t / (1 + y)^t$. O *yield* é a raiz dessa equação para um preço observado. Se o cupom for igual ao yield, o título está *ao par*; se o yield for maior que o cupom, há *deságio*.

=== Duration, DV01 e convexidade: deduções

$ D = (sum t F_t / (1 + y)^t) / P #h(2em) D_("mod") = D / (1 + y) #h(2em) "DV01" = D_("mod") times P times 0,0001 $
$ C = (sum t (t + 1) F_t / (1 + y)^(t + 2)) / P #h(2em) Delta P / P approx - D_("mod") Delta y + 1 / 2 C (Delta y)^2 $
Da definição de $P$, $d P / d y = - sum t F_t / (1 + y)^(t + 1) = - D P / (1 + y)$ e $d^2 P / d y^2 = sum t (t + 1) F_t / (1 + y)^(t + 2) = C P$; a expansão de Taylor de segunda ordem dá a aproximação acima. Para um zero cupom, $D$ é o prazo. *Quanto maior o cupom, menor a duration*; *quanto maior o yield, menor a duration*.

=== Taxas spot, forward e bootstrapping

Duas aplicações equivalentes ($z_n$ é a taxa à vista de prazo $n$): $(1 + z_2)^2 = (1 + z_1)(1 + f_(1,2))$, logo a *taxa a termo* entre 1 e 2 anos é
$ f_(1,2) = (1 + z_2)^2 / (1 + z_1) - 1 $
Com $z_1 = 12\%$ e $z_2 = 13\%$: $f_(1,2) = 1,13^2 / 1,12 - 1 = 14,01\%$. Se a curva é ascendente, as taxas a termo estão acima das spot.

*Bootstrapping:* extrair taxas spot de títulos que pagam cupom. Com $z_1 = 12\%$ e um título de 2 anos ao par com cupom de 12,5%: $1.000 = 125 / 1,12 + 1.125 / (1 + z_2)^2$, logo $(1 + z_2)^2 = 1.125 / 888,39 = 1,2663$ e $z_2 = 12,53\%$.

=== Inflação implícita

$ pi_("impl") = (1 + i_("pré")) / (1 + r_("real")) - 1 $
Com prefixado a 13,70% e IPCA+ a 7,50%: $5,77\%$. A diferença para a expectativa de inflação é o *prêmio de risco de inflação* (e de liquidez). Se a expectativa for de 4,5%, o prêmio embutido é de cerca de 1,27 ponto percentual.

=== Carrego e roll-down

O retorno de um título em um horizonte $h$ é: $R = (P_h + "cupons" - P_0) / P_0$. Com a curva inalterada, o título "desce" na curva ao envelhecer: um título de 3 anos que paga cupom de 10% e rende 12% vale R\$ 951,96; um ano depois, é um título de 2 anos que, se a curva dá yield de 11,5% a esse prazo, vale R\$ 974,48. O retorno total é $(974,48 + 100 - 951,96) / 951,96 = 12,87\%$: *12% de carrego mais 0,87 ponto de roll-down*.

=== Imunização

Para um passivo $L$ no instante $T$, escolha ativos com *valor presente igual* e *duration igual a $T$*; quando os juros variam, os efeitos de preço e de reinvestimento se compensam. Exemplo: passivo de R\$ 1.000.000 em 3 anos, yield de 10%. Valor presente: $751.314,80$. Invista metade ($375.657,40$) em um zero de 2 anos e metade em um zero de 4 anos (duration média $0,5 times 2 + 0,5 times 4 = 3$). No ano 3: o zero de 2 anos pagou R\$ 454.545,45 no ano 2, reaplicado por um ano; o de 4 anos vale $550.000 / (1 + y)$. Se $y$ vai a 12%: $509.090,91 + 491.071,43 = 1.000.162$; se $y$ cai a 8%: $490.909,09 + 509.259,26 = 1.000.168$. O objetivo de R\$ 1.000.000 é preservado (com pequeno ganho por convexidade).

=== Spread, perda esperada e preço de crédito

O spread justo cobre a *perda esperada* mais o *prêmio de risco*: $s approx "PD" times "LGD" + "prêmio"$. Com PD anual de 2% e LGD de 55%, a perda esperada é de $1,1\%$ ao ano; um spread de 3% sobre a taxa livre de risco remuneraria também o risco e a iliquidez. A variação de preço com o spread é $Delta P / P approx - D_("spread") Delta s$: duration de spread de 3 anos e alta do spread de 2 pontos geram perda de cerca de 6%.

== Exemplos Graduados

=== Nível 1 — Preço, deságio e variação por yield

Título de 3 anos, cupom de 10% sobre R\$ 1.000, yield de 12%: $P = 100 / 1,12 + 100 / 1,12^2 + 1.100 / 1,12^3 = 951,96$ (deságio de 4,8%). A duration de Macaulay é 2,73 anos; a modificada, 2,44; a convexidade, 8,42. Se o yield subir 1 ponto, o preço cai 2,39% (exato) contra 2,44% (só duration) e 2,39% (com convexidade).

=== Nível 2 — Comparação de títulos

Título de 5 anos, cupom de 8%, yield de 10%: $P = 924,18$; $D = 4,28$; $D_("mod") = 3,89$; $C = 20,10$; DV01 $= 3,89 times 924,18 times 0,0001 = "R\$" 0,36$ por título de face R\$ 1.000. Com alta de 1 ponto, o preço cai 3,79%, mais que os 2,39% do título de 3 anos: *prazo maior implica sensibilidade maior*.

=== Nível 3 — Curva, forward e inflação implícita

Taxas spot: $z_1 = 12\%$ e $z_2 = 13\%$; forward $f_(1,2) = 14,01\%$. Se, em um ano, a taxa de 1 ano estiver *abaixo* de 14,01%, quem comprou o título de 2 anos terá ganhado mais do que quem aplicou em um de 1 ano e reaplicou. Com IPCA+ a 7,5% e pré a 13,70%, a inflação implícita é 5,77%. Se a inflação realizada for de 6,5%, o IPCA+ foi melhor; de 4,5%, o prefixado foi melhor.

=== Nível 4 — Carteira real: imunização e crédito

Uma seguradora com passivo de R\$ 1.000.000 em 3 anos usa a imunização do exemplo acima, aplicando metade em zero de 2 anos e metade em zero de 4 anos; ela tolera movimentos paralelos da curva, mas não torções (inclinação) nem risco de crédito. Já um gestor de crédito compra uma debênture a CDI + 2% (com CDI de 13,65%, o retorno nominal é $1,1365 times 1,02 - 1 = 15,92\%$ ao ano; um CDB de 110% do CDI rende $15,11\%$ bruto): o prêmio de 0,8 ponto compensa a perda esperada de cerca de 1,1% ao ano? *Não*: sem prêmio adicional para liquidez e risco, o investidor perde. Ele precisa de spread acima da perda esperada.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, 1994], [Alta repentina dos juros pelo Fed causou perdas generalizadas em carteiras de títulos (o "massacre dos títulos") e levou o condado de Orange à falência], [Duration e alavancagem em juros em alta destroem valor],
  [Mundo, 1998 — Rússia e LTCM], [Calote russo e fuga para qualidade elevaram spreads e arrastaram fundos alavancados], [Spreads se abrem em crises; liquidez desaparece],
  [Grécia, 2010–2012], [Spreads de dívida soberana dispararam; reestruturação com perdas para detentores privados], [Risco soberano varia com a percepção fiscal],
  [Brasil, 2013 e 2015], [Elevação de juros e piora fiscal causaram perdas de marcação em prefixados e IPCA+ longos], [Quem compra longo precisa suportar a volatilidade],
  [Brasil, 2022], [Alta da Selic e dos juros longos derrubou preços de títulos de duration longa e de fundos de renda fixa], [Duration é o principal fator de risco em renda fixa],
  [Brasil, 2023 — Americanas], [Fraude contábil levou ao pedido de recuperação judicial e às perdas em debêntures e fundos de crédito], [Risco de concentração e de governança em crédito privado],
  [EUA, 2023 — SVB], [Banco com grande carteira de títulos longos sofreu perda de marcação e corrida de depositantes], [Descasamento de duration entre ativos e passivos pode quebrar bancos],
  [Brasil, 2017 e 2020], [Eventos de estresse alargaram spreads de crédito privado temporariamente], [Spreads de crédito têm picos de volatilidade],
)

Os resumos acima são fatos amplamente noticiados; confira dados e datas em fontes primárias antes de citar.

== Comparativos e Quando Usar Cada Estratégia

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Estratégia], [Vantagem], [Risco], [Quando usar]),
  [Bullet], [Aposta direcionada; fluxo previsível], [Risco de reinvestimento e de prazo], [Objetivo com data definida],
  [Barbell], [Convexidade e flexibilidade], [Perde para o bullet se a curva ficar mais inclinada; taxa média em geral menor], [Incerteza sobre a curva],
  [Ladder], [Diversifica reinvestimento], [Retorno médio], [Renda recorrente e simplicidade],
  [Carrego e roll-down], [Retorno com curva estável], [Perdas se a curva sobe], [Curvas inclinadas e estáveis],
  [Imunização], [Protege o passivo], [Rebalanceamento constante; torções da curva], [Seguradoras, previdência e fundos de pensão],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Rating (referência)], [Qualidade], [Spread típico], [Observação]),
  [AAA a AA], [Altíssima], [Baixo], [Poucos emissores; liquidez maior],
  [A], [Alta], [Moderado], [Sensível a ciclos],
  [BBB], [Média, limite de grau de investimento], [Maior], [Rebaixamento pode forçar vendas],
  [BB e abaixo (high yield)], [Especulativa], [Alto], [Risco de default relevante],
  [D], [Default], [-], [Recuperação depende de garantias],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Comparar títulos de prazos e durations muito diferentes só pela taxa.
2. Achar que "segurar até o vencimento" elimina o risco: há risco de reinvestimento, de crédito e de oportunidade.
3. Usar a duration para variações grandes sem a convexidade.
4. Confundir inflação implícita com previsão de inflação.
5. Procurar o maior spread sem considerar rating, garantias e liquidez.
6. Concentrar em poucos emissores de crédito privado.
7. Ignorar covenants e a ordem de pagamento (subordinação).
8. Supor curvas paralelas: na prática, ela se inclina e se curva.

*Casos-limite*
- *Duration negativa ou muito curta:* pós-fixados têm duration próxima de zero em relação a juros, mas carregam risco de crédito.
- *Opções embutidas:* títulos com opção de recompra (call) têm convexidade negativa quando os juros caem.
- *Yield negativo:* matematicamente possível; o preço fica acima do valor de face somado.
- *Marcação a mercado de títulos ilíquidos:* o preço indicativo pode não refletir uma venda real.
- *Cupom reinvestido:* o retorno realizado depende das taxas de reinvestimento.
- *Mudança de rating:* rebaixamentos abaixo de grau de investimento forçam venda de investidores com mandatos restritos.

== Exercícios

*Nível 1 — Básico*
1. Calcule o preço de um título de 3 anos com cupom de 10% sobre R\$ 1.000 e yield de 12%.
2. O que acontece com o preço quando o yield sobe? Por quê?
3. Qual a duration de um zero cupom de 4 anos?
4. Calcule a inflação implícita entre um prefixado de 12% e um IPCA+ de 6%.
5. Qual a taxa forward entre 1 e 2 anos com $z_1 = 12\%$ e $z_2 = 13\%$?
6. O que é um título negociado "ao par"?
7. Defina grau de investimento.
8. Qual a diferença entre duration de Macaulay e modificada?

*Nível 2 — Intermediário*
9. Para o título da questão 1, duration modificada de 2,44: estime a variação do preço para +0,5 ponto de yield.
10. Calcule o DV01 do título da questão 1.
11. Título de 5 anos, cupom de 8% e yield de 10%: preço e duration modificada.
12. Para o título da questão 11, estime a variação de preço para +1 ponto de yield com duration e convexidade (C = 20,10).
13. Título de 3 anos com cupom de 10%: preço com yield de 14% e variação percentual em relação ao preço com yield de 12%.
14. Passivo de R\$ 1.000.000 em 3 anos a 10%: valor presente e divisão em zeros de 2 e 4 anos.
15. Duration de spread de 3 anos e alta do spread de 2 pontos: perda aproximada.
16. Debênture CDI + 2% com CDI de 13,65%: retorno nominal anual.

*Nível 3 — Avançado*
17. Deduza $d P / d y = - D P / (1 + y)$.
18. Faça o bootstrapping de $z_2$ para $z_1 = 12\%$ e um título de 2 anos ao par com cupom de 12,5%.
19. Calcule o retorno total de um título de 3 anos (cupom 10%, yield 12%) mantido por um ano, em uma curva em que a taxa a 2 anos é 11,5%.
20. Com PD de 2% e LGD de 55%, qual a perda esperada anual e o que o spread deve cobrir?
21. Compare as alterações de preço de um título de 3 anos com $+2$ pontos e $-2$ pontos de yield (cupom de 10%, yield de 12%). O que isso mostra?
22. Quando a imunização falha?

== Gabarito Comentado

*Nível 1*
1. $P = 100 / 1,12 + 100 / 1,12^2 + 1.100 / 1,12^3 = "R\$" 951,96$.
2. O preço *cai*, porque os fluxos futuros são descontados a uma taxa maior.
3. *4 anos* (para um zero cupom, a duration é o prazo).
4. $1,12 / 1,06 - 1 = 5,66\%$.
5. $1,13^2 / 1,12 - 1 = 14,01\%$.
6. Preço igual ao valor de face; o cupom é igual ao yield.
7. Rating até *BBB−* (S&P/Fitch) ou *Baa3* (Moody's).
8. A de Macaulay é o prazo médio ponderado (em anos); a modificada é a de Macaulay dividida por $(1 + y)$ e mede a *sensibilidade percentual* do preço.

*Nível 2*
9. $-2,44 times 0,5\% = -1,22\%$ (exato: $-1,21\%$; a convexidade reduz a perda).
10. $2,44 times 951,96 times 0,0001 = "R\$" 0,23$ por ponto-base.
11. $P = 924,18$; $D_("mod") = 3,89$.
12. $-3,89\% + 0,5 times 20,10 times 0,0001 = -3,89\% + 0,10\% = -3,79\%$; exato: $-3,79\%$.
13. $P(14\%) = 907,13$; variação de $-4,71\%$.
14. $1.000.000 / 1,1^3 = "R\$" 751.314,80$; *R\$ 375.657,40* em cada zero.
15. $-3 times 2\% = -6\%$.
16. $1,1365 times 1,02 - 1 = 15,92\%$.

*Nível 3*
17. $P = sum F_t (1 + y)^(-t)$; derivando, $d P / d y = sum -t F_t (1 + y)^(-t - 1) = -(1 / (1 + y)) sum t F_t (1 + y)^(-t) = -D P / (1 + y)$.
18. $z_2 = (1.125 / (1.000 - 125 / 1,12))^(1/2) - 1 = 12,53\%$.
19. Preço após 1 ano (2 anos restantes, yield de 11,5%): $974,48$; retorno $= (974,48 + 100 - 951,96) / 951,96 = 12,87\%$.
20. Perda esperada $= 2\% times 55\% = 1,1\%$ ao ano; o spread deve cobri-la *e* o prêmio de risco e de liquidez.
21. $P(10\%) / P(12\%) - 1 = +5,05\%$ e $P(14\%) / P(12\%) - 1 = -4,71\%$: o ganho com queda de juros é *maior* que a perda com alta de mesma magnitude (efeito da convexidade).
22. Falha com *torções* na curva (movimentos não paralelos), mudança no calendário dos passivos, risco de crédito e quando o rebalanceamento não é feito.


== Preço Unitário dos Títulos Públicos: LTN, NTN-F, NTN-B e LFT

=== Convenção de dias úteis

Os títulos públicos brasileiros são precificados em *dias úteis* (base 252) e o preço é o *PU* (preço unitário). Em um título prefixado sem cupom (LTN, "Tesouro Prefixado"), o valor de face é de R\$ 1.000 e $ "PU" = 1.000 / (1 + i)^("du"/252) $, em que $i$ é a taxa anual e $"du"$ o número de dias úteis até o vencimento. Para uma LTN com 2 anos úteis (504 dias úteis) a *14% ao ano*, $"PU" = 1.000 / 1,14^2 = 769,47$; se a taxa sobe a 15%, o PU cai a *756,14* (queda de 1,7%), e inversamente a taxa implícita de um PU de R\$ 780 é de $(1.000/780)^(252/504) - 1 = 13,23%$.

=== NTN-F: cupons prefixados

A NTN-F ("Tesouro Prefixado com Juros Semestrais") paga cupons semestrais de $1,10^(0,5) - 1 = 4,8809%$ sobre R\$ 1.000, isto é, *R\$ 48,81* a cada seis meses, e o principal no vencimento. Para uma NTN-F de 3 anos com seis cupons, a uma taxa de *13% ao ano* e 126 dias úteis entre cupons, o PU é a soma dos fluxos descontados: *R\$ 930,80*. A *duration de Macaulay* é de cerca de 2,66 anos e a duration modificada, de 2,35; uma alta de 1 ponto percentual na taxa reduz o preço em cerca de 2,35%, de modo aproximado (a convexidade melhora esse resultado para choques maiores).

=== NTN-B: cupom real sobre o VNA

A NTN-B ("Tesouro IPCA+ com Juros Semestrais") paga cupons semestrais equivalentes a 6% ao ano (*2,9563%* por semestre, pois $1,06^(0,5) - 1$) sobre o *VNA*, o valor nominal atualizado pelo IPCA desde a data-base. O preço é $ "PU" = "cotação" times "VNA" $, e a cotação (em % do VNA) vem do desconto dos fluxos reais à *taxa real* negociada. Para uma NTN-B de 3 anos a *IPCA + 7,00%*, a cotação é de cerca de *97,41%*; com um VNA de, por exemplo, R\$ 4.500 (valor ilustrativo, não o VNA vigente), o PU é de *R\$ 4.383,60*. O investidor ganha o *cupom real*, a *correção pelo IPCA* e a variação da taxa real; por isso, ao vender antes do vencimento, o preço depende da taxa real de mercado, e não apenas da inflação.

=== LFT: Selic acumulada e deságio mínimo

A LFT ("Tesouro Selic") tem *VNA* corrigido pela taxa Selic desde 1º/7/2000 (base de R\$ 1.000), e seu preço é $ "PU" = "cotação" times "VNA" $. Como o retorno acompanha a Selic, a cotação oscila muito pouco em torno de 100% do VNA: com um VNA ilustrativo de R\$ 18.000 e cotação de 99,95%, o PU é de *R\$ 17.991*. A pequena diferença vem do *prêmio ou do deságio* exigido pelo mercado sobre a Selic (ágio ou deságio negociado), sem a volatilidade de um título prefixado, o que explica o uso do Tesouro Selic como reserva de liquidez.

=== Resumo prático

Para comparar títulos, compare *taxa* (prefixada ou real), *indexador*, *fluxo de cupons* e *duration*. Quanto maior a duration, maior o impacto do juro de mercado no preço; a LFT tem duration próxima de zero, a LTN e a NTN-F têm duration até o vencimento (ou menor, no caso do cupom) e a NTN-B tem sensibilidade à taxa real. Os valores de VNA aqui são ilustrativos e *não* correspondem a nenhuma data específica; consulte as cotações e o VNA no site do Tesouro Nacional ou da ANBIMA.

== Exercícios Complementares: Preço de Títulos Públicos

1. Qual o PU de uma LTN de R\$ 1.000 com 378 dias úteis até o vencimento e taxa de 13% ao ano? *Resposta:* $1.000 / 1,13^(378/252) approx "R\$" 832,50$.

== Títulos Pensados para Renda Futura: Tesouro RendA+ e Tesouro Educa+

*Nota:* as características destes títulos vêm do meu conhecimento e da página de tarifas da B3 lida nesta sessão (que cita custos diferenciados para ambos); *prazos, forma de pagamento e regras de resgate devem ser conferidos no regulamento do Tesouro Direto*.

=== A ideia

O *Tesouro RendA+* e o *Tesouro Educa+* são títulos indexados ao IPCA com taxa real que, ao final de uma *fase de acumulação*, passam a pagar uma *renda mensal* por um número fixo de meses (a ideia é complementar a aposentadoria ou financiar a educação). Em linhas gerais, o RendA+ paga 240 parcelas mensais (20 anos) e o Educa+ paga 60 parcelas mensais (5 anos), em ambos os casos corrigidas pela inflação.

=== Quanto custa uma renda futura

O preço hoje é o *valor presente* dos pagamentos futuros descontados à *taxa real* do título. Para uma renda de R\$ 1.000 por mês (em valores de hoje) por 240 meses, com taxa real de 6,5% ao ano, o valor presente *no início da fase de renda* é de $1.000 times (1 - (1 + i)^(-240)) / i approx "R\$" 136.116$ (com $i$ a taxa mensal equivalente). Trazendo esse valor a hoje, o custo depende de quantos anos faltam para a renda começar: com *20 anos*, cerca de *R\$ 38.629*; com *30 anos*, cerca de *R\$ 20.579*; com *40 anos*, cerca de *R\$ 10.963*. Quanto mais cedo se compra, menor o capital necessário, pelo efeito dos juros compostos. Para uma renda de 60 meses (Educa+), com os mesmos R\$ 1.000 por mês, o valor presente no início é de cerca de *R\$ 51.337* e, com 10 anos de antecedência, de cerca de *R\$ 27.349*.

=== Riscos e cuidados

Antes do início da renda, o preço do título *oscila* com a taxa de mercado (*risco de marcação a mercado*, com *duration* muito longa): uma alta das taxas reais reduz bastante o valor de venda antecipada. A *duration* alta torna o título sensível a qualquer variação de juros reais, e a renda só fica garantida se o investidor *mantiver o título* até a fase de pagamento. Como a renda é corrigida pela inflação, o risco de inflação sobre a renda fica protegido, mas o investimento não elimina o *risco de crédito soberano* nem o de marcação a mercado. Taxas de custódia e regras de tributação (tabela regressiva) devem ser conferidas. Os valores aqui são ilustrativos, não recomendação.

== Carrego e Rolldown: de Onde Vem o Retorno em uma Curva Inclinada

=== O conceito

Em renda fixa, o retorno de manter um título por um período vem de duas fontes além da variação da curva: o *carrego* (a taxa que o título rende no período) e o *rolldown*, o ganho (ou perda) de marcação a mercado que ocorre porque, com o passar do tempo, o título fica *mais curto* e passa a ser avaliado em outro ponto da curva. Em uma *curva ascendente*, o rolldown é positivo, desde que a curva fique parada.

=== Exemplo

Taxas à vista de 10% (1 ano), 11% (2 anos) e 12% (3 anos). Um título zero cupom de 3 anos custa hoje $1.000 / 1,12^3 =$ R\$ 711,78. Após 1 ano, se a curva *não mudar*, o título tem 2 anos e vale $1.000 / 1,11^2 =$ R\$ 811,62. O retorno do ano é de 14,03%, contra 10% do título de 1 ano: um *excesso de 4,03 pontos percentuais*. Desse excesso, 2 pontos são *carrego* maior (12% contra 10%) e 2,03 pontos são *rolldown* (a taxa do título cai de 12% para 11% ao encurtar, o que valoriza o preço). Se a curva *subir 1 ponto percentual* no período (o título de 2 anos passaria a render 12%), o preço seria R\$ 797,19 e o retorno, de 12,00%: o excesso de retorno sobre o título de 1 ano *cai de 4,03 para 2,00 pontos percentuais*: a abertura da curva consumiu todo o rolldown, e sobrou só o carrego.

=== Como usar

O rolldown é um *prêmio por assumir risco de taxa*, não um ganho garantido: ele só aparece se a curva *ficar quieta*. Gestores comparam *carrego mais rolldown* entre vencimentos e escolhem o ponto da curva de maior retorno por unidade de risco (duration). A comparação deve incluir *custos de transação*, *marcação a mercado* e o *risco de a curva se mover*. Os números são ilustrativos.

== Hedge de uma Carteira de Renda Fixa com Futuros de Juros: o Cálculo do DV01

=== A razão de hedge

Para proteger uma carteira de renda fixa contra a alta dos juros, o gestor usa contratos futuros de juros (como o DI futuro) em posição *comprada em taxa*, equivalente a vender PU, em quantidade que iguale o *DV01* (a variação do valor por 1 ponto-base) da carteira ao dos contratos. Considere uma carteira de R\$ 50 milhões com duration modificada de 3,2. O DV01 é $ "DV01" = D_"mod" times "Valor" times 0,0001 = 3,2 times 50.000.000 times 0,0001 =$ R\$ 16.000 por ponto-base. Se um contrato tem DV01 de R\$ 38 (valor ilustrativo; o DV01 do contrato depende do vértice e do nível das taxas), a quantidade necessária é $ 16.000 / 38 approx 421 $ contratos, comprados em taxa.

=== Resultado de um choque

Se as taxas sobem 100 pontos-base, a carteira perde, aproximadamente, $ 3,2 times 1% times 50 =$ R\$ 1,60 milhões, e a posição comprada em taxa ganha $ 421 times 38 times 100 =$ R\$ 1,60 milhões: o hedge *neutraliza o risco de nível* de taxas. Se, porém, as taxas *caírem*, a carteira ganha e o hedge perde o mesmo valor: o hedge *tira o ganho* junto com o risco.

=== Limites do hedge

O hedge protege contra *movimentos paralelos* da curva; *mudanças de inclinação* (a curva fecha no curto e abre no longo) exigem contratos em *vértices diferentes*. Há também *risco de base* (diferença entre o ativo hedgeado, como um título corporativo, e o futuro, que reflete a taxa de referência), *custo de margem e ajustes diários*, e *convexidade* (o hedge linear erra para choques grandes). Os números são ilustrativos.

== Duration e Convexidade em Ação: Quão Boa é a Aproximação

=== O exemplo

Título de 5 anos, cupom anual de 10% sobre R\$ 1.000, negociado a 12% ao ano: o preço é R\$ 927,90, a duration de Macaulay é de 4,135 anos, a duration modificada é de 3,692 e a convexidade é de 18,48. A variação aproximada do preço para uma mudança $Delta y$ da taxa é $ Delta P / P approx -D_"mod" Delta y + 1/2 C (Delta y)^2 $. A tabela compara a variação *exata* com a aproximação só por duration e com a aproximação com convexidade:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Mudança da taxa], [Variação exata], [Só duration], [Duration e convexidade]),
  [-300 pb], [11,96%], [11,08%], [11,91%],
  [-200 pb], [7,77%], [7,38%], [7,75%],
  [-100 pb], [3,79%], [3,69%], [3,78%],
  [100 pb], [-3,60%], [-3,69%], [-3,60%],
  [200 pb], [-7,03%], [-7,38%], [-7,02%],
  [300 pb], [-10,29%], [-11,08%], [-10,25%],
)

=== O que a tabela mostra

Para variações *pequenas* (100 pb), a aproximação por duration erra pouco; para variações *grandes* (300 pb), a duration *subestima o ganho* quando as taxas caem e *superestima a perda* quando sobem, porque a relação preço-taxa é *convexa*. A correção pela convexidade reduz muito o erro: com 300 pb de queda, a variação exata é de 11,96%, a aproximação por duration dá 11,08% e a com convexidade dá 11,91%. A *convexidade positiva* é desejável: o título ganha mais do que perde para choques iguais, e por isso o mercado paga por ela (rendimento menor). Carteiras comparadas devem considerar *duration e convexidade* juntas. Os números são resultado de fórmulas e ilustrativos.

== Estudo de Caso Resolvido: Escada de Títulos IPCA+

*Situação.* Um investidor de 40 anos tem *R\$ 300.000* e três objetivos de longo prazo: uma meta em 4 anos (entrada de imóvel), outra em 9 anos (educação dos filhos) e outra em 14 anos (aposentadoria antecipada). Ele monta uma *escada* de três zeros cupons IPCA+ (valores em *poder de compra de hoje*, isto é, descontando só a inflação), comprando *R\$ 100.000 de valor presente* em cada vencimento: 4 anos a IPCA + 7,2%; 9 anos a IPCA + 7,4%; 14 anos a IPCA + 7,5%.

*Passo 1 — Quanto cada degrau entrega (em reais de hoje).* $100.000 times 1,072^4 = 132.062$; $100.000 times 1,074^9 = 190.125$; $100.000 times 1,075^(14) = 275.244$. Em termos de poder de compra, o capital aplicado vira R\$ 132 mil, R\$ 190 mil e R\$ 275 mil nas datas das metas, *desde que mantido até o vencimento*.

*Passo 2 — Risco de marcação a mercado.* Se, logo após a compra, as taxas reais de mercado subirem 1 ponto percentual, o preço de cada zero cai: $-3,65\%$ no de 4 anos; $-8,00\%$ no de 9 anos; $-12,16\%$ no de 14 anos. Aplicando essas quedas a R\$ 100.000 em cada degrau, o valor de mercado da carteira passa de R\$ 300.000 para $96.354 + 91.997 + 87.842 = 276.193$, uma queda de *7,9%*. O investidor só *realiza* a perda se vender antes do vencimento.

*Passo 3 — Casamento com as metas.* Como cada vencimento coincide com uma meta, o risco de preço é *irrelevante para quem segura até a data*; o risco relevante passa a ser o de *reinvestimento* (inexistente em zero cupom) e o de *crédito soberano*. Se a meta de 4 anos puder precisar do dinheiro antes (imprevisto), a *reserva de emergência* separada evita vender o título na baixa.

*Passo 4 — Alternativas.* Uma *barbell* (metade em Tesouro Selic, metade em IPCA+ de 14 anos) teria mais convexidade e liquidez, mas descasamento com as metas intermediárias. Um *fundo de IPCA+* ofereceria diversificação, mas com taxa e sem data de vencimento fixa: o investidor perderia o "casamento" com cada meta.

*Conclusão.* A escada converte *risco de preço em certeza de valor na data*, ao custo de ficar preso ao prazo e ao crédito do emissor. A decisão deve considerar liquidez, tributação (alíquota de 15% após 720 dias, sobre o rendimento nominal) e a taxa de custódia.

== Resumo e Leituras Recomendadas

#checklist[
  - Preço = valor presente dos fluxos; yield maior que o cupom gera deságio.
  - Duration modificada mede a sensibilidade; DV01 traduz em reais; a convexidade corrige a curvatura e favorece quem tem mais.
  - Taxas forward saem das spot: $f_(1,2) = (1 + z_2)^2 / (1 + z_1) - 1$; a inflação implícita é $(1 + "pré") / (1 + "real") - 1$.
  - Carrego, roll-down, bullet, barbell, escada e imunização são formas de montar carteiras.
  - Em crédito, spread deve cobrir perda esperada (PD × LGD) e prêmio; analise rating, covenants, garantias e subordinação.
]

*Leituras recomendadas*
- FABOZZI, Frank J. _The Handbook of Fixed Income Securities_. McGraw-Hill.
- TUCKMAN, Bruce; SERRAT, Angel. _Fixed Income Securities_. Wiley.
- MACAULAY, Frederick. _Some Theoretical Problems Suggested by the Movements of Interest Rates_ (1938).
- CHOUDHRY, Moorad. _Bond and Money Markets_. Butterworth-Heinemann.
- Portais: Tesouro Nacional, ANBIMA (curvas e preços indicativos), B3 e CVM.
