"""Figuras da parte 2 da apostila 04 (módulos 7 a 12)."""
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent

def quadro(w, h, xl, yl):
    fig, ax = plt.subplots(figsize=(w, h)); ax.set_xlim(0, xl); ax.set_ylim(0, yl); ax.axis("off"); return fig, ax

# Módulo 7: caminhos do teste de recuperabilidade
fig, ax = quadro(7.4, 3.9, 14.8, 7.8)
A2, L2 = "#eff6ff", "#fff7ed"
ax.text(3.4, 7.45, "IFRS", ha="center", fontsize=11.5, **TIT); ax.text(11.0, 7.45, "US GAAP", ha="center", fontsize=11.5, **TIT)
caixa(ax, 0.6, 5.5, 5.6, 1.3, "Há indício de perda?", tam=9.5)
caixa(ax, 0.6, 3.2, 5.6, 1.5, "Valor recuperável = maior entre\nvalor justo líquido e valor em uso", tam=9)
caixa(ax, 0.6, 0.5, 5.6, 1.7, "Perda = contábil − recuperável\nPode ser revertida, com teto", cor=AMB, fundo="#fffbeb", tam=9)
seta(ax, (3.4, 5.45), (3.4, 4.76)); seta(ax, (3.4, 3.15), (3.4, 2.26))
caixa(ax, 7.4, 5.5, 7.0, 1.3, "Contábil maior que a soma dos fluxos\nfuturos sem desconto?", cor=AZUL, fundo=A2, tam=9)
caixa(ax, 11.3, 3.2, 3.1, 1.5, "Não: nenhuma\nperda", cor=CINZA, fundo="#f8fafc", tam=9)
caixa(ax, 7.4, 3.2, 3.2, 1.5, "Sim: medir pelo\nvalor justo", cor=AZUL, fundo=A2, tam=9)
caixa(ax, 7.4, 0.5, 7.0, 1.7, "Perda = contábil − valor justo\nNunca é revertida (mantido para uso)", cor=AMB, fundo="#fffbeb", tam=9)
seta(ax, (9.0, 5.45), (9.0, 4.76)); seta(ax, (12.85, 5.45), (12.85, 4.76)); seta(ax, (9.0, 3.15), (9.0, 2.26))
salvar(fig, PASTA, "p2_recuperabilidade")

# Módulo 8: despesa e saldos do arrendamento
r, pg, n = 0.08, 10000, 4
pas = [pg * (1 - (1 + r) ** -n) / r]; rou = [pas[0]]; desp = []
for t in range(n):
    j = pas[-1] * r; desp.append(j + rou[0] / n); pas.append(pas[-1] + j - pg); rou.append(rou[0] * (1 - (t + 1) / n))
fig, (a, b) = plt.subplots(1, 2, figsize=(7.4, 2.9)); x = np.arange(1, n + 1)
a.bar(x, np.array(desp) / 1e3, width=0.55, color=TEAL, label="Financeiro: juros e amortização")
a.axhline(10, color=AMB, lw=2, label="Operacional (US GAAP): linear")
for i, d in zip(x, desp): a.text(i, 4.6, pt(d / 1e3, 1), ha="center", color="white", fontsize=9.5)
a.set_ylim(0, 15); a.set_xticks(x); a.set_xlabel("Ano"); a.yaxis.set_major_formatter(F()); a.legend(loc="upper left"); titulo(a, "Despesa anual (mil $)"); a.grid(axis="x", visible=False)
b.plot(range(5), np.array(pas) / 1e3, color=AZUL, marker="o", ms=4, label="Passivo"); b.plot(range(5), np.array(rou) / 1e3, color=TEAL, marker="s", ms=4, label="Direito de uso (financeiro)")
b.set_xticks(range(5)); b.set_ylim(0, 38); b.set_xlabel("Fim do ano"); b.yaxis.set_major_formatter(F()); b.legend(loc="upper right"); titulo(b, "Saldos no balanço (mil $)")
fig.tight_layout(w_pad=2.5); salvar(fig, PASTA, "p2_arrendamento")

# Módulo 9: DTL
vc, bf = [1200, 900, 600, 300, 0], [1200, 600, 0, 0, 0]
fig, (a, b) = plt.subplots(1, 2, figsize=(7.4, 2.8)); x = np.arange(5)
a.plot(x, vc, color=TEAL, marker="o", ms=4); a.plot(x, bf, color=AMB, marker="s", ms=4); a.fill_between(x, bf, vc, color=TEAL, alpha=0.10)
a.text(2.35, 640, "Valor contábil", color=TEAL, fontsize=8.5); a.text(0.95, 380, "Base fiscal", color="#b45309", fontsize=8.5, ha="right"); a.text(2.32, 130, "diferença\ntemporária", ha="center", fontsize=8, color=ESC)
a.set_xticks(x); a.set_xlabel("Fim do ano"); a.yaxis.set_major_formatter(F()); titulo(a, "Equipamento ($)")
dtl = [(v - f) * 0.25 for v, f in zip(vc, bf)]
b.bar(x, dtl, width=0.55, color=AZUL)
for i, d in zip(x, dtl): b.text(i, d + 4, pt(d), ha="center", fontsize=8.5, color="#374151")
b.set_xticks(x); b.set_ylim(0, 175); b.set_xlabel("Fim do ano"); b.grid(axis="x", visible=False); titulo(b, "Passivo fiscal diferido ($)")
fig.tight_layout(w_pad=2.5); salvar(fig, PASTA, "p2_diferido")

