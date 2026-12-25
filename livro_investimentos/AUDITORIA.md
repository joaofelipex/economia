# Auditoria e revisão editorial: *Investimentos, Economia e Mercado Financeiro*

Relatório da auditoria feita sobre os 20 capítulos e os 4 apêndices (145 páginas no PDF atual, com 34 figuras, 5 estudos de caso e índice remissivo). Este documento separa
(1) o que foi verificado e está consistente, (2) o que foi encontrado e corrigido, (3) o que **continua dependendo de
conferência** e (4) recomendações para uma próxima edição.

## 1. Método e limites da auditoria

**O que foi feito.** Checagens automáticas sobre os arquivos-fonte e o PDF; recálculo dos exemplos numéricos à medida que cada
capítulo foi escrito; conferência de remissões, numeração, exercícios e respostas; verificação ortográfica; comparação entre
citações no texto e a bibliografia; leitura crítica dos trechos de maior risco conceitual; consulta à web, em dezembro de 2026,
para os fatos institucionais, regulatórios e tributários mais sujeitos a mudança.

**O que *não* foi feito (limites).**
- Não houve revisão por especialista humano (finanças, direito, tributação). A auditoria é de um único revisor, o mesmo que redigiu o texto, e por isso tende a deixar passar erros de concepção que o autor não vê.
- As fontes web foram, em sua maioria, secundárias (notícias e informativos de escritórios), não os textos oficiais.
- A bibliografia foi compilada de memória; **nenhuma entrada foi conferida contra a obra original**.
- As demonstrações foram revisadas por leitura, e os resultados numéricos recalculados, mas nem toda dedução foi refeita de forma independente.

## 2. Verificado e consistente

| Verificação | Resultado |
|---|---|
| Estrutura | 6 partes, 20 capítulos, seções numeradas em sequência em todos os capítulos |
| Remissões entre capítulos | Cerca de 100 remissões (por exemplo, "Capítulo 14") conferidas contra o conteúdo: todas apontam para o capítulo correto |
| Exercícios e respostas | 191 exercícios; 126 respostas numéricas no Apêndice C, nenhuma órfã nem duplicada; os demais exercícios são conceituais |
| Respostas contra enunciados | Conferência amostral e completa dos capítulos 9, 10 e 14: respostas coincidem com os enunciados |
| Consistência de dados entre capítulos | A curva hipotética do Capítulo 6 (taxas de swap de 11,41% e 11,85%) é a mesma usada no Capítulo 13; os dados do FGC coincidem nos Capítulos 2, 7 e no Apêndice |
| Números dos exemplos | Recalculados por script à medida que cada capítulo foi escrito; os exemplos com arredondamento diferente do esperado foram ajustados (por exemplo, VaR com $z$ exato) |

## 3. Problemas encontrados e corrigidos

| # | Problema | Gravidade | Correção |
|---|---|---|---|
| 1 | Bibliografia com 28 entradas, enquanto o texto citava mais de 100 trabalhos | Alta | Apêndice D refeito: 135 entradas em ordem alfabética, com todas as citações cobertas |
| 2 | Prefácio com frase quebrada ("o leitor que deseje o livro é deliberadamente conceitual…") por uma substituição automática anterior | Alta | Prefácio reescrito e ampliado (estrutura, legenda das caixas, roteiros de leitura, convenções) |
| 3 | Prefácio dizia que a matemática financeira era "tratada de forma resumida" no Capítulo 4, que já é um capítulo completo | Média | Removido |
| 4 | Tabela do Capítulo 2 com a última coluna esmagada; tabelas dos Capítulos 1, 6, 8, 12, 14, 16 e 18 com larguras de coluna desbalanceadas | Média | Larguras ajustadas |
| 5 | Grafia "prevêem" (pré-acordo ortográfico), "superavaliadas", "ganho se se mover" | Baixa | Corrigidos para "preveem", "sobreavaliadas", "ganho caso se mova" |
| 6 | Notação e glossário curtos (9 símbolos e 14 termos) frente à terminologia usada | Média | Apêndice A com 18 linhas e Apêndice B com 89 termos |
| 7 | Capítulos sem objetivos de aprendizagem | Baixa | Caixa "O que você vai aprender" no início de cada capítulo |
| 8 | Erro de conversão de taxa mensal no Capítulo 4 (1,13 → 0,99% em vez de 1,02%) e outros erros numéricos de rascunho | Média | Corrigidos durante a redação; o texto atual foi recalculado |

