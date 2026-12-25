#import "estilo.typ": *
#import "01_metodos_quantitativos/dados_p1.typ" as q1
#import "01_metodos_quantitativos/dados_p2.typ" as q2
#import "02_economia/dados_p1.typ" as ec
#import "03_financas_corporativas/dados_p1.typ" as fc
#import "04_analise_demonstracoes/dados_p1.typ" as f1
#import "04_analise_demonstracoes/dados_p2.typ" as f2
#import "05_acoes/dados_p1.typ" as a1
#import "05_acoes/dados_p2.typ" as a2
#import "06_renda_fixa/dados_p1.typ" as r1
#import "06_renda_fixa/dados_p2.typ" as r2
#import "06_renda_fixa/dados_p3.typ" as r3
#import "07_derivativos/dados_p1.typ" as dv
#import "08_investimentos_alternativos/dados_p1.typ" as al
#import "09_construcao_carteiras/dados_p1.typ" as ca
#import "10_etica/dados_p1.typ" as e1
#import "10_etica/dados_p2.typ" as e2

#let sessao1 = (
  ("Ethical and Professional Standards", e1.simulado-itens + e2.simulado-itens),
  ("Quantitative Methods", q1.simulado-itens + q2.simulado-itens),
  ("Economics", ec.simulado-itens),
  ("Financial Statement Analysis", f1.simulado-itens + f2.simulado-itens),
  ("Corporate Finance", fc.simulado-itens),
)
#let sessao2 = (
  ("Equities", a1.simulado-itens + a2.simulado-itens),
  ("Fixed Income", r1.simulado-itens + r2.simulado-itens + r3.simulado-itens),
  ("Derivatives and Risk Management", dv.simulado-itens),
  ("Alternative Investments", al.simulado-itens),
  ("Portfolio Construction", ca.simulado-itens),
)
#let enunciados(sessao) = {
  let n = 1
  for (nome, itens) in sessao {
    heading(level: 3, nome)
    prova-enunciados(itens, inicio: n)
    n += itens.len()
  }
}
#let respostas(sessao) = {
  let n = 1
  for (nome, itens) in sessao {
    heading(level: 3, nome)
    prova-gabarito(itens, inicio: n)
    n += itens.len()
  }
}
#let chave(sessao) = {
  let todas = sessao.map(p => p.at(1)).flatten().map(x => x.r)
  set text(size: 9.5pt)
  table(columns: (1fr,) * 10, align: center, inset: (x: 5pt, y: 3.4pt), fill: (x, y) => if calc.odd(y) { luma(249) } else { white },
    ..todas.enumerate(start: 1).map(((i, r)) => [#text(fill: luma(110), size: 8.5pt)[#i] #text(fill: luma(20), strong(r))]))
}
#let faixas(sessao) = {
  let n = 1
  let linhas = ()
  for (nome, itens) in sessao {
    linhas += ([#nome], [#n a #(n + itens.len() - 1)], [#itens.len()], [], [])
    n += itens.len()
  }
  set text(size: 9.5pt)
  table(columns: (1fr, auto, auto, 5em, 4em), inset: (x: 7pt, y: 3.4pt), table.header([Assunto], [Questões], [Total], [Acertos], [%]), ..linhas)
}

= Simulado completo

Este simulado reproduz o formato da prova: 180 questões independentes de múltipla escolha, com três alternativas, em duas sessões de 90 questões e 135 minutos cada. A distribuição por assunto respeita as faixas de peso do programa de 2027. As questões estão em inglês, porque a prova é em inglês; os comentários estão em português. Todas as questões são originais: servem para treinar conteúdo, ritmo e leitura, e não indicam o que cairá na prova.

#strong[Como fazer.] Reserve 135 minutos para cada sessão, com um intervalo entre elas, sem consulta, com a calculadora que você levará à prova. A média é de 90 segundos por questão. Não há desconto por erro, portanto não deixe questão em branco: elimine o que puder, marque e volte se sobrar tempo.

#strong[Como corrigir.] Use primeiro a chave de respostas e preencha a tabela de acertos. Depois leia os comentários de todas as questões erradas #emph[e] das que acertou sem segurança. O CFA Institute não divulga uma nota mínima fixa; como meta de estudo, e não como previsão de aprovação, busque ao menos 70% em cada assunto e volte à apostila correspondente quando ficar abaixo disso.

== Session 1 --- 90 questions, 135 minutes
#enunciados(sessao1)
== Session 2 --- 90 questions, 135 minutes
#enunciados(sessao2)
== Chave de respostas e desempenho
=== Sessão 1
#chave(sessao1)
#faixas(sessao1)
=== Sessão 2
#chave(sessao2)
#faixas(sessao2)
== Gabarito comentado da sessão 1
#respostas(sessao1)
== Gabarito comentado da sessão 2
#respostas(sessao2)
