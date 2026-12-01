# Auditoria e revisão editorial: *Investimentos, Economia e Mercado Financeiro*

Relatório da auditoria feita sobre os 20 capítulos e os 4 apêndices (140 páginas no PDF atual, com 32 figuras). Este documento separa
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
| 1 | Bibliografia com 28 entradas, enquanto o texto citava mais de 100 trabalhos | Alta | Apêndice D refeito: 134 entradas em ordem alfabética, com todas as citações cobertas |
| 2 | Prefácio com frase quebrada ("o leitor que deseje o livro é deliberadamente conceitual…") por uma substituição automática anterior | Alta | Prefácio reescrito e ampliado (estrutura, legenda das caixas, roteiros de leitura, convenções) |
| 3 | Prefácio dizia que a matemática financeira era "tratada de forma resumida" no Capítulo 4, que já é um capítulo completo | Média | Removido |
| 4 | Tabela do Capítulo 2 com a última coluna esmagada; tabelas dos Capítulos 1, 6, 8, 12, 14, 16 e 18 com larguras de coluna desbalanceadas | Média | Larguras ajustadas |
| 5 | Grafia "prevêem" (pré-acordo ortográfico), "superavaliadas", "ganho se se mover" | Baixa | Corrigidos para "preveem", "sobreavaliadas", "ganho caso se mova" |
| 6 | Notação e glossário curtos (9 símbolos e 14 termos) frente à terminologia usada | Média | Apêndice A com 18 linhas e Apêndice B com 64 termos |
| 7 | Capítulos sem objetivos de aprendizagem | Baixa | Caixa "O que você vai aprender" no início de cada capítulo |
| 8 | Erro de conversão de taxa mensal no Capítulo 4 (1,13 → 0,99% em vez de 1,02%) e outros erros numéricos de rascunho | Média | Corrigidos durante a redação; o texto atual foi recalculado |

## 4. Itens que ainda exigem conferência

### 4.1 Alta prioridade: normas e tributação (mudam com frequência)

O texto marca esses pontos como "confira", e os Capítulos 1, 2, 3, 7, 19 e 20 trazem aviso de data de referência. Mesmo assim, antes de qualquer uso
profissional, conferir **no texto oficial**:

| Tema | O que conferir | Onde |
|---|---|---|
| Dividendos (Lei 15.270/2025) | Retenção de 10% sobre o valor *total* pago no mês acima de R$ 50 mil (ou só sobre o excedente?); imposto mínimo; regra de transição para lucros até 2025; Simples Nacional | Planalto, Receita Federal |
| JCP (LC 224/2025) | Alíquota de 17,5% a partir de 2026; regra de transição | Planalto, Receita |
| LCI, LCA, CRI, CRA, debêntures incentivadas | Isenção mantida em 2026; situação do PL 5.853/2026 (proposta de 7,5%) | Congresso, Receita |
| Ações | Isenção de R$ 20 mil/mês; 15% e 20%; tratamento de ETFs, BDRs e FIIs | Receita |
| Fundos | Come-cotas; Lei 14.754/2023; fundos fechados, exclusivos e investimentos no exterior | Planalto, Receita |
| IOF sobre VGBL | Vigência e limites em 2026 (as fontes divergiram) | Decreto e Receita |
| PGBL/VGBL | Limite de dedução de 12%; tabelas regressiva e progressiva | Receita, Susep |
| Resoluções CVM | Números e escopo das Resoluções 19, 21, 30, 35, 50 (alterada pela 245/2026), 160 e 175; limiar de 25% do beneficiário final e prazos de guarda de registros da Resolução 50 (**não confirmados**) | CVM |
| Suitability | Limiares de R$ 1 milhão e R$ 10 milhões e prazo de 24 meses (confirmados em fonte secundária) | Resolução CVM 30 |
| FGC | R$ 250 mil por CPF por instituição e R$ 1 milhão a cada 4 anos; regras de captação endurecidas pelo CMN em 2026 | FGC, CMN |
| Política monetária | Selic de 13,75% (Copom de 4/11/2026); decisão de 8 e 9/12/2026 **não verificada**; meta contínua de 3% com tolerância de 1,5 ponto | Banco Central |
| Estrutura | Composição do CMN; parâmetros brasileiros de Basileia III (adicionais de capital) | Banco Central |
| Infraestrutura | Ciclo de liquidação D+2 e projeto D+1 (previsto para 2028); especificação dos contratos DOL e WDO e do ajuste do DI1 | B3 |
| Falência e recuperação | Ordem de pagamento do art. 83 (Lei 11.101/2005, com a Lei 14.112/2020) | Planalto |
| Contabilidade bancária | Resolução CMN 4.966 (perda esperada, em vigor desde 2025) | Banco Central |

### 4.2 Média prioridade: evidências empíricas e episódios citados de memória

