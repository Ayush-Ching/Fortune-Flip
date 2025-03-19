PlayState = Class{__includes = BaseState}

local timer = 0

function PlayState:enter(params)
    self.level = params.level
    self.cards = LevelMaker.createCards(params.level)
    
    self.highlightedCard = 1
    self.cards[self.highlightedCard].highlighted = true

    self.score = params.score
    self.points = 0
    
    self.pause = true
    self.begin = true
    self.gameOver = false
    self.finish = false
    self.victory = false
end

function PlayState:update(dt)
    local points = 0

    if self.pause then
        timer = timer + dt
    end

    if self.begin and timer >= 1.5 then
        self.pause = false
        self.begin = false
        timer = 0
    end

    if self.begin then
        return
    end

    if self.gameOver then
        for k, card in pairs(table.slice(self.cards, 1, 35, 1)) do
            card.hidden = false
        end

        if timer >= 2 then
            self.finish = true
            self.pause = false

            if love.keyboard.wasPressed('return') then
                gStateMachine:change('title')
            end
        else
            return
        end
    end

    if self.victory then
        for k, card in pairs(table.slice(self.cards, 1, 35, 1)) do
            card.hidden = false
        end

        if timer >=1.5 then
            self.pause = false
            gStateMachine:change('play', {
                level = self.level + 1,
                score = self.score + self.points
            })
            timer = 0
        else
            return
        end
    end

    if love.keyboard.wasPressed('right') then
        self.cards[self.highlightedCard].highlighted = false
        self.highlightedCard = self.highlightedCard % 5 == 0 and self.highlightedCard - 4 or self.highlightedCard + 1
        self.cards[self.highlightedCard].highlighted = true
    end

    if love.keyboard.wasPressed('left') then
        self.cards[self.highlightedCard].highlighted = false
        self.highlightedCard = self.highlightedCard % 5 == 1 and self.highlightedCard + 4 or self.highlightedCard - 1
        self.cards[self.highlightedCard].highlighted = true
    end

    if love.keyboard.wasPressed('up') then
        self.cards[self.highlightedCard].highlighted = false
        self.highlightedCard = self.highlightedCard <= 5 and self.highlightedCard + 20 or self.highlightedCard - 5
        self.cards[self.highlightedCard].highlighted = true
    end

    if love.keyboard.wasPressed('down') then
        self.cards[self.highlightedCard].highlighted = false
        self.highlightedCard = self.highlightedCard >= 21 and self.highlightedCard - 20 or self.highlightedCard + 5
        self.cards[self.highlightedCard].highlighted = true
    end

    if love.keyboard.wasPressed('return') or love.keyboard.wasPressed('space') then
        local card = self.cards[self.highlightedCard]

        card.hidden = false

        if card.value == 0 then
            self.points = 0
            self.pause = true
            self.gameOver = true
        elseif self.points == 0 then
            self.points = card.value
        else
            self.points = self.points * card.value
        end

        if self.points >= self.cards.totalValue then
            self.victory = true
            self.pause = true
        end
    end

end

function PlayState:render()
    for k, card in pairs(table.slice(self.cards, 1, 35, 1)) do
        card:render()
    end

    PlayState:RenderUI(self.points, self.score, self.level)

    if self.begin then
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.rectangle('fill' , 0, VIRTUAL_HEIGHT/2 - 150, 2 * VIRTUAL_WIDTH, 300)
        love.graphics.setColor(DARK_BLUE)
        love.graphics.setFont(gFonts['go3v2_giant'])
        love.graphics.printf('Round ' .. tostring(self.level), 0, VIRTUAL_HEIGHT/2 - 100, VIRTUAL_WIDTH, 'center')
    end

    if self.finish then
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.rectangle('fill' , 0, VIRTUAL_HEIGHT/2 - 150, 2 * VIRTUAL_WIDTH, 300)
        love.graphics.setColor(DARK_BLUE)
        love.graphics.setFont(gFonts['go3v2_huge'])
        love.graphics.printf('Game Over !', 0, VIRTUAL_HEIGHT/2 - 130, VIRTUAL_WIDTH, 'center')
        love.graphics.setFont(gFonts['droid-bold_large'])
        love.graphics.printf('You Earned ' .. tostring(self.score) .. ' coins', 0, VIRTUAL_HEIGHT/2 + 30, VIRTUAL_WIDTH, 'center')
    end

    if self.victory then
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.rectangle('fill' , 0, VIRTUAL_HEIGHT/2 - 150, 2 * VIRTUAL_WIDTH, 300)
        love.graphics.setColor(DARK_BLUE)
        love.graphics.setFont(gFonts['go3v2_huge'])
        love.graphics.printf('You Won this Round !', 0, VIRTUAL_HEIGHT/2 - 130, VIRTUAL_WIDTH, 'center')
        love.graphics.setFont(gFonts['droid-bold_large'])
        love.graphics.printf('You have earned ' .. tostring(self.score + self.points) .. ' coins so far', 0, VIRTUAL_HEIGHT/2 + 30, VIRTUAL_WIDTH, 'center')
    end
end

function PlayState:RenderUI(points, score, level)
    love.graphics.setFont(gFonts['droid-bold_medium'])

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.rectangle('fill', 20, 100, 600, 210)

    love.graphics.setColor(ROYAL_RED_transparent)
    love.graphics.rectangle('fill', 30, 110, 580, 90)
    love.graphics.rectangle('fill', 30, 210, 580, 90)

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.printf('Points : ' .. tostring(points), 30, 125, 580, 'center')
    love.graphics.printf('Total Coins : ' .. tostring(score), 30, 225, 580, 'center')

    love.graphics.setColor(ROYAL_YELLOW)
    love.graphics.setFont(gFonts['droid-bold_large'])
    love.graphics.printf('Round ' .. tostring(level), 0, 10, VIRTUAL_WIDTH, 'center')

end