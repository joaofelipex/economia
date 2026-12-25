= Bancos, Crédito e Meios de Pagamento

#objetivos(
  [Explicar como um banco ganha dinheiro, ler sua demonstração de resultado e seus indicadores de solidez.],
  [Calcular perda esperada, preço do crédito, spread, CET e o custo de compras parceladas.],
  [Descrever Basileia III, liquidez e provisões, e comparar as principais modalidades de crédito e garantias.],
  [Entender cartões, Pix, Open Finance e o papel das fintechs no sistema de pagamentos.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Normas, limites e dados citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Limites de juros, regras de capital e de pagamentos mudam; confirme em bcb.gov.br.
]

== Contexto e Conceitos

=== O que é e para que existe

O *banco* é uma empresa que *capta* recursos (depósitos, letras, empréstimos interbancários), *empresta* a quem precisa e *processa pagamentos*. Ele transforma *prazos* (capta curto, empresta longo), *riscos* (diversifica e assume o risco de crédito) e *escala* (reúne milhões de pequenos depósitos para financiar grandes projetos). Essa transformação gera lucro, mas expõe o banco a *corridas bancárias* e a perdas de crédito, razão pela qual é uma das atividades mais reguladas.

=== Como surgiu e evoluiu

Os bancos modernos descendem dos ourives e cambistas italianos (Banco de São Jorge, Gênova, 1407) e dos bancos de depósito do século XVII. No Brasil, o Banco do Brasil (1808) iniciou o sistema; a *consolidação bancária* dos anos 1990, o *Proer* (1995), a abertura ao capital estrangeiro e a criação do *SPB* (2002) deram a forma atual. Nos anos 2010–2020, surgiram *fintechs* de crédito e pagamentos, o *Pix* (2020), o *Open Finance* (2021) e novas regras de capital, com bancos digitais em competição com os incumbentes.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Funding (captação)], [Fontes de recursos do banco (depósitos, letras, interbancário)],
  [Margem financeira], [Receita de juros menos custo de captação],
  [NIM], [Margem de juros líquida sobre ativos rentáveis],
  [PDD e provisão], [Reserva para perdas com crédito],
  [Inadimplência (NPL)], [Crédito com atraso acima de 90 dias],
  [Índice de cobertura], [Provisões ÷ inadimplência],
  [Spread], [Diferença entre a taxa de empréstimo e a de captação],
  [PD, LGD, EAD], [Probabilidade de default, perda dado o default, exposição no default],
  [Perda esperada e inesperada], [Média da perda; variação adicional coberta por capital],
  [Capital principal, Nível 1, PR], [Componentes de capital regulatório],
  [RWA], [Ativos ponderados pelo risco],
  [LCR e NSFR], [Indicadores de liquidez de curto e de longo prazo],
  [Compulsório], [Depósitos que o banco mantém no Banco Central],
  [Garantia real e fidejussória], [Bem vinculado à dívida; compromisso de terceiro (aval, fiança)],
  [Alienação fiduciária], [Propriedade do bem fica com o credor até a quitação],
  [CET], [Custo Efetivo Total do crédito],
  [MDR e intercâmbio], [Taxa do lojista; tarifa paga ao emissor do cartão],
  [Adquirência e arranjo de pagamento], [Credenciamento de lojistas; bandeira, emissor e regras],
  [Pix e MED], [Pagamento instantâneo e mecanismo especial de devolução],
  [Open Finance], [Compartilhamento de dados e iniciação de pagamentos com consentimento],
  [Fintech, SCD e SEP], [Empresas de tecnologia financeira; sociedades de crédito direto e de empréstimo entre pessoas],
)

== Mecânica Detalhada

=== O balanço e a demonstração de resultado de um banco

No *ativo*, o banco tem caixa e compulsório, títulos e valores mobiliários, operações de crédito e outros ativos; no *passivo*, depósitos à vista e a prazo, letras (LCI, LCA, LF), captações no mercado e dívida subordinada; o *PL* é o capital dos acionistas. A DRE bancária parte da *receita de intermediação financeira*.

#tabela(
  columns: (1.7fr, auto),
  header: ([DRE bancária (exemplo ilustrativo)], [R\$ milhões]),
  [Receitas de intermediação financeira (crédito e títulos)], [200],
  [(−) Despesas de captação], [−100],
  [(=) Margem financeira bruta], [100],
  [(−) Provisão para perdas com crédito (PDD)], [−25],
  [(=) Margem financeira líquida], [75],
  [(+) Receitas de serviços e tarifas], [40],
  [(−) Despesas administrativas, de pessoal e outras], [−55],
  [(=) Resultado antes de impostos], [60],
  [(−) IR e CSLL (aprox. 40%)], [−24],
  [(=) Lucro líquido], [36],
)

Com PL de R\$ 360 milhões, o *ROE* é de 10%. Indicadores relevantes: NIM (margem sobre ativos rentáveis), índice de eficiência (despesas ÷ receitas), inadimplência, cobertura e Basileia.

=== Capital: Basileia III

