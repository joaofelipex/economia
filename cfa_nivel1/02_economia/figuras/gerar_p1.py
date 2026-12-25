"""Figuras da apostila 02 (Economia). Uso: python cfa_nivel1/02_economia/figuras/gerar_p1.py"""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent

# 1. Custos da firma competitiva
q = np.arange(1, 8); tvc = np.array([50, 90, 120, 160, 215, 288, 385]); tc = tvc + 120
mc = np.diff(np.r_[0, tvc]); avc = tvc / q; atc = tc / q
fig, ax = plt.subplots(figsize=(6.4, 3.5))
ax.plot(q, mc, color=LAR, marker="o", ms=4); ax.plot(q, avc, color=AZUL, marker="o", ms=4); ax.plot(q[1:], atc[1:], color=TEAL, marker="o", ms=4)
ax.text(7.12, mc[-1], "MC", color=LAR, va="center", fontsize=9.5); ax.text(7.12, avc[-1], "AVC", color=AZUL, va="center", fontsize=9.5)
ax.text(7.12, atc[-1], "ATC", color=TEAL, va="center", fontsize=9.5)
ax.axhline(67, xmax=0.93, color=TEAL, ls="--", lw=1); ax.axhline(40, xmax=0.93, color=AZUL, ls="--", lw=1)
ax.text(0.62, 68.5, "Equilíbrio: 67", color=TEAL, fontsize=9); ax.text(0.62, 33.5, "Paralisação: 40", color=AZUL, fontsize=9)
ax.set_xlim(0.5, 7.6); ax.set_ylim(20, 112); ax.set_xlabel("Lotes por dia"); ax.set_ylabel("Custo por lote (\\$)")
salvar(fig, PASTA, "custos")

# 2. Demanda quebrada
fig, ax = plt.subplots(figsize=(5.4, 3.5))
a = np.linspace(0, 30, 50); b = np.linspace(30, 58, 50)
ax.plot(a, 110 - a, color=TEAL); ax.plot(b, 140 - 2 * b, color=TEAL)
ax.plot(a, 110 - 2 * a, color=AMB); b2 = np.linspace(30, 34, 10); ax.plot(b2, 140 - 4 * b2, color=AMB); ax.plot([30, 30], [50, 20], color=AMB, ls=":", lw=2)
for i, m in enumerate((28, 42)): ax.plot([12, 50], [m - 3, m + 3], color=LAR, lw=1.3); ax.text(50.7, m + 3, f"MC{'₁₂'[i]}", color=LAR, va="center", fontsize=9)
ax.plot([0, 30, 30], [80, 80, 50], color=CINZA, ls="--", lw=0.9); ax.plot(30, 80, "o", color=ESC, ms=5)
ax.text(10, 103, "Demanda (rivais não acompanham)", color=TEAL, fontsize=8.5); ax.text(41.5, 62, "Demanda (rivais\nacompanham)", color=TEAL, fontsize=8.5)
ax.text(5.5, 88, "MR", color=AMB, fontsize=9.5); ax.set_xlim(0, 60); ax.set_ylim(0, 115); ax.set_xticks([0, 15, 30, 45, 60]); ax.set_xlabel("Quantidade"); ax.set_ylabel("Preço")
salvar(fig, PASTA, "demanda_quebrada")

# 3. Fases do ciclo
fig, axs = plt.subplots(2, 1, figsize=(6.8, 4.3), sharex=True, gridspec_kw={"height_ratios": [1.7, 1]})
t = np.linspace(0, 4, 400); gap = -np.cos(np.pi * t / 2)
ax = axs[0]; ax.plot(t, 100 + 3 * t, color=CINZA, ls="--", lw=1.4); ax.plot(t, 100 + 3 * t + 4.5 * gap, color=TEAL)
ax.text(3.98, 113.2, "Produto potencial", color=CINZA, ha="right", fontsize=8.5); ax.text(0.98, 107.2, "Produto efetivo", color=TEAL, ha="right", fontsize=8.5)
ax.set_yticks([]); ax.set_ylabel("Produto real"); ax.set_ylim(94, 119)
for i, (n, c) in enumerate((("Recuperação", "#f1f6f4"), ("Expansão", "#dcebe6"), ("Desaceleração", "#fef3c7"), ("Contração", "#ffedd5"))):
    for x in axs: x.axvspan(i, i + 1, color=c, lw=0)
    ax.text(i + 0.5, 117, n, ha="center", color=ESC, fontsize=9, fontweight="semibold")
