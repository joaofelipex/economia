#set document(
  title: "Mercado Financeiro e Investimentos",
  author: "Obra de Referência"
)

#set page(
  paper: "a4",
  margin: (top: 2.7cm, bottom: 2.7cm, left: 2.5cm, right: 2.5cm),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: luma(110))
      Mercado Financeiro e Investimentos
      #h(1fr)
      Obra de Referência
      #line(length: 100%, stroke: 0.4pt + luma(200))
    ]
  }
)

#set text(
  font: "Liberation Serif",
  size: 11.5pt,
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

#show heading.where(level: 1): it => {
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

// =========================================================================
// CAPÍTULO 1
// =========================================================================
= Fundamentos Econômicos e Matemática Financeira Básica

== Introdução ao Tema e Visão Geral

Antes de falar em títulos públicos, ações na bolsa, taxas de juros, balanços de empresas ou decisões de investimento, é preciso entender uma ideia simples e poderosa: *o mercado financeiro existe para resolver um desencontro natural da economia*.

Em qualquer sociedade, no mesmo dia, há pessoas ou instituições que *têm dinheiro sobrando* (porque gastam menos do que ganham ou acumularam reservas) e outras que *precisam de dinheiro agora* (para abrir uma fábrica, expandir um negócio, comprar um imóvel, financiar uma operação ou cobrir despesas do governo). Se não existissem mecanismos confiáveis, ágeis e transparentes para conectar esses dois lados, grande parte das ideias produtivas morreria na gaveta e grande parte das poupanças ficaria parada ou mal alocada.

Ao longo deste primeiro capítulo, construiremos o alicerce econômico e matemático de tudo o que vem pela frente: o papel do mercado financeiro na economia, o valor do dinheiro no tempo, taxas de juros e indexadores no Brasil, política monetária e cenário macro básico, além do tripé dos investimentos (risco, retorno e liquidez) e diversificação.

== O Papel do Mercado Financeiro na Economia

Imagine uma cidade com três perfis econômicos:
- *Ana*, que recebe salário, mantém seu padrão de vida controlado e todo mês consegue guardar *R\$ 2.000*;
- *Carlos*, dono de uma padaria artesanal que deseja comprar um forno industrial de *R\$ 30.000* para aumentar a produção;
- *O Governo*, que precisa investir em infraestrutura e manter serviços públicos, gastando em certos períodos mais do que arrecada.

Ana é um *agente superavitário*: sua renda excede seus gastos atuais e ela possui poupança disponível. Carlos e o Governo são *agentes deficitários*: precisam de mais recursos hoje do que possuem em caixa para executar seus planos ou obrigações. O mercado financeiro é o conjunto de instituições, instrumentos, regras e ambientes que permite que a poupança de Ana chegue até Carlos ou ao Governo com segurança e remuneração justa.

=== Intermediação Direta vs. Intermediação Indireta

- *Intermediação indireta:* Entra uma instituição financeira no meio (como um banco comercial) que capta recursos de quem poupa (via CDB, poupança ou depósitos) e empresta para quem precisa. O poupador tem relação direta com o banco, sem necessariamente saber quem tomou o empréstimo final.
- *Intermediação direta:* Quem precisa de recursos vai diretamente ao mercado de capitais emitir títulos ou valores mobiliários (ações, debêntures, notas comerciais), e os investidores adquirem esses papéis diretamente, com apoio de intermediários como corretoras, distribuidoras e bancos de investimento na estruturação e distribuição.

== Valor do Dinheiro no Tempo

Entre receber *R\$ 1.000 hoje* ou *R\$ 1.000 daqui a 12 meses*, a escolha racional recai sobre receber hoje por dois motivos centrais:
1. *Preferência temporal:* As pessoas preferem dispor dos recursos no presente, pois o futuro carrega incertezas.
2. *Custo de oportunidade:* Ao abrir mão de R\$ 1.000 hoje, você renuncia ao rendimento que esse dinheiro geraria se fosse aplicado durante esses 12 meses.

=== Juros Simples vs. Juros Compostos

- *Juros simples:* Incidem apenas sobre o capital inicial (principal). Um capital de R\$ 1.000 a 1% ao mês rende sempre R\$ 10 por mês (crescimento linear).
- *Juros compostos:* Os juros de cada período incidem sobre o capital inicial somado aos juros acumulados nos períodos anteriores ("juros sobre juros"). É o regime padrão do mercado financeiro.

#exemplo(title: "Exemplo Prático — Juros Compostos")[
  Aplicando *R\$ 10.000* a *1% ao mês* no regime composto durante *3 meses*:
  - *Mês 1:* $10.000 times (1 + "0,01") = "R$" "10.100,00"$ (rendimento de R\$ 100,00).
  - *Mês 2:* $10.100 times (1 + "0,01") = "R$" "10.201,00"$ (rendimento de R\$ 101,00).
  - *Mês 3:* $10.201 times (1 + "0,01") = "R$" "10.303,01"$ (rendimento de R\$ 102,01).
  No regime simples o total seria R\$ 10.300,00; no composto, R\$ 10.303,01.
]

=== Valor Futuro (VF) e Valor Presente (VP)

- *Valor Futuro (VF):* Quanto valerá no futuro um capital aplicado hoje a uma taxa $i$ por $n$ períodos:
  $ "VF" = "VP" times (1 + i)^n $

- *Valor Presente (VP):* Quanto vale hoje um fluxo que será recebido no futuro, descontado à taxa $i$ por $n$ períodos:
  $ "VP" = "VF" / (1 + i)^n $

#exemplo(title: "Exemplo Prático — Valor Presente")[
  Um recebível pagará *R\$ 12.100 daqui a 2 anos*, e a taxa de desconto adequada ao risco é de *10% ao ano*:
  $ "VP" = 12.100 / (1 + "0,10")^2 = 12.100 / "1,21" = "R$" "10.000,00" $
  Receber R\$ 10.000 hoje ou R\$ 12.100 em 2 anos a 10% a.a. é financeiramente equivalente.
]

== Taxas de Juros e Indexadores

=== Taxa Nominal, Taxa Efetiva e Taxa Real

- *Taxa nominal:* Taxa contratual informada sem considerar capitalizações intermediárias ou inflação (ex.: "12% ao ano capitalizados mensalmente" implica 1% ao mês).
- *Taxa efetiva:* Taxa que realmente ocorre ao fim do período considerando a capitalização composta. Para 1% ao mês em 12 meses: $(1 + "0,01")^(12) - 1 approx "12,68"\%$ ao ano.
- *Taxa real:* Ganho efetivo de poder de compra descontando a inflação ($pi$), calculado pela equação de Fisher:
  $ 1 + r_"real" = (1 + r_"nominal") / (1 + pi) $

#exemplo(title: "Exemplo Prático — Taxa Real")[
  Se um título rende *12% ao ano* ($"0,12"$) e a inflação medida no período é de *5% ao ano* ($"0,05"$):
  $ 1 + r_"real" = "1,12" / "1,05" approx "1,06667" arrow.r.double r_"real" approx "6,67"\% "ao ano" $
]

=== Equivalência de Taxas

Em juros compostos, convertemos taxas usando potenciação e radiciação (nunca multiplicando ou dividindo diretamente por 12):
$ i_a = (1 + i_m)^(12) - 1 #h(2em) "e" #h(2em) i_m = (1 + i_a)^(1/12) - 1 $

Por exemplo, uma taxa de *0,80% ao mês* equivale a $("1,008")^(12) - 1 approx "10,034"\%$ ao ano.

=== Principais Referenciais e Indexadores no Brasil

- *Selic:* Taxa básica de juros da economia brasileira. A *Selic meta* é definida pelo Copom do Banco Central; a *Selic over* é a taxa média diária das operações lastreadas em títulos públicos federais.
- *CDI (Certificado de Depósito Interfinanceiro):* Taxa média dos empréstimos de 1 dia entre bancos. Caminha muito próxima da Selic over e serve como principal referência da renda fixa privada e de fundos.
- *IPCA (Índice Nacional de Preços ao Consumidor Amplo):* Índice oficial de inflação do Brasil, calculado pelo IBGE, usado como referência para a meta de inflação e para títulos indexados a preços.
- *IGP-M (Índice Geral de Preços – Mercado):* Calculado pela FGV, com grande peso de preços no atacado/produtor, muito sensível a câmbio e commodities, historicamente usado em contratos de aluguel.
- *TR (Taxa Referencial):* Taxa calculada pelo Banco Central utilizada em regras específicas, como a remuneração da poupança em certos cenários e alguns financiamentos imobiliários.

== Política Monetária e Cenário Macro Básico

A *política monetária* reúne as ações do Banco Central para controlar a liquidez e as condições de crédito, buscando manter a inflação dentro da meta.
- *Alta da Selic (aperto monetário):* Encarece o crédito e estimula a poupança, esfriando o consumo e contendo pressões inflacionárias, embora tenda a desacelerar o *PIB* no curto prazo.
- *Queda da Selic (afrouxamento monetário):* Barateia o crédito e estimula investimentos e consumo, apoiando o crescimento econômico quando a inflação está sob controle.
- *Câmbio e curva de juros:* Diferenciais de juros entre Brasil e exterior influenciam fluxos de capital e a cotação do dólar, que por sua vez impacta os preços internos. Já a *curva de juros* mostra as taxas negociadas para diferentes prazos (curtos e longos), refletindo as expectativas do mercado sobre juros futuros, inflação e risco fiscal.

== Tripé dos Investimentos: Risco, Retorno e Liquidez

Todo investimento envolve avaliar três dimensões:
1. *Risco:* Incerteza quanto ao resultado esperado. Divide-se em *risco de mercado* (oscilação de preços por juros, câmbio ou bolsa), *risco de crédito* (inadimplência do emissor), *risco de liquidez* (dificuldade de vender rápido sem desconto elevado) e *risco operacional/legal* (falhas de processo, fraude ou mudanças regulatórias).
2. *Retorno:* Pode ser *absoluto* (ganho percentual isolado, ex.: 11% no ano) ou *relativo* (comparado a um benchmark, ex.: 105% do CDI).
3. *Liquidez:* Velocidade de conversão em dinheiro disponível. Prazos como *D+0* (mesmo dia útil) e *D+1* (dia útil seguinte) indicam a liquidação financeira; *carência* é o período mínimo sem resgate; *vencimento* é a data final do título. O *mercado primário* ocorre quando o emissor capta recursos diretamente; o *mercado secundário* ocorre quando investidores negociam entre si papéis já emitidos, garantindo liquidez.
4. *Diversificação:* Distribuir recursos entre ativos com comportamentos distintos reduz o risco específico de um único evento sem sacrificar todo o retorno esperado.



#let grafico-curva() = {
  let W = 12cm
  let H = 5.8cm
  let ox = 1.2cm
  let pts = (("jan/27", 0.1, 13.70, "13,70%"), ("jan/28", 1.1, 13.70, "13,70%"), ("jan/29", 2.1, 13.71, "13,71%"), ("jan/31", 4.1, 13.93, "13,93%"))
  let ticks = ((12.5, "12,5%"), (13.0, "13,0%"), (13.5, "13,5%"), (14.0, "14,0%"), (14.5, "14,5%"))
  let ymin = 12.5
  let ymax = 14.5
  let tmax = 4.6
  let px(t) = W * (t / tmax)
  let py(v) = H - H * ((v - ymin) / (ymax - ymin))
  let cor = rgb("#2B6CB0")
  align(center, box(width: W + ox + 0.3cm, height: H + 1.3cm, {
    for tk in ticks {
      place(top + left, dx: ox, dy: py(tk.at(0)), line(length: W, stroke: 0.4pt + luma(215)))
      place(top + left, dx: 0pt, dy: py(tk.at(0)) - 0.17cm,
        box(width: ox - 0.2cm, align(right, text(size: 8pt, fill: luma(90), tk.at(1)))))
    }
    place(top + left, dx: ox, dy: 0pt, line(start: (0pt, 0pt), end: (0pt, H), stroke: 0.8pt + luma(80)))
    place(top + left, dx: ox, dy: H, line(length: W, stroke: 0.8pt + luma(80)))
    for i in range(pts.len() - 1) {
      place(top + left, dx: ox, dy: 0pt,
        line(start: (px(pts.at(i).at(1)), py(pts.at(i).at(2))), end: (px(pts.at(i + 1).at(1)), py(pts.at(i + 1).at(2))), stroke: 1.8pt + cor))
    }
    for p in pts {
      place(top + left, dx: ox + px(p.at(1)) - 0.08cm, dy: py(p.at(2)) - 0.08cm,
        circle(radius: 0.08cm, fill: cor, stroke: none))
      place(top + left, dx: ox + calc.max(px(p.at(1)) - 0.7cm, 0.15cm), dy: py(p.at(2)) - 0.62cm,
        box(width: 1.4cm, align(center, text(size: 8pt, weight: "bold", fill: cor, p.at(3)))))
      place(top + left, dx: ox + px(p.at(1)) - 0.5cm, dy: H + 0.12cm,
        box(width: 1cm, align(center, text(size: 8pt, fill: luma(90), p.at(0)))))
    }
    place(top + left, dx: ox, dy: H + 0.6cm,
      box(width: W, align(center, text(size: 8.5pt, fill: luma(70))[Vencimento do contrato de DI futuro (taxa em % ao ano; contratos DI1F27, F28, F29 e F31)])))
  }))
}

== Gráfico: A Curva de Juros

A *curva de juros* (ou *estrutura a termo das taxas de juros*) liga as taxas de juros negociadas para diferentes prazos de vencimento. No Brasil, é construída principalmente a partir dos contratos futuros de *DI* (que negociam a taxa do CDI até o vencimento) e dos títulos públicos. Ela resume as expectativas do mercado sobre a Selic, a inflação e o risco fiscal ao longo do tempo.

#figure(
  grafico-curva(),
  caption: [Curva do DI futuro em *27/11/2026*, com os vértices disponíveis (valores *aproximados*, a partir de cotações intradiárias divulgadas pelo InfoMoney). Para os preços de ajuste oficiais, consulte a B3.],
  supplement: [Figura],
)

#exemplo(title: "Como Ler Esta Curva")[
  Na data do gráfico, as taxas ficam em torno de *13,7% ao ano* do vencimento de janeiro/2027 ao de janeiro/2029 e sobem para cerca de *13,9%* em janeiro/2031. Isso é uma curva *quase plana*, levemente ascendente nos prazos mais longos: o mercado precifica juros altos por um período prolongado, com um pequeno prêmio para prazos maiores. Note também como a curva é sensível a notícias, sobretudo fiscais: a taxa do contrato de janeiro/2028, por exemplo, estava perto de 14,65% em 23/11, perto de 14,27% em 25/11 e perto de 13,70% em 27/11 (valores aproximados). Em poucos dias, os vértices de 2028 e 2031 recuaram mais de 0,5 ponto percentual.
]

=== Formatos típicos da curva

#tabela(
  columns: (auto, 1.2fr, 1.6fr),
  header: ([Formato], [Como é], [O que costuma sinalizar]),
  [Normal (ascendente)], [Taxas de longo prazo maiores que as de curto prazo], [Economia em condições normais: investidores exigem mais retorno para prender o dinheiro por mais tempo],
  [Invertida], [Taxas de curto prazo maiores que as de longo prazo], [Juros altos hoje, com expectativa de queda no futuro (por exemplo, após um ciclo de aperto monetário)],
  [Plana], [Taxas parecidas em todos os prazos], [Transição entre cenários; incerteza sobre os próximos movimentos da política monetária],
)

== Aprofundando: Inflação, Aportes Mensais e Regra dos 72

=== Inflação e poder de compra

A inflação é o aumento generalizado e contínuo dos preços. Ela corrói o poder de compra: com inflação de *5% ao ano*, os mesmos R\$ 1.000 compram menos a cada ano. Após 10 anos, o poder de compra desse valor equivale a $1.000 / ("1,05")^(10) approx "R$" "613,91"$ em reais de hoje. Por isso o investidor deve sempre olhar a rentabilidade *real* (acima da inflação), e não apenas a nominal.

=== Série de aportes mensais

Poucas pessoas investem um único valor; a maioria investe todo mês. O valor futuro de uma série de aportes iguais (PMT), feitos ao fim de cada período a uma taxa $i$ por $n$ períodos, é:
$ "VF" = "PMT" times ((1 + i)^n - 1) / i $

#exemplo(title: "Exemplo Prático — Aportes Mensais")[
  Aportando *R\$ 500 por mês* durante *10 anos (120 meses)* a *0,8% ao mês*:
  $ "VF" = 500 times (("1,008")^(120) - 1) / "0,008" approx "R$" "100.108,73" $
  Você aportou R\$ 60.000 do próprio bolso; os *juros compostos* geraram os outros *R\$ 40.108,73*. Quanto maior o prazo, maior a parcela do resultado que vem dos juros e não dos aportes.
]

=== Regra dos 72

Uma aproximação rápida para saber em quanto tempo um capital *dobra* a juros compostos: divida 72 pela taxa percentual por período. A 12% ao ano, o capital dobra em cerca de $72 / 12 = 6$ anos (o cálculo exato dá 6,12 anos). A regra funciona bem para taxas entre 4% e 20%.


=== Gráfico: juros simples × juros compostos

O gráfico compara R\$ 10.000 aplicados a *10% ao ano* nos dois regimes. No início as curvas são parecidas, mas os juros compostos crescem de forma *exponencial* e se afastam cada vez mais da reta dos juros simples.

#figure(
  graf-linhas(
    series: (
      ([Juros compostos (10% a.a.)], rgb("#2B6CB0"), range(0, 31).map(n => (n, 10 * calc.pow(1.1, n)))),
      ([Juros simples (10% a.a.)], rgb("#718096"), range(0, 31).map(n => (n, 10 + n))),
    ),
    xmin: 0, xmax: 30, ymin: 0, ymax: 180,
    xticks: range(0, 31, step: 5).map(n => (n, str(n))),
    yticks: range(0, 181, step: 30).map(v => (v, str(v))),
    xlabel: [Tempo (anos)],
    ylabel: [Valor acumulado (R\$ mil)],
  ),
  caption: [Em 30 anos, R\$ 10.000 viram *R\$ 40 mil* nos juros simples e *R\$ 174,5 mil* nos juros compostos.],
  supplement: [Figura],
)

=== Tabela de equivalência de taxas

#tabela(
  columns: (1fr, 1fr),
  header: ([Taxa mensal], [Taxa anual equivalente]),
  [0,5% a.m.], [6,17% a.a.],
  [0,8% a.m.], [10,03% a.a.],
  [1,0% a.m.], [12,68% a.a.],
  [1,5% a.m.], [19,56% a.a.],
)

#exemplo(title: "Exemplo Prático — Taxa Real com Valores Mais Realistas")[
  Um título rende *14,75% ao ano* e a inflação do período foi de *4,5%*:
  $ 1 + r_"real" = "1,1475" / "1,045" approx "1,0981" arrow.r.double r_"real" approx "9,81"\% "ao ano" $
  Note que a subtração simples ($"14,75"\% - "4,5"\% = "10,25"\%$) *superestima* o ganho real.
]

=== Quadro-resumo dos indexadores

#tabela(
  columns: (auto, 1.4fr, auto, 1.4fr),
  header: ([Indexador], [O que mede], [Quem calcula], [Uso típico]),
  [Selic], [Taxa básica de juros da economia], [BCB / Copom], [Tesouro Selic, política monetária],
  [CDI], [Juros dos empréstimos interbancários de 1 dia], [B3], [CDBs, LCIs, fundos de renda fixa],
  [IPCA], [Inflação ao consumidor], [IBGE], [Tesouro IPCA+, debêntures, meta de inflação],
  [IGP-M], [Inflação com peso em preços no atacado], [FGV], [Contratos de aluguel, alguns contratos de longo prazo],
  [TR], [Taxa referencial, hoje próxima de zero], [BCB], [FGTS, poupança, financiamento imobiliário],
)

#armadilhas[
  1. Somar ou subtrair taxas compostas de forma linear (ex.: achar que 1% ao mês equivale a 12% ao ano).
  2. Avaliar rentabilidade prometida ignorando risco de crédito e trava de liquidez.
  3. Achar que títulos de renda fixa nunca oscilam de preço antes do vencimento.
  4. Confundir CDI (taxa de juros) com IPCA (índice de inflação).
]

#checklist[
  - O mercado financeiro conecta agentes superavitários e deficitários via intermediação direta ou indireta.
  - Juros compostos governam o valor do dinheiro no tempo ($"VF" = "VP"(1+i)^n$).
  - Taxa real mede o ganho acima da inflação; equivalência de taxas usa expoentes.
  - Selic, CDI e IPCA são os principais referenciais brasileiros; risco, retorno, liquidez e diversificação formam a base de análise.
]

// =========================================================================
// CAPÍTULO 2
// =========================================================================
= Estrutura do Sistema Financeiro Nacional (SFN)

== Introdução ao Tema e Visão Geral

Para que o mercado financeiro funcione com segurança e previsibilidade, o Brasil organiza suas instituições em três grandes níveis dentro do *Sistema Financeiro Nacional (SFN)*:
1. *Órgãos normativos:* Estabelecem as diretrizes gerais e normas macro do sistema.
2. *Entidades supervisoras:* Fiscalizam o cumprimento das normas e monitoram a saúde das instituições.
3. *Operadores e infraestrutura de mercado:* Executam operações com o público e mantêm os ambientes de negociação, registro, liquidação e autorregulação.

== Órgãos Normativos

- *CMN (Conselho Monetário Nacional):* Órgão normativo máximo do SFN. Disciplina o crédito, estabelece diretrizes gerais da política monetária e cambial e regula o funcionamento das instituições financeiras.
- *CNSP (Conselho Nacional de Seguros Privados):* Fixa as diretrizes e normas da política de seguros privados, capitalização e previdência complementar aberta (como PGBL e VGBL).
- *CNPC (Conselho Nacional de Previdência Complementar):* Define normas e diretrizes para o regime de previdência complementar fechada (fundos de pensão).

== Entidades Supervisoras

- *BCB (Banco Central do Brasil):* Autoridade monetária que executa a política monetária, gere as reservas internacionais, supervisiona o câmbio e fiscaliza bancos comerciais, múltiplos, de investimento, cooperativas de crédito e instituições de pagamento.
- *CVM (Comissão de Valores Mobiliários):* Disciplina, fiscaliza e desenvolve o mercado de valores mobiliários (ações, debêntures, fundos de investimento, FIIs, ETFs e ofertas públicas), exigindo transparência e combatendo práticas abusivas.
- *SUSEP (Superintendência de Seguros Privados):* Fiscaliza seguradoras, entidades abertas de previdência complementar, sociedades de capitalização e resseguradores.
- *PREVIC (Superintendência Nacional de Previdência Complementar):* Fiscaliza as entidades fechadas de previdência complementar (fundos de pensão).

== Operadores e Infraestrutura de Mercado

=== Instituições Bancárias e Cooperativas
- *Banco comercial:* Capta depósitos à vista e a prazo e concede crédito de curto e médio prazo.
- *Banco múltiplo:* Opera com duas ou mais carteiras (comercial, investimento, imobiliária, crédito/financiamento, arrendamento) sob a mesma instituição.
- *Banco de investimento:* Especializado em operações de mercado de capitais, estruturação de emissões, M&A e gestão de recursos de terceiros, sem captar depósitos à vista tradicionais.
- *Cooperativas de crédito:* Instituições associativas em que os cooperados são simultaneamente donos e usuários dos serviços financeiros.

=== CTVM, DTVM, B3 e ANBIMA
- *CTVM e DTVM:* Sociedades corretoras e distribuidoras de títulos e valores mobiliários que intermedeiam ordens de compra e venda na bolsa, distribuem títulos e participam de ofertas públicas.
- *B3 (Brasil, Bolsa, Balcão):* Principal infraestrutura do mercado brasileiro, reunindo bolsa, balcão organizado, registro, compensação, liquidação e depositária central.
- *ANBIMA:* Associação de *autorregulação* e representação do mercado financeiro e de capitais, criadora de códigos de boas práticas e certificações profissionais (CPA-10, CPA-20, CEA, CGA etc.).



