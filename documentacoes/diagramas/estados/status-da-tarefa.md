# Status da tarefa

- **Pergunta que responde:** por que estados uma tarefa deste livro passa no Project, e qual skill move cada um?
- **Tipo:** estados
- **Assunto:** fluxo de trabalho
- **Descreve:** o GitHub Project 21 deste repositório (linha "GitHub Project" do `CLAUDE.md`) e as skills `github-criar-tarefa`, `git-criar-branch`, `github-criar-pr` e `github-mesclar-pr` do plugin `base`, que ficam no repositório central
- **Última conferência:** 2026-12-22

```mermaid
stateDiagram-v2
    direction LR
    [*] --> AFazer: github-criar-tarefa
    AFazer: A fazer
    EmAndamento: Em andamento
    EmRevisao: Em revisão
    Concluido: Concluído
    AFazer --> EmAndamento: git-criar-branch
    EmAndamento --> EmRevisao: github-criar-pr, ou tarefas-executar
    EmRevisao --> Concluido: github-mesclar-pr
    Concluido --> [*]
```

**Legenda:** cada seta traz o que faz a passagem; o `tarefas-executar` é o laço autônomo do plugin, que também põe a tarefa em "Em revisão" quando abre o PR de uma tarefa `execução: autônoma`. O PR entra no Project junto com a tarefa, e os dois ficam em "Em revisão" e depois em "Concluído". As quatro opções do campo Status do Project 21 são exatamente estas. Nenhuma skill move a tarefa para trás: uma correção depois de CI vermelho ou de revisão continua em "Em revisão". É o mesmo desenho do repositório central, repetido aqui porque o Project e as skills são usados do mesmo jeito neste livro.
