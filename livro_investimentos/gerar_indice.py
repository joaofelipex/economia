"""Gera o índice remissivo (apendice_indice.typ) a partir das páginas do PDF compilado.

Uso: python livro_investimentos/gerar_indice.py   (depois recompile; repita até as páginas estabilizarem)
Requer pdftotext (poppler-utils).
"""
import re, subprocess, unicodedata
from pathlib import Path
RAIZ = Path(__file__).resolve().parent.parent
PDF = RAIZ / "livro_investimentos.pdf"

TERMOS = {
 "alavancagem": [r"alavanc"], "alfa de Jensen": [r"alfa de jensen"], "Altman (Z-score)": [r"altman", r"z-score"],
 "anomalias de mercado": [r"anomalia"], "arbitragem": [r"arbitrage"], "APT (arbitragem, precificação)": [r"\bAPT\b"],
 "ativo livre de risco": [r"ativo livre de risco"], "assimetria de informação": [r"assimetria de informa"],
 "atribuição de desempenho (Brinson)": [r"brinson", r"atribuição de desempenho"], "autonomia do Banco Central": [r"autonomia do banco central"],
 "backtesting": [r"backtesting"], "backwardation": [r"backwardation"], "Basileia": [r"basileia"], "benchmark": [r"benchmark"],
 "beneficiário final": [r"beneficiário final"], "beta": [r"\bbeta\b"], "Black-Litterman": [r"black-litterman"], "Black-Scholes": [r"black-scholes"],
 "bootstrapping": [r"bootstrapping"], "B3": [r"\bB3\b"], "CAPM": [r"\bCAPM\b"], "carry": [r"\bcarry\b"], "CDI": [r"\bCDI\b"],
 "CDS (credit default swap)": [r"\bCDS\b", r"credit default swap"], "CET (custo efetivo total)": [r"custo efetivo total", r"\bCET\b"],
 "circuit breaker": [r"circuit breaker"], "come-cotas": [r"come-cotas"], "compensação multilateral": [r"compensação"], "contango": [r"contango"],
 "contraparte central": [r"contraparte central", r"\bCCP\b"], "convexidade": [r"convexidade"], "corrida bancária": [r"corrida"],
 "covariância": [r"covariância"], "CPPI": [r"\bCPPI\b"], "crédito privado": [r"crédito privado"], "curva de juros": [r"curva de juros", r"estrutura a termo"],
 "custódia": [r"custódia"], "debêntures": [r"debênture"], "delta": [r"\bdelta\b"], "derivativos": [r"derivativ"], "desconto comercial (por fora)": [r"desconto comercial", r"por fora"],
 "diversificação": [r"diversifica"], "dividendos": [r"dividendos"], "drawdown": [r"drawdown"], "duration": [r"\bduration\b"], "DV01": [r"\bDV01\b"],
 "efeito disposição": [r"efeito disposição", r"disposição"], "eficiência de mercado": [r"eficiência de mercado", r"mercados eficientes", r"hipótese dos mercados"],
 "equação de Fisher": [r"fisher"], "Expected Shortfall (ES)": [r"expected shortfall"], "FGC": [r"\bFGC\b", r"garantidor de créditos"], "FIDC": [r"\bFIDC\b"],
 "finanças comportamentais": [r"finanças comportamentais"], "fronteira eficiente": [r"fronteira eficiente"], "futuros": [r"\bfuturo"], "GARCH": [r"garch"],
 "gregas (delta, gama, vega, teta)": [r"gregas"], "hedge": [r"\bhedge"], "hipótese conjunta": [r"hipótese conjunta"], "imunização": [r"imuniza"],
 "inflação implícita": [r"inflação implícita"], "informação privilegiada": [r"informação privilegiada", r"insider"], "IOF": [r"\bIOF\b"], "IPCA": [r"\bIPCA\b"],
 "IPS (política de investimento)": [r"política de investimento", r"\bIPS\b"], "JCP (juros sobre capital próprio)": [r"\bJCP\b", r"capital próprio \(JCP"],
 "lavagem de dinheiro": [r"lavagem de dinheiro"], "lei fundamental da gestão ativa": [r"lei fundamental"], "LFT": [r"\bLFT\b"], "liquidação": [r"liquidação"],
 "liquidez": [r"liquidez"], "Linha do Mercado de Capitais (CML)": [r"\bCML\b", r"linha do mercado de capitais"], "Linha do Mercado de Títulos (SML)": [r"\bSML\b", r"linha do mercado de títulos"],
 "LTN": [r"\bLTN\b"], "marcação a mercado": [r"marcação a mercado"], "margem (garantia)": [r"margem inicial", r"chamada de margem", r"margens"],
 "Markowitz": [r"markowitz"], "meta de inflação": [r"meta de inflação", r"metas para a inflação", r"meta contínua"], "Modigliani-Miller": [r"modigliani-miller", r"modigliani e miller"],
 "momentum": [r"\bmomentum\b"], "múltiplos (valuation relativo)": [r"múltiplos"], "Nelson-Siegel": [r"nelson-siegel", r"nelson e siegel"], "NTN-B": [r"NTN-B"], "NTN-F": [r"NTN-F"],
 "opções": [r"\bopções\b", r"\bopção\b"], "paridade put-call": [r"paridade put-call"], "paridade coberta de juros": [r"paridade coberta"], "PGBL e VGBL": [r"\bPGBL\b", r"\bVGBL\b"],
 "Pix": [r"\bpix\b"], "PLD/FTP": [r"\bPLD"], "política monetária": [r"política monetária"], "prêmio de risco": [r"prêmio de risco"], "Price (sistema francês)": [r"sistema price", r"\bprice\b"],
 "probabilidade de inadimplência (PD)": [r"\bPD\b", r"inadimplência"], "probabilidade neutra ao risco": [r"neutra ao risco"], "rating": [r"\brating"],
 "rebalanceamento": [r"rebalance"], "recuperação judicial": [r"recuperação judicial"], "regra de Taylor": [r"taylor"], "renda fixa": [r"renda fixa"],
 "retorno ponderado pelo tempo (TWR)": [r"\bTWR\b", r"ponderado pelo tempo"], "risco de base": [r"risco de base"], "risco de crédito": [r"risco de crédito"],
 "risco de liquidez": [r"risco de liquidez"], "risco moral": [r"risco moral"], "risco operacional": [r"risco operacional"], "risco sistemático": [r"risco sistemático"],
 "SAC (amortização constante)": [r"\bSAC\b"], "seleção adversa": [r"seleção adversa"], "Selic": [r"\bselic\b"], "Sharpe (índice de)": [r"sharpe"], "spread de crédito": [r"spread de crédito", r"spreads"],
 "suitability": [r"suitability"], "swap": [r"\bswap"], "teoria do prospecto": [r"prospecto"], "TIR (taxa interna de retorno)": [r"\bTIR\b"], "títulos públicos": [r"títulos públicos"],
 "trilema": [r"trilema"], "utilidade esperada": [r"utilidade esperada"], "valor presente líquido (VPL)": [r"\bVPL\b", r"valor presente líquido"], "valor terminal": [r"valor terminal"],
 "VaR (Value at Risk)": [r"\bVaR\b", r"value at risk"], "Vasicek": [r"vasicek"], "volatilidade": [r"volatilidade"], "WACC": [r"\bWACC\b"], "wealth management (gestão patrimonial)": [r"gestão patrimonial", r"wealth"],
 "yield": [r"\byield\b"], "Z-spread/spread (renda fixa)": [r"\bz-spread\b"],
}
TERMOS.pop("Z-spread/spread (renda fixa)")