#let caixa-sfn(cor, titulo, sub: none) = block(
  width: 100%, fill: cor, inset: 7pt, radius: 3pt,
  align(center, text(fill: white)[
    #text(weight: "bold", size: 10.5pt)[#titulo]
    #if sub != none [ \ #text(size: 8pt)[#sub]]
  ])
)
#let rotulo-sfn(txt) = text(size: 8.5pt, weight: "bold", tracking: 1pt, fill: rgb("#4A5568"), txt)
#let seta-sfn = align(center, text(size: 14pt, fill: rgb("#718096"), sym.arrow.b))

== Organograma do Sistema Financeiro Nacional

O esquema abaixo resume a hierarquia do SFN: os órgãos normativos definem as regras, as entidades supervisoras fiscalizam seu cumprimento e os operadores atuam no dia a dia do mercado.

#figure(
  block(width: 100%, inset: 6pt, stroke: 0.5pt + luma(200), radius: 4pt, {
    set text(size: 9.5pt, hyphenate: false)
    set par(justify: false)
    grid(
      columns: (1fr, 1fr, 1fr, 1fr),
      column-gutter: 6pt,
      row-gutter: 4pt,
      grid.cell(colspan: 4, align(center, rotulo-sfn[ÓRGÃOS NORMATIVOS])),
      grid.cell(colspan: 2, caixa-sfn(rgb("#1B365D"), [CMN], sub: [Conselho Monetário Nacional])),
      caixa-sfn(rgb("#1B365D"), [CNSP], sub: [Seguros privados]),
      caixa-sfn(rgb("#1B365D"), [CNPC], sub: [Previdência fechada]),
      grid.cell(colspan: 2, seta-sfn), seta-sfn, seta-sfn,
      grid.cell(colspan: 4, align(center, rotulo-sfn[ENTIDADES SUPERVISORAS])),
      caixa-sfn(rgb("#2B6CB0"), [BCB], sub: [Banco Central]),
      caixa-sfn(rgb("#2B6CB0"), [CVM], sub: [Valores mobiliários]),
      caixa-sfn(rgb("#2B6CB0"), [SUSEP], sub: [Seguros e previdência aberta]),
      caixa-sfn(rgb("#2B6CB0"), [PREVIC], sub: [Fundos de pensão]),
      seta-sfn, seta-sfn, seta-sfn, seta-sfn,
      grid.cell(colspan: 4, align(center, rotulo-sfn[OPERADORES])),
      caixa-sfn(rgb("#2F855A"), [Bancos], sub: [Comerciais, múltiplos, de investimento, cooperativas e instituições de pagamento]),
      caixa-sfn(rgb("#2F855A"), [Mercado de capitais], sub: [Corretoras (CTVM/DTVM), companhias abertas, fundos]),
      caixa-sfn(rgb("#2F855A"), [Seguradoras], sub: [Capitalização e previdência aberta]),
      caixa-sfn(rgb("#2F855A"), [Fundos de pensão], sub: [Entidades fechadas de previdência]),
      grid.cell(colspan: 4, block(width: 100%, fill: rgb("#EDF2F7"), stroke: (dash: "dashed", paint: luma(150)), inset: 7pt, radius: 3pt,
        align(center, text(size: 9pt)[*Infraestrutura e autorregulação:* B3 (negociação, registro, compensação e liquidação) e ANBIMA (códigos de conduta e certificações)]))),
    )
  }),
  caption: [Estrutura simplificada do SFN: quem normatiza, quem supervisiona e quem opera.],
  supplement: [Figura],
)

Note que o *CMN* normatiza tanto o setor bancário (supervisionado pelo BCB) quanto o mercado de capitais (supervisionado pela CVM), enquanto *CNSP* e *CNPC* têm cada um o seu supervisor próprio.
== Aprofundando: Quem Faz o Quê no SFN

#tabela(
  columns: (auto, auto, 1.5fr, 1.5fr),
  header: ([Entidade], [Natureza], [Atua sobre], [Exemplo de atuação]),
  [CMN], [Normativo], [Moeda, crédito, instituições financeiras], [Define a meta de inflação e regras de capital dos bancos],
  [BCB], [Supervisor / executor], [Bancos, câmbio, meio circulante, Selic], [Conduz a política monetária e fiscaliza bancos],
  [CVM], [Supervisor], [Valores mobiliários], [Exige divulgação de informações e pune manipulação de mercado],
  [SUSEP], [Supervisor], [Seguros, capitalização, previdência aberta], [Autoriza e fiscaliza seguradoras],
  [PREVIC], [Supervisor], [Fundos de pensão], [Fiscaliza as entidades fechadas de previdência],
  [B3], [Infraestrutura], [Negociação, registro, liquidação], [Casa ordens de compra e venda e liquida as operações],
  [ANBIMA], [Autorregulação], [Associadas do mercado], [Publica códigos de conduta e classifica fundos],
)

=== Os quatro mercados do SFN

- *Mercado monetário:* Operações de curtíssimo prazo que ajustam a liquidez do sistema; é onde o BCB atua para levar a Selic à meta.
- *Mercado de crédito:* Empréstimos e financiamentos de bancos e outras instituições a pessoas e empresas.
- *Mercado cambial:* Compra e venda de moedas estrangeiras.
- *Mercado de capitais:* Emissão e negociação de valores mobiliários (ações, debêntures, cotas de fundos), canal de financiamento de longo prazo das empresas.

=== Copom e meta de inflação

O *Copom (Comitê de Política Monetária)* do Banco Central se reúne *8 vezes por ano* para definir a Selic meta. A *meta de inflação* é fixada pelo CMN; o Banco Central usa a Selic como principal instrumento para trazer o IPCA para essa meta (atualmente 3,0% com intervalo de tolerância de 1,5 ponto percentual para cima ou para baixo). Se a inflação sobe, o Copom tende a elevar a Selic; se está sob controle e a economia desacelera, pode reduzi-la.

=== Perfil do investidor e proteção ao cliente

Antes de recomendar produtos, instituições devem verificar o *perfil do investidor* (processo conhecido como *suitability*): objetivos, prazo, tolerância a risco e conhecimento. Os perfis mais comuns são conservador, moderado e arrojado. Produtos mais complexos ou arriscados costumam ser restritos a investidores *qualificados* ou *profissionais*, conforme regras da CVM.

#exemplo(title: "Exemplo Prático — O Caminho de uma Ordem de Compra de Ação")[
  1. O investidor envia a ordem pelo aplicativo da *corretora (CTVM)*.
  2. A corretora encaminha a ordem ao sistema de negociação da *B3*, que a casa com uma ordem de venda.
  3. A *câmara de compensação* da B3 calcula as obrigações de cada parte.
  4. Em *D+2*, ocorre a liquidação: o dinheiro sai da conta do comprador e as ações são transferidas para a sua custódia na depositária central.
  Em todo o processo, a *CVM* supervisiona o mercado e a *ANBIMA* cuida da autorregulação de parte dos participantes.
]

#armadilhas[
  1. Confundir órgão normativo (CMN, CNSP, CNPC) com supervisor (BCB, CVM, SUSEP, PREVIC).
  2. Achar que a CVM fiscaliza bancos comerciais ou que o BCB fiscaliza ações na bolsa.
  3. Tratar a ANBIMA como autarquia estatal; ela é uma entidade privada de autorregulação.
]

#checklist[
  - CMN $arrow.r$ BCB (moeda, crédito, bancos); CNSP $arrow.r$ SUSEP (seguros/previdência aberta); CNPC $arrow.r$ PREVIC (fundos de pensão).
  - CVM supervisiona o mercado de valores mobiliários; B3 provê infraestrutura de negociação e liquidação; ANBIMA atua na autorregulação.
]

// =========================================================================
// CAPÍTULO 3
// =========================================================================
= Renda Fixa

#block(inset: 8pt, fill: rgb("#EDF2F7"), radius: 3pt, width: 100%)[
  *Capítulo completo (piloto).* Segue o molde: contexto e conceitos; mecânica detalhada; matemática; exemplos graduados; casos reais; comparativos; erros comuns e casos-limite; exercícios com gabarito; resumo e leituras. As leis e normas citadas vêm do meu conhecimento e *não foram conferidas em fontes oficiais nesta sessão*; confirme a redação e as alterações vigentes antes de usá-las em decisões ou provas.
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

*Isenções para pessoa física:* LCI, LCA, CRI, CRA, debêntures incentivadas, poupança e outros instrumentos específicos. *Mudança em 2027:* pela *Lei 15.588/2026* (arts. 36, 38 e 40), os rendimentos de pessoas físicas em LCI, LCA, CRI, CRA e LIG passam a sofrer retenção de *5%* na fonte. A regra não alcança títulos *emitidos e integralizados até 31/12/2026*, que seguem isentos mesmo se vendidos depois no mercado secundário, e a lei não menciona as debêntures incentivadas. O texto não diz se, para a pessoa física, a retenção é definitiva; as contas deste livro supõem que seja. Neste livro, "LCI isenta" ou "LCA isenta" quer dizer título emitido até 2026. (Lei lida na página do Planalto em dezembro de 2026.) Para *pessoa jurídica*, as regras são diferentes (por exemplo, não há isenção nesses papéis).

*Custos de custódia:* no Tesouro Direto há *taxa de custódia da B3* (0,20% ao ano sobre o valor, com regras de isenção que mudam) e eventuais taxas da corretora; confira as vigentes.

=== O FGC em detalhe

O *Fundo Garantidor de Créditos* é uma entidade privada, sem fins lucrativos, mantida pelas instituições financeiras associadas. Ele garante, até um limite, o pagamento ao investidor se a instituição for *liquidada ou sofrer intervenção*.
- *Produtos cobertos (em geral):* depósitos à vista, poupança, depósitos a prazo (CDB, RDB), letras de câmbio, LCI e LCA e outros produtos previstos no estatuto.
- *Produtos não cobertos:* títulos públicos (têm outro risco), debêntures, CRI, CRA, LF, fundos de investimento, previdência e COE.
- *Limite:* até *R\$ 250 mil por CPF ou CNPJ e por conglomerado financeiro*, e um *teto global de R\$ 1 milhão* por pessoa a cada 4 anos, somando todas as instituições.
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

- *Dividendos:* Pelo estatuto e pela Lei das S.A., há *dividendo mínimo obrigatório* (em geral 25% do lucro líquido ajustado, se o estatuto não dispuser de outra forma).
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
- *Dividendos e novas regras:* a tributação de dividendos pode mudar por lei; veja o capítulo de tributação.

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
= Crédito, Câmbio e Derivativos (Visão Introdutória)

== Introdução ao Tema e Visão Geral

Além dos títulos e ações tradicionais, três engrenagens sustentam o cotidiano financeiro das empresas e instituições: as *operações de crédito*, o *mercado de câmbio* e os *derivativos*.

== Operações de Crédito

No crédito bancário e corporativo, o *spread bancário* representa a diferença entre a taxa que o banco paga para captar recursos dos poupadores e a taxa que cobra ao emprestar aos tomadores. Esse spread remunera custos operacionais, impostos, risco de inadimplência e margem da instituição.

Para reduzir o risco de crédito e baratear a taxa, exigem-se garantias:
- *Garantias reais:* Bens ou direitos vinculados diretamente à operação — como imóveis (hipoteca ou alienação fiduciária), veículos, máquinas, estoques, recebíveis (duplicatas/cartões) ou aplicações financeiras. Se houver calote, o bem garante a recuperação.
- *Garantias fidejussórias (pessoais):* Compromisso assumido por terceiros (sócios, controladores ou outras empresas) de honrar a dívida caso o devedor principal falhe — os exemplos clássicos são o *aval* (em títulos de crédito) e a *fiança* (em contratos).

== Mercado de Câmbio

O mercado de câmbio envolve a troca entre moedas (como Real e Dólar).
- *Câmbio spot (à vista):* Liquidação imediata (usualmente em até 2 dias úteis).
- *Dólar comercial vs. dólar turismo:* O *comercial* é utilizado em operações de comércio exterior, fluxos financeiros e empresas; o *turismo* incorpora custos adicionais de logística, papel-moeda e varejo para viagens e gastos pessoais.
- *Formação da taxa e impacto nas empresas:* A taxa de câmbio responde à *balança comercial* (exportações menos importações) e ao *fluxo financeiro* (entrada e saída de investimentos). Quando o dólar sobe (desvalorização do real), empresas *exportadoras* tendem a ganhar competitividade e receita em reais, enquanto *importadoras* e empresas com *dívidas em dólar* (sem proteção) enfrentam aumento de custos e passivos.

== Introdução aos Derivativos

*Derivativos* são contratos financeiros cujo valor *deriva* de outro ativo ou variável de referência (dólar, taxa de juros, índice de ações, commodities como soja ou petróleo). Possuem três usos centrais:
1. *Hedge (proteção):* Travar preços ou taxas para eliminar o risco de oscilações adversas no negócio.
2. *Especulação:* Assumir risco direcional buscando lucro com a variação esperada do ativo.
3. *Arbitragem:* Explorar distorções momentâneas de preço entre mercados distintos sem risco direcional líquido.

=== Os Quatro Contratos Principais

- *Mercado a Termo:* Compromisso de comprar ou vender determinado ativo em uma data futura por um preço fixado hoje, com liquidação concentrada no vencimento.
- *Mercado Futuro:* Semelhante ao termo, porém negociado em bolsa com contratos padronizados e *ajuste diário* — ganhos e perdas são apurados e liquidados financeiramente todos os dias.
- *Opções:* Dão ao comprador (*titular*) o *direito* (mas não a obrigação) de comprar (*Call*) ou vender (*Put*) um ativo a um preço pré-acordado (*strike*) até ou em uma data futura, mediante pagamento de um *prêmio*. Quem vende a opção (*lançador*) recebe o prêmio e assume a obrigação caso o titular exerça o direito.
- *Swaps:* Contratos de *troca de fluxos financeiros ou indexadores* entre duas partes em uma data futura sobre um valor de referência (nocional).

#exemplo(title: "Exemplo Prático — Hedge com Swap Cambial")[
  Uma empresa brasileira possui uma dívida de *US\$ 10 milhões* atrelada ao dólar, mas toda a sua receita é em reais. Temendo uma disparada do dólar, ela contrata um *swap* com um banco: passa a pagar uma taxa atrelada ao *CDI* (moeda local) e recebe a variação do *dólar*. Assim, se o dólar subir, o ganho no swap compensa o aumento da dívida original, protegendo o caixa da empresa.
]


== Aprofundando: Opções, Câmbio e Hedge na Prática

=== Resultado de uma opção na data de vencimento

#exemplo(title: "Exemplo Prático — Compra de uma Call")[
  Você compra uma *Call* com *strike de R\$ 30,00* pagando *prêmio de R\$ 2,00* por ação. No vencimento:
  - Ação a *R\$ 36,00*: exerce o direito, ganha $36 - 30 = 6$ e subtrai o prêmio: *lucro de R\$ 4,00*.
  - Ação a *R\$ 32,00*: ganho de R\$ 2,00 igual ao prêmio: *resultado zero* (ponto de equilíbrio).
  - Ação a *R\$ 28,00*: não exerce; *perde apenas o prêmio de R\$ 2,00* (perda máxima do titular).
  O lançador (vendedor) da Call tem o resultado oposto: ganha no máximo o prêmio e pode perder muito se a ação disparar.
]

#exemplo(title: "Exemplo Prático — Compra de uma Put")[
  Você compra uma *Put* com *strike de R\$ 30,00* e *prêmio de R\$ 1,50*. Se a ação cair para *R\$ 25,00*, você vende a R\$ 30,00 e lucra $30 - 25 - "1,50" = "R$" "3,50"$. Se a ação ficar acima de R\$ 30,00, você perde apenas os R\$ 1,50 do prêmio. A Put funciona como um *seguro* para quem já possui a ação.
]


=== Gráfico: resultado de uma Call e de uma Put

O gráfico mostra o resultado *por ação, no vencimento*, de quem comprou uma Call (strike R\$ 30, prêmio R\$ 2,00) e de quem comprou uma Put (strike R\$ 30, prêmio R\$ 1,50). Em ambas, a perda máxima é o prêmio pago; o ganho potencial da Call é ilimitado.

#figure(
  graf-linhas(
    series: (
      ([Call comprada (prêmio R\$ 2,00)], rgb("#2B6CB0"), ((20, -2), (30, -2), (40, 8))),
      ([Put comprada (prêmio R\$ 1,50)], rgb("#C53030"), ((20, 8.5), (30, -1.5), (40, -1.5))),
    ),
    xmin: 20, xmax: 40, ymin: -4, ymax: 10,
    xticks: range(20, 41, step: 5).map(v => (v, str(v))),
    yticks: ((-4, "−4"), (-2, "−2"), (0, "0"), (2, "2"), (4, "4"), (6, "6"), (8, "8"), (10, "10")),
    xlabel: [Preço da ação no vencimento (R\$)],
    ylabel: [Resultado por ação (R\$)],
  ),
  caption: [Resultado no vencimento. A Call só dá lucro acima de R\$ 32,00 (strike + prêmio); a Put só dá lucro abaixo de R\$ 28,50 (strike − prêmio).],
  supplement: [Figura],
)

=== Câmbio na prática: quem ganha e quem perde

#tabela(
  columns: (1.2fr, 1fr, 1fr),
  header: ([Perfil], [Dólar sobe], [Dólar cai]),
  [Exportador (receita em dólar, custos em reais)], [Ganha (mais reais por dólar recebido)], [Perde margem],
  [Importador (custos em dólar, receita em reais)], [Perde (insumos mais caros)], [Ganha],
  [Empresa com dívida em dólar sem hedge], [Dívida cresce em reais], [Dívida diminui em reais],
  [Viajante ao exterior], [Viagem mais cara], [Viagem mais barata],
)

#exemplo(title: "Exemplo Prático — Hedge de um Exportador")[
  Uma exportadora venderá *US\$ 1 milhão* daqui a 6 meses e o dólar hoje está a *R\$ 5,00*. Para travar o preço, ela vende dólar no *mercado futuro* a R\$ 5,05. Se o dólar cair para R\$ 4,70, ela perde na venda física, mas ganha no contrato futuro; se subir para R\$ 5,50, ocorre o oposto. O resultado fica em torno de *R\$ 5,05 por dólar*, e a empresa troca a incerteza do câmbio pela previsibilidade do caixa. Na prática, o hedge abre mão de ganhos extras para eliminar o risco de perdas.
]

=== Contratos futuros mais conhecidos no Brasil

- *Dólar futuro:* Negocia a cotação do dólar em data futura; usado por exportadores, importadores e investidores.
- *Futuro de DI:* Negocia a taxa de juros futura (CDI) e reflete as expectativas do mercado para a Selic; é a base da curva de juros brasileira.
- *Mini contratos:* Versões menores dos contratos de Ibovespa e dólar, acessíveis a pessoas físicas.

#armadilhas[
  1. Confundir garantia real (lastreada em bem/recebível específico) com garantia fidejussória (aval/fiança pessoal).
  2. Achar que derivativos servem apenas para especulação alavancada; na economia real, são instrumentos essenciais de proteção (*hedge*).
  3. Confundir opção de compra (*Call*) com obrigação de compra: o titular da opção tem o *direito*, nunca a obrigação.
]

#checklist[
  - Spread bancário é a diferença entre custo de captação e taxa do empréstimo; garantias reais e fidejussórias mitigam risco.
  - Câmbio afeta de modo oposto exportadores vs. importadores e endividados em moeda estrangeira.
  - Derivativos (termo, futuro, opções e swaps) permitem hedge, especulação e arbitragem.
]

// =========================================================================
// CAPÍTULO 6
// =========================================================================
= Leitura Básica de Empresas (Contabilidade Introdutória)

== Introdução ao Tema e Visão Geral

Para analisar qualquer empresa, crédito ou ação, precisamos ler três demonstrativos financeiros fundamentais que contam a história do negócio sob ângulos complementares: a *DRE*, o *Balanço Patrimonial* e a *DFC*.

== Regime de Competência vs. Regime de Caixa

- *Regime de competência:* Receitas e despesas são registradas no momento em que o *fato gerador* acontece (quando a venda é realizada ou o serviço prestado), independentemente de quando o dinheiro entra ou sai da conta bancária. É o princípio base da DRE.
- *Regime de caixa:* Registra exclusivamente o momento em que o *dinheiro efetivamente entra ou sai* do caixa da empresa. É a lógica da DFC.

== DRE — Demonstrativo do Resultado do Exercício

A DRE é um *filme* de um período (um trimestre ou um ano) mostrando como a receita se transforma em lucro ou prejuízo:

1. *Receita Bruta:* Total faturado com vendas de produtos ou serviços.
2. *(-) Deduções e Impostos sobre Vendas:* Devoluções, abatimentos, ICMS, PIS, COFINS, ISS.
3. *(=) Receita Líquida:* O faturamento efetivo que fica para a empresa.
4. *(-) Custos (CMV / CPV / CSP):* Custo da mercadoria vendida, produto vendido ou serviço prestado diretamente ligado à operação.
5. *(=) Lucro Bruto:* Quanto sobra após pagar os custos diretos de produção/entrega.
6. *(-) Despesas Operacionais:* Despesas com vendas, marketing, gerais e administrativas (SG&A).
7. *(=) EBITDA:* Lucro antes de juros, impostos, depreciação e amortização (aproxima a geração operacional bruta de caixa antes de efeitos não caixa como depreciação).
8. *(-) Depreciação e Amortização:* Desgaste contábil de ativos físicos e intangíveis.
9. *(=) EBIT (Lucro Operacional):* Resultado gerado pela operação principal da empresa antes do financiamento e impostos.
10. *(+/-) Resultado Financeiro:* Receitas financeiras (rendimentos de caixa) menos despesas financeiras (juros de dívidas).
11. *(=) LAIR (Lucro Antes do Imposto de Renda):* Base antes dos tributos sobre o lucro.
12. *(-) IR e CSLL:* Imposto de Renda e Contribuição Social sobre o Lucro Líquido.
13. *(=) Lucro Líquido:* Resultado final atribuível aos acionistas.

=== Margens Iniciais
$ "Margem Bruta" = "Lucro Bruto" / "Receita Líquida" #h(1.5em) "Margem EBITDA" = "EBITDA" / "Receita Líquida" #h(1.5em) "Margem Líquida" = "Lucro Líquido" / "Receita Líquida" $

#exemplo(title: "Exemplo Prático — Leitura de DRE Simplificada")[
  Uma empresa apresenta no ano: Receita Líquida de *R\$ 1.000 mil*, Custos (CMV) de *R\$ 600 mil*, Despesas Operacionais de *R\$ 200 mil*, Depreciação de *R\$ 50 mil*, Despesas Financeiras Líquidas de *R\$ 30 mil* e IR/CSLL de *R\$ 40 mil*:
  - *Lucro Bruto:* $1.000 - 600 = "R$" 400 "mil"$ (Margem Bruta = 40%).
  - *EBITDA:* $400 - 200 = "R$" 200 "mil"$ (Margem EBITDA = 20%).
  - *EBIT:* $200 - 50 = "R$" 150 "mil"$.
  - *LAIR:* $150 - 30 = "R$" 120 "mil"$.
  - *Lucro Líquido:* $120 - 40 = "R$" 80 "mil"$ (Margem Líquida = 8%).
]

== Balanço Patrimonial

O Balanço Patrimonial é uma *fotografia* da posição financeira da empresa em uma data específica, obedecendo à identidade contábil fundamental:
$ "Ativo" = "Passivo" + "Patrimônio Líquido" $

- *Ativo (bens e direitos):* Divide-se em *Circulante* (realizável em até 12 meses: caixa, aplicações de liquidez, contas a receber, estoques) e *Não Circulante* (longo prazo: imóveis, máquinas/imobilizado, marcas/intangível).
- *Passivo (obrigações com terceiros):* Divide-se em *Circulante* (vencimento em até 12 meses: fornecedores, salários, impostos, dívidas de curto prazo) e *Não Circulante* (empréstimos e financiamentos de longo prazo).
- *Patrimônio Líquido (PL):* Capital próprio dos sócios (capital social integralizado, reservas de capital/lucros e lucros acumulados).

