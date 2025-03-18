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
    
end