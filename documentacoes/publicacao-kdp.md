# Publicação na Amazon KDP

Dados que vão ao painel da KDP. A versão 1.3.0 · Rascunho na KDP (a tarefa #28 já salvou o primeiro rascunho) deixa o livro como **rascunho** no painel, sem enviá-lo para a revisão da Amazon; a publicação em produção é a tarefa #188, na versão 1.4.0. As regras abaixo foram lidas nas páginas de ajuda da KDP em 16/12/2026; antes de enviar, conferir de novo no painel, porque a KDP muda as regras.

## Regras vigentes lidas

- **Título e subtítulo:** juntos, menos de 200 caracteres; só o título que está na capa; a KDP também recomenda títulos curtos, de até cerca de 60 caracteres ([metadados](https://kdp.amazon.com/en_US/help/topic/G201097560), [palavras-chave](https://kdp.amazon.com/en_US/help/topic/G201298500)). Título, subtítulo e autor principal não mudam depois da publicação.
- **Palavras-chave:** até sete, de duas a três palavras cada, segundo a recomendação da KDP ([palavras-chave](https://kdp.amazon.com/en_US/help/topic/G201298500)); as sete do painel passam disso (seção "Palavras-chave"); não repetir o título, o autor nem o nome de categoria. Podem ser trocadas depois.
- **Categorias:** até três, conforme o conteúdo e o público; podem ser trocadas depois ([categorias](https://kdp.amazon.com/en_US/help/topic/G200652170), [metadados](https://kdp.amazon.com/en_US/help/topic/G201097560)).
- **Capa:** JPEG ou TIFF, 1600 x 2560 px, RGB, menos de 50 MB ([critérios da capa](https://kdp.amazon.com/en_US/help/topic/G200645690)).
- **Royalties:** 35% ou 70% do preço sem impostos; no 70%, desconta-se o custo de entrega (em média US$ 0,06 por unidade, mas varia com o tamanho do arquivo; o EPUB de 17/12/2026, com as 28 figuras em PNG na largura do SVG (1x), tem cerca de 4,9 MB, e o painel mostra 3,22 MB depois da conversão da KDP (17/12/2026); com o dobro da largura (2x) tinha 7,6 MB, e antes das figuras, 0,68 MB; o custo de entrega sobe com o tamanho e deve ser conferido no painel). Nas vendas a clientes do Brasil, do Japão, do México e da Índia, o 70% exige que o livro esteja no KDP Select ([royalties](https://kdp.amazon.com/en_US/help/topic/G200644210), [preços](https://kdp.amazon.com/en_US/help/topic/G200634560)).
- **KDP Select:** o livro fica exclusivo na Amazon por períodos de 90 dias; a inscrição renova a cada 90 dias, a menos que se desmarque antes da renovação, e o cancelamento direto vale nos três primeiros dias do período (depois, falar com a KDP); a inscrição inclui o livro no Kindle Unlimited ([KDP Select](https://kdp.amazon.com/en_US/help/topic/G200798990), [inscrição](https://kdp.amazon.com/en_US/help/topic/GD9PMU58BV24QFZ7), [cancelamento](https://kdp.amazon.com/en_US/help/topic/GBJCKVEPSBYVRQBC)).
- **Preço na Amazon.com.br (reais; [preços](https://kdp.amazon.com/en_US/help/topic/G200634560)):** com 35%, de R$ 1,99 a R$ 400,00 para arquivos de menos de 3 MB e de R$ 3,99 para arquivos de 3 a 10 MB (o EPUB convertido, de 3,22 MB no painel, está nessa segunda faixa); com 70%, a ajuda da KDP dá de R$ 5,99 a R$ 31,99, mas o painel mostra a mesma faixa dos dois planos, de R$ 3,99 a R$ 400,00 (17/12/2026); vale o que o painel mostra.
- **Conteúdo gerado por IA:** a KDP exige informar texto, imagens (incluindo a capa) e traduções "gerados por IA", isto é, criados por uma ferramenta de IA, mesmo com edição substancial depois. Texto que a pessoa criou e só melhorou com IA é "assistido por IA" e não precisa ser informado ([diretrizes de conteúdo](https://kdp.amazon.com/en_US/help/topic/G200672390)).

## Metadados

| Campo | Valor |
| --- | --- |
| Título | A História do .NET |
| Subtítulo | da Origem ao Presente |
| Série e volume | Histórias da Computação, volume 2 (detalhes na seção "Série") |
| Autor | Daniel Dantas |
| Idioma | Português (Brasil) |
| Edição | 1ª edição |
| Capa | `codigos-fontes/capa/volume-2/capa.jpg` |
| Arquivo | EPUB gerado por `quarto render --to epub` |

Título e subtítulo são os da capa ("A História do .NET" e "da Origem ao Presente"), porque a KDP exige que a capa e os metadados coincidam; juntos têm 39 caracteres. O título do `_quarto.yml` ("A História do .NET: da Origem ao Presente") e o subtítulo longo dele ("Origens, versões, decisões de design, ecossistema e pessoas") ficam só no livro; o subtítulo longo pode entrar na descrição.

## Descrição da página

Texto a colar no painel, revisado em 22/12/2026 (2629 caracteres; o painel mostra o limite de 4.000). Os títulos das seções ("O que você vai encontrar", "O que o livro faz de diferente" e "Para quem é") vão em negrito pela barra de formatação do campo. O subtítulo longo do livro não entrou na descrição.

> Quem programa em .NET usa, todo dia, decisões que alguém tomou há mais de vinte anos: o código que vira uma linguagem intermediária, o coletor de lixo que libera a memória, a biblioteca de classes que já vem pronta. Raramente se pergunta por que o .NET é assim. Este livro faz essa pergunta e responde a ela com fontes, do mundo que existia antes da plataforma até o presente.
>
> O que você vai encontrar
>
> Parte I, Antes do .NET. O mundo de COM, Visual Basic, MFC e Java, a disputa com a Sun e o nascimento do .NET: nomes de código, o anúncio de 2000 e o lançamento de 2002.
>
> Parte II, .NET Framework. A arquitetura (CLR, CIL e JIT), a biblioteca de classes e as camadas de aplicação (Windows Forms, ASP.NET, ADO.NET, WCF e WPF), as versões 1.0 a 4.8 e a padronização na Ecma e na ISO, com a promessa de portabilidade.
>
> Parte III, Alternativas e a virada aberta. O Mono, o Xamarin e o Unity, o fim do Silverlight, do Windows Phone e da UWP, e a virada de 2014: a .NET Foundation, o código aberto, o Roslyn e o .NET Core.
>
> Parte IV, .NET moderno. O .NET Core 1.0 a 3.1, o .NET Standard e a unificação no .NET 5, o ciclo anual de versões até o .NET 11, com o ciclo de suporte de longo prazo (LTS) e de prazo padrão (STS), o ambiente de execução (runtime) e as ferramentas atuais (coletor de lixo, compilação em camadas, compilação AOT, SDK, NuGet e a dotnet CLI) e o ecossistema: Entity Framework, Blazor, MAUI, Aspire, nuvem e contêineres.
>
> Parte V, Pessoas, impacto e futuro. A cultura da comunidade, do tempo da Microsoft fechada ao código aberto; a comparação com a JVM, o Node, o Go e o Rust; e as questões que seguem em aberto.
>
> Quatro apêndices reúnem a linha do tempo, os recursos por versão, o glossário e a lista de fontes, para consulta rápida.
>
> O que o livro faz de diferente
>
> As datas, os números e as afirmações sobre o que aconteceu vêm de fontes citadas no próprio texto. Onde nenhuma fonte documenta algo, o livro diz que há uma lacuna em vez de preencher o vazio, e a interpretação vem sempre avisada. O que as pessoas pensavam ou queriam só aparece quando elas mesmas o disseram em público.
>
> São 18 capítulos, todos com objetivos, resumo e exercícios com gabarito, e os exemplos de código foram executados. Diagramas e gráficos próprios, 28 ao todo, mostram as camadas, as linhas do tempo e os ciclos de suporte.
>
> Para quem é
>
> Para quem programa em .NET e quer saber por que a plataforma é como é, e para quem estuda ou ensina computação e procura uma narrativa com fontes. O livro conta a história da plataforma; não ensina a programar.
>
> Este é o volume 2 da saga Histórias da Computação. O volume 1 é sobre o C#.

Envelhece com o tempo: a contagem de 28 figuras (confere com `codigos-fontes/figuras/`, 28 SVG em 16 capítulos), que também aparece nos metadados e na seção "Direitos, citações e imagens". Nesse caso, atualizar o texto no painel e aqui.

## Série

Configuração no painel, em Biblioteca, "Criar série" (17/12/2026):

| Campo | Valor |
| --- | --- |
| Idioma | Português (Brasil) |
| Nome da série | Histórias da Computação |
| Ordem de leitura | Ordenada (mostra o número junto ao título, como o "Vol. 2" da capa) |
| Imagem da série | Automática, a partir das capas |
| Relação do livro com a série | Conteúdo principal |
| Número do livro | 2 |

Descrição da série (uma só para os dois volumes, com o resumo de cada um; 1.856 caracteres, e o painel mostra o limite de 4.000). Os três títulos ("O que a saga faz de diferente", "Os volumes" e "Para quem é") vão em negrito se o campo da série oferecer formatação; se não oferecer, ficam como linhas soltas, e vale conferir na tela.

> Histórias da Computação é uma saga que conta de onde vêm as linguagens e as plataformas de que quem programa depende todo dia. Em vez de ensinar a usar uma tecnologia, a saga pergunta por que ela é como é: quem tomou as decisões, em que contexto, o que existia antes e o que mudou depois.
>
> O que a saga faz de diferente
>
> As datas, os números e as afirmações sobre o que aconteceu vêm de fontes citadas no próprio texto. Quando nenhuma fonte documenta algo, o texto diz que há uma lacuna em vez de preencher o vazio, e quando interpreta, avisa que é interpretação. O que as pessoas pensavam ou queriam só aparece quando elas mesmas o disseram em público.
>
> Cada capítulo abre com objetivos, fecha com um resumo e traz exercícios com gabarito, e os exemplos de código foram executados. A linha do tempo, o glossário e a lista de fontes ficam reunidos nos apêndices, para consulta rápida.
>
> Os volumes
>
> Volume 1: A História do C#, da Origem ao Presente. Conta o mundo anterior à linguagem (C, C++, Java, Delphi e a disputa com a Sun), o projeto COOL e o C# 1.0, o amadurecimento do C# 2.0 ao 5.0, o Roslyn e o design em aberto, o C# moderno até o C# 15, e as ferramentas, as pessoas e a comparação com Java, Kotlin, TypeScript e Rust.
>
> Volume 2: A História do .NET, da Origem ao Presente. Conta o mundo anterior à plataforma (COM, Visual Basic e a disputa com a Sun), o lançamento em 2002, o .NET Framework, o Mono, o Xamarin e o Unity, a abertura do código em 2014, o .NET Core, o .NET Standard e a unificação no .NET 5, o ciclo anual de versões, as pessoas e a comunidade, e a comparação com a JVM, o Node, o Go e o Rust.
>
> Para quem é
>
> Para quem programa e quer entender a história por trás das ferramentas que usa, e para quem estuda ou ensina computação e precisa de uma narrativa com fontes. A saga conta a história das tecnologias; não ensina a programar.

O texto é o mesmo do `publicacao-kdp.md` do volume 1: quem mudar um muda o outro. Acrescentar o livro do volume 1 à série quando ele estiver no painel.

## Palavras-chave (decididas no painel, 17/12/2026)

As sete palavras-chave colocadas no painel, na ordem do painel ([palavras-chave](https://kdp.amazon.com/en_US/help/topic/G201298500)):

1. história da tecnologia
2. história do software
3. .NET Core e .NET 5
4. ambiente de execução CLR
5. compilação JIT
6. Mono Xamarin Unity
7. ciclo de suporte LTS

Várias passam de três palavras, acima da recomendação da KDP; o painel as aceitou. Podem ser trocadas depois da publicação.

## Categorias (decididas no painel, 17/12/2026)

Os três caminhos do painel, depois de a loja principal passar a ser a Amazon.com.br ([categorias](https://kdp.amazon.com/en_US/help/topic/G200652170)). Os que o painel tinha com a Amazon.com (Programação da Microsoft; Idiomas e Ferramentas › C#; Ciência da computação › Engenharia de Software › Sistemas de Informação) não existem na Amazon.com.br, e o painel passou o livro para estes:

1. Livros Kindle › Computação, Informática e Mídias Digitais › Ciência da computação
2. Livros Kindle › Computação, Informática e Mídias Digitais › Internet e Web
3. Livros Kindle › Computação, Informática e Mídias Digitais › Programação e desenvolvimento de software

Podem ser trocadas depois da publicação.

## Direitos, citações e imagens (conferido em 16/12/2026)

| Item | Resultado |
| --- | --- |
| Texto | Criado com uma ferramenta de IA sob a direção do autor, e declarado como gerado por IA; a `LICENSE` do repositório reserva todos os direitos a Daniel Dantas |
| Figuras e imagens no miolo | Diagramas e gráficos próprios em `codigos-fontes/figuras/` (28 figuras em 16 capítulos), desenhados em SVG, sem fotografia nem imagem de terceiros, criados com uma ferramenta de IA sob a direção do autor e declarados como gerados por IA |
| Capa | Criada a partir de um modelo próprio em SVG (programa em CIL em índigo e lilás, ADR003), sem fotografia, ilustração nem logotipo de terceiros; não usa o logotipo do .NET |
| Fontes da capa | Source Serif 4, Inter e JetBrains Mono, licença SIL OFL 1.1, que permite o uso comercial; os arquivos de licença estão em `codigos-fontes/capa/fontes/` |
| Citações literais | 317 trechos entre aspas, nenhum com mais de 19 palavras; os mais longos trazem a referência (por exemplo `[@msl-novidades-framework]`) |
| Código de exemplo | Escrito para o livro e guardado em `codigos-fontes/codigo/`; não copia trechos de terceiros |
| Nomes de produtos e empresas | Citados pelo nome, sem uso de marca, logotipo ou aparência de produto oficial |
| Declaração de IA | Texto, capa e figuras do miolo (diagramas e gráficos) declarados como gerados por IA (decisão de 16/12/2026, que cobre os diagramas; os gráficos foram incluídos em 17/12/2026; as respostas dadas no painel estão na tabela de decisões) |

Ficou sem conferir: o código de exemplo contra licenças de terceiros trecho a trecho, e a leitura das 317 citações uma a uma contra as fontes; a leitura final do livro (#85) cobre as duas.

## Página do autor

**Biografia**

Daniel Dantas é analista e desenvolvedor de sistemas, com mais de dez anos de experiência em desenvolvimento de software e foco em back-end com C#, .NET e ASP.NET Core. Atua no Departamento Nacional do Senac (Senac DN). Ao longo da carreira, trabalhou com APIs em ASP.NET Core, interfaces em Angular e TypeScript, bancos de dados relacionais e não relacionais (SQL Server, MySQL e MongoDB), contêineres com Docker e serviços em nuvem (AWS e Azure), em equipes que usavam Scrum e também processos tradicionais.

É graduado em Análise e Desenvolvimento de Sistemas pelo Senac RJ e mestrando em Sistemas e Computação no Instituto Militar de Engenharia (IME), na linha de Engenharia de Software. Tem pós-graduações lato sensu pela XP Educação, em Inteligência Artificial Aplicada e em Arquitetura de Software e Soluções, e pela Anhanguera, em Engenharia de Software, em Docência em Sistemas de Informação e em Matemática Orientada à Computação Aplicada.

Escreve artigos técnicos no Medium sobre desenvolvimento de software, arquitetura e boas práticas. É apaixonado pela família da linguagem C, do C e do C++ ao C#, e estuda estruturas de dados em livros acadêmicos, aplicando os conceitos em C. É o autor da saga *Histórias da Computação*, que conta de onde vêm as linguagens e as plataformas de que a gente depende todo dia. Este livro é o volume 2, sobre o .NET; o volume 1 é sobre o C#.

**Por que escrevi este livro**

Escrevi este livro porque amo o .NET e todo o universo que vem do C, do C++ e do C#. Desde que comecei a programar, fiquei fascinado por essa família de linguagens: o C pela clareza com que mostra como o computador funciona, o C++ pelo que acrescentou e o C# pela plataforma que ele ajudou a criar.

Usando o .NET todos os dias, percebi que a maioria das pessoas que programa nele sabe usar a plataforma, mas raramente sabe por que ela é como é: por que existe um ambiente de execução, por que há tantas versões e nomes, por que o código se abriu em 2014. Quis entender isso e contar essa história com fontes, citando as fontes, para que o leitor saiba o que está documentado, o que é lacuna e o que é interpretação.

Também escrevo porque acredito em compartilhar o que aprendo. Já escrevo artigos técnicos, estudo em um mestrado de Engenharia de Software e fiz uma pós em Docência, e este livro junta essas três coisas: pesquisa, ensino e a paixão pela plataforma. Ele é o volume 2 da saga *Histórias da Computação*; o volume 1 é sobre o C#.

**Links:** GitHub (https://github.com/danieldantasdev), Medium (https://danieldantasdev.medium.com) e LinkedIn (https://www.linkedin.com/in/danieldantasdev/), a escolher no painel. Antes de publicar, pôr o link do volume 1.

**No livro:** o prefácio traz o motivo e a seção "Sobre o autor" traz uma versão curta desta biografia (sem a lista de tecnologias e sem a frase sobre estruturas de dados); o texto do livro é o vigente. Desde a tarefa #307, a seção termina com "Onde me encontrar" (e-mail, LinkedIn, GitHub e Medium). **Origem dos fatos:** o currículo de abril de 2025 e o LinkedIn, passados pelo Daniel em 16/12/2026; "mais de dez anos", a Engenharia de Software concluída e o Senac DN foram ditos por ele. **Redação do assistente, aprovada em 16/12/2026:** "Desde que comecei a programar, fiquei fascinado", "o C pela clareza com que mostra como o computador funciona", "o C++ pelo que acrescentou" e "Usando o .NET todos os dias, percebi". **A conferir:** o limite de caracteres da biografia no painel; se passar, cortar a lista de pós-graduações.

## Rascunho da v1.3.0 (19/12/2026)

Segundo rascunho no painel, tarefa #217, com o livro depois do alinhamento com o volume 1. O EPUB foi gerado de `chore/atualiza-rascunho-na-kdp/217` (4,7 MB, sem a capa dentro) e validado no Kindle Previewer 4.0.6, na linha de comando: 0 erros e 0 problemas de qualidade, com o aviso esperado "Cover not specified", porque a capa vai à parte.

| Item | Resultado |
| --- | --- |
| Conversão da KDP | Converteu o EPUB sem erro (informado pelo Daniel em 19/12/2026) |
| Tamanho depois da conversão | Informado como adequado pelo Daniel, sem o valor anotado; o de 17/12/2026 era 3,22 MB |
| Prévia e capa | Conferidas no painel em 19/12/2026, sem problema, com a capa anterior (degradê índigo com a linha do tempo). A capa de código real (20/12/2026, ADR003) ainda não foi reenviada: reenviar o `capa.jpg` novo ao rascunho e conferir a miniatura antes da #188 |
| Metadados, descrição, palavras-chave, categorias, preço, KDP Select, DRM e declaração de IA | Conferidos contra este documento, sem diferença |
| Envio para revisão | Não enviado; o livro segue como rascunho |

Mudanças no livro desde o rascunho de 18/12/2026: o conteúdo de TPL, DLR e do CLR dos genéricos nos capítulos 4, 5 e 6 (tarefa #200), o verbete "Heap" no apêndice C, as entradas repetidas do `referencias.bib` unificadas (324 entradas), e, nos capítulos, siglas expandidas, frases de tempo relativo com ano, traduções sem aspas e parágrafos com no máximo três chaves de citação, sem mudar o que o texto afirma. As 28 figuras e a descrição da página não mudaram.

## Conferência no Kindle Previewer (22/12/2026)

Tarefa #299, com o EPUB gerado depois da releitura final (#298), no Kindle Previewer 4.0.6.

| Item | Resultado |
| --- | --- |
| Conversão, pela linha de comando | Sucesso, 0 erros e 0 problemas de qualidade, com o aviso esperado "Cover not specified" |
| Sumário e figuras | Os 379 links do sumário levam a um destino que existe e as 28 figuras carregam (conferido nos arquivos do EPUB) |
| Celular, tela grande e modo escuro | Tudo legível, incluindo código, tabelas e figuras (informado pelo Daniel em 22/12/2026) |
| Capa | O `capa.jpg` (1600 px de largura) não mostra corte; a miniatura só se confere no painel, depois do reenvio |

Nada a corrigir.

Depois disso, a tarefa #303 pôs as figuras do EPUB na largura da tela (numa de 375 px, de 251 ou 305 px para 359 px). O EPUB novo converteu com 0 erros e 0 problemas de qualidade, e o Daniel conferiu as figuras no Kindle Previewer em 22/12/2026: ficaram boas.

## Roteiro de envio no painel da KDP

Passos que cabem ao Daniel, na ordem; a ordem dos campos no painel não foi verificada. Os valores a colar estão nas seções acima; o que depende do painel fica marcado.

**Antes de abrir o painel**

1. Gerar o EPUB final (`cd codigos-fontes && quarto render --to epub`); o arquivo sai em `codigos-fontes/_book/`. Em 17/12/2026 ele tem cerca de 4,9 MB, e em 19/12/2026, 4,7 MB (4.722.491 bytes). O PDF não vai para o painel; o workflow `publicar` o gera e o anexa ao release. Enviar sempre o EPUB de `codigos-fontes/_book/`, nunca o de `_book/com-capa/` nem o `-com-capa.epub` da release.
2. Abrir o EPUB no Kindle Previewer e corrigir os avisos. Olhar o texto das figuras mais densas (`mapa-das-cinco-partes` e as figuras `linha-do-tempo-*`), porque os PNGs estão em 1x; se ficarem borrados, uma hipótese é 1,5x, que ainda precisa ser medida (tamanho do EPUB e custo de entrega).
3. Terminar a leitura final do livro (#85).
4. Reconfirmar, contra as fontes `so-2026-metodologia` e `so-2026-linguagens` do `referencias.bib`, os números do Stack Overflow no capítulo 17.

**No painel (Kindle eBook)**

1. Criar a série (seção "Série"), se ainda não existir. Detalhes: título, subtítulo, série e volume (conteúdo principal, número 2), autor, idioma, edição, descrição, direitos de publicação, palavras-chave e as categorias (seções "Palavras-chave" e "Categorias").
2. Declaração de IA: feita em 17/12/2026, com as respostas da tabela de decisões (textos e imagens, ferramenta Claude; traduções, nenhuma). A capa conta como imagem.
3. Conteúdo: marcar **com DRM** (gestão de direitos digitais, decidido em 17/12/2026; a KDP pergunta no painel, e o Daniel confere na tela se a escolha pode ser desfeita depois da publicação, porque a regra não foi lida); enviar o EPUB, que não leva a capa dentro, e a capa `codigos-fontes/capa/volume-2/capa.jpg` à parte, na etapa de capa; sem ISBN.
4. Prévia: conferir no visualizador do painel.
5. Na aba Detalhes, pôr a loja principal na Amazon.com.br (o painel vem com a Amazon.com, em dólar, o preço das outras lojas parte da principal, e trocar a principal pede confirmar de novo o preço sugerido). Na aba de preço: territórios "Todos os territórios (direitos globais)", inscrição no KDP Select marcada, royalties de 70% e R$ 31,99 na Amazon.com.br (acima disso a taxa da loja cai para 35%); conferir no painel o custo de entrega do EPUB (3,22 MB depois da conversão) e os preços das outras lojas.
6. Salvar como rascunho e **não enviar** para revisão: a v1.3.0 termina com o rascunho completo (decidido em 18/12/2026). Sem pré-venda: a publicação, quando vier (tarefa #188), é imediata depois da revisão da KDP.

**Fechar a versão 1.3.0 (rascunho)**

1. Conferir no painel que o rascunho está completo e que nada foi enviado para revisão.
2. Abrir o PR que fecha a #217 (`Closes #217`; a #28 já foi fechada e a branch nasce de `gh issue develop`). Antes de mesclá-lo, a skill `github-mesclar-pr` fecha a versão na branch com `changelog-versao --fechar v1.3.0 --tema "Rascunho na KDP"`; ao mesclá-lo, a skill `github-mesclar-pr` fecha a versão com `changelog-versao --fechar v1.3.0 --tema "Rascunho na KDP"`, o workflow `publicar` cria a tag, o release e anexa o EPUB e o PDF. O release da v1.3.0 não significa livro à venda.

**Depois da publicação (v1.4.0, tarefa #188)**

1. Conferir a página no ar e anotar o link e o ASIN.
2. Anotar o link e o ASIN no `README.md` e no `CHANGELOG.md`, no mesmo PR que fecha a #188, para não precisar de outro depois do merge.
3. Ao mesclar o PR que fecha a #188, a skill `github-mesclar-pr` fecha a versão com `changelog-versao --fechar v1.4.0 --tema "Publicação em produção"`; depois do merge, o workflow `publicar` cria a tag e o release.
4. Seguir o [plano de lançamento](plano-de-lancamento.md): LinkedIn, Medium e GitHub.

## Decisões do Daniel

| Decisão | Situação |
| --- | --- |
| Loja principal | **Decidido (17/12/2026): Amazon.com.br.** O painel vinha com a Amazon.com (dólar, faixa de US$ 2,99 a US$ 12,99); o preço sugerido parte da loja principal, e com a Amazon.com.br o preço entra direto em reais. As outras lojas partem do preço da principal, e trocar a principal pede confirmar de novo o preço sugerido |
| Territórios | **Decidido (17/12/2026): todos os territórios (direitos globais)**; os direitos de publicação estão no quadro "Direitos, citações e imagens" |
| Participação no KDP Select | **Decidido (16/12/2026): sim.** É a condição para o 70% nas vendas no Brasil; custa 90 dias de exclusividade do e-book na Amazon, renovada a cada 90 dias, e o livro entra no Kindle Unlimited |
| Royalties | **Decidido (16/12/2026): 70%**, com o livro no KDP Select. Na Amazon.com.br o 70% exige também o preço dentro da faixa do plano (até R$ 31,99, conferido no painel em 18/12/2026); a entrega custa R$ 0,30 por MB (cerca de R$ 0,97 com 3,22 MB) |
| Preço | **Decidido (18/12/2026): R$ 31,99** na Amazon.com.br. Com R$ 34,90 (decidido em 17/12/2026) a coluna "Taxa" da loja ficava em 35% (R$ 12,22 por venda), porque o plano de 70% na Amazon.com.br só vale até R$ 31,99 segundo a página de ajuda de preços da KDP; com R$ 31,99 o painel mostrou 70% (testado em 18/12/2026). O teto pode ter subido na ampliação de julho de 2026, e o valor acima de R$ 31,99 não foi testado. Histórico: R$ 34,90 em 17/12/2026 (era R$ 24,90, decidido em 16/12/2026; subiu por ser um livro denso, de nicho, e porque o preço pode ser trocado depois no painel), dentro da faixa que o painel mostra para a Amazon.com.br, de R$ 3,99 a R$ 400,00, igual nos planos de 35% e de 70% (17/12/2026) |
| Declaração de IA | **Decidido (16/12/2026): declarar** texto, capa e figuras do miolo (diagramas e gráficos) como gerados por IA, porque o texto, a capa e as figuras foram criados com uma ferramenta de IA. **Respostas dadas no painel (17/12/2026):** usou IA, sim; textos, "Algumas seções, com edição extensa", ferramenta Claude; imagens, "Muitas imagens geradas por IA, com pouca ou nenhuma edição", ferramenta Claude; traduções, nenhuma |
| DRM | **Decidido (17/12/2026): com DRM** (gestão de direitos digitais), para proteger as vendas do e-book; a escolha é feita no painel ao enviar o arquivo, e o Daniel confere na tela se ela pode ser desfeita depois da publicação, porque a regra da KDP não foi lida |
| ISBN | Sem ISBN no e-book; a KDP atribui o ASIN. O ISBN só entra se houver impresso |
| Título e subtítulo | **Decidido (16/12/2026):** "A História do .NET" e "da Origem ao Presente" |
| Volume 1 | **Decidido (22/12/2026):** o volume 1 sai primeiro, e os textos o citam sem dizer se já foi publicado (substitui a decisão de 16/12/2026) |
| Canais de divulgação | **Decidido (16/12/2026):** LinkedIn, Medium e GitHub; anúncio pago só como teste opcional |
| Série | **Decidido (17/12/2026):** "Histórias da Computação", ordenada, o volume 2 como conteúdo principal e número 2, com descrição própria (seção "Série"). **No rascunho de 18/12/2026 o painel mostra o número 1**, porque o volume 1 ainda não foi criado lá; ao criar o rascunho do C#, reordenar a série para o C# ficar como volume 1 e o .NET como volume 2 |
| Texto da página do autor | **Decidido (16/12/2026):** texto abaixo, aprovado pelo Daniel |
| Categorias | **Decidido (17/12/2026):** os três caminhos da seção "Categorias" (Ciência da computação, Internet e Web, e Programação e desenvolvimento de software), que o painel passou a mostrar com a loja principal na Amazon.com.br; substituem os três temas decididos em 16/12/2026 (programação, desenvolvimento de software e história da computação) |
| Rascunho na v1.3.0 | **Decidido (18/12/2026):** a versão do rascunho (tarefa #28; era a v1.1.0 e passou a ser a v1.3.0 em 19/12/2026) termina com o livro completo como rascunho no painel da KDP, sem enviar para revisão, porque o autor quer fechar pendências e fazer validações antes de publicar. A publicação em produção é a tarefa #188, na milestone `v1.4.0 · Publicação em produção`. O ASIN do rascunho pode mudar, então só o da publicação vai para o `README.md` |
| Capa no EPUB | **Decidido (17/12/2026, tarefa #173):** o EPUB sai sem a capa dentro (`epub-cover-image` fora do `_quarto.yml`), porque a KDP não converte o arquivo com ela e converte o mesmo arquivo sem ela; a capa do e-book é o `capa.jpg` enviado à parte no painel. **Só o EPUB sem capa vai à KDP.** Para ler com a capa, o comando `quarto render --to epub -M epub-cover-image:capa/volume-2/capa.jpg --output-dir _book/com-capa` (tarefas #253 e #255) gera um segundo EPUB, com o mesmo nome do primeiro e só a pasta `_book/com-capa/` para distingui-lo: ele é só para leitura e nunca é enviado ao painel. Na release (e no CI de cada PR), a entrada `capa-do-epub` do modelo central (v2.13.0; tarefa #262) gera esse EPUB com `-com-capa` antes de `.epub` e o anexa ao lado do EPUB da KDP, que não muda: ao baixar da release, enviar o arquivo sem `-com-capa` no nome. No CI de um PR o arquivo fica só no artefato `livro`, e nenhuma release o recebe. Isolado enviando ao painel o EPUB de cada commit: o de `d1c7a42` (sem capa) converte, o de `1befc0d` (com capa) e todos os seguintes falham |
| Capa no PDF | **Decidido (20/12/2026, tarefa #241):** o PDF abre com a capa do volume em página inteira, antes da folha de rosto (`\AtBeginDocument` no `include-in-header` do `_quarto.yml`, com a capa centrada por `tikz` e ajustada pela altura da página sobre o fundo `#1A0F3D`; o `include-before-body` do Quarto a poria depois da folha de rosto). O A5 é mais largo que a capa, e por isso sobram faixas de cerca de 17 mm nas laterais, na cor do fundo; ajustar pela largura cortaria o texto do topo e do rodapé. O PDF é só o anexo do release: a capa da KDP continua sendo o `capa.jpg` enviado à parte, e o EPUB segue sem a capa dentro. O PDF fica com uma página a mais que antes, e as demais são iguais, com a mesma numeração |
| Pré-venda e lançamento | **Decidido (16/12/2026):** sem pré-venda; a data depende do fim da leitura final (#85) e do prazo de revisão da KDP |
| Plano de lançamento | Rascunhado em [plano-de-lancamento.md](plano-de-lancamento.md); canais e anúncio decididos; promoções depois do lançamento |