=== Capital de Giro e Dívida Líquida

- *Capital de Giro Líquido Operacional (NCG):* Diferença entre ativos operacionais de curto prazo (contas a receber + estoques) e passivos operacionais de curto prazo (fornecedores + salários/impostos operacionais). Mostra quanto dinheiro fica "empatado" para financiar o ciclo diário do negócio.
- *Dívida Líquida:* Total de empréstimos e financiamentos (curto e longo prazo) menos o caixa e aplicações de liquidez imediata:
  $ "Dívida Líquida" = "Dívida Bruta" - "Caixa e Equivalentes" $
  Se o caixa superar a dívida bruta, a empresa possui *caixa líquido*.

== DFC — Demonstração do Fluxo de Caixa

A DFC reconcilia o lucro contábil com a variação efetiva do caixa em três blocos:
1. *Fluxo de Caixa Operacional (FCO):* Caixa gerado ou consumido pela atividade principal da empresa (recebimentos de clientes menos pagamentos a fornecedores, salários e impostos).
2. *Fluxo de Caixa de Investimentos (FCI):* Compra e venda de ativos de longo prazo, máquinas, equipamentos (*Capex*) e participações societárias.
3. *Fluxo de Caixa de Financiamentos (FCF):* Captação e amortização de empréstimos, pagamento de dividendos ou aportes de capital dos sócios.

#exemplo(title: "Exemplo Prático — Lucro na DRE sem Caixa na Conta")[
  Uma distribuidora vende *R\$ 500 mil* em mercadorias que custaram *R\$ 300 mil*, registrando *R\$ 200 mil de lucro* na DRE (regime de competência). Porém, vendeu tudo a prazo para receber em 90 dias e precisou pagar seus fornecedores à vista. Naquele mês, o lucro contábil foi positivo, mas o *fluxo de caixa operacional foi negativo em R\$ 300 mil* — ilustrando por que empresas lucrativas podem quebrar por falta de capital de giro.
]



== Gráfico: Da Receita ao Lucro Líquido

O gráfico em cascata (*waterfall*) mostra como cada custo e despesa "consome" a receita da DRE do exemplo anterior, até sobrar o lucro líquido.

#figure(
  graf-barras(
    barras: (
      ([Receita], 0, 1000, rgb("#2B6CB0"), [1.000]),
      ([CMV], 400, 1000, rgb("#C53030"), [−600]),
      ([L. Bruto], 0, 400, rgb("#2B6CB0"), [400]),
      ([Desp.], 200, 400, rgb("#C53030"), [−200]),
      ([EBITDA], 0, 200, rgb("#2B6CB0"), [200]),
      ([D&A], 150, 200, rgb("#C53030"), [−50]),
      ([EBIT], 0, 150, rgb("#2B6CB0"), [150]),
      ([Fin.], 120, 150, rgb("#C53030"), [−30]),
      ([LAIR], 0, 120, rgb("#2B6CB0"), [120]),
      ([IR/CSLL], 80, 120, rgb("#C53030"), [−40]),
      ([L. Líq.], 0, 80, rgb("#2F855A"), [80]),
    ),
    ymin: 0, ymax: 1100,
    yticks: range(0, 1101, step: 200).map(v => (v, str(v))),
    ylabel: [R\$ mil],
    lsize: 7pt,
  ),
  caption: [Cascata da DRE (R\$ mil): barras azuis são subtotais; barras vermelhas são deduções; a verde é o lucro líquido (margem de 8% sobre a receita).],
  supplement: [Figura],
)

== Aprofundando: Indicadores de Análise Financeira

Considere uma empresa com a DRE do exemplo anterior (Receita Líquida R\$ 1.000 mil, EBITDA R\$ 200 mil e Lucro Líquido R\$ 80 mil) e o balanço abaixo, em R\$ mil:

#tabela(
  columns: (1fr, auto, 1fr, auto),
  header: ([Ativo], [R\$ mil], [Passivo e PL], [R\$ mil]),
  [Caixa e aplicações], [100], [Passivo circulante (inclui R\$ 100 de dívida)], [250],
  [Contas a receber], [200], [Passivo não circulante (inclui R\$ 300 de dívida)], [350],
  [Estoques], [150], [Patrimônio líquido], [400],
  [Imobilizado], [550], [], [],
  [*Total*], [*1.000*], [*Total*], [*1.000*],
)

#tabela(
  columns: (auto, 1.6fr, auto, 1.3fr),
  header: ([Indicador], [Fórmula e cálculo], [Resultado], [Interpretação]),
  [Liquidez corrente], [Ativo circulante ÷ Passivo circulante = 450 ÷ 250], [1,8], [Para cada R\$ 1 de dívida de curto prazo há R\$ 1,80 de ativos de curto prazo],
  [Dívida líquida], [Dívida bruta − Caixa = 400 − 100], [R\$ 300 mil], [Dívida que sobra após usar o caixa],
  [Dívida líquida/EBITDA], [300 ÷ 200], [1,5x], [Anos de geração operacional para quitar a dívida líquida],
  [ROE], [Lucro líquido ÷ Patrimônio líquido = 80 ÷ 400], [20%], [Retorno sobre o capital dos sócios],
  [ROA], [Lucro líquido ÷ Ativo total = 80 ÷ 1.000], [8%], [Retorno sobre todo o capital investido],
)

#exemplo(title: "Como Interpretar")[
  Liquidez corrente acima de 1 indica folga de curto prazo; dívida líquida de 1,5x o EBITDA é, em geral, considerada confortável (varia por setor); ROE de 20% sugere boa rentabilidade para o acionista. Mas nenhum indicador deve ser lido isolado: compare com concorrentes e com a evolução da própria empresa ao longo de vários períodos.
]

#armadilhas[
  1. Confundir lucro líquido (regime de competência) com dinheiro disponível na conta bancária (regime de caixa).
  2. Ignorar o crescimento descontrolado de contas a receber e estoques (capital de giro consumindo caixa).
  3. Olhar apenas a dívida bruta sem descontar o caixa disponível (dívida líquida).
]

#checklist[
  - Competência registra pelo fato gerador; caixa registra pela entrada/saída efetiva de dinheiro.
  - DRE vai da Receita Bruta até o Lucro Líquido passando por Lucro Bruto, EBITDA e EBIT.
  - Balanço equilibra Ativo = Passivo + PL; DFC divide o caixa em Operacional, Investimentos e Financiamentos.
]

// =========================================================================
// CAPÍTULO 7
// =========================================================================

// =========================================================================
// CAPITULO: FUNDOS E PREVIDENCIA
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
= Matemática Financeira Aplicada

== Introdução ao Tema e Visão Geral

Esta parte aplica o valor do dinheiro no tempo a situações reais: financiamentos com parcelas, decisão de investir em um projeto e o custo verdadeiro do crédito ao consumidor.

== Financiamentos: Tabela Price e SAC

Ao financiar um bem, a dívida é paga em parcelas que combinam *juros* (sobre o saldo devedor) e *amortização* (redução da dívida). Os dois sistemas mais comuns são:

- *Tabela Price (parcelas fixas):* A parcela é constante. No início, grande parte da parcela é juros; a amortização cresce ao longo do tempo.
  $ "PMT" = "PV" times i / (1 - (1 + i)^(-n)) $
- *SAC (Sistema de Amortização Constante):* A amortização é a mesma em todas as parcelas, e os juros diminuem com o saldo; a parcela *começa maior e vai caindo*.

#exemplo(title: "Exemplo Prático — Price vs. SAC")[
  Financiamento de *R\$ 10.000* em *4 parcelas mensais* a *2% ao mês*. Na Price:
  $ "PMT" = 10.000 times "0,02" / (1 - ("1,02")^(-4)) approx "R$" "2.626,24" $

  #tabela(
    columns: (auto, auto, auto, auto, auto, auto),
    header: ([Mês], [Sistema], [Parcela], [Juros], [Amortização], [Saldo devedor]),
    [1], [Price], [2.626,24], [200,00], [2.426,24], [7.573,76],
    [2], [Price], [2.626,24], [151,48], [2.474,76], [5.099,00],
    [3], [Price], [2.626,24], [101,98], [2.524,26], [2.574,74],
    [4], [Price], [2.626,24], [51,49], [2.574,74], [0,00],
    [1], [SAC], [2.700,00], [200,00], [2.500,00], [7.500,00],
    [2], [SAC], [2.650,00], [150,00], [2.500,00], [5.000,00],
    [3], [SAC], [2.600,00], [100,00], [2.500,00], [2.500,00],
    [4], [SAC], [2.550,00], [50,00], [2.500,00], [0,00],
  )

  *Total pago:* Price = R\$ 10.504,95; SAC = R\$ 10.500,00. O SAC custa um pouco menos em juros porque amortiza mais rápido, mas exige uma parcela inicial maior. A Price tem parcela menor no início, o que pode caber melhor no orçamento.
]

== Análise de Investimentos: VPL, TIR e Payback

Para decidir se um projeto vale a pena, comparam-se os fluxos de caixa futuros com o investimento inicial, trazendo tudo a valor presente.

- *Valor Presente Líquido (VPL):* Soma dos fluxos descontados à taxa mínima de atratividade (custo de oportunidade), incluindo o investimento inicial (negativo). *VPL > 0* indica que o projeto cria valor.
- *Taxa Interna de Retorno (TIR):* A taxa que zera o VPL. Se a TIR for maior que a taxa mínima exigida, o projeto é atrativo.
- *Payback:* Tempo para recuperar o investimento inicial (pode ser simples ou descontado).

#exemplo(title: "Exemplo Prático — VPL e TIR")[
  Um projeto exige *R\$ 10.000* hoje e devolve *R\$ 4.000*, *R\$ 4.500* e *R\$ 5.000* ao fim dos anos 1, 2 e 3. A taxa mínima de atratividade é *10% ao ano*:
  $ "VPL" = -10.000 + 4.000 / ("1,10") + 4.500 / ("1,10")^2 + 5.000 / ("1,10")^3 approx "R$" "1.111,95" $
  Como o VPL é positivo, o projeto cria valor. A *TIR* é de cerca de *15,98% ao ano*, acima dos 10% exigidos. O *payback simples* é de aproximadamente 2,3 anos: em 2 anos recuperam-se R\$ 8.500, e os R\$ 1.500 restantes saem do terceiro fluxo de R\$ 5.000.
]

== O Custo Real do Crédito ao Consumidor

O custo do crédito deve ser comparado pelo *CET (Custo Efetivo Total)*, que inclui juros, tarifas, seguros e impostos como o IOF. E é essencial converter taxas mensais em anuais, pois elas parecem pequenas, mas explodem no período de um ano.

#figure(
  graf-barras(
    barras: (
      ([1% a.m.], 0, 12.68, rgb("#63B3ED"), [12,7%]),
      ([2% a.m.], 0, 26.82, rgb("#4299E1"), [26,8%]),
      ([5% a.m.], 0, 79.59, rgb("#2B6CB0"), [79,6%]),
      ([8% a.m.], 0, 151.82, rgb("#C05621"), [151,8%]),
      ([10% a.m.], 0, 213.84, rgb("#C53030"), [213,8%]),
    ),
    ymin: 0, ymax: 240,
    yticks: range(0, 241, step: 40).map(v => (v, str(v) + "%")),
    ylabel: [Taxa anual equivalente],
    lsize: 8.5pt,
  ),
  caption: [Taxa anual equivalente a diferentes taxas mensais de juros compostos. Taxas típicas de cheque especial e cartão rotativo ficam nas faixas mais altas.],
  supplement: [Figura],
)

#exemplo(title: "Exemplo Prático — Dívida de Cartão")[
  Uma dívida de *R\$ 3.000* no rotativo a *10% ao mês* vira *R\$ 3.300* em 1 mês e $3.000 times ("1,10")^(12) approx "R$" "9.415,29"$ em 12 meses, sem nenhum pagamento. Quitar essa dívida equivale a obter um retorno *garantido* de 213,84% ao ano, impossível de ser superado por qualquer investimento seguro. Por isso, *dívidas caras devem ser quitadas antes de investir*, mantendo apenas a reserva de emergência.
]

#armadilhas[
  1. Escolher o financiamento apenas pela *parcela inicial*, sem olhar o total pago e o CET.
  2. Confundir taxa nominal com efetiva e comparar taxas com periodicidades diferentes.
  3. Aceitar "parcelas que cabem no bolso" sem calcular quanto da parcela é juros.
  4. Usar só a TIR para decidir entre projetos: ela pode enganar quando os fluxos mudam de sinal mais de uma vez; o VPL é mais seguro para comparar.
]

#checklist[
  - Price: parcela fixa; SAC: amortização fixa e parcelas decrescentes. Compare o custo total e o CET.
  - VPL positivo (ou TIR acima da taxa mínima) indica que o projeto cria valor.
  - Converta taxas mensais em anuais com potência; dívida cara deve ser eliminada antes de investir.
]

// =========================================================================
// CAPITULO: MACROECONOMIA
// =========================================================================
= Macroeconomia e Política Econômica

== Introdução ao Tema e Visão Geral

Preços de juros, câmbio e ações se movem em resposta ao cenário macroeconômico. Entender os principais indicadores e como eles se relacionam permite interpretar notícias e antecipar *quais classes de ativos tendem a ser favorecidas ou prejudicadas* em cada cenário.

== PIB e Crescimento

O *PIB (Produto Interno Bruto)* mede o valor de todos os bens e serviços finais produzidos em um país em um período. Pela ótica da despesa:
$ "PIB" = C + I + G + (X - M) $
em que $C$ é o consumo das famílias, $I$ o investimento, $G$ os gastos do governo, $X$ as exportações e $M$ as importações. O *PIB real* desconta a inflação; o *PIB nominal* não. O *PIB per capita* divide o PIB pela população. Uma *recessão técnica* ocorre quando o PIB cai por dois trimestres consecutivos.

== Inflação

A inflação pode vir de *excesso de demanda* (economia aquecida), de *custos* (petróleo, câmbio, salários) ou ser *inercial* (preços reajustados pela inflação passada). Os principais indicadores são o *IPCA* (referência da meta), o *IPCA-15* (prévia), o *INPC* (famílias de menor renda) e os *núcleos de inflação*, que excluem itens muito voláteis. O *Boletim Focus*, do Banco Central, reúne semanalmente as projeções do mercado para inflação, Selic, PIB e câmbio.

== Política Fiscal e Dívida Pública

A *política fiscal* é a gestão das receitas e despesas do governo. Dois conceitos centrais:
- *Resultado primário:* Receitas menos despesas, *excluindo* os juros da dívida. Mostra se o governo gasta mais do que arrecada na atividade corrente.
- *Resultado nominal:* Inclui também os juros da dívida.

A *dívida pública* costuma ser medida em *% do PIB* (dívida bruta e dívida líquida). Quando investidores desconfiam da trajetória fiscal, exigem *juros mais altos* para financiar o governo (prêmio de risco), o que eleva a curva de juros, pressiona o câmbio e pode derrubar a bolsa.

== Política Monetária: o Canal de Transmissão

#figure(
  {
    let caixa(t) = block(fill: rgb("#EBF4FF"), stroke: 0.6pt + rgb("#2B6CB0"), inset: 6pt, radius: 3pt, width: 100%,
      align(center, text(size: 8.5pt, t)))
    let seta = align(center + horizon, text(size: 11pt, fill: rgb("#718096"), sym.arrow.r))
    set par(justify: false)
    grid(
      columns: (1fr, 0.35fr, 1fr, 0.35fr, 1fr, 0.35fr, 1fr, 0.35fr, 1fr),
      align: horizon,
      caixa[Copom *eleva* a Selic], seta,
      caixa[Juros de mercado e crédito *mais caros*], seta,
      caixa[Consumo e investimento *desaceleram*], seta,
      caixa[Pressão sobre preços *diminui*], seta,
      caixa[Inflação *converge* à meta],
    )
  },
  caption: [Canal de transmissão da política monetária (aperto). O efeito completo costuma levar de seis a dezoito meses.],
  supplement: [Figura],
)

Além da meta Selic, o Banco Central usa o *compulsório* (parte dos depósitos que os bancos devem manter no BC), operações de mercado aberto (compra e venda de títulos públicos) e a comunicação das atas e comunicados do Copom.

== Setor Externo e Câmbio

O *balanço de pagamentos* registra as transações do país com o exterior. Seus principais blocos são a *conta corrente* (balança comercial, serviços, rendas) e a *conta capital e financeira* (investimentos e empréstimos). O Brasil adota *câmbio flutuante*, com intervenções ocasionais do Banco Central; as *reservas internacionais* funcionam como colchão contra choques. Entre os fatores que movem o dólar estão: diferencial de juros, apetite global por risco, termos de troca (preço das commodities), fluxo de investimentos e percepção fiscal. O *risco-país* (medido por indicadores como o CDS e o EMBI) resume o prêmio exigido para investir no país, e o *rating soberano* é a nota atribuída por agências à dívida do governo.

== Ciclos Econômicos e Efeito nos Ativos

A economia alterna *expansão*, *pico*, *contração* e *vale*. Nenhum ativo é sempre melhor; cada cenário favorece alguns.

#tabela(
  columns: (1fr, 1.2fr, 1.4fr),
  header: ([Cenário], [Tende a favorecer], [Tende a prejudicar]),
  [Juros subindo], [Pós-fixados (CDI, Selic), bancos], [Prefixados longos e IPCA+ (queda de preço), ações de crescimento, FIIs],
  [Juros caindo], [Prefixados e IPCA+ longos, ações, FIIs], [Retorno dos pós-fixados cai],
  [Inflação em alta], [IPCA+, ativos reais], [Prefixados, pós-fixados com juros reais baixos],
  [Dólar em alta], [Exportadoras, ativos no exterior], [Importadoras, dívidas em dólar sem hedge],
  [Risco fiscal em alta], [Dólar, ativos no exterior, curtos], [Prefixados longos, bolsa local],
  [Recessão], [Renda fixa de qualidade, setores defensivos], [Setores cíclicos, crédito de pior qualidade],
)

#exemplo(title: "Exemplo Prático — Lendo uma Notícia")[
  Manchete: _"Mercado teme piora fiscal; dólar sobe e juros futuros disparam."_ Interpretação: a percepção de risco fiscal elevou o prêmio exigido, o que *pressiona o câmbio* (dólar sobe) e *sobe as taxas de juros futuros* (os preços dos prefixados e IPCA+ longos caem). Quem tem título prefixado marcado a mercado vê perda temporária; quem tem pós-fixado é pouco afetado.
]

#armadilhas[
  1. Achar que "juros altos são sempre ruins": eles beneficiam quem investe em renda fixa pós-fixada, embora prejudiquem crédito e ações.
  2. Prever o curto prazo do câmbio ou da bolsa com base em um único indicador.
  3. Confundir resultado primário com nominal, e dívida bruta com líquida.
  4. Tratar projeções do Focus como certezas; são expectativas, e mudam.
]

#checklist[
  - PIB = C + I + G + (X − M); inflação segue IPCA e núcleos; o Focus reúne expectativas.
  - Política fiscal afeta juros longos e câmbio via prêmio de risco; resultado primário exclui juros da dívida.
  - Selic mais alta encarece crédito, esfria a demanda e reduz inflação, com defasagem; cada cenário favorece certos ativos.
]

// =========================================================================
// CAPITULO: ANALISE FUNDAMENTALISTA
// =========================================================================
= Análise Fundamentalista e Valuation

== Introdução ao Tema e Visão Geral

A *análise fundamentalista* busca estimar o *valor intrínseco* de uma empresa a partir de seus resultados, risco e perspectivas, e compará-lo ao *preço* de mercado. A ideia central: preço é o que se paga, valor é o que se recebe. Comprar abaixo do valor, com *margem de segurança*, é o princípio da filosofia de investimento em valor (_value investing_).

== Análise Qualitativa

Antes dos números, entenda o negócio:
- *Modelo de negócio:* Como a empresa ganha dinheiro? Quem são os clientes e os concorrentes?
- *Vantagens competitivas (_moat_):* Marca, escala, custos baixos, tecnologia, regulação, efeito de rede.
- *Governança e gestão:* Histórico dos administradores, alinhamento com minoritários, segmento de listagem, qualidade da divulgação.
- *Setor e ciclo:* Setores cíclicos (construção, commodities) e defensivos (energia, saneamento) reagem de forma diferente à economia.
- *Riscos:* Regulatórios, tecnológicos, de concentração de clientes, de endividamento.

== Indicadores Financeiros

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Grupo], [Indicadores], [O que revelam]),
  [Rentabilidade], [Margens bruta, EBITDA e líquida; ROE; ROIC], [Eficiência em gerar lucro e retorno sobre o capital],
  [Endividamento], [Dívida líquida/EBITDA; dívida líquida/PL; cobertura de juros (EBIT/juros)], [Capacidade de pagar a dívida],
  [Liquidez], [Liquidez corrente; geração de caixa operacional], [Capacidade de cumprir obrigações de curto prazo],
  [Eficiência], [Giro do ativo; prazos médios de recebimento, estoque e pagamento], [Gestão do capital de giro],
  [Valuation], [P/L, P/VP, EV/EBITDA, EV/EBIT, P/FCL, dividend yield], [Se o preço está caro ou barato em relação aos fundamentos],
)

O *valor da firma (EV, _enterprise value_)* soma o valor de mercado das ações e a dívida líquida, e permite comparar empresas com estruturas de capital diferentes.

#exemplo(title: "Exemplo Prático — EV/EBITDA")[
  Uma empresa tem *valor de mercado de R\$ 1.200 mil*, *dívida líquida de R\$ 300 mil* e *EBITDA de R\$ 200 mil*:
  - *EV* $= 1.200 + 300 = "R$" 1.500 "mil"$.
  - *EV/EBITDA* $= 1.500 / 200 = "7,5"$ vezes.
  Isso significa que, pelo preço atual, o mercado paga 7,5 anos de EBITDA pela empresa inteira. Para saber se é caro ou barato, compare com concorrentes do setor e com a história da própria empresa.
]

== Modelos de Valor

=== Modelo de Gordon (dividendos descontados)

Para uma empresa que distribui dividendos que crescem a uma taxa constante $g$, o valor da ação é:
$ P = D_1 / (k - g) $
em que $D_1$ é o dividendo esperado no próximo ano e $k$ é a taxa de retorno exigida pelo acionista. Só vale se $k > g$.

#exemplo(title: "Exemplo Prático — Gordon")[
  Dividendo esperado de *R\$ 2,00*, retorno exigido de *14%* e crescimento de *4%* ao ano: $P = 2 / ("0,14" - "0,04") = "R$" "20,00"$.
]

=== Custo de capital: CAPM

O retorno exigido do acionista pode ser estimado pelo *CAPM*:
$ k = r_f + beta times (r_m - r_f) $
em que $r_f$ é a taxa livre de risco, $beta$ mede a sensibilidade da ação ao mercado (1 = acompanha o mercado) e $(r_m - r_f)$ é o prêmio de risco de mercado. Com $r_f = 10\%$, $beta = "1,2"$ e prêmio de $6\%$: $k = 10\% + "1,2" times 6\% = "17,2"\%$.

=== Fluxo de Caixa Descontado (FCD)

O FCD estima o valor da empresa como o *valor presente dos fluxos de caixa futuros*, descontados pelo custo de capital (*WACC*), mais o *valor terminal* (a "perpetuidade" após o período projetado):
$ "VT" = ("FC"_n times (1 + g)) / ("WACC" - g) $

#exemplo(title: "Exemplo Prático — FCD Simplificado")[
  Fluxos de caixa livres projetados: *R\$ 100*, *110* e *120 mil* nos anos 1 a 3. *WACC = 12%* e crescimento na perpetuidade *g = 3%*.
  - *Valor terminal:* $120 times "1,03" / ("0,12" - "0,03") = "R$" "1.373,33" "mil"$.
  - *VP dos fluxos 1 a 3:* R\$ 262,39 mil. *VP do valor terminal:* $"1.373,33" / ("1,12")^3 = "R$" "977,51" "mil"$.
  - *Valor da firma:* 262,39 + 977,51 = *R\$ 1.239,90 mil*.
  - Descontando *dívida líquida de R\$ 300 mil*: valor das ações = *R\$ 939,90 mil*; com 100 mil ações, *R\$ 9,40 por ação*.
  Note que o valor terminal responde por cerca de *79%* do valor total: pequenas mudanças em $g$ ou no WACC alteram muito o resultado.
]

