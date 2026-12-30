-- Notes become coloured boxes, "---" rules are dropped, plain code blocks get the code style
function BlockQuote(el)
  local first = el.content[1]
  if first and first.content then first.content:insert(1, pandoc.RawInline('latex', '\\noteicon{}')) end
  local out = pandoc.List({pandoc.RawBlock('latex', '\\begin{notebox}')})
  out:extend(el.content)
  out:insert(pandoc.RawBlock('latex', '\\end{notebox}'))
  return out
end
function HorizontalRule() return {} end
function CodeBlock(el)
  if #el.classes == 0 then el.classes = {'default'} return el end
end
