import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent
from scipy.stats import norm

# 1. correlação
f, ax = plt.subplots(figsize=(6.4, 3.5))
w = np.linspace(0, 1, 401); E = 8*w + 14*(1-w)
for r, c, lab in [(1, CINZA, "ρ = +1"), (0.5, AZUL, "ρ = 0,5"), (0.2, TEAL, "ρ = 0,2"), (-0.5, AMB, "ρ = −0,5"), (-1, LAR, "ρ = −1")]:
    s = np.sqrt(np.maximum((12*w)**2 + (22*(1-w))**2 + 2*w*(1-w)*r*12*22, 0)); ax.plot(s, E, color=c, label=lab)
ax.scatter([12, 22], [8, 14], color=ESC, zorder=5, s=36)
ax.annotate("Ativo 1", (12, 8), xytext=(12.6, 7.75), fontsize=9, color=ESC); ax.annotate("Ativo 2", (22, 14), xytext=(22.5, 13.9), fontsize=9, color=ESC)
ax.set(xlim=(0, 26), ylim=(7, 15), xlabel="Desvio-padrão (%)", ylabel="Retorno esperado (%)"); ax.legend(loc="upper left", ncol=2)
titulo(ax, "A correlação molda o conjunto de oportunidades"); salvar(f, PASTA, "correlacao")

# 2. fronteira de quatro ativos
mu = np.array([6, 9, 12, 14.]); sd = np.array([12, 16, 21, 28.])
C = np.array([[1, .25, .15, .1], [.25, 1, .35, .3], [.15, .35, 1, .45], [.1, .3, .45, 1]]); S = np.outer(sd, sd)*C
I = np.linalg.inv(S); o = np.ones(4); a, b, c = o@I@o, o@I@mu, mu@I@mu; d = a*c - b*b
m = np.linspace(4.6, 16, 400); s = np.sqrt((a*m**2 - 2*b*m + c)/d); mg = b/a; sg = np.sqrt(1/a)
rf = 3.5; t = I@(mu-rf); t = t/t.sum(); mt, st = t@mu, np.sqrt(t@S@t)
print("GMV", mg, sg, "tangência", mt, st, "pesos", t)
f, ax = plt.subplots(figsize=(6.4, 3.7)); k = m >= mg
ax.plot(s[k], m[k], color=TEAL, lw=2.6, label="Fronteira eficiente"); ax.plot(s[~k], m[~k], color=TEAL, ls="--", label="Trecho ineficiente")
x = np.linspace(0, 24, 10); ax.plot(x, rf + (mt-rf)/st*x, color=AMB, label="CAL da carteira de tangência")
ax.scatter(sd, mu, color=CINZA, s=28, label="Ativos individuais", zorder=4)
ax.scatter([sg], [mg], color=AZUL, zorder=6, s=40); ax.annotate("GMV", (sg, mg), xytext=(sg+.7, mg-0.35), fontsize=9, color=AZUL, fontweight="semibold")
ax.scatter([st], [mt], color=LAR, zorder=6, s=40); ax.annotate("Carteira de tangência", (st, mt), xytext=(st-8.8, mt+1.0), fontsize=9, color=LAR, fontweight="semibold")
ax.scatter([0], [rf], color=ESC, zorder=6, s=30, clip_on=False); ax.annotate("Livre de risco", (0, rf), xytext=(0.7, rf-0.85), fontsize=9, color=ESC)
ax.set(xlim=(0, 30), ylim=(2, 17), xlabel="Desvio-padrão (%)", ylabel="Retorno esperado (%)"); ax.legend(loc="lower right")
titulo(ax, "Fronteira de mínima variância e fronteira eficiente"); salvar(f, PASTA, "fronteira")

# 3. utilidade e CAL
f, ax = plt.subplots(figsize=(6.4, 3.5)); x = np.linspace(0, 32, 300)
ax.plot(x, 4 + .4*x, color=AMB, label="CAL")
for A, U, c in [(4, 6, TEAL), (2, 8, AZUL)]:
    y = U + .5*A*(x/100)**2*100; ax.plot(x, y, color=c, label=f"Indiferença, A = {A}")
ax.scatter([10, 20], [8, 12], color=[TEAL, AZUL], zorder=6, s=42)
ax.annotate("Lia: y* = 50%", (10, 8), xytext=(10.6, 6.6), fontsize=9, color=TEAL, fontweight="semibold")
ax.annotate("Noé: y* = 100%", (20, 12), xytext=(20.8, 10.8), fontsize=9, color=AZUL, fontweight="semibold")
ax.set(xlim=(0, 32), ylim=(3, 19), xlabel="Desvio-padrão (%)", ylabel="Retorno esperado (%)"); ax.legend(loc="upper left")
titulo(ax, "Cada investidor escolhe um ponto da mesma reta"); salvar(f, PASTA, "utilidade_cal")