## 4. Conferência contra fontes oficiais e bases (dezembro de 2026)

Após a auditoria inicial, foi liberado o acesso a fontes oficiais (CVM, Senado, Câmara, Banco Central, B3, Crossref) e feita nova conferência.
O texto do Planalto e o site do FGC não puderam ser lidos (bloqueio de rede), e o Senado e a Câmara foram usados como fontes oficiais alternativas.

### 4.1 Confirmado em texto oficial (e, quando preciso, corrigido no livro)

| Tema | Resultado | Fonte lida |
|---|---|---|
| Dividendos (Lei 15.270/2025) | Confirmado: retenção de 10% sobre o **total** pago no mês acima de R$ 50.000 (art. 6º-A da Lei 9.250); isenção de lucros apurados até 2025 com distribuição aprovada até 31/12/2025; tributação mínima a partir de R$ 600 mil (10% em R$ 1,2 milhão); redução do IR mensal até R$ 7.350. Texto do livro reescrito com os artigos. O trecho "retenção funciona como antecipação" não foi encontrado na lei e foi removido | Portal do Senado (texto da lei) |
| JCP (LC 224/2025) | Confirmado: 17,5% na data do pagamento ou crédito, efeitos desde 1/1/2026; limite pela TJLP; retenção definitiva para pessoa física | Lei 9.249 consolidada (Câmara) |
| Fundos (Lei 14.754/2023) | Confirmado: tributação periódica no último dia útil de maio e novembro (15% longo prazo; 20% curto prazo); aplicações no exterior a 15% | Lei 14.754 consolidada (Câmara) |
| IOF sobre VGBL (Decreto 12.499/2025) | Confirmado no decreto: 5% sobre o que exceder R$ 300 mil em 2025 (por seguradora) e R$ 600 mil por ano desde 2026 (somados os planos); prêmios pagos por empregador ficam fora. **Não verificadas** alterações posteriores | Decreto (Câmara) |
| MP 1.303/2025 | Confirmado: retirada de pauta e perda de vigência (votação de 251 a 193) | Agência Câmara |
| CVM 30 | **Corrigido**: perfil do cliente com intervalo máximo de 5 anos (art. 9º, I); reclassificação dos produtos em até 24 meses (art. 9º, II); profissional R$ 10 mi e qualificado R$ 1 mi, com atestado por escrito (arts. 11 e 12). A versão anterior atribuía os 24 meses ao perfil | Texto consolidado (CVM) |
| CVM 50 | Confirmado e detalhado: beneficiário final com mais de 25% (art. 2º, IX); guarda mínima de 5 anos (art. 26); comunicação ao COAF em 24 horas da conclusão da análise (art. 22, § 3º); art. 17-A da Res. 245/2026 | Texto consolidado (CVM) |
| CVM 19, 21, 35, 160, 175 | Escopos conferidos pelas ementas (a Res. 35 foi redescrita) | Textos consolidados (CVM) |
| Lei 6.385, arts. 27-C e 27-D | Manipulação: reclusão de 1 a 8 anos; informação privilegiada: 1 a 5 anos; multa de até 3 vezes a vantagem | Lei consolidada (Câmara) |
| Falência (art. 83, Lei 11.101) | Confirmada a ordem: trabalhistas (até 150 salários mínimos), garantia real, tributários, quirografários | Lei consolidada (Câmara) |
| LC 179/2021 | Confirmados objetivo fundamental, nove diretores, mandatos de 4 anos escalonados e uma recondução | Portal do Senado |
| CMN | Composição (três membros, Lei 9.069/1995); Res. 4.557/2017 e 4.966/2021 (vigor desde 1/1/2025); fator de 8% do PR (Res. 4.958/2021) | Páginas do BCB e do governo |
| FGC | R$ 250 mil por CPF ou CNPJ e por instituição, com teto global de R$ 1 milhão a cada 4 anos | Portal do investidor (gov.br) |
| B3 | Ciclo D+1 previsto para fevereiro de 2028 (comunicado de 5/9/2025); contrato DOL de US$ 50.000 | Páginas da B3 |

### 4.2 Evidências e episódios

