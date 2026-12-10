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

# ---------------- Capítulo 5: perfil do VPL de dois projetos excludentes
def fig_vpl_perfil():
    def vpl(r, f): return sum(c / (1 + r) ** k for k, c in enumerate(f))
    P = [-1000, 700, 500, 300]; Q = [-1000, 200, 500, 1000]
    r = np.linspace(0, 0.32, 200)
    fig, ax = plt.subplots(figsize=(6.4, 3.3))
    ax.plot(r * 100, [vpl(x, P) for x in r], color=TEAL, label="Projeto P (fluxos mais cedo)")
    ax.plot(r * 100, [vpl(x, Q) for x in r], color=LAR, label="Projeto Q (fluxos mais tarde)")
    ax.axhline(0, color=CINZA, lw=1)
    ax.axvline(18.32, color=CINZA, ls="--", lw=1); ax.text(18.8, 440, "cruzamento\n(Fisher) 18,3%", fontsize=8, color=CINZA)
    ax.axvline(14, color=AZUL, ls=":", lw=1.2); ax.text(14.4, -170, "custo de capital\n14%", fontsize=8, color=AZUL)
    ax.scatter([27.6, 24.6], [0, 0], color=ESC, zorder=5, s=18); ax.text(27.8, 40, "TIR de P\n27,6%", fontsize=8, color=TEAL); ax.text(21.2, -150, "TIR de Q\n24,6%", fontsize=8, color=LAR)
    ax.set_xlabel("Taxa de desconto (% ao ano)"); ax.set_ylabel("VPL (R\\$ milhões)")
    ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0)); ax.legend(loc="upper right")
    titulo(ax, "Perfil do VPL: a TIR e o VPL podem discordar")
    salvar(fig, "fig_vpl_perfil")

# ---------------- Capítulo 6: tornado de sensibilidade do VPL (projeto de expansão da Alfa)
def fig_tornado():
    base = 29.8
    itens = [("Receita ±10%", -174.1, 233.8), ("Custo de caixa ±10%", -83.4, 143.1), ("Valor residual 0 a 300", -21.6, 81.3), ("Taxa de desconto 16% a 12%", -26.2, 90.7)]
    itens.sort(key=lambda x: x[2] - x[1])
    fig, ax = plt.subplots(figsize=(6.4, 2.9))
    for i, (nome, lo, hi) in enumerate(itens):
        ax.barh(i, lo - base, left=base, color=LAR, height=0.5); ax.barh(i, hi - base, left=base, color=TEAL, height=0.5)
        ax.text(lo - 6, i, pt(lo, 0), ha="right", va="center", fontsize=8); ax.text(hi + 6, i, pt(hi, 0), ha="left", va="center", fontsize=8)
    ax.axvline(base, color=ESC, lw=1.2); ax.text(base + 4, len(itens) - 0.45, "VPL base: 29,8", fontsize=8, color=ESC)
    ax.set_yticks(range(len(itens))); ax.set_yticklabels([i[0] for i in itens]); ax.set_xlim(-260, 300); ax.grid(axis="y", visible=False)
    ax.set_xlabel("VPL (R\\$ milhões)"); ax.xaxis.set_major_formatter(F(0))
    titulo(ax, "Sensibilidade do VPL: a receita domina")
    salvar(fig, "fig_tornado")

# ---------------- Capítulo 7: custos de capital em função do endividamento (estrutura-alvo)
def fig_wacc():
    rf, erp, bu, t = 0.105, 0.055, 0.80, 0.34
    w = np.linspace(0, 0.7, 200)
    beta = bu * (1 + (1 - t) * w / (1 - w)); ke = rf + beta * erp
    kd = rf + 0.01 + 0.17 * w ** 2
    wacc = (1 - w) * ke + w * kd * (1 - t)
    fig, ax = plt.subplots(figsize=(6.4, 3.3))
    ax.plot(w * 100, ke * 100, color=LAR, label="Custo do capital próprio (Hamada)")
    ax.plot(w * 100, kd * 100, color=AZUL, label="Custo da dívida antes do imposto")
    ax.plot(w * 100, kd * (1 - t) * 100, color=AZUL, ls="--", label="Custo da dívida após o imposto")
    ax.plot(w * 100, wacc * 100, color=TEAL, lw=2.6, label="WACC")
    i = int(np.argmin(wacc)); ax.scatter([w[i] * 100], [wacc[i] * 100], color=ESC, zorder=5)
    ax.annotate(f"mínimo: {pt(wacc[i]*100,1)}% com D/V = {pt(w[i]*100,0)}%", (w[i] * 100, wacc[i] * 100), (25, 10.5), fontsize=8.5, color=ESC, arrowprops=dict(arrowstyle="-", color=CINZA))
    ax.set_xlabel("Dívida sobre valor da empresa, D/V (%)"); ax.set_ylabel("% ao ano")
    ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0)); ax.legend(loc="upper left")
    titulo(ax, "Custo de capital e endividamento (ilustração)")
    salvar(fig, "fig_wacc")

