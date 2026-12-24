#import "estilo.typ": *

== Apêndice E --- Demonstrações

Este apêndice reúne as demonstrações dos resultados centrais do livro, para o leitor que deseja ver de onde vêm as fórmulas. Cada uma supõe apenas álgebra e, quando indicado, derivadas. Os símbolos são os do Apêndice A.

=== E.1 VPL e TIR em projetos convencionais (Capítulo 5)

#proposicao("unicidade da TIR e coincidência com o VPL")[
  Seja um projeto convencional, com $F_0 < 0$ e $F_t >= 0$ para $t = 1, dots, n$, com pelo menos um $F_t > 0$. Então $"VPL"(r) = sum_(t=0)^n F_t (1 + r)^(-t)$ tem uma única raiz $"TIR" > -1$, e, para $r > -1$, $"VPL"(r) > 0$ se e somente se $r < "TIR"$.
]

*Demonstração.* Para $r > -1$, cada termo $F_t (1 + r)^(-t)$ com $t >= 1$ é não crescente em $r$, e estritamente decrescente quando $F_t > 0$; o termo $F_0$ é constante. Logo $"VPL"(r)$ é estritamente decrescente. Quando $r -> -1^+$, os termos positivos crescem sem limite e $"VPL" -> +infinity$; quando $r -> infinity$, $"VPL" -> F_0 < 0$. Pela continuidade e pela monotonicidade, há exatamente um $r$ em que $"VPL" = 0$, e o VPL é positivo à esquerda e negativo à direita dele. $square$

Com fluxos não convencionais (mais de uma troca de sinal), a monotonicidade falha e podem existir várias raízes, como no exemplo da mina da Seção 5.3.

=== E.2 Modigliani e Miller sem impostos (Capítulo 8)

#proposicao("as duas proposições")[
  Em mercados perfeitos, com dívida sem risco ao custo $r_D$ e fluxos operacionais perpétuos $X$ iguais nas empresas $U$ (sem dívida) e $L$ (com dívida $D$): (I) $V_L = V_U$; (II) $r_E = r_0 + (r_0 - r_D) D / E$.
]

*Demonstração de (I), por arbitragem.* Um investidor que compra a fração $alpha$ das ações de $L$ paga $alpha E_L$ e recebe $alpha (X - r_D D)$. Alternativamente, compra a fração $alpha$ das ações de $U$ e toma emprestado $alpha D$ (alavancagem caseira): paga $alpha V_U - alpha D$ e recebe $alpha X - alpha r_D D$. Os dois recebem o mesmo fluxo em todos os cenários, e portanto devem custar o mesmo: $alpha E_L = alpha V_U - alpha D$, isto é, $V_U = E_L + D = V_L$. Se os custos diferissem, haveria lucro sem risco e sem capital próprio, e a arbitragem o eliminaria.

*Demonstração de (II).* Os fluxos esperados pagos aos provedores de capital de $L$ são $E r_E + D r_D$, e os de $U$, $V_U r_0 = X$. Como são os mesmos fluxos operacionais, $E r_E + D r_D = V_U r_0$. Com $V_U = V_L = E + D$:
$ E r_E = (E + D) r_0 - D r_D quad => quad r_E = r_0 + (r_0 - r_D) D / E. quad square $

Como consequência, o WACC é $(E r_E + D r_D) / (E + D) = r_0$ para qualquer $D \/ E$.

=== E.3 Modigliani e Miller com impostos (Capítulo 8)

#proposicao("valor, custo do capital próprio e WACC")[
  Com alíquota $t$ sobre o lucro, juros dedutíveis e dívida perpétua $D$ a $r_D$, (I) $V_L = V_U + t D$; (II) $r_E = r_0 + (r_0 - r_D)(1 - t) D / E$; (III) $"WACC" = r_0 (1 - t D \/ V_L)$.
]

*Demonstração.* O fluxo anual dos provedores de capital de $L$ é $(X - r_D D)(1 - t) + r_D D = X (1 - t) + t r_D D$. O primeiro termo é o fluxo de $U$, de valor $V_U = X(1 - t) \/ r_0$. O segundo, a economia fiscal, é perpétuo e tão seguro quanto a dívida: seu valor, descontado a $r_D$, é $t r_D D \/ r_D = t D$. Isso prova (I).

Para (II), o fluxo ao acionista é $(X - r_D D)(1 - t) = r_0 V_U - (1 - t) r_D D$, e é igual a $E r_E$. Como $V_U = V_L - t D = E + (1 - t) D$,
$ E r_E = r_0 E + r_0 (1 - t) D - (1 - t) r_D D quad => quad r_E = r_0 + (r_0 - r_D)(1 - t) D / E. $
Para (III), $"WACC" = [E r_E + (1 - t) D r_D] \/ V_L = r_0 [E + (1 - t) D] \/ V_L = r_0 (V_L - t D) \/ V_L$. $square$

Verificação com o exemplo do Capítulo 8 ($V_U = "2.142,86"$; $D = 600$; $t = 34%$): $V_L = "2.346,86"$ e $"WACC" = 14% times (1 - 204 \/ "2.346,86") = "12,78%"$.

=== E.4 Beta de Hamada (Capítulo 7)

#proposicao("beta alavancado")[
  Se a dívida é sem risco ($beta_D = 0$) e vale o CAPM, $beta_L = beta_U (1 + (1 - t) D \/ E)$.
]

