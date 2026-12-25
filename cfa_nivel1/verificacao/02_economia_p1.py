"""Confere os números da apostila 02 (Economia), parte 1. Uso: python cfa_nivel1/verificacao/02_economia_p1.py"""
import math
from base import confere, fim

def otimo(f, a, b, n=200):
    "Máximo de uma função côncava por busca ternária."
    for _ in range(n):
        x, y = a + (b - a) / 3, b - (b - a) / 3
        if f(x) < f(y): a = x
        else: b = y
    return (a + b) / 2

# ---------- Módulo 1 ----------
tvc = {1: 50, 2: 90, 3: 120, 4: 160, 5: 215, 6: 288, 7: 385}; cf = 120
tab = {1: (170, 50, 50.0, 170.0), 2: (210, 40, 45.0, 105.0), 3: (240, 30, 40.0, 80.0), 4: (280, 40, 40.0, 70.0), 5: (335, 55, 43.0, 67.0), 6: (408, 73, 48.0, 68.0), 7: (505, 97, 55.0, 72.1)}
for q, (tc, mc, avc, atc) in tab.items():
    confere(f"m1 TC {q}", tvc[q] + cf, tc); confere(f"m1 MC {q}", tvc[q] - tvc.get(q - 1, 0), mc)
    confere(f"m1 AVC {q}", tvc[q] / q, avc, 0.05); confere(f"m1 ATC {q}", (tvc[q] + cf) / q, atc, 0.05)
confere("m1 min ATC", min((v + cf) / q for q, v in tvc.items()), 67); confere("m1 min AVC", min(v / q for q, v in tvc.items()), 40)
for p, qot, luc in ((75, 6, 42), (55, 5, -60)):
    l = {q: p * q - v - cf for q, v in tvc.items()}; m = max(l, key=lambda k: (l[k], k)); confere(f"m1 q p={p}", m, qot); confere(f"m1 lucro p={p}", l[m], luc)
l = {q: 38 * q - v - cf for q, v in tvc.items()}; m = max(l, key=l.get); confere("m1 q p=38", m, 3); confere("m1 lucro p=38", l[m], -126)
confere("m1 lucro econômico", 900 - 1000, -100)
P = lambda q: 200 - 2 * q
C = lambda q: 400 + 20 * q + q * q
q = otimo(lambda x: P(x) * x - C(x), 0, 100); confere("m1 monop q", q, 30); confere("m1 monop p", P(q), 140); confere("m1 monop lucro", P(30) * 30 - C(30), 2300)
confere("m1 TR", P(30) * 30, 4200); confere("m1 TC", C(30), 1900); E = 0.5 * 140 / 30; confere("m1 elast", E, 2.33); confere("m1 MR elast", 140 * (1 - 1 / E), 80)
confere("m1 concorr q", 180 / 4, 45); confere("m1 concorr p", P(45), 110); confere("m1 dwl", sum((P(30 + (i + .5) * 15 / 1000) - 20 - 2 * (30 + (i + .5) * 15 / 1000)) * 15 / 1000 for i in range(1000)), 450)
q = otimo(lambda x: (50 - x) * x - 10 * x - 500, 0, 50); confere("m1 editora q", q, 20); confere("m1 editora P", 50 - q, 30); confere("m1 editora TR", (50 - q) * q, 600); confere("m1 editora TVC", 10 * q, 200)
confere("m1 editora TC", 10 * q + 500, 700); confere("m1 editora lucro", (50 - q) * q - 10 * q - 500, -100); confere("m1 editora CF de empate", (50 - q) * q - 10 * q, 400)
# demanda quebrada: inclinações 1 e 2 com quebra em (30, 80)
confere("m1 MR sup", 110 - 2 * 30, 50); confere("m1 MR inf", 140 - 4 * 30, 20); confere("m1 quebra", 110 - 30, 80); confere("m1 quebra 2", 140 - 2 * 30, 80)
def cournot(a, c):
    x = y = 1.0
    for _ in range(300): x = (a - c - y) / 2; y = (a - c - x) / 2
    return x, y