ax = axs[1]; ax.plot(t, gap, color=LAR); ax.axhline(0, color=CINZA, lw=1); ax.set_ylabel("Hiato"); ax.set_yticks([0]); ax.set_xticks([]); ax.set_ylim(-1.3, 1.3)
ax.set_xlabel("Tempo"); ax.set_xlim(0, 4)
salvar(fig, PASTA, "ciclo")

# 4. Transmissão monetária
fig, ax = plt.subplots(figsize=(7.2, 3.3)); ax.axis("off"); ax.set_xlim(0, 10); ax.set_ylim(0, 5)
caixa(ax, 0.05, 2.0, 1.55, 1.0, "Taxa básica\nsobe")
canais = ["Taxas de mercado sobem", "Preços de ativos caem", "Expectativas recuam", "Moeda se aprecia"]
for i, c in enumerate(canais):
    y = 4.15 - 1.28 * i; caixa(ax, 2.45, y, 2.55, 0.72, c, AZUL, "#eff6ff", 8.5); seta(ax, (1.65, 2.5), (2.42, y + 0.36))
caixa(ax, 5.85, 2.75, 1.75, 0.95, "Demanda\ninterna menor", AMB, "#fffbeb", 8.5); caixa(ax, 5.85, 0.95, 1.75, 0.95, "Demanda\nexterna menor", AMB, "#fffbeb", 8.5)
for i in range(3): seta(ax, (5.05, 4.51 - 1.28 * i), (5.82, 3.22))
seta(ax, (5.05, 0.67), (5.82, 1.42)); caixa(ax, 8.4, 2.0, 1.5, 1.0, "Inflação\ncai", LAR, "#fff7ed")
seta(ax, (7.65, 3.2), (8.37, 2.65)); seta(ax, (7.65, 1.45), (8.37, 2.3))
ax.annotate("", (9.1, 1.95), (5.0, 0.42), arrowprops=dict(arrowstyle="-|>", color=CINZA, lw=1.3, connectionstyle="angle,angleA=0,angleB=90,rad=6"))
ax.text(7.2, 0.12, "importados mais baratos", ha="center", fontsize=8.5, color=CINZA)
salvar(fig, PASTA, "transmissao")

# 5. Arquétipos de países
fig, ax = plt.subplots(figsize=(5.8, 3.7)); ax.grid(False); ax.set_xlim(0, 2); ax.set_ylim(0, 2)
for (x, y, n, d, c) in ((0, 1, "Bilateralismo", "acordos dois a dois,\num parceiro por vez", "#eff6ff"), (1, 1, "Multilateralismo", "regras comuns e\nintegração ampla", "#f1f6f4"),
                        (0, 0, "Autarquia", "autossuficiência,\npouco comércio e finanças", "#f3f4f6"), (1, 0, "Hegemonia", "influência global e\nregras próprias", "#fff7ed")):
    ax.add_patch(plt.Rectangle((x, y), 1, 1, fc=c, ec="white", lw=3)); ax.text(x + 0.5, y + 0.64, n, ha="center", color=ESC, fontsize=11, fontweight="semibold", fontfamily="Hanken Grotesk")
    ax.text(x + 0.5, y + 0.3, d, ha="center", color="#374151", fontsize=9)
ax.set_xticks([0.5, 1.5], ["Nacionalismo", "Globalização"]); ax.set_yticks([0.5, 1.5], ["Não\ncooperação", "Cooperação"]); ax.tick_params(length=0)
for s in ax.spines.values(): s.set_visible(False)
salvar(fig, PASTA, "arquetipos")

