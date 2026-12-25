import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent

# 1. EPS diluído em sequência
fig, ax = plt.subplots(figsize=(6.6, 2.9))
n = ["Básico", "+ opções", "+ dívida\nconversível", "+ preferenciais\n(250 ações)", "+ preferenciais\n(210 ações)"]
v = [2.0, 2000/1040, 2090/1140, 2490/1390, 2490/1350]
b = ax.bar(n, v, width=0.58, color=[ESC, TEAL, TEAL, TEAL, "white"], edgecolor=[ESC, TEAL, TEAL, TEAL, LAR], linewidth=1.5)
b[-1].set_hatch("///")
for i, x in enumerate(v): ax.text(i, x + 0.012, pt(x, 3), ha="center", fontsize=9, color=ESC, fontweight="semibold")
ax.axhline(v[2], color=CINZA, lw=1, ls="--"); ax.set_ylim(1.6, 2.1); ax.yaxis.set_major_formatter(F(2))
ax.grid(axis="x", visible=False); ax.set_ylabel("EPS ($), eixo a partir de 1,60"); titulo(ax, "O título só entra se reduzir o EPS já calculado")
ax.text(4, 1.63, "não entra", ha="center", fontsize=8.5, color=LAR, bbox=dict(fc="white", ec="none", pad=1.5))
salvar(fig, PASTA, "eps_sequencia")

# 2. Estrutura do balanço em base comum
fig, axs = plt.subplots(1, 2, figsize=(6.9, 3.5), sharey=True)
dados = [("Ipê Varejo", [("Caixa e aplicações", 8), ("Contas a receber", 5), ("Estoques", 32), ("Outros circulantes", 3), ("Imobilizado", 44), ("Ágio e intangíveis", 8)],
          [("Fornecedores", 26), ("Dívida de curto prazo", 8), ("Outros circulantes", 8), ("Dívida de longo prazo", 25), ("Outros não circulantes", 8), ("Patrimônio líquido", 25)]),
         ("Nuvem Software", [("Caixa e aplicações", 35), ("Contas a receber", 14), ("Outros circulantes", 3), ("Imobilizado", 6), ("Ágio e intangíveis", 40), ("Outros", 2)],
          [("Fornecedores", 5), ("Receita diferida", 20), ("Outros circulantes", 5), ("Dívida de longo prazo", 10), ("Outros não circulantes", 2), ("Patrimônio líquido", 58)])]
cA = {"Caixa e aplicações": "#99f6e4", "Contas a receber": "#5eead4", "Estoques": "#2dd4bf", "Outros circulantes": "#ccfbf1", "Imobilizado": "#fde68a", "Ágio e intangíveis": "#fdba74", "Outros": "#fef3c7"}
cP = {"Fornecedores": "#bfdbfe", "Receita diferida": "#93c5fd", "Dívida de curto prazo": "#c4b5fd", "Outros circulantes": "#dbeafe", "Dívida de longo prazo": "#a78bfa", "Outros não circulantes": "#e9d5ff", "Patrimônio líquido": "#86efac"}
for ax, (nome, a, p) in zip(axs, dados):
    for x, itens, c in ((0, a, cA), (1, p, cP)):
        y = 100
        for k, q in itens:
            ax.bar(x, -q, bottom=y, width=0.94, color=c[k], edgecolor="white", lw=1.2)
            if q >= 5: ax.text(x, y - q / 2, f"{k} {q}%", ha="center", va="center", fontsize=7.4, color="#1f2937")
            y -= q
    ax.set_xticks([0, 1], ["Ativo", "Passivo e patrimônio"]); ax.grid(False); ax.set_ylim(0, 100); ax.set_yticks([]); ax.spines["left"].set_visible(False); titulo(ax, nome)
fig.tight_layout(w_pad=2.2); salvar(fig, PASTA, "balanco_base_comum")

