"""Conferência dos números publicados. Cada script recalcula os resultados e chama confere(rótulo, calculado, publicado, tol)."""
_n = 0; _erros = []
def confere(rotulo, calculado, publicado, tol=0.005):
    global _n; _n += 1
    if abs(calculado - publicado) > tol: _erros.append((rotulo, calculado, publicado))
def fim():
    print(f"{_n} verificações, {len(_erros)} divergências")
    for e in _erros: print("  DIVERGE", e)
    raise SystemExit(1 if _erros else 0)
