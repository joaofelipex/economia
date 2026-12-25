"""Figuras da apostila 07 (derivativos). Uso: python cfa_nivel1/07_derivativos/figuras/gerar_p1.py"""
import sys; from pathlib import Path
from math import log
from statistics import NormalDist
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent
N = np.vectorize(NormalDist().cdf)
def limpa(ax, xl, yl): ax.set_xlim(*xl); ax.set_ylim(*yl); ax.axis("off")

# 1. compensação bilateral e central
fig, (a, b) = plt.subplots(1, 2, figsize=(7.6, 3.3))
for ax in (a, b): limpa(ax, (0, 10), (0, 8.6))
titulo(a, "Bilateral"); titulo(b, "Com contraparte central")
for ax in (a, b):
    caixa(ax, 3.7, 6.7, 2.6, 1.2, "Banco A"); caixa(ax, 0.3, 0.6, 2.6, 1.2, "Banco B"); caixa(ax, 7.1, 0.6, 2.6, 1.2, "Banco C")
seta(a, (4.2, 6.5), (1.7, 2.1), LAR); a.text(2.2, 4.4, "40", ha="center", fontsize=11, color=LAR, fontweight="semibold")
seta(a, (3.15, 1.2), (6.85, 1.2), LAR); a.text(5, 1.5, "35", ha="center", fontsize=11, color=LAR, fontweight="semibold")
seta(a, (8.3, 2.1), (5.8, 6.5), LAR); a.text(7.8, 4.4, "30", ha="center", fontsize=11, color=LAR, fontweight="semibold")
caixa(b, 3.9, 3.0, 2.2, 1.2, "CCP", AMB, "#fffbeb", 10)
seta(b, (5, 6.5), (5, 4.45), LAR); b.text(5.35, 5.3, "10", fontsize=11, color=LAR, fontweight="semibold")
seta(b, (4.1, 2.8), (2.4, 2.05), LAR); b.text(2.8, 2.75, "5", fontsize=11, color=LAR, fontweight="semibold")
seta(b, (5.9, 2.8), (7.6, 2.05), LAR); b.text(7.0, 2.75, "5", fontsize=11, color=LAR, fontweight="semibold")
salvar(fig, PASTA, "compensacao")

# 2. payoffs
S = np.linspace(35, 65, 400); X, c, p = 50, 3.2, 2.4
call, put = np.maximum(S - X, 0), np.maximum(X - S, 0)
fig, axs = plt.subplots(2, 2, figsize=(7.6, 5.3), sharex=True, sharey=True)
for ax, (t, pay, luc, be) in zip(axs.flat, [("Call comprada", call, call - c, X + c), ("Call vendida", -call, c - call, X + c), ("Put comprada", put, put - p, X - p), ("Put vendida", -put, p - put, X - p)]):
    ax.axhline(0, color=CINZA, lw=0.9); ax.plot(S, pay, "--", color=AMB, lw=1.7, label="Payoff"); ax.plot(S, luc, color=TEAL, lw=2.2, label="Lucro")
    ax.plot([be], [0], "o", color=ESC, ms=5); up = "vendida" in t
    ax.annotate("Equilíbrio " + pt(be, 2), (be, 0), xytext=((be + (2.0 if "Call" in t else -2.0)), -8.5 if not up else 8.0), ha="left" if "Call" in t else "right", fontsize=8.5, color=ESC, arrowprops=dict(arrowstyle="-", color=CINZA, lw=0.8))
    titulo(ax, t); ax.set_ylim(-16, 16); ax.xaxis.set_major_formatter(F()); ax.yaxis.set_major_formatter(F())
axs[0, 0].legend(loc="upper left"); [ax.set_xlabel("Preço do ativo no vencimento") for ax in axs[1]]; [ax.set_ylabel("Resultado por unidade") for ax in axs[:, 0]]
fig.tight_layout(); salvar(fig, PASTA, "payoffs")

