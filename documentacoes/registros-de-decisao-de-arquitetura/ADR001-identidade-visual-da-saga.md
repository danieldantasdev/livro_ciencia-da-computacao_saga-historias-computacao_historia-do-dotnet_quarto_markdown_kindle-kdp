# ADR001: identidade visual da saga Histórias da Computação

- **Situação:** Substituído por ADR003 (a capa; o que o ADR fixou para o miolo continua valendo)
- **Data:** 2026-12-16
- **Tarefa:** #80

## Contexto

O livro vai à Amazon KDP sem capa. A saga Histórias da Computação tem mais de um volume (o volume 1 trata do C#, este é o volume 2), e uma decisão tomada agora vale para os dois e para os próximos: depois que o volume 1 usar a mesma identidade, mudá-la obriga a refazer as capas já publicadas. A capa é original: não reproduz marca, ilustração de animal nem identidade de editora, e não usa o logotipo do .NET, que é marca da Microsoft.

## Opções consideradas

As opções vêm da entrevista de 16/12/2026 registrada na #80.

1. **Só tipografia sobre fundo roxo:** a mais legível em miniatura, mas sem marca própria.
2. **Tipografia mais forma geométrica abstrata:** mantém a leitura em miniatura e dá uma marca à saga; a forma muda por volume, sem depender de ilustração nem de licença de imagem.
3. **Ilustração figurativa:** cobra licença e é difícil de manter igual entre volumes.

Para a forma do volume 2 foram construídas três variantes, uma por ideia: camadas (a plataforma em camadas), tempo (a linha do tempo de 2002 a 2026) e abertura (a virada de 2014). Foi escolhida a linha do tempo.

## Decisão

- A identidade cobre a saga e o volume. A coleção e a categoria ("Biblioteca de Computação · Ciência da Computação") entram como linha de texto pequena, sem marca própria.
- Fundo roxo escuro (índigo), texto claro e uma cor de destaque por volume (a **cor do volume**); o volume 2 usa #B794F6 e #7C5CD6, sobre o fundo em degradê de #2B1660 a #0F0826 e o texto em #F4EFFF. Os valores são os do protótipo aprovado e podem ser ajustados até a publicação.
- Título com serifa (Source Serif 4, negrito) e apoio sem serifa (Inter), as duas com licença OFL 1.1.
- Estrutura fixa da capa, de cima para baixo: linha da coleção e da categoria, forma geométrica do volume, **faixa da saga** (saga e número do volume), título, linha de apoio e autor. O que muda por volume é a forma, a cor do volume e os textos.
- Forma do volume 2: nove pontos ligados por uma linha que sobe da esquerda para a direita, com o último em destaque.
- A capa é um SVG (`codigos-fontes/capa/modelo.svg` mais os dados do volume) exportado em JPEG de 1600 x 2560 px, o tamanho ideal da KDP para a capa de e-book, segundo a página "What criteria does my eBook's cover image need to meet?", lida em 16/12/2026. O autor é Daniel Dantas.
- No miolo, só o roxo da saga (#5B3BB0): títulos e links no EPUB e no PDF e linhas das tabelas só no EPUB; texto corrido e código não mudam. A fonte do título (Source Serif 4) vale só para a capa: o EPUB usa a serifa do leitor e o PDF a fonte padrão, porque embutir a fonte pesaria cerca de 1 MB e o leitor pode trocá-la de qualquer modo.

## Consequências

- O volume 1 reaproveita o modelo: basta uma pasta `volume-1` com os dados, a forma e a cor de destaque, e `sh gerar-capa.sh volume-1`.
- A exportação usa o Quick Look do macOS; em outro sistema é preciso outra ferramenta de rasterização.
- Mudar a estrutura, a paleta ou a tipografia depois da publicação do volume 1 obriga a refazer as capas publicadas.
- O impresso (contracapa, lombada, ISBN e código de barras) fica para tarefa própria; a estrutura da frente não muda.
- As fontes ficam no repositório com os arquivos de licença da OFL.
