# Briefing para o agente revisor

Livro: *Investimentos, Economia e Mercado Financeiro* (Typst, 20 capítulos, 6 partes, apêndices A a F). Texto acadêmico em português, sem código Python. Arquivos em `livro_investimentos/`: `parte1.typ` a `parte6.typ` (capítulos), `apendices.typ` (notação, glossário, respostas, bibliografia, casos), `AUDITORIA.md` (histórico de conferências).

## 1. Sua tarefa

Revisar de forma **independente** os trechos abaixo e dizer, para cada afirmação, se está correta, incorreta, desatualizada ou não verificável. Não confie na `AUDITORIA.md`: ela diz o que o autor conferiu, não o que está certo.

Escopo, em ordem de prioridade:

1. **Capítulo 20** (`parte6.typ`, seções 20.1 a 20.7): tributação.
2. **Capítulo 19** (`parte6.typ`, seções 19.1 a 19.7): regulação, suitability e PLD/FTP.
3. **Capítulos 4 a 6** (`parte2.typ`): matemática financeira, duration, convexidade, estrutura a termo.
4. **Capítulos 1, 7 e 13** nos pontos de norma e especificação (Basileia, FGC, contratos da B3).

## 2. Regras de trabalho

- **Não edite os arquivos do livro.** Entregue um relatório; o autor decide o que aplicar.
- Use fontes primárias: textos consolidados da Câmara (`www2.camara.leg.br/legin/...normaatualizada`), Planalto, normas da CVM (`conteudo.cvm.gov.br`), Banco Central (`bcb.gov.br`, `normativos.bcb.gov.br`), Receita Federal (`gov.br/receitafederal`), B3. Imprensa e blogs não bastam.
- Para cada achado, informe: trecho (arquivo e seção), o que o livro diz, o que a fonte diz, link ou citação do dispositivo, e sua confiança (alta, média, baixa).
- Diferencie **erro** (o texto contradiz a fonte) de **desatualização** (a norma mudou) e de **imprecisão** (correto, mas incompleto ou ambíguo).
- Se não conseguir acessar uma fonte, diga isso; não complete de memória.
- A data de referência do livro é dezembro de 2026. Os dados correntes (Selic, taxas, valores) são ilustrativos por decisão editorial e **não** precisam ser atualizados; norma, alíquota e especificação precisam estar corretas na data de referência.

## 3. Afirmações a conferir

### Capítulo 20: tributação

Já conferidas pelo autor em texto consolidado da Câmara (refaça a conferência):

| Afirmação do livro | Base indicada |
|---|---|
| Ações: isenção de vendas até R$ 20.000 por mês, só no mercado à vista de ações; todo o ganho do mês é tributado se o limite for ultrapassado; 15% (comum) e 20% (day trade); ETF, BDR e cotas de FII ficam fora da isenção | Lei 11.033/2004, arts. 3º, I, e 2º; Receita Federal |
| LCI e CRI isentos; LCA, CRA e outros do agronegócio isentos | Lei 11.033/2004, art. 3º, II e IV |
| Debêntures incentivadas (Lei 12.431) com 0% para pessoa física, para emissões até 31/12/2030 | Lei 12.431/2011, art. 2º, I e § 1º |
| Debêntures de infraestrutura (Lei 14.801/2024) seguem as alíquotas da renda fixa, sem isenção | Lei 14.801/2024, art. 2º |
| Rendimentos de FII isentos para pessoa física com 100 cotistas ou mais, cotas em bolsa ou balcão organizado, cotista com menos de 10% | Lei 11.033/2004, art. 3º, III e § 1º (redação da Lei 14.754/2023) |
| Ganho de capital na venda ou resgate de cotas de FII a 20% | Lei 8.668/1993, art. 18 |
| PGBL: dedução limitada a 12% do total dos rendimentos na base de cálculo, condicionada à contribuição ao regime geral ou próprio | Lei 9.250/1995, art. 8º, II, e; Lei 9.532/1997, art. 11 |
| Tabela regressiva da previdência: 35%, 30%, 25%, 20%, 15%, 10% (2, 4, 6, 8, 10 anos) | Lei 11.053/2004, art. 1º |
| A escolha do regime é feita até o primeiro resgate ou a conversão em renda | Lei 14.803/2024 (não lida pelo autor) |
| Renda fixa: tabela regressiva de 22,5%, 20%, 17,5% e 15% | Lei 11.033/2004, art. 1º |

Não conferidas ou conferidas só em fonte secundária (prioridade alta):

