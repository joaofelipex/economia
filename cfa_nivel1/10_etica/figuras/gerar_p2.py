"""Figuras da parte 2 da apostila de Ética (módulos 6 a 10). Uso: python cfa_nivel1/10_etica/figuras/gerar_p2.py"""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from figuras_base import *
PASTA = Path(__file__).resolve().parent

def quadro(w, h, xl, yl):
    fig, ax = plt.subplots(figsize=(w, h)); ax.set_xlim(0, xl); ax.set_ylim(0, yl); ax.axis("off"); return fig, ax

# 1. Linha do tempo da saída do emprego
fig, ax = quadro(8.2, 3.7, 12, 5.4)
fases = [(0.1, "Antes do aviso", AZUL, "#eff6ff", "• procurar emprego\n• constituir empresa,\n  no seu próprio tempo", "• falar da mudança a clientes\n• usar recursos da firma"),
         (4.1, "Do aviso ao último dia", LAR, "#fff7ed", "• informar a saída e o destino,\n  conforme a política da firma", "• promover a nova casa\n• depreciar a atual\n• separar arquivos para levar"),
         (8.1, "Depois do último dia", TEAL, "#f1f4f9", "• usar experiência e habilidades\n• procurar ex-clientes por\n  fontes públicas", "• usar registros da antiga firma\n• descumprir acordo de não\n  solicitação ou não concorrência")]
for x, t, cor, fundo, sim, nao in fases:
    ax.add_patch(FancyBboxPatch((x, 4.55), 3.7, 0.65, boxstyle="round,pad=0.02,rounding_size=0.1", fc=cor, ec=cor))
    ax.text(x + 1.85, 4.87, t, ha="center", va="center", color="white", fontsize=10, fontfamily="Hanken Grotesk", fontweight="semibold")
    ax.add_patch(FancyBboxPatch((x, 0.75), 3.7, 3.55, boxstyle="round,pad=0.02,rounding_size=0.1", fc=fundo, ec=cor, lw=1.1))
    for y, r, corpo, c in ((4.05, "Pode", sim, VERDE), (2.3, "Não pode", nao, "#8c2f39")):
        ax.text(x + 0.18, y, r, va="top", fontsize=9, color=c, fontfamily="Hanken Grotesk", fontweight="semibold")
        ax.text(x + 0.18, y - 0.38, corpo, va="top", fontsize=8.6, color="#1f2937", linespacing=1.3)
ax.annotate("", xy=(11.9, 0.3), xytext=(0.1, 0.3), arrowprops=dict(arrowstyle="-|>", color=CINZA, lw=1.4))
for x, s in ((3.95, "comunicação da saída"), (7.95, "fim do vínculo")):
    ax.plot([x, x], [0.18, 0.42], color=CINZA, lw=1.4); ax.text(x, 0.02, s, ha="center", va="top", fontsize=8.6, color="#374151")
ax.set_ylim(-0.45, 5.4)
salvar(fig, PASTA, "saida_emprego")

# 2. Decisão diante de um possível conflito de interesses
fig, ax = quadro(8.2, 3.5, 12, 5)
caixa(ax, 0.1, 3.7, 3.0, 1.0, "Algo pode afetar minha\nindependência ou meus\ndeveres?", AZUL, "#eff6ff", 8.8)
caixa(ax, 4.5, 3.7, 3.0, 1.0, "É razoavelmente\npossível evitar?", AZUL, "#eff6ff", 8.8)
caixa(ax, 8.9, 3.7, 3.0, 1.0, "Evitar: recusar, vender,\nabster-se, pedir\nsubstituição", VERDE, "#f1f6f4", 8.8)
caixa(ax, 0.1, 1.9, 3.0, 0.8, "Seguir, reavaliando\nse os fatos mudarem", CINZA, "#f9fafb", 8.8)
caixa(ax, 4.5, 1.9, 3.0, 0.8, "Mitigar o que\nfor possível", LAR, "#fff7ed", 8.8)
caixa(ax, 2.9, 0.1, 6.0, 0.95, "Divulgar a empregador, clientes e\npotenciais clientes, com destaque,\nlinguagem simples e informação completa", TEAL, "#f1f4f9", 8.8)
caixa(ax, 9.5, 0.1, 2.4, 0.95, "Atualizar quando\no conflito mudar", TEAL, "#f1f4f9", 8.8)
for p, q, t, tx, ty in (((3.2, 4.2), (4.4, 4.2), "sim", 3.8, 4.33), ((7.6, 4.2), (8.8, 4.2), "sim", 8.2, 4.33), ((1.6, 3.62), (1.6, 2.8), "não", 1.9, 3.15), ((6, 3.62), (6, 2.8), "não", 6.3, 3.15), ((6, 1.82), (6, 1.15), "", 0, 0), ((9.0, 0.58), (9.4, 0.58), "", 0, 0)):
    seta(ax, p, q)
    if t: ax.text(tx, ty, t, ha="center", fontsize=8.6, color="#374151")
ax.set_ylim(0, 4.85)
salvar(fig, PASTA, "decisao_conflito")

# 3. Roteiro de análise de casos
fig, ax = quadro(8.2, 2.1, 12, 2.6)
passos = [("1. Papel", "Quem age,\npara quem e em\nque função?"), ("2. Fatos", "O que foi feito,\nsabido e\ncomunicado?"), ("3. Deveres", "Para com quem:\nmercado, cliente\nou empregador?"),
          ("4. Padrão", "Qual regra\nse aplica a\ncada conduta?"), ("5. Veredicto", "Violou, cumpriu\nou só deixou a\nboa prática?"), ("6. Correção", "O que\ndeveria ter\nsido feito?")]
for i, (a, b) in enumerate(passos):
    x = 0.05 + i * 2.0; cor = [AZUL, AZUL, ROXO, ROXO, TEAL, TEAL][i]
    ax.add_patch(FancyBboxPatch((x, 0.35), 1.72, 1.9, boxstyle="round,pad=0.02,rounding_size=0.08", fc="white", ec=cor, lw=1.3))
    ax.text(x + 0.86, 1.88, a, ha="center", va="center", fontsize=9.6, color=cor, fontfamily="Hanken Grotesk", fontweight="semibold")
    ax.text(x + 0.86, 1.02, b, ha="center", va="center", fontsize=8, color="#1f2937", linespacing=1.3)
    if i < 5: seta(ax, (x + 1.76, 1.3), (x + 1.98, 1.3))
salvar(fig, PASTA, "roteiro_caso")
