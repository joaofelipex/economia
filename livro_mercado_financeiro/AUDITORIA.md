# Auditoria do livro *Mercado Financeiro*

Revisão de dezembro de 2026. O texto dos 27 capítulos e do apêndice foi lido em busca de erros de conceito, de conta e de fato datado.
O livro usa quatro capítulos de `base.typ` (Renda Fixa, Renda Variável, Fundos e Tributação) e os arquivos de `cap/`. O restante de
`base.typ` é texto antigo que não entra no PDF e não foi revisto.

## O que foi conferido

| Verificação | Resultado |
|---|---|
| Contas escritas no texto | 820 igualdades recalculadas por script; 62 apontadas, todas por arredondamento ou por notação de porcentagem |
| Exemplos numéricos | Refeitos à medida que os capítulos foram lidos |
| Remissões a capítulos | Coincidem com a numeração impressa |
| Compilação | `build3.py` termina sem erro |

## Principais erros corrigidos

| Tema | Erro | Correção |
|---|---|---|
| Isenções de IR | LCI, LCA, CRI, CRA e LIG tratados como isentos sem prazo | Retenção de 5% para títulos emitidos a partir de 2027 (Lei 15.588/2026) |
| CDB x LCI | Conta curta usada em prazos longos | Conta exata, com o imposto só no resgate |
| DI futuro | Sentido da posição invertido | Quem compra taxa ganha quando ela sobe |
| Hedge cambial | Quem paga e quem recebe o diferencial de juros | O vendedor de dólar futuro recebe; o comprador paga |
| Percentual do CDI | "A multiplicação subestima" dito como regra geral | Só acima de 100%; abaixo, superestima |
| Cupom | Dizia que o cupom reduz o risco de reinvestimento | O cupom cria esse risco; o zero cupom levado ao vencimento não o tem |
| Curva de juros | *Barbell* perderia com curva mais plana; *rolldown* somado ao carrego | *Barbell* perde com curva mais inclinada; as duas parcelas foram separadas |
| Comparação de fundos | Fundo com IR de 15% contra CDB com 17,5% | Mesma alíquota; o fundo DI passa a render menos que o CDB |
| Fundos fechados | Citados como livres de come-cotas | A maioria passou a ter come-cotas (Lei 14.754/2023) |
| Corrida bancária | Chamada de dilema dos prisioneiros | Jogo de coordenação |
| Intervalo de confiança | Definição errada | Definição frequentista |
| Regras e fatos datados | Tesouro Direto só em D+1, CPA-10/CPA-20/CEA, seguros no Código Civil, inflação de 1990 a 1994, casos JBS, Banco Santos e PanAmericano | Atualizados |

## Segunda revisão

Uma segunda leitura independente, dos mesmos capítulos, achou outros erros, também corrigidos. Os principais: o imposto do PGBL calculado
como se todo aporte tivesse mais de 10 anos; o Sharpe máximo esperado por acaso acima do valor correto; Tesouro IPCA+ contra debênture sem
contar o diferimento do IR; a custódia do Tesouro Selic cobrada onde há isenção; o gabarito da árvore binomial com o sinal trocado; e um
*spread* sobre o CDI calculado por subtração.

## O que ainda depende de conferência

- Nenhum especialista humano revisou o livro.
- Estes pontos foram vistos em notícias, páginas institucionais ou resumos de busca, e não no texto oficial: fim do IOF sobre seguros em 2027, Tesouro Reserva,
  certificações da ANBIMA, tributação do aluguel de ações, horário do resgate no Tesouro Direto e Lei 15.040/2024.
- A Lei 14.803/2024 (escolha do regime da previdência) foi citada de memória.
- As leituras recomendadas não foram conferidas contra as obras.
- Cada capítulo traz uma nota que diz o que foi conferido em fonte oficial.
