"""Gera o índice remissivo (apendice_indice.typ) a partir das páginas do PDF compilado.

Uso: python livro_financas_corporativas/compilar.py  (PDF sem índice atualizado)
     python livro_financas_corporativas/gerar_indice.py
     python livro_financas_corporativas/compilar.py  (de novo, com o índice)
Requer pdftotext (poppler-utils). As páginas contadas são as do corpo dos capítulos e as do Apêndice C (exemplos não, só capítulos).
"""
import re, subprocess, unicodedata
from pathlib import Path
RAIZ = Path(__file__).resolve().parent.parent
PDF = RAIZ / "livro_financas_corporativas.pdf"

TERMOS = {
 "agência (custos de)": [r"custos? de agência", r"conflitos? de agência", r"problema de agência"], "alavancagem financeira": [r"alavancagem financeira", r"\bGAF\b"],
 "alavancagem operacional": [r"alavancagem operacional", r"\bGAO\b"], "Alfa Indústria S\\.A\\.": [r"\balfa\b"], "Altman (Z-score)": [r"altman", r"z-score"],
 "análise de cenários": [r"análise de cenários", r"cenário pessimista"], "análise de sensibilidade": [r"sensibilidade"], "APV (valor presente ajustado)": [r"\bAPV\b", r"valor presente ajustado"],
 "aquisição alavancada (LBO)": [r"\bLBO\b", r"aquisição alavancada"], "arrendamento (CPC 06)": [r"arrendamento"], "assimetria de informação": [r"assimetria de informação", r"informação assimétrica"],
 "balanço patrimonial": [r"balanço patrimonial", r"\bBP\b"], "beta (alavancado e desalavancado)": [r"\bbeta\b"], "bonificação": [r"bonificaç"], "bookbuilding": [r"bookbuilding"],
 "caixa (modelo de Baumol)": [r"baumol"], "caixa (modelo de Miller e Orr)": [r"miller e orr", r"miller-orr"], "canibalização": [r"canibaliza"], "capital de giro": [r"capital de giro"],
 "capital de risco (venture capital)": [r"capital de risco", r"venture capital", r"private equity"], "capital investido": [r"capital investido"], "CAPM": [r"\bCAPM\b"],
 "carga tributária (DuPont)": [r"carga tributária"], "cenários": [r"cenários"], "ciclo financeiro": [r"ciclo financeiro"], "ciclo operacional": [r"ciclo operacional"],
 "competência (regime de)": [r"regime de competência", r"competência"], "conflito entre acionistas e credores": [r"substituição de ativos", r"acionistas e credores"],
 "contabilidade de hedge": [r"contabilidade de hedge", r"hedge accounting"], "controle (benefícios privados do)": [r"benefícios privados"], "convexidade tributária": [r"convexidade tributária"],
 "covenants": [r"covenant", r"cláusulas restritivas"], "CPC (pronunciamentos contábeis)": [r"\bCPC\b"], "cram down": [r"cram down", r"aprovação forçada"],
 "crédito (política de)": [r"política de crédito", r"contas a receber"], "custo anual equivalente (CAE)": [r"\bCAE\b", r"custo anual equivalente"],
 "custo da dívida": [r"custo da dívida", r"custo de dívida"], "custo de capital": [r"custo de capital", r"custo do capital"], "custo do capital próprio": [r"capital próprio"],
 "custos de dificuldades financeiras": [r"dificuldades financeiras"], "custos irrecuperáveis": [r"irrecuperáve", r"afundado"], "debêntures": [r"debênture"],
 "debt overhang (subinvestimento)": [r"debt overhang", r"subinvestimento"], "demonstração dos fluxos de caixa (DFC)": [r"\bDFC\b", r"fluxos? de caixa"],
 "depreciação (escudo fiscal da)": [r"escudo fiscal", r"depreciação"], "derivativos": [r"derivativ"], "desdobramento (split)": [r"desdobramento", r"\bsplit\b"],
 "desconto de duplicatas": [r"duplicatas"], "dificuldades financeiras": [r"dificuldades financeiras"], "direito de preferência": [r"direito de preferência", r"preferência para a subscrição", r"direitos de subscrição"],
 "direito de recesso": [r"recesso"], "diversificação": [r"diversifica"], "dividendo obrigatório": [r"dividendo obrigatório", r"dividendos? mínimo"], "dividendos": [r"dividendos?\b"],
 "DRE (demonstração do resultado)": [r"\bDRE\b"], "DuPont": [r"dupont"], "EBITDA": [r"\bEBITDA\b"], "efeito tesoura": [r"efeito tesoura"], "EVA (valor econômico agregado)": [r"\bEVA\b"],
 "equivalente-certeza": [r"equivalente-certeza"], "escudo fiscal": [r"escudo fiscal"], "estoques (lote econômico)": [r"lote econômico", r"\bEOQ\b"], "estrutura de capital": [r"estrutura de capital"],
 "estrutura-alvo": [r"estrutura-alvo"], "falência": [r"falência"], "FCFE": [r"\bFCFE\b"], "FCFF": [r"\bFCFF\b"], "Fisher (taxa de)": [r"taxa de fisher", r"fisher"],
 "Fleuriet (modelo)": [r"fleuriet"], "fluxo de caixa livre": [r"fluxo de caixa livre", r"caixa livre"], "follow-on": [r"follow-on"], "fusão": [r"\bfusão\b", r"\bfusões\b"],
 "governança corporativa": [r"governança"], "hedge": [r"\bhedge"], "hierarquia de financiamento (pecking order)": [r"pecking order", r"hierarquia de financiamento"], "hubris": [r"hubris"],
 "IL (índice de lucratividade)": [r"índice de lucratividade", r"\bIL\b"], "incorporação": [r"incorporação"], "inflação": [r"inflação"], "IPO (oferta pública inicial)": [r"\bIPO\b", r"oferta pública inicial"],
 "JCP (juros sobre capital próprio)": [r"\bJCP\b"], "juros": [r"\bjuros\b"], "Lei 11\\.101/2005": [r"11\.101"], "Lei 6\\.404/1976 (Lei das S\\.A\\.)": [r"6\.404", r"lei das s\.a"],
 "liquidação": [r"liquidação"], "liquidez": [r"liquidez"], "Lintner (modelo de)": [r"lintner"], "margem de segurança": [r"margem de segurança"], "mercado de controle": [r"mercado de controle"],
 "Modigliani e Miller": [r"modigliani", r"miller"], "Monte Carlo (simulação de)": [r"monte carlo"], "NCG (necessidade de capital de giro)": [r"\bNCG\b", r"necessidade de capital de giro"],
 "necessidade de financiamento externo": [r"financiamento externo", r"\bNFE\b"], "Novo Mercado": [r"novo mercado"], "NOPAT": [r"\bNOPAT\b"], "OPA (oferta pública de aquisição)": [r"\bOPA\b"],
 "opções reais": [r"opç(?:ão|ões) reai", r"opções reais"], "orçamento de caixa": [r"orçamento de caixa"], "orçamento de capital": [r"orçamento de capital"], "ordem de pagamento (falência)": [r"ordem de pagamento", r"art\. 83"],
 "payback": [r"payback"], "payout": [r"payout"], "perda esperada": [r"perda esperada"], "pílula de veneno": [r"pílula de veneno", r"poison pill"], "planejamento financeiro": [r"planejamento financeiro", r"percentual das vendas"],
 "ponto de equilíbrio": [r"ponto de equilíbrio", r"equilíbrio contábil", r"equilíbrio financeiro"], "prazo médio de estocagem (PME)": [r"\bPME\b"], "prazo médio de pagamento (PMP)": [r"\bPMP\b"],
 "prazo médio de recebimento (PMR)": [r"\bPMR\b"], "prêmio de risco": [r"prêmio de risco"], "projetos excludentes": [r"excludente"], "provisão para perdas": [r"provisão"], "racionamento de capital": [r"racionamento"],
 "rating": [r"\brating"], "recompra de ações": [r"recompra"], "recuperação extrajudicial": [r"recuperação extrajudicial"], "recuperação judicial": [r"recuperação judicial"], "reestruturação": [r"reestrutura"],
 "retenção de lucros": [r"retenção", r"lucros retidos"], "risco-país": [r"risco-país"], "ROA": [r"\bROA\b"], "ROE": [r"\bROE\b"], "ROIC": [r"\bROIC\b"], "sinalização": [r"sinaliza"],
 "sinergias": [r"sinergia"], "subprecificação (underpricing)": [r"underpricing", r"subprecifica"], "swap": [r"\bswap"], "tag along": [r"tag along", r"254-A"], "TIR (taxa interna de retorno)": [r"\bTIR\b"],
 "TIR modificada (TIRM)": [r"\bTIRM\b", r"TIR modificada"], "tesouraria": [r"tesouraria"], "trade-off (teoria do)": [r"trade-off"], "valor presente líquido (VPL)": [r"\bVPL\b", r"valor presente líquido"],
 "valor de continuidade e de liquidação": [r"continuidade"], "voto plural": [r"voto plural"], "WACC": [r"\bWACC\b"], "Z-score": [r"z-score"],
}
TERMOS.pop("dificuldades financeiras"); TERMOS.pop("cenários"); TERMOS.pop("inflação"); TERMOS.pop("juros"); TERMOS.pop("liquidação"); TERMOS.pop("Z-score")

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
    ini = next(i for i, t in enumerate(pg) if "O que você vai aprender" in t)
    fimA = next(i for i, t in enumerate(pg) if "Apêndice A — Notação" in t and "Símbolo" in t)
    validas = list(range(ini, fimA))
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
    key = lambda s: unicodedata.normalize("NFKD", s.replace("\\", "")).encode("ascii", "ignore").decode().lower()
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
    (RAIZ / "livro_financas_corporativas" / "apendice_indice.typ").write_text("\n".join(linhas) + "\n", encoding="utf-8")
    print(len(ent), "entradas")

if __name__ == "__main__":
    main()
