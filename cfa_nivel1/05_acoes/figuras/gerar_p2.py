"""Figuras da parte 2 (módulos 7 a 12) da apostila 05."""
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent

# Módulo 7: múltiplos justificados
f, (a, b) = plt.subplots(1, 2, figsize=(8.2, 3.3))
roe = np.linspace(6, 18, 100); r = 11
for g, c in ((3, AMB), (5, TEAL), (6, AZUL)):
    a.plot(roe, (roe - g) / (r - g), color=c, label=f"g = {g}%")
a.plot([r], [1], "o", color=ESC, zorder=5)
a.annotate("ROE = r:\nP/B = 1", (r, 1), (12.3, 0.25), fontsize=8.5, color=ESC, arrowprops=dict(arrowstyle="-", color=CINZA, lw=0.8))
a.axhline(1, color=CINZA, lw=0.8, ls="--")
a.set_xlabel("ROE (%)"); a.set_ylabel("P/B justificado"); a.yaxis.set_major_formatter(F(1)); a.legend(loc="upper left"); titulo(a, "P/B e rentabilidade")
g = np.linspace(0, 7, 100)
for rr, c in ((9, AMB), (11, TEAL), (13, AZUL)):
    b.plot(g, 50 / (rr - g), color=c, label=f"r = {rr}%")
b.set_xlabel("Crescimento perpétuo g (%)"); b.set_ylabel("P/E projetado justificado"); b.legend(loc="upper left"); titulo(b, "P/E e crescimento")
f.tight_layout(w_pad=2.5); salvar(f, PASTA, "multiplos_justificados")

# Módulo 8: arquitetura do modelo
f, ax = plt.subplots(figsize=(8.4, 3.7)); ax.set_xlim(0, 12); ax.set_ylim(0, 5.2); ax.axis("off")
def cx(x, y, t, cor=TEAL, fundo="#f1f4f9", w=2.3, h=1.0): caixa(ax, x, y, w, h, t, cor, fundo, 8.6)
cx(0.1, 3.9, "Passado e\nestratégia", CINZA, "#f8fafc"); cx(3.2, 3.9, "Premissas\nda receita", AMB, "#fffbeb"); cx(6.3, 3.9, "Custos, giro,\ninvestimento", AMB, "#fffbeb"); cx(9.4, 3.9, "Dívida, dividendos,\nimposto", AMB, "#fffbeb", 2.5)
cx(1.6, 2.0, "Resultado"); cx(4.85, 2.0, "Fluxo\nde caixa"); cx(8.1, 2.0, "Balanço")
cx(0.1, 0.2, "FCFF ou FCFE", AZUL, "#eff6ff"); cx(3.2, 0.2, "Valor da\nempresa", AZUL, "#eff6ff"); cx(6.3, 0.2, "Valor\npor ação", AZUL, "#eff6ff"); cx(9.4, 0.2, "Sensibilidade\ne cenários", AZUL, "#eff6ff", 2.5)
for x in (2.47, 5.57, 8.67): seta(ax, (x, 4.4), (x + 0.68, 4.4)); seta(ax, (x, 0.7), (x + 0.68, 0.7))
seta(ax, (4.0, 3.85), (3.1, 3.07)); seta(ax, (7.2, 3.85), (6.3, 3.07)); seta(ax, (10.4, 3.85), (9.6, 3.07))
seta(ax, (3.97, 2.65), (4.8, 2.65)); seta(ax, (7.22, 2.65), (8.05, 2.65))
ax.annotate("", (2.9, 1.96), (9.1, 1.96), arrowprops=dict(arrowstyle="-|>", ls="--", color=LAR, lw=1.2, connectionstyle="arc3,rad=-0.10"))
ax.text(6.9, 1.42, "dívida gera juros", fontsize=8.3, color=LAR, ha="left", va="center")
ax.annotate("", (1.2, 1.24), (1.9, 1.96), arrowprops=dict(arrowstyle="-|>", color=CINZA, lw=1.3))
ax.text(7.63, 2.8, "caixa", fontsize=8, color=CINZA, ha="center"); ax.text(4.38, 2.8, "lucro", fontsize=8, color=CINZA, ha="center")
salvar(f, PASTA, "arquitetura_modelo")

