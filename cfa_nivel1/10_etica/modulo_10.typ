#import "../estilo.typ": *
#let analise(..linhas) = table(columns: (1.25fr, auto, 2fr), table.header([Conduta], [Padrão], [Avaliação]), ..linhas)
== Módulo 10 --- Aplicação do Código e dos Padrões

#objetivos[
- Seguir um roteiro de análise que separe papel, fatos, deveres, padrão aplicável e veredicto.
- Avaliar várias condutas em um mesmo caso, dizendo quais violam e quais respeitam o Código e os Padrões.
- Explicar por que uma conduta é ou não violação, sem se apoiar no resultado financeiro nem na boa intenção.
- Diferenciar exigência do padrão, prática recomendada e norma local.
- Propor a correção adequada para cada falha encontrada.
]

=== 10.1 Um roteiro para analisar casos

As questões de ética do Nível I raramente perguntam o que diz um padrão. Elas contam uma história curta e pedem um julgamento. A dificuldade está em que a história mistura fatos relevantes, detalhes inúteis e justificativas simpáticas. Um roteiro fixo evita que a leitura seja conduzida pela simpatia.

#fig("10_etica/figuras/roteiro_caso", [Roteiro em seis passos para a análise de casos.])

+ *Papel.* Descubra se a pessoa é analista, gestora, vendedora, supervisora, contratada ou candidata. O dever depende da função. Lembre-se de que o Código e os Padrões obrigam membros e candidatos; os demais personagens importam como contexto.
+ *Fatos.* Liste as condutas uma a uma. Um enunciado com três ações pode ter uma violação e duas condutas corretas.
+ *Deveres.* Pergunte de quem é o interesse ameaçado: mercado, clientes, empregador ou credencial.
+ *Padrão.* Associe cada conduta ao padrão mais específico.
+ *Veredicto.* Decida entre violação, conformidade e simples afastamento da boa prática.
+ *Correção.* Diga o que deveria ter sido feito. Se não conseguir formular a correção, é provável que não haja violação.

#table(columns: (auto, 1.6fr, 1.5fr),
  table.header([Padrão], [Pergunta para fazer ao texto], [Sinal de alerta]),
  [I Profissionalismo], [Alguém violou a lei, perdeu a independência, enganou, agiu com desonestidade ou sem competência?], ["Permitido no país", "garantido", "cortesia"],
  [II Mercados], [Usou informação relevante não pública ou distorceu preço ou volume?], ["Ainda não anunciado", "movimentar o papel"],
  [III Clientes], [O cliente veio primeiro, com justiça, adequação, dados corretos e sigilo?], ["Melhores clientes", "conta representativa"],
  [IV Empregador], [Houve deslealdade, benefício oculto ou supervisão falha?], ["Pediu demissão", "subordinado"],
  [V Análise], [Há base, comunicação completa e registro?], ["Sem tempo", "o modelo mostra"],
  [VI Conflitos], [Há interesse próprio, operação pessoal ou indicação paga?], ["Sua própria conta", "indicou"],
  [VII Credencial], [Exame ou designação foram comprometidos?], ["Fórum", "após o nome"],
)

Quatro princípios resolvem a maioria das dúvidas:

- *O resultado não cura a conduta.* Lucro do cliente, previsão acertada e ausência de prejuízo são irrelevantes.
- *A lei é piso, não teto.* Vale o mais rigoroso entre a lei aplicável e o Código e os Padrões, como manda o I(A).
- *Exigir é diferente de recomendar.* Entregar uma cópia do Código ao empregador, seguir o GIPS e, na falta de norma ou política interna, guardar registros por sete anos são recomendações. Não adotar uma recomendação não é, por si, violação.
- *A divulgação tem limite.* Ela permite manter conflitos inevitáveis; não autoriza prejudicar o cliente.

=== 10.2 Casos de pesquisa e mercado

