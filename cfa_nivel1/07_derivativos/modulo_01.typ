#import "../estilo.typ": *
== Módulo 1 --- Instrumentos derivativos e seus mercados

#objetivos[
- Definir derivativo e reconhecer os elementos que todo contrato precisa especificar.
- Classificar os ativos subjacentes e distinguir liquidação financeira de entrega física.
- Comparar o mercado de balcão com o mercado de bolsa quanto a padronização, transparência, liquidez e risco de contraparte.
- Explicar o papel da câmara de compensação, da novação e das margens inicial e de variação.
- Mostrar como a compensação central reduz exposições e que risco novo ela cria.
]

=== 1.1 O que é um derivativo

Imagine uma cooperativa que colherá café daqui a seis meses e uma torrefadora que precisará comprá-lo na mesma data. A cooperativa perde se o preço cair; a torrefadora perde se o preço subir. As duas podem assinar hoje um contrato que fixa o preço da operação futura. Nenhuma saca muda de mãos na assinatura, mas o contrato passa a ter vida própria: se o café subir, ele vale algo para a torrefadora; se cair, vale algo para a cooperativa. Esse contrato é um derivativo.

#definicao("derivativo")[Instrumento financeiro (#emph[derivative]) cujo valor deriva do desempenho de um *ativo subjacente* (#emph[underlying]), que pode ser um ativo, um índice, uma taxa ou outra variável observável.]

Dois traços merecem atenção. Primeiro, o derivativo separa a *exposição ao risco* da *propriedade do ativo*: quem compra a termo ganha com a alta do café sem ter comprado, transportado ou armazenado uma saca. Segundo, o contrato é um jogo de soma zero entre as partes: descontados custos, o ganho de uma é a perda da outra. Isso não significa que ele seja inútil. As duas partes do exemplo saem com menos incerteza do que tinham, e é essa redistribuição que cria valor econômico.

