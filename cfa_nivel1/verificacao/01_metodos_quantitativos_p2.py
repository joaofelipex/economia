"""Confere os números dos módulos 7 a 11 e do simulado da parte 2 da apostila 01."""
import itertools
import numpy as np
from scipy import stats as st
from base import confere as c, fim
N, T, Q, FF = st.norm, st.t, st.chi2, st.f
raiz = np.sqrt

# ---------- Módulo 7
c("TLC: P(média<0)", 100*N.cdf(0, .8, 4.8/6), 15.87)
t24 = T.ppf(.975, 24); c("t24", t24, 2.064, 6e-4); m = t24*6/5; c("IC margem", m, 2.48); c("IC inf", 8.4-m, 5.92); c("IC sup", 8.4+m, 10.88)
c("IC z inf", 8.4-1.96*1.2, 6.05); c("IC z sup", 8.4+1.96*1.2, 10.75)
c("tamanho de amostra", (1.96*15/3)**2, 96.04); c("arredonda", np.ceil((1.96*15/3)**2), 97)
k = N.ppf(.95)*.25; c("crítico média", k, .411, 6e-4); c("poder", 100*N.sf(k, .6, .25), 77.5, .06); c("beta", 100*N.cdf(k, .6, .25), 22.5, .06); c("z poder", (.411-.6)/.25, -.755, 1.1e-3)
k = N.ppf(.99)*.25; c("crítico 1%", k, .582, 6e-4); c("poder 1%", 100*N.sf(k, .6, .25), 53, .5)
c("testes múltiplos", 100*(1-.95**20), 64.2, .06)
t = .42/(1.5/6); c("Ipê t", t, 1.68); c("Ipê p bi", 200*T.sf(t, 35), 10.2, .06); c("Ipê p uni", 100*T.sf(t, 35), 5.1, .06)
sp = (19*4+21*5.76)/40; c("sp2", sp, 4.924, 6e-4); se = raiz(sp/20+sp/22); c("se dif", se, .686, 6e-4); c("t dif", .8/se, 1.17)
d = np.array([.8, .3, -.2, 1.1, .5, .9, -.4, .6, .7, 4.5]); c("d média", d.mean(), .88); c("sd", d.std(ddof=1), 1.356, 6e-4); c("se d", d.std(ddof=1)/raiz(10), .4289, 6e-5)
r = st.ttest_1samp(d, 0); c("t par", r.statistic, 2.05); c("p par", 100*r.pvalue, 7.0, .06)
w = st.wilcoxon(d, method="exact"); c("W-", w.statistic, 4); c("p W", 100*w.pvalue, 1.4, .06); c("soma postos", 55-w.statistic, 51)
soma = [sum(x) for x in itertools.product(*[(0, i) for i in range(1, 11)])]; pw = lambda k: 2*np.mean(np.array(soma) <= k); c("W crítico 8 rejeita", pw(8) <= .05, 1); c("W crítico 9 não", pw(9) <= .05, 0)
c("qui2 var", 24*5.2**2/16, 40.56); c("F var", 36/20.25, 1.78)
rt = lambda r, n: r*raiz(n-2)/raiz(1-r*r)
c("corr 30", rt(.35, 30), 1.98); c("corr 40", rt(.35, 40), 2.30); c("t28", T.ppf(.975, 28), 2.048, 6e-4); c("t38", T.ppf(.975, 38), 2.024, 6e-4)
x = np.arange(1, 11); y = np.array([9, 10, 7, 5, 8, 6, 2, 4, 1, 3]); c("soma d2", ((x-y)**2).sum(), 308); rs = st.spearmanr(x, y).statistic; c("Spearman", rs, -.867, 6e-4); c("t Spearman", rt(rs, 10), -4.91); c("rs2", rs**2, .751, 6e-4)
for a, b in zip((x-y)**2, (64, 64, 16, 1, 9, 0, 25, 16, 64, 49)): c("d2", a, b)
O = np.array([[50, 44, 26], [18, 26, 36]]); r = st.chi2_contingency(O, correction=False); c("qui2 ind", r.statistic, 13.85); c("gl", r.dof, 2)
for a, b in zip(r.expected_freq.ravel(), (40.8, 42, 37.2, 27.2, 28, 24.8)): c("esperada", a, b, 1e-9)
for a, b in zip(((O-r.expected_freq)**2/r.expected_freq).ravel(), (2.07, .10, 3.37, 3.11, .14, 5.06)): c("parcela", a, b)
for p, v in ((.95, 1.645), (.975, 1.960), (.995, 2.576), (.90, 1.282), (.99, 2.326)): c("z", N.ppf(p), v, 6e-4)
for g, vs in {8: (1.860, 2.306, 3.355), 9: (1.833, 2.262, 3.250), 15: (1.753, 2.131, 2.947), 24: (1.711, 2.064, 2.797), 35: (1.690, 2.030, 2.724), 40: (1.684, 2.021, 2.704)}.items():
    for p, v in zip((.95, .975, .995), vs): c(f"t{g}", T.ppf(p, g), v, 6e-4)
