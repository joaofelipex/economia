"""Gera as figuras do livro (SVG, fontes convertidas em curvas) a partir dos mesmos números dos exemplos do texto.

Uso (raiz do repositório):  python livro_investimentos/figuras/gerar_figuras.py
Requer: matplotlib, numpy, scipy.
"""
from pathlib import Path
import glob
import numpy as np
import matplotlib as mpl
import matplotlib.pyplot as plt
from matplotlib import font_manager as fm
from matplotlib.ticker import FuncFormatter
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch, Circle
from scipy.stats import norm, t as student
from scipy.optimize import brentq

RAIZ = Path(__file__).resolve().parent
for f in glob.glob(str(RAIZ.parent / "fontes" / "*")):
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

def pt(x, dec=0, pct=False, mil=True):
    s = f"{x:,.{dec}f}"
    s = s.replace(",", "X").replace(".", ",").replace("X", ".")
    return s + ("%" if pct else "")
def F(dec=0, pct=False):
    def fmt(x, _p):
        d = dec if (dec > 0 or abs(x - round(x)) < 1e-9) else 1   # evita rótulos repetidos quando o passo é fracionário
        return pt(x, d, pct)
    return FuncFormatter(fmt)
def salvar(fig, nome):
    fig.savefig(RAIZ / f"{nome}.svg", bbox_inches="tight", transparent=False, facecolor="white")
    plt.close(fig)
def titulo(ax, s):
    ax.set_title(s, loc="left", pad=8, **TIT)
def rotulo(ax, x, y, s, **k):
    ax.annotate(s, (x, y), fontsize=8.5, color=k.pop("color", "#374151"), **k)

# ---------------- Capítulo 1: limiar de uma corrida bancária
def fig_corrida():
    f = np.linspace(0, 0.5, 300)
    disp = (1 - f / 0.7) * 1.2; dev = 1 - f
    fig, ax = plt.subplots(figsize=(6.3, 3.3))
    ax.plot(f * 100, disp, color=TEAL, label="Disponível para os demais: (1 − f/0,70) × 1,20")
    ax.plot(f * 100, dev, color=LAR, label="Devido aos demais: 1 − f")
    ax.fill_between(f * 100, disp, dev, where=disp >= dev, color=TEAL, alpha=0.12)
    ax.fill_between(f * 100, disp, dev, where=disp < dev, color=LAR, alpha=0.12)
    ax.axvline(28, color=CINZA, ls="--", lw=1.2)
    rotulo(ax, 29.2, 1.12, "limiar: f = 28%", color=ESC)
    rotulo(ax, 4, 0.58, "banco solvente", color=TEAL); rotulo(ax, 35, 0.35, "corrida:\nbanco falido", color=LAR)
    ax.set_xlabel("Fração f dos depositantes que saca no primeiro período (%)"); ax.set_ylabel("Valor por real aplicado")
    ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(1)); ax.set_xlim(0, 50); ax.set_ylim(0, 1.3)
    ax.legend(loc="upper center", bbox_to_anchor=(0.5, -0.2), ncol=1, fontsize=8); titulo(ax, "O banco é solvente enquanto o saque antecipado não passa de 28%")
    salvar(fig, "fig01_corrida")

# ---------------- Capítulo 2: organograma do SFN
def caixa(ax, x, y, w, h, txt, cor, fs=8.5, tc="white"):
    ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.02,rounding_size=0.12", fc=cor, ec="none"))
    ax.text(x + w / 2, y + h / 2, txt, ha="center", va="center", color=tc, fontsize=fs, fontfamily="Source Sans Pro", fontweight="semibold", linespacing=1.15)
def fig_sfn():
    fig, ax = plt.subplots(figsize=(6.3, 4.3)); ax.set_xlim(0, 10); ax.set_ylim(0, 7); ax.axis("off"); ax.grid(False)
    ax.text(0.0, 6.55, "Órgãos normativos", fontsize=9, **{k: v for k, v in TIT.items() if k != "color"}, color=TEAL)
    for i, (n, c) in enumerate([("CMN\nmoeda, crédito, meta", ESC), ("CNSP\nSeguros privados", ESC), ("CNPC\nPrevidência fechada", ESC)]):
        caixa(ax, 0 + i * 3.4, 5.35, 3.2, 1.05, n, c, 8)
    ax.text(0.0, 4.7, "Entidades supervisoras", fontsize=9, **{k: v for k, v in TIT.items() if k != "color"}, color=TEAL)
    for i, (n, c) in enumerate([("Banco Central\nbancos, câmbio", TEAL), ("CVM\nValores mobiliários", TEAL), ("Susep\nSeguros", TEAL), ("Previc\nPrevid. fechada", TEAL)]):
        caixa(ax, 0 + i * 2.55, 3.55, 2.4, 1.05, n, c, 7.6)
    ax.text(0.0, 2.9, "Operadores e infraestrutura", fontsize=9, **{k: v for k, v in TIT.items() if k != "color"}, color=TEAL)
    ops = [("Bancos e cooperativas", AMB), ("Corretoras e\ndistribuidoras", AMB), ("Gestoras e\nadministradores", AMB), ("Seguradoras e\nprevidência", AMB)]
    for i, (n, c) in enumerate(ops):
        caixa(ax, 0 + i * 2.55, 1.75, 2.4, 0.95, n, c, 8, tc="#1f2937")
    caixa(ax, 0, 0.35, 10, 0.95, "B3 · depositária central · câmaras de compensação · sistema de pagamentos (STR, Pix)", "#e5e7eb", 8.5, tc="#1f2937")
    salvar(fig, "fig02_sfn")

# ---------------- Capítulo 3: princípio de Taylor
def fig_taylor():
    p = np.linspace(0, 10, 100); rs, ps = 5, 3
    i1 = rs + p + 0.5 * (p - ps); i2 = rs + p - 0.5 * (p - ps)
    fig, (a, b) = plt.subplots(1, 2, figsize=(6.4, 3.0), sharex=True)
    a.plot(p, i1, color=TEAL, label="φπ = 1,5 (reage mais que 1 para 1)"); a.plot(p, i2, color=LAR, label="φπ = 0,5 (reage menos)")
    a.plot(p, p, color=CINZA, ls="--", lw=1.2, label="i = π (juro real zero)"); a.set_ylabel("Juro nominal i (% a.a.)"); a.legend(fontsize=7.4, loc="upper left")
    titulo(a, "Juro nominal")
    b.plot(p, i1 - p, color=TEAL); b.plot(p, i2 - p, color=LAR); b.axhline(0, color=CINZA, lw=1, ls="--"); b.set_ylabel("Juro real i − π (% a.a.)"); titulo(b, "Juro real")
    for ax in (a, b): ax.set_xlabel("Inflação π (% a.a.)"); ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0))
    b.set_ylim(-1, 10); b.annotate("sobe com a inflação:\nestabiliza", (0.2, 7.4), fontsize=8, color=TEAL); b.annotate("cai com a inflação:\ndesestabiliza", (5.0, 0.2), fontsize=8, color=LAR)
    fig.tight_layout(); salvar(fig, "fig03_taylor")

