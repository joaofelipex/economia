= Microeconomia para Finanças

#objetivos(
  [Analisar oferta, demanda, equilíbrio, elasticidades e excedentes, e o efeito de impostos e controles de preços.],
  [Diferenciar estruturas de mercado (concorrência, monopólio, oligopólio) e calcular preço e quantidade em cada uma.],
  [Aplicar teoria dos jogos, assimetria de informação e incentivos a situações do mercado financeiro (risco moral, seleção adversa).],
  [Entender escolha sob incerteza: utilidade, aversão ao risco e prêmio de risco.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Autores, teorias e episódios citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Os exemplos numéricos são ilustrativos.
]

== Contexto e Conceitos

=== O que é e para que existe

A *microeconomia* estuda como *consumidores, empresas e mercados* tomam decisões e como preços alocam recursos escassos. Para finanças, ela fornece os fundamentos de: *formação de preços* (oferta e demanda de ativos e de crédito), *estrutura de mercado* (concentração bancária, poder de mercado), *incentivos* (agente e principal, risco moral, seleção adversa) e *escolha sob incerteza* (utilidade e aversão ao risco, base da teoria de carteiras e dos seguros).

=== Como surgiu e evoluiu

*Adam Smith* (1776) descreveu a "mão invisível" dos mercados; *Marshall* (1890) sistematizou oferta e demanda; *Walras* e *Pareto* formalizaram o equilíbrio geral e a eficiência; *von Neumann e Morgenstern* (1944) criaram a teoria dos jogos e a utilidade esperada; *Nash* (1950) o equilíbrio que leva seu nome; *Akerlof* (1970, "O mercado de limões"), *Spence* e *Stiglitz* a economia da informação (Nobel de 2001); *Kahneman e Tversky* (1979) a teoria da perspectiva.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Demanda e oferta], [Quantidade que compradores e vendedores desejam a cada preço],
  [Equilíbrio de mercado], [Preço em que a quantidade demandada iguala a ofertada],
  [Elasticidade-preço], [Variação percentual da quantidade em resposta a 1% de variação do preço],
  [Excedente do consumidor e do produtor], [Ganho de quem compra abaixo do que pagaria; de quem vende acima do custo],
  [Perda de peso morto], [Perda de eficiência causada por imposto, controle ou poder de mercado],
  [Custo fixo, variável, marginal], [Custos que não variam, variam e acrescentam com uma unidade extra],
  [Receita marginal], [Receita adicional de uma unidade extra],
  [Concorrência perfeita], [Muitos agentes, produto homogêneo, preço dado],
  [Monopólio, oligopólio], [Um vendedor; poucos vendedores interdependentes],
  [Equilíbrio de Nash], [Estratégias em que nenhum jogador quer mudar unilateralmente],
  [Dilema do prisioneiro], [Jogo em que a cooperação é melhor, mas a traição domina],
  [Assimetria de informação], [Uma parte sabe mais que a outra],
  [Seleção adversa e risco moral], [Atração de maus riscos antes do contrato; mudança de comportamento depois],
  [Agente e principal], [Quem decide em nome de outro; quem delega],
  [Externalidade], [Custo ou benefício que recai sobre terceiros],
  [Utilidade e aversão ao risco], [Satisfação com a riqueza; preferência pela certeza],
  [Equivalente de certeza e prêmio de risco], [Valor certo equivalente a uma loteria; diferença para o valor esperado],
)

== Mecânica Detalhada

=== Oferta, demanda e equilíbrio

A *curva de demanda* é decrescente (preços maiores reduzem a quantidade), a de *oferta*, crescente. Deslocamentos ocorrem por renda, preços de bens relacionados, tecnologia, custos, expectativas e impostos. No *mercado financeiro*, a demanda por crédito cai com a taxa de juros; a oferta de poupança sobe com ela; o preço de um ativo depende de quanto os investidores pagam por seus fluxos.

=== Elasticidades

- *Elasticidade-preço da demanda:* $E_d = (Delta Q / Q) / (Delta P / P)$; $|E_d| > 1$: elástica; $< 1$: inelástica.
- *Elasticidade-renda:* distingue bens normais, de luxo e inferiores.
- *Elasticidade cruzada:* positiva para substitutos; negativa para complementares.
- *Aplicação:* um imposto recai mais sobre o lado menos elástico; empréstimos com demanda inelástica permitem spreads maiores.

=== Estruturas de mercado

#tabela(
  columns: (auto, 1.3fr, 1.3fr),
  header: ([Estrutura], [Características], [Resultado típico]),
  [Concorrência perfeita], [Muitos agentes; produto homogêneo; livre entrada], [Preço igual ao custo marginal; eficiência],
  [Concorrência monopolística], [Muitos agentes; produtos diferenciados], [Pequena margem acima do custo; diversidade],
  [Oligopólio], [Poucas firmas interdependentes; barreiras à entrada], [Preços acima do custo; risco de conluio],
  [Monopólio], [Uma firma; barreiras], [Preço acima do custo marginal; perda de eficiência],
)

