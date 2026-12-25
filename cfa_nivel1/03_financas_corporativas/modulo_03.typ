#import "../estilo.typ": *
== Módulo 3 --- Governança corporativa: conflitos, mecanismos, riscos e benefícios

#objetivos[
  - Explicar como a delegação de decisões e a informação desigual geram conflitos e custos de agência.
  - Reconhecer os conflitos entre acionistas e gestores, entre controladores e minoritários e entre acionistas e credores.
  - Associar cada conflito aos mecanismos que o atenuam: assembleia, conselho, comitês, contratos, leis, auditoria e pressão do mercado.
  - Medir a distância entre poder de voto e participação econômica.
  - Relacionar a qualidade da governança a risco operacional, risco jurídico, custo da dívida e valor da empresa.
]

=== 3.1 A relação de agência

Quem não tem tempo, conhecimento ou escala para decidir contrata alguém que decida em seu nome. O cliente contrata o corretor, o réu contrata o advogado, o acionista elege o conselho. Em todos esses casos existe uma *relação entre principal e agente* (#emph[principal–agent relationship]): o principal delega, e o agente decide. O problema surge quando se somam duas condições: os interesses divergem e o principal não observa tudo o que o agente sabe ou faz. A segunda condição chama-se *assimetria de informação* (#emph[information asymmetry]). Se os interesses fossem iguais, a falta de informação não faria mal; se a observação fosse perfeita, a divergência seria punida na hora.

#definicao("custos de agência")[
  Os *custos de agência* (#emph[agency costs]) são a perda de valor causada pelo conflito entre principal e agente. Na formulação de Jensen e Meckling (1976), têm três partes: gastos de *monitoramento* pelo principal, como auditoria; gastos de *garantia* (#emph[bonding]) assumidos pelo agente para inspirar confiança; e a *perda residual*, isto é, o valor que ainda se perde porque não compensa eliminar todo desvio.
]

O nível ótimo de fiscalização não é o máximo. Vale a pena monitorar enquanto cada \$~1 adicional de controle evita mais de \$~1 de perda. A assimetria também aumenta o retorno exigido: quanto mais difícil é saber o que se passa na empresa, por causa de operações complexas ou pouca transparência, maior o desconto aplicado pelo investidor.

=== 3.2 Os conflitos

==== Acionistas e gestores

Os gestores deveriam agir no interesse dos acionistas, que são seus principais por intermédio do conselho. Os desvios têm algumas formas conhecidas:

- *Esforço insuficiente*: supervisão frouxa, decisões adiadas, excesso de cargos externos.
- *Apetite inadequado por risco*: cautela em excesso, quando a remuneração é quase toda fixa, ou ousadia em excesso, quando o gestor recebe muitas opções de compra de ações, que valorizam com a volatilidade e não caem abaixo de zero.
- *Construção de impérios* (#emph[empire building]): aquisições que aumentam o porte da empresa, e com ele o salário e o prestígio do gestor, sem aumentar o valor por ação.
- *Entrincheiramento* (#emph[entrenchment]): decisões que tornam o gestor difícil de substituir, como projetos que só ele domina ou estatutos que dificultam uma aquisição hostil.
- *Benefício próprio* (#emph[self-dealing]): uso de recursos da empresa em proveito pessoal, de mordomias a fraudes.

==== Controladores e minoritários

Em muitas companhias, um acionista ou grupo concentra os votos. A vantagem é a fiscalização: quem tem muito a perder vigia os gestores de perto. A desvantagem é que o problema muda de lugar. O controlador pode decidir em benefício próprio e dividir o custo com os minoritários, por exemplo ao vender insumos à companhia por preço acima do mercado, em uma *transação com partes relacionadas* (#emph[related-party transaction]), ou ao recusar uma oferta vantajosa para todos.

O conflito agrava-se quando voto e dinheiro se separam. Na estrutura de *ação única* (#emph[one share, one vote]), quem tem 30% dos votos arca com 30% das perdas. Em *estruturas de duas classes* (#emph[dual-class structures]), uma classe tem voto múltiplo e fica com os fundadores. As *pirâmides* e participações cruzadas produzem efeito semelhante.

#exemplo("voto, participação econômica e incentivo")[
  A Lume Tecnologia tem 10 milhões de ações classe A, com 10 votos cada, todas da fundadora, e 90 milhões de ações classe B, com 1 voto cada.

  Votos totais: $10 times 10 + 90 = 190$ milhões. Poder de voto da fundadora: $100\/190 = "52,6%"$. Participação econômica: $10\/100 = "10%"$. A diferença entre as duas, de 42,6 pontos, mede o descolamento entre controle e capital.

  Suponha que a fundadora faça a Lume pagar \$~30 milhões acima do valor justo por um serviço de outra empresa sua. Como dona de 10% da Lume, ela perde \$~3 milhões. Como dona única da outra empresa, ganha \$~30 milhões. Ganho líquido: \$~27 milhões, exatamente o que perdem os acionistas da classe B. Se ela tivesse 52,6% do capital, sua perda na Lume seria de \$~15,8 milhões, e o incentivo seria bem menor.
]

==== Acionistas e credores

O Módulo 2 mostrou que o acionista ganha com risco adicional quando a dívida é alta. Além da substituição de ativos, dois comportamentos prejudicam o credor: a *diluição do direito* (#emph[claim dilution]), com nova dívida de igual ou maior prioridade, e a distribuição excessiva de caixa aos acionistas. Há ainda o *subinvestimento* (#emph[debt overhang]): perto da insolvência, os acionistas recusam aportar dinheiro em um bom projeto porque o ganho iria sobretudo para os credores.

==== Outros grupos

Gestores e credores também podem divergir de empregados, clientes e fornecedores: cortes de custo que comprometem a segurança, atrasos de pagamento, exploração de dados pessoais. O governo diverge de todos quando a empresa reduz impostos por meio de estruturas artificiais. Entre os próprios acionistas há conflitos de horizonte, pois alguns desejam caixa imediato, e outros, investimento.

#table(
  columns: (1.05fr, 1.6fr, 1.6fr),
  table.header([Conflito], [Sinal de alerta], [Mecanismos mais diretos]),
  [Gestor contra acionista], [Aquisições sucessivas sem retorno, remuneração desligada do valor], [Conselho independente, remuneração com ações, ativismo, ameaça de aquisição],
  [Controlador contra minoritário], [Partes relacionadas, voto múltiplo, conselho sem independentes], [Voto em separado, regras de listagem, ações judiciais],
  [Acionista contra credor], [Recompras com dívida, mudança brusca de risco], [Cláusulas restritivas, garantias, comitê de credores],
  [Empresa contra empregados], [Rotatividade, acidentes, litígios], [Leis trabalhistas, contratos, sindicato, código de conduta],
  [Empresa contra clientes e fornecedores], [Reclamações, multas, atrasos], [Contratos, garantia de produto, regulação],
)

=== 3.3 O que é governança corporativa

*Governança corporativa* (#emph[corporate governance]) é o sistema de regras, incentivos e controles pelo qual a empresa é dirigida e fiscalizada. Define quem decide o quê, a quem presta contas e o que acontece quando descumpre. Os mecanismos atuam em três frentes: dão voz ao principal, alinham o interesse do agente e aumentam a informação disponível.

=== 3.4 Mecanismos dos acionistas

==== Informação

Demonstrações financeiras auditadas, relatórios da administração e divulgação de remuneração reduzem a assimetria. A *auditoria independente* (#emph[external audit]) dá segurança razoável de que as demonstrações não contêm distorções relevantes. Ela não é uma certificação de bom desempenho nem uma garantia absoluta contra fraude.

==== Assembleia e voto

Na *assembleia geral ordinária* (#emph[annual general meeting], AGM), realizada uma vez por ano, os acionistas recebem as contas e, em geral, elegem conselheiros e aprovam a escolha do auditor. A *assembleia extraordinária* (#emph[extraordinary general meeting], EGM) é convocada quando surge um tema relevante que não pode esperar. As matérias rotineiras são decididas por *resolução ordinária* (#emph[ordinary resolution]), com maioria simples. Mudanças de estatuto, fusões e liquidação pedem *resolução especial* (#emph[special resolution]), com maioria qualificada definida em lei ou no estatuto.

O acionista ausente vota por *procuração* (#emph[proxy]). Quando um grupo dissidente pede procurações para derrotar a administração, há uma *disputa por procurações* (#emph[proxy contest] ou #emph[proxy fight]).

Na eleição do conselho, o *voto simples* (#emph[statutory voting]) dá a cada ação um voto por vaga. No *voto cumulativo* (#emph[cumulative voting]), o acionista pode concentrar todos os votos em um só candidato, o que ajuda a minoria a obter ao menos um assento. O número mínimo de ações para garantir $k$ cadeiras entre $D$ vagas, com $S$ ações votantes, é
$ N_"mín" = (k times S) / (D + 1) + 1 $

#exemplo("minoria e voto cumulativo")[
  A Aroeira tem 12 milhões de ações com voto e cinco cadeiras em disputa. No voto simples, quem tem 51% elege os cinco conselheiros. No voto cumulativo, um grupo garante uma cadeira com $(1 times "12.000.000")\/(5 + 1) + 1 = "2.000.001"$ ações, pouco mais de 16,7% do capital votante. Se a companhia dividir a eleição em anos distintos, com menos vagas por vez, o mínimo sobe: com duas vagas, seriam 4.000.001 ações, ou 33,3%.
]

==== Ativismo, litígio e aquisição

O *ativismo acionário* (#emph[shareholder activism]) reúne as estratégias de quem compra participação para mudar a empresa: cartas públicas, propostas à assembleia, disputa por cadeiras. *Ações judiciais* podem ser movidas por acionistas em nome da companhia, as #emph[derivative suits], para que administradores reparem danos causados a ela.

A ameaça de *aquisição hostil* (#emph[hostile takeover]) também disciplina: se a má gestão derruba o preço, um comprador pode oferecer prêmio direto aos acionistas, por meio de uma *oferta pública de compra* (#emph[tender offer]), e trocar a diretoria. Defesas como a *pílula de veneno* (#emph[poison pill]) e o *conselho escalonado* (#emph[staggered board]), em que só parte das cadeiras é renovada a cada ano, enfraquecem essa disciplina. A mesma defesa, porém, pode dar tempo ao conselho para negociar preço melhor, e por isso deve ser analisada no contexto.

=== 3.5 Conselho de administração e comitês

O conselho é o principal mecanismo interno. Na estrutura de *um nível* (#emph[one-tier board]), conselheiros executivos e não executivos sentam-se no mesmo órgão. Na de *dois níveis* (#emph[two-tier board]), há um conselho de supervisão, sem executivos, e uma diretoria colegiada, separados. Entre os membros, distinguem-se os *executivos*, que trabalham na empresa; os *não executivos*; e os *independentes* (#emph[independent directors]), sem vínculo relevante de trabalho, negócio, parentesco ou propriedade com a companhia, seus gestores ou controladores.

Boas práticas incluem maioria de independentes, separação entre os cargos de presidente do conselho e de principal executivo, diversidade de competências, avaliação periódica e mandatos que não permitam acomodação. Se os cargos de topo estão acumulados, recomenda-se um *conselheiro independente líder* (#emph[lead independent director]).

O conselho divide o trabalho em comitês, que estudam os temas e recomendam decisões. A responsabilidade continua sendo do conselho como um todo.

#table(
  columns: (1fr, 2.6fr),
  table.header([Comitê], [Função principal]),
  [Auditoria (#emph[audit])], [Supervisiona a informação financeira, os controles internos e a auditoria interna\; indica o auditor independente e acompanha seu trabalho],
  [Nomeação e governança (#emph[nominating and governance])], [Busca candidatos ao conselho, planeja a sucessão, zela por políticas e códigos de governança],
  [Remuneração (#emph[remuneration] ou #emph[compensation])], [Propõe a remuneração de executivos e as metas que a condicionam],
  [Risco (#emph[risk])], [Define apetite por risco e acompanha exposições e controles\; comum em bancos e seguradoras],
  [Investimentos (#emph[investment])], [Examina aquisições, alienações e projetos de grande porte],
)

==== Remuneração como alinhamento

A remuneração executiva combina salário, bônus anual e incentivos de longo prazo em ações ou opções. A ideia é que o gestor ganhe quando o acionista ganha, mas o desenho importa. Um bônus preso ao lucro por ação pode ser atingido com recompras. Opções muito fora do dinheiro estimulam apostas. Alguns remédios são metas de retorno sobre o capital, períodos longos de *aquisição do direito* (#emph[vesting]), exigência de manter ações e *cláusula de devolução* (#emph[clawback]), que recupera bônus pagos com base em resultados depois corrigidos. O voto consultivo dos acionistas sobre o tema é o #emph[say on pay].

=== 3.6 Mecanismos dos credores

Os credores não votam, e por isso dependem do contrato e da lei. O contrato de emissão de títulos, a *escritura* (#emph[indenture]), contém *cláusulas restritivas* (#emph[covenants]).

#definicao("cláusulas afirmativas e negativas")[
  *Cláusulas afirmativas* (#emph[affirmative covenants]) dizem o que o devedor deve fazer: entregar demonstrações no prazo, manter seguro, pagar impostos. *Cláusulas negativas* (#emph[negative covenants]) dizem o que ele não pode fazer: tomar dívida acima de um limite, vender ativos essenciais, distribuir dividendos quando um índice piora.
]

Outros instrumentos são as *garantias reais* (#emph[collateral]), o agente fiduciário que representa os detentores dos títulos e os *comitês de credores* (#emph[creditor committees]), formados em processos de reestruturação para que grupos dispersos negociem em conjunto. Cláusulas muito rígidas também têm custo: podem impedir a empresa de aproveitar bons projetos. O credor cobra juro maior quando a proteção é menor.

=== 3.7 Empregados, clientes, fornecedores e governo

Os *empregados* contam com leis trabalhistas, contratos individuais e coletivos, representação sindical, participação no capital e, em alguns países, assento no conselho de supervisão. O *código de ética* (#emph[code of ethics]) e os canais de denúncia orientam a conduta e protegem quem relata irregularidades. *Clientes e fornecedores* usam contratos, garantias e a escolha de parar de comprar ou de vender. As redes sociais ampliaram a força dessa pressão.

Os *governos* legislam, fiscalizam e, em certos setores, licenciam a atividade. Muitos adotam *códigos de governança* segundo o princípio *pratique ou explique* (#emph[comply or explain]): a empresa segue a recomendação ou informa por que não a segue. O sistema jurídico pesa. Em países de tradição de *common law*, as decisões judiciais criam precedentes que completam a lei. Em países de *civil law*, o juiz aplica sobretudo os códigos. Costuma-se associar o primeiro grupo a maior proteção de investidores, embora a qualidade da aplicação da lei importe mais do que o rótulo.

#fig("03_financas_corporativas/figuras/m03_mapa", [A cadeia de delegação em uma companhia e os mecanismos que atuam em cada relação.])

=== 3.8 O que se perde com a má governança

A governança fraca expõe a empresa a três famílias de risco.

- *Risco operacional*: controles frouxos permitem fraude, erros e decisões mal avaliadas, e um grupo pode obter vantagens indevidas à custa dos demais.
- *Risco jurídico, regulatório e reputacional*: investigações, multas e processos de acionistas, empregados ou clientes, com perda de confiança difícil de recuperar.
- *Risco financeiro e de inadimplência*: relações ruins com credores, descumprimento de cláusulas e custo de captação maior, até a perda de acesso ao crédito.

=== 3.9 O que se ganha com a boa governança

No sentido oposto, a governança eficaz traz *eficiência operacional*, porque as responsabilidades são claras e os riscos são identificados cedo; *melhor desempenho de investimento*, porque projetos sem mérito são barrados; e *menor custo de capital*, porque credores e acionistas exigem prêmio menor quando confiam nas informações e no tratamento que receberão. A soma desses efeitos tende a elevar a avaliação da empresa.

#exemplo("o valor de alguns pontos-base")[
  A Mirante Energia tem dívida de \$~500 milhões. Depois de criar um comitê de auditoria independente, encerrar contratos com empresas do controlador e dar garantias aos credores, refinancia a dívida com #emph[spread] 60 pontos-base menor.

  Economia anual antes de impostos: $500 times "0,0060" = "3,0"$ milhões. Com imposto de 25%, sobram \$~2,25 milhões por ano para os acionistas. Se a economia durasse para sempre e fosse descontada a 7,5%, valeria $"2,25"\/"0,075" = 30$ milhões. O ganho deve ser comparado com o custo das mudanças. E um cuidado: a queda do #emph[spread] pode ter outras causas, como a melhora do mercado de crédito, e a atribuição à governança é uma hipótese do analista.
]

#caixa("Roteiro do analista", rgb("#475569"), rgb("#f8fafc"))[
  Ao avaliar a governança de um emissor, pergunte: quem controla os votos, e com que parcela do capital? O conselho tem independentes em número suficiente e com experiência no setor? De que métrica depende o bônus? Há negócios frequentes com partes relacionadas? O auditor mudou, ou fez ressalvas? As cláusulas da dívida oferecem proteção efetiva? Que defesas contra aquisição existem?
]

#prova[
  As questões descrevem uma situação e pedem o conflito ou o mecanismo. Identifique primeiro quem é prejudicado. Se é o credor, o mecanismo direto é contratual (cláusula, garantia). Se é o acionista disperso diante do gestor, pense em conselho, remuneração, voto e aquisição. Se é o minoritário diante do controlador, a ameaça de aquisição hostil ajuda pouco, porque o controlador simplesmente não vende. Lembre também que o comitê de auditoria #emph[supervisiona] a preparação das demonstrações, que é responsabilidade da administração.
]

#mercado[
  No Brasil é comum a companhia aberta com controlador definido, de modo que o conflito entre controlador e minoritário tem destaque. A Lei das S.A. passou a admitir ações ordinárias com voto plural em 2021 (Lei 14.195/2021), com limite de dez votos por ação. Na companhia aberta, a classe precisa ter sido criada antes do início da negociação em mercado. O Novo Mercado da B3 exige que o capital seja formado só por ações ordinárias. As companhias com ações em bolsa também informam sua aderência a um código nacional de governança, no modelo pratique ou explique.
]

#resumo[
  - Conflito de agência exige interesses divergentes e informação desigual; seus custos são monitoramento, garantia e perda residual.
  - Gestores podem errar por pouco esforço, risco inadequado, construção de impérios, entrincheiramento e benefício próprio.
  - Voto múltiplo separa controle e capital e aumenta o incentivo a extrair benefícios dos minoritários.
  - Acionistas atuam por assembleia, voto, ativismo, ações judiciais e pela disciplina das aquisições.
  - O conselho decide como colegiado; comitês de auditoria, nomeação, remuneração, risco e investimento apoiam.
  - Credores se protegem com cláusulas afirmativas e negativas, garantias e comitês.
  - Má governança gera riscos operacional, jurídico, reputacional e financeiro.
  - Boa governança melhora decisões e reduz o custo da dívida e do capital próprio.
]

#questoes((
  (q: [O presidente de uma empresa recebe remuneração vinculada à receita total e propõe a terceira aquisição em dois anos, embora as duas anteriores tenham rendido menos do que o custo de capital. O comportamento é mais bem descrito como:],
   a: [construção de impérios.], b: [substituição de ativos.], c: [subinvestimento.],
   r: "A", e: [O gestor busca tamanho, que aumenta seu ganho, em detrimento do valor. B é a troca por ativos mais arriscados à custa dos credores, o que o enunciado não descreve. C seria deixar de realizar bons projetos por excesso de dívida.]),
  (q: [Uma companhia tem 20 milhões de ações classe A, com 5 votos cada, pertencentes ao fundador, e 60 milhões de ações classe B, com 1 voto cada. O poder de voto do fundador é mais próximo de:],
   a: [25,0%.], b: [62,5%.], c: [83,3%.],
   r: "B", e: [Votos do fundador: 100 milhões. Total: 100 + 60 = 160 milhões. 100/160 = 62,5%. A (25,0%) é a participação econômica, 20/80. C (83,3%) compara apenas os votos por ação, 5/6, sem considerar a quantidade de ações.]),
  (q: [Qual cláusula de uma escritura de emissão é uma cláusula negativa?],
   a: [Entregar demonstrações auditadas em até 90 dias.],
   b: [Manter os imóveis segurados por valor de reposição.],
   c: [Limitar a dívida total a três vezes o EBITDA.],
   r: "C", e: [A cláusula negativa proíbe ou limita uma ação do devedor, neste caso endividar-se além de certo ponto. A e B são obrigações de fazer, isto é, cláusulas afirmativas.]),
  (q: [A supervisão do processo de elaboração das demonstrações financeiras e da relação com o auditor independente cabe, com maior probabilidade, ao comitê de:],
   a: [remuneração.], b: [auditoria.], c: [nomeação e governança.],
   r: "B", e: [É a função típica do comitê de auditoria. A trata do pagamento de executivos. C seleciona candidatos ao conselho e cuida das políticas de governança.]),
  (q: [Uma companhia elege sete conselheiros por voto cumulativo e tem 16 milhões de ações votantes. O número mínimo de ações que assegura uma cadeira é mais próximo de:],
   a: [2.000.001.], b: [2.285.715.], c: [8.000.001.],
   r: "A", e: [16.000.000/(7 + 1) + 1 = 2.000.001. B divide por sete, sem somar um ao número de vagas. C é a maioria absoluta, necessária para controlar a eleição no voto simples.]),
  (q: [Um gestor recebe apenas salário fixo elevado e tem todo o seu patrimônio financeiro em depósitos. O desvio mais provável em relação ao interesse de acionistas diversificados é:],
   a: [assumir riscos excessivos para valorizar opções.],
   b: [recusar projetos de valor presente líquido positivo, porém incertos.],
   c: [recomprar ações para atingir a meta de lucro por ação.],
   r: "B", e: [Sem participação nos ganhos e com o emprego em risco, o gestor tende à cautela excessiva. A e C dependem de opções e de bônus por lucro por ação, que ele não possui.]),
  (q: [Em uma companhia cujo controlador detém 65% dos votos, o mecanismo menos eficaz para proteger os acionistas minoritários é:],
   a: [a exigência de aprovação de transações com partes relacionadas por conselheiros independentes.],
   b: [a possibilidade de ação judicial contra administradores.],
   c: [a ameaça de aquisição hostil.],
   r: "C", e: [O adquirente não consegue o controle sem que o detentor de 65% venda, portanto a ameaça não é crível. A e B funcionam mesmo com controle definido, pois impõem revisão independente ou responsabilização.]),
  (q: [Um código nacional recomenda que o presidente do conselho não seja o principal executivo. Uma empresa que acumula os cargos publica as razões da escolha e cumpre integralmente o regime. O regime é do tipo:],
   a: [pratique ou explique.], b: [voto consultivo.], c: [maioria qualificada.],
   r: "A", e: [O princípio admite o desvio, desde que justificado publicamente. B refere-se à opinião dos acionistas sobre remuneração, sem força obrigatória. C é o quórum elevado das resoluções especiais.]),
  (q: [A melhora da governança de um emissor de títulos de dívida tem como efeito mais provável:],
   a: [aumentar o prêmio exigido, porque a auditoria encarece a operação.],
   b: [eliminar os custos de agência entre acionistas e credores.],
   c: [reduzir a probabilidade de inadimplência percebida e o custo da dívida.],
   r: "C", e: [Controles e transparência melhores reduzem a perda esperada e o prêmio de risco. A toma um custo pequeno como se dominasse o resultado e inverte o efeito. B exagera: a governança atenua os conflitos, mas a perda residual permanece.]),
))
