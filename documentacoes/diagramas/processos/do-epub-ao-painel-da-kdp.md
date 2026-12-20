# Do EPUB ao painel da KDP

- **Pergunta que responde:** que passos levam o EPUB do repositório até o livro à venda na Amazon KDP, e quais são do Daniel?
- **Tipo:** processo
- **Assunto:** publicação
- **Descreve:** `documentacoes/publicacao-kdp.md`, `codigos-fontes/_quarto.yml`, `codigos-fontes/capa/volume-2/capa.jpg`
- **Última conferência:** 2026-12-20

```mermaid
flowchart TD
    subgraph repo["Repositório"]
        gerar["Gera o EPUB sem capa dentro<br/>quarto render --to epub; o EPUB com capa não vai ao painel"]
    end

    subgraph daniel["Daniel"]
        previewer["Abre o EPUB no Kindle Previewer"]
        avisos{"Há avisos?"}
        conferencias["Leitura final e conferências<br/>grafia dos agradecimentos e números do capítulo 17"]
    end

    subgraph painel["Painel da KDP, Kindle eBook"]
        detalhes["Detalhes e série<br/>título, descrição, palavras-chave e categorias"]
        ia["Declaração de conteúdo gerado por IA"]
        conteudo["Conteúdo: com DRM, sem ISBN<br/>EPUB e capa.jpg, enviados à parte"]
        previa["Prévia no visualizador do painel"]
        preco["Loja principal Amazon.com.br<br/>KDP Select, royalty de 70% e R$ 31,99"]
        rascunho["Salva como rascunho<br/>fim da v1.3.0"]
        revisao["Envia para revisão<br/>v1.4.0, tarefa #188"]
        noar(["Página no ar<br/>anota o link e o ASIN"])
    end

    gerar --> previewer
    previewer --> avisos
    avisos -->|sim: corrige o livro por PR| gerar
    avisos -->|não| conferencias
    conferencias --> detalhes
    detalhes --> ia
    ia --> conteudo
    conteudo --> previa
    previa --> preco
    preco --> rascunho
    rascunho --> revisao
    revisao --> noar
```

**Legenda:** losango é decisão. Todo passo das raias "Daniel" e "Painel da KDP" é manual: nada no repositório envia o livro à KDP, e é o `publicar.yml` que gera o EPUB e o PDF do release (em `processos/da-tarefa-ao-release.md`). Os valores a colar em cada passo estão nas seções de `documentacoes/publicacao-kdp.md`. A ordem dos campos no painel segue o roteiro, mas ela não foi verificada na tela. A v1.3.0 termina no rascunho, sem enviar para revisão; os dois últimos passos são da v1.4.0 (tarefa #188) e, em dezembro de 2026, ainda não aconteceram. O PDF não vai ao painel.
