-- Pandoc Lua filter: promote bold-only paragraphs to headings
-- A paragraph that contains ONLY bold text (and optional whitespace)
-- becomes a heading. Detects heading level from markdown-style prefixes
-- like "1." or "2." and makes those H3, others H3 by default.

function Para(el)
  -- Check if all Inline content is either Strong or Space
  local has_strong = false
  local all_strong_or_space = true

  for _, inline in ipairs(el.content) do
    if inline.t == "Strong" then
      has_strong = true
    elseif inline.t == "Space" or inline.t == "SoftBreak" then
      -- ok
    else
      all_strong_or_space = false
      break
    end
  end

  if has_strong and all_strong_or_space then
    -- Extract plain text to detect numbering like "1." or "2."
    local text = pandoc.utils.stringify(el.content)
    local level = 3  -- default sub-heading level
    return pandoc.Header(level, el.content)
  end

  return nil  -- unchanged
end
