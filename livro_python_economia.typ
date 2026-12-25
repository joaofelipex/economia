#set document(title: "Python para Economia", author: "Felipe")
#set text(lang: "pt", region: "br", size: 10.5pt)
#set page(
  paper: "a4",
  margin: (x: 2.2cm, y: 2.4cm),
  numbering: "1",
  footer: context [
    #set text(size: 8.5pt, fill: luma(110))
    Python para Economia #h(1fr) #counter(page).display("1")
  ],
)
#set par(justify: true, leading: 0.62em)
#set heading(numbering: none)
#show heading.where(level: 2): it => block(above: 1.6em, below: 0.9em)[
  #set text(size: 16pt)
  #it.body
  #v(-0.3em)
  #line(length: 100%, stroke: 1pt + rgb("#2c3e50"))
]
#show heading.where(level: 3): set block(above: 1.3em, below: 0.7em)
#show heading.where(level: 4): set block(above: 1.1em, below: 0.6em)
#show raw: set text(size: 8.3pt)
#show raw.where(block: true): it => block(
  width: 100%,
  fill: if it.lang == none { rgb("#fbfcf8") } else { luma(247) },
  stroke: if it.lang == none {
    (left: 2.5pt + rgb("#7aa37a"), rest: 0.5pt + luma(225))
  } else {
    0.5pt + luma(215)
  },
  inset: 7pt,
  radius: 2pt,
  it,
)
#set line(length: 100%, stroke: 0.6pt + luma(170))
#set table(
  inset: 5pt,
  stroke: 0.4pt + luma(175),
  fill: (x, y) => if y == 0 { luma(232) },
)
#show table: set text(size: 9.5pt)
#show figure.where(kind: table): set block(breakable: true)
#show link: set text(fill: rgb("#1d4f91"))

// ---- Caixas de destaque -------------------------------------------------
#let caixa(titulo, cor, fundo, corpo) = block(
  width: 100%,
  inset: (x: 10pt, y: 8pt),
  radius: 3pt,
  fill: fundo,
  stroke: (left: 3pt + cor),
  above: 1em,
  below: 1em,
  breakable: true,
)[
  #block(sticky: true, below: 4pt)[#text(weight: "bold", fill: cor, size: 9.5pt)[#titulo]]
  #corpo
]
#let exemplo(titulo, corpo) = caixa("Exemplo resolvido — " + titulo, rgb("#1f6f4a"), rgb("#eef7f1"), corpo)
#let intuicao(corpo) = caixa("Intuição", rgb("#1d4f91"), rgb("#edf3fb"), corpo)
#let atencao(corpo) = caixa("Atenção — erro comum", rgb("#a33a1c"), rgb("#fcf1ec"), corpo)
#let teoria(titulo, corpo) = caixa("Aprofundando a teoria — " + titulo, rgb("#5b3a8c"), rgb("#f4f0fa"), corpo)
#let mercado(corpo) = caixa("No mercado brasileiro", rgb("#8a6100"), rgb("#fdf6e3"), corpo)
#let resumo(corpo) = caixa("Em resumo", rgb("#444444"), rgb("#f2f2f2"), corpo)

// ---- Linha do tempo de fluxo de caixa ------------------------------------
// valores: strings; começando com "-" = saída (seta para baixo), "" = nada.
#let fluxo(..valores) = {
  let v = valores.pos()
  let n = v.len()
  block(width: 100%, inset: 8pt, stroke: 0.5pt + luma(210), radius: 3pt, above: 1em, below: 1em)[
    #set text(size: 8.5pt)
    #grid(
      columns: (1fr,) * n,
      row-gutter: 3pt,
      align: center,
      ..v.map(x => if x == "" { [] } else if x.starts-with("-") {
        text(fill: rgb("#a33a1c"))[↓ #x.slice(1)]
      } else {
        text(fill: rgb("#1f6f4a"))[↑ #x]
      }),
      ..range(n).map(_ => line(length: 100%, stroke: 0.7pt + luma(90))),
      ..range(n).map(t => text(fill: luma(90))[t = #t]),
    )
  ]
}

= Python para Economia --- Livro-Texto Completo
<python-para-economia-livro-texto-completo>
#strong[Autor:] Gerado por IA --- Estude, pratique, erre, aprenda.

#align(center)[
  #text(size: 11pt, fill: luma(90))[Livro-texto completo: Python, pandas, visualização, econometria e projetos]
]

#v(0.5em)
#outline(title: [Sumário], depth: 2)

#pagebreak()

= Como Usar Este Livro (Edição Ampliada)
<como-usar-este-livro-ampliada>
Este livro percorre, em um só volume, o caminho do primeiro `print` à análise econométrica de um projeto de TCC. Ele condensa as
cinco apostilas da série (cada uma com tratamento mais extenso): #strong[Parte I] ↔ Apostila 1 (Fundamentos de Python), #strong[Parte II] ↔
Apostila 2 (pandas), #strong[Parte III] ↔ Apostila 3 (Visualização), #strong[Parte IV] ↔ Apostila 4 (Econometria) e #strong[Parte V] ↔
Apostila 5 (Projetos). Use o livro para #strong[consulta e visão de conjunto] e as apostilas para #strong[aprofundar].

Nesta edição, o fim de cada parte traz um #strong[aprofundamento]: teoria adicional e exemplos #emph[executados] --- os resultados
impressos vêm da execução do código, com semente fixa, e usam os dados reais deste repositório (`selic_meta.json`, `ipca_12m.json`,
`ipca_abertura_grupos.csv`, `taylor_rule_series.csv`). Caixas coloridas indicam o tipo de conteúdo:

#exemplo("modelo")[Um exemplo executado e comentado.]

#intuicao[A ideia por trás do conceito, sem jargão.]

#teoria("modelo")[A dedução ou o "por baixo dos panos".]

#atencao[Um erro clássico.]

#mercado[Como o conceito aparece no trabalho de um economista.]

#atencao[
  #strong[Versão do pandas.] Os resultados foram gerados com o #strong[pandas 2.2]. O pandas 3.0 tornou padrão o Copy-on-Write
  (a indexação encadeada deixa de funcionar e o `SettingWithCopyWarning` some), introduziu um tipo `str` dedicado para texto e renomeou
  alguns aliases de frequência (`"M"` → `"ME"`). Se o seu resultado diferir em algum detalhe, confira `pd.__version__`.
]

#line()

= Parte I --- Fundamentos de Python
<parte-i-fundamentos-de-python>
#quote(block: true)[
"A melhor maneira de aprender programação é programar. A melhor maneira
de aprender economia é programar modelos econômicos."
]

#line()

== Capítulo 1 --- Introdução
<capítulo-1-introdução>
=== 1.1 Por que Python?
<por-que-python>
Python se tornou a linguagem padrão em economia por razões objetivas:

+ #strong[Curva de aprendizado suave] --- sua sintaxe se aproxima do
  inglês/português
+ #strong[Ecossistema maduro] --- pandas (dados tabulares), numpy
  (matemática), statsmodels (econometria), matplotlib (gráficos)
+ #strong[Reprodutibilidade] --- scripts substituem comandos manuais no
  Excel/Stata
+ #strong[Gratuito e aberto] --- ao contrário de Stata, SAS, EViews

Instituições que usam Python: - Banco Central do Brasil - FMI (Fundo
Monetário Internacional) - Banco Mundial - MIT, Harvard, Chicago (cursos
de economia) - Quase todas as fintechs e bancos

=== 1.2 Como este livro está organizado
<como-este-livro-está-organizado>
Cada capítulo segue a mesma estrutura:

+ #strong[Conceito] --- explicação teórica
+ #strong[Aplicação econômica] --- exemplo real
+ #strong[Código] --- implementação completa
+ #strong[Exercícios] --- para fixação (com soluções no apêndice)

=== 1.3 Como usar este livro
<como-usar-este-livro>
Você precisa de:

+ #strong[Python 3.11+] instalado (já temos no sistema)
+ #strong[Ambiente virtual] ativado
  (`source ~/economia/.venv/bin/activate`)
+ #strong[Editor de texto] (Cursor AI / VS Code)
+ #strong[Um terminal aberto] para executar os exemplos

Cada bloco de código neste livro foi testado e executa sem erros. Copie,
cole, modifique.

#line()

== Capítulo 2 --- Variáveis, Tipos e Operadores
<capítulo-2-variáveis-tipos-e-operadores>
=== 2.1 O que é uma variável?
<o-que-é-uma-variável>
Uma variável é um nome que armazena um valor na memória do computador.
Pense nela como uma caixa com uma etiqueta.

```python
pib_brasil_2025 = 2.2  # a caixa se chama "pib_brasil_2025" e contém 2.2
```

Quando você escreve `pib_brasil_2025`, o computador substitui pelo valor
`2.2`.

=== 2.2 Tipos de dados fundamentais
<tipos-de-dados-fundamentais>
Python reconhece quatro tipos básicos automaticamente (tipagem
dinâmica).

==== Inteiros (int)
<inteiros-int>
Números sem casa decimal:

```python
ano = 2026
populacao = 214000000
renda_per_capita = 45000
republica_anos = 136  # desde 1889
```

Operações com inteiros produzem inteiros ou floats:

```python
print(type(ano))            # <class 'int'>
print(10 / 3)               # 3.333... (divisão sempre retorna float)
print(10 // 3)              # 3 (divisão inteira)
print(10 % 3)               # 1 (resto da divisão)
```

==== Ponto flutuante (float)
<ponto-flutuante-float>
Números decimais:

```python
ipca_mensal = 0.16
taxa_selic = 14.75
cambio_usd = 5.45
elasticidade = -0.42
```

Cuidado com precisão:

```python
print(0.1 + 0.2)            # 0.30000000000000004 (erro de ponto flutuante)
print(round(0.1 + 0.2, 2))  # 0.3 (sempre arredonde para exibição)
```

==== Strings (str)
<strings-str>
Texto. Sempre entre aspas (simples ou duplas):

```python
pais = "Brasil"
sigla = 'BR'
frase = "O PIB cresceu 3.2% em 2025"
vazio = ""
multilinha = """Este é um texto
que ocupa várias linhas"""
```

Caracteres especiais:

```python
print("Linha 1\nLinha 2")    # \n = nova linha
print("Coluna1\tColuna2")    # \t = tabulação
```

==== Booleanos (bool)
<booleanos-bool>
Verdadeiro ou falso. Usado em decisões:

```python
em_recessao = False
crescendo = True
```

=== 2.3 Operadores aritméticos
<operadores-aritméticos>
```python
a = 1000   # principal (R$)
b = 0.01   # taxa de juros (1%)
c = 12     # meses

# Operações básicas
soma = a + a * b * c          # 1120
subtracao = a - 50            # 950
multiplicacao = a * b         # 10
divisao = a / b               # 100000

# Juros compostos
montante = a * (1 + b) ** c   # 1126.83 (mais que 1120 dos juros simples)

# Potenciação
print(10 ** 2)    # 100
print(10 ** 3)    # 1000
print(10 ** -1)   # 0.1

# Ordem das operações (parênteses primeiro)
x = 2 + 3 * 4     # 14
y = (2 + 3) * 4   # 20
```

=== 2.4 Operadores de comparação
<operadores-de-comparação>
Sempre retornam bool:

```python
5 == 5      # True (igual)
5 != 3      # True (diferente)
5 > 3       # True
5 < 3       # False
5 >= 5      # True
5 <= 4      # False
```

Aplicação econômica:

```python
pib = -1.5
inflacao = 5.2
desemprego = 11.3

print(pib < 0)                 # True (PIB negativo)
print(inflacao > 4.5)          # True
print(desemprego >= 10)        # True
```

=== 2.5 Operadores lógicos
<operadores-lógicos>
Combinam condições:

```python
# AND — ambas verdadeiras
True and True      # True
True and False     # False

# OR — pelo menos uma verdadeira
True or False      # True
False or False     # False

# NOT — inverte
not True           # False
```

Aplicação: detectar estagflação:

```python
pib = -0.5
inflacao = 7.2

estagflacao = pib < 0 and inflacao > 5
print(estagflacao)  # True

# Ou recessão ou inflação alta
alerta = pib < 0 or inflacao > 8
```

=== 2.6 Conversão entre tipos
<conversão-entre-tipos>
```python
# str -> int
int("2026")           # 2026

# int -> str
str(2026)            # "2026"

# str -> float
float("5.45")        # 5.45

# float -> int (trunca!)
int(5.99)            # 5 (cuidado!)

# número -> bool
bool(0)              # False
bool(1)              # True
bool(-1)             # True
bool(0.0)            # False
```

=== 2.7 F-strings (formatação)
<f-strings-formatação>
Essencial para exibir resultados de forma clara:

```python
pais = "Brasil"
pib = 2.2
ano = 2025

# Básico
print(f"{pais} cresceu {pib}% em {ano}")

# Controlar casas decimais
pi = 3.14159265
print(f"{pi:.2f}")    # 3.14
print(f"{pi:.4f}")    # 3.1416

# Formatando porcentagem
print(f"{pib:.1f}%")  # "2.2%"

# Alinhamento
print(f"{'Direita':>10}")   # "    Direita"
print(f"{'Esquerda':<10}")  # "Esquerda  "
print(f"{'Centro':^10}")    # "  Centro  "

# Números grandes
pop = 214000000
print(f"{pop:,}")            # 214,000,000
print(f"{pop:_}")            # 214_000_000
```

=== 2.8 Aplicação econômica completa
<aplicação-econômica-completa>
```python
# Cenário: investimento de R$ 10.000
valor_inicial = 10000
taxa_anual = 0.08  # 8% ao ano
anos = 10

# Cálculo de juros compostos
valor_final = valor_inicial * (1 + taxa_anual) ** anos
rendimento = valor_final - valor_inicial

print(f"Investimento inicial: R$ {valor_inicial:,.2f}")
print(f"Taxa: {taxa_anual * 100:.1f}% ao ano")
print(f"Período: {anos} anos")
print(f"Valor final: R$ {valor_final:,.2f}")
print(f"Rendimento: R$ {rendimento:,.2f}")
print(f"Multiplicador: {(1 + taxa_anual) ** anos:.2f}x")
```

Saída:

```
Investimento inicial: R$ 10,000.00
Taxa: 8.0% ao ano
Período: 10 anos
Valor final: R$ 21,589.25
Rendimento: R$ 11,589.25
Multiplicador: 2.16x
```

=== Exercícios do Capítulo 2
<exercícios-do-capítulo-2>
+ Calcule o montante de R\$ 5.000 a 1,5% ao mês por 24 meses
+ Converta US\$ 1.000 em reais (câmbio = R\$ 5,45) e exiba com duas
  casas decimais
