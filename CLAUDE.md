# livro_ciencia-da-computacao_saga-historias-computacao_historia-do-dotnet_quarto_markdown_kindle-kdp

Biblioteca de Computação › Ciência da Computação › Saga Histórias da Computação, vol. 2: A História do .NET: da Origem ao Presente (Quarto, Kindle KDP, pt-BR)

GitHub Project: 21 (Project próprio deste repositório; os comandos do plugin o encontram sozinhos pelo vínculo com o repositório)

As convenções de tarefa, branch, commit e PR vêm do plugin `base@danieldantasdev` (skills `github-criar-tarefa`, `git-criar-branch`, `git-criar-commit` e `github-criar-pr`). Este arquivo guarda só o que é específico deste repositório.

As regras de código ou de texto ficam no [PADROES.md](PADROES.md) e os termos do projeto no [glossário](documentacoes/glossario.md). Ler os dois antes de mudar algo.

## Comandos

Todos os comandos rodam dentro de `codigos-fontes/`. Exigem o Quarto e, para o PDF, uma instalação de LaTeX (por exemplo `quarto install tinytex`).

```sh
cd codigos-fontes
quarto render --to epub    # gera o EPUB em _book/
quarto render --to pdf     # gera o PDF em _book/
quarto render              # gera todos os formatos
quarto preview             # pré-visualiza com recarga automática
```

A capa de cada volume sai de `codigos-fontes/capa/` (modelo em SVG, fontes e dados do volume); para refazê-la, `sh gerar-capa.sh volume-2` dentro dessa pasta (exige macOS). O EPUB sai sem a capa dentro (a KDP não converte o arquivo com ela): o `capa/volume-2/capa.jpg` é enviado à parte, na etapa de capa do painel. Não pôr `epub-cover-image` de volta em `_quarto.yml` (decisão "Capa no EPUB" em `documentacoes/publicacao-kdp.md`).

Depois de gerar o EPUB, o `post-render` do `_quarto.yml` roda `codigos-fontes/templates/ajustar-epub.sh`, que acrescenta ao arquivo o marco do começo da leitura (capítulo 1) e o endereço completo do índice e tira o atributo `alt` dos `div` das figuras (o EPUB 3 só o aceita na imagem); o script exige `zip` e `unzip` e só mexe em EPUB.

Os exemplos de código do livro ficam em `codigos-fontes/codigo/` e os testes deles em `testes/integracoes/ExemplosDoLivro.Testes/` (xUnit). Para rodar, da raiz do repositório: `dotnet test testes/integracoes/ExemplosDoLivro.Testes`. Exige o SDK do .NET 10 (o do .NET 8 também, para o exemplo multialvo do capítulo 12) e acesso ao NuGet. O exemplo do capítulo 18 (lê o índice oficial na internet) fica de fora e está em `testes/exemplos-sem-teste.txt`, com o motivo; do capítulo 14 só o programa é testado, não a publicação com Native AOT.

Os três tipos de teste (unitários em `testes/unitarios/`, de integração em `testes/integracoes/` e de arquitetura) rodam em cada PR pelo job `testes` do `.github/workflows/livro.yml`, que chama o `modelo-testes-livro.yml` do repositório central. As regras de arquitetura vêm de lá; para rodar tudo na máquina local, de um clone do repositório central: `sh <clone-do-central>/codigos-fontes/testes-de-livro/executar-todos.sh .`.

O `.github/workflows/verificar-links.yml` confere os links do `referencias.bib` toda segunda-feira e à mão (`gh workflow run verificar-links`), pelo `modelo-verificar-links.yml` do repositório central. Cada link quebrado (404, 410 ou falha de DNS) vira uma tarefa `docs: corrige o link quebrado de <chave>`; os inconclusivos (403, 429, 5xx) ficam só no resumo da execução. Nunca roda em PR e não bloqueia nada.

Os textos são conferidos por oito scripts em `codigos-fontes/scripts/` (`conferir-termos.sh`, `-aspas`, `-versoes`, `-glossario`, `-fontes`, `-citacoes`, `-siglas` e `-apendices`), que rodam da raiz do repositório sem argumento (`sh codigos-fontes/scripts/conferir-siglas.sh`). Capítulo que ainda não cumpre uma regra fica em `codigos-fontes/scripts/capitulos-com-aviso.txt` e só avisa; a sigla que o livro não expande está em `siglas-dispensadas.txt`. Cada script tem o seu teste em `testes/unitarios/<script>/testar.sh`, que o job `testes` roda; o job `termos` do `livro.yml` roda os oito scripts nos capítulos, nos apêndices e no `.bib` em cada PR, ao lado do modelo central, que não conhece os textos do livro. Capítulo fora da lista que descumpre uma regra reprova o PR. `sh codigos-fontes/scripts/renderizar-diagramas.sh` gera os diagramas Mermaid em imagem (exige o Quarto e o python3).

Os dados que vão ao painel da KDP (metadados, descrição, palavras-chave, preço e decisões) ficam em [documentacoes/publicacao-kdp.md](documentacoes/publicacao-kdp.md).

Antes de qualquer envio ao KDP, abrir o EPUB gerado em `codigos-fontes/_book/` no Kindle Previewer e corrigir os avisos. O workflow `.github/workflows/livro.yml` constrói o livro em cada PR. O `.github/workflows/publicar.yml` roda depois do merge na `main`: quando o CHANGELOG tem uma versão fechada sem tag, cria a tag e o release e anexa o EPUB e o PDF.

O sumário aprovado está em [documentacoes/sumario.md](documentacoes/sumario.md) e as fontes a conferir em [documentacoes/fontes-a-pesquisar.md](documentacoes/fontes-a-pesquisar.md). Nada vai para o `referencias.bib` sem ter sido conferido.