x, y = cournot(120, 30); confere("cournot q", x, 30); confere("cournot P", 120 - x - y, 60); confere("cournot lucro", (120 - x - y - 30) * x, 900)
reac = lambda x: (90 - x) / 2
x = otimo(lambda q: (90 - q - reac(q)) * q, 0, 90); y = reac(x)
confere("stack q1", x, 45); confere("stack q2", y, 22.5); confere("stack P", 120 - x - y, 52.5); confere("stack l1", (90 - x - y) * x, 1012.5); confere("stack l2", (90 - x - y) * y, 506.25); confere("stack soma", 1012.5 + 506.25, 1518.75)
x = otimo(lambda q: (90 - q) * q, 0, 90); confere("cartel q", x, 45); confere("cartel lucro", (90 - x) * x, 2025)
jogo = {("a", "a"): (60, 60), ("a", "b"): (20, 85), ("b", "a"): (85, 20), ("b", "b"): (35, 35)}; o = {"a": "b", "b": "a"}
nash = [k for k, v in jogo.items() if v[0] >= jogo[(o[k[0]], k[1])][0] and v[1] >= jogo[(k[0], o[k[1]])][1]]; confere("nash único", len(nash), 1); confere("nash valor", jogo[nash[0]][0], 35)
x = otimo(lambda q: (80 - q) * q, 0, 80); y = otimo(lambda q: (40 - q) * q, 0, 40); confere("disc emp", x, 40); confere("disc est", y, 20); confere("disc total", (80 - x) * x + (40 - y) * y, 2000)
p1 = otimo(lambda p: (p - 20) * (max(100 - p, 0) + max(60 - p, 0)), 20, 60); confere("disc preço único", p1, 50); confere("disc lucro único", (p1 - 20) * (160 - 2 * p1), 1800)
h = lambda s: sum(v * v for v in s)
s0 = [30, 25, 20, 10, 10, 5]; s1 = [30, 25, 30, 10, 5]
confere("CR4", sum(sorted(s0)[-4:]), 85); confere("HHI", h(s0), 2150); confere("equiv", 10000 / h(s0), 4.65); confere("HHI pós", h(s1), 2550); confere("delta", h(s1) - h(s0), 400); confere("CR4 pós", sum(sorted(s1)[-4:]), 95)
x = otimo(lambda q: (90 - 3 * q - 30) * q, 0, 30); confere("q2 Q", x, 10); confere("q2 P", 90 - 3 * x, 60); confere("q2 receita", 90 - 3 * otimo(lambda q: (90 - 3 * q) * q, 0, 30), 45)
x, y = cournot(100, 10); confere("q4 P", 100 - x - y, 40); confere("q4 stack", 100 - 45 - 22.5, 32.5); confere("q4 cartel", 100 - otimo(lambda q: (90 - q) * q, 0, 90), 55)
confere("q6 HHI", h([40, 20, 15, 15, 10]), 2550); confere("q6 sem menor", h([40, 20, 15, 15]), 2450); confere("q6 CR4", 100 * (40 + 20 + 15 + 15), 9000)

# ---------- Módulo 2 ----------
confere("razão inicial", 150 / 100, 1.5); confere("razão", 156 / 90, 1.73); confere("desejado", 1.5 * 90, 135); confere("produção", 90 - (156 - 135), 69); confere("queda", (100 - 69) / 100, .31)
confere("desemp", 100 * 4.65 / 62, 7.5); confere("desemp 2", 100 * (4.65 - 1.2) / (62 - 1.2), 5.7, .05); confere("difusão", 100 * (7 + .5) / 10, 75)
confere("q5", 100 * 3 / 49, 6.1, .05); confere("q5 a", 100 * 3 / 50, 6); confere("q5 c", 100 * 4 / 50, 8)

# ---------- Módulo 3 ----------
def serie(c, t, dg):
    s = 0; r = dg
    for _ in range(2000): s += r; r *= c * (1 - t)
    return s
confere("estrutural", 4.5 - 3.1, 1.4); confere("aperto", 2.0 - 1.4, .6)
confere("mult", serie(.75, .2, 1), 2.5); confere("gasto", serie(.75, .2, 40), 100); confere("corte", serie(.75, .2, .75 * 40), 75); confere("equilibrado", serie(.75, .2, 40 - 30), 25); confere("sem imposto", serie(.75, 0, 1), 4)
confere("dívida", 80 * 1.04 / 1.015, 81.97); confere("dívida 2", 80 * 1.015 / 1.04, 78.08); confere("superávit ~2", 80 * 1.04 / 1.015 - 80, 2, .05)
confere("q1", serie(.8, .25, 1), 2.5); confere("q1 a", 1 / (1 - .8 * .25), 1.3, .06); confere("q1 c", serie(.8, 0, 1), 5); confere("q4", 50 - .6 * 50, 20)
confere("q7", 60 * 1.05 / 1.02, 61.8, .05); confere("q7 a", 60 * 1.02 / 1.05, 58.3, .05); confere("q7 c", 60 * 1.05, 63)

