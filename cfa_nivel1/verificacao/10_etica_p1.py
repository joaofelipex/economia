"""Contas da parte 1 de Ética: alocações proporcionais (Módulo 5 e simulado)."""
from base import confere, fim
pedidos = {"A": 25000, "B": 15000, "C": 7500, "D": 2500}; obtido = 20000
confere("total pedido", sum(pedidos.values()), 50000); confere("proporção", obtido / sum(pedidos.values()) * 100, 40)
pub = {"A": 10000, "B": 6000, "C": 3000, "D": 1000}
for k, v in pedidos.items(): confere(f"conta {k}", v * obtido / sum(pedidos.values()), pub[k])
confere("total alocado", sum(pub.values()), obtido)
confere("q5 proporção", 28000 / 80000 * 100, 35); confere("q5 certa", 12000 * 28000 / 80000, 4200); confere("q5 partes iguais", 28000 / 3, 9333, 0.5)
confere("simulado certa", 6000 * 10000 / 40000, 1500); confere("simulado com o pedido do gestor", 6000 * 10000 / 42000, 1429, 0.5)
fim()
