# Auditoria das apostilas CFA Nível I

Primeira edição, dezembro de 2026. Programa de 2027: 10 assuntos, 102 módulos.

## O que foi feito
- **Escrita e revisão separadas.** O texto foi redigido por agentes de inteligência artificial, em 16 partes. Cada parte foi revisada por outro agente, que não participou da redação.
- **Questões às cegas.** Os revisores resolveram as 1139 questões (959 dos módulos e 180 do simulado) em uma versão sem gabarito, antes de ver as respostas. Bateram 1135. Nas 4 divergências, a conta do revisor coincidia com o gabarito e a letra tinha sido anotada errada. Nenhum gabarito mudou de conteúdo.
- **Questões reescritas depois.** As que mudaram de redação, de alternativas ou de ordem após essa etapa foram relidas uma a uma, mas não passaram por nova resolução às cegas.
- **Contas.** Os scripts em `verificacao/` recalculam 4.625 resultados publicados, com zero divergências. Uma segunda passada procurou tolerâncias folgadas que escondessem erro de arredondamento.
- **Diagramação.** Nenhuma palavra ultrapassa a margem direita nas mais de 900 páginas do volume único. Como cada módulo começa em página nova, alguns terminam em página com poucas linhas. As páginas foram vistas em imagem por amostra, e não todas na versão final.

## Resultado da revisão por parte

| Parte | Questões às cegas | Principais correções |
|---|---|---|
| Quantitativos 1 a 6 | 70 de 70 | 8 ajustes de redação e precisão (calculadoras, GIPS); nenhum erro de conta ou conceito |
| Quantitativos 7 a 11 | 57 de 57 | T do intercepto 3,59 (era 3,60, escondido por tolerância); notação de μ entre módulos 6 e 9 e 2 enunciados precisados; correlação do mód. 8; CVM 19 e 21 e LGPD art. 20 citados |
| Economia | 84 de 84 | Novo exemplo de breakeven e shutdown com poder de mercado; dumping, HHI de 2023, sétimo indicador defasado, LC 239/2026, financiamento do déficit externo |
| Finanças Corporativas | 75 de 76 | 1 alternativa ambígua (mód. 7, q. 7); oferta subsequente e secundária distinguidas; voto plural, IAS 7 e IFRS 7, base da Lei 15.270 precisados |
| Demonstrações 1 a 6 | 70 de 70 | 1 questão ambígua refeita (mód. 5, q. 9: forma exata e curta do FCFF em IFRS), CPC 03 até 2026 e a partir de 2027, LPA diluído com prejuízo, estoques no RIR |
| Demonstrações 7 a 12 | 66 de 66 | Incluídos teste do intangível de vida indefinida (US GAAP), caixa do arrendador; corrigidos spin-off, regra da SEC sobre não recorrentes, leitura do DuPont, caso Americanas |
| Ações 1 a 6 | 65 de 65 | 3 erros de conteúdo: liquidez corrente após dividendo ou recompra (sempre cai), preferencial não cumulativa, base da maioria; 4 imprecisões (França, China, ordens ocultas, Lei 15.270) |
| Ações 7 a 12 | 65 de 65 | 1 erro conceitual (juros não justificam desconto em EV/EBITDA, mód. 7); grafia na tabela PESTLE; recomendações de venda com dado da FactSet; CAPM e modelos fundamentais precisados; caso integrado refeito por outra rota |
| Renda Fixa 1 a 7 | 75 de 76 | 1 regra invertida no mód. 2 (quem paga pela opção embutida); credit-linked coupon incluído; Lei 15.588/2026 (LCI, LCA, CRI, CRA); liquidação; commercial paper |
| Renda Fixa 8 a 13 | 60 de 61 | 11 ajustes de texto: curva DI x pré, condição da duração efetiva do resgatável, síntese de convexidade com causa invertida |
| Renda Fixa 14 a 19 | 61 de 61 | 1 erro de conceito com número: garantia da operacional e subordinação estrutural (mód. 16: 75% para todos virou 70% e 82,5%); questão 7 do mód. 15 trocada; ajustes em 14, 15, 18, 19; leis 13.097, 14.430, 11.101 lidas na fonte |
| Derivativos | 103 de 104 | 4 enunciados dependiam de convenção não declarada (valor de exercício em valor presente, sinal da taxa) e foram precisados; valor do termo de câmbio com as duas formas; contratos da B3 conferidos na bolsa |
| Investimentos Alternativos | 77 de 77 | 18 correções: distância do catch-up na figura 1, responsabilidade do LP, juros da dívida privada, diferenças de TIR de infraestrutura (0,85 e 2,62), PPP, FII (Lei 8.668), LTCM, risco de cripto na carteira; correlações com fonte (Gorton e Rouwenhorst 2006; Oikarinen, Hoesli e Serrano 2011; FMI) |
| Construção de Carteiras | 89 de 89 | 1 erro de fato (ordem histórica de risco desde 1926, mód. 1); definição de gestão de risco reescrita (próxima do currículo); drivers e métricas; CMN e Banco Central; ordem das alternativas embaralhada em 8 questões |
| Ética 1 a 5 | 58 de 58 | Corrigidos: composição do comitê disciplinar e declaração do candidato (2), figura do processo disciplinar, limite do I(D) (3), definições, casos e 4 questões próximos do Handbook reescritos; CVM 30/44/62, Lei 6.385 e LGPD confirmadas na fonte |
| Ética 6 a 10 | 60 de 60 | Corrigidos: prazo de sete anos ambíguo (mód. 10), ordem de saída e denúncia (6), trechos próximos do Handbook reescritos (6,7,8,9, dados_p2), quadros CVM com norma e artigo (19,20,21,35) |

