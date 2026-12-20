# Capa e identidade visual da saga

A capa de cada volume é um SVG gerado a partir de um modelo comum, exportado em JPEG de 1600 x 2560 px (o tamanho ideal da KDP para a capa de e-book, em JPEG ou TIFF e RGB, segundo a página "What criteria does my eBook's cover image need to meet?" da KDP, lida em 16/12/2026). As decisões estão no [ADR003](../../documentacoes/registros-de-decisao-de-arquitetura/ADR003-capa-de-codigo-real-em-fundo-claro.md), que substitui o ADR001 no que toca à capa.

## Pastas

- `modelo.svg`: a estrutura fixa da capa (título no alto, bloco de código, faixa da saga e autor), com marcas `@@...@@` no lugar do que muda por volume
- `fontes/`: Source Serif 4, Inter e JetBrains Mono, com as licenças OFL 1.1
- `alternativas/`: as capas do volume 2 que foram propostas e não entraram (a escolhida, a `a-codigo-real`, é a mesma que o modelo gera), para uma troca futura (veja o [README dela](alternativas/README.md))
- `volume-2/`: `dados.env` (textos e cores), `codigo.svg` (o bloco de código da capa, com os números de linha, o destaque e o `dotnet run`) e `capa.jpg` (o resultado)

## Gerar a capa

```sh
cd codigos-fontes/capa
sh gerar-capa.sh volume-2
```

Para refazer a prévia de uma alternativa: `sh gerar-capa.sh alternativas/b-desenho-tecnico`.

O script embute as três fontes no SVG e exporta pelo Quick Look do macOS (`qlmanage` e `sips`); em outro sistema, troque essa etapa por outra ferramenta de rasterização. O EPUB não leva a capa dentro (a KDP não converte o arquivo com ela); o JPEG é enviado à parte, na etapa de capa do painel. O PDF, ao contrário, abre com a capa em página inteira: o caminho `capa/volume-2/capa.jpg` está escrito no `codigos-fontes/_quarto.yml` (bloco `pdf`, no `include-in-header`), e um volume novo muda esse caminho junto.

## Novo volume

Copie `volume-2/` para `volume-N/`, mude os textos e as cores em `dados.env` e escreva o programa do volume em `codigo.svg` (um fragmento SVG, só com os elementos, sem a marca `<svg>`, no sistema de coordenadas de 1600 x 2560 px e na área entre y 980 e 2230; as cores vão pelas classes `dest`, `com`, `num`, `tr-dest` e `tr-tinta` do modelo, nunca por `@@...@@`, que o fragmento não troca) e rode o script. O `dados.env` é lido como script de shell: use aspas nos valores e não ponha `$` nem crases neles.

## Paleta do volume 2

| Uso | Cor |
| --- | --- |
| Fundo (`FUNDO`) | #F7F4EC |
| Texto e filetes (`TINTA`) | #1A0F3D |
| Destaque do volume e roxo do miolo (`DESTAQUE`) | #5B3BB0 |
| Comentário do código (`COMENTARIO`) | #8A80A8 |
| Números de linha (`NUMERO`) | #B3A9D0 |