# ---------------- Capítulo 4: Price e SAC; perfis de VPL
def fig_price_sac():
    fig, axs = plt.subplots(1, 2, figsize=(6.4, 3.1), sharey=True)
    dados = {"Price": ([10000, 6978.85, 3655.59], [30211.48, 33232.63, 36555.89]), "SAC": ([10000, 6666.67, 3333.33], [33333.33] * 3)}
    for ax, (nome, (j, a)) in zip(axs, dados.items()):
        x = np.arange(1, 4)
        ax.bar(x, a, color=TEAL, width=0.55, label="Amortização"); ax.bar(x, j, bottom=a, color=AMB, width=0.55, label="Juros")
        for xi, ji, ai in zip(x, j, a): ax.text(xi, ai + ji + 800, pt(ai + ji), ha="center", fontsize=8, color=ESC)
        ax.set_xticks(x); ax.set_xlabel("Prestação"); titulo(ax, nome); ax.yaxis.set_major_formatter(F(0)); ax.set_ylim(0, 58000)
    axs[0].set_ylabel("R$"); axs[0].legend(loc="upper right", fontsize=8)
    fig.tight_layout(); salvar(fig, "fig04_price_sac")
def fig_vpl():
    A = [-100, 20, 50, 80]; B = [-100, 70, 40, 30]
    npv = lambda r, cf: sum(c / (1 + r) ** k for k, c in enumerate(cf))
    r = np.linspace(0, 0.25, 300)
    cruz = brentq(lambda x: npv(x, A) - npv(x, B), 0.01, 0.4)
    ia = brentq(lambda x: npv(x, A), 0.01, 1); ib = brentq(lambda x: npv(x, B), 0.01, 1)
    fig, ax = plt.subplots(figsize=(6.3, 3.3))
    ax.plot(r * 100, [npv(x, A) for x in r], color=TEAL, label="Projeto A: (−100, 20, 50, 80)"); ax.plot(r * 100, [npv(x, B) for x in r], color=LAR, label="Projeto B: (−100, 70, 40, 30)")
    ax.axhline(0, color=CINZA, lw=1); ax.axvline(cruz * 100, color=CINZA, ls="--", lw=1.1)
    rotulo(ax, cruz * 100 + 0.4, 40, f"taxa de Fisher\n{pt(cruz*100,1)}%", color=ESC)
    ax.plot([ia * 100], [0], "o", color=TEAL); ax.plot([ib * 100], [0], "o", color=LAR)
    rotulo(ax, ia * 100 - 2.4, 5, f"TIR A {pt(ia*100,1)}%", color=TEAL); rotulo(ax, ib * 100 - 0.2, 7.5, f"TIR B {pt(ib*100,1)}%", color=LAR)
    ax.set_xlabel("Taxa de desconto (% a.a.)"); ax.set_ylabel("VPL"); ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0)); ax.legend(loc="upper right")
    titulo(ax, "Abaixo de 10,5% vale A; acima, vale B (a TIR ordena mal)"); salvar(fig, "fig05_vpl")

# ---------------- Capítulo 5: preço-yield, imunização
def fig_preco_yield():
    cf = np.array([100, 100, 1100.]); t = np.array([1, 2, 3.]); P = lambda y: (cf / (1 + y) ** t).sum()
    y0 = 0.12; p0 = P(y0); dm = (t * cf / (1 + y0) ** t).sum() / p0 / (1 + y0); cx = (cf * t * (t + 1) / (1 + y0) ** (t + 2)).sum() / p0
    y = np.linspace(0.04, 0.20, 200)
    fig, ax = plt.subplots(figsize=(6.3, 3.4))
    ax.plot(y * 100, [P(v) for v in y], color=TEAL, label="Preço exato")
    ax.plot(y * 100, p0 * (1 - dm * (y - y0)), color=LAR, ls="--", lw=1.6, label="Só duration (reta tangente)")
    ax.plot(y * 100, p0 * (1 - dm * (y - y0) + 0.5 * cx * (y - y0) ** 2), color=AMB, ls=":", lw=2, label="Duration + convexidade")
    ax.plot([12], [p0], "o", color=ESC); rotulo(ax, 12.4, p0 + 25, f"R$ {pt(p0,2)}", color=ESC)
    ax.set_xlabel("Yield (% a.a.)"); ax.set_ylabel("Preço (R$)"); ax.set_ylim(700, 1250); ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0))
    ax.legend(loc="upper right"); titulo(ax, "A convexidade corrige o erro da aproximação linear"); salvar(fig, "fig06_preco_yield")
def fig_imunizacao():
    L = 1000 / 1.1 ** 5; w = 0.6; A3, A8 = w * L, (1 - w) * L
    y = np.linspace(0.03, 0.17, 200)
    S = A3 * (1.1) ** 3 / (1 + y) ** 3 + A8 * (1.1) ** 8 / (1 + y) ** 8 - 1000 / (1 + y) ** 5
    fig, ax = plt.subplots(figsize=(6.3, 3.1))
    ax.plot(y * 100, S, color=TEAL); ax.fill_between(y * 100, 0, S, color=TEAL, alpha=0.12); ax.axhline(0, color=CINZA, lw=1)
    ax.plot([10], [0], "o", color=ESC); rotulo(ax, 10.4, 0.9, "yield inicial: excedente 0", color=ESC)
    ax.set_xlabel("Novo yield após um choque paralelo (% a.a.)"); ax.set_ylabel("Excedente: ativo − passivo (R$)"); ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(1))
    titulo(ax, "Carteira imunizada: excedente nunca negativo para choques pequenos"); salvar(fig, "fig07_imunizacao")

# ---------------- Capítulo 6: curvas e Nelson-Siegel
def fig_curvas():
    n = np.arange(1, 6); spot = [10, 11, 11.5, 11.8, 12]; fwd = [10, 12.01, 12.51, 12.70, 12.80]; par = [10, 10.95, 11.41, 11.68, 11.85]
    tau = np.linspace(0.05, 30, 400); b0, b1, b2, lam = 12, -3, 2, 2.0
    x = tau / lam; a = (1 - np.exp(-x)) / x; c1 = b1 * a; c2 = b2 * (a - np.exp(-x))
    fig, (A, B) = plt.subplots(1, 2, figsize=(6.5, 3.1))
    A.plot(n, spot, "o-", color=TEAL, label="À vista"); A.plot(n, fwd, "s--", color=LAR, label="A termo (1 ano)"); A.plot(n, par, "^:", color=AMB, label="Título ao par")
    A.set_xlabel("Prazo (anos)"); A.set_ylabel("Taxa (% a.a.)"); A.set_xticks(n); A.legend(fontsize=8, loc="lower right"); titulo(A, "Taxas à vista, a termo e ao par")
    A.yaxis.set_major_formatter(F(0))
    B.plot(tau, b0 + c1 + c2, color=TEAL, label="Curva y(τ)"); B.plot(tau, np.full_like(tau, b0), color=CINZA, ls="--", lw=1.2, label="Nível β₀")
    B.plot(tau, b0 + c1, color=AMB, ls=":", lw=1.8, label="Nível + inclinação"); B.set_xlabel("Prazo τ (anos)"); B.legend(fontsize=8, loc="lower right"); titulo(B, "Nelson-Siegel: nível, inclinação, curvatura")
    B.yaxis.set_major_formatter(F(0)); B.set_xscale("symlog", linthresh=1); B.set_xticks([0.25, 1, 5, 30]); B.set_xticklabels(["0,25", "1", "5", "30"])
    fig.tight_layout(); salvar(fig, "fig08_curvas")

