# Da fonte ao livro

- **Pergunta que responde:** que peças de `codigos-fontes/` viram o EPUB e o PDF, e quais ficam de fora do livro?
- **Tipo:** contêineres
- **Assunto:** geração do livro
- **Descreve:** `codigos-fontes/_quarto.yml`, `codigos-fontes/capitulos/`, `codigos-fontes/apendices/`, `codigos-fontes/figuras/`, `codigos-fontes/codigo/`, `codigos-fontes/referencias.bib`, `codigos-fontes/templates/`, `codigos-fontes/capa/`
- **Última conferência:** 2026-12-25

```mermaid
---
config:
  c4:
    c4ShapeMargin: 100
    diagramMarginX: 40
    wrap: true
---
C4Container
    title Da fonte ao livro

    Container_Boundary(fonte, "codigos-fontes") {
        Container(exemplos, "Exemplos de código", "codigo/", "18 pastas de projetos .NET; o texto as cita, e o EPUB não as inclui")
        Container(texto, "Texto", "capitulos/ e apendices/, em .qmd", "18 capítulos, 4 apêndices e as páginas de abertura")
        Container(figuras, "Figuras", "figuras/", "SVG, que é a fonte, e PNG, que o texto usa")
        Container(refs, "Referências", "referencias.bib", "339 entradas, citadas no texto com [@chave]")
        Container(quarto, "Quarto", "_quarto.yml", "Ordem dos capítulos e os formatos EPUB e PDF")
        Container(capa, "Capa", "capa/", "O capa.jpg sai do modelo em SVG e do código do volume (volume-a-verificar/codigo.svg); as prévias das capas alternativas ficam em alternativas/; o capa.jpg entra no PDF e no EPUB com capa (só para leitura), nunca no EPUB da KDP")
        Container(livro, "Livro gerado", "_book/", "O EPUB, já ajustado, e o PDF, que o Quarto gera direto; o EPUB com capa, só para leitura, sai à parte em com-capa/ e, na release, com -com-capa no nome")
        Container(ajuste, "Ajustes do livro", "templates/, em sh, Lua e CSS", "O filtro deixa a referência clicável inteira, no EPUB e no PDF; o script marca o começo da leitura, acerta o índice e o agrupa por parte, só no EPUB")
    }

    Rel_R(exemplos, texto, "Citados no texto")
    Rel_L(figuras, texto, "Entram pelo PNG")
    Rel_D(texto, quarto, "Lê na ordem do _quarto.yml")
    Rel_R(refs, quarto, "Bibliografia")
    Rel_D(quarto, ajuste, "Depois de gerar")
    Rel_L(ajuste, livro, "Entrega o EPUB ajustado")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```

**Legenda:** padrão do C4 nível 2: cada caixa é uma pasta ou um arquivo de `codigos-fontes/`. Toda seta é horizontal ou vertical, porque o Mermaid curva as diagonais. Por isso o PDF, que o Quarto gera direto em `_book/`, e a capa ficam sem seta: o PDF é dito na caixa do "Livro gerado" e a capa na caixa da "Capa". A capa entra no PDF e no EPUB com capa, e o Daniel a envia à parte ao painel da KDP. A pasta `alternativas/` guarda as capas que não foram escolhidas, cada uma com o SVG e a prévia em JPEG, para uma troca futura; nenhuma entra no livro. O "Ajuste do EPUB" roda como `post-render` do `_quarto.yml`. Fica de fora quem testa os exemplos (`testes/integracoes/`, em `conteineres/testes.md`) e quem roda a geração no CI (em `sequencias/publicar-depois-do-merge.md`).
