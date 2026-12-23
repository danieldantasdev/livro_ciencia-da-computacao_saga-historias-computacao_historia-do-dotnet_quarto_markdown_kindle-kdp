#!/bin/sh
# Testes do gerar-capa.sh sem o Quick Look: um qlmanage e um sips falsos entram no PATH e guardam o SVG que o
# script montou, para o teste ler o que o modelo recebeu. Roda em Linux e no macOS.
# Uso: sh testes/unitarios/gerar-capa/testar.sh
set -u

raiz=$(CDPATH='' cd -- "$(dirname -- "$0")/../../.." && pwd)
capa="$raiz/codigos-fontes/capa"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
falhas=0
confere() {
  if [ "$1" = "$2" ]; then printf 'ok    %s\n' "$3"; else printf 'FALHA %s (esperado %s, obtido %s)\n' "$3" "$2" "$1"; falhas=$((falhas + 1)); fi
}

# Cópia da pasta da capa: o script lê o modelo, as fontes e o volume ao lado dele. As fontes de verdade
# entram porque o script as embute em base64.
mkdir -p "$tmp/bin" "$tmp/capa/volume-t" "$tmp/capa/alternativas"
cp "$capa/gerar-capa.sh" "$capa/modelo.svg" "$tmp/capa/"
cp -R "$capa/fontes" "$tmp/capa/fontes"
cp "$capa/volume-a-verificar/dados.env" "$capa/volume-a-verificar/codigo.svg" "$tmp/capa/volume-t/"

