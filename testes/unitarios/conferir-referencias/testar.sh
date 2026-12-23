#!/bin/sh
# Testa codigos-fontes/scripts/conferir-referencias.sh com textos de exemplo.
# Uso, a partir da raiz do repositório: sh testes/unitarios/conferir-referencias/testar.sh

script=codigos-fontes/scripts/conferir-referencias.sh
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
falhas=0

caso() { # descrição, status esperado, linhas do texto
  descricao=$1; esperado=$2; shift 2
  printf '%s\n' "$@" >"$tmp/t.qmd"
  sh "$script" "$tmp/t.qmd" >/dev/null 2>&1; obtido=$?
  if [ "$esperado" = "$obtido" ]; then echo "ok: $descricao"; else echo "FALHOU: $descricao (esperado $esperado, obtido $obtido)"; falhas=$((falhas + 1)); fi
}

caso "referência cruzada passa" 0 'Visto no capítulo [-@sec-a] e no apêndice [-@sec-apx-b].'
caso "capítulo digitado falha" 1 'Visto no capítulo 3.'
caso "plural e maiúscula falham" 1 'Capítulos 1 e 2 tratam disso.'
caso "abreviação em título falha" 1 '### C# 1.0 (cap. 4)'
caso "apêndice com letra falha" 1 'Veja o apêndice B.'
caso "apêndice seguido de palavra passa" 0 'O apêndice Alfa e o apêndice Dois não são letras.'
caso "a preposição depois de capítulo passa" 0 'Atualizar o capítulo a cada versão e o apêndice e o glossário.'
caso "coluna Cap. com número falha" 1 '| Data | Cap. |' '| --- | --- |' '| 1969 | 2 |'
caso "coluna Capítulos com dois números falha" 1 '| Parte | Capítulos |' '| --- | --- |' '| I | 1 e 2 |'
caso "coluna Cap. com referência passa" 0 '| Data | Cap. |' '| --- | --- |' '| 1969 | [-@sec-a] |'
caso "número em outra coluna passa" 0 '| Capítulo | Entradas |' '| --- | --- |' '| [-@sec-a] | 12 |'
caso "bloco de código passa" 0 '```' '// capítulo 3' '```'
caso "código em linha passa" 0 'O texto `capítulo 3` é literal.'
caso "descrição de figura passa" 0 '![Figura do capítulo 3](f.png)'
caso "capítulo de outra obra passa" 0 'Ver o capítulo 2 de *The Design of C++* e o capítulo 4 da obra.'

caso "número depois de referência na lista falha" 1 'Os capítulos [-@sec-a] a 9 tratam disso.'
caso "letra depois de referência na lista falha" 1 'Os apêndices [-@sec-apx-a] e B.'
caso "número na linha de baixo falha" 1 'Visto no capítulo' '3, adiante.'
caso "palavra no fim da linha sem número passa" 0 'Visto no capítulo' '[-@sec-a].'
caso "tabela em título falha" 1 '### Exemplo 1: ler a @tbl-x'
caso "figura em título falha" 1 '## Ler a @fig-x'
caso "tabela no texto passa" 0 'Pela @tbl-x, veja a @fig-y.'
caso "referência em título falha" 1 '### C# 1.0 (capítulo [-@sec-a])'
caso "célula com referência e número falha" 1 '| Data | Cap. |' '| --- | --- |' '| 1969 | [-@sec-a] e 9 |'

sh "$script" "$tmp/nao-existe.qmd" >/dev/null 2>&1; obtido=$?
if [ "$obtido" = 2 ]; then echo "ok: arquivo ausente dá status 2"; else echo "FALHOU: arquivo ausente"; falhas=$((falhas + 1)); fi

[ "$falhas" -eq 0 ] && echo "todos os testes passaram" || { echo "$falhas falha(s)"; exit 1; }
