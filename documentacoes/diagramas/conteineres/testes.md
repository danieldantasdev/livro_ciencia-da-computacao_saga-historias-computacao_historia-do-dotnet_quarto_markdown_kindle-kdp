# Testes do livro

- **Pergunta que responde:** onde vive cada tipo de teste do livro, e o que vem do repositório central?
- **Tipo:** contêineres
- **Assunto:** testes
- **Descreve:** `.github/workflows/livro.yml`, `testes/`, `codigos-fontes/codigo/`, `codigos-fontes/templates/ajustar-epub.sh`, `codigos-fontes/capa/gerar-capa.sh`
- **Última conferência:** 2026-12-22

```mermaid
---
config:
  c4:
    c4ShapeMargin: 100
    diagramMarginX: 40
    wrap: true
---
C4Container
    title Testes do livro

    Container(ajuste, "Ajuste do EPUB", "templates/ajustar-epub.sh", "O script que o teste unitário exercita")
    Container(livro, "CI do livro", "livro.yml, job testes", "Chama o modelo com os SDKs do .NET 8 e 10")
    Container_Ext(regras, "Regras de arquitetura", "regra-01 a regra-09, em sh", "Do repositório central; a 7 só roda com REGRAS_OPCIONAIS=1, e este livro não a liga; a 9 (cópia do gerar-capa.sh) roda com regra-capa: true, ligada aqui")
    Container(unitarios, "Testes unitários", "testes/unitarios/, em sh", "ajustar-epub/testar.sh, com um EPUB mínimo, e os testes dos outros scripts")
    Container_Ext(modelo, "Modelo de testes", "modelo-testes-livro.yml@v2", "Do repositório central; jobs de unitários, integração e arquitetura, e o job opcional diagramas, que renderiza os diagramas com o mmdc")
    Container(arquitetura, "Job de arquitetura", "executar-arquitetura.sh", "Roda as regras sobre este livro")
    Container(exemplos, "Exemplos de código", "codigo/", "18 pastas de projetos .NET")
    Container(integracao, "Testes de integração", "testes/integracoes/, em xUnit", "Copia cada exemplo para uma pasta temporária, roda o dotnet e confere a saída que o capítulo mostra")
    Container(semteste, "Exemplos sem teste", "testes/exemplos-sem-teste.txt", "O exemplo do capítulo 18, que lê a internet, com o motivo")

    Rel_D(livro, modelo, "Chama na tag v2")
    Rel_L(modelo, unitarios, "Job unitários")
    Rel_R(modelo, arquitetura, "Job arquitetura")
    Rel_D(modelo, integracao, "Job integração")
    Rel_U(unitarios, ajuste, "Testa")
    Rel_D(regras, arquitetura, "Baixadas do central")
    Rel_L(integracao, exemplos, "Copia e roda")
    Rel_D(arquitetura, semteste, "A regra 4 lê")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```

**Legenda:** padrão do C4 nível 2. As caixas cinzas são do repositório central; as demais são deste livro. Toda seta é horizontal ou vertical, porque o Mermaid curva as diagonais. O `testes/arquiteturas/` do livro está vazio, porque as regras de arquitetura vêm todas do central. A regra 4 confere que todo exemplo de `codigo/` tem teste ou está em `exemplos-sem-teste.txt`; por isso a seta do job de arquitetura vai até esse arquivo, e não até `codigo/`. Do capítulo 14 só o programa é testado, e não a publicação com Native AOT. Fica de fora a ordem das chamadas, que está em `sequencias/job-de-integracao-no-ci.md`.
