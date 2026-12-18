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
| A citação cobre só o que a fonte diz: a fala de um entrevistador não vai para o entrevistado, a fala vai para quem falou, e o que a fonte permite concluir mas não afirma é escrito como interpretação; datas de um documento diferentes das de outro aparecem como a data de cada fonte, sem unir as duas | Para cada `[@chave]`, ler o trecho da fonte que sustenta a frase |
| Frase com duas ou mais chaves `[@chave]` separa o que cada uma sustenta: cada chave fica junto da parte que ela cobre, e a frase não junta o que uma fonte diz com o que a outra diz | Para cada frase com mais de uma chave, ler cada fonte contra a sua parte |
| Fonte lida só em parte (trecho da busca, página incompleta, artigo longo com trecho não lido) só sustenta o que está na parte lida; o resto sai do capítulo ou vira a frase de que nenhuma fonte documenta o fato (o volume 2 não admite marca "a verificar" no corpo) | Para cada fato do capítulo, achar o trecho lido que o sustenta |
| Fonte lida por subagente volta com o trecho que apoia cada fato, o autor e a data tirados da página; fato sem trecho de apoio não entra no capítulo | Pedir o trecho na leitura e conferir o campo `note` do `.bib` |
| O campo `note` do `.bib` descreve a fonte (tipo, idioma, o que a página não traz), não como ela foi lida | Ler os `note` e procurar relato de processo |
| Fonte sem autor na página, identificada só pelo endereço (blog), leva a ressalva na primeira menção do autor, antes de qualquer outra frase que use o nome, e no `note` do `.bib` | Procurar no texto o nome do autor sem a ressalva |
| Citação literal só na língua original, com `[@chave]`, no máximo uma por capítulo e com até 15 palavras; tradução, paráfrase e resposta de exercício vão sem aspas, e o termo estrangeiro vai em itálico. Aspas continuam permitidas em frase discutida no enunciado de exemplo ou exercício, em título de obra ou de página, em marca e em termo mencionado | Procurar aspas retas fora de blocos de código e classificar cada uma; só citação literal conta para o limite |
| Quando nenhuma fonte documenta um fato, o texto diz isso ao leitor em uma frase e marca a interpretação como interpretação; o corpo do livro não traz marca de processo ("VERIFICAR", "marca a verificação", "o agente", "o prompt", "fonte lida"; a expressão certa é "fontes do capítulo" ou "consultada em", e o livro "consultou" a fonte, não a "leu") | `grep -rniE "\bVERIFICAR\b\|marca a verifica\|subagente\|prompt\|\b(fonte\|página\|texto\|registro\|documentação)s? (oficial )?lid[oa]s?\b\|(foi\|foram) lid[oa]s?\b\|\bleu\b"` nos capítulos, apêndices e prefácio volta vazio; "pesquisa de mercado" é permitida |
| Os exercícios cobram o conteúdo do capítulo; nenhum pergunta como o autor pesquisou ou conferiu | Pergunta de revisão: algum exercício trata do método de pesquisa? |
| Todo exercício tem gabarito; resposta que é um fato cita a fonte, e resposta aberta ("Resposta livre") não precisa | Pergunta de revisão: cada resposta de fato tem `[@chave]`? |
| Cada objetivo corresponde a uma seção ou a um exemplo que o capítulo entrega, e os objetivos prometem só isso | Ler cada objetivo e achar a seção ou o exemplo que o cumpre |
| Número no enunciado (quantos termos, quantas linhas) e linhas de saída conferem com o gabarito, a tabela e o código | Reler cada exercício contra o gabarito e a saída do código |
| Exercício não pergunta o código de erro do compilador nem o `LangVersion` que o livro usa nos testes, e o gabarito não traz resultado de teste do autor (versão do SDK, número de linhas medido, "no teste com...", "foi conferido por teste automatizado"); exercício que manda rodar um exemplo tem como resposta só a saída que o capítulo mostra; pedir ao leitor que mude o `LangVersion` é permitido, perguntar qual versão o livro usa, não | `grep -nE "CS[0-9]{4}\|LangVersion\|[Tt]estado com\|no teste\|teste automatizado"` nas seções de exercícios e de gabarito de cada capítulo |
| Palavra de tempo relativo ("hoje", "atualmente", "atual", "recente", "até pouco tempo") traz a data da leitura ("em dezembro de 2026"), no corpo, nos títulos, nos objetivos, no resumo e na linha do tempo; data tirada de comentário de código ou de página vai marcada como tal no texto; "agora" em instrução de exercício e "mais recente" como superlativo de um conjunto ("a versão mais recente instalada") ficam de fora | `grep -rniE "hoje\|atualmente\|atua(l|is)\b\|recente\|até pouco tempo" codigos-fontes/capitulos` e conferir a data ao lado de cada ocorrência |
| Parágrafo tem uma ideia principal e até três chaves `[@chave]`; com mais de uma ideia ou mais de três chaves, divide-se; resposta de exercício com uma chave por item e item de lista ficam de fora, desde que cada chave esteja junto da parte que cobre | Ler os parágrafos com mais de cinco linhas ou mais de três chaves |
| Remissão a outro capítulo ("capítulo N") confere com `documentacoes/sumario.md` | Comparar cada "capítulo N" do texto com o sumário |
| Nome de método, tipo ou variável citado no texto é igual ao do código do capítulo | Procurar no `.qmd` os nomes do `Program.cs` e comparar |
| Os termos seguem o [glossário](documentacoes/glossario.md); termo da coluna "Evitar" não aparece no texto (por exemplo, "versão de curta duração") | Ler o capítulo contra a coluna "Evitar" do glossário |
| Sigla e termo em inglês vêm com a expansão ou a tradução na primeira ocorrência em texto corrido de cada capítulo, apêndice e prefácio, sem exceção por capítulo anterior (LTS, STS, SDK, CLR, CIL, JIT, BCL, API, XML, DLL e as demais); a expansão fica no texto, e só o termo que o livro define entra no glossário; nome próprio de produto ou recurso (Hot Reload, Native AOT, Windows App SDK) não leva expansão; a expansão não entra dentro de parênteses nem parte um nome de produto ("SQL Server", "EF Core 11"), e então vai depois do nome ou numa frase à parte; os Objetivos contam como primeira ocorrência, e o título de capítulo ou de seção é isento | Primeira ocorrência de cada sigla fora de tabela, título e bloco de código, por arquivo |
| "Ecma" para a organização em todo texto do livro; "ECMA" só nos números dos padrões (o ECMA-334, o ECMA-335, no masculino) e no título de documento citado | `grep -rnE "\bECMA\b(?!-)"` com `-P`, nos capítulos, nos apêndices e no prefácio, só acha título de documento |
| "`dotnet` CLI" é a interface de linha de comando do SDK; "CLI" sozinha só para a *Common Language Infrastructure*, e "C++/CLI" e nomes entre aspas de época são exceções | `grep -rnE "\bCLI\b"` e conferir cada uso fora dessas exceções |
| Todo verbete do apêndice C existe em `documentacoes/glossario.md` com a mesma definição (única diferença permitida: "PR" no projeto e "solicitação de mudança" no livro); termo novo entra primeiro no glossário do projeto | Comparar os verbetes do apêndice C com os do glossário do projeto |
| Toda figura do miolo, diagrama ou gráfico, segue o estilo do [ADR002](documentacoes/registros-de-decisao-de-arquitetura/ADR002-estilo-dos-diagramas-da-saga.md): SVG (fonte) e PNG na largura do SVG (1x, com `width` e `height` pares) em `codigos-fontes/figuras/`, legível em escala de cinza, centralizado com a legenda no EPUB por `codigos-fontes/templates/epub.css` | `ls codigos-fontes/figuras`, ver cada figura em cinza e `grep -n "quarto-float-fig" codigos-fontes/templates/epub.css` |
| Toda figura tem legenda com a fonte, `fig-alt` em português e referência `@fig-...` no texto, e só redesenha o que o capítulo já afirma | `grep -rn "fig-alt" codigos-fontes/capitulos` lista uma por figura; conferir fonte, `@fig-` e fatos contra o capítulo |
| Gráfico de dados é só de barras (horizontais ou agrupadas): eixo começando em zero, valor escrito em cada barra e, havendo duas séries, uma em barra preenchida e outra em barra só com contorno; sem pizza nem dispersão | Abrir cada gráfico de `codigos-fontes/figuras/` em escala de cinza e conferir os valores contra o capítulo e a fonte |
| Figura e tabela não repetem o mesmo conteúdo: se a figura redesenha a tabela vizinha, fica só a figura, com as fontes na legenda; a tabela só fica se trouxer dado que a figura não traz (por exemplo, datas exatas ou a ideia central de cada item); ao tirar uma tabela, as `[@chave]` de cada linha vão para a legenda, ligadas ao item, e os fatos sem figura vão para uma frase | Antes de inserir uma figura, ler a tabela do mesmo trecho e conferir que cada coluna traz algo a mais; `grep -rn "tabela acima\|tabela anterior\|linha da tabela" codigos-fontes/capitulos` não pode achar remissão a tabela removida, nem no `fig-alt`; procurar também "quadro", "tabela", "coluna" e "linha" nos objetivos, nos títulos de seção, nas convenções do capítulo 1 e nos resumos |
| Tabela tem até quatro colunas | Contar as colunas da linha separadora (`\| --- \|`) |
| Menção ao volume 1 da saga (sobre o C#): enquanto ele não for publicado, "volume 1, previsto e ainda não publicado" na primeira vez de cada capítulo e "ainda por publicar" nas seguintes; nunca no presente nem no futuro com promessa de conteúdo | `grep -rn "volume 1"` nos capítulos, apêndices e prefácio |
| Código de exemplo foi executado, com a versão do SDK indicada; capítulo sem código (como o 3) não finge que tem | Conferir cada bloco contra `codigos-fontes/codigo/` |
| O bloco de código que o capítulo mostra é igual ao arquivo executado em `codigos-fontes/codigo/`, salvo os comentários, que podem ficar de fora; o bloco que mostra só parte do arquivo vem anunciado no texto como "trecho", e as linhas que traz estão no arquivo, na mesma ordem e sem alteração; o que exige o .NET Framework no Windows vem da documentação, com a fonte e a frase de que não foi executado | Comparar o bloco com o arquivo do exemplo, linha a linha, sem os comentários; para trecho, conferir que a introdução diz "trecho" |
| O texto sobre um modo de linguagem que recusa recursos diz só o erro que o compilador aponta (código e mensagem); não generaliza para os demais recursos da versão nova | Ler a frase ao lado da saída do compilador e conferir que cada recurso citado tem o seu código de erro |
| Texto de apresentação do livro (descrição da KDP, prefácio, divulgação) só afirma o que está nos capítulos | Pergunta de revisão: cada afirmação do texto aparece no sumário ou nos capítulos? |
| Português do Brasil, norma culta, sem anglicismo desnecessário; termo em inglês vai em itálico com a tradução na primeira vez, salvo nome próprio e termo do glossário (Hot Reload, Native AOT) | Leitura do capítulo |

Ficam de fora, por ora, o padrão da data de leitura por capítulo (8 capítulos trazem uma, 10 não trazem) e a citação dentro de célula de tabela: o livro ainda varia nos dois, e padronizar vira tarefa própria.

### Código e testes

| Regra | Como conferir |
| --- | --- |
| Todo exemplo de código do livro, em `codigos-fontes/codigo/`, tem teste em `testes/integracoes/ExemplosDoLivro.Testes/`, em xUnit; o teste copia o exemplo para uma pasta temporária, roda o `dotnet` de verdade e confere cada linha de saída que o capítulo mostra | `dotnet test testes/integracoes/ExemplosDoLivro.Testes` passa, e cada pasta de `codigos-fontes/codigo/` aparece em um teste |
| Quando o capítulo afirma que uma versão da linguagem recusa um recurso, o teste confere o código de erro do compilador (por exemplo, `CS9058` com `LangVersion` 11.0) | Ler o teste do capítulo ao lado da frase |
| Quando o capítulo diz que um exemplo cabe em uma versão da linguagem (por exemplo, "compila no modo do C# 1"), o teste compila o exemplo com essa `LangVersion`; se o exemplo usa sintaxe mais nova, o texto diz isso | Procurar no capítulo "compila no modo" e "cabe no C#" e conferir o teste |
| O texto diz que o exemplo "compila no modo de linguagem do C# X", e não que "só usa recursos do C# X", quando o `.csproj` não fixa o `LangVersion`: o teste prova a compilação nessa versão, não a versão com que o exemplo roda nem que todos os recursos dele são dessa versão | `grep -rnE "só (usa\|com\|escrito)\|escrito só\|só a sintaxe\|só recursos" codigos-fontes/capitulos` volta vazio, ou cada ocorrência tem o `LangVersion` fixado no `.csproj` do exemplo |
| O texto sobre um modo de linguagem que recusa recursos diz só o erro que o compilador aponta no teste (código e mensagem); a afirmação mais ampla vira outro teste | Ler a frase ao lado do teste e conferir que cada recurso citado tem o seu código de erro conferido |
| O teste não confere o que muda de máquina para máquina (sistema operacional, arquitetura, versão de correção do runtime, data de hoje); confere o começo da linha ou só o que o capítulo afirma; o `ExecutorDeExemplos` roda o `dotnet` com a cultura `pt_BR`, a do texto (vírgula decimal), para a saída ser a mesma na máquina local e no CI | Ler o teste e procurar valor que mude em outra máquina |
| Exemplo que depende de rede ou de ferramenta que o CI não tem (Native AOT, índice oficial na internet) fica fora do teste e entra em `testes/exemplos-sem-teste.txt`, uma linha `nome-da-pasta: motivo`; a regra de arquitetura 4 do modelo central recusa linha sem motivo | Conferir a lista do PR contra as pastas de `codigos-fontes/codigo/` |

## Diagramas

| Regra | Como conferir |
| --- | --- |
| O diagrama de arquitetura do projeto é Mermaid, em arquivo `.md` de `documentacoes/diagramas/<tipo>/`; as figuras do miolo do livro seguem o ADR002 e ficam fora desta regra | `ls documentacoes/diagramas`: só as pastas de tipo (`contexto`, `conteineres`, `processos`, `sequencias`, `estados`, `dados`, `linhas-do-tempo`) e o `README.md` |
| Cada arquivo traz o título, a pergunta que o diagrama responde, o bloco Mermaid, a legenda e a linha "Última conferência: AAAA-MM-DD"; os rótulos seguem o glossário e ficam em português | A regra 8 de arquitetura (`testes-de-livro/regra-08-diagramas.sh`, do repositório central) confere a linha da data e o índice; ler os rótulos contra o glossário |
| Todo diagrama está no `README.md` de `documentacoes/diagramas/`, na tabela por assunto | A regra 8 de arquitetura |
| Mudou a arquitetura ou o processo que um diagrama mostra: o mesmo PR atualiza o diagrama e a data | O item "Diagramas conferidos" do corpo do PR; o `revisor-de-codigo` lê o diff contra a lista de diagramas |

## Portas sem volta

Mudanças que não se desfazem com um revert pedem revisão atenta e são marcadas no PR, com o rótulo `revisão: porta sem volta` e a seção "Porta sem volta". Os tipos estão na tabela da skill `github-planejar-qa`; aqui ficam só os exemplos deste repositório:

- enviar o livro à KDP (tipo "Fora do repositório"): depois do envio, título, subtítulo e autor principal não mudam (regra da KDP em [publicacao-kdp.md](documentacoes/publicacao-kdp.md)), e uma correção do texto exige nova edição;
- fechar uma versão no `CHANGELOG.md` e mesclar o PR (tipo "Histórico"): o merge dispara o workflow `publicar`, que cria a tag e o release, e a tag enviada não muda;
- trocar a capa de um volume já enviado à KDP (tipo "Fora do repositório"): o arquivo no repositório volta com um revert, mas a capa publicada não;
- renomear ou apagar a chave de uma referência já citada em um volume publicado: o texto enviado não muda, e o repositório passa a divergir dele.
