import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent

def componentes():
    nomes = ["Governo 1 ano\nindexado", "Governo 1 ano\nnominal", "Governo 10 anos\nnominal", "Empresa 10 anos\nlíquido", "Empresa 10 anos\npouco líquido", "Ação da\nempresa"]
    partes = [("Taxa real livre de risco", TEAL, [1.5] * 6), ("Inflação esperada", AMB, [0, 2.6, 2.6, 2.6, 2.6, 2.6]),
              ("Prazo", AZUL, [0, 0, .9, .9, .9, .9]), ("Crédito", LAR, [0, 0, 0, 1.1, 1.1, 0]), ("Liquidez", ROXO, [0, 0, 0, 0, .7, 0]),
              ("Risco de ações", ESC, [0, 0, 0, 0, 0, 5.0])]
    fig, ax = plt.subplots(figsize=(7.2, 3.7)); base = np.zeros(6)
    for n, c, v in partes:
        v = np.array(v, float); ax.bar(range(6), v, bottom=base, color=c, width=.62, label=n, edgecolor="white", linewidth=1.2); base += v
    for i, b in enumerate(base): ax.text(i, b + .15, pt(b, 1) + "%", ha="center", color=ESC, fontsize=9.5, fontweight="bold")
    ax.set_xticks(range(6), nomes, fontsize=8.2); ax.set_ylim(0, 11.5); ax.set_ylabel("Taxa anual (%)"); ax.grid(axis="x", visible=False)
    ax.legend(loc="upper left", ncol=2); salvar(fig, PASTA, "m01_componentes")

def alavancagem():
    x = np.linspace(-6, 14, 50); fig, ax = plt.subplots(figsize=(6.6, 3.4))
    for d, c in ((0, CINZA), (.6, TEAL), (1.5, LAR)):
        ax.plot(x, x + d * (x - 4), color=c); ax.text(14.2, 14 + d * 10, f"D/E = {pt(d, 1)}", color=c, va="center", fontsize=9, fontweight="bold")
    ax.axhline(0, color="#9ca3af", lw=.8); ax.plot([4], [4], "o", color=ESC, ms=7, zorder=5)
    ax.annotate("Ativo rende 4%,\no custo da dívida", (4, 4), xytext=(5.5, -9), fontsize=9, color=ESC, arrowprops=dict(arrowstyle="-", color=CINZA))
    ax.set_xlim(-6, 16.6); ax.set_xticks(range(-6, 15, 2)); ax.set_xlabel("Retorno dos ativos (%)"); ax.set_ylabel("Retorno do capital próprio (%)"); ax.xaxis.set_major_formatter(F()); ax.yaxis.set_major_formatter(F())
    salvar(fig, PASTA, "m02_alavancagem")

def pesos():
    met = ["Preço", "Pesos iguais", "Capitalização", "Capitalização\najustada", "Fundamentos\n(lucro)"]; ret = [11.67, 8.33, 2.42, 4.78, 2.20]
    v = {"Angico (+10%)": [90, 1, 900, 900, 60], "Buriti (−10%)": [30, 1, 6000, 3600, 300], "Cedro (+25%)": [60, 1, 3000, 2400, 140]}
    tot = np.sum(list(v.values()), axis=0); base = np.zeros(5); fig, ax = plt.subplots(figsize=(7, 3.3)); y = np.arange(5)[::-1]
    for (n, q), c in zip(v.items(), (TEAL, AMB, AZUL)):
        w = np.array(q) / tot * 100; ax.barh(y, w, left=base, color=c, height=.62, label=n, edgecolor="white", linewidth=1.2)
        for yy, b, ww in zip(y, base, w): ax.text(b + ww / 2, yy, pt(ww, 1) + "%", ha="center", va="center", color="#1f2937" if c == AMB else "white", fontsize=8.6)
        base += w
    for yy, r in zip(y, ret): ax.text(102, yy, "+" + pt(r, 2) + "%", va="center", color=ESC, fontsize=10, fontweight="bold")
    ax.text(102, 4.62, "Retorno", color=ESC, fontsize=9); ax.set_yticks(y, met); ax.set_xlim(0, 114); ax.set_ylim(-.5, 4.9); ax.set_xticks(range(0, 101, 20)); ax.set_xlabel("Peso no índice (%)")
    ax.grid(axis="y", visible=False); ax.legend(loc="upper center", bbox_to_anchor=(.44, 1.14), ncol=3); salvar(fig, PASTA, "m03_pesos")

