"""Gera as figuras do livro de finanças corporativas (SVG, fontes em curvas).

Uso (raiz do repositório):  python livro_financas_corporativas/figuras/gerar_figuras.py
Requer: matplotlib, numpy. As fontes são as do livro de investimentos.
"""
from pathlib import Path
import glob
import numpy as np
import matplotlib as mpl
import matplotlib.pyplot as plt
from matplotlib import font_manager as fm
from matplotlib.ticker import FuncFormatter
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch

RAIZ = Path(__file__).resolve().parent
for f in glob.glob(str(RAIZ.parent.parent / "livro_investimentos" / "fontes" / "*")):
    if f.lower().endswith((".ttf", ".otf")):
        fm.fontManager.addfont(f)

TEAL, ESC, AMB, AZUL, ROXO, LAR, CINZA, VERDE = "#0f766e", "#134e4a", "#f59e0b", "#2563eb", "#7c3aed", "#ea580c", "#6b7280", "#059669"
mpl.rcParams.update({
    "font.family": "Source Sans Pro", "svg.fonttype": "path", "figure.dpi": 100,
    "axes.spines.top": False, "axes.spines.right": False, "axes.edgecolor": "#9ca3af",
    "axes.labelcolor": "#374151", "xtick.color": "#4b5563", "ytick.color": "#4b5563",
    "axes.grid": True, "grid.color": "#e5e7eb", "grid.linewidth": 0.7, "axes.axisbelow": True,
    "axes.titlesize": 10, "axes.labelsize": 9, "xtick.labelsize": 8.5, "ytick.labelsize": 8.5,
    "legend.frameon": False, "legend.fontsize": 8.5, "lines.linewidth": 2.0,
})
TIT = {"fontfamily": "Hanken Grotesk", "fontweight": "semibold", "color": ESC}

def pt(x, dec=0):
    s = f"{x:,.{dec}f}"
    return s.replace(",", "X").replace(".", ",").replace("X", ".")
def F(dec=0):
    return FuncFormatter(lambda x, _p: pt(x, dec if (dec > 0 or abs(x - round(x)) < 1e-9) else 1))
def salvar(fig, nome):
    fig.savefig(RAIZ / f"{nome}.svg", bbox_inches="tight", transparent=False, facecolor="white")
    plt.close(fig)
def titulo(ax, s):
    ax.set_title(s, loc="left", pad=8, **TIT)

def caixa(ax, x, y, w, h, texto, cor=TEAL, fundo="#f0fdfa", tam=9, bold=True):
    ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.02,rounding_size=0.06", fc=fundo, ec=cor, lw=1.4))
    ax.text(x + w / 2, y + h / 2, texto, ha="center", va="center", fontsize=tam, color=ESC,
            fontfamily="Hanken Grotesk", fontweight="semibold" if bold else "normal")
def seta(ax, p, q, cor=CINZA, estilo="-|>", rad=0.0):
    ax.add_patch(FancyArrowPatch(p, q, arrowstyle=estilo, mutation_scale=11, color=cor, lw=1.3,
                                 connectionstyle=f"arc3,rad={rad}"))

