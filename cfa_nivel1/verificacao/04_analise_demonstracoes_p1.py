"""Confere os números da apostila 04, parte 1 (módulos 1 a 6 e simulado)."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
from base import confere, fim

def igual(rot, calc, pub): confere(rot, calc, pub, 1e-6)
def eps_dil(num, sh, titulos):
    "titulos: (acréscimo do numerador, novas ações). Aplica a regra sequencial e devolve o EPS diluído."
    e = num / sh
    for a, n in sorted(titulos, key=lambda x: x[0] / x[1]):
        if a / n >= e: break
        num += a; sh += n; e = num / sh
    return e
def novas(op, k, p): return op - op * k / p
def pv(fluxos, i): return sum(f / (1 + i) ** t for t, f in enumerate(fluxos, 1))
def consome(camadas, q):
    "custo de q unidades, consumindo as camadas na ordem dada"
    g = 0
    for u, c in camadas: k = min(u, q); g += k * c; q -= k
    assert q == 0
    return g

# ---------- abertura e módulo 1
igual("abertura min", round(180 * .11), 20); igual("abertura max", round(180 * .14), 25)

# ---------- módulo 2
ssp = [700, 100, 200]; al = [900 * x / sum(ssp) for x in ssp]
for x, p in zip(al, (630, 90, 180)): igual("alocação", x, p)
igual("suporte mês", al[2] / 24, 7.5); igual("receita ano 1", al[0] + al[1] + al[2] * 6 / 24, 765); igual("diferida", 900 - 765, 135)
prev = 0; cprev = 0; tot = 0
for ac, est, pr, ra, rec, cus, luc in ((12, 48, .25, 15, 15, 12, 3), (36, 50, .72, 43.2, 28.2, 24, 4.2), (50, 50, 1, 60, 16.8, 14, 2.8)):
    igual("POC %", ac / est, pr); r = 60 * ac / est; igual("POC acum", r, ra); igual("POC ano", r - prev, rec); igual("POC custo", ac - cprev, cus)
    igual("POC lucro", r - prev - (ac - cprev), luc); tot += r - prev - (ac - cprev); prev, cprev = r, ac
igual("POC total", tot, 10)
igual("comissão", 10000 * .12, 1200); igual("lucro agente", 1200 - 700, 500); confere("margem agente", 500 / 1200 * 100, 41.7, .05); igual("margem principal", 500 / 10000 * 100, 5); igual("custo principal", 10000 - 1200, 8800)
igual("garantia", 2000 * .015, 30)
def capex(cap):
    cx = eq = 1000; at = 0; out = []
    for ano in range(1, 4):
        if ano == 1 and cap: at = 300
        am = 100 if cap else 0; desp = 300 if (ano == 1 and not cap) else 0
        lai = 500 - am - desp; ll = lai * .7; cfo = 500 - desp - lai * .3; cfi = -300 if (ano == 1 and cap) else 0
        at -= am; cx += cfo + cfi; eq0 = eq; eq += ll; assert abs(cx + at - eq) < 1e-9
        out.append((lai, ll, cfo, cfi, eq, 100 * ll / ((eq0 + eq) / 2)))
    return out
pub = {True: [(400, 280, 380, -300, 1280, 24.6), (400, 280, 380, 0, 1560, 19.7), (400, 280, 380, 0, 1840, 16.5)],
       False: [(200, 140, 140, 0, 1140, 13.1), (500, 350, 350, 0, 1490, 26.6), (500, 350, 350, 0, 1840, 21.0)]}
for c in (True, False):
    for a, b in zip(capex(c), pub[c]):
        for x, y in zip(a, b): confere(f"capitalizar {c}", x, y, .051)
    igual("soma lucros", sum(x[1] for x in capex(c)), 840)
igual("caixa capix 1", 380 - 300, 80)
confere("cobertura", 500 / 120, 4.17); confere("cobertura ajustada", 510 / 150, 3.40)
igual("vida útil VC", 500 - 4 * 50, 300); igual("nova dep", 300 / 3, 100); igual("queda lucro", 100 - 50, 50)
w = (1000 * 3 + 1200 * 3) * 2 / 12 + 1200 * 2 * 3 / 12 + (2400 - 120) * 3 / 12
igual("WASO", w, 2270); confere("EPS básico", (4800 - 300) / w, 1.98)
for x, y in ((2000 * 3 / 12, 500), (2400 * 6 / 12, 1200), (2280 * 3 / 12, 570)): igual("parcelas WASO", x, y)
op = (0, novas(120, 20, 30)); dv = (2000 * .06 * .75, 100); pf = (400, 250); pf2 = (400, 210)
igual("opções", op[1], 40); igual("juros líq", dv[0], 90); igual("inc dívida", dv[0] / dv[1], .9); igual("inc pref", 400 / 250, 1.6); confere("inc pref2", 400 / 210, 1.90)
igual("básico Vértice", (2400 - 400) / 1000, 2); confere("passo opções", eps_dil(2000, 1000, [op]), 1.923, .0005); confere("passo dívida", eps_dil(2000, 1000, [op, dv]), 1.833, .0005)
confere("passo pref", eps_dil(2000, 1000, [op, dv, pf]), 1.791, .0005); confere("diluído ordem", eps_dil(2000, 1000, [pf2, dv, op]), 1.833, .0005); confere("incluindo antidilutiva", 2490 / 1350, 1.844, .0005)
L = {1: (800, 480, 160, 40, 20), 2: (1000, 620, 180, 50, 30)}
P = {1: (320, 120, 100, 25, 75, 60, 40, 20, 5, 15, 2.5, 12.5, 3.1, 9.4), 2: (380, 150, 120, 30, 90, 62, 38, 18, 5, 15, 3, 12, 3, 9)}
for a, (r, c, s, d, j) in L.items():
    lb = r - c; lo = lb - s - d; l = lo - j; i = l * .25; n = l - i
    for x, y in zip((lb, lo, l, i, n), P[a][:5]): igual("Lume $", x, y)
    for x, y in zip((c, lb, s, d, lo, j, l, i, n), P[a][5:]): confere("Lume %", x / r * 100, y, .051)
igual("cresc lucro", 90 / 75 - 1, .20); igual("cresc receita", 1000 / 800 - 1, .25)
# questões
r2 = 90 * 48 / 80 - 90 * 18 / 72; igual("2q1", r2, 31.5); igual("2q1b", 90 * 48 / 72 - 22.5, 37.5); igual("2q1c", 90 * 48 / 80, 54)
igual("2q4", (240 - 3 * 30) / 3, 50); igual("2q4b", 240 / 6, 40)
sh = (6000 * 4 + 7800 * 6 + 7200 * 2) / 12; igual("2q6 WASO", sh, 7100); igual("2q6", 14200 / sh, 2); confere("2q6a", 14200 / 7200, 1.97); igual("2q6c", 15620 / sh, 2.2)
igual("2q7", novas(900, 40, 50), 180); igual("2q7b", 900 * 10 / 40, 225); igual("2q7c", 900 * 40 / 50, 720)
confere("2q8", eps_dil(5000, 2000, [(500 * .7, 500)]), 2.14); igual("2q8a", 5000 / 2500, 2); igual("2q8c", 5500 / 2500, 2.2)
igual("2q9", eps_dil(900, 600, [(300, 120)]), 1.5); confere("2q9b", 1200 / 720, 1.67); igual("2q9c", 1200 / 600, 2)
igual("2q10", 35 - 14, 21); igual("2q10", 38 - 12, 26)

# ---------- módulo 3
igual("ALVJ", 500 + 80 + 120 - 20, 680); igual("ágio", 900 - 680, 220); igual("ágio errado", 900 - 500, 400)
igual("total", 720 + 170 - 680, 210); igual("parcial", 720 - .8 * 680, 176); igual("dif NCI", 170 - .2 * 680, 34); igual("dif", 210 - 176, 34)
igual("imp US", min(210, 950 - 880), 70); igual("imp IFRS", 950 - max(880 - 20, 890), 60)
igual("cupom", 10000 * .04, 400); igual("FVTPL", 400 + 9700 - 10000, 100)
b = pv([60, 60, 1060], .08); confere("preço título", b, 948.46)
for v0, d, a, v1 in ((948.46, 75.88, 15.88, 964.33), (964.33, 77.15, 17.15, 981.48), (981.48, 78.52, 18.52, 1000)):
    confere("VC ini", b, v0, .0051); j = b * .08; confere("desp", j, d, .0051); confere("amort", j - 60, a, .0051); b += j - 60; confere("VC fim", b, v1, .0051)
confere("ganho recompra", pv([60, 1060], .08) - 950, 14.33); aro = 500 / 1.06 ** 10; confere("ARO", aro, 279.20); confere("ARO juros", aro * .06, 16.75)
ipe = dict(cx=8, rec=5, est=32, oc=3, imob=44, ag=4, intg=4, out=0); ipp = dict(forn=26, rd=0, dcp=8, opc=8, dlp=25, onc=8, pl=25)
nuv = dict(cx=35, rec=14, est=0, oc=3, imob=6, ag=28, intg=12, out=2); nup = dict(forn=5, rd=20, dcp=2, opc=3, dlp=10, onc=2, pl=58)
for a, p, (ac, pc, pt_, lc, ls, li, de, da, al, tang) in ((ipe, ipp, (48, 42, 75, 1.14, .31, .19, 1.32, .33, 4.0, 17)), (nuv, nup, (52, 30, 42, 1.73, 1.63, 1.17, .21, .12, 1.72, 18))):
    igual("fecha A", sum(a.values()), 100); igual("fecha P", sum(p.values()), 100)
    AC = a["cx"] + a["rec"] + a["est"] + a["oc"]; PC = p["forn"] + p["rd"] + p["dcp"] + p["opc"]; D = p["dcp"] + p["dlp"]
    igual("AC", AC, ac); igual("PC", PC, pc); igual("PT", 100 - p["pl"], pt_)
    for x, y in ((AC / PC, lc), ((a["cx"] + a["rec"]) / PC, ls), (a["cx"] / PC, li), (D / p["pl"], de), (D / 100, da), (100 / p["pl"], al)): confere("índice", x, y, .0051)
    igual("tangível", p["pl"] - a["ag"] - a["intg"], tang)
igual("LP/PL Ipê", 25 / 25, 1); igual("sem diferida", 52 / (30 - 20), 5.2); igual("janela", 150 / 50, 3)
igual("3q1", 640 - (400 + 60 + 90 - 10), 100); igual("3q1b", 640 - 460, 180); igual("3q3", min(45, 700 - 640), 45); igual("3q3a", 60 - 45, 15)
igual("3q4", 5000 * .04, 200); igual("3q4a", 200 - 120, 80); confere("3q5", 4827 * 1.06 - 250, 4867, .5); confere("3q5a", 4827 - (4827 * .06 - 250), 4787, .5)
confere("3q5 coerência", pv([250] * 3 + [5250], .06), 4827, .5)
confere("3q7a", 70 / 120, .58); igual("3q7", 150 / 120, 1.25); igual("3q7c", 270 / 120, 2.25); igual("3q9", 985 - 970, 15)

# ---------- módulos 4 e 5: Aurora
R, C, S, O, D, G, J = 1200, 720, 150, 80, 60, 10, 40
EBIT = R - C - S - O - D + G; T = (EBIT - J) * .25; LL = EBIT - J - T
for x, y in ((EBIT, 200), (EBIT - J, 160), (T, 40), (LL, 120)): igual("DRE Aurora", x, y)
A1 = dict(cx=80, rec=150, est=120, ant=15, ib=800, da=-300); A2 = dict(cx=118, rec=180, est=140, ant=10, ib=890, da=-330)
P1 = dict(forn=90, sal=25, jur=10, imp=12, div=380, cap=200, la=148); P2 = dict(forn=105, sal=20, jur=10, imp=15, div=430, cap=210, la=218)
igual("A1", sum(A1.values()), 865); igual("P1", sum(P1.values()), 865); igual("A2", sum(A2.values()), 1008); igual("P2", sum(P2.values()), 1008)
d = {k: A2[k] - A1[k] for k in A1} | {k: P2[k] - P1[k] for k in P1}
divs = P1["la"] + LL - P2["la"]; compras = d["ib"] + 50; amort = 380 + 90 - 430; venda = 50 - 30 + G
igual("div", divs, 50); igual("compras", compras, 140); igual("da", 300 + D - 30, 330); igual("amort", amort, 40); igual("venda", venda, 30)
dire = [R - d["rec"], C + d["est"] - d["forn"], S - d["sal"], O + d["ant"], J - d["jur"], T - d["imp"]]
for x, y in zip(dire, (1170, 725, 155, 75, 40, 37)): igual("direto", x, y)
CFO = dire[0] - sum(dire[1:]); igual("CFO direto", CFO, 138); igual("pagos", sum(dire[1:]), 1032)
igual("CFO indireto", LL + D - G - d["rec"] - d["est"] - d["ant"] + d["forn"] + d["sal"] + d["jur"] + d["imp"], 138)
CFI = venda - compras; CFF = 90 - amort + 10 - divs; igual("CFI", CFI, -110); igual("CFF", CFF, 10); igual("var caixa", CFO + CFI + CFF, d["cx"]); igual("var", d["cx"], 38)
igual("conv receitas", R + G, 1210); igual("conv despesas", C + S + O + D + J + T, 1090); igual("conv limpas", 1090 - D, 1030)
igual("IFRS CFO", CFO + J, 178); igual("IFRS CFF", CFF - J, -30); confere("+29%", 40 / 138 * 100, 29, .5); igual("fig outros", 155 + 75, 230); igual("fig juros imp", 40 + 37, 77)
igual("4q1", 640 - 25 + 6, 621); igual("4q1a", 640 - 25 - 6, 609); igual("4q1c", 640 + 25 + 6, 671)
igual("4q2", 410 - 35 - 20, 355); igual("4q2b", 410 - 35 + 20, 395); igual("4q2c", 410 + 35 - 20, 425)
igual("4q3", 90 + 35 + 8 - 14 + 6 - 9, 116); igual("4q3a", 116 - 16, 100); igual("4q3c", 116 + 18, 134)
igual("4q4", (500 + 130 - 560) - (200 + 60 - 220) + 12, 42); igual("4q4b", 70 - 40, 30); igual("4q4a", 30 - 12, 18)
igual("4q5", 300 + 110 - 350 - 6, 54); igual("4q5c", 60 + 6, 66); igual("4q6", 180 + 24, 204); igual("4q6a", 180 - 24, 156)
igual("4q10", 52 - 5 + 4, 51); igual("4q10a", 52 - 5 - 4, 43); igual("4q10c", 52 + 5 + 4, 61)
# módulo 5
for x, y in ((45 / 40, 1.13), (30 / 50, .60), (5 / 60, .08)): confere("Marola", x, y, .0051)
igual("Marola lucro", 60 / 40 - 1, .5)
WC = d["rec"] + d["est"] + d["ant"] - d["forn"] - d["sal"] - d["jur"] - d["imp"]; igual("WCInv", WC, 32)
for x, y in ((LL, 10), (D, 5), (-G, -.8), (-WC, -2.7), (CFO, 11.5), (-140, -11.7), (30, 2.5), (50, 4.2), (-50, -4.2), (10, .8), (38, 3.2)): confere("base comum", x / R * 100, y, .051)
ent = 1170 + 30 + 90 + 10; sai = 1032 + 140 + 40 + 50; igual("entradas", ent, 1300); igual("saídas", sai, 1262)
for x, y in ((1170, 90.0), (90, 6.9), (30, 2.3), (10, .8)): confere("entradas %", x / ent * 100, y, .051)
for x, y in ((725, 57.4), (155, 12.3), (140, 11.1), (50, 4.0)): confere("saídas %", x / sai * 100, y, .051)
FC = 140 - 30; igual("FCInv", FC, 110); EBITDA = EBIT + D; igual("EBITDA", EBITDA, 260)
for n, x in (("CFO", CFO + J * .75 - FC), ("LL", LL + D - G + J * .75 - FC - WC), ("EBIT", EBIT * .75 + D - G - FC - WC), ("EBITDA", EBITDA * .75 + .25 * D - G - FC - WC), ("IFRS", 178 - .25 * J - FC)): igual("FCFF " + n, x, 58)
FE = CFO - FC + 50; igual("FCFE", FE, 78); igual("FCFE b", 58 - 30 + 50, 78); igual("FCFE IFRS", 178 - 40 - 110 + 50, 78); igual("prova real", FE - divs + 10, 38)
AM = (865 + 1008) / 2; PM = (348 + 428) / 2; igual("AM", AM, 936.5); igual("PM", PM, 388)
for x, y, t in ((CFO / R * 100, 11.5, .05), (CFO / AM * 100, 14.7, .05), (CFO / PM * 100, 35.6, .05), (CFO / EBIT, .69, .005), (CFO / 100, 1.38, .005), (CFO / 430, .32, .005), ((CFO + 40 + 37) / 40, 5.4, .05), (CFO / 140, .99, .005), (CFO / 40, 3.45, .005), (CFO / 50, 2.76, .005), (CFO / 230, .60, .005)): confere("índice caixa", x, y, t)
igual("saídas inv fin", 140 + 40 + 50, 230)
igual("5q1", 320 + 35 - 190, 165); igual("5q1a", 320 - 190, 130); igual("5q1c", 320 + 50 - 190, 180); igual("5q2", 130 + 60 - 85, 105); igual("5q2c", 130 + 25, 155)
igual("5q3", 240 + 80 + 40 * .75 - 150 - 35, 165); igual("5q3a", 240 + 80 - 150 - 35, 135); igual("5q3c", 240 + 80 + 30 - 150 + 35, 235)
igual("5q4", 500 * .8 + 90 - 140 - 25, 325); igual("5q4b", 325 + 50, 375); igual("5q4c", 500 + 90 - 165, 425)
igual("5q5", 330 / 30, 11); igual("5q5a", 240 / 30, 8); igual("5q5b", 300 / 30, 10); igual("5q9", 370 - 15 - 190, 165); igual("5q9 forma curta", 370 - 190, 180); igual("5q9b", 370 + 35 - 190, 215); igual("5q9c", 370 + 50 - 190, 230); igual("Aurora IFRS forma curta", 178 - 110, 68)
igual("5q10", 96 / 800, .12); igual("5q10c", 96 / 640, .15); confere("5q10a", 800 / 96, 8.3, .05)
calc_chain = (138 + 40) * (1 - .25) - 110; assert calc_chain != 58  # a ordem de digitação importa

# ---------- módulo 6
cam = [(100, 10), (200, 11), (200, 12), (150, 13)]
def tres(cam, q):
    t = sum(u * c for u, c in cam); u = sum(x for x, _ in cam)
    return t, consome(cam, q), t / u * q, consome(cam[::-1], q)
t, f, m, l = tres(cam, 500)
for x, y in ((t, 7550), (f, 5600), (l, 6000), (t - f, 1950), (t - l, 1550)): igual("Pampa", x, y)
confere("médio", t / 650, 11.615, .0005); confere("médio COGS", m, 5808, .5); confere("médio EF", t - m, 1742, .5)
for g, lb, la, i, n in ((f, 4400, 2900, 725, 2175), (m, 4192, 2692, 673, 2019), (l, 4000, 2500, 625, 1875)):
    for x, y in ((10000 - g, lb), (8500 - g, la), ((8500 - g) * .25, i), ((8500 - g) * .75, n)): confere("Pampa DRE", x, y, .5)
igual("dif lucro", 2175 - 1875, 300); igual("dif imposto", 725 - 625, 100)
igual("LIFO per", consome([(100, 12), (100, 10)], 110), 1300); igual("LIFO perm", consome([(100, 10)], 60) + consome([(100, 12), (40, 10)], 50), 1200); igual("FIFO", consome([(100, 10), (100, 12)], 110), 1120)
t, f, m, l = tres([(100, 13), (200, 12), (200, 11), (150, 10)], 500); igual("queda tot", t, 7400); igual("queda FIFO", f, 5900); igual("queda LIFO", l, 5500); assert l < m < f
def dak(cogs, imp, est, dif, pl):
    n = 4500 - cogs - 1060 - imp; at = est + 600 + 1600; igual("Dakota fecha", at, 700 + 1000 + dif + pl)
    return n, at, (4500 - cogs) / 4500 * 100, n / 4500 * 100, (est + 600) / 700, cogs / est, 1000 / pl, n / pl * 100
for x, y in zip(dak(3000, 110, 800, 0, 1300), (330, 3000, 33.3, 7.3, 2.0, 3.75, .77, 25.4)): confere("Dakota LIFO", x, y, .05)
for x, y in zip(dak(2950, 122.5, 1050, 62.5, 1487.5), (367.5, 3250, 34.4, 8.2, 2.36, 2.81, .67, 24.7)): confere("Dakota FIFO", x, y, .05)
igual("imposto LIFO", (4500 - 3000 - 1060) * .25, 110); igual("imposto FIFO", (4500 - 2950 - 1060) * .25, 122.5); igual("dif ll", 50 * .75, 37.5); igual("PL", 250 * .75, 187.5); igual("diferido", 250 * .25, 62.5)
g = consome([(400, 12), (200, 8), (100, 6)], 600); igual("liquid", g, 6400); igual("liquid sem", 600 * 12, 7200); igual("liquid efeito", 7200 - g, 800); igual("liquid líq", 800 * .75, 600)
igual("NRV", 52 - 5, 47); igual("perda", 1000 * (50 - 47), 3000); igual("reversão", 1000 * (min(50, 53) - 47), 3000); igual("mercado", 50 - sorted((47 - 5, 44, 47))[1], 6)
igual("Trama", 40 + 25 + 60, 125); igual("Trama2", 31 + 22 + 97, 150); igual("Trama %", 150 / 125 - 1, .2); confere("MP", (31 / 40 - 1) * 100, -23, .51); confere("PA", (97 / 60 - 1) * 100, 62, .5)
c = [(80, 5), (120, 6), (100, 7)]; t, f, m, l = tres(c, 210); igual("6q1", t - f, 630); igual("6q1a", t - l, 460); igual("6q1b", t - m, 546); igual("6q1t", t, 1820)
igual("6q2", 2400 - 60, 2340); igual("6q2a", 2400 - 240, 2160); igual("6q2c", 2460, 2400 + 60); igual("6q3", min(84, 90 - 11), 79); igual("6q4", min(100, 108), 100); igual("6q7", 300 * .7, 210); igual("6q7a", 300 * .3, 90)

# ---------- simulado
igual("s2", 1200 * 900 / 1500 + 1200 * 600 / 1500 * 3 / 24, 780); igual("s2b", 900 + 60, 960)
confere("s3", eps_dil(8000, 4000, [(0, novas(600, 25, 30)), (5000 * .08 * .75, 200)]), 1.93); confere("s3a", 8000 / 4300, 1.86); confere("s3c", 8000 / 4100, 1.95)
igual("s5", 1200 - max(1090 - 40, 1110), 90); igual("s5b", 1200 - 1090, 110); igual("s5c", 1200 - 1050, 150)
igual("s7", 860 + 45 + 15, 920); igual("s7a", 860 - 45 + 15, 830); igual("s7b", 860 + 45 - 15, 890)
igual("s9", 150 + 70 - 120 - 25 + 30, 105); igual("s9a", 75 - 30, 45); igual("s10", (5200 - 100) / ((1600 + 1800) / 2), 3); igual("s10b", 5100 / 1250, 4.08); igual("s10c", 5200 / 1250, 4.16)
fim()
