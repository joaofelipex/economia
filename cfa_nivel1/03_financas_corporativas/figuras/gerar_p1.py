"""Figuras da apostila 03, parte 1."""
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent

# Módulo 2: pagamento de credores e acionistas
V = np.linspace(0, 200, 401); D = 100
fig, ax = plt.subplots(figsize=(6.4, 3.1))
ax.plot(V, np.minimum(V, D), color=AZUL, label="Credores"); ax.plot(V, np.maximum(V - D, 0), color=AMB, label="Acionistas")
ax.plot(V, V, color=CINZA, lw=1, ls=":", label="Valor total dos ativos")
ax.axvline(D, color="#9ca3af", lw=0.9, ls="--"); ax.text(D + 2, 178, "valor devido = 100", fontsize=8.5, color="#374151")
ax.text(152, 109, "Credores: teto em 100", color=AZUL, fontsize=9, ha="center"); ax.text(104, 58, "Acionistas:\nresíduo sem teto", color="#8a6a1c", fontsize=9, ha="left", va="center")
ax.set(xlabel="Valor dos ativos no vencimento ($ milhões)", ylabel="Pagamento ($ milhões)", xlim=(0, 200), ylim=(-4, 205))
salvar(fig, PASTA, "m02_payoff")

# Módulo 3: cadeia de delegação
fig, ax = plt.subplots(figsize=(7.2, 3.5)); ax.axis("off"); ax.set(xlim=(0, 10), ylim=(0, 5))
caixa(ax, 0.1, 3.7, 2.3, 0.9, "Acionistas"); caixa(ax, 3.85, 3.7, 2.3, 0.9, "Conselho de\nadministração"); caixa(ax, 7.6, 3.7, 2.3, 0.9, "Gestores")
caixa(ax, 0.1, 0.4, 2.3, 0.9, "Credores", AZUL, "#eff6ff"); caixa(ax, 7.6, 0.4, 2.3, 0.9, "Empregados, clientes,\nfornecedores, governo", ROXO, "#f5f3ff", 8)
seta(ax, (2.45, 4.15), (3.8, 4.15)); seta(ax, (6.2, 4.15), (7.55, 4.15))
ax.text(3.12, 4.3, "elegem", ha="center", fontsize=8.5, color="#374151"); ax.text(6.87, 4.3, "nomeia", ha="center", fontsize=8.5, color="#374151")
ax.text(3.12, 3.98, "assembleia,\nvoto, ativismo", ha="center", va="top", fontsize=8, color=TEAL); ax.text(6.87, 3.98, "comitês,\nremuneração", ha="center", va="top", fontsize=8, color=TEAL)
caixa(ax, 3.85, 0.4, 2.3, 0.9, "Companhia", LAR, "#fff7ed")
seta(ax, (2.45, 0.85), (3.8, 0.85), AZUL); seta(ax, (7.55, 0.85), (6.2, 0.85), ROXO)
ax.text(3.12, 1.0, "emprestam", ha="center", fontsize=8.5, color="#374151"); ax.text(6.87, 1.0, "relacionam-se", ha="center", fontsize=8.5, color="#374151")
ax.text(3.12, 0.68, "cláusulas,\ngarantias", ha="center", va="top", fontsize=8, color=AZUL); ax.text(6.87, 0.68, "leis, contratos,\ncódigos", ha="center", va="top", fontsize=8, color=ROXO)
seta(ax, (8.5, 3.65), (5.4, 1.35), rad=0.0); ax.text(7.15, 2.35, "administram", ha="left", fontsize=8.5, color="#374151")
seta(ax, (1.25, 3.65), (4.6, 1.35)); ax.text(2.75, 2.35, "fornecem capital", ha="right", fontsize=8.5, color="#374151")
ax.text(5, 2.62, "auditoria e divulgação", ha="center", fontsize=8.5, color=TEAL)
salvar(fig, PASTA, "m03_mapa")

# Módulo 4: linha do tempo do ciclo
fig, ax = plt.subplots(figsize=(7.0, 2.5)); ax.axis("off"); ax.set(xlim=(-3, 104), ylim=(-0.25, 3.5))
def barra(x0, x1, y, txt, cor):
    ax.barh(y, x1 - x0, left=x0, height=0.62, color=cor, edgecolor="white"); ax.text((x0 + x1) / 2, y, txt, ha="center", va="center", color="white", fontsize=9.5, fontweight="semibold")