for g, v in ((2, 5.991), (20, 31.410), (24, 36.415)): c("qui2 tab", Q.ppf(.95, g), v, 6e-4)
c("F30 5%", FF.ppf(.95, 30, 30), 1.841, 6e-4); c("F30 2,5%", FF.ppf(.975, 30, 30), 2.074, 6e-4)
c("q7.1", 6/raiz(144), .50); c("q7.1a", 6/144, .04)
for f, a, b in ((2.131, 2.87, 7.13), (1.96, 3.04, 6.96), (1.753, 3.25, 6.75)): c("q7.3 inf", 5-f, a); c("q7.3 sup", 5+f, b)
c("q7.8", 20*.003/.0018, 33.33); c("q7.8a", .003/.0018, 1.67)
c("q7.10", rt(.4, 27), 2.18); c("q7.10a", .4*5, 2.0); c("q7.10c", 2/.84, 2.38); c("t25", T.ppf(.975, 25), 2.060, 6e-4)

# ---------- Módulo 8
p = np.array([.25, .5, .25]); A = np.array([-10, 12, 26.]); B = np.array([6, 7, 2.])
ea, eb = p@A, p@B; va, vb = p@(A-ea)**2, p@(B-eb)**2; cv = p@((A-ea)*(B-eb))
for n, a, b in (("EA", ea, 10), ("EB", eb, 5.5), ("varA", va, 166), ("varB", vb, 4.25), ("cov", cv, -15), ("sA", va**.5, 12.88), ("sB", vb**.5, 2.06), ("rho", cv/raiz(va*vb), -.56)): c(n, a, b)
for a, b in zip((A-ea)*(B-eb), (-10, 3, -56)): c("produto", a, b)
c("raiz 166x4,25", raiz(166*4.25), 26.56); c("covs 100 ativos", 100*99/2, 4950)
w = np.array([.5, .3, .2]); s = np.array([.18, .10, .05]); C = np.array([[1, .4, .1], [.4, 1, .2], [.1, .2, 1]]); V = np.outer(s, s)*C
c("3 ativos var", w@V@w, .01156, 1e-9); c("3 ativos dp", 100*raiz(w@V@w), 10.75); c("média dp", 100*w@s, 13.0); c("diag", (w**2)@(s**2), .0091, 1e-9); c("cruz", w@V@w-(w**2)@(s**2), .00246, 1e-9)
def cart(wa, rho, sa=.20, sb=.08, e1=.12, e2=.06): return wa*e1+(1-wa)*e2, raiz(max(0, wa**2*sa**2+(1-wa)**2*sb**2+2*wa*(1-wa)*rho*sa*sb))
for rho, v in ((1, 14), (.5, 12.49), (.1, 11.14), (0, 10.77), (-1, 6)): c("dp x rho", 100*cart(.5, rho)[1], v)
c("w rho -1", 100*8/28, 28.6, .06); c("E rho -1", 100*cart(8/28, -1)[0], 7.7, .05); c("dp rho -1", cart(8/28, -1)[1], 0, 1e-7)
for n, v in ((10, 15.9), (50, 13.9)): c("n ativos", 100*raiz(.09/n+(1-1/n)*.018), v, .06)
c("limite", 100*raiz(.018), 13.4, .06)
from scipy.optimize import minimize_scalar
mv = minimize_scalar(lambda q: cart(q, .1)[1], bounds=(0, 1), method="bounded", options={"xatol": 1e-10}).x; e, sd = cart(mv, .1); c("w mv", 100*mv, 11.1, .06); c("E mv", 100*e, 6.67); c("var mv", sd**2, .005867, 6e-7); c("dp mv", 100*sd, 7.66); c("Sharpe mv", (e-.03)/sd, .479, 6e-4)
tg = minimize_scalar(lambda q: -(cart(q, .1)[0]-.03)/cart(q, .1)[1], bounds=(0, 1), method="bounded", options={"xatol": 1e-10}).x; e, sd = cart(tg, .1); c("w tang", 100*tg, 33.3, .06); c("E tang", 100*e, 8, .005); c("dp tang", 100*sd, 8.94); c("Sharpe tang", (e-.03)/sd, .559, 6e-4); c("var tang", sd**2, .008, 1e-6)
e, sd = cart(.6, .1); c("60% E", 100*e, 9.6); c("60% dp", 100*sd, 12.72); c("60% S", (e-.03)/sd, .519, 6e-4)
for a_, wv, ev, sv in ((8, 78.1, 6.91, 6.99), (4, 156.3, 10.81, 13.98)):
    q = minimize_scalar(lambda z: -(.03+z*.05-.5*a_*z*z*.008), bounds=(0, 3), method="bounded", options={"xatol": 1e-9}).x; c("w*", 100*q, wv, .06); c("E*", 100*(.03+q*.05), ev); c("dp*", 100*q*raiz(.008), sv)