# ---------------- Capítulo 2: como as demonstrações se conectam
def fig_conexao():
    fig, ax = plt.subplots(figsize=(7.4, 3.6)); ax.set_xlim(0, 10); ax.set_ylim(0, 5); ax.axis("off")
    caixa(ax, 0.2, 3.4, 2.7, 1.2, "DRE\nlucro líquido\ndo exercício", AZUL, "#eff6ff", tam=8)
    caixa(ax, 3.6, 3.4, 2.8, 1.2, "DMPL\nlucro retido =\nLL − dividendos", ROXO, "#f5f3ff", tam=8)
    caixa(ax, 7.1, 3.4, 2.7, 1.2, "Balanço (PL)\nreservas de lucros", TEAL, tam=8)
    caixa(ax, 0.2, 0.4, 2.7, 1.2, "DFC\nvariação do caixa", VERDE, "#ecfdf5", tam=8)
    caixa(ax, 3.6, 0.4, 2.8, 1.2, "Balanço (ativo e passivo)\ncaixa, giro,\nimobilizado, dívida", TEAL, tam=8)
    caixa(ax, 7.1, 0.4, 2.7, 1.2, "Notas explicativas\ncomposição\ne políticas", CINZA, "#f9fafb", tam=8)
    seta(ax, (2.9, 4.0), (3.6, 4.0)); seta(ax, (6.4, 4.0), (7.1, 4.0))
    seta(ax, (1.55, 3.4), (1.55, 1.6), AZUL)          # DRE -> DFC (ponto de partida do método indireto)
    ax.text(1.7, 2.35, "ponto de partida\ndo método indireto", fontsize=8, color=AZUL, va="center")
    seta(ax, (3.6, 1.0), (2.9, 1.0), VERDE)
    ax.text(3.25, 1.75, "concilia\no caixa", fontsize=7.5, color=VERDE, ha="center", va="center")
    seta(ax, (8.45, 3.4), (5.9, 1.6), TEAL, rad=-0.15)
    ax.text(7.55, 2.45, "A = P + PL", fontsize=8.5, color=ESC)
    seta(ax, (7.1, 1.0), (6.4, 1.0), CINZA)
    titulo(ax, "As demonstrações são partes de um mesmo sistema")
    salvar(fig, "fig_conexao")

# ---------------- Capítulo 3: ciclo operacional e financeiro (Alfa)
def fig_ciclo():
    pme, pmr, pmp = 76.04, 54.75, 45.63
    fig, ax = plt.subplots(figsize=(6.5, 2.7))
    ax.barh(2, pme, left=0, color=TEAL, height=0.5); ax.barh(2, pmr, left=pme, color=AZUL, height=0.5)
    ax.barh(1, pmp, left=0, color=LAR, height=0.5)
    ax.barh(0, pme + pmr - pmp, left=pmp, color=AMB, height=0.5)
    ax.text(pme / 2, 2, f"estoque\n{pt(pme,1)} dias", ha="center", va="center", color="white", fontsize=8.5)
    ax.text(pme + pmr / 2, 2, f"recebimento\n{pt(pmr,1)} dias", ha="center", va="center", color="white", fontsize=8.5)
    ax.text(pmp / 2, 1, f"fornecedores\n{pt(pmp,1)} dias", ha="center", va="center", color="white", fontsize=8.5)
    ax.text(pmp + (pme + pmr - pmp) / 2, 0, f"ciclo financeiro: {pt(pme+pmr-pmp,1)} dias", ha="center", va="center", color=ESC, fontsize=8.5)
    ax.set_yticks([2, 1, 0]); ax.set_yticklabels(["Ciclo operacional\n(130,8 dias)", "Prazo de pagamento", "Financiado pela\nempresa"], fontsize=8.5)
    ax.set_xlim(0, 135); ax.set_xlabel("dias a partir da compra do insumo"); ax.grid(axis="y", visible=False)
    titulo(ax, "Ciclo de caixa da Alfa")
    salvar(fig, "fig_ciclo")

