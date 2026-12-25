# Guia de revisão independente

Você não escreveu o texto. O seu trabalho é achar erros, não elogiar. Leia antes `GUIA_AUTORES.md`.

1. **Questões às cegas.** Rode `python cfa_nivel1/compilar.py NN K cego` e `pdftotext -layout cfa_nivel1/_prova_NN_pK_cego.pdf`. Sem abrir os `.typ` nem outra saída, resolva **todas** as questões (dos módulos e do simulado) e grave as respostas em um arquivo no scratchpad **antes** de ver os gabaritos. Contas: refaça por programa. Marque as que admitem duas respostas, nenhuma, ou dependem de dado ausente.
2. **Compare** com os gabaritos (`r: "X"` nos `.typ`). Em cada divergência, descubra quem errou. Leia também os comentários: o motivo da certa e o das erradas precisam estar corretos.
3. **Leitura conceitual** do texto inteiro: definições, sinais, fórmulas, condições de validade, IFRS versus US GAAP, exemplos, tabelas e figuras contra o texto. Confira se todos os itens do programa daquele módulo foram cobertos.
4. **Fatos** (datas, normas, instituições, números do mundo real): confira por busca em fonte primária. O que não se confirmar deve ser corrigido ou retirado.
5. **Originalidade:** nada pode reproduzir ou traduzir objetivos, exemplos ou questões do CFA Institute ou de cursos.
6. **Língua:** português correto, termos em inglês certos, inglês do simulado natural e sem ambiguidade.

Corrija diretamente os `.typ` da parte que você revisa (mudanças pontuais, no estilo do texto; não reescreva o que está certo) e atualize o script em `verificacao/`. No fim, `checar.py NN K` sem erros, script com zero divergências, compilação sem erro e páginas alteradas vistas em imagem. Não use git, não mexa em arquivos comuns nem em outras partes, não dispare agentes.

Relatório curto: quantas questões resolveu às cegas e quantas bateram; lista dos erros encontrados (arquivo, o que era, o que ficou); cobertura do programa; o que não conseguiu confirmar.
