# Sumário

Sumário aprovado pelo Daniel em 14/12/2026. As datas, versões e nomes citados nos objetivos marcados "(a verificar)" dependem de conferência em fonte primária antes da escrita. A divisão com *A História do C#* é: aquele livro trata da linguagem C# (compilador, processo de design aberto, versões e pessoas da linguagem); este volume trata da plataforma, do runtime e do ecossistema, e só resume o que aquele livro já cobre, com remissão.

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

- Distinguir os sentidos da palavra "NET" (plataforma, runtime, bibliotecas e ferramentas) ao longo da história (a verificar)
- Situar o .NET na saga Histórias das Plataformas e Frameworks e entender a divisão de assuntos com o livro *A História do C#*
- Saber ler as linhas do tempo e os calendários de versões usados no livro

**Tópicos**

- O que se entende por .NET hoje e o que se entendia em 2002 (a verificar)
- Mapa do livro: cinco partes e a ordem dos capítulos
- Convenções: termos em itálico, linhas do tempo, quadros de versões e exemplos de código
- Como este livro se relaciona com *A História do C#*

### Capítulo 2: O mundo pré-.NET: COM, Visual Basic, MFC, Java e a disputa com a Sun (~22 páginas)

Arquivo: `codigos-fontes/capitulos/02-mundo-pre-dotnet.qmd`. Escrita de 2027-01-11 a 2027-01-24.

**Objetivos de aprendizagem**

- Descrever o panorama de desenvolvimento para Windows antes do .NET: COM, Visual Basic, MFC e ASP clássico (a verificar)
- Explicar por que a Microsoft precisou de uma nova plataforma, com base em fontes primárias
- Resumir a disputa com a Sun em torno do Java sem atribuir intenções não documentadas

**Tópicos**

- COM e a história dos componentes no Windows
- Visual Basic, MFC e o ASP clássico como modelos de desenvolvimento
- Java e a disputa judicial com a Sun (datas e termos a verificar)
- O que os desenvolvedores esperavam de uma nova plataforma

### Capítulo 3: Do projeto interno à Microsoft .NET: nascimento, nomes de código e lançamento de 2002 (~23 páginas)

Arquivo: `codigos-fontes/capitulos/03-nascimento-do-dotnet.qmd`. Escrita de 2027-01-18 a 2027-01-31.

**Objetivos de aprendizagem**

- Reconstituir, com fontes, a cronologia do projeto interno até o lançamento público (a verificar)
- Identificar os nomes de código e de marketing usados e como mudaram (a verificar)
- Avaliar a recepção inicial da plataforma e as promessas feitas no lançamento

**Tópicos**

- Origem do projeto dentro da Microsoft (a verificar)
- Nomes de código e a escolha do nome comercial
- Anúncio público e lançamento da versão 1.0
- Primeira recepção: imprensa, desenvolvedores e concorrência

## Parte II: .NET Framework (~100 páginas)

### Capítulo 4: CLR, CIL e JIT: a arquitetura da plataforma (~28 páginas)

Arquivo: `codigos-fontes/capitulos/04-clr-cil-jit.qmd`. Escrita de 2027-02-01 a 2027-02-07.

**Objetivos de aprendizagem**

- Explicar o papel do CLR, da CIL e do JIT e como eles se encaixam
- Descrever o ciclo do código-fonte até a execução, de forma correta e testada em exemplo
- Relacionar o CTS e o CLS com a interoperabilidade entre linguagens

**Tópicos**

- Compilação para CIL e execução pelo CLR
- Compilação JIT e metadados de assemblies
- CTS e CLS: tipos e regras comuns
- Gerenciamento de memória e coleta de lixo em visão geral
- O DLR: serviços para linguagens dinâmicas sobre o CLR
- Exemplo curto de código com a versão do SDK indicada

### Capítulo 5: A BCL e as camadas de aplicação: WinForms, ASP.NET, ADO.NET, WCF, WPF (~30 páginas)

Arquivo: `codigos-fontes/capitulos/05-bcl-e-camadas-de-aplicacao.qmd`. Escrita de 2027-02-08 a 2027-02-14.