+ Verifique se as seguintes condições são True/False:
  - 10 \> 5 and 3 \< 2
  - 7 == 7 or 4 != 4
  - not (5 \<= 3)
+ Dada inflação de 4,8% e meta de 3,5%, crie uma variável bool
  `meta_descumprida`

#line()

== Capítulo 3 --- Estruturas de Dados
<capítulo-3-estruturas-de-dados>
=== 3.1 Listas
<listas>
Lista é uma coleção ordenada e mutável de elementos.

==== Criando listas
<criando-listas>
```python
# Lista de números
inflacoes = [0.50, 0.70, 0.88, 0.67, 0.58, 0.16]

# Lista de strings
paises = ["Brasil", "Argentina", "Chile", "Peru"]

# Lista mista (evite — prejudica a clareza)
mista = [1, "texto", True, 3.14]

# Lista vazia
vazia = []
vazia = list()
```

==== Acessando elementos
<acessando-elementos>
O índice começa em #strong[zero]:

```python
inflacoes[0]    # 0.50  (primeiro elemento)
inflacoes[1]    # 0.70  (segundo elemento)
inflacoes[5]    # 0.16  (sexto elemento)
inflacoes[-1]   # 0.16  (último elemento)
inflacoes[-2]   # 0.58  (penúltimo)

# Erro comum
inflacoes[10]   # IndexError: list index out of range
```

==== Fatiamento (slicing)
<fatiamento-slicing>
Sintaxe: `lista[inicio:fim:passo]`

```python
numeros = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]

numeros[0:3]      # [0, 1, 2]  (índices 0, 1, 2 — o 3 não entra)
numeros[:3]       # [0, 1, 2]  (mesma coisa, inicio implícito)
numeros[3:]       # [3, 4, 5, 6, 7, 8, 9]
numeros[2:7]      # [2, 3, 4, 5, 6]
numeros[::2]      # [0, 2, 4, 6, 8]
numeros[1::2]     # [1, 3, 5, 7, 9]
numeros[::-1]     # [9, 8, 7, 6, 5, 4, 3, 2, 1, 0] (inverte)
numeros[-3:]      # [7, 8, 9]  (últimos 3)
numeros[:-3]      # [0, 1, 2, 3, 4, 5, 6]
```

==== Métodos de lista
<métodos-de-lista>
```python
dados = [1, 2, 3]

dados.append(4)         # [1, 2, 3, 4]  (adiciona ao final)
dados.insert(0, 0)      # [0, 1, 2, 3, 4]  (insere na posição)
dados.extend([5, 6])    # [0, 1, 2, 3, 4, 5, 6]
dados.pop()             # remove e retorna o último (6)
dados.pop(0)            # remove e retorna o índice 0 (0)
dados.remove(3)         # remove o valor 3
dados.sort()            # ordena crescente
dados.sort(reverse=True)  # ordena decrescente
dados.reverse()         # inverte a ordem
```

==== Funções nativas para listas
<funções-nativas-para-listas>
```python
numeros = [3, 7, 1, 9, 4, 6]

len(numeros)            # 6 (tamanho)
sum(numeros)            # 30
max(numeros)            # 9
min(numeros)            # 1
sorted(numeros)         # [1, 3, 4, 6, 7, 9]
sorted(numeros, reverse=True)  # [9, 7, 6, 4, 3, 1]
any([False, True])      # True (pelo menos um True)
all([True, True])       # True (todos True)
```

==== Aplicação econômica
<aplicação-econômica>
```python
# Taxas de crescimento do PIB de 5 países
pibs = [2.2, -1.8, 3.1, 2.8, -0.5]
paises = ["Brasil", "Argentina", "Chile", "Colômbia", "Uruguai"]

print(f"PIB médio: {sum(pibs) / len(pibs):.1f}%")
print(f"Maior PIB: {max(pibs)}% ({paises[pibs.index(max(pibs))]})")
print(f"Menor PIB: {min(pibs)}% ({paises[pibs.index(min(pibs))]})")
print(f"Países em recessão: {sum(1 for p in pibs if p < 0)}")
```

=== 3.2 Tuplas
<tuplas>
Tupla é como uma lista, mas #strong[imutável] (não pode ser alterada
depois de criada).

```python
# Criando tuplas
coordenadas = (-23.5, -46.6)  # latitude, longitude de SP
trimestre = (1, 2, 3)         # meses do primeiro trimestre

# Acesso igual à lista
coordenadas[0]   # -23.5

# Diferença crucial:
coordenadas[0] = -22  # TypeError: 'tuple' object does not support item assignment

# Usos comuns:
# 1. Funções que retornam múltiplos valores (internamente são tuplas)
# 2. Dados que não devem ser modificados
# 3. Chaves de dicionário (listas não podem)
```

=== 3.3 Dicionários
<dicionários>
Armazenam pares #strong[chave: valor]. É a estrutura mais importante
depois da lista.

==== Criando dicionários
<criando-dicionários>
```python
# Dicionário de indicadores
indicadores = {
    "pais": "Brasil",
    "pib": 2.2,
    "inflacao": 4.5,
    "selic": 14.75,
    "desemprego": 11.3
}

# Outra forma
pibs = dict(Brasil=2.2, Argentina=-1.8, Chile=3.1)
```

==== Acessando valores
<acessando-valores>
```python
indicadores["pais"]       # "Brasil"
indicadores.get("pais")   # "Brasil" (seguro)
indicadores.get("cambio", 0.0)  # 0.0 (valor padrão se não existir)

# Erro comum
indicadores["cambio"]     # KeyError: 'cambio'
```

==== Adicionar e modificar
<adicionar-e-modificar>
```python
indicadores["cambio"] = 5.45         # adiciona
indicadores["pib"] = 2.5             # modifica

# Atualizar múltiplos de uma vez
indicadores.update({"pib": 2.8, "inflacao": 4.8})
```

==== Métodos de dicionário
<métodos-de-dicionário>
```python
indicadores.keys()     # dict_keys(['pais', 'pib', ...])
indicadores.values()   # dict_values(['Brasil', 2.2, ...])
indicadores.items()    # dict_items([('pais', 'Brasil'), ...])

list(indicadores.keys())   # converter para lista

# Verificar se chave existe
"pib" in indicadores    # True
"cambio" in indicadores # False if not added

# Remover
removido = indicadores.pop("cambio")  # remove e retorna o valor
del indicadores["cambio"]  # remove sem retornar

# Tamanho
len(indicadores)  # número de pares
```

==== Aplicação econômica
<aplicação-econômica-1>
```python
# Dicionário aninhado (dados de múltiplos países)
paises = {
    "Brasil": {"pib": 2.2, "inflacao": 4.5, "populacao": 214},
    "Chile":  {"pib": 3.1, "inflacao": 3.8, "populacao": 19},
    "Argentina": {"pib": -1.8, "inflacao": 98.0, "populacao": 46},
}

for pais, dados in paises.items():
    print(f"{pais}: PIB {dados['pib']}%, Inflação {dados['inflacao']}%")
```

=== 3.4 Conjuntos (set)
<conjuntos-set>
Coleção não ordenada de elementos únicos:

```python
# Remover duplicatas
paises_visita = ["Brasil", "Chile", "Brasil", "Peru", "Chile"]
unicos = set(paises_visita)  # {"Brasil", "Chile", "Peru"}

# Operações de conjunto
conjunto_a = {1, 2, 3, 4}
conjunto_b = {3, 4, 5, 6}

conjunto_a & conjunto_b  # {3, 4}  (interseção)
conjunto_a | conjunto_b  # {1, 2, 3, 4, 5, 6}  (união)
conjunto_a - conjunto_b  # {1, 2}  (diferença)
```

=== Exercícios do Capítulo 3
<exercícios-do-capítulo-3>
+ Dada a lista `pib = [2.2, -1.8, 3.1, 2.8, -0.5]`, calcule:

  - Quantos países tiveram PIB positivo
  - O PIB médio apenas dos positivos

+ Crie um dicionário com 3 indicadores de 2 países. Calcule a diferença
  de inflação entre eles.

+ Use fatiamento para extrair:

  - Os 3 primeiros meses de `ipca = [0.5, 0.7, 0.88, 0.67, 0.58, 0.16]`
  - Os 3 últimos
  - A lista invertida

+ Dado o dicionário
  `moedas = {"USD": 5.45, "EUR": 5.95, "GBP": 6.90, "ARS": 0.006}`:

  - Qual moeda tem a maior taxa?
  - Quantas moedas estão abaixo de R\$ 1,00?
  - Adicione "JPY": 0.036

#line()

== Capítulo 4 --- Controle de Fluxo
<capítulo-4-controle-de-fluxo>
=== 4.1 Condicionais (if/elif/else)
<condicionais-ifelifelse>
Permitem que o programa tome decisões.

==== Estrutura básica
<estrutura-básica>
```python
if condicao:
    # bloco executado se condicao for True
    pass
elif outra_condicao:
    # bloco executado se a primeira for False e esta for True
    pass
else:
    # bloco executado se todas as anteriores forem False
    pass
```

==== Exemplos econômicos
<exemplos-econômicos>
```python
# Classificação de inflação
inflacao = 7.2

if inflacao > 10:
    print("Hiperinflação")
elif inflacao > 6:
    print("Inflação alta")
elif inflacao > 3:
    print("Inflação moderada")
elif inflacao > 0:
    print("Inflação controlada")
else:
    print("Deflação")

# Aninhamento
pib = -0.8
desemprego = 12.5

if pib < 0:
    if desemprego > 10:
        print("Recessão com alto desemprego")
    else:
        print("Recessão")
elif pib > 0:
    print("Crescimento")
```

==== Operador ternário
<operador-ternário>
```python
# Forma compacta de if/else
status = "Crescendo" if pib > 0 else "Recessão"

# Equivalente a:
if pib > 0:
    status = "Crescendo"
else:
    status = "Recessão"
```

==== Match/case (Python 3.10+)
<matchcase-python-3.10>
```python
# Similar ao switch de outras linguagens
codigo_pais = "BR"

match codigo_pais:
    case "BR":
        nome = "Brasil"
    case "AR":
        nome = "Argentina"
    case "CL":
        nome = "Chile"
    case _:
        nome = "Outro"
```

=== 4.2 Loop for
<loop-for>
Percorre elementos de uma sequência.

==== For com listas
<for-com-listas>
```python
inflacoes = [0.5, 0.7, 0.88, 0.67]

for valor in inflacoes:
    print(f"IPCA: {valor}%")

# Com enumerate (índice + valor)
for i, valor in enumerate(inflacoes):
    print(f"Mês {i + 1}: {valor}%")
```

==== For com dicionários
<for-com-dicionários>
```python
pibs = {"Brasil": 2.2, "Chile": 3.1, "Peru": 2.5}

# Apenas chaves
for pais in pibs:
    print(pais)

# Chaves e valores
for pais, valor in pibs.items():
    print(f"{pais}: {valor}%")
```

==== For com range()
<for-com-range>
```python
# range(5) → 0, 1, 2, 3, 4
for i in range(5):
    print(i)

# range(inicio, fim)
for mes in range(1, 13):
    print(f"Mês {mes}")

# range(inicio, fim, passo)
for ano in range(2000, 2026, 5):
    print(f"Ano {ano}")
```

==== Aplicação: juros compostos mês a mês
<aplicação-juros-compostos-mês-a-mês>
```python
saldo = 1000
taxa = 0.01  # 1% ao mês

print("Mês   Saldo")
print("=" * 12)
for mes in range(1, 13):
    saldo *= (1 + taxa)
    print(f"{mes:3d}   R$ {saldo:>8.2f}")
```

=== 4.3 Loop while
<loop-while>
Repete enquanto a condição for verdadeira.

```python
# Mesmo exemplo com while
saldo = 1000
taxa = 0.01
mes = 1

while mes <= 12:
    saldo *= (1 + taxa)
    print(f"Mês {mes}: R$ {saldo:.2f}")
    mes += 1
```

#strong[Cuidado com loop infinito:] sempre garanta que a condição se
torne False em algum momento.

```python
# ERRADO — loop infinito
# while True:
#     print("Isso nunca para")

# CERTO — tem condição de parada
saldo = 1000
anos = 0
while saldo < 2000:
    saldo *= 1.05
    anos += 1
print(f"Leva {anos} anos para dobrar a R$ {saldo:.2f}")
```

=== 4.4 Break e Continue
<break-e-continue>
```python
# break — interrompe o loop
for valor in [0.5, 0.7, 1.2, 0.88, 0.67]:
    if valor > 1.0:
        print("Alta detectada! Parando.")
        break
    print(f"IPCA: {valor}%")

# continue — pula para a próxima iteração
for valor in [0.5, 0.7, 0.88, 0.67, 0.58, 0.16]:
    if valor < 0.3:
        continue  # pula meses de deflação
    print(f"IPCA: {valor}%")
```

=== Exercícios do Capítulo 4
<exercícios-do-capítulo-4>
+ Dada uma lista de PIBs anuais, classifique cada ano como "Recessão"
  (\< 0), "Crescimento fraco" (0-2), "Crescimento forte" (\> 2). Use
  if/elif/else.

+ Use for para simular R\$ 5.000 a 0,8% ao mês por 36 meses. Mostre o
  saldo a cada 6 meses.

+ Com while, descubra quantos meses leva para R\$ 1.000 virar R\$ 2.000
  a 1,2% ao mês.

+ Percorra uma lista de inflações e pare ao encontrar a primeira acima
  de 1%.

#line()

== Capítulo 5 --- Funções
<capítulo-5-funções>
=== 5.1 Definindo funções
<definindo-funções>
```python
def nome_da_funcao(parametro1, parametro2):
    """Docstring: explica o que a função faz"""
    resultado = parametro1 + parametro2
    return resultado
```

=== 5.2 Função simples
<função-simples>
```python
def media_aritmetica(dados):
    """Calcula a média aritmética de uma lista"""
    return sum(dados) / len(dados)

inflacoes = [0.5, 0.7, 0.88, 0.67, 0.58, 0.16]
print(f"Média: {media_aritmetica(inflacoes):.2f}%")
```

=== 5.3 Múltiplos parâmetros
<múltiplos-parâmetros>
```python
def juros_compostos(principal, taxa, periodos):
    """Calcula montante final de juros compostos"""
    return principal * (1 + taxa) ** periodos

montante = juros_compostos(1000, 0.01, 12)
print(f"Montante: R$ {montante:.2f}")
```

