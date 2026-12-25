"""Figuras da parte 2 da apostila de Renda Fixa (módulos 8 a 13)."""
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent

def pv(c, r, n, face=100.0): return sum((c + (face if t == n else 0)) / (1 + r) ** t for t in range(1, n + 1))
def mac(c, r, n): return sum(t * (c + (100 if t == n else 0)) / (1 + r) ** t for t in range(1, n + 1)) / pv(c, r, n)

def flutuante():
    fig, ax = plt.subplots(figsize=(6.4, 3.1)); dm = np.linspace(0, 2.0, 81)
    for n, cor in ((2, AZUL), (5, TEAL), (10, LAR)):
        ax.plot(dm, [pv((3.6 + 0.8) / 4, (3.6 + d) / 400, 4 * n) for d in dm], color=cor)
        ax.text(2.03, pv(1.1, 5.6 / 400, 4 * n), f"{n} anos", color=cor, va="center", fontsize=9)
    ax.axhline(100, color=CINZA, lw=1, ls="--"); ax.axvline(0.8, color=CINZA, lw=1, ls="--")
    ax.annotate("margem exigida igual à cotada:\npreço ao par", (0.8, 100), xytext=(1.02, 103.6), fontsize=9, color=ESC, arrowprops=dict(arrowstyle="->", color=CINZA))
    ax.set_xlabel("Margem descontada (% ao ano)"); ax.set_ylabel("Preço por 100"); ax.set_xlim(0, 2.0); ax.set_xticks(np.arange(0, 2.01, 0.4))
    ax.xaxis.set_major_formatter(F(1)); ax.yaxis.set_major_formatter(F(0)); salvar(fig, PASTA, "p2_frn")

def curvas():
    t = np.arange(1, 11); fig, axs = plt.subplots(1, 2, figsize=(7.4, 3.0), sharey=True)
    for ax, z, tit in ((axs[0], 2.5 + 2.6 * (1 - np.exp(-t / 5)), "Curva crescente"), (axs[1], 5.6 - 2.6 * (1 - np.exp(-t / 5)), "Curva decrescente")):
        df = (1 + z / 100) ** -t; par = 100 * (1 - df) / np.cumsum(df); f = 100 * (np.concatenate([[1], df[:-1]]) / df - 1)
        for y, cor, est, nome in ((f, LAR, "-", "a termo (1 ano)"), (z, TEAL, "-", "à vista"), (par, AZUL, "--", "ao par")): ax.plot(t, y, color=cor, ls=est, marker="o", ms=3, label=nome)
        titulo(ax, tit); ax.set_xlabel("Prazo (anos)"); ax.yaxis.set_major_formatter(F(0)); ax.set_xticks([1, 3, 5, 7, 9]); ax.set_yticks([3, 4, 5, 6])
    axs[0].set_ylabel("Taxa (% ao ano)"); h, l = axs[0].get_legend_handles_labels()
    fig.legend(h, l, loc="lower center", ncol=3, bbox_to_anchor=(0.5, -0.09)); fig.tight_layout(); salvar(fig, PASTA, "p2_curvas")

def horizonte():
    fig, ax = plt.subplots(figsize=(6.4, 3.2)); p0 = pv(5, 0.06, 7); D = mac(5, 0.06, 7); h = np.linspace(1, 7, 200)
    # valor acumulado em h, com juros y em toda a vida: valor presente a y levado a h
    for y, cor, nome in ((0.05, AZUL, "juros caem para 5%"), (0.07, LAR, "juros sobem para 7%")):
        ax.plot(h, [100 * ((pv(5, y, 7) * (1 + y) ** x / p0) ** (1 / x) - 1) for x in h], color=cor, label=nome)
    ax.axhline(6, color=CINZA, ls="--", lw=1); ax.axvline(D, color=TEAL, lw=1.3, ls=":")
    ax.text(D - 0.08, 9.3, f"duração de Macaulay\n{pt(D, 2)} anos", ha="right", color=TEAL, fontsize=9, va="center")
    ax.text(1.02, 5.85, "rendimento contratado: 6%", color=CINZA, fontsize=8.5, va="top")
    ax.set_xlabel("Horizonte de investimento (anos)"); ax.set_ylabel("Retorno anualizado (%)"); ax.legend(loc="lower right", bbox_to_anchor=(0.80, 0.02))
    ax.yaxis.set_major_formatter(F(0)); ax.set_xlim(1, 7); salvar(fig, PASTA, "p2_horizonte")

def duracao_prazo():
    fig, ax = plt.subplots(figsize=(6.4, 3.4)); n = np.arange(1, 71); lim = 1.09 / 0.09
    ax.plot([0, 20], [0, 20], color=ROXO); ax.text(17.2, 19.2, "sem cupom", color=ROXO, ha="right", fontsize=9)
    for c, cor, nome in ((2, LAR, "cupom de 2% (desconto)"), (9, TEAL, "cupom de 9% (ao par)"), (14, AZUL, "cupom de 14% (ágio)")): ax.plot(n, [mac(c, 0.09, k) for k in n], color=cor, label=nome)
    ax.axhline(lim, color=CINZA, ls="--", lw=1); ax.annotate(f"perpetuidade: {pt(lim, 2)}", (52, lim), xytext=(52, 8.2), ha="center", color="#4b5563", fontsize=9, arrowprops=dict(arrowstyle="->", color=CINZA))
    ax.set_xlabel("Prazo até o vencimento (anos)"); ax.set_ylabel("Duração de Macaulay (anos)"); ax.set_ylim(0, 20); ax.set_xlim(0, 70); ax.set_yticks([0, 5, 10, 15, 20]); ax.legend(loc="lower right"); salvar(fig, PASTA, "p2_duracao_prazo")