Os *bancos* operam em oligopólio no Brasil (alta concentração), o que afeta spreads; o *Pix*, o *Open Finance* e as *fintechs* buscam reduzir barreiras. *Monopólios naturais* (redes de infraestrutura) são regulados.

=== Teoria dos jogos

Em um jogo, jogadores escolhem estratégias interdependentes. O *equilíbrio de Nash* ocorre quando ninguém ganha mudando sozinho. No *dilema do prisioneiro*, a estratégia dominante leva a resultado pior para ambos: é o paradigma de *guerras de preços* e da *tragédia dos comuns*. Já as *corridas bancárias* são um jogo de *coordenação*: cada depositante corre só se achar que os outros correrão, e há dois equilíbrios (calma e corrida). Jogos repetidos e reputação sustentam a cooperação.

=== Informação assimétrica

- *Seleção adversa (Akerlof):* quando o comprador não distingue bom e mau produto, o preço reflete a média e afasta os bons; no crédito, juros altos atraem os tomadores mais arriscados. *Soluções:* garantias, histórico de crédito, rating, sinalização.
- *Risco moral:* após o contrato, a parte protegida assume mais risco (segurado menos cuidadoso, banco "grande demais para quebrar"). *Soluções:* franquia, covenants, monitoramento, incentivos.
- *Agente e principal:* administradores nem sempre agem no interesse dos acionistas; remunerações atreladas a resultados, conselhos e transparência mitigam.

=== Escolha sob incerteza

Um agente avesso ao risco prefere um resultado certo a uma loteria de mesmo valor esperado. Com *utilidade esperada* $E[U(W)]$ e função côncava (por exemplo, $U = sqrt(W)$), o *equivalente de certeza* é menor que o valor esperado; a diferença é o *prêmio de risco*. Essa lógica fundamenta o prêmio de seguros e o retorno exigido de ativos arriscados.

=== Normas e instituições de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou instituição (a conferir)]),
  [Defesa da concorrência], [Lei 12.529/2011 e CADE],
  [Regulação bancária e concentração], [Banco Central e CADE],
  [Proteção do consumidor], [Lei 8.078/1990 (CDC)],
  [Agências reguladoras], [Leis específicas de cada setor],
)

== Matemática da Microeconomia

=== Equilíbrio, excedentes e imposto

Demanda $Q_d = 100 - 2 P$ e oferta $Q_s = -20 + 4 P$. Igualando: $100 - 2 P = -20 + 4 P$, logo $P^* = 20$ e $Q^* = 60$. Inversas: demanda $P = 50 - Q / 2$ e oferta $P = 5 + Q / 4$. *Excedente do consumidor* $= (1 / 2)(50 - 20) times 60 = 900$; *do produtor* $= (1 / 2)(20 - 5) times 60 = 450$.

Com *imposto de R\$ 3 por unidade pago pelo vendedor*, o preço pago pelo consumidor $P_c$ e recebido pelo produtor $P_p = P_c - 3$: $100 - 2 P_c = -20 + 4 (P_c - 3)$, logo $P_c = 22$, $P_p = 19$, $Q = 56$. Arrecadação $= 3 times 56 = 168$; *perda de peso morto* $= (1 / 2) times 3 times (60 - 56) = 6$. O consumidor arca com R\$ 2 do imposto e o produtor com R\$ 1: a incidência depende das elasticidades relativas, e recai mais sobre o lado menos elástico (aqui, a demanda é a menos elástica).

=== Elasticidade

No equilíbrio, $E_d = (d Q / d P)(P / Q) = -2 times 20 / 60 = -0,67$ (demanda *inelástica*). Para um monopolista, a *receita marginal* é positiva só quando a demanda é elástica.

=== Monopólio versus concorrência

Demanda $P = 50 - 0,5 Q$ e custo marginal constante de 10. *Concorrência:* $P = "CMg" = 10$, $Q = 80$, lucro zero. *Monopólio:* receita marginal $"RMg" = 50 - Q$; igualando a $"CMg" = 10$: $Q = 40$ e $P = 30$; lucro $= (30 - 10) times 40 = 800$; *perda de peso morto* $= (1 / 2)(30 - 10)(80 - 40) = 400$.

=== Oligopólio de Cournot

Duas firmas com demanda $P = 100 - Q$ e custo marginal 10: cada uma maximiza seu lucro dado o volume da outra, resultando em $q_1 = q_2 = (100 - 10) / 3 = 30$, $P = 40$ e lucro de $(40 - 10) times 30 = 900$ cada. O monopólio produziria $45$ no total ($P = 55$); a concorrência, $90$ ($P = 10$): o oligopólio fica no meio.

=== Concentração: HHI

