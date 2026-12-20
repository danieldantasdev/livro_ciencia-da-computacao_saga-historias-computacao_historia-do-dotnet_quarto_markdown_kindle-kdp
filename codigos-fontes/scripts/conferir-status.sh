#!/bin/sh
# Confere que a tabela de status do README bate com as seções do CHANGELOG e com o "Agora" do ROADMAP.
# Uso: conferir-status.sh [readme] [changelog] [roadmap]
# Achados, que falham (status 1):
#  - README sem nenhuma linha de versão;
#  - versão "lançada" no README sem a seção "## [X.Y.Z]" no CHANGELOG;
#  - seção do CHANGELOG cuja versão o README não lista (menos a 0.1.0, a estrutura inicial, que não é uma versão do livro);
#  - versão com seção no CHANGELOG que o README não dá como "lançada" nem "escrita" (a parte do livro escrita, antes da revisão);
#  - situação que não seja "escrita", "lançada", "em andamento" ou "a fazer";
#  - mais de uma versão "em andamento" no README;
#  - versão "em andamento" que o ROADMAP não lista em "Agora", ou versão de "Agora" que o README não dá como "em andamento".
# A versão é a célula "vX.Y.Z", sem sufixo, de qualquer linha de tabela do README, e a situação é a última célula da linha, em
# minúsculas e com a barra final. Confere o texto das tabelas, não se a tag existe no GitHub, e só lê as versões em "Agora" que
# começam a linha por "- vX.Y.Z". A situação "escrita" (as linhas das partes) não é conferida contra o CHANGELOG.

readme=${1:-README.md}
changelog=${2:-CHANGELOG.md}
roadmap=${3:-ROADMAP.md}
for f in "$readme" "$changelog" "$roadmap"; do
  [ -f "$f" ] || { echo "arquivo não encontrado: $f" >&2; exit 2; }
done

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# versão e situação de cada linha de tabela do README
awk -F'|' '/^\|/ {
  for (i = 2; i < NF; i++) {
    c = $i; gsub(/^ +| +$/, "", c)
    if (c ~ /^v[0-9]+\.[0-9]+\.[0-9]+$/) {
      s = $(NF - 1); gsub(/^ +| +$/, "", s)
      print substr(c, 2) "|" s
      break
    }
  }
}' "$readme" >"$tmp/readme.txt"
sed -n 's/^## \[\([0-9][0-9.]*\)\].*/\1/p' "$changelog" | sort >"$tmp/changelog.txt"
# versões em "Agora" do ROADMAP
awk '/^## / { dentro = ($0 == "## Agora") ; next } dentro && /^- v[0-9]+\.[0-9]+\.[0-9]+/ { v = $2; sub(/^v/, "", v); print v }' "$roadmap" | sort >"$tmp/agora.txt"

status=0
andamento=0
[ -s "$tmp/readme.txt" ] || { echo "README: nenhuma linha de tabela com versão vX.Y.Z"; status=1; }
while IFS='|' read -r versao situacao; do
  tem_secao=0
  grep -qxF "$versao" "$tmp/changelog.txt" && tem_secao=1
  case "$situacao" in
    lançada)
      [ "$tem_secao" = 1 ] || { echo "README: v$versao está lançada, mas o CHANGELOG não tem a seção [$versao]"; status=1; } ;;
    escrita) ;;
    "em andamento")
      andamento=$((andamento + 1))
      [ "$tem_secao" = 0 ] || { echo "README: v$versao está em andamento, mas o CHANGELOG já tem a seção [$versao]"; status=1; }
      grep -qxF "$versao" "$tmp/agora.txt" || { echo "README: v$versao está em andamento, mas o ROADMAP não a lista em Agora"; status=1; } ;;
    "a fazer")
      [ "$tem_secao" = 0 ] || { echo "README: v$versao está a fazer, mas o CHANGELOG já tem a seção [$versao]"; status=1; } ;;
    *) echo "README: v$versao tem a situação \"$situacao\", que não é escrita, lançada, em andamento nem a fazer"; status=1 ;;
  esac
done <"$tmp/readme.txt"

while IFS= read -r versao; do
  case "$versao" in 0.1.*) continue ;; esac
  grep -q "^$versao|" "$tmp/readme.txt" || { echo "CHANGELOG: a seção [$versao] não tem linha no README"; status=1; }
done <"$tmp/changelog.txt"
[ "$andamento" -le 1 ] || { echo "README: $andamento versões em andamento, e só pode haver uma"; status=1; }
while IFS= read -r versao; do
  grep -qxF "$versao|em andamento" "$tmp/readme.txt" || { echo "ROADMAP: v$versao está em Agora, mas o README não a dá como em andamento"; status=1; }
done <"$tmp/agora.txt"
exit $status