== Análise Comparativa e Margem de Segurança

A *análise por múltiplos* compara indicadores (P/L, EV/EBITDA) da empresa com os de pares do mesmo setor. A *margem de segurança* consiste em só comprar quando o preço está bem abaixo do valor estimado, para absorver erros de projeção.

#armadilhas[
  1. Achar que P/L baixo significa "barato": pode refletir queda esperada de lucros (_value trap_). Em setores cíclicos, o P/L é baixo no topo do ciclo.
  2. Ignorar *itens não recorrentes* (venda de ativos, ganhos judiciais) ao analisar lucro.
  3. Confiar em um único cenário de FCD; faça sensibilidade de WACC e crescimento.
  4. Comparar múltiplos de empresas de setores diferentes.
]

#checklist[
  - Análise fundamentalista compara valor intrínseco com preço; combine análise qualitativa e quantitativa.
  - EV = valor de mercado + dívida líquida; Gordon, CAPM e FCD são ferramentas para estimar valor e custo de capital.
  - O valor terminal domina o FCD; use margem de segurança e teste cenários.
]

// =========================================================================
// CAPITULO: GESTAO DE CARTEIRA
// =========================================================================
= Gestão de Carteira e Alocação de Ativos

== Introdução ao Tema e Visão Geral

Investir bem raramente é escolher "o melhor ativo"; é combinar ativos de modo a obter o *retorno desejado com o risco aceitável*, ao longo do tempo. A teoria moderna de carteiras, iniciada por Harry Markowitz, formaliza essa ideia.

== Retorno e Risco

O *retorno médio* de uma série é a média dos retornos de cada período. O *risco* costuma ser medido pelo *desvio-padrão* dos retornos (*volatilidade*): quanto maior, mais os resultados variam em torno da média.

#exemplo(title: "Exemplo Prático — Média e Desvio-Padrão")[
  Retornos anuais de um ativo em 5 anos: *10%*, *12%*, *−4%*, *20%* e *8%*. A média é $(10 + 12 - 4 + 20 + 8) / 5 = "9,2"\%$. O desvio-padrão amostral é de cerca de *8,67 pontos percentuais*: em um ano típico, o retorno costuma ficar em torno de 9,2%, com variações de cerca de 8,7 p.p. para mais ou para menos.
]

Perdas pesam mais do que ganhos de mesmo tamanho: uma *queda de 50%* exige um *ganho de 100%* para voltar ao ponto de partida (100 vira 50; 50 vira 100). Uma queda de 20% exige alta de 25%. Por isso o *drawdown* (queda a partir do pico) importa tanto quanto o retorno médio.

== Diversificação e Correlação

A *correlação* ($rho$) mede se dois ativos se movem juntos: $+1$ (sempre juntos), $0$ (independentes) e $-1$ (sempre em direções opostas). O risco de uma carteira de dois ativos é:
$ sigma_p = sqrt(w_1^2 sigma_1^2 + w_2^2 sigma_2^2 + 2 w_1 w_2 rho sigma_1 sigma_2) $
em que $w$ são os pesos e $sigma$ as volatilidades de cada ativo. O *retorno* da carteira é a média ponderada dos retornos, mas o *risco* é *menor* que a média ponderada dos riscos quando $rho < 1$: esse é o ganho de diversificar.

#exemplo(title: "Exemplo Prático — O Benefício da Correlação")[
  Ativo A: retorno *12%*, volatilidade *20%*. Ativo B: retorno *8%*, volatilidade *10%*. Carteira *50% A + 50% B*: retorno $= "0,5" times 12\% + "0,5" times 8\% = 10\%$. A volatilidade depende da correlação (o gráfico abaixo): com $rho = "0,3"$, é de cerca de *12,45%*, bem abaixo da média ponderada das volatilidades (15%).
]

#figure(
  graf-barras(
    barras: (
      ([ρ = 1], 0, 15.00, rgb("#C53030"), [15,00%]),
      ([ρ = 0,5], 0, 13.23, rgb("#C05621"), [13,23%]),
      ([ρ = 0,3], 0, 12.45, rgb("#D69E2E"), [12,45%]),
      ([ρ = 0], 0, 11.18, rgb("#4299E1"), [11,18%]),
      ([ρ = −0,3], 0, 9.75, rgb("#2B6CB0"), [9,75%]),
      ([ρ = −1], 0, 5.00, rgb("#2F855A"), [5,00%]),
    ),
    ymin: 0, ymax: 18,
    yticks: range(0, 19, step: 3).map(v => (v, str(v) + "%")),
    ylabel: [Volatilidade da carteira],
    lsize: 8.5pt,
  ),
  caption: [Volatilidade de uma carteira 50% A (20% de volatilidade) e 50% B (10%) para diferentes correlações. Quanto menor a correlação, menor o risco da carteira.],
  supplement: [Figura],
)

Dois tipos de risco: o *risco específico* (de um ativo ou setor), que a diversificação reduz; e o *risco sistemático* (de mercado: juros, recessão), que não pode ser eliminado, apenas dosado.

== Medidas de Desempenho

- *Índice de Sharpe:* Retorno acima da taxa livre de risco por unidade de risco. $ "Sharpe" = (R_p - R_f) / sigma_p $ Com retorno de 15%, taxa livre de risco de 10% e volatilidade de 20%: $(15 - 10) / 20 = "0,25"$. Quanto maior, melhor o retorno por unidade de risco.
- *Beta:* Sensibilidade ao mercado. Beta 1,2 indica que, em média, o ativo sobe 1,2% quando o mercado sobe 1%.
- *Alfa:* Retorno acima do esperado dado o risco assumido (o "valor" do gestor).
- *Tracking error:* Desvio do retorno em relação ao benchmark.

== Alocação de Ativos

A *alocação estratégica* define os percentuais de longo prazo por classe de ativo (renda fixa pós-fixada, inflação, prefixados, ações, FIIs, exterior), de acordo com o *perfil*, o *horizonte* e os *objetivos*. A *alocação tática* faz ajustes de curto prazo conforme o cenário. O *rebalanceamento* restaura os percentuais originais quando a valorização de uns ativos os distorce, funcionando como uma disciplina de "vender o que subiu e comprar o que ficou para trás".

#tabela(
  columns: (auto, 1fr, 1fr, 1fr),
  header: ([Perfil (exemplo ilustrativo)], [Renda fixa pós e curta], [Renda fixa longa/inflação], [Renda variável e exterior]),
  [Conservador], [70%], [20%], [10%],
  [Moderado], [40%], [30%], [30%],
  [Arrojado], [15%], [25%], [60%],
)

Essas proporções são apenas ilustrações didáticas, *não recomendação*. A alocação adequada depende de objetivos, prazo, renda estável e capacidade de suportar perdas.

#armadilhas[
  1. Diversificar em excesso, comprando muitos ativos *parecidos* (a correlação continua alta).
  2. Olhar só o retorno e ignorar o risco, o drawdown e o prazo.
  3. Nunca rebalancear e deixar a carteira virar uma aposta concentrada.
  4. Medir o gestor só pelo retorno absoluto, sem ajustar ao risco (Sharpe) e ao benchmark.
]

#checklist[
  - Risco = volatilidade; correlação menor reduz o risco da carteira; risco específico se diversifica, o sistemático não.
  - Sharpe mede retorno por unidade de risco; beta mede sensibilidade ao mercado.
  - Alocação estratégica define a base; rebalancear mantém o risco sob controle.
]

// =========================================================================
// CAPITULO: ANALISE TECNICA
// =========================================================================
= Análise Técnica e Operações em Bolsa

== Introdução ao Tema e Visão Geral

A *análise técnica* estuda o comportamento histórico de *preços e volumes* para identificar tendências e padrões. Ela parte de três ideias (Teoria de Dow): o preço *incorpora todas as informações*; os preços se movem em *tendências*; e o comportamento humano tende a se *repetir*. É muito usada em operações de curto prazo, mas sua eficácia é debatida; trate-a como ferramenta de apoio, nunca como garantia.

== Gráficos de Candlestick

Cada *candle* resume um período (um dia, uma hora) com quatro preços: *abertura*, *máxima*, *mínima* e *fechamento*. O *corpo* vai da abertura ao fechamento, e os *pavios* (sombras) vão até a máxima e a mínima.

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
  caption: [Anatomia de um candle. Em um candle de alta, o preço fecha acima da abertura; no de baixa, fecha abaixo.],
  supplement: [Figura],
)

== Conceitos e Indicadores Básicos

- *Tendência:* Alta (topos e fundos cada vez mais altos), baixa (topos e fundos cada vez mais baixos) ou lateral.
- *Suporte e resistência:* Níveis de preço onde a queda tende a parar (suporte) ou a alta tende a encontrar dificuldade (resistência). Quando rompidos, podem inverter de papel.
- *Médias móveis:* Média dos últimos $n$ preços de fechamento, que suaviza o ruído. A *média simples* dá o mesmo peso a todos os dias; a *exponencial* pesa mais os dias recentes. O cruzamento de uma média curta com uma longa é usado como sinal de mudança de tendência.
- *Volume:* Quantidade negociada; movimentos com volume alto tendem a ser mais confiáveis.
- *IFR (RSI):* Oscilador entre 0 e 100; acima de 70 sugere *sobrecompra* e abaixo de 30, *sobrevenda*.
- *Bandas de Bollinger e MACD:* Indicadores de volatilidade e de momento.

#exemplo(title: "Exemplo Prático — Média Móvel Simples de 3 Dias")[
  Fechamentos dos últimos cinco dias: *10, 12, 11, 13 e 14*. A média móvel de 3 dias no último dia é $(11 + 13 + 14) / 3 approx "12,67"$. Se o preço (14) está acima da média, a tendência de curto prazo é considerada de alta; se cruzar para baixo da média, pode sinalizar enfraquecimento.
]

== Tipos de Ordem e Estilos de Operação

- *Ordem a mercado:* Executa ao melhor preço disponível, com execução garantida.
- *Ordem limitada:* Só executa ao preço definido ou melhor, com preço garantido.
- *Ordem stop (stop loss / stop gain):* Dispara automaticamente a venda quando o preço atinge um nível de perda a limitar ou de ganho a realizar.
- *Day trade:* Compra e venda no mesmo dia; *swing trade:* de dias a semanas; *position:* meses a anos.
- *Venda a descoberto:* Vender um ativo emprestado (aluguel de ações) apostando na queda, com risco de perda ilimitada.
- *Alavancagem e margem:* Operar com valor maior que o capital próprio amplia ganhos *e perdas*; a *chamada de margem* exige reforço de garantias, podendo forçar o encerramento da posição.

== Gerenciamento de Risco

#exemplo(title: "Exemplo Prático — Tamanho da Posição")[
  Capital de *R\$ 50.000*; regra de arriscar no máximo *1% do capital por operação* (R\$ 500). Compra a *R\$ 20,00* com *stop em R\$ 19,00* (risco de R\$ 1,00 por ação). O tamanho máximo é $500 / 1 = 500$ *ações*. Com alvo de *R\$ 22,00*, o ganho potencial seria $500 times 2 = "R$" 1.000$, ou seja, relação *risco/retorno de 1 para 2*. Mesmo acertando só uma em três operações, o resultado seria equilibrado se as perdas ficarem limitadas ao stop.
]

Os custos também contam: corretagem (muitas corretoras hoje cobram zero na renda variável à vista), emolumentos da B3, taxa de custódia e, no day trade, impostos mais altos.

#armadilhas[
  1. Tratar padrões gráficos como previsões certas; eles indicam probabilidades.
  2. Operar sem stop e sem tamanho de posição definido, expondo-se à "ruína".
  3. Alavancar demais: uma sequência de perdas pode zerar o capital.
  4. Ajustar indicadores ao passado até "funcionarem" (excesso de otimização) e esperar o mesmo resultado no futuro.
]

#checklist[
  - Candle = abertura, máxima, mínima e fechamento; suporte, resistência, médias móveis e volume são ferramentas básicas.
  - Ordens: a mercado (execução garantida), limitada (preço garantido) e stop (limita perdas ou realiza ganhos).
  - Defina o risco por operação antes de entrar; alavancagem multiplica perdas.
]

// =========================================================================
// CAPITULO: EXTERIOR E CRIPTO
// =========================================================================
= Investimentos no Exterior e Criptoativos

== Introdução ao Tema e Visão Geral

Investir no exterior permite acessar empresas e economias que não existem na bolsa brasileira e reduzir a dependência de um único país e de uma única moeda. Os criptoativos são uma classe nova e muito volátil, que exige cuidado redobrado.

== Por que e Como Investir Fora

#tabela(
  columns: (auto, 1.4fr, 1.3fr),
  header: ([Via], [Como funciona], [Pontos de atenção]),
  [BDRs], [Recibos de ações estrangeiras negociados na B3, em reais], [Nível I, II e III (grau de adesão a regras da CVM); liquidez pode ser baixa; exposição cambial indireta],
  [ETFs no exterior (na B3)], [Replicam índices como S&P 500 ou MSCI World e são negociados na B3], [Taxa de administração; variação do câmbio entra no resultado],
  [Fundos de investimento no exterior], [Fundos de gestão profissional com ativos externos], [Custos, regras de tributação e investidores elegíveis],
  [Conta em corretora global], [Compra direta de ações, ETFs e títulos no exterior], [Remessa de recursos, imposto de renda no Brasil e no exterior, custos de câmbio],
)

A diversificação geográfica reduz a concentração no risco do Brasil (política, fiscal, cambial) e dá acesso a setores pouco representados localmente, como tecnologia e saúde globais.

=== Retorno em reais = retorno do ativo × variação do câmbio

#exemplo(title: "Exemplo Prático — Efeito do Câmbio")[
  Uma ação sobe *10% em dólares*, mas o *dólar cai 8%* frente ao real. O retorno em reais é:
  $ (1 + "0,10") times (1 - "0,08") - 1 = "1,10" times "0,92" - 1 = "1,2"\% $
  Apesar da alta de 10% no ativo, o investidor brasileiro ganhou apenas 1,2%. O contrário também vale: se o dólar sobe, o ganho em reais é ampliado. Por isso, investir no exterior *também é uma decisão sobre câmbio*.
]

== Tributação em Linhas Gerais

As regras são específicas e mudam com frequência; confirme sempre a legislação vigente. De modo geral: ganhos com *BDRs e ETFs* na B3 são tributados como renda variável (15% sobre o ganho, sem a isenção de R\$ 20 mil válida apenas para ações); *aplicações financeiras no exterior* (contas próprias, fundos e dividendos externos) têm tributação própria, hoje à alíquota de 15% sobre rendimentos, com declaração específica e apuração anual; e é obrigatório declarar bens e valores mantidos fora do país acima de certos limites.

== Criptoativos

*Criptoativos* são representações digitais de valor registradas em *blockchain*, um livro-razão distribuído em muitos computadores, sem uma autoridade central, protegido por criptografia. O *Bitcoin* é o mais conhecido; há também plataformas de contratos inteligentes e as *stablecoins*, criadas para acompanhar uma moeda (como o dólar).

Características e riscos:
- *Volatilidade extrema:* Quedas de 50% ou mais em curtos períodos já ocorreram diversas vezes.
- *Custódia:* Na *corretora (exchange)*, você depende da empresa; em *carteira própria*, perder a senha ou chave significa perder os recursos, sem recuperação.
- *Risco regulatório e de fraude:* O Brasil tem um marco legal para serviços de ativos virtuais (Lei 14.478/2022), com regulação do Banco Central; ainda assim, golpes e plataformas fraudulentas são comuns.
- *Sem fluxo de caixa:* Ao contrário de ações e títulos, a maioria dos criptoativos não distribui lucros ou juros; o retorno depende do preço de revenda.
- *Tributação e declaração:* Ganhos e saldos podem ter de ser declarados, e ganhos acima de determinados limites mensais são tributados; consulte as regras da Receita Federal.

Há *ETFs de criptoativos* negociados na B3, que oferecem exposição sem custódia direta, mas mantêm a volatilidade do ativo. Se decidir ter exposição, trate como uma pequena parcela de risco da carteira, nunca como reserva de emergência.

#armadilhas[
  1. Achar que BDR é um investimento sem risco cambial ou idêntico a uma ação comprada no exterior.
  2. Ignorar a variação do dólar ao avaliar o resultado de um ativo estrangeiro.
  3. Investir em criptoativos por pressão social (FOMO) ou por promessas de retorno garantido.
  4. Deixar grandes saldos em plataformas sem verificar autorização, custódia e histórico.
]

#checklist[
  - Investir fora diversifica país e moeda; o resultado em reais combina o ativo e o câmbio.
  - BDRs e ETFs dão acesso via B3; investir direto no exterior exige remessa, tributação e declaração específicas.
  - Criptoativos têm volatilidade extrema, risco de custódia e de golpes; use apenas uma parcela pequena e com plena consciência do risco.
]

// =========================================================================
// CAPITULO: TRIBUTACAO CONSOLIDADA
// =========================================================================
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
  [Dividendos], [Regra em transição: tributação de valores elevados a partir de 2026 (conferir)], [Verifique a lei vigente],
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
  [Reforma da renda (isenção e dividendos)], [Lei de 2025, a confirmar (por exemplo, Lei 15.270/2025)],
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

Você aplica *R\$ 10.000* no Tesouro Selic e, após *400 dias*, o rendimento bruto é de *R\$ 600*. O prazo está na faixa de 361 a 720 dias: IR de 17,5% $= "R$" 105$. No Tesouro Selic, a B3 não cobra custódia sobre os primeiros R\$ 10.000 por CPF, só sobre o excedente, aqui desprezível. Líquido do rendimento: $600 - 105 = "R\$" 495$, ou *4,95% sobre o capital* no período.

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
  [Brasil, 2025], [Uma medida provisória (MP 1.303/2025) propôs tributar de forma mais uniforme LCI, LCA, FIIs e outros e perdeu a vigência sem ser votada], [Propostas de mudança geram incerteza; acompanhe o processo legislativo],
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

== Introdução ao Tema e Visão Geral

Conhecer produtos e fórmulas não basta. O que decide o resultado de longo prazo é um *plano*, a *disciplina* para cumpri-lo e a *proteção* contra erros e fraudes.

== Orçamento, Reserva e Dívidas

1. *Orçamento:* Registre receitas e despesas. Uma referência comum é a *regra 50-30-20*: cerca de 50% para necessidades, 30% para desejos e 20% para poupar e investir (ajuste à sua realidade).
2. *Dívidas caras primeiro:* Elimine rotativo do cartão, cheque especial e empréstimos pessoais antes de investir além da reserva (ver Capítulo de Matemática Financeira Aplicada).
3. *Reserva de emergência:* Cobre de *3 a 6 meses* de despesas essenciais para quem tem renda estável e de *6 a 12 meses* para autônomos ou renda variável, em ativos de *alta liquidez e baixo risco* (Tesouro Selic, CDBs com liquidez diária).
4. *Seguros e proteção:* Cobertura para riscos que possam destruir o patrimônio (saúde, vida, invalidez), conforme a sua situação.
5. *Objetivos com prazo e valor:* Curto, médio e longo prazo, cada um com a alocação adequada ao horizonte.

== Planejando a Aposentadoria

#exemplo(title: "Exemplo Prático — Quanto Preciso Acumular?")[
  Suponha que você queira uma renda de *R\$ 6.000 por mês* (R\$ 72.000 por ano), em valores de hoje, mantendo o patrimônio. Se a carteira render *4% ao ano acima da inflação*, o patrimônio necessário é $72.000 / "0,04" = "R$" 1.800.000$. Para atingir esse valor em *30 anos* (360 meses), com retorno real de 4% ao ano (taxa mensal de cerca de 0,3274%), o aporte mensal necessário é:
  $ "PMT" = "VF" times i / ((1 + i)^n - 1) approx "R$" "2.626,70" "por mês" $
  Os valores estão em *reais de hoje* (poder de compra constante); na prática os aportes nominais devem ser corrigidos pela inflação ao longo dos anos. Começar cedo reduz muito o esforço mensal.
]

== Finanças Comportamentais

Investidores reais não são totalmente racionais. Os vieses mais comuns:

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Viés], [O que é], [Como se proteger]),
  [Aversão à perda], [A dor de perder pesa mais que o prazer de ganhar], [Regras de saída e metas definidas antes de investir],
  [Efeito disposição], [Vender rápido o que ganhou e segurar o que perdeu], [Reavaliar cada ativo como se fosse comprar hoje],
  [Excesso de confiança], [Superestimar a própria capacidade de acertar], [Registrar decisões e resultados; diversificar],
  [Efeito manada e FOMO], [Comprar porque todos estão comprando], [Seguir o plano; desconfiar de euforia],
  [Ancoragem], [Prender-se ao preço de compra ou a um valor de referência], [Basear a decisão em fundamentos atuais],
  [Viés de confirmação], [Buscar só informações que confirmam a opinião], [Procurar argumentos contrários],
  [Contabilidade mental], [Tratar dinheiro de forma diferente conforme a origem], [Olhar o patrimônio total],
)

== Segurança e Golpes

*Sinais de alerta:*
- *Promessa de retorno garantido e alto*, fora do que o mercado paga.
- *Pressão para decidir rápido* ("só hoje", "últimas vagas").
- *Pirâmides e esquemas Ponzi:* O "retorno" vem de novos aportes, não de atividade real; colapsam quando a captação diminui.
- *Perfis e sites falsos* que imitam corretoras, bancos e influenciadores; *"consultores" não autorizados*.
- *Grupos de "dicas"* combinando compra de um ativo para inflar o preço (_pump and dump_).

#exemplo(title: "Exemplo Prático — A Conta da Promessa")[
  Alguém promete *5% ao mês* "garantidos". Em juros compostos, isso equivale a $("1,05")^(12) - 1 approx "79,59"\%$ ao ano; a *10% ao mês*, seriam *213,84% ao ano*. Compare com o CDI e as taxas do Tesouro: nenhum investimento seguro e legítimo paga isso de forma garantida. Se a promessa parece boa demais, provavelmente é fraude.
]

*Como se proteger:*
1. Confirme se a instituição e o profissional são *autorizados* (consulte o Banco Central, a CVM e a ANBIMA) e o *CNPJ*, usando sites oficiais digitados por você, nunca links recebidos.
2. Nunca compartilhe senhas ou códigos; ative a *autenticação em dois fatores*.
3. Desconfie de contatos não solicitados e de pedidos de pagamento "para liberar" ganhos.
4. Em caso de fraude, registre boletim de ocorrência, comunique a instituição e os órgãos reguladores.

#armadilhas[
  1. Investir sem objetivo ou prazo definidos, mudando de estratégia a cada notícia.
  2. Aplicar a reserva de emergência em ativos de risco ou de baixa liquidez.
  3. Seguir "dicas" de redes sociais sem verificar a autorização do emissor e os riscos.
  4. Parar de aportar durante quedas de mercado, justamente quando os preços ficam mais baixos.
]

#checklist[
  - Orçamento, quitação de dívidas caras e reserva de emergência vêm antes de ativos de risco.
  - Estime o patrimônio-alvo e o aporte mensal; o tempo é o maior aliado dos juros compostos.
  - Vieses comportamentais e golpes são os maiores inimigos do investidor: tenha um plano escrito e verifique sempre a autorização de quem oferece o produto.
]


// =========================================================================
// DERIVATIVOS EM PROFUNDIDADE
// =========================================================================
= Derivativos em Profundidade

== Introdução ao Tema e Visão Geral

O Capítulo 5 apresentou os quatro tipos de derivativos. Aqui estudamos como são *precificados*, como funcionam seus mecanismos operacionais (margem, ajuste diário, exercício) e como são combinados em *estratégias*. Derivativos são ferramentas de precisão: usados para proteção, reduzem riscos; usados com alavancagem e sem controle, destroem patrimônio com rapidez.

== Mercado Futuro: Mecânica Operacional

