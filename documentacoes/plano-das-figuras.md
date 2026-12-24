# Plano das figuras

O registro das figuras do miolo: capítulo a capítulo, o arquivo, o tipo, o que a figura mostra e as fontes. O plano foi escrito **depois** do desenho (tarefa #328), a partir dos capítulos e de `codigos-fontes/figuras/`; por isso não traz o motivo de escolhas que não foram registradas na época, nem a tabela que alguma figura tenha substituído. Todas as figuras listadas estão feitas.

## Regras que valem para todas

- **Estilo:** o do [ADR002](registros-de-decisao-de-arquitetura/ADR002-estilo-dos-diagramas-da-saga.md). Cada nome abaixo é um SVG (a fonte) e um PNG em `codigos-fontes/figuras/`; o [README](../codigos-fontes/figuras/README.md) da pasta diz como gerar o PNG e como usar a figura no capítulo.
- **Conteúdo e forma:** as regras da seção "Figuras" do [PADROES.md](../PADROES.md), entre elas a de que a figura só redesenha o que o capítulo afirma.
- **Figura nova ou alterada:** o mesmo PR atualiza este plano.

## Resumo

São 28 figuras em 16 dos 18 capítulos: 8 linhas do tempo, 8 gráficos de barras e 12 diagramas. Os apêndices e o prefácio não têm figura.

## Capítulo 1. Introdução: o que é o .NET e como ler este livro

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `versoes-do-dotnet-2002-2026` | Linha do tempo | 14 marcos de versão do .NET Framework, do .NET Core e do .NET, de 2002 a 2026. Seção "Uma linha do tempo de versões" | `[@ms-ciclo-dotnet-framework]`, `[@ms-politica-dotnet]`, `[@ms-lancamento-vsnet-2002]` |
| `mapa-das-cinco-partes` | Diagrama de fluxo | As cinco partes do livro, com o tema e os capítulos de cada uma. Seção "O mapa do livro" | Sem chave: a própria organização do livro |

## Capítulo 2. O mundo pré-.NET: COM, Visual Basic, MFC, Java e a disputa com a Sun

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `marcos-antes-do-dotnet` | Linha do tempo | Sete marcos, do Visual Basic 1.0 (1991) ao .NET Framework (2002), com a disputa com a Sun. Seção "O panorama em uma linha do tempo" | `[@ms-blog-vb-20-anos]`, `[@ms-blog-mfc-25-anos]`, `[@ms-acordo-sun-2001]`, `[@ms-recurso-sun-1998]`, `[@ms-lancamento-vsnet-2002]` |

## Capítulo 3. Do projeto interno à Microsoft .NET: nascimento, nomes de código e lançamento de 2002

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `linha-do-tempo-2000-2002` | Linha do tempo | Sete marcos públicos da plataforma, de junho de 2000 a fevereiro de 2002. Seção "Cronologia pública, de 2000 a 2002" | `[@ms-visao-net-2000]`, `[@ms-pdc-2000]`, `[@ms-csharp-2000]`, `[@ms-beta1-ecma-2000]`, `[@ms-ecma-ratifica-2001]`, `[@ms-lancamento-vsnet-2002]` |

## Capítulo 4. CLR, CIL e JIT: a arquitetura da plataforma

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `ciclo-do-codigo` | Diagrama de fluxo | Quatro passos do código-fonte à execução, com o produto de cada um. Seção "O ciclo completo, em quatro passos" | `[@msl-execucao-gerenciada]` |
| `primeira-chamada-e-seguintes-do-jit` | Diagrama de comparação | A primeira chamada de um método, que passa pelo JIT, e as chamadas seguintes. Seção "A compilação JIT: do intermediário ao código de máquina" | `[@msl-execucao-gerenciada]` |
| `geracoes-do-coletor-de-lixo` | Diagrama de fluxo | As gerações 0, 1 e 2 do *heap* gerenciado e o *heap* de objetos grandes. Seção "Gerenciamento de memória e coleta de lixo, em visão geral" | `[@msl-gc-fundamentos]` |

## Capítulo 5. A BCL e as camadas de aplicação: WinForms, ASP.NET, ADO.NET, WCF, WPF

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `camadas-do-framework` | Diagrama de camadas | O CLR, a BCL e, sobre ela, o acesso a dados e os modelos de aplicação do .NET Framework. Seção "Um mapa das camadas" | `[@msl-visao-framework]`, `[@msl-glossario-dotnet]` |

## Capítulo 6. As versões 1.0 a 4.8: marcos e decisões de design

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `versoes-do-net-framework-e-clr` | Linha do tempo | Versões do .NET Framework, com o início do suporte e o CLR de cada uma. Seção "As versões, as datas e o CLR" | `[@ms-ciclo-dotnet-framework]`, `[@msl-versoes-dependencias]`, `[@ms-lancamento-vsnet-2002]` |

## Capítulo 7. Padronização (Ecma/ISO) e a promessa de portabilidade

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `padrao-e-implementacao` | Diagrama de camadas | Os padrões do C# e da CLI, as implementações que os seguem e o que ficou de fora. Seção "O que os padrões cobrem e o que ficou de fora" | `[@msl-padroes-ecma]`, `[@ecma-334-pagina]`, `[@ecma-335-pagina]`, `[@mono-sobre]`, `[@msl-visao-framework]` |

## Capítulo 8. Mono, Xamarin e a plataforma fora do Windows (incluindo Unity)

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `marcos-do-mono` | Linha do tempo | Oito marcos do Mono, do anúncio (2001) à entrada na .NET Foundation (2016). Seção "O nascimento do Mono (2000 a 2004)" | `[@mono-historia]` |

## Capítulo 9. Silverlight, Windows Phone e UWP: becos sem saída e lições

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `silverlight-windows-phone-e-uwp` | Linha do tempo | 11 marcos do Silverlight, do Windows Phone, do Windows 10 Mobile e do Windows 10. Seção "Windows Phone: o telefone com .NET" | `[@silverlight-versoes]`, `[@register-silverlight-2010]`, `[@ms-nokia-2013]`, `[@msl-win10-ciclo]`, `[@msl-wp81-fim]`, `[@engadget-belfiore-2017]`, `[@msl-win10-mobile-fim]`, `[@msl-silverlight-fim]` |

## Capítulo 10. A virada: .NET Foundation, código aberto, Roslyn e o .NET Core

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `cronologia-da-abertura` | Linha do tempo | Seis marcos da abertura do .NET, de 2014 a 2016. Seção "Cronologia da abertura" | `[@soma-dotnet-foundation-2014]`, `[@dotnet-core-open-source-2014]`, `[@icaza-open-source-2014]`, `[@dotnet-introducing-core-2014]`, `[@csharp-github-2015]`, `[@dotnet-build-2016]`, `[@mono-licenca-mit-2016]`, `[@dotnet-core-1-0-2016]` |
| `contribuicoes-da-comunidade-ao-net-core` | Gráfico de barras | Parcela das solicitações de contribuição vinda da comunidade, um ano antes do .NET Core 1.0 e no lançamento. Seção "A reação da comunidade" | `[@dotnet-core-1-0-2016]` |

## Capítulo 11. .NET Core 1.0 a 3.1 e a reescrita do ASP.NET

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `calendario-de-suporte-do-net-core` | Gráfico de barras | Do lançamento ao fim do suporte de cada versão do .NET Core, de 1.0 a 3.1. Seção "O calendário de suporte" | `[@dotnet-core-1-0-2016]`, `[@dotnet-core-1-1-2016]`, `[@dotnet-core-2-0-2017]`, `[@dotnet-core-2-1-2018]`, `[@dotnet-core-2-2-2018]`, `[@dotnet-core-3-0-2019]`, `[@dotnet-core-3-1-2019]`, `[@dotnet-core-indice-versoes]`, `[@msl-fim-suporte-2019]`, `[@msl-fim-suporte-2020]`, `[@msl-fim-suporte-2022]` |
| `core-e-framework-2019` | Diagrama de comparação | .NET Framework 4.8 e .NET Core 3.1 em cinco aspectos. Seção "O .NET Core diante do .NET Framework" | `[@dotnet-core-1-0-2016]`, `[@msl-compat-3-0-aspnetcore]`, `[@dotnet-core-3-0-2019]` |

## Capítulo 12. O .NET Standard e a unificação com o .NET 5

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `apis-por-versao-do-net-standard` | Gráfico de barras | Número de APIs de cada versão do .NET Standard e quem a implementa. Seção "O que é o .NET Standard" | `[@msl-net-standard]` |
| `runtimes-do-net-5` | Diagrama de fluxo | O CoreCLR e o Mono como os dois runtimes previstos para o .NET 5. Seção "Como o .NET 5 uniria os runtimes" | `[@dotnet-5-intro-2019]` |
| `standard-ao-net5` | Linha do tempo | Cinco marcos do .NET Standard ao .NET 5, de 2016 a 2020. Seção "O lançamento do .NET 5" | `[@dotnet-standard-intro-2016]`, `[@dotnet-standard-2-0-2017]`, `[@dotnet-core-2-0-2017]`, `[@dotnet-core-futuro-2019]`, `[@dotnet-5-intro-2019]`, `[@dotnet-standard-futuro-2020]`, `[@dotnet-5-0-2020]` |

## Capítulo 13. Do .NET 6 ao .NET 11: ciclo anual, LTS e desempenho

Sem figura; o motivo não foi registrado.

## Capítulo 14. Runtime e ferramentas modernas: GC, tiered JIT, AOT, SDK, NuGet e dotnet CLI

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `compilacao-em-camadas` | Diagrama de fluxo | O caminho de um método da partida à versão otimizada, com a substituição na pilha e o PGO dinâmico. Seção "Compilação em camadas" | `[@msl-novidades-core-3-0]`, `[@msl-novidades-dotnet-7]`, `[@msl-novidades-dotnet-8-runtime]` |
| `jit-e-native-aot` | Diagrama de comparação | Os caminhos do JIT e do Native AOT, do código-fonte à execução. Seção "Native AOT" | `[@msl-execucao-gerenciada]`, `[@msl-native-aot]` |
| `tamanho-do-native-aot-ola-mundo` | Gráfico de barras | Tamanho de um “Olá, mundo” com Native AOT no Linux e no Windows, no .NET 7 e no .NET 8. Seção "Native AOT" | `[@msl-novidades-dotnet-8-runtime]`, `[@msl-native-aot]` |

## Capítulo 15. Ecossistema: Entity Framework, Blazor, MAUI, Aspire, nuvem e contêineres

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `formas-de-hospedagem-do-blazor` | Diagrama de comparação | Formas de hospedagem e modos de renderização do Blazor. Seção "Blazor e as variantes de hospedagem" | `[@blazor-wasm-3-2-2020]`, `[@msl-blazor-hospedagem]`, `[@msl-blazor-renderizacao]`, `[@dotnet-8-2023]` |

## Capítulo 16. Pessoas e cultura: da Microsoft fechada à comunidade

Sem figura; o motivo não foi registrado.

## Capítulo 17. O .NET em perspectiva: comparação com JVM, Node, Go e Rust

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `tempo-de-suporte-das-plataformas` | Gráfico de barras | Meses de suporte de uma versão no .NET, no Node.js e no Java. Seção "Critério 3: ciclo de versões e compatibilidade" | `[@java-ms-openjdk-suporte]`, `[@ms-politica-dotnet]`, `[@node-versoes]`, `[@java-adoptium-suporte]` |
| `pesquisa-stack-overflow-2026` | Gráfico de barras | Uso declarado de linguagens e tecnologias web na pesquisa do Stack Overflow, em 2025 e 2026. Seção "Critério 5: o mercado, em números e com limites" | `[@so-2026-linguagens]`, `[@so-2026-linguagens-serie]`, `[@so-2026-frameworks-web]` |
| `quer-continuar-a-usar-stack-overflow-2026` | Gráfico de barras | Parcela de usuários que querem continuar a usar Rust, C#, Go e Java. Seção "Critério 5: o mercado, em números e com limites" | `[@so-2026-admirados]`, `[@so-2026-metodologia]` |
| `indice-tiobe-dezembro-2026` | Gráfico de barras | Pontuação e posição de quatro linguagens no índice TIOBE de dezembro de 2026. Seção "Critério 5: o mercado, em números e com limites" | `[@tiobe-2026]` |

## Capítulo 18. O presente e o futuro: conclusão e questões em aberto

| Arquivo | Tipo | O que mostra e onde entra | Fontes |
| --- | --- | --- | --- |
| `roteiro-oficial-do-net` | Diagrama de fluxo | O índice do roteiro oficial do .NET e os roteiros de cada repositório. Seção "O roteiro oficial" | `[@dotnet-roadmap]`, `[@dotnet-ml-roadmap]`, `[@dotnet-maui-roadmap]` |
