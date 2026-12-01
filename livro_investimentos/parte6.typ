#import "estilo.typ": *

= Parte VI --- Infraestrutura, Regulação e Tributação

== Capítulo 18 --- Operações de investimento: custódia, liquidação e conciliação

=== 18.1 Posições, movimentações e saldos

Três conceitos estruturam a informação de uma carteira. A #strong[posição] é a quantidade (e o valor) de cada ativo em uma data. A #strong[movimentação] é cada evento que altera a posição (compra, venda, aporte, resgate, amortização, evento corporativo).
O #strong[saldo] é o valor financeiro resultante. A relação contábil é
$ "Posição"_t = "Posição"_(t-1) + sum "Movimentações"_t, $
e qualquer divergência entre a posição calculada e a posição registrada por um terceiro (custodiante, depositário) é uma #emph[quebra] a ser investigada.

=== 18.2 Custódia

A #strong[custódia] compreende guarda, controle da titularidade e processamento de eventos (dividendos, juros, bonificações, desdobramentos). Em estruturas modernas, a titularidade é escritural: o ativo existe como registro em um depositário central,
e o custodiante mantém a conta do investidor. #strong[Consolidação] é a reunião, em uma visão única, de posições distribuídas em várias instituições, condição para medir risco e desempenho de um patrimônio inteiro.

=== 18.3 Negociação, compensação e liquidação

Entre a execução e a transferência final há um intervalo. A #strong[liquidação] pode ser #emph[bruta] (cada operação isoladamente) ou #emph[líquida] (apuração de saldos multilaterais, reduzindo a necessidade de liquidez).
O princípio de #strong[entrega contra pagamento] (DvP) assegura que o ativo só é entregue se o pagamento ocorrer, eliminando o risco de principal. O ciclo e os prazos variam por mercado; no mercado de ações brasileiro, o prazo padrão de liquidação é de dois dias úteis após a negociação (D+2),
e títulos públicos e outros instrumentos podem liquidar em D+0 ou D+1. Confira os prazos vigentes.

=== 18.4 Conciliação

A #strong[conciliação] compara duas fontes independentes, tipicamente a posição e o saldo do sistema interno com o extrato do custodiante e com o do banco. Um processo robusto segue o roteiro:

+ Extrair as bases com a mesma data de corte.
+ Padronizar identificadores (ISIN, CNPJ, código do ativo).
+ Comparar quantidade e valor, com tolerância definida.
+ Classificar as quebras (timing, preço, quantidade, evento não registrado, erro de cadastro).
+ Corrigir na origem, registrar o motivo e acompanhar o prazo de resolução.

```python
import pandas as pd
interno = pd.DataFrame({"ativo": ["PETR4", "VALE3", "LFT"], "qtd": [1000, 500, 20]})
custodia = pd.DataFrame({"ativo": ["PETR4", "VALE3", "LFT"], "qtd": [1000, 480, 20]})
m = interno.merge(custodia, on="ativo", suffixes=("_int", "_cust"))
m["quebra"] = m["qtd_int"] - m["qtd_cust"]
print(m[m["quebra"] != 0])
```

```
   ativo  qtd_int  qtd_cust  quebra
1  VALE3      500       480      20
```

=== 18.5 Rentabilidade de fundos: cota e patrimônio

Em um fundo, o investidor possui cotas. O valor da cota é $"cota"_t = "PL"_t / "número de cotas"_t$, e o retorno entre duas datas é a variação da cota, líquida de taxa de administração (que é provisionada diariamente no PL).
Aplicações e resgates convertem-se em cotas pelo valor de cota do dia da conversão, que pode ser D+0, D+1 ou posterior conforme o regulamento; a liquidação financeira ocorre em outra data. O desconhecimento desses prazos é fonte comum de erro em projeções de caixa.

=== 18.6 Qualidade e integridade da informação