Confirmados em fonte consultada: Barber e Odean (2000): 11,4%, 16,4% e 17,9%, 66.465 domicílios, 1991 a 1996; Ibbotson e Kaplan (2000): 90%, 40% (fundos mútuos; 35% em fundos de pensão) e 100%; Madrian e Shea (2001): aumento de 48 pontos percentuais; Odean (1998): 14,8% e 9,8% (via revisão de Kaustia); Barings (£ 827 milhões); Société Générale (€ 4,9 bilhões); Knight Capital (US$ 440 milhões segundo a empresa, mais de US$ 460 milhões segundo a SEC); Metallgesellschaft (cerca de US$ 1,3 bilhão, com estimativas entre 1,2 e 1,5); Orange County (US$ 1,6 a 1,7 bilhão); Sadia (R$ 2,48 bilhões) e Aracruz (R$ 4,1 bilhões; US$ 2,1 bilhões em derivativos). Valores ajustados no texto.

**Ainda não verificados:** os níveis exatos de 37% e 86% de Madrian e Shea (só o aumento de 48 pontos foi confirmado); parâmetros de Tversky e Kahneman (1992); erro-padrão do Sharpe (Lo, 2002); zonas de Altman (1968); King e Levine (1993); Arcand, Berkes e Panizza (2015); Mehra e Prescott (1985).

### 4.3 Bibliografia

Das 135 entradas, **100 artigos foram conferidos contra o Crossref** (título, periódico, ano, volume e número). Correção feita: Sharpe (1966) é o suplemento (39(1), parte 2). As divergências restantes eram apenas de data de publicação on-line contra impressa ou de reedições. **Segunda rodada (35 restantes):** a busca por título e autor no Crossref localizou todos os títulos, em regra como reedição, relatório de trabalho ou capítulo (por exemplo, Friedman 1968, Hayek 1945, Grossman e Stiglitz 1980, Modigliani e Miller 1958, Samuelson 1965, Treynor 1965), o que confirma a existência da obra, mas não os dados do periódico original. Correção feita: título de Roll (1977) completado (parte I). Na terceira rodada, a busca por ISSN e ano confirmou no Crossref Carr e Wu (22(3), 1311–1341), Cochrane (21(4)), DeMiguel et al. (22(5)) e Harvey et al. (29(1)). Páginas oficiais confirmaram Pratt (Econometrica, 32(1), 1964, pp. 122–136, na Econometric Society), Bengen (Journal of Financial Planning, outubro de 1994) e Dupire (Risk, janeiro de 1994, compatível com 7(1)). Sem confirmação em fonte indexada ficam as entradas antigas de AER, HBR, JPM, FAJ (1986), Minneapolis Fed e os livros, cujos dados seguem de conhecimento próprio.

### 4.4 Conferido em texto consolidado da Câmara (dezembro de 2026)

- **Ações:** isenção de vendas até R$ 20.000 por mês, restrita ao mercado à vista de ações (Lei 11.033/2004, art. 3º, I); alíquotas de 15% e de 20% (day trade). ETF, BDR e cotas de FII ficam fora do texto da isenção.
- **PGBL:** dedução limitada a 12% do total dos rendimentos computados na base do imposto, condicionada à contribuição ao regime geral ou próprio (Lei 9.532/1997, art. 11, redação da Lei 10.887/2004; Lei 9.250/1995, art. 8º, II, e). A Lei 15.270/2025 não alterou esse artigo.
- **Isenções:** LCI e CRI (art. 3º, II), LCA, CRA e outros do agronegócio (art. 3º, IV), FII/Fiagro com 100 cotistas e limites de participação (art. 3º, III e § 1º); debêntures incentivadas, 0% para pessoa física (Lei 12.431/2011, art. 2º, I), para emissões até 31/12/2030. Capítulo 20 corrigido.

- **Fundos e previdência (Lei 11.053/2004, art. 1º):** tabela regressiva de 35%, 30%, 25%, 20%, 15% e 10%, por prazo de acumulação de 2, 4, 6, 8 e 10 anos, com retenção definitiva. A resposta de pesquisa indica que a Lei 14.803/2024 permite escolher o regime no primeiro resgate ou na concessão do benefício; o texto consolidado dessa lei não foi lido.
- **FII:** ganho de capital na alienação ou resgate de cotas a 20% (Lei 8.668/1993, art. 18, redação da Lei 9.779/1999).
- **Debêntures de infraestrutura (Lei 14.801/2024, art. 2º):** rendimentos sujeitos às alíquotas da renda fixa, sem isenção; regime paralelo ao da Lei 12.431. Capítulo 20 corrigido, que agrupava os dois regimes.

