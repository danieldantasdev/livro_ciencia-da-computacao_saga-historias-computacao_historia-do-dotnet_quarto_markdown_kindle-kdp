#!/bin/sh
# Gera o PNG (o dobro da largura do SVG, fundo branco) de uma figura do livro a partir do SVG de mesmo nome.
# Uso: sh gerar-figura.sh linha-do-tempo-2000-2002
# Exige macOS (qlmanage e sips). A primeira linha do SVG traz o tamanho em viewBox/width/height; a fonte Inter
# entra no lugar de @@FONTE_SANS@@ só durante a exportação, e o arquivo da pasta não muda.
set -eu

[ $# -eq 1 ] || { echo "uso: sh gerar-figura.sh nome-da-figura" >&2; exit 1; }
nome=$1
case $nome in
  ''|*[!a-z0-9-]*) echo "nome inválido: use letras minúsculas, números e hífen" >&2; exit 1 ;;
esac

dir=$(cd "$(dirname "$0")" && pwd)
svg="$dir/$nome.svg"
[ -f "$svg" ] || { echo "sem $nome.svg" >&2; exit 1; }
command -v qlmanage >/dev/null 2>&1 || { echo "qlmanage não encontrado (exige macOS)" >&2; exit 1; }

linha=$(head -n 1 "$svg")
largura=$(printf '%s' "$linha" | sed -n 's/.* width="\([0-9][0-9]*\)".*/\1/p')
altura=$(printf '%s' "$linha" | sed -n 's/.* height="\([0-9][0-9]*\)".*/\1/p')
[ -n "$largura" ] && [ -n "$altura" ] || { echo "a primeira linha de $nome.svg não traz width e height" >&2; exit 1; }
[ "$largura" -gt 0 ] && [ "$altura" -gt 0 ] || { echo "width e height de $nome.svg precisam ser maiores que zero" >&2; exit 1; }
[ $((largura % 2)) -eq 0 ] && [ $((altura % 2)) -eq 0 ] || { echo "width e height de $nome.svg precisam ser pares, para o recorte ficar centrado" >&2; exit 1; }
case $linha in
  '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 '"$largura $altura"'" width="'"$largura"'" height="'"$altura"'">') ;;
  *) echo "a primeira linha de $nome.svg deve ser <svg xmlns=... viewBox=\"0 0 L A\" width=\"L\" height=\"A\"> com os mesmos valores" >&2; exit 1 ;;
esac
grep -q '@@FONTE_SANS@@' "$svg" || { echo "$nome.svg não traz a marca @@FONTE_SANS@@" >&2; exit 1; }
fonte="$dir/../capa/fontes/Inter.ttf"
[ -f "$fonte" ] || { echo "sem $fonte" >&2; exit 1; }

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM

base64 < "$fonte" | tr -d '\n' > "$tmp/sans.b64"
[ -s "$tmp/sans.b64" ] || { echo "falha ao codificar a fonte" >&2; exit 1; }
awk -v fonte="$tmp/sans.b64" '
function ler(arquivo,   linha, s) { s = ""; while ((getline linha < arquivo) > 0) s = s linha; close(arquivo); return s }
BEGIN { b = ler(fonte) }
{ while ((i = index($0, "@@FONTE_SANS@@")) > 0) $0 = substr($0, 1, i - 1) b substr($0, i + 14); print }
' "$svg" > "$tmp/completo.svg"

# O Quick Look escala o SVG pela largura e só gera quadrados: a figura vai no centro de um quadrado de lado igual
# ao maior lado, que depois é cortado.
lado=$altura; [ "$largura" -gt "$lado" ] && lado=$largura
dx=$(( (lado - largura) / 2 )); dy=$(( (lado - altura) / 2 ))
{
  printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 %s %s" width="%s" height="%s"><rect width="%s" height="%s" fill="#FFFFFF"/>\n' "$lado" "$lado" "$lado" "$lado" "$lado" "$lado"
  printf '<svg x="%s" y="%s" width="%s" height="%s" viewBox="0 0 %s %s">\n' "$dx" "$dy" "$largura" "$altura" "$largura" "$altura"
  tail -n +2 "$tmp/completo.svg"
  printf '</svg>\n'
} > "$tmp/quadrado.svg"

qlmanage -t -s $(( lado * 2 )) -o "$tmp" "$tmp/quadrado.svg" >/dev/null 2>&1
[ -f "$tmp/quadrado.svg.png" ] || { echo "o Quick Look não gerou a imagem" >&2; exit 1; }
sips -c $(( altura * 2 )) $(( largura * 2 )) "$tmp/quadrado.svg.png" --out "$tmp/final.png" >/dev/null
mv "$tmp/final.png" "$dir/$nome.png"
echo "figura gerada em $dir/$nome.png"
