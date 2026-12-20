# ADR003: capa de código real em fundo claro

- **Situação:** Proposto
- **Data:** 2026-12-20
- **Tarefa:** #245

## Contexto

O [ADR001](ADR001-identidade-visual-da-saga.md) fixou a capa como tipografia sobre fundo índigo em degradê, com uma forma geométrica por volume (no volume 2, a linha do tempo). Revendo a capa antes do envio à KDP, o autor achou-a artificial e distante da especialidade do livro, e quis o título no alto e uma imagem grande embaixo, como nas capas de livro técnico; da referência, só a organização foi aproveitada, sem animal, ilustração, moldura nem faixa de outra editora. A KDP ainda está em rascunho, então trocar a capa agora não obriga a refazer capa publicada. Depois que o volume 1 usar a mesma identidade, mudá-la fica caro.

## Opções consideradas

As variantes foram construídas e comparadas em 20/12/2026 (tarefa #243), e todas ficam guardadas em `codigos-fontes/capa/alternativas/`:

1. **A, código real em fundo claro:** o programa "Olá, .NET" em IL, com números de linha, `.entrypoint` em destaque e o `dotnet run` com a saída. É a mais ligada à especialidade do livro e a que menos parece imagem gerada; em miniatura o título lê bem e o código vira uma textura reconhecível.
2. **A em roxo (A3):** a mesma capa em índigo e lilás. Fica mais perto da identidade anterior, mas o código lilás sobre índigo tem menos contraste em miniatura.
3. **A ajustada (A2):** foco na linha `ldstr`, em fonte grande. Descartada: sem o foco, a primeira lê melhor.
4. **B, desenho técnico:** cinco faixas (C#, Roslyn, IL, CLR, sistema operacional) em índigo liso. Segura quanto à licença, mas lembra o gráfico genérico de antes e os rótulos não leem em miniatura.
5. **C, gravura:** gravura do Magot, licenciada CC BY 4.0 (Wellcome Collection). A mais legível de longe e a que menos diz ".NET"; exige crédito na página de direitos, muda a regra "sem imagem de terceiros" da KDP e é a variante mais próxima do estilo da capa que serviu de referência.

## Decisão

- Vale a opção A: o título no alto, o bloco de código do volume ao centro e embaixo, com a saída do programa, a **faixa da saga** e o autor.
- Fundo off-white `#F7F4EC`, texto em tinta `#1A0F3D` e o roxo da saga `#5B3BB0` como **cor do volume** (filetes, trechos de código em destaque, faixa da saga e linha da coleção); comentário em `#8A80A8` e números de linha em `#B3A9D0`.
- Título com serifa (Source Serif 4, negrito), apoio e textos da capa sem serifa (Inter) e o código em JetBrains Mono, as três com licença OFL 1.1.
- Estrutura fixa, de cima para baixo: linha da coleção e da categoria ("Biblioteca de Computação · Ciência da Computação"), título, linha de apoio, bloco de código do volume, faixa da saga (saga e número do volume) e autor. O que muda por volume é o bloco de código (`codigo.svg`), a cor do volume e os textos.
- O volume 2 mostra o programa em IL (CIL), no formato do exemplo da documentação da Microsoft para o `ilasm`; é um recorte, sem as diretivas `.assembly`.
- Mantém do ADR001: a capa é um SVG (`modelo.svg` mais os dados do volume) exportado em JPEG de 1600 x 2560 px; a capa é original e não usa o logotipo do .NET; o roxo da saga (`#5B3BB0`) como cor de títulos, links e tabelas do miolo; a fonte do título vale só para a capa; as fontes ficam no repositório com a licença da OFL.

## Consequências

- Substitui o ADR001 no que toca à capa (fundo, forma e paleta); o que ele fixou para o miolo continua valendo, e o [ADR002](ADR002-estilo-dos-diagramas-da-saga.md), que se apoia nele, não muda.
- O volume 1 reaproveita o modelo: basta uma pasta `volume-1` com os dados, o `codigo.svg` (o programa em C#) e `sh gerar-capa.sh volume-1`.
- O PDF abre com a capa em página inteira sobre o fundo da própria capa (`#F7F4EC`), para as faixas laterais do A5 não ficarem escuras.
- A capa clara pode se confundir com o fundo claro das páginas da loja; a miniatura na loja não foi vista, e deve ser conferida no painel da KDP antes do envio (na #188).
- Porta sem volta: trocar uma capa já enviada à KDP depois da publicação do volume 1. Enquanto o livro está em rascunho, a troca é livre.
- As alternativas ficam em `codigos-fontes/capa/alternativas/`, com o crédito da gravura em `CREDITOS.md`; adotar uma delas é uma tarefa nova, com um ADR que substitua este.
