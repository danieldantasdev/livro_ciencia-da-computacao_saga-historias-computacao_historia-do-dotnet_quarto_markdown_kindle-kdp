# Histórico de mudanças

Todas as mudanças relevantes deste projeto ficam registradas aqui. O formato segue a ideia do [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/), e as versões seguem o [Versionamento Semântico](https://semver.org/lang/pt-BR/).

Cada versão corresponde a uma milestone `vX.Y.Z · Tema` e a uma release no GitHub. Seções usadas: **Adicionado**, **Alterado**, **Corrigido**, **Removido**, **Obsoleto** e **Segurança**.

## [Não lançado]

### Adicionado

- Apêndices A a D (linha do tempo, recursos por versão, glossário e fontes) no sumário, com os arquivos em `codigos-fontes/apendices/` registrados no `_quarto.yml`.

### Alterado

- Workflows do livro na versão 2 do repositório central: o `livro` gera o EPUB e o PDF em cada PR, o `publicar` cria a tag e o release com os dois arquivos depois do merge na `main`, e o `changelog` chama o modelo compartilhado.

## [0.1.0] · Estrutura inicial - 2026-12-14

### Adicionado

- Estrutura inicial do repositório: README, CLAUDE.md, licença, guias de contribuição, conduta, segurança, suporte e governança, modelos de issue e de PR, e proteção local da `main`.
- Título do livro e posição na série (Biblioteca de Computação › Ciência da Computação › Histórias da Computação, volume 2) nos metadados do Quarto e no README.
- Sumário aprovado do livro (18 capítulos em cinco partes), com objetivos de aprendizagem, estimativa de páginas e cronograma, em `documentacoes/sumario.md`.
- Arquivos `.qmd` dos 18 capítulos com o esqueleto padrão e os objetivos, e a lista de capítulos no `_quarto.yml` organizada por partes.
- Glossário inicial com os termos centrais da plataforma (CLR, CIL, JIT, BCL, CTS, CLS, AOT, GC, LTS, SDK, NuGet e Roslyn).
- Lista de fontes a pesquisar em `documentacoes/fontes-a-pesquisar.md`.
- Comandos de compilação, pré-visualização e validação do EPUB no CLAUDE.md.
- ROADMAP preenchido com as milestones até a v1.0.0.

