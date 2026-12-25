# Sumário

Sumário aprovado pelo Daniel em 14/12/2026 e atualizado em 25/12/2026, depois da leitura do livro inteiro (tarefa #331): o título, os objetivos e os tópicos de cada capítulo são os que o texto entrega (os tópicos são os títulos das seções), e as marcas de conferência pendente dos objetivos e dos tópicos saíram, porque as datas, as versões e os nomes foram conferidos em fonte na escrita. As datas de escrita e as estimativas de páginas são as do plano original. A divisão com *A História do C#* é: aquele livro trata da linguagem C# (compilador, processo de design aberto, versões e pessoas da linguagem); este volume trata da plataforma, do runtime e do ecossistema, e só resume o que aquele livro já cobre, com remissão.

Padrão por capítulo: objetivos, conteúdo, exemplos, resumo, exercícios. O livro traz linha do tempo e quadro de versões. Código só onde ajuda, testado, com a versão indicada.

Estimativa total: 440 páginas de capítulos (a estimativa original de ~480 páginas incluía elementos pré e pós-textuais, a confirmar).

## Milestones

| Milestone | Parte | Mês | Páginas |
| --- | --- | --- | --- |
| v0.2.0 · Parte I | I. Antes do .NET | janeiro de 2027 | ~60 |
| v0.3.0 · Parte II | II. .NET Framework | fevereiro de 2027 | ~100 |
| v0.4.0 · Parte III | III. Alternativas e a virada aberta | março de 2027 | ~90 |
| v0.5.0 · Parte IV | IV. .NET moderno | abril e maio de 2027 | ~120 |
| v0.6.0 · Parte V | V. Pessoas, impacto e futuro | junho de 2027 | ~70 |
| v0.7.0 · Apêndices | Revisão dos apêndices A a D | julho de 2027 | |
| v0.8.0 · Revisão geral | Revisão técnica, didática e de português | julho de 2027 | |
| v0.9.0 · Testes | Testes automatizados dos exemplos de código | julho de 2027 | |
| v1.0.0 · Diagramas | Diagramas de arquitetura do projeto | julho de 2027 | |
| v1.1.0 · Verificação de links | Verificação semanal dos links do `referencias.bib` | julho de 2027 | |
| v1.2.0 · Alinhamento com o C# | Conferências automáticas dos textos e regras do núcleo da saga | agosto de 2027 | |
| v1.3.0 · Rascunho na KDP | Rascunho completo no painel da KDP | setembro de 2027 | |
| v1.4.0 · Publicação em produção | Publicação do livro na Amazon KDP | setembro de 2027 | |

## Parte I: Antes do .NET (~60 páginas)

### Capítulo 1: Introdução: o que é o .NET e como ler este livro (~15 páginas)

Arquivo: `codigos-fontes/capitulos/01-introducao.qmd`. Escrita de 2027-01-04 a 2027-01-17.

**Objetivos de aprendizagem**

- Distinguir os sentidos da palavra ".NET" (plataforma, ambiente de execução, bibliotecas e ferramentas) ao longo da história
- Situar o .NET na saga Histórias das Plataformas e Frameworks e entender a divisão de assuntos com o volume [a verificar], *A História do C#*
- Saber ler as linhas do tempo e os calendários de versões usados no livro

**Tópicos**

- Um programa de cinco linhas
- O que se entende por .NET em dezembro de 2026
- O que se entendia em 2002
- Um nome, vários sentidos
- Uma linha do tempo de versões
- O .NET e o C#: a divisão entre os dois livros
- O mapa do livro
- Convenções do livro

### Capítulo 2: O mundo pré-.NET: COM, Visual Basic, MFC, Java e a disputa com a Sun (~22 páginas)

Arquivo: `codigos-fontes/capitulos/02-mundo-pre-dotnet.qmd`. Escrita de 2027-01-11 a 2027-01-24.

**Objetivos de aprendizagem**

- Descrever o panorama de desenvolvimento para Windows antes do .NET: COM (*Component Object Model*, modelo de objetos componentes), Visual Basic, MFC (*Microsoft Foundation Classes*, classes de fundação da Microsoft) e ASP clássico
- Comparar os problemas do mundo anterior com os objetivos declarados do .NET Framework, separando fato de interpretação, com base na documentação oficial e nos comunicados da época
- Resumir a disputa com a Sun em torno do Java sem atribuir intenções não documentadas

**Tópicos**

- Um problema que qualquer programador de Windows conhecia
- O panorama em uma linha do tempo
- COM: componentes de software em formato binário
- Visual Basic: o desenvolvimento por arrastar e soltar
- MFC: C++ orientado a objetos para o Windows
- ASP clássico: páginas dinâmicas no servidor
- Java e a disputa com a Sun
- Por que uma nova plataforma?
- O que os desenvolvedores esperavam de uma nova plataforma

### Capítulo 3: Do projeto interno à Microsoft .NET: nascimento, nomes de código e lançamento de 2002 (~23 páginas)

Arquivo: `codigos-fontes/capitulos/03-nascimento-do-dotnet.qmd`. Escrita de 2027-01-18 a 2027-01-31.

**Objetivos de aprendizagem**

- Reconstituir, com fontes, a cronologia do projeto até o lançamento público, de 2000 a 2002
- Identificar os nomes de código e de marketing usados e como mudaram
- Distinguir o que a Microsoft prometeu no lançamento do que as fontes conferidas registram sobre a recepção inicial

**Tópicos**

- O dia em que o ".NET" ganhou um nome
- O que se sabe sobre a origem interna
- Cronologia pública, de 2000 a 2002
- Do nome de trabalho ao nome comercial
- C# e a infraestrutura de linguagens
- A PDC de 2000: o .NET Framework chega aos desenvolvedores
- Dos betas à versão final
- O lançamento de 13 de fevereiro de 2002
- As promessas do lançamento
- Primeira recepção
- O que a Parte I deixa para o resto do livro

## Parte II: .NET Framework (~100 páginas)

### Capítulo 4: CLR, CIL e JIT: a arquitetura da plataforma (~28 páginas)

Arquivo: `codigos-fontes/capitulos/04-clr-cil-jit.qmd`. Escrita de 2027-02-01 a 2027-02-07.

**Objetivos de aprendizagem**

- Explicar o papel do CLR (*Common Language Runtime*, ambiente comum de execução de linguagens), da CIL (*Common Intermediate Language*, linguagem intermediária comum) e do JIT (*just-in-time*, sob demanda) e como eles se encaixam
- Descrever o caminho do código-fonte até a execução e observá-lo no programa do exemplo
- Relacionar o CTS (*Common Type System*, sistema de tipos comum) e o CLS (*Common Language Specification*, especificação comum de linguagens) com a interoperabilidade entre linguagens

**Tópicos**

- Por que começar pelo coração da plataforma
- O ciclo completo, em quatro passos
- O CLR: o ambiente comum de execução
- A CIL e os metadados: o que o compilador entrega
- Exemplo: ver os metadados e a CIL de verdade
- A compilação JIT: do intermediário ao código de máquina
- CTS e CLS: tipos e regras comuns
- Gerenciamento de memória e coleta de lixo, em visão geral
- O DLR: serviços para linguagens dinâmicas
- Juntando as peças
- O que a arquitetura prometeu e o que ficou para os próximos capítulos

### Capítulo 5: A BCL e as camadas de aplicação: WinForms, ASP.NET, ADO.NET, WCF, WPF (~30 páginas)

Arquivo: `codigos-fontes/capitulos/05-bcl-e-camadas-de-aplicacao.qmd`. Escrita de 2027-02-08 a 2027-02-14.

**Objetivos de aprendizagem**

- Descrever o papel da BCL (*Base Class Library*, biblioteca de classes base) e dos principais conjuntos de bibliotecas do .NET Framework
- Comparar os modelos de aplicação WinForms, ASP.NET, WPF (*Windows Presentation Foundation*) e WCF (*Windows Communication Foundation*) quanto ao problema que cada um resolvia
- Explicar o papel do ADO.NET no acesso a dados e como ele se relaciona com o que veio depois

**Tópicos**

- Do motor ao carro inteiro
- A BCL: a base comum
- Tarefas e paralelismo: a TPL
- Um mapa das camadas
- ADO.NET: o acesso a dados
- Aplicações de área de trabalho: Windows Forms
- Aplicações de área de trabalho: WPF
- Aplicações web: ASP.NET Web Forms
- Aplicações web: ASP.NET MVC
- Serviços: ASMX e WCF
- Juntando tudo: uma plataforma para vários problemas

### Capítulo 6: As versões 1.0 a 4.8: marcos e decisões de design (~28 páginas)

Arquivo: `codigos-fontes/capitulos/06-versoes-1-a-4-8.qmd`. Escrita de 2027-02-15 a 2027-02-21.

**Objetivos de aprendizagem**

- Montar uma linha do tempo das versões do .NET Framework 1.0 a 4.8 com as datas que a política de ciclo de vida registra
- Descrever os recursos e as decisões de instalação de cada versão, separando o que a documentação afirma do que é interpretação
- Reconhecer o modelo de instalação lado a lado e a implantação atrelada ao Windows

**Tópicos**

- Por que um capítulo só de versões
- Duas numerações: a do produto e a do CLR
- As versões, as datas e o CLR
- As decisões de design, versão a versão
- O que os genéricos mudaram no CLR
- Instalação, camadas e o fim do empilhamento
- A implantação atrelada ao Windows
- O fim do desenvolvimento ativo
- O que fica das versões

### Capítulo 7: Padronização (Ecma/ISO) e a promessa de portabilidade (~14 páginas)

Arquivo: `codigos-fontes/capitulos/07-padronizacao-e-portabilidade.qmd`. Escrita de 2027-02-22 a 2027-02-28.

**Objetivos de aprendizagem**

- Explicar o que foi padronizado (CLI (*Common Language Infrastructure*, infraestrutura comum de linguagens) e C#) e por que isso importava
- Distinguir padrão de implementação e o que a promessa de portabilidade cumpriu ou não
- Descrever o papel dos padrões ECMA-334 e ECMA-335 sem reproduzir seu texto

**Tópicos**

- A promessa que ficou pela metade
- O que foi padronizado: duas especificações
- As edições ao longo do tempo
- O que os padrões cobrem e o que ficou de fora
- Patentes: a base legal para implementar
- A realidade da portabilidade
- Impacto sobre projetos independentes
- Um exemplo concreto: o que o formato garante
- O que fica deste capítulo

## Parte III: Alternativas e a virada aberta (~90 páginas)

### Capítulo 8: Mono, Xamarin e a plataforma fora do Windows (incluindo Unity) (~30 páginas)

Arquivo: `codigos-fontes/capitulos/08-mono-xamarin-unity.qmd`. Escrita de 2027-03-01 a 2027-03-14.

**Objetivos de aprendizagem**

- Contar a história do Mono e das pessoas que o criaram
- Explicar como o Xamarin levou o .NET a dispositivos móveis e como foi incorporado pela Microsoft
- Descrever o papel do Mono na engine Unity e suas consequências para o ecossistema de jogos

**Tópicos**

- De onde vem a pergunta
- O nascimento do Mono (2000 a 2004)
- Um ecossistema dentro do ecossistema
- A virada de 2011: do Mono da Novell à Xamarin
- A aquisição pela Microsoft (2016)
- O Mono na Unity
- O fim do ciclo do Mono
- O que fica deste capítulo

### Capítulo 9: Silverlight, Windows Phone e UWP: becos sem saída e lições (~28 páginas)

Arquivo: `codigos-fontes/capitulos/09-silverlight-windows-phone-uwp.qmd`. Escrita de 2027-03-15 a 2027-03-21.

**Objetivos de aprendizagem**

- Descrever o propósito e o fim do Silverlight, do Windows Phone e da UWP (*Universal Windows Platform*)
- Analisar os motivos desses becos sem saída, separando fato documentado de interpretação
- Extrair lições de estratégia de plataforma para quem constrói ou escolhe tecnologia

**Tópicos**

- Por que um capítulo sobre o que não vingou
- Silverlight: a promessa
- Silverlight: a virada de 2010 e o fim
- Windows Phone: o telefone com .NET
- UWP: a visão do aplicativo universal
- Um exemplo curto: os nomes que sobreviveram
- Lições

### Capítulo 10: A virada: .NET Foundation, código aberto, Roslyn e o .NET Core (~32 páginas)

Arquivo: `codigos-fontes/capitulos/10-virada-aberta.qmd`. Escrita de 2027-03-22 a 2027-03-31.

**Objetivos de aprendizagem**

- Reconstituir a cronologia da abertura do .NET e do surgimento do .NET Core
- Explicar o papel da .NET Foundation e do licenciamento aberto
- Situar o Roslyn como marco da abertura (sem detalhar o compilador, que é tema do volume [a verificar], *A História do C#*)

**Tópicos**

- Onde os fios se encontram
- Antes da virada: código disponível não é código aberto
- Cronologia da abertura
- O anúncio de novembro de 2014
- O que é o .NET Core
- A .NET Foundation e a governança
- Licença e patentes
- O Roslyn como marco
- A reação da comunidade
- O que fica deste capítulo

## Parte IV: .NET moderno (~120 páginas)

### Capítulo 11: .NET Core 1.0 a 3.1 e a reescrita do ASP.NET (~24 páginas)

Arquivo: `codigos-fontes/capitulos/11-dotnet-core.qmd`. Escrita de 2027-04-01 a 2027-04-18.

**Objetivos de aprendizagem**

- Descrever as versões do .NET Core 1.0 a 3.1 com datas e marcos
- Explicar por que o ASP.NET foi reescrito e o que mudou na arquitetura
- Comparar o .NET Core com o .NET Framework quanto a escopo e compatibilidade

**Tópicos**

- De uma promessa a um produto
- O calendário de suporte
- 2016: a reescrita e os nomes
- Por que o ASP.NET foi reescrito
- Do `project.json` de volta ao MSBuild
- 2.0 a 2.2: compatibilidade e maturidade
- 3.0: o desktop e o fim do ASP.NET Core no .NET Framework
- O .NET Core diante do .NET Framework
- Portar código existente
- O que fica deste capítulo

### Capítulo 12: O .NET Standard e a unificação com o .NET 5 (~22 páginas)

Arquivo: `codigos-fontes/capitulos/12-dotnet-standard-e-dotnet-5.qmd`. Escrita de 2027-04-19 a 2027-04-30.

**Objetivos de aprendizagem**

- Explicar o problema que o .NET Standard resolveu e por que deixou de ser a estratégia da plataforma
- Descrever a decisão de unificação e o marco do .NET 5
- Orientar a escolha de alvo de compilação em bibliotecas no cenário de dezembro de 2026

**Tópicos**

- Um problema de quem escreve bibliotecas
- O problema: três bibliotecas de classes base
- O que é o .NET Standard
- 2018 e 2019: a divisão que o .NET Standard não curou
- Como o .NET 5 uniria os runtimes
- O fim do .NET Standard como estratégia
- O lançamento do .NET 5
- Escolher o alvo em dezembro de 2026
- O que fica deste capítulo

### Capítulo 13: Do .NET 6 ao .NET 11: ciclo anual, LTS e desempenho (~24 páginas)

Arquivo: `codigos-fontes/capitulos/13-dotnet-6-ao-10.qmd`. Escrita de 2027-05-01 a 2027-05-09.

**Objetivos de aprendizagem**

- Montar o quadro de versões do .NET 6 ao .NET 11 com datas e suporte
- Explicar o ciclo anual de lançamentos e a diferença entre as versões de suporte de longo prazo (LTS) e as demais
- Resumir os principais ganhos de desempenho por versão com base nas postagens oficiais

**Tópicos**

- Uma plataforma, uma data por ano
- O quadro de versões
- O ciclo anual
- Marcos de cada versão
- O papel das postagens de desempenho
- O que essas versões mudaram para quem usa
- O que fica deste capítulo

### Capítulo 14: Runtime e ferramentas modernas: GC, tiered JIT, AOT, SDK, NuGet e dotnet CLI (~26 páginas)

Arquivo: `codigos-fontes/capitulos/14-runtime-e-ferramentas-modernas.qmd`. Escrita de 2027-05-10 a 2027-05-20.

**Objetivos de aprendizagem**

- Explicar o funcionamento geral do coletor de lixo (gerações, modos de estação de trabalho e de servidor), da compilação em camadas e do Native AOT (*ahead-of-time*, antecipada), com base na documentação oficial
- Descrever o papel do SDK (*software development kit*, kit de desenvolvimento de software), do NuGet e da `dotnet` CLI (*command-line interface*, interface de linha de comando) no fluxo de trabalho do .NET em dezembro de 2026 e como eles se formaram
- Publicar um programa pequeno de forma comum e com Native AOT e comparar o resultado

**Tópicos**

- Por dentro e por fora
- O coletor de lixo e suas gerações
- Estação de trabalho, servidor e segundo plano
- Compilação em camadas
- Native AOT
- O SDK, a `dotnet` CLI e o NuGet
- O que fica deste capítulo

### Capítulo 15: Ecossistema: Entity Framework, Blazor, MAUI, Aspire, nuvem e contêineres (~24 páginas)

Arquivo: `codigos-fontes/capitulos/15-ecossistema.qmd`. Escrita de 2027-05-21 a 2027-05-31.

**Objetivos de aprendizagem**

- Situar cada componente do ecossistema moderno no problema que resolve
- Descrever a trajetória do Entity Framework, do Blazor e do MAUI (*Multi-platform App UI*) com datas
- Relacionar o .NET com nuvem e contêineres

**Tópicos**

- Uma plataforma e o que se constrói nela
- Entity Framework e Entity Framework Core
- Blazor e as formas de hospedagem
- .NET MAUI e a sucessão do Xamarin.Forms
- Aspire: orquestração de aplicações distribuídas
- Nuvem e contêineres
- O que fica deste capítulo

## Parte V: Pessoas, impacto e futuro (~70 páginas)

### Capítulo 16: Pessoas e cultura: da Microsoft fechada à comunidade (~24 páginas)

Arquivo: `codigos-fontes/capitulos/16-pessoas-e-cultura.qmd`. Escrita de 2027-06-01 a 2027-06-10.

**Objetivos de aprendizagem**

- Apresentar as pessoas e comunidades que marcaram a história do .NET, com base em fontes públicas
- Descrever a mudança de cultura de uma plataforma fechada para um projeto aberto
- Evitar atribuições e opiniões pessoais sem fonte

**Tópicos**

- Como este capítulo trata pessoas
- Quem aparece nas fontes, e com qual papel
- Comunidade e eventos
- A transição cultural
- Governança e contribuição
- Sustentabilidade: quando a comunidade é mantida por poucos
- O que fica deste capítulo

### Capítulo 17: O .NET em perspectiva: comparação com JVM, Node, Go e Rust (~24 páginas)

Arquivo: `codigos-fontes/capitulos/17-perspectiva.qmd`. Escrita de 2027-06-11 a 2027-06-18.

**Objetivos de aprendizagem**

- Comparar o .NET com a JVM (*Java Virtual Machine*, máquina virtual Java), o Node, o Go e o Rust por critérios explícitos e justos
- Distinguir diferenças de design de diferenças de ecossistema e de mercado
- Usar dados de pesquisas de mercado citados com fonte e data, quando houver

**Tópicos**

- Por que comparar, e como não errar
- Critério 1: como o código chega à máquina
- Critério 2: memória e concorrência
- Critério 3: ciclo de versões e compatibilidade
- Critério 4: governança
- Critério 5: o mercado, em números e com limites
- O que é diferença de design e o que é diferença de ecossistema
- O que fica deste capítulo

### Capítulo 18: O presente e o futuro: conclusão e questões em aberto (~22 páginas)

Arquivo: `codigos-fontes/capitulos/18-presente-e-futuro.qmd`. Escrita de 2027-06-19 a 2027-06-25.

**Objetivos de aprendizagem**

- Resumir o estado da plataforma em dezembro de 2026 com base em fontes oficiais
- Apresentar as questões em aberto de forma honesta, separando fato de previsão
- Fechar o volume [a verificar] da saga e apontar leituras e fontes para continuar

**Tópicos**

- Uma regra para falar do futuro
- O estado em dezembro de 2026: o que as fontes dizem
- O roteiro oficial
- Inteligência artificial e o .NET
- Questões em aberto
- Lições de uma história de mais de duas décadas
- Para continuar: leituras e fontes

## Apêndices (~25 páginas)

Arquivos em `codigos-fontes/apendices/`. Escrita planejada de 2027-06-26 a 2027-06-30 (tarefa #29, milestone v0.6.0).

- Apêndice A. Linha do tempo: os marcos da plataforma, com datas conferidas em fonte
- Apêndice B. Recursos e marcos por versão do runtime e do SDK, em tabelas simples, com data e fonte
- Apêndice C. Glossário: os termos do livro e a grafia adotada, a partir de `documentacoes/glossario.md`
- Apêndice D. Fontes: as fontes consultadas e conferidas, a partir de `documentacoes/fontes-a-pesquisar.md` e do `referencias.bib`
