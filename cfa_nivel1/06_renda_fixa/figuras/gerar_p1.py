"""Figuras da parte 1 (módulos 1 a 7) da apostila de Renda Fixa."""
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent

# Módulo 2: bullet, amortização parcial (balão de 400) e amortização total; 1.000 a 8% em 5 anos
def cronograma(balao):
    pmt = (1000 - balao / 1.08**5) / ((1 - 1.08**-5) / 0.08); s = 1000; j, a = [], []
    for t in range(5): j.append(s * 0.08); a.append(pmt - j[-1]); s -= a[-1]
    a[-1] += balao
    return np.array(j), np.array(a)
fig, axs = plt.subplots(1, 3, figsize=(8.2, 2.9), sharey=True)
for ax, b, s in zip(axs, (1000, 400, 0), ("Bullet", "Amortização parcial", "Amortização total")):
    j, a = cronograma(b); x = np.arange(1, 6)
    ax.bar(x, a, color=TEAL, width=0.62, label="Principal"); ax.bar(x, j, bottom=a, color=AMB, width=0.62, label="Juros")
    for k in range(5): ax.text(x[k], a[k] + j[k] + 18, pt(a[k] + j[k]), ha="center", fontsize=8, color="#374151")
    titulo(ax, s); ax.set_xlabel("Ano"); ax.set_xticks(x); ax.grid(axis="x", visible=False); ax.set_ylim(0, 1210); ax.yaxis.set_major_formatter(F())
axs[0].set_ylabel("Pagamento anual (\\$)"); axs[2].legend(loc="upper left"); fig.tight_layout(); salvar(fig, PASTA, "p1_amortizacao")

# Módulo 3: mapa de prazo e risco de crédito por investidor
fig, ax = plt.subplots(figsize=(8.0, 3.7)); ax.grid(False)
ax.set_xlim(0, 10); ax.set_ylim(0, 6); ax.set_xticks([1.4, 4.4, 8.1]); ax.set_xticklabels(["Curto (até 1 ano)", "Intermediário (1 a 10 anos)", "Longo (acima de 10 anos)"]); ax.set_yticks([1, 3, 5])
ax.set_yticklabels(["Soberano e\nquase soberano", "Corporativo\ngrau de\ninvestimento", "Alto\nrendimento"]); ax.set_xlabel("Prazo de vencimento"); ax.tick_params(length=0)
for v in (2, 4): ax.axhline(v, color="#e5e7eb", lw=1, zorder=0)
for v in (2.8, 6.1): ax.axvline(v, color="#e5e7eb", lw=1, zorder=0)
caixa(ax, 0.2, 0.3, 2.4, 3.1, "Fundos de\ncurto prazo,\ntesourarias\nde empresas"); caixa(ax, 3.0, 0.3, 2.9, 1.4, "Bancos centrais, bancos,\nfundos soberanos", AZUL, "#eff6ff")
caixa(ax, 3.0, 2.3, 2.9, 1.4, "Fundos e ETFs\nde títulos", ROXO, "#f5f3ff"); caixa(ax, 6.4, 0.3, 3.4, 3.4, "Fundos de pensão\ne seguradoras de vida", AMB, "#fffbeb")
caixa(ax, 3.0, 4.3, 6.8, 1.4, "Fundos de alto rendimento, hedge funds\ne investidores em títulos em dificuldade", LAR, "#fff7ed"); salvar(fig, PASTA, "p1_mapa_investidores")

# Módulo 4: as duas pontas de um repo
fig, ax = plt.subplots(figsize=(8.0, 3.2)); ax.axis("off"); ax.set_xlim(0, 10); ax.set_ylim(0, 5)
for y0, t in ((2.9, "Data inicial"), (0.3, "Data de recompra")):
    caixa(ax, 0.2, y0, 2.5, 1.5, "Vendedor\n(tomador de caixa)"); caixa(ax, 7.3, y0, 2.5, 1.5, "Comprador\n(fornecedor de caixa)", AZUL, "#eff6ff")
    ax.text(5, y0 + 1.72, t, ha="center", fontsize=9.5, **TIT)
seta(ax, (2.8, 4.05), (7.2, 4.05), TEAL); ax.text(5, 4.12, "título com valor de 10,5 milhões", ha="center", va="bottom", fontsize=8.8)
seta(ax, (7.2, 3.3), (2.8, 3.3), AZUL); ax.text(5, 3.37, "caixa de 10,0 milhões", ha="center", va="bottom", fontsize=8.8)
seta(ax, (2.8, 1.45), (7.2, 1.45), AZUL); ax.text(5, 1.52, "caixa de 10,0 milhões mais juros da taxa repo", ha="center", va="bottom", fontsize=8.8)
seta(ax, (7.2, 0.7), (2.8, 0.7), TEAL); ax.text(5, 0.77, "mesmo título", ha="center", va="bottom", fontsize=8.8); salvar(fig, PASTA, "p1_repo")