O capital regulatório deve cobrir *perdas inesperadas* e proteger depositantes. No padrão de Basileia III adotado no Brasil, os mínimos são, em relação ao RWA: *capital principal de 4,5%*, *Nível I de 6%* e *Patrimônio de Referência de 8%*, mais *adicionais*: conservação (2,5%), contracíclico (quando acionado) e adicional para bancos sistêmicos. Assim, o requisito efetivo do PR para a maioria dos bancos é de cerca de *10,5%*.

*Conferência em fonte oficial (nesta sessão):* na versão em inglês da *Resolução CMN 4.958/2021*, publicada pelo Banco Central (tradução não oficial; prevalece o texto em português, e a versão pode não refletir alterações como a Res. CMN 5.207/2025), os arts. 4º a 6º confirmam os mínimos de *8% (PR), 6% (Nível I) e 4,5% (Capital Principal)* sobre o RWA. O art. 8º define o ACP como a soma de conservação, contracíclico e sistêmico (este só para o segmento S1); o ACP de conservação é de *2,5%* do RWA e o contracíclico tem teto de 2,5%. O art. 7º eleva em 4 pontos percentuais os mínimos de cooperativas singulares não filiadas a central, nas condições ali descritas.

=== Liquidez

- *Compulsório:* Parte dos depósitos fica retida no Banco Central.
- *LCR (Liquidity Coverage Ratio):* $"LCR" = "HQLA" / "Saídas líquidas em 30 dias" >= 100\%$; o banco deve ter ativos líquidos de alta qualidade para cobrir 30 dias de estresse.
- *NSFR:* Relação entre o financiamento estável disponível e o necessário, para reduzir o descasamento de prazos.
- *Linhas de liquidez do Banco Central:* Instrumentos de socorro em situações de estresse, com custo e condições.

=== Risco de crédito e provisões

Cada empréstimo tem *perda esperada* $"EL" = "PD" times "LGD" times "EAD"$. As normas contábeis modernas exigem provisões com base em *perdas esperadas* (modelo de estágios: operações sem aumento de risco, com aumento relevante e inadimplentes). O banco classifica a carteira, constitui provisões e *baixa para prejuízo* operações irrecuperáveis. A *Resolução CMN 4.966* trouxe os critérios de contabilidade para instrumentos financeiros alinhados ao padrão internacional (IFRS 9).

=== Modalidades de crédito

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Modalidade], [Características], [Pontos de atenção]),
  [Crédito pessoal], [Sem garantia; taxas altas], [Juros elevados; endividamento],
  [Consignado], [Desconto em folha ou benefício (INSS, servidor, privado); risco baixo], [Taxas menores; limite de comprometimento da renda],
  [Financiamento de veículos], [Alienação fiduciária do veículo], [Perda do bem em caso de atraso; seguro e tarifas],
  [Financiamento imobiliário], [Alienação fiduciária do imóvel; prazos longos], [SAC ou Price; indexadores; seguros],
  [Capital de giro], [Empresas; curto prazo, com ou sem garantia], [Covenants; custo vs. margem do negócio],
  [Desconto de duplicatas e recebíveis], [Antecipação de vendas a prazo], [Desconto comercial cobra mais que o racional],
  [Cheque especial], [Limite pré-aprovado na conta], [Juros limitados pelo CMN; evite o uso contínuo],
  [Cartão: rotativo e parcelado], [Crédito automático após o vencimento da fatura], [Uma das taxas mais altas; limite legal de 100% do valor original da dívida],
  [Comércio exterior (ACC/ACE)], [Adiantamentos sobre contratos de câmbio de exportação], [Risco cambial e prazos],
  [Microcrédito], [Crédito produtivo orientado a pequenos empreendedores], [Menores valores e taxas regulamentadas],
)

=== Precificação do crédito

A taxa mínima de um empréstimo cobre *custo de captação*, *perda esperada*, *custos operacionais*, *tributos* e *margem de lucro*. Com captação de 10%, perda esperada de 2,4% ($4\% times 60\%$), custos operacionais de 2%, tributos de 2% e margem de 2%, a taxa anual mínima é de cerca de 18,4%. *Garantias reais* (alienação fiduciária, hipoteca) reduzem a LGD e, portanto, a taxa; *garantias fidejussórias* (aval, fiança) acrescentam um devedor secundário.

=== Cartões e adquirência

Em uma compra com cartão, o *emissor* (que concede o crédito ao portador), a *bandeira* (arranjo), a *credenciadora* (adquirente que atende o lojista) e o *lojista* dividem a receita: o lojista paga o *MDR* (taxa de desconto), do qual parte é *tarifa de intercâmbio* ao emissor. O lojista recebe em prazos (por exemplo, 30 dias no crédito) ou antecipa recebíveis, com custo de desconto. O *rotativo* é o crédito automático da fatura não paga integralmente; o *parcelado sem juros* embute o custo no preço.

=== Sistema de pagamentos