Um *contrato futuro* é padronizado quanto ao *ativo-objeto*, ao *tamanho do contrato*, ao *vencimento* e à forma de *cotação*, e é negociado em bolsa, com a *câmara de compensação da B3* como contraparte central de todos os participantes (o que elimina o risco de o comprador ou o vendedor não honrar a operação).

- *Posição comprada (long):* Lucra se o preço do contrato sobe. *Posição vendida (short):* Lucra se o preço cai.
- *Margem de garantia:* Depósito de garantias (em dinheiro, títulos ou outros ativos aceitos) que a câmara exige para cobrir possíveis perdas. Permite *alavancagem*: com pouco capital, controla-se um valor muito maior.
- *Ajuste diário:* Todo dia, ganhos e perdas são apurados e liquidados em dinheiro. Quem perde precisa repor garantias (*chamada de margem*); se não o fizer, a posição é encerrada à força.
- *Vencimento e liquidação:* Contratos podem ser encerrados antes (operação inversa) ou liquidados no vencimento, por entrega física ou financeira, conforme o contrato.

#tabela(
  columns: (auto, 1.4fr, 1.2fr),
  header: ([Contrato (exemplo)], [Ativo-objeto], [Uso típico]),
  [DI1 (DI futuro)], [Taxa de juros do CDI acumulada até o vencimento], [Proteção ou aposta em juros; base da curva de juros],
  [DOL / WDO], [Dólar comercial (contrato cheio e mini)], [Hedge cambial e especulação],
  [IND / WIN], [Índice Bovespa (contrato cheio e mini)], [Hedge de carteira de ações; day trade],
  [Boi, milho, soja, café], [Commodities agrícolas], [Hedge de produtores, indústria e exportadores],
)

=== Códigos de vencimento

Os contratos usam letras para indicar o mês de vencimento: *F* (janeiro), *G* (fevereiro), *H* (março), *J* (abril), *K* (maio), *M* (junho), *N* (julho), *Q* (agosto), *U* (setembro), *V* (outubro), *X* (novembro) e *Z* (dezembro), seguidas do ano. Assim, *DI1F28* é o contrato de DI com vencimento em janeiro de 2028.

=== O DI futuro e o seu preço (PU)

No vencimento, o contrato de DI vale *R\$ 100.000* (pontos). Antes disso, o preço unitário (PU) é o valor presente desse montante, descontado à taxa negociada:
$ "PU" = 100.000 / (1 + i)^("du" / 252) $
em que $i$ é a taxa anual negociada e $"du"$ é o número de dias úteis até o vencimento. O mercado cota a *taxa*, e o PU é calculado a partir dela. Quando a taxa sobe, o PU cai (e vice-versa).

#exemplo(title: "Exemplo Prático — PU do DI Futuro")[
  Com taxa de *13,70% ao ano*:
  - *252 dias úteis (1 ano):* $"PU" = 100.000 / ("1,137")^(252 / 252) approx "87.950,75"$.
  - *400 dias úteis:* $"PU" = 100.000 / ("1,137")^(400 / 252) approx "81.562,65"$.
  O DI é negociado em *taxa*: quem *compra* DI fica comprado em taxa e lucra quando a taxa sobe (o PU cai); quem *vende* lucra quando a taxa cai. Em termos de PU, as pontas se invertem: comprar taxa equivale a vender PU. Uma empresa com dívida *pós-fixada* que teme alta de juros pode *comprar taxa no DI futuro* para se proteger: se os juros subirem, perde na dívida e ganha no futuro.
]

=== Preço justo de um futuro: custo de carregamento

Um contrato futuro se relaciona com o preço à vista pelo *custo de carregamento* (juros e outros custos de manter o ativo até o vencimento). Para o dólar, vale a *paridade coberta de juros*:
$ F = S times (1 + r_("BRL")) / (1 + r_("USD")) $

#exemplo(title: "Exemplo Prático — Dólar Futuro")[
  Dólar à vista a *R\$ 5,00*, juros em reais de *13,7% ao ano* e em dólares de *4,5% ao ano*. O futuro de 1 ano deve ser de $"5,00" times "1,137" / "1,045" approx "R$" "5,44"$. Se o contrato estivesse muito acima ou abaixo desse valor, haveria *arbitragem*: operadores comprariam o lado barato e venderiam o caro até a diferença desaparecer. A diferença entre o preço à vista e o futuro é chamada de *base*.
]

== Opções em Profundidade

Uma *opção* dá ao titular o direito de comprar (*Call*) ou vender (*Put*) um ativo a um preço de exercício (*strike*) até ou em uma data. Pontos práticos:

- *Estilo:* Opções *americanas* podem ser exercidas até o vencimento (opções de ações na B3 costumam ser desse tipo, na prática); *europeias* só no vencimento (comuns em opções de índice).
- *Vencimento:* No Brasil, as opções de ações vencem na *terceira sexta-feira* do mês.
- *Situação:* A Call está *no dinheiro* (ITM) se a ação está acima do strike, *no preço* (ATM) se igual e *fora do dinheiro* (OTM) se abaixo. Para a Put é o inverso.
- *Valor intrínseco e valor de tempo:* O prêmio é a soma do *valor intrínseco* (ganho se exercida agora; zero se OTM) e do *valor extrínseco ou de tempo* (a chance de ganhar mais até o vencimento). O valor de tempo se esgota até zero no vencimento; muitas opções *viram pó* (expiram sem valor).

=== O que determina o prêmio

#tabela(
  columns: (auto, 1fr, 1fr),
  header: ([Fator], [Efeito na Call], [Efeito na Put]),
  [Preço do ativo sobe], [Prêmio sobe], [Prêmio cai],
  [Strike mais alto], [Prêmio cai], [Prêmio sobe],
  [Mais tempo até o vencimento], [Prêmio sobe], [Prêmio sobe (em geral)],
  [Volatilidade maior], [Prêmio sobe], [Prêmio sobe],
  [Juros mais altos], [Prêmio sobe], [Prêmio cai],
)

=== O modelo de Black-Scholes

Para opções europeias sobre ativos que não pagam dividendos, o preço teórico da Call é:
$ C = S times N(d_1) - K times e^(-r T) times N(d_2) $
$ d_1 = (ln(S / K) + (r + sigma^2 / 2) T) / (sigma sqrt(T)) #h(2em) d_2 = d_1 - sigma sqrt(T) $
em que $S$ é o preço do ativo, $K$ o strike, $r$ a taxa livre de risco contínua, $sigma$ a volatilidade, $T$ o prazo em anos e $N(dot)$ a função de distribuição normal acumulada. O preço da Put segue da *paridade put-call*:
$ C - P = S - K times e^(-r T) $

#exemplo(title: "Exemplo Prático — Black-Scholes")[
  Ação a *R\$ 30,00*, strike *R\$ 30,00*, juros de *10% ao ano*, volatilidade de *30% ao ano* e prazo de *3 meses* ($T = "0,25"$):
  - $d_1 approx "0,2417"$ e $d_2 approx "0,0917"$.
  - *Call* $approx "R$" "2,17"$ e *Put* $approx "R$" "1,43"$.
  - *Delta da Call* $= N(d_1) approx "0,60"$.
  Conferindo a paridade: $C - P = "0,74"$ e $S - K e^(-r T) = 30 - "29,26" = "0,74"$.
  O modelo é uma simplificação: assume volatilidade constante e ignora dividendos e custos, mas a lógica de que o prêmio *cresce com a volatilidade e o tempo* é muito útil na prática.
]

=== As gregas

#tabela(
  columns: (auto, 1.5fr, 1.5fr),
  header: ([Grega], [Mede a sensibilidade do prêmio a...], [Intuição]),
  [Delta], [Variação do preço do ativo], [Aproximadamente a "probabilidade" de a opção terminar no dinheiro; delta de 0,60 significa que o prêmio varia cerca de R\$ 0,60 para cada R\$ 1,00 do ativo],
  [Gama], [Variação do delta], [Mostra o quanto o delta muda; é maior em opções no preço e perto do vencimento],
  [Teta], [Passagem do tempo], [Perda diária de valor de tempo; prejudica o comprador e favorece o lançador],
  [Vega], [Variação da volatilidade], [Prêmio sobe quando a volatilidade implícita sobe],
  [Rô], [Variação dos juros], [Efeito menor, relevante em prazos longos],
)

== Estratégias com Opções

#tabela(
  columns: (auto, 1.5fr, 1.3fr),
  header: ([Estratégia], [Montagem], [Perfil]),
  [Venda coberta], [Possuir a ação e vender uma Call], [Gera renda com o prêmio, mas limita o ganho acima do strike; protege só um pouco em quedas],
  [Compra protegida (_protective put_)], [Possuir a ação e comprar uma Put], ["Seguro": perda limitada ao prêmio mais a diferença até o strike],
  [Collar], [Ação + compra de Put + venda de Call], [Protege contra queda e financia o seguro abrindo mão da alta],
  [Trava de alta (_bull call spread_)], [Comprar Call de strike menor e vender Call de strike maior], [Ganho e perda limitados; aposta moderada de alta],
  [Straddle], [Comprar Call e Put de mesmo strike], [Lucra com grande movimento em qualquer direção; aposta em volatilidade],
)

#exemplo(title: "Exemplo Prático — Trava de Alta")[
  Você *compra uma Call de strike R\$ 28,00 por R\$ 3,00* e *vende uma Call de strike R\$ 32,00 por R\$ 1,20*. O custo líquido é $"3,00" - "1,20" = "R$" "1,80"$ por ação.
  - *Perda máxima:* R\$ 1,80 (se a ação terminar abaixo de R\$ 28).
  - *Ganho máximo:* $(32 - 28) - "1,80" = "R$" "2,20"$ (se a ação terminar acima de R\$ 32).
  - *Ponto de equilíbrio:* $28 + "1,80" = "R$" "29,80"$.
]

#figure(
  graf-linhas(
    series: (
      ([Trava de alta], rgb("#2B6CB0"), ((24, -1.8), (28, -1.8), (32, 2.2), (36, 2.2))),
      ([Call comprada isolada (strike 28)], rgb("#A0AEC0"), ((24, -3), (28, -3), (36, 5))),
    ),
    xmin: 24, xmax: 36, ymin: -4, ymax: 6,
    xticks: range(24, 37, step: 2).map(v => (v, str(v))),
    yticks: ((-4, "−4"), (-2, "−2"), (0, "0"), (2, "2"), (4, "4"), (6, "6")),
    xlabel: [Preço da ação no vencimento (R\$)],
    ylabel: [Resultado por ação (R\$)],
  ),
  caption: [A trava de alta reduz o custo e a perda máxima em relação à Call isolada, ao preço de limitar o ganho.],
  supplement: [Figura],
)

== Swaps, Termo e Produtos Estruturados

- *Swaps:* Contratos de balcão (registrados em câmaras como a B3) para trocar fluxos, como *CDI × taxa prefixada* ou *CDI × variação cambial + cupom*. São usados por empresas para converter dívidas e por bancos para gerir risco. O *risco de contraparte* existe quando não há câmara de compensação garantindo.
- *Mercado a termo:* Contrato de compra ou venda a prazo, com preço fixo, sem ajuste diário e sem a mesma padronização do futuro.
- *COE (Certificado de Operações Estruturadas):* Produto emitido por bancos que combina renda fixa e derivativos para entregar um resultado atrelado a um ativo ou índice, podendo ter capital protegido ou não. *Não conta com a garantia do FGC*, e o risco de crédito do banco emissor existe; avalie o cenário em que o investidor perde dinheiro.

#armadilhas[
  1. Operar derivativos sem entender a *alavancagem*: o prejuízo pode superar o capital depositado.
  2. Comprar opções muito OTM por serem baratas: a maioria vira pó; o valor de tempo trabalha contra o comprador.
  3. Vender opções "a descoberto" (sem a ação ou outra proteção): o risco pode ser muito grande, especialmente em Calls.
  4. Esquecer da *chamada de margem* em dias de forte volatilidade.
  5. Achar que Black-Scholes é uma previsão: é um modelo de preço teórico baseado em premissas.
]

#checklist[
  - Futuros têm ajuste diário e margem; o PU do DI é o valor presente de R\$ 100.000 à taxa negociada.
  - O preço da opção depende de preço do ativo, strike, prazo, volatilidade e juros; as gregas medem essas sensibilidades.
  - Estratégias combinam opções para moldar o risco; COE e swaps exigem atenção ao risco de crédito e de contraparte.
]

// =========================================================================
// FINANCAS CORPORATIVAS E MERCADO DE CAPITAIS
// =========================================================================
= Finanças Corporativas e Operações de Mercado de Capitais

== Introdução ao Tema e Visão Geral

Finanças corporativas estudam como as empresas decidem *onde investir*, *como financiar* esses investimentos e *quanto distribuir* aos acionistas. As três decisões se combinam para criar (ou destruir) valor, e é a ponte entre os demonstrativos contábeis e a avaliação de ações e títulos de dívida.

== Estrutura e Custo de Capital

A empresa financia seus ativos com *capital próprio* (acionistas) e *capital de terceiros* (dívida). Cada fonte tem um custo:
- *Custo do capital próprio ($k_e$):* O retorno que os acionistas exigem; pode ser estimado pelo CAPM.
- *Custo da dívida ($k_d$):* A taxa que a empresa paga aos credores. Como os *juros são dedutíveis* do imposto, o custo efetivo é $k_d times (1 - t)$, o chamado *escudo fiscal*.

O *custo médio ponderado de capital (WACC)* combina os dois:
$ "WACC" = E / (E + D) times k_e + D / (E + D) times k_d times (1 - t) $

#exemplo(title: "Exemplo Prático — Cálculo do WACC")[
  Uma empresa tem capital próprio de *R\$ 600 mil* (60%) com $k_e = "17,2"\%$ e dívida de *R\$ 400 mil* (40%) a $k_d = 12\%$, com alíquota de IR e CSLL de 34%. O custo da dívida após impostos é $12\% times (1 - "0,34") = "7,92"\%$:
  $ "WACC" = "0,60" times "17,2"\% + "0,40" times "7,92"\% = "10,32"\% + "3,168"\% = "13,488"\% $
  Um projeto só cria valor se o seu retorno superar o WACC. Substituir capital próprio por dívida barata reduz o WACC, mas a dívida em excesso aumenta o risco de insolvência e, com isso, o custo de ambas as fontes.
]

=== Teoria da estrutura de capital

- *Modigliani-Miller (sem impostos):* Em mercados perfeitos, o valor da empresa não depende da forma como é financiada.
- *Com impostos:* A dívida cria valor pelo escudo fiscal.
- *Trade-off:* O benefício fiscal da dívida é pesado contra o custo de *dificuldades financeiras* (falência, perda de clientes e fornecedores); há uma estrutura "ótima".
- *Pecking order:* Empresas preferem financiar-se primeiro com lucros retidos, depois dívida e, por último, novas ações.

=== Alavancagem financeira

A dívida *amplia o retorno do acionista* quando o retorno do ativo supera o custo da dívida, e *amplia a perda* no caso contrário. É a mesma lógica da alavancagem em derivativos aplicada ao balanço.

== Política de Dividendos e Recompras

A empresa pode distribuir lucros via *dividendos*, *JCP* ou *recompra de ações*, ou retê-los para crescer. Em termos teóricos, a distribuição é neutra quando a empresa não tem projetos com retorno acima do custo de capital; na prática, a política sinaliza a confiança da administração. No Brasil, a lei das S.A. prevê um *dividendo mínimo obrigatório* (em geral, 25% do lucro líquido ajustado, salvo disposição diferente do estatuto).

== Orçamento de Capital

Decide-se quais projetos executar comparando *VPL*, *TIR* e *payback* (Capítulo 8) e considerando fluxos *incrementais*, incluindo impostos, capital de giro, valor residual e risco do projeto. Projetos mais arriscados exigem taxa de desconto maior. Com capital limitado, ranqueiam-se projetos pelo *índice de lucratividade* (VP dos fluxos ÷ investimento).

== Ofertas Públicas de Valores Mobiliários

#tabela(
  columns: (auto, 1.6fr),
  header: ([Etapa do IPO], [O que acontece]),
  [1. Preparação], [Contratação do coordenador líder e de assessores; ajustes de governança; auditoria das demonstrações],
  [2. Due diligence], [Análise jurídica, contábil e financeira da companhia; elaboração do prospecto e do formulário de referência],
  [3. Registro], [Pedido de registro à CVM e de listagem à B3],
  [4. Roadshow e bookbuilding], [Apresentações a investidores; coleta de intenções para definir o preço da oferta],
  [5. Precificação e liquidação], [Fixação do preço, alocação das ações e liquidação financeira],
  [6. Estabilização e lock-up], [Opção de lote suplementar (_green shoe_) para estabilizar o preço; acionistas controladores ficam proibidos de vender por um período (_lock-up_)],
)

As ofertas podem ser *primárias* (a empresa emite novas ações e recebe os recursos), *secundárias* (acionistas vendem suas ações) ou *mistas*. Após o IPO, um *follow-on* é uma nova oferta de ações da companhia já listada. As *ofertas com esforços restritos* são dirigidas a investidores profissionais, com regras mais simples; a regulação das ofertas é feita pela CVM (Resolução CVM 160).

== Fusões, Aquisições e Reorganizações

- *Fusão:* Duas empresas se unem em uma nova. *Incorporação:* Uma empresa absorve outra. *Cisão:* Divisão de uma empresa em outras.
- *OPA (Oferta Pública de Aquisição):* Oferta dirigida a todos os acionistas para comprar ações, por mudança de controle, saída do mercado ou outro motivo; protege os minoritários (ver _tag along_).
- *Valuation em M&A:* Usa FCD, múltiplos de empresas comparáveis e de transações anteriores; o preço pode incluir um *prêmio de controle* e refletir *sinergias* (ganhos de escala e redução de custos).
- *Aquisição alavancada (LBO):* A compra é financiada em grande parte por dívida, paga pelos fluxos da própria empresa adquirida.
- *Private equity e venture capital:* Fundos que investem em empresas fechadas. O _venture capital_ foca em startups em estágios como *semente*, *série A*, *B* e seguintes; a saída (*exit*) ocorre por IPO ou venda estratégica.

== Financiamento Estruturado de Dívida

- *Debêntures:* Possuem *escritura de emissão* e *agente fiduciário* que representa os debenturistas; incluem *covenants* (obrigações como manter dívida líquida/EBITDA abaixo de um limite) e garantias.
- *Securitização:* Transformação de recebíveis em títulos (CRI, CRA, FIDC), com *segregação de patrimônio* para isolar o risco.
- *Project finance:* Financiamento de um projeto por meio de uma *sociedade de propósito específico (SPE)*, com pagamento pelos fluxos do próprio projeto e garantias contratuais.

#armadilhas[
  1. Usar o *custo contábil* da dívida no WACC em vez do custo de mercado atual.
  2. Achar que mais dívida é sempre melhor porque "é mais barata": o risco de insolvência cresce.
  3. Investir em IPOs apenas pelo "desconto de estreia" sem analisar o preço e o negócio.
  4. Ignorar covenants: o descumprimento pode antecipar o vencimento da dívida.
]

#checklist[
  - WACC combina custo de capital próprio e da dívida (após impostos); projetos devem render mais que o WACC.
  - Ofertas públicas seguem um processo: due diligence, registro, bookbuilding, precificação e estabilização.
  - M&A, LBO, private equity e dívidas estruturadas são caminhos para reorganizar e financiar empresas.
]

// =========================================================================
// BANCOS, CREDITO E PAGAMENTOS
// =========================================================================
= Bancos, Crédito e Sistema de Pagamentos

== Introdução ao Tema e Visão Geral

Os bancos são o centro do sistema financeiro: captam, emprestam, movimentam pagamentos e gerenciam riscos. Entender como eles ganham dinheiro e como são regulados ajuda a avaliar tanto os produtos que oferecem quanto as ações do setor.

== Como um Banco Ganha Dinheiro

- *Margem financeira:* Diferença entre a receita de juros dos empréstimos e títulos e o custo de captação (depósitos, letras, etc.), líquida das perdas por crédito.
- *Receitas de serviços e tarifas:* Cartões, conta, seguros, assessoria, gestão de recursos, câmbio.
- *Custos:* Despesas operacionais (pessoal, tecnologia, agências), provisões para perdas e impostos.

#tabela(
  columns: (auto, 1.6fr),
  header: ([Indicador bancário], [O que mede]),
  [Margem de juros líquida (NIM)], [Margem financeira em relação aos ativos que geram receita],
  [Índice de eficiência], [Despesas operacionais ÷ receitas; quanto menor, melhor],
  [Inadimplência acima de 90 dias], [Parte da carteira de crédito com atraso superior a 90 dias],
  [Índice de cobertura], [Provisões ÷ crédito inadimplente; mostra se a reserva é suficiente],
  [ROE], [Retorno sobre o patrimônio líquido],
  [Índice de Basileia], [Solidez do capital em relação aos riscos assumidos],
)

== Capital Regulatório e Basileia

Os bancos operam com alavancagem muito alta; por isso, devem manter *capital mínimo* proporcional ao risco dos seus ativos. O *Acordo de Basileia III* define o *Patrimônio de Referência (PR)*, formado por *capital principal*, *capital complementar* e *nível II*, e o *RWA* (ativos ponderados pelo risco):
$ "Índice de Basileia" = "PR" / "RWA" $

#exemplo(title: "Exemplo Prático — Índice de Basileia")[
  Um banco tem PR de *R\$ 12.000 milhões* e RWA de *R\$ 90.000 milhões*: $12.000 / 90.000 approx "13,33"\%$. No Brasil, o mínimo regulatório é de 8% sobre os ativos ponderados, mais *adicionais de capital* (como o de conservação, de 2,5%) que elevam a exigência efetiva; os bancos costumam manter margem sobre o mínimo. O Banco Central também exige *liquidez* (indicadores de cobertura de liquidez) e recolhe depósitos *compulsórios*.
]

== Risco de Crédito: PD, LGD e EAD

A perda esperada com um empréstimo é estimada por:
$ "Perda esperada" = "PD" times "LGD" times "EAD" $
em que *PD* é a probabilidade de inadimplência, *LGD* é a perda dado o calote (parcela não recuperada) e *EAD* é a exposição no momento do calote. Com PD de 3%, LGD de 60% e EAD de R\$ 100.000, a perda esperada é $"0,03" times "0,60" times 100.000 = "R$" 1.800$. O banco inclui esse custo no *spread*. As normas contábeis modernas exigem *provisões com base em perdas esperadas* (Resolução CMN 4.966).

== Produtos de Crédito

- *Crédito pessoal e consignado:* O consignado tem desconto em folha, o que reduz o risco e o custo.
- *Financiamentos:* Veículos e imóveis, com alienação fiduciária como garantia.
- *Capital de giro e desconto de recebíveis:* Crédito de curto prazo para empresas; o desconto antecipa duplicatas e recebíveis de cartão.
- *Comércio exterior:* Adiantamentos sobre contratos de câmbio (ACC/ACE) para exportadores.
- *Cartão de crédito:* A fatura paga integralmente não gera juros; o *rotativo* é uma das taxas mais caras do mercado. A lei de 2023 limita o total de juros e encargos cobrados a 100% do valor original da dívida.

*Cadastro Positivo*, *Sistema de Informações de Crédito (SCR)* e *score* ajudam instituições a avaliar o histórico de pagamento do cliente.

== Pagamentos e Inovação Financeira

- *SPB (Sistema de Pagamentos Brasileiro):* Infraestrutura que liquida transferências entre instituições; o BC opera o *STR* para a liquidação de grandes valores.
- *TED, Pix e cartões:* A TED é a transferência tradicional; o *Pix*, lançado em 2020, permite transferências instantâneas, 24 horas por dia. Nos cartões, a *bandeira* (arranjo), o *emissor*, a *credenciadora* e o lojista dividem as tarifas (taxa de desconto, _interchange_).
- *Open Finance:* O cliente pode autorizar o compartilhamento de dados entre instituições para obter ofertas mais competitivas.
- *Fintechs:* Instituições de pagamento, sociedades de crédito direto e outras modalidades autorizadas pelo Banco Central, com regras proporcionais ao porte e ao risco.

