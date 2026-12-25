"""Confere os números da apostila 06, parte 3 (módulos 14 a 19 e simulado). Uso: python cfa_nivel1/verificacao/06_renda_fixa_p3.py"""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
from base import confere as c, fim

# ---------- ferramentas ----------
def ytm(preco, cupom, n, fv=100):
    lo, hi = -0.5, 1.0
    for _ in range(200):
        y = (lo + hi) / 2; p = sum(cupom / (1 + y) ** t for t in range(1, n + 1)) + fv / (1 + y) ** n
        lo, hi = (y, hi) if p > preco else (lo, y)
    return y
def parcela(pv, i, n): return pv * i / (1 - (1 + i) ** -n)
def dp(dur, conv, ds): return -dur * ds + 0.5 * conv * ds ** 2
def pilha(perda, camadas):
    "Absorção de perdas de baixo para cima."
    out = []
    for x in camadas: a = min(perda, x); out.append(a); perda -= a
    return out

# ---------- módulo 14 ----------
c("14 LGD", 25 * .65, 16.25); c("14 EL", .03 * 25 * .65 * 1e6, 487500, 1); c("14 EL%", .03 * .65 * 1e4, 195, .01); c("14 sobra", 240 - 195, 45)
y = 1.04 / (1 - .02 * .6) - 1; c("14 y exato", y * 100, 5.263, .0005); c("14 spread exato", (y - .04) * 100, 1.263, .0005); c("14 erro pb", (y - .04 - .012) * 1e4, 6, .5)
c("14 X", .8 * .6, .48); c("14 Y", 1.5 * .3, .45); c("14 quase duas vezes", 1.5 / .8, 1.875)
b, o = ytm(98, 5, 5) * 100, ytm(98.6, 5, 5) * 100
c("14 bid", b, 5.468, .0006); c("14 offer", o, 5.326, .0006); c("14 total", b - 3.6, 1.868, .0006); c("14 liq", b - o, .142, .0006); c("14 crédito pb", (o - 3.6) * 100, 173, .5)
v = dp(6.8, 62, .012) * 100; c("14 dP", v, -7.7136, 1e-4); c("14 dur", -6.8 * 1.2, -8.16); c("14 conv", .5 * 62 * .012 ** 2 * 100, .4464, 1e-5); c("14 preço", 98.5 * (1 + v / 100), 90.90); c("14 queda", dp(6.8, 62, -.012) * 100, 8.6064, 1e-4)
c("14 IG", 8 * .4, 3.2); c("14 HY", 4 * 3.5, 14); c("14 equilíbrio", 200 / 5, 40)
c("14q1", .025 * 40e6 * .55, 550000, 1); c("14q1A", .025 * 40e6 * .45, 450000, 1); c("14q1C", .025 * 40e6, 1e6, 1)
c("14q2", 2.4 / .6, 4); c("14q2A", 2.4 * .6, 1.4, .05)
c("14q3", dp(4, 30, .015) * 100, -5.66); c("14q3A", -6 - .5 * 30 * .015 ** 2 * 100, -6.34)
c("14q7M", 1.2 * .65, .78); c("14q7N", 2 * .35, .70); c("14q9", 180 / 6, 30); c("14q9B", 1.8 * 6, 10.8)

# ---------- módulo 15 ----------
c("15 d1", .7 * 1.07 / 1.05 + .01, .7233, 5e-5); pb = .7 * .02 / 1.05; c("15 pb", pb, .0133, 5e-5); c("15 conferência pb", .7 * 1.07 / 1.05 - pb, .7, 1e-9); c("15 ajuste", 1 + pb * 100, 2.33)
N = dict(pib=800, div=480, rec=240, jur=14.4, res=96, cp=60, cc=8, fx=.05); T = dict(pib=200, div=110, rec=36, jur=8.1, res=12, cp=20, cc=-11, fx=.7)
for nome, p, pub in (("N", N, (60, 200, 6, 160, 1.0, 61.2)), ("T", T, (55, 306, 22.5, 60, -5.5, 70.4))):
    calc = (p["div"] / p["pib"], p["div"] / p["rec"], p["jur"] / p["rec"], p["res"] / p["cp"], p["cc"] / p["pib"], p["div"] / p["pib"] * (1 - p["fx"] + p["fx"] * 1.4))
    for k, (x, q) in enumerate(zip(calc, pub)): c(f"15 {nome}{k}", x * 100, q, .5 if k == 1 else .01)
