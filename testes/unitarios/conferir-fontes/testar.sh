#!/bin/sh
# Testa codigos-fontes/scripts/conferir-fontes.sh com bibliografias de exemplo.
# Uso, a partir da raiz do repositório: sh testes/unitarios/conferir-fontes/testar.sh

script=codigos-fontes/scripts/conferir-fontes.sh
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
falhas=0

verificar() { # descrição, status esperado, status obtido
  if [ "$2" = "$3" ]; then echo "ok: $1"; else echo "FALHOU: $1 (esperado $2, obtido $3)"; falhas=$((falhas + 1)); fi
}
contem() { # descrição, saída, trecho
  case "$2" in *"$3"*) echo "ok: $1" ;; *) echo "FALHOU: $1"; falhas=$((falhas + 1)) ;; esac
}

cat >"$tmp/boa.bib" <<'BIB'
@online{a,
  title = {Primeira},
  author = {Fulano},
  urldate = {2026-12-18},
  url   = {https://exemplo.org/pagina-um},
}
@online{b,
  title = {Segunda},
  author = {Fulano},
  urldate = {2026-12-18},
  url   = {https://exemplo.org/pagina-dois},
}
@online{c,
  title = {Terceira, com fragmento},
  author = {Fulano},
  urldate = {2026-12-18},
  url   = {https://exemplo.org/pagina-um#secao},
}
BIB
sh "$script" "$tmp/boa.bib" >/dev/null; status=$?
verificar "URLs diferentes, ainda que com fragmento, passam" 0 "$status"

cat >"$tmp/repetida.bib" <<'BIB'
@online{a,
  author = {X},
  urldate = {2026-12-18},
  url   = {https://exemplo.org/pagina-um},
}
@online{b,
  author = {X},
  urldate = {2026-12-18},
  url   = {http://www.exemplo.org/pagina-um/},
}
BIB
saida=$(sh "$script" "$tmp/repetida.bib"); status=$?
verificar "mesma URL em duas chaves falha" 1 "$status"
contem "nomeia as duas chaves" "$saida" "a e b"

cat >"$tmp/tres.bib" <<'BIB'
@online{a,
  author = {X},
  urldate = {2026-12-18},
  url={https://exemplo.org/x}
}
@online{b,
  author = {X},
  urldate = {2026-12-18},
  url={https://exemplo.org/x},
}
@online{c,
  author = {X},
  urldate = {2026-12-18},
  url = {https://exemplo.org/x},
}
BIB
saida=$(sh "$script" "$tmp/tres.bib"); status=$?
verificar "mesma URL idêntica em três chaves falha" 1 "$status"
contem "acusa a segunda chave" "$saida" "a e b"
contem "acusa a terceira chave" "$saida" "a e c"

# Entrada sem autor nem organização é achado; author, editor e organization valem.
cat >"$tmp/autor.bib" <<'BIB'
@online{com-autor,
  author = {Fulano},
  urldate = {2026-12-18},
  url = {https://exemplo.org/1},
}
@online{com-editor,
  editor = {Beltrano},
  urldate = {2026-12-18},
  url = {https://exemplo.org/2},
}
@online{com-organizacao,
  organization = {Microsoft Learn, arquivo de blogs},
  urldate = {2026-12-18},
  url = {https://exemplo.org/3},
}
@online{sem-autor,
  title = {Sem autor},
  urldate = {2026-12-18},
  url = {https://exemplo.org/4},
}
BIB
saida=$(sh "$script" "$tmp/autor.bib"); status=$?
verificar "entrada sem autor falha" 1 "$status"
contem "nomeia a entrada sem autor" "$saida" "sem-autor"
case "$saida" in *com-autor*|*com-editor*|*com-organizacao*) echo "FALHOU: acusou entrada com autor, editor ou organização"; falhas=$((falhas + 1)) ;; *) echo "ok: author, editor e organization passam" ;; esac

# Entrada @online sem data de acesso é achado; @article não precisa de urldate.
cat >"$tmp/data.bib" <<'BIB'
@online{sem-data,
  author = {Fulano},
  url = {https://exemplo.org/5},
}
@article{artigo,
  author = {Fulano},
  title = {Artigo},
  journal = {Revista},
  year = {2001},
}
BIB
saida=$(sh "$script" "$tmp/data.bib"); status=$?
verificar "entrada online sem data de acesso falha" 1 "$status"
contem "nomeia a entrada sem data" "$saida" "sem-data"
case "$saida" in *artigo*) echo "FALHOU: acusou o artigo, que não precisa de urldate"; falhas=$((falhas + 1)) ;; *) echo "ok: o artigo não precisa de urldate" ;; esac

# A última entrada do arquivo também é conferida.
printf '%s\n' '@online{ultima,' '  url = {https://exemplo.org/6},' '}' >"$tmp/ultima.bib"
saida=$(sh "$script" "$tmp/ultima.bib"); status=$?
verificar "a última entrada sem autor e sem data falha" 1 "$status"
contem "acusa o autor da última entrada" "$saida" "sem autor nem organização (author, editor ou organization): ultima"
contem "acusa a data da última entrada" "$saida" "sem data de acesso (urldate): ultima"

# Campos na mesma linha, tipo em maiúscula, espaço antes da chave, campo vazio, comentário e @comment/@string.
cat >"$tmp/formas.bib" <<'BIB'
@string{s = "x"}
@comment{lixo}
@Online{mesma, author = {X}, urldate = {2026-12-18}, url = {https://exemplo.org/m}}
@online {espaco,
  author = {X},
  urldate = {2026-12-18},
  url = {https://exemplo.org/e},
}
@online{vazio,
  author = {},
  urldate = {},
  url = {https://exemplo.org/v},
}
@online{comentado,
  % author = {X},
  urldate = {2026-12-18},
  url = {https://exemplo.org/c},
}
@article{artigo-sem-autor,
  title = {Artigo},
}
BIB
saida=$(sh "$script" "$tmp/formas.bib"); status=$?
verificar "formas variadas falham só pelas entradas ruins" 1 "$status"
for ruim in vazio comentado artigo-sem-autor; do contem "acusa $ruim" "$saida" "$ruim"; done
case "$saida" in *mesma*|*espaco*|*lixo*|*"s = "*) echo "FALHOU: acusou entrada boa ou @comment/@string"; falhas=$((falhas + 1)) ;; *) echo "ok: campos na mesma linha, @Online, espaço antes da chave, @comment e @string passam" ;; esac
contem "campo vazio conta como ausente" "$saida" "sem data de acesso (urldate): vazio"

# Chave repetida: a segunda entrada com a mesma chave é achado; @comment com a mesma palavra não conta.
cat >"$tmp/repetida-chave.bib" <<'BIB'
@comment{a}
@online{igual,
  author = {X},
  urldate = {2026-12-18},
  url = {https://exemplo.org/k1},
}
@online{unica,
  author = {X},
  urldate = {2026-12-18},
  url = {https://exemplo.org/k2},
}
@online{igual,
  author = {X},
  urldate = {2026-12-18},
  url = {https://exemplo.org/k3},
}
BIB
saida=$(sh "$script" "$tmp/repetida-chave.bib"); status=$?
verificar "chave repetida falha" 1 "$status"
contem "nomeia a chave repetida" "$saida" "chave repetida no referencias.bib: igual"
case "$saida" in *"repetida no referencias.bib: unica"*|*"repetida no referencias.bib: a"*) echo "FALHOU: acusou chave que não se repete"; falhas=$((falhas + 1)) ;; *) echo "ok: chave única e @comment não são acusados" ;; esac

# Entrada que nenhum texto cita: só com a pasta dos textos como segundo argumento.
mkdir "$tmp/textos"
cat >"$tmp/textos/cap.qmd" <<'QMD'
Uma frase com fonte [@citada] e outra [@junto; @narrada, p. 3], e @solta aparece no texto corrido.
Uma chave que termina a frase: @fim-de-frase.
QMD
cat >"$tmp/citacoes.bib" <<'BIB'
@online{citada, author = {X}, urldate = {2026-12-18}, url = {https://exemplo.org/c1}}
@online{junto, author = {X}, urldate = {2026-12-18}, url = {https://exemplo.org/c2}}
@online{narrada, author = {X}, urldate = {2026-12-18}, url = {https://exemplo.org/c3}}
@online{solta, author = {X}, urldate = {2026-12-18}, url = {https://exemplo.org/c4}}
@online{fim-de-frase, author = {X}, urldate = {2026-12-18}, url = {https://exemplo.org/c5}}
@online{orfa, author = {X}, urldate = {2026-12-18}, url = {https://exemplo.org/c6}}
BIB
saida=$(sh "$script" "$tmp/citacoes.bib" "$tmp/textos"); status=$?
verificar "entrada que nenhum texto cita falha" 1 "$status"
contem "nomeia a entrada sem citação" "$saida" "entrada que nenhum texto cita: orfa"
case "$saida" in *"cita: citada"*|*"cita: junto"*|*"cita: narrada"*|*"cita: solta"*|*"cita: fim-de-frase"*) echo "FALHOU: acusou entrada citada"; falhas=$((falhas + 1)) ;; *) echo "ok: citação entre colchetes, em lista, narrativa e no fim da frase contam" ;; esac
sh "$script" "$tmp/boa.bib" >/dev/null; status=$?
verificar "só com o .bib, a falta de citação não é conferida" 0 "$status"
# Chave que é só pedaço de outra citada, tipo em maiúscula e campo que só termina em "author".
cat >"$tmp/prefixo.bib" <<'BIB'
@online{a,
  title = {A},
  author = {Fulano},
  urldate = {2026-12-18},
  url = {https://exemplo.org/a},
}
@online{abc,
  title = {Abc},
  author = {Fulano},
  urldate = {2026-12-18},
  url = {https://exemplo.org/abc},
}
@Comment{zz}
BIB
mkdir "$tmp/textos-p"
printf '%s\n' 'Cita [@a].' >"$tmp/textos-p/01.qmd"
saida=$(sh "$script" "$tmp/prefixo.bib" "$tmp/textos-p"); status=$?
verificar "só a chave inteira conta como citada" 1 "$status"
contem "acusa abc, que só tem a como prefixo citado" "$saida" "entrada que nenhum texto cita: abc"
if printf '%s\n' "$saida" | grep -qx 'entrada que nenhum texto cita: a'; then echo "FALHOU: acusou a, que é citada"; falhas=$((falhas + 1)); else echo "ok: a chave citada não é acusada"; fi
case "$saida" in *zz*) echo "FALHOU: @Comment em maiúscula tratado como entrada"; falhas=$((falhas + 1)) ;; *) echo "ok: @Comment em maiúscula não é entrada" ;; esac
cat >"$tmp/subautor.bib" <<'BIB'
@online{s,
  title = {S},
  subauthor = {Fulano},
  urldate = {2026-12-18},
  url = {https://exemplo.org/s},
}
BIB
saida=$(sh "$script" "$tmp/subautor.bib"); status=$?
verificar "campo subauthor não vale como author" 1 "$status"
contem "acusa a entrada sem autor" "$saida" "entrada sem autor nem organização (author, editor ou organization): s"

# Entrada vazia: .bib sem entradas e pasta sem .qmd; casos de borda das citações: [-@chave], chave com ponto e dois-pontos, .bib vazio e pasta sem .qmd.
mkdir "$tmp/textos2" "$tmp/vazia"
printf '%s\n' 'Sem o autor [-@sem-autor]. Chave com ponto @a.b:c e com dois-pontos @d:e, no texto.' >"$tmp/textos2/cap.qmd"
cat >"$tmp/borda.bib" <<'BIB'
@online{sem-autor, author = {X}, urldate = {2026-12-18}, url = {https://exemplo.org/b1}}
@online{a.b:c, author = {X}, urldate = {2026-12-18}, url = {https://exemplo.org/b2}}
@online{d:e, author = {X}, urldate = {2026-12-18}, url = {https://exemplo.org/b3}}
BIB
sh "$script" "$tmp/borda.bib" "$tmp/textos2" >/dev/null; status=$?
verificar "[-@chave] e chaves com ponto e dois-pontos contam como citadas" 0 "$status"
: >"$tmp/vazio.bib"
sh "$script" "$tmp/vazio.bib" "$tmp/textos2" >/dev/null; status=$?
verificar ".bib sem entradas não acusa nada" 0 "$status"
saida=$(sh "$script" "$tmp/citacoes.bib" "$tmp/vazia"); status=$?
verificar "pasta sem .qmd faz toda entrada ficar sem citação" 1 "$status"
contem "acusa a entrada com a pasta sem texto" "$saida" "entrada que nenhum texto cita: citada"
sh "$script" "$tmp/citacoes.bib" "$tmp/nao-existe" >/dev/null 2>&1; status=$?
verificar "pasta de textos ausente dá status 2" 2 "$status"

sh "$script" "$tmp/nao-existe.bib" >/dev/null 2>&1; status=$?
verificar "bibliografia ausente dá status 2" 2 "$status"

[ "$falhas" -eq 0 ] && echo "todos os testes passaram" || { echo "$falhas falha(s)"; exit 1; }
