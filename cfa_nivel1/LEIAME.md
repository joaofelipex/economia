# CFA Nível I: apostilas e volume único (programa de 2027)

Material de estudo independente, em português, com texto, exemplos e questões originais. O CFA Institute não endossa,
não promove nem garante a exatidão ou a qualidade deste material. CFA® e Chartered Financial Analyst® são marcas
registradas do CFA Institute.

- `apostila_01_...pdf` a `apostila_10_...pdf`: uma por assunto. `apostila_11_simulado.pdf`: 180 questões em inglês, comentadas em português.
- `../cfa_nivel1_completo.pdf`: volume único com prefácio, plano de estudo, dez assuntos, simulado e glossário geral.

## Como recompilar
`pip install typst` e, na raiz do repositório, `python cfa_nivel1/compilar.py tudo` (ou `06`, `simulado`, `completo`).

## Arquivos
- `<assunto>/`: `abertura.typ`, `modulo_NN.typ`, `dados_pK.typ` (fórmulas, glossário e questões do simulado) e `figuras/`.
- `estilo.typ`, `modelo.typ`: caixas, questões, página e capa. `topicos.py`: lista de assuntos e pesos.
- `checar.py`: checagem de estrutura, quantidade de questões e distribuição do gabarito.
- `verificacao/`: scripts que recalculam os números publicados.
- `GUIA_AUTORES.md`: padrão de redação, regra de originalidade e conferência. `AUDITORIA.md`: o que foi conferido e o que não foi.

## EPUB

`python cfa_nivel1/epub.py` gera `cfa_nivel1_completo.epub` e um `.epub` por apostila. As fórmulas saem em MathML: use um leitor que o exiba (Apple Books, Thorium).
