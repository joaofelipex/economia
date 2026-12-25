"""Figuras da apostila 06, parte 3 (módulos 14 a 19). Uso: python cfa_nivel1/06_renda_fixa/figuras/gerar_p3.py"""
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent

def fluxo(cpr, saldo=200.0, n=357, taxa=0.06 / 12):
    "Principal mensal (programado + pré-pagamento) de um conjunto de hipotecas."
    smm = 1 - (1 - cpr) ** (1 / 12); b = saldo; prog = []; pre = []
    for k in range(n):
        s = b * taxa / (1 - (1 + taxa) ** -(n - k)) - b * taxa; p = smm * (b - s)
        prog.append(s); pre.append(p); b -= s + p
    return np.array(prog), np.array(pre)

def tela(w, h, xl, yl):
    fig, ax = plt.subplots(figsize=(w, h)); ax.set_xlim(0, xl); ax.set_ylim(0, yl); ax.axis("off"); return fig, ax

def spreads():
    t = np.linspace(1, 10, 60); fig, axs = plt.subplots(1, 2, figsize=(7.6, 3.0))
    ig_e = 45 + 9 * (t - 1); ig_r = 150 + 6 * (t - 1); hy_e = 260 + 14 * (t - 1); hy_r = 640 + 420 * np.exp(-(t - 1) / 2.2)
    for ax, e, r, s, m in ((axs[0], ig_e, ig_r, "Grau de investimento", 300), (axs[1], hy_e, hy_r, "Grau especulativo", 1200)):
        ax.plot(t, e, color=TEAL); ax.plot(t, r, color=LAR); titulo(ax, s); ax.set_ylim(0, m); ax.set_xlabel("Prazo (anos)"); ax.yaxis.set_major_formatter(F())
    axs[0].set_ylabel("Spread (pontos-base)")
    axs[0].text(5.6, 207, "Recessão", color=LAR, fontsize=9); axs[0].text(5.6, 56, "Expansão", color=TEAL, fontsize=9)
    axs[1].text(4.6, 800, "Recessão", color=LAR, fontsize=9); axs[1].text(5.6, 235, "Expansão", color=TEAL, fontsize=9)
    fig.tight_layout(w_pad=2); salvar(fig, PASTA, "p3_spreads_ciclo")

def estrutural():
    fig, ax = tela(7.4, 2.9, 10, 4)
    caixa(ax, 0.2, 2.6, 2.7, 1.0, "Credores da\nholding (400)", LAR, "#fff7ed"); caixa(ax, 0.2, 0.4, 2.7, 1.0, "Credores da\noperacional (600)", AZUL, "#eff6ff")
    caixa(ax, 4.1, 2.6, 2.4, 1.0, "Holding\n(outros ativos: 50)"); caixa(ax, 4.1, 0.4, 2.4, 1.0, "Operacional\n(ativos: 900)")
    seta(ax, (2.95, 3.1), (4.05, 3.1)); seta(ax, (2.95, 0.9), (4.05, 0.9)); seta(ax, (5.3, 1.45), (5.3, 2.55), TEAL)
    ax.text(5.45, 2.0, "só o que sobra: 900 − 600 = 300", fontsize=9, color=TEAL, va="center")
    ax.text(6.75, 0.9, "recuperação de 100%", fontsize=9, color=AZUL, va="center"); ax.text(6.75, 3.1, "recuperação de 350/400 = 87,5%", fontsize=9, color=LAR, va="center")
    salvar(fig, PASTA, "p3_subordinacao_estrutural")

def securitizacao():
    fig, ax = tela(7.6, 3.7, 10.4, 5.2)
    caixa(ax, 0.2, 2.1, 2.1, 1.0, "Devedores\n(financiados)", CINZA, "#f9fafb"); caixa(ax, 3.0, 2.1, 2.1, 1.0, "Originador\ne vendedor", AZUL, "#eff6ff")
    caixa(ax, 5.8, 2.1, 2.1, 1.0, "SPE\n(emissora)"); caixa(ax, 8.6, 3.3, 1.6, 0.75, "Sênior", VERDE, "#ecfdf5"); caixa(ax, 8.6, 2.25, 1.6, 0.75, "Mezanino", AMB, "#fffbeb"); caixa(ax, 8.6, 1.2, 1.6, 0.75, "Residual", LAR, "#fff7ed")
    caixa(ax, 5.8, 4.2, 2.1, 0.75, "Agente fiduciário", ROXO, "#f5f3ff"); caixa(ax, 3.0, 0.3, 2.1, 0.75, "Servicer (cobrança)", ROXO, "#f5f3ff", 8.5)
    seta(ax, (3.0, 2.75), (2.35, 2.75)); ax.text(2.67, 2.9, "crédito", fontsize=7.5, ha="center", color=CINZA)
    seta(ax, (5.15, 2.75), (5.75, 2.75)); ax.text(5.45, 3.2, "venda\nefetiva", fontsize=7.5, ha="center", color=CINZA)
    seta(ax, (5.75, 2.4), (5.15, 2.4)); ax.text(5.45, 2.08, "caixa", fontsize=7.5, ha="center", color=CINZA)
    for y in (3.67, 2.62, 1.57): seta(ax, (7.95, 2.6), (8.55, y))
    seta(ax, (6.85, 4.15), (6.85, 3.15), ROXO); ax.text(6.95, 3.65, "fiscaliza", fontsize=7.5, color=ROXO, va="center")
    seta(ax, (1.25, 2.05), (2.95, 0.68), rad=0.2); ax.text(1.15, 0.95, "parcelas", fontsize=7.5, color=CINZA, ha="center")
    seta(ax, (5.15, 0.68), (6.85, 2.05), rad=0.2); ax.text(6.95, 0.95, "repasse", fontsize=7.5, color=CINZA, ha="center")
    salvar(fig, PASTA, "p3_securitizacao_partes")