# ---------------- Capítulo 7: distribuição de perdas (Vasicek)
def fig_vasicek():
    pd_, rho = 0.02, 0.15
    x = np.linspace(0.0005, 0.35, 1500); nx = norm.ppf(x)
    dens = np.sqrt((1 - rho) / rho) * np.exp(-0.5 * (((np.sqrt(1 - rho) * nx - norm.ppf(pd_)) ** 2) / rho - nx ** 2))
    wc = norm.cdf((norm.ppf(pd_) + np.sqrt(rho) * norm.ppf(0.999)) / np.sqrt(1 - rho))
    fig, ax = plt.subplots(figsize=(6.3, 3.2))
    ax.plot(x * 100, dens, color=TEAL); ax.fill_between(x * 100, 0, dens, where=x >= wc, color=LAR, alpha=0.35)
    ax.axvline(pd_ * 100, color=CINZA, ls="--", lw=1.1); ax.axvline(wc * 100, color=LAR, ls="--", lw=1.1)
    rotulo(ax, 2.4, 22, "média = PD = 2%\n(perda esperada)", color=ESC); rotulo(ax, wc * 100 + 0.6, 6, f"percentil 99,9%\n{pt(wc*100,1)}%", color=LAR)
    ax.set_xlim(0, 35); ax.set_ylim(0, 30); ax.set_xlabel("Taxa de inadimplência da carteira (%)"); ax.set_ylabel("Densidade")
    ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0))
    titulo(ax, "Com correlação 0,15, a cauda é longa: a perda inesperada supera muito a esperada"); salvar(fig, "fig09_vasicek")

# ---------------- Capítulo 8: utilidade côncava e equivalente certo
def fig_utilidade():
    U = lambda W: (1 - (100 / W) ** 2) / 2
    W = np.linspace(40, 170, 300)
    ec = 100 / np.sqrt(1 - 2 * (0.5 * U(50) + 0.5 * U(150)))
    fig, ax = plt.subplots(figsize=(6.3, 3.4))
    ax.plot(W, U(W), color=TEAL, label="Utilidade CRRA (γ = 3)")
    ax.plot([50, 150], [U(50), U(150)], color=CINZA, ls="--", lw=1.2, label="Corda: loteria 50/50")
    mid = 0.5 * U(50) + 0.5 * U(150)
    ax.plot([100], [mid], "o", color=LAR); ax.plot([ec], [mid], "o", color=ESC); ax.plot([100], [U(100)], "o", color=TEAL)
    ax.hlines(mid, ec, 100, color=LAR, lw=1.2); ax.vlines(ec, -2.6, mid, color=ESC, ls=":", lw=1.2)
    rotulo(ax, ec - 19, mid - 0.1, f"EC = {pt(ec,1)}", color=ESC); rotulo(ax, 102, mid - 0.4, "E[U]", color=LAR)
    ax.annotate("", (100, -2.3), (ec, -2.3), arrowprops=dict(arrowstyle="<->", color=LAR)); rotulo(ax, 76, -2.15, f"prêmio de risco = {pt(100-ec,1)}", color=LAR, ha="center")
    ax.set_ylim(-2.6, 0.5); ax.set_xlabel("Riqueza W"); ax.set_ylabel("Utilidade (normalizada)"); ax.yaxis.set_major_formatter(F(1)); ax.legend(loc="lower right")
    titulo(ax, "A concavidade gera aversão ao risco"); salvar(fig, "fig10_utilidade")

# ---------------- Capítulo 9: diversificação, fronteira, CML
def fig_diversificacao():
    n = np.arange(1, 101); s = np.sqrt(0.09 / n + (1 - 1 / n) * 0.027) * 100
    fig, ax = plt.subplots(figsize=(6.3, 3.1))
    ax.plot(n, s, color=TEAL); ax.axhline(np.sqrt(0.027) * 100, color=LAR, ls="--", lw=1.2)
    rotulo(ax, 2.0, np.sqrt(0.027) * 100 - 1.0, f"piso √c̄ = {pt(np.sqrt(0.027)*100,1)}% (risco não diversificável)", color=LAR)
    for k in (1, 2, 10, 30, 100):
        ax.plot([k], [s[k - 1]], "o", color=ESC, ms=4); rotulo(ax, k * 1.12, s[k - 1] + 0.7, pt(s[k - 1], 1) + "%", color=ESC)
    ax.set_xscale("log"); ax.set_xticks([1, 2, 5, 10, 30, 100]); ax.set_xticklabels(["1", "2", "5", "10", "30", "100"]); ax.set_xlabel("Número de ativos n")
    ax.set_ylabel("Volatilidade da carteira (%)"); ax.yaxis.set_major_formatter(F(0)); ax.set_ylim(14, 32)
    titulo(ax, "A diversificação elimina o risco específico, não o comum"); salvar(fig, "fig11_diversificacao")
def par(rho, w):
    s1, s2, m1, m2 = 15, 25, 10, 14
    v = (w * s1) ** 2 + ((1 - w) * s2) ** 2 + 2 * w * (1 - w) * rho * s1 * s2
    return np.sqrt(v), w * m1 + (1 - w) * m2
def fig_dois_ativos():
    w = np.linspace(0, 1, 400)
    fig, ax = plt.subplots(figsize=(6.3, 3.5))
    for rho, cor, lab in [(1, CINZA, "ρ = 1"), (0.3, TEAL, "ρ = 0,3"), (-0.5, AZUL, "ρ = −0,5"), (-1, LAR, "ρ = −1")]:
        s, m = par(rho, w); ax.plot(s, m, color=cor, label=lab)
    for rho, cor in [(0.3, TEAL), (-0.5, AZUL)]:
        s1, s2 = 15, 25; w1 = (s2 ** 2 - rho * s1 * s2) / (s1 ** 2 + s2 ** 2 - 2 * rho * s1 * s2); s, m = par(rho, np.array([w1]))
        ax.plot(s, m, "o", color=ESC); rotulo(ax, s[0] + (-4.5 if rho < 0 else 0.7), m[0] + (0.25 if rho < 0 else -0.05), f"GMV ({pt(s[0],1)}; {pt(m[0],2)})", color=ESC)
    ax.plot([15, 25], [10, 14], "s", color=AMB); rotulo(ax, 13.3, 9.65, "Ativo 1", color=ESC); rotulo(ax, 24.5, 13.55, "Ativo 2", color=ESC)
    ax.set_xlabel("Volatilidade (%)"); ax.set_ylabel("Retorno esperado (%)"); ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0)); ax.legend(loc="lower right", ncol=2)
    titulo(ax, "Quanto menor a correlação, mais a curva se curva"); salvar(fig, "fig12_dois_ativos")
