Card = Class{}

function Card:init(x, y, value)
    self.x = x
    self.y = y

    self.hidden = true
    self.value = value

    self.highlighted = false

    self.zero = false
    self.one = false
    self.two = false
    self.three = false
end

function Card:update(dt)

end

function Card:render()
    if self.highlighted then
        love.graphics.setColor(ROYAL_YELLOW)
    else
        love.graphics.setColor(1, 1, 1, 1)
    end
    love.graphics.rectangle('fill', self.x + 5, self.y + 5, 90, 90)

    if self.hidden then
        love.graphics.setColor(ROYAL_BLUE)
        love.graphics.rectangle('fill', self.x + 10, self.y + 10, 80, 80)
        love.graphics.setColor(ROYAL_YELLOW)
        -- love.graphics.setFont

        if self.zero then
            love.graphics.printf('0', self.x, self.y, 50, 'left')
        end
    else
        love.graphics.setColor(ROYAL_GREEN_transparent)
        love.graphics.rectangle('fill', self.x + 10, self.y + 10, 80, 80)
        love.graphics.setColor(ROYAL_YELLOW)
        love.graphics.setFont(gFonts['go3v2_large'])
        love.graphics.printf(tostring(self.value), self.x, self.y + 3, 100, 'center')
    end
end