- *Pix:* instantâneo, 24 horas por dia, gratuito para pessoas físicas, com o *MED* para tratar fraudes.
- *TED, boleto e cartões:* a TED é a transferência entre bancos; o DOC foi descontinuado em 2024.
- *Open Finance:* o cliente autoriza o compartilhamento de dados e a *iniciação de pagamentos*, permitindo comparar ofertas e migrar de instituição.
- *Fintechs:* *instituições de pagamento* (contas de pagamento e cartões pré-pagos, sem FGC), *SCD* (empréstimo com recursos próprios) e *SEP* (conecta credores e devedores).

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Capital e liquidez dos bancos], [Resoluções do CMN e do Banco Central alinhadas a Basileia III],
  [Provisões e contabilidade], [Resolução CMN 4.966/2021],
  [Rotativo do cartão], [Lei 14.690/2023],
  [Cheque especial (teto de juros)], [Resoluções do CMN],
  [Arranjos e instituições de pagamento], [Lei 12.865/2013],
  [Pix], [Regulamento do Banco Central],
  [Open Finance], [Normas do Banco Central],
  [Alienação fiduciária de imóvel], [Lei 9.514/1997],
  [Consignado], [Leis específicas e normas do INSS e do CMN],
)

== Matemática do Crédito e dos Bancos

=== Perda esperada e preço do crédito

$ "EL" = "PD" times "LGD" times "EAD" #h(2em) "Spread mínimo" approx "EL" + "custos" + "tributos" + "margem" $
Para uma carteira de $N$ créditos independentes, a perda *esperada* é $N times "EL"$, mas a perda *inesperada* (desvio-padrão) cresce com $sqrt(N)$ se os créditos são independentes: a diversificação reduz o risco *por real emprestado*.

=== Alavancagem e capital

$ L = "Ativo" / "PL" #h(2em) "Basileia" = "PR" / "RWA" #h(2em) "Perda máxima suportável" approx 1 / L $
Com PL de 8% do ativo ($L = 12,5$), uma perda de 8% do ativo elimina o capital. Com PR de R\$ 12.500 e RWA de R\$ 100.000: $12,5\%$; com capital principal de R\$ 9.000 e Nível I de R\$ 10.500: $9,0\%$ e $10,5\%$.

=== Custo do parcelado "sem juros"

Se o preço à vista é $V$ e o parcelado é $n$ parcelas de $P$ (sem juros, $n P$ igual ao preço cheio), o desconto à vista $d$ implica uma taxa implícita $i$ tal que $V (1 - d) = P (1 - (1 + i)^(-n)) / i$. Para um produto de R\$ 1.000 à vista com desconto de 10% (R\$ 900) ou 10 parcelas de R\$ 100: $i = 1,96\%$ ao mês ($26,3\%$ ao ano). Com desconto de 5% (R\$ 950): $0,94\%$ ao mês ($11,9\%$ ao ano).

=== Taxas do cartão e do cheque especial

Taxa anual equivalente a $i_m$: $(1 + i_m)^(12) - 1$. Com 14% ao mês, o rotativo equivale a *381,8% ao ano*; com 8% ao mês (teto do cheque especial), a *151,8%*. O limite legal de 100% do valor original da dívida do rotativo existe porque, sem ele, esses juros fariam a dívida crescer de modo explosivo.

=== NIM e eficiência

$ "NIM" = ("Receita de juros" - "Despesa de juros") / "Ativos rentáveis" #h(2em) "Eficiência" = "Despesas operacionais" / "Receitas" $
Com receita de juros de R\$ 150 e despesa de juros de R\$ 90 sobre ativos rentáveis de R\$ 1.000, $"NIM" = 6\%$.

== Exemplos Graduados

=== Nível 1 — Spread e perda esperada

Captação a 10% e empréstimo a 20%: spread de 10 pontos, que remunera inadimplência, impostos, custos e margem. Com PD de 4%, LGD de 60% e EAD de R\$ 100.000, $"EL" = 0,04 times 0,60 times 100.000 = "R\$" 2.400$ ao ano.

=== Nível 2 — Lendo uma DRE bancária

Pela DRE ilustrativa: margem financeira bruta de R\$ 100 milhões; PDD de R\$ 25 milhões consome 25%; receitas de serviços de R\$ 40 milhões cobrem 73% das despesas de R\$ 55 milhões; lucro líquido de R\$ 36 milhões e ROE de 10%. O índice de eficiência (despesas ÷ receitas totais, medidas *antes* da PDD) é $55 / (100 + 40) = 39,3\%$; quanto menor, melhor. Se a PDD dobrasse para R\$ 50 milhões, o resultado antes de impostos cairia de R\$ 60 para R\$ 35 milhões (queda de 42%): *o risco de crédito é a principal fonte de volatilidade do lucro*.

=== Nível 3 — Parcelado, rotativo e CET

Um produto custa R\$ 1.000 à vista ou 10 parcelas de R\$ 100. Se o lojista oferece 10% de desconto à vista, o parcelamento "sem juros" custa 1,96% ao mês. Se o cliente paga R\$ 600 de uma fatura de R\$ 1.000 e rola o resto a 14% ao mês, o saldo cresce: $400 times 1,14 = 456$ no mês seguinte (e *381,8% ao ano* se nada for pago). Num empréstimo de R\$ 10.000 em 12 parcelas de R\$ 950, a taxa é de 2,08% ao mês; se R\$ 300 de tarifas e IOF são descontados na liberação, o CET é de 2,58% ao mês, *35,7% ao ano*.

=== Nível 4 — Capital e risco de um banco