# Módulo 10: espectro
fig, ax = quadro(7.4, 3.3, 14.8, 6.6)
itens = [("1", "Útil, lucro\nsustentável", "#0f766e"), ("2", "Útil, lucro não\nsustentável", "#3f8f7f"), ("3", "Escolhas\nenviesadas", "#d9a300"), ("4", "Gerenciamento\nde resultados", "#e08a1e"), ("5", "Fora das\nnormas", "#d9480f"), ("6", "Transações\nfictícias", "#b91c1c")]
for i, (num, tx, c) in enumerate(itens):
    x0, h = 0.3 + i * 2.4, 4.6 - i * 0.55
    ax.add_patch(plt.Rectangle((x0, 0.9), 2.25, h, fc=c, ec="white")); ax.text(x0 + 1.125, 0.9 + h - 0.45, num, ha="center", va="center", color="white", fontsize=12, fontweight="bold", fontfamily="Hanken Grotesk")
    ax.text(x0 + 1.125, 1.5, tx, ha="center", va="center", color="white", fontsize=8.3, fontfamily="Hanken Grotesk", fontweight="semibold")
ax.plot([9.86, 9.86], [0.5, 6.2], color=ESC, lw=1.4, ls="--")
ax.text(9.7, 6.0, "dentro das normas", ha="right", fontsize=9, color=ESC); ax.text(10.02, 6.0, "fora das normas", ha="left", fontsize=9, color=ESC)
seta(ax, (0.3, 0.3), (14.5, 0.3)); ax.text(0.3, -0.25, "maior qualidade", fontsize=8.5, color=CINZA); ax.text(14.5, -0.25, "menor qualidade", fontsize=8.5, color=CINZA, ha="right")
salvar(fig, PASTA, "p2_espectro")

# Módulo 11: árvore DuPont
fig, ax = quadro(7.4, 3.5, 14.8, 7.0)
caixa(ax, 5.6, 5.5, 3.6, 1.2, "ROE\n24,4%", tam=9.5)
caixa(ax, 1.5, 3.1, 3.6, 1.2, "Margem líquida\n9,0%", cor=AZUL, fundo=A2, tam=9)
caixa(ax, 6.1, 3.1, 3.4, 1.2, "Giro do ativo\n1,286", cor=AZUL, fundo=A2, tam=9)
caixa(ax, 10.9, 3.1, 3.5, 1.2, "Alavancagem\n2,105", cor=AZUL, fundo=A2, tam=9)
for q, z in ((3.3, 6.5), (7.8, 7.5), (12.65, 8.4)): seta(ax, (q, 4.36), (z, 5.44))
caixa(ax, 0.1, 0.5, 2.7, 1.3, "Ônus tributário\n0,750", cor=AMB, fundo="#fffbeb", tam=8.3)
caixa(ax, 3.5, 0.5, 2.7, 1.3, "Ônus dos juros\n0,857", cor=AMB, fundo="#fffbeb", tam=8.3)
caixa(ax, 6.9, 0.5, 2.7, 1.3, "Margem EBIT\n14,0%", cor=AMB, fundo="#fffbeb", tam=8.3)
for q, z in ((1.45, 2.6), (4.85, 3.5), (8.25, 4.4)): seta(ax, (q, 1.86), (z, 3.04))
ax.text(5.6, 3.7, "×", ha="center", va="center", fontsize=13, color=CINZA); ax.text(10.2, 3.7, "×", ha="center", va="center", fontsize=13, color=CINZA)
ax.text(3.15, 1.15, "×", ha="center", va="center", fontsize=11, color=CINZA); ax.text(6.55, 1.15, "×", ha="center", va="center", fontsize=11, color=CINZA)
salvar(fig, PASTA, "p2_dupont")

# Módulo 12: horizonte
g = [9.5, 8.0, 7.0, 6.0, 5.0, 4.0, 4.0, 4.0]; an = np.arange(3, 11)
fig, ax = plt.subplots(figsize=(7.2, 2.9))
ax.axvspan(2.6, 4.5, color=TEAL, alpha=0.10, lw=0); ax.axvspan(4.5, 7.5, color=AMB, alpha=0.10, lw=0); ax.axvspan(7.5, 10.4, color=AZUL, alpha=0.07, lw=0)
ax.plot(an, g, color=TEAL, marker="o", ms=5); ax.plot(an, [9.5] * 8, color=LAR, ls="--", lw=1.6)
ax.text(10.35, 9.85, "extrapolação do ano 3", ha="right", color=LAR, fontsize=8.5)
for x, y in zip(an, g): ax.text(x, y - 0.95, pt(y, 1) + "%", ha="center", fontsize=8.3, color=ESC)
for x, s in ((3.55, "previsão detalhada"), (6.0, "convergência"), (8.95, "fase estável")): ax.text(x, 11.2, s, ha="center", fontsize=9, color=ESC, fontfamily="Hanken Grotesk", fontweight="semibold")
ax.set_xlim(2.6, 10.4); ax.set_ylim(0, 12); ax.set_xticks(an); ax.set_xlabel("Ano"); ax.set_ylabel("Crescimento da receita (%)"); ax.grid(axis="x", visible=False)
salvar(fig, PASTA, "p2_horizonte")