def replicacao():
    fig, ax = plt.subplots(figsize=(7.2, 3.2)); ax.set_xlim(0, 10); ax.set_ylim(0, 4.4); ax.axis("off")
    caixa(ax, .2, 1.55, 2.7, 1.3, "Hoje\nAção: 50\n0,40 × 50 − c", tam=9.5)
    caixa(ax, 5.6, 2.75, 4.2, 1.3, "Alta: ação 60, opção 6\n0,40 × 60 − 6 = 18", VERDE, "#ecfdf5", 9.5)
    caixa(ax, 5.6, .35, 4.2, 1.3, "Baixa: ação 45, opção 0\n0,40 × 45 − 0 = 18", LAR, "#fff7ed", 9.5)
    seta(ax, (3.0, 2.45), (5.5, 3.4)); seta(ax, (3.0, 1.95), (5.5, 1.0))
    ax.text(4.55, 2.2, "18 ÷ 1,04 = 17,31\nc = 20 − 17,31 = 2,69", ha="left", va="center", fontsize=9.5, color=ESC, fontweight="bold")
    salvar(fig, PASTA, "m04_replicacao")

def formas():
    from scipy.stats import skewnorm, norm, t
    fig, axs = plt.subplots(1, 3, figsize=(8.6, 2.75)); x = np.linspace(-4.2, 4.2, 801)
    for ax, a, tit in ((axs[0], -8, "Assimetria negativa"), (axs[1], 8, "Assimetria positiva")):
        s = 1.6; loc = -skewnorm.mean(a) * s; y = skewnorm.pdf(x, a, loc, s); ax.fill_between(x, y, color=TEAL, alpha=.16); ax.plot(x, y, color=TEAL)
        mo = x[y.argmax()]; md = skewnorm.median(a, loc, s); me = 0.0
        for v, c, n in ((mo, AZUL, "Moda"), (md, AMB, "Mediana"), (me, LAR, "Média")): ax.plot([v, v], [0, skewnorm.pdf(v, a, loc, s)], color=c, lw=1.8, label=n)
        ax.legend(loc="upper left" if a < 0 else "upper right", handlelength=1.1); titulo(ax, tit); ax.set_ylim(0, .56)
    ax = axs[2]; g = 4; k = np.sqrt(g / (g - 2)); ax.plot(x, norm.pdf(x), color=CINZA, label="Normal"); ax.plot(x, t.pdf(x * k, g) * k, color=LAR, label="Caudas pesadas")
    ax.set_yscale("log"); ax.set_ylim(1e-4, 20); ax.legend(loc="upper left", ncol=1); titulo(ax, "Curtose (escala log)")
    for ax in axs: ax.set_yticks([]); ax.minorticks_off(); ax.set_xticks([]); ax.grid(False); ax.set_xlabel("Retorno")
    fig.tight_layout(); salvar(fig, PASTA, "m05_formas")