c("15 DSCR", (9 * 6 - 21) / 22, 1.5); rec = 54 * .75; c("15 DSCR estresse", (rec - 19) / 22, .98); c("15 falta", 22 - (rec - 19), .5); c("15 queda caixa", (1 - (rec - 19) / 33) * 100, 35, .5); c("15 mínimo", 41 / 6, 6.83)
c("15q2", 18 / 120 * 100, 15); c("15q2A", 18 / 5, 3.6); c("15q2B", 18 / 3, 6)
c("15q5", 45 / 30, 1.5); c("15q5B", 45 / 20, 2.25); c("15q5C", 80 / 30, 2.67)

# ---------- módulo 16 ----------
def emp(receita, ebitda, da, juros, div, giro, capex, divida, caixa):
    ebit = ebitda - da; ll = (ebit - juros) * .7; cfo = ll + da; rcf = cfo - div; dl = divida - caixa
    return dict(ebit=ebit, ll=ll, cfo=cfo, rcf=rcf, dl=dl, fcf=cfo - giro - capex - div, mg=ebit / receita * 100, cob=ebit / juros, alav=divida / ebitda, r=rcf / dl * 100)
A = emp(2400, 480, 120, 90, 80, 40, 150, 1500, 300); B = emp(1800, 270, 90, 75, 45, 20, 100, 1250, 100); R = emp(2400, 480, 120, 90 + 600 * .08, 80, 40, 150, 2100, 300)
for n, e, pub in (("A", A, dict(ebit=360, ll=189, cfo=309, rcf=229, dl=1200, fcf=39, mg=15, cob=4, alav=3.1, r=19.1)),
                  ("B", B, dict(ebit=180, ll=73.5, cfo=163.5, rcf=118.5, dl=1150, fcf=-1.5, mg=10, cob=2.4, alav=4.6, r=10.3)),
                  ("R", R, dict(ll=155.4, rcf=195.4, dl=1800, cob=2.6, alav=4.4, r=10.9))):
    for k, q in pub.items(): c(f"16 {n} {k}", e[k], q, .05)
tx = (700 - 320) / (80 + 500); c("16 taxa", tx * 100, 65.5, .05); c("16 gar", 320 + 80 * tx, 372.4, .05); c("16 gar%", (320 + 80 * tx) / 4, 93.1, .05); c("16 80", 80 * tx, 52.4, .05); c("16 sen", 500 * tx, 327.6, .05)
hold = lambda at: max(at - 600, 0) + 50
c("16 hold", hold(900) / 400 * 100, 87.5); c("16 hold2", hold(700) / 400 * 100, 37.5); c("16 garantia da operacional, credor da op.", 700 / 1000 * 100, 70); c("16 garantia da operacional, credor da holding", (400 * .7 + 50) / 400 * 100, 82.5)
for n, rr, el, sp, ex in (("g", .8, 50, 130, 80), ("s", .45, 137.5, 200, 62.5), ("j", .1, 225, 270, 45)): c("16.7 " + n, 250 * (1 - rr), el); c("16.7e " + n, sp - 250 * (1 - rr), ex)
c("16q1", 200 / 40, 5); c("16q1A", 160 / 40, 4); c("16q1C", 260 / 40, 6.5); c("16q2", 150 / 750 * 100, 20); c("16q2A", 80 / 750 * 100, 10.7, .05); c("16q2B", 150 / 900 * 100, 16.7, .05)
c("16q4", 320 / 640 * 100, 50); c("16q4A", 280 / 600 * 100, 46.7, .05); c("16q4C", 320 / 600 * 100, 53.3, .05)