$ "HHI" = sum s_i^2 $
Com participações de 30%, 25%, 20%, 15% e 10%: $900 + 625 + 400 + 225 + 100 = 2.250$ (concentração moderada pelo critério usual do Cade, de 1.500 a 2.500; acima de 2.500, alta). Uma fusão de duas empresas de 15% e 10% geraria uma de 25%: HHI sobe de $225 + 100 = 325$ para $625$, um aumento de $2 times 15 times 10 = 300$, o que costuma preocupar autoridades de concorrência.

=== Utilidade esperada, equivalente de certeza e prêmio de risco

Com $U(W) = sqrt(W)$ e uma loteria que paga R\$ 100 ou R\$ 900 com 50% de chance cada: valor esperado $= 500$; utilidade esperada $= 0,5 times 10 + 0,5 times 30 = 20$; equivalente de certeza $= 20^2 = 400$; *prêmio de risco* $= 500 - 400 = 100$. O agente pagaria até R\$ 100 de seguro para eliminar a incerteza.

=== Seleção adversa: o mercado de limões

Carros de qualidade boa valem R\$ 20.000 para o vendedor e R\$ 24.000 para o comprador; os ruins valem R\$ 8.000 e R\$ 10.000. Metade dos carros é boa. O comprador, sem distinguir, paga o valor esperado $0,5 times 24.000 + 0,5 times 10.000 = 17.000$ (para ele). Os vendedores de carros bons (que exigem R\$ 20.000) *saem do mercado*; só ruins ficam, e o preço cai para ao redor de R\$ 10.000: o mercado se deteriora. Mecanismos como garantias e inspeções restauram a confiança.

== Exemplos Graduados

=== Nível 1 — Equilíbrio e elasticidade

Com $Q_d = 100 - 2 P$ e $Q_s = -20 + 4 P$: $P^* = 20$, $Q^* = 60$. Se a renda aumenta e a demanda passa a $Q_d = 112 - 2 P$: $112 - 2 P = -20 + 4 P$, $P^* = 22$, $Q^* = 68$. A elasticidade-preço em $P = 22$ é $-2 times 22 / 68 = -0,65$.

=== Nível 2 — Imposto e incidência

O imposto de R\$ 3 eleva o preço pago pelo consumidor de R\$ 20 para R\$ 22 (R\$ 2 do imposto) e reduz o recebido pelo produtor para R\$ 19 (R\$ 1); a quantidade cai de 60 para 56; arrecada-se R\$ 168 com perda de peso morto de R\$ 6. Em crédito, um imposto (IOF) sobre empréstimos recai mais sobre o lado menos elástico: o tomador sem alternativas.

=== Nível 3 — Poder de mercado bancário

Se o mercado de crédito é um oligopólio com HHI de 2.250 e uma fusão elevaria o índice em 300 pontos, o aumento esperado do spread depende da elasticidade da demanda e da possibilidade de entrada de concorrentes (fintechs, bancos digitais). Mesmo com HHI alto, a *contestabilidade* do mercado (ameaça de entrada) e a *portabilidade de crédito* e de contas limitam o poder de preço.

=== Nível 4 — Risco moral e seleção adversa em seguros e crédito

Um seguro de carro sem franquia e com prêmio calculado para o motorista médio atrai os piores motoristas (seleção adversa) e leva os segurados a dirigir com menos cuidado (risco moral). A *franquia*, o *bônus por não sinistro* e a *classificação de risco* mitigam. Em crédito, o aumento da taxa de 20% para 30% afasta os bons pagadores e atrai tomadores de projetos mais arriscados: o banco pode *racionar crédito* em vez de elevar o preço.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Brasil, anos 1980–1990], [Congelamentos de preços (Cruzado) geraram desabastecimento e ágio], [Controles de preços abaixo do equilíbrio geram escassez],
  [Brasil, 2000–2020], [Alta concentração bancária e spreads elevados; entrada de fintechs e do Pix reduziu barreiras], [Concorrência e regulação reduzem o poder de mercado],
  [Mundo, 2008], [Seleção adversa e falta de transparência em ativos securitizados paralisaram o crédito interbancário], [Assimetria de informação pode congelar mercados],
  [EUA, 1970 — Akerlof], [Artigo "O mercado de limões" explicou colapsos de mercados com informação assimétrica], [Garantias, rating e sinalização restauram trocas],
  [Brasil, 2020–2023], [Concentração em adquirência e cartões levou a regras de portabilidade e interoperabilidade], [Regulação de redes e concorrência],
  [Mundo, 1970s — OPEP], [Cartel de petróleo elevou preços e provocou choques], [Cartéis são instáveis mas podem ser poderosos],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Aplicar Cada Modelo

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Modelo], [Pergunta que responde], [Limite], [Aplicação em finanças]),
  [Oferta e demanda], [Qual o preço e a quantidade?], [Supõe mercados competitivos], [Juros, câmbio, preço de ativos],
  [Estruturas de mercado], [Qual o poder de preço?], [Depende da definição de mercado], [Bancos, adquirência, bolsa],
  [Teoria dos jogos], [Como agentes interdependentes decidem?], [Racionalidade forte], [Corridas bancárias, leilões, negociações],
  [Informação assimétrica], [Por que mercados falham?], [Difícil medir], [Crédito, seguros, ofertas de ações],
  [Utilidade esperada], [Como escolher sob risco?], [Violada na prática (perspectiva)], [Seguros, carteiras],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Problema de informação], [Quando surge], [Solução típica]),
  [Seleção adversa], [Antes do contrato], [Sinalização, triagem, garantias, rating],
  [Risco moral], [Depois do contrato], [Franquia, covenants, monitoramento, incentivos],
  [Agente e principal], [Delegação de decisões], [Remuneração variável, conselhos, transparência],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Confundir movimentos *ao longo* da curva com deslocamentos *da* curva.
