# Capas alternativas do volume [a verificar]

Na reformulação da capa, o Daniel pediu as variantes lado a lado para escolher. A escolhida é a **A, código real**, na versão em índigo e lilás (**A3**), que virou a capa deste livro (ADR003) e é gerada pelo `modelo.svg`, "por enquanto"; as outras, inclusive a versão clara da A, ficam aqui, versionadas, para uma troca futura sem refazer o trabalho. A A3, a em uso, também fica na pasta, e as prévias das variantes A (A, A2 e A3) desligam as ligaduras da JetBrains Mono, como o modelo. Todas seguem o mesmo esqueleto (título no alto, imagem grande embaixo, faixa da saga fina e autor no pé) e têm 1600 x 2560 px.

| Arquivo | O que mostra | Fundo | Situação |
| --- | --- | --- | --- |
| `a-codigo-real` | Programa "Olá, .NET" em CIL, com números de linha, `.entrypoint` em destaque e o `dotnet run` com a saída | off-white `#F7F4EC` | Alternativa: a versão clara, pronta para uma troca |
| `a3-codigo-real-roxa` | A mesma capa, em índigo e lilás, com as cores da saga | índigo `#1A0F3D` | Escolhida (é a capa em uso; o modelo gera a mesma imagem, e a prévia é idêntica ao `volume-a-verificar/capa.jpg`) |
| `a2-codigo-real-ajustada` | A mesma ideia com foco na linha `ldstr "Olá, .NET"`, em fonte grande, e o resto do código discreto | off-white `#F7F4EC` | Descartada: sem o foco, a primeira lê melhor |
| `b-desenho-tecnico` | Cinco faixas empilhadas (C#, Roslyn, CIL, CLR/JIT/GC, sistema operacional) com as chaves de compilação e execução | índigo liso `#1A0F3D` | Alternativa |
| `c-gravura` | Gravura do Magot (*Macaca sylvanus*), em vinheta | creme `#EDE3CC` | Alternativa; exige crédito, veja [CREDITOS.md](CREDITOS.md) |
| `d-degrade-linha-do-tempo` | A capa anterior: tipografia sobre degradê índigo, com a linha do tempo do .NET (ADR001) | degradê índigo `#2B1660`, `#1A0F3D` e `#0F0826` | Alternativa; foi a capa em uso até 20/12/2026 |

Cada variante tem o SVG (`NOME.svg`) e a prévia (`NOME.jpg`). O roxo do miolo `#5B3BB0` é a cor de família nas capas claras; nas escuras o destaque é o lilás `#B794F6`.

## Como refazer a prévia

```sh
cd codigos-fontes/capa
sh gerar-capa.sh alternativas/c-gravura
```

O script exige macOS (`qlmanage` e `sips`). A `c-gravura.svg` leva a gravura embutida (3,4 MB), então a imagem aparece em qualquer visualizador. Os SVG apontam para as fontes de `../fontes/` por caminho relativo: abertos direto num navegador, com a pasta `capa` servida (por exemplo `python3 -m http.server` dentro de `codigos-fontes/capa`), mostram as fontes certas; num visualizador que não lê arquivo ao lado, o texto cai na fonte padrão. O Quick Look não carrega arquivo externo; por isso o `gerar-capa.sh` troca os caminhos das fontes por dados embutidos antes de exportar o JPEG.

## Para trocar a capa em uso

Uma alternativa vira a capa de verdade passando o conteúdo dela para o `modelo.svg` e os textos para o `dados.env` e o `codigo.svg` do volume, por uma tarefa própria e um ADR que substitua o [ADR003](../../../documentacoes/registros-de-decisao-de-arquitetura/ADR003-capa-de-codigo-real.md). Trocar a capa já enviada à KDP é porta sem volta (veja `documentacoes/publicacao-kdp.md`). A `c-gravura` ainda muda a regra "sem fotografia, ilustração nem logotipo de terceiros" da tabela de decisões da KDP.

## O trecho de CIL

O programa das variantes A segue a forma do exemplo da página "*Ilasm.exe (IL Assembler)*" da documentação da Microsoft (`.entrypoint` dentro do método, `ldstr` e `call void [assembly]System.Console::WriteLine(string)`); a quebra da chamada em duas linhas é só espaço em branco, que o CIL aceita. É um recorte: faltam as diretivas `.assembly` para montá-lo com o `ilasm`. Isso não foi montado nem executado.