Banco com ativo de R\$ 1.000 (RWA de R\$ 800), PL de R\$ 80 e PR de R\$ 100. Basileia $= 100 / 800 = 12,5\%$; alavancagem de $12,5$ vezes. Uma perda de crédito de R\$ 30 reduz o PR para R\$ 70 e o índice para $8,75\%$, ainda acima de 8%, mas *abaixo dos 10,5% com adicionais*, o que restringe pagamento de dividendos. Se a carteira tivesse garantia real que reduzisse a LGD de 60% para 30%, a mesma PD geraria metade da perda esperada.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Brasil, 1995 — Proer], [Reestruturação do sistema para evitar uma crise sistêmica após a estabilização], [Estabilidade tem custo fiscal e traz risco moral],
  [Brasil, 2004 — Banco Santos], [Intervenção do Banco Central em novembro de 2004, seguida de liquidação extrajudicial e falência em 2005; investidores em CDBs e debêntures subordinadas foram afetados], [Retornos muito acima do mercado exigem cautela],
  [Brasil, 2010 — PanAmericano], [Fraude contábil; FGC emprestou recursos, e o banco foi vendido], [Governança e auditoria são cruciais],
  [Mundo, 2008 — Lehman], [Quebra de banco de investimento paralisou o interbancário], [Capital e liquidez insuficientes geram risco sistêmico],
  [EUA, 2023 — SVB], [Perda de marcação em títulos longos e corrida de depositantes concentrados], [Duration e concentração de funding],
  [Suíça, 2023 — Credit Suisse], [Perda de confiança levou à aquisição pelo UBS, com baixa de títulos AT1], [Confiança é o ativo central de um banco],
  [Brasil, 2020 — Pix], [Pagamentos instantâneos reduziram custos e a dependência de tarifas], [Regulação pode induzir concorrência],
  [Brasil, 2023 — Rotativo], [Lei limitou juros e encargos do rotativo a 100% do valor original], [Taxas de cartão geraram endividamento persistente],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Usar Cada Modalidade

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Modalidade], [Custo relativo], [Garantia], [Quando usar]),
  [Consignado], [Baixo], [Desconto em folha], [Substituir dívida cara; necessidade planejada],
  [Financiamento com alienação fiduciária], [Médio], [Bem financiado], [Compra de veículo ou imóvel com planejamento],
  [Crédito pessoal], [Alto], [Nenhuma], [Emergência sem alternativa; renegocie depois],
  [Cheque especial], [Muito alto], [Nenhuma], [Uso eventual por poucos dias],
  [Cartão rotativo], [Extremo], [Nenhuma], [Evitar; pague a fatura inteira],
  [Desconto de recebíveis], [Médio], [Os próprios recebíveis], [Capital de giro de empresas],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Instituição], [Capta depósitos], [Concede crédito], [FGC]),
  [Banco], [Sim], [Sim], [Sim, nos produtos elegíveis],
  [Cooperativa], [Sim (associados)], [Sim], [FGCoop],
  [SCD e SEP], [Não], [Sim, com capital próprio ou de investidores], [Não],
  [Instituição de pagamento], [Não (conta de pagamento)], [Não], [Não],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Escolher o crédito pela parcela e não pelo CET e pelo total pago.
2. Pagar o mínimo da fatura e deixar o resto no rotativo.
3. Usar o cheque especial como renda.
4. Aceitar "parcelado sem juros" sem comparar com o preço à vista.
5. Dar um aval sem entender que se responde pela dívida inteira.
6. Comparar bancos pelo lucro, e não pela qualidade da carteira e pelo capital.
7. Achar que contas digitais têm sempre a cobertura do FGC.
8. Ignorar seguros e tarifas embutidos no financiamento.

*Casos-limite*
- *Portabilidade de crédito:* permite migrar a dívida para outra instituição com taxa menor, sem custo ao cliente, em regra.
- *Amortização antecipada:* dá direito a redução proporcional de juros; confira o contrato.
- *Pagamento de parcelas em atraso:* incide multa, juros de mora e correção; negativação em cadastros pode ocorrer.
- *Alienação fiduciária:* a retomada do bem pode ser extrajudicial após a mora e o procedimento legal.
- *Pix e fraude:* o MED trata casos de fraude, mas a recuperação depende de rapidez e das regras.
- *Crédito consignado:* margem consignável limitada; descontos indevidos devem ser contestados.
- *Superendividamento:* a Lei 14.181/2021 criou regras de renegociação para consumidores.

== Exercícios

*Nível 1 — Básico*
1. Captação a 10% e empréstimo a 20%: qual o spread?
2. Calcule a perda esperada com PD de 4%, LGD de 60% e EAD de R\$ 100.000.
3. Qual a taxa anual equivalente a 14% ao mês?
4. O que é alienação fiduciária?
5. Qual a diferença entre garantia real e fidejussória?
6. O que são MDR e tarifa de intercâmbio?
7. Cite duas características do Pix.
8. O que significa NIM?