2. Achar que um imposto recai sempre sobre quem o paga formalmente.
3. Supor que preços maiores sempre reduzem lucro (depende da elasticidade).
4. Ignorar a contestabilidade ao analisar concentração.
5. Tratar toda assimetria de informação como fraude: é um fato estrutural do mercado.
6. Aplicar a racionalidade perfeita onde o comportamento é limitado (ver Finanças Comportamentais).
7. Ignorar externalidades, como o risco sistêmico.
8. Confundir preço, valor e custo.

*Casos-limite*
- *Bens de Giffen e de Veblen:* demanda cresce com o preço.
- *Mercados de dois lados (cartões, plataformas):* o preço total e a distribuição entre lados importam.
- *Efeitos de rede:* o valor de um serviço cresce com o número de usuários.
- *Monopólio natural:* a competição pode não ser eficiente.
- *Equilíbrios múltiplos:* o mesmo jogo pode ter vários equilíbrios (corrida ou não).
- *Preços administrados:* limites de juros podem reduzir a oferta de crédito.

== Exercícios

*Nível 1 — Básico*
1. Com $Q_d = 100 - 2 P$ e $Q_s = -20 + 4 P$, qual o preço e a quantidade de equilíbrio?
2. Calcule a elasticidade-preço da demanda no equilíbrio.
3. Calcule os excedentes do consumidor e do produtor.
4. O que é perda de peso morto?
5. Diferencie seleção adversa e risco moral.
6. O que é um equilíbrio de Nash?
7. Cite uma estratégia para reduzir o risco moral em seguros.
8. O que é um monopólio natural?

*Nível 2 — Intermediário*
9. Imposto de R\$ 3 por unidade no mercado do exercício 1: preços, quantidade, arrecadação e peso morto.
10. Demanda $P = 50 - 0,5 Q$ e custo marginal de 10: preço e quantidade do monopólio e da concorrência.
11. Lucro do monopolista e perda de peso morto.
12. Cournot: demanda $P = 100 - Q$, custo marginal 10; quantidade e lucro de cada firma.
13. HHI de um mercado com participações 30%, 25%, 20%, 15% e 10%.
14. Variação do HHI em uma fusão de empresas de 15% e 10%.
15. Utilidade $U = sqrt(W)$ e loteria 50% de R\$ 100 e 50% de R\$ 900: equivalente de certeza e prêmio de risco.
16. Com a renda subindo e a demanda indo a $Q_d = 112 - 2 P$, novo equilíbrio.

*Nível 3 — Avançado*
17. Deduza a condição do monopolista $"RMg" = "CMg"$.
18. Mostre que o equivalente de certeza é menor que o valor esperado para $U$ côncava.
19. Explique a seleção adversa no mercado de seguros de saúde.
20. Como o dilema do prisioneiro explica uma corrida bancária?
21. Analise o efeito de um teto de juros sobre a oferta de crédito.
22. Discuta a incidência de um IOF sobre empréstimos de tomadores com pouca alternativa.

== Gabarito Comentado

*Nível 1*
1. $P^* = 20$, $Q^* = 60$.
2. $E_d = -2 times 20 / 60 = -0,67$ (inelástica).
3. Excedente do consumidor $= 900$; do produtor $= 450$.
4. Perda de eficiência (transações que seriam vantajosas e não ocorrem) causada por impostos, controles ou poder de mercado.
5. *Seleção adversa:* antes do contrato (atrai maus riscos); *risco moral:* depois (mudança de comportamento).
6. Combinação de estratégias em que nenhum jogador melhora mudando sozinho.
7. Franquia, coparticipação, bônus por não sinistro e monitoramento.
8. Atividade em que uma única firma atende o mercado a custo menor que duas (por exemplo, redes de infraestrutura).