c("CML incl", 7/16, .4375, 1e-9); c("CML 12", 4+7/16*12, 9.25); c("CML 125", 4+1.25*7, 12.75); c("CML dp", 1.25*16, 20); c("CML 6%", 1.25*11-.25*6, 12.25); c("incl 6%", 5/16, .3125, 1e-9)
c("q8.1", 100*cart(.7, .2, .15, .25)[1], 14.07); c("q8.1a", 100*raiz(.49*.0225+.09*.0625), 12.9, .05); c("q8.1c", .7*15+.3*25, 18)
c("q8.2", .0084/.028, .30); c("q8.2b", .0084/.04, .21); c("q8.2a", .14*.2, .03)
q = (.0225-.01)/(.04+.0225-.02); c("q8.4", 100*q, 29.4, .06); c("q8.4c", 100-100*q, 71, .5); c("q8.4a", 100*.0125/.0625, 20)
for e, s_, u in ((.09, .12, .054), (.12, .20, .020), (.15, .28, -.046)): c("q8.6", e-2.5*s_**2, u, 1e-9)
c("q8.8", 3+7/14*21, 13.5); c("q8.8a", 7/14*21, 10.5); c("q8.8c", 1.5*10, 15)

# ---------- Módulo 9
R = np.array([[1.2, .3], [-2.5, .4], [.8, -.6], [-1.0, -.7], [2.0, .1], [-3.1, -.5], [.4, .6], [-.6, .2], [1.5, -.2], [-1.8, .9]])@np.array([.6, .4])
for a, b in zip(R, (.84, -1.34, .24, -.88, 1.24, -2.06, .48, -.28, .82, -.72)): c("hist", a, b, 1e-9)
for a, b in zip(np.sort(R), (-2.06, -1.34, -.88, -.72, -.28, .24, .48, .82, .84, 1.24)): c("ordem", a, b, 1e-9)
c("VaR 20%", -np.sort(R)[1]*1e4, 13400, .01); c("posição 500", .05*500, 25)
o = np.array([2, -1, 4, 0, 5.]); c("média", o.mean(), 2); c("dp", o.std(ddof=1), 2.55); c("se", o.std(ddof=1)/raiz(5), 1.14)
rs = [[4, 4, 0, 2, 5], [-1, 0, 2, -1, 5], [5, 2, 2, 4, -1], [0, -1, -1, 4, 2], [4, 5, 2, 5, 0]]; ms = np.array([np.mean(a) for a in rs])
for a, b in zip(ms, (3, 1, 2.4, .8, 3.2)): c("reamostra", a, b, 1e-9)
c("média boot", ms.mean(), 2.08); c("ss boot", ((ms-ms.mean())**2).sum(), 5.008, 1e-6); c("se boot", ms.std(ddof=1), 1.12)
c("z inversa", N.ppf(.8413), 1.0); c("z2", .6*1+raiz(1-.36)*-.5, .2)
S = 100
for z, v in ((.5, 107.25), (-1.2, 97.04), (.3, 102.02), (.9, 113.88)): S *= np.exp((.1-.02)*.25+.2*raiz(.25)*z); c("trajetória", S, v)
c("exp .13", 100*np.exp(.13), 113.88)
rng = np.random.default_rng(2027); F_ = 100*np.exp((.08/252+.2/raiz(252)*rng.standard_normal((10000, 252))).sum(axis=1))
c("MC mediana", np.median(F_), 107.73); c("MC P<80", 100*(F_ < 80).mean(), 6.3, .05); c("mediana exata", 100*np.exp(.08), 108.33); c("P<80 exata", 100*N.cdf((np.log(.8)-.08)/.2), 6.5, .05)
g = np.array([0, 8.4, 3.1, 0, 12.5]); c("asiática", g.mean(), 4.8); c("vp", g.mean()*np.exp(-.05), 4.57); c("dp pag", g.std(ddof=1), 5.50); c("se pag", g.std(ddof=1)/raiz(5), 2.46); c("se 10 mil", g.std(ddof=1)/100, .055, 6e-4)
c("se MC", 12/100, .12); c("ic MC", 1.96*.12, .24); c("se 40 mil", 12/200, .06)
c("q9.3", 200*.02, 4); c("q9.3 lista", [95, 88, 80, 71, 66, 60][3], 71); c("q9.3 a", 5/200*100, 2.5)
c("q9.5", 2500*(.4/.1)**2, 40000); c("q9.5a", .4/raiz(2), .28)
c("q9.6", 50*np.exp(.12-.045-.15), 46.39); c("q9.6c", 50*np.exp(.12-.15), 48.52); c("q9.6a", 50*np.exp(-.15), 43.04)