*Nível 2 — Intermediário*
9. Com receita de juros de R\$ 150, despesa de juros de R\$ 90 e ativos rentáveis de R\$ 1.000, qual o NIM?
10. Calcule o ROE e o índice de eficiência da DRE bancária do capítulo.
11. PR de R\$ 12.500 e RWA de R\$ 100.000: qual o Basileia? Está acima dos 10,5% efetivos?
12. LCR com HQLA de R\$ 120 e saídas líquidas de R\$ 100.
13. Taxa mínima de um empréstimo: captação 10%, perda esperada 2,4%, opex 2%, tributos 2%, margem 2%.
14. Produto de R\$ 1.000 à vista ou 10 × R\$ 100; com desconto de 10% à vista, qual a taxa implícita do parcelamento?
15. Empréstimo de R\$ 10.000 em 12 × R\$ 950: taxa mensal. Com R\$ 300 de encargos descontados na liberação, o CET.
16. Fatura de R\$ 1.000: pagou R\$ 600 e rolou R\$ 400 a 14% ao mês. Qual o saldo no mês seguinte?

*Nível 3 — Avançado*
17. Se a PDD do banco da DRE dobrar, qual a queda no resultado antes de impostos?
18. Um banco com alavancagem de 12,5 vezes: que perda percentual do ativo zera o PL?
19. Reduzir a LGD de 60% para 30% com garantia real: efeito sobre a perda esperada e a taxa.
20. Discuta por que a diversificação reduz o risco por real emprestado em uma carteira.
21. Compare o custo de um financiamento Price e SAC de R\$ 100.000 em 36 meses a 1,5% ao mês.
22. Uma fintech oferece 105% do CDI em "conta digital". Que perguntas fazer sobre o FGC e a autorização?

== Gabarito Comentado

*Nível 1*
1. $20\% - 10\% = 10$ pontos percentuais.
2. $0,04 times 0,60 times 100.000 = "R\$" 2.400$.
3. $1,14^(12) - 1 = 381,8\%$ ao ano.
4. O bem financiado fica em *propriedade do credor* até a quitação, e pode ser retomado em caso de mora.
5. *Real:* um bem vinculado à dívida; *fidejussória:* promessa de pagamento de terceiro (aval ou fiança).
6. *MDR:* taxa paga pelo lojista; *intercâmbio:* parte dela repassada ao emissor do cartão.
7. Instantâneo, 24 horas por dia, gratuito para pessoa física, com MED.
8. *Net Interest Margin*: margem de juros líquida sobre ativos rentáveis.

*Nível 2*
9. $(150 - 90) / 1.000 = 6\%$.
10. ROE $= 36 / 360 = 10\%$; eficiência $= 55 / (100 + 40) = 39,3\%$ (receitas antes da PDD).
11. $12.500 / 100.000 = 12,5\%$, *acima* de 10,5%.
12. $120 / 100 = 120\%$ (acima do mínimo de 100%).
13. $10 + 2,4 + 2 + 2 + 2 = 18,4\%$.
14. *1,96% ao mês* (26,3% ao ano).
15. 2,08% ao mês (27,96% ao ano); CET de 2,58% ao mês (35,7% ao ano).
16. $400 times 1,14 = "R\$" 456$.

*Nível 3*
17. O resultado antes de impostos cai de R\$ 60 para R\$ 35: queda de 41,7%.
18. $1 / 12,5 = 8\%$.
19. A perda esperada cai pela metade ($2.400 arrow.r 1.200$), permitindo uma taxa menor em cerca de 1,2 ponto percentual (parte relacionada à EL).
20. Para $N$ créditos independentes, a perda esperada cresce com $N$, mas o desvio-padrão cresce com $sqrt(N)$; por real emprestado, o risco diminui com $1 / sqrt(N)$.
21. Price: parcela de R\$ 3.615,24, total R\$ 130.148,62; SAC: total R\$ 127.750,00. O SAC custa cerca de R\$ 2.398,62 a menos.
22. É banco ou instituição de pagamento? Tem autorização do BCB? O saldo é coberto pelo FGC? Quem é o emissor? Quais os riscos do produto de remuneração? O valor excede o limite de cobertura?


== Consórcio, Leasing, Factoring e Crédito de Fomento

=== Consórcio: poupança coletiva com sorteio e lance

No *consórcio*, um grupo de pessoas paga parcelas a um fundo comum, e a cada mês um ou mais participantes são *contemplados* (por sorteio ou por lance) e recebem a *carta de crédito* para comprar o bem. Não há juros, mas há *taxa de administração*, *fundo de reserva* e geralmente *seguro*. A atividade é regulada por lei específica e supervisionada pelo Banco Central; confira a lei e as normas vigentes. Considere uma carta de R\$ 100.000 em 80 meses, com taxa de administração de 18% e fundo de reserva de 2%: a parcela é $100.000 times (1 + 0,18 + 0,02) / 80 = "R\$" 1.500$ (total pago de R\$ 120.000).

=== O custo efetivo depende de quando você é contemplado