*Nível 2*
9. $P_c = 22$, $P_p = 19$, $Q = 56$; arrecadação de R\$ 168; peso morto de R\$ 6.
10. Concorrência: $P = 10$, $Q = 80$; monopólio: $Q = 40$, $P = 30$.
11. Lucro $= (30 - 10) times 40 = 800$; peso morto $= 400$.
12. $q = 30$ cada; $P = 40$; lucro de R\$ 900 cada.
13. $2.250$.
14. $+300$ (de $325$ para $625$ nas duas firmas).
15. Equivalente de certeza R\$ 400; prêmio de risco R\$ 100.
16. $P^* = 22$, $Q^* = 68$.

*Nível 3*
17. Lucro $pi = R(Q) - C(Q)$; $d pi / d Q = "RMg" - "CMg" = 0$, logo $"RMg" = "CMg"$ maximiza o lucro (segunda derivada negativa).
18. Pela desigualdade de Jensen, para $U$ côncava, $E[U(W)] <= U(E[W])$; o equivalente de certeza $"EC"$ satisfaz $U("EC") = E[U(W)] <= U(E[W])$, logo $"EC" <= E[W]$.
19. Quem espera usar mais saúde compra mais seguro; o prêmio médio sobe, afastando os saudáveis; o risco da carteira piora (espiral), o que justifica regras de contratação, carência e subsídios cruzados.
20. Se todos sacam, cada depositante que não saca perde; se ninguém saca, todos ganham; não há estratégia dominante: a melhor resposta é fazer o que os outros fazem. Há, por isso, dois equilíbrios (corrida e calma), e a garantia de depósitos elimina o incentivo.
21. Com teto abaixo do equilíbrio, os bancos reduzem a oferta ou racionam crédito a tomadores de maior risco; a demanda sobe; surge excesso de demanda e mercado informal.
22. A carga do IOF recai mais sobre o lado menos elástico, ou seja, os tomadores com poucas alternativas, que suportam a maior parte do imposto.


== Escolha Intertemporal, Externalidades e Bens Públicos

=== Poupar ou consumir: o modelo de dois períodos

O consumidor decide quanto consumir hoje e quanto no futuro. Com renda $y_1$ hoje, $y_2$ amanhã e juro $r$, a *restrição orçamentária intertemporal* é $ c_1 + c_2 / (1 + r) = y_1 + y_2 / (1 + r) = W $, em que $W$ é a riqueza presente. Com utilidade logarítmica e paciência $beta$, o ótimo é $c_1 = W / (1 + beta)$ e $c_2 = beta (1 + r) c_1$ (a *equação de Euler*, $c_2 / c_1 = beta (1 + r)$: consumo cresce se o juro compensa a impaciência). Exemplo: $y_1 = 100$, $y_2 = 110$ e $beta = 0,95$. Com $r = 10%$, a riqueza é $W = 200$, o consumo ótimo hoje é *102,56* (maior que a renda: o consumidor *toma emprestado* 2,56) e amanhã *107,18*. Com $r = 20%$, $W = 191,67$, $c_1 = 98,29$ e *poupa 1,71*; com $r = 5%$, $c_1 = 105,01$ e toma emprestado 5,01. *Juros mais altos estimulam poupar e desestimulam consumir hoje* (efeito substituição), embora o efeito renda possa atuar em sentido contrário para quem é poupador líquido; no modelo de utilidade logarítmica os dois efeitos se compensam no consumo, e o resultado vem da riqueza. Essa lógica fundamenta a transmissão da política monetária (capítulo 2) e a decisão de financiar ou poupar para uma compra.

=== Externalidades

Uma *externalidade* ocorre quando uma atividade impõe custo ou benefício a terceiros sem compensação: poluição é externalidade negativa; vacinação, positiva. Como o preço de mercado ignora o custo externo, produz-se *demais*. Exemplo: demanda $P = 100 - Q$, custo marginal privado $20 + Q$ e custo externo de 10 por unidade. O equilíbrio privado é $Q = 40$ e $P = 60$. O ótimo social, com custo marginal social de $30 + Q$, é $Q = 35$ e $P = 65$. A perda de eficiência do equilíbrio privado é de $0,5 times 10 times (40 - 35) = 25$. Um *imposto pigouviano* de 10 por unidade internaliza o custo externo e reproduz o ótimo social. Em finanças, o exemplo clássico é o *risco sistêmico*: cada banco, ao correr riscos, ignora o efeito sobre o sistema, e por isso há capital regulatório adicional para bancos sistêmicos (veja o capítulo 10).

=== Bens públicos e o problema do carona

Um *bem público* é não rival (o uso por um não reduz o do outro) e não excludente (não se exclui quem não paga). Como cada um pode "pegar carona", o mercado fornece menos do que o eficiente. Informação confiável sobre empresas e a estabilidade do sistema de pagamentos têm traços de bem público; por isso existem exigências de divulgação (CVM), auditoria independente e supervisão pelo Banco Central. A resposta pode ser provisão pública, regulação ou mecanismos privados (agências de rating, pagas pelo emissor, o que gera outro conflito de interesses).

== Leilões e Desenho de Mecanismos: Preço Uniforme, Preço Discriminatório e Maldição do Vencedor

