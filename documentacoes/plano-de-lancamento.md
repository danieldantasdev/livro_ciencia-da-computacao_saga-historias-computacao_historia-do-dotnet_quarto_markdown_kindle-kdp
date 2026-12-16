# Plano de lançamento do volume 2

Rascunho da tarefa #28. Cada item diz quem faz e o que depende de decisão do Daniel. O que depende de recurso da KDP ou da Amazon (promoções, página do autor) está marcado "conferir": não li a página de ajuda desses recursos, e eles mudam.

## Antes de enviar o livro

| Passo | Quem | Depende de |
| --- | --- | --- |
| Leitura final do livro e do Kindle Previewer | Daniel | #85 |
| Preencher o painel: metadados, descrição, palavras-chave, categorias e preço | Daniel, com os textos de [publicacao-kdp.md](publicacao-kdp.md) | Preço e categorias, que são do Daniel |
| Marcar a declaração de IA (texto e capa) e a inscrição no KDP Select | Daniel | Decididos em 16/12/2026 |
| Conferir a prévia no painel e enviar para revisão | Daniel | Livro lido e prévia sem erro |

A KDP leva um tempo para revisar o livro antes de publicá-lo; conferir no painel o prazo informado e não marcar data de divulgação antes da publicação.

## No dia da publicação

1. Abrir a página do livro na loja e conferir título, subtítulo, capa, descrição, preço e categorias, comparando com [publicacao-kdp.md](publicacao-kdp.md).
2. Baixar a amostra pelo aplicativo Kindle e olhar a capa em tela pequena.
3. Anotar o link e o ASIN no `README.md` e no `CHANGELOG.md`.
4. Fechar a versão `v1.0.0` no último PR da milestone (skill `github-mesclar-pr`), o que dispara a tag e o release com o EPUB e o PDF.
5. Começar a divulgação.

## Divulgação

- **Mensagem única:** a frase da descrição ("conta por que a plataforma é como é") e a capa. Nada de afirmação que o livro não sustente; o texto de marketing segue a regra de só afirmar o que está nos capítulos.
- **Onde:** o perfil do Daniel no GitHub e no LinkedIn, as comunidades de .NET em português que ele já frequenta e o repositório do livro. Decisão dele: quais canais usar.
- **Posts:** um de lançamento, com a capa e o link da página, e outros curtos tirados de cada parte do livro (origem em 2000, a abertura do código em 2014, a unificação no .NET 5). Cada post cita a mesma fonte que o capítulo.
- **Promoções e preço de lançamento:** conferir na ajuda da KDP o que o KDP Select permite (período de exclusividade de 90 dias já decidido). Decisão do Daniel: usar ou não.

## Página do autor e avisos aos leitores

- **Página do autor:** criar e ligar ao livro; conferir na ajuda da Amazon como se faz. O texto da biografia é do Daniel; pode ter três ou quatro linhas, com o livro e o volume 1 (o do C#).
- **Aviso aos leitores do volume 1:** se o volume 1 já estiver publicado, o texto da descrição e o fim do prefácio remetem a ele; acrescentar o link do volume 2 na página do volume 1, quando houver.
- **Atualizações:** o livro vai até o .NET 11; versões novas são tema de uma edição futura. Combinar com o Daniel se haverá nova edição e quando, para dizer na página.

## Depois do lançamento

- Olhar o painel da KDP e as avaliações nas primeiras semanas; transformar erro apontado por leitor em tarefa com o rótulo `origem: leitor`.
- Rodar a retrospectiva da milestone (skill `github-fazer-retrospectiva`).
- Trocar palavras-chave e categorias se a busca mostrar que não funcionam; a KDP permite a troca depois da publicação.
