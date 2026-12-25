# Guia de autoria das apostilas CFA Nível I

## Regra de originalidade (a mais importante)
O repositório é público e tem licença aberta. O currículo, os enunciados de objetivos, os exemplos, as tabelas e as questões do CFA Institute (e de cursos preparatórios) são protegidos.
- Escreva tudo com palavras próprias, a partir do conhecimento técnico de domínio público (livros-texto, normas, artigos).
- **Não copie nem traduza** objetivos oficiais, trechos, exemplos, números de exemplos ou questões. Os objetivos de cada módulo devem ser reformulados e agrupados à sua maneira.
- Use empresas fictícias e números próprios. Os títulos dos módulos e a ordem dos temas podem seguir o programa.

## Público e tom
Estudante brasileiro que fará a prova em inglês. Texto acadêmico, claro, em português do Brasil; conceito antes da fórmula; explique o porquê. Todo termo que cai na prova aparece com o inglês em itálico na primeira ocorrência: `duração modificada (#emph[modified duration])`. Sem código de programação no texto. Frases completas, sem telegrama, sem travessões em excesso, sem frases de efeito.

## Estrutura de cada `modulo_NN.typ`
```
#import "../estilo.typ": *
== Módulo N --- Título em português
#objetivos[- três a seis itens, com verbos de ação, redação própria]
=== N.1 Seção ...           (4 a 8 seções; ==== para subseção)
#definicao("termo")[...]  #proposicao("título")[...]  #exemplo("título")[conta passo a passo]
#atencao[erro comum]  #prova[como isso é cobrado, pegadinhas, IFRS versus US GAAP, sinais]  #calculadora[teclas, quando útil]
#mercado[paralelo com o Brasil, só quando ajuda; marque o que não cai na prova]
#resumo[síntese em 5 a 10 itens]
#questoes(( (q: [...], a: [...], b: [...], c: [...], r: "B", e: [...]), ... ))
```
Tamanho: 2.500 a 4.500 palavras por módulo, conforme o assunto (o checador avisa abaixo de 2.200). Cubra **todos** os itens do programa daquele módulo, no nível de profundidade do verbo (descrever, calcular, comparar). Ao menos 2 exemplos resolvidos em módulos quantitativos e 1 caso aplicado nos conceituais. Ao menos uma tabela comparativa ou figura por módulo.

**Questões:** 8 a 10 por módulo, no estilo da prova: três alternativas, uma só correta, sem "exceto", "verdadeiro/falso" ou "todas as anteriores"; use "mais provável", "menos provável", "mais adequado". Alternativas numéricas em ordem crescente; as erradas devem nascer de erros reais (sinal, base, fórmula trocada). O gabarito explica a certa **e por que as outras erram**. Equilibre A, B e C.

## Arquivo `dados_pK.typ` (um por parte)
```
#import "../estilo.typ": *
#let formulas-itens = ( (f: [$...$], s: [quando usar; símbolos]), ... )
#let glossario-itens = ( (en: "yield to maturity", pt: [rendimento até o vencimento], s: [...]), ... )   // 25 a 50 termos
#let simulado-itens = ( (q: [question in English], a: [...], b: [...], c: [...], r: "A", e: [comentário em português]), ... )
```
O simulado é **em inglês** (números com ponto decimal), questões inéditas e diferentes das do módulo; o comentário é em português. A quantidade exata está em `topicos.py`. Tópicos conceituais sem fórmulas usam `#let formulas-itens = ()`.

## `abertura.typ` (só a parte 1)
`= Título da apostila`, uma página e meia: do que trata, peso na prova, mapa dos módulos em tabela, ligações com outras apostilas, como estudar.

## Notação
$r$ taxa; $r_f$ livre de risco; $N$ períodos; $"PV"$, $"FV"$, $"PMT"$, $"NPV"$, $"IRR"$, $"YTM"$, $"EPS"$, $"ROE"$, $"WACC"$, $"FCFF"$, $"FCFE"$ (siglas em inglês, como na prova); $sigma$ desvio-padrão, $rho$ correlação, $beta$. Moeda: \$ genérico (escreva `\$`); R\$ só em quadros do Brasil.

## Typst: armadilhas
- Vírgula decimal em matemática exige aspas: `$"1,05"^2$`, `$"5%"$`. Milhar no texto: 1.000. Milhar em frações: `$"1.200" / "1,1"$`. No simulado em inglês, `$1.05^2$` é aceito.
- Várias letras em matemática vão entre aspas: `$"ROE"$`. `*` não é multiplicação: use `times`. Subscrito composto: `r_("f,t")`.
- Fração em linha fica pequena: use bloco `$ ... $` (com espaços) para fórmulas importantes.
- Escape `\$`, `\#`, `\@`, `\_`, `\*` no texto; `<` e `@` no texto também viram sintaxe. `;` logo após `]` de função deve ser `\;`.
- `+` no começo de linha vira lista numerada; `-` vira lista; `=` vira título.
- Arrays de um item precisam de vírgula final. Não use pacotes externos (`@preview`).
- Tabelas: `#table(columns: (auto, 1fr), table.header([..], [..]), [..], [..])`.

## Figuras
`<topico>/figuras/gerar_pK.py` com `figuras_base.py` (ver o cabeçalho), 1 a 2 figuras por par de módulos, onde o desenho ensina. Texto em português, números com `pt()`. No Typst: `#fig("06_renda_fixa/figuras/nome", [Legenda.])`. Abra o PNG da página e confira se nada se sobrepõe.

## Conferência (obrigatória)
1. `verificacao/<pasta>_pK.py`: recalcula **todos** os resultados numéricos (exemplos, questões, simulado) com `from base import confere, fim`. Escreva a conta de forma independente do texto; se divergir, corrija o texto.
2. `python cfa_nivel1/checar.py NN K` sem erros.
3. `python cfa_nivel1/compilar.py NN K` gera `_prova_NN_pK.pdf`; olhe ao menos 6 páginas em imagem (`pdftoppm -r 60 -png`), inclusive as com figuras, fórmulas e tabelas.
4. Releia as respostas das questões perguntando se outra alternativa também seria defensável.

Não use git, não edite arquivos fora da sua pasta (além do seu script em `verificacao/`), não altere `estilo.typ`, `modelo.typ` nem os scripts comuns: se faltar algo, relate no final.
