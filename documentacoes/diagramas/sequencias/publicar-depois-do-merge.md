# Publicar depois do merge

- **Pergunta que responde:** o que acontece, e em que ordem, depois de um merge na `main` do livro?
- **Tipo:** sequência
- **Assunto:** publicação
- **Descreve:** `.github/workflows/publicar.yml`
- **Última conferência:** 2026-12-22

```mermaid
sequenceDiagram
    autonumber
    participant gh as GitHub
    participant livro as publicar.yml
    participant modelo as Job publicar, modelo-publicar.yml@v2
    participant comando as versao-publicar
    participant construir as Job construir, modelo-livro-quarto.yml@v2

    gh->>livro: Push na main, depois do merge
    livro->>modelo: Roda o job publicar
    modelo->>modelo: Baixa o histórico e o comando versao-publicar, na tag v2
    modelo->>comando: Roda com a opção de fechar a milestone
    comando->>comando: Lê a última versão fechada no CHANGELOG
    alt A versão já tem tag
        comando-->>modelo: publicou = não
    else Versão nova
        comando->>gh: Cria a tag vX.Y.Z e o release com as notas
        comando->>gh: Fecha a milestone
        comando-->>modelo: publicou = sim, com a tag
    end
    modelo-->>livro: Saídas publicou, versao e tag
    opt publicou = sim
        livro->>construir: Roda o job construir, com a tag
        construir->>construir: Instala o Quarto e o TinyTeX
        loop epub e pdf
            construir->>construir: quarto render, e o post-render ajusta o EPUB
        end
        construir->>construir: Confere os arquivos e valida os EPUBs com o EPUBCheck
        construir->>gh: Sem erro, anexa os EPUBs e o PDF ao release da tag
    end
```

**Legenda:** cada seta cheia é uma chamada, e a tracejada é uma resposta. Sem versão fechada sem tag no `CHANGELOG.md`, o job `publicar` termina sem fazer nada e o `construir` nem roda: é o que acontece em todo merge que não fecha uma versão. O `publicar.yml` não move a tag `v2`, porque essa opção é só do repositório central. Falha no job `construir` (Quarto, TinyTeX, render, EPUBCheck ou envio) deixa o release, já criado, sem os arquivos ou só com parte deles; o que fazer está no `CLAUDE.md`, em "Quando a publicação reprova". O release de uma versão não significa livro à venda: o envio à KDP é manual (em `processos/do-epub-ao-painel-da-kdp.md`). O passo do PR, que gera os mesmos arquivos para conferir, está em `processos/da-tarefa-ao-release.md`.
