-- Deixa a referência cruzada clicável inteira: a palavra entra no link junto com o número.
-- No EPUB, a palavra escrita antes de "[-@sec-...]" ("capítulo", "apêndice") passa para dentro do link.
-- No PDF, a palavra e o "\ref" viram um "\hyperref" só, também nas figuras e tabelas ("Figura 7.1").
-- Numa lista ("capítulos 2 e 3"), a palavra vai com o primeiro número, e os outros continuam link sozinhos.
-- Título não é mexido: o "\ref" dentro do "\hyperref" sumiria dos marcadores do PDF junto com a palavra.
-- Roda depois do Quarto (_quarto.yml, "at: post-quarto").

local espaco = utf8.char(160)

local function separa(texto)
  local prefixo, resto = "", texto
  for _, a in ipairs({ "(", "[", "\u{201C}" }) do
    if resto:sub(1, #a) == a then prefixo, resto = prefixo .. a, resto:sub(#a + 1) end
  end
  return prefixo, resto
end

local function eh_palavra(texto)
  local prefixo, w = separa(texto)
  for _, p in ipairs({ "capítulo", "capítulos", "Capítulo", "Capítulos", "apêndice", "apêndices", "Apêndice", "Apêndices",
    "seção", "seções", "Seção", "Seções" }) do
    if w == p then return prefixo, w end
  end
end

-- Palavra que o Quarto escreve antes do número de figura e de tabela no PDF.
local function eh_rotulo(texto)
  local prefixo, w = separa(texto)
  if w == "Figura" or w == "Tabela" or w == "Figure" or w == "Table" then return prefixo, w end
end

local function chave_latex(el)
  if el.t == "RawInline" and (el.format == "latex" or el.format == "tex") then
    return el.text:match("^\\ref{((sec)%-[^}]+)}$") or el.text:match("^\\ref{((fig)%-[^}]+)}$") or el.text:match("^\\ref{((tbl)%-[^}]+)}$")
  end
end

local function eh_link_de_secao(el)
  return el.t == "Link" and el.classes:includes("quarto-xref") and el.target:match("^[^#]*#sec%-") ~= nil
end

local function junta(inlines)
  local saida = pandoc.List()
  local mudou = false
  for _, el in ipairs(inlines) do
    local chave = chave_latex(el)
    local n = #saida
    local antes = n >= 1 and saida[n] or nil
    local dois = n >= 2 and saida[n - 1] or nil
    local feito = false

    if chave or eh_link_de_secao(el) then
      local prefixo, palavra, tirar
      -- "capítulo" + espaço (ou quebra de linha) + referência
      if antes and (antes.t == "Space" or antes.t == "SoftBreak") and dois and dois.t == "Str" then
        prefixo, palavra = eh_palavra(dois.text)
        tirar = 2
      -- "Figura" + espaço que não quebra + referência (PDF)
      elseif chave and antes and antes.t == "Str" and antes.text == espaco and dois and dois.t == "Str" then
        prefixo, palavra = eh_rotulo(dois.text)
        tirar = 2
      -- as duas num "Str" só
      elseif chave and antes and antes.t == "Str" and antes.text:sub(-#espaco) == espaco then
        prefixo, palavra = eh_rotulo(antes.text:sub(1, -#espaco - 1))
        tirar = 1
      end

      if palavra then
        for _ = 1, tirar do saida:remove() end
        if prefixo ~= "" then saida:insert(pandoc.Str(prefixo)) end
        if chave then
          saida:insert(pandoc.RawInline("latex", "\\hyperref[" .. chave .. "]{" .. palavra .. "~\\ref*{" .. chave .. "}}"))
        else
          local conteudo = pandoc.List({ pandoc.Str(palavra), pandoc.Space() })
          conteudo:extend(el.content)
          el.content = conteudo
          saida:insert(el)
        end
        feito, mudou = true, true
      end
    end

    if not feito then saida:insert(el) end
  end
  if mudou then return saida end
end

return { { traverse = "topdown", Header = function(titulo) return titulo, false end, Inlines = junta } }
