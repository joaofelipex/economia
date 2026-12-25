#import "../estilo.typ": *
#show math.equation.where(block: false): set math.frac(style: "horizontal")
== Módulo 6 --- Comércio internacional
#objetivos[
- Explicar de onde vêm os ganhos do comércio e quem arca com seus custos.
- Medir vantagem absoluta e vantagem comparativa pelo custo de oportunidade.
- Calcular os efeitos de uma tarifa sobre consumidores, produtores, governo e bem-estar.
- Comparar tarifa, cota, restrição voluntária à exportação e subsídio à exportação.
- Distinguir área de livre comércio, união aduaneira, mercado comum e união econômica.
]

=== 6.1 Ganhos e custos do comércio

Um país que se fecha ao comércio, em *autarquia* (#emph[autarky]), consome apenas o que produz. Ao abrir-se, passa a pagar pelos bens o preço mundial. Se o preço interno era maior que o mundial, o país importa; se era menor, exporta.

Os *benefícios* do comércio incluem:

- especialização naquilo que se faz com menor custo de oportunidade, com troca por mais dos outros bens;
- ganhos de escala, porque o mercado passa a ser maior que o doméstico;
- mais variedade para famílias e empresas (o comércio entre países parecidos, de produtos do mesmo setor, é o *comércio intrassetorial*, #emph[intra-industry trade]);
- mais concorrência, que reduz o poder dos monopólios locais;
- melhor alocação de recursos e difusão de tecnologia.

Os *custos* se concentram em alguns grupos. Setores que perdem para os importados fecham fábricas, e o trabalhador deslocado pode levar anos para se recolocar, muitas vezes com salário menor. A desigualdade de renda pode aumentar. O resultado total, na avaliação predominante entre economistas, é positivo, mas os ganhos são dispersos e as perdas, concentradas. Essa assimetria explica a força política do protecionismo.

=== 6.2 Vantagem absoluta e vantagem comparativa

#definicao("vantagem absoluta e comparativa")[
Um país tem *vantagem absoluta* (#emph[absolute advantage]) quando produz um bem com menos recursos que o parceiro. Tem *vantagem comparativa* (#emph[comparative advantage]) quando o produz com menor *custo de oportunidade*, medido pela quantidade do outro bem de que abre mão.
]

O comércio depende da vantagem comparativa. Um país pode ser mais produtivo em tudo e, ainda assim, ganhar ao importar aquilo em que sua superioridade é menor.

#exemplo("tecido e trigo")[
A produção por trabalhador, em um dia, é:

#table(columns: (1.2fr, 1fr, 1fr, 1.3fr, 1.3fr), table.header([País], [Tecido], [Trigo], [Custo de 1 trigo], [Custo de 1 tecido]),
[Andorinha], [12], [4], [3,0 tecidos], [0,33 trigo],
[Bem-te-vi], [5], [2], [2,5 tecidos], [0,40 trigo])

Andorinha tem vantagem absoluta nos dois bens. Mas o trigo custa menos tecido em Bem-te-vi (2,5 contra 3,0), que tem vantagem comparativa em trigo; Andorinha tem vantagem comparativa em tecido.

Andorinha desloca 10 trabalhadores do trigo para o tecido: $+120$ tecidos e $-40$ trigos. Bem-te-vi desloca 20 do tecido para o trigo: $-100$ tecidos e $+40$ trigos. O mundo tem o mesmo trigo e 20 tecidos a mais.

Se Andorinha compra os 40 trigos por 110 tecidos (2,75 cada), fica com 10 tecidos a mais, e Bem-te-vi também. Qualquer preço entre 2,5 e 3,0 tecidos por trigo beneficia os dois. Com o preço em um dos extremos, todo o ganho vai para um lado.
]

