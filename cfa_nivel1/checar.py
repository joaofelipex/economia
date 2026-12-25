"""Checagem mecânica de uma apostila. Uso: python cfa_nivel1/checar.py [06 [parte]]"""
import re, sys
from collections import Counter
from pathlib import Path
AQUI = Path(__file__).resolve().parent; sys.path.insert(0, str(AQUI))
from topicos import TOPICOS
def checa(t, so=None):
    num, pasta, titulo, _p, n, ps = t; d = AQUI / pasta; er = []; av = []; tot = Counter()
    ini = ps[so - 2][0] + 1 if so and so > 1 else 1; fim = ps[so - 1][0] if so else n
    nomes = (["abertura"] if so in (None, 1) else []) + [f"modulo_{i:02d}" for i in range(ini, fim + 1)] + [f"dados_p{k}" for k in ([so] if so else range(1, len(ps) + 1))]
    for x in nomes:
        f = d / f"{x}.typ"
        if not f.exists(): er.append(f"falta {f.name}"); continue
        s = f.read_text()
        if not s.startswith('#import "../estilo.typ": *'): er.append(f"{f.name}: primeira linha deve importar o estilo")
        eng = len(re.findall(r"#(?:emph|strong)\[[^\]\n]*\];", s))
        if eng: er.append(f"{f.name}: {eng} ponto e vírgula engolido depois de #emph[...] ou #strong[...]: use \\\\;")
        if re.search(r"\bTODO:|FIXME|XXX|lorem", s): er.append(f"{f.name}: marcador pendente")
        if re.search(r"\bimport numpy|\bdef \w+\(|```", s): er.append(f"{f.name}: código no texto")
        r = Counter(re.findall(r'\br:\s*"([A-Z])"', s)); nq = sum(r.values())
        if set(r) - set("ABC"): er.append(f"{f.name}: resposta fora de A, B, C")
        if x.startswith("modulo"):
            tot += r; pal = len(re.sub(r"[#$\\{}\[\]()]", " ", s).split())
            if nq < 8: er.append(f"{f.name}: {nq} questões (mínimo 8)")
            if not re.search(r"^== Módulo %d ---" % int(x[-2:]), s, re.M): er.append(f"{f.name}: falta o título '== Módulo N --- ...'")
            for c in ("#objetivos[", "#resumo[", "#questoes((", "#exemplo(", "#prova["):
                if c not in s: er.append(f"{f.name}: falta {c}")
            if pal < 2200: av.append(f"{f.name}: curto ({pal} palavras)")
            print(f"  {f.name}: {pal} palavras, {nq} questões {dict(sorted(r.items()))}")
        if x.startswith("dados"):
            q = ps[int(x[-1]) - 1][1]; tot += r
            if nq != q: er.append(f"{f.name}: simulado com {nq} questões, esperado {q}")
            for c in ("#let formulas-itens", "#let glossario-itens", "#let simulado-itens"):
                if c not in s: er.append(f"{f.name}: falta {c}")
            print(f"  {f.name}: {nq} questões {dict(sorted(r.items()))}, {len(re.findall(r'[(]en:', s))} termos")
    m = sum(tot.values())
    if m and max(tot.values()) / m > 0.40: av.append(f"gabarito desequilibrado: {dict(tot)}")
    print(num, titulo, "| erros:", er or "nenhum", "| avisos:", av or "nenhum"); return not er
if __name__ == "__main__":
    a = sys.argv[1:]
    if len(a) == 2: sys.exit(0 if checa(next(t for t in TOPICOS if t[0] == a[0]), int(a[1])) else 1)
    ok = [checa(t) for t in TOPICOS if not a or t[0] == a[0]]; sys.exit(0 if all(ok) else 1)