def correlacao():
    rng = np.random.default_rng(7); fig, axs = plt.subplots(1, 4, figsize=(8.8, 2.4))
    x = rng.normal(size=40); e = rng.normal(size=40); u = np.linspace(-2, 2, 41); w = rng.normal(size=25) * .5; z = rng.normal(size=25) * .5
    for ax, (a, b), n in zip(axs, ((x, .9 * x + .4 * e), (x, -.6 * x + .8 * e), (u, u ** 2), (np.append(w, 5), np.append(z, 5))), ("1. Positiva forte", "2. Negativa moderada", "3. Relação em U", "4. Um extremo")):
        ax.scatter(a, b, s=16, color=TEAL, alpha=.8, linewidths=0); r = np.corrcoef(a, b)[0, 1]; titulo(ax, n); ax.set_xticks([]); ax.set_yticks([])
        ax.set_xlabel("Correlação: " + pt(r + 0.0 if abs(r) > .005 else 0, 2).replace("-", "−"), fontsize=9.5, color=ESC)
    axs[3].scatter([5], [5], s=26, color=LAR, zorder=5); fig.tight_layout(); salvar(fig, PASTA, "m05_correlacao")

def arvore():
    fig, ax = plt.subplots(figsize=(7.6, 3.7)); ax.set_xlim(0, 11.2); ax.set_ylim(0, 6); ax.axis("off")
    caixa(ax, .1, 2.45, 2.3, 1.1, "Valor esperado\n4,02", tam=9.5)
    caixa(ax, 4.1, 4.0, 2.4, 1.1, "Minério sobe\nmédia 4,70", VERDE, "#ecfdf5", 9.5); caixa(ax, 4.1, .9, 2.4, 1.1, "Minério cai\nmédia 3,00", LAR, "#fff7ed", 9.5)
    seta(ax, (2.45, 3.3), (4.05, 4.5)); seta(ax, (2.45, 2.7), (4.05, 1.5))
    ax.text(2.95, 4.15, "0,6", fontsize=10, color=ESC, ha="center"); ax.text(2.95, 1.75, "0,4", fontsize=10, color=ESC, ha="center")
    for y0, y1, p, v, c in ((4.75, 5.35, "0,7", "5,00", "0,42"), (4.35, 3.8, "0,3", "4,00", "0,18"), (1.65, 2.25, "0,5", "3,50", "0,20"), (1.25, .7, "0,5", "2,50", "0,20")):
        seta(ax, (6.55, y0), (8.2, y1)); ax.text(7.25, (y0 + y1) / 2 + (.27 if y1 > y0 else -.33), p, fontsize=10, color=ESC, ha="center")
        ax.text(8.35, y1, f"{v}", fontsize=11, color=ESC, va="center", fontweight="bold"); ax.text(9.35, y1, f"probab. {c}", fontsize=9.5, color=CINZA, va="center")
    salvar(fig, PASTA, "m06_arvore")

def lognormal():
    from scipy.stats import norm, lognorm
    fig, axs = plt.subplots(1, 2, figsize=(8, 2.9)); x = np.linspace(-60, 76, 400); a, b = axs
    a.plot(x, norm.pdf(x, 8, 20), color=TEAL); a.fill_between(x, norm.pdf(x, 8, 20), color=TEAL, alpha=.16); a.axvline(8, color=LAR, lw=1.6); a.text(11, .0212, "Média = mediana = 8%", color=LAR, fontsize=8.8)
    titulo(a, "Retorno contínuo"); a.set_xlabel("%"); a.set_ylim(0, .0228)
    s = np.linspace(1, 220, 500); f = lognorm.pdf(s, .2, 0, 100 * np.exp(.08)); b.plot(s, f, color=AZUL); b.fill_between(s, f, color=AZUL, alpha=.14)
    b.axvline(108.33, color=AMB, lw=1.6); b.axvline(110.52, color=LAR, lw=1.6); b.text(104.5, .0208, "Mediana 108,33", color="#b45309", fontsize=8.8, ha="right"); b.text(114, .0208, "Média 110,52", color=LAR, fontsize=8.8)
    titulo(b, "Preço em um ano"); b.set_xlabel("$"); b.set_ylim(0, .0225)
    for ax in axs: ax.set_yticks([]); ax.grid(axis="y", visible=False)
    fig.tight_layout(); salvar(fig, PASTA, "m06_lognormal")

if __name__ == "__main__":
    for f in [v for k, v in list(globals().items()) if callable(v) and getattr(v, "__module__", "") == "__main__"]: f()