- **B3:** DI1 (100.000 pontos no vencimento, taxa efetiva a 252 dias úteis, vencimento no primeiro dia útil) e WDO (US$ 10.000, vencimento no primeiro dia útil) confirmados em páginas da B3.

- **Caso Sadia/Perdigão (Capítulo 19):** sentença de 2011 e acórdão do TRF-3 de 2013, conforme comunicados da CVM (gov.br/cvm, notícias de 18/02/2011 e 04/02/2013); penas do art. 27-C e 27-D da Lei 6.385/1976 conferidas em texto consolidado (resultado de busca). Instâncias posteriores (STJ e STF) não foram incluídas no texto.

- **Opções na B3 (Capítulo 14):** vencimento na terceira sexta-feira desde 2021 (antes, terceira segunda-feira), calls americanas ou europeias e puts europeias, exercício automático: resultado de busca nas páginas da B3, sem leitura do regulamento.

- **Matemática dos Capítulos 4 a 6 (recálculo independente, dezembro de 2026):** todos os exemplos numéricos e as respostas do Apêndice C foram recalculados por script próprio (VPL, TIR, Price e SAC, anuidades, taxas equivalentes, duration, convexidade, DV01, imunização, bootstrapping, taxas a termo, Nelson-Siegel, DI1, roll-down). Resultado: uma divergência de arredondamento, corrigida (Nelson-Siegel em 0,25 ano: 9,29%, e não 9,30%). Demais valores conferem. O recálculo é do próprio autor do texto; não substitui revisão independente.

- **Matemática dos Capítulos 8 a 10 (recálculo independente, dezembro de 2026):** exemplos e respostas do Apêndice C recalculados por script (retornos simples e logarítmicos, Jarque-Bera, lognormalidade, CRRA, log e CARA, seguro, quebra-cabeça do prêmio, tabela de diversificação, GMV, carteira tangente, Sharpe, alocação ótima, beta, decomposição de risco, CAPM, alavancagem de beta, Blume, três fatores, alfa de Jensen). Uma divergência de arredondamento, corrigida (alocação ótima com A=4: 57,6% e 42,4%, e não 57,7% e 42,3%). Demais valores conferem. Recálculo do próprio autor; não substitui revisão independente.

- **Matemática dos Capítulos 12 a 16 (recálculo independente, dezembro de 2026):** exemplos e respostas recalculados por script (Gordon, crescimento em dois estágios e modelo H, WACC, fluxo de caixa descontado e tabela de sensibilidade, lucro residual, Modigliani-Miller, futuros e cobertura, DV01 do DI1, swaps, árvore binomial de dois períodos e convergência CRR, Black-Scholes, gregas e equação de Black-Scholes, volatilidade implícita, modelo de Merton, VaR paramétrico e componente, ES normal e t de Student, teste de Kupiec e zonas de Basileia, EWMA e GARCH, Dietz, TWR e TIR, Sharpe, Treynor, Jensen, M², Brinson-Fachler, custos). Divergências corrigidas: NOPAT do ano 4 no Capítulo 12 (182,8, e não 182,9) e a frase sobre a sensibilidade do valor por ação a WACC e g (que dava faixas imprecisas: +53% e −32% para WACC; 5% a 20% para g). Demais valores conferem. Recálculo do próprio autor; não substitui revisão independente. Nos exemplos de VaR, o texto usa z de 2,3263 e 1,64485 (mais casas que as exibidas).

- **Matemática dos Capítulos 17 e 20 (recálculo independente, dezembro de 2026):** Merton e capital humano, retornos implícitos de Black-Litterman, paridade de risco, bônus de rebalanceamento, Kelly, CPPI, probabilidade de atingir metas, risco de sequência, diferimento de imposto, equivalência bruta de isentos, tabela regressiva, come-cotas, ações (isenção de R$ 20 mil), JCP, PGBL e as respostas do Apêndice C. Todos os valores conferem. Única mudança: o exemplo de probabilidade de meta usa retornos esperados em taxa contínua (74,8%, 77,1%, 39,3%, 1,9%); o texto agora diz isso (com retorno aritmético esperado de 9%, os valores seriam 72,2%, 73,7%, 36,2% e 1,4%). A conferência é aritmética; as alíquotas e regras de tributação são tratadas em 4.4. Recálculo do próprio autor; não substitui revisão independente.

