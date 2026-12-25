import re, os, typst

import os
D = os.path.dirname(os.path.abspath(__file__)) + "/"
OLD = open(D + "base.typ", encoding="utf-8").read()


def rep1(txt, a, b):
    assert txt.count(a) == 1, a[:70]
    return txt.replace(a, b, 1)


# ---------------------------------------------------------------- preâmbulo
cut = OLD.index("#pagebreak()\n#outline")
PRE = OLD[:cut]

PRE = rep1(PRE, "margin: (top: 2.7cm, bottom: 2.7cm, left: 2.5cm, right: 2.5cm)",
           "margin: (top: 2.6cm, bottom: 2.5cm, left: 2.4cm, right: 2.4cm)")
PRE = rep1(PRE, "size: 11.5pt,\n  lang", "size: 11pt,\n  lang")
PRE = rep1(PRE, "      Mercado Financeiro e Investimentos\n      #h(1fr)\n      Obra de Referência",
           "      #let hs = query(selector(heading.where(level: 1)).before(here()))\n"
           "      #if hs.len() > 0 [#hs.last().body] else [Mercado Financeiro e Investimentos]\n"
           "      #h(1fr)\n      Mercado Financeiro e Investimentos")
PRE = rep1(PRE, "#show heading.where(level: 1): it => {\n  pagebreak(weak: true)",
           "#show heading.where(level: 1): it => if it.has(\"label\") and it.label == <parte> {\n"
           "  pagebreak(weak: true)\n  set page(header: none)\n  v(4.5cm)\n"
           "  align(center, block(width: 88%, stroke: (y: 2.2pt + rgb(\"#1B365D\")), inset: (y: 22pt))[\n"
           "    #set par(justify: false)\n"
           "    #text(size: 27pt, weight: \"bold\", fill: rgb(\"#1B365D\"), it.body)\n"
           "  ])\n  pagebreak(weak: true)\n} else {\n  pagebreak(weak: true)")

OBJ = r'''
#let objetivos(..itens) = block(
  width: 100%, fill: rgb("#EBF8FF"), stroke: (left: 3pt + rgb("#3182CE")),
  inset: (x: 10pt, y: 8pt), radius: (right: 3pt),
)[
  #text(weight: "bold", fill: rgb("#2A4365"), size: 10pt)[Objetivos de aprendizagem]
  #v(0.15em)
  #set text(size: 10pt)
  #set par(justify: false)
  #for it in itens.pos() [ • #it \ ]
]
'''
PRE = rep1(PRE, "\n// Capa", OBJ + "\n// Capa")

# ---------------------------------------------------------------- capítulos antigos
heads = [(m.start(), m.group(1).strip()) for m in re.finditer(r"^= (.+)$", OLD, re.M)]
OLDCH = {}
for i, (pos, title) in enumerate(heads):
    end = heads[i + 1][0] if i + 1 < len(heads) else len(OLD)
    OLDCH[title] = OLD[pos:end]


def mathfix(t):
    NUM = r"\d+(?:\.\d+)*,\d+"

    def _m(m):
        x = m.group(1).replace('\\$', '$')
        x = re.sub(r'(?<!")(' + NUM + r')(?!")', r'"\1"', x)
        return "$" + x + "$"

    return re.sub(r"(?<!\\)\$(.+?)(?<!\\)\$", _m, t, flags=re.S)



EXTRA_OLD = {
    "Renda Fixa": "extra_rf.typ",
    "Renda Variável": "extra_rv.typ",
    "Fundos de Investimento e Previdência Privada": "extra_fundos.typ",
    "Tributação, Custos e Declaração de Imposto de Renda": "extra_trib.typ",
}


def old(title):
    t = OLDCH[title]
    if title in EXTRA_OLD:
        M = "\n== Resumo e Leituras Recomendadas"
        ex = mathfix(open(D + "cap/" + EXTRA_OLD[title], encoding="utf-8").read())
        assert t.count(M) == 1, title
        t = t.replace(M, "\n" + ex + M, 1)
    return t