Dois modelos explicam a origem da vantagem comparativa. No *modelo ricardiano* (#emph[Ricardian model]), o trabalho é o único fator, e a diferença vem da *tecnologia*, isto é, da produtividade do trabalho. No *modelo de Heckscher-Ohlin* (#emph[Heckscher–Ohlin model]), há capital e trabalho, a tecnologia é igual e a diferença vem da *dotação de fatores*: o país com capital abundante exporta bens intensivos em capital. Neste segundo modelo, o comércio redistribui renda dentro do país, em favor do fator abundante e em prejuízo do escasso.

Os *termos de troca* (#emph[terms of trade]) são a razão entre os preços de exportação e de importação. Se aumentam, o país compra mais com a mesma quantidade exportada.

#atencao[
Quando a tabela informa *produção por trabalhador*, o custo de oportunidade do trigo é tecido dividido por trigo. Quando informa *horas por unidade*, a divisão se inverte: horas do trigo sobre horas do tecido. Leia o cabeçalho antes de fazer a conta.
]

=== 6.3 Tarifa: quem ganha e quem perde

Governos restringem o comércio para proteger empregos e indústrias nascentes (#emph[infant industry]), preservar a segurança nacional, arrecadar, retaliar parceiros ou responder ao #emph[dumping], a venda no exterior por preço menor que o cobrado no país de origem ou que o custo. A *tarifa* (#emph[tariff]), imposto sobre importações, é o instrumento mais comum.

Um *país pequeno* (#emph[small country]) é aquele cujas compras não alteram o preço mundial. Nele, a tarifa eleva o preço interno em todo o seu valor.

#fig("02_economia/figuras/tarifa", [Tarifa de 4 em um país pequeno. A área A é transferida ao produtor; C, ao governo; os triângulos B e D não vão para ninguém e formam a perda de peso morto.])

#exemplo("tarifa em um país pequeno")[
Na Ilha da Garoa, a demanda por aço é $Q_d = 500 - 10 P$ e a oferta interna é $Q_s = 50 + 5 P$. O preço mundial é 20, e o governo cria uma tarifa de 4 por unidade.

#table(columns: (1.4fr, 1fr, 1fr), table.header([], [Livre comércio], [Com tarifa]),
[Preço interno], [20], [24],
[Consumo], [300], [260],
[Produção interna], [150], [170],
[Importação], [150], [90])

- *Consumidores* perdem $A + B + C + D = 4 times (300 + 260) / 2 = "1.120"$.
- *Produtores* ganham $A = 4 times (150 + 170) / 2 = 640$.
- *Governo* arrecada $C = 4 times 90 = 360$.
- *Perda de peso morto*: $B + D = "1.120" - 640 - 360 = 120$.

A conferência pelos triângulos dá o mesmo: $B = 1/2 times 20 times 4 = 40$ e $D = 1/2 times 40 times 4 = 80$.

O triângulo B é a *ineficiência de produção*: 20 unidades feitas em casa a um custo maior que o mundial. O triângulo D é a *distorção de consumo*: 40 unidades que os consumidores deixam de comprar embora as valorizassem acima de 20.
]

Um *país grande* (#emph[large country]) compra tanto que sua tarifa derruba o preço mundial. Parte do imposto é paga pelo exportador estrangeiro, e os termos de troca do país melhoram. O ganho pode superar a perda de peso morto se a tarifa for baixa, os exportadores não puderem redirecionar as vendas e não houver retaliação. Para o mundo, contudo, a tarifa é sempre uma perda.

#exemplo("a mesma tarifa em um país grande")[
Suponha que a tarifa de 4 reduza o preço mundial de 20 para 18,50, de modo que o preço interno suba apenas para 22,50. O consumo passa a 275, a produção a 162,5 e a importação a 112,5.

A perda de peso morto é $1/2 times "12,5" times "2,5" + 1/2 times 25 times "2,5" = "46,88"$. O ganho de termos de troca é $"1,50" times "112,5" = "168,75"$. O saldo para o país é positivo, de 121,88, à custa do exportador.
]

=== 6.4 Cota, restrição voluntária e subsídios

*Cota* (#emph[quota]): limite à quantidade importada, em geral distribuído por licenças. Se a cota for igual à importação que haveria com a tarifa, 90 unidades no exemplo, o preço interno também sobe para 24, com os mesmos efeitos sobre consumidores e produtores. A diferença está na área C, de 360, que agora é *renda da cota* (#emph[quota rent]) e fica com quem detiver as licenças. Se o governo as leiloar, a receita é igual à da tarifa. Se as entregar a exportadores estrangeiros, a renda sai do país.

*Restrição voluntária à exportação* (#emph[voluntary export restraint], VER): o próprio exportador limita as vendas, normalmente sob pressão do importador. A renda da cota vai para o estrangeiro. No exemplo, a perda do país importador seria $120 + 360 = 480$. O caso clássico é o limite que o Japão anunciou em 1981 para suas vendas de automóveis aos Estados Unidos.

*Subsídio à exportação* (#emph[export subsidy]): o governo paga ao produtor por unidade exportada. O produtor passa a exportar até que o preço interno suba no valor do subsídio, o que prejudica o consumidor. Em um país pequeno, o preço interno sobe por inteiro. Em um país grande, o aumento da oferta reduz o preço mundial, piora os termos de troca e aumenta a perda.

#exemplo("subsídio à exportação")[
Suponha agora que o preço mundial seja 40, com as mesmas curvas da Ilha da Garoa. O consumo é 100, a produção 250 e a exportação 150. Um subsídio de 5 leva o preço interno a 45: consumo de 50, produção de 275 e exportação de 225.

- Consumidores perdem $5 times (100 + 50)/2 = 375$.
- Produtores ganham $5 times (250 + 275)/2 = "1.312,50"$.
- O governo gasta $5 times 225 = "1.125"$.
- Resultado: $"1.312,50" - 375 - "1.125" = -"187,50"$.

O governo gasta mais do que o ganho líquido dos agentes privados, e a diferença é a perda de peso morto.
]

Outras barreiras são exigências de conteúdo local (#emph[domestic content requirements]), padrões técnicos usados como obstáculo, licenças e burocracia aduaneira.

#table(columns: (1.35fr, 1fr, 1fr, 1fr, 1.15fr), table.header([Efeito no país que adota], [Tarifa], [Cota], [VER], [Subsídio à exportação]),
[Preço interno], [Sobe], [Sobe], [Sobe], [Sobe],
[Consumo interno], [Cai], [Cai], [Cai], [Cai],
[Produção interna], [Sobe], [Sobe], [Sobe], [Sobe],
[Comércio], [Importa menos], [Importa menos], [Importa menos], [Exporta mais],
[Excedente do produtor], [Sobe], [Sobe], [Sobe], [Sobe],
[Excedente do consumidor], [Cai], [Cai], [Cai], [Cai],
[Governo], [Arrecada], [Depende das licenças], [Nada], [Gasta],
[Bem-estar, país pequeno], [Cai], [Cai], [Cai], [Cai],
[Bem-estar, país grande], [Pode subir], [Pode subir], [Cai], [Cai])

Na coluna da restrição voluntária, "país que adota" é o país *importador*, onde os efeitos são sentidos.

#prova[
Para um país pequeno, a resposta sobre bem-estar é sempre queda, com qualquer instrumento. A hierarquia mais cobrada compara, para a mesma quantidade importada, tarifa e VER: a VER é pior para o importador, porque a renda da cota vai para fora. Lembre também que *todos* os instrumentos da tabela elevam o preço interno, inclusive o subsídio à exportação.
]

=== 6.5 Blocos comerciais

Um *bloco comercial regional* (#emph[regional trading agreement]) reduz barreiras entre alguns países. Os tipos formam uma escada, em que cada degrau contém o anterior.

#table(columns: (1.6fr, 0.8fr, 0.9fr, 0.9fr, 1fr, 0.8fr), table.header([Tipo], [Livre comércio interno], [Tarifa externa comum], [Fatores circulam], [Políticas econômicas comuns], [Moeda única]),
[Área de livre comércio (#emph[free trade area])], [Sim], [Não], [Não], [Não], [Não],
[União aduaneira (#emph[customs union])], [Sim], [Sim], [Não], [Não], [Não],
[Mercado comum (#emph[common market])], [Sim], [Sim], [Sim], [Não], [Não],
[União econômica (#emph[economic union])], [Sim], [Sim], [Sim], [Sim], [Não],
[União monetária (#emph[monetary union])], [Sim], [Sim], [Sim], [Sim], [Sim])

O acordo entre Estados Unidos, México e Canadá (USMCA), em vigor desde julho de 2020 no lugar do NAFTA, é uma área de livre comércio: cada país mantém sua política tarifária com terceiros. Por isso são necessárias *regras de origem* (#emph[rules of origin]), que evitam a entrada de produtos de fora pelo membro de menor tarifa. A Europa percorreu os degraus: união aduaneira em 1968, mercado único em 1993 e, depois, moeda comum entre parte dos membros. Desde janeiro de 2026, com a entrada da Bulgária, 21 países usam o euro.

==== Criação e desvio de comércio

Um bloco reduz barreiras para alguns, e por isso o ganho de bem-estar não é garantido.

- *Criação de comércio* (#emph[trade creation]): a produção interna cara é substituída por importação mais barata do parceiro. Há ganho.
- *Desvio de comércio* (#emph[trade diversion]): a importação do fornecedor mundial mais barato é substituída pela de um parceiro mais caro, só porque ele deixou de pagar a tarifa. Há perda de eficiência.

#exemplo("criação ou desvio?")[
Uma camisa custa 50 se feita no país, 42 no parceiro do bloco e 38 no resto do mundo.

*Tarifa inicial de 40%.* Com ela, a camisa do parceiro chega a 58,80 e a do resto do mundo a 53,20. O país produz em casa, a 50. Com o bloco, a do parceiro entra a 42 e desloca a produção interna: *criação de comércio*, com economia de 8 por unidade.

*Tarifa inicial de 20%.* A camisa do parceiro custa 50,40 e a do resto do mundo, 45,60. O país importa do resto do mundo. Com o bloco, passa a comprar do parceiro por 42. O consumidor economiza 3,60, mas o governo perde 7,60 de arrecadação. O custo real para o país foi de 38 para 42: *desvio de comércio*, com perda de 4 por unidade nas compras que já existiam.
]

==== Motivações e obstáculos

Os países formam blocos para obter ganhos de comércio com menos dificuldade do que em negociações globais, aumentar a concorrência e a escala, atrair investimento, melhorar o poder de barganha e reduzir a chance de conflito entre os membros. Entre os obstáculos estão diferenças culturais e históricas, a perda de autonomia na política econômica e o custo de ajuste dos setores deslocados. Quanto mais alto o degrau, maior a perda de autonomia: em uma união monetária, o país não tem juros nem câmbio próprios.

#mercado[
O Mercosul tem Brasil, Argentina, Paraguai, Uruguai e Bolívia, esta admitida em 2024 e em fase de adaptação; a Venezuela está suspensa. O nome fala em mercado comum, mas o bloco funciona como união aduaneira incompleta, pois a tarifa externa comum tem listas de exceção. O acordo comercial provisório com a União Europeia passou a ser aplicado provisoriamente em 1º de maio de 2026. Não é cobrado na prova.
]

#resumo[
- O comércio decorre da vantagem comparativa: menor custo de oportunidade.
- Ricardo explica a vantagem pela tecnologia; Heckscher-Ohlin, pela dotação de fatores.
- Ganhos do comércio são dispersos; perdas são concentradas.
- Tarifa em país pequeno: consumidor perde $A+B+C+D$, produtor ganha A, governo ganha C, perda líquida $B + D$.
- País grande pode ganhar com a tarifa pela melhora dos termos de troca, se não houver retaliação.
- Cota equivale à tarifa, mas a área C fica com o dono da licença; na VER, vai para o exterior.
- Subsídio à exportação também encarece o bem para o consumidor interno.
- Escada dos blocos: livre comércio, tarifa externa comum, circulação de fatores, políticas comuns, moeda única.
- Criação de comércio aumenta o bem-estar; desvio o reduz.
]

#questoes((
(q: [Um trabalhador de Lira produz 10 cadeiras ou 5 mesas por dia; um de Mirim, 6 cadeiras ou 2 mesas. É correto afirmar que:],
 a: [Lira tem vantagem comparativa em mesas.],
 b: [Mirim tem vantagem comparativa em mesas.],
 c: [não há ganho com o comércio, pois Lira é melhor nos dois bens.],
 r: "A", e: [Uma mesa custa 2 cadeiras em Lira e 3 em Mirim. Lira tem vantagem comparativa em mesas e Mirim em cadeiras, o que exclui B. A alternativa C confunde vantagem absoluta com comparativa.]),
(q: [Um país pequeno importa 80 unidades ao preço mundial de 10. Uma tarifa de 2 aumenta a produção interna em 10 unidades e reduz o consumo em 20. A perda de peso morto é:],
 a: [20.], b: [30.], c: [60.],
 r: "B", e: [$1/2 times 10 times 2 + 1/2 times 20 times 2 = 10 + 20 = 30$. O valor 20 conta apenas a distorção de consumo. O valor 60 esquece o fator 1/2.]),
(q: [No caso da questão anterior, a arrecadação da tarifa é:],
 a: [60.], b: [100.], c: [160.],
 r: "B", e: [A importação cai para $80 - 10 - 20 = 50$, e $50 times 2 = 100$. O valor 160 usa a importação anterior à tarifa. O valor 60 aplica a tarifa à redução das importações (30).]),
(q: [Para a mesma quantidade importada, uma restrição voluntária à exportação é pior para o país importador do que uma tarifa porque:],
 a: [a renda da cota fica com os exportadores estrangeiros.],
 b: [o preço interno sobe mais.],
 c: [os produtores internos deixam de ganhar.],
 r: "A", e: [Com igual quantidade importada, o preço e o ganho do produtor são os mesmos, o que descarta B e C. A diferença é a área que seria arrecadação e vai para o exterior.]),
(q: [Em um país pequeno, um subsídio à exportação mais provavelmente:],
 a: [reduz o preço interno e aumenta o bem-estar.],
 b: [mantém o preço interno e reduz a arrecadação.],
 c: [aumenta o preço interno e reduz o bem-estar.],
 r: "C", e: [O produtor só vende no país se receber o mesmo que obtém exportando com subsídio, e o preço interno sobe. O gasto do governo supera o ganho líquido privado. As alternativas A e B ignoram o desvio das vendas para o exterior.]),
(q: [Três países eliminam tarifas entre si, adotam a mesma tarifa para terceiros e não permitem livre circulação de trabalhadores. O acordo é:],
 a: [uma área de livre comércio.], b: [um mercado comum.], c: [uma união aduaneira.],
 r: "C", e: [A tarifa externa comum distingue a união aduaneira da área de livre comércio (A). O mercado comum (B) exigiria a circulação de trabalho e capital.]),
(q: [Um país passa a importar vinho de um parceiro do bloco a custo maior que o do antigo fornecedor, que continua sujeito a tarifa. Esse efeito é chamado de:],
 a: [desvio de comércio.], b: [criação de comércio.], c: [melhora dos termos de troca.],
 r: "A", e: [O fornecedor mais eficiente foi trocado por causa da preferência tarifária. Haveria criação (B) se a importação substituísse produção interna mais cara. Os termos de troca (C) pioram, já que a importação custa mais ao país.]),
(q: [No modelo de Heckscher-Ohlin, um país com abundância de capital que se abre ao comércio mais provavelmente:],
 a: [exporta bens intensivos em trabalho, e a renda do capital cai.],
 b: [exporta bens intensivos em capital, e a renda do trabalho cai em termos relativos.],
 c: [exporta bens intensivos em capital, e a distribuição de renda não muda.],
 r: "B", e: [O país exporta o que usa seu fator abundante, cuja remuneração sobe em relação à do escasso. A alternativa A inverte o padrão. A C vale para o modelo ricardiano, de um só fator, em que não há redistribuição.]),
(q: [Um país grande pode aumentar o próprio bem-estar com uma tarifa desde que:],
 a: [não haja retaliação e o preço mundial caia o suficiente.],
 b: [a tarifa seja alta o bastante para eliminar as importações.],
 c: [o produtor interno ganhe mais do que o consumidor perde.],
 r: "A", e: [O ganho vem dos termos de troca e precisa superar a perda de peso morto. Sem importações (B) não há arrecadação nem ganho de termos de troca. A condição C não ocorre: a perda do consumidor supera sempre o ganho do produtor em um bem importado.]),
))
