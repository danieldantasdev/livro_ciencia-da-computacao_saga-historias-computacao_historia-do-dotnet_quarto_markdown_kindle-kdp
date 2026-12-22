# Verificar os links toda semana

- **Pergunta que responde:** como um link quebrado das referências vira uma tarefa?
- **Tipo:** sequência
- **Assunto:** referências
- **Descreve:** `.github/workflows/verificar-links.yml`, `codigos-fontes/referencias.bib`
- **Última conferência:** 2026-12-22

```mermaid
sequenceDiagram
    autonumber
    participant gatilho as Agenda ou Daniel
    participant livro as verificar-links.yml
    participant script as verificar-links.sh, do central
    participant sites as Sites citados
    participant gh as GitHub

    gatilho->>livro: Segunda-feira, ou execução à mão
    livro->>script: Roda pelo modelo-verificar-links.yml@v2
    loop Cada url do referencias.bib
        script->>sites: Pede a página
        sites-->>script: Código de resposta
    end
    opt Há link quebrado, com 404, 410 ou falha de DNS
        script->>gh: Abre a tarefa de cada um, se ainda não houver uma aberta
    end
    opt Há link inconclusivo, com outra resposta de erro ou sem resposta
        script->>livro: Não abre tarefa
    end
    script->>livro: Escreve o resumo da execução, com os quebrados e os inconclusivos
```

**Legenda:** cada seta cheia é uma chamada, e a tracejada é uma resposta. A agenda roda às 12h UTC de segunda-feira, e a execução à mão é `gh workflow run verificar-links`. A tarefa se chama `docs: corrige o link quebrado de <chave>`, leva o rótulo `área: documentação` e entra na milestone aberta de entrega mais próxima. Resposta 2xx ou 3xx é link bom. A execução não roda em PR e não bloqueia nada. Ela confere só se a página responde, e não se o conteúdo ainda sustenta o que o livro diz.
