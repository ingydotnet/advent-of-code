local stringify = pandoc.utils.stringify

function Pandoc(doc)
  local blocks = pandoc.List()
  local in_puzzle = false
  local parts = 0
  local examples = pandoc.List()

  for _, block in ipairs(doc.blocks) do
    if block.t == 'RawBlock' and block.text == '<article class="day-desc">' then
      in_puzzle = true
    elseif block.t == 'RawBlock' and block.text == '</article>' then
      in_puzzle = false
    elseif in_puzzle and block.t == 'Header' and block.level == 2 then
      parts = parts + 1
      if parts == 1 then
        local title = stringify(block.content):gsub('^%-%-%- (.-) %-%-%-$', '%1')
        blocks:insert(pandoc.Header(1, title))
      end
      blocks:insert(pandoc.Header(2, 'Part ' .. parts))
    elseif in_puzzle then
      blocks:insert(block)
      if parts == 1 and block.t == 'CodeBlock' then
        examples:insert(block.text)
      end
    elseif parts > 0 and block.t == 'Para' then
      local text = stringify(block.content)
      if text:match('^Your puzzle answer was ')
        or text:match('^The first half of this puzzle is complete!')
        or text:match('^Both parts of this puzzle are complete!') then
        blocks:insert(block)
      end
    end
  end

  if parts == 0 then
    error('No Advent of Code puzzle found in the response')
  end
  local example_path = os.getenv('AOC_EXAMPLE_OUT')
  if example_path and #examples == 1 then
    local file = assert(io.open(example_path, 'w'))
    assert(file:write(examples[1]:gsub('\n$', ''), '\n'))
    assert(file:close())
  end
  doc.blocks = blocks
  return doc
end