def fig_fronteira():
    mu = np.array([10, 14.]); s = np.array([15, 25.]); rho = 0.3; rf = 6.0
    C = np.array([[s[0] ** 2, rho * s[0] * s[1]], [rho * s[0] * s[1], s[1] ** 2]]); Ci = np.linalg.inv(C); one = np.ones(2)
    A = one @ Ci @ mu; B = mu @ Ci @ mu; Cc = one @ Ci @ one; D = B * Cc - A ** 2
    m = np.linspace(7, 18, 300); sig = np.sqrt((Cc * m ** 2 - 2 * A * m + B) / D)
    z = Ci @ (mu - rf); wt = z / z.sum(); mt = wt @ mu; st = np.sqrt(wt @ C @ wt); sh = (mt - rf) / st
    mg = A / Cc; sg = np.sqrt(1 / Cc)
    fig, ax = plt.subplots(figsize=(6.3, 3.7))
    ax.plot(sig[m >= mg], m[m >= mg], color=TEAL, label="Fronteira eficiente"); ax.plot(sig[m < mg], m[m < mg], color=TEAL, ls=":", lw=1.6, label="Trecho ineficiente")
    x = np.linspace(0, 26, 50); ax.plot(x, rf + sh * x, color=LAR, label=f"CML (Sharpe = {pt(sh,3)})")
    ax.plot([st], [mt], "o", color=LAR); rotulo(ax, st + 0.6, mt - 0.55, f"Tangente ({pt(st,1)}; {pt(mt,2)})", color=LAR)
    ax.plot([sg], [mg], "o", color=ESC); rotulo(ax, sg + 0.6, mg - 0.55, "GMV", color=ESC)
    ax.plot([0], [rf], "o", color=ESC); rotulo(ax, 0.6, rf - 0.5, "ativo livre de risco (6%)", color=ESC)
    ax.plot(s, mu, "s", color=AMB); rotulo(ax, s[0] - 3.4, mu[0] - 0.7, "Ativo 1", color=ESC); rotulo(ax, s[1] - 1, mu[1] + 0.35, "Ativo 2", color=ESC)
    ax.set_xlim(0, 27); ax.set_ylim(4.5, 17); ax.set_xlabel("Volatilidade (%)"); ax.set_ylabel("Retorno esperado (%)")
    ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0)); ax.legend(loc="lower right")
    titulo(ax, "Com ativo livre de risco, todos escolhem a mesma carteira de risco"); salvar(fig, "fig13_fronteira")

# ---------------- Capítulo 10: SML
def fig_sml():
    b = np.linspace(0, 2, 50)
    fig, ax = plt.subplots(figsize=(6.3, 3.3))
    ax.plot(b, 6 + 5 * b, color=TEAL, label="SML: 6% + β × 5%")
    pts = [(1.0, 11.0, "Mercado", ESC), (1.2, 13.5, "Ativo barato\n(α = +1,5)", VERDE), (0.8, 9.0, "Ativo caro\n(α = −1,0)", LAR)]
    for x, y, lab, cor in pts:
        ax.plot([x], [y], "o", color=cor); rotulo(ax, x + 0.05, y + (0.4 if y > 11 else -1.1), lab, color=cor)
    ax.plot([1.2], [12], "o", mfc="white", color=VERDE); ax.vlines(1.2, 12, 13.5, color=VERDE, lw=1.4)
    ax.set_xlabel("Beta"); ax.set_ylabel("Retorno esperado (%)"); ax.xaxis.set_major_formatter(F(1)); ax.yaxis.set_major_formatter(F(0)); ax.set_ylim(5, 17)
    titulo(ax, "Acima da SML há alfa positivo; abaixo, negativo (valores hipotéticos)"); salvar(fig, "fig14_sml")

# ---------------- Capítulo 11: teoria do prospecto
def fig_prospecto():
    v = lambda x: np.where(x >= 0, np.abs(x) ** 0.88, -2.25 * np.abs(x) ** 0.88)
    x = np.linspace(-150, 150, 400); p = np.linspace(0.0005, 0.9995, 400); d = 0.61
    w = p ** d / (p ** d + (1 - p) ** d) ** (1 / d)
    fig, (A, B) = plt.subplots(1, 2, figsize=(6.5, 3.1))
    A.plot(x, v(x), color=TEAL); A.axhline(0, color=CINZA, lw=1); A.axvline(0, color=CINZA, lw=1)
    A.annotate("perda pesa\n2,25× o ganho", (-100, v(np.array([-100.]))[0]), (-145, -40), fontsize=8, color=LAR, arrowprops=dict(arrowstyle="->", color=LAR))
    A.set_xlabel("Ganho ou perda x"); A.set_ylabel("Valor v(x)"); A.xaxis.set_major_formatter(F(0)); A.yaxis.set_major_formatter(F(0)); titulo(A, "Função de valor")
    B.plot(p, w, color=TEAL, label="Peso w(p), δ = 0,61"); B.plot(p, p, color=CINZA, ls="--", lw=1.2, label="Probabilidade objetiva")
    B.set_xlabel("Probabilidade p"); B.set_ylabel("Peso decisório w(p)"); B.legend(loc="upper left", fontsize=8); B.xaxis.set_major_formatter(F(1)); B.yaxis.set_major_formatter(F(1)); titulo(B, "Ponderação de probabilidades")
    fig.tight_layout(); salvar(fig, "fig15_prospecto")

# ---------------- Capítulo 12: DCF
def dcf_ps(w, g):
    gr = [.10, .10, .08, .06, .05]; rev = 1000.; nop = []; fcf = []
    for gg in gr:
        rev *= 1 + gg; n = rev * 0.20 * 0.66; nop.append(n); fcf.append(n * (1 - gg / 0.15))
    pv = sum(f / (1 + w) ** (i + 1) for i, f in enumerate(fcf)); tv = nop[-1] * (1 + g) * (1 - g / 0.15) / (w - g)
    return (pv + tv / (1 + w) ** 5 - 400) / 100, pv, tv / (1 + w) ** 5
def fig_dcf_sens():
    w = np.linspace(0.095, 0.15, 100)
    fig, ax = plt.subplots(figsize=(6.3, 3.3))
    for g, cor in [(0.03, AZUL), (0.04, TEAL), (0.05, LAR)]:
        ax.plot(w * 100, [dcf_ps(x, g)[0] for x in w], color=cor, label=f"g = {pt(g*100,0)}%")
    ax.plot([12], [dcf_ps(0.12, 0.04)[0]], "o", color=ESC); rotulo(ax, 12.3, dcf_ps(0.12, 0.04)[0] + 0.7, "R$ 9,24 (caso-base)", color=ESC)
    ax.set_xlabel("WACC (%)"); ax.set_ylabel("Valor por ação (R$)"); ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0)); ax.legend(title="Crescimento perpétuo", title_fontsize=8)
    titulo(ax, "O valor é muito mais sensível ao WACC do que ao crescimento"); salvar(fig, "fig16_dcf")
