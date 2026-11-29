#heading(level: 1, numbering: none)[Apêndice A — Formulário]

Resumo das principais fórmulas do livro, agrupadas por área. Em todas, as taxas devem estar em *fração* (por exemplo, 0,10 para 10%) e na *mesma unidade de tempo* dos períodos.

#heading(level: 2, numbering: none)[A.1 Matemática financeira]

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Montante (juros compostos)], [$M = C (1 + i)^n$],
  [Valor presente], [$"VP" = M / (1 + i)^n$],
  [Juros simples], [$M = C (1 + i n)$],
  [Capitalização contínua], [$M = C e^(r t)$],
  [Taxa equivalente], [$i_s = (1 + i_a)^(1 / k) - 1$],
  [Taxa efetiva de uma nominal], [$(1 + j / m)^m - 1$],
  [Taxa real (Fisher)], [$r = (1 + n) / (1 + pi) - 1$],
  [Tempo para dobrar], [$n = ln 2 / ln(1 + i) approx 72 / i$],
  [Valor presente de série postecipada], [$"VP" = P (1 - (1 + i)^(-n)) / i$],
  [Valor futuro de série], [$"VF" = P ((1 + i)^n - 1) / i$],
  [Parcela (Price)], [$P = "VP" times i / (1 - (1 + i)^(-n))$],
  [Perpetuidade], [$"VP" = P / i$ ou $P_1 / (i - g)$],
  [VPL], [$"VPL" = sum F_t / (1 + k)^t$],
  [Valor anual equivalente], [$"VAE" = "VPL" / a_(n,k)$],
  [Parcela para uma meta], [$"PMT" = "VF" times i / ((1 + i)^n - 1)$],
)

#heading(level: 2, numbering: none)[A.2 Renda fixa]

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Preço de zero cupom (base 252)], [$"PU" = "VN" / (1 + i)^("du" / 252)$],
  [Preço de título com cupom], [$P = sum F_t / (1 + y)^t$],
  [Duration de Macaulay], [$D = (sum t F_t / (1 + y)^t) / P$],
  [Duration modificada], [$D_("mod") = D / (1 + y)$],
  [DV01], [$D_("mod") times P times 0,0001$],
  [Convexidade], [$C = (sum t (t + 1) F_t / (1 + y)^(t + 2)) / P$],
  [Variação de preço], [$Delta P / P approx - D_("mod") Delta y + 1 / 2 C (Delta y)^2$],
  [Taxa a termo], [$f_(1,2) = (1 + z_2)^2 / (1 + z_1) - 1$],
  [Inflação implícita], [$pi_("impl") = (1 + i_("pré")) / (1 + r_("real")) - 1$],
  [Fator de % do CDI], [$product (1 + p times "TDI"_k)$ com $"TDI" = (1 + "CDI")^(1 / 252) - 1$],
  [Taxa líquida de IR], [$F_L = 1 + (F - 1)(1 - t)$],
  [Equivalente isento], [$p_("iso") = p_("CDB") times (1 - t)$],
  [Perda esperada], [$"PD" times "LGD" times "EAD"$],
)

#heading(level: 2, numbering: none)[A.3 Renda variável e valuation]

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Retorno total], [$R = (P_1 - P_0 + D) / P_0$],
  [Retorno anualizado (CAGR)], [$g = (V_n / V_0)^(1 / n) - 1$],
  [Alta para recuperar uma queda $p$], [$x = 1 / (1 - p) - 1$],
  [P/L, dividend yield, payout], [$P / "LPA"$; $"DPA" / P$; $"DPA" / "LPA"$],
  [EV], [$"EV" = "Valor de mercado" + "Dívida líquida"$],
  [Preço teórico pós-subscrição], [$"TERP" = (N P + M S) / (N + M)$],
  [Gordon], [$P = D_1 / (k - g)$],
  [CAPM], [$k = r_f + beta (r_m - r_f)$],
  [Beta alavancado (Hamada)], [$beta_L = beta_U [1 + (1 - t) D / E]$],
  [WACC], [$E / (E + D) k_e + D / (E + D) k_d (1 - t)$],
  [Valor terminal], [$"VT" = "FCFF"_n (1 + g) / ("WACC" - g)$],
  [P/VP justificado], [$("ROE" - g) / (k_e - g)$],
  [Lucro residual], [$("ROE" - k_e) times "PL"$],
)