# ---------- módulo 17 ----------
j = 340 * .05 + 40 * .07; c("17 juros", j, 19.8); c("17 custo", j / 380 * 100, 5.21); c("17 própria", 380 * .085, 32.3); c("17 bruta", 380 * .085 - j, 12.5); c("17 líquida", 380 * .085 - j - 400 * .004, 10.9); c("17 capital", 400 * .75 * .08, 24)
ex = 500 * .07 - 500 * .006 - 400 * .045 - 60 * .065; c("17 excesso", ex, 10.1); c("17 saldo", 500 - 50 - 8, 442); c("17 soma1", 350 + 60 + 32, 442); c("17 A2", 400 - 50 - 8, 342); c("17 soma2", 342 + 60 + 40, 442); c("17 C2", ex - 8, 2.1)
c("17 caixa total", 500 * .07 + 50, 3 + 18 + 50 + 8 + 3.9 + 2.1)
pc, pB, pA = pilha(55, (40, 60, 400)); c("17 B perde", pB / 60 * 100, 25); c("17 A perde", pA, 0); c("17 sub", 100 / 500 * 100, 20); c("17 subB", 40 / 5, 8)
c("17q3", pilha(32, (20, 40, 240))[1] / 40 * 100, 30); c("17q3A", 32 / 3, 10.7, .05); c("17q3C", 32 / 40 * 100, 80)
c("17q4", 16 - 2 - 7.5 - 2.1, 4.4); c("17q4B", 16 - 7.5 - 2.1, 6.4); c("17q4C", 16 - 7.5, 8.5); c("17q9B", 12 * 30 / 120, 3)

# ---------- módulo 18 ----------
c("18 OC", (575 / 500 - 1) * 100, 15); c("18 c1", 575 * .9, 517.5); c("18 c2", 575 * .8 + 40 * .45, 478); c("18 rec", 478 / 5, 95.6); c("18 LTV", 300 * .8, 240)
es = 320 * .09 - 320 * .01 - 300 * .055; c("18 es", es, 9.1); c("18 es%", es / 3.2, 2.8, .05); c("18 oc%", 20 / 3.2, 6.25)
p = pilha(50, (es, 20, 20, 40)); c("18 B", p[3], .9); c("18 limite A", es + 80, 89.1)
c("18 cartão", 18 - 5 - 2 - 5, 6); c("18 cartão ruim", 16.5 - 10 - 2 - 5, -.5)
jc = 325 * .055 + 75 * .07 + 50 * .095; c("18 juros CLO", jc, 27.875); s = 500 * .085 - 500 * .008 - jc; c("18 sobra", s, 10.625); c("18 ret", s * 2, 21.25); perda = 500 * .03 * .4; c("18 perda", perda, 6); c("18 ret2", (s - perda) * 2, 9.25); c("18 perda%", perda / 5, 1.2)
c("18 OC ini", 500 / 4, 125); col = 500 - 70 + 35; c("18 OC fim", col / 4, 116.25); c("18 alvo", col / 1.18, 394.1, .05); c("18 desvio", 400 - col / 1.18, 5.9, .05)
c("18q4", 420 - 400 + 30, 50); c("18q6", 17 - 6 - 2 - 4.5, 4.5); c("18q6B", 17 - 6 - 4.5, 6.5); c("18q6C", 17 - 2 - 4.5, 10.5)
c("18q7", 360 / 2.8, 128.6, .05); c("18q7A", 360 / 3.2, 112.5); c("18q7C", 360 / 2.2, 163.6, .05)

