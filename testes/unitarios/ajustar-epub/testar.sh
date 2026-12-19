#!/bin/sh
# Testes do ajustar-epub.sh com um EPUB mínimo: o marco do começo da leitura entra e o alt sai da div da figura.
# Uso: sh testes/unitarios/ajustar-epub/testar.sh
set -u

raiz=$(CDPATH='' cd -- "$(dirname -- "$0")/../../.." && pwd)
script="$raiz/codigos-fontes/templates/ajustar-epub.sh"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
falhas=0
confere() {
  if [ "$1" = "$2" ]; then printf 'ok    %s\n' "$3"; else printf 'FALHA %s (esperado %s, obtido %s)\n' "$3" "$2" "$1"; falhas=$((falhas + 1)); fi
}

mkdir -p "$tmp/pacote/EPUB/text" "$tmp/saida"
printf 'application/epub+zip' >"$tmp/pacote/mimetype"
cat >"$tmp/pacote/EPUB/nav.xhtml" <<'X'
<nav epub:type="toc" id="toc"><ol><li><a href="text/ch001.xhtml">Cap 1</a></li></ol></nav>
<nav epub:type="landmarks" id="guide"><ol>
<li><a href="#toc" epub:type="toc">Sumário</a></li>
</ol></nav>
X
cat >"$tmp/pacote/EPUB/content.opf" <<'X'
<package><guide>
</guide></package>
X
cat >"$tmp/pacote/EPUB/text/ch001.xhtml" <<'X'
<section id="sec-introducao"><div id="fig-a" class="quarto-float quarto-figure quarto-figure-center" alt="Fluxo em dois passos."><figure><img src="a.png" alt="Fluxo em dois passos."/></figure></div></section>
<div alt="Antes da classe" class="quarto-float" id="fig-b"><img src="b.png" alt="Antes da classe"/></div>
<div id="fig-c" class="quarto-float" alt="Um"></div><div id="fig-d" class="figura" alt="Dois &quot;com aspas&quot;"></div>
<p alt="de outro elemento">texto</p>
X
(cd "$tmp/pacote" && zip -q -X -0 "$tmp/saida/livro.epub" mimetype && zip -q -X -r -D "$tmp/saida/livro.epub" . -x mimetype)

roda() { QUARTO_PROJECT_OUTPUT_DIR="$tmp/saida" sh "$script" >"$tmp/saida.txt" 2>&1; }
pagina() { unzip -p "$tmp/saida/livro.epub" EPUB/text/ch001.xhtml; }

roda
confere "$?" 0 "ajusta o EPUB mínimo"
confere "$(pagina | grep -c '<div [^>]*class="quarto-float[^>]* alt=')" 0 "tira o alt da div da figura"
confere "$(pagina | grep -c '<div [^>]* alt=')" 0 "tira o alt de qualquer div, antes ou depois da classe e em várias na mesma linha"
confere "$(pagina | grep -c '<img src="a.png" alt="Fluxo em dois passos."/>')" 1 "mantém o alt da img"
confere "$(pagina | grep -c '<p alt="de outro elemento">')" 1 "mantém o alt de outro elemento"
confere "$(unzip -p "$tmp/saida/livro.epub" EPUB/nav.xhtml | grep -c 'epub:type="bodymatter">Início da leitura')" 1 "acrescenta o começo da leitura"

roda
confere "$?" 0 "rodar de novo não falha"
confere "$(unzip -p "$tmp/saida/livro.epub" EPUB/nav.xhtml | grep -c 'epub:type="bodymatter">Início da leitura')" 1 "rodar de novo não repete o marco"

if [ "$falhas" -ne 0 ]; then echo "$falhas caso(s) falharam"; exit 1; fi
echo "Todos os casos passaram"