def fig_ev_ponte():
    _, pv, pvtv = dcf_ps(0.12, 0.04)
    fig, ax = plt.subplots(figsize=(6.3, 3.2))
    labs = ["VP dos fluxos\nexplícitos", "VP do valor\nterminal", "Valor da\nfirma", "Dívida\nlíquida", "Valor do\ncapital próprio"]
    bot = [0, pv, 0, 1323.9 - 400, 0]; hei = [pv, pvtv, pv + pvtv, 400, pv + pvtv - 400]; cor = [TEAL, TEAL, ESC, LAR, AMB]
    ax.bar(range(5), hei, bottom=bot, color=cor, width=0.6)
    for i, (b, h) in enumerate(zip(bot, hei)): ax.text(i, b + h + 25, pt(h, 1), ha="center", fontsize=8.5, color=ESC)
    ax.set_xticks(range(5)); ax.set_xticklabels(labs, fontsize=8.5); ax.set_ylabel("Valor (R$ milhões)"); ax.yaxis.set_major_formatter(F(0)); ax.set_ylim(0, 1550); ax.grid(axis="x", visible=False)
    titulo(ax, "Da avaliação por fluxo de caixa ao valor do acionista (78% vem da perpetuidade)"); salvar(fig, "fig17_ponte_ev")

# ---------------- Capítulo 13: hedge de variância mínima
def fig_hedge():
    sS, sF, rho = 4.0, 4.1, 0.95; h = np.linspace(0, 1.6, 300); sd = np.sqrt(sS ** 2 + h ** 2 * sF ** 2 - 2 * h * rho * sS * sF); hs = rho * sS / sF
    fig, ax = plt.subplots(figsize=(6.3, 3.2))
    ax.plot(h, sd, color=TEAL); ax.plot([hs], [sS * np.sqrt(1 - rho ** 2)], "o", color=LAR); ax.plot([0], [sS], "o", color=ESC)
    rotulo(ax, hs + 0.08, 2.0, f"h* = {pt(hs,3)}\nrisco residual {pt(sS*np.sqrt(1-rho**2),2)}%", color=LAR); rotulo(ax, 0.1, sS + 0.15, "sem hedge: 4,0%", color=ESC)
    ax.set_xlabel("Razão de hedge h (contratos por unidade de exposição)"); ax.set_ylabel("Volatilidade do resultado (%)"); ax.xaxis.set_major_formatter(F(1)); ax.yaxis.set_major_formatter(F(1)); ax.set_ylim(0, 4.8)
    titulo(ax, "Há uma razão de hedge que minimiza o risco, mas o risco de base permanece"); salvar(fig, "fig18_hedge")

# ---------------- Capítulo 14: opções
def bs(S, K, T, r, sg):
    d1 = (np.log(S / K) + (r + sg ** 2 / 2) * T) / (sg * np.sqrt(T)); d2 = d1 - sg * np.sqrt(T)
    return S * norm.cdf(d1) - K * np.exp(-r * T) * norm.cdf(d2), norm.cdf(d1)
def fig_payoffs():
    S = np.linspace(60, 140, 400); fig, axs = plt.subplots(2, 2, figsize=(6.5, 5.0), sharex=True)
    pf = [("Compra de call (K = 100, prêmio 10)", np.maximum(S - 100, 0) - 10, [110]),
          ("Straddle comprado (call e put 100; custo 16)", np.maximum(S - 100, 0) + np.maximum(100 - S, 0) - 16, [84, 116]),
          ("Borboleta (90/100/110; custo 2)", np.maximum(S - 90, 0) - 2 * np.maximum(S - 100, 0) + np.maximum(S - 110, 0) - 2, [92, 108]),
          ("Collar (ativo + put 95 − call 110)", (S - 100) + np.maximum(95 - S, 0) - np.maximum(S - 110, 0) + 1, [99])]
    for ax, (tt, y, be) in zip(axs.flat, pf):
        ax.plot(S, y, color=TEAL); ax.axhline(0, color=CINZA, lw=1); ax.fill_between(S, 0, y, where=y >= 0, color=VERDE, alpha=0.15); ax.fill_between(S, 0, y, where=y < 0, color=LAR, alpha=0.15)
        for b in be: ax.plot([b], [0], "o", color=ESC, ms=4)
        ax.set_title(tt, loc="left", fontsize=8.8, **TIT); ax.yaxis.set_major_formatter(F(0)); ax.xaxis.set_major_formatter(F(0))
    for ax in axs[1]: ax.set_xlabel("Preço do ativo no vencimento")
    for ax in axs[:, 0]: ax.set_ylabel("Resultado")
    fig.tight_layout(); salvar(fig, "fig19_payoffs")
def fig_bs():
    S = np.linspace(60, 140, 300); c, d = bs(S, 100, 1, 0.05, 0.2)
    fig, (A, B) = plt.subplots(1, 2, figsize=(6.5, 3.0))
    A.plot(S, c, color=TEAL, label="Call (Black-Scholes)"); A.plot(S, np.maximum(S - 100 * np.exp(-0.05), 0), color=CINZA, ls="--", lw=1.2, label="Limite inferior"); A.plot(S, np.maximum(S - 100, 0), color=LAR, ls=":", label="Valor intrínseco")
    A.plot([100], [10.45], "o", color=ESC); rotulo(A, 103, 5, "10,45", color=ESC); A.set_xlabel("Preço do ativo S"); A.set_ylabel("Preço da call"); A.legend(fontsize=8, loc="upper left"); titulo(A, "Preço da call")
    B.plot(S, d, color=TEAL); B.plot([100], [0.637], "o", color=ESC); rotulo(B, 101, 0.52, "Δ = 0,637", color=ESC); B.set_xlabel("Preço do ativo S"); B.set_ylabel("Delta"); titulo(B, "Delta da call")
    for ax in (A, B): ax.xaxis.set_major_formatter(F(0))
    A.yaxis.set_major_formatter(F(0)); B.yaxis.set_major_formatter(F(1)); fig.tight_layout(); salvar(fig, "fig20_black_scholes")
def crr(n):
    dt = 1 / n; u = np.exp(0.2 * np.sqrt(dt)); d = 1 / u; q = (np.exp(0.05 * dt) - d) / (u - d)
    S = 100 * u ** np.arange(n, -1, -1) * d ** np.arange(0, n + 1); V = np.maximum(S - 100, 0)
    for _ in range(n): V = np.exp(-0.05 * dt) * (q * V[:-1] + (1 - q) * V[1:])
    return V[0]
def fig_binomial():
    n = np.arange(1, 101); v = [crr(k) for k in n]; bsv = bs(100, 100, 1, 0.05, 0.2)[0]
    fig, ax = plt.subplots(figsize=(6.3, 3.0))
    ax.plot(n, v, color=TEAL, lw=1.4, marker="o", ms=2.5); ax.axhline(bsv, color=LAR, ls="--", lw=1.3); rotulo(ax, 60, bsv + 0.25, f"Black-Scholes: {pt(bsv,2)}", color=LAR)
    ax.set_xlabel("Número de passos da árvore"); ax.set_ylabel("Preço da call"); ax.yaxis.set_major_formatter(F(0)); ax.set_ylim(8.5, 13)
    titulo(ax, "O modelo binomial converge, oscilando, ao de Black-Scholes"); salvar(fig, "fig21_binomial")

