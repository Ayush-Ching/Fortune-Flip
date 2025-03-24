PlayState = Class{__includes = BaseState}

local timer = 0

function PlayState:enter(params)
    self.level = params.level
    self.cards = LevelMaker.createCards(params.level)
    
    self.highlightedCard = 1
    self.cards[self.highlightedCard].highlighted = true
    
    self.score = params.score
    self.points = 0

    self.health = params.health
    
    self.highScores = getHighScores()
    self.newHighScore = false
    self.newHighScoreIndex = nil
    self.wrotehighScore = false
    
    self.pause = true
    self.begin = true
    self.gameOver = false
    self.victory = false

    gSounds['menu-bgm']:stop()
    gSounds['play-bgm']:play()
end

function PlayState:update(dt)
    local points = 0

    if self.pause then
        timer = timer + dt
    end

    if self.begin and timer >= 1 then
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

        for i = 10, 1, -1 do
            if self.score > self.highScores[i] then
                self.newHighScore = true
                self.newHighScoreIndex = i
            end
        end

        if self.newHighScore and not wrotehighScore then
            for i = 10, self.newHighScoreIndex + 1  , -1 do
                self.highScores[i] = self.highScores[i-1]
            end
            self.highScores[self.newHighScoreIndex] = self.score
            
            local scoreStr = ''
            for i = 1, 10, 1 do
                scoreStr = scoreStr .. tostring(self.highScores[i]) .. '\n'
            end

            love.filesystem.write('high-scores.lst', scoreStr)
            wrotehighScore = true
        end

        if love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter') then
            gSounds['menu-select']:play()

            gStateMachine:change('title')
        else
            return
        end
    end

    if self.victory then
        for k, card in pairs(table.slice(self.cards, 1, 35, 1)) do
            card.hidden = false
        end

        if love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter') then
            gSounds['menu-select']:play()

            gStateMachine:change('play', {
                level = self.level + 1,
                score = self.score,
                health = self.health
            })
        else
            return
        end
    end

    if love.keyboard.wasPressed('right') or love.keyboard.wasPressed('d') then
        gSounds['play-nav']:stop()
        gSounds['play-nav']:play()

        self.cards[self.highlightedCard].highlighted = false
        self.highlightedCard = self.highlightedCard % 5 == 0 and self.highlightedCard - 4 or self.highlightedCard + 1
        self.cards[self.highlightedCard].highlighted = true
    end

    if love.keyboard.wasPressed('left') or love.keyboard.wasPressed('a') then
        gSounds['play-nav']:stop()
        gSounds['play-nav']:play()

        self.cards[self.highlightedCard].highlighted = false
        self.highlightedCard = self.highlightedCard % 5 == 1 and self.highlightedCard + 4 or self.highlightedCard - 1
        self.cards[self.highlightedCard].highlighted = true
    end

    if love.keyboard.wasPressed('up') or love.keyboard.wasPressed('w') then
        gSounds['play-nav']:stop()
        gSounds['play-nav']:play()

        self.cards[self.highlightedCard].highlighted = false
        self.highlightedCard = self.highlightedCard <= 5 and self.highlightedCard + 20 or self.highlightedCard - 5
        self.cards[self.highlightedCard].highlighted = true
    end

    if love.keyboard.wasPressed('down') or love.keyboard.wasPressed('s') then
        gSounds['play-nav']:stop()
        gSounds['play-nav']:play()

        self.cards[self.highlightedCard].highlighted = false
        self.highlightedCard = self.highlightedCard >= 21 and self.highlightedCard - 20 or self.highlightedCard + 5
        self.cards[self.highlightedCard].highlighted = true
    end

    if love.keyboard.wasPressed('return') or love.keyboard.wasPressed('space') or love.keyboard.wasPressed('kpenter') then
        local card = self.cards[self.highlightedCard]
        gSounds['play-select']:stop()
        gSounds['play-select-2']:stop()

        if not card.hidden then
            gSounds['play-select-2']:play()
        elseif card.value == 0 then
            gSounds['play-select-0']:play()
            self.health = self.health - 1
            if self.health == 0 then
                gSounds['game-over']:play()
                self.points = 0
                self.gameOver = true
            end
        elseif self.points == 0 then
            gSounds['play-select']:play()
            self.points = card.value
        else
            gSounds['play-select']:play()
            self.points = self.points * card.value
        end

        card.hidden = false

        if self.points >= self.cards.totalValue then
            gSounds['victory']:play()
            self.score = self.score + self.points
            self.victory = true
        end
    end

    if love.keyboard.wasPressed('0') or love.keyboard.wasPressed('kp0') then
        self.cards[self.highlightedCard].zero = not self.cards[self.highlightedCard].zero
    end

    if love.keyboard.wasPressed('1') or love.keyboard.wasPressed('kp1') then
        self.cards[self.highlightedCard].one = not self.cards[self.highlightedCard].one
    end

    if love.keyboard.wasPressed('2') or love.keyboard.wasPressed('kp2') then
        self.cards[self.highlightedCard].two = not self.cards[self.highlightedCard].two
    end

    if love.keyboard.wasPressed('3') or love.keyboard.wasPressed('kp3') then
        self.cards[self.highlightedCard].three = not self.cards[self.highlightedCard].three
    end