#heading(level: 2, numbering: none)[A.4 Carteira, estatística e risco]

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Retorno de carteira], [$mu_p = sum w_i mu_i$],
  [Risco de carteira], [$sigma_p^2 = sum_i sum_j w_i w_j sigma_i sigma_j rho_(i j)$],
  [Mínima variância (2 ativos)], [$w_A^* = (sigma_B^2 - rho sigma_A sigma_B) / (sigma_A^2 + sigma_B^2 - 2 rho sigma_A sigma_B)$],
  [Sharpe], [$(R_p - R_f) / sigma_p$],
  [Treynor], [$(R_p - R_f) / beta_p$],
  [Alfa de Jensen], [$alpha = R_i - [r_f + beta (R_m - r_f)]$],
  [Beta], [$"Cov"(R_a, R_m) / "Var"(R_m)$],
  [Retorno logarítmico], [$ln(P_1 / P_0)$],
  [Anualização da volatilidade], [$sigma_("anual") = sigma_("diária") sqrt(252)$],
  [VaR paramétrico], [$z times sigma_("diária") times sqrt(h) times V$],
  [Intervalo de confiança da média], [$overline(r) plus.minus 1,96 s / sqrt(n)$],
  [Expectativa matemática], [$p G - (1 - p) P$],
  [Kelly], [$f^* = p - (1 - p) / b$],
)

#heading(level: 2, numbering: none)[A.5 Derivativos e câmbio]

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [PU do DI], [$100.000 / (1 + i)^("du" / 252)$],
  [Futuro de ativo com carrego], [$F = S (1 + r + u - y)^T$],
  [Paridade coberta de juros], [$F = S ((1 + r_("BRL")) / (1 + r_("USD")))^T$],
  [Paridade put-call], [$C - P = S - K e^(-r T)$],
  [Black-Scholes (Call)], [$C = S N(d_1) - K e^(-r T) N(d_2)$],
  [Binomial (1 período)], [$C = (q C_u + (1 - q) C_d) / (1 + r)$ com $q = (1 + r - d) / (u - d)$],
  [Retorno em reais de ativo externo], [$(1 + R_("ativo")) (1 + Delta e) - 1$],
  [Custo de dívida em moeda estrangeira], [$(1 + c_("USD")) (1 + Delta e) - 1$],
  [Câmbio real], [$e_("real") = e P^* / P$],
)

#heading(level: 2, numbering: none)[A.6 Contabilidade, macroeconomia e bancos]

#tabela(
  columns: (1.2fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Equação fundamental], [$"Ativo" = "Passivo" + "PL"$],
  [FCO (indireto)], [$"LL" + "Depreciação" plus.minus Delta "NCG"$],
  [FCL], [$"FCO" - "Capex"$],
  [Dupont], [$"ROE" = "Margem" times "Giro" times "Alavancagem"$],
  [ROIC], [$"NOPAT" / "Capital investido"$],
  [Ciclo financeiro], [$"PMR" + "PME" - "PMP"$],
  [PIB (despesa)], [$C + I + G + (X - M)$],
  [Multiplicador keynesiano], [$1 / (1 - c)$],
  [Regra de Taylor], [$i = r^* + pi + alpha (pi - pi^*) + beta y$],
  [Primário estabilizador], [$p^* = b (i - g) / (1 + g)$],
  [Índice de Basileia], [$"PR" / "RWA"$],
  [Alavancagem bancária], [$"Ativo" / "PL"$],
  [Cap rate], [$"Renda líquida" / "Valor do imóvel"$],
)