# ---------------- Capítulo 15: VaR e ES
def fig_var():
    x = np.linspace(-6, 6, 800); nn = norm.pdf(x); nu = 4; sc = np.sqrt((nu - 2) / nu); tt = student.pdf(x / sc, nu) / sc
    fig, (A, B) = plt.subplots(1, 2, figsize=(6.5, 3.2))
    A.plot(x, nn, color=TEAL); a = norm.ppf(0.95); A.fill_between(x, 0, nn, where=x >= a, color=LAR, alpha=0.35)
    A.axvline(a, color=LAR, ls="--", lw=1.1); es = norm.pdf(a) / 0.05; A.axvline(es, color=ESC, ls="--", lw=1.1)
    rotulo(A, a - 0.15, 0.33, f"VaR 95%\n{pt(a,3)}σ", color=LAR, ha="right"); rotulo(A, es + 0.12, 0.19, f"ES 95%\n{pt(es,3)}σ", color=ESC)
    A.set_xlim(-4, 5); A.set_xlabel("Perda (em desvios-padrão)"); A.set_ylabel("Densidade"); titulo(A, "VaR é o quantil; ES, a média da cauda"); A.yaxis.set_major_formatter(F(1)); A.xaxis.set_major_formatter(F(0))
    xx = x[x >= 1.5]; B.semilogy(xx, nn[x >= 1.5], color=TEAL, label="Normal"); B.semilogy(xx, tt[x >= 1.5], color=LAR, label="t com 4 g.l.")
    v99n, v99t = norm.ppf(0.99), student.ppf(0.99, nu) * sc; B.axvline(v99n, color=TEAL, ls=":", lw=1.1); B.axvline(v99t, color=LAR, ls=":", lw=1.1)
    rotulo(B, v99n - 0.1, 3e-6, f"VaR 99%\nnormal {pt(v99n,2)}", color=TEAL, ha="right"); rotulo(B, v99t + 0.1, 3e-6, f"VaR 99%\nt: {pt(v99t,2)}", color=LAR)
    B.set_xlabel("Perda (em desvios-padrão)"); titulo(B, "Cauda: t tem mais massa extrema"); B.legend(fontsize=8, loc="upper right"); B.xaxis.set_major_formatter(F(0))
    fig.tight_layout(); salvar(fig, "fig22_var_es")

# ---------------- Capítulo 16: retorno x risco, Brinson
def fig_sharpe():
    rf = 6
    fig, ax = plt.subplots(figsize=(6.3, 3.4)); x = np.linspace(0, 25, 50)
    pts = {"Fundo A": (10, 10.8, TEAL, 0.48), "Fundo B": (20, 15, LAR, 0.45), "Mercado": (15, 12, CINZA, 0.40)}
    for n, (s, r, c, sh) in pts.items():
        ax.plot(x, rf + sh * x, color=c, lw=1.2, ls="--", alpha=0.8); ax.plot([s], [r], "o", color=c, ms=7); rotulo(ax, s - 0.4 if n == "Fundo A" else s + 0.4, r + (0.5 if n == "Fundo A" else -0.95), f"{n} (Sharpe {pt(sh,2)})", color=c, ha=("right" if n == "Fundo A" else "left"))
    ax.plot([0], [rf], "o", color=ESC); rotulo(ax, 0.4, rf - 0.9, "taxa livre de risco", color=ESC)
    ax.plot([15], [rf + 0.48 * 15], "^", color=TEAL); rotulo(ax, 14.6, rf + 0.48 * 15 + 0.55, "M² de A = 13,2%", color=TEAL, ha="right")
    ax.set_xlim(0, 25); ax.set_ylim(4, 17); ax.set_xlabel("Volatilidade (%)"); ax.set_ylabel("Retorno (%)"); ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0))
    titulo(ax, "A inclinação da reta até cada fundo é seu índice de Sharpe"); salvar(fig, "fig23_sharpe")
def fig_brinson():
    labs = ["Alocação", "Seleção", "Interação", "Retorno ativo\ntotal"]; val = [0.20, 0.90, 0.15]
    fig, ax = plt.subplots(figsize=(6.3, 3.0)); acc = 0
    for i, v in enumerate(val): ax.bar(i, v, bottom=acc, color=[TEAL, AMB, AZUL][i], width=0.55); ax.text(i, acc + v + 0.04, "+" + pt(v, 2), ha="center", fontsize=9, color=ESC); acc += v
    ax.bar(3, acc, color=ESC, width=0.55); ax.text(3, acc + 0.04, "+" + pt(acc, 2), ha="center", fontsize=9, color=ESC)
    ax.set_xticks(range(4)); ax.set_xticklabels(labs); ax.set_ylabel("Pontos percentuais"); ax.yaxis.set_major_formatter(F(1)); ax.grid(axis="x", visible=False); ax.set_ylim(0, 1.5)
    titulo(ax, "Atribuição de Brinson: o ganho veio da seleção, não da alocação"); salvar(fig, "fig24_brinson")

# ---------------- Capítulo 17: metas e sequência de retornos
def fig_metas():
    def prob(mu, sg, T, tgt): return 1 - norm.cdf((np.log(tgt / 100) - (mu - sg ** 2 / 2) * T) / (sg * np.sqrt(T)))
    tg = np.linspace(110, 260, 200)
    fig, ax = plt.subplots(figsize=(6.3, 3.3))
    ax.plot(tg, [prob(0.09, 0.15, 10, x) * 100 for x in tg], color=LAR, label="Agressiva (9%; σ = 15%)"); ax.plot(tg, [prob(0.06, 0.05, 10, x) * 100 for x in tg], color=TEAL, label="Conservadora (6%; σ = 5%)")
    for x in (160, 250): ax.axvline(x, color=CINZA, ls=":", lw=1)
    rotulo(ax, 161, 8, "meta 160:\n74,8% × 77,1%", color=ESC); rotulo(ax, 226, 60, "meta 250:\n39,3% × 1,9%", color=ESC)
    ax.set_xlabel("Meta de riqueza após 10 anos (patrimônio inicial 100)"); ax.set_ylabel("Probabilidade de atingir a meta (%)"); ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0)); ax.legend(loc="lower left")
    titulo(ax, "O melhor nível de risco depende da meta"); salvar(fig, "fig25_metas")
def fig_sequencia():
    r = [0.2, 0.1, 0.0, -0.1, -0.2]
    def path(rs):
        w = 1000; out = [w]
        for x in rs: w = (w - 50) * (1 + x); out.append(w)
        return out
    a = path(r); b = path(r[::-1]); x = np.arange(0, 6)
    fig, ax = plt.subplots(figsize=(6.3, 3.2))
    ax.plot(x, a, "o-", color=TEAL, label=f"Ganhos primeiro: termina em {pt(a[-1],0)}"); ax.plot(x, b, "s-", color=LAR, label=f"Perdas primeiro: termina em {pt(b[-1],0)}")
    ax.set_xlabel("Ano de aposentadoria"); ax.set_ylabel("Patrimônio (retiradas de 50 por ano)"); ax.yaxis.set_major_formatter(F(0)); ax.set_ylim(500, 1300); ax.legend(loc="upper right")
    titulo(ax, "Mesmos retornos, ordem inversa: o risco de sequência"); salvar(fig, "fig26_sequencia")