- **Séries do Banco Central e do Ipeadata para o Apêndice E (dezembro de 2026):** conferidos pela API do Banco Central (Selic meta, série 432; dólar de venda, série 1; IPCA, série 433) e pelo Ipeadata (EMBI+ Brasil). E.1: IPCA de 1993 = 2.477%; acumulado em 12 meses até junho de 1994 perto de 4.900% (texto corrigido). E.2: dólar de R\$ 1,56 (1/8/2008) a R\$ 2,50 (5/12/2008). E.3: dólar de venda de R\$ 3,11 para R\$ 3,38 em 18/5/2017, alta de 8,8% (texto antes dizia "cerca de 8%"). E.7: EMBI+ máximo de 2.443 em 27/9/2002; dólar máximo de R\$ 3,96 em 22/10/2002; Selic de 22% (dez/2002) a 25%, 25,5% e 26,5% desde 20/2/2003, terminando 2003 em 16,5% (texto antes dizia "16%"). E.9: Selic em 2,00% desde 6/8/2020; dólar de R\$ 4,02 (2/1/2020) a máximo de R\$ 5,20 em 31/3/2020. Não conferidos nessas séries: Ibovespa, circuit breakers, valores de empresas (Sadia, Aracruz, Americanas, OGX, Master), que seguem em fontes secundárias.

- **Números secundários do Apêndice E (dezembro de 2026):** conferidos por duas ou mais fontes independentes (imprensa econômica, releases e documentos de reguladores): Sadia (prejuízo de R\$ 2,48 bilhões, confirmado também no release do 4T08), Aracruz (R\$ 4,1 bilhões; US\$ 2,13 bilhões em derivativos, sem reconciliação clara entre as duas moedas), Joesley Day (Ibovespa -8,8% em 61.597 pontos; uma fonte dá 61.575; maior queda desde 22/10/2008; circuit breaker por 30 minutos), Americanas (CVM: créditos estimados em R\$ 43 bilhões; comitê independente de 2024: resultado inflado em R\$ 25,3 bilhões; CVM com processos sobre auditores), Banco Master (ato do Banco Central de 18/11/2025; FGC com estimativa de R\$ 40,6 bilhões, recorde do fundo; R\$ 32,5 bilhões pagos a 580 mil credores até 29/1/2026), OGX (pedido de 30/10/2013, passivo de R\$ 11,2 bilhões no pedido), Plano Collor (NCz\$ 50 mil, 18 meses; fração atingida de 70% a 80%, conforme a fonte), circuit breakers de 2020 (contagem varia: seis acionamentos, dias 9, 11, 12 (dois), 16 e 18/3). Texto de E.4 e E.5 ajustado às fontes. Ainda secundários: nenhum valor de empresa foi conferido nas demonstrações financeiras ou no Diário Oficial; o valor pago pelo FGC após janeiro de 2026 não foi verificado.

### 4.4.1 Ainda pendente

| Tema | Por que continua pendente |
|---|---|
| Lei 15.588/2026 (5% sobre LCI, LCA, CRI, CRA e LIG a partir de 2027) | Texto lido na página do Planalto (arts. 36 a 38 e 40), por ferramenta de leitura de páginas; não comparado com o DOU de 16/12/2026. Em aberto: momento da retenção, se ela é definitiva para a pessoa física, renovação automática e reabertura de série |
| Selic (13,75%) | Decisão editorial: tratada como episódio ilustrativo, sem atualização contínua; o livro é acadêmico |
| ACP Contracíclico e Sistêmico (Basileia III) | Os mínimos de 8% (PR), 6% (Nível I) e 4,5% (Capital Principal) e o ACP Conservação de 2,5% foram confirmados em páginas do BCB (tradução inglesa da Resolução CMN 4.958/2021 e Resolução BCB 200/2022); os valores vigentes dos demais adicionais não foram verificados |
| Fundos: exceções por veículo (FIP, FIDC, ETF) | Resumo baseado na Receita Federal e em fontes secundárias |
| Regulamento do FGC e regras de captação de 2026 | Limites de R$ 250 mil e R$ 1 milhão em quatro anos confirmados em páginas do próprio FGC (sem alteração); a regra de 2026 sobre limite de captação (10 vezes o patrimônio líquido) consta só de coluna da B3 e não está no texto |
| **Revisão por especialista humano** | Direito tributário (Cap. 20), regulação (Cap. 19) e matemática financeira (Caps. 4 a 6, 8 a 10, 12 a 17 e 20, já recalculados por script; falta revisor independente) |

### 4.5 Premissas e valores hipotéticos