#exemplo("Caso 1. A cobertura da Lajeado Terminais")[
*Situação.* Ícaro Moraes, CFA, é analista de infraestrutura de um banco que disputa o mandato para coordenar a oferta de ações da Lajeado. O diretor da área de banco de investimento pede que ele "não estrague o clima" e sugere elevar a recomendação. Ícaro recusa e mantém a recomendação neutra. A Lajeado convida Ícaro a conhecer seu porto e oferece helicóptero e um fim de semana em um hotel de luxo. Ele recusa as duas ofertas, viaja em voo comercial pago pelo banco e almoça com a diretoria no refeitório do terminal. De volta, escreve: "A movimentação de cargas crescerá 12% no próximo ano". O relatório informa, na primeira página, que o banco busca mandato da Lajeado.

#analise(
  [Resistir à pressão do diretor], [I(B)], [Conforme. Independência também se defende dentro da própria firma.],
  [Viajar por conta do banco e almoçar no refeitório], [I(B)], [Conforme. A visita tem fim informativo, o analista não depende da emissora para viajar, e a refeição é modesta.],
  [Recusar helicóptero e hotel], [I(B)], [Conforme. A hospitalidade excessiva poderia comprometer a objetividade.],
  [Informar o interesse do banco na primeira página], [VI(A)], [Conforme. O conflito é da firma, não é evitável por Ícaro, e recebeu destaque.],
  [Afirmar que a movimentação "crescerá" 12%], [V(B)], [*Violação.* Projeção apresentada como fato. Deveria constar como estimativa, com as premissas.],
)

*Lição.* Um profissional correto em quatro condutas ainda pode falhar na quinta. A questão da prova costuma perguntar justamente por esta.
]

#exemplo("Caso 2. O quebra-cabeça da Farmacêutica Orla")[
*Situação.* Beatriz Antunes, CFA, analista de um fundo, estuda a Farmacêutica Orla. Conta os caminhões no centro de distribuição, compra dados públicos de importação e conversa com farmacêuticos sobre a procura pelos produtos. Conclui que as vendas cairão. Antes de concluir o relatório, um gerente da Orla lhe conta que a agência sanitária negou, naquela manhã, o registro do principal medicamento da empresa, decisão que será divulgada em dois dias. Beatriz pede ao gerente que a empresa publique a notícia logo e, no mesmo dia, recomenda a venda ao fundo, que vende. Ela argumenta que já ia recomendar a venda. Suas anotações anteriores confirmam a conclusão, mas o relatório ainda não estava terminado nem aprovado.

#analise(
  [Reunir dados públicos e observações isoladamente irrelevantes], [II(A)], [Conforme. É a teoria do mosaico (#emph[mosaic theory]): informação pública somada a informação não pública sem relevância própria.],
  [Pedir a divulgação da notícia], [II(A)], [Conforme. Procurar a divulgação pública é o passo recomendado, mas não libera o uso.],
  [Recomendar a venda antes da divulgação], [II(A)], [*Violação.* A negativa do registro é relevante e não pública. Ela não pode agir nem levar outros a agir até que a informação seja pública.],
)

*Lição.* A conclusão independente não "limpa" a informação recebida depois. Com o registro da pesquisa em mãos, Beatriz teria como demonstrar o mosaico *se* a recomendação tivesse sido feita antes. Depois da conversa, deveria abster-se e avisar o _compliance_.
]

#exemplo("Caso 3. O perfil que indicava ações pequenas")[
*Situação.* Hugo Setúbal, candidato ao Nível II, trabalha com renda fixa e foi convidado a dirigir uma nova carteira automatizada de ações de baixa liquidez. Não tem experiência com o tema nem busca treinamento. Contrata um programa pronto, cujo fornecedor não explica as premissas, e o usa sem testar. Em uma rede social, com nome fictício, publica que uma das companhias da carteira "receberá oferta de compra", o que inventou. O preço sobe 30%, e a carteira vende parte das ações. Aos clientes, informa que o programa "usa inteligência artificial", sem mencionar limitações.

#analise(
  [Assumir a função sem a competência necessária], [I(E)], [*Violação.* O dever é agir com a competência que a função exige. Poderia ter estudado, buscado apoio ou recusado.],
  [Adotar o programa sem testar nem entender], [V(A)], [*Violação.* Usuários devem conhecer premissas e limites e testar as saídas.],
  [Publicar boato falso], [II(B)], [*Violação.* Manipulação baseada em informação, com intenção de enganar o mercado. Também viola o I(D), por envolver fraude.],
  [Descrever o processo sem limitações], [V(B)], [*Violação.* Faltam princípios do processo, limitações e riscos, inclusive a baixa liquidez.],
)