# Crédito e Câmbio: deriva do antigo capítulo "Crédito, Câmbio e Derivativos"
cc = old("Crédito, Câmbio e Derivativos (Visão Introdutória)")
a = cc.index("== Introdução aos Derivativos")
head = cc[:a]
b0 = cc.index("=== Câmbio na prática: quem ganha e quem perde")
b1 = cc.index("=== Contratos futuros mais conhecidos no Brasil")
cambio_pratica = cc[b0:b1].replace("=== Câmbio na prática: quem ganha e quem perde", "== Câmbio na Prática: Quem Ganha e Quem Perde", 1)
head = head.replace("= Crédito, Câmbio e Derivativos (Visão Introdutória)", "= Crédito e Câmbio", 1)
head = rep1(head, "as *operações de crédito*, o *mercado de câmbio* e os *derivativos*", "as *operações de crédito* e o *mercado de câmbio*")
tail = r'''
#armadilhas[
  1. Confundir garantia real (lastreada em bem ou recebível específico) com garantia fidejussória (aval ou fiança).
  2. Comparar financiamentos pela parcela e não pelo CET.
  3. Ignorar o risco cambial de dívidas em moeda estrangeira sem proteção.
  4. Confundir dólar comercial com dólar turismo na hora de comparar custos.
]

#checklist[
  - Spread bancário é a diferença entre o custo de captação e a taxa do empréstimo; garantias reais e fidejussórias mitigam o risco.
  - O câmbio afeta de modo oposto exportadores, importadores e devedores em moeda estrangeira.
  - Instrumentos de proteção (futuros, termo, opções e swaps) são tratados no capítulo de Derivativos.
]
'''
CRED_CAMBIO = head + "\n" + cambio_pratica + tail

