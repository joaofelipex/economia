"""Compila o livro (livro_investimentos.typ -> livro_investimentos.pdf) usando as fontes da pasta fontes/.

Uso (a partir da raiz do repositório):  python livro_investimentos/compilar.py
Requer:  pip install typst
"""
from pathlib import Path
import typst

raiz = Path(__file__).resolve().parent.parent
typst.compile(
    str(raiz / "livro_investimentos.typ"),
    output=str(raiz / "livro_investimentos.pdf"),
    font_paths=[str(raiz / "livro_investimentos" / "fontes")],
)
print("PDF gerado em", raiz / "livro_investimentos.pdf")