# Módulo 9: ciclo de vida
f, ax = plt.subplots(figsize=(8.2, 3.3)); x = np.linspace(0, 10, 400)
vend = 0.4 + 9.0 / (1 + np.exp(-1.45 * (x - 3.5))) - 0.40 * np.clip(x - 7.9, 0, None) ** 1.75
lucro = 3.1 / (1 + np.exp(-2.3 * (x - 3.1))) - 0.45 * np.exp(-((x - 1.4) / 0.9) ** 2) - 1.15 * np.exp(-((x - 5.2) / 0.62) ** 2) - 0.36 * np.clip(x - 7.8, 0, None) ** 1.6
ax.plot(x, vend, color=TEAL, label="Vendas"); ax.plot(x, lucro, color=AMB, label="Lucro agregado"); ax.axhline(0, color=CINZA, lw=0.8)
lim = [0, 2.0, 4.6, 5.9, 8.0, 10]
for i, n in enumerate(["Embrionária", "Crescimento", "Consolidação", "Maturidade", "Declínio"]):
    if i: ax.axvline(lim[i], color="#9ca3af", lw=0.9, ls="--")
    ax.text((lim[i] + lim[i + 1]) / 2, 10.7, n, ha="center", fontsize=9, color=ESC)
ax.set_xlim(0, 10); ax.set_ylim(-1.2, 11.4); ax.set_xticks([]); ax.set_yticks([]); ax.grid(False); ax.set_xlabel("Tempo"); ax.legend(loc="upper left", bbox_to_anchor=(0.0, 0.88))
salvar(f, PASTA, "ciclo_vida")

# Módulo 9: cinco forças
f, ax = plt.subplots(figsize=(7.0, 3.7)); ax.set_xlim(0, 10); ax.set_ylim(0, 5.3); ax.axis("off")
caixa(ax, 3.6, 2.1, 2.8, 1.1, "Rivalidade entre\nconcorrentes", LAR, "#fff7ed", 9.5)
caixa(ax, 3.6, 4.1, 2.8, 0.95, "Novos entrantes"); caixa(ax, 3.6, 0.2, 2.8, 0.95, "Substitutos")
caixa(ax, 0.1, 2.15, 2.4, 1.0, "Poder dos\nfornecedores"); caixa(ax, 7.5, 2.15, 2.4, 1.0, "Poder dos\nclientes")
seta(ax, (5, 4.05), (5, 3.25)); seta(ax, (5, 1.2), (5, 2.05)); seta(ax, (2.55, 2.65), (3.55, 2.65)); seta(ax, (7.45, 2.65), (6.45, 2.65))
salvar(f, PASTA, "cinco_forcas")

# Módulo 10: alavancagem operacional
f, ax = plt.subplots(figsize=(6.6, 3.3)); x = np.linspace(20, 140, 50)
ax.plot(x, 0.25 * x - 10, color=TEAL, label="Leve (custo fixo 10)"); ax.plot(x, 0.60 * x - 45, color=AMB, label="Pesada (custo fixo 45)"); ax.axhline(0, color=CINZA, lw=0.9)
ax.plot([100], [15], "o", color=ESC, zorder=5); ax.annotate("Receita 100:\nEBIT 15 nas duas", (100, 15), (104, -15), fontsize=8.5, color=ESC, arrowprops=dict(arrowstyle="-", color=CINZA, lw=0.8))
for v, c in ((40, TEAL), (75, AMB)):
    ax.plot([v], [0], "o", color=c, mfc="white", zorder=5); ax.text(v + (1 if v == 75 else -1), -4.6 if v == 75 else 2.2, f"equilíbrio: {v}", color=c, fontsize=8.5, ha="left" if v == 75 else "right")
ax.set_xlabel("Receita"); ax.set_ylabel("Lucro operacional (EBIT)"); ax.legend(loc="upper left")
salvar(f, PASTA, "alavancagem_operacional")