# referências cruzadas antigas
def fix_refs(t):
    for a, b in [
        ("O Capítulo 6 introduziu DRE, balanço e DFC.", "O capítulo de leitura básica de empresas introduziu DRE, balanço e DFC."),
        ("*payback* (Capítulo 8)", "*payback* (capítulo de Economia, Juros e Matemática Financeira)"),
        ("Com os dados do exemplo do Capítulo 6", "Com os dados do exemplo do capítulo de leitura básica de empresas"),
        ("(ver Capítulo de Matemática Financeira Aplicada)", "(ver o capítulo de Economia, Juros e Matemática Financeira)"),
        ("(Capítulo de Fundos e Previdência)", "(capítulo de Fundos e Previdência)"),
        ("*Capítulo completo (piloto).*", "*Capítulo completo.*"),
        ('(dividendos tratados como isentos nas regras vigentes na data do estudo; confira a regra atual)', '(os dividendos de R\\$ 1.200 ficam abaixo de R\\$ 50 mil por mês por empresa pagadora e, pela Lei 15.270/2025, não sofrem retenção na fonte; acima desse valor mensal haveria retenção de 10%)'),
        ('[Regra em transição: tributação de valores elevados a partir de 2026 (conferir)], [Verifique a lei vigente]', '[Lei 15.270/2025: retenção de 10% na fonte sobre dividendos pagos por uma mesma empresa a uma mesma pessoa física acima de R\\$ 50 mil por mês, desde jan/2026; regime anual de altas rendas acima de R\\$ 600 mil por ano], [Conferido nas perguntas e respostas da Receita (dez/2025)]'),
        ('[Lei de 2025, a confirmar (por exemplo, Lei 15.270/2025)]', '[Lei 15.270/2025 (conferida na Receita): isenção até R\\$ 5.000 por mês com redutor até R\\$ 7.350, retenção de 10% sobre dividendos acima de R\\$ 50 mil por mês por pagadora e regime anual de altas rendas acima de R\\$ 600 mil]'),
        ('*Dividendos e novas regras:* a tributação de dividendos pode mudar por lei; veja o capítulo de tributação.', '*Dividendos e novas regras:* pela Lei 15.270/2025 (art. 6º-A lido no texto da lei publicado pela Câmara e nas perguntas e respostas da Receita), desde janeiro de 2026 há retenção de 10% sobre lucros e dividendos pagos por uma mesma empresa a uma mesma pessoa física residente acima de R\\$ 50.000 no mês; lucros apurados até 2025 e distribuídos conforme aprovação até 31/12/2025 ficam fora da retenção. A mesma lei cria uma *tributação mínima* para rendimentos anuais acima de R\\$ 600.000, com alíquota que cresce linearmente de 0 a 10% até R\\$ 1.200.000 (e 10% a partir daí), nos termos da própria lei; veja o capítulo de tributação.'),
        ('com regras de isenção que mudam) e eventuais taxas da corretora; confira as vigentes.', 'com regras de isenção que mudam) e eventuais taxas da corretora; confira as vigentes. Conferido na página oficial de tarifas da B3 (nesta sessão): a taxa de custódia é de *0,20% ao ano*, calculada sobre o valor dos títulos, provisionada diariamente a partir de D+1 e deduzida na venda antecipada, no vencimento e a cada pagamento de cupom; para o *Tesouro Selic*, não há cobrança sobre valores de até R\\$ 10.000 por CPF (só sobre o excedente). O *Tesouro Educa+* e o *Tesouro Renda+* têm taxa diferenciada: 0% se mantidos até o vencimento e, no resgate ou recebimento de renda, 0% até 4 e 6 salários mínimos, respectivamente, e 0,10% sobre o excedente. As regras podem mudar; confira a página de tarifas.'),
        ('*Isenções para pessoa física:* LCI, LCA, CRI, CRA', '*Conferência em fontes oficiais (nesta sessão):* a *tabela regressiva de IR* (22,5%, 20%, 17,5% e 15%) foi confirmada na página "Tributação de 2026" da Receita Federal. Na *tabela do IOF*, os dias 1 a 16 (96%, 93%, 90%, 86%, 83%, 80%, 76%, 73%, 70%, 66%, 63%, 60%, 56%, 53%, 50% e 46%) e os dias 21 (30%) e 26 (13%) foram conferidos no Decreto 6.306/2007 e em fonte bancária; sem IOF a partir do 30º dia. A *tabela completa dos 30 dias* foi conferida no Anexo do Decreto 6.306/2007 (texto consolidado publicado pela Câmara dos Deputados) e coincide com a tabela acima; o art. 32 fixa a alíquota de 1% ao dia sobre o valor do resgate, limitada ao rendimento. *Conferido no texto consolidado da Lei 11.033/2004 (Câmara dos Deputados):* o art. 1º traz a tabela regressiva (22,5% até 180 dias, 20% de 181 a 360, 17,5% de 361 a 720 e 15% acima de 720); e o art. 3º isenta, para pessoa física, a remuneração de *letras hipotecárias, CRI e LCI*, de *CDA, WA, CDCA, LCA e CRA* e da *CPR* com liquidação financeira negociada no mercado, além dos *rendimentos de FII e Fiagro* nas condições da lei e dos ganhos em ações e ouro até R\\$ 20.000 de vendas mensais (cada um separadamente). As *debêntures incentivadas* foram conferidas no texto consolidado da *Lei 12.431/2011* (Câmara dos Deputados): pelo art. 2º, rendimentos de debêntures emitidas por sociedade de propósito específico ou por concessionária e afins, para projetos prioritários de infraestrutura ou de pesquisa, desenvolvimento e inovação, têm IR exclusivamente na fonte à alíquota de *0% para pessoa física* e *15% para pessoa jurídica* (lucro real, presumido ou arbitrado, isenta ou Simples), aplicando-se aos ativos emitidos entre a regulamentação e *31/12/2030* e que atendam aos requisitos do art. 1º (remuneração prefixada ou vinculada a índice de preço ou à TR, prazo médio ponderado superior a 4 anos, vedação de recompra nos dois primeiros anos, entre outros). A isenção da *poupança* está em outra lei, não lida. Para *cotas de fundos*, o IOF segue regra própria (0,5% ao dia sobre o valor do resgate durante a carência para crédito dos rendimentos).\n\n*Isenções para pessoa física:* LCI, LCA, CRI, CRA'),
        ('[Brasil, 2025], [Uma medida provisória (MP 1.303/2025) propôs tributar de forma mais uniforme LCI, LCA, FIIs e outros e perdeu a vigência sem ser votada]', '[Brasil, 2025], [Uma medida provisória (MP 1.303/2025) propôs tributar de forma mais uniforme LCI, LCA, FIIs e outros e perdeu a vigência em 8/10/2025, sem votação (registro do Congresso Nacional: prazo esgotado, art. 62, §§ 7º e 11, da Constituição); a isenção foi mantida até a Lei 15.588/2026, descrita abaixo]'),
        ("há *dividendo mínimo obrigatório* (em geral 25% do lucro líquido ajustado, se o estatuto não dispuser de outra forma)", "há *dividendo obrigatório* (a parcela fixada no estatuto; se o estatuto for omisso, *50%* do lucro líquido ajustado, e, quando a assembleia introduz a regra, o piso é de *25%*, conforme o art. 202; a lei admite não pagar no exercício em que o dividendo for incompatível com a situação financeira)"),
        ('- *Limite:* até *R\\$ 250 mil por CPF ou CNPJ e por conglomerado financeiro*, e um *teto global de R\\$ 1 milhão* por pessoa a cada 4 anos, somando todas as instituições.', '- *Limite:* até *R\\$ 250 mil por CPF ou CNPJ e por conglomerado financeiro*, e um *teto global de R\\$ 1 milhão* por pessoa a cada 4 anos, somando todas as instituições.\n- *Conferência em fonte oficial (site do FGC: páginas "Sobre a garantia" e "Perguntas frequentes", consultadas nesta sessão):* *confirmados* o limite de *R\\$ 250 mil por CPF ou CNPJ, por instituição ou conglomerado financeiro*, o *teto de R\\$ 1 milhão em um período de quatro anos* (válido para aplicações a partir de 22/12/2017) e a lista de produtos *garantidos* (conta corrente e poupança, CDB, RDB, LCI, LCA, LCD, LH, *letras de câmbio*, além de operações compromissadas com títulos emitidos por empresa ligada após 8/3/2012) e *não garantidos* (Tesouro Direto e títulos públicos, títulos de capitalização, *LIG*, *LI*, *LF*, fundos de renda fixa, depósitos no exterior e judiciais, *debêntures*, *CRI* e *CRA*).'),
    ]:
        t = t.replace(a, b)
    t = re.sub(r"\s*\(Caps?\. [^)]*\)", "", t)
    return t


