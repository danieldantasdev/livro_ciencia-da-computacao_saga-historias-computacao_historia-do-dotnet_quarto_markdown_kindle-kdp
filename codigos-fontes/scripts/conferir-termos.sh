#!/bin/sh
# Procura nos capítulos, nos apêndices e no prefácio os termos que a coluna "Evitar" do glossário manda não usar.
# Uso: conferir-termos.sh [glossário] [pasta] [capítulos-com-aviso] [termos-ignorados]
# Achado em capítulo falha (status 1), salvo capítulo da lista "com aviso", que só avisa.
# Termo de "Evitar" com condição entre parênteses fica de fora, e o revisor confere.
# O termo estrangeiro em itálico (*termo*) é a forma permitida na primeira ocorrência, e por isso o texto entre asteriscos não é conferido.
# Sem a pasta como argumento, lê os capítulos, os apêndices (menos o C, que cita de propósito os termos a evitar) e o
# prefácio (index.qmd). Não vê a forma errada que o glossário não lista.
# A lista de ignorados guarda o termo que também é palavra comum do português; um por linha.

glossario=${1:-documentacoes/glossario.md}
pasta=$2
avisos=${3:-codigos-fontes/scripts/capitulos-com-aviso.txt}

[ -f "$glossario" ] || { echo "glossário não encontrado: $glossario" >&2; exit 2; }

ignorados=${4:-codigos-fontes/scripts/termos-ignorados.txt}
termos=$(mktemp)
trap 'rm -f "$termos"' EXIT

# Coluna 4 da tabela (Evitar), separada por vírgula; descarta item com parênteses ou vazio.
awk -F'|' '
  /^\| *Termo *\|/ { dentro = 1; next }
  dentro && /^\| *---/ { next }
  dentro && /^\|/ {
    n = split($4, itens, ",")
    for (i = 1; i <= n; i++) {
      t = itens[i]; gsub(/^ +| +$/, "", t)
      if (t != "" && t !~ /[()]/) print t
    }
  }
  dentro && !/^\|/ { dentro = 0 }
' "$glossario" >"$termos"

if [ -f "$ignorados" ]; then
  restantes=$(mktemp)
  grep -vxFf "$ignorados" "$termos" >"$restantes"
  mv "$restantes" "$termos"
fi

status=0
# Sem a pasta como argumento, lê os capítulos, os apêndices e o prefácio (index.qmd).
# O apêndice C (c-glossario.qmd) fica de fora, com ou sem argumento, porque cita de propósito os termos a evitar.
if [ -n "$pasta" ]; then
  set -- "$pasta"/*.qmd
else
  [ -d codigos-fontes/apendices ] && [ -f codigos-fontes/index.qmd ] || { echo "apêndices ou prefácio não encontrados em codigos-fontes/" >&2; exit 2; }
  set -- codigos-fontes/capitulos/*.qmd codigos-fontes/apendices/*.qmd codigos-fontes/index.qmd
fi
lidos=0
for arquivo in "$@"; do
  [ -f "$arquivo" ] || continue
  case "$arquivo" in */c-glossario.qmd) continue ;; esac
  lidos=$((lidos + 1))
  nome=$(basename "$arquivo")
  nivel=erro
  if [ -f "$avisos" ] && grep -qxF "$nome" "$avisos"; then nivel=aviso; fi
  # Texto corrido: sem blocos de código, sem código em linha, sem chaves de citação e sem itálico (o negrito fica, só sem os asteriscos; o `*` de abertura do itálico não pode ser seguido de espaço, para não apagar item de lista nem multiplicação).
  achados=$(LC_ALL=C awk -v nome="$nome" -v nivel="$nivel" '
    function letra(c) { return c ~ /[A-Za-z0-9_\200-\377]/ }
    function achou(texto, termo,   resto, pos, antes, depois, deslocamento) {
      deslocamento = 0; resto = texto
      while ((pos = index(resto, termo)) > 0) {
        antes = (pos + deslocamento > 1) ? substr(texto, pos + deslocamento - 1, 1) : ""
        depois = substr(texto, pos + deslocamento + length(termo), 1)
        if (!letra(antes) && !letra(depois)) return 1
        deslocamento += pos; resto = substr(resto, pos + 1)
      }
      return 0
    }
    NR == FNR { termos[++n] = $0; next }
    /^```/ { bloco = !bloco; next }
    bloco { next }
    {
      l = $0; gsub(/`[^`]*`/, "", l); gsub(/\[@[^]]*\]/, "", l); gsub(/\*\*/, "", l); gsub(/\*[^* ]([^*]*[^* ])?\*/, "", l)
      for (i = 1; i <= n; i++)
        if (achou(l, termos[i]))
          print nome ":" FNR ": termo a evitar \"" termos[i] "\" [" nivel "]"
    }
  ' "$termos" "$arquivo")
  if [ -n "$achados" ]; then
    echo "$achados"
    [ "$nivel" = erro ] && status=1
  fi
done
[ "$lidos" -gt 0 ] || { echo "nenhum arquivo .qmd encontrado" >&2; exit 2; }
exit $status