# 4. diversificação
f, ax = plt.subplots(figsize=(6.4, 3.3)); n = np.arange(1, 61); v = np.sqrt(.09/n + (n-1)/n*.027)*100; p = np.sqrt(.027)*100
ax.fill_between(n, 0, p, color=TEAL, alpha=.18, lw=0); ax.fill_between(n, p, v, color=AMB, alpha=.35, lw=0); ax.plot(n, v, color=ESC); ax.axhline(p, color=TEAL, ls="--", lw=1.4)
ax.text(30, 7.5, "Risco sistemático: permanece", ha="center", color=ESC, fontsize=10); ax.annotate("Risco específico: diversificável", (4, 18.3), xytext=(14, 24), color="#92400e", fontsize=10, arrowprops=dict(arrowstyle="-", color="#92400e", lw=.9))
ax.set(xlim=(1, 60), ylim=(0, 32), xlabel="Número de ativos na carteira (pesos iguais)", ylabel="Desvio-padrão (%)"); titulo(ax, "O que a diversificação elimina e o que ela não elimina"); salvar(f, PASTA, "diversificacao")

# 5. CML e SML
f, (a1, a2) = plt.subplots(1, 2, figsize=(7.4, 3.4)); x = np.linspace(0, 30, 10)
a1.plot(x, 4 + 7/16*x, color=TEAL); a1.scatter([16], [11], color=LAR, zorder=5); a1.annotate("Mercado", (16, 11), xytext=(12.2, 12.1), fontsize=9, color=LAR, fontweight="semibold")
a1.scatter([26], [12.4], color=AZUL, zorder=5); a1.annotate("Ação com β = 1,2", (26, 12.4), xytext=(17.5, 8.6), fontsize=9, color=AZUL, arrowprops=dict(arrowstyle="-", color=AZUL, lw=.8))
a1.set(xlim=(0, 30), ylim=(0, 18), xlabel="Risco total: desvio-padrão (%)", ylabel="Retorno esperado (%)"); titulo(a1, "CML")
x = np.linspace(0, 1.8, 10); a2.plot(x, 4 + 7*x, color=TEAL); a2.scatter([1], [11], color=LAR, zorder=5); a2.annotate("Mercado", (1, 11), xytext=(1.05, 9.7), fontsize=9, color=LAR, fontweight="semibold")
for n_, bx, r_, dx, dy, c in [("Aroeira (α > 0)", .8, 10.5, -.72, .8, VERDE), ("Baru (α < 0)", 1.3, 12.0, .03, -1.5, ROXO)]:
    a2.plot([bx, bx], [4+7*bx, r_], color=c, lw=1.2, ls=":"); a2.scatter([bx], [r_], color=c, zorder=5); a2.annotate(n_, (bx, r_), xytext=(bx+dx, r_+dy), fontsize=9, color=c)
a2.set(xlim=(0, 1.8), ylim=(0, 18), xlabel="Risco sistemático: beta", ylabel=""); a2.set_xticks([0, .5, 1, 1.5]); a2.xaxis.set_major_formatter(F(1)); titulo(a2, "SML"); f.tight_layout(w_pad=2); salvar(f, PASTA, "cml_sml")

# 6. função valor
f, ax = plt.subplots(figsize=(5.8, 3.4)); g = np.linspace(0, 100, 200); lam, al = 2.25, .88
ax.plot(g, g**al, color=TEAL); ax.plot(-g, -lam*g**al, color=LAR); ax.axhline(0, color=CINZA, lw=.9); ax.axvline(0, color=CINZA, lw=.9)
for xx, yy, c in [(50, 50**al, TEAL), (-50, -lam*50**al, LAR)]:
    ax.plot([xx, xx], [0, yy], color=c, ls=":", lw=1.3); ax.scatter([xx], [yy], color=c, zorder=5)
ax.text(54, 14, "ganho de 50", color=TEAL, fontsize=9); ax.text(-44, -86, "perda de 50", color=LAR, fontsize=9)
ax.text(-97, 40, "Ponto de referência: preço de compra", fontsize=9, color=ESC); ax.annotate("", (0, 2), xytext=(-20, 36), arrowprops=dict(arrowstyle="-|>", color=ESC, lw=.9))
ax.set(xlim=(-100, 100), ylim=(-135, 70), xlabel="Resultado em relação à referência", ylabel="Valor percebido"); titulo(ax, "A perda pesa mais que o ganho de mesmo tamanho"); salvar(f, PASTA, "aversao_perda")

# 7. VaR e CVaR
f, ax = plt.subplots(figsize=(6.4, 3.3)); mu_, sg_ = .05, 1.2; x = np.linspace(-4.4, 4.4, 500); y = norm.pdf(x, mu_, sg_); q = mu_ - 1.645*sg_; cv = mu_ - 2.063*sg_
ax.plot(x, y, color=ESC); kk = x <= q; ax.fill_between(x[kk], 0, y[kk], color=LAR, alpha=.45, lw=0)
ax.plot([q, q], [0, .215], color=LAR, lw=1.5); ax.text(q+.04, .222, "VaR de 5%: perda de 1,92%", color=LAR, fontsize=9.5, ha="right")
ax.plot([cv, cv], [0, .145], color=ROXO, lw=1.5, ls="--"); ax.text(cv+.04, .152, "CVaR: perda média de 2,43%", color=ROXO, fontsize=9.5, ha="right")
ax.annotate("5% dos dias", (-2.12, .03), xytext=(-4.2, .07), fontsize=9, color="#9a3412", arrowprops=dict(arrowstyle="-", color="#9a3412", lw=.8))
ax.set(xlim=(-6.2, 4.4), ylim=(0, .36), xlabel="Retorno diário (%)", ylabel="Densidade"); ax.yaxis.set_major_formatter(F(2)); titulo(ax, "VaR e CVaR na distribuição de retornos"); salvar(f, PASTA, "var_cvar")
