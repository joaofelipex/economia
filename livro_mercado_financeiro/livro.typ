#set document(
  title: "Mercado Financeiro e Investimentos",
  author: "Obra de Referência"
)

#set page(
  paper: "a4",
  margin: (top: 2.6cm, bottom: 2.5cm, left: 2.4cm, right: 2.4cm),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: luma(110))
      #let hs = query(selector(heading.where(level: 1)).before(here()))
      #if hs.len() > 0 [#hs.last().body] else [Mercado Financeiro e Investimentos]
      #h(1fr)
      Mercado Financeiro e Investimentos
      #line(length: 100%, stroke: 0.4pt + luma(200))
    ]
  }
)

#set text(
  font: "Liberation Serif",
  size: 11pt,
  lang: "pt",
  region: "BR"
)

#set par(
  justify: true,
  leading: 0.8em,
  spacing: 1.05em
)

#set heading(numbering: "1.1")
#set list(spacing: 0.9em, indent: 0.6em)
#set enum(spacing: 0.9em, indent: 0.6em)

#show heading.where(level: 1): it => if it.has("label") and it.label == <parte> {
  pagebreak(weak: true)
  set page(header: none)
  v(4.5cm)
  align(center, block(width: 88%, stroke: (y: 2.2pt + rgb("#1B365D")), inset: (y: 22pt))[
    #set par(justify: false)
    #text(size: 27pt, weight: "bold", fill: rgb("#1B365D"), it.body)
  ])
  pagebreak(weak: true)
} else {
  pagebreak(weak: true)
  v(0.4em)
  block(
    width: 100%,
    fill: rgb("#1B365D"),
    inset: (x: 12pt, y: 10pt),
    radius: 3pt,
    text(fill: white, weight: "bold", size: 13pt, it)
  )
  v(0.6em)
}

#show heading.where(level: 2): it => {
  v(0.7em)
  text(fill: rgb("#1B365D"), weight: "bold", size: 11.5pt, it)
  v(0.2em)
}

#show heading.where(level: 3): it => {
  v(0.5em)
  text(fill: rgb("#2C5282"), weight: "bold", size: 10.5pt, it)
  v(0.15em)
}

#let exemplo(title: "Exemplo Prático", body) = {
  v(0.35em)
  block(
    width: 100%,
    fill: rgb("#F4F7FA"),
    stroke: (left: 3pt + rgb("#2B6CB0")),
    inset: (x: 10pt, y: 8pt),
    radius: (right: 3pt),
    [
      #text(weight: "bold", fill: rgb("#1A365D"), size: 9.5pt)[#title] \
      #set text(size: 10.5pt)
      #body
    ]
  )
  v(0.35em)
}

#let armadilhas(body) = {
  v(0.4em)
  block(
    width: 100%,
    fill: rgb("#FFF8F6"),
    stroke: (left: 3pt + rgb("#C53030")),
    inset: (x: 10pt, y: 8pt),
    radius: (right: 3pt),
    [
      #text(weight: "bold", fill: rgb("#9B2C2C"), size: 10pt)[Erros Comuns e Armadilhas de Interpretação]
      #v(0.2em)
      #set text(size: 10.5pt)
      #body
    ]
  )
  v(0.35em)
}

#let checklist(body) = {
  v(0.4em)
  block(
    width: 100%,
    fill: rgb("#F2FBF6"),
    stroke: (left: 3pt + rgb("#2F855A")),
    inset: (x: 10pt, y: 8pt),
    radius: (right: 3pt),
    [
      #text(weight: "bold", fill: rgb("#22543D"), size: 10pt)[Resumo e Pontos-Chave do Capítulo]
      #v(0.2em)
      #set text(size: 10.5pt)
      #body
    ]
  )
  v(0.35em)
}

// ---------------- helpers de graficos ----------------
#let graf-linhas(series: (), xmin: 0, xmax: 1, ymin: 0, ymax: 1, xticks: (), yticks: (), xlabel: [], ylabel: [], W: 12cm, H: 5.4cm) = {
  let ox = 1.5cm
  let oy = 0.6cm
  let px(x) = W * ((x - xmin) / (xmax - xmin))
  let py(y) = oy + H - H * ((y - ymin) / (ymax - ymin))
  align(center, box(width: W + ox + 0.4cm, height: H + oy + 1.9cm, {
    place(top + left, dx: 0pt, dy: 0pt, text(size: 8.5pt, fill: luma(70), ylabel))
    for t in yticks {
      let forte = t.at(0) == 0
      place(top + left, dx: ox, dy: py(t.at(0)),
        line(length: W, stroke: if forte { 0.9pt + luma(90) } else { 0.4pt + luma(215) }))
      place(top + left, dx: 0pt, dy: py(t.at(0)) - 0.17cm,
        box(width: ox - 0.2cm, align(right, text(size: 8pt, fill: luma(90), t.at(1)))))
    }
    place(top + left, dx: ox, dy: oy, line(start: (0pt, 0pt), end: (0pt, H), stroke: 0.8pt + luma(80)))
    place(top + left, dx: ox, dy: oy + H, line(length: W, stroke: 0.8pt + luma(80)))
    for t in xticks {
      place(top + left, dx: ox + px(t.at(0)) - 0.6cm, dy: oy + H + 0.12cm,
        box(width: 1.2cm, align(center, text(size: 8pt, fill: luma(90), t.at(1)))))
    }
    for s in series {
      let pts = s.at(2)
      for i in range(pts.len() - 1) {
        place(top + left, dx: ox, dy: 0pt,
          line(start: (px(pts.at(i).at(0)), py(pts.at(i).at(1))),
               end: (px(pts.at(i + 1).at(0)), py(pts.at(i + 1).at(1))),
               stroke: 1.8pt + s.at(1)))
      }
    }
    place(top + left, dx: ox, dy: oy + H + 0.6cm,
      box(width: W, align(center, text(size: 8.5pt, fill: luma(70), xlabel))))
    place(top + left, dx: ox, dy: oy + H + 1.1cm,
      box(width: W, align(center, text(size: 8.5pt,
        series.map(s => [#box(circle(radius: 0.08cm, fill: s.at(1))) #s.at(0)]).join(h(1.5em))))))
  }))
}

#let graf-barras(barras: (), ymin: 0, ymax: 1, yticks: (), ylabel: [], W: 12cm, H: 5cm, lsize: 7.5pt) = {
  let ox = 1.5cm
  let oy = 0.6cm
  let n = barras.len()
  let slot = W / n
  let bw = slot * 0.62
  let py(y) = oy + H - H * ((y - ymin) / (ymax - ymin))
  align(center, box(width: W + ox + 0.4cm, height: H + oy + 1.0cm, {
    place(top + left, dx: 0pt, dy: 0pt, text(size: 8.5pt, fill: luma(70), ylabel))
    for t in yticks {
      place(top + left, dx: ox, dy: py(t.at(0)), line(length: W, stroke: 0.4pt + luma(215)))
      place(top + left, dx: 0pt, dy: py(t.at(0)) - 0.17cm,
        box(width: ox - 0.2cm, align(right, text(size: 8pt, fill: luma(90), t.at(1)))))
    }
    place(top + left, dx: ox, dy: oy, line(start: (0pt, 0pt), end: (0pt, H), stroke: 0.8pt + luma(80)))
    place(top + left, dx: ox, dy: oy + H, line(length: W, stroke: 0.8pt + luma(80)))
    for (i, b) in barras.enumerate() {
      let x0 = ox + slot * i + (slot - bw) / 2
      place(top + left, dx: x0, dy: py(b.at(2)),
        rect(width: bw, height: py(b.at(1)) - py(b.at(2)), fill: b.at(3), stroke: none))
      place(top + left, dx: x0 - 0.3cm, dy: py(b.at(2)) - 0.42cm,
        box(width: bw + 0.6cm, align(center, text(size: lsize, weight: "bold", fill: luma(50), b.at(4)))))
      place(top + left, dx: ox + slot * i, dy: oy + H + 0.12cm,
        box(width: slot, align(center, text(size: lsize, fill: luma(80), b.at(0)))))
    }
  }))
}

#let tabela(columns: (), header: (), ..cells) = {
  v(0.4em)
  block(breakable: false, width: 100%)[
    #set text(size: 9.8pt)
    #set par(justify: false, leading: 0.55em)
    #table(
      columns: columns,
      stroke: 0.4pt + luma(190),
      inset: 6pt,
      align: left + horizon,
      fill: (_, y) => if y == 0 { rgb("#1B365D") } else if calc.odd(y) { rgb("#F4F7FA") } else { white },
      table.header(..header.map(h => text(fill: white, weight: "bold")[#h])),
      ..cells.pos(),
    )
  ]
  v(0.4em)
}

#let objetivos(..itens) = block(
  width: 100%, fill: rgb("#EBF8FF"), stroke: (left: 3pt + rgb("#3182CE")),
  inset: (x: 10pt, y: 8pt), radius: (right: 3pt),
)[
  #text(weight: "bold", fill: rgb("#2A4365"), size: 10pt)[Objetivos de aprendizagem]
  #v(0.15em)
  #set text(size: 10pt)
  #set par(justify: false)
  #for it in itens.pos() [ • #it \ ]
]

// Capa
#align(center + horizon)[
  #set par(justify: false)
  #set text(hyphenate: false)
  #block(
    width: 90%,
    stroke: 1.5pt + rgb("#1B365D"),
    inset: 28pt,
    radius: 6pt,
    [
      #text(size: 10pt, tracking: 2pt, fill: rgb("#4A5568"), weight: "bold")[OBRA DE REFERÊNCIA]
      #v(0.8em)
      #text(size: 24pt, weight: "bold", fill: rgb("#1B365D"), hyphenate: false)[Mercado Financeiro e Investimentos]
      #v(0.6em)
      #text(size: 12pt, style: "italic", fill: rgb("#2D3748"))[Do Básico ao Avançado: Economia, Mercados, Produtos, Análise, Risco e Regulação no Brasil]
      #v(1.5em)
      #line(length: 60%, stroke: 0.8pt + rgb("#CBD5E0"))
      #v(1.5em)
      #text(size: 10pt, fill: rgb("#4A5568"))[
        Economia Básica • Matemática Financeira • Sistema Financeiro Nacional \
        Renda Fixa • Renda Variável • Fundos e Previdência • Crédito, Câmbio e Derivativos \
        Contabilidade • Macroeconomia • Valuation • Carteiras • Derivativos • Finanças Corporativas \
        Bancos • Riscos • Renda Fixa Avançada • Regulação • História • Estatística • Tributação
      ]
    ]
  )
]

#pagebreak()
#outline(title: "Sumário", indent: auto, depth: 2)

#heading(level: 1, numbering: none)[Parte I — Bases Econômicas, Financeiras e Institucionais] <parte>

= Economia, Juros e Matemática Financeira

#objetivos(
  [Explicar por que o mercado financeiro existe e como ele conecta poupadores e tomadores.],
  [Distinguir regimes de capitalização, tipos de taxa e convenções de contagem de tempo.],
  [Deduzir e aplicar as fórmulas de valor futuro, valor presente, séries, perpetuidades e amortização.],
  [Avaliar financiamentos e projetos com VPL, TIR, payback e CET.],
  [Ler os principais indexadores brasileiros (Selic, CDI, IPCA, IGP-M, TR) e usá-los corretamente.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Leis, normas e dados de mercado citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Confirme valores e redações vigentes antes de usá-los em decisões ou provas.
]

== Contexto e Conceitos

=== A economia como pano de fundo

A economia estuda como sociedades administram recursos *escassos* para atender necessidades ilimitadas. Dois conceitos ancoram todo o estudo de finanças: a *escassez*, que obriga a escolher, e o *custo de oportunidade*, que é o valor da melhor alternativa abandonada a cada escolha. Aplicar R\$ 1.000 em um título significa abrir mão do consumo imediato e de qualquer outro uso do dinheiro; o juro é, entre outras coisas, a compensação por essa renúncia.

Os agentes econômicos são quatro: *famílias* (consomem e poupam), *empresas* (produzem e investem), *governo* (arrecada, gasta e regula) e *setor externo* (exporta, importa e envia capital). O fluxo circular da renda liga todos eles: famílias oferecem trabalho e recebem salários; empresas vendem bens e recebem pagamentos; o governo cobra tributos e devolve serviços; o exterior compra e vende. O *poupador líquido* (superavitário) tem renda maior que o gasto; o *tomador líquido* (deficitário) gasta mais do que ganha. O mercado financeiro faz a ponte entre os dois.

=== Para que existe o mercado financeiro

#tabela(
  columns: (auto, 1.7fr),
  header: ([Função], [O que resolve]),
  [Transferência de recursos no tempo e no espaço], [Quem tem sobra empresta a quem tem falta; capital flui para os melhores usos],
  [Formação de preços], [Juros, câmbio e preços de ativos resumem informação e expectativas],
  [Transferência e divisão de risco], [Seguros, derivativos e diversificação distribuem riscos a quem melhor os suporta],
  [Liquidez], [Permite converter ativos em dinheiro sem grande perda],
  [Eficiência nos pagamentos], [Sistemas de pagamento reduzem o custo de transacionar],
  [Informação e monitoramento], [Bancos, agências de rating e reguladores reduzem assimetria de informação],
)

*Intermediação direta* ocorre quando o tomador vende títulos ao investidor no mercado de capitais (ações, debêntures), com apoio de corretoras e bancos de investimento. *Intermediação indireta* ocorre quando um banco capta recursos de poupadores (depósitos, CDBs) e empresta a tomadores; o poupador não sabe quem recebeu seu dinheiro, e o banco assume o risco do crédito.

=== De onde vêm os juros

Os juros remuneram três coisas: a *preferência pelo consumo presente* (a pessoa prefere dispor hoje do que amanhã), o *risco* (de calote e de perda de valor) e a *perda de poder de compra* causada pela inflação. A história do tema é antiga: Aristóteles e a Igreja medieval condenavam a usura; economistas clássicos viram os juros como o preço do capital; Irving Fisher formalizou a ligação entre taxa nominal, real e inflação (1930); Keynes enfatizou a *preferência pela liquidez*, segundo a qual os juros remuneram quem abre mão da liquidez. No Brasil, juros e inflação são parte central da história econômica do século XX (ver o capítulo sobre História e Crises).

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Capital (principal, valor presente)], [Valor aplicado ou emprestado na data inicial],
  [Montante (valor futuro)], [Capital mais juros ao fim do prazo],
  [Juros], [Remuneração do capital pelo tempo; $J = M - C$],
  [Taxa de juros], [Juros por unidade de capital em um período; ex.: 1% ao mês],
  [Período e prazo], [Unidade de tempo da taxa e duração total da operação],
  [Capitalização], [Incorporação dos juros ao capital para o próximo período],
  [Taxa nominal, efetiva, real e aparente], [Contratada; efetivamente obtida; descontada da inflação; sem descontar a inflação],
  [Taxa proporcional e equivalente], [Proporcional: dividida linearmente; equivalente: leva ao mesmo montante],
  [Taxa over], [Taxa ao mês expressa para dias úteis, usada em mercado monetário (hoje menos usada)],
  [Indexador], [Variável que corrige o valor (CDI, Selic, IPCA, IGP-M, TR, dólar)],
  [Spread], [Taxa adicional acima do indexador ou do custo de captação],
  [Desconto], [Abatimento do valor de um título antecipado até a data de pagamento],
  [Valor presente e valor futuro], [Equivalentes de um fluxo em datas diferentes à luz de uma taxa],
  [Fluxo de caixa], [Sequência de pagamentos e recebimentos no tempo],
  [Série (anuidade)], [Fluxo de pagamentos regulares],
  [Perpetuidade], [Série sem fim],
  [Amortização], [Redução do saldo devedor],
  [VPL, TIR, payback], [Medidas de avaliação de projetos],
  [CET], [Custo Efetivo Total do crédito, com todos os encargos],
  [Taxa mínima de atratividade], [Retorno mínimo exigido para aceitar um projeto],
)

== Mecânica Detalhada

=== Regimes de capitalização

- *Juros simples:* Os juros de cada período incidem apenas sobre o capital inicial. O crescimento é *linear*. É usado em operações curtas e em convenções específicas (por exemplo, juros de mora e algumas conversões de taxa).
- *Juros compostos:* Os juros de cada período incidem sobre o capital mais os juros acumulados (juros sobre juros). O crescimento é *exponencial*; é o regime-padrão do mercado financeiro.
- *Capitalização contínua:* Caso-limite em que os juros são incorporados a cada instante; o montante é $C e^(r t)$. É muito usada em precificação de derivativos e em teoria financeira.

=== Convenções de contagem de tempo

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Convenção], [Regra], [Onde aparece]),
  [Dias úteis (base 252)], [O ano tem 252 dias úteis; fator = $(1 + i)^("du" / 252)$], [CDI, DI futuro, títulos públicos prefixados e pós-fixados],
  [Dias corridos (base 365)], [Contagem de dias do calendário], [IR sobre renda fixa (faixas de prazo), juros de mora],
  [Ano comercial (base 360) e mês de 30 dias], [Simplificação usada em alguns contratos e no desconto comercial], [Desconto de duplicatas, cálculo de alguns juros],
  [Mês de aniversário], [Rendimento creditado na data de aniversário da aplicação], [Poupança],
)

A escolha da convenção altera o resultado. Um CDB de 252 dias úteis não rende o mesmo que um de 365 dias corridos se as duas bases forem confundidas; leia sempre o contrato.

=== Os tipos de taxa

*Nominal* é a taxa contratada, quando o período de capitalização difere do da taxa (12% ao ano capitalizados mensalmente). *Efetiva* é a taxa que realmente rende no período, já considerando a capitalização. *Real* desconta a inflação. *Aparente* é o mesmo que nominal quando contrastada com a real. Uma taxa *proporcional* só é equivalente em juros simples; em juros compostos, a equivalência exige potência.

=== Indexadores e referências brasileiras

#tabela(
  columns: (auto, 1.4fr, auto, 1.3fr),
  header: ([Indexador], [O que mede], [Quem divulga], [Uso]),
  [Selic meta], [Taxa básica definida pelo Copom], [BCB], [Política monetária; referência para o mercado],
  [Selic over], [Taxa média diária das operações com títulos públicos], [BCB], [Remuneração do Tesouro Selic],
  [CDI], [Taxa média dos empréstimos interbancários de 1 dia], [B3], [CDB, fundos, LCI, LCA],
  [IPCA], [Inflação ao consumidor (famílias de 1 a 40 salários mínimos)], [IBGE], [Meta de inflação; títulos IPCA+],
  [INPC], [Inflação para famílias de menor renda], [IBGE], [Reajustes salariais],
  [IGP-M], [Índice geral com forte peso de preços no atacado], [FGV], [Aluguéis e contratos de longo prazo],
  [TR], [Taxa referencial calculada pelo BCB], [BCB], [FGTS, poupança, financiamentos imobiliários],
  [TLP / TJLP], [Taxa de longo prazo e taxa de juros de longo prazo], [BCB/CMN], [Empréstimos de longo prazo (BNDES); base do limite do JCP],
  [PTAX], [Cotação média do dólar no dia], [BCB], [Liquidação de contratos de câmbio e derivativos],
)

*Selic e CDI:* a Selic over e o CDI caminham quase juntos (o CDI costuma ficar 0,10 ponto percentual abaixo da Selic meta). *IPCA e IGP-M:* medem coisas diferentes e podem divergir muito em períodos de câmbio instável.

=== Taxa mensal, diária e acumulada

Para converter taxas, usa-se a *equivalência composta*. A taxa diária do CDI (em dias úteis) se obtém de $(1 + "CDI")^(1 / 252) - 1$. Com CDI de 13,65% ao ano, a taxa diária é cerca de *0,0508%* e a mensal (21 dias úteis) de *1,0720%*.

=== Arredondamento e truncamento

Mercados regulados usam *regras de arredondamento* específicas (por exemplo, truncamento de casas decimais no preço de títulos públicos). Em cálculos de estudo, mantenha casas decimais suficientes e arredonde apenas no resultado final: o erro acumulado pode ser relevante em operações grandes.

== Matemática Financeira

=== Valor futuro e valor presente

*Juros simples.* O juro de um período é $J_1 = C i$; em $n$ períodos, $J = C i n$ e $M = C(1 + i n)$.

*Juros compostos.* Ao fim do período 1, o montante é $C(1 + i)$. Ele é o capital do período 2, que rende $C(1 + i) i$, resultando em $C(1 + i)^2$. Por indução, após $n$ períodos:
$ M = C (1 + i)^n #h(2em) C = M / (1 + i)^n $
A segunda equação é o *valor presente*: o capital que, aplicado à taxa $i$ por $n$ períodos, gera $M$.

*Capitalização contínua.* Divida o ano em $m$ períodos e aplique a taxa nominal $r$: $M = C (1 + r / m)^(m t)$. Quando $m arrow.r infinity$, $(1 + r / m)^m arrow.r e^r$ e
$ M = C e^(r t) $

=== Equivalência de taxas

Duas taxas $i_a$ (por período maior, com $k$ subperíodos) e $i_s$ (por subperíodo) são equivalentes se $(1 + i_a) = (1 + i_s)^k$. Logo
$ i_s = (1 + i_a)^(1 / k) - 1 #h(2em) i_a = (1 + i_s)^k - 1 $
Uma *taxa nominal* $j$ com $m$ capitalizações por ano tem *efetiva anual* $(1 + j / m)^m - 1$. Exemplo: 12% ao ano capitalizados mensalmente: $(1 + "0,12" / 12)^(12) - 1 = "12,68"\%$.

=== Taxa real e de Fisher

Se o capital cresce à taxa nominal $n$ e os preços crescem $pi$, o poder de compra cresce $(1 + n) / (1 + pi)$. A *taxa real* é
$ r = (1 + n) / (1 + pi) - 1 #h(2em) "e, equivalentemente," #h(2em) (1 + n) = (1 + r)(1 + pi) $
Quando $r$ e $pi$ são pequenos, $n approx r + pi$, mas essa aproximação superestima o ganho real.

=== O tempo para dobrar o capital

Resolva $C (1 + i)^n = 2 C$: $n = ln 2 / ln(1 + i)$. Como $ln(1 + i) approx i$ para $i$ pequeno e $ln 2 approx "0,693"$, tem-se $n approx "69,3" / i$ (com $i$ em %); o valor 72 é usado por ter mais divisores e melhor ajuste em taxas de 5% a 12%. Para 12%: $72 / 12 = 6$ anos (exato: 6,12).

=== Desconto

O *desconto racional (composto)* usa $V = N / (1 + i)^n$; o *desconto comercial (simples, "por fora")* usa $D = N d n$ e $V = N(1 - d n)$. O comercial resulta em desconto maior e equivale a uma taxa efetiva maior que $d$.

=== Séries uniformes (anuidades)

Considere $n$ pagamentos iguais $P$ ao fim de cada período, taxa $i$ (*série postecipada*). O valor presente é a soma dos valores presentes de cada parcela:
$ "VP" = P / (1 + i) + P / (1 + i)^2 + dots.c + P / (1 + i)^n $
Trata-se de uma progressão geométrica de razão $1 / (1 + i)$; sua soma é
$ "VP" = P times (1 - (1 + i)^(-n)) / i $
Isolando $P$, tem-se a *parcela* de um financiamento: $P = "VP" times i / (1 - (1 + i)^(-n))$. Para o valor futuro, multiplique o VP por $(1 + i)^n$:
$ "VF" = P times ((1 + i)^n - 1) / i $
Se os pagamentos ocorrem no início de cada período (*série antecipada*), multiplique o resultado por $(1 + i)$.

=== Perpetuidades

Se $n arrow.r infinity$ e $i > 0$, $(1 + i)^(-n) arrow.r 0$ e $"VP" = P / i$. Se o pagamento cresce à taxa $g < i$, o valor presente é $P_1 / (i - g)$, em que $P_1$ é o primeiro pagamento (base do modelo de Gordon).

=== Sistemas de amortização

- *Price (francês):* parcelas constantes $P$. Juros do período $k$: $J_k = i times S_(k-1)$; amortização $A_k = P - J_k$; saldo $S_k = S_(k-1) - A_k$. O saldo após $k$ pagamentos é $S_k = "VP"(1 + i)^k - P ((1 + i)^k - 1) / i$.
- *SAC:* amortização constante $A = "VP" / n$; juros $J_k = i (n - k + 1) A$; parcela $P_k = A + J_k$, decrescente em progressão aritmética.
- *Americano:* paga-se só juros e devolve o principal no fim; usado em debêntures e títulos com cupom.
- *SAM (misto):* média entre Price e SAC.

=== Avaliação de fluxos: VPL, TIR e payback

O *VPL* de um projeto com fluxos $F_0, F_1, dots, F_n$ (em que $F_0 < 0$ é o investimento) à taxa $k$ é
$ "VPL" = sum_(t=0)^n F_t / (1 + k)^t $
A *TIR* é a taxa $r$ tal que $"VPL"(r) = 0$. Regra: se $"VPL" > 0$ (ou TIR $> k$), o projeto cria valor. O *payback* é o tempo para recuperar o investimento (simples ou descontado). *Armadilhas:* fluxos que trocam de sinal mais de uma vez podem ter *várias TIRs*; ao comparar projetos mutuamente exclusivos, o VPL é mais confiável.

=== CET e taxa efetiva de um empréstimo

O CET é a taxa $i$ que iguala o valor líquido efetivamente recebido ao valor presente das parcelas: $"VP"_("líq") = sum P_t / (1 + i)^t$, em que $"VP"_("líq")$ desconta tarifas, IOF e seguros financiados.

== Exemplos Graduados

=== Nível 1 — Simples versus composto

*R\$ 10.000 a 10% ao ano por 5 anos.* Juros simples: $10.000 times (1 + "0,10" times 5) = 15.000$. Juros compostos: $10.000 times "1,10"^5 = "16.105,10"$. A diferença de R\$ 1.105,10 é *juros sobre juros*. Em capitalização contínua com 10% a.a., $100 times e^("0,10") = "110,52"$ (contra 110,00 em juros compostos anuais, a diferença surge pela capitalização instantânea).

=== Nível 2 — Equivalência, nominal e real

- *Taxa efetiva de um nominal:* 12% a.a. capitalizados mensalmente rendem $"12,68"\%$; capitalizados diariamente (365), $"12,75"\%$; contínua, $e^("0,12") - 1 = "12,75"\%$.
- *Mensal de 18% a.a.:* $("1,18")^(1 / 12) - 1 = "1,3888"\%$ (não 1,5%).
- *Real:* 14,75% de retorno nominal e IPCA de 4,5%: $"1,1475" / "1,045" - 1 = "9,81"\%$ (subtração simples daria 10,25%).
- *Selic de 15% com IPCA de 5%:* juro real de $"1,15" / "1,05" - 1 = "9,52"\%$.
- *Desconto:* duplicata de R\$ 10.000 com vencimento em 90 dias. Desconto comercial de 3% a.m.: $D = 10.000 times "0,03" times 3 = 900$ e valor liberado de R\$ 9.100. Desconto racional composto de 3% a.m.: $V = 10.000 / "1,03"^3 = "9.151,42"$ (desconto de R\$ 848,58). O "por fora" cobra mais.

=== Nível 3 — Financiamento: Price versus SAC

Financiamento de *R\$ 100.000* em *36 meses* a *1,5% ao mês*.
- *Price:* $P = 100.000 times "0,015" / (1 - "1,015"^(-36)) = "R$" "3.615,24"$; total pago R\$ 130.148,62, com juros de R\$ 30.148,62. Saldo devedor após 12 parcelas: R\$ 72.414,71 (amortizou-se apenas R\$ 27.585,29 em um ano).
- *SAC:* amortização de R\$ 2.777,78; primeira parcela $"2.777,78" + 1.500 = "4.277,78"$; última $"2.777,78" + "41,67" = "2.819,44"$; total pago R\$ 127.750,00, juros de R\$ 27.750,00.
O SAC custa R\$ 2.398,62 a menos, mas exige renda maior no início; a Price libera o orçamento no começo e cobra mais juros no total.

=== Nível 4 — Decisões de projeto, aposentadoria e crédito

- *VPL e TIR:* projeto de R\$ 10.000 com retornos de R\$ 4.000, R\$ 4.500 e R\$ 5.000 nos anos 1 a 3, à taxa de 10%: VPL $= "1.111,95"$ e TIR $= "15,98"\%$ ao ano; payback simples de 2,3 anos.
- *Duas TIRs:* fluxos $-1.000$, $+2.500$, $-1.550$ têm TIR de $"13,82"\%$ e de $"36,18"\%$ (raízes de $-1.550 x^2 + 2.500 x - 1.000 = 0$ com $x = 1 / (1 + r)$): a TIR é ambígua, e o VPL é o critério seguro.
- *Aposentadoria:* para acumular R\$ 1.800.000 em 30 anos com retorno real de 4% ao ano (0,3274% ao mês), o aporte mensal em valores de hoje é de $1.800.000 times "0,003274" / ("1,003274"^(360) - 1) approx "R$" "2.626,70"$.
- *Perpetuidade:* um aluguel líquido de R\$ 5.000 por mês, com taxa de 0,8% ao mês, vale $5.000 / "0,008" = "R$" 625.000$; se o aluguel cresce 0,2% ao mês, vale $5.000 / ("0,008" - "0,002") approx "R$" 833.333$.
- *CET:* empréstimo de R\$ 10.000 em 12 parcelas de R\$ 950: taxa de 2,08% ao mês (27,96% ao ano). Se R\$ 300 de IOF e tarifas forem descontados na liberação (recebe R\$ 9.700), o CET sobe para 2,58% ao mês (*35,70% ao ano*).

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Alemanha, 1923], [Hiperinflação: preços dobravam em dias; poupanças em marcos foram destruídas], [Taxa nominal alta pode ser real negativa; inflação destrói poupança],
  [EUA, 1979–1981], [O Fed elevou os juros a cerca de 20% para combater a inflação (era Volcker), causando recessão], [Política monetária restritiva custa crescimento, mas pode ancorar expectativas],
  [Brasil, 1990], [Plano Collor: bloqueio de ativos financeiros por 18 meses], [Risco institucional existe; rentabilidade nominal não garante acesso ao capital],
  [Brasil, 1994], [Plano Real encerra a hiperinflação com URV e âncora cambial], [Estabilidade de preços muda o cálculo de investimento e crédito],
  [Europa e Japão, 2014–2022], [Taxas de juros negativas em alguns títulos soberanos], [A taxa pode ser menor que zero; a matemática continua valendo],
  [Brasil, 2021–2025], [A Selic subiu de 2% para 15% ao ano ao longo do ciclo, com juros reais elevados], [Juros altos mudam preços de todos os ativos e a atratividade da renda fixa],
  [Brasil, rotativo do cartão], [Taxas médias do rotativo acima de 400% ao ano em anos recentes; a Lei 14.690/2023 limitou os encargos totais a 100% do valor original da dívida], [Taxas mensais "pequenas" geram valores anuais enormes],
)

Os fatos acima são resumos de episódios amplamente noticiados; confira dados e datas em fontes primárias antes de citar.

== Comparativos e Quando Usar Cada Ferramenta

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Regime ou sistema], [Característica], [Vantagem], [Cuidado]),
  [Juros simples], [Crescimento linear], [Cálculo fácil para prazos curtos], [Subestima o crescimento em prazos longos],
  [Juros compostos], [Crescimento exponencial], [Padrão de mercado e correto para o longo prazo], [Exige potências e cuidado com bases],
  [Contínuo], [Limite com capitalização instantânea], [Elegante em teoria e derivativos], [Raro em contratos],
  [Price], [Parcela fixa], [Previsibilidade do fluxo], [Amortiza lentamente no início],
  [SAC], [Amortização fixa], [Menos juros totais], [Parcela inicial maior],
  [Americano], [Só juros e principal no fim], [Fluxo leve no período], [Exige poupar o principal],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Critério de decisão], [Quando usar], [Limite]),
  [VPL], [Padrão para decidir projetos], [Depende da taxa de desconto escolhida],
  [TIR], [Comunicação intuitiva (um percentual)], [Múltiplas TIRs; pode enganar ao comparar projetos],
  [Payback], [Risco de liquidez e caixa], [Ignora fluxos após a recuperação],
  [Índice de lucratividade], [Ranking com capital limitado], [Ignora escala],
)

#tabela(
  columns: (auto, 1.7fr),
  header: ([Dado em %], [Como ler]),
  [Taxa "a.a."], [Efetiva anual, salvo menção a "nominal"],
  [Taxa "a.m."], [Efetiva mensal; converta antes de comparar],
  ["% do CDI"], [Percentual aplicado à taxa diária do CDI],
  ["IPCA + x%"], [Inflação mais taxa real fixa, em composição],
  [CET], [Custo total, incluindo encargos, usado para comparar propostas],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Dividir ou multiplicar taxas compostas linearmente (12% ao ano ÷ 12 ≠ taxa mensal equivalente).
2. Comparar taxas de períodos diferentes sem converter.
3. Subtrair inflação da taxa nominal em vez de usar $(1 + n) / (1 + pi) - 1$.
4. Esquecer a base de contagem (252 dias úteis versus 365 dias corridos).
5. Escolher financiamento pela parcela, sem olhar o CET e o total pago.
6. Usar a TIR sem verificar múltiplas raízes e escala do projeto.
7. Ignorar que a série antecipada vale $(1 + i)$ a mais que a postecipada.
8. Arredondar cedo demais em contas encadeadas.

*Casos-limite*
- *Taxa zero ou negativa:* as fórmulas de séries têm divisão por $i$; para $i = 0$, $"VP" = n P$.
- *Perpetuidade com $g >= i$:* a fórmula não converge; o valor teórico é infinito e o modelo é inaplicável.
- *Taxa de juros muito alta e prazo longo:* os valores crescem de modo explosivo, com sensibilidade extrema a pequenas mudanças da taxa.
- *Fim de semana e feriado:* o vencimento corre para o dia útil seguinte, e o número de dias úteis muda.
- *Capitalização em frações de período:* para prazos não inteiros, use potência fracionária, não juros simples.
- *Tarifas financiadas:* se o cliente financia o IOF e as tarifas, o capital inicial da operação já os inclui, mas a taxa contratada pode ser menor que o CET.

== Exercícios

*Nível 1 — Básico*
1. Qual o montante de R\$ 5.000 a 14% ao ano em 3 anos, a juros compostos?
2. Qual o valor presente de R\$ 20.000 a receber em 3 anos, descontado a 8% ao ano?
3. Converta 18% ao ano em taxa mensal equivalente.
4. Um título rende 9% ao ano e a inflação é de 4%. Qual a taxa real?
5. Quanto rende R\$ 10.000 a 10% ao ano em 5 anos em juros simples e em compostos?
6. Aplique a regra dos 72 para 12% e 6% ao ano.
7. Qual a taxa efetiva anual de 12% a.a. capitalizados mensalmente?
8. Por que $12\% div 12 = 1\%$ ao mês não é a taxa equivalente composta?

*Nível 2 — Intermediário*
9. Aportes mensais de R\$ 300 a 1% ao mês por 60 meses: qual o valor futuro?
10. Parcela de um financiamento de R\$ 100.000 em 36 meses a 1,5% ao mês (Price).
11. Primeira e última parcelas do mesmo financiamento no SAC.
12. Duplicata de R\$ 10.000, 90 dias, desconto comercial de 3% ao mês. Valor líquido? Compare com o desconto racional composto.
13. VPL de um projeto de R\$ 10.000 com fluxos de R\$ 4.000, R\$ 4.500 e R\$ 5.000, a 10% ao ano.
14. Qual o valor de uma perpetuidade de R\$ 5.000 por mês a 0,8% ao mês? E se crescer 0,2% ao mês?
15. Calcule a taxa diária do CDI para uma taxa de 13,65% ao ano (252 dias).
16. Selic de 15% e IPCA de 5%: juro real.

*Nível 3 — Avançado*
17. Deduza a fórmula do valor presente de uma série postecipada.
18. Mostre que $n = ln 2 / ln(1 + i)$ para dobrar o capital e verifique a regra dos 72 em 20%.
19. Fluxos $-1.000$, $+2.500$, $-1.550$: calcule as TIRs.
20. Empréstimo de R\$ 10.000 em 12 parcelas de R\$ 950: calcule a taxa mensal e a anual; depois, com R\$ 300 de encargos descontados na liberação, o CET.
21. Saldo devedor após 12 parcelas no financiamento da questão 10.
22. Para acumular R\$ 1.800.000 em 360 meses com retorno real de 4% ao ano, qual o aporte mensal?

== Gabarito Comentado

*Nível 1*
1. $5.000 times "1,14"^3 = "R$" "7.407,72"$.
2. $20.000 / "1,08"^3 = "R$" "15.876,64"$.
3. $"1,18"^(1 / 12) - 1 = "1,3888"\%$ ao mês.
4. $"1,09" / "1,04" - 1 = "4,81"\%$.
5. Simples: R\$ 15.000; compostos: R\$ 16.105,10.
6. 12%: 6 anos (exato 6,12); 6%: 12 anos (exato 11,90).
7. $(1 + "0,12" / 12)^(12) - 1 = "12,68"\%$.
8. Porque os juros se acumulam sobre os juros; a equivalência composta exige $("1,12")^(1 / 12) - 1 = "0,9489"\%$ ao mês (para 12% efetivos) ou $"12,68"\%$ (se 1% for a taxa mensal).

*Nível 2*
9. $300 times ("1,01"^(60) - 1) / "0,01" = "R$" "24.500,90"$ (aportado R\$ 18.000).
10. *R\$ 3.615,24.*
11. Primeira: R\$ 4.277,78; última: R\$ 2.819,44.
12. Comercial: $10.000 times (1 - "0,03" times 3) = 9.100$. Racional: $10.000 / "1,03"^3 = "9.151,42"$; a diferença de R\$ 51,42 é a vantagem do desconto composto para o cliente.
13. *R\$ 1.111,95* (positivo: aceita).
14. $5.000 / "0,008" = 625.000$; com crescimento: $5.000 / "0,006" approx 833.333$.
15. $"1,1365"^(1 / 252) - 1 approx "0,0508"\%$ ao dia útil.
16. $"1,15" / "1,05" - 1 = "9,52"\%$.

*Nível 3*
17. VP é a soma da P.G. de primeiro termo $P / (1 + i)$ e razão $q = 1 / (1 + i)$: $S = a_1 (1 - q^n) / (1 - q)$. Como $1 - q = i / (1 + i)$, $S = P / (1 + i) times (1 - (1 + i)^(-n)) times (1 + i) / i = P (1 - (1 + i)^(-n)) / i$.
18. De $(1 + i)^n = 2$, vem $n = ln 2 / ln(1 + i)$. Em 20%: $"0,6931" / "0,1823" = "3,80"$ anos; a regra dá $72 / 20 = "3,6"$ (erro de 5%; a regra funciona melhor entre 5% e 12%).
19. Com $x = 1 / (1 + r)$: $-1.550 x^2 + 2.500 x - 1.000 = 0$, $x = (2.500 plus.minus sqrt(2.500^2 - 4 times 1.550 times 1.000)) / 3.100$, resultando em $r = "13,82"\%$ e $r = "36,18"\%$.
20. Taxa: *2,08% ao mês* (27,96% ao ano); CET com R\$ 9.700 líquidos: *2,58% ao mês* (35,70% ao ano).
21. $S_(12) = 100.000 times "1,015"^(12) - "3.615,24" times ("1,015"^(12) - 1) / "0,015" approx "R$" "72.414,71"$.
22. $i = "1,04"^(1 / 12) - 1 = "0,3274"\%$; $P = 1.800.000 times i / ((1 + i)^(360) - 1) approx "R$" "2.626,70"$.


== Resolvendo na Planilha: PGTO, TAXA, NPER e XTIR

Quase todo problema de matemática financeira se resolve com as funções de planilha, que correspondem às fórmulas do capítulo: *VP* (valor presente), *VF* (valor futuro), *PGTO* (prestação), *TAXA* (taxa de juros que fecha a conta), *NPER* (número de períodos) e *TIR* ou *XTIR* (taxa interna de retorno para fluxos regulares ou com datas irregulares). A lógica é sempre a mesma: quatro das cinco grandezas (valor presente, valor futuro, prestação, taxa e prazo) determinam a quinta, e o *sinal* distingue entrada e saída de caixa (o que você paga é negativo, o que recebe é positivo).

=== Descobrindo a taxa de um financiamento

Um financiamento de R\$ 80.000 em 36 prestações de R\$ 3.000: qual a taxa? A equação $80.000 = 3.000 times (1 - (1 + i)^(-36)) / i$ não tem solução algébrica simples, mas a função *TAXA* (ou uma busca numérica) dá $i approx "1,72"%$ ao mês, ou $("1,0172")^(12) - 1 approx "22,7"%$ ao ano (e não 20,7% ao ano, que seria a taxa nominal $12 times "1,72"%$). *A taxa efetiva anual é maior que a nominal*, e o contrato deve informar o CET.

=== Quanto tempo para atingir uma meta

Poupando R\$ 1.500 por mês a 0,7% ao mês, em quanto tempo se chega a R\$ 300.000? $ n = ln(1 + "VF" dot i / "PMT") / ln(1 + i) $. Aqui $n approx "125,5"$ meses, ou *10,5 anos*. A função *NPER* dá o mesmo resultado, e uma planilha permite testar o efeito de aumentar o aporte ou de obter um retorno maior.

=== Fluxos com datas irregulares: XTIR

Quando os fluxos não são mensais (aportes e resgates em datas variadas, como em um fundo ou em um investimento imobiliário), a *TIR* simples não serve, pois assume períodos iguais; usa-se a *XTIR*, que desconta cada fluxo pelo número de *dias* ($ "VPL" = sum C_t / (1 + r)^(d_t / 365) $). Exemplo: aportes de R\$ 10.000 em 10/01/2024 e R\$ 5.000 em 05/07/2024, e resgates de R\$ 4.000 em 20/03/2025 e R\$ 14.000 em 15/01/2026: a taxa efetiva que zera o valor presente é de cerca de *11,6% ao ano*. A XTIR é a medida correta do *retorno do investidor* quando ele escolhe quando entrar e sair.

=== Prestação e sensibilidade

A função *PGTO* calcula a prestação: um financiamento de R\$ 200.000 em 240 meses a 0,9% ao mês tem prestação de cerca de *R\$ 2.037* (sistema Price). Variar a taxa ou o prazo e observar a prestação e o *total pago* é a melhor maneira de entender o custo do crédito; as funções valem para o sistema Price, e SAC e outros sistemas exigem montar a tabela de amortização.

== Retorno Real Líquido: Inflação e Imposto Corroem o Resultado

=== A conta em duas etapas

O retorno que importa é o *real líquido*: depois do imposto e da inflação. O imposto incide sobre o ganho *nominal* e a inflação corrói o poder de compra do total. Para um investimento que rende 12% ao ano com imposto de 15% sobre o ganho, o retorno nominal líquido é $12% times (1 - 15%) = "10,2"%$. O retorno real líquido é $ r_"real" = (1 + r_"líq") / (1 + pi) - 1 $. A tabela mostra o efeito de diferentes taxas de inflação:

#tabela(
  columns: (auto, auto, auto),
  header: ([Inflação], [Retorno nominal líquido], [Retorno real líquido]),
  [3,0%], [10,20%], [6,99%],
  [4,5%], [10,20%], [5,45%],
  [6,0%], [10,20%], [3,96%],
  [8,0%], [10,20%], [2,04%],
)

=== O que a tabela ensina

*O imposto incide sobre o ganho nominal, que inclui a inflação*: com inflação de 8%, o investidor paga imposto sobre 12% de ganho quando parte dele só repõe a inflação, e o retorno real líquido cai para 2,04%. Por isso aplicações *isentas* (LCI e LCA emitidas até 2026, poupança) ou com *imposto deferido* (previdência PGBL) têm vantagem maior quando a inflação sobe, e *alíquotas regressivas* com prazo premiam quem fica. Para decisões de longo prazo, converta sempre as taxas para *real líquido* antes de comparar. Os números são ilustrativos.

== "Sem Juros" não é de Graça: a Taxa Embutida no Parcelamento

=== O desconto à vista revela a taxa

Um produto de R\$ 1.000 é vendido em *n parcelas sem juros* ou *à vista com desconto*. Se o desconto à vista é de, por exemplo, 4% no caso de 3 parcelas, o consumidor que parcela está pagando uma *taxa implícita*: compra "financiada" de R\$ 960 (o preço à vista) em 3 prestações de R\$ 333,33. A taxa mensal $i$ que iguala o valor presente das parcelas (a primeira em 30 dias) ao preço à vista é a *taxa embutida*:

#tabela(
  columns: (auto, auto, auto, auto, auto),
  header: ([Parcelamento], [Desconto à vista], [Preço à vista], [Taxa mensal embutida], [Taxa anual equivalente]),
  [3x de R\$ 333,33], [4%], [R\$ 960], [2,07%], [27,9%],
  [6x de R\$ 166,67], [7%], [R\$ 930], [2,11%], [28,5%],
  [10x de R\$ 100,00], [10%], [R\$ 900], [1,96%], [26,3%],
  [12x de R\$ 83,33], [12%], [R\$ 880], [2,02%], [27,2%],
)

=== Como usar

Compare a *taxa embutida* com o que o dinheiro *renderia* (aplicando o valor à vista e pagando as parcelas) e com o custo do seu crédito: se o desconto à vista é maior que o retorno que você obteria aplicando o dinheiro, *pagar à vista compensa*; se não, o parcelamento é vantajoso. Com a *inflação* e o rendimento de uma aplicação de baixo risco, parcelar sem juros pode ser vantajoso, desde que o lojista ofereça *preço igual* à vista e a prazo (o desconto de 0% implica taxa embutida zero). Os números são ilustrativos.

== Anuidades e Perpetuidades Crescentes: Quanto Custa uma Renda que Acompanha a Inflação

=== A fórmula

Uma renda que *cresce* à taxa $g$ ao ano (por exemplo, reajustada pela inflação) tem valor presente $ "VP" = C / (r - g) [1 - ((1 + g) / (1 + r))^n] $, em que $C$ é o primeiro pagamento, $r$ a taxa de desconto e $n$ o número de pagamentos. Na *perpetuidade crescente* ($n arrow infinity$), $"VP" = C / (r - g)$, desde que $r > g$.

=== Exemplo: renda de R\$ 36.000 por ano durante 25 anos

Com taxa de desconto de 10% ao ano, a renda de R\$ 36.000 por ano, *sem reajuste*, vale R\$ 326.773 no início. Reajustada em 4% ao ano, vale R\$ 452.372: 38% a mais, o *custo de manter o poder de compra*. A tabela mostra o valor para diferentes taxas de reajuste:

#tabela(
  columns: (auto, auto),
  header: ([Reajuste anual $g$], [Valor presente da renda]),
  [0%], [R\$ 326.773],
  [2%], [R\$ 381.860],
  [4%], [R\$ 452.372],
  [6%], [R\$ 543.490],
)

Em perpetuidade, a renda crescente a 4% vale R\$ 600.000 (contra R\$ 360.000 sem reajuste). Isso mostra por que o *indexador* importa em previdência e aposentadoria: uma renda nominal fixa perde poder de compra, e o capital necessário para *protegê-la* é maior. Quando $g$ se aproxima de $r$, o valor *dispara* (3.600.000 com $g$ de 9%), e quando $g >= r$, a fórmula da perpetuidade *deixa de valer*. Os números são ilustrativos.

== Estudo de Caso Resolvido: Financiar ou Juntar Dinheiro?

*Situação.* Uma pessoa quer comprar um carro de *R\$ 60.000*. Opção A: dar *R\$ 12.000 de entrada* e financiar *R\$ 48.000 em 48 parcelas* a *1,3% ao mês*. Opção B: não financiar e *poupar* a mesma parcela mensal em um CDB com retorno líquido de *0,85% ao mês*, comprando à vista quando o saldo chegar a R\$ 60.000.

*Passo 1 — A parcela do financiamento (Price).* $P = 48.000 times "0,013" / (1 - "1,013"^(-48)) = "R$" "1.350,52"$. *Total pago:* $12.000 + 48 times "1.350,52" = "R$" "76.824,97"$; os *juros* somam R\$ 16.824,97 (35% do valor financiado).

*Passo 2 — Quanto tempo leva poupar a mesma parcela.* Com aportes de R\$ 1.350,52 a 0,85% ao mês, o saldo atinge R\$ 60.000 quando $n = ln(1 + 60.000 times "0,0085" / "1.350,52") / ln("1,0085") approx "37,9"$ meses. Isto é, em *cerca de 38 meses* (3 anos e 2 meses) o comprador teria o carro à vista, sem entrada e sem pagar R\$ 16.825 de juros, pagando $38 times "1.350,52" = 51.320$ do próprio bolso (os rendimentos completam o resto). Se ela também aplicasse os R\$ 12.000 que daria de entrada, o prazo cairia para cerca de 30 meses. A conta supõe que o preço do carro não suba no período.

*Passo 3 — Comparação.* Financiando, o carro vem *hoje*, e a pessoa paga R\$ 76.825 ao todo em 48 meses; poupando, ele vem *em 38 meses*, com R\$ 51.320 desembolsados. A diferença de custo é de *R\$ 25.505*, que é o preço de ter o carro 3 anos antes. Se o aporte fosse menor, por exemplo R\$ 1.017,52 (o aporte que junta R\$ 60.000 em 48 meses), o prazo se igualaria ao do financiamento, com custo total de $48 times "1.017,52" = 48.841$.

*Conclusão e sensibilidade.* O financiamento só vale quando o *benefício de ter o bem agora* (por exemplo, uso para trabalho) supera o custo financeiro; o CET deve ser comparado com o retorno líquido da poupança. Se a taxa do financiamento fosse de 0,6% ao mês (abaixo do retorno de 0,85%), financiar e investir a diferença seria vantajoso (*arbitragem de custo de capital*, comum em promoções de montadoras com taxa zero). Sempre calcule o *valor presente* das parcelas com a sua taxa de oportunidade.

== Resumo e Leituras Recomendadas

#checklist[
  - Juros remuneram preferência temporal, risco e inflação; o mercado financeiro transfere recursos, forma preços, divide riscos e dá liquidez.
  - Juros compostos: $M = C (1 + i)^n$; taxas equivalentes exigem potência; taxa real é $(1 + n) / (1 + pi) - 1$.
  - Série postecipada: $"VP" = P (1 - (1 + i)^(-n)) / i$; perpetuidade: $P / i$ (ou $P_1 / (i - g)$ se crescente).
  - Price tem parcela fixa; SAC tem amortização fixa e custa menos juros; compare pelo CET.
  - VPL positivo cria valor; TIR pode ter várias raízes; payback ignora o que vem depois.
  - Dias úteis (252) e corridos (365) coexistem no mercado; confira sempre a convenção.
]

*Leituras recomendadas*
- PUCCINI, Abelardo. _Matemática Financeira: Objetiva e Aplicada_. Saraiva.
- ASSAF NETO, Alexandre. _Matemática Financeira e suas Aplicações_. Atlas.
- BREALEY, Richard; MYERS, Stewart; ALLEN, Franklin. _Principles of Corporate Finance_. McGraw-Hill.
- FISHER, Irving. _The Theory of Interest_ (1930).
- Portais: Banco Central do Brasil (taxas e calculadora do cidadão), IBGE, FGV, B3 e ANBIMA.


= Macroeconomia e Política Econômica

#objetivos(
  [Interpretar PIB, inflação, emprego, contas públicas e setor externo e saber onde obter cada dado.],
  [Explicar como a política monetária e a fiscal afetam juros, câmbio e preços de ativos.],
  [Aplicar modelos simples: regra de Taylor, multiplicadores e dinâmica da dívida pública.],
  [Relacionar cenários macroeconômicos às classes de ativos e ler notícias com método.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Leis, metas e dados citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Metas de inflação, parâmetros fiscais e séries estatísticas mudam; confirme no Banco Central, IBGE e Tesouro Nacional.
]

== Contexto e Conceitos

=== O que a macroeconomia estuda e por que importa ao investidor

A *macroeconomia* analisa a economia como um todo: produção, emprego, preços, juros, câmbio, contas públicas e relações com o exterior. Para o investidor, ela é o *pano de fundo* de todos os preços: a taxa de juros define o desconto de todos os fluxos futuros; a inflação corrói o retorno real; o câmbio afeta empresas exportadoras e importadoras; e as contas públicas determinam o risco da dívida do governo e, por tabela, o custo de capital de todo o país.

Os objetivos clássicos da política econômica são *crescimento sustentável*, *estabilidade de preços*, *pleno emprego* e *equilíbrio externo*. Eles nem sempre são compatíveis no curto prazo: estimular a demanda pode acelerar o crescimento e também a inflação.

=== Escolas de pensamento

#tabela(
  columns: (auto, 1.5fr, 1.3fr),
  header: ([Escola], [Ideia central], [Implicação para política]),
  [Clássica e neoclássica], [Mercados se ajustam sozinhos; moeda é neutra no longo prazo], [Estado mínimo; foco na oferta],
  [Keynesiana], [A demanda agregada determina o produto no curto prazo; mercados podem ficar em desequilíbrio], [Política fiscal e monetária contracíclica],
  [Monetarista], [A inflação é um fenômeno monetário], [Regras para a expansão da moeda],
  [Novo-keynesiana], [Rigidez de preços e expectativas racionais; credibilidade importa], [Metas de inflação e juros como instrumento],
  [Estruturalista e heterodoxa (América Latina)], [Inflação inercial e restrições estruturais], [Planos de estabilização, políticas industriais],
)

=== Como surgiu e como evoluiu

A macroeconomia moderna nasceu com *Keynes* (1936), em resposta à Grande Depressão. As *contas nacionais* foram sistematizadas por Simon Kuznets e outros nos anos 1930 e 1940. Nos anos 1970, a estagflação (inflação alta com baixo crescimento) desacreditou parte do consenso keynesiano e fortaleceu o monetarismo e as expectativas racionais. A partir dos anos 1990, difundiu-se o *regime de metas de inflação* (Nova Zelândia, 1990), adotado no Brasil em 1999, após a mudança do regime cambial.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [PIB nominal e real], [Valor da produção a preços correntes e a preços constantes],
  [Deflator do PIB], [Índice que converte PIB nominal em real],
  [PIB per capita], [PIB dividido pela população],
  [PIB potencial e hiato do produto], [Nível sustentável de produção; diferença entre o PIB efetivo e o potencial],
  [Taxa de desocupação], [Pessoas desocupadas na força de trabalho],
  [Inflação, deflação e desinflação], [Alta, queda e desaceleração do nível de preços],
  [Núcleo de inflação], [Medida que exclui itens voláteis],
  [Expectativas de inflação], [Projeções de agentes (Boletim Focus)],
  [Meta de inflação e banda], [Alvo e intervalo de tolerância],
  [Taxa de juros neutra], [Juro real que não estimula nem esfria a economia],
  [Resultado primário e nominal], [Receitas menos despesas, sem e com juros da dívida],
  [Dívida bruta e líquida], [Passivos do governo; sem e com desconto dos ativos],
  [Balanço de pagamentos], [Registro das transações com o exterior],
  [Conta corrente], [Balança comercial, serviços e rendas],
  [Reservas internacionais], [Ativos em moeda estrangeira do banco central],
  [Câmbio nominal e real], [Cotação da moeda; cotação ajustada pela inflação relativa],
  [Termos de troca], [Relação entre preços de exportação e de importação],
  [Multiplicador], [Efeito total de uma variação inicial de gasto ou de moeda],
  [Estagflação], [Inflação alta com estagnação e desemprego],
  [Risco-país], [Prêmio exigido para financiar o país (CDS, EMBI)],
)

== Mecânica Detalhada

=== PIB e contas nacionais

O PIB pode ser calculado por três óticas equivalentes:
- *Ótica da produção (valor adicionado):* soma o valor adicionado de agropecuária, indústria e serviços, mais impostos sobre produtos.
- *Ótica da despesa:* $"PIB" = C + I + G + (X - M)$ (consumo das famílias, investimento, gastos do governo e exportações líquidas).
- *Ótica da renda:* soma salários, lucros, aluguéis e impostos.

O *IBGE* divulga o PIB trimestralmente (taxa em relação ao trimestre anterior, ajustada sazonalmente, e em relação ao mesmo trimestre do ano anterior). O *PIB real* usa preços constantes; a diferença entre a variação nominal e a real é o *deflator*. O *hiato do produto* indica aquecimento (positivo) ou ociosidade (negativo).

=== Mercado de trabalho

A *PNAD Contínua* (IBGE) mede a taxa de desocupação; o *Novo Caged* (Ministério do Trabalho) registra admissões e desligamentos formais. Emprego forte e salários crescendo acima da produtividade podem pressionar a inflação de serviços. A *taxa de participação* e a *informalidade* ajudam a interpretar a taxa de desocupação.

=== Inflação

O *IPCA* (IBGE) é o índice oficial e referência da meta; o *IPCA-15* é uma prévia; o *INPC* acompanha famílias de menor renda; o *IGP-M* (FGV) tem forte peso de preços no atacado e do câmbio; há *núcleos* (por exemplo, exclusão de alimentos e energia, médias aparadas) e a separação entre *preços livres* e *administrados* (energia, combustíveis, planos de saúde). A inflação pode vir de *demanda* (economia aquecida), *custos* (câmbio, commodities, energia) ou *inércia* (indexação). As *expectativas*, medidas pelo Boletim *Focus* (Banco Central), moldam a inflação futura.

=== Política monetária e o regime de metas

O *Conselho Monetário Nacional* define a *meta de inflação* (3,0% ao ano, com intervalo de tolerância de 1,5 ponto percentual para cima e para baixo, isto é, de 1,5% a 4,5%, fixada pela Resolução CMN 5.141/2024; desde janeiro de 2025 a meta é *contínua*, medida pelo IPCA acumulado em 12 meses, e só é considerada descumprida se a inflação ficar fora do intervalo por *seis meses consecutivos*; _conferido em fontes do Banco Central e do governo federal nesta sessão_). O *Copom* (Comitê de Política Monetária) do Banco Central se reúne *oito vezes por ano* e define a *meta para a Selic*. Os principais canais de transmissão são:
- *Canal de juros e crédito:* juros altos encarecem o crédito e desestimulam consumo e investimento.
- *Canal do câmbio:* juros mais altos tendem a valorizar a moeda, reduzindo a inflação de importados.
- *Canal das expectativas:* a credibilidade do banco central ancora as projeções.
- *Canal da riqueza:* juros altos reduzem o preço de ativos e o consumo.
Os efeitos levam *de seis a dezoito meses* para se completar. Instrumentos incluem a meta Selic, as *operações compromissadas* (mercado aberto), o *compulsório* e a *comunicação* (atas, comunicados, projeções).

=== Política fiscal e dívida pública

A *política fiscal* usa receitas (impostos e contribuições), despesas (obrigatórias e discricionárias) e investimentos para estabilizar a economia e prover serviços. Medidas importantes: *resultado primário* (sem juros), *resultado nominal* (com juros) e *dívida bruta e líquida do governo geral* em % do PIB. As regras fiscais brasileiras evoluíram da *Lei de Responsabilidade Fiscal (2000)* para o *teto de gastos (Emenda Constitucional 95/2016)* e o *Novo Arcabouço Fiscal (Lei Complementar 200/2023)*, que combina metas de resultado primário com limites de crescimento da despesa.

=== Setor externo e câmbio

O *balanço de pagamentos* registra a *conta corrente* (balança comercial de bens, serviços e rendas) e a *conta capital e financeira* (investimento direto, investimento em carteira, empréstimos). Um déficit em conta corrente precisa ser financiado com entrada de capital. O Brasil adota *câmbio flutuante*, com *reservas internacionais* e intervenções pontuais. O câmbio responde a diferencial de juros, apetite global por risco, preços de commodities, fluxos de capital e percepção fiscal. O *câmbio real* é o nominal ajustado pelos preços relativos e mede a competitividade.

=== Moeda e crédito

Os agregados monetários (*M1*, *M2*, *M3*, *M4*) classificam a moeda por liquidez. O *multiplicador monetário* explica como os bancos criam moeda ao emprestar parte dos depósitos. O *compulsório* (parcela dos depósitos que os bancos devem manter no BC) limita essa expansão.

=== Ciclos e indicadores

*Antecedentes* (confiança de empresários e consumidores, PMI, concessões de crédito, curva de juros) sinalizam o futuro; *coincidentes* (produção industrial, vendas no varejo, emprego) acompanham o ciclo; *defasados* (desemprego, inflação de serviços) confirmam. A *recessão técnica* ocorre com dois trimestres consecutivos de queda do PIB, e o *Comitê de Datação de Ciclos Econômicos (Codace)*, da FGV, define oficialmente os ciclos brasileiros.

=== Calendário e fontes

#tabela(
  columns: (auto, auto, 1.2fr),
  header: ([Indicador], [Fonte], [Frequência]),
  [PIB], [IBGE], [Trimestral],
  [IPCA e IPCA-15], [IBGE], [Mensal],
  [PNAD Contínua (desemprego)], [IBGE], [Mensal (trimestre móvel)],
  [Novo Caged], [Ministério do Trabalho], [Mensal],
  [Selic e decisões do Copom], [Banco Central], [Oito reuniões por ano],
  [Focus], [Banco Central], [Semanal],
  [Resultado fiscal e dívida], [Tesouro Nacional e Banco Central], [Mensal],
  [Balança comercial], [Ministério do Desenvolvimento, Indústria, Comércio e Serviços], [Mensal],
  [Confiança], [FGV], [Mensal],
)

== Matemática da Macroeconomia

=== Crescimento real, nominal e per capita

O PIB nominal cresce $(1 + g_("nom")) = (1 + g_("real"))(1 + pi_("def"))$, em que $pi_("def")$ é a variação do deflator. Logo $g_("real") = (1 + g_("nom")) / (1 + pi_("def")) - 1$. O crescimento *per capita* é $(1 + g_("real")) / (1 + g_("pop")) - 1$. Com $g_("nom") = 10\%$ e deflator de $6\%$: $g_("real") = "3,77"\%$. Com PIB de $2\%$ e população de $"0,5"\%$: per capita de $"1,49"\%$.

=== Multiplicador keynesiano

Se o consumo é $C = c Y$ (propensão marginal a consumir $c$) e há gasto autônomo $A$, então $Y = c Y + A$ e $Y = A / (1 - c)$. O *multiplicador* é $k = 1 / (1 - c)$: com $c = "0,8"$, $k = 5$; um aumento de R\$ 10 em gasto autônomo eleva a renda em R\$ 50. Com imposto proporcional $t$, $k = 1 / (1 - c(1 - t))$: com $t = 20\%$, $k = "2,78"$.

=== Multiplicador monetário

Se os bancos mantêm uma fração $r$ de cada depósito como reserva, um depósito $D$ gera empréstimos que retornam como novos depósitos, formando uma P.G. de razão $(1 - r)$. O total de depósitos é $D / r$. Com $r = 20\%$, o multiplicador é 5; com $r = 25\%$, é 4.

=== Regra de Taylor

A *regra de Taylor* resume como o banco central ajusta o juro nominal $i$:
$ i = r^* + pi + alpha (pi - pi^*) + beta y $
em que $r^*$ é o juro real neutro, $pi$ a inflação, $pi^*$ a meta, $y$ o hiato do produto, e $alpha, beta$ pesos (tipicamente 0,5). Com $r^* = "4,5"\%$, $pi = "5,5"\%$, meta de 3%, hiato zero: $i = "4,5" + "5,5" + "0,5" ("5,5" - 3) = "11,25"\%$. Com hiato de $-2\%$: $i = "10,25"\%$. Não é uma regra mecânica, mas ajuda a ler o *tom* do banco central.

=== Dinâmica da dívida pública

Seja $b$ a dívida em proporção do PIB, $i$ o juro nominal implícito, $g$ o crescimento do PIB nominal e $p$ o resultado primário (superávit positivo, em % do PIB). Então
$ b_t = b_(t - 1) times (1 + i) / (1 + g) - p_t $
A dívida *explode* se $i > g$ e o primário não compensa. O *primário que estabiliza* a dívida é $p^* = b (i - g) / (1 + g)$. Com $b = 76\%$, $i = 11\%$ e $g = 7\%$ (PIB nominal), $p^* approx "2,84"\%$ do PIB. Sem primário, $b$ sobe de 76% para 78,8%, 81,8%, 84,8%, 88,0% e 91,3% em cinco anos.

=== Câmbio real e paridade do poder de compra

O câmbio real é $e_("real") = e times P^* / P$ ($e$ em R\$ por US\$). Se o câmbio nominal fica em R\$ 5,00 e a inflação é de 5% no Brasil e 3% nos EUA, o real passa a $"5,00" times "1,03" / "1,05" = "4,90"$: houve *valorização real*, que reduz a competitividade dos exportadores. A *paridade do poder de compra* diz que, no longo prazo, o câmbio compensa a diferença de inflação.

== Exemplos Graduados

=== Nível 1 — Lendo PIB e inflação

O PIB nominal cresceu 10% e o deflator 6%: o PIB real cresceu 3,77%. Se a população cresceu 0,5% e o PIB real 2%, a renda per capita cresceu 1,49%. Uma inflação de 5,5% com meta de 3% e banda de 1,5 ponto está *acima do teto* (4,5%): a política monetária tende a ser restritiva.

=== Nível 2 — Multiplicadores e Taylor

Um aumento de R\$ 10 bilhões em investimento público, com $c = "0,8"$ e sem imposto, elevaria a renda em R\$ 50 bilhões; com imposto proporcional de 20%, em R\$ 27,8 bilhões. A regra de Taylor, com $r^* = "4,5"\%$, inflação de 5,5%, meta de 3% e hiato zero, sugere Selic de 11,25%; com hiato de $-2\%$, 10,25%: a diferença de 1 ponto mostra o peso da ociosidade da economia.

=== Nível 3 — Dívida pública e primário

Um país tem dívida de 76% do PIB, juro nominal de 11% e crescimento nominal de 7%. Sem superávit primário, a dívida chega a 91,3% do PIB em cinco anos; para estabilizá-la seria preciso um superávit primário de 2,84% do PIB. Se o crescimento nominal fosse de 9% (maior crescimento real ou inflação), $p^* = "0,76" times "0,02" / "1,09" = "1,39"\%$: o crescimento *ajuda* a dívida, e juros altos *pioram*. Daí a relação direta entre percepção fiscal, juros longos e câmbio.

=== Nível 4 — Do cenário ao ativo

Cenário: o governo anuncia um pacote que *amplia gastos sem fonte de receita*. Efeitos esperados: o mercado eleva o prêmio de risco; os *juros futuros sobem*; o *dólar sobe*; a bolsa cai nos setores sensíveis a juros; títulos *prefixados longos* perdem valor na marcação a mercado; o Banco Central tende a manter a Selic alta por mais tempo. Quem tem *Tesouro Selic* é pouco afetado; quem tem *IPCA+ longo* sofre perda temporária de preço, mas mantém o ganho real contratado se segurar até o vencimento; exportadores se beneficiam do dólar mais alto, importadores sofrem.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [1973 e 1979], [Choques do petróleo geraram estagflação nos países avançados], [Choques de oferta desafiam a política monetária],
  [Brasil, 1994–1999], [Plano Real e âncora cambial; crise cambial de 1999 e adoção do câmbio flutuante e do regime de metas], [Âncora rígida pode ser insustentável sem credibilidade fiscal],
  [Brasil, 2002], [Incerteza eleitoral elevou o risco-país, o dólar chegou perto de R\$ 4 e os juros subiram], [Percepção de risco move câmbio e juros],
  [Mundo, 2008–2009], [Crise financeira global: bancos centrais cortaram juros e injetaram liquidez], [Política monetária não convencional, como compra de ativos],
  [Brasil, 2014–2016], [Recessão profunda, com queda do PIB em 2015 e 2016, perda do grau de investimento e inflação elevada], [Desequilíbrio fiscal e perda de credibilidade custam crescimento],
  [Brasil, 2016], [O teto de gastos (EC 95) mudou a regra fiscal; foi substituído pelo arcabouço fiscal de 2023], [Regras fiscais evoluem; credibilidade vem do cumprimento],
  [Mundo, 2020], [Pandemia: queda forte do PIB, estímulos fiscais e monetários inéditos], [Choques exógenos exigem resposta rápida e deixam herança de dívida],
  [Brasil e mundo, 2021–2022], [Inflação global elevou juros; o IPCA brasileiro passou de 10% em 2021 e a Selic chegou a 13,75% em 2022], [Inflação persistente exige juros altos por tempo prolongado],
  [Brasil, 2024–2025], [Selic subiu novamente até 15% ao ano diante de inflação e expectativas desancoradas], [A comunicação do banco central influencia as expectativas],
)

Os resumos acima descrevem fatos amplamente noticiados; confira séries e datas nas fontes primárias.

== Comparativos e Quando Usar Cada Indicador

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Indicador], [Mede], [Vantagem], [Cuidado]),
  [PIB], [Produção total], [Visão geral da economia], [Defasado; revisado],
  [Produção industrial e vendas no varejo], [Atividade mensal], [Mais frequente que o PIB], [Setorial, volátil],
  [IPCA], [Inflação ao consumidor], [Referência da meta e dos títulos IPCA+], [Cesta média; cada família tem a sua],
  [Núcleos], [Tendência da inflação], [Filtram choques], [Não são oficiais da meta],
  [Focus], [Expectativas do mercado], [Antecipa a política monetária], [Mudam rápido],
  [Resultado primário], [Esforço fiscal], [Mede a gestão corrente], [Exclui juros e fluxos extraordinários],
  [Dívida/PIB], [Solvência], [Trajetória de longo prazo], [Depende do PIB e dos juros],
  [Conta corrente], [Dependência externa], [Financiamento do déficit], [Pode ser financiada por investimento direto],
)

#tabela(
  columns: (1fr, 1.2fr, 1.4fr),
  header: ([Cenário], [Tende a favorecer], [Tende a prejudicar]),
  [Juros subindo], [Pós-fixados, bancos], [Prefixados e IPCA+ longos, ações de crescimento, FIIs],
  [Juros caindo], [Prefixados e IPCA+ longos, ações, FIIs], [Retorno dos pós-fixados],
  [Inflação em alta], [IPCA+, ativos reais], [Prefixados, pós com juro real baixo],
  [Dólar em alta], [Exportadoras, ativos no exterior], [Importadoras, dívidas em dólar sem hedge],
  [Risco fiscal em alta], [Dólar, ativos externos, curtos], [Prefixados longos, bolsa local],
  [Crescimento forte], [Ações cíclicas, crédito], [Renda fixa longa pelo risco de juros],
  [Recessão], [Renda fixa de qualidade, setores defensivos], [Cíclicos, crédito de pior qualidade],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Concluir que "juros altos são sempre ruins": prejudicam crédito e ações, mas favorecem pós-fixados.
2. Prever câmbio ou bolsa de curto prazo com um único indicador.
3. Confundir resultado primário com nominal, ou dívida bruta com líquida.
4. Tratar projeções do Focus como certezas.
5. Ignorar a defasagem da política monetária e esperar efeitos imediatos.
6. Olhar a inflação acumulada de 12 meses sem ver a tendência mensal (inflação em ritmo anualizado).
7. Comparar PIB nominal de países sem corrigir câmbio e preços.

*Casos-limite*
- *Hiato do produto:* é não observável e depende de estimativas; economistas divergem.
- *Meta contínua:* a inflação pode estar fora da banda por poucos meses sem descumprimento formal; o descumprimento é apurado em janelas definidas.
- *Dívida e crescimento:* se $g > i$, a dívida pode cair mesmo com déficit primário. Isso foi frequente em economias avançadas nas últimas décadas, mas é menos comum em países de juro alto, como o Brasil, e pode se reverter depressa.
- *Choques de oferta:* a política monetária tem pouco poder sobre preços de commodities.
- *Câmbio e fluxos de curto prazo:* o dólar pode subir mesmo com juros altos se o risco fiscal ou global pesa mais.
- *Revisões de dados:* o PIB e outras séries são revisados; decisões baseadas em números preliminares podem mudar.

== Exercícios

*Nível 1 — Básico*
1. Escreva o PIB pela ótica da despesa e identifique cada componente.
2. O PIB nominal cresceu 10% e o deflator 6%. Qual o crescimento real?
3. PIB real de 2% e população de 0,5%: qual o crescimento per capita?
4. Qual a diferença entre resultado primário e nominal?
5. O que é recessão técnica?
6. Qual a periodicidade das reuniões do Copom e quem define a meta de inflação?
7. A Selic sobe. O que tende a acontecer com o crédito e com o preço de um prefixado longo?
8. Cite duas fontes oficiais de dados de inflação e de política monetária.

*Nível 2 — Intermediário*
9. Com $c = "0,8"$, qual o multiplicador keynesiano? E com imposto proporcional de 20%?
10. Reserva de 25% sobre os depósitos: qual o multiplicador monetário?
11. Regra de Taylor com $r^* = "4,5"\%$, inflação de 5,5%, meta de 3%, hiato de $-2\%$ e pesos de 0,5. Qual a Selic sugerida?
12. Câmbio nominal de R\$ 5,00; inflação de 5% no Brasil e 3% nos EUA. Qual o câmbio real e o que ocorreu com a competitividade?
13. Dívida de 76% do PIB, $i = 11\%$ e $g = 7\%$. Qual o primário que estabiliza a dívida?
14. Cenário de queda dos juros: quais ativos tendem a ganhar?
15. Exportações de R\$ 340 e importações de R\$ 260 bilhões. Qual o saldo comercial?
16. Selic de 15% e IPCA esperado de 5%: qual o juro real ex-ante?

*Nível 3 — Avançado*
17. Deduza o multiplicador keynesiano $k = 1 / (1 - c)$.
18. Deduza o primário estabilizador $p^* = b (i - g) / (1 + g)$.
19. Simule a dívida por 3 anos, sem primário, com $b_0 = 76\%$, $i = 11\%$ e $g = 7\%$.
20. Explique por que a diferença $i - g$ é central para a sustentabilidade da dívida.
21. Analise o impacto de uma alta do risco fiscal sobre juros futuros, câmbio e bolsa.
22. Se a inflação em 12 meses é de 5,5% mas o ritmo anualizado dos últimos 3 meses é de 3,5%, o que isso sugere para a política monetária?

== Gabarito Comentado

*Nível 1*
1. $"PIB" = C + I + G + (X - M)$: consumo, investimento, gastos do governo, exportações e importações.
2. $"1,10" / "1,06" - 1 = "3,77"\%$.
3. $"1,02" / "1,005" - 1 = "1,49"\%$.
4. O *primário* exclui os juros da dívida; o *nominal* os inclui.
5. Queda do PIB por dois trimestres consecutivos.
6. *Oito vezes por ano*; a meta é definida pelo *Conselho Monetário Nacional*.
7. O crédito fica mais caro e a demanda desacelera; o preço do prefixado longo *cai* (marcação a mercado).
8. IBGE (IPCA) e Banco Central (Selic, Focus, Copom).

*Nível 2*
9. $k = 1 / (1 - "0,8") = 5$; com $t = 20\%$: $1 / (1 - "0,8" times "0,8") = "2,78"$.
10. $1 / "0,25" = 4$.
11. $i = "4,5" + "5,5" + "0,5" times "2,5" + "0,5" times (-2) = "10,25"\%$.
12. $"5,00" times "1,03" / "1,05" = "4,90"$; houve *valorização real* do real e perda de competitividade dos exportadores.
13. $p^* = "0,76" times "0,04" / "1,07" approx "2,84"\%$ do PIB.
14. Prefixados e IPCA+ longos, ações de crescimento e FIIs tendem a se valorizar; pós-fixados passam a render menos.
15. $340 - 260 = "R$" 80$ bilhões de superávit.
16. $"1,15" / "1,05" - 1 = "9,52"\%$.

*Nível 3*
17. $Y = C + A = c Y + A$, logo $Y (1 - c) = A$ e $Y = A / (1 - c)$; a derivada em relação a $A$ é $k = 1 / (1 - c)$.
18. Para estabilizar, $b_t = b_(t-1) = b$. De $b = b (1 + i) / (1 + g) - p$, vem $p = b ((1 + i) / (1 + g) - 1) = b (i - g) / (1 + g)$.
19. $b_1 = 76 times "1,11" / "1,07" = "78,84"\%$; $b_2 = "81,79"\%$; $b_3 = "84,85"\%$.
20. Se $i > g$, a dívida cresce por conta dos juros mesmo sem novo déficit primário e exige superávit para estabilizar; se $i < g$, o crescimento a "dissolve". Por isso o prêmio de risco que eleva $i$ e o baixo crescimento deterioram a dinâmica.
21. Alta do risco fiscal eleva o prêmio exigido: juros futuros sobem (curva mais inclinada), o câmbio se desvaloriza (dólar sobe) e a bolsa cai nos setores mais sensíveis a juros; títulos longos perdem valor na marcação a mercado.
22. O ritmo recente é menor que o acumulado: sinaliza *desaceleração*, o que reduz a pressão para novas altas de juros e pode abrir espaço para cortes, se as expectativas também cederem.


== Como o Banco Central Faz a Selic Valer: Compromissadas, Selic Over e CDI

=== Meta, Selic over e CDI

O *Copom* fixa a *meta da taxa Selic* (oito reuniões por ano). A taxa que de fato se forma no mercado é a *Selic over*: a taxa média ponderada, de um dia, das operações com *títulos públicos federais* (compromissadas) registradas no sistema Selic. O Banco Central conduz a Selic over para a meta com operações no mercado aberto. O *CDI* (taxa média dos depósitos interfinanceiros de um dia) fica muito próximo da Selic over, em geral poucos centésimos de ponto abaixo, e é a referência da maior parte da renda fixa privada.

=== Operações compromissadas: o instrumento principal

Na *operação compromissada*, uma parte vende um título com o *compromisso de recomprá-lo* em data e preço combinados (e a outra o inverso). Quando o BC *vende títulos com compromisso de recompra*, retira liquidez do sistema e eleva a taxa; quando *compra com compromisso de revenda*, injeta liquidez e a reduz. O resultado, para os bancos, é um mercado de curtíssimo prazo com taxa próxima à meta. A existência de um estoque grande de compromissadas do BC tem efeito contábil: elas entram na *dívida bruta do governo geral* (um dos indicadores usados em comparações internacionais). Confira a metodologia vigente do Banco Central.

=== Outros instrumentos

O *depósito compulsório* obriga os bancos a manter parte dos depósitos no BC e altera a capacidade de crédito do sistema. A *assistência financeira de liquidez* (redesconto) empresta aos bancos em situações específicas, mediante garantias. A *comunicação* (ata do Copom, relatórios) também importa: o mercado reprecifica os juros futuros a partir das expectativas, antes de a meta mudar.

=== Um exemplo numérico

Suponha, apenas como ilustração, uma Selic over de 14,65% ao ano. O fator diário em 252 dias úteis é $"1,1465"^(1/252) - 1 = "0,05427"%$. Em 21 dias úteis, o rendimento é de cerca de *1,146%*; em 63 dias úteis (um trimestre), de cerca de *3,477%*. Uma operação compromissada de R\$ 1 bilhão por um dia a essa taxa paga cerca de *R\$ 542.662* de juros. Quando a meta muda, a Selic over e o CDI mudam quase de imediato, e os juros futuros (DI) já embutiam a expectativa. Os números não representam nenhum valor vigente; consulte a série oficial do Banco Central.

== Juro Real, Curva de Phillips, Juro Neutro e Risco-País

=== Juro real ex-ante: a equação de Fisher

O que importa para decisões é o *juro real*, não o nominal. A relação exata é $ (1 + i) = (1 + r)(1 + pi^e) $, em que $i$ é o juro nominal, $r$ o real e $pi^e$ a inflação *esperada*. Com um juro nominal ilustrativo de 14,75% ao ano e inflação esperada de 4,5%, $r = "1,1475"/"1,045" - 1 = "9,81"%$ ao ano; se a expectativa for de 4,0%, o juro real *ex-ante* sobe para $"1,1475"/"1,04" - 1 = "10,34"%$. Juros reais altos desestimulam consumo e investimento e atraem capital para a renda fixa; ele é *ex-ante* (calculado com a expectativa) e se diferencia do *ex-post* (calculado com a inflação realizada). Os números são ilustrativos e não correspondem a valores vigentes.

=== Curva de Phillips e expectativas

A *curva de Phillips* relaciona inflação e atividade: quando a economia opera acima do potencial (*hiato do produto positivo*), a inflação tende a subir. Em sua versão com expectativas, $ pi = pi^e + alpha dot "hiato" + "choques" $. Com expectativa de 4,0%, coeficiente $alpha = "0,3"$ e hiato de 2%, a inflação seria de $"0,04" + "0,3" times "0,02" = "4,6"%$. A mensagem prática é que *expectativas ancoradas* na meta reduzem o custo de combater a inflação; por isso o Banco Central acompanha o *boletim Focus* e comunica suas intenções.

=== Juro neutro e a regra de Taylor

O *juro real neutro* ($r^*$) é o que não estimula nem desacelera a economia. Ele não é observável e é estimado por modelos. A *regra de Taylor* dá um parâmetro: $ i = r^* + pi + "0,5"(pi - pi^*) + "0,5" dot "hiato" $. Com $r^* = 5%$, inflação de 5,5%, meta de 3,0% e hiato de 1%, a regra sugere $i = 5 + "5,5" + "1,25" + "0,5" = "12,25"%$. A regra é uma *referência*, não uma obrigação: dependendo de $r^*$ e da expectativa, a prescrição muda bastante, e os bancos centrais olham muitos outros indicadores.

=== Risco-país

O *risco-país* mede o prêmio exigido para financiar um país em moeda forte, em geral como o *spread* (em pontos-base) entre o rendimento de títulos soberanos em dólar e o do Tesouro americano de prazo equivalente, ou pelo *CDS* soberano. Com um título soberano brasileiro em dólar a 6,9% e o Treasury a 4,4%, o spread é de *250 pontos-base*. Esse prêmio alimenta o *custo de capital* das empresas locais: no CAPM adaptado a países emergentes, soma-se o risco-país ao custo do capital próprio. Subidas do risco-país costumam coincidir com depreciação cambial e juros mais altos. Os valores do exemplo são ilustrativos.

== Formatos da Curva de Juros: Normal, Plana e Invertida

A *curva de juros* mostra a taxa por prazo. Em geral é *ascendente* (taxas longas maiores que as curtas, pelo prêmio de prazo e por expectativas de juros mais altos). Ela fica *plana* quando taxas curtas e longas se igualam e *invertida* quando as curtas superam as longas, o que sinaliza expectativa de queda dos juros (por exemplo, o Banco Central mantém a Selic alta para combater a inflação, mas o mercado espera cortes). A inversão costuma anteceder desacelerações e por isso é acompanhada como indicador, sem ser um prognóstico infalível. Exemplo ilustrativo: com taxa de 2 anos de 14,2% e de 10 anos de 13,1%, o *spread* 10 anos menos 2 anos é de *−110 pontos-base* (curva invertida) e a taxa a termo implícita entre os anos 2 e 10 é de $(("1,131"^(10)) / ("1,142"^2))^(1/8) - 1 = "12,83"%$ ao ano, abaixo das taxas atuais. Numa curva normal (2 anos a 10,5% e 10 anos a 12,8%), o spread é de *+230 pontos-base* e a taxa a termo para os anos 2 a 10 é de *13,38%*. A taxa a termo é a taxa futura implícita nas taxas de hoje; ela não é uma previsão, mas a taxa que torna indiferente investir no prazo longo ou no curto e reinvestir. Em renda fixa, uma curva invertida favorece prefixados longos se os juros efetivamente caírem; quem prevê juros altos por mais tempo prefere pós-fixados.

== Dinâmica da Dívida Pública, Lei de Okun e Política Monetária Não Convencional

=== A equação da dívida: r menos g

A relação dívida/PIB evolui como $ d_(t+1) = d_t (1 + r) / (1 + g) - "pb" $, em que $r$ é o juro *real* médio da dívida, $g$ o crescimento real do PIB e $"pb"$ o resultado primário (receitas menos despesas, sem juros) em % do PIB (positivo = superávit). Quando $r > g$, a dívida cresce por conta própria, e o governo precisa de superávit primário para estabilizá-la: o superávit que mantém $d$ constante é $"pb"^* = d (r - g) / (1 + g)$. Com $d$ = 75% do PIB, $r$ = 6% e $g$ = 2%, $"pb"^* = 75 times "0,04" / "1,02" = "2,94"%$ do PIB. Em 10 anos: sem superávit primário, a dívida sobe a cerca de *110%* do PIB; com superávit de 1%, a *98%*; com 3%, a *74%*. Se o crescimento fosse de 4% (com juro real de 6% e superávit de 1%), a dívida subiria bem menos, dos 75% iniciais para cerca de *80%*. Esse é o motivo de a *taxa de juros*, o *crescimento* e o *esforço fiscal* serem analisados juntos: um juro real alto torna difícil estabilizar a dívida.

=== A lei de Okun

A *lei de Okun* relaciona atividade e desemprego: quando o PIB cresce acima do potencial, a taxa de desemprego tende a cair. Numa versão simples, $ Delta u = -beta (g - g^*) $. Com $beta = "0,5"$, crescimento de 4% e potencial de 2%, o desemprego cai $"0,5" times 2 = 1$ ponto percentual. O coeficiente varia entre países e épocas; a relação serve como regra empírica, e não como lei exata, e dá o elo entre o ciclo (visto neste capítulo) e a *curva de Phillips* vista acima.

=== Política monetária não convencional

Quando o juro de curto prazo chega perto de zero, os bancos centrais usam instrumentos adicionais: a *flexibilização quantitativa* (compra de títulos em larga escala para reduzir juros longos e injetar liquidez), a *comunicação sobre o juro futuro* (*forward guidance*) e, em casos extremos, juros negativos. Esses instrumentos foram usados após a crise de 2008 e na pandemia. Efeitos colaterais incluem *alta dos preços de ativos*, *desigualdade* e dificuldade de *normalizar* o balanço do banco central. Em economias emergentes com juros reais altos, como o Brasil, o debate é outro: a transmissão do juro ao crédito e o prêmio de risco fiscal.

== Exercícios Complementares: Dívida Pública

1. Com dívida de 60% do PIB, juro real de 5% e crescimento de 2%, qual o superávit primário que estabiliza a dívida? E qual a dívida em 5 anos sem superávit? *Resposta:* $"pb"^* = 60 times "0,03" / "1,02" approx "1,76"%$ do PIB; sem superávit, a dívida chega a cerca de *69,4%* do PIB em 5 anos.

== Painel de Indicadores Brasileiros: o que Cada Um Mede

Para acompanhar a economia, é útil saber *quem produz* e *o que mede* cada indicador. A tabela resume os principais; as séries e a metodologia vigente estão nos sites das instituições.

#tabela(
  columns: (auto, auto, 1.6fr),
  header: ([Indicador], [Fonte], [O que mede]),
  [IPCA], [IBGE], [Inflação oficial ao consumidor; base da meta de inflação e de títulos como o Tesouro IPCA+],
  [INPC], [IBGE], [Inflação para famílias de menor renda; usada em reajustes],
  [IGP-M], [FGV], [Índice geral de preços (atacado, consumidor e construção); usado em contratos como aluguéis],
  [INCC], [FGV], [Custo da construção civil],
  [PIM, PMC, PMS], [IBGE], [Produção industrial, vendas do comércio e volume de serviços (atividade mensal)],
  [IBC-Br], [Banco Central], [Prévia mensal de atividade (referência para o PIB)],
  [PNAD Contínua], [IBGE], [Desemprego, renda e informalidade],
  [Caged], [Ministério do Trabalho], [Empregos formais criados e perdidos],
  [Focus], [Banco Central], [Expectativas de mercado para inflação, Selic, PIB e câmbio],
)

=== Preços livres e administrados

O IPCA separa *preços livres* (formados no mercado) e *preços administrados* (energia, combustíveis, planos de saúde, transporte público, definidos ou influenciados por contratos e reguladores). A separação importa para a política monetária: os administrados respondem menos ao juro. Com peso de 75% para livres (alta de 4,0%) e 25% para administrados (alta de 6,0%), o IPCA do período é $"0,75" times "4,0" + "0,25" times "6,0" = "4,5"%$. Os *núcleos de inflação* excluem itens voláteis para captar a tendência.

=== Como se compõe o IGP-M

O IGP-M é uma média ponderada de três índices: preços ao produtor (*IPA*, peso de cerca de 60%), ao consumidor (*IPC*, cerca de 30%) e da construção (*INCC*, cerca de 10%); confira a metodologia vigente da FGV. Com IPA de 2%, IPC de 4% e INCC de 5%, o IGP-M é $"0,6" times 2 + "0,3" times 4 + "0,1" times 5 = "2,9"%$. Como o IPA responde a commodities e câmbio, o IGP-M é mais volátil que o IPCA e pode divergir bastante dele, razão pela qual muitos contratos de aluguel passaram a usar o IPCA como indexador.

== Moeda e Crédito: Base Monetária, Multiplicador e Teoria Quantitativa

=== De onde vem a moeda

A *base monetária* é o passivo monetário do banco central: papel-moeda em poder do público e reservas dos bancos no banco central. A maior parte da moeda que circula, porém, é *moeda escritural* (depósitos), criada quando bancos concedem crédito: um empréstimo gera um depósito na conta do tomador. O banco só precisa manter uma fração dos depósitos como reserva, de modo que a oferta de moeda é um *múltiplo* da base: $ M = B times (1 + c) / (c + r) $, em que $c$ é a razão papel-moeda/depósitos (preferência do público por dinheiro vivo) e $r$ a razão de reservas/depósitos (compulsório mais excesso). Com base de R\$ 400 bilhões, $c$ = 10% e $r$ = 25%, o multiplicador é de 1,10/0,35 = *3,14* e os meios de pagamento somam R\$ 1.257 bilhões: depósitos de R\$ 1.143 bilhões, papel-moeda de R\$ 114 bilhões e reservas de R\$ 286 bilhões.

=== A cadeia de depósitos

No caso simples sem vazamento para dinheiro vivo, um depósito de R\$ 100 com reserva de 25% permite emprestar R\$ 75, que viram novo depósito em outro banco, e assim sucessivamente: o total de depósitos gerados tende a $100 / "0,25" = $ R\$ 400. O multiplicador é *menor* na prática, porque parte da moeda vaza para papel-moeda ou fica como excesso de reservas; e é *instável*, porque depende do apetite dos bancos por emprestar e da demanda por crédito. Por isso os bancos centrais modernos controlam a *taxa de juros* (Selic) e deixam a quantidade de moeda se ajustar, em vez de controlar a base diretamente.

=== Agregados monetários e teoria quantitativa

Os *agregados monetários* (M1 a M4, na classificação do Banco Central) agrupam ativos por liquidez, dos mais líquidos (papel-moeda e depósitos à vista) aos menos (títulos e depósitos de prazo); confira as definições vigentes. A *teoria quantitativa da moeda* afirma que $ M V = P Y $, em que $V$ é a velocidade de circulação, $P$ o nível de preços e $Y$ o produto real. Com PIB nominal de R\$ 12.000 bilhões e meios de pagamento de R\$ 1.257 bilhões, a velocidade é de 9,55. Se a moeda crescer 8% e o produto real 2%, com velocidade constante, os preços sobem cerca de 5,9%; se a velocidade cair 3%, a inflação resultante é de 2,7%. A relação é *útil no longo prazo*, mas a velocidade varia (inovações como o Pix e cartões alteram o uso da moeda), de modo que a ligação de curto prazo entre moeda e inflação é *instável*. Os números são ilustrativos.

== Estudo de Caso Resolvido: Lendo uma Decisão do Copom

*Situação.* O IPCA acumulado em 12 meses é de 5,5%, a meta é de 3% (teto da banda de 4,5%), as expectativas do Focus para os próximos 12 meses estão em 4,8% e a Selic está em 15%. O hiato do produto é próximo de zero.

*Passo 1 — Juro real.* O juro real *ex-ante* (usando a expectativa de inflação) é $"1,15" / "1,048" - 1 = "9,73"\%$ ao ano; o *ex-post* (com a inflação realizada) é $"1,15" / "1,055" - 1 = "9,00"\%$. Ambos são muito acima de uma taxa neutra estimada em torno de 4,5% a 5%.

*Passo 2 — Regra de Taylor.* Com $r^* = "4,5"\%$, $pi = "5,5"\%$, meta de 3% e hiato zero: $i = "4,5" + "5,5" + "0,5" times "2,5" = "11,25"\%$. A Selic de 15% está *3,75 pontos acima* da regra: a política é *fortemente restritiva*, justificada se as expectativas estiverem desancoradas ou se o mercado de trabalho estiver aquecido; seria excessiva se a inflação estiver convergindo.

*Passo 3 — Leitura do comunicado.* Sinais a procurar: *(i)* menção a expectativas desancoradas ou a "prêmios de risco"; *(ii)* avaliação da atividade e do mercado de trabalho; *(iii)* *guidance* sobre "manutenção por período prolongado" ou "interrupção" do ciclo. Uma decisão de *manter* com tom *duro* tende a elevar os juros longos; um tom *brando*, a reduzi-los.

*Passo 4 — Efeito nos ativos.* Com juro real de ~9,7%, o *pós-fixado* é atrativo; *prefixados e IPCA+ longos* têm retorno alto se mantidos, mas perda de marcação se os juros subirem; ações de crescimento e FIIs sofrem com o desconto alto; bancos tendem a se beneficiar. Se a expectativa for de cortes, a *duração* longa passa a ser favorecida.

*Conclusão.* Ler o Copom é cruzar três coisas: *nível* dos juros (real e em relação à regra), *tendência* da inflação e das expectativas e *comunicação*. Nenhuma delas isolada decide.

== Resumo e Leituras Recomendadas

#checklist[
  - PIB = C + I + G + (X − M); o PIB real desconta a inflação; o hiato do produto mostra aquecimento ou ociosidade.
  - Meta de inflação (3% ± 1,5 p.p.), Copom (8 reuniões) e canais de transmissão explicam a ação do Banco Central, com defasagem de 6 a 18 meses.
  - Dívida/PIB depende de $i - g$ e do primário; $p^* = b (i - g) / (1 + g)$ estabiliza a dívida.
  - Câmbio responde a juros, risco global, commodities e percepção fiscal; o câmbio real mede a competitividade.
  - Cada cenário favorece e prejudica classes de ativos; leia notícias como cadeias de causa e efeito.
]

*Leituras recomendadas*
- MANKIW, N. Gregory. _Macroeconomia_. LTC.
- BLANCHARD, Olivier. _Macroeconomia_. Pearson.
- LOPES, Francisco; VASCONCELLOS, Marco A. _Manual de Macroeconomia_. Atlas.
- GIAMBIAGI, Fabio et al. _Economia Brasileira Contemporânea_. Elsevier.
- Portais: Banco Central (Relatório de Inflação, Focus, atas do Copom), IBGE, Tesouro Nacional, FGV/IBRE.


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

No equilíbrio, $E_d = (d Q / d P)(P / Q) = -2 times 20 / 60 = -"0,67"$ (demanda *inelástica*). Para um monopolista, a *receita marginal* é positiva só quando a demanda é elástica.

=== Monopólio versus concorrência

Demanda $P = 50 - "0,5" Q$ e custo marginal constante de 10. *Concorrência:* $P = "CMg" = 10$, $Q = 80$, lucro zero. *Monopólio:* receita marginal $"RMg" = 50 - Q$; igualando a $"CMg" = 10$: $Q = 40$ e $P = 30$; lucro $= (30 - 10) times 40 = 800$; *perda de peso morto* $= (1 / 2)(30 - 10)(80 - 40) = 400$.

=== Oligopólio de Cournot

Duas firmas com demanda $P = 100 - Q$ e custo marginal 10: cada uma maximiza seu lucro dado o volume da outra, resultando em $q_1 = q_2 = (100 - 10) / 3 = 30$, $P = 40$ e lucro de $(40 - 10) times 30 = 900$ cada. O monopólio produziria $45$ no total ($P = 55$); a concorrência, $90$ ($P = 10$): o oligopólio fica no meio.

=== Concentração: HHI

$ "HHI" = sum s_i^2 $
Com participações de 30%, 25%, 20%, 15% e 10%: $900 + 625 + 400 + 225 + 100 = 2.250$ (concentração moderada pelo critério usual do Cade, de 1.500 a 2.500; acima de 2.500, alta). Uma fusão de duas empresas de 15% e 10% geraria uma de 25%: HHI sobe de $225 + 100 = 325$ para $625$, um aumento de $2 times 15 times 10 = 300$, o que costuma preocupar autoridades de concorrência.

=== Utilidade esperada, equivalente de certeza e prêmio de risco

Com $U(W) = sqrt(W)$ e uma loteria que paga R\$ 100 ou R\$ 900 com 50% de chance cada: valor esperado $= 500$; utilidade esperada $= "0,5" times 10 + "0,5" times 30 = 20$; equivalente de certeza $= 20^2 = 400$; *prêmio de risco* $= 500 - 400 = 100$. O agente pagaria até R\$ 100 de seguro para eliminar a incerteza.

=== Seleção adversa: o mercado de limões

Carros de qualidade boa valem R\$ 20.000 para o vendedor e R\$ 24.000 para o comprador; os ruins valem R\$ 8.000 e R\$ 10.000. Metade dos carros é boa. O comprador, sem distinguir, paga o valor esperado $"0,5" times 24.000 + "0,5" times 10.000 = 17.000$ (para ele). Os vendedores de carros bons (que exigem R\$ 20.000) *saem do mercado*; só ruins ficam, e o preço cai para ao redor de R\$ 10.000: o mercado se deteriora. Mecanismos como garantias e inspeções restauram a confiança.

== Exemplos Graduados

=== Nível 1 — Equilíbrio e elasticidade

Com $Q_d = 100 - 2 P$ e $Q_s = -20 + 4 P$: $P^* = 20$, $Q^* = 60$. Se a renda aumenta e a demanda passa a $Q_d = 112 - 2 P$: $112 - 2 P = -20 + 4 P$, $P^* = 22$, $Q^* = 68$. A elasticidade-preço em $P = 22$ é $-2 times 22 / 68 = -"0,65"$.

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
10. Demanda $P = 50 - "0,5" Q$ e custo marginal de 10: preço e quantidade do monopólio e da concorrência.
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
2. $E_d = -2 times 20 / 60 = -"0,67"$ (inelástica).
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

O consumidor decide quanto consumir hoje e quanto no futuro. Com renda $y_1$ hoje, $y_2$ amanhã e juro $r$, a *restrição orçamentária intertemporal* é $ c_1 + c_2 / (1 + r) = y_1 + y_2 / (1 + r) = W $, em que $W$ é a riqueza presente. Com utilidade logarítmica e paciência $beta$, o ótimo é $c_1 = W / (1 + beta)$ e $c_2 = beta (1 + r) c_1$ (a *equação de Euler*, $c_2 / c_1 = beta (1 + r)$: consumo cresce se o juro compensa a impaciência). Exemplo: $y_1 = 100$, $y_2 = 110$ e $beta = "0,95"$. Com $r = 10%$, a riqueza é $W = 200$, o consumo ótimo hoje é *102,56* (maior que a renda: o consumidor *toma emprestado* 2,56) e amanhã *107,18*. Com $r = 20%$, $W = "191,67"$, $c_1 = "98,29"$ e *poupa 1,71*; com $r = 5%$, $c_1 = "105,01"$ e toma emprestado 5,01. *Juros mais altos estimulam poupar e desestimulam consumir hoje* (efeito substituição), embora o efeito renda possa atuar em sentido contrário para quem é poupador líquido; no modelo de utilidade logarítmica os dois efeitos se compensam no consumo, e o resultado vem da riqueza. Essa lógica fundamenta a transmissão da política monetária (capítulo 2) e a decisão de financiar ou poupar para uma compra.

=== Externalidades

Uma *externalidade* ocorre quando uma atividade impõe custo ou benefício a terceiros sem compensação: poluição é externalidade negativa; vacinação, positiva. Como o preço de mercado ignora o custo externo, produz-se *demais*. Exemplo: demanda $P = 100 - Q$, custo marginal privado $20 + Q$ e custo externo de 10 por unidade. O equilíbrio privado é $Q = 40$ e $P = 60$. O ótimo social, com custo marginal social de $30 + Q$, é $Q = 35$ e $P = 65$. A perda de eficiência do equilíbrio privado é de $"0,5" times 10 times (40 - 35) = 25$. Um *imposto pigouviano* de 10 por unidade internaliza o custo externo e reproduz o ótimo social. Em finanças, o exemplo clássico é o *risco sistêmico*: cada banco, ao correr riscos, ignora o efeito sobre o sistema, e por isso há capital regulatório adicional para bancos sistêmicos (veja o capítulo 10).

=== Bens públicos e o problema do carona

Um *bem público* é não rival (o uso por um não reduz o do outro) e não excludente (não se exclui quem não paga). Como cada um pode "pegar carona", o mercado fornece menos do que o eficiente. Informação confiável sobre empresas e a estabilidade do sistema de pagamentos têm traços de bem público; por isso existem exigências de divulgação (CVM), auditoria independente e supervisão pelo Banco Central. A resposta pode ser provisão pública, regulação ou mecanismos privados (agências de rating, pagas pelo emissor, o que gera outro conflito de interesses).

== Leilões e Desenho de Mecanismos: Preço Uniforme, Preço Discriminatório e Maldição do Vencedor

=== Dois formatos de leilão de títulos

Em um leilão de títulos, os participantes enviam *lances* (quantidade e preço), que são aceitos do maior preço ao menor até esgotar a oferta. No formato de *preço discriminatório* (ou de preço múltiplo), cada vencedor paga o *seu próprio lance*; no de *preço uniforme*, todos pagam o *preço de corte* (o menor preço aceito). Exemplo: oferta de 100 títulos e lances de 30 a 99,0, 25 a 98,5, 20 a 98,0, 30 a 97,5 e 15 a 97,0. São aceitos 30 a 99,0, 25 a 98,5, 20 a 98,0 e 25 (dos 30) a 97,5, que esgotam os 100. No leilão discriminatório, a arrecadação é de $30 times 99 + 25 times "98,5" + 20 times 98 + 25 times "97,5" = 9.830$; no uniforme, todos pagam 97,5 e a arrecadação é de $100 times "97,5" = 9.750$, *R\$ 80 a menos*, se os lances fossem os mesmos. Na prática, os lances *mudam* conforme o formato: no uniforme, os participantes tendem a dar lances mais próximos do valor verdadeiro (pois não pagam o próprio lance), e a teoria não aponta um formato sempre melhor; a escolha considera concentração de participantes, risco de conluio e transparência.

=== A maldição do vencedor

Quando o valor do objeto é *comum* a todos (um bloco de ações, uma concessão, uma empresa em IPO), mas cada um tem uma estimativa *ruidosa*, quem ganha o leilão tende a ser quem *superestimou* o valor: é a *maldição do vencedor*. Exemplo: valor verdadeiro de 100, cada um dos 5 participantes observa um sinal $100 + e$, com $e$ uniforme em $[-10, 10]$ e lances iguais ao sinal. O vencedor é o de maior sinal, cujo erro esperado é $10 times (5 - 1)/(5 + 1) = +"6,67"$: ele paga, em média, *6,67 acima do valor* verdadeiro. Participantes racionais *reduzem seus lances* (fazem *bid shading*) para compensar, e quanto *mais* participantes e *mais* incerteza, maior o desconto necessário. O mesmo raciocínio explica o *underpricing* de IPOs (ofertas precificadas abaixo do valor para compensar os investidores menos informados, que recebem mais ações justamente nas ofertas ruins) e a dificuldade de lucrar em *fusões e aquisições* de alta disputa.

=== Aplicações em finanças

Mecanismos de leilão aparecem em emissões de títulos públicos, *leilões de abertura e fechamento* da bolsa, *bookbuilding* de IPOs e concessões públicas. O desenho do mecanismo (regras de preço, informação divulgada, penalidades) altera os incentivos e, portanto, o resultado. Os números do exemplo são ilustrativos.

== Teoria do Consumidor e Economias de Escala

=== Restrição orçamentária e utilidade

O consumidor escolhe quantidades de dois bens, $x$ e $y$, para maximizar a utilidade sujeito à *restrição orçamentária* $p_x x + p_y y = I$. Com utilidade Cobb-Douglas $U = x^a y^(1 - a)$, a demanda é *proporcional à renda*: $x = a I / p_x$ e $y = (1 - a) I / p_y$. Com renda de R\$ 4.000, preços $p_x = 20$ e $p_y = 40$ e $a = "0,5"$, o consumidor compra $x = 100$ e $y = 50$, com utilidade de 70,7. Se o preço de $x$ *dobra* para 40, a demanda cai para $x = 50$ (e $y$ continua em 50), e a utilidade a 50. Para voltar à utilidade original com os preços novos, seria preciso uma renda de cerca de *R\$ 5.657*, isto é, *R\$ 1.657 a mais*: é a *variação compensatória* do aumento de preço.

=== Efeito substituição e efeito renda

A queda de 50 unidades em $x$ decorre de dois efeitos (decomposição de *Hicks*, que mantém a utilidade; a de Slutsky mantém o poder de compra). O *efeito substituição* é a queda de consumo se a renda fosse compensada para manter a utilidade: de 100 para cerca de *70,7* (queda de 29,3). O *efeito renda* é a queda adicional de 70,7 para *50* (20,7), causada pela perda do poder de compra. Em *bens normais*, os dois efeitos reduzem o consumo quando o preço sobe. Em finanças, a mesma ideia aparece na reação de investidores e tomadores a mudanças de *juros*: um juro maior encarece o consumo presente (substituição) e muda a riqueza (renda), com sinais que dependem de ser *devedor* ou *credor* líquido.

=== Economias de escala em bancos e corretoras

Muitos negócios financeiros têm *custos fixos altos* (tecnologia, regulação, conformidade) e custo marginal baixo. Com custo fixo de R\$ 100 milhões e custo de R\$ 2 por operação (por exemplo, em milhões de operações), o *custo médio* é $(100 + 2Q)/Q$: R\$ 12,00 com 10 milhões, R\$ 4,00 com 50 milhões, R\$ 3,00 com 100 milhões e R\$ 2,20 com 500 milhões de operações. A *escala* reduz o custo médio e favorece a *concentração* (poucos grandes participantes), e explica a pressão competitiva de bancos digitais com custos fixos baixos. A autoridade de defesa da concorrência e o Banco Central observam os efeitos dessa concentração sobre *preços e acesso*, o que dialoga com o índice HHI visto antes neste capítulo.

== Racionamento de Crédito de Stiglitz-Weiss: por que o Banco Não Sobe o Juro

=== A intuição

Quando o banco não conhece o risco de cada tomador, *subir o juro* pode *piorar* a carteira: os tomadores de *projetos seguros* desistem primeiro (o juro alto corrói seu lucro), enquanto os de *projetos arriscados* continuam, porque, com responsabilidade limitada, só pagam a dívida se o projeto der certo. É a *seleção adversa* aplicada ao crédito. O retorno esperado do banco pode *cair* quando a taxa sobe além de certo ponto, e o banco prefere *racionar* o crédito (recusar parte dos pedidos) a elevar o preço.

=== Um exemplo numérico

Dois tipos de projeto: o *seguro* tem 95% de chance de sucesso e retorno bruto de 1,30 por real investido; o *arriscado* tem 60% de chance e retorno de 1,80. O tomador paga $1 + r$ se o projeto der certo e nada se der errado. O lucro esperado do tomador é $p times max(R - (1 + r), 0)$. O banco recebe $1 + r$ com probabilidade $p$ e recupera 50% do principal (garantia parcial) em caso de fracasso: retorno esperado $p (1 + r) + (1 - p) times "0,5" - 1$. A tabela supõe carteira meio a meio enquanto o tipo seguro tem lucro positivo:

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


= O Sistema Financeiro Nacional

#objetivos(
  [Descrever a estrutura do SFN em três níveis (normativo, supervisor e operadores) e a função de cada instituição.],
  [Distinguir quem edita normas, quem fiscaliza e quem opera, e a quem recorrer em cada situação.],
  [Explicar como funcionam a supervisão prudencial, a resolução de crises bancárias e o FGC.],
  [Entender a infraestrutura de mercado: pagamentos, registro, custódia, compensação e liquidação.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Leis, resoluções e composições de órgãos citadas vêm do meu conhecimento e *não foram conferidas em fontes oficiais nesta sessão*. Estruturas e regras mudam; confirme em bcb.gov.br, cvm.gov.br, susep.gov.br e previc.gov.br.
]

== Contexto e Conceitos

=== O que é e por que existe

O *Sistema Financeiro Nacional (SFN)* é o conjunto de *instituições, normas e infraestruturas* que viabiliza a captação, a aplicação e a circulação de recursos financeiros no país. Ele existe porque o dinheiro de terceiros é um bem delicado: depositantes precisam confiar que poderão resgatar seus recursos, investidores precisam de informação confiável, e a falha de uma instituição relevante pode contaminar toda a economia (*risco sistêmico*). Por isso, o Estado cria regras, fiscaliza e, quando necessário, intervém.

=== Como surgiu

A história do SFN brasileiro acompanha a história econômica do país: o *Banco do Brasil* (1808, recriado em 1853), a *SUMOC* (1945), que atuava como embrião do banco central, e a *reforma de 1964–1965*, com a *Lei 4.595/1964*, que criou o *Conselho Monetário Nacional (CMN)* e o *Banco Central do Brasil (BCB)*. A *Lei 6.385/1976* criou a *CVM* e disciplinou o mercado de valores mobiliários; a *Lei 6.404/1976* modernizou as sociedades anônimas. A *Constituição de 1988* previu a regulação do sistema por lei complementar. A estabilização de 1994 abriu espaço para a consolidação bancária (com o *Proer*, em 1995, para reestruturar bancos em dificuldade), o *Sistema de Pagamentos Brasileiro (SPB)* (2002), a criação do *FGC* (1995), a *Lei Complementar 179/2021* (autonomia do Banco Central), o *Pix* (2020) e o *Open Finance* (2021).

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Órgão normativo], [Define regras gerais e diretrizes (CMN, CNSP, CNPC)],
  [Entidade supervisora], [Fiscaliza e aplica as regras (BCB, CVM, SUSEP, PREVIC)],
  [Operador], [Instituição que atua no mercado (bancos, corretoras, seguradoras)],
  [Instituição financeira], [Quem capta, intermedeia ou aplica recursos de terceiros de forma habitual],
  [Instituição monetária], [Que cria moeda escritural (capta depósitos à vista): bancos comerciais, múltiplos, cooperativas],
  [Supervisão prudencial e de conduta], [Fiscalização da solidez financeira; fiscalização do tratamento ao cliente],
  [Risco sistêmico], [Risco de a falha de uma instituição ou mercado contaminar o conjunto],
  [Autorização de funcionamento], [Permissão prévia para operar como instituição regulada],
  [Intervenção, RAET e liquidação extrajudicial], [Regimes de crise de instituições financeiras],
  [Autorregulação], [Regras e fiscalização criadas pelos próprios participantes (ANBIMA, B3)],
  [Infraestrutura do mercado financeiro], [Sistemas de pagamento, câmaras, depositárias e registradoras],
  [Compensação e liquidação], [Apuração das obrigações e sua quitação financeira e de ativos],
  [Custódia], [Guarda e registro de ativos],
  [Conglomerado financeiro], [Grupo de instituições sob o mesmo controle],
  [Prudencial], [Relativo à solidez: capital, liquidez e gestão de riscos],
)

== Mecânica Detalhada

=== Os três níveis do SFN

#figure(
  {
    let caixa(cor, titulo, sub: none) = block(width: 100%, fill: cor, inset: 7pt, radius: 3pt,
      align(center, text(fill: white)[
        #text(weight: "bold", size: 10.5pt)[#titulo]
        #if sub != none [ \ #text(size: 8pt)[#sub]]
      ]))
    let rotulo(txt) = text(size: 8.5pt, weight: "bold", tracking: 1pt, fill: rgb("#4A5568"), txt)
    let seta = align(center, text(size: 14pt, fill: rgb("#718096"), sym.arrow.b))
    set text(size: 9.5pt, hyphenate: false)
    set par(justify: false)
    grid(
      columns: (1fr, 1fr, 1fr, 1fr),
      column-gutter: 6pt,
      row-gutter: 4pt,
      grid.cell(colspan: 4, align(center, rotulo[ÓRGÃOS NORMATIVOS])),
      grid.cell(colspan: 2, caixa(rgb("#1B365D"), [CMN], sub: [Conselho Monetário Nacional])),
      caixa(rgb("#1B365D"), [CNSP], sub: [Seguros privados]),
      caixa(rgb("#1B365D"), [CNPC], sub: [Previdência fechada]),
      grid.cell(colspan: 2, seta), seta, seta,
      grid.cell(colspan: 4, align(center, rotulo[ENTIDADES SUPERVISORAS])),
      caixa(rgb("#2B6CB0"), [BCB], sub: [Banco Central]),
      caixa(rgb("#2B6CB0"), [CVM], sub: [Valores mobiliários]),
      caixa(rgb("#2B6CB0"), [SUSEP], sub: [Seguros e previdência aberta]),
      caixa(rgb("#2B6CB0"), [PREVIC], sub: [Fundos de pensão]),
      seta, seta, seta, seta,
      grid.cell(colspan: 4, align(center, rotulo[OPERADORES])),
      caixa(rgb("#2F855A"), [Bancos e cooperativas], sub: [Comerciais, múltiplos, de investimento, cooperativas, instituições de pagamento]),
      caixa(rgb("#2F855A"), [Mercado de capitais], sub: [Corretoras, distribuidoras, companhias abertas, fundos]),
      caixa(rgb("#2F855A"), [Seguradoras], sub: [Capitalização e previdência aberta]),
      caixa(rgb("#2F855A"), [Fundos de pensão], sub: [Entidades fechadas]),
      grid.cell(colspan: 4, block(width: 100%, fill: rgb("#EDF2F7"), stroke: (dash: "dashed", paint: luma(150)), inset: 7pt, radius: 3pt,
        align(center, text(size: 9pt)[*Infraestrutura e autorregulação:* B3, Selic, câmaras de compensação, depositárias e registradoras; ANBIMA]))),
    )
  },
  caption: [Estrutura simplificada do SFN: quem normatiza, quem supervisiona e quem opera.],
  supplement: [Figura],
)

=== Órgãos normativos

- *CMN (Conselho Monetário Nacional):* Órgão normativo máximo do sistema financeiro. É composto pelo *Ministro da Fazenda* (presidente), pelo *Ministro do Planejamento e Orçamento* e pelo *presidente do Banco Central*. Define a *meta de inflação*, as diretrizes da política monetária, cambial e de crédito, as regras de capital e de funcionamento das instituições financeiras e os limites do crédito rural, entre outros. Edita *resoluções*.
- *CNSP (Conselho Nacional de Seguros Privados):* Define diretrizes para seguros, resseguros, capitalização e previdência aberta.
- *CNPC (Conselho Nacional de Previdência Complementar):* Regula a previdência complementar fechada.

=== Entidades supervisoras

- *BCB (Banco Central do Brasil):* Autarquia com *autonomia* formal desde a LC 179/2021 (mandatos fixos de quatro anos para o presidente e os diretores, não coincidentes com o do Presidente da República). Funções: executar a política monetária (Selic, operações de mercado aberto), emitir moeda, gerir as reservas internacionais, regular e supervisionar instituições financeiras e de pagamento, regular o câmbio, operar infraestruturas (STR, Pix, Selic, Registrato, Sistema de Informações de Crédito) e atuar na resolução de crises bancárias.
  *Conferência (texto original da LC 179/2021, publicado pela Câmara dos Deputados, nesta sessão):* o art. 1º fixa como objetivo fundamental a *estabilidade de preços* e, sem prejuízo dele, o de zelar pela estabilidade e eficiência do sistema financeiro, suavizar as flutuações da atividade e fomentar o pleno emprego; as *metas* são do CMN e a condução da política monetária é privativa do BCB (art. 2º); a Diretoria Colegiada tem *9 membros*, indicados pelo Presidente da República e aprovados pelo Senado (arts. 3º e 4º); os mandatos são de *4 anos*, o do presidente começando em 1º de janeiro do *terceiro ano* do mandato presidencial, com recondução *uma vez*; e a exoneração só ocorre nas hipóteses do art. 5º (a pedido, enfermidade, condenação, ou desempenho insuficiente comprovado, este com aprovação do Senado).
- *CVM (Comissão de Valores Mobiliários):* Autarquia vinculada ao Ministério da Fazenda, com uma diretoria de cinco membros. Registra emissores e ofertas, regula e fiscaliza fundos de investimento e participantes do mercado de capitais, edita normas (resoluções), instaura processos administrativos sancionadores e promove a educação financeira.
- *SUSEP:* Autoriza e fiscaliza seguradoras, resseguradoras, corretores, sociedades de capitalização e entidades abertas de previdência.
- *PREVIC:* Fiscaliza as entidades fechadas de previdência complementar (fundos de pensão).

=== Operadores

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Instituição], [O que faz], [Observação]),
  [Banco comercial], [Capta depósitos à vista e a prazo e concede crédito de curto e médio prazos], [Cria moeda escritural; FGC protege depósitos],
  [Banco múltiplo], [Reúne duas ou mais carteiras (comercial, investimento, crédito imobiliário etc.)], [A maioria dos grandes bancos],
  [Banco de investimento], [Estrutura ofertas, assessora fusões e aquisições, financia o mercado de capitais], [Não capta depósitos à vista],
  [Banco de desenvolvimento e de fomento], [Financia projetos de longo prazo (por exemplo, BNDES)], [Funding público e fundos setoriais],
  [Caixa Econômica Federal], [Crédito habitacional, FGTS e programas sociais], [Banco público federal],
  [Cooperativas de crédito], [Instituições dos próprios associados, que são donos e usuários], [Regulação específica; fundo garantidor próprio (FGCoop)],
  [CTVM e DTVM], [Corretoras e distribuidoras de títulos e valores mobiliários], [Intermediam ordens e distribuem produtos],
  [SCD e SEP], [Sociedades de crédito direto e de empréstimo entre pessoas, as fintechs de crédito], [Não captam depósitos],
  [Instituições de pagamento], [Contas de pagamento, cartões e adquirência], [Supervisionadas pelo BCB],
  [Administradoras de consórcio], [Formam grupos de poupança para a compra de bens], [Regulação do BCB],
  [Seguradoras e entidades de previdência], [Transferem riscos e administram planos de previdência], [SUSEP e PREVIC],
)

=== Infraestrutura do mercado

- *Selic (Sistema Especial de Liquidação e de Custódia):* Registra e liquida títulos públicos federais.
- *STR e SPB:* O *Sistema de Transferência de Reservas* liquida em tempo real as transferências de grandes valores entre instituições; o SPB agrega esses sistemas e outras câmaras.
- *Pix:* Sistema de pagamentos instantâneos do BCB (24 horas, todos os dias), lançado em novembro de 2020.
- *B3:* Bolsa e balcão organizado; opera câmaras de compensação e liquidação, depositária central e serviços de registro de ativos privados.
- *Câmaras e contraparte central:* Assumem as obrigações entre as partes, reduzindo o risco de contraparte.
- *ANBIMA:* Associação que atua na *autorregulação*, com códigos de conduta, certificação e classificação de fundos.

=== Supervisão prudencial e de conduta

A *supervisão prudencial* verifica capital, liquidez, qualidade dos ativos, governança e gestão de riscos, com base nos padrões de Basileia. A *supervisão de conduta* verifica o tratamento ao cliente: transparência, adequação de produtos (suitability), publicidade e atendimento. O BCB utiliza inspeções, relatórios periódicos, testes de estresse e planos de recuperação e resolução para as instituições sistemicamente relevantes.

=== Resolução de crises bancárias

Quando uma instituição financeira está em dificuldade, a *Lei 6.024/1974* e normas posteriores preveem três regimes, aplicados pelo Banco Central:

#tabela(
  columns: (auto, 1.5fr, 1.3fr),
  header: ([Regime], [Como funciona], [Efeito para o cliente]),
  [Intervenção], [Afasta a administração e nomeia um interventor para tentar recuperar a instituição, por prazo limitado], [Pode haver suspensão temporária de operações],
  [Regime de Administração Especial Temporária (RAET)], [Mantém a instituição em funcionamento sob a direção de um conselho diretor nomeado pelo BC], [Normalmente protege as operações, com regras próprias],
  [Liquidação extrajudicial], [Encerra a atividade; um liquidante vende os ativos e paga os credores segundo a ordem legal], [O FGC paga os créditos garantidos, até o limite],
)

O *FGC* (entidade privada sem fins lucrativos, mantida pelas instituições) garante, até *R\$ 250 mil por CPF ou CNPJ por conglomerado* e *R\$ 1 milhão a cada quatro anos*, depósitos e alguns títulos bancários (ver o capítulo de Renda Fixa). A atuação de crises passadas deixou lições: o *Proer* (1995) e o *Proes* (para bancos estaduais) tentaram evitar corridas bancárias e geraram debates sobre custo fiscal.

*Conferência em fonte oficial (site do FGC, consultado nesta sessão):* confirmados o limite de *R\$ 250.000 por CPF ou CNPJ por instituição ou conglomerado*, o *teto de R\$ 1 milhão em quatro anos* e a lista de produtos garantidos (conta corrente, poupança, CDB, RDB, LCI, LCA, LCD, LH e letras de câmbio) e *não* garantidos (Tesouro Direto, LIG, LF, fundos de renda fixa, debêntures, CRI, CRA, entre outros).

=== Sistema de pagamentos e meios de pagamento

Arranjos de pagamento envolvem *bandeira*, *emissor*, *credenciadora* e *lojista*. As tarifas incluem a *taxa de desconto (MDR)* paga pelo lojista, que remunera credenciador e emissor (*tarifa de intercâmbio*). O BCB regula e supervisiona os arranjos e as instituições de pagamento. O *Open Finance* permite que clientes compartilhem dados e iniciem pagamentos entre instituições com consentimento.

=== Mercado de capitais: quem faz o quê

- *CVM:* Registra emissores e ofertas públicas; edita normas sobre fundos, intermediários, divulgação de informações e governança.
- *B3:* Admite companhias à negociação, define segmentos de listagem (Novo Mercado e outros) e supervisiona a negociação por meio da BSM Supervisão de Mercados.
- *ANBIMA:* Códigos e certificações para instituições e profissionais, classificação de fundos e dados de mercado.
- *Câmara de Arbitragem do Mercado (CAM):* Resolve disputas societárias de companhias do Novo Mercado.

=== Quem autoriza e quem fiscaliza cada atividade

#tabela(
  columns: (1.2fr, 1fr, 1fr),
  header: ([Atividade], [Autorização ou registro], [Fiscalização principal]),
  [Banco, cooperativa, instituição de pagamento], [Banco Central], [Banco Central],
  [Companhia aberta e oferta pública de valores mobiliários], [CVM], [CVM, B3 e BSM],
  [Fundo de investimento], [CVM], [CVM e ANBIMA (autorregulação)],
  [Corretora (CTVM) e distribuidora (DTVM)], [Banco Central e CVM], [Banco Central, CVM e B3],
  [Seguradora e previdência aberta], [SUSEP], [SUSEP],
  [Fundo de pensão], [PREVIC], [PREVIC],
  [Gestor de recursos e analista], [CVM (credenciamento)], [CVM e ANBIMA],
)

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Estrutura do SFN, CMN e BCB], [Lei 4.595/1964],
  [Mercado de valores mobiliários e CVM], [Lei 6.385/1976],
  [Sociedades por ações], [Lei 6.404/1976],
  [Autonomia do Banco Central], [Lei Complementar 179/2021],
  [Intervenção e liquidação extrajudicial], [Lei 6.024/1974 e Decreto-Lei 2.321/1987 (RAET)],
  [Arranjos e instituições de pagamento], [Lei 12.865/2013],
  [Estatuto do FGC], [Resoluções do CMN],
  [Recuperação judicial e falência], [Lei 11.101/2005],
  [Cooperativas de crédito], [Lei Complementar 130/2009],
)

== Matemática do SFN

=== Alavancagem bancária

A alavancagem é $L = "Ativo" / "Patrimônio líquido"$. Um banco com ativo de R\$ 1.000 e PL de R\$ 80 tem $L = "12,5"$. Uma perda de $1 / L = 8\%$ do ativo *elimina todo o PL*. Por isso, o capital regulatório é fundamental: quanto maior a alavancagem, menor a margem para absorver perdas.

=== Índice de Basileia

$ "Basileia" = "PR" / "RWA" $
com PR (Patrimônio de Referência, formado por capital principal, capital complementar e nível II) e RWA (ativos ponderados por risco). Um banco com PR de R\$ 12.000 milhões e RWA de R\$ 90.000 milhões tem índice de $"13,33"\%$, acima do mínimo regulatório de 8% mais adicionais.

=== Multiplicador bancário e spread

Se o banco mantém uma fração $r$ de reservas (voluntárias e compulsórias), cada R\$ 1 depositado gera até $1 / r$ de depósitos totais no sistema. O *spread bancário* é a diferença entre a taxa de empréstimo $i_e$ e a de captação $i_c$: $s = i_e - i_c$. Um exemplo *ilustrativo*: captação a 10% e empréstimo a 20% dão spread de 10 pontos, que remunera *inadimplência* (3,5), *impostos e encargos* (2,0), *custos administrativos* (2,0), *compulsório e outros custos de funding* (1,0) e *margem do banco* (1,5).

=== Concentração bancária (HHI)

O *índice de Herfindahl-Hirschman* mede a concentração de mercado: $"HHI" = sum s_i^2$, com $s_i$ as participações em pontos percentuais. Com cinco bancos de participações 30%, 25%, 20%, 15% e 10%: $"HHI" = 900 + 625 + 400 + 225 + 100 = 2.250$. Pelo critério usual do Cade, 2.250 indica concentração moderada (de 1.500 a 2.500); há critérios mais rígidos, como o das diretrizes dos EUA de 2023, que chamam de altamente concentrado o mercado acima de 1.800.

=== Cobertura do FGC

Para um investidor com saldos $x_k$ em instituições de um mesmo conglomerado, a cobertura é $min(sum x_k, 250.000)$, limitada ainda a R\$ 1.000.000 por pessoa nos últimos quatro anos. Para dois conglomerados distintos, cada um tem seu limite de R\$ 250.000.

== Exemplos Graduados

=== Nível 1 — Quem faz o quê

Você quer saber a quem recorrer em quatro situações: (a) um banco cobra tarifa indevida: *Banco Central* (e Procon); (b) uma gestora de fundos descumpre o regulamento: *CVM*; (c) uma seguradora nega um sinistro devido: *SUSEP* e Justiça; (d) um fundo de pensão está com déficit: *PREVIC*. A meta de inflação é do *CMN*; a Selic é do *Copom* (BCB).

=== Nível 2 — Alavancagem e capital

Banco com ativo de R\$ 1.000, PL de R\$ 80, alavancagem de 12,5 vezes. Uma perda de crédito de 5% do ativo (R\$ 50) reduz o PL a R\$ 30 (queda de 62,5%). O índice de Basileia, com PR de R\$ 12.000 milhões e RWA de R\$ 90.000 milhões, é de 13,33%, mas, se um prejuízo reduzisse o PR em R\$ 4.000 milhões, passaria a 8.000 / 90.000 = 8,89%, bem perto do mínimo.

=== Nível 3 — Cobertura do FGC

Um investidor tem R\$ 150.000 em CDB de um banco do conglomerado X, R\$ 150.000 em LCA de outro banco do mesmo conglomerado X e R\$ 200.000 em CDB do conglomerado Y. Cobertura: conglomerado X: $min(300.000, 250.000) = 250.000$; conglomerado Y: $min(200.000, 250.000) = 200.000$; total de R\$ 450.000 (dentro do teto de R\$ 1 milhão em quatro anos). R\$ 50.000 do conglomerado X ficam sem cobertura.

=== Nível 4 — Comparando regimes de crise

Em uma liquidação extrajudicial, um banco com ativos recuperáveis de R\$ 60 para cada R\$ 100 de depósitos paga primeiro os créditos trabalhistas e garantidos e distribui o saldo; o FGC paga o investidor (até R\$ 250 mil) e *se sub-roga* nos direitos contra a massa liquidanda. Em um RAET, a instituição continua operando sob nova administração: clientes costumam manter a conta, mas há restrições a certas operações. Isso mostra que o FGC *complementa* a supervisão, mas não substitui a análise da solidez da instituição.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Brasil, 1995 — Proer], [Programa de reestruturação do sistema bancário, que envolveu grandes bancos privados em dificuldade], [Estabilidade financeira exige tratar bancos problemáticos; há custo fiscal e risco moral],
  [Brasil, 2004 — Banco Santos], [Intervenção do Banco Central em novembro de 2004, seguida de liquidação extrajudicial e falência em 2005; investidores em CDBs e debêntures subordinadas foram afetados], [Rentabilidade muito acima do mercado deve despertar desconfiança],
  [Brasil, 2010 — Banco PanAmericano], [Fraude contábil revelou rombo bilionário; o FGC emprestou recursos para o controlador, e o banco foi vendido], [Governança, auditoria e fraude contábil podem derrubar um banco],
  [Mundo, 2008 — Lehman Brothers], [A quebra de um grande banco de investimento paralisou o mercado interbancário], [Risco sistêmico exige regras de capital e liquidez mais severas (Basileia III)],
  [Brasil, 2020 e 2021 — Pix e Open Finance], [Novas infraestruturas elevaram a concorrência e reduziram custos de pagamento e de acesso a crédito], [Regulação pode induzir inovação],
  [EUA e Suíça, 2023], [Quebra do Silicon Valley Bank e aquisição do Credit Suisse mostraram riscos de liquidez e de confiança em bancos de médio e grande porte], [Corridas bancárias podem ocorrer em horas na era digital],
  [Brasil, 2021 — Autonomia do BC], [A LC 179/2021 estabeleceu mandatos fixos e objetivos para o Banco Central], [Credibilidade institucional ancora expectativas],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes e datas em fontes primárias antes de citar formalmente.

== Comparativos e Quando Recorrer a Cada Instituição

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Instituição], [Capta], [Concede crédito], [Protegido pelo FGC]),
  [Banco comercial ou múltiplo], [Depósitos, CDB, LCI, LCA], [Sim], [Sim, nos produtos elegíveis],
  [Banco de investimento], [Recursos próprios e de terceiros no mercado], [Sim, para empresas e mercado de capitais], [Conforme o produto],
  [Cooperativa de crédito], [Depósitos dos associados], [Sim, aos associados], [Fundo garantidor próprio (FGCoop)],
  [SCD e SEP], [Capital próprio e de investidores], [Sim, sem captar depósitos], [Não],
  [Instituição de pagamento], [Saldos em conta de pagamento], [Não (em regra)], [Não; saldos são segregados],
  [Corretora], [Não capta], [Intermedia], [Não; custódia protege os ativos],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Situação], [Procure primeiro], [Se não resolver], [Observação]),
  [Reclamação sobre conta ou tarifa bancária], [SAC e ouvidoria do banco], [Banco Central e Procon], [Guarde protocolos],
  [Problema com corretora ou fundo], [Ouvidoria da corretora], [CVM e B3 (MRP em casos previstos)], [Verifique o registro da instituição],
  [Fraude e golpe], [Instituição e polícia], [Banco Central e CVM], [Registre boletim de ocorrência],
  [Plano de previdência], [Ouvidoria da seguradora], [SUSEP ou PREVIC], [Depende de ser aberta ou fechada],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Confundir *órgão normativo* (CMN) com *supervisor* (BCB): o CMN edita regras; o BCB as executa e fiscaliza.
2. Achar que a CVM fiscaliza bancos ou que o BCB fiscaliza ações na bolsa.
3. Pensar que o FGC é um órgão público ou garante qualquer produto.
4. Tratar a ANBIMA como autarquia estatal; é uma associação privada de autorregulação.
5. Assumir que "banco" e "corretora" têm as mesmas proteções.
6. Ignorar o conglomerado e o limite compartilhado do FGC.
7. Confundir a *Selic meta* (Copom) com a *meta de inflação* (CMN).
8. Pensar que os saldos em instituições de pagamento são cobertos pelo FGC.

*Casos-limite*
- *Instituições com mais de uma atividade:* um banco múltiplo pode ser supervisionado pelo BCB (atividade bancária) e pela CVM (distribuição e fundos).
- *Fundo gerido por banco:* é supervisionado como fundo pela CVM, mas o administrador também está sujeito ao BCB.
- *Produtos híbridos:* previdência em fundos e seguros de vida têm regras da SUSEP e da CVM.
- *Fintechs:* uma "conta digital" pode ser uma conta de pagamento (sem FGC) ou uma conta de depósito de um banco (com FGC); verifique o tipo.
- *Criptoativos:* a regulação foi atribuída ao Banco Central para prestadoras de serviços de ativos virtuais; a CVM atua quando o ativo for valor mobiliário.
- *Mudança de regras:* normas do CMN e da CVM são alteradas com frequência.

== Exercícios

*Nível 1 — Básico*
1. Quais são os três órgãos normativos do SFN e o que regula cada um?
2. Qual entidade supervisiona os fundos de investimento?
3. Quem define a meta de inflação e quem define a meta da Selic?
4. A ANBIMA é um órgão público? Justifique.
5. Qual instituição fiscaliza as seguradoras e quem fiscaliza os fundos de pensão?
6. Cite três funções do Banco Central.
7. Qual a cobertura do FGC por CPF e por conglomerado?
8. Qual a diferença entre banco comercial e banco de investimento?

*Nível 2 — Intermediário*
9. Um banco tem ativo de R\$ 1.000 e PL de R\$ 80. Calcule a alavancagem e a perda que zera o PL.
10. PR de R\$ 12.000 milhões e RWA de R\$ 90.000 milhões: qual o índice de Basileia?
11. Calcule o HHI de um mercado com cinco bancos de participações 30%, 25%, 20%, 15% e 10%.
12. Um investidor tem R\$ 150.000 em um banco do conglomerado X, R\$ 150.000 em outro banco do mesmo conglomerado e R\$ 200.000 em outro conglomerado. Qual a cobertura do FGC?
13. Spread: captação a 10% e empréstimo a 20%; liste componentes típicos do spread.
14. Em que situações o BCB aplica intervenção, RAET e liquidação extrajudicial?
15. Quem autoriza o funcionamento de uma corretora (CTVM)?
16. Diferencie supervisão prudencial e de conduta.

*Nível 3 — Avançado*
17. Explique por que o capital regulatório é mais importante em bancos do que em empresas industriais.
18. Mostre que, com reserva $r$, o multiplicador bancário é $1 / r$ somando uma P.G.
19. Discuta os prós e contras de um sistema de garantia de depósitos (risco moral).
20. Uma fintech oferece "conta digital" com rendimento de 105% do CDI. Que perguntas você faria antes de depositar R\$ 200.000?
21. Por que a autonomia do Banco Central pode reduzir o prêmio de risco do país?
22. Compare uma instituição de pagamento e um banco quanto à proteção dos recursos do cliente.

== Gabarito Comentado

*Nível 1*
1. *CMN* (moeda, crédito, instituições financeiras), *CNSP* (seguros privados, capitalização e previdência aberta) e *CNPC* (previdência complementar fechada).
2. A *CVM*.
3. A *meta de inflação* é do CMN; a *meta da Selic*, do Copom (BCB).
4. *Não*: a ANBIMA é uma associação *privada* de autorregulação.
5. Seguradoras: *SUSEP*; fundos de pensão: *PREVIC*.
6. Por exemplo: executar a política monetária, supervisionar bancos, gerir as reservas internacionais, operar o STR e o Pix, emitir moeda.
7. Até *R\$ 250 mil* por CPF/CNPJ e por conglomerado, com teto global de *R\$ 1 milhão* a cada 4 anos.
8. O comercial *capta depósitos à vista* e empresta; o de investimento *estrutura operações do mercado de capitais* e não capta depósitos à vista.

*Nível 2*
9. $L = 1.000 / 80 = "12,5"$; perda de $1 / "12,5" = 8\%$ do ativo (R\$ 80) zera o PL.
10. $12.000 / 90.000 = "13,33"\%$.
11. $900 + 625 + 400 + 225 + 100 = 2.250$.
12. Conglomerado X: $min(300.000, 250.000) = 250.000$; conglomerado Y: R\$ 200.000; total *R\$ 450.000*.
13. Inadimplência, impostos e encargos, custos administrativos, compulsório e custo de funding, e margem do banco.
14. *Intervenção* e *RAET* afastam os administradores e tentam recuperar a instituição (a intervenção suspende os pagamentos; no RAET, a instituição segue operando); a *liquidação extrajudicial* encerra a atividade e paga os credores segundo a ordem legal.
15. O *Banco Central* e a *CVM* (autorização e registro), com a B3 como entidade administradora de mercados e supervisão.
16. *Prudencial:* solidez financeira (capital, liquidez, riscos). *Conduta:* tratamento ao cliente (transparência, adequação, publicidade).

*Nível 3*
17. Bancos são muito mais alavancados (10 a 15 vezes) e financiados por depósitos à vista, que podem ser sacados de uma vez; pequenas perdas consomem o PL, e falhas contaminam o sistema.
18. Cada R\$ 1 gera R\$ $(1 - r)$ de empréstimo, que volta como depósito, e assim por diante: $1 + (1 - r) + (1 - r)^2 + dots.c = 1 / (1 - (1 - r)) = 1 / r$.
19. *Prós:* evita corridas bancárias e protege pequenos poupadores. *Contras:* risco moral (depositantes e bancos assumem mais risco); por isso há limites, supervisão e contribuições proporcionais ao risco.
20. Pergunte: é *banco* ou *instituição de pagamento*? Os recursos são *cobertos pelo FGC*? Qual a *autorização* do BCB? Quem é o emissor do produto e qual o risco de crédito? Qual o *histórico* e a solidez (índice de Basileia)? O valor excede o limite do FGC?
21. Mandatos fixos e independência reduzem a interferência política, tornando a meta de inflação mais crível e ancorando as expectativas; isso tende a reduzir o prêmio de risco e o custo de capital.
22. No banco, os depósitos são passivos do banco e, nos produtos elegíveis, protegidos pelo FGC até o limite. Na instituição de pagamento, os saldos devem ser mantidos em contas segregadas (por exemplo, em títulos públicos ou no Banco Central), mas *não há FGC*; o risco recai sobre a segregação correta dos recursos.


== Concentração Bancária e Fusões: Calculando o HHI

=== O índice

O *índice de Herfindahl-Hirschman (HHI)* soma o quadrado das participações de mercado (em %): $ "HHI" = sum s_i^2 $, de 0 (concorrência perfeita) a 10.000 (monopólio). Considere um mercado regional de crédito com cinco bancos de participações 30%, 25%, 20%, 15%, 10%. O HHI é de $30^2 + 25^2 + 20^2 + 15^2 + 10^2 = 2.250$. Se os dois menores bancos (15% e 10%) se *fundem*, a nova participação é de 25%, e o HHI passa a $2.550$: um aumento de *300 pontos*, igual a $2 times 15 times 10 = 300$ (o dobro do produto das participações dos que se fundem).

=== Como as autoridades usam

As autoridades de defesa da concorrência (no Brasil, o CADE, com participação do Banco Central na análise de fusões bancárias) usam o *nível* do HHI e o *aumento* causado pela fusão como *triagem*: fusões que elevam muito um índice já alto *merecem análise detalhada*, com atenção a barreiras à entrada, *poder de preço* (spreads, tarifas), *eficiências* e *potencial de entrada* de fintechs e cooperativas. O mercado relevante (produto e geografia) é decisivo: um banco pequeno no país pode ser dominante em uma cidade ou em um produto (crédito consignado, por exemplo). Os limites de referência usados pelas autoridades e os critérios de notificação devem ser conferidos na regulamentação vigente. Os números são ilustrativos.

== Compulsório e Spread: o Efeito de Segurar Parte do Depósito

=== A conta de um depósito de R\$ 1.000

Um banco capta R\$ 1.000 em depósitos a um custo de 10% ao ano e empresta a 22% ao ano. Se parte do depósito precisa ser mantida como *compulsório* (reserva obrigatória no Banco Central, aqui sem remuneração para simplificar), apenas o restante pode ser emprestado. O resultado financeiro por R\$ 1.000 de depósito é:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Compulsório], [Valor emprestado], [Resultado financeiro anual], [Margem sobre o depósito]),
  [0%], [R\$ 1.000], [R\$ 120], [12,0%],
  [10%], [R\$ 900], [R\$ 98], [9,8%],
  [20%], [R\$ 800], [R\$ 76], [7,6%],
  [30%], [R\$ 700], [R\$ 54], [5,4%],
)

=== O que a tabela mostra

Quanto *maior* o compulsório, *menor* a parcela do depósito que rende juros, e a margem cai: com compulsório de 20%, o resultado é de R\$ 76, contra R\$ 120 sem compulsório. Para manter o resultado do caso sem compulsório, o banco teria de cobrar 27,50% nos empréstimos (em vez de 22%) com compulsório de 20%, ou 31,43% com 30%. Esse *efeito cunha* é uma das razões pelas quais o compulsório *encarece o crédito*, e por isso a sua *remuneração* (parcial ou total) e as *alíquotas* variam como instrumento de política monetária e prudencial. Os números são ilustrativos; as regras de compulsório devem ser conferidas na regulamentação do Banco Central.

== Estudo de Caso Resolvido: Organizando Aplicações em Torno do FGC

*Situação.* Uma investidora tem R\$ 500.000 em produtos bancários: R\$ 180.000 em CDB e R\$ 120.000 em LCI no *Banco A* (conglomerado X), e R\$ 200.000 em CDB no *Banco B* (conglomerado Y).

*Passo 1 — Cobertura atual.* Conglomerado X: $min(300.000, 250.000) = 250.000$; conglomerado Y: $min(200.000, 250.000) = 200.000$; total coberto de R\$ 450.000 (dentro do teto de R\$ 1 milhão em 4 anos). *Descoberto:* R\$ 50.000 no conglomerado X.

*Passo 2 — Reorganização.* Resgatar R\$ 50.000 do Banco A e aplicar em um *terceiro conglomerado* (Z) deixa X com R\$ 250.000, Y com R\$ 200.000 e Z com R\$ 50.000: todo o patrimônio (R\$ 500.000) fica coberto. Cuidados: o *resgate do CDB antes do vencimento* pode trazer perda ou não ser permitido (verifique carência), e *LCI* tem prazo mínimo.

*Passo 3 — Risco além do FGC.* A cobertura protege contra a *liquidação do banco*, não contra a *oscilação de preço* nem contra produtos *não elegíveis* (debêntures, fundos, COE, LF). Também há o *tempo de pagamento* (o FGC leva alguns dias ou semanas) e o limite de R\$ 1 milhão por pessoa em 4 anos, somando todas as instituições.

*Passo 4 — Análise de solidez.* Avalie *índice de Basileia*, *inadimplência*, *liquidez* e *concentração do funding*; evite taxas muito acima do mercado (por exemplo, CDB de 140% do CDI de banco pequeno), que podem refletir risco elevado. O FGC é um *seguro*, não um sinal de qualidade.

*Conclusão.* Diversificar por *conglomerado* (não por banco) e manter o total por conglomerado ≤ R\$ 250.000 maximiza a cobertura; o resto exige análise de crédito.

== Resumo e Leituras Recomendadas

#checklist[
  - O SFN tem três níveis: órgãos normativos (CMN, CNSP, CNPC), supervisores (BCB, CVM, SUSEP, PREVIC) e operadores; ANBIMA e B3 completam com a autorregulação e a infraestrutura.
  - Quem edita norma não é quem fiscaliza: o CMN define a meta de inflação; o BCB executa a política monetária e supervisiona bancos; a CVM cuida do mercado de capitais.
  - Basileia (PR ÷ RWA) e alavancagem mostram a solidez de um banco; HHI mede concentração.
  - Intervenção, RAET e liquidação extrajudicial são os regimes de crise; o FGC cobre produtos bancários elegíveis até R\$ 250 mil por conglomerado.
  - Verifique sempre o *tipo* de instituição e a *autorização* antes de investir ou depositar.
]

*Leituras recomendadas*
- ASSAF NETO, Alexandre. _Mercado Financeiro_. Atlas.
- FORTUNA, Eduardo. _Mercado Financeiro: Produtos e Serviços_. Qualitymark.
- MISHKIN, Frederic. _Moedas, Bancos e Mercados Financeiros_. LTC.
- Banco Central do Brasil: _Relatório de Estabilidade Financeira_ e _Relatório de Economia Bancária_.
- Portais: BCB, CVM, SUSEP, PREVIC, B3, ANBIMA e FGC.


#heading(level: 1, numbering: none)[Parte II — Produtos e Mercados] <parte>

= Renda Fixa

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Capítulo completo.* Segue o molde: contexto e conceitos; mecânica detalhada; matemática; exemplos graduados; casos reais; comparativos; erros comuns e casos-limite; exercícios com gabarito; resumo e leituras. As leis e normas citadas vêm do meu conhecimento e *não foram conferidas em fontes oficiais nesta sessão*; confirme a redação e as alterações vigentes antes de usá-las em decisões ou provas.
]

== Contexto e Conceitos

=== O que é e para que existe

*Renda fixa* é o conjunto de instrumentos em que o investidor *empresta dinheiro* a um emissor (governo, banco ou empresa) em troca de uma remuneração cuja *regra de cálculo é conhecida na contratação*. Note a precisão do termo: o que é "fixo" é a *regra*, não necessariamente o valor final. Um título pós-fixado, por exemplo, tem regra conhecida (100% do CDI) mas valor final desconhecido.

Do ponto de vista do emissor, a renda fixa é uma fonte de *financiamento*: o governo cobre seu déficit, os bancos captam para emprestar, e as empresas financiam projetos sem diluir os sócios. Do ponto de vista do investidor, é a classe que oferece *previsibilidade*, *prioridade de recebimento* (credores são pagos antes dos acionistas) e *diversificação* em relação à renda variável.

=== Como surgiu

A dívida negociável é antiga: cidades-estado italianas, como Veneza, emitiam empréstimos públicos negociáveis já na Idade Média. Em 1752, a Inglaterra consolidou suas dívidas em títulos perpétuos (os _consols_), que influenciaram os mercados modernos de dívida pública. No Brasil, marcos importantes incluem a criação da *ORTN* (1964), que introduziu a *correção monetária* em títulos públicos; a Lei das S.A. (*Lei 6.404/1976*), que disciplina as *debêntures*; a criação do *Tesouro Direto* (2002), que levou os títulos públicos ao varejo; e as leis de 2004 que deram isenção de IR à pessoa física em títulos como *LCI*, *LCA*, *CRI* e *CRA* e a nova tabela regressiva de tributação.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Emissor], [Quem toma o dinheiro e promete pagar (Tesouro Nacional, banco, empresa)],
  [Valor de face / nominal], [Valor que será pago no vencimento, base para cupons e remuneração],
  [Principal], [Valor emprestado originalmente],
  [PU (preço unitário)], [Preço por título na data da negociação],
  [Cupom], [Pagamento periódico de juros durante a vida do título],
  [Zero cupom], [Título sem pagamentos intermediários; paga tudo no vencimento],
  [Vencimento e prazo], [Data final do título e tempo até ela],
  [Carência], [Período em que o resgate antecipado não é permitido],
  [Indexador], [Variável usada para calcular a remuneração (CDI, Selic, IPCA)],
  [Spread / sobretaxa], [Taxa adicional acima do indexador (por exemplo, CDI + 2% a.a.)],
  [Taxa pré, pós e híbrida], [Fixa, atrelada a indexador ou fixa mais indexador],
  [% do CDI], [Fração do CDI que o título paga (110% do CDI)],
  [Ágio e deságio], [Preço acima ou abaixo do valor de referência],
  [Ao par], [Preço igual ao valor de face (yield igual ao cupom)],
  [Yield / YTM], [Taxa interna de retorno do título mantido até o vencimento],
  [Marcação na curva], [Atualização pela taxa contratada, independente do mercado],
  [Marcação a mercado], [Atualização pelo preço que o mercado pagaria hoje],
  [Duration], [Prazo médio ponderado dos fluxos; mede sensibilidade a juros],
  [Custódia], [Guarda e registro do título (Selic, para títulos públicos; B3, para os privados)],
  [Mercado primário e secundário], [Primário: o emissor capta; secundário: investidores negociam entre si],
  [Rating], [Nota de risco de crédito atribuída por agências],
  [Liquidez], [Facilidade de converter em dinheiro sem perda relevante],
)

=== Mapa dos instrumentos

#figure(
  {
    let col(cor, titulo, itens) = block(width: 100%, stroke: 0.8pt + cor, radius: 4pt, inset: 0pt, clip: true)[
      #block(width: 100%, fill: cor, inset: 6pt, align(center, text(fill: white, weight: "bold", size: 10pt, titulo)))
      #block(inset: 7pt, width: 100%)[
        #set par(justify: false, leading: 0.5em)
        #set text(size: 8.8pt)
        #for it in itens [ • #it \ ]
      ]
    ]
    grid(
      columns: (1fr, 1fr, 1fr),
      column-gutter: 8pt,
      col(rgb("#1B365D"), [Emissor público], ([Tesouro Selic (LFT)], [Tesouro Prefixado (LTN)], [Tesouro Prefixado com juros (NTN-F)], [Tesouro IPCA+ (NTN-B Principal)], [Tesouro IPCA+ com juros (NTN-B)], [Tesouro RendA+ e Educa+])),
      col(rgb("#2B6CB0"), [Emissor bancário], ([CDB e RDB], [LC (letra de câmbio)], [LCI e LCA], [LIG (letra imobiliária garantida)], [LF (letra financeira)], [Poupança], [DPGE])),
      col(rgb("#2F855A"), [Emissor corporativo], ([Debêntures], [Debêntures incentivadas], [Notas comerciais], [CRI e CRA], [CPR e CDCA], [FIDC (via fundos)])),
    )
  },
  caption: [Principais instrumentos de renda fixa segundo o tipo de emissor.],
  supplement: [Figura],
)

== Mecânica Detalhada

=== O ciclo de vida de um título

1. *Emissão e registro:* O emissor define as condições (prazo, taxa, indexador, garantias) e o título é *registrado* em um sistema autorizado. Títulos públicos são registrados e custodiados no *Selic*, sistema do Banco Central; os privados são registrados na *B3*.
2. *Distribuição (mercado primário):* O Tesouro vende por *leilões* a instituições e, no varejo, pelo *Tesouro Direto*. Bancos oferecem CDBs e letras diretamente ou por plataformas; debêntures e CRIs são distribuídos por ofertas públicas ou restritas.
3. *Custódia:* O investidor mantém o título em sua conta de custódia (corretora, banco ou, para o Tesouro, nas contas da B3).
4. *Negociação (mercado secundário):* Títulos públicos podem ser vendidos a qualquer momento ao preço de mercado do dia (no Tesouro Direto, o dinheiro sai no mesmo dia útil para pedidos feitos até as 13h e no dia útil seguinte para os demais). Títulos bancários têm regras de *resgate* estabelecidas pelo emissor (liquidez diária, no vencimento ou com carência). Debêntures e outros papéis negociam no balcão e podem ter pouca liquidez.
5. *Pagamentos:* Cupons, quando existem, são pagos em datas predefinidas; no vencimento, paga-se o principal e a remuneração acumulada.
6. *Tributação:* O IR é retido na fonte pela instituição, sobre o *rendimento*; o IOF incide sobre resgates em até 30 dias.

=== Como cada forma de remuneração é calculada

- *Prefixado:* A taxa é expressa ao ano (base 252 dias úteis). O preço de um título zero cupom é o valor presente do valor de face: $"PU" = "VN" / (1 + i)^("du" / 252)$.
- *Pós-fixado em CDI:* O rendimento de cada dia útil é a *taxa diária do CDI* aplicada ao percentual contratado. O fator acumulado é o *produto* dos fatores diários (ver a seção de Matemática).
- *Pós-fixado em Selic (Tesouro Selic):* O valor nominal é atualizado diariamente pela *Selic over*. O preço pode oscilar levemente porque a compra e a venda ocorrem com *pequenos ágios ou deságios* (cotação próxima de 100% do valor atualizado).
- *Híbrido (IPCA + taxa):* O valor nominal é *atualizado pelo IPCA* (no Tesouro, o VNA, Valor Nominal Atualizado) e sobre ele incide a taxa real fixa. O ganho nominal combina inflação e juro real: $(1 + "IPCA") times (1 + "taxa real") - 1$.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Instrumento ou tema], [Norma de origem (a conferir)]),
  [Debêntures], [Lei 6.404/1976 (Lei das S.A.); ofertas pela regulamentação da CVM],
  [Debêntures incentivadas (infraestrutura)], [Lei 12.431/2011 e alterações posteriores],
  [LCI e LIG], [Lei 10.931/2004 e Lei 13.097/2015, respectivamente],
  [LCA, CDCA, CRA, CPR financeira], [Lei 11.076/2004 e Lei 8.929/1994 (CPR)],
  [CRI], [Lei 9.514/1997 (SFI) e alterações],
  [LF (letra financeira)], [Lei 12.249/2010 e regras do CMN],
  [Tributação (tabela regressiva e isenções PF)], [Lei 11.033/2004],
  [IOF sobre resgates], [Decreto 6.306/2007],
  [FGC], [Estatuto e regulamento aprovados pelo CMN (Resolução CMN 4.222/2013)],
  [Poupança], [Lei 12.703/2012 (regra de remuneração vigente)],
  [Tesouro Direto], [Normas do Tesouro Nacional, Banco Central e B3],
)

=== Tributação em detalhe

*Imposto de Renda (tabela regressiva):* incide sobre o *rendimento* (não sobre o principal) e depende do *tempo da aplicação em dias corridos*:

#tabela(
  columns: (1fr, auto),
  header: ([Prazo da aplicação], [Alíquota de IR]),
  [Até 180 dias], [22,5%],
  [De 181 a 360 dias], [20,0%],
  [De 361 a 720 dias], [17,5%],
  [Acima de 720 dias], [15,0%],
)

#figure(
  graf-barras(
    barras: (
      ([Até 180 dias], 0, 22.5, rgb("#2C5282"), [22,5%]),
      ([181 a 360], 0, 20, rgb("#2B6CB0"), [20,0%]),
      ([361 a 720], 0, 17.5, rgb("#4299E1"), [17,5%]),
      ([Acima de 720], 0, 15, rgb("#63B3ED"), [15,0%]),
    ),
    ymin: 0, ymax: 25,
    yticks: range(0, 26, step: 5).map(v => (v, str(v) + "%")),
    ylabel: [Alíquota de IR],
    lsize: 8.5pt,
  ),
  caption: [Alíquota de IR sobre o rendimento da renda fixa, por prazo da aplicação.],
  supplement: [Figura],
)

*IOF:* incide sobre o rendimento em resgates *dentro de 30 dias*, com alíquota regressiva que cai de 96% (1º dia) até 0% (30º dia). Ele é cobrado *antes* do IR, e o IR incide sobre o rendimento já líquido do IOF.

#tabela(
  columns: (auto, auto, auto, auto, auto, auto),
  header: ([Dia], [IOF], [Dia], [IOF], [Dia], [IOF]),
  [1], [96%], [11], [63%], [21], [30%],
  [2], [93%], [12], [60%], [22], [26%],
  [3], [90%], [13], [56%], [23], [23%],
  [4], [86%], [14], [53%], [24], [20%],
  [5], [83%], [15], [50%], [25], [16%],
  [6], [80%], [16], [46%], [26], [13%],
  [7], [76%], [17], [43%], [27], [10%],
  [8], [73%], [18], [40%], [28], [6%],
  [9], [70%], [19], [36%], [29], [3%],
  [10], [66%], [20], [33%], [30], [0%],
)

*Conferência em fontes oficiais (nesta sessão):* a *tabela regressiva de IR* (22,5%, 20%, 17,5% e 15%) foi confirmada na página "Tributação de 2026" da Receita Federal. Na *tabela do IOF*, os dias 1 a 16 (96%, 93%, 90%, 86%, 83%, 80%, 76%, 73%, 70%, 66%, 63%, 60%, 56%, 53%, 50% e 46%) e os dias 21 (30%) e 26 (13%) foram conferidos no Decreto 6.306/2007 e em fonte bancária; sem IOF a partir do 30º dia. A *tabela completa dos 30 dias* foi conferida no Anexo do Decreto 6.306/2007 (texto consolidado publicado pela Câmara dos Deputados) e coincide com a tabela acima; o art. 32 fixa a alíquota de 1% ao dia sobre o valor do resgate, limitada ao rendimento. *Conferido no texto consolidado da Lei 11.033/2004 (Câmara dos Deputados):* o art. 1º traz a tabela regressiva (22,5% até 180 dias, 20% de 181 a 360, 17,5% de 361 a 720 e 15% acima de 720); e o art. 3º isenta, para pessoa física, a remuneração de *letras hipotecárias, CRI e LCI*, de *CDA, WA, CDCA, LCA e CRA* e da *CPR* com liquidação financeira negociada no mercado, além dos *rendimentos de FII e Fiagro* nas condições da lei e dos ganhos em ações e ouro até R\$ 20.000 de vendas mensais (cada um separadamente). As *debêntures incentivadas* foram conferidas no texto consolidado da *Lei 12.431/2011* (Câmara dos Deputados): pelo art. 2º, rendimentos de debêntures emitidas por sociedade de propósito específico ou por concessionária e afins, para projetos prioritários de infraestrutura ou de pesquisa, desenvolvimento e inovação, têm IR exclusivamente na fonte à alíquota de *0% para pessoa física* e *15% para pessoa jurídica* (lucro real, presumido ou arbitrado, isenta ou Simples), aplicando-se aos ativos emitidos entre a regulamentação e *31/12/2030* e que atendam aos requisitos do art. 1º (remuneração prefixada ou vinculada a índice de preço ou à TR, prazo médio ponderado superior a 4 anos, vedação de recompra nos dois primeiros anos, entre outros). A isenção da *poupança* está em outra lei, não lida. Para *cotas de fundos*, o IOF segue regra própria (0,5% ao dia sobre o valor do resgate durante a carência para crédito dos rendimentos).

*Isenções para pessoa física:* LCI, LCA, CRI, CRA, debêntures incentivadas, poupança e outros instrumentos específicos. *Mudança em 2027:* pela *Lei 15.588/2026* (arts. 36, 38 e 40), os rendimentos de pessoas físicas em LCI, LCA, CRI, CRA e LIG passam a sofrer retenção de *5%* na fonte. A regra não alcança títulos *emitidos e integralizados até 31/12/2026*, que seguem isentos mesmo se vendidos depois no mercado secundário, e a lei não menciona as debêntures incentivadas. O texto não diz se, para a pessoa física, a retenção é definitiva; as contas deste livro supõem que seja. Neste livro, "LCI isenta" ou "LCA isenta" quer dizer título emitido até 2026. (Lei lida na página do Planalto em dezembro de 2026.) Para *pessoa jurídica*, as regras são diferentes (por exemplo, não há isenção nesses papéis).

*Custos de custódia:* no Tesouro Direto há *taxa de custódia da B3* (0,20% ao ano sobre o valor, com regras de isenção que mudam) e eventuais taxas da corretora; confira as vigentes. Conferido na página oficial de tarifas da B3 (nesta sessão): a taxa de custódia é de *0,20% ao ano*, calculada sobre o valor dos títulos, provisionada diariamente a partir de D+1 e deduzida na venda antecipada, no vencimento e a cada pagamento de cupom; para o *Tesouro Selic*, não há cobrança sobre valores de até R\$ 10.000 por CPF (só sobre o excedente). O *Tesouro Educa+* e o *Tesouro Renda+* têm taxa diferenciada: 0% se mantidos até o vencimento e, no resgate ou recebimento de renda, 0% até 4 e 6 salários mínimos, respectivamente, e 0,10% sobre o excedente. As regras podem mudar; confira a página de tarifas.

=== O FGC em detalhe

O *Fundo Garantidor de Créditos* é uma entidade privada, sem fins lucrativos, mantida pelas instituições financeiras associadas. Ele garante, até um limite, o pagamento ao investidor se a instituição for *liquidada ou sofrer intervenção*.
- *Produtos cobertos (em geral):* depósitos à vista, poupança, depósitos a prazo (CDB, RDB), letras de câmbio, LCI e LCA e outros produtos previstos no estatuto.
- *Produtos não cobertos:* títulos públicos (têm outro risco), debêntures, CRI, CRA, LF, fundos de investimento, previdência e COE.
- *Limite:* até *R\$ 250 mil por CPF ou CNPJ e por conglomerado financeiro*, e um *teto global de R\$ 1 milhão* por pessoa a cada 4 anos, somando todas as instituições.
- *Conferência em fonte oficial (site do FGC: páginas "Sobre a garantia" e "Perguntas frequentes", consultadas nesta sessão):* *confirmados* o limite de *R\$ 250 mil por CPF ou CNPJ, por instituição ou conglomerado financeiro*, o *teto de R\$ 1 milhão em um período de quatro anos* (válido para aplicações a partir de 22/12/2017) e a lista de produtos *garantidos* (conta corrente e poupança, CDB, RDB, LCI, LCA, LCD, LH, *letras de câmbio*, além de operações compromissadas com títulos emitidos por empresa ligada após 8/3/2012) e *não garantidos* (Tesouro Direto e títulos públicos, títulos de capitalização, *LIG*, *LI*, *LF*, fundos de renda fixa, depósitos no exterior e judiciais, *debêntures*, *CRI* e *CRA*).
- *Conglomerado:* bancos do mesmo grupo compartilham *um único limite* de R\$ 250 mil.
- *Atenção:* a cobertura inclui principal e rendimentos até o limite; valores acima ficam sujeitos ao rateio da massa liquidanda.

=== Liquidez e resgate

- *Tesouro Direto:* Venda ao preço de mercado, com liquidação no mesmo dia útil (D+0) para pedidos feitos até as 13h e em D+1 para os demais ou em dias de forte volatilidade.
- *Tesouro Reserva:* Título lançado em maio de 2026, que rende 100% da Selic, sem marcação a mercado, com aplicação e resgate por Pix a qualquer hora e a partir de R\$ 1. Começou no Banco do Brasil; confira no site do Tesouro Direto os limites, as taxas e as instituições que já o oferecem.
- *CDB e RDB:* Podem ter *liquidez diária* (geralmente com remuneração menor), ser resgatáveis apenas no vencimento ou ter carência. Verifique se o resgate antecipado é possível e a que taxa.
- *LCI, LCA, LF e debêntures:* Costumam ter vencimentos mínimos e liquidez limitada no secundário; alguns emissores recompram com deságio.
- *Prazos mínimos regulatórios* de vencimento e de carência para alguns títulos bancários já foram alterados pelo CMN; confirme as regras vigentes.

== Matemática da Renda Fixa

Esta seção deduz as fórmulas usadas no capítulo, partindo da capitalização composta.

=== Capitalização, taxas equivalentes e base 252

*Dedução do valor futuro.* Aplicar um capital $"VP"$ a uma taxa $i$ por período significa receber, ao fim do primeiro período, $"VP"(1 + i)$. Reaplicando esse montante, ao fim do segundo período temos $"VP"(1 + i)^2$, e assim, após $n$ períodos, $"VF" = "VP"(1 + i)^n$. O valor presente é obtido isolando $"VP"$: $"VP" = "VF" / (1 + i)^n$.

*Taxas equivalentes.* Duas taxas são equivalentes quando levam o mesmo capital ao mesmo montante no mesmo prazo. Se $i_a$ é uma taxa anual e $i_m$ uma taxa mensal, equivalência exige $(1 + i_a) = (1 + i_m)^(12)$. Portanto $i_m = (1 + i_a)^(1 / 12) - 1$. O mesmo raciocínio vale para qualquer período.

*Base 252.* No Brasil, taxas de CDI, DI futuro e prefixados são expressas ao ano com *252 dias úteis*. A taxa de um dia útil é $i_("dia") = (1 + i_a)^(1 / 252) - 1$, e o fator para $"du"$ dias úteis é $(1 + i_a)^("du" / 252)$.

=== Prefixado: preço de um zero cupom

Um zero cupom paga $"VN"$ no vencimento. Para obter uma taxa $i$, o preço tem de ser o valor que, capitalizado por $"du" / 252$ anos, resulte em $"VN"$:
$ "PU" times (1 + i)^("du" / 252) = "VN" arrow.r.double "PU" = "VN" / (1 + i)^("du" / 252) $
Se a taxa de mercado sobe, o denominador cresce e o preço cai.

=== Pós-fixado em CDI: por que "105% do CDI" não é 105 × CDI

O CDI é divulgado como taxa anual (base 252). Para o dia $k$, a taxa diária é $"TDI"_k = (1 + "CDI"_k)^(1 / 252) - 1$. Um título que paga $p$ do CDI rende, no dia $k$, o fator $1 + p times "TDI"_k$. O fator acumulado em $"du"$ dias úteis é o produto:
$ "Fator" = product_(k=1)^("du") (1 + p times "TDI"_k) $
Com CDI constante em $c$ ao ano, $"TDI" = (1 + c)^(1 / 252) - 1$ e $"Fator" = (1 + p times "TDI")^("du")$. O ponto central é que o percentual $p$ multiplica a *taxa diária*, e não a taxa anual; como a capitalização é exponencial, o resultado anual *não* é $p times c$. Com $c = "13,65"\%$ e 252 dias úteis:
- $p = 100\%$: $"13,65"\%$ (por construção).
- $p = 105\%$: $(1 + "1,05" times "TDI")^(252) - 1 approx "14,38"\%$, enquanto $"1,05" times "13,65"\% = "14,33"\%$.
- $p = 110\%$: $approx "15,11"\%$, contra $"15,02"\%$ da multiplicação direta.
A diferença cresce com a distância entre $p$ e 100% e com o nível do CDI. Acima de 100%, a multiplicação simples *subestima* o rendimento; abaixo de 100%, ela o *superestima* (92% do CDI rendem 12,49%, e não 12,56%).

=== Taxa real (Fisher)

O capital $"VP"$ rendendo a taxa nominal $n$ resulta em $"VP"(1 + n)$. Se os preços sobem $pi$, o mesmo valor em *poder de compra* é $"VP"(1 + n) / (1 + pi)$. A taxa real $r$ é a que satisfaz $(1 + r) = (1 + n) / (1 + pi)$, isto é, $r = (1 + n) / (1 + pi) - 1$. Em um título híbrido IPCA + $r$, a taxa nominal é a composição inversa: $(1 + n) = (1 + "IPCA")(1 + r)$.

=== Tributação: taxa líquida e taxa equivalente isenta

O IR incide sobre o *rendimento*: se o fator bruto no período é $F$, o fator líquido é $F_L = 1 + (F - 1)(1 - t)$, com $t$ a alíquota. Para comparar um CDB que paga $p_("CDB")$ do CDI com um título isento que paga $p_("iso")$, observe que, para mesmo prazo e CDI, os rendimentos *líquidos aproximadamente se igualam* quando $p_("CDB") times (1 - t) = p_("iso")$. Essa é a *equivalência isenta*. É uma aproximação, boa em prazos curtos. *Em prazos longos, ela favorece demais o título isento*: o imposto do CDB só é cobrado no resgate, e até lá o valor inteiro continua rendendo. A conta exata compara os fatores líquidos, $1 + [(1 + p times "TDI")^("du") - 1](1 - t)$. Com CDI de 13,65%, um CDB de 105% do CDI por 800 dias (552 dias úteis, IR de 15%) empata com um isento de *91,1%*, e não de 89,25%. Quando as taxas estiverem próximas, faça a conta exata. Exemplo da regra curta: com $t = "17,5"\%$, um CDB a 110% do CDI equivale a $110\% times "0,825" = "90,75"\%$ do CDI isento.

=== Título com cupom: preço, duration e convexidade

O preço é o valor presente dos fluxos: $P = sum_(t=1)^n "CF"_t / (1 + y)^t$. Derivando em relação a $y$:
$ (d P) / (d y) = - sum_(t=1)^n t times "CF"_t / (1 + y)^(t + 1) $
Dividindo por $P$ e identificando a *duration de Macaulay* $D = (sum t times "CF"_t / (1 + y)^t) / P$, obtém-se
$ (d P) / (d y) times 1 / P = - D / (1 + y) = - D_("mod") $
Logo, para variações pequenas, $Delta P / P approx - D_("mod") times Delta y$. A *segunda derivada* mede a curvatura e define a *convexidade*: $C = (1 / P) sum t (t + 1) "CF"_t / (1 + y)^(t + 2)$, e a aproximação melhora com $Delta P / P approx - D_("mod") Delta y + 1 / 2 C (Delta y)^2$. Para um zero cupom, $D$ é igual ao prazo em anos.

=== Inflação implícita

Um prefixado paga $i_("pré")$ nominal; um IPCA+ de mesmo prazo paga $(1 + pi)(1 + r) - 1$. O investidor é *indiferente* quando as duas rendem o mesmo: $(1 + i_("pré")) = (1 + pi_("impl"))(1 + r)$, ou seja, $pi_("impl") = (1 + i_("pré")) / (1 + r) - 1$. É a inflação que o mercado "embute" nos preços (inclui um prêmio de risco de inflação).

=== Spread de crédito

Um papel que paga CDI + $s$ ao ano rende, na composição correta, $(1 + "CDI")(1 + s) - 1$, não $"CDI" + s$. Com CDI de 13,7% e $s = 2\%$: $"1,137" times "1,02" - 1 = "15,97"\%$ (e não 15,70%).

== Exemplos Graduados

=== Nível 1 — CDB pós-fixado

Você aplica *R\$ 10.000* em um CDB de *100% do CDI* por *1 ano* (365 dias) com CDI de *13,65% ao ano* constante. O valor bruto é $10.000 times "1,1365" = "11.365,00"$, com rendimento de *R\$ 1.365,00*. Como a aplicação ficou 365 dias (faixa de 361 a 720), a alíquota é de 17,5%: IR $= 1.365 times "0,175" = "R$" "238,88"$. Valor líquido: *R\$ 11.126,13*; rentabilidade líquida de *11,26% ao ano*, ou seja, cerca de 82,5% do CDI.

=== Nível 2 — Comparação CDB × LCI × Tesouro Selic

O mesmo prazo de *400 dias* e a mesma taxa de CDI:
- CDB a *110% do CDI*: equivalente isento de $110\% times "0,825" = "90,75"\%$ do CDI (IR de 17,5%).
- LCI a *92% do CDI*, isenta: rende o equivalente a *92%* do CDI líquido.
Como 92% é maior que 90,75%, a *LCI vence* (desconsiderando carência, risco e liquidez), mas por muito pouco: pela conta exata, o empate está em 91,9%. Se a LCI for emitida a partir de 2027 (retenção de 5%), o empate sobe para 96,5%, e o *CDB vence*. Se a oferta fosse CDB a 105% *(equivalente a 86,6%; 87,7% na conta exata)*, a LCI seria ainda mais vantajosa. Para prazos curtos (até 180 dias, IR de 22,5%), o equivalente do CDB a 110% cai para 85,25% (85,9% na conta exata), e a diferença se amplia.

=== Nível 3 — Marcação a mercado de um IPCA+ longo

Imagine um zero cupom indexado ao IPCA (como uma NTN-B Principal) de *10 anos*, comprado a *IPCA + 7,40%*. Em termos reais, o preço por R\$ 1.000 de valor atualizado é $1.000 / "1,074"^(10) approx "R$" "489,73"$. Se, logo depois, a taxa real de mercado subir para *8,40%*, o preço cai para $1.000 / "1,084"^(10) approx "R$" "446,38"$, uma *queda de 8,85%* em termos reais, apesar de o título pagar exatamente o combinado se mantido até o vencimento. Quem precisa vender na hora realiza a perda; quem segura, recebe a taxa original de 7,40% mais IPCA.

#figure(
  graf-linhas(
    series: (
      ([Vencimento em 10 anos], rgb("#C53030"), range(5, 13).map(r => (r, 1000 / calc.pow(1 + r / 100, 10)))),
      ([Vencimento em 5 anos], rgb("#2B6CB0"), range(5, 13).map(r => (r, 1000 / calc.pow(1 + r / 100, 5)))),
      ([Vencimento em 2 anos], rgb("#2F855A"), range(5, 13).map(r => (r, 1000 / calc.pow(1 + r / 100, 2)))),
    ),
    xmin: 5, xmax: 12, ymin: 300, ymax: 1000,
    xticks: range(5, 13).map(r => (r, str(r) + "%")),
    yticks: range(300, 1001, step: 100).map(v => (v, str(v))),
    xlabel: [Taxa de juros de mercado (% a.a.)],
    ylabel: [Preço de um zero cupom de face R\$ 1.000],
  ),
  caption: [Quanto *maior o prazo*, maior a oscilação do preço quando a taxa muda.],
  supplement: [Figura],
)

=== Nível 4 — Isento ou tributado no longo prazo

Uma *debênture incentivada* paga *IPCA + 6,0%*, isenta de IR. O Tesouro IPCA+ (tributado) paga *IPCA + 7,5%*. Com IPCA de 5% e prazo acima de 720 dias (IR de 15%):
- *Tesouro:* retorno nominal bruto $"1,075" times "1,05" - 1 = "12,875"\%$; o IR de 15% incide sobre o ganho acumulado, no resgate, e por isso a taxa líquida depende do prazo. Em 3 anos, ela é $(1 + ("1,12875"^3 - 1) times "0,85")^(1 / 3) - 1 approx "11,13"\%$ ao ano (5,84% reais); em 10 anos, cerca de 11,63% (6,31% reais).
- *Debênture incentivada:* retorno nominal $"1,06" times "1,05" - 1 = "11,30"\%$; real $= "6,0"\%$.
Até cerca de 5 anos, a debênture rende mais que o Tesouro depois do IR; em prazos maiores, o diferimento do imposto dá vantagem ao Tesouro. A debênture ainda carrega *risco de crédito e menor liquidez*.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição para a renda fixa]),
  [Brasil, 1987], [Moratória da dívida externa durante a crise da dívida e a instabilidade do Plano Cruzado], [Risco soberano é real; até emissores públicos podem renegociar],
  [Brasil, 2021–2022], [A Selic subiu de 2,00% (março de 2021) para 13,75% (agosto de 2022); títulos prefixados e IPCA+ longos tiveram perdas de marcação a mercado], [Duration importa; juros em alta punem quem comprou taxa fixa longa e precisa vender],
  [Argentina, 2001], [Calote soberano de quase US\$ 100 bilhões, o maior até então], [Crises fiscais e cambiais ameaçam os credores de dívida pública],
  [Grécia, 2012], [Reestruturação da dívida, com perdas expressivas aos detentores privados de títulos], [Mesmo em economias avançadas, a dívida soberana não é livre de risco],
  [Brasil, Americanas, 2023], [Inconsistências contábeis de cerca de R\$ 20 bilhões e pedido de recuperação judicial; debêntures e outros papéis perderam grande parte do valor], [Concentração e crédito privado exigem análise de balanço, governança e diversificação; rating não é garantia],
  [EUA, Silicon Valley Bank, 2023], [O banco tinha grande carteira de títulos longos e sofreu perdas com a alta dos juros; uma corrida de depositantes o levou à intervenção], [Risco de duration e de liquidez podem quebrar até quem tem títulos "seguros"],
)

Os dados acima são resumos de fatos amplamente noticiados; valores e datas devem ser conferidos em fontes primárias antes de citação formal.

== Comparativos e Quando Usar Cada Produto

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Produto], [Vantagens], [Riscos], [Quando usar]),
  [Tesouro Selic], [Baixo risco de crédito; oscilação mínima; liquidez diária], [Taxa de custódia; IR regressivo], [Reserva de emergência e caixa],
  [Tesouro Prefixado], [Taxa conhecida; ganho se os juros caírem], [Perda de marcação se os juros subirem], [Aposta em queda de juros ou necessidade com data certa],
  [Tesouro IPCA+], [Proteção da inflação com juro real], [Oscilação de preço em juros longos], [Objetivos de longo prazo (aposentadoria, educação)],
  [CDB (pós)], [FGC até o limite; liquidez diária possível], [Risco do banco acima do limite; IR], [Reserva e renda fixa tática],
  [CDB (pré e IPCA+)], [Taxa travada ou proteção da inflação], [Resgate antecipado pode ter perda], [Objetivo com vencimento definido],
  [LCI e LCA], [Isentas de IR se emitidas até 2026 (5% a partir de 2027); FGC até o limite], [Carência e vencimentos mínimos; liquidez menor], [Prazo médio com maior retorno líquido],
  [Debêntures incentivadas], [Isentas; spread de crédito], [Sem FGC; risco do emissor; liquidez baixa], [Investidores com tolerância a crédito e longo prazo],
  [CRI e CRA], [Isentos se emitidos até 2026 (5% a partir de 2027); lastro em recebíveis], [Risco do lastro e liquidez], [Diversificação em crédito privado],
  [LF], [Taxas maiores; prazos longos], [Sem FGC; valor mínimo alto; sem resgate antecipado], [Quem aceita prazo longo e concentra pouco em cada banco],
  [Poupança], [Isenta e simples], [Rentabilidade baixa em muitos cenários], [Dinheiro de uso muito curto e sem alternativa],
)

#figure(
  graf-barras(
    barras: (
      ([180 dias (22,5%)], 0, 85.90, rgb("#2C5282"), [85,9%]),
      ([360 dias (20%)], 0, 89.18, rgb("#2B6CB0"), [89,2%]),
      ([720 dias (17,5%)], 0, 92.82, rgb("#4299E1"), [92,8%]),
      ([3 anos (15%)], 0, 96.18, rgb("#63B3ED"), [96,2%]),
    ),
    ymin: 0, ymax: 100,
    yticks: range(0, 101, step: 20).map(v => (v, str(v) + "%")),
    ylabel: [LCI/LCA que empata (% do CDI)],
    lsize: 8pt,
  ),
  caption: [Percentual do CDI que uma LCI/LCA isenta precisa pagar para empatar com um CDB de 110% do CDI, por prazo de resgate (conta exata, CDI de 13,65%). Para letras com retenção de 5%, os empates sobem para 90,3%, 93,6%, 97,2% e 100,4%.],
  supplement: [Figura],
)

=== Alternativas à renda fixa direta

- *Fundos de renda fixa:* Gestão profissional e diversificação, com taxas, come-cotas e liquidez conforme o regulamento (ver o capítulo de fundos).
- *Previdência:* Tributação própria, voltada ao longo prazo.
- *Dólar e ativos externos:* Diversificação cambial, com risco de mercado.
- *Renda variável:* Maior retorno esperado e maior volatilidade.

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Multiplicar o percentual do CDI pela taxa anual (subestima o rendimento acima de 100% do CDI e superestima abaixo).
2. Comparar a taxa bruta de um CDB com a de uma LCI isenta, sem descontar o IR.
3. Achar que o FGC cobre debêntures, CRI, CRA ou LF.
4. Esquecer o limite *por conglomerado*: dois bancos do mesmo grupo dividem R\$ 250 mil.
5. Comprar prefixado ou IPCA+ longo para a reserva de emergência.
6. Comparar taxas de títulos com durations muito diferentes.
7. Ignorar o risco de crédito ao perseguir um percentual de CDI muito acima do mercado.

*Casos-limite*
- *Dia de resgate e IOF:* um resgate no 29º dia ainda paga IOF (3%); no 30º dia, não.
- *Faixa de IR:* conta-se o tempo em *dias corridos* a partir da aplicação; uma aplicação de exatamente 180 dias fica na faixa de 22,5% e de 181 dias, na de 20%.
- *Deflação:* em períodos de IPCA negativo, o VNA de um título atrelado ao IPCA pode diminuir; o principal não tem piso.
- *Vencimento em feriado ou fim de semana:* o pagamento ocorre no dia útil seguinte, e os dias úteis considerados na base 252 mudam.
- *Resgate antecipado de CDB pré:* pode ser feito com deságio calculado sobre a taxa de mercado do emissor, diferente da taxa que você contratou.
- *Cupom vs. zero cupom:* cada cupom precisa ser reaplicado à taxa do momento, e por isso o título com cupom *tem* risco de reinvestimento; o zero cupom levado ao vencimento não tem. Em troca, o cupom encurta a duration e reduz a oscilação do preço.
- *FGC e juros:* a cobertura considera o saldo (principal e rendimentos) na data da liquidação, respeitado o limite.
- *Dívida em recuperação judicial:* o valor recuperável depende da ordem de pagamento e das garantias; o preço de mercado pode ser muito inferior ao valor de face.

== Exercícios

*Nível 1 — Básico*
1. Você aplica R\$ 10.000 em um CDB de 100% do CDI por 365 dias, com CDI de 13,65% a.a. constante. Qual o valor líquido de IR no resgate?
2. Um título rende 12,5% ao ano e a inflação do período foi de 4,5%. Qual a taxa real?
3. Qual o preço de um título prefixado zero cupom, valor de face R\$ 1.000, vencendo em 3 anos, à taxa de 11% ao ano?
4. Qual a taxa mensal equivalente a 13,65% ao ano?
5. Você aplicou R\$ 20.000 por 200 dias e rendeu R\$ 700. Qual o IR devido e o valor líquido do rendimento?
6. Um CDB rendeu R\$ 100 e foi resgatado no 10º dia. Calcule o IOF, o IR (22,5% sobre o rendimento após o IOF) e o líquido.
7. Um investidor tem R\$ 300.000 em CDBs de um mesmo conglomerado. Quanto está coberto pelo FGC?
8. Cite duas diferenças entre uma LCI e um CRI.

*Nível 2 — Intermediário*
9. Compare um CDB a 110% do CDI e uma LCI a 92% do CDI, em prazo de 400 dias. Qual rende mais após o IR?
10. Título de 3 anos, cupom anual de 8% sobre R\$ 1.000, yield de 10%. Calcule o preço e a duration modificada.
11. Para o título da questão 10, estime a variação de preço se o yield subir 0,5 ponto percentual.
12. Prefixado a 13,2% e IPCA+ a 7,3% no mesmo prazo. Qual a inflação implícita?
13. Com CDI de 13,65% ao ano e 252 dias úteis, qual o rendimento anual de um título que paga 105% do CDI? Compare com a multiplicação direta.
14. Zero cupom indexado ao IPCA, de 5 anos, comprado a IPCA + 7%. Qual a variação do preço real se a taxa de mercado subir para 8%?
15. Debênture incentivada a IPCA + 6,0% (isenta) contra CDB a IPCA + 8,0% (IR de 15%), com IPCA de 5%. Qual rende mais em termos reais?
16. Quanto uma LCA isenta precisa pagar para empatar com um CDB de 105% do CDI em um prazo de 800 dias (552 dias úteis, CDI de 13,65%)?

*Nível 3 — Avançado*
17. Título de 2 anos, cupom anual de 12% e yield de 12%. Calcule o preço e a duration de Macaulay.
18. Quanto é preciso aplicar hoje, a 10% ao ano, para receber R\$ 1.000.000 em 3 anos?
19. Título de 3 anos, cupom de 10%, yield de 12% (preço R\$ 951,96, D_mod = 2,436 e convexidade 8,42). Estime a variação de preço para uma alta de 2 pontos percentuais com e sem convexidade e compare com a variação exata.
20. Um fundo de crédito tem um papel com duration de spread de 3 anos. O spread aberto sobe de 2% para 4%. Qual a perda aproximada de marcação?
21. Dois CDBs de R\$ 150 mil cada, em dois bancos do mesmo conglomerado. Qual a cobertura total do FGC?
22. Um CDB de liquidez diária rendeu R\$ 80 em 25 dias. Calcule o IOF (16% sobre o rendimento), o IR (22,5% sobre o rendimento após o IOF) e o líquido.

== Gabarito Comentado

*Nível 1*
1. Bruto $10.000 times "1,1365" = "11.365,00"$; rendimento R\$ 1.365,00; IR de 17,5% (faixa de 361 a 720 dias) $= "238,88"$. *Líquido: R\$ 11.126,13.*
2. $"1,125" / "1,045" - 1 approx "7,66"\%$ ao ano. A subtração simples (8,0%) superestima.
3. $1.000 / ("1,11")^3 approx "R$" "731,19"$.
4. $("1,1365")^(1 / 12) - 1 approx "1,07"\%$ ao mês.
5. 200 dias está na faixa de 181 a 360 (20%): IR $= 700 times "0,20" = "R$" 140$; líquido do rendimento *R\$ 560*.
6. IOF no 10º dia: 66% de R\$ 100 $= "R$" 66$. Base do IR: R\$ 34; IR de 22,5% $= "7,65"$. *Líquido: R\$ 26,35.*
7. *R\$ 250.000* (limite por conglomerado); R\$ 50.000 ficam sem cobertura, mais eventuais rendimentos em excesso.
8. A LCI é emitida por *banco* e tem *cobertura do FGC* (até o limite); o CRI é emitido por *securitizadora*, lastreado em recebíveis imobiliários, *sem FGC*. Ambos são isentos de IR para pessoa física se emitidos até 2026, e sofrem retenção de 5% se emitidos a partir de 2027.

*Nível 2*
9. CDB: $110\% times "0,825" = "90,75"\%$ do CDI isento equivalente. A LCI paga 92%: *a LCI rende mais*, desconsiderando carência e risco (na conta exata, o empate está em 91,9%). Se for emitida a partir de 2027, com retenção de 5%, o CDB rende mais.
10. $P = 80 / "1,10" + 80 / ("1,10")^2 + 1.080 / ("1,10")^3 approx "R$" "950,26"$; duration de Macaulay $approx "2,78"$ anos; *duration modificada* $approx "2,52"$.
11. $Delta P / P approx -"2,52" times "0,5"\% approx -"1,26"\%$; o preço exato a 10,5% é R\$ 938,37 (queda de 1,25%).
12. $"1,132" / "1,073" - 1 approx "5,50"\%$.
13. Com $"TDI" = ("1,1365")^(1 / 252) - 1$: $(1 + "1,05" times "TDI")^(252) - 1 approx "14,38"\%$. A multiplicação direta daria 14,33%; *a capitalização diária rende mais.*
14. $1.000 / "1,07"^5 approx "712,99"$ e $1.000 / "1,08"^5 approx "680,58"$: variação de *−4,54%*.
15. CDB: nominal $"1,08" times "1,05" - 1 = "13,40"\%$; líquido $"13,40"\% times "0,85" = "11,39"\%$; real $"1,1139" / "1,05" - 1 approx "6,09"\%$. Debênture: 6,0% real. O CDB rende ligeiramente mais (6,09% contra 6,0%) e tem FGC até o limite; a debênture tem maior risco de crédito.
16. IR de 15% (acima de 720 dias): pela regra curta, $105\% times "0,85" = "89,25"\%$ do CDI; pela conta exata, com capitalização diária por 552 dias úteis, *91,1%*. Nesse prazo, a diferença já muda decisões.

*Nível 3*
17. O título está ao par: preço *R\$ 1.000,00*. $D = (1 times 120 / "1,12" + 2 times 1.120 / ("1,12")^2) / 1.000 approx "1,89"$ anos.
18. $1.000.000 / ("1,10")^3 approx "R$" "751.314,80"$.
19. Sem convexidade: $-"2,436" times 2\% = -"4,87"\%$. Com convexidade: $-"4,87"\% + "0,5" times "8,42" times ("0,02")^2 = -"4,87"\% + "0,17"\% approx -"4,70"\%$. Exata: preço a 14% $= "907,13"$, variação $= -"4,71"\%$. A convexidade corrige a maior parte do erro.
20. $Delta P / P approx -3 times (4\% - 2\%) = -6\%$.
21. *R\$ 250.000* no total, pois os dois bancos pertencem ao mesmo conglomerado (um único limite).
22. IOF de 16% $= "R$" "12,80"$; base do IR $= "67,20"$; IR de 22,5% $= "15,12"$; *líquido R\$ 52,08*.


== Estudo de Caso Resolvido: Três Produtos para o Mesmo Dinheiro

*Situação.* Um investidor tem *R\$ 100.000* para aplicar por *1 ano* (365 dias) com liquidez ao fim do período. CDI de 13,65% ao ano constante. Opções: *Tesouro Selic* (retorno próximo do CDI, taxa de custódia de 0,20% ao ano), *CDB de 105% do CDI* e *LCI de 92% do CDI* (isenta, emitida até 2026). IR de 17,5% para 365 dias.

*Passo 1 — Retornos brutos (252 dias úteis).* CDB 105%: $(1 + "1,05" times "TDI")^(252) - 1 = "14,38"\%$; LCI 92%: $"12,49"\%$; Tesouro Selic ($approx$ 100% do CDI): $"13,65"\%$.

*Passo 2 — Retornos líquidos.* *CDB:* $"14,38"\% times "0,825" = "11,86"\%$ (R\$ 111.863). *LCI:* $"12,49"\%$ (R\$ 112.493, isenta). *Tesouro Selic:* $"13,65"\% times "0,825" - "0,18"\% = "11,08"\%$ (R\$ 111.081; a custódia de 0,20% só incide sobre o que excede R\$ 10.000).

*Passo 3 — Ranking e riscos.* LCI (12,49%) > CDB (11,86%) > Tesouro Selic (11,08%) em retorno líquido. Mas: a *LCI* tem carência e liquidez menor (resgate só no vencimento), risco de crédito do banco coberto pelo FGC até R\$ 250 mil; o *CDB* depende do banco emissor e das condições de resgate; o *Tesouro Selic* tem *risco soberano* e liquidez diária (D+0 ou D+1) sem perda relevante. A diferença de 1,4 ponto entre LCI e Tesouro Selic é o *prêmio* por aceitar carência e risco bancário. Se a LCI fosse emitida a partir de 2027, com retenção de 5%, renderia $"12,49"\% times "0,95" = "11,87"\%$, praticamente o mesmo que o CDB: a vantagem desapareceria.

*Passo 4 — Decisão.* Para *reserva de emergência*, o Tesouro Selic ou um CDB com liquidez diária tem prioridade apesar do retorno líquido menor, pela liquidez e segurança. Para uma *meta com data* de 12 meses, a LCI com vencimento na data é a melhor escolha líquida. Para valores acima do limite do FGC, *diversifique* instituições (conglomerados).

*Conclusão.* Compare produtos pelo *retorno líquido, liquidez e risco*; o percentual do CDI isolado engana.

== Resumo e Leituras Recomendadas

#checklist[
  - Renda fixa é empréstimo com regra de remuneração conhecida: prefixada, pós-fixada ou híbrida; o valor final nem sempre é fixo.
  - Títulos públicos são registrados no Selic; privados, na B3. O FGC cobre produtos bancários elegíveis até R\$ 250 mil por CPF e conglomerado.
  - O IR segue a tabela regressiva (22,5% a 15%) e incide sobre o rendimento; o IOF vale até o 29º dia; LCI, LCA, CRI e CRA são isentos para pessoa física se emitidos até 2026 (retenção de 5% nas emissões a partir de 2027); debêntures incentivadas seguem com alíquota zero.
  - Percentual do CDI multiplica a taxa diária; a taxa de um papel "CDI + spread" compõe-se de forma exponencial.
  - Duration mede a sensibilidade a juros; convexidade corrige a curvatura; quanto maior o prazo, maior a oscilação.
  - Compare produtos pela taxa líquida e pelo risco, não pelo percentual bruto.
]

*Leituras recomendadas*
- ASSAF NETO, Alexandre. _Mercado Financeiro_. Editora Atlas.
- FORTUNA, Eduardo. _Mercado Financeiro: Produtos e Serviços_. Qualitymark.
- FABOZZI, Frank J. _The Handbook of Fixed Income Securities_. McGraw-Hill.
- TUCKMAN, Bruce; SERRAT, Angel. _Fixed Income Securities_. Wiley.
- Portais oficiais: Tesouro Nacional (Tesouro Direto e Tesouro Transparente), Banco Central do Brasil, CVM, B3 e ANBIMA (códigos e dados de mercado).


// =========================================================================
// CAPÍTULO 4
// =========================================================================


= Renda Fixa Avançada

#objetivos(
  [Precificar títulos com cupom, calcular yield, duration e convexidade e prever variações de preço.],
  [Construir e interpretar curvas de juros: taxas à vista (spot), a termo (forward), inflação implícita e roll-down.],
  [Montar estratégias (bullet, barbell, escada, imunização) e avaliar carrego e reinvestimento.],
  [Analisar crédito privado: rating, spread, covenants, estruturas (debêntures, CRI, CRA, FIDC) e recuperação em default.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Normas, regras de mercado e casos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*; confirme antes de usar.
]

== Contexto e Conceitos

=== O que é renda fixa avançada

O capítulo de Renda Fixa apresentou produtos, tributação e a matemática básica de zero cupom e pós-fixados. Aqui o foco é o *mercado de títulos como um todo*: como o preço de um título com vários fluxos reage a juros, o que a *curva de juros* revela sobre expectativas e prêmios, como carteiras são construídas para capturar *carrego* e proteger passivos, e como se analisa o *risco de crédito* de emissores privados. Esses temas são a base da gestão profissional de renda fixa, de fundos de crédito e de tesourarias de bancos e empresas.

=== Como surgiu e evoluiu

O estudo quantitativo de títulos nasceu com Frederick Macaulay (1938), que definiu a *duration*; Redington (1952) formalizou a *imunização* de passivos de seguradoras; Fisher e Weil (1971) e outros refinaram a teoria; nos anos 1970–1980, a volatilidade dos juros americanos popularizou *duration e convexidade* em Wall Street. No Brasil, a estabilização dos anos 1990 e a criação do *Tesouro Direto* (2002) levaram o investidor a olhar o preço e a curva; a *ANBIMA* publica curvas de referência (ETTJ) e preços indicativos de títulos públicos e privados.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Yield (YTM)], [Taxa interna de retorno de um título mantido até o vencimento],
  [Taxa à vista (spot, zero)], [Taxa de um zero cupom para determinado prazo],
  [Taxa a termo (forward)], [Taxa implícita entre duas datas futuras],
  [ETTJ (estrutura a termo)], [Curva de taxas por prazo],
  [Curva par], [Yields de títulos que pagam cupom igual ao yield (negociam ao par)],
  [Inclinação e curvatura], [Diferença entre taxas longas e curtas; formato intermediário],
  [Duration de Macaulay], [Prazo médio ponderado dos fluxos, em anos],
  [Duration modificada], [Sensibilidade percentual do preço ao yield],
  [DV01 (PV01)], [Variação do preço em reais para 1 ponto-base de yield],
  [Convexidade], [Curvatura da relação preço × yield],
  [Carrego (carry)], [Retorno por manter o título sem mudança na curva],
  [Roll-down], [Ganho por o título se aproximar do vencimento em uma curva inclinada],
  [Risco de reinvestimento], [Risco de reaplicar cupons a taxas menores],
  [Imunização], [Casamento de duration entre ativo e passivo],
  [Spread de crédito], [Prêmio sobre a taxa livre de risco],
  [Rating], [Nota de risco de crédito],
  [Grau de investimento e high yield], [Rating até BBB− versus abaixo disso],
  [Covenant], [Cláusula contratual de proteção ao credor],
  [Subordinação], [Posição de um credor na ordem de pagamento],
  [Recuperação (recovery) e LGD], [Parcela recuperada e perda dado o default],
  [Securitização], [Transformação de recebíveis em títulos negociáveis],
  [Duration de spread], [Sensibilidade do preço à variação do spread de crédito],
)

== Mecânica Detalhada

=== O mercado de títulos: primário, secundário e preços de referência

O *Tesouro Nacional* emite títulos em *leilões* regulares e oferece o *Tesouro Direto*; o mercado secundário de títulos públicos é negociado por bancos, corretoras e fundos, com preços de referência da *ANBIMA* (marcação a mercado). Títulos privados são emitidos em ofertas públicas ou restritas, registrados na B3, e negociam no balcão com liquidez variável. O *preço indicativo* da ANBIMA é a base da marcação a mercado de fundos.

=== Leitura da curva de juros

A curva de juros mostra as taxas para diferentes prazos. No Brasil, usa-se a curva *pré* (DI futuro e prefixados), a curva *real* (títulos IPCA+) e a *inflação implícita* (a diferença entre as duas).

#tabela(
  columns: (auto, 1.3fr, 1.4fr),
  header: ([Formato], [Característica], [Leitura usual]),
  [Normal (ascendente)], [Taxas longas acima das curtas], [Prêmio por prazo; economia em condições normais],
  [Invertida], [Taxas curtas acima das longas], [Juros altos hoje, com expectativa de queda; muitas vezes após aperto monetário],
  [Plana], [Taxas parecidas em todos os prazos], [Transição ou incerteza],
  [Com "barriga"], [Taxas médias acima das curtas e das longas], [Choques de curto e médio prazo, como risco eleitoral ou fiscal],
)

=== Estratégias de carteira

- *Bullet:* concentra vencimentos em um ponto; aposta em um prazo específico.
- *Barbell (halteres):* concentra em prazos curtos e longos; maior convexidade.
- *Ladder (escada):* distribui vencimentos; reduz risco de reinvestimento.
- *Carrego e roll-down:* mantém títulos para capturar juros e valorização por descida na curva.
- *Imunização:* iguala a duration dos ativos à do passivo, protegendo o valor líquido contra variações paralelas dos juros.
- *Hedge de duration:* usa futuros de DI para ajustar a sensibilidade.

=== Dívida corporativa e instrumentos

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Instrumento], [Estrutura], [Ponto de atenção]),
  [Debênture], [Dívida de companhias abertas ou fechadas, com escritura e agente fiduciário], [Covenants, garantias e subordinação],
  [Nota comercial], [Título de dívida que pode ser emitido por sociedades anônimas, limitadas e cooperativas (Lei 14.195/2021)], [Em geral, prazo e liquidez menores],
  [CRI e CRA], [Securitizadora emite títulos lastreados em recebíveis imobiliários ou do agro, com patrimônio separado], [Risco do lastro e do devedor; isentos para PF se emitidos até 2026, 5% a partir de 2027],
  [FIDC], [Fundo que compra direitos creditórios; cotas sênior, mezanino e subordinada], [Subordinação absorve perdas; qualidade da originação],
  [Letra Financeira], [Dívida bancária de longo prazo, com ou sem subordinação], [Sem FGC; ticket elevado],
  [Debêntures incentivadas], [Financiam infraestrutura; isentas de IR para PF], [Risco de projeto; liquidez],
)

=== Rating e avaliação de crédito

As agências (S&P, Moody's, Fitch) usam escalas de AAA a D. A análise do crédito considera os *5 Cs*: *caráter* (histórico e governança), *capacidade* (geração de caixa e cobertura de juros), *capital* (alavancagem), *colateral* (garantias) e *condições* (setor e ciclo). Indicadores usuais: *dívida líquida/EBITDA*, *EBITDA/despesa financeira* (cobertura de juros) e *fluxo de caixa operacional/dívida*.

=== Default e recuperação

Quando o emissor não paga, o credor passa por *negociações* (reestruturação, repactuação) ou por *recuperação judicial* ou *falência* (Lei 11.101/2005). Na falência, a ordem legal prioriza créditos trabalhistas (até um limite), créditos com garantia real, tributários e, em seguida, quirografários e subordinados. *Conferência (texto consolidado da Lei 11.101/2005 publicado pela Câmara dos Deputados, nesta sessão):* o art. 83, com a redação da Lei 14.112/2020, ordena (I) créditos trabalhistas limitados a *150 salários mínimos* por credor e os de acidentes de trabalho; (II) créditos com *garantia real*, até o valor do bem gravado; (III) créditos *tributários*, exceto multas e créditos extraconcursais; (VI) *quirografários*; seguidos de multas e de créditos subordinados. Os antigos incisos de privilégio especial e geral foram revogados. Na recuperação judicial, a suspensão das ações e execuções dura *180 dias* contados do deferimento do processamento, prorrogável uma única vez, em caráter excepcional (art. 6º, § 4º). A *taxa de recuperação* observada em títulos corporativos varia muito por setor e garantias.

=== Normas e infraestrutura

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou fonte (a conferir)]),
  [Debêntures], [Lei 6.404/1976 e regulamentação da CVM],
  [Debêntures incentivadas], [Lei 12.431/2011 e alterações],
  [CRI e CRA], [Lei 9.514/1997 e Lei 11.076/2004; normas da CVM],
  [FIDC], [Anexo da Resolução CVM 175],
  [Recuperação e falência], [Lei 11.101/2005],
  [Preços e curvas de referência], [Metodologias da ANBIMA],
)

== Matemática da Renda Fixa Avançada

=== Preço e yield

Para um título com fluxos $F_t$ e yield $y$: $P = sum F_t / (1 + y)^t$. O *yield* é a raiz dessa equação para um preço observado. Se o cupom for igual ao yield, o título está *ao par*; se o yield for maior que o cupom, há *deságio*.

=== Duration, DV01 e convexidade: deduções

$ D = (sum t F_t / (1 + y)^t) / P #h(2em) D_("mod") = D / (1 + y) #h(2em) "DV01" = D_("mod") times P times "0,0001" $
$ C = (sum t (t + 1) F_t / (1 + y)^(t + 2)) / P #h(2em) Delta P / P approx - D_("mod") Delta y + 1 / 2 C (Delta y)^2 $
Da definição de $P$, $d P / d y = - sum t F_t / (1 + y)^(t + 1) = - D P / (1 + y)$ e $d^2 P / d y^2 = sum t (t + 1) F_t / (1 + y)^(t + 2) = C P$; a expansão de Taylor de segunda ordem dá a aproximação acima. Para um zero cupom, $D$ é o prazo. *Quanto maior o cupom, menor a duration*; *quanto maior o yield, menor a duration*.

=== Taxas spot, forward e bootstrapping

Duas aplicações equivalentes ($z_n$ é a taxa à vista de prazo $n$): $(1 + z_2)^2 = (1 + z_1)(1 + f_("1,2"))$, logo a *taxa a termo* entre 1 e 2 anos é
$ f_("1,2") = (1 + z_2)^2 / (1 + z_1) - 1 $
Com $z_1 = 12\%$ e $z_2 = 13\%$: $f_("1,2") = "1,13"^2 / "1,12" - 1 = "14,01"\%$. Se a curva é ascendente, as taxas a termo estão acima das spot.

*Bootstrapping:* extrair taxas spot de títulos que pagam cupom. Com $z_1 = 12\%$ e um título de 2 anos ao par com cupom de 12,5%: $1.000 = 125 / "1,12" + 1.125 / (1 + z_2)^2$, logo $(1 + z_2)^2 = 1.125 / "888,39" = "1,2663"$ e $z_2 = "12,53"\%$.

=== Inflação implícita

$ pi_("impl") = (1 + i_("pré")) / (1 + r_("real")) - 1 $
Com prefixado a 13,70% e IPCA+ a 7,50%: $"5,77"\%$. A diferença para a expectativa de inflação é o *prêmio de risco de inflação* (e de liquidez). Se a expectativa for de 4,5%, o prêmio embutido é de cerca de 1,27 ponto percentual.

=== Carrego e roll-down

O retorno de um título em um horizonte $h$ é: $R = (P_h + "cupons" - P_0) / P_0$. Com a curva inalterada, o título "desce" na curva ao envelhecer: um título de 3 anos que paga cupom de 10% e rende 12% vale R\$ 951,96; um ano depois, é um título de 2 anos que, se a curva dá yield de 11,5% a esse prazo, vale R\$ 974,48. O retorno total é $("974,48" + 100 - "951,96") / "951,96" = "12,87"\%$: *12% de carrego mais 0,87 ponto de roll-down*.

=== Imunização

Para um passivo $L$ no instante $T$, escolha ativos com *valor presente igual* e *duration igual a $T$*; quando os juros variam, os efeitos de preço e de reinvestimento se compensam. Exemplo: passivo de R\$ 1.000.000 em 3 anos, yield de 10%. Valor presente: $"751.314,80"$. Invista metade ($"375.657,40"$) em um zero de 2 anos e metade em um zero de 4 anos (duration média $"0,5" times 2 + "0,5" times 4 = 3$). No ano 3: o zero de 2 anos pagou R\$ 454.545,45 no ano 2, reaplicado por um ano; o de 4 anos vale $550.000 / (1 + y)$. Se $y$ vai a 12%: $"509.090,91" + "491.071,43" = 1.000.162$; se $y$ cai a 8%: $"490.909,09" + "509.259,26" = 1.000.168$. O objetivo de R\$ 1.000.000 é preservado (com pequeno ganho por convexidade).

=== Spread, perda esperada e preço de crédito

O spread justo cobre a *perda esperada* mais o *prêmio de risco*: $s approx "PD" times "LGD" + "prêmio"$. Com PD anual de 2% e LGD de 55%, a perda esperada é de $"1,1"\%$ ao ano; um spread de 3% sobre a taxa livre de risco remuneraria também o risco e a iliquidez. A variação de preço com o spread é $Delta P / P approx - D_("spread") Delta s$: duration de spread de 3 anos e alta do spread de 2 pontos geram perda de cerca de 6%.

== Exemplos Graduados

=== Nível 1 — Preço, deságio e variação por yield

Título de 3 anos, cupom de 10% sobre R\$ 1.000, yield de 12%: $P = 100 / "1,12" + 100 / "1,12"^2 + 1.100 / "1,12"^3 = "951,96"$ (deságio de 4,8%). A duration de Macaulay é 2,73 anos; a modificada, 2,44; a convexidade, 8,42. Se o yield subir 1 ponto, o preço cai 2,39% (exato) contra 2,44% (só duration) e 2,39% (com convexidade).

=== Nível 2 — Comparação de títulos

Título de 5 anos, cupom de 8%, yield de 10%: $P = "924,18"$; $D = "4,28"$; $D_("mod") = "3,89"$; $C = "20,10"$; DV01 $= "3,89" times "924,18" times "0,0001" = "R$" "0,36"$ por título de face R\$ 1.000. Com alta de 1 ponto, o preço cai 3,79%, mais que os 2,39% do título de 3 anos: *prazo maior implica sensibilidade maior*.

=== Nível 3 — Curva, forward e inflação implícita

Taxas spot: $z_1 = 12\%$ e $z_2 = 13\%$; forward $f_("1,2") = "14,01"\%$. Se, em um ano, a taxa de 1 ano estiver *abaixo* de 14,01%, quem comprou o título de 2 anos terá ganhado mais do que quem aplicou em um de 1 ano e reaplicou. Com IPCA+ a 7,5% e pré a 13,70%, a inflação implícita é 5,77%. Se a inflação realizada for de 6,5%, o IPCA+ foi melhor; de 4,5%, o prefixado foi melhor.

=== Nível 4 — Carteira real: imunização e crédito

Uma seguradora com passivo de R\$ 1.000.000 em 3 anos usa a imunização do exemplo acima, aplicando metade em zero de 2 anos e metade em zero de 4 anos; ela tolera movimentos paralelos da curva, mas não torções (inclinação) nem risco de crédito. Já um gestor de crédito compra uma debênture a CDI + 2% (com CDI de 13,65%, o retorno nominal é $"1,1365" times "1,02" - 1 = "15,92"\%$ ao ano; um CDB de 110% do CDI rende $"15,11"\%$ bruto): o prêmio de 0,8 ponto compensa a perda esperada de cerca de 1,1% ao ano? *Não*: sem prêmio adicional para liquidez e risco, o investidor perde. Ele precisa de spread acima da perda esperada.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, 1994], [Alta repentina dos juros pelo Fed causou perdas generalizadas em carteiras de títulos (o "massacre dos títulos") e levou o condado de Orange à falência], [Duration e alavancagem em juros em alta destroem valor],
  [Mundo, 1998 — Rússia e LTCM], [Calote russo e fuga para qualidade elevaram spreads e arrastaram fundos alavancados], [Spreads se abrem em crises; liquidez desaparece],
  [Grécia, 2010–2012], [Spreads de dívida soberana dispararam; reestruturação com perdas para detentores privados], [Risco soberano varia com a percepção fiscal],
  [Brasil, 2013 e 2015], [Elevação de juros e piora fiscal causaram perdas de marcação em prefixados e IPCA+ longos], [Quem compra longo precisa suportar a volatilidade],
  [Brasil, 2022], [Alta da Selic e dos juros longos derrubou preços de títulos de duration longa e de fundos de renda fixa], [Duration é o principal fator de risco em renda fixa],
  [Brasil, 2023 — Americanas], [Fraude contábil levou ao pedido de recuperação judicial e às perdas em debêntures e fundos de crédito], [Risco de concentração e de governança em crédito privado],
  [EUA, 2023 — SVB], [Banco com grande carteira de títulos longos sofreu perda de marcação e corrida de depositantes], [Descasamento de duration entre ativos e passivos pode quebrar bancos],
  [Brasil, 2017 e 2020], [Eventos de estresse alargaram spreads de crédito privado temporariamente], [Spreads de crédito têm picos de volatilidade],
)

Os resumos acima são fatos amplamente noticiados; confira dados e datas em fontes primárias antes de citar.

== Comparativos e Quando Usar Cada Estratégia

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Estratégia], [Vantagem], [Risco], [Quando usar]),
  [Bullet], [Aposta direcionada; fluxo previsível], [Risco de reinvestimento e de prazo], [Objetivo com data definida],
  [Barbell], [Convexidade e flexibilidade], [Perde para o bullet se a curva ficar mais inclinada; taxa média em geral menor], [Incerteza sobre a curva],
  [Ladder], [Diversifica reinvestimento], [Retorno médio], [Renda recorrente e simplicidade],
  [Carrego e roll-down], [Retorno com curva estável], [Perdas se a curva sobe], [Curvas inclinadas e estáveis],
  [Imunização], [Protege o passivo], [Rebalanceamento constante; torções da curva], [Seguradoras, previdência e fundos de pensão],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Rating (referência)], [Qualidade], [Spread típico], [Observação]),
  [AAA a AA], [Altíssima], [Baixo], [Poucos emissores; liquidez maior],
  [A], [Alta], [Moderado], [Sensível a ciclos],
  [BBB], [Média, limite de grau de investimento], [Maior], [Rebaixamento pode forçar vendas],
  [BB e abaixo (high yield)], [Especulativa], [Alto], [Risco de default relevante],
  [D], [Default], [-], [Recuperação depende de garantias],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Comparar títulos de prazos e durations muito diferentes só pela taxa.
2. Achar que "segurar até o vencimento" elimina o risco: há risco de reinvestimento, de crédito e de oportunidade.
3. Usar a duration para variações grandes sem a convexidade.
4. Confundir inflação implícita com previsão de inflação.
5. Procurar o maior spread sem considerar rating, garantias e liquidez.
6. Concentrar em poucos emissores de crédito privado.
7. Ignorar covenants e a ordem de pagamento (subordinação).
8. Supor curvas paralelas: na prática, ela se inclina e se curva.

*Casos-limite*
- *Duration negativa ou muito curta:* pós-fixados têm duration próxima de zero em relação a juros, mas carregam risco de crédito.
- *Opções embutidas:* títulos com opção de recompra (call) têm convexidade negativa quando os juros caem.
- *Yield negativo:* matematicamente possível; o preço fica acima do valor de face somado.
- *Marcação a mercado de títulos ilíquidos:* o preço indicativo pode não refletir uma venda real.
- *Cupom reinvestido:* o retorno realizado depende das taxas de reinvestimento.
- *Mudança de rating:* rebaixamentos abaixo de grau de investimento forçam venda de investidores com mandatos restritos.

== Exercícios

*Nível 1 — Básico*
1. Calcule o preço de um título de 3 anos com cupom de 10% sobre R\$ 1.000 e yield de 12%.
2. O que acontece com o preço quando o yield sobe? Por quê?
3. Qual a duration de um zero cupom de 4 anos?
4. Calcule a inflação implícita entre um prefixado de 12% e um IPCA+ de 6%.
5. Qual a taxa forward entre 1 e 2 anos com $z_1 = 12\%$ e $z_2 = 13\%$?
6. O que é um título negociado "ao par"?
7. Defina grau de investimento.
8. Qual a diferença entre duration de Macaulay e modificada?

*Nível 2 — Intermediário*
9. Para o título da questão 1, duration modificada de 2,44: estime a variação do preço para +0,5 ponto de yield.
10. Calcule o DV01 do título da questão 1.
11. Título de 5 anos, cupom de 8% e yield de 10%: preço e duration modificada.
12. Para o título da questão 11, estime a variação de preço para +1 ponto de yield com duration e convexidade (C = 20,10).
13. Título de 3 anos com cupom de 10%: preço com yield de 14% e variação percentual em relação ao preço com yield de 12%.
14. Passivo de R\$ 1.000.000 em 3 anos a 10%: valor presente e divisão em zeros de 2 e 4 anos.
15. Duration de spread de 3 anos e alta do spread de 2 pontos: perda aproximada.
16. Debênture CDI + 2% com CDI de 13,65%: retorno nominal anual.

*Nível 3 — Avançado*
17. Deduza $d P / d y = - D P / (1 + y)$.
18. Faça o bootstrapping de $z_2$ para $z_1 = 12\%$ e um título de 2 anos ao par com cupom de 12,5%.
19. Calcule o retorno total de um título de 3 anos (cupom 10%, yield 12%) mantido por um ano, em uma curva em que a taxa a 2 anos é 11,5%.
20. Com PD de 2% e LGD de 55%, qual a perda esperada anual e o que o spread deve cobrir?
21. Compare as alterações de preço de um título de 3 anos com $+2$ pontos e $-2$ pontos de yield (cupom de 10%, yield de 12%). O que isso mostra?
22. Quando a imunização falha?

== Gabarito Comentado

*Nível 1*
1. $P = 100 / "1,12" + 100 / "1,12"^2 + 1.100 / "1,12"^3 = "R$" "951,96"$.
2. O preço *cai*, porque os fluxos futuros são descontados a uma taxa maior.
3. *4 anos* (para um zero cupom, a duration é o prazo).
4. $"1,12" / "1,06" - 1 = "5,66"\%$.
5. $"1,13"^2 / "1,12" - 1 = "14,01"\%$.
6. Preço igual ao valor de face; o cupom é igual ao yield.
7. Rating até *BBB−* (S&P/Fitch) ou *Baa3* (Moody's).
8. A de Macaulay é o prazo médio ponderado (em anos); a modificada é a de Macaulay dividida por $(1 + y)$ e mede a *sensibilidade percentual* do preço.

*Nível 2*
9. $-"2,44" times "0,5"\% = -"1,22"\%$ (exato: $-"1,21"\%$; a convexidade reduz a perda).
10. $"2,44" times "951,96" times "0,0001" = "R$" "0,23"$ por ponto-base.
11. $P = "924,18"$; $D_("mod") = "3,89"$.
12. $-"3,89"\% + "0,5" times "20,10" times "0,0001" = -"3,89"\% + "0,10"\% = -"3,79"\%$; exato: $-"3,79"\%$.
13. $P(14\%) = "907,13"$; variação de $-"4,71"\%$.
14. $1.000.000 / "1,1"^3 = "R$" "751.314,80"$; *R\$ 375.657,40* em cada zero.
15. $-3 times 2\% = -6\%$.
16. $"1,1365" times "1,02" - 1 = "15,92"\%$.

*Nível 3*
17. $P = sum F_t (1 + y)^(-t)$; derivando, $d P / d y = sum -t F_t (1 + y)^(-t - 1) = -(1 / (1 + y)) sum t F_t (1 + y)^(-t) = -D P / (1 + y)$.
18. $z_2 = (1.125 / (1.000 - 125 / "1,12"))^(1/2) - 1 = "12,53"\%$.
19. Preço após 1 ano (2 anos restantes, yield de 11,5%): $"974,48"$; retorno $= ("974,48" + 100 - "951,96") / "951,96" = "12,87"\%$.
20. Perda esperada $= 2\% times 55\% = "1,1"\%$ ao ano; o spread deve cobri-la *e* o prêmio de risco e de liquidez.
21. $P(10\%) / P(12\%) - 1 = +"5,05"\%$ e $P(14\%) / P(12\%) - 1 = -"4,71"\%$: o ganho com queda de juros é *maior* que a perda com alta de mesma magnitude (efeito da convexidade).
22. Falha com *torções* na curva (movimentos não paralelos), mudança no calendário dos passivos, risco de crédito e quando o rebalanceamento não é feito.


== Preço Unitário dos Títulos Públicos: LTN, NTN-F, NTN-B e LFT

=== Convenção de dias úteis

Os títulos públicos brasileiros são precificados em *dias úteis* (base 252) e o preço é o *PU* (preço unitário). Em um título prefixado sem cupom (LTN, "Tesouro Prefixado"), o valor de face é de R\$ 1.000 e $ "PU" = 1.000 / (1 + i)^("du"/252) $, em que $i$ é a taxa anual e $"du"$ o número de dias úteis até o vencimento. Para uma LTN com 2 anos úteis (504 dias úteis) a *14% ao ano*, $"PU" = 1.000 / "1,14"^2 = "769,47"$; se a taxa sobe a 15%, o PU cai a *756,14* (queda de 1,7%), e inversamente a taxa implícita de um PU de R\$ 780 é de $(1.000/780)^(252/504) - 1 = "13,23"%$.

=== NTN-F: cupons prefixados

A NTN-F ("Tesouro Prefixado com Juros Semestrais") paga cupons semestrais de $"1,10"^("0,5") - 1 = "4,8809"%$ sobre R\$ 1.000, isto é, *R\$ 48,81* a cada seis meses, e o principal no vencimento. Para uma NTN-F de 3 anos com seis cupons, a uma taxa de *13% ao ano* e 126 dias úteis entre cupons, o PU é a soma dos fluxos descontados: *R\$ 930,80*. A *duration de Macaulay* é de cerca de 2,66 anos e a duration modificada, de 2,35; uma alta de 1 ponto percentual na taxa reduz o preço em cerca de 2,35%, de modo aproximado (a convexidade melhora esse resultado para choques maiores).

=== NTN-B: cupom real sobre o VNA

A NTN-B ("Tesouro IPCA+ com Juros Semestrais") paga cupons semestrais equivalentes a 6% ao ano (*2,9563%* por semestre, pois $"1,06"^("0,5") - 1$) sobre o *VNA*, o valor nominal atualizado pelo IPCA desde a data-base. O preço é $ "PU" = "cotação" times "VNA" $, e a cotação (em % do VNA) vem do desconto dos fluxos reais à *taxa real* negociada. Para uma NTN-B de 3 anos a *IPCA + 7,00%*, a cotação é de cerca de *97,41%*; com um VNA de, por exemplo, R\$ 4.500 (valor ilustrativo, não o VNA vigente), o PU é de *R\$ 4.383,60*. O investidor ganha o *cupom real*, a *correção pelo IPCA* e a variação da taxa real; por isso, ao vender antes do vencimento, o preço depende da taxa real de mercado, e não apenas da inflação.

=== LFT: Selic acumulada e deságio mínimo

A LFT ("Tesouro Selic") tem *VNA* corrigido pela taxa Selic desde 1º/7/2000 (base de R\$ 1.000), e seu preço é $ "PU" = "cotação" times "VNA" $. Como o retorno acompanha a Selic, a cotação oscila muito pouco em torno de 100% do VNA: com um VNA ilustrativo de R\$ 18.000 e cotação de 99,95%, o PU é de *R\$ 17.991*. A pequena diferença vem do *prêmio ou do deságio* exigido pelo mercado sobre a Selic (ágio ou deságio negociado), sem a volatilidade de um título prefixado, o que explica o uso do Tesouro Selic como reserva de liquidez.

=== Resumo prático

Para comparar títulos, compare *taxa* (prefixada ou real), *indexador*, *fluxo de cupons* e *duration*. Quanto maior a duration, maior o impacto do juro de mercado no preço; a LFT tem duration próxima de zero, a LTN e a NTN-F têm duration até o vencimento (ou menor, no caso do cupom) e a NTN-B tem sensibilidade à taxa real. Os valores de VNA aqui são ilustrativos e *não* correspondem a nenhuma data específica; consulte as cotações e o VNA no site do Tesouro Nacional ou da ANBIMA.

== Exercícios Complementares: Preço de Títulos Públicos

1. Qual o PU de uma LTN de R\$ 1.000 com 378 dias úteis até o vencimento e taxa de 13% ao ano? *Resposta:* $1.000 / "1,13"^(378/252) approx "R$" "832,50"$.

== Títulos Pensados para Renda Futura: Tesouro RendA+ e Tesouro Educa+

*Nota:* as características destes títulos vêm do meu conhecimento e da página de tarifas da B3 lida nesta sessão (que cita custos diferenciados para ambos); *prazos, forma de pagamento e regras de resgate devem ser conferidos no regulamento do Tesouro Direto*.

=== A ideia

O *Tesouro RendA+* e o *Tesouro Educa+* são títulos indexados ao IPCA com taxa real que, ao final de uma *fase de acumulação*, passam a pagar uma *renda mensal* por um número fixo de meses (a ideia é complementar a aposentadoria ou financiar a educação). Em linhas gerais, o RendA+ paga 240 parcelas mensais (20 anos) e o Educa+ paga 60 parcelas mensais (5 anos), em ambos os casos corrigidas pela inflação.

=== Quanto custa uma renda futura

O preço hoje é o *valor presente* dos pagamentos futuros descontados à *taxa real* do título. Para uma renda de R\$ 1.000 por mês (em valores de hoje) por 240 meses, com taxa real de 6,5% ao ano, o valor presente *no início da fase de renda* é de $1.000 times (1 - (1 + i)^(-240)) / i approx "R$" 136.116$ (com $i$ a taxa mensal equivalente). Trazendo esse valor a hoje, o custo depende de quantos anos faltam para a renda começar: com *20 anos*, cerca de *R\$ 38.629*; com *30 anos*, cerca de *R\$ 20.579*; com *40 anos*, cerca de *R\$ 10.963*. Quanto mais cedo se compra, menor o capital necessário, pelo efeito dos juros compostos. Para uma renda de 60 meses (Educa+), com os mesmos R\$ 1.000 por mês, o valor presente no início é de cerca de *R\$ 51.337* e, com 10 anos de antecedência, de cerca de *R\$ 27.349*.

=== Riscos e cuidados

Antes do início da renda, o preço do título *oscila* com a taxa de mercado (*risco de marcação a mercado*, com *duration* muito longa): uma alta das taxas reais reduz bastante o valor de venda antecipada. A *duration* alta torna o título sensível a qualquer variação de juros reais, e a renda só fica garantida se o investidor *mantiver o título* até a fase de pagamento. Como a renda é corrigida pela inflação, o risco de inflação sobre a renda fica protegido, mas o investimento não elimina o *risco de crédito soberano* nem o de marcação a mercado. Taxas de custódia e regras de tributação (tabela regressiva) devem ser conferidas. Os valores aqui são ilustrativos, não recomendação.

== Carrego e Rolldown: de Onde Vem o Retorno em uma Curva Inclinada

=== O conceito

Em renda fixa, o retorno de manter um título por um período vem de duas fontes além da variação da curva: o *carrego* (a taxa que o título rende no período) e o *rolldown*, o ganho (ou perda) de marcação a mercado que ocorre porque, com o passar do tempo, o título fica *mais curto* e passa a ser avaliado em outro ponto da curva. Em uma *curva ascendente*, o rolldown é positivo, desde que a curva fique parada.

=== Exemplo

Taxas à vista de 10% (1 ano), 11% (2 anos) e 12% (3 anos). Um título zero cupom de 3 anos custa hoje $1.000 / "1,12"^3 =$ R\$ 711,78. Após 1 ano, se a curva *não mudar*, o título tem 2 anos e vale $1.000 / "1,11"^2 =$ R\$ 811,62. O retorno do ano é de 14,03%, contra 10% do título de 1 ano: um *excesso de 4,03 pontos percentuais*. Desse excesso, 2 pontos são *carrego* maior (12% contra 10%) e 2,03 pontos são *rolldown* (a taxa do título cai de 12% para 11% ao encurtar, o que valoriza o preço). Se a curva *subir 1 ponto percentual* no período (o título de 2 anos passaria a render 12%), o preço seria R\$ 797,19 e o retorno, de 12,00%: o excesso de retorno sobre o título de 1 ano *cai de 4,03 para 2,00 pontos percentuais*: a abertura da curva consumiu todo o rolldown, e sobrou só o carrego.

=== Como usar

O rolldown é um *prêmio por assumir risco de taxa*, não um ganho garantido: ele só aparece se a curva *ficar quieta*. Gestores comparam *carrego mais rolldown* entre vencimentos e escolhem o ponto da curva de maior retorno por unidade de risco (duration). A comparação deve incluir *custos de transação*, *marcação a mercado* e o *risco de a curva se mover*. Os números são ilustrativos.

== Hedge de uma Carteira de Renda Fixa com Futuros de Juros: o Cálculo do DV01

=== A razão de hedge

Para proteger uma carteira de renda fixa contra a alta dos juros, o gestor usa contratos futuros de juros (como o DI futuro) em posição *comprada em taxa*, equivalente a vender PU, em quantidade que iguale o *DV01* (a variação do valor por 1 ponto-base) da carteira ao dos contratos. Considere uma carteira de R\$ 50 milhões com duration modificada de 3,2. O DV01 é $ "DV01" = D_"mod" times "Valor" times "0,0001" = "3,2" times 50.000.000 times "0,0001" =$ R\$ 16.000 por ponto-base. Se um contrato tem DV01 de R\$ 38 (valor ilustrativo; o DV01 do contrato depende do vértice e do nível das taxas), a quantidade necessária é $ 16.000 / 38 approx 421 $ contratos, comprados em taxa.

=== Resultado de um choque

Se as taxas sobem 100 pontos-base, a carteira perde, aproximadamente, $ "3,2" times 1% times 50 =$ R\$ 1,60 milhões, e a posição comprada em taxa ganha $ 421 times 38 times 100 =$ R\$ 1,60 milhões: o hedge *neutraliza o risco de nível* de taxas. Se, porém, as taxas *caírem*, a carteira ganha e o hedge perde o mesmo valor: o hedge *tira o ganho* junto com o risco.

=== Limites do hedge

O hedge protege contra *movimentos paralelos* da curva; *mudanças de inclinação* (a curva fecha no curto e abre no longo) exigem contratos em *vértices diferentes*. Há também *risco de base* (diferença entre o ativo hedgeado, como um título corporativo, e o futuro, que reflete a taxa de referência), *custo de margem e ajustes diários*, e *convexidade* (o hedge linear erra para choques grandes). Os números são ilustrativos.

== Duration e Convexidade em Ação: Quão Boa é a Aproximação

=== O exemplo

Título de 5 anos, cupom anual de 10% sobre R\$ 1.000, negociado a 12% ao ano: o preço é R\$ 927,90, a duration de Macaulay é de 4,135 anos, a duration modificada é de 3,692 e a convexidade é de 18,48. A variação aproximada do preço para uma mudança $Delta y$ da taxa é $ Delta P / P approx -D_"mod" Delta y + 1/2 C (Delta y)^2 $. A tabela compara a variação *exata* com a aproximação só por duration e com a aproximação com convexidade:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Mudança da taxa], [Variação exata], [Só duration], [Duration e convexidade]),
  [-300 pb], [11,96%], [11,08%], [11,91%],
  [-200 pb], [7,77%], [7,38%], [7,75%],
  [-100 pb], [3,79%], [3,69%], [3,78%],
  [100 pb], [-3,60%], [-3,69%], [-3,60%],
  [200 pb], [-7,03%], [-7,38%], [-7,02%],
  [300 pb], [-10,29%], [-11,08%], [-10,25%],
)

=== O que a tabela mostra

Para variações *pequenas* (100 pb), a aproximação por duration erra pouco; para variações *grandes* (300 pb), a duration *subestima o ganho* quando as taxas caem e *superestima a perda* quando sobem, porque a relação preço-taxa é *convexa*. A correção pela convexidade reduz muito o erro: com 300 pb de queda, a variação exata é de 11,96%, a aproximação por duration dá 11,08% e a com convexidade dá 11,91%. A *convexidade positiva* é desejável: o título ganha mais do que perde para choques iguais, e por isso o mercado paga por ela (rendimento menor). Carteiras comparadas devem considerar *duration e convexidade* juntas. Os números são resultado de fórmulas e ilustrativos.

== Estudo de Caso Resolvido: Escada de Títulos IPCA+

*Situação.* Um investidor de 40 anos tem *R\$ 300.000* e três objetivos de longo prazo: uma meta em 4 anos (entrada de imóvel), outra em 9 anos (educação dos filhos) e outra em 14 anos (aposentadoria antecipada). Ele monta uma *escada* de três zeros cupons IPCA+ (valores em *poder de compra de hoje*, isto é, descontando só a inflação), comprando *R\$ 100.000 de valor presente* em cada vencimento: 4 anos a IPCA + 7,2%; 9 anos a IPCA + 7,4%; 14 anos a IPCA + 7,5%.

*Passo 1 — Quanto cada degrau entrega (em reais de hoje).* $100.000 times "1,072"^4 = 132.062$; $100.000 times "1,074"^9 = 190.125$; $100.000 times "1,075"^(14) = 275.244$. Em termos de poder de compra, o capital aplicado vira R\$ 132 mil, R\$ 190 mil e R\$ 275 mil nas datas das metas, *desde que mantido até o vencimento*.

*Passo 2 — Risco de marcação a mercado.* Se, logo após a compra, as taxas reais de mercado subirem 1 ponto percentual, o preço de cada zero cai: $-"3,65"\%$ no de 4 anos; $-"8,00"\%$ no de 9 anos; $-"12,16"\%$ no de 14 anos. Aplicando essas quedas a R\$ 100.000 em cada degrau, o valor de mercado da carteira passa de R\$ 300.000 para $96.354 + 91.997 + 87.842 = 276.193$, uma queda de *7,9%*. O investidor só *realiza* a perda se vender antes do vencimento.

*Passo 3 — Casamento com as metas.* Como cada vencimento coincide com uma meta, o risco de preço é *irrelevante para quem segura até a data*; o risco relevante passa a ser o de *reinvestimento* (inexistente em zero cupom) e o de *crédito soberano*. Se a meta de 4 anos puder precisar do dinheiro antes (imprevisto), a *reserva de emergência* separada evita vender o título na baixa.

*Passo 4 — Alternativas.* Uma *barbell* (metade em Tesouro Selic, metade em IPCA+ de 14 anos) teria mais convexidade e liquidez, mas descasamento com as metas intermediárias. Um *fundo de IPCA+* ofereceria diversificação, mas com taxa e sem data de vencimento fixa: o investidor perderia o "casamento" com cada meta.

*Conclusão.* A escada converte *risco de preço em certeza de valor na data*, ao custo de ficar preso ao prazo e ao crédito do emissor. A decisão deve considerar liquidez, tributação (alíquota de 15% após 720 dias, sobre o rendimento nominal) e a taxa de custódia.

== Resumo e Leituras Recomendadas

#checklist[
  - Preço = valor presente dos fluxos; yield maior que o cupom gera deságio.
  - Duration modificada mede a sensibilidade; DV01 traduz em reais; a convexidade corrige a curvatura e favorece quem tem mais.
  - Taxas forward saem das spot: $f_("1,2") = (1 + z_2)^2 / (1 + z_1) - 1$; a inflação implícita é $(1 + "pré") / (1 + "real") - 1$.
  - Carrego, roll-down, bullet, barbell, escada e imunização são formas de montar carteiras.
  - Em crédito, spread deve cobrir perda esperada (PD × LGD) e prêmio; analise rating, covenants, garantias e subordinação.
]

*Leituras recomendadas*
- FABOZZI, Frank J. _The Handbook of Fixed Income Securities_. McGraw-Hill.
- TUCKMAN, Bruce; SERRAT, Angel. _Fixed Income Securities_. Wiley.
- MACAULAY, Frederick. _Some Theoretical Problems Suggested by the Movements of Interest Rates_ (1938).
- CHOUDHRY, Moorad. _Bond and Money Markets_. Butterworth-Heinemann.
- Portais: Tesouro Nacional, ANBIMA (curvas e preços indicativos), B3 e CVM.


= Renda Variável

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Capítulo completo.* Segue o molde de nove blocos. As leis, normas e regras citadas vêm do meu conhecimento e *não foram conferidas em fontes oficiais nesta sessão*; confirme as versões vigentes (em especial as regras tributárias) antes de decidir ou de citar.
]

== Contexto e Conceitos

=== O que é e para que existe

Na *renda variável*, o investidor não empresta: ele se torna *sócio* (acionista) ou cotista de um veículo cujo valor oscila. Não há promessa de retorno; o ganho vem da *valorização do preço* e dos *proventos* (dividendos, JCP e outros). O investidor aceita incerteza e, em troca, espera um retorno médio maior que o da renda fixa no longo prazo: é o *prêmio de risco de ações*.

A existência das bolsas resolve um problema: empresas precisam de capital permanente (que não vence nem precisa ser devolvido), e investidores precisam de *liquidez* para entrar e sair. A bolsa conecta os dois: a empresa capta ao vender participação no *mercado primário*, e os investidores negociam entre si no *mercado secundário*, o que dá preço e liquidez às ações.

=== Como surgiu

As sociedades por ações modernas nasceram no século XVII, com a Companhia Holandesa das Índias Orientais (1602), considerada a primeira a negociar ações em um mercado organizado. No Brasil, o mercado de ações remonta ao século XIX; a bolsa que viria a ser a *Bovespa* tem origem em 1890, em São Paulo. O *Ibovespa* foi criado em 1968. Em 2000, surgiu o *Novo Mercado*, segmento de governança diferenciada; em 2008, Bovespa e BM&F se uniram e, em 2017, a fusão com a Cetip deu origem à *B3*. A *Lei das S.A. (Lei 6.404/1976)* e a lei que criou a CVM (*Lei 6.385/1976*) formam a base legal.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Ação], [Menor fração do capital social de uma sociedade anônima],
  [ON, PN, Unit], [Ordinária (voto), preferencial (preferência em proventos) e certificado que reúne ações],
  [Ticker], [Código de negociação (por exemplo, final 3 = ON; 4, 5, 6 = PN; 11 = unit)],
  [Lote padrão e fracionário], [Lote de 100 ações; fracionário de 1 a 99 (ticker com final F)],
  [Capital social e valor de mercado], [Capital registrado; preço × número de ações],
  [Free float], [Parcela das ações em circulação no mercado],
  [Minoritário e controlador], [Acionistas sem e com poder de decidir],
  [Dividendo e JCP], [Distribuições de lucro ao acionista],
  [Data com e data ex], [Última data com direito ao provento; primeira data sem direito],
  [Bonificação], [Distribuição gratuita de novas ações],
  [Subscrição], [Direito de comprar novas ações, geralmente com preço favorável],
  [Desdobramento e grupamento], [Divisão ou junção de ações; não alteram o valor total],
  [IPO e follow-on], [Oferta inicial e ofertas subsequentes de ações],
  [Bid e ask], [Melhor preço de compra e de venda no livro de ofertas],
  [Spread bid-ask], [Diferença entre os dois; custo implícito de negociar],
  [Volume e liquidez], [Quantidade ou valor negociado; facilidade de negociação],
  [Volatilidade], [Intensidade das oscilações de preço],
  [Beta], [Sensibilidade do ativo ao mercado],
  [Dividend yield], [Proventos dos últimos 12 meses ÷ preço],
  [Payout], [Parcela do lucro distribuída],
  [Tag along], [Direito de os minoritários venderem pelo preço do controlador],
  [Short (venda a descoberto)], [Vender ativo emprestado, apostando na queda],
)

=== Segmentos de listagem da B3

#tabela(
  columns: (auto, 1.7fr),
  header: ([Segmento], [Característica]),
  [Novo Mercado], [Só ações ON; tag along de 100%; free float mínimo; conselho com membros independentes; maior exigência de governança],
  [Nível 2], [Permite PN com direitos adicionais; tag along de 100%],
  [Nível 1], [Maior transparência de informações; menos exigências de governança],
  [Bovespa Mais], [Acesso ao mercado para empresas menores, em estágio inicial de listagem],
  [Básico (tradicional)], [Segue as exigências legais mínimas],
)

=== Instrumentos de renda variável

- *Ações e units;* *BDRs* (recibos de ações estrangeiras); *ETFs* (cotas negociadas que replicam índices); *FIIs e Fiagros* (fundos com cotas em bolsa); *opções, termo e futuros* (derivativos, ver o capítulo próprio); *fundos de ações* (cotas fora da bolsa, com gestão ativa ou indexada).

== Mecânica Detalhada

=== A negociação: do clique à custódia

1. *Abertura de conta:* O investidor abre conta em corretora (CTVM ou DTVM), faz o *cadastro* e o *perfil de investidor (suitability)* e assina contratos; o cliente é cadastrado também na B3, que lhe atribui código de investidor.
2. *Ordem:* O investidor envia a ordem (compra ou venda, quantidade e preço) pela plataforma da corretora.
3. *Negociação:* A ordem entra no livro de ofertas da B3 e é executada quando encontra uma oposta, segundo a *prioridade preço-tempo*. Há *leilões* na abertura, no fechamento e em momentos de volatilidade.
4. *Compensação e liquidação:* A *câmara da B3* assume o papel de contraparte central. As ações são liquidadas em *D+2* (dois dias úteis após a negociação).
5. *Custódia:* As ações ficam registradas em nome do investidor na *depositária central da B3*, mesmo que a corretora quebre.
6. *Proventos:* Dividendos e JCP são creditados pela instituição que faz a custódia e informados ao investidor.

=== Tipos de ordem

- *A mercado:* Execução imediata ao melhor preço; garante a execução, não o preço.
- *Limitada:* Só executa ao preço definido ou melhor; garante o preço, não a execução.
- *Stop (stop loss e stop gain):* Dispara quando um preço-gatilho é atingido, para limitar perdas ou realizar ganhos.
- *Ordem casada, start e variações:* Combinam gatilhos de entrada e saída; as plataformas definem regras próprias.

=== Direitos do acionista

- *Dividendos:* Pelo estatuto e pela Lei das S.A., há *dividendo obrigatório* (a parcela fixada no estatuto; se o estatuto for omisso, *50%* do lucro líquido ajustado, e, quando a assembleia introduz a regra, o piso é de *25%*, conforme o art. 202; a lei admite não pagar no exercício em que o dividendo for incompatível com a situação financeira).
- *JCP (Juros sobre Capital Próprio):* Remuneração ao acionista calculada com base na TJLP sobre o patrimônio líquido; é *dedutível* do IR da empresa e sujeita a *retenção de 17,5%* na fonte para o acionista (norma de origem: Lei 9.249/1995, art. 9º, § 2º; a alíquota era de 15% até 2025 e foi elevada pela Lei Complementar 224/2025 (art. 8º, lido no texto original publicado pela Câmara dos Deputados), com efeitos desde 1º/1/2026).
- *Voto:* ON votam; PN geralmente não, mas têm prioridade nos proventos.
- *Direito de preferência* na subscrição e *direito de retirada* em certos casos.
- *Tag along:* Garantido por lei a ON em 80% do preço pago ao controlador; os segmentos Novo Mercado e Nível 2 oferecem 100%.
- *Conferência (página oficial de segmentos de listagem da B3, nesta sessão):* para o *Novo Mercado* (regras a partir de 22/02/2023), só são permitidas *ações ordinárias*; o *free float* mínimo é de *20%* (regra geral) ou *15%* (regra alternativa, por exemplo com ADTV de pelo menos R\$ 20 milhões nos últimos 12 meses ou em IPO de oferta grande, nas condições do regulamento); e o conselho de administração tem *no mínimo 3 membros*, dos quais ao menos *2 ou 20% (o que for maior) independentes*, com *mandato unificado de até 2 anos*. Materiais mais antigos citam 25% de free float; esse número foi superado. Não li o texto do regulamento.

=== Eventos corporativos e linha do tempo de um provento

#figure(
  {
    let etapa(cor, titulo, texto) = block(width: 100%, fill: cor.lighten(85%), stroke: 0.8pt + cor, radius: 3pt, inset: 6pt)[
      #set par(justify: false, leading: 0.5em)
      #text(weight: "bold", size: 9pt, fill: cor.darken(20%))[#titulo] \
      #text(size: 8.3pt)[#texto]
    ]
    let seta = align(center + horizon, text(size: 11pt, fill: rgb("#718096"), sym.arrow.r))
    grid(
      columns: (1fr, 0.25fr, 1fr, 0.25fr, 1fr, 0.25fr, 1fr),
      align: horizon,
      etapa(rgb("#2B6CB0"), [Declaração], [A empresa anuncia o provento e as datas]), seta,
      etapa(rgb("#2F855A"), [Data com], [Última data em que comprar dá direito]), seta,
      etapa(rgb("#C05621"), [Data ex], [Ação negocia sem direito; preço ajusta]), seta,
      etapa(rgb("#553C9A"), [Pagamento], [Crédito do valor ao acionista]),
    )
  },
  caption: [Linha do tempo de um provento. Comprar *depois* da data com não dá direito ao provento.],
  supplement: [Figura],
)

- *Desdobramento e grupamento:* Alteram a quantidade e o preço, sem mudar o valor da posição.
- *Bonificação:* O preço ajusta proporcionalmente; o custo dos novos papéis para fins de IR segue o valor atribuído pela empresa.
- *Subscrição:* Direitos de comprar ações novas; podem ser exercidos ou vendidos.
- *Fusão, incorporação e OPA:* Alteram a estrutura societária; podem gerar relação de troca de ações e, em alguns casos, direito de saída.
- *Ajuste de preços históricos:* Gráficos devem ser ajustados por eventos para refletir retornos reais.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma de origem (a conferir)]),
  [Sociedades por ações, direitos do acionista], [Lei 6.404/1976 (Lei das S.A.)],
  [Mercado de valores mobiliários e CVM], [Lei 6.385/1976],
  [JCP], [Lei 9.249/1995, art. 9º],
  [Tributação de renda variável], [Lei 11.033/2004, Lei 9.250/1995 e IN RFB 1.585/2015],
  [Ofertas públicas (IPO, follow-on)], [Resolução CVM 160],
  [Funcionamento da bolsa e segmentos de listagem], [Regulamentos da B3, aprovados pela CVM],
  [Suitability], [Resolução CVM 30],
  [Fundos e ETFs], [Resolução CVM 175],
)

=== Custos de negociar

- *Corretagem:* Muitas corretoras oferecem corretagem zero em ações à vista; confira derivativos, day trade e serviços adicionais.
- *Emolumentos e taxas de liquidação da B3:* Percentuais pequenos sobre o volume.
- *Custódia:* Normalmente isenta para ações; cobrada para o Tesouro Direto e alguns serviços.
- *Spread bid-ask:* Em papéis pouco líquidos, pode ser o maior custo.
- *IR sobre ganhos* e *tributos sobre proventos* (ver o capítulo de tributação).

== Matemática da Renda Variável

=== Retorno de uma ação com proventos

O retorno total de um período soma a *variação de preço* e os *proventos* recebidos:
$ R = (P_1 - P_0 + D) / P_0 = (P_1 - P_0) / P_0 + D / P_0 $
O primeiro termo é o ganho de capital; o segundo, o *dividend yield* do período. Para vários períodos, os retornos *compõem-se*: $(1 + R_("total")) = product (1 + R_k)$.

=== Retorno anualizado (CAGR)

Se um investimento sobe de $V_0$ para $V_n$ em $n$ anos, a taxa anual que reproduz o resultado é obtida resolvendo $V_0 (1 + g)^n = V_n$:
$ g = (V_n / V_0)^(1 / n) - 1 $

=== Quanto é preciso ganhar para recuperar uma perda

Seja uma queda de $p$ (em fração). O valor passa de $V$ para $V(1 - p)$. Para voltar a $V$ é preciso um ganho $x$ tal que $V(1 - p)(1 + x) = V$, logo $(1 + x) = 1 / (1 - p)$ e
$ x = 1 / (1 - p) - 1 = p / (1 - p) $
Para $p = 50\%$, $x = 100\%$; para $p = 70\%$, $x = 233\%$. A relação é *não linear*: perdas grandes são desproporcionalmente difíceis de recuperar.

#figure(
  graf-barras(
    barras: (
      ([−10%], 0, 11.11, rgb("#63B3ED"), [+11%]),
      ([−20%], 0, 25, rgb("#4299E1"), [+25%]),
      ([−30%], 0, 42.86, rgb("#2B6CB0"), [+43%]),
      ([−50%], 0, 100, rgb("#C05621"), [+100%]),
      ([−70%], 0, 233.33, rgb("#C53030"), [+233%]),
    ),
    ymin: 0, ymax: 250,
    yticks: range(0, 251, step: 50).map(v => (v, str(v) + "%")),
    ylabel: [Ganho necessário para recuperar],
    lsize: 8.5pt,
  ),
  caption: [Quanto menor o valor depois da queda, maior o ganho necessário para voltar ao ponto de partida.],
  supplement: [Figura],
)

=== Preço médio e custo de aquisição

O *preço médio* é a média ponderada das compras: $"PM" = (sum q_k p_k) / (sum q_k)$. Ele é a base de cálculo do ganho na venda: $"Ganho" = q_("venda") times (p_("venda") - "PM")$. Para o IR, o custo inclui corretagem e taxas pagas na compra.

=== Eventos que alteram preço e quantidade

- *Desdobramento na razão $1 : n$:* quantidade $times n$, preço $div n$, valor total igual.
- *Bonificação de $b$ (em fração):* quantidade $times (1 + b)$, preço $div (1 + b)$.
- *Subscrição:* se cada $N$ ações antigas dão direito a $M$ novas pelo preço $S$, o *preço teórico após o evento* (_TERP_) é a média ponderada: $ "TERP" = (N times P + M times S) / (N + M) $ e o valor teórico do direito por ação antiga é $P - "TERP"$.
- *Data ex de dividendo:* em teoria, o preço cai o valor do provento (R\$ 0,50 de dividendo em ação a R\$ 20 leva o preço teórico para R\$ 19,50), pois o caixa saiu da empresa.

=== Indicadores simples de valor

$ "P/L" = P / "LPA" #h(2em) "Dividend yield" = "DPA" / P #h(2em) "Payout" = "DPA" / "LPA" $
O *crescimento sustentável dos lucros* é, aproximadamente, $g = "ROE" times (1 - "payout")$: a parte do lucro que fica na empresa, multiplicada pelo retorno com que é reinvestida.

== Exemplos Graduados

=== Nível 1 — Retorno de uma compra

Você compra uma ação a *R\$ 20,00*, recebe *R\$ 1,20* de dividendos e vende a *R\$ 24,00*. Retorno total: $(24 - 20 + "1,20") / 20 = 26\%$, sendo 20% de ganho de capital e 6% de proventos. Com 100 ações, o ganho de capital é R\$ 400, e as vendas de R\$ 2.400 ficam abaixo do limite de R\$ 20 mil mensais, então o ganho é *isento de IR* (regra de swing trade em ações).

=== Nível 2 — Preço médio e imposto

Você compra *100 ações a R\$ 20* e *50 ações a R\$ 24*. O preço médio é $(2.000 + 1.200) / 150 = "R$" "21,33"$. Vende *80 ações a R\$ 26*: ganho $= 80 times (26 - "21,33") = "R$" "373,33"$ sobre vendas de R\$ 2.080 (isento). Se, em outro mês, as vendas totais fossem de R\$ 35.000 com lucro de R\$ 5.000, o IR seria $15\% times 5.000 = "R$" 750$, com abatimento do IR retido na fonte ("dedo-duro") de $35.000 times "0,005"\% = "R$" "1,75"$: *DARF de R\$ 748,25*.

=== Nível 3 — Subscrição

Uma ação vale *R\$ 30,00*. A empresa oferece *1 ação nova para cada 4 antigas* ao preço de *R\$ 20,00*. O preço teórico após o evento é $(4 times 30 + 1 times 20) / 5 = "R$" "28,00"$, e o direito vale $30 - 28 = "R$" "2,00"$ por ação antiga. Quem não quiser participar pode *vender o direito* e evitar a diluição financeira; quem simplesmente ignora o evento perde o valor do direito.

=== Nível 4 — Rentabilidade composta e dividendos

Uma ação comprada a R\$ 100 chega a R\$ 250 após *7 anos*, sem proventos: $g = (250 / 100)^(1 / 7) - 1 approx "13,99"\%$ ao ano. Se, adicionalmente, a empresa pagou um *dividend yield de 4%* ao ano sobre o preço de cada ano, o retorno total anual aproximado sobe para cerca de 18%, o que mostra o peso dos proventos reinvestidos no longo prazo. Note também a assimetria: se a ação cai 30% e depois sobe 40%, o resultado é $"0,70" times "1,40" - 1 = -2\%$ (e não +10%).

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição para a renda variável]),
  [Holanda, 1636–1637], [Bolha das tulipas: preços desconectados de qualquer valor produtivo], [Preço pode descolar do valor; euforia coletiva],
  [EUA, 1929], [Quebra da Bolsa de Nova York; o índice levou décadas para recuperar o pico em termos reais], [Alavancagem e confiança excessiva amplificam quedas],
  [Nasdaq, 2000–2002], [Estouro da bolha das empresas de internet; o índice caiu cerca de 78%], [Valuations sem lucro e fluxo de caixa são frágeis],
  [Brasil, 2008], [Crise global: forte queda do Ibovespa e saída de capital estrangeiro], [Risco sistêmico afeta todos os ativos],
  [Brasil, 2017], [Notícias sobre delações envolvendo o controlador da JBS derrubaram o Ibovespa e acionaram o circuit breaker], [Eventos políticos geram quedas bruscas e recuperações rápidas],
  [Mundo, 2020], [Pandemia: quedas muito rápidas, circuit breakers repetidos na B3 e recuperação em formato de V], [Liquidez e intervenção de bancos centrais mudam o curso do mercado],
  [EUA, 2021], [GameStop: compras coordenadas de investidores de varejo contra vendedores a descoberto levaram a alta extrema e volatilidade], [Risco de venda a descoberto; preços em momentos de euforia],
  [Brasil, 2023], [Americanas: revelação de inconsistências contábeis e queda de mais de 70% das ações em um dia], [Risco de fraude e governança; diversificação protege],
  [Brasil, 2021–2022], [Onda de IPOs; muitas ações listadas então caíram bem mais da metade nos anos seguintes], [Entrar em ofertas por moda, sem analisar o preço, é arriscado],
)

Os resumos acima são fatos amplamente noticiados; confira valores e datas em fontes primárias antes de citar formalmente.

== Comparativos e Quando Usar Cada Veículo

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Veículo], [Vantagens], [Riscos], [Quando usar]),
  [Ação individual], [Controle de seleção; sem taxa de administração], [Risco específico e de concentração], [Investidor que analisa empresas e tolera volatilidade],
  [ETF], [Diversificação instantânea e custo baixo], [Risco de mercado; tracking error], [Exposição ampla e simples a índices],
  [Fundo de ações], [Gestão profissional; aportes pequenos], [Taxas; gestão pode não superar o índice], [Quem prefere delegar a seleção],
  [FII], [Renda mensal e exposição imobiliária], [Vacância, juros, liquidez de cotas], [Renda recorrente em carteira diversificada],
  [BDR], [Acesso a empresas estrangeiras em reais], [Câmbio, liquidez e custos], [Diversificação geográfica via B3],
  [Opções e termo], [Alavancagem e hedge], [Perda total do prêmio, risco de margem], [Apenas com conhecimento e controle de risco],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Característica], [ON], [PN]),
  [Voto], [Sim], [Em geral, não],
  [Dividendos], [Segundo o estatuto], [Prioridade, em geral],
  [Tag along (lei)], [80% do preço do controlador], [Pode ter, conforme o segmento],
  [Presença no Novo Mercado], [Única classe permitida], [Não permitida],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Característica], [Swing trade e buy and hold], [Day trade]),
  [Horizonte], [Dias a anos], [Mesmo dia],
  [IR sobre o lucro], [15%; isenção até R\$ 20 mil de vendas mensais em ações], [20%, sem isenção],
  [Custo e risco], [Menor giro e menor custo], [Alto giro, alavancagem e risco de ruína],
  [Perfil], [Investidor], [Operador profissional ou experiente],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Investir dinheiro de curto prazo ou a reserva de emergência em ações.
2. Concentrar a carteira em um único papel ou setor.
3. Comprar por "dica", moda ou euforia, sem analisar a empresa e o preço.
4. Olhar só o dividend yield passado, sem checar a sustentabilidade do lucro.
5. Vender na queda por pânico e voltar só depois da recuperação.
6. Ignorar custos e impostos no retorno líquido.
7. Operar com alavancagem sem entender chamadas de margem.
8. Acreditar que "ação barata" (P/L baixo) é sempre oportunidade.

*Casos-limite*
- *Data ex:* quem compra no dia da data ex *não recebe* o provento; o preço já foi ajustado.
- *Desdobramento:* o preço cai, mas a posição vale o mesmo; o investidor com ordens e stops pendentes pode ter ordens executadas fora do esperado.
- *Fracionário:* ordens de 1 a 99 ações têm ticker diferente (final F) e podem ter spread maior.
- *Suspensão de negociação:* a B3 pode suspender um papel a pedido da CVM ou da empresa (por exemplo, por fato relevante); o investidor fica sem liquidez.
- *Recuperação judicial e falência:* acionistas são os últimos na fila e podem perder tudo.
- *Limites de oscilação e circuit breaker:* podem impedir a saída em dias extremos.
- *Câmbio e BDR:* o preço varia com o ativo no exterior e com o dólar, e o BDR pode negociar com ágio ou deságio.
- *Preço médio com eventos:* bonificações, grupamentos e outros eventos exigem ajuste do custo; consulte o comunicado da empresa.
- *Dividendos e novas regras:* pela Lei 15.270/2025 (art. 6º-A lido no texto da lei publicado pela Câmara e nas perguntas e respostas da Receita), desde janeiro de 2026 há retenção de 10% sobre lucros e dividendos pagos por uma mesma empresa a uma mesma pessoa física residente acima de R\$ 50.000 no mês; lucros apurados até 2025 e distribuídos conforme aprovação até 31/12/2025 ficam fora da retenção. A mesma lei cria uma *tributação mínima* para rendimentos anuais acima de R\$ 600.000, com alíquota que cresce linearmente de 0 a 10% até R\$ 1.200.000 (e 10% a partir daí), nos termos da própria lei; veja o capítulo de tributação.

== Exercícios

*Nível 1 — Básico*
1. Você compra uma ação a R\$ 20,00, recebe R\$ 1,20 de dividendos e vende a R\$ 24,00. Qual o retorno total?
2. Uma ação custa R\$ 25 e pagou R\$ 1,75 de dividendos em 12 meses. Qual o dividend yield?
3. A mesma ação teve lucro por ação de R\$ 3,50. Qual o P/L?
4. Você tem 100 ações a R\$ 80 e ocorre um desdobramento de 1 para 4. Quantas ações terá e a que preço?
5. Quais finais de ticker indicam ON, PN e unit?
6. O que é o lote padrão e como se negociam menos de 100 ações?
7. Qual o tag along exigido no Novo Mercado?
8. Qual o ganho necessário para recuperar uma queda de 50%?

*Nível 2 — Intermediário*
9. Você compra 100 ações a R\$ 20 e 50 ações a R\$ 24 e vende 80 a R\$ 26. Calcule o preço médio, o ganho e diga se há IR.
10. Ação a R\$ 30; subscrição de 1 nova para cada 4 antigas a R\$ 20. Calcule o preço teórico após o evento e o valor do direito.
11. Um investimento sobe de R\$ 100 para R\$ 250 em 7 anos. Qual o retorno anual composto?
12. Em um mês, você vendeu R\$ 35.000 em ações com lucro de R\$ 5.000. Calcule o IR e o DARF, considerando IR retido de 0,005% sobre as vendas.
13. Em day trade, lucro de R\$ 3.000, com IR retido de 1% sobre o lucro. Calcule o DARF (alíquota de 20%).
14. Você recebeu R\$ 1.000 de JCP bruto. Quanto vai para a sua conta?
15. A ação cai 30% e depois sobe 40%. Qual o resultado?
16. Bonificação de 10% sobre 100 ações de R\$ 24. Quantas ações e a que preço teórico?

*Nível 3 — Avançado*
17. Mês 1: prejuízo de R\$ 2.000 (vendas de R\$ 30.000). Mês 2: lucro de R\$ 5.000 (vendas de R\$ 40.000). Calcule o IR do mês 2, com IR retido de 0,005% sobre as vendas.
18. Uma empresa tem LPA de R\$ 3,50, DPA de R\$ 1,75 e ROE de 16%. Calcule o payout e o crescimento sustentável.
19. Ação a R\$ 20 paga R\$ 0,50 de dividendos. Qual o preço teórico na data ex?
20. Deduza a fórmula do ganho necessário para recuperar uma perda de $p$.
21. Uma carteira rendeu 90% em 36 meses. Qual o retorno anualizado?
22. Você tem 1.000 ações que pagaram R\$ 0,80 por ação de JCP. Quanto recebe líquido?

== Gabarito Comentado

*Nível 1*
1. $(24 - 20 + "1,20") / 20 = 26\%$.
2. $"1,75" / 25 = 7\%$ ao ano.
3. $25 / "3,50" approx "7,14"$ vezes (o lucro representa $14\%$ do preço).
4. *400 ações* a *R\$ 20* (valor total inalterado: R\$ 8.000).
5. ON: final *3*; PN: finais *4, 5 e 6*; unit: final *11*.
6. O lote padrão é de *100 ações*; quantidades de 1 a 99 são negociadas no *mercado fracionário*, com ticker terminado em *F*.
7. *100%* do preço pago pelo controlador.
8. $1 / (1 - "0,5") - 1 = 100\%$.

*Nível 2*
9. $"PM" = (2.000 + 1.200) / 150 = "R$" "21,33"$; ganho $= 80 times (26 - "21,33") approx "R$" "373,33"$. Vendas de R\$ 2.080 (abaixo de R\$ 20 mil): *isento*.
10. $"TERP" = (4 times 30 + 1 times 20) / 5 = "R$" 28$; direito $= 30 - 28 = "R$" 2$.
11. $("2,5")^(1 / 7) - 1 approx "13,99"\%$ ao ano.
12. IR $= 15\% times 5.000 = "R$" 750$; IR retido $= 35.000 times "0,00005" = "R$" "1,75"$; *DARF de R\$ 748,25*.
13. IR $= 20\% times 3.000 = 600$; retido $= 1\% times 3.000 = 30$; *DARF de R\$ 570*.
14. IR de 17,5% $= 175$; recebe *R\$ 825* (até 2025, com 15%, eram R\$ 850).
15. $"0,70" times "1,40" - 1 = -2\%$.
16. $100 times "1,10" = 110$ ações, a $24 / "1,10" approx "R$" "21,82"$; valor total inalterado: R\$ 2.400.

*Nível 3*
17. Lucro tributável do mês 2: $5.000 - 2.000 = 3.000$ (compensação do prejuízo do mês 1). IR $= 15\% times 3.000 = 450$; retido $= 40.000 times "0,00005" = 2$; *DARF de R\$ 448*. (As vendas do mês 2 superam R\$ 20 mil, então não há isenção.)
18. Payout $= "1,75" / "3,50" = 50\%$; $g = 16\% times (1 - "0,50") = 8\%$ ao ano.
19. $20 - "0,50" = "R$" "19,50"$.
20. Após a queda, o valor é $V(1 - p)$. O ganho $x$ para voltar a $V$ satisfaz $V(1 - p)(1 + x) = V$, logo $1 + x = 1 / (1 - p)$ e $x = p / (1 - p)$. Para $p = "0,2"$, $x = "0,25"$.
21. $("1,90")^(1 / 3) - 1 approx "23,86"\%$ ao ano.
22. JCP bruto $= 1.000 times "0,80" = 800$; IR de 17,5% $= 140$; *líquido de R\$ 660* (com 15%, até 2025, eram R\$ 680).


== Estudo de Caso Resolvido: O Imposto Muda o Resultado

*Situação.* Um investidor compra *1.000 ações a R\$ 20,00* (R\$ 20.000). Durante o ano, recebe *R\$ 1,20 por ação de dividendos* (R\$ 1.200) e *R\$ 0,50 por ação de JCP bruto* (R\$ 500). Depois, vende a *R\$ 24,00* (R\$ 24.000).

*Passo 1 — Venda em uma única vez.* Ganho de capital de R\$ 4.000. Como as vendas do mês (R\$ 24.000) *superam R\$ 20.000*, não há isenção: IR de $15\% times 4.000 = 600$. IR sobre o JCP: $"17,5"\% times 500 = "87,50"$. Resultado líquido: $4.000 + 1.200 + 500 - 600 - "87,50" = "5.012,50"$, ou *25,1%* sobre os R\$ 20.000 (os dividendos de R\$ 1.200 ficam abaixo de R\$ 50 mil por mês por empresa pagadora e, pela Lei 15.270/2025, não sofrem retenção na fonte; acima desse valor mensal haveria retenção de 10%).

*Passo 2 — Vendendo em dois meses.* Se vender *500 ações em um mês (R\$ 12.000)* e *500 no mês seguinte (R\$ 12.000)*, cada venda fica *abaixo de R\$ 20.000*, e o ganho de R\$ 2.000 em cada mês é *isento* de IR: imposto só sobre o JCP (R\$ 87,50). Resultado líquido: $4.000 + 1.200 + 500 - "87,50" = "5.612,50"$, ou *28,1%*: *R\$ 600 a mais* só por *dividir a venda em meses diferentes* (planejamento tributário legítimo, mas exige que a decisão de investimento justifique a espera).

*Passo 3 — Cuidados.* A isenção vale para *ações em operações comuns*, não para FIIs, ETFs ou BDRs. Vender *em meses diferentes* envolve risco de preço entre as datas. As regras sobre dividendos e JCP podem mudar por lei.

*Passo 4 — Visão de longo prazo.* O retorno total (ganho de capital e proventos) deve ser comparado ao da renda fixa *líquido de impostos*: aqui, 28,1% (com isenção) versus renda fixa de cerca de 11,3% a 12,5%. Mas ações têm risco: o resultado de 2008 teria sido muito diferente.

*Conclusão.* Em renda variável, *quando* e *como* se vende altera o imposto; planeje, mas decida pelo mérito do investimento.

== Venda a Descoberto, Aluguel de Ações e Estratégias Long-Short

=== Como funciona o aluguel (empréstimo) de ações

Quem quer apostar na queda de uma ação a vende *a descoberto*: toma as ações emprestadas, vende no mercado e as recompra depois para devolvê-las. No mercado brasileiro, o empréstimo é feito por meio do serviço de *empréstimo de ativos da B3* (conhecido como BTC): o *doador* (quem tem a ação) recebe uma *taxa de aluguel* do *tomador*, que deposita *garantias* e pode ter a posição recomprada pelo sistema se os limites forem rompidos. As taxas variam por ativo e por demanda; ações muito disputadas pelo mercado vendido têm taxas mais altas. *Conferência (páginas e documentos públicos da B3, nesta sessão, via busca):* a B3 atua como contraparte central; as taxas são livremente pactuadas, anuais em base de 252 dias úteis; o tomador deposita garantias de 100% do valor mais margem; em caso de não devolução, a B3 pode executar as garantias; a B3 não cobra tarifa do doador, mas corretoras podem cobrar; e a página de empréstimo de ativos cita IR de 15% sobre o resultado da operação para pessoa física. *Tributação (textos da B3 e comentários à Solução de Consulta Cosit 42/2020, vistos por busca):* os 15% valem para o *tomador* que vende a descoberto; pessoa física não pode abater a taxa de aluguel do ganho tributável. A taxa que o *doador* recebe segue as regras da *renda fixa*, com imposto retido na fonte. Não li os contratos nem o manual completo. Como as regras operacionais e tributárias mudam, confira-as no regulamento da B3 e na Receita antes de operar.

=== Resultado de uma venda a descoberto

Considere a venda a descoberto de *1.000 ações a R\$ 20,00* (R\$ 20.000), recompradas 63 pregões depois a *R\$ 16,00*, com taxa de aluguel de *3% ao ano*. O ganho bruto é $1.000 times (20 - 16) = 4.000$ e o custo do aluguel é $20.000 times 3% times 63/252 = 150$; o resultado é de *R\$ 3.850*, antes de corretagem e impostos. Se, em vez de cair, o preço subir a R\$ 26, a perda é de $1.000 times (26 - 20) = 6.000$ (30% do valor vendido) e se dobrar para R\$ 40, a perda é de R\$ 20.000, igual ao capital inicial exposto. *A perda máxima de uma venda a descoberto é teoricamente ilimitada*, porque o preço não tem teto, ao contrário da compra, em que a perda máxima é o valor investido. Também existe o risco de *recall* (o doador pede as ações de volta) e o de *short squeeze*, em que muitos vendidos precisam recomprar ao mesmo tempo, empurrando o preço para cima.

=== Long-short: apostando no spread

Uma estratégia *long-short* compra um ativo e vende outro correlacionado, buscando lucrar com a *diferença* de desempenho e reduzir a exposição ao mercado. Exemplo com R\$ 100.000 em cada ponta: o ativo comprado sobe 8% (ganho de R\$ 8.000) e o vendido sobe 3% (perda de R\$ 3.000), resultado de R\$ 5.000 (5% sobre cada ponta). Se o mercado inteiro cai 10%, e o comprado cai 9% e o vendido 10%, o resultado é $-9.000 + 10.000 = +1.000$: a posição ganhou mesmo no mercado em queda, porque o comprado caiu menos que o vendido. O risco passa a ser o do *spread* entre os dois ativos, que pode divergir por muito tempo ou aumentar antes de convergir, além do custo de aluguel, da necessidade de garantias e da alavancagem implícita (posições de 200% do capital bruto com exposição líquida próxima de zero).

=== Limites e armadilhas

Short selling tem *custo* (aluguel, garantias imobilizadas) e *risco assimétrico*. Pares com correlação apenas histórica podem deixar de convergir quando a relação econômica muda. Gestores profissionais usam *limites de stop*, tamanho de posição e testes de estresse; para o investidor individual, o instrumento mais comum e controlado para apostar na queda é a *opção de venda* (put), em que a perda máxima é o prêmio pago.


== Eventos Corporativos: Data Com, Desdobramento, Grupamento e Bonificação

=== Datas dos proventos

Para receber dividendos ou JCP, o investidor precisa ter a ação na *data com* (último dia em que a ação é negociada com direito ao provento). A partir da *data ex*, o papel é negociado *sem* o direito, e o preço tende a cair, em teoria, pelo valor do provento (uma ação a R\$ 25,00 com dividendo de R\$ 1,20 abre a cerca de R\$ 23,80, ressalvados os demais fatores de mercado). O *pagamento* ocorre em data posterior, definida pela companhia. O JCP tem *IRRF de 17,5%* sobre o valor bruto desde 2026 (15% até 2025, conforme o texto consolidado da Lei 9.249 publicado pela Câmara): *R\$ 0,50* brutos rendem *R\$ 0,4125* líquidos por ação.

=== Desdobramento e grupamento

No *desdobramento* (split), cada ação se divide em várias, e o preço cai proporcionalmente, sem alterar o valor da participação nem o capital da empresa: 100 ações a R\$ 40,00 (R\$ 4.000) viram 200 ações a R\$ 20,00 (R\$ 4.000). No *grupamento* (inplit), várias ações viram uma: 1.000 ações a R\$ 2,00 viram 100 a R\$ 20,00, o que também não altera o valor. Em ambos, o *custo total* de aquisição permanece, e o *preço médio por ação* é ajustado: no desdobramento de 1 para 2, o preço médio cai à metade; no grupamento de 10 para 1, multiplica-se por dez. O investidor deve atualizar a declaração de bens e direitos com a nova quantidade e o novo preço médio.

=== Bonificação em ações

Na *bonificação*, a companhia distribui ações novas aos acionistas, em geral por incorporação de reservas ao capital. Com 1.000 ações a R\$ 30,00 (custo de R\$ 30.000) e bonificação de 10% (100 ações novas) com *custo atribuído de R\$ 5,00 por ação* pela companhia, o novo custo é de $30.000 + 100 times 5 = 30.500$ e o *novo preço médio* é de $30.500 / 1.100 = "R$" "27,73"$. O valor atribuído às ações bonificadas é informado pela companhia, e a tributação das bonificações segue regras fiscais próprias; confira a norma vigente e o comunicado da empresa.

=== Direito de subscrição

O *direito de subscrição* dá ao acionista a preferência de comprar ações novas em aumento de capital, proporcionalmente à sua participação, a um *preço de emissão* definido. Se o acionista não exercer, pode *vender* o direito, que tem valor de mercado quando o preço de emissão é menor que o preço da ação. A *diluição* ocorre quando ele não participa do aumento. Em todos esses eventos, guarde os comunicados e as notas de negociação para a declaração de imposto.


== Índices de Ações: Como São Construídos e Por que Importa a Ponderação

=== Três formas de ponderar

Um *índice de ações* resume o desempenho de uma cesta. O resultado depende da *ponderação*. Considere três ações: A (preço de R\$ 100 para R\$ 110; valor de mercado de R\$ 100), B (R\$ 20 para R\$ 18; valor de mercado de R\$ 400) e C (R\$ 50 para R\$ 55; valor de mercado de R\$ 500). Os retornos são +10%, −10% e +10%. Com *ponderação por valor de mercado*, a mais comum, o retorno do índice é $(100 times 10% + 400 times (-10%) + 500 times 10%) / 1.000 = "2,0"%$. Com *ponderação por preço* (soma dos preços), os preços passam de 170 a 183: *+7,6%*, porque a ação de maior preço nominal pesa mais, sem relação com o tamanho da empresa. Com *ponderação igual*, o retorno é a média simples: *+3,3%*. O mesmo conjunto de ações produz três números diferentes; por isso é essencial saber a *metodologia* de qualquer índice e de qualquer ETF que o replique.

=== Valor de mercado, free float e liquidez

Índices ponderados por valor de mercado usam, em geral, o *free float* (parcela das ações em livre circulação, sem a do controlador), para refletir o que pode ser negociado. Índices amplos como o Ibovespa selecionam ações por *liquidez e presença em pregão* e revisam a carteira periodicamente (a B3 divulga a metodologia e o calendário de reavaliações; confira o documento vigente). Existem índices *temáticos* e *de estilo* (dividendos, small caps, governança), cada um com regras próprias. Um efeito colateral da ponderação por valor de mercado é a *concentração*: poucas empresas grandes concentram parte relevante do índice, e o investidor passivo acompanha essa concentração.

=== Retorno de preço e retorno total

O número divulgado do índice pode ser de *retorno de preço* (ignora proventos) ou de *retorno total* (reinveste dividendos e JCP). Se o índice rendeu 2% em preço e as ações pagaram 5% de dividendos, o retorno total foi de cerca de *7%*. Para comparar com renda fixa, a comparação correta é com o *retorno total*. Do mesmo modo, a *rentabilidade de um ETF* depende da réplica, dos custos e do tratamento dos proventos (*tracking error*, vistos nos capítulos 8 e 19).



== Dividendos Sustentáveis: Payout, Cobertura e a Armadilha do Dividend Yield Alto

=== Duas razões

O *payout* é a fração do lucro distribuída: $ "payout" = "dividendos" / "lucro líquido" $. A *cobertura pelo fluxo de caixa* compara o dividendo com o *fluxo de caixa livre*: $"dividendos" / "FCL"$. Um dividendo é *sustentável* se for coberto, a longo prazo, pelo *fluxo de caixa livre* (e não só pelo lucro contábil). Exemplo de uma empresa que paga R\$ 6 milhões todos os anos (R\$ milhões):

#tabela(
  columns: (auto, auto, auto, auto, auto, auto),
  header: ([Ano], [Lucro líquido], [Dividendos], [Payout], [Fluxo de caixa livre], [Dividendos / FCL]),
  [1], [R\$ 10], [R\$ 6], [60%], [R\$ 8], [75%],
  [2], [R\$ 12], [R\$ 6], [50%], [R\$ 9], [67%],
  [3], [R\$ 9], [R\$ 6], [67%], [R\$ 3], [200%],
  [4], [R\$ 14], [R\$ 6], [43%], [R\$ 11], [55%],
)

=== Leitura

No ano 3, o lucro de R\$ 9 milhões já mal cobre os dividendos (payout de 67%), e o fluxo de caixa livre de R\$ 3 milhões *não cobre* o dividendo de R\$ 6 milhões (200% do FCL): a empresa precisa de *caixa acumulado ou dívida* para pagar. Se isso persistir, o dividendo será *cortado*, e o preço da ação tende a cair *antes* do corte, porque o mercado antecipa. Por isso o *dividend yield* muito alto pode ser *sinal de alerta* (a ação caiu porque o mercado espera corte) e não de oportunidade: é a *armadilha do yield*. Compare dividendos com *lucro recorrente, fluxo de caixa, dívida e investimentos necessários* em *vários anos*, e verifique a *política de dividendos* declarada. A regra legal do *dividendo obrigatório* (vista no capítulo de direito societário) define um piso, que não substitui a análise de sustentabilidade. Os números são ilustrativos.


== Resumo e Leituras Recomendadas

#checklist[
  - Em renda variável, você é sócio ou cotista; o retorno vem de preço e proventos, sem garantia.
  - Ações liquidam em D+2; custódia fica na B3; segmentos de listagem protegem minoritários (tag along, governança).
  - Retorno total = ganho de capital + proventos; recuperar perdas exige ganhos desproporcionais ($p / (1 - p)$).
  - Eventos corporativos (data ex, desdobramento, bonificação, subscrição) alteram preço e quantidade, não o valor da posição.
  - Swing trade: 15% de IR (isenção até R\$ 20 mil de vendas em ações); day trade: 20%; JCP: 17,5% na fonte (desde 2026).
  - Diversifique, desconfie de euforia, custe a conta dos custos e use dinheiro de longo prazo.
]

*Leituras recomendadas*
- GRAHAM, Benjamin. _O Investidor Inteligente_. HarperCollins.
- DAMODARAN, Aswath. _Avaliação de Investimentos_. Qualitymark.
- BODIE, Zvi; KANE, Alex; MARCUS, Alan. _Investments_. McGraw-Hill.
- MALKIEL, Burton. _A Random Walk Down Wall Street_. W. W. Norton.
- SHILLER, Robert. _Exuberância Irracional_. Campus.
- KAHNEMAN, Daniel. _Rápido e Devagar_. Objetiva.
- LEFÈVRE, Edwin. _Reminiscências de um Especulador na Bolsa_.
- Portais: B3, CVM, ANBIMA, Banco Central do Brasil.


// =========================================================================
// CAPÍTULO 5
// =========================================================================


= Fundos de Investimento e Previdência Privada

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Capítulo completo.* Segue o molde de nove blocos. As normas e regras citadas vêm do meu conhecimento e *não foram conferidas em fontes oficiais nesta sessão*; a regulação de fundos e a tributação mudaram bastante nos últimos anos (Resolução CVM 175 e Lei 14.754/2023, por exemplo). Confirme as versões vigentes antes de decidir ou citar.
]

== Contexto e Conceitos

=== O que é e para que existe

Um *fundo de investimento* é um *condomínio de investidores* (cotistas) que reúne recursos para aplicá-los em conjunto, segundo uma *política de investimento* definida em *regulamento* e administrada por profissionais. Cada cotista é dono de uma fração proporcional, representada por *cotas*. Os fundos existem porque a *escala* e a *gestão profissional* permitem diversificar com pouco dinheiro, acessar mercados complexos (crédito privado, derivativos, exterior), delegar a decisão e dividir custos fixos.

=== Como surgiu

Os fundos modernos descendem dos _investment trusts_ do século XIX, na Escócia e na Inglaterra, e do primeiro fundo aberto moderno, criado nos Estados Unidos em 1924. No Brasil, a regulação dos fundos evoluiu com a CVM (1976) e, mais recentemente, com a *Instrução CVM 555/2014*, substituída pela *Resolução CVM 175/2022*, que reorganizou o setor em *classes de cotas* e *subclasses*, com regras comuns e *anexos* por tipo de fundo. A *Lei 14.754/2023* alterou a tributação dos fundos, e a previdência privada foi estruturada pela *Lei Complementar 109/2001* e pela *Lei 11.053/2004*. *Conferência (texto consolidado da Resolução CVM 175, publicado pela CVM, nesta sessão):* a Resolução é de 23/12/2022, entrou em vigor em 2/10/2023 (após alteração pela Res. CVM 181/2023) e revoga a Instrução CVM 555; define o fundo como comunhão de recursos em condomínio de natureza especial, com *classes de cotas* de patrimônio segregado (todas da mesma categoria e sem alterar o tratamento tributário) e *subclasses*, constituição pelos prestadores de serviços essenciais e registro prévio na CVM; o texto consolidado já incorpora alterações até a Res. CVM 247/26. Li só os artigos iniciais, e as regras por anexo (FII, FIDC etc.) não foram lidas.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Cotista], [Investidor que detém cotas do fundo],
  [Cota], [Fração do patrimônio do fundo; valor da cota = PL ÷ número de cotas],
  [PL (patrimônio líquido)], [Valor total dos ativos menos as obrigações do fundo],
  [Administrador], [Responsável legal e pelos serviços do fundo perante a CVM],
  [Gestor], [Escolhe os ativos dentro da política de investimento],
  [Custodiante], [Guarda os ativos e liquida as operações],
  [Distribuidor], [Vende as cotas ao investidor],
  [Auditor independente], [Audita as demonstrações financeiras anuais],
  [Regulamento], [Documento que define objetivo, política, taxas e regras],
  [Lâmina de informações essenciais], [Resumo padronizado dos principais pontos do fundo],
  [Cotização], [Dia em que o aporte ou resgate é convertido em cotas ou dinheiro],
  [Fundo aberto e fechado], [Aberto: aceita aportes e resgates; fechado: resgate só no prazo ou por negociação de cotas],
  [Classe e subclasse], [Divisões dentro do fundo, com patrimônios e regras próprios (Res. CVM 175)],
  [FIC e FIF], [Fundo de fundos (investe em cotas de outros fundos) e fundo de investimento financeiro],
  [Benchmark], [Referência de comparação (CDI, IPCA, Ibovespa)],
  [Taxa de administração e de gestão], [Remuneração pelos serviços, cobrada ao ano sobre o PL],
  [Taxa de performance], [Cobrança sobre o que supera o benchmark, quando prevista],
  [Linha d'água (_high-water mark_)], [Regra que só permite cobrar performance quando a cota supera o maior valor anterior],
  [Come-cotas], [Antecipação semestral do IR por redução do número de cotas],
  [Drawdown], [Queda percentual do pico até o vale seguinte],
  [Investidor qualificado e profissional], [Categorias com maior patrimônio e acesso a produtos mais complexos],
)

=== Classes e tipos de fundos

#tabela(
  columns: (auto, 1.5fr, 1.3fr),
  header: ([Tipo], [O que faz], [Atenção]),
  [Renda Fixa], [Investe principalmente em renda fixa; subtipos: referenciado DI, duração baixa, média ou alta, crédito privado], [Fundos de crédito privado ou longa duração podem ter perdas; olhe o prazo médio],
  [Ações], [Ao menos 67% da carteira em ações; indexado ao Ibovespa ou de gestão ativa], [Volatilidade alta; horizonte longo],
  [Multimercado], [Livres para combinar juros, câmbio, bolsa, crédito e outros mercados], [Estratégias muito diferentes; avalie o gestor],
  [Cambial], [Acompanha uma moeda estrangeira], [Alta sensibilidade ao dólar],
  [FII e Fiagro], [Imóveis, recebíveis imobiliários e do agronegócio; cotas negociadas em bolsa], [Variação do preço da cota; vacância],
  [FIDC], [Direitos creditórios (recebíveis)], [Risco de crédito e de estrutura],
  [FIP], [Participações em empresas (private equity)], [Baixa liquidez],
  [ETF], [Replica um índice; cota negociada em bolsa], [Pode negociar com leve diferença do valor patrimonial],
  [Previdência (PGBL e VGBL)], [Plano de previdência privada que aplica em fundos], [Regras e tributação próprias],
)

=== Mapa de quem faz o quê

#figure(
  {
    let c(cor, titulo, texto) = block(width: 100%, fill: cor.lighten(88%), stroke: 0.8pt + cor, radius: 3pt, inset: 6pt)[
      #set par(justify: false, leading: 0.5em)
      #align(center)[#text(weight: "bold", size: 9.5pt, fill: cor.darken(20%))[#titulo] \ #text(size: 8.3pt)[#texto]]
    ]
    let seta = align(center + horizon, text(size: 11pt, fill: rgb("#718096"), sym.arrow.b))
    grid(
      columns: (1fr, 1fr, 1fr),
      column-gutter: 8pt,
      row-gutter: 5pt,
      grid.cell(colspan: 3, c(rgb("#1B365D"), [CVM], [Registra, regula e fiscaliza os fundos])),
      grid.cell(colspan: 3, seta),
      c(rgb("#2B6CB0"), [Administrador], [Responsável legal; contabilidade e cálculo da cota]),
      c(rgb("#2B6CB0"), [Gestor], [Decide a carteira]),
      c(rgb("#2B6CB0"), [Custodiante e auditor], [Guarda os ativos; audita as contas]),
      grid.cell(colspan: 3, seta),
      grid.cell(colspan: 3, c(rgb("#2F855A"), [Fundo de investimento], [Cotistas, patrimônio, carteira de ativos e regulamento])),
    )
  },
  caption: [Estrutura e prestadores de serviços de um fundo de investimento.],
  supplement: [Figura],
)

== Mecânica Detalhada

=== A vida de um aporte

1. *Escolha:* O investidor lê a *lâmina* e o *regulamento* e confirma que o fundo é compatível com seu perfil (suitability) e categoria (varejo, qualificado ou profissional).
2. *Aplicação:* O pedido é feito por meio do distribuidor. O valor é convertido em cotas na data de *cotização* de aplicação, ao *valor da cota daquele dia*.
3. *Gestão:* O gestor aplica os recursos conforme a política; os ativos são marcados a mercado *diariamente*, e a cota é recalculada.
4. *Taxas:* A taxa de administração e de gestão é *provisionada diariamente* e deduzida do PL, de modo que a rentabilidade divulgada já é líquida delas.
5. *Come-cotas:* Em maio e novembro, fundos sujeitos a ele têm o IR antecipado retirado em forma de cotas.
6. *Resgate:* O investidor pede o resgate; ele é *cotizado* em D+0, D+1, D+30 etc., e o dinheiro é pago na data de *liquidação*, conforme o regulamento. O IR é retido na fonte.

=== Prazos de cotização e liquidação

A *cotização* define qual valor de cota será usado; a *liquidação* é o dia em que o dinheiro cai na conta. Exemplo: um fundo com resgate "D+30 de cotização e D+1 de liquidação" paga o dinheiro 31 dias depois, ao valor da cota do dia D+30; esse prazo exige atenção para quem precisa de liquidez.

=== Documentos e transparência

- *Regulamento:* Contrato do fundo; mudanças relevantes exigem assembleia de cotistas.
- *Lâmina de informações essenciais:* Resumo com objetivo, riscos, custos e histórico.
- *Demonstrativo de composição e diversificação da carteira (CDA):* Mostra os ativos do fundo.
- *Informe diário e demonstrações financeiras anuais* auditadas.
- *Código da ANBIMA:* Define a classificação e as regras de boas práticas para os fundos, além das normas da CVM.

=== Investidores e acesso

- *Varejo:* Qualquer pessoa, em fundos destinados ao público em geral.
- *Qualificado:* Em regra, investimentos financeiros acima de R\$ 1 milhão.
- *Profissional:* Em regra, investimentos financeiros acima de R\$ 10 milhões (ou certificações).
- *Conferência (texto consolidado da Resolução CVM 30/2021, publicado pela CVM, nesta sessão):* os arts. 11 e 12 confirmam os limites: *profissional* com investimentos financeiros acima de R\$ 10.000.000 e *qualificado* acima de R\$ 1.000.000, em ambos os casos *com atestado por escrito* (termo próprio), além das categorias por natureza (instituições financeiras, seguradoras, fundos, entre outras) e das pessoas naturais com certificações aprovadas pela CVM, em relação a seus recursos próprios; todo investidor profissional também é qualificado. A resolução trata ainda do dever de verificar a adequação do produto ao perfil do cliente (suitability) e revoga a Instrução CVM 539.
Fundos mais complexos podem ser restritos a essas categorias.

=== Custos

- *Taxa de administração e de gestão:* Percentual anual sobre o PL (a *taxa total* soma as taxas de fundos em que se investe).
- *Taxa de performance:* Por exemplo, 20% do que exceder 100% do CDI, geralmente cobrada semestralmente e com *linha d'água*.
- *Taxas de entrada, saída ou ingresso:* Raras, mas confira.
- *Despesas do fundo:* Auditoria, custódia, corretagem, taxas de fiscalização.
- *Custos implícitos:* Spreads e impostos de negociação dentro da carteira.

=== Tributação dos fundos (visão geral)

- *Fundos abertos de renda fixa e multimercado:* *Come-cotas* em maio e novembro (15% nos fundos de longo prazo, com prazo médio da carteira superior a 365 dias; 20% nos de curto prazo) e *complemento no resgate* até a alíquota da tabela: *longo prazo:* 22,5% (até 180 dias), 20% (181 a 360), 17,5% (361 a 720), 15% (acima de 720); *curto prazo:* 22,5% (até 180 dias) e 20% (acima). *Conferência (texto consolidado da Lei 14.754/2023, publicado pela Câmara dos Deputados, nesta sessão):* o art. 17 fixa a retenção no *último dia útil de maio e de novembro* ou na data da distribuição, amortização ou resgate, se antes; a alíquota é de *15%* como regra geral e de *20%* nos fundos a que se refere o art. 6º da Lei 11.053/2004, com *complemento* no resgate até a alíquota da tabela regressiva; e os arts. 18 e 19 submetem FIP, ETFs (exceto os de renda fixa), FIDC e certos FIAs a *regime específico, sem tributação periódica*. A definição de *curto prazo* está no art. 6º da *Lei 11.053/2004* (texto consolidado, Câmara dos Deputados): fundos cuja carteira de títulos tenha prazo médio *igual ou inferior a 365 dias* (os demais são de longo prazo), com alíquotas de 22,5% e 20% no resgate nessa lei, o que confirma o corte de 365 dias usado no livro.
- *Fundos de ações:* *15% no resgate*, sem come-cotas.
- *FII:* Rendimentos mensais em geral isentos para pessoa física (se cumpridos os requisitos legais); ganho de capital na venda de cotas a *20%*.
- *Fundos fechados, exclusivos e _offshore_:* A *Lei 14.754/2023* passou a prever come-cotas e regras próprias para esses veículos; consulte a norma vigente.
- *IOF:* Incide em resgates com menos de 30 dias em fundos de renda fixa, nas mesmas faixas de outros ativos de renda fixa.

=== Previdência privada

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Característica], [PGBL], [VGBL]),
  [Natureza], [Plano de previdência com benefício fiscal na declaração completa], [Plano de previdência sem dedução; "seguro de vida com cobertura de sobrevivência"],
  [Dedução], [Até 12% da renda bruta anual tributável], [Não há],
  [IR no resgate], [Sobre o valor total (aportes e rendimentos)], [Apenas sobre os rendimentos],
  [Come-cotas], [Não há], [Não há],
  [Para quem], [Quem faz a declaração completa e contribui para a Previdência Social], [Quem usa o modelo simplificado ou já usou o limite do PGBL],
)

*Regimes de tributação:* *progressivo* (tabela do IR da pessoa física, com retenção inicial de 15% e acerto na declaração) ou *regressivo* (alíquota definitiva que cai com o tempo de cada aporte): 35% (até 2 anos), 30% (2 a 4), 25% (4 a 6), 20% (6 a 8), 15% (8 a 10) e 10% (acima de 10 anos). *Conferido no art. 1º da Lei 11.053/2004 (texto consolidado, Câmara dos Deputados, nesta sessão):* essas faixas e alíquotas estão corretas; a opção vale para quem ingressou a partir de 1º/1/2005; o imposto retido é *definitivo*; e o *prazo de acumulação* é o tempo entre o aporte e o pagamento do resgate ou benefício, contado por aporte, na forma disciplinada em ato da Receita e do órgão fiscalizador. Pela *Lei 14.803/2024*, a escolha entre os regimes pode ser feita até o recebimento do benefício ou do primeiro resgate, e não mais só na adesão; feita a escolha, ela é irretratável. *IOF no VGBL:* pelo Decreto 12.499/2025, em 2026 os aportes de uma pessoa que somam mais de R\$ 600 mil no ano pagam 5% sobre o excedente; o PGBL não paga. A Emenda Constitucional 132/2023 retira os seguros do campo do IOF a partir de 2027, o que tende a encerrar essa cobrança; confira a regra na data do aporte. Outras características: *portabilidade* entre planos sem IR, *taxa de administração* e eventual *taxa de carregamento*, e a existência de *fundos de pensão* (previdência fechada) para grupos específicos.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma de origem (a conferir)]),
  [Fundos de investimento (regulação geral)], [Resolução CVM 175/2022 e seus anexos (substituiu a Instrução CVM 555)],
  [Classificação de investidores], [Resolução CVM 30],
  [Tributação de fundos], [Lei 11.033/2004, Lei 14.754/2023 e normas da Receita Federal],
  [FII], [Lei 8.668/1993 e anexos da Resolução CVM 175],
  [Previdência privada aberta e fechada], [Lei Complementar 109/2001; regras da SUSEP, CNSP e PREVIC],
  [Tabela regressiva e dedução do PGBL], [Lei 11.053/2004 e Lei 9.250/1995],
  [Autorregulação e classificação], [Códigos ANBIMA],
)

== Matemática dos Fundos

=== Valor da cota e rentabilidade

O valor da cota é $"Cota" = "PL" / N$, em que $N$ é o número de cotas. A rentabilidade entre dois dias é a variação da cota:
$ R = "Cota"_1 / "Cota"_0 - 1 $
Aportes e resgates não alteram o valor da cota (eles criam ou cancelam cotas ao valor do dia), apenas o PL e o número de cotas. Para $N$ cotas compradas ao valor $c_0$ e resgatadas ao valor $c_1$, o ganho é $N (c_1 - c_0)$.

=== Efeito das taxas: dedução

Se o fundo obtém retorno bruto $r$ ao ano e cobra taxa $f$ ao ano sobre o PL (descontada diariamente), o patrimônio ao fim de um ano fica $(1 + r)(1 - f)$ do inicial, aproximadamente. Portanto o retorno líquido é
$ r_("líq") = (1 + r)(1 - f) - 1 $
Para $r = 10\%$ e $f = 2\%$: $"1,10" times "0,98" - 1 = "7,8"\%$. Em $n$ anos, o capital cresce $((1 + r)(1 - f))^n$: a taxa também se *capitaliza contra* o investidor.

=== Taxa de performance e linha d'água

Com taxa de performance de $p$ sobre o excesso sobre o benchmark $b$, e retorno bruto $r > b$: $"performance" = p (r - b)$ e o retorno após a performance é $r - p (r - b)$. Com a *linha d'água*, só se cobra quando a cota supera o maior valor anterior: se a cota vai de 100 para 90 e depois para 95, *não há cobrança*, pois ainda está abaixo de 100.

=== Come-cotas: o custo da antecipação

O come-cotas *antecipa* o imposto, e o imposto antecipado deixa de render. Suponha retorno semestral $s$ e alíquota $t$: com come-cotas, o fator semestral líquido é $1 + s(1 - t)$ e, em $m$ semestres, $(1 + s(1 - t))^m$. Sem antecipação (imposto só no fim), o fator é $1 + ((1 + s)^m - 1)(1 - t)$. Como $(1 + s(1 - t))^m < 1 + ((1 + s)^m - 1)(1 - t)$ para $m > 1$, o come-cotas sempre deixa o investidor com *menos* dinheiro, pelo efeito dos juros compostos sobre o imposto.

=== Risco e retorno dos fundos

$ "Sharpe" = (R_p - R_f) / sigma_p #h(2em) "Drawdown" = (V_("vale") - V_("pico")) / V_("pico") #h(2em) "Information ratio" = (R_p - R_b) / "TE" $
em que $"TE"$ (_tracking error_) é o desvio-padrão da diferença entre o retorno do fundo e do benchmark. Quanto maior o Sharpe e o *information ratio*, mais retorno por unidade de risco.

=== Benefício fiscal do PGBL

O aporte dedutível reduz a base do IR *hoje*, e o IR incide *no resgate*. Com aporte $A$ dedutível e alíquota marginal $t$: economia imediata $= A times t$. O ganho real vem do *diferimento* (o imposto economizado rende por anos) e de uma eventual alíquota menor no futuro (regime regressivo de 10% após 10 anos, contra 27,5% na ativa).

== Exemplos Graduados

=== Nível 1 — Cotas, aplicação e resgate

O PL de um fundo é *R\$ 12.000.000* e há *8.000.000 cotas*: cota $= "1,50"$. Se o PL sobe para R\$ 12.060.000 sem aportes ou resgates, a cota vai a $"1,5075"$ (*+0,5%*). Você aplica *R\$ 10.000* com a cota a R\$ 2,50: recebe *4.000 cotas*. Um tempo depois, a cota está em R\$ 2,90: o resgate bruto é $4.000 times "2,90" = "R$" 11.600$; o rendimento é R\$ 1.600; em um fundo de longo prazo com permanência acima de 720 dias, o IR é 15% $= 240$ (já descontados eventuais come-cotas); *líquido de R\$ 11.360*.

=== Nível 2 — O peso da taxa de administração

Você aplica *R\$ 100.000* por *20 anos*. O fundo tem retorno bruto de *10% ao ano*. Sem taxa, o capital chegaria a $100.000 times "1,10"^(20) approx "R$" "672.749,99"$. Com taxa de *2% ao ano*, o retorno líquido é *7,8%*, e o capital chega a $100.000 times ("1,078")^(20) approx "R$" "449.133,26"$. A taxa consumiu *R\$ 223.616,73*, ou cerca de *33%* do resultado final: um custo "pequeno" ao ano vira um custo enorme no longo prazo. Por isso, compare fundos pela *taxa total* e pelo retorno *líquido*.

=== Nível 3 — Come-cotas versus imposto no fim

*R\$ 100.000* em um fundo de longo prazo, com retorno bruto de *12% ao ano* durante *10 anos* (retorno semestral de $"1,12"^(1 / 2) - 1 = "5,83"\%$), alíquota de 15% (antes e depois do come-cotas, para simplificar):
- *Com come-cotas semestral:* $100.000 times (1 + "0,0583" times "0,85")^(20) approx "R$" "263.092,05"$.
- *Com imposto só no fim:* $100.000 + (100.000 times "1,12"^(10) - 100.000) times "0,85" approx "R$" "278.997,10"$.
A antecipação custa *R\$ 15.905,05*. É um dos motivos de a previdência e os fundos de ações, *sem come-cotas*, serem atraentes para o longo prazo. Os fundos fechados tinham a mesma vantagem, mas a maioria passou a ter come-cotas com a Lei 14.754/2023.

=== Nível 4 — PGBL, VGBL e regime regressivo

Renda bruta anual de *R\$ 200.000*, aporte de *R\$ 24.000* em PGBL (12%): com alíquota marginal de 27,5%, a economia imediata é de *R\$ 6.600*. Doze anos depois, o saldo é de R\$ 48.000 (por simplicidade, um único aporte e rendimento de 100%); no regime regressivo, com mais de 10 anos, a alíquota é de 10%, e o IR sobre o *total resgatado* seria de R\$ 4.800, contra a economia de R\$ 6.600 recebida no início (que renderia durante esses anos). No VGBL, para um aporte de R\$ 10.000 que vira R\$ 20.000, o IR de 10% incide só sobre o rendimento de R\$ 10.000: *R\$ 1.000*.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição para fundos]),
  [EUA, 1998 — LTCM], [O fundo Long-Term Capital Management, muito alavancado e com apostas de arbitragem, quase quebrou após a crise da Rússia; houve articulação de bancos sob coordenação do banco central de Nova York], [Alavancagem e confiança em modelos geram risco sistêmico],
  [EUA, 2008 — Madoff], [Bernard Madoff operou um esquema de pirâmide de cerca de US\$ 65 bilhões, falsificando extratos], [Verifique custódia independente e auditoria; retorno "estável demais" é sinal de alerta],
  [Brasil, 2023 — Americanas], [A revelação de fraudes contábeis atingiu fundos de crédito privado que tinham posição em debêntures da empresa, com perdas e resgates], [Concentração em um emissor e análise de crédito deficiente podem causar perdas relevantes],
  [Brasil, 2021–2022], [A alta da Selic e dos juros longos fez cotas de FIIs de papel e de tijolo caírem, e muitos fundos de renda fixa de duração longa tiveram perdas], [Duration, juros e risco de preço afetam fundos],
  [Brasil, 2023–2024], [Mudança na tributação de fundos exclusivos e offshore (Lei 14.754/2023)], [Regras tributárias são alteradas; planejamento deve considerar o risco regulatório],
  [Brasil, 2020], [Em março, fundos de renda fixa e multimercados sofreram quedas de curto prazo e resgates com a crise da pandemia; atuação do Banco Central restabeleceu a liquidez], [Liquidez e descasamento entre ativo e passivo importam],
)

Os resumos acima são fatos amplamente noticiados; confira valores e datas em fontes primárias.

== Comparativos e Quando Usar Cada Veículo

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Veículo], [Vantagens], [Riscos], [Quando usar]),
  [Fundo de renda fixa], [Gestão profissional, diversificação em crédito e prazos], [Taxas; come-cotas; perdas em duração longa], [Quem quer delegar, com horizonte conhecido],
  [Fundo de ações], [Diversificação; sem come-cotas (IR de 15%)], [Taxas; gestão ativa pode não bater o índice], [Longo prazo, com tolerância a volatilidade],
  [Multimercado], [Flexibilidade do gestor], [Dispersão de resultado; custo e complexidade], [Diversificação de estratégia, com análise do gestor],
  [ETF], [Custo baixo; negociação em bolsa], [Acompanha o índice, para o bem e para o mal], [Exposição simples e barata],
  [FII], [Renda mensal; diversificação imobiliária], [Oscilação de preço; vacância; juros], [Renda recorrente em carteira],
  [PGBL], [Benefício fiscal na declaração completa], [Imposto sobre o total no resgate; taxas], [Aposentadoria, com renda tributável e declaração completa],
  [VGBL], [Imposto só sobre o rendimento; sucessão (conforme regras)], [Sem dedução; taxas], [Aposentadoria no modelo simplificado ou acima do limite do PGBL],
  [Tesouro e CDB diretos], [Sem taxa de administração; simplicidade], [Menor diversificação em crédito privado e ações], [Quem pode e quer montar a carteira por conta própria],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Critério], [Gestão ativa], [Gestão passiva (indexada)]),
  [Objetivo], [Superar o benchmark], [Replicar o benchmark],
  [Custo], [Mais alto], [Mais baixo],
  [Resultado relativo], [Maioria não supera o índice líquido de custos no longo prazo (estudos internacionais)], [Retorno do mercado menos taxa],
  [Risco principal], [Erro de seleção e de timing], [Risco do mercado inteiro],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Escolher o fundo pelo *melhor retorno do último ano*, sem olhar risco, custo e consistência.
2. Ignorar a *taxa total* e a *taxa de performance*.
3. Esquecer os prazos de cotização e liquidação ao precisar do dinheiro.
4. Comparar o retorno bruto de um fundo com o líquido de IR de outro.
5. Aplicar em um fundo sem entender a política de investimento.
6. Achar que fundos têm garantia do FGC: *não têm*.
7. Pagar taxa de gestão ativa por um fundo que "só segue o CDI".
8. Escolher PGBL ou VGBL e o regime de tributação sem simular.

*Casos-limite*
- *Come-cotas e fundos de ações:* fundos de ações não têm come-cotas; fundos multimercado têm.
- *Fundos com prazo médio da carteira próximo de 365 dias:* a alíquota do come-cotas (15% ou 20%) pode mudar conforme o enquadramento.
- *Troca de classe do fundo:* alterações de política podem mudar a tributação; acompanhe comunicados.
- *Resgate em dia não útil:* a cotização ocorre no dia útil seguinte conforme o regulamento.
- *Fundo fechado:* não há resgate livre; vender a cota na bolsa pode implicar deságio.
- *Fechamento para novos aportes:* o gestor pode fechar o fundo para novos aportes ou limitar resgates em situações extremas, conforme regras do regulamento.
- *Previdência:* a opção pelo regime tributário é irretratável, mas pode esperar até o benefício ou o primeiro resgate (Lei 14.803/2024); não há pressa em escolher na adesão.
- *Rendimento de FII e cotista:* a isenção depende de requisitos (por exemplo, número de cotistas e participação do investidor); confira os critérios.

== Exercícios

*Nível 1 — Básico*
1. O PL de um fundo é R\$ 12.000.000 e há 8.000.000 de cotas. Qual o valor da cota?
2. Você aplica R\$ 10.000 quando a cota vale R\$ 2,50. Quantas cotas recebe?
3. Resgata as cotas da questão 2 quando valem R\$ 2,90, em fundo de longo prazo e prazo acima de 720 dias (IR de 15%). Qual o valor líquido?
4. Diferencie taxa de administração e taxa de performance.
5. Um fundo de longo prazo rendeu R\$ 800 no semestre. Qual o come-cotas?
6. Quem é o gestor e quem é o administrador de um fundo?
7. Qual a diferença de tributação entre PGBL e VGBL?
8. Em regra, a partir de qual patrimônio financeiro alguém é considerado investidor qualificado?

*Nível 2 — Intermediário*
9. Um fundo tem retorno bruto de 10% ao ano e taxa de 2% ao ano. Qual o retorno líquido e o valor final de R\$ 100.000 em 20 anos, em comparação com um fundo sem taxa?
10. Fundo com performance de 20% sobre o excesso sobre o CDI. Retorno bruto de 16%, CDI de 13,65%. Qual o retorno após a performance?
11. R\$ 100.000 em um fundo de longo prazo com retorno bruto de 12% ao ano por 10 anos. Compare o saldo com come-cotas semestral de 15% e com imposto de 15% apenas no fim.
12. Renda bruta de R\$ 200.000 e aporte de 12% em PGBL, alíquota marginal de 27,5%. Qual a economia imediata?
13. Um aporte de R\$ 10.000 em VGBL vira R\$ 20.000 após 12 anos, no regime regressivo. Qual o IR?
14. Um fundo tem retorno de 15%, o CDI é de 13,65% e a volatilidade do fundo é de 3%. Qual o Sharpe?
15. Uma cota de FII custa R\$ 100 e paga R\$ 0,85 por mês. Qual o dividend yield anual simples?
16. Um fundo de ações dá ganho de R\$ 15.000 no resgate. Qual o IR?

*Nível 3 — Avançado*
17. Deduza o retorno líquido de um fundo com retorno bruto $r$ e taxa $f$ ao ano.
18. Um pedido de resgate com cotização em D+30 e liquidação em D+1 foi feito em 2 de março. Em que dia útil se usa a cota e quando o dinheiro cai (aproximadamente)?
19. O fundo A tem retorno de 12% e volatilidade de 10%; o B, 14% e 20%. CDI de 10%. Compare os Sharpes.
20. Um fundo cai de uma cota de 150 para 105. Qual o drawdown e o ganho necessário para recuperar?
21. Uma cota com performance e linha d'água: de 100 para 90 e depois 95. Há cobrança de performance? E se chegar a 104?
22. Mostre, por indução simples, que o come-cotas deixa o saldo menor do que o imposto pago apenas no fim, para dois semestres.

== Gabarito Comentado

*Nível 1*
1. $12.000.000 / 8.000.000 = "R$" "1,50"$.
2. $10.000 / "2,50" = 4.000$ cotas.
3. Bruto $4.000 times "2,90" = 11.600$; rendimento 1.600; IR de 15% $= 240$; *líquido de R\$ 11.360*.
4. A taxa de *administração* é cobrada sempre, sobre o patrimônio; a de *performance* só quando o fundo supera o benchmark (e, em geral, com linha d'água).
5. $15\% times 800 = "R$" 120$ (retidos em cotas).
6. O *gestor* escolhe os ativos; o *administrador* é o responsável legal e cuida dos serviços (contabilidade, cálculo da cota, registro). Muitas vezes são instituições diferentes.
7. No *PGBL*, o IR incide sobre o total resgatado, mas o aporte é dedutível (até 12%); no *VGBL*, o IR incide apenas sobre o rendimento, sem dedução.
8. Em regra, *mais de R\$ 1 milhão* em investimentos financeiros (a norma pode prever outras formas de enquadramento).

*Nível 2*
9. Líquido $= "1,10" times "0,98" - 1 = "7,8"\%$. Valor final $= 100.000 times ("1,078")^(20) approx "R$" "449.133,26"$, contra R\$ 672.749,99 sem taxa; perda de *R\$ 223.616,73*.
10. Performance $= 20\% times (16\% - "13,65"\%) = "0,47"\%$; retorno após performance $= 16\% - "0,47"\% = "15,53"\%$.
11. Com come-cotas: $100.000 times (1 + "0,0583" times "0,85")^(20) approx "263.092,05"$; só no fim: $100.000 + ("310.584,82" - 100.000) times "0,85" approx "278.997,10"$. Diferença de *R\$ 15.905,05* a favor do imposto no fim.
12. Aporte de R\$ 24.000; economia $= 24.000 times "27,5"\% = "R$" 6.600$.
13. Alíquota de 10% (mais de 10 anos) sobre o rendimento de R\$ 10.000 $= "R$" 1.000$.
14. $(15 - "13,65") / 3 = "0,45"$.
15. $"0,85" times 12 / 100 = "10,2"\%$ ao ano (simples).
16. $15\% times 15.000 = "R$" 2.250$.

*Nível 3*
17. Depois de um ano, o PL é $(1 + r)$ do inicial, mas a taxa é descontada continuamente do PL, o que equivale a multiplicar por $(1 - f)$: $1 + r_("líq") = (1 + r)(1 - f)$ e $r_("líq") = (1 + r)(1 - f) - 1$.
18. A cota usada é a do *30º dia* após o pedido (por volta de 1º de abril, no próximo dia útil, se for o caso), e o dinheiro cai no dia útil seguinte (D+1), isto é, por volta de 2 de abril, conforme o calendário de dias úteis.
19. Sharpe A: $(12 - 10) / 10 = "0,20"$; Sharpe B: $(14 - 10) / 20 = "0,20"$. *Empatam*: o B rende mais, mas com o dobro da volatilidade.
20. Drawdown $= (105 - 150) / 150 = -30\%$; ganho necessário $= 1 / "0,70" - 1 approx "42,86"\%$.
21. Com cota em 95, *não há cobrança* (abaixo da linha d'água de 100). Em 104, a performance incide sobre a parte acima de 100 (e do benchmark, conforme o regulamento).
22. Com retorno semestral $s$ e alíquota $t$: com come-cotas, o fator em 2 semestres é $(1 + s(1 - t))^2 = 1 + 2 s (1 - t) + s^2 (1 - t)^2$. Sem antecipação: $1 + (2 s + s^2)(1 - t) = 1 + 2 s (1 - t) + s^2 (1 - t)$. Como $(1 - t)^2 < (1 - t)$ para $0 < t < 1$, o saldo com come-cotas é menor.


== Estudo de Caso Resolvido: Escolhendo entre Três Fundos

*Situação.* CDI de 13,65% ao ano. Três fundos de longo prazo, em uma aplicação de mais de 720 dias, com tributação de 15% (retornos em base anual; ignore o come-cotas para simplificar). *Fundo X (referenciado DI):* retorno bruto de 13,65%, taxa de administração de 0,30%. *Fundo Y (multimercado):* retorno bruto de 16,0%, taxa de administração de 2,0% e *performance de 20% sobre o que superar o CDI*. *Fundo Z (renda fixa crédito privado):* retorno bruto de 15,5%, taxa de 1,0%.

*Passo 1 — Retorno após taxas.* X: $"1,1365" times (1 - "0,003") - 1 = "13,31"\%$. Y: após adm.: $"1,16" times "0,98" - 1 = "13,68"\%$; a performance incide sobre $"13,68"\% - "13,65"\% = "0,03"\%$: $20\% times "0,03"\% approx "0,006"\%$; retorno de 13,67%. Z: $"1,155" times "0,99" - 1 = "14,35"\%$.

*Passo 2 — Retorno após IR de 15%.* X: $"13,31"\% times "0,85" = "11,31"\%$; Y: $"11,62"\%$; Z: $"12,19"\%$. Comparando com um CDB de 100% do CDI no mesmo prazo, também com IR de 15% ($"13,65"\% times "0,85" = "11,60"\%$): X rende *menos* que o CDB (−0,29 ponto, por causa da taxa); Y, quase o mesmo (+0,02 ponto); Z, +0,59 ponto. Compare sempre com a mesma alíquota: usar 17,5% no CDB e 15% no fundo daria uma vantagem falsa ao fundo.

*Passo 3 — Ajuste a risco.* Z tem *risco de crédito* (perdas com calote e marcação a mercado) que X não tem; Y tem *risco de mercado* e depende da gestão: o *excesso* de retorno de Y e Z sobre X (0,3 a 0,9 ponto) deve ser comparado com a *volatilidade, o drawdown máximo, a liquidez* e a *consistência* ao longo do tempo. A *performance mínima* de Y mostra que, após a taxa de 2%, o gestor quase não superou o CDI: o fundo *cobra caro por pouco*.

*Passo 4 — Decisão.* Quem busca *liquidez e simplicidade* com custo baixo pode preferir o X ou diretamente CDB/Tesouro Selic (sem taxa de administração); quem aceita risco de crédito diversificado pode considerar Z, *se* houver diversificação, rating e gestão de qualidade; Y só se o histórico mostrar *retorno ajustado ao risco* superior (Sharpe) *após as taxas*.

*Conclusão.* Taxas e impostos comem o excesso de retorno; compare *líquido, ajustado a risco e à liquidez*, e não só o retorno bruto divulgado.

== Private Equity, Venture Capital e FIDC

=== Capital privado: como funciona

Fundos de *private equity* e *venture capital* compram participações em empresas *não listadas* (os de venture investem em empresas jovens de alto crescimento), em geral estruturados como *fundos fechados* (FIP, no Brasil) com prazo longo, de 8 a 10 anos, sem resgate antecipado. O investidor se compromete com um valor total (*capital comprometido*) e o gestor faz *chamadas de capital* conforme encontra investimentos; as *distribuições* só ocorrem quando as empresas são vendidas (saída por venda estratégica, IPO ou recompra). A remuneração típica é de *taxa de administração sobre o capital comprometido* e *taxa de performance* (carry) de cerca de 20% do lucro acima de um retorno mínimo (hurdle), por exemplo 8% ao ano. Essas condições variam por fundo e devem ser lidas no regulamento.

=== Medidas de retorno: TIR, MOIC e a curva J

Como os fluxos são irregulares, usa-se a *TIR* (taxa interna de retorno) e o *MOIC* (múltiplo do capital investido, $ "MOIC" = "distribuições" / "capital chamado" $). Exemplo: chamadas de R\$ 30, R\$ 30, R\$ 25 e R\$ 10 milhões (total R\$ 95 milhões) nos anos 0 a 3, e distribuições de R\$ 40, R\$ 60, R\$ 80 e R\$ 70 milhões nos anos 6 a 9 (total R\$ 250 milhões). O MOIC bruto é $250 / 95 = "2,63"$ e a TIR bruta é de cerca de *15,9% ao ano*. Descontando um carry de 20% sobre o lucro de R\$ 155 milhões (R\$ 31 milhões, em hipótese simplificada de distribuição proporcional e sem considerar taxas de administração), o MOIC líquido é de $(250 - 31) / 95 = "2,31"$ e a TIR líquida cai para cerca de *13,6% ao ano*. Nos primeiros anos, o retorno medido é *negativo* (curva J), porque as taxas e os investimentos não amadurecidos pesam antes das saídas. Além disso, as avaliações intermediárias são estimativas, sem preço de mercado, e a baixa liquidez exige que o investidor aceite não ter o dinheiro por uma década. No Brasil, a regulamentação dos FIPs e das ofertas está na regulamentação da CVM; confira a norma vigente.

=== FIDC: fundos de direitos creditórios

O *FIDC* compra *recebíveis* (duplicatas, cartões, financiamentos) e financia essa compra com cotas de diferentes riscos: *sênior* (prioridade de pagamento), *mezanino* e *subordinada* (absorve as perdas primeiro, funcionando como colchão). Com uma carteira de R\$ 100 milhões financiada por R\$ 70 milhões de cotas sênior, R\$ 10 milhões de mezanino e R\$ 20 milhões de subordinadas, uma perda de R\$ 8 milhões atinge só a subordinada (que passa a R\$ 12 milhões); uma perda de R\$ 25 milhões zera a subordinada e leva R\$ 5 milhões do mezanino; uma perda de R\$ 35 milhões zera subordinada e mezanino e atinge R\$ 5 milhões da sênior. O índice de subordinação (cotas subordinadas ÷ patrimônio: aqui 20% só com a subordinada e 30% contando o mezanino) indica quanta perda protege os níveis acima. O risco está na *qualidade e na concentração* dos recebíveis, na *inadimplência* e na *fraude*; o investidor deve ler regulamento, política de crédito, lastro e relatórios de gestão, e verificar quem pode adquirir as cotas pela regulamentação vigente.



== Taxa de Performance com Linha d'Água: quando o Gestor Pode Cobrar

=== O mecanismo

Muitos fundos cobram *taxa de performance* (aqui, 20%) sobre o ganho, com *linha d'água* (high-water mark): o gestor só cobra *depois de recuperar perdas anteriores*, isto é, só sobre o que exceder o *maior valor de cota já atingido* (após a taxa). Exemplo simplificado, sem benchmark, com retornos por período antes da taxa de 10%, -5%, 4%, 6%, -3%, 8% e cota inicial de 100:

#tabela(
  columns: (auto, auto, auto, auto, auto, auto),
  header: ([Período], [Retorno bruto], [Cota antes da taxa], [Maior cota anterior (linha d'água)], [Taxa cobrada], [Cota depois da taxa]),
  [1], [10%], [110,00], [100,00], [2,00], [108,00],
  [2], [-5%], [102,60], [108,00], [0,00], [102,60],
  [3], [4%], [106,70], [108,00], [0,00], [106,70],
  [4], [6%], [113,11], [108,00], [1,02], [112,08],
  [5], [-3%], [108,72], [112,08], [0,00], [108,72],
  [6], [8%], [117,42], [112,08], [1,07], [116,35],
)

=== Leitura

A taxa foi cobrada apenas nos períodos em que a cota antes da taxa *superou* a linha d'água: períodos 1, 4, 6. No período 2, a cota *caiu*, e a *recuperação* nos períodos 3 e seguintes não gerou taxa até a cota ultrapassar de novo o patamar anterior. O total cobrado nos seis períodos foi de 4,09, e a cota final do cotista é 116,35. *Sem linha d'água*, cobrando 20% de *cada* ganho de período, o total cobrado seria de 5,81 e a cota final, 114,53: o cotista pagaria *mais do que o ganho líquido* acumulado justificaria. A *periodicidade* da cobrança (a *cristalização*, em geral semestral) e o *benchmark* escolhido alteram muito o resultado; leia o *regulamento* (base de cálculo, benchmark, periodicidade) e compare o *custo total* com o retorno líquido. Os números são ilustrativos; o exemplo é simplificado.


== Resumo e Leituras Recomendadas

#checklist[
  - Fundos são condomínios com cotas; o valor da cota é PL ÷ cotas e a rentabilidade divulgada já é líquida de taxas, mas não de IR.
  - Custos compõem contra você: $(1 + r)(1 - f)$; compare pela taxa total e pelo retorno líquido.
  - Come-cotas (maio e novembro) antecipa IR e reduz o saldo final; fundos de ações e FIIs têm regras próprias.
  - Cotização e liquidação definem quando você tem o dinheiro; fundos não têm garantia do FGC.
  - PGBL deduz aportes (até 12% da renda) e tributa o total; VGBL tributa só o rendimento; tabela regressiva de 35% a 10%.
  - Avalie risco (volatilidade, drawdown, Sharpe), consistência e a política real do fundo, e não só o retorno recente.
]

*Leituras recomendadas*
- BOGLE, John C. _The Little Book of Common Sense Investing_. Wiley.
- BODIE, Zvi; KANE, Alex; MARCUS, Alan. _Investments_. McGraw-Hill.
- LOWENSTEIN, Roger. _Quando os Gênios Falham_ (LTCM). Campus.
- MARKOPOLOS, Harry. _No One Would Listen_ (Madoff). Wiley.
- Resolução CVM 175; Códigos da ANBIMA; sites da CVM, ANBIMA, SUSEP e PREVIC.


// =========================================================================
// CAPITULO: MATEMATICA FINANCEIRA APLICADA
// =========================================================================


= Derivativos

#objetivos(
  [Definir derivativos e descrever termo, futuro, opções, swaps e produtos estruturados.],
  [Calcular o PU do DI futuro, o preço justo de um futuro e o prêmio de uma opção (binomial e Black-Scholes).],
  [Interpretar as gregas e montar estratégias de hedge, renda e especulação com payoff conhecido.],
  [Identificar riscos de margem, alavancagem, contraparte e liquidez, e aprender com casos de perdas.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Especificações de contratos, normas e casos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Tamanhos de contrato, margens e regras mudam; consulte as especificações vigentes da B3.
]

== Contexto e Conceitos

=== O que são e para que servem

*Derivativos* são contratos cujo valor *deriva* de outro ativo ou variável (o *ativo-objeto*): ações, índices, juros, câmbio, commodities ou mesmo clima. Têm três usos: *hedge* (proteção contra variações adversas), *especulação* (apostar na direção do preço, geralmente com alavancagem) e *arbitragem* (explorar diferenças de preço entre mercados). Na economia real, são essenciais: o produtor de soja trava o preço de venda, a empresa com dívida em dólar se protege da alta da moeda, o gestor protege uma carteira de ações em um momento de incerteza.

=== Como surgiram

Contratos a termo existem há séculos: o arroz em Osaka (século XVII) e o trigo em Chicago (século XIX) deram origem às primeiras bolsas de futuros (a *Chicago Board of Trade*, de 1848). Opções negociadas em bolsa surgiram em 1973, com a *Chicago Board Options Exchange* e a publicação do modelo de *Black, Scholes e Merton* no mesmo ano (Nobel de 1997). No Brasil, a *BM&F* (1985) negociava futuros e, depois da fusão com a Bovespa (2008) e da criação da B3 (2017), concentra a negociação de derivativos de ações, índices, juros, câmbio e commodities.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Ativo-objeto (subjacente)], [Ativo ou variável de que o derivativo depende],
  [Posição comprada e vendida], [Quem lucra com a alta; quem lucra com a queda],
  [Termo], [Contrato a prazo, personalizado, sem ajuste diário],
  [Futuro], [Contrato padronizado em bolsa, com ajuste diário],
  [Opção (Call e Put)], [Direito de comprar ou vender a um preço fixo],
  [Titular e lançador], [Comprador e vendedor da opção],
  [Strike e prêmio], [Preço de exercício; preço pago pela opção],
  [Exercício], [Uso do direito pelo titular],
  [Valor intrínseco e de tempo], [Ganho se exercida hoje; valor da possibilidade futura],
  [ITM, ATM e OTM], [No dinheiro, no preço e fora do dinheiro],
  [Swap], [Troca de fluxos entre duas partes],
  [Nocional], [Valor de referência para calcular os fluxos],
  [Margem de garantia], [Depósito exigido para cobrir perdas potenciais],
  [Ajuste diário], [Liquidação diária de ganhos e perdas dos futuros],
  [Chamada de margem], [Exigência de reforço das garantias],
  [Hedge e razão de hedge], [Proteção e proporção entre o derivativo e a posição protegida],
  [Basis], [Diferença entre o preço à vista e o futuro],
  [Volatilidade implícita e histórica], [Volatilidade que justifica o prêmio de mercado; calculada a partir do passado],
  [Gregas], [Sensibilidades do prêmio a preço, tempo, volatilidade e juros],
  [COE], [Certificado de Operações Estruturadas, emitido por bancos],
  [Contraparte central], [Entidade que garante as operações (câmara da B3)],
)

== Mecânica Detalhada

=== Comparativo dos quatro contratos básicos

#tabela(
  columns: (auto, 1fr, 1fr, 1fr, 1fr),
  header: ([Característica], [Termo], [Futuro], [Opção], [Swap]),
  [Local], [Balcão], [Bolsa], [Bolsa ou balcão], [Balcão registrado],
  [Padronização], [Não], [Sim], [Sim (bolsa)], [Não],
  [Obrigação], [Das duas partes], [Das duas partes], [Do lançador; direito do titular], [Das duas partes],
  [Ajuste], [No vencimento], [Diário], [Prêmio na compra; margem do lançador], [Em datas definidas],
  [Risco de contraparte], [Sim], [Praticamente nulo (câmara)], [Nulo na bolsa], [Sim, sem câmara],
  [Custo inicial], [Zero], [Margem], [Prêmio (comprador)], [Zero],
)

=== Mercado futuro: margem e ajuste diário

Um *futuro* tem ativo-objeto, tamanho, vencimento e cotação padronizados. A *câmara da B3* assume o papel de contraparte para comprador e vendedor, o que elimina o risco de que uma das partes não pague. Para operar, o participante deposita *margem de garantia* (dinheiro, títulos públicos e outros ativos aceitos). A cada dia, o contrato é *marcado a mercado*: o lucro é creditado e o prejuízo, debitado em dinheiro (*ajuste diário*). Se a margem cai abaixo do exigido, ocorre a *chamada de margem*; sem reforço, a posição é encerrada.

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Contrato], [Ativo-objeto e tamanho (referência)], [Uso típico]),
  [DI1], [Taxa do CDI acumulada até o vencimento; contrato de R\$ 100.000 no vencimento], [Hedge e aposta em juros; base da curva de juros],
  [DOL e WDO], [Dólar comercial; US\$ 50.000 (cheio) e US\$ 10.000 (mini)], [Hedge cambial],
  [IND e WIN], [Índice Bovespa; R\$ 1,00 por ponto (cheio) e R\$ 0,20 (mini)], [Hedge de carteira de ações],
  [Boi, milho, soja, café], [Commodities agrícolas], [Hedge de produtores e consumidores],
)

Os *meses de vencimento* usam letras: F (jan), G (fev), H (mar), J (abr), K (mai), M (jun), N (jul), Q (ago), U (set), V (out), X (nov), Z (dez). *DI1F28* é o contrato de DI com vencimento em janeiro de 2028.

=== Opções em detalhe

- *Estilos:* Americana (exercício até o vencimento; comum em opções de ações) e europeia (só no vencimento; comum em opções de índice).
- *Vencimento:* Opções de ações vencem na *terceira sexta-feira* do mês.
- *Situação:* A Call está ITM se $S > K$; a Put, se $S < K$.
- *Valor intrínseco e de tempo:* $"Prêmio" = "Intrínseco" + "Tempo"$. O valor de tempo vai a zero no vencimento (o *theta*).
- *Exercício e liquidação:* Na maioria das opções de ações, o exercício implica entrega física (compra ou venda do ativo); as de índice liquidam em dinheiro.
- *Lançamento coberto, a descoberto:* O lançador de Call coberto possui a ação; o descoberto não possui e assume risco potencialmente ilimitado.

=== Fatores do prêmio

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Fator], [Call], [Put]),
  [Preço do ativo sobe], [Prêmio sobe], [Prêmio cai],
  [Strike mais alto], [Prêmio cai], [Prêmio sobe],
  [Mais tempo], [Prêmio sobe], [Prêmio sobe (em geral)],
  [Volatilidade maior], [Prêmio sobe], [Prêmio sobe],
  [Juros mais altos], [Prêmio sobe], [Prêmio cai],
  [Dividendos esperados], [Prêmio cai], [Prêmio sobe],
)

=== Swaps, termo e produtos estruturados

- *Swaps:* Trocam fluxos como *CDI × prefixado* ou *CDI × variação cambial + cupom*. São registrados na B3 e usados por empresas e bancos para converter dívidas e gerir risco. Sem câmara, há *risco de contraparte*.
- *Termo:* Contrato bilateral com liquidação no vencimento.
- *COE:* Combina renda fixa e derivativos; pode ter capital protegido ou não; *não conta com o FGC*.
- *Opções flexíveis e derivativos de balcão:* Permitem personalizar strike, prazo e ativo, com maior risco de crédito e menor liquidez.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou fonte (a conferir)]),
  [Registro obrigatório de derivativos de balcão], [Normas do CMN e do Banco Central; registro na B3 ou em entidade autorizada],
  [Contratos futuros e de opções], [Regulamentos e especificações da B3, aprovados pela CVM],
  [Derivativos em fundos de investimento], [Resolução CVM 175 e anexos],
  [Hedge accounting], [Pronunciamentos do CPC (alinhados às IFRS)],
  [Câmara e margem], [Regulamentos da câmara de compensação da B3],
  [COE], [Resoluções do CMN e do BCB; regras da CVM],
)

== Matemática dos Derivativos

=== DI futuro: PU e sensibilidade

O PU de um DI é o valor presente de R\$ 100.000 à taxa negociada:
$ "PU" = 100.000 / (1 + i)^("du" / 252) $
Com $i = "13,70"\%$ e 300 dias úteis, $"PU" = "85.825,93"$; a $"13,71"\%$, $"85.816,94"$. A variação de um centésimo de ponto percentual na taxa altera o PU em cerca de *R\$ 8,99 por contrato* (*DV01*). O DI é negociado em *taxa*: quem *compra* DI fica comprado em taxa e lucra quando a taxa sobe (o PU cai); quem *vende* lucra quando a taxa cai. Em termos de PU, as pontas se invertem: comprar taxa equivale a vender PU.

=== Preço justo de um futuro

Para um ativo que não paga renda e custa $r$ ao ano para ser carregado, o futuro com prazo $T$ vale $F = S (1 + r)^T$. Para o dólar, vale a *paridade coberta de juros*:
$ F = S times ((1 + r_("BRL")) / (1 + r_("USD")))^T $
Se $F$ estiver acima do valor teórico, vende-se o futuro e compra-se o ativo (arbitragem de cash and carry), até a diferença desaparecer.

=== Opções: payoff no vencimento

Para uma Call comprada, o resultado por unidade é $max(S_T - K, 0) - C$; para uma Put comprada, $max(K - S_T, 0) - P$. Para o lançador, o sinal se inverte. O *ponto de equilíbrio* da Call é $K + C$; o da Put, $K - P$.

=== Paridade put-call

Para opções europeias sobre um ativo sem dividendos, uma carteira com Call comprada e Put vendida (mesmo strike $K$ e prazo $T$) tem o payoff de uma posição comprada no ativo financiada ao valor $K$: $C - P = S - K e^(-r T)$. Se a relação for violada, há arbitragem.

=== Modelo binomial de um período

Seja $S$ o preço atual; no próximo período, vale $S u$ (alta) ou $S d$ (queda); a taxa livre de risco por período é $r$. Uma carteira que replica a opção elimina o risco; o preço da opção é o *valor esperado descontado sob a probabilidade neutra ao risco* $q$:
$ q = (1 + r - d) / (u - d) #h(2em) C = (q times C_u + (1 - q) times C_d) / (1 + r) $
Com $S = 30$, $K = 30$, $u = "1,10"$, $d = "0,90"$ e $r = "2,5"\%$: $q = "0,625"$; $C_u = 3$, $C_d = 0$; $C = "0,625" times 3 / "1,025" = "1,83"$. Com muitos períodos, o modelo converge para Black-Scholes.

=== Black-Scholes

Para uma Call europeia sobre ativo sem dividendos:
$ C = S N(d_1) - K e^(-r T) N(d_2) #h(2em) d_1 = (ln(S / K) + (r + sigma^2 / 2) T) / (sigma sqrt(T)) #h(2em) d_2 = d_1 - sigma sqrt(T) $
em que $r$ é a taxa contínua, $sigma$ a volatilidade, $T$ o prazo em anos e $N(dot)$ a distribuição normal acumulada. A Put segue da paridade.

#exemplo(title: "Exemplo Prático — Prêmio e Gregas")[
  Ação a *R\$ 30*, strike *R\$ 30*, $r = 10\%$, $sigma = 30\%$, $T = "0,25"$: $d_1 = "0,2417"$, $d_2 = "0,0917"$; *Call* $= "2,17"$ e *Put* $= "1,43"$ (paridade: $"2,17" - "1,43" = "0,74" = 30 - "29,26"$).
  - *Delta* da Call $= N(d_1) = "0,5955"$; da Put, $-"0,4045"$.
  - *Gama* $= n(d_1) / (S sigma sqrt(T)) = "0,0861"$.
  - *Vega* $= S n(d_1) sqrt(T) / 100 = "0,0581"$ por ponto de volatilidade.
  - *Teta* $approx -"0,0139"$ por dia; *Rô* $approx "0,0392"$ por ponto de juros.
]

=== Volatilidade implícita

Dado o prêmio de mercado, a volatilidade que reproduz o preço no modelo é a *volatilidade implícita*. Para uma Call de R\$ 2,60 com os mesmos parâmetros, $sigma approx "37,4"\%$: o mercado precifica mais risco que os 30% do modelo original. Ela é a "linguagem" em que se cotam opções.

=== Hedge com futuros: razão de hedge

Para proteger uma carteira de valor $V$ e beta $beta$ em relação ao índice, vende-se $N = beta V / (F times m)$ contratos, em que $F$ é o nível do índice e $m$ o multiplicador por ponto. Com carteira de R\$ 1.000.000, $beta = "1,2"$, Ibovespa futuro a 130.000 pontos e multiplicador de R\$ 1,00: $N = "1,2" times 1.000.000 / 130.000 approx 9$ contratos. Para o dólar, exportador com US\$ 1.000.000 a receber vende $1.000.000 / 50.000 = 20$ contratos DOL.

=== Swap CDI × prefixado

Em um swap de nocional $N$, a parte que *paga prefixado* $p$ e *recebe CDI* acumulado $c$ tem resultado $N (c - p)$. Com nocional de R\$ 10 milhões, prefixado de 13,00% e CDI acumulado de 13,65% em um ano, quem paga pré e recebe CDI ganha $10.000.000 times "0,0065" = "R$" 65.000$.

== Exemplos Graduados

=== Nível 1 — Payoff de Call e Put

Call comprada de strike R\$ 30 e prêmio de R\$ 2: ação a R\$ 36 dá lucro de R\$ 4; a R\$ 32, resultado zero; a R\$ 28, perda máxima de R\$ 2. Put comprada de strike R\$ 30 e prêmio de R\$ 1,50: ação a R\$ 25 dá lucro de R\$ 3,50; acima de R\$ 30, perda de R\$ 1,50.

=== Nível 2 — Hedge e DI

Uma empresa tem *dívida de R\$ 10 milhões a CDI + 1%* e teme alta de juros. Ela *compra taxa no DI futuro* (ou contrata swap em que paga prefixado e recebe CDI): se o CDI subir, perde na dívida e ganha no derivativo. O *exportador* com receita de US\$ 1.000.000 em seis meses vende 20 contratos de dólar; se o dólar cair, perde na receita e ganha nos futuros; se subir, o contrário: o resultado fica em torno do preço travado.

=== Nível 3 — Estratégias com opções

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Estratégia], [Montagem e números (ação a R\$ 30)], [Resultado]),
  [Venda coberta], [Possui a ação e vende Call de strike 33 por R\$ 1,20], [Ganho máximo R\$ 4,20 (3 de valorização + prêmio); equilíbrio a R\$ 28,80; perda se cair abaixo],
  [Compra protegida], [Possui a ação e compra Put de strike 30 por R\$ 1,43], [Perda máxima R\$ 1,43; equilíbrio a R\$ 31,43],
  [Collar], [Ação + compra de Put (30) + venda de Call (33)], [Perda e ganho limitados; custo próximo de zero],
  [Trava de alta], [Compra Call 28 por 3,00; vende Call 32 por 1,20], [Custo 1,80; ganho máximo 2,20; equilíbrio 29,80],
  [Straddle], [Compra Call e Put de strike 30 (prêmios 2,17 e 1,43)], [Custo 3,59; lucra abaixo de 26,41 e acima de 33,59],
)

#figure(
  graf-linhas(
    series: (
      ([Straddle (compra Call e Put, strike 30)], rgb("#2B6CB0"), ((20, 6.41), (30, -3.59), (40, 6.41))),
      ([Venda coberta (ação + venda de Call 33)], rgb("#C53030"), ((20, -8.8), (28.8, 0), (33, 4.2), (40, 4.2))),
    ),
    xmin: 20, xmax: 40, ymin: -10, ymax: 8,
    xticks: range(20, 41, step: 5).map(v => (v, str(v))),
    yticks: ((-10, "−10"), (-6, "−6"), (-2, "−2"), (0, "0"), (2, "2"), (4, "4"), (8, "8")),
    xlabel: [Preço da ação no vencimento (R\$)],
    ylabel: [Resultado por ação (R\$)],
  ),
  caption: [O straddle aposta em movimento forte; a venda coberta gera renda, mas limita o ganho e mantém o risco de queda.],
  supplement: [Figura],
)

=== Nível 4 — Um caso de risco: margem e alavancagem

Um investidor deposita *R\$ 20.000* de margem e compra 2 contratos de dólar cheio (US\$ 100.000 de exposição, ou R\$ 500.000 com dólar a R\$ 5,00). Se o dólar cair 3% (R\$ 0,15), o prejuízo diário é de $100.000 times "0,15" = "R$" 15.000$: *75% da margem em um dia*. Uma nova queda de 1% o obriga a depositar mais ou ter a posição encerrada. A alavancagem de 25 vezes ($500.000 / 20.000$) transforma pequenas oscilações em perdas grandes; a mesma lógica vale para os ganhos.

== Tópico Avançado: Derivativos Exóticos e Estruturados

Além das opções "de baunilha" (_vanilla_), existem derivativos com payoffs mais complexos, em geral negociados no balcão, com *preços dados por modelos* e *liquidez menor*.

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Tipo], [Payoff], [Observação]),
  [Digital (binária) cash-or-nothing], [Paga um valor fixo se $S_T > K$], [Preço: $e^(-r T) N(d_2)$ por unidade],
  [Digital asset-or-nothing], [Entrega o ativo se $S_T > K$], [Preço: $S N(d_1)$],
  [Barreira (knock-in e knock-out)], [A opção passa a existir (ou deixa de existir) se o preço tocar uma barreira], [Mais barata que a vanilla; risco de _gap_ na barreira],
  [Asiática], [Payoff sobre a *média* do preço no período], [Menor volatilidade efetiva; mais barata],
  [Lookback], [Usa o máximo ou o mínimo do período], [Mais cara; "arrependimento zero"],
  [Composta e _forward start_], [Opção sobre opção; opção que começa no futuro], [Estruturas de tesouraria],
  [Swaption, cap, floor e collar de juros], [Opções sobre swaps e taxas de juros], [Hedge de dívida pós-fixada],
  [CDS (credit default swap)], [O comprador paga um spread; recebe $(1 - R) times N$ no evento de crédito], [Proteção contra calote; negociado no balcão],
  [Total return swap], [Troca o retorno total de um ativo por uma taxa], [Alavancagem; caso Archegos (2021)],
  [Swap de variância], [Paga a diferença entre variância realizada e contratada], [Aposta em volatilidade],
  [Autocall e notas estruturadas], [Resgate antecipado se o ativo atingir um nível; cupom condicional], [Embutidas em COEs; risco de perda do capital],
)

*Exemplo numérico (parâmetros do capítulo: $S = K = 30$, $r = 10\%$, $sigma = 30\%$, $T = "0,25"$).* Uma *opção digital de caixa* que paga R\$ 1 se $S_T > 30$ vale $e^(-"0,025") N(d_2) = "0,9753" times "0,5365" = "R$" "0,52"$: a probabilidade neutra ao risco de exercício, descontada. A *asset-or-nothing* vale $30 times "0,5955" = "R$" "17,86"$. Pela decomposição, uma Call vanilla é a asset-or-nothing menos $K$ vezes a cash-or-nothing: $"17,86" - 30 times "0,5233" = "2,17"$ (confere com o preço da Call). Para uma *asiática* de média aritmética, uma aproximação usa volatilidade efetiva menor, cerca de $sigma / sqrt(3) = "17,3"\%$, o que reduz o prêmio. Para uma *barreira*, a *paridade entrada-saída* (_in-out parity_): $"Call vanilla" = "Knock-in" + "Knock-out"$ (com a mesma barreira).

*CDS:* comprador de proteção de R\$ 10 milhões a um spread de 200 pontos-base paga $"0,02" times 10.000.000 = 200.000$ ao ano; se ocorrer um evento de crédito e a *recuperação* for de 40%, recebe $(1 - "0,40") times 10.000.000 = "R$" 6.000.000$. O spread aproxima a *perda esperada anual*: $"PD" times "LGD" approx 2\%$, com $"LGD" = 60\%$, implica $"PD" approx "3,3"\%$ ao ano.

*Riscos:* *risco de modelo* (a precificação depende de hipóteses sobre volatilidade e comportamento do preço), *risco de gap na barreira*, *iliquidez*, *marcação a modelo* (preços de balcão) e *risco de contraparte*. Casos como a quebra de produtos de volatilidade (2018) e o _Archegos_ (2021) mostram que a *complexidade amplia o risco* quando não compreendida.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [1994 — Orange County (EUA)], [O condado perdeu cerca de US\$ 1,7 bilhão com derivativos de juros e alavancagem em títulos], [Alavancagem com juros em alta destrói patrimônio público],
  [1995 — Barings], [Um operador em Cingapura escondeu perdas em futuros do índice Nikkei, e o banco centenário quebrou], [Controles internos e segregação de funções são vitais],
  [1998 — LTCM], [Fundo muito alavancado em arbitragens quase quebrou após a crise da Rússia e foi socorrido por bancos], [Modelos falham em crises; correlações mudam],
  [2008 — Sadia e Aracruz (Brasil)], [Empresas perderam bilhões de reais com derivativos cambiais quando o dólar disparou], [Hedge mal calibrado vira especulação; entenda os cenários extremos],
  [2008 — Société Générale], [Um operador acumulou posições fraudulentas e causou prejuízo de cerca de 4,9 bilhões de euros], [Risco operacional e fraude em derivativos],
  [2012 — Knight Capital], [Falha de software executou ordens indevidas e gerou prejuízo de cerca de US\$ 440 milhões em 45 minutos], [Risco tecnológico e de modelo],
  [2018 — Produtos de volatilidade], [Um produto inverso atrelado ao VIX perdeu quase todo o valor em um dia], [Produtos complexos podem ter perda total em eventos extremos],
)

Os resumos acima são fatos amplamente noticiados; confira valores e datas em fontes primárias.

== Comparativos e Quando Usar Cada Instrumento

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Objetivo], [Instrumento comum], [Vantagem], [Cuidado]),
  [Proteger carteira de ações], [Put, collar ou venda de futuro de índice], [Limita perda; flexibilidade], [Custo do prêmio; hedge imperfeito (beta)],
  [Travar câmbio de uma receita ou dívida], [Dólar futuro, termo ou swap], [Previsibilidade do caixa], [Abre mão do ganho em cenário favorável; margem],
  [Travar custo de juros], [DI futuro ou swap], [Converte pós em pré (ou o inverso)], [Marcação a mercado e margem],
  [Gerar renda em carteira], [Venda coberta], [Prêmio recebido], [Limita ganhos; não protege quedas fortes],
  [Apostar em volatilidade], [Straddle], [Lucra com movimento em qualquer direção], [Custo alto; perda se o mercado ficar parado],
  [Exposição alavancada], [Futuros e opções], [Pouco capital], [Perda pode superar o capital],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Aspecto], [Hedge], [Especulação]),
  [Objetivo], [Reduzir risco existente], [Assumir risco para lucrar],
  [Resultado esperado], [Estabilizar o fluxo de caixa], [Retorno maior, com risco maior],
  [Quem usa], [Empresas, produtores, gestores], [Operadores e investidores com apetite],
  [Risco principal], [Descasamento entre hedge e posição], [Alavancagem e perda total do capital],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Operar derivativos sem entender a *alavancagem*: o prejuízo pode superar o capital depositado.
2. Comprar opções muito OTM por serem "baratas": a maioria vira pó.
3. Vender opções *descobertas*, sobretudo Calls, sem limite de perda.
4. Esquecer da *chamada de margem* em dias de forte volatilidade.
5. Tratar o hedge como especulação disfarçada (volume maior que a exposição real).
6. Achar que Black-Scholes prevê preços; é um modelo com premissas.
7. Comparar prêmios sem considerar a volatilidade implícita e o prazo.
8. Ignorar o risco de contraparte em operações de balcão.

*Casos-limite*
- *Exercício antecipado e dividendos:* a data de ex-dividendo pode antecipar o exercício de Calls americanas.
- *Liquidez:* opções e vencimentos pouco negociados têm spreads grandes; encerrar a posição pode custar caro.
- *Ajuste por eventos corporativos:* desdobramentos e bonificações alteram strike e quantidade.
- *Vencimento em feriado:* o vencimento é antecipado ou postergado conforme o calendário.
- *Hedge imperfeito:* o beta da carteira muda e o hedge precisa ser reajustado.
- *Basis:* o futuro e o ativo podem divergir antes do vencimento.
- *Marcação a mercado de swaps:* o valor pode ser muito diferente do nocional.

== Exercícios

*Nível 1 — Básico*
1. Qual a diferença entre contrato a termo e contrato futuro?
2. Qual o resultado de uma Call de strike R\$ 30 e prêmio de R\$ 2 se a ação for a R\$ 36? E a R\$ 28?
3. O que significa *DI1F28*?
4. Qual o equilíbrio de uma Put comprada de strike R\$ 30 e prêmio de R\$ 1,50?
5. Qual o papel da câmara de compensação em um futuro?
6. Diferencie opção americana e europeia.
7. O que é ajuste diário?
8. Quem corre risco ilimitado: o titular ou o lançador descoberto de uma Call?

*Nível 2 — Intermediário*
9. Calcule o PU do DI com taxa de 12,50% e 126 dias úteis.
10. Qual o valor teórico do dólar futuro de 1 ano com dólar a R\$ 5,00, juros de 13,7% em reais e 4,5% em dólares?
11. Trava de alta: compra de Call 28 (R\$ 3,00) e venda de Call 32 (R\$ 1,20). Custo, ganho máximo, perda máxima e equilíbrio.
12. Venda coberta de Call 33 por R\$ 1,20 sobre ação comprada a R\$ 30. Ganho máximo e equilíbrio.
13. Com $C = "2,17"$, $S = 30$, $K = 30$, $r = 10\%$, $T = "0,25"$, calcule a Put pela paridade.
14. Binomial: $S = 30$, $K = 30$, $u = "1,10"$, $d = "0,90"$, $r = "2,5"\%$. Calcule $q$ e a Call.
15. Hedge: carteira de R\$ 1.000.000 com beta de 1,2; Ibovespa futuro a 130.000 pontos (R\$ 1,00 por ponto). Quantos contratos vender?
16. Swap: nocional de R\$ 10 milhões; paga 13,00% prefixado e recebe CDI de 13,65% em um ano. Resultado?

*Nível 3 — Avançado*
17. Deduza o preço da opção no modelo binomial por replicação (carteira com $Delta$ ações e dívida).
18. Interprete as gregas de uma Call ATM com delta de 0,60, gama de 0,086, teta de −0,014 e vega de 0,058.
19. Straddle com strike 30 e prêmios totais de R\$ 3,59. Calcule os pontos de equilíbrio.
20. Um investidor deposita R\$ 20.000 e compra 2 contratos de dólar cheio com dólar a R\$ 5,00. Qual a alavancagem e o prejuízo se o dólar cair R\$ 0,15?
21. Explique como uma empresa converte uma dívida pós-fixada em prefixada com derivativos.
22. Por que a volatilidade implícita é chamada de "preço" das opções?

== Gabarito Comentado

*Nível 1*
1. O *termo* é bilateral, personalizado, sem ajuste diário e com risco de contraparte; o *futuro* é padronizado, negociado em bolsa, com ajuste diário e câmara como contraparte.
2. A R\$ 36: $36 - 30 - 2 = "R$" 4$; a R\$ 28: não exerce e perde o *prêmio de R\$ 2*.
3. Contrato de *DI com vencimento em janeiro de 2028* (F = janeiro).
4. $K - P = 30 - "1,50" = "R$" "28,50"$.
5. É *contraparte central*: assume o risco entre comprador e vendedor e exige margem.
6. Americana: exercício até o vencimento; europeia: só no vencimento.
7. Apuração e liquidação diária dos ganhos e perdas dos futuros.
8. O *lançador descoberto* de Call (perda potencial ilimitada); o titular perde no máximo o prêmio.

*Nível 2*
9. $100.000 / "1,125"^("0,5") = "R$" "94.280,90"$.
10. $"5,00" times "1,137" / "1,045" = "R$" "5,44"$.
11. Custo *R\$ 1,80*; perda máxima *R\$ 1,80*; ganho máximo $(32 - 28) - "1,80" = "R$" "2,20"$; equilíbrio *R\$ 29,80*.
12. Ganho máximo $(33 - 30) + "1,20" = "R$" "4,20"$; equilíbrio $30 - "1,20" = "R$" "28,80"$.
13. $P = C - S + K e^(-r T) = "2,17" - 30 + "29,26" = "R$" "1,43"$.
14. $q = ("1,025" - "0,90") / "0,20" = "0,625"$; $C = "0,625" times 3 / "1,025" = "R$" "1,83"$.
15. $N = "1,2" times 1.000.000 / 130.000 = "9,2"$, isto é, cerca de *9 contratos vendidos*.
16. $10.000.000 times ("0,1365" - "0,13") = "R$" 65.000$ a favor de quem recebe CDI.

*Nível 3*
17. Monte uma carteira com $Delta$ ações e dívida $B$ que replica o payoff da Call: $Delta S u + B (1 + r) = C_u$ e $Delta S d + B (1 + r) = C_d$. Subtraindo, $Delta = (C_u - C_d) / (S (u - d))$. O valor da Call é $Delta S + B$ (aqui $B < 0$: é o dinheiro tomado emprestado), o que leva à fórmula com probabilidade neutra ao risco.
18. *Delta 0,60:* o prêmio sobe cerca de R\$ 0,60 por R\$ 1 na ação; *gama 0,086:* o delta sobe 0,086 por R\$ 1; *teta:* perde cerca de R\$ 0,014 por dia pelo tempo; *vega 0,058:* ganha R\$ 0,058 por ponto de volatilidade.
19. Equilíbrios: $30 - "3,59" = "26,41"$ e $30 + "3,59" = "33,59"$.
20. Exposição de R\$ 500.000 sobre R\$ 20.000: *alavancagem de 25 vezes*; prejuízo $100.000 times "0,15" = "R$" 15.000$ (75% da margem).
21. Dívida a CDI + spread: compra-se taxa no DI futuro (posição que ganha com a alta dos juros) ou contrata-se swap em que paga prefixado e recebe CDI; o CDI recebido compensa o pago na dívida, e resta o custo prefixado.
22. Porque, dado o modelo, o prêmio de mercado corresponde a uma única volatilidade; cotar a volatilidade é cotar o preço, e compara-se entre opções de strikes e prazos diferentes.


== Mercado a Termo, Volatilidade Implícita e o Sorriso de Volatilidade

=== Mercado a termo de ações

No *mercado a termo*, comprador e vendedor combinam hoje a compra e a venda de um ativo em data futura por um *preço a termo*, que embute os juros do período. Para uma ação à vista de R\$ 20,00, com 63 dias úteis até a data de vencimento e taxa de 14,65% ao ano (ilustrativa), o preço a termo teórico é $20 times "1,1465"^(63/252) = "R$" "20,70"$, isto é, um prêmio de cerca de *3,48%* sobre o preço à vista no período. Para o comprador a termo, a operação funciona como uma *compra financiada*: ele paga só no vencimento e assume o risco de preço e de crédito da contraparte, mitigado por garantias. As regras de operação, liquidação e tributação do termo estão no regulamento da B3 e na legislação tributária; confira-as.

=== Volatilidade implícita

A *volatilidade implícita* é a volatilidade $sigma$ que, inserida no modelo de Black-Scholes, reproduz o *preço de mercado* da opção; não é observável diretamente, é inferida (resolvendo $"BS"(sigma) = "preço"$ por busca numérica). Exemplo: uma opção de compra no dinheiro (preço do ativo e de exercício de R\$ 100, 3 meses, juros de 10% ao ano) vale R\$ 5,30 com volatilidade de 20% e R\$ 7,22 com 30%. Se o mercado negocia essa opção a *R\$ 5,60*, a volatilidade implícita é de cerca de *21,6%*. Assim, o preço da opção é, em essência, uma *cotação de volatilidade*: comprar uma opção é comprar volatilidade, e a implícita resume as expectativas do mercado sobre o risco futuro (o índice VIX, nos Estados Unidos, é uma medida desse tipo).

=== O sorriso (ou *skew*) de volatilidade

Se Black-Scholes fosse exato, a volatilidade implícita seria a mesma para todos os preços de exercício. Na prática ela varia: em mercados de ações, opções de venda fora do dinheiro têm volatilidade implícita *maior* (demanda por proteção contra quedas), o que produz um *skew* (inclinação) ou *sorriso*. Exemplo ilustrativo, com o ativo a R\$ 100 e prazo de 3 meses: a put de exercício R\$ 90 com volatilidade de 30% custa *R\$ 1,49*; a opção de exercício R\$ 100 a 25% custa *R\$ 6,25* (call); a call de exercício R\$ 110 a 23% custa *R\$ 1,97*. O padrão mostra que o mercado precifica caudas gordas e assimetria, que o modelo de volatilidade constante não captura, e por isso se usam *superfícies de volatilidade* (por exercício e por prazo) e modelos com volatilidade estocástica ou saltos. Os valores são ilustrativos, não correspondem a nenhum ativo real.

=== O que o operador deve saber

A *volatilidade implícita* tende a ser comparada à *realizada*: comprar opções quando a implícita está baixa em relação à histórica ou à esperada, e vender quando está alta, é uma lógica comum, mas tem risco (venda de volatilidade perde muito em eventos extremos). Outro cuidado é o *vega*: a posição ganha ou perde valor conforme a volatilidade muda, independentemente do preço do ativo.

== Hedge Dinâmico: Delta-Hedging, Gama e Theta na Prática

=== O que é delta-hedge

Quem *vende* opções e quer eliminar o risco direcional compra (ou vende) o ativo-objeto na quantidade dada pelo *delta*: $Delta$ mede quanto o preço da opção varia por unidade de variação do ativo. Considere uma call de exercício R\$ 100, ativo a R\$ 100, prazo de 3 meses, juros de 10% e volatilidade de 25%. Pelo modelo de Black-Scholes, o prêmio é *R\$ 6,25*, o delta é *0,604* e o *gama* (variação do delta por real de variação do ativo) é *0,0308*. Um operador vendeu 1.000 calls e compra $"0,604" times 1.000 = 604$ ações para ficar *delta-neutro*.

=== O erro do hedge: o gama

O delta muda quando o preço muda, e o hedge deixa de ser perfeito. Se o ativo sobe R\$ 2 (para R\$ 102), a posição vendida em opções perde cerca de *R\$ 1.267* e as 604 ações ganham *R\$ 1.207*: saldo de *−R\$ 60*, próximo da aproximação $-1/2 times Gamma times q times (Delta S)^2 = -1/2 times "0,0308" times 1.000 times 4 = -"R$" "61,7"$. Se o ativo cai R\$ 2, o saldo é de cerca de −R\$ 63. Para movimentos de R\$ 5, o saldo vai a cerca de *−R\$ 362* (alta) e *−R\$ 401* (queda). O vendedor de opções é *vendido em gama*: perde nos movimentos grandes, em qualquer direção, e ganha se o ativo ficar parado. Para se proteger, o operador *reajusta o hedge* com frequência (o que gera custos de transação) ou compra outras opções para neutralizar o gama.

=== O pagamento do tempo: theta

O vendedor de opção recebe o *decaimento temporal* (theta): se o ativo não se mexe, a opção perde valor com o passar dos dias. No exemplo, um dia a menos faz as 1.000 calls vendidas valerem cerca de *R\$ 41* a menos, ganho para o vendedor. O *equilíbrio* é o coração do negócio: o ganho de theta compensa o custo do gama se a volatilidade *realizada* for igual à *implícita*; se o ativo se mexer mais que o implícito, o vendedor perde; se menos, ganha. Por isso vender opções é, em essência, *vender volatilidade*.

=== Futuros e a convergência da base

A *base* é a diferença entre o preço à vista e o futuro. No vencimento, a base converge a zero (futuro igual ao à vista). Para hedge com futuros, o risco residual é o *risco de base*: a base pode variar antes do vencimento, e o hedge protege contra o nível do preço, não contra a variação da base. Hedgers com ativo distinto do contrato (por exemplo, boi de uma região contra o contrato de referência) têm risco de base maior.

== Exercícios Complementares: Delta-Hedge

1. Um operador vendeu 500 calls de delta 0,55. Quantas ações deve comprar para ficar delta-neutro? *Resposta:* $500 times "0,55" = 275$ ações. Se o gama for positivo para quem comprou a opção, o vendedor é *vendido em gama* e perde em movimentos grandes.

== Estudo de Caso Resolvido: Collar para Proteger uma Posição

*Situação.* Um investidor tem *10.000 ações* a *R\$ 30,00* (R\$ 300.000) e teme uma queda nos próximos 3 meses, mas não quer vender (por razões fiscais e de longo prazo). Ele monta um *collar*: *compra uma Put de strike R\$ 28,00 por R\$ 0,90* e *vende uma Call de strike R\$ 34,00 por R\$ 0,80*. O custo líquido é de $"0,90" - "0,80" = "0,10"$ por ação (R\$ 1.000 no total).

*Passo 1 — Payoff por ação no vencimento.* O valor da posição (ação mais put menos call, líquido do custo) é $V = S + max(28 - S, 0) - max(S - 34, 0) - "0,10"$.

#tabela(
  columns: (auto, auto, auto, auto, auto),
  header: ([Preço no vencimento (R\$)], [Valor com collar (R\$)], [Variação com collar], [Variação sem hedge], [Resultado total com collar (R\$)]),
  [20], [27,90], [−7,0%], [−33,3%], [−21.000],
  [25], [27,90], [−7,0%], [−16,7%], [−21.000],
  [28], [27,90], [−7,0%], [−6,7%], [−21.000],
  [30], [29,90], [−0,3%], [0,0%], [−1.000],
  [34], [33,90], [+13,0%], [+13,3%], [+39.000],
  [40], [33,90], [+13,0%], [+33,3%], [+39.000],
)

*Passo 2 — Interpretação.* A perda máxima fica em *7%* (R\$ 21.000), qualquer que seja a queda; o ganho máximo fica em *13%* (R\$ 39.000), qualquer que seja a alta. O investidor *troca o ganho acima de R\$ 34 pela proteção abaixo de R\$ 28*, com custo quase zero. O ponto de equilíbrio é R\$ 30,10 (preço inicial mais o custo líquido).

*Passo 3 — Riscos e custos.* *Custo de oportunidade:* em uma alta forte (a R\$ 40), abre-se mão de R\$ 6,10 por ação em ganho (R\$ 61.000). *Exercício antecipado:* a Call vendida pode ser exercida antes do vencimento, perto de dividendos. *Tributação:* o prêmio da Call vendida e o resultado da Put são operações de renda variável, com IR próprio. *Liquidez e spread:* opções pouco líquidas têm spreads grandes, o que encarece a montagem.

*Passo 4 — Ajustes.* Um *collar de custo zero* escolhe o strike da Call para que o prêmio pague a Put. Strikes mais próximos do preço atual dão mais proteção, mas limitam mais a alta. Deve-se *rolar* a estrutura a cada vencimento se a proteção for desejada por mais tempo.

*Conclusão.* O collar é um *seguro financiado pela renúncia à alta*; vale para quem prioriza limitar perdas, e não para quem quer participar de toda a valorização.

== Resumo e Leituras Recomendadas

#checklist[
  - Termo é bilateral; futuro é padronizado, com ajuste diário e margem; opção dá direito; swap troca fluxos.
  - O PU do DI é $100.000 / (1 + i)^("du" / 252)$; a taxa sobe, o PU cai.
  - Opções: prêmio = intrínseco + tempo; Black-Scholes e binomial dão o preço teórico; as gregas medem as sensibilidades.
  - Estratégias moldam o payoff: venda coberta, compra protegida, collar, trava e straddle.
  - Alavancagem, margem, risco de contraparte e risco operacional explicam as grandes perdas históricas.
]

*Leituras recomendadas*
- HULL, John. _Opções, Futuros e Outros Derivativos_. Bookman.
- BLACK, Fischer; SCHOLES, Myron. "The Pricing of Options and Corporate Liabilities" (1973).
- McMILLAN, Lawrence. _Opções como Investimento Estratégico_.
- JORION, Philippe. _Value at Risk_. McGraw-Hill.
- Portais: B3 (especificações de contratos) e CVM (regulamentação).


= Bancos, Crédito e Meios de Pagamento

#objetivos(
  [Explicar como um banco ganha dinheiro, ler sua demonstração de resultado e seus indicadores de solidez.],
  [Calcular perda esperada, preço do crédito, spread, CET e o custo de compras parceladas.],
  [Descrever Basileia III, liquidez e provisões, e comparar as principais modalidades de crédito e garantias.],
  [Entender cartões, Pix, Open Finance e o papel das fintechs no sistema de pagamentos.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Normas, limites e dados citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Limites de juros, regras de capital e de pagamentos mudam; confirme em bcb.gov.br.
]

== Contexto e Conceitos

=== O que é e para que existe

O *banco* é uma empresa que *capta* recursos (depósitos, letras, empréstimos interbancários), *empresta* a quem precisa e *processa pagamentos*. Ele transforma *prazos* (capta curto, empresta longo), *riscos* (diversifica e assume o risco de crédito) e *escala* (reúne milhões de pequenos depósitos para financiar grandes projetos). Essa transformação gera lucro, mas expõe o banco a *corridas bancárias* e a perdas de crédito, razão pela qual é uma das atividades mais reguladas.

=== Como surgiu e evoluiu

Os bancos modernos descendem dos ourives e cambistas italianos (Banco de São Jorge, Gênova, 1407) e dos bancos de depósito do século XVII. No Brasil, o Banco do Brasil (1808) iniciou o sistema; a *consolidação bancária* dos anos 1990, o *Proer* (1995), a abertura ao capital estrangeiro e a criação do *SPB* (2002) deram a forma atual. Nos anos 2010–2020, surgiram *fintechs* de crédito e pagamentos, o *Pix* (2020), o *Open Finance* (2021) e novas regras de capital, com bancos digitais em competição com os incumbentes.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Funding (captação)], [Fontes de recursos do banco (depósitos, letras, interbancário)],
  [Margem financeira], [Receita de juros menos custo de captação],
  [NIM], [Margem de juros líquida sobre ativos rentáveis],
  [PDD e provisão], [Reserva para perdas com crédito],
  [Inadimplência (NPL)], [Crédito com atraso acima de 90 dias],
  [Índice de cobertura], [Provisões ÷ inadimplência],
  [Spread], [Diferença entre a taxa de empréstimo e a de captação],
  [PD, LGD, EAD], [Probabilidade de default, perda dado o default, exposição no default],
  [Perda esperada e inesperada], [Média da perda; variação adicional coberta por capital],
  [Capital principal, Nível 1, PR], [Componentes de capital regulatório],
  [RWA], [Ativos ponderados pelo risco],
  [LCR e NSFR], [Indicadores de liquidez de curto e de longo prazo],
  [Compulsório], [Depósitos que o banco mantém no Banco Central],
  [Garantia real e fidejussória], [Bem vinculado à dívida; compromisso de terceiro (aval, fiança)],
  [Alienação fiduciária], [Propriedade do bem fica com o credor até a quitação],
  [CET], [Custo Efetivo Total do crédito],
  [MDR e intercâmbio], [Taxa do lojista; tarifa paga ao emissor do cartão],
  [Adquirência e arranjo de pagamento], [Credenciamento de lojistas; bandeira, emissor e regras],
  [Pix e MED], [Pagamento instantâneo e mecanismo especial de devolução],
  [Open Finance], [Compartilhamento de dados e iniciação de pagamentos com consentimento],
  [Fintech, SCD e SEP], [Empresas de tecnologia financeira; sociedades de crédito direto e de empréstimo entre pessoas],
)

== Mecânica Detalhada

=== O balanço e a demonstração de resultado de um banco

No *ativo*, o banco tem caixa e compulsório, títulos e valores mobiliários, operações de crédito e outros ativos; no *passivo*, depósitos à vista e a prazo, letras (LCI, LCA, LF), captações no mercado e dívida subordinada; o *PL* é o capital dos acionistas. A DRE bancária parte da *receita de intermediação financeira*.

#tabela(
  columns: (1.7fr, auto),
  header: ([DRE bancária (exemplo ilustrativo)], [R\$ milhões]),
  [Receitas de intermediação financeira (crédito e títulos)], [200],
  [(−) Despesas de captação], [−100],
  [(=) Margem financeira bruta], [100],
  [(−) Provisão para perdas com crédito (PDD)], [−25],
  [(=) Margem financeira líquida], [75],
  [(+) Receitas de serviços e tarifas], [40],
  [(−) Despesas administrativas, de pessoal e outras], [−55],
  [(=) Resultado antes de impostos], [60],
  [(−) IR e CSLL (aprox. 40%)], [−24],
  [(=) Lucro líquido], [36],
)

Com PL de R\$ 360 milhões, o *ROE* é de 10%. Indicadores relevantes: NIM (margem sobre ativos rentáveis), índice de eficiência (despesas ÷ receitas), inadimplência, cobertura e Basileia.

=== Capital: Basileia III

O capital regulatório deve cobrir *perdas inesperadas* e proteger depositantes. No padrão de Basileia III adotado no Brasil, os mínimos são, em relação ao RWA: *capital principal de 4,5%*, *Nível I de 6%* e *Patrimônio de Referência de 8%*, mais *adicionais*: conservação (2,5%), contracíclico (quando acionado) e adicional para bancos sistêmicos. Assim, o requisito efetivo do PR para a maioria dos bancos é de cerca de *10,5%*.

*Conferência em fonte oficial (nesta sessão):* na versão em inglês da *Resolução CMN 4.958/2021*, publicada pelo Banco Central (tradução não oficial; prevalece o texto em português, e a versão pode não refletir alterações como a Res. CMN 5.207/2025), os arts. 4º a 6º confirmam os mínimos de *8% (PR), 6% (Nível I) e 4,5% (Capital Principal)* sobre o RWA. O art. 8º define o ACP como a soma de conservação, contracíclico e sistêmico (este só para o segmento S1); o ACP de conservação é de *2,5%* do RWA e o contracíclico tem teto de 2,5%. O art. 7º eleva em 4 pontos percentuais os mínimos de cooperativas singulares não filiadas a central, nas condições ali descritas.

=== Liquidez

- *Compulsório:* Parte dos depósitos fica retida no Banco Central.
- *LCR (Liquidity Coverage Ratio):* $"LCR" = "HQLA" / "Saídas líquidas em 30 dias" >= 100\%$; o banco deve ter ativos líquidos de alta qualidade para cobrir 30 dias de estresse.
- *NSFR:* Relação entre o financiamento estável disponível e o necessário, para reduzir o descasamento de prazos.
- *Linhas de liquidez do Banco Central:* Instrumentos de socorro em situações de estresse, com custo e condições.

=== Risco de crédito e provisões

Cada empréstimo tem *perda esperada* $"EL" = "PD" times "LGD" times "EAD"$. As normas contábeis modernas exigem provisões com base em *perdas esperadas* (modelo de estágios: operações sem aumento de risco, com aumento relevante e inadimplentes). O banco classifica a carteira, constitui provisões e *baixa para prejuízo* operações irrecuperáveis. A *Resolução CMN 4.966* trouxe os critérios de contabilidade para instrumentos financeiros alinhados ao padrão internacional (IFRS 9).

=== Modalidades de crédito

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Modalidade], [Características], [Pontos de atenção]),
  [Crédito pessoal], [Sem garantia; taxas altas], [Juros elevados; endividamento],
  [Consignado], [Desconto em folha ou benefício (INSS, servidor, privado); risco baixo], [Taxas menores; limite de comprometimento da renda],
  [Financiamento de veículos], [Alienação fiduciária do veículo], [Perda do bem em caso de atraso; seguro e tarifas],
  [Financiamento imobiliário], [Alienação fiduciária do imóvel; prazos longos], [SAC ou Price; indexadores; seguros],
  [Capital de giro], [Empresas; curto prazo, com ou sem garantia], [Covenants; custo vs. margem do negócio],
  [Desconto de duplicatas e recebíveis], [Antecipação de vendas a prazo], [Desconto comercial cobra mais que o racional],
  [Cheque especial], [Limite pré-aprovado na conta], [Juros limitados pelo CMN; evite o uso contínuo],
  [Cartão: rotativo e parcelado], [Crédito automático após o vencimento da fatura], [Uma das taxas mais altas; limite legal de 100% do valor original da dívida],
  [Comércio exterior (ACC/ACE)], [Adiantamentos sobre contratos de câmbio de exportação], [Risco cambial e prazos],
  [Microcrédito], [Crédito produtivo orientado a pequenos empreendedores], [Menores valores e taxas regulamentadas],
)

=== Precificação do crédito

A taxa mínima de um empréstimo cobre *custo de captação*, *perda esperada*, *custos operacionais*, *tributos* e *margem de lucro*. Com captação de 10%, perda esperada de 2,4% ($4\% times 60\%$), custos operacionais de 2%, tributos de 2% e margem de 2%, a taxa anual mínima é de cerca de 18,4%. *Garantias reais* (alienação fiduciária, hipoteca) reduzem a LGD e, portanto, a taxa; *garantias fidejussórias* (aval, fiança) acrescentam um devedor secundário.

=== Cartões e adquirência

Em uma compra com cartão, o *emissor* (que concede o crédito ao portador), a *bandeira* (arranjo), a *credenciadora* (adquirente que atende o lojista) e o *lojista* dividem a receita: o lojista paga o *MDR* (taxa de desconto), do qual parte é *tarifa de intercâmbio* ao emissor. O lojista recebe em prazos (por exemplo, 30 dias no crédito) ou antecipa recebíveis, com custo de desconto. O *rotativo* é o crédito automático da fatura não paga integralmente; o *parcelado sem juros* embute o custo no preço.

=== Sistema de pagamentos

- *Pix:* instantâneo, 24 horas por dia, gratuito para pessoas físicas, com o *MED* para tratar fraudes.
- *TED, boleto e cartões:* a TED é a transferência entre bancos; o DOC foi descontinuado em 2024.
- *Open Finance:* o cliente autoriza o compartilhamento de dados e a *iniciação de pagamentos*, permitindo comparar ofertas e migrar de instituição.
- *Fintechs:* *instituições de pagamento* (contas de pagamento e cartões pré-pagos, sem FGC), *SCD* (empréstimo com recursos próprios) e *SEP* (conecta credores e devedores).

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Capital e liquidez dos bancos], [Resoluções do CMN e do Banco Central alinhadas a Basileia III],
  [Provisões e contabilidade], [Resolução CMN 4.966/2021],
  [Rotativo do cartão], [Lei 14.690/2023],
  [Cheque especial (teto de juros)], [Resoluções do CMN],
  [Arranjos e instituições de pagamento], [Lei 12.865/2013],
  [Pix], [Regulamento do Banco Central],
  [Open Finance], [Normas do Banco Central],
  [Alienação fiduciária de imóvel], [Lei 9.514/1997],
  [Consignado], [Leis específicas e normas do INSS e do CMN],
)

== Matemática do Crédito e dos Bancos

=== Perda esperada e preço do crédito

$ "EL" = "PD" times "LGD" times "EAD" #h(2em) "Spread mínimo" approx "EL" + "custos" + "tributos" + "margem" $
Para uma carteira de $N$ créditos independentes, a perda *esperada* é $N times "EL"$, mas a perda *inesperada* (desvio-padrão) cresce com $sqrt(N)$ se os créditos são independentes: a diversificação reduz o risco *por real emprestado*.

=== Alavancagem e capital

$ L = "Ativo" / "PL" #h(2em) "Basileia" = "PR" / "RWA" #h(2em) "Perda máxima suportável" approx 1 / L $
Com PL de 8% do ativo ($L = "12,5"$), uma perda de 8% do ativo elimina o capital. Com PR de R\$ 12.500 e RWA de R\$ 100.000: $"12,5"\%$; com capital principal de R\$ 9.000 e Nível I de R\$ 10.500: $"9,0"\%$ e $"10,5"\%$.

=== Custo do parcelado "sem juros"

Se o preço cheio é $V = n P$ (em $n$ parcelas de $P$ sem juros), um desconto à vista $d$ implica uma taxa implícita $i$ tal que $V (1 - d) = P (1 - (1 + i)^(-n)) / i$. Para um produto de R\$ 1.000 à vista com desconto de 10% (R\$ 900) ou 10 parcelas de R\$ 100: $i = "1,96"\%$ ao mês ($"26,3"\%$ ao ano). Com desconto de 5% (R\$ 950): $"0,94"\%$ ao mês ($"11,9"\%$ ao ano).

=== Taxas do cartão e do cheque especial

Taxa anual equivalente a $i_m$: $(1 + i_m)^(12) - 1$. Com 14% ao mês, o rotativo equivale a *381,8% ao ano*; com 8% ao mês (teto do cheque especial), a *151,8%*. O limite legal de 100% do valor original da dívida do rotativo existe porque, sem ele, esses juros fariam a dívida crescer de modo explosivo.

=== NIM e eficiência

$ "NIM" = ("Receita de juros" - "Despesa de juros") / "Ativos rentáveis" #h(2em) "Eficiência" = "Despesas operacionais" / "Receitas" $
Com receita de juros de R\$ 150 e despesa de juros de R\$ 90 sobre ativos rentáveis de R\$ 1.000, $"NIM" = 6\%$.

== Exemplos Graduados

=== Nível 1 — Spread e perda esperada

Captação a 10% e empréstimo a 20%: spread de 10 pontos, que remunera inadimplência, impostos, custos e margem. Com PD de 4%, LGD de 60% e EAD de R\$ 100.000, $"EL" = "0,04" times "0,60" times 100.000 = "R$" 2.400$ ao ano.

=== Nível 2 — Lendo uma DRE bancária

Pela DRE ilustrativa: margem financeira bruta de R\$ 100 milhões; PDD de R\$ 25 milhões consome 25%; receitas de serviços de R\$ 40 milhões cobrem 73% das despesas de R\$ 55 milhões; lucro líquido de R\$ 36 milhões e ROE de 10%. O índice de eficiência (despesas ÷ receitas totais, medidas *antes* da PDD) é $55 / (100 + 40) = "39,3"\%$; quanto menor, melhor. Se a PDD dobrasse para R\$ 50 milhões, o resultado antes de impostos cairia de R\$ 60 para R\$ 35 milhões (queda de 42%): *o risco de crédito é a principal fonte de volatilidade do lucro*.

=== Nível 3 — Parcelado, rotativo e CET

Um produto custa R\$ 1.000 à vista ou 10 parcelas de R\$ 100. Se o lojista oferece 10% de desconto à vista, o parcelamento "sem juros" custa 1,96% ao mês. Se o cliente paga R\$ 600 de uma fatura de R\$ 1.000 e rola o resto a 14% ao mês, o saldo cresce: $400 times "1,14" = 456$ no mês seguinte (e *381,8% ao ano* se nada for pago). Num empréstimo de R\$ 10.000 em 12 parcelas de R\$ 950, a taxa é de 2,08% ao mês; se R\$ 300 de tarifas e IOF são descontados na liberação, o CET é de 2,58% ao mês, *35,7% ao ano*.

=== Nível 4 — Capital e risco de um banco

Banco com ativo de R\$ 1.000 (RWA de R\$ 800), PL de R\$ 80 e PR de R\$ 100. Basileia $= 100 / 800 = "12,5"\%$; alavancagem de $"12,5"$ vezes. Uma perda de crédito de R\$ 30 reduz o PR para R\$ 70 e o índice para $"8,75"\%$, ainda acima de 8%, mas *abaixo dos 10,5% com adicionais*, o que restringe pagamento de dividendos. Se a carteira tivesse garantia real que reduzisse a LGD de 60% para 30%, a mesma PD geraria metade da perda esperada.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Brasil, 1995 — Proer], [Reestruturação do sistema para evitar uma crise sistêmica após a estabilização], [Estabilidade tem custo fiscal e traz risco moral],
  [Brasil, 2004 — Banco Santos], [Intervenção do Banco Central em novembro de 2004, seguida de liquidação extrajudicial e falência em 2005; investidores em CDBs e debêntures subordinadas foram afetados], [Retornos muito acima do mercado exigem cautela],
  [Brasil, 2010 — PanAmericano], [Fraude contábil; FGC emprestou recursos, e o banco foi vendido], [Governança e auditoria são cruciais],
  [Mundo, 2008 — Lehman], [Quebra de banco de investimento paralisou o interbancário], [Capital e liquidez insuficientes geram risco sistêmico],
  [EUA, 2023 — SVB], [Perda de marcação em títulos longos e corrida de depositantes concentrados], [Duration e concentração de funding],
  [Suíça, 2023 — Credit Suisse], [Perda de confiança levou à aquisição pelo UBS, com baixa de títulos AT1], [Confiança é o ativo central de um banco],
  [Brasil, 2020 — Pix], [Pagamentos instantâneos reduziram custos e a dependência de tarifas], [Regulação pode induzir concorrência],
  [Brasil, 2023 — Rotativo], [Lei limitou juros e encargos do rotativo a 100% do valor original], [Taxas de cartão geraram endividamento persistente],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Usar Cada Modalidade

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Modalidade], [Custo relativo], [Garantia], [Quando usar]),
  [Consignado], [Baixo], [Desconto em folha], [Substituir dívida cara; necessidade planejada],
  [Financiamento com alienação fiduciária], [Médio], [Bem financiado], [Compra de veículo ou imóvel com planejamento],
  [Crédito pessoal], [Alto], [Nenhuma], [Emergência sem alternativa; renegocie depois],
  [Cheque especial], [Muito alto], [Nenhuma], [Uso eventual por poucos dias],
  [Cartão rotativo], [Extremo], [Nenhuma], [Evitar; pague a fatura inteira],
  [Desconto de recebíveis], [Médio], [Os próprios recebíveis], [Capital de giro de empresas],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Instituição], [Capta depósitos], [Concede crédito], [FGC]),
  [Banco], [Sim], [Sim], [Sim, nos produtos elegíveis],
  [Cooperativa], [Sim (associados)], [Sim], [FGCoop],
  [SCD e SEP], [Não], [Sim, com capital próprio ou de investidores], [Não],
  [Instituição de pagamento], [Não (conta de pagamento)], [Não], [Não],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Escolher o crédito pela parcela e não pelo CET e pelo total pago.
2. Pagar o mínimo da fatura e deixar o resto no rotativo.
3. Usar o cheque especial como renda.
4. Aceitar "parcelado sem juros" sem comparar com o preço à vista.
5. Dar um aval sem entender que se responde pela dívida inteira.
6. Comparar bancos pelo lucro, e não pela qualidade da carteira e pelo capital.
7. Achar que contas digitais têm sempre a cobertura do FGC.
8. Ignorar seguros e tarifas embutidos no financiamento.

*Casos-limite*
- *Portabilidade de crédito:* permite migrar a dívida para outra instituição com taxa menor, sem custo ao cliente, em regra.
- *Amortização antecipada:* dá direito a redução proporcional de juros; confira o contrato.
- *Pagamento de parcelas em atraso:* incide multa, juros de mora e correção; negativação em cadastros pode ocorrer.
- *Alienação fiduciária:* a retomada do bem pode ser extrajudicial após a mora e o procedimento legal.
- *Pix e fraude:* o MED trata casos de fraude, mas a recuperação depende de rapidez e das regras.
- *Crédito consignado:* margem consignável limitada; descontos indevidos devem ser contestados.
- *Superendividamento:* a Lei 14.181/2021 criou regras de renegociação para consumidores.

== Exercícios

*Nível 1 — Básico*
1. Captação a 10% e empréstimo a 20%: qual o spread?
2. Calcule a perda esperada com PD de 4%, LGD de 60% e EAD de R\$ 100.000.
3. Qual a taxa anual equivalente a 14% ao mês?
4. O que é alienação fiduciária?
5. Qual a diferença entre garantia real e fidejussória?
6. O que são MDR e tarifa de intercâmbio?
7. Cite duas características do Pix.
8. O que significa NIM?

*Nível 2 — Intermediário*
9. Com receita de juros de R\$ 150, despesa de juros de R\$ 90 e ativos rentáveis de R\$ 1.000, qual o NIM?
10. Calcule o ROE e o índice de eficiência da DRE bancária do capítulo.
11. PR de R\$ 12.500 e RWA de R\$ 100.000: qual o Basileia? Está acima dos 10,5% efetivos?
12. LCR com HQLA de R\$ 120 e saídas líquidas de R\$ 100.
13. Taxa mínima de um empréstimo: captação 10%, perda esperada 2,4%, opex 2%, tributos 2%, margem 2%.
14. Produto de R\$ 1.000 à vista ou 10 × R\$ 100; com desconto de 10% à vista, qual a taxa implícita do parcelamento?
15. Empréstimo de R\$ 10.000 em 12 × R\$ 950: taxa mensal. Com R\$ 300 de encargos descontados na liberação, o CET.
16. Fatura de R\$ 1.000: pagou R\$ 600 e rolou R\$ 400 a 14% ao mês. Qual o saldo no mês seguinte?

*Nível 3 — Avançado*
17. Se a PDD do banco da DRE dobrar, qual a queda no resultado antes de impostos?
18. Um banco com alavancagem de 12,5 vezes: que perda percentual do ativo zera o PL?
19. Reduzir a LGD de 60% para 30% com garantia real: efeito sobre a perda esperada e a taxa.
20. Discuta por que a diversificação reduz o risco por real emprestado em uma carteira.
21. Compare o custo de um financiamento Price e SAC de R\$ 100.000 em 36 meses a 1,5% ao mês.
22. Uma fintech oferece 105% do CDI em "conta digital". Que perguntas fazer sobre o FGC e a autorização?

== Gabarito Comentado

*Nível 1*
1. $20\% - 10\% = 10$ pontos percentuais.
2. $"0,04" times "0,60" times 100.000 = "R$" 2.400$.
3. $"1,14"^(12) - 1 = "381,8"\%$ ao ano.
4. O bem financiado fica em *propriedade do credor* até a quitação, e pode ser retomado em caso de mora.
5. *Real:* um bem vinculado à dívida; *fidejussória:* promessa de pagamento de terceiro (aval ou fiança).
6. *MDR:* taxa paga pelo lojista; *intercâmbio:* parte dela repassada ao emissor do cartão.
7. Instantâneo, 24 horas por dia, gratuito para pessoa física, com MED.
8. *Net Interest Margin*: margem de juros líquida sobre ativos rentáveis.

*Nível 2*
9. $(150 - 90) / 1.000 = 6\%$.
10. ROE $= 36 / 360 = 10\%$; eficiência $= 55 / (100 + 40) = "39,3"\%$ (receitas antes da PDD).
11. $12.500 / 100.000 = "12,5"\%$, *acima* de 10,5%.
12. $120 / 100 = 120\%$ (acima do mínimo de 100%).
13. $10 + "2,4" + 2 + 2 + 2 = "18,4"\%$.
14. *1,96% ao mês* (26,3% ao ano).
15. 2,08% ao mês (27,96% ao ano); CET de 2,58% ao mês (35,7% ao ano).
16. $400 times "1,14" = "R$" 456$.

*Nível 3*
17. O resultado antes de impostos cai de R\$ 60 para R\$ 35: queda de 41,7%.
18. $1 / "12,5" = 8\%$.
19. A perda esperada cai pela metade ($2.400 arrow.r 1.200$), permitindo uma taxa menor em cerca de 1,2 ponto percentual (parte relacionada à EL).
20. Para $N$ créditos independentes, a perda esperada cresce com $N$, mas o desvio-padrão cresce com $sqrt(N)$; por real emprestado, o risco diminui com $1 / sqrt(N)$.
21. Price: parcela de R\$ 3.615,24, total R\$ 130.148,62; SAC: total R\$ 127.750,00. O SAC custa cerca de R\$ 2.398,62 a menos.
22. É banco ou instituição de pagamento? Tem autorização do BCB? O saldo é coberto pelo FGC? Quem é o emissor? Quais os riscos do produto de remuneração? O valor excede o limite de cobertura?


== Consórcio, Leasing, Factoring e Crédito de Fomento

=== Consórcio: poupança coletiva com sorteio e lance

No *consórcio*, um grupo de pessoas paga parcelas a um fundo comum, e a cada mês um ou mais participantes são *contemplados* (por sorteio ou por lance) e recebem a *carta de crédito* para comprar o bem. Não há juros, mas há *taxa de administração*, *fundo de reserva* e geralmente *seguro*. A atividade é regulada por lei específica e supervisionada pelo Banco Central; confira a lei e as normas vigentes. Considere uma carta de R\$ 100.000 em 80 meses, com taxa de administração de 18% e fundo de reserva de 2%: a parcela é $100.000 times (1 + "0,18" + "0,02") / 80 = "R$" 1.500$ (total pago de R\$ 120.000).

=== O custo efetivo depende de quando você é contemplado

Como o crédito só chega no mês da contemplação, o *custo efetivo anual* varia com o momento. Tratando as parcelas como fluxo de caixa e a carta como entrada líquida no mês da contemplação: contemplado no mês 6, o custo efetivo é de cerca de *6,8% ao ano*; contemplado no mês 20, de cerca de *13,1% ao ano*; contemplado no mês 70, o participante pagou durante muito tempo antes de receber e o resultado equivale a *retorno negativo de cerca de 7,6% ao ano* (ele financiou o grupo). Para comparar, um financiamento de R\$ 100.000 em 80 meses a 1,5% ao mês (19,6% ao ano) tem parcela de $"R$" "2.154,83"$ e total pago de *R\$ 172.386,58*. O consórcio pode ser mais barato quando a contemplação é rápida, mas é *incerto*: quem precisa do bem agora depende de lance ou sorte, e quem tem disciplina para poupar pode preferir aplicar o valor das parcelas e comprar à vista.

=== Leasing e arrendamento mercantil

No *arrendamento mercantil* (leasing), o arrendador compra um bem e o aluga ao arrendatário por prazo determinado, com *opção de compra* ao final por um *valor residual* (leasing financeiro) ou com a devolução do bem (operacional). A operação é tratada em lei e regulamentação própria do Banco Central; as regras de tributação e contábeis do arrendamento mudaram com as normas internacionais (IFRS 16, no CPC 06), que levam o arrendamento ao balanço do arrendatário como ativo de direito de uso e passivo de arrendamento.

=== Factoring e desconto de recebíveis

O *factoring* (fomento mercantil) é a compra de recebíveis de empresas (duplicatas, cheques), em geral sem as exigências de uma instituição financeira. O custo aparece como *desconto*. Exemplo: um recebível de R\$ 100.000 com vencimento em 60 dias descontado a 3% ao mês composto vale hoje $100.000 / "1,03"^2 = "R$" "94.259,59"$, ou seja, o desconto é de *R\$ 5.740,41* (5,74% para 60 dias). Compare sempre a taxa efetiva mensal, as tarifas e o prazo real com o crédito bancário e com a antecipação de recebíveis de cartão.

=== Crédito de fomento e BNDES

O *Banco Nacional de Desenvolvimento Econômico e Social (BNDES)* financia investimento de longo prazo, com linhas diretas e indiretas (por meio de bancos repassadores). O custo costuma vincular-se a uma taxa de longo prazo (*TLP*) mais spreads de risco e do agente financeiro; as condições variam por linha e por época. Para o investidor, a exposição mais comum é indireta: *debêntures de infraestrutura* e *fundos de investimento em infraestrutura*, que buscam financiar projetos de longo prazo, com benefícios tributários previstos em lei. Confira a legislação vigente antes de decidir.

== Economia dos Meios de Pagamento: Cartão, MDR e Interchange

=== O modelo de quatro partes

Em uma compra com cartão atuam o *portador*, o *emissor* (banco que concede o crédito ao portador), o *lojista* e o *credenciador* (adquirente), com a *bandeira* operando o arranjo. O lojista paga ao credenciador a *taxa de desconto (MDR)*, que se divide em *tarifa de intercâmbio* (paga ao emissor), *tarifa da bandeira* e *margem do credenciador*. Exemplo ilustrativo: venda de R\$ 100 com MDR de 2,0% (por exemplo, 1,3% de intercâmbio, 0,1% da bandeira e 0,6% de margem): o lojista recebe *R\$ 98,00*. A lógica econômica é de *mercado de dois lados*: o emissor remunera o portador (milhas, *cashback*) com o intercâmbio, e o lojista paga pela aceitação e pela garantia de pagamento.

=== O custo do prazo e da antecipação

No cartão de crédito, o lojista recebe só depois de cerca de 30 dias. Para antecipar, paga um desconto adicional. Com taxa de antecipação de 1,8% ao mês, os R\$ 98,00 viram $98 / "1,018" = "R$" "96,27"$ hoje, e o *custo total* da venda sobe a *R\$ 3,73* por R\$ 100 (3,73%): 2,0% de MDR mais 1,73% de antecipação. A taxa de 1,8% ao mês equivale a cerca de *23,9% ao ano*. Para um lojista que fatura R\$ 50.000 por mês em cartão, o MDR de 2% representa *R\$ 1.000 por mês*. Já com o Pix, o custo para o recebedor pessoa jurídica costuma ser uma fração do cartão (valor ilustrativo de 0,3%, ou R\$ 150 por mês nesse faturamento) e o dinheiro cai na hora, o que reduz a necessidade de capital de giro; por isso o Pix ganhou espaço no comércio.

=== Regulação e proteção

O Banco Central regula os arranjos de pagamento e a *transparência* de tarifas, e há *tetos regulatórios* de intercâmbio para cartões de débito e pré-pagos; confira a norma vigente. O *Pix* é infraestrutura pública do Banco Central, com regras de segurança (limites noturnos, *Mecanismo Especial de Devolução*), e o *Open Finance* permite compartilhar dados e iniciar pagamentos com consentimento do cliente. Para o consumidor, o essencial é comparar o *custo efetivo*, evitar o *rotativo* e conferir os prazos de contestação de compras não reconhecidas.

== Resolução Bancária: Cascata de Perdas, Bail-in e Bail-out

=== Quem absorve a perda primeiro

Quando um banco perde dinheiro, a perda é absorvida em ordem: primeiro pelo *capital principal* dos acionistas, depois pelo *capital de Nível I adicional* e pelo *Nível II*, e só então por *credores não garantidos*; os *depositantes* protegidos pelo FGC ficam por último, e o fundo cobre até o limite legal. Considere um banco (R\$ milhões) com capital principal de 100, Nível I adicional de 20, Nível II de 20 e dívida sênior não garantida de 200. Com perda de *60*, só o capital principal é atingido (sobram 40). Com perda de *130*, o capital principal (100) e o Nível I adicional (20) são zerados e o Nível II perde 10. Com perda de *200*, os três níveis de capital (140) são zerados e *60 recaem sobre credores sênior*. Isso mostra por que o *capital regulatório*, visto neste capítulo, existe: ele é o colchão que protege os credores e o contribuinte.

=== Bail-out e bail-in

No *bail-out*, o Estado (ou o banco central) injeta recursos para salvar o banco, transferindo o custo ao contribuinte; foi a prática dominante na crise de 2008 e motivou o debate sobre *too big to fail* (grande demais para quebrar). No *bail-in*, os próprios credores do banco absorvem as perdas, por redução do valor ou conversão em capital de títulos previamente definidos, para preservar a continuidade de funções críticas sem usar dinheiro público. Os regimes de *resolução bancária* buscam essa lógica: planos de resolução, requerimentos de capacidade de absorção de perdas e instrumentos como a *intervenção*, a *liquidação extrajudicial* e o *regime de administração especial temporária (RAET)*, aplicáveis no Brasil a instituições em dificuldade. As regras de aplicação e de proteção ao depositante evoluem; confira a regulamentação vigente do Banco Central e do CMN.

=== O que o investidor precisa lembrar

Instrumentos de capital (como *letras financeiras subordinadas* e títulos perpétuos) pagam mais justamente porque *absorvem perdas antes* dos demais credores e *não são cobertos pelo FGC*. Quem compra esses papéis assume risco comparável ao de ações em cenários extremos. A comparação correta é entre o *retorno adicional* e a *posição na cascata*, e não apenas entre taxas.

== Provisão pela Perda Esperada: Os Três Estágios

=== A lógica dos estágios

As normas contábeis modernas (IFRS 9, e a Resolução CMN 4.966/2021 no Brasil) exigem que os bancos provisionem a *perda esperada*, e não apenas a perda já ocorrida. A provisão depende do *estágio* da operação: no *estágio 1* (crédito sem aumento significativo de risco), provisiona-se a perda esperada de *12 meses*; no *estágio 2* (aumento significativo de risco desde a concessão), a perda esperada ao *longo da vida* do contrato; e no *estágio 3* (crédito em inadimplência ou com problema de recuperação), a perda esperada sobre a exposição já deteriorada. A perda esperada é $"EL" = "PD" times "LGD" times "EAD"$.

=== Exemplo numérico

Uma carteira de R\$ 1.000 milhões, com LGD de 45%: R\$ 900 milhões em estágio 1 (PD de 12 meses de 2%), R\$ 80 milhões em estágio 2 (PD ao longo da vida de 12%) e R\$ 20 milhões em estágio 3 (PD de 100%). As provisões são de $900 times 2% times 45% = "8,1"$ no estágio 1, $80 times 12% times 45% = "4,32"$ no estágio 2 e $20 times 100% times 45% = "9,0"$ no estágio 3, num total de *R\$ 21,42 milhões*, ou *2,14%* da carteira. Se R\$ 100 milhões migrarem do estágio 1 para o 2, a provisão sobe $100 times (12% - 2%) times 45% = "R$" "4,5"$ milhões: o *efeito degrau* mostra que a piora da qualidade de crédito pode afetar o resultado antes de qualquer calote.

=== Consequências

O modelo é *pró-cíclico* (as provisões sobem quando a economia piora, reduzindo o capital justamente quando ele é mais necessário), por isso as autoridades discutem amortecedores e *testes de estresse*. A qualidade das estimativas de PD e LGD, as *projeções macroeconômicas* e os critérios para o "aumento significativo de risco" são julgamentos, e a transparência (divulgação por estágio) permite ao investidor comparar bancos. *Conferência (resultados de busca em páginas e votos do Banco Central, nesta sessão; não o texto consolidado da norma):* a Resolução CMN 4.966/2021 entrou em vigor em *1º de janeiro de 2025*, com exceção de dispositivos transitórios; as provisões seguem *três estágios* (12 meses, prazo inteiro do instrumento e ativo com problema de recuperação de crédito); e o *ativo problemático* inclui o atraso superior a 90 dias no pagamento do principal ou de encargos, ou indício de que a obrigação não será integralmente honrada. A norma foi alterada depois (houve votos do BCB e resoluções do CMN em 2025); confira a versão consolidada em normativos.bcb.gov.br.

== Por que o Juro ao Tomador é Alto: Decomposição do Spread e Crédito Direcionado

=== O spread bancário em componentes

O *spread* é a diferença entre a taxa cobrada do tomador e o custo de captação do banco. Ele remunera quatro coisas: a *inadimplência* (as perdas esperadas), as *despesas administrativas*, os *tributos e contribuições ao FGC* e a *margem líquida* do banco. Um exemplo ilustrativo (em pontos percentuais ao ano): custo de captação de 12,0%, inadimplência de 4,0, despesas administrativas de 3,5, tributos e FGC de 2,5 e margem líquida de 3,0. O spread é de $"4,0" + "3,5" + "2,5" + "3,0" = "13,0"$ pontos, e a taxa ao tomador é de *25,0% ao ano*. Em um empréstimo de R\$ 10.000 por um ano, são R\$ 2.500 de juros: R\$ 400 cobrem a inadimplência, R\$ 350 as despesas, R\$ 250 os tributos e o FGC e R\$ 300 a margem; o restante (R\$ 1.200) cobre o custo de captar o dinheiro. A divisão varia entre bancos e modalidades, e os números oficiais de decomposição são publicados pelo Banco Central em seus relatórios de economia bancária.

=== Alavancas para reduzir o juro

Para baixar a taxa, é preciso reduzir algum componente: *menos inadimplência* (melhores informações e garantias, como alienação fiduciária e consignado, que reduzem a perda dado o calote), *menos custo administrativo* (digitalização), *menos tributos e compulsórios* ou *mais concorrência* (que comprime a margem). O *cadastro positivo*, o *Open Finance* e o *registro de recebíveis* atuam sobre a informação e a garantia; por isso modalidades com garantia forte (consignado, financiamento com alienação fiduciária) têm taxas muito menores que o crédito pessoal sem garantia ou o rotativo do cartão.

=== Crédito livre e direcionado

O crédito se divide em *livre* (taxas pactuadas entre as partes) e *direcionado* (recursos obrigatoriamente destinados a setores ou fins, como crédito rural, habitacional e microcrédito, com taxas e condições regulamentadas e, em geral, subsidiadas ou com fontes específicas, como a poupança e o FGTS). O direcionamento pode ampliar o acesso a segmentos de interesse público, mas também *distorce preços*, transfere custo para o crédito livre e depende de transparência sobre o custo fiscal. As regras de direcionamento e as fontes mudam; confira a regulamentação do CMN e do Banco Central.

== Estudo de Caso Resolvido: Precificando um Empréstimo a uma Empresa

*Situação.* Um banco avalia um empréstimo de *R\$ 500.000 por 24 meses* a uma pequena empresa, com garantia de recebíveis. *Custo de captação:* CDI de 13,65% ao ano. *Perda esperada anual:* PD de 3% e LGD de 45% (garantia de recebíveis), logo $"EL" = "1,35"\%$. *Custos operacionais:* 1,5%. *Margem desejada, já com os tributos sobre ela:* 2,0%.

*Passo 1 — Taxa mínima.* $"13,65"\% + "1,35"\% + "1,5"\% + "2,0"\% = "18,5"\%$ ao ano (aproximação por soma; compondo os fatores, seriam 19,25%), equivalente a $"1,185"^(1 / 12) - 1 = "1,4246"\%$ ao mês, ou *CDI + 4,27% ao ano*, pois $"1,1365" times "1,0427" approx "1,185"$.

*Passo 2 — Parcela (Price).* $P = 500.000 times "0,014246" / (1 - "1,014246"^(-24)) = "R$" "24.743,94"$; total pago de R\$ 593.854,49, com juros de R\$ 93.854,49.

*Passo 3 — Sensibilidade.* Se a PD subir para 6% (EL de 2,7%), a taxa mínima vai a 19,85%: o cliente precisa pagar 1,35 ponto a mais *ou* oferecer mais garantia (LGD menor). Se o banco aceitar *garantia de imóvel* que reduza a LGD para 20% (EL de 0,6%), a taxa mínima cai a 17,75%.

*Passo 4 — Decisão.* O banco compara a taxa do mercado para esse perfil: se concorrentes oferecem CDI + 3%, o banco só ganha o cliente reduzindo margem ou entregando mais valor (relacionamento, produtos). A análise de crédito inclui *capacidade de pagamento* (a parcela de R\$ 24.744 deve caber no fluxo de caixa com *cobertura* de, por exemplo, 1,5x), *garantias*, *histórico* e *setor*.

*Conclusão.* Crédito é preço de risco: *taxa = funding + perda esperada + custos + tributos + margem*, e as garantias mudam a conta pela LGD.

== Resumo e Leituras Recomendadas

#checklist[
  - Banco ganha com margem financeira e serviços; o risco de crédito (PDD) é o grande fator de volatilidade do lucro.
  - EL = PD × LGD × EAD; o spread cobre perda esperada, custos, tributos e margem.
  - Basileia III exige PR ≥ 8% do RWA mais adicionais (efetivo ≈ 10,5%); LCR ≥ 100% e compulsório garantem liquidez.
  - Compare crédito pelo CET; evite rotativo e cheque especial; use garantias e portabilidade.
  - Pix, Open Finance e fintechs mudaram o sistema de pagamentos; confira sempre se há FGC.
]

*Leituras recomendadas*
- MISHKIN, Frederic. _Moedas, Bancos e Mercados Financeiros_. LTC.
- SAUNDERS, Anthony; CORNETT, Marcia. _Financial Institutions Management_. McGraw-Hill.
- BIS/Comitê de Basileia: documentos de Basileia III.
- Banco Central do Brasil: _Relatório de Economia Bancária_ e _Relatório de Estabilidade Financeira_.
- Portais: BCB, FGC, CMN e Febraban.


= Mercado de Câmbio

#objetivos(
  [Explicar como o câmbio é formado, quais regimes existem e como o Banco Central atua.],
  [Operar cotações: taxas cruzadas, arbitragem triangular, forward pela paridade coberta e PTAX.],
  [Calcular retorno em reais de ativos no exterior, custo de dívida em moeda estrangeira e efeito de hedge.],
  [Identificar riscos cambiais de empresas e investidores e as ferramentas para mitigá-los.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Normas, alíquotas (em especial o IOF câmbio) e episódios citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*; alíquotas e regras mudam com frequência.
]

== Contexto e Conceitos

=== O que é e para que existe

O *câmbio* é o preço de uma moeda em termos de outra. O *mercado de câmbio* permite que importadores paguem fornecedores, exportadores recebam, turistas viajem, investidores comprem ativos no exterior e empresas se financiem em moeda estrangeira. Ele é o *maior mercado financeiro do mundo* em volume diário e a ponte entre a economia doméstica e o resto do mundo. O câmbio afeta a *inflação* (preço de importados), a *competitividade* (exportações), a *dívida externa* e os *resultados de empresas*.

=== Como evoluiu

No *padrão-ouro* (séc. XIX a 1914 e entreguerras), as moedas eram conversíveis em ouro a preços fixos. O acordo de *Bretton Woods* (1944) fixou as moedas ao dólar, conversível em ouro; em *1971*, os EUA suspenderam a conversibilidade e, nos anos 1970, a maioria das moedas passou a *flutuar*. No Brasil houve câmbio fixo, *minidesvalorizações* (anos 1960–1990), a *banda cambial* do Plano Real e, em janeiro de 1999, a adoção do *câmbio flutuante*. O *novo marco cambial* (Lei 14.286/2021) modernizou e simplificou as regras.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Taxa de câmbio (cotação)], [Preço de uma moeda em outra (ex.: R\$ 5,00 por US\$ 1)],
  [Cotação direta e indireta], [Unidades da moeda local por moeda estrangeira, e o inverso],
  [Spot (à vista) e forward (a termo)], [Liquidação imediata (em geral D+2) e em data futura],
  [Spread cambial], [Diferença entre as cotações de compra e de venda],
  [PTAX], [Média aritmética das cotações obtidas pelo Banco Central em quatro janelas de consulta ao mercado ao longo do dia],
  [Taxa cruzada], [Cotação entre duas moedas obtida via uma terceira],
  [Câmbio nominal e real], [Cotação de mercado; cotação ajustada por inflação relativa],
  [Câmbio fixo, flutuante e administrado], [Regimes cambiais],
  [Paridade do poder de compra (PPC)], [Teoria de que o câmbio iguala preços entre países no longo prazo],
  [Paridade coberta de juros (CIP)], [Relação entre juros, spot e forward sem arbitragem],
  [Carry trade], [Tomar emprestado em moeda de juros baixos e aplicar em moeda de juros altos],
  [NDF], [Forward sem entrega de moeda; liquida a diferença em dinheiro],
  [Exposição transacional, translacional e econômica], [Fluxos a pagar ou receber; consolidação de balanços; competitividade futura],
  [Hedge cambial], [Proteção contra variações do câmbio],
  [Intervenção cambial], [Venda ou compra de moeda ou derivativos pelo banco central],
  [DXY], [Índice do dólar contra uma cesta de moedas],
)

== Mecânica Detalhada

=== Quem opera e como funciona o mercado

No Brasil, operam *bancos autorizados a operar câmbio*, corretoras e distribuidoras de câmbio e outras instituições autorizadas pelo Banco Central. O mercado tem um *segmento interbancário* (atacado), em que bancos negociam entre si, e um *segmento de varejo*, em que o cliente compra e vende moeda com spread. O *spread* cobrado do cliente cobre custo, risco e margem.

=== Regimes cambiais

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Regime], [Como funciona], [Vantagem e risco]),
  [Fixo (âncora)], [O banco central mantém uma paridade fixa], [Estabilidade de preços; exige reservas e credibilidade, risco de ataque especulativo],
  [Banda cambial], [A cotação flutua dentro de limites], [Flexibilidade limitada; risco de rompimento],
  [Flutuante (limpo)], [O mercado determina o preço], [Absorve choques; maior volatilidade],
  [Flutuante sujo (administrado)], [O banco central intervém ocasionalmente], [Suaviza movimentos; risco de perder credibilidade],
  [Dolarização/moeda única], [A moeda estrangeira é adotada], [Elimina o risco cambial interno; perde política monetária própria],
)

=== O que move o câmbio

- *Diferencial de juros* (carry): atrai capital de curto prazo para juros altos.
- *Fluxo comercial* (exportações e importações) e *termos de troca* (preços de commodities).
- *Fluxo financeiro:* investimento direto e em carteira; remessa de lucros.
- *Risco-país e percepção fiscal.*
- *Ambiente global:* aversão ao risco (_risk-off_), força do dólar (DXY) e política monetária dos EUA.
- *Expectativas e posicionamento* de investidores.

=== Atuação do Banco Central

O Banco Central brasileiro atua em um regime flutuante, com *intervenções* para prover liquidez ou conter disfuncionalidades: *leilões de swap cambial* (que equivalem a vender dólar futuro), *venda de dólares à vista* e *linhas de liquidez* em moeda estrangeira. As *reservas internacionais* funcionam como colchão. O BC também edita as normas do mercado e regula a movimentação de capitais.

=== Operações típicas

- *Exportação:* o exportador recebe moeda estrangeira e a converte em reais; pode contratar *ACC/ACE* (adiantamento) para financiar a produção.
- *Importação:* o importador compra moeda para pagar o fornecedor; pode financiar a operação.
- *Câmbio financeiro:* investimentos e remessas, empréstimos e financiamentos.
- *Turismo e cartão internacional:* compra de moeda em espécie ou uso do cartão, com IOF e spread.
- *IOF câmbio:* alíquotas variam por tipo de operação e foram alteradas várias vezes; conferir a regra vigente.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Marco cambial], [Lei 14.286/2021 e regulamentação do CMN e do BCB],
  [IOF câmbio], [Decretos do Poder Executivo],
  [PTAX], [Metodologia do Banco Central],
  [Capitais brasileiros no exterior (DCBE)], [Normas do Banco Central],
  [Operações com derivativos cambiais], [Normas do CMN e do BCB; regulamentos da B3],
)

== Matemática do Câmbio

=== Cotações, spread e taxas cruzadas

Se USD/BRL $= "5,00"$ (R\$ por dólar), então BRL/USD $= 1 / "5,00" = "0,20"$. Uma *taxa cruzada* sai da composição: EUR/BRL $=$ EUR/USD $times$ USD/BRL. Com EUR/USD $= "1,10"$ e USD/BRL $= "5,00"$, EUR/BRL $= "5,50"$.

=== Arbitragem triangular

Se o mercado cota EUR/BRL a R\$ 5,60, mas a taxa implícita é de R\$ 5,50, há arbitragem: compra-se dólar com reais, euros com dólares e vendem-se euros por reais. Com R\$ 100.000: $100.000 / "5,00" = 20.000$ dólares; $20.000 / "1,10" = "18.181,82"$ euros; $"18.181,82" times "5,60" = "101.818,18"$ reais: lucro de *R\$ 1.818,18*, sem risco. Essas oportunidades desaparecem em segundos.

=== Paridade coberta de juros (CIP)

Duas formas de ter reais em $T$: aplicar em reais à taxa $r_("BRL")$; ou converter em dólar, aplicar à taxa $r_("USD")$ e vender o dólar a termo. Sem arbitragem:
$ F = S times ((1 + r_("BRL")) / (1 + r_("USD")))^T $
Com $S = "5,00"$, $r_("BRL") = "13,7"\%$, $r_("USD") = "4,5"\%$ e $T = "0,25"$ (90 dias): $F = "5,00" times ("1,137" / "1,045")^("0,25") approx "5,11"$. O *prêmio a termo* é de cerca de 2,1% em 90 dias. Essa diferença reflete o *diferencial de juros*, não uma previsão do dólar futuro.

=== Paridade do poder de compra e câmbio real

$ e_("real") = e times P^* / P $
Se $e$ fica constante em R\$ 5,00 e a inflação é 5% no Brasil e 3% nos EUA, $e_("real") = "5,00" times "1,03" / "1,05" = "4,90"$: houve *valorização real* do real. Desvios persistentes de PPC são comuns; o câmbio pode ficar "caro" ou "barato" por longos períodos.

=== Retorno de um ativo no exterior em reais

$ 1 + R_("BRL") = (1 + R_("ativo")) times (1 + Delta e) $
com $Delta e$ a variação do câmbio (R\$ por US\$). Ativo que sobe $10\%$ em dólares e dólar que cai $8\%$: $"1,10" times "0,92" - 1 = "1,2"\%$. Se o dólar subisse $8\%$: $"1,10" times "1,08" - 1 = "18,8"\%$.

=== Custo de dívida em moeda estrangeira

$ 1 + c_("BRL") = (1 + c_("USD")) times (1 + Delta e) $
Dívida de US\$ 1 milhão com juros de 6% ao ano: se o dólar sobe 15% no ano, o custo em reais é $"1,06" times "1,15" - 1 = "21,9"\%$; se o dólar fica estável, 6%. Com *hedge* por swap que converte a dívida em CDI, o custo vira o CDI mais o spread contratado, independentemente do câmbio.

=== Exposição cambial líquida

A *posição líquida* de uma empresa é $"Ativos em moeda estrangeira" - "Passivos em moeda estrangeira" + "Receitas futuras" - "Despesas futuras"$ nessa moeda. Uma posição comprada em dólar perde se o dólar cai; uma vendida perde se o dólar sobe. O hedge ajusta a posição líquida ao nível desejado.

== Exemplos Graduados

=== Nível 1 — Cotação e conversão

Dólar a R\$ 5,00 e spread de 1% para o cliente: compra a R\$ 5,05 e vende a R\$ 4,95. Com R\$ 10.000, o cliente compra $10.000 / "5,05" = "1.980,20"$ dólares; se vende de volta no mesmo dia, recebe $"1.980,20" times "4,95" = "9.801,98"$: o *custo de ida e volta* é de 2%.

=== Nível 2 — Câmbio real e competitividade

O câmbio nominal está em R\$ 5,00 e, em um ano, a inflação é de 5% no Brasil e 3% nos EUA. O câmbio real passa a R\$ 4,90 (valorização do real de 1,9%): um exportador que vende por US\$ 100 recebe R\$ 500 de receita, mas seus custos em reais subiram 5%; a margem diminui. Para manter a competitividade real, o dólar teria de ir a $"5,00" times "1,05" / "1,03" = "5,10"$.

=== Nível 3 — Hedge de exportador e importador

Exportador a receber US\$ 1.000.000 em 6 meses vende 20 contratos de dólar (US\$ 50.000 cada). Se o dólar sobe, ganha na receita e perde no futuro; se cai, o contrário. O resultado fica próximo do preço do futuro. Importador com pagamento de US\$ 500.000 em 90 dias compra 10 contratos; se o dólar sobe, o ganho no futuro compensa o custo maior. O *forward* de 90 dias pela CIP é de R\$ 5,11: o importador, que compra dólar a termo, paga o prêmio do diferencial de juros; o exportador, que vende, recebe esse prêmio.

=== Nível 4 — Investimento no exterior e dívida em dólar

Uma carteira de ações americanas rende 10% em dólares em um ano, enquanto o dólar passa de R\$ 5,00 para R\$ 4,60 (queda de 8%): o retorno em reais é de 1,2%. Uma empresa com dívida de US\$ 10 milhões a 6% e receita só em reais tem custo de 21,9% ao ano se o dólar subir 15%: uma alta cambial pode transformar uma dívida barata em um problema de caixa, daí o *hedge por swap* para CDI.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Reino Unido, 1992 — "Quarta-feira Negra"], [A libra deixou o mecanismo cambial europeu após ataque especulativo; o Banco da Inglaterra não conseguiu defender a paridade], [Câmbio fixo sem fundamentos é vulnerável],
  [Brasil, 1999], [O real deixou a banda cambial e passou a flutuar, com forte desvalorização no início], [Âncoras cambiais podem romper; regime de metas depois dá estabilidade],
  [Brasil, 2002], [Incerteza eleitoral levou o dólar a cerca de R\$ 4, com alta do risco-país], [Risco percebido move o câmbio],
  [Brasil, 2008], [Crise global: o dólar disparou de cerca de R\$ 1,60 para perto de R\$ 2,50; empresas com derivativos cambiais perderam bilhões], [Hedge mal calibrado vira especulação],
  [Suíça, 2015], [O banco central retirou o piso do franco e a moeda valorizou-se de forma abrupta], [Intervenções podem ser retiradas sem aviso],
  [Reino Unido, 2016], [A libra caiu de forma acentuada após o resultado do plebiscito do Brexit], [Choques políticos geram saltos cambiais],
  [Brasil, 2020], [Pandemia: o dólar chegou a perto de R\$ 6 em meados do ano], [Choques globais levam a fuga para ativos seguros],
  [Brasil, 2024], [O dólar passou de R\$ 6 diante de preocupações fiscais e do cenário externo], [A percepção fiscal pesa no câmbio],
)

Os resumos acima são fatos amplamente noticiados; confira valores e datas em fontes primárias.

== Comparativos e Quando Usar Cada Instrumento

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Instrumento], [Vantagem], [Cuidado], [Quando usar]),
  [Dólar futuro (DOL, WDO)], [Líquido; poucos custos; ajuste diário], [Margem; descasamento de vencimento], [Hedge de curto prazo e especulação],
  [Termo (NDF)], [Personalizável], [Risco de contraparte; sem ajuste diário], [Fluxos com data definida],
  [Opções de dólar], [Proteção com ganho preservado; custo de prêmio], [Prêmio], [Incerteza sobre o fluxo ou o cenário],
  [Swap cambial], [Converte dívida em CDI], [Risco de crédito; marcação a mercado], [Passivos em dólar de longo prazo],
  [Natural hedge], [Casar receitas e custos na mesma moeda], [Nem sempre é possível], [Empresas exportadoras com insumos importados],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Perfil], [Dólar sobe], [Dólar cai]),
  [Exportador], [Ganha receita em reais], [Perde margem],
  [Importador], [Perde (insumos mais caros)], [Ganha],
  [Empresa com dívida em dólar sem hedge], [Dívida cresce em reais], [Dívida diminui],
  [Investidor com ativos no exterior], [Ganha em reais], [Perde em reais],
  [Turista brasileiro], [Viagem mais cara], [Viagem mais barata],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Confundir câmbio *nominal* e *real*.
2. Ver o forward como previsão do dólar futuro (ele reflete juros).
3. Deixar dívida em dólar sem hedge porque "o dólar não sobe".
4. Hedgear um volume maior que a exposição real.
5. Ignorar spread, IOF e tarifas em operações de varejo.
6. Esquecer o efeito do câmbio ao avaliar um investimento externo.
7. Considerar o PTAX como cotação de compra e venda do cliente.
8. Pensar que o câmbio flutuante elimina o risco de política cambial.

*Casos-limite*
- *Hedge imperfeito:* vencimentos e valores raramente coincidem; há risco de base.
- *Dias não úteis nos dois países:* a liquidação do spot é em D+2, considerando feriados em ambos.
- *Dividendos e remessas:* a data de conversão altera o resultado.
- *Moeda de apresentação:* empresas com subsidiárias no exterior têm efeito de conversão (translacional).
- *NDF e PTAX:* a liquidação costuma ser pela PTAX de uma data de referência.
- *Cartão internacional:* a cotação do dia da fatura pode diferir da data da compra.

== Exercícios

*Nível 1 — Básico*
1. USD/BRL = 5,00. Qual o BRL/USD?
2. Com EUR/USD = 1,10 e USD/BRL = 5,00, qual o EUR/BRL?
3. Com dólar a R\$ 5,00 e spread de 1% (5,05 na compra e 4,95 na venda), qual o custo de ida e volta?
4. Diferencie câmbio fixo e flutuante.
5. Qual o papel da PTAX?
6. Quem ganha com a alta do dólar: exportador ou importador?
7. O que é carry trade?
8. Em geral, qual o prazo de liquidação de uma operação spot?

*Nível 2 — Intermediário*
9. Calcule o forward de 90 dias com $S = "5,00"$, $r_("BRL") = "13,7"\%$, $r_("USD") = "4,5"\%$ (base 360 dias).
10. Uma ação sobe 10% em dólares e o dólar cai 8%. Retorno em reais?
11. Dívida de US\$ 1 milhão a 6% ao ano; dólar sobe 15%. Custo em reais?
12. Câmbio nominal de R\$ 5,00, inflação de 5% (Brasil) e 3% (EUA). Câmbio real?
13. Hedge: quantos contratos de dólar (US\$ 50.000) para US\$ 1.000.000?
14. Importador com US\$ 500.000 a pagar em 90 dias: quantos contratos para hedge?
15. Arbitragem triangular com USD/BRL = 5,00, EUR/USD = 1,10 e EUR/BRL a 5,60: lucro por R\$ 100.000.
16. Câmbio de R\$ 5,00 com inflação de 5% (BR) e 3% (EUA): que câmbio manteria a competitividade real?

*Nível 3 — Avançado*
17. Deduza a CIP por arbitragem (não arbitragem entre duas formas de obter reais em $T$).
18. Por que o forward não é previsão do dólar futuro?
19. Uma empresa tem ativos de US\$ 5 milhões e passivos de US\$ 12 milhões; receitas esperadas em dólar de US\$ 2 milhões. Qual a posição líquida e o efeito de uma alta do dólar?
20. Uma carteira americana rende 10% em dólar e o real se valoriza 8%. Qual o retorno em reais? E se o real se desvalorizar 8%?
21. Compare hedge com futuros e com opções para um exportador com receita incerta.
22. Explique o efeito de uma alta de 2 pontos nos juros dos EUA sobre o câmbio via diferencial de juros.

== Gabarito Comentado

*Nível 1*
1. $1 / "5,00" = "0,20"$.
2. $"1,10" times "5,00" = "5,50"$.
3. $10.000 / "5,05" times "4,95" = "9.801,98"$: custo de cerca de *2%*.
4. No fixo, o banco central mantém a paridade; no flutuante, o mercado determina o preço.
5. É a cotação média calculada pelo BC, usada como referência para liquidar contratos.
6. O *exportador* (receita em dólar, custos em reais).
7. Tomar emprestado em moeda de juro baixo para aplicar em moeda de juro alto, ganhando o diferencial enquanto o câmbio não se move contra.
8. D+2 (dois dias úteis).

*Nível 2*
9. $"5,00" times ("1,137" / "1,045")^("0,25") = "R$" "5,11"$.
10. $"1,10" times "0,92" - 1 = "1,2"\%$.
11. $"1,06" times "1,15" - 1 = "21,9"\%$.
12. $"5,00" times "1,03" / "1,05" = "R$" "4,90"$.
13. $1.000.000 / 50.000 = 20$ contratos vendidos.
14. $500.000 / 50.000 = 10$ contratos comprados.
15. $100.000 / "5,00" / "1,10" times "5,60" - 100.000 = "R$" "1.818,18"$.
16. $"5,00" times "1,05" / "1,03" = "5,10"$.

*Nível 3*
17. Opção A: R\$ 1 aplicado em reais rende $(1 + r_("BRL"))^T$. Opção B: converte em $1 / S$ dólares, aplica a $(1 + r_("USD"))^T$ e vende o dólar a termo $F$: $(1 / S)(1 + r_("USD"))^T F$. Igualando, $F = S ((1 + r_("BRL")) / (1 + r_("USD")))^T$.
18. O forward é a taxa que *elimina arbitragem* dado o diferencial de juros; o dólar futuro pode ser maior ou menor, conforme os eventos.
19. Posição líquida em dólar: $5 - 12 + 2 = -5$ milhões (vendida). Uma alta do dólar *aumenta o passivo líquido em reais* e causa prejuízo.
20. Real valoriza 8%: $"1,10" times "0,92" - 1 = "1,2"\%$; real desvaloriza 8%: $"1,10" times "1,08" - 1 = "18,8"\%$.
21. *Futuros:* travam o preço e eliminam ganho e perda, com ajuste diário; *opções:* protegem contra a queda do dólar mantendo o ganho em caso de alta, ao custo do prêmio; úteis quando a receita é incerta.
22. Juros maiores nos EUA reduzem o diferencial a favor do Brasil, diminuindo o apelo do carry; o capital tende a sair e o dólar a subir, tudo mais constante.


== Balanço de Pagamentos, Repasse Cambial e Paridade Descoberta

=== Balanço de pagamentos

O *balanço de pagamentos* registra as transações do país com o resto do mundo. Em linhas gerais: *conta corrente* (balança comercial de bens, serviços, rendas primárias como juros e lucros remetidos, e rendas secundárias como transferências) e *conta financeira* (investimento direto, investimento em carteira, outros investimentos e variação de reservas internacionais), com erros e omissões. A identidade contábil é que o *saldo em conta corrente é financiado* por entradas líquidas de capital ou por queda de reservas. Exemplo ilustrativo (em unidades monetárias): exportações de bens de 300, importações de 250, serviços de −40, rendas primárias de −60 e secundárias de +5 resultam em conta corrente de $300 - 250 - 40 - 60 + 5 = -45$, ou *−2,25% do PIB* se este for de 2.000. Esse déficit precisa ser financiado: por exemplo, com investimento direto líquido de 55 e carteira de −10 (saída), total de 45. Déficits financiados por *investimento direto* (capital de longo prazo) são mais sólidos que os financiados por capital de carteira volátil, que pode reverter rapidamente em crises.

=== Repasse cambial (pass-through)

A desvalorização da moeda encarece importados e commodities cotadas em dólar e pressiona a inflação. O *coeficiente de repasse* mede quanto da depreciação chega aos preços. Com repasse de 0,2 (hipótese ilustrativa), uma depreciação de 20% eleva a inflação em cerca de $"0,2" times 20% = 4$ pontos percentuais ao longo do tempo. O repasse varia com o regime, a credibilidade do Banco Central, o grau de abertura e o estágio do ciclo; é por isso que o câmbio entra nas decisões do Copom (capítulo 2).

=== Paridade descoberta de juros e o carry trade

A *paridade descoberta* afirma que, sem arbitragem de risco, o diferencial de juros iguala a depreciação esperada: $ (1 + i) / (1 + i^*) = E[S_(t+1)] / S_t $. Com $i = "14,75"%$ e $i^* = "4,50"%$, a depreciação esperada seria de *9,8%*. Na prática, a paridade descoberta falha com frequência: moedas de juros altos tendem a não se depreciar tanto quanto o diferencial, o que sustenta o *carry trade* (captar em moeda barata e aplicar em moeda de juros altos). Se a moeda se deprecia apenas 5%, a operação rende $"1,1475" / ("1,045" times "1,05") - 1 = "4,6"%$ em reais sobre o custo de captação; se a depreciação for de 20%, o resultado é de $"1,1475" / ("1,045" times "1,20") - 1 = -"8,5"%$. O carry rende prêmios modestos na maior parte do tempo e *perdas bruscas* em crises, quando o capital volta para moedas seguras.

=== Elasticidades e a curva J

Depois de uma desvalorização, o saldo comercial pode piorar antes de melhorar (*curva J*): os preços sobem de imediato, mas as quantidades demoram a se ajustar. A *condição de Marshall-Lerner* diz que a desvalorização melhora o saldo comercial no longo prazo se a soma das elasticidades-preço das exportações e das importações, em módulo, for maior que 1. Por isso o câmbio sozinho nem sempre corrige déficits externos.

== Exercícios Complementares: Repasse e Carry

1. Com repasse cambial de 0,3 e depreciação de 15%, qual o efeito sobre a inflação? *Resposta:* cerca de $"0,3" times 15% = "4,5"$ pontos percentuais.
2. Com juros de 14,75% no Brasil e 4,5% nos Estados Unidos, qual o retorno do carry em reais se a moeda se desvalorizar 3%? *Resposta:* $"1,1475" / ("1,045" times "1,03") - 1 approx "6,6"%$.

== O Marco Legal do Câmbio e o Custo Efetivo de Comprar Moeda

=== O que diz a lei

A *Lei 14.286/2021* (o marco legal do câmbio) dispõe sobre o mercado de câmbio brasileiro, o capital brasileiro no exterior, o capital estrangeiro no País e a prestação de informações ao Banco Central. Conferido no texto publicado pela Câmara dos Deputados nesta sessão: as operações de câmbio podem ser realizadas *livremente, sem limitação de valor*, observados a legislação, as diretrizes do CMN e o regulamento do Banco Central (art. 2º); a taxa de câmbio é *livremente pactuada* entre as instituições autorizadas e entre elas e seus clientes; as operações só podem ser feitas por *instituições autorizadas* pelo BCB (art. 3º); a instituição é responsável pela *identificação dos clientes* e pela prevenção de *lavagem de dinheiro* e *financiamento do terrorismo* (art. 4º), e o cliente é responsável pela *classificação da finalidade* da operação; e cabe ao Banco Central regulamentar o mercado, incluindo *swaps*, e supervisionar as instituições (art. 5º). Li apenas os artigos iniciais; as regras operacionais estão em regulamentos do CMN e do BCB, que mudam.

=== O custo efetivo total (VET)

O *valor efetivo total (VET)* é o que o cliente realmente paga por unidade de moeda: *cotação, spread, tarifas e impostos*. Exemplo ilustrativo: compra de US\$ 1.000 com cotação comercial de R\$ 5,00, spread da instituição de 1,2%, tarifa fixa de R\$ 30 e IOF de 3,5% (alíquota *ilustrativa*; confira a vigente). O valor-base é $1.000 times "5,00" times "1,012" = 5.060$; com IOF, $5.060 times "1,035" = "5.237,10"$; somando a tarifa, o total é *R\$ 5.267,10*, e o VET é de *R\$ 5,267 por dólar*, *5,3%* acima da cotação comercial. Comprar *dinheiro em espécie* ("dólar turismo") costuma ter spread maior: com spread de 5% e o mesmo IOF, o VET sobe a *R\$ 5,434* (8,7% acima da cotação). Por isso a comparação de custo deve ser feita pelo *VET*, e não pela cotação anunciada, e vale comparar cartões, contas internacionais e corretoras de câmbio.

=== Boas práticas

*Comparar o VET* em mais de uma instituição; *evitar* a conversão feita pela maquininha no exterior: ao pagar com cartão, prefira a cobrança na moeda do país onde está, e não em reais, para que a conversão seja feita pelo banco emissor pela taxa dele (compare as duas opções, pois o custo varia); *conferir* a finalidade e a documentação (o cliente classifica a finalidade da operação); e *declarar* bens e recursos no exterior quando exigido pela legislação tributária e cambial (capítulo 14).

== Hedge Cambial com Opções: o Collar do Exportador

=== A estrutura

Um exportador que vai receber US\$ 1.000.000 em alguns meses teme a queda do dólar. Vender dólar a termo (ou futuro) *trava* o preço, mas elimina também o ganho se o dólar subir. Um *collar* limita o risco com custo baixo: o exportador *compra uma opção de venda (put)* com preço de exercício de R\$ 4,90 (piso) e *vende uma opção de compra (call)* com preço de exercício de R\$ 5,50 (teto). Com prêmio pago de R\$ 0,12 pela put e recebido de R\$ 0,10 pela call (valores ilustrativos), o custo líquido é de R\$ 0,02 por dólar, e o dólar de referência é de R\$ 5,00.

=== Resultado em cada cenário

O valor efetivo recebido por dólar é $S + max(K_"put" - S, 0) - max(S - K_"call", 0) - "custo líquido"$:

#tabela(
  columns: (auto, auto, auto),
  header: ([Dólar no vencimento], [Valor efetivo por US\$], [Receita total]),
  [R\$ 4,20], [R\$ 4,880], [R\$ 4.880.000],
  [R\$ 4,90], [R\$ 4,880], [R\$ 4.880.000],
  [R\$ 5,20], [R\$ 5,180], [R\$ 5.180.000],
  [R\$ 5,50], [R\$ 5,480], [R\$ 5.480.000],
  [R\$ 6,00], [R\$ 5,480], [R\$ 5.480.000],
)

O exportador fica *protegido abaixo do piso* (recebe R\$ 4,88 por dólar, mesmo que a moeda caia a R\$ 4,20) e *abre mão dos ganhos acima do teto* (limitado a R\$ 5,48 por dólar). Entre os dois, participa do movimento do dólar. O collar sem custo (prêmios iguais) é comum; aqui o custo é pequeno.

=== Cuidados

A call vendida cria *risco de perda de oportunidade* (se o dólar disparar, o exportador não se beneficia acima do teto) e, se o exportador *não tiver* a receita em dólares prevista, a posição vira especulação. Há também *risco de contraparte e de margem*, o *efeito contábil e fiscal* do hedge e a *coerência entre prazo da opção e prazo da receita*. A decisão de hedge deve seguir a *política de risco* da empresa; os números são ilustrativos.

== Swap Cambial: Como o Banco Central Atua sem Vender Reservas

=== Mecânica

No *swap cambial tradicional*, o Banco Central assume a posição de quem *paga a variação do dólar mais um cupom em dólar* e *recebe a taxa de juros (CDI ou Selic)*, sobre um valor de referência em reais. Para simplificar, o exemplo abaixo ignora o cupom, que aumentaria um pouco o valor pago pelo Banco Central. É, economicamente, uma *venda de dólar a termo* sem uso das reservas: oferece aos investidores proteção contra a alta do dólar. Considere um valor de referência de US\$ 1.000 milhões, dólar inicial de R\$ 5,00, CDI de 14% ao ano e prazo de 63 dias úteis. O valor em reais é de R\$ 5.000 milhões, e o CDI do período é de 3,33%. Se o dólar no vencimento for R\$ 5,40, a variação cambial é de 8,0%.

=== Resultado para o Banco Central

O Banco Central recebe $5.000 times (1 + "CDI") =$ R\$ 5.166 milhões e paga $5.000 times (1 + "variação cambial") =$ R\$ 5.400 milhões. O *resultado* é uma *perda de R\$ 234 milhões* para o Banco Central: quando o dólar *sobe mais* que o CDI do período, o BC *paga a diferença* em reais; quando sobe menos (ou cai), *recebe*. O investidor que comprou o swap (posição inversa) fica *protegido* contra a alta do dólar. O efeito prático é o de uma *venda de dólar a termo* sem reduzir as reservas internacionais; a liquidação é *em reais*, e o BC assume *risco* se o dólar subir muito.

=== Por que importa

O swap e a *linha de reservas* são ferramentas distintas: o primeiro oferece *hedge* e acalma o mercado sem consumir reservas, mas gera *custo fiscal potencial*; a segunda usa as reservas, que são limitadas. O BCB divulga o *estoque* dessas operações; confira dados vigentes. Os números são ilustrativos.

== Paridade do Poder de Compra Relativa: o Câmbio de Equilíbrio de Longo Prazo

=== A fórmula

A *PPC relativa* afirma que, no longo prazo, a taxa de câmbio nominal varia pela diferença entre as inflações: $ e_t = e_0 ((1 + pi) / (1 + pi^*))^t $, em que $e_0$ é o câmbio de um ano-base considerado de equilíbrio. Com câmbio-base de R\$ 5,00 por dólar, inflação brasileira de 4,5% e americana de 2,5%, o câmbio de equilíbrio evolui assim:

#tabela(
  columns: (auto, auto, auto),
  header: ([Anos], [Câmbio de equilíbrio pela PPC], [Desvalorização acumulada]),
  [1], [R\$ 5,10], [2,0%],
  [3], [R\$ 5,30], [6,0%],
  [5], [R\$ 5,51], [10,1%],
  [10], [R\$ 6,07], [21,3%],
)

=== Desvios e uso

Se, em 3 anos, o câmbio de mercado estiver em R\$ 6,20, ele estará 17,0% *acima* do câmbio de equilíbrio pela PPC (R\$ 5,30): o real está *desvalorizado* (subvalorizado) em termos reais, e seus bens são relativamente baratos. A PPC *funciona razoavelmente em horizontes muito longos*, mas os *desvios são grandes e persistentes* em horizontes curtos: o câmbio é afetado por *fluxos de capital*, *juros*, *termos de troca* e *humor de risco*. Por isso a PPC serve como *âncora de longo prazo* e *medida de competitividade* (câmbio real), e não para prever o câmbio do próximo trimestre. O resultado depende da *escolha do ano-base*, difícil de definir. Os números são ilustrativos.

== Estudo de Caso Resolvido: Hedge de um Exportador de Café

*Situação.* Um exportador receberá *US\$ 2 milhões em 6 meses*. O dólar está a *R\$ 5,00*; juros de 13,7% (reais) e 4,5% (dólares) ao ano.

*Passo 1 — Dólar futuro teórico.* $F = "5,00" times ("1,137" / "1,045")^("0,5") = "R$" "5,2155"$. Vender dólar a termo ou futuro trava *R\$ 5,2155*, acima do spot, porque o diferencial de juros é favorável a quem vende dólar a termo (o prêmio é o carrego).

*Passo 2 — Cenários em 6 meses.*

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Dólar em 6 meses], [Receita sem hedge (R\$)], [Receita com hedge (R\$)], [Diferença]),
  [4,60], [9.200.000], [10.430.907], [+1.230.907],
  [5,00], [10.000.000], [10.430.907], [+430.907],
  [5,60], [11.200.000], [10.430.907], [−769.093],
)

*Passo 3 — Interpretação.* Com hedge, a receita é *certa* em R\$ 10,43 milhões (ignorando base, margens e custos): o exportador abre mão de ganhar com a alta do dólar e se protege da queda. O hedge custa o *ganho extra potencial* (no cenário de R\$ 5,60, perde R\$ 769 mil frente à posição aberta). Uma *opção de venda (put) de dólar* protegeria a queda mantendo o ganho com a alta, ao custo do prêmio.

*Passo 4 — Operação.* Para US\$ 2 milhões vendem-se 40 contratos de dólar cheio (US\$ 50.000) ou 200 minis. Há *ajuste diário* e *margem*: se o dólar sobe, o futuro gera perdas diárias que exigem caixa, compensadas pela receita física só no fim. A empresa deve ter *liquidez* para as chamadas de margem.

*Conclusão.* O hedge troca *incerteza* por *previsibilidade*; deve cobrir só a *exposição real* (aqui, a receita esperada), com *política formal* aprovada pelo conselho.

== Resumo e Leituras Recomendadas

#checklist[
  - Câmbio é o preço de uma moeda em outra; no Brasil, flutua, com intervenções ocasionais do BC; o PTAX é a referência de liquidação.
  - Taxas cruzadas e arbitragem triangular garantem consistência; a CIP liga o forward ao diferencial de juros.
  - O retorno em reais de um ativo externo combina retorno do ativo e variação cambial; dívidas em dólar sem hedge são perigosas.
  - Exportadores ganham com a alta do dólar; importadores e endividados em dólar perdem; hedge com futuros, termo, opções e swaps.
  - Câmbio nominal e real são diferentes; o forward não prevê o dólar.
]

*Leituras recomendadas*
- KRUGMAN, Paul; OBSTFELD, Maurice. _Economia Internacional_. Pearson.
- EITEMAN, David et al. _Administração Financeira Multinacional_. Bookman.
- HULL, John. _Opções, Futuros e Outros Derivativos_. Bookman.
- Portais: Banco Central do Brasil (cotações, PTAX e regulação cambial) e B3 (contratos de câmbio).


= Imóveis, Commodities, Seguros e Finanças Sustentáveis

#objetivos(
  [Avaliar imóveis e fundos imobiliários por cap rate, P/VP, yield e comparar compra, aluguel e investimento financeiro.],
  [Entender o financiamento imobiliário, as garantias e os títulos de crédito do setor.],
  [Explicar como funcionam commodities, curvas de futuros (contango e backwardation) e o financiamento do agronegócio.],
  [Compreender o princípio dos seguros e os conceitos de ESG, títulos sustentáveis e mercado de carbono.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Leis, limites e dados citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*; tributação e regras de financiamento mudam com frequência.
]

== Contexto e Conceitos

=== O que são e por que importam

*Imóveis* são o maior ativo da maioria das famílias e uma classe de investimento clássica (renda de aluguel mais valorização). *Commodities* (metais, energia, produtos agrícolas) são insumos básicos negociados globalmente; o Brasil é grande exportador de soja, minério de ferro, petróleo, carnes e café, e seus preços afetam câmbio, inflação e o resultado das empresas. *Seguros* transferem riscos de eventos incertos e são a base de qualquer planejamento patrimonial. *Finanças sustentáveis* incorporam critérios ambientais, sociais e de governança (ESG) e riscos climáticos à tomada de decisão.

=== Como surgiram

Os seguros marítimos surgiram em cidades italianas e em Londres (_Lloyd's_, 1688); os fundos imobiliários (REITs) nasceram nos EUA em 1960 e, no Brasil, os FIIs foram criados pela *Lei 8.668/1993*. Os contratos de futuros agrícolas remontam ao século XIX em Chicago. O Brasil estruturou o *Sistema de Financiamento Imobiliário (SFI)* em 1997 (Lei 9.514), a *CPR* em 1994 e as letras do agronegócio em 2004. A agenda ESG ganhou força a partir de 2004 (relatório "Who Cares Wins") e dos Acordo de Paris (2015).

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Cap rate], [Aluguel líquido anual ÷ valor do imóvel],
  [Vacância], [Parcela do espaço desocupado],
  [P/VP (FII)], [Preço da cota ÷ valor patrimonial por cota],
  [FII tijolo, papel, FoF], [Fundos que investem em imóveis, em recebíveis ou em outros FIIs],
  [LTV], [Valor financiado ÷ valor do imóvel],
  [SFH e SFI], [Sistema Financeiro da Habitação; Sistema de Financiamento Imobiliário],
  [Alienação fiduciária], [Imóvel em propriedade do credor até a quitação],
  [ITBI e IPTU], [Imposto de transmissão e imposto predial municipal],
  [Commodity], [Bem padronizado e negociado globalmente],
  [Spot e futuro], [Preço à vista e preço a termo],
  [Contango e backwardation], [Futuro acima do spot; futuro abaixo do spot],
  [CPR, CDCA, CRA, LCA, Fiagro], [Instrumentos de financiamento do agronegócio],
  [Prêmio e apólice], [Preço do seguro; contrato],
  [Sinistro e franquia], [Evento coberto; parcela do prejuízo a cargo do segurado],
  [Sinistralidade e índice combinado], [Sinistros ÷ prêmios; sinistralidade + despesas],
  [Resseguro e provisões técnicas], [Seguro do segurador; reservas para pagar sinistros],
  [ESG], [Critérios ambientais, sociais e de governança],
  [Títulos verdes e vinculados], [Dívida com uso de recursos ou condições ligados a metas sustentáveis],
  [Greenwashing], [Alegação exagerada ou falsa de sustentabilidade],
  [Crédito de carbono], [Direito que representa a redução ou remoção de uma tonelada de CO2 equivalente],
)

== Mecânica Detalhada

=== Imóvel físico: compra, aluguel e custos

*Custos de aquisição:* ITBI (municipal), escritura e registro, corretagem, avaliação. *Custos de posse:* IPTU, condomínio, seguro, manutenção, vacância. *Renda:* aluguel, tributado pelo IR na tabela progressiva para pessoa física (até 27,5%). *Venda:* ganho de capital tributado em alíquotas a partir de 15%, com *isenções* previstas em lei (por exemplo, para imóveis residenciais de baixo valor ou com reinvestimento em outro imóvel em até 180 dias, nos termos da lei); confira as regras vigentes.

=== Fundos imobiliários

Os FIIs são condomínios que investem em imóveis ou títulos imobiliários, com cotas negociadas na B3. Devem distribuir *ao menos 95%* do resultado apurado em base de caixa a cada semestre (a maioria distribui mensalmente). Rendimentos são, em geral, *isentos de IR para pessoa física* (cumpridos requisitos, como fundo com número mínimo de cotistas e negociação em bolsa), e o ganho de capital na venda das cotas é tributado a 20%. *Conferência (páginas do portal da CVM e da Caixa, via busca, nesta sessão):* a CVM confirma o *IR de 20%* sobre ganhos na venda de cotas; a isenção dos rendimentos para pessoa física depende de *cotas negociadas em bolsa ou balcão organizado* e de limites de participação (cotista com 10% ou mais das cotas, ou com direito a mais de 10% dos rendimentos, perde a isenção). Lido no texto consolidado da *Lei 8.668/1993* (Câmara dos Deputados): o art. 10, parágrafo único, exige a distribuição de *no mínimo 95% dos lucros apurados em regime de caixa*, com base em balanço ou balancete semestral encerrado em 30 de junho e 31 de dezembro; o art. 17 prevê IR na fonte de *20%* sobre rendimentos distribuídos a qualquer beneficiário, regra que convive com a isenção da pessoa física (Lei 11.033/2004, art. 3º, como alterada pela Lei 14.754/2023); e o art. 18 sujeita a *20%* os ganhos na alienação ou resgate de cotas. Lido no texto consolidado da *Lei 14.754/2023* (publicado pela Câmara dos Deputados), o *art. 41* altera o art. 3º da Lei 11.033/2004: a isenção só é concedida a FII ou Fiagro com *no mínimo 100 cotistas* (antes, 50) e não vale para o conjunto de cotistas pessoas físicas ligadas que detenha *30% ou mais* das cotas. Uma norma da Receita que tratava disso (IN RFB 1.500/2014) aparece revogada pela IN RFB 2.299/2025, cujo texto não localizei. Confira a regra vigente.

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Tipo], [Ativos], [Risco principal]),
  [Tijolo (lajes, logística, shoppings, hospitais)], [Imóveis físicos com contratos de locação], [Vacância, inadimplência de inquilinos, preço da cota],
  [Papel], [CRIs e outros recebíveis atrelados a CDI ou IPCA], [Crédito e juros],
  [Fundo de fundos (FoF)], [Cotas de outros FIIs], [Camada extra de taxas; risco dos fundos investidos],
  [Híbrido e desenvolvimento], [Mistura de tijolo e papel; construção de empreendimentos], [Risco de execução e de obras],
)

=== Financiamento imobiliário

- *SFH:* Regras com limites de valor do imóvel e de financiamento, taxa de juros máxima regulada e possibilidade de usar o *FGTS*.
- *SFI:* Regras mais livres, com *alienação fiduciária* e securitização por *CRI*.
- *Funding:* *Poupança* (SBPE), *LCI*, *LIG*, *CRI* e recursos do FGTS.
- *Alienação fiduciária (Lei 9.514/1997):* o imóvel fica em propriedade fiduciária do banco até a quitação; em caso de mora, a retomada pode ocorrer de forma extrajudicial.
- *Sistemas de amortização:* SAC e Price (ver o capítulo de matemática financeira), com *indexadores* como TR, IPCA e taxas pré.
- *Consórcio:* Grupo de poupança para compra de bens, sem juros, com taxa de administração e sorteio ou lance.

=== Commodities e futuros

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Grupo], [Exemplos], [Determinantes de preço]),
  [Agrícolas], [Soja, milho, café, boi gordo, açúcar], [Clima, safra, estoques, câmbio, demanda global],
  [Metais], [Minério de ferro, ouro, cobre], [Demanda industrial (China), juros, dólar, aversão ao risco],
  [Energia], [Petróleo, gás], [Oferta (OPEP+), geopolítica, ciclo econômico],
)

*Estrutura a termo:* em *contango*, o futuro é maior que o spot (carrego positivo); em *backwardation*, é menor (escassez imediata). O preço de um futuro de commodity é dado por $F = S (1 + r + u - y)^T$, em que $u$ é o custo de armazenagem e $y$ o *rendimento de conveniência*. Para o *ouro*, não há conveniência relevante.

=== Financiamento do agronegócio

- *CPR (Cédula de Produto Rural):* Título do produtor para vender produção futura, com liquidação física ou financeira.
- *CDCA, CRA, LCA:* Títulos lastreados em crédito do agronegócio; isentos de IR para pessoa física (LCA e CRA emitidos até 2026; a partir de 2027, retenção de 5%, Lei 15.588/2026).
- *Fiagro:* Fundos de investimento nas cadeias agroindustriais.
- *Hedge:* Produtores vendem contratos futuros ou usam opções; consumidores industriais compram.

=== Seguros

O seguro funciona pelo *mutualismo*: muitos pagam um *prêmio* e poucos recebem a *indenização*. O segurador estima a *probabilidade* e o *valor médio* do sinistro, cobra o prêmio puro mais carregamento (despesas, margem), forma *provisões técnicas* e pode ceder parte do risco ao *resseguro*. Modalidades: vida, patrimonial, automóveis, saúde (regulada pela ANS), previdência, garantia e crédito. A *SUSEP* regula e supervisiona; o *CNSP* normatiza.

=== Finanças sustentáveis e ESG

- *Ambiental:* emissões, uso de recursos, biodiversidade e riscos físicos e de transição climática.
- *Social:* trabalho, diversidade, comunidade, saúde e segurança.
- *Governança:* conselho, controle, transparência e ética.
- *Instrumentos:* *títulos verdes*, *sociais* e *vinculados à sustentabilidade*; fundos ESG; índices (como o ISE da B3).
- *Mercado de carbono:* No Brasil, a *Lei 15.042/2024* instituiu o Sistema Brasileiro de Comércio de Emissões, com mercado regulado e voluntário.
- *Divulgações:* Cresce a exigência de relatórios de sustentabilidade alinhados a padrões internacionais.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [FII], [Lei 8.668/1993 e anexos da Resolução CVM 175],
  [SFI, CRI e alienação fiduciária], [Lei 9.514/1997],
  [LCI e LIG], [Lei 10.931/2004 e Lei 13.097/2015],
  [CPR e títulos do agro], [Lei 8.929/1994 e Lei 11.076/2004],
  [Seguros], [Decreto-Lei 73/1966; normas do CNSP e da SUSEP],
  [Saúde suplementar], [Lei 9.656/1998 e normas da ANS],
  [Mercado de carbono], [Lei 15.042/2024],
)

== Matemática: Imóveis, Commodities e Seguros

=== Cap rate e valor de um imóvel

$ "Cap rate" = "RL" / V #h(2em) V = "RL" / "Cap rate" $
em que $"RL"$ é a renda líquida anual (aluguel menos custos e vacância). Para aluguel mensal de R\$ 2.000, custos de R\$ 1.200 ao ano e IPTU/condomínio vago de R\$ 3.000, a renda líquida é de $24.000 - 1.200 - 3.000 = 19.800$; sobre um imóvel de R\$ 500.000, o cap rate é $"3,96"\%$ (e o bruto, $"4,8"\%$).

=== Comprar versus alugar e investir

O retorno total de comprar para alugar é a soma do *yield líquido* e da *valorização*: $R = "cap rate" + g_("imóvel")$. Com cap rate de 3,96% e valorização de 6% ao ano: 9,96%. Compare com a renda fixa líquida: CDB a 100% do CDI (13,65%) com IR de 17,5% rende 11,26% no ano, *acima* dos 9,96% do imóvel (sem contar alavancagem). Quem *aluga* para morar e investe a diferença ganha mais se a renda fixa líquida superar a soma de valorização mais aluguel evitado; o imóvel próprio traz, porém, benefícios de moradia, segurança e proteção contra aluguel.

=== Valuation de um FII

Com Gordon: $P = D_1 / (k - g)$ para um fundo com distribuição mensal $d$ (anual $D = 12 d$). Cota a R\$ 100 pagando R\$ 0,85 ao mês: *dividend yield de 10,2%* ao ano (simples). *P/VP:* se o valor patrimonial é R\$ 111,11 e a cota R\$ 100, P/VP $= "0,90"$ (desconto de 10%). Um desconto pode refletir risco ou oportunidade.

=== Ganho de capital em imóveis

Venda por R\$ 800.000 de imóvel adquirido por R\$ 500.000: ganho de R\$ 300.000; com alíquota de 15%, IR de R\$ 45.000 (regras de isenção e de redutor podem reduzir ou eliminar o imposto).

=== Preço de futuros de commodities

$ F = S (1 + r + u - y)^T $
Com ouro à vista a US\$ 2.000, juros de 4% e armazenagem de 0,5%: $F_(1) = 2.000 times "1,045" = 2.090$; o futuro de um ano é *4,5%* acima do spot: contango. Quando $y > r + u$ (escassez), o futuro cai abaixo do spot: backwardation.

=== Prêmio de seguro

$ "Prêmio puro" = p times L #h(2em) "Prêmio comercial" = "Prêmio puro" / (1 - "carregamento") $
Com probabilidade de sinistro de 1% e perda de R\$ 100.000, o prêmio puro é R\$ 1.000; com carregamento de 25%, o prêmio comercial é $1.000 / "0,75" = "R$" "1.333,33"$. O *índice de sinistralidade* é sinistros ÷ prêmios; o *índice combinado* soma despesas. Com sinistralidade de 60% e despesas de 30%, o índice combinado é 90%, e o resultado técnico é de 10% dos prêmios (mais o resultado financeiro).

=== Retorno de carbono e greenium

Em títulos verdes, o *greenium* é a diferença de yield entre o título verde e um equivalente convencional; um greenium de 10 pontos-base reduz o custo anual de uma dívida de R\$ 100 milhões em R\$ 100.000.

== Exemplos Graduados

=== Nível 1 — Cap rate e yield

Aluguel de R\$ 2.000 por mês sobre imóvel de R\$ 500.000: yield bruto de 4,8%. Descontados custos de R\$ 4.200 ao ano, a renda líquida é R\$ 19.800 e o cap rate é de 3,96%. Um FII que paga R\$ 0,85 por mês por cota de R\$ 100 tem *DY de 10,2%*.

=== Nível 2 — Imóvel versus renda fixa

Imóvel de R\$ 500.000: renda líquida de 3,96% mais valorização de 6% resulta em 9,96% ao ano. Um CDB a 100% do CDI líquido de IR (17,5%) rende 11,26%; uma *LCI a 90% do CDI* isenta (emitida até 2026) rende *12,21%* (o percentual incide sobre a taxa diária; a multiplicação direta daria 12,29%), e uma emitida a partir de 2027, com retenção de 5%, *11,60%*. A renda fixa vence em retorno esperado, sem a vacância, a iliquidez e as despesas do imóvel; o imóvel pode valorizar mais em certas regiões e ciclos.

=== Nível 3 — Contango, backwardation e hedge agrícola

Um produtor de soja espera colher em 6 meses e vende contratos futuros para travar o preço: se o preço cair, a receita física diminui, mas o ganho nos futuros compensa. Em contango, o produtor trava um preço acima do spot (favorável); em backwardation, o preço futuro é menor, e o hedge custa. A *CPR financeira* permite captar recursos hoje contra a produção futura, com o preço indexado.

=== Nível 4 — Seguro e resseguro

Uma seguradora com carteira de 10.000 apólices cobra prêmio comercial de R\$ 1.333,33 (prêmio puro de R\$ 1.000). A receita é de R\$ 13,3 milhões; sinistros esperados de R\$ 10 milhões (sinistralidade de 75% da receita) deixam R\$ 3,33 milhões para despesas e margem. Se ocorrer uma catástrofe (sinistros de R\$ 18 milhões), o resseguro limita a perda da seguradora. O *índice combinado* acima de 100% indica prejuízo técnico, que só o resultado financeiro pode compensar.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, 2007–2009 — Crise do _subprime_], [Crédito imobiliário a tomadores de baixa qualidade, securitizado e alavancado, levou à crise financeira global], [Securitização sem análise de crédito e alavancagem geram risco sistêmico],
  [Brasil, 2021–2022 — FIIs], [Alta dos juros derrubou o preço de muitas cotas de FIIs, mesmo com distribuições estáveis], [Preço de cota depende da taxa de juros; P/VP importa],
  [Brasil, 2013 — Boom imobiliário], [Expansão de crédito e preços altos em algumas regiões; correção posterior], [Ciclos imobiliários são longos e regionais],
  [Mundo, 2020–2022 — Commodities], [Energia e grãos subiram com a pandemia e a guerra na Ucrânia], [Choques de oferta afetam inflação e câmbio],
  [Mundo, 2020 — Petróleo negativo], [O contrato futuro de petróleo nos EUA fechou com preço negativo por falta de armazenagem], [Futuros dependem de armazenagem e liquidação física],
  [Brasil, 2022–2023 — Braiscompany e esquemas], [Esquemas de pirâmide prometendo retornos altos com commodities e criptoativos], [Promessas de retorno garantido são sinais de fraude],
  [Mundo, 2015 — Acordo de Paris], [Metas climáticas impulsionaram o mercado de títulos verdes e fundos ESG], [Regulação e política moldam capital sustentável],
  [Brasil, 2024 — Lei do mercado de carbono], [Criação do SBCE para regular emissões e créditos], [Novo mercado, com regras ainda em implementação],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Usar Cada Alternativa

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Alternativa], [Vantagens], [Riscos], [Quando usar]),
  [Imóvel direto], [Renda, bem de uso, proteção patrimonial], [Iliquidez, vacância, custos, concentração], [Quem tem capital e prazo longo e quer moradia],
  [FII], [Liquidez, diversificação, aportes pequenos], [Oscilação de preço e de juros], [Renda recorrente em carteira],
  [CRI e LCI], [Isenção de IR para PF nas emissões até 2026 (5% depois); lastro imobiliário], [Crédito e liquidez], [Renda fixa com benefício fiscal],
  [Commodities (ETFs e futuros)], [Diversificação; proteção contra inflação em alguns casos], [Alta volatilidade; contango; sem fluxo de caixa], [Parcela pequena da carteira],
  [Ouro], [Reserva de valor em crises], [Sem renda; preço volátil], [Proteção em cenários de estresse],
  [Seguros], [Proteção contra perdas catastróficas], [Custo; exclusões de cobertura], [Riscos que o patrimônio não suporta],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Sistema], [SFH], [SFI]),
  [Foco], [Habitação popular e média], [Financiamentos imobiliários em geral],
  [Funding], [Poupança e FGTS], [Mercado de capitais (CRI, LCI, LIG)],
  [Limites], [Valor máximo do imóvel e taxa regulada], [Livre negociação],
  [Garantia], [Alienação fiduciária ou hipoteca], [Alienação fiduciária],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Escolher FII só pelo yield alto: pode refletir queda de preço ou vacância.
2. Comprar imóvel "porque sempre valoriza" ou por pressão social.
3. Não considerar vacância, IPTU, condomínio e manutenção na renda líquida.
4. Ignorar o custo de oportunidade do capital imobiliário.
5. Comprar ETFs de commodities sem entender o contango.
6. Subestimar a importância da seguradora e das exclusões ao contratar seguros.
7. Acreditar em "fundos ESG" sem verificar a política efetiva.
8. Usar alavancagem imobiliária sem margem de segurança de renda.

*Casos-limite*
- *FII em liquidação ou com cotas ilíquidas:* o preço de venda pode ser muito menor que o patrimonial.
- *Amortização de cotas e rendimento não recorrente:* o yield pode incluir um item pontual.
- *Rendimentos isentos de FII:* dependem de requisitos legais.
- *Vencimento de CRI antecipado:* a securitizadora pode ter cláusulas de vencimento antecipado.
- *Sinistro e franquia:* a indenização é reduzida pela franquia e pode ter limites e carências.
- *Seguro-prestamista e venda casada:* tem regras sobre contratação voluntária.

== Exercícios

*Nível 1 — Básico*
1. Aluguel de R\$ 2.000 por mês sobre imóvel de R\$ 500.000: yield bruto anual?
2. Cota de FII de R\$ 100 paga R\$ 0,85 por mês. Qual o dividend yield anual simples?
3. O que é contango?
4. Qual o percentual mínimo de distribuição de resultado dos FIIs?
5. O que é alienação fiduciária?
6. Dê dois exemplos de commodities agrícolas e um de metal.
7. O que é franquia de um seguro?
8. O que significa greenwashing?

*Nível 2 — Intermediário*
9. Renda líquida de R\$ 19.800 sobre imóvel de R\$ 500.000: cap rate?
10. Cap rate de 3,96% e valorização de 6%: retorno total. Compare com CDB a 100% do CDI (13,65%) líquido de IR a 17,5%.
11. Cota a R\$ 100 com valor patrimonial de R\$ 111,11: P/VP?
12. Ouro à vista a US\$ 2.000, juros de 4%, armazenagem de 0,5%: futuro de 1 ano.
13. Probabilidade de sinistro de 1%, perda de R\$ 100.000 e carregamento de 25%: prêmio comercial.
14. Sinistralidade de 60% e despesas de 30%: índice combinado.
15. Imóvel vendido por R\$ 800.000, custo de R\$ 500.000, alíquota de 15%: IR.
16. LCI isenta (emitida até 2026) a 90% do CDI, com CDI de 13,65%: retorno anual.

*Nível 3 — Avançado*
17. Discuta se comprar um imóvel para morar é um investimento.
18. Explique por que contratos futuros de commodities podem ter retorno diferente da variação do preço à vista.
19. Um greenium de 10 pontos-base em dívida de R\$ 100 milhões: economia anual.
20. Descreva o fluxo de uma operação de CRI.
21. Calcule o valor de um imóvel com renda líquida de R\$ 40.000 ao ano e cap rate de mercado de 8%.
22. Por que a alavancagem no imóvel amplia ganhos e perdas? Dê um exemplo com LTV de 70%.

== Gabarito Comentado

*Nível 1*
1. $24.000 / 500.000 = "4,8"\%$ ao ano.
2. $"0,85" times 12 / 100 = "10,2"\%$.
3. Situação em que o preço do futuro está acima do à vista (carrego positivo).
4. *95%* do resultado apurado em base de caixa (a cada semestre).
5. O imóvel fica em propriedade do credor até a quitação, com retomada extrajudicial possível em caso de mora.
6. Soja e milho; minério de ferro (ou ouro).
7. Parcela do prejuízo que fica a cargo do segurado.
8. Alegação exagerada ou falsa de práticas sustentáveis.

*Nível 2*
9. $19.800 / 500.000 = "3,96"\%$.
10. $"3,96"\% + 6\% = "9,96"\%$; CDB líquido: $"13,65"\% times "0,825" = "11,26"\%$: a renda fixa líquida rende mais.
11. $100 / "111,11" = "0,90"$.
12. $2.000 times "1,045" = "US$" 2.090$.
13. $1.000 / "0,75" = "R$" "1.333,33"$.
14. $60\% + 30\% = 90\%$.
15. $15\% times 300.000 = "R$" 45.000$ (antes de isenções ou reduções).
16. O percentual incide sobre a taxa diária: *12,21%*. A multiplicação direta, $"0,90" times "13,65"\% = "12,29"\%$, é uma aproximação. Com a retenção de 5% das emissões a partir de 2027: 11,60%.

*Nível 3*
17. Em parte: gera *consumo de moradia* (aluguel evitado) e eventual valorização; mas tem custo de oportunidade, iliquidez, concentração e custos, de modo que o retorno financeiro pode ser inferior a alternativas; é também uma decisão de segurança e estilo de vida.
18. O retorno de um contrato futuro depende da *curva* (roll yield): em contango, rolar o contrato implica comprar mais caro e perder; em backwardation, ganha.
19. $100.000.000 times "0,10"\% = "R$" 100.000$ por ano.
20. Originadora cede os recebíveis, a securitizadora emite CRIs lastreados nesses créditos, em regime de patrimônio separado, investidores compram, e os pagamentos dos devedores remuneram os títulos.
21. $40.000 / "0,08" = "R$" 500.000$.
22. Com LTV de 70% (entrada de 30%), uma valorização de 10% do imóvel gera retorno de $10 / 30 = 33\%$ sobre a entrada; uma queda de 10% gera perda de 33%, e, a partir de 30% de queda, o patrimônio líquido zera.


== Alugar ou Comprar: o Custo de Oportunidade da Casa Própria

=== Yield de aluguel e custo de uso

A pergunta "alugar ou comprar?" compara o *aluguel* com o *custo de ser dono*. O *yield de aluguel* é $ "aluguel anual" / "valor do imóvel" $: um imóvel de R\$ 600.000 alugado por R\$ 2.400 por mês tem yield de $2.400 times 12 / 600.000 = "4,8"%$ ao ano. O *custo de uso* de quem compra é o *custo de oportunidade do capital* (o que o dinheiro renderia aplicado) mais os *custos de posse* (IPTU, condomínio, manutenção) menos a *valorização esperada*: com retorno líquido alternativo de 10,5% ao ano, custos de posse de 1,5% do valor e valorização de 5% ao ano, o custo de uso é de $"10,5"% + "1,5"% - 5% = "7,0"%$ ao ano, *maior* que o yield de aluguel de 4,8%. Nesse cenário, alugar custa menos que ser dono.

=== Uma simulação de 10 anos

Hipóteses (ilustrativas): imóvel de R\$ 600.000; custos de compra (ITBI, escritura, registro) de 4% e de venda de 6%; custos de posse de 1,5% do valor ao ano; valorização de 5% ao ano; aluguel inicial de 4,8% do valor ao ano, reajustado em 4,5% ao ano; retorno líquido da alternativa de 10,5% ao ano. O comprador gasta R\$ 624.000 no início e, ao fim de 10 anos, vende por $600.000 times "1,05"^10 times (1 - 6%)$, o que dá *R\$ 918.697*. O inquilino aplica os mesmos R\$ 624.000, paga o aluguel e usa o mesmo fluxo de caixa que o dono teria (aplicando a diferença, ou retirando do capital quando o aluguel excede os custos de posse): chega a *R\$ 1.293.892*. A diferença a favor de alugar, de cerca de R\$ 375 mil, vem do custo de oportunidade e dos custos de transação. O ponto de equilíbrio da valorização, nessas hipóteses, é de cerca de *8,9% ao ano*: só com valorização acima disso comprar vence.

=== Quando comprar faz sentido

Comprar vence quando os *juros reais são baixos*, o *yield de aluguel é alto* em relação ao retorno financeiro, a *valorização é elevada* ou o proprietário *mora por muitos anos* (diluindo os custos de transação). Há também *fatores não financeiros*: estabilidade, personalização, proteção contra reajustes e a poupança forçada. A principal armadilha é *ignorar o custo de oportunidade* (a entrada e as parcelas poderiam render juros) e os *custos de manutenção e de transação*. Com financiamento, entram ainda os juros e o seguro (o CET), e o risco de alavancagem (queda de preço com dívida). O resultado muda muito com as hipóteses: refaça a conta com os seus números.

== Custo de Carregamento, Contango e Backwardation em Números

=== O preço a termo de uma commodity

O preço futuro de uma commodity decorre do *custo de carregamento* (cost of carry): comprar hoje e guardar até o vencimento custa *juros* ($r$) e *armazenagem e seguro* ($u$), mas pode render um *rendimento de conveniência* ($y$) de ter o bem disponível (por exemplo, para produção). Em capitalização contínua, $ F = S e^((r + u - y) T) $. Para o *ouro*, que não tem rendimento de conveniência relevante, com preço à vista de US\$ 2.000 por onça, juros de 4,5%, armazenagem de 0,5% e prazo de 6 meses: $F = 2.000 e^("0,05" times "0,5") = "US$" "2.050,6"$, um prêmio de cerca de *2,5%* sobre o preço à vista. Esse preço é o que impede a arbitragem: se o futuro estivesse muito acima, compraria-se à vista e vendia-se o futuro até o preço convergir.

=== Contango e backwardation

Quando $F > S$ a curva está em *contango*: o futuro custa mais que o à vista, como no ouro acima. Quando $F < S$ está em *backwardation*, típico de bens com forte rendimento de conveniência, como petróleo em momentos de escassez. Para o petróleo com $S$ = US\$ 80, $r$ = 4,5%, $u$ = 3%, $y$ = 12% e prazo de 6 meses: $F = 80 e^(("0,045" + "0,03" - "0,12") times "0,5") = "US$" "78,2"$, abaixo do à vista, em *backwardation*. O ponto de equilíbrio é $y = r + u = "7,5"%$: acima disso a curva é invertida; abaixo, em contango.

=== Efeito sobre o investidor (roll yield)

Quem investe em commodities por meio de futuros precisa *rolar* os contratos. Em contango, comprar o contrato mais caro e vê-lo convergir ao preço à vista gera *perda de rolagem*: com à vista de US\$ 80 e futuro de US\$ 82, rolar custa cerca de $82/80 - 1 = "2,5"%$ por ciclo, o que corrói o retorno mesmo se o preço à vista ficar parado. Em backwardation, a rolagem rende ganho. Por isso fundos e ETFs de commodities podem ter retorno bem diferente do preço à vista da mercadoria, e a escolha entre produto físico, futuros e ações de produtores deve considerar a estrutura a termo.

=== Padrões de sustentabilidade e o risco de rótulos

Finanças sustentáveis dependem de *dados comparáveis*: padrões internacionais de divulgação (como os do *ISSB*, IFRS S1 e S2) e *taxonomias* que definem o que é "verde" estão em implantação em vários países, inclusive no Brasil, com prazos e obrigações que mudam; confira a regulamentação da CVM e do Banco Central. O risco para o investidor é o *greenwashing*: rótulo sustentável sem lastro. Perguntas úteis: qual é a *métrica*? Quem *verifica*? O que acontece se a *meta* não for cumprida (como nos títulos vinculados a metas)?

== Ganho de Capital na Venda de Imóvel e a Isenção por Reinvestimento

=== O ganho de capital

Ao vender um imóvel por mais do que o *custo de aquisição* declarado (acrescido de benfeitorias e de custos de aquisição documentados), a pessoa física apura *ganho de capital*, sujeito ao imposto de renda. Considere um imóvel comprado por R\$ 500.000 e vendido por R\$ 800.000: o ganho é de R\$ 300.000 e, a uma alíquota de 15% (primeira faixa; confira as faixas e o tratamento vigentes), o imposto é de *R\$ 45.000*. O imposto deve ser pago por *DARF* no mês seguinte ao recebimento, e a operação é informada na declaração anual. Há regras de *redução do ganho* para imóveis adquiridos há muitos anos (fatores de redução aplicados ao ganho, conforme o art. 40 da Lei 11.196/2005) e outras isenções específicas; o art. 40 e suas fórmulas devem ser conferidos no texto vigente.

=== Isenção por reinvestimento em imóvel residencial

O *art. 39 da Lei 11.196/2005*, conferido no texto consolidado da Câmara dos Deputados nesta sessão, isenta o ganho de capital da pessoa física residente no País na venda de imóveis residenciais, *desde que o produto da venda seja aplicado na compra de imóveis residenciais no País em até 180 dias* contados da celebração do contrato. Em caso de venda de mais de um imóvel, o prazo conta da primeira operação (§ 1º). A *aplicação parcial* implica *tributação proporcional* à parcela não aplicada (§ 2º), e a inobservância cobra o imposto com juros e multa (§ 4º). O benefício só pode ser usado *uma vez a cada cinco anos* (§ 5º). No exemplo, se o produto de R\$ 800.000 for *integralmente* reinvestido em imóvel residencial, o imposto é *zero*; se forem reinvestidos *R\$ 600.000* (75%), tributa-se a parcela *não aplicada* (25%) do ganho, isto é, R\$ 75.000, e o imposto a 15% é de *R\$ 11.250*; se forem reinvestidos *R\$ 400.000* (50%), tributa-se R\$ 150.000 e o imposto é de *R\$ 22.500*.

=== Cuidados

O prazo de 180 dias conta da *assinatura do contrato*, e não do recebimento; o imóvel adquirido deve ser *residencial* e *no País*; *financiamentos* e *consórcios* exigem atenção ao que se considera aplicação; e a documentação (contratos, escrituras, pagamentos) deve ser guardada. Como a norma pode ter sido alterada e há projetos em tramitação para mudar prazos, *confira a versão vigente* e, nos casos de valor alto, consulte um contador.

== Títulos Verdes e Vinculados à Sustentabilidade: o Custo do Rótulo

=== O prêmio verde (greenium)

Títulos *verdes* destinam os recursos a projetos com benefício ambiental; os *vinculados à sustentabilidade* (*sustainability-linked*) não restringem o uso dos recursos, mas *mudam o custo* se metas pré-definidas não forem cumpridas. Uma emissão verde costuma ter *demanda adicional*, o que pode reduzir o custo de captação em relação a um título equivalente sem rótulo: o *greenium*. Exemplo ilustrativo: um título de 7 anos, cupom anual igual à taxa de 12,50% do título convencional, é emitido ao par. Se o título verde equivalente é emitido a 12,15%, a diferença é de 35 pontos-base, e em uma emissão de R\$ 2.000 milhões a economia de juros é de $2.000 times "0,35"% =$ R\$ 7,0 milhões por ano. O mesmo cupom de 12,50% com a taxa de mercado verde de 12,15% implicaria um preço de R\$ 1.015,90 por R\$ 1.000 de valor de face (ágio de 1,59%): é o valor que o investidor aceita pagar pelo rótulo.

=== Metas e penalidades

Em um título *vinculado à sustentabilidade*, o descumprimento de uma meta (por exemplo, redução de emissões) eleva o cupom (*step-up*). Com um acréscimo de 25 pontos-base sobre R\$ 2.000 milhões, o custo extra é de R\$ 5,0 milhões por ano, ou R\$ 20,0 milhões nos 4 anos restantes. A *qualidade* dos indicadores (relevância, ambição e verificação independente) decide se o mecanismo *muda o comportamento* do emissor ou se é só um rótulo: metas fáceis, ou penalidades pequenas demais, geram *greenwashing*.

=== O que o investidor deve verificar

*Uso dos recursos* e relatórios de impacto; *segunda opinião* ou verificação por terceiros; *taxonomia* e padrões de divulgação aplicáveis; *consequências do descumprimento*. Rótulo não substitui *análise de crédito*: o risco do emissor é o mesmo. Os números são ilustrativos e as regras variam por jurisdição; confira a regulamentação aplicável.

== Estudo de Caso Resolvido: FII de Papel ou de Tijolo?

*Situação.* Um investidor compara dois FIIs. *FII A (papel):* cota de R\$ 100, rendimento de R\$ 1,10 por mês, *P/VP de 0,98*, carteira de CRIs atrelados ao CDI. *FII B (tijolo):* cota de R\$ 100, rendimento de R\$ 0,70 por mês, *P/VP de 0,85*, vacância de 12% em lajes corporativas.

*Passo 1 — Dividend yield.* A: $"1,10" times 12 / 100 = "13,2"\%$ ao ano; B: $"0,70" times 12 / 100 = "8,4"\%$. Pelo yield, A parece muito melhor.

*Passo 2 — Retorno total esperado.* Se o P/VP de cada fundo convergir para 1: A tem ganho de capital potencial de $1 / "0,98" - 1 = "2,0"\%$ e B, de $1 / "0,85" - 1 = "17,6"\%$. Retorno total aproximado em um ano: A $approx "15,2"\%$; B $approx "26,0"\%$ (se a convergência ocorrer e o rendimento se mantiver). Mas *convergência não é garantida*: pode haver um desconto *justificado* por vacância e por queda do valor dos imóveis.

*Passo 3 — Riscos.* *A (papel):* risco de crédito dos CRIs, sensibilidade à Selic (rendimento acompanha o CDI: cai se os juros caem) e de concentração. *B (tijolo):* vacância (12%), inadimplência, queda de aluguéis e do valor dos imóveis, liquidez dos ativos; o rendimento pode *cair* se a vacância subir ou subir se os contratos forem renovados com reajuste.

*Passo 4 — Comparação com a renda fixa.* Com CDI de 13,65% e IR de 17,5% sobre CDB (retorno líquido de 11,26%), o rendimento *isento* do A (13,2%) equivale a um CDB bruto de $"13,2"\% / "0,825" = 16\%$ (cerca de 117% do CDI). O B rende 8,4% isento (equivale a 10,2% bruto): *abaixo* da renda fixa, dependendo da recuperação do preço para compensar o risco.

*Conclusão.* Papel e tijolo respondem a *riscos diferentes*: o primeiro, ao crédito e aos juros; o segundo, ao ciclo imobiliário. A carteira de FIIs deve combinar tipos, limitar a concentração e olhar *P/VP, vacância, qualidade dos inquilinos e dos devedores*, e não só o yield.

== Resumo e Leituras Recomendadas

#checklist[
  - Cap rate = renda líquida ÷ valor; compare imóvel e FII com a renda fixa líquida e considere vacância e custos.
  - FIIs distribuem ao menos 95% do resultado; rendimentos são em geral isentos para PF; ganho de capital é de 20%.
  - Alienação fiduciária e securitização financiam o imóvel; SFH e SFI têm regras distintas.
  - Futuros de commodities refletem juros e armazenagem; contango e backwardation afetam o retorno; CPR, CRA e Fiagro financiam o agro.
  - Seguro é mutualismo: prêmio puro = p × L, com carregamento; índice combinado mede o resultado técnico.
  - ESG exige verificação da política real; greenwashing é risco.
]

*Leituras recomendadas*
- GELTNER, David et al. _Commercial Real Estate Analysis and Investments_. OnCourse.
- HULL, John. _Opções, Futuros e Outros Derivativos_. Bookman.
- ASSAF NETO, Alexandre. _Mercado Financeiro_. Atlas.
- Portais: B3 (FIIs, Fiagros e commodities), SUSEP, ANS, CVM, MAPA e CEPEA/ESALQ.


= Seguros, Previdência e Matemática Atuarial

#objetivos(
  [Explicar o princípio do mutualismo, a lei dos grandes números e a precificação de seguros (prêmio puro e comercial).],
  [Calcular valores atuariais simples: probabilidades de morte, anuidades, seguros de vida e prêmios nivelados com uma tábua de mortalidade.],
  [Interpretar indicadores de seguradoras (sinistralidade, índice combinado), provisões técnicas, solvência e resseguro.],
  [Relacionar seguros e previdência ao planejamento financeiro e à regulação (SUSEP, CNSP, PREVIC).],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Normas, tábuas e casos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. A tábua de mortalidade dos exemplos é *fictícia e simplificada*, usada só para ilustrar o método.
]

== Contexto e Conceitos

=== O que é e para que existe

O *seguro* é um contrato pelo qual o segurador, mediante um *prêmio*, assume o risco de um evento incerto e indeniza o segurado se ele ocorrer. Funciona porque, juntando *muitos riscos independentes*, a frequência de sinistros torna-se previsível (lei dos grandes números): cada um paga um valor pequeno e certo para evitar uma perda grande e incerta. Seguros protegem o patrimônio e a renda; a *previdência* e as *rendas vitalícias* tratam do *risco de longevidade* (viver mais do que o patrimônio).

=== Como surgiu

Os seguros marítimos aparecem em cidades-estado italianas e em Londres (_Lloyd's_, 1688); o cálculo atuarial nasce com *Halley* (tábua de mortalidade, 1693), *De Moivre* e *Gompertz* (lei de mortalidade, 1825). No Brasil, a *SUSEP* foi criada em 1966 (Decreto-Lei 73), junto ao *CNSP*; a previdência complementar foi regulada pelas *Leis Complementares 108 e 109 de 2001*.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Segurado, segurador e beneficiário], [Quem transfere o risco; quem o assume; quem recebe a indenização],
  [Apólice, prêmio e importância segurada], [Contrato; preço do seguro; valor máximo coberto],
  [Sinistro e franquia], [Evento coberto; parcela do prejuízo a cargo do segurado],
  [Risco, perigo e dano], [Possibilidade de perda; causa; prejuízo efetivo],
  [Mutualismo], [Os prêmios de muitos pagam os sinistros de poucos],
  [Prêmio puro e comercial], [Valor esperado das indenizações; puro mais despesas e margem],
  [Carregamento], [Acréscimo ao prêmio puro para despesas, comissões, tributos e lucro],
  [Sinistralidade e índice combinado], [Sinistros ÷ prêmios; sinistros mais despesas ÷ prêmios],
  [Provisões técnicas (PPNG, PSL, IBNR)], [Reservas para riscos não expirados, sinistros a liquidar e ocorridos e não avisados],
  [Resseguro, cosseguro e retrocessão], [Seguro do segurador; divisão de um risco entre seguradoras; resseguro do ressegurador],
  [Tábua de mortalidade], [Tabela de sobreviventes e mortos por idade],
  [Anuidade (renda atuarial)], [Série de pagamentos condicionada à sobrevivência],
  [Reserva matemática], [Valor presente das obrigações menos o das contribuições futuras],
  [Capital mínimo requerido e solvência], [Capital que a seguradora deve manter para suportar riscos],
  [Capitalização], [Produto de poupança com sorteios e resgate limitado],
  [Previdência aberta e fechada], [Planos de seguradoras e bancos; fundos de pensão],
)

== Mecânica Detalhada

=== Como funciona uma seguradora

1. *Subscrição:* avalia o risco do cliente e aceita, recusa ou precifica.
2. *Precificação:* estima a frequência e a severidade dos sinistros e acrescenta o carregamento.
3. *Emissão da apólice* e cobrança do prêmio.
4. *Provisionamento:* reserva parte do prêmio para sinistros futuros.
5. *Investimento das reservas:* o resultado financeiro complementa o resultado técnico.
6. *Regulação de sinistros:* apura e paga indenizações.
7. *Resseguro:* transfere riscos grandes ou correlacionados.

=== Ramos de seguro

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Ramo], [O que cobre], [Característica]),
  [Vida e acidentes pessoais], [Morte e invalidez], [Longo prazo; cálculo atuarial],
  [Patrimonial e residencial], [Incêndio, roubo, danos], [Curto prazo; catástrofes],
  [Automóvel], [Colisão, roubo, responsabilidade civil], [Alta frequência; classificação de risco],
  [Saúde], [Despesas médicas (planos regulados pela ANS)], [Inflação médica elevada],
  [Garantia e crédito], [Descumprimento de obrigações], [Risco de crédito],
  [Rural], [Perdas de safra], [Correlação climática],
  [Responsabilidade civil e D&O], [Danos a terceiros; administradores], [Severidade alta],
  [Resseguro], [Riscos de seguradoras], [Mercado global],
)

=== Provisões técnicas e solvência

- *PPNG (provisão de prêmios não ganhos):* parte do prêmio relativa ao período ainda não decorrido.
- *PSL (sinistros a liquidar):* sinistros avisados e ainda não pagos.
- *IBNR (ocorridos e não avisados):* estimativa de sinistros já ocorridos, mas ainda não comunicados.
- *Provisões matemáticas:* obrigações de longo prazo (vida e previdência).
- *Solvência:* a seguradora deve manter *patrimônio líquido ajustado* acima do *capital mínimo requerido*, que cobre riscos de subscrição, crédito, mercado e operacional.

=== Resseguro

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Tipo], [Como funciona], [Uso]),
  [Quota share (proporcional)], [O ressegurador assume uma fração fixa de cada risco e dos prêmios], [Capital e capacidade; carteiras novas],
  [Excedente de responsabilidade], [Assume o que excede um limite por risco], [Riscos grandes e heterogêneos],
  [Excesso de danos (_excess of loss_) e excesso de sinistralidade (_stop loss_)], [O primeiro paga o que passa de um valor por sinistro ou evento; o segundo, o que passa de um total ou índice de sinistralidade no ano], [Proteção contra catástrofes e picos],
)

=== Previdência e rendas

A *previdência aberta* (PGBL e VGBL) e a *fechada* (fundos de pensão) acumulam recursos na fase de contribuição e pagam benefícios na de concessão, que pode ser *renda vitalícia* (risco de longevidade com a seguradora) ou *prazo determinado*. A *tábua de mortalidade* e a *taxa de juros técnica* determinam o valor da renda: quanto maior a longevidade, menor a renda por real acumulado.

=== Regulação e supervisão

*CNSP* edita normas; *SUSEP* autoriza e fiscaliza seguradoras, resseguradoras, corretores e entidades abertas; *ANS* regula planos de saúde; *PREVIC* e o *CNPC* tratam da previdência fechada. Há exigências de *capital*, *governança*, *provisões*, *investimento das reservas* e *transparência* ao consumidor.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Sistema Nacional de Seguros Privados], [Decreto-Lei 73/1966],
  [Contrato de seguro], [Lei 15.040/2024 (marco legal dos seguros, em vigor desde 11/12/2025), que substituiu os arts. 757 a 802 do Código Civil],
  [Previdência complementar], [Leis Complementares 108 e 109/2001],
  [Tributação de previdência], [Lei 11.053/2004],
  [Planos de saúde], [Lei 9.656/1998 e normas da ANS],
  [Resseguro], [Lei Complementar 126/2007],
  [Capital e provisões], [Resoluções do CNSP e circulares da SUSEP],
)

== Matemática Atuarial

=== Prêmio puro e lei dos grandes números

O *prêmio puro* de um seguro é o valor esperado da indenização: $"PP" = p times L$. Com probabilidade de sinistro de 1% e perda de R\$ 100.000: $"PP" = 1.000$. O *prêmio comercial* acrescenta o carregamento $c$ (fração do prêmio comercial): $"PC" = "PP" / (1 - c)$; com $c = 25\%$: $1.000 / "0,75" = "1.333,33"$.

A *incerteza relativa* da frequência de sinistros em uma carteira de $n$ apólices independentes cai com $sqrt(n)$: o desvio-padrão relativo é $sqrt((1 - p) / (n p))$. Com $p = 1\%$: $n = 100$ dá cerca de 99,5% (grande incerteza); $n = 10.000$ dá cerca de 9,95%; $n = 1.000.000$, cerca de 1%. *Escala reduz risco por apólice.*

=== Tábua de mortalidade

Seja $l_x$ o número de sobreviventes na idade $x$ e $d_x = l_x - l_(x+1)$ as mortes. A probabilidade de sobreviver de $x$ a $x + t$ é $l_(x+t) / l_x$. Tábua fictícia: $l_(60) = 1.000$, $l_(61) = 990$, $l_(62) = 975$, $l_(63) = 950$, $l_(64) = 910$ (mortes: 10, 15, 25 e 40).

=== Anuidade vitalícia temporária

O valor presente atuarial de R\$ 1 pago ao fim de cada ano de 1 a 4, enquanto o indivíduo (60 anos) estiver vivo, à taxa $i = 6\%$ ($v = 1 / "1,06"$) é
$ a_(60:4) = sum_(t=1)^4 (l_(60+t) / l_60) v^t = "0,990" v + "0,975" v^2 + "0,950" v^3 + "0,910" v^4 = "3,3202" $
Para pagamentos no *início* de cada ano (anuidade antecipada, $t = 0$ a $3$): $dot.double(a)_(60:4) = 1 + "0,990" v + "0,975" v^2 + "0,950" v^3 = "3,5993"$.

=== Seguro de vida temporário e prêmio nivelado

O valor presente atuarial de R\$ 1 de capital segurado pago ao fim do ano da morte, nos próximos 4 anos:
$ A_(60:4) = sum_(t=0)^3 (d_(60+t) / l_60) v^(t+1) = "0,01" v + "0,015" v^2 + "0,025" v^3 + "0,040" v^4 = "0,07546" $
Para R\$ 500.000 de capital, o *prêmio único* é $500.000 times "0,07546" = 37.729$. O *prêmio anual nivelado*, pago no início de cada ano em que o segurado estiver vivo, é $P = A_(60:4) / dot.double(a)_(60:4) = "0,07546" / "3,5993" = "0,020964"$ por real de capital, isto é, *R\$ 10.482 por ano* para R\$ 500.000 de capital.

=== Renda a partir de um capital

Um capital de R\$ 100.000 financia uma renda temporária anual (início de ano, 4 anos, 6%, tábua acima) de $100.000 / "3,5993" = "R$" 27.784$ por ano. Se não houvesse risco de morte (certeza), a renda seria de $100.000 / (1 + 1 / "1,06" + 1 / "1,06"^2 + 1 / "1,06"^3) = 100.000 / "3,6730" = 27.226$: a possibilidade de morte (e devolução do saldo ao seguro) permite renda *maior* para os sobreviventes (*mutualização da longevidade*).

=== Indicadores de seguradoras

$ "Sinistralidade" = "Sinistros" / "Prêmios ganhos" #h(2em) "Índice combinado" = "Sinistralidade" + "Despesas" / "Prêmios" $
Com sinistralidade de 60% e despesas de 30%, o índice combinado é de 90% e o resultado técnico é de 10% dos prêmios, mais o resultado financeiro. Acima de 100%, há prejuízo técnico, que só o resultado financeiro pode compensar.

=== Resseguro quota share

Com cessão de 30%: sinistros brutos de R\$ 18 milhões geram recuperação de $"0,30" times 18 = "5,4"$ milhões e retenção de $"12,6"$ milhões; os prêmios cedidos também são de 30%. O ressegurador paga uma *comissão de resseguro* pelas despesas de aquisição.

=== Valor da proteção: prêmio e utilidade

Para um agente avesso ao risco com $U = sqrt(W)$, patrimônio de R\$ 900.000 e risco de perder R\$ 800.000 com probabilidade de 1%: valor esperado $= 892.000$; utilidade esperada $= "0,99" times sqrt(900.000) + "0,01" times sqrt(100.000) = "939,20" + "3,16" = "942,36"$; equivalente de certeza $= "942,36"^2 = 888.040$. O agente aceitaria pagar até $900.000 - 888.040 = 11.960$ de prêmio: acima do prêmio puro de R\$ 8.000, o que explica por que o seguro é atraente mesmo com carregamento.

== Exemplos Graduados

=== Nível 1 — Prêmio puro e comercial

Seguro residencial com probabilidade anual de sinistro de 0,5% e perda média de R\$ 200.000: $"PP" = 1.000$; com carregamento de 25%, $"PC" = "1.333,33"$. Se a seguradora tem 10.000 apólices, a receita é de R\$ 13,3 milhões e os sinistros esperados, R\$ 10 milhões.

=== Nível 2 — Índice combinado

Seguradora com prêmios de R\$ 100 milhões, sinistros de R\$ 65 milhões e despesas de R\$ 33 milhões: sinistralidade de 65%, índice combinado de 98%; resultado técnico de R\$ 2 milhões; com resultado financeiro de R\$ 8 milhões (reservas de R\$ 80 milhões a 10%), o resultado total é de R\$ 10 milhões antes de impostos. O *resultado financeiro* sustenta muitos ramos de longa cauda.

=== Nível 3 — Seguro de vida temporário

Segurado de 60 anos, capital de R\$ 500.000, 4 anos, tábua do capítulo, 6%: prêmio único de R\$ 37.729; prêmio nivelado de R\$ 10.482 por ano. Se a mortalidade real for 30% maior que a da tábua, o prêmio *puro* ficaria $30\%$ maior (R\$ 13.627) e a seguradora teria prejuízo técnico se mantiver o prêmio original: daí a importância de *tábuas atualizadas* e de margens de segurança.

=== Nível 4 — Previdência e longevidade

Um participante acumula R\$ 1.000.000 e quer renda vitalícia. Com anuidade vitalícia antecipada de fator $dot.double(a) = "14,5"$ (valor ilustrativo para sua idade e taxa técnica), a renda anual é de $1.000.000 / "14,5" = 68.966$ (R\$ 5.747 por mês). Se a expectativa de vida aumenta e o fator sobe para 16, a renda cai para R\$ 62.500 por ano (−9,4%). *Quanto maior a longevidade e menores os juros, menor a renda por real acumulado.*

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Londres, 1688 — Lloyd's], [Café de Edward Lloyd tornou-se ponto de encontro de seguradores marítimos], [Mutualização e especialização],
  [EUA, 2005 — Furacão Katrina], [Perdas seguradas de dezenas de bilhões de dólares], [Catástrofes exigem resseguro e capital],
  [EUA, 2008 — AIG], [A seguradora vendeu proteção de crédito (CDS) em grande escala e foi resgatada pelo governo], [Derivativos de crédito dentro de seguradoras criaram risco sistêmico],
  [Mundo, 2020 — Pandemia], [Sinistros em seguros de viagem, eventos e vida; discussões sobre cobertura de interrupção de negócios], [Cláusulas e exclusões importam],
  [Brasil, 2001 — LCs 108 e 109], [Reestruturação da previdência complementar], [Governança e regras de solvência],
  [Brasil, 2024 — Marco legal dos seguros], [Lei 15.040/2024 modernizou o contrato de seguro], [Regras de contrato mudam; leia a apólice],
  [Mundo, década de 2010 — Juros baixos], [Seguradoras de vida e previdência enfrentaram rendimentos baixos para cumprir garantias], [Descasamento de ativos e passivos de longo prazo],
  [Brasil, 2024 — Enchentes no Rio Grande do Sul], [Perdas seguradas e não seguradas elevadas], [Lacuna de proteção (_protection gap_)],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Usar Cada Produto

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Produto], [Protege contra], [Vantagem], [Limite]),
  [Seguro de vida], [Perda de renda familiar por morte ou invalidez], [Capital imediato aos beneficiários], [Prêmio cresce com a idade; exclusões],
  [Seguro patrimonial], [Perda de imóveis e bens], [Transfere riscos catastróficos], [Franquia e exclusões],
  [Seguro saúde], [Despesas médicas], [Acesso e proteção], [Reajustes elevados],
  [Previdência (PGBL e VGBL)], [Falta de renda na aposentadoria], [Benefício fiscal e sucessão], [Taxas e tributação],
  [Renda vitalícia], [Risco de longevidade], [Renda enquanto viver], [Perda de capital se morrer cedo],
  [Capitalização], [Nenhum risco; é poupança com sorteio], [Disciplina de poupança], [Rentabilidade baixa],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Aspecto], [Seguro de vida temporário], [Seguro de vida inteiro]),
  [Prazo], [Definido (por exemplo, 20 anos)], [Toda a vida],
  [Prêmio], [Mais baixo], [Mais alto, com componente de poupança],
  [Uso típico], [Proteger dependentes por um período], [Sucessão e proteção vitalícia],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Contratar seguro sem ler exclusões, carências e franquias.
2. Subsegurar para economizar: a indenização pode ser proporcional ao valor segurado.
3. Contratar seguro de vida com capital muito abaixo da necessidade da família.
4. Achar que previdência é só investimento e esquecer taxas e tributação.
5. Confundir capitalização com investimento de bom retorno.
6. Não informar corretamente o risco (declaração inexata pode perder cobertura).
7. Comparar apenas o prêmio e ignorar a solidez da seguradora.
8. Deixar de revisar coberturas após mudanças de vida.

*Casos-limite*
- *Má-fé e fraude:* geram perda de direito à indenização.
- *Sinistros de longa cauda (IBNR):* só são conhecidos anos depois.
- *Risco correlacionado:* catástrofes quebram a premissa de independência dos riscos.
- *Reajuste por faixa etária e por sinistralidade:* no seguro saúde, regulado pela ANS.
- *Rentabilidade de planos de renda:* depende da taxa técnica e da tábua.
- *Seguros de crédito e garantia:* têm risco de contraparte e correlação com ciclos.

== Exercícios

*Nível 1 — Básico*
1. Calcule o prêmio puro com probabilidade de 1% e perda de R\$ 100.000, e o prêmio comercial com carregamento de 25%.
2. O que é franquia?
3. O que é IBNR?
4. Defina índice combinado.
5. Diferencie resseguro e cosseguro.
6. O que é uma tábua de mortalidade?
7. Qual a diferença entre previdência aberta e fechada?
8. Cite dois órgãos reguladores de seguros e previdência.

*Nível 2 — Intermediário*
9. Sinistralidade de 60% e despesas de 30%: índice combinado e resultado técnico.
10. Com a tábua do capítulo (60, 61, 62, 63, 64: 1.000; 990; 975; 950; 910) e 6%, calcule $a_(60:4)$ (postecipada).
11. Calcule $A_(60:4)$.
12. Prêmio único e prêmio anual nivelado para R\$ 500.000 de capital.
13. Quota share de 30% com sinistros de R\$ 18 milhões: recuperação e retenção.
14. Desvio-padrão relativo da frequência para $n = 10.000$ e $p = 1\%$.
15. Renda anual de um capital de R\$ 100.000 com $dot.double(a)_(60:4) = "3,5993"$.
16. Renda anual de R\$ 1.000.000 com fator vitalício antecipado de 14,5 e de 16.

*Nível 3 — Avançado*
17. Deduza o prêmio nivelado de um seguro temporário.
18. Explique a lei dos grandes números aplicada a seguros e seus limites (risco correlacionado).
19. Seguradora com prêmios de R\$ 100 milhões, sinistros de R\$ 65 milhões e despesas de R\$ 33 milhões, reservas de R\$ 80 milhões a 10%: resultado total.
20. Calcule o efeito de uma mortalidade 30% maior sobre o prêmio puro de R\$ 10.482.
21. Compare seguro de vida temporário e seguro de vida inteiro.
22. Quanto um agente com $U = sqrt(W)$, patrimônio de R\$ 900.000 e risco de perda de R\$ 800.000 (1%) aceitaria pagar? Compare com o prêmio puro.

== Gabarito Comentado

*Nível 1*
1. $"PP" = "0,01" times 100.000 = 1.000$; $"PC" = 1.000 / "0,75" = "1.333,33"$.
2. Parcela do prejuízo que fica a cargo do segurado.
3. Sinistros já ocorridos, mas ainda não avisados à seguradora.
4. Sinistralidade somada à razão despesas/prêmios; abaixo de 100%, há lucro técnico.
5. *Resseguro:* a seguradora transfere parte do risco a um ressegurador; *cosseguro:* várias seguradoras dividem o mesmo risco diretamente com o segurado.
6. Tabela que mostra sobreviventes e mortos por idade, base dos cálculos atuariais.
7. *Aberta:* oferecida por seguradoras e bancos a qualquer pessoa; *fechada:* fundos de pensão, para grupos específicos.
8. SUSEP e CNSP (seguros e previdência aberta); PREVIC e CNPC (previdência fechada); ANS (saúde).

*Nível 2*
9. Índice combinado de $90\%$; resultado técnico de 10% dos prêmios.
10. $a_(60:4) = "3,3202"$.
11. $A_(60:4) = "0,07546"$.
12. Prêmio único de $500.000 times "0,07546" = "R$" 37.729$; nivelado de $500.000 times "0,020964" = "R$" 10.482$ por ano.
13. Recuperação de R\$ 5,4 milhões; retenção de R\$ 12,6 milhões.
14. $sqrt("0,99" / (10.000 times "0,01")) = "9,95"\%$.
15. $100.000 / "3,5993" = "R$" 27.784$ por ano.
16. $1.000.000 / "14,5" = 68.966$ por ano (R\$ 5.747 por mês); com 16: R\$ 62.500 por ano (−9,4%).

*Nível 3*
17. O valor presente dos prêmios (anuidade antecipada $P dot.double(a)$) deve igualar o valor presente dos benefícios $A$: $P dot.double(a) = A$, logo $P = A / dot.double(a)$.
18. Com riscos independentes, a frequência relativa converge para $p$ à medida que $n$ cresce; mas se os riscos são correlacionados (catástrofe, pandemia), o desvio relativo não cai com $sqrt(n)$, e o seguro precisa de capital e resseguro.
19. Resultado técnico $= 100 - 65 - 33 = 2$; resultado financeiro $= 8$; total de R\$ 10 milhões.
20. $10.482 times "1,30" = "R$" 13.627$.
21. O temporário cobre um período, com prêmio menor e sem valor de resgate; o de vida inteira cobre toda a vida, com prêmio maior e componente de poupança, usado em sucessão.
22. Equivalente de certeza de R\$ 888.040; prêmio máximo de R\$ 11.960 (maior que o puro de R\$ 8.000): o agente aceitaria o seguro com carregamento.


== Franquia, Coparticipação e Credibilidade: Preço Justo e Incentivos

=== O efeito da franquia sobre o prêmio puro

A *franquia* (ou dedutível) é o valor do sinistro que fica por conta do segurado; a seguradora paga só o que excede a franquia. Isso reduz o prêmio e atenua o *risco moral* (menos descuido e menos pequenas reclamações). Se a severidade $X$ tem distribuição exponencial de média $m$, o valor esperado pago acima da franquia $d$ é $ E[(X - d)^+] = m dot e^(-d / m) $. Com $m$ = R\$ 10.000, frequência de 0,1 sinistro por ano e franquia de R\$ 2.000, o pagamento esperado por sinistro é $10.000 times e^(-"0,2") = "R$" 8.187$, e o prêmio puro é de $"0,1" times 8.187 = "R$" "818,7"$, contra R\$ 1.000 sem franquia: *queda de 18,1%*. Se, além da franquia, houver *coparticipação* de 20% (o segurado paga 20% do que excede a franquia), o prêmio puro cai para $"0,8" times "818,7" = "R$" "654,9"$. A escolha ideal para o segurado compara a economia no prêmio com o risco que assume.

=== Credibilidade e bônus por não sinistralidade

Como saber quanto pesa o histórico individual na tarifa? A *credibilidade de Bühlmann* combina a experiência do segurado com a média do grupo: $ P = Z overline(x) + (1 - Z) mu $, com $Z = n / (n + k)$, em que $n$ é o número de anos de observação, $overline(x)$ a média do segurado, $mu$ a média do grupo e $k$ a razão entre a variabilidade dentro e entre os segurados. Com prêmio médio do grupo de R\$ 1.000, sinistros médios do segurado de R\$ 600 por ano, $n = 3$ e $k = 4$, $Z = "0,429"$ e o prêmio individual é de $"0,429" times 600 + "0,571" times 1.000 = "R$" "828,6"$. Com $n = 6$ anos, $Z = "0,6"$ e o prêmio cai para R\$ 760. O mecanismo de *bônus por ausência de sinistros* (e de *malus* após sinistros) aplica a mesma lógica: premia o bom histórico, reduz a seleção adversa e incentiva o cuidado. Os esquemas reais de bônus são definidos pelas regras de cada mercado e seguradora.

=== Reservas e a promessa de longo prazo

Em seguros de vida e previdência, as *provisões matemáticas* representam o valor presente das obrigações futuras menos o valor presente dos prêmios futuros; elas garantem que o dinheiro estará lá quando for devido. Seguros de curta duração têm provisões para *sinistros ocorridos e não avisados (IBNR)* e *prêmios não ganhos*. A regulação exige *capital mínimo* e testes de adequação das provisões (veja o capítulo 25 sobre regulação) para proteger os segurados.

== Previdência: Benefício Definido versus Contribuição Definida

=== Duas promessas diferentes

Em um plano de *benefício definido (BD)*, a entidade promete uma renda futura (por exemplo, 70% do último salário) e carrega o risco de investimento e de longevidade; em um plano de *contribuição definida (CD)*, promete-se apenas o aporte e a renda depende do saldo acumulado, de modo que o participante carrega esses riscos. A transição dos fundos de pensão de BD para CD ao longo das últimas décadas reflete a dificuldade de sustentar promessas fixas diante de juros menores e vida mais longa. O sistema público (RGPS) funciona, em essência, em *repartição*: contribuições de quem trabalha pagam os benefícios de quem se aposentou, o que torna o equilíbrio dependente da *demografia* e do *mercado de trabalho*.

=== Exemplo de benefício definido

Um plano promete renda de R\$ 7.000 por mês (70% de um salário de R\$ 10.000), por 20 anos de aposentadoria. Com retorno real de 4% ao ano, a *reserva necessária* na aposentadoria é de $7.000 times (1 - (1 + i)^(-240)) / i approx "R$" 1.162.368$ (em que $i$ é a taxa mensal equivalente). Para formá-la em 25 anos, a contribuição mensal necessária é de cerca de *R\$ 2.284* (22,8% do salário). Se os investimentos renderem *3%* reais (e não os 4% supostos), o saldo acumulado chega a R\$ 1.013.081, apenas *87%* do necessário, e o passivo do plano a 3% sobe a *R\$ 1.266.800* (cerca de 9% mais): surge um *déficit atuarial*, que o plano precisa equacionar com aportes adicionais, redução de benefícios ou ambos. Por isso a *taxa de juros atuarial (meta atuarial)* é uma premissa decisiva e regulada.

=== Exemplo de contribuição definida

No plano CD, o participante contribui com R\$ 1.000 por mês por 25 anos. Com retorno real de 4%, o saldo é de cerca de *R\$ 508.848* e a renda de 20 anos é de cerca de *R\$ 3.064 por mês*; com 3%, *R\$ 443.495* e *R\$ 2.451*; com 2%, *R\$ 387.874* e *R\$ 1.959*. A renda cai cerca de 36% entre o retorno de 4% e o de 2%: um ponto percentual de retorno real tem efeito grande ao longo de décadas, e o participante assume esse risco. A educação financeira, a escolha do perfil de investimento e os custos (taxa de administração e de carregamento) são decisivos.

=== Pontos de atenção

Para o participante, as perguntas são: *quem assume o risco*? *Qual a taxa de juros atuarial*? *Qual o custo total*? *Há portabilidade*? Para o sistema, a pressão é demográfica (mais idosos por trabalhador) e de juros. As regras do RGPS e da previdência complementar foram alteradas por reformas recentes; confira as regras vigentes junto aos órgãos competentes (INSS e PREVIC).

== Títulos de Capitalização: Quanto Custa a Chance de Ganhar

=== Como funciona

O *título de capitalização* combina *poupança* e *sorteios*: o cliente paga contribuições (únicas ou mensais) e, ao final do prazo, recebe de volta *uma parcela* do que pagou, atualizada por um índice de remuneração; o restante cobre *sorteios* e *despesas* da empresa. É regulamentado e supervisionado pela *SUSEP*. Exemplo ilustrativo: 12 parcelas mensais de R\$ 100 (total R\$ 1.200) e *resgate de R\$ 900* no final (75% do valor pago), mais a participação em sorteios mensais.

=== O custo implícito

Sem considerar prêmios de sorteios, o investidor paga R\$ 100 por mês durante 12 meses e recebe R\$ 900 no fim. A *taxa de retorno implícita* é negativa, de cerca de *−4,5% ao mês* (aproximadamente −42,6% ao ano, considerando as parcelas pagas no início de cada mês). Para comparar, aplicar os mesmos R\$ 100 por mês em uma aplicação que renda 0,6% ao mês levaria a cerca de *R\$ 1.248* ao final; a diferença para o resgate de R\$ 900 é de *R\$ 348*, o *custo* da chance de ganhar prêmios e das despesas. Para que o título compense, o *valor esperado dos prêmios* deveria ser de cerca de R\$ 348 por título, o que raramente ocorre: a esperança de prêmios é, por construção, menor, já que a empresa também cobre custos e margem. O título é, portanto, um *produto de consumo de sorteio com disciplina de poupança*, e não um investimento.

=== Quando faz sentido e cuidados

Pode servir como *poupança forçada* para quem não tem disciplina, ou em *modalidades com finalidades específicas* (garantia de aluguel, por exemplo), mas comparado com aplicações de baixo risco o custo é alto. Antes de contratar: leia *prazo de carência de resgate*, *percentual de resgate*, *índice de atualização*, *quantidade de sorteios* e *taxas*; verifique o *registro na SUSEP*; e compare o *valor total pago* com o *valor de resgate garantido*. Os números do exemplo são ilustrativos e não representam um produto real.

== Resseguro de Excesso de Danos: Retenção, Limite e Custo

=== A estrutura

No *resseguro de excesso de danos (excess of loss)*, a seguradora *retém* os sinistros até um valor (a *retenção*) e o ressegurador paga o que excede, até um *limite*. Considere uma cobertura de R\$ 4 milhões *em excesso de* R\$ 1 milhão (diz-se "R\$ 4 milhões xs R\$ 1 milhão"), com prêmio de R\$ 0,35 milhão por ano (valor ilustrativo). Para cada sinistro individual:

#tabela(
  columns: (auto, auto, auto),
  header: ([Sinistro], [Pago pelo ressegurador], [Retido pela seguradora]),
  [R\$ 0,6], [R\$ 0,0], [R\$ 0,6],
  [R\$ 1,8], [R\$ 0,8], [R\$ 1,0],
  [R\$ 3,2], [R\$ 2,2], [R\$ 1,0],
  [R\$ 7,5], [R\$ 4,0], [R\$ 3,5],
)

O sinistro de R\$ 7,5 milhões ultrapassa a cobertura total (R\$ 5 milhões): a seguradora fica com R\$ 3,5 milhões, isto é, a retenção de R\$ 1 milhão mais o excedente de R\$ 2,5 milhões acima do limite. A cobertura *limita a variância* dos resultados, mas não elimina o risco acima do limite.

=== Custo e benefício

O prêmio de R\$ 0,35 milhão é o *custo da estabilidade*: a seguradora abre mão de parte do lucro esperado para proteger o capital contra um sinistro raro e grande. Se a perda esperada coberta pelo ressegurador for menor que o prêmio (como é de esperar, já que o ressegurador cobra margem), a seguradora *paga para reduzir risco*. A escolha de retenção e limite equilibra *custo*, *capital exigido* (menos risco, menos capital) e *capacidade de absorver perdas*. Em catástrofes (furacões, enchentes), usam-se estruturas adicionais; o *risco de crédito do ressegurador* e a *concentração em poucos resseguradores* também devem ser monitorados. Os números são ilustrativos.

== Longevidade em Números: a Lei de Gompertz, a Expectativa de Vida e o Preço de uma Renda Vitalícia

*Nota:* esta seção usa uma *tábua teórica* (lei de Gompertz) com parâmetros hipotéticos, para ilustrar a matemática; ela *não* substitui as tábuas oficiais de mortalidade (do IBGE ou de mercado), usadas na precificação real.

=== A lei de Gompertz

Um modelo clássico da mortalidade adulta supõe que a *taxa instantânea de morte* cresce exponencialmente com a idade: $mu(x) = B c^x$. A probabilidade de sobreviver $t$ anos a partir da idade $x_0$ é $ S(x_0, t) = exp(-B c^(x_0) (c^t - 1) / ln c) $. Com $B = "2,5" times 10^(-5)$ e $c = "1,095"$, uma pessoa de 65 anos tem as seguintes probabilidades de sobreviver até:

#tabela(
  columns: (auto, auto),
  header: ([Idade], [Probabilidade de sobreviver]),
  [75 anos], [86,2%],
  [85 anos], [59,7%],
  [95 anos], [24,0%],
)

A *expectativa de vida adicional* aos 65 anos nesse modelo é de cerca de 22,2 anos. Para um casal de 65 anos, a probabilidade de *ao menos um* dos dois estar vivo aos 90 é de 66,2%, bem maior que a de cada um isolado (41,9%): é o *risco de longevidade do casal*, que o planejamento deve considerar.

=== Preço de uma renda vitalícia

O valor presente de uma renda anual de R\$ 12.000 (R\$ 1.000 por mês), paga no início de cada ano enquanto a pessoa viver, com taxa real de 4%, é de $sum 12.000 times S(65, t) / (1 + r)^t approx$ R\$ 173.273. Uma renda *certa de 20 anos* tem valor presente de R\$ 169.607: a vitalícia custa 2,2% mais nesse modelo, porque paga por mais tempo para quem sobrevive, mas deixa de pagar para quem morre cedo. A vitalícia *transfere o risco de longevidade* à seguradora (*mutualização*: quem morre cedo financia, em parte, quem vive muito), enquanto a renda certa por prazo fixo pode *acabar antes da pessoa*. Por isso rendas vitalícias complementam planos de previdência; as regras de produtos e a tributação devem ser conferidas.

== Estudo de Caso Resolvido: Catástrofe e Resseguro

*Situação.* Uma seguradora de patrimonial tem *10.000 apólices* com prêmio comercial de *R\$ 1.333,33* (prêmios de R\$ 13,33 milhões; sinistros esperados de R\$ 10 milhões; despesas próprias de 25% dos prêmios). Um evento climático extremo causa *R\$ 18 milhões de sinistros*. Ela tem *quota share de 30%* (com comissão de resseguro de 25% sobre o prêmio cedido) e *stop loss* que cobre a parcela dos sinistros retidos acima de R\$ 12 milhões.

*Passo 1 — Sem resseguro.* Resultado: $"13,33" - 18 - "0,25" times "13,33" = -"8,0"$ milhões (prejuízo de R\$ 8 milhões; *índice combinado de 160%*).

*Passo 2 — Com resseguro.* *Quota share:* o ressegurador paga 30% dos sinistros ($"5,4"$ milhões), a seguradora retém $"12,6"$ milhões; cede 30% do prêmio ($"4,0"$ milhões) e recebe comissão de $"0,25" times "4,0" = "1,0"$ milhão. *Stop loss:* paga o que exceder R\$ 12 milhões dos sinistros retidos: $"12,6" - 12 = "0,6"$ milhão; sinistros líquidos finais de R\$ 12,0 milhões. *Resultado:* $"13,33" - "4,0" + "1,0" - "12,0" - "3,33" = -"5,0"$ milhões.

*Passo 3 — Interpretação.* O resseguro *reduz o prejuízo de R\$ 8,0 para R\$ 5,0 milhões*, mas é preciso olhar também o ano normal: se os sinistros fossem os esperados de R\$ 10 milhões, o resultado sem resseguro seria de $"13,33" - 10 - "3,33" = 0$, e com quota share, $"13,33" - "4,0" + "1,0" - "7,0" - "3,33" = 0$ (não há custo aqui porque a margem é zero e a comissão cobre as despesas; havendo margem, 30% dela iria para o ressegurador). O exemplo omite o prêmio do *stop loss*, que é pago todo ano. A *proteção* vale em eventos extremos, e o *ressegurador* cobra pelo risco assumido no prêmio cedido.

*Passo 4 — Solvência.* Se o patrimônio líquido ajustado é de R\$ 10 milhões, o prejuízo de R\$ 8 milhões sem resseguro consome 80% do capital (risco de insolvência); com resseguro, 50%. A *SUSEP* exige capital mínimo proporcional aos riscos; carteiras concentradas em uma região exigem mais capital ou resseguro. *Diversificar geograficamente* e por ramo reduz a correlação dos sinistros.

*Conclusão.* Seguradoras sobrevivem à *cauda* (eventos raros e graves), não à média; resseguro, capital e diversificação são o tripé da solvência.

== Resumo e Leituras Recomendadas

#checklist[
  - Seguro é mutualismo: prêmio puro = p × L; prêmio comercial = prêmio puro ÷ (1 − carregamento).
  - A lei dos grandes números reduz o risco por apólice com $sqrt(n)$, mas não vale para riscos correlacionados.
  - Tábuas de mortalidade geram anuidades, seguros de vida e prêmios nivelados: $P = A / dot.double(a)$.
  - Índice combinado e resultado financeiro explicam o lucro da seguradora; provisões, capital e resseguro garantem a solvência.
  - Longevidade maior e juros menores reduzem a renda por real acumulado.
]

*Leituras recomendadas*
- BOWERS, Newton et al. _Actuarial Mathematics_. Society of Actuaries.
- GERBER, Hans. _Life Insurance Mathematics_. Springer.
- RODRIGUES, José Angelo. _Gestão de Risco Atuarial_. Saraiva.
- PEREIRA, José; Castro, Maurício. _Matemática Atuarial_.
- Portais: SUSEP, ANS, PREVIC, CNSeg e Instituto Brasileiro de Atuária.


= Investimentos no Exterior e Criptoativos

#objetivos(
  [Comparar as formas de investir no exterior (BDRs, ETFs, fundos, contas diretas) e seus custos e riscos.],
  [Calcular retorno em reais combinando ativo e câmbio, e avaliar diversificação geográfica e cambial.],
  [Descrever tributação e obrigações de declaração, de forma geral, e o risco sucessório e de custódia.],
  [Entender como funcionam blockchain, bitcoin, stablecoins e os riscos dos criptoativos.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Leis, limites e episódios citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Tributação, declaração e regulação de cripto e do exterior mudam com frequência; confirme com a Receita Federal e o Banco Central.
]

== Contexto e Conceitos

=== Por que investir fora

O mercado brasileiro representa uma pequena fração do mercado global de ações e títulos. Investir no exterior permite *diversificar país, moeda e setor*, acessar empresas inexistentes na B3 (tecnologia, saúde e consumo globais) e reduzir a dependência do *risco Brasil* (fiscal, político, cambial). Para quem tem despesas futuras em dólar (estudo, viagens, aposentadoria no exterior), é também uma forma de *casar ativos e passivos* na mesma moeda.

=== Cripto: o que é

*Criptoativos* são representações digitais de valor registradas em *blockchain*, um livro-razão replicado em milhares de computadores, protegido por criptografia, sem autoridade central. O *Bitcoin* (proposto em 2008 por "Satoshi Nakamoto" e lançado em 2009) é o pioneiro; seguiram-se *plataformas de contratos inteligentes* (como o Ethereum), as *stablecoins* (indexadas a uma moeda) e milhares de tokens. É uma classe jovem, volátil e pouco regulada em muitos países.

=== Como surgiu e evoluiu

O investimento internacional moderno cresceu com a liberalização dos mercados de capitais nos anos 1980 e 1990 e com os *ADRs* (recibos de ações estrangeiras negociados nos EUA, de 1927) e *BDRs* (recibos de ações estrangeiras no Brasil). Os *ETFs* chegaram aos EUA em 1993 (SPY) e se expandiram a todo o mundo. O Bitcoin passou de curiosidade (2009) a classe de ativos negociada em bolsas e ETFs (aprovação de ETFs de bitcoin à vista nos EUA em janeiro de 2024). O Brasil regulou os criptoativos pela *Lei 14.478/2022* e normas do Banco Central e da Receita Federal.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [BDR (níveis I, II, III)], [Recibo de ação estrangeira na B3; níveis refletem o grau de adesão às regras da CVM],
  [ADR], [Recibo de ação estrangeira negociado nos EUA],
  [ETF global], [Fundo de índice com ativos estrangeiros],
  [Conta internacional], [Conta em corretora no exterior para compra direta],
  [Fundo offshore], [Fundo domiciliado e regulado no exterior],
  [Diversificação cambial], [Redução de risco por exposição a várias moedas],
  [S&P 500, MSCI World, Nasdaq], [Índices de ações globais],
  [Treasuries], [Títulos do governo americano],
  [DXY], [Índice do dólar contra uma cesta de moedas],
  [Blockchain], [Livro-razão distribuído e criptografado],
  [Prova de trabalho e prova de participação], [Mecanismos de validação de transações],
  [Wallet e chave privada], [Carteira digital e senha que dá acesso aos ativos],
  [Exchange e custódia], [Plataforma de negociação e guarda de ativos],
  [Stablecoin], [Criptoativo que acompanha o valor de outra moeda],
  [DeFi], [Finanças descentralizadas, sem intermediários tradicionais],
  [NFT], [Token que representa um ativo único],
  [Halving], [Redução programada da emissão de novos bitcoins],
  [DCBE e DBE], [Declarações de capitais brasileiros no exterior],
)

== Mecânica Detalhada

=== Formas de investir no exterior

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Via], [Como funciona], [Pontos de atenção]),
  [BDRs], [Negociados na B3, em reais; recibos lastreados em ações estrangeiras], [Liquidez pode ser baixa; spread; preço pode divergir do ativo; níveis diferentes de regulação],
  [ETFs globais na B3], [Cotas replicam índices estrangeiros (por exemplo, S&P 500)], [Taxa de administração; variação do câmbio entra no resultado],
  [Fundos de investimento no exterior], [Gestão profissional, com ativos externos], [Taxas; regras de tributação; investidores elegíveis],
  [Conta em corretora global], [Compra direta de ações, ETFs e títulos no exterior], [Remessa, câmbio, impostos no Brasil e no exterior, risco de custódia e sucessório],
  [Previdência e fundos com exposição externa], [Exposição indireta], [Taxas e regras específicas],
)

=== Custos e eficiência

Custos incluem *spread de câmbio*, *IOF* (conforme as regras vigentes), *taxas de corretagem e de câmbio*, *custos de custódia* e *taxas de fundos*. Para comparar BDRs e ETFs, considere o *tracking error* e a *liquidez* (spread bid-ask). Contas internacionais costumam ter custos menores, mas exigem mais trabalho operacional.

=== Riscos específicos

- *Risco cambial:* o resultado em reais depende da variação do câmbio.
- *Risco de país e regulatório:* mudanças de regras e tributação.
- *Risco de custódia e de contraparte:* a corretora estrangeira pode falir.
- *Risco sucessório:* não residentes nos EUA podem estar sujeitos ao imposto sobre herança (*estate tax*) sobre ativos nos EUA acima de um limite baixo (cerca de US\$ 60 mil); considere estruturas e orientações.
- *Risco de liquidez:* BDRs menos negociados.
- *Risco de concentração:* índices americanos concentram em poucas empresas de tecnologia.

=== Tributação e declaração (visão geral)

- *BDRs e ETFs negociados na B3:* ganhos de capital tributados, em regra, a *15%*, sem a isenção de R\$ 20 mil válida para ações; dividendos de BDRs seguem regras próprias.
- *Conferência (página oficial da Receita, nesta sessão):* a página "Isenções" da renda variável cita a isenção de vendas de até R\$ 20.000 no mês apenas para *ações e ouro*; os resultados de busca no `gov.br` também indicam IRRF de *15%* para ETFs listados no país (exceto de renda fixa) e *15% anuais* sobre aplicações financeiras no exterior (Lei 14.754/2023; no texto consolidado da lei publicado pela Câmara, o art. 3º, § 1º, fixa o IRPF de 15% no ajuste anual sobre a parcela anual dos rendimentos, sem dedução da base). *Não confirmei* o tratamento de BDRs nem se vale hoje o entendimento de 2021 (Solução de Consulta Cosit 84/2021) que isentava ETFs negociados no exterior com vendas de até R\$ 35.000 no mês; confirme na Receita ou com um contador.
- *Aplicações financeiras no exterior (contas próprias, fundos, dividendos externos):* A *Lei 14.754/2023* estabeleceu tributação de *15% sobre rendimentos e ganhos*, com apuração anual e *declaração específica*; as *entidades controladas no exterior* têm regras próprias.
- *Obrigações:* O contribuinte deve informar bens e direitos no exterior na declaração de IR e, acima de certos valores, enviar a *Declaração de Capitais Brasileiros no Exterior (DCBE)* ao Banco Central (anual a partir de US\$ 1 milhão; trimestral acima de US\$ 100 milhões).
- *Câmbio:* conversão dos ganhos em reais pela cotação do dia ou da data prevista na norma.

=== Como funciona a blockchain

Transações são agrupadas em *blocos* encadeados por *hashes* (impressões digitais criptográficas); cada bloco contém o hash do anterior, de modo que alterar o passado exigiria refazer todos os blocos seguintes. Os participantes (_nós_) validam as transações por um *mecanismo de consenso*: na *prova de trabalho* (Bitcoin), mineradores gastam energia computacional para propor blocos; na *prova de participação* (Ethereum desde 2022), validadores depositam ativos como garantia. As *chaves privadas* dão acesso aos fundos: quem as perde, perde os ativos.

=== Tipos de criptoativos

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Tipo], [Característica], [Risco]),
  [Bitcoin], [Oferta limitada a 21 milhões; usado como reserva de valor digital], [Alta volatilidade; sem fluxo de caixa],
  [Plataformas (Ethereum etc.)], [Executam contratos inteligentes; tokens e aplicativos], [Risco tecnológico e regulatório],
  [Stablecoins], [Atreladas ao dólar ou a outras moedas; usadas em pagamentos], [Risco do emissor e do lastro (colapsos já ocorreram)],
  [Tokens e altcoins], [Milhares de projetos com usos variados], [Fraude, liquidez e queda a zero],
  [ETFs de cripto], [Exposição sem custódia direta], [Mantém a volatilidade do ativo],
)

=== Regulação e supervisão

No Brasil, a *Lei 14.478/2022* criou o marco legal das prestadoras de serviços de ativos virtuais, com o *Banco Central* como supervisor (regras específicas de autorização e conduta editadas posteriormente); a *CVM* atua quando o ativo é um valor mobiliário. A *Receita Federal* exige informação de operações em plataformas e declaração anual. Em diversas jurisdições, a regulação ainda evolui.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Tributação de aplicações no exterior], [Lei 14.754/2023],
  [DCBE e câmbio], [Lei 14.286/2021 e normas do Banco Central],
  [BDRs], [Normas da CVM e da B3],
  [Criptoativos], [Lei 14.478/2022; normas do Banco Central e da Receita Federal (por exemplo, IN 2.291/2025, da DeCripto, que substituiu a IN 1.888/2019 em julho de 2026)],
  [IR de ganhos em cripto], [Normas da Receita Federal],
)

== Matemática: Câmbio, Risco e Cripto

=== Retorno em reais

$ 1 + R_("BRL") = (1 + R_("USD")) (1 + Delta e) $
com $Delta e$ a variação de R\$ por US\$. Se um índice sobe 10% em dólares e o dólar cai 8%: $"1,10" times "0,92" - 1 = "1,2"\%$; se sobe 8%: $"1,10" times "1,08" - 1 = "18,8"\%$. Para uma carteira com peso $w$ em ativos externos, o retorno em reais é $R = (1 - w) R_("BR") + w R_("BRL"^"ext")$.

=== Risco combinado de ativo e moeda

A variância do retorno em reais de um ativo externo é $sigma_("BRL")^2 = sigma_("ativo")^2 + sigma_("fx")^2 + 2 rho sigma_("ativo") sigma_("fx")$. Quando a correlação $rho$ entre o ativo (em dólares) e o câmbio é *negativa* (por exemplo, quando bolsas globais caem, o dólar sobe frente ao real), a volatilidade em reais é menor que a soma: o dólar *amortece* quedas externas. Com $sigma_("ativo") = 15\%$, $sigma_("fx") = 12\%$ e $rho = -"0,3"$: $sigma_("BRL") = sqrt(225 + 144 - 2 times "0,3" times 15 times 12) = sqrt(261) = "16,2"\%$ (contra 21,8% com $rho = +"0,3"$).

=== Custos e retorno líquido

Com taxa de administração $f$ e custo de câmbio $c$, o retorno líquido aproximado é $(1 + R)(1 - f)(1 - c) - 1$. Para $R = 10\%$, $f = "0,1"\%$ e $c = "0,5"\%$: $"1,10" times "0,999" times "0,995" - 1 = "9,3"\%$.

=== Volatilidade e queda de cripto

Para um ativo com volatilidade anual de 70%, a volatilidade diária aproximada é $70\% / sqrt(365) = "3,66"\%$; o VaR paramétrico de 95% em um dia para R\$ 100.000 é $"1,645" times "3,66"\% times 100.000 = "R$" 6.027$. Uma queda de 77% (como a do bitcoin de cerca de US\$ 69 mil em novembro de 2021 para cerca de US\$ 16 mil no fim de 2022) exige uma alta de $1 / "0,23" - 1 = 335\%$ para recuperar.

=== Tributação de ganhos em cripto (visão geral)

Em operações no mercado brasileiro, o ganho tributável é o preço de venda menos o custo médio, e aplicam-se alíquotas progressivas a partir de 15% quando o total de vendas no mês supera R\$ 35 mil. Com vendas de R\$ 40.000 e ganho de R\$ 5.000, o IR seria de $15\% times 5.000 = "R$" 750$ (sujeito à regra vigente).

*Conferência (nesta sessão):* na página oficial da Receita Federal sobre a DeCripto constam a *Instrução Normativa RFB nº 2.291, de 14/11/2025*, o *ADE Copes nº 2, de 31/12/2025* e o *Manual de Orientação do Leiaute da DeCripto v1.0* (lido em parte); o manual descreve a declaração como nova forma de captação de dados sobre operações com criptoativos, em linha com o padrão internacional CARF, e a Receita informa que a IN trata só da *prestação de informações*, não da tributação. Matérias dão a vigência prática em 1º/7/2026, mas não li o texto da IN. A *isenção de R\$ 35 mil em vendas mensais* e os limites de reporte de operações fora de exchanges brasileiras seguem confirmados só por *fontes secundárias* (que a citam como vigente em 2026; a MP 1.303/2025, que a eliminaria, perdeu a vigência); confira a norma vigente antes de declarar.

== Exemplos Graduados

=== Nível 1 — Retorno em reais

Uma carteira de ações americanas sobe 10% em dólares em um ano; o dólar cai de R\$ 5,00 para R\$ 4,60 (queda de 8%): retorno em reais de 1,2%. Se o dólar sobe de R\$ 5,00 para R\$ 5,40, o retorno é de $"1,10" times "1,08" - 1 = "18,8"\%$.

=== Nível 2 — Escolhendo a via

Quem quer comprar R\$ 10.000 em exposição ao S&P 500 pode usar um *ETF na B3* (custo de administração, compra em reais, imposto de 15% sobre o ganho, sem a isenção de R\$ 20 mil), um *BDR* de ETF (liquidez a verificar) ou uma *conta internacional* (compra o ETF em dólares, paga imposto de 15% anual, declara e assume o risco sucessório). A diferença de custo pode ser pequena; o que muda é a *operação*, a *tributação* e a *proteção*.

=== Nível 3 — Diversificação e risco

Um investidor brasileiro com 100% em ativos locais aumenta a diversificação ao alocar 20% em ativos globais: com $sigma_("local") = 22\%$, $sigma_("global em reais") = 16\%$ e correlação de 0,5, a volatilidade da carteira 80/20 é $sqrt("0,64" times "0,0484" + "0,04" times "0,0256" + 2 times "0,8" times "0,2" times "0,5" times "0,22" times "0,16") = "19,4"\%$, abaixo dos 22% locais, com retorno esperado possivelmente semelhante: um bom exemplo de redução de risco por correlação menor que um.

=== Nível 4 — Cripto: riscos práticos

Um investidor aloca R\$ 20.000 (5% da carteira de R\$ 400.000) em bitcoin; com volatilidade de 70% ao ano, o VaR de 95% em um mês é cerca de $"1,645" times 70\% / sqrt(12) times 20.000 approx "R$" 6.650$ (33% do valor aplicado). Se o ativo cair 77% como em 2021–2022, a perda é de R\$ 15.400, ou 3,85% do patrimônio total, suportável; com 50% em cripto, seria de 38,5%, devastadora. O *tamanho da posição* é a principal defesa. Quanto à custódia, quem mantém os ativos em uma exchange depende da empresa (risco de insolvência e de fraude); em carteira própria, o risco é perder a chave.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Mundo, 2000–2002], [Estouro da bolha das ".com": o Nasdaq caiu cerca de 78%], [Ativos globais também sofrem grandes quedas; diversificar não é imunidade],
  [Mundo, 2008], [Crise financeira global; o dólar valorizou-se frente ao real; bolsas caíram], [O dólar amorteceu perdas de quem tinha ativos externos],
  [Mt. Gox, 2014], [Principal exchange de bitcoin da época perdeu centenas de milhares de bitcoins e faliu], [Risco de custódia em exchanges],
  [Terra/LUNA, 2022], [A stablecoin algorítmica perdeu a paridade e destruiu dezenas de bilhões de dólares], [Stablecoins sem lastro robusto podem colapsar],
  [FTX, 2022], [Uma das maiores exchanges quebrou após uso indevido de recursos de clientes], [Fraude e falta de governança em plataformas],
  [Bitcoin, 2021–2022], [Queda de cerca de 77% entre o pico e o fundo], [Volatilidade extrema],
  [EUA, 2024], [Aprovação de ETFs de bitcoin à vista], [A institucionalização aumenta acesso, mas não elimina o risco],
  [Brasil, 2022–2023 — Braiscompany e esquemas semelhantes], [Pirâmides prometendo ganhos altos com criptoativos], [Promessas de retorno garantido indicam fraude],
)

Os resumos acima são fatos amplamente noticiados; confira valores e datas em fontes primárias.

== Comparativos e Quando Usar Cada Via

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Via], [Vantagens], [Desvantagens], [Perfil]),
  [BDR], [Simplicidade; em reais; sem remessa], [Liquidez e spread; custos; restrições a alguns níveis], [Quem quer começar com pouco trabalho],
  [ETF global na B3], [Custo baixo; diversificação], [Tributação de 15% sem isenção; câmbio embutido], [Investidor de longo prazo, via B3],
  [Conta internacional], [Acesso total; custos baixos], [Declaração, imposto, sucessão], [Patrimônio maior, perfil global],
  [Fundo de investimento no exterior], [Gestão e comodidade], [Taxas e regras], [Quem prefere delegar],
  [ETF de bitcoin], [Exposição sem custódia direta], [Volatilidade; taxa], [Pequena parcela da carteira],
  [Cripto direto], [Controle, acesso a DeFi], [Custódia e segurança, golpes], [Experientes e conscientes do risco],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Aspecto], [Ações e títulos globais], [Criptoativos]),
  [Fluxo de caixa], [Dividendos e juros], [Em geral, nenhum],
  [Valor fundamental], [Lucros e fluxo de caixa], [Difícil de estimar],
  [Volatilidade], [Média a alta], [Muito alta],
  [Regulação], [Madura], [Em evolução],
  [Papel na carteira], [Núcleo de diversificação], [Pequena parcela de risco],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Achar que BDR é igual a ter a ação no exterior.
2. Ignorar o câmbio ao avaliar o resultado de ativos externos.
3. Esquecer a declaração de bens no exterior e a DCBE.
4. Deixar patrimônio relevante nos EUA sem planejar a sucessão.
5. Comprar cripto por moda (FOMO) ou por promessas de retorno garantido.
6. Deixar todos os criptoativos em uma única exchange.
7. Concentrar o patrimônio em uma única moeda ou país.
8. Confundir volatilidade do ativo com a volatilidade em reais.

*Casos-limite*
- *Dólar sobe e bolsa cai:* a perda externa pode ser compensada pelo câmbio.
- *Hedge cambial:* ETFs com hedge cambial eliminam o efeito do câmbio e, com juros brasileiros acima dos americanos, ainda recebem o diferencial de juros; em troca, perde-se o amortecimento do dólar nas crises, e há custos de operação e de margem.
- *Dupla tributação:* dividendos podem sofrer retenção na fonte no exterior; é preciso avaliar a compensação.
- *Perda da chave privada:* ativos irrecuperáveis.
- *Forks e airdrops:* eventos em redes cripto podem gerar novos ativos e obrigações tributárias.
- *Stablecoins:* podem perder a paridade em estresse.
- *Regulação em mudança:* normas podem restringir o acesso ou alterar a tributação.

== Exercícios

*Nível 1 — Básico*
1. Uma ação sobe 10% em dólares e o dólar cai 8%. Qual o retorno em reais?
2. E se o dólar subir 8%?
3. Cite duas formas de investir no exterior sem sair da B3.
4. O que é uma stablecoin?
5. O que significa "chave privada" em cripto?
6. Qual a alíquota geral de IR sobre ganhos de BDRs e ETFs na B3?
7. Cite dois riscos de manter ativos em exchange.
8. Qual a oferta máxima de bitcoins?

*Nível 2 — Intermediário*
9. Com $sigma_("ativo") = 15\%$, $sigma_("fx") = 12\%$ e $rho = -"0,3"$, qual a volatilidade em reais? E com $rho = +"0,3"$?
10. Retorno de 10%, taxa de administração de 0,1% e custo de câmbio de 0,5%: retorno líquido aproximado.
11. Calcule o VaR de 95% em 1 dia de R\$ 100.000 em um ativo com volatilidade de 70% ao ano.
12. Qual a alta necessária para recuperar uma queda de 77%?
13. Uma carteira de R\$ 400.000 tem 5% em bitcoin e o ativo cai 77%. Qual a perda na carteira?
14. Vendas mensais de cripto de R\$ 40.000 com ganho de R\$ 5.000: IR a 15%?
15. Compare BDR e conta internacional quanto a tributação e sucessão.
16. Um ETF do S&P 500 custa 0,1% ao ano. Qual o impacto em 20 anos sobre R\$ 100.000 com retorno bruto de 10%?

*Nível 3 — Avançado*
17. Deduza a variância do retorno em reais de um ativo externo.
18. Explique por que o dólar tende a amortecer quedas externas para o investidor brasileiro.
19. Carteira 80% local e 20% global: volatilidade com $sigma_("local") = 22\%$, $sigma_("glob") = 16\%$ e $rho = "0,5"$.
20. Compare riscos de custódia em exchange e em carteira própria.
21. Por que stablecoins sem lastro robusto podem colapsar?
22. Quais perguntas fazer antes de investir em um produto cripto que promete rendimento fixo?

== Gabarito Comentado

*Nível 1*
1. $"1,10" times "0,92" - 1 = "1,2"\%$.
2. $"1,10" times "1,08" - 1 = "18,8"\%$.
3. *BDRs* e *ETFs globais* negociados na B3 (também fundos com exposição externa).
4. Criptoativo desenhado para acompanhar o valor de outra moeda, como o dólar.
5. É a senha criptográfica que dá controle sobre os ativos; quem a perde, perde os ativos.
6. *15%* sobre o ganho, sem a isenção de R\$ 20 mil para ações.
7. Insolvência ou fraude da plataforma; hackeamento; bloqueio de saques.
8. *21 milhões* de bitcoins.

*Nível 2*
9. $sqrt(15^2 + 12^2 + 2 times (-"0,3") times 15 times 12) = sqrt(261) = "16,2"\%$; com $rho = +"0,3"$: $sqrt(225 + 144 + 108) = sqrt(477) = "21,8"\%$.
10. $"1,10" times "0,999" times "0,995" - 1 = "9,3"\%$.
11. $"1,645" times 70\% / sqrt(365) times 100.000 = "R$" 6.027$.
12. $1 / "0,23" - 1 = 335\%$.
13. $77\% times 20.000 = "R$" 15.400$, ou $"3,85"\%$ da carteira.
14. $15\% times 5.000 = "R$" 750$ (sujeito à regra vigente).
15. *BDR:* tributação como renda variável (15%, sem isenção), sem declaração externa e sem risco sucessório nos EUA; *conta internacional:* 15% com apuração anual, declaração específica e risco sucessório.
16. $100.000 times "1,10"^(20) = 672.750$; com taxa de 0,1%: $100.000 times ("1,10" times "0,999")^(20) = 100.000 times "1,0989"^(20) approx 659.422$; o custo é de cerca de R\$ 13.330 (2,0% do resultado): taxas baixas custam pouco, mas existem.

*Nível 3*
17. $R_("BRL") approx R_("ativo") + Delta e$; $"Var"(R_("BRL")) = "Var"(R_("ativo")) + "Var"(Delta e) + 2 "Cov"(R_("ativo"), Delta e)$, e $"Cov" = rho sigma_("ativo") sigma_("fx")$.
18. Em crises globais, o investidor busca o dólar, que se valoriza frente a moedas emergentes: o ganho cambial compensa parte da queda do ativo (correlação negativa entre ativo e câmbio).
19. $sqrt("0,64" times "0,0484" + "0,04" times "0,0256" + 2 times "0,8" times "0,2" times "0,5" times "0,22" times "0,16") = sqrt("0,0310" + "0,0010" + "0,0056") = sqrt("0,0376") = "19,4"\%$ (aprox.; menor que 22%).
20. *Exchange:* risco de insolvência, fraude e hackeamento, mas com recuperação de acesso; *carteira própria:* sem risco da plataforma, mas perda de chave ou erro de operação são irreversíveis.
21. Sem lastro robusto, a manutenção da paridade depende de confiança e de mecanismos frágeis; uma corrida de resgates pode quebrar o ciclo (como no caso Terra/LUNA).
22. Quem é o emissor? Há autorização? De onde vem o rendimento? Qual o lastro? Quem custodia? Qual o risco de contraparte? A promessa é compatível com o mercado? O que ocorre em estresse?


== Diversificação Internacional e Proteção Cambial em Números

=== O efeito da correlação

Investir no exterior reduz o risco quando os retornos não andam juntos. Suponha, como ilustração, uma carteira local com volatilidade de 20%, uma carteira global em reais com volatilidade de 18% e correlação de 0,45. A volatilidade da carteira combinada é $ sigma_p = sqrt((1 - w)^2 sigma_1^2 + w^2 sigma_2^2 + 2 w (1 - w) rho sigma_1 sigma_2) $. Com $w$ = 0% no exterior, 20,00%; com 10%, *18,88%*; com 20%, *17,91%*; com 30%, *17,12%*; com 40%, *16,54%*. O peso de mínima variância é de cerca de *59,5%*. A redução é grande nos primeiros pontos percentuais e vai diminuindo, e vale só enquanto a correlação for baixa: em crises globais, ela tende a subir.

=== Dois retornos em um: ativo e câmbio

O retorno em reais de um ativo no exterior é $ (1 + r_("ativo em US$")) (1 + r_("câmbio")) - 1 $. Se o ativo sobe 10% em dólares e o dólar sobe 10% contra o real, o retorno em reais é de $"1,10" times "1,10" - 1 = 21%$; se o dólar *cai* 10%, é de $"1,10" times "0,90" - 1 = -1%$ (o câmbio anula a valorização do ativo). O câmbio acrescenta uma segunda fonte de risco, que ajuda quando o real se desvaloriza em crises (e, portanto, protege o patrimônio) e atrapalha quando se valoriza.

=== Proteger-se do câmbio: quem recebe e quem paga o diferencial de juros

O *hedge cambial* do investidor brasileiro com ativos em dólar consiste em *vender dólar* a termo ou no futuro. Pela paridade coberta, o dólar futuro vale mais que o dólar à vista na proporção $(1 + i_"BR") / (1 + i_"EUA")$: com Selic de 14,75% e juros americanos de 4,50% (valores ilustrativos), $"1,1475" / "1,045" - 1 = "9,8"%$ ao ano. Quem vende por esse preço *recebe* o diferencial: um ativo que rende $r$ em dólares passa a render, em reais, cerca de $(1 + r) times "1,098" - 1$, seja qual for o câmbio final. Com $r = 0$, sobra perto de 9,8%, e um título americano de um ano a 4,50% vira uma aplicação em reais a 14,75%. O diferencial é *custo* para quem está do outro lado: o importador ou a empresa com dívida em dólares, que precisam *comprar* dólar futuro, e o estrangeiro que protege aplicações em reais. Então, por que não proteger sempre? Porque o hedge elimina também o ganho com a alta do dólar, que costuma ocorrer nas crises e amortece a carteira; porque exige margem e ajustes diários em dinheiro quando o dólar sobe; e porque há taxas e risco de base. Na prática, o cupom cambial e os custos alteram um pouco a conta. A decisão depende do objetivo (gasto em dólar, viagens, educação), do horizonte e da tolerância ao risco.

== Criadores de Mercado Automáticos: Pools de Liquidez e Perda Impermanente

=== A regra do produto constante

Em finanças descentralizadas (DeFi), muitas trocas ocorrem em *pools de liquidez* regidos por um algoritmo, em vez de um livro de ofertas. O modelo mais simples é o do *produto constante*: $ x times y = k $, em que $x$ e $y$ são as quantidades dos dois ativos no pool. Um pool com 10 unidades do ativo A e 20.000 do ativo B (por exemplo, uma moeda estável) tem $k = 200.000$ e preço implícito de 2.000 de B por A. Quem compra 1 unidade de A deixa o pool com 9 e, para manter o produto, o pool precisa ficar com $200.000/9 = 22.222$ de B: o comprador paga *2.222* (mais que 2.000, porque a compra *move o preço*; esse é o *impacto de preço*). Os provedores de liquidez recebem uma parcela das taxas de cada troca.

=== Perda impermanente

Quando o preço do ativo A muda em relação a B, o pool *rebalanceia* automaticamente (os arbitradores compram o ativo barato e vendem o caro até igualar o preço). O provedor de liquidez acaba com *menos valor* do que teria se tivesse apenas mantido os dois ativos fora do pool: é a *perda impermanente* (só se realiza se ele retirar). Para uma variação de preço relativa $r$ (razão entre o preço novo e o inicial), a perda é $ "PI" = (2 sqrt(r))/(1 + r) - 1 $. Com $r = "1,25"$, a perda é de cerca de *0,6%*; com $r = 2$, *5,7%*; com $r = 4$, *20%*; com $r = 10$, *42,5%*. Pelo exemplo, com A indo de 2.000 a 4.000, o pool passa a ter cerca de 7,07 unidades de A e 28.284 de B, valendo *56.569*, contra *60.000* de quem apenas manteve os ativos (10 unidades de A a 4.000 mais 20.000 de B): perda de *5,7%*, que as taxas recebidas podem ou não compensar.

=== Outros riscos de DeFi

*Contratos inteligentes* podem conter *erros* explorados por invasores; *protocolos* podem ser alvo de ataques de manipulação de preço; *custódia própria* exige guardar chaves privadas com segurança (a perda da chave é a perda do ativo); e a *regulação* e a *tributação* dessas operações são incertas e mudam com rapidez. Rendimentos muito altos costumam refletir risco alto. Os números do exemplo são ilustrativos e não constituem recomendação.

== Domicílio do Fundo, Retenção na Fonte e Custos de Quem Investe Lá Fora

*Nota:* as regras desta seção vêm do meu conhecimento e *não foram conferidas em fonte oficial nesta sessão*; elas mudam e dependem de tratados e da situação do investidor.

=== Onde o ativo está domiciliado importa

Um mesmo índice pode ser acessado por *ETFs domiciliados em países diferentes*. Para um não residente nos Estados Unidos, dividendos de ações americanas pagos por ETFs americanos costumam sofrer *retenção na fonte* de *30%* quando não há tratado que a reduza; fundos domiciliados em outras jurisdições (como a Irlanda, com tratado com os Estados Unidos) podem ter retenção menor, de cerca de 15% sobre os dividendos recebidos pelo fundo, mas têm características e custos próprios. Há também o risco de *imposto sobre herança* nos Estados Unidos para ativos americanos de não residentes acima de um valor baixo de isenção. Esses fatores mudam o *retorno líquido* e a *segurança jurídica* da escolha.

=== Exemplo: dividendos de um ETF americano

Um investidor com US\$ 100.000 em um ETF americano com *dividend yield* de 2% recebe US\$ 2.000 por ano, com *retenção de 30%* (US\$ 600) na fonte, ficando com *US\$ 1.400*. No Brasil, a apuração anual de aplicações no exterior (Lei 14.754/2023) tributa os rendimentos a 15%, ou US\$ 300, com *compensação do imposto pago no exterior* até esse limite; como o imposto retido (US\$ 600) supera o devido (US\$ 300), não há imposto adicional, mas *o excesso de US\$ 300 não é recuperado*, de modo que o *custo total efetivo sobre o dividendo é de 30%*, em vez de 15%. Em um fundo no exterior que sofra retenção de 15%, chegariam ao fundo *US\$ 1.700*, ainda antes do IR brasileiro; se distribuídos, pagariam 15% no Brasil, e o imposto retido do fundo em regra não gera crédito para o cotista, o que deixaria cerca de US\$ 1.445. As regras de compensação, os limites e a forma de declarar devem ser conferidos na legislação e nas orientações da Receita.

=== Custos de manutenção em 20 anos

A *taxa de administração* de ETFs globais varia bastante. Com retorno bruto de 7% ao ano em dólares por 20 anos, US\$ 100.000 viram cerca de *US\$ 384.804* em um ETF de taxa de 0,03% e cerca de *US\$ 336.185* em um produto de taxa de 0,75%: uma diferença de *US\$ 48.619*, cerca de 12,6% a menos. Some ainda *spread de câmbio*, *IOF* nas remessas, *custos de corretora e de custódia* e o *risco cambial*, que, em reais, pode ser maior que qualquer diferença de taxas.

=== Cuidados

*Declare* os ativos no exterior conforme as regras vigentes; evite produtos *complexos* (alavancados, sintéticos) sem entender os riscos; verifique a *solidez da corretora* e a *segregação dos ativos*; e consulte um profissional sobre *tributação e sucessão*.

== ADRs e BDRs: Paridade, Conversão e Prêmio

=== Paridade de um recibo

Um *ADR* é um certificado negociado nos Estados Unidos que representa ações de uma empresa estrangeira; um *BDR* faz o inverso, representando no Brasil ações de empresas estrangeiras. Em ambos, o preço do recibo tende à *paridade* com a ação subjacente, convertida pela *razão* do recibo e pelo *câmbio*. Exemplo de ADR: cada ADR representa 2 ações locais, que valem R\$ 30,00 cada, com dólar a R\$ 5,00: a paridade é $2 times 30 / "5,00" =$ US\$ 12,00. Se o ADR é negociado a US\$ 12,40, há *prêmio* de 3,3% sobre a paridade. Um arbitrador compraria a ação local, converteria em ADR e venderia, até o prêmio desaparecer, *desde que o ganho supere os custos* (câmbio, corretagem, taxa de conversão e tributos): com custo total de 0,3%, o ganho líquido seria de cerca de 3,0%.

=== BDR: paridade e câmbio

Para um BDR com razão de 0,1 ação por recibo, sobre uma ação que vale US\$ 200, com dólar a R\$ 5,20, a paridade é de $"0,1" times 200 times "5,20" =$ R\$ 104. O preço do BDR depende, então, de *duas fontes*: o preço da ação no exterior e o câmbio. Se a ação sobe 10% em dólares e o dólar cai 10%, o BDR fica praticamente parado. Como o BDR é negociado no horário da B3, e a ação, no horário do mercado de origem, o BDR pode *abrir com descolamento* em relação ao preço de fechamento da véspera, e a liquidez do recibo costuma ser menor que a da ação, com *spread* maior.

=== Cuidados

*Prêmios e descontos* persistentes sobre a paridade indicam barreiras (restrições de conversão, liquidez, custos); o *recibo não dá os mesmos direitos* da ação em todos os casos (voto, dividendos e tributação variam: os dividendos de ADRs e BDRs passam pela retenção do país de origem, e a tributação dos ganhos no Brasil segue regras próprias, vistas neste capítulo e no de tributação). Os números são ilustrativos.

== O Custo Total de Investir no Exterior: da Remessa à Venda

=== A etapa de entrada

Para investir US\$ 10.000 no exterior, com dólar de R\$ 5,00, são necessários R\$ 50.000 *mais* os custos de entrada. Com *spread cambial* de 1,2% (R\$ 600), *IOF* de 3,5% sobre a operação (R\$ 1.750; alíquota *ilustrativa*, confira a vigente) e tarifa de transferência de R\$ 30, o custo de entrada é de R\$ 2.380 (4,76%). O *dólar efetivo* pago é de R\$ 5,238 (VET), 4,76% acima da cotação.

=== A etapa de manutenção e a de saída

Durante o investimento, há a *taxa de administração* do ETF (0,07% ao ano no exemplo), *custos de custódia* e, se for o caso, *retenção de imposto* sobre dividendos. Na *saída*, o spread cambial se repete (suponha 0,8%), mais o *imposto sobre o ganho* apurado em reais, incluindo a *variação cambial*. Um retorno bruto de 7% ao ano em dólares por 10 anos, descontada apenas a taxa do ETF, leva US\$ 10.000 a US\$ 19.543; descontado o spread de saída, a quantia convertida é cerca de US\$ 19.387. O custo *de entrada e de saída* é *fixo* em relação ao prazo: *diluído em 10 anos* pesa pouco por ano, mas em *1 ano* seria o principal custo, o que torna investimentos de curto prazo no exterior pouco atraentes.

=== Como reduzir o custo

Comparar o *VET* entre corretoras e bancos, *evitar remessas pequenas e frequentes* quando houver tarifa fixa, usar *contas globais* ou *corretoras internacionais* com custos transparentes (verificando segurança e regulação), preferir *ETFs de custo baixo* e planejar *prazos longos*. A tributação sobre o ganho e as obrigações de declaração devem ser conferidas na legislação vigente. Os números são ilustrativos.

== Estudo de Caso Resolvido: Alocando 20% no Exterior

*Situação.* Uma carteira de *R\$ 500.000* destina *20% (R\$ 100.000)* a um ETF do S&P 500 (via B3 ou conta internacional). O restante fica no Brasil. Avalia-se o resultado em três cenários de um ano.

#tabela(
  columns: (auto, auto, auto, auto, auto),
  header: ([Cenário], [Retorno em dólares], [Câmbio], [Retorno em reais], [Contribuição na carteira]),
  [A], [+10%], [−8%], [+1,2%], [+0,24%],
  [B], [+10%], [+8%], [+18,8%], [+3,76%],
  [C (crise global)], [−20%], [+15%], [−8,0%], [−1,6%],
)

*Interpretação.* No cenário A, o dólar fraco consome quase todo o ganho do ativo. No B, o dólar forte amplifica. No C, uma crise global derruba a bolsa, mas o dólar sobe frente ao real: *a queda de 20% vira 8% em reais*, o que ilustra o *amortecimento cambial*. No cenário C, a fatia externa de 20% tira 1,6 ponto do resultado da carteira total; falta somar os 80% aplicados no Brasil, que numa crise global também tendem a cair.

*Custos e tributação.* Um ETF de custo de 0,1% ao ano, spread de câmbio de 0,5% e IOF reduzem o retorno; os ganhos são tributados a *15%* (ETF na B3, sem isenção de R\$ 20 mil; conta internacional com apuração anual conforme a Lei 14.754/2023). *Sucessão:* ativos diretamente nos EUA acima de um valor baixo podem sofrer imposto de herança americano para não residentes; considere esse risco.

*Decisão.* Alocar 20% no exterior é uma escolha de *diversificação geográfica e cambial*, não de retorno garantido; reavalie periodicamente e rebalanceie. Quem tem passivos em dólar (estudo, viagens) tem *razão econômica adicional* para a exposição.

== Resumo e Leituras Recomendadas

#checklist[
  - Investir fora diversifica país e moeda; o resultado em reais é $(1 + R_("USD"))(1 + Delta e) - 1$.
  - BDRs e ETFs na B3 são simples; contas internacionais dão acesso total, com declaração, impostos e risco sucessório.
  - Aplicações no exterior seguem tributação própria (15%, Lei 14.754/2023) e exigem declarações específicas (DCBE acima de limites).
  - Cripto: blockchain, chave privada, volatilidade extrema, risco de custódia e de fraude; tamanho da posição é a principal defesa.
  - Cuidado com promessas de retorno garantido e plataformas sem autorização.
]

*Leituras recomendadas*
- NAKAMOTO, Satoshi. _Bitcoin: A Peer-to-Peer Electronic Cash System_ (2008).
- NARAYANAN, Arvind et al. _Bitcoin and Cryptocurrency Technologies_. Princeton.
- KRUGMAN, Paul; OBSTFELD, Maurice. _Economia Internacional_. Pearson.
- BOGLE, John. _The Little Book of Common Sense Investing_. Wiley.
- Portais: Receita Federal, Banco Central, CVM, B3 e sites dos emissores de ETFs.


#heading(level: 1, numbering: none)[Parte III — Análise, Risco e Decisão de Investimento] <parte>

= Contabilidade e Demonstrações Financeiras

#objetivos(
  [Ler e relacionar Balanço, DRE, DFC, DMPL e demais demonstrações, entendendo competência versus caixa.],
  [Reconstruir a DFC a partir de variações do balanço e da DRE (método indireto) e verificar a coerência entre os demonstrativos.],
  [Calcular e interpretar indicadores de liquidez, endividamento, rentabilidade (Dupont, ROIC), prazos e fluxo de caixa livre.],
  [Identificar sinais de má qualidade dos lucros, ler notas explicativas e o parecer do auditor.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Pronunciamentos, normas e casos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*; confirme as normas do CPC e da CVM vigentes.
]

== Contexto e Conceitos

=== O que é e para que existe

A *contabilidade* registra, classifica e resume os fatos econômicos de uma entidade, gerando *demonstrações financeiras* que informam investidores, credores, administradores, reguladores e o fisco. Para quem investe, ela é a linguagem para avaliar *quanto a empresa ganha*, *quanto de caixa gera*, *quanto deve* e *quanto vale seu patrimônio*. Sem entender as demonstrações, qualquer análise de ações ou de crédito é cega.

=== Como surgiu e evoluiu

As partidas dobradas aparecem sistematizadas no tratado de *Luca Pacioli* (1494), em Veneza. A revolução industrial e as sociedades por ações criaram a necessidade de demonstrações padronizadas e auditadas. No Brasil, a *Lei 6.404/1976* disciplinou as demonstrações das S.A.; as *Leis 11.638/2007 e 11.941/2009* aproximaram a contabilidade brasileira das *IFRS* (normas internacionais), e o *CPC (Comitê de Pronunciamentos Contábeis)* edita os pronunciamentos que a CVM e o CFC adotam.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Ativo, passivo e patrimônio líquido], [Bens e direitos; obrigações com terceiros; capital dos sócios],
  [Circulante e não circulante], [Até 12 meses; além de 12 meses],
  [Receita, custo e despesa], [Entrada de benefício econômico; gasto ligado à venda; gasto do período],
  [Regime de competência], [Reconhece receitas e despesas quando o fato gerador ocorre],
  [Regime de caixa], [Reconhece quando o dinheiro entra ou sai],
  [Depreciação, amortização e exaustão], [Redução do valor de ativos físicos, intangíveis e recursos naturais],
  [Provisão e contingência], [Obrigação de valor ou prazo incerto],
  [Impairment], [Perda por redução ao valor recuperável de um ativo],
  [Goodwill], [Ágio pago em aquisições acima do valor justo dos ativos líquidos],
  [EBITDA, EBIT, LAIR], [Lucro antes de juros, impostos, depreciação e amortização; antes de juros e impostos; antes do IR],
  [NOPAT], [Lucro operacional após impostos],
  [NCG], [Necessidade de capital de giro],
  [FCO, FCI, FCF], [Fluxos de caixa operacional, de investimento e de financiamento],
  [FCL], [Fluxo de caixa livre],
  [DRA, DMPL, DVA], [Resultado abrangente; mutações do PL; valor adicionado],
  [Notas explicativas], [Informações complementares às demonstrações],
  [Parecer do auditor], [Opinião independente sobre as demonstrações],
  [IFRS e CPC], [Padrões internacionais e sua versão brasileira],
  [DFP, ITR, Formulário de Referência], [Demonstrações anuais e trimestrais e documento descritivo enviados à CVM],
  [Partes relacionadas], [Transações com controladores, coligadas e administradores],
)

== Mecânica Detalhada

=== O conjunto de demonstrações

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Demonstração], [O que mostra], [Natureza]),
  [Balanço Patrimonial], [Ativos, passivos e PL em uma data], [Fotografia],
  [DRE], [Receitas, custos, despesas e lucro em um período], [Filme (competência)],
  [DRA], [Ganhos e perdas fora da DRE (por exemplo, variações de valor justo)], [Filme],
  [DMPL], [Variações do patrimônio líquido (lucros, dividendos, aumentos de capital)], [Filme],
  [DFC], [Caixa gerado e usado por atividade], [Filme (caixa)],
  [DVA], [Riqueza criada e sua distribuição (pessoal, governo, financiadores, acionistas)], [Filme],
  [Notas explicativas], [Políticas contábeis, contingências, partes relacionadas, eventos subsequentes], [Texto e tabelas],
)

A *equação fundamental* é $"Ativo" = "Passivo" + "Patrimônio líquido"$. O lucro do período aumenta o PL (via lucros acumulados); os dividendos o reduzem.

=== O Balanço Patrimonial

- *Ativo circulante:* caixa e equivalentes, aplicações, contas a receber, estoques, impostos a recuperar.
- *Ativo não circulante:* realizável a longo prazo, investimentos, imobilizado (terrenos, máquinas), intangível (marcas, softwares, goodwill).
- *Passivo circulante:* fornecedores, obrigações trabalhistas e fiscais, empréstimos de curto prazo, parcela circulante da dívida de longo prazo.
- *Passivo não circulante:* financiamentos e debêntures de longo prazo, provisões.
- *Patrimônio líquido:* capital social, reservas de capital e de lucros, ajustes de avaliação patrimonial, lucros acumulados.

=== A DRE em 13 linhas

#tabela(
  columns: (auto, 1.7fr),
  header: ([Linha], [Conteúdo]),
  [1. Receita bruta], [Faturamento total],
  [2. (−) Deduções], [Impostos sobre vendas, devoluções e abatimentos],
  [3. (=) Receita líquida], [Base para as margens],
  [4. (−) CMV/CPV/CSP], [Custo da mercadoria, do produto ou do serviço],
  [5. (=) Lucro bruto], [Receita líquida menos custos],
  [6. (−) Despesas operacionais], [Vendas, gerais e administrativas],
  [7. (=) EBITDA], [Antes de depreciação e amortização, juros e impostos],
  [8. (−) Depreciação e amortização], [Desgaste dos ativos],
  [9. (=) EBIT], [Resultado operacional],
  [10. (±) Resultado financeiro], [Receitas menos despesas financeiras],
  [11. (=) LAIR], [Lucro antes do IR e da CSLL],
  [12. (−) IR e CSLL], [Tributos sobre o lucro (correntes e diferidos)],
  [13. (=) Lucro líquido], [Resultado final aos acionistas],
)

=== Métodos de avaliação de estoques e de depreciação

- *Estoques:* *PEPS* (primeiro a entrar, primeiro a sair) e *custo médio ponderado*; o UEPS não é permitido nas normas do CPC/IFRS. Em períodos de preços crescentes, o PEPS gera maior lucro e maior estoque.
- *Depreciação:* *linear* (custo menos valor residual dividido pela vida útil), *saldo decrescente* e *unidades produzidas*. A depreciação é *não caixa*, mas reduz o lucro tributável.
- *Impairment:* Se o valor contábil excede o valor recuperável, reconhece-se a perda.
- *Impostos diferidos:* Diferenças temporárias entre a base contábil e a fiscal geram ativos ou passivos diferidos.
- *Arrendamentos (CPC 06/IFRS 16):* O arrendatário reconhece o direito de uso e a dívida de arrendamento no balanço.

=== A DFC: método direto e indireto

A DFC explica a variação do caixa em três atividades: *operacional* (FCO), de *investimento* (FCI) e de *financiamento* (FCF). O *método indireto* parte do lucro líquido e ajusta:
$ "FCO" = "Lucro líquido" + "Depreciação" plus.minus Delta "NCG" plus.minus "outros ajustes não caixa" $
em que $Delta "NCG"$ é a variação de contas a receber, estoques e fornecedores (aumento de ativo operacional consome caixa; aumento de passivo operacional gera caixa). O *método direto* mostra recebimentos de clientes e pagamentos a fornecedores.

=== Uma empresa-exemplo: os três demonstrativos se conectam

Considere a *Alfa S.A.* (R\$ milhões). *Balanço no início do ano:* caixa 100; contas a receber 200; estoques 150; imobilizado 550 (ativo total 1.000); fornecedores 150; empréstimos 400 (100 de curto prazo e 300 de longo prazo); outras obrigações de longo prazo 50; PL 400. *DRE do ano:* receita líquida 1.000; CMV 600; despesas operacionais 200 (EBITDA 200); depreciação 50 (EBIT 150); resultado financeiro −30; LAIR 120; IR/CSLL 40; lucro líquido 80. *Eventos:* contas a receber +20, estoques +10, fornecedores +10, investimento (capex) 80, dividendos 20, amortização de empréstimos 30.

#tabela(
  columns: (1.7fr, auto),
  header: ([DFC (método indireto)], [R\$ milhões]),
  [Lucro líquido], [80],
  [(+) Depreciação], [50],
  [(−) Aumento de contas a receber], [−20],
  [(−) Aumento de estoques], [−10],
  [(+) Aumento de fornecedores], [10],
  [(=) Caixa das operações (FCO)], [110],
  [(−) Capex (compra de imobilizado)], [−80],
  [(=) Fluxo de investimento (FCI)], [−80],
  [(−) Dividendos], [−20],
  [(−) Amortização de empréstimos], [−30],
  [(=) Fluxo de financiamento (FCF)], [−50],
  [(=) Variação do caixa], [−20],
)

#tabela(
  columns: (1fr, auto, auto, auto, 1fr, auto, auto),
  header: ([Ativo], [Início], [Fim], [Δ], [Passivo e PL], [Início], [Fim]),
  [Caixa], [100], [80], [−20], [Fornecedores], [150], [160],
  [Contas a receber], [200], [220], [+20], [Empréstimos CP], [100], [100],
  [Estoques], [150], [160], [+10], [Empréstimos LP], [300], [270],
  [Imobilizado líquido], [550], [580], [+30], [Outras obrigações LP], [50], [50],
  [], [], [], [], [Patrimônio líquido], [400], [460],
  [*Total*], [*1.000*], [*1.040*], [], [*Total*], [*1.000*], [*1.040*],
)

*Verificação:* o imobilizado sobe $550 + 80 - 50 = 580$; o PL sobe $400 + 80 - 20 = 460$; o caixa final é $100 - 20 = 80$; os dois lados do balanço fecham em R\$ 1.040. *Esta é a lógica de integração dos três demonstrativos.*

=== Auditoria, parecer e divulgação

O *auditor independente* emite um *parecer*: *sem ressalva* (demonstrações adequadas), *com ressalva* (desvio relevante), *adverso* (demonstrações não representam a realidade) ou *abstenção* (não foi possível opinar). Parágrafos de *ênfase* e de *incerteza relevante sobre a continuidade operacional* são sinais de atenção. As companhias abertas enviam *ITR* (trimestral), *DFP* (anual) e o *Formulário de Referência* à CVM.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Demonstrações das S.A.], [Lei 6.404/1976 e alterações (Leis 11.638/2007 e 11.941/2009)],
  [Pronunciamentos contábeis], [CPC, em convergência com as IFRS; adotados pela CVM e pelo CFC],
  [Demonstração dos fluxos de caixa], [CPC 03 (R2)],
  [Estoques, ativo imobilizado, impairment], [CPC 16, CPC 27 e CPC 01],
  [Arrendamentos], [CPC 06 (R2), equivalente à IFRS 16],
  [Instrumentos financeiros], [CPC 48 (IFRS 9)],
  [Auditoria independente], [Normas do CFC e da CVM],
  [Divulgação de companhias abertas], [Resoluções da CVM],
)

== Matemática da Análise de Demonstrações

=== Margens e análise vertical e horizontal

$ "Margem bruta" = "Lucro bruto" / "Receita líquida" #h(2em) "Margem EBITDA" = "EBITDA" / "Receita líquida" #h(2em) "Margem líquida" = "LL" / "Receita líquida" $
A *análise vertical* expressa cada linha como percentual de uma base (receita ou ativo total); a *horizontal* compara períodos. Na Alfa: contas a receber são $220 / 1.040 = "21,2"\%$ do ativo; cresceram $220 / 200 - 1 = 10\%$, mais que o ativo ($4\%$) e que os estoques ($"6,7"\%$).

=== Indicadores de liquidez e endividamento

#tabela(
  columns: (auto, 1.4fr, auto),
  header: ([Indicador], [Fórmula], [Alfa (fim do ano)]),
  [Liquidez corrente], [Ativo circulante ÷ Passivo circulante], [460 ÷ 260 = 1,77],
  [Liquidez seca], [(Ativo circulante − estoques) ÷ Passivo circulante], [300 ÷ 260 = 1,15],
  [Liquidez imediata], [Caixa ÷ Passivo circulante], [80 ÷ 260 = 0,31],
  [Dívida líquida], [Dívida bruta − caixa], [370 − 80 = 290],
  [Dívida líquida/EBITDA], [Dívida líquida ÷ EBITDA], [290 ÷ 200 = 1,45x],
  [Cobertura de juros], [EBIT ÷ despesa financeira], [150 ÷ 30 = 5,0x],
)

=== Rentabilidade: ROE, ROA, Dupont e ROIC

$ "ROE" = "LL" / "PL" #h(2em) "ROA" = "LL" / "Ativo" #h(2em) "ROIC" = "NOPAT" / ("PL" + "Dívida líquida") $
$ "ROE" = underbrace("LL" / "Receita", "margem") times underbrace("Receita" / "Ativo", "giro") times underbrace("Ativo" / "PL", "alavancagem") $
Na Alfa, com PL final de 460: ROE $= 80 / 460 = "17,4"\%$ (18,6% sobre o PL médio de 430); ROA $= 80 / 1.040 = "7,7"\%$. Dupont (PL final): $8\% times (1.000 / 1.040) times (1.040 / 460) = 8\% times "0,96" times "2,26" = "17,4"\%$. *NOPAT* $= 150 times (1 - "0,34") = 99$; capital investido $= 460 + 290 = 750$; $"ROIC" = "13,2"\%$. Se o WACC for de 13,5%, a empresa está *marginalmente abaixo* do custo de capital.

=== Prazos médios e ciclo financeiro

$ "PMR" = "Contas a receber" / "Receita" times 360 #h(2em) "PME" = "Estoques" / "CMV" times 360 #h(2em) "PMP" = "Fornecedores" / "Compras" times 360 $
$ "Ciclo operacional" = "PMR" + "PME" #h(2em) "Ciclo financeiro" = "PMR" + "PME" - "PMP" $
Alfa: $"PMR" = 220 / 1.000 times 360 = 79$ dias; $"PME" = 160 / 600 times 360 = 96$ dias; $"PMP" approx 160 / 600 times 360 = 96$ dias (aproximando compras por CMV): ciclo financeiro de cerca de 79 dias. Aumentar prazos de recebimento e estoques consome caixa.

=== Fluxo de caixa livre e qualidade dos lucros

$ "FCL" = "FCO" - "Capex" #h(2em) "Accruals" = ("LL" - "FCO") / "Ativo médio" $
Alfa: FCL $= 110 - 80 = 30$; accruals $= (80 - 110) / 1.020 = -"2,9"\%$ (negativo: o caixa excede o lucro, sinal saudável). Lucros muito acima do caixa por vários períodos (accruals positivos e crescentes) sugerem má qualidade.

=== Estoques: PEPS versus custo médio

Estoque inicial de 100 unidades a R\$ 10; compra de 100 unidades a R\$ 12; venda de 150 unidades. *PEPS:* CMV $= 100 times 10 + 50 times 12 = 1.600$; estoque final $= 50 times 12 = 600$. *Custo médio:* custo unitário $= (1.000 + 1.200) / 200 = 11$; CMV $= 150 times 11 = 1.650$; estoque final $= 550$. Com preços em alta, o PEPS dá CMV menor e lucro maior.

=== Depreciação e impairment

Depreciação linear de ativo de R\$ 1.000 com valor residual de R\$ 100 e vida útil de 10 anos: $(1.000 - 100) / 10 = 90$ por ano. Se o valor contábil é de R\$ 500 e o recuperável, R\$ 420, reconhece-se *perda de R\$ 80* na DRE.

== Exemplos Graduados

=== Nível 1 — Competência versus caixa

Uma distribuidora vende R\$ 500 mil a prazo (recebimento em 90 dias), com custo de R\$ 300 mil pago à vista: *lucro na DRE de R\$ 200 mil*, mas *caixa operacional de −R\$ 300 mil* no mês. Lucro não é caixa.

=== Nível 2 — Construindo a DFC da Alfa

Com os dados da Alfa, FCO $= 80 + 50 - 20 - 10 + 10 = 110$; FCI $= -80$; FCF $= -20 - 30 = -50$; variação do caixa $= -20$, que reconcilia com o balanço (de 100 para 80). Observe que o *lucro de R\$ 80 virou caixa de R\$ 110*, porque a depreciação (R\$ 50) é não caixa e o capital de giro consumiu R\$ 20.

=== Nível 3 — Lendo os indicadores

Alfa: liquidez corrente de 1,77 e dívida líquida/EBITDA de 1,45x indicam *folga*; cobertura de juros de 5x é confortável; ROE de 17,4% parece bom, mas o ROIC de 13,2% ficou próximo do WACC; as contas a receber crescem mais que o ativo e que os estoques, o que pede atenção. FCL de R\$ 30 milhões cobre os dividendos (R\$ 20 milhões) com sobra pequena.

=== Nível 4 — Sinais de alerta e qualidade

Uma empresa reporta lucro crescente por quatro anos, mas o FCO é negativo em três e as contas a receber crescem 40% ao ano contra receita de 10%. O parecer traz ressalva sobre transações com partes relacionadas. Cada item sozinho já merece análise; juntos, indicam *alto risco de qualidade dos lucros* (possível reconhecimento antecipado de receitas ou dificuldade de cobrança). A conclusão exige ler as notas explicativas e comparar com pares.

== Tópico Avançado: IFRS e Pronunciamentos do CPC

Os principais pronunciamentos brasileiros têm equivalentes nas normas internacionais (IFRS e IAS):

#tabela(
  columns: (auto, 1fr, 1.5fr),
  header: ([CPC], [Norma internacional], [Tema]),
  [CPC 00], [Estrutura conceitual], [Princípios e qualidades da informação contábil],
  [CPC 01], [IAS 36], [Redução ao valor recuperável de ativos (_impairment_)],
  [CPC 04], [IAS 38], [Ativo intangível],
  [CPC 06], [IFRS 16], [Arrendamentos],
  [CPC 15], [IFRS 3], [Combinação de negócios],
  [CPC 16], [IAS 2], [Estoques],
  [CPC 32], [IAS 12], [Tributos sobre o lucro (impostos diferidos)],
  [CPC 36], [IFRS 10], [Demonstrações consolidadas],
  [CPC 46], [IFRS 13], [Mensuração do valor justo],
  [CPC 47], [IFRS 15], [Receita de contrato com cliente],
  [CPC 48], [IFRS 9], [Instrumentos financeiros],
)

*IFRS 9 (perdas de crédito esperadas).* Os ativos financeiros são classificados em *estágios*: *estágio 1* (sem aumento relevante de risco): provisão para perdas esperadas em *12 meses*; *estágio 2* (aumento relevante): perdas esperadas *até o vencimento*; *estágio 3* (inadimplente): perdas esperadas até o vencimento, com juros sobre o valor líquido. Para uma exposição de R\$ 1.000 com LGD de 50%: com PD de 12 meses de 2%, a provisão é de $"0,02" times "0,50" times 1.000 = "R$" 10$; com PD até o vencimento de 8% (estágio 2), $"0,08" times "0,50" times 1.000 = "R$" 40$.

*IFRS 15 (receita).* Cinco etapas: (1) identificar o contrato; (2) identificar as obrigações de desempenho; (3) determinar o preço; (4) alocar o preço às obrigações; (5) reconhecer a receita quando as obrigações são cumpridas. Contrato de R\$ 1.200 com duas obrigações, com preços de venda isolados de R\$ 900 e R\$ 600: alocação de $1.200 times 900 / 1.500 = 720$ e $1.200 times 600 / 1.500 = 480$.

*IFRS 16 (arrendamentos).* O arrendatário reconhece o *passivo* (valor presente dos pagamentos) e o *direito de uso*. Arrendamento de 5 anos com pagamentos anuais de R\$ 100 a 10% ao ano: passivo de $100 times (1 - "1,10"^(-5)) / "0,10" = "379,08"$; depreciação de $"379,08" / 5 = "75,82"$ ao ano e despesa de juros no ano 1 de $"0,10" times "379,08" = "37,91"$. *Efeito:* o EBITDA aumenta (o aluguel deixa de ser despesa operacional) e a dívida também.

*IFRS 3 (combinação de negócios).* O *goodwill* é a diferença entre o preço pago e o valor justo dos ativos líquidos identificáveis: preço de R\$ 1.500 e valor justo de R\$ 1.200 geram *goodwill de R\$ 300*, testado por _impairment_ anualmente (sem amortização).

*IFRS 13 (valor justo).* Hierarquia: *nível 1* (preços cotados em mercados ativos), *nível 2* (dados observáveis) e *nível 3* (modelos com dados não observáveis, mais subjetivos).

*IFRS 10 (consolidação).* A controladora consolida as controladas, eliminando operações entre elas e reconhecendo *participação de não controladores*.

*Impacto na análise:* indicadores mudam com as normas (por exemplo, EBITDA e dívida com IFRS 16); comparar empresas exige verificar as políticas e usar as notas explicativas.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, 2001 — Enron], [Uso de entidades de propósito específico para esconder dívidas e inflar lucros levou à quebra e à extinção da Arthur Andersen], [Complexidade, partes relacionadas e conflito de interesse na auditoria],
  [Itália, 2003 — Parmalat], [Fraude bilionária com ativos e caixa inexistentes], [Confirme caixa e ativos em fontes independentes],
  [Brasil, 2010 — PanAmericano], [Fraude contábil em carteiras de crédito cedidas abriu um rombo bilionário, coberto com empréstimo do FGC ao controlador; o banco foi vendido em seguida], [Auditoria e governança em instituições financeiras],
  [Brasil, 2023 — Americanas], [Inconsistências contábeis de cerca de R\$ 20 bilhões relacionadas a operações de risco sacado e fornecedores levaram à recuperação judicial], [Dívida fora do balanço e passivos operacionais exigem análise cuidadosa],
  [Alemanha, 2020 — Wirecard], [A empresa de pagamentos relatou caixa de bilhões de euros que não existia e faliu], [Verifique caixa e a qualidade da auditoria],
  [Mundo, 2007–2008], [Instrumentos financeiros complexos e avaliações a valor justo ilíquido geraram perdas bilionárias], [Mensuração a valor justo e risco de modelo],
)

Os resumos acima são fatos amplamente noticiados; confira valores e datas em fontes primárias.

== Comparativos e Quando Usar Cada Medida

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Medida], [O que mostra], [Limite], [Quando usar]),
  [Lucro líquido], [Resultado final por competência], [Inclui itens não caixa e não recorrentes], [Comparar rentabilidade],
  [EBITDA], [Geração operacional antes de investimentos], [Ignora capex, capital de giro e impostos], [Comparar operações e alavancagem],
  [FCO], [Caixa operacional], [Pode ser inflado por capital de giro], [Verificar conversão de lucro em caixa],
  [FCL], [Caixa após investimentos], [Sensível a ciclos de capex], [Dividendos, dívida e valuation],
  [ROE], [Retorno aos acionistas], [Inflado por alavancagem], [Qualidade da rentabilidade (com Dupont)],
  [ROIC], [Retorno sobre capital total], [Depende da definição de capital], [Comparar com o WACC],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Aspecto], [PEPS], [Custo médio]),
  [Lucro com preços em alta], [Maior], [Intermediário],
  [Estoque no balanço], [Mais próximo do preço atual], [Médio],
  [Complexidade], [Maior], [Menor],
  [IFRS/CPC], [Permitido], [Permitido (UEPS não é permitido)],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Confundir lucro (competência) com caixa.
2. Comparar empresas sem ajustar por setor, alavancagem e política contábil.
3. Olhar só o EBITDA e ignorar capex, capital de giro e impostos.
4. Ignorar as notas explicativas, o parecer e as partes relacionadas.
5. Usar o ROE sem separar margem, giro e alavancagem.
6. Aceitar "lucro ajustado" sem entender o que foi excluído.
7. Analisar um único período, sem tendência.
8. Esquecer ativos e passivos fora do balanço (arrendamentos, garantias, contingências).

*Casos-limite*
- *Reconhecimento de receita:* contratos de longo prazo (CPC 47/IFRS 15) usam estimativas de avanço.
- *Valor justo:* a mensuração de ativos ilíquidos depende de modelos.
- *Provisão para devedores duvidosos:* estimativa que influencia o lucro.
- *Impostos diferidos:* ativos fiscais só são reconhecidos se houver lucro tributável esperado.
- *Moedas e conversão:* subsidiárias no exterior geram efeito de conversão no PL (DRA).
- *Lucro negativo com FCO positivo:* pode ser saudável em crescimento ou fase de investimento.
- *Recuperação judicial:* a continuidade operacional passa a ser incerta e afeta a mensuração.

== Exercícios

*Nível 1 — Básico*
1. Qual a equação fundamental do balanço?
2. Diferencie regime de competência e de caixa.
3. Receita líquida de R\$ 1.000, CMV de R\$ 600 e despesas operacionais de R\$ 200: calcule lucro bruto, EBITDA e margens.
4. Com depreciação de R\$ 50, EBIT? Com resultado financeiro de −R\$ 30, LAIR? Com IR/CSLL de R\$ 40, lucro líquido?
5. Qual a liquidez corrente com ativo circulante de R\$ 460 e passivo circulante de R\$ 260?
6. O que significa um parecer com ressalva?
7. Dívida bruta de R\$ 370 e caixa de R\$ 80: dívida líquida?
8. Para que serve a DMPL?

*Nível 2 — Intermediário*
9. Monte o FCO pelo método indireto: LL 80, depreciação 50, contas a receber +20, estoques +10, fornecedores +10.
10. Para a Alfa, calcule FCL e a variação de caixa (capex 80, dividendos 20, amortização 30).
11. Calcule ROE (PL final 460), ROA (ativo 1.040) e a decomposição de Dupont.
12. Calcule NOPAT e ROIC (EBIT 150, alíquota de 34%, PL 460 e dívida líquida 290).
13. PMR de contas a receber de R\$ 220 sobre receita de R\$ 1.000 (360 dias).
14. Estoque inicial de 100 un. a R\$ 10; compra de 100 a R\$ 12; venda de 150. Calcule CMV pelo PEPS e pelo custo médio.
15. Depreciação linear: custo de R\$ 1.000, residual de R\$ 100, 10 anos.
16. Dívida líquida/EBITDA e cobertura de juros da Alfa.

*Nível 3 — Avançado*
17. Explique por que a depreciação aparece na DFC indireta.
18. Mostre que aumento de contas a receber reduz o FCO.
19. Calcule os accruals da Alfa com ativo médio de R\$ 1.020.
20. Discuta três sinais de má qualidade dos lucros.
21. Se o WACC é de 13,5% e o ROIC de 13,2%, a empresa cria valor?
22. Compare PEPS e custo médio em um cenário de deflação.

== Gabarito Comentado

*Nível 1*
1. $"Ativo" = "Passivo" + "Patrimônio líquido"$.
2. *Competência:* reconhece quando o fato gerador ocorre; *caixa:* quando o dinheiro entra ou sai.
3. Lucro bruto $= 400$ (margem 40%); EBITDA $= 200$ (20%).
4. EBIT $= 150$; LAIR $= 120$; lucro líquido $= 80$ (margem de 8%).
5. $460 / 260 = "1,77"$.
6. Há desvio relevante, mas não a ponto de tornar as demonstrações inadequadas como um todo; é sinal de atenção.
7. $370 - 80 = 290$.
8. Mostra como o PL variou (lucros, dividendos, aumentos de capital e reservas).

*Nível 2*
9. FCO $= 80 + 50 - 20 - 10 + 10 = 110$.
10. FCL $= 110 - 80 = 30$; variação do caixa $= 110 - 80 - 20 - 30 = -20$.
11. ROE $= 80 / 460 = "17,4"\%$; ROA $= 80 / 1.040 = "7,7"\%$; Dupont: $8\% times "0,96" times "2,26"$.
12. NOPAT $= 150 times "0,66" = 99$; capital $= 750$; ROIC $= "13,2"\%$.
13. $220 / 1.000 times 360 = 79$ dias.
14. PEPS: $1.600$; custo médio: $1.650$.
15. $(1.000 - 100) / 10 = 90$ por ano.
16. $290 / 200 = "1,45"$x; $150 / 30 = "5,0"$x.

*Nível 3*
17. A depreciação reduz o lucro mas não consome caixa; por isso é somada de volta ao partir do lucro.
18. Um aumento de contas a receber significa vendas reconhecidas na DRE (no lucro) cujo caixa ainda não entrou; subtrai-se na DFC, reduzindo o FCO.
19. $(80 - 110) / 1.020 = -"2,9"\%$.
20. Contas a receber crescendo muito acima da receita; FCO persistentemente abaixo do lucro; itens não recorrentes frequentes; mudanças de política contábil; parecer com ressalva; transações relevantes com partes relacionadas.
21. Marginalmente *não*: ROIC < WACC indica retorno abaixo do custo de capital (destruição leve de valor), embora a diferença seja pequena e dependa das estimativas.
22. Com preços caindo, o PEPS dá CMV maior (custos antigos mais altos) e lucro menor que o custo médio; o efeito se inverte em relação ao cenário de alta.


== Modelos de Diagnóstico: Z-Score de Altman, Piotroski e Alavancagem Operacional

=== Z-Score de Altman

O *Z-Score* de Altman (1968) combina cinco razões contábeis em um índice para estimar o risco de dificuldades financeiras de empresas industriais de capital aberto: $ Z = "1,2" X_1 + "1,4" X_2 + "3,3" X_3 + "0,6" X_4 + "1,0" X_5 $, em que $X_1$ é capital de giro ÷ ativo total, $X_2$ lucros retidos ÷ ativo total, $X_3$ EBIT ÷ ativo total, $X_4$ valor de mercado do patrimônio ÷ passivo total e $X_5$ receita ÷ ativo total. Na versão original, $Z > "2,99"$ indica zona *segura*, entre $"1,81"$ e $"2,99"$ *zona cinzenta* e abaixo de $"1,81"$ zona de *risco*. Considere uma empresa com ativo de R\$ 1.200, capital de giro de R\$ 150, lucros retidos de R\$ 300, EBIT de R\$ 200, valor de mercado do patrimônio de R\$ 900, passivo de R\$ 700 e receita de R\$ 1.500: $X_1 = "0,125"$, $X_2 = "0,25"$, $X_3 = "0,167"$, $X_4 = "1,286"$, $X_5 = "1,25"$, e $Z = "3,07"$, na zona segura. Uma empresa pressionada (ativo de R\$ 1.000, capital de giro de −R\$ 50, prejuízos acumulados de R\$ 100, EBIT de R\$ 20, patrimônio a mercado de R\$ 150, passivo de R\$ 900 e receita de R\$ 800) tem $Z = "0,77"$, em zona de risco. Há variantes para empresas não industriais e mercados emergentes, com coeficientes e faixas diferentes; o modelo é uma *triagem*, não uma previsão, e funciona melhor em empresas de perfil semelhante às da amostra original.

=== F-Score de Piotroski

O *F-Score* de Piotroski (2000) soma nove critérios binários (1 ponto cada) para medir a qualidade financeira, em geral aplicado a empresas de baixo P/VP. *Rentabilidade:* ROA positivo, fluxo de caixa operacional positivo, ROA crescente, fluxo de caixa operacional maior que o lucro líquido (qualidade dos lucros). *Alavancagem e liquidez:* queda da dívida de longo prazo em relação ao ativo, liquidez corrente crescente, sem emissão de novas ações. *Eficiência:* margem bruta crescente e giro do ativo crescente. Pontuações de 8 ou 9 indicam fundamentos fortes; de 0 a 2, fracos. A ideia é separar, entre as empresas "baratas", as que melhoram das que se deterioram. Como qualquer filtro, ele precisa ser validado antes de ser usado e não captura o preço pago.

=== Alavancagem operacional e ponto de equilíbrio

A estrutura de custos fixos e variáveis determina quanto o lucro responde a mudanças na receita. O *grau de alavancagem operacional* é $ "GAO" = "Margem de contribuição" / "EBIT" $. Com receita de R\$ 1.000, custos variáveis de R\$ 600 e custos fixos de R\$ 250, a margem de contribuição é de R\$ 400 (40%), o EBIT é de R\$ 150 e $"GAO" = 400/150 = "2,67"$. Um aumento de 10% na receita eleva o EBIT em 26,7% (de R\$ 150 para R\$ 190), e uma queda de 10% o reduz na mesma proporção (para R\$ 110). O *ponto de equilíbrio contábil* é $ "Receita de equilíbrio" = "Custos fixos" / "Margem de contribuição (%)" = 250 / "0,40" = 625 $. Empresas com muitos custos fixos (aviação, siderurgia, infraestrutura) têm alavancagem operacional alta: lucram muito na alta e sofrem na queda. Somada à alavancagem *financeira* (dívida), a alavancagem total multiplica a volatilidade do lucro por ação.

== Exercícios Complementares: Alavancagem Operacional

1. Uma empresa tem receita de R\$ 800, custos variáveis de R\$ 480 e custos fixos de R\$ 200. Calcule a margem de contribuição, o EBIT, o GAO e a receita de equilíbrio. Qual o efeito de +10% na receita sobre o EBIT? *Resposta:* margem de contribuição $= 320$ (40%); EBIT $= 120$; GAO $= 320/120 = "2,67"$; receita de equilíbrio $= 200 / "0,4" = 500$; com +10% na receita o EBIT sobe 26,7% (de 120 para 152).

== Estudo de Caso Resolvido: Sinais de Alerta na Beta S.A.

*Situação.* A Beta S.A. reportou no ano 1: receita de R\$ 1.000, lucro líquido de R\$ 80, contas a receber de R\$ 150 e fluxo de caixa operacional (FCO) de R\$ 90. No ano 2: receita de R\$ 1.100 (+10%), lucro líquido de R\$ 95 (+19%), contas a receber de R\$ 210 (+40%) e FCO de R\$ 20.

*Passo 1 — Prazo de recebimento.* $"PMR"_1 = 150 / 1.000 times 360 = 54$ dias; $"PMR"_2 = 210 / 1.100 times 360 = 69$ dias: aumento de 15 dias. As vendas crescem 10%, mas as contas a receber crescem 40%.

*Passo 2 — Lucro versus caixa.* A conversão de lucro em caixa cai de $90 / 80 = 112\%$ para $20 / 95 = 21\%$. Os *accruals* (lucro líquido menos FCO), $95 - 20 = 75$, ou 79% do lucro, são *altos e positivos*: o lucro não vira dinheiro.

*Passo 3 — Hipóteses.* *(i)* Concessão de *prazos maiores* para impulsionar vendas; *(ii)* *reconhecimento antecipado* de receita; *(iii)* *aumento da inadimplência* ainda não provisionado; *(iv)* mudança no mix de clientes. Cada uma tem implicações distintas para o valuation e o risco de crédito.

*Passo 4 — Verificações.* Ler as *notas explicativas* (políticas de reconhecimento de receita, provisão para devedores duvidosos, vendas a prazo, partes relacionadas, antecipação de recebíveis), o *parecer do auditor*, a *concentração de clientes* e a *dívida líquida/EBITDA*. Comparar com *pares do setor*.

*Conclusão.* Lucro crescente com FCO em queda e contas a receber disparando é um *sinal de alerta clássico*; não prova fraude, mas exige explicação documentada antes de confiar nos números.

== Resumo e Leituras Recomendadas

#checklist[
  - O balanço fecha (Ativo = Passivo + PL); a DRE segue a competência; a DFC mostra o caixa; os três se conectam.
  - FCO = lucro + depreciação ± variação de capital de giro; FCL = FCO − capex.
  - Dupont decompõe o ROE; ROIC acima do WACC cria valor; dívida líquida/EBITDA e cobertura de juros medem o risco financeiro.
  - Qualidade dos lucros: compare lucro e caixa, olhe contas a receber, estoques, partes relacionadas, notas e parecer.
  - PEPS e custo médio (e depreciação) alteram o lucro, não o caixa (exceto pelo efeito fiscal).
]

*Leituras recomendadas*
- IUDÍCIBUS, Sérgio de et al. _Manual de Contabilidade Societária_. Atlas.
- MARION, José Carlos. _Análise das Demonstrações Contábeis_. Atlas.
- ASSAF NETO, Alexandre. _Estrutura e Análise de Balanços_. Atlas.
- PENMAN, Stephen. _Financial Statement Analysis and Security Valuation_. McGraw-Hill.
- Portais: CVM, CPC (cpc.org.br) e B3.


= Análise Fundamentalista e Valuation

#objetivos(
  [Distinguir preço de valor e conduzir uma análise qualitativa e quantitativa de uma empresa.],
  [Calcular custo de capital (CAPM, beta alavancado, WACC) e valor pelo fluxo de caixa descontado, por dividendos e por múltiplos.],
  [Interpretar P/L, P/VP, EV/EBITDA, PEG e dividend yield, e saber quando cada um é adequado.],
  [Testar a sensibilidade de um modelo, reconhecer armadilhas de valor e aplicar margem de segurança.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Casos e referências citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Modelos de valuation dependem de premissas; os números são ilustrativos e *não são recomendação de investimento*.
]

== Contexto e Conceitos

=== O que é e para que existe

A *análise fundamentalista* estima o *valor intrínseco* de um ativo a partir dos seus *fundamentos*: lucros, fluxos de caixa, risco e crescimento. O princípio central é que *preço* é o que se paga e *valor* é o que se recebe; comprar abaixo do valor, com *margem de segurança*, é o fundamento da filosofia de _value investing_. É usada por gestores, analistas de _equity research_, bancos de investimento (em fusões e ofertas) e investidores de longo prazo.

=== Como surgiu e evoluiu

*Benjamin Graham* e *David Dodd* publicaram _Security Analysis_ em 1934, após a quebra de 1929, estabelecendo o método. *John Burr Williams* (1938) propôs o valor como valor presente dos dividendos; *Gordon* (1959) deu a fórmula do crescimento constante; *Modigliani e Miller* (1958) e *Sharpe* (1964, CAPM) fundamentaram o custo de capital; *Damodaran* popularizou o FCD e as boas práticas de valuation. *Warren Buffett*, aluno de Graham, ficou associado ao investimento em empresas de qualidade com vantagens competitivas duráveis (_moat_).

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Valor intrínseco], [Valor estimado com base nos fundamentos],
  [Margem de segurança], [Desconto do preço em relação ao valor estimado],
  [Moat], [Vantagem competitiva duradoura],
  [FCFF e FCFE], [Fluxo de caixa livre da firma e do acionista],
  [WACC], [Custo médio ponderado de capital],
  [CAPM e beta], [Modelo de retorno exigido e sensibilidade ao mercado],
  [Prêmio de risco de mercado], [Retorno esperado do mercado acima da taxa livre de risco],
  [Valor terminal], [Valor após o período explícito de projeção],
  [Crescimento na perpetuidade], [Taxa de crescimento de longo prazo, limitada ao crescimento da economia],
  [EV (valor da firma)], [Valor de mercado do capital próprio mais dívida líquida],
  [Múltiplos], [P/L, P/VP, EV/EBITDA, P/FCL, entre outros],
  [PEG], [P/L dividido pelo crescimento esperado],
  [Dividend yield e payout], [Dividendos ÷ preço; dividendos ÷ lucro],
  [ROE e ROIC], [Retornos sobre o patrimônio e sobre o capital investido],
  [Valor residual (RI)], [Lucro acima do custo do capital próprio],
  [Soma das partes], [Valuation separado por unidade de negócio],
  [Armadilha de valor (value trap)], [Ação barata por razões justas],
  [Análise top-down e bottom-up], [Do macro ao setor e à empresa; da empresa ao macro],
)

== Mecânica Detalhada

=== O processo de uma análise

1. *Entender o negócio:* produtos, clientes, concorrentes, fontes de receita e custos.
2. *Avaliar a vantagem competitiva (moat):* marca, escala, custos baixos, efeito de rede, regulação, tecnologia, custos de troca.
3. *Analisar a gestão e a governança:* histórico de alocação de capital, alinhamento com minoritários, transparência, segmento de listagem.
4. *Analisar o setor e o ciclo:* regulação, concorrência, sazonalidade, sensibilidade a juros e câmbio.
5. *Analisar as demonstrações:* crescimento, margens, retorno sobre capital, endividamento, geração de caixa e qualidade dos lucros (ver o capítulo de Contabilidade).
6. *Projetar* receitas, margens, investimentos e capital de giro para um horizonte explícito.
7. *Estimar o custo de capital e o valor*, por FCD, dividendos e múltiplos.
8. *Testar cenários e sensibilidades* e comparar com o preço de mercado.
9. *Decidir com margem de segurança* e acompanhar a tese.

=== Famílias de modelos

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Modelo], [Como funciona], [Quando usar]),
  [FCD (FCFF ou FCFE)], [Valor presente dos fluxos futuros descontados ao custo de capital], [Empresas com fluxos projetáveis; método de referência],
  [Dividendos descontados (DDM)], [Valor presente dos dividendos futuros], [Empresas maduras que distribuem de forma estável],
  [Lucro residual (RI) e P/VP], [Valor contábil mais lucros acima do custo de capital], [Bancos e seguradoras],
  [Múltiplos de comparáveis], [Aplica múltiplos de pares ao negócio], [Referência rápida e avaliação relativa],
  [Múltiplos de transações], [Preços pagos em aquisições], [Fusões e aquisições],
  [Soma das partes], [Avalia cada unidade separadamente], [Conglomerados e holdings],
  [Valor patrimonial ajustado], [Ativos e passivos a valor de mercado], [Empresas em liquidação ou de ativos],
)

=== Indicadores e múltiplos

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Múltiplo], [Cálculo], [Observação]),
  [P/L], [Preço ÷ lucro por ação], [Alto: crescimento esperado ou lucro deprimido; baixo: risco ou ciclo],
  [P/VP], [Preço ÷ valor patrimonial por ação], [Útil em bancos e empresas de ativos; liga-se ao ROE],
  [EV/EBITDA], [(Valor de mercado + dívida líquida) ÷ EBITDA], [Compara empresas com estruturas de capital diferentes],
  [EV/EBIT], [EV ÷ EBIT], [Considera depreciação],
  [P/FCL (ou FCF yield)], [Preço ÷ fluxo de caixa livre por ação], [Mede o caixa que sobra],
  [Dividend yield], [Dividendos dos últimos 12 meses ÷ preço], [Sustentabilidade do payout],
  [PEG], [P/L ÷ crescimento esperado dos lucros (%)], [Ajusta o P/L pelo crescimento],
)

=== Custo de capital: do CAPM ao WACC

O *CAPM* estima o retorno exigido do acionista: $k_e = r_f + beta (r_m - r_f)$. O *beta* de uma empresa depende do setor e da alavancagem: o *beta alavancado* é maior que o *desalavancado* (_unlevered_). Pela fórmula de Hamada: $beta_L = beta_U [1 + (1 - t) D / E]$. O custo da dívida é o rendimento atual de mercado de dívida da empresa, líquido de impostos: $k_d (1 - t)$. O *WACC*: $E / (E + D) k_e + D / (E + D) k_d (1 - t)$.

=== Fluxo de caixa descontado

$ "FCFF" = "EBIT" (1 - t) + "Depreciação" - "Capex" - Delta "NCG" $
O valor da firma é a soma dos FCFF projetados descontados ao WACC mais o *valor terminal*, que pode ser calculado por crescimento na perpetuidade ($"VT" = "FCFF"_n (1 + g) / ("WACC" - g)$) ou por múltiplo de saída. O *valor do capital próprio* é o valor da firma menos a dívida líquida (e outras obrigações como minoritários); dividido pelo número de ações, dá o valor por ação.

=== Valuation de bancos e empresas financeiras

Bancos não têm FCFF utilizável (dívida é matéria-prima). Usam-se *DDM*, *P/VP justificado* e *lucro residual*. O *P/VP justificado* é $"P/VP" = ("ROE" - g) / (k_e - g)$.

=== Fontes de dados

Formulário de Referência, DFP, ITR e releases de resultados (CVM e RI das empresas); consenso de analistas; dados setoriais; relatórios de agências; Banco Central (macro) e IBGE (setoriais).

== Matemática do Valuation

=== Gordon e DDM de dois estágios

Crescimento constante: $P_0 = D_1 / (k - g)$, com $k > g$. Para uma empresa com crescimento $g_1$ por $n$ anos e depois $g_2$ para sempre:
$ P_0 = sum_(t=1)^n D_t / (1 + k)^t + (D_(n+1) / (k - g_2)) / (1 + k)^n $
Com $D_0 = "2,00"$, $g_1 = 10\%$ por 3 anos, $g_2 = 4\%$ e $k = 12\%$: $D_1 = "2,20"$; $D_2 = "2,42"$; $D_3 = "2,662"$; $D_4 = "2,768"$; $P_3 = "2,768" / "0,08" = "34,61"$; $P_0 = "2,20" / "1,12" + "2,42" / "1,12"^2 + "2,662" / "1,12"^3 + "34,61" / "1,12"^3 = "30,42"$.

=== Beta alavancado e WACC

Com $beta_U = "0,8"$, $D / E = "0,5"$ e $t = 34\%$: $beta_L = "0,8" times [1 + "0,66" times "0,5"] = "1,064"$. Com $r_f = 10\%$ e prêmio de 6%: $k_e = 10\% + "1,064" times 6\% = "16,38"\%$. Com $k_d = 12\%$, $k_d (1 - t) = "7,92"\%$, pesos de capital próprio de 66,7% e de dívida de 33,3%: $"WACC" = "0,667" times "16,38"\% + "0,333" times "7,92"\% = "13,56"\%$.

=== FCD com sensibilidade

Fluxos livres de R\$ 100, 110 e 120 milhões nos anos 1 a 3; dívida líquida de R\$ 300 milhões; 100 milhões de ações. Com WACC de 12% e $g = 3\%$: $"VT" = 120 times "1,03" / "0,09" = "1.373,3"$; valor da firma de R\$ 1.239,9; capital próprio de R\$ 939,9; *R\$ 9,40 por ação*. O valor terminal responde por 78,8% do valor da firma. A sensibilidade é grande:

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Valor por ação (R\$)], [$g = 2\%$], [$g = 3\%$], [$g = 4\%$]),
  [WACC de 11%], [9,62], [10,97], [12,71],
  [WACC de 12%], [8,34], [9,40], [10,73],
  [WACC de 13%], [7,29], [8,14], [9,19],
)

=== Valor terminal por múltiplo e crescimento implícito

Se, em vez do crescimento, usa-se um múltiplo de saída de 7,5x sobre um EBITDA de R\$ 250 milhões no ano 3, o valor terminal é de R\$ 1.875 milhões, e o valor por ação sobe para R\$ 12,97. Esse múltiplo implica um *crescimento perpétuo de $g = ("VT" times "WACC" - "FCFF"_n) / ("VT" + "FCFF"_n) = (1.875 times "0,12" - 120) / (1.875 + 120) = "5,3"\%$*, provavelmente *acima* do crescimento sustentável da economia: sinal de otimismo.

=== P/VP justificado e P/L justificado

Para um banco com ROE de 16%, $k_e = 14\%$ e $g = 5\%$: $"P/VP" = ("0,16" - "0,05") / ("0,14" - "0,05") = "1,22"$. Para uma empresa com payout de 50%, $g = 5\%$ e $k_e = 14\%$: $"P/L" = "0,5" times "1,05" / "0,09" = "5,8"$. Um ROE maior que $k_e$ justifica P/VP maior que 1.

=== Lucro residual

$ "RI" = ("ROE" - k_e) times "PL" $
Com PL de R\$ 100, ROE de 16% e $k_e = 14\%$: RI $= 2$ por ano; o valor da empresa é o PL mais o valor presente dos lucros residuais.

=== PEG e valor de Graham

$"PEG" = "P/L" / g$: com P/L de 15 e crescimento esperado de 10% ao ano, PEG $= "1,5"$. A *fórmula de Graham* $sqrt("22,5" times "LPA" times "VPA")$ dá um valor de referência histórico: com LPA de R\$ 3,50 e VPA de R\$ 20, R\$ 39,69.

=== Soma das partes

Uma holding com a unidade A (EBITDA de R\$ 100 milhões a 5x, R\$ 500 milhões) e a unidade B (EBITDA de R\$ 50 milhões a 6x, R\$ 300 milhões) vale R\$ 800 milhões em ativos; se a holding é negociada por R\$ 600 milhões, o *desconto de holding* é de 25%.

== Exemplos Graduados

=== Nível 1 — Múltiplos simples

Ação a R\$ 25 com LPA de R\$ 3,50, VPA de R\$ 20 e DPA de R\$ 1,75: P/L $= "7,14"$; P/VP $= "1,25"$; dividend yield $= 7\%$; earnings yield $= 14\%$ (inverso do P/L); payout $= 50\%$; ROE $= "17,5"\%$. Compare com a taxa de juros: um earnings yield de 14% com NTN-B a 7,5% real e inflação de 5% (cerca de 12,9% nominal) é *comparável*, sem folga clara. A comparação é aproximada: o lucro das empresas tende a crescer com a inflação, enquanto o juro nominal é fixo, e por isso muitos analistas comparam o earnings yield com o juro *real*.

=== Nível 2 — EV/EBITDA

Uma empresa com valor de mercado de R\$ 1.200 milhões, dívida líquida de R\$ 300 milhões e EBITDA de R\$ 200 milhões negocia a $1.500 / 200 = "7,5"$x. Se pares negociam a 6x, seria 25% mais cara; se a 9x, mais barata. É preciso comparar *crescimento, margens, risco e alavancagem*.

=== Nível 3 — FCD e margem de segurança

O FCD indica R\$ 9,40 por ação; um investidor exige *margem de segurança de 25%* e só compra abaixo de $"9,40" times "0,75" = "R$" "7,05"$. Se o mercado paga R\$ 8,00, o preço está abaixo do valor central, mas acima do preço de compra desejado; se a empresa tiver WACC real de 13% (valor R\$ 8,14), a margem desaparece. *O valor não é um ponto, é uma faixa.*

=== Nível 4 — Armadilha de valor versus oportunidade

Duas empresas negociam a P/L de 4: a *A* é uma empresa cíclica de commodities no topo do ciclo (lucros no pico); a *B* tem lucros estáveis, mas foi punida por um problema pontual de governança. Em A, o P/L baixo reflete lucro *inflado* e a queda esperada: o lucro "normalizado" é metade, e o P/L normalizado é 8. Em B, o P/L baixo pode ser oportunidade, mas só se o problema for resolvido. *A mesma métrica leva a conclusões opostas.*

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, 1999–2000], [Empresas de internet negociadas a múltiplos de receita sem lucros desabaram], [Narrativa sem fluxo de caixa não sustenta preço],
  [EUA, 2001 — Enron], [Lucros e dívidas manipulados; ações foram a zero], [Qualidade dos lucros e governança],
  [Brasil, 2008], [Fortes quedas de ações cíclicas em meio à crise global], [Normalizar lucros e considerar ciclo],
  [Brasil, 2011–2015], [Empresas estatais e de commodities perderam valor com intervenção e queda de preços], [Risco regulatório e de governança afetam o valor],
  [Brasil, 2023 — Americanas], [Fraude contábil derrubou o valor da empresa em dias], [A análise precisa verificar passivos fora do balanço],
  [Mundo, 2020–2021], [Ações de crescimento subiram a múltiplos elevados e depois caíram com a alta dos juros], [Valuation é sensível à taxa de desconto],
  [Berkshire Hathaway, décadas], [Estratégia de comprar empresas de qualidade com margem de segurança], [Disciplina e horizonte longo são difíceis de manter],
)

Os resumos acima são fatos amplamente noticiados; confira dados em fontes primárias.

== Comparativos e Quando Usar Cada Método

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Método], [Vantagem], [Limite], [Melhor uso]),
  [FCD], [Rigoroso; permite cenários], [Sensível a WACC e g; premissas subjetivas], [Empresas com fluxos projetáveis],
  [DDM], [Simples], [Depende da política de dividendos], [Empresas maduras e pagadoras],
  [Múltiplos], [Rápido; reflete o mercado], [Compara só o que é comparável], [Triagem e avaliação relativa],
  [P/VP e RI], [Adequado a bancos], [Depende de contabilidade e ROE], [Instituições financeiras],
  [Soma das partes], [Revela descontos de holding], [Exige dados por unidade], [Conglomerados],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Estilo], [Procura], [Risco]),
  [Valor], [Preço abaixo do valor intrínseco], [Armadilha de valor; paciência],
  [Crescimento], [Empresas que crescem acima da média], [Pagar caro; sensibilidade a juros],
  [Qualidade (GARP)], [Crescimento a preço razoável com retornos altos], [Definir "razoável"],
  [Dividendos], [Distribuição consistente], [Cortes e armadilhas de yield],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Achar que P/L baixo significa "barato" sem analisar ciclo e qualidade.
2. Usar um único cenário e um único número de WACC e g.
3. Deixar o valor terminal dominar o resultado sem checar o crescimento implícito.
4. Comparar múltiplos de setores e perfis de risco diferentes.
5. Ignorar itens não recorrentes e a qualidade dos lucros.
6. Esquecer dívida líquida, minoritários e outras obrigações na ponte do valor da firma para o da ação.
7. Confundir valor intrínseco com preço-alvo de curto prazo.
8. Projetar crescimento acima do da economia indefinidamente.

*Casos-limite*
- *Empresas com prejuízo ou sem histórico:* P/L não existe; use múltiplos de receita, FCD de cenários e opções reais.
- *Empresas cíclicas:* normalize margens e lucros pelo ciclo.
- *Empresas com dívida elevada:* o valor do capital próprio é muito sensível ao valor da firma.
- *Holdings e controladas:* evite dupla contagem.
- *Ações PN e ON, units:* trabalhe com o valor por classe e os direitos econômicos.
- *Taxa de desconto em moeda:* use fluxos nominais com taxa nominal (ou reais com taxa real).
- *WACC menor que $g$:* o modelo de perpetuidade quebra.

== Exercícios

*Nível 1 — Básico*
1. Ação a R\$ 25, LPA de R\$ 3,50 e DPA de R\$ 1,75: P/L, dividend yield e payout.
2. Empresa com valor de mercado de R\$ 1.200 mm, dívida líquida de R\$ 300 mm e EBITDA de R\$ 200 mm: EV/EBITDA.
3. O que é margem de segurança?
4. Dividendo esperado de R\$ 2,00, $k = 14\%$ e $g = 4\%$: valor pelo Gordon.
5. CAPM com $r_f = 10\%$, $beta = "1,2"$ e prêmio de 6%.
6. O que é valor terminal?
7. Qual a diferença entre análise top-down e bottom-up?
8. O que é um moat?

*Nível 2 — Intermediário*
9. Calcule o beta alavancado com $beta_U = "0,8"$, $D / E = "0,5"$ e $t = 34\%$, e o custo do capital próprio com $r_f = 10\%$ e prêmio de 6%.
10. Calcule o WACC com pesos de 66,7% e 33,3%, $k_e$ de 16,38% e $k_d$ de 12% (alíquota de 34%).
11. Valor terminal com FCFF de 120, WACC de 12% e $g = 3\%$.
12. Valor por ação do FCD: fluxos de 100, 110 e 120; WACC de 12%; $g = 3\%$; dívida líquida de 300; 100 milhões de ações.
13. P/VP justificado com ROE de 16%, $k_e = 14\%$ e $g = 5\%$.
14. PEG com P/L de 15 e crescimento de 10%.
15. Lucro residual com PL de R\$ 100, ROE de 16% e $k_e = 14\%$.
16. DDM de dois estágios com $D_0 = "2,00"$, $g_1 = 10\%$ por 3 anos, $g_2 = 4\%$ e $k = 12\%$.

*Nível 3 — Avançado*
17. Calcule o crescimento implícito de um valor terminal de R\$ 1.875 com FCFF de 120 e WACC de 12%.
18. Quanto o valor por ação do exercício 12 varia com WACC de 13% e $g = 3\%$? E de 11%?
19. Com margem de segurança de 25% sobre o valor de R\$ 9,40, qual o preço máximo de compra?
20. Soma das partes: unidades de R\$ 500 mm e R\$ 300 mm; a holding vale R\$ 600 mm. Qual o desconto?
21. Duas empresas com P/L de 4: uma cíclica no pico e outra estável. Como interpretar?
22. Por que $k > g$ é condição do modelo de Gordon?

== Gabarito Comentado

*Nível 1*
1. P/L $= 25 / "3,50" = "7,14"$; DY $= "1,75" / 25 = 7\%$; payout $= 50\%$.
2. $(1.200 + 300) / 200 = "7,5"$x.
3. O desconto entre o preço de compra e o valor estimado, para absorver erros de análise.
4. $2 / ("0,14" - "0,04") = "R$" "20,00"$.
5. $10\% + "1,2" times 6\% = "17,2"\%$.
6. O valor, na data final da projeção, de todos os fluxos posteriores.
7. *Top-down:* parte do cenário macro e do setor para a empresa; *bottom-up:* parte da empresa e agrega.
8. Vantagem competitiva duradoura que protege margens e retornos.

*Nível 2*
9. $beta_L = "0,8" times (1 + "0,66" times "0,5") = "1,064"$; $k_e = 10\% + "1,064" times 6\% = "16,38"\%$.
10. $"0,667" times "16,38"\% + "0,333" times 12\% times "0,66" = "10,93"\% + "2,64"\% = "13,56"\%$.
11. $120 times "1,03" / ("0,12" - "0,03") = "1.373,3"$.
12. *R\$ 9,40* por ação.
13. $("0,16" - "0,05") / ("0,14" - "0,05") = "1,22"$.
14. $15 / 10 = "1,5"$.
15. $("0,16" - "0,14") times 100 = 2$ por ano.
16. $P_0 approx "R$" "30,42"$.

*Nível 3*
17. $g = (1.875 times "0,12" - 120) / (1.875 + 120) = "5,3"\%$.
18. WACC de 13%: R\$ 8,14 (−13,4%); WACC de 11%: R\$ 10,97 (+16,7%).
19. $"9,40" times "0,75" = "R$" "7,05"$.
20. $(800 - 600) / 800 = 25\%$.
21. A cíclica provavelmente tem lucros inflados pelo ciclo (P/L normalizado maior); a estável pode estar com desconto por um problema pontual; é preciso analisar *por que* o P/L é baixo.
22. Se $g >= k$, a série dos dividendos descontados não converge e o valor seria infinito; economicamente, nenhuma empresa cresce acima da economia para sempre.


== Qualidade dos Lucros, ROIC e Criação de Valor

=== DuPont: de onde vem o ROE

O retorno sobre o patrimônio se decompõe em três alavancas: $ "ROE" = ("LL" / "Receita") times ("Receita" / "Ativo") times ("Ativo" / "PL") $, isto é, *margem líquida*, *giro do ativo* e *alavancagem*. Uma empresa com lucro líquido de R\$ 180, receita de R\$ 1.500, ativo de R\$ 2.400 e patrimônio de R\$ 1.200 tem margem de 12%, giro de 0,625 e alavancagem de 2,0 vezes, logo ROE de $"0,12" times "0,625" times "2,0" = 15%$. Duas empresas com o mesmo ROE podem ser muito diferentes: uma por margem alta (marca, nicho), outra por giro alto (varejo de volume) ou por dívida (mais risco).

=== ROIC, spread e lucro econômico

O *ROIC* mede o retorno do capital investido, independentemente de como é financiado: $ "ROIC" = "NOPAT" / "Capital investido" $, com $ "NOPAT" = "EBIT" times (1 - t) $. Com EBIT de R\$ 400 e alíquota de 34%, o NOPAT é R\$ 264; com capital investido de R\$ 2.000, o ROIC é *13,2%*. Se o WACC é 10,5%, o *spread* é 2,7 pontos percentuais e o *lucro econômico* (EVA) é $264 - "0,105" times 2.000 = 54$. Só há criação de valor quando o ROIC supera o WACC; crescer com ROIC abaixo do custo de capital destrói valor, mesmo que o lucro contábil suba.

=== Crescimento sustentável e reinvestimento

O crescimento do lucro operacional depende de quanto se reinveste e a que retorno: $ g = "ROIC" times "taxa de reinvestimento" $. Com ROIC de 13,2% e reinvestimento de 50% do NOPAT, o crescimento sustentável é 6,6%. Inversamente, para crescer 5% com ROIC de 13,2% basta reinvestir cerca de 38% do NOPAT, o que libera 62% para distribuição. Esse vínculo evita premissas incoerentes no valor terminal, como crescer na perpetuidade sem reinvestir.

=== Qualidade dos lucros

Lucro contábil não é caixa. Sinais de qualidade: *fluxo de caixa operacional próximo ou acima do lucro líquido* no médio prazo; *accruals* baixos; margens estáveis; receita reconhecida sem alongamento de recebíveis. Um indicador simples é o *accrual ratio* $ ("LL" - "FCO") / "Ativo médio" $: com LL de R\$ 180, FCO de R\$ 120 e ativo de R\$ 2.400, ele vale 2,5% e a conversão de caixa é de 67% do lucro. Persistência de accruals altos, crescimento de contas a receber acima da receita, estoques inflando e capitalização agressiva de despesas são alertas clássicos. Itens não recorrentes (venda de ativos, créditos tributários) devem ser separados do lucro recorrente antes de qualquer múltiplo.

=== Do ROIC ao múltiplo

Combinando os elementos, o EV/NOPAT justificado de uma empresa em crescimento estável é $ ( 1 - g / "ROIC" ) / ("WACC" - g) $. Com ROIC de 13,2%, WACC de 10,5% e g de 4%, o múltiplo é $ (1 - "0,04"/"0,132") / ("0,105" - "0,04") = "0,697"/"0,065" = "10,7" $ vezes o NOPAT. Se g subir para 6% sem mudar o ROIC, o múltiplo vai a $(1 - "0,4545")/"0,045" = "12,1"$; se o ROIC cair para 10,5% (igual ao WACC), o crescimento deixa de agregar valor e o múltiplo é $1/"WACC" = "9,5"$ para qualquer g.

== Valuation Probabilístico: Simulação de Monte Carlo

=== Por que simular

Um valuation de ponto único (um número) esconde a incerteza das premissas, em especial o *custo de capital* e o *crescimento na perpetuidade*, que movem o valor terminal de forma desproporcional. A *simulação de Monte Carlo* sorteia as premissas de distribuições plausíveis, calcula o valor em cada sorteio e descreve o *conjunto* de resultados. Considere uma empresa com fluxo de caixa livre de R\$ 100 milhões e valor, em perpetuidade, $ V = "FCF"_0 (1 + g) / ("WACC" - g) $ No caso-base, com $g = 3%$ e WACC de 12%, $V = 100 times "1,03" / "0,09" = "R$" 1.144$ milhões.

=== Um experimento

Sorteando 100.000 pares de premissas, com $g$ normal de média 3% e desvio de 0,5 ponto percentual, e WACC normal de média 12% e desvio de 1 ponto percentual (sementes fixas, resultados ilustrativos e reproduzíveis com um gerador de números pseudoaleatórios), o valor médio é de cerca de *R\$ 1.163 milhões* (acima do caso-base, porque a função é *convexa* no WACC), a mediana de *R\$ 1.144 milhões*, e os percentis de 5% e 95% são de cerca de *R\$ 946 milhões* e *R\$ 1.443 milhões*. Se a empresa vale hoje R\$ 1.100 milhões, a probabilidade de o valor intrínseco simulado ser *menor* que o preço é de cerca de *38%*, e a de ser maior que R\$ 1.500 milhões, de cerca de *3%*. Isso mostra que a *margem de segurança* pode ser lida como probabilidade, e não só como desconto sobre um ponto.

=== Cuidados

A simulação é tão boa quanto as distribuições escolhidas: premissas correlacionadas (crescimento alto costuma vir com WACC alto) devem ser sorteadas *em conjunto*, com correlação; a cauda importa mais que a média, e a simulação sozinha não corrige premissas enviesadas. O resultado deve ser acompanhado de *análise de sensibilidade* (tabelas de WACC por crescimento) e de *cenários* qualitativos (vistos neste capítulo). Todos os números deste exemplo são ilustrativos.

== O que Olhar em Cada Setor: Indicadores Específicos

Os mesmos múltiplos (P/L, EV/EBITDA) dizem coisas diferentes conforme o negócio. A análise setorial acrescenta indicadores próprios e *cuidados de comparação*. A tabela resume alguns.

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Setor], [Indicadores típicos], [Cuidado]),
  [Bancos], [ROE, margem financeira (NIM), índice de eficiência, inadimplência (NPL), cobertura, Basileia], [EBITDA e dívida líquida não se aplicam; olhe capital e qualidade da carteira],
  [Seguradoras], [Sinistralidade, índice combinado, resultado financeiro, solvência], [O lucro depende do retorno das reservas e do ciclo de sinistros],
  [Varejo], [Vendas mesmas lojas (SSS), margem bruta, giro de estoque, ciclo financeiro], [Expansão de lojas mascara perda de produtividade],
  [Energia e saneamento (regulados)], [Base de ativos regulatória, tarifa, WACC regulatório, EBITDA ajustado], [Revisões tarifárias e o regulador definem o retorno],
  [Commodities], [Custo caixa por unidade, preço realizado, reservas, alavancagem a ciclo], [Lucros de pico não são recorrentes; use médias de ciclo],
  [Tecnologia/crescimento], [Receita recorrente, retenção de clientes, CAC e LTV, margem de contribuição], [Valor terminal domina o preço; sensibilidade a juros é alta],
  [Imobiliário e construção], [VGV, VSO, margem bruta, cobertura de caixa], [Reconhecimento de receita pelo avanço da obra exige leitura cuidadosa],
)

=== Exemplo de leitura: um banco

Considere um banco (R\$ milhões) com margem financeira de 80, receitas de serviços de 40, despesas operacionais de 60, provisões para perdas de 20 e alíquota de 25%. A receita total é 120 e o *índice de eficiência* é $60/120 = 50%$ (despesas para cada real de receita; quanto menor, melhor). O lucro antes do imposto é $120 - 60 - 20 = 40$, e o lucro líquido é $40 times "0,75" = 30$. Com patrimônio líquido de 300, o $"ROE" = 30/300 = 10%$. Com ativos rentáveis de 1.000, a *margem financeira líquida (NIM)* é de $80/1.000 = 8%$. Se o custo de capital próprio for de 14%, o banco *destrói valor* (ROE abaixo do custo de capital), e um P/VP justificado abaixo de 1 seria coerente: $"P/VP justificado" = ("ROE" - g)/(k_e - g)$; com $g = 4%$, $(10 - 4)/(14 - 4) = "0,6"$.

=== Exemplo de leitura: varejo

Se as vendas totais de um varejista subiram 6% em termos nominais e a inflação foi de 4%, o crescimento real foi de apenas $"1,06"/"1,04" - 1 = "1,9"%$. Se parte desse aumento veio de *lojas novas*, as *vendas mesmas lojas (SSS)* cresceram ainda menos em termos reais. A análise deve separar o crescimento *orgânico* (mesmas lojas) do crescimento por *expansão* e acompanhar o retorno das lojas novas sobre o capital investido.

== Exercícios Complementares: ROIC e Setores

1. Uma empresa tem EBIT de R\$ 300, alíquota de 34%, capital investido de R\$ 2.000 e WACC de 9%. Calcule o NOPAT, o ROIC e o lucro econômico. *Resposta:* NOPAT $= 300 times "0,66" = 198$; ROIC $= "9,9"%$; lucro econômico $= 198 - "0,09" times 2.000 = 18$ (cria valor, pois o ROIC supera o WACC).
2. Um banco tem ROE de 10%, custo de capital próprio de 14% e crescimento de 4%. Qual o P/VP justificado? *Resposta:* $(10 - 4) / (14 - 4) = "0,6"$.

== Valuation de Fundos Imobiliários: NOI, Cap Rate, P/VP e Rendimento

=== Do imóvel à cota

O valor de um FII de tijolo vem do que seus imóveis geram. O *resultado operacional líquido (NOI)* é a receita de aluguéis menos as despesas operacionais do imóvel. O *cap rate* é $ "NOI" / "Valor do imóvel" $, a taxa de retorno de mercado exigida para aquele tipo de imóvel. Se o mercado exige um cap rate de 8,5%, uma carteira com NOI de R\$ 120 milhões por ano vale $120 / "0,085" =$ R\$ 1.411,8 milhões (*valor dos imóveis*). Subtraindo a dívida de R\$ 200 milhões e somando o caixa de R\$ 30 milhões, o *valor patrimonial ajustado* é de R\$ 1.241,8 milhões, ou R\$ 124,18 por cota, com 10 milhões de cotas.

=== P/VP e rendimento

Se a cota é negociada a R\$ 118,00, o *P/VP* é de 118/124,18 = 0,95: a cota custa 5,0% menos do que o valor ajustado dos imóveis. O rendimento mensal de R\$ 0,85 por cota equivale a um *dividend yield* de 8,6% ao ano (0,85 × 12 ÷ 118). O *cap rate implícito no preço* de mercado (NOI dividido pelo valor da firma, isto é, preço das cotas mais dívida líquida) é de 8,89%, acima do cap rate de referência de 8,5%: o mercado desconta a carteira.

=== Sensibilidades

*Vacância e inadimplência* reduzem o NOI: com queda de 10% (NOI de R\$ 108 milhões), o valor ajustado cai para R\$ 1.100,6 milhões (R\$ 110,06 por cota, -11,4%). *Juros mais altos* elevam o cap rate: com mais 1 ponto percentual, o valor dos imóveis cai a R\$ 1.263,2 milhões e o valor ajustado a R\$ 1.093,2 milhões (R\$ 109,32 por cota, -12,0%). A *alavancagem* amplifica o efeito: a dívida é fixa, então variações do valor dos imóveis afetam proporcionalmente mais o patrimônio. Fundos de *papel* (que investem em títulos de crédito imobiliário) são avaliados pelo *rendimento*, pelo *risco de crédito* e pelo *indexador*, e não pelo cap rate.

=== Cuidados

Compare *P/VP* com a *qualidade e a liquidez dos imóveis* (um desconto pode refletir imóveis ruins), a *duração e o vencimento dos contratos*, a *concentração de inquilinos*, a *dívida* e as *taxas*. *Rendimentos distribuídos acima do resultado recorrente* (por exemplo, com ganhos de venda de imóveis) não são sustentáveis. Os números são ilustrativos.

== Tabela de Sensibilidade: o Valor por Ação em Função do WACC e do Crescimento

=== A construção

Uma empresa com fluxo de caixa livre de R\$ 100 milhões, que cresce 8% ao ano nos próximos 5 anos e depois cresce a uma taxa $g$ na perpetuidade, com dívida líquida de R\$ 300 milhões e 100 milhões de ações, tem o seguinte valor por ação, conforme o WACC e o $g$ de longo prazo:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([WACC], [$g$ = 2%], [$g$ = 3%], [$g$ = 4%]),
  [10%], [R\$ 13,37], [R\$ 15,16], [R\$ 17,55],
  [11%], [R\$ 11,49], [R\$ 12,84], [R\$ 14,56],
  [12%], [R\$ 9,99], [R\$ 11,03], [R\$ 12,33],
  [13%], [R\$ 8,77], [R\$ 9,59], [R\$ 10,59],
  [14%], [R\$ 7,75], [R\$ 8,41], [R\$ 9,20],
)

=== Leitura

O caso-base (WACC de 12% e $g$ de 3%) dá R\$ 11,03 por ação. A combinação *pessimista* (WACC de 14% e $g$ de 2%) leva o valor a R\$ 7,75, e a *otimista* (WACC de 10% e $g$ de 4%) a R\$ 17,55: a *amplitude* é de R\$ 9,80, ou 89% do caso-base. Duas premissas aparentemente próximas produzem valores muito diferentes, porque o *valor terminal* responde por grande parte do total e é muito sensível à diferença $("WACC" - g)$. Por isso o analista deve *apresentar uma faixa*, e não um ponto, e comparar o preço de mercado com o *intervalo*. O preço só é "barato" se estiver abaixo do valor mesmo com premissas conservadoras. Os números são ilustrativos.

== Estudo de Caso Resolvido: Cenários e Valor Esperado

*Situação.* Para a Alfa (dívida líquida de R\$ 300 milhões, 100 milhões de ações), três cenários de FCD: *pessimista* (fluxos de 90, 95 e 100; WACC de 13%; $g = 2\%$), *base* (100, 110 e 120; 12%; 3%) e *otimista* (110, 125 e 140; 11%; 4%).

*Passo 1 — Valor por ação.* Pessimista: *R\$ 5,66*; base: *R\$ 9,40*; otimista: *R\$ 15,24*.

*Passo 2 — Valor esperado.* Com probabilidades de 25%, 50% e 25%: $"0,25" times "5,66" + "0,50" times "9,40" + "0,25" times "15,24" = "R$" "9,92"$. A assimetria positiva (o otimista afasta-se mais da base que o pessimista) eleva a média acima do caso base.

*Passo 3 — Margem de segurança.* Se o investidor exige 25% de margem sobre o valor esperado, só compra abaixo de $"9,92" times "0,75" = "R$" "7,44"$. Se a ação custa R\$ 8,00, *não há margem* (ela está abaixo do valor esperado, mas acima do preço de compra desejado); se custar R\$ 5,50, o preço está abaixo do cenário pessimista: forte indício de oportunidade (ou de risco não modelado).

*Passo 4 — O que mais testar.* *Sensibilidade* a WACC e $g$ (ver a tabela do capítulo); *premissas operacionais* (margens, capex, capital de giro); *cross-check por múltiplos* (EV/EBITDA); e *eventos* (regulação, concorrência, financiamento). Os pesos das probabilidades são *julgamento*, não ciência.

*Conclusão.* O valuation é uma *distribuição*, não um número: apresente faixa, premissas e probabilidades, e decida com margem de segurança.

== Resumo e Leituras Recomendadas

#checklist[
  - Valor é diferente de preço; margem de segurança protege contra erros de projeção.
  - CAPM, beta alavancado e WACC dão a taxa de desconto; FCD, DDM, RI e múltiplos dão o valor.
  - O valor terminal domina o FCD; teste sensibilidade a WACC e $g$ e verifique o crescimento implícito.
  - Múltiplos servem para comparar, desde que os pares sejam comparáveis; P/L baixo pode ser armadilha.
  - Bancos usam P/VP justificado, DDM e lucro residual; holdings, soma das partes.
]

*Leituras recomendadas*
- GRAHAM, Benjamin; DODD, David. _Security Analysis_. McGraw-Hill.
- DAMODARAN, Aswath. _Avaliação de Investimentos_ e _Valuation_. Qualitymark; Wiley.
- KOLLER, Tim et al. _Valuation: Measuring and Managing the Value of Companies_. Wiley.
- MAUBOUSSIN, Michael. _More Than You Know_. Columbia.
- Portais: CVM (Formulário de Referência e demonstrações), B3 e sites de RI das empresas.


= Finanças Corporativas e Mercado de Capitais

#objetivos(
  [Explicar as três decisões da firma (investir, financiar e distribuir) e como se combinam para criar valor.],
  [Calcular WACC, o efeito da alavancagem e o valor com escudo fiscal; avaliar projetos por VPL, TIR, TIR modificada e índice de lucratividade.],
  [Descrever ofertas públicas (IPO, follow-on), fusões e aquisições, LBO, private equity e dívida estruturada.],
  [Analisar política de dividendos e recompras e interpretar covenants e riscos de endividamento.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Normas, práticas de mercado e casos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Percentuais de custos de ofertas e prêmios são ilustrativos.
]

== Contexto e Conceitos

=== O que é e para que existe

*Finanças corporativas* estudam como as empresas decidem *onde investir* (orçamento de capital), *como financiar* esses investimentos (estrutura de capital) e *quanto distribuir* aos acionistas (política de dividendos), com o objetivo de *maximizar o valor da empresa*. As três decisões se interligam: um projeto só deve ser aceito se criar valor acima do custo de capital; a forma de financiá-lo altera o custo e o risco; e o que sobra é distribuído ou reinvestido. O *mercado de capitais* é o canal para captar recursos (ações e dívida) e para o controle societário (fusões e aquisições).

=== Como surgiu

A teoria moderna nasceu com *Modigliani e Miller* (1958), que mostraram, em mercados perfeitos, a irrelevância da estrutura de capital; seguiram-se as correções por impostos (1963), a teoria do *trade-off*, a da *hierarquia de financiamento* (_pecking order_, Myers e Majluf, 1984) e a da *agência* (Jensen e Meckling, 1976). O Brasil modernizou o mercado de capitais com a *Lei 6.404/1976*, a CVM, o *Novo Mercado* (2000) e a *Resolução CVM 160* (ofertas públicas).

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Orçamento de capital], [Seleção de projetos de investimento],
  [Estrutura de capital], [Proporção entre capital próprio e de terceiros],
  [Custo de capital (WACC)], [Retorno mínimo exigido pelos financiadores],
  [Escudo fiscal], [Economia de imposto por dedutibilidade dos juros],
  [Alavancagem financeira e operacional], [Efeito da dívida e dos custos fixos sobre o retorno e o risco],
  [Payout], [Parcela do lucro distribuída],
  [Dividendos, JCP e recompra], [Formas de devolver caixa aos acionistas],
  [IPO, follow-on e rito automático], [Oferta inicial, oferta subsequente e oferta a investidores profissionais],
  [Bookbuilding e lote suplementar (green shoe)], [Coleta de intenções de compra e opção para estabilização do preço],
  [Lock-up], [Período em que acionistas ficam proibidos de vender],
  [Fusão, incorporação, cisão e OPA], [Reorganizações e oferta pública de aquisição],
  [Prêmio de controle e sinergia], [Valor extra pago pelo controle; ganhos da combinação],
  [LBO], [Aquisição alavancada, financiada em grande parte por dívida],
  [Private equity e venture capital], [Capital para empresas fechadas maduras ou em estágio inicial],
  [Covenant], [Cláusula de proteção ao credor],
  [Project finance e SPE], [Financiamento de projeto por sociedade de propósito específico],
  [Securitização], [Transformação de recebíveis em títulos],
)

== Mecânica Detalhada

=== Orçamento de capital

A empresa gera uma lista de oportunidades, projeta *fluxos de caixa incrementais* (após impostos, incluindo capital de giro, capex e valor residual), escolhe a taxa de desconto de acordo com o *risco do projeto* (e não só da empresa), aplica os critérios (VPL, TIR, TIR modificada, índice de lucratividade, payback) e executa análises de *sensibilidade e cenários*. Opções reais (de adiar, expandir ou abandonar) agregam valor em projetos com incerteza.

=== Estrutura de capital

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Teoria], [Ideia], [Implicação]),
  [Modigliani-Miller (sem impostos)], [Em mercados perfeitos, a estrutura de capital não altera o valor], [O valor vem dos ativos, não da forma de financiar],
  [MM com impostos], [Os juros reduzem o imposto: $V_L = V_U + t D$], [Dívida cria valor via escudo fiscal],
  [Trade-off], [Pesa o escudo fiscal contra os custos de dificuldades financeiras], [Existe um nível "ótimo" de dívida],
  [Hierarquia (pecking order)], [Prefere lucros retidos, depois dívida, depois ações novas], [Emissão de ações sinaliza má notícia],
  [Agência], [Conflitos entre acionistas, credores e gestores], [Dívida disciplina gestores; excesso gera risco],
)

=== Política de dividendos e recompras

A empresa pode *distribuir* (dividendos, JCP), *recomprar ações* ou *reter* os lucros. Em termos teóricos (MM), sob mercados perfeitos, a política é irrelevante; na prática, há *impostos* (a tributação de proventos e ganhos de capital), *sinalização* (aumentos de dividendos sinalizam confiança), *clientelas* (investidores de renda preferem dividendos) e *restrições* (covenants e necessidade de caixa). No Brasil, a lei das S.A. prevê dividendo obrigatório (a parcela fixada no estatuto; se o estatuto for omisso, 50% do lucro líquido ajustado, e, quando a assembleia introduz a regra, o piso é de 25%, conforme o art. 202), e o JCP é dedutível dentro de limites.

=== Ofertas públicas e IPO

#tabela(
  columns: (auto, 1.7fr),
  header: ([Etapa], [O que acontece]),
  [1. Preparação], [Contratação do coordenador líder e assessores; adequação de governança e demonstrações],
  [2. Due diligence], [Análise jurídica, contábil e financeira; redação do prospecto],
  [3. Registro], [Pedido de registro de emissor e de oferta à CVM; listagem na B3],
  [4. Roadshow e bookbuilding], [Apresentações a investidores; coleta de intenções para definir o preço],
  [5. Precificação e alocação], [Fixação do preço e distribuição das ações],
  [6. Liquidação e estabilização], [Liquidação financeira; lote suplementar (até 15% da quantidade inicialmente ofertada, conforme a Resolução CVM 160, lida no texto consolidado da CVM) para estabilizar o preço],
  [7. Pós-oferta], [Período de silêncio, divulgação de resultados e fim do lock-up],
)

*Primária:* a empresa emite novas ações e recebe os recursos; *secundária:* acionistas vendem; *mista:* ambas. O *follow-on* é uma nova oferta da companhia já listada. Ofertas destinadas só a *investidores profissionais* podem seguir o *rito de registro automático* da Resolução CVM 160, que substituiu o antigo regime de esforços restritos (ICVM 476). Custos típicos incluem comissões dos coordenadores (uma porcentagem do volume), taxas de registro e despesas com assessores.

=== Fusões, aquisições e reorganizações

- *Fusão:* duas empresas se unem em uma nova. *Incorporação:* uma empresa absorve outra. *Cisão:* divisão de uma empresa. *Compra de controle:* aquisição de participação majoritária.
- *OPA:* oferta pública para todos os acionistas, nos casos de aquisição de controle, saída do mercado e outros previstos em lei ou estatuto.
- *Valuation de M&A:* FCD, múltiplos de empresas comparáveis e de transações, com *prêmio de controle* e *sinergias* (redução de custos, ganhos de escala e receitas adicionais).
- *LBO:* o comprador usa dívida para financiar a maior parte da aquisição, pagando-a com o caixa da própria empresa.
- *Private equity e venture capital:* gestores levantam fundos para comprar participações; o _venture capital_ foca em startups (semente, séries A, B, C...), e a saída (_exit_) se dá por IPO ou venda estratégica.

=== Dívida corporativa e estruturas financeiras

- *Debêntures:* título de dívida com escritura, agente fiduciário e covenants.
- *Covenants financeiros:* por exemplo, dívida líquida/EBITDA máxima de 3,0x e cobertura de juros mínima; o descumprimento pode levar ao vencimento antecipado.
- *Garantias:* reais (bens, recebíveis) ou fidejussórias (aval, fiança).
- *Project finance:* a SPE capta dívida paga pelos fluxos do próprio projeto, com garantias contratuais e _non-recourse_ ou _limited recourse_.
- *Securitização:* recebíveis viram CRI, CRA ou cotas de FIDC.
- *Hedge:* derivativos para proteger dívida em moeda estrangeira ou a taxas variáveis.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Sociedades por ações e dividendo mínimo], [Lei 6.404/1976],
  [JCP], [Lei 9.249/1995],
  [Ofertas públicas de distribuição], [Resolução CVM 160],
  [OPA], [Lei 6.404/1976 e resoluções da CVM],
  [Segmentos de listagem], [Regulamentos da B3],
  [Debêntures], [Lei 6.404/1976 e normas da CVM],
  [Recuperação judicial e falência], [Lei 11.101/2005],
)

== Matemática das Finanças Corporativas

=== Alavancagem financeira e ROE

Seja $"ROIC"$ o retorno sobre o capital investido (antes do custo da dívida), $k_d (1 - t)$ o custo da dívida líquido de impostos e $D / E$ a razão dívida/capital próprio. O ROE é
$ "ROE" = "ROIC" + ("ROIC" - k_d (1 - t)) times D / E $
Com ROIC de 14%, $k_d (1 - t) = "7,92"\%$ e $D / E = "0,5"$: $"ROE" = 14\% + "6,08"\% times "0,5" = "17,04"\%$. Se o ROIC cair para 6%, o ROE será de $6\% + (6\% - "7,92"\%) times "0,5" = "5,04"\%$: a alavancagem amplia retornos *e* perdas.

=== Modigliani-Miller e o escudo fiscal

Sem custos de dificuldades, $V_L = V_U + t D$. Com $V_U = 1.000$, dívida $D = 400$ e $t = 34\%$: escudo fiscal de $"0,34" times 400 = 136$ e $V_L = 1.136$; o capital próprio vale $1.136 - 400 = 736$. O custo do capital próprio alavancado é $k_e = k_(e U) + (k_(e U) - k_d)(1 - t) D / E$. Com $k_(e U) = 12\%$ e $k_d = 10\%$: $k_e = 12\% + 2\% times "0,66" times 400 / 736 = "12,72"\%$ e $"WACC" = "0,648" times "12,72"\% + "0,352" times 10\% times "0,66" = "10,56"\%$, *menor* que os 12% da empresa sem dívida: o efeito do escudo.

=== Critérios de investimento

$ "VPL" = sum_(t=0)^n F_t / (1 + k)^t #h(2em) "IL" = "VP dos fluxos futuros" / "Investimento" #h(2em) "TIRM": #h(0.5em) (("VF dos fluxos positivos" / "VP dos negativos"))^(1 / n) - 1 $
Projeto com investimento de R\$ 1.000 e fluxos de R\$ 400 por 4 anos, a 10%: $"VPL" = 400 times "3,1699" - 1.000 = "267,95"$; $"IL" = "1.267,95" / 1.000 = "1,27"$; TIR $= "21,86"\%$; payback simples $= "2,5"$ anos; payback descontado $approx "3,0"$ anos (o acumulado descontado chega a R\$ 994,7 no ano 3 e R\$ 1.267,9 no ano 4); TIRM (reinvestimento a 10%) $= "16,73"\%$, mais realista que a TIR, que supõe reinvestimento a 21,86%.

=== Projetos com vidas diferentes: valor anual equivalente

Para comparar projetos de vidas diferentes, use o *valor anual equivalente* (VAE): $"VAE" = "VPL" / a_(n, k)$ com $a_(n,k) = (1 - (1 + k)^(-n)) / k$. Projeto A (3 anos): VPL de 100; $a_(3;10\%) = "2,4869"$; VAE $= "40,21"$. Projeto B (5 anos): VPL de 140; $a_(5;10\%) = "3,7908"$; VAE $= "36,93"$. *O projeto A é melhor* por unidade de tempo, apesar do VPL menor.

=== Valor em M&A: sinergia e prêmio

O valor criado para o comprador é $"VPL"_("aquisição") = "Sinergias" - "Prêmio"$. Empresa-alvo vale R\$ 1.000 isolada; sinergias valem R\$ 150: o comprador só cria valor se pagar menos de R\$ 1.150. Se pagar R\$ 1.100 (prêmio de R\$ 100): VPL de $+50$; se pagar R\$ 1.200 (prêmio de R\$ 200): $-50$.

=== LBO: retorno do acionista

Compra por EV de R\$ 1.000 com *dívida de R\$ 600* e *capital próprio de R\$ 400*. Em 5 anos, EBITDA cresce de 150 para 200 e a saída é a 7x: EV de R\$ 1.400; dívida amortizada a R\$ 300; capital próprio na saída de R\$ 1.100. *Múltiplo do capital:* $1.100 / 400 = "2,75"$x; TIR $= "2,75"^(1 / 5) - 1 = "22,4"\%$. A TIR vem de crescimento do EBITDA, redução da dívida e expansão do múltiplo.

=== Recompra de ações

Lucro de R\$ 100 milhões e 50 milhões de ações: LPA $= "2,00"$. Recompra de 10 milhões de ações a R\$ 25 (gasto de R\$ 250 milhões): 40 milhões de ações e LPA $= "2,50"$ (se o lucro não mudar). O efeito é contábil; o valor da empresa cai pelo caixa gasto. Recompra cria valor se o preço de compra for *inferior ao valor intrínseco*.

=== Custo de uma oferta

Oferta primária de R\$ 1.000 milhões com comissão total de 4% e despesas: os recursos líquidos são de cerca de R\$ 960 milhões; um lote suplementar de 15% (R\$ 150 milhões) pode ser exercido se a demanda for forte. O *desconto de estreia* (_underpricing_) é o ganho no primeiro dia: um custo implícito para os acionistas vendedores.

== Exemplos Graduados

=== Nível 1 — Calculando um projeto

Investimento de R\$ 1.000 e fluxos de R\$ 400 por 4 anos, custo de capital de 10%: VPL de R\$ 267,95, TIR de 21,86%, índice de lucratividade de 1,27: *aceite*.

=== Nível 2 — WACC e alavancagem

Estrutura com 60% de capital próprio (17,2%) e 40% de dívida (12%, IR de 34%): WACC $= "0,6" times "17,2"\% + "0,4" times "7,92"\% = "13,49"\%$. O mesmo projeto, com retorno de 13%, é rejeitado pelo critério; a 14%, aprovado. Se a dívida crescer para 60%, o WACC cai inicialmente (escudo fiscal), mas, com o risco de dificuldades financeiras, $k_e$ e $k_d$ sobem, e há um ponto ótimo.

=== Nível 3 — Dividendos, recompra e covenants

Uma empresa gera lucro de R\$ 100, retém 50% e investe a 14% (acima do custo de capital): crescimento sustentável $= "ROE" times "retenção"$. Se não houver projetos com retorno acima do custo, distribuir é melhor. Sobre covenants: dívida líquida de R\$ 290 e EBITDA de R\$ 200 dão 1,45x (limite de 3,0x: confortável); se o EBITDA cair para R\$ 90, a razão vai a 3,2x, *violando* o covenant, o que pode antecipar o vencimento da dívida.

=== Nível 4 — IPO, LBO e M&A

*IPO:* oferta de R\$ 1 bilhão a R\$ 20 por ação (50 milhões de ações), comissão de 4% e lote suplementar de 15%; no primeiro dia, a ação sobe 20% (desconto de estreia). *LBO:* a TIR de 22,4% exige crescimento operacional; se o múltiplo de saída fosse 6x (EV de R\$ 1.200 e capital próprio de R\$ 900), o retorno cairia para $(900 / 400)^(1 / 5) - 1 = "17,6"\%$. *M&A:* uma compra a R\$ 1.200 com sinergias de R\$ 150 destrói R\$ 50 de valor do comprador, ainda que "pareça estratégica".

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, anos 1980 — LBOs], [Aquisições alavancadas como a da RJR Nabisco criaram a imagem de "predadores corporativos"], [Alavancagem exige fluxos estáveis; excesso leva à falência],
  [Mundo, 2000 — AOL e Time Warner], [Fusão sem integração gerou grandes baixas contábeis (impairment)], [Sinergias prometidas muitas vezes não se concretizam],
  [Brasil, 2000 — Novo Mercado], [Criação do segmento para melhorar a governança e atrair investidores], [Governança reduz o custo de capital],
  [Brasil, 2007 e 2020–2021 — Ondas de IPOs], [Dezenas de empresas abriram o capital; muitas caíram bem mais da metade depois], [Preço de entrada e qualidade importam],
  [Brasil, 2017 — JBS e J&F], [A colaboração premiada dos controladores e o acordo de leniência da J&F derrubaram as ações e levaram à venda de empresas do grupo], [Governança e risco regulatório afetam o valor],
  [Mundo, 2008 — Lehman], [Alavancagem de mais de 30 vezes e descasamento causaram a quebra], [Alavancagem excessiva destrói valor],
  [Brasil, 2023 — Americanas], [Fraude contábil e dívida elevada levaram à recuperação judicial], [Covenants e transparência],
  [Mundo, 2021 — SPACs], [Onda de empresas de aquisição com propósito específico, com muitos resultados fracos], [Modas de mercado exigem análise independente],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Usar Cada Alternativa

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Fonte de recursos], [Vantagem], [Custo e risco], [Quando usar]),
  [Lucros retidos], [Sem diluição; sem custo explícito], [Custo de oportunidade; limitada], [Empresas com bons projetos],
  [Dívida bancária], [Rápida; confidencial], [Juros, covenants, garantias], [Capital de giro e projetos conhecidos],
  [Debêntures], [Prazos e volumes maiores], [Custo de emissão; exposição pública], [Empresas maduras e rating decente],
  [Ações (IPO e follow-on)], [Capital permanente; sem vencimento], [Diluição; custo regulatório; exposição], [Crescimento com grandes necessidades],
  [Private equity e venture capital], [Capital e governança; empresas fechadas], [Perda de controle; saída exigida], [Empresas em expansão sem acesso a bolsa],
  [Project finance], [Isola o risco do projeto], [Estruturação complexa e custosa], [Infraestrutura e grandes projetos],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Distribuição], [Vantagem], [Desvantagem]),
  [Dividendos], [Renda previsível ao acionista], [Compromisso percebido; tributação conforme a lei],
  [JCP], [Dedutível para a empresa], [Retenção de IR na fonte; limites],
  [Recompra], [Flexível; aumenta a participação], [Pode destruir valor se feita a preço elevado],
  [Retenção], [Financia crescimento], [Só faz sentido com retorno acima do custo de capital],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Usar o WACC da empresa para projetos com risco muito diferente.
2. Ignorar capital de giro, impostos e valor residual nos fluxos.
3. Usar TIR para escolher entre projetos mutuamente exclusivos de escalas diferentes.
4. Achar que dívida é sempre melhor por ser mais barata.
5. Pagar prêmio de controle maior que as sinergias reais.
6. Recomprar ações a qualquer preço.
7. Ignorar covenants e cláusulas de vencimento antecipado.
8. Acreditar em "sinergias" sem plano e prazo.

*Casos-limite*
- *Fluxos com múltiplas TIRs:* use o VPL ou a TIRM.
- *Racionamento de capital:* use o índice de lucratividade para ranquear.
- *Opção de abandono ou expansão:* o VPL tradicional subestima o valor de projetos flexíveis.
- *Empresas fechadas:* sem preço de mercado, o custo de capital é estimado por comparáveis.
- *Estrutura de capital em empresas reguladas:* a regulação define remuneração e alavancagem.
- *Distress:* o valor do capital próprio pode ter valor de opção mesmo com patrimônio negativo.

== Exercícios

*Nível 1 — Básico*
1. Projeto de R\$ 1.000 com fluxos de R\$ 400 por 4 anos, a 10%: calcule o VPL e a decisão.
2. Qual o índice de lucratividade do projeto da questão 1?
3. O que é escudo fiscal?
4. Defina payout e dê um exemplo.
5. Diferencie oferta primária e secundária.
6. O que é um LBO?
7. O que é lock-up?
8. Qual o dividendo obrigatório da Lei das S.A. quando o estatuto é omisso, e qual o piso quando a assembleia introduz a regra?

*Nível 2 — Intermediário*
9. Calcule o WACC: capital próprio de 60% a 17,2%, dívida de 40% a 12% e IR de 34%.
10. ROIC de 14%, custo da dívida líquido de 7,92% e $D / E = "0,5"$: ROE.
11. Com $V_U = 1.000$, $D = 400$ e $t = 34\%$: valor da empresa alavancada e do capital próprio.
12. Calcule o VAE dos projetos A (VPL de 100, 3 anos) e B (VPL de 140, 5 anos) a 10%.
13. Valor da aquisição: alvo vale 1.000, sinergias de 150; preço de 1.100: VPL do comprador.
14. Recompra: lucro de 100, 50 milhões de ações, recompra de 10 milhões. Novo LPA.
15. LBO: EV de entrada de 1.000, dívida de 600, saída com EV de 1.400 e dívida de 300. Múltiplo e TIR do capital próprio.
16. Covenant de dívida líquida/EBITDA de 3,0x: dívida líquida de 290 e EBITDA de 90. Há violação?

*Nível 3 — Avançado*
17. Calcule a TIR e a TIRM do projeto da questão 1 (reinvestimento a 10%).
18. Mostre que $V_L = V_U + t D$ no caso de dívida perpétua.
19. No LBO da questão 15, qual a TIR se o múltiplo de saída for 6x?
20. Discuta o trade-off entre escudo fiscal e custo de dificuldades financeiras.
21. Por que o prêmio de controle pode destruir valor para o comprador?
22. Explique a hierarquia de financiamento (pecking order).

== Gabarito Comentado

*Nível 1*
1. $"VPL" = 400 times "3,1699" - 1.000 = "R$" "267,95"$: *aceite*.
2. $"1.267,95" / 1.000 = "1,27"$.
3. Economia de imposto pela dedução dos juros: $t times D$.
4. Parcela do lucro distribuída: lucro de R\$ 100 e dividendos de R\$ 50 dão payout de 50%.
5. *Primária:* a empresa emite e capta; *secundária:* acionistas vendem.
6. Aquisição financiada majoritariamente por dívida, paga pelo caixa da própria empresa.
7. Período em que acionistas ficam proibidos de vender após a oferta.
8. Se o estatuto é omisso, *50%* do lucro líquido ajustado (art. 202 da Lei 6.404/1976); se a assembleia introduz a regra, o piso é de *25%*; muitos estatutos fixam 25%. A lei admite não pagar no exercício em que o dividendo for incompatível com a situação financeira, com parecer do conselho fiscal.

*Nível 2*
9. $"0,6" times "17,2"\% + "0,4" times 12\% times "0,66" = "13,49"\%$.
10. $14\% + (14\% - "7,92"\%) times "0,5" = "17,04"\%$.
11. $V_L = 1.000 + 136 = 1.136$; capital próprio $= 736$.
12. VAE de A: $100 / "2,4869" = "40,21"$; VAE de B: $140 / "3,7908" = "36,93"$; *A é melhor*.
13. $150 - 100 = +50$.
14. $100 / 40 = "R$" "2,50"$ (contra R\$ 2,00).
15. Capital na saída: $1.400 - 300 = 1.100$; múltiplo $= "2,75"$x; TIR $= "2,75"^(1 / 5) - 1 = "22,4"\%$.
16. $290 / 90 = "3,2"$x: *há violação* do limite de 3,0x.

*Nível 3*
17. TIR $= "21,86"\%$; TIRM: VF dos fluxos a 10% $= 400 times ("1,331" + "1,21" + "1,1" + 1) = "1.856,4"$; $("1.856,4" / 1.000)^(1 / 4) - 1 = "16,73"\%$.
18. Dívida perpétua $D$ com juros $r D$ gera escudo anual $t r D$; descontado a $r$: $t r D / r = t D$. Assim, $V_L = V_U + t D$.
19. EV de saída $= 6 times 200 = 1.200$; capital próprio $= 900$; TIR $= (900 / 400)^(1 / 5) - 1 = "17,6"\%$.
20. O escudo fiscal reduz o custo da dívida e cria valor; mas, quanto maior a dívida, maior a probabilidade e o custo de dificuldades financeiras (perda de clientes, fornecedores, falência) e de conflitos de agência; o nível ótimo equilibra os dois.
21. Se o prêmio exceder o valor presente das sinergias realizáveis, o comprador transfere valor aos vendedores; além disso, as sinergias costumam ser superestimadas e a integração, custosa.
22. As empresas preferem financiar-se com lucros retidos (sem custo de emissão e de sinalização), depois dívida, e só por último com ações novas, porque a emissão de ações sinaliza que o preço pode estar elevado.


== Capital de Giro: Ciclos Operacional e Financeiro

=== Prazos médios e ciclo de caixa

O *capital de giro* financia a diferença de tempo entre pagar fornecedores e receber dos clientes. Três prazos medem a gestão: o *prazo médio de recebimento* $ "PMR" = "Contas a receber" / "Receita" times 360 $, o *prazo médio de estocagem* $ "PME" = "Estoques" / "CMV" times 360 $ e o *prazo médio de pagamento* $ "PMP" = "Fornecedores" / "CMV" times 360 $. O *ciclo operacional* é $"PMR" + "PME"$ e o *ciclo financeiro* (ou de caixa) é $"PMR" + "PME" - "PMP"$. Exemplo: receita de R\$ 3.600, CMV de R\$ 2.400, contas a receber de R\$ 400, estoques de R\$ 300 e fornecedores de R\$ 200 (todos em milhões). Então $"PMR" = 400/3.600 times 360 = 40$ dias, $"PME" = 300/2.400 times 360 = 45$ dias e $"PMP" = 200/2.400 times 360 = 30$ dias: ciclo operacional de *85 dias* e ciclo financeiro de *55 dias*.

=== Necessidade de capital de giro e seu custo

A *necessidade de capital de giro (NCG)* é $"Contas a receber" + "Estoques" - "Fornecedores"$, ou seja, $400 + 300 - 200 = 500$ milhões. Se esse valor for financiado a 1,5% ao mês (cerca de 19,6% ao ano), o custo anual é de cerca de $500 times "19,56"% approx "R$" "97,8"$ milhões. Cada dia de ciclo financeiro tem preço: reduzir o PMR em 10 dias libera $3.600 times 10 / 360 = "R$" 100$ milhões de caixa e economiza cerca de $100 times "19,56"% approx "R$" "19,6"$ milhões por ano em juros. Por isso empresas negociam prazos com fornecedores, antecipam recebíveis (desconto de duplicatas, cessão de cartões), giram estoques mais rápido e financiam o giro com linhas adequadas.

=== Riscos da gestão agressiva

Alongar demais o prazo de pagamento prejudica fornecedores e pode elevar o custo ou limitar o crédito futuro; estoques mínimos aumentam o risco de ruptura; e financiar necessidade permanente de capital de giro com dívida de curto prazo gera *risco de refinanciamento*. A análise deve acompanhar a *qualidade* das contas a receber (inadimplência) e a *sazonalidade*. Um crescimento rápido de vendas *consome* caixa, porque o giro cresce junto: empresas lucrativas podem quebrar por falta de caixa (*overtrading*).

== Fusões e Aquisições em Números: Diluição do LPA, Caixa versus Ações

=== A pergunta da conta

Quando uma empresa compra outra, a primeira pergunta de muitos analistas é se a operação *aumenta ou diminui o lucro por ação (LPA)* da compradora. A resposta depende de *como* a compra é paga. Considere uma compradora com lucro líquido de R\$ 500 milhões, 200 milhões de ações (LPA de R\$ 2,50) e preço de R\$ 40,00 por ação (*P/L de 16,0*). Ela compra uma empresa com lucro de R\$ 120 milhões por R\$ 1.800 milhões (*P/L de 15,0*), sem sinergias.

=== Pagando com ações

Para pagar com ações, a compradora emite 45 milhões de ações novas (R\$ 1.800 milhões ÷ R\$ 40,00). O lucro combinado é de R\$ 620 milhões, dividido por 245 milhões de ações: *LPA de R\$ 2,5306*, uma variação de *1,2%*. A operação é *acretiva* porque a compradora usa ações com P/L maior (16,0) para comprar lucros com P/L menor (15,0): ela "compra lucro mais barato do que o que vende".

=== Pagando com dívida

Se pagar à vista com dívida a 12% ao ano e alíquota de 34%, o custo líquido de juros é de R\$ 1.800 × 12% × (1 − 34%) = R\$ 142,56 milhões. O lucro combinado, após juros, é de R\$ 477,44 milhões em 200 milhões de ações: *LPA de R\$ 2,3872*, variação de *-4,5%* (diluição). O motivo é que a *taxa de lucro* do alvo (6,7% do preço pago) é menor que o *custo da dívida após impostos* (7,92%). Para a operação financiada por dívida ficar neutra, seriam necessárias *sinergias após impostos de cerca de R\$ 22,56 milhões por ano*.

=== O que o LPA não diz

A acretividade do LPA *não* mede criação de valor: pagar um *prêmio alto* por um alvo pode aumentar o LPA e ainda assim destruir valor se o retorno sobre o capital investido ficar abaixo do custo de capital; e financiar com dívida mais cara que o lucro do alvo dilui o LPA mesmo em uma boa operação. O teste correto compara o *valor presente das sinergias* com o *prêmio pago* e o *risco de integração*. Os números são ilustrativos.

== Bookbuilding em Números: Como se Forma o Preço de um IPO

=== O livro de ofertas do IPO

No *bookbuilding*, os coordenadores coletam *intenções de investimento* com *preços máximos* dos investidores e constroem uma *curva de demanda*. Em uma oferta de 800 milhões de ações, as intenções de investimento (milhões de ações, com preço máximo) e a demanda *acumulada* foram:

#tabela(
  columns: (auto, auto, auto),
  header: ([Preço máximo], [Demanda no preço], [Demanda acumulada]),
  [R\$ 22,00], [100], [100],
  [R\$ 21,00], [150], [250],
  [R\$ 20,00], [250], [500],
  [R\$ 19,00], [300], [800],
  [R\$ 18,00], [200], [1.000],
  [R\$ 17,00], [150], [1.150],
)

O *preço de corte* é o *maior preço* para o qual a demanda acumulada cobre a oferta: R\$ 19,00, com demanda acumulada de 800 milhões, ou *1,00 vez* a oferta. Todos os investidores que aceitam pagar R\$ 19,00 ou mais são atendidos ao preço único de R\$ 19,00, e a *alocação* entre eles é decisão dos coordenadores (que podem privilegiar investidores de longo prazo).

=== Desconto de estreia

Se a ação fechar a R\$ 21,28 no primeiro dia, uma alta de 12% sobre o preço da oferta, a emissora e os vendedores *deixaram de captar* cerca de R\$ 1.824 milhões em relação ao preço de fechamento do primeiro dia: o *underpricing*. Ele é interpretado como *compensação* aos investidores por assumirem o risco de uma empresa nova e informação limitada, e como *incentivo* a revelar sua demanda verdadeira, mas é um *custo real* para quem vende. Um preço de corte muito alto, em contraste, arrisca um *início de negociação abaixo do preço* e a necessidade de *estabilização* (lote suplementar). Os números são ilustrativos.

== Estrutura Ótima de Capital: o WACC Mínimo em uma Tabela

=== O trade-off

Mais dívida *reduz o WACC* no início (juros são dedutíveis e a dívida é mais barata que o capital próprio), mas *aumenta o risco* do acionista (beta alavancado) e o *custo da dívida* (o credor exige spread maior). O nível de dívida que *minimiza o WACC* é a *estrutura ótima de capital*. Parâmetros hipotéticos: taxa livre de risco de 10,5%, prêmio de risco de 6,5%, beta desalavancado de 0,9 e alíquota de 34%. O beta alavancado é $beta_u (1 + (1 - t) D/E)$ e o custo da dívida sobe com a alavancagem (12% mais um spread crescente):

#tabela(
  columns: (auto, auto, auto, auto, auto),
  header: ([D/E], [Beta alavancado], [Custo do capital próprio], [Custo da dívida], [WACC]),
  [0,00], [0,90], [16,35%], [12,00%], [16,35%],
  [0,25], [1,05], [17,32%], [12,25%], [15,47%],
  [0,50], [1,20], [18,28%], [13,00%], [15,05%],
  [0,75], [1,35], [19,25%], [14,25%], [15,03%],
  [1,00], [1,49], [20,21%], [16,00%], [15,39%],
  [1,50], [1,79], [22,14%], [21,00%], [17,17%],
)

=== Leitura

O WACC é mínimo com $D/E$ de *0,75* (15,03%), e volta a subir com mais dívida: o *benefício fiscal* é compensado pelo aumento do risco de dificuldades financeiras. Na prática, a estrutura ótima é uma *faixa*, e não um ponto, e as empresas usam *alvos* de alavancagem (dívida líquida/EBITDA) conforme o setor, a *estabilidade do fluxo de caixa* e a *flexibilidade* desejada. A teoria da *hierarquia de financiamento* (usar primeiro recursos internos, depois dívida e por último ações) oferece outra visão. Os números são ilustrativos e dependem de premissas.

== Estudo de Caso Resolvido: Dívida ou Ações para Financiar um Projeto?

*Situação.* Uma empresa com lucro líquido de R\$ 100 milhões e 50 milhões de ações (LPA de R\$ 2,00; preço de R\$ 30, P/L de 15) investirá *R\$ 600 milhões* em um projeto que gerará *EBIT adicional de R\$ 120 milhões* (NOPAT de $120 times "0,66" = "79,2"$). Opções: *emitir dívida* a 14% ao ano (custo após impostos de 9,24%) ou *emitir ações* a R\$ 30 (20 milhões de novas ações).

*Passo 1 — Dívida.* Juros líquidos: $600 times 14\% times "0,66" = "55,44"$. Lucro líquido: $100 + "79,2" - "55,44" = "123,76"$; LPA $= "123,76" / 50 = "R$" "2,475"$ (+23,8%).

*Passo 2 — Ações.* Lucro líquido: $100 + "79,2" = "179,2"$; ações: $50 + 20 = 70$; LPA $= "179,2" / 70 = "R$" "2,56"$ (+28,0%).

*Passo 3 — Interpretação.* Com P/L de 15 (rendimento de lucros de 6,7%), emitir ações *dilui menos o LPA* que a dívida a 9,24%: cada real captado em ações "consome" 6,7% de lucro por ano, contra 9,24% na dívida. Isso *não* quer dizer que o capital próprio seja mais barato: o custo do capital próprio é o *retorno exigido* pelo acionista (CAPM), normalmente maior que o da dívida, e não o inverso do P/L. E falta incluir o risco: a dívida *aumenta a alavancagem* e o risco financeiro, enquanto ações diluem a participação e o controle. Se o preço caísse para R\$ 15 (P/L de 7,5), cada real em ações consumiria 13,3% de lucro, e a dívida passaria a preservar melhor o LPA.

*Passo 4 — Outros fatores.* *Escudo fiscal* da dívida (já considerado), *covenants* (a dívida/EBITDA subiria), *sinalização* (emitir ações pode sugerir que a empresa vê o preço como alto), *flexibilidade financeira* e *estrutura de capital-alvo*. O retorno do projeto (13,2% após impostos) supera o custo da dívida (9,24%), mas essa não é a comparação que decide: pelo VPL, com fluxo perpétuo, o projeto é aceitável se o WACC *do projeto* for menor que 13,2%.

*Conclusão.* A escolha depende de *preço das ações, custo da dívida, risco e controle*; compare o *WACC* e o *LPA*, mas sem ignorar o risco.

== Resumo e Leituras Recomendadas

#checklist[
  - Aceite projetos com VPL > 0 usando a taxa de risco do projeto; use VAE para vidas diferentes e IL para racionamento de capital.
  - Dívida cria valor pelo escudo fiscal ($V_L = V_U + t D$), mas aumenta o risco; o WACC mínimo equilibra os dois.
  - ROE = ROIC + (ROIC − custo da dívida líquido) × D/E: alavancagem amplia ganhos e perdas.
  - IPO: due diligence, bookbuilding, precificação, estabilização e lock-up; M&A cria valor só se sinergias > prêmio.
  - Covenants, garantias e a estrutura de dívida determinam a segurança do credor; recompra e dividendos devolvem caixa quando não há projetos melhores.
]

*Leituras recomendadas*
- BREALEY, Richard; MYERS, Stewart; ALLEN, Franklin. _Principles of Corporate Finance_. McGraw-Hill.
- ROSS, Stephen; WESTERFIELD, Randolph; JAFFE, Jeffrey. _Administração Financeira_. McGraw-Hill.
- MODIGLIANI, Franco; MILLER, Merton. "The Cost of Capital, Corporation Finance and the Theory of Investment" (1958).
- DAMODARAN, Aswath. _Finanças Corporativas_. Bookman.
- Portais: CVM (ofertas e documentos), B3 e ANBIMA.


= Estatística e Gestão de Riscos Financeiros

#objetivos(
  [Calcular e interpretar retornos, médias, desvios, correlações, intervalos de confiança e regressões.],
  [Medir risco de mercado com volatilidade, VaR (paramétrico e histórico), Expected Shortfall e testes de estresse.],
  [Classificar os riscos financeiros e organizar a gestão de riscos com limites, mitigação e linhas de defesa.],
  [Reconhecer limites e armadilhas de modelos (caudas pesadas, viés de sobrevivência, overfitting, risco de modelo).],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Normas e episódios citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Os números dos exemplos são ilustrativos e calculados por script.
]

== Contexto e Conceitos

=== O que é e para que existe

Finanças lidam com *incerteza*; a *estatística* é a linguagem para descrevê-la e a *gestão de riscos* é a disciplina que decide quais incertezas assumir, quais mitigar e quais evitar. Sem estatística, não há como medir retorno esperado, volatilidade, correlação ou probabilidade de perdas; sem gestão de riscos, até boas estratégias quebram em um dia ruim. Bancos, gestoras, seguradoras e empresas têm áreas de risco, e a regulação (Basileia, CVM, Susep) exige processos formais.

=== Como surgiu

A estatística financeira moderna nasce com *Bachelier* (1900, passeio aleatório de preços), *Markowitz* (1952, média-variância) e *Sharpe* (1964). O *Value at Risk (VaR)* tornou-se padrão com o *RiskMetrics* do banco J.P. Morgan (1994) e foi incorporado a Basileia (1996). As crises de 1998 (LTCM), 2008 e outras expuseram os limites desses modelos e levaram a *testes de estresse*, *Expected Shortfall* (Basileia III) e à ênfase em governança e cultura de risco.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Retorno simples e logarítmico], [$P_1 / P_0 - 1$ e $ln(P_1 / P_0)$],
  [Média, variância e desvio-padrão], [Centro e dispersão dos retornos],
  [Volatilidade], [Desvio-padrão anualizado dos retornos],
  [Covariância e correlação], [Medidas de movimento conjunto],
  [Distribuição normal], [Curva simétrica em sino; regra 68-95-99,7],
  [Assimetria e curtose], [Falta de simetria; peso das caudas],
  [Intervalo de confiança], [Faixa calculada por um método que, em amostras repetidas, contém o parâmetro verdadeiro na proporção indicada (por exemplo, 95% das vezes)],
  [Teste de hipótese e estatística t], [Avalia se um efeito difere de zero além do acaso],
  [Regressão, beta e R²], [Relação linear; sensibilidade; proporção explicada],
  [VaR], [Perda máxima em um horizonte, com certo nível de confiança],
  [Expected Shortfall (CVaR)], [Perda média nos casos piores que o VaR],
  [Teste de estresse e cenário], [Perda sob choques extremos definidos],
  [Backtesting], [Comparação das previsões do modelo com resultados reais],
  [Risco de mercado, crédito, liquidez, operacional], [Perdas por preços, inadimplência, falta de liquidez e falhas internas],
  [Risco de modelo], [Perdas por premissas ou erros de modelagem],
  [Risco sistêmico], [Contágio entre instituições e mercados],
  [Três linhas de defesa], [Modelo de governança de risco],
)

== Mecânica Detalhada

=== Estatística descritiva e inferência

- *Retornos:* use retornos (e não preços) para análise; os logarítmicos somam ao longo do tempo.
- *Média e desvio:* $overline(r) = (1 / n) sum r_i$ e $s = sqrt(sum (r_i - overline(r))^2 / (n - 1))$.
- *Anualização:* $sigma_("anual") = sigma_("diária") times sqrt(252)$ (e $mu_("anual") approx 252 mu_("diário")$ em retornos logarítmicos).
- *Distribuição normal:* 68% dos valores dentro de $plus.minus 1 sigma$, 95% em $plus.minus "1,96" sigma$, 99,7% em $plus.minus 3 sigma$; retornos reais têm *caudas pesadas* (curtose maior que 3).
- *Intervalo de confiança da média:* $overline(r) plus.minus "1,96" times s / sqrt(n)$ para 95%.
- *Teste t:* $t = overline(r) / (s / sqrt(n))$; $|t| > 2$ aproximadamente indica significância a 5%.
- *Regressão:* $R_a = alpha + beta R_m + epsilon$; $beta = "Cov"(R_a, R_m) / "Var"(R_m)$; $R^2$ é a proporção da variância explicada.

=== Os métodos de VaR

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Método], [Como funciona], [Limites]),
  [Paramétrico (variância-covariância)], [Supõe normalidade; $"VaR" = z sigma V$], [Subestima caudas; instrumentos não lineares],
  [Histórico], [Usa a distribuição dos retornos passados], [Depende da janela; não prevê eventos novos],
  [Monte Carlo], [Simula milhares de cenários com um modelo], [Depende das premissas e do poder computacional],
)

O VaR é definido por *horizonte* (1 dia, 10 dias), *nível de confiança* (95%, 99%) e *distribuição*. Basileia III usa o *Expected Shortfall* em seu modelo interno de risco de mercado, por captar melhor as caudas.

=== Testes de estresse e backtesting

Os *testes de estresse* aplicam choques severos e plausíveis (queda de 30% da bolsa, alta de 5 pontos nos juros, dólar +40%) ou reproduzem *cenários históricos* (2008, 2020). O *backtesting* conta as *exceções* (dias em que a perda superou o VaR): com VaR de 99% e 250 dias, espera-se cerca de 2,5 exceções; muito mais do que isso indica subestimação.

=== Taxonomia dos riscos

#tabela(
  columns: (auto, 1.7fr),
  header: ([Risco], [Descrição e controles]),
  [Mercado], [Variação de preços de ações, juros, câmbio e commodities; limites de exposição e VaR],
  [Crédito e contraparte], [Inadimplência e piora de qualidade; análise de crédito, garantias, limites por contraparte],
  [Liquidez], [Incapacidade de vender sem perda ou de honrar saídas de caixa; testes de resgate e reservas],
  [Operacional], [Falhas de processos, pessoas, sistemas e fraude; controles internos, segregação de funções e continuidade],
  [Legal e de conformidade], [Descumprimento de normas e contratos; compliance e jurídico],
  [Modelo], [Premissas inadequadas ou erros de implementação; validação independente],
  [Reputacional e estratégico], [Danos à imagem e decisões erradas de negócio],
  [Sistêmico], [Contágio entre instituições; supervisão macroprudencial],
  [Climático e cibernético], [Riscos físicos e de transição; ataques e falhas tecnológicas],
)

=== Governança de risco: as três linhas

A *1ª linha* (áreas de negócio) é dona do risco e dos controles do dia a dia; a *2ª linha* (risco, compliance e controles internos) define políticas, mede e monitora de forma independente; a *3ª linha* (auditoria interna) avalia de forma independente a eficácia da gestão. O *conselho* e os *comitês de risco* aprovam o *apetite de risco*, os *limites* e as políticas. Instituições de grande porte têm *CRO (Chief Risk Officer)* independente.

=== Processo de gestão

1. *Identificar* riscos e suas fontes.
2. *Mensurar* (VaR, estresse, exposições, sensibilidades).
3. *Estabelecer apetite e limites* (por mesa, ativo, emissor, setor).
4. *Monitorar e reportar* diariamente à alta administração.
5. *Mitigar:* diversificação, hedge, garantias, seguros, reservas de liquidez.
6. *Revisar* modelos e cenários e aprender com eventos.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou fonte (a conferir)]),
  [Gerenciamento de riscos em instituições financeiras], [Resoluções do CMN e do Banco Central (estrutura de gerenciamento contínuo de riscos)],
  [Capital e Basileia], [Normas do CMN e do BCB alinhadas a Basileia III],
  [Gestão de riscos em fundos], [Resolução CVM 175 e anexos; códigos da ANBIMA],
  [Controles internos e compliance], [Normas do CMN, BCB e CVM],
  [Risco de mercado (internacional)], [Documentos do Comitê de Basileia (FRTB)],
)

== Matemática: Estatística e Risco

=== Retornos simples e logarítmicos

Para um ativo de R\$ 100 que sobe a R\$ 110 e depois cai 10% a R\$ 99: simples $+10\%$ e $-10\%$, acumulado $"1,10" times "0,90" - 1 = -"1,00"\%$; logarítmicos $ln("1,10") = "9,53"\%$ e $ln("0,90") = -"10,54"\%$, soma $-"1,01"\%$ ($= ln("0,99")$). Os retornos logarítmicos *somam*; os simples, não.

=== Um exemplo numérico completo

Vinte retornos diários (em %): $-"2,1"$; $"0,5"$; $"1,2"$; $-"0,8"$; $"0,3"$; $-"3,5"$; $"1,8"$; $"0,9"$; $-"1,1"$; $"2,2"$; $-"0,4"$; $"0,7"$; $-"1,6"$; $"1,1"$; $"0,2"$; $-"2,8"$; $"1,4"$; $"0,6"$; $-"0,3"$; $"1,0"$. Média $= -"0,035"\%$ e desvio-padrão $= "1,54"\%$. *VaR histórico a 90% (2º pior)*: a perda de $"2,8"\%$; *a 95% (pior)*: $"3,5"\%$. *VaR paramétrico a 95%*: $-"0,035"\% - "1,645" times "1,54"\% = -"2,56"\%$. *Expected Shortfall a 10%*: média das duas piores perdas: $("3,5" + "2,8") / 2 = "3,15"\%$. O VaR histórico a 95% (3,5%) supera o paramétrico (2,56%): a distribuição tem *cauda mais pesada* que a normal.

=== Intervalo de confiança e teste

Média mensal de 1,0%, desvio de 6% e $n = 36$ meses: erro-padrão $= 6 / sqrt(36) = "1,0"\%$; intervalo de 95% $= "1,0" plus.minus "1,96" = [-"0,96"\%, "2,96"\%]$; $t = "1,0" / "1,0" = "1,0"$: *não se rejeita* que a média seja zero. Muitos "bons retornos" em amostras curtas são consistentes com o acaso.

=== Risco de carteira com várias posições

$ sigma_p^2 = sum_i sum_j w_i w_j sigma_i sigma_j rho_(i j) $
Três ativos com pesos $"0,5"$, $"0,3"$ e $"0,2"$, volatilidades de 20%, 15% e 10% e correlações $rho_(12) = "0,5"$, $rho_(13) = "0,2"$ e $rho_(23) = "0,3"$: $sigma_p = "13,5"\%$, menor que a média ponderada das volatilidades ($"0,5" times 20 + "0,3" times 15 + "0,2" times 10 = "16,5"\%$): o efeito da diversificação.

=== VaR paramétrico e escala de tempo

$ "VaR"_(alpha, h) = z_alpha times sigma_("diária") times sqrt(h) times V $
com $z_(95\%) = "1,645"$ e $z_(99\%) = "2,326"$. Para carteira de R\$ 1.000.000 com volatilidade anual de 15% (diária $"0,945"\%$): VaR de 95% em 1 dia $= 15.544$; de 99% $= 21.979$; de 95% em 10 dias $= 49.154$. A raiz do tempo vale para retornos independentes; em crises, a dependência serial e a baixa liquidez tornam o risco maior.

=== Beta e correlação

Retornos do mercado $(2, -1, 3, 0, 1)\%$ e do ativo $(3, -2, 5, 0, 2)\%$: médias de $"1,0"$ e $"1,6"$; $sum (r_m - overline(r)_m)(r_a - overline(r)_a) = 17$ e $sum (r_m - overline(r)_m)^2 = 10$; $beta = 17 / 10 = "1,70"$; correlação $= 17 / sqrt(10 times "29,2") = "0,995"$.

=== Risco de ruína e tamanho de posição

Se uma estratégia arrisca 1% do capital por operação, uma sequência de 10 perdas seguidas reduz o capital em $1 - "0,99"^(10) = "9,6"\%$; se arrisca 10% por operação, a sequência o reduz em $1 - "0,90"^(10) = 65\%$. O tamanho da posição determina a sobrevivência.

== Exemplos Graduados

=== Nível 1 — Média, desvio e VaR simples

Retornos mensais de uma carteira com média de 1,0% e desvio de 4%: em 95% dos meses, o retorno deve ficar entre $"1,0" plus.minus "1,96" times 4 = [-"6,84"\%, "8,84"\%]$ (supondo normalidade). O VaR mensal de 95% (parte esquerda unilateral): $"1,0" - "1,645" times 4 = -"5,58"\%$; em R\$ 500.000, cerca de R\$ 27.900 de perda em 5% dos meses.

=== Nível 2 — VaR de uma carteira

Carteira de R\$ 1.000.000, volatilidade anual de 15%: VaR de 95% em 1 dia de R\$ 15.544; em 10 dias, R\$ 49.154. Com hedge parcial que reduz a volatilidade para 9%: VaR de 1 dia cai para R\$ 9.326 (queda de 40%). O VaR de 99% é 41% maior que o de 95% em qualquer caso ($"2,326" / "1,645" = "1,41"$).

=== Nível 3 — Estresse e backtesting

Um banco com VaR de 99% em 1 dia de R\$ 20 milhões vê 9 exceções em 250 dias (esperadas: 2,5). Isso indica *subestimação* do risco e leva à revisão do modelo (e, em Basileia, ao aumento do capital por multiplicador de "zona"). Um teste de estresse de queda de 30% na bolsa e alta de 4 pontos nos juros, aplicado a uma carteira de ações e prefixados, estima perdas de R\$ 120 milhões, muito acima do VaR: o estresse captura *o que o VaR não vê*.

=== Nível 4 — Regressão e qualidade de evidência

Um gestor mostra que seu fundo teve alfa de 3% ao ano com $t = "1,2"$ em 5 anos de dados: *não é estatisticamente significativo*. Outro apresenta um backtest de estratégia com 40 parâmetros ajustados em 8 anos de dados: provável *overfitting*. A conclusão científica exige amostras longas, validação fora da amostra e ajuste para múltiplos testes.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [1987 — Segunda-feira Negra], [Queda de mais de 20% do Dow Jones em um dia, impulsionada por estratégias automáticas de proteção de portfólio], [Eventos de "25 sigma" sinalizam que a normal subestima caudas],
  [1998 — LTCM], [Fundo com modelos sofisticados e alavancagem enorme quebrou após a crise da Rússia], [Correlações mudam em crises; risco de modelo e liquidez],
  [2008 — Crise financeira], [VaRs de bancos subestimaram perdas em derivativos de crédito; houve fuga de liquidez], [Estresse, liquidez e risco sistêmico],
  [2012 — "London Whale" (JPMorgan)], [Perdas de cerca de US\$ 6 bilhões em posições de crédito derivativo; mudanças no modelo de VaR mascararam o risco], [Governança e validação de modelos],
  [Brasil, 2008 — Sadia e Aracruz], [Perdas bilionárias com derivativos cambiais], [Hedge mal calibrado e falta de controles],
  [Brasil, 2020], [Em março, fortes quedas e circuit breakers; alguns fundos de renda fixa tiveram perdas e resgates], [Liquidez de mercado desaparece rapidamente],
  [2021 — Archegos], [Fundo alavancado com derivativos _total return swap_ levou bancos a perdas de bilhões], [Concentração de risco de contraparte e transparência],
  [2023 — SVB], [Descasamento de duration e concentração de depositantes], [Risco de taxa de juros na carteira bancária],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Usar Cada Medida

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Medida], [Vantagem], [Limite], [Uso típico]),
  [Desvio-padrão], [Simples; padrão em carteira], [Simétrico; ignora caudas], [Comparar risco entre ativos],
  [VaR], [Resume em um número em reais], [Não diz o tamanho da perda além do VaR], [Limites diários e relatórios],
  [Expected Shortfall], [Captura caudas], [Mais difícil de estimar e testar], [Capital regulatório e gestão],
  [Drawdown máximo], [Intuitivo; mede perda de pico a vale], [Depende do período], [Comunicação a investidores],
  [Teste de estresse], [Prevê choques severos], [Subjetivo na escolha dos cenários], [Planejamento de capital e liquidez],
  [Beta], [Sensibilidade ao mercado], [Instável no tempo], [Hedge e atribuição],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Estratégia de mitigação], [Como], [Custo], [Quando]),
  [Diversificação], [Combinar ativos de baixa correlação], [Baixo], [Sempre],
  [Hedge com derivativos], [Futuros, opções ou swaps], [Prêmio, margem, base], [Exposições específicas],
  [Limites e stop], [Restringir exposição e perdas], [Pode realizar perdas], [Gestão ativa],
  [Garantias e colaterais], [Reduzir LGD], [Custo de estrutura], [Crédito],
  [Seguro e resseguro], [Transferir risco], [Prêmio], [Eventos raros e severos],
  [Reserva de liquidez], [Manter ativos líquidos], [Retorno menor], [Fundos e bancos],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Confiar cegamente em um número (VaR, rating) sem entender suas premissas.
2. Calibrar modelos apenas em períodos calmos.
3. Supor retornos normais para eventos extremos.
4. Ignorar o risco de liquidez e operacional.
5. Tirar conclusões de amostras pequenas (média, beta, correlação).
6. Viés de sobrevivência: analisar só os fundos que sobreviveram.
7. Overfitting e _data snooping_: testar muitas estratégias nos mesmos dados.
8. Confundir correlação com causalidade.

*Casos-limite*
- *Retornos não independentes:* a regra da raiz do tempo falha com autocorrelação.
- *Instrumentos não lineares:* opções exigem simulação ou gregas, não VaR paramétrico simples.
- *Correlações em crises:* tendem a 1; a diversificação some quando mais se precisa.
- *Janelas curtas ou longas:* um VaR histórico de 1 ano pode excluir a crise; um de 10 anos pode ser pouco reativo.
- *Dados faltantes ou preços ilíquidos:* subestimam a volatilidade.
- *Risco de modelo:* diferentes modelos dão VaRs diferentes para a mesma carteira.

== Exercícios

*Nível 1 — Básico*
1. Calcule os retornos simples e logarítmicos de um ativo que sobe de R\$ 100 para R\$ 110.
2. Anualize uma volatilidade diária de 1%.
3. Qual o VaR de 95% em 1 dia para R\$ 1.000.000 e volatilidade diária de 0,945%?
4. O que é expected shortfall?
5. Cite quatro tipos de risco financeiro.
6. O que são as três linhas de defesa?
7. O que é backtesting?
8. Diferencie correlação e causalidade.

*Nível 2 — Intermediário*
9. Calcule a média e o desvio de retornos de (2, −1, 3, 0, 1)%.
10. Calcule o beta e a correlação de um ativo com retornos (3, −2, 5, 0, 2)% contra o mercado (2, −1, 3, 0, 1)%.
11. Intervalo de 95% para uma média de 1,0% com desvio de 6% e $n = 36$.
12. VaR de 99% em 1 dia e de 95% em 10 dias para R\$ 1.000.000 e volatilidade anual de 15%.
13. Volatilidade de uma carteira de três ativos: pesos 0,5; 0,3; 0,2; volatilidades 20%, 15%, 10%; correlações 0,5; 0,2; 0,3.
14. VaR 99% de R\$ 20 milhões e 9 exceções em 250 dias: avalie.
15. Sequência de 10 perdas de 1% e de 10% por operação: perda acumulada.
16. Qual a proporção de dados dentro de 2 desvios na normal?

*Nível 3 — Avançado*
17. Mostre que retornos logarítmicos somam.
18. Calcule o VaR histórico a 90% e a 95% e o ES para os 20 retornos do capítulo.
19. Explique por que o VaR paramétrico pode subestimar o risco de uma carteira com opções.
20. Um gestor mostra alfa de 3% ao ano com $t = "1,2"$. Interprete.
21. Discuta como a correlação em crises afeta a diversificação.
22. Defina apetite de risco e dê exemplos de limites.

== Gabarito Comentado

*Nível 1*
1. Simples: $+10\%$; logarítmico: $ln("1,10") = "9,53"\%$.
2. $1\% times sqrt(252) = "15,87"\%$ ao ano.
3. $"1,645" times "0,945"\% times 1.000.000 = "R$" 15.544$.
4. Perda média nos casos em que a perda excede o VaR.
5. Mercado, crédito, liquidez e operacional (também legal, de modelo, sistêmico).
6. 1ª: áreas de negócio; 2ª: risco e compliance; 3ª: auditoria interna.
7. Comparar as previsões do modelo (exceções ao VaR) com os resultados efetivos.
8. Correlação mede movimento conjunto; causalidade exige que uma variável provoque a outra, o que a correlação não prova.

*Nível 2*
9. Média $= "1,0"\%$; desvio amostral $= sqrt(10 / 4) = "1,58"\%$.
10. $beta = 17 / 10 = "1,70"$; correlação $= "0,995"$.
11. $"1,0" plus.minus "1,96" times "1,0" = [-"0,96"\%, "2,96"\%]$.
12. 99% em 1 dia: R\$ 21.979; 95% em 10 dias: R\$ 49.154.
13. $sigma_p approx "13,5"\%$.
14. 9 exceções contra 2,5 esperadas indicam *subestimação*; o modelo deve ser revisto.
15. 1%: $1 - "0,99"^(10) = "9,6"\%$; 10%: $1 - "0,90"^(10) = 65\%$.
16. Cerca de 95%.

*Nível 3*
17. $ln(P_2 / P_0) = ln((P_2 / P_1)(P_1 / P_0)) = ln(P_2 / P_1) + ln(P_1 / P_0)$.
18. VaR histórico 90%: 2,8%; 95%: 3,5%; ES (10%) $= "3,15"\%$.
19. Opções têm payoff não linear; o VaR paramétrico usa uma aproximação linear (delta), que ignora gama e vega; é preciso simulação ou reavaliação completa.
20. Com $t = "1,2"$ (abaixo de 2), o alfa *não é estatisticamente significativo*; pode ser sorte.
21. Em crises, a correlação entre ativos de risco sobe e a diversificação diminui, de modo que as perdas conjuntas são maiores do que as estimadas em tempos normais.
22. Apetite de risco é o nível e o tipo de risco que a instituição aceita para atingir seus objetivos; exemplos de limites: VaR máximo, exposição por emissor ou setor, dívida líquida/EBITDA máxima, perda máxima por mesa.


== Cauda, Expected Shortfall e Custo de Ignorar a Assimetria

=== Por que o VaR não basta

O VaR diz *até quanto* se perde com certa confiança, mas nada sobre *quanto se perde quando se perde mais que isso*. Duas carteiras com o mesmo VaR de 99% podem ter perdas de cauda muito diferentes. O *Expected Shortfall* (ES, ou CVaR) é a perda média condicionada a ultrapassar o VaR; além de informativo, é *subaditivo* (coerente), propriedade que o VaR não garante. O Comitê de Basileia migrou o capital de risco de mercado do VaR para o ES na revisão conhecida como FRTB.

=== ES e VaR sob normalidade

Para retornos normais com média zero e desvio $sigma$, $ "VaR"_alpha = z_alpha dot sigma dot V $ e $ "ES"_alpha = sigma dot phi(z_alpha) / (1 - alpha) dot V $, em que $phi$ é a densidade normal padrão. Para uma carteira de R\$ 1.000.000 com desvio diário de 2%: a 95%, $z = "1,645"$, VaR de *R\$ 32.897* e ES de *R\$ 41.254*; a 99%, $z = "2,326"$, VaR de *R\$ 46.527* e ES de *R\$ 53.304*. Pela regra da raiz do tempo, o VaR 99% de 10 dias é $46.527 times sqrt(10) approx$ R\$ 147.131 e o ES de 10 dias R\$ 168.563 (a escala por $sqrt(T)$ supõe retornos independentes e identicamente distribuídos, hipótese frágil em crises).

=== Caudas gordas: a correção de Cornish-Fisher

Retornos reais têm assimetria e curtose em excesso. A expansão de Cornish-Fisher ajusta o quantil: $ z_"CF" = z + (z^2 - 1) S / 6 + (z^3 - 3 z) K / 24 - (2 z^3 - 5 z) S^2 / 36 $, com $S$ a assimetria *da perda* e $K$ a curtose em excesso. Com $S = "0,8"$ e $K = 3$ a 99%, $z_"CF" = "3,375"$, contra 2,326 da normal: o VaR sobe de R\$ 46.527 para *R\$ 67.502* (+45%). Ignorar caudas gordas, portanto, subestima o risco justamente onde ele mais importa. A fórmula é uma aproximação válida para assimetria e curtose moderadas; para caudas muito pesadas, usam-se distribuições como a t de Student, simulação histórica ou teoria de valores extremos.

=== Custos como risco certo: o arrasto das taxas

Entre os riscos controláveis, o custo é o único certo. Um aporte de R\$ 100.000 com retorno bruto de 8% ao ano por 20 anos chega a R\$ 466.096. Com taxa total de 0,5% ao ano, o retorno líquido de 7,5% leva a *R\$ 424.785*; com 2% ao ano, o líquido de 6% leva a *R\$ 320.714*: a diferença de 1,5 ponto percentual de taxa consome cerca de *R\$ 104 mil* (24,5% do valor final do cenário de 0,5%), muito além do que a linearidade intuitiva sugere, pelo efeito composto. A comparação vale também em fundos de gestão ativa: o gestor precisa superar o benchmark pelo custo total (taxa de administração, performance e custos de transação) apenas para empatar.

== Exercícios Complementares: Cauda e Custos

1. Uma carteira de R\$ 2.000.000 tem desvio diário de 1,5%. Calcule o VaR de 95% de 1 dia e o Expected Shortfall de 95%, supondo normalidade. *Resposta:* VaR $= "1,645" times "1,5"% times 2.000.000 approx "R$" 49.346$; ES $approx "R$" 61.881$ (o ES é maior, porque mede a perda média além do VaR).
2. Um investidor aplica R\$ 50.000 por 15 anos com retorno bruto de 9% ao ano. Compare o valor final com taxa total de 1,0% e de 0,3% ao ano. *Resposta:* $50.000 times "1,08"^15 approx "R$" 158.608$ contra $50.000 times "1,087"^15 approx "R$" 174.748$: diferença de cerca de *R\$ 16.140* a favor da taxa menor.

== Volatilidade que Muda: EWMA e Backtesting do VaR

=== Volatilidade com memória curta (EWMA)

A volatilidade não é constante: períodos calmos e turbulentos se agrupam. O modelo de *média móvel com decaimento exponencial (EWMA)*, popularizado pelo RiskMetrics, atualiza a variância assim: $ sigma_t^2 = lambda sigma_(t-1)^2 + (1 - lambda) r_(t-1)^2 $, com $lambda$ em geral de 0,94 para dados diários. Com volatilidade diária de 1,0% e um retorno de −3% no dia anterior, a nova variância é $"0,94" times "0,01"^2 + "0,06" times "0,03"^2 = "0,000148"$, ou volatilidade de *1,22%*: um choque eleva a estimativa. Se os dias seguintes forem calmos (retornos próximos de zero), a estimativa *decai*: 1,18%, 1,14% e 1,11% nos três dias seguintes. Isso mostra por que o VaR calculado com volatilidade recente se ajusta mais rápido a crises que o calculado com média de longo prazo, embora também reaja a ruído.

=== Backtesting: o modelo de risco funciona?

O *backtesting* compara as perdas efetivas com o VaR previsto: um VaR de 99% deve ser *excedido* em cerca de 1% dos dias, isto é, 2,5 vezes em 250 dias. Se a contagem de exceções for muito diferente, o modelo está errado. O *teste de Kupiec* (proporção de falhas) usa a razão de verossimilhança, que, sob a hipótese de modelo correto, segue aproximadamente uma $chi^2$ com 1 grau de liberdade (valor crítico de 3,84 a 5%). Com 250 observações e VaR de 99%: com 2 exceções, a estatística é de *0,11*; com 4, *0,77*; com 7, *5,5* (rejeita); com 10, *13,0* (rejeita fortemente). A probabilidade de 5 ou mais exceções em 250 dias, com um modelo correto, é de cerca de *10,8%*, e a de 10 ou mais, de apenas *0,025%*.

=== As zonas do Comitê de Basileia

O Comitê de Basileia classifica os modelos de VaR de 99% em *zonas* conforme as exceções nos últimos 250 dias: *verde* (até 4 exceções), *amarela* (5 a 9, com possível ajuste do capital) e *vermelha* (10 ou mais, o modelo é rejeitado, em geral). A zona amarela é uma advertência. A literatura aponta também que o teste de contagem tem pouco poder para detectar modelos ruins com poucas observações, de modo que o backtesting deve ser acompanhado de testes de *agrupamento* das exceções (exceções seguidas indicam falha em captar a dinâmica da volatilidade) e de *testes de estresse*.

== Risco de Liquidez: o Índice de Cobertura de Liquidez (LCR) em Números

=== A ideia

Um banco pode ser *solvente* (ativos maiores que passivos) e mesmo assim quebrar por *falta de liquidez* se os depositantes e credores retirarem recursos mais rápido do que ele consegue vender ativos. O *índice de cobertura de liquidez (LCR)* exige que o banco mantenha *ativos líquidos de alta qualidade (HQLA)* suficientes para cobrir as *saídas líquidas de caixa em 30 dias* de um cenário de estresse: $ "LCR" = "HQLA" / ("Saídas" - "Entradas") >= 100% $. As saídas são calculadas aplicando *taxas de fuga* a cada tipo de fonte de recursos (depósitos mais estáveis fogem menos), e as entradas têm um teto de 75% das saídas.

=== Exemplo

Considere um banco (R\$ milhões) com HQLA de R\$ 180 e as seguintes fontes de recursos e taxas de fuga (hipotéticas):

#tabela(
  columns: (1.6fr, auto, auto, auto),
  header: ([Fonte], [Saldo], [Taxa de fuga], [Saída em 30 dias]),
  [Varejo estável], [R\$ 400], [5%], [R\$ 20,0],
  [Varejo menos estável], [R\$ 200], [10%], [R\$ 20,0],
  [Atacado operacional], [R\$ 300], [25%], [R\$ 75,0],
  [Atacado não operacional], [R\$ 250], [40%], [R\$ 100,0],
)

As saídas totais são de R\$ 215,0 milhões. As entradas esperadas de R\$ 60 milhões respeitam o teto de 75% das saídas (R\$ 161,2 milhões). As *saídas líquidas* são de 215,0 − 60 = R\$ 155,0 milhões, e o $"LCR" = 180 / "155,0" =$ *116%*, acima do mínimo de 100%. Se os HQLA perderem 10% do valor (por exemplo, porque os títulos públicos caíram), o LCR cai a 105%, *ainda acima* do mínimo, mas com a folga reduzida de 16 para 5 pontos percentuais (e uma queda adicional de 5% nos HQLA já o levaria abaixo de 100%): o índice é sensível ao *valor de mercado* dos ativos líquidos e ao *comportamento* dos depositantes.

=== Limites e complementos

O LCR cobre 30 dias; o *NSFR (índice de financiamento estável líquido)* compara o *financiamento estável disponível* com o *necessário* em horizonte de um ano, para limitar o descasamento estrutural de prazos. Em crises recentes (como a dos bancos regionais americanos em 2023), a velocidade das retiradas por meios digitais superou as hipóteses dos modelos, o que levou a rever as *taxas de fuga* e o monitoramento em tempo real. A regulamentação brasileira de liquidez deve ser conferida nas normas vigentes do CMN e do Banco Central. Os números do exemplo são ilustrativos.

== Diversificação e seus Limites: Quando a Correlação Sobe na Crise

=== A conta da diversificação

Uma carteira de $n$ ativos igualmente ponderados, todos com volatilidade $sigma$ e correlação média $rho$ entre si, tem volatilidade $ sigma_p = sigma sqrt(1/n + (1 - 1/n) rho) $. Com $sigma$ = 20%, a tabela mostra como a volatilidade cai com o número de ativos, para correlações de 0,3, 0,6 e 0,9:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Ativos], [$rho$ = 0,3], [$rho$ = 0,6], [$rho$ = 0,9]),
  [1], [20,0%], [20,0%], [20,0%],
  [2], [16,1%], [17,9%], [19,5%],
  [5], [13,3%], [16,5%], [19,2%],
  [10], [12,2%], [16,0%], [19,1%],
  [30], [11,4%], [15,7%], [19,0%],
  [100], [11,1%], [15,5%], [19,0%],
)

=== O limite: o risco sistemático

Com muitos ativos, a volatilidade converge para $sigma sqrt(rho)$: 11,0% com $rho$ de 0,3, 15,5% com 0,6 e 19,0% com 0,9. O *risco específico* some com a diversificação, mas o *risco sistemático* (o que vem da correlação) *não*. Em crises, as correlações *sobem* (todos vendem tudo ao mesmo tempo): uma carteira de 30 ativos com $rho$ de 0,3 tem volatilidade de 11,4%, e se a correlação passar a 0,9 a volatilidade vai a 19,0%, *67% a mais* sem que nenhum ativo tenha mudado de volatilidade. Por isso a diversificação *por número de ativos* não protege de crises; protegem mais *classes de ativos com fontes de risco diferentes* (renda fixa de qualidade, caixa, ouro) e testes de estresse com *correlações elevadas*. Os números são ilustrativos.

== Quantos Anos para Confiar em um Retorno? A Estatística do Índice de Sharpe

=== A regra do $sqrt(T)$

O índice de Sharpe anualizado estimado com $T$ anos de dados tem erro padrão de aproximadamente $1/sqrt(T)$, de modo que a estatística $t$ do Sharpe é $ t approx "SR" times sqrt(T) $. Para ter $t = 2$ (cerca de 95% de confiança de que o Sharpe verdadeiro é positivo), é preciso $ T = (2 / "SR")^2 $ anos. A tabela mostra o prazo necessário para distintos índices de Sharpe verdadeiros:

#tabela(
  columns: (auto, auto, auto),
  header: ([Sharpe verdadeiro], [Anos para $t = 2$], [Meses]),
  [0,3], [44,4], [533],
  [0,5], [16,0], [192],
  [0,8], [6,2], [75],
  [1,0], [4,0], [48],
  [1,5], [1,8], [21],
)

=== O que isso significa

Um gestor com *Sharpe verdadeiro de 0,5* (um valor respeitável) precisa de *16 anos* de resultados para que sua habilidade se distinga de sorte com 95% de confiança; com *Sharpe de 0,3*, seriam 44 anos. Por isso, *rankings de fundos por 1 a 3 anos* dizem muito pouco sobre habilidade: a maior parte da diferença entre gestores em janelas curtas é *sorte*. Para o investidor, a lição é *julgar o processo* (estratégia, custos, risco) mais que o *resultado recente*, e desconfiar de *históricos curtos* com retorno muito alto. Os números são resultado da fórmula e ilustrativos.

== Estudo de Caso Resolvido: VaR e Estresse de uma Carteira

*Situação.* Carteira de *R\$ 2.000.000*: 60% em ações (volatilidade anual de 22%) e 40% em prefixados (volatilidade anual de 6%, duration de 4 anos), correlação de 0,1.

*Passo 1 — Volatilidade da carteira.* $sigma_p = sqrt(("0,6" times 22)^2 + ("0,4" times 6)^2 + 2 times "0,6" times "0,4" times "0,1" times 22 times 6) = sqrt("174,24" + "5,76" + "6,34") = "13,65"\%$ ao ano.

*Passo 2 — VaR paramétrico.* Volatilidade diária $= "13,65"\% / sqrt(252) = "0,86"\%$; *VaR de 95% em 1 dia* $= "1,645" times "0,86"\% times 2.000.000 = "R$" 28.291$. *VaR de 99% em 1 dia:* $"2,326" times "0,86"\% times 2.000.000 = "R$" 40.000$ (aprox.).

*Passo 3 — Estresse.* Cenário: ações −30% e juros +3 pontos (os prefixados caem cerca de $4 times 3\% = 12\%$). Perda: $2.000.000 times ("0,60" times 30\% + "0,40" times 12\%) = 2.000.000 times "22,8"\% = "R$" 456.000$ (ordem de grandeza; a simplificação supõe correlação 1 em crise). Isso é *16 vezes o VaR diário de 95%* e mostra por que *estresse* complementa o VaR: o VaR descreve *dias normais*, o estresse descreve *dias ruins*.

*Passo 4 — Limites e ações.* Se a política limita a perda em estresse a 15% do patrimônio (R\$ 300.000), a carteira *excede o limite*; opções: reduzir ações para 40% (perda de $2.000.000 times ("0,4" times 30\% + "0,6" times 12\%) = 384.000$ ainda acima), reduzir a duration dos prefixados, comprar proteção (put de índice) ou aceitar o limite maior com justificativa. Monitorar diariamente e reportar à alta administração.

*Conclusão.* Medir risco é combinar *estatística* (VaR), *cenários* (estresse) e *limites* (apetite de risco).

== Resumo e Leituras Recomendadas

#checklist[
  - Use retornos (logarítmicos somam); anualize a volatilidade por $sqrt(252)$; intervalos e testes dizem se o acaso explica um resultado.
  - VaR resume perda máxima; complemente com Expected Shortfall, estresse e backtesting; caudas são mais pesadas que a normal.
  - Riscos: mercado, crédito, liquidez, operacional, legal, de modelo e sistêmico; use limites, hedge, garantias e reservas.
  - Governança: três linhas de defesa, apetite de risco, validação independente.
  - Cuidado com amostras curtas, overfitting, viés de sobrevivência e correlações que sobem em crises.
]

*Leituras recomendadas*
- JORION, Philippe. _Value at Risk_. McGraw-Hill.
- HULL, John. _Risk Management and Financial Institutions_. Wiley.
- TALEB, Nassim. _A Lógica do Cisne Negro_. Best Business.
- LOWENSTEIN, Roger. _Quando os Gênios Falham_. Campus.
- Portais: Banco Central (Gerenciamento de riscos), CVM, ANBIMA e Comitê de Basileia (BIS).


= Gestão de Carteira e Alocação de Ativos

#objetivos(
  [Aplicar a teoria de carteiras: retorno, risco, correlação, fronteira eficiente, carteira de mínima variância e carteira tangente.],
  [Usar CAPM, beta, alfa, Sharpe, Treynor, Sortino, drawdown e atribuição de desempenho para avaliar carteiras e gestores.],
  [Definir alocação estratégica e tática, política de investimento (IPS) e regras de rebalanceamento.],
  [Reconhecer limites da teoria (estimativa, caudas pesadas, comportamento) e adaptar a carteira ao perfil e ao horizonte.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Os retornos e riscos dos exemplos são *hipotéticos e didáticos*, e as alocações por perfil *não são recomendação de investimento*. Teorias e episódios citados vêm do meu conhecimento e não foram conferidos em fontes oficiais nesta sessão.
]

== Contexto e Conceitos

=== O que é e para que existe

Investir bem raramente é escolher "o melhor ativo": é combinar ativos para obter o *retorno desejado com o risco aceitável*, ao longo do tempo, dadas as restrições de cada investidor (prazo, liquidez, tributação, necessidades de caixa e tolerância a perdas). A *gestão de carteira* organiza essa decisão em passos: definir objetivos e restrições, escolher a *alocação de ativos* (que explica a maior parte da variação de retornos entre carteiras), selecionar os ativos, monitorar, rebalancear e avaliar o desempenho.

=== Como surgiu e evoluiu

*Harry Markowitz* (1952) mostrou que o risco de uma carteira depende das *correlações*, não só dos ativos individuais, e que existe uma *fronteira eficiente* (Nobel, 1990). *Tobin* (1958) introduziu o ativo livre de risco e a separação; *Sharpe, Lintner e Mossin* (1964–66) criaram o *CAPM*; *Ross* (1976) a *APT*; *Fama e French* (1993) os fatores de tamanho e valor; *Black e Litterman* (1990) uma forma robusta de incorporar visões. A indústria evoluiu para fundos indexados (Bogle, 1976), gestão por fatores e *risk parity*, e, no Brasil, a regulação de suitability e de fundos formalizou o processo.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Retorno esperado e volatilidade], [Média ponderada dos retornos; desvio-padrão da carteira],
  [Correlação e covariância], [Medidas de co-movimento entre ativos],
  [Diversificação], [Redução do risco específico pela combinação de ativos],
  [Fronteira eficiente], [Conjunto de carteiras de maior retorno para cada nível de risco],
  [Carteira de mínima variância (GMV)], [Menor risco possível entre os ativos de risco],
  [Carteira tangente e linha de alocação de capital (CAL)], [Maior Sharpe; linha que combina o ativo livre de risco com a tangente],
  [CAPM, SML e beta], [Retorno exigido em função do risco sistemático],
  [Alfa e alfa de Jensen], [Retorno em excesso ao esperado pelo CAPM],
  [Sharpe, Treynor, Sortino, informação], [Medidas de retorno ajustado ao risco],
  [Drawdown máximo], [Maior queda do pico ao vale],
  [Tracking error], [Desvio do retorno em relação ao benchmark],
  [Alocação estratégica e tática], [Pesos de longo prazo; desvios de curto prazo],
  [Rebalanceamento], [Retorno aos pesos-alvo],
  [IPS (Declaração de Política de Investimento)], [Documento com objetivos, restrições e regras],
  [Risk parity], [Alocação em que cada ativo contribui igualmente ao risco],
  [TWR e MWR], [Retorno ponderado pelo tempo e pelo dinheiro],
)

== Mecânica Detalhada

=== O processo de gestão de carteira

1. *Planejamento:* objetivos (retorno necessário), *restrições* (horizonte, liquidez, impostos, legais, circunstâncias únicas) e *perfil de risco* (capacidade e disposição).
2. *Alocação estratégica:* definir os pesos-alvo por classe de ativo (pós-fixado, inflação, prefixado, ações, FIIs, exterior, alternativos).
3. *Seleção:* escolher os veículos (títulos, fundos, ETFs, ações) por custo, qualidade e adequação.
4. *Implementação:* execução com atenção a custos e impostos.
5. *Monitoramento e rebalanceamento:* acompanhar desvios e metas.
6. *Avaliação de desempenho:* retorno, risco, atribuição e comparação com o benchmark.

=== Alocação estratégica por perfil (exemplo didático)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr, 1fr),
  header: ([Perfil], [Pós e caixa], [Inflação e prefixados], [Ações e FIIs], [Exterior e outros]),
  [Conservador], [60%], [25%], [10%], [5%],
  [Moderado], [30%], [30%], [30%], [10%],
  [Arrojado], [10%], [20%], [50%], [20%],
)

Essas proporções são *ilustrações didáticas*, não recomendação. A alocação adequada depende do horizonte (dinheiro para daqui a 2 anos não deve estar em ações), da renda e da capacidade de suportar perdas (*capacidade de risco*) e do conforto emocional (*tolerância ao risco*).

=== Alocação tática e rebalanceamento

A *alocação tática* faz desvios temporários dos pesos estratégicos para aproveitar oportunidades; deve ser limitada e disciplinada. O *rebalanceamento* restabelece os pesos-alvo quando a valorização desigual os distorce. Regras: *por calendário* (trimestral, anual), *por limiar* (quando um peso se afasta mais de 5 pontos) ou *combinadas*. Considere *custos* e *impostos*: use aportes e proventos para rebalancear sem vender.

=== Avaliação de desempenho

- *Retorno ponderado pelo tempo (TWR):* elimina o efeito de aportes e resgates; adequado para avaliar o gestor.
- *Retorno ponderado pelo dinheiro (MWR/TIR):* inclui o efeito do momento dos aportes; mede o resultado do investidor.
- *Atribuição (Brinson):* separa o efeito da *alocação* (pesos diferentes do benchmark), da *seleção* (retornos diferentes nas classes) e da *interação*.
- *Benchmarks adequados:* CDI, IPCA+, Ibovespa, índices de renda fixa, índices compostos conforme a política.

=== Veículos e custos

Fundos (gestão ativa e passiva), ETFs, fundos de fundos, carteiras administradas e produtos de previdência. Custos relevantes: taxas de administração e performance, corretagem, impostos e *spread*. Em horizonte longo, taxas pequenas importam (ver o capítulo de Fundos).

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou fonte (a conferir)]),
  [Suitability e perfil do investidor], [Resolução CVM 30],
  [Administração de carteiras], [Resolução CVM 21 e códigos ANBIMA],
  [Fundos de investimento], [Resolução CVM 175],
  [Limites de investimento de previdência e seguros], [Resoluções do CMN e do CNSP],
  [Padrões de desempenho (GIPS)], [CFA Institute (referência internacional)],
)

== Matemática da Gestão de Carteira

=== Retorno e risco de uma carteira

$ mu_p = sum w_i mu_i #h(2em) sigma_p^2 = sum_i sum_j w_i w_j sigma_i sigma_j rho_(i j) $
Para dois ativos: $sigma_p^2 = w^2 sigma_A^2 + (1 - w)^2 sigma_B^2 + 2 w (1 - w) rho sigma_A sigma_B$. Ativo A: retorno de 14%, volatilidade de 20%; ativo B: 9% e 10%; correlação $rho = "0,3"$.

=== Carteira de mínima variância

Derivando $sigma_p^2$ em relação a $w$ e igualando a zero:
$ w_A^* = (sigma_B^2 - rho sigma_A sigma_B) / (sigma_A^2 + sigma_B^2 - 2 rho sigma_A sigma_B) $
Com os números: $w_A^* = ("0,0100" - "0,0060") / ("0,0400" + "0,0100" - "0,0120") = "10,5"\%$ em A (89,5% em B): retorno de 9,53% e volatilidade de 9,79%, *menor que a do ativo B isolado (10%)*: diversificar reduz o risco abaixo do ativo mais seguro.

=== Fronteira eficiente e carteira tangente

#figure(
  graf-linhas(
    series: (
      ([Fronteira de A e B (ρ = 0,3)], rgb("#2B6CB0"), range(0, 21).map(i => {
        let w = i / 20
        let vol = calc.sqrt(w * w * 400 + (1 - w) * (1 - w) * 100 + 2 * w * (1 - w) * 0.3 * 20 * 10)
        (vol, 9 + 5 * w)
      })),
      ([Linha de alocação de capital (taxa livre de risco 6%)], rgb("#C53030"), ((0, 6), (20, 14.85))),
    ),
    xmin: 0, xmax: 22, ymin: 5, ymax: 16,
    xticks: range(0, 23, step: 4).map(v => (v, str(v) + "%")),
    yticks: range(6, 17, step: 2).map(v => (v, str(v) + "%")),
    xlabel: [Volatilidade (risco)],
    ylabel: [Retorno esperado],
  ),
  caption: [Fronteira de dois ativos e linha de alocação de capital. A carteira tangente (ponto de contato) tem o maior índice de Sharpe.],
  supplement: [Figura],
)

Com taxa livre de risco $r_f = 6\%$, o peso da carteira tangente em A (dois ativos de risco) é:
$ w_A^T = ((mu_A - r_f) sigma_B^2 - (mu_B - r_f) rho sigma_A sigma_B) / ((mu_A - r_f) sigma_B^2 + (mu_B - r_f) sigma_A^2 - (mu_A - r_f + mu_B - r_f) rho sigma_A sigma_B) $
$w_A^T = (8 times 100 - 3 times 60) / (8 times 100 + 3 times 400 - 11 times 60) = 620 / 1.340 = "46,3"\%$; retorno de 11,31%, volatilidade de 12,01% e Sharpe de $"0,44"$, maior que o de A ($"0,40"$) e o de B ($"0,30"$).

=== CAPM, SML e alfa

$ E[R_i] = r_f + beta_i (E[R_m] - r_f) #h(2em) alpha_i = R_i - [r_f + beta_i (R_m - r_f)] $
Com $r_f = 10\%$, $beta = "1,2"$ e mercado de 13%: esperado $= 10\% + "1,2" times 3\% = "13,6"\%$; se o retorno realizado foi de 15%, $alpha = "1,4"\%$ (alfa de Jensen).

=== Medidas de retorno ajustado ao risco

$ "Sharpe" = (R_p - R_f) / sigma_p #h(2em) "Treynor" = (R_p - R_f) / beta_p #h(2em) "Sortino" = (R_p - R_f) / sigma_("downside") #h(2em) "IR" = (R_p - R_b) / "TE" $
Com $R_p = 15\%$, $R_f = 10\%$, $beta = "1,2"$ e desvio de 12%: Treynor $= "4,17"\%$; Sharpe $= "0,42"$. O Sharpe usa o risco total (adequado para uma carteira inteira); o Treynor usa o risco sistemático (para ativos em uma carteira já diversificada); o Sortino penaliza só a volatilidade negativa; o *information ratio* mede o retorno ativo por unidade de tracking error.

=== Drawdown

Valores do patrimônio: 100, 110, 120, 105, 90, 95, 115, 130, 117. O pico anterior ao vale de 90 é 120: *drawdown máximo* $= 90 / 120 - 1 = -25\%$. A recuperação exige $1 / "0,75" - 1 = "33,3"\%$.

=== TWR versus MWR

Investidor aplica R\$ 100; no fim do ano 1, o valor sobe 20% (R\$ 120) e ele aporta mais R\$ 120 (total de R\$ 240); no ano 2, a carteira cai 10% (R\$ 216). *TWR* $= "1,20" times "0,90" - 1 = +"8,0"\%$ em dois anos; *MWR (TIR dos fluxos $-100$, $-120$, $+216$)* $= -"1,25"\%$ ao ano: o investidor *perdeu dinheiro* ao aportar no topo, mesmo que o gestor tenha obtido retorno positivo.

=== Atribuição de Brinson

Carteira com pesos 60% ações e 40% renda fixa; benchmark 50% e 50%. Retornos da carteira: 12% e 4%; do benchmark: 10% e 5%. Retorno da carteira $= "8,8"\%$; do benchmark $= "7,5"\%$; excesso de $"1,3"$ ponto. *Alocação* $= ("0,60" - "0,50")(10\% - "7,5"\%) + ("0,40" - "0,50")(5\% - "7,5"\%) = "0,5"$; *seleção* $= "0,5" times (12 - 10) + "0,5" times (4 - 5) = "0,5"$; *interação* $= "0,1" times 2 + (-"0,1")(-1) = "0,3"$; total $= "1,3"$.

=== Rebalanceamento e risk parity

Carteira 60/40 (ações/renda fixa); ações sobem 30% e a renda fixa 5%: $78 / (78 + 42) = 65\%$ em ações. O rebalanceamento vende 5 pontos de ações e compra renda fixa. No *risk parity*, os pesos são inversamente proporcionais à volatilidade: com volatilidades de 20% e 10%, os pesos são 1/3 e 2/3.

== Exemplos Graduados

=== Nível 1 — Retorno e risco de duas posições

Carteira com 50% em A (14%, 20%) e 50% em B (9%, 10%) e $rho = "0,3"$: retorno de 11,5% e volatilidade de $sqrt("0,25" times "0,04" + "0,25" times "0,01" + 2 times "0,25" times "0,3" times "0,02") = "12,45"\%$, abaixo da média ponderada das volatilidades (15%). A diversificação reduz risco sem sacrificar retorno proporcionalmente.

=== Nível 2 — Escolhendo a carteira

Um investidor com taxa livre de risco de 6% que investe 70% na carteira tangente e 30% no ativo livre de risco tem retorno $"0,7" times "11,31"\% + "0,3" times 6\% = "9,7"\%$ e volatilidade de $"0,7" times "12,01"\% = "8,4"\%$: *melhor* que a carteira de mínima variância (9,53% com volatilidade de 9,79%). A escolha entre pontos da linha depende do conforto com risco.

=== Nível 3 — Avaliação de um gestor

Gestor com retorno de 15%, beta de 1,2 e mercado de 13% (CDI de 10%): alfa de 1,4%; Sharpe $"0,42"$; Treynor $"4,2"\%$; Sortino com desvio negativo de 12% $= "0,42"$. Com tracking error de 4% e excesso sobre o benchmark de 2%, o IR é de $"0,5"$. Antes de concluir que há habilidade, é preciso *significância estatística* (ver o capítulo de Estatística): com $t < 2$, o alfa pode ser sorte.

=== Nível 4 — Política de investimento de uma família

Família com patrimônio de R\$ 1.000.000: *objetivo* de renda real de R\$ 4.000 por mês em 10 anos; *restrições:* reserva de R\$ 60.000, necessidade de R\$ 200.000 em 3 anos; *horizonte:* 10 anos. A política: *reserva e metas de 3 anos* em renda fixa conservadora (R\$ 260.000), *núcleo de longo prazo* (R\$ 740.000) com 50% IPCA+, 30% ações e FIIs e 20% exterior. Rebalancear anualmente ou ao desviar mais de 5 pontos; aportes mensais direcionam para o ativo mais abaixo do alvo. Revisar a política a cada mudança de vida.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [1952 — Markowitz], [Formalizou a diversificação e a fronteira eficiente], [O risco da carteira depende das correlações],
  [1973–1974], [Queda forte das bolsas e inflação; carteiras 60/40 sofreram], [Cenários de inflação e juros altos desafiam a diversificação tradicional],
  [2000–2002 e 2008], [Colapso de ações; títulos de governo valorizaram-se], [Correlação entre ações e títulos pode ser negativa em crises de crescimento],
  [2022], [Ações e títulos caíram juntos com a alta dos juros], [Correlação ação-título pode ser positiva em choques de inflação],
  [Brasil, 2015–2016 e 2020], [Quedas fortes, com circuit breakers em março de 2020; renda fixa pós-fixada protegeu], [Reservas de liquidez evitam vendas forçadas],
  [Brasil, 2021–2022], [Alta da Selic: pós-fixado rendeu bem; prefixados longos e FIIs sofreram], [Alocação deve considerar o regime de juros],
  [Berkshire, Yale e fundos patrimoniais], [Estratégias de longo prazo e alocação em alternativos geraram bons retornos em alguns períodos], [Disciplina e horizonte longo diferenciam],
  [EUA, SPIVA (estudos periódicos)], [A maioria dos fundos ativos fica abaixo do índice no longo prazo, líquida de custos], [Custos e dificuldade de gerar alfa justificam a gestão passiva],
)

Os resumos acima são fatos amplamente noticiados ou resultados de estudos; confira fontes primárias antes de citar.

== Comparativos e Quando Usar Cada Abordagem

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Abordagem], [Vantagem], [Limite], [Quando usar]),
  [Média-variância (Markowitz)], [Formaliza diversificação], [Sensível a estimativas de retorno; supõe normalidade], [Ponto de partida e intuição],
  [Alocação estratégica por perfil], [Simples e robusta], [Pouco adaptativa], [Maior parte dos investidores],
  [Risk parity], [Equilibra contribuições de risco], [Depende de alavancagem e de estimativas], [Carteiras sofisticadas],
  [Fatores], [Explora prêmios sistemáticos], [Prêmios variam; custo e implementação], [Gestão sistemática],
  [LDI (casamento de passivos)], [Protege metas e passivos], [Menor retorno esperado], [Fundos de pensão e seguradoras],
  [Gestão passiva], [Custo baixo, previsível], [Segue o mercado, inclusive nas quedas], [Núcleo da carteira],
  [Gestão ativa], [Chance de alfa], [Custos; maioria não supera o índice], [Nichos ilíquidos ou ineficientes],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Método de rebalanceamento], [Vantagem], [Desvantagem]),
  [Calendário (por exemplo, anual)], [Simples; disciplina], [Pode ignorar grandes desvios],
  [Limiar (por exemplo, ±5 pontos)], [Reage a desvios], [Exige monitoramento; mais negociações],
  [Por aportes e proventos], [Sem custo nem imposto], [Pode ser lento],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Diversificar em muitos ativos *parecidos* (a correlação continua alta).
2. Olhar só o retorno e ignorar risco, drawdown e prazo.
3. Nunca rebalancear e deixar a carteira virar uma aposta concentrada.
4. Confiar em estimativas de retorno esperado como se fossem certas.
5. Medir o gestor apenas pelo retorno do último ano.
6. Misturar horizontes: usar dinheiro de curto prazo em ativos de longo prazo.
7. Ignorar custos e impostos no resultado líquido.
8. Aportar no topo e resgatar no fundo (MWR muito menor que TWR).

*Casos-limite*
- *Correlações instáveis:* as de períodos calmos não valem em crises.
- *Estimativas de retorno esperado:* pequenas mudanças alteram muito a fronteira.
- *Ativos ilíquidos ou com preços suavizados:* subestimam risco e correlação.
- *Horizonte curto e metas fixas:* a otimização média-variância não captura passivos específicos.
- *Carteira com vendas restritas:* a tangente com pesos negativos é inviável.
- *Rebalancear em tendência de forte alta ou queda:* pode reduzir ou aumentar o retorno, dependendo do regime.

== Exercícios

*Nível 1 — Básico*
1. Retorno e volatilidade de 50% A (14%, 20%) e 50% B (9%, 10%) com $rho = "0,3"$.
2. Qual o peso de A na carteira de mínima variância (mesmos dados)?
3. O que é fronteira eficiente?
4. Defina Sharpe e calcule: $R_p = 15\%$, $R_f = 10\%$, $sigma = 12\%$.
5. O que é rebalanceamento? Cite duas regras.
6. Diferencie alocação estratégica e tática.
7. O que é drawdown máximo?
8. O que é IPS?

*Nível 2 — Intermediário*
9. CAPM: $r_f = 10\%$, $beta = "1,2"$, mercado de 13%. Retorno esperado e alfa se o realizado foi 15%.
10. Treynor com $R_p = 15\%$, $R_f = 10\%$, $beta = "1,2"$.
11. Carteira 60/40: ações +30% e renda fixa +5%. Pesos após a valorização.
12. TWR e MWR: R\$ 100 sobem 20%; aporta-se R\$ 120; no ano 2, queda de 10%.
13. Drawdown máximo da série 100, 110, 120, 105, 90, 95, 115, 130, 117.
14. Information ratio com retorno ativo de 2% e tracking error de 4%.
15. Risk parity com volatilidades de 20% e 10%: pesos.
16. Brinson: pesos 60/40 versus 50/50, retornos da carteira de 12% e 4%, do benchmark de 10% e 5%. Calcule alocação, seleção e interação.

*Nível 3 — Avançado*
17. Deduza a carteira de mínima variância de dois ativos.
18. Calcule o peso da carteira tangente com $r_f = 6\%$ e os dados dos ativos A e B.
19. Retorno e volatilidade de 70% na tangente e 30% no ativo livre de risco.
20. Por que a carteira de mínima variância tem risco menor que o do ativo mais seguro?
21. Critique a otimização média-variância na prática.
22. Elabore uma política de investimento simples para um investidor com meta de 3 anos e outra de 20 anos.

== Gabarito Comentado

*Nível 1*
1. Retorno de 11,5%; volatilidade $sqrt("0,25" times "0,04" + "0,25" times "0,01" + 2 times "0,25" times "0,3" times "0,02") = "12,45"\%$.
2. $w_A^* = ("0,01" - "0,006") / ("0,04" + "0,01" - "0,012") = "10,5"\%$.
3. Conjunto de carteiras de maior retorno esperado para cada nível de risco.
4. Sharpe $= (15 - 10) / 12 = "0,42"$.
5. Retornar aos pesos-alvo; por calendário e por limiar (também por aportes).
6. *Estratégica:* pesos de longo prazo; *tática:* desvios temporários.
7. A maior queda percentual do pico ao vale seguinte.
8. Declaração de Política de Investimento: objetivos, restrições, alocação e regras.

*Nível 2*
9. Esperado $= "13,6"\%$; $alpha = "1,4"\%$.
10. $(15 - 10) / "1,2" = "4,17"\%$.
11. $78 / (78 + 42) = 65\%$ em ações e 35% em renda fixa.
12. TWR $= +"8,0"\%$; MWR $= -"1,25"\%$ ao ano.
13. $90 / 120 - 1 = -25\%$.
14. $2 / 4 = "0,5"$.
15. $(1 / "0,2") / (1 / "0,2" + 1 / "0,1") = 1/3$ e $2/3$.
16. Alocação 0,5; seleção 0,5; interação 0,3; total 1,3 ponto.

*Nível 3*
17. Derive $sigma_p^2(w)$: $d sigma_p^2 / d w = 2 w sigma_A^2 - 2 (1 - w) sigma_B^2 + 2 (1 - 2 w) rho sigma_A sigma_B = 0$, isolando $w$ obtém-se $w^* = (sigma_B^2 - rho sigma_A sigma_B) / (sigma_A^2 + sigma_B^2 - 2 rho sigma_A sigma_B)$.
18. $w_A^T = 620 / 1.340 = "46,3"\%$.
19. Retorno $= "0,7" times "11,31"\% + "0,3" times 6\% = "9,7"\%$; volatilidade $= "0,7" times "12,01"\% = "8,4"\%$.
20. Porque a correlação menor que 1 faz as oscilações se compensarem parcialmente: a variância total é menor que a do ativo mais estável, desde que $rho < sigma_B / sigma_A$.
21. É sensível a estimativas de retorno e correlação; supõe retornos normais; ignora custos, impostos e liquidez; pesos extremos; por isso usam-se restrições, robustez e julgamento.
22. *3 anos:* priorizar liquidez e baixa volatilidade (renda fixa curta ou vencimentos casados com a meta), com baixa exposição a ativos de risco; *20 anos:* maior peso em ativos de risco (ações, IPCA+ longo, exterior), com rebalanceamento anual e aportes regulares; ambos com reserva de emergência fora da política.


== Contribuição ao Risco e Concentração Oculta

=== Peso de capital não é peso de risco

Uma carteira 60/40 parece diversificada, mas o *capital* alocado diz pouco sobre de onde vem o *risco*. A contribuição de cada ativo à variância é $ "CR"_i = w_i dot "Cov"(r_i, r_p) / sigma_p^2 $, e a soma das contribuições é 100%. Com ações de volatilidade 20%, renda fixa de 5% e correlação zero (hipótese simplificadora), a carteira 60/40 tem volatilidade de $sqrt(("0,6" times "0,20")^2 + ("0,4" times "0,05")^2) = "12,17"%$. As ações respondem por $"0,0144"/"0,0148" = "97,3"%$ da variância; a renda fixa, por apenas 2,7%. A carteira "60/40" é, em risco, quase 100% ações.

=== Risk parity com duas classes

Igualar a contribuição ao risco exige, com correlação zero, pesos inversamente proporcionais às volatilidades: $w_i prop 1/sigma_i$. Com volatilidades de 20% e 5%, os pesos são *20% em ações e 80% em renda fixa*, e a volatilidade da carteira é de $sqrt(("0,2" times "0,20")^2 + ("0,8" times "0,05")^2) = "5,66"%$, com 50% do risco em cada classe. A carteira é muito menos arriscada em termos absolutos, e o retorno esperado tende a ser menor; por isso as estratégias de risk parity costumam usar *alavancagem* para trazer a volatilidade ao nível desejado, o que acrescenta risco de funding e de liquidez.

=== Limites do método

As contribuições ao risco dependem das volatilidades e correlações *estimadas*, instáveis exatamente nas crises, quando as correlações sobem e a diversificação some. Um portfólio balanceado por risco com correlação zero pode deixar de ser balanceado quando a correlação entre ações e títulos sobe, como em períodos de alta de juros e inflação. Por isso a prática complementa o método com testes de estresse e limites de concentração por fator (juros, inflação, crescimento, câmbio), não só por classe de ativo.

== Black-Litterman: Combinando o Mercado com Opiniões

=== O problema da otimização ingênua

O otimizador de média-variância é muito sensível aos retornos esperados: pequenas mudanças produzem carteiras extremas e instáveis. O modelo de *Black-Litterman* parte dos *retornos de equilíbrio implícitos nos pesos de mercado* e os ajusta por *opiniões* do gestor, cada uma com um grau de confiança. Os retornos de equilíbrio (excessos sobre a taxa livre de risco) são $ Pi = delta Sigma w $, em que $delta$ é a aversão ao risco do mercado, $Sigma$ a matriz de covariância e $w$ os pesos de mercado. Com opiniões expressas por $P$ (quais ativos) e $Q$ (retornos relativos esperados) e uma matriz de incerteza $Omega$, o retorno ajustado é $ mu = Pi + tau Sigma P^T (tau P Sigma P^T + Omega)^(-1) (Q - P Pi) $, em que $tau$ é um parâmetro de escala da incerteza do equilíbrio.

=== Exemplo com duas classes

Ações com volatilidade de 20% e renda fixa de 8%, correlação de 0,30, pesos de mercado de 60% e 40% e $delta = "2,5"$. Os retornos de equilíbrio são de *6,48%* para ações e *1,36%* para renda fixa (excessos): as ações rendem 5,12 pontos percentuais a mais que a renda fixa. Considere a opinião "as ações superam a renda fixa em apenas 2 pontos percentuais" (visão cautelosa) com $tau = "0,05"$ e $Omega = tau P Sigma P^T$ (confiança moderada). Os retornos ajustados são de *4,99%* para ações e *1,43%* para renda fixa, e a carteira ótima sem restrições passa a *43% em ações e 57% em renda fixa*, em vez de 60/40. Com a opinião oposta, "as ações superam a renda fixa em 8 pontos percentuais", os retornos ajustados ficam em *7,86%* e *1,30%*, e a carteira vai a *75,7% em ações e 24,3% em renda fixa*. A carteira só se afasta do mercado na direção e na intensidade das opiniões, em proporção à confiança nelas, e volta aos pesos de mercado sem opinião.

=== Limites

O resultado depende de $delta$, $tau$, $Omega$ e da qualidade das estimativas de $Sigma$; o modelo organiza as opiniões, mas *não* as torna corretas. Na prática, usa-se com restrições (sem vendas a descoberto, limites por classe) e com testes de estresse. Os parâmetros e os números do exemplo são ilustrativos.

== Exercícios Complementares: Risk Parity

1. Duas classes têm volatilidades de 15% e 5% e correlação zero. Quais os pesos de risk parity e a volatilidade da carteira? *Resposta:* pesos inversos às volatilidades: *25% e 75%*; volatilidade $= sqrt(("0,25" times "0,15")^2 + ("0,75" times "0,05")^2) = "5,3"%$, com 50% do risco em cada classe.

== Alocação ao Longo da Vida, Núcleo-Satélite e Rebalanceamento por Bandas

=== Glide path: reduzir risco com a idade

O *capital humano* (o valor presente da renda futura do trabalho) é grande no início da vida e diminui com o tempo; por isso, em geral, o investidor mais jovem pode assumir mais risco financeiro e o mais velho, menos. A *trajetória de alocação* (*glide path*) reduz gradualmente a renda variável: a *regra prática* "100 menos a idade" sugeriria 75% em ações aos 25 anos, 65% aos 35, 55% aos 45, 45% aos 55 e 35% aos 65. É um *ponto de partida didático*, não uma recomendação: a decisão correta depende de *tolerância ao risco*, *estabilidade da renda*, *patrimônio*, *metas e prazos* e de seguros, e fundos de *data-alvo* aplicam trajetórias desse tipo.

=== Núcleo-satélite

A estratégia *núcleo-satélite* mantém a maior parte da carteira (*núcleo*) em investimentos baratos e diversificados (ETFs, fundos de índice, títulos públicos) e uma parte pequena (*satélites*, por exemplo 10% a 20%) em apostas ativas, temas ou ativos específicos. Ela limita o risco de erro da gestão ativa e os custos, e cada satélite precisa ter uma *tese* e um *limite de perda*.

=== Rebalanceamento por bandas e seu custo

Rebalancear com *calendário* (anual, por exemplo) é simples; o rebalanceamento por *bandas* só age quando uma classe se afasta do alvo mais do que uma tolerância (por exemplo, ±5 pontos percentuais), o que reduz o número de operações. Considere uma carteira de R\$ 1.000.000 em 60% ações e 40% renda fixa. Se as ações sobem 30% e a renda fixa fica parada, a carteira vale R\$ 1.200.000, com *65%* em ações: a volatilidade (com volatilidades de 20% e 5% e correlação de 0,2) sobe de *12,6%* para *13,5%*. Rebalancear para 60% exige vender R\$ 60.000 de ações. Se metade desse valor for ganho, o imposto a 15% é de $60.000 times 50% times 15% = "R$" 4.500$, isto é, *0,375% da carteira* (R\$ 4.500 sobre R\$ 1.200.000). O custo do rebalanceamento (impostos e taxas) deve ser comparado com o benefício de manter o *risco alvo*; usar *novos aportes* e *resgates* para rebalancear (comprando a classe abaixo do alvo) reduz ou elimina o custo tributário. As regras de tributação dependem do produto e da legislação vigente.

== Fronteira Eficiente com Três Ativos: Mínima Variância e Carteira Tangente

=== Os dados

Três classes de ativos, com retornos esperados, volatilidades e correlações hipotéticas, e taxa livre de risco de 10,5%:

#tabela(
  columns: (1.6fr, auto, auto, auto),
  header: ([Ativo], [Retorno esperado], [Volatilidade], [Índice de Sharpe]),
  [Ações], [14,0%], [25%], [0,14],
  [Renda fixa prefixada], [11,5%], [8%], [0,13],
  [Ouro], [12,0%], [18%], [0,08],
)

Correlações: ações e renda fixa 0,15, ações e ouro 0,05, renda fixa e ouro 0,10.

=== Mínima variância e carteira tangente

A carteira de *mínima variância* (sem restrição de vendas a descoberto) tem pesos $w = Sigma^(-1) 1 / (1^T Sigma^(-1) 1)$: *Ações 4,5%, Renda fixa prefixada 82,2%, Ouro 13,3%*, com retorno esperado de 11,68% e volatilidade de 7,48%. A *carteira tangente* (máximo índice de Sharpe) tem pesos proporcionais a $Sigma^(-1) (mu - r_f)$, normalizados: *Ações 23,1%, Renda fixa prefixada 59,2%, Ouro 17,7%*, com retorno de 12,16%, volatilidade de 8,88% e *Sharpe de 0,19*, acima do melhor ativo isolado (0,14). A diversificação, portanto, aumenta o retorno por unidade de risco.

=== Cuidados

Os pesos são *muito sensíveis* aos retornos esperados e às correlações: uma pequena mudança no retorno esperado do ouro ou das ações altera bastante a carteira tangente, e a solução sem restrições pode sugerir *posições vendidas* ou concentradas. Na prática, usam-se *restrições* (limites por classe), *estimativas robustas* e modelos como o de Black-Litterman visto antes neste capítulo. Os números são ilustrativos.

== Aportes Periódicos Versus Aporte Único: a Matemática do Preço Médio

=== O preço médio de aportes iguais

Quem investe um *valor fixo* a cada período compra *mais cotas quando o preço cai* e menos quando sobe. Considere cinco aportes de R\$ 1.000, com os preços abaixo:

#tabela(
  columns: (auto, auto, auto),
  header: ([Mês], [Preço], [Cotas compradas]),
  [1], [R\$ 10,00], [100,0],
  [2], [R\$ 8,00], [125,0],
  [3], [R\$ 12,00], [83,3],
  [4], [R\$ 9,00], [111,1],
  [5], [R\$ 11,00], [90,9],
)

Foram investidos R\$ 5.000 e compradas 510,4 cotas, a um *preço médio de R\$ 9,80*, menor que a *média aritmética dos preços* (R\$ 10,00). O preço médio de aportes iguais é a *média harmônica* dos preços, sempre menor ou igual à aritmética: $ "PM" = n / (sum 1/p_i) $. Se o preço final for R\$ 11, o aporte periódico tem retorno de *12,3%*, contra *10,0%* de quem investiu tudo no primeiro mês a R\$ 10.

=== Quando o aporte único vence (e quando perde)

Em uma trajetória de *queda contínua* (R\$ 10, 9, 8, 7 e 6), o preço médio dos aportes periódicos é de R\$ 7,74 e o resultado final é de *-22,5%*, melhor que os *-40,0%* do aporte único no primeiro mês; em uma *alta contínua*, o aporte único, por estar investido desde o início, tende a vencer. Como o mercado, em média, *sobe com o tempo*, a evidência empírica é de que o aporte único supera o periódico na maior parte das vezes, em uma comparação do mesmo capital. O *aporte periódico* vale como *disciplina*: ele elimina a decisão de "quando entrar", acompanha a *renda* (quem recebe todo mês aplica todo mês) e reduz o arrependimento de investir tudo antes de uma queda. Os números são ilustrativos.

== Estudo de Caso Resolvido: O Valor do Rebalanceamento

*Situação.* Um investidor monta, em 1º de janeiro, uma carteira de *R\$ 100* com *60% em ações* e *40% em renda fixa*. Nos três anos seguintes, as ações rendem *+30%*, *−20%* e *+10%* e a renda fixa rende *5%*, *8%* e *10%* (valores hipotéticos). Ele compara duas políticas: *não rebalancear* e *rebalancear no fim de cada ano para 60/40*.

*Passo 1 — Sem rebalanceamento.* Ano 1: ações $60 times "1,30" = 78$; renda fixa $40 times "1,05" = 42$; total $120$; peso em ações $65\%$. Ano 2: ações $78 times "0,80" = "62,4"$; renda fixa $42 times "1,08" = "45,36"$; total $"107,76"$. Ano 3: ações $"62,4" times "1,10" = "68,64"$; renda fixa $"45,36" times "1,10" = "49,90"$; total $"118,54"$; peso final em ações de $"57,9"\%$.

*Passo 2 — Com rebalanceamento anual.* Ano 1: total 120, rebalanceado para 72 em ações e 48 em renda fixa. Ano 2: $72 times "0,80" + 48 times "1,08" = "57,6" + "51,84" = "109,44"$; rebalanceado para 65,66 e 43,78. Ano 3: $"65,66" times "1,10" + "43,78" times "1,10" = "72,23" + "48,15" = "120,38"$.

*Passo 3 — Resultado.* Com rebalanceamento, a carteira termina em *R\$ 120,38* (retorno acumulado de 20,4%) contra *R\$ 118,54* (18,5%) sem rebalancear: *ganho de R\$ 1,85*. O efeito vem de *vender ações após a alta* (ano 1) e *comprá-las após a queda* (ano 2). Em um mercado só em tendência de alta, o rebalanceamento reduziria o retorno (vende o que sobe); seu benefício principal é o *controle de risco*: o peso em ações não se afasta do alvo.

*Passo 4 — Custos e tributos.* Rebalancear vendendo ações com lucro gera imposto (15%, respeitada a isenção de vendas até R\$ 20 mil em ações); em carteiras tributadas, é preferível rebalancear com *novos aportes e proventos*, ou dentro de veículos sem tributação periódica (como previdência ou fundos de ações, que só tributam no resgate). Há também custos de corretagem e spread.

*Conclusão.* O rebalanceamento é uma *disciplina de risco* com efeito de retorno que depende do regime de mercado; a regra deve ser definida antes (calendário ou limiar) e aplicada de forma mecânica, para evitar decisões emocionais.

== Resumo e Leituras Recomendadas

#checklist[
  - O risco de carteira depende das correlações; a diversificação reduz o risco específico, não o sistemático.
  - Mínima variância e carteira tangente (maior Sharpe) estão na fronteira eficiente; a CAL combina o ativo livre de risco com a tangente.
  - CAPM, alfa, Sharpe, Treynor, Sortino, IR e drawdown avaliam o desempenho; TWR avalia o gestor e MWR avalia o investidor.
  - Alocação estratégica por perfil e horizonte explica a maior parte dos resultados; rebalanceie por calendário ou limiar.
  - Cuidado com estimativas instáveis, correlações em crises e custos.
]

*Leituras recomendadas*
- MARKOWITZ, Harry. "Portfolio Selection". _Journal of Finance_ (1952).
- BODIE, Zvi; KANE, Alex; MARCUS, Alan. _Investments_. McGraw-Hill.
- SHARPE, William. "Capital Asset Prices" (1964).
- BERNSTEIN, William. _The Intelligent Asset Allocator_. McGraw-Hill.
- ELLIS, Charles. _Winning the Loser's Game_. McGraw-Hill.
- Portais: CVM (suitability), ANBIMA e CFA Institute.


= Microestrutura, Eficiência de Mercado e Fatores

#objetivos(
  [Descrever o funcionamento do livro de ofertas, dos leilões, dos formadores de mercado e da liquidação.],
  [Estimar custos de transação: spread, impacto de mercado e slippage.],
  [Discutir eficiência de mercado, anomalias e fatores de retorno, e a aritmética da gestão ativa versus passiva.],
  [Compreender índices, ETFs, eventos corporativos e venda a descoberto com aluguel de ativos.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Regras de negociação, limites e estudos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Regras da B3 mudam; consulte os regulamentos vigentes.
]

== Contexto e Conceitos

=== O que é e para que existe

A *microestrutura de mercado* estuda *como as ordens se transformam em preços*: quem negocia, com quais regras, com que custos e em que sequência. Conhecê-la é essencial para quem negocia: o preço que se vê não é o que se paga, e a diferença (spread, impacto, taxas) pode consumir o retorno. Já a *eficiência de mercado* e os *fatores de retorno* estudam o que os preços refletem e de onde vêm os retornos médios.

=== Como surgiu

Das bolsas de pregão viva-voz (Amsterdã, 1602; Nova York, 1792; no Brasil, a Bovespa no século XIX) passou-se aos *sistemas eletrônicos* nos anos 1990 e 2000 (o Brasil abandonou o pregão viva-voz em ações em 2005). A *teoria dos mercados eficientes* de *Eugene Fama* (1970) estruturou o debate; *Fama e French* (1993) propuseram os fatores de tamanho e valor; *Carhart* (1997) adicionou o momentum. A *negociação de alta frequência (HFT)* e a *fragmentação* (várias plataformas) transformaram o mercado desde os anos 2000.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Livro de ofertas (order book)], [Lista de ordens de compra (bid) e de venda (ask) por preço],
  [Spread bid-ask], [Diferença entre o melhor preço de venda e o de compra],
  [Prioridade preço-tempo], [Melhor preço primeiro; em empate, quem chegou antes],
  [Leilão], [Mecanismo que forma um preço de equilíbrio em abertura, fechamento ou volatilidade],
  [Formador de mercado], [Participante que mantém ofertas dos dois lados para dar liquidez],
  [Slippage e impacto de mercado], [Diferença entre o preço esperado e o executado; efeito da própria ordem],
  [VWAP], [Preço médio ponderado por volume],
  [Ordem a mercado, limitada, stop, iceberg], [Tipos de ordem],
  [HFT], [Negociação algorítmica de altíssima velocidade],
  [Circuit breaker], [Interrupção automática após forte oscilação],
  [Contraparte central e D+2], [Câmara que garante as operações; prazo de liquidação de ações],
  [Aluguel de ativos (BTC) e short], [Empréstimo de ações; venda de ativo emprestado],
  [Índice e ETF], [Carteira teórica de referência; fundo que a replica],
  [Mercados eficientes (fraca, semiforte, forte)], [Preços refletem históricos, informação pública ou toda a informação],
  [Anomalias e fatores], [Padrões de retorno médio inexplicados pela eficiência; fontes sistemáticas de retorno],
  [Tracking error e tracking difference], [Dispersão e diferença de retorno de um ETF em relação ao índice],
)

== Mecânica Detalhada

=== O livro de ofertas e a formação do preço

Cada ordem limitada fica no livro com preço e quantidade; uma ordem a mercado "varre" o livro, consumindo as ofertas do outro lado até completar a quantidade. O *preço médio* de uma compra grande é pior que o melhor preço: esse é o *impacto de mercado*. O *spread* é o custo imediato de entrar e sair (compra no ask e venda no bid).

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Lado], [Preço (R\$)], [Quantidade], [Observação]),
  [Venda (ask)], [20,05], [5.000], [3º nível],
  [Venda (ask)], [20,03], [3.000], [2º nível],
  [Venda (ask)], [20,02], [2.000], [Melhor venda],
  [Compra (bid)], [19,98], [2.500], [Melhor compra],
  [Compra (bid)], [19,97], [4.000], [2º nível],
)

=== Tipos de ordem e leilões

- *A mercado:* execução imediata ao melhor preço; garante execução, não o preço.
- *Limitada:* só executa ao preço (ou melhor); garante o preço, não a execução.
- *Stop e start:* ativadas por um preço-gatilho.
- *Iceberg e ordens ocultas:* exibem só parte da quantidade para reduzir o impacto.
- *Validade:* dia, até cancelar, tudo ou nada (_FOK_), executa-e-cancela (_IOC_).
- *Leilão:* na abertura, no fechamento e em situações de volatilidade, concentra ordens para definir um preço único.

=== Participantes

*Pessoas físicas*, *investidores institucionais* (fundos, fundos de pensão, seguradoras), *investidores estrangeiros*, *formadores de mercado*, *operadores proprietários* e *algoritmos de alta frequência*. Cada grupo tem objetivos e horizontes diferentes; os de alta frequência fornecem liquidez, mas podem retirá-la em estresse.

=== Liquidação, custódia e empréstimo de ativos

A B3 funciona como *contraparte central*: após a negociação, a câmara compensa e liquida em *D+2* (dois dias úteis); ações ficam em custódia na depositária central. O *aluguel de ativos (BTC)* permite que um titular empreste ações e receba uma taxa; quem toma emprestado pode *vender a descoberto*, apostando na queda, e precisa devolver as ações depois, com risco de prejuízo potencialmente ilimitado e de *recall* do empréstimo.

=== Índices, ETFs e eventos corporativos

- *Ibovespa:* carteira teórica reavaliada a cada quatro meses, com ações escolhidas por liquidez e ponderadas por valor de mercado das ações em circulação; *IBrX 100*, *SMLL*, *IDIV* e *IFIX* cobrem outros segmentos.
- *ETFs:* participantes autorizados criam e resgatam cotas entregando ou recebendo a cesta do índice, o que mantém o preço de negociação próximo do valor da carteira (*arbitragem*).
- *Eventos corporativos:* na data ex de um provento, o preço tende a cair o valor do provento; desdobramentos e bonificações ajustam preço e quantidade; subscrições dão direito de compra; fusões e incorporações geram relações de troca.

=== Circuit breakers e proteções

Ao atingir quedas pré-definidas (por exemplo, 10% e 15% no Ibovespa), a B3 interrompe a negociação por períodos determinados, para permitir a assimilação de informações. Há ainda *limites de oscilação* por ativo e *leilões de volatilidade*.

=== Eficiência de mercado

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Forma], [Preços refletem], [Implicação]),
  [Fraca], [Todo o histórico de preços e volumes], [A análise técnica não gera retornos extras],
  [Semiforte], [Toda a informação pública], [A análise fundamentalista não gera retornos extras],
  [Forte], [Inclusive informação privada], [Nem insiders obtêm ganhos extras (rejeitada na prática)],
)

A evidência é mista: há *anomalias* (momentum, valor, tamanho, efeitos de calendário) que persistem em muitos mercados, mas custos e riscos limitam sua exploração. A *eficiência é relativa* e varia: mercados menores e menos líquidos têm mais ineficiências, mas também custos de negociação maiores.

=== Fatores de retorno

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Fator], [Ideia], [Risco]),
  [Mercado], [Prêmio de risco de ações sobre a taxa livre de risco], [Quedas fortes],
  [Tamanho (SMB)], [Empresas pequenas rendem mais, em média], [Liquidez e risco de crédito],
  [Valor (HML)], [Empresas baratas (P/VP baixo) rendem mais], [Armadilhas de valor],
  [Momentum (WML)], [Vencedores recentes continuam vencendo no curto prazo], [Reversões bruscas],
  [Qualidade e baixa volatilidade], [Empresas rentáveis e estáveis rendem bem ajustadas ao risco], [Sobrepreço em ciclos],
)

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou fonte (a conferir)]),
  [Regras de negociação, ordens e circuit breakers], [Regulamentos e manuais da B3, aprovados pela CVM],
  [Aluguel de ativos e vendas a descoberto], [Normas da CVM e regras da B3],
  [Abuso de mercado (manipulação)], [Lei 6.385/1976 e normas da CVM],
  [ETFs e índices], [Resolução CVM 175 e regulamentos da B3],
  [Melhor execução (corretoras)], [Normas da CVM e da ANBIMA],
)

== Matemática da Microestrutura

=== Spread e custo de transação

$ "Spread relativo" = ("Ask" - "Bid") / "Meio" #h(2em) "Custo de ida e volta" approx "Spread" + "taxas" + "impacto" $
Com bid de R\$ 19,98 e ask de R\$ 20,02 (meio de R\$ 20,00): spread de R\$ 0,04, ou $"0,20"\%$; um round trip custa $"0,20"\%$ em spread, mais corretagem e emolumentos.

=== Impacto de mercado e slippage

Compra a mercado de 10.000 ações no livro acima: 2.000 a R\$ 20,02, 3.000 a R\$ 20,03 e 5.000 a R\$ 20,05. O preço médio é $(2.000 times "20,02" + 3.000 times "20,03" + 5.000 times "20,05") / 10.000 = "20,038"$. O *slippage* em relação ao meio é de $("20,038" - "20,00") / "20,00" = "0,19"\%$: grandes ordens pagam pelo tamanho. Executar em fatias por VWAP ou usar ordens limitadas reduz o impacto.

=== Valor de uma ação na data ex

Ação a R\$ 20,00 que paga R\$ 0,50 de dividendo: o preço teórico na data ex é R\$ 19,50. Quem compra na data ex não recebe o provento e paga menos pela ação; não há ganho por "comprar na véspera" além do que o ajuste de preço compensa (e a tributação do provento pode tornar a estratégia desvantajosa).

=== Arbitragem de ETF

Se o ETF negocia a R\$ 100,50 e a cesta que ele representa vale R\$ 100,00, um participante autorizado vende o ETF e compra a cesta, e depois entrega a cesta ao fundo para *criar* (integralizar) cotas novas, com as quais cobre a venda, capturando R\$ 0,50 (menos custos): a arbitragem puxa o preço para o valor da cesta.

=== Modelo de fatores

$ R_i - R_f = alpha_i + beta_i (R_m - R_f) + s_i "SMB" + h_i "HML" + m_i "WML" + epsilon_i $
Com $beta = "1,1"$, $s = "0,3"$, $h = -"0,2"$, prêmios esperados de 6% (mercado), 2% (tamanho) e 3% (valor), $m = 0$: retorno esperado em excesso $= "1,1" times 6 + "0,3" times 2 - "0,2" times 3 = "6,6"\%$. Se o retorno realizado em excesso foi de 8%, o alfa é de $"1,4"\%$.

=== A aritmética da gestão ativa

Antes de custos, o *investidor ativo médio* obtém o retorno do mercado (a soma dos ativos de todos os investidores é o mercado). Após custos, ele rende menos: se o mercado rende 10%, a gestão passiva cobra 0,2% e a ativa 1,5%: líquidos de $"9,8"\%$ e $"8,5"\%$. Em 20 anos, R\$ 100.000 viram $100.000 times "1,098"^(20) = 648.704$ (passivo) e $100.000 times "1,085"^(20) = 511.205$ (ativo): uma diferença de *R\$ 137.500*. Para compensar a taxa, o gestor precisa de alfa bruto acima de 1,3 ponto ao ano.

=== Liquidez: medidas simples

$ "Amihud" = (1 / n) sum |R_t| / "Volume financeiro"_t $
Quanto maior o valor, maior o impacto de preço por real negociado (menor liquidez). Outras medidas: spread, volume médio diário e profundidade do livro.

== Exemplos Graduados

=== Nível 1 — Spread e custo de ida e volta

Ação com bid R\$ 19,98 e ask R\$ 20,02: spread de $"0,20"\%$. Comprar e vender a mercado no mesmo instante perde $"0,20"\%$. Em um papel ilíquido com bid de R\$ 9,50 e ask de R\$ 10,00 (meio de R\$ 9,75), o spread é de $"5,1"\%$, que pode consumir meses de rendimento.

=== Nível 2 — Impacto de uma ordem grande

Uma gestora compra R\$ 2 milhões em ações de uma empresa cuja média diária negociada é de R\$ 10 milhões: 20% do volume diário. Se executada de uma vez, o preço sobe e o slippage pode ser de 1% a 2% (R\$ 20.000 a R\$ 40.000). Fatiando por três dias, o impacto cai, mas aparece o risco de preço (o mercado pode subir). *Liquidez e tamanho de posição são parte da estratégia.*

=== Nível 3 — Fatores e atribuição

Um fundo de ações tem $beta = "1,1"$ (mercado), $s = "0,3"$ (tende a pequenas) e $h = -"0,2"$ (tende a crescimento). Com prêmios esperados de 6%, 2% e 3%, o retorno esperado em excesso é 6,6%; o retorno realizado de 8% implica um alfa de 1,4%. Se o alfa não for estatisticamente significativo ($t < 2$), a explicação é *exposição a fatores e sorte*, não habilidade.

=== Nível 4 — Gestão passiva versus ativa

Um investidor com R\$ 100.000 por 20 anos compara um ETF do Ibovespa (taxa de 0,2%) e um fundo ativo (taxa de 1,5%) com retorno bruto de mercado de 10%: o ETF chega a R\$ 648.704 e o fundo ativo, a R\$ 511.205. Para o ativo compensar, precisa superar o mercado em 1,3 ponto ao ano *consistentemente*, algo que a maioria dos gestores não consegue em horizontes longos, segundo estudos internacionais.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, 1987 — Segunda-feira Negra], [Queda de mais de 20% em um dia, com vendas automáticas em cascata], [Estratégias automáticas e falta de liquidez amplificam quedas],
  [EUA, 2010 — "Flash Crash"], [Em minutos, o Dow Jones caiu quase 1.000 pontos e recuperou em seguida], [Liquidez algorítmica pode desaparecer em segundos],
  [EUA, 2012 — Knight Capital], [Falha de software executou ordens indevidas e causou perda de cerca de US\$ 440 milhões em 45 minutos], [Risco tecnológico e controles pré-negociação],
  [EUA, 2021 — GameStop], [Compras coordenadas de varejo contra posições vendidas geraram um _short squeeze_ extremo], [Risco ilimitado de venda a descoberto e liquidez em eventos extremos],
  [Brasil, 2017 e 2020 — Circuit breakers], [Quedas fortes em um dia (notícias políticas e pandemia) acionaram interrupções na B3], [Mecanismos de proteção existem, mas não evitam perdas],
  [Brasil, 2005 — Fim do pregão viva-voz em ações], [A Bovespa migrou para a negociação totalmente eletrônica], [A tecnologia reduziu custos e aumentou a velocidade],
  [Mundo, 1970–2020 — Estudos de eficiência e fatores], [Fama, French, Carhart e outros documentaram prêmios de tamanho, valor e momentum], [Prêmios existem, mas variam e exigem paciência],
  [EUA, SPIVA e estudos semelhantes], [A maioria dos fundos ativos de ações fica abaixo do índice em horizontes longos], [Custos e dificuldade de gerar alfa favorecem a gestão passiva],
)

Os resumos acima são fatos amplamente noticiados ou resultados de estudos; confirme em fontes primárias.

== Comparativos e Quando Usar Cada Abordagem

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Tipo de ordem], [Vantagem], [Risco], [Quando usar]),
  [A mercado], [Execução certa e imediata], [Preço incerto; slippage], [Ativos líquidos; urgência],
  [Limitada], [Controle do preço], [Pode não executar], [Ativos menos líquidos; paciência],
  [Stop], [Limita perdas automaticamente], [Pode disparar em picos e executar a preço ruim], [Gestão de risco com disciplina],
  [Iceberg/fatiada], [Reduz impacto], [Execução lenta], [Grandes ordens],
  [Leilão], [Preço de equilíbrio], [Pouca flexibilidade], [Abertura e fechamento],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Estilo], [Hipótese], [Prós], [Contras]),
  [Passivo (indexado)], [Mercado é difícil de superar], [Custo baixo; diversificação], [Segue o índice inclusive nas quedas],
  [Ativo fundamentalista], [Há ineficiências corrigíveis pela análise], [Potencial de alfa], [Custo; risco de erro],
  [Fatores sistemáticos], [Prêmios persistem], [Transparência; custo moderado], [Prêmios variam; ciclos longos de baixo desempenho],
  [Negociação ativa (curto prazo)], [Preços reagem a informação com atraso], [Possível ganho tático], [Custos altos; muitos perdem],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Ignorar spread, impacto e taxas ao avaliar o resultado de uma operação.
2. Usar ordem a mercado em ativos ilíquidos.
3. Achar que "comprar na véspera do dividendo" gera ganho.
4. Confiar em stops em horários de baixa liquidez sem entender o risco de gap.
5. Operar venda a descoberto sem entender o risco ilimitado e o recall.
6. Concluir que um fundo tem habilidade com base em poucos anos.
7. Desconsiderar custos na comparação entre ativo e passivo.
8. Acreditar que o preço de um ETF sempre é igual ao do índice (há tracking error e prêmio ou desconto).

*Casos-limite*
- *Leilões e fechamento:* o preço de fechamento pode ser definido por poucas ordens.
- *Gap de abertura:* o preço pode abrir distante do fechamento anterior, e o stop executa pior.
- *Ativos pouco líquidos:* o mesmo volume pode mover o preço por vários níveis.
- *Recall de aluguel:* o titular pode pedir as ações de volta, forçando o encerramento da venda a descoberto.
- *Mudanças de composição de índices:* geram fluxos de compra e venda de fundos indexados.
- *Fusão e incorporação:* podem alterar a negociação e a liquidez.

== Exercícios

*Nível 1 — Básico*
1. Bid de R\$ 19,98 e ask de R\$ 20,02: qual o spread relativo?
2. O que é prioridade preço-tempo?
3. Diferencie ordem a mercado e limitada.
4. Em quantos dias úteis as ações liquidam na B3?
5. O que é circuit breaker?
6. O que significa vender a descoberto?
7. Cite as três formas de eficiência de mercado.
8. Dê dois exemplos de fatores de retorno.

*Nível 2 — Intermediário*
9. No livro do capítulo, qual o preço médio de uma compra a mercado de 10.000 ações e o slippage em relação ao meio?
10. Dividendo de R\$ 0,50 sobre ação a R\$ 20: preço teórico na data ex.
11. ETF a R\$ 100,50 com cesta de R\$ 100,00: como funciona a arbitragem?
12. Retorno esperado em excesso com $beta = "1,1"$, $s = "0,3"$, $h = -"0,2"$ e prêmios de 6%, 2% e 3%.
13. Taxa de 0,2% (passivo) versus 1,5% (ativo): valor final de R\$ 100.000 em 20 anos com retorno de 10%.
14. Spread de um ativo com bid de R\$ 9,50 e ask de R\$ 10,00.
15. Ordem de R\$ 2 milhões em ativo com volume diário de R\$ 10 milhões: que fração do volume?
16. Qual o alfa bruto necessário para um gestor compensar uma taxa de 1,5% em relação a uma taxa passiva de 0,2%?

*Nível 3 — Avançado*
17. Explique por que o investidor ativo médio, antes de custos, obtém o retorno do mercado.
18. Discuta os prós e contras de ordens stop em dias de gap.
19. Como a HFT pode melhorar e piorar a liquidez?
20. Como o fim do pregão viva-voz mudou o mercado?
21. O que é tracking difference e como interpretar?
22. Por que fatores como valor e momentum podem desaparecer por longos períodos?

== Gabarito Comentado

*Nível 1*
1. $"0,04" / "20,00" = "0,20"\%$.
2. A ordem com melhor preço é executada primeiro; em preços iguais, quem chegou antes.
3. *A mercado:* executa já, ao preço disponível; *limitada:* só no preço definido ou melhor.
4. D+2.
5. Interrupção automática das negociações após queda muito forte (na B3, do Ibovespa).
6. Vender um ativo emprestado, apostando na queda, e recomprá-lo depois para devolvê-lo.
7. Fraca, semiforte e forte.
8. Tamanho (SMB), valor (HML), momentum, qualidade.

*Nível 2*
9. Preço médio $= "20,038"$; slippage $= "0,19"\%$.
10. $"20,00" - "0,50" = "R$" "19,50"$.
11. Vende-se o ETF (caro) e compra-se a cesta; o participante autorizado entrega a cesta para criar cotas novas, cobre a venda e captura R\$ 0,50 por cota, menos custos; isso reduz o prêmio.
12. $"1,1" times 6 + "0,3" times 2 - "0,2" times 3 = "6,6"\%$.
13. Passivo: R\$ 648.704; ativo: R\$ 511.205; diferença de R\$ 137.499.
14. $"0,50" / "9,75" = "5,1"\%$.
15. $2 / 10 = 20\%$ do volume diário.
16. $"1,5"\% - "0,2"\% = "1,3"$ ponto percentual ao ano.

*Nível 3*
17. Cada compra tem uma venda; a carteira agregada de todos os investidores é o mercado; logo, o retorno médio ponderado dos ativos é o do mercado; os custos, porém, reduzem o retorno líquido dos ativos.
18. *Prós:* limita perdas e impõe disciplina. *Contras:* pode disparar em picos e executar a preço pior (gap); a execução vira ordem a mercado.
19. Ao fornecerem ofertas, aumentam a liquidez e reduzem spreads em tempos normais; mas podem retirar ofertas em estresse, amplificando quedas.
20. A tecnologia reduziu custos, aumentou a velocidade e a transparência, e permitiu a negociação algorítmica.
21. É a diferença de retorno entre o ETF e o índice (inclui custos); espera-se algo próximo da taxa de administração; valores muito maiores indicam problemas.
22. Prêmios dependem de risco e de comportamento; quando muitos investidores os exploram ou o ambiente muda, o prêmio pode desaparecer por anos, e a estratégia sofre longos períodos de baixo desempenho.


== Bolsa, Balcão e a Infraestrutura Pós-Negociação

=== Onde os ativos são negociados

*Mercado de bolsa* é o ambiente centralizado, com regras de negociação, formação pública de preços e supervisão; no Brasil, a B3. O *mercado de balcão* abrange operações negociadas diretamente entre as partes (por exemplo, a maioria dos títulos privados de renda fixa e muitos derivativos), que podem ser *organizadas* (com sistema, regras e supervisão de uma entidade autorregulada) ou *não organizadas*. Em ambos os casos, as operações precisam ser *registradas* em infraestruturas autorizadas: no balcão, o registro serve para dar publicidade, evitar duplicidade e permitir a verificação do lastro. A distinção importa para o investidor porque *liquidez, transparência de preços e garantias* variam muito entre os ambientes.

=== Compensação, contraparte central e liquidação

Depois da negociação, vêm as etapas de *confirmação, compensação e liquidação*. A *câmara de compensação* atua como *contraparte central* (CCP): torna-se compradora de todo vendedor e vendedora de todo comprador, o que elimina o risco bilateral e permite a *compensação multilateral* (netting). Exemplo: A deve R\$ 100 a B, B deve R\$ 80 a C e C deve R\$ 60 a A: o fluxo bruto é de R\$ 240; após a compensação, A paga *R\$ 40* líquidos, B e C recebem *R\$ 20* cada, e o valor efetivamente movimentado cai a *R\$ 40*, apenas *16,7%* do bruto. Para cobrir o risco de inadimplência, a CCP exige *margens de garantia*, *fundos de liquidação* e, em último caso, usa seu patrimônio e mecanismos de mutualização. A *liquidação* das ações no Brasil ocorre em *D+2*, e a *custódia* é mantida em depositária central. A *entrega contra pagamento* (DvP) assegura que o ativo e o dinheiro sejam trocados ao mesmo tempo.

=== Por que isso importa

Falhas de *liquidação* ou de *registro* geram risco operacional e de crédito e foram uma das lições das crises. A estrutura de CCP concentra risco, e por isso é supervisionada (no Brasil, pelo Banco Central e pela CVM). Para o investidor, três perguntas práticas: *o ativo é registrado e custodiado em infraestrutura autorizada? Há contraparte central ou o risco é bilateral? Qual a margem e o prazo de liquidação?*

=== Tokenização

A *tokenização* representa direitos sobre ativos (recebíveis, imóveis, títulos) como registros digitais em redes compartilhadas, com a promessa de liquidação mais rápida, menor custo de conciliação e fracionamento. Os ganhos dependem de *regulação, interoperabilidade e segurança jurídica do registro*; o risco é confundir a *tecnologia* com a *qualidade do ativo*: um token é tão bom quanto o direito e o devedor que ele representa. Os projetos e regras brasileiros evoluem rapidamente; confira os normativos vigentes do Banco Central e da CVM.

== Por que Existe o Spread: Seleção Adversa e Spread Efetivo

=== O modelo de Glosten e Milgrom

Por que o formador de mercado cobra um spread, mesmo sem custos? Porque parte de quem negocia é *informada* (sabe mais que ele) e o formador perde ao negociar com ela. No modelo de Glosten e Milgrom, o valor do ativo é $V_H = 102$ ou $V_L = 98$, com igual probabilidade, e uma fração $mu$ dos negociadores é informada (compra se $V_H$ e vende se $V_L$); o restante compra ou vende ao acaso. Para o formador, o *ask* é o valor esperado condicionado a uma compra, e o *bid*, a uma venda. Com $mu = 20%$, a probabilidade de compra é de 0,6 se $V = V_H$ e 0,4 se $V = V_L$; logo, depois de uma compra, a probabilidade de $V_H$ é 0,6 e o *ask* é $"0,6" times 102 + "0,4" times 98 = "100,4"$; simetricamente, o *bid* é *99,6* e o spread é de *0,8*, igual a $mu (V_H - V_L) = "0,2" times 4$. Com $mu = 0$, o spread é zero; com 10%, *0,4*; com 40%, *1,6*. O spread cresce com a *fração de informados* e com a *incerteza sobre o valor*, e é por isso que *spreads se alargam em notícias, antes de resultados e em crises*.

=== Spread efetivo e spread realizado

O *spread efetivo* mede o custo pago por quem executa: $2 times |"preço" - "ponto médio"|$. O *spread realizado* desconta o movimento do preço depois do negócio: $2 times (P - M_(t+Delta))$ para uma compra. Se o ponto médio era 100, a compra ocorreu a 100,4 e, cinco minutos depois, o ponto médio é 100,1, o spread efetivo é de $2 times "0,4" = "0,8"$ e o realizado é de $2 times "0,3" = "0,6"$; a diferença de *0,2* é o *impacto no preço* (a informação que o negociador trouxe). Para o formador, o que sobra é o spread realizado, que remunera a atividade de oferecer liquidez; para o investidor, o spread efetivo é o custo real e deve ser somado a corretagem e impacto.

=== Implicações

Ordens grandes e informadas pagam mais; ordens pequenas e *desinformadas* são mais lucrativas para os formadores, e por isso corretoras de varejo às vezes direcionam ordens a locais que pagam por elas (prática regulada em vários países). Aprender a *quando negociar* (evitar o leilão de abertura em dias de notícias), *como negociar* (ordens limitadas) e *quanto negociar* (fatiar ordens) reduz o custo. Os números aqui são ilustrativos.

== Testando a Eficiência: Autocorrelação, Razão de Variância e Limites à Arbitragem

=== Preços seguem um passeio aleatório?

A *eficiência na forma fraca* diz que os retornos passados não ajudam a prever os futuros: os preços seguem, aproximadamente, um *passeio aleatório*. O teste mais simples é a *autocorrelação de primeira ordem* $rho_1$ dos retornos. Sob a hipótese nula, $rho_1$ tem desvio padrão de cerca de $1/sqrt(N)$ para $N$ observações. Com $N = 1.000$ dias e $rho_1 = "0,05"$, o erro padrão é de $"3,2"%$ e a estatística $t$ é de *1,6*: não rejeita a hipótese. Com $N = 2.500$ e $rho_1 = -"0,10"$, o erro padrão é de $2%$ e $t = -5$: *rejeita* (há reversão estatisticamente significativa). A *razão de variância* de dois períodos é $"VR"(2) = 1 + rho_1$: $"1,05"$ no primeiro caso e $"0,90"$ no segundo; valores abaixo de 1 indicam reversão e acima de 1, continuidade (momentum). Significância estatística, porém, *não é sinônimo de lucro*: o efeito pode ser pequeno demais para superar *custos de transação*.

=== Limites à arbitragem

Mesmo quando existe uma distorção de preço, explorá-la é arriscado e caro: é o que se chama de *limites à arbitragem*. Considere uma distorção de 2% que deve se fechar em 60 dias, explorada com compra de um ativo e venda a descoberto de outro. O ganho bruto de 2% equivale a cerca de *12,8% ao ano*. Descontando custos de execução de 0,5% e aluguel do ativo vendido a 3% ao ano (0,49% em 60 dias), o ganho líquido é de cerca de *1,0%* em 60 dias, ou *6,3% ao ano*. Pior, se a distorção *aumentar* 3 pontos percentuais antes de fechar, a operação perde cerca de *4,0%* (3% da marcação, 0,5% de custos e 0,49% de aluguel) e pode exigir *margem adicional* ou ser encerrada à força. Quem tem *capital limitado* e *horizonte curto* (fundos que sofrem resgates) pode ser obrigado a sair no pior momento: por isso distorções podem *persistir*.

=== Consequências para o investidor

A evidência favorece uma versão *moderada* da eficiência: preços incorporam informação rapidamente, e anomalias exploráveis são *difíceis*, *arriscadas* e *custosas* de capturar, o que explica por que a gestão ativa média, líquida de custos, tende a ficar abaixo do índice (como visto neste capítulo). A *disciplina de custos*, a *diversificação* e a *paciência* superam, para a maioria dos investidores, a tentativa de explorar distorções temporárias. Os números aqui são ilustrativos.

== Giro da Carteira e Custos: Quando o Alfa Bruto Não Sobrevive

=== A conta do giro

O *giro (turnover)* mede quanto da carteira é negociado por ano. Cada negociação ida e volta custa *spread*, *corretagem*, *impacto de mercado* e, se for o caso, *imposto*. Se uma estratégia gera *alfa bruto de 3,0% ao ano* e cada ciclo de compra e venda custa 0,4% do valor negociado, o alfa *líquido* é $"alfa bruto" - "giro" times "custo por ciclo"$:

#tabela(
  columns: (auto, auto, auto),
  header: ([Giro anual], [Custo anual], [Alfa líquido]),
  [50%], [0,20%], [2,80%],
  [100%], [0,40%], [2,60%],
  [200%], [0,80%], [2,20%],
  [400%], [1,60%], [1,40%],
  [800%], [3,20%], [-0,20%],
)

Com giro de 400% ao ano, o custo é de 1,6% e o alfa líquido ainda é de 1,4%, *positivo*, mas quase metade do alfa bruto já foi consumida. Com giro de 800% ao ano, o custo de 3,2% leva o alfa líquido a −0,2%, *negativo*. O *ponto de equilíbrio* é um giro de $750%$ ao ano; acima disso, a estratégia destrói valor para o investidor.

=== Implicações

Estratégias de *alta rotatividade* precisam de *alfa bruto muito alto* ou de *custos muito baixos* (por isso, só instituições com acesso direto, grandes volumes e tecnologia as executam com lucro). Investidores *individuais* tendem a ter giro alto e custo alto, o que ajuda a explicar por que *negociar muito reduz o retorno*. Fundos *passivos* (giro baixo) e estratégias de *fatores* de giro moderado (valor, qualidade) mantêm custos baixos. Antes de aderir a uma estratégia, estime *giro* e *custo por ciclo* e confira se o alfa esperado cobre ambos. Os números são ilustrativos.

== Risco de Horizonte: Perder Dinheiro em Ações Depende do Prazo

=== A conta

Suponha que as ações tenham retorno esperado de 10% ao ano e volatilidade de 20% (retornos log-normais, hipótese simplificadora). A tabela mostra, para vários horizontes, a *probabilidade de o retorno acumulado ser negativo*, o *5º percentil* (um mau resultado) e a *mediana*:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Anos], [Probabilidade de perda], [Retorno acumulado no 5º percentil], [Retorno acumulado mediano]),
  [1], [34,5%], [-22%], [8%],
  [3], [24,4%], [-28%], [27%],
  [5], [18,6%], [-29%], [49%],
  [10], [10,3%], [-21%], [123%],
  [20], [3,7%], [14%], [395%],
  [30], [1,4%], [82%], [1.002%],
)

=== O que mostram os números

A *probabilidade de perda* cai com o prazo (de 34,5% em 1 ano para 1,4% em 30 anos), mas o *intervalo de resultados se alarga*: em termos absolutos, o *pior caso* em valor (5º percentil) continua negativo por bastante tempo, e a dispersão entre o melhor e o pior desfecho em reais *cresce* com o horizonte. O retorno *anualizado* converge, mas a *riqueza final* não. Por isso, "ações são seguras no longo prazo" é uma afirmação sobre a *probabilidade* de perda e não sobre a *magnitude* do risco; um investidor que precisa do dinheiro em uma data específica ainda enfrenta *risco de sequência* e de *timing*. A alocação deve acompanhar o *prazo da meta*: dinheiro necessário em até 3 a 5 anos fica em ativos de baixo risco. Os números são ilustrativos e dependem de hipóteses.

== Estudo de Caso Resolvido: Executando uma Ordem Grande

*Situação.* Um gestor precisa comprar *R\$ 5 milhões* de uma ação cujo volume diário médio (ADV) é de *R\$ 25 milhões* (20% do volume diário) e com volatilidade diária de 2%.

*Passo 1 — Modelo de impacto.* Um modelo comum estima o custo de impacto como $"Custo" approx k times sigma times sqrt(Q / "ADV")$ com $k approx "0,1"$ (calibração ilustrativa). Executar tudo em *um dia*: $"0,1" times 2\% times sqrt("0,2") = "0,089"\%$, ou *R\$ 4.472* sobre R\$ 5 milhões, além do spread e das taxas.

*Passo 2 — Fatiando em 3 dias.* Com $Q / "ADV"$ de $"0,2" / 3 = "6,7"\%$ por dia: $"0,1" times 2\% times sqrt("0,067") = "0,052"\%$, ou *R\$ 2.582*: *redução de 42%* no custo de impacto. Em troca, o gestor assume *risco de preço* por três dias: o desvio-padrão do preço em 3 dias é de $2\% times sqrt(3) = "3,5"\%$, bem maior que a economia de 0,04 ponto. Se a ação sobe 3% durante a execução, o custo pode chegar a R\$ 150.000: *o risco de preço supera o ganho de reduzir o impacto*.

*Passo 3 — Escolha da estratégia.* Para ordens *informadas* (o gestor tem uma tese de curto prazo), executar rápido (_arrival price_) pode compensar. Para ordens *não informadas* (rebalanceamento), usar *VWAP* ou *TWAP*, *ordens limitadas*, *iceberg*, ou *leilão de fechamento*. A meta é minimizar *custo total = impacto + risco de preço + custo de oportunidade*.

*Passo 4 — Medindo.* Compare o *preço médio executado* ao preço de chegada (_implementation shortfall_) e ao VWAP do dia. Se o preço médio é R\$ 20,038 e o preço de chegada era R\$ 20,00, o *shortfall* é de $"0,19"\%$; custos de corretagem e emolumentos somam-se.

*Conclusão.* Negociar é uma decisão de *custo*: reduzir impacto exige tempo, e tempo gera risco; a melhor estratégia depende do *motivo da ordem*.

== Resumo e Leituras Recomendadas

#checklist[
  - O livro de ofertas e a prioridade preço-tempo determinam o preço; spread e impacto são custos reais.
  - Ordem a mercado garante execução, não preço; limitada garante preço, não execução; stops têm risco de gap.
  - Ações liquidam em D+2 com contraparte central; aluguel de ativos viabiliza a venda a descoberto, com risco ilimitado.
  - Eficiência é relativa; fatores (mercado, tamanho, valor, momentum, qualidade) explicam retornos médios, mas variam.
  - Gestão ativa precisa superar custos; a maioria não supera o índice no longo prazo.
]

*Leituras recomendadas*
- HARRIS, Larry. _Trading and Exchanges_. Oxford University Press.
- FAMA, Eugene. "Efficient Capital Markets" (1970).
- FAMA, Eugene; FRENCH, Kenneth. "Common Risk Factors in the Returns on Stocks and Bonds" (1993).
- SHARPE, William. "The Arithmetic of Active Management" (1991).
- Portais: B3 (regulamentos e manuais de negociação), CVM e ANBIMA.


= Análise Técnica e Operações em Bolsa

#objetivos(
  [Ler candles, tendências, suportes e resistências e calcular médias móveis, IFR, MACD e bandas de Bollinger.],
  [Executar operações com tipos de ordem adequados e dimensionar posições pelo risco (stop, alvo e relação risco/retorno).],
  [Avaliar uma estratégia por expectativa matemática, Kelly, drawdown e risco de ruína, e reconhecer vieses de backtest.],
  [Entender custos, tributação e riscos de day trade, swing trade e operações alavancadas.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Conceitos, normas e dados citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Este capítulo é educacional, *não é recomendação de compra ou venda*; a análise técnica não garante resultados e a evidência sobre sua eficácia é mista.
]

== Contexto e Conceitos

=== O que é e para que existe

A *análise técnica (ou gráfica)* estuda o comportamento histórico de *preços e volumes* para identificar tendências, padrões e pontos de entrada e saída. Parte de três ideias: o preço *incorpora todas as informações*, os preços se movem em *tendências*, e a *história tende a se repetir* por causa do comportamento humano. É muito usada em operações de curto prazo (swing e day trade) e na gestão de risco de entradas e saídas, mesmo por investidores fundamentalistas.

=== Como surgiu

Os primeiros registros são os *gráficos de velas* usados por comerciantes de arroz no Japão (séc. XVIII, atribuídos a Munehisa Homma). *Charles Dow* (fim do séc. XIX) formulou a *Teoria de Dow*, base da análise de tendências; *Ralph Elliott* (1930s) propôs as ondas; *Welles Wilder* (1978) criou o IFR (RSI) e o ATR; *John Bollinger* e *Gerald Appel* (MACD) popularizaram as bandas e o oscilador. O avanço computacional levou ao *trading sistemático* e ao *backtesting*.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Candle (vela)], [Abertura, máxima, mínima e fechamento de um período],
  [Corpo e sombra (pavio)], [Distância entre abertura e fechamento; extremos do período],
  [Tendência de alta, baixa e lateral], [Topos e fundos ascendentes, descendentes ou estáveis],
  [Suporte e resistência], [Níveis onde a queda ou a alta tende a parar],
  [Rompimento (breakout) e falso rompimento], [Superar um nível; reverter após o rompimento],
  [Média móvel simples e exponencial], [Média dos últimos $n$ preços; média com peso maior aos recentes],
  [IFR (RSI)], [Oscilador de 0 a 100 de força relativa],
  [MACD], [Diferença entre médias exponenciais de 12 e 26 períodos e sua linha de sinal],
  [Bandas de Bollinger], [Média móvel mais e menos 2 desvios-padrão],
  [ATR], [Amplitude média verdadeira; mede a volatilidade],
  [Volume e OBV], [Quantidade negociada e volume acumulado direcional],
  [Stop loss e stop gain], [Ordens para limitar perda e realizar ganho],
  [Alvo e relação risco/retorno], [Preço de saída esperado; razão ganho potencial ÷ perda],
  [Day trade, swing trade, position], [Mesmo dia; dias a semanas; meses a anos],
  [Alavancagem e margem], [Operar acima do capital; garantia exigida],
  [Expectativa matemática], [Resultado médio esperado por operação],
  [Drawdown e risco de ruína], [Queda máxima do capital; chance de perder o capital],
  [Backtest e overfitting], [Teste histórico; ajuste excessivo aos dados passados],
)

== Mecânica Detalhada

=== Gráficos de candlestick

#let candle-diagram() = {
  let verde = rgb("#2F855A")
  let verm = rgb("#C53030")
  let desenha(x, cor, nome, topo, base) = {
    place(top + left, dx: x, dy: 0.3cm, line(start: (0pt, 0pt), end: (0pt, 3.7cm), stroke: 1.3pt + cor))
    place(top + left, dx: x - 0.6cm, dy: 1.0cm, rect(width: 1.2cm, height: 2.0cm, fill: cor, stroke: none))
    for it in ((0.3cm, "Máxima"), (1.0cm, topo), (3.0cm, base), (4.0cm, "Mínima")) {
      place(top + left, dx: x + 0.9cm, dy: it.at(0) - 0.17cm, text(size: 8.5pt, it.at(1)))
    }
    place(top + left, dx: x - 1.6cm, dy: 4.35cm, box(width: 3.2cm, align(center, text(size: 9pt, weight: "bold", fill: cor, nome))))
  }
  align(center, box(width: 12cm, height: 5cm, {
    desenha(2.6cm, verde, "Candle de alta", "Fechamento", "Abertura")
    desenha(8.6cm, verm, "Candle de baixa", "Abertura", "Fechamento")
  }))
}

#figure(
  candle-diagram(),
  caption: [Anatomia de um candle. Em um candle de alta, o preço fecha acima da abertura; no de baixa, abaixo.],
  supplement: [Figura],
)

*Padrões de candles frequentes:* *doji* (abertura e fechamento quase iguais: indecisão), *martelo* (corpo pequeno com longa sombra inferior: possível reversão de alta), *engolfo* (corpo que "engole" o anterior: reversão), *estrela cadente* e *marubozu* (corpo grande sem sombras: força). São *probabilidades*, não previsões.

=== Tendência, suporte e resistência

A *tendência de alta* tem topos e fundos cada vez mais altos; a de baixa, o contrário; a *lateral* oscila em um intervalo. *Suportes* e *resistências* são níveis onde o preço reagiu várias vezes; quando rompidos, tendem a trocar de papel (um suporte rompido vira resistência). *Linhas de tendência* e *canais* ajudam a visualizar. *Padrões gráficos:* triângulos, bandeiras, retângulos, ombro-cabeça-ombro e topos e fundos duplos.

=== Indicadores

- *Médias móveis:* a simples (MMS) pesa igualmente; a exponencial (MME) usa $alpha = 2 / (n + 1)$ e reage mais rápido. *Cruzamentos* de médias (curta acima da longa) são usados como sinal de tendência.
- *IFR:* acima de 70, sobrecompra; abaixo de 30, sobrevenda.
- *MACD:* $"MACD" = "MME"_(12) - "MME"_(26)$, com sinal de 9 períodos; cruzamentos indicam mudanças de momento.
- *Bandas de Bollinger:* média de 20 períodos mais e menos dois desvios-padrão; bandas estreitas sugerem baixa volatilidade.
- *ATR:* média da amplitude real; serve para definir stops proporcionais à volatilidade.
- *Volume e OBV:* confirmam movimentos; rompimentos com volume alto são mais confiáveis.

=== Tipos de ordem e execução

- *A mercado e limitada:* ver o capítulo de Microestrutura.
- *Stop loss (venda se o preço cair a X) e stop gain:* automatizam a disciplina; *stop móvel (trailing)* acompanha o preço.
- *Ordem casada (OCO):* uma execução cancela a outra (stop e alvo).
- *Day trade versus swing trade:* o day trade encerra a posição no mesmo dia; swing, em dias ou semanas.
- *Alavancagem:* em futuros e opções, a margem exigida é uma fração da exposição.

=== Tributação de operações (visão geral)

Swing trade em ações: 15% sobre o lucro, com isenção para vendas mensais até R\$ 20 mil; day trade: 20%, sem isenção; IRRF de 0,005% sobre as vendas (swing) e 1% sobre o lucro (day trade), como antecipação. Prejuízos podem ser compensados dentro do mesmo grupo de operação (ver o capítulo de Tributação).

=== Evidências sobre a análise técnica

Estudos acadêmicos encontram *momentum* e *reversão* em alguns horizontes, mas muitos padrões gráficos perdem o efeito após custos; a *maioria dos day traders perde dinheiro* em estudos com dados de corretoras (inclusive no Brasil, em levantamentos sobre day trade em futuros). O valor prático da análise técnica está mais em *gestão de risco e execução* do que em previsão.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou fonte (a conferir)]),
  [Regras de negociação e ordens], [Regulamentos da B3, aprovados pela CVM],
  [Tributação de renda variável], [Lei 11.033/2004, IN RFB 1.585/2015],
  [Manipulação de mercado], [Lei 6.385/1976 e normas da CVM],
  [Adequação do investidor], [Resolução CVM 30],
)

== Matemática da Análise Técnica

=== Médias móveis

$ "MMS"_n = (1 / n) sum_(i=0)^(n-1) P_(t-i) #h(2em) "MME"_t = alpha P_t + (1 - alpha) "MME"_(t-1) #h(2em) alpha = 2 / (n + 1) $
Fechamentos: 10, 12, 11, 13, 14: $"MMS"_3 = (11 + 13 + 14) / 3 = "12,67"$. Para $n = 5$, $alpha = 1 / 3$: a MME dá peso de um terço ao preço do dia.

#figure(
  {
    let pr = (20.0, 20.3, 20.1, 20.5, 20.8, 20.6, 21.0, 21.3, 21.1, 21.6, 21.4, 21.0, 20.7, 20.9, 20.4, 20.2, 20.5, 20.1, 19.8, 20.0)
    let n = pr.len()
    graf-linhas(
      series: (
        ([Preço de fechamento], rgb("#2B6CB0"), range(0, n).map(i => (i + 1, pr.at(i)))),
        ([Média móvel simples de 5 dias], rgb("#C53030"), range(4, n).map(i => (i + 1, pr.slice(i - 4, i + 1).sum() / 5))),
      ),
      xmin: 1, xmax: 20, ymin: 19.5, ymax: 21.5,
      xticks: range(1, 21, step: 3).map(v => (v, str(v))),
      yticks: ((19.5, "19,5"), (20.0, "20,0"), (20.5, "20,5"), (21.0, "21,0"), (21.5, "21,5")),
      xlabel: [Dia],
      ylabel: [Preço (R\$)],
    )
  },
  caption: [Preço e média móvel de 5 dias. A média *suaviza* o preço e *atrasa* os sinais; quando o preço cruza a média para baixo, sinaliza perda de força.],
  supplement: [Figura],
)

=== IFR (RSI)

$ "IFR" = 100 - 100 / (1 + "RS") #h(2em) "RS" = "Ganho médio" / "Perda média" $
Com ganho médio de 1,2 e perda média de 0,8 em 14 períodos: $"RS" = "1,5"$ e $"IFR" = 100 - 100 / "2,5" = 60$.

=== Bandas de Bollinger e ATR

Com média de 20 dias de R\$ 20,00 e desvio-padrão de R\$ 0,50: bandas em $"20,00" plus.minus 2 times "0,50" = ["19,00"; "21,00"]$. Com ATR de R\$ 0,60, um stop a $2 times "ATR" = "1,20"$ abaixo da entrada se adapta à volatilidade.

=== Dimensionamento de posição pelo risco

$ "Quantidade" = ("Capital" times "Risco por operação") / ("Preço de entrada" - "Preço do stop") $
Capital de R\$ 50.000, risco de 1% (R\$ 500), entrada a R\$ 20,00, stop a R\$ 19,00: quantidade $= 500 / "1,00" = 500$ ações; alvo de R\$ 22,00 dá ganho potencial de R\$ 1.000: relação *risco/retorno de 1:2*.

=== Expectativa, Kelly e ruína

A *expectativa matemática* por operação, em unidades de risco $R$, é $E = p times G - (1 - p) times P$, com $p$ a taxa de acerto, $G$ o ganho médio e $P$ a perda média. Com acerto de 40%, ganho médio de $3 R$ e perda média de $1 R$: $E = "0,4" times 3 - "0,6" times 1 = +"0,6" R$ por operação: positiva, mesmo errando 60% das vezes. O *critério de Kelly* sugere apostar a fração $f^* = p - (1 - p) / b$, com $b = G / P$: $f^* = "0,4" - "0,6" / 3 = 20\%$ do capital; na prática, usa-se uma fração (por exemplo, metade) para reduzir a volatilidade. O *risco de ruína* cresce quando o tamanho da posição é grande: 10 perdas seguidas de 1% reduzem o capital em $1 - "0,99"^(10) = "9,6"\%$; de 10%, em $65\%$.

=== Custos e break-even

Para uma operação de ida e volta com custos de 0,10% (corretagem e emolumentos) e spread de 0,20%, o preço precisa mover 0,30% para empatar. Com 250 operações por ano, o custo acumulado chega a $250 times "0,30"\% = 75\%$ do capital: o custo é um adversário constante no day trade.

=== Backtest e overfitting

Se uma estratégia é testada com $k$ variações de parâmetros e seleciona-se a melhor, a chance de uma estratégia sem valor parecer boa por acaso cresce com $k$. Com 100 parâmetros testados e nível de significância de 5%, espera-se 5 "falsos positivos". É preciso *validar fora da amostra*, ajustar por múltiplos testes e incluir custos realistas.

== Exemplos Graduados

=== Nível 1 — Média móvel e sinal

Preços de fechamento: 20,0; 20,3; 20,1; 20,5; 20,8. A média móvel simples de 5 dias é $("20,0" + "20,3" + "20,1" + "20,5" + "20,8") / 5 = "20,34"$. O preço (20,8) está acima da média, o que indica tendência de curto prazo de alta. Se amanhã cair abaixo da média, o sinal é de enfraquecimento.

=== Nível 2 — Plano de operação

Capital de R\$ 50.000; risco de 1% por operação. Compra a R\$ 20,00 com stop em R\$ 19,00 e alvo em R\$ 22,00: tamanho de 500 ações; risco de R\$ 500; ganho de R\$ 1.000 (1:2). Custos de R\$ 20; o ganho líquido, se o alvo for atingido, é de R\$ 980; a perda líquida no stop, de R\$ 520. Se o acerto histórico é de 40%, a expectativa é de $"0,4" times 980 - "0,6" times 520 = +80$ por operação.

=== Nível 3 — Avaliação de uma estratégia

Uma estratégia de cruzamento de médias teve 100 operações: 38 vencedoras (ganho médio de R\$ 900) e 62 perdedoras (perda média de R\$ 450). Expectativa $= "0,38" times 900 - "0,62" times 450 = 342 - 279 = +63$ por operação antes de custos; descontados os custos de R\$ 40, $+23$. O *drawdown máximo* foi de 18%. Com 100 operações, o intervalo de confiança da expectativa é amplo; um teste fora da amostra e a análise de sensibilidade a custos são necessários antes de usar capital real.

=== Nível 4 — Day trade alavancado: um cenário de risco

Um operador com R\$ 20.000 de capital opera mini contratos de índice com alavancagem de 10 vezes (exposição de R\$ 200.000). Uma queda de 2% do índice causa perda de R\$ 4.000 (20% do capital). Duas quedas seguidas de 2% reduzem o capital a R\$ 12.000 (−40%) e exigem recuperação de 67%. Se o IR de 20% sobre lucros do day trade é cobrado sem compensação de prejuízos entre tipos, o resultado líquido é ainda pior. *Alavancagem aumenta o risco de ruína.*

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Japão, séc. XVIII], [Os candles nasceram no mercado de arroz de Osaka], [A leitura de preços tem origem prática e antiga],
  [EUA, 1987 e 2010], [Quedas abruptas ("Black Monday" e "Flash Crash") revelaram os limites de stops e de liquidez], [Stops podem executar longe do preço esperado],
  [EUA, 2021 — GameStop], [Movimentos coordenados em redes sociais geraram volatilidade extrema], [Padrões técnicos não valem em eventos extremos],
  [Brasil, 2017 — JBS e circuit breakers], [Queda forte em 18 de maio, com interrupção do pregão na B3], [Gaps e circuit breakers],
  [Brasil, Estudos sobre day trade em futuros], [Levantamentos indicaram que a grande maioria dos operadores perde dinheiro, especialmente os que persistem por longos períodos], [Estatisticamente, o day trade é difícil],
  [Mundo, 1998 — LTCM], [A confiança em modelos e a alavancagem causaram a quase falência], [Risco de ruína e alavancagem],
  [Mundo, 1990–2020 — Estudos de momentum], [Séries de pesquisa documentaram momentum em ações e em outras classes], [Tendências existem, mas com reversões abruptas],
  [Brasil, 2020 — Pandemia], [Tendência de queda muito forte seguida de recuperação em formato de V], [Mudanças de regime invalidam sinais anteriores],
)

Os resumos acima são fatos amplamente noticiados ou resultados de estudos; confirme em fontes primárias.

== Comparativos e Quando Usar Cada Ferramenta

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Indicador], [O que mostra], [Limite], [Uso típico]),
  [Média móvel], [Tendência e suavização], [Atraso nos sinais], [Direção e suporte dinâmico],
  [IFR], [Sobrecompra e sobrevenda], [Pode ficar sobrecomprado por muito tempo], [Mercados laterais],
  [MACD], [Momento e cruzamentos], [Atraso; falsos sinais em lateralidade], [Mercados em tendência],
  [Bollinger], [Volatilidade e extremos], [Não indica direção], [Stops e rompimentos],
  [Volume e OBV], [Confirmação de movimentos], [Dados imperfeitos em alguns mercados], [Validação de rompimentos],
  [ATR], [Volatilidade], [Não indica direção], [Tamanho de stop e posição],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Estilo], [Horizonte], [Custos e risco], [Perfil]),
  [Buy and hold], [Anos], [Baixo giro, risco de mercado], [Investidor de longo prazo],
  [Position], [Meses], [Moderado], [Seguidor de tendências],
  [Swing trade], [Dias a semanas], [Custos moderados; risco de gaps], [Operador com tempo para acompanhar],
  [Day trade], [Mesmo dia], [Custos altos, alavancagem, IR de 20%], [Operador profissional ou muito experiente],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Tratar padrões gráficos como previsões certas.
2. Operar sem stop e sem tamanho de posição definido.
3. Alavancar demais, expondo-se à ruína.
4. Usar muitos indicadores correlacionados e "confirmar" qualquer visão.
5. Overfitting e backtests sem custos e sem validação fora da amostra.
6. Ignorar custos, spread e tributação.
7. Mudar de estratégia a cada sequência de perdas.
8. Misturar investimento de longo prazo com operações de curto prazo sem separar capital e regras.

*Casos-limite*
- *Gaps:* o preço abre longe do fechamento anterior; o stop executa a um preço pior.
- *Falsos rompimentos:* o preço supera o nível e reverte.
- *Ativos pouco líquidos:* o spread e o impacto tornam a análise técnica pouco útil.
- *Ajuste de gráficos por proventos:* gráficos sem ajuste mostram quedas falsas.
- *Mudanças de regime:* sinais que funcionaram em uma tendência falham em lateralização.
- *Horário de pregão e leilões:* movimentos na abertura e no fechamento podem distorcer indicadores.

== Exercícios

*Nível 1 — Básico*
1. O que é um candle de alta e um de baixo?
2. Calcule a média móvel simples de 3 dias para 10, 12, 11, 13, 14.
3. O que indicam IFR acima de 70 e abaixo de 30?
4. O que é suporte e o que é resistência?
5. Diferencie stop loss e stop gain.
6. Qual o IR sobre o lucro de day trade e de swing trade?
7. O que é overfitting?
8. O que significa relação risco/retorno de 1:2?

*Nível 2 — Intermediário*
9. Capital de R\$ 50.000, risco de 1%, entrada a R\$ 20,00 e stop a R\$ 19,00: tamanho da posição e ganho no alvo de R\$ 22,00.
10. Calcule o IFR com ganho médio de 1,2 e perda média de 0,8.
11. Bandas de Bollinger com média de R\$ 20,00 e desvio-padrão de R\$ 0,50.
12. Expectativa com acerto de 40%, ganho de 3R e perda de 1R.
13. Kelly para $p = "0,4"$ e $b = 3$.
14. 10 perdas seguidas de 1% e de 10%: perda do capital.
15. Custo acumulado de 250 operações com custo de 0,30% por ida e volta.
16. $alpha$ da MME de 9 períodos.

*Nível 3 — Avançado*
17. Uma estratégia tem 38 vencedoras (ganho médio R\$ 900) e 62 perdedoras (perda média R\$ 450). Expectativa por operação e após custos de R\$ 40.
18. Discuta os riscos da alavancagem de 10 vezes no day trade.
19. Calcule o tamanho de posição com ATR de R\$ 0,60 e stop a 2 ATR, capital de R\$ 50.000 e risco de 1%.
20. Mostre por que testar 100 parâmetros gera falsos positivos.
21. Em um gap de abertura de −3% passando por um stop, que ordem é executada e a que preço?
22. Compare análise técnica e fundamentalista como complementares.

== Gabarito Comentado

*Nível 1*
1. *Alta:* fechamento acima da abertura; *baixa:* abaixo.
2. $(11 + 13 + 14) / 3 = "12,67"$.
3. Acima de 70, sobrecompra; abaixo de 30, sobrevenda.
4. *Suporte:* nível em que a queda tende a parar; *resistência:* nível em que a alta tende a encontrar dificuldade.
5. *Stop loss:* limita perdas; *stop gain:* realiza ganhos em um alvo.
6. *Swing:* 15% (com isenção de vendas até R\$ 20 mil em ações); *day trade:* 20%.
7. Ajustar demais um modelo aos dados passados, de modo que não funcione fora da amostra.
8. O ganho potencial é o dobro da perda potencial.

*Nível 2*
9. $500 / "1,00" = 500$ ações; ganho de $500 times 2 = "R$" 1.000$.
10. $"RS" = "1,5"$; $"IFR" = 60$.
11. $["19,00"; "21,00"]$.
12. $"0,4" times 3 - "0,6" times 1 = +"0,6" R$.
13. $"0,4" - "0,6" / 3 = 20\%$.
14. 1%: $"9,6"\%$; 10%: $65\%$.
15. $250 times "0,30"\% = 75\%$.
16. $2 / (9 + 1) = "0,2"$.

*Nível 3*
17. $"0,38" times 900 - "0,62" times 450 = 63$; após custos: $23$.
18. Perdas aceleradas; chamada de margem; necessidade de recuperação elevada; maior probabilidade de ruína; efeito psicológico.
19. Stop de R\$ 1,20; quantidade $= 500 / "1,20" approx 416$ ações.
20. Se cada teste tem 5% de chance de falso positivo, esperam-se $"0,05" times 100 = 5$ falsos positivos entre 100 testes; a melhor estratégia escolhida pode ser apenas sorte.
21. A ordem de stop vira ordem a mercado e executa na abertura, a um preço pior que o stop (perda maior que a planejada).
22. A fundamentalista indica *o que* comprar e a que preço; a técnica ajuda no *quando* e no controle de risco; muitos investidores combinam as duas, sem esperar previsões perfeitas.


== Múltiplos Testes: Por que Quase Toda Estratégia Parece Boa no Passado

=== O problema da escolha entre muitas hipóteses

Quem testa dezenas de combinações de indicadores, parâmetros e ativos quase sempre encontra algo que "funciona" nos dados passados, mesmo que os preços fossem puro ruído. Com um nível de significância de 5% por teste, a probabilidade de ao menos um falso positivo em $N$ testes independentes é $ 1 - "0,95"^N $. Com 100 testes, ela é de *99,4%*, e espera-se cerca de *5 falsos positivos* mesmo que nenhuma estratégia tenha vantagem real.

=== Correção de Bonferroni

A correção mais simples exige, em cada teste, o nível $alpha / N$. Para manter 5% de erro global em 100 testes, cada teste precisa ser significativo a *0,05%*. A correção é conservadora (reduz também os acertos verdadeiros), mas dá a ordem de grandeza do rigor necessário quando se testa muito: o que parece significativo isoladamente deixa de ser quando se contam todos os testes feitos, inclusive os descartados em silêncio.

=== O melhor Sharpe do acaso

Se $N$ estratégias sem vantagem são testadas em $T$ anos, o índice de Sharpe anualizado estimado de cada uma tem desvio de cerca de $1/sqrt(T)$ em torno de zero, e o *máximo* esperado entre elas cresce com $N$ e fica abaixo do limite $ sqrt(2 ln N) / sqrt(T) $. Com $T = 5$ anos: entre 10 estratégias, independentes, o melhor Sharpe esperado por puro acaso é cerca de *0,69*; entre 100, cerca de *1,12*; entre 1.000, cerca de *1,45*. Portanto um Sharpe de 1,12 em 5 anos, obtido depois de testar 100 variações, é o que o acaso entrega; mesmo 1,36 ainda teria cerca de 11% de chance de surgir por sorte. Já um Sharpe de 0,5 de uma regra única, definida antes dos dados, tem estatística t de $"0,5" times sqrt(5) = "1,12"$, também insuficiente para concluir algo; e um Sharpe de 0,8 tem t de $"0,8" times sqrt(5) = "1,79"$, ainda abaixo de 2.

=== Boas práticas de validação

Registrar *todas* as hipóteses testadas; separar dados de *desenvolvimento* e de *validação fora da amostra* e usar este último uma única vez; exigir *lógica econômica* prévia para a regra; incluir *custos, impostos, slippage e liquidez*; testar em *outros ativos e períodos* (robustez); e desconfiar de curvas de capital suaves demais. Uma estratégia que só funciona com um conjunto estreito de parâmetros provavelmente está ajustada ao passado, não capturando um efeito persistente.

== Indicadores Complementares: Estocástico, OBV, VWAP e Retrações de Fibonacci

=== Oscilador estocástico

O *estocástico* compara o fechamento com a faixa de preços de um período (em geral 14 sessões): $ %K = (C - L_n) / (H_n - L_n) times 100 $, em que $C$ é o último fechamento, $L_n$ a mínima e $H_n$ a máxima do período. Com fechamento de R\$ 48, mínima de R\$ 40 e máxima de R\$ 60, $%K = (48 - 40)/(60 - 40) times 100 = 40$. A linha $%D$ é a média móvel de $%K$ (em geral 3 períodos); com $%K$ de 40, 55 e 70, $%D = 55$. Leituras acima de 80 sugerem *sobrecompra* e abaixo de 20, *sobrevenda*, mas, em tendência forte, o indicador pode permanecer nesses extremos por muito tempo; por isso é usado com outros sinais e com cuidado.

=== Volume: OBV e VWAP

O *OBV (on-balance volume)* acumula o volume: soma-o nos dias de alta do fechamento e o subtrai nos dias de queda. Com fechamentos de 10; 10,2; 10,1; 10,4; 10,3 e volumes de 100; 150; 120; 200; 90, o OBV evolui por $0; +150; -120; +200; -90$, com acumulado de $0; 150; 30; 230; 140$. Uma *divergência* entre o preço (novas máximas) e o OBV (sem novas máximas) sinaliza fraqueza da alta, embora não seja uma regra infalível. O *VWAP* (preço médio ponderado pelo volume) é $ "VWAP" = sum p_i v_i / sum v_i $: com negócios de 1.000 a R\$ 20,00, 3.000 a R\$ 20,10 e 2.000 a R\$ 19,90, o VWAP é de *R\$ 20,0167*. Investidores institucionais usam o VWAP como *referência de execução*: comprar abaixo do VWAP do dia indica execução melhor que a média, o que se relaciona com custos de transação (veja o capítulo 20 sobre microestrutura).

=== Retrações de Fibonacci

Os praticantes aplicam *razões de Fibonacci* para marcar possíveis níveis de suporte e resistência após um movimento. Em uma alta de R\$ 20 a R\$ 30, as retrações de 23,6%, 38,2%, 50%, 61,8% e 78,6% correspondem a *R\$ 27,64; R\$ 26,18; R\$ 25,00; R\$ 23,82* e *R\$ 22,14*. A *evidência empírica* de que esses níveis têm poder preditivo é fraca; muitos analistas os usam como referência psicológica ou de gestão de risco (onde posicionar um stop), e não como previsão. Como em todo indicador, a validação com dados fora da amostra e a atenção ao viés de seleção são essenciais (veja a seção sobre múltiplos testes).

== Diário de Operações: R-Múltiplos, Fator de Lucro e a Incerteza da Amostra

=== Medir cada operação em unidades de risco

Cada operação tem um *risco inicial* (a distância da entrada ao stop, vezes a quantidade), chamado *1R*. O resultado em *R-múltiplos* é o lucro ou prejuízo dividido por esse risco, o que permite comparar operações de tamanhos diferentes. Considere dez operações com resultados de $+"2,5"R; -1R; -1R; +3R; -1R; -1R; +"1,5"R; -1R; +4R; -1R$. A *taxa de acerto* é de 40% (4 ganhos em 10); o ganho médio é de $11/4 = "2,75"R$ e a perda média, $-1R$; a *expectativa* por operação é $5/10 = "0,5"R$; e o *fator de lucro* (soma dos ganhos dividida pela soma das perdas) é $11/6 = "1,83"$. Com risco de 1% do capital por operação, o capital termina em cerca de *1,049* (+4,9%) e o *maior recuo* ao longo da sequência é de cerca de *2%*.

=== A amostra é pequena demais

Dez operações *não dizem quase nada*. O desvio padrão dos resultados é de cerca de $"2,0"R$, o erro padrão da expectativa é de $"2,0" / sqrt(10) approx "0,64"R$, e a estatística $t$ é de cerca de $"0,5" / "0,64" = "0,78"$, longe do 2 que seria necessário para confiar. Uma expectativa de $+"0,5"R$ medida em dez operações é *indistinguível de zero*; são necessárias *dezenas a centenas de operações* para estimar a expectativa com alguma segurança, e mesmo assim o mercado muda. Por isso o diário deve registrar *todas* as operações (inclusive as ruins), com *motivo de entrada*, *saída*, *R-múltiplo* e *erros de execução*, e a avaliação deve ser periódica e honesta.

=== Boas práticas do diário

Separar *erros de processo* (não seguiu o plano) de *erros de resultado* (seguiu o plano e perdeu: faz parte). Revisar *por tipo de setup*, *horário*, *custo* e *emoção* (excesso de confiança depois de ganhos, vingança depois de perdas). Comparar o resultado com o de uma *estratégia passiva* e com os custos e impostos. O objetivo é *sobreviver para ter uma amostra grande*, e os números aqui são ilustrativos.

== Médias Móveis em Detalhe: Defasagem, Suavização e Sinais Falsos

=== Defasagem de uma média móvel simples

A média móvel simples (MMS) de $n$ períodos *atrasa* o preço, em média, $(n - 1)/2$ períodos: ela só "enxerga" a mudança de tendência depois que ela já ocorreu. A média móvel exponencial (MME) dá mais peso ao presente, com fator $alpha = 2 / (n + 1)$, e o peso do dado de $k$ períodos atrás é $alpha (1 - alpha)^k$. A tabela resume, para vários prazos:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Períodos $n$], [Defasagem da MMS (períodos)], [$alpha$ da MME], [Peso das 5 últimas observações na MME]),
  [5], [2,0], [0,333], [87%],
  [10], [4,5], [0,182], [63%],
  [20], [9,5], [0,095], [39%],
  [50], [24,5], [0,039], [18%],
  [200], [99,5], [0,010], [5%],
)

=== O dilema da escolha do prazo

*Médias curtas* reagem rápido, mas geram *muitos sinais falsos* (cruzamentos em mercado lateral, o *whipsaw*), com custos de transação; *médias longas* filtram o ruído, mas *chegam tarde*, e uma parte do movimento já foi perdida na hora do sinal. Em um mercado que *tende* (sobe ou desce de forma persistente), cruzamentos de médias podem capturar parte do movimento; em um mercado *lateral*, geram perdas sucessivas pequenas. Por isso as regras com médias móveis têm *baixa taxa de acerto* e dependem de *poucos ganhos grandes* para compensar (veja o diário de operações e o teste de múltiplas hipóteses neste capítulo).

=== Cuidados

Testar o prazo ótimo em dados passados quase sempre produz uma *combinação sobreajustada*; o desempenho futuro tende a ser pior. Compare com a estratégia de *comprar e manter*, desconte *custos e impostos* e valide *fora da amostra*. Os números da tabela são resultados de fórmulas e não indicam desempenho de qualquer estratégia.

== Pontos de Pivô: Suportes e Resistências Calculados

=== A fórmula clássica

Os *pontos de pivô* usam a máxima ($H$), a mínima ($L$) e o fechamento ($C$) do período anterior para projetar *níveis de referência* para o período seguinte: $ P = (H + L + C) / 3 $, $ R_1 = 2P - L $, $ S_1 = 2P - H $, $ R_2 = P + (H - L) $ e $ S_2 = P - (H - L) $. Com $H$ = R\$ 52,00, $L$ = R\$ 48,00 e $C$ = R\$ 50,00, o pivô é $P$ = R\$ 50,00; os suportes são $S_1$ = R\$ 48,00 e $S_2$ = R\$ 46,00, e as resistências, $R_1$ = R\$ 52,00 e $R_2$ = R\$ 54,00.

=== Como são usados

Operadores de curto prazo observam se o preço *fica acima ou abaixo do pivô* (viés de alta ou de baixa) e usam *suportes e resistências* como *referências de saída e de stop*, por exemplo posicionando o stop pouco abaixo de $S_1$ para uma compra no pivô, com alvo em $R_1$. A razão entre o *ganho potencial* ($R_1 - P$ = R\$ 2,00) e o *risco* ($P - S_1$ = R\$ 2,00) é de 1,0 para 1 neste exemplo, o que ilustra como esses níveis servem para *dimensionar a relação risco-retorno*. Como outros indicadores, os pivôs não têm *poder preditivo comprovado*: são *convenções* que muitos operadores observam, o que pode criar reações de curto prazo, mas não garantem resultado. Valide qualquer regra *fora da amostra* e inclua *custos* (veja as seções de múltiplos testes e do diário de operações). Os números são ilustrativos.

== Estudo de Caso Resolvido: Avaliando uma Estratégia por Expectativa

*Situação.* Um operador testa uma estratégia de rompimentos com *risco de 1% do capital por operação* (1R). Em 100 operações de backtest: *taxa de acerto de 40%*, ganho médio de *3R* e perda média de *1R* (já incluindo custos).

*Passo 1 — Expectativa.* $E = "0,4" times 3 - "0,6" times 1 = +"0,6" R$ por operação. Em 100 operações, $+60 R$, ou, com 1R = 1% do capital, aproximadamente $+60\%$ sem composição; com composição de 0,6% por operação: $"1,006"^(100) - 1 = "81,9"\%$.

*Passo 2 — Risco de sequência.* Com acerto de 40%, a chance de ter *5 perdas seguidas* é $"0,6"^5 = "7,8"\%$ em cada janela de 5 operações; cinco perdas de 1% reduzem o capital em $1 - "0,99"^5 = "4,9"\%$. Sequências de 10 perdas ($"0,6"^(10) = "0,6"\%$ por janela, mas ocorre com frequência em muitas operações) reduzem 9,6%. O *drawdown máximo* esperado deve ser calculado por simulação.

*Passo 3 — Robustez.* A estratégia só é crível se *(i)* a expectativa se mantiver *fora da amostra*; *(ii)* resistir a *custos maiores* (por exemplo, adicionar 0,1R de custo por operação reduz a expectativa a +0,5R); *(iii)* funcionar em *vários ativos e períodos*; *(iv)* o resultado não depender de *poucas operações* gigantes; *(v)* os parâmetros forem *estáveis* (pequenas mudanças não destroem o resultado).

*Passo 4 — Dimensionamento.* O critério de Kelly sugere arriscar $f^* = "0,4" - "0,6" / 3 = 20\%$ por operação, *muito acima* do que qualquer operador deve arriscar: por isso se usa uma *fração* (por exemplo, 1% a 2%), que reduz o drawdown e o risco de ruína.

*Conclusão.* Expectativa positiva não basta: exigem-se *amostra grande, validação, custos realistas e dimensionamento conservador*.

== Resumo e Leituras Recomendadas

#checklist[
  - Candles, tendência, suporte e resistência, médias móveis, IFR, MACD, Bollinger e ATR são as ferramentas básicas.
  - Dimensione a posição pelo risco: quantidade = capital × risco ÷ (entrada − stop).
  - Expectativa matemática e Kelly mostram se a estratégia vale a pena; alavancagem multiplica o risco de ruína.
  - Backtests exigem custos, validação fora da amostra e cuidado com overfitting.
  - A maioria dos day traders perde dinheiro; custos e tributação pesam.
]

*Leituras recomendadas*
- MURPHY, John. _Análise Técnica dos Mercados Financeiros_. Novatec/Editora.
- NISON, Steve. _Japanese Candlestick Charting Techniques_. Prentice Hall.
- WILDER, J. Welles. _New Concepts in Technical Trading Systems_ (1978).
- ELDER, Alexander. _Come Into My Trading Room_. Wiley.
- Portais: B3 (educação e regras de negociação) e CVM.


#heading(level: 1, numbering: none)[Parte IV — Prática: Tributação, Planejamento e Regulação] <parte>

= Tributação, Custos e Declaração de Imposto de Renda

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Capítulo completo.* Segue o molde de nove blocos. *A legislação tributária muda com frequência.* As regras abaixo vêm do meu conhecimento e *não foram conferidas em fontes oficiais nesta sessão*; sobretudo as mudanças recentes (Lei 14.754/2023 e a reforma da renda de 2025) devem ser confirmadas na Receita Federal antes de qualquer decisão ou declaração.
]

== Contexto e Conceitos

=== O que é e para que existe

O tributo sobre investimentos é o *preço que o Estado cobra* pela renda e pelos ganhos do capital. Ele importa porque o que fica é o retorno *líquido*: um produto que rende 100 com 22,5% de imposto entrega 77,5; outro que rende 92 sem imposto entrega 92. Entender a tributação é parte do cálculo do retorno, não um detalhe à parte.

Os tributos diretos sobre o investidor pessoa física são o *Imposto de Renda (IR)* e o *IOF*. O IR segue princípios como *legalidade* (só por lei), *anterioridade* (regra nova vale no exercício seguinte, em geral) e *capacidade contributiva*. Estudamos sempre quatro elementos: *fato gerador* (o que gera o imposto), *base de cálculo*, *alíquota* e *contribuinte e momento do pagamento*.

=== Como evoluiu

A tributação dos investimentos brasileiros passou por reformas: a *Lei 8.981/1995* e leis posteriores consolidaram as regras da renda variável; a *Lei 11.033/2004* criou a *tabela regressiva* da renda fixa e as isenções para pessoas físicas; a *Lei 11.053/2004* fez o mesmo para a previdência; as isenções de *LCI, LCA, CRI e CRA* nasceram nesse período; a *Lei 14.754/2023* reformou a tributação de fundos fechados, exclusivos e de investimentos no exterior; e uma *reforma da renda aprovada em 2025* alterou faixas de isenção e instituiu a retenção de 10% sobre dividendos acima de R\$ 50 mil por mês a partir de 2026 (Lei 15.270/2025); por fim, a *Lei 15.588/2026* instituiu a retenção de 5% sobre LCI, LCA, CRI, CRA e LIG emitidos a partir de 2027.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Fato gerador], [Situação que faz nascer a obrigação de pagar o tributo],
  [Base de cálculo], [Valor sobre o qual a alíquota incide (por exemplo, o rendimento ou o lucro)],
  [Alíquota], [Percentual aplicado à base],
  [Retenção na fonte], [Imposto retido pela instituição antes do pagamento ao investidor],
  [Tributação exclusiva ou definitiva], [Imposto retido na fonte que não entra no cálculo anual],
  [Antecipação], [Imposto retido que depois é compensado no ajuste anual],
  [Tabela regressiva], [Alíquotas que diminuem com o prazo de aplicação],
  [Tabela progressiva], [Alíquotas por faixa de renda; incide na declaração anual],
  [Ganho de capital], [Diferença positiva entre o preço de venda e o custo de aquisição],
  [Custo médio e custo de aquisição], [Média ponderada do que foi pago pelos ativos],
  [Isenção], [Dispensa legal do pagamento],
  [IRRF, "dedo-duro"], [Imposto retido na fonte em operações de bolsa, como antecipação e controle],
  [DARF], [Documento de arrecadação para pagar tributos federais],
  [Come-cotas], [Antecipação semestral do IR em fundos],
  [IOF], [Imposto sobre operações financeiras; no resgate, incide sobre o rendimento em até 30 dias],
  [DIRPF], [Declaração anual de Imposto de Renda da Pessoa Física],
  [Informe de rendimentos], [Documento anual emitido por bancos e corretoras sobre saldos e rendimentos],
  [Carnê-leão], [Recolhimento mensal de IR sobre certos rendimentos recebidos de fontes sem retenção],
)

== Mecânica Detalhada

=== Quadro geral por produto (pessoa física)

#tabela(
  columns: (1.1fr, 1.4fr, 1.4fr),
  header: ([Produto], [Tributação], [Observações]),
  [Poupança], [Isenta], [Regra de remuneração definida em lei],
  [Tesouro, CDB, RDB, LC e LF], [Tabela regressiva (22,5% a 15%); IOF até o 29º dia], [Retido na fonte; base = rendimento],
  [LCI, LCA, CRI e CRA], [Isentos se emitidos e integralizados até 31/12/2026; retenção de 5% nas emissões a partir de 2027 (Lei 15.588/2026)], [Risco de crédito; FGC só para LCI e LCA],
  [Debêntures incentivadas], [Alíquota zero para pessoa física], [Risco de crédito; sem FGC],
  [Debêntures comuns], [Tabela regressiva], [Retido na fonte],
  [Fundos de renda fixa e multimercado], [Come-cotas (15% ou 20%) e complemento no resgate], [Longo prazo: 22,5% a 15%; curto prazo: 22,5% e 20%],
  [Fundos de ações], [15% no resgate], [Sem come-cotas],
  [Ações, swing trade], [15% sobre o lucro; isento se as vendas do mês em ações forem até R\$ 20 mil], [Apuração mensal; DARF até o último dia útil do mês seguinte; IRRF de 0,005% sobre as vendas],
  [Day trade], [20% sobre o lucro, sem isenção], [IRRF de 1% sobre o lucro, que é abatido do DARF],
  [ETFs de renda variável e BDRs], [15% sobre o ganho; sem a isenção de R\$ 20 mil], [Apuração mensal],
  [FIIs], [Rendimentos isentos, se cumpridos os requisitos; 20% sobre ganho de capital], [Sem a isenção de R\$ 20 mil],
  [JCP], [17,5% retido na fonte (desde 2026; 15% até 2025)], [Tributação exclusiva],
  [Dividendos], [Lei 15.270/2025: retenção de 10% na fonte sobre dividendos pagos por uma mesma empresa a uma mesma pessoa física acima de R\$ 50 mil por mês, desde jan/2026; regime anual de altas rendas acima de R\$ 600 mil por ano], [Conferido nas perguntas e respostas da Receita (dez/2025)],
  [Previdência (PGBL e VGBL)], [Tabela progressiva ou regressiva], [PGBL deduz aportes até 12% do rendimento tributável, só no modelo completo; VGBL não deduz (Receita, FAQ atualizada em 2024; confira a regra vigente)],
  [Criptoativos], [Ganhos com vendas mensais acima de R\$ 35 mil sujeitos a alíquotas de 15% em diante], [Declaração mensal e anual; confira as regras],
  [Investimentos no exterior], [15% sobre rendimentos e ganhos, com regras anuais], [Lei 14.754/2023; declaração específica],
)

=== A tabela regressiva e o IOF

Valem as faixas de 22,5%, 20%, 17,5% e 15%, em dias corridos (180, 360, 720), sobre o *rendimento*. O IOF incide de 96% a 0% em 30 dias, sempre *antes* do IR.

#figure(
  graf-linhas(
    series: (
      ([Alíquota do IOF sobre o rendimento], rgb("#C53030"), ((1, 96), (2, 93), (3, 90), (4, 86), (5, 83), (6, 80), (7, 76), (8, 73), (9, 70), (10, 66), (11, 63), (12, 60), (13, 56), (14, 53), (15, 50), (16, 46), (17, 43), (18, 40), (19, 36), (20, 33), (21, 30), (22, 26), (23, 23), (24, 20), (25, 16), (26, 13), (27, 10), (28, 6), (29, 3), (30, 0))),
    ),
    xmin: 1, xmax: 30, ymin: 0, ymax: 100,
    xticks: ((1, "1"), (5, "5"), (10, "10"), (15, "15"), (20, "20"), (25, "25"), (30, "30")),
    yticks: range(0, 101, step: 20).map(v => (v, str(v) + "%")),
    xlabel: [Dia do resgate (contado da aplicação)],
    ylabel: [IOF sobre o rendimento],
  ),
  caption: [O IOF cai de 96% para 0% em 30 dias; resgates muito cedo perdem quase todo o rendimento.],
  supplement: [Figura],
)

=== Renda variável: como apurar o imposto, passo a passo

1. *Separe por tipo de operação* e por mês: operações comuns (swing trade, em ações, ETFs, BDRs e outras), day trade, e FIIs, que têm apuração própria.
2. *Calcule o resultado de cada venda:* preço de venda menos o *custo médio* (que inclui corretagem e taxas pagas na compra e na venda).
3. *Some os resultados do mês* por categoria; verifique a *isenção*: nas operações comuns com ações, se o total de vendas do mês for de até *R\$ 20 mil*, o ganho com ações é isento.
4. *Compense prejuízos:* o prejuízo de um mês (ou de meses anteriores, sem prazo) abate o lucro futuro *do mesmo grupo* (comuns com comuns, day trade com day trade, FIIs com FIIs, conforme as regras da Receita).
5. *Aplique a alíquota:* 15% (operações comuns), 20% (day trade ou ganho de capital em FII).
6. *Deduza o IRRF* já retido (0,005% sobre as vendas nas operações comuns; 1% do lucro no day trade).
7. *Pague o DARF* (código de receita específico, em geral 6015) até o *último dia útil do mês seguinte*. Valores inferiores a R\$ 10 são acumulados para o mês seguinte.
8. *Atraso:* incidem multa de mora (0,33% ao dia, limitada a 20%) e juros pela Selic.

=== Previdência e fundos

A tributação de fundos e de previdência é detalhada no capítulo de fundos: come-cotas em maio e novembro; tabelas regressiva (35% a 10%) e progressiva na previdência.

=== Investimentos no exterior e criptoativos

- *Exterior:* Ganhos e rendimentos de aplicações financeiras fora do país são tributados à alíquota de *15%*, com apuração anual e declaração específica, conforme a Lei 14.754/2023; entidades controladas no exterior têm regras próprias.
- *Criptoativos:* Em geral, ganhos na *venda* de criptoativos acima de R\$ 35 mil por mês são tributados em alíquotas progressivas (15% a 22,5%); há obrigações de informação mensais (para operações em plataformas) e anuais.

=== Declaração anual do IRPF

Os investimentos são informados em campos diferentes:
- *Bens e Direitos:* Saldo em 31/12 de ações, fundos, títulos, previdência, cripto e investimentos no exterior, por grupos e códigos próprios, ao *custo de aquisição* (e não ao valor de mercado).
- *Rendimentos isentos e não tributáveis:* LCI, LCA, CRI e CRA emitidos até 2026, debêntures incentivadas, rendimentos de FIIs, ganhos isentos em ações.
- *Rendimentos de tributação exclusiva ou definitiva:* Renda fixa tributada na fonte, JCP, ganhos de fundos e outros.
- *Renda variável:* Apuração mensal de ganhos, prejuízos e DARFs pagos.
O *informe de rendimentos* de bancos e corretoras e o relatório da B3 ajudam na conferência.

=== Custos totais de investir

#tabela(
  columns: (auto, 1.7fr),
  header: ([Custo], [Onde aparece]),
  [Taxas de administração e de performance], [Fundos e previdência],
  [Corretagem, emolumentos e custódia], [Bolsa e Tesouro Direto],
  [Spread e câmbio], [BDRs, exterior e moedas],
  [IR, IOF e come-cotas], [Retidos ou pagos por DARF],
  [Inflação], [Corrói o retorno real],
)

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma de origem (a conferir)]),
  [Tabela regressiva e isenções PF], [Lei 11.033/2004],
  [Isenção de até R\$ 20 mil em vendas de ações], [Lei 11.033/2004, art. 3º, I],
  [Retenção de 5% sobre LCI, LCA, CRI, CRA e LIG], [Lei 15.588/2026, arts. 36 a 38],
  [Renda variável (regras gerais)], [Lei 8.981/1995; Lei 11.033/2004; IN RFB 1.585/2015],
  [IOF em resgates], [Decreto 6.306/2007],
  [JCP], [Lei 9.249/1995],
  [Previdência privada], [Lei 11.053/2004; Lei 9.250/1995],
  [Fundos fechados, exclusivos e exterior], [Lei 14.754/2023],
  [Criptoativos], [Instruções normativas da Receita Federal (IN 2.291/2025, da DeCripto, que substituiu a IN 1.888/2019 em julho de 2026)],
  [Reforma da renda (isenção e dividendos)], [Lei 15.270/2025 (conferida na Receita): isenção até R\$ 5.000 por mês com redutor até R\$ 7.350, retenção de 10% sobre dividendos acima de R\$ 50 mil por mês por pagadora e regime anual de altas rendas acima de R\$ 600 mil],
)

== Matemática da Tributação

=== Taxa líquida e imposto sobre rendimento

Se o fator bruto em um período é $F$, o *rendimento* é $F - 1$ e, com alíquota $t$ incidindo sobre ele, o fator líquido é
$ F_L = 1 + (F - 1)(1 - t) $
Note que o imposto incide sobre o *rendimento acumulado*, e não por ano; por isso a taxa líquida anualizada de uma aplicação longa não é simplesmente $(1 - t)$ vezes a taxa anual. Por exemplo, com $F = "1,40"$ e $t = 15\%$: $F_L = 1 + "0,40" times "0,85" = "1,34"$.

=== Equivalência entre produtos tributados e isentos

Comparar um CDB que paga $p_("CDB")$ do CDI com um produto isento que paga $p_("iso")$ do CDI exige igualar os rendimentos líquidos. Para o mesmo prazo, os rendimentos brutos são proporcionais ao percentual do CDI (aproximadamente), de modo que o equivalente isento do CDB é
$ p_("iso") = p_("CDB") times (1 - t) $
Para $t = "17,5"\%$: um CDB de 110% equivale a $110\% times "0,825" = "90,75"\%$ isento. A regra vale para prazos curtos; nos longos, subestima o CDB, que rende sobre o imposto ainda não pago (veja a conta exata no capítulo de renda fixa). Se o outro título sofre retenção $t_L$, divida o resultado por $(1 - t_L)$: com 5%, $"90,75"\% / "0,95" = "95,5"\%$.

=== Preço médio com custos e IR sobre o ganho

O custo médio por ação é $"PM" = (sum (q_k p_k + c_k)) / (sum q_k)$, em que $c_k$ são os custos de cada compra. O ganho tributável de uma venda é $q (p - "PM") - c_("venda")$, e o IR é $t$ vezes o ganho líquido de compensações, menos o IRRF.

=== O custo da antecipação e do imposto "ao longo do caminho"

Quando o imposto é *pago periodicamente* (come-cotas), a base de capital que rende diminui. Com retorno semestral $s$ e alíquota $t$, o fator em $m$ semestres é $(1 + s(1 - t))^m$, que é *menor* que o fator com imposto só no final, $1 + ((1 + s)^m - 1)(1 - t)$. A diferença é o *custo da antecipação do imposto*, que cresce com o prazo e com a taxa.

=== Retorno real líquido

O investidor quer saber o ganho de poder de compra *depois do imposto*. Com retorno nominal bruto $n$, alíquota $t$ e inflação $pi$, o retorno nominal líquido é $n(1 - t)$ (no caso de imposto sobre o rendimento final) e o real é
$ r_("líq") = (1 + n (1 - t)) / (1 + pi) - 1 $
Como o IR incide sobre o ganho *nominal* (inclusive a parcela que é só inflação), investimentos com retorno próximo da inflação podem ter retorno real líquido *negativo*.

== Exemplos Graduados

=== Nível 1 — Tesouro Selic com IR e custódia

Você aplica *R\$ 10.000* no Tesouro Selic e, após *400 dias*, o rendimento bruto é de *R\$ 600*. O prazo está na faixa de 361 a 720 dias: IR de 17,5% $= "R$" 105$. No Tesouro Selic, a B3 não cobra custódia sobre os primeiros R\$ 10.000 por CPF, só sobre o excedente, aqui desprezível. Líquido do rendimento: $600 - 105 = "R$" 495$, ou *4,95% sobre o capital* no período.

=== Nível 2 — Venda de ações no mês

- *Vendas de R\$ 18.000, lucro de R\$ 3.000:* abaixo de R\$ 20 mil, *isento*; sem DARF (mas o ganho isento deve constar na declaração anual).
- *Vendas de R\$ 35.000, lucro de R\$ 5.000:* IR $= 15\% times 5.000 = "R$" 750$; IRRF de 0,005% sobre R\$ 35.000 $= "R$" "1,75"$; *DARF de R\$ 748,25* até o último dia útil do mês seguinte.
- *Day trade, lucro de R\$ 3.000:* IR $= 20\% = "R$" 600$; IRRF de 1% $= "R$" 30$; *DARF de R\$ 570*.

=== Nível 3 — Compensação de prejuízos e resgate precoce

*Mês 1:* vendas de R\$ 30.000 com *prejuízo de R\$ 2.000*; nada a pagar, e o prejuízo fica registrado. *Mês 2:* vendas de R\$ 40.000 com lucro de R\$ 5.000. Lucro tributável $= 5.000 - 2.000 = 3.000$; IR $= 450$; IRRF $= 2$; *DARF de R\$ 448*. Em outro exemplo, um CDB de liquidez diária rende *R\$ 80 em 25 dias*: IOF de 16% $= "12,80"$; base do IR $= "67,20"$; IR de 22,5% $= "15,12"$; *líquido de R\$ 52,08*, ou seja, o investidor perdeu cerca de 35% do rendimento bruto em tributos por resgatar cedo.

=== Nível 4 — Planejamento tributário entre produtos

Um investidor compara, para um prazo de *800 dias* (IR de 15%), um CDB de *105% do CDI* e uma LCA isenta de *90% do CDI*. Pela regra curta, $105\% times "0,85" = "89,25"\%$, e a LCA (90%) *parece* render mais. Pela conta exata, com CDI de 13,65% e 552 dias úteis, o CDB acumula *29,08%* líquidos e a LCA, *28,69%*: *o CDB rende mais*. O imposto pago só no resgate rende juros até lá, e a regra curta ignora isso. Se a LCA for emitida a partir de 2027, com retenção de 5%, cai a 27,26%. Em *PGBL*, um aporte de R\$ 24.000 com alíquota marginal de 27,5% economiza *R\$ 6.600* de imposto hoje; no resgate, em regime regressivo com mais de 10 anos, a alíquota é de 10%. E um ganho de R\$ 10.000 em investimento no exterior paga *R\$ 1.500* (15%).

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição tributária]),
  [Brasil, 2004], [A Lei 11.033 criou a tabela regressiva e isentou LCI, CRI e letras hipotecárias para pessoa física (LCA e CRA entraram em 2006, pela Lei 11.311), estimulando o mercado de crédito privado e imobiliário], [Isenções podem direcionar capital e criar produtos],
  [Brasil, 2012], [A regra de remuneração da poupança mudou quando a meta Selic ficou em 8,5% ao ano ou menos (Lei 12.703/2012: nesse caso, TR mais 70% da meta Selic; acima disso, TR mais 0,5% ao mês, conforme o texto da lei lido na Câmara dos Deputados)], [Regras de produtos se adaptam ao ciclo de juros],
  [Brasil, 2023], [A Lei 14.754 passou a tributar fundos fechados e exclusivos com come-cotas e criou regras para investimentos no exterior], [Estruturas de planejamento podem perder o benefício por mudança de lei],
  [Brasil, 2025], [Uma medida provisória (MP 1.303/2025) propôs tributar de forma mais uniforme LCI, LCA, FIIs e outros e perdeu a vigência em 8/10/2025, sem votação (registro do Congresso Nacional: prazo esgotado, art. 62, §§ 7º e 11, da Constituição); a isenção foi mantida até a Lei 15.588/2026, descrita abaixo], [Propostas de mudança geram incerteza; acompanhe o processo legislativo],
  [Brasil, 2025–2026], [Uma reforma da renda ampliou a isenção para rendas mais baixas e previu tributação de dividendos acima de certos valores, a partir de 2026], [A tributação de dividendos pode mudar o retorno líquido de ações],
  [Brasil, 2026], [A Lei 15.588, de dezembro, instituiu retenção de 5% sobre rendimentos de pessoas físicas em LCI, LCA, CRI, CRA e LIG emitidos a partir de 2027 e preservou os títulos emitidos até 31/12/2026], [Uma proposta que caduca pode voltar em outra forma; a regra de transição protege quem já tem o título],
)

Os resumos acima são fatos amplamente noticiados; confirme texto legal, datas e alíquotas em fontes oficiais.

== Comparativos e Quando Usar Cada Regime

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Regime], [Quando favorece], [Cuidado], [Exemplo]),
  [Isenção], [Prazos médios e investidores de alta alíquota], [Risco de crédito e liquidez costumam ser maiores], [LCI, LCA, CRI e CRA emitidos até 2026; debêntures incentivadas],
  [Tabela regressiva], [Longo prazo (15% após 720 dias)], [Resgate cedo é caro (22,5% mais IOF)], [CDB, Tesouro],
  [Come-cotas], [Fundos de curto horizonte], [Reduz o efeito dos juros compostos], [Fundos de renda fixa e multimercado],
  [Diferimento], [Longo prazo], [Imposto aparece no resgate], [Ações (15% só na venda), previdência],
  [Alíquota fixa de 15%], [Renda variável, exterior], [Sem isenção de R\$ 20 mil em alguns ativos], [Ações swing, ETFs, BDRs],
  [Day trade a 20%], [Operadores ativos], [Sem isenção; custos altos], [Day trade],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Comparar produtos pelo retorno *bruto*.
2. Esquecer o DARF de ganhos em renda variável (ou pagar com atraso).
3. Achar que a isenção de R\$ 20 mil vale para FIIs, ETFs e BDRs.
4. Tratar day trade e swing como se fossem a mesma apuração, inclusive na compensação de prejuízos.
5. Declarar bens ao *valor de mercado*, e não ao *custo de aquisição*.
6. Esquecer rendimentos isentos e aplicações no exterior na declaração.
7. Ignorar custos de custódia, corretagem e câmbio.
8. Tomar decisões com base em regras antigas sem acompanhar mudanças legais.

*Casos-limite*
- *Day trade e swing:* comprar e vender o mesmo ativo no mesmo dia, pela mesma instituição, caracteriza day trade, mesmo que você tenha mantido posição anterior.
- *Vendas acima de R\$ 20 mil:* ultrapassar o limite faz perder a isenção sobre *todo* o lucro do mês nas operações comuns com ações, e não apenas sobre o excedente.
- *IRRF e DARF mínimo:* IRRF de valor muito baixo e DARFs de valor inferior a R\$ 10 têm regras próprias de acúmulo.
- *Prejuízos acumulados:* não expiram, mas é preciso registrá-los e informá-los na declaração.
- *Doações e heranças:* têm regras próprias de custo e de imposto (como o ITCMD estadual).
- *Eventos corporativos:* bonificações, subscrições e grupamentos alteram o custo de aquisição; use as informações divulgadas pela empresa.
- *Mudança de residência fiscal:* tem regras específicas para ganhos e aplicações.
- *Proventos de fundos e FIIs:* a isenção de rendimentos de FII depende de requisitos legais.
- *Multa por atraso:* mora de 0,33% ao dia, limitada a 20%, mais juros da Selic.

== Exercícios

*Nível 1 — Básico*
1. Quais as alíquotas gerais de IR para swing trade e day trade em ações?
2. Vendas de R\$ 18.000 em ações no mês, com lucro de R\$ 3.000 (swing trade). Há IR?
3. Você recebeu R\$ 1.000 brutos de JCP. Quanto vai para a sua conta?
4. Um rendimento de R\$ 600 em 400 dias no Tesouro tem qual IR?
5. Qual o prazo para pagar o DARF de ganhos em renda variável?
6. A LCI é tributada para a pessoa física?
7. Um ganho de R\$ 1.000 na venda de cotas de FII: qual o IR?
8. O que é o custo médio e para que serve?

*Nível 2 — Intermediário*
9. Vendas de R\$ 35.000, lucro de R\$ 5.000 (swing trade), IRRF de 0,005% sobre as vendas. Calcule o DARF.
10. Day trade com lucro de R\$ 3.000 e IRRF de 1% sobre o lucro. Calcule o DARF.
11. Mês 1: prejuízo de R\$ 2.000. Mês 2: lucro de R\$ 5.000 com vendas de R\$ 40.000. Calcule o DARF do mês 2.
12. Um CDB de liquidez diária rendeu R\$ 80 e foi resgatado no 25º dia (IOF de 16%). Calcule o líquido.
13. Um ganho de R\$ 10.000 em aplicação no exterior. Qual o IR, à alíquota de 15%?
14. Um fundo de longo prazo rendeu R\$ 800 no semestre. Qual o come-cotas e qual o IR a pagar no resgate, se ele ficou 3 anos investido?
15. Um fundo de ações dá ganho de R\$ 15.000 no resgate. Qual o IR?
16. Qual valor deve ser informado em Bens e Direitos: o custo de aquisição ou o valor de mercado?

*Nível 3 — Avançado*
17. CDB de 105% do CDI e LCA isenta (emitida até 2026) de 90% do CDI, prazo de 800 dias (552 dias úteis, CDI de 13,65%). Qual rende mais?
18. Vendas de R\$ 25.000 em ações, lucro do mês de R\$ 4.000 e prejuízo acumulado de R\$ 1.000. Calcule o IR.
19. Com $F = "1,40"$ e alíquota de 15% sobre o rendimento, calcule o fator líquido.
20. Retorno nominal bruto de 12%, alíquota de 15% e inflação de 5%. Qual o retorno real líquido?
21. Demonstre que o equivalente isento de um CDB de $p$ do CDI, com alíquota $t$, é $p (1 - t)$.
22. Um investidor tem prejuízo de day trade de R\$ 3.000 e lucro em swing trade de R\$ 5.000 no mesmo mês. Pode compensar?

== Gabarito Comentado

*Nível 1*
1. *15%* (swing trade) e *20%* (day trade).
2. Vendas abaixo de R\$ 20.000: o lucro é *isento*; não há DARF (informe na declaração).
3. IR de 17,5% $= 175$; recebe *R\$ 825* (até 2025, com 15%, eram R\$ 850).
4. 400 dias (faixa de 361 a 720): alíquota de 17,5%; $600 times "0,175" = "R$" 105$.
5. Até o *último dia útil do mês seguinte* ao da apuração.
6. *Depende da emissão*: a LCI emitida e integralizada até 31/12/2026 é isenta para a pessoa física; a emitida a partir de 2027 sofre retenção de 5% (Lei 15.588/2026).
7. $20\% times 1.000 = "R$" 200$.
8. É a média ponderada do custo de aquisição de um ativo (com corretagem e taxas); serve de base para calcular o ganho ou prejuízo na venda.

*Nível 2*
9. IR $= 15\% times 5.000 = 750$; IRRF $= 35.000 times "0,00005" = "1,75"$; *DARF de R\$ 748,25*.
10. IR $= 20\% times 3.000 = 600$; IRRF $= 30$; *DARF de R\$ 570*.
11. Lucro tributável $= 5.000 - 2.000 = 3.000$; IR $= 450$; IRRF $= 40.000 times "0,00005" = 2$; *DARF de R\$ 448*.
12. IOF $= "12,80"$; base do IR $= "67,20"$; IR $= "15,12"$; *líquido R\$ 52,08*.
13. $15\% times 10.000 = "R$" 1.500$.
14. Come-cotas $= 15\% times 800 = "R$" 120$ (retidos em cotas). No resgate após 3 anos (acima de 720 dias), a alíquota total é de 15%: o que já foi antecipado é descontado, e o complemento depende do rendimento total acumulado.
15. $15\% times 15.000 = "R$" 2.250$.
16. O *custo de aquisição* (valor pago), não o valor de mercado.

*Nível 3*
17. A regra curta ($105\% times "0,85" = "89,25"\%$) sugere a LCA, mas *erra* nesse prazo. Conta exata, com CDI de 13,65% e 552 dias úteis: o CDB rende $[(1 + "1,05" times "TDI")^(552) - 1] times "0,85" = "29,08"\%$ e a LCA, $(1 + "0,90" times "TDI")^(552) - 1 = "28,69"\%$. *O CDB rende mais*; o empate seria uma LCA de 91,1% do CDI.
18. Vendas acima de R\$ 20.000: sem isenção. Base $= 4.000 - 1.000 = 3.000$; IR $= 15\% times 3.000 = "R$" 450$ (menos o IRRF de 0,005% sobre R\$ 25.000 $= "1,25"$): *DARF de R\$ 448,75*.
19. $F_L = 1 + "0,40" times "0,85" = "1,34"$.
20. Retorno líquido nominal $= 12\% times "0,85" = "10,2"\%$; real $= "1,102" / "1,05" - 1 approx "4,95"\%$.
21. Para o mesmo prazo, o rendimento bruto é proporcional ao percentual do CDI (aproximação válida em prazos curtos), e o líquido é $p (1 - t)$ vezes esse rendimento unitário. Para empatar com um produto isento de $p_("iso")$, é preciso $p (1 - t) = p_("iso")$.
22. *Não*: prejuízo de day trade compensa apenas lucro de day trade; o lucro de swing trade fica sujeito aos 15% normalmente.


== Estudo de Caso Resolvido: Apuração de Renda Variável ao Longo de Três Meses

*Situação.* Um investidor opera apenas *ações em swing trade*. *Janeiro:* vende R\$ 18.000 com lucro de R\$ 3.000. *Fevereiro:* vende R\$ 30.000 com *prejuízo* de R\$ 2.000. *Março:* vende R\$ 40.000 com lucro de R\$ 5.000.

#tabela(
  columns: (auto, auto, auto, auto, auto),
  header: ([Mês], [Vendas (R\$)], [Resultado (R\$)], [Isenção?], [IR devido]),
  [Janeiro], [18.000], [+3.000], [Sim (vendas ≤ 20.000)], [0],
  [Fevereiro], [30.000], [−2.000], [Não se aplica], [0 (prejuízo a compensar)],
  [Março], [40.000], [+5.000], [Não (vendas > 20.000)], [Ver cálculo],
)

*Passo 1 — Janeiro.* Vendas abaixo de R\$ 20.000: lucro de R\$ 3.000 *isento*; sem DARF; o ganho isento é informado na declaração anual.

*Passo 2 — Fevereiro.* Prejuízo de R\$ 2.000: sem imposto; *registra-se o prejuízo* para compensação futura (sem prazo, com ganhos do mesmo grupo de operações).

*Passo 3 — Março.* Lucro de R\$ 5.000, mas vendas de R\$ 40.000 > R\$ 20.000: *sem isenção*. Compensa-se o prejuízo de fevereiro: base $5.000 - 2.000 = 3.000$; IR $= 15\% times 3.000 = 450$; IR retido ("dedo-duro") de $"0,005"\% times 40.000 = 2$ (abatido); *DARF de R\$ 448*, a pagar até o último dia útil de abril.

*Conferência em fontes oficiais (nesta sessão, via Receita Federal e guia da B3):* confirmadas as alíquotas de *15% (operações comuns) e 20% (day trade)*, a *isenção para vendas de até R\$ 20 mil no mês* (operações comuns com ações no mercado à vista), a *retenção de 0,005% sobre as vendas* nas operações comuns e de *1% sobre o resultado* no day trade, e a *compensação de prejuízos separada por modalidade*. O *código de DARF 6015* (pessoa física, ganhos líquidos em bolsa; pessoa jurídica usa 3317) aparece em manuais de corretoras e na imprensa especializada, mas não localizei a tabela oficial da Receita; confira no Sicalcweb antes de pagar.

*Passo 4 — Efeito do planejamento.* O lucro de janeiro foi isento porque as vendas ficaram abaixo do limite; o de março pagou imposto porque as vendas passaram do limite, *mesmo com lucro menor do que em janeiro em proporção*. Se o investidor tivesse vendido R\$ 20.000 em março e os outros R\$ 20.000 em abril, sem outras vendas de ações nesses meses e aos mesmos preços, os dois ganhos seriam isentos: *R\$ 450 de economia*. (Vender R\$ 19.000 em março não bastaria: sobrariam R\$ 21.000 para abril, acima do limite.) O prejuízo de fevereiro teria sido preservado para ganhos futuros. *Atenção:* esse tipo de planejamento só é razoável se a decisão de investimento permitir o adiamento.

*Passo 5 — Declaração.* Informar em *Bens e Direitos* o custo das posições em 31/12; em *Rendimentos isentos* o ganho de janeiro; em *Renda variável*, a apuração mensal, os prejuízos acumulados e os DARFs pagos. Guardar *notas de corretagem* e *relatório da B3*.

*Conclusão.* A apuração mensal, a regra dos R\$ 20.000, a compensação de prejuízos e o DARF até o último dia útil do mês seguinte são as peças do quebra-cabeça: erros comuns custam multa de 0,33% ao dia (limitada a 20%) mais juros.

== Reforma Tributária do Consumo: IBS, CBS e o Cronograma de Transição

Além do imposto de renda, o investidor precisa conhecer a *reforma do consumo*, porque ela altera a carga tributária das empresas em que investe (e, portanto, margens, fluxo de caixa e valuation). A reforma, baseada em emenda constitucional e regulamentada pela *Lei Complementar 214/2025* (e normas posteriores), substitui tributos sobre bens e serviços por um *IVA dual*: a *CBS* (federal, no lugar de PIS e Cofins) e o *IBS* (estados e municípios, no lugar de ICMS e ISS), além de um *Imposto Seletivo* sobre bens nocivos à saúde e ao meio ambiente.

*Cronograma, conforme as páginas do Ministério da Fazenda e da Secom consultadas nesta sessão:*

#tabela(
  columns: (auto, 1.8fr),
  header: ([Ano], [O que acontece]),
  [2026], [Ano de teste e calibragem: *CBS de 0,9% e IBS de 0,1%*, sem obrigação de recolher para quem informar corretamente os tributos nos documentos fiscais],
  [2027], [Cobrança da *CBS*, extinção de *PIS e Cofins* e início do *Imposto Seletivo*; o *IPI* passa a ter alíquota zero, com exceções ligadas à Zona Franca de Manaus; o IBS permanece em alíquotas simbólicas],
  [2029 a 2032], [Redução gradual de *ICMS e ISS* e aumento progressivo do *IBS* (10%, 20%, 30% e 40% da transição, respectivamente)],
  [2033], [*ICMS e ISS* extintos; novo modelo vigente por inteiro],
)

As fontes divergem sobre os detalhes das alíquotas de 2027 e 2028; confira os textos oficiais antes de usar qualquer percentual. Efeitos práticos para o investidor: *margens* de setores que hoje têm tributação cumulativa ou benefícios podem mudar; *créditos tributários* mais amplos tendem a reduzir o custo em cadeia; *FIIs, fundos e operações financeiras* têm regimes específicos e tratamentos que dependem da regulamentação em curso. Esta seção não detalha alíquotas finais, que ainda dependem de definições e de regulamentação posterior.



== Planejamento Tributário Legal: PGBL, Ordem de Resgates e Prejuízos

*Nota:* esta seção ilustra *mecanismos*; as alíquotas e regras citadas (inclusive a dedução de até 12% do rendimento tributável no PGBL, conferida na FAQ da Receita) mudam e dependem da situação de cada contribuinte. Consulte um contador antes de decidir.

=== O benefício do PGBL em números

A dedução de aportes ao PGBL reduz o imposto devido na declaração (no modelo completo) e adia a tributação para o resgate. Considere um contribuinte com alíquota marginal de 27,5% que aporta R\$ 24.000 por ano por 20 anos, com retorno de 8% ao ano. A dedução devolve (como redução do imposto) R\$ 6.600 por ano, de modo que o *custo líquido* anual do aporte é de R\$ 17.400. O saldo ao fim de 20 anos é de cerca de *R\$ 1.098.287*. Pela tabela regressiva (alíquota de 10% para recursos com mais de 10 anos de acumulação; as contribuições mais recentes pagam mais), o imposto no resgate é de cerca de R\$ 166.431 (alíquota efetiva de 15,2%, pois cada aporte paga pelo seu próprio prazo) e o valor líquido, de cerca de *R\$ 931.856*. Aplicando os mesmos *R\$ 17.400* por ano em um investimento comum (renda fixa) com o mesmo retorno bruto e imposto de 15% sobre os ganhos no fim, o valor líquido é de cerca de *R\$ 729.019*: o PGBL termina *28% acima* (ou o investimento comum, 22% abaixo). O ganho vem de dois efeitos: a *dedução* (aporta-se R\$ 24.000 com custo de R\$ 17.400) e o *diferimento* do imposto. Se, na retirada, a alíquota fosse de 27,5% (tabela progressiva), o líquido do PGBL cairia a cerca de R\$ 796.258, ainda acima do investimento comum, mas com uma vantagem muito menor. O benefício *diminui* com alíquota marginal baixa e para quem não declara no modelo completo.

=== Ordem de resgates e escolha de produtos

Como a renda fixa e os fundos de longo prazo têm *alíquotas regressivas* com o tempo, resgatar primeiro o que *já alcançou a menor alíquota* ou o que *não tem benefício a perder* (e preservar o que ainda está em faixa mais alta) reduz o imposto. Produtos *isentos* (LCI e LCA emitidas até 2026, poupança, FIIs nas condições da lei) pesam diferentemente no *rendimento líquido* e devem ser comparados com a *taxa equivalente* (veja o capítulo 5). Fundos com *come-cotas* têm o imposto antecipado e *perdem o efeito de composição* em relação a títulos sem come-cotas.

=== Compensação de prejuízos

Nas operações em bolsa, os prejuízos são compensados *dentro da mesma modalidade* (operações comuns com operações comuns, day trade com day trade) e sem prazo para uso, desde que *registrados* nas apurações; o prejuízo não registrado se perde para fins de compensação. Por isso o *controle de notas de corretagem e apurações mensais* tem valor financeiro, e o uso de planilhas ou de plataformas que apuram o imposto reduz o risco de erro.



== Day Trade em Três Meses: Apuração, Compensação de Prejuízos e DARF

*Nota:* o exemplo usa regras gerais conferidas anteriormente nesta sessão (alíquota de 20% no day trade e retenção de 1% sobre o ganho, compensação separada por modalidade); o *cálculo exato* do IRRF e da apuração segue normas da Receita, e este exemplo é *simplificado* (retenção de 1% sobre cada resultado positivo). Confira sempre o cálculo na declaração e nas notas de corretagem.

=== O exemplo

Um investidor realiza operações de day trade com os resultados diários abaixo (R\$): janeiro 1.500, -400, 800; fevereiro -2.000, 500; março 1.200, 900, -300, 1.000. A cada mês, apura-se o resultado líquido, compensa-se o prejuízo acumulado de meses anteriores, aplica-se 20% e abate-se o IRRF retido.

#tabela(
  columns: (auto, auto, auto, auto, auto, auto, auto, auto),
  header: ([Mês], [Resultado], [IRRF retido], [Base após compensação], [Imposto (20%)], [DARF a pagar], [Prejuízo a compensar], [Crédito de IRRF a usar]),
  [Janeiro], [R\$ 1.900], [R\$ 23,00], [R\$ 1.900], [R\$ 380,00], [R\$ 357,00], [R\$ 0], [R\$ 0,00],
  [Fevereiro], [R\$ -1.500], [R\$ 5,00], [R\$ 0], [R\$ 0,00], [R\$ 0,00], [R\$ 1.500], [R\$ 5,00],
  [Março], [R\$ 2.800], [R\$ 31,00], [R\$ 1.300], [R\$ 260,00], [R\$ 224,00], [R\$ 0], [R\$ 0,00],
)

=== O que o exemplo mostra

Em fevereiro, o *prejuízo líquido* fica registrado (R\$ 1.500) e é *usado em março* para reduzir a base de cálculo. O IRRF retido nos dias de lucro funciona como *antecipação* do imposto devido, e *se for maior que o imposto do mês*, a diferença vira *crédito* para meses seguintes: o IRRF de R\$ 5,00 retido em fevereiro, sem imposto a abater, foi usado em março (DARF de R\$ 224,00, e não R\$ 229,00). O *prejuízo* de day trade só compensa lucros de day trade, não de operações comuns. O imposto *não é pago* nos meses de prejuízo, mas o *registro do prejuízo* é indispensável: sem ele, o benefício se perde. Por isso o controle mensal e a conferência com os informes de rendimentos são parte da rotina de quem opera. Os números são ilustrativos.



== CDB, Fundo DI, Tesouro Selic e LCI Lado a Lado: Quem Rende Mais em Três Anos

=== A comparação

Aplicação de R\$ 100.000 por 3 anos com CDI de 13,65% ao ano constante. Todos os cálculos usam a *tabela regressiva* de IR da renda fixa (15% acima de 720 dias) aplicada ao ganho no final, e *ignoram o come-cotas e as particularidades de cada produto* (simplificação). O fundo DI desconta *taxa de administração de 1,0% ao ano*; o Tesouro Selic, *taxa de custódia de 0,20% ao ano*; a LCI paga 90% do CDI e aparece em duas versões: isenta (emitida até 2026) e com a retenção de 5% das emissões a partir de 2027. Os percentuais do CDI incidem sobre a taxa *diária*:

#tabela(
  columns: (1.8fr, auto, auto),
  header: ([Produto], [Valor final líquido], [Retorno acumulado]),
  [CDB a 100% do CDI], [R\$ 139.775], [39,8%],
  [Fundo DI com taxa de 1,0% ao ano], [R\$ 136.510], [36,5%],
  [Tesouro Selic (custódia de 0,20% ao ano)], [R\$ 139.117], [39,1%],
  [LCI a 90% do CDI, isenta (emitida até 2026)], [R\$ 141.267], [41,3%],
  [LCI a 90% do CDI, com retenção de 5% (a partir de 2027)], [R\$ 139.204], [39,2%],
)

=== Leitura

O *custo* (taxa de administração e de custódia) e o *imposto* explicam as diferenças. O fundo DI de taxa 1,0% fica *abaixo* do CDB de 100% do CDI em R\$ 3.265 e do Tesouro Selic em R\$ 2.607 em três anos; a *LCI isenta* a 90% do CDI rende R\$ 1.492 a mais que o CDB a 100% do CDI, mas a *LCI com retenção de 5%* rende R\$ 571 a *menos*. O *equivalente bruto* exato da LCI isenta é um CDB de 103,1% do CDI, e o da tributada, de 98,8%. A regra curta ($"0,90" / "0,85" = "105,9"\%$) exagera a vantagem da letra, porque ignora que o imposto do CDB só é pago no fim. Antes de escolher, compare sempre *rendimento líquido, liquidez, risco de crédito e cobertura do FGC*: o Tesouro Selic tem risco soberano e liquidez diária; o CDB e a LCI têm risco do banco e cobertura do FGC até o limite; o fundo DI tem liquidez conforme o regulamento e custos próprios. Os números são ilustrativos.


== Resumo e Leituras Recomendadas

#checklist[
  - O retorno relevante é o líquido de IR, IOF, taxas e inflação; compare produtos pelo equivalente isento ($p (1 - t)$ em prazos curtos; pelos fatores líquidos acumulados em prazos longos).
  - Renda fixa: tabela regressiva (22,5% a 15%) sobre o rendimento; IOF até o 29º dia; LCI, LCA, CRI e CRA isentos para PF se emitidos até 2026 e com retenção de 5% a partir de 2027; debêntures incentivadas com alíquota zero.
  - Renda variável: swing 15% (isento até R\$ 20 mil de vendas em ações), day trade 20%; DARF até o último dia útil do mês seguinte; prejuízos compensam dentro do mesmo grupo.
  - Fundos: come-cotas antecipa o IR; fundos de ações têm 15% no resgate; previdência tem tabelas regressiva e progressiva.
  - Exterior (15%) e criptoativos têm regras e declarações próprias; JCP tem 17,5% retido na fonte (desde 2026); desde 2026, dividendos acima de R\$ 50 mil por mês, de uma mesma empresa a uma pessoa física, têm 10% retidos na fonte (Lei 15.270/2025).
  - Na declaração, bens vão ao custo de aquisição; guarde informes e relatórios, e confirme sempre a legislação vigente.
]

*Leituras recomendadas*
- Receita Federal do Brasil: _Perguntas e Respostas do IRPF_ (publicação anual).
- Lei 11.033/2004; Lei 11.053/2004; Lei 14.754/2023 e Instrução Normativa RFB 1.585/2015.
- ANBIMA: guias de tributação de fundos e de previdência.
- B3: relatórios para o investidor e guias de apuração de renda variável.


// =========================================================================
// CAPITULO: PLANEJAMENTO, COMPORTAMENTO E SEGURANCA
// =========================================================================


= Planejamento Financeiro, Comportamento e Segurança

#objetivos(
  [Montar um plano financeiro: orçamento, reserva de emergência, quitação de dívidas, metas e aposentadoria.],
  [Calcular quanto poupar e acumular para metas de curto, médio e longo prazos, considerando inflação e juros compostos.],
  [Identificar vieses comportamentais e adotar regras que protejam o plano de decisões impulsivas.],
  [Reconhecer golpes e esquemas de investimento, verificar autorização de instituições e proteger dados e patrimônio.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Estudos, normas e casos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Os exemplos numéricos são ilustrativos e *não constituem recomendação financeira personalizada*.
]

== Contexto e Conceitos

=== O que é e para que existe

O *planejamento financeiro* é o processo de definir objetivos de vida, mapear receitas, despesas, patrimônio e riscos, e organizar o dinheiro ao longo do tempo para alcançá-los. Ele conecta todos os capítulos anteriores à vida real: de nada serve conhecer produtos e fórmulas sem uma *base sólida* (orçamento, reserva e ausência de dívidas caras), *metas claras* e *disciplina* para cumpri-las. As *finanças comportamentais* mostram que o maior risco muitas vezes é o próprio investidor; a *segurança* protege o resultado contra golpes e perdas evitáveis.

=== Como surgiu e evoluiu

A teoria do *ciclo de vida* (Modigliani, 1950s) explica que as pessoas distribuem consumo ao longo da vida, poupando na fase ativa para financiar a aposentadoria. As *finanças comportamentais* nasceram com *Kahneman e Tversky* (teoria da perspectiva, 1979; Nobel, 2002) e *Thaler* (Nobel, 2017), mostrando desvios sistemáticos da racionalidade. A profissão de *planejador financeiro* se estruturou com certificações (a CFP, internacional, concedida no Brasil pela Planejar, e as da ANBIMA) e normas de conduta; o *Open Finance* e as plataformas digitais facilitam o acompanhamento.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Orçamento], [Plano de receitas e despesas],
  [Reserva de emergência], [Recursos líquidos e seguros para imprevistos],
  [Meta SMART], [Objetivo específico, mensurável, atingível, relevante e com prazo],
  [Patrimônio líquido pessoal], [Ativos menos dívidas],
  [Taxa de poupança], [Parcela da renda poupada],
  [Valor de aposentadoria e taxa de reposição], [Capital acumulado; parcela da renda mantida após parar],
  [Regra dos 4%], [Retirada anual inicial de 4% do patrimônio, corrigida pela inflação],
  [Risco de longevidade e de sequência], [Viver mais que o patrimônio; ruins retornos no início das retiradas],
  [Perfil e suitability], [Adequação de produtos ao investidor],
  [Seguro de vida, invalidez e saúde], [Proteção da renda e do patrimônio],
  [Sucessão e ITCMD], [Transmissão do patrimônio e imposto estadual sobre herança e doação],
  [Aversão à perda e teoria da perspectiva], [Perdas pesam mais que ganhos equivalentes],
  [Excesso de confiança, manada, ancoragem], [Vieses comportamentais frequentes],
  [Pirâmide e esquema Ponzi], [Fraudes que pagam retornos com recursos de novos aportes],
  [Golpe de investimento, phishing, engenharia social], [Fraudes por contato falso e manipulação],
)

== Mecânica Detalhada

=== Passo a passo de um plano financeiro

1. *Diagnóstico:* levante receitas, despesas, ativos, dívidas e seguros; calcule o patrimônio líquido e a taxa de poupança.
2. *Orçamento:* separe necessidades, desejos e poupança; uma referência é a *regra 50-30-20* (50% necessidades, 30% desejos, 20% poupança e investimentos), a ajustar à sua realidade.
3. *Proteção:* reserva de emergência e seguros adequados.
4. *Dívidas caras:* quite rotativo, cheque especial e crédito pessoal antes de investir além da reserva.
5. *Metas e prazos:* classifique em curto (até 2 anos), médio (2 a 7 anos) e longo prazo (acima de 7 anos), com valor e data.
6. *Alocação por meta:* ativos compatíveis com cada prazo (liquidez e baixa volatilidade no curto, risco maior no longo).
7. *Execução e automação:* aportes automáticos, rebalanceamento periódico.
8. *Revisão:* ao menos uma vez ao ano e a cada mudança de vida (casamento, filhos, emprego, herança).

=== Reserva de emergência

Cubra de *3 a 6 meses* de despesas essenciais para quem tem renda estável e de *6 a 12 meses* para autônomos e renda variável, em ativos de *alta liquidez e baixo risco* (Tesouro Selic, CDBs com liquidez diária). A reserva não é investimento para rentabilizar, e sim *seguro de liquidez*.

=== Seguros e proteção

Prioridade para riscos que o patrimônio não suporta: *saúde*, *vida e invalidez* (para quem tem dependentes), *patrimonial* (imóvel, veículo) e *responsabilidade civil*. Uma referência para o seguro de vida é um múltiplo da renda anual (por exemplo, de 5 a 10 vezes), a ajustar a dívidas, dependentes e patrimônio.

=== Aposentadoria

O *INSS* tem teto de benefício; a *previdência privada* complementa. Etapas: definir a *renda desejada*, estimar o *patrimônio-alvo*, calcular o *aporte mensal*, escolher o *veículo* (previdência, fundos, carteira própria) e planejar a *fase de retirada* (ritmo, tributação e ativos). A *regra dos 4%* sugere que um patrimônio de 25 vezes a despesa anual sustenta retiradas corrigidas por inflação por cerca de 30 anos em histórico dos EUA; no Brasil, com juros reais mais altos, a taxa segura pode ser distinta, e depende do mix de ativos.

=== Sucessão e patrimônio

Inventário, testamento, doações e previdência privada (VGBL) são instrumentos de sucessão. O *ITCMD* (imposto estadual) incide sobre heranças e doações, com alíquotas que variam por estado e têm teto fixado pelo Senado (8%), como manda a Constituição; desde a Emenda Constitucional 132/2023, elas devem ser progressivas conforme o valor transmitido. Holdings familiares e planejamento sucessório devem ser avaliados com assessoria jurídica e tributária.

=== Finanças comportamentais

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Viés], [O que é], [Como se proteger]),
  [Aversão à perda], [A dor da perda pesa cerca de duas vezes o prazer do ganho equivalente], [Regras de saída; foco no plano],
  [Efeito disposição], [Vender rápido o que ganhou e segurar o que perdeu], [Reavaliar cada ativo como se fosse comprar hoje],
  [Excesso de confiança], [Superestimar a própria habilidade], [Registrar decisões; diversificar; revisão externa],
  [Efeito manada e FOMO], [Comprar porque todos compram], [Seguir o plano; desconfiar de euforia],
  [Ancoragem], [Prender-se ao preço de compra ou a um valor de referência], [Basear a decisão no valor presente],
  [Viés de confirmação], [Buscar só o que confirma a opinião], [Procurar argumentos contrários],
  [Contabilidade mental], [Tratar dinheiro de modo diferente por origem], [Olhar o patrimônio total],
  [Viés do presente], [Preferir ganho imediato a benefício maior no futuro], [Aportes automáticos],
  [Efeito de enquadramento], [Decidir diferente conforme a apresentação da informação], [Reformular a decisão em valores absolutos],
)

=== Golpes e segurança

*Sinais de alerta:* promessa de retorno garantido e alto; pressão para decidir rápido; indicação de "quem já ganhou"; pedido de pagamento para "liberar" ganhos; perfis falsos que imitam corretoras e influenciadores; grupos de "sinais" que combinam compra para inflar preços (_pump and dump_); pirâmides de investimento; criptoativos sem lastro; ofertas por aplicativos de mensagem; clonagem de sites e de números; boletos e Pix falsos.

*Como verificar:* a instituição está *autorizada* pelo Banco Central ou pela CVM? O profissional tem registro e certificação (consultor, analista, assessor de investimentos)? O CNPJ e o site são os oficiais (digitados por você, não por link recebido)? A oferta existe nos canais regulados?

*Boas práticas:* *autenticação em dois fatores*, senhas fortes e únicas, atenção a *phishing*, não compartilhar códigos, conferir o destinatário do Pix, limitar valores de transferência, manter dispositivos atualizados e desconfiar de contato não solicitado.

=== Normas de origem e canais de proteção

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma ou canal (a conferir)]),
  [Suitability e conduta de intermediários], [Resolução CVM 30 e normas do Banco Central],
  [Código de Defesa do Consumidor e superendividamento], [Lei 8.078/1990 e Lei 14.181/2021],
  [Proteção de dados], [Lei 13.709/2018 (LGPD)],
  [Crimes contra o mercado de valores], [Lei 6.385/1976],
  [Registrato e consultas ao Banco Central], [Sistema de Informações de Crédito e canais do BCB],
  [Canais de denúncia e reclamação], [Ouvidoria da instituição, Banco Central, CVM, Procon, Polícia],
)

== Matemática do Planejamento

=== Valor do tempo e o poder de começar cedo

*Investidor A* aporta R\$ 500 por mês dos 25 aos 35 anos (10 anos, R\$ 60.000 aportados) e *para*; deixa o dinheiro render até os 65. *Investidor B* começa aos 35 e aporta R\$ 500 por mês até os 65 (30 anos, R\$ 180.000 aportados). Com retorno real de 0,5% ao mês: aos 35 anos, A tem $500 times ("1,005"^(120) - 1) / "0,005" = "81.939,67"$; aos 65, $"81.939,67" times "1,005"^(360) = "R$" "493.487,85"$. B chega aos 65 com $500 times ("1,005"^(360) - 1) / "0,005" = "R$" "502.257,52"$. *A aportou um terço do valor de B e chega a um patrimônio quase igual:* o tempo vale mais que o valor.

=== Quanto poupar para uma meta

Para atingir $"VF"$ em $n$ meses a uma taxa mensal $i$: $"PMT" = "VF" times i / ((1 + i)^n - 1)$. Meta de R\$ 30.000 em 36 meses a 0,8% ao mês: $30.000 times "0,008" / ("1,008"^(36) - 1) = "R$" "722,39"$ por mês. Para a aposentadoria: patrimônio de R\$ 1.800.000 em 360 meses com retorno real de 4% ao ano (0,3274% ao mês): aporte de R\$ 2.626,70 em valores de hoje.

=== Inflação e poder de compra

Com inflação de 4% ao ano por 30 anos, uma renda de R\$ 6.000 hoje precisa ser de $6.000 times "1,04"^(30) = "R$" 19.460$ no futuro para manter o poder de compra; R\$ 100.000 de hoje valem, com 5% de inflação por 10 anos, $100.000 / "1,05"^(10) = 61.391$ em poder de compra. Um CDB com retorno líquido de 11,26% (CDI de 13,65% e IR de 17,5%) e inflação de 5% tem retorno real de $"1,1126" / "1,05" - 1 = "5,96"\%$. *Pense sempre em termos reais.*

=== Orçamento e dívida

Com renda líquida de R\$ 8.000: 50-30-20 resulta em R\$ 4.000 (necessidades), R\$ 2.400 (desejos) e R\$ 1.600 (poupança). Uma dívida de R\$ 3.000 no rotativo a 14% ao mês acumula $3.000 times ("1,14"^(12) - 1) = "R$" 11.454$ em juros em um ano se nada for pago: *quitar a dívida rende 381,8% ao ano*, retorno sem risco que nenhum investimento supera. Conta teórica: desde janeiro de 2024, juros e encargos do rotativo e do parcelamento da fatura não podem passar de 100% da dívida original (Lei 14.690/2023), ou seja, param em R\$ 3.000. Mesmo com o limite, a dívida dobra em cerca de cinco meses.

=== Custo futuro de uma meta

Educação que custa R\$ 5.000 por mês hoje, com inflação específica de 6% ao ano, custará $5.000 times "1,06"^(10) = "R$" 8.954$ em 10 anos. Para financiar uma meta no futuro, calcule o valor corrigido e depois o aporte necessário.

=== Aversão à perda

Na teoria da perspectiva, a função de valor é aproximadamente $v(x) = x^("0,88")$ para ganhos e $v(x) = -lambda (-x)^("0,88")$ para perdas, com $lambda approx "2,25"$: uma perda pesa cerca de 2,25 vezes mais que um ganho de mesmo tamanho (por essa função, é preciso ganhar cerca de R\$ 25 para compensar a perda de R\$ 10, pois $"2,25"^(1 / "0,88") = "2,51"$). Isso explica por que investidores evitam realizar prejuízos e vendem ganhos cedo demais.

=== Esquemas de pirâmide

Uma promessa de 5% ao mês equivale a $"1,05"^(12) - 1 = "79,6"\%$ ao ano; de 10% ao mês, a $"213,8"\%$ ao ano. Para pagar 10% ao mês aos investidores existentes, o esquema precisa de recursos *exponencialmente maiores* de novos aportes, o que torna o colapso inevitável. Compare com o CDI (cerca de 1% ao mês): retornos garantidos muito acima dele são sinais de fraude.

== Exemplos Graduados

=== Nível 1 — Orçamento e reserva

Renda líquida de R\$ 8.000 e despesas essenciais de R\$ 5.000 por mês. *Reserva:* de R\$ 30.000 (6 meses) a R\$ 60.000 (12 meses). A poupança de R\$ 1.600 (20% da renda) leva $30.000 / 1.600 approx 19$ meses para formar a reserva de 6 meses sem rendimento. Em um CDB com liquidez diária a 100% do CDI, os juros aceleram um pouco.

=== Nível 2 — Metas por prazo

*Curto prazo (viagem em 12 meses, R\$ 12.000):* aporte aproximado de R\$ 957 por mês em Tesouro Selic. *Médio prazo (entrada de R\$ 90.000 em 5 anos):* a 0,8% ao mês, aporte de $90.000 times "0,008" / ("1,008"^(60) - 1) = "R$" 1.175$, com renda fixa pós ou IPCA+. *Longo prazo (aposentadoria):* R\$ 2.626,70 por mês (valores de hoje), com ativos de risco, exterior e previdência. Cada meta tem um *instrumento* e uma *tolerância a risco* diferente.

=== Nível 3 — Sequência de retiradas e a regra dos 4%

Patrimônio de R\$ 1.800.000 e retirada inicial de 4% (R\$ 72.000 ao ano, corrigida pela inflação). Se, no primeiro ano, a carteira cai 20% (para R\$ 1.440.000) e a retirada de R\$ 72.000 vem do patrimônio, resta R\$ 1.368.000: a retirada passa a ser de 5,3% do saldo, bem mais arriscada. O *risco de sequência* mostra que perdas no início das retiradas pesam mais; mitigação: *reserva de dois a três anos de despesas em ativos seguros*, flexibilidade na retirada e diversificação.

=== Nível 4 — Plano completo de uma família

Casal com renda líquida de R\$ 15.000, despesas de R\$ 9.500 e dívida de cartão de R\$ 6.000 (14% ao mês). *Passos:* (1) quitar o rotativo com a reserva ou renegociar para uma dívida com taxa menor; (2) constituir a reserva de R\$ 57.000 (6 meses); (3) contratar seguro de vida e invalidez (por exemplo, 5 vezes a renda anual de cada); (4) poupar R\$ 3.000 por mês (20% da renda) com a seguinte alocação: *reserva e metas de curto prazo* em Tesouro Selic, *aposentadoria* em PGBL/VGBL e carteira diversificada; (5) revisar anualmente. O plano responde ao que importa: segurança, metas e disciplina.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, 2008 — Madoff], [Esquema Ponzi de cerca de US\$ 65 bilhões, com retornos estáveis demais], [Retorno estável demais é sinal de alerta; verifique custódia independente],
  [Brasil, 2022–2023 — Braiscompany e outros], [Esquemas de pirâmide com criptoativos e commodities prometiam retornos mensais altos], [Promessa de retorno garantido indica fraude],
  [Brasil, 2019 — Bitcoin Banco e outros], [Plataformas de investimento em criptoativos com fraudes e perdas a clientes], [Verifique autorização e custódia],
  [Brasil, anos 1990 — Plano Collor], [Bloqueio de ativos financeiros], [Reserva em liquidez fora do alcance de choques institucionais é impossível; diversifique],
  [Mundo, 2000 e 2008], [Bolhas e crises destruíram patrimônios de investidores concentrados], [Diversificação e horizonte longo],
  [Brasil, 2020–2021 — Boom de iniciantes na bolsa], [Milhões de novos investidores; muitos compraram no topo e venderam na queda], [Educação financeira e disciplina],
  [Brasil, 2023 — Americanas], [Investidores de varejo perderam grande parte do valor investido], [Concentração em um único papel],
  [Brasil — Golpes de Pix e engenharia social], [Aumento de fraudes por contato falso, clonagem e sequestro de conta], [Segurança digital é parte do planejamento],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Usar Cada Estratégia

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Meta], [Prazo], [Instrumentos típicos], [Risco aceitável]),
  [Reserva de emergência], [Imediato], [Tesouro Selic, CDB com liquidez diária], [Mínimo],
  [Viagem ou compra planejada], [Até 2 anos], [Pós-fixados, CDBs, LCIs com vencimento ajustado], [Baixo],
  [Entrada de imóvel ou carro], [2 a 7 anos], [IPCA+, prefixados com vencimento na data, fundos de renda fixa], [Baixo a moderado],
  [Educação dos filhos], [5 a 15 anos], [IPCA+, fundos multimercados e ações com glide path], [Moderado],
  [Aposentadoria], [Mais de 15 anos], [Ações, FIIs, IPCA+ longo, exterior, previdência], [Maior; reduzir risco perto da data],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Característica], [Investir sozinho], [Com assessor ou planejador]),
  [Custo], [Baixo], [Honorários ou comissões],
  [Tempo e conhecimento], [Exige estudo e tempo], [Delega parte],
  [Conflitos de interesse], [Não há], [Verifique remuneração por comissão],
  [Disciplina], [Depende de si], [Pode ajudar a manter o plano],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Investir sem objetivo ou prazo, mudando de estratégia a cada notícia.
2. Aplicar a reserva em ativos de risco ou de baixa liquidez.
3. Seguir "dicas" de redes sociais sem verificar autorização e riscos.
4. Parar de aportar em quedas, justamente quando os preços estão mais baixos.
5. Priorizar investimentos antes de quitar dívidas caras.
6. Ignorar a inflação e planejar em valores nominais.
7. Não ter seguros, deixando um imprevisto destruir o plano.
8. Não revisar o plano após mudanças de vida.

*Casos-limite*
- *Renda irregular:* trabalhe com a média dos últimos 12 meses e reservas maiores.
- *Metas conflitantes:* priorize por importância e prazo; considere trade-offs.
- *Herança e eventos extraordinários:* alteram o plano e a tributação.
- *Dependentes e cuidados:* exigem seguros e reservas adicionais.
- *Dívida barata:* uma dívida com taxa abaixo do retorno líquido esperado de uma alternativa segura pode ser mantida; avalie risco e emoção.
- *Aposentadoria precoce:* encurta o período de aportes e alonga o de retiradas; o aporte necessário aumenta.

== Exercícios

*Nível 1 — Básico*
1. Divida uma renda de R\$ 8.000 pela regra 50-30-20.
2. Qual a reserva de 6 meses para despesas de R\$ 5.000?
3. Que dívida deve ser quitada primeiro: um financiamento a 1% ao mês ou o rotativo a 14% ao mês?
4. Qual a taxa anual equivalente ao rotativo de 14% ao mês?
5. O que é uma meta SMART?
6. Cite dois sinais de golpe de investimento.
7. Diferencie ITCMD e IR.
8. O que é aversão à perda?

*Nível 2 — Intermediário*
9. Aporte mensal para juntar R\$ 30.000 em 36 meses a 0,8% ao mês.
10. Aporte mensal para R\$ 90.000 em 60 meses a 0,8% ao mês.
11. Quanto custará em 10 anos uma mensalidade de R\$ 5.000 com inflação de 6% ao ano?
12. Poder de compra de R\$ 100.000 após 10 anos com inflação de 5%.
13. Retorno real de um CDB que rende 11,26% líquidos com inflação de 5%.
14. Renda de R\$ 6.000 por mês: patrimônio necessário pela regra dos 4%.
15. Retorno anual de uma promessa de 5% ao mês.
16. Juros em um ano de uma dívida de R\$ 3.000 no rotativo a 14% ao mês, sem pagamentos.

*Nível 3 — Avançado*
17. Compare os investidores A (R\$ 500 por mês dos 25 aos 35) e B (R\$ 500 por mês dos 35 aos 65) a 0,5% ao mês.
18. Explique o risco de sequência de retornos na fase de retirada.
19. Monte um plano de 8 passos para uma família com renda de R\$ 15.000 e dívida de cartão.
20. Discuta como a aversão à perda pode prejudicar a carteira.
21. Que perguntas fazer antes de investir em uma oferta que promete 3% ao mês garantidos?
22. Elabore uma alocação por metas para uma pessoa com reserva, entrada de imóvel em 4 anos e aposentadoria em 30 anos.

== Gabarito Comentado

*Nível 1*
1. R\$ 4.000 (necessidades); R\$ 2.400 (desejos); R\$ 1.600 (poupança e investimentos).
2. $6 times 5.000 = "R$" 30.000$.
3. O *rotativo*: o retorno de quitá-lo é muito maior.
4. $"1,14"^(12) - 1 = "381,8"\%$ ao ano.
5. Objetivo específico, mensurável, atingível, relevante e com prazo.
6. Retorno garantido e alto; pressão para decidir; pedido de pagamento para "liberar" ganhos; falta de autorização.
7. ITCMD: imposto estadual sobre herança e doação; IR: imposto federal sobre renda e ganhos.
8. A perda pesa psicologicamente mais que um ganho equivalente.

*Nível 2*
9. $30.000 times "0,008" / ("1,008"^(36) - 1) = "R$" "722,39"$.
10. $90.000 times "0,008" / ("1,008"^(60) - 1) = "R$" 1.175$ (aprox.).
11. $5.000 times "1,06"^(10) = "R$" 8.954$.
12. $100.000 / "1,05"^(10) = "R$" 61.391$.
13. $"1,1126" / "1,05" - 1 = "5,96"\%$.
14. $72.000 / "0,04" = "R$" 1.800.000$.
15. $"1,05"^(12) - 1 = "79,6"\%$ ao ano.
16. $3.000 times ("1,14"^(12) - 1) = "R$" 11.454$. Conta teórica: desde janeiro de 2024, juros e encargos do rotativo e do parcelamento da fatura não podem passar de 100% da dívida original (Lei 14.690/2023), ou seja, param em R\$ 3.000.

*Nível 3*
17. A: R\$ 81.939,67 aos 35 e R\$ 493.487,85 aos 65 (aportou R\$ 60.000); B: R\$ 502.257,52 aos 65 (aportou R\$ 180.000): *tempo supera valor*.
18. Retornos negativos no início das retiradas reduzem o capital que renderia depois; a mesma média de retornos gera resultados bem diferentes dependendo da ordem; mitiga-se com reserva, flexibilidade e diversificação.
19. (1) Diagnóstico; (2) quitar o rotativo; (3) reserva de 6 meses; (4) seguros; (5) poupar 20%; (6) alocar por metas; (7) automatizar aportes; (8) revisar anualmente.
20. Leva a vender vencedores cedo, manter perdedores por esperança, evitar riscos necessários e reagir exageradamente a quedas, reduzindo o retorno.
21. 3% ao mês é cerca de 42,6% ao ano; quem é o emissor, há autorização, de onde vem o retorno, qual o lastro, quem custodia, há garantia, o histórico, o que acontece em estresse? Provavelmente é fraude.
22. *Reserva:* Tesouro Selic; *imóvel em 4 anos:* IPCA+ ou prefixado com vencimento na data, e CDBs/LCIs; *aposentadoria em 30 anos:* ações, IPCA+ longo, FIIs, exterior, previdência, com redução gradual de risco.


== Aposentadoria em Números: Acumulação, Retirada e o Custo de Adiar

=== Quanto poupar por mês

Para acumular um montante $F$ em $n$ meses com retorno real mensal $i$ e aportes mensais constantes, $ "PMT" = F dot i / ((1 + i)^n - 1) $. Para reunir *R\$ 2.000.000* (em valores de hoje) em 30 anos (360 meses) com retorno real de 0,5% ao mês (cerca de 6,2% ao ano acima da inflação), o aporte é de *R\$ 1.991 por mês*. Trata-se de uma hipótese, não de uma promessa: retornos reais variam muito e o resultado é sensível à taxa.

=== O custo de adiar

Se o mesmo objetivo for perseguido em 20 anos (240 meses), em vez de 30, o aporte sobe para *R\$ 4.329 por mês*, ou *2,17 vezes* o valor anterior. Os dez anos adicionais de acumulação inicial valem mais que o dobro do esforço mensal, porque os aportes feitos no começo rendem juros por mais tempo.

=== Quanto é preciso ter para se sustentar

Na fase de retirada, o patrimônio necessário para sustentar uma renda mensal $R$ por $n$ meses com retorno real $i$ é o valor presente de uma anuidade: $ "PV" = R dot (1 - (1 + i)^(-n)) / i $. Para retirar *R\$ 10.000 por mês* durante 30 anos (360 meses) com retorno real de 0,4% ao mês, o patrimônio necessário é de *R\$ 1.905.977* e ele se esgota ao fim do prazo. Pela regra dos 4% (retirar 4% do patrimônio inicial por ano, corrigido pela inflação), a mesma renda de R\$ 120.000 por ano exigiria *R\$ 3.000.000*, que já embute margem de segurança contra a sequência de retornos desfavoráveis (*risco de sequência*): perdas no início da retirada pesam mais que perdas no fim, porque o patrimônio já está sendo consumido.

=== Armadilhas do planejamento de aposentadoria

Usar taxa nominal sem descontar a inflação; supor retorno constante em vez de variável; ignorar impostos e taxas na fase de retirada; não prever a longevidade (a probabilidade de um dos membros de um casal viver mais de 90 anos não é desprezível); esquecer gastos com saúde, que crescem com a idade; e confundir *renda de aposentadoria do INSS* com planejamento completo. O plano deve ser revisado ao menos uma vez por ano, ajustando aportes, alocação e premissas.

== Dimensionando a Reserva e o Fluxo de Caixa Anual

=== Quanto manter na reserva de emergência

A reserva se mede em *meses de despesas essenciais*, não em reais soltos. Com despesas essenciais de R\$ 6.000 por mês, 3 meses equivalem a R\$ 18.000, 6 meses a *R\$ 36.000* e 12 meses a *R\$ 72.000*. Como regra prática, usam-se prazos maiores para quem tem renda *instável* (autônomos, comissionados, empresários) ou dependentes, e menores para quem tem renda estável e rede de proteção; a escolha depende de cada situação. Uma reserva de R\$ 36.000 aplicada a um retorno líquido de 0,8% ao mês rende cerca de *R\$ 288 por mês*, o que cobre parte da inflação sem aumentar o risco. O critério do local para guardá-la é a *liquidez diária e o baixo risco* (por exemplo, Tesouro Selic ou CDB com liquidez diária), e não a rentabilidade máxima.

=== As despesas que "aparecem" uma vez por ano

Muitos orçamentos falham porque ignoram despesas anuais: IPVA, IPTU, matrícula escolar, seguros, revisão do carro e presentes. Com IPVA de R\$ 2.400, IPTU de R\$ 1.800, matrícula de R\$ 3.000, seguros de R\$ 1.800 e revisões de R\$ 600, o total anual é de *R\$ 9.600*, ou *R\$ 800 por mês*. A solução é um *fundo de despesas anuais*: depositar uma parcela mensal e aplicá-la com liquidez. Com rendimento líquido de 0,8% ao mês, basta depositar cerca de *R\$ 765 por mês* para chegar a R\$ 9.600 em 12 meses, porque os rendimentos cobrem a diferença.

=== 13º salário, férias e renda extra

Ao receber 13º salário, abono de férias, restituição de imposto ou bônus, a decisão consciente supera o gasto por impulso: uma regra simples é *destinar uma parte a dívidas caras, uma parte à reserva e às metas e uma parte ao consumo planejado*. Dívidas de cartão rotativo e cheque especial, com juros muito acima de qualquer aplicação, têm prioridade. Como a regra de tributação do 13º salário difere da tributação mensal (exclusiva na fonte), confira a regra vigente no cálculo do líquido que entra no orçamento.

== Exercícios Complementares: Aporte para uma Meta

1. Quanto poupar por mês para ter R\$ 1.500.000 (valores de hoje) em 25 anos, com retorno real de 0,5% ao mês? *Resposta:* $"PMT" = 1.500.000 times "0,005" / ("1,005"^300 - 1) approx "R$" "2.164,52"$ por mês.

== Quanto Seguro de Vida? O Método da Reposição de Renda

=== A lógica

Seguro de vida protege *dependentes*, não o próprio segurado. A pergunta é: de quanto *capital* a família precisa para manter o padrão de vida e quitar dívidas se a renda do segurado cessar? O *método da reposição de renda* calcula o valor presente da renda a ser reposta pelo período necessário, soma as *dívidas e despesas pontuais* (financiamentos, educação, custos finais) e subtrai os *ativos já disponíveis*: $ "Capital" = "VP da renda" + "Dívidas" + "Despesas" - "Ativos líquidos" $.

=== Exemplo

Uma família precisa repor R\$ 8.000 por mês (valores de hoje) por 15 anos, com retorno real de 4% ao ano. O valor presente é $8.000 times (1 - (1 + i)^(-180)) / i approx "R$" 1.086.795$ (com $i$ a taxa mensal equivalente), ou cerca de *11,3 vezes* a renda anual de R\$ 96.000. Somam-se R\$ 150.000 de dívidas (como um financiamento) e subtraem-se R\$ 600.000 de ativos líquidos já existentes: o capital segurado necessário é de cerca de *R\$ 636.795*. A conta mostra por que a regra comum de "dez vezes a renda anual" é só um ponto de partida: o resultado depende do período de reposição, da taxa real, dos ativos e das dívidas. Contas com *dois provedores de renda*, *filhos pequenos* e *dívidas altas* tendem a precisar de capital maior.

=== Tipo de seguro e custos

Para necessidade *temporária* (enquanto há filhos dependentes e dívidas), o *seguro temporário* costuma ser bem mais barato que o de vida inteira; para necessidade *permanente* (sucessão, impostos sobre herança), a cobertura de longo prazo pode fazer sentido. Confira *carência*, *exclusões* (profissões e esportes de risco, doenças preexistentes), *beneficiários* e a *solidez da seguradora*; a decisão de comprar seguro é mais prioritária que a escolha do produto e deve vir *antes* de investir em ativos de maior risco. Os números aqui são ilustrativos.

== Quitando Dívidas: Avalanche, Bola de Neve e a Armadilha do Pagamento Mínimo

=== O cenário

Uma família deve R\$ 46.000 em quatro dívidas e paga os mínimos, mais R\$ 1.500 por mês de reforço que pode direcionar a uma delas:

#tabela(
  columns: (1.4fr, auto, auto, auto),
  header: ([Dívida], [Saldo], [Juros], [Pagamento mínimo]),
  [Cartão (rotativo)], [R\$ 8.000], [12,0% ao mês], [R\$ 300],
  [Cheque especial], [R\$ 3.000], [8,0% ao mês], [R\$ 100],
  [Empréstimo pessoal], [R\$ 15.000], [3,0% ao mês], [R\$ 500],
  [Financiamento do carro], [R\$ 20.000], [1,5% ao mês], [R\$ 800],
)

=== A armadilha do mínimo

No cartão, o juro do primeiro mês é de R\$ 8.000 × 12% = R\$ 960, *maior que o pagamento mínimo de R\$ 300*: se só o mínimo for pago, o saldo *cresce* a cada mês e a dívida nunca se extingue (em uma simulação sem o reforço, o saldo explode; na prática, a Lei 14.690/2023 limita os juros e encargos do cartão a 100% da dívida original; na simulação abaixo, os juros do cartão ficam dentro desse limite). Enquanto houver dívida com juros altos, *pagar o mínimo equivale a financiar o juro*.

=== Avalanche contra bola de neve

Na estratégia *avalanche*, o reforço vai primeiro para a dívida de *maior juro* (cartão, depois cheque especial, e assim por diante). Na *bola de neve*, vai para a de *menor saldo* (cheque especial, cartão, empréstimo, carro), que dá vitórias rápidas e motivação. A simulação mensal desses cenários, com os pagamentos mínimos liberados em cada dívida quitada reaplicados na seguinte, dá: *avalanche: 20 meses e R\$ 16.635,52 de juros totais*; *bola de neve: 21 meses e R\$ 18.902,13 de juros totais*. A avalanche economiza *R\$ 2.266,61* em juros e um mês de prazo, e a bola de neve só vale se a *motivação* fizer a diferença entre cumprir e abandonar o plano.

=== Além das duas estratégias

*Trocar dívida cara por barata* (portabilidade, consignado ou refinanciamento a juros menores) pode reduzir o custo mais do que qualquer ordem de pagamento; *negociar* descontos à vista em dívidas atrasadas; *parar de criar nova dívida* (cortar o uso do rotativo); e *manter uma reserva mínima* para não voltar ao cartão diante de um imprevisto. Os números são ilustrativos.

== Teoria da Perspectiva em Números: Por que Perdas Doem Mais que Ganhos Alegram

=== A função valor

Na *teoria da perspectiva* (Kahneman e Tversky), as pessoas avaliam *ganhos e perdas em relação a um ponto de referência*, e não a riqueza final, e sentem a perda de forma *mais intensa* que um ganho do mesmo tamanho (*aversão à perda*). Uma forma funcional usual é $v(x) = x^alpha$ para ganhos e $v(x) = -lambda (-x)^alpha$ para perdas, com estimativas clássicas de $alpha approx "0,88"$ e $lambda approx "2,25"$ (os valores variam entre estudos e indivíduos; aqui são usados como ilustração):

#tabela(
  columns: (auto, auto),
  header: ([Ganho ou perda], [Valor percebido]),
  [R\$ 50], [31,3],
  [R\$ 100], [57,5],
  [R\$ 200], [105,9],
  [R\$ -50], [-70,4],
  [R\$ -100], [-129,5],
  [R\$ -200], [-238,3],
)

Um ganho de R\$ 100 vale 57,5 em "utilidade percebida", e uma perda de R\$ 100 vale -129,5: a perda pesa cerca de 2,25 vezes mais. A função é *côncava nos ganhos* (sensibilidade decrescente) e *convexa nas perdas*.

=== Recusar uma boa aposta

Considere uma aposta com chance de 50% de ganhar R\$ 150 e de 50% de perder R\$ 100. O valor esperado é de R\$ 25, positivo; mas o *valor percebido* é $"0,5" times "82,2" + "0,5" times (-"129,5") = -"23,6"$, *negativo*: a pessoa recusa. Para aceitar, o ganho teria de ser de cerca de *R\$ 251* para 50% de chance de perder R\$ 100. Em investimentos, a aversão à perda ajuda a explicar por que investidores *vendem ganhadores cedo* (para "realizar" o ganho) e *seguram perdedoras* (para não realizar a perda), o *efeito disposição*, e por que preferem *não olhar* a carteira em momentos de queda.

=== Como lidar na prática

Definir *regras de decisão* antes (alocação-alvo, limites de perda, rebalanceamento por bandas), *olhar a carteira com menos frequência* (a frequência de consulta aumenta a chance de ver perdas e reagir), *comparar com o objetivo de longo prazo* (e não com o preço de compra) e usar *automação* (aportes mensais) reduzem o efeito. Os parâmetros são médias de experimentos e variam entre pessoas; os números são ilustrativos.

== Estudo de Caso Resolvido: Um Casal de 35 Anos

*Situação.* Um casal de 35 anos tem renda líquida de *R\$ 12.000*, despesas de *R\$ 7.500*, dívida de cartão de *R\$ 6.000* (14% ao mês), reserva de *R\$ 15.000* e meta de aposentar-se aos 65 anos com renda de *R\$ 6.000 por mês* em valores de hoje (retorno real de 4% ao ano).

*Passo 1 — Capacidade de poupança.* $12.000 - 7.500 = 4.500$ (em reais) por mês (37,5% da renda).

*Passo 2 — Dívida cara.* Quitar os R\$ 6.000 do cartão *com a reserva* economiza juros de $6.000 times 14\% = 840$ por mês; depois, recompor a reserva. É o *retorno garantido mais alto* disponível.

*Passo 3 — Reserva.* A meta é de seis meses de despesas: $6 times 7.500 = 45.000$. Com R\$ 15.000 menos R\$ 6.000 usados na dívida, restam R\$ 9.000; faltam R\$ 36.000, que, a R\$ 1.500 por mês, levam $36.000 / 1.500 = 24$ meses.

*Passo 4 — Aposentadoria.* Patrimônio-alvo: $72.000 / "0,04" = 1.800.000$; aporte de *R\$ 2.626,70 por mês* (valores de hoje) por 30 anos. Plano mensal: R\$ 1.500 (reserva) + R\$ 2.626,70 (aposentadoria) = R\$ 4.126,70, dentro da capacidade de R\$ 4.500; sobram R\$ 373 para lazer e imprevistos. Após 24 meses, a reserva fica completa e os R\$ 1.500 vão para as metas de médio prazo (educação, imóvel).

*Passo 5 — Proteção.* *Seguro de vida e invalidez* com 5 a 10 vezes a renda anual de cada um; revisão anual do plano. *Alocação:* reserva em Tesouro Selic; aposentadoria em previdência e carteira diversificada (IPCA+, ações, exterior), com redução gradual de risco após os 55 anos.

*Conclusão.* O plano é *factível* se houver disciplina; os maiores riscos são *interromper aportes em quedas*, *usar a reserva para consumo* e *não proteger a renda*.

== Resumo e Leituras Recomendadas

#checklist[
  - Orçamento, quitação de dívidas caras e reserva de emergência vêm antes de ativos de risco.
  - Metas têm prazo, valor e instrumento; use $"PMT" = "VF" i / ((1 + i)^n - 1)$ e pense em valores reais.
  - O tempo é o maior aliado dos juros compostos: começar cedo vale mais que aportar muito depois.
  - Vieses (aversão à perda, manada, excesso de confiança) são os maiores inimigos; automatize e escreva um plano.
  - Verifique autorização, desconfie de promessas de retorno garantido e proteja suas senhas e dados.
]

*Leituras recomendadas*
- KAHNEMAN, Daniel. _Rápido e Devagar_. Objetiva.
- THALER, Richard; SUNSTEIN, Cass. _Nudge_. Objetiva.
- HOUSEL, Morgan. _A Psicologia Financeira_. Harper Collins.
- BOGLE, John. _The Little Book of Common Sense Investing_. Wiley.
- Portais: Banco Central (Cidadania Financeira), CVM (Educação financeira e alertas), B3 (Educação) e Planejar.


= Direito Societário e Contratos Financeiros

#objetivos(
  [Distinguir os tipos societários e descrever os órgãos, direitos e deveres em uma sociedade anônima.],
  [Explicar direitos dos minoritários, poder de controle, acordos de acionistas, ofertas públicas e operações societárias.],
  [Compreender a recuperação judicial e a falência, com a ordem de pagamento dos credores.],
  [Reconhecer os principais contratos, títulos de crédito e garantias do mercado financeiro e seus efeitos na prática.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes e aviso.* Leis e prazos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. O capítulo é *educacional e não substitui aconselhamento jurídico*; em casos reais, consulte advogado.
]

== Contexto e Conceitos

=== O que é e para que existe

O *direito societário* regula a *criação e o funcionamento das empresas* e as relações entre sócios, administradores, credores e terceiros. Os *contratos financeiros* regulam as obrigações de crédito e investimento. Para o investidor, eles definem *quais direitos tem uma ação* (voto, dividendos, saída), *quem manda na empresa*, *como os minoritários são protegidos*, *o que acontece em uma crise* (recuperação judicial) e *como um empréstimo é garantido e cobrado*. A ação não é só um preço: é um *pacote de direitos jurídicos*.

=== Como surgiu e evoluiu

As sociedades por ações modernas remontam à *Companhia Holandesa das Índias Orientais* (1602), com responsabilidade limitada ao capital. No Brasil, o *Código Comercial de 1850*, o *Decreto-Lei 2.627/1940* e a *Lei 6.404/1976 (Lei das S.A.)*, reformada pelas *Leis 10.303/2001* e *11.638/2007*, estruturam o regime. O *Código Civil de 2002* regula as demais sociedades. A *Lei 11.101/2005* modernizou a recuperação judicial e a falência, e a *Lei 14.112/2020* a alterou. O *Novo Mercado* (2000) elevou os padrões de governança.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Sociedade limitada (Ltda.)], [Sociedade de quotas, regida pelo Código Civil],
  [Sociedade anônima (S.A.)], [Capital dividido em ações; companhia aberta ou fechada],
  [Companhia aberta], [Com valores mobiliários admitidos à negociação pública; registrada na CVM],
  [Capital social e ação], [Valor de ingresso dos sócios; fração do capital],
  [Assembleia geral], [Órgão deliberativo máximo dos acionistas],
  [Conselho de administração e diretoria], [Órgão de orientação e fiscalização; órgão executivo],
  [Conselho fiscal], [Órgão fiscalizador, instalável a pedido de acionistas],
  [Acionista controlador], [Quem detém a maioria dos votos e dirige a companhia],
  [Acionista minoritário], [Sem poder de controle],
  [Acordo de acionistas], [Contrato entre acionistas sobre voto, compra e venda de ações],
  [Direito de retirada], [Direito de sair da empresa recebendo o valor das ações, em certos casos],
  [Tag along e OPA], [Direito de vender pelo preço do controlador; oferta pública de aquisição],
  [Abuso de poder de controle], [Uso do controle para prejudicar a companhia ou os minoritários],
  [Fusão, incorporação, cisão e transformação], [Reorganizações societárias],
  [Recuperação judicial], [Procedimento para evitar a falência de empresa viável],
  [Falência], [Liquidação judicial do patrimônio para pagar credores],
  [Títulos de crédito], [Cheque, nota promissória, duplicata, letra de câmbio, CCB],
  [Garantia real e pessoal], [Bem vinculado à dívida; compromisso de terceiro],
  [Prescrição e execução], [Perda do prazo de cobrar; cobrança judicial de título],
)

== Mecânica Detalhada

=== Tipos societários

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Tipo], [Características], [Uso típico]),
  [Sociedade limitada], [Responsabilidade dos sócios limitada ao capital subscrito (com solidariedade até a integralização)], [Pequenas e médias empresas],
  [S.A. fechada], [Ações sem negociação pública], [Médias e grandes empresas, joint ventures],
  [S.A. aberta], [Ações negociadas em mercado; exige registro na CVM e divulgação], [Grandes empresas que captam no mercado],
  [Sociedade em conta de participação], [Sócio ostensivo e sócios participantes ocultos], [Projetos específicos],
  [Cooperativa], [Sociedade de pessoas, sem fins lucrativos], [Cooperativas de crédito e agrícolas],
  [Sociedade Anônima do Futebol e outras], [Regimes específicos], [Setores regulados],
)

=== Órgãos de uma S.A.

- *Assembleia geral:* aprova as demonstrações, elege administradores e conselheiros, decide sobre dividendos, alterações do estatuto, fusões e aumentos de capital.
- *Conselho de administração:* obrigatório em companhias abertas; fixa a orientação geral, elege a diretoria e fiscaliza a gestão.
- *Diretoria:* representa a companhia e executa as decisões.
- *Conselho fiscal:* fiscaliza a administração; pode ser permanente ou instalado a pedido de acionistas.
- *Comitês e auditoria independente:* apoiam a governança, especialmente em companhias abertas.

=== Direitos do acionista

- *Essenciais (não podem ser suprimidos pelo estatuto):* participação nos lucros, no acervo em liquidação, fiscalização, preferência na subscrição e *retirada* nos casos previstos.
- *Voto:* ações ordinárias votam; preferenciais, em regra, não (com exceções).
- *Dividendo obrigatório (art. 202):* a parcela fixada no estatuto; se o estatuto for omisso, *50%* do lucro líquido ajustado; se a assembleia introduz a regra, o piso é de *25%* (muitos estatutos fixam 25%). Pode não ser pago no exercício em que for incompatível com a situação financeira, com parecer do conselho fiscal.
- *Informação:* acesso a demonstrações e fatos relevantes.
- *Proteção dos minoritários:* *tag along* (80% por lei; 100% no Novo Mercado e Nível 2), direito de eleger membros do conselho em certas condições, *ação de responsabilidade* contra administradores e controladores.

=== Controle, acordo de acionistas e abuso de poder

O *controle* pertence a quem tem a maioria dos votos nas deliberações e o poder de eleger a maioria dos administradores. O *acordo de acionistas* (arquivado na sede) pode regular voto em bloco, direito de preferência, restrições à venda e formação de *bloco de controle*. O *controlador* tem *deveres e responsabilidades*; o *abuso de poder* (por exemplo, orientar a companhia a prejudicar minoritários) gera responsabilização.

=== Operações societárias e ofertas

- *Aumento de capital:* por subscrição de novas ações; os acionistas têm *direito de preferência*.
- *Incorporação, fusão e cisão:* alteram a estrutura; exigem aprovação em assembleia e podem gerar *direito de retirada*.
- *OPA:* para aquisição de controle, cancelamento de registro, saída do segmento, entre outras situações.
- *Conferência (nesta sessão, no texto consolidado da Lei 6.404/1976 publicado pela Câmara dos Deputados):* o *art. 254-A* da Lei 6.404/1976 condiciona a alienação de controle de companhia aberta à OPA dos acionistas com voto a *preço mínimo de 80%* do valor pago por ação do bloco de controle; a *Resolução CVM 215* disciplina a OPA obrigatória por alienação de controle. No mesmo texto foram conferidos o *art. 202* (dividendo obrigatório: parcela fixada no estatuto ou, se omisso, metade do lucro líquido ajustado), o *art. 15, § 2º* (ações preferenciais sem voto limitadas a 50% do total) e o *art. 135* (quórum de *instalação*, em primeira convocação, de 2/3 do total de votos das ações com direito a voto, para reforma do estatuto, conforme redação da Lei 14.195/2021). A *Resolução CVM 215/2024* (texto consolidado com a Res. CVM 230/25, publicado pela CVM) foi lida em parte: o art. 4º classifica como *OPA obrigatórias* a de cancelamento de registro, a por aumento de participação e a por alienação de controle, e, nas alienações com pagamento em dinheiro, o preço da OPA deve ser *ao menos 80% do preço pago ao controlador, atualizado pela taxa Selic* desde o pagamento ao controlador até a liquidação financeira da OPA. Como a lei e a regulamentação mudam, confira a redação vigente.
- *Fechamento de capital:* exige OPA a preço justo.
- *Ofertas públicas de distribuição:* reguladas pela CVM.

=== Recuperação judicial e falência

A *recuperação judicial* (Lei 11.101/2005, alterada pela Lei 14.112/2020) permite à empresa viável renegociar dívidas sob proteção judicial. Principais etapas:
1. *Pedido* ao juiz, com demonstrações e lista de credores.
2. *Deferimento do processamento* e *suspensão das execuções* por 180 dias (_stay period_), prorrogável.
3. *Plano de recuperação* apresentado em 60 dias.
4. *Assembleia de credores* (classes: trabalhistas, garantia real, quirografários e microempresas) vota o plano.
5. *Homologação* pelo juiz; o cumprimento é fiscalizado por até dois anos.
Se o plano é rejeitado, os credores podem apresentar um plano alternativo (art. 56, §§ 4º a 7º); sem plano aprovado, ou com o descumprimento do plano, pode ocorrer a *falência*.

*Ordem de pagamento na falência:* (1) créditos trabalhistas (até o limite legal de 150 salários mínimos por credor) e acidentários; (2) créditos com garantia real, até o valor do bem; (3) créditos tributários; (4) créditos quirografários; (5) multas; (6) créditos subordinados. *Despesas da massa* e restituições têm precedência. Detalhes e prioridades específicas exigem análise do texto legal e da jurisprudência.

=== Títulos de crédito e contratos financeiros

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Instrumento], [Função], [Observação]),
  [Cheque], [Ordem de pagamento à vista], [Prazo de apresentação; prescrição de 6 meses após o prazo para a execução],
  [Nota promissória], [Promessa de pagamento], [Título executivo],
  [Duplicata], [Título de crédito originado em venda a prazo], [Pode ser descontada e escritural],
  [Letra de câmbio], [Ordem de pagamento a prazo], [Pouco usada hoje; origem da LC bancária],
  [CCB (Cédula de Crédito Bancário)], [Instrumento de crédito de bancos], [Título executivo extrajudicial; Lei 10.931/2004],
  [Contrato de mútuo], [Empréstimo de dinheiro], [Juros, prazo e garantias definidos],
  [Debênture], [Título de dívida de companhia], [Escritura e agente fiduciário],
  [Contrato de derivativos (ISDA, B3)], [Operações a termo, swaps, opções], [Registro e garantias],
)

*Garantias reais:* *hipoteca* (imóvel), *penhor* (bens móveis), *alienação fiduciária* (a propriedade resolúvel fica com o credor), *cessão fiduciária de recebíveis* e *anticrese*. *Garantias pessoais:* *aval* (em títulos) e *fiança* (em contratos); o fiador pode ter benefício de ordem, salvo renúncia. A *execução* de título extrajudicial segue o Código de Processo Civil; há *prazos prescricionais* para a cobrança.

=== Governança corporativa

O *IBGC* (Instituto Brasileiro de Governança Corporativa) recomenda *transparência, equidade, prestação de contas e responsabilidade corporativa*. Práticas incluem conselho com membros independentes, comitê de auditoria, política de partes relacionadas, remuneração alinhada e canal de denúncias.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Sociedades por ações], [Lei 6.404/1976 (e Leis 10.303/2001 e 11.638/2007)],
  [Sociedades em geral], [Código Civil (Lei 10.406/2002)],
  [Mercado de valores mobiliários], [Lei 6.385/1976 e resoluções da CVM],
  [Recuperação judicial e falência], [Lei 11.101/2005 e Lei 14.112/2020],
  [Cédula de Crédito Bancário], [Lei 10.931/2004],
  [Alienação fiduciária de imóveis], [Lei 9.514/1997],
  [Cheque, nota promissória e duplicata], [Lei do Cheque (7.357/1985), Decreto 57.663/1966 (LUG), Lei das Duplicatas (5.474/1968)],
  [Ofertas e OPA], [Resoluções da CVM],
  [Governança], [Regulamentos da B3 e código do IBGC],
)

== Matemática do Direito Societário

=== Controle e porcentagem de capital

Em uma companhia com 50% das ações ordinárias (votantes) e 50% preferenciais (sem voto), *basta mais de 25% do capital total* (isto é, mais de 50% das ordinárias) para controlar as votações; a diferença entre *direito de voto* e *direito econômico* é a chave da estrutura. Com pouco mais de 25% do capital total, o controlador controla 100% do negócio na prática, mas só tem 25% do fluxo de caixa.

=== Diluição em aumento de capital

Companhia com 100 ações e valor de mercado de R\$ 1.000 (R\$ 10 por ação) emite 50 novas ações a R\$ 8. O valor total vira $1.000 + 50 times 8 = 1.400$ e o preço teórico, $1.400 / 150 = "9,33"$. Um acionista com 10 ações (10%): se *não acompanha*, passa a ter $10 / 150 = "6,67"\%$ e perde $10 times (10 - "9,33") = "6,67"$ em valor (diluição econômica) e 3,33 pontos de participação; se *acompanha* (subscreve 5 ações a R\$ 8, pagando R\$ 40), mantém 10% e suas 15 ações valem $15 times "9,33" = 140$, igual aos R\$ 100 que já tinha mais os R\$ 40 pagos: *sem perda*. O *direito de preferência* protege contra a diluição.

=== Ordem de pagamento na falência

Ativos realizáveis de R\$ 1.000: créditos trabalhistas de R\$ 200; credor com garantia real de R\$ 500 (bem de R\$ 500); tributos de R\$ 150; quirografários de R\$ 800. Pagam-se R\$ 200 (trabalhistas), R\$ 500 (garantia real) e R\$ 150 (tributos), restando R\$ 150 para quirografários de R\$ 800: *recuperam 18,75%*; os subordinados e os sócios nada recebem. A posição na fila decide a recuperação.

=== Valor de retirada e OPA

No direito de retirada, o reembolso é, em regra, o *valor patrimonial* (ou o econômico, conforme o estatuto) por ação. Se o patrimônio líquido é de R\$ 2.000 milhões e há 100 milhões de ações, o valor de reembolso é de R\$ 20 por ação, que pode ser maior ou menor que o preço de mercado; o acionista dissidente compara os dois. Em uma OPA, o *preço justo* considera o valor econômico; um preço de R\$ 30 contra uma cotação de R\$ 24 representa *prêmio de 25%*.

=== Juros e prescrição

Cobrança de uma duplicata de R\$ 10.000 vencida há 90 dias com juros de mora de 1% ao mês, multa de 2% e correção de 0,5% ao mês: valor atualizado $= 10.000 times (1 + "0,02") + 10.000 times "0,01" times 3 + 10.000 times "0,005" times 3 = 10.200 + 300 + 150 = 10.650$ (cálculo simplificado de juros simples; contratos e leis definem a forma de cálculo).

== Exemplos Graduados

=== Nível 1 — Direitos de uma ação

Uma ação ON dá direito a voto, dividendo obrigatório (a parcela do estatuto; 50% do lucro líquido ajustado se o estatuto é omisso, com piso de 25% se a regra for introduzida pela assembleia), subscrição e retirada nos casos previstos; uma ação PN, em geral, não vota, mas tem prioridade nos dividendos (por exemplo, dividendos 10% maiores ou mínimo prioritário). Em companhia do Novo Mercado, só há ações ON, com tag along de 100%.

=== Nível 2 — Quem manda

Companhia A: 60% ON do controlador, 40% ON em circulação e PN em separado. O controlador tem a maioria dos votos; os minoritários podem eleger um membro do conselho em condições previstas em lei e podem pedir a instalação do conselho fiscal. Companhia B (Novo Mercado): ações só ON, free float de 25% e conselho com membros independentes: menos espaço para o abuso de controle.

=== Nível 3 — Diluição e preferência

Emissão de 50 ações a R\$ 8 sobre 100 ações a R\$ 10: preço teórico de R\$ 9,33. O acionista com 10% que não acompanha é diluído para 6,67% e perde cerca de R\$ 6,67 em valor; quem acompanha mantém a posição. Se a emissão fosse a R\$ 10 (preço de mercado), não haveria diluição econômica. *Emissões com desconto beneficiam quem as subscreve.*

=== Nível 4 — Recuperação judicial de uma empresa

Uma empresa em recuperação tem dívida de R\$ 2 bilhões: R\$ 200 milhões trabalhistas, R\$ 600 milhões com garantia real, R\$ 1,2 bilhão quirografários. O plano propõe pagar trabalhistas em 12 meses, garantia real em 10 anos com carência e quirografários com *deságio de 60%* em 15 anos (valor presente de cerca de 20% do nominal a uma taxa de 10%). A assembleia vota por classe; se a classe de quirografários rejeita, o juiz pode aplicar o *cram down* (aprovação forçada) se os requisitos legais forem cumpridos. Para credores, a análise combina *taxa de recuperação*, *prazo* e *risco de descumprimento* (falência posterior).

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Brasil, 2000 — Novo Mercado], [Criação do segmento com regras de governança para atrair investidores], [Direitos dos minoritários valorizam as empresas],
  [Brasil, 2008–2012 — Casos de abuso de controle e OPAs], [Processos na CVM e na Justiça envolvendo preço de OPA e direitos de minoritários], [Preço justo e transparência importam],
  [Brasil, 2013–2016 — OGX (2013), Oi e Sete Brasil (2016)], [Grandes recuperações judiciais, com dívida de dezenas de bilhões], [Credores têm perdas altas; classes e garantias definem recuperação],
  [Brasil, 2023 — Americanas], [Pedido de recuperação judicial após inconsistências contábeis; discussão sobre responsabilidade de administradores e controladores], [Responsabilidade por falhas de governança],
  [EUA, 2001 — Enron], [Falência após fraude; Lei Sarbanes-Oxley], [Governança, auditoria e conflitos de interesse],
  [Brasil, 2020 — Lei 14.112], [Reformou a recuperação judicial e a falência], [As regras evoluem; conferir a lei vigente],
  [Brasil, 2010–2020 — Fusões de grandes empresas], [Operações com relação de troca e direito de retirada], [Atenção à relação de troca e ao tratamento dos minoritários],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Usar Cada Estrutura

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Estrutura], [Vantagem], [Desvantagem], [Uso]),
  [Sociedade limitada], [Simples e barata], [Menor acesso ao mercado], [Pequenas empresas],
  [S.A. fechada], [Flexibilidade e governança], [Sem liquidez pública], [Empresas familiares e de projeto],
  [S.A. aberta], [Acesso a capital e liquidez], [Custos de divulgação e exposição], [Empresas que captam no mercado],
  [Holding], [Planejamento patrimonial e controle], [Custos e riscos fiscais], [Grupos familiares e empresariais],
  [SPE], [Isolamento do risco do projeto], [Estruturação], [Project finance e incorporação],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Procedimento], [Objetivo], [Resultado para credores]),
  [Recuperação extrajudicial], [Acordo com credores sem processo longo], [Homologado com a adesão de mais da metade dos créditos de cada espécie abrangida, obriga também os demais credores dessas espécies],
  [Recuperação judicial], [Preservar empresa viável], [Renegociação com deságio e prazos],
  [Falência], [Liquidar ativos], [Pagamento pela ordem legal],
  [Execução individual], [Cobrar um credor], [Pode ser suspensa na recuperação],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Comprar ações sem verificar tipo, direitos e acordo de acionistas.
2. Achar que ações PN sempre valem menos (têm prioridade em dividendos).
3. Ignorar o tag along e o direito de retirada.
4. Desconhecer a ordem de pagamento de credores na falência.
5. Dar aval ou fiança sem entender a responsabilidade solidária.
6. Assinar contratos de crédito sem ler cláusulas de vencimento antecipado.
7. Ignorar a diluição em aumentos de capital.
8. Achar que a recuperação judicial protege o acionista ou o credor quirografário.

*Casos-limite*
- *Ações com direitos especiais (golden share):* dão poder de veto ao Estado ou a um acionista.
- *Classes de ações com voto plural:* permitem controle com menos capital; a Lei 14.195/2021 passou a admiti-las no Brasil, com limite de 10 votos por ação e condições (art. 110-A da Lei 6.404/1976).
- *Desconsideração da personalidade jurídica:* o patrimônio dos sócios responde em abuso ou confusão patrimonial.
- *Conflito de interesses em operações com partes relacionadas:* exige aprovação independente.
- *Créditos extraconcursais:* certos créditos pós-pedido têm prioridade.
- *Crédito com garantia fiduciária na recuperação:* o credor fiduciário tem tratamento próprio e não se sujeita ao plano em regra.

== Exercícios

*Nível 1 — Básico*
1. Qual a diferença entre S.A. aberta e fechada?
2. O que é tag along e qual o percentual legal mínimo para ações ordinárias?
3. Qual a função do conselho fiscal?
4. O que é o direito de retirada?
5. Cite três títulos de crédito.
6. O que é alienação fiduciária?
7. Quanto tempo dura, em regra, a suspensão de execuções na recuperação judicial?
8. Qual a diferença entre aval e fiança?

*Nível 2 — Intermediário*
9. Com 50% ON e 50% PN, quanto do capital total é necessário para controlar a votação?
10. Companhia com 100 ações a R\$ 10 emite 50 a R\$ 8: preço teórico e diluição de quem tem 10 ações e não acompanha.
11. Na falência, ativos de R\$ 1.000, trabalhistas de R\$ 200, garantia real de R\$ 500, tributos de R\$ 150 e quirografários de R\$ 800: percentual recuperado pelos quirografários.
12. PL de R\$ 2.000 milhões e 100 milhões de ações: valor patrimonial por ação. Prêmio de uma OPA a R\$ 30 sobre R\$ 24.
13. Ordem de pagamento dos credores na falência.
14. Quais as classes de credores na recuperação judicial?
15. Cálculo simplificado de uma duplicata de R\$ 10.000 vencida há 90 dias (multa 2%, mora 1% ao mês, correção 0,5% ao mês).
16. O que o Novo Mercado exige quanto a tipos de ações e tag along?

*Nível 3 — Avançado*
17. Explique a diferença entre controle econômico e controle político em estruturas com ações PN.
18. Quando o preço de emissão abaixo do mercado gera diluição econômica? Demonstre.
19. Compare recuperação judicial e extrajudicial.
20. Discuta a responsabilidade dos administradores por falhas de governança.
21. Um credor quirografário de R\$ 1 milhão aceita um plano com deságio de 60% e pagamento em 15 anos. Qual o valor presente a 10% ao ano (sem carência)?
22. Quais cuidados ter ao assinar um contrato de crédito com aval pessoal?

== Gabarito Comentado

*Nível 1*
1. A *aberta* tem valores mobiliários negociados publicamente, com registro na CVM e divulgação; a *fechada* não.
2. Direito de vender as ações ao mesmo preço (proporcional) pago ao controlador na alienação de controle; a lei prevê *80%* para ON; Novo Mercado e Nível 2, *100%*.
3. Fiscalizar os atos da administração e opinar sobre demonstrações e propostas.
4. Direito de sair da companhia recebendo o valor das ações em hipóteses previstas em lei.
5. Cheque, nota promissória, duplicata, letra de câmbio, CCB.
6. Garantia pela qual a propriedade do bem fica com o credor até a quitação.
7. *180 dias*, prorrogável.
8. *Aval:* garantia em títulos de crédito; *fiança:* garantia em contratos; ambos são pessoais.

*Nível 2*
9. *Mais de 25%* do capital total (mais da metade das ordinárias).
10. Preço teórico R\$ 9,33; participação de 10% cai para 6,67%; perda de valor de cerca de R\$ 6,67.
11. $(1.000 - 200 - 500 - 150) / 800 = 150 / 800 = "18,75"\%$.
12. $2.000 / 100 = "R$" 20$ por ação; prêmio $(30 - 24) / 24 = 25\%$.
13. Despesas da massa e restituições; trabalhistas (até 150 SM) e acidentários; garantia real; tributários; quirografários; multas; subordinados.
14. Trabalhistas; garantia real; quirografários (e privilégio); microempresas e empresas de pequeno porte.
15. $10.200 + 300 + 150 = "R$" 10.650$ (simplificado).
16. Apenas ações ordinárias e tag along de 100%, além de free float mínimo e conselho com independentes.

*Nível 3*
17. *Controle político:* poder de voto; *controle econômico:* participação nos fluxos de caixa. Com PN sem voto, o controlador pode ter pouco mais de 25% do capital e a maioria dos votos, separando o poder do investimento (o que cria riscos de agência).
18. Quando o preço de emissão é menor que o valor por ação antes da emissão: $P_("novo") = (V + n S) / (N + n)$ cai abaixo de $P$ se $S < P$; quem não subscreve perde $N times (P - P_("novo"))$; se $S = P$, não há diluição.
19. A *judicial* usa juiz e suspensão das execuções; vincula todos pela maioria por classe; é mais lenta e cara. A *extrajudicial* é um acordo negociado fora do processo e levado à homologação do juiz: sem quórum, vincula só quem aderiu; com a adesão de mais da metade dos créditos de cada espécie abrangida, obriga *todos* os credores dessas espécies (art. 163 da Lei 11.101/2005, redação da Lei 14.112/2020).
20. Os administradores têm deveres de diligência e lealdade e podem responder por danos causados por culpa ou dolo, violação da lei ou do estatuto; a ação de responsabilidade pode ser proposta por acionistas; a aprovação de contas não elimina responsabilidade por fraude ou simulação.
21. Pagamento de 40% do valor ao longo de 15 anos (R\$ 400 mil totais); se for 15 parcelas iguais de R\$ 26.667 ao fim de cada ano, o VP a 10% é $26.667 times "7,606" = 202.800$ (cerca de 20% do nominal).
22. Entenda que a responsabilidade pode ser total e solidária; verifique renúncia ao benefício de ordem; limite do valor; vencimento antecipado; informações sobre o devedor; efeitos em patrimônio e família.


== Rodadas de Investimento: Cap Table, Diluição, Preferência de Liquidação e Vesting

=== Pre-money, post-money e participação

Em empresas em crescimento, rodadas sucessivas de capital definem quanto cada sócio detém. O *valor pre-money* é o valor da empresa antes do aporte, e o *post-money* é o valor após: $"post" = "pre" + "aporte"$. A participação do investidor é $"aporte" / "post"$. Em uma rodada *seed* de R\$ 2 milhões com pre-money de R\$ 8 milhões, o post-money é de R\$ 10 milhões e o investidor fica com *20%*. Se o contrato exige um *pool de opções* de 10% do post-money (reserva de ações para futuros colaboradores, criada antes do aporte e, portanto, diluindo apenas os fundadores), a tabela de capitalização (*cap table*) fica em *70% fundadores, 20% investidor e 10% pool*. O pre-money efetivo para os fundadores é de R\$ 7 milhões ($8 - "0,1" times 10$): quem negocia o contrato compara o pre-money *nominal* com o *efetivo*.

=== Diluição nas rodadas seguintes

Em uma rodada *Série A* de R\$ 10 milhões com pre-money de R\$ 30 milhões, o post-money é de R\$ 40 milhões e o novo investidor fica com *25%*, diluindo todos os demais em 25%: fundadores caem de 70% para *52,5%*, o seed de 20% para *15%* e o pool de 10% para *7,5%*. A diluição é o preço de captar; ela só faz sentido se o valor da empresa crescer mais do que a fração cedida.

=== Preferência de liquidação

Investidores costumam negociar *preferência de liquidação* (por exemplo, 1x sem participação): na venda ou liquidação, recebem *o maior* entre seu aporte e sua participação convertida. Com saída de R\$ 20 milhões, a Série A recebe $max(10, "0,25" times 20) = "R$" 10$ milhões (a preferência); os R\$ 10 milhões restantes são divididos entre os demais na proporção de suas participações: fundadores *R\$ 7,0 milhões*, seed *R\$ 2,0 milhões* e pool *R\$ 1,0 milhão*, bem menos do que suas participações nominais (52,5% de R\$ 20 milhões seriam R\$ 10,5 milhões). Com saída de R\$ 100 milhões, a Série A converte e recebe $"0,25" times 100 = "R$" 25$ milhões; os fundadores recebem R\$ 52,5 milhões. A preferência protege o investidor em saídas modestas e *transfere valor dos fundadores* quando o negócio vai mal.

=== Vesting, cliff e opções

Para alinhar incentivos, as ações ou opções de fundadores e colaboradores são adquiridas gradualmente (*vesting*), em geral em 4 anos, com *cliff* de 1 ano (nada é adquirido antes do primeiro aniversário). Quem sai no mês 18 em um plano de 48 meses com cliff de 12 tem direito a $18 / 48 = "37,5"%$ do total. *Drag along* e *tag along* ordenam a venda conjunta, e o *term sheet* resume as condições (avaliação, preferência, governança, vesting) antes dos contratos definitivos. As regras tributárias de opções de colaboradores e da participação societária devem ser conferidas em norma vigente, e os contratos exigem assessoria jurídica; os números aqui são ilustrativos.

== Alienação Fiduciária na Prática: Execução, Leilão e Perda Dado o Calote

=== O mecanismo

Na *alienação fiduciária*, o devedor transfere ao credor a *propriedade resolúvel* do bem (imóvel ou veículo) como garantia: se não pagar, o credor *consolida a propriedade* e *vende o bem* em leilão, ficando com o necessário para quitar a dívida e *devolvendo* o saldo ao devedor, se houver. É uma garantia mais eficiente que a hipoteca em tempo e custo de execução, e por isso *reduz o risco de crédito* e os *juros* de financiamentos imobiliários e de veículos. Os prazos, as formalidades e as regras de leilão são definidos em lei e na jurisprudência; confira a legislação vigente.

=== Quanto o credor recupera

Considere um imóvel avaliado em R\$ 1.000.000, com dívida de R\$ 700.000. Se o bem for vendido em leilão com *desconto de 20%* sobre a avaliação (R\$ 800.000) e os *custos de execução e venda* forem de 8%, o valor líquido é de R\$ 736.000, que cobre a dívida de R\$ 700.000 e deixa uma sobra de R\$ 36.000 a devolver ao devedor: a *perda dado o calote (LGD)* do credor é *zero*. Com uma dívida de R\$ 950.000 (*LTV alto*, de 95%), a recuperação é de R\$ 736.000 e a perda de R\$ 214.000 (22,5% da dívida). O *LTV (loan to value)* e o *desconto de liquidação* são, portanto, os parâmetros centrais do risco do financiamento com garantia, e por isso os bancos exigem *entrada* e limitam o LTV.

=== Para o investidor

Em *CRIs* e *fundos de recebíveis* lastreados em financiamentos com alienação fiduciária, a *qualidade da garantia* (localização, liquidez, LTV e custo de execução) pesa tanto quanto a *qualidade do devedor*. Em uma crise de preços de imóveis, o LTV efetivo sobe, os descontos em leilão aumentam e a perda cresce. Os números são ilustrativos.

== Debêntures e Covenants: Quando o Descumprimento Antecipa o Vencimento

=== A escritura e o agente fiduciário

A *escritura de emissão* de uma debênture define remuneração, prazo, garantias e as *cláusulas restritivas (covenants)*. O *agente fiduciário* representa os debenturistas, acompanha o cumprimento e pode convocar *assembleia* se houver descumprimento. Os *covenants financeiros* mais comuns limitam a alavancagem (dívida líquida sobre EBITDA) e exigem cobertura mínima de juros; o descumprimento pode levar ao *vencimento antecipado* (a dívida passa a ser exigível de imediato), à necessidade de *waiver* (perdão) ou à *renegociação*.

=== Teste de covenant: alavancagem

Suponha um covenant de dívida líquida/EBITDA máxima de 3,5x, medida a cada trimestre. Com EBITDA de R\$ 400 milhões, a dívida líquida de R\$ 1.200 milhões, de R\$ 1.380 milhões ou de R\$ 1.600 milhões leva a:

#tabela(
  columns: (auto, auto, auto),
  header: ([Dívida líquida], [Dívida/EBITDA], [Situação]),
  [R\$ 1.200], [3,00x], [Cumpre],
  [R\$ 1.380], [3,45x], [Cumpre],
  [R\$ 1.600], [4,00x], [Descumpre],
)

=== A queda do EBITDA também quebra o covenant

Com a dívida líquida fixa em R\$ 1.400 milhões, a queda do EBITDA *pode violar* o limite:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([EBITDA], [Dívida líquida], [Dívida/EBITDA], [Situação]),
  [R\$ 400], [R\$ 1.400], [3,50x], [Cumpre],
  [R\$ 360], [R\$ 1.400], [3,89x], [Descumpre],
  [R\$ 330], [R\$ 1.400], [4,24x], [Descumpre],
)

Para o *investidor em crédito privado*, o monitoramento do covenant é um *indicador antecedente*: a empresa que se aproxima do limite tem *incentivo a negociar* e pode pagar *waiver fee* ou aceitar *spread maior*. Para a empresa, covenants apertados *reduzem o custo* inicial da dívida, mas aumentam o risco de renegociação em uma recessão. Os números são ilustrativos.

== Estudo de Caso Resolvido: Venda de Controle e Direito dos Minoritários

*Situação.* Uma companhia tem *100 milhões de ações ON* (sem PN). O *controlador* detém 60 milhões (60%) e *minoritários*, 40 milhões. O controlador negocia a venda de seu bloco a um comprador a *R\$ 30 por ação*, enquanto a ação negocia a *R\$ 24* no mercado (prêmio de controle de 25%).

*Passo 1 — Valor do bloco.* $60 times 30 = 1.800$ milhões de reais (contra $60 times 24 = 1.440$ milhões pelo preço de mercado); o prêmio de controle é de R\$ 360 milhões.

*Passo 2 — Tag along pela lei (80%).* O comprador deve fazer uma *OPA* aos minoritários ON, por no mínimo 80% do preço pago ao controlador: $"0,8" times 30 = 24$ por ação. Se todos aceitarem, a OPA custa $40 times 24 = 960$ milhões de reais. Os minoritários recebem R\$ 24 (o preço de mercado antes do anúncio): *não participam do prêmio de controle*.

*Passo 3 — Tag along de 100% (Novo Mercado).* O preço da OPA seria de R\$ 30 por ação: R\$ 1,2 bilhão, ou *R\$ 240 milhões a mais* que no tag along de 80%. Os minoritários capturam o prêmio integral.

*Passo 4 — Efeitos de mercado.* Em uma empresa de Novo Mercado, a ação tende a subir em direção ao preço do bloco assim que o negócio é anunciado (os minoritários sabem que poderão vender a R\$ 30). Em uma empresa só com tag along de 80%, a ação sobe menos. Por isso, o *segmento de listagem e o estatuto* são parte do *valuation* de minoritários. Verificar também *cláusulas de acordo de acionistas*, *direito de saída* e *poison pills* (defesas contra aquisições hostis).

*Conclusão.* Uma ação não vale só pelos fluxos de caixa: vale também pelos *direitos que carrega*, e o *tag along* pode ser a diferença entre participar ou não do prêmio de controle.

== Resumo e Leituras Recomendadas

#checklist[
  - Uma ação é um pacote de direitos; o estatuto, o segmento de listagem e o acordo de acionistas definem o poder de cada um.
  - Controle político (voto) pode diferir do econômico (capital); tag along, OPA e retirada protegem minoritários.
  - Aumento de capital abaixo do mercado dilui quem não acompanha; o direito de preferência protege.
  - Recuperação judicial: 180 dias de suspensão, plano em 60 dias e votação por classes; na falência, a ordem legal define quem recebe.
  - Garantias reais (alienação fiduciária, hipoteca, penhor) e pessoais (aval, fiança) definem o risco do crédito.
]

*Leituras recomendadas*
- COELHO, Fábio Ulhoa. _Curso de Direito Comercial_. Saraiva.
- EIZIRIK, Nelson. _A Lei das S/A Comentada_. Quartier Latin.
- COMPARATO, Fábio Konder; SALOMÃO FILHO, Calixto. _O Poder de Controle na Sociedade Anônima_. Forense.
- IBGC. _Código das Melhores Práticas de Governança Corporativa_.
- Portais: CVM, B3, Juntas Comerciais, Conselho Nacional de Justiça e IBGC.


= Regulação, Ética e Conformidade

#objetivos(
  [Descrever o arcabouço legal do mercado financeiro e os poderes de CVM, Banco Central, SUSEP e PREVIC.],
  [Identificar condutas ilícitas (insider trading, manipulação, fraude) e os deveres de administradores, gestores e intermediários.],
  [Explicar os controles de conformidade: KYC, PLD/FT, suitability, segregação de funções e canais de denúncia.],
  [Saber onde reclamar, como verificar a autorização de instituições e como funcionam os mecanismos de proteção ao investidor.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Leis, resoluções e casos citados vêm do meu conhecimento e *não foram conferidos em fontes oficiais nesta sessão*. Este capítulo é informativo e *não substitui consulta jurídica*; as normas são alteradas com frequência.
]

== Contexto e Conceitos

=== O que é e para que existe

Mercados financeiros dependem de *confiança*: investidores precisam acreditar que a informação é verdadeira, que as regras valem para todos e que, se algo der errado, haverá responsabilização. A *regulação* estabelece as regras, a *supervisão* verifica seu cumprimento, a *ética* orienta o comportamento além da lei e a *conformidade (compliance)* organiza processos para evitar violações. As falhas em qualquer desses pilares geraram as maiores crises e fraudes da história.

=== Como surgiu e evoluiu

Os primeiros marcos modernos vêm da reação à quebra de 1929: nos EUA, o *Securities Act (1933)* e o *Securities Exchange Act (1934)* criaram a SEC e exigiram divulgação de informações. No Brasil, a *Lei 4.595/1964* estruturou o sistema financeiro; a *Lei 6.385/1976* criou a CVM e disciplinou o mercado de valores mobiliários; a *Lei 6.404/1976* regulou as S.A.; a *Lei 9.613/1998* tipificou a lavagem de dinheiro e criou o COAF; o *Novo Mercado* (2000) elevou os padrões de governança; a *Lei 12.846/2013* (anticorrupção) e a *LGPD* (Lei 13.709/2018) ampliaram o escopo da conformidade; e a *autonomia do Banco Central* (LC 179/2021) reforçou a governança monetária.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Poder normativo, fiscalizador e sancionador], [Editar normas; verificar cumprimento; punir infrações],
  [Termo de compromisso], [Acordo em que o investigado se compromete a corrigir condutas e pagar valores sem confissão],
  [Informação privilegiada (insider information)], [Informação relevante, ainda não pública, obtida por posição ou relação],
  [Insider trading], [Negociar com base em informação privilegiada],
  [Manipulação de mercado], [Criar preços, demanda ou oferta artificiais],
  [Front running], [Negociar à frente de uma ordem de cliente para lucrar],
  [Fato relevante e comunicado ao mercado], [Divulgações de companhias abertas],
  [Dever de diligência, lealdade e informação], [Deveres dos administradores],
  [Dever fiduciário], [Obrigação de agir no melhor interesse do cliente],
  [Conflito de interesses], [Situação em que interesses pessoais ou de terceiros podem prejudicar uma decisão],
  [Chinese wall (barreira de informação)], [Separação de áreas para evitar fluxo de informação sensível],
  [KYC, KYB e PEP], [Conheça seu cliente (pessoa); conheça a empresa cliente e seus donos; pessoa exposta politicamente],
  [PLD/FT], [Prevenção à lavagem de dinheiro e ao financiamento do terrorismo],
  [COAF], [Conselho de Controle de Atividades Financeiras],
  [Suitability], [Adequação do produto ao perfil do investidor],
  [Compliance, auditoria e ouvidoria], [Funções de controle e canal de reclamações],
  [Autorregulação], [Regras criadas e fiscalizadas por associações de participantes],
  [MRP], [Mecanismo de Ressarcimento de Prejuízos, mantido pela B3],
  [CAM], [Câmara de Arbitragem do Mercado],
)

== Mecânica Detalhada

=== Quem regula quem

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Órgão], [Atuação], [Instrumentos]),
  [CVM], [Companhias abertas, fundos, ofertas, intermediários, auditores e analistas], [Resoluções, registros, processos administrativos sancionadores, multas, inabilitações, termos de compromisso],
  [Banco Central], [Bancos, instituições de pagamento, câmbio, SPB, cooperativas], [Resoluções do CMN e do BCB, autorizações, inspeções, regimes de crise],
  [SUSEP], [Seguradoras, capitalização e previdência aberta], [Circulares, autorizações, fiscalização],
  [PREVIC], [Fundos de pensão], [Fiscalização e normas],
  [COAF], [Inteligência financeira e prevenção à lavagem], [Recebe comunicações e produz relatórios para autoridades],
  [B3 e BSM], [Negociação, supervisão de mercado e de participantes], [Regulamentos, supervisão, MRP],
  [ANBIMA], [Autorregulação de participantes], [Códigos, certificação, supervisão],
  [Ministério Público e Judiciário], [Responsabilização civil e penal], [Ações civis e penais],
)

=== Condutas ilícitas e sanções

#tabela(
  columns: (auto, 1.7fr),
  header: ([Conduta], [Descrição e consequências]),
  [Uso de informação privilegiada], [Negociar ou repassar informação relevante e não pública; crime e infração administrativa],
  [Manipulação de preços e criação de condições artificiais], [Ordens fictícias, _pump and dump_, _spoofing_; crime e infração administrativa],
  [Operações fraudulentas], [Ardil ou artifício para induzir investidores a erro],
  [Exercício irregular de atividade], [Atuar sem autorização ou registro (administração de carteiras, consultoria, análise)],
  [Descumprimento de dever de informar], [Omissão ou divulgação falsa de fatos relevantes],
  [Lavagem de dinheiro], [Ocultar a origem ilícita de recursos],
  [Corrupção], [Oferecer ou receber vantagens indevidas],
)

As sanções incluem *advertência*, *multa*, *inabilitação temporária*, *proibição de atuar no mercado*, *suspensão*, *cassação de autorização* e responsabilização penal, além do ressarcimento de danos.

=== Deveres de administradores, gestores e intermediários

- *Administradores de companhias:* *diligência* (cuidado de um homem ativo e probo), *lealdade* (sem usar o cargo em proveito próprio) e *informação* (divulgar fatos relevantes).
- *Gestores de recursos:* *dever fiduciário*, segregação entre gestão e distribuição, política de *rateio de ordens*, controle de conflitos e *melhor execução*.
- *Corretoras e distribuidores:* *suitability*, informação clara sobre riscos e custos, execução em melhor interesse do cliente, *segregação patrimonial* de recursos e títulos de clientes.
- *Analistas:* independência, divulgação de conflitos e relação com o emissor.
- *Auditores:* independência e rotatividade.

=== Informação e governança

Companhias abertas divulgam *fatos relevantes* (de forma simultânea e ampla), *comunicados ao mercado*, *demonstrações financeiras* e o *Formulário de Referência*. O *período de silêncio* (quiet period) antes de resultados e ofertas limita comunicações seletivas. A *política de negociação de valores mobiliários* define janelas e proibições para insiders. A *governança* inclui conselho de administração com membros independentes, comitês de auditoria, e canal de denúncias. *Conferência (texto consolidado da Resolução CVM 44/2021, publicado pela CVM, nesta sessão):* o art. 3º atribui ao *Diretor de Relações com Investidores* o envio à CVM de qualquer ato ou fato relevante e a divulgação ampla e imediata, simultânea em todos os mercados; o art. 8º impõe *sigilo* a controladores, administradores e empregados com acesso privilegiado, até a divulgação; o art. 13 *veda* o uso de informação relevante ainda não divulgada para obter vantagem, com *presunções* (por exemplo, a de que quem negociou dispondo da informação a usou, e a de que controladores, diretores e conselheiros têm acesso a toda informação relevante pendente); e o art. 14 proíbe a companhia, os controladores, diretores e conselheiros de negociar com valores da companhia nos *15 dias que antecedem* a divulgação das informações trimestrais e das demonstrações anuais. Li só esses artigos; confira o texto vigente.

=== Conformidade nas instituições financeiras

1. *KYC (cadastro e verificação):* identificar clientes, beneficiários finais e PEPs.
2. *Abordagem baseada em risco:* classificar clientes e produtos por risco de lavagem.
3. *Monitoramento de transações:* identificar operações atípicas.
4. *Comunicação ao COAF:* informar operações suspeitas, sem alertar o cliente.
5. *Políticas, treinamento e testes independentes.*
6. *Segregação de funções e _chinese walls_.*
7. *Canais de denúncia e proteção ao denunciante.*

=== Proteção ao investidor e solução de conflitos

- *Informação e suitability:* produtos devem ser adequados ao perfil.
- *Canais:* SAC e ouvidoria da instituição; depois, Banco Central, CVM e Procon; Poder Judiciário.
- *Arbitragem e mediação:* A *CAM* resolve disputas societárias de companhias do Novo Mercado; a *B3* mantém o *MRP*, que ressarce até um limite investidores prejudicados por falhas de intermediários em operações na bolsa.
- *FGC:* Garante certos produtos bancários até limites.
- *Educação financeira:* programas da CVM, do Banco Central e da B3.

=== Proteção de dados e segurança

A *LGPD* exige base legal para tratar dados pessoais, transparência e segurança. Instituições financeiras devem manter *controles de segurança cibernética* e de continuidade de negócios, e comunicar incidentes. O *Open Finance* só compartilha dados com *consentimento* do cliente.

=== Normas de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Norma (a conferir)]),
  [Sistema Financeiro Nacional], [Lei 4.595/1964],
  [Mercado de valores mobiliários e CVM], [Lei 6.385/1976],
  [Sociedades por ações], [Lei 6.404/1976],
  [Lavagem de dinheiro], [Lei 9.613/1998 e alterações],
  [Anticorrupção], [Lei 12.846/2013],
  [Proteção de dados], [Lei 13.709/2018 (LGPD)],
  [Recuperação judicial e falência], [Lei 11.101/2005],
  [Defesa do consumidor e superendividamento], [Lei 8.078/1990 e Lei 14.181/2021],
  [Autonomia do Banco Central], [Lei Complementar 179/2021],
  [Suitability e fundos], [Resoluções CVM 30 e 175],
)

== Matemática e Quantificação em Conformidade

=== Probabilidade de detecção e dissuasão

Para que uma sanção dissuada uma conduta ilícita, a *penalidade esperada* deve superar o ganho esperado: $p times S >= G$, em que $p$ é a probabilidade de detecção e punição, $S$ é a sanção e $G$ é o ganho. Se o ganho de um esquema é de R\$ 10 milhões e a probabilidade de detecção de 20%, a sanção efetiva precisa ser de, no mínimo, R\$ 50 milhões ($S = G / p$) para dissuadir um agente neutro ao risco: daí a importância de combinar sanções, supervisão ativa e responsabilização criminal.

=== Detecção de operações atípicas

Sistemas de monitoramento comparam transações com o perfil. Se um cliente com renda mensal de R\$ 8.000 movimenta R\$ 400.000 em um mês, a razão $400.000 / 8.000 = 50$ vezes a renda é um *indicador de alerta* que exige explicação documentada. Avaliações usam regras (limiares) e modelos (anomalias); a taxa de *falsos positivos* é alta, e a *comunicação* deve ocorrer apenas quando há suspeita fundamentada.

=== Avaliação de insider trading: o "retorno anormal"

Um estudo de evento mede o *retorno anormal acumulado (CAR)* em torno de um anúncio: $"AR"_t = R_t - (alpha + beta R_(m,t))$ e $"CAR" = sum "AR"_t$. Se uma ação tem retorno anormal acumulado de $+6\%$ nos dois dias anteriores a uma aquisição anunciada (sem notícia pública), isso pode indicar *uso de informação privilegiada*, motivando investigação. Não é prova, mas um *indício*.

=== Proporcionalidade e ressarcimento

O MRP, em cujos limites a B3 ressarce investidores, tem teto por investidor; se o prejuízo é de R\$ 150.000 e o limite do mecanismo é inferior a esse valor, o investidor recebe até o teto, e o restante depende de ação contra o responsável: o *limite* define a proteção efetiva.

== Exemplos Graduados

=== Nível 1 — Quem fiscaliza o quê

Um investidor deseja reclamar: (a) de tarifa indevida em conta: *Banco Central* e Procon; (b) de uma gestora que descumpriu o regulamento do fundo: *CVM*; (c) de uma seguradora que nega um sinistro devido: *SUSEP*; (d) de uma companhia que divulgou um fato relevante só para analistas: *CVM*; (e) de manipulação de ações de pequena capitalização: *CVM* e *BSM*.

=== Nível 2 — Identificando uma conduta ilícita

Um gerente de banco de investimento sabe de uma aquisição ainda não anunciada e, antes do anúncio, compra opções da empresa-alvo e avisa um amigo, que também compra: *uso de informação privilegiada*; o gerente responde por negociar e por repassar; o amigo, por negociar com ciência. Um grupo de WhatsApp que combina comprar uma ação ilíquida a determinada hora para elevar o preço e vender: *manipulação (pump and dump)*.

=== Nível 3 — Compliance em uma gestora

Uma gestora implanta: (i) política de rateio de ordens (para evitar favorecer fundos); (ii) segregação de gestão e distribuição; (iii) política de negociação pessoal (pré-aprovação e proibição de operar ativos em carteira); (iv) KYC de cotistas e de contrapartes; (v) monitoramento de operações atípicas; (vi) canal de denúncias; (vii) treinamento. Cada controle responde a um risco específico: *conflito de interesses*, *front running*, *lavagem* e *conduta*.

=== Nível 4 — Análise de um caso

Uma plataforma oferece "renda fixa" com 4% ao mês garantidos. Análise: 4% ao mês equivalem a $"1,04"^(12) - 1 = "60,1"\%$ ao ano; o CDI está em torno de 1% ao mês; a plataforma não é autorizada pelo Banco Central nem registrada na CVM; pede o pagamento por Pix para uma conta de pessoa física; promove indicação com bônus. *Conclusão:* forte indício de pirâmide ou esquema Ponzi; ação: não aplicar, denunciar à CVM, ao Banco Central e à polícia.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [EUA, 1929–1934], [Quebra da bolsa levou aos Securities Acts e à criação da SEC], [A regulação costuma surgir após crises],
  [EUA, 2001 — Enron], [Fraude contábil e uso de entidades de propósito específico; fim da Arthur Andersen; Lei Sarbanes-Oxley (2002)], [Governança, controles internos e independência de auditoria],
  [EUA, 2008 — Madoff], [Esquema Ponzi de dezenas de bilhões; fiscalização falhou], [Supervisão deve ser ativa; verifique custódia independente],
  [Brasil, 2005 e a partir de 2014 — Mensalão e Lava Jato], [Investigações de corrupção e lavagem de dinheiro levaram a acordos de leniência e a mudanças em empresas], [Compliance e programas de integridade ganharam relevância],
  [Brasil, 2017 — JBS], [Negócios com ações e dólar antes da divulgação da colaboração premiada dos controladores geraram processos por uso de informação privilegiada; em outubro de 2023, a CVM absolveu os controladores dessas acusações], [Suspeita não é condenação: a prova do uso da informação decide o caso],
  [Brasil, 2010 — PanAmericano], [Fraude contábil em instituição financeira], [Controles, auditoria e supervisão bancária],
  [Brasil, 2023 — Americanas], [Inconsistências contábeis, investigação e processos pela CVM e Judiciário], [Governança e responsabilização de administradores],
  [Mundo, 2012 — Libor], [Manipulação de taxas de referência por bancos levou a multas bilionárias], [Taxas de referência exigem supervisão rigorosa],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Recorrer a Cada Instrumento

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Situação], [Primeiro canal], [Se não resolver], [Observação]),
  [Reclamação sobre serviço bancário], [SAC e ouvidoria], [Banco Central e Procon], [Guarde protocolos],
  [Problema com corretora ou execução], [Ouvidoria da corretora], [CVM, BSM e MRP (se aplicável)], [Verifique o registro da corretora],
  [Problema com fundo ou gestora], [Administrador e ouvidoria], [CVM e ANBIMA], [Leia o regulamento e a lâmina],
  [Fraude e golpe], [Instituição e delegacia], [Banco Central, CVM e Ministério Público], [Registre boletim de ocorrência rapidamente],
  [Seguro e previdência aberta], [Ouvidoria da seguradora], [SUSEP], [Guarde apólice e comunicações],
  [Previdência fechada], [Ouvidoria da entidade], [PREVIC], [Guarde regulamento do plano],
)

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Regime], [Hard law (lei e norma)], [Soft law (autorregulação)]),
  [Fonte], [Leis, resoluções e instruções], [Códigos de ANBIMA, B3, associações],
  [Sanção], [Multas, inabilitação, penas], [Advertência, multas contratuais, exclusão],
  [Vantagem], [Alcance geral e força de lei], [Rapidez e conhecimento técnico],
  [Limite], [Lentidão, rigidez], [Alcance restrito a associados],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Achar que "dica" de funcionário ou conhecido sobre uma empresa é inofensiva: pode configurar informação privilegiada.
2. Participar de grupos que combinam compra para elevar um preço: pode ser manipulação.
3. Confundir órgão normativo com supervisor.
4. Não verificar a autorização de quem oferece consultoria ou gestão.
5. Achar que o FGC cobre fundos, debêntures ou criptoativos.
6. Ignorar o suitability e assinar termos sem ler.
7. Achar que a autorregulação substitui a lei.
8. Compartilhar senhas e códigos com terceiros.

*Casos-limite*
- *Informação pública versus privilegiada:* o que foi divulgado em fato relevante deixa de ser privilegiado; rumores não confirmados são zona cinzenta.
- *Pesquisa independente (mosaic theory):* combinar informações públicas e não relevantes isoladamente é lícito.
- *Conflito potencial versus real:* deve ser divulgado e gerido.
- *Pessoas politicamente expostas:* têm maior diligência, mas não estão proibidas de investir.
- *Consultoria versus venda de produtos:* o profissional deve esclarecer o modelo de remuneração.
- *Criptoativos:* a classificação como valor mobiliário depende das características; a regulação segue em evolução.

== Exercícios

*Nível 1 — Básico*
1. Quem edita normas sobre fundos de investimento?
2. Dê um exemplo de informação privilegiada.
3. O que é suitability?
4. O que é PLD/FT?
5. O que é um PEP?
6. Qual a diferença entre regulação e autorregulação?
7. Para quem se reclama de uma seguradora?
8. O que é o MRP?

*Nível 2 — Intermediário*
9. Classifique: (a) um grupo combina comprar ação ilíquida para subir o preço; (b) um analista antecipa a própria carteira antes de publicar recomendação.
10. Quais deveres tem um administrador de companhia aberta?
11. Quais as etapas de um programa de PLD/FT?
12. Qual a probabilidade de detecção para que uma sanção igual ao ganho dissuada o agente?
13. Uma movimentação de R\$ 400.000 por mês de um cliente com renda de R\$ 8.000: razão e ação esperada.
14. Quais os instrumentos de sanção da CVM?
15. O que é um termo de compromisso?
16. 4% ao mês equivalem a que taxa anual?

*Nível 3 — Avançado*
17. Explique a teoria econômica da dissuasão: $p S >= G$.
18. Como identificar indícios de insider trading em um estudo de evento?
19. Quais conflitos de interesse uma gestora que também distribui seus fundos pode ter e como mitigá-los?
20. Discuta vantagens e limites da autorregulação.
21. Desenhe um programa de compliance para uma pequena corretora.
22. Analise uma oferta de "consultoria com sinais de compra a R\$ 500 por mês e retorno de 20% ao mês".

== Gabarito Comentado

*Nível 1*
1. A *CVM*.
2. Saber, antes do público, de uma aquisição ou de um resultado relevante.
3. Adequação do produto ao perfil, objetivos e conhecimento do investidor.
4. Prevenção à lavagem de dinheiro e ao financiamento do terrorismo.
5. Pessoa exposta politicamente, que exige diligência reforçada.
6. *Regulação:* por lei e órgãos públicos; *autorregulação:* por associações privadas de participantes.
7. Ouvidoria da seguradora; depois, a *SUSEP*.
8. Mecanismo de Ressarcimento de Prejuízos da B3, que ressarce investidores prejudicados por falhas de intermediários, até um limite.

*Nível 2*
9. (a) *Manipulação de mercado*; (b) *front running*.
10. Diligência, lealdade e informação.
11. KYC, abordagem baseada em risco, monitoramento, comunicação ao COAF, políticas e treinamento.
12. $p = G / S = 100\%$ (com sanção igual ao ganho, só a detecção certa dissuade); com $p = 20\%$, a sanção precisa ser de $5 times$ o ganho.
13. $400.000 / 8.000 = 50$ vezes a renda: alerta; exige análise e, se não explicado, comunicação ao COAF.
14. Advertência, multa, inabilitação, suspensão, proibição de atuar e cassação (o termo de compromisso não é sanção).
15. Acordo para encerrar o processo mediante correção da conduta e pagamento, sem confissão.
16. $"1,04"^(12) - 1 = "60,1"\%$ ao ano.

*Nível 3*
17. Se o ganho esperado supera a sanção esperada, o agente racional comete a infração; sanções mais severas, maior probabilidade de detecção ou ambas dissuadem.
18. Calcula-se o retorno anormal (diferença para o esperado pelo modelo de mercado) antes do anúncio; um CAR positivo e significativo sem notícia pública sugere vazamento ou uso de informação.
19. Conflitos: favorecer os próprios fundos, recomendar produtos de maior comissão, rateio de ordens; mitigação: segregação, políticas de rateio, divulgação, comitês e monitoramento.
20. *Vantagens:* rapidez, conhecimento técnico, adaptação; *limites:* alcance apenas aos associados e risco de captura pelo setor; por isso complementa, mas não substitui, a regulação estatal.
21. Políticas e código de conduta; KYC e PLD; suitability; segregação de funções; monitoramento de ordens e best execution; canal de denúncias; treinamento; auditoria interna e relatórios.
22. Não é atividade autorizada se não houver registro de consultor; 20% ao mês equivale a $"1,20"^(12) - 1 = "791,6"\%$ ao ano, impossível de sustentar: forte indício de fraude.


== Conflitos de Interesses na Distribuição: Como a Remuneração Molda a Recomendação

=== O problema

Quem recomenda um produto pode ser remunerado *pelo produto* (comissão de distribuição, parte da taxa de administração, *rebate*), o que cria um *conflito de interesses*: o produto que paga mais ao distribuidor não é necessariamente o melhor para o cliente. A regulação trata o tema por meio de deveres de *adequação ao perfil* (suitability, Resolução CVM 30), *transparência* sobre a remuneração e *segregação de funções*; além disso, o *consultor* independente é, em tese, remunerado apenas pelo cliente. As categorias de profissionais e os deveres de cada uma devem ser conferidos na regulamentação da CVM e nos códigos da ANBIMA.

=== O que o conflito custa

Um investidor aplica R\$ 100.000 por 10 anos, com retorno bruto de 9% ao ano. O *produto A* cobra *taxa de entrada de 2%* e taxa total de 1,5% ao ano; o *produto B* não cobra entrada e tem taxa total de 0,5% ao ano. Ao fim de 10 anos, o investidor tem $100.000 times "0,98" times "1,075"^(10) approx "R$" 201.981$ no produto A e $100.000 times "1,085"^(10) approx "R$" 226.098$ no B: uma diferença de *R\$ 24.117* (cerca de *12%* a mais no B). Se o distribuidor recebe os 2% iniciais (R\$ 2.000) e 0,5 ponto percentual da taxa anual no produto A (cerca de *R\$ 7 mil* em 10 anos), a recomendação do A rende ao distribuidor cerca de R\$ 9 mil, e a do B, bem menos: o incentivo existe, mesmo sem má-fé. O papel das regras é *tornar o conflito visível* e limitar seus efeitos.

=== Perguntas para o cliente

*Como você é remunerado?* *Há alternativas mais baratas e equivalentes, e por que não foram recomendadas?* *Qual o custo total em 10 anos, em reais?* *Existe vínculo entre o distribuidor e o gestor do fundo?* As respostas devem constar de materiais obrigatórios (lâmina, regulamento, termo de ciência). Os números do exemplo são ilustrativos e não representam nenhum produto real.

== Classificação de Risco de Clientes: Um Exemplo de Escore

=== A abordagem baseada em risco na prática

A prevenção à lavagem de dinheiro não trata todos os clientes igual: o *esforço de diligência* é proporcional ao risco. Uma instituição classifica o cliente combinando *fatores de risco* com pesos, por exemplo: *cliente* (atividade, pessoa exposta politicamente), *produto ou serviço*, *canal* de contratação, *geografia* e *comportamento transacional*. Exemplo ilustrativo (pesos de 30%, 20%, 15%, 20% e 15%, notas de 1 a 5): um cliente com nota 4 em cliente, 2 em produto, 3 em canal, 5 em geografia e 4 em comportamento tem escore $"0,30" times 4 + "0,20" times 2 + "0,15" times 3 + "0,20" times 5 + "0,15" times 4 = "3,65"$. Com faixas hipotéticas (até 2,5 baixo, de 2,5 a 3,5 médio, acima de 3,5 alto), o cliente é de *risco alto* e recebe *diligência reforçada*: documentos adicionais, identificação do beneficiário final, aprovação de alçada superior e monitoramento mais frequente. Os pesos e as faixas são decisões da instituição, documentadas e revisadas, e devem seguir a regulamentação do supervisor.

=== Sinais de alerta e o fracionamento

Padrões típicos de alerta incluem *fracionamento* (dividir valores para ficar abaixo de limites de comunicação: nove depósitos de R\$ 9.500, que somam R\$ 85.500, em vez de um depósito acima do limite), *movimentação incompatível com a renda ou o patrimônio*, *uso de contas de terceiros*, *operações sem justificativa econômica* e *transferências com países de alto risco*. Cada sinal, isolado, pode ter explicação; o conjunto e o contexto determinam se a operação deve ser *comunicada* ao COAF. A comunicação é obrigação da instituição e *não deve ser informada ao cliente*.

=== O que o investidor deve esperar

Perguntas de cadastro, pedidos de comprovação de renda e origem de recursos e eventuais bloqueios de movimentações atípicas decorrem desses controles. Colaborar com informações *verdadeiras e atualizadas* é obrigação do cliente; omitir ou falsear informações pode levar à recusa ou ao encerramento da relação. Os limites de comunicação e as regras vigentes devem ser conferidos nas normas do Banco Central, da CVM e do COAF.

== Matriz de Riscos de Conformidade: Probabilidade vezes Impacto

=== Como priorizar

A área de conformidade não consegue tratar todos os riscos ao mesmo tempo, e usa uma *matriz de riscos* que pontua cada risco por *probabilidade* e *impacto* (escalas de 1 a 5) e multiplica: *escore = probabilidade × impacto*. Faixas hipotéticas: *alto* a partir de 12, *médio* de 6 a 11, *baixo* abaixo de 6. Exemplo de uma instituição:

#tabela(
  columns: (1.8fr, auto, auto, auto, auto),
  header: ([Risco], [Probabilidade], [Impacto], [Escore], [Faixa]),
  [Falha no cadastro (KYC)], [3], [4], [12], [alto],
  [Venda inadequada (suitability)], [4], [3], [12], [alto],
  [Uso de informação privilegiada], [2], [5], [10], [médio],
  [Conflito de interesses não declarado], [3], [3], [9], [médio],
  [Vazamento de dados], [2], [4], [8], [médio],
  [Operação com sancionado], [1], [5], [5], [baixo],
)

=== Leitura

O topo da lista, empatados com escore 12, são a *falha no cadastro (KYC)* e a *venda inadequada*, e recebem mais *controles e monitoramento*. Riscos de *baixa probabilidade e impacto extremo* (como a operação com sancionado, impacto 5, probabilidade 1, escore 5) merecem *controles preventivos fortes* mesmo com escore baixo, porque uma única falha pode ser *catastrófica*: a multiplicação simples subestima as caudas. A matriz deve ser *revisada* periodicamente, usar *dados* (incidentes, auditorias, denúncias) e considerar o *risco residual* depois dos controles. Cada instituição define suas escalas e faixas; os números são ilustrativos.

== Estudo de Caso Resolvido: Identificando Indícios de Informação Privilegiada

*Situação.* Uma companhia anuncia, em $t = 0$, uma oferta de aquisição por prêmio de 40%. A fiscalização estuda os *dois dias anteriores* ($t = -2$ e $t = -1$), em que não havia notícia pública. A volatilidade diária da ação (estimada em uma janela anterior) é de 1,5%. O *retorno anormal acumulado (CAR)* nos dois dias é de *+6%*.

*Passo 1 — Estatística.* O desvio-padrão do CAR em 2 dias é de $"1,5"\% times sqrt(2) = "2,12"\%$. A estatística é $t = 6 / "2,12" = "2,83"$, *significativa* a 1%: a probabilidade de um retorno tão alto por acaso é pequena (cerca de 0,5%).

*Passo 2 — Contexto.* Verificar *volume e opções*: se, além do preço, o volume de negociação nos dois dias foi *três vezes* a média e houve compras de *opções fora do dinheiro* (alavancagem), os indícios se reforçam. Verificar também *rumores públicos*, *relatórios de analistas* e *mudanças de posição de grandes investidores*.

*Passo 3 — Identificação de pessoas.* A fiscalização analisa *quem comprou* (contas, relações com administradores, assessores, advogados e auditores), *quando* (horários e sequência) e *quanto* (lucro obtido), além da *política de negociação* da empresa e das *listas de pessoas com acesso privilegiado*.

*Passo 4 — Consequências.* O processo pode levar a *multas* (por exemplo, até três vezes o lucro obtido, conforme a lei), *inabilitação*, *termo de compromisso* e responsabilização *criminal*. O investidor que lucrou perde o ganho e responde pelo dano.

*Conclusão.* Um estudo de evento *indica*, não *prova*; a prova exige *nexo* entre a informação e o negociador. Para o profissional, a regra é simples: *quem tem informação privilegiada não negocia nem repassa*.

== Resumo e Leituras Recomendadas

#checklist[
  - CVM, Banco Central, SUSEP e PREVIC supervisionam; a autorregulação (ANBIMA, B3) complementa; o COAF recebe comunicações de operações suspeitas.
  - Insider trading, manipulação e fraude são ilícitos administrativos e podem ser crimes; administradores têm deveres de diligência, lealdade e informação.
  - KYC, PLD/FT, suitability, segregação de funções e canais de denúncia estruturam a conformidade.
  - Reclame primeiro à instituição e depois ao regulador; verifique sempre a autorização e desconfie de retornos garantidos.
]

*Leituras recomendadas*
- EIZIRIK, Nelson et al. _Mercado de Capitais: Regime Jurídico_. Renovar.
- COMPARATO, Fábio Konder; SALOMÃO FILHO, Calixto. _O Poder de Controle na Sociedade Anônima_. Forense.
- ARAGÃO, Alexandre. _Direito dos Serviços Públicos e do Sistema Financeiro_.
- BIS/FATF: recomendações sobre prevenção à lavagem de dinheiro.
- Portais: CVM, Banco Central, COAF, B3, ANBIMA, SUSEP e PREVIC.


= História do Mercado, Bolhas e Crises

#objetivos(
  [Descrever o ciclo de uma bolha e de uma crise financeira (modelo de Minsky e Kindleberger) e seus amplificadores.],
  [Reconhecer os principais episódios históricos, no Brasil e no mundo, e as lições regulatórias e de investimento.],
  [Calcular quedas, recuperações, retornos reais de longo prazo e o efeito de inflação e juros em crises.],
  [Aplicar essas lições a regras práticas de alocação, reserva de liquidez e gestão de risco.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Os fatos, datas e magnitudes de quedas citados vêm do meu conhecimento e são *aproximados*; *não foram conferidos em fontes oficiais nesta sessão*. Confirme dados antes de citar.
]

== Contexto e Conceitos

=== O que é e por que estudar

Os mercados financeiros produzem, de tempos em tempos, *bolhas* (preços muito acima de qualquer valor fundamental justificável) e *crises* (quedas fortes, perda de liquidez, quebras e intervenção). Estudar esses episódios serve para reconhecer padrões, entender como a *alavancagem*, o *crédito fácil* e o *comportamento de manada* se combinam, e preparar o investidor emocional e financeiramente. O livro de Reinhart e Rogoff, _Oito Séculos de Loucura Financeira_ (_This Time Is Different_), mostra que as crises se repetem com novas roupagens, e que a frase "desta vez é diferente" antecede muitas delas.

=== Modelos de ciclos de crise

O modelo de *Hyman Minsky* (a "hipótese da instabilidade financeira") descreve a evolução: *deslocamento* (uma inovação ou mudança de política melhora as perspectivas), *boom* (crédito e preços sobem), *euforia* (todos acreditam e se alavancam), *realização de lucros* (informados começam a vender) e *pânico* (queda, venda forçada e corrida por liquidez). *Charles Kindleberger* sistematizou *Manias, Panics and Crashes*. A *teoria da reflexividade* de George Soros descreve o ciclo de retroalimentação entre preços e fundamentos.

=== Terminologia completa

#tabela(
  columns: (auto, 1.7fr),
  header: ([Termo], [Significado]),
  [Bolha], [Preço acima do valor fundamental sustentado por expectativa de revenda],
  [Crash e pânico], [Queda abrupta e venda em massa],
  [Corrida bancária], [Saques simultâneos que quebram um banco],
  [Risco sistêmico e contágio], [Falha que se propaga ao sistema],
  [Alavancagem e margin call], [Uso de dívida; exigência de reforço de garantias],
  [Venda forçada (fire sale)], [Venda por necessidade de liquidez a preços baixos],
  [Prestamista de última instância], [Banco central que fornece liquidez em crises],
  [Too big to fail e risco moral], [Instituição grande demais para quebrar; incentivo a riscos excessivos],
  [Deflação de dívidas (Fisher)], [Queda de preços aumenta o peso real das dívidas],
  [Armadilha da liquidez], [Juros próximos de zero sem efeito estimulante],
  [Hiperinflação], [Inflação acima de 50% ao mês],
  [Moratória e reestruturação de dívida], [Suspensão de pagamentos e renegociação],
  [Câmbio fixo e ataque especulativo], [Defesa de paridade e apostas contra ela],
  [Cisne negro], [Evento raro, de grande impacto e visto como imprevisível],
  [Efeito manada], [Imitação do comportamento coletivo],
)

== Mecânica Detalhada

=== A anatomia de uma crise

1. *Condições:* juros baixos, crédito abundante, inovação financeira e narrativa otimista.
2. *Expansão:* aumento de preços de ativos e de endividamento; padrões de crédito afrouxam.
3. *Fragilidade:* alavancagem alta, descasamento entre ativos de longo prazo e passivos de curto prazo.
4. *Gatilho:* uma notícia, quebra ou mudança de política monetária.
5. *Amplificação:* margin calls, vendas forçadas, corridas e contágio.
6. *Resposta:* intervenção do banco central e do governo, resgates, reestruturação.
7. *Reconstrução:* regulação mais dura, perda de confiança e recuperação lenta.

=== Linha do tempo de episódios marcantes

#tabela(
  columns: (auto, 1.3fr, 1.5fr),
  header: ([Período], [Evento], [Lição]),
  [1637], [Bolha das tulipas, na Holanda], [Preços desconectados de qualquer valor produtivo],
  [1720], [Mississippi (França) e Mares do Sul (Inglaterra)], [Promessas sem lastro, crédito e envolvimento político],
  [1890–1891], [Encilhamento no Brasil: expansão monetária e criação de empresas fictícias na Bolsa do Rio], [Emissão excessiva de crédito e fraudes resultaram em crise e perdas],
  [1907], [Pânico bancário nos EUA, controlado por articulação privada de J.P. Morgan], [Levou à criação do Federal Reserve (1913)],
  [1929–1932], [Quebra da Bolsa de Nova York e Grande Depressão; queda de cerca de 86% no índice], [Alavancagem e falência bancária amplificam; regulação posterior (SEC, Glass-Steagall)],
  [1973–1974], [Choque do petróleo e estagflação; ações caíram cerca de 48%], [Inflação e juros mudam o regime de investimento],
  [1982], [Crise da dívida na América Latina, iniciada pelo México; Brasil entrou em moratória em 1987], [Dívida externa e juros altos dos EUA],
  [1986–1994], [Planos Cruzado, Bresser, Verão, Collor I e II; hiperinflação brasileira], [Congelamentos e confiscos geram perda de confiança],
  [1987], [Segunda-feira Negra: queda de mais de 20% em um dia], [Estratégias automáticas e falta de liquidez],
  [1992], [Ataque à libra e ao sistema monetário europeu ("Quarta-feira Negra")], [Câmbio fixo sem fundamentos é vulnerável],
  [1994], [Plano Real, com URV; crise do México ("Efeito Tequila")], [Estabilização exige credibilidade],
  [1997–1998], [Crise asiática e moratória russa; LTCM], [Contágio global e risco de modelo],
  [1999], [Brasil adota câmbio flutuante e metas de inflação], [Âncoras institucionais],
  [2000–2002], [Bolha ".com": Nasdaq cai cerca de 78%], [Valuations sem lucro],
  [2001], [Argentina: calote soberano e fim da conversibilidade], [Câmbio fixo rígido e dívida em dólar],
  [2008–2009], [Crise do _subprime_ e quebra do Lehman; S&P 500 cai cerca de 57%; Ibovespa cai cerca de 60%], [Securitização, alavancagem e risco sistêmico],
  [2010–2012], [Crise da dívida soberana europeia (Grécia, Portugal, Irlanda)], [Dívida soberana e união monetária sem união fiscal],
  [2015–2016], [Recessão brasileira; perda do grau de investimento; inflação elevada], [Descontrole fiscal e perda de credibilidade],
  [2020], [Pandemia; queda rápida de cerca de 34% (S&P 500) e 46% (Ibovespa), com forte recuperação], [Resposta de bancos centrais pode ser rápida e intensa],
  [2022–2023], [Alta global de juros; ações e títulos caíram juntos; quebra do SVB e do Credit Suisse], [Risco de duration e de confiança em bancos],
)

=== O Brasil: inflação, planos e estabilização

Entre 1964 e 1994, o Brasil usou *correção monetária* para conviver com a inflação, e a inflação passou de *80% ao mês* em março de 1990 (IPCA de 82,39%) e chegou a *47,43%* em junho de 1994, último mês antes do real (série 433 do Banco Central, consultada em dezembro de 2026). Seguiram-se *planos de estabilização*: *Cruzado* (1986, congelamento de preços), *Bresser* (1987), *Verão* (1989), *Collor I e II* (1990–1991, com bloqueio de ativos financeiros) e o *Real* (1994). O *Real* combinou desindexação (URV), âncora cambial e ajustes fiscais; em 1999, o país adotou o *tripé macroeconômico* (câmbio flutuante, metas de inflação e meta fiscal), com a *Lei de Responsabilidade Fiscal* (2000). Desde então, o país atravessou o *"risco Lula" de 2002*, a *crise de 2008*, o ciclo de commodities, a *recessão de 2014–2016*, a *pandemia de 2020* e o ciclo de alta da Selic em 2021–2025.

=== Quedas máximas de episódios selecionados (aproximadas)

#figure(
  graf-barras(
    barras: (
      ([S&P 1929–32], 0, 86, rgb("#C53030"), [−86%]),
      ([Nasdaq 2000–02], 0, 78, rgb("#C53030"), [−78%]),
      ([Bitcoin 2021–22], 0, 77, rgb("#C05621"), [−77%]),
      ([Ibov 2008], 0, 60, rgb("#C05621"), [−60%]),
      ([S&P 2007–09], 0, 57, rgb("#C05621"), [−57%]),
      ([S&P 2000–02], 0, 49, rgb("#D69E2E"), [−49%]),
      ([S&P 1973–74], 0, 48, rgb("#D69E2E"), [−48%]),
      ([Ibov 2020], 0, 46, rgb("#D69E2E"), [−46%]),
      ([S&P 2020], 0, 34, rgb("#4299E1"), [−34%]),
    ),
    ymin: 0, ymax: 100,
    yticks: range(0, 101, step: 20).map(v => (v, str(v) + "%")),
    ylabel: [Queda máxima do pico ao vale],
    lsize: 6.5pt,
    W: 12.4cm,
  ),
  caption: [Quedas máximas aproximadas de episódios selecionados (valores de memória, para ordem de grandeza).],
  supplement: [Figura],
)

=== Lições regulatórias

As crises levaram à criação de *bancos centrais* (Fed, 1913), *seguro de depósitos* (FDIC, 1933; FGC, no Brasil, 1995), *separação entre bancos comerciais e de investimento* (Glass-Steagall, 1933), *supervisão de mercados* (SEC, 1934; CVM, 1976), *regras de capital* (Basileia I, II e III), *testes de estresse* e *regimes de resolução bancária*.

=== Normas e marcos de origem

#tabela(
  columns: (1.1fr, 1.5fr),
  header: ([Tema], [Marco (a conferir)]),
  [EUA, 1930s], [Securities Act (1933), Securities Exchange Act (1934), Glass-Steagall],
  [Brasil, 1964–1976], [Lei 4.595/1964 (SFN), Lei 6.385/1976 (CVM), Lei 6.404/1976 (S.A.)],
  [Brasil, 1994–2000], [Plano Real, Proer (1995), FGC (1995), Lei de Responsabilidade Fiscal (2000)],
  [Basileia I, II e III], [Comitê de Basileia (BIS): 1988, 2004 e 2010],
  [EUA, 2010], [Lei Dodd-Frank],
  [Brasil, 2021], [Autonomia do Banco Central (LC 179/2021)],
)

== Matemática das Crises e do Longo Prazo

=== Queda e recuperação

Uma queda $p$ exige uma alta $x = 1 / (1 - p) - 1$ para recuperar. A tabela abaixo usa as quedas aproximadas:

#tabela(
  columns: (auto, auto, auto),
  header: ([Episódio], [Queda], [Alta para recuperar]),
  [S&P 1929–32], [−86%], [+614%],
  [Nasdaq 2000–02], [−78%], [+355%],
  [Bitcoin 2021–22], [−77%], [+335%],
  [Ibovespa 2008], [−60%], [+150%],
  [S&P 2007–09], [−57%], [+133%],
  [Ibovespa 2020], [−46%], [+85%],
  [S&P 2020], [−34%], [+52%],
)

=== Tempo de recuperação

Se após uma queda $p$ o ativo rende $g$ ao ano, o tempo para recuperar é $n = ln(1 / (1 - p)) / ln(1 + g)$. Para uma queda de 50% e retorno de 10% ao ano: $n = ln 2 / ln "1,10" = "7,3"$ anos; para queda de 86% e retorno de 10%: $n = ln("7,14") / ln("1,10") = "20,6"$ anos. A recuperação *real* (descontada a inflação) pode ser ainda mais lenta; ativos sem fluxo de caixa podem *nunca* recuperar.

=== Inflação e poder de compra em hiperinflação

Com inflação de 80% ao mês, os preços multiplicam-se por $"1,80"^(12) approx 1.157$ vezes em um ano: R\$ 100 em 12 meses valem $100 / 1.157 = "8,6"$ centavos em poder de compra, se não rendem. Taxas de aplicação de 85% ao mês pagam só $("1,85" / "1,80" - 1) = "2,8"\%$ reais ao mês. A *correção monetária* era vital para a sobrevivência da poupança.

=== Retorno real de longo prazo

O retorno real médio histórico de ações de grandes mercados desenvolvidos é da ordem de 5% a 7% ao ano em séculos, mas com longos períodos de estagnação e quedas profundas. Um investimento de R\$ 100 com retorno real de 6% ao ano por 30 anos vira $100 times "1,06"^(30) = 574$ em poder de compra, enquanto com retorno real de 0% em uma "década perdida" fica inalterado. O *horizonte* e a *diversificação* são as defesas contra períodos adversos.

=== Dinâmica de uma corrida bancária

Banco com ativos de R\$ 100 (ilíquidos, vendíveis com desconto $d$ em venda forçada), depósitos de R\$ 92 e PL de R\$ 8. Se uma fração $f$ dos depositantes saca, o banco precisa vender ativos com desconto: para sacar $f times 92$, vende $f times 92 / (1 - d)$ de ativos. Com $d = 10\%$ e $f = 40\%$: sacam R\$ 36,8; o banco vende R\$ 40,9 de ativos (perda de R\$ 4,1), consumindo metade do PL; com $f = 70\%$: sacam R\$ 64,4 e vende R\$ 71,6 (perda de R\$ 7,2), quase todo o PL: *a corrida pode quebrar mesmo um banco solvente*.

=== Juros e preço de ativos em ciclos de aperto

O preço de um título de duration $D$ cai aproximadamente $D times Delta y$ com alta de juros: com duration de 7 anos e alta de 3 pontos nos juros, a perda é de cerca de 21%, mais que a perda média de renda fixa de curto prazo. Essa dinâmica explica as perdas em 1994 (EUA), 2013 e 2022.

== Exemplos Graduados

=== Nível 1 — Recuperação

Um ativo cai 50% e depois sobe 50%: fica em $"0,5" times "1,5" = "0,75"$ (ainda 25% abaixo). Para voltar ao valor inicial, precisa subir 100%. A mesma lógica vale para o fundo de pensão que perdeu 30% e precisa de 43% para voltar.

=== Nível 2 — Tempo de recuperação

Ações caem 50% em uma crise. Com retorno de recuperação de 10% ao ano, o tempo é $ln 2 / ln "1,10" = "7,3"$ anos; com 5% ao ano, $"14,2"$ anos. Quem precisa do dinheiro no meio do caminho (aposentadoria, despesas) *realiza* a perda. Por isso, dinheiro de curto prazo não deve estar em ativos de risco.

=== Nível 3 — Hiperinflação e correção monetária

Em dezembro de 1993, o IPCA mensal foi de 36,84%; use 40% como número redondo. Uma poupança de R\$ 1.000 em uma conta sem correção perderia $1 - 1 / "1,40" = "28,6"\%$ do poder de compra em um mês; com correção monetária de 40%, o valor real fica estável. Uma família com renda fixa e sem acesso a aplicações indexadas sofria o *imposto inflacionário*: quem tinha acesso ao sistema bancário se protegia melhor.

=== Nível 4 — Lições para um plano de investimentos

Um investidor de 45 anos com patrimônio de R\$ 1.000.000 planeja resistir a uma crise do porte de 2008: *queda de 55% em ações*. Com 60% do patrimônio em ações, perderia 33% do total; com reserva de dois anos de despesas (R\$ 120.000) em ativos seguros e aportes mantidos, não precisa vender na baixa; com 30% em ações, a perda seria de 16,5%. A *alocação*, a *reserva de liquidez* e a *disciplina* são as defesas.

== Casos Reais

#tabela(
  columns: (auto, 1.7fr, 1.4fr),
  header: ([Episódio], [O que aconteceu], [Lição]),
  [Brasil, 1990 — Plano Collor], [Bloqueio, por 18 meses, dos saldos de contas e poupança acima de 50 mil cruzados novos], [Risco institucional existe; reserva fora do alcance de choques é difícil],
  [Brasil, 1995 — Proer], [Reestruturação de bancos para evitar corrida bancária], [Estabilidade tem custo fiscal e risco moral],
  [Argentina, 2001], [Calote de cerca de US\$ 95 bilhões, fim da conversibilidade e "corralito"], [Câmbio fixo e dívida em dólar; restrições a saques],
  [Mundo, 2008 — Lehman e AIG], [A quebra e os resgates mostraram o risco sistêmico], [Alavancagem e interconexão],
  [Grécia, 2012], [Reestruturação da dívida com perdas a credores privados], [Dívida soberana não é livre de risco],
  [Brasil, 2015–2016], [Recessão, perda do grau de investimento e inflação alta], [Risco fiscal e perda de credibilidade],
  [Mundo, 2020], [Pandemia: queda rápida, intervenção maciça e recuperação em V], [Choques exógenos e política monetária e fiscal agressiva],
  [Mundo, 2022–2023], [Alta de juros: ações e títulos caíram; SVB e Credit Suisse], [Risco de taxa de juros e de confiança bancária],
)

Os resumos acima são fatos amplamente noticiados; confira detalhes em fontes primárias.

== Comparativos e Quando Aplicar Cada Lição

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Tipo de crise], [Característica], [Proteção típica]),
  [Bolha de ativos], [Euforia e alavancagem], [Valuation, diversificação, disciplina],
  [Bancária], [Corrida e descasamento], [Capital, liquidez e seguro de depósitos],
  [Cambial], [Câmbio fixo e dívida externa], [Reservas, câmbio flutuante, hedge],
  [Soberana], [Dívida pública insustentável], [Responsabilidade fiscal e diversificação de credores],
  [Inflacionária], [Perda do poder de compra], [Ativos reais e indexados],
  [Exógena (pandemia, guerra)], [Choque súbito], [Liquidez, diversificação e flexibilidade],
)

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Indicador de alerta], [O que sinaliza], [Exemplo], [Ação]),
  [Crédito crescendo muito acima do PIB], [Excesso de alavancagem], [Pré-2008], [Reduzir risco e alavancagem],
  [Valuations muito acima da história], [Preços elevados], [1999 e 2021], [Moderar exposição e exigir margem de segurança],
  [Descasamento de moedas ou prazos], [Fragilidade em choque], [Ásia 1997], [Hedge e alongamento],
  [Narrativa "desta vez é diferente"], [Euforia], [Quase todas as bolhas], [Ceticismo e disciplina],
  [Déficit fiscal e dívida em alta com juros altos], [Risco soberano], [Brasil 2015], [Reduzir exposição a títulos longos e câmbio],
)

== Erros Comuns e Casos-Limite

*Erros comuns*
1. Extrapolar o passado recente: bolhas e crises ocorrem após longos períodos de calma.
2. Achar que a crise terminou só porque o preço parou de cair.
3. Esperar o fundo exato para comprar; ninguém o prevê.
4. Vender na queda por pânico e voltar só na recuperação.
5. Concentrar-se em um ativo, setor ou país porque "o histórico é bom".
6. Ignorar o risco de liquidez e de alavancagem em seu próprio balanço.
7. Esquecer que a recuperação real pode ser mais lenta que a nominal.
8. Aprender a lição errada: tentar prever crises em vez de se preparar para elas.

*Casos-limite*
- *Mercados que nunca recuperam:* o Nikkei levou mais de 30 anos para recuperar o pico de 1989; Brasil e Argentina tiveram períodos de perdas reais prolongadas.
- *Viés de sobrevivência:* estudos de "séculos de retorno" se baseiam em mercados que sobreviveram.
- *Crises sem grandes quedas de bolsa:* crises cambiais ou de dívida podem ocorrer com bolsas estáveis.
- *Sobreviver e melhorar:* quem tem liquidez na crise compra ativos baratos.
- *Intervenções:* podem encurtar a crise, criando risco moral.

== Exercícios

*Nível 1 — Básico*
1. Que alta é necessária para recuperar uma queda de 50%?
2. Quais as fases de uma bolha, segundo Minsky?
3. O que é uma corrida bancária?
4. O que é risco moral?
5. Cite dois mecanismos criados após crises para proteger depositantes.
6. Quando o Plano Real foi lançado?
7. O que foi o Plano Collor?
8. O que significa "too big to fail"?

*Nível 2 — Intermediário*
9. Calcule a alta necessária para recuperar quedas de 30%, 57% e 77%.
10. Tempo para recuperar uma queda de 50% com retornos de 10% e de 5% ao ano.
11. Perda de poder de compra em um mês com inflação de 40%.
12. Retorno real de uma aplicação a 85% ao mês com inflação de 80% ao mês.
13. Perda de um título com duration de 7 anos e alta de 3 pontos nos juros.
14. Uma carteira com 60% em ações perde 55% das ações: perda total (sem outros efeitos).
15. R\$ 100 por 30 anos com retorno real de 6%: valor final em poder de compra.
16. Em uma corrida a $f = 40\%$ com desconto de 10% nos ativos: quanto o banco precisa vender e qual a perda?

*Nível 3 — Avançado*
17. Deduza $x = 1 / (1 - p) - 1$ e o tempo de recuperação $n = ln(1 / (1 - p)) / ln(1 + g)$.
18. Explique por que um banco solvente pode quebrar em uma corrida.
19. Compare as crises de 1929 e 2008 quanto a causas, respostas e consequências.
20. Discuta a "deflação de dívidas" de Irving Fisher.
21. Que sinais de alerta você monitoraria em um ciclo de crédito?
22. Elabore uma lista de regras práticas de investimento baseadas nas lições históricas.

== Gabarito Comentado

*Nível 1*
1. $1 / "0,5" - 1 = 100\%$.
2. Deslocamento, boom, euforia, realização de lucros e pânico.
3. Saques simultâneos de depositantes que levam à quebra do banco.
4. Incentivo a assumir riscos excessivos por esperar socorro.
5. Seguro de depósitos (FDIC, FGC) e prestamista de última instância (banco central), além de regras de capital.
6. Em 1994 (URV em março e nova moeda em julho).
7. Plano de 1990 que bloqueou ativos financeiros e trocou a moeda.
8. Instituição tão grande ou conectada que sua quebra ameaçaria o sistema, levando a socorro.

*Nível 2*
9. $1 / "0,70" - 1 = "42,9"\%$; $1 / "0,43" - 1 = "132,6"\%$; $1 / "0,23" - 1 = "334,8"\%$.
10. $ln 2 / ln "1,10" = "7,3"$ anos; $ln 2 / ln "1,05" = "14,2"$ anos.
11. $1 - 1 / "1,40" = "28,6"\%$.
12. $"1,85" / "1,80" - 1 = "2,8"\%$ ao mês.
13. Cerca de $7 times 3\% = 21\%$.
14. $"0,60" times 55\% = 33\%$.
15. $100 times "1,06"^(30) = 574$.
16. Saques de $"0,4" times 92 = "36,8"$; ativos a vender $= "36,8" / "0,90" = "40,9"$; perda $= "4,1"$.

*Nível 3*
17. Perda $p$: $V arrow.r V(1 - p)$; ganho $x$ com $V(1 - p)(1 + x) = V$ dá $x = 1 / (1 - p) - 1$. Com crescimento $g$ ao ano: $(1 - p)(1 + g)^n = 1$, logo $n = ln(1 / (1 - p)) / ln(1 + g)$.
18. Os ativos são menos líquidos que os depósitos; para pagar saques, vende-se com desconto, o que consome o PL; se a expectativa de corrida se espalha, mesmo bancos solventes quebram sem apoio de liquidez.
19. 1929: bolha de ações e alavancagem, 9.000 bancos quebraram, resposta inicial tardia, depressão e criação de SEC e FDIC; 2008: crédito imobiliário e securitização, quebra do Lehman, respostas rápidas (juros zero, compras de ativos e capital), recessão profunda mas menor, e Basileia III e Dodd-Frank.
20. Em uma queda geral de preços, o valor real das dívidas aumenta, os devedores vendem ativos para pagar, o que derruba ainda mais os preços e agrava a crise; é um mecanismo de espiral.
21. Crédito/PIB, spreads de crédito, valuations, alavancagem de famílias e empresas, descasamento de prazos e moedas, endividamento público, posicionamento de investidores.
22. Por exemplo: ter reserva de liquidez; evitar alavancagem excessiva; diversificar por classe, país e moeda; rebalancear; desconfiar de promessas de retorno garantido; não depender de prever crises; manter horizonte longo e aportes regulares.


== Do Padrão-Ouro ao Dinheiro Fiduciário e Três Episódios que Moldaram o Mercado

*Nota:* as datas e os valores desta seção vêm da minha memória de fontes históricas e *não foram conferidos em fonte oficial nesta sessão*; confira-os antes de citá-los.

=== Padrão-ouro e Bretton Woods

No *padrão-ouro clássico* (aproximadamente de 1870 a 1914), as moedas eram conversíveis em ouro a paridades fixas, o que limitava a expansão monetária e dava estabilidade cambial, ao custo de pouca flexibilidade diante de crises. Depois das duas guerras, o acordo de *Bretton Woods* (1944) criou um sistema em que as moedas tinham paridade fixa em relação ao dólar e o dólar era convertível em ouro a *US\$ 35 por onça*; nasceram o *FMI* e o *Banco Mundial*. Em agosto de 1971, os Estados Unidos suspenderam a conversibilidade do dólar em ouro (o "choque Nixon"), e na década de 1970 as principais moedas passaram a flutuar. Desde então o mundo vive o regime de *moeda fiduciária* (sem lastro em ouro), em que o banco central controla a oferta de moeda e o câmbio é determinado pelo mercado ou administrado por cada país.

=== A quebra de 1929 e a lentidão da recuperação

O índice Dow Jones chegou ao pico de cerca de *381* pontos em setembro de 1929, caiu em outubro de 1929 (dias conhecidos como "quinta-feira negra" e "terça-feira negra") e atingiu a mínima de cerca de *41* pontos em julho de 1932. A queda de pico a vale foi de aproximadamente *89%*, e para recuperar o patamar anterior seria necessária uma alta de cerca de *825%*, o que só ocorreu em meados da década de 1950. A lição matemática (perdas profundas exigem ganhos desproporcionais) e a lição institucional (a crise levou à criação da SEC e à regulação do mercado de capitais nos Estados Unidos) permanecem.

=== A bolha das pontocom

O índice Nasdaq atingiu o pico de cerca de *5.049* pontos em março de 2000, em meio ao entusiasmo com empresas de internet de lucros incertos e avaliações baseadas em audiência e crescimento, e caiu para cerca de *1.114* pontos em outubro de 2002. A queda foi de cerca de *78%*; recuperar o pico exigiria alta de cerca de *353%*, o que levou cerca de 15 anos. Muitas empresas desapareceram, outras (que sobreviveram) tornaram-se gigantes: a bolha destruiu valor de empresas, não a tecnologia. A lição para o investidor é a distância entre *preço pago* e *fundamentos*, e entre a *tecnologia* e o *retorno do acionista*.

=== Moeda e inflação no Brasil: Cruzado e Real

O *Plano Cruzado* (fevereiro de 1986) congelou preços e criou o cruzado, mas o congelamento sem ajuste fiscal e monetário gerou desabastecimento e a inflação voltou. O *Plano Real* (1994) adotou uma transição por meio da *URV* (unidade de referência de valor), que alinhou preços antes da troca de moeda em 1º de julho de 1994, apoiada em âncora cambial inicial, política monetária restritiva e reformas fiscais. A diferença entre os planos ilustra que a estabilização exige *coerência de política econômica*, e não apenas mudança de moeda ou controle de preços.

=== Fraude contábil e confiança: o caso Americanas

Em janeiro de 2023, a varejista Americanas revelou "inconsistências contábeis" de cerca de R\$ 20 bilhões, e logo pediu recuperação judicial, com forte impacto sobre acionistas, credores e o mercado de crédito privado. O caso reforçou a importância de *governança, auditoria independente e análise de qualidade dos lucros* (como a conversão em caixa, vista no capítulo de contabilidade) e a de *diversificar* e limitar a concentração em um único emissor. Os detalhes do caso (valores, responsabilidades, desfecho) devem ser conferidos em fontes oficiais atualizadas.

== Alavancagem, Fraudes e Falhas de Governança: LTCM, Enron, Madoff e FTX

*Nota:* datas e valores desta seção vêm da minha memória de fontes públicas e *não foram conferidos em fonte oficial nesta sessão*; confirme-os antes de citar.

=== LTCM (1998): alavancagem sem margem para o erro

O fundo *Long-Term Capital Management* (LTCM), que tinha entre seus sócios ganhadores do prêmio Nobel de economia, operava arbitragens de baixo risco aparente com *alavancagem muito alta*: na ordem de grandes dezenas de vezes o patrimônio. Com patrimônio de cerca de US\$ 4,7 bilhões e ativos próximos de US\$ 125 bilhões (valores aproximados), a alavancagem era de cerca de *27 vezes*: uma perda de apenas $"4,7" / 125 = "3,8"%$ nos ativos apagaria todo o patrimônio, e um movimento adverso de 1% nos ativos custava cerca de *27%* do patrimônio. Após a moratória da Rússia, em agosto de 1998, os *spreads* se afastaram em vez de convergir, e o fundo foi socorrido por um consórcio de bancos organizado sob a coordenação do Federal Reserve de Nova York. A lição: *modelos baseados em dados históricos subestimam caudas*, e alavancagem alta com liquidez baixa transforma volatilidade em insolvência.

=== Enron (2001): fraude contábil e governança

A Enron, gigante de energia dos Estados Unidos, usou entidades fora do balanço para esconder dívidas e inflar resultados, e entrou em falência em dezembro de 2001; sua auditora, a Arthur Andersen, encerrou as atividades no ano seguinte. A resposta regulatória foi a *Lei Sarbanes-Oxley* (2002), que reforçou a *responsabilidade dos executivos* sobre as demonstrações, a *independência da auditoria* e os *controles internos*. A lição para o investidor (vista no capítulo de contabilidade): *lucro sem caixa* e estruturas complexas fora do balanço são sinais de alerta.

=== Madoff (2008): a pirâmide que parecia retorno estável

Bernard Madoff operou durante décadas uma *pirâmide* (esquema Ponzi), pagando retornos de investidores antigos com aportes de novos e informando extratos fictícios de cerca de US\$ 65 bilhões. A aritmética mostra por que ela *sempre* colapsa: se um esquema promete 1% ao mês, o passivo prometido cresce $"1,01"^60 = "1,82"$ vezes em 5 anos e $"1,01"^120 = "3,30"$ vezes em 10, enquanto os ativos reais não crescem à mesma taxa. Os pagamentos só se sustentam com *captação crescente de novos recursos*, e qualquer onda de resgates (como em 2008) derruba o esquema. Sinais de alerta: *retornos suaves demais*, *estratégia opaca*, *custódia e auditoria ligadas ao próprio gestor* e promessa de retorno sem risco.

=== FTX (2022): custódia, conflitos e cripto

A corretora de criptoativos *FTX* pediu falência em novembro de 2022, depois de ficar claro que recursos de clientes haviam sido usados em operações de empresa ligada ao mesmo grupo. O caso reuniu *conflito de interesses*, *falta de segregação patrimonial*, *governança fraca* e ausência de supervisão. A lição: *quem custodia os seus ativos* e *como eles estão segregados* são perguntas centrais; o capítulo de criptoativos e o de regulação detalham a diferença entre ativos mantidos pelo cliente e ativos em custódia de terceiros.

== A Âncora Cambial e a Apreciação Real: a Aritmética por Trás das Crises Cambiais

=== O mecanismo

Muitos planos de estabilização usaram uma *âncora cambial*: o câmbio nominal fica fixo (ou desvaliza menos que a inflação) para segurar a inflação doméstica. O custo é a *apreciação real*: se a inflação interna é maior que a externa e o câmbio nominal não se ajusta, os preços do país ficam *cada vez mais altos em dólares*. O câmbio real varia na proporção $ ((1 + pi) / (1 + pi^*))^t $. Com inflação interna de 10% ao ano, inflação externa de 3% e câmbio nominal fixo, o acumulado é:

#tabela(
  columns: (auto, auto),
  header: ([Anos], [Apreciação real acumulada (preços internos em dólares) e alta do dólar necessária para restaurar a paridade]),
  [1], [6,8%],
  [2], [14,1%],
  [3], [21,8%],
  [4], [30,1%],
)

Em quatro anos, os preços internos ficam 30,1% mais altos em dólares, e para restaurar a competitividade original o dólar teria de subir esse mesmo percentual em relação ao câmbio fixo.

=== Consequências

A *apreciação real* encarece as exportações e barateia as importações: o *déficit em conta corrente* aumenta e precisa ser financiado por entrada de capital (que atrai investidores pelos juros altos, mas é *volátil*). Quando o financiamento seca (como nas crises do México em 1994, da Ásia em 1997, da Rússia em 1998 e na desvalorização brasileira de 1999), o *ajuste é abrupto*: o câmbio salta, a inflação reage e os juros sobem. Regimes de *câmbio flutuante* com *metas de inflação* e *reservas* amortecem esses choques, ao custo de maior volatilidade do câmbio. A lição histórica é de que uma âncora cambial funciona *como transição curta*, e não como regime permanente, se a inflação interna não convergir à externa. Os números são ilustrativos; os episódios históricos citados devem ser conferidos em fontes especializadas.

== A Aritmética de uma Bolha: Quando o Preço Cresce Apenas Porque os Outros Pagam Mais

=== O modelo da bolha racional

Se um ativo vale pelos seus fluxos de caixa, o preço de mercado é o valor presente desses fluxos. Uma *bolha* surge quando o preço inclui um componente que *cresce à taxa de desconto*, apenas porque se espera vendê-lo a alguém por mais no futuro. Seja um ativo com valor fundamental de R\$ 100 (o valor presente dos seus fluxos, que rendem 12% ao ano em dividendos sobre esse valor) e taxa exigida de 12% ao ano. Se o preço inclui um componente de bolha que começa em R\$ 10 e cresce a 12% ao ano, o *retorno para o comprador* continua igual à taxa exigida (por isso o preço é "racional" para quem entra), mas o preço *se descola do fundamento*:

#tabela(
  columns: (auto, auto, auto, auto),
  header: ([Ano], [Componente de bolha], [Preço de mercado], [Parcela do preço que é bolha]),
  [0], [R\$ 10,0], [R\$ 110,0], [9%],
  [1], [R\$ 11,2], [R\$ 111,2], [10%],
  [2], [R\$ 12,5], [R\$ 112,5], [11%],
  [3], [R\$ 14,0], [R\$ 114,0], [12%],
  [5], [R\$ 17,6], [R\$ 117,6], [15%],
  [8], [R\$ 24,8], [R\$ 124,8], [20%],
  [10], [R\$ 31,1], [R\$ 131,1], [24%],
)

=== Por que bolhas terminam

O componente de bolha *não distribui fluxos*: só se realiza se houver um comprador seguinte disposto a pagar mais, e exige *novos compradores em número crescente*. Em dez anos, ele seria 3,11 vezes o inicial, e a parcela do preço que é bolha passa de 9% para 24%. Quando a *oferta de novos compradores* seca, ou o crédito que financiava as compras encarece, o preço *colapsa* para o fundamento, e a perda para o último comprador é do tamanho do componente de bolha. Sinais históricos: *crédito abundante* e *alavancagem* financiando compras, *narrativas* de "nova era", *avaliações que só se justificam* com premissas de crescimento improváveis e *entrada de investidores inexperientes*. Identificar uma bolha *em tempo real* é difícil (o mercado pode estar certo sobre o crescimento), e o custo de sair cedo pode ser alto. Os números são ilustrativos.

== Estudo de Caso Resolvido: Uma Carteira 60/40 em 2008

*Situação.* Um investidor tem *R\$ 1.000.000*: 60% em ações e 40% em títulos de renda fixa. Em um episódio de crise do porte de 2008, suponha que as ações caiam *55%* e a renda fixa de qualidade suba *10%*.

*Passo 1 — Resultado.* Ações: $600.000 times (-55\%) = -330.000$; renda fixa: $400.000 times 10\% = +40.000$; perda total de *R\$ 290.000 (−29%)*; patrimônio de R\$ 710.000. Para recuperar, precisa subir $1 / "0,71" - 1 = "40,8"\%$.

*Passo 2 — Alocação mais conservadora.* Com 30% em ações e 70% em renda fixa: $300.000 times (-55\%) + 700.000 times 10\% = -165.000 + 70.000 = -95.000$ (*−9,5%*); a recuperação exige $1 / "0,905" - 1 = "10,5"\%$. A perda é *cerca de um terço* da carteira de 60% em ações.

*Passo 3 — Comportamento.* O investidor com 60% em ações que *vende no fundo* realiza a perda de 29% e, quando o mercado se recupera, fica de fora; o investidor que *mantém* e *aporta* recompra a preços baixos. Um *resgate forçado* (por exemplo, necessidade de caixa de R\$ 100.000) em plena queda força a venda de R\$ 100.000 *a preços deprimidos*, destruindo parte do valor futuro: por isso, *reserva de liquidez* separada é a defesa mais barata.

*Passo 4 — Lições.* *(i)* A *alocação* (não a seleção de ativos) determina o tamanho da perda; *(ii)* a *diversificação funciona* em crises quando inclui ativos de qualidade (títulos soberanos); *(iii)* *rebalancear* na queda (vender renda fixa que subiu e comprar ações baratas) é difícil emocionalmente, mas historicamente recompensado; *(iv)* o *horizonte* importa: quem precisa do dinheiro em 2 anos não deve ter 60% em ações.

*Conclusão.* Em crises, a alocação e a reserva de liquidez decidem quem sobrevive e quem realiza o prejuízo.

== Resumo e Leituras Recomendadas

#checklist[
  - Bolhas seguem o ciclo de Minsky (deslocamento, boom, euforia, realização de lucros, pânico); alavancagem, descasamento e confiança são os amplificadores.
  - Uma queda $p$ exige alta $1 / (1 - p) - 1$; recuperações levam anos e podem não ocorrer em termos reais.
  - A história brasileira (inflação, planos, Real, tripé) mostra o valor da estabilidade e do risco institucional.
  - Defesas: reserva de liquidez, diversificação, horizonte longo, rebalanceamento e disciplina.
]

*Leituras recomendadas*
- REINHART, Carmen; ROGOFF, Kenneth. _Oito Séculos de Loucura Financeira_. Campus.
- KINDLEBERGER, Charles; ALIBER, Robert. _Manias, Pânicos e Crashes_. Nova Fronteira.
- MINSKY, Hyman. _Stabilizing an Unstable Economy_. McGraw-Hill.
- GALBRAITH, John K. _O Colapso da Bolsa em 1929_. Pioneira.
- SHILLER, Robert. _Exuberância Irracional_. Campus.
- Portais: Banco Central, IBGE, Tesouro Nacional e BIS.


= Próximos Passos: Integração, Carreira e Estudo Contínuo

#objetivos(
  [Integrar os conceitos do livro em problemas que combinam vários capítulos.],
  [Montar um plano de estudos e uma rotina de acompanhamento do mercado e de prática numérica.],
  [Conhecer as principais certificações, fontes oficiais e comunidades profissionais.],
  [Estabelecer hábitos de verificação de informação, ética e aprendizado contínuo.],
)

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Nota sobre fontes.* Certificações, exigências e instituições citadas vêm do meu conhecimento e *não foram conferidas em fontes oficiais nesta sessão*; confirme requisitos e vigência nos sites oficiais.
]

== Como Consolidar a Base

Dominar os capítulos anteriores significa possuir o vocabulário e o raciocínio para conversar com clareza sobre juros, inflação, sistema financeiro, produtos de renda fixa e variável, fundos, derivativos, contabilidade, valuation, risco, carteira, tributação e planejamento. O passo seguinte é *consolidar pela prática*: resolver problemas, ler resultados reais e discutir com outras pessoas.

1. *Prática numérica periódica:* refazer em planilha os cálculos de juros compostos, taxa real, equivalência de taxas, Price e SAC, VPL e TIR, duration, VaR, margens e indicadores.
2. *Leitura ativa do noticiário:* ao ler uma notícia sobre Copom, IPCA, dólar ou resultado de uma empresa, identifique quais conceitos explicam o evento e que ativos tendem a reagir.
3. *Análise de demonstrativos reais:* baixe a DRE, o balanço e a DFC de uma empresa aberta e reconstrua indicadores (margens, Dupont, dívida líquida/EBITDA, FCL).
4. *Registro de decisões:* mantenha um diário de investimentos com tese, premissas, prazo e critério de saída; revise os resultados e os erros.
5. *Verificação:* sempre confirme normas, alíquotas e dados nas fontes oficiais.

== Problemas Integradores

Os problemas abaixo combinam conceitos de vários capítulos e usam os números já vistos no livro.

*Bloco A — Renda fixa e matemática*
1. Um investidor com R\$ 100.000 compara, para 400 dias, um CDB a 110% do CDI e uma LCI a 92% do CDI. Qual rende mais após o IR?
2. Qual a parcela de um financiamento Price de R\$ 100.000 em 36 meses a 1,5% ao mês? Qual o total de juros?
3. Um zero cupom indexado ao IPCA de 10 anos é comprado a IPCA + 7,40%. Qual a variação do preço se a taxa real for a 8,40% logo depois?
4. Qual o PU de um DI de 300 dias úteis a 13,70% ao ano?

*Bloco B — Análise e risco*
5. Uma empresa tem valor de mercado de R\$ 1.200 mm, dívida líquida de R\$ 300 mm e EBITDA de R\$ 200 mm. Qual o EV/EBITDA? E o valor por ação do FCD simplificado dos capítulos de valuation?
6. Qual o VaR de 95% em 1 dia de uma carteira de R\$ 1.000.000 com volatilidade anual de 15%?
7. Carteira de 50% em A (14%, 20%) e 50% em B (9%, 10%), $rho = "0,3"$: retorno e volatilidade.
8. Para a Alfa S.A., qual o FCO e o FCL?

*Bloco C — Tributação, planejamento e risco pessoal*
9. Vendas de R\$ 35.000 em ações com lucro de R\$ 5.000: qual o DARF, considerando IR retido de 0,005% sobre as vendas?
10. Qual o aporte mensal para acumular R\$ 1.800.000 em 360 meses com retorno real de 4% ao ano?
11. Uma carteira de R\$ 400.000 tem 5% em bitcoin, que cai 77%. Qual a perda na carteira?
12. Banco com PD de 4%, LGD de 60% e EAD de R\$ 100.000: perda esperada? Quanto o spread deve cobrir, aproximadamente?

== Gabarito dos Problemas Integradores

1. CDB: $110\% times "0,825" = "90,75"\%$ do CDI isento equivalente; a LCI paga 92%: *a LCI rende mais* (desconsiderando risco, carência e liquidez), se emitida até 2026. Na conta exata, o empate está em 91,9%; com a retenção de 5% das emissões a partir de 2027, sobe a 96,5%, e o CDB vence.
2. $P = "R$" "3.615,24"$; total pago $"130.148,62"$; juros de *R\$ 30.148,62*.
3. $1.000 / "1,074"^(10) = "489,73"$ e $1.000 / "1,084"^(10) = "446,38"$: queda de *8,85%*.
4. $100.000 / "1,137"^(300 / 252) = "R$" "85.825,93"$.
5. $"EV/EBITDA" = (1.200 + 300) / 200 = "7,5"$x; FCD: *R\$ 9,40 por ação* (WACC de 12% e $g = 3\%$).
6. $"1,645" times "0,945"\% times 1.000.000 = "R$" 15.544$.
7. Retorno de 11,5%; volatilidade de $"12,45"\%$.
8. FCO $= 80 + 50 - 20 - 10 + 10 = 110$; FCL $= 110 - 80 = 30$.
9. IR $= 750$; IRRF $= "1,75"$; DARF de *R\$ 748,25*.
10. Aporte de *R\$ 2.626,70* por mês, em valores de hoje.
11. Perda de $77\% times 20.000 = "R$" 15.400$, ou *3,85%* da carteira.
12. $"EL" = "0,04" times "0,60" times 100.000 = "R$" 2.400$; o spread deve cobrir pelo menos essa perda (2,4% do EAD), além de custos, impostos e margem.


== Estudo de Caso Integrador: Uma Carteira de R\$ 200.000

*Situação.* Uma pessoa de 40 anos, com renda estável e perfil moderado, tem *R\$ 200.000*. *Metas:* (i) reserva de emergência de R\$ 30.000; (ii) R\$ 40.000 para uma entrada de imóvel em 3 anos; (iii) o restante para a aposentadoria (R\$ 130.000, horizonte de 25 anos).

*Passo 1 — Alocação por meta.* Reserva: *Tesouro Selic* (R\$ 30.000; líquido de cerca de 11,1% ao ano). Meta de 3 anos: *LCI/LCA isenta* (emitida até 2026) com vencimento próximo da data (R\$ 40.000; cerca de 12,5% líquidos, aproximadamente 92% do CDI). Aposentadoria: *IPCA+ longo* (50%: R\$ 65.000; cerca de 10,9% nominais líquidos, 7,5% + 5% de inflação com IR de 15%), *ações e FIIs* (30%: R\$ 39.000; retorno esperado de 14%, com volatilidade) e *exterior* (20%: R\$ 26.000; retorno esperado de 12% em reais).

*Passo 2 — Retorno esperado (hipotético).* $(30 times "11,1"\% + 40 times "12,5"\% + 65 times "10,94"\% + 39 times 14\% + 26 times 12\%) / 200 = "12,0"\%$ ao ano. É um número de *planejamento*, não uma previsão: depende de premissas de juros, inflação e câmbio.

*Passo 3 — Estresse.* Cenário de crise (ações −40%, exterior em reais −8% por queda externa amenizada pelo dólar, IPCA+ longo −8% por marcação a mercado): perda de $39 times "0,40" + 26 times "0,08" + 65 times "0,08" = "22,9"$ mil, ou *11,4%* do patrimônio. A *reserva* e a *meta de 3 anos* (R\$ 70.000, 35%) estão protegidas por serem de baixa volatilidade e de vencimento definido: o investidor *não precisa vender na baixa*.

*Passo 4 — Tributação e custos.* IR regressivo na renda fixa (LCI/LCA isentas se emitidas até 2026; 5% nas emissões posteriores); 15% sobre ganhos em ações/ETFs (com a regra de R\$ 20 mil apenas para ações); exterior conforme a regra vigente; taxa de custódia do Tesouro e taxas de fundos. Rebalancear com *aportes* sempre que possível.

*Passo 5 — Revisão e riscos.* *Seguros* (vida e invalidez, se houver dependentes); *verificação de FGC* (cada conglomerado até R\$ 250.000); *rebalanceamento anual* ou por limiar de 5 pontos; *revisão* a cada mudança de vida; *diário de decisões*. Reavaliar o *risco de concentração* em um único emissor ou em um único país.

*Conclusão.* O caso reúne o livro inteiro: *objetivos e prazos* definem a alocação; *matemática financeira e risco* medem retorno e perda; *tributação e regulação* definem o líquido e a proteção; *comportamento* decide se o plano será cumprido.

== Mapa de Integração: Do Problema ao Capítulo

A tabela abaixo liga perguntas práticas aos capítulos do livro, para uso como índice de consulta. Os números seguem a numeração impressa nos títulos dos capítulos.

#tabela(
  columns: (1.6fr, 1fr),
  header: ([Pergunta prática], [Onde estudar]),
  [Quanto rende de verdade este título, descontados inflação, imposto e taxas?], [1, 5, 22],
  [Por que a Selic, a inflação e o câmbio mexem nos preços dos ativos?], [2, 4, 11],
  [Como o preço de um título prefixado ou IPCA+ reage aos juros?], [5, 6],
  [Quando comprar ação, FII ou fundo, e quanto pagar por eles?], [7, 8, 16],
  [Como funcionam opções, futuros e hedge?], [9, 11],
  [Como o banco decide o crédito e quanto capital precisa ter?], [10],
  [Como ler um balanço e projetar fluxo de caixa?], [15, 16, 17],
  [Quanto risco estou correndo e como medir?], [18, 19],
  [Como montar, rebalancear e avaliar uma carteira?], [19, 20],
  [Quais são meus direitos de acionista e de investidor?], [24, 25],
  [Como planejar aposentadoria, seguros e sucessão?], [13, 23],
  [Como evitar golpes e vieses de comportamento?], [23, 26],
)

Uma sequência de estudo eficiente para quem recomeça é: *juros e matemática* (cap. 1), *sistema e produtos de renda fixa* (caps. 4 e 5), *tributação* (cap. 22), *renda variável e fundos* (caps. 7 e 8), *risco e carteira* (caps. 18 e 19) e *planejamento* (cap. 23); os demais entram conforme a necessidade. O critério é sempre o mesmo: entender o *mecanismo*, testar com *números próprios* e *conferir a norma vigente* na fonte oficial antes de decidir.

== Plano de Estudos Sugerido

#tabela(
  columns: (auto, 1fr, 1.5fr),
  header: ([Fase], [Foco], [Atividade prática]),
  [1 (Semanas 1 a 4)], [Juros, inflação e matemática financeira], [Reproduzir em planilha os exemplos; simular Price e SAC; construir tabela de equivalência],
  [2 (Semanas 5 a 6)], [Macroeconomia e SFN], [Acompanhar o Focus e o Copom; mapear quem regula o quê],
  [3 (Semanas 7 a 10)], [Renda fixa e crédito], [Simular compras no Tesouro Direto; comparar CDB e LCI; calcular duration de um título],
  [4 (Semanas 11 a 14)], [Renda variável, fundos e derivativos], [Acompanhar três empresas; ler uma lâmina de fundo; precificar uma opção],
  [5 (Semanas 15 a 18)], [Contabilidade e valuation], [Ler DRE, balanço e DFC de uma empresa; montar um FCD simples],
  [6 (Semanas 19 a 22)], [Risco e carteira], [Calcular VaR e Sharpe; montar uma política de investimento],
  [7 (Semanas 23 a 26)], [Imóveis, exterior e cripto], [Comparar FIIs; simular investimento em BDR e ETF; avaliar riscos de cripto],
  [8 (Semanas 27 a 29)], [Tributação, planejamento e regulação], [Simular uma apuração mensal de renda variável; montar um plano financeiro pessoal],
  [Contínuo], [Revisão e atualização], [Refazer exercícios; acompanhar mudanças de normas e de mercado],
)

== Onde Buscar Informação Confiável

- *Banco Central do Brasil:* taxas, Copom, Focus, normas e estatísticas do sistema financeiro.
- *IBGE:* IPCA, PIB e demais indicadores.
- *Tesouro Nacional (Tesouro Direto e Tesouro Transparente):* preços, taxas e dados fiscais.
- *CVM:* demonstrações de companhias abertas, regulamentos de fundos e alertas ao investidor.
- *B3:* cotações, índices, calendário de proventos e regras de negociação.
- *ANBIMA:* curvas, preços indicativos, classificação e códigos de conduta.
- *SUSEP e PREVIC:* seguros e previdência.
- *Receita Federal:* regras tributárias e declaração de IR.
- *FGC:* produtos cobertos e limites.
- *Sites de relações com investidores das empresas:* releases, apresentações e demonstrações.
- *Organizações internacionais:* FMI, Banco Mundial, BIS e OCDE.

== Certificações e Carreira

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Certificação], [Para quem e para quê], [Observação]),
  [CPA (ANBIMA)], [Profissionais que atendem clientes e comercializam produtos de investimento], [Em 2026 tomou o lugar da CPA-10; é a base das demais],
  [C-Pro R e C-Pro I (ANBIMA)], [Relacionamento com clientes (R) e especialistas em investimentos (I)], [Em 2026 tomaram o lugar da CPA-20 e da CEA; a transição dos certificados antigos vai até 31/12/2026],
  [CGA (ANBIMA)], [Gestores de recursos], [Exigência para profissionais de gestão],
  [Assessor de Investimentos (ANCORD)], [Assessores de investimento ligados a corretoras], [Exame e credenciamento regulado],
  [CFP (Planejar)], [Planejadores financeiros], [Certificação internacional de planejamento],
  [CFA], [Análise e gestão de investimentos], [Programa de três níveis, global],
  [Certificações de risco e auditoria (FRM, CIA)], [Profissionais de risco e auditoria interna], [Especialização],
  [Registro de analista (CVM) e outros], [Analistas de valores mobiliários], [Regulação e credenciamento específicos],
)

Os requisitos mudam; confira nos sites das certificadoras. Para quem quer atuar no mercado, a *prática* (estágios, mesas de operação, análise de empresas, projetos) soma-se à teoria.

== Hábitos do Bom Investidor e do Bom Profissional

1. *Pensar em probabilidades e cenários*, não em certezas.
2. *Conhecer limites do que se sabe:* distinguir fato, estimativa e opinião.
3. *Verificar fontes* e desconfiar de promessas de retorno garantido.
4. *Priorizar a proteção do capital* antes de buscar retorno.
5. *Respeitar custos e impostos*, que são o retorno certo que se perde.
6. *Agir com ética:* evitar conflitos de interesse e informação privilegiada.
7. *Aprender continuamente:* o mercado muda, e as normas também.

== Resumo e Leituras Recomendadas

#checklist[
  - Consolidar o aprendizado exige prática numérica, leitura de demonstrativos reais e registro de decisões.
  - Os problemas integradores mostram como juros, risco, valuation, tributação e planejamento se combinam.
  - Fontes oficiais (BCB, IBGE, Tesouro, CVM, B3, ANBIMA, Receita) são a base para verificar dados e regras.
  - Certificações e experiência prática abrem a carreira, e a ética é indispensável.
]

*Leituras recomendadas*
- GRAHAM, Benjamin. _O Investidor Inteligente_. HarperCollins.
- MARKS, Howard. _O Mais Importante para o Investidor_. Alta Books.
- HOUSEL, Morgan. _A Psicologia Financeira_. Harper Collins.
- TALEB, Nassim. _A Lógica do Cisne Negro_. Best Business.
- DAMODARAN, Aswath. _Avaliação de Investimentos_. Qualitymark.


#heading(level: 1, numbering: none)[Apêndice A — Formulário]

Resumo das principais fórmulas do livro, agrupadas por área. Em todas, as taxas devem estar em *fração* (por exemplo, 0,10 para 10%) e na *mesma unidade de tempo* dos períodos.

#heading(level: 2, numbering: none)[A.1 Matemática financeira]

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Montante (juros compostos)], [$M = C (1 + i)^n$],
  [Valor presente], [$"VP" = M / (1 + i)^n$],
  [Juros simples], [$M = C (1 + i n)$],
  [Capitalização contínua], [$M = C e^(r t)$],
  [Taxa equivalente], [$i_s = (1 + i_a)^(1 / k) - 1$],
  [Taxa efetiva de uma nominal], [$(1 + j / m)^m - 1$],
  [Taxa real (Fisher)], [$r = (1 + n) / (1 + pi) - 1$],
  [Tempo para dobrar], [$n = ln 2 / ln(1 + i) approx 72 / i$],
  [Valor presente de série postecipada], [$"VP" = P (1 - (1 + i)^(-n)) / i$],
  [Valor futuro de série], [$"VF" = P ((1 + i)^n - 1) / i$],
  [Parcela (Price)], [$P = "VP" times i / (1 - (1 + i)^(-n))$],
  [Perpetuidade], [$"VP" = P / i$ ou $P_1 / (i - g)$],
  [VPL], [$"VPL" = sum F_t / (1 + k)^t$],
  [Valor anual equivalente], [$"VAE" = "VPL" / a_(n,k)$],
  [Parcela para uma meta], [$"PMT" = "VF" times i / ((1 + i)^n - 1)$],
)

#heading(level: 2, numbering: none)[A.2 Renda fixa]

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Preço de zero cupom (base 252)], [$"PU" = "VN" / (1 + i)^("du" / 252)$],
  [Preço de título com cupom], [$P = sum F_t / (1 + y)^t$],
  [Duration de Macaulay], [$D = (sum t F_t / (1 + y)^t) / P$],
  [Duration modificada], [$D_("mod") = D / (1 + y)$],
  [DV01], [$D_("mod") times P times "0,0001"$],
  [Convexidade], [$C = (sum t (t + 1) F_t / (1 + y)^(t + 2)) / P$],
  [Variação de preço], [$Delta P / P approx - D_("mod") Delta y + 1 / 2 C (Delta y)^2$],
  [Taxa a termo], [$f_("1,2") = (1 + z_2)^2 / (1 + z_1) - 1$],
  [Inflação implícita], [$pi_("impl") = (1 + i_("pré")) / (1 + r_("real")) - 1$],
  [Fator de % do CDI], [$product (1 + p times "TDI"_k)$ com $"TDI" = (1 + "CDI")^(1 / 252) - 1$],
  [Fator líquido de IR], [$F_L = 1 + (F - 1)(1 - t)$],
  [Equivalente isento (% do CDI, aproximado)], [$p_("iso") approx p_("CDB") times (1 - t)$],
  [Perda esperada], [$"PD" times "LGD" times "EAD"$],
)

#heading(level: 2, numbering: none)[A.3 Renda variável e valuation]

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Retorno total], [$R = (P_1 - P_0 + D) / P_0$],
  [Retorno anualizado (CAGR)], [$g = (V_n / V_0)^(1 / n) - 1$],
  [Alta para recuperar uma queda $p$], [$x = 1 / (1 - p) - 1$],
  [P/L, dividend yield, payout], [$P / "LPA"$; $"DPA" / P$; $"DPA" / "LPA"$],
  [EV], [$"EV" = "Valor de mercado" + "Dívida líquida"$],
  [Preço teórico pós-subscrição], [$"TERP" = (N P + M S) / (N + M)$],
  [Gordon], [$P = D_1 / (k - g)$],
  [CAPM], [$k = r_f + beta (r_m - r_f)$],
  [Beta alavancado (Hamada)], [$beta_L = beta_U [1 + (1 - t) D / E]$],
  [WACC], [$E / (E + D) k_e + D / (E + D) k_d (1 - t)$],
  [Valor terminal], [$"VT" = "FCFF"_n (1 + g) / ("WACC" - g)$],
  [P/VP justificado], [$("ROE" - g) / (k_e - g)$],
  [Lucro residual], [$("ROE" - k_e) times "PL"$],
)

#heading(level: 2, numbering: none)[A.4 Carteira, estatística e risco]

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Retorno de carteira], [$mu_p = sum w_i mu_i$],
  [Risco de carteira], [$sigma_p^2 = sum_i sum_j w_i w_j sigma_i sigma_j rho_(i j)$],
  [Mínima variância (2 ativos)], [$w_A^* = (sigma_B^2 - rho sigma_A sigma_B) / (sigma_A^2 + sigma_B^2 - 2 rho sigma_A sigma_B)$],
  [Sharpe], [$(R_p - R_f) / sigma_p$],
  [Treynor], [$(R_p - R_f) / beta_p$],
  [Alfa de Jensen], [$alpha = R_i - [r_f + beta (R_m - r_f)]$],
  [Beta], [$"Cov"(R_a, R_m) / "Var"(R_m)$],
  [Retorno logarítmico], [$ln(P_1 / P_0)$],
  [Anualização da volatilidade], [$sigma_("anual") = sigma_("diária") sqrt(252)$],
  [VaR paramétrico], [$z times sigma_("diária") times sqrt(h) times V$],
  [Intervalo de confiança da média], [$overline(r) plus.minus "1,96" s / sqrt(n)$],
  [Expectativa matemática], [$p G - (1 - p) P$],
  [Kelly], [$f^* = p - (1 - p) / b$],
)

#heading(level: 2, numbering: none)[A.5 Derivativos e câmbio]

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [PU do DI], [$100.000 / (1 + i)^("du" / 252)$],
  [Futuro de ativo com carrego], [$F = S (1 + r + u - y)^T$],
  [Paridade coberta de juros], [$F = S ((1 + r_("BRL")) / (1 + r_("USD")))^T$],
  [Paridade put-call], [$C - P = S - K e^(-r T)$],
  [Black-Scholes (Call)], [$C = S N(d_1) - K e^(-r T) N(d_2)$],
  [Binomial (1 período)], [$C = (q C_u + (1 - q) C_d) / (1 + r)$ com $q = (1 + r - d) / (u - d)$],
  [Retorno em reais de ativo externo], [$(1 + R_("ativo")) (1 + Delta e) - 1$],
  [Custo de dívida em moeda estrangeira], [$(1 + c_("USD")) (1 + Delta e) - 1$],
  [Câmbio real], [$e_("real") = e P^* / P$],
)

#heading(level: 2, numbering: none)[A.6 Contabilidade, macroeconomia e bancos]

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Equação fundamental], [$"Ativo" = "Passivo" + "PL"$],
  [FCO (indireto)], [$"LL" + "Depreciação" plus.minus Delta "NCG"$],
  [FCL], [$"FCO" - "Capex"$],
  [Dupont], [$"ROE" = "Margem" times "Giro" times "Alavancagem"$],
  [ROIC], [$"NOPAT" / "Capital investido"$],
  [Ciclo financeiro], [$"PMR" + "PME" - "PMP"$],
  [PIB (despesa)], [$C + I + G + (X - M)$],
  [Multiplicador keynesiano], [$1 / (1 - c)$],
  [Regra de Taylor], [$i = r^* + pi + alpha (pi - pi^*) + beta y$],
  [Primário estabilizador], [$p^* = b (i - g) / (1 + g)$],
  [Índice de Basileia], [$"PR" / "RWA"$],
  [Alavancagem bancária], [$"Ativo" / "PL"$],
  [Cap rate], [$"Renda líquida" / "Valor do imóvel"$],
)

#heading(level: 2, numbering: none)[A.7 Fórmulas adicionais dos capítulos]

#tabela(
  columns: (1.4fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Equação de Fisher], [$(1 + i) = (1 + r)(1 + pi^e)$],
  [Equação de Euler (utilidade log)], [$c_2 / c_1 = beta (1 + r)$],
  [Dívida/PIB], [$d_(t+1) = d_t (1 + r) / (1 + g) - "pb"$],
  [Lei de Okun], [$Delta u = -beta (g - g^*)$],
  [Multiplicador monetário], [$M = B (1 + c) / (c + r)$],
  [Teoria quantitativa], [$M V = P Y$],
  [VaR e ES normais], [$"VaR" = z_alpha sigma V$ e $"ES" = sigma phi(z_alpha) / (1 - alpha) V$],
  [Cornish-Fisher], [$z_"CF" = z + (z^2 - 1) S / 6 + (z^3 - 3 z) K / 24 - (2 z^3 - 5 z) S^2 / 36$],
  [EWMA], [$sigma_t^2 = lambda sigma_(t-1)^2 + (1 - lambda) r_(t-1)^2$],
  [Kupiec (razão de verossimilhança)], [$"LR" = -2 [ ln((1-p)^(N-x) p^x) - ln((1-hat(p))^(N-x) hat(p)^x) ]$],
  [Risco de uma carteira equiponderada], [$sigma_p = sigma sqrt(1/n + (1 - 1/n) rho)$],
  [Black-Litterman], [$mu = Pi + tau Sigma P^T (tau P Sigma P^T + Omega)^(-1) (Q - P Pi)$],
  [Retornos de equilíbrio], [$Pi = delta Sigma w$],
  [Carteira tangente], [$w prop Sigma^(-1) (mu - r_f)$],
  [Fórmula do preço a termo], [$F = S e^((r + u - y) T)$],
  [Perda impermanente (produto constante)], [$"PI" = 2 sqrt(r) / (1 + r) - 1$],
  [Prêmio puro com franquia (exponencial)], [$E[(X - d)^+] = m e^(-d/m)$],
  [Credibilidade de Bühlmann], [$P = Z overline(x) + (1 - Z) mu$, $Z = n/(n + k)$],
  [Perda esperada de crédito], [$"EL" = "PD" times "LGD" times "EAD"$],
  [LCR], [$"HQLA" / ("Saídas" - "Entradas") >= 100%$],
  [Z-Score de Altman], [$"1,2" X_1 + "1,4" X_2 + "3,3" X_3 + "0,6" X_4 + X_5$],
  [GAO], [$"Margem de contribuição" / "EBIT"$],
  [PMR, PME, PMP], [$"Contas a receber"/"Receita" times 360$; $"Estoques"/"CMV" times 360$; $"Fornecedores"/"CMV" times 360$],
  [Razão de variância], [$"VR"(2) = 1 + rho_1$],
  [Spread de Glosten-Milgrom], [$"spread" = mu (V_H - V_L)$],
  [Lucro por ação após fusão], [$("LL"_A + "LL"_B) / ("Ações"_A + "Ações novas")$],
  [VET (câmbio)], [$("Valor" times "cotação" times (1 + "spread") times (1 + "IOF") + "tarifa") / "Valor"$],
)

#heading(level: 1, numbering: none)[Apêndice B — Glossário]

#set par(justify: false)

- *Ação:* fração do capital social de uma sociedade anônima.
- *Ágio e deságio:* preço acima ou abaixo do valor de referência.
- *Alavancagem:* uso de dívida ou derivativos para ampliar a exposição além do capital próprio.
- *Alfa:* retorno acima do esperado para o risco assumido.
- *Alienação fiduciária:* garantia em que o bem fica em propriedade do credor até a quitação.
- *Amortização:* redução do saldo devedor ou do valor de um ativo ao longo do tempo.
- *ANBIMA:* associação de autorregulação do mercado financeiro e de capitais.
- *Arbitragem:* lucro sem risco explorando diferenças de preço.
- *Ativo:* bens e direitos de uma entidade.
- *Aval e fiança:* garantias pessoais de pagamento por terceiro.
- *B3:* bolsa e infraestrutura do mercado de capitais brasileiro.
- *Backtest:* teste de uma estratégia com dados históricos.
- *Backwardation:* curva de preços futuros abaixo do preço à vista, típica de forte rendimento de conveniência.
- *Bail-in:* absorção de perdas de um banco por seus próprios credores, em vez de dinheiro público (bail-out).
- *Balança comercial:* exportações menos importações de bens.
- *Basileia:* conjunto de padrões internacionais de capital e liquidez para bancos.
- *BDR:* recibo, negociado na B3, de ações estrangeiras.
- *Benchmark:* referência de comparação de desempenho.
- *Beta:* sensibilidade de um ativo ao mercado.
- *Black-Litterman:* modelo que combina retornos de equilíbrio de mercado com opiniões do gestor para gerar carteiras mais estáveis.
- *Bolha:* preço muito acima do valor fundamental, sustentado por expectativa de revenda.
- *Bonificação:* distribuição gratuita de novas ações.
- *Bookbuilding:* coleta de intenções de compra para precificar uma oferta.
- *Call:* opção de compra.
- *Cap table:* tabela de capitalização que mostra a participação de cada sócio e investidor em uma empresa.
- *Capex:* investimento em bens de capital.
- *Capital de giro:* recursos para sustentar a operação do dia a dia.
- *Carry trade:* captar em moeda de juros baixos para aplicar em moeda de juros altos, lucrando com o diferencial se a moeda não se depreciar o suficiente.
- *CDB:* certificado de depósito bancário.
- *CDI:* taxa média dos empréstimos interbancários de um dia.
- *CET:* custo efetivo total do crédito.
- *Ciclo financeiro:* prazo entre o pagamento a fornecedores e o recebimento de clientes (PMR + PME − PMP).
- *Circuit breaker:* interrupção automática de negociações após queda forte do índice.
- *CMN:* Conselho Monetário Nacional.
- *COE:* certificado de operações estruturadas.
- *Come-cotas:* antecipação semestral de IR em fundos, por redução de cotas.
- *Commodity:* bem padronizado, negociado globalmente.
- *Compulsório:* depósitos que os bancos mantêm no Banco Central.
- *Contango:* curva de preços futuros acima do preço à vista, refletindo custo de carregamento.
- *Convexidade:* curvatura da relação entre preço e yield.
- *Copom:* comitê do Banco Central que define a Selic meta.
- *Correlação:* medida de movimento conjunto, de −1 a +1.
- *Cota:* fração do patrimônio de um fundo.
- *Covenant:* cláusula de proteção ao credor.
- *CPR:* cédula de produto rural.
- *CRA e CRI:* certificados de recebíveis do agronegócio e imobiliários.
- *Curva de juros:* taxas de juros por prazo.
- *Custódia:* guarda e registro de ativos.
- *CVM:* Comissão de Valores Mobiliários.
- *D+2:* dois dias úteis após a negociação (liquidação de ações).
- *Data com e data ex:* última data com direito ao provento e primeira sem direito.
- *Debênture:* título de dívida de empresas.
- *Delta:* sensibilidade do preço de uma opção ao preço do ativo-objeto.
- *DI futuro:* contrato futuro de taxa de juros do CDI.
- *Dívida líquida:* dívida bruta menos caixa.
- *Dividendo:* parcela do lucro distribuída aos acionistas.
- *Drag along:* direito de forçar os demais sócios a vender junto em uma venda de controle.
- *Drawdown:* queda do pico ao vale.
- *DRE:* demonstração do resultado do exercício.
- *Duration:* prazo médio ponderado dos fluxos; mede a sensibilidade a juros.
- *EBIT e EBITDA:* lucro antes de juros e impostos; antes também de depreciação e amortização.
- *ETF:* fundo de índice negociado em bolsa.
- *EV (valor da firma):* valor de mercado mais dívida líquida.
- *EWMA:* média móvel com decaimento exponencial usada para estimar volatilidade.
- *Expected Shortfall:* perda média esperada além do VaR, também chamada de CVaR.
- *FCL:* fluxo de caixa livre.
- *FGC:* Fundo Garantidor de Créditos.
- *FIDC:* fundo que compra direitos creditórios e emite cotas de diferentes riscos (sênior, mezanino e subordinada).
- *FII e Fiagro:* fundos imobiliários e das cadeias agroindustriais.
- *Free float:* parcela das ações em livre circulação.
- *Futuro:* contrato padronizado de compra ou venda a prazo, com ajuste diário.
- *Gama:* variação do delta de uma opção por variação do preço do ativo.
- *Gregas:* sensibilidades do prêmio de uma opção (delta, gama, teta, vega, rô).
- *Hedge:* operação de proteção contra variações adversas.
- *Ibovespa:* principal índice de ações da B3.
- *IGP-M e IPCA:* índices de preços (FGV e IBGE).
- *Inflação:* aumento generalizado de preços.
- *Informação privilegiada:* informação relevante ainda não pública.
- *Interchange:* tarifa de intercâmbio paga pelo credenciador ao emissor do cartão em cada compra.
- *IOF:* imposto sobre operações financeiras.
- *IPO:* oferta pública inicial de ações.
- *JCP:* juros sobre capital próprio.
- *Juros compostos:* juros sobre o capital e sobre os juros acumulados.
- *Lastro:* ativo que garante um título.
- *LCA, LCI e LF:* letras de crédito do agronegócio e imobiliário; letra financeira.
- *Lei de Okun:* relação empírica entre crescimento do PIB e variação do desemprego.
- *Liquidez:* facilidade de converter em dinheiro sem perda relevante.
- *Marcação a mercado:* avaliação pelo preço atual de mercado.
- *Margem de garantia:* depósito exigido em operações com derivativos.
- *MDR:* taxa de desconto cobrada do lojista pela aceitação de cartões.
- *Moat:* vantagem competitiva duradoura.
- *MOIC:* múltiplo do capital investido: distribuições divididas pelo capital chamado.
- *NCG:* necessidade de capital de giro: contas a receber mais estoques menos fornecedores.
- *Nocional:* valor de referência de um derivativo.
- *OPA:* oferta pública de aquisição de ações.
- *Opção:* direito de comprar (call) ou vender (put) a preço fixo.
- *Open Finance:* compartilhamento de dados financeiros com consentimento.
- *P/L e P/VP:* preço sobre lucro e sobre valor patrimonial.
- *Passivo:* obrigações com terceiros.
- *Patrimônio líquido:* diferença entre ativos e passivos.
- *Payout:* parcela do lucro distribuída.
- *Perda impermanente:* perda do provedor de liquidez de um pool em relação a apenas manter os ativos.
- *PGBL e VGBL:* planos de previdência privada aberta.
- *PIB:* valor da produção final de uma economia em um período.
- *Pix:* sistema de pagamentos instantâneos do Banco Central.
- *Preferência de liquidação:* direito do investidor de receber primeiro, na venda ou liquidação, o valor do aporte ou a participação convertida (o maior).
- *Prêmio:* preço de uma opção ou de um seguro.
- *Price e SAC:* sistemas de amortização com parcelas fixas e com amortização constante.
- *Produto constante:* regra x·y = k de criadores de mercado automáticos em finanças descentralizadas.
- *PTAX:* cotação média do dólar calculada pelo Banco Central.
- *Put:* opção de venda.
- *Rating:* nota de risco de crédito.
- *Rebalanceamento:* retorno aos pesos-alvo de uma carteira.
- *Renda fixa e renda variável:* empréstimo com regra de remuneração conhecida; participação com retorno incerto.
- *Repasse cambial (pass-through):* parcela da depreciação cambial que chega aos preços.
- *ROE e ROIC:* retorno sobre o patrimônio e sobre o capital investido.
- *Selic:* taxa básica de juros da economia brasileira.
- *Sharpe:* retorno excedente por unidade de risco.
- *Short (venda a descoberto):* venda de ativo emprestado, apostando na queda.
- *Spread:* diferença entre duas taxas ou entre compra e venda.
- *Spread efetivo:* custo pago por quem executa uma ordem: duas vezes a diferença entre o preço e o ponto médio.
- *Stop:* ordem de gatilho para limitar perdas ou realizar ganhos.
- *Suitability:* adequação do produto ao perfil do investidor.
- *Swap:* troca de fluxos entre duas partes.
- *Tag along:* direito de venda de minoritários pelo preço pago ao controlador.
- *Taxa real:* taxa descontada da inflação.
- *Tesouro Direto:* programa de venda de títulos públicos a pessoas físicas.
- *TIR:* taxa que zera o valor presente líquido.
- *TR:* taxa referencial.
- *Unit:* certificado que reúne ações de uma empresa.
- *Valor presente:* valor de um fluxo futuro descontado a uma taxa.
- *VaR:* valor em risco.
- *Vesting:* aquisição gradual de ações ou opções ao longo do tempo, com eventual período de carência (cliff).
- *VET:* valor efetivo total: o que se paga por unidade de moeda, com spread, tarifas e impostos.
- *Volatilidade:* intensidade das oscilações de preço.
- *VPL:* valor presente líquido.
- *VWAP:* preço médio ponderado pelo volume negociado.
- *WACC:* custo médio ponderado de capital.
- *Winner's curse:* tendência de o vencedor de um leilão de valor comum ter superestimado o valor e pagar demais.
- *Yield (YTM):* taxa interna de retorno de um título mantido até o vencimento.
- *Zero cupom:* título sem pagamentos intermediários.

#heading(level: 1, numbering: none)[Apêndice C — Siglas e Instituições]

#tabela(
  columns: (auto, 1.7fr),
  header: ([Sigla], [Significado]),
  [ANBIMA], [Associação Brasileira das Entidades dos Mercados Financeiro e de Capitais],
  [ANCORD], [Associação Nacional das Corretoras e Distribuidoras (certificação de assessores)],
  [B3], [Brasil, Bolsa, Balcão],
  [BCB], [Banco Central do Brasil],
  [BSM], [BM&FBovespa Supervisão de Mercados],
  [CAM], [Câmara de Arbitragem do Mercado],
  [CFC], [Conselho Federal de Contabilidade],
  [CMN], [Conselho Monetário Nacional],
  [CNPC], [Conselho Nacional de Previdência Complementar],
  [CNSP], [Conselho Nacional de Seguros Privados],
  [COAF], [Conselho de Controle de Atividades Financeiras],
  [Copom], [Comitê de Política Monetária],
  [CPC], [Comitê de Pronunciamentos Contábeis],
  [CVM], [Comissão de Valores Mobiliários],
  [FGC], [Fundo Garantidor de Créditos],
  [FGTS], [Fundo de Garantia do Tempo de Serviço],
  [IBGE], [Instituto Brasileiro de Geografia e Estatística],
  [INSS], [Instituto Nacional do Seguro Social],
  [PREVIC], [Superintendência Nacional de Previdência Complementar],
  [SUSEP], [Superintendência de Seguros Privados],
  [SPB], [Sistema de Pagamentos Brasileiro],
  [STR], [Sistema de Transferência de Reservas],
  [FMI], [Fundo Monetário Internacional],
  [BIS], [Banco de Compensações Internacionais],
  [IFRS], [Normas Internacionais de Relatório Financeiro],
  [FATF/GAFI], [Grupo de Ação Financeira Internacional],
)