**Objetivos de aprendizagem**

- Descrever o papel da BCL e dos principais conjuntos de bibliotecas do .NET Framework
- Comparar os modelos de aplicação WinForms, ASP.NET, WPF e WCF quanto ao problema que cada um resolvia
- Explicar o papel do ADO.NET no acesso a dados e como ele se relaciona com o que veio depois

**Tópicos**

- A BCL e seu crescimento ao longo das versões (a verificar)
- Tarefas e paralelismo: a TPL
- Aplicações de área de trabalho: WinForms e WPF
- Aplicações web: ASP.NET Web Forms e MVC
- Serviços: ASMX e WCF
- Acesso a dados: ADO.NET

### Capítulo 6: As versões 1.0 a 4.8: marcos e decisões de design (~28 páginas)

Arquivo: `codigos-fontes/capitulos/06-versoes-1-a-4-8.qmd`. Escrita de 2027-02-15 a 2027-02-21.

**Objetivos de aprendizagem**

- Montar uma linha do tempo das versões do .NET Framework 1.0 a 4.8 com datas conferidas
- Explicar as decisões de design mais relevantes de cada versão e seus motivos documentados
- Reconhecer o modelo de instalação lado a lado e a implantação atrelada ao Windows (a verificar)

**Tópicos**

- Quadro de versões e marcos (datas a verificar)
- Mudanças de runtime e de bibliotecas por versão
- O que os genéricos mudaram no CLR
- Compatibilidade, instalação lado a lado e GAC (a verificar)
- Fim do desenvolvimento ativo do .NET Framework

### Capítulo 7: Padronização (Ecma/ISO) e a promessa de portabilidade (~14 páginas)

Arquivo: `codigos-fontes/capitulos/07-padronizacao-e-portabilidade.qmd`. Escrita de 2027-02-22 a 2027-02-28.

**Objetivos de aprendizagem**

