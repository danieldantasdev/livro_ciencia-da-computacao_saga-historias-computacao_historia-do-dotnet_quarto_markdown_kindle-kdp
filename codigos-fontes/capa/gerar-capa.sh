#!/bin/sh
# Gera a capa de um volume (JPEG de 1600 x 2560 px, RGB) a partir de modelo.svg, ou a prévia de uma
# capa alternativa (alternativas/NOME.svg, SVG completo, sem dados.env).
# Uso: sh gerar-capa.sh volume-2
#      sh gerar-capa.sh alternativas/b-desenho-tecnico
# Exige macOS (qlmanage e sips); as fontes (e a gravura da alternativa que a usa) são embutidas no
# SVG antes da exportação.
# dados.env é lido como script de shell: use aspas nos valores e não ponha $ nem crases neles.
set -eu

[ $# -eq 1 ] || { echo "uso: sh gerar-capa.sh volume-2 | sh gerar-capa.sh alternativas/NOME" >&2; exit 1; }
alvo=$1
case $alvo in
  alternativas/*) modo=alternativa; nome=${alvo#alternativas/} ;;
  *) modo=volume; nome=$alvo ;;
esac
case $nome in
  ''|*[!a-z0-9-]*) echo "nome inválido: use letras minúsculas, números e hífen" >&2; exit 1 ;;
esac

dir=$(cd "$(dirname "$0")" && pwd)
command -v qlmanage >/dev/null 2>&1 || { echo "qlmanage não encontrado (exige macOS)" >&2; exit 1; }

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

if [ "$modo" = alternativa ]; then
  svg="$dir/alternativas/$nome.svg"
  [ -f "$svg" ] || { echo "sem alternativas/$nome.svg" >&2; exit 1; }
  saida="$dir/alternativas/$nome.jpg"
else
  volume=$nome
  [ -f "$dir/$volume/dados.env" ] || { echo "sem $volume/dados.env" >&2; exit 1; }
  [ -f "$dir/$volume/forma.svg" ] || { echo "sem $volume/forma.svg" >&2; exit 1; }
  saida="$dir/$volume/capa.jpg"

  # shellcheck disable=SC1090
  . "$dir/$volume/dados.env"

  for variavel in LINHA_TOPO SAGA VOLUME TITULO_1 TITULO_2 APOIO AUTOR DESTAQUE_1 DESTAQUE_2; do
    eval "valor=\${$variavel:-}"
    [ -n "$valor" ] || { echo "$volume/dados.env não define $variavel" >&2; exit 1; }
  done
fi

linha_raiz='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1600 2560" width="1600" height="2560">'
[ "$modo" = volume ] && svg="$dir/modelo.svg" || true
[ "$(head -n 1 "$svg")" = "$linha_raiz" ] || { echo "a primeira linha de $(basename "$svg") mudou; ajuste o script" >&2; exit 1; }

base64 < "$dir/fontes/SourceSerif4.ttf" | tr -d '\n' > "$tmp/serif.b64"
base64 < "$dir/fontes/Inter.ttf" | tr -d '\n' > "$tmp/sans.b64"

if [ "$modo" = alternativa ]; then
# A alternativa já é um SVG completo, que abre direto num navegador (fontes e gravura por caminho
# relativo); como o Quick Look não carrega arquivo externo, os caminhos viram dados embutidos aqui.
base64 < "$dir/fontes/JetBrainsMono.ttf" | tr -d '\n' > "$tmp/mono.b64"
if grep -q 'href="magot.jpg"' "$svg"; then
  base64 < "$dir/alternativas/magot.jpg" | tr -d '\n' > "$tmp/magot.b64"
else
  : > "$tmp/magot.b64"
fi
awk -v serif="$tmp/serif.b64" -v sans="$tmp/sans.b64" -v mono="$tmp/mono.b64" -v magot="$tmp/magot.b64" '
function ler(arquivo,   linha, s) { s = ""; while ((getline linha < arquivo) > 0) s = s linha; close(arquivo); return s }
function trocar(marca, valor,   i) {
  while ((i = index($0, marca)) > 0) $0 = substr($0, 1, i - 1) valor substr($0, i + length(marca))
}
BEGIN { a = ler(serif); b = ler(sans); m = ler(mono); g = ler(magot) }
{
  trocar("url(../fontes/SourceSerif4.ttf)", "url(data:font/ttf;base64," a ")")
  trocar("url(../fontes/Inter.ttf)", "url(data:font/ttf;base64," b ")")
  trocar("url(../fontes/JetBrainsMono.ttf)", "url(data:font/ttf;base64," m ")")
  trocar("href=\"magot.jpg\"", "href=\"data:image/jpeg;base64," g "\"")
  print
}
' "$svg" > "$tmp/completo.svg"
else
  # Textos, cores, forma e fontes entram no modelo; o awk troca as marcas por texto literal (sem os
  # caracteres especiais do sed) e escapa &, < e > para o XML.
  awk \
    -v t_linha_topo="$LINHA_TOPO" -v t_saga="$SAGA" -v t_volume="$VOLUME" \
    -v t_titulo_1="$TITULO_1" -v t_titulo_2="$TITULO_2" -v t_apoio="$APOIO" -v t_autor="$AUTOR" \
    -v t_destaque_1="$DESTAQUE_1" -v t_destaque_2="$DESTAQUE_2" \
    -v serif="$tmp/serif.b64" -v sans="$tmp/sans.b64" -v forma="$dir/$volume/forma.svg" '
  function ler(arquivo,   linha, s) { s = ""; while ((getline linha < arquivo) > 0) s = s linha "\n"; close(arquivo); return s }
  function xml(s) { gsub(/&/, "\\&amp;", s); gsub(/</, "\\&lt;", s); gsub(/>/, "\\&gt;", s); return s }
  function trocar(marca, valor,   i) {
    while ((i = index($0, marca)) > 0) $0 = substr($0, 1, i - 1) valor substr($0, i + length(marca))
  }
  BEGIN { f = ler(forma); a = ler(serif); b = ler(sans); gsub(/\n/, "", a); gsub(/\n/, "", b) }
  $0 == "@@FORMA@@" { printf "%s", f; next }
  {
    trocar("@@FONTE_SERIF@@", a); trocar("@@FONTE_SANS@@", b)
    trocar("@@LINHA_TOPO@@", xml(t_linha_topo)); trocar("@@SAGA@@", xml(t_saga)); trocar("@@VOLUME@@", xml(t_volume))
    trocar("@@TITULO_1@@", xml(t_titulo_1)); trocar("@@TITULO_2@@", xml(t_titulo_2)); trocar("@@APOIO@@", xml(t_apoio))
    trocar("@@AUTOR@@", xml(t_autor)); trocar("@@DESTAQUE_1@@", xml(t_destaque_1)); trocar("@@DESTAQUE_2@@", xml(t_destaque_2))
    print
  }' "$dir/modelo.svg" > "$tmp/completo.svg"
fi

# O Quick Look escala o SVG pela largura: a capa vai no centro de um quadrado de 2560 px, que depois é cortado.
{
  printf '%s\n' '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 2560 2560" width="2560" height="2560"><rect width="2560" height="2560" fill="#0F0826"/>'
  printf '%s\n' '<svg x="480" y="0" width="1600" height="2560" viewBox="0 0 1600 2560">'
  tail -n +2 "$tmp/completo.svg"
  printf '%s\n' '</svg>'
} > "$tmp/quadrado.svg"

qlmanage -t -s 2560 -o "$tmp" "$tmp/quadrado.svg" >/dev/null 2>&1
[ -f "$tmp/quadrado.svg.png" ] || { echo "o Quick Look não gerou a imagem" >&2; exit 1; }
sips -c 2560 1600 "$tmp/quadrado.svg.png" --out "$tmp/cortada.png" >/dev/null
sips -s format jpeg -s formatOptions 95 "$tmp/cortada.png" --out "$saida" >/dev/null

echo "capa gerada em $saida"