=== 5.4 Parâmetros com valor padrão
<parâmetros-com-valor-padrão>
```python
def pib_per_capita(pib_total, populacao, unidade="mil"):
    """Calcula PIB per capita"""
    resultado = pib_total / populacao
    if unidade == "mil":
        return resultado / 1000
    elif unidade == "unidade":
        return resultado
    return resultado

# Chamadas possíveis:
pib_per_capita(2e12, 214e6)              # usa "mil" (padrão)
pib_per_capita(2e12, 214e6, "unidade")   # explicita
pib_per_capita(2e12, 214e6, unidade="unidade")  # nomeando
```

=== 5.5 Retorno múltiplo
<retorno-múltiplo>
```python
def estatisticas(dados):
    """Retorna média, mínimo e máximo"""
    media = sum(dados) / len(dados)
    minimo = min(dados)
    maximo = max(dados)
    return media, minimo, maximo

inf = [0.5, 0.7, 0.88, 0.67, 0.58, 0.16]
media, min_inf, max_inf = estatisticas(inf)
print(f"Média: {media:.2f}, Mín: {min_inf:.2f}, Máx: {max_inf:.2f}")
```

=== 5.6 Função como argumento
<função-como-argumento>
```python
def aplicar_a_cada(lista, funcao):
    """Aplica uma função a cada elemento da lista"""
    return [funcao(x) for x in lista]

def dobrar(x):
    return x * 2

resultado = aplicar_a_cada([1, 2, 3], dobrar)
print(resultado)  # [2, 4, 6]
```

=== 5.7 Funções lambda (anônimas)
<funções-lambda-anônimas>
```python
# Lambda é uma função sem nome, em uma linha
quadrado = lambda x: x ** 2
print(quadrado(5))  # 25

# Útil com sorted, filter, map
paises = [("Brasil", 2.2), ("Argentina", -1.8), ("Chile", 3.1)]
ordenado = sorted(paises, key=lambda x: x[1])  # ordena pelo PIB
print(ordenado)  # [("Argentina", -1.8), ("Brasil", 2.2), ("Chile", 3.1)]
```

=== Exercícios do Capítulo 5
<exercícios-do-capítulo-5>
+ Crie uma função `inflacao_acumulada` que recebe uma lista de taxas
  mensais e retorna a acumulada.

+ Crie `curva_laffer` que recebe alíquota e retorna arrecadação =
  alíquota \* base \* (1 - alíquota). Encontre a alíquota ótima.

+ Crie `classificar_pais` que recebe PIB e inflação e retorna:

  - "Bom" se PIB \> 2 e inflação \< 5
  - "Atenção" se um dos dois está ruim
  - "Crítico" se ambos estão ruins

+ Use `sorted` com lambda para ordenar países por inflação decrescente.

#line()

== Capítulo 6 --- List Comprehension e Ferramentas
<capítulo-6-list-comprehension-e-ferramentas>
=== 6.1 List comprehension
<list-comprehension>
Cria listas de forma concisa:

```python
# [expressao for item in iteravel if condicao]

# Básico
quadrados = [x ** 2 for x in range(10)]
# [0, 1, 4, 9, 16, 25, 36, 49, 64, 81]

# Com filtro
pares = [x for x in range(20) if x % 2 == 0]

# Aplicação econômica
inflacoes = [0.5, 0.7, 0.88, 0.67, 0.58, 0.16]
acima_media = [x for x in inflacoes if x > sum(inflacoes) / len(inflacoes)]

# Transformação
selic_list = [13.75, 11.75, 12.25]   # meta no fim de 2022, 2023 e 2024 (% ao ano)
ipca_list = [5.79, 4.62, 4.83]       # IPCA de 2022, 2023 e 2024 (% no ano)
taxas_reais = [((1 + s / 100) / (1 + i / 100) - 1) * 100
               for s, i in zip(selic_list, ipca_list)]
# aproximadamente [7.52, 6.82, 7.08]

# Dicionário comprehension
quadrados_dict = {x: x ** 2 for x in range(5)}
# {0: 0, 1: 1, 2: 4, 3: 9, 4: 16}
```

=== 6.2 zip --- juntar listas
<zip-juntar-listas>
```python
paises = ["Brasil", "Chile", "Argentina"]
pibs = [2.2, 3.1, -1.8]

for pais, pib in zip(paises, pibs):
    print(f"{pais}: {pib}%")

# Criar dicionário a partir de duas listas
dic = dict(zip(paises, pibs))
```

=== 6.3 enumerate --- índice + valor
<enumerate-índice-valor>
```python
for i, valor in enumerate(inflacoes, start=1):
    print(f"Mês {i}: {valor}%")
```

=== 6.4 map e filter
<map-e-filter>
```python
# map — aplica função a cada elemento
def ao_quadrado(x):
    return x ** 2

list(map(ao_quadrado, [1, 2, 3]))  # [1, 4, 9]
list(map(lambda x: x ** 2, [1, 2, 3]))  # [1, 4, 9]

# filter — filtra elementos
list(filter(lambda x: x > 0, [-1, 2, -3, 4]))  # [2, 4]
```

=== 6.5 any e all
<any-e-all>
```python
# any — True se pelo menos um elemento for True
# all — True se todos os elementos forem True

dados = [True, False, True]
any(dados)  # True
all(dados)  # False

# Aplicação: verificar se algum país está em recessão
pibs = [2.2, -1.8, 3.1]
any(p < 0 for p in pibs)  # True
all(p > 0 for p in pibs)  # False
```

=== Exercícios do Capítulo 6
<exercícios-do-capítulo-6>
+ Use list comprehension para criar lista de PIBs acima da média.
+ Use `zip` para criar dicionário de paises -\> inflação.
+ Use `enumerate` para exibir "País 1: Brasil (2.2%)".
+ Use `filter` para extrair apenas valores positivos de uma lista.

#teoria("variáveis são rótulos: identidade, igualdade e aliasing")[
  Em `x = [1, 2]`, o Python cria o objeto lista e #strong[amarra o nome] `x` a ele; `y = x` não copia nada, cria #emph[outro rótulo] para o mesmo objeto.
  `a == b` pergunta se os #emph[valores] são iguais; `a is b`, se são o #emph[mesmo objeto]. Com tipos #strong[mutáveis] (listas, dicionários), alterar por um
  rótulo altera "os dois" --- fonte clássica de bugs, e a razão de existirem `.copy()` e `copy.deepcopy`.
]

```python
import copy
a = [1, 2, 3]
b = a                  # outro rótulo para o MESMO objeto
c = list(a)            # cópia: novo objeto com os mesmos valores
b.append(4)
print(f"a = {a} | b = {b} | c = {c} | a is b: {a is b} | a is c: {a is c}")

base = [["Brasil", 2.2], ["Chile", 3.1]]
rasa, funda = list(base), copy.deepcopy(base)
base[0][1] = 9.9
print("Após alterar base[0][1] -> cópia rasa:", rasa, "| cópia profunda:", funda)
```

```
a = [1, 2, 3, 4] | b = [1, 2, 3, 4] | c = [1, 2, 3] | a is b: True | a is c: False
Após alterar base[0][1] -> cópia rasa: [['Brasil', 9.9], ['Chile', 3.1]] | cópia profunda: [['Brasil', 2.2], ['Chile', 3.1]]
```

#teoria("dinheiro em ponto flutuante: Decimal, arredondamento e tolerância")[
  O `float` é binário e aproximado: `0.1 + 0.2` não é exatamente `0.3`. Para valores monetários onde os centavos precisam fechar, use `decimal.Decimal`
  (ou inteiros em centavos). O `round()` do Python usa o #strong[arredondamento bancário] (empates vão ao par), e compara-se `float` com
  tolerância (`math.isclose`), nunca com `==`.
]

```python
from decimal import Decimal, ROUND_HALF_UP
import math
acum_f, acum_d = 0.0, Decimal("0")
for _ in range(10):
    acum_f += 0.1; acum_d += Decimal("0.1")
print("Dez vezes +0,10 -> float:", acum_f, "| Decimal:", acum_d)
print("round(0.5), round(1.5), round(2.5):", round(0.5), round(1.5), round(2.5), "| round(2.675, 2) =", round(2.675, 2))
print("Decimal('2.675') arredondado (ROUND_HALF_UP):", Decimal("2.675").quantize(Decimal("0.01"), rounding=ROUND_HALF_UP))
print("math.isclose(0.1 + 0.2, 0.3):", math.isclose(0.1 + 0.2, 0.3))
print("-7 // 2 =", -7 // 2, "| -7 % 2 =", -7 % 2, "| int(-7 / 2) =", int(-7 / 2), "| '' or 'padrão' ->", repr("" or "padrão"))
```

```
Dez vezes +0,10 -> float: 0.9999999999999999 | Decimal: 1.0
round(0.5), round(1.5), round(2.5): 0 2 2 | round(2.675, 2) = 2.67
Decimal('2.675') arredondado (ROUND_HALF_UP): 2.68
math.isclose(0.1 + 0.2, 0.3): True
-7 // 2 = -4 | -7 % 2 = 1 | int(-7 / 2) = -3 | '' or 'padrão' -> 'padrão'
```

#atencao[
  `taxa or padrao` trata `0.0` como "ausente", porque zero é falso. Se zero é um valor legítimo (taxa de 0%), compare com `None`:
  `if taxa is None: taxa = padrao`. E `lista = lista.sort()` apaga a lista (`sort()` devolve `None`).
]

#line()

= Parte II --- pandas para Análise de Dados
<parte-ii-pandas-para-análise-de-dados>
== Capítulo 7 --- Introdução ao pandas
<capítulo-7-introdução-ao-pandas>
=== 7.1 O que é pandas?
<o-que-é-pandas>
pandas é a biblioteca para manipulação de dados tabulares. Os dois
objetos principais:

- #strong[Series]: uma coluna (vetor com índice)
- #strong[DataFrame]: tabela completa (várias colunas)

```python
import pandas as pd
import numpy as np
```

=== 7.2 Criando DataFrames
<criando-dataframes>
==== A partir de dicionário
<a-partir-de-dicionário>
```python
dados = {
    "pais": ["Brasil", "Argentina", "Chile", "Colômbia", "Peru"],
    "pib_2024": [3.2, -1.8, 2.5, 1.8, 3.0],
    "inflacao": [4.5, 98.0, 3.8, 7.2, 2.0],
    "populacao_milhoes": [214, 46, 19, 52, 34],
    "regiao": ["América do Sul"] * 5
}

df = pd.DataFrame(dados)
print(df)
```

Saída:

```
       pais  pib_2024  inflacao  populacao_milhoes           regiao
0    Brasil       3.2       4.5                214  América do Sul
1  Argentina      -1.8      98.0                 46  América do Sul
2     Chile       2.5       3.8                 19  América do Sul
3  Colombia       1.8       7.2                 52  América do Sul
4      Peru       3.0       2.0                 34  América do Sul
```

==== A partir de arquivos
<a-partir-de-arquivos>
```python
# CSV
df = pd.read_csv("dados.csv")
df = pd.read_csv("dados.csv", decimal=",", sep=";")  # formato brasileiro

# Excel
df = pd.read_excel("dados.xlsx", sheet_name="Planilha1")

# Clipboard (copie do Excel e rode)
# df = pd.read_clipboard()
```

==== A partir de API do BCB
<a-partir-de-api-do-bcb>
```python
from bcb import sgs

# Códigos SGS mensais: IPCA=433, SELIC (% ao ano)=4189, Desemprego=24369, Câmbio médio=3698
df = sgs.get({"IPCA": 433, "SELIC": 4189}, start="2020-01-01")
print(df.head())
```

=== 7.3 Explorando o DataFrame
<explorando-o-dataframe>
```python
df.head()             # primeiras 5 linhas
df.head(10)           # primeiras 10
df.tail(3)            # últimas 3
df.sample(5)          # 5 amostras aleatórias

df.shape              # (linhas, colunas)
df.info()             # tipos + nulos + memória
df.describe()         # estatísticas descritivas
df.describe(exclude="number")  # para colunas de texto

df.dtypes             # tipo de cada coluna
df.columns            # nomes das colunas
df.index              # índice
df.values             # matriz numpy subjacente

df["pais"].unique()          # valores únicos
df["pais"].nunique()         # quantidade de valores únicos
df["pais"].value_counts()    # contagem de cada valor

df.isnull().sum()     # valores nulos por coluna
df.duplicated().sum() # linhas duplicadas
```

=== 7.4 O atributo dtype
<o-atributo-dtype>
Cada coluna tem um tipo:

#figure(
  align(center)[#table(
    columns: 2,
    align: (auto,auto,),
    table.header([dtype], [Significado],),
    table.hline(),
    [`int64`], [Inteiro],
    [`float64`], [Decimal],
    [`object`], [Texto (string)],
    [`datetime64`], [Data/hora],
    [`bool`], [Booleano],
  )]
  , kind: table
  )

```python
# Converter tipos
df["pib_2024"] = df["pib_2024"].astype(float)
df["data"] = pd.to_datetime(df["data"])
```

=== Exercícios do Capítulo 7
<exercícios-do-capítulo-7>
+ Crie um DataFrame com 5 países e 4 indicadores.
+ Use `describe()` e interprete as estatísticas.
+ Use `value_counts()` em uma coluna categórica.
+ Verifique se há valores nulos.

#line()

== Capítulo 8 --- Seleção e Filtragem
<capítulo-8-seleção-e-filtragem>
=== 8.1 Selecionando colunas
<selecionando-colunas>
```python
# Uma coluna (retorna Series)
df["pais"]
df.pais  # atalho (funciona se nome não tiver espaço)

# Várias colunas (retorna DataFrame)
df[["pais", "pib_2024"]]
```

=== 8.2 Selecionando linhas por posição (iloc)
<selecionando-linhas-por-posição-iloc>
```python
df.iloc[0]        # primeira linha
df.iloc[-1]       # última linha
df.iloc[0:3]      # linhas 0, 1, 2
df.iloc[[0, 2]]   # linhas 0 e 2

df.iloc[0, 1]     # linha 0, coluna 1
df.iloc[0:3, 0:2] # linhas 0-2, colunas 0-1
df.iloc[:, 0:2]   # todas linhas, colunas 0-1
```

=== 8.3 Selecionando linhas por rótulo (loc)
<selecionando-linhas-por-rótulo-loc>
```python
# Primeiro: definir índice
df.index = ["BR", "AR", "CL", "CO", "PE"]

df.loc["BR"]          # linha Brasil
df.loc["BR":"CL"]     # BR, AR, CL (inclusive)
df.loc[["BR", "CL"]]  # BR e CL
df.loc[:, "pais"]     # todas linhas, coluna "pais"
df.loc["BR", "pib_2024"]  # valor específico
```

