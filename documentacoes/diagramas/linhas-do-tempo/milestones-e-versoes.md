# Milestones e versões dos dois livros

- **Pergunta que responde:** que versões de cada livro da saga já saíram, e quais milestones vêm depois?
- **Tipo:** linha do tempo
- **Assunto:** publicação
- **Descreve:** o `CHANGELOG.md`, o `ROADMAP.md` e as milestones deste repositório (volume 2, *A História do .NET*) e do volume 1 (*A História do C#*) no GitHub
- **Última conferência:** 2026-12-18

```mermaid
timeline
    title Milestones e versões dos dois livros
    section .NET, lançadas
        14 de dezembro de 2026 : v0.1.0 Estrutura inicial : v0.2.0 Parte I
        15 de dezembro de 2026 : v0.3.0 Parte II : v0.4.0 Parte III : v0.5.0 Parte IV : v0.6.0 Parte V e revisão geral
        18 de dezembro de 2026 : v1.0.0 Diagramas : v1.1.0 Publicação KDP
    section .NET, planejadas
        31 de agosto de 2027 : v1.2.0 Verificação de links
        30 de setembro de 2027 : v1.3.0 Publicação em produção
    section C#, lançadas
        14 de dezembro de 2026 : v0.1.0 Estrutura inicial
        17 de dezembro de 2026 : v0.2.0 Parte I : v0.3.0 Parte II : v0.4.0 Parte III : v0.5.0 Parte IV
        18 de dezembro de 2026 : v0.6.0 Parte V : v0.7.0 Parte VI
    section C#, planejadas
        20 de setembro de 2027 : v1.1.0 Diagramas
        30 de setembro de 2027 : v1.2.0 Publicação KDP
        31 de outubro de 2027 : v1.3.0 Verificação de links
        30 de novembro de 2027 : v1.4.0 Publicação em produção
```

**Legenda:** cada coluna é uma data; nas seções "lançadas" é o dia em que o `CHANGELOG.md` fechou a versão e o `publicar.yml` criou a tag, e nas seções "planejadas" é a data de entrega da milestone no GitHub. A versão acompanha a milestone: toda versão lançada tem uma milestone com o mesmo número e o mesmo tema. Os temas de Testes até a Publicação em produção têm os mesmos nomes nos dois livros, mas o número muda, porque o C# tem uma parte a mais. A v1.1.0 do .NET e a v1.2.0 do C# são o rascunho completo no painel da KDP: o release delas não significa livro à venda, e a publicação em produção é a última versão de cada livro (tarefa #188 no .NET e #69 no C#). Há duas exceções, milestones fechadas sem tag e sem seção no `CHANGELOG.md`, por isso fora do desenho: a v0.9.0 Testes do .NET e a v1.0.0 Testes do C#, cujo trabalho já saiu em releases anteriores. Apêndices e revisão geral não têm milestone própria pelo mesmo motivo: o trabalho saiu na v0.6.0 do .NET e na v0.7.0 do C#. A v1.2.0 do .NET já não tem tarefa aberta, mas a versão ainda não foi fechada. A numeração do C# é a decidida em 18/12/2026; enquanto o volume 1 não aplicar a troca, as milestones dele ainda têm os nomes antigos. Fica de fora o calendário do .NET, que é o apêndice A do livro, e não este diagrama.