def paginas():
    n = int(re.search(r"Pages:\s+(\d+)", subprocess.run(["pdfinfo", str(PDF)], capture_output=True, text=True).stdout).group(1))
    out = []
    for p in range(1, n + 1):
        t = subprocess.run(["pdftotext", "-f", str(p), "-l", str(p), str(PDF), "-"], capture_output=True, text=True).stdout
        t = re.sub(r"-\n(?=[a-zà-ÿ])", "", t); t = re.sub(r"\s+", " ", t)
        out.append(t)
    return out

def main():
    pg = paginas()
    ini = next(i for i, t in enumerate(pg) if "O que você vai aprender" in t)         # primeiro capítulo
    fimA = next(i for i, t in enumerate(pg) if "Apêndice A — Notação" in t and "Símbolo" in t)
    iniE = next(i for i, t in enumerate(pg) if "Apêndice E — Estudos de caso" in t)
    fimE = next((i for i, t in enumerate(pg) if "Apêndice G — Índice" in t), len(pg))
    validas = list(range(ini, fimA)) + list(range(iniE, fimE))
    ent = []
    for termo, pats in TERMOS.items():
        cont = {}
        for i in validas:
            c = sum(len(re.findall(p, pg[i], flags=re.I)) for p in pats)
            if c: cont[i + 1] = c
        tot = sum(cont.values())
        if tot == 0: continue
        lim = 1 if tot <= 30 else (2 if tot <= 80 else 3)
        sel = {p: c for p, c in cont.items() if c >= lim} or dict(sorted(cont.items(), key=lambda x: -x[1])[:3])
        top = sorted(sorted(sel.items(), key=lambda x: -x[1])[:8])
        ent.append((termo, [p for p, _ in top]))
    key = lambda s: unicodedata.normalize("NFKD", s).encode("ascii", "ignore").decode().lower()
    ent.sort(key=lambda e: key(e[0]))
    linhas = ["#import \"estilo.typ\": *", "", "== Apêndice G --- Índice remissivo", "",
              "Os números indicam as páginas em que o termo é tratado ou usado de forma relevante (as ocorrências mais frequentes de cada termo).", "",
              "#set par(justify: false, leading: 0.55em, spacing: 0.5em, hanging-indent: 1.2em)", "#set text(size: 9.5pt)", "#columns(2, gutter: 16pt)["]
    letra = ""
    for termo, ps in ent:
        l = key(termo)[0].upper()
        if l != letra:
            letra = l; linhas.append(f"#v(0.4em)\n#text(font: fonte-titulo, weight: \"bold\", fill: cor-primaria)[{l}]\n")
        t = termo.replace("&", "\\&").replace("#", "\\#")
        linhas.append(f"#strong[{t}] #h(0.4em) {', '.join(map(str, ps))}\n")
    linhas.append("]")
    (RAIZ / "livro_investimentos" / "apendice_indice.typ").write_text("\n".join(linhas) + "\n", encoding="utf-8")
    print(len(ent), "entradas")

if __name__ == "__main__":
    main()