# Módulo 11: ponte entre dois analistas
f, ax = plt.subplots(figsize=(7.6, 3.3))
def val(g, m, k, w): return (500 * ((1 + g) * m * .75 - g * k) / (w - g) - 100) / 50
v = [val(.04, .12, .8, .09), val(.03, .12, .8, .09), val(.03, .11, .8, .09), val(.03, .11, 1, .09), val(.03, .11, 1, .095)]
nomes = ["Analista A", "Crescimento\n4% para 3%", "Margem EBIT\n12% para 11%", "Capital/receita\n0,8 para 1,0", "WACC\n9% para 9,5%", "Analista B"]
ax.bar(0, v[0], 0.6, color=TEAL); ax.bar(5, v[-1], 0.6, color=AZUL)
for i in range(1, 5):
    ax.bar(i, v[i - 1] - v[i], 0.6, bottom=v[i], color=LAR); ax.text(i, v[i] - 0.25, "−" + pt(round(v[i - 1], 2) - round(v[i], 2), 2), ha="center", va="top", fontsize=9, color=ESC)
    ax.plot([i - 0.7, i + 0.3], [v[i - 1]] * 2, color=CINZA, lw=0.7)
ax.plot([4.3, 5.3], [v[-1]] * 2, color=CINZA, lw=0.7)
for i, z in ((0, v[0]), (5, v[-1])): ax.text(i, z + 0.2, pt(z, 2), ha="center", fontsize=9.5, color=ESC, fontweight="semibold")
ax.axhline(8.5, color=ROXO, lw=1, ls="--"); ax.text(5.42, 8.62, "preço 8,50", color=ROXO, fontsize=8.5, ha="right")
ax.set_xticks(range(6), nomes); ax.set_ylim(0, 11.6); ax.set_ylabel("Valor por ação"); ax.grid(axis="x", visible=False)
salvar(f, PASTA, "ponte_analistas")

# Módulo 12: SML e reta do modelo de mercado
f, (a, b) = plt.subplots(1, 2, figsize=(8.2, 3.4)); x = np.linspace(0, 1.9, 10)
a.plot(x, 4 + 5 * x, color=TEAL); a.plot([0, 1], [4, 9], "o", color=ESC, zorder=5)
a.text(0.08, 3.45, "livre de risco", fontsize=8.5, color=ESC); a.text(1.05, 8.35, "mercado", fontsize=8.5, color=ESC)
a.plot([1.3], [12], "o", color=VERDE, zorder=5); a.plot([1.3, 1.3], [10.5, 12], color=VERDE, lw=1.2, ls=":"); a.text(1.26, 12.1, "Horizonte: 12,0%\n(acima da reta)", fontsize=8.5, color=VERDE, ha="right", va="center")
a.plot([1.6], [10], "o", color=LAR, zorder=5); a.plot([1.6, 1.6], [10, 12], color=LAR, lw=1.2, ls=":"); a.text(1.88, 9.1, "abaixo da reta:\ncara", fontsize=8.5, color=LAR, ha="right", va="center")
a.set_xlim(0, 1.95); a.set_ylim(2.5, 14); a.set_xticks([0, 0.5, 1, 1.5]); a.xaxis.set_major_formatter(F(1)); a.set_xlabel("Beta"); a.set_ylabel("Retorno (%)"); titulo(a, "Linha do mercado de títulos (SML)")
rng = np.random.default_rng(7); m = rng.normal(0.8, 4.3, 60); y = 0.2 + 1.3 * m + rng.normal(0, 5.2, 60); be, al = np.polyfit(m, y, 1)
b.scatter(m, y, s=16, color=AZUL, alpha=0.65, lw=0); z = np.array([-10, 12]); b.plot(z, al + be * z, color=AMB)
b.axhline(0, color=CINZA, lw=0.7); b.axvline(0, color=CINZA, lw=0.7)
print("reta simulada: alfa", round(al, 2), "beta", round(be, 2), "R2", round(np.corrcoef(m, y)[0, 1] ** 2, 2))
b.set_xlabel("Retorno mensal do índice (%)"); b.set_ylabel("Retorno mensal da ação (%)"); titulo(b, "Reta do modelo de mercado")
f.tight_layout(w_pad=2.5); salvar(f, PASTA, "sml_modelo_mercado")