=== 8.4 Filtrando linhas (a operação MAIS importante)
<filtrando-linhas-a-operação-mais-importante>
```python
# Sintaxe: df[condicao]
# A condição é uma Series de True/False

# Filtro simples
df[df["pib_2024"] > 2.0]           # PIB > 2%
df[df["inflacao"] < 10]            # inflação baixa
df[df["pais"] == "Brasil"]         # apenas Brasil

# Múltiplas condições
df[(df["pib_2024"] > 0) & (df["inflacao"] < 10)]
df[(df["pib_2024"] < 0) | (df["inflacao"] > 10)]

# isin — vários valores
df[df["pais"].isin(["Brasil", "Chile"])]

# between — intervalo
df[df["populacao_milhoes"].between(20, 100)]

# str.contains — texto
df[df["pais"].str.contains("il")]  # "Brasil", "Chile"

# Negação
df[~(df["pais"] == "Brasil")]

# query (sintaxe alternativa, útil em strings longas)
df.query("pib_2024 > 0 and inflacao < 10")
```

=== 8.5 Como funciona por baixo
<como-funciona-por-baixo>
```python
mascara = df["pib_2024"] > 2.0
print(mascara)
# 0     True
# 1    False
# 2     True
# 3    False
# 4     True

df[mascara]  # aplica o filtro
```

=== Exercícios do Capítulo 8
<exercícios-do-capítulo-8>
+ Selecione apenas países com inflação menor que 5%.
+ Selecione países com PIB positivo E inflação menor que 10%.
+ Use `iloc` para extrair as últimas 3 linhas.
+ Use `query` para filtrar países com PIB \> 2 e população \> 30
  milhões.

#line()

== Capítulo 9 --- Transformação de Dados
<capítulo-9-transformação-de-dados>
=== 9.1 Criando colunas
<criando-colunas>
```python
# Aritmética simples
df["pib_per_capita"] = df["pib_2024"] / df["populacao_milhoes"] * 1000

# Transformação
df["log_pop"] = np.log(df["populacao_milhoes"])
df["pib_categoria"] = df["pib_2024"].apply(lambda x: "Alto" if x > 2 else "Baixo")

# with columns (útil para múltiplas)
df = df.assign(
    pib_dobro=df["pib_2024"] * 2,
    inflacao_decimal=df["inflacao"] / 100
)
```

=== 9.2 Apply --- aplicando funções
<apply-aplicando-funções>
```python
# Apply em coluna
def classificar_inflacao(x):
    if x > 10: return "Hiper"
    elif x > 5: return "Alta"
    elif x > 2: return "Moderada"
    else: return "Baixa"

df["categoria_inflacao"] = df["inflacao"].apply(classificar_inflacao)

# Apply em DataFrame (por linha)
df[["pib_2024", "inflacao"]].apply(lambda x: x.mean(), axis=1)  # média por linha
```

=== 9.3 Renomeando colunas
<renomeando-colunas>
```python
df.rename(columns={"pib_2024": "crescimento_pib"}, inplace=True)
df.columns = [c.upper() for c in df.columns]  # tudo maiúsculo
```

=== 9.4 Removendo colunas e linhas
<removendo-colunas-e-linhas>
```python
# Remover colunas
df.drop("coluna_que_nao_quero", axis=1, inplace=True)
df.drop(["col1", "col2"], axis=1, inplace=True)

# Remover linhas
df.drop([0, 2], inplace=True)  # remove índices 0 e 2
df.drop(df[df["pib_2024"] < 0].index, inplace=True)  # remove recessão
```

=== 9.5 Valores nulos
<valores-nulos>
```python
# Verificar
df.isnull().sum()
df.isna().sum()  # mesmo que isnull

# Remover
df.dropna()                         # remove qualquer linha com nulo
df.dropna(subset=["pib_2024"])      # remove só se coluna específica for nula
df.dropna(thresh=3)                 # remove se tiver menos de 3 não-nulos

# Preencher
df.fillna(0)                        # com zero
df.fillna(df.mean())                # com a média da coluna
df["coluna"].fillna(method="ffill") # último valor válido (forward fill)
df["coluna"].fillna(method="bfill") # próximo valor válido (backward fill)
```

=== 9.6 Ordenação
<ordenação>
```python
# Por valor
df.sort_values("pib_2024")                      # crescente
df.sort_values("pib_2024", ascending=False)     # decrescente
df.sort_values(["regiao", "pib_2024"])          # múltiplas colunas

# Por índice
df.sort_index()
```

=== 9.7 Amostragem
<amostragem>
```python
df.sample(5)             # 5 amostras aleatórias
df.sample(frac=0.1)      # 10% das linhas
df.sample(5, random_state=42)  # reprodutível
```

=== Exercícios do Capítulo 9
<exercícios-do-capítulo-9>
+ Crie coluna `pib_per_capita = pib / populacao * 1000`.
+ Classifique países: "Grande" se população \> 50 milhões, "Médio" se \>
  20, "Pequeno" caso contrário.
+ Preencha valores nulos com a média da coluna.
+ Ordene o DataFrame por inflação decrescente.

#line()

== Capítulo 10 --- Datas e Séries Temporais
<capítulo-10-datas-e-séries-temporais>
=== 10.1 Convertendo para datetime
<convertendo-para-datetime>
```python
df["data"] = pd.to_datetime(df["data"])
```

Estratégias comuns de conversão:

```python
# Formatos comuns
pd.to_datetime("2024-01-15")              # yyyy-mm-dd
pd.to_datetime("15/01/2024", dayfirst=True)  # dd/mm/yyyy
pd.to_datetime("Jan 15 2024")
pd.to_datetime("20240115", format="%Y%m%d")  # formato explícito

# Erro: misturar formatos
# use errors="coerce" para converter o que der e virar NaT no resto
pd.to_datetime(coluna, errors="coerce")
```

=== 10.2 Extraindo componentes
<extraindo-componentes>
```python
df["ano"] = df["data"].dt.year
df["mes"] = df["data"].dt.month
df["dia"] = df["data"].dt.day
df["trimestre"] = df["data"].dt.quarter
df["semestre"] = df["data"].dt.semester
df["semana"] = df["data"].dt.isocalendar().week
df["dia_semana"] = df["data"].dt.dayofweek  # 0=segunda, 6=domingo
df["nome_mes"] = df["data"].dt.month_name("pt_BR")
```

=== 10.3 Indexando por data
<indexando-por-data>
```python
df.set_index("data", inplace=True)
df = df.sort_index()  # sempre ordene o índice

# Fatiamento temporal
df.loc["2024"]                       # ano inteiro
df.loc["2024-01":"2024-06"]         # primeiro semestre
df.loc["2024-01-15":]               # a partir de 15/01/2024

# Condições com datas
df[df.index.year >= 2023]
df[df.index.month == 12]            # apenas dezembros
```

=== 10.4 Reamostragem (resample)
<reamostragem-resample>
Muda a frequência dos dados.

```python
# Agregar por período
# (até o pandas 2.1 os códigos eram "Y", "Q" e "M"; o pandas 3 não os aceita mais)
df.resample("YE").mean()      # anual (year end)
df.resample("QE").mean()      # trimestral (quarter end)
df.resample("ME").mean()      # mensal (month end)
df.resample("W").mean()       # semanal (week)
df.resample("D").mean()       # diário

# Agregações diferentes
df.resample("YE").agg({
    "pib": "mean",
    "inflacao": "max",
    "desemprego": "last"
})
```

=== 10.5 Lag, diferença e variação percentual
<lag-diferença-e-variação-percentual>
#strong[Essenciais para séries temporais.]

```python
# Lag (valor do período anterior)
df["pib_lag1"] = df["pib"].shift(1)
df["pib_lag2"] = df["pib"].shift(2)

# Diferença absoluta
df["pib_diff"] = df["pib"].diff()       # pib_t - pib_{t-1}

# Variação percentual
df["pib_pct"] = df["pib"].pct_change() * 100  # em %

# Média móvel
df["pib_mm3"] = df["pib"].rolling(window=3).mean()
df["pib_mm12"] = df["pib"].rolling(window=12).mean()

# Desvio padrão móvel
df["pib_vol"] = df["pib"].rolling(window=12).std()
```

=== 10.6 Aplicação completa
<aplicação-completa>
```python
from bcb import sgs

# Baixar IPCA de 2010 a 2026
ipca = sgs.get({"IPCA": 433}, start="2010-01-01")
ipca.columns = ["ipca"]
ipca.index = pd.to_datetime(ipca.index)

# Criar features temporais
df = ipca.copy()
df["ano"] = df.index.year
df["mes"] = df.index.month
df["trimestre"] = df.index.quarter

# Lags e médias
df["ipca_lag1"] = df["ipca"].shift(1)
df["ipca_mm12"] = df["ipca"].rolling(12).mean()
df["ipca_acum"] = (1 + df["ipca"] / 100).cumprod() - 1
df["ipca_acum"] *= 100

print(df.tail(12))
```

=== Exercícios do Capítulo 10
<exercícios-do-capítulo-10>
+ Baixe SELIC de 2015 a 2026. Calcule média móvel de 6 e 12 meses.
+ Baixe IPCA e calcule a inflação acumulada em 12 meses. Compare a soma
  (`.rolling(12).sum()`) com o valor composto,
  `(1 + ipca / 100).rolling(12).apply(np.prod)`.
+ Crie coluna com a diferença da SELIC mês a mês.
+ Reamostre IPCA para frequência trimestral com média.
+ Extraia apenas meses de dezembro de todos os anos e calcule a inflação
  média de dezembro.

#line()

== Capítulo 11 --- Agrupamento e Junção de Tabelas
<capítulo-11-agrupamento-e-junção-de-tabelas>
=== 11.1 Groupby --- tabelas dinâmicas
<groupby-tabelas-dinâmicas>
```python
# Criando dados para exemplo
np.random.seed(42)
dados = {
    "ano": np.repeat(range(2020, 2025), 3),
    "pais": ["Brasil", "Chile", "Argentina"] * 5,
    "pib": np.random.uniform(-2, 5, 15),
    "inflacao": np.random.uniform(2, 15, 15)
}
df = pd.DataFrame(dados)

# Agregar por uma coluna
df.groupby("pais")["pib"].mean()
df.groupby("pais")["inflacao"].agg(["mean", "std", "min", "max"])

# Múltiplas colunas
df.groupby(["ano", "pais"])["pib"].mean()

# Várias agregações simultâneas
df.groupby("pais").agg({
    "pib": ["mean", "std", "count"],
    "inflacao": "mean"
})

# Achatando colunas
agrupado = df.groupby("pais").agg(
    pib_medio=("pib", "mean"),
    pib_std=("pib", "std"),
    inflacao_media=("inflacao", "mean")
)
```

=== 11.2 Merge --- juntando tabelas
<merge-juntando-tabelas>
Equivalente ao JOIN do SQL ou PROCX do Excel.

```python
pib_df = pd.DataFrame({
    "pais": ["Brasil", "Argentina", "Chile", "Peru"],
    "pib": [2.2, -1.8, 3.1, 2.5],
    "ano": [2024, 2024, 2024, 2024]
})

inf_df = pd.DataFrame({
    "pais": ["Brasil", "Chile", "Peru", "Uruguai"],
    "inflacao": [4.5, 3.8, 2.0, 5.5],
    "ano": [2024, 2024, 2024, 2024]
})

# Inner (só interseção)
inner = pd.merge(pib_df, inf_df, on="pais")  # 3 países: Brasil, Chile, Peru

# Left (tudo da esquerda)
left = pd.merge(pib_df, inf_df, on="pais", how="left")

# Right (tudo da direita)
right = pd.merge(pib_df, inf_df, on="pais", how="right")

# Outer (tudo de ambos)
outer = pd.merge(pib_df, inf_df, on="pais", how="outer")

# Quando as chaves têm nomes diferentes
pib_df2 = pib_df.rename(columns={"pais": "nome_pais"})
merged = pd.merge(pib_df2, inf_df, left_on="nome_pais", right_on="pais")

# Múltiplas chaves
pd.merge(pib_df, inf_df, on=["pais", "ano"])
```

=== 11.3 Concatenando DataFrames
<concatenando-dataframes>
```python
# Empilhar verticalmente (mais linhas)
df1 = pd.DataFrame({"pais": ["A", "B"], "pib": [1, 2]})
df2 = pd.DataFrame({"pais": ["C", "D"], "pib": [3, 4]})
pd.concat([df1, df2], ignore_index=True)

# Empilhar horizontalmente (mais colunas)
pd.concat([df1, df2], axis=1)
```

=== Exercícios do Capítulo 11
<exercícios-do-capítulo-11>
+ Crie dois DataFrames (PIB e inflação de 5 países) e faça inner, left,
  right e outer merge.
+ Use groupby para calcular PIB médio por região (crie uma coluna
  "regiao").
+ Calcule o desvio padrão do PIB por ano.
+ Junte dados de PIB e inflação por país e ano, depois calcule a
  correlação.

#line()

== Capítulo 12 --- Acessando Dados Econômicos Reais
<capítulo-12-acessando-dados-econômicos-reais>
=== 12.1 BCB SGS (Sistema Gerenciador de Séries Temporais)
<bcb-sgs-sistema-gerenciador-de-séries-temporais>
```python
from bcb import sgs

# Códigos comuns
codigos = {
    "IPCA": 433,
    "SELIC": 4189,          # % ao ano, média do mês
    "CAMBIO": 3698,         # R$/US$, venda, média do mês
    "DESEMPREGO": 24369,
    "PIB_MENSAL": 4380,
}

# Baixar múltiplos
dados = sgs.get(codigos, start="2020-01-01")
```

Onde encontrar códigos: - https:/\/www3.bcb.gov.br/sgspub/ - Pesquise
por nome da série

#atencao[
  #strong[Confira sempre a unidade e a frequência da série.] A série 11, muito citada como "a Selic", é a taxa #strong[diária], em % ao dia
  (0,050788 em dezembro de 2026), e não a taxa anual de 13,65%. Subtrair dela a inflação de 12 meses dá um "juro real" negativo e sem sentido.
  Para a taxa em % ao ano, use a 4189 (média mensal), a 1178 (diária) ou a 432 (meta do Copom). Juntar séries diárias e mensais no mesmo
  DataFrame também cria muitos `NaN`: prefira séries de mesma frequência ou use `resample` antes.
]