- Dividendos: Lei 15.270/2025 (retenção acima de R$ 50 mil por mês por fonte pagadora, imposto mínimo para altas rendas, isenção ampliada até R$ 5 mil por mês, vigência em 2026) e Lei Complementar 224 (JCP a 17,5% a partir de 2026). Confira valores, gatilhos, vigência e regras de transição.
- IOF em aportes de VGBL: Decreto 12.499/2025 (5% sobre aportes acima de R$ 300 mil até 31/12/2025, e regra a partir de 2026). Confira se o decreto ainda está em vigor e o texto exato.
- Come-cotas e regime dos fundos: Lei 14.754/2023 (15% e 20%, datas de maio e novembro, exceções por tipo de veículo como FIP, FIDC e ETF).
- Exterior: tributação anual a 15% de aplicações financeiras e de entidades controladas (Lei 14.754/2023).
- MP 1.303/2025: o livro diz que perdeu a vigência sem ser convertida. Confira.
- PL de novembro de 2026 que tributaria a 7,5% LCI, LCA, CRI, CRA e debêntures incentivadas (citado como PL 5.853/2026): o autor não o localizou em fonte oficial. Diga se existe e o que prevê; se não achar, recomende remover o trecho.
- Compensação de prejuízos e DARF mensal na renda variável; tributação de derivativos (15%, 20% day trade) e de BDRs.
- Seção 20.6 (sucessão e planejamento): ITCMD e regras de previdência na herança.

### Capítulo 19: regulação

- Resoluções CVM 19, 21, 30, 35, 50, 160 e 175: número e assunto de cada uma na tabela da seção 19.2; conferir se não foram revogadas ou substituídas.
- Resolução CVM 30: prazo de 24 meses refere-se à reclassificação de produtos; intervalo máximo de 5 anos para o perfil (via norma de PLD).
- Resolução CVM 50: comunicação ao COAF em 24 horas após a conclusão da análise (art. 22, § 3º); guarda por no mínimo 5 anos (art. 26); atualização cadastral em até 5 anos; influência significativa com mais de 25% do capital.
- "Em julho de 2026, a CVM alterou pontualmente a Resolução 50 (Resolução CVM 245)": confirmar número, data e conteúdo.
- Leis citadas: 6.385/1976, 6.404/1976, 9.613/1998, 13.260/2016, 13.810/2019, 13.709/2018, 11.101/2005 (falência), LC 179/2021 (autonomia do BCB).
- Informação privilegiada e manipulação (seção 19.6): dispositivos citados no texto (em geral, Lei 6.385/1976, arts. 27-C a 27-E), penas e prazos; confira o que o livro de fato cita.
- Matemática de falsos positivos: precisão de 1,77% (0,9 × 0,001 / (0,9 × 0,001 + 0,05 × 0,999)). Recalcular.

### Capítulos 4 a 6: matemática (peça verificação numérica independente)

- Todos os exemplos numéricos, as fórmulas de PU, duration de Macaulay e modificada, convexidade, DV01, bootstrap de taxas a termo, Nelson-Siegel e Svensson.
- Respostas dos exercícios numéricos no Apêndice C (`apendices.typ`).
- Convenções brasileiras: base 252 dias úteis, PU de LTN e DI1, NTN-F e NTN-B.

### Outras normas e especificações

- Basileia III no Brasil: PR 8%, Nível I 6%, Capital Principal 4,5%, ACP Conservação 2,5% (Resoluções CMN 4.958/2021 e BCB 200/2022). Valores vigentes dos adicionais contracíclico e sistêmico não foram verificados.
- FGC: R$ 250 mil por CPF ou CNPJ e por instituição, teto de R$ 1 milhão a cada quatro anos; regra de 2026 sobre limite de captação (suposto teto de 10 vezes o patrimônio líquido), que o livro não trata.
- B3: DI1 (100.000 pontos no vencimento, 252 dias úteis), DOL (US$ 50.000), WDO (US$ 10.000), vencimento no primeiro dia útil.
- Liquidação D+1 em ações (Capítulo 18).

## 4. Pontos que não são seus

- Estilo, tipografia e design.
- Atualização de dados correntes (Selic, CDI, câmbio): são ilustrativos.
- Bibliografia: já foi conferida no Crossref (100 de 134 entradas); só aponte erro se esbarrar em um.

## 5. Formato do relatório

Entregue uma tabela por capítulo com as colunas: `local`, `o que o livro diz`, `o que a fonte diz`, `fonte`, `classificação` (erro, desatualizado, impreciso, correto, não verificável), `confiança`, `correção sugerida`. Termine com: (a) os cinco achados mais graves, (b) o que você não conseguiu verificar e por quê.