Os exemplos marcados como "hipotético" (curva de juros do Capítulo 6, índice a 130.000 pontos, câmbio, dívida/PIB, margem de 6%, WACC etc.) são
ilustrações, e não dados de mercado. Não devem ser usados como parâmetros.

## 5. Decisões editoriais adotadas

- **Idioma e ortografia:** português do Brasil, com o Acordo Ortográfico de 1990; vírgula decimal e ponto de milhar.
- **Anglicismos:** termos consagrados no mercado (*hedge*, *swap*, *spread*, *duration*, *benchmark*, *call*, *put*) são mantidos em redondo; termos menos comuns aparecem em itálico. Há pequena variação de uso de itálico entre capítulos, sem prejuízo ao entendimento.
- **Notação:** $mu$ e $sigma$ para retorno esperado e volatilidade; $r$ ora é taxa, ora retorno logarítmico (indicado no contexto e no Apêndice A); $rho$ é correlação nos capítulos de carteiras e rô nas gregas.
- **Exemplos:** valores hipotéticos são sinalizados no título ou no texto; os resultados numéricos foram recalculados.
- **Sem código:** por decisão do autor, o livro não contém programação nesta edição.

## 6. Lacunas e recomendações para a próxima edição

1. **Figuras (feito).** Foram incluídas 34 figuras vetoriais (fronteira eficiente e CML, SML, curvas de juros e Nelson-Siegel, payoffs de opções, VaR e ES, ciclo de liquidação, entre outras), com os números dos exemplos do texto; o gerador está em `figuras/gerar_figuras.py`. O livro continua sem gráficos com dados reais de mercado.
2. **Revisão por especialistas**, em especial de direito tributário (Cap. 20), regulação de mercado de capitais (Cap. 19) e matemática financeira aplicada (Caps. 4 a 6).
3. **Conferência das 34 entradas restantes da bibliografia** (livros e clássicos antigos) e inclusão de DOI.
4. **Índice remissivo (feito).** Apêndice H, com 127 entradas, gerado por `gerar_indice.py` a partir do PDF.
5. **Estudos de caso brasileiros (feito).** Apêndice E: Plano Real e metas, Sadia e Aracruz, Joesley Day, Americanas e Banco Master com o FGC; depois, Plano Collor, crise de 2002, OGX e pandemia de 2020.
6. **Atualização periódica** dos Capítulos 2, 3, 7, 19 e 20 (por exemplo, a cada semestre) e publicação das datas de referência.
7. **Exercícios com dados reais**, em volume complementar, quando o autor chegar à etapa computacional.

## 7. Fontes oficiais úteis para conferência

- Lei 15.270/2025: <https://planalto.gov.br/ccivil_03/_ato2023-2026/2025/lei/L15270.htm>
- Lei Complementar 179/2021 (autonomia do Banco Central): <https://planalto.gov.br/ccivil_03/leis/lcp/lcp179.htm>
- Lei 14.112/2020 (reforma da recuperação judicial): <https://www.planalto.gov.br/ccivil_03/_Ato2019-2022/2020/Lei/L14112.htm>
- Resolução CVM 50 (texto consolidado): <https://conteudo.cvm.gov.br/cvm_institucional/export/sites/cvm/legislacao/resolucoes/anexos/001/resol050consolid.pdf>
- Resolução CVM 30: <https://www.ancord.org.br/wp-content/uploads/2021/05/Resolucao-CVM-n-30-de-11-de-MAIO-de-2021-DOU-Imprensa-Nacional.pdf>
- B3, projeto de liquidação D+1: <https://www.b3.com.br/pt_br/projeto-d-2/sobre-o-projeto>
- B3, futuro de dólar: <https://b3.com.br/en_us/products-and-services/trading/exchange-rates/u-s-dollar-futures.htm>
- FGC, regulamento: <https://fgc.org.br/documents/d/asset-library-52554/regulamento-fgc>
- Banco Central, Relatório de Política Monetária (setembro/2026): <https://www.bcb.gov.br/content/ri/relatorioinflacao/202609/rpm202609p.pdf>

## 8. Acompanhamento: o que já melhorou desde a auditoria

