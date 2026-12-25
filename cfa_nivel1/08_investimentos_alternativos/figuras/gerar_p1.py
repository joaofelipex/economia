import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent

# 1. Performance do gestor
r = np.linspace(0, 16, 1601); p, h = 0.2, 6
hard = np.maximum(0, p * (r - h))
soft = np.where(r < h, 0, np.minimum(r - h, p * r))
meio = np.where(r < h, 0, np.minimum(0.5 * (r - h), p * r))
fig, ax = plt.subplots(figsize=(6.6, 3.1))
ax.plot(r, p * r, color=CINZA, lw=1.1, ls=":"); ax.text(3.0, 0.78, "20% do lucro total", color=CINZA, fontsize=8, rotation=20, ha="center")
ax.plot(r, soft, color=TEAL); ax.plot(r, meio, color=AMB, ls="--"); ax.plot(r, hard, color=AZUL)
ax.text(5.85, 1.75, "flexível,\ncatch-up de 100%", color=TEAL, fontsize=8.5, ha="right"); ax.plot([5.9, 7.35], [1.72, 1.5], color=TEAL, lw=0.8)
ax.annotate("flexível, catch-up de 50%", (9.4, 1.7), (10.0, 1.7), color="#b45309", fontsize=8.5, va="center", arrowprops=dict(arrowstyle="-", color=AMB, lw=0.8))
ax.text(13.2, 1.12, "rígido", color=AZUL, fontsize=8.5)
ax.axvline(6, color="#9ca3af", lw=0.9, ls=":"); ax.text(5.9, 3.05, "hurdle = 6%", fontsize=8, color=CINZA, ha="right")
ax.set_xlabel("Retorno do fundo antes da performance (%)"); ax.set_ylabel("Parcela do gestor (% do capital)")
ax.yaxis.set_major_formatter(F(1)); ax.set_xlim(0, 16); ax.set_ylim(0, 3.3)
salvar(fig, PASTA, "performance_gp")

# 2. Curva J
f = np.array([-25, -30, -22, -8, 12, 30, 38, 32, 20, 8]); t = np.arange(1, 11); ac = np.cumsum(f)
fig, ax = plt.subplots(figsize=(6.6, 3.2))
ax.bar(t, f, color=[LAR if x < 0 else TEAL for x in f], width=0.55, alpha=0.55)
ax.plot(t, ac, color=ESC, marker="o", ms=4)
ax.axhline(0, color="#6b7280", lw=0.9)
for a, b, s in ((0.5, 3.5, "Compromisso"), (3.5, 6.5, "Aplicação e melhoria"), (6.5, 10.5, "Distribuição")):
    ax.text((a + b) / 2, 72, s, ha="center", fontsize=8.5, color=CINZA)
for x in (3.5, 6.5): ax.axvline(x, color="#9ca3af", lw=0.8, ls=":")
ax.annotate("caixa líquido acumulado", (6, ac[5]), (6.9, -62), fontsize=8.5, color=ESC, arrowprops=dict(arrowstyle="-", color=ESC, lw=0.8))
ax.set_xticks(t); ax.set_ylim(-95, 82); ax.set_xlabel("Ano do fundo"); ax.set_ylabel("\\$ milhões")
ax.yaxis.set_major_formatter(F()); salvar(fig, PASTA, "curva_j")

# 3. LBO: criação de valor
fig, ax = plt.subplots(figsize=(6.6, 3.0))
nomes = ["Capital próprio\nna compra", "Crescimento\ndo EBITDA", "Múltiplo\nmaior", "Redução\nda dívida", "Capital próprio\nna saída"]
val = [192, 160, 40, 120, 512]; base = [0, 192, 352, 392, 0]
ax.bar(range(5), val, bottom=base, color=[ESC, TEAL, AMB, AZUL, ESC], width=0.58)
for i, (v, b) in enumerate(zip(val, base)): ax.text(i, b + v + 9, ("+" if 0 < i < 4 else "") + pt(v), ha="center", fontsize=9, color=ESC)
for i in range(4): ax.plot([i + 0.29, i + 0.71], [base[i] + val[i]] * 2, color="#9ca3af", lw=0.8)
ax.set_xticks(range(5)); ax.set_xticklabels(nomes); ax.set_ylim(0, 570); ax.set_ylabel("\\$ milhões"); ax.grid(axis="x", visible=False)
salvar(fig, PASTA, "lbo_valor")

