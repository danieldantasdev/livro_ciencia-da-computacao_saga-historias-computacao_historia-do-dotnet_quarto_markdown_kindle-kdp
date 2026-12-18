# Visão geral do repositório do livro

- **Pergunta que responde:** quem e o que fica ao redor do repositório do volume 2, *A História do .NET*?
- **Tipo:** contexto
- **Assunto:** visão geral
- **Descreve:** `README.md`, `CLAUDE.md`, `.github/workflows/`, `codigos-fontes/_quarto.yml`, `documentacoes/publicacao-kdp.md`
- **Última conferência:** 2026-12-18

```mermaid
---
config:
  c4:
    c4ShapeMargin: 100
    diagramMarginX: 40
    wrap: true
---
C4Context
    title Repositório do livro no seu contexto

    Enterprise_Boundary(ambiente, "danieldantasdev") {
        System(claude, "Claude Code", "Escreve o texto e o código, e abre os PRs")
        Person(daniel, "Daniel", "Autor; aprova cada PR e envia o livro à KDP")
        System(livro, "Livro .NET", "Texto em Quarto, exemplos testados e CI deste repositório")
        System(central, "Repositório central", "Workflows modelo, testes de livro e plugin base, na tag v2")
        System_Ext(kdp, "Amazon KDP", "Painel em que o EPUB e a capa são enviados")
        System_Ext(github, "GitHub", "Guarda os repositórios, o CI, as tarefas e os releases")
        Person_Ext(leitor, "Leitor", "Compra e lê o e-book")
        System(volume1, "Livro C#", "Volume 1 da saga, com a mesma estrutura; ainda não publicado")
    }

    Rel_L(daniel, claude, "Conversa e aprova")
    Rel_D(claude, livro, "Muda e abre PR")
    Rel_R(livro, central, "Chama os workflows")
    Rel_D(livro, kdp, "EPUB e capa, enviados pelo Daniel")
    Rel_D(central, github, "Publica tags")
    Rel_D(kdp, leitor, "Vende o e-book")
    Rel_D(github, volume1, "Guarda o irmão")

    UpdateLayoutConfig($c4ShapeInRow="2", $c4BoundaryInRow="1")
```

**Legenda:** padrão do C4 nível 1: pessoa, sistema do projeto e, em cinza, o que é de outro dono (a KDP, o GitHub e o leitor). A fronteira pontilhada é a conta `danieldantasdev`; o que é de fora fica dentro dela só para as setas saírem retas, porque o Mermaid curva as diagonais. Por isso cada par mostra só a relação principal: o GitHub também guarda este repositório e roda o CI dele, e o livro C# também chama os workflows do central, mas essas ligações ficam nas descrições das caixas. Fica de fora o miolo do livro (capítulos, figuras e exemplos), que está em `conteineres/da-fonte-ao-livro.md`, e o passo a passo do envio à KDP, em `processos/do-epub-ao-painel-da-kdp.md`.