| Item da auditoria | Situação | Observação |
|---|---|---|
| Bibliografia incompleta (seção 3, item 1) | Resolvido | 135 entradas; todas as citações do texto têm entrada correspondente. Conteúdo das entradas ainda não conferido contra as obras (seção 4.3) |
| Prefácio quebrado e desatualizado (itens 2 e 3) | Resolvido | Prefácio reescrito |
| Tabelas desbalanceadas (item 4) | Resolvido | Larguras ajustadas nos Capítulos 1, 2, 6, 8, 12, 14, 16 e 18 |
| Grafia (item 5) | Resolvido | Três correções |
| Notação e glossário (item 6) | Resolvido | 18 linhas de notação e 89 termos |
| Objetivos de aprendizagem (item 7) | Resolvido | Em todos os 20 capítulos |
| Figuras (seção 6, item 1) | Resolvido | 34 figuras; sem dados reais de mercado |
| Design e tipografia | Feito | Fontes livres embutidas, capa, caixas e tabelas redesenhadas |
| Conferência de normas e tributação (seção 4.1) | **Em grande parte feito** | Dividendos, JCP, fundos, IOF/VGBL, CVM 30 e 50, falência, LC 179 e outros conferidos em texto oficial; ver seções 4.1 e 4.4 |
| Evidências e episódios de memória (seção 4.2) | **Em grande parte feito** | Maioria confirmada; ver seção 4.2 |
| Conferência da bibliografia (seção 4.3) | **Parcial** | 100 de 135 entradas conferidas no Crossref; 34 só por título |
| Revisão por especialistas (seção 6, item 2) | **Pendente** | Principalmente Capítulos 19 e 20 |
| Índice remissivo (seção 6, item 4) | Resolvido | Apêndice H |
| Estudos de caso brasileiros (seção 6, item 5) | Resolvido | Apêndice E, com nove casos (E.6 a E.9 conferidos em busca na web; números divergem entre fontes e estão sinalizados no texto) |
| Exercícios com dados reais (seção 6, item 7) | Adiado | Depende da etapa computacional, por decisão do autor |

**Observação sobre a Selic.** O Capítulo 3 trata o nível de 13,75% (Copom de 4/11/2026) como episódio ilustrativo, sem pretensão de atualidade; por decisão editorial, não será revisado a cada reunião do Copom.

- **Apêndice F, demonstrações complementares (dezembro de 2026):** Arrow-Pratt, variância da carteira igualmente ponderada, GMV de dois ativos, duration de zero cupom, perpetuidade e título ao par, Black-Scholes pela esperança neutra ao risco, retorno geométrico, VaR e ES normais e decomposição do beta. Álgebra conferida pelo autor e valores numéricos recalculados por script (volatilidades 18,2%, 17,1% e 16,4%; GMV 18% e 14,3%; g de 8,2%; VaR 4,65% e ES 5,33%; D de 2,690); sem revisão por terceiros. O índice passou a Apêndice G (e depois H, com os problemas avançados).

- **Apêndice G, problemas avançados (dezembro de 2026):** 8 problemas com solução completa (carteira com três ativos, imunização com três zeros, bootstrapping, gregas, APT com dois fatores, futuros, decomposição de risco e alocação CRRA), todos recalculados por script independente; sem revisão por terceiros. Um erro de convexidade dos zeros cupom foi corrigido durante a conferência.

- **Quadros "Erros comuns" (dezembro de 2026):** cada capítulo conceitual (Investimentos 1 a 20; Finanças Corporativas 1 a 14) ganhou, antes dos exercícios, um quadro com três erros típicos de interpretação. Conteúdo conceitual, sem números novos; redigido pelo autor, sem revisão por terceiros.

- **Segunda leitura, Parte I (Capítulos 1 a 3):** cálculos refeitos (limiar da corrida, Fisher, CIP, Taylor, Gordon, superávit primário) sem divergência; CMN e mandatos do BCB conferidos. Ajustes: símbolo γ na regra de Taylor (evitava conflito com β da curva de Phillips), data de início do mandato do presidente do BCB, definição de giro no exercício 2.

- **Segunda leitura, Parte II (Capítulos 4 a 7):** exemplos e tabelas recalculados por script (VPL/TIR, Price/SAC, duration, convexidade, imunização, NTN-F/NTN-B, bootstrapping, Nelson-Siegel, Vasicek, migração, Merton, spread). Correções: VP da anuidade do Cap. 4 (R$ 10.621,69, e não 10.621,74); taxa livre de risco de 5% explicitada no exemplo de Merton neutro ao risco (16,7%). **Retificação:** esta leitura também havia incluído os privilégios especial e geral na ordem do art. 83 da Lei 11.101; estava errado, pois a Lei 14.112/2020 revogou os incisos IV e V e esses créditos integram os quirografários (§ 6º). Corrigido na leitura conceitual registrada abaixo.