*Lição.* O ganho dos clientes com a alta não atenua nada: os prejudicados são os compradores enganados e a confiança no mercado.
]

=== 10.3 Casos de gestão e relacionamento com clientes

#exemplo("Caso 4. O fundo de pensão de Santa Rita")[
*Situação.* Laura Mendes, CFA, gere a carteira do fundo de pensão dos servidores de Santa Rita, com política de investimento conservadora. O presidente do fundo pede que ela envie as ordens à corretora de seu primo, que cobra mais caro que o mercado e não oferece serviço adicional. Laura atende, para não perder o contrato. Em outra decisão, aplica 5% da carteira em crédito privado de baixa qualidade, vedado pela política, porque "o retorno compensa". Usa parte da corretagem para adquirir uma assinatura de dados que apoia a pesquisa de todas as carteiras, inclusive a do fundo, com previsão na política informada aos clientes. Vota nas assembleias das companhias investidas conforme orientação interna de defesa dos beneficiários.

#analise(
  [Enviar ordens à corretora do primo], [III(A)], [*Violação.* O cliente são os beneficiários do plano, não o presidente. A corretagem pertence a eles e deve buscar a melhor execução.],
  [Comprar crédito vedado], [III(C)], [*Violação.* A decisão contraria a política escrita. O retorno não compensa a inobservância do mandato.],
  [Usar corretagem para a assinatura de dados], [III(A)], [Conforme. O recurso beneficia os clientes que pagam e foi divulgado.],
  [Votar segundo política de defesa dos beneficiários], [III(A)], [Conforme. O voto tem valor econômico e integra o dever de lealdade.],
)

*Lição.* Identificar o verdadeiro cliente é metade da solução. Em planos de pensão, o dever é para com os participantes e beneficiários.
]

#exemplo("Caso 5. A família Monteiro")[
*Situação.* Alceu Prates, CFA, assessora Dona Celina Monteiro, viúva de 81 anos, e, em separado, seu filho Édson. Dona Celina começa a repetir ordens e a esquecer conversas. No início da relação, ela havia autorizado por escrito que Alceu procurasse a sobrinha Marta em caso de preocupação. Alceu telefona a Marta e relata apenas o que motivou o alerta, registrando a conversa. Dias depois, Édson pergunta quanto a mãe tem investido, e Alceu responde, "já que ele é da família". Alceu também recomenda aos dois um escritório de advocacia que lhe paga por cliente enviado e diz: "Eles me dão uma lembrança de fim de ano".

#analise(
  [Procurar a sobrinha autorizada], [III(E)], [Conforme. Há permissão da cliente, e a informação foi limitada ao necessário e documentada.],
  [Informar o saldo ao filho], [III(E)], [*Violação.* Parentesco não é autorização, e nenhuma exceção (atividade ilegal, exigência legal, permissão) se aplica.],
  [Descrever o pagamento como "lembrança"], [VI(C)], [*Violação.* Deveria informar a natureza e o valor estimado do benefício antes da contratação do escritório, e também ao empregador.],
)

*Lição.* A mesma conduta, falar com um parente, é correta em um caso e incorreta no outro. O que muda é a permissão.
]

#exemplo("Caso 6. A oferta concorrida")[
*Situação.* A Gestora Aurora recebe 40 mil ações de uma oferta inicial, para a qual pedira 100 mil. A diretora Simone Fraga, CFA, deve dividi-las. As contas adequadas somam 20 clientes. Simone separa 10 mil para dois clientes que "geram mais taxas", rateia 28 mil entre os demais e compra 2 mil em nome do marido. A gestora oferece um serviço _premium_ com reuniões mensais, disponível a todos mediante taxa e descrito no contrato. Um comunicado de mudança de recomendação é enviado a todos os clientes ao mesmo tempo; os clientes _premium_ recebem, depois, um telefonema com explicações.