Como o crédito só chega no mês da contemplação, o *custo efetivo anual* varia com o momento. Tratando as parcelas como fluxo de caixa e a carta como entrada líquida no mês da contemplação: contemplado no mês 6, o custo efetivo é de cerca de *6,8% ao ano*; contemplado no mês 20, de cerca de *13,1% ao ano*; contemplado no mês 70, o participante pagou durante muito tempo antes de receber e o resultado equivale a *retorno negativo de cerca de 7,6% ao ano* (ele financiou o grupo). Para comparar, um financiamento de R\$ 100.000 em 80 meses a 1,5% ao mês (19,6% ao ano) tem parcela de $"R\$" 2.154,83$ e total pago de *R\$ 172.386,58*. O consórcio pode ser mais barato quando a contemplação é rápida, mas é *incerto*: quem precisa do bem agora depende de lance ou sorte, e quem tem disciplina para poupar pode preferir aplicar o valor das parcelas e comprar à vista.

=== Leasing e arrendamento mercantil

No *arrendamento mercantil* (leasing), o arrendador compra um bem e o aluga ao arrendatário por prazo determinado, com *opção de compra* ao final por um *valor residual* (leasing financeiro) ou com a devolução do bem (operacional). A operação é tratada em lei e regulamentação própria do Banco Central; as regras de tributação e contábeis do arrendamento mudaram com as normas internacionais (IFRS 16, no CPC 06), que levam o arrendamento ao balanço do arrendatário como ativo de direito de uso e passivo de arrendamento.

=== Factoring e desconto de recebíveis

O *factoring* (fomento mercantil) é a compra de recebíveis de empresas (duplicatas, cheques), em geral sem as exigências de uma instituição financeira. O custo aparece como *desconto*. Exemplo: um recebível de R\$ 100.000 com vencimento em 60 dias descontado a 3% ao mês composto vale hoje $100.000 / 1,03^2 = "R\$" 94.259,59$, ou seja, o desconto é de *R\$ 5.740,41* (5,74% para 60 dias). Compare sempre a taxa efetiva mensal, as tarifas e o prazo real com o crédito bancário e com a antecipação de recebíveis de cartão.

=== Crédito de fomento e BNDES

O *Banco Nacional de Desenvolvimento Econômico e Social (BNDES)* financia investimento de longo prazo, com linhas diretas e indiretas (por meio de bancos repassadores). O custo costuma vincular-se a uma taxa de longo prazo (*TLP*) mais spreads de risco e do agente financeiro; as condições variam por linha e por época. Para o investidor, a exposição mais comum é indireta: *debêntures de infraestrutura* e *fundos de investimento em infraestrutura*, que buscam financiar projetos de longo prazo, com benefícios tributários previstos em lei. Confira a legislação vigente antes de decidir.

== Economia dos Meios de Pagamento: Cartão, MDR e Interchange

=== O modelo de quatro partes

Em uma compra com cartão atuam o *portador*, o *emissor* (banco que concede o crédito ao portador), o *lojista* e o *credenciador* (adquirente), com a *bandeira* operando o arranjo. O lojista paga ao credenciador a *taxa de desconto (MDR)*, que se divide em *tarifa de intercâmbio* (paga ao emissor), *tarifa da bandeira* e *margem do credenciador*. Exemplo ilustrativo: venda de R\$ 100 com MDR de 2,0% (por exemplo, 1,3% de intercâmbio, 0,1% da bandeira e 0,6% de margem): o lojista recebe *R\$ 98,00*. A lógica econômica é de *mercado de dois lados*: o emissor remunera o portador (milhas, *cashback*) com o intercâmbio, e o lojista paga pela aceitação e pela garantia de pagamento.

=== O custo do prazo e da antecipação

No cartão de crédito, o lojista recebe só depois de cerca de 30 dias. Para antecipar, paga um desconto adicional. Com taxa de antecipação de 1,8% ao mês, os R\$ 98,00 viram $98 / 1,018 = "R\$" 96,27$ hoje, e o *custo total* da venda sobe a *R\$ 3,73* por R\$ 100 (3,73%): 2,0% de MDR mais 1,73% de antecipação. A taxa de 1,8% ao mês equivale a cerca de *23,9% ao ano*. Para um lojista que fatura R\$ 50.000 por mês em cartão, o MDR de 2% representa *R\$ 1.000 por mês*. Já com o Pix, o custo para o recebedor pessoa jurídica costuma ser uma fração do cartão (valor ilustrativo de 0,3%, ou R\$ 150 por mês nesse faturamento) e o dinheiro cai na hora, o que reduz a necessidade de capital de giro; por isso o Pix ganhou espaço no comércio.

=== Regulação e proteção

O Banco Central regula os arranjos de pagamento e a *transparência* de tarifas, e há *tetos regulatórios* de intercâmbio para cartões de débito e pré-pagos; confira a norma vigente. O *Pix* é infraestrutura pública do Banco Central, com regras de segurança (limites noturnos, *Mecanismo Especial de Devolução*), e o *Open Finance* permite compartilhar dados e iniciar pagamentos com consentimento do cliente. Para o consumidor, o essencial é comparar o *custo efetivo*, evitar o *rotativo* e conferir os prazos de contestação de compras não reconhecidas.

== Resolução Bancária: Cascata de Perdas, Bail-in e Bail-out

=== Quem absorve a perda primeiro

