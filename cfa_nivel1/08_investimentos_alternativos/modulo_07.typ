#import "../estilo.typ": *
== Módulo 7 --- Introdução aos ativos digitais

#objetivos[
- Explicar como um registro distribuído funciona e o que o consenso e a criptografia resolvem.
- Comparar redes com e sem permissão e prova de trabalho com prova de participação.
- Classificar criptomoedas, #emph[stablecoins] e #emph[tokens] e contrastá-los com ativos financeiros tradicionais.
- Comparar posse direta, fundos negociados em bolsa, futuros, trusts e ações ligadas ao setor.
- Avaliar risco, retorno e contribuição para o risco de uma carteira.
]

=== 7.1 Registro distribuído

Quando você transfere dinheiro pelo banco, uma instituição atualiza um registro central e todos confiam nela. A tecnologia de registro distribuído (#emph[distributed ledger technology], DLT) propõe outra solução: muitos participantes guardam cópias do mesmo registro e concordam, por regras, sobre cada atualização.

Três peças compõem uma rede desse tipo:

- o *registro digital* (#emph[digital ledger]), compartilhado e sincronizado;
- o *mecanismo de consenso* (#emph[consensus mechanism]), que define como os computadores participantes, os nós (#emph[nodes]), validam uma transação;
- a *rede de participantes*, que mantém e atualiza as cópias.

A segurança vem da *criptografia* (#emph[cryptography]). Chaves digitais provam quem pode movimentar um ativo, e funções matemáticas geram um resumo (#emph[hash]) de cada conjunto de dados que muda por completo se um único caractere for alterado.

#definicao("blockchain")[
Um *blockchain* é um tipo de registro distribuído em que as transações são agrupadas em blocos, e cada bloco contém o resumo criptográfico do anterior. Alterar uma transação antiga mudaria o resumo do seu bloco e quebraria a ligação com todos os seguintes, o que torna a adulteração evidente e cara.
]

#fig("08_investimentos_alternativos/figuras/blocos", [Encadeamento de blocos: o resumo de cada um é gravado no seguinte.])

Todo #emph[blockchain] é um registro distribuído, mas nem todo registro distribuído usa blocos encadeados.

=== 7.2 Consenso e permissão

Sem autoridade central, por que não mentir? Porque o mecanismo de consenso faz com que mentir custe mais do que se ganha.

#table(columns: (0.9fr, 1.5fr, 1.5fr),
  table.header([Aspecto], [Prova de trabalho (#emph[proof of work], PoW)], [Prova de participação (#emph[proof of stake], PoS)]),
  [Quem valida], [Mineradores que competem para resolver um problema computacional], [Validadores que deixam moedas da rede bloqueadas como garantia],
  [O que se arrisca], [Eletricidade e equipamentos], [As próprias moedas, que podem ser confiscadas],
  [Consumo de energia], [Alto], [Baixo],
  [Ataque], [Exige a maioria do poder computacional (#emph[51% attack])], [Exige fração muito grande das moedas em garantia],
  [Exemplo], [Bitcoin], [Ethereum, desde setembro de 2022],
)

O acesso também varia.

- *Sem permissão* (#emph[permissionless]): qualquer um participa, vê as transações e pode validá-las. Não há ponto único de falha nem quem censure. Em troca, a validação é mais lenta e o volume processado, menor.
- *Com permissão* (#emph[permissioned]): uma entidade ou consórcio define quem entra e o que cada um pode ver ou fazer. É mais rápida, preserva o sigilo e cabe melhor na regulação. Exige confiar em quem administra.

=== 7.3 Aplicações financeiras

- *Criptomoedas* (#emph[cryptocurrencies]): moedas digitais emitidas em redes, sem lastro de um governo. Os bancos centrais estudam ou emitem versões próprias, as #emph[central bank digital currencies] (CBDCs), que são moeda oficial em forma digital, e não criptomoedas.
- *Tokenização* (#emph[tokenization]): registro digital de direitos sobre um ativo, como um imóvel, um fundo ou um título. Permite fracionar, transferir em poucos passos e verificar a propriedade. O #emph[token] não elimina a necessidade de que o direito exista fora da rede: se o contrato jurídico falhar, o registro perfeito não ajuda.
- *Liquidação e pós-negociação* (#emph[post-trade clearing and settlement]): confirmação e transferência quase simultâneas reduzem conciliações, garantias e risco de contraparte.
- *Conformidade* (#emph[compliance]): trilhas de auditoria permanentes e regras de identificação de clientes embutidas na operação.
- *Contratos inteligentes* (#emph[smart contracts]): programas que executam sozinhos termos acordados quando a condição ocorre, como pagar um cupom em uma data ou transferir garantia se um preço cair.

Os contratos inteligentes sustentam os aplicativos descentralizados (#emph[decentralized applications], dApps) e as finanças descentralizadas (#emph[decentralized finance], DeFi), que oferecem empréstimo e negociação sem intermediário. O programa cumpre o que está escrito, inclusive os erros: uma falha no código pode ser explorada antes de ser corrigida.

#exemplo("um caso aplicado: escolher a rede")[
Cinco bancos querem registrar entre si a liquidação de títulos privados. As transações são confidenciais, o regulador precisa auditar e o volume diário é alto. Os participantes são conhecidos.

A rede adequada é a *com permissão*. A identidade dos nós é conhecida, o consenso pode ser simples e rápido, e o acesso aos dados é definido por participante. O custo energético de uma prova de trabalho resolveria um problema que não existe aqui, a desconfiança entre desconhecidos. Convém ainda perguntar se um banco de dados comum, administrado por uma câmara de liquidação, não faria o mesmo por menos.
]

=== 7.4 Tipos de ativos digitais

*Criptomoedas.* O bitcoin é a primeira e a maior. Seu programa limita a emissão a 21 milhões de unidades. As demais são chamadas de #emph[altcoins]\; entre elas está o ether, usado para pagar o processamento de contratos inteligentes na rede Ethereum. As #emph[meme coins] nascem de brincadeiras na internet e dependem quase só de atenção.

*#emph[Stablecoins].* Procuram manter paridade com um ativo, em geral o dólar.
- *Lastreadas em ativos* (#emph[asset-backed]): têm reservas em caixa, títulos curtos, ouro ou outras criptomoedas. A segurança depende da qualidade, da liquidez e da existência das reservas.
- *Algorítmicas* (#emph[algorithmic]): ajustam a quantidade em circulação por regras, sem reserva suficiente. Em maio de 2022, a TerraUSD perdeu a paridade em poucos dias, e a moeda que a sustentava perdeu quase todo o valor.

*#emph[Tokens].*
- *Não fungíveis* (#emph[non-fungible tokens], NFTs): certificam a autenticidade ou propriedade de um item único, como arte digital.
- *De valores mobiliários* (#emph[security tokens]): representam participação ou dívida; sujeitos às regras desses ativos.
- *De utilidade* (#emph[utility tokens]): dão acesso a serviços da rede e pagam taxas.
- *De governança* (#emph[governance tokens]): dão voto sobre mudanças na rede.

Uma oferta inicial de moedas (#emph[initial coin offering], ICO) capta recursos vendendo #emph[tokens]. Custa menos e é mais rápida que um IPO, em geral sem direito a voto e com proteção menor ao comprador.

#exemplo("garantia de uma stablecoin")[
Uma rede exige que cada \$1 de #emph[stablecoin] emitido tenha ao menos \$1,30 em criptomoedas depositadas. Um usuário deposita \$300 e emite 200 unidades. A razão inicial é 300 / 200 = 150%.

- Queda que aciona a liquidação: a garantia pode cair até 1,30 × 200 = \$260, ou seja, 13,3%.
- Se o preço cai 40% antes que a liquidação se complete, a garantia vale \$180, menos que os \$200 emitidos. Faltam \$20.

Com criptomoedas, oscilações dessa ordem já ocorreram em poucos dias. A sobregarantia reduz o risco e não o elimina.
]

=== 7.5 Contraste com ativos tradicionais

#table(columns: (1fr, 1.4fr, 1.5fr),
  table.header([Aspecto], [Ações e títulos], [Criptomoedas]),
  [Fluxo de caixa], [Lucros, dividendos, juros], [Nenhum em regra; valor depende de demanda e escassez],
  [Avaliação], [Desconto de fluxos, múltiplos], [Sem modelo aceito de forma geral],
  [Registro], [Intermediários e depositárias centrais], [Rede descentralizada],
  [Meio de troca], [Não são usados para pagar], [Uso limitado; aceitação restrita e preço volátil],
  [Regulação], [Consolidada], [Em construção e diferente por país],
  [Negociação], [Horário de bolsa], [Contínua, todos os dias],
)

#emph[Stablecoins] lastreadas e #emph[security tokens] fogem dessa descrição, porque dependem de ativos com valor próprio. O que é digital neles é o registro.

Validadores em redes PoS recebem recompensas (#emph[staking]). Parece juro, mas é pago na própria moeda, cujo preço pode cair mais que a recompensa.

=== 7.6 Formas de investir

*Direta.* Compra em uma bolsa (#emph[exchange]) e guarda em uma carteira digital (#emph[wallet]).
- *Bolsas centralizadas* (#emph[centralized exchanges], CEX) são empresas que fazem a intermediação e costumam guardar os ativos. O cliente corre o risco da empresa, inclusive de falência e fraude, como mostrou a quebra da FTX em novembro de 2022.
- *Bolsas descentralizadas* (#emph[decentralized exchanges], DEX) operam por contratos inteligentes, sem custódia central. São mais difíceis de regular e não há a quem reclamar.
- Uma carteira conectada à internet (#emph[hot wallet]) é prática e exposta a ataques; uma desconectada (#emph[cold wallet]) é mais segura e menos cômoda. Quem perde a chave privada perde o acesso, sem recurso.

*Indireta.*
- *Fundos e produtos negociados em bolsa* (ETFs, ETPs): compra pela corretora, com custódia institucional. Podem deter a moeda (#emph[spot]) ou futuros. Nos Estados Unidos, os produtos com bitcoin à vista foram autorizados em janeiro de 2024.
- *Trusts* fechados: a cota pode negociar com prêmio ou desconto em relação ao valor dos ativos.
- *Futuros:* em geral liquidados em dinheiro, permitem alavancar e vender. Têm margem e custo de rolagem (Módulo 5).
- *Ações ligadas ao setor:* mineradoras, bolsas ou empresas que guardam moedas no balanço. Trazem risco de gestão e de dívida.
- *Fundos #emph[hedge] e de VC* especializados: acesso a estratégias e projetos, com as taxas do Módulo 1.
- *#emph[Tokens] lastreados em ativos:* dão exposição a imóveis, ouro ou títulos em formato digital. O risco é o do ativo mais o do emissor e do registro.

#exemplo("o desconto trabalha contra ou a favor")[
A cota de um trust de criptomoedas tem \$30,00 em ativos e negocia a \$25,50, desconto de 15%. Um ano depois, os ativos valem \$33,00 (+10%) e o desconto é de 5%. O preço é 33,00 × 0,95 = \$31,35, e o retorno, 31,35 / 25,50 − 1 = 22,9%.

Se o desconto tivesse aumentado para 25%, o preço seria \$24,75 e o investidor perderia 2,9%, com os ativos em alta de 10%.
]

=== 7.7 Risco, retorno e diversificação

O retorno das criptomoedas veio quase todo da valorização, com subidas extraordinárias seguidas de quedas superiores a 70% em mais de um ciclo. O histórico é curto, começa em 2009 para o bitcoin, e cobre poucas condições econômicas. Projetar a média passada é temerário.

- *Mercado:* volatilidade muito acima da das ações; preço movido por adoção, liquidez e sentimento.
- *Tecnologia:* falhas de código, invasões, ataque da maioria, congestionamento e divisões da rede (#emph[forks]).
- *Custódia:* perda da chave ou quebra do guardião.
- *Regulação:* mudanças de classificação, tributação ou proibição.
- *Conduta:* manipulação, esquemas que inflam o preço e vendem em seguida (#emph[pump and dump]), projetos falsos.
- *Concentração:* poucos detentores com grandes quantidades (#emph[whales]) podem mover o mercado.

A correlação com ações foi baixa nos primeiros anos, quando poucos investidores atuavam nos dois mercados. Depois aumentou: segundo economistas do FMI, a correlação diária entre o bitcoin e o S&P 500 passou de 0,01 em 2017--2019 para 0,36 em 2020--2021, e a ligação entre os dois mercados se fortalece em episódios de turbulência. O argumento de "ouro digital" ou proteção contra a inflação ainda não tem evidência estável: em 2022, com inflação alta e juros em elevação, os preços caíram com força.

#exemplo("5% da carteira, quanto do risco?")[
Uma carteira tradicional tem volatilidade de 10%. O investidor troca 5% dela por uma criptomoeda com volatilidade de 70%.

*Correlação de 0,3:*
$ sigma^2 = "9,5"^2 + "3,5"^2 + 2 times "0,3" times "9,5" times "3,5" = "90,25" + "12,25" + "19,95" = "122,45" $

A volatilidade sobe para 11,1%. A contribuição da criptomoeda para a variância é 12,25 + 19,95 / 2 = 22,23, isto é, 18% do risco total com 5% do dinheiro.

*Correlação de 0,6:* a variância é 142,40, a volatilidade, 11,9%, e a parcela da criptomoeda, 23%.

Com apenas 5% do dinheiro, um único ativo passou a responder por algo entre 18% e 23% do risco.
]

#prova[
- *Com permissão* = participantes conhecidos, mais rápido, administrador. *Sem permissão* = aberto, descentralizado.
- PoW gasta energia; PoS bloqueia moedas.
- #emph[Stablecoin] algorítmica *não* é o mesmo que lastreada.
- Criptomoeda não tem fluxo de caixa; o contraste com ações e títulos começa por aí.
- Tokenizar não muda o risco do ativo de base; acrescenta o do registro e o do emissor.
]

#mercado[
O marco legal dos ativos virtuais é a Lei 14.478/2022, e o Decreto 11.563/2023 fez do Banco Central o regulador das prestadoras de serviços. Quando o #emph[token] representa um valor mobiliário, a competência é da CVM. Fundos de índice de criptoativos são negociados na B3 desde 2021. Não cai na prova.
]

#resumo[
- DLT reúne registro compartilhado, consenso e rede; #emph[blockchain] é um dos formatos.
- PoW protege com energia; PoS, com moedas em garantia.
- Redes com permissão servem a grupos conhecidos; sem permissão, ao público.
- Aplicações: moedas, tokenização, liquidação, conformidade e contratos inteligentes.
- #emph[Stablecoins] dependem do lastro; as algorítmicas são frágeis.
- #emph[Tokens] podem ser não fungíveis, de valores mobiliários, de utilidade ou de governança.
- A posse direta traz risco de chave e de custódia; veículos listados trazem taxas, prêmios e descontos.
- Volatilidade alta e histórico curto fazem de posições pequenas parcelas grandes do risco.
- A correlação com ações deixou de ser desprezível.
]

#questoes((
  (q: [Um consórcio de seguradoras quer um registro compartilhado de apólices em que só os membros leiam e gravem dados. A rede mais adequada é:],
   a: [com permissão.], b: [sem permissão, com prova de trabalho.], c: [sem permissão, com prova de participação.], r: "A",
   e: [Participantes conhecidos e acesso controlado definem a rede com permissão. B e C deixam qualquer um participar e ver as transações, qualquer que seja o consenso.]),
  (q: [Em comparação com a prova de trabalho, a prova de participação mais provavelmente:],
   a: [consome mais energia.], b: [usa moedas bloqueadas como garantia da validação.], c: [exige uma autoridade central para validar.], r: "B",
   e: [O validador arrisca as próprias moedas. A descreve a prova de trabalho. C não vale para nenhum dos dois, que existem para dispensar a autoridade central.]),
  (q: [Um programa registrado em uma rede transfere automaticamente a garantia ao credor se o preço de referência cair abaixo de um limite. Trata-se de:],
   a: [um #emph[token] não fungível.], b: [uma #emph[stablecoin].], c: [um contrato inteligente.], r: "C",
   e: [Contratos inteligentes executam termos combinados quando a condição ocorre. O NFT certifica um item único. A #emph[stablecoin] busca paridade com um ativo.]),
  (q: [Uma #emph[stablecoin] mantém a paridade com o dólar ajustando a oferta por regras automáticas, sem reservas equivalentes. O risco mais característico dela é:],
   a: [a valorização excessiva do dólar.], b: [a perda da paridade quando a confiança desaparece.], c: [o custo de guardar as reservas.], r: "B",
   e: [Sem lastro, a paridade depende de confiança e pode colapsar. A não afeta a paridade, já que a referência é o próprio dólar. C não se aplica, porque não há reservas equivalentes.]),
  (q: [Uma carteira tem 90% em ativos tradicionais, com volatilidade de 12%, e 10% em uma criptomoeda, com volatilidade de 60%. A correlação é 0,2. A volatilidade da carteira é mais próxima de:],
   a: [12,4%.], b: [13,4%.], c: [16,8%.], r: "B",
   e: [$sqrt("10,8"^2 + 6^2 + 2 times "0,2" times "10,8" times 6) = sqrt("178,56") = "13,4%"$. A ignora a correlação (termo cruzado zero). C é a média ponderada, que supõe correlação de 1.]),
  (q: [Um trust fechado tem ativos de \$40 por cota e negocia a \$34. Um ano depois, os ativos ainda valem \$40 e o desconto é de 5%. O retorno do investidor foi de:],
   a: [0,0%.], b: [10,0%.], c: [11,8%.], r: "C",
   e: [Preço final: 40 × 0,95 = 38; 38 / 34 − 1 = 11,8%. A considera só os ativos. B subtrai os descontos (15% − 5%), mas a base do retorno é o preço pago, não o valor dos ativos.]),
  (q: [A diferença mais fundamental entre o bitcoin e uma ação está em que o bitcoin:],
   a: [não dá direito a fluxos de caixa de um emissor.], b: [não pode ser negociado em plataformas eletrônicas.], c: [tem oferta que cresce sem limite.], r: "A",
   e: [Não há lucros nem dividendos a descontar. B é falsa, pois a negociação é toda eletrônica. C também, porque o programa fixa o máximo de 21 milhões de unidades.]),
  (q: [Um investidor transfere suas criptomoedas da bolsa para uma carteira própria desconectada da internet. O risco que mais aumenta é:],
   a: [o de perder a chave privada e o acesso.], b: [o de falência da bolsa.], c: [o de invasão pela internet.], r: "A",
   e: [Na custódia própria não há quem recupere a chave. B diminui, porque os ativos saíram da empresa. C também diminui com a carteira desconectada.]),
  (q: [Um fundo de índice acompanha o bitcoin por meio de futuros de vencimento próximo. Com a curva em contango persistente e o preço à vista estável, o fundo mais provavelmente:],
   a: [renderá mais que a posse direta.], b: [renderá o mesmo que a posse direta.], c: [renderá menos que a posse direta.], r: "C",
   e: [Cada rolagem troca um contrato por outro mais caro, que converge para o preço à vista. A corresponde à #emph[backwardation]. B ignora a rolagem.]),
))
