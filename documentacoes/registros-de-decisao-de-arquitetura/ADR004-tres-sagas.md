# ADR004: três sagas

- **Situação:** Aceito
- **Data:** 2026-12-23

## Contexto

O livro do C# e este eram os volumes 1 e 2 de uma única saga, "Histórias da Computação". O autor quer usar esse nome para os fundamentos (matemática, Turing, computador, algoritmos e estruturas de dados), que não são nem linguagem nem plataforma.

## Decisão

São três sagas:

- **Histórias da Computação:** os fundamentos.
- **Histórias das Linguagens de Programação:** *A História do C#*.
- **Histórias das Plataformas e Frameworks:** este livro, *A História do .NET*.

O número de cada volume fica como "[a verificar]" em todos os lugares, capa inclusive, e é definido antes da publicação.

## Consequências

- *A História do C#* passa a ser citado pelo volume e pelo título ("o volume [a verificar], *A História do C#*").
- Cada saga tem a própria série no painel da KDP.
- A identidade visual (ADR001 e ADR003) e o estilo dos diagramas (ADR002) continuam valendo para os dois livros; os títulos desses registros ficam como foram escritos.
- O repositório passa a `livro_ciencia-da-computacao_saga-historias-plataformas_historia-do-dotnet_quarto_markdown_kindle-kdp`, e o GitHub Project leva o mesmo nome. As capas alternativas não mudam. A pasta da capa passa de `volume-2/` para `codigos-fontes/capa/volume-a-verificar/`.
- Os nomes novos são longos, e por isso o número do volume sai da linha da saga e vai para a linha do autor, no `modelo.svg`.
- A coleção "Biblioteca de Computação" sai da capa, dos metadados e do repositório: a hierarquia começa em "Ciência da Computação", e a linha do topo da capa traz só a categoria.
- A marca "[a verificar]" aparece para quem lê: o livro não pode ser publicado com ela.