*Demonstração.* Pelo CAPM, $r_E - r_f = beta_L ("ERP")$, $r_0 - r_f = beta_U ("ERP")$ e $r_D - r_f = 0$. Substituindo na Proposição II com impostos do item E.3:
$ beta_L ("ERP") = beta_U ("ERP") + beta_U ("ERP")(1 - t) D / E, $
e dividindo por $"ERP"$ obtém-se o resultado. $square$

Se $beta_D > 0$, o mesmo cálculo dá $beta_L = beta_U + (beta_U - beta_D)(1 - t) D \/ E$, que é menor que o beta de Hamada: ignorar o beta da dívida subestima o beta dos ativos ao desalavancar.

=== E.5 Crescimento sustentável (Capítulo 4)

#proposicao("taxa de crescimento sustentável")[
  Se a empresa retém a fração $b$ do lucro líquido $L$, mantém a razão dívida/patrimônio e o giro do ativo e não emite ações, o maior crescimento dos ativos e das vendas compatível com essa estrutura é $g^* = b "ROE" / (1 - b "ROE")$, com $"ROE" = L \/ "PL"_1$ medido sobre o patrimônio final.
]

*Demonstração.* Com a mesma estrutura de capital, ativo, dívida e patrimônio crescem à mesma taxa $g$. O patrimônio só aumenta pela retenção: $"PL"_1 - "PL"_0 = b L$. Logo $g = b L \/ "PL"_0 = b L \/ ("PL"_1 - b L) = b "ROE" \/ (1 - b "ROE")$. $square$

No caso da Alfa (ROE de 20,3% e retenção de 50%), $g^* = "0,1015" \/ "0,8985" = "11,3%"$, como no Capítulo 4. Com o ROE sobre o patrimônio inicial, a fórmula reduz-se a $g^* = b "ROE"_0$.

=== E.6 Lotes ótimos: Baumol e EOQ (Capítulo 11)

Em ambos os modelos o custo total tem a forma $C(Q) = A \/ Q + B Q$, com $A, B > 0$. A derivada é $C'(Q) = -A \/ Q^2 + B$, que se anula em $Q^* = sqrt(A \/ B)$, e a segunda derivada, $2A \/ Q^3$, é positiva: o ponto é um mínimo. No estoque, $A = D S$ (custo de pedir) e $B = h \/ 2$ (custo de manter o estoque médio), de modo que $Q^* = sqrt(2 D S \/ h)$. No caixa de Baumol, $A = b T$ e $B = i \/ 2$, e $C^* = sqrt(2 b T \/ i)$. No ótimo, os dois componentes são iguais: $A \/ Q^* = B Q^*$, razão pela qual o custo total é pouco sensível a erros em $Q$ (no exemplo do EOQ, $Q = 400$ ou $625$ custa 2,5% acima do mínimo).

=== E.7 Razão de hedge de variância mínima (Capítulo 12)

#proposicao("razão ótima")[
  A posição de $h$ unidades de contrato por unidade de exposição que minimiza a variância do resultado $Delta S - h Delta F$ é $h^* = rho sigma_S \/ sigma_F$, e a redução relativa da variância é $rho^2$.
]

*Demonstração.* $"Var"(Delta S - h Delta F) = sigma_S^2 - 2 h rho sigma_S sigma_F + h^2 sigma_F^2$. A derivada em $h$ é $-2 rho sigma_S sigma_F + 2 h sigma_F^2$, nula em $h^* = rho sigma_S \/ sigma_F$, e a segunda derivada, $2 sigma_F^2$, é positiva. Substituindo, a variância mínima é $sigma_S^2 - rho^2 sigma_S^2 = sigma_S^2 (1 - rho^2)$, e a redução é $rho^2$. $square$

=== E.8 Avaliação neutra ao risco no modelo binomial (Capítulo 6)

#proposicao("preço por replicação")[
  Seja $V$ o valor de um ativo que, em um período, vai a $u V$ ou $d V$, com $d < 1 + r_f < u$. Uma opção com pagamentos $C_u$ e $C_d$ nesses estados vale $C = [p C_u + (1 - p) C_d] \/ (1 + r_f)$, com $p = (1 + r_f - d) \/ (u - d)$.
]

*Demonstração.* Monte uma carteira com $Delta$ unidades do ativo e $B$ em título sem risco, com pagamentos iguais aos da opção:
$ Delta u V + B (1 + r_f) = C_u, quad Delta d V + B (1 + r_f) = C_d. $
Subtraindo, $Delta = (C_u - C_d) \/ (V (u - d))$; e, então, $B = (u C_d - d C_u) \/ ((u - d)(1 + r_f))$. Se a opção custasse mais ou menos que $Delta V + B$, haveria arbitragem; logo $C = Delta V + B$. Substituindo $Delta$ e $B$ e agrupando os termos em $C_u$ e $C_d$ obtém-se a expressão com $p$. $square$

A probabilidade $p$ não é a probabilidade real: é a que faz o retorno esperado do ativo igual à taxa livre de risco, $p u + (1 - p) d = 1 + r_f$. Por isso a avaliação não depende da aversão ao risco nem da probabilidade real de alta.

No exemplo da opção de adiar do Capítulo 6 ($V = 900$; $u = 4 \/ 3$; $d = "0,75"$; $r_f = 10%$; $C_u = 200$; $C_d = 0$): $Delta = 200 \/ 525 = "0,381"$, $B = -"233,77"$ e $C = "0,381" times 900 - "233,77" = "109,09"$, o mesmo valor obtido com $p = "0,60"$.