Quando um banco perde dinheiro, a perda é absorvida em ordem: primeiro pelo *capital principal* dos acionistas, depois pelo *capital de Nível I adicional* e pelo *Nível II*, e só então por *credores não garantidos*; os *depositantes* protegidos pelo FGC ficam por último, e o fundo cobre até o limite legal. Considere um banco (R\$ milhões) com capital principal de 100, Nível I adicional de 20, Nível II de 20 e dívida sênior não garantida de 200. Com perda de *60*, só o capital principal é atingido (sobram 40). Com perda de *130*, o capital principal (100) e o Nível I adicional (20) são zerados e o Nível II perde 10. Com perda de *200*, os três níveis de capital (140) são zerados e *60 recaem sobre credores sênior*. Isso mostra por que o *capital regulatório*, visto neste capítulo, existe: ele é o colchão que protege os credores e o contribuinte.

=== Bail-out e bail-in

No *bail-out*, o Estado (ou o banco central) injeta recursos para salvar o banco, transferindo o custo ao contribuinte; foi a prática dominante na crise de 2008 e motivou o debate sobre *too big to fail* (grande demais para quebrar). No *bail-in*, os próprios credores do banco absorvem as perdas, por redução do valor ou conversão em capital de títulos previamente definidos, para preservar a continuidade de funções críticas sem usar dinheiro público. Os regimes de *resolução bancária* buscam essa lógica: planos de resolução, requerimentos de capacidade de absorção de perdas e instrumentos como a *intervenção*, a *liquidação extrajudicial* e o *regime de administração especial temporária (RAET)*, aplicáveis no Brasil a instituições em dificuldade. As regras de aplicação e de proteção ao depositante evoluem; confira a regulamentação vigente do Banco Central e do CMN.

=== O que o investidor precisa lembrar

Instrumentos de capital (como *letras financeiras subordinadas* e títulos perpétuos) pagam mais justamente porque *absorvem perdas antes* dos demais credores e *não são cobertos pelo FGC*. Quem compra esses papéis assume risco comparável ao de ações em cenários extremos. A comparação correta é entre o *retorno adicional* e a *posição na cascata*, e não apenas entre taxas.

== Provisão pela Perda Esperada: Os Três Estágios

=== A lógica dos estágios

As normas contábeis modernas (IFRS 9, e a Resolução CMN 4.966/2021 no Brasil) exigem que os bancos provisionem a *perda esperada*, e não apenas a perda já ocorrida. A provisão depende do *estágio* da operação: no *estágio 1* (crédito sem aumento significativo de risco), provisiona-se a perda esperada de *12 meses*; no *estágio 2* (aumento significativo de risco desde a concessão), a perda esperada ao *longo da vida* do contrato; e no *estágio 3* (crédito em inadimplência ou com problema de recuperação), a perda esperada sobre a exposição já deteriorada. A perda esperada é $"EL" = "PD" times "LGD" times "EAD"$.

=== Exemplo numérico

Uma carteira de R\$ 1.000 milhões, com LGD de 45%: R\$ 900 milhões em estágio 1 (PD de 12 meses de 2%), R\$ 80 milhões em estágio 2 (PD ao longo da vida de 12%) e R\$ 20 milhões em estágio 3 (PD de 100%). As provisões são de $900 times 2% times 45% = 8,1$ no estágio 1, $80 times 12% times 45% = 4,32$ no estágio 2 e $20 times 100% times 45% = 9,0$ no estágio 3, num total de *R\$ 21,42 milhões*, ou *2,14%* da carteira. Se R\$ 100 milhões migrarem do estágio 1 para o 2, a provisão sobe $100 times (12% - 2%) times 45% = "R\$" 4,5$ milhões: o *efeito degrau* mostra que a piora da qualidade de crédito pode afetar o resultado antes de qualquer calote.

=== Consequências

O modelo é *pró-cíclico* (as provisões sobem quando a economia piora, reduzindo o capital justamente quando ele é mais necessário), por isso as autoridades discutem amortecedores e *testes de estresse*. A qualidade das estimativas de PD e LGD, as *projeções macroeconômicas* e os critérios para o "aumento significativo de risco" são julgamentos, e a transparência (divulgação por estágio) permite ao investidor comparar bancos. *Conferência (resultados de busca em páginas e votos do Banco Central, nesta sessão; não o texto consolidado da norma):* a Resolução CMN 4.966/2021 entrou em vigor em *1º de janeiro de 2025*, com exceção de dispositivos transitórios; as provisões seguem *três estágios* (12 meses, prazo inteiro do instrumento e ativo com problema de recuperação de crédito); e o *ativo problemático* inclui o atraso superior a 90 dias no pagamento do principal ou de encargos, ou indício de que a obrigação não será integralmente honrada. A norma foi alterada depois (houve votos do BCB e resoluções do CMN em 2025); confira a versão consolidada em normativos.bcb.gov.br.

== Por que o Juro ao Tomador é Alto: Decomposição do Spread e Crédito Direcionado

=== O spread bancário em componentes

