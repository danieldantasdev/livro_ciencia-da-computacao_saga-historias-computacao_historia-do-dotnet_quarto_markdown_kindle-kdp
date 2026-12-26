# Figuras do livro

Diagramas do miolo, no estilo do [ADR002](../../documentacoes/registros-de-decisao-de-arquitetura/ADR002-estilo-dos-diagramas-da-saga.md). O [plano das figuras](../../documentacoes/plano-das-figuras.md) lista cada uma, por capítulo.

## Arquivos

- `nome.svg`: a fonte da figura, com a marca `@@FONTE_SANS@@` no lugar da fonte (ela só entra na exportação); aberto sozinho, cai numa fonte genérica, então só o PNG vai para o livro
- `nome.png`: o resultado, na mesma largura do SVG (1x) e com fundo branco; é o que os capítulos usam

## Gerar uma figura

O `gerar-figura.sh` fica no repositório central. Da raiz deste repositório, com um clone do central:

```sh
sh <clone-do-central>/codigos-fontes/testes-de-livro/gerar-figura.sh codigos-fontes/figuras linha-do-tempo-2000-2002
```

O script embute a Inter (de `codigos-fontes/capa/fontes/`) e exporta pelo Quick Look do macOS (`qlmanage` e `sips`).

## Estilo

| Uso | Valor |
| --- | --- |
| Fundo | #FFFFFF |
| Traço, datas e rótulos de destaque | #5B3BB0 |
| Apoio, opcional, só para formas (nunca texto) | #B794F6 |
| Texto | #1F1535, Inter, 34 px em 1000 px de largura |

A primeira linha do SVG traz `viewBox`, `width` e `height` iguais, com largura e altura pares (o script confere); 1000 px de largura é o padrão. A largura no capítulo é `85%` para figuras largas e `70%` para fluxos verticais. Nada pode depender só da cor: o destaque usa tamanho, preenchimento e negrito.

## Gráficos

Gráficos de dados são só de barras (horizontais ou agrupadas), no mesmo estilo: o eixo começa em zero, o valor vem escrito em cada barra (com fundo branco atrás, para a linha de grade não cortar o número), e duas séries se distinguem por barra preenchida e barra só com contorno. O modelo é `apis-por-versao-do-net-standard.svg`.

## Como usar no capítulo

```markdown
![Legenda. Fonte: elaborada a partir de [@chave].](../figuras/nome.png){#fig-nome width=85% fig-alt="Texto alternativo em português, com os itens na ordem em que aparecem."}
```

No texto, cite com `@fig-nome`.
