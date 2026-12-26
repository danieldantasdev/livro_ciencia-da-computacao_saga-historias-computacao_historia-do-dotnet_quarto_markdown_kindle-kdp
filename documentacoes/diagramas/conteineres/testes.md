# Testes do livro

- **Pergunta que responde:** onde vive cada tipo de teste do livro, e o que vem do repositório central?
- **Tipo:** contêineres
- **Assunto:** testes
- **Descreve:** `.github/workflows/livro.yml`, `testes/`, `codigos-fontes/codigo/`, `codigos-fontes/scripts/`, `codigos-fontes/templates/ajustar-epub.sh`, `codigos-fontes/capa/gerar-capa.sh`
- **Última conferência:** 2026-12-25

```mermaid
flowchart TD
    ci["CI do livro<br/>livro.yml, jobs testes e termos"]

    subgraph central["Do central, tag v2"]
        modelo["modelo-testes-livro.yml<br/>jobs unitários, integração, arquitetura, conferências e diagramas"]
        regras["Regras de arquitetura<br/>regra-01 a regra-09, em sh"]
        conferencias["Conferências do central<br/>termos, apêndices e referências"]
    end

    subgraph repo["Repositório do livro"]
        integracao["testes/integracoes/, em xUnit"]
        exemplos["codigos-fontes/codigo/<br/>18 pastas de projetos .NET"]
        semteste["testes/exemplos-sem-teste.txt<br/>o exemplo do capítulo 18, com o motivo"]
        unitarios["testes/unitarios/<br/>um testar.sh por script"]
        scripts["codigos-fontes/scripts/conferir-*.sh<br/>sete conferências do texto e dos documentos"]
        outros["Outros scripts<br/>ajuste do EPUB, capa e desenho dos diagramas"]
        texto["Texto, referencias.bib<br/>e documentos"]
    end

    ci -->|job testes| modelo
    modelo -->|job integração| integracao
    integracao -->|copia e roda| exemplos
    modelo -->|job arquitetura| regras
    regras -->|a regra 4 lê| semteste
    modelo -->|job unitários| unitarios
    unitarios -->|testam| scripts
    unitarios -->|testam| outros
    ci -->|job termos| scripts
    modelo -->|job conferências| conferencias
    conferencias -->|leem| texto
    scripts -->|leem| texto

    classDef fora fill:#eeeeee,stroke:#777777
    class modelo,regras,conferencias fora
```

**Legenda:** as caixas cinzas são do repositório central, e as demais são deste livro. O job `termos` roda os sete `conferir-*.sh` do livro sobre o texto e os documentos em cada PR, e também o teste do filtro `referencia-inteira.lua`, que precisa do Quarto; os testes unitários conferem esses scripts. As conferências de termos, apêndices e referências vêm do central e rodam no job de conferências do modelo. O job `testes` chama o modelo com os SDKs do .NET 8 e 10; o job de diagramas renderiza os arquivos de `documentacoes/diagramas/` com o `mmdc`. A regra 7 só roda com `REGRAS_OPCIONAIS=1`, e este livro não a liga; a 9 (cópia do `gerar-capa.sh`) roda com `regra-capa: true`, ligada aqui. O `testes/arquiteturas/` do livro está vazio, porque as regras vêm todas do central. A regra 4 confere que todo exemplo de `codigo/` tem teste ou está em `exemplos-sem-teste.txt`. Do capítulo 14 só o programa é testado, e não a publicação com Native AOT. A ordem das chamadas da integração está em `sequencias/job-de-integracao-no-ci.md`.
