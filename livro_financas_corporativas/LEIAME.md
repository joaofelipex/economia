# Finanças Corporativas (segundo livro da série)

Livro acadêmico em Typst, no mesmo estilo de `livro_investimentos/`. Remete ao livro de
Investimentos para valuation, CAPM e opções, sem repetir o conteúdo.

- Arquivo principal: `livro_financas_corporativas.typ` (PDF: `livro_financas_corporativas.pdf`)
- Capítulos: `parte1.typ` (Caps. 1 a 3), `parte2.typ` (Caps. 4 a 6), `parte3.typ` (Caps. 7 a 10), `parte4.typ` (Caps. 11 e 12), `parte5.typ` (Caps. 13 e 14), `apendices.typ`
- Figuras: `figuras/gerar_figuras.py` gera os SVGs
- Compilar: `python livro_financas_corporativas/compilar.py`
- Índice remissivo (Apêndice E): compile, rode `python livro_financas_corporativas/gerar_indice.py` (lista de termos no próprio script; usa pdftotext) e compile de novo

## Estado
Primeira edição completa: 5 partes, 14 capítulos, exercícios e respostas, glossário e referências (93 páginas, com índice remissivo de 131 termos).

## Base
Reaproveita a apostila 07 (`apostila_07_financas.typ`) nos capítulos de custo de capital,
estrutura de capital, dividendos, capital de giro e fusões e aquisições, sem código Python.