#armadilhas[
  1. Achar que o FGC cobre qualquer produto de banco: não cobre debêntures, fundos, COE, previdência e outros.
  2. Comparar bancos só pelo lucro, sem olhar capital, inadimplência e eficiência.
  3. Pagar o mínimo do cartão sem entender que o saldo restante vai para o rotativo.
]

#checklist[
  - Banco ganha com margem financeira e serviços; indicadores essenciais: NIM, eficiência, inadimplência, cobertura e Basileia.
  - Perda esperada = PD × LGD × EAD; Basileia = PR ÷ RWA.
  - Pix, Open Finance e fintechs mudaram pagamentos e crédito, com supervisão do Banco Central.
]

// =========================================================================
// GESTAO DE RISCOS
// =========================================================================
= Gestão de Riscos Financeiros

== Introdução ao Tema e Visão Geral

Gerir riscos não é eliminá-los, e sim *identificá-los, medi-los, limitá-los e decidir conscientemente* quais assumir. A gestão de riscos é um pilar de bancos, gestoras, seguradoras e de qualquer empresa exposta a juros, câmbio ou crédito.

== Tipos de Risco

#tabela(
  columns: (auto, 1.7fr),
  header: ([Risco], [Descrição]),
  [Mercado], [Perdas por variações de preços de ações, juros, câmbio e commodities],
  [Crédito], [Perdas por inadimplência ou piora da qualidade do devedor, incluindo risco de contraparte],
  [Liquidez], [Incapacidade de vender um ativo sem perda relevante ou de honrar saídas de caixa],
  [Operacional], [Falhas de processos, pessoas, sistemas, fraudes e eventos externos],
  [Legal e de conformidade], [Descumprimento de leis, regras e contratos; sanções],
  [Modelo], [Erros ou premissas inadequadas em modelos de precificação e risco],
  [Reputacional e estratégico], [Danos à imagem e decisões de negócio erradas],
  [Sistêmico], [Falha de uma instituição ou mercado que contamina todo o sistema],
)

== Medindo o Risco de Mercado

- *Volatilidade:* Desvio-padrão dos retornos, em geral anualizado ($sigma_("anual") = sigma_("diária") times sqrt(252)$).
- *Duration e sensibilidades:* Para renda fixa; ver Renda Fixa Avançada.
- *Value at Risk (VaR):* A perda máxima esperada em determinado horizonte, com certo nível de confiança. Por exemplo, um VaR de 95% em 1 dia de R\$ X significa que, em 95% dos dias, a perda não deve passar de X.

#exemplo(title: "Exemplo Prático — VaR Paramétrico")[
  Carteira de *R\$ 1.000.000* com volatilidade anual de *15%*. A volatilidade diária é $15\% / sqrt(252) approx "0,945"\%$. Sob a hipótese de retornos normais:
  - *VaR 95%, 1 dia:* $"1,645" times "0,945"\% times 1.000.000 approx "R$" 15.544$.
  - *VaR 99%, 1 dia:* $"2,326" times "0,945"\% times 1.000.000 approx "R$" 21.979$.
  - *VaR 95%, 10 dias:* multiplica-se por $sqrt(10)$: cerca de *R\$ 49.154*.
]

=== Limites do VaR

O VaR *não diz quanto se pode perder além do nível de confiança*; é mal estimado em crises, quando as correlações sobem e as caudas são mais "gordas" que a normal. Por isso, complementa-se com o *Expected Shortfall (CVaR)*, que mede a perda média nos piores casos, e com *testes de estresse* (cenários extremos, como queda de 30% da bolsa ou alta de 5 pontos nos juros). O *backtesting* compara as previsões do modelo com os resultados reais para verificar se ele funciona.

== Gestão de Risco na Prática

1. *Identificar* os riscos e suas fontes.
2. *Mensurar* com métricas apropriadas (VaR, stress, duration, exposição).
3. *Estabelecer limites* (de perda, de exposição, de concentração por emissor ou setor).
4. *Monitorar* diariamente e *reportar* à alta administração.
5. *Mitigar:* diversificação, hedge com derivativos, garantias (colaterais), seguros e reservas de liquidez.

O modelo das *três linhas de defesa* organiza a responsabilidade: a *1ª linha* (áreas de negócio) assume e controla riscos; a *2ª linha* (risco e compliance) define políticas e monitora; a *3ª linha* (auditoria interna) avalia de forma independente.

#armadilhas[
  1. Confiar cegamente em um número (VaR, rating) sem considerar suas premissas.
  2. Medir risco apenas em tempos calmos: correlações e liquidez mudam em crises.
  3. Ignorar o risco operacional e de modelo, que costuma gerar grandes perdas.
  4. Concentração: muita exposição a um único emissor, setor ou contraparte.
]

#checklist[
  - Riscos de mercado, crédito, liquidez, operacional, legal, de modelo e sistêmico exigem tratamentos distintos.
  - VaR estima perda máxima com certo nível de confiança; complemente com CVaR e testes de estresse.
  - Risco é gerido com limites, monitoramento, mitigação e três linhas de defesa.
]

// =========================================================================
// DEMONSTRACOES FINANCEIRAS EM PROFUNDIDADE
// =========================================================================
= Demonstrações Financeiras em Profundidade

== Introdução ao Tema e Visão Geral

O Capítulo 6 introduziu DRE, balanço e DFC. Aqui completamos o conjunto de demonstrações e aprendemos técnicas de análise que conectam contabilidade, rentabilidade e geração de caixa.

== O Conjunto Completo de Demonstrações

No Brasil, as companhias abertas seguem as normas do *CPC* (alinhadas às *IFRS*), e publicam:
- *Balanço Patrimonial (BP), DRE e DFC.*
- *DRA (Demonstração do Resultado Abrangente):* Inclui ganhos e perdas que não passam pela DRE (por exemplo, variações de valor justo de alguns ativos).
- *DMPL (Mutações do Patrimônio Líquido):* Mostra como o PL variou (lucros, dividendos, aumentos de capital).
- *DVA (Demonstração do Valor Adicionado):* Quanto de riqueza a empresa gerou e como foi distribuída (pessoal, governo, financiadores, acionistas).
- *Notas explicativas:* Políticas contábeis, detalhes de contas, contingências, partes relacionadas e eventos subsequentes; muitas informações críticas estão ali.
- *Parecer do auditor independente:* Pode ser *sem ressalva*, *com ressalva*, *adverso* ou *abstenção de opinião*; qualquer coisa diferente de "sem ressalva" é um sinal de alerta.

As informações são enviadas à CVM por *DFP* (anuais), *ITR* (trimestrais) e pelo *Formulário de Referência*, e ficam públicas.

== Análise Dupont e Rentabilidade

O ROE pode ser decomposto em três fatores:
$ "ROE" = "Margem líquida" times "Giro do ativo" times "Alavancagem" $
$ "ROE" = "LL" / "Receita" times "Receita" / "Ativo" times "Ativo" / "PL" $

Com os dados do exemplo do Capítulo 6: margem líquida de 8%, giro de $1.000 / 1.000 = "1,0"$ e alavancagem de $1.000 / 400 = "2,5"$: $"ROE" = 8\% times "1,0" times "2,5" = 20\%$. A decomposição revela *de onde vem* a rentabilidade: margem (preço e custos), eficiência (giro) ou endividamento (alavancagem).

=== ROIC e criação de valor

O *ROIC (retorno sobre o capital investido)* mede o retorno operacional sobre todo o capital empregado:
$ "ROIC" = "NOPAT" / "Capital investido" $
em que $"NOPAT" = "EBIT" times (1 - t)$ e o capital investido é o PL mais a dívida líquida. No exemplo: $"NOPAT" = 150 times (1 - "0,34") = 99$ e capital investido de $400 + 300 = 700$, logo $"ROIC" approx "14,14"\%$. Se o ROIC supera o WACC (por exemplo, 13,49%), a empresa *cria valor*; se fica abaixo, destrói.

== Capital de Giro e Ciclo Financeiro

- *PMR (prazo médio de recebimento):* dias para receber das vendas.
- *PME (prazo médio de estocagem):* dias que o estoque fica parado.
- *PMP (prazo médio de pagamento):* dias para pagar fornecedores.

$ "Ciclo operacional" = "PMR" + "PME" #h(2em) "Ciclo financeiro" = "PMR" + "PME" - "PMP" $

Com PMR de 45, PME de 60 e PMP de 40 dias: *ciclo operacional de 105 dias* e *ciclo financeiro de 65 dias*. A empresa precisa financiar 65 dias de operação; se o negócio cresce, a necessidade de capital de giro aumenta.

== Fluxo de Caixa Livre e Qualidade dos Lucros

O *fluxo de caixa livre (FCL)* é o caixa que sobra após manter e expandir o negócio:
$ "FCL" = "FCO" - "Capex" $
Uma empresa com FCO de R\$ 180 mil e Capex de R\$ 100 mil gera *FCL de R\$ 80 mil*, que pode ser usado para dividendos, recompras ou pagamento de dívida. A *qualidade dos lucros* é alta quando o lucro se converte em caixa de forma consistente.

#tabela(
  columns: (1.2fr, 1.5fr),
  header: ([Sinal de alerta], [Por quê]),
  [Contas a receber crescendo mais que as receitas], [Pode indicar vendas forçadas ou dificuldade de cobrar],
  [Estoques crescendo muito acima das vendas], [Risco de obsolescência e perda de valor],
  [Lucro alto e FCO baixo por vários trimestres], [Lucros "de papel", baseados em estimativas ou ajustes],
  [Itens não recorrentes frequentes], [Resultados "ajustados" que mascaram a operação],
  [Mudanças de política contábil sem justificativa], [Podem estar embelezando resultados],
  [Parecer com ressalva ou transações relevantes com partes relacionadas], [Problemas de governança ou controles],
)

== Indicadores de Liquidez Completos

Com o balanço do Capítulo 6 (em R\$ mil: caixa 100, contas a receber 200, estoques 150; passivo circulante 250):
- *Liquidez corrente* $= "AC" / "PC" = 450 / 250 = "1,80"$.
- *Liquidez seca* $= ("AC" - "Estoques") / "PC" = 300 / 250 = "1,20"$.
- *Liquidez imediata* $= "Caixa" / "PC" = 100 / 250 = "0,40"$.

#armadilhas[
  1. Analisar apenas um período ou um indicador isolado: use séries históricas e comparação com pares.
  2. Ignorar as notas explicativas e o parecer do auditor.
  3. Comparar empresas com políticas contábeis ou setores muito diferentes.
  4. Confundir EBITDA com caixa: ele não considera capex, capital de giro e impostos.
]

#checklist[
  - O conjunto completo inclui BP, DRE, DRA, DMPL, DFC, DVA, notas e parecer do auditor.
  - Dupont decompõe o ROE em margem, giro e alavancagem; ROIC acima do WACC cria valor.
  - Ciclo financeiro, FCL e qualidade dos lucros revelam a saúde de caixa por trás do lucro contábil.
]

// =========================================================================
// RENDA FIXA AVANCADA
// =========================================================================
= Renda Fixa Avançada

== Introdução ao Tema e Visão Geral

Dominar a renda fixa significa saber *precificar* um título, medir o *quanto o seu preço reage a juros* (duration e convexidade), ler o que a curva de juros diz sobre inflação futura e avaliar o *risco de crédito* de emissores privados.

== Preço de um Título com Cupom e Taxa Interna (YTM)

O preço de um título é o valor presente de todos os seus fluxos (cupons e principal), descontados à taxa de mercado, ou *yield to maturity (YTM)*:
$ P = sum_(t=1)^n "Fluxo"_t / (1 + y)^t $

#exemplo(title: "Exemplo Prático — Título de 3 Anos com Cupom de 10%")[
  Face de *R\$ 1.000*, cupons anuais de *R\$ 100* e yield de *12% ao ano*:
  $ P = 100 / "1,12" + 100 / ("1,12")^2 + 1.100 / ("1,12")^3 approx "R$" "951,96" $
  O título é negociado com *deságio* (abaixo da face) porque o cupom (10%) é menor que o yield de mercado (12%). Se o yield fosse de 10%, o preço seria R\$ 1.000 (_ao par_); se fosse menor que 10%, haveria *ágio*.
]

== Duration e Convexidade

A *duration de Macaulay* é o *prazo médio ponderado* em que o investidor recebe os fluxos do título, ponderado pelo valor presente de cada fluxo. A *duration modificada* converte isso na *sensibilidade do preço* a variações do yield:
$ D_("mod") = D_("Mac") / (1 + y) #h(2em) Delta P / P approx - D_("mod") times Delta y $

No exemplo acima: $D_("Mac") approx "2,73"$ anos e $D_("mod") approx "2,44"$. Se o yield subir 1 ponto percentual, o preço cai aproximadamente *2,44%*. A relação preço × yield é *curva* (não uma reta): a *convexidade* captura esse desvio e melhora a aproximação:
$ Delta P / P approx - D_("mod") times Delta y + 1 / 2 times "Convexidade" times (Delta y)^2 $

Com convexidade de aproximadamente 8,42, a estimativa da variação para $Delta y = +1\%$ vai a $-"2,436"\% + "0,042"\% approx -"2,39"\%$, bem próxima da variação real de *−2,39%* (preço de R\$ 929,17).

#figure(
  graf-linhas(
    series: (
      ([Preço real do título], rgb("#2B6CB0"), range(6, 19).map(y => (y, 100 / (1 + y / 100) + 100 / calc.pow(1 + y / 100, 2) + 1100 / calc.pow(1 + y / 100, 3)))),
      ([Aproximação linear (duration)], rgb("#C53030"), range(6, 19).map(y => (y, 951.96 - 2319.3 * (y / 100 - 0.12)))),
    ),
    xmin: 6, xmax: 18, ymin: 800, ymax: 1150,
    xticks: range(6, 19, step: 2).map(y => (y, str(y) + "%")),
    yticks: range(800, 1151, step: 50).map(v => (v, str(v))),
    xlabel: [Yield (% ao ano)],
    ylabel: [Preço (R\$)],
  ),
  caption: [Convexidade: a curva de preço fica sempre *acima* da reta de duration. Por isso, ganhos com queda de juros são maiores que perdas com alta de juros de mesma magnitude.],
  supplement: [Figura],
)

== Títulos Públicos com Cupom: NTN-F e NTN-B

- *NTN-F (Tesouro Prefixado com Juros Semestrais):* Paga cupons semestrais equivalentes a 10% ao ano sobre o valor de face (R\$ 1.000) e o principal no vencimento.
- *NTN-B (Tesouro IPCA+ com Juros Semestrais):* Paga cupons semestrais equivalentes a 6% ao ano sobre o *VNA* (valor nominal atualizado pelo IPCA) e o principal atualizado no vencimento. O preço é a *cotação* (em % do VNA) multiplicada pelo VNA.

=== Inflação implícita (break-even)

Comparando um título prefixado e um IPCA+ de mesmo prazo, extrai-se a inflação que o mercado embute nos preços:
$ (1 + "taxa pré") / (1 + "taxa real") - 1 = "inflação implícita" $
Se o prefixado paga *13,70%* e o IPCA+ paga *7,50%* (taxas hipotéticas): $"1,137" / "1,075" - 1 approx "5,77"\%$. Se a inflação realizada ficar *acima* de 5,77%, o IPCA+ é melhor; se ficar abaixo, o prefixado é melhor.

== Estratégias em Renda Fixa

- *Bullet:* Concentrar vencimentos em um único ponto da curva.
- *Barbell (halteres):* Concentrar em prazos curtos e longos, evitando o meio.
- *Ladder (escada):* Distribuir vencimentos de forma escalonada, reinvestindo conforme vencem; reduz o risco de reinvestimento.
- *Carrego e _roll down_:* Obter retorno por manter o título (carrego) e pela valorização à medida que seu prazo encurta e desce pela curva inclinada.
- *Imunização:* Casar a duration dos ativos com a dos passivos para proteger o patrimônio de variações de juros.

== Crédito Privado em Profundidade

- *Spread de crédito:* Retorno adicional exigido em relação a um título livre de risco (por exemplo, CDI + 2% ao ano). Com CDI a 13,7%, um papel a CDI + 2,0% rende cerca de $"1,137" times "1,02" - 1 approx "15,97"\%$ ao ano.
- *Ratings:* Escalas de AAA a D; *grau de investimento* (até BBB−) e *grau especulativo (high yield)* abaixo disso. Rebaixamentos pressionam o preço e podem forçar a venda por fundos com restrições.
- *Covenants e garantias:* Limites financeiros e garantias reais ou fidejussórias reduzem a perda em caso de problemas.
- *Subordinação:* Em estruturas como FIDC, as *cotas sênior* têm prioridade de pagamento e as *subordinadas* absorvem as primeiras perdas. Em CRI e CRA, o *patrimônio separado* protege os investidores contra o risco da securitizadora.
- *Recuperação judicial e falência (Lei 11.101/2005):* Na falência, a ordem de pagamento prioriza créditos trabalhistas (até um limite), créditos com garantia real, tributários e, só então, quirografários e subordinados; por isso, em crédito privado, a posição na fila importa.

#armadilhas[
  1. Achar que um título sem calote não gera perda: a marcação a mercado pode derrubar o preço antes do vencimento.
  2. Comparar taxas de títulos de duration muito diferentes sem ajustar.
  3. Procurar apenas a maior taxa, ignorando rating, garantias e liquidez.
  4. Concentrar em poucos emissores de crédito privado.
]

#checklist[
  - Preço = valor presente dos fluxos; yield maior que o cupom gera deságio.
  - Duration mede sensibilidade; convexidade corrige a curvatura da relação preço × yield.
  - Inflação implícita = (1 + pré) ÷ (1 + real) − 1; crédito privado exige análise de rating, garantias e subordinação.
]

// =========================================================================
// MICROESTRUTURA E RENDA VARIAVEL AVANCADA
// =========================================================================
= Microestrutura de Mercado e Renda Variável Avançada

== Introdução ao Tema e Visão Geral

Entender como as ordens são casadas, como os índices são construídos e como o mercado reage a eventos ajuda a evitar surpresas operacionais e a interpretar movimentos de preço.

== Como Funciona a Negociação

- *Livro de ofertas:* Lista de ordens de compra (*bid*) e de venda (*ask*) com preços e quantidades. A negociação ocorre quando uma compra e uma venda se casam. A diferença entre o melhor preço de compra e o de venda é o *spread bid-ask*, um custo implícito: ativos pouco líquidos têm spreads maiores.
- *Prioridade preço-tempo:* Ordens com melhor preço são executadas primeiro; entre preços iguais, vale quem chegou antes.
- *Leilões:* Abertura, fechamento e situações de volatilidade usam leilões para formar um preço de equilíbrio.
- *Formador de mercado:* Participante que se compromete a manter ofertas de compra e venda, aumentando a liquidez de ativos menos negociados.
- *Circuit breaker:* Suspensão automática das negociações quando o Ibovespa cai de forma abrupta (limites como 10% e 15% no dia, conforme regras da B3), para evitar pânico.
- *Câmara de compensação e liquidação:* A B3 atua como contraparte central; as ações liquidam em *D+2*.
- *Aluguel de ativos (BTC):* Permite que um investidor empreste ações e receba uma taxa; é a base da *venda a descoberto*.

== Índices e ETFs

- *Ibovespa:* Carteira teórica das ações mais negociadas, ponderada pelo valor de mercado das ações em circulação e pela liquidez, reavaliada a cada quatro meses. Outros índices: *IBrX 100*, *SMLL* (empresas menores), *IDIV* (dividendos) e *IFIX* (fundos imobiliários).
- *ETFs:* O gestor e participantes autorizados criam e resgatam cotas entregando ou recebendo a *cesta de ativos* do índice, o que mantém o preço do ETF próximo do valor da carteira.

== Eventos Corporativos e seus Efeitos no Preço

- *Data com e data ex:* Quem possui a ação até a *data com* tem direito ao provento. Na *data ex*, a ação passa a ser negociada *sem* o direito, e o preço tende a cair, em teoria, aproximadamente o valor do provento. Exemplo: ação a R\$ 20,00 com dividendo de R\$ 0,50; na data ex, abre perto de R\$ 19,50.
- *Bonificação:* Distribuição de novas ações; o preço se ajusta proporcionalmente.
- *Subscrição:* Direito de comprar ações novas, normalmente por preço abaixo do mercado; o direito é negociado e, se não for exercido, pode ser vendido.
- *Desdobramento e grupamento:* Alteram a quantidade e o preço sem mudar o valor total.
- *Incorporação e OPA:* Mudam a estrutura societária e as relações de troca.

Plataformas e corretoras *ajustam os preços históricos* por esses eventos; sem ajuste, um gráfico pode mostrar quedas ou saltos que não são retornos reais.

== Eficiência de Mercado e Fatores de Retorno

A *hipótese de mercados eficientes* afirma que os preços refletem as informações disponíveis. Nas versões *fraca* (preços passados), *semiforte* (toda informação pública) e *forte* (também informação privada), é cada vez mais difícil obter retornos extraordinários de forma consistente. Estudos internacionais mostram que a maioria dos gestores ativos *não supera* o benchmark líquido de custos no longo prazo, o que sustenta o interesse por ETFs e fundos indexados.

Ainda assim, a literatura identifica *fatores* associados a retornos médios maiores com maior risco ou comportamento específico: *mercado*, *tamanho* (empresas menores), *valor* (preços baixos em relação aos fundamentos), *momentum* (ativos que subiram tendem a continuar no curto prazo) e *qualidade* (empresas rentáveis e estáveis). Esses prêmios podem desaparecer por longos períodos.

== Estilos de Investimento

#tabela(
  columns: (auto, 1.5fr, 1.3fr),
  header: ([Estilo], [Ideia], [Atenção]),
  [Valor (_value_)], [Comprar empresas negociadas abaixo do valor intrínseco], [Pode demorar a dar retorno; armadilhas de valor],
  [Crescimento (_growth_)], [Empresas com crescimento acima da média], [Preços altos; sensível a juros],
  [Dividendos], [Empresas que distribuem lucros de forma consistente], [Distribuição não é garantida; cuidado com a qualidade],
  [Momentum], [Seguir tendência de curto e médio prazo], [Reversões bruscas],
  [Long & short], [Comprar ativos que se espera valorizar e vender os que se espera cair], [Risco de perdas ilimitadas nas vendas],
  [Indexado (passivo)], [Replicar um índice a custo baixo], [Aceita o retorno e o risco do mercado],
)

#armadilhas[
  1. Ignorar o spread e a liquidez ao negociar ativos pouco líquidos.
  2. Comprar na data com apenas para "capturar o dividendo": o preço ajusta na data ex.
  3. Analisar gráficos sem ajuste por proventos e eventos corporativos.
  4. Seguir um estilo apenas porque deu certo no passado recente.
]

#checklist[
  - Preço-tempo, spread e liquidez definem o custo real de negociar.
  - Data ex reduz o preço pelo valor do provento; eventos corporativos exigem ajuste do histórico.
  - Fatores e estilos explicam parte dos retornos, mas nenhum funciona o tempo todo.
]

// =========================================================================
// IMOVEIS, COMMODITIES, SEGUROS E SUSTENTAVEL
// =========================================================================
= Imóveis, Commodities, Seguros e Finanças Sustentáveis

== Introdução ao Tema e Visão Geral

Além de ações e títulos, o mercado financeiro oferece exposição a imóveis, commodities, proteção via seguros e temas sustentáveis. Este capítulo resume cada área e como ela se conecta aos produtos já estudados.

== Mercado Imobiliário e Fundos Imobiliários

- *Imóvel direto:* Aluguel e valorização; exige alto capital, tem baixa liquidez e custos de manutenção, vacância e impostos.
- *Fundos imobiliários (FIIs):* Cotas negociadas em bolsa, liquidez diária e diversificação; distribuição mensal de rendimentos (os fundos devem distribuir ao menos 95% do resultado apurado em base de caixa).