#heading(level: 2, numbering: none)[A.7 Fórmulas adicionais dos capítulos]

#tabela(
  columns: (1.4fr, 2fr),
  header: ([Conceito], [Fórmula]),
  [Equação de Fisher], [$(1 + i) = (1 + r)(1 + pi^e)$],
  [Equação de Euler (utilidade log)], [$c_2 / c_1 = beta (1 + r)$],
  [Dívida/PIB], [$d_(t+1) = d_t (1 + r) / (1 + g) - "pb"$],
  [Lei de Okun], [$Delta u = -beta (g - g^*)$],
  [Multiplicador monetário], [$M = B (1 + c) / (c + r)$],
  [Teoria quantitativa], [$M V = P Y$],
  [VaR e ES normais], [$"VaR" = z_alpha sigma V$ e $"ES" = sigma phi(z_alpha) / (1 - alpha) V$],
  [Cornish-Fisher], [$z_"CF" = z + (z^2 - 1) S / 6 + (z^3 - 3 z) K / 24 - (2 z^3 - 5 z) S^2 / 36$],
  [EWMA], [$sigma_t^2 = lambda sigma_(t-1)^2 + (1 - lambda) r_(t-1)^2$],
  [Kupiec (razão de verossimilhança)], [$"LR" = -2 [ ln((1-p)^(N-x) p^x) - ln((1-hat(p))^(N-x) hat(p)^x) ]$],
  [Risco de uma carteira equiponderada], [$sigma_p = sigma sqrt(1/n + (1 - 1/n) rho)$],
  [Black-Litterman], [$mu = Pi + tau Sigma P^T (tau P Sigma P^T + Omega)^(-1) (Q - P Pi)$],
  [Retornos de equilíbrio], [$Pi = delta Sigma w$],
  [Carteira tangente], [$w prop Sigma^(-1) (mu - r_f)$],
  [Fórmula do preço a termo], [$F = S e^((r + u - y) T)$],
  [Perda impermanente (produto constante)], [$"PI" = 2 sqrt(r) / (1 + r) - 1$],
  [Prêmio puro com franquia (exponencial)], [$E[(X - d)^+] = m e^(-d/m)$],
  [Credibilidade de Bühlmann], [$P = Z overline(x) + (1 - Z) mu$, $Z = n/(n + k)$],
  [Perda esperada de crédito], [$"EL" = "PD" times "LGD" times "EAD"$],
  [LCR], [$"HQLA" / ("Saídas" - "Entradas") >= 100%$],
  [Z-Score de Altman], [$1,2 X_1 + 1,4 X_2 + 3,3 X_3 + 0,6 X_4 + X_5$],
  [GAO], [$"Margem de contribuição" / "EBIT"$],
  [PMR, PME, PMP], [$"Contas a receber"/"Receita" times 360$; $"Estoques"/"CMV" times 360$; $"Fornecedores"/"CMV" times 360$],
  [Razão de variância], [$"VR"(2) = 1 + rho_1$],
  [Spread de Glosten-Milgrom], [$"spread" = mu (V_H - V_L)$],
  [Lucro por ação após fusão], [$("LL"_A + "LL"_B) / ("Ações"_A + "Ações novas")$],
  [VET (câmbio)], [$("Valor" times "cotação" times (1 + "spread") times (1 + "IOF") + "tarifa") / "Valor"$],
)

#heading(level: 1, numbering: none)[Apêndice B — Glossário]

#set par(justify: false)

