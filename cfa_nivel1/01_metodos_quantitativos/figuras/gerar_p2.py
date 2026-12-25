"""Figuras dos módulos 7 a 11. Uso: python cfa_nivel1/01_metodos_quantitativos/figuras/gerar_p2.py"""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
from scipy import stats as st
PASTA = Path(__file__).resolve().parent

# 7: teorema central do limite (população exponencial; média de n tem distribuição gama)
fig, (a, b) = plt.subplots(1, 2, figsize=(7.2, 2.7))
x = np.linspace(0, 5, 500); a.plot(x, np.exp(-x), color=ESC); a.fill_between(x, np.exp(-x), color=TEAL, alpha=.15)
a.axvline(1, color=AMB, ls="--", lw=1.3); a.text(1.08, .9, "média = 1", color="#8a6a1c", fontsize=8.5)
titulo(a, "População"); a.set_xlabel("valor"); a.set_ylabel("densidade"); a.set_ylim(0, 1.05)
x = np.linspace(0, 2.6, 500)
b.plot(x, st.gamma.pdf(x, 5, scale=1/5), color=AMB, label="médias de amostras com n = 5")
b.plot(x, st.gamma.pdf(x, 30, scale=1/30), color=TEAL, label="médias de amostras com n = 30")
b.plot(x, st.norm.pdf(x, 1, 1/30**.5), color=CINZA, lw=1.2, ls=":", label="normal de mesma média e variância")
titulo(b, "Médias amostrais"); b.set_xlabel("média da amostra"); b.set_ylim(0, 3.2); b.legend(loc="upper right", fontsize=7.6)
for e in (a, b): e.xaxis.set_major_formatter(F(1)); e.yaxis.set_major_formatter(F(1))
fig.tight_layout(); salvar(fig, PASTA, "07_tlc")

# 7: erros e poder
fig, a = plt.subplots(figsize=(6.6, 2.9)); se = .25; c = 1.645*se
x = np.linspace(-.9, 1.5, 700); h0 = st.norm.pdf(x, 0, se); h1 = st.norm.pdf(x, .6, se)
a.plot(x, h0, color=CINZA); a.plot(x, h1, color=TEAL)
a.fill_between(x, h0, where=x >= c, color=LAR, alpha=.75, lw=0, zorder=3)
a.fill_between(x, h1, where=x <= c, color=AZUL, alpha=.25, lw=0); a.fill_between(x, h1, where=x >= c, color=TEAL, alpha=.16, lw=0)
a.axvline(c, color=ESC, ls="--", lw=1.3); a.text(c + .015, 1.86, "valor crítico 0,41%", fontsize=8.5, color=ESC, ha="left")
a.text(-.36, 1.45, "Se a nula vale", ha="right", fontsize=8.8, color="#4b5563"); a.text(.93, 1.2, "Se a média é 0,60%", fontsize=8.8, color=TEAL)
a.text(.67, .55, "poder\n77,5%", ha="center", fontsize=8.8, color=ESC)
a.annotate("erro tipo I: 5%", (.47, .12), (1.02, .45), fontsize=8.5, color=LAR, arrowprops=dict(arrowstyle="-", color=LAR, lw=1))
a.annotate("erro tipo II: 22,5%", (.27, .3), (-.88, .62), fontsize=8.5, color=AZUL, arrowprops=dict(arrowstyle="-", color=AZUL, lw=1))
a.set_ylim(0, 2.0); a.set_yticks([]); a.grid(False); a.spines["left"].set_visible(False); a.set_xlabel("média amostral do retorno excedente mensal (%)"); a.xaxis.set_major_formatter(F(1))
salvar(fig, PASTA, "07_poder")

# 8: fronteira de dois ativos e correlação; CAL
ea, eb, sa, sb, rf = 12, 6, 20, 8, 3
def cart(w, r): return w*ea+(1-w)*eb, np.sqrt((w*sa)**2+((1-w)*sb)**2+2*w*(1-w)*r*sa*sb)
fig, a = plt.subplots(figsize=(6.2, 3.1)); w = np.linspace(0, 1, 401)
for r, cor, lab in ((1, CINZA, "ρ = 1"), (.5, AZUL, "ρ = 0,5"), (.1, TEAL, "ρ = 0,1"), (-.5, ROXO, "ρ = −0,5"), (-1, LAR, "ρ = −1")):
    e, s = cart(w, r); a.plot(s, e, color=cor, label=lab, lw=1.8)
