# ADR002: estilo dos diagramas da saga Histórias da Computação

- **Situação:** Proposto
- **Data:** 2026-12-16
- **Tarefa:** #102

## Contexto

O livro não tinha nenhuma imagem no miolo. O autor quer diagramas e fluxos que expliquem os conceitos e deem uma marca visual à saga (entrevista de 16/12/2026, registrada na #101). O [ADR001](ADR001-identidade-visual-da-saga.md) fixou a identidade da capa e o roxo do miolo (títulos, links e tabelas), mas não tratou de figuras; este ADR estende o ADR001 às figuras, sem mudar o que ele fixou. O volume 1 e os próximos capítulos vão reaproveitar o estilo; depois da publicação, mudá-lo só com nova edição.

## Opções consideradas

1. **Diagramas geométricos no estilo da capa:** roxo da saga, traço e formas da linha do tempo, sem personagem. Fáceis de manter iguais entre volumes e sem licença de imagem.
2. **Personagem ou mascote recorrente:** dá uma assinatura mais forte, mas depende de um ilustrador, é difícil de manter igual entre volumes e foi adiado pelo autor.
3. **Os dois:** adiado até o autor ver o estilo dos diagramas no EPUB.

## Decisão

- Diagramas e fluxos geométricos, sem personagem (a opção 1).
- Fundo branco; roxo `#5B3BB0` nos traços, nas datas e nos rótulos de destaque, e `#B794F6` como apoio opcional, só para formas e nunca para texto (não passa em escala de cinza sobre o branco); texto em `#1F1535`; fonte Inter (licença OFL 1.1, a mesma da capa), em 34 px sobre uma figura de 1000 px de largura.
- Legível em escala de cinza: nada depende só da cor; o destaque usa tamanho, preenchimento e negrito.
- Cada figura é um SVG em `codigos-fontes/figuras/`, que é a fonte (a fonte Inter só entra na exportação, então o arquivo isolado não deve ser entregue), com o PNG gerado pelo `gerar-figura.sh` do repositório central (a mesma largura do SVG, fundo branco; o 1x foi escolhido em 17/12/2026 porque o dobro deixava o EPUB com 7,6 MB e o 1x o deixa com 4,9 MB). O EPUB usa o PNG, porque o SVG isolado não leva a fonte e cairia numa fonte genérica; o teste no Kindle Previewer confirma a escolha. O tamanho dos PNGs pesa no EPUB e no custo de entrega da KDP.
- No EPUB, a figura e a legenda saem centralizadas por uma regra de `codigos-fontes/templates/epub.css`, que vale para todas as figuras e não muda as tabelas; no PDF o LaTeX já as centraliza.
- Gráficos de dados seguem o mesmo estilo e só têm a forma de barras (horizontais ou agrupadas): o eixo começa em zero, o valor vem escrito em cada barra, e duas séries se distinguem por barra preenchida e barra só com contorno, nunca só pela cor. Não há gráfico de pizza nem de dispersão. A legenda diz de onde vêm os números.
- Cada figura tem legenda com a fonte, texto alternativo em português (`fig-alt`) e referência `@fig-...` no texto, e só redesenha o que o capítulo já afirma.

## Consequências

- Os próximos diagramas e os do volume 1 copiam o SVG de base e o script.
- A exportação usa o Quick Look do macOS, como a capa; em outro sistema é preciso outra ferramenta de rasterização.
- A declaração de IA da KDP passa a cobrir também as imagens do miolo.
- Mudar o estilo depois da publicação do volume 1 obriga a refazer as figuras publicadas.