def convexidade():
    fig, ax = plt.subplots(figsize=(6.4, 3.3)); y = np.linspace(0.02, 0.09, 141); p0 = pv(4, 0.05, 30); D = mac(4, 0.05, 30) / 1.05
    real = np.array([pv(4, x, 30) for x in y]); reta = p0 * (1 - D * (y - 0.05))
    ax.plot(100 * y, real, color=TEAL, label="preço verdadeiro"); ax.plot(100 * y, reta, color=LAR, ls="--", label="estimativa pela duração"); ax.fill_between(100 * y, reta, real, color=AMB, alpha=0.22, lw=0)
    ax.plot([5], [p0], "o", color=ESC); ax.annotate("rendimento atual", (5, p0), xytext=(5.3, 103), fontsize=9, color=ESC, arrowprops=dict(arrowstyle="->", color=CINZA))
    ax.text(7.9, 23, "efeito convexidade", color="#8a6a1c", fontsize=9, ha="center"); ax.annotate("", (7.9, 45), xytext=(7.9, 28), arrowprops=dict(arrowstyle="->", color="#8a6a1c"))
    ax.set_xlabel("Rendimento até o vencimento (%)"); ax.set_ylabel("Preço por 100"); ax.set_ylim(15, 150); ax.set_xlim(2, 9); ax.legend(loc="upper right"); ax.xaxis.set_major_formatter(F(0)); salvar(fig, PASTA, "p2_convexidade")

def arvore(y, cupom=5.0, n=10, m=12, sig=0.18, call=False, put=False, inicio=3, exercicio=100.0):
    """Preço em árvore binomial lognormal de taxas, calibrada a uma curva plana y (anual), com m passos por ano."""
    N = n * m; dt = 1 / m; rs = []; AD = np.array([1.0])
    for i in range(N):
        alvo = (1 + y) ** (-(i + 1) * dt); fat = np.exp(2 * sig * np.sqrt(dt) * np.arange(i + 1)); a, b = 1e-9, 1.0
        for _ in range(60):
            c = (a + b) / 2
            if (AD / (1 + c * fat) ** dt).sum() > alvo: a = c
            else: b = c
        d = (1 + c * fat) ** -dt; rs.append(d); v = 0.5 * AD * d; AD = np.append(v, 0) + np.append(0, v)
    V = np.full(N + 1, 100.0 + cupom)
    for i in range(N - 1, -1, -1):
        V = 0.5 * (V[:-1] + V[1:]) * rs[i]
        if i and i % m == 0:
            if i >= inicio * m:
                if call: V = np.minimum(V, exercicio)
                if put: V = np.maximum(V, exercicio)
            V = V + cupom
    return V[0]

def opcoes():
    y = np.linspace(0.015, 0.095, 41); com = [arvore(x) for x in y]; ca = [arvore(x, call=True) for x in y]; pu = [arvore(x, put=True) for x in y]
    fig, axs = plt.subplots(1, 2, figsize=(7.4, 3.2), sharey=True)
    for ax, s, cor, nome, tit in ((axs[0], ca, LAR, "resgatável", "Título com opção de resgate (call)"), (axs[1], pu, AZUL, "com opção de venda", "Título com opção de venda (put)")):
        ax.plot(100 * y, com, color=TEAL, label="sem opção"); ax.plot(100 * y, s, color=cor, ls="--", label=nome); ax.axhline(100, color=CINZA, lw=0.9, ls=":")
        titulo(ax, tit); ax.set_xlabel("Taxa da curva de referência (%)"); ax.legend(loc="upper right"); ax.xaxis.set_major_formatter(F(0))
    axs[0].set_ylabel("Preço por 100"); fig.tight_layout(); salvar(fig, PASTA, "p2_opcoes")

def taxas_chave():
    fig, ax = plt.subplots(figsize=(6.4, 2.9)); x = np.arange(4); a = [0.10, 0.60, 4.30, 0.00]; b = [0.90, 0.60, 0.50, 3.00]
    for dx, v, cor, nome in ((-0.19, a, TEAL, "Concentrada"), (0.19, b, LAR, "Em halteres")):
        ax.bar(x + dx, v, 0.34, color=cor, label=nome)
        for i, k in enumerate(v): ax.text(i + dx, k + 0.08, pt(k, 2), ha="center", fontsize=8.5, color="#374151")
    ax.set_xticks(x, ["2 anos", "5 anos", "10 anos", "30 anos"]); ax.set_xlabel("Vencimento-chave da curva de referência"); ax.set_ylabel("Duração por taxa-chave"); ax.grid(axis="x", visible=False); ax.set_ylim(0, 4.9)
    ax.yaxis.set_major_formatter(F(0)); ax.legend(loc="upper left"); salvar(fig, PASTA, "p2_taxas_chave")

if __name__ == "__main__":
    for f in (flutuante, curvas, horizonte, duracao_prazo, convexidade, opcoes, taxas_chave): f()