a.plot([sa, sb], [ea, eb], "o", color=ESC, ms=6, zorder=5); a.text(20.4, 12, "Ações", va="center", fontsize=9, color=ESC); a.text(8.3, 5.65, "Títulos", va="center", fontsize=9, color=ESC)
a.set_xlim(0, 23); a.set_ylim(5, 12.8); a.set_xlabel("desvio-padrão (%)"); a.set_ylabel("retorno esperado (%)"); a.legend(loc="lower right", fontsize=8.2)
salvar(fig, PASTA, "08_correlacao")
fig, a = plt.subplots(figsize=(6.6, 3.5)); w = np.linspace(-.12, 1.0, 600); e, s = cart(w, .1); g = w >= 1/9
a.plot(s[g], e[g], color=TEAL, lw=2.4, label="fronteira eficiente"); a.plot(s[~g], e[~g], color=TEAL, lw=1.6, ls=":", label="parte dominada")
x = np.linspace(0, 20, 50); a.plot(x, rf+x*5/np.sqrt(80), color=AMB, lw=2, label="linha de alocação (inclinação 0,56)")
for px, py, t, dx, dy in ((7.6594, 6.6667, "mínima variância", .5, 0), (np.sqrt(80), 8, "tangência", .5, -.25), (20, 12, "Ações", .4, 0), (8, 6, "Títulos", .45, -.1)):
    a.plot(px, py, "o", color=ESC, ms=6, zorder=5); a.text(px+dx, py+dy, t, fontsize=8.8, color=ESC, ha="right" if dx < 0 else "left", va="center")
a.plot(0, 3, "o", color=AMB, ms=6, zorder=5, clip_on=False); a.text(.4, 2.55, "ativo livre de risco, 3%", fontsize=8.8, color="#8a6a1c", va="center")
pa = 1.5625; a.plot(pa*np.sqrt(80), 3+5*pa, "s", color=LAR, ms=6, zorder=6); a.text(pa*np.sqrt(80)-.4, 11.25, "ótima para A = 4\n(toma emprestado)", fontsize=8.3, color=LAR, ha="right", va="center")
a.plot(.78125*np.sqrt(80), 3+5*.78125, "s", color=AZUL, ms=6, zorder=6); a.text(.78125*np.sqrt(80)-.45, 7.75, "ótima para A = 8\n(empresta)", fontsize=8.3, color=AZUL, ha="right", va="center")
a.set_xlim(0, 23); a.set_ylim(2, 14.6); a.set_xlabel("desvio-padrão (%)"); a.set_ylabel("retorno esperado (%)"); a.legend(loc="lower right", fontsize=8.2)
salvar(fig, PASTA, "08_fronteira")

# 9: Monte Carlo
rng = np.random.default_rng(2027); M, n = 10000, 252; z = rng.standard_normal((M, n)); S = 100*np.exp(np.cumsum(.08/n+.2*np.sqrt(1/n)*z, axis=1)); S = np.hstack([np.full((M, 1), 100.), S])
print("MC: média, mediana, P(S<80), p5, p95:", S[:, -1].mean(), np.median(S[:, -1]), (S[:, -1] < 80).mean(), *np.percentile(S[:, -1], [5, 95]))
fig, (a, b) = plt.subplots(1, 2, figsize=(7.2, 2.9), gridspec_kw={"width_ratios": [1.7, 1]}, sharey=True); t = np.arange(n+1)
for i in range(40): a.plot(t, S[i], color=TEAL, lw=.6, alpha=.35)
for q, cor, lab in ((95, AMB, "percentil 95"), (50, ESC, "mediana"), (5, LAR, "percentil 5")): a.plot(t, np.percentile(S, q, axis=0), color=cor, lw=1.9, label=lab)
a.set_xlabel("dias úteis"); a.set_ylabel("preço"); a.set_ylim(50, 200); titulo(a, "40 de 10.000 trajetórias"); a.legend(loc="upper left", fontsize=8)
b.hist(S[:, -1], bins=50, range=(50, 200), orientation="horizontal", color=TEAL, alpha=.75); titulo(b, "Preço ao fim de um ano"); b.set_xlabel("número de simulações"); b.xaxis.set_major_formatter(F()); b.set_xticks([0, 300, 600])
fig.tight_layout(); salvar(fig, PASTA, "09_monte_carlo")