Controles recomendados: separação de funções (quem executa não aprova), dupla conferência (#emph[four eyes]), trilha de auditoria, validação automática de limites e formatos, e documentação de fontes. O risco operacional é frequentemente um risco de dados:
um ativo com identificador errado, um evento corporativo omitido ou uma planilha com fórmula alterada produzem perdas sem que o mercado tenha se movido.

#atencao[
  Automatizar um processo com erro apenas acelera o erro. Antes de automatizar, mapeie o processo, defina controles e testes e mantenha a revisão humana sobre exceções.
]

#resumo[
  Posição, movimentação e saldo formam a base da informação. Custódia guarda e processa eventos; liquidação DvP elimina risco de principal; conciliação independente detecta divergências. Controles de dados são parte do controle de risco.
]

#exercicios[
  + Descreva o princípio de entrega contra pagamento e o risco que ele elimina.
  + Um fundo tem PL de R\$ 10.000.000 e 8.000.000 de cotas. Qual o valor da cota? Se um investidor aplicar R\$ 50.000, quantas cotas receberá (sem taxas)? Resposta: R\$ 1,25; 40.000 cotas.
  + Liste três causas possíveis de uma quebra de quantidade entre sistema interno e custodiante.
]

== Capítulo 19 --- Regulação, suitability e prevenção à lavagem de dinheiro

=== 19.1 Fundamentos da regulação de mercado de capitais

A regulação de mercado de capitais justifica-se por falhas de mercado: assimetria de informação, externalidades (risco sistêmico) e conflitos de interesse entre intermediários e clientes. Seus pilares são
#emph[transparência] (#emph[disclosure]), #emph[conduta] (deveres de lealdade, diligência e informação), #emph[prudência] (capital e liquidez) e #emph[integridade do mercado] (combate a manipulação e a uso de informação privilegiada).

=== 19.2 Arcabouço aplicável a gestão e distribuição

Entre as normas mais relevantes para quem atua com investimentos no Brasil estão, na regulação da CVM, as que tratam de administração de carteiras de valores mobiliários, de consultoria, de fundos de investimento, de adequação de produtos ao perfil do cliente
(suitability) e de prevenção à lavagem de dinheiro. Os instrumentos mudam; consulte os normativos vigentes no site da CVM e do Banco Central, e as regras de autorregulação aplicáveis (por exemplo, códigos da Anbima).

#mercado[
  Como referência de partida (verifique a versão vigente): Resolução CVM 21 (administração de carteiras), Resolução CVM 19 (consultoria), Resolução CVM 30 (suitability), Resolução CVM 50 (PLD-FT) e Resolução CVM 175 (fundos de investimento);
  e a Lei 9.613/1998 (lavagem de dinheiro).
]

=== 19.3 Suitability

O dever de #strong[adequação] (suitability) obriga o intermediário a verificar se produto, serviço ou operação é compatível com os objetivos de investimento, a situação financeira e o conhecimento do cliente. Seu processo inclui:

+ Levantamento de perfil: objetivos, horizonte, situação financeira, experiência e tolerância a risco.
+ Classificação do cliente (e dos produtos, por risco e complexidade).
+ Verificação de compatibilidade antes da recomendação e, quando incompatível, alerta formal e registro da decisão do cliente.
+ Atualização periódica do perfil e guarda de evidências.

O #strong[conflito de interesses] (por exemplo, comissão maior em produto menos adequado) exige divulgação e gestão, e o dever fiduciário do consultor impõe o interesse do cliente em primeiro lugar.

=== 19.4 KYC e PLD-FT

#definicao("lavagem de dinheiro")[
  Processo de dissimular a origem de recursos ilícitos para que pareçam legítimos, tipicamente em três fases: #strong[colocação] (inserção no sistema), #strong[ocultação] (camadas de transações para dificultar o rastro) e #strong[integração] (retorno à economia com aparência legal).
]

