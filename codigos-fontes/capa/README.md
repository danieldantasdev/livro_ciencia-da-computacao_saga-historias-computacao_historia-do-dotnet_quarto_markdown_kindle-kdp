# Capa e identidade visual da saga

A capa de cada volume é um SVG gerado a partir de um modelo comum, exportado em JPEG de 1600 x 2560 px (o tamanho ideal da KDP para a capa de e-book, em JPEG ou TIFF e RGB, segundo a página "What criteria does my eBook's cover image need to meet?" da KDP, lida em 16/12/2026). As decisões estão no [ADR003](../../documentacoes/registros-de-decisao-de-arquitetura/ADR003-capa-de-codigo-real.md), que substitui o ADR001 no que toca à capa.

## Pastas

- `modelo.svg`: a estrutura fixa da capa (título no alto, bloco de código, faixa da saga e autor), com marcas `@@...@@` no lugar do que muda por volume
- `fontes/`: Source Serif 4, Inter e JetBrains Mono, com as licenças OFL 1.1
- `alternativas/`: as capas do volume 2 que foram propostas e não entraram (a em uso, a `a3-codigo-real-roxa`, é a mesma que o modelo gera), para uma troca futura (veja o [README dela](alternativas/README.md))
- `volume-2/`: `dados.env` (textos e cores), `codigo.svg` (o bloco de código da capa, com os números de linha, o destaque e o `dotnet run`) e `capa.jpg` (o resultado)

## Gerar a capa

```sh
cd codigos-fontes/capa
sh gerar-capa.sh . volume-2
```

Para refazer a prévia de uma alternativa: `sh gerar-capa.sh alternativas/b-desenho-tecnico` (aqui o ponto não é preciso, porque `alternativas/NOME` não é uma pasta).

O script é a cópia do `gerar-capa.sh` do repositório central (ADR013) e não se edita aqui. O ponto antes de `volume-2` diz que a pasta da capa é a atual; sem ele, o script lê `volume-2` como pasta quando está dentro de `codigos-fontes/capa`. Ele embute as três fontes no SVG e exporta pelo Quick Look do macOS (`qlmanage` e `sips`); em outro sistema, troque essa etapa por outra ferramenta de rasterização. O EPUB não leva a capa dentro (a KDP não converte o arquivo com ela); o JPEG é enviado à parte, na etapa de capa do painel. O PDF, ao contrário, abre com a capa em página inteira: o caminho `capa/volume-2/capa.jpg` está escrito no `codigos-fontes/_quarto.yml` (bloco `pdf`, no `include-in-header`), e um volume novo muda esse caminho junto.

## Novo volume

Copie `volume-2/` para `volume-N/`, mude os textos e as cores (`FUNDO`, `TINTA`, `DESTAQUE`, `FILETE`, `REALCE`, `COMENTARIO` e `NUMERO`) em `dados.env` e escreva o programa do volume em `codigo.svg` (um fragmento SVG, só com os elementos, sem a marca `<svg>`, no sistema de coordenadas de 1600 x 2560 px e na área entre y 980 e 2230; a fonte, o tamanho e o `white-space:pre` vêm da classe `mono`, que todo texto de código leva, e as cores vão pelas classes `dest`, `com`, `num`, `realce`, `tr-dest` e `tr-filete` do modelo, nunca por `@@...@@`, que o fragmento não troca) e rode o script. Envolva todo o `codigo.svg` num `<g style="font-variant-ligatures:none;font-feature-settings:'liga' 0,'calt' 0">`: a JetBrains Mono funde sequências como `++` e `::` num glifo só, o que apaga ou deforma o código da capa (no volume 1, apagava os quatro sinais de mais; no volume 2, afastava o `::` do CIL). O `dados.env` não é executado: o script lê uma linha `CHAVE="valor"` por vez, com o valor entre aspas duplas, e para com a linha fora desse formato, com a chave que não conhece, com o valor que tenha aspas duplas, barra invertida ou `@@` e com a marca `@@NOME@@` do `modelo.svg` que ele não troca. `$` e crases valem como texto comum.

O layout do `modelo.svg` é fixo: o título tem duas linhas (`TITULO_1` e `TITULO_2`), a 270 px, a partir de x 150, e cada uma tem de caber na largura da capa (1600 px). Um título de volume mais longo que o do volume 2 estoura a borda sem aviso do script; para um título de três linhas, acrescente uma linha ao `modelo.svg` ou reduza o `font-size` do título, e confira a prévia.

## Paleta do volume 2

| Uso | Cor |
| --- | --- |
| Fundo (`FUNDO`) | #1A0F3D |
| Texto (`TINTA`) | #F4EFFF |
| Destaque, a cor do volume (`DESTAQUE`) | #B794F6 |
| Filetes (`FILETE`, menos o da faixa da saga, que usa `DESTAQUE`) e comentário do código (`COMENTARIO`) | #9C8FC4 |
| Números de linha (`NUMERO`) | #6F5FA3 |
| Realce da linha de código (`REALCE`, opacidade do destaque) | 0,16 |
| Roxo do miolo | #5B3BB0 |

## EPUB com a capa dentro

O EPUB que vai à KDP não leva a capa (decisão "Capa no EPUB", em `documentacoes/publicacao-kdp.md`). Para ler com a capa, `quarto render --to epub -M epub-cover-image:capa/volume-2/capa.jpg --output-dir _book/com-capa`, dentro de `codigos-fontes/`, gera o mesmo EPUB com o `volume-2/capa.jpg` dentro, em `_book/com-capa/`. Na release e no CI de cada PR, a entrada `capa-do-epub: capa/volume-2/capa.jpg` do modelo central faz isso e dá ao arquivo o sufixo `-com-capa`; troque o caminho dessa entrada, no `publicar.yml` e no `livro.yml`, se a capa mudar de lugar.
