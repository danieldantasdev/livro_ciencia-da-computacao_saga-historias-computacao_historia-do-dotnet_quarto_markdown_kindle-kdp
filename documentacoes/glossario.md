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
