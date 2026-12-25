"""Compila as apostilas CFA Nível I.

Uso (raiz do repositório):
    python cfa_nivel1/compilar.py 06          uma apostila (só os arquivos que já existem)
    python cfa_nivel1/compilar.py 06 2        prova só da parte 2 (gera _prova_06_p2.pdf)
    python cfa_nivel1/compilar.py 06 2 cego   a mesma prova sem os gabaritos, para o revisor resolver as questões
    python cfa_nivel1/compilar.py simulado    o simulado
    python cfa_nivel1/compilar.py completo    o volume único
    python cfa_nivel1/compilar.py tudo        todas, em paralelo
Requer: pip install typst
"""
import sys
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
import typst
AQUI = Path(__file__).resolve().parent; RAIZ = AQUI.parent
sys.path.insert(0, str(AQUI))
from topicos import TOPICOS

def partes(t): return [k for k in range(1, len(t[5]) + 1) if (AQUI / t[1] / f"dados_p{k}.typ").exists()]

def dados(ts):
    """Importa os dados das partes e devolve (imports, expressão das fórmulas, expressão do glossário)."""
    imp, f, g = [], [], []
    for t in ts:
        for k in partes(t):
            imp.append(f'#import "{t[1]}/dados_p{k}.typ" as d{t[0]}{k}')
            f.append(f"d{t[0]}{k}.formulas-itens"); g.append(f"d{t[0]}{k}.glossario-itens")
    return "\n".join(imp), " + ".join(f), " + ".join(g)

def corpo(t, com_glossario=True):
    d = AQUI / t[1]; imp, f, g = dados([t])
    s = "\n".join(f'#include "{t[1]}/{x}.typ"' for x in ["abertura"] + [f"modulo_{i:02d}" for i in range(1, t[4] + 1)] if (d / f"{x}.typ").exists())
    if f: s += f"\n{imp}\n#formulario({f})\n" + (f"#glossario({g})\n" if com_glossario else "")
    return s

def compila(fonte, nome, saida, cego=False):
    arq = AQUI / f"_{nome}.typ"; arq.write_text(fonte)
    try:
        typst.compile(str(arq), output=str(saida), root=str(RAIZ), sys_inputs={"cego": "sim"} if cego else {}, font_paths=[str(RAIZ / "livro_investimentos" / "fontes")])
    finally:
        arq.unlink()
    return str(saida)

def apostila(t):
    num, pasta, titulo, peso, n = t[:5]
    f = f'''#import "modelo.typ": *
#show: livro.with(titulo: "{titulo}", sub: "{n} módulos · peso de {peso} na prova de 2027", etiqueta: "CFA NÍVEL I · APOSTILA {num}", rodape: "CFA Nível I · {titulo}")
{corpo(t)}
'''
    return compila(f, pasta, AQUI / f"apostila_{pasta}.pdf")

def parte(t, k, cego=False):
    """Só os módulos e dados da parte k (para conferir o próprio trabalho sem depender dos outros)."""
    ini = t[5][k - 2][0] + 1 if k > 1 else 1; fim = t[5][k - 1][0]; d = AQUI / t[1]
    s = "\n".join(f'#include "{t[1]}/modulo_{i:02d}.typ"' for i in range(ini, fim + 1) if (d / f"modulo_{i:02d}.typ").exists())
    if (d / f"dados_p{k}.typ").exists():
        s += f'\n#import "{t[1]}/dados_p{k}.typ": *\n#formulario(formulas-itens)\n#glossario(glossario-itens)\n== Simulado\n#prova-enunciados(simulado-itens)\n#prova-gabarito(simulado-itens)\n'
    if k == 1 and (d / "abertura.typ").exists(): s = f'#include "{t[1]}/abertura.typ"\n' + s
    f = f'''#import "modelo.typ": *
#show: livro.with(titulo: "{t[2]}", sub: "Prova da parte {k}", etiqueta: "PROVA", rodape: "{t[2]}, parte {k}")
{s}
'''
    x = "_cego" if cego else ""
    return compila(f, f"{t[1]}_p{k}{x}", AQUI / f"_prova_{t[0]}_p{k}{x}.pdf", cego)

def simulado():
    f = '''#import "modelo.typ": *
#show: livro.with(titulo: "Simulado Completo", sub: "180 questões em inglês, no formato da prova, com gabarito comentado em português", etiqueta: "CFA NÍVEL I · APOSTILA 11", rodape: "CFA Nível I · Simulado")
#include "simulado.typ"
'''
    return compila(f, "simulado", AQUI / "apostila_11_simulado.pdf")

def completo():
    f = '''#import "modelo.typ": *
#show: livro.with(titulo: "CFA Nível I: Curso Completo", sub: "Dez assuntos, 102 módulos e simulado, conforme o programa de 2027", etiqueta: "LIVRO-TEXTO · PRIMEIRA EDIÇÃO", rodape: "CFA Nível I · Curso Completo")
#include "prefacio.typ"
''' + "\n".join(corpo(t, False) for t in TOPICOS) + '\n#include "simulado.typ"\n= Glossário geral\nReúne os termos das dez apostilas, em ordem alfabética do inglês.\n' + "#glossario(" + " + ".join(f"d{t[0]}{k}.glossario-itens" for t in TOPICOS for k in partes(t)) + ", titulo: false)\n"
    return compila(f, "completo", RAIZ / "cfa_nivel1_completo.pdf")

if __name__ == "__main__":
    a = sys.argv[1] if len(sys.argv) > 1 else "tudo"
    if a == "simulado": print(simulado())
    elif a == "completo": print(completo())
    elif a == "tudo":
        with ProcessPoolExecutor(4) as ex:
            fs = [ex.submit(completo), ex.submit(simulado)] + [ex.submit(apostila, t) for t in TOPICOS]
            for x in fs: print(x.result())
    elif len(sys.argv) > 2: print(parte(next(t for t in TOPICOS if t[0] == a), int(sys.argv[2]), "cego" in sys.argv))
    else: print(apostila(next(t for t in TOPICOS if t[0] == a)))
