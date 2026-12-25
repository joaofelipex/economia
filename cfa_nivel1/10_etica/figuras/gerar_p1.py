"""Figuras da parte 1 da apostila de Ética."""
import sys; from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
from matplotlib.patches import Circle
PASTA = Path(__file__).resolve().parent
T = {"ha": "center", "va": "center", "fontsize": 9, "color": "#1f2937"}

def tela(w, h, x, y):
    fig, ax = plt.subplots(figsize=(w, h)); ax.set_xlim(0, x); ax.set_ylim(0, y); ax.axis("off"); ax.set_aspect("equal"); return fig, ax

fig, ax = tela(7.4, 3.7, 12, 6)
ax.add_patch(Circle((4.4, 3), 2.55, fc=AZUL, alpha=0.13, ec=AZUL, lw=1.5)); ax.add_patch(Circle((7.6, 3), 2.55, fc=TEAL, alpha=0.16, ec=TEAL, lw=1.5))
ax.text(3.3, 5.75, "Conduta legal", ha="center", fontsize=11, **{k: v for k, v in TIT.items() if k != "color"}, color=AZUL)
ax.text(8.7, 5.75, "Conduta ética", ha="center", fontsize=11, **{k: v for k, v in TIT.items() if k != "color"}, color=TEAL)
ax.text(3.35, 3, "Legal, mas\nantiética\n\nomitir uma comissão\nque a norma local\nnão manda informar", **T)
ax.text(6, 3, "Legal e ética\n\ninformar custos\ne riscos com\nclareza", **T)
ax.text(8.65, 3, "Ética, mas\nilegal\n\ndesobedecer a uma\nlei injusta por\nconsciência", **T)
ax.text(11.1, 0.5, "Fora dos dois:\nfraude", **{**T, "color": CINZA})
salvar(fig, PASTA, "etica_lei")

fig, ax = tela(7.8, 4.1, 15.6, 8.2)
def cx(x, y, w, h, t, c=TEAL, f="#f1f4f9", tam=8.6): caixa(ax, x, y, w, h, t, c, f, tam)
def rot(x, y, t, **k): ax.text(x, y, t, ha=k.pop("ha", "center"), va="center", fontsize=8.6, color="#4b5563", style="italic", **k)
cx(0.1, 6.3, 3.6, 1.6, "Origem\nautodeclaração,\nreclamação, notícia,\nprova", tam=8)
cx(4.7, 6.3, 3.1, 1.6, "Investigação\npela equipe de\nconduta")
cx(9.6, 7.15, 5.6, 0.85, "Encerramento sem sanção", CINZA, "#f9fafb")
cx(9.6, 6.1, 5.6, 0.85, "Carta de advertência", CINZA, "#f9fafb")
cx(4.7, 3.5, 3.1, 1.6, "Acusação e\nsanção proposta", AMB, "#fffbeb")
cx(0.1, 0.3, 6.0, 1.9, "Painel de revisão\na conclusão e a sanção são razoáveis?\nsim: sanção confirmada\nnão: o caso volta à equipe", tam=8.2)
cx(7.2, 0.5, 5.0, 1.7, "Painel de audiência\navalia as provas e decide\nse houve violação")
cx(13.1, 0.5, 2.3, 1.7, "Sanção ou\nabsolvição", ESC, "#dde4ef")
seta(ax, (3.75, 7.1), (4.65, 7.1)); seta(ax, (7.85, 7.3), (9.55, 7.55)); seta(ax, (7.85, 6.9), (9.55, 6.55))
seta(ax, (6.25, 6.25), (6.25, 5.15)); seta(ax, (5.5, 3.45), (3.2, 2.27)); seta(ax, (7.0, 3.45), (9.2, 2.27)); seta(ax, (12.25, 1.35), (13.05, 1.35))
rot(6.45, 5.7, "indícios de violação", ha="left"); rot(3.4, 3.05, "aceita", ha="right"); rot(9.0, 3.05, "rejeita", ha="left")
salvar(fig, PASTA, "processo_pcp")

fig, ax = tela(7.8, 4.3, 15.6, 8.6)
cx(0.1, 5.9, 4.4, 2.0, "É relevante?\nmexeria no preço ou na\ndecisão de um investidor\nrazoável", AMB, "#fffbeb")
cx(5.9, 5.9, 4.1, 2.0, "É não pública?\nainda não chegou ao\nmercado em geral", AMB, "#fffbeb")
cx(11.3, 5.9, 4.1, 2.0, "Não negociar\nnem levar outros\na negociar", LAR, "#fff7ed")
cx(0.1, 2.6, 4.4, 1.7, "Pode usar\npeça do mosaico, mesmo\nque não seja pública")
cx(5.9, 2.6, 4.1, 1.7, "Pode usar\ninformação pública")
cx(11.3, 2.6, 4.1, 1.7, "Buscar a divulgação\npela empresa e avisar\na conformidade", ESC, "#dde4ef")
seta(ax, (4.55, 6.9), (5.85, 6.9)); seta(ax, (10.05, 6.9), (11.25, 6.9)); seta(ax, (2.3, 5.85), (2.3, 4.37)); seta(ax, (7.95, 5.85), (7.95, 4.37)); seta(ax, (13.35, 5.85), (13.35, 4.37))
rot(5.2, 7.25, "sim"); rot(10.65, 7.25, "sim"); rot(2.5, 5.1, "não", ha="left"); rot(8.15, 5.1, "não", ha="left")
cx(1.6, 0.25, 12.4, 1.3, "Mosaico\npública + não pública sem relevância + análise própria = conclusão utilizável", TEAL, "#f1f4f9", tam=8.4)
seta(ax, (2.3, 2.55), (3.6, 1.62)); seta(ax, (7.95, 2.55), (7.95, 1.62))
salvar(fig, PASTA, "informacao_relevante")