# 6. Tarifa em país pequeno
fig, ax = plt.subplots(figsize=(6.6, 3.9)); P = np.linspace(12, 34, 50)
D = lambda p: 500 - 10 * p
S = lambda p: 50 + 5 * p
ax.fill([0, S(20), S(24), 0], [20, 20, 24, 24], color="#dde4ef"); ax.fill([S(20), S(24), S(24)], [20, 20, 24], color="#fdba74"); ax.fill([D(24), D(24), D(20)], [20, 24, 20], color="#fdba74")
ax.fill([S(24), D(24), D(24), S(24)], [20, 20, 24, 24], color="#dbeafe")
ax.plot(D(P), P, color=TEAL); ax.plot(S(P), P, color=AZUL); ax.plot([0, 360], [20, 20], color=CINZA, lw=1.3); ax.plot([0, 360], [24, 24], color=LAR, lw=1.3)
ax.text(364, 20, "Preço mundial: 20", va="center", fontsize=8.5, color=CINZA); ax.text(364, 24, "Com tarifa: 24", va="center", fontsize=8.5, color=LAR)
for x, y, s in ((75, 21.6, "A"), (163, 20.6, "B"), (215, 21.6, "C"), (270, 20.6, "D")): ax.text(x, y, s, ha="center", color=ESC, fontsize=10, fontweight="semibold")
ax.text(158, 33, "Demanda", color=TEAL, fontsize=9, ha="right", va="center"); ax.text(222, 33.2, "Oferta interna", color=AZUL, fontsize=9, ha="left", va="center")
for x in (150, 170, 260, 300): ax.plot([x, x], [12, 20], color="#9ca3af", ls=":", lw=1)
ax.set_xticks([0, 150, 170, 260, 300], ["0", "150 ", " 170", "260", "300"]); ax.set_yticks([15, 20, 24, 30]); ax.set_xlim(0, 450); ax.set_ylim(12, 34.5); ax.grid(False)
ax.set_xlabel("Quantidade"); ax.set_ylabel("Preço"); salvar(fig, PASTA, "tarifa")

# 7. Curva em J
fig, ax = plt.subplots(figsize=(5.8, 2.9)); t = np.linspace(0, 10, 300)
y = -1 - 2.6 * np.exp(-0.55 * t) * t * 0.55 * np.e * 0.6 + 2.6 * (1 - np.exp(-0.09 * t ** 1.9))
ax.plot([-2, 0], [-1, -1], color=TEAL); ax.plot(t, y, color=TEAL); ax.axhline(0, color=CINZA, lw=1); ax.axvline(0, color=LAR, ls="--", lw=1)
ax.text(0.15, 1.45, "Depreciação", color=LAR, fontsize=9); ax.set_yticks([0]); ax.set_xticks([]); ax.set_xlabel("Tempo"); ax.set_ylabel("Balança comercial"); ax.set_ylim(-3, 2)
ax.annotate("importações já contratadas\nficam mais caras", (t[np.argmin(y)], y.min()), (3.2, -2.55), fontsize=8.5, color="#374151", arrowprops=dict(arrowstyle="-", color=CINZA))
ax.annotate("volumes se ajustam", (6.2, np.interp(6.2, t, y)), (6.9, 0.35), fontsize=8.5, color="#374151", arrowprops=dict(arrowstyle="-", color=CINZA))
salvar(fig, PASTA, "curva_j")

# 8. Paridade coberta
fig, ax = plt.subplots(figsize=(6.9, 3.1)); ax.axis("off"); ax.set_xlim(0, 10); ax.set_ylim(0, 4.4)
caixa(ax, 0.1, 2.95, 2.5, 0.95, "1.000.000 EUR\nhoje"); caixa(ax, 7.2, 2.95, 2.7, 0.95, "1.020.000 EUR\nem um ano")
caixa(ax, 0.1, 0.35, 2.5, 0.95, "1.200.000 USD\nhoje", AZUL, "#eff6ff"); caixa(ax, 7.2, 0.35, 2.7, 0.95, "1.260.000 USD\nem um ano", AZUL, "#eff6ff")
seta(ax, (2.7, 3.42), (7.1, 3.42), TEAL); seta(ax, (2.7, 0.82), (7.1, 0.82), AZUL); seta(ax, (1.35, 2.85), (1.35, 1.4), LAR); seta(ax, (8.55, 1.4), (8.55, 2.85), LAR)
ax.text(4.9, 3.62, "aplica em euro a 2%", ha="center", fontsize=9.5, color=TEAL); ax.text(4.9, 1.02, "aplica em dólar a 5%", ha="center", fontsize=9.5, color=AZUL)
ax.text(1.55, 2.12, "à vista: 1,2000 USD/EUR", va="center", fontsize=9.5, color=LAR); ax.text(8.35, 2.12, "a termo: 1,2353 USD/EUR", va="center", ha="right", fontsize=9.5, color=LAR)
salvar(fig, PASTA, "paridade")
