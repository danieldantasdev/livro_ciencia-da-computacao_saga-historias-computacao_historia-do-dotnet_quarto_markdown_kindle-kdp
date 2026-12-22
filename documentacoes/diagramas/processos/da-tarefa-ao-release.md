# Da tarefa ao release do livro

- **Pergunta que responde:** o que o livro acrescenta ao processo do repositório central, do PR ao release com o EPUB e o PDF?
- **Tipo:** processo
- **Assunto:** fluxo de trabalho
- **Descreve:** `.github/workflows/livro.yml`, `.github/workflows/changelog.yml`, `.github/workflows/publicar.yml`
- **Última conferência:** 2026-12-22

Os passos da ideia até o commit são os do [diagrama do repositório central](https://github.com/danieldantasdev/claude-code-vertical_marketplace-skills-agents-hooks_personal-toolkit_github-actions_posix-sh-2024/blob/main/documentacoes/diagramas/processos/da-tarefa-ao-release.md), e não se repetem aqui. Este desenho começa na branch com a mudança pronta e mostra o que é próprio do livro.

```mermaid
flowchart TD
    inicio(["Branch com a mudança<br/>passos do repositório central"]) --> pr["Pull request com Closes<br/>github-criar-pr"]
    pr --> ci["CI do livro, em paralelo<br/>construir, testes e changelog"]
    ci --> passa{"CI passa?"}
    passa -->|não| corrige["Corrige na branch"]
    corrige --> ci
    passa -->|sim| conferencia{{"Daniel confere e pede o merge"}}
    conferencia --> ultima{"Última tarefa<br/>da milestone?"}
    ultima -->|sim| versao["Versão fechada no CHANGELOG<br/>na branch, antes do merge"]
    versao --> merge["Merge e limpeza<br/>github-mesclar-pr"]
    ultima -->|não| merge
    merge --> publicar{"Job publicar:<br/>há versão fechada sem tag?"}
    publicar -->|não| fim(["Tarefa concluída"])
    publicar -->|sim| release["Tag, release e milestone fechada"]
    release --> construir["Job construir:<br/>gera o EPUB e o PDF"]
    construir --> valida{"EPUBCheck passa?"}
    valida -->|sim| anexa["EPUB e PDF anexados ao release"]
    valida -->|não| vazio(["Release sem os arquivos"])
    anexa --> fim

    classDef humano stroke-dasharray: 5 5
    class conferencia humano
```

**Legenda:** losango é decisão e o hexágono tracejado é o ponto em que só o Daniel decide: nenhum merge acontece sem o pedido dele. O "CI do livro" são os três workflows que rodam em todo PR: `construir` e `testes` (no `livro.yml`) e `changelog`. O fechamento da versão entra na branch do último PR da milestone, antes do merge, porque a `main` não aceita commit direto. A diferença do livro em relação ao central está nos dois últimos passos: o `publicar.yml` gera o EPUB e o PDF e anexa os dois ao release. Erro do EPUBCheck reprova o job, no PR e na publicação. O envio do EPUB à KDP não está aqui: é um passo manual, em `processos/do-epub-ao-painel-da-kdp.md`.