# ---------------- Capítulo 18: ciclo da operação e compensação
def fig_ciclo():
    fig, ax = plt.subplots(figsize=(6.5, 2.2)); ax.set_xlim(0, 12); ax.set_ylim(0, 2.3); ax.axis("off"); ax.grid(False)
    etapas = [("Pré-\nnegociação", "cadastro, limites"), ("Negociação", "casamento\nde ordens"), ("Confirmação", "e alocação"), ("Compensação", "obrigações\nlíquidas"), ("Liquidação", "entrega ×\npagamento"), ("Custódia", "titularidade,\neventos")]
    cores = [AZUL, TEAL, TEAL, AMB, AMB, ESC]
    for i, (e, c) in enumerate(zip(etapas, cores)):
        x = i * 2.0; tc = "white" if c != AMB else "#1f2937"
        ax.add_patch(FancyBboxPatch((x, 0.45), 1.8, 1.5, boxstyle="round,pad=0.02,rounding_size=0.12", fc=c, ec="none"))
        ax.text(x + 0.9, 1.55, e[0], ha="center", va="center", color=tc, fontsize=7.6, fontweight="semibold", linespacing=1.05)
        ax.text(x + 0.9, 0.85, e[1], ha="center", va="center", color=tc, fontsize=6.6, linespacing=1.05)
        if i < 5: ax.add_patch(FancyArrowPatch((x + 1.82, 1.2), (x + 2.0, 1.2), arrowstyle="-|>", mutation_scale=8, color=CINZA))
    ax.text(6.0, 0.1, "D+0 → D+2 (ações) · contraparte central e depositária central", ha="center", fontsize=8, color=CINZA)
    salvar(fig, "fig27_ciclo")
def fig_netting():
    fig, (A, B) = plt.subplots(1, 2, figsize=(6.5, 3.1))
    pos = {"A": (0, 1), "B": (2, 1), "C": (1, -0.3)}
    for ax, tt in ((A, "Obrigações brutas: 260"), (B, "Posição líquida: 20")):
        ax.set_xlim(-0.8, 2.8); ax.set_ylim(-1.0, 1.9); ax.axis("off"); ax.grid(False); ax.set_title(tt, loc="left", **TIT)
        for n, (x, y) in pos.items(): ax.add_patch(Circle((x, y), 0.28, fc=TEAL, ec="none")); ax.text(x, y, n, ha="center", va="center", color="white", fontsize=11, fontweight="semibold")
    def seta(ax, a, b, txt, rad=0.0, cor=CINZA, off=(0, 0)):
        (x1, y1), (x2, y2) = pos[a], pos[b]
        ax.add_patch(FancyArrowPatch((x1, y1), (x2, y2), arrowstyle="-|>", mutation_scale=11, color=cor, lw=1.4, connectionstyle=f"arc3,rad={rad}", shrinkA=14, shrinkB=14))
        ax.text((x1 + x2) / 2 + off[0], (y1 + y2) / 2 + off[1], txt, ha="center", fontsize=8.5, color=cor)
    seta(A, "A", "B", "100", 0.0, off=(0, 0.12)); seta(A, "B", "C", "80", 0.0, off=(0.22, 0.0)); seta(A, "C", "A", "60", 0.0, off=(-0.22, 0.0)); seta(A, "B", "A", "20", 0.35, off=(0, -0.38), cor=LAR)
    seta(B, "A", "CCP", "", 0) if False else None
    B.add_patch(Circle((1, 0.6), 0.34, fc=AMB, ec="none")); B.text(1, 0.6, "CCP", ha="center", va="center", fontsize=9, fontweight="semibold", color="#1f2937")
    B.add_patch(FancyArrowPatch(pos["A"], (0.82, 0.8), arrowstyle="-|>", mutation_scale=11, color=LAR, lw=1.6, shrinkA=14, shrinkB=2)); B.text(0.15, 0.58, "A paga 20", fontsize=8.5, color=LAR)
    B.add_patch(FancyArrowPatch((1.18, 0.4), pos["C"], arrowstyle="-|>", mutation_scale=11, color=VERDE, lw=1.6, shrinkA=2, shrinkB=14)); B.text(1.5, 0.1, "C recebe 20", fontsize=8.5, color=VERDE); B.text(2.0, 0.55, "B: saldo 0", ha="center", fontsize=8.5, color=CINZA)
    fig.tight_layout(); salvar(fig, "fig28_netting")

# ---------------- Capítulo 19: alertas de PLD
def fig_alertas():
    fig, ax = plt.subplots(figsize=(6.3, 2.9))
    ax.barh(["Alertas gerados\n(5.085)"], [90], color=VERDE, height=0.5, label="Verdadeiros (90)"); ax.barh(["Alertas gerados\n(5.085)"], [4995], left=[90], color=LAR, height=0.5, alpha=0.75, label="Falsos (4.995)")
    ax.barh(["Operações suspeitas\n(100 em 100.000)"], [90], color=TEAL, height=0.5); ax.barh(["Operações suspeitas\n(100 em 100.000)"], [10], left=[90], color=CINZA, height=0.5, label="Não detectadas (10)")
    ax.text(5200, 1, "precisão = 90 ÷ 5.085 = 1,77%", fontsize=9, color=ESC, va="center", fontfamily="Hanken Grotesk", fontweight="semibold")
    ax.set_xlim(0, 8800); ax.set_xlabel("Número de clientes"); ax.xaxis.set_major_formatter(F(0)); ax.grid(axis="y", visible=False); ax.legend(loc="lower right", fontsize=8)
    titulo(ax, "Evento raro: mais de 98% dos alertas são falsos, mesmo com bom sistema"); salvar(fig, "fig29_alertas")

# ---------------- Capítulo 20: diferimento
def fig_diferimento():
    t = np.arange(0, 21); r, tau = 0.10, 0.15
    anual = (1 + r * (1 - tau)) ** t; dif = 1 + ((1 + r) ** t - 1) * (1 - tau); sem = (1 + r) ** t
    fig, ax = plt.subplots(figsize=(6.3, 3.3))
    ax.plot(t, sem, color=CINZA, ls="--", lw=1.4, label="Sem imposto"); ax.plot(t, dif, color=TEAL, label="Imposto só no fim (diferido)"); ax.plot(t, anual, color=LAR, label="Imposto pago todo ano")
    ax.text(20.2, dif[-1], pt(dif[-1], 2), fontsize=8.5, color=TEAL, va="center"); ax.text(20.2, anual[-1], pt(anual[-1], 2), fontsize=8.5, color=LAR, va="center"); ax.text(20.2, sem[-1], pt(sem[-1], 2), fontsize=8.5, color=CINZA, va="center")
    ax.set_xlim(0, 22.5); ax.set_xlabel("Anos"); ax.set_ylabel("Capital por unidade investida"); ax.yaxis.set_major_formatter(F(0)); ax.legend(loc="upper left")
    titulo(ax, "O diferimento do imposto vale 14,8% a mais em 20 anos"); salvar(fig, "fig30_diferimento")