O programa de PLD-FT (prevenção à lavagem de dinheiro e ao financiamento do terrorismo) apoia-se em: #strong[Conheça seu Cliente] (KYC: identificação, beneficiário final, origem do patrimônio, pessoas expostas politicamente),
#strong[abordagem baseada em risco] (diligência proporcional ao risco de cliente, produto, canal e geografia), #strong[monitoramento] de operações atípicas e #strong[comunicação] de operações suspeitas ao COAF (Conselho de Controle de Atividades Financeiras).
Exemplos de sinais de alerta: movimentação incompatível com a capacidade financeira, fracionamento para evitar limites, uso de terceiros sem justificativa, resistência em fornecer informações.

#atencao[
  Comunicar ao COAF não é acusar: é cumprir o dever legal de reportar indícios, sem avisar o cliente. Em geral é vedado dar ciência da comunicação a quem a operação diz respeito (#emph[tipping off]).
]

=== 19.5 Informação privilegiada e manipulação

O uso de informação relevante, ainda não divulgada, para negociar (#emph[insider trading]) e a criação de condições artificiais de preço (manipulação) são ilícitos com sanções administrativas e penais. Barreiras de informação
(#emph[Chinese walls]) separam áreas e restringem a circulação de informação sensível, e políticas de negociação pessoal limitam os conflitos do corpo funcional.

#resumo[
  A regulação responde a falhas de mercado com transparência, conduta e integridade. Suitability alinha produto e cliente; KYC e PLD-FT buscam impedir o uso do sistema por recursos ilícitos; informação privilegiada e manipulação são vedadas.
]

#exercicios[
  + Diferencie capacidade de risco do cliente da classificação de risco do produto no processo de suitability.
  + Cite três sinais de alerta de lavagem de dinheiro em operações de investimento.
  + Por que a abordagem baseada em risco é preferível a aplicar a mesma diligência a todos os clientes?
]

== Capítulo 20 --- Tributação de investimentos e previdência

=== 20.1 Princípios

A tributação altera o retorno que o investidor de fato recebe, e comparações entre produtos devem ser feitas #strong[após impostos]. As regras variam por instrumento, prazo, tipo de investidor e momento do pagamento do imposto
(na fonte, no resgate, antecipado ou diferido). A legislação é alterada com frequência; as alíquotas a seguir ilustram a lógica e #strong[devem ser confirmadas] antes de uso.

=== 20.2 Renda fixa

A renda fixa tradicional sujeita-se à tabela regressiva de Imposto de Renda sobre o rendimento, que diminui com o prazo da aplicação:

#table(
  columns: (auto, auto),
  table.header([Prazo da aplicação], [Alíquota]),
  [Até 180 dias], [22,5%],
  [De 181 a 360 dias], [20,0%],
  [De 361 a 720 dias], [17,5%],
  [Acima de 720 dias], [15,0%],
)

Há também IOF regressivo nos primeiros 30 dias. Alguns títulos de financiamento (como LCI, LCA, CRI, CRA e debêntures incentivadas) tinham isenção para pessoa física em regra aplicável à data de redação; essa isenção foi objeto de discussão legislativa e deve ser verificada.

#exemplo("comparação líquida")[
  Um CDB rendendo 14,65% brutos em um ano (alíquota de 17,5% se resgatado entre 361 e 720 dias) rende $"14,65%" times (1 - "0,175") approx "12,09%"$ líquidos. Para investimentos mantidos por mais de 720 dias, a alíquota cai a 15% e o líquido sobe a 12,45%.
  Um produto isento só é vantajoso se seu rendimento bruto superar o líquido do concorrente: com alíquota de 17,5%, uma LCI paga 90% do CDI equivale a um CDB de $"0,90" / (1 - "0,175") approx "109%"$ do CDI.
]

=== 20.3 Fundos e come-cotas

Fundos abertos de renda fixa e multimercado sofriam o #strong[come-cotas]: antecipação semestral (maio e novembro) do imposto, retida mediante a redução do número de cotas, com ajuste final no resgate. O efeito não eleva a alíquota nominal, mas
#emph[antecipa] o recolhimento, e o capital que sai deixa de render juros sobre juros.

