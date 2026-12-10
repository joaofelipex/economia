"""Compila o livro de finanças corporativas (livro_financas_corporativas.typ -> .pdf).

Uso (a partir da raiz do repositório):  python livro_financas_corporativas/compilar.py
Requer:  pip install typst
As fontes são compartilhadas com o livro de investimentos (livro_investimentos/fontes).
"""
from pathlib import Path
import typst

raiz = Path(__file__).resolve().parent.parent
typst.compile(
    str(raiz / "livro_financas_corporativas.typ"),
    output=str(raiz / "livro_financas_corporativas.pdf"),
    font_paths=[str(raiz / "livro_investimentos" / "fontes")],
)
print("PDF gerado em", raiz / "livro_financas_corporativas.pdf")