# 10: reta e decomposição
X = np.array([2, 4, 6, 8, 8, 10, 12, 14]); Y = np.array([6, 9, 12, 9, 9, 8, 13, 14])
fig, a = plt.subplots(figsize=(6.2, 3.0)); xx = np.array([1, 15]); a.plot(xx, 6+.5*xx, color=TEAL)
for u, v in zip(X, Y): a.plot([u, u], [v, 6+.5*u], color=LAR, lw=1.3, zorder=2)
a.plot(X, Y, "o", color=ESC, ms=6, zorder=4); a.axhline(10, color=CINZA, lw=1, ls=":"); a.text(15.1, 10, "média de Y", fontsize=8.5, color=CINZA, va="center")
a.text(6.3, 10.6, "resíduo\n+3", color=LAR, fontsize=8.5, va="center"); a.text(15.1, 13.5, "reta estimada:\n6 + 0,5X", color=TEAL, fontsize=9, va="center")
a.set_xlim(0, 15); a.set_ylim(4, 15.5); a.set_xlabel("X: crescimento da receita (%)"); a.set_ylabel("Y: retorno da ação (%)"); salvar(fig, PASTA, "10_reta")
# 10: resíduos
rng = np.random.default_rng(11); m = 45; u = np.linspace(1, 10, m); e = rng.standard_normal(m)
ar = np.zeros(m)
for i in range(1, m): ar[i] = .85*ar[i-1]+.55*e[i]
fig, axs = plt.subplots(1, 4, figsize=(7.4, 2.1), sharey=True)
for k, (a, r, t) in enumerate(zip(axs, (e, .32*u*e*.75, .13*(u-5.5)**2-1.0+.45*e, ar*1.6), ("Sem problema", "Heteroscedasticidade", "Relação não linear", "Autocorrelação"))):
    a.axhline(0, color=CINZA, lw=1); a.plot(u, r, "o" if k < 3 else "o-", color=TEAL if k == 0 else LAR, ms=3, lw=.8); a.set_title(t, loc="left", fontsize=8.6, fontfamily="Hanken Grotesk", fontweight="semibold", color=ESC); a.set_xticks([]); a.set_yticks([]); a.set_xlabel("X" if k < 3 else "tempo", fontsize=8.5); a.set_ylim(-5, 5); a.grid(False)
axs[0].set_ylabel("resíduo"); fig.tight_layout(); salvar(fig, PASTA, "10_residuos")

# 11: sobreajuste (curvas esquemáticas)
fig, a = plt.subplots(figsize=(6.0, 2.8)); c = np.linspace(.3, 10, 300)
tr = .25+2.6*np.exp(-.42*c); va = tr+.12+.016*c**2; k = c[va.argmin()]
a.plot(c, tr, color=TEAL, label="erro no treino"); a.plot(c, va, color=LAR, label="erro na validação"); a.axvline(k, color=ESC, ls="--", lw=1.2)
a.text(1.0, .22, "subajuste", ha="left", fontsize=9, color=CINZA); a.text(8.0, .8, "sobreajuste", ha="center", fontsize=9, color=CINZA); a.text(k+.12, 2.75, "complexidade\nadequada", fontsize=8.8, color=ESC, va="center")
a.set_xticks([]); a.set_yticks([]); a.grid(False); a.set_xlabel("complexidade do modelo"); a.set_ylabel("erro"); a.set_ylim(0, 3.1); a.legend(loc="upper right"); salvar(fig, PASTA, "11_sobreajuste")
