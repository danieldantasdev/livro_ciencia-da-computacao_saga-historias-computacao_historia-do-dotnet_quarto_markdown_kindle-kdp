# Capa e identidade visual da saga

A capa de cada volume é um SVG gerado a partir de um modelo comum, exportado em JPEG de 1600 x 2560 px (o tamanho ideal da KDP para a capa de e-book, em JPEG ou TIFF e RGB, segundo a página "What criteria does my eBook's cover image need to meet?" da KDP, lida em 16/12/2026). As decisões estão no [ADR001](../../documentacoes/registros-de-decisao-de-arquitetura/ADR001-identidade-visual-da-saga.md).

## Pastas

- `modelo.svg`: a estrutura fixa da capa, com marcas `@@...@@` no lugar do que muda por volume
- `fontes/`: Source Serif 4, Inter e JetBrains Mono (esta só nas alternativas), com as licenças OFL 1.1
- `alternativas/`: as capas do volume 2 que foram propostas e não entraram, para uma troca futura (veja o [README dela](alternativas/README.md))
- `volume-2/`: `dados.env` (textos e cores), `forma.svg` (a linha do tempo) e `capa.jpg` (o resultado)

## Gerar a capa

```sh
cd codigos-fontes/capa
sh gerar-capa.sh volume-2
```

Para refazer a prévia de uma alternativa: `sh gerar-capa.sh alternativas/b-desenho-tecnico`.

O script embute as fontes no SVG e exporta pelo Quick Look do macOS (`qlmanage` e `sips`); em outro sistema, troque essa etapa por outra ferramenta de rasterização. O EPUB não leva a capa dentro (a KDP não converte o arquivo com ela); o JPEG é enviado à parte, na etapa de capa do painel. O PDF, ao contrário, abre com a capa em página inteira: o caminho `capa/volume-2/capa.jpg` está escrito no `codigos-fontes/_quarto.yml` (bloco `pdf`, no `include-in-header`), e um volume novo muda esse caminho junto.

## Novo volume

Copie `volume-2/` para `volume-N/`, mude os textos e a cor de destaque em `dados.env`, desenhe a forma em `forma.svg` (um fragmento SVG, só com os elementos, sem a marca `<svg>`, no sistema de coordenadas de 1600 x 2560 px e na área entre y 330 e 1400) e rode o script. O `dados.env` é lido como script de shell: use aspas nos valores e não ponha `$` nem crases neles.

## Paleta do volume 2

| Uso | Cor |
| --- | --- |
| Fundo (degradê) | #2B1660, #1A0F3D, #0F0826 |
| Destaque do volume | #B794F6, #7C5CD6 |
| Texto | #F4EFFF |
| Texto de apoio | #B9A9E0 |
| Roxo do miolo | #5B3BB0 |