# 3. hedge cambial
s = np.linspace(0.98, 1.28, 300)
fig, ax = plt.subplots(figsize=(6.6, 3.3))
ax.plot(s, 2 * s, color=CINZA, lw=1.7, ls="--"); ax.plot(s, 0 * s + 2.248, color=AMB); ax.plot(s, 2 * np.maximum(s, 1.12) - 0.036, color=TEAL)
ax.text(1.052, 2.055, "Sem proteção", color=CINZA, fontsize=9); ax.text(0.985, 2.262, "Venda a termo", color="#b45309", fontsize=9); ax.text(1.197, 2.29, "Put comprada\n(líquida do prêmio)", color=TEAL, fontsize=9, va="center")
ax.set_xlabel("Câmbio à vista em seis meses (\\$/€)"); ax.set_ylabel("Receita (\\$ milhões)"); ax.xaxis.set_major_formatter(F(2)); ax.yaxis.set_major_formatter(F(2))
salvar(fig, PASTA, "hedge_cambial")

# 4. cash and carry
fig, ax = plt.subplots(figsize=(7.4, 2.9)); limpa(ax, (0, 12), (0, 6))
ax.plot([1.8, 10.2], [3, 3], color=CINZA, lw=1.6)
for x, t in ((1.8, "Hoje"), (10.2, "Vencimento")): ax.plot([x], [3], "o", color=ESC, ms=7); ax.text(x, 3.28, t, ha="center", fontsize=9.5, color=ESC, fontweight="semibold")
caixa(ax, 0.1, 4.2, 4.6, 1.4, "Toma 240 emprestados\nCompra o ativo por 240", TEAL); caixa(ax, 7.3, 4.2, 4.6, 1.4, "Entrega o ativo\nPaga a dívida de 248,94", TEAL)
caixa(ax, 0.1, 0.7, 4.6, 1.4, "Vende a termo a 252\nFluxo líquido: zero", AMB, "#fffbeb"); caixa(ax, 7.3, 0.7, 4.6, 1.4, "Recebe 252\nLucro certo: 3,06", AMB, "#fffbeb")
salvar(fig, PASTA, "cash_and_carry")

# 5. valor do termo ao longo da vida
t = np.linspace(0, 1, 200); xp = [0, .12, .25, .38, .5, .62, .8, 1]; yp = [60, 58.8, 58, 61.8, 66, 67.3, 64, 61]
from scipy.interpolate import PchipInterpolator
sp = PchipInterpolator(xp, yp)(t)
fig, (a, b) = plt.subplots(2, 1, figsize=(6.8, 4.6), sharex=True, gridspec_kw={"height_ratios": [1.25, 1]})
vp = 63 * 1.05 ** -(1 - t); a.plot(t, sp, color=TEAL); a.plot(t, vp, color=AMB); a.plot([1], [63], "o", color=AMB, ms=5)
a.text(0.60, 68.3, "Preço à vista $S_t$", color=TEAL, fontsize=9, ha="center"); a.text(0.12, 61.3, "VP do preço a termo", color="#b45309", fontsize=9, ha="center"); a.set_ylim(56, 70); a.yaxis.set_major_formatter(F())
a.fill_between(t, sp, vp, where=sp > vp, color=TEAL, alpha=.12, lw=0); a.fill_between(t, sp, vp, where=sp < vp, color=LAR, alpha=.12, lw=0)
v = sp - vp; b.axhline(0, color=CINZA, lw=.9); b.plot(t, v, color=ESC)
for x0, tx, dy, ha in ((0, "0", .8, "left"), (.25, "−2,74", -1.6, "center"), (.5, "4,52", .9, "right"), (1, "−2,00", -1.7, "center")):
    y0 = float(np.interp(x0, t, v)); b.plot([x0], [y0], "o", color=ESC, ms=5); b.text(x0, y0 + dy, tx, ha=ha, fontsize=9, color=ESC)
b.set_ylim(-5.5, 7.5); b.set_yticks([-4, -2, 0, 2, 4, 6]); b.set_ylabel("Valor do comprado"); a.set_ylabel("Preço"); b.set_xlabel("Tempo (anos)"); b.xaxis.set_major_formatter(F(2)); b.yaxis.set_major_formatter(F())
fig.tight_layout(); salvar(fig, PASTA, "valor_termo")

