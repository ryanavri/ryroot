-- Adds an "In English" summary box at the top of a post.
-- Usage: put `summary-en: "..."` in the post's YAML front matter.
function Pandoc(doc)
  local s = doc.meta["summary-en"]
  if s == nil then return doc end
  local content
  if pandoc.utils.type(s) == "Inlines" then
    content = { pandoc.Para(s) }
  elseif pandoc.utils.type(s) == "Blocks" then
    content = s
  else
    content = { pandoc.Para(pandoc.Inlines(pandoc.utils.stringify(s))) }
  end
  local label = pandoc.Para({ pandoc.Span(pandoc.Str("In English"), { class = "en-summary-label" }) })
  local blocks = { label }
  for _, b in ipairs(content) do table.insert(blocks, b) end
  local box = pandoc.Div(blocks, pandoc.Attr("", { "en-summary" }, { lang = "en" }))
  table.insert(doc.blocks, 1, box)
  return doc
end
