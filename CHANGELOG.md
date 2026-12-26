# Histórico de mudanças

Todas as mudanças relevantes deste projeto ficam registradas aqui. O formato segue a ideia do [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/), e as versões seguem o [Versionamento Semântico](https://semver.org/lang/pt-BR/).

Cada versão corresponde a uma milestone `vX.Y.Z · Tema` e a uma release no GitHub. Seções usadas: **Adicionado**, **Alterado**, **Corrigido**, **Removido**, **Obsoleto** e **Segurança**.

## [Não lançado]

### Adicionado

- Glossário: o apêndice C ganha os verbetes "modelo de aplicação", "solicitação de mudança" e "tipo de valor", que a leitura do livro inteiro fixou, e passa a ter 82 termos (tarefa #331).
- Plano das figuras em `documentacoes/plano-das-figuras.md`: capítulo a capítulo, o arquivo, o tipo, o que a figura mostra e as fontes, escrito depois do desenho (tarefa #328).
- Leitura: a referência a capítulo, seção, apêndice, figura e tabela passa a ser clicável inteira (a palavra e o número), e não só no número; numa lista, como "capítulos 2 e 3", a palavra vai com o primeiro (tarefa #309).
- Leitura: cada citação do texto passa a ser um link para a entrada dela em "Referências", no EPUB e no PDF (tarefa #310).
- Texto: a seção "Sobre o autor" passa a terminar com "Onde me encontrar", com links para o e-mail, o LinkedIn, o GitHub e o Medium do autor (tarefa #307).
- CI: o job `testes` liga a renderização dos diagramas (`diagramas: true`): o `mmdc` renderiza cada diagrama Mermaid de `documentacoes/diagramas/` e o PR com sintaxe que o Mermaid não aceita é reprovado, com o nome do arquivo (tarefa #279)
- CI: o job `testes` liga a regra 9 do repositório central (`regra-capa: true`), que reprova o PR cujo `codigos-fontes/capa/gerar-capa.sh` difere do script do central (tarefa #276)
- EPUB com a capa dentro, só para ler em qualquer leitor: `quarto render --to epub -M epub-cover-image:capa/volume-a-verificar/capa.jpg --output-dir _book/com-capa` gera o EPUB em `_book/com-capa/`, sem arquivo de configuração a mais. O EPUB que vai à KDP continua sem a capa dentro, e o `publicacao-kdp.md` diz qual dos dois enviar. Na release, o EPUB com capa é gerado e anexado sozinho, com `-com-capa` no nome, pela entrada `capa-do-epub` do modelo do repositório central (tarefas #253, #255 e #262).
- Alternativa D em `codigos-fontes/capa/alternativas/`: a capa que estava em uso antes da troca (degradê índigo com a linha do tempo), com o SVG e a prévia idêntica à capa de então (tarefa #247).
- Capas alternativas deste livro em `codigos-fontes/capa/alternativas/`: o código real em índigo e lilás (a em uso) e em fundo claro, a versão com foco na linha `ldstr`, o desenho técnico e a gravura do Magot, cada uma com a prévia em JPEG. O `gerar-capa.sh` passa a aceitar `alternativas/NOME` (por exemplo `sh gerar-capa.sh alternativas/b-desenho-tecnico`), e a fonte JetBrains Mono (OFL 1.1) entra em `capa/fontes/`. A gravura é CC BY 4.0 (Wellcome Collection) e os créditos ficam em `alternativas/CREDITOS.md` (tarefa #243).
- Conferência da tabela de status do `README.md`: o `conferir-status.sh` reprova a versão "lançada" sem seção no `CHANGELOG.md`, a versão fechada que o README ainda dá como em andamento ou a fazer, a seção do CHANGELOG sem linha no README e a versão em andamento que o `ROADMAP.md` não lista em "Agora" (tarefa #229). É o mesmo script do livro do C#.
- PDF: o arquivo passa a abrir com a capa do volume em página inteira, antes da folha de rosto, e fica com uma página a mais; as demais páginas, a numeração e o sumário não mudam, e o EPUB continua sem a capa dentro (tarefa #241).
- Conferência do `url` das fontes lidas por cópia: o `conferir-fontes.sh` reprova a entrada cuja nota diz que a leitura foi numa cópia do Internet Archive e cujo `url` não é o da cópia (`web.archive.org`). O `referencias.bib` ainda não tem nenhuma entrada assim, e a conferência vale como prevenção (tarefa #235).

### Alterado

- As outras sete conferências de texto também passam a vir do repositório central, sem cópia no livro; a de citações só acusa a palavra repetida numa lista de referências quando ela está no plural (tarefa #338).
- As conferências de termos, de apêndices e de referências e o `gerar-figura.sh` passam a vir do repositório central, sem cópia no livro; a de termos passa a achar o termo escrito entre aspas no glossário, que agora diz entre parênteses em que sentido se evitam "tema", "apelido", "montagem" e "licença de patentes" (tarefa #330).
- `PADROES.md`: duas regras tiradas da leitura do livro inteiro: ao mudar o que um capítulo ou verbete afirma, reler as remissões e os lugares que repetem a afirmação; e a célula de tabela ou o item de resumo que encurta uma frase não pode dizer mais que o corpo (tarefa #334).
- Capítulos 2, 3 e 16: o começo do projeto do .NET passa a ser contado com três relatos de participantes, sempre como memória: a transcrição da entrevista de Scott Guthrie de 2025 (antes só a descrição do episódio era citada) e dois textos de blog de 2006 e 2007. O capítulo 3 ganha as datas que eles dão, do fim de 1996 a 1998, os motivos e o codinome COR; o capítulo 16, a versão de Guthrie para a abertura de 2014. O apêndice D acompanha (tarefa #333).
- Saga: o livro passa para a saga "Histórias das Plataformas e Frameworks", com o número do volume marcado como "[a verificar]" no texto e na capa; o livro do C# passa a ser citado pelo volume ("[a verificar]") e pelo título (tarefa #325, ADR004).
- Repositório: o nome passa de `saga-historias-computacao` para `saga-historias-plataformas`; o GitHub redireciona os endereços antigos (tarefa #325, ADR004).
- Coleção: "Biblioteca de Computação" sai da capa e dos metadados, e a hierarquia começa em "Ciência da Computação" (tarefa #325, ADR004).
- Texto: os "Agradecimentos" passam a agradecer a quem criou o C#, à Microsoft, à comunidade, aos professores e a quem lê, além da família, com links para os capítulos que contam o que se agradece (tarefa #323).
- Texto: a seção "Sobre o autor" passa a detalhar a atuação em análise, arquitetura de sistemas e de soluções e desenvolvimento, a trajetória e a formação, sem depender do emprego atual (tarefa #321).
- Texto: o prefácio, os capítulos, o glossário e a seção "Sobre o autor" citam o livro do C# sem dizer que ele ainda não foi publicado (tarefa #297).
- O CI e a publicação passam a falhar quando o EPUBCheck acha erro num dos EPUBs, em vez de só avisar (tarefa #289)
- O índice do EPUB passa a mostrar as cinco partes do livro, com os capítulos dentro de cada uma (tarefa #286)
- As menções aos capítulos passam a usar a numeração automática: no EPUB e no PDF viram ligação para o capítulo citado, com o mesmo número de antes. O `conferir-citacoes.sh` passa a acusar a palavra repetida antes de referência cruzada (tarefa #281)
- Capa: o `codigos-fontes/capa/gerar-capa.sh` passa a ser a cópia igual do script do repositório central (ADR013), com a sintaxe `[pasta-da-capa] alvo`; o `capa.jpg` sai igual ao de antes (tarefa #273).
- Capítulo 17: cada número da pesquisa do Stack Overflow passa a citar a página da pesquisa que o traz. As quatro páginas que faltavam entram no `referencias.bib` (leitura de 20/12/2026), "voluntários" passa a ser dito como interpretação do capítulo, no texto, na legenda, no exercício e no gabarito, e a data das leituras no apêndice D vai até 20/12/2026. Nenhum valor do texto muda (tarefa #271).
- Conferência dos termos a evitar: a linha "CIL" do glossário passa a listar `MSIL, IL` como termos a evitar, e o `conferir-termos.sh` acusa o "MSIL" e o "IL" soltos nos textos e em `documentacoes/`; a nota de grafia do capítulo 4 e a citação da página "Ilasm.exe (IL Assembler)" passam a trazer o nome antigo em itálico, sem mudar o texto (tarefa #269).
- Conferência dos termos a evitar: o `conferir-termos.sh` passa a ler também os `.md`, `.env` e `.svg` de `documentacoes/` (menos o glossário) e de `codigos-fontes/capa/`, e não só os capítulos, os apêndices e o prefácio; a `main` já cumpre, sem achado novo (tarefa #261).
- Glossário: os termos "capa alternativa" e "modelo da capa" ganham verbete (só do processo, fora do apêndice C), e o ADR003, que já é a capa em uso, passa de "Proposto" para "Aceito", com a sincronização do modelo entre os dois livros e o risco de divergência registrados (tarefa #260)
- Capa: o comentário do código passa de "em IL" para "em CIL", o termo que o livro usa, e o `capa.jpg` é regerado (1600 x 2560 px, idêntico à prévia da alternativa A3); as alternativas A, A2 e A3 passam a desligar as ligaduras da JetBrains Mono como o modelo, a B troca "IL" por "CIL" na faixa, e a regra de que a cor do volume vale para "o filete da faixa da saga" fica no ADR003 e no glossário (tarefa #257).
- Capa: o código da capa passa a desligar as ligaduras da JetBrains Mono, e o `::` do CIL deixa de sair afastado pela ligadura; o `capa.jpg` é regerado e só esse detalhe muda. O README da capa ganha a regra para os volumes novos (tarefa #251).
- Capa: troca o degradê índigo com a linha do tempo pelo código real em índigo e lilás (o programa "Olá, .NET" em CIL, com números de linha e o `dotnet run`), com a JetBrains Mono; a versão clara fica nas alternativas. O `modelo.svg` ganha o esqueleto novo e o volume passa a ter `codigo.svg` no lugar de `forma.svg`; o `dados.env` troca as duas cores de destaque por `FUNDO`, `TINTA`, `DESTAQUE`, `FILETE`, `REALCE`, `COMENTARIO` e `NUMERO`. O ADR003 substitui o ADR001 no que toca à capa e o glossário acerta "faixa da saga" e "cor do volume" (tarefa #245).
- `PADROES.md`: nova regra para a tarefa que vai em mais de um PR: o PR parcial sai de uma branch sem ligação com a tarefa (ou com a ligação desfeita) e diz `Refs #N`, e só o PR que a conclui leva `Closes #N`. Provado em 19/12/2026 num repositório de teste: a branch ligada fecha a tarefa no merge mesmo com `Refs`; a branch desligada ou nunca ligada deixa a tarefa aberta; o `Closes` fecha (tarefa #233).
- Conferência da tabela de status do `README.md`: o `conferir-status.sh` passa a ler também as milestones do `documentacoes/sumario.md` e reprova a versão que um dos dois não lista, o tema diferente e a ordem ou a repetição diferente; a seção do sumário que traz a tabela passa de "Cronograma" a "Milestones", o nome que o script lê (tarefa #236).
- CI: um push novo num PR cancela a execução anterior do `livro.yml` do mesmo PR, para gastar menos minutos de GitHub Actions; o `publicar.yml` segue sem cancelar (tarefa #234).
- `PADROES.md`: a seção de figuras ganha duas regras, que o nome do arquivo de uma figura (e o `{#fig-...}` e a `@fig-...`) não leva termo da coluna "Evitar" do glossário, porque o `conferir-termos.sh` o acusa, e que o `fig-alt` descreve só o que o SVG desenha (tarefa #231; as regras vêm da retrospectiva da v1.3.0 do livro do C#).
- README: a tabela de status ganha a segunda tabela, com as versões v0.7.0 a v1.4.0 e a situação de cada uma, para o script ter o que conferir.
- Documentos da capa e do EPUB: acerta o que ficou contradizendo o estado atual (o diagrama `da-fonte-ao-livro`, a linha "Prévia e capa" da KDP, o link do ADR003 e a regra de qual EPUB vai ao painel) e junta as seções repetidas do "Não lançado" (tarefa #258).

### Corrigido

- Texto: a leitura do livro inteiro, capítulo contra capítulo, corrige contradições entre capítulos: o Visual Studio 2026 no .NET Conf de 2026 (capítulos 16 e 18, com a retirada do produto em 09/11/2027, no horário do Pacífico), a data do Entity Framework e do .NET Framework 3.5 SP1 (capítulos 5, 6 e 15 e apêndices A e B), o .NET MAUI e o Native AOT nas tabelas de versões (capítulo 13 e apêndice B), a coleta de lixo em segundo plano (capítulos 6 e 14 e apêndice B), a equipe original de projeto do C# (agradecimentos e capítulos 3 e 16), a licença do .NET Core (capítulos 10 e 11), o .NET Standard, o Compact Framework e a hipótese de mundo fechado (capítulo 18), a custódia do Mono (capítulos 7 e 8) e o .NET 5 como versão *Current* (capítulos 1 e 13 e apêndice B); acerta remissões que o capítulo citado não cumpria (capítulos 3, 4, 5 e 6) e troca explicações repetidas por remissão (capítulos 11, 14 e 18) (tarefa #331).
- Texto: *pull request* passa a ser "solicitação de mudança" por extenso, também na figura do capítulo 10 (a sigla PR continua no capítulo 16, depois da expansão); "recarga a quente" dá lugar a Hot Reload; e ficam com uma só forma a compilação JIT ("sob demanda"), a PDC, os tipos de valor, o acordo de licença de contribuição, as formas de hospedagem do Blazor e a redução do código (tarefa #331).
- Texto: a frase de que o .NET Framework 4.8 segue o ciclo de vida do Windows em que está instalado passa a citar a página da Microsoft que a sustenta (capítulos 6 e 18), e o glossário diz que aplicar a hipótese de mundo fechado ao Native AOT é leitura do livro (tarefa #331).
- Documentação: o `documentacoes/sumario.md` passa a trazer o título, os objetivos e os tópicos que cada capítulo entrega, sem as marcas "(a verificar)" (tarefa #331).
- PDF: os links (sumário, referências, citações e endereços) saem no roxo da saga, o mesmo dos títulos, e não mais em preto (tarefa #317).
- PDF: os marcadores dos dois exemplos que citam figura deixam de sair sem o número; a figura passa a ser citada na pergunta do exemplo (tarefa #316).
- Texto: todo número de capítulo e letra de apêndice, também nas tabelas, passa a ser referência automática e clicável, e o apêndice B diz o capítulo numa frase abaixo do título (tarefa #308).
- Texto: 17 citações e duas entradas das Referências perdiam o ponto de ".NET" depois de outra citação ou de um título terminado em "!", como em "NET MAUI Roadmap" (tarefa #312).
- Texto: a releitura final corrige fatos desatualizados (datas de fim de suporte do .NET Framework, o 3.5 no Windows 11, EF Core 5.0, .NET Upgrade Assistant, ReadyToRun, Native AOT no iOS, Node.js, Mono), contradições, remissões, redação e duas figuras (tarefa #298).
- No EPUB, as figuras passam a ocupar a largura da tela, e o texto dentro delas fica maior no celular; no PDF, nada muda (tarefa #303).
- No PDF, os marcadores de Prefácio, Agradecimentos, Sobre o autor e Referências passam a abrir a própria página (tarefa #293)
- No sumário do PDF, Prefácio, Agradecimentos, Sobre o autor e Referências passam a levar à própria página; antes, os três primeiros levavam à capa (tarefa #285)
- As tabelas dos apêndices passam a ser numeradas pelo apêndice (A.1, B.1, D.1), e não como tabelas do capítulo 18; as seções dos apêndices ganham número, e os números de tabelas e seções perdem o ponto final no PDF (tarefa #283)
- Agradecimentos: o nome da esposa do autor tem a grafia corrigida para "Evellin de Oliveira"; o EPUB do rascunho na KDP, gerado antes, precisa ser reenviado (tarefa #275).

## [1.3.0] · Rascunho na KDP - 2026-12-19

### Alterado

- Publicação: o rascunho do livro no painel da Amazon KDP foi atualizado em 19/12/2026 com o EPUB depois do alinhamento com o volume 1 (4,7 MB, validado no Kindle Previewer sem erros), sem envio para a revisão da Amazon; `documentacoes/publicacao-kdp.md` registra o resultado e o que mudou no livro desde 18/12/2026.

## [1.2.0] · Alinhamento com o C# - 2026-12-19

### Adicionado

- Conferência dos textos: o `conferir-siglas.sh` passa a aceitar a sigla em negrito seguida de parênteses com a expansão (`**GC** (*garbage collector*, coletor de lixo)`), forma que o livro já usava nos verbetes de lista, e o `conferir-citacoes.sh` deixa de contar as chaves da legenda de figura, cuja linha "Fonte" lista a chave de cada marco; os dois têm caso de teste que falha sem a mudança.
- Conferência dos textos: oito scripts em `codigos-fontes/scripts/` (`conferir-termos`, `-aspas`, `-versoes`, `-glossario`, `-fontes`, `-citacoes`, `-siglas` e `-apendices`), adotados do volume 1, que conferem os capítulos, os apêndices e o prefácio contra o `PADROES.md` e o glossário, e o `renderizar-diagramas.sh`, que gera os diagramas Mermaid. As listas `capitulos-com-aviso.txt`, `siglas-dispensadas.txt`, `termos-ignorados.txt` e `glossario-so-do-projeto.txt` guardam o que é escolha do livro. Cada script tem o seu teste em `testes/unitarios/<script>/testar.sh`, e o teste do `ajustar-epub.sh` passa para `testes/unitarios/ajustar-epub/`. Os capítulos listados em `capitulos-com-aviso.txt` só avisam até serem corrigidos.
- Publicação: roteiro de envio no painel da KDP em `documentacoes/publicacao-kdp.md`, com o que fazer antes, durante e depois da publicação, e a decisão de usar DRM no e-book (17/12/2026).
- Livro: três diagramas e um gráfico, com descrição em texto para leitores de tela: a compilação em camadas (capítulo 14), as formas de hospedagem e os modos de renderização do Blazor (capítulo 15), o tempo de suporte das plataformas comparadas (capítulo 17) e o índice do roteiro oficial do .NET (capítulo 18).
- Livro: cinco diagramas, com descrição em texto para leitores de tela: o mapa das cinco partes (capítulo 1), a primeira chamada e as chamadas seguintes do JIT (capítulo 4), o que os padrões cobrem e o que ficou de fora (capítulo 7), os dois runtimes do .NET 5 (capítulo 12) e o JIT ao lado do Native AOT (capítulo 14).
- Livro: quatro gráficos de barras, com descrição em texto para leitores de tela: a parcela de contribuições da comunidade ao .NET Core (capítulo 10), o tamanho de um "Olá, mundo" com Native AOT no .NET 7 e no .NET 8 (capítulo 14), e, no capítulo 17, quem quer continuar a usar cada linguagem na pesquisa do Stack Overflow e o índice TIOBE de dezembro de 2026.
- Livro: sete linhas do tempo e calendários, com descrição em texto para leitores de tela: os marcos de versão do .NET Framework, do .NET Core e do .NET (capítulo 1), o mundo anterior ao .NET (capítulo 2), as versões do .NET Framework com o CLR de cada uma (capítulo 6), os primeiros marcos do Mono (capítulo 8), o Silverlight, o Windows Phone e a UWP (capítulo 9), a cronologia da abertura do .NET (capítulo 10) e o calendário de suporte do .NET Core 1.0 ao 3.1 (capítulo 11).
- Livro: o capítulo 17 ganha um gráfico de barras com o uso declarado na pesquisa do Stack Overflow, em 2026 e em 2025, no lugar do quadro, com descrição em texto para leitores de tela.
- Livro: o capítulo 12 ganha um gráfico de barras com o número de APIs de cada versão do .NET Standard, com descrição em texto para leitores de tela; a tabela do capítulo passa a mostrar só quem implementa cada versão.
- Livro: o capítulo 5 ganha um diagrama das camadas do .NET Framework, com descrição em texto para leitores de tela.
- Livro: o capítulo 11 ganha um diagrama que põe o .NET Core 3.1 ao lado do .NET Framework 4.8, com descrição em texto para leitores de tela.
- Livro: o capítulo 12 ganha uma linha do tempo do .NET Standard ao .NET 5, com descrição em texto para leitores de tela.
- Livro: o capítulo 4 ganha dois diagramas, o ciclo do código-fonte à execução e as gerações do coletor de lixo, com descrição em texto para leitores de tela.
- Livro: o capítulo 3 ganha o primeiro diagrama, uma linha do tempo de 2000 a 2002 com os marcos da cronologia pública, com descrição em texto para leitores de tela.
- Livro: o prefácio traz o motivo de o autor ter escrito o livro, uma seção de agradecimentos vem logo depois dele e a seção "Sobre o autor" vem em seguida, antes da Parte I.
- Capa do e-book: fundo roxo escuro, título com serifa e uma linha do tempo como forma do volume 2, em JPEG de 1600 x 2560 px. O EPUB não leva a capa dentro: ela vai à parte, no painel da KDP. A identidade vale para a saga inteira, e o volume 1 poderá reaproveitá-la.

### Alterado

- Livro: os capítulos 1 a 18 e os apêndices B e C passam a cumprir as conferências automáticas e saem da lista de aviso, que fica vazia: toda sigla é expandida na primeira ocorrência de cada capítulo (a lista de siglas dispensadas ganha os nomes de produto, empresa, evento e licença que o livro não expande), as frases de tempo relativo ganham ano ou trocam "mais recente" por "de versão mais alta", as traduções entre aspas perdem as aspas e os parágrafos com mais de três chaves de citação são divididos, sem mudar o que o texto afirma nem as fontes.
- Regras do projeto: o `PADROES.md` passa a ter as regras por assunto (Código e testes, Fontes e afirmações, Figuras, Estrutura do capítulo, Termos e língua, Versões e milestones), com o script que confere cada uma; ganha as regras do volume 1 que faltavam (fonte da própria empresa, texto jurídico em cópia de terceiros, data de acervo, intervalo de versões, título de seção sem nexo causal, correção de um fato em todos os lugares e testes dos scripts). O `CLAUDE.md` traz um parágrafo por script, com o que ele não lê, não vê ou não confere, e o `README.md` lista o sumário, as fontes a pesquisar, a publicação na KDP e o plano de lançamento.
- Construção do livro nos PRs: o novo job `termos` do `livro.yml` roda os oito scripts de conferência nos capítulos, nos apêndices e no `referencias.bib`, e reprova o PR quando um capítulo fora de `capitulos-com-aviso.txt` descumpre uma regra de termos, aspas, versões, glossário, fontes, citações, siglas ou apêndices.
- Livro: o apêndice C passa a trazer o verbete "Heap" (o resumo diz 79 termos), que o glossário de trabalho já tinha e o apêndice não.
- Fontes: as entradas repetidas do `referencias.bib` viram uma só (`msl-publicacao-visao-geral` e `dotnet-core-indice-versoes`, com a data de leitura de 16/12/2026 e a nota do índice), e os capítulos 1, 15 e 18 passam a citar a chave que ficou.
- Construção do livro nos PRs: uma citação `[@chave]` que não está no `referencias.bib` passa a reprovar o job `construir`, em vez de aparecer só como aviso no log.
- Construção do livro nos PRs: uma referência cruzada que o Quarto não consegue resolver (capítulo, figura ou tabela) passa a reprovar o job `construir`, em vez de aparecer só como aviso no log.
- Livro: o capítulo 4 passa a apresentar o DLR (*Dynamic Language Runtime*), o capítulo 5 a TPL (*Task Parallel Library*) e o capítulo 6 o que os genéricos mudaram no CLR, assuntos que o volume 1 manda para este livro; o glossário e o apêndice C ganham os verbetes DLR e TPL, e o `referencias.bib`, cinco fontes.
- Versões reordenadas, para o rascunho e a publicação na KDP ficarem por último e na mesma ordem do volume 1: a Verificação de links passa a ser a 1.1.0, nasce a 1.2.0 · Alinhamento com o C#, o Rascunho na KDP passa a ser a 1.3.0 (aberta, depois do alinhamento) e a Publicação em produção, a 1.4.0. A tag e o release v1.1.0, que eram do Rascunho e apontavam para o mesmo commit da v1.0.0, passam a ser da Verificação de links, e a v1.2.0 antiga deixa de existir. As datas de entrega das milestones seguem a ordem das versões. A linha do tempo mostra também a numeração nova do C#, que fica um número acima do .NET da Parte VI em diante.
- Publicação: o preço do e-book passa de R$ 34,90 para R$ 31,99 na Amazon.com.br, porque acima de R$ 31,99 a loja pagava só 35% de royalty (R$ 12,22 por venda) em vez dos 70% decididos (18/12/2026).
- Publicação: a versão 1.3.0 passa a ser o livro completo como rascunho no painel da KDP, sem envio para revisão da Amazon (decidido em 18/12/2026); a publicação em produção vai para a versão 1.4.0 · Publicação em produção. O release da 1.3.0 não significa livro à venda.
- Regras de texto: o `PADROES.md` adota as regras da retrospectiva da v0.5.0 do volume 1: exercício não pergunta código de erro nem `LangVersion` e o gabarito não traz resultado de teste do autor, palavra de tempo relativo traz a data da leitura, o texto diz "compila no modo de linguagem" e cada objetivo corresponde a uma seção ou a um exemplo.
- Padrões do livro: o `PADROES.md` ganha as regras de texto que o volume 1 adotou nas retrospectivas, como citação literal só na língua original, uma chave por ideia, fonte sem relato de processo, sigla expandida na primeira ocorrência de cada capítulo e bloco de código igual ao arquivo executado.
- Documentação da publicação: registra a loja principal (Amazon.com.br), os territórios (todos) e o tamanho do arquivo depois da conversão da KDP (3,22 MB), vistos na etapa de preço do painel; o roteiro de envio passa a mandar trocar a loja principal na aba Detalhes antes do preço, o preço do e-book passa de R$ 24,90 para R$ 34,90 (17/12/2026), e a faixa de preço da Amazon.com.br passa a ser a que o painel mostra (R$ 3,99 a R$ 400,00, igual nos dois planos de royalties) e as categorias passam a ser as da Amazon.com.br: Ciência da computação, Internet e Web, e Programação e desenvolvimento de software.
- Documentação da publicação: registra as respostas da declaração de conteúdo gerado por IA do painel da KDP (textos, imagens, ferramenta e traduções), dadas em 17/12/2026.
- Documentação da publicação: as palavras-chave e as categorias escolhidas no painel da KDP substituem as candidatas; as categorias passam a ser Programação da Microsoft, C# e Sistemas de Informação (17/12/2026).
- Documentação da publicação: a descrição longa do livro substitui a curta, e a configuração e a descrição da série entram no documento da KDP.
- EPUB: o livro passa a marcar o começo da leitura no capítulo 1 e o endereço completo do índice, para o Kindle abrir o livro no capítulo 1 e o Kindle Previewer reconhecer os dois marcos; o ajuste é feito por `codigos-fontes/templates/ajustar-epub.sh`, depois da geração.
- Livro: figura e tabela deixam de repetir o mesmo conteúdo nos capítulos 5, 12, 13 e 17: no 5 e no 12, a ideia central de cada camada e quem implementa cada versão passam para a figura; no 13, as datas passam para a tabela e o calendário sai; no 17, a cadência de cada plataforma vira uma lista no texto. O livro passa de 29 para 28 figuras, em 16 capítulos.
- Livro: as figuras passam a ser geradas na largura do SVG (1x) e não mais no dobro, e o EPUB cai de cerca de 7,6 MB para 4,9 MB, o que reduz o custo de entrega na KDP.
- Publicação: `documentacoes/publicacao-kdp.md` passa a registrar as 28 figuras, o tamanho do EPUB e a declaração de IA para diagramas e gráficos.
- Livro: nos capítulos 1, 4 e 7, as tabelas que repetiam os diagramas saem, e os números dos padrões do capítulo 7 passam para uma frase.
- Livro: nos capítulos 1, 2, 8, 9 e 10, a tabela que repetia a linha do tempo sai, e as fontes de cada data ficam na legenda da figura; nos capítulos 6 e 11, a tabela deixa de repetir a figura e fica só com o que ela não traz (o Visual Studio de cada versão do .NET Framework; o marco de cada versão do .NET Core).
- EPUB: as figuras e as legendas passam a sair centralizadas.
- Livro: nos capítulos 3, 4 e 11, a tabela que repetia o que a figura já mostra sai, e as fontes ficam na legenda da figura; no capítulo 13, a tabela deixa de repetir a figura e fica só com o que a figura não traz (os marcos de cada versão).
- Referências: quatro endereços passam a apontar para o endereço atual das páginas (três comunicados da Microsoft, de 2000, 2002 e 2013, e o texto da Mozilla sobre a Rust Foundation).
- Capítulos 15 e 16: as referências do AppHost, do ServiceDefaults e da issue do Moq sobre o SponsorLink apontam agora para páginas que abrem. No capítulo 15, o AppHost deixa de ser descrito como projeto de inicialização, e a solução gerada pelo modelo C# é descrita com dois projetos que se destacam, e não como a única forma de usar o Aspire.
- Texto: o prefácio, o capítulo 1 e as demais menções ao volume 1 da saga, sobre o C#, agora informam que ele é previsto e ainda não foi publicado.
- Texto: os capítulos 11, 13 e 14 passam a chamar a ferramenta de linha de comando de "`dotnet` CLI", e os capítulos 15, 17 e 18 e o apêndice B ganham o termo por extenso na primeira vez que usam LTS ou STS.
- O autor do livro passa a ser Daniel Dantas nos metadados. O miolo ganha o roxo da saga nos títulos e nos links, no EPUB e no PDF, e nas linhas das tabelas, no EPUB.
- EPUB e PDF: as tabelas de versões dos capítulos 11 e 13 passam a ter quatro colunas, com o tipo de suporte junto da versão; o EPUB usa tabelas de largura total com quebra de palavra; no PDF o código passa a quebrar linha em fonte menor, o cabeçalho de página fica só com o número e as tabelas quebram o texto das células, sem passar da margem.
- Prefácio: primeiro texto, que apresenta o livro como o volume 2 da saga, a regra de fontes e a forma de ler.

### Corrigido

- Livro: a remissão a tabela passa a levar artigo feminino ("A @tbl-versoes-dotnet reúne", "da @tbl-problemas") nos capítulos 2, 3, 4, 5, 6, 7, 13 e 16, porque o Quarto escreve "Tabela N".
- Diagramas: a linha do tempo das versões dos dois livros passa a mostrar a v1.2.0 · Verificação de links do volume 1 entre as lançadas, em 19 de dezembro de 2026.
- Livro: palavras de tempo relativo ("hoje", "atual") passam a trazer a data da leitura (dezembro de 2026) nos capítulos 1 a 18, nos apêndices e no prefácio, e os gabaritos dos capítulos 2 e 4 deixam de citar resultado de teste do autor.
- Livro: os capítulos 1 a 18 passam a cumprir as regras novas do `PADROES.md`: siglas e termos em inglês expandidos na primeira ocorrência de cada capítulo, parágrafos com mais de três fontes divididos, trechos traduzidos de fontes sem aspas, "fonte lida" trocada por "fonte do capítulo" e remissão do apêndice D conferida com o sumário.
- Livro: o aviso de compilação do capítulo 4 (`CS3003`) ganha um projeto em `codigos-fontes/codigo/cap04-aviso-cls/`, e os trechos de código dos capítulos 4, 5 e 6 são anunciados como trechos do programa.
- EPUB: o livro deixa de levar a capa dentro do arquivo, porque com ela a KDP não conseguia convertê-lo para o formato Kindle ("Não foi possível converter seu arquivo HTML") e impedia seguir para a precificação. A capa do e-book continua sendo a enviada à parte, no painel.
- EPUB: o arquivo deixa de ter 28 erros no validador oficial do formato (EPUBCheck), todos do mesmo tipo: a descrição de cada figura aparecia também no bloco que envolve a imagem, onde o EPUB 3 não a aceita. A descrição na imagem, lida pelos leitores de tela, continua; o ajuste é feito por `codigos-fontes/templates/ajustar-epub.sh`.
- Referências: os dois links do MassTransit passam a apontar para endereços que respondem sem redirecionar (suporte em `/reference/support` e a página inicial da documentação), depois de o relatório do Kindle Previewer apontá-los como inválidos.

## [1.1.0] · Verificação de links - 2026-12-18

### Adicionado

- Verificação de links: o `verificar-links.yml` confere os links do `referencias.bib` toda semana e à mão, e abre uma tarefa por link quebrado; os que não dá para julgar ficam só no resumo da execução. Não roda em PR e não bloqueia nada.

### Alterado

- Diagrama `milestones-e-versoes`: a linha do tempo passa a mostrar as versões lançadas e planejadas dos dois livros, o .NET e o C#.
- Versões renumeradas, na mesma sequência de temas do volume 1: a versão dos diagramas passa de 1.2.0 para 1.0.0, a do rascunho na KDP de 1.0.0 para 1.1.0 (Rascunho na KDP), a verificação de links de 1.3.0 para 1.2.0 (hoje 1.1.0) e a publicação em produção de 1.1.0 para 1.3.0. Os testes (0.9.0), a revisão geral (0.8.0) e os apêndices (0.7.0) ganham versão própria, com tag e release, para a lista ir da 0.1.0 à 1.1.0 sem buraco; a seção 1.1.0 perde os itens que passaram para elas. As tags e os releases v1.0.0 e v1.1.0 foram recriados com o novo conteúdo, e a v1.2.0 antiga deixou de existir.

## [1.0.0] · Diagramas - 2026-12-18

### Adicionado

- Diagramas de arquitetura do projeto: nove diagramas em Mermaid em `documentacoes/diagramas/` (contexto, contêineres, processos, sequências, estados e linha do tempo), com índice e a data da última conferência de cada um, a regra de diagramas no `PADROES.md` e os termos no glossário. As figuras do miolo seguem como estavam.

## [0.9.0] · Testes - 2026-12-18

### Adicionado

- Testes: o `livro.yml` roda os testes unitários, de integração e de arquitetura em cada PR, pelo `modelo-testes-livro.yml` do repositório central (SDKs do .NET 8 e 10); o exemplo do capítulo 18, que lê a internet, fica de fora, em `testes/exemplos-sem-teste.txt`.
- Testes: os testes dos exemplos de código ficam em `testes/integracoes/`, e não em `testes/unitarios/`, porque rodam o `dotnet` de verdade, usam o NuGet e, no capítulo 11, sobem um servidor.
- Testes: os exemplos de código dos capítulos 1, 2 e 4 a 17 ganham testes automatizados em `testes/integracoes/ExemplosDoLivro.Testes/` (xUnit), que rodam o `dotnet` de verdade e conferem as linhas de saída que o texto mostra; as regras de teste entram no `PADROES.md`.

## [0.8.0] · Revisão geral - 2026-12-16

### Alterado

- Capítulo 16: resolvidos os nove pontos marcados para verificação. Entram os cargos de Guthrie, Hejlsberg, Fowler, Edwards, Lander e Landwerth, a primeira edição do .NET Conf, o início do programa MVP e a INETA, a cobertura de imprensa do Hot Reload, o *Technical Steering Group* de 2016, a diretoria e as atas de 2026 da .NET Foundation, os casos do SponsorLink, do MassTransit e do IdentityServer e os limites do Octoverse 2026. Onde nenhuma fonte pública acessível existe, o texto declara a lacuna.
- Vinte e oito entradas novas no `referencias.bib` para o capítulo 16.
- Capítulo 17: resolvidos os nove pontos marcados para verificação. Entram o V8 e o JIT no Node, as *threads* virtuais (JEP 444, JDK 21) e o coletor padrão do Java SE 21, o processo de JEP e os estatutos do OpenJDK (rascunhos de 2011), o modelo de tarefas do .NET, a relação do Go com o Google e o titular do *copyright*, a fundação da Rust Foundation em 08/02/2021, o RedMonk de 2026, o Octoverse de 2025, as pesquisas da JetBrains de 2025 e 2026, as contagens de pacotes do NuGet e do crates.io e o aviso do *Benchmarks Game*. As contagens de pacotes do Maven Central, do npm e dos módulos do Go vêm de um agregador de terceiros, sinalizado no texto; os percentuais por linguagem da pesquisa da JetBrains de 2026 foram calculados pelo livro a partir dos dados brutos publicados, sem ponderação, e o texto avisa que diferem dos números publicados.
- Trinta e sete entradas novas no `referencias.bib` para o capítulo 17.
- Capítulos 8 a 10 (Parte III): resolvidas as marcas de verificação. Entram o motivo de o Xamarin.iOS compilar tudo antecipadamente (o *kernel* do iOS impede gerar código em execução), a primeira versão do Xamarin.Forms datada no NuGet (28/05/2014), os termos do acordo da Nokia (5,44 bilhões de euros, anunciado em 03/09/2013), o CoreCLR como runtime do .NET MAUI no .NET 11, a relação do .NET Native com a UWP, o texto atual da promessa de patentes do .NET e a licença original do Roslyn (Apache 2.0, depois MIT). Onde não há fonte pública, o texto declara a lacuna: a incorporação da Ximian pela Novell, o acordo da Xamarin sobre o Mono, as datas do Silverlight 3 a 5, o fechamento da compra da Nokia, o destino do Moonlight e a transferência do Mono para a WineHQ. Os objetivos dos capítulos 8 e 9 deixam de falar de método ("com base em fontes públicas", "com datas conferidas"), a tabela de versões do Silverlight fica só com as versões datadas e a lista de marcos da Nokia passa a registrar o anúncio do acordo. O exercício 10 dos capítulos 8 e 9 passa a ser de conteúdo, e o gabarito do exercício 9 do capítulo 8 passa a responder ao enunciado.
- Oito entradas novas no `referencias.bib` para os capítulos 8 a 10 e a nota ampliada do pacote Xamarin.Forms.
- Capítulos 16 a 18 (Parte V): revisão técnica, didática e de português. O capítulo 17 passa a falar ao leitor, sem remissões ao sumário nem cálculo em primeira pessoa, e o parágrafo final deixa de afirmar tendência que os dados não sustentam. O capítulo 16 corrige a ordem do acordo de licença de contribuição (assinado antes do merge, não antes do PR), expande a sigla CLA e corrige o resumo sobre o cargo de Scott Guthrie. O capítulo 18 chama a linha de comando de `dotnet` CLI e descreve a UWP como suportada, mas fora de desenvolvimento ativo. Os exercícios sobre o método de pesquisa dos capítulos 16, 17 e 18 passam a ser de conteúdo, e frases de processo saem do texto.
- Capítulos 11 a 15 (Parte IV): resolvidas as marcas de verificação. Entram a classificação do .NET Core 1.1 (LTS no índice atual, *Current* no anúncio de 2016), a lista de tecnologias do .NET Framework que não existem no .NET 6 em diante, as datas de publicação do NETStandard.Library 1.6.0 e 2.0.0 no NuGet, o GC adaptativo (DATAS) como padrão desde o .NET 9, os pré-requisitos do Native AOT, o aviso de segurança do `Microsoft.DotNet.ILCompiler` (corrigido na 10.0.14) e a forma nova do `dotnet package add`. O capítulo 13 passa a cobrir o .NET 11 no título e nos objetivos, explica que o .NET 8 ficou poucos dias aquém dos três anos de suporte e liga STS ao antigo *Current*. Os exercícios sobre os números de desempenho deixam de ser sobre o método, os termos LTS e STS seguem o glossário e as lacunas de fonte são declaradas ao leitor.
- Quatro entradas novas no `referencias.bib` para os capítulos 11 a 15.
- Capítulos 4 a 7 (Parte II): resolvidas as marcas de verificação e aplicada a revisão de texto. Entram a coleta de lixo em segundo plano do .NET Framework 4, a classe `System.String`, os códigos de operação do exemplo do capítulo 4 conferidos na documentação do `OpCodes`, o CoreWCF e as bibliotecas de cliente do WCF e o atributo de versão alvo. O quadro do ciclo do capítulo 4 passa a ter quatro passos; a coluna de datas do capítulo 6 passa a se chamar "Início do suporte"; o exemplo do `DataTable` do capítulo 5 mostra as três linhas que o texto cita; as remissões do capítulo 6 (capítulos 10 e 11) e do capítulo 7 (capítulos 8, 10 e 11) foram corrigidas; e os exercícios 10 dos capítulos 4 a 7 viram exercícios de conteúdo. O teste do exemplo do capítulo 4 mostrou que `Somar` gera os mesmos bytes em *Debug* e *Release*, e o texto foi corrigido. Onde nenhuma fonte pública existe, o texto declara a lacuna.
- Seis entradas novas no `referencias.bib` para os capítulos 4 a 7.
- Capítulo 18: resolvidos os sete pontos marcados para verificação. Entram o índice oficial de versões (sem .NET 12 anunciado), os roteiros do ML.NET e do MAUI, as versões estáveis de Microsoft.Extensions.AI, Agent Framework, Semantic Kernel e ML.NET no NuGet, as limitações do Native AOT e do Blazor WebAssembly, a política de suporte do MAUI e os ciclos de vida do .NET Framework 4.8.x e do Visual Studio 2026. Lacunas declaradas no texto: os dez roteiros de repositórios não lidos, pesquisas de adoção do MAUI (só há *downloads* do NuGet, sinalizados como medida frágil) e a data do .NET 12 (nenhuma fonte).
- Treze entradas novas no `referencias.bib` para o capítulo 18 e notas ampliadas em `ms-ciclo-dotnet-framework` e `msl-agent-framework`.
- Capítulos 1 a 3 (Parte I): resolvidas as marcas de verificação (as de verificação do volume 1 foram retiradas por conferência com o sumário aprovado em 14/12/2026) e aplicada a revisão de texto. A tabela de marcos do capítulo 1 agora diz que as datas do .NET Framework são o início do ciclo de vida, e não o lançamento; o comportamento sem o runtime 8 foi testado com uma instalação isolada; a reportagem de 2002 foi lida na íntegra e a atribuição de cada afirmação corrigida; o COM e o ASP saem da tabela do capítulo 2 por falta de ano em fonte; objetivos que o texto não cumpria foram reescritos e o texto de processo foi retirado. Notas ampliadas em cinco entradas do `referencias.bib`.

## [0.7.0] · Apêndices - 2026-12-16

### Alterado

- Glossário (apêndice C): ganham verbete ASP.NET Core, Current, Entity Framework, LINQ, Unity, .NET Compact Framework e WinRT. O texto passa a escrever "Ecma" para a organização, com "ECMA" só nos números dos padrões, e os números levam artigo masculino ("o ECMA-335").
- Apêndices, glossário e referências: nenhuma marca de verificação resta no livro. O apêndice B passa a ter tabelas de até quatro colunas, com o tipo de suporte junto da versão e a data de fim de suporte do .NET 10 e do .NET 11 em 14/11/2028 (o capítulo 13 usa a mesma data), o apêndice A corrige a fonte do anúncio do .NET 5 e a descrição da submissão à ECMA, e o apêndice D passa a descrever as lacunas declaradas ao leitor. Trinta e cinco entradas do `referencias.bib` ganham autor e organização.

## [0.6.0] · Parte V - 2026-12-15

### Adicionado

- Capítulo 16 escrito (Pessoas e cultura: da Microsoft fechada à comunidade): a regra de só registrar o papel que a fonte dá a cada pessoa, o quadro de pessoas e papéis documentados, o .NET Conf, os grupos locais e os *Community Standups*, o caso do Hot Reload no `dotnet watch` (outubro de 2021), o fluxo de contribuição e a revisão de API no `dotnet/runtime`, a governança e os estatutos da .NET Foundation, a sustentabilidade de mantenedores (Fluent Assertions, AutoMapper, MediatR e Moq) e a declaração da Fundação de 19/08/2026, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 16 em `codigos-fontes/codigo/cap16-hot-reload-em-dias/`, testado com o SDK 10.0.202.
- Vinte e nove fontes conferidas no `referencias.bib` para o capítulo 16 (Blog do .NET, páginas da .NET Foundation, arquivos e issues do GitHub e postagens de mantenedores).
- Termos novos no glossário: Hot Reload e revisão de API.
- Capítulo 17 escrito (O .NET em perspectiva: comparação com JVM, Node, Go e Rust): os cuidados da comparação, cinco critérios (compilação, memória e concorrência, ciclo de versões e compatibilidade, governança e mercado), quadro de cadência e suporte de cada plataforma, dados do Stack Overflow Developer Survey 2026, do TIOBE de dezembro de 2026 e do Octoverse 2026 com os limites de cada um, a separação entre diferença de design e de ecossistema, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 17 em `codigos-fontes/codigo/cap17-janelas-de-suporte-comparadas/`, testado com o SDK 10.0.202.
- Vinte e seis fontes conferidas no `referencias.bib` para o capítulo 17 (documentação oficial do Node, do Go, do Rust, do GraalVM e da Microsoft Build of OpenJDK, e as pesquisas citadas), das quais três repetem as do capítulo 16 para manter os PRs independentes.
- Termos novos no glossário: hipótese de mundo fechado e *edition* (Rust).
- Capítulo 18 escrito (O presente e o futuro: conclusão e questões em aberto): a regra de separar fato, plano declarado e interpretação, o estado do .NET em dezembro de 2026 (.NET 11 STS e .NET 10 LTS, ambos até 14/11/2028, destaques e requisitos de CPU do .NET 11), o roteiro oficial descentralizado, a IA no .NET (Microsoft.Extensions.AI e Microsoft Agent Framework, sem disponibilidade geral confirmada), cinco questões em aberto, as lições da história, leituras e fontes para continuar, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 18 em `codigos-fontes/codigo/cap18-suporte-pelo-indice-oficial/`, testado com o SDK 10.0.202 (lê o índice oficial de versões do `dotnet/core`).
- Cinco fontes conferidas no `referencias.bib` para o capítulo 18 (documentação do Microsoft Learn, roteiro do `dotnet/core` e declaração da .NET Foundation), das quais uma repete a do capítulo 16 para manter os PRs independentes.
- Apêndices A a D escritos: A (linha do tempo de 1991 a 2026, em quatro blocos, com capítulo e fonte de cada data), B (recursos e marcos por versão do .NET Framework, do .NET Core, do .NET Standard e do .NET 5 ao 11, mais marcos por assunto), C (glossário consolidado a partir de `documentacoes/glossario.md`, em ordem alfabética, com os termos dos capítulos 16 e 17) e D (regras de uso das fontes, famílias de fontes, fontes por capítulo e como conferi-las).

## [0.5.0] · Parte IV - 2026-12-15

### Adicionado

- Capítulo 11 escrito (.NET Core 1.0 a 3.1 e a reescrita do ASP.NET): quadro de versões do .NET Core com datas de lançamento e de fim de suporte, a renomeação do ASP.NET 5 e a RC2 (aplicativo web como aplicativo de console, CLI `dotnet`), as razões da reescrita do ASP.NET, a troca do `project.json` pelo `csproj` e pelo MSBuild, os marcos do 2.0 ao 2.2, o desktop no 3.0 e o ASP.NET Core só no .NET Core, o .NET Core diante do .NET Framework, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 11 em `codigos-fontes/codigo/cap11-pipeline-aspnet-core/`, testado com o SDK 10.0.202.
- Vinte fontes conferidas no `referencias.bib` para o capítulo 11 (Blog do .NET e do ASP.NET, Microsoft Learn e o índice de versões do `dotnet/core`).
- Termos novos no glossário: Kestrel, middleware e MSBuild.
- Capítulo 12 escrito (O .NET Standard e a unificação com o .NET 5): o problema das três bibliotecas de classes base, o que é o .NET Standard e suas versões, a decisão de maio de 2019 (".NET Core é o futuro" e a apresentação do .NET 5), a união do CoreCLR e do Mono, o fim do .NET Standard como estratégia (setembro de 2020), o lançamento do .NET 5.0 em 10/11/2020, como escolher o alvo de compilação hoje, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 12 em `codigos-fontes/codigo/cap12-biblioteca-multialvo/`, testado com o SDK 10.0.202 e os runtimes 8.0.15 e 10.0.6.
- Dez fontes conferidas no `referencias.bib` para o capítulo 12 (Blog do .NET e Microsoft Learn), das quais quatro repetem as do capítulo 11 para manter os PRs independentes.
- Termos novos no glossário: .NET Standard, PCL e multitargeting.
- Capítulo 13 escrito (Do .NET 6 ao .NET 10: ciclo anual, LTS e desempenho): quadro de versões do .NET 6 ao .NET 11 com datas de lançamento e de fim de suporte, o ciclo anual e a diferença entre LTS e STS, a mudança do suporte padrão de 18 para 24 meses (setembro de 2025), os marcos de cada versão, o papel das postagens anuais de desempenho, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 13 em `codigos-fontes/codigo/cap13-janelas-de-suporte/`, testado com o SDK 10.0.202.
- Dezoito fontes conferidas no `referencias.bib` para o capítulo 13 (Blog do .NET, Microsoft Learn e o índice de versões do `dotnet/core`), das quais três repetem as dos capítulos 11 e 12 para manter os PRs independentes.
- Termo novo no glossário: PGO dinâmico.
- Capítulo 14 escrito (Runtime e ferramentas modernas: GC, tiered JIT, AOT, SDK, NuGet e dotnet CLI): as gerações do coletor de lixo e a LOH, o GC de estação de trabalho, de servidor e em segundo plano, a evolução do coletor no .NET Core 3.0 e no .NET 9, a compilação em camadas (de opcional no 2.1 a padrão no 3.0), o ReadyToRun, o PGO dinâmico, o Native AOT (versões, tamanhos e limitações), o SDK, a `dotnet` CLI e o NuGet, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 14 em `codigos-fontes/codigo/cap14-gc-e-publicacao-aot/`, testado com o SDK 10.0.202 (execução comum e publicação com `PublishAot`).
- Vinte e uma fontes conferidas no `referencias.bib` para o capítulo 14 (documentação do Microsoft Learn e anúncios do Blog do .NET), das quais nove repetem as dos capítulos 11 e 13 para manter os PRs independentes.
- Termos novos no glossário: compilação em camadas, Native AOT e ReadyToRun.
- Capítulo 15 escrito (Ecossistema: Entity Framework, Blazor, MAUI, Aspire, nuvem e contêineres): a trajetória do Entity Framework (de 2008 ao EF Core 1.0, em 27/06/2016), o Blazor e as formas de hospedagem (da prévia de 2018 aos modos de renderização do .NET 8), o .NET MAUI e a sucessão do Xamarin.Forms (fim do suporte em 01/05/2024), o Aspire (prévia de 2023 e disponibilidade geral em 2024), contêineres e publicação de imagens pelo SDK, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 15 em `codigos-fontes/codigo/cap15-ef-core-sqlite/`, testado com o SDK 10.0.202 e o pacote Microsoft.EntityFrameworkCore.Sqlite 10.0.16.
- Vinte e duas fontes conferidas no `referencias.bib` para o capítulo 15 (Blog do .NET e documentação do Microsoft Learn), das quais três repetem as dos capítulos 11 e 13 para manter os PRs independentes.
- Termos novos no glossário: EF Core, Blazor, .NET MAUI e Aspire.

## [0.4.0] · Parte III - 2026-12-15

### Adicionado

- Capítulo 10 escrito (A virada: .NET Foundation, código aberto, Roslyn e o .NET Core): o que existia antes da abertura (Rotor e a falta de uma licença aprovada), a cronologia de abril de 2014 a junho de 2016, o anúncio de 12/11/2014, as razões dadas pela equipe do .NET, o que é o .NET Core e a fragmentação que ele resolvia, a .NET Foundation e a governança, a licença MIT e a promessa de patentes (com a crítica do ifrOSS), o Roslyn como marco, a reação da comunidade, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 10 em `codigos-fontes/codigo/cap10-roslyn-como-biblioteca/`, testado com o SDK 10.0.202 e o pacote Microsoft.CodeAnalysis.CSharp 5.13.0.
- Nove fontes conferidas no `referencias.bib` para o capítulo 10 (postagens do Blog do .NET de 2014 e 2016, texto de Miguel de Icaza, anúncio da .NET Foundation, página da fundação e análise do ifrOSS).
- Termos novos no glossário: .NET Foundation, CoreCLR e CLA.
- Capítulo 9 escrito (Silverlight, Windows Phone e UWP: becos sem saída e lições): o Silverlight (versões, a mudança de estratégia de 2010 e o fim do suporte em 12/10/2021), o Windows Phone 7 e 8 (do .NET Compact Framework ao CoreCLR), o fim do suporte ao Windows Phone 8.1 e ao Windows 10 Mobile, o WinRT, os aplicativos universais e a UWP (hoje suportada, sem desenvolvimento ativo), a separação entre fato documentado e interpretação, lições de estratégia de plataforma, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 9 em `codigos-fontes/codigo/cap09-monikers-de-plataformas-extintas/`, testado com o SDK 10.0.202 e o pacote NuGet.Frameworks 8.0.1.
- Quinze fontes conferidas no `referencias.bib` para o capítulo 9 (documentação e páginas de ciclo de vida da Microsoft, blogs arquivados e reportagens da imprensa especializada).
- Termos novos no glossário: UWP, Silverlight e moniker.
- Capítulo 8 escrito (Mono, Xamarin e a plataforma fora do Windows, incluindo Unity): o nascimento do Mono (2000 a 2004) e os marcos do projeto, o relato de Miguel de Icaza sobre a origem, o ecossistema do Mono, a criação da Xamarin em 2011, as arquiteturas do Xamarin.Android (JIT) e do Xamarin.iOS (AOT), a aquisição pela Microsoft e os anúncios do Build 2016 (Mono sob a licença MIT e na .NET Foundation), o Mono e o IL2CPP na Unity, o fim do ciclo do Mono (WineHQ e o CoreCLR no .NET MAUI), exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 8 em `codigos-fontes/codigo/cap08-compilacao-em-execucao/`, testado com o SDK 10.0.202 (execução comum e publicação NativeAOT).
- Dezessete fontes conferidas no `referencias.bib` para o capítulo 8 (páginas do projeto Mono, blog de Miguel de Icaza, reportagem de 2011, documentação e blogs da Microsoft e documentação e blog da Unity).
- Termos novos no glossário: Mono, Xamarin e IL2CPP.

## [0.3.0] · Parte II - 2026-12-15

### Adicionado

- Capítulo 7 escrito (Padronização (ECMA/ISO) e a promessa de portabilidade): os padrões ECMA-334 e ECMA-335 e suas contrapartes ISO/IEC, as seis partições da CLI, o histórico de edições, o que os padrões cobrem e o que ficou de fora, padrão e implementação, patentes e a Promessa da Comunidade, a realidade da portabilidade e o Mono, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 7 em `codigos-fontes/codigo/cap07-cabecalho-da-cli/`, testado com o SDK 10.0.202.
- Seis fontes conferidas no `referencias.bib` para o capítulo 7 (páginas da Ecma, promessas de patentes da Microsoft e páginas oficiais do Mono).
- Termos novos no glossário: VES e Promessa da Comunidade.
- Capítulo 6 escrito (As versões 1.0 a 4.8: marcos e decisões de design): quadro de versões do .NET Framework com datas da política de ciclo de vida, numeração do CLR, destaques e decisões de design por versão, execução lado a lado, GAC, camadas e atualizações no lugar, implantação atrelada ao Windows, fim do suporte, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 6 em `codigos-fontes/codigo/cap06-alvo-da-plataforma/`, testado com o SDK 10.0.202.
- Cinco fontes conferidas no `referencias.bib` para o capítulo 6 (documentação do Microsoft Learn sobre versões, novidades, compatibilidade, execução lado a lado e GAC).
- Termos novos no glossário: GAC, nome forte e execução lado a lado.
- Capítulo 5 escrito (A BCL e as camadas de aplicação: WinForms, ASP.NET, ADO.NET, WCF, WPF): a BCL e a evolução das coleções, o ADO.NET e o `DataSet`, o Windows Forms, o WPF e o XAML, o ASP.NET Web Forms e o MVC, os serviços ASMX e o WCF, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 5 em `codigos-fontes/codigo/cap05-colecoes-e-dados/`, testado com o SDK 10.0.202.
- Dezessete fontes conferidas no `referencias.bib` para o capítulo 5 (documentação do Microsoft Learn).
- Termos novos no glossário: ADO.NET, Windows Forms, WPF, XAML, Web Forms, ASP.NET MVC, WCF e ASMX.
- Capítulo 4 escrito (CLR, CIL e JIT: a arquitetura da plataforma): o ciclo do código-fonte à execução, o CLR, a CIL e os metadados, a compilação JIT e o Ngen.exe, o CTS e o CLS, a coleta de lixo em visão geral, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 4 em `codigos-fontes/codigo/cap04-da-fonte-a-execucao/`, testado com o SDK 10.0.202.
- Quatro fontes conferidas no `referencias.bib` para o capítulo 4 (documentação do Microsoft Learn sobre execução gerenciada, CTS, CLS e coleta de lixo).
- Termos novos no glossário: código gerenciado, metadados e Ngen.

## [0.2.0] · Parte I - 2026-12-14

### Adicionado

- Capítulo 3 escrito (Do projeto interno à Microsoft .NET: nascimento, nomes de código e lançamento de 2002): anúncio da plataforma ".NET" em 22/06/2000 e o nome de trabalho NGWS, cronologia pública de 2000 a 2002 (C#, PDC 2000, Beta 1, ECMA, lançamento), os sentidos do nome, os betas, as promessas do lançamento, a primeira recepção documentada, exemplos, resumo, exercícios e gabarito.
- Oito fontes conferidas no `referencias.bib` para o capítulo 3 (comunicados de imprensa da Microsoft de 2000 e 2001, editorial da MSDN Magazine, reportagem da imprensa especializada e blog do .NET).
- Termos novos no glossário: NGWS, ECMA e PDC.
- Capítulo 2 escrito (O mundo pré-.NET: COM, Visual Basic, MFC, Java e a disputa com a Sun): panorama de desenvolvimento para Windows antes do .NET, conflitos de DLL, cronologia da licença do Java e do processo da Sun, objetivos declarados do .NET Framework, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 2 em `codigos-fontes/codigo/cap02-identidade-do-assembly/`, testado com o SDK 10.0.202.
- Onze fontes conferidas no `referencias.bib` para o capítulo 2 (documentação do Microsoft Learn, blogs oficiais da Microsoft e comunicados de imprensa de 1998 e 2001).
- Termos novos no glossário: COM, DLL, MFC, ASP clássico e assembly.
- Capítulo 1 escrito (Introdução: o que é o .NET e como ler este livro): sentidos da palavra ".NET", contexto do lançamento de 2002, quadro de versões, divisão com o volume 1 (C#), mapa do livro, convenções, exemplos, resumo, exercícios e gabarito.
- Exemplo de código do capítulo 1 em `codigos-fontes/codigo/cap01-versao-da-plataforma/`, testado com o SDK 10.0.202.
- Sete fontes conferidas no `referencias.bib` (documentação do Microsoft Learn, política de suporte do .NET, ciclo de vida do .NET Framework e comunicado de imprensa do lançamento de 2002).
- Termos novos no glossário: runtime, STS, CLI, .NET Framework, .NET Core e .NET.
- Resíduos de saída de compilação (`bin/` e `obj/`) no `.gitignore`.
- Apêndices A a D (linha do tempo, recursos por versão, glossário e fontes) no sumário, com os arquivos em `codigos-fontes/apendices/` registrados no `_quarto.yml`.

### Alterado

- Workflows do livro na versão 2 do repositório central: o `livro` gera o EPUB e o PDF em cada PR, o `publicar` cria a tag e o release com os dois arquivos depois do merge na `main`, e o `changelog` chama o modelo compartilhado.

## [0.1.0] · Estrutura inicial - 2026-12-14

### Adicionado

- Estrutura inicial do repositório: README, CLAUDE.md, licença, guias de contribuição, conduta, segurança, suporte e governança, modelos de issue e de PR, e proteção local da `main`.
- Título do livro e posição na série (Biblioteca de Computação › Ciência da Computação › Histórias da Computação, volume 2) nos metadados do Quarto e no README.
- Sumário aprovado do livro (18 capítulos em cinco partes), com objetivos de aprendizagem, estimativa de páginas e cronograma, em `documentacoes/sumario.md`.
- Arquivos `.qmd` dos 18 capítulos com o esqueleto padrão e os objetivos, e a lista de capítulos no `_quarto.yml` organizada por partes.
- Glossário inicial com os termos centrais da plataforma (CLR, CIL, JIT, BCL, CTS, CLS, AOT, GC, LTS, SDK, NuGet e Roslyn).
- Lista de fontes a pesquisar em `documentacoes/fontes-a-pesquisar.md`.
- Comandos de compilação, pré-visualização e validação do EPUB no CLAUDE.md.
- ROADMAP preenchido com as milestones até a v1.0.0.

