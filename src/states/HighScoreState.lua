HighScoreState = Class{__includes = BaseState}

function HighScoreState:enter(params)
    self.highscores = params.highscores
end

function HighScoreState:update(dt)
    if love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter') then
        gStateMachine:change('title')
    end
end

function HighScoreState:render()
    love.graphics.draw(love.graphics.newImage('sprites/background.png'))

    love.graphics.setColor(ROYAL_YELLOW)
    love.graphics.setFont(gFonts['go3v2_large'])
    love.graphics.printf('HIGH SCORES', 0, 50, VIRTUAL_WIDTH, 'center')
    
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.setFont(gFonts['go3v2_med-smol'])

    for k, score in pairs(self.highscores) do
        love.graphics.printf(tostring(k) .. '. ', 0, k * 50 + 100, VIRTUAL_WIDTH/2, 'right')
        love.graphics.printf(' ' .. tostring(score), VIRTUAL_WIDTH/2, k * 50 + 100, VIRTUAL_WIDTH/2, 'left')
    end
end