# Fluxo de ponta a ponta do livro

- **Pergunta que responde:** por onde uma mudança no livro entra, e que caminho percorre até o leitor?
- **Tipo:** processo
- **Assunto:** fluxo de trabalho
- **Descreve:** `.github/workflows/`, `codigos-fontes/`, `documentacoes/publicacao-kdp.md`
- **Última conferência:** 2026-12-22

Este é o diagrama geral. Cada parte tem o seu desenho de detalhe:

- da branch ao release: [da tarefa ao release](da-tarefa-ao-release.md);
- o que vira EPUB e PDF: [da fonte ao livro](../conteineres/da-fonte-ao-livro.md);
- o que o CI confere: [testes](../conteineres/testes.md) e [job de integração](../sequencias/job-de-integracao-no-ci.md);
- depois do merge: [publicar depois do merge](../sequencias/publicar-depois-do-merge.md);
- links das referências: [verificar os links toda semana](../sequencias/verificar-links-toda-semana.md);
- do EPUB à venda: [do EPUB ao painel da KDP](do-epub-ao-painel-da-kdp.md).

```mermaid
flowchart TD
    ideia{{"Ideia ou problema"}} -.->|Daniel pede| tarefa
    links[["Verificação de links,<br/>toda semana"]] -->|link quebrado| tarefa["Tarefa no Project"]
    tarefa -.->|Daniel pede| mudanca["Branch, texto ou exemplo e commit"]
    mudanca -.->|Daniel pede| pr["Pull request"]
    pr --> ci[["CI: constrói o livro, testa e<br/>confere o texto e o CHANGELOG"]]
    ci -->|falhou| mudanca
    ci -.->|passou, Daniel pede| merge["Merge na main"]
    merge --> publicar[["publicar: tag e release<br/>com os EPUBs e o PDF,<br/>se a versão fechou"]]
    publicar -.->|Daniel gera o EPUB| kdp{{"Kindle Previewer e painel da KDP"}}
    kdp --> leitor(["Leitor"])
    kdp -->|há o que corrigir| tarefa

    classDef humano stroke-dasharray: 5 5
    class ideia,kdp humano
```

**Legenda:** seta cheia é o que segue sozinho ou obrigatoriamente; seta pontilhada é um passo que o Daniel pede. Barras laterais: automático. Os hexágonos tracejados são do Daniel, e o envio é manual: nada no repositório envia o livro à KDP. Em dezembro de 2026 o livro ainda não está à venda (tarefa #188). As skills que movem a tarefa estão em [status da tarefa](../estados/status-da-tarefa.md).
