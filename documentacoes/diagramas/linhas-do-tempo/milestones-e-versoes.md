# Milestones e versões dos dois livros

- **Pergunta que responde:** que versões de cada livro da saga já saíram, e quais milestones vêm depois?
- **Tipo:** linha do tempo
- **Assunto:** publicação
- **Descreve:** o `CHANGELOG.md`, o `ROADMAP.md` e as milestones deste repositório (volume 2, *A História do .NET*) e do volume 1 (*A História do C#*) no GitHub
- **Última conferência:** 2026-12-19

```mermaid
timeline
    title Milestones e versões dos dois livros
    section .NET, lançadas
        14 de dezembro de 2026 : v0.1.0 Estrutura inicial : v0.2.0 Parte I
        15 de dezembro de 2026 : v0.3.0 Parte II : v0.4.0 Parte III : v0.5.0 Parte IV : v0.6.0 Parte V
        16 de dezembro de 2026 : v0.7.0 Apêndices : v0.8.0 Revisão geral
        18 de dezembro de 2026 : v0.9.0 Testes : v1.0.0 Diagramas : v1.1.0 Verificação de links
    section .NET, planejadas
        31 de agosto de 2027 : v1.2.0 Alinhamento com o C#
        15 de setembro de 2027 : v1.3.0 Rascunho na KDP
        30 de setembro de 2027 : v1.4.0 Publicação em produção
    section C#, lançadas
        14 de dezembro de 2026 : v0.1.0 Estrutura inicial
        17 de dezembro de 2026 : v0.2.0 Parte I : v0.3.0 Parte II : v0.4.0 Parte III : v0.5.0 Parte IV
        18 de dezembro de 2026 : v0.6.0 Parte V : v0.7.0 Parte VI : v0.8.0 Apêndices : v0.9.0 Revisão geral : v1.0.0 Testes : v1.1.0 Diagramas
    section C#, planejadas
        30 de setembro de 2027 : v1.2.0 Verificação de links
        31 de outubro de 2027 : v1.3.0 Alinhamento com o .NET
        15 de novembro de 2027 : v1.4.0 Rascunho na KDP
        30 de novembro de 2027 : v1.5.0 Publicação em produção
```

**Legenda:** cada coluna é uma data; nas seções "lançadas" é o dia em que o `CHANGELOG.md` fechou a versão e o `publicar.yml` criou a tag, e nas seções "planejadas" é a data de entrega da milestone no GitHub. A versão acompanha a milestone: toda versão lançada tem uma milestone com o mesmo número e o mesmo tema. Os dois livros têm os mesmos temas, na mesma ordem, mas o C# tem uma versão a mais, porque a Parte VI e os apêndices saem em versões separadas (v0.7.0 e v0.8.0); por isso, da v0.9.0 em diante o número do C# é um acima do do .NET (a Revisão geral é a v0.8.0 no .NET e a v0.9.0 no C#). O Rascunho na KDP (v1.3.0 no .NET e v1.4.0 no C#) é o rascunho completo no painel da KDP: o release dele não significa livro à venda, e a publicação em produção é a última versão de cada livro (v1.4.0 no .NET, tarefa #188, e v1.5.0 no C#, tarefa #69). Os dois livros têm a mesma ordem nos últimos temas: Verificação de links, Alinhamento, Rascunho na KDP e Publicação em produção. Fica de fora o calendário do .NET, que é o apêndice A do livro, e não este diagrama.
