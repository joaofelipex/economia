# Livro: Investimentos, Economia e Mercado Financeiro

Arquivos-fonte em Typst: `../livro_investimentos.typ` (arquivo principal, com capa, tipografia e design) e,
nesta pasta, `estilo.typ` (paleta e caixas), `parte1.typ` a `parte6.typ` e `apendices.typ`.

Para recompilar: `pip install typst` e `python livro_investimentos/compilar.py`.

## Fontes (tipografia)

As fontes ficam em `fontes/` e são livres, sob a licença SIL Open Font License 1.1 (licenças incluídas):

- **Source Sans Pro** (Adobe): texto corrido.
- **Hanken Grotesk**: títulos, tabelas e rodapé.

O PDF é gerado com essas fontes embutidas, de modo que a aparência não depende das fontes instaladas na máquina.

## Figuras

As 32 figuras ficam em `figuras/` (SVG vetorial) e são geradas por `figuras/gerar_figuras.py` (requer matplotlib, numpy e scipy), com os mesmos números dos exemplos do texto. Para regenerar: `python livro_investimentos/figuras/gerar_figuras.py` e depois `python livro_investimentos/compilar.py`.

## Índice remissivo

O Apêndice F é gerado por `gerar_indice.py` a partir das páginas do PDF. Depois de qualquer mudança no texto: compile, rode `python livro_investimentos/gerar_indice.py`, compile de novo e repita até o índice parar de mudar.