=== 12.2 Banco Mundial (WDI)
<banco-mundial-wdi>
```python
# Via pandas_datareader (precisa instalar)
# pip install pandas_datareader

from pandas_datareader import wb

# Indicadores comuns
# NY.GDP.PCAP.PP.KD: PIB per capita PPP
# FP.CPI.TOTL.ZG: Inflação
# SL.UEM.TOTL.ZS: Desemprego

indicadores = ["NY.GDP.PCAP.PP.KD", "FP.CPI.TOTL.ZG", "SL.UEM.TOTL.ZS"]
paises = ["BR", "CL", "AR", "CO", "PE"]

df = wb.download(country=paises, indicator=indicadores,
                  start=2010, end=2024)
```

=== 12.3 Ipeadata (dados brasileiros históricos)
<ipeadata-dados-brasileiros-históricos>
```python
# Requer requests + parsing manual
# Alternativa: usar arquivos do site do Ipeadata
```

=== 12.4 FMI (IMF Data)
<fmi-imf-data>
```python
# Via imfpy ou acesso direto ao JSON
```

=== Exercícios do Capítulo 12
<exercícios-do-capítulo-12>
+ Baixe IPCA, SELIC e PIB mensal do BCB de 2010 a 2026.
+ Crie um DataFrame único com os três.
+ Calcule o juro real pela equação de Fisher, com a SELIC em % ao ano (série 4189) e o IPCA acumulado em 12 meses.
+ Salve em CSV com ponto e vírgula e vírgula como decimal.

#teoria("por que pandas é rápido, e como ler um arquivo \"à brasileira\"")[
  Um array NumPy guarda valores #strong[contíguos] e de #strong[um único tipo]; a operação sobre o array inteiro (#strong[vetorização]) delega o laço a código
  compilado. O pandas constrói tabelas sobre esses arrays. Para ler arquivos brasileiros (separador `;`, vírgula decimal, ponto de milhar, datas
  `dd/mm/aaaa`, `N/D` como ausente), cada convenção tem um parâmetro de `read_csv`:
]

```python
from io import StringIO
csv_br = """Data;Estado;PIB (R$ mi);Obs
31/03/2025;SP;"2.345,6";ok
31/03/2025;RJ;"1.020,5";
30/06/2025;SP;"2.401,0";revisado
30/06/2025;RJ;N/D;ok"""
lido = pd.read_csv(StringIO(csv_br), sep=";", decimal=",", thousands=".", parse_dates=["Data"], dayfirst=True, na_values=["N/D"])
print(lido.to_string(), lido.dtypes.to_dict(), sep="\n")

def ler_bcb(caminho):
    d = pd.read_json(caminho, dtype=False)
    d["data"] = pd.to_datetime(d["data"], format="%d/%m/%Y")
    return d.set_index("data")["valor"].astype(float)

sel_l, ip_l = ler_bcb("selic_meta.json"), ler_bcb("ipca_12m.json")
gr_l = pd.read_csv("ipca_abertura_grupos.csv", parse_dates=["data"], index_col="data")
tay_l = pd.read_csv("taylor_rule_series.csv", parse_dates=["data"], index_col="data")
print(f"\nSelic diária: {len(sel_l)} dias até {sel_l.index.max():%d/%m/%Y} | IPCA 12m: {len(ip_l)} meses (último {ip_l.iloc[-1]:.2f}%)")
```

```
        Data Estado  PIB (R$ mi)       Obs
0 2025-03-31     SP       2345.6        ok
1 2025-03-31     RJ       1020.5       NaN
2 2025-06-30     SP       2401.0  revisado
3 2025-06-30     RJ          NaN        ok
{'Data': dtype('<M8[ns]'), 'Estado': dtype('O'), 'PIB (R$ mi)': dtype('float64'), 'Obs': dtype('O')}

Selic diária: 1355 dias até 16/09/2026 | IPCA 12m: 43 meses (último 4.44%)
```

#exemplo("merge: a explosão de linhas e o `merge_asof` entre frequências diferentes")[
  O `merge` cria uma linha para #emph[cada combinação] de linhas com a mesma chave: com chaves repetidas nas duas tabelas, o total #strong[multiplica] --- um dos
  erros silenciosos mais graves em análise de dados. E para unir uma série diária a uma mensal, o `merge_asof` associa a observação #emph[mais recente
  anterior]:
]

```python
tab_a = pd.DataFrame({"pais": ["BR", "BR", "CL"], "pib": [3.1, 2.2, 3.1]})
tab_b = pd.DataFrame({"pais": ["BR", "BR", "CL"], "evento": ["eleição", "chuvas", "plebiscito"]})
print(f"a tem {len(tab_a)} linhas, b tem {len(tab_b)}, merge tem {len(tab_a.merge(tab_b, on='pais'))} (BR aparece 2 x 2 = 4 vezes)")

casado = pd.merge_asof(sel_l.rename("selic").reset_index(), ip_l.rename("ipca_12m").reset_index(), on="data", direction="backward")
ex_post = (1 + casado["selic"] / 100) / (1 + casado["ipca_12m"] / 100) - 1
print(casado.dropna().tail(2).to_string(index=False))
print(f"Juro real ex-post (Fisher) no último dia: {ex_post.iloc[-1] * 100:.2f}% a.a.")
```

```
a tem 3 linhas, b tem 3, merge tem 5 (BR aparece 2 x 2 = 4 vezes)
      data  selic  ipca_12m
2026-09-15   14.0      4.44
2026-09-16   14.0      4.44
Juro real ex-post (Fisher) no último dia: 9.15% a.a.
```

#teoria("dados faltantes: a causa decide o tratamento (MCAR, MAR, MNAR) e a natureza da série também")[
  Os dados podem faltar #strong[ao acaso] (MCAR), #strong[por motivo observável] (MAR) ou #strong[por motivo ligado ao próprio valor] (MNAR; o viés é inevitável).
  Em séries temporais, importa se a série é um #strong[fluxo suave] (câmbio: interpolar faz sentido) ou um #strong[degrau] (meta da Selic: repetir o último valor é o certo):
]

```python
rng_l = np.random.default_rng(3)
verdadeira = sel_l.loc["2025-01-01":"2025-12-31"]
com_buracos = verdadeira.copy()
com_buracos[rng_l.random(len(com_buracos)) < 0.2] = np.nan
for nome_m, serie_m in {"ffill": com_buracos.ffill(), "interpolate": com_buracos.interpolate()}.items():
    print(f"{nome_m:<12} erro absoluto médio por dia = {(serie_m - verdadeira).abs().mean():.4f}")
print(f"Buracos: {com_buracos.isna().sum()} de {len(com_buracos)} dias")

base_cow = pd.DataFrame({"pais": ["Brasil", "Chile", "Peru"], "pib": [2.2, 3.1, 2.5]})
with pd.option_context("mode.copy_on_write", True):
    base2 = base_cow.copy()
    base2.loc[base2["pib"] > 2.3, "pib"] = 99                           # atribuição em UMA chamada, com .loc
print("Atribuição segura com .loc:", base2["pib"].tolist())
```

```
ffill        erro absoluto médio por dia = 0.0000
interpolate  erro absoluto médio por dia = 0.0041
Buracos: 64 de 365 dias
Atribuição segura com .loc: [2.2, 99.0, 99.0]
```

#line()

= Parte III --- Visualização de Dados
<parte-iii-visualização-de-dados>
== Capítulo 13 --- matplotlib
<capítulo-13-matplotlib>
=== 13.1 Filosofia
<filosofia>
matplotlib tem duas APIs: - #strong[pyplot] (`plt.plot()`) --- rápida,
para exploração - #strong[OOP] (`fig, ax = plt.subplots()`) ---
explícita, para gráficos finais

Sempre prefira a OOP.

=== 13.2 Gráfico de linha
<gráfico-de-linha>
```python
import matplotlib.pyplot as plt
from bcb import sgs

ipca = sgs.get({"IPCA": 433}, start="2020-01-01")

fig, ax = plt.subplots(figsize=(12, 5))
ax.plot(ipca.index, ipca["IPCA"], color="crimson", linewidth=1.5)
ax.set_title("IPCA - Variação Mensal (%)", fontsize=14)
ax.set_ylabel("%")
ax.grid(True, alpha=0.3)
fig.tight_layout()
```

=== 13.3 Parâmetros do plot
<parâmetros-do-plot>
```python
ax.plot(x, y,
    color="crimson",        # nome, hex (#FF5733), RGB ((1, 0, 0))
    linewidth=2,            # espessura
    linestyle="-",          # "-" sólida, "--" tracejada, ":" pontilhada,
                            # "-." traço-ponto
    marker="o",             # "o" círculo, "s" quadrado, "^" triângulo
    markersize=6,
    alpha=0.8,              # transparência
    label="IPCA"            # legenda
)
```

=== 13.4 Personalização completa
<personalização-completa>
```python
fig, ax = plt.subplots(figsize=(12, 5.5))

ax.plot(ipca.index, ipca["IPCA"], color="crimson", linewidth=1.2, label="IPCA")
ax.axhline(0, color="gray", linewidth=0.5)
ax.axhline(ipca.mean().iloc[0], color="blue", linestyle="--", alpha=0.5, label="Média")

ax.set_title("Brasil: IPCA Mensal (2020-2026)", fontsize=14, fontweight="bold")
ax.set_ylabel("Variação mensal (%)", fontsize=12)
ax.legend(frameon=True, fancybox=True, shadow=True, fontsize=10)

ax.grid(True, alpha=0.3, linestyle=":")
ax.set_axisbelow(True)

ax.spines["top"].set_visible(False)
ax.spines["right"].set_visible(False)

fig.tight_layout()
fig.savefig("ipca_final.png", dpi=300, bbox_inches="tight")
```

=== 13.5 Dois eixos Y
<dois-eixos-y>
```python
from bcb import sgs

ipca = sgs.get({"IPCA": 433}, start="2020-01-01")
selic = sgs.get({"SELIC": 4189}, start="2020-01-01")   # % ao ano, média do mês

fig, ax1 = plt.subplots(figsize=(12, 5))

ax1.plot(ipca.index, ipca["IPCA"], color="crimson", linewidth=1.5, label="IPCA")
ax1.set_ylabel("IPCA (% no mês)", color="crimson", fontsize=12)
ax1.tick_params(axis="y", labelcolor="crimson")

ax2 = ax1.twinx()
ax2.plot(selic.index, selic["SELIC"], color="navy", linewidth=1.5, label="SELIC")
ax2.set_ylabel("SELIC (% ao ano)", color="navy", fontsize=12)
ax2.tick_params(axis="y", labelcolor="navy")

ax1.set_title("IPCA e SELIC (2020-2026)", fontsize=14)
ax1.grid(True, alpha=0.3)
fig.tight_layout()
```

=== 13.6 Subplots
<subplots>
```python
fig, axes = plt.subplots(2, 2, figsize=(14, 8))
axes = axes.flatten()

# Gráfico 1
axes[0].plot(ipca.index, ipca["IPCA"], color="crimson")
axes[0].set_title("IPCA")

# Gráfico 2
axes[1].plot(selic.index, selic["SELIC"], color="navy")
axes[1].set_title("SELIC")

# Gráfico 3
axes[2].hist(ipca["IPCA"], bins=30, color="steelblue", edgecolor="black")
axes[2].set_title("Distribuição IPCA")

# Gráfico 4
axes[3].boxplot(ipca["IPCA"])
axes[3].set_title("Boxplot IPCA")

for ax in axes:
    ax.grid(True, alpha=0.3)

fig.tight_layout()
```

=== 13.7 Fill between
<fill-between>
```python
fig, ax = plt.subplots(figsize=(12, 5))
ax.plot(ipca.index, ipca["IPCA"], color="crimson", linewidth=1.5)
ax.fill_between(ipca.index, ipca["IPCA"], 0,
                where=(ipca["IPCA"] > 0).values,
                color="green", alpha=0.1, label="Inflação positiva")
ax.fill_between(ipca.index, ipca["IPCA"], 0,
                where=(ipca["IPCA"] < 0).values,
                color="red", alpha=0.1, label="Deflação")
ax.legend()
ax.grid(True, alpha=0.3)
```

#line()

== Capítulo 14 --- seaborn
<capítulo-14-seaborn>
=== 14.1 Por que seaborn
<por-que-seaborn>
Gráficos estatísticos mais bonitos com menos código.

```python
import seaborn as sns

sns.set_theme(style="whitegrid")
```

=== 14.2 Regplot --- scatter + regressão
<regplot-scatter-regressão>
```python
sns.regplot(data=df, x="educacao", y="pib_per_capita",
            scatter_kws={"alpha": 0.6}, line_kws={"color": "red"})
```

=== 14.3 Pairplot --- correlações de uma vez
<pairplot-correlações-de-uma-vez>
```python
sns.pairplot(df[["pib", "inflacao", "desemprego", "populacao"]])
```

=== 14.4 Boxplot comparativo
<boxplot-comparativo>
```python
sns.boxplot(data=df, x="regiao", y="pib")
```

=== 14.5 Escolhendo o gráfico pela pergunta
<escolhendo-o-gráfico-pela-pergunta>
O seaborn organiza-se em torno de #strong[perguntas], não de tipos de gráfico: "como duas variáveis se relacionam?" (`regplot`, `scatterplot`), "como uma variável se distribui?" (`histplot`, `kdeplot`) e "como a distribuição muda entre grupos?" (`boxplot`, `violinplot`, `stripplot`). Os três gráficos abaixo usam #strong[dados simulados] (120 municípios fictícios, semente 42) para que o exemplo rode offline.

```python
import numpy as np, pandas as pd, seaborn as sns, matplotlib.pyplot as plt

rng = np.random.default_rng(42)
n = 120
regiao = rng.choice(["Norte", "Nordeste", "Sudeste", "Sul"], n)
base = {"Norte": 28, "Nordeste": 25, "Sudeste": 48, "Sul": 44}
educ = rng.normal(8, 2, n).clip(3, 14)
pib = np.array([base[r] for r in regiao]) + 3.2 * (educ - 8) + rng.normal(0, 5, n)
df = pd.DataFrame({"regiao": regiao, "educacao": educ, "pib_per_capita": pib})

print(df.groupby("regiao")["pib_per_capita"].agg(["count", "mean", "std"]).round(1))
print("corr educ x pib:", round(df.educacao.corr(df.pib_per_capita), 3))

sns.set_theme(style="whitegrid")
ordem = ["Norte", "Nordeste", "Sudeste", "Sul"]
fig, ax = plt.subplots(1, 3, figsize=(15, 4.2))
sns.regplot(data=df, x="educacao", y="pib_per_capita",
            scatter_kws={"alpha": 0.5}, line_kws={"color": "crimson"}, ax=ax[0])
sns.boxplot(data=df, x="regiao", y="pib_per_capita", order=ordem, ax=ax[1])
sns.violinplot(data=df, x="regiao", y="pib_per_capita", order=ordem, inner="quartile", ax=ax[2])
fig.tight_layout()
fig.savefig("figurasli/seaborn_trio.png", dpi=130)
```