Números atribuídos a estudos ou casos, que devem ser conferidos nas fontes antes de citação:
Odean (1998): 14,8% contra 9,8%; Barber e Odean (2000): 11,4% contra 17,9%; Madrian e Shea (2001): 37% para 86%;
Ibbotson e Kaplan (2000): 90%, 40% e 100%; Tversky e Kahneman (1992): parâmetros $alpha = 0,88$, $lambda = 2,25$, $delta = 0,61$;
Lo (2002), erro-padrão do Sharpe; Altman (1968), zonas 2,99 e 1,81; King e Levine (1993); Arcand, Berkes e Panizza (2015);
Mehra e Prescott (1985); 3Com e Palm (Lamont e Thaler, 2003);
Barings (cerca de 800 milhões de libras), Société Générale (4,9 bilhões de euros), Knight Capital (440 milhões de dólares),
Metallgesellschaft (cerca de 1 bilhão), Orange County (1,7 bilhão), Sadia e Aracruz (2008); dados de mercado de crédito privado de 2025 e 2026
(emissões, spreads, inadimplência), de fontes secundárias.

### 4.3 Baixa prioridade: bibliografia

Todos os volumes, números e anos das 134 referências foram escritos de memória. Os anos e autores são, em geral, confiáveis, mas é provável que
haja imprecisões em volume e edição. Itens como Svensson (1994, *NBER Working Paper* 4871) e CPMI-IOSCO (2012) merecem conferência prioritária.

### 4.4 Premissas e valores hipotéticos

Os exemplos marcados como "hipotético" (curva de juros do Capítulo 6, índice a 130.000 pontos, câmbio, dívida/PIB, margem de 6%, WACC etc.) são
ilustrações, e não dados de mercado. Não devem ser usados como parâmetros.

## 5. Decisões editoriais adotadas

- **Idioma e ortografia:** português do Brasil, com o Acordo Ortográfico de 1990; vírgula decimal e ponto de milhar.
- **Anglicismos:** termos consagrados no mercado (*hedge*, *swap*, *spread*, *duration*, *benchmark*, *call*, *put*) são mantidos em redondo; termos menos comuns aparecem em itálico. Há pequena variação de uso de itálico entre capítulos, sem prejuízo ao entendimento.
- **Notação:** $mu$ e $sigma$ para retorno esperado e volatilidade; $r$ ora é taxa, ora retorno logarítmico (indicado no contexto e no Apêndice A); $rho$ é correlação nos capítulos de carteiras e rô nas gregas.
- **Exemplos:** valores hipotéticos são sinalizados no título ou no texto; os resultados numéricos foram recalculados.
- **Sem código:** por decisão do autor, o livro não contém programação nesta edição.

## 6. Lacunas e recomendações para a próxima edição

1. **Figuras (feito).** Foram incluídas 32 figuras vetoriais (fronteira eficiente e CML, SML, curvas de juros e Nelson-Siegel, payoffs de opções, VaR e ES, ciclo de liquidação, entre outras), com os números dos exemplos do texto; o gerador está em `figuras/gerar_figuras.py`. O livro continua sem gráficos com dados reais de mercado.
2. **Revisão por especialistas**, em especial de direito tributário (Cap. 20), regulação de mercado de capitais (Cap. 19) e matemática financeira aplicada (Caps. 4 a 6).
3. **Conferência da bibliografia** em base acadêmica e inclusão de DOI.
4. **Índice remissivo** e lista de símbolos por capítulo.
5. **Estudos de caso brasileiros** (Americanas, crise de 2008 no Brasil, Plano Real, crises de câmbio) para ilustrar os Capítulos 3, 7, 13 e 15.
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
| Bibliografia incompleta (seção 3, item 1) | Resolvido | 134 entradas; todas as citações do texto têm entrada correspondente. Conteúdo das entradas ainda não conferido contra as obras (seção 4.3) |
| Prefácio quebrado e desatualizado (itens 2 e 3) | Resolvido | Prefácio reescrito |
| Tabelas desbalanceadas (item 4) | Resolvido | Larguras ajustadas nos Capítulos 1, 2, 6, 8, 12, 14, 16 e 18 |
| Grafia (item 5) | Resolvido | Três correções |
| Notação e glossário (item 6) | Resolvido | 18 linhas de notação e 64 termos |
| Objetivos de aprendizagem (item 7) | Resolvido | Em todos os 20 capítulos |
| Figuras (seção 6, item 1) | Resolvido | 32 figuras; sem dados reais de mercado |
| Design e tipografia | Feito | Fontes livres embutidas, capa, caixas e tabelas redesenhadas |
| Conferência de normas e tributação (seção 4.1) | **Pendente** | Nenhuma conferência nova desde a auditoria; depende de texto oficial ou de especialista |
| Evidências e episódios de memória (seção 4.2) | **Pendente** | Idem |
| Conferência da bibliografia (seção 4.3) | **Pendente** | Idem |
| Revisão por especialistas (seção 6, item 2) | **Pendente** | Principalmente Capítulos 19 e 20 |
| Índice remissivo (seção 6, item 4) | Pendente | Possível de gerar |
| Estudos de caso brasileiros (seção 6, item 5) | Pendente | Possível de escrever |
| Exercícios com dados reais (seção 6, item 7) | Adiado | Depende da etapa computacional, por decisão do autor |

**Observação sobre a Selic.** O texto registra a Selic de 13,75% (Copom de 4/11/2026). A reunião de 8 e 9/12/2026 ainda não havia ocorrido na data de redação, e o Capítulo 3 deve ser revisado depois dela.
