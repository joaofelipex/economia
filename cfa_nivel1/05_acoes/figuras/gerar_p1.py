"""Figuras da parte 1 da apostila de ações (módulos 1 a 6). Uso: python cfa_nivel1/05_acoes/figuras/gerar_p1.py"""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent


def prioridade():
    v = np.linspace(0, 200, 401)
    div = np.minimum(v, 60); pref = np.clip(v - 60, 0, 40); com = np.maximum(v - 100, 0)
    fig, ax = plt.subplots(figsize=(6.8, 3.1))
    ax.plot(v, div, color=AZUL); ax.plot(v, pref, color=AMB); ax.plot(v, com, color=TEAL)
    ax.text(84, 64, "Credores", color=AZUL, fontsize=9, ha="center")
    ax.text(158, 32, "Preferencialistas", color="#8a6a1c", fontsize=9, ha="center")
    ax.text(180, 94, "Ordinaristas", color=TEAL, fontsize=9, ha="center")
    ax.axvline(60, color=CINZA, ls=":", lw=1); ax.axvline(100, color=CINZA, ls=":", lw=1)
    ax.set_xlabel("Valor da empresa na liquidação (\\$ milhões)"); ax.set_ylabel("Recebimento (\\$ milhões)")
    ax.set_xlim(0, 200); ax.set_ylim(-2, 104); ax.xaxis.set_major_formatter(F()); ax.yaxis.set_major_formatter(F())
    salvar(fig, PASTA, "prioridade")


def livro():
    fig, ax = plt.subplots(figsize=(6.8, 2.9))
    linhas = [(50.40, 900, "v"), (50.25, 500, "v"), (50.20, 300, "v"), (50.10, 400, "c"), (50.05, 600, "c"), (49.90, 1000, "c")]
    ys = [6.4, 5.4, 4.4, 2.8, 1.8, 0.8]
    for (p, q, lado), y in zip(linhas, ys):
        cor = LAR if lado == "v" else TEAL
        ax.barh(y, q, height=0.72, color=cor, alpha=0.88)
        ax.text(-25, y, pt(p, 2), ha="right", va="center", fontsize=9, color="#374151")
        ax.text(q + 18, y, pt(q) + " ações", va="center", fontsize=8.5, color="#374151")
    ax.axhline(3.6, color=CINZA, ls=":", lw=1)
    ax.text(700, 3.6, "spread de 0,10; ponto médio de 50,15", fontsize=8.5, color=ESC, va="center", ha="center",
            bbox=dict(fc="white", ec="none", pad=2))
    ax.text(1185, 5.4, "Ordens de\nvenda (ask)", color=LAR, fontsize=9, va="center", ha="center")
    ax.text(1185, 1.8, "Ordens de\ncompra (bid)", color=TEAL, fontsize=9, va="center", ha="center")
    ax.set_xlim(-130, 1290); ax.set_ylim(0.2, 7); ax.axis("off")
    salvar(fig, PASTA, "livro_ofertas")


def cronologia():
    fig, ax = plt.subplots(figsize=(7.0, 2.5)); ax.axis("off"); ax.set_xlim(0, 10.4); ax.set_ylim(-1.55, 1.75)
    ax.plot([0.3, 10.1], [0, 0], color=CINZA, lw=1.6)
    ax.plot([1.1, 5.7], [0, 0], color=TEAL, lw=5, solid_capstyle="butt")
    ax.plot([5.7, 9.35], [0, 0], color=AMB, lw=5, solid_capstyle="butt")
    ev = [(1.1, "Declaração", "4 de agosto", "o conselho aprova"), (4.4, "Última data com", "20 de agosto", "compra ainda dá direito"),
          (7.0, "Data ex e registro", "21 de agosto", "compra já não dá direito"), (9.35, "Pagamento", "10 de setembro", "dinheiro na conta")]
    for x, a, b, c in ev:
        ax.plot([x], [0], "o", ms=9, color=ESC, zorder=5)
        ax.text(x, 0.75, a, ha="center", fontsize=9.3, color=ESC, fontfamily="Hanken Grotesk", fontweight="semibold")
        ax.text(x, 0.38, b, ha="center", fontsize=9, color="#374151")
        ax.text(x, -0.5, c, ha="center", fontsize=8.3, color="#4b5563")
    ax.text(3.1, -1.2, "ação negociada com o dividendo", ha="center", color=TEAL, fontsize=9)
    ax.text(7.7, -1.2, "ação negociada sem o dividendo", ha="center", color="#8a6a1c", fontsize=9)
    salvar(fig, PASTA, "cronologia_dividendo")