def bullets():
    fig, ax = plt.subplots(figsize=(7.4, 2.6))
    ax.plot([5, 5], [0, 2.95], color=ESC, ls="--", lw=1.2); ax.text(5, 3.05, "vencimento previsto, sem pagamento", ha="center", fontsize=8.5, color=ESC)
    ax.barh(2.4, 5, 0.42, color=TEAL); ax.barh(1.4, 5, 0.42, color=TEAL); ax.barh(1.4, 1, 0.42, left=5, color=AMB); ax.barh(0.4, 5, 0.42, color=TEAL); ax.barh(0.4, 4, 0.42, left=5, color=AZUL)
    ax.text(5.15, 2.4, "default imediato; conjunto pode ser vendido às pressas", va="center", fontsize=8.5, color=LAR)
    ax.text(6.15, 1.4, "até a data estendida (em geral, 1 ano)", va="center", fontsize=8.5, color="#b45309")
    ax.text(5.15, 0.4, "amortiza conforme o caixa do conjunto", va="center", fontsize=8.5, color="white")
    ax.set_yticks([2.4, 1.4, 0.4], ["Hard bullet", "Soft bullet", "Conditional\npass-through"]); ax.set_xticks(range(0, 11)); ax.set_xlim(0, 10); ax.set_ylim(0, 3.3)
    ax.grid(False); ax.set_xlabel("Anos desde a emissão"); salvar(fig, PASTA, "p3_covered_bonds")

def prepagamento():
    fig, ax = plt.subplots(figsize=(6.6, 3.0)); m = np.arange(1, 358) / 12
    for c, cor in ((0.0, CINZA), (0.06, TEAL), (0.20, LAR)):
        a, b = fluxo(c); ax.plot(m, a + b, color=cor)
    ax.text(3.0, 3.0, "CPR de 20%", color=LAR, fontsize=9); ax.text(10.6, 0.92, "CPR de 6%", color=TEAL, fontsize=9); ax.text(19.5, 1.12, "sem pré-pagamento", color=CINZA, fontsize=9)
    ax.set_xlabel("Anos"); ax.set_ylabel("Principal pago no mês ($ milhões)"); ax.yaxis.set_major_formatter(F(1)); ax.set_ylim(0, 4); ax.set_xlim(0, 30)
    salvar(fig, PASTA, "p3_prepagamento")

def cmo():
    fig, axs = plt.subplots(1, 2, figsize=(7.8, 3.0)); m = np.arange(1, 358) / 12
    p = sum(fluxo(0.09)); lim = [100, 160, 200]; ac = np.concatenate([[0], np.cumsum(p)]); ini = 0
    for l, cor, n in zip(lim, (TEAL, AMB, AZUL), "ABC"):
        x = np.clip(ac[1:], ini, l) - np.clip(ac[:-1], ini, l); ax = axs[0]; ax.fill_between(m, 0, x, color=cor, lw=0, step="mid")
        ax.text({"A": 2.2, "B": 9.0, "C": 17.5}[n], {"A": 0.5, "B": 0.25, "C": 0.09}[n], n, color="white", fontsize=11, ha="center", fontweight="bold"); ini = l
    titulo(axs[0], "CMO sequencial"); axs[0].set_ylabel("Principal pago no mês ($ milhões)")
    pac = np.minimum(sum(fluxo(0.05)), sum(fluxo(0.15))); tot = sum(fluxo(0.10)); pc = np.minimum(pac, tot)
    axs[1].fill_between(m, 0, pc, color=TEAL, lw=0); axs[1].fill_between(m, pc, np.maximum(tot, pc), color=LAR, lw=0)
    axs[1].text(3.2, 0.5, "PAC", color="white", fontsize=11, ha="center", fontweight="bold"); axs[1].annotate("suporte", (4.5, 1.2), (9.5, 1.65), color=LAR, fontsize=10, arrowprops=dict(arrowstyle="-", color=LAR)); titulo(axs[1], "CMO com PAC e suporte")
    for ax in axs: ax.set_xlabel("Anos"); ax.set_xlim(0, 30); ax.set_ylim(0, 2.2); ax.yaxis.set_major_formatter(F(1))
    fig.tight_layout(w_pad=2); salvar(fig, PASTA, "p3_cmo")

if __name__ == "__main__":
    for f in (spreads, estrutural, securitizacao, bullets, prepagamento, cmo): f()
