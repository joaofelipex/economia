"""Conta da parte 2 de Ética (o restante é conceitual): distribuição do Caso 6 do Módulo 10, em mil ações."""
from base import confere, fim
melhores_clientes, demais_clientes, marido = 10, 28, 2
confere("ações distribuídas", melhores_clientes + demais_clientes + marido, 40)
fim()