=== Dois formatos de leilão de títulos

Em um leilão de títulos, os participantes enviam *lances* (quantidade e preço), que são aceitos do maior preço ao menor até esgotar a oferta. No formato de *preço discriminatório* (ou de preço múltiplo), cada vencedor paga o *seu próprio lance*; no de *preço uniforme*, todos pagam o *preço de corte* (o menor preço aceito). Exemplo: oferta de 100 títulos e lances de 30 a 99,0, 25 a 98,5, 20 a 98,0, 30 a 97,5 e 15 a 97,0. São aceitos 30 a 99,0, 25 a 98,5, 20 a 98,0 e 25 (dos 30) a 97,5, que esgotam os 100. No leilão discriminatório, a arrecadação é de $30 times 99 + 25 times 98,5 + 20 times 98 + 25 times 97,5 = 9.830$; no uniforme, todos pagam 97,5 e a arrecadação é de $100 times 97,5 = 9.750$, *R\$ 80 a menos*, se os lances fossem os mesmos. Na prática, os lances *mudam* conforme o formato: no uniforme, os participantes tendem a dar lances mais próximos do valor verdadeiro (pois não pagam o próprio lance), e a teoria não aponta um formato sempre melhor; a escolha considera concentração de participantes, risco de conluio e transparência.

=== A maldição do vencedor

Quando o valor do objeto é *comum* a todos (um bloco de ações, uma concessão, uma empresa em IPO), mas cada um tem uma estimativa *ruidosa*, quem ganha o leilão tende a ser quem *superestimou* o valor: é a *maldição do vencedor*. Exemplo: valor verdadeiro de 100, cada um dos 5 participantes observa um sinal $100 + e$, com $e$ uniforme em $[-10, 10]$ e lances iguais ao sinal. O vencedor é o de maior sinal, cujo erro esperado é $10 times (5 - 1)/(5 + 1) = +6,67$: ele paga, em média, *6,67 acima do valor* verdadeiro. Participantes racionais *reduzem seus lances* (fazem *bid shading*) para compensar, e quanto *mais* participantes e *mais* incerteza, maior o desconto necessário. O mesmo raciocínio explica o *underpricing* de IPOs (ofertas precificadas abaixo do valor para compensar os investidores menos informados, que recebem mais ações justamente nas ofertas ruins) e a dificuldade de lucrar em *fusões e aquisições* de alta disputa.

=== Aplicações em finanças

Mecanismos de leilão aparecem em emissões de títulos públicos, *leilões de abertura e fechamento* da bolsa, *bookbuilding* de IPOs e concessões públicas. O desenho do mecanismo (regras de preço, informação divulgada, penalidades) altera os incentivos e, portanto, o resultado. Os números do exemplo são ilustrativos.

== Teoria do Consumidor e Economias de Escala

=== Restrição orçamentária e utilidade

O consumidor escolhe quantidades de dois bens, $x$ e $y$, para maximizar a utilidade sujeito à *restrição orçamentária* $p_x x + p_y y = I$. Com utilidade Cobb-Douglas $U = x^a y^(1 - a)$, a demanda é *proporcional à renda*: $x = a I / p_x$ e $y = (1 - a) I / p_y$. Com renda de R\$ 4.000, preços $p_x = 20$ e $p_y = 40$ e $a = 0,5$, o consumidor compra $x = 100$ e $y = 50$, com utilidade de 70,7. Se o preço de $x$ *dobra* para 40, a demanda cai para $x = 50$ (e $y$ continua em 50), e a utilidade a 50. Para voltar à utilidade original com os preços novos, seria preciso uma renda de cerca de *R\$ 5.657*, isto é, *R\$ 1.657 a mais*: é a *variação compensatória* do aumento de preço.

=== Efeito substituição e efeito renda

A queda de 50 unidades em $x$ decorre de dois efeitos (decomposição de *Hicks*, que mantém a utilidade; a de Slutsky mantém o poder de compra). O *efeito substituição* é a queda de consumo se a renda fosse compensada para manter a utilidade: de 100 para cerca de *70,7* (queda de 29,3). O *efeito renda* é a queda adicional de 70,7 para *50* (20,7), causada pela perda do poder de compra. Em *bens normais*, os dois efeitos reduzem o consumo quando o preço sobe. Em finanças, a mesma ideia aparece na reação de investidores e tomadores a mudanças de *juros*: um juro maior encarece o consumo presente (substituição) e muda a riqueza (renda), com sinais que dependem de ser *devedor* ou *credor* líquido.

=== Economias de escala em bancos e corretoras

