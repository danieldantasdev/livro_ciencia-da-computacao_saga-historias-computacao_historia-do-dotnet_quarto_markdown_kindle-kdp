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
        15 de dezembro de 2026 : v0.3.0 Parte II : v0.4.0 Parte III : v0.5.0 Parte IV : v0.6.0 Parte V
        16 de dezembro de 2026 : v0.7.0 Apêndices : v0.8.0 Revisão geral
        18 de dezembro de 2026 : v0.9.0 Testes : v1.0.0 Diagramas : v1.1.0 Rascunho na KDP
    section .NET, planejadas
        31 de agosto de 2027 : v1.2.0 Verificação de links
        30 de setembro de 2027 : v1.3.0 Publicação em produção
    section C#, lançadas
        14 de dezembro de 2026 : v0.1.0 Estrutura inicial
        17 de dezembro de 2026 : v0.2.0 Parte I : v0.3.0 Parte II : v0.4.0 Parte III : v0.5.0 Parte IV
        18 de dezembro de 2026 : v0.6.0 Parte V : v0.7.0 Parte VI e apêndices : v1.0.0 Diagramas
    section C#, planejadas
        5 de setembro de 2027 : v0.8.0 Revisão geral
        30 de setembro de 2027 : v1.1.0 Rascunho na KDP
        31 de outubro de 2027 : v1.2.0 Verificação de links
        30 de novembro de 2027 : v1.3.0 Publicação em produção
```

**Legenda:** cada coluna é uma data; nas seções "lançadas" é o dia em que o `CHANGELOG.md` fechou a versão e o `publicar.yml` criou a tag, e nas seções "planejadas" é a data de entrega da milestone no GitHub. A versão acompanha a milestone: toda versão lançada tem uma milestone com o mesmo número e o mesmo tema. Os dois livros têm a mesma lista de versões, da 0.1.0 à 1.3.0, e só a 0.7.0 muda de nome, porque o C# tem a Parte VI. Em cada livro, toda versão lançada tem uma milestone com o mesmo número e o mesmo tema. A v1.1.0 é o rascunho completo no painel da KDP: o release dela não significa livro à venda, e a publicação em produção é a v1.3.0 (tarefa #188 no .NET e #69 no C#). A v0.9.0 Testes do C# está fechada, mas ainda sem tag, e a v0.8.0 Revisão geral dele só sai quando a tarefa #25 terminar. A v1.2.0 do .NET já não tem tarefa aberta, mas a versão ainda não foi fechada. Fica de fora o calendário do .NET, que é o apêndice A do livro, e não este diagrama.