```python
c, rend, aliq, n = 100_000, 0.065, 0.15, 6          # rendimento de 6,5% por semestre, 3 anos
sem = c * (1 + rend) ** n;  sem_liq = sem - (sem - c) * aliq
com = c * (1 + rend * (1 - aliq)) ** n
print(f"IR só no resgate: R$ {sem_liq:,.2f} | Com come-cotas: R$ {com:,.2f} | Diferença: R$ {sem_liq - com:,.2f} ({sem_liq / com - 1:.2%})")
```

```
IR só no resgate: R$ 139,027.10 | Com come-cotas: R$ 138,080.44 | Diferença: R$ 946.65 (0.69%)
```

#atencao[
  A tributação de fundos (inclusive fundos exclusivos e investimentos no exterior) foi alterada por legislação recente. O tratamento descrito vale como exposição do mecanismo; confira o regime em vigor para cada tipo de veículo.
]

=== 20.4 Renda variável

Em linhas gerais, o ganho de capital na venda de ações no mercado à vista é tributado a 15%, com regras de isenção para vendas mensais abaixo de um limite, e operações de #emph[day trade] têm alíquota maior (20%) e sem isenção, com retenção na fonte de pequena alíquota
usada como antecipação. Prejuízos podem ser compensados com lucros futuros da mesma natureza. Fundos imobiliários têm regime próprio para rendimentos e ganho de capital. Todos esses parâmetros devem ser verificados.

=== 20.5 Previdência complementar aberta: PGBL e VGBL

#table(
  columns: (auto, 1fr, 1fr),
  table.header([], [PGBL], [VGBL]),
  [Dedução na declaração], [Aportes dedutíveis até 12% da renda bruta anual tributável (declaração completa)], [Sem dedução],
  [Base do IR no resgate], [Todo o valor resgatado (principal e rendimentos)], [Somente os rendimentos],
  [Perfil indicado], [Quem faz declaração completa e tem imposto a deduzir], [Declaração simplificada, aportes acima do limite ou sem imposto a recolher],
)

Em ambos, o resgate pode ser tributado pela #strong[tabela regressiva definitiva] (35% para até 2 anos, caindo 5 pontos a cada 2 anos até 10% após 10 anos) ou pela #strong[tabela progressiva] compensável, e a escolha é feita no início do regime
(e em geral irrevogável). A vantagem do PGBL é o #strong[diferimento]: o imposto economizado hoje continua investido e rendendo.

#exemplo("benefício de dedução no PGBL")[
  Renda bruta anual tributável de R\$ 200.000, alíquota marginal de 27,5% e aporte de 12% (R\$ 24.000): a dedução reduz o imposto devido em $24.000 times "27,5%" = $ R\$ 6.600, que podem ser reinvestidos. O benefício só é real
  se o resgate futuro for tributado a uma alíquota menor que a marginal atual (a tabela regressiva de longo prazo chega a 10%).
]

#resumo[
  Compare produtos após impostos. Renda fixa usa tabela regressiva; o come-cotas antecipa imposto em fundos; ganho de capital em ações tem regras de isenção e alíquotas próprias; PGBL diferencia-se por dedutibilidade. Confirme sempre as regras vigentes.
]

#exercicios[
  + Compare o líquido de um CDB de 100% do CDI (CDI = 14,65% a.a.) resgatado em 200 dias (alíquota de 20%) com o de uma LCI isenta a 92% do CDI. Resposta: 11,72% contra 13,48% (se a isenção valer).
  + Por que o PGBL é vantajoso para quem faz declaração completa e o VGBL costuma ser para outros casos?
  + Explique, em termos de valor do dinheiro no tempo, por que o come-cotas reduz o patrimônio final mesmo sem alterar a alíquota.
]
