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
        love.graphics.rectangle('fill', self.x, self.y, 100, 100)
    else
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.rectangle('fill', self.x + 5, self.y + 5, 90, 90)
    end

    if self.hidden then
        love.graphics.draw(gTextures['blue-card'], self.x + 10, self.y + 10)
        love.graphics.setColor(ROYAL_YELLOW)
        love.graphics.setFont(gFonts['droid-bold_small'])

        if self.zero then
            love.graphics.printf('0', self.x + 21, self.y + 10, 50, 'left')
        end

        if self.one then
            love.graphics.printf('1', self.x + 59, self.y + 10, 50, 'left')
        end

        if self.two then
            love.graphics.printf('2', self.x + 21, self.y + 48, 50, 'left')
        end

        if self.three then
            love.graphics.printf('3', self.x + 59, self.y + 48, 50, 'left')
        end
    else
        if(self.value == 0) then
            love.graphics.draw(gTextures['red-card'], self.x + 10, self.y + 10)
        else
            love.graphics.draw(gTextures['green-card'], self.x + 10, self.y + 10)
        end
        
        love.graphics.setColor(ROYAL_YELLOW)
        love.graphics.setFont(gFonts['go3v2_large'])
        love.graphics.printf(tostring(self.value), self.x, self.y + 3, 100, 'center')
    end
end