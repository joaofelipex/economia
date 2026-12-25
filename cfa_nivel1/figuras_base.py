"""Base das figuras (cores, fontes, números em português). Uso em <topico>/figuras/gerar.py:

    import sys; from pathlib import Path
    sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
    from figuras_base import *
    PASTA = Path(__file__).resolve().parent
    ... salvar(fig, PASTA, "nome")
"""
import glob
from pathlib import Path
import numpy as np
import matplotlib as mpl
mpl.use("Agg")
import matplotlib.pyplot as plt
from matplotlib import font_manager as fm
from matplotlib.ticker import FuncFormatter
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch
for _f in glob.glob(str(Path(__file__).resolve().parent.parent / "livro_investimentos" / "fontes" / "*")):
    if _f.lower().endswith((".ttf", ".otf")): fm.fontManager.addfont(_f)
TEAL, ESC, AMB, AZUL, ROXO, LAR, CINZA, VERDE = "#1f3a5f", "#0e1f38", "#b8902f", "#3b6ea8", "#6b5b95", "#a4501e", "#6b7280", "#2f6b5e"
mpl.rcParams.update({"font.family": "Source Sans Pro", "svg.fonttype": "path", "axes.spines.top": False, "axes.spines.right": False,
    "axes.edgecolor": "#9ca3af", "axes.labelcolor": "#374151", "xtick.color": "#4b5563", "ytick.color": "#4b5563", "axes.grid": True,
    "grid.color": "#e5e7eb", "grid.linewidth": 0.7, "axes.axisbelow": True, "axes.titlesize": 10, "axes.labelsize": 9,
    "xtick.labelsize": 8.5, "ytick.labelsize": 8.5, "legend.frameon": False, "legend.fontsize": 8.5, "lines.linewidth": 2.0, "svg.hashsalt": "cfa"})
TIT = {"fontfamily": "Hanken Grotesk", "fontweight": "semibold", "color": ESC}
def pt(x, dec=0):
    "Número no formato brasileiro: pt(1234.5, 1) -> 1.234,5"
    return f"{x:,.{dec}f}".replace(",", "X").replace(".", ",").replace("X", ".")
def F(dec=0): return FuncFormatter(lambda x, _p: pt(x, dec))
def titulo(ax, s): ax.set_title(s, loc="left", pad=8, **TIT)
def salvar(fig, pasta, nome):
    fig.savefig(Path(pasta) / f"{nome}.svg", bbox_inches="tight", facecolor="white", metadata={"Date": None}); plt.close(fig)
def caixa(ax, x, y, w, h, texto, cor=TEAL, fundo="#f1f4f9", tam=9):
    ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.02,rounding_size=0.06", fc=fundo, ec=cor, lw=1.4))
    ax.text(x + w / 2, y + h / 2, texto, ha="center", va="center", fontsize=tam, color=ESC, fontfamily="Hanken Grotesk", fontweight="semibold")
def seta(ax, p, q, cor=CINZA, estilo="-|>", rad=0.0):
    ax.add_patch(FancyArrowPatch(p, q, arrowstyle=estilo, mutation_scale=11, color=cor, lw=1.3, connectionstyle=f"arc3,rad={rad}"))