# ---------- Módulo 4 ----------
dep = 0; r = 5000
for _ in range(3000): dep += r; r *= .92
confere("depósitos", dep, 62500); confere("empréstimos", dep - 5000, 57500); confere("mult mon", 1 / .08, 12.5); confere("reserva 1", .08 * 5000, 400); confere("reserva 2", .08 * 4600, 368); confere("empresta 2", .92 * 4600, 4232)
confere("MV=PY", 7 - 2.5, 4.5); confere("neutra", 2.2 + 3, 5.2); confere("aperto", 6.75 - 5.2, 1.55); confere("ainda contrac.", float(5.75 > 5.2), 1)
confere("real 1", 4 - 3, 1); confere("real 2", 4 - 5, -1); confere("q1", 2000 / .125, 16000); confere("q1 a", 2000 / .125 - 2000, 14000); confere("q1 c", 2000 * 12.5, 25000); confere("q2", 1.8 + 2.5, 4.3)

# ---------- Módulo 6 ----------
confere("trigo And", 12 / 4, 3); confere("trigo Bem", 5 / 2, 2.5); confere("tecido And", 4 / 12, .33); confere("tecido Bem", 2 / 5, .4)
confere("tecido mundo", 10 * 12 - 20 * 5, 20); confere("trigo mundo", -10 * 4 + 20 * 2, 0); confere("preço troca", 110 / 40, 2.75); confere("ganho And", 120 - 110, 10); confere("ganho Bem", 110 - 100, 10)
D = lambda p: 500 - 10 * p
S = lambda p: 50 + 5 * p
integ = lambda f, a, b, n=4000: sum(f(a + (i + .5) * (b - a) / n) for i in range(n)) * (b - a) / n
confere("D20", D(20), 300); confere("S20", S(20), 150); confere("D24", D(24), 260); confere("S24", S(24), 170); confere("imp", D(24) - S(24), 90)
cons, prod, gov = integ(D, 20, 24), integ(S, 20, 24), 4 * (D(24) - S(24)); confere("cons", cons, 1120); confere("prod", prod, 640); confere("gov", gov, 360); confere("dwl", cons - prod - gov, 120)
confere("B", .5 * 20 * 4, 40); confere("D", .5 * 40 * 4, 80); confere("VER", cons - prod, 480)
cons, prod, gov = integ(D, 20, 22.5), integ(S, 20, 22.5), 4 * (D(22.5) - S(22.5)); confere("grande cons.", D(22.5), 275); confere("grande prod.", S(22.5), 162.5); confere("grande imp", gov / 4, 112.5); confere("grande saldo", prod + gov - cons, 121.88)
confere("grande dwl", .5 * 12.5 * 2.5 + .5 * 25 * 2.5, 46.88, .006); confere("grande tt", 1.5 * 112.5, 168.75)
confere("D40", D(40), 100); confere("S40", S(40), 250); confere("D45", D(45), 50); confere("S45", S(45), 275)
cons, prod, gasto = integ(D, 40, 45), integ(S, 40, 45), 5 * (S(45) - D(45)); confere("sub cons", cons, 375); confere("sub prod", prod, 1312.5); confere("sub gasto", gasto, 1125); confere("sub líquido", prod - cons - gasto, -187.5)
confere("42x1,4", 42 * 1.4, 58.8); confere("38x1,4", 38 * 1.4, 53.2); confere("42x1,2", 42 * 1.2, 50.4); confere("38x1,2", 38 * 1.2, 45.6); confere("econ cons", 45.6 - 42, 3.6); confere("arrec", 45.6 - 38, 7.6); confere("perda", 3.6 - 7.6, -4)
confere("q1 Lira", 10 / 5, 2); confere("q1 Mirim", 6 / 2, 3); confere("q2", .5 * 10 * 2 + .5 * 20 * 2, 30); confere("q3", (80 - 10 - 20) * 2, 100); confere("q3 a", 30 * 2, 60); confere("q3 c", 80 * 2, 160)

# ---------- Módulo 7 ----------
confere("eur", 100 * (1.21 / 1.10 - 1), 10); confere("usd", 100 * ((1 / 1.21) / (1 / 1.10) - 1), -9.09); confere("nom", 100 * (5.5 / 5 - 1), 10); confere("real", 100 * (1.1 * 1.02 / 1.06 - 1), 5.85); confere("infl neutra", 100 * (1.1 * 1.02 - 1), 12.2)
ml = lambda wx, ex, wm, em: wx * ex + wm * (em - 1)
confere("ML", ml(.4, .6, .6, .7), .06, 1e-9); confere("ML 2", ml(.4, .6, .6, .5), -.06, 1e-9); confere("ML efeito", 10 * ml(.4, .6, .6, .7), .6, 1e-9)
confere("q1", 100 * (1.15 / 1.0925 - 1), 5.26); confere("q1 base", 100 * (1.0925 / 1.15 - 1), -5); confere("q2", 100 * (1.04 * 1.02 / 1.07 - 1), -.9, .05); confere("q2 c", 100 * (1.04 * 1.07 / 1.02 - 1), 9, .15); confere("q3", ml(.5, .3, .5, .5), -.1, 1e-9)