end

function PlayState:render()
    love.graphics.draw(gTextures['play-bg'], 0, 0, 0, VIRTUAL_WIDTH/gTextures['play-bg']:getWidth(), VIRTUAL_HEIGHT/gTextures['play-bg']:getHeight())

    for k, card in pairs(table.slice(self.cards, 1, 35, 1)) do
        card:render()
    end

    PlayState:RenderUI(self.points, self.score, self.level, self.health)

    love.graphics.setColor(0.8, 1, 1, 1)
    love.graphics.rectangle('fill' , 20, 330, 600, 310)
    love.graphics.setColor(DARK_BLUE)
    love.graphics.setFont(gFonts['droid-bold_medium'])
    love.graphics.printf('How to use the Memo', 20, 350, 600, 'center')
    love.graphics.setFont(gFonts['droid-bold_small'])
    love.graphics.printf('Press 0 to mark a card as 0\nPress 1 to mark a card as 1\nPress 2 to mark a card as 2\nPress 3 to mark a card as 3', 20, 450, 600, 'center')

    if self.begin then
        love.graphics.setColor(0.8, 1, 0.8, 1)
        love.graphics.rectangle('fill' , 0, VIRTUAL_HEIGHT/2 - 150, 2 * VIRTUAL_WIDTH, 300)
        love.graphics.setColor(DARK_BLUE)
        love.graphics.setFont(gFonts['go3v2_giant'])
        love.graphics.printf('Round ' .. tostring(self.level), 0, VIRTUAL_HEIGHT/2 - 100, VIRTUAL_WIDTH, 'center')
    end

    if self.gameOver then
        love.graphics.setColor(1, 0.8, 0.8, 1)
        love.graphics.rectangle('fill' , 20, 330, 600, 365)
        love.graphics.setColor(DARK_BLUE)
        love.graphics.setFont(gFonts['go3v2_large'])
        love.graphics.printf('Game Over !', 20, 350, 600, 'center')
        love.graphics.setFont(gFonts['droid-bold_medium'])
        love.graphics.printf('You Earned ' .. tostring(self.score) .. ' coins', 20, 450, 600, 'center')
        love.graphics.setFont(gFonts['droid-bold_small'])
        love.graphics.printf('Press Enter to go to Title Screen', 20, 610, 600, 'center')
    end

    if self.victory then
        love.graphics.setColor(0.8, 0.8, 1, 1)
        love.graphics.rectangle('fill' , 20, 330, 600, 365)
        love.graphics.setColor(DARK_BLUE)
        love.graphics.setFont(gFonts['go3v2_large'])
        love.graphics.printf('Round Won !', 20, 350, 600, 'center')
        love.graphics.setFont(gFonts['droid-bold_medium'])
        love.graphics.printf('You have earned ' .. tostring(self.score) .. ' coins so far', 20, 450, 600, 'center')
        love.graphics.setFont(gFonts['droid-bold_small'])
        love.graphics.printf('Press Enter to go to Next Round', 20, 610, 600, 'center')
    end
end

function PlayState:RenderUI(points, score, level, health)
    love.graphics.setFont(gFonts['droid-bold_medium'])

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.rectangle('fill', 20, 100, 600, 210)

    love.graphics.setColor(ROYAL_RED_transparent)
    love.graphics.rectangle('fill', 30, 110, 580, 90)
    love.graphics.rectangle('fill', 30, 210, 580, 90)

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.printf('Points : ' .. tostring(points), 30, 125, 580, 'center')
    love.graphics.printf('Total Coins : ' .. tostring(score), 30, 225, 580, 'center')

    love.graphics.setColor(DARK_BLUE)
    love.graphics.setFont(gFonts['droid-bold_large'])
    love.graphics.printf('Round ' .. tostring(level), 0, 10, VIRTUAL_WIDTH, 'center')

    love.graphics.setColor(1, 1, 1, 1)
    for i = 1, 3, 1 do
        love.graphics.draw(gTextures['heart-empty'], VIRTUAL_WIDTH - (i*70) - 20, 20)
    end

    for i = 1, health, 1 do
        love.graphics.draw(gTextures['heart-filled'], VIRTUAL_WIDTH - (i*70) - 20, 20)
    end
end