- Explicar o que foi padronizado (CLI e C#) e por que isso importava
- Distinguir padrão de implementação e o que a promessa de portabilidade cumpriu ou não
- Descrever o papel dos padrões ECMA-334 e ECMA-335 sem reproduzir seu texto

**Tópicos**

- O processo de padronização na ECMA e na ISO (a verificar)
- O que os padrões cobrem e o que ficou de fora
- A promessa de portabilidade e o que a realidade entregou
- Impacto sobre projetos independentes

## Parte III: Alternativas e a virada aberta (~90 páginas)

### Capítulo 8: Mono, Xamarin e a plataforma fora do Windows (incluindo Unity) (~30 páginas)

Arquivo: `codigos-fontes/capitulos/08-mono-xamarin-unity.qmd`. Escrita de 2027-03-01 a 2027-03-14.

**Objetivos de aprendizagem**

- Contar a história do Mono e das pessoas que o criaram, com base em fontes públicas
- Explicar como o Xamarin levou o .NET a dispositivos móveis e como foi incorporado pela Microsoft (a verificar)
- Descrever o papel do Mono na engine Unity e suas consequências para o ecossistema de jogos

**Tópicos**

- Origem do Mono e o projeto de código aberto (a verificar)
- Xamarin: iOS e Android com .NET
- Unity e seu uso de .NET: histórico e limitações
- Aquisição do Xamarin pela Microsoft (data a verificar)

### Capítulo 9: Silverlight, Windows Phone e UWP: becos sem saída e lições (~28 páginas)

Arquivo: `codigos-fontes/capitulos/09-silverlight-windows-phone-uwp.qmd`. Escrita de 2027-03-15 a 2027-03-21.

**Objetivos de aprendizagem**

- Descrever o propósito e o fim do Silverlight, do Windows Phone e da UWP com datas conferidas
- Analisar os motivos desses becos sem saída, separando fato documentado de interpretação
- Extrair lições de estratégia de plataforma para quem constrói ou escolhe tecnologia

**Tópicos**

- Silverlight: promessa, adoção e descontinuação (datas a verificar)
- Windows Phone e a plataforma móvel da Microsoft
- UWP e a visão de aplicativo universal
- Lições para quem depende de uma plataforma

### Capítulo 10: A virada: .NET Foundation, código aberto, Roslyn e o .NET Core (~32 páginas)

Arquivo: `codigos-fontes/capitulos/10-virada-aberta.qmd`. Escrita de 2027-03-22 a 2027-03-31.

**Objetivos de aprendizagem**

- Reconstituir a cronologia da abertura do .NET e do surgimento do .NET Core (a verificar)
- Explicar o papel da .NET Foundation e do licenciamento aberto
- Situar o Roslyn como marco da abertura (sem detalhar o compilador, que é tema de *A História do C#*)

**Tópicos**

- O anúncio de abertura do .NET e o repositório no GitHub (data a verificar)
- A .NET Foundation e a governança
- Roslyn como marco: compilador aberto e plataforma de compiladores
- Do .NET Core ao projeto multiplataforma
- Reação da comunidade

## Parte IV: .NET moderno (~120 páginas)

### Capítulo 11: .NET Core 1.0 a 3.1 e a reescrita do ASP.NET (~24 páginas)

Arquivo: `codigos-fontes/capitulos/11-dotnet-core.qmd`. Escrita de 2027-04-01 a 2027-04-18.

**Objetivos de aprendizagem**

- Descrever as versões do .NET Core 1.0 a 3.1 com datas e marcos conferidos
- Explicar por que o ASP.NET foi reescrito e o que mudou na arquitetura (a verificar)
- Comparar o .NET Core com o .NET Framework quanto a escopo e compatibilidade

**Tópicos**

- Quadro de versões do .NET Core (datas a verificar)
- Reescrita do ASP.NET e o ASP.NET Core
- Ferramentas: project.json e a volta ao MSBuild (a verificar)
- Portabilidade do código existente

### Capítulo 12: O .NET Standard e a unificação com o .NET 5 (~22 páginas)

Arquivo: `codigos-fontes/capitulos/12-dotnet-standard-e-dotnet-5.qmd`. Escrita de 2027-04-19 a 2027-04-30.

**Objetivos de aprendizagem**

- Explicar o problema que o .NET Standard resolveu e por que foi depois abandonado como estratégia (a verificar)
- Descrever a decisão de unificação e o marco do .NET 5
- Orientar a escolha de alvo de compilação em bibliotecas no cenário atual

**Tópicos**

- Fragmentação entre .NET Framework, Mono e .NET Core
- O .NET Standard e suas versões (a verificar)
- A unificação e o .NET 5 (datas a verificar)
- Consequências para bibliotecas e aplicações

### Capítulo 13: Do .NET 6 ao .NET 10: ciclo anual, LTS e desempenho (~24 páginas)

Arquivo: `codigos-fontes/capitulos/13-dotnet-6-ao-10.qmd`. Escrita de 2027-05-01 a 2027-05-09.

**Objetivos de aprendizagem**

- Montar o quadro de versões do .NET 6 ao .NET 10 com datas e suporte conferidos
- Explicar o ciclo anual de lançamentos e a diferença entre versões LTS e as demais (a verificar)
- Resumir os principais ganhos de desempenho por versão com base nas postagens oficiais

**Tópicos**

- Calendário de lançamentos anual (a verificar)
- LTS e suporte padrão: o que muda para quem usa
- Marcos de cada versão
- O papel das postagens anuais sobre desempenho

### Capítulo 14: Runtime e ferramentas modernas: GC, tiered JIT, AOT, SDK, NuGet e dotnet CLI (~26 páginas)

Arquivo: `codigos-fontes/capitulos/14-runtime-e-ferramentas-modernas.qmd`. Escrita de 2027-05-10 a 2027-05-20.

**Objetivos de aprendizagem**

- Explicar o funcionamento geral do GC, da compilação em camadas e do AOT, sem entrar em detalhe não verificado
- Descrever o papel do SDK, do NuGet e da dotnet CLI no fluxo de trabalho atual
- Executar um exemplo simples de publicação com AOT e comparar com a publicação comum (a verificar a versão)

**Tópicos**

- Coletor de lixo: gerações e modos (a verificar)
- Compilação em camadas (tiered JIT)
- AOT nativo e suas restrições
- SDK, NuGet e dotnet CLI
- Exemplo testado com a versão do SDK indicada

### Capítulo 15: Ecossistema: Entity Framework, Blazor, MAUI, Aspire, nuvem e contêineres (~24 páginas)

Arquivo: `codigos-fontes/capitulos/15-ecossistema.qmd`. Escrita de 2027-05-21 a 2027-05-31.

**Objetivos de aprendizagem**

- Situar cada componente do ecossistema moderno no problema que resolve
- Descrever a trajetória do Entity Framework, do Blazor e do MAUI com datas conferidas
- Relacionar o .NET com nuvem e contêineres sem recorrer a afirmações não verificadas

**Tópicos**

- Entity Framework e Entity Framework Core
- Blazor e as variantes de hospedagem (a verificar)
- MAUI e a sucessão do Xamarin.Forms (a verificar)
- Aspire, nuvem e contêineres

## Parte V: Pessoas, impacto e futuro (~70 páginas)

### Capítulo 16: Pessoas e cultura: da Microsoft fechada à comunidade (~24 páginas)

Arquivo: `codigos-fontes/capitulos/16-pessoas-e-cultura.qmd`. Escrita de 2027-06-01 a 2027-06-10.

**Objetivos de aprendizagem**

- Apresentar as pessoas e comunidades que marcaram a história do .NET, com base em fontes públicas
- Descrever a mudança de cultura de uma plataforma fechada para um projeto aberto
- Evitar atribuições e opiniões pessoais sem fonte

**Tópicos**

- Pessoas-chave e seus papéis (a verificar cada um)
- Comunidade, eventos e contribuições externas
- Transição cultural para o código aberto
- Governança e contribuição

### Capítulo 17: O .NET em perspectiva: comparação com JVM, Node, Go e Rust (~24 páginas)

Arquivo: `codigos-fontes/capitulos/17-perspectiva.qmd`. Escrita de 2027-06-11 a 2027-06-18.

**Objetivos de aprendizagem**

- Comparar o .NET com a JVM, o Node, o Go e o Rust por critérios explícitos e justos
- Distinguir diferenças de design de diferenças de ecossistema e de mercado
- Usar dados de pesquisas de mercado citados com fonte e data, quando houver

**Tópicos**

- Critérios de comparação (modelo de execução, ecossistema, ferramentas)
- JVM e .NET: trajetórias paralelas
- Node, Go e Rust: modelos diferentes
- Pesquisas de mercado e suas limitações (a verificar)

### Capítulo 18: O presente e o futuro: conclusão e questões em aberto (~22 páginas)

Arquivo: `codigos-fontes/capitulos/18-presente-e-futuro.qmd`. Escrita de 2027-06-19 a 2027-06-25.

**Objetivos de aprendizagem**

- Resumir o estado atual da plataforma com base em fontes oficiais
- Apresentar as questões em aberto de forma honesta, separando fato de previsão
- Fechar o volume [a verificar] da saga e apontar leituras e fontes para continuar

**Tópicos**

- Estado atual da plataforma e do roteiro oficial
- Questões em aberto e riscos
- Lições de uma história de mais de duas décadas (a verificar o intervalo)
- Para continuar: leituras e fontes

## Apêndices (~25 páginas)

Arquivos em `codigos-fontes/apendices/`. Escrita planejada de 2027-06-26 a 2027-06-30 (tarefa #29, milestone v0.6.0).

- Apêndice A. Linha do tempo: os marcos da plataforma, com datas conferidas em fonte (a verificar)
- Apêndice B. Recursos e marcos por versão do runtime e do SDK, em tabelas simples, com data e fonte (a verificar)
- Apêndice C. Glossário: os termos do livro e a grafia adotada, a partir de `documentacoes/glossario.md`
- Apêndice D. Fontes: as fontes lidas e conferidas, a partir de `documentacoes/fontes-a-pesquisar.md` e do `referencias.bib`