- *Ação:* fração do capital social de uma sociedade anônima.
- *Ágio e deságio:* preço acima ou abaixo do valor de referência.
- *Alavancagem:* uso de dívida ou derivativos para ampliar a exposição além do capital próprio.
- *Alfa:* retorno acima do esperado para o risco assumido.
- *Alienação fiduciária:* garantia em que o bem fica em propriedade do credor até a quitação.
- *Amortização:* redução do saldo devedor ou do valor de um ativo ao longo do tempo.
- *ANBIMA:* associação de autorregulação do mercado financeiro e de capitais.
- *Arbitragem:* lucro sem risco explorando diferenças de preço.
- *Ativo:* bens e direitos de uma entidade.
- *Aval e fiança:* garantias pessoais de pagamento por terceiro.
- *B3:* bolsa e infraestrutura do mercado de capitais brasileiro.
- *Backtest:* teste de uma estratégia com dados históricos.
- *Backwardation:* curva de preços futuros abaixo do preço à vista, típica de forte rendimento de conveniência.
- *Bail-in:* absorção de perdas de um banco por seus próprios credores, em vez de dinheiro público (bail-out).
- *Balança comercial:* exportações menos importações de bens.
- *Basileia:* conjunto de padrões internacionais de capital e liquidez para bancos.
- *BDR:* recibo, negociado na B3, de ações estrangeiras.
- *Benchmark:* referência de comparação de desempenho.
- *Beta:* sensibilidade de um ativo ao mercado.
- *Black-Litterman:* modelo que combina retornos de equilíbrio de mercado com opiniões do gestor para gerar carteiras mais estáveis.
- *Bolha:* preço muito acima do valor fundamental, sustentado por expectativa de revenda.
- *Bonificação:* distribuição gratuita de novas ações.
- *Bookbuilding:* coleta de intenções de compra para precificar uma oferta.
- *Call:* opção de compra.
- *Cap table:* tabela de capitalização que mostra a participação de cada sócio e investidor em uma empresa.
- *Capex:* investimento em bens de capital.
- *Capital de giro:* recursos para sustentar a operação do dia a dia.
- *Carry trade:* captar em moeda de juros baixos para aplicar em moeda de juros altos, lucrando com o diferencial se a moeda não se depreciar o suficiente.
- *CDB:* certificado de depósito bancário.
- *CDI:* taxa média dos empréstimos interbancários de um dia.
- *CET:* custo efetivo total do crédito.
- *Ciclo financeiro:* prazo entre o pagamento a fornecedores e o recebimento de clientes (PMR + PME − PMP).
- *Circuit breaker:* interrupção automática de negociações após queda ou alta forte.
- *CMN:* Conselho Monetário Nacional.
- *COE:* certificado de operações estruturadas.
- *Come-cotas:* antecipação semestral de IR em fundos, por redução de cotas.
- *Commodity:* bem padronizado, negociado globalmente.
- *Compulsório:* depósitos que os bancos mantêm no Banco Central.
- *Contango:* curva de preços futuros acima do preço à vista, refletindo custo de carregamento.
- *Contango e backwardation:* futuro acima do spot; futuro abaixo do spot.
- *Convexidade:* curvatura da relação entre preço e yield.
- *Copom:* comitê do Banco Central que define a Selic meta.
- *Correlação:* medida de movimento conjunto, de −1 a +1.
- *Cota:* fração do patrimônio de um fundo.
- *Covenant:* cláusula de proteção ao credor.
- *CPR:* cédula de produto rural.
- *CRA e CRI:* certificados de recebíveis do agronegócio e imobiliários.
- *Curva de juros:* taxas de juros por prazo.
- *Custódia:* guarda e registro de ativos.
- *CVM:* Comissão de Valores Mobiliários.
- *D+2:* dois dias úteis após a negociação (liquidação de ações).
- *Data com e data ex:* última data com direito ao provento e primeira sem direito.
- *Debênture:* título de dívida de empresas.
- *Delta:* sensibilidade do preço de uma opção ao preço do ativo-objeto.
- *DI futuro:* contrato futuro de taxa de juros do CDI.
- *Dívida líquida:* dívida bruta menos caixa.
- *Dividendo:* parcela do lucro distribuída aos acionistas.
- *Drag along:* direito de forçar os demais sócios a vender junto em uma venda de controle.
- *Drawdown:* queda do pico ao vale.
- *DRE:* demonstração do resultado do exercício.
- *Duration:* prazo médio ponderado dos fluxos; mede a sensibilidade a juros.
- *EBIT e EBITDA:* lucro antes de juros e impostos; antes também de depreciação e amortização.
- *ETF:* fundo de índice negociado em bolsa.
- *EV (valor da firma):* valor de mercado mais dívida líquida.
- *EWMA:* média móvel com decaimento exponencial usada para estimar volatilidade.
- *Expected Shortfall:* perda média esperada além do VaR, também chamada de CVaR.
- *FCL:* fluxo de caixa livre.
- *FGC:* Fundo Garantidor de Créditos.
- *FIDC:* fundo que compra direitos creditórios e emite cotas de diferentes riscos (sênior, mezanino e subordinada).
- *FII e Fiagro:* fundos imobiliários e das cadeias agroindustriais.
- *Free float:* parcela das ações em livre circulação.
- *Futuro:* contrato padronizado de compra ou venda a prazo, com ajuste diário.
- *Gama:* variação do delta de uma opção por variação do preço do ativo.
- *Gregas:* sensibilidades do prêmio de uma opção (delta, gama, teta, vega, rô).
- *Hedge:* operação de proteção contra variações adversas.
- *Ibovespa:* principal índice de ações da B3.
- *IGP-M e IPCA:* índices de preços (FGV e IBGE).
- *Inflação:* aumento generalizado de preços.
- *Informação privilegiada:* informação relevante ainda não pública.
- *Interchange:* tarifa de intercâmbio paga pelo credenciador ao emissor do cartão em cada compra.
- *IOF:* imposto sobre operações financeiras.
- *IPO:* oferta pública inicial de ações.
- *JCP:* juros sobre capital próprio.
- *Juros compostos:* juros sobre o capital e sobre os juros acumulados.
- *Lastro:* ativo que garante um título.
- *LCA, LCI e LF:* letras de crédito do agronegócio e imobiliário; letra financeira.
- *Lei de Okun:* relação empírica entre crescimento do PIB e variação do desemprego.
- *Liquidez:* facilidade de converter em dinheiro sem perda relevante.
- *Marcação a mercado:* avaliação pelo preço atual de mercado.
- *Margem de garantia:* depósito exigido em operações com derivativos.
- *MDR:* taxa de desconto cobrada do lojista pela aceitação de cartões.
- *Moat:* vantagem competitiva duradoura.
- *MOIC:* múltiplo do capital investido: distribuições divididas pelo capital chamado.
- *NCG:* necessidade de capital de giro: contas a receber mais estoques menos fornecedores.
- *Nocional:* valor de referência de um derivativo.
- *OPA:* oferta pública de aquisição de ações.
- *Opção:* direito de comprar (call) ou vender (put) a preço fixo.
- *Open Finance:* compartilhamento de dados financeiros com consentimento.
- *P/L e P/VP:* preço sobre lucro e sobre valor patrimonial.
- *Passivo:* obrigações com terceiros.
- *Patrimônio líquido:* diferença entre ativos e passivos.
- *Payout:* parcela do lucro distribuída.
- *Perda impermanente:* perda do provedor de liquidez de um pool em relação a apenas manter os ativos.
- *PGBL e VGBL:* planos de previdência privada aberta.
- *PIB:* valor da produção final de uma economia em um período.
- *Pix:* sistema de pagamentos instantâneos do Banco Central.
- *Preferência de liquidação:* direito do investidor de receber primeiro, na venda ou liquidação, o valor do aporte ou a participação convertida (o maior).
- *Prêmio:* preço de uma opção ou de um seguro.
- *Price e SAC:* sistemas de amortização com parcelas fixas e com amortização constante.
- *Produto constante:* regra x·y = k de criadores de mercado automáticos em finanças descentralizadas.
- *PTAX:* cotação média do dólar calculada pelo Banco Central.
- *Put:* opção de venda.
- *Rating:* nota de risco de crédito.
- *Rebalanceamento:* retorno aos pesos-alvo de uma carteira.
- *Renda fixa e renda variável:* empréstimo com regra de remuneração conhecida; participação com retorno incerto.
- *Repasse cambial (pass-through):* parcela da depreciação cambial que chega aos preços.
- *ROE e ROIC:* retorno sobre o patrimônio e sobre o capital investido.
- *Selic:* taxa básica de juros da economia brasileira.
- *Sharpe:* retorno excedente por unidade de risco.
- *Short (venda a descoberto):* venda de ativo emprestado, apostando na queda.
- *Spread:* diferença entre duas taxas ou entre compra e venda.
- *Spread efetivo:* custo pago por quem executa uma ordem: duas vezes a diferença entre o preço e o ponto médio.
- *Stop:* ordem de gatilho para limitar perdas ou realizar ganhos.
- *Suitability:* adequação do produto ao perfil do investidor.
- *Swap:* troca de fluxos entre duas partes.
- *Tag along:* direito de venda de minoritários pelo preço pago ao controlador.
- *Taxa real:* taxa descontada da inflação.
- *Tesouro Direto:* programa de venda de títulos públicos a pessoas físicas.
- *TIR:* taxa que zera o valor presente líquido.
- *TR:* taxa referencial.
- *Unit:* certificado que reúne ações de uma empresa.
- *Valor presente:* valor de um fluxo futuro descontado a uma taxa.
- *VaR:* valor em risco.
- *Vesting:* aquisição gradual de ações ou opções ao longo do tempo, com eventual período de carência (cliff).
- *VET:* valor efetivo total: o que se paga por unidade de moeda, com spread, tarifas e impostos.
- *Volatilidade:* intensidade das oscilações de preço.
- *VPL:* valor presente líquido.
- *VWAP:* preço médio ponderado pelo volume negociado.
- *WACC:* custo médio ponderado de capital.
- *Winner's curse:* tendência de o vencedor de um leilão de valor comum ter superestimado o valor e pagar demais.
- *Yield (YTM):* taxa interna de retorno de um título mantido até o vencimento.
- *Zero cupom:* título sem pagamentos intermediários.