- **Segunda leitura, Parte III (Capítulos 8 a 11):** todos os exemplos, tabelas e demonstrações recalculados por script (equivalentes certos CRRA/log/CARA, JB, seguro, Mehra-Prescott, diversificação, GMV, tangente, alocação ótima, decomposição de risco, Hamada, Blume, Fama-French, razão de variâncias, CAR, teoria do prospecto, Bayes, arbitrador alavancado) e a demonstração do CAPM conferida passo a passo. Nenhuma divergência encontrada; nenhuma alteração no texto. Valores de estudos citados (Odean, Barber e Odean, Madrian e Shea) não foram reconferidos nas fontes primárias.

- **Leitura conceitual do livro inteiro (dezembro de 2026):** as leituras anteriores conferiram sobretudo contas; esta conferiu afirmações, e encontrou erros também nas Partes I a III, antes dadas como sem divergência. Principais correções:
  - Conceito: fração c do multiplicador (Cap. 3); convexidade negativa é de títulos resgatáveis pelo emissor, não dos que têm opção de venda (Cap. 5); ordem do art. 83 (Cap. 7); redação da lognormalidade e do critério média-variância (Cap. 8); valor extrínseco de put europeia pode ser negativo (Cap. 14); segunda igualdade do ES só para distribuições contínuas (Cap. 15); acima de 2f* o crescimento fica abaixo de r_f (Cap. 17); direção dos pagamentos no caso Herstatt (Cap. 18).
  - Dados: o Fundo A do Cap. 16 e o exercício 16.3 tinham beta e volatilidade incompatíveis (correlação maior que 1), substituídos; prêmios de opções da seção 14.3 unificados em uma tabela sem arbitragem; spread do exemplo de Merton (Cap. 14) em base contínua (2,01 p.p., antes 2,26). Figuras 22 e 26 refeitas.
  - Acréscimos: Ibovespa como índice de retorno total no futuro de índice (Cap. 13); caso inverso na prova de Modigliani e Miller (Cap. 12); teto do beta dado pela volatilidade (Cap. 16).
  - Apêndice C: respostas sugeridas para os 65 exercícios que não tinham resposta (199 no total), linhas reordenadas, e a resposta do exercício 11.11, que estava numerada como 11.10.
  - Pontuação: ponto e vírgula depois de texto em destaque era consumido pelo Typst e sumia do PDF; corrigido. Duas frações com números na casa dos milhões saíam quebradas (Cap. 13 e resposta 13.6); corrigidas.
  - Recalculados por script: 80 verificações dos Capítulos 15 a 20 e do Apêndice E, sem divergência no livro.
  - Não conferido em fonte primária: art. 83 da Lei 11.101 (resultados de busca), caso Herstatt e metodologia do Ibovespa (conhecimento geral). As respostas conceituais não foram revistas por terceiros.

- **Lei 15.588/2026 (dezembro de 2026):** o Capítulo 20 afirmava que LCI, LCA, CRI e CRA seguiam isentos e citava apenas um projeto noticiado de 7,5%. A lei foi sancionada em 15/12/2026, com retenção de 5% para títulos emitidos a partir de 2027 e preservação dos emitidos e integralizados até 31/12/2026. Texto, exemplo, legenda da Figura, quadro cronológico, resumo, exercício 1 e respostas 1 e 10 atualizados; contas novas: 12,53% e 12,80% líquidos, equivalências de 103,6%, 100,6% e 109,25% do CDI, e indiferença em 89,5% do CDI.

- **Correção da comparação CDB x LCI (dezembro de 2026):** a entrada anterior trazia contas feitas com o atalho p(1 - t), que ignora que o imposto do CDB só é cobrado no resgate. O atalho exagera a vantagem da letra em prazos longos, e duas conclusões do Capítulo 20 estavam erradas: a indiferença "89,5% do CDI" e a LCI de 90% com retenção "ainda 0,07 p.p. acima" do CDB acima de 720 dias. Pela conta exata (CDI de 14,65%, capitalização diária), o empate com um CDB de 100% é de 88,3% do CDI em 720 dias, 91,2% em três anos e 92,2% em cinco, e a LCI de 90% com 5% perde do CDB em três anos (12,51% contra 12,69% ao ano). Texto, exemplo, Figura 34 e resposta 20.1 refeitos.