barra(0, 50, 2.0, "Dias de estoque: 50", TEAL); barra(50, 95, 2.0, "Dias a receber: 45", AZUL)
barra(0, 40, 1.15, "Dias a pagar: 40", ROXO); barra(40, 95, 1.15, "Ciclo de conversão de caixa: 55", LAR)
for x, s in ((0, "compra"), (50, "venda"), (95, "recebimento")):
    ax.plot([x, x], [0.55, 2.75], color="#9ca3af", lw=0.9, ls="--", zorder=0); ax.text(x, 2.85, f"{s}\n(dia {x})", ha="center", va="bottom", fontsize=9, color="#374151")
ax.plot([40, 40], [0.35, 1.5], color="#9ca3af", lw=0.9, ls="--", zorder=0); ax.text(40, 0.28, "pagamento ao fornecedor (dia 40)", ha="center", va="top", fontsize=9, color="#374151")
salvar(fig, PASTA, "m04_ciclo")

# Módulo 4: políticas de financiamento
t = np.linspace(0, 3, 400); fixo = 40 + 6 * t; perm = fixo + 20 + 2 * t; tot = perm + 11 * (1 - np.cos(2 * np.pi * t)) / 2
fig, ax = plt.subplots(figsize=(6.8, 3.5))
ax.fill_between(t, 0, fixo, color="#dde4ef", lw=0); ax.fill_between(t, fixo, perm, color="#c3d0e3", lw=0); ax.fill_between(t, perm, tot, color="#fde68a", lw=0)
ax.plot(t, tot, color=ESC, lw=1.6)
for y, s, c in ((perm + 7.5, "conservadora", AZUL), (perm, "moderada", TEAL), (perm - 11, "agressiva", LAR)):
    ax.plot(t, y, color=c, lw=2, ls="--" if s != "moderada" else "-"); ax.text(3.04, y[-1], s, color=c, va="center", fontsize=9.5)
ax.text(0.12, 20, "Ativo fixo", fontsize=9.5, color=ESC); ax.text(1.75, 57, "Ativo circulante permanente", fontsize=9.5, color=ESC, va="center")
ax.annotate("Ativo circulante variável", xy=(1.5, perm[200] + 5), xytext=(0.72, 92), fontsize=9.5, color="#92400e", arrowprops=dict(arrowstyle="-", color="#92400e", lw=0.9))
ax.set(xlabel="Tempo (anos)", ylabel="Ativos ($ milhões)", xlim=(0, 3), ylim=(0, 100)); ax.set_xticks([0, 1, 2, 3])
salvar(fig, PASTA, "m04_politicas")

# Módulo 5: perfis de NPV
npv = lambda r, c: sum(x / (1 + r) ** i for i, x in enumerate(c))
r = np.linspace(0, 0.25, 200); fig, (a, b) = plt.subplots(1, 2, figsize=(7.4, 3.1), gridspec_kw={"wspace": 0.28})
C, T = [-200, 150, 100], [-200, 20, 250]
a.plot(r * 100, npv(r, C), color=AZUL); a.plot(r * 100, npv(r, T), color=AMB); a.axhline(0, color="#6b7280", lw=0.9)
x = 2 / 13 * 100; a.plot(x, npv(x / 100, C), "o", color=ESC, ms=5); a.annotate("cruzamento\n15,4%", xy=(x, npv(x / 100, C)), xytext=(16.6, 24), fontsize=8.5, color=ESC, arrowprops=dict(arrowstyle="-", color=ESC, lw=0.8))
a.text(1.0, 20, "Projeto C", color=AZUL, fontsize=9); a.text(3.2, 62, "Projeto T", color="#8a6a1c", fontsize=9)
a.set(xlabel="Taxa de desconto (%)", ylabel="NPV ($)", xlim=(0, 25), ylim=(-30, 80)); titulo(a, "Conflito de ordenação")
q = np.linspace(0, 0.6, 300); b.plot(q * 100, npv(q, [-100, 250, -154]), color=ROXO); b.axhline(0, color="#6b7280", lw=0.9)
for z in (10, 40): b.plot(z, 0, "o", color=ESC, ms=5); b.text(z, 0.45 if z == 40 else 0.45, f"{z}%", fontsize=9, color=ESC, ha="left" if z == 40 else "right")
b.set(xlabel="Taxa de desconto (%)", xlim=(0, 60), ylim=(-4.5, 2.5)); b.yaxis.set_major_formatter(F()); titulo(b, "Duas taxas internas de retorno")
salvar(fig, PASTA, "m05_perfil")

