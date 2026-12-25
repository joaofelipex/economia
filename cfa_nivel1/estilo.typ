// Caixas e funções das apostilas CFA Nível I. Paleta e fontes vêm do livro de finanças corporativas.
#import "../livro_financas_corporativas/estilo.typ": caixa, cor-destaque, cor-escura, cor-primaria, cor-suave, cor-texto, definicao, exemplo, fonte-texto, fonte-titulo, proposicao

#let atencao(corpo) = caixa("Atenção", rgb("#ea580c"), rgb("#fff7ed"), corpo)
#let mercado(corpo) = caixa("No mercado brasileiro", rgb("#b45309"), rgb("#fffbeb"), corpo)
#let prova(corpo) = caixa("Na prova", rgb("#be123c"), rgb("#fff1f2"), corpo)
#let calculadora(corpo) = caixa("Na calculadora (BA II Plus)", rgb("#475569"), rgb("#f8fafc"), corpo)
#let resumo(corpo) = caixa("Síntese do módulo", cor-primaria, cor-suave, corpo)
#let objetivos(corpo) = caixa("O que você vai dominar", cor-primaria, cor-suave, corpo)

// Figura: caminho relativo à pasta cfa_nivel1/, sem extensão. Ex.: fig("06_renda_fixa/figuras/curva", [Legenda.])
#let fig(arquivo, legenda, largura: 92%) = figure(image(arquivo + ".svg", width: largura), caption: legenda)

// Item de questão: (q: enunciado, a:, b:, c: alternativas, r: "A" | "B" | "C", e: explicação)
#let _enunciado(n, it) = block(breakable: false, above: 1em, below: 0.9em)[
  #grid(columns: (1.9em, 1fr), column-gutter: 0.3em,
    text(font: fonte-titulo, weight: "bold", fill: cor-primaria)[#n.],
    [#it.q
      #v(-0.25em)
      #grid(columns: (1.5em, 1fr), row-gutter: 0.55em, [A.], it.a, [B.], it.b, [C.], it.c)])
]
#let _gabarito(n, it) = block(above: 0.75em, below: 0.75em)[
  #grid(columns: (3.1em, 1fr), column-gutter: 0.3em,
    text(font: fonte-titulo, weight: "bold", fill: cor-primaria)[#n. #it.r], it.e)
]
// Questões do módulo seguidas do gabarito comentado.
#let questoes(itens) = {
  heading(level: 3)[Questões de fixação]
  for (i, it) in itens.enumerate(start: 1) { _enunciado(i, it) }
  if sys.inputs.at("cego", default: "") == "sim" { return }
  heading(level: 3)[Gabarito comentado]
  set text(size: 9.8pt)
  for (i, it) in itens.enumerate(start: 1) { _gabarito(i, it) }
}
#let prova-enunciados(itens, inicio: 1) = {
  // Simulado em inglês: hifenização inglesa e qualificadores sempre em itálico, como na prova.
  set text(lang: "en", region: "us")
  show emph: it => text(style: "italic", it.body)
  show regex("(?i:most likely|least likely|closest|most appropriate(ly)?|least appropriate(ly)?|most accurate(ly)?|least accurate(ly)?)"): set text(style: "italic")
  for (i, it) in itens.enumerate(start: inicio) { _enunciado(i, it) }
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