#analise(
  [Reservar parcela maior aos clientes mais rentáveis], [III(B)], [*Violação.* Em oferta com excesso de demanda, o rateio entre as contas adequadas deve ser proporcional e seguir a política da firma.],
  [Comprar para o marido], [VI(B) e III(B)], [*Violação.* Operação pessoal que retira ações de clientes. Se o marido fosse cliente comum, com conta administrada como as demais, entraria no rateio.],
  [Manter serviço _premium_], [III(B)], [Conforme. Níveis diferentes são permitidos quando divulgados, acessíveis a todos e sem prejuízo aos demais.],
  [Enviar a mudança a todos e depois telefonar a alguns], [III(B)], [Conforme. A informação chegou a todos em condições justas; a explicação extra é o serviço contratado.],
)

*Lição.* O padrão pede tratamento justo (#emph[fair]), e não idêntico. A pergunta é se a diferença põe alguém em desvantagem.
]

=== 10.4 Casos de emprego, supervisão e jurisdição

#exemplo("Caso 7. A mudança para a Meridiano")[
*Situação.* Vicente Duarte, CFA, deixou a Cruzeiro Capital após dez anos e entrou na Meridiano. Durante o aviso, seguiu a política da Cruzeiro e informou aos clientes seu novo destino, sem elogios. Após o último dia, sem acordo de não solicitação, procurou ex-clientes por meio dos sites das empresas deles. O material de apresentação da Meridiano diz: "Vicente obteve retorno médio anual de 14% em dez anos". O número se refere apenas à melhor das seis carteiras que ele geriu, antes das taxas, e não menciona a Cruzeiro. Questionado, Vicente explica que os registros ficaram na antiga firma e que calculou o número de memória.

#analise(
  [Informar o destino conforme a política], [IV(A)], [Conforme. Não houve promoção da nova casa durante o vínculo.],
  [Procurar ex-clientes por fontes públicas], [IV(A)], [Conforme. O vínculo terminou, não há acordo e não foram usados registros.],
  [Mostrar só a melhor carteira, sem informar taxas nem a firma de origem], [III(D)], [*Violação.* A apresentação não é justa, precisa nem completa. Deveria usar o conjunto de carteiras semelhantes, dizer que o histórico é de outra firma e se é bruto de taxas.],
  [Divulgar número sem documentação], [V(C)], [*Violação.* A comunicação a potenciais clientes precisa de registros que a sustentem. Só poderia usar o histórico se a Cruzeiro cedesse os dados.],
)

*Lição.* Vicente cuidou da saída e tropeçou na chegada. Muitos candidatos concentram-se no Padrão IV e não percebem as falhas dos Padrões III e V.
]

#exemplo("Caso 8. A supervisora e o vendedor premiado")[
*Situação.* Denise Vilar, CFA, dirige a área comercial da Corretora Atlântica. O manual exige que ela ouça, todo mês, uma amostra das ligações gravadas da equipe. Há um ano ela não ouve nenhuma, por falta de tempo. Uma cliente reclama que Rafael Lobo, CFA, o vendedor que mais fatura, lhe garantiu que um certificado estruturado "nunca perde o principal", o que é falso. Denise adverte Rafael, que promete ter sido um caso isolado, e informa o _compliance_. Rafael segue vendendo o produto sem restrição durante a apuração. O manual é claro, foi divulgado e é objeto de treinamento anual.

#analise(
  [Garantir o principal de um produto que pode perdê-lo], [I(C) e V(B)], [*Violação* de Rafael. A afirmação é falsa e esconde o risco mais importante do produto.],
  [Deixar de ouvir as ligações por um ano], [IV(C)], [*Violação* de Denise. Ela sabia que o controle não era cumprido, e cumpri-lo cabia a ela.],
  [Advertir, aceitar a promessa e comunicar], [IV(C)], [*Violação* de Denise. Faltou limitar a atividade de Rafael enquanto se apurava a extensão do problema.],
  [Ter manual claro e treinamento], [IV(C)], [Conforme, porém insuficiente. Procedimento existente e não aplicado não protege o supervisor.],
)

*Lição.* A adequação do manual e a adequação da supervisão são perguntas separadas.
]

#exemplo("Caso 9. Entre dois países")[
*Situação.* Nora Bastos, CFA, mora no País X, cuja lei não obriga a revelar comissões por indicação, e atende clientes no País Y, cuja lei proíbe que assessores participem de qualquer oferta inicial. As duas leis se aplicam a ela. Nora recebe de uma gestora 1% do valor de cada cliente indicado e não informa, porque "a lei do País X não exige". Compra para si ações de uma oferta inicial pouco procurada, com autorização da sua firma, depois de atendidos todos os clientes. Ao notar que um colega falsifica assinaturas, avisa o supervisor, nada muda, e ela pede para sair da equipe dele. Não comunica o regulador, porque nenhuma lei a obriga.

