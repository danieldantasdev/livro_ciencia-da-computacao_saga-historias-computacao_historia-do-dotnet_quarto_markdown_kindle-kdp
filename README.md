# A História do .NET: da Origem ao Presente

Livro da saga Histórias das Plataformas e Frameworks (volume [a verificar]): a história completa e detalhada da plataforma .NET, da origem às versões atuais, com as decisões de design, o ecossistema, as pessoas e o contexto de mercado.

## Lugar na série

| Nível | Nome |
| --- | --- |
| Categoria | Ciência da Computação |
| Saga | Histórias das Plataformas e Frameworks |
| Volume | [a verificar] |

Livro em português do Brasil, escrito em Quarto (Markdown) e publicado como e-book Kindle (Amazon KDP). A série tem identidade própria e não reproduz a marca nem a identidade visual de nenhuma editora.


## Status

| Parte | Capítulos | Versão | Situação |
| --- | --- | --- | --- |
| I. Antes do .NET | 1 a 3 | v0.2.0 | escrita |
| II. .NET Framework | 4 a 7 | v0.3.0 | escrita |
| III. Alternativas e a virada aberta | 8 a 10 | v0.4.0 | escrita |
| IV. .NET moderno | 11 a 15 | v0.5.0 | escrita |
| V. Pessoas, impacto e futuro | 16 a 18 e apêndices | v0.6.0 | escrita |

As versões depois do texto escrito, até a publicação:

| Versão | Tema | Situação |
| --- | --- | --- |
| v0.7.0 | Apêndices | lançada |
| v0.8.0 | Revisão geral | lançada |
| v0.9.0 | Testes | lançada |
| v1.0.0 | Diagramas | lançada |
| v1.1.0 | Verificação de links | lançada |
| v1.2.0 | Alinhamento com o C# | lançada |
| v1.3.0 | Rascunho na KDP | lançada |
| v1.4.0 | Publicação em produção | em andamento |

A v1.3.0 só deixou o livro como rascunho no painel da Amazon KDP, sem publicar; a única publicação de fato é a v1.4.0. A situação "lançada" é a das versões com tag e seção no [CHANGELOG](CHANGELOG.md); "em andamento" é a versão que está em "Agora" no [ROADMAP](ROADMAP.md), onde está o plano completo.

Nenhum ponto `[VERIFICAR]` resta no texto: cada fato foi conferido em fonte lida, e o que não pôde ser confirmado aparece como lacuna declarada ao leitor. O plano completo está no [ROADMAP](ROADMAP.md).

## Fluxo de trabalho

1. Toda mudança começa por uma tarefa (issue) no GitHub Project deste repositório.
2. A branch segue `{tipo}/{resumo}/{número-da-issue}`.
3. Commits no formato `{tipo}({escopo}): mensagem no presente`.
4. O PR leva `Closes #N`.

Detalhes em [CONTRIBUTING.md](CONTRIBUTING.md).

## Documentação do projeto

| Arquivo | Para quê |
| --- | --- |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Como contribuir: tarefa, branch, commit, PR e merge |
| [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) | Código de conduta |
| [SECURITY.md](SECURITY.md) | Como relatar falhas de segurança |
| [SUPPORT.md](SUPPORT.md) | Onde pedir ajuda |
| [GOVERNANCE.md](GOVERNANCE.md) | Como as decisões são tomadas |
| [MAINTAINERS.md](MAINTAINERS.md) | Quem mantém o projeto |
| [ROADMAP.md](ROADMAP.md) | Direção do projeto |
| [CHANGELOG.md](CHANGELOG.md) | Histórico de mudanças por versão |
| [documentacoes/registros-de-decisao-de-arquitetura](documentacoes/registros-de-decisao-de-arquitetura/README.md) | Registros de decisão de arquitetura |
| [documentacoes/sumario.md](documentacoes/sumario.md) | Sumário, objetivos por capítulo, páginas e cronograma |
| [documentacoes/plano-das-figuras.md](documentacoes/plano-das-figuras.md) | As figuras de cada capítulo, com tipo, o que mostram e fontes |
| [documentacoes/fontes-a-pesquisar.md](documentacoes/fontes-a-pesquisar.md) | Onde procurar as fontes do livro |
| [documentacoes/publicacao-kdp.md](documentacoes/publicacao-kdp.md) | Os dados que vão ao painel da Amazon KDP e as decisões de publicação |
| [documentacoes/plano-de-lancamento.md](documentacoes/plano-de-lancamento.md) | O plano de lançamento do livro |
| [documentacoes/glossario.md](documentacoes/glossario.md) | Os termos do projeto, uma palavra por ideia |
| [documentacoes/diagramas](documentacoes/diagramas/README.md) | Os diagramas de arquitetura do projeto, em Mermaid |
| [PADROES.md](PADROES.md) | A régua de qualidade e as regras de código ou de texto |
| [LICENSE](LICENSE) | Licença |