# 6. convexidade: FRA versus futuro
d = np.linspace(-3, 3, 200) / 100; r0 = .047; lin = -d * .25 * 1e6 / (1 + r0 * .25); fra = -d * .25 * 1e6 / (1 + (r0 + d) * .25)
fig, (a, b) = plt.subplots(1, 2, figsize=(7.6, 3.1))
a.axhline(0, color=CINZA, lw=.9); a.plot(d * 1e4, lin, color=AMB, lw=3.2, label="Futuro (linear)"); a.plot(d * 1e4, fra, color=TEAL, lw=1.5, label="FRA"); a.legend(loc="lower left"); titulo(a, "Os dois quase coincidem")
b.plot(d * 1e4, fra - lin, color=TEAL); b.fill_between(d * 1e4, 0, fra - lin, color=TEAL, alpha=.12, lw=0); titulo(b, "FRA menos futuro"); b.set_ylim(0, 70)
for ax in (a, b): ax.set_xlabel("Variação da taxa (pontos-base)"); ax.xaxis.set_major_formatter(F()); ax.yaxis.set_major_formatter(F())
a.set_ylabel("Resultado (\\$)"); fig.tight_layout(); salvar(fig, PASTA, "convexidade")

# 7. swap: taxa par e taxas a termo
fw = np.array([3.0, 4.2035, 4.8047]); s = 3.9764
fig, ax = plt.subplots(figsize=(6.6, 3.1)); x = np.arange(1, 4)
ax.bar(x, fw, width=.62, color=[LAR, TEAL, TEAL], alpha=.85); ax.axhline(s, color=ESC, lw=1.8, ls="--")
for xi, f, tx in zip(x, fw, ("paga 0,98 p.p.", "recebe 0,23 p.p.", "recebe 0,83 p.p.")): ax.text(xi, f + .1, pt(f, 2) + "%", ha="center", fontsize=9, color=ESC, fontweight="semibold"); ax.text(xi, .25, tx, ha="center", fontsize=8.6, color="white", fontweight="semibold")
ax.text(.33, s + .1, "Taxa fixa do swap: 3,98%", fontsize=9, color=ESC, ha="left"); ax.set_xticks(x); ax.set_xticklabels(["Ano 1", "Ano 2", "Ano 3"]); ax.set_ylim(0, 5.6); ax.set_xlim(.3, 3.5); ax.set_ylabel("Taxa (%)"); ax.yaxis.set_major_formatter(F()); ax.grid(axis="x", visible=False)
salvar(fig, PASTA, "swap_termos")

# 8. valor da opção e valor de exercício
def bs(S, X, r, T, v):
    a = (np.log(S / X) + (r + v * v / 2) * T) / v / T ** .5; c = S * N(a) - X * np.exp(-r * T) * N(a - v * T ** .5); return c, c - S + X * np.exp(-r * T)
S = np.linspace(20, 80, 300); vpx = 50 / 1.05
fig, axs = plt.subplots(1, 2, figsize=(7.6, 3.3), sharey=True)
for ax, k, t, ex in ((axs[0], 0, "Call europeia", np.maximum(S - vpx, 0)), (axs[1], 1, "Put europeia", np.maximum(vpx - S, 0))):
    v = bs(S, 50, np.log(1.05), 1, .28)[k]; ax.plot(S, ex, color=AMB, lw=1.8, label="Valor de exercício"); ax.plot(S, v, color=TEAL, label="Valor da opção"); ax.fill_between(S, ex, v, color=TEAL, alpha=.13, lw=0, label="Valor no tempo")
    ax.axvline(vpx, color=CINZA, lw=.9, ls=":"); ax.text(vpx + (-1 if k == 0 else 1), 27, "VP(X)", ha="right" if k == 0 else "left", fontsize=8.8, color="#4b5563"); titulo(ax, t); ax.set_xlabel("Preço do ativo"); ax.xaxis.set_major_formatter(F()); ax.yaxis.set_major_formatter(F()); ax.set_ylim(0, 32)