#analise(
  [Omitir a comissão], [I(A) e VI(C)], [*Violação.* O Código e os Padrões são mais rigorosos que a lei do País X e prevalecem.],
  [Comprar na oferta inicial], [I(A)], [*Violação.* O VI(B) poderia admitir a compra, mas a lei do País Y é mais rigorosa e se aplica a ela.],
  [Avisar o supervisor e dissociar-se], [I(A)], [Conforme. São os passos indicados diante de infração alheia.],
  [Não procurar o regulador], [I(A)], [Conforme. A denúncia externa é obrigatória só quando a lei exige, embora possa ser prudente.],
)

*Lição.* A regra do mais rigoroso funciona nos dois sentidos: às vezes vence o padrão, às vezes vence a lei.
]

=== 10.5 Um caso de início de carreira

#exemplo("Caso 10. O estagiário Leandro")[
*Situação.* Leandro Assis, inscrito para o próximo exame do Nível I, é estagiário não remunerado da Consultoria Ibirá. Para um relatório interno, copia dois parágrafos de uma casa de análise e um gráfico do instituto oficial de estatística, este com a fonte indicada. Seu perfil diz: "Candidato ao Nível I do programa CFA. Concluirei a designação em 2029". Em um grupo de mensagens, compra por R\$ 50 um arquivo "com questões da última prova". O arquivo é falso. Ao terminar o estágio, leva em um cartão de memória o modelo de avaliação que ajudou a montar.

#analise(
  [Copiar parágrafos sem citar], [I(C)], [*Violação.* Plágio. A circulação interna não o descaracteriza.],
  [Reproduzir gráfico oficial com a fonte], [I(C)], [Conforme. A fonte reconhecida foi identificada.],
  [Dizer que é candidato], [VII(B)], [Conforme. Está inscrito para um exame.],
  [Prever a designação para 2029], [VII(B)], [*Violação.* Não se indica data prevista de conclusão.],
  [Comprar supostas questões], [VII(A)], [*Violação.* Procurar conteúdo confidencial atenta contra a integridade do exame, mesmo que o arquivo seja falso.],
  [Levar o modelo], [IV(A)], [*Violação.* O estagiário é tratado como empregado, e o trabalho pertence à firma.],
)

*Lição.* O Código e os Padrões obrigam o candidato desde a inscrição, e não apenas depois da designação.
]

=== 10.6 Erros de raciocínio que a prova explora

#table(columns: (1.15fr, 1.85fr),
  table.header([Justificativa do personagem], [Por que não convence]),
  ["O cliente ganhou dinheiro."], [Os padrões julgam a conduta e o processo, não o resultado.],
  ["É prática comum no setor."], [Costume não afasta o dever de informar nem o de tratar com justiça.],
  ["O cliente é experiente."], [A sofisticação permite ajustar a linguagem, não omitir informação.],
  ["Não recebi nada em dinheiro."], [Benefícios não monetários também criam conflito.],
  ["Meu chefe mandou."], [A obrigação é pessoal; resta corrigir, documentar e dissociar-se.],
  ["Contei ao supervisor."], [Pode bastar para o IV(B), se houver consentimento escrito; não basta para o VI(A), se o cliente não souber.],
  ["Fui eu que fiz o modelo."], [O trabalho feito para a firma é propriedade dela.],
)

#prova[
- Leia primeiro a pergunta final: ela pode restringir a análise a um personagem ou a um padrão.
- "Menos provável de violar" pede a conduta correta. Marque ao lado de cada alternativa V (viola) ou C (conforme) antes de escolher.
- Quando duas alternativas dizem "não violou" ou "violou" por motivos diferentes, a diferença está na justificativa. Só uma cita o critério do padrão.
- Desconfie de "sempre" e "nunca", mas lembre que há proibições absolutas: operar com informação relevante não pública, manipular preços e revelar conteúdo do exame.
]

