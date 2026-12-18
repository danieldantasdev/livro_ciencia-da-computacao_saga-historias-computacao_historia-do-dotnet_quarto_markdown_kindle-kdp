# Plano de lançamento do volume 2

Rascunho da tarefa #28. Cada item diz quem faz e o que depende de decisão do Daniel. O que depende de recurso da KDP ou da Amazon (promoções, página do autor) está marcado "conferir": não li a página de ajuda desses recursos, e eles mudam.

## Antes de enviar o livro

| Passo | Quem | Depende de |
| --- | --- | --- |
| Leitura final do livro e do Kindle Previewer | Daniel | #85 |
| Preencher o painel: metadados, descrição, palavras-chave, categorias e preço | Daniel, com os textos de [publicacao-kdp.md](publicacao-kdp.md) | Palavras-chave e categorias já decididas no painel (17/12/2026) |
| Marcar a declaração de IA (texto, capa e figuras), a inscrição no KDP Select e o DRM | Daniel | Decididos em 16/12/2026 (DRM em 17/12/2026) |
| Conferir a prévia no painel e enviar para revisão | Daniel | Livro lido e prévia sem erro |

A KDP leva um tempo para revisar o livro antes de publicá-lo; conferir no painel o prazo informado e não marcar data de divulgação antes da publicação.

## No dia da publicação

1. Abrir a página do livro na loja e conferir título, subtítulo, capa, descrição, preço e categorias, comparando com [publicacao-kdp.md](publicacao-kdp.md).
2. Baixar a amostra pelo aplicativo Kindle e olhar a capa em tela pequena.
3. Anotar o link e o ASIN no `README.md` e no `CHANGELOG.md`.
4. Fechar a versão `v1.3.0` no último PR da milestone (skill `github-mesclar-pr`), o que dispara a tag e o release com o EPUB e o PDF.
5. Começar a divulgação.

## Divulgação

- **Mensagem única:** a frase da descrição ("conta por que a plataforma é como é") e a capa. Nada de afirmação que o livro não sustente; o texto de marketing segue a regra de só afirmar o que está nos capítulos.
- **Posts:** um de lançamento, com a capa e o link da página, e outros curtos tirados de cada parte do livro (origem em 2000, a abertura do código em 2014, a unificação no .NET 5). Cada post cita a mesma fonte que o capítulo.
- **Canais decididos (16/12/2026):** LinkedIn, Medium (um artigo contando a história do livro) e o GitHub do livro. Sem custo.
- **Anúncio pago (opcional; decidido em 16/12/2026 como teste opcional):** sugestão, a confirmar: só depois de duas semanas de venda, em uma plataforma de cada vez (Instagram ou Facebook), com um teto de gasto que o Daniel define antes. Com 70% sobre R$ 31,99, o máximo é R$ 22,39 por venda; o valor real é menor, porque a KDP calcula sobre o preço sem impostos e desconta o custo de entrega (cerca de US$ 0,06 por unidade, para um arquivo de 0,68 MB), e o painel mostra o número certo. O anúncio só compensa se cada venda trazida custar menos que esse valor. Esta suposição não tem fonte: o Instagram e o Facebook não mostram as vendas feitas na Amazon, então comparar o gasto com as vendas do mesmo período. A página de anúncios da KDP (`https://kdp.amazon.com/en_US/help/topic/G201499010`) trata dos anúncios da própria Amazon, não dos do Instagram e do Facebook; ler antes do teste. Se não compensar, parar.
- **Promoções e preço de lançamento:** sem promoção de preço no lançamento (proposta, a confirmar); decidir depois, olhando o painel. A página do KDP Select, que li (ver [publicacao-kdp.md](publicacao-kdp.md)), cita Kindle Countdown Deals e promoção de livro grátis como benefícios que se perdem ao cancelar; as regras desses recursos eu não li.

## Página do autor e avisos aos leitores

- **Página do autor:** biografia aprovada em 16/12/2026, em [publicacao-kdp.md](publicacao-kdp.md); falta conferir no painel o limite de caracteres e como ligar a página ao livro.
- **Quando o volume 1 for publicado:** trocar "previsto" por "disponível" na descrição, na biografia e no prefácio, e pôr o link do volume 2 na página do volume 1.
- **Atualizações:** o livro vai até o .NET 11; versões novas são tema de uma edição futura. Combinar com o Daniel se haverá nova edição e quando, para dizer na página.

## Depois do lançamento

- Olhar o painel da KDP e as avaliações nas primeiras semanas; transformar erro apontado por leitor em tarefa com o rótulo `origem: leitor`.
- Rodar a retrospectiva da milestone (skill `github-fazer-retrospectiva`).
- Trocar palavras-chave e categorias se a busca mostrar que não funcionam; a KDP permite a troca depois da publicação.