# 4. Curvas de futuros
m = np.arange(0, 13); fig, axs = plt.subplots(1, 2, figsize=(7.0, 2.8), sharey=True)
for ax, c, cor, tt in ((axs[0], 70 + 7 * (1 - np.exp(-m / 6)), LAR, "Contango"), (axs[1], 70 - 7 * (1 - np.exp(-m / 6)), TEAL, "Backwardation")):
    ax.plot(m, c, color=cor, marker="o", ms=3.5); ax.axhline(70, color=CINZA, lw=1, ls=":"); titulo(ax, tt)
    ax.set_xlabel("Meses até o vencimento"); ax.set_xticks([0, 3, 6, 9, 12])
axs[0].set_ylabel("Preço (\\$ por barril)")
axs[0].text(12, 69.7, "preço à vista", ha="right", va="top", fontsize=8.5, color=CINZA); axs[1].text(12, 70.3, "preço à vista", ha="right", va="bottom", fontsize=8.5, color=CINZA)
axs[0].text(4.8, 71.1, "quem rola vende barato\ne compra caro", fontsize=8.5, color=LAR); axs[1].text(0.2, 64.3, "quem rola vende caro\ne compra barato", fontsize=8.5, color=TEAL, va="center")
axs[0].set_ylim(63, 77); fig.tight_layout(); salvar(fig, PASTA, "curvas_futuros")

# 5. Master-feeder
fig, ax = plt.subplots(figsize=(6.8, 3.3)); ax.axis("off"); ax.set_xlim(0, 10); ax.set_ylim(-0.1, 5.1)
caixa(ax, 0.2, 4.0, 2.9, 0.75, "Investidores tributados\nnos Estados Unidos", CINZA, "#f9fafb", 8.5)
caixa(ax, 6.9, 4.0, 2.9, 0.75, "Investidores estrangeiros\ne isentos", CINZA, "#f9fafb", 8.5)
caixa(ax, 0.2, 2.4, 2.9, 0.8, "Fundo alimentador\nlocal (onshore)", AZUL, "#eff6ff", 8.5)
caixa(ax, 6.9, 2.4, 2.9, 0.8, "Fundo alimentador\nestrangeiro (offshore)", AZUL, "#eff6ff", 8.5)
caixa(ax, 3.7, 1.25, 2.6, 0.8, "Fundo mestre\n(master)", TEAL, "#f0fdfa", 9)
caixa(ax, 3.7, 0.05, 2.6, 0.6, "Carteira única", ESC, "#f0fdfa", 8.5)
caixa(ax, 3.7, 3.3, 2.6, 0.6, "Gestor", AMB, "#fffbeb", 8.5)
seta(ax, (1.65, 3.93), (1.65, 3.27)); seta(ax, (8.35, 3.93), (8.35, 3.27))
seta(ax, (3.17, 2.6), (3.95, 2.12)); seta(ax, (6.83, 2.6), (6.05, 2.12)); seta(ax, (5, 1.18), (5, 0.72)); seta(ax, (5, 3.23), (5, 2.12), cor=AMB)
salvar(fig, PASTA, "master_feeder")

# 6. Blocos encadeados
fig, ax = plt.subplots(figsize=(6.8, 2.1)); ax.axis("off"); ax.set_xlim(0, 10); ax.set_ylim(0, 3)
for i in range(3):
    x = 0.15 + 3.45 * i
    caixa(ax, x, 0.35, 2.6, 2.3, "", TEAL)
    ax.text(x + 1.3, 2.35, f"Bloco {101 + i}", ha="center", va="center", fontsize=9.5, color=ESC, fontfamily="Hanken Grotesk", fontweight="semibold")
    ax.text(x + 0.15, 1.85, f"resumo do bloco {100 + i}", fontsize=8.5, color=LAR, va="center"); ax.text(x + 0.15, 1.45, "data e hora", fontsize=8.5, color=CINZA, va="center")
    ax.text(x + 0.15, 1.05, "transações", fontsize=8.5, color=CINZA, va="center"); ax.text(x + 0.15, 0.65, f"resumo deste bloco", fontsize=8.5, color=AZUL, va="center")
    if i < 2: seta(ax, (x + 2.05, 0.65), (x + 3.5, 1.85), cor=AZUL, rad=-0.15)
salvar(fig, PASTA, "blocos")