Muitos negócios financeiros têm *custos fixos altos* (tecnologia, regulação, conformidade) e custo marginal baixo. Com custo fixo de R\$ 100 milhões e custo de R\$ 2 por operação (por exemplo, em milhões de operações), o *custo médio* é $(100 + 2Q)/Q$: R\$ 12,00 com 10 milhões, R\$ 4,00 com 50 milhões, R\$ 3,00 com 100 milhões e R\$ 2,20 com 500 milhões de operações. A *escala* reduz o custo médio e favorece a *concentração* (poucos grandes participantes), e explica a pressão competitiva de bancos digitais com custos fixos baixos. A autoridade de defesa da concorrência e o Banco Central observam os efeitos dessa concentração sobre *preços e acesso*, o que dialoga com o índice HHI visto antes neste capítulo.

== Racionamento de Crédito de Stiglitz-Weiss: por que o Banco Não Sobe o Juro

=== A intuição

Quando o banco não conhece o risco de cada tomador, *subir o juro* pode *piorar* a carteira: os tomadores de *projetos seguros* desistem primeiro (o juro alto corrói seu lucro), enquanto os de *projetos arriscados* continuam, porque, com responsabilidade limitada, só pagam a dívida se o projeto der certo. É a *seleção adversa* aplicada ao crédito. O retorno esperado do banco pode *cair* quando a taxa sobe além de certo ponto, e o banco prefere *racionar* o crédito (recusar parte dos pedidos) a elevar o preço.

=== Um exemplo numérico

Dois tipos de projeto: o *seguro* tem 95% de chance de sucesso e retorno bruto de 1,30 por real investido; o *arriscado* tem 60% de chance e retorno de 1,80. O tomador paga $1 + r$ se o projeto der certo e nada se der errado. O lucro esperado do tomador é $p times max(R - (1 + r), 0)$. O banco recebe $1 + r$ com probabilidade $p$ e recupera 50% do principal (garantia parcial) em caso de fracasso: retorno esperado $p (1 + r) + (1 - p) times 0,5 - 1$. A tabela supõe carteira meio a meio enquanto o tipo seguro tem lucro positivo:

#tabela(
  columns: (auto, auto, auto, auto, auto),
  header: ([Juro $r$], [Lucro esperado, seguro], [Lucro esperado, arriscado], [Prob. média de sucesso], [Retorno esperado do banco]),
  [10%], [0,190], [0,420], [77,5%], [-3,5%],
  [15%], [0,143], [0,390], [77,5%], [0,4%],
  [20%], [0,095], [0,360], [77,5%], [4,2%],
  [25%], [0,048], [0,330], [77,5%], [8,1%],
  [30%], [0,000], [0,300], [60,0%], [-2,0%],
)

Até $r$ = 25%, subir o juro *aumenta* o retorno do banco. Em $r$ = 30%, o lucro esperado do tipo seguro *se anula*: ele sai do mercado, a carteira passa a ter só tomadores arriscados (probabilidade média de 60%) e o retorno esperado do banco *despenca* para -2,0%. Há, portanto, um *juro ótimo para o banco*, abaixo do que "limparia" o mercado, e o crédito é *racionado*: parte dos tomadores aparentemente iguais é recusada, sem que o juro suba.

=== Implicações

Garantias, histórico (cadastro positivo) e *colaterais* reduzem a seleção adversa e permitem juros menores. *Tetos de juros* pioram o racionamento, afastando os tomadores mais arriscados do crédito formal (para o informal, mais caro); *informação melhor* (Open Finance, bureaus) amplia o acesso. Os números são ilustrativos.

== Teoria dos Jogos Aplicada: a Guerra das Taxas e o Dilema do Prisioneiro

=== O jogo

Duas gestoras de fundos decidem entre cobrar *taxa alta* ou *taxa baixa*. Os lucros anuais (R\$ milhões) dependem da escolha das duas:

#tabela(
  columns: (1.4fr, 1.4fr, 1.4fr),
  header: ([], [B: taxa alta], [B: taxa baixa]),
  [*A: taxa alta*], [A 10, B 10], [A 2, B 14],
  [*A: taxa baixa*], [A 14, B 2], [A 6, B 6],
)

=== O equilíbrio de Nash

Para cada gestora, *baixar a taxa é a melhor resposta*, qualquer que seja a escolha da outra: se a rival mantém a taxa alta, baixar rende 14 contra 10; se a rival baixa, baixar rende 6 contra 2. O único *equilíbrio de Nash* é (taxa baixa, taxa baixa), em que cada uma lucra 6, *menos* que os 10 que teriam se ambas mantivessem a taxa alta: é o *dilema do prisioneiro*. Para o *investidor*, o equilíbrio é *favorável* (taxas menores). Para as gestoras, a tentação de cooperar (conluio de preços) existe, mas é *ilegal* e instável, porque cada uma ganha ao desviar.

=== Jogos repetidos e diferenciação

Em *jogos repetidos*, a ameaça de retaliação pode sustentar preços altos *sem acordo explícito* quando há poucos concorrentes e preços visíveis; por isso as autoridades de concorrência observam *paralelismo de preços* e *trocas de informação*. A *diferenciação* (marca, desempenho, serviço) reduz a guerra de preços, e a *transparência de custos* (lâminas, comparadores) a intensifica, em benefício do investidor. Os números são ilustrativos.