axs[0].legend(loc="upper left", bbox_to_anchor=(0, .86)); axs[0].set_ylabel("Valor"); fig.tight_layout(); salvar(fig, PASTA, "valor_opcao")

# 9. paridade: duas carteiras iguais; 10. firma como opção
S = np.linspace(40, 120, 300)
fig, axs = plt.subplots(1, 2, figsize=(7.6, 3.2), sharey=True)
axs[0].stackplot(S, S, np.maximum(80 - S, 0), colors=["#99c9c4", "#fcd9a0"]); axs[1].stackplot(S, 0 * S + 80, np.maximum(S - 80, 0), colors=["#c7ccd4", "#a9c0f5"])
for ax, t in zip(axs, ("Put protetora", "Call fiduciária")): ax.plot(S, np.maximum(S, 80), color=ESC); titulo(ax, t); ax.set_xlabel("Preço do ativo no vencimento"); ax.set_ylim(0, 125); ax.set_xlim(40, 120); ax.xaxis.set_major_formatter(F()); ax.yaxis.set_major_formatter(F())
axs[0].text(90, 32, "Ativo", ha="center", fontsize=9.5, color=ESC); axs[0].text(50, 64, "Put", ha="center", fontsize=9.5, color="#92400e"); axs[1].text(80, 36, "Título que paga X", ha="center", fontsize=9.5, color=ESC); axs[1].text(109, 90, "Call", ha="center", fontsize=9.5, color="#1e3a8a"); axs[0].set_ylabel("Valor no vencimento")
fig.tight_layout(); salvar(fig, PASTA, "paridade")
A = np.linspace(0, 800, 400); D = 420
fig, ax = plt.subplots(figsize=(6.4, 3.2)); ax.plot(A, np.maximum(A - D, 0), color=TEAL); ax.plot(A, np.minimum(A, D), color=AMB); ax.axvline(D, color=CINZA, lw=.9, ls=":")
ax.text(700, 130, "Acionistas:\ncall sobre os ativos", color=TEAL, fontsize=9, ha="center", va="top"); ax.text(690, 440, "Credores: dívida\nsem risco menos put", color="#b45309", fontsize=9, ha="center"); ax.text(D - 8, 20, "Dívida = 420", ha="right", fontsize=8.8, color="#4b5563")
ax.set_xlabel("Valor dos ativos no vencimento da dívida"); ax.set_ylabel("Valor recebido"); ax.xaxis.set_major_formatter(F()); ax.yaxis.set_major_formatter(F()); ax.set_ylim(-10, 530); salvar(fig, PASTA, "firma_opcao")

# 11. árvore binomial
fig, ax = plt.subplots(figsize=(7.2, 3.2)); limpa(ax, (0, 12), (0, 7))
caixa(ax, .2, 2.7, 3.4, 1.6, "Ativo: 80\nCall: 7,62", TEAL, tam=10); caixa(ax, 7.6, 5.0, 4.1, 1.6, "Ativo: 96\nCall: máx(0, 96 − 82) = 14", TEAL, tam=9.5); caixa(ax, 7.6, .4, 4.1, 1.6, "Ativo: 68\nCall: máx(0, 68 − 82) = 0", LAR, "#fff7ed", 9.5)
seta(ax, (3.8, 3.8), (7.4, 5.8), TEAL); seta(ax, (3.8, 3.2), (7.4, 1.2), LAR); ax.text(5.3, 5.3, "alta: × 1,20", ha="center", fontsize=9.5, color=TEAL, rotation=0); ax.text(5.3, 1.45, "baixa: × 0,85", ha="center", fontsize=9.5, color=LAR)
ax.text(1.9, 1.9, "Hoje", ha="center", fontsize=9, color=CINZA); ax.text(9.65, 3.4, "Em um ano", ha="center", fontsize=9, color=CINZA)
salvar(fig, PASTA, "arvore")
