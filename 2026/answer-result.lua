function Pandoc(doc)
  local blocks = pandoc.List()
  local in_result = false

  for _, block in ipairs(doc.blocks) do
    if block.t == 'RawBlock' and block.text:match('^<article[%s>]') then
      in_result = true
    elseif in_result and block.t == 'RawBlock' and block.text == '</article>' then
      break
    elseif in_result then
      blocks:insert(block)
    end
  end

  if #blocks == 0 then
    error('No Advent of Code submission response found')
  end
  doc.blocks = blocks
  return doc
end