# Módulo 6: custos de capital em MM
fig, axs = plt.subplots(1, 2, figsize=(7.4, 3.2), sharey=True, gridspec_kw={"wspace": 0.3}); r0, rd, T = 0.10, 0.06, 0.25
w = np.linspace(0, 0.7, 200); de = w / (1 - w)
for ax, tx, s in ((axs[0], 0, "Sem impostos"), (axs[1], T, "Com imposto de 25%")):
    re = r0 + (r0 - rd) * (1 - tx) * de; wacc = (1 - w) * re + w * rd * (1 - tx)
    for y, c, n, dy in ((re, AMB, "$r_e$", 0), (wacc, TEAL, "WACC", 0), (np.full_like(w, rd * (1 - tx)), AZUL, "$r_d$" if tx == 0 else "$r_d(1-t)$", 0)):
        ax.plot(w * 100, y * 100, color=c); ax.text(71, y[-1] * 100, n, color="#8a6a1c" if c == AMB else c, va="center", fontsize=9.5)
    ax.set(xlabel="Dívida sobre valor da empresa (%)", xlim=(0, 70), ylim=(0, 21)); ax.set_yticks([0, 5, 10, 15, 20]); titulo(ax, s)
axs[0].set_ylabel("Custo (% ao ano)")
salvar(fig, PASTA, "m06_mm")

# Módulo 6: trade-off
Dd = np.array([0, 100, 200, 300, 400, 500]); custo = np.array([0, 2, 8, 20, 50, 100]); VL = 750 + 0.25 * Dd
from scipy.interpolate import PchipInterpolator
x = np.linspace(0, 500, 300); cs = PchipInterpolator(Dd, custo)(x)
fig, ax = plt.subplots(figsize=(6.4, 3.2))
ax.plot(x, 750 + 0.25 * x, color=AZUL, ls="--"); ax.plot(x, 750 + 0.25 * x - cs, color=TEAL); ax.plot(Dd, VL - custo, "o", color=TEAL, ms=5); ax.axhline(750, color=CINZA, lw=1, ls=":")
ax.text(255, 834, "MM com impostos", color=AZUL, fontsize=9.5, ha="right"); ax.text(505, 772, "com custos de\ndificuldade", color=TEAL, fontsize=9.5, va="center"); ax.text(505, 750, "sem dívida", color=CINZA, fontsize=9.5, va="center")
ax.annotate("maior valor: 805\ncom dívida de 300", xy=(300, 805), xytext=(330, 760), fontsize=9, color=ESC, arrowprops=dict(arrowstyle="-", color=ESC, lw=0.8))
ax.set(xlabel="Dívida ($ milhões)", ylabel="Valor da empresa ($ milhões)", xlim=(0, 500), ylim=(740, 885))
salvar(fig, PASTA, "m06_tradeoff")

# Módulo 7: linear e plataforma
fig, (a, b) = plt.subplots(2, 1, figsize=(7.2, 4.0), gridspec_kw={"height_ratios": [1, 1.55], "hspace": 0.12})
for ax in (a, b): ax.axis("off"); ax.set_xlim(0, 10)
a.set_ylim(0, 2); b.set_ylim(0, 3.1)
a.text(0, 1.85, "Negócio linear", fontsize=10.5, **TIT); b.text(0, 2.95, "Plataforma", fontsize=10.5, **TIT)
for i, s in enumerate(("Fornecedor", "Empresa\n(compra e revende)", "Cliente")): caixa(a, 0.3 + 3.7 * i, 0.35, 2.0, 0.95, s)
for i, s in enumerate(("produto", "produto")): seta(a, (2.4 + 3.7 * i, 1.0), (3.9 + 3.7 * i, 1.0)); a.text(3.15 + 3.7 * i, 1.12, s, ha="center", fontsize=8.5, color="#374151")
for i, s in enumerate(("pagamento", "pagamento")): seta(a, (3.9 + 3.7 * i, 0.6), (2.4 + 3.7 * i, 0.6), AMB); a.text(3.15 + 3.7 * i, 0.27, s, ha="center", fontsize=8.5, color="#92400e")
caixa(b, 0.3, 1.45, 2.0, 0.95, "Vendedores", ROXO, "#f5f3ff"); caixa(b, 7.7, 1.45, 2.0, 0.95, "Compradores", AZUL, "#eff6ff"); caixa(b, 3.7, 0.15, 2.6, 0.95, "Plataforma\n(infraestrutura e regras)", tam=8.5)
seta(b, (2.4, 2.1), (7.6, 2.1)); seta(b, (7.6, 1.75), (2.4, 1.75), AMB); b.text(5, 2.22, "produto", ha="center", fontsize=8.5, color="#374151"); b.text(5, 1.42, "pagamento", ha="center", fontsize=8.5, color="#92400e")
seta(b, (1.3, 1.38), (3.63, 0.6)); seta(b, (8.7, 1.38), (6.37, 0.6)); b.text(1.75, 0.62, "taxa ou\ncomissão", ha="center", fontsize=8.5, color="#374151"); b.text(8.25, 0.62, "acesso, dados,\nàs vezes taxa", ha="center", fontsize=8.5, color="#374151")
salvar(fig, PASTA, "m07_plataforma")