# ---------- Módulo 8 ----------
e4 = 5e-5
confere("conv", 200000 * 1.15, 230000); confere("BRL/EUR", 5.4 * 1.15, 6.21, e4); confere("JPY/CHF", 150 / .8, 187.5); confere("USD/CHF", 1 / .8, 1.25)
usd = 1e6 / 5.4; eur = usd / 1.15; brl = eur * 6.3; confere("tri usd", usd, 185185.19); confere("tri eur", eur, 161030.60); confere("tri brl", brl, 1014492.75); confere("tri ganho", brl - 1e6, 14492.75); confere("tri %", 100 * (6.3 / 6.21 - 1), 1.45)
F = lambda s, a, b, t=1: s * (1 + a * t) / (1 + b * t)
confere("F eur", F(1.2, .05, .02), 1.2353, e4); confere("F jpy", F(150, .01, .045, .25), 148.70); confere("F cont", 1.2 * math.exp(.03), 1.2365, e4)
g = 1.25 / 1.24 * 1.02; confere("GBP fator", g, 1.02823, 5e-6); confere("GBP i", 100 * (g - 1) / .5, 5.65)
confere("arb usd", 1.2e6 * 1.05, 1260000); confere("arb custo", 1.02e6 * 1.22, 1244400); confere("arb lucro", 1.2e6 * 1.05 - 1.02e6 * 1.22, 15600)
confere("pts BRL", 5.4 + 1350 / 1e4, 5.535, e4); confere("prêmio", 100 * .135 / 5.4, 2.5); confere("pts JPY", 100 * (F(150, .01, .045, .25) - 150), -130, .5); confere("% JPY", 100 * (F(150, .01, .045, .25) / 150 - 1), -.87); confere("aprox", (1 - 4.5) * .25, -.875); confere("GBP desc", 1.25 * (1 - .008), 1.24, e4)
confere("q1", 1.3 * .65, .845, e4); confere("q1 c", 1.3 / .65, 2); confere("q2", 10.8 / 9, 1.2, e4); confere("q2 a", 9 / 10.8, .8333, e4); confere("q2 c", 9 * 10.8, 97.2)
confere("q3", F(1.08, .04, .025), 1.0958, e4); confere("q3 a", F(1.08, .025, .04), 1.0644, e4); confere("q4", .85 - .0042, .8458, 1e-6); confere("q4 c", .85 + .0042, .8542, 1e-6); confere("q4 a", .85 - .042, .808, 1e-6)
confere("q6", F(20, .08, .03), 20.97); confere("q7", 1e4 * (F(1.5, .06, .02, .5) - 1.5), 297, .5); confere("q7 F", F(1.5, .06, .02, .5), 1.5297, e4); confere("q7 c", 1e4 * (F(1.5, .06, .02) - 1.5), 588, .5); confere("q7 a", 1e4 * (F(1.5, .02, .06, .5) - 1.5), -291, .5); confere("q9", 1 / 1.12, .8929, e4)

# ---------- Simulado ----------
confere("s1", 800 - 650 - 300, -150); confere("s2", 24 / (1 - .25), 32); confere("s2 a", 24 * 1.25, 30); confere("s2 c", 24 * 4, 96); confere("s3", 90 ** 2, 8100)
confere("s5 mult", serie(.9, .3, 1), 2.7); confere("s5", serie(.9, .3, 18), 48.6, .05); confere("s5 b", serie(.9, .3, 20), 54.1, .05); confere("s5 c", serie(.9, 0, 18), 180); confere("s6", 2.5 + 2, 4.5)
confere("s9 a", .5 * 18 * 6 + .5 * 30 * 6, 144); confere("s9 b", 60 * 6, 360); confere("s9", 144 + 360, 504)
confere("s10", 100 * (8.4 / 8 * 1.06 / 1.03 - 1), 8.1, .05); confere("s10 a", 100 * (1.05 * 1.03 / 1.06 - 1), 2.0, .05); confere("s10 c", 100 * (1.05 * 1.03 * 1.06 - 1), 14.6, .05)
confere("s12", 18 * 1.25, 22.5); confere("s12 b", 18 / 1.25, 14.4); confere("s12 a", 1.25 / 18, .0694, e4)
confere("s13 F", F(1.35, .03, .05, .25), 1.3433, e4); confere("s13", 1e4 * (F(1.35, .03, .05, .25) - 1.35), -67, .5); confere("s13 a", 1e4 * (F(1.35, .03, .05) - 1.35), -257, .5)
confere("peso min", .06 * 180, 11, .3); confere("peso max", .09 * 180, 16, .3)
fim()