def campo():
    itens = [("Dividendos descontados", 44, 54), ("Fluxo de caixa ao acionista", 46, 60), ("Múltiplo de lucro", 40, 52),
             ("EV/EBITDA", 43, 55), ("Valor dos ativos", 22, 28)]
    fig, ax = plt.subplots(figsize=(6.8, 2.8))
    for i, (n, a, b) in enumerate(itens[::-1]):
        cor = CINZA if n == "Valor dos ativos" else TEAL
        ax.barh(i, b - a, left=a, height=0.5, color=cor)
        ax.text(a + 0.5, i, pt(a), ha="left", va="center", fontsize=8.5, color="white"); ax.text(b - 0.5, i, pt(b), ha="right", va="center", fontsize=8.5, color="white")
    ax.plot([42, 42], [-0.5, 4.5], color=LAR, lw=1.6, ls="--"); ax.text(42, 4.62, "preço de mercado: 42", color=LAR, ha="center", fontsize=9)
    ax.set_yticks(range(5)); ax.set_yticklabels([n for n, *_ in itens[::-1]]); ax.set_xlim(15, 66); ax.set_ylim(-0.5, 4.95)
    ax.grid(axis="y", visible=False); ax.set_xlabel("Valor por ação (\\$)"); ax.xaxis.set_major_formatter(F())
    salvar(fig, PASTA, "campo_valor")


def crescimento():
    fig, (a, b) = plt.subplots(1, 2, figsize=(7.2, 3.0), gridspec_kw={"wspace": 0.3})
    t = np.arange(1, 13)
    um = np.full(12, 4.0); dois = np.where(t <= 5, 14.0, 4.0)
    tres = np.where(t <= 3, 14.0, np.where(t <= 8, 14 - (t - 3) * 10 / 6, 4.0))
    a.step(t, um, where="mid", color=CINZA); a.step(t, dois, where="mid", color=AMB); a.plot(t, tres, color=TEAL, marker="o", ms=3.5)
    a.text(8.8, 4.7, "um estágio", color=CINZA, fontsize=8.5); a.text(5.7, 13.1, "dois estágios", color="#8a6a1c", fontsize=8.5)
    a.text(7.1, 9.2, "três estágios", color=TEAL, fontsize=8.5)
    a.set_ylim(0, 16); a.set_xticks([1, 3, 5, 7, 9, 11]); a.set_xlabel("Ano"); a.set_ylabel("Crescimento do dividendo (%)"); titulo(a, "Padrões de crescimento")
    g = np.linspace(0, 8, 200) / 100
    for r, cor, y in [(0.09, AMB, 0), (0.10, TEAL, 0), (0.11, AZUL, 0)]:
        val = 1.80 * (1 + g) / (r - g); m = val <= 100; b.plot(g[m] * 100, val[m], color=cor)
    b.text(5.05, 82, "r = 9%", color="#8a6a1c", fontsize=8.5, ha="right"); b.text(8.15, 101, "r = 10%", color=TEAL, fontsize=8.5, ha="center")
    b.text(8.1, 52, "r = 11%", color=AZUL, fontsize=8.5, ha="left")
    b.set_ylim(0, 108); b.set_xlim(0, 9.4); b.set_xlabel("Crescimento perpétuo g (%)"); b.set_ylabel("Valor (\\$)"); titulo(b, "Valor pelo modelo de Gordon")
    salvar(fig, PASTA, "crescimento_valor")


for f in (prioridade, livro, cronologia, campo, crescimento): f()
print("figuras prontas")
