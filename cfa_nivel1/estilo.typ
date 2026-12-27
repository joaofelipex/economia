// Caixas e funções das apostilas CFA Nível I.
// Tema: azul-marinho e dourado.
#let fonte-texto = ("Libertinus Serif", "Source Serif 4")
#let fonte-titulo = ("Hanken Grotesk", "Inter", "Source Sans Pro", "Liberation Sans")
#let cor-primaria = rgb("#1f3a5f")
#let cor-escura = rgb("#0e1f38")
#let cor-destaque = rgb("#b8902f")
#let cor-suave = rgb("#f1f4f9")
#let cor-texto = rgb("#1c1f26")

// Na exportação para EPUB (epub.py) a saída é HTML: grades e blocos viram elementos com classe.
#let epub = sys.inputs.at("epub", default: "") == "sim"
#let _div(classe, corpo, ..attrs) = html.elem("div", attrs: (class: classe) + attrs.named(), corpo)

// Quadro: filete superior na cor do tipo, título em versalete espaçado, sem cantos arredondados.
#let caixa(titulo, cor, fundo, corpo) = if epub {
  _div("caixa", style: "border-top-color:" + cor.to-hex() + ";background:" + fundo.to-hex(), {
    _div("caixa-titulo", style: "color:" + cor.to-hex(), titulo)
    corpo
  })
} else { block(
  width: 100%, inset: (x: 12pt, top: 9pt, bottom: 10pt), fill: fundo,
  stroke: (top: 1.8pt + cor, bottom: 0.5pt + cor.lighten(60%)),
  above: 1.2em, below: 1.2em, breakable: true,
)[
  #block(sticky: true, below: 7pt)[#text(font: fonte-titulo, weight: "bold", fill: cor, size: 8.6pt, tracking: 0.8pt)[#upper(titulo)]]
  #corpo
] }
#let definicao(titulo, corpo) = caixa("Definição · " + titulo, rgb("#2c5282"), rgb("#f0f4fa"), corpo)
#let proposicao(titulo, corpo) = caixa("Proposição · " + titulo, rgb("#5b4b8a"), rgb("#f4f2f8"), corpo)
#let exemplo(titulo, corpo) = caixa("Exemplo · " + titulo, rgb("#2f6b5e"), rgb("#f1f6f4"), corpo)

#let atencao(corpo) = caixa("Atenção", rgb("#a4501e"), rgb("#fbf3ec"), corpo)
#let mercado(corpo) = caixa("No mercado brasileiro", rgb("#8a6a1c"), rgb("#faf6ea"), corpo)
#let prova(corpo) = caixa("Na prova", rgb("#8c2f39"), rgb("#f9eff0"), corpo)
#let calculadora(corpo) = caixa("Na calculadora (BA II Plus)", rgb("#4a5568"), rgb("#f5f6f8"), corpo)
#let resumo(corpo) = caixa("Síntese do módulo", cor-primaria, cor-suave, corpo)
#let objetivos(corpo) = caixa("O que você vai dominar", cor-primaria, cor-suave, corpo)

// Figura: caminho relativo à pasta cfa_nivel1/, sem extensão. Ex.: fig("06_renda_fixa/figuras/curva", [Legenda.])
#let fig(arquivo, legenda, largura: 92%) = figure(image(arquivo + ".svg", width: largura), caption: legenda)

// Item de questão: (q: enunciado, a:, b:, c: alternativas, r: "A" | "B" | "C", e: explicação)
#let _enunciado(n, it) = if epub {
  _div("questao", {
    _div("enunciado", [#strong[#n.] #it.q])
    for (l, x) in (("A", it.a), ("B", it.b), ("C", it.c)) { _div("alt", [#l. #x]) }
  })
} else { block(breakable: false, above: 1em, below: 0.9em)[
  #grid(columns: (1.9em, 1fr), column-gutter: 0.3em,
    text(font: fonte-titulo, weight: "bold", fill: cor-primaria)[#n.],
    [#it.q
      #v(-0.25em)
      #grid(columns: (1.5em, 1fr), row-gutter: 0.55em, [A.], it.a, [B.], it.b, [C.], it.c)])
] }
#let _gabarito(n, it, junto: false) = if epub {
  _div("gabarito", [#strong[#n. #it.r] — #it.e])
} else { block(above: 0.6em, below: 0.6em, breakable: false, sticky: junto)[
  #set text(size: 9.8pt)
  #set par(leading: 0.58em)
  #grid(columns: (3.1em, 1fr), column-gutter: 0.3em,
    text(font: fonte-titulo, weight: "bold", fill: cor-primaria)[#n. #it.r], it.e)
] }
// Questões do módulo seguidas do gabarito comentado.
#let questoes(itens) = {
  heading(level: 3)[Questões de fixação]
  for (i, it) in itens.enumerate(start: 1) { _enunciado(i, it) }
  if sys.inputs.at("cego", default: "") == "sim" { return }
  heading(level: 3)[Gabarito comentado]
  set text(size: 9.8pt)
  for (i, it) in itens.enumerate(start: 1) { _gabarito(i, it, junto: i == itens.len() - 1) }
}
#let prova-enunciados(itens, inicio: 1) = {
  // Simulado em inglês: hifenização inglesa e qualificadores sempre em itálico, como na prova.
  set text(lang: "en", region: "us")
  show emph: it => text(style: "italic", it.body)
  show regex("(?i:most likely|least likely|closest|most appropriate(ly)?|least appropriate(ly)?|most accurate(ly)?|least accurate(ly)?)"): set text(style: "italic")
  let qs = { for (i, it) in itens.enumerate(start: inicio) { _enunciado(i, it) } }
  if epub { _div("en", lang: "en", qs) } else { qs }
}
#let prova-gabarito(itens, inicio: 1) = if sys.inputs.at("cego", default: "") != "sim" { set text(size: 9.8pt); for (i, it) in itens.enumerate(start: inicio) { _gabarito(i, it) } }

// Formulário e glossário, a partir dos dados de cada parte (dados_pK.typ).
// formulas-itens: ((f: [$...$], s: [quando usar]), ...)   glossario-itens: ((en: "term", pt: [termo], s: [significado]), ...)
#let formulario(itens) = if itens.len() > 0 {
  heading(level: 2)[Formulário]
  table(columns: (1.15fr, 1.5fr), table.header([Fórmula], [Quando usar e o que significa]), ..itens.map(x => (x.f, x.s)).flatten())
}
#let glossario(itens, titulo: true) = {
  if titulo { heading(level: 2)[Glossário inglês e português] }
  let vistos = ()
  let linhas = ()
  for x in itens.sorted(key: x => lower(x.en)) {
    if lower(x.en) not in vistos { vistos.push(lower(x.en)); linhas += ([#emph(x.en)], x.pt, x.s) }
  }
  set text(size: 9.6pt)
  table(columns: (1fr, 1fr, 2fr), table.header([Inglês], [Português], [Significado]), ..linhas)
}
