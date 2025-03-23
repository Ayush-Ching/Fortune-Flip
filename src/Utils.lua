function table.slice(tbl, first, last, step)
    local sliced = {}
  
    for i = first or 1, last or #tbl, step or 1 do
      sliced[#sliced+1] = tbl[i]
    end
  
    return sliced
end

function getHighScores()
  love.filesystem.setIdentity('Fortune-flip')

  if not love.filesystem.getInfo('high-scores.lst') then
      local scores = ''
      for i = 10, 1, -1 do
          scores = scores .. '0\n'
      end

      love.filesystem.write('high-scores.lst', scores)
  end

  local counter = 1

  local scores = {}

  for i = 1, 10 do
      scores[i] = 0
  end

  for line in love.filesystem.lines('high-scores.lst') do
      scores[counter] = tonumber(line)
      counter = counter + 1
  end

  return scores
end