# ---------------- Capítulo 8: valor da empresa e endividamento (trade-off)
def fig_tradeoff():
    D = np.linspace(0, 1000, 300); t = 0.34
    escudo = t * D; custo = 0.5 * (D / 1000) ** 3 * 0.5 * 1000; V = 1000 + escudo - custo
    fig, ax = plt.subplots(figsize=(6.4, 3.3))
    ax.plot(D, 1000 + escudo, color=AZUL, ls="--", label=r"$V_U + tD$ (sem custos de dificuldades)")
    ax.plot(D, V, color=TEAL, lw=2.6, label="Valor $V$ com custos esperados de dificuldades")
    ax.axhline(1000, color=CINZA, lw=1); ax.text(15, 1006, "$V_U$ = 1.000 (sem dívida)", fontsize=8, color=CINZA)
    i = int(np.argmax(V)); ax.scatter([D[i]], [V[i]], color=ESC, zorder=5)
    ax.annotate(f"ótimo: D ≈ {pt(D[i],0)}, V ≈ {pt(V[i],0)}", (D[i], V[i]), (140, 1215), fontsize=8.5, color=ESC, arrowprops=dict(arrowstyle="-", color=CINZA))
    ax.set_xlabel("Dívida perpétua D (R\\$ milhões)"); ax.set_ylabel("Valor da empresa (R\\$ milhões)")
    ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0)); ax.legend(loc="upper left", bbox_to_anchor=(0.0, 0.92))
    titulo(ax, "Teoria do trade-off: o valor tem máximo interior")
    salvar(fig, "fig_tradeoff")

# ---------------- Capítulo 8: lucro por ação e alavancagem
def fig_lpa():
    e = np.linspace(0, 320, 100); t = 0.34
    fig, ax = plt.subplots(figsize=(6.4, 3.2))
    ax.plot(e, e * (1 - t) / 100, color=TEAL, label="Só capital próprio (100 ações)")
    ax.plot(e, (e - 60) * (1 - t) / 50, color=LAR, label="50% dívida a 12% (50 ações)")
    ax.axhline(0, color=CINZA, lw=1); ax.axvline(120, color=CINZA, ls="--", lw=1)
    ax.text(124, 0.15, "ponto de indiferença\nEBIT = 120", fontsize=8, color=CINZA)
    ax.set_xlabel("EBIT (R\\$ milhões)"); ax.set_ylabel("Lucro por ação (R\\$)")
    ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(1)); ax.legend(loc="upper left")
    titulo(ax, "Alavancagem amplia o lucro por ação, para cima e para baixo")
    salvar(fig, "fig_lpa")

# ---------------- Capítulo 12: receita com e sem hedge cambial
def fig_hedge():
    S = np.linspace(4.6, 6.6, 100); F0 = 5.6401
    fig, ax = plt.subplots(figsize=(6.4, 3.2))
    ax.plot(S, 10 * S, color=LAR, label="Sem hedge: 10 milhões de dólares × câmbio")
    ax.plot(S, np.full_like(S, 10 * F0), color=TEAL, label="Com contrato a termo a R\\$ 5,6401")
    ax.fill_between(S, 10 * S, 10 * F0, where=10 * S < 10 * F0, color=TEAL, alpha=0.12)
    ax.set_xlabel("Câmbio no vencimento (R\\$/US\\$)"); ax.set_ylabel("Receita em reais (R\\$ milhões)")
    ax.xaxis.set_major_formatter(F(1)); ax.yaxis.set_major_formatter(F(0)); ax.legend(loc="upper left")
    titulo(ax, "O hedge troca incerteza por um valor fixo")
    salvar(fig, "fig_hedge")

# ---------------- Capítulo 14: cascata de pagamentos (liquidação x reorganização)
def fig_cascata():
    classes = ["Trabalhista\n(50)", "Garantia real\n(400)", "Quirografários\n(450)"]
    liq = [50, 355, 45]; rec = [50, 400, 350]; dem = [50, 400, 450]
    x = np.arange(3); w = 0.26
    fig, ax = plt.subplots(figsize=(6.4, 3.2))
    ax.bar(x - w, dem, w, color="#d1d5db", label="Crédito")
    ax.bar(x, liq, w, color=LAR, label="Liquidação (450)")
    ax.bar(x + w, rec, w, color=TEAL, label="Reorganização (800)")
    for xi, a, b, c in zip(x, dem, liq, rec):
        ax.text(xi, b + 8, pt(b, 0), ha="center", fontsize=8, color=LAR); ax.text(xi + w, c + 8, pt(c, 0), ha="center", fontsize=8, color=TEAL)
    ax.set_xticks(x); ax.set_xticklabels(classes); ax.grid(axis="x", visible=False); ax.set_ylabel("R\\$ milhões"); ax.yaxis.set_major_formatter(F(0)); ax.legend(loc="upper left")
    titulo(ax, "Quanto cada classe recebe em cada cenário")
    salvar(fig, "fig_cascata")

if __name__ == "__main__":
    for nome, f in list(globals().items()):
        if nome.startswith("fig_") and callable(f):
            f()
    print("figuras geradas")
