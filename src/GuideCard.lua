GuideCard = Class{}

function GuideCard:init(x, y, sum, bombs)
    self.x = x
    self.y = y

    self.sum = sum
    self.bombs = bombs
end

function GuideCard:update(dt)

end

function GuideCard:render()
    love.graphics.setColor(DARK_BLUE)
    love.graphics.rectangle('fill', self.x + 5, self.y + 5, 90, 90)

    love.graphics.setColor(ROYAL_RED_transparent)
    love.graphics.rectangle('fill', self.x + 10, self.y + 10, 80, 30)
    love.graphics.rectangle('fill', self.x + 10, self.y + 50, 80, 40)
    love.graphics.setColor(ROYAL_YELLOW)
    love.graphics.setFont(gFonts['droid-bold_guide'])
    love.graphics.printf(tostring(self.sum), self.x, self.y + 5, 100, 'center')
    love.graphics.printf(tostring(self.bombs), self.x, self.y + 50, 100, 'center')
end