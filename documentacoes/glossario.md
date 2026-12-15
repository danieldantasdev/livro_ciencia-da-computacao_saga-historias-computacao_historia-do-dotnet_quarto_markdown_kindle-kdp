# Glossário

Uma palavra para cada ideia. O agente usa estes termos em código, textos, tarefas e PRs, e a skill `documentacao-manter-glossario` registra os novos. Um termo novo entra quando uma entrevista ou uma revisão o fixa; um termo trocado fica em "Evitar". Os termos comuns a todos os repositórios (tarefa, spec, entrevista, retrospectiva) estão no [glossário do repositório central](https://github.com/danieldantasdev/claude-code-vertical_marketplace-skills-agents-hooks_personal-toolkit_github-actions_posix-sh-2024/blob/main/documentacoes/glossario.md).

| Termo | O que é | Evitar |
| --- | --- | --- |
| CLR | *Common Language Runtime* (ambiente comum de execução de linguagens): o componente do .NET que carrega e executa o código, cuidando de memória, tipos e compilação sob demanda. Grafia: a sigla CLR, com a expansão em itálico na primeira ocorrência. | "máquina virtual do .NET" como sinônimo sem qualificação |
| CIL | *Common Intermediate Language* (linguagem intermediária comum): a linguagem de baixo nível para a qual os compiladores do .NET traduzem o código-fonte, antes da execução. Grafia: CIL. | MSIL e IL, nomes anteriores; usar só ao citar fontes antigas |
| JIT | *Just-in-time* (compilação sob demanda): a tradução da CIL para código de máquina durante a execução. Grafia: compilação JIT. | "compilação em tempo real" |
| BCL | *Base Class Library* (biblioteca de classes base): o conjunto de tipos básicos que acompanha a plataforma. Grafia: BCL. | "biblioteca padrão" como sinônimo, para não confundir com a biblioteca padrão de outras linguagens |
| CTS | *Common Type System* (sistema de tipos comum): as regras de tipos compartilhadas pelas linguagens do .NET. Grafia: CTS. | — |
| CLS | *Common Language Specification* (especificação comum de linguagens): o subconjunto de regras que uma linguagem deve seguir para interoperar com as demais. Grafia: CLS. | — |
| AOT | *Ahead-of-time* (compilação antecipada): a tradução para código de máquina antes da execução, em vez de durante ela. Grafia: compilação AOT. | "pré-compilação" sem qualificar |
| GC | *Garbage collector* (coletor de lixo): o componente que libera automaticamente a memória gerenciada que não é mais usada. Grafia: GC, com "coletor de lixo" no texto corrido. | "coletor de entulho", "garbage" sem tradução |
| LTS | *Long-term support* (suporte de longo prazo): categoria de versão que recebe suporte por mais tempo que as demais. Os prazos de cada versão são tratados no capítulo 13, com fonte. Grafia: LTS. | — |
| SDK | *Software development kit* (kit de desenvolvimento de software): o conjunto de ferramentas para construir aplicações; no .NET, inclui a ferramenta de linha de comando `dotnet`. Grafia: SDK. | "kit de desenvolvimento" sem a sigla |
| NuGet | O gerenciador de pacotes do .NET. Grafia: NuGet, nesta capitalização. | "Nuget", "nuget" (exceto no nome de um comando) |
| Roslyn | A plataforma de compiladores de código aberto para C# e Visual Basic, que expõe o compilador por meio de APIs. Neste volume aparece como marco da abertura do .NET; o compilador é tema do volume 1. Grafia: Roslyn. | "Roslin" |
| Runtime | *Runtime* (ambiente de execução): o componente que executa o código da aplicação. No livro, "ambiente de execução" na primeira ocorrência e "runtime" depois, por ser o termo corrente; a implementação do .NET é o CLR. Grafia: runtime, sem itálico depois da primeira ocorrência. | "máquina virtual" sem qualificação |
| STS | *Standard-term support* (suporte de prazo padrão): categoria das versões de numeração ímpar do .NET, com dois anos de suporte na política atual; antes chamada de *Current*. Grafia: STS. | "versão de curta duração" |
| CLI | *Common Language Infrastructure* (infraestrutura comum de linguagens): a especificação padronizada pela Ecma (ECMA-335) e pela ISO sobre a qual o CLR se apoia. Grafia: CLI, sempre com a expansão na primeira ocorrência, para não confundir com a interface de linha de comando (*command-line interface*, que no livro é só "linha de comando" ou "a dotnet CLI" pelo nome da ferramenta). | "CLI" sozinha, quando o sentido for linha de comando |
| .NET Framework | A implementação original do .NET, para Windows (versões 1.0 a 4.8.1). Grafia: .NET Framework, com F maiúsculo. | "framework .NET", ".NET clássico" |
| .NET Core | A implementação multiplataforma e de código aberto das versões 1.0 a 3.1, antes da unificação sob o nome ".NET". Grafia: .NET Core. | "dotnet core", "NetCore" |
| .NET | A plataforma, a partir da versão 5; no texto, o número da versão distingue o sentido (".NET 10"). Sem número, o contexto ou o capítulo 1 dizem se é a marca, a plataforma ou a implementação. Grafia: .NET, com o ponto. | "DotNet", "dot net", "NET" sem o ponto |
| COM | *Component Object Model* (modelo de objetos componentes): o modelo de componentes binários do Windows anterior ao .NET, base do OLE e do ActiveX. Grafia: COM, com a expansão em itálico na primeira ocorrência. | "componentes ActiveX" como sinônimo de COM |
| DLL | *Dynamic link library* (biblioteca de vínculo dinâmico): arquivo de código compartilhado entre programas no Windows. Grafia: DLL. Um assembly do .NET pode ter a extensão `.dll`, mas não é uma DLL do Win32 (o capítulo 2 explica a diferença). | "biblioteca de ligação dinâmica" |
| MFC | *Microsoft Foundation Classes* (classes de fundação da Microsoft): a biblioteca C++ orientada a objetos sobre a API do Windows. Grafia: MFC. | — |
| ASP clássico | O *Active Server Pages* anterior ao ASP.NET, com *scripts* de servidor em VBScript ou JavaScript. Grafia: ASP clássico, para distinguir de ASP.NET. | "ASP" sozinho quando houver risco de confusão com ASP.NET |
| Assembly | A unidade de implantação e versão do .NET, que traz manifesto, metadados e código em CIL. Grafia: assembly, em itálico na primeira ocorrência, sem tradução ("montagem" não é usado). | "montagem" |
| NGWS | *Next Generation Windows Services* (serviços de Windows de próxima geração): o nome de trabalho da plataforma antes de ela ser apresentada como ".NET" em 22 de junho de 2000. Grafia: NGWS. | "NGWS" sem a expansão na primeira ocorrência |
| ECMA | A organização internacional de padrões (*Ecma International*) que ratificou os padrões de C# (ECMA-334) e da CLI (ECMA-335). Grafia: ECMA, nos textos de época; Ecma ao citar a documentação atual. | — |
| PDC | *Professional Developers Conference* (conferência de desenvolvedores profissionais): o evento da Microsoft onde o .NET Framework chegou aos desenvolvedores em 11 de julho de 2000. Grafia: PDC. | — |
| ADO.NET | A camada de acesso a dados do .NET Framework, com provedores de dados e o `DataSet` desconectado. Grafia: ADO.NET. | "ADO" sozinho, que é a tecnologia COM anterior |
| Windows Forms | A estrutura de interface de área de trabalho do .NET Framework, baseada em formulários, controles e eventos. Grafia: Windows Forms; WinForms, em forma abreviada, depois da primeira ocorrência. | "Winforms" |
| WPF | *Windows Presentation Foundation*: a estrutura de interface de área de trabalho com XAML, vinculação de dados e gráficos vetoriais. Grafia: WPF, com a expansão em itálico na primeira ocorrência. | — |
| XAML | *Extensible Application Markup Language*: a linguagem de marcação baseada em XML que descreve a interface do WPF. Grafia: XAML. | — |
| Web Forms | O modelo de páginas do ASP.NET, com controles de servidor, eventos e `ViewState`. Grafia: ASP.NET Web Forms, ou Web Forms. | "WebForms" |
| ASP.NET MVC | O modelo web do ASP.NET baseado em modelo, visão e controlador. Grafia: ASP.NET MVC, para distinguir do ASP.NET Core MVC. | "MVC" sozinho, quando houver risco de confusão com o ASP.NET Core MVC |
| WCF | *Windows Communication Foundation*: a estrutura de serviços e mensagens do .NET Framework. Grafia: WCF, com a expansão em itálico na primeira ocorrência. | — |
| ASMX | Os serviços web do ASP.NET, em arquivos `.asmx`, anteriores ao WCF. Grafia: ASMX. | — |
| Código gerenciado | *Managed code*: o código escrito com um compilador que tem o CLR como alvo e que recebe os serviços do ambiente de execução (coleta de lixo, verificação, integração entre linguagens). Grafia: código gerenciado. | "código controlado" |
| Metadados | A descrição dos tipos, dos membros e das referências, gravada no assembly junto da CIL, que o CLR usa em tempo de execução. Grafia: metadados. | "meta-dados" |
| Ngen | O Ngen.exe (*Native Image Generator*), ferramenta do .NET Framework que compila a CIL de um assembly antes da execução e guarda o resultado em disco. Grafia: Ngen.exe, ao citar a ferramenta. | "NGEN" em caixa alta |