Os derivativos podem ser *autônomos* (#emph[stand-alone derivatives]), como um futuro negociado em bolsa, ou *embutidos* (#emph[embedded derivatives]) em outro instrumento. Um título resgatável antecipadamente contém uma opção de compra que o investidor vendeu ao emissor; um título conversível contém uma opção de compra de ações que o investidor detém.

=== 1.2 Os elementos do contrato

Todo derivativo é um contrato legal com termos definidos na assinatura. Vale conhecer a lista, porque as questões descritivas costumam perguntar por um deles.

#table(columns: (1.1fr, 2.2fr),
  table.header([Elemento], [O que define]),
  [Contrapartes (#emph[counterparties])], [Comprador, que assume a posição *comprada* (#emph[long]), e vendedor, que assume a posição *vendida* (#emph[short])],
  [Ativo subjacente (#emph[underlying])], [A variável que determina o valor do contrato],
  [Tamanho (#emph[contract size] ou #emph[notional principal])], [Quantidade sobre a qual os pagamentos são calculados],
  [Preço contratado], [Preço a termo, preço futuro, taxa fixa do swap ou preço de exercício da opção],
  [Vencimento (#emph[maturity] ou #emph[expiration])], [Data em que o contrato termina],
  [Liquidação (#emph[settlement])], [Entrega física do ativo ou pagamento financeiro da diferença],
)

Na *entrega física* (#emph[physical delivery]), o vendedor entrega o ativo e recebe o preço combinado. Na *liquidação financeira* (#emph[cash settlement]), apenas a diferença entre o preço de mercado e o preço combinado é paga. Do ponto de vista econômico, as duas formas são equivalentes para quem consegue negociar o ativo no mercado à vista: receber \$8 de diferença, ou receber por \$62 algo que se vende por \$70, dá no mesmo. A liquidação financeira é natural quando entregar é impraticável, como em índices de ações, ou impossível, como em taxas de juros.

#exemplo("a cooperativa e a torrefadora")[
A Cooperativa Três Rios vende a termo 20.000 sacas à Torrefadora Bela Vista por \$62 a saca, para daqui a seis meses, com liquidação financeira.

*Cenário 1: o café fecha a \$70.* A cooperativa vende a safra no mercado a \$70 e paga à Bela Vista $"70" - "62" = "8"$ por saca, ou \$160.000. Receita líquida: $"70" - "8" = "62"$ por saca.

*Cenário 2: o café fecha a \$55.* A cooperativa vende a safra a \$55 e recebe \$7 por saca, ou \$140.000. Receita líquida: $"55" + "7" = "62"$ por saca.

Nos dois casos, a receita é de $"20.000" times "62"$, isto é, \$1.240.000. O contrato eliminou a incerteza, e com ela a possibilidade de aproveitar a alta. Para a Bela Vista, vale o espelho: seu custo ficou travado em \$62.
]

=== 1.3 Ativos subjacentes

#table(columns: (1fr, 1.9fr, 1.7fr),
  table.header([Classe], [Exemplos], [Observação]),
  [Ações (#emph[equities])], [Ações individuais, índices, cestas], [Índices liquidam em dinheiro; opções sobre ações podem ter entrega],
  [Renda fixa e juros], [Títulos públicos, taxas de referência de mercado (#emph[market reference rate], MRR)], [Swaps de juros formam o maior segmento do balcão],
  [Moedas (#emph[currencies])], [Pares de moedas à vista], [Usados por exportadores, importadores e fundos globais],
  [Commodities], [Energia, metais, grãos, carnes], [#emph[Hard commodities] são extraídas; #emph[soft commodities] são cultivadas ou criadas],
  [Crédito (#emph[credit])], [Risco de inadimplência de uma empresa ou de um grupo], [O CDS é o contrato mais comum],
  [Outros], [Clima, longevidade, criptoativos], [O subjacente nem sempre é negociável, o que dificulta a replicação],
)

O subjacente pode ser até outro derivativo. Uma opção sobre swap (#emph[swaption]) dá o direito de entrar em um swap, e uma opção sobre futuro entrega uma posição em futuro.

=== 1.4 Mercado de balcão e mercado de bolsa

==== Balcão

No *mercado de balcão* (#emph[over-the-counter], OTC), as partes negociam entre si, sem um local central. Os usuários finais são empresas, bancos, governos e fundos que têm um risco para administrar. Do outro lado costuma estar um *intermediário* (#emph[dealer]), em geral um grande banco, que assume a posição contrária e procura neutralizá-la com outro cliente ou com outro #emph[dealer]. A renda dele vem da diferença entre os preços de compra e de venda, não de uma aposta na direção do mercado.

A vantagem do balcão é a flexibilidade: valor, data, subjacente e forma de liquidação são ajustados à necessidade do cliente. O custo dessa liberdade é triplo. O contrato é menos líquido, porque um instrumento sob medida interessa a pouca gente; o preço é menos transparente; e cada parte fica exposta ao *risco de crédito da contraparte* (#emph[counterparty credit risk]), isto é, à possibilidade de a outra não pagar.

==== Bolsa

No *mercado de bolsa* (#emph[exchange-traded derivatives], ETD), os contratos são padronizados: a bolsa define tamanho, vencimentos, qualidade do ativo, local de entrega e variação mínima de preço. A padronização concentra a negociação em poucos contratos, o que atrai *formadores de mercado* (#emph[market makers]), que ofertam compra e venda continuamente, e especuladores, que aceitam assumir risco. O resultado é liquidez, preço público e facilidade para encerrar a posição antes do vencimento com uma operação contrária.

A bolsa conta com uma *câmara de compensação* (#emph[clearinghouse]) que se coloca entre as partes e exige garantias. O usuário troca a personalização por segurança e liquidez, e convive com o fato de que o contrato padronizado pode não coincidir com sua necessidade.

#table(columns: (1.15fr, 1.6fr, 1.6fr),
  table.header([Característica], [Balcão (OTC)], [Bolsa (ETD)]),
  [Termos], [Personalizados], [Padronizados],
  [Local], [Rede de #emph[dealers] e usuários], [Bolsa organizada],
  [Liquidez], [Menor para contratos sob medida], [Maior nos contratos principais],
  [Transparência], [Menor; termos privados], [Preços e volumes públicos],
  [Risco de contraparte], [Bilateral, salvo se houver compensação central], [Assumido pela câmara],
  [Garantias], [Negociadas entre as partes ou exigidas pela regulação], [Margens obrigatórias para todos],
  [Encerramento antecipado], [Negociação com a contraparte ou contrato oposto], [Operação contrária no mesmo contrato],
)

#prova[
Uma questão típica descreve uma necessidade e pede o mercado mais adequado. Data incomum, valor quebrado, desejo de sigilo ou subjacente específico apontam para o balcão. Liquidez, transparência e baixo risco de crédito apontam para a bolsa. Desconfie de alternativas que digam que contratos de bolsa "não têm risco": eles reduzem muito o risco de crédito, mas o risco de preço permanece intacto.
]

=== 1.5 Compensação central

A crise financeira de 2008 mostrou que ninguém sabia ao certo quanto os grandes bancos deviam uns aos outros em contratos de balcão. A resposta regulatória nas principais economias foi exigir que boa parte dos derivativos de balcão padronizados passasse por uma *contraparte central* (#emph[central counterparty], CCP), além de impor regras de reporte e margem.

O fluxo é o seguinte. As partes fecham a operação, em geral em uma plataforma eletrônica chamada #emph[swap execution facility] (SEF) no jargão dos Estados Unidos. Os dados são enviados à CCP, que cancela o contrato original e cria dois novos: um entre ela e o comprador, outro entre ela e o vendedor. Essa substituição é a *novação* (#emph[novation]). As condições econômicas não mudam; muda quem deve a quem.

#fig("07_derivativos/figuras/compensacao", [Compensação bilateral e central. Cada seta indica quem deve e quanto, em milhões. À esquerda, três exposições brutas somam 105. À direita, cada banco tem apenas um saldo líquido com a CCP.])

#exemplo("compensação multilateral")[
Três bancos têm posições vencidas entre si: o banco A deve \$40 milhões ao B; o B deve \$35 milhões ao C; o C deve \$30 milhões ao A.

*Sem CCP*, as obrigações brutas somam $"40" + "35" + "30" = "105"$ milhões. Se A quebrar, B perde o direito a 40 e continua devendo 35 a C.

*Com CCP*, cada banco tem um único saldo:
- A: recebe 30 e deve 40, saldo de $-"10"$;
- B: recebe 40 e deve 35, saldo de $+"5"$;
- C: recebe 35 e deve 30, saldo de $+"5"$.

A soma dos saldos é zero, como deve ser, porque a CCP não assume posição direcional. As obrigações a liquidar caíram de 105 para 10 milhões.
]

A compensação central traz transparência ao regulador, padroniza a gestão de garantias e permite essa *compensação multilateral* (#emph[multilateral netting]). O custo é a *concentração*: o risco que estava espalhado passa a morar na CCP, que se torna uma instituição sistemicamente importante. Por isso ela mantém defesas em camadas, que incluem margens, fundo de garantia mutualizado entre os membros e capital próprio. Clientes que não são membros acessam a câmara por meio de um membro, chamado de membro de compensação (#emph[clearing member]).

#atencao[
A CCP não elimina o risco de crédito do sistema. Ela o transforma, o reduz por meio de margens e compensação, e o concentra em um lugar supervisionado. Uma alternativa que fale em "eliminação do risco sistêmico" está errada.
]

=== 1.6 Margem inicial e margem de variação

A câmara só consegue garantir os contratos porque cobra garantias das duas pontas.

#definicao("margem inicial")[Garantia (#emph[initial margin]) depositada na abertura da posição. É uma caução de bom desempenho (#emph[performance bond]), não um pagamento parcial pelo ativo nem um empréstimo.]

#definicao("margem de variação")[Pagamento (#emph[variation margin]) que transfere periodicamente entre as partes o ganho ou a perda decorrente da marcação a mercado (#emph[mark to market]) da posição.]

A diferença de função importa. A margem de variação cobre a perda que *já ocorreu*; a margem inicial cobre a perda que *pode ocorrer* entre o último ajuste e o encerramento da posição de quem deixou de pagar. Nos futuros de bolsa existe ainda a *margem de manutenção* (#emph[maintenance margin]), o piso abaixo do qual o saldo dispara uma chamada. O módulo 2 traz um exemplo completo com ajuste diário.

No balcão sem compensação central, a garantia é tratada em contrato. O modelo mais difundido é o acordo-mestre da ISDA (#emph[ISDA Master Agreement]), complementado por um anexo de garantias (#emph[credit support annex], CSA), que define limites de exposição, ativos aceitos e frequência de avaliação.

#exemplo("margem e alavancagem")[
Um investidor compra um futuro com valor de referência (#emph[notional]) de \$500.000 e deposita margem inicial de 6%, ou \$30.000. O preço futuro sobe 3%.

Ganho: $"500.000" times "3%" = "15.000"$, em dólares.

$ "Retorno sobre a margem" = "15.000" / "30.000" = "50%" $

A alavancagem é o inverso da margem, $1 div "0,06" approx "16,7"$ vezes, e $"16,7" times "3%" = "50%"$. Uma queda de 6% no preço consumiria toda a margem inicial.
]

#mercado[
No Brasil, a B3 reúne bolsa e contraparte central, e mesmo contratos de balcão podem ser registrados nela, com ou sem garantia da câmara. O futuro de dólar tem tamanho padrão de US\$ 50.000, e o minicontrato, de US\$ 10.000. O ajuste é diário e em dinheiro. Esses detalhes não caem na prova, mas ajudam a visualizar o que é um contrato padronizado.
]

=== 1.7 Quem usa derivativos

Três perfis convivem no mercado. O *hedger* já tem uma exposição e usa o derivativo para reduzi-la. O *especulador* (#emph[speculator]) não tem exposição prévia e assume risco em busca de retorno. O *arbitrador* (#emph[arbitrageur]) explora preços incoerentes entre mercados e, ao fazê-lo, os corrige. O mesmo contrato serve aos três; o que os distingue é a posição que tinham antes. Sem especuladores e arbitradores, a cooperativa do primeiro exemplo só faria seu hedge quando aparecesse uma torrefadora com a necessidade exatamente oposta.

#resumo[
- Derivativo é um contrato cujo valor depende de um subjacente; ele separa a exposição ao risco da propriedade do ativo.
- O contrato especifica partes, subjacente, tamanho, preço, vencimento e forma de liquidação.
- Entrega física e liquidação financeira são economicamente equivalentes quando o subjacente é negociado com liquidez.
- O balcão oferece personalização; a bolsa oferece padronização, liquidez, transparência e câmara de compensação.
- Na novação, a CCP substitui o contrato original e se torna contraparte das duas pontas.
- A compensação multilateral reduz exposições, mas concentra risco na CCP.
- Margem inicial cobre perda potencial; margem de variação liquida perda já ocorrida.
- A margem é uma garantia, não um pagamento pelo ativo, e cria alavancagem implícita.
]

#questoes((
  (q: [Uma mineradora quer travar o preço de 3.470 toneladas de um concentrado de composição incomum, com pagamento em 17 de setembro. O instrumento mais adequado é:],
   a: [um futuro de metal negociado em bolsa, levado até o vencimento.], b: [um contrato a termo de balcão.], c: [uma opção de bolsa sobre índice de metais.], r: "B",
   e: [Quantidade quebrada, qualidade incomum e data específica pedem personalização, que só o balcão oferece. O futuro de A tem tamanho, qualidade e vencimento padronizados e deixaria risco residual. A opção de C, além de padronizada, acompanha um índice, não o concentrado.]),
  (q: [Na novação, a contraparte central:],
   a: [torna-se comprador diante do vendedor e vendedor diante do comprador.], b: [garante o contrato original, que continua em vigor entre as partes.], c: [altera o preço do contrato para refletir o risco de crédito de cada parte.], r: "A",
   e: [A novação extingue o contrato original e o substitui por dois contratos com a CCP. B descreve uma garantia ou fiança, em que o vínculo original permanece. C erra porque os termos econômicos são preservados; o risco de crédito é tratado com margens, não com mudança de preço.]),
  (q: [Em comparação com um derivativo de balcão feito sob medida, um derivativo de bolsa tem mais provavelmente:],
   a: [menor liquidez e maior transparência.], b: [maior liquidez e menor transparência.], c: [maior liquidez e maior transparência.], r: "C",
   e: [A padronização concentra a negociação e os preços são públicos, de modo que liquidez e transparência são ambas maiores. A e B acertam apenas metade da comparação.]),
  (q: [Um fundo abre posição em futuros com valor de referência de \$800.000 e margem inicial de 5%. O preço futuro cai 2% no dia. A perda, como percentual da margem depositada, é de:],
   a: [2%.], b: [40%.], c: [250%.], r: "B",
   e: [A margem é de \$40.000 e a perda, de \$16.000: $"16.000"\/"40.000" = "40%"$. A alternativa A é a variação do contrato, e não a do capital depositado. C inverte a razão: \$40.000 dividido por \$16.000 é 2,5.]),
  (q: [A função principal da margem inicial em uma posição compensada é:],
   a: [cobrir a perda que pode surgir até que a posição de um inadimplente seja encerrada.], b: [pagar antecipadamente parte do preço do ativo subjacente.], c: [transferir ao ganhador o resultado do dia.], r: "A",
   e: [A margem inicial é uma caução contra perdas futuras. B confunde margem de derivativos com entrada em compra a prazo de ações. C descreve a margem de variação.]),
  (q: [O banco X deve \$25 milhões ao Y, o Y deve \$18 milhões ao Z e o Z deve \$22 milhões ao X. Com a compensação em uma CCP, o saldo do banco X é:],
   a: [pagar \$3 milhões.], b: [receber \$3 milhões.], c: [pagar \$25 milhões.], r: "A",
   e: [X tem a receber 22 e a pagar 25, saldo de $-"3"$ milhões, isto é, paga 3. B troca o sinal. C ignora a compensação multilateral e considera apenas a dívida bruta.]),
  (q: [Um investidor detém um título de dívida que pode ser convertido em ações do emissor. Esse direito de conversão é mais bem descrito como:],
   a: [um derivativo autônomo de balcão.], b: [um contrato a termo sobre ações.], c: [um derivativo embutido.], r: "C",
   e: [O direito faz parte do título e não pode ser negociado separadamente, o que caracteriza um derivativo embutido. A exige um contrato próprio. B erra porque há direito, não obrigação, de converter; trata-se de uma opção.]),
  (q: [Sobre a exigência de compensação central para derivativos de balcão, a afirmação mais adequada é que ela:],
   a: [elimina o risco sistêmico, porque a CCP não pode falir.], b: [reduz exposições bilaterais, mas concentra risco na CCP.], c: [aumenta as exposições brutas, porque duplica o número de contratos.], r: "B",
   e: [A compensação e as margens reduzem as exposições, e a CCP passa a ser um ponto de concentração. A é absoluta demais: a CCP pode sofrer perdas acima de suas defesas. C percebe que um contrato vira dois, mas ignora que as posições de cada membro são somadas em um saldo líquido.]),
  (q: [Uma empresa vendeu a termo 10.000 unidades a \$34, com liquidação financeira. No vencimento, o preço à vista é \$37 e a empresa vende sua produção no mercado. O pagamento referente ao derivativo e a receita líquida por unidade são, respectivamente:],
   a: [a empresa recebe \$30.000; \$40.], b: [a empresa paga \$30.000; \$37.], c: [a empresa paga \$30.000; \$34.], r: "C",
   e: [O vendedor a termo perde $"37" - "34" = "3"$ por unidade e paga \$30.000. A receita líquida é $"37" - "3" = "34"$. A trata a empresa como comprada. B acerta o pagamento, mas esquece de descontá-lo da receita à vista.]),
))