== Custo Afundado e Decisão Marginal: o que Realmente Importa em um Investimento

=== O princípio

Um *custo afundado* é um gasto já realizado e *irrecuperável*; ele não deve influenciar decisões futuras. A decisão racional compara *custos e benefícios marginais* daqui para a frente. Um projeto já consumiu R\$ 5 milhões; para concluí-lo, faltam R\$ 3 milhões, e o valor esperado do projeto concluído é de R\$ 2,5 milhões. O gasto passado é irrelevante: a comparação é entre o *benefício de concluir* (R\$ 2,5 milhões) e o *custo de concluir* (R\$ 3 milhões), cujo saldo é de *R\$ -0,5 milhão*, *negativo*: o projeto deve ser *abandonado*, mesmo que isso "desperdice" os R\$ 5 milhões já gastos. Se o valor esperado fosse de R\$ 4,0 milhões, o saldo seria de R\$ 1,0 milhão, *positivo*, e concluir seria a decisão correta, ainda que o projeto *como um todo* resulte em perda de R\$ 4,0 milhões (R\$ 8 milhões gastos para um valor de R\$ 4,0 milhões).

=== O viés em investimentos

O *efeito do custo afundado* leva investidores a *manter perdedoras* "para não realizar a perda" ou a *aportar mais* para "recuperar" o gasto. A pergunta correta é: *se eu não tivesse esse ativo, compraria hoje, pelo preço atual?* Se a resposta for não, o ativo deve ser vendido, sem relação com o preço de compra. Nas empresas, o mesmo viés mantém *projetos fracassados* vivos por razões políticas. Considerações *tributárias* (a perda realizada pode compensar ganhos futuros, como no capítulo de tributação) são *relevantes* para a decisão, porque afetam o fluxo de caixa futuro; o preço de compra, em si, não. Os números são ilustrativos.

== Estudo de Caso Resolvido: Teto de Juros e Racionamento de Crédito

*Situação.* Em um mercado de crédito simplificado, a demanda por empréstimos é $Q_d = 1.000 - 40 i$ e a oferta é $Q_s = -200 + 60 i$ (com $i$ em pontos percentuais ao mês e $Q$ em R\$ milhões). O governo impõe um *teto de juros de 8% ao mês*.

*Passo 1 — Equilíbrio livre.* $1.000 - 40 i = -200 + 60 i$ resulta em $i^* = 12\%$ ao mês e $Q^* = 520$ milhões.

*Passo 2 — Com o teto de 8%.* A demanda sobe para $1.000 - 320 = 680$, mas a oferta cai para $-200 + 480 = 280$. Só *280 milhões* são concedidos; há *excesso de demanda de 400 milhões*. Quem recebe crédito paga menos (8% em vez de 12%), mas *240 milhões* de empréstimos que existiriam deixam de existir.

*Passo 3 — Perda de peso morto.* A taxa que os tomadores pagariam pela 280ª unidade é a da demanda: $i_d = (1.000 - 280) / 40 = 18\%$; o custo para o banco é $i_s = (280 + 200) / 60 = 8\%$. A perda de eficiência é de cerca de $(1 / 2)(18 - 8)(240) = 1.200$ (em unidades de pontos percentuais vezes milhões).

*Passo 4 — Efeitos de segunda ordem.* Os bancos *concentram* o crédito nos *clientes menos arriscados* (com o teto, o preço não compensa o risco dos demais); tomadores de maior risco migram para *mercados informais* (agiotas), com juros mais altos que o de equilíbrio. Esse mecanismo explica por que tetos de juros (como os do cheque especial e do rotativo, aplicados de modo restrito) *funcionam melhor quando fixados acima do equilíbrio de risco* do segmento.

*Conclusão.* Preços controlados abaixo do equilíbrio geram *escassez*; políticas de crédito eficazes atacam as causas dos juros altos (inadimplência, custos, falta de informação) em vez do preço.

== Resumo e Leituras Recomendadas

#checklist[
  - Equilíbrio: oferta = demanda; elasticidades determinam a incidência de impostos e a margem de preços.
  - Monopólio e oligopólio cobram acima do custo marginal e geram perda de peso morto; HHI mede concentração.
  - Seleção adversa e risco moral explicam a estrutura de seguros e crédito (garantias, franquias, covenants).
  - Utilidade côncava gera aversão ao risco e prêmio de risco; base de seguros e carteiras.
]

*Leituras recomendadas*
- MANKIW, N. Gregory. _Princípios de Microeconomia_. Cengage.
- VARIAN, Hal. _Microeconomia: Uma Abordagem Moderna_. Elsevier.
- AKERLOF, George. "The Market for 'Lemons'" (1970).
- TIROLE, Jean. _Economia do Bem Comum_. Zahar.
- Portais: CADE, Banco Central e IBGE.
