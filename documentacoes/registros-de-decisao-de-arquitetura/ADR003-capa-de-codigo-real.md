# ADR003: capa de código real

- **Situação:** Aceito
- **Data:** 2026-12-20
- **Tarefa:** #245
- **Alterado pelo [ADR004](ADR004-tres-sagas.md):** o número do volume passa para a linha do autor, e a linha do topo traz só a categoria, sem a coleção.

## Contexto

O [ADR001](ADR001-identidade-visual-da-saga.md) fixou a capa como tipografia sobre fundo índigo em degradê, com uma forma geométrica por volume (no volume 2, a linha do tempo). Revendo a capa antes do envio à KDP, o autor achou-a artificial e distante da especialidade do livro, e quis o título no alto e uma imagem grande embaixo, como nas capas de livro técnico; da referência, só a organização foi aproveitada, sem animal, ilustração, moldura nem faixa de outra editora. A KDP ainda está em rascunho, então trocar a capa agora não obriga a refazer capa publicada. Depois que o volume 1 usar a mesma identidade, mudá-la fica caro.

## Opções consideradas

As variantes foram construídas e comparadas em 20/12/2026 (tarefa #243), e todas ficam guardadas em `codigos-fontes/capa/alternativas/`:

1. **A, código real:** o programa "Olá, .NET" em CIL, com números de linha, `.entrypoint` em destaque e o `dotnet run` com a saída. É a mais ligada à especialidade do livro e a que menos parece imagem gerada. Há duas versões de cor:
   - **A3, em índigo e lilás:** continua a identidade da saga (fundo índigo, texto claro, destaque lilás); em miniatura tem menos contraste que a clara.
   - **A, em fundo claro:** a de maior contraste em miniatura; rompe com o índigo do ADR001.
2. **A ajustada (A2):** foco na linha `ldstr`, em fonte grande. Descartada: sem o foco, a primeira lê melhor.
3. **B, desenho técnico:** cinco faixas (C#, Roslyn, CIL, CLR, sistema operacional) em índigo liso. Segura quanto à licença, mas lembra o gráfico genérico de antes e os rótulos não leem em miniatura.
4. **C, gravura:** gravura do Magot, licenciada CC BY 4.0 (Wellcome Collection). A mais legível de longe e a que menos diz ".NET"; exige crédito na página de direitos, muda a regra "sem imagem de terceiros" da KDP e é a variante mais próxima do estilo da capa que serviu de referência.

## Decisão

- Vale a opção A, na versão em **índigo e lilás (A3)**, "por enquanto", como pediu o autor; a versão clara fica pronta nas alternativas para uma troca futura.
- Estrutura fixa, de cima para baixo: linha da coleção e da categoria ("Biblioteca de Computação · Ciência da Computação"), título, linha de apoio, bloco de código do volume, faixa da saga (saga e número do volume) e autor. O que muda por volume é o bloco de código (`codigo.svg`), a **cor do volume** e os textos.
- Fundo índigo liso `#1A0F3D` (sem degradê), texto `#F4EFFF`, destaque lilás `#B794F6` como **cor do volume** (linha da coleção, trechos de código em destaque, o filete da faixa da saga e a faixa da saga), os demais filetes e o comentário em `#9C8FC4` e números de linha em `#6F5FA3`.
- Título com serifa (Source Serif 4, negrito), apoio e textos da capa sem serifa (Inter) e o código em JetBrains Mono, as três com licença OFL 1.1.
- O volume 2 mostra o programa em CIL, no formato do exemplo da documentação da Microsoft para o `ilasm`; é um recorte, sem as diretivas `.assembly`.
- Mantém do ADR001: a capa é um SVG (`modelo.svg` mais os dados do volume) exportado em JPEG de 1600 x 2560 px; a capa é original e não usa o logotipo do .NET; o roxo da saga (`#5B3BB0`) como cor de títulos, links e tabelas do miolo; a fonte do título vale só para a capa; as fontes ficam no repositório com a licença da OFL.

## Consequências

- Substitui o ADR001 no que toca à capa (forma, degradê e paleta); o que ele fixou para o miolo continua valendo, e o [ADR002](ADR002-estilo-dos-diagramas-da-saga.md), que se apoia nele, não muda.
- O volume 1 reaproveitou o modelo: bastou uma pasta `volume-1` com os dados, o `codigo.svg` (o programa em C#) e `sh gerar-capa.sh volume-1`. Cada livro guarda a sua cópia do `modelo.svg`, do `gerar-capa.sh` e das fontes, porque são repositórios separados; em 20/12/2026 o `modelo.svg` e as fontes (os TTF e as licenças) são idênticos nos dois (mesmo md5), e o `gerar-capa.sh` só difere nos comentários e na mensagem de uso (o nome do volume e o da alternativa de exemplo). A tarefa #259 daqui endurece o `gerar-capa.sh` (teste e leitura do `dados.env` sem executá-lo); quando entrar, o script do volume 1 passa a divergir no código, até a mesma mudança ser levada para lá.
- Atualização de 21/12/2026: o `gerar-capa.sh` passou a ter fonte única no repositório central (ADR013); cada livro guarda uma cópia igual, conferida pela regra 9 de arquitetura, e a divergência do script, descrita acima, deixou de existir. O `modelo.svg` e as fontes continuam como descrito, um por livro.
- Risco de divergência: uma mudança no modelo, no script ou nas fontes feita num livro não chega ao outro sozinha, e as duas capas deixam de ser da mesma família. Por isso a mudança é feita num livro, levada ao outro por uma tarefa própria (pedido à sessão do outro repositório) e conferida pelo md5 do `modelo.svg` e das fontes (`md5 codigos-fontes/capa/modelo.svg codigos-fontes/capa/fontes/*` nos dois clones) e por `diff` do `gerar-capa.sh`; as cores, os textos e o `codigo.svg` são de cada volume e não entram nessa conferência.
- O PDF segue abrindo com a capa em página inteira sobre o índigo `#1A0F3D`, que é o fundo dela; nada muda no `_quarto.yml`.
- A miniatura da capa na loja da Amazon não foi vista; o contraste do lilás sobre índigo em tamanho pequeno deve ser conferido no painel da KDP antes do envio (na #188), e a versão clara é a troca à mão.
- Porta sem volta: trocar uma capa já enviada à KDP depois da publicação do volume 1. Enquanto o livro está em rascunho, a troca é livre.
- As alternativas ficam em `codigos-fontes/capa/alternativas/`, com o crédito da gravura em `CREDITOS.md`; adotar uma delas é uma tarefa nova, com um ADR que substitua este.