# ---------- módulo 19 ----------
smm = lambda cpr: 1 - (1 - cpr) ** (1 / 12)
c("19 SMM6", smm(.06) * 100, .5143, 5e-5); pm = parcela(320000, .005, 360); c("19 pmt", pm, 1918.56); c("19 princ", pm - 1600, 318.56); c("19 DTI", (pm + 400) / 75, 30.9, .05); c("19 LTV2", 320 / 3, 107, .5)
c("19 WAC", .2 * 5 + .3 * 6 + .5 * 6.5, 6.05); c("19 WAM", .2 * 300 + .3 * 340 + .5 * 355, 339.5)
P = parcela(200, .005, 357); sp = P - 1; pre = smm(.06) * (200 - sp); jr = 200 * .055 / 12
for n, x, q in (("P", P, 1.2027), ("sp", sp, .2027), ("pre", pre, 1.0276), ("jr", jr, .9167), ("dif", 1 - jr, .0833), ("tot", jr + sp + pre, 2.1469), ("saldo", 200 - sp - pre, 198.7697), ("smm15", smm(.15) * 100, 1.3452), ("pre15", smm(.15) * (200 - sp), 2.6877), ("tot15", jr + sp + smm(.15) * (200 - sp), 3.8070)): c("19 " + n, x, q, 6e-5)
def wal(cpr, classes):
    b = 200.0; w = [0.0] * len(classes); rest = list(classes); tot = 0
    for k in range(357):
        a = parcela(b, .005, 357 - k) - b * .005; x = a + smm(cpr) * (b - a); b -= x; tot += x * (k + 1) / 12
        for i in range(len(rest)): q = min(rest[i], x); rest[i] -= q; x -= q; w[i] += q * (k + 1) / 12
    return [tot / 200] + [u / v for u, v in zip(w, classes)]
for cpr, pub in ((.03, (13.9, 6.4, 18.1, 26.4)), (.09, (8.3, 2.9, 9.6, 19.6)), (.20, (4.2, 1.3, 4.6, 10.7))):
    for i, (x, q) in enumerate(zip(wal(cpr, (100, 60, 40)), pub)): c(f"19 WAL {cpr} {i}", x, q, .05)
c("19 PAC", 3.1 - 2, 1.1); c("19 PAC2", 2 - 1.4, .6)
inv = lambda m: (100 * 6 - 60 * (m + .5)) / 40
c("19 inv0", inv(0), 14.25); c("19 inclinação", inv(0) - inv(1), 1.5); c("19 inv4", inv(4), 8.25); c("19 soma", .6 * 4.5 + .4 * inv(4), 6); c("19 inv9.5", inv(9.5), 0)
sd = parcela(150, .06, 30); c("19 sd", sd, 10.897, .0005); c("19 DSCR", (32 - 12 - 1.5) / sd, 1.70); c("19 LTV", 150 / 2.3, 65.2, .05)
b = 150
for _ in range(10): b = b * 1.06 - sd
c("19 balão", b, 125.0, .05); c("19 refin", .65 * 170, 110.5); c("19 falta", b - .65 * 170, 14.5, .05)
c("19q2", .4 / 49.92 * 100, .80); c("19q2A", .32 / 50 * 100, .64); c("19q2C", .48 / 50 * 100, .96)
c("19q3", (1 - .99 ** 12) * 100, 11.4, .05); c("19q3C", (1.01 ** 12 - 1) * 100, 12.7, .05); c("19q7", 12 / 8, 1.5); c("19q7B", 13 / 8, 1.63); c("19q7C", 12 / 6, 2)

# ---------- simulado ----------
c("s1", .015 * 60e6 * .7, 630000, 1); c("s1A", .015 * 60e6 * .3, 270000, 1); c("s1C", .015 * 60e6, 900000, 1)
c("s2", dp(7.2, 70, -.005) * 100, 3.69); c("s2A", 3.6 - .0875, 3.51); c("s2 conv", .5 * 70 * .005 ** 2 * 100, .0875, 1e-6)
c("s4", 240 / 60, 4); c("s4A", 180 / 60, 3); c("s4C", 350 / 60, 5.8, .05)
c("s5", pilha(40, (260 - 250, 15, 35, 200))[2], 15); c("s5A", 40 * 35 / 250, 5.6)
fim()