## O que não foi confirmado
- **Quantitativos 1 a 6:** documentos GIPS, S&P DJI e Nikkei vistos só por busca.
- **Quantitativos 7 a 11:** LGPD lida por resumo.
- **Economia:** BIS e Conference Board só por busca.
- **Finanças Corporativas:** regulamento do Novo Mercado de 2026 só pela página da B3; Jensen (1986) sem confirmação de páginas.
- **Demonstrações 1 a 6:** SEC (prazos, proposta semestral) e ASC 230 por fonte secundária.
- **Demonstrações 7 a 12:** SEC, FASB e IFRS por fonte secundária; alíquota de 34% em material da Receita de 2023; spin-off e intangível de vida indefinida sem consulta à norma.
- **Ações 1 a 6:** SEC, FINRA, Légifrance e AktG só por busca; ações A/B/H e lotes no Japão.
- **Ações 7 a 12:** contagens do ICB em documento de 2020; níveis da B3 e sites de FTC e DOJ não abertos.
- **Renda Fixa 1 a 7:** Tesouro dos EUA, SEC, IRS só por busca; divergência sobre quem participa diretamente dos leilões brasileiros.
- **Renda Fixa 8 a 13:** Federal Reserve, Tesouro Direto e manual de curvas da B3 só por busca.
- **Renda Fixa 14 a 19:** retenção de 5% só por busca; RCF da Moody's não lida na íntegra.
- **Derivativos:** cupom de CDS e perdas de 2008 só por busca.
- **Investimentos Alternativos:** fatos de cripto só por busca; artigos vistos só em resumo.
- **Construção de Carteiras:** Tversky e Kahneman, CMN 4.557 e 4.994 só por busca.
- **Ética 1 a 5:** quadro de decisão em 4 blocos e influências situacionais (só conhecimento do revisor); Anbima não conferida.
- **Ética 6 a 10:** nada relevante; 6 itens reescritos só conferidos pelo revisor.

## Limites
- **Não houve revisão por pessoas**, nem por titulares da designação CFA. A leitura dos agentes pode deixar passar erros que um especialista veria.
- O currículo oficial não é público e não foi consultado. A cobertura foi conferida contra o programa oficial (*topic outlines*), e não contra os textos do CFA Institute. Convenções próprias do currículo podem diferir em detalhes.
- A checagem de originalidade foi por leitura, sem comparação automática com materiais de cursos.
- Os quadros "No mercado brasileiro" não caem na prova e refletem as normas consultadas em dezembro de 2026.