# Módulo 5: leilão, demanda acumulada
ys = [4.10, 4.12, 4.15, 4.18, 4.20]; q = [2.0, 3.0, 2.5, 4.0, 3.5]; ini = 1.5
fig, ax = plt.subplots(figsize=(7.4, 3.2)); ax.bar(ini / 2, 4.10 - 4.06, bottom=4.06, width=ini, color=CINZA, alpha=0.55, ec="white")
ax.text(ini / 2, 4.08, "não\ncompetitivo", ha="center", va="center", rotation=90, fontsize=8, color="#1f2937"); ac = ini
for y, v in zip(ys, q):
    dentro = min(v, max(0, 10 - ac)); ax.bar(ac + dentro / 2, y - 4.06, bottom=4.06, width=dentro, color=TEAL, ec="white")
    if v > dentro: ax.bar(ac + dentro + (v - dentro) / 2, y - 4.06, bottom=4.06, width=v - dentro, color="#cbd5e1", ec="white")
    ax.text(ac + v / 2, y + 0.003, pt(y, 2) + "%", ha="center", fontsize=8.8); ac += v
ax.axvline(10, color=LAR, lw=1.8, ls="--"); ax.text(9.85, 4.213, "oferta de 10,0", ha="right", fontsize=9, color=LAR)
ax.set_ylim(4.06, 4.225); ax.set_xlim(0, 16.7); ax.yaxis.set_major_formatter(F(2)); ax.set_ylabel("Yield ofertado (%)"); ax.set_xlabel("Volume acumulado dos lances (bilhões)"); ax.grid(axis="x", visible=False); salvar(fig, PASTA, "p1_leilao")

# Módulo 6: preço e yield; convergência ao par
P = lambda c, y, n: sum(c / (1 + y)**k for k in range(1, n + 1)) + 100 / (1 + y)**n
fig, (a, b) = plt.subplots(1, 2, figsize=(8.2, 3.3)); y = np.linspace(0.01, 0.12, 111)
a.plot(y * 100, [P(5, v, 20) for v in y], color=TEAL, label="20 anos"); a.plot(y * 100, [P(5, v, 5) for v in y], color=AMB, label="5 anos")
a.plot([5], [100], "o", color=ESC, ms=5); a.annotate("cupom = yield:\npreço ao par", (5, 100), (6.0, 122), fontsize=8.5, arrowprops={"arrowstyle": "-", "color": CINZA}); a.legend(); titulo(a, "Preço e yield, cupom de 5%")
a.set_xlabel("Yield até o vencimento (%)"); a.set_ylabel("Preço (% do par)"); a.yaxis.set_major_formatter(F())
t = np.arange(0, 11); b.plot(t, [P(8, .06, 10 - k) for k in t], color=TEAL, marker="o", ms=3.5); b.plot(t, [P(4, .06, 10 - k) for k in t], color=LAR, marker="o", ms=3.5); b.axhline(100, color=CINZA, lw=1, ls="--")
b.text(3.4, 113.6, "cupom de 8%: prêmio", fontsize=8.8, color=TEAL); b.text(3.2, 86.2, "cupom de 4%: desconto", fontsize=8.8, color=LAR); b.set_xlabel("Anos decorridos"); b.set_ylim(82, 118); b.yaxis.set_major_formatter(F()); titulo(b, "Convergência ao par, yield de 6%")
fig.tight_layout(); salvar(fig, PASTA, "p1_preco_yield")

# Módulo 7: G-spread e I-spread
fig, ax = plt.subplots(figsize=(7.4, 3.4)); g = {2: 3.40, 3: 3.58, 5: 3.80, 7: 4.04, 10: 4.20}; w = {2: 3.62, 3: 3.80, 5: 4.05, 7: 4.23, 10: 4.38}
ax.plot(list(g), list(g.values()), color=TEAL, marker="o", ms=4); ax.plot(list(w), list(w.values()), color=AZUL, marker="s", ms=4); ax.plot([6], [5.32], "D", color=LAR, ms=8)
ax.annotate("", (6, 3.94), (6, 5.29), arrowprops={"arrowstyle": "<->", "color": TEAL, "lw": 1.4}); ax.text(5.88, 4.75, "G-spread\n140 pb", ha="right", va="center", fontsize=9, color=TEAL)
ax.annotate("", (6.18, 4.16), (6.18, 5.29), arrowprops={"arrowstyle": "<->", "color": AZUL, "lw": 1.4}); ax.text(6.32, 4.75, "I-spread\n118 pb", va="center", fontsize=9, color=AZUL)
ax.text(6.3, 5.36, "título corporativo de 6 anos: 5,32%", fontsize=9, color=LAR); ax.text(10.15, 4.18, "governo", fontsize=9, color=TEAL, va="center"); ax.text(10.15, 4.40, "swap", fontsize=9, color=AZUL, va="center")
ax.set_xlim(1.5, 11.2); ax.set_ylim(3.2, 5.6); ax.set_xlabel("Prazo (anos)"); ax.set_ylabel("Yield (%)"); ax.yaxis.set_major_formatter(F(1)); salvar(fig, PASTA, "p1_spreads")