# 3. Ponte do caixa da Aurora
fig, ax = plt.subplots(figsize=(6.9, 3.1))
passos = [("Caixa\ninicial", 80, "t"), ("Clientes", 1170, "v"), ("Fornece-\ndores", -725, "v"), ("Salários\ne outros", -230, "v"), ("Juros e\nimposto", -77, "v"), ("Investi-\nmento", -110, "v"), ("Financia-\nmento", 10, "v"), ("Caixa\nfinal", 118, "t")]
y = 0
for i, (k, q, t) in enumerate(passos):
    if t == "t": ax.bar(i, q, color=ESC, width=0.6); topo = q; y = q
    else:
        ax.bar(i, q, bottom=y, color=TEAL if q > 0 else LAR, width=0.6); topo = max(y, y + q); y += q
    ax.text(i, topo + 18, pt(q).replace("-", "−"), ha="center", fontsize=9, color=ESC, fontweight="semibold")
    if i < len(passos) - 1: ax.plot([i + 0.3, i + 0.7], [y, y], color=CINZA, lw=0.8)
assert y == 118
ax.set_xticks(range(len(passos)), [k for k, *_ in passos]); ax.set_ylim(0, 1380); ax.yaxis.set_major_formatter(F()); ax.grid(axis="x", visible=False); ax.set_ylabel("$ milhões")
titulo(ax, "Aurora: do caixa inicial ao caixa final"); salvar(fig, PASTA, "ponte_caixa")

# 4. FCFF e FCFE: caminhos
fig, ax = plt.subplots(figsize=(6.9, 2.9)); ax.set_xlim(0, 10); ax.set_ylim(0, 4.2); ax.axis("off")
for i, (s, yy) in enumerate((("Lucro líquido 120", 3.45), ("Caixa operacional 138", 2.45), ("EBIT 200", 1.45), ("EBITDA 260", 0.45))):
    caixa(ax, 0.1, yy, 2.5, 0.55, s, cor=AZUL, fundo="#eff6ff", tam=9)
    seta(ax, (2.72, yy + 0.27), (4.25, 1.75 + 0.5 * (yy - 0.45) / 3 + 0.05))
caixa(ax, 4.35, 1.55, 1.9, 0.9, "FCFF\n58", tam=11)
caixa(ax, 7.95, 1.55, 1.9, 0.9, "FCFE\n78", tam=11, cor=AMB, fundo="#fffbeb")
seta(ax, (6.37, 2.0), (7.85, 2.0))
ax.text(7.1, 2.65, "− 30 juros líquidos\n+ 50 dívida líquida", ha="center", va="bottom", fontsize=8.3, color="#374151")
ax.text(8.9, 1.2, "− 50 dividendos\n+ 10 emissão de ações\n= 38 variação do caixa", ha="center", va="top", fontsize=8.3, color="#374151")
salvar(fig, PASTA, "fcff_caminhos")

# 5. Estoques: divisão do custo disponível, custos em alta e em queda
fig, axs = plt.subplots(1, 2, figsize=(6.9, 2.9), sharey=True)
def divide(cam, venda):
    def consome(cs):
        q = venda; g = 0
        for u, c in cs: k = min(u, q); g += k * c; q -= k
        return g
    tot = sum(u * c for u, c in cam); un = sum(u for u, _ in cam)
    return tot, {"FIFO": consome(cam), "Custo\nmédio": venda * tot / un, "LIFO": consome(cam[::-1])}
for ax, cam, s in ((axs[0], [(100, 10), (200, 11), (200, 12), (150, 13)], "Custos subindo de 10 para 13"), (axs[1], [(100, 13), (200, 12), (200, 11), (150, 10)], "Custos caindo de 13 para 10")):
    tot, r = divide(cam, 500)
    for i, (k, g) in enumerate(r.items()):
        ax.bar(i, g, color=TEAL, width=0.6); ax.bar(i, tot - g, bottom=g, color=AMB, width=0.6)
        ax.text(i, g / 2, pt(g), ha="center", va="center", color="white", fontsize=9.5, fontweight="semibold")
        ax.text(i, g + (tot - g) / 2, pt(tot - g), ha="center", va="center", color="#1f2937", fontsize=9.5, fontweight="semibold")
    ax.set_xticks(range(3), list(r)); ax.grid(axis="x", visible=False); ax.set_ylim(0, 8200); ax.yaxis.set_major_formatter(F()); titulo(ax, s)
axs[0].set_ylabel("Custo disponível ($)")
fig.legend(handles=[mpl.patches.Patch(color=TEAL, label="Custo das vendas"), mpl.patches.Patch(color=AMB, label="Estoque final")], loc="lower center", ncol=2, bbox_to_anchor=(0.5, -0.07))
fig.tight_layout(); salvar(fig, PASTA, "estoque_criterios")