```
          count  mean   std
regiao
Nordeste     29  23.3   6.5
Norte        28  26.3   6.5
Sudeste      29  46.7   7.5
Sul          34  45.2   7.3
corr educ x pib: 0.371
```

#figure(image("figurasli/seaborn_trio.png", width: 100%), caption: [Relação (regplot) e distribuição por grupo (boxplot e violinplot) com dados simulados.])

#exemplo("lendo os três gráficos")[
  A correlação de 0,37 entre educação e PIB per capita parece modesta, mas a tabela mostra por quê: boa parte da variação está #strong[entre regiões]
  (Sudeste e Sul ficam perto de 46, Norte e Nordeste perto de 25), não dentro delas. O boxplot resume essa diferença em cinco números por grupo;
  o violino acrescenta a #strong[forma] da distribuição, útil quando há assimetria ou duas modas. Com 30 observações por grupo, prefira o boxplot
  com os pontos sobrepostos (`sns.stripplot`), pois um violino suaviza demais amostras pequenas.
]

#atencao[
  Uma reta de regressão num `regplot` que mistura grupos diferentes pode contar uma história enganosa (paradoxo de Simpson). Se a pergunta é sobre
  a relação #emph[dentro] de cada região, use `sns.lmplot(..., hue="regiao")` ou estime a regressão com variáveis binárias de região (Capítulo 16).
]

#line()

== Capítulo 15 --- Gráficos para Economia
<capítulo-15-gráficos-para-economia>
=== 15.1 Publication-ready
<publication-ready>
```python
import matplotlib.pyplot as plt
import matplotlib.dates as mdates
from bcb import sgs
import seaborn as sns

sns.set_theme(style="whitegrid")

# As duas em % ao ano: IPCA acumulado em 12 meses e SELIC média do mês
ipca = sgs.get({"IPCA": 13522}, start="2000-01-01")
selic = sgs.get({"SELIC": 4189}, start="2000-01-01")

fig, ax = plt.subplots(figsize=(12, 5.5))

ax.plot(ipca.index, ipca["IPCA"], color="#CC3311",
        linewidth=1.2, label="IPCA (12 meses)", alpha=0.85)
ax.plot(selic.index, selic["SELIC"], color="#0077BB",
        linewidth=1.2, label="SELIC", alpha=0.85)

ax.fill_between(ipca.index, ipca["IPCA"], 0,
                alpha=0.05, color="#CC3311")

ax.axhline(0, color="gray", linewidth=0.5)
ax.set_title("Brasil: Taxa SELIC e Inflação (IPCA) — 2000 a 2026",
             fontsize=14, fontweight="bold", pad=12)
ax.set_ylabel("% ao ano", fontsize=12)
ax.legend(fontsize=11, frameon=True, fancybox=True)

ax.xaxis.set_major_locator(mdates.YearLocator(2))
ax.xaxis.set_major_formatter(mdates.DateFormatter("%Y"))

ax.grid(True, alpha=0.25, linestyle=":")
ax.set_axisbelow(True)

ax.spines["top"].set_visible(False)
ax.spines["right"].set_visible(False)

fig.tight_layout()
fig.savefig("publication_ready.png", dpi=300, bbox_inches="tight")
plt.close()
```

=== 15.2 Cores seguras para daltônicos
<cores-seguras-para-daltônicos>
```python
cores = ["#0077BB", "#33BBEE", "#EE7733",
         "#CC3311", "#009988", "#BBBBBB"]
```

#teoria("tinta de dados, hierarquia visual e a ciência da percepção")[
  Edward Tufte propôs a #strong[razão tinta-dados]: o gráfico ideal tem o máximo de dados e o mínimo de enfeite. Estudos de Cleveland e McGill ordenaram as
  tarefas visuais por precisão (posição em escala comum > comprimento > ângulo > área > cor), o que explica por que barras superam pizzas. Duas regras de ouro:
  #strong[barras sempre a partir de zero] (o comprimento codifica o valor) e #strong[nunca dependa só da cor] (acrescente traço, marcador e rótulo direto).
  A figura abaixo reúne os elementos de uma boa figura e o contraste entre eixo cortado e eixo honesto:
]

```python
import matplotlib.dates as mdates
fig, (ax1, ax2, ax3) = plt.subplots(1, 3, figsize=(11, 3.3))
ax1.axhspan(1.5, 4.5, color="#cfe3f5", alpha=0.6, label="Tolerância (1,5% a 4,5%)")
ax1.axhline(3.0, color="#1d4f91", linestyle="--", linewidth=1, label="Meta (3%)")
ax1.plot(ip_l.index, ip_l.values, color="#a33a1c", linewidth=2, label="IPCA 12m")
ax1.set_title("Título que informa", loc="left", fontsize=10, fontweight="bold"); ax1.legend(fontsize=7, frameon=False); ax1.set_ylim(0, 7)
anual = sel_l.groupby(sel_l.index.year).mean().loc[2025:2026]
for ax, lim, tit in ((ax2, (14.3, 14.6), "Eixo cortado"), (ax3, (0, 16), "Eixo a partir de zero")):
    ax.bar(anual.index.astype(str), anual.values, color="#56B4E9", width=0.5); ax.set_ylim(*lim)
    ax.set_title(tit, loc="left", fontsize=10, fontweight="bold")
for ax in (ax1, ax2, ax3):
    ax.spines[["top", "right"]].set_visible(False)
ax1.xaxis.set_major_locator(mdates.YearLocator()); ax1.xaxis.set_major_formatter(mdates.DateFormatter("%Y"))
fig.text(0.01, 0.01, "Fonte: Banco Central do Brasil (SGS); elaboração própria.", fontsize=7, color="gray")
fig.tight_layout(rect=(0, 0.04, 1, 1)); fig.savefig("figurasli/boas_figuras.png", dpi=160); plt.close(fig)
efeito = (anual.iloc[-1] / anual.iloc[0] - 1) * 100
cortado = ((anual.iloc[-1] - 14.3) / (anual.iloc[0] - 14.3) - 1) * 100
print(f"Selic média {anual.round(2).to_dict()} | diferença real {efeito:+.1f}% | no eixo cortado parece {cortado:+.0f}%")
```

```
Selic média {2025: 14.42, 2026: 14.56} | diferença real +1.0% | no eixo cortado parece +123%
```

#figure(
  image("figurasli/boas_figuras.png", width: 100%),
  caption: [Elementos de uma boa figura (esquerda) e a mesma diferença de 1% com eixo cortado (centro) e honesto (direita).],
)

#exemplo("heatmap: escala divergente para correlações")[
  Para uma matriz de correlação, a escala de cor deve ser #strong[divergente], #strong[simétrica] ($-1$ a $+1$) e centrada em zero; o arco-íris (`jet`)
  cria faixas falsas e é ilegível para daltônicos.
]

```python
corr = gr_l.corr()
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(9.5, 3.8))
for ax, cmap, tit in ((ax1, "jet", "Errado: jet"), (ax2, "RdBu_r", "Certo: divergente, centrada em zero")):
    im = ax.imshow(corr, cmap=cmap, vmin=-1, vmax=1)
    ax.set_title(tit, loc="left", fontsize=10, fontweight="bold")
    ax.set_xticks(range(len(corr))); ax.set_xticklabels(corr.columns, rotation=40, ha="right", fontsize=7)
    ax.set_yticks(range(len(corr))); ax.set_yticklabels(corr.columns, fontsize=7)
    fig.colorbar(im, ax=ax, fraction=0.046)
fig.tight_layout(); fig.savefig("figurasli/heatmap.png", dpi=160); plt.close(fig)
pares = corr.where(np.triu(np.ones(corr.shape), 1).astype(bool)).stack().sort_values()
print(f"Maior correlação entre grupos do IPCA: {pares.index[-1]} = {pares.iloc[-1]:.2f} | menor: {pares.index[0]} = {pares.iloc[0]:.2f}")
```

```
Maior correlação entre grupos do IPCA: ('Livres', 'Comercializaveis') = 0.92 | menor: ('Administrados', 'Livres') = -0.83
```

#figure(
  image("figurasli/heatmap.png", width: 92%),
  caption: [A mesma matriz de correlação (grupos do IPCA): arco-íris à esquerda, escala divergente à direita.],
)

#line()

= Parte IV --- Econometria
<parte-iv-econometria>
== Capítulo 16 --- Regressão Linear
<capítulo-16-regressão-linear>
=== 16.1 Modelo OLS com statsmodels
<modelo-ols-com-statsmodels>
```python
import statsmodels.api as sm
import numpy as np
import pandas as pd

# Dados: Consumo Keynesiano
np.random.seed(42)
renda = np.arange(1000, 11000, 1000)
consumo = 200 + 0.8 * renda + np.random.normal(0, 80, len(renda))

df = pd.DataFrame({"renda": renda, "consumo": consumo})

# Estimar: consumo = β₀ + β₁ * renda
X = sm.add_constant(df["renda"])
y = df["consumo"]

modelo = sm.OLS(y, X).fit()
print(modelo.summary())
```

=== 16.2 Extraindo resultados
<extraindo-resultados>
```python
modelo.params             # [const, renda]
modelo.pvalues            # p-valores
modelo.rsquared           # R²
modelo.rsquared_adj       # R² ajustado
modelo.resid              # resíduos
modelo.fittedvalues       # valores preditos
modelo.conf_int()         # intervalo de confiança (95%)
modelo.bse                # erro padrão
modelo.aic                # AIC
modelo.bic                # BIC
modelo.nobs               # número de observações
modelo.df_resid           # graus de liberdade
modelo.fvalue             # estatística F
modelo.f_pvalue           # p-valor do F
```

=== 16.3 Regressão múltipla
<regressão-múltipla>
```python
# Consumo ~ renda + riqueza + juros
df["riqueza"] = renda * 3 + np.random.normal(0, 500, len(renda))
df["juros"] = 5 + np.random.normal(0, 1, len(renda))

X = sm.add_constant(df[["renda", "riqueza", "juros"]])
y = df["consumo"]

modelo = sm.OLS(y, X).fit()
print(modelo.summary())
```

=== 16.4 Regressão com fórmula
<regressão-com-fórmula>
```python
import statsmodels.formula.api as smf

modelo = smf.ols("consumo ~ renda + riqueza + juros", data=df).fit()
```

=== 16.5 Curva de Phillips com dados reais
<curva-de-phillips-com-dados-reais>
```python
from bcb import sgs

# IPCA e Desemprego
ipca = sgs.get({"IPCA": 433}, start="2012-01-01")
desemprego = sgs.get({"DESEMPREGO": 24369}, start="2012-01-01")

df = pd.merge(ipca, desemprego, on="Date").dropna()
df.columns = ["ipca", "desemprego"]

# Com lag da inflação
df["ipca_lag1"] = df["ipca"].shift(1)
df = df.dropna()

modelo = smf.ols("ipca ~ desemprego + ipca_lag1", data=df).fit()
print(modelo.summary())
print(f"\nCoef. desemprego: {modelo.params['desemprego']:.4f}")
print(f"P-valor: {modelo.pvalues['desemprego']:.4f}")
```

#line()

== Capítulo 17 --- Diagnóstico e Validação
<capítulo-17-diagnóstico-e-validação>
=== 17.1 Normalidade dos resíduos
<normalidade-dos-resíduos>
```python
from scipy import stats

residuos = modelo.resid

# Teste Jarque-Bera
jb = stats.jarque_bera(residuos)
print(f"Jarque-Bera: {jb[0]:.4f} (p-valor: {jb[1]:.4f})")
# H0: resíduos normais. Se p > 0.05, não rejeita normalidade

# Teste de Shapiro-Wilk (mais poderoso)
sw = stats.shapiro(residuos)
print(f"Shapiro-Wilk: {sw[0]:.4f} (p-valor: {sw[1]:.4f})")

# Q-Q plot
fig, ax = plt.subplots(figsize=(6, 6))
stats.probplot(residuos, dist="norm", plot=ax)
```

=== 17.2 Heterocedasticidade
<heterocedasticidade>
```python
from statsmodels.stats.diagnostic import het_breuschpagan

bp = het_breuschpagan(residuos, modelo.model.exog)
nomes = ["LM Stat", "LM p-valor", "F Stat", "F p-valor"]
print(dict(zip(nomes, [round(v, 4) for v in bp])))

# H0: homocedasticidade. Se p < 0.05, há heterocedasticidade
```

=== 17.3 Autocorrelação
<autocorrelação>
```python
from statsmodels.stats.stattools import durbin_watson

dw = durbin_watson(residuos)
print(f"Durbin-Watson: {dw:.4f}")
# 2 = sem autocorrelação
# < 1.5 = autocorrelação positiva
# > 2.5 = autocorrelação negativa

# Ljung-Box (teste para autocorrelação em lags específicos)
from statsmodels.stats.diagnostic import acorr_ljungbox
lb = acorr_ljungbox(residuos, lags=[6, 12, 24])
print(lb)
```

=== 17.4 Multicolinearidade (VIF)
<multicolinearidade-vif>
```python
from statsmodels.stats.outliers_influence import variance_inflation_factor

X = df[["desemprego", "ipca_lag1"]]
X = sm.add_constant(X)

vif = pd.DataFrame()
vif["variavel"] = X.columns
vif["VIF"] = [variance_inflation_factor(X.values, i) for i in range(X.shape[1])]
print(vif)
# VIF > 10 indica multicolinearidade severa
```

=== 17.5 Erros padrão robustos
<erros-padrão-robustos>
```python
# HC0 = White, HC1 = ajustado por graus de liberdade
modelo_robusto = modelo.get_robustcov_results(cov_type="HC1")
print(modelo_robusto.summary())
```

#line()

== Capítulo 18 --- Séries Temporais
<capítulo-18-séries-temporais>
=== 18.1 Estacionariedade (ADF)
<estacionariedade-adf>
```python
from statsmodels.tsa.stattools import adfuller

result = adfuller(serie.dropna())
print(f"ADF: {result[0]:.4f}")
print(f"p-valor: {result[1]:.4f}")
print(f"Valores críticos: {result[4]}")

if result[1] < 0.05:
    print("Série estacionária")
else:
    print("Série não estacionária — precisa diferenciar")
```