# ---------------- Capítulo 3: DuPont de cinco fatores
def fig_dupont():
    fig, ax = plt.subplots(figsize=(7.4, 3.5)); ax.set_xlim(0, 12.4); ax.set_ylim(0, 6); ax.axis("off")
    caixa(ax, 4.8, 4.6, 2.8, 1.1, "ROE\n20,3%", ESC, "#ccfbf1", tam=10)
    nomes = [("Carga tributária\nLL / LAIR\n= 0,66", 0.0), ("Carga de juros\nLAIR / EBIT\n= 0,80", 2.5), ("Margem EBIT\nEBIT / Receita\n= 0,25", 5.0), ("Giro do ativo\nReceita / Ativo\n= 0,80", 7.5), ("Alavancagem\nAtivo / PL\n= 1,92", 10.0)]
    cores = [CINZA, LAR, AZUL, VERDE, ROXO]
    for (txt, x), c in zip(nomes, cores):
        caixa(ax, x, 0.4, 2.2, 1.6, txt, c, "white", tam=8)
        seta(ax, (x + 1.1, 2.1), (6.2, 4.55), c, rad=0.0)
    for x in (2.35, 4.85, 7.35, 9.85):
        ax.text(x, 1.2, "×", fontsize=14, color=ESC, ha="center", va="center")
    ax.text(0.0, 3.5, "Operação", fontsize=8.5, color=AZUL, fontweight="bold"); ax.text(12.4, 3.5, "Estrutura de capital", fontsize=8.5, color=ROXO, fontweight="bold", ha="right")
    titulo(ax, "Decomposição de DuPont do ROE da Alfa")
    salvar(fig, "fig_dupont")

# ---------------- Capítulo 4: do NOPAT ao FCFF
def fig_fcff():
    passos = [("NOPAT", 330, "tot"), ("+ Depreciação", 120, "+"), ("− Capex", -220, "-"), ("− Δ NCG", -40, "-"), ("FCFF", 190, "tot")]
    fig, ax = plt.subplots(figsize=(6.4, 3.2))
    acum = 0
    for i, (nome, v, k) in enumerate(passos):
        if k == "tot":
            ax.bar(i, v, color=TEAL if i == 0 else ESC, width=0.6); topo = v; acum = v
            ax.text(i, v + 8, pt(v), ha="center", fontsize=9, color=ESC)
        else:
            base = acum if v > 0 else acum + v
            ax.bar(i, abs(v), bottom=base, color=VERDE if v > 0 else LAR, width=0.6)
            ax.text(i, max(acum, acum + v) + 8, ("+" if v > 0 else "−") + pt(abs(v)), ha="center", fontsize=9, color=ESC)
            acum += v
    ax.set_xticks(range(len(passos))); ax.set_xticklabels([p[0] for p in passos], fontsize=8.5)
    ax.set_ylabel("R\\$ milhões"); ax.set_ylim(0, 520); ax.grid(axis="x", visible=False)
    titulo(ax, "Do lucro operacional ao fluxo de caixa livre da firma")
    salvar(fig, "fig_fcff")

# ---------------- Capítulo 4: pontos de equilíbrio
def fig_equilibrio():
    R = np.linspace(0, 2400, 200); ebit = 0.45 * R - 400; lair = ebit - 100
    fig, ax = plt.subplots(figsize=(6.4, 3.3))
    ax.plot(R, ebit, color=TEAL, label="EBIT = 0,45 R − 400"); ax.plot(R, lair, color=LAR, label="Lucro antes do imposto = EBIT − 100")
    ax.axhline(0, color=CINZA, lw=1)
    for x, c, t in ((888.9, TEAL, "equilíbrio contábil\n889"), (1111.1, LAR, "equilíbrio financeiro\n1.111")):
        ax.axvline(x, color=c, ls="--", lw=1); ax.text(x + 25, -330 if c == TEAL else -170, t, fontsize=8, color=c)
    ax.scatter([2000], [500], color=ESC, zorder=5); ax.annotate("Alfa: receita 2.000, EBIT 500", (2000, 500), (1250, 640), fontsize=8.5, color=ESC, arrowprops=dict(arrowstyle="-", color=CINZA))
    ax.set_xlabel("Receita (R\\$ milhões)"); ax.set_ylabel("Resultado (R\\$ milhões)"); ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0))
    ax.legend(loc="upper left"); titulo(ax, "Alavancagem operacional: resultado em função da receita")
    salvar(fig, "fig_equilibrio")

if __name__ == "__main__":
    for nome, f in list(globals().items()):
        if nome.startswith("fig_") and callable(f):
            f()
    print("figuras geradas")