#heading(level: 1, numbering: none)[Apêndice C — Siglas e Instituições]

#tabela(
  columns: (auto, 1.7fr),
  header: ([Sigla], [Significado]),
  [ANBIMA], [Associação Brasileira das Entidades dos Mercados Financeiro e de Capitais],
  [ANCORD], [Associação Nacional das Corretoras e Distribuidoras (certificação de assessores)],
  [B3], [Brasil, Bolsa, Balcão],
  [BCB], [Banco Central do Brasil],
  [BSM], [BM&FBovespa Supervisão de Mercados],
  [CAM], [Câmara de Arbitragem do Mercado],
  [CFC], [Conselho Federal de Contabilidade],
  [CMN], [Conselho Monetário Nacional],
  [CNPC], [Conselho Nacional de Previdência Complementar],
  [CNSP], [Conselho Nacional de Seguros Privados],
  [COAF], [Conselho de Controle de Atividades Financeiras],
  [Copom], [Comitê de Política Monetária],
  [CPC], [Comitê de Pronunciamentos Contábeis],
  [CVM], [Comissão de Valores Mobiliários],
  [FGC], [Fundo Garantidor de Créditos],
  [FGTS], [Fundo de Garantia do Tempo de Serviço],
  [IBGE], [Instituto Brasileiro de Geografia e Estatística],
  [INSS], [Instituto Nacional do Seguro Social],
  [PREVIC], [Superintendência Nacional de Previdência Complementar],
  [SUSEP], [Superintendência de Seguros Privados],
  [SPB], [Sistema de Pagamentos Brasileiro],
  [STR], [Sistema de Transferência de Reservas],
  [FMI], [Fundo Monetário Internacional],
  [BIS], [Banco de Compensações Internacionais],
  [IFRS], [Normas Internacionais de Relatório Financeiro],
  [FATF/GAFI], [Grupo de Ação Financeira Internacional],
)
