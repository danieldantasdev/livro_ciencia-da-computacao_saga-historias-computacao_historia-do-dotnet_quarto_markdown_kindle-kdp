# Diagramas

Os diagramas de arquitetura do repositório do livro, em Mermaid, por tipo de pasta. Esta tabela os lista por assunto; a regra 8 de arquitetura (do repositório central) confere que todo arquivo está aqui e tem a data da última conferência. As figuras do miolo do livro seguem o [ADR002](../registros-de-decisao-de-arquitetura/ADR002-estilo-dos-diagramas-da-saga.md) e ficam em `codigos-fontes/figuras/`.

| Assunto | Tipo | Diagrama | Pergunta que responde | Última conferência |
| --- | --- | --- | --- | --- |
| Visão geral | Contexto | [visao-geral](contexto/visao-geral.md) | Quem e o que fica ao redor do repositório do volume 2, *A História do .NET*? | 2026-12-22 |
| Geração do livro | Contêineres | [da-fonte-ao-livro](conteineres/da-fonte-ao-livro.md) | Que peças de `codigos-fontes/` viram o EPUB e o PDF, e quais ficam de fora do livro? | 2026-12-22 |
| Testes | Contêineres | [testes](conteineres/testes.md) | Onde vive cada tipo de teste do livro, e o que vem do repositório central? | 2026-12-22 |
| Testes | Sequência | [job-de-integracao-no-ci](sequencias/job-de-integracao-no-ci.md) | Em que ordem o CI de um PR roda os testes de integração dos exemplos de código? | 2026-12-22 |
| Fluxo de trabalho | Processo | [fluxo-de-ponta-a-ponta](processos/fluxo-de-ponta-a-ponta.md) | Por onde uma mudança no livro entra, e que caminho percorre até o leitor? | 2026-12-22 |
| Fluxo de trabalho | Processo | [da-tarefa-ao-release](processos/da-tarefa-ao-release.md) | O que o livro acrescenta ao processo do repositório central, do PR ao release com o EPUB e o PDF? | 2026-12-22 |
| Fluxo de trabalho | Estados | [status-da-tarefa](estados/status-da-tarefa.md) | Por que estados uma tarefa deste livro passa no Project, e qual skill move cada um? | 2026-12-22 |
| Publicação | Processo | [do-epub-ao-painel-da-kdp](processos/do-epub-ao-painel-da-kdp.md) | Que passos levam o EPUB do repositório até o livro à venda na Amazon KDP, e quais são do Daniel? | 2026-12-22 |
| Publicação | Sequência | [publicar-depois-do-merge](sequencias/publicar-depois-do-merge.md) | O que acontece, e em que ordem, depois de um merge na `main` do livro? | 2026-12-22 |
| Publicação | Linha do tempo | [milestones-e-versoes](linhas-do-tempo/milestones-e-versoes.md) | Que versões de cada livro da saga já saíram, e quais milestones vêm depois? | 2026-12-22 |
| Referências | Sequência | [verificar-links-toda-semana](sequencias/verificar-links-toda-semana.md) | Como um link quebrado das referências vira uma tarefa? | 2026-12-22 |