#resumo[
- Analise papel, fatos, deveres, padrão, veredicto e correção, nessa ordem.
- Julgue cada conduta em separado; casos longos quase sempre misturam acertos e erros.
- Prefira o padrão mais específico e reconheça que uma conduta pode violar mais de um.
- O mais rigoroso entre a lei aplicável e o Código e os Padrões prevalece, nos dois sentidos.
- Divulgação trata conflitos inevitáveis; não autoriza prejudicar clientes ou o mercado.
- Boa intenção, costume, ordem superior e lucro não justificam uma violação.
- Afastar-se de uma recomendação não equivale a violar um padrão.
]

#questoes((
  (q: [Aplicam-se a um gestor uma lei local que permite certo tipo de operação pessoal e o Código e os Padrões, que a vedam. O gestor deve:],
   a: [seguir a lei local, que é obrigatória.],
   b: [seguir o Código e os Padrões.],
   c: [escolher qualquer dos dois, desde que divulgue a escolha.],
   r: "B", e: [Prevalece a regra mais rigorosa. A trata a permissão legal como se fosse um dever de operar. C transforma em opção o que o Padrão I(A) impõe, e a divulgação não supre a violação.]),
  (q: [Uma companhia aérea avaliada pelo analista Ivo lhe oferece dez passagens internacionais "para conhecer melhor o serviço". Ivo pretende aceitar e divulgar o fato no relatório. Pelo Padrão I(B), ele deveria:],
   a: [recusar o presente.],
   b: [aceitar, obtendo antes o consentimento escrito do empregador.],
   c: [aceitar, desde que a recomendação seja neutra ou negativa.],
   r: "A", e: [Um benefício dessa dimensão, vindo da empresa analisada, pode razoavelmente comprometer a objetividade e deve ser rejeitado. B aplica o mecanismo do IV(B) a um presente que o I(B) proíbe. C supõe que o conflito só exista quando a conclusão favorece a empresa.]),
  (q: [Em um almoço, a diretora de uma varejista revela a um gestor que o lucro do trimestre, ainda não divulgado, virá muito abaixo do esperado. O gestor não opera, mas sugere a um colega que "reveja" a posição. O gestor:],
   a: [cumpriu o Padrão II(A), pois não negociou.],
   b: [cumpriu o Padrão II(A), pois não revelou o motivo da sugestão.],
   c: [violou o Padrão II(A).],
   r: "C", e: [O padrão proíbe agir e também levar outros a agir com base em informação relevante não pública. A considera apenas a primeira parte. B esquece que a sugestão induz a operação, ainda que o motivo fique oculto.]),
  (q: [Para que um derivativo recém-lançado pareça líquido, uma corretora faz operações entre suas próprias carteiras, sem avisar os investidores. A conduta:],
   a: [viola o Padrão II(B), porque infla artificialmente o volume com intenção de enganar.],
   b: [é aceitável, porque as carteiras pertencem à mesma instituição.],
   c: [viola somente o Padrão VI(B), porque envolve operações da própria firma.],
   r: "A", e: [Volume artificial destinado a iludir participantes é manipulação. B descreve o mecanismo da fraude, não uma justificativa. C trata de prioridade entre clientes e firma, que não é o problema aqui.]),
  (q: [Um consultor escolhe corretoras para as ordens de um fundo de pensão. A corretora mais cara lhe oferece móveis para o escritório da consultoria, pagos com a corretagem do fundo. Aceitar a oferta *mais provavelmente* viola:],
   a: [o Padrão III(E), sobre confidencialidade.],
   b: [o Padrão III(A), sobre lealdade, prudência e cuidado.],
   c: [o Padrão V(C), sobre registros.],
   r: "B", e: [A corretagem é do cliente e só pode custear itens que o beneficiem na decisão de investimento; móveis beneficiam a consultoria. A e C citam deveres que nada têm a ver com o uso da corretagem.]),
  (q: [Um cliente com pouca tolerância a risco pede, por escrito, que o assessor compre um ativo muito arriscado, em desacordo com sua política de investimento. A primeira providência *mais adequada* do assessor é:],
   a: [executar a ordem, pois o cliente assumiu a decisão por escrito.],
   b: [encerrar a relação com o cliente.],
   c: [conversar com o cliente sobre a inadequação da operação e, se couber, rever a política antes de agir.],
   r: "C", e: [O dever de adequação, III(C), leva o assessor a discutir o desvio e a atualizar a política se os objetivos mudaram. A usa o pedido para dispensar o dever. B é um desfecho possível se não houver acordo, mas não a primeira providência.]),
  (q: [Lucas, ainda empregado de uma gestora, cria nos fins de semana o site de sua futura firma, que só irá ao ar depois da saída, e não fala com clientes. Lucas:],
   a: [não violou o Padrão IV(A).],
   b: [violou o Padrão IV(A), pois a nova firma concorrerá com a atual.],
   c: [violou o Padrão IV(B), pois terá remuneração futura de outra fonte.],
   r: "A", e: [Preparar-se em tempo próprio, sem captar clientes, é permitido. B confunde a preparação para competir com a competição durante o vínculo. C aplica o padrão de vantagens pagas por terceiros a um negócio que ainda não opera.]),
  (q: [Um relatório recomenda ações com base em três meses de pesquisa sólida, mas omite que a empresa depende de um único cliente, risco conhecido pela analista. A violação *mais direta* é ao Padrão:],
   a: [V(A), por falta de diligência.],
   b: [V(B), por omissão de fator e risco importantes.],
   c: [III(D), por apresentação incompleta de desempenho.],
   r: "B", e: [A pesquisa foi feita e o risco era conhecido; o que faltou foi comunicá-lo. A caberia se o risco tivesse passado despercebido por falta de investigação. C trata de resultados de investimento, não de análise de empresas.]),
  (q: [Uma analista tem ações de uma companhia que passará a cobrir. Ela vende as ações, com autorização da firma, antes de iniciar a pesquisa e antes de formar opinião. A conduta é *mais adequadamente* descrita como:],
   a: [violação do Padrão VI(B), por operar antes dos clientes.],
   b: [violação do Padrão VI(A), por não divulgar que já teve ações.],
   c: [compatível com o Padrão VI, por evitar o conflito.],
   r: "C", e: [Eliminar o interesse antes do trabalho é uma forma de evitar o conflito. A supõe uma recomendação ou ordem de clientes, que ainda não existe. B exige divulgar um interesse que deixou de existir antes da análise.]),
  (q: [Um assessor obtém a designação CFA e publica: "Passei nos três exames sem reprovar, prova de que analiso melhor que meus concorrentes". A publicação:],
   a: [viola o Padrão VII(B), porque liga o êxito nos exames a capacidade superior.],
   b: [viola o Padrão VII(A), porque revela informação sobre os exames.],
   c: [é adequada, se ele de fato passou sem reprovações.],
   r: "A", e: [O fato pode ser citado; a conclusão de superioridade não. B não se aplica, pois nenhum conteúdo foi revelado. C para na primeira metade da frase.]),
  (q: [Depois de uma doença longa na família, uma gestora não consegue pagar as próprias dívidas e pede falência pessoal. Não houve fraude nem ocultação de bens. Quanto ao Padrão I(D), o fato:],
   a: [viola o padrão, porque quem cuida do dinheiro alheio não pode ficar insolvente.],
   b: [provavelmente não viola o padrão.],
   c: [viola o padrão, a menos que ela informe o empregador.],
   r: "B", e: [O I(D) alcança desonestidade, fraude e atos que depõem contra a integridade, a reputação ou a competência profissional; uma insolvência de boa-fé não revela nenhum deles. A resposta mudaria se houvesse fraude. A transforma infortúnio em desonestidade. C cria um dever de informar que não muda a natureza do fato.]),
  (q: [Uma diretora descobre que um subordinado cobrou taxas indevidas de três clientes. Ela devolve os valores no mesmo dia e considera o caso resolvido, sem outras medidas. A diretora *mais provavelmente*:],
   a: [cumpriu o Padrão IV(C), porque os clientes foram ressarcidos.],
   b: [cumpriu o Padrão IV(C), porque agiu com rapidez.],
   c: [violou o Padrão IV(C).],
   r: "C", e: [Faltou apurar se outros clientes foram afetados, limitar a atividade do subordinado e rever os controles. A e B apontam méritos reais da resposta, mas o ressarcimento e a rapidez não substituem a apuração.]),
))