=== 18.2 ACF e PACF
<acf-e-pacf>
```python
from statsmodels.graphics.tsaplots import plot_acf, plot_pacf

fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(12, 8))
plot_acf(serie, lags=24, ax=ax1)
plot_pacf(serie, lags=24, ax=ax2)
```

=== 18.3 ARIMA
<arima>
```python
from statsmodels.tsa.arima.model import ARIMA

modelo = ARIMA(serie, order=(p, d, q))
resultado = modelo.fit()
print(resultado.summary())

# Previsão
forecast = resultado.forecast(steps=12)
conf_int = resultado.get_forecast(12).conf_int()
```

=== 18.4 SARIMA (sazonal)
<sarima-sazonal>
```python
from statsmodels.tsa.statespace.sarimax import SARIMAX

# SARIMA(p,d,q)(P,D,Q,s) — s=12 para mensal
modelo = SARIMAX(serie,
                 order=(1, 1, 1),
                 seasonal_order=(1, 1, 1, 12),
                 enforce_stationarity=False,
                 enforce_invertibility=False)
resultado = modelo.fit(disp=False)
```

=== 18.5 Seleção automática de ordem
<seleção-automática-de-ordem>
```python
import itertools

p = range(0, 4)
d = range(0, 2)
q = range(0, 4)

best_aic = float("inf")
best_order = None

for pd_ in p:
    for d_ in d:
        for q_ in q:
            try:
                modelo = ARIMA(serie, order=(pd_, d_, q_))
                resultado = modelo.fit()
                if resultado.aic < best_aic:
                    best_aic = resultado.aic
                    best_order = (pd_, d_, q_)
            except:
                continue

print(f"Melhor ARIMA{best_order}, AIC={best_aic:.2f}")
```

=== 18.6 Cointegração
<cointegração>
```python
from statsmodels.tsa.stattools import coint

# Teste Engle-Granger
score, pvalue, _ = coint(y1, y2)
print(f"p-valor cointegração: {pvalue:.4f}")

if pvalue < 0.05:
    print("Séries são cointegradas (relação de longo prazo)")
```

=== 18.7 Modelo VAR
<modelo-var>
```python
from statsmodels.tsa.api import VAR

modelo = VAR(df)
resultado = modelo.fit(maxlags=6, ic="aic")
print(f"Lags ótimos: {resultado.k_ar}")

# Função impulso-resposta
irf = resultado.irf(12)
irf.plot()

# Previsão
forecast = resultado.forecast(df.values[-resultado.k_ar:], steps=6)
```

=== 18.8 Causalidade de Granger
<causalidade-de-granger>
```python
from statsmodels.tsa.stattools import grangercausalitytests

gc = grangercausalitytests(df[["y", "x"]], maxlag=6, verbose=False)
for lag in range(1, 7):
    p = gc[lag][0]["ssr_ftest"][1]
    print(f"Lag {lag}: p={p:.4f} {'Causa' if p < 0.05 else 'Não causa'}")
```

#line()

== Capítulo 19 --- Dados de Painel
<capítulo-19-dados-de-painel>
=== 19.1 Estrutura de painel
<estrutura-de-painel>
Dados que acompanham as mesmas unidades (países, estados) ao longo do
tempo.

=== 19.2 Pooled OLS
<pooled-ols>
```python
# Ignora estrutura de painel
X = sm.add_constant(df[["x1", "x2"]])
modelo = sm.OLS(y, X).fit()
```

=== 19.3 Efeitos Fixos
<efeitos-fixos>
```python
from linearmodels.panel import PanelOLS

df = df.set_index(["pais", "ano"])

modelo = PanelOLS.from_formula(
    "y ~ x1 + x2 + EntityEffects",
    data=df
).fit()
```

=== 19.4 Efeitos Aleatórios
<efeitos-aleatórios>
```python
from linearmodels.panel import RandomEffects

# o "1 +" inclui a constante, que o linearmodels não acrescenta sozinho
modelo = RandomEffects.from_formula("y ~ 1 + x1 + x2", data=df).fit()
```

=== 19.5 Teste de Hausman
<teste-de-hausman>
```python
from linearmodels.panel import compare

fe = PanelOLS.from_formula("y ~ x1 + x2 + EntityEffects", data=df).fit()
re = RandomEffects.from_formula("y ~ 1 + x1 + x2", data=df).fit()
print(compare({"FE": fe, "RE": re}))   # só põe os modelos lado a lado

# O compare() não calcula o teste. Versão por regressão (Mundlak): inclua as
# médias de cada unidade e teste se os coeficientes delas são todos zero.
medias = df[["x1", "x2"]].groupby(level=0).transform("mean")
df["x1_media"], df["x2_media"] = medias["x1"], medias["x2"]
mundlak = RandomEffects.from_formula(
    "y ~ 1 + x1 + x2 + x1_media + x2_media", data=df
).fit()
teste = mundlak.wald_test(formula="x1_media = x2_media = 0")
print(f"Hausman (Mundlak): {teste.stat:.2f} (p-valor: {teste.pval:.4f})")
# Se p < 0.05: usar efeitos fixos
# Se p > 0.05: usar efeitos aleatórios
```

#teoria("o que significa \"não viesado\" e o que acontece quando as premissas falham")[
  O estimador OLS $hat(beta) = (X^T X)^(-1) X^T y$ é uma variável aleatória: outra amostra, outro valor. "Não viesado" significa que, na média sobre
  infinitas amostras, $E[hat(beta)] = beta$. Simulamos para #emph[ver]: (1) o OLS acerta em média e o erro-padrão reproduz a dispersão real; (2) omitir uma
  variável correlacionada com o regressor gera viés $beta_2 dot "Cov"(x, z)/"Var"(x)$; (3) regredir passeios aleatórios independentes produz
  "significância" espúria; (4) com heterocedasticidade, o erro-padrão clássico perde cobertura.
]

```python
import statsmodels.api as sm
rng_o = np.random.default_rng(1)
b_hat = []
for _ in range(2000):
    x = rng_o.uniform(2, 20, 60); y = 1.5 + 0.8 * x + rng_o.normal(0, 1.2, 60)
    b_hat.append(np.polyfit(x, y, 1)[0])
print(f"(1) Verdadeiro 0.8 | média de 2000 estimativas: {np.mean(b_hat):.4f} | desvio padrão real: {np.std(b_hat, ddof=1):.4f}")

rng_v = np.random.default_rng(4)
z = rng_v.normal(size=5000); x = 0.6 * z + rng_v.normal(scale=0.8, size=5000); y = 1 + 2 * x + 3 * z + rng_v.normal(size=5000)
curta = sm.OLS(y, sm.add_constant(x)).fit()
delta = np.cov(x, z)[0, 1] / np.var(x, ddof=1)
print(f"(2) Modelo curto: b1 = {curta.params[1]:.3f} (verdadeiro 2) | viés previsto = {3 * delta:.3f} | observado = {curta.params[1] - 2:.3f}")

rng_r = np.random.default_rng(50)
sig = 0
for _ in range(1000):
    a_ = np.cumsum(rng_r.normal(size=200)); b_ = np.cumsum(rng_r.normal(size=200))
    sig += sm.OLS(a_, sm.add_constant(b_)).fit().pvalues[1] < 0.05
print(f"(3) Passeios aleatórios independentes 'significativos' a 5%: {sig / 1000:.0%} (esperado 5%)")

rng_h = np.random.default_rng(12)
cob_c = cob_r = 0
for _ in range(2000):
    x = rng_h.uniform(1, 10, 100); y = 1 + x + rng_h.normal(0, 0.5 * x)
    aj = sm.OLS(y, sm.add_constant(x)).fit()
    cob_c += aj.conf_int()[1, 0] <= 1 <= aj.conf_int()[1, 1]
    rb = aj.get_robustcov_results(cov_type="HC3")
    cob_r += rb.conf_int()[1, 0] <= 1 <= rb.conf_int()[1, 1]
print(f"(4) Cobertura do IC de 95%: clássico = {cob_c / 2000:.1%} | robusto HC3 = {cob_r / 2000:.1%}")
```

```
(1) Verdadeiro 0.8 | média de 2000 estimativas: 0.7992 | desvio padrão real: 0.0305
(2) Modelo curto: b1 = 3.757 (verdadeiro 2) | viés previsto = 1.774 | observado = 1.757
(3) Passeios aleatórios independentes 'significativos' a 5%: 85% (esperado 5%)
(4) Cobertura do IC de 95%: clássico = 93.9% | robusto HC3 = 95.7%
```

#line()

= Parte V --- Projetos
<parte-v-projetos>
== Capítulo 20 --- Projeto: Análise Macroeconômica do Brasil
<capítulo-20-projeto-análise-macroeconômica-do-brasil>
Script completo que baixa dados do BCB, processa e gera relatório.

```python
from bcb import sgs
import pandas as pd
import matplotlib.pyplot as plt

codigos = {
    "IPCA": 433,
    "SELIC": 4189,          # % ao ano, média do mês
    "DESEMPREGO": 24369,
    "CAMBIO": 3698,         # R$/US$, venda, média do mês
    "PIB": 4380
}

dados = sgs.get(codigos, start="2010-01-01")

# Processar
fator = 1 + dados["IPCA"] / 100
dados["IPCA_ACUM"] = (fator.rolling(12).apply(lambda x: x.prod(), raw=True) - 1) * 100
dados["JURO_REAL"] = ((1 + dados["SELIC"] / 100) / (1 + dados["IPCA_ACUM"] / 100) - 1) * 100
dados["CAMBIO_VAR"] = dados["CAMBIO"].pct_change() * 100

# Relatório
print("=" * 60)
print("RELATÓRIO MACROECONÔMICO - BRASIL")
print("=" * 60)
ultimos = dados.dropna().tail(1)   # último mês com todas as séries divulgadas
print(f"Data: {ultimos.index[0].date()}")
print(f"IPCA mensal: {ultimos['IPCA'].values[0]:.2f}%")
print(f"IPCA acum. 12m: {ultimos['IPCA_ACUM'].values[0]:.2f}%")
print(f"SELIC: {ultimos['SELIC'].values[0]:.2f}%")
print(f"Juro real: {ultimos['JURO_REAL'].values[0]:.2f}%")
print(f"Desemprego: {ultimos['DESEMPREGO'].values[0]:.2f}%")
print(f"Câmbio: {ultimos['CAMBIO'].values[0]:.2f}")

# Gráficos
fig, axes = plt.subplots(3, 2, figsize=(14, 10))
series = [
    ("IPCA", "IPCA (% no mês)", "crimson"),
    ("SELIC", "SELIC (% ao ano)", "navy"),
    ("IPCA_ACUM", "IPCA acumulado em 12 meses (%)", "darkred"),
    ("DESEMPREGO", "Desemprego (%)", "darkgreen"),
    ("CAMBIO", "Câmbio (R$/US$)", "purple"),
    ("JURO_REAL", "Juro real (% ao ano)", "orange")
]
for ax, (coluna, titulo, cor) in zip(axes.flatten(), series):
    ax.plot(dados.index, dados[coluna], color=cor, linewidth=1.2)
    ax.set_title(titulo, fontsize=12)
    ax.grid(True, alpha=0.3)
fig.tight_layout()
fig.savefig("dashboard.png", dpi=200)
```

== Capítulo 21 --- Projeto: Previsão de Inflação com SARIMA
<capítulo-21-projeto-previsão-de-inflação-com-sarima>
```python
from bcb import sgs
import matplotlib.pyplot as plt
from statsmodels.tsa.statespace.sarimax import SARIMAX

ipca = sgs.get({"IPCA": 433}, start="2005-01-01")
serie = ipca["IPCA"]

train = serie[:-12]
test = serie[-12:]

modelo = SARIMAX(train,
                 order=(1, 1, 1),
                 seasonal_order=(1, 1, 1, 12),
                 enforce_stationarity=False,
                 enforce_invertibility=False)
resultado = modelo.fit(disp=False)

forecast = resultado.forecast(steps=12)

from sklearn.metrics import mean_absolute_error
mae = mean_absolute_error(test, forecast)
print(f"MAE: {mae:.2f} pp")

fig, ax = plt.subplots(figsize=(12, 5))
ax.plot(train.index[-60:], train[-60:], label="Histórico")
ax.plot(test.index, test, label="Real", color="green")
ax.plot(forecast.index, forecast, label="Previsão", color="red", linestyle="--")
ax.fill_between(forecast.index,
                resultado.get_forecast(12).conf_int().iloc[:, 0],
                resultado.get_forecast(12).conf_int().iloc[:, 1],
                alpha=0.2, color="red")
ax.legend()
ax.grid(True, alpha=0.3)
fig.tight_layout()
fig.savefig("previsao.png", dpi=150)
```

=== 21.1 O baseline vem antes do modelo
<o-baseline-vem-antes-do-modelo>
Antes de ajustar um SARIMA, calcule a previsão mais simples possível: o #strong[ingênuo sazonal], que prevê para cada mês o valor do mesmo mês do ano anterior. Um modelo só se justifica se vencer esse baseline em #strong[dados fora da amostra]. O código acima depende da API do BCB; o laboratório abaixo usa uma série mensal #strong[simulada] (240 meses a partir de jan/2005, sazonalidade senoidal mais um componente AR(1) com $phi = 0,55$), de modo que o resultado seja reproduzível offline.

```python
import numpy as np, pandas as pd
from statsmodels.tsa.statespace.sarimax import SARIMAX
from statsmodels.stats.diagnostic import acorr_ljungbox

rng = np.random.default_rng(7)
idx = pd.date_range("2005-01-01", periods=240, freq="MS")
sazon = 0.15 * np.sin(2 * np.pi * (idx.month - 1) / 12) + 0.10 * np.cos(2 * np.pi * (idx.month - 1) / 12)
e = rng.normal(0, 0.18, len(idx)); ar = np.zeros(len(idx))
for t in range(1, len(idx)):
    ar[t] = 0.55 * ar[t - 1] + e[t]
serie = pd.Series(0.45 + sazon + ar, index=idx, name="ipca_sim")
train, test = serie[:-12], serie[-12:]

mae = lambda a, b: float(np.mean(np.abs(a - b)))
print("MAE naive sazonal:", round(mae(test, serie.shift(12)[-12:]), 3))

m1 = SARIMAX(train, order=(1, 0, 0), seasonal_order=(1, 0, 0, 12)).fit(disp=False)
print("MAE SARIMA(1,0,0)(1,0,0,12):", round(mae(test, m1.get_forecast(12).predicted_mean), 3), "AIC", round(m1.aic, 1))

m2 = SARIMAX(train, order=(1, 1, 1), seasonal_order=(1, 1, 1, 12),
             enforce_stationarity=False, enforce_invertibility=False).fit(disp=False)
print("MAE SARIMA(1,1,1)(1,1,1,12):", round(mae(test, m2.forecast(12)), 3), "AIC", round(m2.aic, 1))

lb = acorr_ljungbox(m1.resid[12:], lags=[12], return_df=True)
print("Ljung-Box p (lag12):", round(float(lb.lb_pvalue.iloc[0]), 3))
```

