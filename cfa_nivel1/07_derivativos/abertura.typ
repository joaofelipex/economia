#import "../estilo.typ": *
= Derivativos e Gestão de Risco

Um derivativo é um contrato cujo valor depende do comportamento de outra coisa: o preço de uma ação, uma taxa de juros, uma moeda, uma safra, a saúde financeira de um devedor. Essa dependência tem duas consequências, e a apostila inteira gira em torno delas. A primeira é econômica: o contrato permite transferir um risco sem transferir o ativo que lhe dá origem. A segunda é de apreçamento: se o derivativo reage de modo conhecido ao ativo de referência, é possível combinar ativo, derivativo e empréstimo em uma carteira sem risco, e essa carteira só pode render a taxa livre de risco. Quase todas as fórmulas adiante são aplicações dessa única frase.

No programa de 2027, o assunto pesa de 6% a 9% da prova, o que corresponde a algo entre 11 e 16 das 180 questões. É um peso moderado, com um atrativo: o conteúdo é curto, muito encadeado e volta com força nos Níveis II e III. O estudo aqui rende também em outras partes da prova, porque a paridade coberta de juros, as taxas a termo e as opções embutidas em títulos usam o mesmo raciocínio.

=== Mapa dos módulos

#table(columns: (auto, 1.5fr, 1.9fr),
  table.header([Módulo], [Tema], [Pergunta que ele responde]),
  [1], [Instrumentos e mercados], [O que é um derivativo, onde é negociado e quem garante a outra ponta?],
  [2], [Compromissos a termo e direitos contingentes], [Quanto cada contrato paga no vencimento e quanto sobra depois do prêmio?],
  [3], [Benefícios, riscos e usos], [Por que empresas e investidores usam derivativos e onde costumam errar?],
  [4], [Arbitragem, replicação e custo de carregamento], [Como o preço à vista determina o preço a termo?],
  [5], [Contratos a termo e taxas a termo], [Qual é a diferença entre preço e valor, e como se obtém a taxa de um FRA?],
  [6], [Contratos futuros], [O ajuste diário muda o valor? E muda o preço?],
  [7], [Swaps], [Como se calcula a taxa fixa que zera o valor inicial?],
  [8], [Opções: valor e fatores], [De que é feito o prêmio de uma opção e o que o faz variar?],
  [9], [Paridade put-call], [Como construir um instrumento a partir dos outros?],
  [10], [Modelo binomial de um período], [Como apreçar uma opção sem conhecer a probabilidade de alta?],
)

Os módulos 1 a 3 são descritivos. O módulo 4 é o alicerce dos seguintes: 5, 6 e 7 aplicam a mesma ideia a contratos que obrigam as duas partes, enquanto 8, 9 e 10 a estendem a contratos que dão a escolha a uma delas.

=== Ligações com outras apostilas

- *Métodos Quantitativos*: valor presente, capitalização composta e contínua, e o princípio da ausência de arbitragem.
- *Economia*: a paridade coberta de juros é o contrato a termo de câmbio visto pelo lado macroeconômico.
- *Renda Fixa*: taxas à vista, taxas par, taxas a termo e duração reaparecem nos FRAs, nos futuros de juros e nos swaps; o CDS conversa com o módulo de risco de crédito.
- *Construção de Carteiras*: derivativos são ferramentas para alterar a exposição ao risco sem negociar a carteira inteira.

=== Como estudar

Comece desenhando. Para cada contrato, faça o gráfico do resultado no vencimento antes de decorar qualquer fórmula: o desenho evita a maior parte dos erros de sinal. Em seguida, para cada questão de apreçamento, escreva a carteira que replica o contrato e pergunte quanto ela custa hoje. Por fim, separe sempre duas palavras que o uso cotidiano confunde: *preço* (a taxa ou o valor fixado no contrato) e *valor* (o que a posição vale para quem a detém). Um contrato a termo pode ter preço de \$63 e valor zero ao mesmo tempo, e a prova explora essa distinção.

Os exemplos usam empresas e números fictícios. O símbolo \$ indica uma moeda genérica. Salvo aviso, as taxas são anuais efetivas, de modo que $(1+r)^T$ capitaliza por $T$ anos; quando a capitalização for contínua, o texto diz isso e usa $e^(r T)$.