# ---------- Módulo 10
X = np.array([2, 4, 6, 8, 8, 10, 12, 14.]); Y = np.array([6, 9, 12, 9, 9, 8, 13, 14.]); L = st.linregress(X, Y); n = 8
c("b1", L.slope, .5, 1e-9); c("b0", L.intercept, 6, 1e-9); H = L.intercept+L.slope*X; E = Y-H
for a, b in zip(H, (7, 8, 9, 10, 10, 11, 12, 13)): c("previsto", a, b, 1e-9)
for a, b in zip(E, (-1, 1, 3, -1, -1, -3, 1, 1)): c("resíduo", a, b, 1e-9)
sse, sst = E@E, ((Y-10)**2).sum(); c("SSE", sse, 24, 1e-9); c("SST", sst, 52, 1e-9); c("SSR", sst-sse, 28, 1e-9); c("R2", 100*L.rvalue**2, 53.8, .06); see = raiz(sse/6); c("SEE", see, 2, 1e-9); F1 = (sst-sse)/(sse/6); c("F", F1, 7, 1e-9)
c("F crit", FF.ppf(.95, 1, 6), 5.987, 6e-4); c("se b1", L.stderr, .189, 6e-4); c("t b1", L.slope/L.stderr, 2.65); c("t2", 2.646**2, 7.0); c("t6", T.ppf(.975, 6), 2.447, 6e-4); c("t6 1%", T.ppf(.995, 6), 3.707, 6e-4)
c("ic b1 inf", .5-T.ppf(.975, 6)*L.stderr, .04); c("ic b1 sup", .5+T.ppf(.975, 6)*L.stderr, .96); c("se b0", L.intercept_stderr, 1.669, 6e-4); c("t b0", 6/L.intercept_stderr, 3.59)
sf = lambda q: see*raiz(1+1/n+(q-8)**2/112); c("dentro da raiz", (sf(12)/2)**2, 1.2679, 6e-5); c("sf", sf(12), 2.252, 6e-4); mg = T.ppf(.975, 6)*sf(12); c("margem", mg, 5.51); c("inf", 12-mg, 6.5, .05); c("sup", 12+mg, 17.5, .05); c("sf média", sf(8), 2.121, 6e-4)
c("dummy t", .9/.36, 2.5); c("dummy média", .5+.9, 1.4); c("t34", T.ppf(.975, 34), 2.032, 6e-4)
c("log-lin", 100*(np.exp(.08)-1), 8.33); c("prev", np.exp(4.2+.4), 99.5, .05); c("lin-log", 3*np.log(1.1), .29)
cv, vm, vi, n = .00288, .0024, .0064, 60; b = cv/vm; r2 = cv**2/vm/vi; c("beta", b, 1.2, 1e-9); c("alfa", 1.10-b*.75, .20, 1e-9); c("R2 capm", r2, .54, 1e-9)
see = raiz((1-r2)*vi*(n-1)/(n-2)); sb = see/raiz(vm*(n-1)); sa = 100*see*raiz(1/n+.0075**2/(vm*(n-1))); c("se beta", sb, .145, 6e-4); c("se alfa", sa, .715, 6e-4)
c("t beta0", 1.2/.145, 8.28); c("t beta1", .2/.145, 1.38); c("t alfa", .2/.715, .28); c("t58", T.ppf(.975, 58), 2.002, 6e-4); c("ic beta", 1.2-2.002*sb, .91); c("ic beta s", 1.2+2.002*sb, 1.49); c("CAPM", 4+1.2*5.5, 10.6)
c("q10.1", 9-1.5*4, 3); c("q10.1b", 9-4/1.5, 6.3, .05); c("q10.1c", 9+6, 15)
c("q10.3", raiz(240/30), 2.83); c("q10.3a", raiz(240/32), 2.74); c("q10.3c", 240/30, 8)
c("q10.5", (.85-1)/.1, -1.5, 1e-9); c("q10.5c", 8.5, .85/.1, 1e-9); c("q10.7", 100*(np.exp(.06)-1), 6.2, .05); c("q10.8", .4+1.1, 1.5); c("q10.9", .6*30/18, 1); c("q10.9a", .6*18/30, .36); c("q10.10", 3.2**2, 10.24); c("q10.10c", 3.2*10, 32)

# ---------- Módulo 11
vp, fp, fn, vn = 70, 50, 30, 850; c("total", vp+fp+fn+vn, 1000); c("acurácia", 100*(vp+vn)/1000, 92.0); c("precisão", 100*vp/(vp+fp), 58.3, .06); c("sensibilidade", 100*vp/(vp+fn), 70); c("ingênua", 100*(fp+vn)/1000, 90); c("300 testes", 300*.05, 15)

# ---------- Simulado
for f, a, b in ((1.645*.3, .71, 1.69), (1.96*.3, .61, 1.79), (1.645*3, -3.74, 6.14)): c("s1", 1.2-f, a, .0051); c("s1", 1.2+f, b, .0051)
c("s2", 1-.25, .75); c("s4", 100*raiz(.16*.01+.36*.04+.48*.006), 13.74); c("s4a", 100*raiz(.16*.01+.36*.04), 12.65); c("s4c", .4*10+.6*20, 16)
c("s5", 100*.06/(2.5*.04), 60); c("s5b", 100*.09/.1, 90); c("s5c", 100*.06/(.5*2.5*.04), 120); c("s8", -raiz(180/500), -.6); c("s9", .9-1.3*.6, .12)
fim()