# ---------------- Capítulo 12: múltiplos justos (P/L e P/VPA)
def fig_multiplos():
    r = 0.12; g = np.linspace(0, 0.10, 200)
    fig, (A, B) = plt.subplots(1, 2, figsize=(6.5, 3.3))
    for roe, cor in [(0.08, CINZA), (0.12, AMB), (0.16, TEAL), (0.20, AZUL)]:
        ok = g <= roe + 1e-12   # payout não negativo: g não pode exceder o ROE
        A.plot(g[ok] * 100, ((roe - g) / (r - g))[ok], color=cor, label=f"ROE = {pt(roe*100,0)}%")
        B.plot(g[ok] * 100, ((1 - g / roe) / (r - g))[ok], color=cor)
    A.axhline(1, color=CINZA, lw=1, ls=":"); A.plot([6], [(0.16 - 0.06) / (r - 0.06)], "o", color=ESC); rotulo(A, 6.3, 1.15, "ROE 16%, g = 6%:\nP/VPA = 1,67", color=ESC)
    A.set_ylim(0, 4); A.set_xlim(0, 10); A.set_xlabel("Crescimento perpétuo g (%)"); A.set_ylabel("P/VPA justo = (ROE − g) / (r − g)"); A.legend(fontsize=7.6, loc="upper left", ncol=2); titulo(A, "P/VPA justo (r = 12%)")
    B.plot([8], [(1 - 0.08 / 0.16) / (r - 0.08)], "o", color=ESC); rotulo(B, 4.6, 14.5, "ROE 16%, g = 8%:\nP/L = 12,5", color=ESC)
    B.set_ylim(0, 30); B.set_xlim(0, 10); B.set_xlabel("Crescimento perpétuo g (%)"); B.set_ylabel("P/L justo = payout / (r − g)"); titulo(B, "P/L justo (r = 12%)")
    for ax in (A, B): ax.xaxis.set_major_formatter(F(0)); ax.yaxis.set_major_formatter(F(0))
    A.yaxis.set_major_formatter(F(1)); fig.tight_layout(); salvar(fig, "fig31_multiplos")

# ---------------- Capítulo 20: tabela regressiva de IR e comparação líquida
def fig_tabela_ir():
    faixas = ["Até 180\ndias", "181 a 360\ndias", "361 a 720\ndias", "Acima de\n720 dias"]; aliq = [22.5, 20.0, 17.5, 15.0]
    cdi = 14.65; d = (1 + cdi / 100) ** (1 / 252) - 1
    du = [124, 248, 496, 756]  # resgate em 180, 360 e 720 dias corridos e em 3 anos
    liq = [100 * ((1 + ((1 + d) ** n - 1) * (1 - a / 100)) ** (252 / n) - 1) for n, a in zip(du, aliq)]
    lci = lambda p: 100 * ((1 + p * d) ** 252 - 1)
    fig, (A, B) = plt.subplots(1, 2, figsize=(6.5, 3.3))
    A.bar(range(4), aliq, color=[LAR, AMB, TEAL, ESC], width=0.6)
    for i, a in enumerate(aliq): A.text(i, a + 0.5, pt(a, 1) + "%", ha="center", fontsize=8.5, color=ESC)
    A.set_xticks(range(4)); A.set_xticklabels(faixas, fontsize=8); A.set_ylim(0, 27); A.set_ylabel("Alíquota de IR sobre o rendimento (%)"); A.grid(axis="x", visible=False); A.yaxis.set_major_formatter(F(0)); titulo(A, "Tabela regressiva")
    B.bar(range(4), liq, color=[LAR, AMB, TEAL, ESC], width=0.6)
    for i, v in enumerate(liq): B.text(i, v + 0.12, pt(v, 2) + "%", ha="center", fontsize=8.5, color=ESC)
    B.axhline(lci(0.90), color=VERDE, lw=1.4, ls="--"); B.axhline(lci(0.92), color=ROXO, lw=1.4, ls=":")
    B.text(-0.45, lci(0.90) - 0.32, "LCI 90% do CDI (isenta): 13,09%", fontsize=7.6, color=VERDE, ha="left"); B.text(-0.45, lci(0.92) + 0.12, "LCI 92% do CDI (isenta): 13,40%", fontsize=7.6, color=ROXO, ha="left")
    B.set_xticks(range(4)); B.set_xticklabels(["180\ndias", "360\ndias", "720\ndias", "3 anos"], fontsize=8); B.set_ylim(9, 14.4); B.set_ylabel("CDB 100% do CDI, líquido (% a.a.)"); B.grid(axis="x", visible=False); B.yaxis.set_major_formatter(F(0)); titulo(B, "Líquido de um CDB (CDI = 14,65%)")
    fig.tight_layout(); salvar(fig, "fig32_tabela_ir")

# ---------------- Capítulo 11: estudo de evento (CAR)
def fig_car():
    d = np.arange(-10, 31)
    efi = np.where(d >= 0, 4.0, 0.0)
    sub = np.where(d < 0, 0.0, 2.0 + 2.0 * (1 - np.exp(-d / 8.0)))
    sob = np.where(d < 0, 0.0, 4.0 + 2.0 * np.exp(-d / 8.0))
    fig, ax = plt.subplots(figsize=(6.3, 3.3))
    ax.plot(d, efi, color=TEAL, label="Reação eficiente"); ax.plot(d, sub, color=AMB, label="Subreação (deriva)"); ax.plot(d, sob, color=LAR, label="Sobrerreação (reversão)")
    ax.axvline(0, color=CINZA, ls="--", lw=1.2); rotulo(ax, 0.6, 0.2, "anúncio (dia 0)", color=ESC)
    ax.set_xlabel("Dias em relação ao anúncio"); ax.set_ylabel("CAR (%)"); ax.yaxis.set_major_formatter(F(0)); ax.legend(loc="center right")
    titulo(ax, "Estudo de evento: três reações a uma notícia positiva"); salvar(fig, "fig33_car")

# ---------------- Capítulo 2: linha do tempo institucional
def fig_linha_tempo():
    ev = [(1964, "Lei 4.595:\nCMN e Banco Central"), (1965, "Lei 4.728:\nmercado de capitais"), (1976, "Leis 6.385 e 6.404:\nCVM e S.A."), (1995, "PROER"), (1999, "Metas para\na inflação"), (2020, "Pix"), (2021, "LC 179:\nautonomia do BC")]
    fig, ax = plt.subplots(figsize=(6.5, 2.9))
    ax.axhline(0, color=ESC, lw=2.2); ax.set_ylim(-1.6, 1.6); ax.set_xlim(1958, 2027)
    alt = [1.0, -1.0, 1.0, -1.0, 1.0, -1.0, 1.0]
    for (x, s), y in zip(ev, alt):
        ax.plot([x, x], [0, y * 0.55], color=CINZA, lw=1); ax.plot([x], [0], "o", color=TEAL, ms=7)
        ax.text(x, y * 0.62, f"{x}\n{s}", ha="center", va="bottom" if y > 0 else "top", fontsize=7.6, color=ESC)
    ax.axis("off"); ax.grid(False)
    titulo(ax, "Marcos institucionais do sistema financeiro brasileiro"); salvar(fig, "fig34_linha_tempo")

if __name__ == "__main__":
    for nome, fn in list(globals().items()):
        if nome.startswith("fig_") and callable(fn):
            fn(); print("ok", nome)