#tabela(
  columns: (auto, 1.5fr),
  header: ([Tipo de FII], [Característica]),
  [Tijolo], [Investem em imóveis físicos: lajes corporativas, galpões logísticos, shoppings, hospitais, agências],
  [Papel], [Investem em recebíveis imobiliários (CRIs, LCIs); retorno atrelado a CDI ou inflação],
  [Fundo de fundos (FoF)], [Investem em cotas de outros FIIs],
  [Híbridos e desenvolvimento], [Misturam tijolo e papel ou financiam construção de empreendimentos],
)

Indicadores: *P/VP* (preço da cota ÷ valor patrimonial por cota), *dividend yield*, *vacância* (parcela vazia) e *cap rate* (rentabilidade do aluguel sobre o valor do imóvel):
$ "Cap rate" = "Aluguel anual líquido" / "Valor do imóvel" $
Para aluguel anual de *R\$ 600.000* sobre um imóvel de *R\$ 7.500.000*: $600.000 / 7.500.000 = 8\%$. Compare com a taxa real de títulos públicos: se o cap rate é menor ou igual ao IPCA+ sem risco, o investidor pode não estar sendo bem remunerado pelo risco imobiliário.

=== Financiamento imobiliário

O *Sistema Financeiro da Habitação (SFH)* tem regras específicas (tetos de valor, uso do *FGTS*, taxas reguladas), e o *Sistema de Financiamento Imobiliário (SFI)* usa a securitização e outras fontes de recursos. A garantia típica é a *alienação fiduciária*: o imóvel fica em nome do credor até a quitação, permitindo a retomada extrajudicial em caso de inadimplência. A *poupança*, as *LCIs* e os *CRIs* financiam esse mercado. As regras de limites e juros mudam; consulte as condições vigentes.

== Commodities e Agronegócio

*Commodities* são bens padronizados negociados globalmente (metais, energia e produtos agrícolas). Seus preços dependem de oferta e demanda globais, clima, câmbio e geopolítica, e afetam inflação, balança comercial e o resultado de empresas exportadoras.

- *Instrumentos de hedge:* contratos futuros e a termo na B3, opções agrícolas e swaps.
- *Financiamento do agro:* *CPR (Cédula de Produto Rural)*, *CDCA*, *LCA*, *CRA*, *warrant agropecuário* e *Fiagro* (fundos de investimento nas cadeias agroindustriais).
- *Ouro:* Ativo de reserva de valor, visto como proteção em momentos de incerteza; no Brasil há ativos financeiros lastreados em ouro negociados na B3. Não gera renda, e o preço oscila.

== Seguros, Resseguros e Capitalização

Seguros transferem riscos de eventos incertos por meio do pagamento de um *prêmio*. As seguradoras formam *provisões técnicas* para pagar *sinistros* e usam o *resseguro* para dividir riscos grandes.
- *Índice de sinistralidade* $= "Sinistros" / "Prêmios"$. Com prêmios de 100 e sinistros de 60, a sinistralidade é de *60%*; o restante cobre custos e lucro.
- *Seguros de vida e previdência* conectam-se ao planejamento de longo prazo (Capítulo de Fundos e Previdência).
- *Títulos de capitalização:* Combinam poupança, com resgate parcial limitado, e sorteios; a rentabilidade costuma ser baixa e deve ser analisada com cuidado.

== Finanças Sustentáveis e ESG

*ESG* refere-se a critérios *ambientais*, *sociais* e de *governança* usados para avaliar riscos e oportunidades. Instrumentos incluem *títulos verdes* (_green bonds_) e *títulos vinculados à sustentabilidade* (_sustainability-linked_), com recursos ou condições ligados a metas. Riscos: *greenwashing* (alegações exageradas de sustentabilidade) e falta de padronização; por isso, cresce a exigência de *divulgações padronizadas* sobre riscos e oportunidades relacionados à sustentabilidade, alinhadas a padrões internacionais.

#armadilhas[
  1. Escolher FII só pelo yield alto: pode refletir queda do preço ou de qualidade (vacância, inadimplência de inquilinos).
  2. Achar que imóvel sempre valoriza e tem liquidez.
  3. Comprar um fundo "sustentável" sem verificar a política de investimento.
]

#checklist[
  - FIIs têm tipos (tijolo, papel, FoF); cap rate e P/VP ajudam a avaliar.
  - Commodities e agro usam futuros, CPR, CRA e Fiagro; seguros usam prêmio, sinistro e provisões técnicas.
  - ESG exige verificar a política real do produto para evitar greenwashing.
]

// =========================================================================
// REGULACAO, ETICA E COMPLIANCE
// =========================================================================
= Regulação, Ética e Conformidade

== Introdução ao Tema e Visão Geral

Um mercado só funciona quando as pessoas confiam nele. Regulação, ética e compliance existem para proteger investidores, preservar a integridade das informações e evitar abusos. Conhecer essas regras é obrigatório para quem atua no mercado e útil para quem investe.

== Arcabouço Legal Básico

- *Lei 4.595/1964:* Estrutura o Sistema Financeiro Nacional e cria o CMN e o BCB.
- *Lei 6.385/1976:* Dispõe sobre o mercado de valores mobiliários e cria a CVM.
- *Lei 6.404/1976 (Lei das S.A.):* Regras das sociedades por ações, direitos dos acionistas e deveres dos administradores.
- *Lei 9.613/1998:* Crimes de lavagem de dinheiro e a prevenção, com a criação do COAF.
- *Lei 13.709/2018 (LGPD):* Proteção de dados pessoais.
- *Lei 11.101/2005:* Recuperação judicial e falência.

A CVM possui *poder normativo* (edita resoluções), *poder fiscalizador* e *poder sancionador* (processos administrativos, multas, inabilitações e termos de compromisso).

== Condutas Ilícitas no Mercado

#tabela(
  columns: (auto, 1.7fr),
  header: ([Prática], [Descrição]),
  [Uso de informação privilegiada (_insider trading_)], [Negociar valores mobiliários usando informação relevante e ainda não divulgada, obtida em razão de cargo ou posição],
  [Manipulação de mercado], [Criar condições artificiais de preço, demanda ou oferta (por exemplo, _pump and dump_, ordens fictícias)],
  [Operações fraudulentas], [Ardil ou artifício para induzir ou manter investidores em erro],
  [Exercício irregular de cargo ou função], [Atuar sem autorização como administrador de carteira, analista ou consultor]
)

Algumas dessas condutas são *crimes* previstos na Lei 6.385, além de infrações administrativas.

== Deveres e Conflitos de Interesse

- *Dever de diligência e lealdade:* Administradores devem agir no interesse da companhia e dos acionistas, sem usar o cargo em proveito próprio.
- *Dever fiduciário:* Gestores devem agir no melhor interesse dos cotistas.
- *Conflitos de interesse:* Devem ser evitados, divulgados e administrados; práticas incluem _chinese wall_ (separação de informações entre áreas), políticas de negociação pessoal e *período de silêncio* antes de divulgações.
- *Informação ao mercado:* Companhias abertas devem divulgar *fatos relevantes*, *comunicados ao mercado* e demonstrações periódicas; a divulgação simultânea e igualitária evita vantagem a poucos.

== Prevenção à Lavagem de Dinheiro (PLD/FT)

Instituições devem adotar uma *abordagem baseada em risco*:
1. *KYC (Conheça seu cliente):* Identificar e verificar clientes e beneficiários finais.
2. *Monitoramento* de operações atípicas e *pessoas expostas politicamente (PEPs)*.
3. *Comunicação ao COAF* de operações suspeitas.
4. *Treinamento* contínuo e registro das decisões.

== Proteção ao Investidor e Resolução de Conflitos

- *Suitability:* Adequação do produto ao perfil.
- *Canais de reclamação:* SAC e ouvidoria da instituição; depois, órgãos como o Banco Central, a CVM e o Procon.
- *Arbitragem e mediação:* A *Câmara de Arbitragem do Mercado (CAM)* resolve conflitos societários de companhias do Novo Mercado; a B3 possui mecanismo de ressarcimento de prejuízos a investidores em casos de falhas de intermediários.
- *Autorregulação:* A ANBIMA edita códigos de conduta e supervisiona o cumprimento por seus associados.

#armadilhas[
  1. Achar que "dica" de funcionário ou conhecido sobre uma empresa é inofensiva: pode configurar informação privilegiada.
  2. Participar de grupos que combinam compra para elevar um preço: pode ser manipulação.
  3. Não verificar a autorização de quem oferece consultoria ou gestão.
]

#checklist[
  - A CVM edita normas, fiscaliza e pune; condutas como insider trading e manipulação são ilícitos administrativos e podem ser crimes.
  - Dever fiduciário, divulgação igualitária e gestão de conflitos protegem o investidor.
  - PLD/FT, KYC e suitability são obrigações das instituições.
]

// =========================================================================
// HISTORIA E CRISES
// =========================================================================
= História do Mercado, Bolhas e Crises

== Introdução ao Tema e Visão Geral

O mercado financeiro repete padrões: euforia, alavancagem, pânico e regulação posterior. Conhecer episódios históricos ajuda a reconhecer sinais de risco e a evitar erros que parecem novos, mas são antigos.

== O Ciclo das Bolhas

Segundo o modelo de Hyman Minsky, uma bolha tem fases: *deslocamento* (uma novidade muda as expectativas), *boom* (crédito e preços crescem), *euforia* (todos acreditam que "desta vez é diferente"), *realização de lucros* (informados começam a vender) e *pânico* (queda forte e venda forçada). A alavancagem e a liquidez fácil amplificam o ciclo; quando o crédito seca, o preço despenca.

== Linha do Tempo

#tabela(
  columns: (auto, 1.3fr, 1.5fr),
  header: ([Período], [Evento], [Lição]),
  [1637], [Bolha das tulipas, na Holanda], [Preços desconectados de qualquer valor fundamental],
  [1720], [Bolha da Companhia dos Mares do Sul, Inglaterra], [Promessas sem lastro e crédito fácil atraem multidões],
  [1929], [Quebra da Bolsa de Nova York e Grande Depressão], [Alavancagem excessiva e sistema bancário frágil amplificam a crise],
  [1987], [Segunda-feira Negra, queda de mais de 20% em um dia], [Estratégias automáticas e falta de liquidez podem causar quedas abruptas],
  [1990], [Plano Collor no Brasil, com bloqueio de ativos financeiros], [Risco regulatório e de confisco existem em crises extremas],
  [1994], [Plano Real, com a URV como transição], [Estabilização exige credibilidade fiscal e monetária],
  [1999], [Adoção do câmbio flutuante e do regime de metas de inflação no Brasil], [Âncoras institucionais para a política monetária],
  [2000], [Estouro da bolha das empresas de internet], [Valuations muito acima do fluxo de caixa possível],
  [2008], [Crise do _subprime_ e quebra do Lehman Brothers], [Complexidade, alavancagem e risco sistêmico],
  [2020], [Pandemia de COVID-19; queda e forte recuperação], [Intervenções de bancos centrais mudam rapidamente a dinâmica dos preços],
)

== O Brasil: Inflação, Planos e Estabilização

Entre as décadas de 1980 e 1990, o Brasil conviveu com *hiperinflação* e vários planos econômicos que congelaram preços, trocaram a moeda e, em alguns casos, bloquearam ativos financeiros. O *Plano Real* (1994) combinou uma moeda estável, a abertura comercial e regras fiscais para reduzir a inflação, e abriu caminho para o mercado de capitais moderno. A introdução do *tripé macroeconômico* (metas de inflação, câmbio flutuante e meta fiscal) a partir de 1999 deu previsibilidade, embora o país tenha atravessado depois momentos de tensão fiscal e juros altos.

== Lições Práticas para o Investidor

1. *Alavancagem amplifica a ruína,* não apenas o ganho.
2. *Liquidez some quando mais se precisa;* mantenha reserva.
3. *Diversificação e horizonte de longo prazo* reduzem a chance de venda forçada.
4. *Promessas "diferentes desta vez"* merecem mais ceticismo, não menos.
5. *Regulação e política econômica* mudam, e podem afetar os ativos de forma inesperada; evite concentração.

#armadilhas[
  1. Extrapolar o passado recente: bolhas e crises ocorrem após longos períodos de calma.
  2. Achar que a crise terminou só porque o preço parou de cair.
  3. Esquecer que a recuperação pode ser longa e que cada crise é diferente em detalhes.
]

#checklist[
  - Bolhas seguem um padrão de crédito fácil, euforia e pânico; alavancagem e liquidez são multiplicadores.
  - A história econômica brasileira explica a importância do tripé e da estabilidade.
  - Reserva, diversificação e disciplina são as melhores defesas.
]

// =========================================================================
// ESTATISTICA PARA FINANCAS
// =========================================================================
= Estatística e Probabilidade para Finanças

== Introdução ao Tema e Visão Geral

Quase toda análise quantitativa de investimentos usa um pequeno conjunto de ideias estatísticas. Esta seção reúne o essencial e mostra suas aplicações.

== Retornos Simples e Logarítmicos

O *retorno simples* de um período é $R = P_1 / P_0 - 1$. O *retorno logarítmico* é $r = ln(P_1 / P_0)$. Os retornos logarítmicos têm uma propriedade conveniente: *somam-se ao longo do tempo*.

#exemplo(title: "Exemplo Prático — Simples vs. Logarítmico")[
  Um ativo de R\$ 100 sobe para R\$ 110 e depois cai 10%, para R\$ 99. Retornos simples: $+10\%$ e $-10\%$; o acumulado é $"1,10" times "0,90" - 1 = -"1,00"\%$ (e não zero). Em logs: $ln("1,10") = "9,53"\%$ e $ln("0,90") = -"10,54"\%$; a soma é $-"1,01"\%$, que equivale a $ln("0,99")$.
]

== Medidas Estatísticas Essenciais

- *Média:* centro da distribuição de retornos.
- *Variância e desvio-padrão ($sigma$):* dispersão dos retornos.
- *Covariância e correlação:* mostram como duas séries variam em conjunto. $ rho_(X Y) = "Cov"(X, Y) / (sigma_X sigma_Y) $
- *Anualização da volatilidade:* $sigma_("anual") = sigma_("diária") times sqrt(252)$ (252 dias úteis por ano).
- *Assimetria e curtose:* Retornos reais costumam ter *caudas pesadas* (eventos extremos mais frequentes que na normal) e podem ser assimétricos.

Na *distribuição normal*, cerca de *68%* dos valores ficam dentro de 1 desvio-padrão da média, *95%* em 2 desvios e *99,7%* em 3. Por isso o VaR de 95% usa $z = "1,645"$ (unilateral) e o de 99% usa $z = "2,326"$. Mas como os mercados têm caudas mais pesadas que a normal, eventos de "3 desvios" ocorrem mais do que o previsto.

== Regressão e Beta

A *regressão linear* relaciona o retorno de um ativo ($R_a$) ao retorno do mercado ($R_m$):
$ R_a = alpha + beta times R_m + epsilon $
O *beta* é a inclinação da reta e é calculado por $beta = "Cov"(R_a, R_m) / "Var"(R_m)$; o *alfa* é o intercepto (retorno em excesso); e o *$R^2$* mede quanto da variação do ativo é explicada pelo mercado.

#exemplo(title: "Exemplo Prático — Estimando o Beta")[
  Retornos de cinco períodos, em %: mercado = (2, −1, 3, 0, 1); ativo = (3, −2, 5, 0, 2). Médias: mercado 1,0 e ativo 1,6. A soma dos produtos dos desvios é 17,0 e a soma dos quadrados dos desvios do mercado é 10,0:
  $ beta = 17 / 10 = "1,70" $
  A correlação é de aproximadamente $17 / sqrt(10 times "29,2") approx "0,995"$. O ativo é *1,7 vez mais sensível* que o mercado e quase perfeitamente correlacionado a ele nesta amostra.
]

== Simulação de Monte Carlo

A *simulação de Monte Carlo* gera milhares de trajetórias aleatórias de preços (por exemplo, a partir da média e da volatilidade estimadas) para estimar distribuições de resultado, como probabilidade de atingir uma meta de aposentadoria ou o VaR de uma carteira. É útil, mas depende das premissas do modelo.

== Cuidados com Dados e Modelos

- *Correlação não é causalidade.*
- *Viés de sobrevivência:* Analisar apenas fundos ou empresas que sobreviveram superestima os retornos.
- *Overfitting e data snooping:* Testar muitas estratégias nos mesmos dados até uma "funcionar" produz falsos positivos; valide fora da amostra.
- *Amostras curtas* geram estimativas instáveis de média, beta e correlação.

#armadilhas[
  1. Tomar a volatilidade histórica como garantia da futura.
  2. Usar a normal para estimar riscos de eventos extremos.
  3. Confiar em backtests sem custos, liquidez e validação fora da amostra.
]

#checklist[
  - Retornos logarítmicos somam; volatilidade anualiza-se por $sqrt(252)$.
  - Beta = Cov(ativo, mercado) ÷ Var(mercado); correlação mede a força da relação.
  - Caudas pesadas, viés de sobrevivência e overfitting são os maiores erros ao usar estatística em finanças.
]

= Próximos Passos nos Estudos Financeiros

== Como Consolidar Essa Base Antes de Avançar

Dominar os capítulos anteriores significa possuir o vocabulário e o raciocínio lógico essenciais para conversar com clareza sobre juros, inflação, sistema financeiro, produtos de renda fixa e variável, crédito, câmbio, derivativos e demonstrativos contábeis.

Antes de avançar no futuro para temas intermediários e avançados — como a modelagem financeira em planilha, a especialização em uma área do mercado e as certificações profissionais —, vale seguir uma rotina simples de consolidação:

1. *Prática numérica periódica:* Refazer à mão ou em planilha cálculos simples de juros compostos, taxa real, equivalência de taxas, comparação entre títulos isentos e tributados e margens de DRE.
2. *Leitura ativa do noticiário econômico:* Ao ler uma notícia sobre decisão do Copom, divulgação do IPCA, movimento do dólar ou resultado trimestral de uma empresa listada na B3, identificar quais conceitos dos capítulos anteriores explicam aquele evento.
3. *Análise de demonstrativos reais:* Baixar a DRE, o Balanço Patrimonial e a DFC de uma empresa aberta na B3 e identificar linha a linha a receita líquida, o EBITDA, o lucro líquido, a dívida líquida e a geração de caixa operacional.
4. *Construção gradual de repertório:* Somente depois que a leitura dos três demonstrativos e a lógica de risco, retorno e valor do dinheiro no tempo estiverem naturais, dar o próximo passo rumo à especialização e à prática profissional.


== Plano de Estudos Sugerido (29 Semanas)

#tabela(
  columns: (auto, 1fr, 1.4fr),
  header: ([Semanas], [Tema], [Atividade prática]),
  [1 a 2], [Juros compostos, taxas e inflação (Cap. 1)], [Refazer os exemplos e resolver os exercícios em planilha],
  [3], [Sistema Financeiro Nacional (Cap. 2)], [Montar um mapa mental de quem regula e fiscaliza o quê],
  [4 a 6], [Renda fixa (Cap. 3)], [Simular no site do Tesouro Direto e comparar CDB × LCI com a tabela de equivalência],
  [7 a 8], [Renda variável (Cap. 4)], [Calcular P/L, P/VP e dividend yield de três empresas do mesmo setor],
  [9], [Crédito, câmbio e derivativos (Cap. 5)], [Acompanhar a cotação do dólar e relacionar com notícias],
  [10 a 11], [Demonstrações financeiras (Cap. 6)], [Ler a DRE, o balanço e a DFC de uma empresa listada],
  [12], [Fundos e previdência (Cap. 7)], [Comparar a lâmina e as taxas de dois fundos; simular PGBL × VGBL],
  [13], [Matemática financeira aplicada (Cap. 8)], [Simular Price × SAC em planilha; calcular VPL e TIR de um projeto],
  [14], [Macroeconomia (Cap. 9)], [Acompanhar o Boletim Focus e relacionar com a curva de juros],
  [15 a 16], [Análise fundamentalista (Cap. 10)], [Montar um FCD simples de uma empresa e comparar com os múltiplos],
  [17], [Gestão de carteira (Cap. 11)], [Montar sua alocação estratégica e simular rebalanceamentos],
  [18], [Análise técnica e operações (Cap. 12)], [Praticar leitura de gráficos em conta simulada; definir regras de risco],
  [19], [Exterior, cripto e tributação (Caps. 13 e 14)], [Revisar o quadro tributário e preencher um rascunho de apuração],
  [20], [Planejamento financeiro (Cap. 15)], [Montar seu plano financeiro e a alocação-alvo],
  [21 a 22], [Derivativos em profundidade (Cap. 16)], [Precificar opções e montar estratégias em simulador],
  [23], [Finanças corporativas (Cap. 17)], [Calcular o WACC e analisar um IPO recente],
  [24], [Bancos e gestão de riscos (Caps. 18 e 19)], [Analisar indicadores de um banco; calcular o VaR de uma carteira],
  [25 a 26], [Demonstrações e renda fixa avançada (Caps. 20 e 21)], [Fazer análise Dupont e calcular duration de um título],
  [27], [Microestrutura, imóveis e commodities (Caps. 22 e 23)], [Comparar três FIIs pelo cap rate, P/VP e vacância],
  [28], [Regulação, história e estatística (Caps. 24 a 26)], [Ler uma decisão da CVM; estimar o beta de uma ação],
  [29], [Revisão geral], [Refazer os exercícios sem consulta e conferir o gabarito],
)

== Onde Buscar Informação Confiável

- *Banco Central do Brasil:* Selic, Copom, Relatório Focus e normas do sistema financeiro.
- *IBGE:* IPCA, PIB e demais indicadores econômicos.
- *Tesouro Direto / Tesouro Nacional:* Preços, taxas e regras dos títulos públicos.
- *CVM:* Formulários e demonstrações financeiras de companhias abertas, e orientações ao investidor.
- *B3:* Cotações, índices, calendário de proventos e regras de negociação.
- *Sites de relações com investidores (RI) das empresas:* Releases de resultados, apresentações e demonstrações completas.

== Certificações Introdutórias

Para quem quer trabalhar no mercado, as certificações mais comuns de entrada são a *CPA-10* e a *CPA-20* (ANBIMA), exigidas para atendimento e comercialização de produtos de investimento em bancos. Para atuar como assessor de investimentos, o caminho tradicional passa pela certificação *ANCORD*. Os requisitos mudam; confira sempre nos sites oficiais.

#checklist[
  - Base sólida não é decorar siglas, mas entender a lógica econômica e contábil por trás de cada instrumento.
  - Prática constante com exemplos numéricos, leitura de resultados reais e disciplina de revisão garantem transição segura para etapas futuras.
]


// =========================================================================
// EXERCICIOS
// =========================================================================
= Exercícios de Fixação

Tente resolver cada exercício antes de consultar o gabarito no capítulo seguinte. Use calculadora ou planilha e mantenha 2 casas decimais.

== Capítulo 1 — Matemática Financeira

1. Qual o valor futuro de *R\$ 5.000* aplicados a *14% ao ano* durante *3 anos* em juros compostos?
2. Quanto vale hoje (valor presente) um recebimento de *R\$ 20.000* daqui a *3 anos*, com taxa de desconto de *8% ao ano*?
3. Qual a taxa mensal equivalente a *18% ao ano*?
4. Um título rende *9% ao ano* e a inflação é de *4% ao ano*. Qual a taxa real?
5. Você aporta *R\$ 300 por mês* durante *60 meses* a *1% ao mês*. Qual o valor acumulado e quanto desse total veio de juros?

== Capítulo 2 — Sistema Financeiro Nacional

6. Qual órgão normativo e qual entidade supervisora cuidam da previdência complementar *fechada* (fundos de pensão)?
7. Quem fiscaliza fundos de investimento e ofertas públicas de ações?
8. Explique a diferença entre um órgão normativo e uma entidade supervisora, com um exemplo de cada.

== Capítulo 3 — Renda Fixa

9. Um título prefixado zero cupom com valor de face de R\$ 1.000 vence em 2 anos. Calcule o preço a 10% a.a. e a 12% a.a. Qual a variação percentual?
10. Compare um CDB de *108% do CDI* com uma LCI de *92% do CDI* para um prazo de 400 dias. Qual rende mais, líquido de IR?
11. Uma debênture comum tem cobertura do FGC? E um CDB de banco?

== Capítulo 4 — Renda Variável

