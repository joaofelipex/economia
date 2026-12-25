#import "../estilo.typ": *
== Módulo 4 --- Imóveis e infraestrutura

#objetivos[
- Descrever o que diferencia um imóvel de um ativo financeiro e organizar as formas de investir em quatro quadrantes.
- Calcular o retorno de um imóvel com e sem dívida e o efeito de uma mudança na taxa de capitalização.
- Ordenar as estratégias imobiliárias, da renda estável ao projeto oportunístico.
- Distinguir infraestrutura por função, estágio e forma de remuneração, incluindo concessões e parcerias.
- Avaliar riscos, proteção contra inflação e diversificação nas duas classes.
]

=== 4.1 Imóveis: características

Um edifício é único. Tem endereço, idade, inquilinos e contratos próprios. Dessa heterogeneidade saem quase todas as peculiaridades do investimento imobiliário (#emph[real estate]).

- *Unidades grandes e indivisíveis.* Comprar um shopping exige muito capital, e a carteira fica concentrada em poucos ativos.
- *Localização fixa.* O imóvel não pode ser levado para onde a demanda está. Economia local, zoneamento e concorrência vizinha importam tanto quanto o prédio.
- *Baixa liquidez e custos altos de transação.* Corretagem, impostos, laudos e meses de negociação.
- *Gestão contínua.* É preciso alugar, cobrar, manter e reformar.
- *Preço sem pregão.* O valor é estimado por laudos (#emph[appraisals]) e transações parecidas.
- *Dependência de crédito.* Compras são em boa parte financiadas, e os preços reagem ao custo e à disponibilidade da dívida.

Os imóveis se dividem em *residenciais* (#emph[residential]), que incluem casas e apartamentos, e *comerciais* (#emph[commercial]): escritórios, varejo, galpões industriais e logísticos, hotéis e também os prédios residenciais inteiros comprados para renda (#emph[multifamily]). O segmento residencial é o maior em valor. O contrato de locação define o risco: um hotel renova o preço toda noite e acompanha o ciclo de perto, enquanto um galpão alugado por quinze anos a uma empresa sólida se comporta quase como um título.

=== 4.2 Quatro quadrantes: público e privado, capital e dívida

O investidor pode ser dono ou credor, e pode fazê-lo por negociação privada ou no mercado.

#table(columns: (0.7fr, 1.5fr, 1.5fr),
  table.header([], [Capital (#emph[equity])], [Dívida (#emph[debt])]),
  [Privado], [Propriedade direta, sociedades, fundos fechados], [Hipotecas, empréstimos à construção, dívida mezanino],
  [Público], [Ações de REITs e de empresas operadoras (#emph[real estate operating companies], REOCs)], [Títulos lastreados em hipotecas (MBS e CMBS), REITs hipotecários],
)

*Propriedade direta.* O investidor controla quando compra, reforma, endivida e vende, e pode aproveitar benefícios fiscais como a depreciação. Em troca, aceita concentração, falta de liquidez e necessidade de equipe. Uma conta separada (#emph[separately managed account]) com um gestor imobiliário ou uma sociedade com um operador (#emph[joint venture]) alivia o último problema.

*REIT* (#emph[real estate investment trust]). É uma empresa ou #emph[trust] que possui imóveis ou créditos imobiliários e, cumpridas certas condições, não paga imposto sobre o lucro distribuído. Nos Estados Unidos, deve distribuir ao menos 90% do lucro tributável. Evita-se assim a dupla tributação, da empresa e do acionista, mas sobra pouco lucro retido para crescer, o que torna o REIT dependente de novas emissões.

- *Equity REITs* possuem e operam imóveis; vivem de aluguel e valorização.
- *Mortgage REITs* financiam imóveis; vivem de juros e são sensíveis à diferença entre taxas longas e curtas.
- *Hybrid REITs* fazem as duas coisas.

Uma REOC também opera imóveis, mas é tributada como empresa comum e pode reter lucros para desenvolver projetos.

O REIT dá liquidez diária, diversificação com pouco capital, gestão profissional e divulgação de empresa listada. O preço, porém, balança com o mercado acionário no curto prazo, mesmo quando os aluguéis não mudaram. Um REIT listado pode negociar acima ou abaixo do valor líquido dos ativos (#emph[net asset value], NAV).

#exemplo("valor líquido por ação de um REIT")[
O REIT Mirante tem resultado operacional líquido (#emph[net operating income], NOI) de \$90 milhões, caixa de \$60 milhões, dívida de \$500 milhões e 40 milhões de ações. Imóveis parecidos são vendidos a uma taxa de capitalização de 6,25%.

+ Valor dos imóveis: 90 / 0,0625 = \$1.440 milhões.
+ Valor líquido: 1.440 + 60 − 500 = \$1.000 milhões.
+ Por ação: 1.000 / 40 = \$25,00.

Se a ação custa \$22,00, o desconto é de 22 / 25 − 1 = −12%. Pode ser oportunidade ou sinal de que os laudos ainda não registraram uma queda que o mercado já enxerga.
]

=== 4.3 Retorno do imóvel e alavancagem

O retorno tem duas partes: renda líquida e variação de valor. A ponte entre renda e valor é a taxa de capitalização (#emph[capitalization rate], #emph[cap rate]):

$ "Valor" = "NOI" / "cap rate" $

O NOI é a receita de aluguel menos vacância e despesas operacionais, *antes* de juros, impostos sobre a renda e depreciação. A #emph[cap rate] sobe quando sobem as taxas de juros ou o risco percebido, e cai quando o mercado espera que os aluguéis cresçam.

#exemplo("um ponto na taxa de capitalização")[
Um imóvel com NOI de \$3,0 milhões e #emph[cap rate] de 6% vale \$50,0 milhões. Se a taxa exigida passa a 7%, o valor cai para 3,0 / 0,07 = \$42,86 milhões, −14,3%, sem que nenhum inquilino tenha saído. Com financiamento de 60% (dívida de \$30 milhões), o capital próprio cai de 20 para 12,86, isto é, −35,7%.
]

A relação entre dívida e valor (#emph[loan-to-value], LTV) mede a alavancagem. Vale a mesma lógica do Módulo 2.

#exemplo("compra com e sem dívida")[
Um prédio custa \$20 milhões e gera NOI de \$1,4 milhão (7%). Há a opção de financiar 60%, \$12 milhões, a 5,5% ao ano, pagando só juros. O valor sobe 3% ou cai 10% em um ano.

#table(columns: (1.8fr, 1fr, 1fr),
  table.header([\$ milhões], [Valor +3%], [Valor −10%]),
  [NOI], [1,40], [1,40],
  [Juros: 5,5% × 12], [0,66], [0,66],
  [Caixa para o dono], [0,74], [0,74],
  [Variação do valor], [0,60], [−2,00],
  [Retorno com dívida, sobre 8], [1,34 / 8 = 16,75%], [−1,26 / 8 = −15,75%],
  [Retorno sem dívida, sobre 20], [2,00 / 20 = 10,0%], [−0,60 / 20 = −3,0%],
)

A renda corrente sobre o capital próprio passa de 7% para 0,74 / 8 = 9,25%, porque o custo da dívida é menor que a renda do imóvel. O preço dessa vantagem aparece na coluna da direita.
]

=== 4.4 Estratégias imobiliárias

Os fundos privados se apresentam por perfil de risco. À medida que se desce na tabela, diminui o peso da renda e aumentam os riscos de desenvolvimento, locação e dívida.

#table(columns: (1.05fr, 2fr, 0.9fr, 0.9fr),
  table.header([Estratégia], [Imóvel típico], [Fonte do retorno], [Alavancagem]),
  [#emph[Core]], [De alta qualidade, bem localizado, ocupado, com contratos longos], [Renda], [Baixa],
  [#emph[Core-plus]], [Parecido com o anterior, com melhorias pequenas ou renovação de contratos por fazer], [Renda e algum ganho], [Baixa a moderada],
  [#emph[Value-add]], [Precisa de reforma, reposicionamento ou nova locação], [Renda e valorização], [Moderada a alta],
  [Oportunística (#emph[opportunistic])], [Desenvolvimento do zero, conversão de uso, ativos em dificuldades], [Valorização], [Alta],
)

As duas primeiras lembram renda fixa de prazo longo. As duas últimas lembram #emph[private equity]: retorno concentrado na venda, curva J e dependência do gestor. Também existem fundos abertos (#emph[open-end]), sem prazo e com resgates periódicos, mais comuns em estratégias #emph[core], e fundos fechados (#emph[closed-end]), com prazo definido, usuais em #emph[value-add] e oportunística.

=== 4.5 Riscos, índices e diversificação com imóveis

Os riscos vão do geral ao específico: juros e crédito, atividade econômica, excesso de oferta, mudanças de zoneamento e tributação, vacância, inadimplência, custo de obra, obsolescência, riscos ambientais e, em REITs hipotecários, pagamento antecipado. Mudanças de hábito, como o trabalho remoto, atingem categorias inteiras.

A diversificação depende de como se mede. Há três tipos de índice:

- *Por laudo* (#emph[appraisal index]): combina avaliações periódicas. Defasa, suaviza e subestima volatilidade e correlação.
- *Por vendas repetidas* (#emph[repeat sales index]): usa imóveis vendidos mais de uma vez. Baseia-se em preços reais, mas sofre viés de seleção, pois os imóveis que trocam de mãos podem não representar o conjunto.
- *De REITs:* preços diários de mercado, com volatilidade e correlação com ações maiores.

O investidor que compara os três encontra três "imobiliários" diferentes. Parte da diferença é só de prazo: Oikarinen, Hoesli e Serrano (2011) encontraram, nos Estados Unidos, uma relação de longo prazo entre o índice de REITs e o de imóveis privados, com os REITs se movendo primeiro.

Aluguéis corrigidos por índices de preços, ou renegociados com frequência, protegem parcialmente contra a inflação. A proteção falha se há vacância ou se o banco central reage com juros altos, que elevam a #emph[cap rate].

=== 4.6 Infraestrutura: características

Infraestrutura (#emph[infrastructure]) são ativos reais, de vida longa e intensivos em capital, que prestam serviços essenciais. O setor público historicamente os possuiu; restrições fiscais abriram espaço ao capital privado. Barreiras de entrada, demanda pouco sensível ao preço e contratos de décadas geram fluxos previsíveis. A contrapartida é a regulação: quem fixa a tarifa é, em geral, o poder público.

*Por função:*
- *Econômica* (#emph[economic infrastructure]): transporte (estradas, portos, aeroportos, ferrovias), energia e serviços públicos (geração, transmissão, água, gás) e tecnologia da informação e comunicação (torres, fibra, centros de dados).
- *Social* (#emph[social infrastructure]): escolas, hospitais, presídios e prédios públicos. O investidor constrói e mantém; o governo paga pela disponibilidade.

*Por estágio:*

#definicao("brownfield e greenfield")[
*Brownfield* é o investimento em um ativo que já existe e opera, para mantê-lo ou ampliá-lo. *Greenfield* é a construção de um ativo novo. Um ativo pronto, com histórico e sem necessidade de obras relevantes às vezes recebe o nome de #emph[secondary-stage investment].
]

#table(columns: (1.1fr, 1.35fr, 1.35fr),
  table.header([Aspecto], [Brownfield], [Greenfield]),
  [Histórico de caixa], [Existe], [Não existe; depende de projeções],
  [Principal risco], [Regulação, demanda, renovação do contrato], [Construção, licenças, demanda futura, além dos anteriores],
  [Perfil do retorno], [Renda desde o início], [Curva J; ganho na maturação ou venda],
  [Retorno exigido], [Menor], [Maior],
  [Paralelo imobiliário], [#emph[Core]], [Oportunística],
)

=== 4.7 Concessões, parcerias e quem fica com o risco

O investidor raramente é dono perpétuo. Em uma concessão (#emph[concession agreement]), o governo cede por prazo definido o direito de construir ou operar e cobrar pelo serviço. A parceria público-privada (#emph[public-private partnership], PPP) é o contrato de longo prazo em que os dois lados dividem recursos, riscos e remuneração. As siglas dizem quem fica com o ativo:

- #emph[build-operate-transfer] (BOT): constrói, opera e devolve ao fim do prazo;
- #emph[build-own-operate-transfer] (BOOT): idem, com propriedade durante o contrato;
- #emph[build-lease-transfer] (BLT): constrói, aluga ao governo e transfere;
- #emph[build-own-operate] (BOO): constrói e fica com o ativo.

A forma de remuneração distribui o risco de demanda:

- *Pagamento por disponibilidade* (#emph[availability payment]): valor fixo se o ativo estiver em condições de uso. O governo fica com o risco de demanda.
- *Pagamento por uso* (#emph[usage-based] ou #emph[demand-based]): pedágio, tarifa. O investidor fica com o risco.
- *Compra obrigatória* (#emph[take-or-pay]): o cliente paga por um volume mínimo, use ou não. O risco vai para o comprador, e resta o risco de crédito dele.

#exemplo("o mesmo projeto com dois contratos")[
Um projeto custa \$300 milhões e dura 25 anos, sem valor residual.

*Contrato por uso.* Receita prevista de \$40 milhões e despesas fixas de \$12 milhões por ano: fluxo de \$28 milhões. A TIR resolve $300 = sum_(t=1)^25 28 \/ (1+r)^t$ e é de 7,96%. Se a demanda ficar 15% abaixo do previsto, a receita cai para 34, o fluxo para 22 e a TIR para 5,33%.

*Contrato por disponibilidade.* O governo paga o suficiente para um fluxo de \$26 milhões por ano, qualquer que seja o uso. A TIR é de 7,11%.

O investidor abre mão de 0,85 ponto no cenário previsto para se proteger de uma perda de 2,62 pontos no cenário ruim. Como as despesas são fixas, a queda de 15% na receita derrubou o fluxo em 21%.
]

#calculadora[
Primeira TIR: `25 N`, `300 +/- PV`, `28 PMT`, `0 FV`, `CPT I/Y` → 7,96. Troque `PMT` por 22 e por 26 para as demais: 5,33 e 7,11.
]

=== 4.8 Formas de investir e perfil da infraestrutura

*Direta:* compra do ativo ou de participação na sociedade de propósito específico, em geral por consórcios. Dá controle, mas exige volume, competência técnica e capacidade de negociar com governos. *Indireta:* fundos fechados ou abertos, ações de concessionárias, fundos de índice e, nos Estados Unidos, sociedades listadas de energia chamadas #emph[master limited partnerships] (MLPs), que repassam o resultado aos cotistas sem tributação na sociedade. As formas listadas trazem liquidez e correlação maior com a bolsa. *Dívida:* debêntures de projeto e fundos de dívida de infraestrutura, com caixa vinculado ao ativo. Segundo os estudos periódicos da Moody's, a inadimplência acumulada e a perda média de crédito do setor foram menores que as das empresas não financeiras com classificação de risco.

O perfil interessa a fundos de pensão, seguradoras e fundos soberanos, que têm passivos de décadas. Vários contratos corrigem a tarifa pela inflação. A correlação com ações tende a ser moderada nos ativos regulados e maior em aeroportos e portos, que acompanham a atividade.

*Riscos.* Regulatório e político (tarifa congelada, contrato revisto), construção (atraso e estouro de custo), demanda, operação, financiamento (a dívida é alta porque o caixa é previsível, e por isso o refinanciamento pesa), câmbio em projetos externos, obsolescência e clima.

#prova[
- Monte a escala de risco: #emph[core] < #emph[core-plus] < #emph[value-add] < oportunística; #emph[brownfield] < #emph[greenfield].
- REIT dá liquidez e transparência; propriedade direta dá controle. A correlação do REIT com ações é *maior* no curto prazo.
- Disponibilidade: risco de demanda com o governo. Pedágio: com o investidor.
- NOI é antes de juros. Não subtraia a dívida ao aplicar a #emph[cap rate]\; subtraia-a só para chegar ao valor do capital próprio.
- Escola e hospital são infraestrutura *social*; torre e porto, *econômica*.
]

#mercado[
O fundo imobiliário (FII) é o parente local do REIT: deve distribuir ao menos 95% do lucro apurado em regime de caixa, com base em balanço semestral (Lei 8.668/1993). Concessões seguem a Lei 8.987/1995 e as parcerias público-privadas, a Lei 11.079/2004, que distingue a concessão patrocinada (tarifa do usuário mais contraprestação do governo) da administrativa (a administração pública é a usuária e paga pelo serviço). Debêntures incentivadas financiam projetos de infraestrutura. Não cai na prova.
]

#resumo[
- Imóveis são heterogêneos, indivisíveis, pouco líquidos e dependentes de crédito.
- Quatro quadrantes: capital ou dívida, público ou privado.
- REIT repassa quase todo o lucro sem dupla tributação e dá liquidez, mas se move com a bolsa.
- Valor = NOI / #emph[cap rate]\; aumentos na taxa derrubam o valor e atingem mais o capital próprio alavancado.
- As estratégias vão de #emph[core], com renda, a oportunística, com desenvolvimento.
- Índices por laudo subestimam volatilidade e correlação.
- Infraestrutura é econômica ou social, #emph[brownfield] ou #emph[greenfield].
- O contrato define quem suporta demanda, construção e operação.
- Fluxos longos e corrigidos por inflação atraem investidores com passivos longos.
]

#questoes((
  (q: [Um imóvel de \$50 milhões gera NOI de \$3,5 milhões. O comprador financia 60% a 6% ao ano, pagando apenas juros. O valor do imóvel não muda. O retorno do capital próprio no ano é:],
   a: [7,0%.], b: [8,5%.], c: [17,5%.], r: "B",
   e: [Juros: 6% × 30 = 1,8. Caixa: 3,5 − 1,8 = 1,7. Sobre 20 de capital próprio: 8,5%. A é o retorno sem dívida (3,5 / 50). C divide o NOI pelo capital próprio e esquece os juros.]),
  (q: [Um prédio tem NOI de \$4,2 milhões. A #emph[cap rate] de mercado sobe de 6% para 7% e o NOI não muda. O valor do prédio varia aproximadamente:],
   a: [−16,7%.], b: [−14,3%.], c: [−1,0%.], r: "B",
   e: [O valor passa de 70 para 60: 60 / 70 − 1 = −14,3%. A divide a mudança pela taxa inicial (1 / 6), o que não respeita a relação inversa. C confunde pontos percentuais da taxa com variação de valor.]),
  (q: [Um fundo compra edifícios de alto padrão totalmente alugados a empresas sólidas por prazos longos, com pouca dívida. A estratégia é:],
   a: [oportunística.], b: [#emph[value-add].], c: [#emph[core].], r: "C",
   e: [Qualidade, ocupação, contratos longos e baixa alavancagem definem #emph[core]. #emph[Value-add] exige reforma ou nova locação. A oportunística envolve desenvolvimento ou ativos em dificuldades.]),
  (q: [Em comparação com a propriedade direta de imóveis semelhantes, ações de um #emph[equity REIT] mais provavelmente oferecem:],
   a: [mais liquidez e maior correlação de curto prazo com ações.], b: [mais liquidez e menor correlação de curto prazo com ações.], c: [menos liquidez e mais controle sobre os imóveis.], r: "A",
   e: [A negociação em bolsa traz liquidez, mas também o humor do mercado. B erra a correlação. C descreve a propriedade direta.]),
  (q: [Um REIT tem NOI de \$48 milhões, caixa de \$20 milhões, dívida de \$220 milhões e 20 milhões de ações. Imóveis comparáveis são vendidos a uma #emph[cap rate] de 8%. O valor líquido por ação é:],
   a: [\$20,00.], b: [\$31,00.], c: [\$42,00.], r: "A",
   e: [Imóveis: 48 / 0,08 = 600. Líquido: 600 + 20 − 220 = 400. Por ação: \$20,00. B esquece a dívida (620 / 20). C soma a dívida em vez de subtrair (840 / 20).]),
  (q: [Em relação a um projeto #emph[brownfield] do mesmo setor, um projeto #emph[greenfield] mais provavelmente apresenta:],
   a: [renda corrente maior no início.], b: [risco de construção menor.], c: [retorno esperado maior e curva J mais acentuada.], r: "C",
   e: [O ativo ainda será construído: há gastos antes da receita e mais incertezas, que exigem retorno maior. A e B descrevem o ativo existente.]),
  (q: [Uma concessionária administra um hospital e recebe do governo um valor fixo mensal, desde que as instalações atendam ao padrão contratado. O risco de que haja menos pacientes que o previsto é suportado:],
   a: [pela concessionária.], b: [pelo governo.], c: [pelos pacientes, por meio da tarifa.], r: "B",
   e: [Trata-se de pagamento por disponibilidade: a receita não depende do uso. A seria correta em um contrato por uso. C descreve um serviço tarifado, o que não ocorre aqui.]),
  (q: [Em comparação com um índice de REITs do mesmo segmento, um índice imobiliário baseado em laudos mais provavelmente mostra:],
   a: [volatilidade menor.], b: [correlação maior com ações.], c: [resposta mais rápida a uma alta dos juros.], r: "A",
   e: [Laudos incorporam informações aos poucos e suavizam a série. Pelo mesmo motivo, a correlação medida é menor e a resposta, mais lenta, o que elimina B e C.]),
  (q: [O interesse de fundos de pensão por rodovias em operação, com tarifa corrigida pela inflação, explica-se principalmente:],
   a: [pela liquidez diária das participações.], b: [pela ausência de risco regulatório.], c: [pela semelhança entre os fluxos longos do ativo e os seus passivos.], r: "C",
   e: [Caixa previsível por décadas e indexado combina com benefícios de longo prazo. A participação direta não é líquida. O risco regulatório está presente, pois a tarifa depende de contrato público.]),
))
