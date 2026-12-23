#!/bin/sh
# Testa codigos-fontes/templates/referencia-inteira.lua com trechos como os que o Quarto entrega ao filtro.
# Uso: sh testes/unitarios/referencia-inteira/testar.sh  (usa o Pandoc do Quarto ou o "pandoc" do sistema)
# O job de testes unitários não tem Pandoc: ali o teste é pulado, e quem o roda é o job "termos" do livro.yml, com
# EXIGE_PANDOC=1, que faz a falta do Pandoc falhar.
set -u

raiz=$(CDPATH='' cd -- "$(dirname -- "$0")/../../.." && pwd)
filtro="$raiz/codigos-fontes/templates/referencia-inteira.lua"
if command -v quarto >/dev/null 2>&1; then pandoc_() { quarto pandoc "$@"; }
elif command -v pandoc >/dev/null 2>&1; then pandoc_() { pandoc "$@"; }
elif [ "${EXIGE_PANDOC:-}" = 1 ]; then echo "FALHA sem pandoc nem quarto"; exit 1
else echo "pulado: sem pandoc nem quarto"; exit 0; fi
falhas=0

# caso "descrição" "blocos de entrada (native)" "trecho que a saída (native, numa linha) tem de conter"
caso() {
  saida=$(printf '%s' "$2" | pandoc_ -f native -t native --wrap=none --lua-filter "$filtro" 2>&1 | tr '\n' ' ' | sed 's/  */ /g')
  case $saida in
    *"$3"*) printf 'ok    %s\n' "$1" ;;
    *) printf 'FALHA %s\n      saída: %s\n' "$1" "$saida"; falhas=$((falhas + 1)) ;;
  esac
}

link='Link ("",["quarto-xref"],[]) [Str "3"] ("ch003.xhtml#sec-a","")'
ref='RawInline (Format "latex") "\\ref{sec-a}"'

caso "EPUB: a palavra entra no link" "[Para [Str \"cap\\237tulo\",Space,$link]]" 'Str "cap\237tulo" , Space , Str "3" ]'
caso "EPUB: o parêntese fica fora do link" "[Para [Str \"(ap\\234ndice\",SoftBreak,$link]]" '[ Str "(" , Link'
caso "EPUB: outra palavra não entra" "[Para [Str \"ver\",Space,$link]]" '[ Str "ver" , Space , Link'
caso "EPUB: número solto de lista fica sozinho" "[Para [Str \"e\",Space,$link]]" '[ Str "e" , Space , Link'
caso "PDF: capítulo vira um link só" "[Para [Str \"cap\\237tulo\",Space,$ref]]" '"\\hyperref[sec-a]{cap\237tulo~\\ref*{sec-a}}"'
caso "PDF: figura vira um link só" '[Para [Str "Figura",Str "\160",RawInline (Format "latex") "\\ref{fig-a}"]]' '"\\hyperref[fig-a]{Figura~\\ref*{fig-a}}"'
caso "PDF: tabela num Str só" '[Para [Str "(Tabela\160",RawInline (Format "latex") "\\ref{tbl-a}"]]' 'Str "(" , RawInline (Format "latex") "\\hyperref[tbl-a]{Tabela~\\ref*{tbl-a}}"'
caso "PDF: referência sem palavra não muda" "[Para [Str \"e\",Space,$ref]]" '"\\ref{sec-a}"'
caso "PDF: apêndice vira um link só" "[Para [Str \"ap\\234ndice\",Space,$ref]]" '"\\hyperref[sec-a]{ap\234ndice~\\ref*{sec-a}}"'
caso "EPUB: plural e maiúscula" "[Para [Str \"Cap\\237tulos\",Space,$link]]" 'Str "Cap\237tulos" , Space , Str "3" ]'
caso "EPUB: seção entra no link" "[Para [Str \"se\\231\\227o\",Space,$link]]" 'Str "se\231\227o" , Space , Str "3" ]'
caso "lista: só o primeiro leva a palavra" "[Para [Str \"cap\\237tulos\",Space,$ref,Space,Str \"e\",Space,$ref]]" 'Str "e" , Space , RawInline (Format "latex") "\\ref{sec-a}"'
caso "título não muda" '[Header 3 ("",[],[]) [Str "Figura",Str "\160",RawInline (Format "latex") "\\ref{fig-a}"]]' '[ Str "Figura" , Str "\160" , RawInline'

[ "$falhas" -eq 0 ] && echo "todos os testes passaram" || { echo "$falhas falha(s)"; exit 1; }