12. Uma ação custa R\$ 30, com lucro por ação de R\$ 2,50, patrimônio por ação de R\$ 20 e dividendos de R\$ 1,20 em 12 meses. Calcule P/L, P/VP, dividend yield e ROE.
13. Você tem 100 ações a R\$ 80 e ocorre um desdobramento de 1 para 4. Quantas ações terá, a que preço, e qual o valor total da posição?

== Capítulo 5 — Crédito, Câmbio e Derivativos

14. Você compra uma Call com strike de R\$ 30 e prêmio de R\$ 2. Qual o resultado por ação se o papel for a R\$ 35 e a R\$ 27 no vencimento?
15. Uma importadora paga insumos em dólar e vende em reais. O dólar sobe. O que acontece com a margem? Que instrumento poderia protegê-la?
16. Diferencie aval de alienação fiduciária.

== Capítulo 6 — Leitura de Empresas

17. Uma empresa tem Receita Líquida de R\$ 2.000 mil, CMV de R\$ 1.200 mil, despesas operacionais de R\$ 400 mil, depreciação de R\$ 100 mil, resultado financeiro de −R\$ 60 mil e IR/CSLL de R\$ 60 mil. Calcule Lucro Bruto, EBITDA, EBIT, LAIR, Lucro Líquido e as margens bruta, EBITDA e líquida.
18. Uma empresa tem caixa de R\$ 80 mil, dívida bruta de R\$ 500 mil, EBITDA de R\$ 280 mil, ativo circulante de R\$ 600 mil e passivo circulante de R\$ 400 mil. Calcule dívida líquida, dívida líquida/EBITDA e liquidez corrente.

// =========================================================================
// GABARITO
// =========================================================================

== Capítulo 7 — Fundos e Previdência

19. Um fundo cobra 2% ao ano de administração. Você aplica R\$ 100.000 por 20 anos; o retorno líquido do fundo é de 8% ao ano, contra 10% de um fundo sem custo. Qual a diferença final?
20. Um fundo de renda fixa de longo prazo rendeu R\$ 800 no semestre. Quanto é retido pelo come-cotas?
21. Explique a diferença de tributação entre PGBL e VGBL.

== Capítulo 8 — Matemática Financeira Aplicada

22. Financiamento de R\$ 10.000 em 4 parcelas a 2% ao mês. Calcule a parcela da Price e a primeira parcela do SAC. Qual sistema paga mais no total?
23. Um projeto custa R\$ 10.000 e retorna R\$ 4.000, R\$ 4.500 e R\$ 5.000 nos anos 1 a 3. Com taxa mínima de 10% ao ano, calcule o VPL e diga se vale a pena. Quanto é o payback simples?
24. Qual a taxa anual equivalente a 10% ao mês?

== Capítulo 9 — Macroeconomia

25. Escreva o PIB pela ótica da despesa e identifique cada componente.
26. A Selic sobe. O que tende a acontecer com o preço de um título prefixado longo? E com o custo do crédito?
27. Qual a diferença entre resultado primário e nominal?

== Capítulo 10 — Análise Fundamentalista

28. Empresa com valor de mercado de R\$ 1.200 mil, dívida líquida de R\$ 300 mil e EBITDA de R\$ 200 mil: qual o EV/EBITDA?
29. Dividendo esperado de R\$ 3,00, retorno exigido de 15% e crescimento de 5%: qual o valor da ação pelo modelo de Gordon?
30. Calcule o retorno exigido pelo CAPM com taxa livre de risco de 10%, beta de 0,8 e prêmio de risco de mercado de 6%.

== Capítulo 11 — Gestão de Carteira

31. Uma carteira rende 14% ao ano com volatilidade de 15%; a taxa livre de risco é 10%. Qual o índice de Sharpe?
32. Quanto é preciso ganhar para recuperar uma perda de 20%? E de 50%?
33. Explique por que a correlação menor entre dois ativos reduz o risco da carteira.

== Capítulo 12 — Análise Técnica e Operações

34. Capital de R\$ 50.000, risco de 1% por operação, compra a R\$ 20,00 com stop em R\$ 19,00 e alvo de R\$ 22,00. Qual o tamanho da posição e a relação risco/retorno?
35. Calcule a média móvel simples de 3 dias para os fechamentos 10, 12, 11, 13 e 14.

== Capítulo 13 — Exterior e Criptoativos

36. Uma ação sobe 10% em dólares e o dólar cai 8% frente ao real. Qual o retorno em reais?

== Capítulo 14 — Tributação

37. Em um mês, você vendeu R\$ 35.000 em ações com lucro de R\$ 5.000 (swing trade). Quanto de IR é devido? E se as vendas fossem de R\$ 18.000, com lucro de R\$ 3.000?

== Capítulo 15 — Planejamento

38. Para uma renda de R\$ 6.000 por mês mantendo o patrimônio, com retorno real de 4% ao ano, qual o patrimônio necessário?
39. Alguém promete 5% ao mês garantidos. Qual a taxa anual equivalente? Isso é plausível?


== Capítulos 16 a 26 — Parte Avançada

40. Calcule o PU do DI futuro com 126 dias úteis até o vencimento e taxa de 12,50% ao ano.
41. Trava de alta: compra de Call (strike R\$ 28, prêmio R\$ 3,00) e venda de Call (strike R\$ 32, prêmio R\$ 1,20). Calcule custo, perda máxima, ganho máximo e ponto de equilíbrio.
42. Com Call = R\$ 2,17, ação = R\$ 30, strike = R\$ 30, juros de 10% ao ano e 3 meses, use a paridade put-call para achar a Put (em juros contínuos).
43. Capital próprio de R\$ 600 mil com $k_e$ = 17,2% e dívida de R\$ 400 mil a 12% com IR de 34%: qual o WACC?
44. Por que a dívida pode reduzir o custo de capital? Qual o limite desse efeito?
45. Um banco tem PR de R\$ 12.000 milhões e RWA de R\$ 90.000 milhões. Qual o índice de Basileia?
46. PD = 3%, LGD = 60%, EAD = R\$ 100.000. Qual a perda esperada?
47. Carteira de R\$ 2.000.000 com volatilidade anual de 20%. Calcule o VaR paramétrico de 95% em 1 dia.
48. Margem líquida de 6%, giro do ativo de 1,5 e alavancagem de 2. Qual o ROE (Dupont)?
49. PMR = 50 dias, PME = 40 dias e PMP = 30 dias. Qual o ciclo financeiro?
50. Prefixado a 12,00% e IPCA+ a 6,00% no mesmo prazo. Qual a inflação implícita?
51. Duration modificada de 2,44; o yield sobe 1 ponto percentual. Qual a variação aproximada do preço?
52. Explique por que a data ex reduz o preço da ação.
53. Aluguel anual de R\$ 480.000 sobre um imóvel de R\$ 6.000.000. Qual o cap rate?
54. Dê dois exemplos de condutas ilícitas no mercado de valores mobiliários.
55. Retornos (em %): mercado = (2, −1, 3, 0, 1) e ativo = (3, −2, 5, 0, 2). Qual o beta do ativo?
56. Calcule o retorno logarítmico de um ativo que sobe de R\$ 100 para R\$ 120.

= Gabarito Comentado

== Capítulo 1

1. $"VF" = 5.000 times ("1,14")^3 = "R$" "7.407,72"$.
2. $"VP" = 20.000 / ("1,08")^3 = "R$" "15.876,64"$.
3. $i_m = ("1,18")^(1/12) - 1 approx "1,39"\%$ ao mês. Atenção: $18\% / 12 = "1,5"\%$ está *errado*.
4. $"1,09" / "1,04" - 1 approx "4,81"\%$ ao ano.
5. $"VF" = 300 times (("1,01")^(60) - 1) / "0,01" approx "R$" "24.500,90"$. Aportado: $300 times 60 = "R$" 18.000$; juros: *R\$ 6.500,90*.

== Capítulo 2

6. Normativo: *CNPC*. Supervisor: *PREVIC*.
7. A *CVM*.
8. O órgão normativo *cria as regras* gerais (ex.: o CMN define a meta de inflação); a entidade supervisora *fiscaliza o cumprimento* e a saúde das instituições (ex.: o BCB fiscaliza os bancos).

== Capítulo 3

9. A 10%: $1.000 / "1,1"^2 approx "R$" "826,45"$. A 12%: $1.000 / "1,12"^2 approx "R$" "797,19"$. Variação: *−3,54%*.
10. Para 400 dias, o IR é de 17,5%. CDB líquido: $108\% times "0,825" = "89,1"\%$ do CDI. A LCI isenta (emitida até 2026) paga *92% do CDI*, portanto a *LCI rende mais* (desconsiderando riscos e liquidez); na conta exata, o empate está em 90,2%. Com retenção de 5%, o empate sobe a 94,7%, e o CDB rende mais.
11. Debênture: *não*. CDB de banco: *sim*, até R\$ 250 mil por CPF e por conglomerado (respeitado o teto global do FGC).

== Capítulo 4

12. P/L = 12; P/VP = 1,5; dividend yield = 4%; ROE = 12,5%.
13. Passa a ter *400 ações* a *R\$ 20* cada. O valor total continua *R\$ 8.000* (nada muda no patrimônio).

== Capítulo 5

14. A R\$ 35: $35 - 30 - 2 = "R$" "3,00"$ de lucro por ação. A R\$ 27: não exerce, perde o prêmio de *R\$ 2,00*.
15. A margem *diminui*, pois os custos em dólar sobem e a receita em reais não acompanha. Pode se proteger comprando *dólar futuro*, usando *opções de compra de dólar* ou um *swap*.
16. *Aval* é garantia *pessoal* (fidejussória) em títulos de crédito: um terceiro se compromete a pagar se o devedor falhar. *Alienação fiduciária* é garantia *real*: o bem (imóvel, veículo) fica vinculado à dívida e pode ser retomado em caso de inadimplência.

== Capítulo 6

17. Lucro Bruto = 2.000 − 1.200 = *R\$ 800 mil* (margem bruta 40%). EBITDA = 800 − 400 = *R\$ 400 mil* (20%). EBIT = 400 − 100 = *R\$ 300 mil*. LAIR = 300 − 60 = *R\$ 240 mil*. Lucro Líquido = 240 − 60 = *R\$ 180 mil* (margem líquida 9%).
18. Dívida líquida = 500 − 80 = *R\$ 420 mil*. Dívida líquida/EBITDA = 420 ÷ 280 = *1,5x*. Liquidez corrente = 600 ÷ 400 = *1,5*.

// =========================================================================
// FORMULAS E GLOSSARIO
// =========================================================================

== Capítulo 7

19. Fundo sem custo: $100.000 times ("1,10")^(20) approx "R$" "672.749,99"$. Fundo com taxa: $100.000 times ("1,08")^(20) approx "R$" "466.095,71"$. Diferença: *R\$ 206.654,28*.
20. $15\% times 800 = "R$" 120$ retidos em forma de cotas.
21. No *PGBL*, o IR incide sobre o *valor total* resgatado (aportes e rendimentos), mas os aportes são dedutíveis até 12% da renda bruta anual. No *VGBL*, o IR incide só sobre os *rendimentos*, e não há dedução dos aportes.

== Capítulo 8

22. Price: $"PMT" approx "R$" "2.626,24"$ (total R\$ 10.504,95). SAC: primeira parcela R\$ 2.700,00 (total R\$ 10.500,00). A Price paga um pouco mais no total.
23. $"VPL" approx "R$" "1.111,95"$ (positivo: vale a pena); TIR de cerca de 15,98% ao ano. Payback simples de aproximadamente *2,3 anos*.
24. $("1,10")^(12) - 1 approx "213,84"\%$ ao ano.

== Capítulo 9

25. $"PIB" = C + I + G + (X - M)$: consumo das famílias, investimento, gastos do governo, exportações menos importações.
26. O preço do prefixado longo *cai* (juros de mercado mais altos) e o crédito fica *mais caro*, desacelerando consumo e investimento.
27. O *primário* exclui os juros da dívida; o *nominal* os inclui.

== Capítulo 10

28. $"EV" = 1.200 + 300 = 1.500$; $"EV/EBITDA" = 1.500 / 200 = "7,5"$ vezes.
29. $P = 3 / ("0,15" - "0,05") = "R$" "30,00"$.
30. $k = 10\% + "0,8" times 6\% = "14,8"\%$.

== Capítulo 11

31. $"Sharpe" = (14 - 10) / 15 approx "0,27"$.
32. Perda de 20%: ganho de *25%* ($1 / "0,8" - 1$). Perda de 50%: ganho de *100%*.
33. Quando os ativos não se movem exatamente juntos, as oscilações de um compensam parcialmente as do outro; o retorno é a média ponderada, mas a volatilidade da carteira fica menor que a média ponderada das volatilidades.

== Capítulo 12

34. Risco por operação: R\$ 500; risco por ação: R\$ 1,00; posição de *500 ações*. Ganho potencial: $500 times 2 = "R$" 1.000$; relação risco/retorno de *1 para 2*.
35. $(11 + 13 + 14) / 3 approx "12,67"$.

== Capítulo 13

36. $("1,10" times "0,92") - 1 = "1,2"\%$.

== Capítulo 14

37. Vendas de R\$ 35.000 (acima de R\$ 20 mil): IR = $15\% times 5.000 = "R$" 750$ (antes de eventual compensação de prejuízos). Vendas de R\$ 18.000: *isento*, sem DARF.

== Capítulo 15

38. $72.000 / "0,04" = "R$" 1.800.000$.
39. $("1,05")^(12) - 1 approx "79,59"\%$ ao ano. Não é plausível como retorno *garantido*: nenhum investimento seguro e legítimo paga isso. Provável fraude.


== Capítulos 16 a 26

40. $"PU" = 100.000 / ("1,125")^(126 / 252) = 100.000 / sqrt("1,125") approx "94.280,90"$.
41. Custo = $"3,00" - "1,20" = "R$" "1,80"$; perda máxima = *R\$ 1,80*; ganho máximo = $(32 - 28) - "1,80" = "R$" "2,20"$; equilíbrio = $28 + "1,80" = "R$" "29,80"$.
42. $P = C - S + K e^(-r T) = "2,17" - 30 + 30 e^(-"0,025") approx "R$" "1,43"$.
43. $"WACC" = "0,60" times "17,2"\% + "0,40" times 12\% times (1 - "0,34") approx "13,49"\%$.
44. Os juros são dedutíveis do IR (escudo fiscal), o que torna a dívida mais barata que o capital próprio. O limite é o aumento do risco de insolvência e dos custos de dificuldades financeiras, que elevam o custo de ambas as fontes.
45. $12.000 / 90.000 approx "13,33"\%$.
46. $"0,03" times "0,60" times 100.000 = "R$" 1.800$.
47. Volatilidade diária $= 20\% / sqrt(252) approx "1,26"\%$; $"VaR" = "1,645" times "1,26"\% times 2.000.000 approx "R$" 41.450$.
48. $"ROE" = 6\% times "1,5" times 2 = 18\%$.
49. Ciclo financeiro $= 50 + 40 - 30 = 60$ dias.
50. $"1,12" / "1,06" - 1 approx "5,66"\%$.
51. Aproximadamente *−2,44%* (a convexidade reduz levemente a perda).
52. Na data ex, quem compra a ação *não tem direito* ao provento já declarado; como o dinheiro sai do caixa da empresa, o preço tende a cair em torno do valor do provento.
53. $480.000 / 6.000.000 = 8\%$.
54. Por exemplo: uso de informação privilegiada (_insider trading_) e manipulação de mercado (como _pump and dump_).
55. $beta = "Cov" / "Var" = 17 / 10 = "1,70"$.
56. $ln(120 / 100) = ln("1,20") approx "18,23"\%$.

= Fórmulas e Glossário

== Resumo de Fórmulas

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Valor futuro], [$"VF" = "VP" times (1 + i)^n$],
  [Valor presente], [$"VP" = "VF" / (1 + i)^n$],
  [Taxa real (Fisher)], [$1 + r_"real" = (1 + r_"nominal") / (1 + pi)$],
  [Taxa mensal para anual], [$i_a = (1 + i_m)^(12) - 1$],
  [Taxa anual para mensal], [$i_m = (1 + i_a)^(1/12) - 1$],
  [Série de aportes], [$"VF" = "PMT" times ((1 + i)^n - 1) / i$],
  [Taxa líquida de IR], [$"líquida" = "bruta" times (1 - "alíquota")$],
  [Dívida líquida], [$"Dívida bruta" - "Caixa e equivalentes"$],
  [ROE], [$"Lucro líquido" / "Patrimônio líquido"$],
)


== Fórmulas Complementares

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Parcela da Tabela Price], [$"PMT" = "PV" times i / (1 - (1 + i)^(-n))$],
  [VPL], [$"VPL" = -"Investimento" + sum "Fluxo"_t / (1 + i)^t$],
  [Modelo de Gordon], [$P = D_1 / (k - g)$],
  [CAPM], [$k = r_f + beta times (r_m - r_f)$],
  [Valor terminal (FCD)], [$"VT" = ("FC"_n times (1 + g)) / ("WACC" - g)$],
  [Índice de Sharpe], [$(R_p - R_f) / sigma_p$],
  [Risco de carteira (2 ativos)], [$sigma_p = sqrt(w_1^2 sigma_1^2 + w_2^2 sigma_2^2 + 2 w_1 w_2 rho sigma_1 sigma_2)$],
  [PIB (despesa)], [$C + I + G + (X - M)$],
  [Ganho para recuperar uma perda $p$], [$1 / (1 - p) - 1$],
)


=== Fórmulas da Parte Avançada

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [PU do DI futuro], [$"PU" = 100.000 / (1 + i)^("du" / 252)$],
  [Futuro do dólar (paridade)], [$F = S times (1 + r_("BRL")) / (1 + r_("USD"))$],
  [Paridade put-call], [$C - P = S - K e^(-r T)$],
  [Call (Black-Scholes)], [$C = S N(d_1) - K e^(-r T) N(d_2)$],
  [WACC], [$E / (E + D) times k_e + D / (E + D) times k_d (1 - t)$],
  [Perda esperada], [$"PD" times "LGD" times "EAD"$],
  [Índice de Basileia], [$"PR" / "RWA"$],
  [VaR paramétrico], [$z times sigma_("diária") times "Valor da carteira"$],
  [Dupont], [$"ROE" = "Margem" times "Giro" times "Alavancagem"$],
  [ROIC], [$"NOPAT" / "Capital investido"$],
  [Duration modificada], [$D_("Mac") / (1 + y)$],
  [Variação de preço (aprox.)], [$-D_("mod") Delta y + 1 / 2 "Conv" (Delta y)^2$],
  [Inflação implícita], [$(1 + "pré") / (1 + "real") - 1$],
  [Retorno logarítmico], [$ln(P_1 / P_0)$],
  [Beta], [$"Cov"(R_a, R_m) / "Var"(R_m)$],
)

== Glossário

- *Ativo:* Bens e direitos da empresa que geram benefício econômico futuro.
- *Benchmark:* Referência de desempenho, como CDI ou Ibovespa, usada para comparar investimentos.
- *Capex:* Investimento em bens de capital, como máquinas e instalações.
- *Carência:* Período em que o investidor não pode resgatar a aplicação.
- *Come-cotas:* Antecipação semestral de IR em fundos abertos, cobrada por redução do número de cotas.
- *Copom:* Comitê do Banco Central que define a Selic meta.
- *Custódia:* Guarda e registro dos ativos do investidor em nome dele.
- *Deságio:* Desconto sobre o valor de face ou de referência.
- *Duration:* Prazo médio ponderado dos fluxos de um título; mede a sensibilidade do preço aos juros.
- *EBITDA:* Lucro antes de juros, impostos, depreciação e amortização.
- *FGC:* Fundo Garantidor de Créditos, que protege depositantes e investidores em produtos bancários elegíveis.
- *Free float:* Parcela das ações em livre circulação no mercado.
- *Hedge:* Operação de proteção contra variações adversas de preço, taxa ou câmbio.
- *Inadimplência:* Não pagamento de uma obrigação no prazo.
- *Liquidez:* Facilidade de transformar um ativo em dinheiro sem perda relevante de valor.
- *Marcação a mercado:* Avaliação de um título pelo preço de negociação atual.
- *Nocional:* Valor de referência sobre o qual se calculam os fluxos de um derivativo.
- *Passivo:* Obrigações da empresa com terceiros.
- *Patrimônio líquido:* Diferença entre ativos e passivos; capital dos sócios.
- *Prêmio:* Preço pago pelo direito conferido por uma opção.
- *Rating:* Nota de risco de crédito atribuída a um emissor ou emissão.
- *Spread:* Diferença entre duas taxas; no crédito, entre a taxa de captação e a de empréstimo.
- *Strike:* Preço de exercício de uma opção.
- *Suitability:* Adequação de produtos ao perfil do investidor.
- *Tag along:* Direito de os minoritários venderem suas ações pelo mesmo preço do controlador na venda do controle.
- *Volatilidade:* Intensidade das oscilações do preço de um ativo.


=== Termos Adicionais

- *Alavancagem:* Uso de recursos de terceiros ou derivativos para ampliar a exposição além do capital próprio.
- *Alfa:* Retorno acima do esperado para o risco assumido.
- *Beta:* Sensibilidade de um ativo ao mercado.
- *Blockchain:* Registro distribuído e criptografado de transações, base dos criptoativos.
- *CET:* Custo Efetivo Total do crédito, incluindo juros, tarifas, seguros e impostos.
- *Correlação:* Medida de quanto dois ativos se movem juntos, de −1 a +1.
- *Cotização:* Prazo para a conversão de um aporte ou resgate em cotas de um fundo.
- *Drawdown:* Queda percentual entre um pico e o vale seguinte.
- *EV (valor da firma):* Valor de mercado das ações mais a dívida líquida.
- *Focus:* Boletim semanal do Banco Central com projeções do mercado.
- *FCD:* Fluxo de Caixa Descontado, método de valuation.
- *Moat:* Vantagem competitiva duradoura de uma empresa.
- *PGBL e VGBL:* Planos de previdência privada aberta, com regras tributárias distintas.
- *Prêmio de risco:* Retorno adicional exigido por assumir risco.
- *Resultado primário:* Receitas menos despesas do governo, sem os juros da dívida.
- *Sharpe:* Retorno excedente por unidade de risco.
- *Stablecoin:* Criptoativo desenhado para acompanhar o valor de outra moeda.
- *TIR:* Taxa que zera o valor presente líquido de um projeto.
- *VPL:* Valor Presente Líquido dos fluxos de um projeto.
- *WACC:* Custo médio ponderado de capital da empresa.

- *Ajuste diário:* Liquidação financeira diária de ganhos e perdas em contratos futuros.
- *Basileia:* Conjunto de padrões internacionais de capital e liquidez para bancos.
- *Bookbuilding:* Processo de coleta de intenções de investimento para definir o preço de uma oferta.
- *Cap rate:* Rentabilidade do aluguel líquido sobre o valor do imóvel.
- *Circuit breaker:* Suspensão automática de negociações após queda acentuada.
- *Convexidade:* Medida da curvatura da relação preço × yield de um título.
- *Covenant:* Cláusula contratual que impõe obrigações financeiras ou operacionais ao devedor.
- *Data com / data ex:* Última data com direito ao provento e primeira data sem direito.
- *Greenwashing:* Alegação exagerada ou falsa de práticas sustentáveis.
- *Insider trading:* Uso de informação privilegiada para negociar valores mobiliários.
- *Lock-up:* Período em que acionistas ficam impedidos de vender ações após uma oferta.
- *NOPAT:* Lucro operacional após impostos.
- *OPA:* Oferta Pública de Aquisição de ações.
- *PD, LGD, EAD:* Probabilidade de inadimplência, perda dado o calote e exposição no calote.
- *PU:* Preço unitário de um contrato ou título.
- *RWA:* Ativos ponderados pelo risco, usados no cálculo da Basileia.
- *Spread bid-ask:* Diferença entre o melhor preço de compra e o de venda.
- *VaR:* Valor em risco; perda máxima estimada com certo nível de confiança.
- *Yield (YTM):* Taxa interna de retorno de um título mantido até o vencimento.