# qlmanage falso: copia o SVG de entrada para a pasta de saída como se fosse a imagem, e guarda uma cópia.
cat >"$tmp/bin/qlmanage" <<'X'
#!/bin/sh
for ultimo in "$@"; do :; done
saida=
while [ $# -gt 0 ]; do case $1 in -o) saida=$2; shift ;; esac; shift; done
cp "$ultimo" "$saida/$(basename "$ultimo").png"
cp "$ultimo" "$FALSO_SVG"
X
# sips falso: grava o arquivo de --out e não faz mais nada.
cat >"$tmp/bin/sips" <<'X'
#!/bin/sh
saida=
while [ $# -gt 0 ]; do case $1 in --out) saida=$2; shift ;; esac; shift; done
[ -n "$saida" ] && : >"$saida"
X
chmod +x "$tmp/bin/qlmanage" "$tmp/bin/sips"

roda_em() { # pasta de trabalho e argumentos do script; guarda a saída e o status
  pasta=$1; shift
  (cd "$pasta" && FALSO_SVG="$tmp/quadrado.svg" PATH="$tmp/bin:$PATH" sh "$tmp/capa/gerar-capa.sh" "$@") >"$tmp/saida.txt" 2>&1
  status=$?
}
roda() { roda_em "$tmp/bin" "$@"; } # pasta de trabalho sem volume-t, para o argumento sozinho não virar pasta
mensagem() { grep -c -- "$1" "$tmp/saida.txt"; }

# Argumentos
roda; confere "$status" 1 "sem argumento falha"
roda a b; confere "$status:$(mensagem 'pasta da capa inexistente')" "1:1" "dois argumentos com pasta inexistente falham"
rm -f "$tmp/capa/volume-t/capa.jpg"
roda_em "$tmp/capa" volume-t; confere "$status:$([ -f "$tmp/capa/volume-t/capa.jpg" ] && echo sim || echo nao)" "0:sim" "argumento sozinho é o alvo, mesmo com pasta de mesmo nome na pasta atual"
roda a b c; confere "$status:$(mensagem 'uso:')" "1:1" "três argumentos falham com o uso"
roda ../x; confere "$status:$(mensagem 'nome inválido')" "1:1" "../x é nome inválido"
roda alternativas/../volume-t; confere "$status:$(mensagem 'nome inválido')" "1:1" "alternativas/../volume é nome inválido"
roda Volume-T; confere "$status:$(mensagem 'nome inválido')" "1:1" "maiúscula é nome inválida"
roda alternativas/; confere "$status:$(mensagem 'nome inválido')" "1:1" "alternativas/ sem nome é inválido"
roda volume-9; confere "$status:$(mensagem 'sem volume-9/dados.env')" "1:1" "volume inexistente falha"
roda alternativas/nao-existe; confere "$status:$(mensagem 'sem alternativas/nao-existe.svg')" "1:1" "alternativa inexistente falha"

# Caso certo
roda volume-t; confere "$status" 0 "gera o volume de teste"
confere "$(grep -c '@@' "$tmp/quadrado.svg")" 0 "nenhuma marca sobra no SVG"
fundo=$(sed -n 's/^FUNDO="\(.*\)"$/\1/p' "$tmp/capa/volume-t/dados.env")
confere "$(grep -c "<rect width=\"2560\" height=\"2560\" fill=\"$fundo\"/>" "$tmp/quadrado.svg")" 1 "o fundo do quadrado vem do FUNDO do volume"
confere "$([ -f "$tmp/capa/volume-t/capa.jpg" ] && echo sim || echo nao)" sim "grava o capa.jpg do volume"

# Pasta da capa como primeiro argumento
roda "$tmp/capa" volume-t; confere "$status" 0 "gera o volume com a pasta da capa como primeiro argumento"
roda_em "$tmp/capa" . volume-t; confere "$status" 0 "gera o volume com ponto como pasta da capa, de dentro dela"

# dados.env
sed '/^APOIO=/d' "$tmp/capa/volume-t/dados.env" >"$tmp/dados-sem-apoio"
cp "$tmp/capa/volume-t/dados.env" "$tmp/dados-original"
cp "$tmp/dados-sem-apoio" "$tmp/capa/volume-t/dados.env"
roda volume-t; confere "$status:$(mensagem 'não define APOIO')" "1:1" "dados.env sem uma variável falha e diz qual"
cp "$tmp/dados-original" "$tmp/capa/volume-t/dados.env"

# Valor com caracteres especiais
sed 's/^TITULO_1=.*/TITULO_1="A \& B <c> $(touch executou) `touch executou`"/' "$tmp/dados-original" >"$tmp/capa/volume-t/dados.env"
roda volume-t; confere "$status" 0 "valor com &, <, \$ e crase passa"
if [ -e "$PWD/executou" ] || [ -e "$tmp/executou" ]; then achou=executou; else achou=nao; fi
confere "$achou" nao "o dados.env não executa comando"
confere "$([ "$(grep -c 'A &amp; B &lt;c&gt; \$(touch executou)' "$tmp/quadrado.svg")" -ge 1 ] && echo sim || echo nao)" sim "escapa & < > e mantém \$( ) literal"
rm -f executou

# Linha fora do formato e chave desconhecida
printf 'TITULO_1=sem aspas\n' >>"$tmp/dados-original"
cp "$tmp/dados-original" "$tmp/capa/volume-t/dados.env"
roda volume-t; confere "$status:$(mensagem 'fora do formato')" "1:1" "linha sem aspas falha"
sed -i.bak '$d' "$tmp/dados-original"; rm -f "$tmp/dados-original.bak"
cp "$tmp/dados-original" "$tmp/capa/volume-t/dados.env"
printf 'DESCONHECIDA="x"\n' >>"$tmp/capa/volume-t/dados.env"
roda volume-t; confere "$status:$(mensagem 'variável desconhecida: DESCONHECIDA')" "1:1" "chave desconhecida falha"
cp "$tmp/dados-original" "$tmp/capa/volume-t/dados.env"

# Valor que o script recusa: marca própria, @@, aspas duplas e barra invertida dentro, chave com espaço
for caso in 'TITULO_1="@@TITULO_1@@"|tem @@' 'TITULO_1="a @@ b"|tem @@' 'TITULO_1="a "b" c"|aspas duplas dentro' 'TITULO_1="a\\nb"|barra invertida' 'LINHA_TOPO SAGA="x"|variável desconhecida'; do
  linha=${caso%%|*}; esperado=${caso#*|}
  sed '/^TITULO_1=/d' "$tmp/dados-original" >"$tmp/capa/volume-t/dados.env"
  printf '%s\n' "$linha" >>"$tmp/capa/volume-t/dados.env"
  roda volume-t; confere "$status:$(mensagem "$esperado")" "1:1" "recusa $linha"
done
cp "$tmp/dados-original" "$tmp/capa/volume-t/dados.env"

# Modelo
cp "$tmp/capa/modelo.svg" "$tmp/modelo-original"
sed '1s/.*/<svg xmlns="http:\/\/www.w3.org\/2000\/svg">/' "$tmp/modelo-original" >"$tmp/capa/modelo.svg"
roda volume-t; confere "$status:$(mensagem 'primeira linha')" "1:1" "primeira linha do modelo alterada falha"
sed 's/@@APOIO@@/@@APOIO_ERRADO@@/' "$tmp/modelo-original" >"$tmp/capa/modelo.svg"
roda volume-t; confere "$status:$(mensagem 'marca @@APOIO_ERRADO@@')" "1:1" "marca desconhecida no modelo falha"
cp "$tmp/modelo-original" "$tmp/capa/modelo.svg"

# Alternativa: SVG completo, sem dados.env; o fundo do quadrado é preto
printf '%s\n' '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1600 2560" width="1600" height="2560">' '<style>@font-face{src:url(../fontes/Inter.ttf)}</style>' '<text x="1" y="1">x</text>' '</svg>' >"$tmp/capa/alternativas/teste.svg"
roda alternativas/teste; confere "$status" 0 "gera a prévia de uma alternativa"
confere "$(grep -c 'url(data:font/ttf;base64,' "$tmp/quadrado.svg")" 1 "a alternativa leva a fonte embutida"
confere "$(grep -c 'fill="#000000"/>' "$tmp/quadrado.svg")" 1 "a alternativa usa o fundo preto do quadrado"
confere "$([ -f "$tmp/capa/alternativas/teste.jpg" ] && echo sim || echo nao)" sim "grava a prévia da alternativa"

# Sem o qlmanage: só vale onde o sistema não tem o de verdade (o Linux do CI); no macOS o caso não afirma nada
rm -f "$tmp/bin/qlmanage"
mkdir -p "$tmp/sem-ql"; cp "$tmp/bin/sips" "$tmp/sem-ql/"
FALSO_SVG="$tmp/quadrado.svg" PATH="$tmp/sem-ql:/usr/bin:/bin" sh "$tmp/capa/gerar-capa.sh" volume-t >"$tmp/saida.txt" 2>&1
status=$?
if ! command -v qlmanage >/dev/null 2>&1 || [ "$(uname)" != Darwin ]; then
  confere "$status:$(mensagem 'qlmanage não encontrado')" "1:1" "sem qlmanage falha e diz que exige macOS"
fi

if [ "$falhas" -ne 0 ]; then echo "$falhas caso(s) falharam"; exit 1; fi
echo "Todos os casos passaram"
