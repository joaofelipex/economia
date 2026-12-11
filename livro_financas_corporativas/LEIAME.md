# Finanças Corporativas (segundo livro da série)

Livro acadêmico em Typst, no mesmo estilo de `livro_investimentos/`. Remete ao livro de
Investimentos para valuation, CAPM e opções, sem repetir o conteúdo.

- Arquivo principal: `livro_financas_corporativas.typ` (PDF: `livro_financas_corporativas.pdf`)
- Capítulos: `parte1.typ` (Caps. 1 a 3), `parte2.typ` (Caps. 4 a 6), `parte3.typ` (Caps. 7 a 10), `parte4.typ` (Caps. 11 e 12), `parte5.typ` (Caps. 13 e 14), `parte6.typ` (Cap. 15, estudos de caso integrados), `apendices.typ`
- Figuras: `figuras/gerar_figuras.py` gera os SVGs
- Compilar: `python livro_financas_corporativas/compilar.py`
- Índice remissivo (Apêndice G): compile, rode `python livro_financas_corporativas/gerar_indice.py` (lista de termos no próprio script; usa pdftotext) e compile de novo

## Estado
Primeira edição completa: 6 partes, 16 capítulos (o 15º com quatro estudos de caso hipotéticos com solução comentada e 13 exercícios de revisão; o 16º com cinco casos internacionais reais), exercícios e respostas, glossário e referências (112 páginas, com apêndices de demonstrações e de problemas avançados e índice remissivo de 131 termos).

## Base
Reaproveita a apostila 07 (`apostila_07_financas.typ`) nos capítulos de custo de capital,
estrutura de capital, dividendos, capital de giro e fusões e aquisições, sem código Python.