# apêndice
APEN = old("Fórmulas e Glossário")
APEN = APEN.replace("= Fórmulas e Glossário", "#heading(level: 1, numbering: none)[Apêndice — Fórmulas e Glossário]", 1)
APEN = re.sub(r"^===\s+(.+)$", r"#heading(level: 3, numbering: none)[\1]", APEN, flags=re.M)
APEN = re.sub(r"^==\s+(.+)$", r"#heading(level: 2, numbering: none)[\1]", APEN, flags=re.M)

# ---------------------------------------------------------------- capítulos novos
def new(fname):
    return mathfix(open(D + "cap/" + fname, encoding="utf-8").read())


def parte(titulo):
    return f"\n#heading(level: 1, numbering: none)[{titulo}] <parte>\n"


# ---------------------------------------------------------------- ordem do livro
ORDER = [
    ("parte", "Parte I — Bases Econômicas, Financeiras e Institucionais"),
    ("new", "c01_economia_juros.typ"),
    ("new", "c02_macro.typ"),
    ("new", "c02b_microeconomia.typ"),
    ("new", "c03_sfn.typ"),
    ("parte", "Parte II — Produtos e Mercados"),
    ("old", "Renda Fixa"),
    ("new", "c05_rf_avancada.typ"),
    ("old", "Renda Variável"),
    ("old", "Fundos de Investimento e Previdência Privada"),
    ("new", "c08_derivativos.typ"),
    ("new", "c09_bancos_credito.typ"),
    ("new", "c10_cambio.typ"),
    ("new", "c11_imoveis_commodities.typ"),
    ("new", "c11b_seguros_atuaria.typ"),
    ("new", "c12_exterior_cripto.typ"),
    ("parte", "Parte III — Análise, Risco e Decisão de Investimento"),
    ("new", "c13_contabilidade.typ"),
    ("new", "c14_valuation.typ"),
    ("new", "c15_financas_corporativas.typ"),
    ("new", "c16_estatistica_riscos.typ"),
    ("new", "c17_carteira.typ"),
    ("new", "c18_microestrutura.typ"),
    ("new", "c19_analise_tecnica.typ"),
    ("parte", "Parte IV — Prática: Tributação, Planejamento e Regulação"),
    ("old", "Tributação, Custos e Declaração de Imposto de Renda"),
    ("new", "c20_planejamento.typ"),
    ("new", "c21b_direito_societario.typ"),
    ("new", "c21_regulacao.typ"),
    ("new", "c22_historia.typ"),
    ("new", "c23_proximos_passos.typ"),
]

body = []
for kind, val in ORDER:
    if kind == "parte":
        body.append(parte(val))
    elif kind == "new":
        body.append("\n" + new(val) + "\n")
    elif kind == "old":
        body.append("\n" + fix_refs(old(val)) + "\n")
    else:
        body.append("\n" + fix_refs(val) + "\n")

DOC = PRE + '#pagebreak()\n#outline(title: "Sumário", indent: auto, depth: 2)\n' + "".join(body) + "\n" + new("apendice.typ")

open(D + "livro.typ", "w", encoding="utf-8").write(DOC)
typst.compile(D + "livro.typ", output=D + "livro.pdf")
print("ok")