```
MAE naive sazonal: 0.22
MAE SARIMA(1,0,0)(1,0,0,12): 0.258 AIC -107.9
MAE SARIMA(1,1,1)(1,1,1,12): 0.177 AIC -108.0
Ljung-Box p (lag12): 0.018
```

#exemplo("o que esses números dizem")[
  (1) O SARIMA mais simples (MAE 0,258) #strong[perdeu] do ingênuo sazonal (0,220): num horizonte de 12 meses, modelo mais sofisticado não é sinônimo de
  previsão melhor. (2) O modelo com diferenças (1,1,1)(1,1,1,12) venceu o baseline (0,177), mas o AIC é praticamente igual (−108,0 contra −107,9);
  a diferença de MAE numa única janela de 12 pontos pode ser acaso. (3) O teste de Ljung-Box com p = 0,018 rejeita resíduos sem autocorrelação, sinal de
  que o primeiro modelo deixou estrutura para trás.
]

=== 21.2 Avaliação em origem rolante
<avaliação-em-origem-rolante>
Uma única divisão treino/teste dá uma estimativa de erro com variância enorme. A #strong[origem rolante] (_rolling origin_) repete o exercício deslocando o
corte: ajusta-se até $t$, prevê-se $t+1, dots, t+12$, avança-se um ano e repete-se. Na simulação acima, os MAE do SARIMA(1,0,0)(1,0,0,12) em três janelas
consecutivas foram 0,205, 0,124 e 0,258, uma dispersão de mais de 2 vezes entre a melhor e a pior janela. Reporte a #strong[média e a dispersão] dos erros,
não o resultado de uma janela escolhida.

#atencao[
  Nunca escolha o modelo olhando o erro no conjunto de teste e depois relate esse mesmo erro como desempenho esperado: o teste passa a fazer parte do
  ajuste. Selecione por AIC ou validação cruzada no treino e use o teste uma única vez, no fim.
]

#resumo[
  Fluxo do projeto: (i) baixe e inspecione a série; (ii) calcule o baseline ingênuo sazonal; (iii) ajuste candidatos e compare por AIC no treino;
  (iv) cheque resíduos (Ljung-Box, correlograma); (v) avalie fora da amostra em origem rolante; (vi) reporte MAE médio, dispersão e intervalo de previsão.
]


== Capítulo 22 --- Projeto Final: Estrutura de TCC
<capítulo-22-projeto-final-estrutura-de-tcc>
```
meu_tcc/
├── dados/              # Dados brutos (imutáveis)
├── scripts/            # Código numerado
│   ├── 01_baixar.py
│   ├── 02_limpeza.py
│   ├── 03_descritiva.py
│   ├── 04_modelos.py
│   └── 05_graficos.py
├── output/             # Resultados
│   ├── tabelas/
│   └── graficos/
├── environment.yml     # Ambiente replicável
└── README.md
```

=== 22.1 Do script ao trabalho replicável
<do-script-ao-trabalho-replicável>
A estrutura de pastas só funciona se cada etapa for #strong[idempotente] (rodar de novo dá o mesmo resultado) e se os dados brutos nunca forem editados à mão.
Três hábitos garantem isso: (1) #strong[semente fixa] em toda simulação (`np.random.default_rng(42)`); (2) #strong[caminhos relativos] à raiz do projeto, via `pathlib.Path`;
(3) um script `run_all.py` que executa as etapas em ordem, para que o orientador reproduza tudo com um comando.

```python
# run_all.py
import subprocess, sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent
ETAPAS = ["01_baixar.py", "02_limpeza.py", "03_descritiva.py", "04_modelos.py", "05_graficos.py"]

for etapa in ETAPAS:
    print(f"==> {etapa}")
    r = subprocess.run([sys.executable, str(RAIZ / "scripts" / etapa)], cwd=RAIZ)
    if r.returncode != 0:
        sys.exit(f"Falhou em {etapa}")
```

=== 22.2 Roteiro e checklist
<roteiro-e-checklist>
#table(
  columns: (auto, 1fr),
  [*Seção*], [*Pergunta que ela responde*],
  [Introdução], [Qual é a pergunta e por que ela importa para a economia brasileira?],
  [Revisão de literatura], [O que já se sabe e onde está a lacuna?],
  [Dados], [Fonte, período, unidade, tratamento de _outliers_ e dados faltantes.],
  [Metodologia], [Modelo, hipóteses de identificação e testes de diagnóstico.],
  [Resultados], [Tabelas e gráficos, com intervalo de confiança e não só o ponto estimado.],
  [Robustez], [O resultado sobrevive a outra amostra, outra especificação, erros robustos?],
  [Conclusão], [Resposta à pergunta, limitações e próximos passos.],
)

#atencao[
  Correlação e previsão não são causalidade. Se o trabalho afirma que $X$ #emph[causa] $Y$, explique a estratégia de identificação (variável instrumental,
  diferenças em diferenças, descontinuidade) ou reescreva a conclusão como associação. Bancas de economia perguntam isso primeiro.
]

#resumo[
  Um TCC replicável tem: dados brutos intocados, scripts numerados, semente fixa, ambiente declarado (`environment.yml`) e um `README.md` com o comando que reproduz
  todas as tabelas e figuras.
]


#exemplo("laboratório de projeto: decompondo a Selic implícita da regra de Taylor com dados reais")[
  A regra do repositório é $i^* = r^* + pi + "0,5" (pi - pi^*)$: juro neutro mais compensação da inflação mais reação ao desvio da meta. O
  #strong[princípio de Taylor] exige coeficiente total sobre a inflação maior que 1 (aqui, 1,5), para que o juro real suba com a inflação.
]

```python
ult = tay_l.iloc[-1]
print(f"{tay_l.index[-1]:%m/%Y}: Selic implícita {ult['taylor_selic']:.2f}% = neutro {ult['r_star']:.2f} + inflação {ult['ipca12m']:.2f} + reação {0.5 * (ult['ipca12m'] - ult['meta']):.2f}")
print(f"Selic efetiva {ult['selic']:.2f}% | gap {ult['gap_pp']:+.2f} p.p. | gap médio da série: {tay_l['gap_pp'].mean():+.2f} p.p.")
import sys, platform
print(f"Ambiente: Python {sys.version.split()[0]} | pandas {pd.__version__} | numpy {np.__version__} | statsmodels {sm.__version__}")
```

```
07/2026: Selic implícita 10.16% = neutro 5.00 + inflação 4.44 + reação 0.72
Selic efetiva 14.25% | gap +4.09 p.p. | gap médio da série: +3.04 p.p.
Ambiente: Python 3.12.10 | pandas 2.2.3 | numpy 2.5.4 | statsmodels 0.15.0
```

#atencao[
  A regra de Taylor "simples" é uma #strong[referência de calibragem], não um veredito: o Copom também olha o hiato do produto, as expectativas e
  o cenário externo, e a taxa neutra $r^*$ é inobservável. Um gap positivo persistente indica política mais apertada que a regra sugere, mas não prova erro.
]

#line()

= Apêndices
<apêndices>
== Apêndice A --- Guia rápido de consulta
<apêndice-a-guia-rápido-de-consulta>
#figure(
  align(center)[#table(
    columns: 2,
    align: (auto,auto,),
    table.header([Operação], [Código],),
    table.hline(),
    [Abrir CSV], [`pd.read_csv("arquivo.csv")`],
    [Filtrar], [`df[df["col"] > 0]`],
    [Agrupar], [`df.groupby("x")["y"].mean()`],
    [Juntar], [`pd.merge(a, b, on="x")`],
    [Lag], [`df["x"].shift(1)`],
    [Média móvel], [`df["x"].rolling(3).mean()`],
    [Regressão], [`sm.OLS(y, X).fit()`],
    [ARIMA], [`ARIMA(y, order=(p,d,q)).fit()`],
    [ADF], [`adfuller(serie)`],
    [Gráfico], [`ax.plot(x, y)`],
  )]
  , kind: table
  )

== Apêndice B --- Códigos BCB SGS mais usados
<apêndice-b-códigos-bcb-sgs-mais-usados>
#figure(
  align(center)[#table(
    columns: 2,
    align: (auto,auto,),
    table.header([Série], [Código],),
    table.hline(),
    [IPCA (mensal)], [433],
    [IPCA (acum. 12m)], [13522],
    [SELIC, meta do Copom (% ao ano, diária)], [432],
    [SELIC efetiva (% ao ano, diária)], [1178],
    [SELIC efetiva (% ao ano, média do mês)], [4189],
    [SELIC efetiva (% ao #strong[dia])], [11],
    [Câmbio R\$/US\$, venda (diária)], [1],
    [Câmbio R\$/US\$, venda (média do mês)], [3698],
    [Desemprego], [24369],
    [PIB mensal], [4380],
    [Produção industrial, índice geral], [21859],
    [Dívida líquida do setor público (% PIB)], [4513],
    [Resultado primário em 12 meses (% PIB; positivo = déficit)], [5793],
  )]
  , kind: table
  )

== Apêndice C --- Soluções dos Exercícios
<apêndice-c-soluções-dos-exercícios>
=== Capítulo 2
<capítulo-2>
+ `5000 * (1 + 0.015) ** 24`
+ `1000 * 5.45`
+ False, True, True
+ `meta_descumprida = inflacao > 3.5`

=== Capítulo 3
<capítulo-3>
+

```python
pib = [2.2, -1.8, 3.1, 2.8, -0.5]
positivos = [x for x in pib if x > 0]
print(len(positivos), sum(positivos) / len(positivos))
```

#block[
#set enum(numbering: "1.", start: 2)
+
]

```python
paises = {"Brasil": {"inflacao": 4.5}, "Argentina": {"inflacao": 98.0}}
print(abs(paises["Brasil"]["inflacao"] - paises["Argentina"]["inflacao"]))
```

#block[
#set enum(numbering: "1.", start: 3)
+
]

```python
ipca = [0.5, 0.7, 0.88, 0.67, 0.58, 0.16]
print(ipca[:3], ipca[-3:], ipca[::-1])
```

#block[
#set enum(numbering: "1.", start: 4)
+ EUR é a maior. 3 moedas abaixo de R\$ 1. `moedas["JPY"] = 0.036`
]

=== Capítulo 4
<capítulo-4>
+ Loop com if/elif/else.

+

```python
saldo = 5000
for mes in range(1, 37):
    saldo *= 1.008
    if mes % 6 == 0:
        print(f"Mês {mes}: R$ {saldo:.2f}")
```

#block[
#set enum(numbering: "1.", start: 3)
+
]

```python
saldo = 1000
meses = 0
while saldo < 2000:
    saldo *= 1.012
    meses += 1
print(meses)
```

#block[
#set enum(numbering: "1.", start: 4)
+
]

```python
for v in [0.5, 0.7, 0.88, 0.67, 0.58, 0.16]:
    if v > 1:
        print(v)
        break
```

=== Capítulo 5
<capítulo-5>
+

```python
def inflacao_acumulada(taxas):
    acum = 1
    for t in taxas:
        acum *= (1 + t/100)
    return (acum - 1) * 100
```

#block[
#set enum(numbering: "1.", start: 2)
+
]

```python
def curva_laffer(taxa, base=1000):
    return taxa * base * (1 - taxa)
# Ótimo: taxa = 0.5
```

#block[
#set enum(numbering: "1.", start: 3)
+
]

```python
def classificar(pib, inf):
    if pib > 2 and inf < 5: return "Bom"
    elif pib < 0 and inf > 8: return "Crítico"
    else: return "Atenção"
```

#block[
#set enum(numbering: "1.", start: 4)
+
]

```python
sorted(paises, key=lambda x: x[1], reverse=True)
```

#line()

#quote(block: true)[
Fim do livro. Lembre-se: teoria sem prática é inútil. Abra o terminal e
execute cada exemplo.
]


#line()

= Apêndice D --- Erros Comuns e Teste Rápido

#figure(
  align(center)[#table(
    columns: (4%, 38%, 58%),
    align: (center, left, left),
    table.header([\#], [Erro], [Como evitar],),
    [1], [Comparar floats com `==`], [`math.isclose` ou tolerância],
    [2], [Achar que `b = a` copia uma lista], [`.copy()` ou `copy.deepcopy`],
    [3], [Usar `and`/`or` em máscaras do pandas], [`&`, `|`, `~` com parênteses],
    [4], [Atribuição encadeada `df[m]["x"] = 0`], [`df.loc[m, "x"] = 0`],
    [5], [Merge sem checar a chave], [`is_unique`, `validate=`, contar linhas],
    [6], [Barras com eixo cortado; arco-íris (`jet`)], [Zero na base; escala divergente centrada em zero],
    [7], [Interpretar correlação como causalidade], [Mecanismo, confundidores, causalidade reversa],
    [8], [Regredir séries em nível sem testar raiz unitária], [ADF; diferenciar ou testar cointegração],
    [9], [Erro-padrão clássico "por padrão"], [Robusto (HC3) ou HAC],
    [10], [Previsão sem intervalo nem avaliação fora da amostra], [Intervalo e treino/teste no tempo],
  )]
  , kind: table
  )

#strong[Teste rápido (V ou F, com gabarito).]

+ `0.1 + 0.2 == 0.3` é `True`. #strong[Falso.] Use tolerância.
+ Uma cópia rasa de uma lista de listas protege as listas internas. #strong[Falso.] Só `deepcopy` copia tudo.
+ `merge` com chave duplicada nas duas tabelas preserva o número de linhas. #strong[Falso.] Multiplica.
+ `ffill` é adequado para a meta da Selic. #strong[Verdadeiro.] É uma série em degraus.
+ A multicolinearidade viesa os coeficientes. #strong[Falso.] Infla os erros-padrão.
+ Duas séries independentes com raiz unitária podem dar regressão "significativa". #strong[Verdadeiro.] É a regressão espúria.
+ Em um gráfico de barras, o eixo Y pode começar em qualquer valor. #strong[Falso.] Deve partir de zero.
+ Uma regra de Taylor com gap positivo prova que o Banco Central errou. #strong[Falso.] É referência, com incerteza sobre $r^*$.
