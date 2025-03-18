PlayState = Class{__includes = BaseState}

local timer = 0

function PlayState:enter(params)
    self.level = params.level
    self.cards = LevelMaker.createCards(params.level)
    
    self.highlightedCard = 1
    self.cards[self.highlightedCard].highlighted = true

    self.score = params.score
    self.points = 0
    
    self.begin = true
end

function PlayState:update(dt)
    if self.begin then
        timer = timer + dt
    end

    if timer >=2 then
        self.begin = false
    end

    if self.begin then
        return
    end

    if love.keyboard.wasPressed('right') then
        self.cards[self.highlightedCard].highlighted = false
        self.highlightedCard = self.highlightedCard%5 == 0 and self.highlightedCard - 4 or self.highlightedCard + 1
        self.cards[self.highlightedCard].highlighted = true
    end

    if love.keyboard.wasPressed('left') then
        self.cards[self.highlightedCard].highlighted = false
        self.highlightedCard = self.highlightedCard%5 == 1 and self.highlightedCard + 4 or self.highlightedCard - 1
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
        self.cards[self.highlightedCard].hidden = false
    end

end

function PlayState:render()
    for k, card in pairs(self.cards) do
        card:render()
    end

    PlayState:RenderScore(self.points, self.score)

    if self.begin then
        love.graphics.setColor(0, 0, 0, 1)
        love.graphics.setFont(gFonts['go3v2_giant'])
        love.graphics.printf('Round ' .. tostring(self.level), 0, VIRTUAL_HEIGHT/2 - 60, VIRTUAL_WIDTH, 'center')
    end
end

function PlayState:RenderScore(points, score)
    love.graphics.setFont(gFonts['go3v2_cards'])

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.rectangle('fill', 20, 60, 400, 210)

    love.graphics.setColor(ROYAL_RED_transparent)
    love.graphics.rectangle('fill', 30, 70, 380, 90)
    love.graphics.rectangle('fill', 30, 170, 380, 90)

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.printf('Points : ' .. tostring(self.points), 30, 70, 380, 'center')
    love.graphics.printf('Total Coins : ' .. tostring(self.score), 30, 170, 380, 'center')
end