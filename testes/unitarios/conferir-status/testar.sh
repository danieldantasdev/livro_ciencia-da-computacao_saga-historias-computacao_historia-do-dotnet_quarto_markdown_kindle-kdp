#!/bin/sh
# Testa codigos-fontes/scripts/conferir-status.sh com README, CHANGELOG e ROADMAP de exemplo.
# Uso, a partir da raiz do repositório: sh testes/unitarios/conferir-status/testar.sh

script=codigos-fontes/scripts/conferir-status.sh
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
falhas=0

verificar() { # descrição, status esperado, status obtido
  if [ "$2" = "$3" ]; then echo "ok: $1"; else echo "FALHOU: $1 (esperado $2, obtido $3)"; falhas=$((falhas + 1)); fi
}
contem() { # descrição, saída, trecho
  case "$2" in *"$3"*) echo "ok: $1" ;; *) echo "FALHOU: $1"; falhas=$((falhas + 1)) ;; esac
}

cria() { # situação da v1.0.0, situação da v1.1.0, situação da v1.2.0
  printf '%s\n' '# Livro' '' '| Parte | Capítulos | Versão | Situação |' '| --- | --- | --- | --- |' '| I. Início | 1 e 2 | v0.2.0 | escrita |' '' \
    '| Versão | Tema | Situação |' '| --- | --- | --- |' "| v1.0.0 | Testes | $1 |" "| v1.1.0 | Diagramas | $2 |" "| v1.2.0 | Links | $3 |" >"$tmp/README.md"
}
printf '%s\n' '# Changelog' '## [Não lançado]' '## [1.0.0] · Testes - 2026-01-01' '## [0.2.0] · Parte I - 2025-12-01' '## [0.1.0] · Estrutura - 2025-11-01' >"$tmp/CHANGELOG.md"
printf '%s\n' '# Roadmap' '## Agora' '' '- v1.1.0 · Diagramas (mar/2027): o plano.' '' '## Próximo' '' '- v1.2.0 · Links.' >"$tmp/ROADMAP.md"
conferir() { sh "$script" "$tmp/README.md" "$tmp/CHANGELOG.md" "$tmp/ROADMAP.md"; }

# Estado coerente passa: lançada com seção, em andamento em Agora, a fazer sem seção, parte escrita e 0.1.0 fora do README.
cria lançada "em andamento" "a fazer"
conferir >/dev/null; verificar "estado coerente passa" 0 $?

# Lançada sem seção no CHANGELOG.
cria lançada lançada "a fazer"
saida=$(conferir); verificar "lançada sem seção falha" 1 $?
contem "aponta a lançada sem seção" "$saida" 'v1.1.0 está lançada, mas o CHANGELOG não tem a seção [1.1.0]'

# Seção no CHANGELOG com a versão ainda em andamento (a versão foi fechada e o README ficou para trás).
cria "em andamento" "em andamento" "a fazer"
saida=$(conferir); verificar "versão fechada ainda em andamento falha" 1 $?
contem "aponta a seção de versão em andamento" "$saida" 'v1.0.0 está em andamento, mas o CHANGELOG já tem a seção [1.0.0]'

# Versão a fazer com seção no CHANGELOG.
cria "a fazer" "em andamento" "a fazer"
saida=$(conferir); verificar "versão a fazer com seção falha" 1 $?
contem "aponta a versão a fazer com seção" "$saida" 'v1.0.0 está a fazer, mas o CHANGELOG já tem a seção [1.0.0]'

# Situação desconhecida.
cria lançada "em andamento" pronta
saida=$(conferir); verificar "situação desconhecida falha" 1 $?
contem "aponta a situação desconhecida" "$saida" 'v1.2.0 tem a situação "pronta"'

# Duas versões em andamento.
cria lançada "em andamento" "em andamento"
saida=$(conferir); verificar "duas em andamento falha" 1 $?
contem "aponta as duas em andamento" "$saida" '2 versões em andamento'

# Em andamento que o ROADMAP não lista em Agora.
cria lançada "a fazer" "em andamento"
saida=$(conferir); verificar "em andamento fora de Agora falha" 1 $?
contem "aponta o em andamento fora de Agora" "$saida" 'v1.2.0 está em andamento, mas o ROADMAP não a lista em Agora'
contem "aponta o Agora sem em andamento" "$saida" 'v1.1.0 está em Agora, mas o README não a dá como em andamento'

# Seção do CHANGELOG sem linha no README (menos a 0.1.0).
cria lançada "em andamento" "a fazer"
printf '%s\n' '## [2.0.0] · Nova - 2027-01-01' >>"$tmp/CHANGELOG.md"
saida=$(conferir); verificar "seção sem linha no README falha" 1 $?
contem "aponta a seção sem linha" "$saida" 'a seção [2.0.0] não tem linha no README'
case "$saida" in *'[0.1.0]'*) echo "FALHOU: a 0.1.0 não devia ser achado"; falhas=$((falhas + 1)) ;; *) echo "ok: a 0.1.0 fica fora" ;; esac
printf '%s\n' '# Changelog' '## [Não lançado]' '## [1.0.0] · Testes - 2026-01-01' '## [0.2.0] · Parte I - 2025-12-01' '## [0.1.0] · Estrutura - 2025-11-01' >"$tmp/CHANGELOG.md"

# README sem nenhuma linha de versão.
printf '%s\n' '# Livro' >"$tmp/README.md"
saida=$(conferir); verificar "README sem versão falha" 1 $?
contem "aponta o README sem versão" "$saida" 'nenhuma linha de tabela com versão'
cria lançada "em andamento" "a fazer"

# Arquivo ausente sai com 2.
sh "$script" "$tmp/README.md" "$tmp/nao-existe.md" "$tmp/ROADMAP.md" >/dev/null 2>&1; verificar "arquivo ausente sai com 2" 2 $?

[ "$falhas" -eq 0 ] && echo "todos os testes passaram" || { echo "$falhas teste(s) falharam"; exit 1; }
