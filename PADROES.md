# Padrões

As regras que este repositório segue. O agente lê este arquivo antes de mudar algo, e o `revisor-de-codigo` confere o diff contra ele. Uma regra nova entra aqui quando a mesma correção aparece duas vezes (skill `github-fazer-retrospectiva`). Os termos seguem o [glossário](documentacoes/glossario.md).

## Régua de qualidade

| O que | Exigência |
| --- | --- |
| Código ou conteúdo que vai para a `main` | Produção: testado, revisado e coerente com o glossário |
| Protótipo ou experimento | Fica fora da `main`, numa branch própria; a decisão que ele tomou vira tarefa ou ADR, e o resto é apagado |

## Regras

Cada regra vale para os capítulos, os apêndices e o prefácio, e o `revisor-de-texto` confere o diff contra elas.

| Regra | Como conferir |
| --- | --- |
| Toda afirmação sobre o que aconteceu (data, número, nome, causa) tem fonte lida e citada com `[@chave]`, e a chave existe em `referencias.bib` | `grep -rn "\bVERIFICAR\b"` volta vazio e toda chave citada existe no `.bib` |
| Fonte que não foi lida não entra no `referencias.bib` | Revisão do diff do `.bib` |
| Quando nenhuma fonte documenta um fato, o texto diz isso ao leitor em uma frase e marca a interpretação como interpretação; o corpo do livro não traz marca de processo ("VERIFICAR", "marca a verificação", "o agente", "o prompt") | `grep -rniE "\bVERIFICAR\b\|marca a verifica\|subagente\|prompt"` nos capítulos, apêndices e prefácio volta vazio; "pesquisa de mercado" é permitida |
| Os exercícios cobram o conteúdo do capítulo; nenhum pergunta como o autor pesquisou ou conferiu | Pergunta de revisão: algum exercício trata do método de pesquisa? |
| Todo exercício tem gabarito; resposta que é um fato cita a fonte, e resposta aberta ("Resposta livre") não precisa | Pergunta de revisão: cada resposta de fato tem `[@chave]`? |
| Os termos seguem o [glossário](documentacoes/glossario.md): em texto corrido, a sigla LTS ou STS vem com o termo por extenso na primeira vez em que aparece no capítulo ou no apêndice ("suporte de longo prazo (LTS)", "suporte de prazo padrão (STS)"), e nunca "versão de curta duração" | Primeira ocorrência de cada sigla fora de tabela e de título, por arquivo |
| "Ecma" para a organização em todo texto do livro; "ECMA" só nos números dos padrões (o ECMA-334, o ECMA-335, no masculino) e no título de documento citado | `grep -rnE "\bECMA\b(?!-)"` com `-P`, nos capítulos, nos apêndices e no prefácio, só acha título de documento |
| "`dotnet` CLI" é a interface de linha de comando do SDK; "CLI" sozinha só para a *Common Language Infrastructure*, e "C++/CLI" e nomes entre aspas de época são exceções | `grep -rnE "\bCLI\b"` e conferir cada uso fora dessas exceções |
| Todo verbete do apêndice C existe em `documentacoes/glossario.md` com a mesma definição (única diferença permitida: "PR" no projeto e "solicitação de mudança" no livro); termo novo entra primeiro no glossário do projeto | Comparar os verbetes do apêndice C com os do glossário do projeto |
| Toda figura do miolo é um diagrama no estilo do [ADR002](documentacoes/registros-de-decisao-de-arquitetura/ADR002-estilo-dos-diagramas-da-saga.md): SVG (fonte) e PNG na largura do SVG (1x, com `width` e `height` pares) em `codigos-fontes/figuras/`, legível em escala de cinza, centralizado com a legenda no EPUB por `codigos-fontes/templates/epub.css` | `ls codigos-fontes/figuras`, ver cada figura em cinza e `grep -n "quarto-float-fig" codigos-fontes/templates/epub.css` |
| Toda figura tem legenda com a fonte, `fig-alt` em português e referência `@fig-...` no texto, e só redesenha o que o capítulo já afirma | `grep -rn "fig-alt" codigos-fontes/capitulos` lista uma por figura; conferir fonte, `@fig-` e fatos contra o capítulo |
| Gráfico de dados é só de barras (horizontais ou agrupadas): eixo começando em zero, valor escrito em cada barra e, havendo duas séries, uma em barra preenchida e outra em barra só com contorno; sem pizza nem dispersão | Abrir cada gráfico de `codigos-fontes/figuras/` em escala de cinza e conferir os valores contra o capítulo e a fonte |
| Figura e tabela não repetem o mesmo conteúdo: se a figura redesenha a tabela vizinha, fica só a figura, com as fontes na legenda; a tabela só fica se trouxer dado que a figura não traz (por exemplo, datas exatas ou a ideia central de cada item); ao tirar uma tabela, as `[@chave]` de cada linha vão para a legenda, ligadas ao item, e os fatos sem figura vão para uma frase | Antes de inserir uma figura, ler a tabela do mesmo trecho e conferir que cada coluna traz algo a mais; `grep -rn "tabela acima\|tabela anterior\|linha da tabela" codigos-fontes/capitulos` não pode achar remissão a tabela removida, nem no `fig-alt`; procurar também "quadro", "tabela", "coluna" e "linha" nos objetivos, nos títulos de seção, nas convenções do capítulo 1 e nos resumos |
| Tabela tem até quatro colunas | Contar as colunas da linha separadora (`\| --- \|`) |
| Menção ao volume 1 da saga (sobre o C#): enquanto ele não for publicado, "volume 1, previsto e ainda não publicado" na primeira vez de cada capítulo e "ainda por publicar" nas seguintes; nunca no presente nem no futuro com promessa de conteúdo | `grep -rn "volume 1"` nos capítulos, apêndices e prefácio |
| Código de exemplo foi executado, com a versão do SDK indicada; capítulo sem código (como o 3) não finge que tem | Conferir cada bloco contra `codigos-fontes/codigo/` |
| Texto de apresentação do livro (descrição da KDP, prefácio, divulgação) só afirma o que está nos capítulos | Pergunta de revisão: cada afirmação do texto aparece no sumário ou nos capítulos? |
| Português do Brasil, norma culta, sem anglicismo desnecessário; termo em inglês vai em itálico com a tradução na primeira vez, salvo nome próprio e termo do glossário (Hot Reload, Native AOT) | Leitura do capítulo |

Ficam de fora, por ora, o padrão da data de leitura por capítulo (8 capítulos trazem uma, 10 não trazem) e a citação dentro de célula de tabela: o livro ainda varia nos dois, e padronizar vira tarefa própria.

## Portas sem volta

Mudanças que não se desfazem com um revert pedem revisão atenta e são marcadas no PR, com o rótulo `revisão: porta sem volta` e a seção "Porta sem volta". Os tipos estão na tabela da skill `github-planejar-qa`; aqui ficam só os exemplos deste repositório:

- enviar o livro à KDP (tipo "Fora do repositório"): depois do envio, título, subtítulo e autor principal não mudam (regra da KDP em [publicacao-kdp.md](documentacoes/publicacao-kdp.md)), e uma correção do texto exige nova edição;
- fechar uma versão no `CHANGELOG.md` e mesclar o PR (tipo "Histórico"): o merge dispara o workflow `publicar`, que cria a tag e o release, e a tag enviada não muda;
- trocar a capa de um volume já enviado à KDP (tipo "Fora do repositório"): o arquivo no repositório volta com um revert, mas a capa publicada não;
- renomear ou apagar a chave de uma referência já citada em um volume publicado: o texto enviado não muda, e o repositório passa a divergir dele.
