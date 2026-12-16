# Publicação na Amazon KDP

Rascunho dos dados que vão ao painel da KDP (tarefa #28). As regras abaixo foram lidas nas páginas de ajuda da KDP em 16/12/2026; antes de enviar, conferir de novo no painel, porque a KDP muda as regras.

## Regras vigentes lidas

- **Título e subtítulo:** juntos, menos de 200 caracteres; só o título que está na capa; a KDP também recomenda títulos curtos, de até cerca de 60 caracteres ([metadados](https://kdp.amazon.com/en_US/help/topic/G201097560), [palavras-chave](https://kdp.amazon.com/en_US/help/topic/G201298500)). Título, subtítulo e autor principal não mudam depois da publicação.
- **Palavras-chave:** até sete, de duas a três palavras cada, segundo a recomendação da KDP ([palavras-chave](https://kdp.amazon.com/en_US/help/topic/G201298500)); não repetir o título, o autor nem o nome de categoria. Podem ser trocadas depois.
- **Categorias:** até três, conforme o conteúdo e o público; podem ser trocadas depois ([categorias](https://kdp.amazon.com/en_US/help/topic/G200652170), [metadados](https://kdp.amazon.com/en_US/help/topic/G201097560)).
- **Capa:** JPEG ou TIFF, 1600 x 2560 px, RGB, menos de 50 MB ([critérios da capa](https://kdp.amazon.com/en_US/help/topic/G200645690)).
- **Royalties:** 35% ou 70% do preço sem impostos; no 70%, desconta-se o custo de entrega (em média US$ 0,06 por unidade, mas varia com o tamanho do arquivo; o EPUB atual tem cerca de 0,65 MB). Nas vendas a clientes do Brasil, do Japão, do México e da Índia, o 70% exige que o livro esteja no KDP Select ([royalties](https://kdp.amazon.com/en_US/help/topic/G200644210), [preços](https://kdp.amazon.com/en_US/help/topic/G200634560)).
- **Preço na Amazon.com.br (reais; [preços](https://kdp.amazon.com/en_US/help/topic/G200634560)):** com 35%, de R$ 1,99 a R$ 400,00 para arquivos de menos de 3 MB e de R$ 3,99 para arquivos de 3 a 10 MB; com 70%, de R$ 5,99 a R$ 31,99.
- **Conteúdo gerado por IA:** a KDP exige informar texto, imagens (incluindo a capa) e traduções "gerados por IA", isto é, criados por uma ferramenta de IA, mesmo com edição substancial depois. Texto que a pessoa criou e só melhorou com IA é "assistido por IA" e não precisa ser informado ([diretrizes de conteúdo](https://kdp.amazon.com/en_US/help/topic/G200672390)).

## Metadados

| Campo | Valor |
| --- | --- |
| Título | A História do .NET |
| Subtítulo | da Origem ao Presente |
| Série e volume | Histórias da Computação, volume 2 |
| Autor | Daniel Dantas |
| Idioma | Português (Brasil) |
| Edição | 1ª edição |
| Capa | `codigos-fontes/capa/volume-2/capa.jpg` |
| Arquivo | EPUB gerado por `quarto render --to epub` |

Título e subtítulo são os da capa ("A História do .NET" e "da Origem ao Presente"), porque a KDP exige que a capa e os metadados coincidam; juntos têm 40 caracteres. O título do `_quarto.yml` ("A História do .NET: da Origem ao Presente") e o subtítulo longo dele ("Origens, versões, decisões de design, ecossistema e pessoas") ficam só no livro; o subtítulo longo pode entrar na descrição.

## Descrição da página

> Quem programa em .NET usa, todo dia, decisões de design que remontam a 2000. Este livro conta por que a plataforma é como é.
>
> **A História do .NET** conta o mundo anterior à plataforma (COM, Visual Basic e a disputa com a Sun) e o lançamento de 2002. Segue a arquitetura e as versões do .NET Framework, o Mono, o Xamarin e o Unity, a abertura do código em 2014, o .NET Core, o .NET Standard e a unificação no .NET 5, e o ciclo anual de versões até o .NET 11. Termina nas pessoas, na comunidade e na comparação com a JVM, o Node, o Go e o Rust.
>
> **O que o livro faz de diferente**
>
> - Datas, números e afirmações sobre o que aconteceu vêm de fontes citadas. Onde nenhuma fonte documenta, o livro diz que há uma lacuna, e a interpretação vem avisada.
> - Cada capítulo traz objetivos, resumo e exercícios com gabarito, e o código de exemplo foi executado.
> - São 18 capítulos e 4 apêndices: linha do tempo, recursos por versão, glossário e fontes.
>
> É o volume 2 da saga *Histórias da Computação*; o volume 1 conta a história do C#. O livro conta a história da plataforma; não ensina a programar.

## Palavras-chave (candidatas)

De duas a três palavras cada, sem repetir o título, o subtítulo nem o autor ([palavras-chave](https://kdp.amazon.com/en_US/help/topic/G201298500)):

1. ambiente de execução
2. coletor de lixo
3. compilação JIT
4. código aberto Microsoft
5. Mono Xamarin Unity
6. suporte de longo prazo
7. linguagens de programação

Conferir no painel como a KDP conta as palavras.

## Categorias (candidatas)

Até três, escolhidas no painel da Kindle Store do Brasil ([categorias](https://kdp.amazon.com/en_US/help/topic/G200652170)). Caminhos prováveis, a confirmar lá: computação e informática, programação e desenvolvimento de software, história da tecnologia. Os nomes exatos só aparecem no painel.

## Direitos, citações e imagens (conferido em 16/12/2026)

| Item | Resultado |
| --- | --- |
| Texto | Do autor; a `LICENSE` do repositório reserva todos os direitos a Daniel Dantas |
| Figuras e imagens no miolo | Nenhuma: não há arquivo de imagem em `codigos-fontes/figuras/` nem referência a imagem nos capítulos, nos apêndices e no prefácio |
| Capa | Criada a partir de um modelo próprio em SVG, sem fotografia, ilustração nem logotipo de terceiros; não usa o logotipo do .NET |
| Fontes da capa | Source Serif 4 e Inter, licença SIL OFL 1.1, que permite o uso comercial; os arquivos de licença estão em `codigos-fontes/capa/fontes/` |
| Citações literais | 317 trechos entre aspas, nenhum com mais de 19 palavras; os mais longos trazem a referência (por exemplo `[@msl-novidades-framework]`) |
| Código de exemplo | Escrito para o livro e guardado em `codigos-fontes/codigo/`; não copia trechos de terceiros |
| Nomes de produtos e empresas | Citados pelo nome, sem uso de marca, logotipo ou aparência de produto oficial |
| Declaração de IA | Texto e capa declarados como gerados por IA (decisão de 16/12/2026) |

Ficou sem conferir: o código de exemplo contra licenças de terceiros trecho a trecho, e a leitura das 317 citações uma a uma contra as fontes; a leitura final do livro (#85) cobre as duas.

## Decisões do Daniel

| Decisão | Situação |
| --- | --- |
| Participação no KDP Select | **Decidido (16/12/2026): sim.** É a condição para o 70% nas vendas no Brasil; custa 90 dias de exclusividade do e-book na Amazon |
| Royalties | **Decidido (16/12/2026): 70%**, com o livro no KDP Select |
| Preço | Dentro da faixa de R$ 5,99 a R$ 31,99; valor a definir |
| Declaração de IA | **Decidido (16/12/2026): declarar** texto e capa como gerados por IA, porque as duas foram criadas com uma ferramenta de IA |
| ISBN | Sem ISBN no e-book; a KDP atribui o ASIN. O ISBN só entra se houver impresso |
| Pré-venda e data de lançamento | Sem pré-venda; data a definir |
| Texto da página do autor | A escrever pelo Daniel |
| Plano de lançamento | Rascunhado em [plano-de-lancamento.md](plano-de-lancamento.md); divulgação e promoções a decidir |