O *spread* é a diferença entre a taxa cobrada do tomador e o custo de captação do banco. Ele remunera quatro coisas: a *inadimplência* (as perdas esperadas), as *despesas administrativas*, os *tributos e contribuições ao FGC* e a *margem líquida* do banco. Um exemplo ilustrativo (em pontos percentuais ao ano): custo de captação de 12,0%, inadimplência de 4,0, despesas administrativas de 3,5, tributos e FGC de 2,5 e margem líquida de 3,0. O spread é de $4,0 + 3,5 + 2,5 + 3,0 = 13,0$ pontos, e a taxa ao tomador é de *25,0% ao ano*. Em um empréstimo de R\$ 10.000 por um ano, são R\$ 2.500 de juros: R\$ 400 cobrem a inadimplência, R\$ 350 as despesas, R\$ 250 os tributos e o FGC e R\$ 300 a margem; o restante (R\$ 1.200) cobre o custo de captar o dinheiro. A divisão varia entre bancos e modalidades, e os números oficiais de decomposição são publicados pelo Banco Central em seus relatórios de economia bancária.

=== Alavancas para reduzir o juro

Para baixar a taxa, é preciso reduzir algum componente: *menos inadimplência* (melhores informações e garantias, como alienação fiduciária e consignado, que reduzem a perda dado o calote), *menos custo administrativo* (digitalização), *menos tributos e compulsórios* ou *mais concorrência* (que comprime a margem). O *cadastro positivo*, o *Open Finance* e o *registro de recebíveis* atuam sobre a informação e a garantia; por isso modalidades com garantia forte (consignado, financiamento com alienação fiduciária) têm taxas muito menores que o crédito pessoal sem garantia ou o rotativo do cartão.

=== Crédito livre e direcionado

O crédito se divide em *livre* (taxas pactuadas entre as partes) e *direcionado* (recursos obrigatoriamente destinados a setores ou fins, como crédito rural, habitacional e microcrédito, com taxas e condições regulamentadas e, em geral, subsidiadas ou com fontes específicas, como a poupança e o FGTS). O direcionamento pode ampliar o acesso a segmentos de interesse público, mas também *distorce preços*, transfere custo para o crédito livre e depende de transparência sobre o custo fiscal. As regras de direcionamento e as fontes mudam; confira a regulamentação do CMN e do Banco Central.

== Estudo de Caso Resolvido: Precificando um Empréstimo a uma Empresa

*Situação.* Um banco avalia um empréstimo de *R\$ 500.000 por 24 meses* a uma pequena empresa, com garantia de recebíveis. *Custo de captação:* CDI de 13,65% ao ano. *Perda esperada anual:* PD de 3% e LGD de 45% (garantia de recebíveis), logo $"EL" = 1,35\%$. *Custos operacionais:* 1,5%. *Margem desejada, já com os tributos sobre ela:* 2,0%.

*Passo 1 — Taxa mínima.* $13,65\% + 1,35\% + 1,5\% + 2,0\% = 18,5\%$ ao ano (aproximação por soma; uma conta composta daria valor semelhante), equivalente a $1,185^(1 / 12) - 1 = 1,4246\%$ ao mês, ou *CDI + 4,85% ao ano* de spread.

*Passo 2 — Parcela (Price).* $P = 500.000 times 0,014246 / (1 - 1,014246^(-24)) = "R\$" 24.743,94$; total pago de R\$ 593.854,49, com juros de R\$ 93.854,49.

*Passo 3 — Sensibilidade.* Se a PD subir para 6% (EL de 2,7%), a taxa mínima vai a 19,85%: o cliente precisa pagar 1,35 ponto a mais *ou* oferecer mais garantia (LGD menor). Se o banco aceitar *garantia de imóvel* que reduza a LGD para 20% (EL de 0,6%), a taxa mínima cai a 17,75%.

*Passo 4 — Decisão.* O banco compara a taxa do mercado para esse perfil: se concorrentes oferecem CDI + 3%, o banco só ganha o cliente reduzindo margem ou entregando mais valor (relacionamento, produtos). A análise de crédito inclui *capacidade de pagamento* (a parcela de R\$ 24.744 deve caber no fluxo de caixa com *cobertura* de, por exemplo, 1,5x), *garantias*, *histórico* e *setor*.

*Conclusão.* Crédito é preço de risco: *taxa = funding + perda esperada + custos + tributos + margem*, e as garantias mudam a conta pela LGD.

== Resumo e Leituras Recomendadas

#checklist[
  - Banco ganha com margem financeira e serviços; o risco de crédito (PDD) é o grande fator de volatilidade do lucro.
  - EL = PD × LGD × EAD; o spread cobre perda esperada, custos, tributos e margem.
  - Basileia III exige PR ≥ 8% do RWA mais adicionais (efetivo ≈ 10,5%); LCR ≥ 100% e compulsório garantem liquidez.
  - Compare crédito pelo CET; evite rotativo e cheque especial; use garantias e portabilidade.
  - Pix, Open Finance e fintechs mudaram o sistema de pagamentos; confira sempre se há FGC.
]

*Leituras recomendadas*
- MISHKIN, Frederic. _Moedas, Bancos e Mercados Financeiros_. LTC.
- SAUNDERS, Anthony; CORNETT, Marcia. _Financial Institutions Management_. McGraw-Hill.
- BIS/Comitê de Basileia: documentos de Basileia III.
- Banco Central do Brasil: _Relatório de Economia Bancária_ e _Relatório de Estabilidade Financeira_.
- Portais: BCB, FGC, CMN e Febraban.
